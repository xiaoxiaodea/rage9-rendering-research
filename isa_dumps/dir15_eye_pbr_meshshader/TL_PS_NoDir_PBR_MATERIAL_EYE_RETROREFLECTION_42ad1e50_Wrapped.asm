; ============================================================================
; SHADER: TL_PS_NoDir_PBR_MATERIAL_EYE_RETROREFLECTION_42ad1e50_Wrapped
; STAGE:  PS | WAVE: 32 | CODE: 0xf20..0x7f60 (28736B, header) | INSNS: 5277 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (64 entries):
;   sampler root=immediate_sampler slot=13 sgpr=s0  tbl_off=0x000 (  0) reg= 13 stride=0 dw=4
;   sampler root=immediate_sampler slot= 5 sgpr=s0  tbl_off=0x000 (  0) reg=  8 stride=0 dw=4
;   sampler root=immediate_sampler slot=22 sgpr=s0  tbl_off=0x000 (  0) reg=  7 stride=0 dw=4
;   sampler root=immediate_sampler slot=10 sgpr=s0  tbl_off=0x000 (  0) reg=  2 stride=0 dw=4
;   sampler root=immediate_sampler slot=20 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x038 ( 56) reg= 64 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x048 ( 72) reg=127 stride=324 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x050 ( 80) reg= 48 stride=8 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0a8 (168) reg= 90 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0b0 (176) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0c0 (192) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0d8 (216) reg= 47 stride=512 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0e8 (232) reg= 23 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0f0 (240) reg= 55 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0f8 (248) reg=125 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x108 (264) reg=126 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x150 (336) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x160 (352) reg= 15 stride=180 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x168 (360) reg= 93 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x170 (368) reg=128 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x190 (400) reg= 41 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x1b0 (432) reg=120 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x1b8 (440) reg=110 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x1c8 (456) reg= 40 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x1e8 (488) reg= 95 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x218 (536) reg=108 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x248 (584) reg=115 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x298 (664) reg=103 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x2a0 (672) reg= 51 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x2e8 (744) reg= 78 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x2f0 (752) reg=117 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x320 (800) reg= 77 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x370 (880) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x3a0 (928) reg=109 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x3c8 (968) reg=231 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x3e0 (992) reg= 60 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x3e8 (1000) reg=118 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x3f0 (1008) reg= 38 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x420 (1056) reg= 72 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x430 (1072) reg= 43 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x438 (1080) reg= 94 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x448 (1096) reg= 50 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x488 (1160) reg=232 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x490 (1168) reg=116 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4c0 (1216) reg= 74 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4c8 (1224) reg= 24 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4d8 (1240) reg=101 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4e0 (1248) reg=111 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4f0 (1264) reg=119 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x500 (1280) reg= 49 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x520 (1312) reg=102 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s8  tbl_off=0x570 (1392) reg=  6 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s8  tbl_off=0x588 (1416) reg= 11 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s8  tbl_off=0x590 (1424) reg=  5 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s8  tbl_off=0x5a0 (1440) reg= 13 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x000 (  0) reg= 10 stride=340 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x010 ( 16) reg=412 stride=16 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x018 ( 24) reg=227 stride=8 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x020 ( 32) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x048 ( 72) reg=411 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x050 ( 80) reg= 83 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s9  tbl_off=0x060 ( 96) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=23 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=23 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=22 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=22 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s8..s8 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s8..s8 base_reg=112 tbl_off=0x008
;   slot= 0 type=table          sgpr=s8..s8 base_reg=113 tbl_off=0x010
;   slot= 0 type=table          sgpr=s8..s8 base_reg=158 tbl_off=0x018
;   slot= 0 type=table          sgpr=s8..s8 base_reg=380 tbl_off=0x020
;   slot= 0 type=table          sgpr=s8..s8 base_reg=4 tbl_off=0x028
;   slot= 0 type=table          sgpr=s8..s8 base_reg=343 tbl_off=0x030
;   slot= 0 type=table          sgpr=s8..s8 base_reg=64 tbl_off=0x038
;   slot= 1 type=table          sgpr=s9..s9 base_reg=10 tbl_off=0x000
;   slot= 1 type=table          sgpr=s9..s9 base_reg=9 tbl_off=0x008
;   slot= 1 type=table          sgpr=s9..s9 base_reg=412 tbl_off=0x010
;   slot= 1 type=table          sgpr=s9..s9 base_reg=227 tbl_off=0x018
;   slot= 1 type=table          sgpr=s9..s9 base_reg=16 tbl_off=0x020
;   slot= 1 type=table          sgpr=s9..s9 base_reg=413 tbl_off=0x028
;   slot= 1 type=table          sgpr=s9..s9 base_reg=86 tbl_off=0x030
;   slot= 1 type=table          sgpr=s9..s9 base_reg=85 tbl_off=0x038
;   slot= 2 type=constants      sgpr=s10..s13 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s14..s14 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s10, s9
  0008: s_mov_b32 s9, 0
  000c: v_cvt_u32_f32_e32 v111, v3
  0010: s_load_dwordx8 s[0:7], s[8:9], 0x1240
  0018: v_cvt_u32_f32_e32 v110, v2
  001c: s_mov_b32 s11, 0
  0020: s_load_dwordx4 s[72:75], s[8:9], 0x300
  0028: s_load_dwordx8 s[16:23], s[8:9], 0x920
  0030: s_load_dwordx8 s[24:31], s[8:9], 0xbc0
  0038: v_lshrrev_b32_e32 v2, 4, v111
  003c: s_load_dwordx8 s[48:55], s[8:9], 0xfa0
  0044: v_cvt_f32_u32_e32 v98, v111
  0048: v_cvt_f32_u32_e32 v97, v110
  004c: v_mov_b32_e32 v31, 0
  0050: s_mov_b32 s15, 0
  0054: v_add_f32_e32 v23, 0.5, v98
  0058: v_add_f32_e32 v24, 0.5, v97
  005c: v_add_f32_e32 v17, v23, v23
  0060: v_add_f32_e32 v18, v24, v24
  0064: s_waitcnt lgkmcnt(0)
  0068: image_load v[27:30], [v110,v111], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0074: s_load_dwordx4 s[64:67], s[10:11], 0x80
  007c: v_nop
  0080: s_load_dwordx8 s[0:7], s[8:9], 0x6c0
  0088: s_waitcnt lgkmcnt(0)
  008c: s_buffer_load_dwordx4 s[68:71], s[64:67], 68
  0094: s_buffer_load_dwordx2 s[12:13], s[72:75], 0x384
  009c: s_load_dwordx8 s[32:39], s[8:9], 0x7a0
  00a4: s_load_dwordx8 s[40:47], s[8:9], 0xf80
  00ac: s_load_dwordx8 s[56:63], s[8:9], 0x13c0
  00b4: image_load v15, [v110,v111], s[0:7] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  00c0: s_buffer_load_dword s72, s[72:75], 0x70c
  00c8: s_waitcnt lgkmcnt(0)
  00cc: v_fma_f32 v17, -v17, s71, 1.0
  00d4: s_add_i32 s13, s13, -1
  00d8: s_add_i32 s12, s12, -1
  00dc: v_min_u32_e32 v3, s13, v2
  00e0: v_min_u32_e32 v2, s12, v110
  00e4: v_fma_f32 v18, v18, s70, -1.0
  00ec: image_load v6, v[2:3], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00f4: image_load v7, [v110,v111], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0100: image_load v[11:13], [v110,v111], s[56:63] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  010c: image_load v[35:38], [v110,v111], s[48:55] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0118: image_load v[43:46], [v110,v111], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0124: image_load v[2:5], [v110,v111], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0130: v_nop
  0134: s_buffer_load_dwordx4 s[24:27], s[64:67], 16
  013c: s_buffer_load_dwordx8 s[0:7], s[64:67], 28
  0144: s_waitcnt lgkmcnt(0)
  0148: s_and_b32 s6, s72, 0x200000
  0150: s_cmp_eq_u32 s6, 0
  0154: s_cselect_b32 s76, exec_lo, 0
  0158: v_fma_f32 v59, v17, s25, s26
  0160: v_fma_f32 v68, s1, v17, s2
  0168: v_fma_f32 v87, s4, v17, s5
  0170: s_and_b32 s1, exec_lo, s76
  0174: v_fmac_f32_e32 v59, s24, v18
  0178: v_fmac_f32_e32 v68, s0, v18
  017c: v_fmac_f32_e32 v87, s3, v18
  0180: s_waitcnt vmcnt(7)
  0184: v_mul_legacy_f32_e32 v8, 0x437f0000, v28             ; 0x437f0000=255f
  018c: v_mul_legacy_f32_e32 v9, 0x437f0000, v29             ; 0x437f0000=255f
  0194: v_mul_legacy_f32_e32 v10, 0x437f0000, v30            ; 0x437f0000=255f
  019c: v_sub_f32_e32 v28, 1.0, v27
  01a0: v_cvt_u32_f32_e32 v8, v8
  01a4: v_cvt_u32_f32_e32 v9, v9
  01a8: v_lshl_or_b32 v8, v9, 8, v8
  01b0: v_cvt_u32_f32_e32 v9, v10
  01b4: v_lshl_or_b32 v9, v9, 16, v8
  01bc: v_and_b32_e32 v8, 0xfff, v8
  01c4: v_bfe_u32 v9, v9, 12, 12
  01cc: v_cvt_f32_u32_e32 v8, v8
  01d0: s_waitcnt vmcnt(6)
  01d4: v_lshrrev_b32_e32 v19, 3, v15
  01d8: v_cvt_f32_u32_e32 v9, v9
  01dc: v_fma_f32 v8, 0x3a000801, v8, -1.0                   ; 0x3a000801=0.0004884005f
  01e8: v_and_b32_e32 v17, 1, v19
  01ec: v_fma_f32 v9, 0x3a000801, v9, -1.0                   ; 0x3a000801=0.0004884005f
  01f8: v_sub_f32_e64 v10, 1.0, |v8|
  0200: v_cmp_le_f32_e32 vcc_lo, 0, v9
  0204: v_sub_f32_e64 v39, v10, |v9|
  020c: v_max_f32_e64 v14, -v39, -v39 clamp
  0214: v_cndmask_b32_e64 v16, v14, -v14, vcc_lo
  021c: v_cmp_le_f32_e32 vcc_lo, 0, v8
  0220: v_add_f32_e32 v9, v16, v9
  0224: v_cndmask_b32_e64 v14, v14, -v14, vcc_lo
  022c: v_and_b32_e32 v16, 15, v111
  0230: v_cmp_eq_u32_e32 vcc_lo, 1, v17
  0234: v_add_f32_e32 v8, v14, v8
  0238: v_mul_legacy_f32_e32 v14, v9, v9
  023c: v_lshlrev_b32_e64 v16, v16, 1
  0244: v_cndmask_b32_e64 v47, 0, 1.0, vcc_lo
  024c: s_mov_b32 vcc_lo, s1
  0250: v_fmac_f32_e32 v14, v8, v8
  0254: s_waitcnt vmcnt(5)
  0258: v_and_b32_e32 v34, v6, v16
  025c: s_waitcnt vmcnt(4)
  0260: v_and_b32_e32 v6, 0x7fffffff, v7
  0268: v_fmac_f32_e32 v14, v39, v39
  026c: v_cmp_ne_u32_e64 s0, 0, v34
  0274: v_rsq_f32_e32 v14, v14
  0278: v_mul_legacy_f32_e32 v19, v14, v39
  027c: v_mul_legacy_f32_e32 v30, v9, v14
  0280: v_mul_legacy_f32_e32 v29, v8, v14
  0284: s_cbranch_vccnz 48                                   ; -> L_0348
  0288: v_and_b32_e32 v7, 7, v15
  028c: s_mov_b32 s2, exec_lo
  0290: v_cmpx_eq_u32_e32 2, v7
  0294: s_cbranch_execz 7                                    ; -> L_02b4
  0298: s_waitcnt vmcnt(0)
  029c: v_mul_legacy_f32_e32 v5, 0x437f0000, v5              ; 0x437f0000=255f
  02a4: v_cvt_u32_f32_e32 v5, v5
  02a8: v_bfe_u32 v5, v5, 7, 1
  02b0: v_cvt_f32_ubyte0_e32 v31, v5
L_02b4:
  02b4: s_andn2_b32 exec_lo, s2, exec_lo
  02b8: s_cbranch_execz 34                                   ; -> L_0344
  02bc: s_waitcnt vmcnt(0)
  02c0: v_and_b32_e32 v5, 3, v15
  02c4: v_cmp_eq_u32_e32 vcc_lo, 0, v7
  02c8: v_mov_b32_e32 v31, 0
  02cc: v_cmp_eq_u32_e64 s1, 1, v5
  02d4: s_or_b32 s1, vcc_lo, s1
  02d8: s_and_saveexec_b32 s1, s1
  02dc: s_cbranch_execz 25                                   ; -> L_0344
  02e0: s_load_dwordx4 s[4:7], s[8:9], 0x540
  02e8: v_mul_legacy_f32_e32 v5, 0x437f0000, v37             ; 0x437f0000=255f
  02f0: v_mul_legacy_f32_e32 v7, 0x437f0000, v38             ; 0x437f0000=255f
  02f8: v_cvt_u32_f32_e32 v5, v5
  02fc: v_cvt_u32_f32_e32 v7, v7
  0300: v_lshl_or_b32 v5, v7, 8, v5
  0308: s_waitcnt lgkmcnt(0)
  030c: buffer_load_dword v5, v5, s[4:7], 0 idxen offset:12
  0314: v_nop
  0318: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  0320: s_waitcnt vmcnt(0)
  0324: v_lshrrev_b32_e32 v5, 16, v5
  0328: s_waitcnt lgkmcnt(0)
  032c: buffer_load_dword v5, v5, s[4:7], 0 idxen offset:24
  0334: s_waitcnt vmcnt(0)
  0338: v_cvt_f32_ubyte0_e32 v5, v5
  033c: v_mul_legacy_f32_e32 v31, 0x3b808081, v5             ; 0x3b808081=0.003921569f
L_0344:
  0344: s_mov_b32 exec_lo, s2
L_0348:
  0348: s_load_dwordx4 s[32:35], s[10:11], 0x180
  0350: s_buffer_load_dwordx8 s[24:31], s[64:67], 28
  0358: v_mov_b32_e32 v39, 0
  035c: s_waitcnt lgkmcnt(0)
  0360: v_sub_f32_e64 v109, s31, s30
  0368: v_mul_legacy_f32_e64 v99, s31, s30
  0370: s_waitcnt vmcnt(0)
  0374: v_fma_f32 v5, v109, v6, s30
  037c: v_rcp_f32_e32 v5, v5
  0380: v_mul_legacy_f32_e32 v5, v99, v5
  0384: v_mul_legacy_f32_e32 v7, v5, v59
  0388: v_mul_legacy_f32_e32 v9, v5, v68
  038c: v_mul_legacy_f32_e32 v8, v5, v87
  0390: s_and_saveexec_b32 s12, s0
  0394: s_cbranch_execz 70                                   ; -> L_04b0
  0398: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  03a0: s_buffer_load_dword s13, s[32:35], 0xc8
  03a8: s_waitcnt lgkmcnt(0)
  03ac: s_buffer_load_dword s36, s[0:3], 0x930
  03b4: s_waitcnt lgkmcnt(0)
  03b8: s_mov_b32 null, 0
  03bc: v_cmp_lg_f32_e64 s0, s36, -1.0
  03c4: s_and_b32 vcc_lo, exec_lo, s0
  03c8: s_cbranch_vccnz 5                                    ; -> L_03e0
  03cc: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  03d4: s_waitcnt lgkmcnt(0)
  03d8: s_buffer_load_dword s36, s[0:3], 0x74c
L_03e0:
  03e0: s_load_dwordx8 s[0:7], s[8:9], 0x1480
  03e8: s_load_dwordx8 s[24:31], s[8:9], 0xa60
  03f0: v_mov_b32_e32 v10, 0xc47a0000                        ; 0xc47a0000=-1000f
  03f8: s_waitcnt lgkmcnt(0)
  03fc: image_load v6, [v110,v111], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0408: image_load v39, [v110,v111], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0414: s_waitcnt vmcnt(1)
  0418: v_cmp_lt_f32_e32 vcc_lo, 0, v6
  041c: s_waitcnt vmcnt(0)
  0420: s_mov_b32 null, 0
  0424: v_cmp_lt_f32_e64 s0, 0, v39
  042c: s_or_b32 s0, vcc_lo, s0
  0430: s_and_saveexec_b32 s24, s0
  0434: s_cbranch_execz 21                                   ; -> L_048c
  0438: s_mov_b32 s25, exec_lo
  043c: v_cmpx_gt_f32_e32 v39, v6
  0440: s_cbranch_execz 7                                    ; -> L_0460
  0444: s_load_dwordx4 s[0:3], s[8:9], 0x300
  044c: s_waitcnt lgkmcnt(0)
  0450: s_buffer_load_dword s0, s[0:3], 0x370
  0458: s_waitcnt lgkmcnt(0)
  045c: v_mov_b32_e32 v10, s0
L_0460:
  0460: s_andn2_b32 exec_lo, s25, exec_lo
  0464: s_cbranch_execz 9                                    ; -> L_048c
  0468: s_buffer_load_dwordx8 s[0:7], s[64:67], 28
  0470: s_waitcnt lgkmcnt(0)
  0474: v_fma_f32 v6, v109, v6, s6
  047c: v_rcp_f32_e32 v6, v6
  0480: v_mul_legacy_f32_e32 v6, v99, v6
  0484: v_fma_f32 v10, v6, v87, -s13
L_048c:
  048c: s_mov_b32 exec_lo, s24
  0490: v_cmp_lg_f32_e32 vcc_lo, 0xc47a0000, v10             ; 0xc47a0000=-1000f
  0498: v_cndmask_b32_e32 v39, s36, v10, vcc_lo
  049c: v_sub_f32_e32 v10, s13, v8
  04a0: v_add_f32_e32 v6, v10, v39
  04a4: v_max3_f32 v39, v6, 0, 0x38d1b717                    ; 0x38d1b717=0.0001f
L_04b0:
  04b0: s_mov_b32 exec_lo, s12
  04b4: s_load_dwordx4 s[4:7], s[8:9], 0x300
  04bc: s_load_dwordx4 s[0:3], s[8:9], 0x5a0
  04c4: v_mul_legacy_f32_e32 v10, 0x437f0000, v12            ; 0x437f0000=255f
  04cc: v_mul_legacy_f32_e32 v11, 0x437f0000, v11            ; 0x437f0000=255f
  04d4: v_mul_legacy_f32_e32 v12, 0x437f0000, v35            ; 0x437f0000=255f
  04dc: v_mul_legacy_f32_e32 v16, 0x437f0000, v38            ; 0x437f0000=255f
  04e4: v_mul_legacy_f32_e32 v14, 0x437f0000, v37            ; 0x437f0000=255f
  04ec: v_cvt_u32_f32_e32 v17, v10
  04f0: v_cvt_u32_f32_e32 v26, v11
  04f4: v_cvt_u32_f32_e32 v18, v12
  04f8: v_mov_b32_e32 v53, 0
  04fc: v_mov_b32_e32 v55, 1.0
  0500: v_and_b32_e32 v11, 8, v17
  0504: v_cvt_u32_f32_e32 v38, v14
  0508: v_and_b32_e32 v40, 63, v18
  050c: v_mul_legacy_f32_e32 v21, v43, v43
  0510: v_fma_f32 v10, -v43, v43, 2.0
  0518: v_cmp_eq_u32_e32 vcc_lo, 0, v11
  051c: v_cvt_u32_f32_e32 v16, v16
  0520: v_cvt_f32_ubyte0_e32 v41, v40
  0524: s_waitcnt lgkmcnt(0)
  0528: s_buffer_load_dword s77, s[4:7], 0x5dc
  0530: v_lshlrev_b32_e32 v17, 8, v17
  0534: v_cndmask_b32_e32 v25, 0, v13, vcc_lo
  0538: v_mul_legacy_f32_e32 v32, v21, v10
  053c: v_mov_b32_e32 v12, 0
  0540: v_mov_b32_e32 v56, v53
  0544: v_mov_b32_e32 v57, v53
  0548: v_sub_f32_e32 v6, 1.0, v25
  054c: v_mov_b32_e32 v20, v19
  0550: v_mov_b32_e32 v21, v30
  0554: v_mov_b32_e32 v22, v29
  0558: v_mov_b32_e32 v35, v19
  055c: v_mul_legacy_f32_e32 v42, 0x3a83126f, v6             ; 0x3a83126f=0.001f
  0564: v_lshl_or_b32 v6, v16, 8, v38
  056c: v_and_or_b32 v16, v17, 0x700, v26
  0578: v_mov_b32_e32 v37, v30
  057c: v_mov_b32_e32 v60, v53
  0580: v_mov_b32_e32 v58, v55
  0584: v_mov_b32_e32 v50, v55
  0588: v_mov_b32_e32 v49, v53
  058c: s_waitcnt lgkmcnt(0)
  0590: s_mul_i32 s78, s77, 48
  0594: v_mov_b32_e32 v48, v53
  0598: s_add_i32 s4, s78, 16
  059c: v_mov_b32_e32 v10, v53
  05a0: s_buffer_load_dwordx4 s[0:3], s[0:3], s4
  05a8: v_mov_b32_e32 v14, v55
  05ac: v_mov_b32_e32 v11, v53
  05b0: v_mov_b32_e32 v33, v53
  05b4: v_bfe_u32 v40, v18, 6, 1
  05bc: v_mul_legacy_f32_e32 v26, 0x3c820821, v41            ; 0x3c820821=0.01587302f
  05c4: v_mov_b32_e32 v38, v29
  05c8: s_mov_b32 s36, exec_lo
  05cc: s_waitcnt lgkmcnt(0)
  05d0: v_mul_legacy_f32_e32 v93, s0, v42
  05d4: v_mul_legacy_f32_e32 v94, s1, v42
  05d8: v_mul_legacy_f32_e32 v95, s2, v42
  05dc: v_cmpx_ne_u32_e32 0x7ff, v16
  05e4: s_cbranch_execz 0x8e                                 ; -> L_0820
  05e8: s_load_dwordx4 s[24:27], s[8:9], 0x3e0
  05f0: v_mov_b32_e32 v37, v30
  05f4: v_mov_b32_e32 v38, v29
  05f8: s_mov_b32 s37, exec_lo
  05fc: s_waitcnt lgkmcnt(0)
  0600: buffer_load_dwordx3 v[10:12], v16, s[24:27], 0 idxen
  0608: buffer_load_dwordx3 v[48:50], v16, s[24:27], 0 idxen offset:12
  0610: buffer_load_dword v17, v16, s[24:27], 0 idxen offset:24
  0618: s_waitcnt vmcnt(1)
  061c: v_mul_legacy_f32_e32 v43, v11, v49
  0620: v_mul_legacy_f32_e32 v18, v50, v10
  0624: v_mul_legacy_f32_e32 v20, v49, v12
  0628: v_mul_legacy_f32_e32 v21, v48, v11
  062c: v_fmac_f32_e32 v43, v10, v48
  0630: v_fma_f32 v18, v48, v12, -v18
  0638: v_fmac_f32_e32 v43, v12, v50
  063c: v_fma_f32 v22, v49, -v43, v11
  0644: v_fma_f32 v11, v50, v11, -v20
  064c: v_mul_legacy_f32_e32 v20, v18, v18
  0650: v_fma_f32 v33, v48, -v43, v10
  0658: v_fma_f32 v10, v49, v10, -v21
  0660: v_mul_legacy_f32_e32 v35, v22, v22
  0664: v_fma_f32 v14, v50, -v43, v12
  066c: v_fmac_f32_e32 v20, v11, v11
  0670: v_fmac_f32_e32 v35, v33, v33
  0674: v_fmac_f32_e32 v20, v10, v10
  0678: v_fmac_f32_e32 v35, v14, v14
  067c: v_rsq_f32_e32 v21, v20
  0680: v_rsq_f32_e32 v20, v35
  0684: v_mov_b32_e32 v35, v19
  0688: v_mul_legacy_f32_e32 v56, v21, v11
  068c: v_mul_legacy_f32_e32 v55, v21, v18
  0690: v_mul_legacy_f32_e32 v53, v21, v10
  0694: v_mul_legacy_f32_e32 v58, v33, v20
  0698: v_mul_legacy_f32_e32 v60, v22, v20
  069c: v_mul_legacy_f32_e32 v57, v14, v20
  06a0: v_cmpx_gt_f32_e32 1.0, v13
  06a4: s_cbranch_execz 45                                   ; -> L_075c
  06a8: s_load_dwordx4 s[0:3], s[8:9], 0x15c0
  06b0: s_mov_b32 s28, 0
  06b4: s_mov_b32 s29, 0xc00000
  06bc: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  06c4: s_mov_b32 s31, 0
  06c8: v_sub_f32_e32 v13, 1.0, v13
  06cc: s_waitcnt lgkmcnt(0)
  06d0: s_buffer_load_dwordx2 s[12:13], s[0:3], 56
  06d8: s_load_dwordx8 s[0:7], s[8:9], 0x5c0
  06e0: s_waitcnt lgkmcnt(0)
  06e4: v_mul_legacy_f32_e32 v10, s13, v44
  06e8: v_mul_legacy_f32_e32 v11, s13, v45
  06ec: image_sample_lz v[10:11], v[10:11], s[0:7], s[28:31] dmask:0x3 dim:SQ_RSRC_IMG_2D
  06f4: s_waitcnt vmcnt(0)
  06f8: v_fma_f32 v11, v11, 2.0, -1.0
  0700: v_fma_f32 v10, v10, 2.0, -1.0
  0708: v_mul_legacy_f32_e32 v18, s12, v11
  070c: v_mul_legacy_f32_e32 v10, s12, v10
  0710: v_mul_legacy_f32_e32 v35, v18, v55
  0714: v_mul_legacy_f32_e32 v43, v18, v56
  0718: v_mul_legacy_f32_e32 v20, v18, v53
  071c: v_fmac_f32_e32 v35, v10, v60
  0720: v_fmac_f32_e32 v43, v10, v58
  0724: v_fmac_f32_e32 v20, v10, v57
  0728: v_fma_f32 v12, v35, v13, v30
  0730: v_fma_f32 v35, v43, v13, v29
  0738: v_fma_f32 v11, v20, v13, v19
  0740: v_mul_legacy_f32_e32 v14, v12, v12
  0744: v_fmac_f32_e32 v14, v35, v35
  0748: v_fmac_f32_e32 v14, v11, v11
  074c: v_rsq_f32_e32 v13, v14
  0750: v_mul_legacy_f32_e32 v38, v35, v13
  0754: v_mul_legacy_f32_e32 v37, v12, v13
  0758: v_mul_legacy_f32_e32 v35, v11, v13
L_075c:
  075c: s_mov_b32 exec_lo, s37
  0760: v_mov_b32_e32 v10, 0
  0764: v_mov_b32_e32 v14, 1.0
  0768: v_mov_b32_e32 v12, 0
  076c: v_mov_b32_e32 v20, v19
  0770: v_mov_b32_e32 v21, v30
  0774: v_mov_b32_e32 v11, v10
  0778: v_mov_b32_e32 v33, v10
  077c: v_mov_b32_e32 v22, v29
  0780: s_mov_b32 s12, exec_lo
  0784: s_waitcnt vmcnt(0)
  0788: v_cmpx_ne_u32_e32 -1, v17
  078c: s_cbranch_execz 36                                   ; -> L_0820
  0790: s_nop 0
  0794: s_nop 0
  0798: s_nop 0
  079c: buffer_load_dword v10, v16, s[24:27], 0 idxen offset:28
  07a4: s_load_dwordx4 s[0:3], s[8:9], 0x120
  07ac: v_nop
  07b0: s_load_dwordx4 s[24:27], s[8:9], 0x420
  07b8: s_load_dwordx4 s[4:7], s[8:9], 0x15c0
  07c0: v_mov_b32_e32 v20, v50
  07c4: v_mov_b32_e32 v21, v49
  07c8: v_mov_b32_e32 v22, v48
  07cc: s_waitcnt lgkmcnt(0)
  07d0: buffer_load_dword v43, v17, s[0:3], 0 idxen offset:316
  07d8: buffer_load_dword v12, v17, s[24:27], 0 idxen offset:8
  07e0: buffer_load_dword v11, v17, s[24:27], 0 idxen offset:12
  07e8: buffer_load_dword v14, v17, s[0:3], 0 idxen offset:312
  07f0: v_nop
  07f4: s_buffer_load_dword s0, s[4:7], 16
  07fc: s_waitcnt vmcnt(4)
  0800: v_cmp_lt_f32_e32 vcc_lo, 0, v10
  0804: v_cndmask_b32_e64 v17, 0, 1.0, vcc_lo
  080c: v_mul_legacy_f32_e32 v17, v17, v36
  0810: s_waitcnt vmcnt(3)
  0814: v_mul_legacy_f32_e32 v13, v17, v43
  0818: s_waitcnt lgkmcnt(0)
  081c: v_mul_legacy_f32_e32 v33, s0, v13
L_0820:
  0820: s_mov_b32 exec_lo, s36
  0824: s_load_dwordx4 s[0:3], s[8:9], 0x15c0
  082c: v_mul_legacy_f32_e32 v13, v37, v37
  0830: v_cmp_lt_f32_e32 vcc_lo, 0x3ca0a0a1, v25             ; 0x3ca0a0a1=0.01960784f
  0838: v_mov_b32_e32 v54, 1.0
  083c: v_mov_b32_e32 v96, 0x623
  0844: v_mov_b32_e32 v18, v37
  0848: v_fmac_f32_e32 v13, v38, v38
  084c: v_mov_b32_e32 v17, v38
  0850: v_fmac_f32_e32 v13, v35, v35
  0854: v_rsq_f32_e32 v36, v13
  0858: v_mov_b32_e32 v13, v28
  085c: s_waitcnt lgkmcnt(0)
  0860: s_buffer_load_dwordx4 s[48:51], s[0:3], 64
  0868: s_load_dwordx4 s[0:3], s[8:9], 0x15c0
  0870: v_mul_legacy_f32_e32 v41, v36, v38
  0874: v_mul_legacy_f32_e32 v42, v36, v37
  0878: v_mul_legacy_f32_e32 v43, v36, v35
  087c: v_mov_b32_e32 v36, 0
  0880: v_mov_b32_e32 v51, v36
  0884: v_mov_b32_e32 v52, v36
  0888: s_waitcnt lgkmcnt(0)
  088c: s_buffer_load_dword s12, s[0:3], 48
  0894: s_mov_b32 null, 0
  0898: v_cmp_ne_u32_e64 s0, 0x7ff, v16
  08a4: v_mov_b32_e32 v16, v35
  08a8: s_and_b32 s0, vcc_lo, s0
  08ac: s_and_saveexec_b32 s4, s0
  08b0: s_cbranch_execz 97                                   ; -> L_0a38
  08b4: s_load_dwordx4 s[0:3], s[8:9], 0x15c0
  08bc: v_fma_f32 v13, v45, 2.0, -1.0
  08c4: v_fma_f32 v17, v44, 2.0, -1.0
  08cc: v_mov_b32_e32 v96, 0xe27
  08d4: v_mul_legacy_f32_e32 v16, v13, v13
  08d8: v_mul_legacy_f32_e32 v18, v60, v17
  08dc: v_mul_legacy_f32_e32 v36, v58, v17
  08e0: v_fmac_f32_e32 v16, v17, v17
  08e4: v_fmac_f32_e32 v18, v55, v13
  08e8: v_mul_legacy_f32_e32 v17, v57, v17
  08ec: v_fmac_f32_e32 v36, v56, v13
  08f0: v_sqrt_f32_e32 v16, v16
  08f4: v_mul_legacy_f32_e32 v44, v18, v18
  08f8: v_fmac_f32_e32 v17, v53, v13
  08fc: s_waitcnt lgkmcnt(0)
  0900: s_buffer_load_dwordx4 s[0:3], s[0:3], 80
  0908: v_fmac_f32_e32 v44, v36, v36
  090c: v_fmac_f32_e32 v44, v17, v17
  0910: s_waitcnt lgkmcnt(0)
  0914: v_mul_legacy_f32_e64 v13, s0, v16 clamp
  091c: v_rsq_f32_e32 v16, v44
  0920: v_log_f32_e32 v13, v13
  0924: v_fma_f32 v44, -v18, v16, -v49
  092c: v_fma_f32 v45, -v36, v16, -v48
  0934: v_fma_f32 v51, -v17, v16, -v50
  093c: v_mul_legacy_f32_e32 v18, v18, v16
  0940: v_mul_legacy_f32_e32 v36, v36, v16
  0944: v_mul_legacy_f32_e32 v13, s2, v13
  0948: v_fmac_f32_e32 v49, s1, v44
  094c: v_mul_legacy_f32_e32 v44, s1, v44
  0950: v_fmac_f32_e32 v48, s1, v45
  0954: v_mul_legacy_f32_e32 v45, s1, v45
  0958: v_exp_f32_e32 v13, v13
  095c: v_fmac_f32_e32 v50, s1, v51
  0960: v_mul_legacy_f32_e32 v16, v17, v16
  0964: v_fmac_f32_e64 v49, -v13, v44
  096c: v_mul_legacy_f32_e32 v44, s1, v51
  0970: v_fmac_f32_e64 v48, -v13, v45
  0978: v_mul_legacy_f32_e32 v45, v49, v49
  097c: v_fmac_f32_e64 v50, -v13, v44
  0984: v_fmac_f32_e32 v45, v48, v48
  0988: v_fmac_f32_e32 v45, v50, v50
  098c: v_rsq_f32_e32 v13, v45
  0990: v_mul_legacy_f32_e32 v44, v49, v13
  0994: v_mul_legacy_f32_e32 v45, v48, v13
  0998: v_fma_f32 v49, v49, v13, -v30
  09a0: v_mul_legacy_f32_e32 v17, v50, v13
  09a4: v_fma_f32 v48, v48, v13, -v29
  09ac: v_mul_legacy_f32_e32 v51, v18, v44
  09b0: v_fma_f32 v13, v50, v13, -v19
  09b8: v_fmac_f32_e32 v30, v49, v25
  09bc: v_fmac_f32_e32 v29, v48, v25
  09c0: v_fma_f32 v51, -v36, v45, -v51
  09c8: v_fmac_f32_e32 v19, v13, v25
  09cc: v_mul_legacy_f32_e32 v48, v30, v30
  09d0: v_mov_b32_e32 v13, s48
  09d4: v_fmac_f32_e64 v51, -v16, v17
  09dc: v_fmac_f32_e32 v48, v29, v29
  09e0: v_fma_f32 v44, -v44, v51, -v18
  09e8: v_fma_f32 v45, -v45, v51, -v36
  09f0: v_fmac_f32_e32 v48, v19, v19
  09f4: v_fma_f32 v49, -v17, v51, -v16
  09fc: v_mul_legacy_f32_e32 v18, v44, v44
  0a00: v_rsq_f32_e32 v36, v48
  0a04: v_fmac_f32_e32 v18, v45, v45
  0a08: v_fmac_f32_e32 v18, v49, v49
  0a0c: v_mul_legacy_f32_e32 v16, v36, v19
  0a10: v_mul_legacy_f32_e32 v17, v36, v29
  0a14: v_rsq_f32_e32 v48, v18
  0a18: v_mul_legacy_f32_e32 v18, v36, v30
  0a1c: v_mov_b32_e32 v36, s49
  0a20: v_mov_b32_e32 v29, v17
  0a24: v_mov_b32_e32 v19, v16
  0a28: v_mov_b32_e32 v30, v18
  0a2c: v_mul_legacy_f32_e32 v54, v49, v48
  0a30: v_mul_legacy_f32_e32 v51, v44, v48
  0a34: v_mul_legacy_f32_e32 v52, v45, v48
L_0a38:
  0a38: s_mov_b32 exec_lo, s4
  0a3c: v_sub_f32_e32 v55, 1.0, v46
  0a40: s_mov_b32 s0, exec_lo
  0a44: v_cmpx_ne_u32_e32 0, v40
  0a48: s_cbranch_execz 14                                   ; -> L_0a84
  0a4c: v_mul_legacy_f32_e32 v44, v30, v30
  0a50: v_mul_legacy_f32_e32 v45, v18, v18
  0a54: v_fmac_f32_e32 v44, v29, v29
  0a58: v_fmac_f32_e32 v45, v17, v17
  0a5c: v_fmac_f32_e32 v44, v19, v19
  0a60: v_fmac_f32_e32 v45, v16, v16
  0a64: v_rsq_f32_e32 v44, v44
  0a68: v_rsq_f32_e32 v45, v45
  0a6c: v_mul_legacy_f32_e32 v29, v44, v29
  0a70: v_mul_legacy_f32_e32 v30, v44, v30
  0a74: v_mul_legacy_f32_e32 v19, v44, v19
  0a78: v_mul_legacy_f32_e32 v17, v45, v17
  0a7c: v_mul_legacy_f32_e32 v18, v45, v18
  0a80: v_mul_legacy_f32_e32 v16, v45, v16
L_0a84:
  0a84: s_mov_b32 exec_lo, s0
  0a88: v_or_b32_e32 v34, v40, v34
  0a8c: s_mov_b32 s13, exec_lo
  0a90: v_cmpx_eq_u32_e32 0, v34
  0a94: s_cbranch_execz 0xe1                                 ; -> L_0e1c
  0a98: s_load_dwordx4 s[0:3], s[10:11], 0x80
  0aa0: v_log_f32_e32 v34, 0
  0aa4: v_mul_legacy_f32_e32 v40, 0x403504f3, v5             ; 0x403504f3=2.828427f
  0aac: v_mul_legacy_f32_e32 v34, 0x3e4ccccd, v34            ; 0x3e4ccccd=0.2f
  0ab4: v_exp_f32_e32 v34, v34
  0ab8: s_waitcnt lgkmcnt(0)
  0abc: s_buffer_load_dwordx2 s[0:1], s[0:3], null
  0ac4: s_waitcnt lgkmcnt(0)
  0ac8: v_mul_legacy_f32_e32 v44, s0, v40
  0acc: v_mul_legacy_f32_e32 v40, s1, v40
  0ad0: v_rcp_f32_e32 v44, v44
  0ad4: v_rcp_f32_e32 v40, v40
  0ad8: v_mul_legacy_f32_e32 v44, 0x399d4952, v44            ; 0x399d4952=0.0003f
  0ae0: v_mul_legacy_f32_e32 v40, 0x399d4952, v40            ; 0x399d4952=0.0003f
  0ae8: v_mul_legacy_f32_e32 v44, v34, v44
  0aec: v_mul_legacy_f32_e32 v40, v34, v40
  0af0: v_mul_legacy_f32_e32 v34, s68, v44
  0af4: v_mul_legacy_f32_e32 v40, s69, v40
  0af8: v_cmp_lt_f32_e32 vcc_lo, 0, v34
  0afc: s_mov_b32 null, 0
  0b00: v_cmp_lt_f32_e64 s0, 0, v40
  0b08: s_and_b32 s0, vcc_lo, s0
  0b0c: s_and_saveexec_b32 s24, s0
  0b10: s_cbranch_execz 0xc2                                 ; -> L_0e1c
  0b14: s_load_dwordx8 s[0:7], s[8:9], 0x1120
  0b1c: v_and_b32_e32 v44, 63, v110
  0b20: v_and_b32_e32 v45, 63, v111
  0b24: v_mov_b32_e32 v48, 0
  0b28: s_mov_b32 s25, 1
  0b2c: s_waitcnt lgkmcnt(0)
  0b30: image_load v44, [v44,v45,v48], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  0b3c: v_nop
  0b40: s_load_dwordx4 s[0:3], s[8:9], 0x300
  0b48: s_mov_b32 s4, 0x19660d
  0b50: s_waitcnt lgkmcnt(0)
  0b54: s_buffer_load_dword s0, s[0:3], 0x5f0
  0b5c: s_waitcnt lgkmcnt(0)
  0b60: s_mul_i32 s0, s0, s4
  0b64: s_add_i32 s0, s0, 0x3c6ef35f                         ; 0x3c6ef35f=0.01458439f
  0b6c: s_waitcnt vmcnt(0)
  0b70: v_mul_legacy_f32_e32 v44, 0x41000000, v44            ; 0x41000000=8f
  0b78: v_cvt_u32_f32_e32 v44, v44
  0b7c: v_add_nc_u32_e32 v44, s0, v44
  0b80: v_mul_lo_u32 v44, v44, s4
  0b88: v_add_nc_u32_e32 v44, 0x3c6ef35f, v44                ; 0x3c6ef35f=0.01458439f
  0b90: v_mul_lo_u32 v48, v44, s4
  0b98: v_lshrrev_b32_e32 v45, 16, v44
  0b9c: v_add_nc_u32_e32 v48, s0, v48
  0ba0: v_xor_b32_sdwa v48, v48, v48 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0ba8: v_mul_lo_u32 v49, v48, s4
  0bb0: v_xad_u32 v44, v45, v44, v49
  0bb8: v_mul_lo_u32 v45, v44, s4
  0bc0: v_add_nc_u32_e32 v45, v45, v48
  0bc4: v_xor_b32_sdwa v45, v45, v45 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0bcc: s_nop 0
L_0bd0:
  0bd0: v_cvt_f32_u32_e32 v48, s25
  0bd4: s_add_i32 s3, s25, 1
  0bd8: v_xor_b32_sdwa v49, v44, v44 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:WORD_1
  0be0: v_cvt_f32_u32_e32 v50, s3
  0be4: s_add_i32 s2, s25, 2
  0be8: v_add_f32_e32 v48, 0.5, v48
  0bec: v_cvt_f32_u32_e32 v57, s2
  0bf0: v_cvt_f32_u32_e32 v63, v49
  0bf4: v_add_f32_e32 v50, 0.5, v50
  0bf8: s_brev_b32 s1, s25
  0bfc: v_mul_legacy_f32_e32 v48, 0x3de38e39, v48            ; 0x3de38e39=0.1111111f
  0c04: s_add_i32 s0, s25, 3
  0c08: v_xor_b32_e32 v56, s1, v45
  0c0c: v_cvt_f32_u32_e32 v58, s0
  0c10: v_mul_legacy_f32_e32 v50, 0x3de38e39, v50            ; 0x3de38e39=0.1111111f
  0c18: v_fmac_f32_e32 v48, 0x37800000, v63                  ; 0x37800000=1.525879e-05f
  0c20: v_add_f32_e32 v57, 0.5, v57
  0c24: s_brev_b32 s3, s3
  0c28: v_cvt_f32_u32_e32 v49, v56
  0c2c: v_add_f32_e32 v58, 0.5, v58
  0c30: v_fract_f32_e32 v48, v48
  0c34: v_fmac_f32_e32 v50, 0x37800000, v63                  ; 0x37800000=1.525879e-05f
  0c3c: v_mul_legacy_f32_e32 v57, 0x3de38e39, v57            ; 0x3de38e39=0.1111111f
  0c44: v_xor_b32_e32 v61, s3, v45
  0c48: s_brev_b32 s1, s2
  0c4c: v_fma_f32 v49, 0x30000000, v49, -1.0                 ; 0x30000000=f16(0,0.125)
  0c58: v_xor_b32_e32 v62, s1, v45
  0c5c: v_fma_f32 v48, v48, 2.0, -1.0
  0c64: v_cvt_f32_u32_e32 v56, v61
  0c68: v_fract_f32_e32 v50, v50
  0c6c: v_mul_legacy_f32_e32 v58, 0x3de38e39, v58            ; 0x3de38e39=0.1111111f
  0c74: v_fmac_f32_e32 v57, 0x37800000, v63                  ; 0x37800000=1.525879e-05f
  0c7c: s_brev_b32 s0, s0
  0c80: v_fma_f32 v56, 0x30000000, v56, -1.0                 ; 0x30000000=f16(0,0.125)
  0c8c: v_fma_f32 v50, v50, 2.0, -1.0
  0c94: v_fmac_f32_e32 v58, 0x37800000, v63                  ; 0x37800000=1.525879e-05f
  0c9c: v_fract_f32_e32 v57, v57
  0ca0: v_cvt_f32_u32_e32 v62, v62
  0ca4: v_xor_b32_e32 v63, s0, v45
  0ca8: v_add_f32_e64 v53, s68, -1.0
  0cb0: v_fma_f32 v48, v48, v34, v97
  0cb8: v_add_f32_e64 v60, s69, -1.0
  0cc0: v_fma_f32 v49, v49, v40, v98
  0cc8: v_fma_f32 v56, v56, v40, v98
  0cd0: v_fma_f32 v57, v57, 2.0, -1.0
  0cd8: v_med3_f32 v48, v48, 0, v53
  0ce0: v_fma_f32 v62, 0x30000000, v62, -1.0                 ; 0x30000000=f16(0,0.125)
  0cec: v_med3_f32 v49, v49, 0, v60
  0cf4: v_fract_f32_e32 v58, v58
  0cf8: v_cvt_f32_u32_e32 v63, v63
  0cfc: v_fma_f32 v50, v50, v34, v97
  0d04: v_med3_f32 v56, v56, 0, v60
  0d0c: v_fma_f32 v62, v62, v40, v98
  0d14: v_fma_f32 v57, v57, v34, v97
  0d1c: v_fma_f32 v63, 0x30000000, v63, -1.0                 ; 0x30000000=f16(0,0.125)
  0d28: v_med3_f32 v61, v50, 0, v53
  0d30: v_fma_f32 v58, v58, 2.0, -1.0
  0d38: v_cvt_i32_f32_e32 v49, v49
  0d3c: v_cvt_i32_f32_e32 v48, v48
  0d40: v_med3_f32 v62, v62, 0, v60
  0d48: v_fma_f32 v63, v63, v40, v98
  0d50: v_cvt_i32_f32_e32 v61, v61
  0d54: v_cvt_i32_f32_e32 v56, v56
  0d58: image_load v[48:50], [v48,v49], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0d64: v_med3_f32 v64, v57, 0, v53
  0d6c: v_fma_f32 v65, v58, v34, v97
  0d74: v_med3_f32 v63, v63, 0, v60
  0d7c: image_load v[56:58], [v61,v56], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0d88: v_cvt_i32_f32_e32 v62, v62
  0d8c: v_cvt_i32_f32_e32 v61, v64
  0d90: v_med3_f32 v53, v65, 0, v53
  0d98: v_cvt_i32_f32_e32 v63, v63
  0d9c: s_add_i32 s25, s25, 4
  0da0: image_load v[60:62], [v61,v62], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0dac: v_cvt_i32_f32_e32 v53, v53
  0db0: s_cmp_eq_u32 s25, 9
  0db4: image_load v[63:65], [v53,v63], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0dc0: s_waitcnt vmcnt(3)
  0dc4: v_add_f32_e32 v2, v48, v2
  0dc8: v_add_f32_e32 v3, v49, v3
  0dcc: v_add_f32_e32 v4, v50, v4
  0dd0: s_waitcnt vmcnt(2)
  0dd4: v_add_f32_e32 v2, v56, v2
  0dd8: v_add_f32_e32 v3, v57, v3
  0ddc: v_add_f32_e32 v4, v58, v4
  0de0: s_waitcnt vmcnt(1)
  0de4: v_add_f32_e32 v2, v60, v2
  0de8: v_add_f32_e32 v3, v61, v3
  0dec: v_add_f32_e32 v4, v62, v4
  0df0: s_waitcnt vmcnt(0)
  0df4: v_add_f32_e32 v2, v63, v2
  0df8: v_add_f32_e32 v3, v64, v3
  0dfc: v_add_f32_e32 v4, v65, v4
  0e00: s_cbranch_scc0 -141                                  ; -> L_0bd0
  0e04: v_mul_legacy_f32_e32 v2, 0x3de38e39, v2              ; 0x3de38e39=0.1111111f
  0e0c: v_mul_legacy_f32_e32 v3, 0x3de38e39, v3              ; 0x3de38e39=0.1111111f
  0e14: v_mul_legacy_f32_e32 v4, 0x3de38e39, v4              ; 0x3de38e39=0.1111111f
L_0e1c:
  0e1c: s_mov_b32 exec_lo, s13
  0e20: v_lshrrev_b32_e32 v34, 11, v96
  0e24: v_mov_b32_e32 v56, v32
  0e28: v_mov_b32_e32 v57, v32
  0e2c: s_mov_b32 s0, exec_lo
  0e30: v_and_b32_e32 v34, 1, v34
  0e34: v_cmpx_eq_u32_e32 1, v34
  0e38: s_cbranch_execz 31                                   ; -> L_0eb8
  0e3c: v_mul_legacy_f32_e32 v45, 0x3f372474, v3             ; 0x3f372474=0.7154f
  0e44: v_mul_legacy_f32_e32 v40, s50, v25
  0e48: v_sub_f32_e32 v44, v2, v32
  0e4c: v_sub_f32_e32 v48, v4, v32
  0e50: v_fma_f32 v25, -s50, v25, 1.0 clamp
  0e58: v_fmac_f32_e32 v45, 0x3e59999a, v2                   ; 0x3e59999a=0.2125f
  0e60: v_fma_f32 v44, v40, v44, v32
  0e68: v_fmac_f32_e32 v45, 0x3d93a92a, v4                   ; 0x3d93a92a=0.0721f
  0e70: v_add_f32_e32 v34, 0xbb03126f, v45                   ; 0xbb03126f=-0.002f
  0e78: v_sub_f32_e32 v45, v3, v32
  0e7c: v_mul_legacy_f32_e64 v34, 0x43a6aaab, v34 clamp      ; 0x43a6aaab=333.3333f
  0e88: v_fma_f32 v45, v40, v45, v32
  0e90: v_fmac_f32_e32 v32, v40, v48
  0e94: v_mul_legacy_f32_e32 v2, v34, v2
  0e98: v_mul_legacy_f32_e32 v3, v34, v3
  0e9c: v_mul_legacy_f32_e32 v4, v34, v4
  0ea0: v_mul_legacy_f32_e32 v57, v44, v34
  0ea4: v_mul_legacy_f32_e32 v56, v45, v34
  0ea8: v_mul_legacy_f32_e32 v2, v2, v25
  0eac: v_mul_legacy_f32_e32 v3, v3, v25
  0eb0: v_mul_legacy_f32_e32 v4, v4, v25
  0eb4: v_mul_legacy_f32_e32 v32, v32, v34
L_0eb8:
  0eb8: s_mov_b32 exec_lo, s0
  0ebc: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  0ec4: s_buffer_load_dwordx4 s[52:55], s[32:35], 0xc0
  0ecc: s_waitcnt lgkmcnt(0)
  0ed0: s_buffer_load_dwordx4 s[60:63], s[0:3], 0x730
  0ed8: s_buffer_load_dword s13, s[0:3], 0x73c
  0ee0: s_buffer_load_dwordx4 s[56:59], s[0:3], 0x740
  0ee8: v_subrev_f32_e32 v25, s52, v7
  0eec: v_subrev_f32_e32 v112, s53, v9
  0ef0: s_waitcnt lgkmcnt(0)
  0ef4: v_mov_b32_e32 v34, s62
  0ef8: v_mov_b32_e32 v44, s61
  0efc: v_mov_b32_e32 v50, s58
  0f00: v_mov_b32_e32 v49, s57
  0f04: v_mov_b32_e32 v45, s56
  0f08: v_mov_b32_e32 v40, s60
  0f0c: s_and_b32 s0, s13, 8
  0f10: s_cmp_eq_u32 s0, 0
  0f14: s_cbranch_scc1 0x64                                  ; -> L_10a8
  0f18: s_load_dwordx4 s[0:3], s[8:9], 0x1680
  0f20: s_movk_i32 s72, 0x92
  0f24: s_mov_b32 s73, 0xc00000
  0f2c: s_mov_b32 s74, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0f34: s_mov_b32 s75, 0
  0f38: s_waitcnt lgkmcnt(0)
  0f3c: s_buffer_load_dwordx8 s[0:7], s[0:3], null
  0f44: s_load_dwordx8 s[16:23], s[8:9], 0x860
  0f4c: s_load_dwordx8 s[32:39], s[8:9], 0xe80
  0f54: s_load_dwordx8 s[24:31], s[8:9], 0x6e0
  0f5c: s_load_dwordx8 s[40:47], s[8:9], 0x1380
  0f64: s_waitcnt lgkmcnt(0)
  0f68: v_rcp_f32_e32 v34, s6
  0f6c: v_subrev_f32_e32 v48, s4, v25
  0f70: v_subrev_f32_e32 v49, s5, v112
  0f74: v_subrev_f32_e32 v50, s0, v25
  0f78: v_subrev_f32_e32 v53, s1, v112
  0f7c: v_rcp_f32_e32 v40, s7
  0f80: v_rcp_f32_e32 v44, s2
  0f84: v_mul_legacy_f32_e32 v34, v48, v34
  0f88: v_rcp_f32_e32 v45, s3
  0f8c: v_fma_f32 v40, -v49, v40, 1.0
  0f94: v_mul_legacy_f32_e32 v44, v50, v44
  0f98: v_fma_f32 v45, -v53, v45, 1.0
  0fa0: image_sample_lz v[60:63], [v34,v40], s[32:39], s[72:75] dmask:0xf dim:SQ_RSRC_IMG_2D
  0fac: image_sample_lz v[64:67], v[44:45], s[16:23], s[72:75] dmask:0xf dim:SQ_RSRC_IMG_2D
  0fb4: image_sample_lz v[69:72], [v34,v40], s[40:47], s[72:75] dmask:0xf dim:SQ_RSRC_IMG_2D
  0fc0: image_sample_lz v[73:76], v[44:45], s[24:31], s[72:75] dmask:0xf dim:SQ_RSRC_IMG_2D
  0fc8: v_mul_legacy_f32_e64 v34, s6, 0.5
  0fd0: v_mul_legacy_f32_e64 v40, s7, 0.5
  0fd8: v_rcp_f32_e32 v44, v34
  0fdc: v_subrev_f32_e32 v34, v34, v25
  0fe0: v_rcp_f32_e32 v45, v40
  0fe4: v_subrev_f32_e32 v40, v40, v112
  0fe8: v_subrev_f32_e32 v34, s4, v34
  0fec: v_subrev_f32_e32 v40, s5, v40
  0ff0: v_mul_legacy_f32_e64 v34, |v34|, v44 clamp
  0ff8: v_mul_legacy_f32_e64 v40, |v40|, v45 clamp
  1000: v_max_f32_e32 v34, v34, v40
  1004: v_add_f32_e32 v34, 0xbf4ccccd, v34                   ; 0xbf4ccccd=-0.8f
  100c: v_mul_legacy_f32_e64 v34, 0x40a00001, v34 clamp      ; 0x40a00001=5f
  1018: v_madak_f32 v40, -2.0, v34, 0x40400000               ; 0x40400000=3f
  1020: v_mul_legacy_f32_e32 v34, v34, v34
  1024: v_mul_legacy_f32_e32 v34, v34, v40
  1028: s_waitcnt vmcnt(2)
  102c: v_sub_f32_e32 v40, v64, v60
  1030: v_sub_f32_e32 v44, v65, v61
  1034: v_sub_f32_e32 v45, v66, v62
  1038: v_sub_f32_e32 v48, v67, v63
  103c: s_waitcnt vmcnt(0)
  1040: v_sub_f32_e32 v49, v73, v69
  1044: v_sub_f32_e32 v50, v74, v70
  1048: v_sub_f32_e32 v53, v75, v71
  104c: v_sub_f32_e32 v58, v76, v72
  1050: v_fma_f32 v40, v34, v40, v60
  1058: v_fma_f32 v48, v34, v48, v63
  1060: v_fma_f32 v44, v34, v44, v61
  1068: v_fma_f32 v45, v34, v45, v62
  1070: v_fma_f32 v49, v34, v49, v69
  1078: v_fma_f32 v50, v34, v50, v70
  1080: v_fma_f32 v58, v34, v58, v72
  1088: v_fma_f32 v53, v34, v53, v71
  1090: v_mul_legacy_f32_e32 v34, v45, v48
  1094: v_mul_legacy_f32_e32 v40, v40, v48
  1098: v_mul_legacy_f32_e32 v44, v44, v48
  109c: v_mul_legacy_f32_e32 v45, v49, v58
  10a0: v_mul_legacy_f32_e32 v49, v50, v58
  10a4: v_mul_legacy_f32_e32 v50, v53, v58
L_10a8:
  10a8: s_and_b32 s0, s13, 40
  10ac: s_cmp_lg_u32 s0, 40
  10b0: s_cbranch_scc1 6                                     ; -> L_10cc
  10b4: v_mul_legacy_f32_e32 v40, s60, v40
  10b8: v_mul_legacy_f32_e32 v44, s61, v44
  10bc: v_mul_legacy_f32_e32 v34, s62, v34
  10c0: v_mul_legacy_f32_e32 v45, s56, v45
  10c4: v_mul_legacy_f32_e32 v49, s57, v49
  10c8: v_mul_legacy_f32_e32 v50, s58, v50
L_10cc:
  10cc: s_and_b32 s0, s13, 16
  10d0: s_cmp_eq_u32 s0, 0
  10d4: s_cbranch_scc1 18                                    ; -> L_1120
  10d8: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  10e0: s_waitcnt lgkmcnt(0)
  10e4: s_buffer_load_dwordx8 s[0:7], s[0:3], 0x700
  10ec: s_waitcnt lgkmcnt(0)
  10f0: v_sub_f32_e32 v48, s0, v40
  10f4: v_sub_f32_e32 v53, s1, v44
  10f8: v_sub_f32_e32 v58, s2, v34
  10fc: v_sub_f32_e32 v60, s4, v45
  1100: v_sub_f32_e32 v61, s5, v49
  1104: v_sub_f32_e32 v62, s6, v50
  1108: v_fmac_f32_e32 v40, s3, v48
  110c: v_fmac_f32_e32 v44, s3, v53
  1110: v_fmac_f32_e32 v34, s3, v58
  1114: v_fmac_f32_e32 v45, s3, v60
  1118: v_fmac_f32_e32 v49, s3, v61
  111c: v_fmac_f32_e32 v50, s3, v62
L_1120:
  1120: v_mul_legacy_f32_e32 v48, 0x41700000, v4             ; 0x41700000=15f
  1128: s_load_dwordx4 s[16:19], s[8:9], 0x2c0
  1130: s_load_dwordx8 s[0:7], s[8:9], 0xba0
  1138: s_mov_b32 s13, 0x3d700000                            ; 0x3d700000=0.05859375f
  1140: s_mov_b32 s31, 0
  1144: v_max_f32_e32 v48, 0, v48
  1148: v_fma_f32 v53, v2, s13, 0x3b000000                   ; 0x3b000000=0.001953125f
  1154: s_mov_b32 s13, 0x3f700000                            ; 0x3f700000=0.9375f
  115c: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1164: v_fma_f32 v62, v3, s13, 0x3d000000                   ; 0x3d000000=0.03125f
  1170: v_floor_f32_e32 v58, v48
  1174: v_mov_b32_e32 v60, v53
  1178: s_mov_b32 s29, 0xc00000
  1180: s_movk_i32 s28, 0x92
  1184: v_fract_f32_e32 v48, v48
  1188: v_add_f32_e32 v61, 1.0, v58
  118c: v_fmac_f32_e32 v60, 0x3d800000, v58                  ; 0x3d800000=0.0625f
  1194: v_mul_legacy_f32_e32 v58, v18, v54
  1198: v_subrev_f32_e32 v113, s54, v8
  119c: v_fmac_f32_e32 v53, 0x3d800000, v61                  ; 0x3d800000=0.0625f
  11a4: s_waitcnt lgkmcnt(0)
  11a8: image_sample_lz v[74:76], [v60,v62], s[0:7], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  11b4: v_fma_f32 v58, v16, v51, -v58
  11bc: image_sample_lz v[70:72], [v53,v62], s[0:7], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  11c8: v_mul_legacy_f32_e32 v53, v16, v52
  11cc: v_mul_legacy_f32_e32 v60, v17, v51
  11d0: v_mul_legacy_f32_e32 v62, v68, v68
  11d4: s_mov_b32 s2, 0xbf733333                             ; 0xbf733333=-0.95f
  11dc: s_buffer_load_dword s0, s[16:19], 0x144
  11e4: v_fma_f32 v53, v17, v54, -v53
  11ec: v_fma_f32 v63, v18, v52, -v60
  11f4: v_fmac_f32_e32 v62, v59, v59
  11f8: v_med3_f32 v36, v36, s2, 0x3f733333                  ; 0x3f733333=0.95f
  1204: s_buffer_load_dword s1, s[16:19], 0x1f8
  120c: v_mul_legacy_f32_e32 v61, v53, v53
  1210: v_fmac_f32_e32 v62, v87, v87
  1214: v_mul_legacy_f32_e32 v60, v36, v55
  1218: v_fmac_f32_e32 v61, v58, v58
  121c: v_rsq_f32_e32 v89, v62
  1220: v_cmp_gt_f32_e32 vcc_lo, 0, v60
  1224: v_fmac_f32_e32 v61, v63, v63
  1228: v_rsq_f32_e32 v64, v61
  122c: v_mul_legacy_f32_e32 v62, v89, v87
  1230: v_mul_legacy_f32_e32 v65, v89, v68
  1234: v_mul_legacy_f32_e32 v66, v89, v59
  1238: s_waitcnt lgkmcnt(0)
  123c: s_lshr_b32 s1, s1, 16
  1240: v_cvt_f32_f16_e32 v36, s1
  1244: v_mul_legacy_f32_e32 v79, v65, v21
  1248: v_mul_legacy_f32_e32 v80, v65, v42
  124c: v_mul_legacy_f32_e32 v61, v64, v53
  1250: v_mul_legacy_f32_e32 v63, v64, v63
  1254: v_mul_legacy_f32_e32 v64, v64, v58
  1258: v_sub_f32_e32 v36, 0x3f010101, v36                   ; 0x3f010101=0.5039216f
  1260: v_fma_f32 v83, -v66, v41, -v80
  1268: v_cndmask_b32_e32 v53, v61, v51, vcc_lo
  126c: v_cndmask_b32_e32 v67, v63, v54, vcc_lo
  1270: v_cndmask_b32_e32 v58, v64, v52, vcc_lo
  1274: v_rcp_f32_e32 v36, v36
  1278: v_fma_f32 v79, -v66, v22, -v79
  1280: v_mul_legacy_f32_e32 v69, v53, v62
  1284: v_mul_legacy_f32_e32 v77, v67, v66
  1288: v_mul_legacy_f32_e32 v73, v58, v65
  128c: v_fmac_f32_e32 v80, v66, v41
  1290: v_mul_legacy_f32_e32 v86, v65, v30
  1294: v_fma_f32 v69, v67, v65, -v69
  129c: v_fma_f32 v77, v58, v62, -v77
  12a4: v_fma_f32 v73, v53, v66, -v73
  12ac: v_readfirstlane_b32 s1, v36
  12b0: v_mul_legacy_f32_e64 v36, 0x3eaaaaab, s51            ; 0x3eaaaaab=0.3333333f
  12bc: v_fma_f32 v78, -v69, v67, -v18
  12c4: v_fma_f32 v88, -v66, v29, -v86
  12cc: v_fmac_f32_e64 v80, v62, v43 mul:2
  12d4: v_cmp_class_f32_e64 vcc_lo, s1, 0x204
  12e0: v_fmac_f32_e64 v79, -v62, v20
  12e8: v_fmac_f32_e32 v78, v73, v58
  12ec: v_fma_f32 v73, -v73, v53, -v17
  12f4: v_fma_f32 v58, -v77, v58, -v16
  12fc: v_fmac_f32_e64 v83, -v62, v43
  1304: v_and_b32_e32 v102, 0x7fffffff, v79
  130c: v_mul_legacy_f32_e32 v79, v80, v42
  1310: v_fmac_f32_e32 v73, v77, v67
  1314: v_fma_f32 v67, |v60|, v78, v18
  131c: v_fmac_f32_e32 v58, v69, v53
  1320: v_rcp_f32_e32 v77, s0
  1324: s_brev_b32 s0, -2
  1328: v_fma_f32 v53, |v60|, v73, v17
  1330: v_mul_legacy_f32_e32 v69, v67, v67
  1334: v_fma_f32 v58, |v60|, v58, v16
  133c: s_and_b32 s0, s1, s0
  1340: v_mul_legacy_f32_e32 v78, v65, v18
  1344: v_mov_b32_e32 v73, s0
  1348: v_fmac_f32_e32 v69, v53, v53
  134c: v_fmac_f32_e64 v88, -v62, v19
  1354: v_mul_legacy_f32_e32 v36, v36, v77
  1358: v_mul_legacy_f32_e32 v77, v65, v37
  135c: v_cndmask_b32_e32 v73, s1, v73, vcc_lo
  1360: v_fmac_f32_e32 v69, v58, v58
  1364: v_fma_f32 v84, v66, v17, v78
  136c: v_max_f32_e64 v36, v36, v36 clamp
  1374: v_fma_f32 v85, v66, v38, v77
  137c: v_mul_legacy_f32_e32 v73, s12, v73
  1380: v_rsq_f32_e32 v69, v69
  1384: v_fma_f32 v90, -v66, v38, -v77
  138c: v_add_f32_e32 v81, v36, v36
  1390: v_fma_f32 v91, -v66, v17, -v78
  1398: v_fmac_f32_e64 v84, v62, v16 mul:2
  13a0: v_max_f32_e32 v73, 0, v73
  13a4: v_mul_legacy_f32_e32 v36, v36, v36
  13a8: v_fmac_f32_e64 v85, v62, v35 mul:2
  13b0: v_sub_f32_e32 v92, 0x40400000, v81                   ; 0x40400000=3f
  13b8: v_mul_legacy_f32_e32 v77, v65, v51
  13bc: v_mul_legacy_f32_e32 v67, v67, v69
  13c0: v_mul_legacy_f32_e32 v53, v53, v69
  13c4: v_mul_legacy_f32_e32 v58, v58, v69
  13c8: v_mul_legacy_f32_e32 v69, 0x41840000, v56            ; 0x41840000=16.5f
  13d0: v_mul_legacy_f32_e32 v78, v65, v61
  13d4: v_mul_legacy_f32_e32 v82, v65, v67
  13d8: v_min_f32_e32 v100, 1.0, v73
  13dc: v_and_b32_e32 v101, 0x7fffffff, v83
  13e4: v_fmac_f32_e32 v69, 0x41840000, v57                  ; 0x41840000=16.5f
  13ec: v_mul_legacy_f32_e32 v83, v85, v38
  13f0: v_fmac_f32_e32 v82, v66, v53
  13f4: v_mul_legacy_f32_e32 v106, v85, v37
  13f8: v_mov_b32_e32 v73, 0
  13fc: v_fmac_f32_e64 v91, -v62, v16
  1404: v_fmac_f32_e64 v90, -v62, v35
  140c: v_fmac_f32_e64 v82, v62, v58 mul:2
  1414: v_mul_legacy_f32_e32 v103, v84, v17
  1418: v_mul_legacy_f32_e32 v104, v84, v18
  141c: v_mul_legacy_f32_e32 v105, v84, v16
  1420: v_mul_legacy_f32_e32 v108, v36, v55
  1424: v_mul_legacy_f32_e32 v114, v53, v82
  1428: v_mul_legacy_f32_e32 v115, v67, v82
  142c: v_mul_legacy_f32_e32 v116, v58, v82
  1430: v_mul_legacy_f32_e32 v85, v85, v35
  1434: v_mul_legacy_f32_e32 v107, v80, v41
  1438: v_cmp_lt_f32_e64 s0, 0, v94
  1440: v_cmp_lt_f32_e64 s1, 0, v93
  1448: v_cmp_lt_f32_e32 vcc_lo, 0, v95
  144c: v_med3_f32 v58, v88, 0x38d1b717, 1.0                 ; 0x38d1b717=0.0001f
  1458: v_mov_b32_e32 v84, v73
  145c: v_fmac_f32_e64 v69, 0x41840000, v32 clamp            ; 0x41840000=16.5f
  1468: v_sub_f32_e32 v53, 0, v65
  146c: v_fma_f32 v79, v89, v68, -v79
  1474: v_fma_f32 v82, v89, v68, -v106
  147c: v_fma_f32 v83, v89, v59, -v83
  1484: v_fma_f32 v36, v89, v68, -v104
  148c: v_fma_f32 v88, v89, v68, -v115
  1494: v_mul_legacy_f32_e32 v67, v92, v108
  1498: v_mul_legacy_f32_e32 v68, v100, v55
  149c: s_or_b32 s0, s1, s0
  14a0: s_or_b32 s0, vcc_lo, s0
  14a4: s_waitcnt vmcnt(0)
  14a8: v_sub_f32_e32 v81, v72, v76
  14ac: v_sub_f32_e32 v86, v71, v75
  14b0: v_sub_f32_e32 v70, v70, v74
  14b4: v_fma_f32 v71, -v66, v52, -v77
  14bc: v_fma_f32 v72, -v66, v64, -v78
  14c4: v_mul_legacy_f32_e32 v78, v80, v43
  14c8: v_fma_f32 v118, v86, v48, v75
  14d0: v_fma_f32 v117, v70, v48, v74
  14d8: v_fma_f32 v119, v81, v48, v76
  14e0: v_max_f32_e32 v75, v50, v34
  14e4: v_mul_legacy_f32_e32 v48, v33, v55
  14e8: v_max_f32_e32 v76, v49, v44
  14ec: v_max_f32_e32 v77, v45, v40
  14f0: v_fma_f32 v81, v89, v87, -v85
  14f8: v_med3_f32 v85, v90, 0x38d1b717, 1.0                 ; 0x38d1b717=0.0001f
  1504: v_max_f32_e64 v74, 0x38d1b717, |v91|                 ; 0x38d1b717=0.0001f
  1510: v_mov_b32_e32 v86, v73
  1514: v_sub_f32_e32 v49, 0, v62
  1518: v_sub_f32_e32 v50, 0, v66
  151c: v_fmac_f32_e64 v71, -v62, v54
  1524: v_fmac_f32_e64 v72, -v62, v63
  152c: v_fma_f32 v78, v89, v87, -v78
  1534: v_fma_f32 v33, v89, v87, -v105
  153c: v_fma_f32 v80, v89, v59, -v107
  1544: v_fma_f32 v34, v89, v59, -v103
  154c: v_fma_f32 v87, v89, v87, -v116
  1554: v_med3_f32 v40, v102, 0x38d1b717, 1.0                ; 0x38d1b717=0.0001f
  1560: v_med3_f32 v70, v101, 0x38d1b717, 1.0                ; 0x38d1b717=0.0001f
  156c: v_fma_f32 v89, v89, v59, -v114
  1574: v_mul_legacy_f32_e32 v90, 0x3ea2f983, v119           ; 0x3ea2f983=0.3183099f
  157c: v_mul_legacy_f32_e32 v91, 0x3ea2f983, v118           ; 0x3ea2f983=0.3183099f
  1584: v_mul_legacy_f32_e32 v92, 0x3ea2f983, v117           ; 0x3ea2f983=0.3183099f
  158c: s_and_saveexec_b32 s4, s0
  1590: s_cbranch_execz 43                                   ; -> L_1640
  1594: s_load_dwordx4 s[0:3], s[8:9], 0x5a0
  159c: s_add_i32 s5, s78, 44
  15a0: v_max_f32_e32 v44, 0x38d1b717, v93                   ; 0x38d1b717=0.0001f
  15a8: v_max_f32_e32 v45, 0x38d1b717, v94                   ; 0x38d1b717=0.0001f
  15b0: v_max_f32_e32 v59, 0x38d1b717, v95                   ; 0x38d1b717=0.0001f
  15b8: v_rcp_f32_e32 v44, v44
  15bc: v_rcp_f32_e32 v45, v45
  15c0: v_rcp_f32_e32 v59, v59
  15c4: s_waitcnt lgkmcnt(0)
  15c8: s_buffer_load_dword s0, s[0:3], s5
  15d0: s_waitcnt lgkmcnt(0)
  15d4: v_mul_legacy_f32_e64 v73, 0xbef6384f, s0             ; 0xbef6384f=-0.4808984f
  15e0: v_mul_legacy_f32_e32 v44, v73, v44
  15e4: v_mul_legacy_f32_e32 v45, v73, v45
  15e8: v_mul_legacy_f32_e32 v59, v73, v59
  15ec: v_exp_f32_e32 v44, v44
  15f0: v_exp_f32_e32 v45, v45
  15f4: v_exp_f32_e32 v59, v59
  15f8: v_mul_legacy_f32_e32 v73, 0x3e800000, v44            ; 0x3e800000=0.25f
  1600: v_fma_f32 v44, v44, v44, 0x40400000                  ; 0x40400000=3f
  160c: v_mul_legacy_f32_e32 v86, 0x3e800000, v45            ; 0x3e800000=0.25f
  1614: v_fma_f32 v45, v45, v45, 0x40400000                  ; 0x40400000=3f
  1620: v_mul_legacy_f32_e32 v84, v73, v44
  1624: v_mul_legacy_f32_e32 v93, 0x3e800000, v59            ; 0x3e800000=0.25f
  162c: v_fma_f32 v59, v59, v59, 0x40400000                  ; 0x40400000=3f
  1638: v_mul_legacy_f32_e32 v86, v86, v45
  163c: v_mul_legacy_f32_e32 v73, v93, v59
L_1640:
  1640: s_mov_b32 exec_lo, s4
  1644: s_load_dwordx4 s[0:3], s[8:9], 0x15c0
  164c: v_max_f32_e32 v44, v13, v28
  1650: v_and_b32_e32 v93, 4, v96
  1654: v_mul_legacy_f32_e32 v96, v74, v74
  1658: v_sub_f32_e32 v45, v44, v13
  165c: v_and_b32_e32 v44, 7, v15
  1660: v_fmac_f32_e32 v13, v45, v55
  1664: v_cmp_eq_u32_e32 vcc_lo, 2, v44
  1668: v_mul_legacy_f32_e32 v94, v13, v13
  166c: v_add_f32_e32 v95, 0xbda3d70a, v13                   ; 0xbda3d70a=-0.08f
  1674: v_cndmask_b32_e64 v45, 3, 0, vcc_lo
  167c: s_waitcnt lgkmcnt(0)
  1680: s_buffer_load_dword s49, s[0:3], 92
  1688: s_mov_b32 null, 0
  168c: v_cmp_lt_f32_e64 s0, 0, v68
  1694: v_max_f32_e32 v94, 0x3a83126f, v94                   ; 0x3a83126f=0.001f
  169c: v_mul_legacy_f32_e64 v95, 0x3f8b2164, v95 clamp      ; 0x3f8b2164=1.086957f
  16a8: v_cmp_eq_u32_e64 s2, 0, v93
  16b0: v_cndmask_b32_e64 v59, 0, v45, s0
  16b8: s_and_saveexec_b32 s1, s2
  16bc: v_mul_legacy_f32_e32 v45, v94, v94
  16c0: v_fma_f32 v101, -v94, v94, 1.0
  16c8: v_mov_b32_e32 v100, 0x3a83126f                       ; 0x3a83126f=0.001f
  16d0: v_fmac_f32_e32 v45, v96, v101
  16d4: v_mov_b32_e32 v101, v100
  16d8: s_andn2_b32 exec_lo, s1, exec_lo
  16dc: v_add_f32_e32 v45, 1.0, v60
  16e0: v_sub_f32_e32 v100, 1.0, v60
  16e4: v_mul_legacy_f32_e32 v45, v94, v45
  16e8: v_mul_legacy_f32_e32 v100, v94, v100
  16ec: v_max_f32_e32 v101, 0x3a83126f, v45                  ; 0x3a83126f=0.001f
  16f4: v_max_f32_e32 v100, 0x3a83126f, v100                 ; 0x3a83126f=0.001f
  16fc: v_mul_legacy_f32_e32 v45, v101, v71
  1700: v_mul_legacy_f32_e32 v102, v100, v72
  1704: v_fma_f32 v45, v45, v45, v96
  170c: v_fmac_f32_e32 v45, v102, v102
  1710: s_mov_b32 exec_lo, s1
  1714: v_sqrt_f32_e32 v105, v57
  1718: v_mul_legacy_f32_e32 v103, v85, v85
  171c: v_sqrt_f32_e32 v106, v56
  1720: v_sqrt_f32_e32 v107, v32
  1724: v_fma_f32 v108, v105, -0.5, 0x40200000               ; 0x40200000=2.5f
  1730: v_fma_f32 v105, 0x40200000, v105, -0.5               ; 0x40200000=2.5f
  173c: v_sqrt_f32_e32 v102, v45
  1740: v_mul_legacy_f32_e32 v45, v28, v28
  1744: v_fma_f32 v114, v106, -0.5, 0x40200000               ; 0x40200000=2.5f
  1750: v_fma_f32 v106, 0x40200000, v106, -0.5               ; 0x40200000=2.5f
  175c: v_fma_f32 v115, v107, -0.5, 0x40200000               ; 0x40200000=2.5f
  1768: v_max_f32_e32 v104, 0x3a83126f, v45                  ; 0x3a83126f=0.001f
  1770: v_rcp_f32_e32 v45, v108
  1774: v_fma_f32 v107, 0x40200000, v107, -0.5               ; 0x40200000=2.5f
  1780: v_mul_legacy_f32_e32 v116, v104, v104
  1784: v_rcp_f32_e32 v108, v114
  1788: v_fma_f32 v117, -v104, v104, 1.0
  1790: v_rcp_f32_e32 v114, v115
  1794: v_mul_legacy_f32_e64 v45, v105, v45 clamp
  179c: s_waitcnt lgkmcnt(0)
  17a0: v_mul_legacy_f32_e64 v115, s49, s49
  17a8: v_fmac_f32_e32 v116, v103, v117
  17ac: v_mul_legacy_f32_e64 v105, v106, v108 clamp
  17b4: v_fma_f32 v45, v45, v45, -v57
  17bc: v_mul_legacy_f32_e64 v106, v107, v114 clamp
  17c4: v_fma_f32 v108, v105, v105, -v56
  17cc: v_max_f32_e32 v107, 0x3a83126f, v115                 ; 0x3a83126f=0.001f
  17d4: v_sqrt_f32_e32 v105, v116
  17d8: v_fmac_f32_e32 v57, v45, v55
  17dc: v_fma_f32 v106, v106, v106, -v32
  17e4: v_fmac_f32_e32 v56, v108, v55
  17e8: v_readfirstlane_b32 s48, v107
  17ec: v_fmac_f32_e32 v32, v106, v55
  17f0: v_mov_b32_e32 v106, 0x3d23d70a                       ; 0x3d23d70a=0.04f
  17f8: s_and_saveexec_b32 s1, s0
  17fc: s_cbranch_execz 49                                   ; -> L_18c4
  1800: v_sqrt_f32_e32 v45, v57
  1804: s_mov_b32 s3, 0x40151eb8                             ; 0x40151eb8=2.33f
  180c: v_sqrt_f32_e32 v106, v56
  1810: v_sqrt_f32_e32 v107, v32
  1814: v_fma_f32 v108, 0xbea8f5c4, v45, s3                  ; 0xbea8f5c4=-0.33f
  1820: v_fma_f32 v114, 0xbea8f5c4, v106, s3                 ; 0xbea8f5c4=-0.33f
  182c: v_rcp_f32_e32 v108, v108
  1830: v_fma_f32 v115, 0xbea8f5c4, v107, s3                 ; 0xbea8f5c4=-0.33f
  183c: v_rcp_f32_e32 v114, v114
  1840: s_mov_b32 s3, 0xbea8f5c4                             ; 0xbea8f5c4=-0.33f
  1848: v_fma_f32 v45, 0x40151eb8, v45, s3                   ; 0x40151eb8=2.33f
  1854: v_fma_f32 v106, 0x40151eb8, v106, s3                 ; 0x40151eb8=2.33f
  1860: v_rcp_f32_e32 v115, v115
  1864: v_fma_f32 v107, 0x40151eb8, v107, s3                 ; 0x40151eb8=2.33f
  1870: s_mov_b32 s3, 0xbd150f45                             ; 0xbd150f45=-0.03639152f
  1878: v_mul_legacy_f32_e64 v45, v45, v108 clamp
  1880: v_mul_legacy_f32_e32 v108, v68, v46
  1884: v_mul_legacy_f32_e64 v106, v106, v114 clamp
  188c: v_fma_f32 v45, v45, v45, -v57
  1894: v_mul_legacy_f32_e64 v107, v107, v115 clamp
  189c: v_fma_f32 v114, v106, v106, -v56
  18a4: v_fma_f32 v106, v68, s3, 0x3d23d70a                  ; 0x3d23d70a=0.04f
  18b0: v_fmac_f32_e32 v57, v45, v108
  18b4: v_fma_f32 v107, v107, v107, -v32
  18bc: v_fmac_f32_e32 v56, v114, v108
  18c0: v_fmac_f32_e32 v32, v107, v108
L_18c4:
  18c4: s_mov_b32 exec_lo, s1
  18c8: s_mov_b32 s1, exec_lo
  18cc: v_cmpx_lt_f32_e32 0, v39
  18d0: s_cbranch_execz 54                                   ; -> L_19ac
  18d4: v_sqrt_f32_e32 v39, v57
  18d8: s_mov_b32 s3, 0x40151eb8                             ; 0x40151eb8=2.33f
  18e0: v_sqrt_f32_e32 v45, v56
  18e4: v_sqrt_f32_e32 v107, v32
  18e8: v_fma_f32 v108, 0xbea8f5c4, v39, s3                  ; 0xbea8f5c4=-0.33f
  18f4: v_sqrt_f32_e32 v106, v106
  18f8: v_fma_f32 v114, 0xbea8f5c4, v45, s3                  ; 0xbea8f5c4=-0.33f
  1904: v_fma_f32 v115, 0xbea8f5c4, v107, s3                 ; 0xbea8f5c4=-0.33f
  1910: v_rcp_f32_e32 v108, v108
  1914: v_fma_f32 v116, 0xbea8f5c4, v106, s3                 ; 0xbea8f5c4=-0.33f
  1920: v_rcp_f32_e32 v114, v114
  1924: s_mov_b32 s3, 0xbea8f5c4                             ; 0xbea8f5c4=-0.33f
  192c: v_fma_f32 v39, 0x40151eb8, v39, s3                   ; 0x40151eb8=2.33f
  1938: v_fma_f32 v45, 0x40151eb8, v45, s3                   ; 0x40151eb8=2.33f
  1944: v_rcp_f32_e32 v115, v115
  1948: v_fma_f32 v107, 0x40151eb8, v107, s3                 ; 0x40151eb8=2.33f
  1954: v_fma_f32 v106, 0x40151eb8, v106, s3                 ; 0x40151eb8=2.33f
  1960: v_mul_legacy_f32_e64 v39, v39, v108 clamp
  1968: v_rcp_f32_e32 v116, v116
  196c: v_mul_legacy_f32_e64 v45, v45, v114 clamp
  1974: v_fma_f32 v39, v39, v39, -v57
  197c: v_mul_legacy_f32_e64 v107, v107, v115 clamp
  1984: v_fma_f32 v45, v45, v45, -v56
  198c: v_fmac_f32_e32 v57, v39, v46
  1990: v_mul_legacy_f32_e64 v106, v106, v116 clamp
  1998: v_fma_f32 v107, v107, v107, -v32
  19a0: v_fmac_f32_e32 v56, v45, v46
  19a4: v_mul_legacy_f32_e32 v106, v106, v106
  19a8: v_fmac_f32_e32 v32, v107, v46
L_19ac:
  19ac: s_mov_b32 exec_lo, s1
  19b0: v_cmp_eq_u32_e64 s1, 0xffff, v6
  19bc: v_mov_b32_e32 v39, 0
  19c0: s_mov_b32 s3, exec_lo
  19c4: v_cmpx_ne_u32_e32 0xffff, v6
  19cc: s_cbranch_execz 27                                   ; -> L_1a3c
  19d0: s_load_dwordx4 s[4:7], s[8:9], 0x540
  19d8: s_mov_b32 s12, exec_lo
  19dc: s_waitcnt lgkmcnt(0)
  19e0: buffer_load_dword v39, v6, s[4:7], 0 idxen offset:12
  19e8: v_nop
  19ec: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  19f4: s_waitcnt vmcnt(0)
  19f8: v_lshrrev_b32_e32 v39, 16, v39
  19fc: s_waitcnt lgkmcnt(0)
  1a00: buffer_load_dword v39, v39, s[4:7], 0 idxen offset:4
  1a08: s_waitcnt vmcnt(0)
  1a0c: v_lshrrev_b32_e32 v39, 2, v39
  1a10: v_and_b32_e32 v45, 1, v39
  1a14: v_mov_b32_e32 v39, 0
  1a18: v_cmpx_eq_u32_e32 1, v45
  1a1c: s_cbranch_execz 7                                    ; -> L_1a3c
  1a20: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  1a28: s_waitcnt lgkmcnt(0)
  1a2c: s_buffer_load_dword s4, s[4:7], 0x1ec
  1a34: s_waitcnt lgkmcnt(0)
  1a38: v_mov_b32_e32 v39, s4
L_1a3c:
  1a3c: s_mov_b32 exec_lo, s3
  1a40: s_load_dwordx8 s[16:23], s[8:9], 0x1400
  1a48: v_mov_b32_e32 v45, 1.0
  1a4c: s_cmp_eq_u32 s77, 0
  1a50: s_waitcnt lgkmcnt(0)
  1a54: image_load v46, [v110,v111], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1a60: s_waitcnt vmcnt(0)
  1a64: v_max_f32_e32 v108, v47, v46
  1a68: s_cbranch_scc1 13                                    ; -> L_1aa0
  1a6c: s_load_dwordx4 s[4:7], s[8:9], 0x5a0
  1a74: s_add_i32 s78, s78, 32
  1a78: s_waitcnt lgkmcnt(0)
  1a7c: s_buffer_load_dword s3, s[4:7], s78
  1a84: s_waitcnt lgkmcnt(0)
  1a88: s_cmp_lg_u32 s3, 2
  1a8c: s_cbranch_scc1 8                                     ; -> L_1ab0
  1a90: v_sqrt_f32_e32 v47, v2
  1a94: v_sqrt_f32_e32 v46, v3
  1a98: v_sqrt_f32_e32 v45, v4
  1a9c: s_branch 12                                          ; -> L_1ad0
L_1aa0:
  1aa0: v_mov_b32_e32 v46, v45
  1aa4: v_mov_b32_e32 v47, v45
  1aa8: s_mov_b32 s84, 0
  1aac: s_branch 10                                          ; -> L_1ad8
L_1ab0:
  1ab0: s_cmp_eq_u32 s3, 1
  1ab4: s_cselect_b32 s3, exec_lo, 0
  1ab8: v_cndmask_b32_e64 v47, v2, 1.0, s3
  1ac0: v_cndmask_b32_e64 v46, v3, 1.0, s3
  1ac8: v_cndmask_b32_e64 v45, v4, 1.0, s3
L_1ad0:
  1ad0: s_mov_b32 s84, 1
  1ad4: s_nop 0
L_1ad8:
  1ad8: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  1ae0: v_mov_b32_e32 v107, 0
  1ae4: v_mov_b32_e32 v122, v107
  1ae8: s_waitcnt lgkmcnt(0)
  1aec: s_buffer_load_dwordx2 s[12:13], s[4:7], 0x1d8
  1af4: s_waitcnt lgkmcnt(0)
  1af8: v_cmp_le_f32_e64 s3, s12, 0
  1b00: s_mov_b32 null, 0
  1b04: v_cmp_le_f32_e64 s4, s13, 0
  1b0c: s_and_b32 s3, s3, s4
  1b10: s_and_b32 vcc_lo, exec_lo, s3
  1b14: s_cbranch_vccnz 0x27b                                ; -> L_2504
  1b18: s_load_dwordx8 s[16:23], s[10:11], 0x120
  1b20: v_add_f32_e32 v107, 1.0, v97
  1b24: v_add_f32_e32 v114, 1.0, v98
  1b28: s_movk_i32 s28, 0x92
  1b2c: s_mov_b32 s29, 0xc00000
  1b34: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  1b3c: v_mul_legacy_f32_e32 v107, s70, v107
  1b40: v_mul_legacy_f32_e32 v114, s71, v114
  1b44: s_mov_b32 s31, 0
  1b48: s_waitcnt lgkmcnt(0)
  1b4c: image_gather4_lz v[123:126], [v107,v114], s[16:23], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1b58: s_waitcnt vmcnt(0)
  1b5c: v_bfe_u32 v107, v123, 6, 5
  1b64: v_bfe_u32 v114, v124, 6, 5
  1b6c: v_bfe_u32 v119, v126, 11, 5
  1b74: v_cvt_f32_ubyte0_e32 v107, v107
  1b78: v_cvt_f32_ubyte0_e32 v114, v114
  1b7c: v_mul_legacy_f32_e64 v115, 0x3d042108, v107 clamp    ; 0x3d042108=0.03225806f
  1b88: v_bfe_u32 v107, v125, 6, 5
  1b90: v_mul_legacy_f32_e64 v116, 0x3d042108, v114 clamp    ; 0x3d042108=0.03225806f
  1b9c: v_cmp_lt_f32_e32 vcc_lo, 0, v115
  1ba0: v_cvt_f32_ubyte0_e32 v107, v107
  1ba4: v_cmp_lt_f32_e64 s3, 0, v116
  1bac: v_mul_legacy_f32_e64 v114, 0x3d042108, v107 clamp    ; 0x3d042108=0.03225806f
  1bb8: v_bfe_u32 v107, v126, 6, 5
  1bc0: s_or_b32 s3, vcc_lo, s3
  1bc4: v_cmp_lt_f32_e32 vcc_lo, 0, v114
  1bc8: v_cvt_f32_ubyte0_e32 v107, v107
  1bcc: s_or_b32 s3, s3, vcc_lo
  1bd0: v_mul_legacy_f32_e64 v118, 0x3d042108, v107 clamp    ; 0x3d042108=0.03225806f
  1bdc: v_bfe_u32 v107, v123, 11, 5
  1be4: v_cmp_lt_f32_e32 vcc_lo, 0, v118
  1be8: v_cvt_f32_ubyte0_e32 v107, v107
  1bec: s_or_b32 s3, s3, vcc_lo
  1bf0: v_mul_legacy_f32_e64 v120, 0x3d042108, v107 clamp    ; 0x3d042108=0.03225806f
  1bfc: v_bfe_u32 v107, v124, 11, 5
  1c04: v_cvt_f32_ubyte0_e32 v107, v107
  1c08: v_mul_legacy_f32_e64 v121, 0x3d042108, v107 clamp    ; 0x3d042108=0.03225806f
  1c14: v_bfe_u32 v107, v125, 11, 5
  1c1c: v_cvt_f32_ubyte0_e32 v107, v107
  1c20: v_mul_legacy_f32_e64 v117, 0x3d042108, v107 clamp    ; 0x3d042108=0.03225806f
  1c2c: v_cvt_f32_ubyte0_e32 v107, v119
  1c30: v_mul_legacy_f32_e64 v119, 0x3d042108, v107 clamp    ; 0x3d042108=0.03225806f
  1c3c: s_and_saveexec_b32 s32, s3
  1c40: s_cbranch_execz 0x110                                ; -> L_2084
  1c44: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  1c4c: v_add_f32_e64 v107, s69, -1.0
  1c54: v_add_f32_e64 v122, s68, -1.0
  1c5c: v_and_b32_e32 v111, -2, v111
  1c60: v_and_b32_e32 v110, -2, v110
  1c64: v_max_f32_e32 v129, 0x3727c5ac, v5                   ; 0x3727c5ac=1e-05f
  1c6c: v_cvt_u32_f32_e32 v107, v107
  1c70: v_cvt_u32_f32_e32 v122, v122
  1c74: v_add_nc_u32_e32 v127, 2, v111
  1c78: v_add_nc_u32_e32 v128, 2, v110
  1c7c: v_mul_legacy_f32_e32 v129, 0x3e000000, v129          ; 0x3e000000=0.125f
  1c84: v_and_b32_e32 v124, 63, v124
  1c88: v_min_u32_e32 v110, v122, v110
  1c8c: v_min_u32_e32 v127, v107, v127
  1c90: v_min_u32_e32 v128, v122, v128
  1c94: v_min_u32_e32 v107, v107, v111
  1c98: v_and_b32_e32 v123, 63, v123
  1c9c: v_cvt_f32_ubyte0_e32 v124, v124
  1ca0: v_and_b32_e32 v126, 63, v126
  1ca4: v_and_b32_e32 v125, 63, v125
  1ca8: s_waitcnt lgkmcnt(0)
  1cac: image_load v111, [v128,v127], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1cb8: image_load v122, [v110,v107], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1cc4: image_load v110, [v110,v127], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1cd0: image_load v107, [v128,v107], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1cdc: v_nop
  1ce0: s_buffer_load_dwordx8 s[16:23], s[64:67], 28
  1ce8: v_mul_legacy_f32_e32 v127, 0.5, v97
  1cec: v_mul_legacy_f32_e32 v128, 0.5, v98
  1cf0: v_cvt_f32_ubyte0_e32 v123, v123
  1cf4: v_mul_legacy_f32_e64 v124, 0x3c820821, v124 clamp    ; 0x3c820821=0.01587302f
  1d00: v_cvt_f32_ubyte0_e32 v126, v126
  1d04: v_fract_f32_e32 v127, v127
  1d08: v_fract_f32_e32 v128, v128
  1d0c: v_mul_legacy_f32_e64 v123, 0x3c820821, v123 clamp    ; 0x3c820821=0.01587302f
  1d18: v_cvt_f32_ubyte0_e32 v125, v125
  1d1c: v_mul_legacy_f32_e64 v126, 0x3c820821, v126 clamp    ; 0x3c820821=0.01587302f
  1d28: v_sub_f32_e32 v130, 1.0, v127
  1d2c: v_sub_f32_e32 v131, 1.0, v128
  1d30: v_mul_legacy_f32_e32 v132, v128, v127
  1d34: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  1d3c: v_mul_legacy_f32_e32 v128, v130, v128
  1d40: v_mul_legacy_f32_e32 v130, v131, v130
  1d44: v_mul_legacy_f32_e32 v127, v131, v127
  1d48: s_waitcnt lgkmcnt(0)
  1d4c: s_buffer_load_dwordx2 s[24:25], s[4:7], 0x1e4
  1d54: s_waitcnt vmcnt(3)
  1d58: v_fma_f32 v111, v109, v111, s22
  1d60: s_waitcnt vmcnt(2)
  1d64: v_fma_f32 v122, v109, v122, s22
  1d6c: s_waitcnt vmcnt(1)
  1d70: v_fma_f32 v110, v109, v110, s22
  1d78: s_waitcnt vmcnt(0)
  1d7c: v_fma_f32 v107, v109, v107, s22
  1d84: v_rcp_f32_e32 v111, v111
  1d88: v_rcp_f32_e32 v122, v122
  1d8c: v_rcp_f32_e32 v110, v110
  1d90: v_fma_f32 v111, v99, v111, -v5
  1d98: v_rcp_f32_e32 v107, v107
  1d9c: v_cmp_lt_f32_e64 s3, |v111|, v129
  1da4: v_fma_f32 v122, v99, v122, -v5
  1dac: v_fma_f32 v110, v99, v110, -v5
  1db4: v_cndmask_b32_e64 v111, 0, 1.0, s3
  1dbc: v_cmp_lt_f32_e64 s3, |v122|, v129
  1dc4: v_fma_f32 v107, v99, v107, -v5
  1dcc: v_mul_legacy_f32_e32 v111, v132, v111
  1dd0: v_cndmask_b32_e64 v122, 0, 1.0, s3
  1dd8: v_cmp_lt_f32_e64 s3, |v110|, v129
  1de0: v_mul_legacy_f32_e32 v124, v124, v111
  1de4: v_mul_legacy_f32_e32 v122, v130, v122
  1de8: v_cndmask_b32_e64 v110, 0, 1.0, s3
  1df0: v_cmp_lt_f32_e64 s3, |v107|, v129
  1df8: v_mul_legacy_f32_e32 v116, v116, v111
  1dfc: v_mul_legacy_f32_e32 v129, v128, v110
  1e00: v_cndmask_b32_e64 v107, 0, 1.0, s3
  1e08: v_fma_f32 v110, v128, v110, v111
  1e10: v_mul_legacy_f32_e32 v111, v121, v111
  1e14: s_mov_b32 s3, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  1e1c: v_fmac_f32_e32 v124, v123, v129
  1e20: v_fma_f32 v128, v127, v107, v122
  1e28: v_mul_legacy_f32_e64 v123, 0x3c820821, v125 clamp    ; 0x3c820821=0.01587302f
  1e34: v_mul_legacy_f32_e32 v107, v127, v107
  1e38: v_fmac_f32_e32 v116, v115, v129
  1e3c: v_fmac_f32_e32 v124, v126, v122
  1e40: v_add_f32_e32 v110, v110, v128
  1e44: v_fmac_f32_e32 v111, v120, v129
  1e48: v_fmac_f32_e32 v116, v118, v122
  1e4c: v_fmac_f32_e32 v124, v123, v107
  1e50: v_rcp_f32_e32 v125, v110
  1e54: v_fmac_f32_e32 v111, v119, v122
  1e58: v_fmac_f32_e32 v116, v114, v107
  1e5c: v_fmac_f32_e32 v111, v117, v107
  1e60: v_mul_legacy_f32_e64 v110, v124, v125 clamp
  1e68: v_mad_legacy_f32 v114, -v124, v125, 1.0 clamp
  1e70: v_mul_legacy_f32_e64 v107, v116, v125 clamp
  1e78: v_mul_legacy_f32_e64 v111, v111, v125 clamp
  1e80: v_add_f32_e32 v123, 0x3e4ccccd, v110                 ; 0x3e4ccccd=0.2f
  1e88: v_mul_legacy_f32_e32 v107, s12, v107
  1e8c: v_mul_legacy_f32_e32 v111, v114, v111
  1e90: v_mul_legacy_f32_e32 v123, v123, v123
  1e94: v_rcp_f32_e32 v115, v123
  1e98: v_fma_f32 v115, v115, s3, 0xbcea4a8c                 ; 0xbcea4a8c=-0.0286f
  1ea4: v_sub_f32_e32 v115, v115, v114
  1ea8: s_waitcnt lgkmcnt(0)
  1eac: v_fma_f32 v115, s25, v115, v114
  1eb4: v_mul_legacy_f32_e32 v122, v107, v115
  1eb8: v_mul_legacy_f32_e32 v107, s13, v111
  1ebc: v_cmp_lt_f32_e32 vcc_lo, 0, v122
  1ec0: v_cmp_lt_f32_e64 s3, 0, v107
  1ec8: s_or_b32 s3, vcc_lo, s3
  1ecc: s_and_saveexec_b32 s33, s3
  1ed0: s_cbranch_execz 0x6b                                 ; -> L_2080
  1ed4: s_load_dwordx4 s[4:7], s[8:9], 0x300
  1edc: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  1ee4: v_add_f32_e64 v115, |v19|, -0.5 clamp mul:2
  1eec: v_fma_f32 v114, -s24, v110, -0.5
  1ef4: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1efc: s_mov_b32 s29, 0xc00000
  1f04: s_mov_b32 s28, 0
  1f08: s_mov_b32 s31, 0
  1f0c: v_exp_f32_e32 v114, v114
  1f10: v_mul_legacy_f32_e32 v114, v114, v113
  1f14: s_waitcnt lgkmcnt(0)
  1f18: s_buffer_load_dword s25, s[4:7], 0x5f0
  1f20: s_buffer_load_dword s3, s[4:7], 0x608
  1f28: s_waitcnt lgkmcnt(0)
  1f2c: s_and_b32 s4, s25, 63
  1f30: v_cvt_f32_ubyte0_e32 v111, s4
  1f34: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  1f3c: v_mul_legacy_f32_e32 v111, 0x40b2d2d8, v111          ; 0x40b2d2d8=5.588238f
  1f44: v_add_f32_e32 v98, v111, v98
  1f48: v_add_f32_e32 v97, v111, v97
  1f4c: v_add_f32_e64 v111, |v29|, -0.5 clamp mul:2
  1f54: v_mul_legacy_f32_e32 v98, 0x3bbf4590, v98            ; 0x3bbf4590=0.00583715f
  1f5c: v_fmac_f32_e32 v98, 0x3d897143, v97                  ; 0x3d897143=0.06711056f
  1f64: v_add_f32_e64 v97, |v30|, -0.5 clamp mul:2
  1f6c: s_waitcnt lgkmcnt(0)
  1f70: s_buffer_load_dword s34, s[4:7], 0x75c
  1f78: s_buffer_load_dwordx4 s[24:27], s[4:7], 0x764
  1f80: v_fract_f32_e32 v98, v98
  1f84: v_add_f32_e32 v97, v111, v97
  1f88: v_mul_legacy_f32_e32 v98, 0x4253ee82, v98            ; 0x4253ee82=52.98292f
  1f90: v_add_f32_e32 v115, v97, v115
  1f94: v_fract_f32_e32 v98, v98
  1f98: v_mul_legacy_f32_e32 v98, v115, v98
  1f9c: v_mul_legacy_f32_e64 v115, 0x3cc391d1, s3            ; 0x3cc391d1=0.02387324f
  1fa8: v_cmp_lt_f32_e64 s3, v98, v97
  1fb0: v_cmp_lt_f32_e32 vcc_lo, v98, v111
  1fb4: s_or_b32 s3, vcc_lo, s3
  1fb8: v_cndmask_b32_e64 v111, v112, v114, s3
  1fc0: v_cndmask_b32_e32 v112, v25, v112, vcc_lo
  1fc4: s_buffer_load_dword s3, s[4:7], 0xacc
  1fcc: s_waitcnt lgkmcnt(0)
  1fd0: v_fma_f32 v97, s24, v111, v115
  1fd8: v_mul_legacy_f32_e32 v98, s24, v112
  1fdc: v_fma_f32 v114, s24, v112, 0.5
  1fe4: v_fma_f32 v116, s24, v111, 0.5
  1fec: v_fma_f32 v112, s24, v112, v115
  1ff4: v_mul_legacy_f32_e32 v97, 0x3d99999a, v97            ; 0x3d99999a=0.075f
  1ffc: v_mul_legacy_f32_e32 v98, 0x3d99999a, v98            ; 0x3d99999a=0.075f
  2004: v_subrev_f32_e32 v114, v115, v114
  2008: image_sample_lz v[97:98], [v98,v97], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  2014: v_nop
  2018: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  2020: v_mul_legacy_f32_e32 v110, s3, v110
  2024: v_fma_f32 v110, v110, s26, 1.0
  202c: v_log_f32_e32 v110, v110
  2030: v_max_f32_e32 v110, 0, v110
  2034: s_waitcnt vmcnt(0)
  2038: v_fma_f32 v111, s24, v111, v98
  2040: v_add_f32_e32 v112, v112, v97
  2044: v_sub_f32_e32 v98, v116, v98
  2048: v_sub_f32_e32 v97, v114, v97
  204c: s_waitcnt lgkmcnt(0)
  2050: image_sample_l v97, [v97,v98,v110], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  205c: image_sample_l v98, [v112,v111,v110], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  2068: s_waitcnt vmcnt(0)
  206c: v_add_f32_e64 v97, v97, v98 div:2
  2074: v_mul_legacy_f32_e32 v97, s34, v97
  2078: v_mul_legacy_f32_e32 v107, v97, v107
  207c: v_mul_legacy_f32_e32 v122, v97, v122
L_2080:
  2080: s_mov_b32 exec_lo, s33
L_2084:
  2084: s_andn2_b32 exec_lo, s32, exec_lo
  2088: s_cbranch_execz 0x11d                                ; -> L_2500
  208c: v_cmp_lt_f32_e32 vcc_lo, 0, v121
  2090: v_cmp_lt_f32_e64 s4, 0, v120
  2098: v_mov_b32_e32 v107, 0
  209c: v_cmp_lt_f32_e64 s3, 0, v117
  20a4: v_cmp_lt_f32_e64 s5, 0, v119
  20ac: s_or_b32 s4, s4, vcc_lo
  20b0: v_mov_b32_e32 v122, v107
  20b4: s_or_b32 s3, s4, s3
  20b8: s_or_b32 s3, s3, s5
  20bc: s_and_saveexec_b32 s33, s3
  20c0: s_cbranch_execz 0x10f                                ; -> L_2500
  20c4: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  20cc: v_add_f32_e64 v107, s69, -1.0
  20d4: v_add_f32_e64 v122, s68, -1.0
  20dc: v_and_b32_e32 v111, -2, v111
  20e0: v_and_b32_e32 v110, -2, v110
  20e4: v_max_f32_e32 v129, 0x3727c5ac, v5                   ; 0x3727c5ac=1e-05f
  20ec: v_cvt_u32_f32_e32 v107, v107
  20f0: v_cvt_u32_f32_e32 v122, v122
  20f4: v_add_nc_u32_e32 v127, 2, v111
  20f8: v_add_nc_u32_e32 v128, 2, v110
  20fc: v_mul_legacy_f32_e32 v129, 0x3e000000, v129          ; 0x3e000000=0.125f
  2104: v_and_b32_e32 v124, 63, v124
  2108: v_min_u32_e32 v110, v122, v110
  210c: v_min_u32_e32 v127, v107, v127
  2110: v_min_u32_e32 v128, v122, v128
  2114: v_min_u32_e32 v107, v107, v111
  2118: v_and_b32_e32 v123, 63, v123
  211c: v_cvt_f32_ubyte0_e32 v124, v124
  2120: v_and_b32_e32 v126, 63, v126
  2124: v_and_b32_e32 v125, 63, v125
  2128: s_waitcnt lgkmcnt(0)
  212c: image_load v111, [v128,v127], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2138: image_load v122, [v110,v107], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2144: image_load v110, [v110,v127], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2150: image_load v107, [v128,v107], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  215c: v_nop
  2160: s_buffer_load_dwordx8 s[16:23], s[64:67], 28
  2168: v_mul_legacy_f32_e32 v127, 0.5, v97
  216c: v_mul_legacy_f32_e32 v128, 0.5, v98
  2170: v_cvt_f32_ubyte0_e32 v123, v123
  2174: v_cvt_f32_ubyte0_e32 v126, v126
  2178: v_cvt_f32_ubyte0_e32 v125, v125
  217c: v_fract_f32_e32 v127, v127
  2180: v_fract_f32_e32 v128, v128
  2184: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  218c: v_mul_legacy_f32_e64 v126, 0x3c820821, v126 clamp    ; 0x3c820821=0.01587302f
  2198: v_sub_f32_e32 v130, 1.0, v127
  219c: v_mul_legacy_f32_e32 v131, v128, v127
  21a0: s_waitcnt lgkmcnt(0)
  21a4: s_buffer_load_dwordx2 s[24:25], s[4:7], 0x1e4
  21ac: s_waitcnt vmcnt(3)
  21b0: v_fma_f32 v111, v109, v111, s22
  21b8: s_waitcnt vmcnt(2)
  21bc: v_fma_f32 v122, v109, v122, s22
  21c4: s_waitcnt vmcnt(1)
  21c8: v_fma_f32 v110, v109, v110, s22
  21d0: s_waitcnt vmcnt(0)
  21d4: v_fma_f32 v107, v109, v107, s22
  21dc: v_rcp_f32_e32 v109, v111
  21e0: v_sub_f32_e32 v111, 1.0, v128
  21e4: v_mul_legacy_f32_e32 v128, v130, v128
  21e8: v_rcp_f32_e32 v122, v122
  21ec: v_mul_legacy_f32_e32 v127, v111, v127
  21f0: v_mul_legacy_f32_e32 v111, v111, v130
  21f4: v_rcp_f32_e32 v110, v110
  21f8: v_fma_f32 v109, v99, v109, -v5
  2200: v_rcp_f32_e32 v107, v107
  2204: v_fma_f32 v122, v99, v122, -v5
  220c: v_cmp_lt_f32_e64 s3, |v109|, v129
  2214: v_fma_f32 v110, v99, v110, -v5
  221c: v_fma_f32 v99, v99, v107, -v5
  2224: v_cndmask_b32_e64 v107, 0, 1.0, s3
  222c: v_cmp_lt_f32_e64 s3, |v122|, v129
  2234: v_mul_legacy_f32_e64 v122, 0x3c820821, v123 clamp    ; 0x3c820821=0.01587302f
  2240: v_mul_legacy_f32_e32 v107, v131, v107
  2244: v_cndmask_b32_e64 v109, 0, 1.0, s3
  224c: v_cmp_lt_f32_e64 s3, |v110|, v129
  2254: v_mul_legacy_f32_e32 v116, v116, v107
  2258: v_mul_legacy_f32_e32 v109, v111, v109
  225c: v_cndmask_b32_e64 v110, 0, 1.0, s3
  2264: v_cmp_lt_f32_e64 s3, |v99|, v129
  226c: v_mul_legacy_f32_e64 v111, 0x3c820821, v124 clamp    ; 0x3c820821=0.01587302f
  2278: v_mul_legacy_f32_e32 v123, v128, v110
  227c: v_cndmask_b32_e64 v99, 0, 1.0, s3
  2284: v_mul_legacy_f32_e32 v111, v111, v107
  2288: v_fma_f32 v110, v128, v110, v107
  2290: v_mul_legacy_f32_e32 v107, v121, v107
  2294: v_fmac_f32_e32 v116, v115, v123
  2298: v_fma_f32 v124, v127, v99, v109
  22a0: v_fmac_f32_e32 v111, v122, v123
  22a4: v_mul_legacy_f32_e64 v122, 0x3c820821, v125 clamp    ; 0x3c820821=0.01587302f
  22b0: v_fmac_f32_e32 v107, v120, v123
  22b4: v_fmac_f32_e32 v116, v118, v109
  22b8: v_add_f32_e32 v110, v110, v124
  22bc: v_mul_legacy_f32_e32 v124, v127, v99
  22c0: v_fmac_f32_e32 v111, v126, v109
  22c4: v_fmac_f32_e32 v107, v119, v109
  22c8: s_mov_b32 s3, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  22d0: v_rcp_f32_e32 v110, v110
  22d4: v_fmac_f32_e32 v116, v114, v124
  22d8: v_fmac_f32_e32 v111, v122, v124
  22dc: v_fmac_f32_e32 v107, v117, v124
  22e0: v_mul_legacy_f32_e64 v99, v111, v110 clamp
  22e8: v_mad_legacy_f32 v109, -v111, v110, 1.0 clamp
  22f0: v_mul_legacy_f32_e64 v107, v107, v110 clamp
  22f8: v_mul_legacy_f32_e64 v114, v116, v110 clamp
  2300: v_add_f32_e32 v122, 0x3e4ccccd, v99                  ; 0x3e4ccccd=0.2f
  2308: v_mul_legacy_f32_e32 v107, v109, v107
  230c: v_mul_legacy_f32_e32 v110, s12, v114
  2310: v_mul_legacy_f32_e32 v122, v122, v122
  2314: v_mul_legacy_f32_e32 v107, s13, v107
  2318: v_rcp_f32_e32 v115, v122
  231c: v_fma_f32 v111, v115, s3, 0xbcea4a8c                 ; 0xbcea4a8c=-0.0286f
  2328: v_cmp_lt_f32_e64 s3, 0, v107
  2330: v_sub_f32_e32 v111, v111, v109
  2334: s_waitcnt lgkmcnt(0)
  2338: v_fma_f32 v111, s25, v111, v109
  2340: v_mul_legacy_f32_e32 v122, v110, v111
  2344: v_cmp_lt_f32_e32 vcc_lo, 0, v122
  2348: s_or_b32 s3, vcc_lo, s3
  234c: s_and_saveexec_b32 s12, s3
  2350: s_cbranch_execz 0x6b                                 ; -> L_2500
  2354: s_load_dwordx4 s[4:7], s[8:9], 0x300
  235c: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  2364: v_add_f32_e64 v111, |v19|, -0.5 clamp mul:2
  236c: v_fma_f32 v110, -s24, v99, -0.5
  2374: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  237c: s_mov_b32 s29, 0xc00000
  2384: s_mov_b32 s28, 0
  2388: s_mov_b32 s31, 0
  238c: v_exp_f32_e32 v110, v110
  2390: v_mul_legacy_f32_e32 v110, v110, v113
  2394: s_waitcnt lgkmcnt(0)
  2398: s_buffer_load_dword s13, s[4:7], 0x5f0
  23a0: s_buffer_load_dword s3, s[4:7], 0x608
  23a8: s_waitcnt lgkmcnt(0)
  23ac: s_and_b32 s4, s13, 63
  23b0: v_cvt_f32_ubyte0_e32 v109, s4
  23b4: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  23bc: v_mul_legacy_f32_e32 v109, 0x40b2d2d8, v109          ; 0x40b2d2d8=5.588238f
  23c4: v_add_f32_e32 v98, v109, v98
  23c8: v_add_f32_e32 v97, v109, v97
  23cc: v_add_f32_e64 v109, |v29|, -0.5 clamp mul:2
  23d4: v_mul_legacy_f32_e32 v98, 0x3bbf4590, v98            ; 0x3bbf4590=0.00583715f
  23dc: v_fmac_f32_e32 v98, 0x3d897143, v97                  ; 0x3d897143=0.06711056f
  23e4: v_add_f32_e64 v97, |v30|, -0.5 clamp mul:2
  23ec: s_waitcnt lgkmcnt(0)
  23f0: s_buffer_load_dword s13, s[4:7], 0x75c
  23f8: s_buffer_load_dwordx4 s[24:27], s[4:7], 0x764
  2400: v_fract_f32_e32 v98, v98
  2404: v_add_f32_e32 v97, v109, v97
  2408: v_mul_legacy_f32_e32 v98, 0x4253ee82, v98            ; 0x4253ee82=52.98292f
  2410: v_add_f32_e32 v111, v97, v111
  2414: v_fract_f32_e32 v98, v98
  2418: v_mul_legacy_f32_e32 v98, v111, v98
  241c: v_mul_legacy_f32_e64 v111, 0x3cc391d1, s3            ; 0x3cc391d1=0.02387324f
  2428: v_cmp_lt_f32_e64 s3, v98, v97
  2430: v_cmp_lt_f32_e32 vcc_lo, v98, v109
  2434: s_or_b32 s3, vcc_lo, s3
  2438: v_cndmask_b32_e64 v109, v112, v110, s3
  2440: v_cndmask_b32_e32 v110, v25, v112, vcc_lo
  2444: s_buffer_load_dword s3, s[4:7], 0xacc
  244c: s_waitcnt lgkmcnt(0)
  2450: v_fma_f32 v97, s24, v109, v111
  2458: v_mul_legacy_f32_e32 v98, s24, v110
  245c: v_fma_f32 v112, s24, v110, 0.5
  2464: v_fma_f32 v110, s24, v110, v111
  246c: v_fma_f32 v114, s24, v109, 0.5
  2474: v_mul_legacy_f32_e32 v97, 0x3d99999a, v97            ; 0x3d99999a=0.075f
  247c: v_mul_legacy_f32_e32 v98, 0x3d99999a, v98            ; 0x3d99999a=0.075f
  2484: v_subrev_f32_e32 v111, v111, v112
  2488: image_sample_lz v[97:98], [v98,v97], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  2494: v_nop
  2498: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  24a0: v_mul_legacy_f32_e32 v99, s3, v99
  24a4: v_fma_f32 v99, v99, s26, 1.0
  24ac: v_log_f32_e32 v99, v99
  24b0: v_max_f32_e32 v99, 0, v99
  24b4: s_waitcnt vmcnt(0)
  24b8: v_fma_f32 v109, s24, v109, v98
  24c0: v_add_f32_e32 v110, v110, v97
  24c4: v_sub_f32_e32 v98, v114, v98
  24c8: v_sub_f32_e32 v97, v111, v97
  24cc: s_waitcnt lgkmcnt(0)
  24d0: image_sample_l v97, [v97,v98,v99], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  24dc: image_sample_l v98, [v110,v109,v99], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  24e8: s_waitcnt vmcnt(0)
  24ec: v_add_f32_e64 v97, v97, v98 div:2
  24f4: v_mul_legacy_f32_e32 v97, s13, v97
  24f8: v_mul_legacy_f32_e32 v107, v97, v107
  24fc: v_mul_legacy_f32_e32 v122, v97, v122
L_2500:
  2500: s_mov_b32 exec_lo, s32
L_2504:
  2504: v_mov_b32_e32 v109, 0
  2508: s_mov_b32 s3, exec_lo
  250c: v_mov_b32_e32 v110, v109
  2510: v_mov_b32_e32 v111, v109
  2514: v_cmpx_lt_f32_e32 0, v122
  2518: s_cbranch_execz 65                                   ; -> L_2620
  251c: v_mul_legacy_f32_e32 v97, 0x3903126f, v113           ; 0x3903126f=0.000125f
  2524: s_load_dwordx4 s[24:27], s[8:9], 0x3a0
  252c: s_load_dwordx8 s[16:23], s[8:9], 0x1320
  2534: s_movk_i32 s40, 0x92
  2538: s_mov_b32 s41, 0xc00000
  2540: v_log_f32_e32 v97, v97
  2544: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  254c: s_mov_b32 s43, 0
  2550: s_load_dwordx4 s[4:7], s[10:11], null
  2558: v_mul_legacy_f32_e32 v109, 0x3ea2f983, v122          ; 0x3ea2f983=0.3183099f
  2560: v_mul_legacy_f32_e32 v97, 0x3e800000, v97            ; 0x3e800000=0.25f
  2568: v_exp_f32_e32 v97, v97
  256c: s_waitcnt lgkmcnt(0)
  2570: s_buffer_load_dwordx4 s[28:31], s[4:7], 0x110
  2578: s_buffer_load_dwordx4 s[4:7], s[4:7], 0x12c
  2580: image_sample_lz v[97:99], v97, s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_1D
  2588: s_waitcnt lgkmcnt(0)
  258c: s_buffer_load_dword s7, s[24:27], 84
  2594: v_add_f32_e64 v110, s30, s30
  259c: v_mul_legacy_f32_e64 v111, -s29, v30
  25a4: s_waitcnt lgkmcnt(0)
  25a8: v_mul_legacy_f32_e64 v112, s7, s4
  25b0: v_mul_legacy_f32_e64 v113, s7, s5
  25b8: v_sub_f32_e32 v110, s30, v110
  25bc: v_fmac_f32_e64 v111, -s28, v29
  25c4: v_mul_legacy_f32_e64 v114, s7, s6
  25cc: v_sub_f32_e32 v115, 0, v110
  25d0: v_fmac_f32_e64 v111, -v110, v19 clamp
  25d8: v_sub_f32_e64 v110, 1.0, |v115|
  25e0: v_mul_legacy_f32_e32 v109, v109, v111
  25e4: v_mul_legacy_f32_e32 v111, v110, v110
  25e8: v_mul_legacy_f32_e32 v110, 0x3f7ae148, v110          ; 0x3f7ae148=0.98f
  25f0: v_mul_legacy_f32_e32 v111, v111, v111
  25f4: v_mul_legacy_f32_e32 v110, v110, v111
  25f8: v_add_f32_e32 v110, 0x3ca3d70a, v110                 ; 0x3ca3d70a=0.02f
  2600: v_mul_legacy_f32_e32 v109, v110, v109
  2604: s_waitcnt vmcnt(0)
  2608: v_mul_legacy_f32_e32 v97, v112, v97
  260c: v_mul_legacy_f32_e32 v98, v113, v98
  2610: v_mul_legacy_f32_e32 v99, v114, v99
  2614: v_mul_legacy_f32_e32 v111, v97, v109
  2618: v_mul_legacy_f32_e32 v110, v98, v109
  261c: v_mul_legacy_f32_e32 v109, v99, v109
L_2620:
  2620: s_mov_b32 exec_lo, s3
  2624: s_load_dwordx8 s[16:23], s[10:11], 0x140
  262c: v_mul_legacy_f32_e32 v97, 0x3e000000, v24            ; 0x3e000000=0.125f
  2634: v_mul_legacy_f32_e32 v98, 0x3e000000, v23            ; 0x3e000000=0.125f
  263c: s_mov_b32 s50, exec_lo
  2640: v_cvt_u32_f32_e32 v112, v97
  2644: v_mov_b32_e32 v97, 0
  2648: v_cvt_u32_f32_e32 v113, v98
  264c: v_mov_b32_e32 v98, v97
  2650: v_mov_b32_e32 v99, v97
  2654: v_mov_b32_e32 v114, v97
  2658: v_mov_b32_e32 v115, v97
  265c: v_mov_b32_e32 v116, v97
  2660: s_waitcnt lgkmcnt(0)
  2664: image_load v117, [v112,v113,v97], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  2670: s_waitcnt vmcnt(0)
  2674: v_cmpx_ne_u32_e32 -1, v117
  2678: s_cbranch_execz 0xe07                                ; -> L_5e98
  267c: v_and_b32_e32 v97, 0xffff, v117
  2684: v_lshrrev_b32_e32 v98, 16, v117
  2688: s_or_saveexec_b32 s4, -1
  268c: v_cndmask_b32_e64 v0, -1, v97, s4
  2694: v_min_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  269c: v_min_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  26a4: v_min_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  26ac: v_min_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  26b4: v_permlanex16_b32 v1, v0, 0, 0
  26bc: v_min_u32_e32 v0, v1, v0
  26c0: v_readlane_b32 s3, v0, 0
  26c8: s_mov_b32 exec_lo, s4
  26cc: s_or_saveexec_b32 s4, -1
  26d0: v_cndmask_b32_e64 v0, 0, v98, s4
  26d8: v_max_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  26e0: v_max_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  26e8: v_max_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  26f0: v_max_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  26f8: v_permlanex16_b32 v1, v0, 0, 0
  2700: v_max_u32_e32 v0, v1, v0
  2704: v_readlane_b32 s60, v0, 0
  270c: s_mov_b32 exec_lo, s4
  2710: v_mov_b32_e32 v97, 0
  2714: s_cmp_gt_u32 s3, s60
  2718: s_cbranch_scc1 0xdda                                 ; -> L_5e84
  271c: v_mov_b32_e32 v97, 0
  2720: v_mov_b32_e32 v117, s3
  2724: s_mov_b32 s59, 0
  2728: s_mov_b32 s58, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2730: s_mov_b32 s57, 0xc00000
  2738: v_mov_b32_e32 v98, v97
  273c: v_mov_b32_e32 v99, v97
  2740: v_mov_b32_e32 v114, v97
  2744: v_mov_b32_e32 v115, v97
  2748: v_mov_b32_e32 v116, v97
  274c: s_movk_i32 s56, 0x92
  2750: s_branch 3                                           ; -> L_2760
  2754: s_nop 0
L_2758:
  2758: v_mov_b32_e32 v117, s61
  275c: s_nop 0
L_2760:
  2760: s_load_dwordx8 s[16:23], s[10:11], 0x140
  2768: v_readfirstlane_b32 s62, v117
  276c: s_add_i32 s61, s62, 1
  2770: v_mov_b32_e32 v117, s61
  2774: s_waitcnt lgkmcnt(0)
  2778: image_load v117, [v112,v113,v117], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  2784: s_or_saveexec_b32 s3, -1
  2788: s_waitcnt vmcnt(0)
  278c: v_cndmask_b32_e64 v0, 0, v117, s3
  2794: v_or_b32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  279c: v_or_b32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  27a4: v_or_b32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  27ac: v_or_b32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  27b4: v_permlanex16_b32 v1, v0, 0, 0
  27bc: v_or_b32_e32 v0, v1, v0
  27c0: v_readlane_b32 s4, v0, 0
  27c8: s_mov_b32 exec_lo, s3
  27cc: s_cmp_eq_u32 s4, 0
  27d0: s_cbranch_scc1 0xda9                                 ; -> L_5e78
  27d4: s_nop 0
  27d8: v_mov_b32_e32 v118, s4
  27dc: s_branch 2                                           ; -> L_27e8
L_27e0:
  27e0: v_mov_b32_e32 v118, s3
  27e4: s_nop 0
L_27e8:
  27e8: v_readfirstlane_b32 s63, v118
  27ec: s_mov_b32 s65, exec_lo
  27f0: s_ff1_i32_b32 s82, s63
  27f4: s_and_b32 s3, s82, 31
  27f8: s_lshl_b32 s64, 1, s3
  27fc: v_and_b32_e32 v118, s64, v117
  2800: v_cmpx_ne_u32_e32 0, v118
  2804: s_cbranch_execz 0xd98                                ; -> L_5e68
  2808: s_load_dwordx4 s[36:39], s[8:9], 0x360
  2810: s_lshl_b32 s30, s62, 5
  2814: v_mov_b32_e32 v125, v13
  2818: s_add_i32 s82, s82, s30
  281c: v_mov_b32_e32 v119, v94
  2820: s_lshl_b32 s66, s82, 9
  2824: v_mov_b32_e32 v123, v101
  2828: s_or_b32 s3, s66, 64
  282c: v_mov_b32_e32 v122, v100
  2830: v_mov_b32_e32 v124, v102
  2834: v_mov_b32_e32 v126, v28
  2838: v_mov_b32_e32 v120, v104
  283c: v_mov_b32_e32 v121, v105
  2840: v_mov_b32_e32 v143, v95
  2844: v_mov_b32_e32 v147, 0
  2848: s_mov_b32 s85, s48
  284c: s_mov_b32 s86, 0
  2850: s_waitcnt lgkmcnt(0)
  2854: s_buffer_load_dwordx4 s[32:35], s[36:39], s3
  285c: s_waitcnt lgkmcnt(0)
  2860: v_cvt_f32_ubyte3_e32 v127, s35
  2864: v_mul_legacy_f32_e32 v118, 0x3b808081, v127          ; 0x3b808081=0.003921569f
  286c: s_mov_b32 null, 0
  2870: v_readfirstlane_b32 s3, v118
  2874: v_mov_b32_e32 v118, 0x3a83126f                       ; 0x3a83126f=0.001f
  287c: v_cmp_le_f32_e64 s4, s3, 0
  2884: s_and_b32 vcc_lo, exec_lo, s4
  2888: s_cbranch_vccnz 73                                   ; -> L_29b0
  288c: s_nop 0
  2890: v_sub_f32_e32 v119, 1.0, v13
  2894: v_sub_f32_e64 v118, 1.0, s49
  289c: v_fma_f32 v126, s3, v27, v28
  28a4: v_fma_f32 v125, s3, v119, v13
  28ac: v_mul_legacy_f32_e32 v118, s3, v118
  28b0: v_mul_legacy_f32_e32 v119, v125, v125
  28b4: v_add_f32_e32 v120, 0xbda3d70a, v125                 ; 0xbda3d70a=-0.08f
  28bc: v_add_f32_e32 v118, s49, v118
  28c0: v_max_f32_e32 v119, 0x3a83126f, v119                 ; 0x3a83126f=0.001f
  28c8: v_mul_legacy_f32_e64 v143, 0x3f8b2164, v120 clamp    ; 0x3f8b2164=1.086957f
  28d4: s_and_saveexec_b32 s4, s2
  28d8: v_mov_b32_e32 v122, 0x3a83126f                       ; 0x3a83126f=0.001f
  28e0: v_mul_legacy_f32_e32 v121, v119, v119
  28e4: v_fma_f32 v120, -v119, v119, 1.0
  28ec: v_mov_b32_e32 v123, v122
  28f0: v_fmac_f32_e32 v121, v96, v120
  28f4: s_nop 0
  28f8: s_andn2_b32 exec_lo, s4, exec_lo
  28fc: s_nop 0
  2900: v_add_f32_e32 v120, 1.0, v60
  2904: v_sub_f32_e32 v121, 1.0, v60
  2908: v_mul_legacy_f32_e32 v120, v119, v120
  290c: v_mul_legacy_f32_e32 v121, v119, v121
  2910: v_max_f32_e32 v123, 0x3a83126f, v120                 ; 0x3a83126f=0.001f
  2918: v_max_f32_e32 v122, 0x3a83126f, v121                 ; 0x3a83126f=0.001f
  2920: v_mul_legacy_f32_e32 v120, v123, v71
  2924: v_mul_legacy_f32_e32 v124, v122, v72
  2928: v_fma_f32 v121, v120, v120, v96
  2930: v_fmac_f32_e32 v121, v124, v124
  2934: s_nop 0
  2938: s_mov_b32 exec_lo, s4
  293c: v_mul_legacy_f32_e32 v120, v126, v126
  2940: v_mul_legacy_f32_e32 v118, v118, v118
  2944: v_mov_b32_e32 v147, 0
  2948: v_max_f32_e32 v120, 0x3a83126f, v120                 ; 0x3a83126f=0.001f
  2950: v_max_f32_e32 v129, 0x3a83126f, v118                 ; 0x3a83126f=0.001f
  2958: v_mov_b32_e32 v118, 0x3a83126f                       ; 0x3a83126f=0.001f
  2960: v_mul_legacy_f32_e32 v128, v120, v120
  2964: v_fma_f32 v124, -v120, v120, 1.0
  296c: v_readfirstlane_b32 s85, v129
  2970: v_fmac_f32_e32 v128, v103, v124
  2974: v_sqrt_f32_e32 v124, v121
  2978: v_sqrt_f32_e32 v121, v128
  297c: s_and_saveexec_b32 s4, s0
  2980: v_mul_legacy_f32_e32 v118, 0x3b8bad12, v127          ; 0x3b8bad12=0.004262575f
  2988: v_mul_legacy_f32_e64 v127, s3, s3
  2990: v_add_f32_e32 v118, 0xbdb21642, v118                 ; 0xbdb21642=-0.08695652f
  2998: v_max_f32_e64 v147, v118, v118 clamp
  29a0: v_max_f32_e32 v118, 0x3a83126f, v127                 ; 0x3a83126f=0.001f
  29a8: s_mov_b32 exec_lo, s4
  29ac: s_mov_b32 s86, s3
L_29b0:
  29b0: s_load_dwordx4 s[4:7], s[8:9], 0x360
  29b8: s_add_i32 s3, s66, 32
  29bc: s_buffer_load_dwordx8 s[16:23], s[36:39], s66
  29c4: v_mov_b32_e32 v152, 0
  29c8: s_waitcnt lgkmcnt(0)
  29cc: s_buffer_load_dwordx4 s[44:47], s[4:7], s3
  29d4: v_cvt_f32_f16_e32 v128, s21
  29d8: v_cvt_f32_f16_sdwa v130, s21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  29e0: v_cvt_f32_f16_e32 v131, s22
  29e4: v_sub_f32_e32 v137, s17, v9
  29e8: s_and_b32 s4, 0x20000, s22
  29f0: v_mul_legacy_f32_e32 v127, v128, v128
  29f4: v_mul_legacy_f32_e32 v129, v130, v130
  29f8: v_mul_legacy_f32_e32 v138, v131, v131
  29fc: v_lshrrev_b32_e64 v169, 30, s22
  2a04: v_add_f32_e32 v127, v129, v127
  2a08: v_mul_legacy_f32_e32 v129, v137, v137
  2a0c: v_add_f32_e32 v127, v138, v127
  2a10: s_waitcnt lgkmcnt(0)
  2a14: s_lshr_b32 s3, s44, 16
  2a18: v_cvt_f32_f16_e32 v132, s44
  2a1c: v_cvt_f32_f16_e32 v133, s3
  2a20: v_cvt_f32_f16_e32 v134, s45
  2a24: v_rsq_f32_e32 v141, v127
  2a28: s_lshr_b32 s3, s47, 16
  2a2c: v_mul_legacy_f32_e32 v135, v132, v132
  2a30: v_mul_legacy_f32_e32 v136, v133, v133
  2a34: v_mul_legacy_f32_e32 v139, v134, v134
  2a38: v_cvt_f32_f16_e32 v142, s3
  2a3c: s_cmp_eq_u32 s4, 0
  2a40: v_cvt_f32_f16_e32 v186, s47
  2a44: v_add_f32_e32 v135, v136, v135
  2a48: v_sub_f32_e32 v136, s16, v7
  2a4c: v_mul_legacy_f32_e32 v187, v130, v141
  2a50: v_mul_legacy_f32_e32 v189, v131, v141
  2a54: v_mul_legacy_f32_e32 v188, v128, v141
  2a58: v_add_f32_e32 v138, v139, v135
  2a5c: v_sub_f32_e32 v135, s18, v8
  2a60: v_fmac_f32_e32 v129, v136, v136
  2a64: v_and_b32_e32 v139, 3, v15
  2a68: v_rsq_f32_e32 v138, v138
  2a6c: v_fmac_f32_e32 v129, v135, v135
  2a70: v_cmp_eq_u32_e32 vcc_lo, 1, v139
  2a74: v_readfirstlane_b32 s28, v142
  2a78: s_cselect_b32 s3, exec_lo, 0
  2a7c: v_rsq_f32_e32 v140, v129
  2a80: s_or_b32 s3, vcc_lo, s3
  2a84: v_mul_legacy_f32_e32 v198, v134, v138
  2a88: v_mul_legacy_f32_e32 v192, v133, v138
  2a8c: v_mul_legacy_f32_e32 v128, v187, v198
  2a90: v_mul_legacy_f32_e32 v131, v189, v192
  2a94: v_sqrt_f32_e32 v127, v129
  2a98: v_mul_legacy_f32_e32 v197, v132, v138
  2a9c: v_mul_legacy_f32_e32 v132, v189, v197
  2aa0: v_mul_legacy_f32_e32 v133, v188, v198
  2aa4: v_mul_legacy_f32_e32 v134, v188, v192
  2aa8: v_mul_legacy_f32_e32 v138, v187, v197
  2aac: v_subrev_f32_e32 v191, v131, v128
  2ab0: v_mul_legacy_f32_e32 v130, v140, v136
  2ab4: v_mul_legacy_f32_e32 v131, v140, v137
  2ab8: v_mul_legacy_f32_e32 v128, v140, v135
  2abc: v_subrev_f32_e32 v190, v133, v132
  2ac0: v_subrev_f32_e32 v193, v138, v134
  2ac4: s_and_saveexec_b32 s12, s3
  2ac8: s_cbranch_execz 0x71                                 ; -> L_2c90
  2acc: s_nop 0
  2ad0: s_add_u32 s3, s66, 24
  2ad4: v_mov_b32_e32 v152, 0
  2ad8: s_buffer_load_dword s3, s[36:39], s3
  2ae0: s_waitcnt lgkmcnt(0)
  2ae4: v_lshrrev_b32_e64 v132, 26, s3
  2aec: v_and_b32_e32 v132, 1, v132
  2af0: s_mov_b32 null, 0
  2af4: v_cmp_eq_u32_e64 s3, 1, v132
  2afc: s_and_b32 s3, vcc_lo, s3
  2b00: s_xor_b32 s3, s3, -1
  2b04: s_and_saveexec_b32 s13, s3
  2b08: s_cbranch_execz 97                                   ; -> L_2c90
  2b0c: s_nop 0
  2b10: v_mov_b32_e32 v132, 1.0
  2b14: s_and_b32 vcc_lo, exec_lo, s76
  2b18: s_cbranch_vccnz 17                                   ; -> L_2b60
  2b1c: s_nop 0
  2b20: s_add_u32 s3, s66, 24
  2b24: v_sub_f32_e32 v134, 1.0, v31
  2b28: s_buffer_load_dword s3, s[36:39], s3
  2b30: s_waitcnt lgkmcnt(0)
  2b34: v_lshrrev_b32_e64 v132, 22, s3
  2b3c: v_lshrrev_b32_e64 v133, 23, s3
  2b44: v_and_b32_e32 v132, 1, v132
  2b48: v_and_b32_e32 v133, 1, v133
  2b4c: v_cmp_eq_u32_e32 vcc_lo, 1, v132
  2b50: v_cndmask_b32_e32 v132, 1.0, v31, vcc_lo
  2b54: v_cmp_eq_u32_e32 vcc_lo, 1, v133
  2b58: v_cndmask_b32_e32 v132, v132, v134, vcc_lo
  2b5c: s_nop 0
L_2b60:
  2b60: s_add_u32 s3, s66, 24
  2b64: s_mov_b32 s16, 0x1000000
  2b6c: s_buffer_load_dword s4, s[36:39], s3
  2b74: v_mul_legacy_f32_e32 v138, v132, v108
  2b78: v_sub_f32_e32 v133, 1.0, v108
  2b7c: s_waitcnt lgkmcnt(0)
  2b80: v_lshrrev_b32_e64 v134, 20, s4
  2b88: s_and_b32 s3, s16, s4
  2b8c: s_cmp_eq_u32 s3, 0
  2b90: v_and_b32_e32 v134, 1, v134
  2b94: s_cselect_b32 vcc_lo, exec_lo, 0
  2b98: v_cmp_eq_u32_e64 s3, 1, v134
  2ba0: v_lshrrev_b32_e64 v134, 21, s4
  2ba8: v_cndmask_b32_e64 v132, v132, v138, s3
  2bb0: v_and_b32_e32 v134, 1, v134
  2bb4: v_mul_legacy_f32_e32 v133, v132, v133
  2bb8: v_cmp_eq_u32_e64 s3, 1, v134
  2bc0: v_cndmask_b32_e64 v152, v132, v133, s3
  2bc8: s_cbranch_vccnz 49                                   ; -> L_2c90
  2bcc: s_nop 0
  2bd0: s_load_dwordx4 s[4:7], s[8:9], 0x360
  2bd8: s_add_i32 s3, s66, 60
  2bdc: v_mov_b32_e32 v132, 1.0
  2be0: s_waitcnt lgkmcnt(0)
  2be4: s_buffer_load_dword s3, s[4:7], s3
  2bec: s_waitcnt lgkmcnt(0)
  2bf0: s_cmp_lt_u32 s3, s16
  2bf4: s_cbranch_scc1 26                                    ; -> L_2c60
  2bf8: v_mov_b32_e32 v132, 1.0
  2bfc: s_mov_b32 s17, 0
L_2c00:
  2c00: s_load_dwordx4 s[4:7], s[8:9], 0x360
  2c08: s_lshl_b32 s16, s17, 5
  2c0c: s_add_i32 s17, s17, 1
  2c10: s_or_b32 s16, s16, 16
  2c14: s_addk_i32 s16, 0x90
  2c18: s_add_i32 s16, s66, s16
  2c1c: s_waitcnt lgkmcnt(0)
  2c20: s_buffer_load_dwordx4 s[4:7], s[4:7], s16
  2c28: s_waitcnt lgkmcnt(0)
  2c2c: v_mul_legacy_f32_e64 v133, -v137, s5
  2c34: v_fmac_f32_e64 v133, -v136, s4
  2c3c: s_lshr_b32 s4, s3, 24
  2c40: s_cmp_ge_u32 s17, s4
  2c44: v_fmac_f32_e64 v133, -v135, s6
  2c4c: v_add_f32_e64 v133, v133, s7 clamp
  2c54: v_mul_legacy_f32_e32 v133, v133, v133
  2c58: v_mul_legacy_f32_e32 v132, v133, v132
  2c5c: s_cbranch_scc0 -24                                   ; -> L_2c00
L_2c60:
  2c60: s_add_u32 s3, s66, 24
  2c64: v_sub_f32_e32 v134, 1.0, v132
  2c68: s_buffer_load_dword s3, s[36:39], s3
  2c70: s_waitcnt lgkmcnt(0)
  2c74: v_lshrrev_b32_e64 v133, 27, s3
  2c7c: v_and_b32_e32 v133, 1, v133
  2c80: v_cmp_eq_u32_e32 vcc_lo, 1, v133
  2c84: v_cndmask_b32_e32 v132, v132, v134, vcc_lo
  2c88: v_mul_legacy_f32_e32 v152, v132, v152
  2c8c: s_nop 0
L_2c90:
  2c90: s_mov_b32 exec_lo, s12
  2c94: v_mov_b32_e32 v142, 0
  2c98: s_mov_b32 s44, exec_lo
  2c9c: v_mov_b32_e32 v174, v142
  2ca0: v_mov_b32_e32 v155, v142
  2ca4: v_mov_b32_e32 v162, v142
  2ca8: v_mov_b32_e32 v156, v142
  2cac: v_mov_b32_e32 v163, v142
  2cb0: v_mov_b32_e32 v164, v142
  2cb4: v_mov_b32_e32 v166, v142
  2cb8: v_mov_b32_e32 v167, v142
  2cbc: v_mov_b32_e32 v173, v142
  2cc0: v_mov_b32_e32 v171, v142
  2cc4: v_mov_b32_e32 v172, v142
  2cc8: v_mov_b32_e32 v157, v142
  2ccc: v_mov_b32_e32 v159, v142
  2cd0: v_mov_b32_e32 v161, v142
  2cd4: v_mov_b32_e32 v144, v142
  2cd8: v_mov_b32_e32 v146, v142
  2cdc: v_mov_b32_e32 v145, v142
  2ce0: v_mov_b32_e32 v149, v142
  2ce4: v_mov_b32_e32 v133, v142
  2ce8: v_mov_b32_e32 v134, v142
  2cec: v_mov_b32_e32 v138, v142
  2cf0: v_mov_b32_e32 v140, v142
  2cf4: v_mov_b32_e32 v139, v142
  2cf8: v_mov_b32_e32 v141, v142
  2cfc: v_mov_b32_e32 v160, v142
  2d00: v_mov_b32_e32 v158, v142
  2d04: v_mov_b32_e32 v150, v142
  2d08: v_mov_b32_e32 v165, v142
  2d0c: v_mov_b32_e32 v151, v142
  2d10: v_mov_b32_e32 v148, v142
  2d14: v_mov_b32_e32 v132, v142
  2d18: v_mov_b32_e32 v153, v142
  2d1c: v_mov_b32_e32 v154, v142
  2d20: v_mov_b32_e32 v175, v142
  2d24: v_cmpx_lg_f32_e32 0, v152
  2d28: s_cbranch_execz 0xa17                                ; -> L_5588
  2d2c: s_nop 0
  2d30: s_load_dwordx4 s[4:7], s[8:9], 0x360
  2d38: s_add_i32 s3, s66, 80
  2d40: s_movk_i32 s12, 0x1ff
  2d44: v_mov_b32_e32 v132, 1.0
  2d48: s_waitcnt lgkmcnt(0)
  2d4c: s_buffer_load_dwordx4 s[4:7], s[4:7], s3
  2d54: s_waitcnt lgkmcnt(0)
  2d58: s_and_b32 s3, s5, s12
  2d5c: s_cmp_eq_u32 s3, s12
  2d60: s_cbranch_scc1 0x8f                                  ; -> L_2fa0
  2d64: s_nop 0
  2d68: s_load_dwordx4 s[24:27], s[8:9], 0x1640
  2d70: s_load_dwordx4 s[16:19], s[10:11], 96
  2d78: s_lshl_b32 s30, s3, 3
  2d7c: v_cvt_i32_f32_e32 v133, v23
  2d80: v_cvt_i32_f32_e32 v132, v24
  2d84: s_mov_b32 s3, 0x41700000                             ; 0x41700000=15f
  2d8c: s_waitcnt lgkmcnt(0)
  2d90: s_buffer_load_dwordx2 s[12:13], s[16:19], s30
  2d98: s_load_dwordx8 s[16:23], s[8:9], 0xf20
  2da0: s_waitcnt lgkmcnt(0)
  2da4: v_add_nc_u32_e32 v138, s13, v133
  2da8: v_add_nc_u32_e32 v134, s12, v132
  2dac: s_buffer_load_dword s13, s[24:27], 0x88
  2db4: v_ashrrev_i32_e32 v139, 31, v138
  2db8: v_ashrrev_i32_e32 v140, 31, v134
  2dbc: v_lshrrev_b32_e32 v139, 29, v139
  2dc0: v_lshrrev_b32_e32 v140, 29, v140
  2dc4: v_add_nc_u32_e32 v138, v138, v139
  2dc8: v_add_nc_u32_e32 v134, v134, v140
  2dcc: v_ashrrev_i32_e32 v138, 3, v138
  2dd0: v_ashrrev_i32_e32 v134, 3, v134
  2dd4: s_waitcnt lgkmcnt(0)
  2dd8: s_and_b32 s12, 1, s13
  2ddc: s_cmp_eq_u32 s12, 1
  2de0: image_load v134, [v134,v138], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2dec: s_cselect_b32 s3, s3, 0x437f0000                     ; 0x437f0000=255f
  2df4: v_rcp_f32_e32 v138, s3
  2df8: s_mov_b32 s3, exec_lo
  2dfc: s_waitcnt vmcnt(0)
  2e00: v_cvt_f32_u32_e32 v139, v134
  2e04: v_mul_legacy_f32_e32 v138, v139, v138
  2e08: v_mov_b32_e32 v139, v138
  2e0c: v_cmpx_lt_u32_e32 0xff, v134
  2e14: s_cbranch_execz 94                                   ; -> L_2f90
  2e18: s_load_dwordx4 s[16:19], s[8:9], 0x1640
  2e20: s_add_i32 s24, s12, 1
  2e24: v_add_nc_u32_e32 v134, 0xffffff00, v134
  2e2c: v_cvt_f32_ubyte0_e32 v139, s24
  2e30: s_lshl_b32 s13, s13, 2
  2e34: v_and_b32_e32 v133, 7, v133
  2e38: s_and_b32 s13, s13, 4
  2e3c: v_rcp_f32_e32 v139, v139
  2e40: s_xor_b32 s25, s13, 4
  2e44: s_xor_b32 s13, s13, 7
  2e48: s_add_i32 s25, s25, 4
  2e4c: v_mul_legacy_f32_e32 v139, 0x4f7ffffe, v139
  2e54: s_waitcnt lgkmcnt(0)
  2e58: s_buffer_load_dword s16, s[16:19], 80
  2e60: s_waitcnt lgkmcnt(0)
  2e64: v_cvt_f32_u32_e32 v138, s16
  2e68: s_sub_i32 s18, 0, s16
  2e6c: v_rcp_f32_e32 v138, v138
  2e70: v_mul_legacy_f32_e32 v138, 0x4f7ffffe, v138
  2e78: v_cvt_u32_f32_e32 v138, v138
  2e7c: v_readfirstlane_b32 s17, v138
  2e80: v_cvt_u32_f32_e32 v138, v139
  2e84: s_mul_i32 s18, s18, s17
  2e88: s_mul_hi_u32 s18, s17, s18
  2e8c: s_add_i32 s17, s17, s18
  2e90: s_not_b32 s18, s12
  2e94: v_mul_hi_u32 v139, v134, s17
  2e9c: v_readfirstlane_b32 s17, v138
  2ea0: s_mul_i32 s18, s18, s17
  2ea4: v_mul_lo_u32 v138, v139, s16
  2eac: s_mul_hi_u32 s18, s17, s18
  2eb0: v_add_nc_u32_e32 v141, 1, v139
  2eb4: s_add_i32 s17, s17, s18
  2eb8: s_cmp_eq_u32 s12, 0
  2ebc: v_mul_hi_u32 v140, v132, s17
  2ec4: v_sub_nc_u32_e32 v138, v134, v138
  2ec8: v_cmp_le_u32_e32 vcc_lo, s16, v138
  2ecc: v_subrev_nc_u32_e32 v144, s16, v138
  2ed0: v_mul_lo_u32 v142, v140, s24
  2ed8: v_cndmask_b32_e32 v139, v139, v141, vcc_lo
  2edc: v_cndmask_b32_e32 v138, v138, v144, vcc_lo
  2ee0: v_add_nc_u32_e32 v144, 1, v140
  2ee4: v_add_nc_u32_e32 v141, 1, v139
  2ee8: v_cmp_le_u32_e32 vcc_lo, s16, v138
  2eec: v_sub_nc_u32_e32 v142, v132, v142
  2ef0: v_cndmask_b32_e32 v138, v139, v141, vcc_lo
  2ef4: v_cmp_le_u32_e32 vcc_lo, s24, v142
  2ef8: v_subrev_nc_u32_e32 v139, s24, v142
  2efc: v_mul_lo_u32 v141, v138, s16
  2f04: v_cndmask_b32_e32 v140, v140, v144, vcc_lo
  2f08: v_cndmask_b32_e32 v139, v142, v139, vcc_lo
  2f0c: s_load_dwordx8 s[16:23], s[8:9], 0x1220
  2f14: v_lshl_or_b32 v133, v138, 3, v133
  2f1c: v_add_nc_u32_e32 v142, 1, v140
  2f20: v_cmp_le_u32_e32 vcc_lo, s24, v139
  2f24: v_sub_nc_u32_e32 v134, v134, v141
  2f28: v_cndmask_b32_e32 v139, v140, v142, vcc_lo
  2f2c: v_mul_lo_u32 v134, s25, v134
  2f34: v_and_b32_e32 v139, s13, v139
  2f38: v_add_nc_u32_e32 v134, v139, v134
  2f3c: s_waitcnt lgkmcnt(0)
  2f40: image_load v133, [v134,v133], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2f4c: s_cbranch_scc0 6                                     ; -> L_2f68
  2f50: s_waitcnt vmcnt(0)
  2f54: v_cvt_f32_u32_e32 v133, v133
  2f58: v_mul_legacy_f32_e32 v138, 0x3b808081, v133          ; 0x3b808081=0.003921569f
  2f60: v_mov_b32_e32 v139, v138
  2f64: s_branch 10                                          ; -> L_2f90
L_2f68:
  2f68: s_waitcnt vmcnt(0)
  2f6c: v_and_b32_e32 v134, 15, v133
  2f70: v_bfe_u32 v133, v133, 4, 4
  2f78: v_cvt_f32_ubyte0_e32 v134, v134
  2f7c: v_cvt_f32_ubyte0_e32 v133, v133
  2f80: v_mul_legacy_f32_e32 v139, 0x3d888889, v134          ; 0x3d888889=0.06666667f
  2f88: v_mul_legacy_f32_e32 v138, 0x3d888889, v133          ; 0x3d888889=0.06666667f
L_2f90:
  2f90: s_mov_b32 exec_lo, s3
  2f94: v_and_b32_e32 v132, 1, v132
  2f98: v_cmp_eq_u32_e32 vcc_lo, 1, v132
  2f9c: v_cndmask_b32_e32 v132, v139, v138, vcc_lo
L_2fa0:
  2fa0: s_load_dwordx4 s[16:19], s[8:9], 0x360
  2fa8: s_add_i32 s30, s66, 96
  2fb0: v_add_f32_e32 v132, -1.0, v132
  2fb4: v_mov_b32_e32 v142, 0
  2fb8: v_mul_legacy_f32_e32 v155, 0x3b808081, v132          ; 0x3b808081=0.003921569f
  2fc0: v_mov_b32_e32 v154, v142
  2fc4: v_mov_b32_e32 v153, v142
  2fc8: v_mov_b32_e32 v132, v142
  2fcc: v_mov_b32_e32 v148, v142
  2fd0: v_mov_b32_e32 v151, v142
  2fd4: v_mov_b32_e32 v165, v142
  2fd8: v_mov_b32_e32 v150, v142
  2fdc: v_mov_b32_e32 v158, v142
  2fe0: v_mov_b32_e32 v160, v142
  2fe4: v_mov_b32_e32 v141, v142
  2fe8: v_mov_b32_e32 v139, v142
  2fec: v_mov_b32_e32 v140, v142
  2ff0: s_waitcnt lgkmcnt(0)
  2ff4: s_buffer_load_dwordx2 s[12:13], s[16:19], s30
  2ffc: v_mov_b32_e32 v138, v142
  3000: v_mov_b32_e32 v134, v142
  3004: v_mov_b32_e32 v133, v142
  3008: v_mov_b32_e32 v149, v142
  300c: v_mov_b32_e32 v145, v142
  3010: v_mov_b32_e32 v146, v142
  3014: v_mov_b32_e32 v144, v142
  3018: v_mov_b32_e32 v161, v142
  301c: v_mov_b32_e32 v159, v142
  3020: v_mov_b32_e32 v157, v142
  3024: v_mov_b32_e32 v172, v142
  3028: v_mov_b32_e32 v171, v142
  302c: v_mov_b32_e32 v173, v142
  3030: v_mov_b32_e32 v167, v142
  3034: v_mov_b32_e32 v166, v142
  3038: v_mov_b32_e32 v164, v142
  303c: v_mov_b32_e32 v163, v142
  3040: v_mov_b32_e32 v162, v142
  3044: v_mov_b32_e32 v174, v142
  3048: s_waitcnt lgkmcnt(0)
  304c: v_cvt_f32_ubyte3_e32 v156, s12
  3050: v_fma_f32 v168, v155, v156, 1.0
  3058: v_mov_b32_e32 v156, v142
  305c: v_mov_b32_e32 v155, v142
  3060: v_mov_b32_e32 v175, v142
  3064: s_mov_b32 s12, exec_lo
  3068: v_mul_legacy_f32_e32 v152, v168, v152
  306c: v_cmpx_lg_f32_e32 0, v152
  3070: s_cbranch_execz 0x945                                ; -> L_5588
  3074: s_nop 0
  3078: s_load_dwordx4 s[16:19], s[8:9], 0x360
  3080: s_add_i32 s30, s66, 48
  3084: s_mov_b32 s20, 0xffffff
  308c: s_lshr_b32 s3, s4, 16
  3090: v_mul_legacy_f32_e32 v153, v187, v137
  3094: v_cvt_f32_f16_e32 v134, s3
  3098: v_cvt_f32_f16_e32 v183, s4
  309c: v_mov_b32_e32 v164, v186
  30a0: v_cmp_ne_u32_e32 vcc_lo, 1, v169
  30a4: v_fmac_f32_e32 v153, v188, v136
  30a8: v_mul_legacy_f32_e32 v175, v186, v186
  30ac: v_fmac_f32_e32 v153, v189, v135
  30b0: s_waitcnt lgkmcnt(0)
  30b4: s_buffer_load_dwordx4 s[40:43], s[16:19], s30
  30bc: s_waitcnt lgkmcnt(0)
  30c0: s_and_b32 s78, s40, s20
  30c4: s_cmp_lg_u32 s78, 0
  30c8: s_cselect_b32 s75, exec_lo, 0
  30cc: s_and_b32 s77, s35, s20
  30d0: s_cmp_lg_u32 s77, 0
  30d4: s_cselect_b32 s35, exec_lo, 0
  30d8: s_or_b32 s22, 18, 0x40000
  30e0: s_add_u32 s30, s66, 16
  30e4: s_add_i32 s21, s66, 0x70
  30ec: s_buffer_load_dword s20, s[36:39], s30
  30f4: s_buffer_load_dwordx4 s[52:55], s[16:19], s21
  30fc: s_mov_b32 null, 0
  3100: v_readfirstlane_b32 s30, v134
  3104: s_waitcnt lgkmcnt(0)
  3108: s_bfe_u32 s16, s20, s22
  310c: s_lshr_b32 s4, s54, 16
  3110: s_lshr_b32 s3, s53, 16
  3114: v_cvt_f32_f16_e32 v195, s4
  3118: v_cmp_eq_u32_e64 s4, 1, v169
  3120: v_cvt_f32_f16_e32 v194, s53
  3124: v_cvt_f32_f16_e32 v196, s54
  3128: v_cvt_f32_ubyte0_e32 v184, s16
  312c: v_cvt_f32_f16_e32 v185, s3
  3130: s_cbranch_vccnz 23                                   ; -> L_3190
  3134: s_nop 0
  3138: s_load_dwordx4 s[16:19], s[8:9], 0x300
  3140: v_sqrt_f32_e32 v134, v143
  3144: v_sub_f32_e32 v139, v143, v134
  3148: s_waitcnt lgkmcnt(0)
  314c: s_buffer_load_dword s3, s[16:19], 0x7fc
  3154: s_waitcnt lgkmcnt(0)
  3158: s_lshr_b32 s16, s3, 16
  315c: v_cvt_f32_f16_e32 v133, s3
  3160: v_cvt_f32_f16_e32 v132, s16
  3164: v_mul_legacy_f32_e32 v132, v186, v132
  3168: v_add_f32_e32 v132, v133, v132
  316c: v_sqrt_f32_e32 v133, v147
  3170: v_max_f32_e64 v132, v132, v132 clamp
  3178: v_fmac_f32_e32 v134, v132, v139
  317c: v_sub_f32_e32 v138, v147, v133
  3180: v_mov_b32_e32 v143, v134
  3184: v_fmac_f32_e32 v133, v132, v138
  3188: v_mov_b32_e32 v147, v133
  318c: s_nop 0
L_3190:
  3190: s_add_u32 s3, s66, 12
  3194: v_mul_legacy_f32_e32 v154, v30, v131
  3198: s_buffer_load_dword s16, s[36:39], s3
  31a0: s_mov_b32 null, 0
  31a4: v_cmp_eq_u32_e64 s3, 3, v59
  31ac: v_cmp_ne_u32_e32 vcc_lo, 0, v93
  31b0: v_cvt_f32_f16_e32 v199, s43
  31b4: v_fmac_f32_e32 v154, v29, v130
  31b8: v_cndmask_b32_e64 v133, v143, v147, s3
  31c0: v_cndmask_b32_e32 v155, v34, v89, vcc_lo
  31c4: v_cndmask_b32_e32 v157, v36, v88, vcc_lo
  31c8: v_cndmask_b32_e32 v156, v33, v87, vcc_lo
  31cc: v_fmac_f32_e32 v154, v19, v128
  31d0: v_mul_f32_e32 v132, v184, v133
  31d4: s_andn2_b32 vcc_lo, exec_lo, s4
  31d8: s_waitcnt lgkmcnt(0)
  31dc: v_cvt_f32_f16_e32 v174, s16
  31e0: s_cbranch_vccnz 0x1b1                                ; -> L_38a8
  31e4: s_nop 0
  31e8: s_buffer_load_dwordx8 s[16:23], s[36:39], s66
  31f0: v_cvt_f32_ubyte3_e32 v133, s32
  31f4: s_mov_b32 s40, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  31fc: v_cmp_gt_f32_e32 vcc_lo, 0, v154
  3200: v_fma_f32 v137, -v187, -v153, -v137
  3208: v_fma_f32 v136, -v188, -v153, -v136
  3210: v_mul_legacy_f32_e32 v142, 0x3b808081, v133          ; 0x3b808081=0.003921569f
  3218: v_mul_legacy_f32_e32 v133, v187, v142
  321c: v_mul_legacy_f32_e32 v134, v188, v142
  3220: v_mul_legacy_f32_e32 v138, v189, v142
  3224: v_mul_legacy_f32_e32 v137, v137, v137
  3228: v_cvt_f32_f16_e32 v149, s7
  322c: v_fma_f32 v135, -v189, -v153, -v135
  3234: v_cvt_f32_f16_e32 v148, s33
  3238: v_fmac_f32_e32 v137, v136, v136
  323c: s_mov_b32 s4, exec_lo
  3240: s_waitcnt lgkmcnt(0)
  3244: v_add_f32_e32 v143, s17, v133
  3248: v_sub_f32_e32 v160, v143, v9
  324c: v_add_f32_e32 v147, s16, v134
  3250: v_sub_f32_e32 v159, v147, v7
  3254: v_add_f32_e32 v144, s18, v138
  3258: v_mul_legacy_f32_e32 v133, v160, v160
  325c: v_sub_f32_e32 v158, v144, v8
  3260: v_sqrt_f32_e64 v138, |v154|
  3268: s_load_dwordx4 s[16:19], s[8:9], 0x140
  3270: v_fmac_f32_e32 v133, v159, v159
  3274: s_load_dwordx8 s[24:31], s[8:9], 0xc80
  327c: v_sub_f32_e64 v154, -v153, v142
  3284: v_subrev_f32_e32 v161, v143, v9
  3288: v_subrev_f32_e32 v162, v147, v7
  328c: v_fmac_f32_e32 v133, v158, v158
  3290: v_mul_legacy_f32_e32 v143, v187, v131
  3294: v_subrev_f32_e32 v163, v144, v8
  3298: v_cndmask_b32_e64 v138, v138, -v138, vcc_lo
  32a0: v_fmac_f32_e32 v137, v135, v135
  32a4: v_add_f32_e32 v134, v175, v133
  32a8: v_fma_f32 v136, v188, -v130, -v143
  32b0: v_cvt_f32_f16_e32 v147, s23
  32b4: v_fma_f32 v138, v138, 0.5, 0.5
  32bc: v_rcp_f32_e32 v134, v134
  32c0: v_fmac_f32_e64 v136, -v189, v128 clamp
  32c8: v_sqrt_f32_e32 v137, v137
  32cc: v_mul_legacy_f32_e32 v139, v175, v134
  32d0: v_rsq_f32_e32 v133, v133
  32d4: v_rsq_f32_e32 v134, v139
  32d8: v_fma_f32 v134, v134, s40, 0xbc257eb5 clamp          ; 0xbc257eb5=-0.01010101f
  32e4: v_sqrt_f32_e32 v134, v134
  32e8: s_waitcnt lgkmcnt(0)
  32ec: image_sample_lz v145, [v138,v134], s[24:31], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  32f8: v_mul_legacy_f32_e32 v134, v187, v53
  32fc: s_lshr_b32 s24, s7, 16
  3300: v_cvt_f32_f16_e32 v146, s24
  3304: s_lshl_b32 s24, s82, 3
  3308: v_fmac_f32_e32 v134, v188, v50
  330c: s_buffer_load_dword s16, s[16:19], s24
  3314: v_sub_f32_e64 v146, -v153, v146
  331c: s_lshr_b32 s17, s33, 16
  3320: v_fmac_f32_e64 v134, v49, v189 clamp
  3328: v_cvt_f32_f16_e32 v150, s17
  332c: v_max_f32_e32 v142, 0, v146
  3330: v_mul_legacy_f32_e32 v146, v174, v129
  3334: v_add_f32_e32 v134, 0x3a83126f, v134                 ; 0x3a83126f=0.001f
  333c: v_subrev_f32_e32 v151, v150, v148
  3340: v_cvt_f32_f16_sdwa v148, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  3348: v_mul_legacy_f32_e64 v142, v142, v149 clamp
  3350: v_fma_f32 v138, v187, -v134, v53
  3358: v_fma_f32 v140, v188, -v134, v50
  3360: v_fma_f32 v134, v189, -v134, v49
  3368: v_mul_legacy_f32_e32 v135, v142, v142
  336c: v_fma_f32 v136, v136, v147, v148 clamp
  3374: v_mul_legacy_f32_e32 v141, v187, v138
  3378: s_waitcnt lgkmcnt(0)
  337c: v_cmp_le_f32_e64 vcc_lo, -v153, s16
  3384: v_mul_legacy_f32_e32 v135, v151, v135
  3388: v_fma_f32 v142, v142, -2.0, 0x40400000               ; 0x40400000=3f
  3394: v_fmac_f32_e32 v141, v188, v140
  3398: v_cndmask_b32_e64 v143, 0, 1.0, vcc_lo
  33a0: v_fma_f32 v147, -v136, v136, 0x40400000              ; 0x40400000=3f
  33ac: v_fma_f32 v135, v135, v142, v150
  33b4: v_fmac_f32_e32 v141, v189, v134
  33b8: v_mul_legacy_f32_e32 v143, v143, v152
  33bc: v_mul_legacy_f32_e32 v142, v136, v136
  33c0: v_fmac_f32_e64 v147, -v136, v136
  33c8: v_mul_legacy_f32_e64 v135, v135, v137 clamp
  33d0: v_rcp_f32_e32 v141, v141
  33d4: v_mul_legacy_f32_e32 v137, v142, v142
  33d8: v_mul_legacy_f32_e32 v141, v154, v141
  33dc: v_fma_f32 v138, v138, v141, v161
  33e4: v_fma_f32 v140, v140, v141, v162
  33ec: v_fma_f32 v141, v134, v141, v163
  33f4: v_fma_f32 v134, -v146, v146, 1.0 clamp
  33fc: v_fma_f32 v146, v199, v129, s42 clamp
  3404: v_mul_legacy_f32_e32 v144, v138, v138
  3408: v_mul_legacy_f32_e32 v134, v134, v134
  340c: v_fmac_f32_e32 v144, v140, v140
  3410: v_mul_legacy_f32_e32 v134, v134, v143
  3414: v_fma_f32 v143, v136, -v136, v136
  341c: v_fmac_f32_e32 v144, v141, v141
  3420: v_mul_legacy_f32_e32 v134, v134, v146
  3424: v_fmac_f32_e32 v143, v137, v147
  3428: v_rsq_f32_e32 v144, v144
  342c: v_fma_f32 v137, v135, -2.0, 0x40400000               ; 0x40400000=3f
  3438: v_mul_legacy_f32_e32 v135, v135, v135
  343c: v_mul_legacy_f32_e32 v134, v134, v136
  3440: v_mul_legacy_f32_e32 v136, v159, v133
  3444: v_fma_f32 v135, -v135, v137, 1.0
  344c: v_mul_legacy_f32_e32 v134, v134, v143
  3450: v_mul_legacy_f32_e32 v137, v160, v133
  3454: v_mul_legacy_f32_e64 v144, v186, v144 clamp
  345c: v_mul_legacy_f32_e32 v134, v134, v135
  3460: v_mul_legacy_f32_e32 v135, s6, v139
  3464: v_fma_f32 v138, v138, v144, v160
  346c: v_fma_f32 v142, v140, v144, v159
  3474: v_fma_f32 v144, v141, v144, v158
  347c: v_mov_b32_e32 v140, v130
  3480: v_mul_legacy_f32_e32 v149, v135, v134
  3484: v_mul_legacy_f32_e32 v143, v138, v138
  3488: v_mul_legacy_f32_e32 v135, v158, v133
  348c: v_mov_b32_e32 v141, v131
  3490: v_mov_b32_e32 v139, v128
  3494: v_fmac_f32_e32 v143, v142, v142
  3498: v_fmac_f32_e32 v143, v144, v144
  349c: s_waitcnt vmcnt(0)
  34a0: v_mul_legacy_f32_e32 v133, v149, v145
  34a4: v_cmpx_lt_f32_e32 0x38d1b717, v143                   ; 0x38d1b717=0.0001f
  34ac: s_nop 0
  34b0: v_rsq_f32_e32 v139, v143
  34b4: v_mul_legacy_f32_e32 v140, v139, v142
  34b8: v_mul_legacy_f32_e32 v141, v139, v138
  34bc: v_mul_legacy_f32_e32 v139, v139, v144
  34c0: s_mov_b32 exec_lo, s4
  34c4: v_mul_legacy_f32_e32 v138, v187, v157
  34c8: v_mul_legacy_f32_e32 v164, v187, v160
  34cc: v_fmac_f32_e32 v138, v188, v155
  34d0: v_fmac_f32_e32 v164, v188, v159
  34d4: v_fmac_f32_e64 v138, v156, v189 clamp
  34dc: v_fmac_f32_e32 v164, v189, v158
  34e0: v_add_f32_e32 v138, 0x3a83126f, v138                 ; 0x3a83126f=0.001f
  34e8: v_fmac_f32_e64 v157, -v138, v187
  34f0: v_fmac_f32_e64 v155, -v138, v188
  34f8: v_fmac_f32_e64 v156, -v138, v189
  3500: v_mul_legacy_f32_e32 v138, v187, v157
  3504: v_fmac_f32_e32 v138, v188, v155
  3508: v_fmac_f32_e32 v138, v189, v156
  350c: v_rcp_f32_e32 v138, v138
  3510: v_mul_legacy_f32_e32 v138, v164, v138
  3514: v_fma_f32 v153, v155, v138, v162
  351c: v_fma_f32 v155, v157, v138, v161
  3524: v_fma_f32 v152, v156, v138, v163
  352c: v_mul_legacy_f32_e32 v138, v155, v155
  3530: v_fmac_f32_e32 v138, v153, v153
  3534: v_fmac_f32_e32 v138, v152, v152
  3538: v_rsq_f32_e32 v138, v138
  353c: v_mul_legacy_f32_e64 v138, v186, v138 clamp
  3544: v_fma_f32 v143, v138, v155, v160
  354c: v_fma_f32 v142, v138, v153, v159
  3554: v_fma_f32 v144, v138, v152, v158
  355c: v_mul_legacy_f32_e32 v138, v143, v143
  3560: v_fmac_f32_e32 v138, v142, v142
  3564: v_fmac_f32_e32 v138, v144, v144
  3568: v_add_f32_e32 v138, 0x358637bd, v138                 ; 0x358637bd=1e-06f
  3570: v_rsq_f32_e32 v138, v138
  3574: v_mul_legacy_f32_e32 v147, v142, v138
  3578: v_mul_legacy_f32_e32 v142, v138, v138
  357c: v_mul_legacy_f32_e32 v145, v144, v138
  3580: v_mul_legacy_f32_e32 v148, v143, v138
  3584: v_mul_legacy_f32_e32 v134, v142, v134
  3588: v_mul_legacy_f32_e32 v142, v187, v82
  358c: v_fmac_f32_e32 v142, v188, v83
  3590: v_fmac_f32_e64 v142, v81, v189 clamp
  3598: v_add_f32_e32 v142, 0x3a83126f, v142                 ; 0x3a83126f=0.001f
  35a0: v_fma_f32 v144, v187, -v142, v82
  35a8: v_fma_f32 v143, v188, -v142, v83
  35b0: v_fma_f32 v142, v189, -v142, v81
  35b8: v_mul_legacy_f32_e32 v146, v187, v144
  35bc: v_fmac_f32_e32 v146, v188, v143
  35c0: v_fmac_f32_e32 v146, v189, v142
  35c4: v_rcp_f32_e32 v146, v146
  35c8: v_mul_legacy_f32_e32 v146, v164, v146
  35cc: v_fma_f32 v144, v144, v146, v161
  35d4: v_fma_f32 v143, v143, v146, v162
  35dc: v_fma_f32 v142, v142, v146, v163
  35e4: v_mul_legacy_f32_e32 v146, v144, v144
  35e8: v_fmac_f32_e32 v146, v143, v143
  35ec: v_fmac_f32_e32 v146, v142, v142
  35f0: v_rsq_f32_e32 v146, v146
  35f4: v_mul_legacy_f32_e64 v146, v186, v146 clamp
  35fc: v_fma_f32 v150, v146, v144, v160
  3604: v_fma_f32 v143, v146, v143, v159
  360c: v_fma_f32 v142, v146, v142, v158
  3614: v_mul_legacy_f32_e32 v144, v150, v150
  3618: v_fmac_f32_e32 v144, v143, v143
  361c: v_fmac_f32_e32 v144, v142, v142
  3620: v_add_f32_e32 v144, 0x358637bd, v144                 ; 0x358637bd=1e-06f
  3628: v_rsq_f32_e32 v151, v144
  362c: v_mul_legacy_f32_e32 v144, v143, v151
  3630: v_mul_legacy_f32_e32 v146, v150, v151
  3634: v_mul_legacy_f32_e32 v143, v142, v151
  3638: v_mov_b32_e32 v142, v128
  363c: v_mov_b32_e32 v151, v131
  3640: v_mov_b32_e32 v150, v130
  3644: s_and_saveexec_b32 s4, s0
  3648: s_cbranch_execz 49                                   ; -> L_3710
  364c: s_nop 0
  3650: v_mul_legacy_f32_e32 v142, v187, v79
  3654: v_fmac_f32_e32 v142, v188, v80
  3658: v_fmac_f32_e64 v142, v78, v189 clamp
  3660: v_add_f32_e32 v142, 0x3a83126f, v142                 ; 0x3a83126f=0.001f
  3668: v_fma_f32 v150, v187, -v142, v79
  3670: v_fma_f32 v151, v188, -v142, v80
  3678: v_fma_f32 v142, v189, -v142, v78
  3680: v_mul_legacy_f32_e32 v156, v187, v150
  3684: v_fmac_f32_e32 v156, v188, v151
  3688: v_fmac_f32_e32 v156, v189, v142
  368c: v_rcp_f32_e32 v156, v156
  3690: v_mul_legacy_f32_e32 v156, v164, v156
  3694: v_fmac_f32_e32 v161, v150, v156
  3698: v_fmac_f32_e32 v162, v151, v156
  369c: v_fmac_f32_e32 v163, v142, v156
  36a0: v_mul_legacy_f32_e32 v150, v161, v161
  36a4: v_cndmask_b32_e64 v153, v153, v162, s3
  36ac: v_cndmask_b32_e64 v155, v155, v161, s3
  36b4: v_cndmask_b32_e64 v152, v152, v163, s3
  36bc: v_fmac_f32_e32 v150, v162, v162
  36c0: v_fmac_f32_e32 v150, v163, v163
  36c4: v_rsq_f32_e32 v142, v150
  36c8: v_mul_legacy_f32_e64 v142, v186, v142 clamp
  36d0: v_fma_f32 v151, v142, v161, v160
  36d8: v_fma_f32 v150, v142, v162, v159
  36e0: v_fma_f32 v142, v142, v163, v158
  36e8: v_mul_legacy_f32_e32 v156, v151, v151
  36ec: v_fmac_f32_e32 v156, v150, v150
  36f0: v_fmac_f32_e32 v156, v142, v142
  36f4: v_add_f32_e32 v156, 0x358637bd, v156                 ; 0x358637bd=1e-06f
  36fc: v_rsq_f32_e32 v156, v156
  3700: v_mul_legacy_f32_e32 v150, v150, v156
  3704: v_mul_legacy_f32_e32 v151, v151, v156
  3708: v_mul_legacy_f32_e32 v142, v142, v156
  370c: s_nop 0
L_3710:
  3710: s_mov_b32 exec_lo, s4
  3714: v_mov_b32_e32 v163, 1.0
  3718: s_andn2_b32 vcc_lo, exec_lo, s75
  371c: v_mov_b32_e32 v162, v163
  3720: v_mov_b32_e32 v161, v163
  3724: s_cbranch_vccnz 40                                   ; -> L_37c8
  3728: v_mul_legacy_f32_e32 v156, v187, v131
  372c: v_mul_legacy_f32_e32 v157, v190, v131
  3730: v_mul_legacy_f32_e32 v131, v192, v131
  3734: s_lshr_b32 s4, s46, 16
  3738: v_cvt_f32_f16_e32 v163, s46
  373c: v_fmac_f32_e32 v156, v188, v130
  3740: v_cvt_f32_f16_e32 v164, s4
  3744: v_fmac_f32_e32 v157, v191, v130
  3748: v_fmac_f32_e32 v131, v197, v130
  374c: v_fmac_f32_e32 v156, v189, v128
  3750: s_lshl_b32 s4, s78, 5
  3754: v_fmac_f32_e32 v157, v193, v128
  3758: v_fmac_f32_e32 v131, v198, v128
  375c: s_load_dwordx8 s[16:23], s[14:15], s4
  3764: v_mul_legacy_f32_e32 v130, v164, v156
  3768: v_mul_legacy_f32_e32 v157, v163, v157
  376c: v_mul_legacy_f32_e32 v131, v163, v131
  3770: s_lshr_b32 s7, s52, 16
  3774: v_rcp_f32_e32 v130, v130
  3778: v_cvt_f32_f16_e32 v162, s52
  377c: v_cvt_f32_f16_e32 v161, s7
  3780: v_mul_legacy_f32_e32 v162, 0.5, v162
  3784: v_mul_legacy_f32_e32 v161, 0.5, v161
  3788: s_movk_i32 s24, 0x1b6
  378c: v_mul_legacy_f32_e32 v156, v157, v130
  3790: v_mul_legacy_f32_e32 v130, v131, v130
  3794: s_mov_b32 s25, 0xc00000
  379c: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  37a4: s_mov_b32 s27, 0
  37a8: v_fma_f32 v131, v162, v156, 0.5
  37b0: v_fma_f32 v130, -v161, v130, 0.5
  37b8: s_waitcnt lgkmcnt(0)
  37bc: image_sample_lz v[161:163], [v131,v130], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_37c8:
  37c8: v_mov_b32_e32 v170, 1.0
  37cc: s_andn2_b32 vcc_lo, exec_lo, s35
  37d0: v_mov_b32_e32 v169, v170
  37d4: v_mov_b32_e32 v168, v170
  37d8: v_mov_b32_e32 v173, v170
  37dc: v_mov_b32_e32 v172, v170
  37e0: v_mov_b32_e32 v171, v170
  37e4: s_cbranch_vccnz 0x60a                                ; -> L_5010
  37e8: v_mul_legacy_f32_e32 v130, v190, v160
  37ec: v_mul_legacy_f32_e32 v131, v192, v160
  37f0: s_lshl_b32 s4, s77, 5
  37f4: v_add_f32_e32 v156, 1.0, v154
  37f8: s_load_dwordx8 s[16:23], s[14:15], s4
  3800: v_fma_f32 v130, -v159, v191, -v130
  3808: v_fma_f32 v131, -v159, v197, -v131
  3810: v_mul_legacy_f32_e64 v154, v154, v183 clamp
  3818: v_rcp_f32_e32 v156, v156
  381c: s_movk_i32 s24, 0x92
  3820: v_fmac_f32_e64 v130, -v158, v193
  3828: v_fmac_f32_e64 v131, -v158, v198
  3830: v_mul_legacy_f32_e32 v154, v184, v154
  3834: s_mov_b32 s25, 0xc00000
  383c: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3844: v_mul_legacy_f32_e32 v130, v194, v130
  3848: v_mul_legacy_f32_e32 v131, v185, v131
  384c: s_mov_b32 s27, 0
  3850: v_fma_f32 v130, v130, v156, v196
  3858: v_fma_f32 v131, -v131, v156, v195
  3860: s_waitcnt lgkmcnt(0)
  3864: image_sample_l v[171:173], [v130,v131,v154], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3870: v_mul_legacy_f32_e32 v130, v190, v155
  3874: v_mul_legacy_f32_e32 v131, v192, v155
  3878: v_fmac_f32_e32 v130, v191, v153
  387c: v_fmac_f32_e32 v131, v197, v153
  3880: v_fmac_f32_e32 v130, v193, v152
  3884: v_fmac_f32_e32 v131, v198, v152
  3888: v_fma_f32 v130, v130, v194, v196
  3890: v_fma_f32 v131, -v131, v185, v195
  3898: image_sample_l v[168:170], [v130,v131,v132], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  38a4: s_branch 0x5da                                       ; -> L_5010
L_38a8:
  38a8: v_cmp_ne_u32_e32 vcc_lo, 0, v169
  38ac: s_cbranch_vccz 0x1ee                                 ; -> L_4068
  38b0: v_cmp_ne_u32_e32 vcc_lo, 2, v169
  38b4: s_cbranch_vccnz 0x31a                                ; -> L_4520
  38b8: s_buffer_load_dwordx4 s[16:19], s[36:39], s66
  38c0: v_mul_legacy_f32_e64 v134, s28, 0.5
  38c8: v_mul_legacy_f32_e32 v177, s28, v188
  38cc: v_mul_legacy_f32_e32 v176, s28, v187
  38d0: v_mul_legacy_f32_e32 v136, v187, v134
  38d4: v_mul_legacy_f32_e32 v129, v188, v134
  38d8: v_mul_legacy_f32_e32 v133, v177, v177
  38dc: v_mul_legacy_f32_e32 v135, v176, v176
  38e0: v_mul_legacy_f32_e32 v172, s28, v189
  38e4: v_mul_legacy_f32_e32 v134, v189, v134
  38e8: v_mul_legacy_f32_e32 v137, v172, v172
  38ec: v_add_f32_e32 v133, v135, v133
  38f0: s_mov_b32 s24, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  38f8: s_mov_b32 s27, 0
  38fc: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3904: s_mov_b32 s25, 0xc00000
  390c: v_add_f32_e32 v133, v137, v133
  3910: s_waitcnt lgkmcnt(0)
  3914: v_sub_f32_e32 v145, s17, v136
  3918: v_sub_f32_e32 v146, s16, v129
  391c: v_subrev_f32_e32 v129, v145, v9
  3920: v_sub_f32_e32 v147, s18, v134
  3924: v_subrev_f32_e32 v134, v146, v7
  3928: v_mul_legacy_f32_e32 v129, v176, v129
  392c: v_subrev_f32_e32 v135, v147, v8
  3930: v_rcp_f32_e32 v133, v133
  3934: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  393c: v_sub_f32_e32 v161, v145, v9
  3940: v_fmac_f32_e32 v129, v177, v134
  3944: v_sub_f32_e32 v162, v146, v7
  3948: v_mul_legacy_f32_e64 v173, s28, s28
  3950: v_mul_legacy_f32_e32 v166, v176, v161
  3954: v_fmac_f32_e32 v129, v172, v135
  3958: v_sub_f32_e32 v163, v147, v8
  395c: v_fmac_f32_e32 v166, v177, v162
  3960: v_mul_legacy_f32_e64 v129, v129, v133 clamp
  3968: v_fmac_f32_e32 v166, v172, v163
  396c: v_fma_f32 v158, v129, v176, v145
  3974: v_fma_f32 v159, v129, v177, v146
  397c: v_fma_f32 v154, v129, v172, v147
  3984: v_mul_legacy_f32_e32 v147, v65, v161
  3988: v_sub_f32_e32 v150, v158, v9
  398c: v_sub_f32_e32 v151, v159, v7
  3990: v_sub_f32_e32 v153, v154, v8
  3994: v_fmac_f32_e32 v147, v66, v162
  3998: v_mul_legacy_f32_e32 v129, v150, v150
  399c: v_fmac_f32_e32 v147, v62, v163
  39a0: v_fmac_f32_e32 v129, v151, v151
  39a4: v_fmac_f32_e32 v129, v153, v153
  39a8: v_rsq_f32_e32 v133, v129
  39ac: v_mul_legacy_f32_e32 v171, v174, v129
  39b0: v_rcp_f32_e32 v134, v129
  39b4: v_mul_legacy_f32_e32 v137, v150, v133
  39b8: v_mul_legacy_f32_e32 v136, v151, v133
  39bc: v_mul_legacy_f32_e32 v135, v153, v133
  39c0: v_fma_f32 v141, v151, v133, -v155
  39c8: v_fma_f32 v142, v150, v133, -v82
  39d0: v_mul_legacy_f32_e32 v138, v30, v137
  39d4: v_mul_legacy_f32_e32 v134, v175, v134
  39d8: v_fma_f32 v143, v153, v133, -v156
  39e0: v_fmac_f32_e32 v138, v29, v136
  39e4: v_rsq_f32_e32 v139, v134
  39e8: v_mul_legacy_f32_e32 v134, s6, v134
  39ec: v_fmac_f32_e32 v138, v19, v135
  39f0: v_sqrt_f32_e64 v140, |v138|
  39f8: v_fma_f32 v139, v139, s24, 0xbc257eb5 clamp          ; 0xbc257eb5=-0.01010101f
  3a04: v_cmp_gt_f32_e32 vcc_lo, 0, v138
  3a08: s_movk_i32 s24, 0x92
  3a0c: v_sqrt_f32_e32 v138, v139
  3a10: v_cndmask_b32_e64 v139, v140, -v140, vcc_lo
  3a18: v_mul_legacy_f32_e32 v140, v120, v120
  3a1c: v_fma_f32 v139, v139, 0.5, 0.5
  3a24: v_fma_f32 v142, v142, v140, v82
  3a2c: s_waitcnt lgkmcnt(0)
  3a30: image_sample_lz v168, [v139,v138], s[16:23], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3a3c: v_mul_legacy_f32_e32 v138, v119, v119
  3a40: v_fma_f32 v139, v150, v133, -v157
  3a48: v_mul_legacy_f32_e32 v144, v142, v161
  3a4c: v_fmac_f32_e32 v155, v141, v138
  3a50: v_fmac_f32_e32 v157, v139, v138
  3a54: v_fma_f32 v139, v151, v133, -v83
  3a5c: v_fma_f32 v133, v153, v133, -v81
  3a64: v_fmac_f32_e32 v156, v143, v138
  3a68: v_mul_legacy_f32_e32 v143, v176, v65
  3a6c: v_mul_legacy_f32_e32 v141, v176, v157
  3a70: v_fma_f32 v138, v139, v140, v83
  3a78: v_mul_legacy_f32_e32 v139, v176, v142
  3a7c: v_fma_f32 v133, v133, v140, v81
  3a84: v_mul_legacy_f32_e32 v140, v157, v161
  3a88: v_fmac_f32_e32 v141, v177, v155
  3a8c: v_fmac_f32_e32 v143, v177, v66
  3a90: v_fmac_f32_e32 v139, v177, v138
  3a94: v_fmac_f32_e32 v144, v138, v162
  3a98: v_fmac_f32_e32 v140, v155, v162
  3a9c: v_fmac_f32_e32 v141, v172, v156
  3aa0: v_fmac_f32_e32 v143, v172, v62
  3aa4: v_fmac_f32_e32 v139, v172, v133
  3aa8: v_fmac_f32_e32 v144, v133, v163
  3aac: v_fmac_f32_e32 v140, v156, v163
  3ab0: v_fma_f32 v145, -v141, v141, v173
  3ab8: v_fma_f32 v146, -v139, v139, v173
  3ac0: v_fma_f32 v139, v139, v144, -v166
  3ac8: v_fma_f32 v140, v141, v140, -v166
  3ad0: v_rcp_f32_e32 v145, v145
  3ad4: v_rcp_f32_e32 v141, v146
  3ad8: v_fma_f32 v146, -v143, v143, v173
  3ae0: v_mul_legacy_f32_e64 v140, v140, v145 clamp
  3ae8: v_rcp_f32_e32 v144, v146
  3aec: v_mul_legacy_f32_e64 v139, v139, v141 clamp
  3af4: v_fma_f32 v160, v176, v140, v161
  3afc: v_fma_f32 v141, v143, v147, -v166
  3b04: v_fma_f32 v164, v177, v140, v162
  3b0c: v_fma_f32 v165, v172, v140, v163
  3b14: v_fma_f32 v145, v176, v139, v161
  3b1c: v_mul_legacy_f32_e32 v143, v160, v157
  3b20: v_mul_legacy_f32_e64 v141, v141, v144 clamp
  3b28: v_fma_f32 v144, v177, v139, v162
  3b30: v_fma_f32 v147, v172, v139, v163
  3b38: v_mul_legacy_f32_e32 v140, v145, v142
  3b3c: v_fmac_f32_e32 v143, v164, v155
  3b40: v_fma_f32 v146, v176, v141, v161
  3b48: v_fma_f32 v148, v177, v141, v162
  3b50: v_fma_f32 v141, v172, v141, v163
  3b58: v_fmac_f32_e32 v140, v144, v138
  3b5c: v_fmac_f32_e32 v143, v165, v156
  3b60: v_mul_legacy_f32_e32 v139, v146, v65
  3b64: v_fmac_f32_e32 v140, v147, v133
  3b68: v_fma_f32 v149, v143, v157, -v160
  3b70: v_fmac_f32_e32 v139, v148, v66
  3b74: v_fma_f32 v157, v143, v155, -v164
  3b7c: v_fma_f32 v143, v143, v156, -v165
  3b84: v_fma_f32 v142, v140, v142, -v145
  3b8c: v_mul_legacy_f32_e32 v155, v149, v149
  3b90: v_fmac_f32_e32 v139, v141, v62
  3b94: v_fma_f32 v138, v140, v138, -v144
  3b9c: v_fma_f32 v133, v140, v133, -v147
  3ba4: v_mul_legacy_f32_e32 v156, v142, v142
  3ba8: v_fmac_f32_e32 v155, v157, v157
  3bac: v_fma_f32 v167, v139, v65, -v146
  3bb4: v_fma_f32 v140, v139, v66, -v148
  3bbc: v_fma_f32 v139, v139, v62, -v141
  3bc4: v_fmac_f32_e32 v156, v138, v138
  3bc8: v_fmac_f32_e32 v155, v143, v143
  3bcc: v_mul_legacy_f32_e32 v169, v167, v167
  3bd0: v_fmac_f32_e32 v156, v133, v133
  3bd4: v_add_f32_e32 v155, 0x38d1b717, v155                 ; 0x38d1b717=0.0001f
  3bdc: v_fmac_f32_e32 v169, v140, v140
  3be0: v_add_f32_e32 v156, 0x38d1b717, v156                 ; 0x38d1b717=0.0001f
  3be8: v_rsq_f32_e32 v155, v155
  3bec: v_fmac_f32_e32 v169, v139, v139
  3bf0: v_rsq_f32_e32 v156, v156
  3bf4: v_rsq_f32_e32 v169, v169
  3bf8: v_mul_legacy_f32_e64 v170, v155, v186 clamp
  3c00: v_fma_f32 v155, v170, v149, v160
  3c08: v_mul_legacy_f32_e64 v149, v156, v186 clamp
  3c10: v_fma_f32 v156, v170, v157, v164
  3c18: v_fma_f32 v157, v170, v143, v165
  3c20: v_mul_legacy_f32_e64 v169, v169, v186 clamp
  3c28: v_fmac_f32_e32 v145, v149, v142
  3c2c: v_mul_legacy_f32_e32 v142, v155, v155
  3c30: v_fmac_f32_e32 v144, v149, v138
  3c34: v_fmac_f32_e32 v146, v169, v167
  3c38: v_fmac_f32_e32 v148, v169, v140
  3c3c: v_mul_legacy_f32_e32 v143, v145, v145
  3c40: v_fmac_f32_e32 v142, v156, v156
  3c44: v_fma_f32 v138, -v171, v171, 1.0 clamp
  3c4c: v_mul_legacy_f32_e32 v140, v146, v146
  3c50: v_fmac_f32_e32 v147, v149, v133
  3c54: v_fmac_f32_e32 v143, v144, v144
  3c58: v_fmac_f32_e32 v142, v157, v157
  3c5c: v_mul_legacy_f32_e32 v133, v138, v138
  3c60: v_fmac_f32_e32 v141, v169, v139
  3c64: v_fmac_f32_e32 v140, v148, v148
  3c68: v_fmac_f32_e32 v143, v147, v147
  3c6c: v_add_f32_e32 v138, 0x38d1b717, v142                 ; 0x38d1b717=0.0001f
  3c74: v_mul_legacy_f32_e32 v133, v133, v152
  3c78: v_fma_f32 v139, v129, v199, s42 clamp
  3c80: v_fmac_f32_e32 v140, v141, v141
  3c84: v_add_f32_e32 v142, 0x38d1b717, v143                 ; 0x38d1b717=0.0001f
  3c8c: v_rsq_f32_e32 v138, v138
  3c90: v_mov_b32_e32 v152, v125
  3c94: v_mul_legacy_f32_e32 v133, v133, v139
  3c98: v_rsq_f32_e32 v167, v142
  3c9c: v_mov_b32_e32 v142, v128
  3ca0: v_mul_legacy_f32_e32 v149, v134, v133
  3ca4: v_rsq_f32_e32 v140, v140
  3ca8: v_mul_legacy_f32_e32 v134, v138, v138
  3cac: v_mul_legacy_f32_e32 v143, v147, v167
  3cb0: v_mul_legacy_f32_e32 v134, v134, v133
  3cb4: v_mul_legacy_f32_e32 v144, v144, v167
  3cb8: v_mul_legacy_f32_e32 v147, v156, v138
  3cbc: v_mul_legacy_f32_e32 v139, v141, v140
  3cc0: v_mul_legacy_f32_e32 v141, v146, v140
  3cc4: v_mul_legacy_f32_e32 v146, v145, v167
  3cc8: v_mul_legacy_f32_e32 v140, v148, v140
  3ccc: v_mul_legacy_f32_e32 v145, v157, v138
  3cd0: v_mul_legacy_f32_e32 v148, v155, v138
  3cd4: v_mov_b32_e32 v167, v138
  3cd8: s_waitcnt vmcnt(0)
  3cdc: v_mul_legacy_f32_e32 v133, v149, v168
  3ce0: s_and_saveexec_b32 s6, s0
  3ce4: s_cbranch_execz 74                                   ; -> L_3e10
  3ce8: v_mul_legacy_f32_e32 v130, v118, v118
  3cec: v_sub_f32_e32 v131, v137, v79
  3cf0: v_sub_f32_e32 v142, v136, v80
  3cf4: v_sub_f32_e32 v152, v135, v78
  3cf8: v_fma_f32 v131, v131, v130, v79
  3d00: v_fma_f32 v142, v142, v130, v80
  3d08: v_fma_f32 v130, v152, v130, v78
  3d10: v_mul_legacy_f32_e32 v167, v176, v131
  3d14: v_mul_legacy_f32_e32 v152, v131, v161
  3d18: v_fmac_f32_e32 v167, v177, v142
  3d1c: v_fmac_f32_e32 v152, v142, v162
  3d20: v_fmac_f32_e32 v167, v172, v130
  3d24: v_fmac_f32_e32 v152, v130, v163
  3d28: v_fma_f32 v168, -v167, v167, v173
  3d30: v_fma_f32 v152, v167, v152, -v166
  3d38: v_rcp_f32_e32 v168, v168
  3d3c: v_mul_legacy_f32_e64 v152, v152, v168 clamp
  3d44: v_fmac_f32_e32 v161, v176, v152
  3d48: v_fmac_f32_e32 v162, v177, v152
  3d4c: v_fmac_f32_e32 v163, v172, v152
  3d50: v_mul_legacy_f32_e32 v166, v161, v131
  3d54: v_cndmask_b32_e64 v164, v164, v162, s3
  3d5c: v_cndmask_b32_e64 v160, v160, v161, s3
  3d64: v_cndmask_b32_e64 v165, v165, v163, s3
  3d6c: v_fmac_f32_e32 v166, v162, v142
  3d70: v_fmac_f32_e32 v166, v163, v130
  3d74: v_fma_f32 v131, v166, v131, -v161
  3d7c: v_fma_f32 v142, v166, v142, -v162
  3d84: v_fma_f32 v130, v166, v130, -v163
  3d8c: v_mul_legacy_f32_e32 v152, v131, v131
  3d90: v_fmac_f32_e32 v152, v142, v142
  3d94: v_fmac_f32_e32 v152, v130, v130
  3d98: v_add_f32_e32 v152, 0x38d1b717, v152                 ; 0x38d1b717=0.0001f
  3da0: v_rsq_f32_e32 v152, v152
  3da4: v_mul_legacy_f32_e64 v152, v152, v186 clamp
  3dac: v_fma_f32 v131, v152, v131, v161
  3db4: v_fma_f32 v142, v152, v142, v162
  3dbc: v_fma_f32 v152, v152, v130, v163
  3dc4: v_mul_legacy_f32_e32 v166, v131, v131
  3dc8: v_cndmask_b32_e64 v156, v156, v142, s3
  3dd0: v_cndmask_b32_e64 v155, v155, v131, s3
  3dd8: v_cndmask_b32_e64 v157, v157, v152, s3
  3de0: v_fmac_f32_e32 v166, v142, v142
  3de4: v_fmac_f32_e32 v166, v152, v152
  3de8: v_add_f32_e32 v130, 0x38d1b717, v166                 ; 0x38d1b717=0.0001f
  3df0: v_rsq_f32_e32 v166, v130
  3df4: v_mul_legacy_f32_e32 v130, v142, v166
  3df8: v_mul_legacy_f32_e32 v142, v152, v166
  3dfc: v_mul_legacy_f32_e32 v131, v131, v166
  3e00: v_cndmask_b32_e64 v167, v138, v166, s3
  3e08: v_cndmask_b32_e64 v152, v125, s86, s3
L_3e10:
  3e10: s_mov_b32 exec_lo, s6
  3e14: s_buffer_load_dwordx4 s[16:19], s[36:39], s66
  3e1c: v_cvt_f32_ubyte3_e32 v166, s40
  3e20: v_mul_legacy_f32_e32 v166, 0x3b808081, v166          ; 0x3b808081=0.003921569f
  3e28: v_mov_b32_e32 v163, 1.0
  3e2c: s_andn2_b32 vcc_lo, exec_lo, s75
  3e30: v_mov_b32_e32 v162, v163
  3e34: v_mov_b32_e32 v161, v163
  3e38: s_waitcnt lgkmcnt(0)
  3e3c: v_sub_f32_e32 v158, s17, v158
  3e40: v_sub_f32_e32 v159, s16, v159
  3e44: v_sub_f32_e32 v154, s18, v154
  3e48: v_fmac_f32_e32 v150, v166, v158
  3e4c: v_fmac_f32_e32 v151, v166, v159
  3e50: v_fmac_f32_e32 v153, v166, v154
  3e54: v_mul_legacy_f32_e32 v158, v190, v150
  3e58: v_mul_legacy_f32_e32 v154, v192, v150
  3e5c: v_mul_legacy_f32_e32 v159, v187, v150
  3e60: v_mov_b32_e32 v150, v130
  3e64: v_fmac_f32_e32 v158, v191, v151
  3e68: v_fmac_f32_e32 v154, v197, v151
  3e6c: v_fmac_f32_e32 v159, v188, v151
  3e70: v_mov_b32_e32 v151, v131
  3e74: v_fmac_f32_e32 v158, v193, v153
  3e78: v_fma_f32 v154, -v198, v153, -v154
  3e80: v_fmac_f32_e32 v159, v189, v153
  3e84: s_cbranch_vccnz 28                                   ; -> L_3ef8
  3e88: s_lshl_b32 s4, s78, 5
  3e8c: v_cubema_f32 v130, v158, v154, v159
  3e94: s_load_dwordx8 s[16:23], s[14:15], s4
  3e9c: v_cubesc_f32 v131, v158, v154, v159
  3ea4: v_mov_b32_e32 v153, 0x3fc00000                       ; 0x3fc00000=1.5f
  3eac: v_cubetc_f32 v161, v158, v154, v159
  3eb4: v_rcp_f32_e64 v130, |v130|
  3ebc: v_cubeid_f32 v162, v158, v154, v159
  3ec4: s_movk_i32 s24, 0x92
  3ec8: s_mov_b32 s25, 0xc00000
  3ed0: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3ed8: s_mov_b32 s27, 0
  3edc: v_mad_f32 v131, v131, v130, v153
  3ee4: v_mac_f32_e32 v153, v161, v130
  3ee8: s_waitcnt lgkmcnt(0)
  3eec: image_sample_lz v[161:163], [v131,v153,v162], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_3ef8:
  3ef8: v_mov_b32_e32 v170, 1.0
  3efc: s_andn2_b32 vcc_lo, exec_lo, s35
  3f00: v_mov_b32_e32 v169, v170
  3f04: v_mov_b32_e32 v168, v170
  3f08: v_mov_b32_e32 v173, v170
  3f0c: v_mov_b32_e32 v172, v170
  3f10: v_mov_b32_e32 v171, v170
  3f14: s_cbranch_vccnz 0x43e                                ; -> L_5010
  3f18: s_lshl_b32 s4, s77, 5
  3f1c: v_cubesc_f32 v130, v158, v154, v159
  3f24: v_cubetc_f32 v131, v158, v154, v159
  3f2c: v_cubeid_f32 v153, v158, v154, v159
  3f34: v_cubema_f32 v154, v158, v154, v159
  3f3c: s_load_dwordx8 s[16:23], s[14:15], s4
  3f44: v_mov_b32_e32 v166, 0x3fc00000                       ; 0x3fc00000=1.5f
  3f4c: s_mov_b32 s24, 0
  3f50: s_mov_b32 s25, 0xc00000
  3f58: v_rcp_f32_e64 v154, |v154|
  3f60: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3f68: s_mov_b32 s27, 0
  3f6c: v_mul_legacy_f32_e32 v158, 0x42200000, v186          ; 0x42200000=40f
  3f74: s_buffer_load_dwordx4 s[28:31], s[36:39], s66
  3f7c: v_mad_f32 v130, v130, v154, v166
  3f84: v_mad_f32 v131, v131, v154, v166
  3f8c: v_mul_legacy_f32_e32 v154, v160, v160
  3f90: s_waitcnt lgkmcnt(0)
  3f94: image_sample_l v[171:173], [v130,v131,v153,v158], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  3fa0: v_sub_f32_e32 v131, v160, v155
  3fa4: v_sub_f32_e32 v153, v164, v156
  3fa8: v_sub_f32_e32 v130, v165, v157
  3fac: v_fmac_f32_e32 v154, v164, v164
  3fb0: v_fmac_f32_e32 v155, v152, v131
  3fb4: v_fmac_f32_e32 v156, v152, v153
  3fb8: v_fmac_f32_e32 v157, v152, v130
  3fbc: v_fmac_f32_e32 v154, v165, v165
  3fc0: v_mul_legacy_f32_e32 v131, v155, v167
  3fc4: v_mul_legacy_f32_e32 v152, v156, v167
  3fc8: v_mul_legacy_f32_e32 v130, v157, v167
  3fcc: v_sub_f32_e32 v154, v175, v154
  3fd0: v_subrev_f32_e32 v155, s28, v7
  3fd4: v_mul_legacy_f32_e32 v153, v131, v160
  3fd8: v_fmac_f32_e32 v153, v152, v164
  3fdc: v_fmac_f32_e32 v153, v130, v165
  3fe0: v_fmac_f32_e32 v154, v153, v153
  3fe4: v_sqrt_f32_e32 v154, v154
  3fe8: v_sub_f32_e32 v153, v153, v154
  3fec: v_subrev_f32_e32 v154, s29, v9
  3ff0: v_fmac_f32_e32 v155, v153, v152
  3ff4: v_fmac_f32_e32 v154, v153, v131
  3ff8: v_subrev_f32_e32 v131, s30, v8
  3ffc: v_mul_legacy_f32_e32 v152, v192, v154
  4000: v_fmac_f32_e32 v131, v153, v130
  4004: v_mul_legacy_f32_e32 v130, v190, v154
  4008: v_mul_legacy_f32_e32 v153, v187, v154
  400c: v_fmac_f32_e32 v152, v197, v155
  4010: v_fmac_f32_e32 v130, v191, v155
  4014: v_fmac_f32_e32 v153, v188, v155
  4018: v_fmac_f32_e32 v152, v198, v131
  401c: v_fmac_f32_e32 v130, v193, v131
  4020: v_fmac_f32_e32 v153, v189, v131
  4024: v_cubema_f32 v155, -v130, v152, -v153
  402c: v_cubetc_f32 v131, -v130, v152, -v153
  4034: v_cubesc_f32 v154, -v130, v152, -v153
  403c: v_cubeid_f32 v130, -v130, v152, -v153
  4044: v_rcp_f32_e64 v155, |v155|
  404c: v_mad_f32 v152, v154, v155, v166
  4054: v_mac_f32_e32 v166, v131, v155
  4058: image_sample_l v[168:170], [v152,v166,v130,v132], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  4064: s_branch 0x3ea                                       ; -> L_5010
L_4068:
  4068: v_rcp_f32_e32 v133, v129
  406c: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  4074: s_mov_b32 s4, 0x3c257eb5                             ; 0x3c257eb5=0.01010101f
  407c: v_cmp_gt_f32_e32 vcc_lo, 0, v154
  4080: s_mov_b32 s27, 0
  4084: v_sqrt_f32_e64 v138, |v154|
  408c: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  4094: s_mov_b32 s25, 0xc00000
  409c: s_movk_i32 s24, 0x92
  40a0: v_mul_legacy_f32_e32 v139, v137, v65
  40a4: v_mul_legacy_f32_e32 v133, v175, v133
  40a8: v_mul_legacy_f32_e32 v149, v174, v129
  40ac: v_mov_b32_e32 v150, v130
  40b0: v_mov_b32_e32 v151, v131
  40b4: v_fmac_f32_e32 v139, v136, v66
  40b8: v_rsq_f32_e32 v134, v133
  40bc: v_cndmask_b32_e64 v138, v138, -v138, vcc_lo
  40c4: v_fma_f32 v149, -v149, v149, 1.0 clamp
  40cc: v_mul_legacy_f32_e32 v133, s6, v133
  40d0: v_fmac_f32_e32 v139, v135, v62
  40d4: v_mov_b32_e32 v154, v125
  40d8: v_fma_f32 v138, v138, 0.5, 0.5
  40e0: v_mul_legacy_f32_e32 v149, v149, v149
  40e4: v_fma_f32 v141, v139, v65, -v137
  40ec: v_fma_f32 v134, v134, s4, 0xbc257eb5 clamp           ; 0xbc257eb5=-0.01010101f
  40f8: v_fma_f32 v146, v139, v66, -v136
  4100: v_fma_f32 v139, v139, v62, -v135
  4108: v_mul_legacy_f32_e32 v148, v141, v141
  410c: v_sqrt_f32_e32 v134, v134
  4110: v_fmac_f32_e32 v148, v146, v146
  4114: v_fmac_f32_e32 v148, v139, v139
  4118: s_waitcnt lgkmcnt(0)
  411c: image_sample_lz v158, [v138,v134], s[16:23], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4128: v_mul_legacy_f32_e32 v134, v137, v157
  412c: v_mul_legacy_f32_e32 v138, v137, v82
  4130: v_rsq_f32_e32 v148, v148
  4134: v_fmac_f32_e32 v134, v136, v155
  4138: v_fmac_f32_e32 v138, v136, v83
  413c: v_fmac_f32_e32 v134, v135, v156
  4140: v_fmac_f32_e32 v138, v135, v81
  4144: v_mul_legacy_f32_e64 v148, v148, v186 clamp
  414c: v_fma_f32 v140, v134, v157, -v137
  4154: v_fma_f32 v143, v134, v155, -v136
  415c: v_fma_f32 v142, v138, v82, -v137
  4164: v_fma_f32 v145, v138, v83, -v136
  416c: v_fma_f32 v134, v134, v156, -v135
  4174: v_mul_legacy_f32_e32 v144, v140, v140
  4178: v_fma_f32 v138, v138, v81, -v135
  4180: v_mul_legacy_f32_e32 v147, v142, v142
  4184: v_fma_f32 v141, v148, v141, v137
  418c: v_fma_f32 v155, v148, v146, v136
  4194: v_fmac_f32_e32 v144, v143, v143
  4198: v_fma_f32 v139, v148, v139, v135
  41a0: v_fmac_f32_e32 v147, v145, v145
  41a4: v_mul_legacy_f32_e32 v146, v141, v141
  41a8: v_mul_legacy_f32_e32 v148, v149, v152
  41ac: v_fmac_f32_e32 v144, v134, v134
  41b0: v_fmac_f32_e32 v147, v138, v138
  41b4: v_fmac_f32_e32 v146, v155, v155
  41b8: v_rsq_f32_e32 v144, v144
  41bc: v_fmac_f32_e32 v146, v139, v139
  41c0: v_rsq_f32_e32 v147, v147
  41c4: v_mul_legacy_f32_e64 v144, v144, v186 clamp
  41cc: v_rsq_f32_e32 v157, v146
  41d0: v_mul_legacy_f32_e64 v147, v147, v186 clamp
  41d8: v_fma_f32 v140, v144, v140, v137
  41e0: v_fma_f32 v134, v144, v134, v135
  41e8: v_fma_f32 v153, v147, v142, v137
  41f0: v_fma_f32 v142, v144, v143, v136
  41f8: v_mul_legacy_f32_e32 v143, v140, v140
  41fc: v_fma_f32 v144, v147, v145, v136
  4204: v_fma_f32 v156, v147, v138, v135
  420c: v_mul_legacy_f32_e32 v145, v153, v153
  4210: v_fma_f32 v147, v199, v129, s42 clamp
  4218: v_fmac_f32_e32 v143, v142, v142
  421c: v_mul_legacy_f32_e32 v139, v139, v157
  4220: v_mul_legacy_f32_e32 v141, v141, v157
  4224: v_fmac_f32_e32 v145, v144, v144
  4228: v_mul_legacy_f32_e32 v152, v148, v147
  422c: v_fmac_f32_e32 v143, v134, v134
  4230: v_fmac_f32_e32 v145, v156, v156
  4234: v_mul_legacy_f32_e32 v149, v133, v152
  4238: v_rsq_f32_e32 v138, v143
  423c: v_rsq_f32_e32 v159, v145
  4240: v_mul_legacy_f32_e32 v148, v140, v138
  4244: v_mul_legacy_f32_e32 v147, v142, v138
  4248: v_mul_legacy_f32_e32 v145, v134, v138
  424c: v_mul_legacy_f32_e32 v133, v138, v138
  4250: v_mul_legacy_f32_e32 v140, v155, v157
  4254: v_mul_legacy_f32_e32 v146, v153, v159
  4258: v_mov_b32_e32 v142, v128
  425c: v_mul_legacy_f32_e32 v143, v156, v159
  4260: v_mul_legacy_f32_e32 v134, v133, v152
  4264: v_mul_legacy_f32_e32 v144, v144, v159
  4268: v_mov_b32_e32 v152, v147
  426c: v_mov_b32_e32 v155, v148
  4270: v_mov_b32_e32 v153, v145
  4274: s_waitcnt vmcnt(0)
  4278: v_mul_legacy_f32_e32 v133, v149, v158
  427c: s_and_saveexec_b32 s4, s0
  4280: s_cbranch_execz 37                                   ; -> L_4318
  4284: s_nop 0
  4288: v_mul_legacy_f32_e32 v142, v137, v79
  428c: v_cndmask_b32_e64 v154, v125, s86, s3
  4294: v_fmac_f32_e32 v142, v136, v80
  4298: v_fmac_f32_e32 v142, v135, v78
  429c: v_fma_f32 v150, v142, v79, -v137
  42a4: v_fma_f32 v151, v142, v80, -v136
  42ac: v_fma_f32 v142, v142, v78, -v135
  42b4: v_mul_legacy_f32_e32 v152, v150, v150
  42b8: v_fmac_f32_e32 v152, v151, v151
  42bc: v_fmac_f32_e32 v152, v142, v142
  42c0: v_rsq_f32_e32 v152, v152
  42c4: v_mul_legacy_f32_e64 v152, v152, v186 clamp
  42cc: v_fma_f32 v153, v152, v150, v137
  42d4: v_fma_f32 v150, v152, v151, v136
  42dc: v_fma_f32 v142, v152, v142, v135
  42e4: v_mul_legacy_f32_e32 v151, v153, v153
  42e8: v_fmac_f32_e32 v151, v150, v150
  42ec: v_fmac_f32_e32 v151, v142, v142
  42f0: v_rsq_f32_e32 v152, v151
  42f4: v_mul_legacy_f32_e32 v151, v153, v152
  42f8: v_mul_legacy_f32_e32 v142, v142, v152
  42fc: v_mul_legacy_f32_e32 v150, v150, v152
  4300: v_cndmask_b32_e64 v155, v148, v151, s3
  4308: v_cndmask_b32_e64 v153, v145, v142, s3
  4310: v_cndmask_b32_e64 v152, v147, v150, s3
L_4318:
  4318: s_mov_b32 exec_lo, s4
  431c: v_mul_legacy_f32_e32 v156, v190, v131
  4320: v_mul_legacy_f32_e32 v157, v192, v131
  4324: v_mul_legacy_f32_e32 v158, v187, v131
  4328: v_mov_b32_e32 v163, 1.0
  432c: s_andn2_b32 vcc_lo, exec_lo, s75
  4330: v_fmac_f32_e32 v156, v191, v130
  4334: v_fmac_f32_e32 v157, v197, v130
  4338: v_fmac_f32_e32 v158, v188, v130
  433c: v_mov_b32_e32 v162, v163
  4340: v_mov_b32_e32 v161, v163
  4344: v_fmac_f32_e32 v156, v193, v128
  4348: v_fma_f32 v157, -v198, v128, -v157
  4350: v_fmac_f32_e32 v158, v189, v128
  4354: s_cbranch_vccnz 28                                   ; -> L_43c8
  4358: s_lshl_b32 s4, s78, 5
  435c: v_cubema_f32 v159, v156, v157, v158
  4364: s_load_dwordx8 s[16:23], s[14:15], s4
  436c: v_cubesc_f32 v160, v156, v157, v158
  4374: v_mov_b32_e32 v161, 0x3fc00000                       ; 0x3fc00000=1.5f
  437c: v_cubetc_f32 v162, v156, v157, v158
  4384: v_rcp_f32_e64 v159, |v159|
  438c: v_cubeid_f32 v163, v156, v157, v158
  4394: s_movk_i32 s24, 0x92
  4398: s_mov_b32 s25, 0xc00000
  43a0: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  43a8: s_mov_b32 s27, 0
  43ac: v_mad_f32 v160, v160, v159, v161
  43b4: v_mac_f32_e32 v161, v162, v159
  43b8: s_waitcnt lgkmcnt(0)
  43bc: image_sample_lz v[161:163], [v160,v161,v163], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_43c8:
  43c8: v_mov_b32_e32 v170, 1.0
  43cc: s_andn2_b32 vcc_lo, exec_lo, s35
  43d0: v_mov_b32_e32 v169, v170
  43d4: v_mov_b32_e32 v168, v170
  43d8: v_mov_b32_e32 v173, v170
  43dc: v_mov_b32_e32 v172, v170
  43e0: v_mov_b32_e32 v171, v170
  43e4: s_cbranch_vccnz 0x306                                ; -> L_5000
  43e8: s_lshl_b32 s4, s77, 5
  43ec: v_cubema_f32 v166, v156, v157, v158
  43f4: s_load_dwordx8 s[16:23], s[14:15], s4
  43fc: v_cubetc_f32 v159, v156, v157, v158
  4404: v_cubeid_f32 v160, v156, v157, v158
  440c: v_cubesc_f32 v156, v156, v157, v158
  4414: v_rcp_f32_e64 v157, |v166|
  441c: v_mov_b32_e32 v164, 0x3fc00000                       ; 0x3fc00000=1.5f
  4424: v_mul_legacy_f32_e32 v167, 0x42200000, v186          ; 0x42200000=40f
  442c: s_mov_b32 s24, 0
  4430: s_mov_b32 s25, 0xc00000
  4438: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  4440: s_mov_b32 s27, 0
  4444: v_mov_b32_e32 v158, v167
  4448: v_sub_f32_e32 v158, v128, v153
  444c: v_sub_f32_e32 v165, v175, v129
  4450: v_mad_f32 v156, v156, v157, v164
  4458: v_mad_f32 v157, v159, v157, v164
  4460: v_fmac_f32_e32 v153, v154, v158
  4464: s_waitcnt lgkmcnt(0)
  4468: image_sample_l v[171:173], [v156,v157,v160,v167], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  4474: v_sub_f32_e32 v156, v131, v155
  4478: v_sub_f32_e32 v157, v130, v152
  447c: v_fmac_f32_e32 v155, v154, v156
  4480: v_fmac_f32_e32 v152, v154, v157
  4484: v_mul_legacy_f32_e32 v154, v155, v137
  4488: v_fmac_f32_e32 v154, v152, v136
  448c: v_fmac_f32_e32 v154, v153, v135
  4490: v_fmac_f32_e32 v165, v154, v154
  4494: v_sqrt_f32_e32 v156, v165
  4498: v_sub_f32_e32 v154, v154, v156
  449c: v_fma_f32 v137, v154, v155, -v137
  44a4: v_fma_f32 v136, v154, v152, -v136
  44ac: v_fma_f32 v135, v154, v153, -v135
  44b4: v_mul_legacy_f32_e32 v152, v192, v137
  44b8: v_mul_legacy_f32_e32 v153, v190, v137
  44bc: v_mul_legacy_f32_e32 v137, v187, v137
  44c0: v_fmac_f32_e32 v152, v197, v136
  44c4: v_fmac_f32_e32 v153, v191, v136
  44c8: v_fmac_f32_e32 v137, v188, v136
  44cc: v_fmac_f32_e32 v152, v198, v135
  44d0: v_fmac_f32_e32 v153, v193, v135
  44d4: v_fmac_f32_e32 v137, v189, v135
  44d8: v_cubema_f32 v135, -v153, v152, -v137
  44e0: v_cubetc_f32 v136, -v153, v152, -v137
  44e8: v_cubesc_f32 v154, -v153, v152, -v137
  44f0: v_cubeid_f32 v137, -v153, v152, -v137
  44f8: v_rcp_f32_e64 v135, |v135|
  4500: v_mad_f32 v154, v154, v135, v164
  4508: v_mac_f32_e32 v164, v136, v135
  450c: image_sample_l v[168:170], [v154,v164,v137,v132], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  4518: s_branch 0x2b9                                       ; -> L_5000
  451c: s_nop 0
L_4520:
  4520: v_mov_b32_e32 v170, 1.0
  4524: v_mov_b32_e32 v134, 0
  4528: v_mov_b32_e32 v142, v128
  452c: v_mov_b32_e32 v151, v131
  4530: v_mov_b32_e32 v150, v130
  4534: v_mov_b32_e32 v139, v128
  4538: v_mov_b32_e32 v133, v134
  453c: v_mov_b32_e32 v141, v131
  4540: v_mov_b32_e32 v140, v130
  4544: v_mov_b32_e32 v143, v128
  4548: v_mov_b32_e32 v146, v131
  454c: v_mov_b32_e32 v144, v130
  4550: v_mov_b32_e32 v145, v128
  4554: v_mov_b32_e32 v148, v131
  4558: v_mov_b32_e32 v147, v130
  455c: v_mov_b32_e32 v169, v170
  4560: v_mov_b32_e32 v168, v170
  4564: v_mov_b32_e32 v173, v170
  4568: v_mov_b32_e32 v172, v170
  456c: v_mov_b32_e32 v171, v170
  4570: v_mov_b32_e32 v163, v170
  4574: v_mov_b32_e32 v162, v170
  4578: v_mov_b32_e32 v161, v170
  457c: v_mov_b32_e32 v138, v170
  4580: v_mov_b32_e32 v149, v134
  4584: s_mov_b32 s7, exec_lo
  4588: v_cmpx_gt_f32_e32 0x80000000, v153                   ; 0x80000000=-0f
  4590: s_cbranch_execz 0x299                                ; -> L_4ff8
  4594: s_nop 0
  4598: v_mul_legacy_f32_e32 v138, v187, v82
  459c: s_buffer_load_dwordx8 s[16:23], s[36:39], s66
  45a4: s_waitcnt lgkmcnt(0)
  45a8: s_mov_b32 s19, 0x3f8ccccd                            ; 0x3f8ccccd=1.1f
  45b0: v_sub_f32_e64 v146, 0, s28
  45b8: v_mov_b32_e32 v133, s28
  45bc: v_fmac_f32_e32 v138, v188, v83
  45c0: v_cvt_f32_f16_e32 v165, s46
  45c4: v_mul_legacy_f32_e32 v169, v186, v198
  45c8: v_fmac_f32_e64 v138, v81, v189 clamp
  45d0: v_subrev_f32_e32 v168, v169, v135
  45d4: v_mul_legacy_f32_e32 v171, s28, v193
  45d8: v_subrev_f32_e32 v170, v171, v169
  45dc: v_add_f32_e32 v138, 0x3a83126f, v138                 ; 0x3a83126f=0.001f
  45e4: v_max_f32_e64 v154, v154, v154 clamp
  45ec: v_mov_b32_e32 v142, v128
  45f0: v_mov_b32_e32 v151, v131
  45f4: v_fma_f32 v139, v187, -v138, v82
  45fc: v_fma_f32 v140, v188, -v138, v83
  4604: v_fma_f32 v138, v189, -v138, v81
  460c: v_subrev_f32_e32 v159, s17, v9
  4610: v_subrev_f32_e32 v158, s16, v7
  4614: v_mul_legacy_f32_e32 v141, v187, v139
  4618: v_subrev_f32_e32 v134, s18, v8
  461c: v_readfirstlane_b32 s16, v146
  4620: s_lshr_b32 s18, s46, 16
  4624: v_cvt_f32_f16_e32 v167, s23
  4628: v_fmac_f32_e32 v141, v188, v140
  462c: v_cvt_f32_f16_sdwa v166, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  4634: s_mov_b32 s17, 0x3c9f7a3d                            ; 0x3c9f7a3d=0.01946747f
  463c: v_fmac_f32_e32 v141, v189, v138
  4640: v_mov_b32_e32 v150, v130
  4644: v_rcp_f32_e32 v141, v141
  4648: v_mul_legacy_f32_e32 v141, v153, v141
  464c: v_fma_f32 v139, v139, v141, v159
  4654: v_fma_f32 v140, v140, v141, v158
  465c: v_fma_f32 v138, v138, v141, v134
  4664: v_mul_legacy_f32_e32 v143, v192, v139
  4668: v_mul_legacy_f32_e32 v139, v190, v139
  466c: v_fmac_f32_e32 v143, v197, v140
  4670: v_fmac_f32_e32 v139, v191, v140
  4674: v_fmac_f32_e32 v143, v198, v138
  4678: v_fmac_f32_e32 v139, v193, v138
  467c: v_mul_legacy_f32_e32 v138, v187, v157
  4680: v_med3_f32 v139, v139, s16, s28
  4688: v_fmac_f32_e32 v138, v188, v155
  468c: v_fmac_f32_e64 v138, v156, v189 clamp
  4694: v_add_f32_e32 v138, 0x3a83126f, v138                 ; 0x3a83126f=0.001f
  469c: v_fmac_f32_e64 v157, -v138, v187
  46a4: v_fmac_f32_e64 v155, -v138, v188
  46ac: v_fmac_f32_e64 v156, -v138, v189
  46b4: v_mul_legacy_f32_e32 v140, v187, v157
  46b8: v_fmac_f32_e32 v140, v188, v155
  46bc: v_fmac_f32_e32 v140, v189, v156
  46c0: v_rcp_f32_e32 v138, v140
  46c4: v_mul_legacy_f32_e32 v138, v153, v138
  46c8: v_fma_f32 v140, v157, v138, v159
  46d0: v_fma_f32 v141, v155, v138, v158
  46d8: v_fma_f32 v138, v156, v138, v134
  46e0: v_mul_legacy_f32_e32 v155, v192, v140
  46e4: v_mul_legacy_f32_e32 v156, v190, v140
  46e8: v_mul_legacy_f32_e32 v140, v190, v137
  46ec: v_fmac_f32_e32 v155, v197, v141
  46f0: v_fmac_f32_e32 v156, v191, v141
  46f4: v_fma_f32 v157, -v136, v191, -v140
  46fc: v_fmac_f32_e32 v155, v198, v138
  4700: v_fmac_f32_e32 v156, v193, v138
  4704: v_mul_legacy_f32_e32 v138, v187, v53
  4708: v_fmac_f32_e64 v157, -v135, v193
  4710: v_fmac_f32_e32 v138, v188, v50
  4714: v_cmp_le_f32_e64 s4, 0, v157
  471c: v_fma_f32 v149, -v157, v190, -v137
  4724: v_fma_f32 v163, -v157, v193, -v135
  472c: v_fmac_f32_e32 v138, v189, v49
  4730: v_cndmask_b32_e64 v133, s16, v133, s4
  4738: v_fma_f32 v138, v138, s19, 0x3e4ccccd clamp          ; 0x3e4ccccd=0.2f
  4744: v_add_f32_e32 v138, 0x3a83126f, v138                 ; 0x3a83126f=0.001f
  474c: v_fma_f32 v140, v187, -v138, v53
  4754: v_fma_f32 v141, v188, -v138, v50
  475c: v_fma_f32 v138, v189, -v138, v49
  4764: v_mul_legacy_f32_e32 v144, v187, v140
  4768: v_fmac_f32_e32 v144, v188, v141
  476c: v_fmac_f32_e32 v144, v189, v138
  4770: v_rcp_f32_e32 v144, v144
  4774: v_mul_legacy_f32_e32 v144, v153, v144
  4778: v_fma_f32 v140, v140, v144, v159
  4780: v_fma_f32 v141, v141, v144, v158
  4788: v_fma_f32 v138, v138, v144, v134
  4790: v_mul_legacy_f32_e32 v145, v192, v140
  4794: v_mul_legacy_f32_e32 v140, v190, v140
  4798: v_fmac_f32_e32 v145, v197, v141
  479c: v_fmac_f32_e32 v140, v191, v141
  47a0: v_med3_f32 v141, v156, s16, s28
  47a8: v_fmac_f32_e32 v145, v198, v138
  47ac: v_fmac_f32_e32 v140, v193, v138
  47b0: v_mul_legacy_f32_e32 v138, v192, v137
  47b4: v_med3_f32 v140, v140, s16, s28
  47bc: v_fma_f32 v160, -v136, v197, -v138
  47c4: v_fmac_f32_e64 v160, -v135, v198
  47cc: v_fma_f32 v138, -v160, v192, -v137
  47d4: v_fma_f32 v144, -v160, v197, -v136
  47dc: v_fma_f32 v146, -v160, v198, -v135
  47e4: v_cmp_le_f32_e32 vcc_lo, 0, v160
  47e8: v_fmac_f32_e64 v138, -v133, v190
  47f0: v_fmac_f32_e64 v144, -v133, v191
  47f8: v_fmac_f32_e64 v146, -v133, v193
  4800: v_mul_legacy_f32_e32 v147, v138, v138
  4804: v_fmac_f32_e32 v147, v144, v144
  4808: v_fmac_f32_e32 v147, v146, v146
  480c: v_rsq_f32_e32 v133, v147
  4810: v_mul_legacy_f32_e32 v138, v133, v138
  4814: v_mul_legacy_f32_e32 v144, v133, v144
  4818: v_mul_legacy_f32_e32 v133, v133, v146
  481c: v_mul_legacy_f32_e32 v138, v190, v138
  4820: v_fmac_f32_e32 v138, v191, v144
  4824: v_fmac_f32_e32 v138, v193, v133
  4828: v_sub_f32_e32 v133, 0, v186
  482c: v_cndmask_b32_e64 v161, v138, -v138, s4
  4834: v_readfirstlane_b32 s4, v133
  4838: v_med3_f32 v133, v143, s4, v186
  4840: v_med3_f32 v138, v155, s4, v186
  4848: v_cndmask_b32_e32 v147, s4, v164, vcc_lo
  484c: v_med3_f32 v162, v145, s4, v186
  4854: v_fma_f32 v143, v192, v133, v137
  485c: v_fma_f32 v144, v197, v133, v136
  4864: v_fma_f32 v133, v198, v133, v135
  486c: v_fma_f32 v148, v192, v138, v137
  4874: v_fmac_f32_e64 v149, -v147, v192
  487c: v_fmac_f32_e32 v143, v190, v139
  4880: v_fmac_f32_e32 v144, v191, v139
  4884: v_fmac_f32_e32 v133, v193, v139
  4888: v_fmac_f32_e32 v148, v190, v141
  488c: v_mul_legacy_f32_e32 v145, v149, v149
  4890: v_mul_legacy_f32_e32 v146, v143, v143
  4894: v_fmac_f32_e64 v163, -v147, v198
  489c: v_fmac_f32_e32 v146, v144, v144
  48a0: v_fmac_f32_e32 v146, v133, v133
  48a4: v_add_f32_e32 v139, 0x358637bd, v146                 ; 0x358637bd=1e-06f
  48ac: v_rsq_f32_e32 v139, v139
  48b0: v_mul_legacy_f32_e32 v146, v143, v139
  48b4: v_mul_legacy_f32_e32 v143, v133, v139
  48b8: v_fma_f32 v133, v197, v138, v136
  48c0: v_mul_legacy_f32_e32 v144, v144, v139
  48c4: v_fma_f32 v139, v198, v138, v135
  48cc: v_mul_legacy_f32_e32 v138, v148, v148
  48d0: v_fmac_f32_e32 v133, v191, v141
  48d4: v_fmac_f32_e32 v139, v193, v141
  48d8: v_fma_f32 v141, -v157, v191, -v136
  48e0: v_fmac_f32_e32 v138, v133, v133
  48e4: v_fmac_f32_e64 v141, -v147, v197
  48ec: v_fmac_f32_e32 v138, v139, v139
  48f0: v_fmac_f32_e32 v145, v141, v141
  48f4: v_add_f32_e32 v138, 0x358637bd, v138                 ; 0x358637bd=1e-06f
  48fc: v_fmac_f32_e32 v145, v163, v163
  4900: v_rsq_f32_e32 v138, v138
  4904: v_mul_legacy_f32_e32 v147, v133, v138
  4908: v_rsq_f32_e32 v133, v145
  490c: v_mul_legacy_f32_e32 v145, v139, v138
  4910: v_fma_f32 v139, v197, v162, v136
  4918: v_mul_legacy_f32_e32 v148, v148, v138
  491c: v_fmac_f32_e32 v139, v191, v140
  4920: v_mul_legacy_f32_e32 v149, v133, v149
  4924: v_mul_legacy_f32_e32 v141, v133, v141
  4928: v_mul_legacy_f32_e32 v133, v133, v163
  492c: v_mul_legacy_f32_e32 v149, v192, v149
  4930: v_fmac_f32_e32 v149, v197, v141
  4934: v_cvt_f32_f16_e32 v141, s18
  4938: v_fmac_f32_e32 v149, v198, v133
  493c: v_cndmask_b32_e64 v133, v149, -v149, vcc_lo
  4944: v_fma_f32 v149, v161, v165, v141 clamp
  494c: v_mul_legacy_f32_e32 v141, v174, v129
  4950: v_mov_b32_e32 v161, 0x40400000                       ; 0x40400000=3f
  4958: v_fma_f32 v133, v133, v167, v166 clamp
  4960: v_mul_legacy_f32_e32 v166, v186, v197
  4964: v_fma_f32 v141, -v141, v141, 1.0 clamp
  496c: v_subrev_f32_e32 v164, v166, v136
  4970: v_mac_f32_e32 v161, -2.0, v133
  4974: v_fma_f32 v165, v149, -2.0, 0x40400000               ; 0x40400000=3f
  4980: v_mul_f32_e32 v133, v141, v133
  4984: v_fma_f32 v141, v192, v162, v137
  498c: v_fma_f32 v162, v198, v162, v135
  4994: v_mul_legacy_f32_e32 v167, s28, v190
  4998: v_mul_f32_e32 v133, v133, v149
  499c: v_fmac_f32_e32 v141, v190, v140
  49a0: v_fmac_f32_e32 v162, v193, v140
  49a4: v_add_f32_e32 v149, v166, v136
  49a8: v_mul_f32_e32 v133, v133, v133
  49ac: v_mul_legacy_f32_e32 v163, v141, v141
  49b0: v_fmac_f32_e32 v163, v139, v139
  49b4: v_fmac_f32_e32 v163, v162, v162
  49b8: v_rsq_f32_e32 v163, v163
  49bc: v_mul_legacy_f32_e32 v140, v139, v163
  49c0: v_mul_legacy_f32_e32 v141, v141, v163
  49c4: v_mul_legacy_f32_e32 v139, v162, v163
  49c8: v_mul_legacy_f32_e32 v163, s28, v191
  49cc: v_subrev_f32_e32 v175, v163, v166
  49d0: v_mul_legacy_f32_e32 v166, v186, v192
  49d4: v_subrev_f32_e32 v162, v163, v164
  49d8: v_subrev_f32_e32 v164, v166, v137
  49dc: v_add_f32_e32 v149, v163, v149
  49e0: v_subrev_f32_e32 v173, v167, v166
  49e4: v_subrev_f32_e32 v163, v167, v164
  49e8: v_add_f32_e32 v164, v166, v137
  49ec: v_add_f32_e32 v164, v167, v164
  49f0: v_subrev_f32_e32 v167, v171, v168
  49f4: v_add_f32_e32 v168, v169, v135
  49f8: v_add_f32_e32 v169, v170, v135
  49fc: v_subrev_f32_e32 v170, v170, v135
  4a00: v_mul_legacy_f32_e32 v166, v164, v164
  4a04: v_add_f32_e32 v168, v171, v168
  4a08: v_add_f32_e32 v171, v173, v137
  4a0c: v_subrev_f32_e32 v173, v173, v137
  4a10: v_fmac_f32_e32 v166, v149, v149
  4a14: v_mul_legacy_f32_e32 v172, v171, v171
  4a18: v_mul_legacy_f32_e32 v174, v173, v173
  4a1c: v_fmac_f32_e32 v166, v168, v168
  4a20: v_rsq_f32_e32 v166, v166
  4a24: v_mul_legacy_f32_e32 v168, v166, v168
  4a28: v_mul_legacy_f32_e32 v149, v166, v149
  4a2c: v_mul_legacy_f32_e32 v164, v166, v164
  4a30: v_add_f32_e32 v166, v175, v136
  4a34: v_subrev_f32_e32 v175, v175, v136
  4a38: v_fmac_f32_e32 v172, v166, v166
  4a3c: v_fmac_f32_e32 v174, v175, v175
  4a40: v_fmac_f32_e32 v172, v169, v169
  4a44: v_fmac_f32_e32 v174, v170, v170
  4a48: v_rsq_f32_e32 v172, v172
  4a4c: v_rsq_f32_e32 v174, v174
  4a50: v_mul_legacy_f32_e32 v169, v172, v169
  4a54: v_mul_legacy_f32_e32 v166, v172, v166
  4a58: v_mul_legacy_f32_e32 v171, v172, v171
  4a5c: v_mul_legacy_f32_e32 v172, v174, v175
  4a60: v_mul_legacy_f32_e32 v170, v174, v170
  4a64: v_mul_legacy_f32_e32 v175, v149, v171
  4a68: v_mul_legacy_f32_e32 v173, v174, v173
  4a6c: v_mul_legacy_f32_e32 v176, v168, v166
  4a70: v_mul_legacy_f32_e32 v178, v172, v164
  4a74: v_mul_legacy_f32_e32 v177, v170, v149
  4a78: v_fma_f32 v174, v164, v166, -v175
  4a80: v_mul_legacy_f32_e32 v179, v164, v169
  4a84: v_fma_f32 v175, v149, v169, -v176
  4a8c: v_fma_f32 v176, v172, v168, -v177
  4a94: v_fma_f32 v177, v173, v149, -v178
  4a9c: v_mul_legacy_f32_e32 v178, v173, v168
  4aa0: v_fma_f32 v179, v168, v171, -v179
  4aa8: v_fma_f32 v178, v170, v164, -v178
  4ab0: v_mul_legacy_f32_e32 v164, v30, v164
  4ab4: v_fmac_f32_e32 v164, v29, v149
  4ab8: v_mul_legacy_f32_e32 v149, v163, v163
  4abc: v_fmac_f32_e64 v164, v19, v168 clamp
  4ac4: v_fmac_f32_e32 v149, v162, v162
  4ac8: v_fmac_f32_e32 v149, v167, v167
  4acc: v_rsq_f32_e32 v149, v149
  4ad0: v_mul_legacy_f32_e32 v167, v149, v167
  4ad4: v_mul_legacy_f32_e32 v162, v149, v162
  4ad8: v_mul_legacy_f32_e32 v149, v149, v163
  4adc: v_mul_legacy_f32_e32 v168, v172, v167
  4ae0: v_mul_legacy_f32_e32 v181, v173, v162
  4ae4: v_mul_legacy_f32_e32 v180, v171, v167
  4ae8: v_mul_legacy_f32_e32 v182, v169, v162
  4aec: v_fma_f32 v163, v170, v162, -v168
  4af4: v_fma_f32 v168, v172, v149, -v181
  4afc: v_mul_legacy_f32_e32 v181, v170, v149
  4b00: v_fma_f32 v180, v169, v149, -v180
  4b08: v_fma_f32 v182, v166, v167, -v182
  4b10: v_fma_f32 v181, v173, v167, -v181
  4b18: v_mul_legacy_f32_e32 v173, v30, v173
  4b1c: v_fmac_f32_e32 v173, v29, v172
  4b20: v_mul_legacy_f32_e32 v172, v163, v163
  4b24: v_fmac_f32_e64 v173, v19, v170 clamp
  4b2c: v_mul_legacy_f32_e32 v170, v166, v149
  4b30: v_mul_legacy_f32_e32 v149, v30, v149
  4b34: v_fmac_f32_e32 v172, v181, v181
  4b38: v_fma_f32 v170, v171, v162, -v170
  4b40: v_mul_legacy_f32_e32 v171, v30, v171
  4b44: v_fmac_f32_e32 v149, v29, v162
  4b48: v_fmac_f32_e32 v172, v168, v168
  4b4c: v_fmac_f32_e32 v171, v29, v166
  4b50: v_fmac_f32_e64 v149, v19, v167 clamp
  4b58: v_rsq_f32_e32 v162, v172
  4b5c: v_fmac_f32_e64 v171, v19, v169 clamp
  4b64: v_mul_legacy_f32_e32 v169, v175, v175
  4b68: v_add_f32_e32 v149, v171, v149
  4b6c: v_fmac_f32_e32 v169, v179, v179
  4b70: v_mul_legacy_f32_e32 v163, v162, v163
  4b74: v_mul_legacy_f32_e32 v166, v162, v181
  4b78: v_mul_legacy_f32_e32 v162, v162, v168
  4b7c: v_add_f32_e32 v149, v149, v164
  4b80: v_fmac_f32_e32 v169, v174, v174
  4b84: v_add_f32_e32 v164, v149, v173
  4b88: v_mul_legacy_f32_e32 v149, v182, v182
  4b8c: v_mul_legacy_f32_e32 v173, v176, v176
  4b90: v_rsq_f32_e32 v169, v169
  4b94: v_fmac_f32_e32 v164, 4.0, v154
  4b98: v_fmac_f32_e32 v149, v180, v180
  4b9c: v_fmac_f32_e32 v173, v178, v178
  4ba0: v_fmac_f32_e32 v149, v170, v170
  4ba4: v_fmac_f32_e32 v173, v177, v177
  4ba8: v_mul_legacy_f32_e32 v171, v169, v179
  4bac: v_rsq_f32_e32 v149, v149
  4bb0: v_rsq_f32_e32 v173, v173
  4bb4: v_mul_legacy_f32_e32 v167, v149, v182
  4bb8: v_mul_legacy_f32_e32 v168, v149, v180
  4bbc: v_mul_legacy_f32_e32 v149, v149, v170
  4bc0: v_mul_legacy_f32_e32 v170, v169, v175
  4bc4: v_mul_legacy_f32_e32 v169, v169, v174
  4bc8: v_mul_legacy_f32_e32 v175, v173, v176
  4bcc: v_mul_legacy_f32_e32 v176, v173, v178
  4bd0: v_mul_legacy_f32_e32 v173, v173, v177
  4bd4: v_mul_legacy_f32_e32 v172, v167, v170
  4bd8: v_mul_legacy_f32_e32 v170, v170, v175
  4bdc: v_fmac_f32_e32 v172, v168, v171
  4be0: v_fmac_f32_e32 v170, v171, v176
  4be4: v_mul_legacy_f32_e32 v171, v175, v163
  4be8: v_mul_legacy_f32_e32 v163, v163, v167
  4bec: v_fmac_f32_e32 v172, v149, v169
  4bf0: v_fmac_f32_e32 v170, v169, v173
  4bf4: v_fmac_f32_e32 v171, v176, v166
  4bf8: v_fmac_f32_e32 v163, v166, v168
  4bfc: v_fma_f32 v167, 0xbb8edf71, |v172|, s17              ; 0xbb8edf71=-0.004360132f
  4c08: v_sub_f32_e64 v174, 1.0, |v172|
  4c10: v_fma_f32 v169, 0xbb8edf71, |v170|, s17              ; 0xbb8edf71=-0.004360132f
  4c1c: v_sub_f32_e64 v175, 1.0, |v170|
  4c24: v_fmac_f32_e32 v163, v162, v149
  4c28: v_fma_f32 v166, v167, |v172|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  4c34: v_sqrt_f32_e32 v174, v174
  4c38: v_fma_f32 v167, v169, |v170|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  4c44: v_fmac_f32_e32 v171, v173, v162
  4c48: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v172            ; 0x80000000=-0f
  4c50: v_fma_f32 v149, v166, |v172|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  4c5c: v_sqrt_f32_e32 v168, v175
  4c60: v_fma_f32 v162, v167, |v170|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  4c6c: v_sub_f32_e64 v166, 1.0, |v171|
  4c74: v_fma_f32 v149, v149, |v172|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  4c80: v_fma_f32 v162, v162, |v170|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  4c8c: v_sqrt_f32_e32 v166, v166
  4c90: v_fma_f32 v149, v149, |v172|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  4c9c: v_fma_f32 v162, v162, |v170|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  4ca8: v_mul_legacy_f32_e32 v167, v149, v174
  4cac: v_fma_f32 v149, -v149, v174, 0x40490fdb              ; 0x40490fdb=3.141593f
  4cb8: v_cndmask_b32_e32 v149, v149, v167, vcc_lo
  4cbc: v_mul_legacy_f32_e32 v167, v162, v168
  4cc0: v_fma_f32 v162, -v162, v168, 0x40490fdb              ; 0x40490fdb=3.141593f
  4ccc: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v170            ; 0x80000000=-0f
  4cd4: v_add_f32_e32 v149, 0xc0c90fdb, v149                 ; 0xc0c90fdb=-6.283185f
  4cdc: v_cndmask_b32_e32 v162, v162, v167, vcc_lo
  4ce0: v_fma_f32 v167, 0xbb8edf71, |v163|, s17              ; 0xbb8edf71=-0.004360132f
  4cec: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v171            ; 0x80000000=-0f
  4cf4: v_add_f32_e32 v149, v149, v162
  4cf8: v_fma_f32 v162, 0xbb8edf71, |v171|, s17              ; 0xbb8edf71=-0.004360132f
  4d04: v_fma_f32 v167, v167, |v163|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  4d10: v_fma_f32 v162, v162, |v171|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  4d1c: v_fma_f32 v167, v167, |v163|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  4d28: v_fma_f32 v162, v162, |v171|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  4d34: v_fma_f32 v167, v167, |v163|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  4d40: v_fma_f32 v162, v162, |v171|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  4d4c: v_fma_f32 v167, v167, |v163|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  4d58: v_fma_f32 v162, v162, |v171|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  4d64: v_mul_legacy_f32_e32 v168, v162, v166
  4d68: v_fma_f32 v162, -v162, v166, 0x40490fdb              ; 0x40490fdb=3.141593f
  4d74: v_fma_f32 v166, v199, v129, s42 clamp
  4d7c: v_cndmask_b32_e32 v162, v162, v168, vcc_lo
  4d80: v_mul_legacy_f32_e32 v152, v166, v152
  4d84: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v163            ; 0x80000000=-0f
  4d8c: v_add_f32_e32 v149, v149, v162
  4d90: v_sub_f32_e64 v162, 1.0, |v163|
  4d98: v_mul_legacy_f32_e32 v152, v152, v161
  4d9c: v_sqrt_f32_e32 v162, v162
  4da0: v_mul_legacy_f32_e32 v152, v152, v165
  4da4: v_mul_legacy_f32_e32 v152, v152, v133
  4da8: v_mul_legacy_f32_e32 v161, v167, v162
  4dac: v_fma_f32 v162, -v167, v162, 0x40490fdb              ; 0x40490fdb=3.141593f
  4db8: v_mul_legacy_f32_e32 v133, s6, v152
  4dbc: v_cndmask_b32_e32 v161, v162, v161, vcc_lo
  4dc0: v_add_f32_e32 v149, v149, v161
  4dc4: v_max_f32_e32 v149, 0, v149
  4dc8: v_mul_legacy_f32_e32 v149, v133, v149
  4dcc: v_mul_legacy_f32_e32 v133, 0x3d22f983, v149          ; 0x3d22f983=0.03978873f
  4dd4: v_mul_legacy_f32_e32 v133, v133, v164
  4dd8: s_and_saveexec_b32 s6, s0
  4ddc: s_cbranch_execz 50                                   ; -> L_4ea8
  4de0: v_mul_legacy_f32_e32 v142, v187, v79
  4de4: v_fmac_f32_e32 v142, v188, v80
  4de8: v_fmac_f32_e64 v142, v78, v189 clamp
  4df0: v_add_f32_e32 v142, 0x3a83126f, v142                 ; 0x3a83126f=0.001f
  4df8: v_fma_f32 v150, v187, -v142, v79
  4e00: v_fma_f32 v151, v188, -v142, v80
  4e08: v_fma_f32 v142, v189, -v142, v78
  4e10: v_mul_legacy_f32_e32 v154, v187, v150
  4e14: v_fmac_f32_e32 v154, v188, v151
  4e18: v_fmac_f32_e32 v154, v189, v142
  4e1c: v_rcp_f32_e32 v154, v154
  4e20: v_mul_legacy_f32_e32 v154, v153, v154
  4e24: v_fmac_f32_e32 v159, v150, v154
  4e28: v_fmac_f32_e32 v158, v151, v154
  4e2c: v_fmac_f32_e32 v134, v142, v154
  4e30: v_mul_legacy_f32_e32 v150, v192, v159
  4e34: v_mul_legacy_f32_e32 v154, v190, v159
  4e38: v_fmac_f32_e32 v150, v197, v158
  4e3c: v_fmac_f32_e32 v154, v191, v158
  4e40: v_fmac_f32_e32 v150, v198, v134
  4e44: v_fmac_f32_e32 v154, v193, v134
  4e48: v_med3_f32 v134, v150, s4, v186
  4e50: v_med3_f32 v142, v154, s16, s28
  4e58: v_cndmask_b32_e64 v155, v155, v150, s3
  4e60: v_cndmask_b32_e64 v156, v156, v154, s3
  4e68: v_fmac_f32_e32 v137, v192, v134
  4e6c: v_fmac_f32_e32 v136, v197, v134
  4e70: v_fmac_f32_e32 v135, v198, v134
  4e74: v_fmac_f32_e32 v137, v190, v142
  4e78: v_fmac_f32_e32 v136, v191, v142
  4e7c: v_fmac_f32_e32 v135, v193, v142
  4e80: v_mul_legacy_f32_e32 v134, v137, v137
  4e84: v_fmac_f32_e32 v134, v136, v136
  4e88: v_fmac_f32_e32 v134, v135, v135
  4e8c: v_add_f32_e32 v134, 0x358637bd, v134                 ; 0x358637bd=1e-06f
  4e94: v_rsq_f32_e32 v134, v134
  4e98: v_mul_legacy_f32_e32 v150, v136, v134
  4e9c: v_mul_legacy_f32_e32 v151, v137, v134
  4ea0: v_mul_legacy_f32_e32 v142, v135, v134
  4ea4: s_nop 0
L_4ea8:
  4ea8: s_mov_b32 exec_lo, s6
  4eac: v_mul_legacy_f32_e32 v134, v187, v148
  4eb0: v_mul_legacy_f32_e32 v135, v138, v138
  4eb4: v_mov_b32_e32 v163, 1.0
  4eb8: s_andn2_b32 vcc_lo, exec_lo, s75
  4ebc: v_fmac_f32_e32 v134, v188, v147
  4ec0: v_mul_legacy_f32_e32 v135, v135, v152
  4ec4: v_mov_b32_e32 v162, v163
  4ec8: v_mov_b32_e32 v161, v163
  4ecc: v_fma_f32 v134, v189, -v145, -v134 clamp
  4ed4: v_mul_legacy_f32_e32 v134, v135, v134
  4ed8: s_cbranch_vccnz 29                                   ; -> L_4f50
  4edc: s_nop 0
  4ee0: s_lshr_b32 s4, s52, 16
  4ee4: v_sub_f32_e32 v154, 1.0, v153
  4ee8: v_cvt_f32_f16_e32 v136, s4
  4eec: s_lshl_b32 s4, s78, 5
  4ef0: v_mul_legacy_f32_e32 v152, v183, v160
  4ef4: s_load_dwordx8 s[16:23], s[14:15], s4
  4efc: v_cvt_f32_f16_e32 v135, s52
  4f00: v_mul_legacy_f32_e32 v137, s30, v157
  4f04: v_rcp_f32_e64 v154, v154 div:2
  4f0c: v_mul_legacy_f32_e32 v136, v136, v152
  4f10: s_movk_i32 s24, 0x92
  4f14: s_mov_b32 s25, 0xc00000
  4f1c: v_mul_legacy_f32_e32 v135, v135, v137
  4f20: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  4f28: s_mov_b32 s27, 0
  4f2c: v_fma_f32 v135, v135, v154, 0.5
  4f34: v_fma_f32 v136, -v136, v154, 0.5
  4f3c: s_waitcnt lgkmcnt(0)
  4f40: image_sample_lz v[161:163], [v135,v136], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  4f4c: s_nop 0
L_4f50:
  4f50: v_mov_b32_e32 v170, 1.0
  4f54: s_andn2_b32 vcc_lo, exec_lo, s35
  4f58: v_mov_b32_e32 v169, v170
  4f5c: v_mov_b32_e32 v168, v170
  4f60: v_mov_b32_e32 v173, v170
  4f64: v_mov_b32_e32 v172, v170
  4f68: v_mov_b32_e32 v171, v170
  4f6c: s_cbranch_vccnz 34                                   ; -> L_4ff8
  4f70: s_lshl_b32 s4, s77, 5
  4f74: v_sub_f32_e32 v135, 1.0, v153
  4f78: s_load_dwordx8 s[16:23], s[14:15], s4
  4f80: v_mul_legacy_f32_e32 v137, -0.5, v153
  4f84: v_add_f32_e32 v136, s30, v183
  4f88: v_mul_legacy_f32_e32 v152, v194, v157
  4f8c: v_rcp_f32_e32 v135, v135
  4f90: v_mul_legacy_f32_e32 v153, v185, v160
  4f94: v_fma_f32 v154, v156, v194, v196
  4f9c: v_mul_legacy_f32_e64 v136, v137, v136 clamp
  4fa4: v_fma_f32 v137, -v155, v185, v195
  4fac: s_movk_i32 s24, 0x92
  4fb0: s_mov_b32 s25, 0xc00000
  4fb8: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  4fc0: v_mul_legacy_f32_e32 v136, v184, v136
  4fc4: s_mov_b32 s27, 0
  4fc8: v_fma_f32 v152, v152, v135, v196
  4fd0: v_fma_f32 v135, -v153, v135, v195
  4fd8: s_waitcnt lgkmcnt(0)
  4fdc: image_sample_l v[171:173], [v152,v135,v136], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  4fe8: image_sample_l v[168:170], [v154,v137,v132], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  4ff4: s_nop 0
L_4ff8:
  4ff8: s_mov_b32 exec_lo, s7
  4ffc: s_nop 0
L_5000:
  5000: v_mov_b32_e32 v136, v130
  5004: v_mov_b32_e32 v137, v131
  5008: v_mov_b32_e32 v135, v128
  500c: s_nop 0
L_5010:
  5010: v_nop
  5014: s_lshr_b32 s16, s5, 9
  5018: s_add_u32 s30, s66, 16
  501c: v_cvt_f32_ubyte0_e32 v130, s16
  5020: s_buffer_load_dword s17, s[36:39], s30
  5028: s_load_dwordx4 s[4:7], s[8:9], 0x3c0
  5030: s_lshl_b32 s16, s34, 5
  5034: s_waitcnt vmcnt(1)
  5038: v_add_f32_e32 v152, -1.0, v171
  503c: s_and_b32 s16, 0x7fe0, s16
  5044: v_mul_legacy_f32_e32 v132, 0x3b808081, v130          ; 0x3b808081=0.003921569f
  504c: v_add_f32_e32 v131, -1.0, v172
  5050: v_add_f32_e32 v130, -1.0, v173
  5054: v_cvt_f32_f16_e32 v159, s16
  5058: s_andn2_b32 vcc_lo, exec_lo, s75
  505c: v_fma_f32 v152, v132, v152, 1.0
  5064: v_fma_f32 v131, v132, v131, 1.0
  506c: v_fma_f32 v130, v132, v130, 1.0
  5074: v_mov_b32_e32 v158, v159
  5078: s_waitcnt lgkmcnt(0)
  507c: s_and_b32 s17, 0x1ff, s17
  5084: s_lshl_b32 s17, s17, 4
  5088: s_buffer_load_dwordx4 s[4:7], s[4:7], s17
  5090: s_waitcnt lgkmcnt(0)
  5094: v_mul_legacy_f32_e64 v155, s4, s7
  509c: v_mul_legacy_f32_e64 v156, s5, s7
  50a4: v_mul_legacy_f32_e64 v157, s6, s7
  50ac: v_mov_b32_e32 v132, v155
  50b0: v_mov_b32_e32 v153, v156
  50b4: v_mov_b32_e32 v154, v157
  50b8: s_cbranch_vccnz 45                                   ; -> L_5170
  50bc: s_nop 0
  50c0: s_and_b32 s4, s32, 0xffffff
  50c8: s_cmp_eq_u32 s4, 0
  50cc: s_cbranch_scc1 22                                    ; -> L_5128
  50d0: v_cvt_f32_ubyte0_e32 v132, s4
  50d4: v_cvt_f32_ubyte1_e32 v153, s4
  50d8: v_cvt_f32_ubyte2_e32 v154, s4
  50dc: s_waitcnt vmcnt(0)
  50e0: v_sub_f32_e32 v158, 1.0, v162
  50e4: v_mul_legacy_f32_e32 v132, 0x3b808081, v132          ; 0x3b808081=0.003921569f
  50ec: v_mul_legacy_f32_e32 v153, 0x3b808081, v153          ; 0x3b808081=0.003921569f
  50f4: v_mul_legacy_f32_e32 v154, 0x3b808081, v154          ; 0x3b808081=0.003921569f
  50fc: v_add_f32_e64 v132, v132, v158 clamp
  5104: v_add_f32_e64 v153, v153, v158 clamp
  510c: v_add_f32_e64 v154, v154, v158 clamp
  5114: v_mul_legacy_f32_e32 v132, v132, v161
  5118: v_mul_legacy_f32_e32 v162, v153, v161
  511c: v_mul_legacy_f32_e32 v163, v154, v161
  5120: v_mov_b32_e32 v161, v132
  5124: s_nop 0
L_5128:
  5128: v_cvt_f32_f16_e32 v132, s41
  512c: s_waitcnt vmcnt(0)
  5130: v_sub_f32_e32 v153, 1.0, v161
  5134: v_sub_f32_e32 v154, 1.0, v163
  5138: v_mul_legacy_f32_e32 v158, 0x3eaaaaab, v159          ; 0x3eaaaaab=0.3333333f
  5140: v_fma_f32 v129, v132, v129, s13 clamp
  5148: v_sub_f32_e32 v132, 1.0, v162
  514c: v_fmac_f32_e32 v161, v129, v153
  5150: v_fmac_f32_e32 v162, v129, v132
  5154: v_fmac_f32_e32 v163, v129, v154
  5158: v_mul_legacy_f32_e32 v132, v155, v161
  515c: v_add_f32_e32 v129, v161, v162
  5160: v_mul_legacy_f32_e32 v153, v156, v162
  5164: v_mul_legacy_f32_e32 v154, v157, v163
  5168: v_add_f32_e32 v129, v129, v163
  516c: v_mul_legacy_f32_e32 v158, v158, v129
L_5170:
  5170: s_add_u32 s30, s66, 24
  5174: v_mov_b32_e32 v129, 1.0
  5178: s_buffer_load_dword s4, s[36:39], s30
  5180: v_mov_b32_e32 v155, v129
  5184: v_mov_b32_e32 v156, v129
  5188: s_waitcnt lgkmcnt(0)
  518c: v_lshrrev_b32_e64 v157, 18, s4
  5194: s_and_b32 s5, 0x40000, s4
  519c: s_cmp_eq_u32 s5, 0
  51a0: v_and_b32_e32 v157, 1, v157
  51a4: s_cselect_b32 vcc_lo, exec_lo, 0
  51a8: v_cmp_eq_u32_e64 s4, 1, v157
  51b0: s_cbranch_vccnz 13                                   ; -> L_51e8
  51b4: s_nop 0
  51b8: v_mul_legacy_f32_e32 v129, 0xbfb8aa3b, v77           ; 0xbfb8aa3b=-1.442695f
  51c0: v_mul_legacy_f32_e32 v155, 0xbfb8aa3b, v76           ; 0xbfb8aa3b=-1.442695f
  51c8: v_mul_legacy_f32_e32 v156, 0xbfb8aa3b, v75           ; 0xbfb8aa3b=-1.442695f
  51d0: v_mul_legacy_f32_e32 v129, v129, v127
  51d4: v_mul_legacy_f32_e32 v155, v155, v127
  51d8: v_mul_legacy_f32_e32 v127, v156, v127
  51dc: v_exp_f32_e32 v156, v129
  51e0: v_exp_f32_e32 v155, v155
  51e4: v_exp_f32_e32 v129, v127
L_51e8:
  51e8: s_andn2_b32 vcc_lo, exec_lo, s4
  51ec: s_cbranch_vccnz 8                                    ; -> L_5210
  51f0: v_max_f32_e64 v127, -v128, 0
  51f8: v_mul_legacy_f32_e32 v128, v127, v127
  51fc: v_mul_legacy_f32_e32 v127, v128, v127
  5200: v_mul_legacy_f32_e32 v156, v127, v156
  5204: v_mul_legacy_f32_e32 v155, v127, v155
  5208: v_mul_legacy_f32_e32 v129, v127, v129
  520c: s_nop 0
L_5210:
  5210: v_sub_f32_e32 v165, v151, v65
  5214: v_sub_f32_e32 v166, v137, v65
  5218: v_sub_f32_e32 v164, v150, v66
  521c: v_sub_f32_e32 v127, v148, v65
  5220: v_sub_f32_e32 v167, v136, v66
  5224: v_mul_legacy_f32_e32 v171, v165, v165
  5228: v_mul_legacy_f32_e32 v172, v166, v166
  522c: v_sub_f32_e32 v173, v142, v62
  5230: v_sub_f32_e32 v157, v146, v65
  5234: v_sub_f32_e32 v128, v147, v66
  5238: v_fmac_f32_e32 v171, v164, v164
  523c: s_waitcnt vmcnt(0)
  5240: v_mul_legacy_f32_e32 v161, v127, v127
  5244: v_sub_f32_e32 v176, v135, v62
  5248: v_fmac_f32_e32 v172, v167, v167
  524c: v_sub_f32_e32 v159, v145, v62
  5250: v_fmac_f32_e32 v171, v173, v173
  5254: v_fmac_f32_e32 v161, v128, v128
  5258: v_mul_legacy_f32_e32 v132, v156, v132
  525c: v_sub_f32_e32 v160, v144, v66
  5260: v_mul_legacy_f32_e32 v163, v157, v157
  5264: v_rsq_f32_e32 v156, v171
  5268: v_fmac_f32_e32 v172, v176, v176
  526c: v_fmac_f32_e32 v161, v159, v159
  5270: v_sub_f32_e32 v162, v143, v62
  5274: v_fmac_f32_e32 v163, v160, v160
  5278: v_mul_legacy_f32_e32 v153, v155, v153
  527c: v_rsq_f32_e32 v171, v172
  5280: v_mul_legacy_f32_e32 v154, v129, v154
  5284: v_mul_legacy_f32_e32 v175, v30, v137
  5288: v_fmac_f32_e32 v163, v162, v162
  528c: v_mul_legacy_f32_e32 v179, v156, v173
  5290: v_rsq_f32_e32 v161, v161
  5294: v_mul_legacy_f32_e32 v173, v21, v141
  5298: v_mul_legacy_f32_e32 v178, v156, v164
  529c: v_mul_legacy_f32_e32 v165, v156, v165
  52a0: v_mul_legacy_f32_e32 v164, v61, v148
  52a4: v_rsq_f32_e32 v163, v163
  52a8: v_fmac_f32_e32 v173, v22, v140
  52ac: v_mul_legacy_f32_e32 v155, v171, v166
  52b0: v_mul_legacy_f32_e32 v156, v171, v167
  52b4: v_fmac_f32_e32 v164, v64, v147
  52b8: v_mul_legacy_f32_e32 v127, v161, v127
  52bc: v_fmac_f32_e64 v173, v20, v139 clamp
  52c4: v_mul_legacy_f32_e32 v174, v137, v155
  52c8: v_mul_legacy_f32_e32 v155, v18, v148
  52cc: v_mul_legacy_f32_e32 v128, v161, v128
  52d0: v_mul_legacy_f32_e32 v166, v51, v127
  52d4: v_mul_legacy_f32_e32 v167, v61, v127
  52d8: v_mul_legacy_f32_e32 v129, v161, v159
  52dc: v_mul_legacy_f32_e32 v161, v163, v157
  52e0: v_mul_legacy_f32_e32 v177, v163, v162
  52e4: v_mul_legacy_f32_e32 v162, v18, v127
  52e8: v_mul_legacy_f32_e32 v160, v163, v160
  52ec: v_mul_legacy_f32_e32 v163, v51, v148
  52f0: v_fmac_f32_e32 v174, v136, v156
  52f4: v_mul_legacy_f32_e32 v156, v148, v127
  52f8: v_fma_f32 v127, -v173, v173, 1.0
  5300: v_mul_legacy_f32_e32 v159, v37, v161
  5304: v_fmac_f32_e32 v155, v17, v147
  5308: v_fmac_f32_e32 v163, v52, v147
  530c: v_fmac_f32_e32 v156, v147, v128
  5310: v_fma_f32 v127, 0xbee38e3a, v127, 1.0                ; 0xbee38e3a=-0.4444445f
  531c: v_mul_legacy_f32_e32 v157, v37, v146
  5320: v_mul_legacy_f32_e32 v161, v146, v161
  5324: v_mul_legacy_f32_e32 v172, v141, v53
  5328: v_mul_legacy_f32_e32 v146, v42, v165
  532c: v_fmac_f32_e64 v155, v16, v145 clamp
  5334: v_fmac_f32_e32 v157, v38, v144
  5338: v_fmac_f32_e32 v161, v144, v160
  533c: v_mul_legacy_f32_e32 v144, v42, v151
  5340: v_fmac_f32_e64 v156, v145, v129 clamp
  5348: v_fmac_f32_e32 v163, v54, v145
  534c: v_fmac_f32_e32 v164, v63, v145
  5350: v_mul_legacy_f32_e32 v145, v151, v165
  5354: v_max_f32_e32 v127, 0, v127
  5358: s_lshr_b32 s4, s34, 16
  535c: v_fmac_f32_e32 v175, v29, v136
  5360: v_mul_legacy_f32_e32 v137, v171, v176
  5364: v_fmac_f32_e32 v162, v17, v128
  5368: v_fmac_f32_e32 v166, v52, v128
  536c: v_fmac_f32_e32 v167, v64, v128
  5370: v_fmac_f32_e32 v172, v140, v50
  5374: v_fmac_f32_e32 v159, v38, v160
  5378: v_fmac_f32_e32 v144, v41, v150
  537c: v_fmac_f32_e32 v145, v150, v178
  5380: v_fmac_f32_e32 v146, v41, v178
  5384: v_sqrt_f32_e32 v171, v127
  5388: v_cvt_f32_f16_e32 v127, s4
  538c: v_mul_legacy_f32_e32 v128, s7, v133
  5390: v_fmac_f32_e64 v175, v19, v135 clamp
  5398: v_fmac_f32_e64 v174, v135, v137 clamp
  53a0: v_fmac_f32_e64 v162, v16, v129 clamp
  53a8: v_fmac_f32_e32 v166, v54, v129
  53ac: v_fmac_f32_e32 v167, v63, v129
  53b0: v_fmac_f32_e64 v172, v139, v49 clamp
  53b8: v_fmac_f32_e64 v157, v35, v143 clamp
  53c0: v_fmac_f32_e64 v159, v35, v177 clamp
  53c8: v_fmac_f32_e64 v161, v143, v177 clamp
  53d0: v_fmac_f32_e64 v144, v43, v142 clamp
  53d8: v_fmac_f32_e64 v145, v142, v179 clamp
  53e0: v_mul_legacy_f32_e32 v142, v127, v138
  53e4: v_fmac_f32_e64 v146, v43, v179 clamp
  53ec: v_mul_legacy_f32_e32 v138, v128, v158
  53f0: s_andn2_b32 vcc_lo, exec_lo, s35
  53f4: s_cbranch_vccnz 54                                   ; -> L_54d0
  53f8: v_cndmask_b32_e64 v127, v125, s86, s3
  5400: v_mul_legacy_f32_e32 v141, v154, v130
  5404: v_sub_f32_e32 v128, 1.0, v168
  5408: v_sub_f32_e32 v129, 1.0, v169
  540c: v_sub_f32_e32 v130, 1.0, v170
  5410: v_sub_f32_e32 v125, v127, v125
  5414: v_sub_f32_e32 v126, v127, v126
  5418: v_subrev_f32_e32 v127, s86, v127
  541c: v_mul_legacy_f32_e32 v139, v153, v131
  5420: v_mul_legacy_f32_e32 v140, v132, v152
  5424: v_add_f32_e64 v125, 0xbdcccccd, |v125|               ; 0xbdcccccd=-0.1f
  5430: v_add_f32_e64 v126, 0xbdcccccd, |v126|               ; 0xbdcccccd=-0.1f
  543c: v_add_f32_e64 v127, 0xbdcccccd, |v127|               ; 0xbdcccccd=-0.1f
  5448: v_mul_legacy_f32_e64 v125, 0x41200000, v125 clamp    ; 0x41200000=10f
  5454: v_mul_legacy_f32_e64 v126, 0x41200000, v126 clamp    ; 0x41200000=10f
  5460: v_mul_legacy_f32_e64 v127, 0x41200000, v127 clamp    ; 0x41200000=10f
  546c: v_fma_f32 v131, v125, v128, v168
  5474: v_fma_f32 v135, v125, v129, v169
  547c: v_fma_f32 v136, v126, v128, v168
  5484: v_fma_f32 v137, v126, v129, v169
  548c: v_fma_f32 v125, v125, v130, v170
  5494: v_fma_f32 v126, v126, v130, v170
  549c: v_fmac_f32_e32 v168, v127, v128
  54a0: v_fmac_f32_e32 v169, v127, v129
  54a4: v_fmac_f32_e32 v170, v127, v130
  54a8: v_mul_legacy_f32_e32 v160, v131, v132
  54ac: v_mul_legacy_f32_e32 v165, v136, v132
  54b0: v_mul_legacy_f32_e32 v158, v135, v153
  54b4: v_mul_legacy_f32_e32 v151, v137, v153
  54b8: v_mul_legacy_f32_e32 v150, v125, v154
  54bc: v_mul_legacy_f32_e32 v148, v126, v154
  54c0: v_mul_legacy_f32_e32 v132, v168, v132
  54c4: v_mul_legacy_f32_e32 v153, v169, v153
  54c8: v_mul_legacy_f32_e32 v154, v170, v154
  54cc: s_branch 10                                          ; -> L_54f8
L_54d0:
  54d0: v_mov_b32_e32 v148, v154
  54d4: v_mov_b32_e32 v151, v153
  54d8: v_mov_b32_e32 v165, v132
  54dc: v_mov_b32_e32 v150, v154
  54e0: v_mov_b32_e32 v158, v153
  54e4: v_mov_b32_e32 v160, v132
  54e8: v_mov_b32_e32 v141, v154
  54ec: v_mov_b32_e32 v139, v153
  54f0: v_mov_b32_e32 v140, v132
  54f4: s_nop 0
L_54f8:
  54f8: v_mul_legacy_f32_e32 v125, 0x3f372474, v158          ; 0x3f372474=0.7154f
  5500: v_mul_legacy_f32_e32 v126, 0x3f372474, v151          ; 0x3f372474=0.7154f
  5508: v_mul_legacy_f32_e32 v127, 0x3f372474, v153          ; 0x3f372474=0.7154f
  5510: v_fmac_f32_e32 v125, 0x3e59999a, v160                ; 0x3e59999a=0.2125f
  5518: v_fmac_f32_e32 v126, 0x3e59999a, v165                ; 0x3e59999a=0.2125f
  5520: v_fmac_f32_e32 v127, 0x3e59999a, v132                ; 0x3e59999a=0.2125f
  5528: v_fmac_f32_e32 v125, 0x3d93a92a, v150                ; 0x3d93a92a=0.0721f
  5530: v_fmac_f32_e32 v126, 0x3d93a92a, v148                ; 0x3d93a92a=0.0721f
  5538: v_fmac_f32_e32 v127, 0x3d93a92a, v154                ; 0x3d93a92a=0.0721f
  5540: v_sub_f32_e32 v128, v125, v160
  5544: v_sub_f32_e32 v129, v125, v158
  5548: v_sub_f32_e32 v125, v125, v150
  554c: v_sub_f32_e32 v130, v126, v165
  5550: v_sub_f32_e32 v131, v126, v151
  5554: v_sub_f32_e32 v126, v126, v148
  5558: v_sub_f32_e32 v135, v127, v132
  555c: v_sub_f32_e32 v136, v127, v153
  5560: v_fmac_f32_e32 v150, v125, v39
  5564: v_sub_f32_e32 v125, v127, v154
  5568: v_fmac_f32_e32 v160, v128, v39
  556c: v_fmac_f32_e32 v158, v129, v39
  5570: v_fmac_f32_e32 v165, v130, v39
  5574: v_fmac_f32_e32 v151, v131, v39
  5578: v_fmac_f32_e32 v148, v126, v39
  557c: v_fmac_f32_e32 v132, v135, v39
  5580: v_fmac_f32_e32 v153, v136, v39
  5584: v_fmac_f32_e32 v154, v125, v39
L_5588:
  5588: s_mov_b32 exec_lo, s44
  558c: s_mov_b32 s12, exec_lo
  5590: v_cmpx_lt_f32_e32 0, v149
  5594: s_cbranch_execz 0x234                                ; -> L_5e68
  5598: v_sub_f32_e32 v125, 1.0, v58
  559c: v_sub_f32_e32 v126, 1.0, v175
  55a0: v_mul_legacy_f32_e32 v135, v171, v171
  55a4: v_mul_legacy_f32_e32 v136, v173, v173
  55a8: v_fma_f32 v130, -v171, v171, 1.0
  55b0: v_mul_legacy_f32_e32 v127, v125, v125
  55b4: v_mul_legacy_f32_e32 v131, v126, v126
  55b8: v_mul_legacy_f32_e64 v169, s85, s85
  55c0: v_mul_legacy_f32_e32 v130, v169, v130
  55c4: v_mul_legacy_f32_e32 v127, v127, v127
  55c8: v_mul_legacy_f32_e32 v131, v131, v131
  55cc: v_add_f32_e32 v128, v119, v119
  55d0: v_mul_legacy_f32_e32 v129, v174, v174
  55d4: v_mul_legacy_f32_e32 v147, s85, v172
  55d8: v_mul_legacy_f32_e32 v127, v127, v125
  55dc: v_rcp_f32_e32 v125, v135
  55e0: v_mul_legacy_f32_e32 v137, v131, v126
  55e4: v_fma_f32 v149, -v172, v172, 1.0
  55ec: v_cmp_lg_f32_e64 s3, 0, v84
  55f4: v_fma_f32 v126, v131, v126, v127
  55fc: v_rcp_f32_e32 v135, v136
  5600: v_fma_f32 v136, -v173, v173, 1.0
  5608: v_cmp_lg_f32_e64 s4, 0, v86
  5610: v_cmp_lg_f32_e32 vcc_lo, 0, v73
  5614: v_mul_legacy_f32_e32 v143, v129, v128
  5618: v_fma_f32 v125, v130, v125, 1.0
  5620: v_mul_legacy_f32_e32 v131, v169, v136
  5624: v_mul_legacy_f32_e32 v136, v40, v40
  5628: v_fma_f32 v128, v129, v128, -1.0
  5630: v_fmac_f32_e32 v149, v147, v147
  5634: v_sqrt_f32_e32 v125, v125
  5638: v_fma_f32 v130, v131, v135, 1.0
  5640: v_fma_f32 v135, -v40, v40, 1.0
  5648: v_sub_f32_e32 v147, 1.0, v40
  564c: s_and_b32 s4, s3, s4
  5650: v_rcp_f32_e32 v131, v136
  5654: s_and_b32 s4, s4, vcc_lo
  5658: v_mul_legacy_f32_e64 v168, 0x40400000, s85           ; 0x40400000=3f
  5664: v_mul_legacy_f32_e32 v128, v128, v127
  5668: v_add_f32_e32 v125, 1.0, v125
  566c: v_sqrt_f32_e32 v129, v130
  5670: v_mul_legacy_f32_e32 v130, v169, v135
  5674: v_fma_f32 v135, v119, 0.5, -1.0
  567c: v_mul_legacy_f32_e32 v169, 0x3f8020c5, v169          ; 0x3f8020c5=1.001f
  5684: v_fmac_f32_e32 v126, v128, v137
  5688: v_fma_f32 v130, v130, v131, 1.0
  5690: v_cndmask_b32_e64 v131, v135, -0.5, s4
  5698: v_mul_legacy_f32_e32 v135, v147, v147
  569c: v_rcp_f32_e32 v136, v149
  56a0: v_sub_f32_e32 v149, 1.0, v173
  56a4: v_mul_legacy_f32_e32 v147, 0x3f75c28f, v147          ; 0x3f75c28f=0.96f
  56ac: v_add_f32_e32 v129, 1.0, v129
  56b0: v_mul_legacy_f32_e32 v135, v135, v135
  56b4: v_rcp_f32_e64 v125, v125 mul:2
  56bc: v_mul_legacy_f32_e32 v152, v149, v149
  56c0: v_mul_legacy_f32_e32 v149, 0x3f75c28f, v149          ; 0x3f75c28f=0.96f
  56c8: v_fma_f32 v127, v131, v127, 1.0
  56d0: v_fma_f32 v135, -v135, v147, 0x3f75c28f              ; 0x3f75c28f=0.96f
  56dc: v_mul_legacy_f32_e32 v147, 0x3ea2f983, v48           ; 0x3ea2f983=0.3183099f
  56e4: v_sqrt_f32_e32 v130, v130
  56e8: v_mul_legacy_f32_e32 v136, s85, v136
  56ec: v_mul_legacy_f32_e32 v152, v152, v152
  56f0: s_mov_b32 s3, exec_lo
  56f4: v_mul_legacy_f32_e32 v135, v147, v135
  56f8: v_rcp_f32_e64 v129, v129 mul:2
  5700: v_mul_f32_e32 v136, v136, v125
  5704: v_fma_f32 v149, -v152, v149, 0x3f75c28f              ; 0x3f75c28f=0.96f
  5710: v_mul_legacy_f32_e32 v125, 0x3e800000, v142          ; 0x3e800000=0.25f
  5718: v_mul_legacy_f32_e32 v135, v135, v173
  571c: v_add_f32_e32 v130, 1.0, v130
  5720: v_add_f32_e32 v147, v168, v142
  5724: v_mul_f32_e32 v136, v136, v136
  5728: v_rcp_f32_e32 v128, v40
  572c: v_mul_legacy_f32_e32 v135, v135, v149
  5730: v_fma_f32 v149, v137, v131, 1.0
  5738: v_fma_f32 v131, v125, v147, v169
  5740: v_rcp_f32_e64 v130, v130 mul:2
  5748: v_mul_legacy_f32_e32 v135, v135, v136
  574c: v_mul_legacy_f32_e32 v127, v149, v127
  5750: v_rcp_f32_e32 v131, v131
  5754: v_mul_legacy_f32_e32 v129, v135, v129
  5758: v_fmac_f32_e32 v127, v126, v143
  575c: v_fma_f32 v126, 0xbeaced5a, v119, 1.0                ; 0xbeaced5a=-0.3377483f
  5768: v_mul_legacy_f32_e32 v129, v129, v130
  576c: v_mul_legacy_f32_e32 v126, v126, v127
  5770: v_mul_legacy_f32_e32 v127, v169, v131
  5774: v_mul_legacy_f32_e32 v129, v129, v128
  5778: v_mov_b32_e32 v128, 0
  577c: v_mul_legacy_f32_e32 v126, 0x3ea2f983, v126          ; 0x3ea2f983=0.3183099f
  5784: v_mul_legacy_f32_e32 v127, v129, v127
  5788: v_mov_b32_e32 v129, v128
  578c: v_mov_b32_e32 v130, v128
  5790: v_cmpx_ne_u32_e32 0, v12
  5794: s_cbranch_execz 56                                   ; -> L_5878
  5798: v_sub_f32_e32 v128, 1.0, v172
  579c: v_lshlrev_b32_e32 v135, 5, v12
  57a0: s_movk_i32 s28, 0x92
  57a4: s_mov_b32 s29, 0xc00000
  57ac: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  57b4: v_mul_legacy_f32_e64 v131, v128, v14 clamp
  57bc: s_mov_b32 s31, 0
  57c0: s_mov_b32 s13, exec_lo
  57c4: s_mov_b32 s24, exec_lo
L_57c8:
  57c8: v_readfirstlane_b32 s16, v135
  57cc: v_cmpx_eq_u32_e32 s16, v135
  57d0: s_load_dwordx8 s[16:23], s[14:15], s16
  57d8: s_waitcnt lgkmcnt(0)
  57dc: s_nop 0
  57e0: s_nop 0
  57e4: s_nop 0
  57e8: image_sample_lz v[128:130], [v11,v131], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  57f4: s_andn2_wrexec_b32 s24, s24
  57f8: s_cbranch_execnz -13                                 ; -> L_57c8
  57fc: s_nop 0
  5800: s_mov_b32 exec_lo, s13
  5804: v_fma_f32 v131, -v10, v10, 1.0 clamp
  580c: v_mov_b32_e32 v137, 0x40400000                       ; 0x40400000=3f
  5814: v_sqrt_f32_e32 v131, v131
  5818: v_sub_f32_e32 v135, 1.0, v131
  581c: v_sub_f32_e32 v136, v40, v131
  5820: v_sub_f32_e32 v131, v171, v131
  5824: v_rcp_f32_e32 v135, v135
  5828: v_mul_legacy_f32_e64 v136, v136, v135 clamp
  5830: v_mul_legacy_f32_e64 v131, v131, v135 clamp
  5838: v_mac_f32_e32 v137, -2.0, v136
  583c: v_mul_legacy_f32_e32 v135, v136, v136
  5840: v_fma_f32 v136, v131, -2.0, 0x40400000               ; 0x40400000=3f
  584c: v_mul_legacy_f32_e32 v131, v131, v131
  5850: v_mul_legacy_f32_e32 v135, v135, v137
  5854: v_mul_legacy_f32_e32 v131, v131, v136
  5858: s_waitcnt vmcnt(0)
  585c: v_mul_legacy_f32_e32 v129, v135, v129
  5860: v_mul_legacy_f32_e32 v128, v135, v128
  5864: v_mul_legacy_f32_e32 v135, v135, v130
  5868: v_mul_legacy_f32_e32 v129, v129, v131
  586c: v_mul_legacy_f32_e32 v130, v128, v131
  5870: v_mul_legacy_f32_e32 v128, v135, v131
  5874: s_nop 0
L_5878:
  5878: s_mov_b32 exec_lo, s3
  587c: v_mul_legacy_f32_e32 v131, v155, v124
  5880: v_mul_legacy_f32_e32 v135, v155, v155
  5884: v_mul_legacy_f32_e32 v124, v119, v119
  5888: s_and_saveexec_b32 s3, s2
  588c: s_cbranch_execz 12                                   ; -> L_58c0
  5890: v_mul_legacy_f32_e32 v122, v162, v119
  5894: v_fma_f32 v123, -v162, v162, 1.0
  589c: v_fmac_f32_e32 v123, v122, v122
  58a0: v_sub_f32_e32 v122, 1.0, v124
  58a4: v_rcp_f32_e32 v123, v123
  58a8: v_fma_f32 v122, v135, v122, v124
  58b0: v_sqrt_f32_e32 v135, v122
  58b4: v_mul_legacy_f32_e32 v122, v119, v123
  58b8: v_mul_legacy_f32_e32 v122, v122, v122
  58bc: v_fmac_f32_e32 v131, v135, v74
L_58c0:
  58c0: s_andn2_b32 exec_lo, s3, exec_lo
  58c4: s_cbranch_execz 20                                   ; -> L_5918
  58c8: v_mul_legacy_f32_e32 v136, v167, v123
  58cc: v_mul_legacy_f32_e32 v137, v122, v123
  58d0: v_mul_legacy_f32_e32 v143, v166, v122
  58d4: v_mul_legacy_f32_e32 v123, v163, v123
  58d8: v_mul_legacy_f32_e32 v122, v164, v122
  58dc: v_mul_legacy_f32_e32 v136, v136, v136
  58e0: v_mul_legacy_f32_e32 v147, v162, v137
  58e4: v_fmac_f32_e32 v135, v123, v123
  58e8: v_fmac_f32_e32 v136, v143, v143
  58ec: v_fmac_f32_e32 v135, v122, v122
  58f0: v_fmac_f32_e32 v136, v147, v147
  58f4: v_sqrt_f32_e32 v122, v135
  58f8: v_rcp_f32_e32 v123, v136
  58fc: v_fmac_f32_e32 v131, v122, v74
  5900: v_mul_legacy_f32_e32 v123, v137, v123
  5904: v_max_f32_e32 v131, 0x38d1b717, v131                 ; 0x38d1b717=0.0001f
  590c: v_mul_legacy_f32_e32 v123, v123, v123
  5910: v_mul_legacy_f32_e32 v122, v123, v137
  5914: s_nop 0
L_5918:
  5918: s_mov_b32 exec_lo, s3
  591c: v_mov_b32_e32 v135, v142
  5920: v_add_f32_e32 v136, 0x3a83126f, v161                 ; 0x3a83126f=0.001f
  5928: v_mul_legacy_f32_e32 v137, v120, v120
  592c: v_sub_f32_e32 v147, 1.0, v106
  5930: v_fma_f32 v149, -v159, v159, 1.0
  5938: v_fmac_f32_e32 v135, 0x40400000, v120                ; 0x40400000=3f
  5940: v_mul_legacy_f32_e32 v121, v157, v121
  5944: v_mul_legacy_f32_e32 v136, v136, v137
  5948: v_mul_f32_e32 v122, 0x3ea2f983, v122                 ; 0x3ea2f983=0.3183099f
  5950: v_mov_b32_e32 v123, v142
  5954: s_mov_b32 s3, 0x3f3bc212                             ; 0x3f3bc212=0.73343f
  595c: v_fma_f32 v135, v125, v135, v136
  5964: v_fmac_f32_e32 v123, 0x40400000, v119                ; 0x40400000=3f
  596c: v_rcp_f32_e32 v135, v135
  5970: v_mul_legacy_f32_e32 v135, v136, v135
  5974: v_sub_f32_e32 v136, 1.0, v161
  5978: v_mul_legacy_f32_e32 v143, v136, v136
  597c: v_mul_legacy_f32_e32 v136, v136, v147
  5980: v_mul_legacy_f32_e32 v147, 0x3ea2f983, v157          ; 0x3ea2f983=0.3183099f
  5988: v_mul_legacy_f32_e32 v143, v143, v143
  598c: v_fma_f32 v136, v143, v136, v106
  5994: v_mul_legacy_f32_e32 v143, v136, v55
  5998: v_fma_f32 v136, -v136, v55, 1.0
  59a0: v_mul_legacy_f32_e32 v143, v147, v143
  59a4: v_mul_legacy_f32_e32 v147, v159, v120
  59a8: v_fmac_f32_e32 v149, v147, v147
  59ac: v_rcp_f32_e32 v147, v149
  59b0: v_mul_legacy_f32_e32 v147, v120, v147
  59b4: v_fma_f32 v120, -v120, v120, 1.0
  59bc: v_mul_legacy_f32_e32 v147, v147, v147
  59c0: v_mul_legacy_f32_e32 v143, v147, v143
  59c4: v_mul_legacy_f32_e32 v147, v157, v157
  59c8: v_fma_f32 v120, v147, v120, v137
  59d0: v_sqrt_f32_e32 v120, v120
  59d4: v_fmac_f32_e32 v121, v120, v85
  59d8: v_rcp_f32_e64 v120, v121 div:2
  59e0: v_rcp_f32_e64 v121, v131 div:2
  59e8: v_mul_legacy_f32_e32 v120, v143, v120
  59ec: v_mul_legacy_f32_e32 v121, v121, v155
  59f0: v_mul_legacy_f32_e32 v135, v120, v135
  59f4: v_mul_legacy_f32_e32 v121, v121, v122
  59f8: v_add_f32_e32 v122, 0x3a83126f, v156                 ; 0x3a83126f=0.001f
  5a00: v_mul_legacy_f32_e32 v120, v135, v165
  5a04: v_mul_legacy_f32_e32 v122, v122, v124
  5a08: v_fma_f32 v123, v125, v123, v122
  5a10: v_rcp_f32_e32 v123, v123
  5a14: v_mul_legacy_f32_e32 v122, v122, v123
  5a18: v_mul_legacy_f32_e32 v123, v121, v122
  5a1c: v_sub_f32_e32 v121, 1.0, v156
  5a20: v_mul_legacy_f32_e32 v122, v121, v121
  5a24: v_mul_legacy_f32_e32 v122, v122, v122
  5a28: v_mul_legacy_f32_e32 v124, v122, v121
  5a2c: v_sub_f32_e32 v121, v69, v57
  5a30: v_fma_f32 v121, v124, v121, v57
  5a38: v_sub_f32_e32 v131, 1.0, v121
  5a3c: v_mul_legacy_f32_e32 v121, v123, v121
  5a40: v_mul_legacy_f32_e32 v122, v127, v131
  5a44: v_mul_legacy_f32_e32 v122, v122, v130
  5a48: v_fma_f32 v130, v119, s3, 0xc02784cb                 ; 0xc02784cb=-2.61748f
  5a54: s_mov_b32 s3, 0x4090924f                             ; 0x4090924f=4.51786f
  5a5c: v_fmaak_f32 v130, v130, v119, 0x403168f1             ; 0x403168f1=2.77203f
  5a64: v_fmaak_f32 v130, v130, v119, 0xbe4fa051             ; 0xbe4fa051=-0.20276f
  5a6c: v_mul_legacy_f32_e32 v119, 0xbfbacd9f, v119          ; 0xbfbacd9f=-1.4594f
  5a74: v_mul_legacy_f32_e32 v119, v119, v130
  5a78: v_fma_f32 v130, v155, s3, 0xc15b4140                 ; 0xc15b4140=-13.70343f
  5a84: v_mul_legacy_f32_e32 v119, v119, v155
  5a88: v_fmaak_f32 v130, v130, v155, 0x417e370d             ; 0x417e370d=15.88844f
  5a90: v_fmaak_f32 v130, v130, v155, 0xc111d1a2             ; 0xc111d1a2=-9.11368f
  5a98: v_fmaak_f32 v130, v130, v155, 0x404615a0             ; 0x404615a0=3.09507f
  5aa0: v_fma_f32 v119, v119, v130, 1.0
  5aa8: v_rcp_f32_e32 v119, v119
  5aac: v_add_f32_e32 v130, -1.0, v119
  5ab0: v_fma_f32 v119, v130, v57, 1.0
  5ab8: v_fma_f32 v137, v130, v106, 1.0
  5ac0: v_fmac_f32_e32 v122, v121, v119
  5ac4: v_sub_f32_e32 v121, v69, v56
  5ac8: v_mul_legacy_f32_e32 v119, v160, v136
  5acc: v_fma_f32 v121, v124, v121, v56
  5ad4: v_mul_legacy_f32_e32 v119, v119, v122
  5ad8: v_sub_f32_e32 v143, 1.0, v121
  5adc: v_mul_legacy_f32_e32 v121, v123, v121
  5ae0: v_fmac_f32_e32 v119, v120, v137
  5ae4: v_mul_legacy_f32_e32 v120, v158, v136
  5ae8: v_mul_legacy_f32_e32 v122, v127, v143
  5aec: v_mul_legacy_f32_e32 v122, v122, v129
  5af0: v_fma_f32 v129, v130, v56, 1.0
  5af8: v_fmac_f32_e32 v122, v121, v129
  5afc: v_mul_legacy_f32_e32 v121, v135, v151
  5b00: v_mul_legacy_f32_e32 v129, v150, v136
  5b04: v_mul_legacy_f32_e32 v120, v120, v122
  5b08: v_fmac_f32_e32 v120, v121, v137
  5b0c: v_mul_f32_e32 v121, v126, v143
  5b10: v_mul_legacy_f32_e32 v122, v136, v121
  5b14: v_mul_f32_e32 v121, v91, v143
  5b18: v_sub_f32_e32 v143, v69, v32
  5b1c: v_mul_legacy_f32_e32 v121, v136, v121
  5b20: v_fma_f32 v124, v124, v143, v32
  5b28: v_sub_f32_e32 v143, 1.0, v124
  5b2c: v_mul_legacy_f32_e32 v123, v123, v124
  5b30: v_fma_f32 v124, v130, v32, 1.0
  5b38: v_mul_legacy_f32_e32 v127, v127, v143
  5b3c: v_mul_legacy_f32_e32 v127, v127, v128
  5b40: v_fmac_f32_e32 v127, v123, v124
  5b44: v_mul_legacy_f32_e32 v124, v135, v148
  5b48: v_mul_legacy_f32_e32 v123, v129, v127
  5b4c: v_fmac_f32_e32 v123, v124, v137
  5b50: v_mul_f32_e32 v124, v126, v143
  5b54: v_mul_f32_e32 v126, v126, v131
  5b58: v_mul_legacy_f32_e32 v127, v136, v124
  5b5c: v_mul_f32_e32 v124, v90, v143
  5b60: v_mul_legacy_f32_e32 v128, v136, v126
  5b64: v_mul_f32_e32 v126, v92, v131
  5b68: v_mul_legacy_f32_e32 v124, v136, v124
  5b6c: v_mul_legacy_f32_e32 v126, v136, v126
  5b70: s_and_saveexec_b32 s3, s0
  5b74: s_cbranch_execz 0xae                                 ; -> L_5e30
  5b78: v_fma_f32 v129, -v145, v145, 1.0
  5b80: s_load_dwordx8 s[16:23], s[8:9], 0x10e0
  5b88: v_mov_b32_e32 v130, 0
  5b8c: v_mov_b32_e32 v136, 1.0
  5b90: s_movk_i32 s28, 0x92
  5b94: v_fma_f32 v129, 0xbf10b903, v129, 1.0                ; 0xbf10b903=-0.5653231f
  5ba0: s_mov_b32 s29, 0xc00000
  5ba8: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  5bb0: s_mov_b32 s31, 0
  5bb4: v_sub_f32_e32 v147, 1.0, v145
  5bb8: v_max_f32_e32 v129, 0, v129
  5bbc: s_mov_b32 s4, 0x3ca3d70a                             ; 0x3ca3d70a=0.02f
  5bc4: v_mul_legacy_f32_e32 v150, v146, v118
  5bc8: v_fma_f32 v146, -v146, v146, 1.0
  5bd0: v_mul_legacy_f32_e32 v148, v147, v147
  5bd4: v_sqrt_f32_e32 v143, v129
  5bd8: v_mul_legacy_f32_e32 v151, v118, v118
  5bdc: v_fma_f32 v155, -v118, v118, 1.0
  5be4: v_mul_legacy_f32_e32 v156, v144, v144
  5be8: v_mul_legacy_f32_e32 v148, v148, v148
  5bec: v_fmac_f32_e32 v146, v150, v150
  5bf0: v_add_f32_e32 v145, 0x3a83126f, v145                 ; 0x3a83126f=0.001f
  5bf8: v_fmac_f32_e32 v142, 0x40400000, v118                ; 0x40400000=3f
  5c00: v_fma_f32 v150, v156, v155, v151
  5c08: v_mul_legacy_f32_e32 v152, v148, v147
  5c0c: v_mul_legacy_f32_e32 v129, s51, v143
  5c10: v_sub_f32_e32 v143, 1.0, v143
  5c14: v_fma_f32 v147, -v148, v147, 1.0
  5c1c: v_mul_legacy_f32_e32 v148, v70, v70
  5c20: v_mul_legacy_f32_e32 v145, v145, v151
  5c24: v_mul_legacy_f32_e32 v135, 0x3eaaaaab, v129          ; 0x3eaaaaab=0.3333333f
  5c2c: v_mul_legacy_f32_e32 v149, v143, v143
  5c30: v_rcp_f32_e32 v146, v146
  5c34: v_fma_f32 v148, v148, v155, v151
  5c3c: v_fma_f32 v125, v125, v142, v145
  5c44: s_waitcnt lgkmcnt(0)
  5c48: image_sample_lz v[129:131], [v135,v130], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  5c54: image_sample_lz v[135:137], [v135,v136], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  5c60: v_mul_legacy_f32_e32 v149, v149, v149
  5c64: v_sqrt_f32_e32 v148, v148
  5c68: v_mul_legacy_f32_e32 v158, 0x3ea2f983, v144          ; 0x3ea2f983=0.3183099f
  5c70: v_mul_legacy_f32_e32 v143, v149, v143
  5c74: v_fma_f32 v149, 0x3f7ae148, v152, s4                 ; 0x3f7ae148=0.98f
  5c80: v_fmac_f32_e32 v152, 0x3ca45370, v147                ; 0x3ca45370=0.02005932f
  5c88: v_fmac_f32_e32 v147, 0xbca45370, v147                ; 0xbca45370=-0.02005932f
  5c90: v_sqrt_f32_e32 v150, v150
  5c94: v_fma_f32 v143, 0x3f7ae148, v143, s4                 ; 0x3f7ae148=0.98f
  5ca0: v_mul_legacy_f32_e32 v118, v118, v146
  5ca4: v_mul_legacy_f32_e32 v159, v147, v147
  5ca8: v_rcp_f32_e32 v125, v125
  5cac: v_fma_f32 v157, -v143, v152, 1.0
  5cb4: v_mul_legacy_f32_e32 v160, v143, v152
  5cb8: v_mul_legacy_f32_e32 v118, v118, v118
  5cbc: v_mul_legacy_f32_e32 v143, v143, v159
  5cc0: v_rcp_f32_e32 v157, v157
  5cc4: v_mul_legacy_f32_e32 v118, v118, v158
  5cc8: v_mul_legacy_f32_e32 v125, v145, v125
  5ccc: v_sqrt_f32_e32 v155, v160
  5cd0: v_fma_f32 v147, v143, v157, -v147
  5cd8: v_fmac_f32_e32 v152, v143, v157
  5cdc: v_mul_legacy_f32_e32 v142, v147, v155
  5ce0: s_waitcnt vmcnt(1)
  5ce4: v_fma_f32 v129, v129, 4.0, -2.0
  5cec: s_waitcnt vmcnt(0)
  5cf0: v_fma_f32 v135, v135, 4.0, -2.0
  5cf8: v_fma_f32 v130, v130, 4.0, -2.0
  5d00: v_fma_f32 v136, v136, 4.0, -2.0
  5d08: v_fma_f32 v131, v131, 4.0, -2.0
  5d10: v_fmac_f32_e32 v129, v135, v155
  5d14: v_fma_f32 v135, v137, 4.0, -2.0
  5d1c: v_fmac_f32_e32 v130, v136, v155
  5d20: v_mul_legacy_f32_e32 v136, v148, v144
  5d24: v_fma_f32 v129, v142, v129, v152
  5d2c: v_fmac_f32_e32 v131, v135, v155
  5d30: v_fma_f32 v130, v142, v130, v152
  5d38: v_fmac_f32_e32 v136, v150, v70
  5d3c: v_mul_legacy_f32_e32 v135, 0x4017b921, v129          ; 0x4017b921=2.370674f
  5d44: v_mul_legacy_f32_e32 v137, 0xbf038df8, v129          ; 0xbf038df8=-0.513885f
  5d4c: v_mul_legacy_f32_e32 v129, 0x3bad9c86, v129          ; 0x3bad9c86=0.0052982f
  5d54: v_fmac_f32_e32 v152, v142, v131
  5d58: v_fmac_f32_e32 v135, 0xbf66690e, v130                ; 0xbf66690e=-0.9000405f
  5d60: v_fmac_f32_e32 v137, 0x3fb67059, v130                ; 0x3fb67059=1.425304f
  5d68: v_fmac_f32_e32 v129, 0xbc70c2e1, v130                ; 0xbc70c2e1=-0.0146949f
  5d70: v_rcp_f32_e64 v130, v136 div:2
  5d78: v_fmac_f32_e64 v135, 0xbef0f6ea, v152 clamp          ; 0xbef0f6ea=-0.4706338f
  5d84: v_fmac_f32_e64 v137, 0x3db56a2a, v152 clamp          ; 0x3db56a2a=0.0885814f
  5d90: v_fmac_f32_e64 v129, 0x3f8133ea, v152 clamp          ; 0x3f8133ea=1.009397f
  5d9c: v_sub_f32_e32 v131, v135, v149
  5da0: v_sub_f32_e32 v135, v137, v149
  5da4: v_sub_f32_e32 v129, v129, v149
  5da8: v_mul_legacy_f32_e32 v118, v118, v130
  5dac: v_fma_f32 v130, v131, v67, v149
  5db4: v_fma_f32 v131, v135, v67, v149
  5dbc: v_fma_f32 v129, v129, v67, v149
  5dc4: v_mul_legacy_f32_e32 v118, v118, v125
  5dc8: v_mul_legacy_f32_e32 v125, v130, v68
  5dcc: v_mul_legacy_f32_e32 v135, v131, v68
  5dd0: v_mul_legacy_f32_e32 v136, v129, v68
  5dd4: v_mul_legacy_f32_e32 v137, v118, v154
  5dd8: v_fma_f32 v130, -v130, v68, 1.0
  5de0: v_fma_f32 v131, -v131, v68, 1.0
  5de8: v_mul_legacy_f32_e32 v135, v135, v153
  5dec: v_fma_f32 v129, -v129, v68, 1.0
  5df4: v_mul_legacy_f32_e32 v136, v137, v136
  5df8: v_mul_legacy_f32_e32 v119, v130, v119
  5dfc: v_mul_legacy_f32_e32 v125, v125, v132
  5e00: v_mul_legacy_f32_e32 v135, v135, v118
  5e04: v_mul_legacy_f32_e32 v128, v130, v128
  5e08: v_fmac_f32_e32 v136, v129, v123
  5e0c: v_mul_legacy_f32_e32 v122, v131, v122
  5e10: v_mul_legacy_f32_e32 v127, v129, v127
  5e14: v_fmac_f32_e32 v135, v131, v120
  5e18: v_mul_legacy_f32_e32 v126, v130, v126
  5e1c: v_mul_legacy_f32_e32 v121, v131, v121
  5e20: v_mul_legacy_f32_e32 v124, v129, v124
  5e24: v_fmac_f32_e32 v119, v125, v118
  5e28: v_mov_b32_e32 v123, v136
  5e2c: v_mov_b32_e32 v120, v135
L_5e30:
  5e30: s_mov_b32 exec_lo, s3
  5e34: v_mul_legacy_f32_e32 v118, v140, v133
  5e38: v_mul_legacy_f32_e32 v125, v139, v133
  5e3c: v_mul_legacy_f32_e32 v129, v141, v133
  5e40: v_fmac_f32_e32 v99, v126, v138
  5e44: v_fmac_f32_e32 v98, v121, v138
  5e48: v_fmac_f32_e32 v111, v118, v128
  5e4c: v_fmac_f32_e32 v110, v125, v122
  5e50: v_fmac_f32_e32 v109, v129, v127
  5e54: v_fmac_f32_e32 v97, v124, v138
  5e58: v_fmac_f32_e32 v116, v119, v134
  5e5c: v_fmac_f32_e32 v115, v120, v134
  5e60: v_fmac_f32_e32 v114, v123, v134
  5e64: s_nop 0
L_5e68:
  5e68: s_mov_b32 exec_lo, s65
  5e6c: s_xor_b32 s3, s64, s63
  5e70: s_cmp_eq_u32 s63, s64
  5e74: s_cbranch_scc0 -3494                                 ; -> L_27e0
L_5e78:
  5e78: s_cmp_gt_u32 s61, s60
  5e7c: s_cbranch_scc0 -3530                                 ; -> L_2758
  5e80: s_branch 5                                           ; -> L_5e98
L_5e84:
  5e84: v_mov_b32_e32 v98, v97
  5e88: v_mov_b32_e32 v99, v97
  5e8c: v_mov_b32_e32 v114, v97
  5e90: v_mov_b32_e32 v115, v97
  5e94: v_mov_b32_e32 v116, v97
L_5e98:
  5e98: s_mov_b32 exec_lo, s50
  5e9c: s_load_dwordx8 s[16:23], s[8:9], 0x1080
  5ea4: s_movk_i32 s28, 0x92
  5ea8: s_mov_b32 s29, 0xc00000
  5eb0: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  5eb8: s_mov_b32 s31, 0
  5ebc: v_add_f32_e64 v30, 0x3e4ccccd, v26 clamp             ; 0x3e4ccccd=0.2f
  5ec8: v_sub_f32_e32 v52, v69, v57
  5ecc: v_sub_f32_e32 v55, v69, v56
  5ed0: v_sub_f32_e32 v60, v69, v32
  5ed4: v_mov_b32_e32 v37, 1.0
  5ed8: v_mul_legacy_f32_e32 v27, v30, v111
  5edc: v_mul_legacy_f32_e32 v28, v30, v110
  5ee0: v_mul_legacy_f32_e32 v29, v30, v109
  5ee4: v_mul_legacy_f32_e32 v35, v30, v116
  5ee8: v_mul_legacy_f32_e32 v31, v30, v115
  5eec: v_mul_legacy_f32_e32 v30, v30, v114
  5ef0: s_waitcnt lgkmcnt(0)
  5ef4: image_sample_lz v[41:43], [v74,v13], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  5f00: s_waitcnt vmcnt(0)
  5f04: v_rcp_f32_e32 v38, v42
  5f08: v_mul_legacy_f32_e32 v54, v42, v57
  5f0c: v_mul_legacy_f32_e32 v51, v42, v56
  5f10: v_mul_legacy_f32_e32 v42, v42, v32
  5f14: v_fmac_f32_e32 v54, v41, v52
  5f18: v_fmac_f32_e32 v51, v41, v55
  5f1c: v_fmac_f32_e32 v42, v41, v60
  5f20: v_mov_b32_e32 v52, v37
  5f24: v_add_f32_e32 v61, -1.0, v38
  5f28: v_mov_b32_e32 v38, v37
  5f2c: v_fma_f32 v55, v61, v57, 1.0
  5f34: v_fma_f32 v41, v61, v56, 1.0
  5f3c: v_fma_f32 v32, v61, v32, 1.0
  5f44: s_and_saveexec_b32 s2, s0
  5f48: s_cbranch_execz 0x80                                 ; -> L_614c
  5f4c: s_load_dwordx8 s[16:23], s[8:9], 0x1300
  5f54: v_mov_b32_e32 v52, 0
  5f58: v_mov_b32_e32 v57, 1.0
  5f5c: s_mov_b32 s3, 0x3ca3d70a                             ; 0x3ca3d70a=0.02f
  5f64: s_waitcnt lgkmcnt(0)
  5f68: image_sample_lz v[37:38], [v70,v52], s[16:23], s[28:31] dmask:0x3 dim:SQ_RSRC_IMG_2D
  5f74: v_nop
  5f78: s_load_dwordx8 s[16:23], s[8:9], 0x10e0
  5f80: s_waitcnt vmcnt(0)
  5f84: v_fma_f32 v38, -v38, v38, 1.0
  5f8c: v_sub_f32_e32 v66, 1.0, v37
  5f90: v_fma_f32 v38, 0xbf10b903, v38, 1.0                  ; 0xbf10b903=-0.5653231f
  5f9c: v_fmac_f32_e32 v37, 0x3ca45370, v66                  ; 0x3ca45370=0.02005932f
  5fa4: v_max_f32_e32 v38, 0, v38
  5fa8: v_sqrt_f32_e32 v38, v38
  5fac: v_mul_legacy_f32_e32 v56, s51, v38
  5fb0: v_sub_f32_e32 v38, 1.0, v38
  5fb4: v_mul_legacy_f32_e32 v56, 0x3eaaaaab, v56            ; 0x3eaaaaab=0.3333333f
  5fbc: s_waitcnt lgkmcnt(0)
  5fc0: image_sample_lz v[60:62], [v56,v52], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  5fcc: image_sample_lz v[63:65], [v56,v57], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  5fd8: v_nop
  5fdc: s_load_dwordx8 s[16:23], s[8:9], 0x1080
  5fe4: s_waitcnt lgkmcnt(0)
  5fe8: image_sample_lz v[56:57], [v70,v52], s[16:23], s[28:31] dmask:0x3 dim:SQ_RSRC_IMG_2D
  5ff4: v_mul_legacy_f32_e32 v52, v38, v38
  5ff8: v_mul_legacy_f32_e32 v52, v52, v52
  5ffc: v_mul_legacy_f32_e32 v38, v52, v38
  6000: v_sub_f32_e32 v52, 1.0, v37
  6004: v_fma_f32 v38, 0x3f7ae148, v38, s3                   ; 0x3f7ae148=0.98f
  6010: v_mul_legacy_f32_e32 v69, v52, v52
  6014: v_fma_f32 v66, -v38, v37, 1.0
  601c: v_mul_legacy_f32_e32 v70, v38, v37
  6020: v_mul_legacy_f32_e32 v38, v38, v69
  6024: v_rcp_f32_e32 v66, v66
  6028: v_sqrt_f32_e32 v69, v70
  602c: v_fma_f32 v52, v38, v66, -v52
  6034: v_fmac_f32_e32 v37, v38, v66
  6038: v_mul_legacy_f32_e32 v38, v52, v69
  603c: s_waitcnt vmcnt(2)
  6040: v_fma_f32 v60, v60, 4.0, -2.0
  6048: s_waitcnt vmcnt(1)
  604c: v_fma_f32 v63, v63, 4.0, -2.0
  6054: v_fma_f32 v52, v61, 4.0, -2.0
  605c: v_fma_f32 v61, v64, 4.0, -2.0
  6064: v_fma_f32 v62, v62, 4.0, -2.0
  606c: v_fmac_f32_e32 v60, v63, v69
  6070: v_fma_f32 v63, v65, 4.0, -2.0
  6078: v_fmac_f32_e32 v52, v61, v69
  607c: v_fma_f32 v60, v38, v60, v37
  6084: v_fmac_f32_e32 v62, v63, v69
  6088: v_fma_f32 v52, v38, v52, v37
  6090: v_mul_legacy_f32_e32 v61, 0x4017b921, v60            ; 0x4017b921=2.370674f
  6098: v_mul_legacy_f32_e32 v63, 0xbf038df8, v60            ; 0xbf038df8=-0.513885f
  60a0: v_mul_legacy_f32_e32 v60, 0x3bad9c86, v60            ; 0x3bad9c86=0.0052982f
  60a8: v_fmac_f32_e32 v37, v38, v62
  60ac: v_fmac_f32_e32 v61, 0xbf66690e, v52                  ; 0xbf66690e=-0.9000405f
  60b4: v_fmac_f32_e32 v63, 0x3fb67059, v52                  ; 0x3fb67059=1.425304f
  60bc: v_fmac_f32_e32 v60, 0xbc70c2e1, v52                  ; 0xbc70c2e1=-0.0146949f
  60c4: v_fmac_f32_e64 v61, 0xbef0f6ea, v37 clamp            ; 0xbef0f6ea=-0.4706338f
  60d0: v_fmac_f32_e64 v63, 0x3db56a2a, v37 clamp            ; 0x3db56a2a=0.0885814f
  60dc: v_fmac_f32_e64 v60, 0x3f8133ea, v37 clamp            ; 0x3f8133ea=1.009397f
  60e8: s_waitcnt vmcnt(0)
  60ec: v_mul_legacy_f32_e32 v37, 0x3ca3d70a, v57            ; 0x3ca3d70a=0.02f
  60f4: v_fmac_f32_e32 v61, 0xbca3d70a, v57                  ; 0xbca3d70a=-0.02f
  60fc: v_fmac_f32_e32 v63, 0xbca3d70a, v57                  ; 0xbca3d70a=-0.02f
  6104: v_fmac_f32_e32 v60, 0xbca3d70a, v57                  ; 0xbca3d70a=-0.02f
  610c: v_fmac_f32_e32 v37, 0x3f7ae148, v56                  ; 0x3f7ae148=0.98f
  6114: v_fmac_f32_e32 v61, 0xbf7ae148, v56                  ; 0xbf7ae148=-0.98f
  611c: v_fmac_f32_e32 v63, 0xbf7ae148, v56                  ; 0xbf7ae148=-0.98f
  6124: v_fmac_f32_e32 v60, 0xbf7ae148, v56                  ; 0xbf7ae148=-0.98f
  612c: v_fma_f32 v38, v61, v67, v37
  6134: v_fma_f32 v56, v63, v67, v37
  613c: v_fmac_f32_e32 v37, v60, v67
  6140: v_mul_legacy_f32_e32 v52, v38, v68
  6144: v_mul_legacy_f32_e32 v38, v56, v68
  6148: v_mul_legacy_f32_e32 v37, v37, v68
L_614c:
  614c: s_mov_b32 exec_lo, s2
  6150: s_load_dwordx4 s[24:27], s[10:11], 0x80
  6158: s_load_dwordx8 s[16:23], s[8:9], 0xfc0
  6160: s_movk_i32 s28, 0x92
  6164: s_mov_b32 s29, 0xc00000
  616c: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  6174: s_mov_b32 s31, 0
  6178: s_mov_b32 s12, exec_lo
  617c: s_waitcnt lgkmcnt(0)
  6180: s_buffer_load_dwordx2 s[2:3], s[24:27], 76
  6188: s_waitcnt lgkmcnt(0)
  618c: v_mul_legacy_f32_e32 v24, s2, v24
  6190: v_mul_legacy_f32_e32 v23, s3, v23
  6194: image_sample_lz v[60:62], [v24,v23], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  61a0: s_load_dwordx4 s[4:7], s[8:9], 0x2a0
  61a8: s_waitcnt lgkmcnt(0)
  61ac: v_nop
  61b0: s_buffer_load_dwordx2 s[28:29], s[4:7], null
  61b8: v_cmpx_eq_u32_e32 0, v59
  61bc: s_cbranch_execz 11                                   ; -> L_61ec
  61c0: s_load_dwordx8 s[16:23], s[8:9], 0x720
  61c8: s_movk_i32 s44, 0x92
  61cc: s_mov_b32 s45, 0xc00000
  61d4: s_brev_b32 s46, 40
  61d8: s_mov_b32 s47, 0
  61dc: s_waitcnt lgkmcnt(0)
  61e0: image_sample_lz v[63:65], [v24,v23], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_61ec:
  61ec: s_andn2_b32 exec_lo, s12, exec_lo
  61f0: s_cbranch_execz 11                                   ; -> L_6220
  61f4: s_load_dwordx8 s[16:23], s[8:9], 0x640
  61fc: s_movk_i32 s44, 0x92
  6200: s_mov_b32 s45, 0xc00000
  6208: s_brev_b32 s46, 40
  620c: s_mov_b32 s47, 0
  6210: s_waitcnt lgkmcnt(0)
  6214: image_sample_lz v[63:65], [v24,v23], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_6220:
  6220: s_mov_b32 exec_lo, s12
  6224: s_waitcnt vmcnt(0), lgkmcnt(0)
  6228: v_mul_f32_e32 v56, s28, v64
  622c: v_mul_f32_e32 v57, s28, v63
  6230: v_mul_legacy_f32_e32 v55, v55, v54
  6234: v_sub_f32_e32 v54, 1.0, v54
  6238: v_mul_f32_e32 v67, s28, v65
  623c: v_mul_legacy_f32_e32 v66, 0x3f372474, v56            ; 0x3f372474=0.7154f
  6244: v_mul_legacy_f32_e32 v41, v41, v51
  6248: v_sub_f32_e32 v51, 1.0, v51
  624c: v_sub_f32_e32 v68, 1.0, v42
  6250: v_mul_legacy_f32_e32 v54, v54, v43
  6254: v_fmac_f32_e32 v66, 0x3e59999a, v57                  ; 0x3e59999a=0.2125f
  625c: v_mul_legacy_f32_e32 v32, v32, v42
  6260: v_mul_legacy_f32_e32 v42, v51, v43
  6264: v_mul_legacy_f32_e32 v43, v68, v43
  6268: v_mul_legacy_f32_e32 v51, v54, v60
  626c: v_fmac_f32_e32 v66, 0x3d93a92a, v67                  ; 0x3d93a92a=0.0721f
  6274: v_mul_legacy_f32_e32 v42, v42, v61
  6278: v_mul_legacy_f32_e32 v61, v43, v62
  627c: v_fma_f32 v54, v63, -s28, v66
  6284: v_fma_f32 v60, v64, -s28, v66
  628c: v_fma_f32 v63, v65, -s28, v66
  6294: v_mul_legacy_f32_e32 v43, s28, v42
  6298: v_fmac_f32_e32 v57, v54, v39
  629c: v_fmac_f32_e32 v56, v60, v39
  62a0: v_fmac_f32_e32 v67, v63, v39
  62a4: v_mul_legacy_f32_e32 v54, s28, v51
  62a8: v_mul_legacy_f32_e32 v51, s28, v61
  62ac: v_mul_legacy_f32_e32 v42, v55, v57
  62b0: v_mul_legacy_f32_e32 v41, v41, v56
  62b4: v_mul_legacy_f32_e32 v32, v32, v67
  62b8: s_and_saveexec_b32 s0, s0
  62bc: s_cbranch_execz 59                                   ; -> L_63ac
  62c0: s_mov_b32 s2, exec_lo
  62c4: v_cmpx_eq_u32_e32 3, v59
  62c8: s_cbranch_execz 11                                   ; -> L_62f8
  62cc: s_load_dwordx8 s[16:23], s[8:9], 0x720
  62d4: s_movk_i32 s44, 0x92
  62d8: s_mov_b32 s45, 0xc00000
  62e0: s_brev_b32 s46, 40
  62e4: s_mov_b32 s47, 0
  62e8: s_waitcnt lgkmcnt(0)
  62ec: image_sample_lz v[55:57], [v24,v23], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_62f8:
  62f8: s_andn2_b32 exec_lo, s2, exec_lo
  62fc: s_cbranch_execz 11                                   ; -> L_632c
  6300: s_load_dwordx8 s[16:23], s[8:9], 0x640
  6308: s_movk_i32 s44, 0x92
  630c: s_mov_b32 s45, 0xc00000
  6314: s_brev_b32 s46, 40
  6318: s_mov_b32 s47, 0
  631c: s_waitcnt lgkmcnt(0)
  6320: image_sample_lz v[55:57], [v24,v23], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_632c:
  632c: s_mov_b32 exec_lo, s2
  6330: s_waitcnt vmcnt(0)
  6334: v_mul_f32_e32 v59, s28, v56
  6338: v_mul_f32_e32 v60, s28, v55
  633c: v_mul_f32_e32 v62, s28, v57
  6340: v_sub_f32_e32 v63, 1.0, v52
  6344: v_sub_f32_e32 v64, 1.0, v38
  6348: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  6350: v_sub_f32_e32 v65, 1.0, v37
  6354: v_mul_legacy_f32_e32 v42, v42, v63
  6358: v_mul_legacy_f32_e32 v41, v41, v64
  635c: v_fmac_f32_e32 v61, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  6364: v_mul_legacy_f32_e32 v32, v32, v65
  6368: v_mul_legacy_f32_e32 v54, v54, v63
  636c: v_mul_legacy_f32_e32 v43, v43, v64
  6370: v_mul_legacy_f32_e32 v51, v51, v65
  6374: v_fmac_f32_e32 v61, 0x3d93a92a, v62                  ; 0x3d93a92a=0.0721f
  637c: v_fma_f32 v55, v55, -s28, v61
  6384: v_fma_f32 v56, v56, -s28, v61
  638c: v_fma_f32 v57, v57, -s28, v61
  6394: v_fmac_f32_e32 v60, v55, v39
  6398: v_fmac_f32_e32 v59, v56, v39
  639c: v_fmac_f32_e32 v62, v57, v39
  63a0: v_fmac_f32_e32 v42, v60, v52
  63a4: v_fmac_f32_e32 v41, v59, v38
  63a8: v_fmac_f32_e32 v32, v62, v37
L_63ac:
  63ac: s_mov_b32 exec_lo, s0
  63b0: v_and_b32_e32 v15, 3, v15
  63b4: s_xor_b32 s12, s1, -1
  63b8: v_cmp_eq_u32_e32 vcc_lo, 1, v15
  63bc: v_cndmask_b32_e64 v15, 0, 1, vcc_lo
  63c4: s_and_saveexec_b32 s4, s12
  63c8: s_cbranch_execz 17                                   ; -> L_6410
  63cc: s_load_dwordx4 s[0:3], s[8:9], 0x540
  63d4: s_waitcnt lgkmcnt(0)
  63d8: buffer_load_dword v37, v6, s[0:3], 0 idxen offset:12
  63e0: v_nop
  63e4: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  63ec: s_waitcnt vmcnt(0)
  63f0: v_lshrrev_b32_e32 v37, 16, v37
  63f4: s_waitcnt lgkmcnt(0)
  63f8: buffer_load_dword v37, v37, s[0:3], 0 idxen offset:4
  6400: s_waitcnt vmcnt(0)
  6404: v_lshrrev_b32_e32 v37, 1, v37
  6408: v_and_or_b32 v15, v37, 1, v15
L_6410:
  6410: s_mov_b32 exec_lo, s4
  6414: s_mov_b32 s13, exec_lo
  6418: v_cmpx_ne_u32_e32 0, v15
  641c: s_cbranch_execz 43                                   ; -> L_64cc
  6420: s_load_dwordx4 s[16:19], s[8:9], 0x580
  6428: v_sub_f32_e64 v15, 1.0, v58 clamp
  6430: v_log_f32_e32 v15, v15
  6434: s_waitcnt lgkmcnt(0)
  6438: s_buffer_load_dwordx4 s[0:3], s[16:19], 0x90
  6440: s_buffer_load_dwordx4 s[4:7], s[16:19], 0xa4
  6448: s_waitcnt lgkmcnt(0)
  644c: v_rcp_f32_e32 v37, s0
  6450: v_mul_legacy_f32_e32 v15, s3, v15
  6454: s_buffer_load_dword s0, s[16:19], 24
  645c: v_sub_f32_e64 v38, s2, s1
  6464: v_sub_f32_e64 v52, s5, s4
  646c: s_buffer_load_dwordx4 s[16:19], s[16:19], null
  6474: v_exp_f32_e32 v15, v15
  6478: v_add_f32_e64 v19, s6, v19 clamp
  6480: v_mul_legacy_f32_e64 v37, v5, v37 clamp
  6488: v_fma_f32 v37, v38, v37, s1
  6490: v_fma_f32 v38, v52, v15, s4
  6498: v_mul_legacy_f32_e32 v19, v19, v37
  649c: v_mul_legacy_f32_e32 v15, v19, v38
  64a0: s_waitcnt lgkmcnt(0)
  64a4: v_mul_legacy_f32_e32 v15, s0, v15
  64a8: v_mul_legacy_f32_e32 v19, s16, v15
  64ac: v_mul_legacy_f32_e32 v37, s17, v15
  64b0: v_mul_legacy_f32_e32 v38, s18, v15
  64b4: v_fmac_f32_e32 v54, v19, v54
  64b8: v_fmac_f32_e32 v43, v37, v43
  64bc: v_fmac_f32_e32 v51, v38, v51
  64c0: v_fmac_f32_e32 v42, v19, v42
  64c4: v_fmac_f32_e32 v41, v37, v41
  64c8: v_fmac_f32_e32 v32, v38, v32
L_64cc:
  64cc: s_mov_b32 exec_lo, s13
  64d0: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  64d8: s_load_dwordx4 s[16:19], s[10:11], 64
  64e0: v_log_f32_e32 v15, v26
  64e4: v_add_f32_e64 v19, v26, 0.5 clamp
  64ec: v_mul_legacy_f32_e32 v26, v19, v54
  64f0: v_fmac_f32_e32 v27, v19, v54
  64f4: v_mul_legacy_f32_e32 v37, v19, v43
  64f8: v_fmac_f32_e32 v28, v19, v43
  64fc: v_mul_legacy_f32_e32 v15, 0x3fc00000, v15            ; 0x3fc00000=1.5f
  6504: v_mul_legacy_f32_e32 v38, v19, v51
  6508: v_fmac_f32_e32 v29, v19, v51
  650c: v_fmac_f32_e32 v27, v26, v107
  6510: v_fmac_f32_e32 v28, v37, v107
  6514: v_exp_f32_e32 v52, v15
  6518: v_fmac_f32_e32 v29, v38, v107
  651c: s_waitcnt lgkmcnt(0)
  6520: s_buffer_load_dwordx8 s[0:7], s[0:3], 0x1a0
  6528: s_buffer_load_dwordx4 s[24:27], s[16:19], null
  6530: v_add_f32_e64 v19, 0x3e800000, v52 clamp             ; 0x3e800000=0.25f
  653c: v_fmac_f32_e32 v35, v19, v42
  6540: v_fmac_f32_e32 v31, v19, v41
  6544: v_fmac_f32_e32 v30, v19, v32
  6548: s_waitcnt lgkmcnt(0)
  654c: v_mul_legacy_f32_e64 v15, s3, s27
  6554: s_mov_b32 null, 0
  6558: v_cmp_ge_f32_e64 s3, 0, v15
  6560: s_and_b32 vcc_lo, exec_lo, s3
  6564: s_cbranch_vccnz 0xae                                 ; -> L_6820
  6568: v_sub_f32_e32 v43, s1, v9
  656c: v_sub_f32_e32 v19, s0, v7
  6570: v_sub_f32_e32 v32, s2, v8
  6574: v_mul_legacy_f32_e32 v37, v43, v43
  6578: v_fmac_f32_e32 v37, v19, v19
  657c: v_fmac_f32_e32 v37, v32, v32
  6580: v_rsq_f32_e32 v38, v37
  6584: v_max_f32_e32 v37, 1.0, v37
  6588: v_rcp_f32_e32 v37, v37
  658c: v_mul_legacy_f32_e32 v26, v38, v43
  6590: v_mul_legacy_f32_e32 v41, v38, v19
  6594: v_mul_legacy_f32_e32 v38, v38, v32
  6598: v_mul_legacy_f32_e32 v42, v21, v26
  659c: v_mul_legacy_f32_e32 v32, v26, v53
  65a0: v_mul_legacy_f32_e64 v26, v26, -s5
  65a8: v_mul_legacy_f32_e32 v15, v15, v37
  65ac: v_fmac_f32_e32 v42, v22, v41
  65b0: v_fmac_f32_e32 v32, v41, v50
  65b4: v_fmac_f32_e64 v26, v41, -s4
  65bc: s_mov_b32 s4, exec_lo
  65c0: v_fmac_f32_e32 v42, v20, v38
  65c4: v_fmac_f32_e64 v32, v38, v49 clamp
  65cc: v_fmac_f32_e64 v26, v38, -s6 clamp
  65d4: v_max_f32_e64 v43, v42, v42 clamp
  65dc: v_fma_f32 v37, -v32, v32, 1.0
  65e4: v_mul_legacy_f32_e32 v26, v26, v26
  65e8: v_sub_f32_e64 v42, 1.0, v42 clamp
  65f0: v_mul_legacy_f32_e32 v19, v43, v43
  65f4: v_fma_f32 v52, -v43, v43, 1.0
  65fc: v_mul_legacy_f32_e32 v26, v26, v26
  6600: v_rcp_f32_e32 v51, v19
  6604: v_fma_f32 v19, 0xbee38e3a, v52, 1.0                  ; 0xbee38e3a=-0.4444445f
  6610: v_mul_legacy_f32_e32 v15, v26, v15
  6614: v_mul_legacy_f32_e32 v26, s48, v32
  6618: v_max_f32_e32 v19, 0, v19
  661c: v_fmac_f32_e32 v37, v26, v26
  6620: v_rcp_f32_e32 v54, v19
  6624: v_sub_f32_e32 v38, 1.0, v19
  6628: v_rcp_f32_e32 v26, v37
  662c: v_mul_legacy_f32_e64 v37, s48, s48
  6634: v_mul_legacy_f32_e32 v41, v37, v38
  6638: v_mul_legacy_f32_e32 v26, s48, v26
  663c: v_fma_f32 v38, v41, v54, 1.0
  6644: v_mul_legacy_f32_e32 v41, v37, v52
  6648: v_mul_legacy_f32_e32 v52, v40, v40
  664c: v_fma_f32 v54, -v40, v40, 1.0
  6654: v_sqrt_f32_e32 v38, v38
  6658: v_fma_f32 v41, v41, v51, 1.0
  6660: v_mul_legacy_f32_e32 v37, v37, v54
  6664: v_rcp_f32_e32 v52, v52
  6668: v_add_f32_e32 v38, 1.0, v38
  666c: v_sqrt_f32_e32 v41, v41
  6670: v_fma_f32 v37, v37, v52, 1.0
  6678: v_mul_legacy_f32_e32 v52, v42, v42
  667c: v_mul_legacy_f32_e32 v42, 0x3f75c28f, v42            ; 0x3f75c28f=0.96f
  6684: v_rcp_f32_e64 v38, v38 mul:2
  668c: v_mul_legacy_f32_e32 v52, v52, v52
  6690: v_add_f32_e32 v41, 1.0, v41
  6694: v_sqrt_f32_e32 v37, v37
  6698: v_fma_f32 v42, -v52, v42, 0x3f75c28f                 ; 0x3f75c28f=0.96f
  66a4: v_sub_f32_e32 v52, 1.0, v40
  66a8: v_mul_f32_e32 v26, v26, v38
  66ac: v_mul_legacy_f32_e32 v38, 0x3ea2f983, v48            ; 0x3ea2f983=0.3183099f
  66b4: v_rcp_f32_e64 v41, v41 mul:2
  66bc: v_mul_legacy_f32_e32 v54, v52, v52
  66c0: v_mul_legacy_f32_e32 v52, 0x3f75c28f, v52            ; 0x3f75c28f=0.96f
  66c8: v_add_f32_e32 v37, 1.0, v37
  66cc: v_mul_f32_e32 v26, v26, v26
  66d0: v_rcp_f32_e32 v51, v40
  66d4: v_mul_legacy_f32_e32 v54, v54, v54
  66d8: v_rcp_f32_e64 v37, v37 mul:2
  66e0: v_fma_f32 v52, -v54, v52, 0x3f75c28f                 ; 0x3f75c28f=0.96f
  66ec: v_mul_legacy_f32_e32 v38, v38, v52
  66f0: v_mul_legacy_f32_e32 v43, v38, v43
  66f4: v_mul_legacy_f32_e32 v43, v43, v42
  66f8: v_mul_legacy_f32_e32 v26, v43, v26
  66fc: v_mul_legacy_f32_e32 v26, v26, v41
  6700: v_mul_legacy_f32_e32 v26, v26, v37
  6704: v_mov_b32_e32 v37, 0
  6708: v_mul_legacy_f32_e32 v26, v26, v51
  670c: v_mov_b32_e32 v38, v37
  6710: v_mov_b32_e32 v41, v37
  6714: v_cmpx_ne_u32_e32 0, v12
  6718: s_cbranch_execz 55                                   ; -> L_67f8
  671c: v_sub_f32_e32 v32, 1.0, v32
  6720: v_sqrt_f32_e32 v19, v19
  6724: v_lshlrev_b32_e32 v37, 5, v12
  6728: s_movk_i32 s40, 0x92
  672c: s_mov_b32 s41, 0xc00000
  6734: v_mul_legacy_f32_e64 v32, v32, v14 clamp
  673c: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  6744: s_mov_b32 s43, 0
  6748: s_mov_b32 s5, exec_lo
  674c: s_mov_b32 s6, exec_lo
L_6750:
  6750: v_readfirstlane_b32 s10, v37
  6754: v_cmpx_eq_u32_e32 s10, v37
  6758: s_load_dwordx8 s[16:23], s[14:15], s10
  6760: s_waitcnt lgkmcnt(0)
  6764: s_nop 0
  6768: s_nop 0
  676c: s_nop 0
  6770: image_sample_lz v[41:43], [v11,v32], s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_2D
  677c: s_andn2_wrexec_b32 s6, s6
  6780: s_cbranch_execnz -13                                 ; -> L_6750
  6784: s_mov_b32 exec_lo, s5
  6788: v_fma_f32 v32, -v10, v10, 1.0 clamp
  6790: v_mov_b32_e32 v51, 0x40400000                        ; 0x40400000=3f
  6798: v_sqrt_f32_e32 v32, v32
  679c: v_sub_f32_e32 v37, 1.0, v32
  67a0: v_sub_f32_e32 v38, v40, v32
  67a4: v_sub_f32_e32 v19, v19, v32
  67a8: v_rcp_f32_e32 v37, v37
  67ac: v_mul_legacy_f32_e64 v32, v38, v37 clamp
  67b4: v_mul_legacy_f32_e64 v19, v19, v37 clamp
  67bc: v_mac_f32_e32 v51, -2.0, v32
  67c0: v_mul_legacy_f32_e32 v32, v32, v32
  67c4: v_fma_f32 v37, v19, -2.0, 0x40400000                 ; 0x40400000=3f
  67d0: v_mul_legacy_f32_e32 v19, v19, v19
  67d4: v_mul_legacy_f32_e32 v32, v32, v51
  67d8: v_mul_legacy_f32_e32 v19, v19, v37
  67dc: s_waitcnt vmcnt(0)
  67e0: v_mul_legacy_f32_e32 v37, v32, v41
  67e4: v_mul_legacy_f32_e32 v38, v32, v42
  67e8: v_mul_legacy_f32_e32 v32, v32, v43
  67ec: v_mul_legacy_f32_e32 v41, v37, v19
  67f0: v_mul_legacy_f32_e32 v38, v38, v19
  67f4: v_mul_legacy_f32_e32 v37, v32, v19
L_67f8:
  67f8: s_mov_b32 exec_lo, s4
  67fc: v_mul_legacy_f32_e32 v32, s25, v15
  6800: v_mul_legacy_f32_e32 v19, s24, v15
  6804: v_mul_legacy_f32_e32 v15, s26, v15
  6808: v_mul_legacy_f32_e32 v32, v32, v26
  680c: v_mul_legacy_f32_e32 v42, v19, v26
  6810: v_mul_legacy_f32_e32 v15, v15, v26
  6814: v_fmac_f32_e32 v31, v32, v38
  6818: v_fmac_f32_e32 v35, v42, v41
  681c: v_fmac_f32_e32 v30, v15, v37
L_6820:
  6820: v_cmp_le_f32_e64 s0, s7, 0
  6828: s_and_b32 vcc_lo, exec_lo, s0
  682c: s_cbranch_vccnz 0xb9                                 ; -> L_6b14
  6830: v_mul_legacy_f32_e32 v15, v9, v9
  6834: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  683c: v_sub_f32_e32 v37, 1.0, v40
  6840: v_mul_legacy_f32_e64 v32, s48, s48
  6848: s_mov_b32 s10, exec_lo
  684c: v_fmac_f32_e32 v15, v7, v7
  6850: v_mul_legacy_f32_e32 v42, v37, v37
  6854: v_fmac_f32_e32 v15, v8, v8
  6858: v_rsq_f32_e32 v38, v15
  685c: v_sqrt_f32_e32 v15, v15
  6860: s_waitcnt lgkmcnt(0)
  6864: s_buffer_load_dwordx4 s[0:3], s[0:3], 0x1c0
  686c: v_mul_legacy_f32_e32 v43, v9, v38
  6870: v_mul_legacy_f32_e32 v26, v7, v38
  6874: v_mul_legacy_f32_e32 v19, v8, v38
  6878: v_mul_legacy_f32_e32 v8, v40, v40
  687c: v_mul_legacy_f32_e32 v9, 0x3f75c28f, v37             ; 0x3f75c28f=0.96f
  6884: v_mul_legacy_f32_e32 v7, v21, v43
  6888: v_fma_f32 v38, -v40, v40, 1.0
  6890: v_rcp_f32_e32 v41, v8
  6894: v_mul_legacy_f32_e32 v8, v43, v53
  6898: v_fma_f32 v21, v22, -v26, -v7
  68a0: v_mul_legacy_f32_e32 v38, v32, v38
  68a4: v_fma_f32 v8, -v26, v50, -v8
  68ac: v_fmac_f32_e64 v21, -v20, v19
  68b4: v_mul_legacy_f32_e32 v26, v42, v42
  68b8: v_mul_legacy_f32_e32 v42, 0x3ea2f983, v48            ; 0x3ea2f983=0.3183099f
  68c0: v_fma_f32 v38, v38, v41, 1.0
  68c8: v_fmac_f32_e64 v8, -v19, v49 clamp
  68d0: v_max_f32_e64 v20, v21, v21 clamp
  68d8: v_fma_f32 v9, -v26, v9, 0x3f75c28f                   ; 0x3f75c28f=0.96f
  68e4: v_sub_f32_e64 v21, 1.0, v21 clamp
  68ec: s_waitcnt lgkmcnt(0)
  68f0: v_subrev_f32_e32 v15, s0, v15
  68f4: v_mul_legacy_f32_e32 v41, s48, v8
  68f8: v_fma_f32 v22, -v20, v20, 1.0
  6900: v_mul_legacy_f32_e32 v19, v20, v20
  6904: v_mul_legacy_f32_e32 v9, v42, v9
  6908: v_fma_f32 v7, 0xbee38e3a, v22, 1.0                   ; 0xbee38e3a=-0.4444445f
  6914: v_rcp_f32_e32 v19, v19
  6918: v_mul_legacy_f32_e32 v22, v32, v22
  691c: v_mul_legacy_f32_e32 v9, v9, v20
  6920: v_max_f32_e32 v7, 0, v7
  6924: v_sub_f32_e32 v43, 1.0, v7
  6928: v_rcp_f32_e32 v37, v7
  692c: v_fma_f32 v19, v22, v19, 1.0
  6934: v_mul_legacy_f32_e32 v43, v32, v43
  6938: v_sqrt_f32_e32 v32, v38
  693c: v_mul_legacy_f32_e32 v38, v21, v21
  6940: v_mul_legacy_f32_e32 v21, 0x3f75c28f, v21            ; 0x3f75c28f=0.96f
  6948: v_fma_f32 v26, v43, v37, 1.0
  6950: v_fma_f32 v43, -v8, v8, 1.0
  6958: v_sub_f32_e64 v37, s1, s0
  6960: v_sqrt_f32_e32 v19, v19
  6964: v_fmac_f32_e32 v43, v41, v41
  6968: v_sqrt_f32_e32 v26, v26
  696c: v_rcp_f32_e32 v41, v43
  6970: v_add_f32_e32 v19, 1.0, v19
  6974: v_add_f32_e32 v22, 1.0, v26
  6978: v_rcp_f32_e32 v37, v37
  697c: v_mul_legacy_f32_e32 v26, v38, v38
  6980: v_rcp_f32_e64 v22, v22 mul:2
  6988: v_fma_f32 v20, -v26, v21, 0x3f75c28f                 ; 0x3f75c28f=0.96f
  6994: v_mul_legacy_f32_e32 v21, s48, v41
  6998: v_add_f32_e32 v26, 1.0, v32
  699c: s_mov_b32 null, 0
  69a0: v_readfirstlane_b32 s1, v37
  69a4: v_mul_legacy_f32_e32 v43, v9, v20
  69a8: v_rcp_f32_e64 v19, v19 mul:2
  69b0: v_mul_f32_e32 v21, v21, v22
  69b4: s_and_b32 s4, s1, 0x7fffffff
  69bc: v_cmp_class_f32_e64 vcc_lo, s1, 0x204
  69c8: v_mov_b32_e32 v32, s4
  69cc: v_rcp_f32_e64 v22, v26 mul:2
  69d4: v_mul_f32_e32 v21, v21, v21
  69d8: v_sub_f32_e64 v26, s3, s2
  69e0: v_cndmask_b32_e32 v20, s1, v32, vcc_lo
  69e4: v_mov_b32_e32 v32, s2
  69e8: v_mul_legacy_f32_e32 v9, v43, v21
  69ec: v_rcp_f32_e32 v21, v40
  69f0: v_mul_legacy_f32_e64 v15, v20, v15 clamp
  69f8: v_mul_legacy_f32_e32 v9, v9, v19
  69fc: v_mov_b32_e32 v19, 0
  6a00: v_fmac_f32_e32 v32, v26, v15
  6a04: v_mul_legacy_f32_e32 v15, v9, v22
  6a08: v_mov_b32_e32 v20, v19
  6a0c: v_mul_legacy_f32_e32 v9, s7, v32
  6a10: v_mul_legacy_f32_e32 v15, v15, v21
  6a14: v_mov_b32_e32 v21, v19
  6a18: v_cmpx_ne_u32_e32 0, v12
  6a1c: s_cbranch_execz 56                                   ; -> L_6b00
  6a20: v_sub_f32_e32 v8, 1.0, v8
  6a24: v_sqrt_f32_e32 v7, v7
  6a28: v_lshlrev_b32_e32 v12, 5, v12
  6a2c: s_movk_i32 s24, 0x92
  6a30: s_mov_b32 s25, 0xc00000
  6a38: v_mul_legacy_f32_e64 v8, v8, v14 clamp
  6a40: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  6a48: s_mov_b32 s27, 0
  6a4c: s_mov_b32 s11, exec_lo
  6a50: s_mov_b32 s13, exec_lo
  6a54: s_nop 0
L_6a58:
  6a58: v_readfirstlane_b32 s0, v12
  6a5c: v_cmpx_eq_u32_e32 s0, v12
  6a60: s_load_dwordx8 s[0:7], s[14:15], s0
  6a68: s_waitcnt lgkmcnt(0)
  6a6c: s_nop 0
  6a70: s_nop 0
  6a74: s_nop 0
  6a78: image_sample_lz v[19:21], [v11,v8], s[0:7], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  6a84: s_andn2_wrexec_b32 s13, s13
  6a88: s_cbranch_execnz -13                                 ; -> L_6a58
  6a8c: s_mov_b32 exec_lo, s11
  6a90: v_fma_f32 v8, -v10, v10, 1.0 clamp
  6a98: v_mov_b32_e32 v12, 0x40400000                        ; 0x40400000=3f
  6aa0: v_sqrt_f32_e32 v14, v8
  6aa4: v_sub_f32_e32 v10, 1.0, v14
  6aa8: v_sub_f32_e32 v11, v40, v14
  6aac: v_sub_f32_e32 v7, v7, v14
  6ab0: v_rcp_f32_e32 v10, v10
  6ab4: v_mul_legacy_f32_e64 v11, v11, v10 clamp
  6abc: v_mul_legacy_f32_e64 v7, v7, v10 clamp
  6ac4: v_mac_f32_e32 v12, -2.0, v11
  6ac8: v_mul_legacy_f32_e32 v11, v11, v11
  6acc: v_fma_f32 v10, v7, -2.0, 0x40400000                  ; 0x40400000=3f
  6ad8: v_mul_legacy_f32_e32 v7, v7, v7
  6adc: v_mul_legacy_f32_e32 v14, v11, v12
  6ae0: v_mul_legacy_f32_e32 v7, v7, v10
  6ae4: s_waitcnt vmcnt(0)
  6ae8: v_mul_legacy_f32_e32 v22, v14, v20
  6aec: v_mul_legacy_f32_e32 v10, v14, v19
  6af0: v_mul_legacy_f32_e32 v8, v14, v21
  6af4: v_mul_legacy_f32_e32 v20, v22, v7
  6af8: v_mul_legacy_f32_e32 v21, v10, v7
  6afc: v_mul_legacy_f32_e32 v19, v8, v7
L_6b00:
  6b00: s_mov_b32 exec_lo, s10
  6b04: v_mul_legacy_f32_e32 v10, v15, v9
  6b08: v_fmac_f32_e32 v35, v10, v21
  6b0c: v_fmac_f32_e32 v31, v10, v20
  6b10: v_fmac_f32_e32 v30, v10, v19
L_6b14:
  6b14: s_load_dwordx4 s[0:3], s[8:9], 0x2c0
  6b1c: v_cmp_eq_u32_e32 vcc_lo, 6, v44
  6b20: s_waitcnt lgkmcnt(0)
  6b24: s_buffer_load_dword s14, s[0:3], 0x228
  6b2c: s_waitcnt lgkmcnt(0)
  6b30: s_mov_b32 null, 0
  6b34: v_cmp_le_f32_e64 s0, s14, 0
  6b3c: s_or_b32 s0, vcc_lo, s0
  6b40: s_xor_b32 s0, s0, -1
  6b44: s_and_saveexec_b32 s13, s0
  6b48: s_cbranch_execz 0x71                                 ; -> L_6d10
  6b4c: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  6b54: s_waitcnt lgkmcnt(0)
  6b58: s_buffer_load_dwordx2 s[10:11], s[0:3], 0x210
  6b60: s_load_dwordx8 s[0:7], s[8:9], 0x10c0
  6b68: s_waitcnt lgkmcnt(0)
  6b6c: v_cvt_f32_u32_e32 v7, s10
  6b70: v_cvt_f32_u32_e32 v8, s11
  6b74: v_mul_legacy_f32_e32 v7, v7, v24
  6b78: v_mul_legacy_f32_e32 v8, v8, v23
  6b7c: v_cvt_u32_f32_e32 v7, v7
  6b80: v_cvt_u32_f32_e32 v8, v8
  6b84: image_load v[19:21], v[7:8], s[0:7] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  6b8c: v_nop
  6b90: s_mov_b32 s4, exec_lo
  6b94: s_waitcnt vmcnt(0)
  6b98: v_fma_f32 v37, v20, 2.0, -1.0
  6ba0: v_fma_f32 v14, v19, 2.0, -1.0
  6ba8: v_fma_f32 v22, v21, 2.0, -1.0
  6bb0: v_mul_legacy_f32_e32 v11, v37, v37
  6bb4: v_fmac_f32_e32 v11, v14, v14
  6bb8: v_fmac_f32_e32 v11, v22, v22
  6bbc: v_sqrt_f32_e64 v7, v11 clamp
  6bc4: v_cmpx_gt_f32_e32 1.0, v7
  6bc8: s_cbranch_execz 81                                   ; -> L_6d10
  6bcc: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  6bd4: s_mov_b32 s5, 0xc0490fdb                             ; 0xc0490fdb=-3.141593f
  6bdc: v_rsq_f32_e32 v11, v11
  6be0: v_mul_legacy_f32_e32 v12, v11, v37
  6be4: v_fmac_f32_e64 v18, -v11, v37
  6bec: v_mul_legacy_f32_e32 v10, v11, v14
  6bf0: v_fmac_f32_e64 v17, -v11, v14
  6bf8: v_mul_legacy_f32_e32 v9, v11, v22
  6bfc: v_fmac_f32_e64 v16, -v11, v22
  6c04: v_fmac_f32_e32 v12, v18, v7
  6c08: s_waitcnt lgkmcnt(0)
  6c0c: s_buffer_load_dwordx4 s[0:3], s[0:3], 68
  6c14: v_fmac_f32_e32 v10, v17, v7
  6c18: v_max_f32_e32 v14, 0x3dcccccd, v13                   ; 0x3dcccccd=0.1f
  6c20: v_fmac_f32_e32 v9, v16, v7
  6c24: v_mul_legacy_f32_e32 v8, v12, v12
  6c28: s_waitcnt lgkmcnt(0)
  6c2c: s_mov_b32 s3, 0xbf32b8b7                             ; 0xbf32b8b7=-0.698131f
  6c34: v_fmac_f32_e32 v8, v10, v10
  6c38: v_fmac_f32_e32 v8, v9, v9
  6c3c: v_rsq_f32_e32 v19, v8
  6c40: v_sub_f32_e64 v15, s2, s1
  6c48: v_mul_legacy_f32_e32 v11, v12, v19
  6c4c: v_max_f32_e32 v12, 0x38d1b717, v7                    ; 0x38d1b717=0.0001f
  6c54: v_mul_legacy_f32_e32 v17, v10, v19
  6c58: v_mul_legacy_f32_e32 v8, v9, v19
  6c5c: v_sub_f32_e32 v9, v14, v7
  6c60: v_mul_legacy_f32_e32 v11, v11, v36
  6c64: v_rcp_f32_e32 v12, v12
  6c68: v_add_f32_e32 v7, v14, v7
  6c6c: v_mul_legacy_f32_e64 v10, 0x40490fdb, |v9|           ; 0x40490fdb=3.141593f
  6c78: v_fmac_f32_e32 v11, v17, v34
  6c7c: v_fma_f32 v7, 0x40490fdb, v7, -v10                   ; 0x40490fdb=3.141593f
  6c88: v_fmac_f32_e32 v11, v8, v33
  6c8c: v_rcp_f32_e32 v8, v15
  6c90: v_mul_legacy_f32_e32 v11, v11, v12
  6c94: v_rcp_f32_e32 v7, v7
  6c98: v_mul_legacy_f32_e32 v10, v11, v11
  6c9c: v_readfirstlane_b32 s2, v8
  6ca0: v_fma_f32 v8, |v9|, s5, 0x3fc90fdb                   ; 0x3fc90fdb=1.570796f
  6cac: v_fma_f32 v9, v10, s3, 0xbf5f66e8                    ; 0xbf5f66e8=-0.872664f
  6cb8: s_and_b32 s3, s2, 0x7fffffff
  6cc0: v_cmp_class_f32_e64 vcc_lo, s2, 0x204
  6ccc: v_mov_b32_e32 v10, s3
  6cd0: v_fmac_f32_e32 v8, v9, v11
  6cd4: v_cndmask_b32_e32 v9, s2, v10, vcc_lo
  6cd8: v_mad_legacy_f32 v7, -v8, v7, 1.0 clamp
  6ce0: v_fma_f32 v8, -s0, v13, s14
  6ce8: v_subrev_f32_e32 v7, s1, v7
  6cec: v_max_f32_e32 v8, 0, v8
  6cf0: v_mul_legacy_f32_e64 v7, v9, v7 clamp
  6cf8: v_add_f32_e32 v7, -1.0, v7
  6cfc: v_fma_f32 v9, v8, v7, 1.0
  6d04: v_mul_legacy_f32_e32 v35, v9, v35
  6d08: v_mul_legacy_f32_e32 v31, v9, v31
  6d0c: v_mul_legacy_f32_e32 v30, v9, v30
L_6d10:
  6d10: s_mov_b32 exec_lo, s13
  6d14: v_add_f32_e32 v9, v35, v99
  6d18: v_add_f32_e32 v8, v31, v98
  6d1c: v_add_f32_e32 v7, v30, v97
  6d20: s_and_saveexec_b32 s10, s12
  6d24: s_cbranch_execz 0x64                                 ; -> L_6eb8
  6d28: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  6d30: s_load_dwordx4 s[4:7], s[8:9], 0x540
  6d38: s_load_dwordx4 s[12:15], s[8:9], 0x1640
  6d40: s_mov_b32 s11, exec_lo
  6d44: s_waitcnt lgkmcnt(0)
  6d48: buffer_load_dword v6, v6, s[4:7], 0 idxen offset:12
  6d50: v_nop
  6d54: s_buffer_load_dword s4, s[12:15], 0x1ec
  6d5c: s_waitcnt lgkmcnt(0)
  6d60: v_sub_f32_e64 v12, 1.0, s4
  6d68: s_waitcnt vmcnt(0)
  6d6c: v_lshrrev_b32_e32 v10, 16, v6
  6d70: buffer_load_dword v11, v10, s[0:3], 0 idxen offset:4
  6d78: s_waitcnt vmcnt(0)
  6d7c: v_cvt_f32_ubyte3_e32 v6, v11
  6d80: v_mul_legacy_f32_e32 v6, 0x3b808081, v6              ; 0x3b808081=0.003921569f
  6d88: v_mul_legacy_f32_e32 v6, v12, v6
  6d8c: v_cmpx_ne_u32_e32 0, v6
  6d90: s_cbranch_execz 73                                   ; -> L_6eb8
  6d94: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  6d9c: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  6da4: s_waitcnt lgkmcnt(0)
  6da8: buffer_load_dword v15, v10, s[0:3], 0 idxen offset:20
  6db0: v_lshrrev_b32_e32 v10, 2, v11
  6db4: s_load_dwordx4 s[0:3], s[8:9], 0x300
  6dbc: v_and_b32_e32 v10, 14, v10
  6dc0: v_add_nc_u32_e32 v10, 14, v10
  6dc4: buffer_load_dwordx3 v[19:21], v10, s[4:7], 0 idxen
  6dcc: s_waitcnt lgkmcnt(0)
  6dd0: s_buffer_load_dword s12, s[0:3], 0x608
  6dd8: s_buffer_load_dwordx4 s[0:3], s[4:7], 0xb0
  6de0: v_nop
  6de4: s_buffer_load_dwordx4 s[4:7], s[4:7], 0xd0
  6dec: s_waitcnt lgkmcnt(0)
  6df0: v_mul_legacy_f32_e64 v14, s0, s12
  6df8: v_fma_f32 v5, s4, v5, s5
  6e00: s_waitcnt vmcnt(1)
  6e04: v_add_f32_e32 v13, v15, v25
  6e08: v_add_f32_e32 v13, v14, v13
  6e0c: v_mul_legacy_f32_e32 v14, 0.15915494, v13
  6e10: v_trunc_f32_e32 v14, v14
  6e14: s_waitcnt vmcnt(0)
  6e18: v_mul_legacy_f32_e32 v10, v19, v6
  6e1c: v_mul_legacy_f32_e32 v11, v20, v6
  6e20: v_mul_legacy_f32_e32 v6, v21, v6
  6e24: v_fma_f32 v13, v13, 0.15915494, -v14
  6e2c: v_sub_f32_e64 v14, 1.0, s6
  6e34: v_sin_f32_e32 v13, v13
  6e38: v_fma_f32 v14, |v13|, v14, s6
  6e40: v_max_f32_e32 v14, 0x3c23d70a, v14                   ; 0x3c23d70a=0.01f
  6e48: v_rcp_f32_e32 v14, v14
  6e4c: v_mul_legacy_f32_e64 v13, |v13|, v14
  6e54: v_mul_legacy_f32_e32 v14, v5, v5
  6e58: v_madak_f32 v5, -2.0, v5, 0x40400000                 ; 0x40400000=3f
  6e60: v_mul_legacy_f32_e32 v10, v10, v13
  6e64: v_mul_legacy_f32_e32 v11, v11, v13
  6e68: v_mul_legacy_f32_e64 v5, v14, v5 clamp
  6e70: v_mul_legacy_f32_e32 v14, 0x3f372474, v28            ; 0x3f372474=0.7154f
  6e78: v_mul_legacy_f32_e32 v6, v6, v13
  6e7c: v_mul_legacy_f32_e32 v11, v11, v5
  6e80: v_fmac_f32_e32 v14, 0x3e59999a, v27                  ; 0x3e59999a=0.2125f
  6e88: v_mul_legacy_f32_e32 v10, v10, v5
  6e8c: v_mul_legacy_f32_e32 v5, v6, v5
  6e90: v_mul_legacy_f32_e32 v11, s3, v11
  6e94: v_fmac_f32_e32 v14, 0x3d93a92a, v29                  ; 0x3d93a92a=0.0721f
  6e9c: v_mul_legacy_f32_e32 v15, s3, v10
  6ea0: v_mul_legacy_f32_e32 v5, s3, v5
  6ea4: v_max_f32_e32 v14, 0x3e4ccccd, v14                   ; 0x3e4ccccd=0.2f
  6eac: v_fmac_f32_e32 v9, v15, v14
  6eb0: v_fmac_f32_e32 v8, v11, v14
  6eb4: v_fmac_f32_e32 v7, v5, v14
L_6eb8:
  6eb8: s_mov_b32 exec_lo, s10
  6ebc: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  6ec4: v_mul_legacy_f32_e32 v5, v28, v46
  6ec8: v_mul_legacy_f32_e32 v16, v27, v47
  6ecc: v_mul_legacy_f32_e32 v17, v29, v45
  6ed0: s_cmp_lg_u32 s84, 0
  6ed4: v_mul_legacy_f32_e32 v8, s29, v8
  6ed8: v_mul_legacy_f32_e32 v10, 0x3f372474, v5             ; 0x3f372474=0.7154f
  6ee0: s_cselect_b32 s4, 1.0, 0
  6ee4: v_mul_legacy_f32_e32 v9, s29, v9
  6ee8: v_min_f32_e64 v12, 0x477fe000, s4                    ; 0x477fe000=65504f
  6ef4: v_mul_legacy_f32_e32 v7, s29, v7
  6ef8: v_fmac_f32_e32 v10, 0x3e59999a, v16                  ; 0x3e59999a=0.2125f
  6f00: v_cvt_u32_f32_e32 v11, v12
  6f04: v_fmac_f32_e32 v10, 0x3d93a92a, v17                  ; 0x3d93a92a=0.0721f
  6f0c: s_waitcnt lgkmcnt(0)
  6f10: s_buffer_load_dword s0, s[0:3], 64
  6f18: v_fma_f32 v13, v47, -v27, v10
  6f20: v_fma_f32 v14, v46, -v28, v10
  6f28: v_fmac_f32_e64 v10, -v29, v45
  6f30: s_cselect_b32 s2, exec_lo, 0
  6f34: s_movk_i32 s1, 0xffc
  6f38: v_fmac_f32_e32 v16, v13, v39
  6f3c: v_fmac_f32_e32 v5, v14, v39
  6f40: v_fmac_f32_e32 v17, v10, v39
  6f44: v_mul_legacy_f32_e32 v19, s29, v16
  6f48: v_mul_legacy_f32_e32 v5, s29, v5
  6f4c: v_mul_legacy_f32_e32 v18, s29, v17
  6f50: v_min_f32_e32 v12, 0x477fe000, v19                   ; 0x477fe000=65504f
  6f58: v_fma_f32 v3, v5, v3, v8
  6f60: v_min_f32_e32 v13, 0x477fe000, v5                    ; 0x477fe000=65504f
  6f68: v_min_f32_e32 v14, 0x477fe000, v18                   ; 0x477fe000=65504f
  6f70: v_fma_f32 v2, v19, v2, v9
  6f78: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  6f80: v_cvt_f16_f32_e32 v12, v12
  6f84: v_cndmask_b32_e64 v17, v3, v8, s2
  6f8c: s_waitcnt lgkmcnt(0)
  6f90: v_fmac_f32_e32 v8, s0, v5
  6f94: v_cvt_f16_f32_e32 v13, v13
  6f98: v_cndmask_b32_e64 v15, v2, v9, s2
  6fa0: v_lshlrev_b32_e32 v2, 17, v12
  6fa4: v_cvt_f16_f32_e32 v14, v14
  6fa8: v_fma_f32 v4, v18, v4, v7
  6fb0: v_mul_legacy_f32_e32 v6, 0x3f372474, v8              ; 0x3f372474=0.7154f
  6fb8: v_fmac_f32_e32 v9, s0, v19
  6fbc: v_lshlrev_b32_e32 v3, 7, v13
  6fc0: v_lshrrev_b16 v5, 3, v14
  6fc8: v_and_b32_e32 v2, 0xffc00000, v2
  6fd0: v_cndmask_b32_e64 v8, v4, v7, s2
  6fd8: v_fmac_f32_e32 v7, s0, v18
  6fdc: v_fmac_f32_e32 v6, 0x3e59999a, v9                    ; 0x3e59999a=0.2125f
  6fe4: v_and_b32_e32 v3, 0x3ff000, v3
  6fec: v_and_b32_sdwa v5, s1, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  6ff4: v_and_or_b32 v2, v11, 3, v2
  6ffc: v_fmac_f32_e32 v6, 0x3d93a92a, v7                    ; 0x3d93a92a=0.0721f
  7004: v_or3_b32 v7, v2, v3, v5
  700c: s_nop 0
  7010: s_nop 0
  7014: v_cvt_pkrtz_f16_f32_e32 v2, v15, v17
  7018: v_cvt_pkrtz_f16_f32_e32 v3, v8, v6
  701c: exp mrt0 v2, v2, v3, v3 compr
  7024: s_nop 0
  7028: s_nop 0
  702c: v_cvt_pkrtz_f16_f32_e32 v4, v7, v7
  7030: s_nop 0
  7034: exp mrt1 v4, v4, off, off done compr vm
  703c: s_endpgm
