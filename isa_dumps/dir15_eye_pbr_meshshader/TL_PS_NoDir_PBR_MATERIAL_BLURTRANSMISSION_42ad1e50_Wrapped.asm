; ============================================================================
; SHADER: TL_PS_NoDir_PBR_MATERIAL_BLURTRANSMISSION_42ad1e50_Wrapped
; STAGE:  PS | WAVE: 32 | CODE: 0xf20..0x6034 (20756B, header) | INSNS: 3810 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (55 entries):
;   sampler root=immediate_sampler slot= 5 sgpr=s0  tbl_off=0x000 (  0) reg=  8 stride=0 dw=4
;   sampler root=immediate_sampler slot=10 sgpr=s0  tbl_off=0x000 (  0) reg=  2 stride=0 dw=4
;   sampler root=immediate_sampler slot=20 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot=13 sgpr=s0  tbl_off=0x000 (  0) reg= 13 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x038 ( 56) reg= 64 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x050 ( 80) reg= 48 stride=8 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0a8 (168) reg= 90 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0b0 (176) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0c0 (192) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0d8 (216) reg= 47 stride=512 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0e0 (224) reg=164 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0e8 (232) reg= 23 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0f0 (240) reg= 55 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x148 (328) reg= 37 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x150 (336) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x160 (352) reg= 15 stride=180 dw=4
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
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x488 (1160) reg=232 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x490 (1168) reg=116 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4c8 (1224) reg= 24 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4d8 (1240) reg=101 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4e0 (1248) reg=111 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4f0 (1264) reg=119 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x500 (1280) reg= 49 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x520 (1312) reg=102 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s8  tbl_off=0x588 (1416) reg= 11 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s8  tbl_off=0x590 (1424) reg=  5 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s8  tbl_off=0x5a0 (1440) reg= 13 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x000 (  0) reg= 10 stride=340 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x018 ( 24) reg=227 stride=8 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x020 ( 32) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x028 ( 40) reg=413 stride=4 dw=4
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
  000c: v_cvt_u32_f32_e32 v14, v3
  0010: s_load_dwordx8 s[0:7], s[8:9], 0x1240
  0018: v_cvt_u32_f32_e32 v13, v2
  001c: s_mov_b32 s11, 0
  0020: s_load_dwordx4 s[72:75], s[8:9], 0x300
  0028: v_lshrrev_b32_e32 v2, 4, v14
  002c: s_load_dwordx8 s[24:31], s[8:9], 0x920
  0034: v_cvt_f32_u32_e32 v54, v14
  0038: v_cvt_f32_u32_e32 v53, v13
  003c: v_and_b32_e32 v16, 15, v14
  0040: v_mov_b32_e32 v27, 0
  0044: s_mov_b32 s15, 0
  0048: v_add_f32_e32 v25, 0.5, v54
  004c: v_add_f32_e32 v26, 0.5, v53
  0050: s_waitcnt lgkmcnt(0)
  0054: image_load v[5:8], v[13:14], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  005c: s_load_dwordx4 s[68:71], s[10:11], 0x80
  0064: v_nop
  0068: s_load_dwordx8 s[0:7], s[8:9], 0x6c0
  0070: s_waitcnt lgkmcnt(0)
  0074: s_buffer_load_dwordx4 s[64:67], s[68:71], 68
  007c: s_buffer_load_dwordx2 s[12:13], s[72:75], 0x384
  0084: s_load_dwordx8 s[56:63], s[8:9], 0xfa0
  008c: s_load_dwordx8 s[16:23], s[8:9], 0x7a0
  0094: s_load_dwordx8 s[40:47], s[8:9], 0xbc0
  009c: s_load_dwordx8 s[32:39], s[8:9], 0xf80
  00a4: s_load_dwordx8 s[48:55], s[8:9], 0x13c0
  00ac: s_buffer_load_dword s72, s[72:75], 0x70c
  00b4: s_waitcnt lgkmcnt(0)
  00b8: v_mul_legacy_f32_e32 v15, s67, v25
  00bc: s_add_i32 s13, s13, -1
  00c0: image_load v[17:19], v[13:14], s[56:63] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  00c8: image_load v20, v[13:14], s[0:7] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  00d0: s_add_i32 s12, s12, -1
  00d4: v_min_u32_e32 v3, s13, v2
  00d8: v_min_u32_e32 v2, s12, v13
  00dc: image_load v[33:36], v[13:14], s[40:47] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00e4: v_fma_f32 v23, v15, -2.0, 1.0
  00ec: s_and_b32 s0, s72, 0x200000
  00f4: image_load v21, v[2:3], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00fc: image_load v31, v[13:14], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0104: image_load v[2:4], v[13:14], s[48:55] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  010c: image_load v[9:12], v[13:14], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0114: s_buffer_load_dwordx4 s[56:59], s[68:71], 16
  011c: v_nop
  0120: s_buffer_load_dwordx8 s[16:23], s[68:71], 28
  0128: s_cmp_eq_u32 s0, 0
  012c: s_waitcnt lgkmcnt(0)
  0130: s_cselect_b32 s59, exec_lo, 0
  0134: v_fma_f32 v29, v23, s57, s58
  013c: v_fma_f32 v30, s17, v23, s18
  0144: v_fma_f32 v32, s20, v23, s21
  014c: s_waitcnt vmcnt(7)
  0150: v_mul_legacy_f32_e32 v6, 0x437f0000, v6              ; 0x437f0000=255f
  0158: v_mul_legacy_f32_e32 v7, 0x437f0000, v7              ; 0x437f0000=255f
  0160: v_mul_legacy_f32_e32 v8, 0x437f0000, v8              ; 0x437f0000=255f
  0168: v_cvt_u32_f32_e32 v6, v6
  016c: v_cvt_u32_f32_e32 v7, v7
  0170: v_lshl_or_b32 v6, v7, 8, v6
  0178: v_cvt_u32_f32_e32 v7, v8
  017c: v_lshl_or_b32 v7, v7, 16, v6
  0184: v_and_b32_e32 v6, 0xfff, v6
  018c: v_bfe_u32 v7, v7, 12, 12
  0194: v_cvt_f32_u32_e32 v6, v6
  0198: v_cvt_f32_u32_e32 v7, v7
  019c: v_fma_f32 v6, 0x3a000801, v6, -1.0                   ; 0x3a000801=0.0004884005f
  01a8: v_fma_f32 v7, 0x3a000801, v7, -1.0                   ; 0x3a000801=0.0004884005f
  01b4: v_sub_f32_e64 v8, 1.0, |v6|
  01bc: v_cmp_le_f32_e32 vcc_lo, 0, v7
  01c0: v_sub_f32_e64 v37, v8, |v7|
  01c8: v_max_f32_e64 v8, -v37, -v37 clamp
  01d0: s_waitcnt vmcnt(5)
  01d4: v_lshrrev_b32_e32 v24, 3, v20
  01d8: v_mul_legacy_f32_e32 v18, 0x437f0000, v18            ; 0x437f0000=255f
  01e0: v_mul_legacy_f32_e32 v19, 0x437f0000, v19            ; 0x437f0000=255f
  01e8: v_sub_f32_e32 v47, 1.0, v17
  01ec: v_cndmask_b32_e64 v22, v8, -v8, vcc_lo
  01f4: v_cmp_le_f32_e32 vcc_lo, 0, v6
  01f8: v_and_b32_e32 v24, 1, v24
  01fc: s_waitcnt vmcnt(4)
  0200: v_fma_f32 v28, -v33, v33, 2.0
  0208: v_fma_f32 v23, -v34, v34, 2.0
  0210: v_add_f32_e32 v7, v22, v7
  0214: v_cndmask_b32_e64 v8, v8, -v8, vcc_lo
  021c: v_lshlrev_b32_e64 v22, v16, 1
  0224: v_mul_legacy_f32_e32 v16, s66, v26
  0228: v_mul_legacy_f32_e32 v34, v34, v34
  022c: v_cmp_eq_u32_e64 s0, 1, v24
  0234: v_add_f32_e32 v41, v8, v6
  0238: v_mul_legacy_f32_e32 v8, v7, v7
  023c: v_fma_f32 v43, v16, 2.0, -1.0
  0244: v_mul_legacy_f32_e32 v33, v33, v33
  0248: v_fma_f32 v39, -v35, v35, 2.0
  0250: v_mul_legacy_f32_e32 v42, v35, v35
  0254: v_fmac_f32_e32 v8, v41, v41
  0258: s_waitcnt vmcnt(3)
  025c: v_and_b32_e32 v21, v21, v22
  0260: v_cvt_u32_f32_e32 v19, v19
  0264: v_cvt_u32_f32_e32 v18, v18
  0268: v_mul_legacy_f32_e32 v24, v33, v28
  026c: v_fmac_f32_e32 v8, v37, v37
  0270: v_cndmask_b32_e64 v51, 0, 1.0, s0
  0278: v_fmac_f32_e32 v32, s19, v43
  027c: v_fmac_f32_e32 v30, s16, v43
  0280: v_fmac_f32_e32 v29, s56, v43
  0284: v_rsq_f32_e32 v38, v8
  0288: v_sub_f32_e32 v28, 1.0, v5
  028c: v_mul_legacy_f32_e32 v22, v42, v39
  0290: v_mul_legacy_f32_e32 v23, v34, v23
  0294: s_waitcnt vmcnt(2)
  0298: v_and_b32_e32 v31, 0x7fffffff, v31
  02a0: v_lshl_or_b32 v19, v19, 8, v18
  02a8: v_cmp_ne_u32_e64 s0, 0, v21
  02b0: s_and_b32 vcc_lo, exec_lo, s59
  02b4: v_mul_legacy_f32_e32 v5, v38, v37
  02b8: v_mul_legacy_f32_e32 v7, v7, v38
  02bc: v_mul_legacy_f32_e32 v6, v41, v38
  02c0: s_cbranch_vccnz 40                                   ; -> L_0364
  02c4: v_and_b32_e32 v17, 7, v20
  02c8: s_mov_b32 s2, exec_lo
  02cc: v_cmpx_eq_u32_e32 2, v17
  02d0: s_cbranch_execz 7                                    ; -> L_02f0
  02d4: s_waitcnt vmcnt(0)
  02d8: v_mul_legacy_f32_e32 v12, 0x437f0000, v12            ; 0x437f0000=255f
  02e0: v_cvt_u32_f32_e32 v12, v12
  02e4: v_bfe_u32 v12, v12, 7, 1
  02ec: v_cvt_f32_ubyte0_e32 v27, v12
L_02f0:
  02f0: s_andn2_b32 exec_lo, s2, exec_lo
  02f4: s_cbranch_execz 26                                   ; -> L_0360
  02f8: s_waitcnt vmcnt(0)
  02fc: v_and_b32_e32 v12, 3, v20
  0300: v_cmp_eq_u32_e32 vcc_lo, 0, v17
  0304: v_mov_b32_e32 v27, 0
  0308: v_cmp_eq_u32_e64 s1, 1, v12
  0310: s_or_b32 s1, vcc_lo, s1
  0314: s_and_saveexec_b32 s1, s1
  0318: s_cbranch_execz 17                                   ; -> L_0360
  031c: s_load_dwordx4 s[4:7], s[8:9], 0x540
  0324: s_waitcnt lgkmcnt(0)
  0328: buffer_load_dword v12, v19, s[4:7], 0 idxen offset:12
  0330: v_nop
  0334: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  033c: s_waitcnt vmcnt(0)
  0340: v_lshrrev_b32_e32 v12, 16, v12
  0344: s_waitcnt lgkmcnt(0)
  0348: buffer_load_dword v12, v12, s[4:7], 0 idxen offset:24
  0350: s_waitcnt vmcnt(0)
  0354: v_cvt_f32_ubyte0_e32 v12, v12
  0358: v_mul_legacy_f32_e32 v27, 0x3b808081, v12            ; 0x3b808081=0.003921569f
L_0360:
  0360: s_mov_b32 exec_lo, s2
L_0364:
  0364: s_load_dwordx4 s[24:27], s[10:11], 0x180
  036c: s_buffer_load_dwordx8 s[16:23], s[68:71], 28
  0374: v_mov_b32_e32 v52, 0
  0378: s_waitcnt lgkmcnt(0)
  037c: v_sub_f32_e64 v56, s23, s22
  0384: v_mul_legacy_f32_e64 v55, s23, s22
  038c: v_fma_f32 v8, v56, v31, s22
  0394: v_rcp_f32_e32 v8, v8
  0398: v_mul_legacy_f32_e32 v8, v55, v8
  039c: v_mul_legacy_f32_e32 v17, v8, v29
  03a0: v_mul_legacy_f32_e32 v18, v8, v30
  03a4: s_waitcnt vmcnt(0)
  03a8: v_mul_legacy_f32_e32 v12, v8, v32
  03ac: s_and_saveexec_b32 s12, s0
  03b0: s_cbranch_execz 68                                   ; -> L_04c4
  03b4: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  03bc: s_buffer_load_dword s13, s[24:27], 0xc8
  03c4: s_waitcnt lgkmcnt(0)
  03c8: s_buffer_load_dword s28, s[0:3], 0x930
  03d0: s_waitcnt lgkmcnt(0)
  03d4: s_mov_b32 null, 0
  03d8: v_cmp_lg_f32_e64 s0, s28, -1.0
  03e0: s_and_b32 vcc_lo, exec_lo, s0
  03e4: s_cbranch_vccnz 5                                    ; -> L_03fc
  03e8: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  03f0: s_waitcnt lgkmcnt(0)
  03f4: s_buffer_load_dword s28, s[0:3], 0x74c
L_03fc:
  03fc: s_load_dwordx8 s[0:7], s[8:9], 0x1480
  0404: s_load_dwordx8 s[16:23], s[8:9], 0xa60
  040c: v_mov_b32_e32 v31, 0xc47a0000                        ; 0xc47a0000=-1000f
  0414: s_waitcnt lgkmcnt(0)
  0418: image_load v21, v[13:14], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0420: image_load v35, v[13:14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0428: s_waitcnt vmcnt(1)
  042c: v_cmp_lt_f32_e32 vcc_lo, 0, v21
  0430: s_waitcnt vmcnt(0)
  0434: s_mov_b32 null, 0
  0438: v_cmp_lt_f32_e64 s0, 0, v35
  0440: s_or_b32 s0, vcc_lo, s0
  0444: s_and_saveexec_b32 s16, s0
  0448: s_cbranch_execz 21                                   ; -> L_04a0
  044c: s_mov_b32 s17, exec_lo
  0450: v_cmpx_gt_f32_e32 v35, v21
  0454: s_cbranch_execz 7                                    ; -> L_0474
  0458: s_load_dwordx4 s[0:3], s[8:9], 0x300
  0460: s_waitcnt lgkmcnt(0)
  0464: s_buffer_load_dword s0, s[0:3], 0x370
  046c: s_waitcnt lgkmcnt(0)
  0470: v_mov_b32_e32 v31, s0
L_0474:
  0474: s_andn2_b32 exec_lo, s17, exec_lo
  0478: s_cbranch_execz 9                                    ; -> L_04a0
  047c: s_buffer_load_dwordx8 s[0:7], s[68:71], 28
  0484: s_waitcnt lgkmcnt(0)
  0488: v_fma_f32 v21, v56, v21, s6
  0490: v_rcp_f32_e32 v21, v21
  0494: v_mul_legacy_f32_e32 v21, v55, v21
  0498: v_fma_f32 v31, v21, v32, -s13
L_04a0:
  04a0: s_mov_b32 exec_lo, s16
  04a4: v_cmp_lg_f32_e32 vcc_lo, 0xc47a0000, v31             ; 0xc47a0000=-1000f
  04ac: v_cndmask_b32_e32 v21, s28, v31, vcc_lo
  04b0: v_sub_f32_e32 v31, s13, v12
  04b4: v_add_f32_e32 v21, v31, v21
  04b8: v_max3_f32 v52, v21, 0, 0x38d1b717                   ; 0x38d1b717=0.0001f
L_04c4:
  04c4: s_mov_b32 exec_lo, s12
  04c8: s_load_dwordx4 s[16:19], s[8:9], 0x1620
  04d0: s_buffer_load_dwordx4 s[4:7], s[24:27], 0xc0
  04d8: v_cmp_lt_f32_e64 s0, 0, v36
  04e0: v_cndmask_b32_e64 v48, 0, v36, s0
  04e8: s_waitcnt lgkmcnt(0)
  04ec: s_buffer_load_dwordx4 s[72:75], s[16:19], 0x730
  04f4: s_buffer_load_dword s1, s[16:19], 0x73c
  04fc: s_buffer_load_dwordx4 s[60:63], s[16:19], 0x740
  0504: v_subrev_f32_e32 v21, s4, v17
  0508: v_subrev_f32_e32 v57, s5, v18
  050c: s_waitcnt lgkmcnt(0)
  0510: v_mov_b32_e32 v31, s74
  0514: v_mov_b32_e32 v33, s73
  0518: v_mov_b32_e32 v34, s62
  051c: v_mov_b32_e32 v38, s61
  0520: v_mov_b32_e32 v37, s60
  0524: v_mov_b32_e32 v36, s72
  0528: s_and_b32 s2, s1, 8
  052c: s_cmp_eq_u32 s2, 0
  0530: s_cbranch_scc1 95                                    ; -> L_06b0
  0534: s_load_dwordx4 s[16:19], s[8:9], 0x1680
  053c: s_movk_i32 s76, 0x92
  0540: s_mov_b32 s77, 0xc00000
  0548: s_mov_b32 s78, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0550: s_mov_b32 s79, 0
  0554: s_waitcnt lgkmcnt(0)
  0558: s_buffer_load_dwordx8 s[16:23], s[16:19], null
  0560: s_load_dwordx8 s[24:31], s[8:9], 0x860
  0568: s_load_dwordx8 s[40:47], s[8:9], 0xe80
  0570: s_load_dwordx8 s[32:39], s[8:9], 0x6e0
  0578: s_load_dwordx8 s[48:55], s[8:9], 0x1380
  0580: s_waitcnt lgkmcnt(0)
  0584: v_rcp_f32_e32 v31, s22
  0588: v_subrev_f32_e32 v36, s20, v21
  058c: v_subrev_f32_e32 v43, s21, v57
  0590: v_subrev_f32_e32 v37, s16, v21
  0594: v_subrev_f32_e32 v38, s17, v57
  0598: v_rcp_f32_e32 v33, s23
  059c: v_rcp_f32_e32 v34, s18
  05a0: v_mul_legacy_f32_e32 v41, v36, v31
  05a4: v_mul_legacy_f32_e64 v31, s22, 0.5
  05ac: v_rcp_f32_e32 v35, s19
  05b0: v_fma_f32 v42, -v43, v33, 1.0
  05b8: v_mul_legacy_f32_e32 v45, v37, v34
  05bc: v_fma_f32 v46, -v38, v35, 1.0
  05c4: image_sample_lz v[33:36], v[41:42], s[40:47], s[76:79] dmask:0xf dim:SQ_RSRC_IMG_2D
  05cc: image_sample_lz v[37:40], v[45:46], s[24:31], s[76:79] dmask:0xf dim:SQ_RSRC_IMG_2D
  05d4: image_sample_lz v[41:44], v[41:42], s[48:55], s[76:79] dmask:0xf dim:SQ_RSRC_IMG_2D
  05dc: image_sample_lz v[58:61], v[45:46], s[32:39], s[76:79] dmask:0xf dim:SQ_RSRC_IMG_2D
  05e4: v_mul_legacy_f32_e64 v45, s23, 0.5
  05ec: v_rcp_f32_e32 v46, v31
  05f0: v_subrev_f32_e32 v31, v31, v21
  05f4: v_rcp_f32_e32 v49, v45
  05f8: v_subrev_f32_e32 v45, v45, v57
  05fc: v_subrev_f32_e32 v31, s20, v31
  0600: v_subrev_f32_e32 v45, s21, v45
  0604: v_mul_legacy_f32_e64 v31, |v31|, v46 clamp
  060c: v_mul_legacy_f32_e64 v45, |v45|, v49 clamp
  0614: v_max_f32_e32 v31, v31, v45
  0618: v_add_f32_e32 v31, 0xbf4ccccd, v31                   ; 0xbf4ccccd=-0.8f
  0620: v_mul_legacy_f32_e64 v31, 0x40a00001, v31 clamp      ; 0x40a00001=5f
  062c: v_madak_f32 v45, -2.0, v31, 0x40400000               ; 0x40400000=3f
  0634: v_mul_legacy_f32_e32 v31, v31, v31
  0638: v_mul_legacy_f32_e32 v31, v31, v45
  063c: s_waitcnt vmcnt(2)
  0640: v_sub_f32_e32 v37, v37, v33
  0644: v_sub_f32_e32 v38, v38, v34
  0648: v_sub_f32_e32 v39, v39, v35
  064c: v_sub_f32_e32 v40, v40, v36
  0650: s_waitcnt vmcnt(0)
  0654: v_sub_f32_e32 v45, v58, v41
  0658: v_sub_f32_e32 v46, v59, v42
  065c: v_sub_f32_e32 v49, v60, v43
  0660: v_sub_f32_e32 v50, v61, v44
  0664: v_fmac_f32_e32 v33, v31, v37
  0668: v_fma_f32 v37, v31, v40, v36
  0670: v_fmac_f32_e32 v34, v31, v38
  0674: v_fmac_f32_e32 v35, v31, v39
  0678: v_fma_f32 v38, v31, v45, v41
  0680: v_fma_f32 v39, v31, v46, v42
  0688: v_fma_f32 v40, v31, v50, v44
  0690: v_fma_f32 v41, v31, v49, v43
  0698: v_mul_legacy_f32_e32 v36, v33, v37
  069c: v_mul_legacy_f32_e32 v33, v34, v37
  06a0: v_mul_legacy_f32_e32 v31, v35, v37
  06a4: v_mul_legacy_f32_e32 v37, v38, v40
  06a8: v_mul_legacy_f32_e32 v38, v39, v40
  06ac: v_mul_legacy_f32_e32 v34, v41, v40
L_06b0:
  06b0: s_and_b32 s2, s1, 40
  06b4: s_cmp_lg_u32 s2, 40
  06b8: s_cbranch_scc1 6                                     ; -> L_06d4
  06bc: v_mul_legacy_f32_e32 v36, s72, v36
  06c0: v_mul_legacy_f32_e32 v33, s73, v33
  06c4: v_mul_legacy_f32_e32 v31, s74, v31
  06c8: v_mul_legacy_f32_e32 v37, s60, v37
  06cc: v_mul_legacy_f32_e32 v38, s61, v38
  06d0: v_mul_legacy_f32_e32 v34, s62, v34
L_06d4:
  06d4: s_and_b32 s1, s1, 16
  06d8: s_cmp_eq_u32 s1, 0
  06dc: s_cbranch_scc1 18                                    ; -> L_0728
  06e0: s_load_dwordx4 s[16:19], s[8:9], 0x1620
  06e8: s_waitcnt lgkmcnt(0)
  06ec: s_buffer_load_dwordx8 s[16:23], s[16:19], 0x700
  06f4: s_waitcnt lgkmcnt(0)
  06f8: v_sub_f32_e32 v35, s16, v36
  06fc: v_sub_f32_e32 v39, s17, v33
  0700: v_sub_f32_e32 v40, s18, v31
  0704: v_sub_f32_e32 v46, s20, v37
  0708: v_sub_f32_e32 v41, s21, v38
  070c: v_sub_f32_e32 v43, s22, v34
  0710: v_fmac_f32_e32 v36, s19, v35
  0714: v_fmac_f32_e32 v33, s19, v39
  0718: v_fmac_f32_e32 v31, s19, v40
  071c: v_fmac_f32_e32 v37, s19, v46
  0720: v_fmac_f32_e32 v38, s19, v41
  0724: v_fmac_f32_e32 v34, s19, v43
L_0728:
  0728: v_mul_legacy_f32_e32 v35, 0x41700000, v11            ; 0x41700000=15f
  0730: s_load_dwordx8 s[16:23], s[8:9], 0xba0
  0738: s_mov_b32 s1, 0x3d700000                             ; 0x3d700000=0.05859375f
  0740: s_movk_i32 s24, 0x92
  0744: s_mov_b32 s25, 0xc00000
  074c: v_max_f32_e32 v46, 0, v35
  0750: v_fma_f32 v35, v9, s1, 0x3b000000                    ; 0x3b000000=0.001953125f
  075c: s_mov_b32 s1, 0x3f700000                             ; 0x3f700000=0.9375f
  0764: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  076c: v_fma_f32 v44, v10, s1, 0x3d000000                   ; 0x3d000000=0.03125f
  0778: v_floor_f32_e32 v42, v46
  077c: v_mov_b32_e32 v43, v35
  0780: s_mov_b32 s27, 0
  0784: v_max_f32_e32 v36, v37, v36
  0788: v_max_f32_e32 v39, v34, v31
  078c: v_add_f32_e32 v41, 1.0, v42
  0790: v_fmac_f32_e32 v43, 0x3d800000, v42                  ; 0x3d800000=0.0625f
  0798: v_mul_legacy_f32_e32 v34, 0x41840000, v23            ; 0x41840000=16.5f
  07a0: v_max_f32_e32 v38, v38, v33
  07a4: v_fract_f32_e32 v46, v46
  07a8: v_fmac_f32_e32 v35, 0x3d800000, v41                  ; 0x3d800000=0.0625f
  07b0: s_waitcnt lgkmcnt(0)
  07b4: image_sample_lz v[41:43], v[43:44], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  07bc: v_fmac_f32_e32 v34, 0x41840000, v24                  ; 0x41840000=16.5f
  07c4: v_subrev_f32_e32 v59, s6, v12
  07c8: image_sample_lz v[60:62], [v35,v44], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  07d4: v_mul_legacy_f32_e32 v35, v30, v30
  07d8: v_mov_b32_e32 v44, 1.0
  07dc: v_fmac_f32_e64 v34, 0x41840000, v22 clamp            ; 0x41840000=16.5f
  07e8: v_fmac_f32_e32 v35, v29, v29
  07ec: v_fmac_f32_e32 v35, v32, v32
  07f0: v_rsq_f32_e32 v49, v35
  07f4: v_mul_legacy_f32_e32 v35, v49, v30
  07f8: v_mul_legacy_f32_e32 v37, v49, v29
  07fc: v_mul_legacy_f32_e32 v40, v49, v32
  0800: v_mul_legacy_f32_e32 v45, v35, v7
  0804: v_fma_f32 v31, v37, v6, v45
  080c: v_fma_f32 v33, -v37, v6, -v45
  0814: v_mov_b32_e32 v45, 0
  0818: v_fmac_f32_e64 v31, v40, v5 mul:2
  0820: v_fmac_f32_e64 v33, -v40, v5
  0828: v_mul_legacy_f32_e32 v50, v31, v6
  082c: v_mul_legacy_f32_e32 v58, v31, v7
  0830: v_mul_legacy_f32_e32 v63, v31, v5
  0834: v_max_f32_e64 v33, 0x38d1b717, |v33|                 ; 0x38d1b717=0.0001f
  0840: v_fma_f32 v29, v49, v29, -v50
  0848: s_waitcnt vmcnt(0)
  084c: v_sub_f32_e32 v31, v60, v41
  0850: v_sub_f32_e32 v60, v61, v42
  0854: v_sub_f32_e32 v61, v62, v43
  0858: v_fmac_f32_e32 v41, v31, v46
  085c: v_fmac_f32_e32 v42, v60, v46
  0860: v_fmac_f32_e32 v43, v61, v46
  0864: v_fma_f32 v31, v49, v30, -v58
  086c: v_fma_f32 v30, v49, v32, -v63
  0874: v_mul_legacy_f32_e32 v41, 0x3ea2f983, v41            ; 0x3ea2f983=0.3183099f
  087c: v_mul_legacy_f32_e32 v42, 0x3ea2f983, v42            ; 0x3ea2f983=0.3183099f
  0884: v_mul_legacy_f32_e32 v43, 0x3ea2f983, v43            ; 0x3ea2f983=0.3183099f
  088c: v_mov_b32_e32 v46, v45
  0890: s_and_saveexec_b32 s1, s0
  0894: s_cbranch_execz 33                                   ; -> L_091c
  0898: v_mul_legacy_f32_e64 v32, v47, v48 clamp
  08a0: v_mov_b32_e32 v46, 0
  08a4: s_mov_b32 s2, exec_lo
  08a8: v_mul_legacy_f32_e32 v45, 0x3e4ccccd, v32            ; 0x3e4ccccd=0.2f
  08b0: v_add_f32_e64 v44, v32, v32 clamp
  08b8: v_cmpx_lt_f32_e32 0, v45
  08bc: v_max_f32_e32 v45, 0x38d1b717, v45                   ; 0x38d1b717=0.0001f
  08c4: v_mul_legacy_f32_e32 v46, v44, v44
  08c8: s_mov_b32 s3, 0x3dbb208e                             ; 0x3dbb208e=0.09137069f
  08d0: v_rcp_f32_e32 v45, v45
  08d4: v_fma_f32 v46, v46, s3, 0xbdc4f9d9                   ; 0xbdc4f9d9=-0.09617967f
  08e0: v_mul_legacy_f32_e32 v45, v45, v46
  08e4: v_exp_f32_e32 v45, v45
  08e8: v_mul_legacy_f32_e32 v46, 0x3e800000, v45            ; 0x3e800000=0.25f
  08f0: v_fmaak_f32 v45, v45, v45, 0x40400000                ; 0x40400000=3f
  08f8: v_mul_legacy_f32_e32 v46, v46, v45
  08fc: s_mov_b32 exec_lo, s2
  0900: v_add_f32_e64 v32, v32, -0.5 clamp mul:2
  0908: v_fma_f32 v44, 0xbf19999a, v44, 1.0                  ; 0xbf19999a=-0.6f
  0914: v_mul_legacy_f32_e32 v45, 0x3f666666, v32            ; 0x3f666666=0.9f
L_091c:
  091c: s_mov_b32 exec_lo, s1
  0920: s_load_dwordx4 s[4:7], s[8:9], 0x300
  0928: v_mul_legacy_f32_e32 v47, v33, v33
  092c: s_mov_b32 s1, exec_lo
  0930: s_waitcnt lgkmcnt(0)
  0934: s_buffer_load_dwordx4 s[4:7], s[4:7], 0x634
  093c: s_waitcnt lgkmcnt(0)
  0940: v_add_f32_e64 v32, v28, s4 clamp
  0948: v_sub_f32_e32 v28, s5, v32
  094c: v_fmac_f32_e32 v32, s6, v28
  0950: v_mul_legacy_f32_e32 v28, v32, v32
  0954: v_max_f32_e32 v48, 0x3a83126f, v28                   ; 0x3a83126f=0.001f
  095c: v_fma_f32 v28, -v48, v48, 1.0
  0964: v_mul_legacy_f32_e32 v49, v48, v48
  0968: v_fmac_f32_e32 v49, v47, v28
  096c: v_add_f32_e32 v28, 0xbda3d70a, v32                   ; 0xbda3d70a=-0.08f
  0974: v_sqrt_f32_e32 v49, v49
  0978: v_mul_legacy_f32_e64 v50, 0x3f8b2164, v28 clamp      ; 0x3f8b2164=1.086957f
  0984: v_cmpx_lt_f32_e32 0, v52
  0988: s_cbranch_execz 37                                   ; -> L_0a20
  098c: s_mov_b32 s2, 0x40151eb8                             ; 0x40151eb8=2.33f
  0994: v_sqrt_f32_e32 v24, v24
  0998: v_sqrt_f32_e32 v23, v23
  099c: v_sqrt_f32_e32 v22, v22
  09a0: v_fma_f32 v28, 0xbea8f5c4, v24, s2                   ; 0xbea8f5c4=-0.33f
  09ac: v_fma_f32 v52, 0xbea8f5c4, v23, s2                   ; 0xbea8f5c4=-0.33f
  09b8: v_rcp_f32_e32 v28, v28
  09bc: v_fma_f32 v58, 0xbea8f5c4, v22, s2                   ; 0xbea8f5c4=-0.33f
  09c8: v_rcp_f32_e32 v52, v52
  09cc: s_mov_b32 s2, 0xbea8f5c4                             ; 0xbea8f5c4=-0.33f
  09d4: v_fma_f32 v24, 0x40151eb8, v24, s2                   ; 0x40151eb8=2.33f
  09e0: v_fma_f32 v23, 0x40151eb8, v23, s2                   ; 0x40151eb8=2.33f
  09ec: v_rcp_f32_e32 v58, v58
  09f0: v_fma_f32 v22, 0x40151eb8, v22, s2                   ; 0x40151eb8=2.33f
  09fc: v_mul_legacy_f32_e64 v24, v24, v28 clamp
  0a04: v_mul_legacy_f32_e64 v23, v23, v52 clamp
  0a0c: v_mul_legacy_f32_e32 v24, v24, v24
  0a10: v_mul_legacy_f32_e64 v22, v22, v58 clamp
  0a18: v_mul_legacy_f32_e32 v23, v23, v23
  0a1c: v_mul_legacy_f32_e32 v22, v22, v22
L_0a20:
  0a20: s_mov_b32 exec_lo, s1
  0a24: v_cmp_eq_u32_e64 s1, 0xffff, v19
  0a30: v_mov_b32_e32 v28, 0
  0a34: s_mov_b32 s2, exec_lo
  0a38: v_cmpx_ne_u32_e32 0xffff, v19
  0a40: s_cbranch_execz 27                                   ; -> L_0ab0
  0a44: s_load_dwordx4 s[4:7], s[8:9], 0x540
  0a4c: s_mov_b32 s3, exec_lo
  0a50: s_waitcnt lgkmcnt(0)
  0a54: buffer_load_dword v28, v19, s[4:7], 0 idxen offset:12
  0a5c: v_nop
  0a60: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  0a68: s_waitcnt vmcnt(0)
  0a6c: v_lshrrev_b32_e32 v28, 16, v28
  0a70: s_waitcnt lgkmcnt(0)
  0a74: buffer_load_dword v28, v28, s[4:7], 0 idxen offset:4
  0a7c: s_waitcnt vmcnt(0)
  0a80: v_lshrrev_b32_e32 v28, 2, v28
  0a84: v_and_b32_e32 v52, 1, v28
  0a88: v_mov_b32_e32 v28, 0
  0a8c: v_cmpx_eq_u32_e32 1, v52
  0a90: s_cbranch_execz 7                                    ; -> L_0ab0
  0a94: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0a9c: s_waitcnt lgkmcnt(0)
  0aa0: s_buffer_load_dword s4, s[4:7], 0x1ec
  0aa8: s_waitcnt lgkmcnt(0)
  0aac: v_mov_b32_e32 v28, s4
L_0ab0:
  0ab0: s_mov_b32 exec_lo, s2
  0ab4: s_load_dwordx8 s[16:23], s[8:9], 0x1400
  0abc: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0ac4: v_mov_b32_e32 v52, 0
  0ac8: v_mov_b32_e32 v67, v52
  0acc: s_waitcnt lgkmcnt(0)
  0ad0: image_load v58, v[13:14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0ad8: s_buffer_load_dwordx2 s[12:13], s[4:7], 0x1d8
  0ae0: s_waitcnt lgkmcnt(0)
  0ae4: v_cmp_le_f32_e64 s2, s13, 0
  0aec: v_cmp_le_f32_e64 s3, s12, 0
  0af4: s_and_b32 s2, s3, s2
  0af8: s_and_b32 vcc_lo, exec_lo, s2
  0afc: s_waitcnt vmcnt(0)
  0b00: v_max_f32_e32 v51, v51, v58
  0b04: s_cbranch_vccnz 0x27b                                ; -> L_14f4
  0b08: s_load_dwordx8 s[16:23], s[10:11], 0x120
  0b10: v_add_f32_e32 v52, 1.0, v53
  0b14: v_add_f32_e32 v58, 1.0, v54
  0b18: s_movk_i32 s28, 0x92
  0b1c: s_mov_b32 s29, 0xc00000
  0b24: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0b2c: v_mul_legacy_f32_e32 v52, s66, v52
  0b30: v_mul_legacy_f32_e32 v58, s67, v58
  0b34: s_mov_b32 s31, 0
  0b38: s_waitcnt lgkmcnt(0)
  0b3c: image_gather4_lz v[68:71], [v52,v58], s[16:23], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0b48: s_waitcnt vmcnt(0)
  0b4c: v_bfe_u32 v52, v68, 6, 5
  0b54: v_bfe_u32 v58, v69, 6, 5
  0b5c: v_bfe_u32 v65, v71, 11, 5
  0b64: v_cvt_f32_ubyte0_e32 v52, v52
  0b68: v_cvt_f32_ubyte0_e32 v58, v58
  0b6c: v_mul_legacy_f32_e64 v60, 0x3d042108, v52 clamp      ; 0x3d042108=0.03225806f
  0b78: v_bfe_u32 v52, v70, 6, 5
  0b80: v_mul_legacy_f32_e64 v61, 0x3d042108, v58 clamp      ; 0x3d042108=0.03225806f
  0b8c: v_cmp_lt_f32_e32 vcc_lo, 0, v60
  0b90: v_cvt_f32_ubyte0_e32 v52, v52
  0b94: v_cmp_lt_f32_e64 s2, 0, v61
  0b9c: v_mul_legacy_f32_e64 v58, 0x3d042108, v52 clamp      ; 0x3d042108=0.03225806f
  0ba8: v_bfe_u32 v52, v71, 6, 5
  0bb0: s_or_b32 s2, vcc_lo, s2
  0bb4: v_cmp_lt_f32_e32 vcc_lo, 0, v58
  0bb8: v_cvt_f32_ubyte0_e32 v52, v52
  0bbc: s_or_b32 s2, s2, vcc_lo
  0bc0: v_mul_legacy_f32_e64 v62, 0x3d042108, v52 clamp      ; 0x3d042108=0.03225806f
  0bcc: v_bfe_u32 v52, v68, 11, 5
  0bd4: v_cmp_lt_f32_e32 vcc_lo, 0, v62
  0bd8: v_cvt_f32_ubyte0_e32 v52, v52
  0bdc: s_or_b32 s2, s2, vcc_lo
  0be0: v_mul_legacy_f32_e64 v64, 0x3d042108, v52 clamp      ; 0x3d042108=0.03225806f
  0bec: v_bfe_u32 v52, v69, 11, 5
  0bf4: v_cvt_f32_ubyte0_e32 v52, v52
  0bf8: v_mul_legacy_f32_e64 v66, 0x3d042108, v52 clamp      ; 0x3d042108=0.03225806f
  0c04: v_bfe_u32 v52, v70, 11, 5
  0c0c: v_cvt_f32_ubyte0_e32 v52, v52
  0c10: v_mul_legacy_f32_e64 v63, 0x3d042108, v52 clamp      ; 0x3d042108=0.03225806f
  0c1c: v_cvt_f32_ubyte0_e32 v52, v65
  0c20: v_mul_legacy_f32_e64 v65, 0x3d042108, v52 clamp      ; 0x3d042108=0.03225806f
  0c2c: s_and_saveexec_b32 s32, s2
  0c30: s_cbranch_execz 0x110                                ; -> L_1074
  0c34: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  0c3c: v_add_f32_e64 v52, s65, -1.0
  0c44: v_add_f32_e64 v67, s64, -1.0
  0c4c: v_and_b32_e32 v72, -2, v14
  0c50: v_and_b32_e32 v73, -2, v13
  0c54: v_max_f32_e32 v76, 0x3727c5ac, v8                    ; 0x3727c5ac=1e-05f
  0c5c: v_cvt_u32_f32_e32 v52, v52
  0c60: v_cvt_u32_f32_e32 v67, v67
  0c64: v_add_nc_u32_e32 v74, 2, v72
  0c68: v_add_nc_u32_e32 v75, 2, v73
  0c6c: v_mul_legacy_f32_e32 v76, 0x3e000000, v76            ; 0x3e000000=0.125f
  0c74: v_and_b32_e32 v69, 63, v69
  0c78: v_and_b32_e32 v68, 63, v68
  0c7c: v_min_u32_e32 v74, v52, v74
  0c80: v_min_u32_e32 v75, v67, v75
  0c84: v_min_u32_e32 v67, v67, v73
  0c88: v_min_u32_e32 v52, v52, v72
  0c8c: v_cvt_f32_ubyte0_e32 v69, v69
  0c90: v_and_b32_e32 v71, 63, v71
  0c94: v_cvt_f32_ubyte0_e32 v68, v68
  0c98: s_waitcnt lgkmcnt(0)
  0c9c: image_load v72, [v75,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0ca8: image_load v73, [v67,v52], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0cb4: image_load v67, [v67,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0cc0: image_load v52, [v75,v52], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0ccc: v_nop
  0cd0: s_buffer_load_dwordx8 s[16:23], s[68:71], 28
  0cd8: v_mul_legacy_f32_e32 v74, 0.5, v53
  0cdc: v_mul_legacy_f32_e32 v75, 0.5, v54
  0ce0: v_mul_legacy_f32_e64 v69, 0x3c820821, v69 clamp      ; 0x3c820821=0.01587302f
  0cec: v_and_b32_e32 v70, 63, v70
  0cf0: v_cvt_f32_ubyte0_e32 v71, v71
  0cf4: v_fract_f32_e32 v74, v74
  0cf8: v_fract_f32_e32 v75, v75
  0cfc: v_mul_legacy_f32_e64 v68, 0x3c820821, v68 clamp      ; 0x3c820821=0.01587302f
  0d08: v_cvt_f32_ubyte0_e32 v70, v70
  0d0c: v_mul_legacy_f32_e64 v71, 0x3c820821, v71 clamp      ; 0x3c820821=0.01587302f
  0d18: v_sub_f32_e32 v77, 1.0, v74
  0d1c: v_sub_f32_e32 v78, 1.0, v75
  0d20: v_mul_legacy_f32_e32 v79, v75, v74
  0d24: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0d2c: v_mul_legacy_f32_e32 v75, v77, v75
  0d30: v_mul_legacy_f32_e32 v77, v78, v77
  0d34: v_mul_legacy_f32_e32 v74, v78, v74
  0d38: s_waitcnt lgkmcnt(0)
  0d3c: s_buffer_load_dwordx2 s[24:25], s[4:7], 0x1e4
  0d44: s_waitcnt vmcnt(3)
  0d48: v_fma_f32 v72, v56, v72, s22
  0d50: s_waitcnt vmcnt(2)
  0d54: v_fma_f32 v73, v56, v73, s22
  0d5c: s_waitcnt vmcnt(1)
  0d60: v_fma_f32 v67, v56, v67, s22
  0d68: s_waitcnt vmcnt(0)
  0d6c: v_fma_f32 v52, v56, v52, s22
  0d74: v_rcp_f32_e32 v72, v72
  0d78: v_rcp_f32_e32 v73, v73
  0d7c: v_rcp_f32_e32 v67, v67
  0d80: v_fma_f32 v72, v55, v72, -v8
  0d88: v_rcp_f32_e32 v52, v52
  0d8c: v_cmp_lt_f32_e64 s2, |v72|, v76
  0d94: v_fma_f32 v73, v55, v73, -v8
  0d9c: v_fma_f32 v67, v55, v67, -v8
  0da4: v_cndmask_b32_e64 v72, 0, 1.0, s2
  0dac: v_cmp_lt_f32_e64 s2, |v73|, v76
  0db4: v_fma_f32 v52, v55, v52, -v8
  0dbc: v_mul_legacy_f32_e32 v72, v79, v72
  0dc0: v_cndmask_b32_e64 v73, 0, 1.0, s2
  0dc8: v_cmp_lt_f32_e64 s2, |v67|, v76
  0dd0: v_mul_legacy_f32_e32 v69, v69, v72
  0dd4: v_mul_legacy_f32_e32 v73, v77, v73
  0dd8: v_cndmask_b32_e64 v67, 0, 1.0, s2
  0de0: v_cmp_lt_f32_e64 s2, |v52|, v76
  0de8: v_mul_legacy_f32_e32 v61, v61, v72
  0dec: v_mul_legacy_f32_e32 v66, v66, v72
  0df0: v_mul_legacy_f32_e32 v76, v75, v67
  0df4: v_cndmask_b32_e64 v52, 0, 1.0, s2
  0dfc: v_fma_f32 v67, v75, v67, v72
  0e04: s_mov_b32 s2, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  0e0c: v_fmac_f32_e32 v69, v68, v76
  0e10: v_fma_f32 v75, v74, v52, v73
  0e18: v_mul_legacy_f32_e64 v68, 0x3c820821, v70 clamp      ; 0x3c820821=0.01587302f
  0e24: v_mul_legacy_f32_e32 v52, v74, v52
  0e28: v_fmac_f32_e32 v61, v60, v76
  0e2c: v_fmac_f32_e32 v69, v71, v73
  0e30: v_add_f32_e32 v67, v67, v75
  0e34: v_fmac_f32_e32 v66, v64, v76
  0e38: v_fmac_f32_e32 v61, v62, v73
  0e3c: v_fmac_f32_e32 v69, v68, v52
  0e40: v_rcp_f32_e32 v67, v67
  0e44: v_fmac_f32_e32 v66, v65, v73
  0e48: v_fmac_f32_e32 v61, v58, v52
  0e4c: v_fmac_f32_e32 v66, v63, v52
  0e50: v_mul_legacy_f32_e64 v68, v69, v67 clamp
  0e58: v_mad_legacy_f32 v58, -v69, v67, 1.0 clamp
  0e60: v_mul_legacy_f32_e64 v52, v61, v67 clamp
  0e68: v_mul_legacy_f32_e64 v61, v66, v67 clamp
  0e70: v_add_f32_e32 v70, 0x3e4ccccd, v68                   ; 0x3e4ccccd=0.2f
  0e78: v_mul_legacy_f32_e32 v52, s12, v52
  0e7c: v_mul_legacy_f32_e32 v70, v70, v70
  0e80: v_rcp_f32_e32 v60, v70
  0e84: v_fma_f32 v60, v60, s2, 0xbcea4a8c                   ; 0xbcea4a8c=-0.0286f
  0e90: v_sub_f32_e32 v60, v60, v58
  0e94: s_waitcnt lgkmcnt(0)
  0e98: v_fma_f32 v60, s25, v60, v58
  0ea0: v_mul_legacy_f32_e32 v58, v58, v61
  0ea4: v_mul_legacy_f32_e32 v67, v52, v60
  0ea8: v_mul_legacy_f32_e32 v52, s13, v58
  0eac: v_cmp_lt_f32_e32 vcc_lo, 0, v67
  0eb0: v_cmp_lt_f32_e64 s2, 0, v52
  0eb8: s_or_b32 s2, vcc_lo, s2
  0ebc: s_and_saveexec_b32 s3, s2
  0ec0: s_cbranch_execz 0x6b                                 ; -> L_1070
  0ec4: s_load_dwordx4 s[4:7], s[8:9], 0x300
  0ecc: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  0ed4: v_add_f32_e64 v61, |v5|, -0.5 clamp mul:2
  0edc: v_fma_f32 v60, -s24, v68, -0.5
  0ee4: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0eec: s_mov_b32 s29, 0xc00000
  0ef4: s_mov_b32 s28, 0
  0ef8: s_mov_b32 s31, 0
  0efc: v_exp_f32_e32 v60, v60
  0f00: v_mul_legacy_f32_e32 v60, v60, v59
  0f04: s_waitcnt lgkmcnt(0)
  0f08: s_buffer_load_dword s25, s[4:7], 0x5f0
  0f10: s_buffer_load_dword s2, s[4:7], 0x608
  0f18: s_waitcnt lgkmcnt(0)
  0f1c: s_and_b32 s4, s25, 63
  0f20: v_cvt_f32_ubyte0_e32 v58, s4
  0f24: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  0f2c: v_mul_legacy_f32_e32 v58, 0x40b2d2d8, v58            ; 0x40b2d2d8=5.588238f
  0f34: v_add_f32_e32 v54, v58, v54
  0f38: v_add_f32_e32 v53, v58, v53
  0f3c: v_add_f32_e64 v58, |v6|, -0.5 clamp mul:2
  0f44: v_mul_legacy_f32_e32 v54, 0x3bbf4590, v54            ; 0x3bbf4590=0.00583715f
  0f4c: v_fmac_f32_e32 v54, 0x3d897143, v53                  ; 0x3d897143=0.06711056f
  0f54: v_add_f32_e64 v53, |v7|, -0.5 clamp mul:2
  0f5c: s_waitcnt lgkmcnt(0)
  0f60: s_buffer_load_dword s33, s[4:7], 0x75c
  0f68: s_buffer_load_dwordx4 s[24:27], s[4:7], 0x764
  0f70: v_fract_f32_e32 v54, v54
  0f74: v_add_f32_e32 v53, v58, v53
  0f78: v_mul_legacy_f32_e32 v54, 0x4253ee82, v54            ; 0x4253ee82=52.98292f
  0f80: v_add_f32_e32 v61, v53, v61
  0f84: v_fract_f32_e32 v54, v54
  0f88: v_mul_legacy_f32_e32 v54, v61, v54
  0f8c: v_mul_legacy_f32_e64 v61, 0x3cc391d1, s2             ; 0x3cc391d1=0.02387324f
  0f98: v_cmp_lt_f32_e64 s2, v54, v53
  0fa0: v_cmp_lt_f32_e32 vcc_lo, v54, v58
  0fa4: s_or_b32 s2, vcc_lo, s2
  0fa8: v_cndmask_b32_e64 v58, v57, v60, s2
  0fb0: v_cndmask_b32_e32 v57, v21, v57, vcc_lo
  0fb4: s_buffer_load_dword s2, s[4:7], 0xacc
  0fbc: s_waitcnt lgkmcnt(0)
  0fc0: v_fma_f32 v53, s24, v58, v61
  0fc8: v_mul_legacy_f32_e32 v54, s24, v57
  0fcc: v_fma_f32 v62, s24, v57, 0.5
  0fd4: v_fma_f32 v57, s24, v57, v61
  0fdc: v_fma_f32 v63, s24, v58, 0.5
  0fe4: v_mul_legacy_f32_e32 v53, 0x3d99999a, v53            ; 0x3d99999a=0.075f
  0fec: v_mul_legacy_f32_e32 v54, 0x3d99999a, v54            ; 0x3d99999a=0.075f
  0ff4: v_subrev_f32_e32 v61, v61, v62
  0ff8: image_sample_lz v[53:54], [v54,v53], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  1004: v_nop
  1008: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  1010: v_mul_legacy_f32_e32 v60, s2, v68
  1014: v_fma_f32 v60, v60, s26, 1.0
  101c: v_log_f32_e32 v60, v60
  1020: v_max_f32_e32 v60, 0, v60
  1024: s_waitcnt vmcnt(0)
  1028: v_fma_f32 v58, s24, v58, v54
  1030: v_add_f32_e32 v57, v57, v53
  1034: v_sub_f32_e32 v54, v63, v54
  1038: v_sub_f32_e32 v53, v61, v53
  103c: s_waitcnt lgkmcnt(0)
  1040: image_sample_l v53, [v53,v54,v60], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  104c: image_sample_l v54, [v57,v58,v60], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1058: s_waitcnt vmcnt(0)
  105c: v_add_f32_e64 v53, v53, v54 div:2
  1064: v_mul_legacy_f32_e32 v53, s33, v53
  1068: v_mul_legacy_f32_e32 v52, v53, v52
  106c: v_mul_legacy_f32_e32 v67, v53, v67
L_1070:
  1070: s_mov_b32 exec_lo, s3
L_1074:
  1074: s_andn2_b32 exec_lo, s32, exec_lo
  1078: s_cbranch_execz 0x11d                                ; -> L_14f0
  107c: v_cmp_lt_f32_e32 vcc_lo, 0, v66
  1080: v_cmp_lt_f32_e64 s3, 0, v64
  1088: v_mov_b32_e32 v52, 0
  108c: v_cmp_lt_f32_e64 s2, 0, v63
  1094: v_cmp_lt_f32_e64 s4, 0, v65
  109c: s_or_b32 s3, s3, vcc_lo
  10a0: v_mov_b32_e32 v67, v52
  10a4: s_or_b32 s2, s3, s2
  10a8: s_or_b32 s2, s2, s4
  10ac: s_and_saveexec_b32 s3, s2
  10b0: s_cbranch_execz 0x10f                                ; -> L_14f0
  10b4: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  10bc: v_add_f32_e64 v52, s65, -1.0
  10c4: v_add_f32_e64 v67, s64, -1.0
  10cc: v_and_b32_e32 v72, -2, v14
  10d0: v_and_b32_e32 v73, -2, v13
  10d4: v_max_f32_e32 v76, 0x3727c5ac, v8                    ; 0x3727c5ac=1e-05f
  10dc: v_cvt_u32_f32_e32 v52, v52
  10e0: v_cvt_u32_f32_e32 v67, v67
  10e4: v_add_nc_u32_e32 v74, 2, v72
  10e8: v_add_nc_u32_e32 v75, 2, v73
  10ec: v_mul_legacy_f32_e32 v76, 0x3e000000, v76            ; 0x3e000000=0.125f
  10f4: v_and_b32_e32 v69, 63, v69
  10f8: v_and_b32_e32 v68, 63, v68
  10fc: v_min_u32_e32 v74, v52, v74
  1100: v_min_u32_e32 v75, v67, v75
  1104: v_min_u32_e32 v67, v67, v73
  1108: v_min_u32_e32 v52, v52, v72
  110c: v_cvt_f32_ubyte0_e32 v69, v69
  1110: v_and_b32_e32 v71, 63, v71
  1114: v_cvt_f32_ubyte0_e32 v68, v68
  1118: s_waitcnt lgkmcnt(0)
  111c: image_load v72, [v75,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1128: image_load v73, [v67,v52], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1134: image_load v67, [v67,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1140: image_load v52, [v75,v52], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  114c: v_nop
  1150: s_buffer_load_dwordx8 s[16:23], s[68:71], 28
  1158: v_mul_legacy_f32_e32 v74, 0.5, v53
  115c: v_mul_legacy_f32_e32 v75, 0.5, v54
  1160: v_and_b32_e32 v70, 63, v70
  1164: v_cvt_f32_ubyte0_e32 v71, v71
  1168: v_mul_legacy_f32_e64 v68, 0x3c820821, v68 clamp      ; 0x3c820821=0.01587302f
  1174: v_fract_f32_e32 v74, v74
  1178: v_fract_f32_e32 v75, v75
  117c: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  1184: v_sub_f32_e32 v77, 1.0, v74
  1188: v_mul_legacy_f32_e32 v78, v75, v74
  118c: s_waitcnt lgkmcnt(0)
  1190: s_buffer_load_dwordx2 s[24:25], s[4:7], 0x1e4
  1198: s_waitcnt vmcnt(3)
  119c: v_fma_f32 v72, v56, v72, s22
  11a4: s_waitcnt vmcnt(2)
  11a8: v_fma_f32 v73, v56, v73, s22
  11b0: s_waitcnt vmcnt(1)
  11b4: v_fma_f32 v67, v56, v67, s22
  11bc: s_waitcnt vmcnt(0)
  11c0: v_fma_f32 v52, v56, v52, s22
  11c8: v_rcp_f32_e32 v56, v72
  11cc: v_sub_f32_e32 v72, 1.0, v75
  11d0: v_mul_legacy_f32_e32 v75, v77, v75
  11d4: v_rcp_f32_e32 v73, v73
  11d8: v_mul_legacy_f32_e32 v74, v72, v74
  11dc: v_mul_legacy_f32_e32 v72, v72, v77
  11e0: v_rcp_f32_e32 v67, v67
  11e4: v_fma_f32 v56, v55, v56, -v8
  11ec: v_rcp_f32_e32 v52, v52
  11f0: v_fma_f32 v73, v55, v73, -v8
  11f8: v_cmp_lt_f32_e64 s2, |v56|, v76
  1200: v_fma_f32 v67, v55, v67, -v8
  1208: v_fma_f32 v52, v55, v52, -v8
  1210: v_cndmask_b32_e64 v55, 0, 1.0, s2
  1218: v_cmp_lt_f32_e64 s2, |v73|, v76
  1220: v_mul_legacy_f32_e32 v73, v78, v55
  1224: v_cndmask_b32_e64 v56, 0, 1.0, s2
  122c: v_cmp_lt_f32_e64 s2, |v67|, v76
  1234: v_mul_legacy_f32_e64 v55, 0x3c820821, v69 clamp      ; 0x3c820821=0.01587302f
  1240: v_mul_legacy_f32_e32 v61, v61, v73
  1244: v_mul_legacy_f32_e32 v56, v72, v56
  1248: v_cndmask_b32_e64 v67, 0, 1.0, s2
  1250: v_cmp_lt_f32_e64 s2, |v52|, v76
  1258: v_mul_legacy_f32_e32 v66, v66, v73
  125c: v_mul_legacy_f32_e32 v69, v75, v67
  1260: v_cndmask_b32_e64 v52, 0, 1.0, s2
  1268: v_fma_f32 v67, v75, v67, v73
  1270: v_mul_legacy_f32_e32 v75, v55, v73
  1274: v_cvt_f32_ubyte0_e32 v55, v70
  1278: v_mul_legacy_f32_e64 v70, 0x3c820821, v71 clamp      ; 0x3c820821=0.01587302f
  1284: v_fma_f32 v72, v74, v52, v56
  128c: v_mul_legacy_f32_e32 v52, v74, v52
  1290: v_fmac_f32_e32 v75, v68, v69
  1294: v_mul_legacy_f32_e64 v55, 0x3c820821, v55 clamp      ; 0x3c820821=0.01587302f
  12a0: v_fmac_f32_e32 v61, v60, v69
  12a4: v_add_f32_e32 v67, v67, v72
  12a8: v_fmac_f32_e32 v66, v64, v69
  12ac: v_fmac_f32_e32 v75, v70, v56
  12b0: s_mov_b32 s2, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  12b8: v_fmac_f32_e32 v61, v62, v56
  12bc: v_rcp_f32_e32 v67, v67
  12c0: v_fmac_f32_e32 v66, v65, v56
  12c4: v_fmac_f32_e32 v75, v55, v52
  12c8: v_fmac_f32_e32 v61, v58, v52
  12cc: v_fmac_f32_e32 v66, v63, v52
  12d0: v_mul_legacy_f32_e64 v55, v75, v67 clamp
  12d8: v_mad_legacy_f32 v56, -v75, v67, 1.0 clamp
  12e0: v_mul_legacy_f32_e64 v52, v61, v67 clamp
  12e8: v_add_f32_e32 v68, 0x3e4ccccd, v55                   ; 0x3e4ccccd=0.2f
  12f0: v_mul_legacy_f32_e32 v52, s12, v52
  12f4: v_mul_legacy_f32_e32 v68, v68, v68
  12f8: v_rcp_f32_e32 v60, v68
  12fc: v_fma_f32 v58, v60, s2, 0xbcea4a8c                   ; 0xbcea4a8c=-0.0286f
  1308: v_mul_legacy_f32_e64 v60, v66, v67 clamp
  1310: v_sub_f32_e32 v58, v58, v56
  1314: s_waitcnt lgkmcnt(0)
  1318: v_fma_f32 v58, s25, v58, v56
  1320: v_mul_legacy_f32_e32 v56, v56, v60
  1324: v_mul_legacy_f32_e32 v67, v52, v58
  1328: v_mul_legacy_f32_e32 v52, s13, v56
  132c: v_cmp_lt_f32_e32 vcc_lo, 0, v67
  1330: v_cmp_lt_f32_e64 s2, 0, v52
  1338: s_or_b32 s2, vcc_lo, s2
  133c: s_and_saveexec_b32 s12, s2
  1340: s_cbranch_execz 0x6b                                 ; -> L_14f0
  1344: s_load_dwordx4 s[4:7], s[8:9], 0x300
  134c: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  1354: v_add_f32_e64 v60, |v5|, -0.5 clamp mul:2
  135c: v_fma_f32 v58, -s24, v55, -0.5
  1364: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  136c: s_mov_b32 s29, 0xc00000
  1374: s_mov_b32 s28, 0
  1378: s_mov_b32 s31, 0
  137c: v_exp_f32_e32 v58, v58
  1380: v_mul_legacy_f32_e32 v58, v58, v59
  1384: s_waitcnt lgkmcnt(0)
  1388: s_buffer_load_dword s13, s[4:7], 0x5f0
  1390: s_buffer_load_dword s2, s[4:7], 0x608
  1398: s_waitcnt lgkmcnt(0)
  139c: s_and_b32 s4, s13, 63
  13a0: v_cvt_f32_ubyte0_e32 v56, s4
  13a4: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  13ac: v_mul_legacy_f32_e32 v56, 0x40b2d2d8, v56            ; 0x40b2d2d8=5.588238f
  13b4: v_add_f32_e32 v54, v56, v54
  13b8: v_add_f32_e32 v53, v56, v53
  13bc: v_add_f32_e64 v56, |v6|, -0.5 clamp mul:2
  13c4: v_mul_legacy_f32_e32 v54, 0x3bbf4590, v54            ; 0x3bbf4590=0.00583715f
  13cc: v_fmac_f32_e32 v54, 0x3d897143, v53                  ; 0x3d897143=0.06711056f
  13d4: v_add_f32_e64 v53, |v7|, -0.5 clamp mul:2
  13dc: s_waitcnt lgkmcnt(0)
  13e0: s_buffer_load_dword s13, s[4:7], 0x75c
  13e8: s_buffer_load_dwordx4 s[24:27], s[4:7], 0x764
  13f0: v_fract_f32_e32 v54, v54
  13f4: v_add_f32_e32 v53, v56, v53
  13f8: v_mul_legacy_f32_e32 v54, 0x4253ee82, v54            ; 0x4253ee82=52.98292f
  1400: v_add_f32_e32 v60, v53, v60
  1404: v_fract_f32_e32 v54, v54
  1408: v_mul_legacy_f32_e32 v54, v60, v54
  140c: v_mul_legacy_f32_e64 v60, 0x3cc391d1, s2             ; 0x3cc391d1=0.02387324f
  1418: v_cmp_lt_f32_e64 s2, v54, v53
  1420: v_cmp_lt_f32_e32 vcc_lo, v54, v56
  1424: s_or_b32 s2, vcc_lo, s2
  1428: v_cndmask_b32_e64 v56, v57, v58, s2
  1430: v_cndmask_b32_e32 v57, v21, v57, vcc_lo
  1434: s_buffer_load_dword s2, s[4:7], 0xacc
  143c: s_waitcnt lgkmcnt(0)
  1440: v_fma_f32 v53, s24, v56, v60
  1448: v_mul_legacy_f32_e32 v54, s24, v57
  144c: v_fma_f32 v58, s24, v57, 0.5
  1454: v_fma_f32 v61, s24, v56, 0.5
  145c: v_fma_f32 v57, s24, v57, v60
  1464: v_mul_legacy_f32_e32 v53, 0x3d99999a, v53            ; 0x3d99999a=0.075f
  146c: v_mul_legacy_f32_e32 v54, 0x3d99999a, v54            ; 0x3d99999a=0.075f
  1474: v_subrev_f32_e32 v58, v60, v58
  1478: image_sample_lz v[53:54], [v54,v53], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  1484: v_nop
  1488: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  1490: v_mul_legacy_f32_e32 v55, s2, v55
  1494: v_fma_f32 v55, v55, s26, 1.0
  149c: v_log_f32_e32 v55, v55
  14a0: v_max_f32_e32 v55, 0, v55
  14a4: s_waitcnt vmcnt(0)
  14a8: v_fma_f32 v56, s24, v56, v54
  14b0: v_add_f32_e32 v57, v57, v53
  14b4: v_sub_f32_e32 v54, v61, v54
  14b8: v_sub_f32_e32 v53, v58, v53
  14bc: s_waitcnt lgkmcnt(0)
  14c0: image_sample_l v53, [v53,v54,v55], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  14cc: image_sample_l v54, [v57,v56,v55], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  14d8: s_waitcnt vmcnt(0)
  14dc: v_add_f32_e64 v53, v53, v54 div:2
  14e4: v_mul_legacy_f32_e32 v53, s13, v53
  14e8: v_mul_legacy_f32_e32 v52, v53, v52
  14ec: v_mul_legacy_f32_e32 v67, v53, v67
L_14f0:
  14f0: s_mov_b32 exec_lo, s32
L_14f4:
  14f4: v_mov_b32_e32 v56, 0
  14f8: s_mov_b32 s2, exec_lo
  14fc: v_mov_b32_e32 v57, v56
  1500: v_mov_b32_e32 v58, v56
  1504: v_cmpx_lt_f32_e32 0, v67
  1508: s_cbranch_execz 64                                   ; -> L_160c
  150c: v_mul_legacy_f32_e32 v53, 0x3903126f, v59            ; 0x3903126f=0.000125f
  1514: s_load_dwordx4 s[24:27], s[8:9], 0x3a0
  151c: s_load_dwordx8 s[16:23], s[8:9], 0x1320
  1524: s_movk_i32 s40, 0x92
  1528: s_mov_b32 s41, 0xc00000
  1530: v_log_f32_e32 v53, v53
  1534: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  153c: s_mov_b32 s43, 0
  1540: s_load_dwordx4 s[4:7], s[10:11], null
  1548: v_mul_legacy_f32_e32 v56, 0x3ea2f983, v67            ; 0x3ea2f983=0.3183099f
  1550: v_mul_legacy_f32_e32 v53, 0x3e800000, v53            ; 0x3e800000=0.25f
  1558: v_exp_f32_e32 v53, v53
  155c: s_waitcnt lgkmcnt(0)
  1560: s_buffer_load_dword s3, s[24:27], 84
  1568: s_buffer_load_dwordx4 s[28:31], s[4:7], 0x110
  1570: s_buffer_load_dwordx4 s[4:7], s[4:7], 0x12c
  1578: image_sample_lz v[53:55], v53, s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_1D
  1580: s_waitcnt lgkmcnt(0)
  1584: v_add_f32_e64 v57, s30, s30
  158c: v_mul_legacy_f32_e64 v58, -s29, v7
  1594: v_mul_legacy_f32_e64 v59, s3, s4
  159c: v_mul_legacy_f32_e64 v60, s3, s5
  15a4: v_mul_legacy_f32_e64 v61, s3, s6
  15ac: v_sub_f32_e32 v57, s30, v57
  15b0: v_fmac_f32_e64 v58, -s28, v6
  15b8: v_sub_f32_e32 v62, 0, v57
  15bc: v_fmac_f32_e64 v58, -v57, v5 clamp
  15c4: v_sub_f32_e64 v57, 1.0, |v62|
  15cc: v_mul_legacy_f32_e32 v56, v56, v58
  15d0: v_mul_legacy_f32_e32 v58, v57, v57
  15d4: v_mul_legacy_f32_e32 v57, 0x3f7ae148, v57            ; 0x3f7ae148=0.98f
  15dc: v_mul_legacy_f32_e32 v58, v58, v58
  15e0: v_mul_legacy_f32_e32 v57, v57, v58
  15e4: v_add_f32_e32 v57, 0x3ca3d70a, v57                   ; 0x3ca3d70a=0.02f
  15ec: v_mul_legacy_f32_e32 v56, v57, v56
  15f0: s_waitcnt vmcnt(0)
  15f4: v_mul_legacy_f32_e32 v53, v59, v53
  15f8: v_mul_legacy_f32_e32 v54, v60, v54
  15fc: v_mul_legacy_f32_e32 v55, v61, v55
  1600: v_mul_legacy_f32_e32 v58, v53, v56
  1604: v_mul_legacy_f32_e32 v57, v54, v56
  1608: v_mul_legacy_f32_e32 v56, v55, v56
L_160c:
  160c: s_mov_b32 exec_lo, s2
  1610: s_load_dwordx8 s[16:23], s[10:11], 0x140
  1618: v_mul_legacy_f32_e32 v53, 0x3e000000, v26            ; 0x3e000000=0.125f
  1620: v_mul_legacy_f32_e32 v54, 0x3e000000, v25            ; 0x3e000000=0.125f
  1628: s_mov_b32 s12, exec_lo
  162c: v_cvt_u32_f32_e32 v62, v53
  1630: v_mov_b32_e32 v53, 0
  1634: v_cvt_u32_f32_e32 v63, v54
  1638: v_mov_b32_e32 v54, v53
  163c: v_mov_b32_e32 v55, v53
  1640: v_mov_b32_e32 v59, v53
  1644: v_mov_b32_e32 v60, v53
  1648: v_mov_b32_e32 v61, v53
  164c: s_waitcnt lgkmcnt(0)
  1650: image_load v64, [v62,v63,v53], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  165c: s_waitcnt vmcnt(0)
  1660: v_cmpx_ne_u32_e32 -1, v64
  1664: s_cbranch_execz 0xa42                                ; -> L_3f70
  1668: v_and_b32_e32 v53, 0xffff, v64
  1670: v_lshrrev_b32_e32 v54, 16, v64
  1674: s_or_saveexec_b32 s3, -1
  1678: v_cndmask_b32_e64 v0, -1, v53, s3
  1680: v_min_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  1688: v_min_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  1690: v_min_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  1698: v_min_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  16a0: v_permlanex16_b32 v1, v0, 0, 0
  16a8: v_min_u32_e32 v0, v1, v0
  16ac: v_readlane_b32 s2, v0, 0
  16b4: s_mov_b32 exec_lo, s3
  16b8: s_or_saveexec_b32 s3, -1
  16bc: v_cndmask_b32_e64 v0, 0, v54, s3
  16c4: v_max_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  16cc: v_max_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  16d4: v_max_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  16dc: v_max_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  16e4: v_permlanex16_b32 v1, v0, 0, 0
  16ec: v_max_u32_e32 v0, v1, v0
  16f0: v_readlane_b32 s94, v0, 0
  16f8: s_mov_b32 exec_lo, s3
  16fc: v_mov_b32_e32 v53, 0
  1700: s_cmp_gt_u32 s2, s94
  1704: s_cbranch_scc1 0xa15                                 ; -> L_3f5c
  1708: v_mov_b32_e32 v53, 0
  170c: v_mov_b32_e32 v64, s2
  1710: s_mov_b32 s55, 0
  1714: s_mov_b32 s54, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  171c: s_mov_b32 s53, 0xc00000
  1724: v_mov_b32_e32 v54, v53
  1728: v_mov_b32_e32 v55, v53
  172c: v_mov_b32_e32 v59, v53
  1730: v_mov_b32_e32 v60, v53
  1734: v_mov_b32_e32 v61, v53
  1738: s_movk_i32 s52, 0x92
  173c: s_branch 2                                           ; -> L_1748
L_1740:
  1740: v_mov_b32_e32 v64, s60
  1744: s_nop 0
L_1748:
  1748: s_load_dwordx8 s[16:23], s[10:11], 0x140
  1750: v_readfirstlane_b32 s61, v64
  1754: s_add_i32 s60, s61, 1
  1758: v_mov_b32_e32 v64, s60
  175c: s_waitcnt lgkmcnt(0)
  1760: image_load v64, [v62,v63,v64], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  176c: s_or_saveexec_b32 s2, -1
  1770: s_waitcnt vmcnt(0)
  1774: v_cndmask_b32_e64 v0, 0, v64, s2
  177c: v_or_b32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  1784: v_or_b32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  178c: v_or_b32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  1794: v_or_b32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  179c: v_permlanex16_b32 v1, v0, 0, 0
  17a4: v_or_b32_e32 v0, v1, v0
  17a8: v_readlane_b32 s3, v0, 0
  17b0: s_mov_b32 exec_lo, s2
  17b4: s_cmp_eq_u32 s3, 0
  17b8: s_cbranch_scc1 0x9e5                                 ; -> L_3f50
  17bc: s_nop 0
  17c0: v_mov_b32_e32 v65, s3
  17c4: s_branch 2                                           ; -> L_17d0
L_17c8:
  17c8: v_mov_b32_e32 v65, s2
  17cc: s_nop 0
L_17d0:
  17d0: v_readfirstlane_b32 s62, v65
  17d4: s_mov_b32 s68, exec_lo
  17d8: s_ff1_i32_b32 s84, s62
  17dc: s_and_b32 s2, s84, 31
  17e0: s_lshl_b32 s63, 1, s2
  17e4: v_and_b32_e32 v65, s63, v64
  17e8: v_cmpx_ne_u32_e32 0, v65
  17ec: s_cbranch_execz 0x9d4                                ; -> L_3f40
  17f0: s_load_dwordx4 s[32:35], s[8:9], 0x360
  17f8: s_lshl_b32 s2, s61, 5
  17fc: v_mov_b32_e32 v72, v50
  1800: s_add_i32 s84, s84, s2
  1804: v_mov_b32_e32 v66, v49
  1808: s_lshl_b32 s69, s84, 9
  180c: v_mov_b32_e32 v82, v32
  1810: s_or_b32 s30, s69, 64
  1814: s_waitcnt lgkmcnt(0)
  1818: s_buffer_load_dwordx4 s[4:7], s[32:35], s30
  1820: s_waitcnt lgkmcnt(0)
  1824: v_cvt_f32_ubyte3_e32 v65, s7
  1828: v_mul_legacy_f32_e32 v67, 0x3b808081, v65            ; 0x3b808081=0.003921569f
  1830: v_mov_b32_e32 v65, v48
  1834: v_cmp_ge_f32_e64 s2, 0, v67
  183c: s_and_b32 vcc_lo, exec_lo, s2
  1840: s_cbranch_vccnz 17                                   ; -> L_1888
  1844: s_nop 0
  1848: v_sub_f32_e32 v65, 1.0, v32
  184c: v_fma_f32 v82, v67, v65, v32
  1854: v_mul_legacy_f32_e32 v65, v82, v82
  1858: v_max_f32_e32 v65, 0x3a83126f, v65                   ; 0x3a83126f=0.001f
  1860: v_mul_legacy_f32_e32 v66, v65, v65
  1864: v_fma_f32 v67, -v65, v65, 1.0
  186c: v_fmac_f32_e32 v66, v47, v67
  1870: v_add_f32_e32 v67, 0xbda3d70a, v82                   ; 0xbda3d70a=-0.08f
  1878: v_sqrt_f32_e32 v66, v66
  187c: v_mul_legacy_f32_e64 v72, 0x3f8b2164, v67 clamp      ; 0x3f8b2164=1.086957f
L_1888:
  1888: s_load_dwordx4 s[24:27], s[8:9], 0x360
  1890: s_add_i32 s2, s69, 32
  1894: s_buffer_load_dwordx8 s[16:23], s[32:35], s69
  189c: s_waitcnt lgkmcnt(0)
  18a0: s_buffer_load_dwordx4 s[48:51], s[24:27], s2
  18a8: v_cvt_f32_f16_e32 v68, s21
  18ac: v_cvt_f32_f16_sdwa v70, s21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  18b4: v_cvt_f32_f16_e32 v71, s22
  18b8: v_sub_f32_e32 v76, s17, v18
  18bc: s_and_b32 s3, 0x20000, s22
  18c4: v_mul_legacy_f32_e32 v67, v68, v68
  18c8: v_mul_legacy_f32_e32 v69, v70, v70
  18cc: v_mul_legacy_f32_e32 v77, v71, v71
  18d0: v_add_f32_e32 v67, v69, v67
  18d4: v_mul_legacy_f32_e32 v69, v76, v76
  18d8: v_add_f32_e32 v67, v77, v67
  18dc: s_waitcnt lgkmcnt(0)
  18e0: s_lshr_b32 s2, s48, 16
  18e4: v_cvt_f32_f16_e32 v73, s48
  18e8: v_cvt_f32_f16_e32 v78, s2
  18ec: v_cvt_f32_f16_e32 v79, s49
  18f0: v_rsq_f32_e32 v81, v67
  18f4: s_lshr_b32 s2, s51, 16
  18f8: v_mul_legacy_f32_e32 v74, v73, v73
  18fc: v_mul_legacy_f32_e32 v75, v78, v78
  1900: v_mul_legacy_f32_e32 v80, v79, v79
  1904: v_cvt_f32_f16_e32 v83, s51
  1908: v_cvt_f32_f16_e32 v85, s2
  190c: s_cmp_eq_u32 s3, 0
  1910: v_add_f32_e32 v74, v75, v74
  1914: v_sub_f32_e32 v75, s16, v17
  1918: v_mul_legacy_f32_e32 v68, v68, v81
  191c: v_mul_legacy_f32_e32 v70, v70, v81
  1920: v_mul_legacy_f32_e32 v71, v71, v81
  1924: v_add_f32_e32 v77, v80, v74
  1928: v_and_b32_e32 v80, 3, v20
  192c: v_sub_f32_e32 v74, s18, v12
  1930: v_fmac_f32_e32 v69, v75, v75
  1934: v_readfirstlane_b32 s77, v70
  1938: v_readfirstlane_b32 s75, v71
  193c: v_cmp_eq_u32_e32 vcc_lo, 1, v80
  1940: v_rsq_f32_e32 v80, v77
  1944: v_fmac_f32_e32 v69, v74, v74
  1948: v_readfirstlane_b32 s76, v68
  194c: v_lshrrev_b32_e64 v77, 30, s22
  1954: v_readfirstlane_b32 s79, v83
  1958: v_readfirstlane_b32 s31, v85
  195c: v_rsq_f32_e32 v84, v69
  1960: s_cselect_b32 s2, exec_lo, 0
  1964: s_or_b32 s2, vcc_lo, s2
  1968: v_mul_legacy_f32_e32 v79, v79, v80
  196c: v_mul_legacy_f32_e32 v78, v78, v80
  1970: v_mul_legacy_f32_e32 v73, v73, v80
  1974: v_sqrt_f32_e32 v67, v69
  1978: v_readfirstlane_b32 s51, v79
  197c: v_readfirstlane_b32 s71, v78
  1980: v_readfirstlane_b32 s70, v73
  1984: v_mul_legacy_f32_e32 v70, v84, v75
  1988: v_mul_legacy_f32_e64 v68, s51, s77
  1990: v_mul_legacy_f32_e64 v71, s71, s75
  1998: v_mul_legacy_f32_e64 v73, s70, s75
  19a0: v_mul_legacy_f32_e64 v78, s51, s76
  19a8: v_mul_legacy_f32_e64 v79, s71, s76
  19b0: v_mul_legacy_f32_e64 v80, s70, s77
  19b8: v_subrev_f32_e32 v81, v71, v68
  19bc: v_mul_legacy_f32_e32 v71, v84, v76
  19c0: v_subrev_f32_e32 v73, v78, v73
  19c4: v_mul_legacy_f32_e32 v68, v84, v74
  19c8: v_subrev_f32_e32 v78, v80, v79
  19cc: v_readfirstlane_b32 s73, v81
  19d0: v_readfirstlane_b32 s74, v73
  19d4: v_readfirstlane_b32 s72, v78
  19d8: v_mov_b32_e32 v78, 0
  19dc: s_and_saveexec_b32 s3, s2
  19e0: s_cbranch_execz 0x73                                 ; -> L_1bb0
  19e4: s_nop 0
  19e8: s_add_u32 s30, s69, 24
  19ec: v_mov_b32_e32 v78, 0
  19f0: s_buffer_load_dword s2, s[32:35], s30
  19f8: s_waitcnt lgkmcnt(0)
  19fc: v_lshrrev_b32_e64 v73, 26, s2
  1a04: v_and_b32_e32 v73, 1, v73
  1a08: v_cmp_eq_u32_e64 s2, 1, v73
  1a10: s_and_b32 s2, vcc_lo, s2
  1a14: s_xor_b32 s2, s2, -1
  1a18: s_and_saveexec_b32 s20, s2
  1a1c: s_cbranch_execz 0x64                                 ; -> L_1bb0
  1a20: v_mov_b32_e32 v73, 1.0
  1a24: s_and_b32 vcc_lo, exec_lo, s59
  1a28: s_cbranch_vccnz 17                                   ; -> L_1a70
  1a2c: s_nop 0
  1a30: s_add_u32 s30, s69, 24
  1a34: v_sub_f32_e32 v79, 1.0, v27
  1a38: s_buffer_load_dword s2, s[32:35], s30
  1a40: s_waitcnt lgkmcnt(0)
  1a44: v_lshrrev_b32_e64 v73, 22, s2
  1a4c: v_lshrrev_b32_e64 v78, 23, s2
  1a54: v_and_b32_e32 v73, 1, v73
  1a58: v_and_b32_e32 v78, 1, v78
  1a5c: v_cmp_eq_u32_e32 vcc_lo, 1, v73
  1a60: v_cndmask_b32_e32 v73, 1.0, v27, vcc_lo
  1a64: v_cmp_eq_u32_e32 vcc_lo, 1, v78
  1a68: v_cndmask_b32_e32 v73, v73, v79, vcc_lo
  1a6c: s_nop 0
L_1a70:
  1a70: s_add_u32 s30, s69, 24
  1a74: s_mov_b32 s2, 0x1000000
  1a7c: s_buffer_load_dword s16, s[32:35], s30
  1a84: v_mul_legacy_f32_e32 v80, v73, v51
  1a88: v_sub_f32_e32 v78, 1.0, v51
  1a8c: s_waitcnt lgkmcnt(0)
  1a90: v_lshrrev_b32_e64 v79, 20, s16
  1a98: s_and_b32 s2, s2, s16
  1a9c: s_cmp_eq_u32 s2, 0
  1aa0: v_and_b32_e32 v79, 1, v79
  1aa4: s_cselect_b32 vcc_lo, exec_lo, 0
  1aa8: v_cmp_eq_u32_e64 s2, 1, v79
  1ab0: v_lshrrev_b32_e64 v79, 21, s16
  1ab8: v_cndmask_b32_e64 v73, v73, v80, s2
  1ac0: v_and_b32_e32 v79, 1, v79
  1ac4: v_mul_legacy_f32_e32 v78, v73, v78
  1ac8: v_cmp_eq_u32_e64 s2, 1, v79
  1ad0: v_cndmask_b32_e64 v78, v73, v78, s2
  1ad8: s_cbranch_vccnz 53                                   ; -> L_1bb0
  1adc: s_nop 0
  1ae0: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1ae8: s_add_i32 s30, s69, 60
  1aec: v_mov_b32_e32 v73, 1.0
  1af0: s_waitcnt lgkmcnt(0)
  1af4: s_buffer_load_dword s2, s[16:19], s30
  1afc: s_mov_b32 s16, 0x1000000
  1b04: s_waitcnt lgkmcnt(0)
  1b08: s_cmp_lt_u32 s2, s16
  1b0c: s_cbranch_scc1 28                                    ; -> L_1b80
  1b10: v_mov_b32_e32 v73, 1.0
  1b14: s_mov_b32 s22, 0
L_1b18:
  1b18: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1b20: s_lshl_b32 s21, s22, 5
  1b24: s_add_i32 s22, s22, 1
  1b28: s_or_b32 s21, s21, 16
  1b2c: s_add_i32 s30, s21, 0x90
  1b34: s_add_i32 s21, s69, s30
  1b38: s_waitcnt lgkmcnt(0)
  1b3c: s_buffer_load_dwordx4 s[16:19], s[16:19], s21
  1b44: s_waitcnt lgkmcnt(0)
  1b48: v_mul_legacy_f32_e64 v79, -v76, s17
  1b50: v_fmac_f32_e64 v79, -v75, s16
  1b58: s_lshr_b32 s16, s2, 24
  1b5c: s_cmp_ge_u32 s22, s16
  1b60: v_fmac_f32_e64 v79, -v74, s18
  1b68: v_add_f32_e64 v79, v79, s19 clamp
  1b70: v_mul_legacy_f32_e32 v79, v79, v79
  1b74: v_mul_legacy_f32_e32 v73, v79, v73
  1b78: s_cbranch_scc0 -25                                   ; -> L_1b18
  1b7c: s_nop 0
L_1b80:
  1b80: s_add_u32 s30, s69, 24
  1b84: v_sub_f32_e32 v80, 1.0, v73
  1b88: s_buffer_load_dword s2, s[32:35], s30
  1b90: s_waitcnt lgkmcnt(0)
  1b94: v_lshrrev_b32_e64 v79, 27, s2
  1b9c: v_and_b32_e32 v79, 1, v79
  1ba0: v_cmp_eq_u32_e32 vcc_lo, 1, v79
  1ba4: v_cndmask_b32_e32 v73, v73, v80, vcc_lo
  1ba8: v_mul_legacy_f32_e32 v78, v73, v78
  1bac: s_nop 0
L_1bb0:
  1bb0: s_mov_b32 exec_lo, s3
  1bb4: v_mov_b32_e32 v86, 0
  1bb8: s_mov_b32 s48, exec_lo
  1bbc: v_mov_b32_e32 v99, v86
  1bc0: v_mov_b32_e32 v98, v86
  1bc4: v_mov_b32_e32 v92, v86
  1bc8: v_mov_b32_e32 v94, v86
  1bcc: v_mov_b32_e32 v93, v86
  1bd0: v_mov_b32_e32 v80, v86
  1bd4: v_mov_b32_e32 v73, v86
  1bd8: v_mov_b32_e32 v83, v86
  1bdc: v_mov_b32_e32 v87, v86
  1be0: v_mov_b32_e32 v79, v86
  1be4: v_mov_b32_e32 v89, v86
  1be8: v_mov_b32_e32 v88, v86
  1bec: v_mov_b32_e32 v81, v86
  1bf0: v_mov_b32_e32 v84, v86
  1bf4: v_mov_b32_e32 v90, v86
  1bf8: v_mov_b32_e32 v91, v86
  1bfc: v_mov_b32_e32 v100, v86
  1c00: v_cmpx_lg_f32_e32 0, v78
  1c04: s_cbranch_execz 0x812                                ; -> L_3c50
  1c08: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1c10: s_add_i32 s30, s69, 80
  1c18: s_movk_i32 s3, 0x1ff
  1c1c: v_mov_b32_e32 v73, 1.0
  1c20: s_waitcnt lgkmcnt(0)
  1c24: s_buffer_load_dwordx4 s[40:43], s[16:19], s30
  1c2c: s_waitcnt lgkmcnt(0)
  1c30: s_and_b32 s2, s41, s3
  1c34: s_cmp_eq_u32 s2, s3
  1c38: s_cbranch_scc1 0x91                                  ; -> L_1e80
  1c3c: s_nop 0
  1c40: s_load_dwordx4 s[24:27], s[8:9], 0x1640
  1c48: s_load_dwordx4 s[16:19], s[10:11], 96
  1c50: s_lshl_b32 s30, s2, 3
  1c54: v_cvt_i32_f32_e32 v79, v25
  1c58: v_cvt_i32_f32_e32 v73, v26
  1c5c: s_waitcnt lgkmcnt(0)
  1c60: s_buffer_load_dwordx2 s[2:3], s[16:19], s30
  1c68: s_load_dwordx8 s[16:23], s[8:9], 0xf20
  1c70: s_waitcnt lgkmcnt(0)
  1c74: v_add_nc_u32_e32 v80, s2, v73
  1c78: v_add_nc_u32_e32 v81, s3, v79
  1c7c: s_mov_b32 s2, 0x41700000                             ; 0x41700000=15f
  1c84: v_ashrrev_i32_e32 v84, 31, v80
  1c88: v_ashrrev_i32_e32 v83, 31, v81
  1c8c: v_lshrrev_b32_e32 v84, 29, v84
  1c90: v_lshrrev_b32_e32 v83, 29, v83
  1c94: v_add_nc_u32_e32 v80, v80, v84
  1c98: v_add_nc_u32_e32 v81, v81, v83
  1c9c: v_ashrrev_i32_e32 v80, 3, v80
  1ca0: v_ashrrev_i32_e32 v81, 3, v81
  1ca4: image_load v80, [v80,v81], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1cb0: v_nop
  1cb4: s_buffer_load_dword s20, s[24:27], 0x88
  1cbc: s_waitcnt lgkmcnt(0)
  1cc0: s_and_b32 s3, 1, s20
  1cc4: s_cmp_eq_u32 s3, 1
  1cc8: s_cselect_b32 s2, s2, 0x437f0000                     ; 0x437f0000=255f
  1cd0: v_rcp_f32_e32 v81, s2
  1cd4: s_mov_b32 s2, exec_lo
  1cd8: s_waitcnt vmcnt(0)
  1cdc: v_cvt_f32_u32_e32 v83, v80
  1ce0: v_mul_legacy_f32_e32 v81, v83, v81
  1ce4: v_mov_b32_e32 v83, v81
  1ce8: v_cmpx_lt_u32_e32 0xff, v80
  1cf0: s_cbranch_execz 95                                   ; -> L_1e70
  1cf4: s_nop 0
  1cf8: s_load_dwordx4 s[16:19], s[8:9], 0x1640
  1d00: s_add_i32 s24, s3, 1
  1d04: v_add_nc_u32_e32 v80, 0xffffff00, v80
  1d0c: v_cvt_f32_ubyte0_e32 v83, s24
  1d10: v_rcp_f32_e32 v84, v83
  1d14: s_lshl_b32 s25, s20, 2
  1d18: v_and_b32_e32 v79, 7, v79
  1d1c: s_and_b32 s25, s25, 4
  1d20: s_xor_b32 s26, s25, 4
  1d24: s_add_i32 s26, s26, 4
  1d28: s_waitcnt lgkmcnt(0)
  1d2c: s_buffer_load_dword s16, s[16:19], 80
  1d34: s_waitcnt lgkmcnt(0)
  1d38: v_cvt_f32_u32_e32 v81, s16
  1d3c: s_sub_i32 s18, 0, s16
  1d40: v_rcp_f32_e32 v81, v81
  1d44: v_mul_legacy_f32_e32 v83, 0x4f7ffffe, v81
  1d4c: v_cvt_u32_f32_e32 v81, v83
  1d50: v_mul_legacy_f32_e32 v83, 0x4f7ffffe, v84
  1d58: v_readfirstlane_b32 s17, v81
  1d5c: v_cvt_u32_f32_e32 v81, v83
  1d60: s_mul_i32 s18, s18, s17
  1d64: s_mul_hi_u32 s18, s17, s18
  1d68: s_add_i32 s17, s17, s18
  1d6c: s_not_b32 s18, s3
  1d70: v_mul_hi_u32 v83, v80, s17
  1d78: v_readfirstlane_b32 s17, v81
  1d7c: s_mul_i32 s18, s18, s17
  1d80: v_mul_lo_u32 v81, v83, s16
  1d88: s_mul_hi_u32 s18, s17, s18
  1d8c: v_add_nc_u32_e32 v85, 1, v83
  1d90: s_add_i32 s17, s17, s18
  1d94: v_mul_hi_u32 v84, v73, s17
  1d9c: v_sub_nc_u32_e32 v81, v80, v81
  1da0: v_cmp_le_u32_e32 vcc_lo, s16, v81
  1da4: v_subrev_nc_u32_e32 v87, s16, v81
  1da8: v_mul_lo_u32 v86, v84, s24
  1db0: v_cndmask_b32_e32 v83, v83, v85, vcc_lo
  1db4: v_cndmask_b32_e32 v81, v81, v87, vcc_lo
  1db8: v_add_nc_u32_e32 v87, 1, v84
  1dbc: v_add_nc_u32_e32 v85, 1, v83
  1dc0: v_cmp_le_u32_e32 vcc_lo, s16, v81
  1dc4: v_sub_nc_u32_e32 v86, v73, v86
  1dc8: v_cndmask_b32_e32 v81, v83, v85, vcc_lo
  1dcc: v_cmp_le_u32_e32 vcc_lo, s24, v86
  1dd0: v_subrev_nc_u32_e32 v83, s24, v86
  1dd4: v_mul_lo_u32 v85, v81, s16
  1ddc: v_cndmask_b32_e32 v84, v84, v87, vcc_lo
  1de0: v_cndmask_b32_e32 v83, v86, v83, vcc_lo
  1de4: s_load_dwordx8 s[16:23], s[8:9], 0x1220
  1dec: v_lshl_or_b32 v79, v81, 3, v79
  1df4: v_add_nc_u32_e32 v86, 1, v84
  1df8: v_cmp_le_u32_e32 vcc_lo, s24, v83
  1dfc: v_sub_nc_u32_e32 v80, v80, v85
  1e00: s_xor_b32 s24, s25, 7
  1e04: s_cmp_eq_u32 s3, 0
  1e08: v_cndmask_b32_e32 v83, v84, v86, vcc_lo
  1e0c: v_mul_lo_u32 v80, s26, v80
  1e14: v_and_b32_e32 v83, s24, v83
  1e18: v_add_nc_u32_e32 v80, v83, v80
  1e1c: s_waitcnt lgkmcnt(0)
  1e20: image_load v79, [v80,v79], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1e2c: s_cbranch_scc0 6                                     ; -> L_1e48
  1e30: s_waitcnt vmcnt(0)
  1e34: v_cvt_f32_u32_e32 v79, v79
  1e38: v_mul_legacy_f32_e32 v81, 0x3b808081, v79            ; 0x3b808081=0.003921569f
  1e40: v_mov_b32_e32 v83, v81
  1e44: s_branch 10                                          ; -> L_1e70
L_1e48:
  1e48: s_waitcnt vmcnt(0)
  1e4c: v_and_b32_e32 v80, 15, v79
  1e50: v_bfe_u32 v79, v79, 4, 4
  1e58: v_cvt_f32_ubyte0_e32 v80, v80
  1e5c: v_cvt_f32_ubyte0_e32 v79, v79
  1e60: v_mul_legacy_f32_e32 v83, 0x3d888889, v80            ; 0x3d888889=0.06666667f
  1e68: v_mul_legacy_f32_e32 v81, 0x3d888889, v79            ; 0x3d888889=0.06666667f
L_1e70:
  1e70: s_mov_b32 exec_lo, s2
  1e74: v_and_b32_e32 v73, 1, v73
  1e78: v_cmp_eq_u32_e32 vcc_lo, 1, v73
  1e7c: v_cndmask_b32_e32 v73, v83, v81, vcc_lo
L_1e80:
  1e80: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1e88: s_add_i32 s30, s69, 96
  1e90: v_add_f32_e32 v73, -1.0, v73
  1e94: v_mov_b32_e32 v86, 0
  1e98: s_mov_b32 s49, exec_lo
  1e9c: v_mul_legacy_f32_e32 v73, 0x3b808081, v73            ; 0x3b808081=0.003921569f
  1ea4: v_mov_b32_e32 v100, v86
  1ea8: v_mov_b32_e32 v99, v86
  1eac: v_mov_b32_e32 v98, v86
  1eb0: v_mov_b32_e32 v92, v86
  1eb4: v_mov_b32_e32 v94, v86
  1eb8: v_mov_b32_e32 v93, v86
  1ebc: v_mov_b32_e32 v80, v86
  1ec0: v_mov_b32_e32 v83, v86
  1ec4: v_mov_b32_e32 v87, v86
  1ec8: v_mov_b32_e32 v89, v86
  1ecc: v_mov_b32_e32 v88, v86
  1ed0: v_mov_b32_e32 v81, v86
  1ed4: s_waitcnt lgkmcnt(0)
  1ed8: s_buffer_load_dwordx2 s[2:3], s[16:19], s30
  1ee0: v_mov_b32_e32 v84, v86
  1ee4: v_mov_b32_e32 v90, v86
  1ee8: v_mov_b32_e32 v91, v86
  1eec: s_waitcnt lgkmcnt(0)
  1ef0: v_cvt_f32_ubyte3_e32 v79, s2
  1ef4: v_fma_f32 v73, v73, v79, 1.0
  1efc: v_mov_b32_e32 v79, v86
  1f00: v_mul_legacy_f32_e32 v85, v73, v78
  1f04: v_mov_b32_e32 v73, v86
  1f08: v_cmpx_lg_f32_e32 0, v85
  1f0c: s_cbranch_execz 0x750                                ; -> L_3c50
  1f10: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1f18: s_add_i32 s30, s69, 48
  1f1c: s_lshr_b32 s2, s40, 16
  1f20: v_mul_legacy_f32_e32 v84, s77, v76
  1f24: v_cvt_f32_f16_e32 v78, s40
  1f28: v_cvt_f32_f16_e32 v79, s2
  1f2c: v_mov_b32_e32 v98, s79
  1f30: v_cmp_ne_u32_e32 vcc_lo, 1, v77
  1f34: v_fmac_f32_e32 v84, s76, v75
  1f38: v_readfirstlane_b32 s83, v78
  1f3c: v_readfirstlane_b32 s29, v79
  1f40: v_mul_legacy_f32_e64 v108, s79, s79
  1f48: v_fmac_f32_e32 v84, s75, v74
  1f4c: s_waitcnt lgkmcnt(0)
  1f50: s_buffer_load_dwordx4 s[36:39], s[16:19], s30
  1f58: s_mov_b32 s30, 0xffffff
  1f60: s_waitcnt lgkmcnt(0)
  1f64: s_and_b32 s81, s36, s30
  1f68: s_cmp_lg_u32 s81, 0
  1f6c: s_cselect_b32 s78, exec_lo, 0
  1f70: s_and_b32 s80, s7, s30
  1f74: s_cmp_lg_u32 s80, 0
  1f78: s_cselect_b32 s7, exec_lo, 0
  1f7c: s_add_u32 s20, s69, 16
  1f80: s_add_i32 s21, s69, 0x70
  1f88: s_buffer_load_dword s20, s[32:35], s20
  1f90: s_buffer_load_dwordx4 s[44:47], s[16:19], s21
  1f98: s_or_b32 s2, 18, 0x40000
  1fa0: s_waitcnt lgkmcnt(0)
  1fa4: s_bfe_u32 s17, s20, s2
  1fa8: s_lshr_b32 s2, s45, 16
  1fac: s_lshr_b32 s16, s46, 16
  1fb0: v_cvt_f32_f16_e32 v80, s2
  1fb4: v_cvt_f32_f16_e32 v78, s46
  1fb8: v_cvt_f32_f16_e32 v73, s45
  1fbc: v_cvt_f32_ubyte0_e32 v79, s17
  1fc0: v_cvt_f32_f16_e32 v81, s16
  1fc4: v_readfirstlane_b32 s47, v80
  1fc8: v_readfirstlane_b32 s40, v78
  1fcc: v_readfirstlane_b32 s46, v73
  1fd0: v_readfirstlane_b32 s82, v79
  1fd4: v_readfirstlane_b32 s45, v81
  1fd8: v_cmp_eq_u32_e64 s2, 1, v77
  1fe0: s_cbranch_vccnz 19                                   ; -> L_2030
  1fe4: s_nop 0
  1fe8: s_load_dwordx4 s[16:19], s[8:9], 0x300
  1ff0: s_waitcnt lgkmcnt(0)
  1ff4: s_buffer_load_dword s16, s[16:19], 0x7fc
  1ffc: s_waitcnt lgkmcnt(0)
  2000: s_lshr_b32 s17, s16, 16
  2004: v_cvt_f32_f16_e32 v73, s16
  2008: v_cvt_f32_f16_e32 v78, s17
  200c: v_mul_legacy_f32_e32 v78, s79, v78
  2010: v_add_f32_e32 v78, v73, v78
  2014: v_sqrt_f32_e32 v73, v72
  2018: v_max_f32_e64 v78, v78, v78 clamp
  2020: v_sub_f32_e32 v72, v72, v73
  2024: v_fmac_f32_e32 v73, v78, v72
  2028: v_mov_b32_e32 v72, v73
  202c: s_nop 0
L_2030:
  2030: s_add_u32 s30, s69, 12
  2034: v_mul_legacy_f32_e32 v94, v7, v71
  2038: s_buffer_load_dword s16, s[32:35], s30
  2040: v_mul_f32_e32 v72, s82, v72
  2044: s_andn2_b32 vcc_lo, exec_lo, s2
  2048: v_cvt_f32_f16_e32 v111, s39
  204c: v_fmac_f32_e32 v94, v6, v70
  2050: v_fmac_f32_e32 v94, v5, v68
  2054: s_waitcnt lgkmcnt(0)
  2058: v_cvt_f32_f16_e32 v102, s16
  205c: s_cbranch_vccnz 0x154                                ; -> L_25b0
  2060: s_buffer_load_dwordx8 s[16:23], s[32:35], s69
  2068: v_cvt_f32_ubyte3_e32 v73, s4
  206c: v_mul_legacy_f32_e32 v95, 0x3b808081, v73            ; 0x3b808081=0.003921569f
  2074: v_mul_legacy_f32_e32 v78, s77, v95
  2078: v_mul_legacy_f32_e32 v77, s76, v95
  207c: v_mul_legacy_f32_e32 v73, s75, v95
  2080: v_sqrt_f32_e64 v79, |v94|
  2088: s_mov_b32 s36, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  2090: v_cmp_gt_f32_e32 vcc_lo, 0, v94
  2094: v_fma_f32 v76, -s77, -v84, -v76
  209c: v_fma_f32 v75, -s76, -v84, -v75
  20a4: v_cvt_f32_f16_e32 v91, s43
  20a8: v_mul_legacy_f32_e32 v80, v102, v69
  20ac: v_mul_legacy_f32_e32 v76, v76, v76
  20b0: s_waitcnt lgkmcnt(0)
  20b4: v_add_f32_e32 v90, s17, v78
  20b8: v_sub_f32_e32 v98, v90, v18
  20bc: v_add_f32_e32 v89, s16, v77
  20c0: v_add_f32_e32 v88, s18, v73
  20c4: v_sub_f32_e32 v93, v89, v17
  20c8: v_mul_legacy_f32_e32 v73, v98, v98
  20cc: v_sub_f32_e32 v82, v88, v12
  20d0: s_load_dwordx4 s[16:19], s[8:9], 0x140
  20d8: s_load_dwordx8 s[24:31], s[8:9], 0xc80
  20e0: v_fmac_f32_e32 v73, v93, v93
  20e4: v_cndmask_b32_e64 v79, v79, -v79, vcc_lo
  20ec: v_fma_f32 v74, -s75, -v84, -v74
  20f4: v_fmac_f32_e32 v76, v75, v75
  20f8: v_fma_f32 v80, -v80, v80, 1.0 clamp
  2100: v_fmac_f32_e32 v73, v82, v82
  2104: v_fma_f32 v79, v79, 0.5, 0.5
  210c: v_cvt_f32_f16_e32 v83, s5
  2110: v_fmac_f32_e32 v76, v74, v74
  2114: v_add_f32_e32 v77, v108, v73
  2118: v_mul_legacy_f32_e32 v80, v80, v80
  211c: v_rsq_f32_e32 v73, v73
  2120: v_sub_f32_e64 v102, -v84, v95
  2128: v_rcp_f32_e32 v77, v77
  212c: v_sqrt_f32_e32 v76, v76
  2130: v_mul_legacy_f32_e32 v77, v108, v77
  2134: v_rsq_f32_e32 v78, v77
  2138: v_fma_f32 v78, v78, s36, 0xbc257eb5 clamp            ; 0xbc257eb5=-0.01010101f
  2144: v_sqrt_f32_e32 v78, v78
  2148: s_waitcnt lgkmcnt(0)
  214c: image_sample_lz v[86:87], [v79,v78], s[24:31], s[52:55] dmask:0x3 dim:SQ_RSRC_IMG_2D
  2158: v_nop
  215c: s_lshl_b32 s25, s84, 3
  2160: s_lshr_b32 s24, s43, 16
  2164: s_buffer_load_dword s16, s[16:19], s25
  216c: v_cvt_f32_f16_e32 v81, s24
  2170: v_sub_f32_e64 v81, -v84, v81
  2178: v_mul_legacy_f32_e32 v79, s77, v71
  217c: s_lshr_b32 s17, s5, 16
  2180: v_cvt_f32_f16_e32 v94, s17
  2184: v_max_f32_e32 v78, 0, v81
  2188: v_fma_f32 v75, s76, -v70, -v79
  2190: v_cvt_f32_f16_e32 v81, s23
  2194: v_subrev_f32_e32 v92, v94, v83
  2198: v_mul_legacy_f32_e64 v78, v78, v91 clamp
  21a0: v_fmac_f32_e64 v75, -s75, v68 clamp
  21a8: v_cvt_f32_f16_sdwa v83, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  21b0: v_mul_legacy_f32_e32 v74, v78, v78
  21b4: s_waitcnt lgkmcnt(0)
  21b8: v_cmp_le_f32_e64 vcc_lo, -v84, s16
  21c0: v_fma_f32 v75, v75, v81, v83 clamp
  21c8: v_fma_f32 v78, v78, -2.0, 0x40400000                 ; 0x40400000=3f
  21d4: v_mul_legacy_f32_e32 v74, v92, v74
  21d8: v_fma_f32 v81, v111, v69, s38 clamp
  21e0: v_cndmask_b32_e64 v79, 0, 1.0, vcc_lo
  21e8: v_fma_f32 v83, -v75, v75, 0x40400000                 ; 0x40400000=3f
  21f4: v_subrev_f32_e32 v84, v88, v12
  21f8: v_fma_f32 v74, v74, v78, v94
  2200: v_mul_legacy_f32_e32 v78, v75, v75
  2204: v_mul_legacy_f32_e32 v79, v79, v85
  2208: v_fmac_f32_e64 v83, -v75, v75
  2210: v_subrev_f32_e32 v94, v90, v18
  2214: v_mul_legacy_f32_e64 v74, v74, v76 clamp
  221c: v_mul_legacy_f32_e32 v76, v78, v78
  2220: v_mul_legacy_f32_e32 v79, v80, v79
  2224: v_fma_f32 v80, v75, -v75, v75
  222c: v_subrev_f32_e32 v85, v89, v17
  2230: v_mul_legacy_f32_e32 v78, v79, v81
  2234: v_fmac_f32_e32 v80, v76, v83
  2238: v_fma_f32 v76, v74, -2.0, 0x40400000                 ; 0x40400000=3f
  2244: v_mul_legacy_f32_e32 v74, v74, v74
  2248: v_mov_b32_e32 v79, v71
  224c: v_mul_legacy_f32_e32 v75, v78, v75
  2250: v_mov_b32_e32 v78, v70
  2254: v_fma_f32 v74, -v74, v76, 1.0
  225c: v_mul_legacy_f32_e32 v76, v82, v73
  2260: v_mul_legacy_f32_e32 v75, v75, v80
  2264: v_mul_legacy_f32_e32 v83, v75, v74
  2268: v_mul_legacy_f32_e32 v74, s42, v77
  226c: v_mov_b32_e32 v77, v68
  2270: v_mul_legacy_f32_e32 v75, v98, v73
  2274: v_mul_legacy_f32_e32 v80, v74, v83
  2278: v_mul_legacy_f32_e32 v74, v93, v73
  227c: s_waitcnt vmcnt(0)
  2280: v_mul_legacy_f32_e32 v81, v80, v87
  2284: v_mul_legacy_f32_e32 v73, v80, v86
  2288: s_and_saveexec_b32 s2, s0
  228c: s_cbranch_execz 52                                   ; -> L_2360
  2290: v_mul_legacy_f32_e32 v77, s77, v35
  2294: s_mov_b32 s5, 0x3f8ccccd                             ; 0x3f8ccccd=1.1f
  229c: v_fmac_f32_e32 v77, s76, v37
  22a0: v_fmac_f32_e32 v77, s75, v40
  22a4: v_fma_f32 v77, v77, s5, 0x3e4ccccd clamp             ; 0x3e4ccccd=0.2f
  22b0: s_mov_b32 s5, exec_lo
  22b4: v_add_f32_e32 v77, 0x3a83126f, v77                   ; 0x3a83126f=0.001f
  22bc: v_fma_f32 v79, s77, -v77, v35
  22c4: v_fma_f32 v78, s76, -v77, v37
  22cc: v_fma_f32 v77, s75, -v77, v40
  22d4: v_mul_legacy_f32_e32 v86, s77, v79
  22d8: v_fmac_f32_e32 v86, s76, v78
  22dc: v_fmac_f32_e32 v86, s75, v77
  22e0: v_rcp_f32_e32 v86, v86
  22e4: v_mul_legacy_f32_e32 v86, v102, v86
  22e8: v_fma_f32 v79, v79, v86, v94
  22f0: v_fma_f32 v78, v78, v86, v85
  22f8: v_fma_f32 v77, v77, v86, v84
  2300: v_mul_legacy_f32_e32 v86, v79, v79
  2304: v_fmac_f32_e32 v86, v78, v78
  2308: v_fmac_f32_e32 v86, v77, v77
  230c: v_rsq_f32_e32 v86, v86
  2310: v_mul_legacy_f32_e64 v88, s79, v86 clamp
  2318: v_fma_f32 v87, v79, v88, v98
  2320: v_fma_f32 v86, v78, v88, v93
  2328: v_fma_f32 v88, v77, v88, v82
  2330: v_mov_b32_e32 v77, v68
  2334: v_mov_b32_e32 v79, v71
  2338: v_mul_legacy_f32_e32 v89, v87, v87
  233c: v_mov_b32_e32 v78, v70
  2340: v_fmac_f32_e32 v89, v86, v86
  2344: v_fmac_f32_e32 v89, v88, v88
  2348: v_cmpx_lt_f32_e32 0x38d1b717, v89                    ; 0x38d1b717=0.0001f
  2350: v_rsq_f32_e32 v77, v89
  2354: v_mul_legacy_f32_e32 v78, v77, v86
  2358: v_mul_legacy_f32_e32 v79, v77, v87
  235c: v_mul_legacy_f32_e32 v77, v77, v88
L_2360:
  2360: s_mov_b32 exec_lo, s2
  2364: v_mul_legacy_f32_e32 v86, s77, v31
  2368: v_mul_legacy_f32_e32 v89, s77, v98
  236c: v_mov_b32_e32 v92, 1.0
  2370: s_andn2_b32 vcc_lo, exec_lo, s78
  2374: v_fmac_f32_e32 v86, s76, v29
  2378: v_fmac_f32_e32 v89, s76, v93
  237c: v_mov_b32_e32 v91, v92
  2380: v_fmac_f32_e64 v86, v30, s75 clamp
  2388: v_fmac_f32_e32 v89, s75, v82
  238c: v_add_f32_e32 v86, 0x3a83126f, v86                   ; 0x3a83126f=0.001f
  2394: v_fma_f32 v88, s77, -v86, v31
  239c: v_fma_f32 v87, s76, -v86, v29
  23a4: v_fma_f32 v86, s75, -v86, v30
  23ac: v_mul_legacy_f32_e32 v90, s77, v88
  23b0: v_fmac_f32_e32 v90, s76, v87
  23b4: v_fmac_f32_e32 v90, s75, v86
  23b8: v_rcp_f32_e32 v90, v90
  23bc: v_mul_legacy_f32_e32 v89, v89, v90
  23c0: v_fmac_f32_e32 v94, v88, v89
  23c4: v_fmac_f32_e32 v84, v86, v89
  23c8: v_fmac_f32_e32 v85, v87, v89
  23cc: v_mul_legacy_f32_e32 v86, v94, v94
  23d0: v_fmac_f32_e32 v86, v85, v85
  23d4: v_fmac_f32_e32 v86, v84, v84
  23d8: v_rsq_f32_e32 v86, v86
  23dc: v_mul_legacy_f32_e64 v86, s79, v86 clamp
  23e4: v_fma_f32 v88, v86, v94, v98
  23ec: v_fma_f32 v87, v86, v85, v93
  23f4: v_fma_f32 v89, v86, v84, v82
  23fc: v_mul_legacy_f32_e32 v86, v88, v88
  2400: v_fmac_f32_e32 v86, v87, v87
  2404: v_fmac_f32_e32 v86, v89, v89
  2408: v_add_f32_e32 v86, 0x358637bd, v86                   ; 0x358637bd=1e-06f
  2410: v_rsq_f32_e32 v86, v86
  2414: v_mul_legacy_f32_e32 v90, v86, v86
  2418: v_mul_legacy_f32_e32 v87, v87, v86
  241c: v_mul_legacy_f32_e32 v88, v88, v86
  2420: v_mul_legacy_f32_e32 v89, v89, v86
  2424: v_mul_legacy_f32_e32 v83, v90, v83
  2428: v_mov_b32_e32 v90, v92
  242c: s_cbranch_vccnz 40                                   ; -> L_24d0
  2430: v_mul_legacy_f32_e32 v90, s77, v71
  2434: v_mul_legacy_f32_e32 v91, s74, v71
  2438: v_mul_legacy_f32_e32 v71, s71, v71
  243c: s_lshr_b32 s2, s50, 16
  2440: s_lshr_b32 s16, s44, 16
  2444: v_fmac_f32_e32 v90, s76, v70
  2448: v_cvt_f32_f16_e32 v97, s2
  244c: v_fmac_f32_e32 v91, s73, v70
  2450: v_fmac_f32_e32 v71, s70, v70
  2454: v_fmac_f32_e32 v90, s75, v68
  2458: s_lshl_b32 s2, s81, 5
  245c: v_cvt_f32_f16_e32 v92, s16
  2460: v_fmac_f32_e32 v91, s72, v68
  2464: v_fmac_f32_e32 v71, s51, v68
  2468: v_mul_legacy_f32_e32 v70, v97, v90
  246c: s_load_dwordx8 s[16:23], s[14:15], s2
  2474: v_cvt_f32_f16_e32 v96, s50
  2478: v_mul_legacy_f32_e32 v91, v96, v91
  247c: v_rcp_f32_e32 v70, v70
  2480: v_mul_legacy_f32_e32 v71, v96, v71
  2484: v_cvt_f32_f16_e32 v95, s44
  2488: v_mul_legacy_f32_e32 v95, 0.5, v95
  248c: v_mul_legacy_f32_e32 v92, 0.5, v92
  2490: s_movk_i32 s24, 0x1b6
  2494: v_mul_legacy_f32_e32 v90, v91, v70
  2498: v_mul_legacy_f32_e32 v70, v71, v70
  249c: s_mov_b32 s25, 0xc00000
  24a4: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  24ac: s_mov_b32 s27, 0
  24b0: v_fma_f32 v71, v95, v90, 0.5
  24b8: v_fma_f32 v70, -v92, v70, 0.5
  24c0: s_waitcnt lgkmcnt(0)
  24c4: image_sample_lz v[90:92], [v71,v70], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_24d0:
  24d0: v_mov_b32_e32 v97, 1.0
  24d4: s_andn2_b32 vcc_lo, exec_lo, s7
  24d8: v_mov_b32_e32 v96, v97
  24dc: v_mov_b32_e32 v95, v97
  24e0: v_mov_b32_e32 v101, v97
  24e4: v_mov_b32_e32 v100, v97
  24e8: v_mov_b32_e32 v99, v97
  24ec: s_cbranch_vccnz 0x504                                ; -> L_3900
  24f0: v_mul_legacy_f32_e32 v70, s74, v98
  24f4: v_mul_legacy_f32_e32 v71, s71, v98
  24f8: s_lshl_b32 s2, s80, 5
  24fc: v_add_f32_e32 v95, 1.0, v102
  2500: s_load_dwordx8 s[16:23], s[14:15], s2
  2508: v_fma_f32 v70, -v93, s73, -v70
  2510: v_fma_f32 v71, -v93, s70, -v71
  2518: v_mul_legacy_f32_e64 v96, v102, s83 clamp
  2520: v_rcp_f32_e32 v93, v95
  2524: s_movk_i32 s24, 0x92
  2528: v_fmac_f32_e64 v70, -v82, s72
  2530: v_fmac_f32_e64 v71, -v82, s51
  2538: v_mul_legacy_f32_e32 v95, s82, v96
  253c: s_mov_b32 s25, 0xc00000
  2544: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  254c: v_mul_legacy_f32_e32 v70, s46, v70
  2550: v_mul_legacy_f32_e32 v71, s47, v71
  2554: s_mov_b32 s27, 0
  2558: v_fma_f32 v70, v70, v93, s40
  2560: v_fma_f32 v71, -v71, v93, s45
  2568: s_waitcnt lgkmcnt(0)
  256c: image_sample_l v[99:101], [v70,v71,v95], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2578: v_mul_legacy_f32_e32 v70, s74, v94
  257c: v_mul_legacy_f32_e32 v71, s71, v94
  2580: v_fmac_f32_e32 v70, s73, v85
  2584: v_fmac_f32_e32 v71, s70, v85
  2588: v_fmac_f32_e32 v70, s72, v84
  258c: v_fmac_f32_e32 v71, s51, v84
  2590: v_fma_f32 v70, v70, s46, s40
  2598: v_fma_f32 v71, -v71, s47, s45
  25a0: image_sample_l v[95:97], [v70,v71,v72], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  25ac: s_branch 0x4d4                                       ; -> L_3900
L_25b0:
  25b0: v_cmp_ne_u32_e32 vcc_lo, 0, v77
  25b4: s_cbranch_vccz 0x17c                                 ; -> L_2ba8
  25b8: v_cmp_ne_u32_e32 vcc_lo, 2, v77
  25bc: s_cbranch_vccnz 0x26c                                ; -> L_2f70
  25c0: s_buffer_load_dwordx4 s[16:19], s[32:35], s69
  25c8: v_mul_legacy_f32_e64 v74, s31, 0.5
  25d0: v_mul_legacy_f32_e32 v78, s77, v74
  25d4: v_mul_legacy_f32_e32 v69, s76, v74
  25d8: v_mul_legacy_f32_e32 v73, s75, v74
  25dc: v_mul_legacy_f32_e64 v99, s31, s77
  25e4: v_mul_legacy_f32_e64 v100, s31, s76
  25ec: v_mul_legacy_f32_e32 v77, v99, v99
  25f0: v_mul_legacy_f32_e32 v76, v100, v100
  25f4: v_mul_legacy_f32_e64 v97, s31, s75
  25fc: v_add_f32_e32 v75, v77, v76
  2600: s_waitcnt lgkmcnt(0)
  2604: v_sub_f32_e32 v83, s17, v78
  2608: v_sub_f32_e32 v92, s16, v69
  260c: v_subrev_f32_e32 v69, v83, v18
  2610: v_sub_f32_e32 v93, s18, v73
  2614: v_subrev_f32_e32 v73, v92, v17
  2618: v_mul_legacy_f32_e32 v74, v97, v97
  261c: v_mul_legacy_f32_e32 v69, v99, v69
  2620: v_add_f32_e32 v75, v74, v75
  2624: v_fmac_f32_e32 v69, v100, v73
  2628: v_subrev_f32_e32 v74, v93, v12
  262c: v_rcp_f32_e32 v73, v75
  2630: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  2638: s_mov_b32 s24, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  2640: s_mov_b32 s27, 0
  2644: v_fmac_f32_e32 v69, v97, v74
  2648: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2650: s_mov_b32 s25, 0xc00000
  2658: v_sub_f32_e32 v84, v83, v18
  265c: v_mul_legacy_f32_e64 v96, s31, s31
  2664: v_mul_legacy_f32_e64 v69, v69, v73 clamp
  266c: v_mul_legacy_f32_e32 v94, v99, v84
  2670: v_fma_f32 v88, v69, v99, v83
  2678: v_fma_f32 v89, v69, v100, v92
  2680: v_fma_f32 v87, v69, v97, v93
  2688: v_sub_f32_e32 v93, v93, v12
  268c: v_sub_f32_e32 v78, v88, v18
  2690: v_sub_f32_e32 v79, v89, v17
  2694: v_sub_f32_e32 v86, v87, v12
  2698: v_mul_legacy_f32_e32 v69, v78, v78
  269c: v_fmac_f32_e32 v69, v79, v79
  26a0: v_fmac_f32_e32 v69, v86, v86
  26a4: v_rsq_f32_e32 v73, v69
  26a8: v_rcp_f32_e32 v77, v69
  26ac: v_mul_legacy_f32_e32 v75, v78, v73
  26b0: v_mul_legacy_f32_e32 v74, v79, v73
  26b4: v_mul_legacy_f32_e32 v76, v86, v73
  26b8: v_mul_legacy_f32_e32 v80, v7, v75
  26bc: v_mul_legacy_f32_e32 v73, v108, v77
  26c0: v_fmac_f32_e32 v80, v6, v74
  26c4: v_rsq_f32_e32 v77, v73
  26c8: v_mul_legacy_f32_e32 v73, s42, v73
  26cc: v_fmac_f32_e32 v80, v5, v76
  26d0: v_sqrt_f32_e64 v81, |v80|
  26d8: v_fma_f32 v77, v77, s24, 0xbc257eb5 clamp            ; 0xbc257eb5=-0.01010101f
  26e4: v_cmp_gt_f32_e32 vcc_lo, 0, v80
  26e8: s_movk_i32 s24, 0x92
  26ec: v_sqrt_f32_e32 v77, v77
  26f0: v_cndmask_b32_e64 v80, v81, -v81, vcc_lo
  26f8: v_fma_f32 v80, v80, 0.5, 0.5
  2700: s_waitcnt lgkmcnt(0)
  2704: image_sample_lz v[90:91], [v80,v77], s[16:23], s[24:27] dmask:0x3 dim:SQ_RSRC_IMG_2D
  2710: v_mul_legacy_f32_e32 v77, v102, v69
  2714: v_fma_f32 v80, v69, v111, s38 clamp
  271c: v_fma_f32 v77, -v77, v77, 1.0 clamp
  2724: v_mul_legacy_f32_e32 v77, v77, v77
  2728: v_mul_legacy_f32_e32 v77, v77, v85
  272c: v_sub_f32_e32 v85, v92, v17
  2730: v_mul_legacy_f32_e32 v83, v77, v80
  2734: v_fmac_f32_e32 v94, v100, v85
  2738: v_mul_legacy_f32_e32 v80, v73, v83
  273c: v_fmac_f32_e32 v94, v97, v93
  2740: s_waitcnt vmcnt(0)
  2744: v_mul_legacy_f32_e32 v81, v80, v91
  2748: v_mul_legacy_f32_e32 v73, v80, v90
  274c: s_and_saveexec_b32 s17, s0
  2750: s_cbranch_execz 55                                   ; -> L_2830
  2754: s_nop 0
  2758: v_mul_legacy_f32_e64 v70, -v35, v99
  2760: v_mul_legacy_f32_e64 v71, v84, -v35
  2768: v_fmac_f32_e64 v70, -v37, v100
  2770: v_fmac_f32_e64 v71, v85, -v37
  2778: v_fmac_f32_e64 v70, -v40, v97
  2780: v_fmac_f32_e64 v71, v93, -v40
  2788: v_fma_f32 v77, -v70, v70, v96
  2790: v_fma_f32 v70, v70, v71, -v94
  2798: v_rcp_f32_e32 v77, v77
  279c: v_mul_legacy_f32_e64 v70, v70, v77 clamp
  27a4: v_fma_f32 v71, v99, v70, v84
  27ac: v_fma_f32 v77, v100, v70, v85
  27b4: v_fma_f32 v91, v97, v70, v93
  27bc: v_mul_legacy_f32_e64 v90, -v35, v71
  27c4: v_fmac_f32_e64 v90, -v37, v77
  27cc: v_fmac_f32_e64 v90, -v40, v91
  27d4: v_fma_f32 v70, v90, -v35, -v71
  27dc: v_fma_f32 v92, v90, -v37, -v77
  27e4: v_fma_f32 v90, v90, -v40, -v91
  27ec: v_mul_legacy_f32_e32 v95, v70, v70
  27f0: v_fmac_f32_e32 v95, v92, v92
  27f4: v_fmac_f32_e32 v95, v90, v90
  27f8: v_rsq_f32_e32 v95, v95
  27fc: v_mul_legacy_f32_e64 v95, v95, s79 clamp
  2804: v_fmac_f32_e32 v71, v95, v70
  2808: v_fmac_f32_e32 v77, v95, v92
  280c: v_fmac_f32_e32 v91, v95, v90
  2810: v_mov_b32_e32 v95, v96
  2814: v_mul_legacy_f32_e32 v70, v71, v71
  2818: v_fmac_f32_e32 v70, v77, v77
  281c: v_fmac_f32_e32 v70, v91, v91
  2820: v_rsq_f32_e32 v90, v70
  2824: v_mul_legacy_f32_e32 v70, v77, v90
  2828: v_mul_legacy_f32_e32 v71, v71, v90
  282c: v_mul_legacy_f32_e32 v77, v91, v90
L_2830:
  2830: s_andn2_b32 exec_lo, s17, exec_lo
  2834: s_nop 0
  2838: v_mov_b32_e32 v77, v68
  283c: v_mov_b32_e32 v95, v96
  2840: s_mov_b32 exec_lo, s17
  2844: s_buffer_load_dwordx4 s[16:19], s[32:35], s69
  284c: v_cvt_f32_ubyte3_e32 v96, s36
  2850: v_mov_b32_e32 v92, 1.0
  2854: s_andn2_b32 vcc_lo, exec_lo, s78
  2858: s_waitcnt lgkmcnt(0)
  285c: v_readfirstlane_b32 s19, v96
  2860: v_mov_b32_e32 v91, v92
  2864: v_mov_b32_e32 v90, v92
  2868: v_mul_legacy_f32_e64 v96, 0x3b808081, s19            ; 0x3b808081=0.003921569f
  2874: v_readfirstlane_b32 s19, v96
  2878: v_sub_f32_e32 v88, s17, v88
  287c: v_sub_f32_e32 v89, s16, v89
  2880: v_sub_f32_e32 v87, s18, v87
  2884: v_fmac_f32_e32 v78, s19, v88
  2888: v_fmac_f32_e32 v79, s19, v89
  288c: v_fmac_f32_e32 v86, s19, v87
  2890: v_sub_f32_e32 v88, v76, v30
  2894: v_mul_legacy_f32_e32 v98, s74, v78
  2898: v_mul_legacy_f32_e32 v87, s71, v78
  289c: v_mul_legacy_f32_e32 v103, s77, v78
  28a0: v_mov_b32_e32 v78, v70
  28a4: v_sub_f32_e32 v70, v74, v29
  28a8: v_fmac_f32_e32 v98, s73, v79
  28ac: v_fmac_f32_e32 v87, s70, v79
  28b0: v_fmac_f32_e32 v103, s76, v79
  28b4: v_mov_b32_e32 v79, v71
  28b8: v_mul_legacy_f32_e32 v71, v65, v65
  28bc: v_fmac_f32_e32 v98, s72, v86
  28c0: v_fma_f32 v102, -s51, v86, -v87
  28c8: v_fmac_f32_e32 v103, s75, v86
  28cc: v_sub_f32_e32 v86, v75, v31
  28d0: v_fma_f32 v70, v70, v71, v29
  28d8: v_fma_f32 v86, v86, v71, v31
  28e0: v_fma_f32 v71, v88, v71, v30
  28e8: v_mul_legacy_f32_e32 v87, v99, v86
  28ec: v_mul_legacy_f32_e32 v89, v86, v84
  28f0: v_fmac_f32_e32 v87, v100, v70
  28f4: v_fmac_f32_e32 v89, v70, v85
  28f8: v_fmac_f32_e32 v87, v97, v71
  28fc: v_fmac_f32_e32 v89, v71, v93
  2900: v_fmac_f32_e64 v95, -v87, v87
  2908: v_fma_f32 v87, v87, v89, -v94
  2910: v_rcp_f32_e32 v88, v95
  2914: v_mul_legacy_f32_e64 v87, v87, v88 clamp
  291c: v_fmac_f32_e32 v84, v99, v87
  2920: v_fmac_f32_e32 v85, v100, v87
  2924: v_fmac_f32_e32 v93, v97, v87
  2928: v_mul_legacy_f32_e32 v88, v84, v86
  292c: v_fmac_f32_e32 v88, v85, v70
  2930: v_fmac_f32_e32 v88, v93, v71
  2934: v_fma_f32 v95, v88, v86, -v84
  293c: v_fma_f32 v96, v88, v70, -v85
  2944: v_fma_f32 v97, v88, v71, -v93
  294c: v_mul_legacy_f32_e32 v86, v95, v95
  2950: v_fmac_f32_e32 v86, v96, v96
  2954: v_fmac_f32_e32 v86, v97, v97
  2958: v_add_f32_e32 v70, 0x38d1b717, v86                   ; 0x38d1b717=0.0001f
  2960: v_rsq_f32_e32 v70, v70
  2964: v_mul_legacy_f32_e64 v99, v70, s79 clamp
  296c: v_fma_f32 v71, v99, v95, v84
  2974: v_fma_f32 v70, v99, v96, v85
  297c: v_fma_f32 v94, v99, v97, v93
  2984: v_mul_legacy_f32_e32 v104, v99, v96
  2988: v_mul_legacy_f32_e32 v105, v99, v95
  298c: v_mul_legacy_f32_e32 v86, v71, v71
  2990: v_mul_legacy_f32_e32 v106, v99, v97
  2994: v_fmac_f32_e32 v86, v70, v70
  2998: v_fmac_f32_e32 v86, v94, v94
  299c: v_add_f32_e32 v86, 0x38d1b717, v86                   ; 0x38d1b717=0.0001f
  29a4: v_rsq_f32_e32 v86, v86
  29a8: v_mul_legacy_f32_e32 v87, v86, v86
  29ac: v_mul_legacy_f32_e32 v88, v71, v86
  29b0: v_mul_legacy_f32_e32 v89, v94, v86
  29b4: v_mul_legacy_f32_e32 v83, v87, v83
  29b8: v_mul_legacy_f32_e32 v87, v70, v86
  29bc: s_cbranch_vccnz 28                                   ; -> L_2a30
  29c0: s_lshl_b32 s2, s81, 5
  29c4: v_cubema_f32 v90, v98, v102, v103
  29cc: s_load_dwordx8 s[16:23], s[14:15], s2
  29d4: v_mov_b32_e32 v91, 0x3fc00000                        ; 0x3fc00000=1.5f
  29dc: v_cubesc_f32 v92, v98, v102, v103
  29e4: v_cubetc_f32 v95, v98, v102, v103
  29ec: v_rcp_f32_e64 v90, |v90|
  29f4: s_movk_i32 s24, 0x92
  29f8: s_mov_b32 s25, 0xc00000
  2a00: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2a08: s_mov_b32 s27, 0
  2a0c: v_mad_f32 v92, v92, v90, v91
  2a14: v_mac_f32_e32 v91, v95, v90
  2a18: v_cubeid_f32 v90, v98, v102, v103
  2a20: s_waitcnt lgkmcnt(0)
  2a24: image_sample_lz v[90:92], [v92,v91,v90], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_2a30:
  2a30: v_mov_b32_e32 v97, 1.0
  2a34: s_andn2_b32 vcc_lo, exec_lo, s7
  2a38: v_mov_b32_e32 v96, v97
  2a3c: v_mov_b32_e32 v95, v97
  2a40: v_mov_b32_e32 v101, v97
  2a44: v_mov_b32_e32 v100, v97
  2a48: v_mov_b32_e32 v99, v97
  2a4c: s_cbranch_vccnz 0x3ac                                ; -> L_3900
  2a50: s_lshl_b32 s2, s80, 5
  2a54: v_cubesc_f32 v95, v98, v102, v103
  2a5c: v_cubetc_f32 v96, v98, v102, v103
  2a64: v_cubeid_f32 v97, v98, v102, v103
  2a6c: v_cubema_f32 v98, v98, v102, v103
  2a74: s_load_dwordx8 s[16:23], s[14:15], s2
  2a7c: v_mov_b32_e32 v107, 0x3fc00000                       ; 0x3fc00000=1.5f
  2a84: v_fmac_f32_e64 v71, -v105, v82
  2a8c: v_mul_legacy_f32_e64 v99, 0x42200000, s79            ; 0x42200000=40f
  2a98: v_rcp_f32_e64 v98, |v98|
  2aa0: s_mov_b32 s24, 0
  2aa4: s_mov_b32 s25, 0xc00000
  2aac: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2ab4: s_mov_b32 s27, 0
  2ab8: v_fmac_f32_e64 v70, -v104, v82
  2ac0: v_mul_legacy_f32_e32 v71, v71, v86
  2ac4: v_fmac_f32_e64 v94, -v106, v82
  2acc: s_buffer_load_dwordx4 s[28:31], s[32:35], s69
  2ad4: v_mad_f32 v95, v95, v98, v107
  2adc: v_mad_f32 v96, v96, v98, v107
  2ae4: v_mul_legacy_f32_e32 v70, v70, v86
  2ae8: v_mul_legacy_f32_e32 v82, v94, v86
  2aec: s_waitcnt lgkmcnt(0)
  2af0: image_sample_l v[99:101], [v95,v96,v97,v99], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2afc: v_mul_legacy_f32_e32 v95, v84, v84
  2b00: v_mul_legacy_f32_e32 v84, v71, v84
  2b04: v_fmac_f32_e32 v95, v85, v85
  2b08: v_fmac_f32_e32 v84, v70, v85
  2b0c: v_fmac_f32_e32 v95, v93, v93
  2b10: v_fmac_f32_e32 v84, v82, v93
  2b14: v_subrev_f32_e32 v93, s28, v17
  2b18: v_sub_f32_e32 v85, v108, v95
  2b1c: v_fmac_f32_e32 v85, v84, v84
  2b20: v_sqrt_f32_e32 v85, v85
  2b24: v_sub_f32_e32 v84, v84, v85
  2b28: v_subrev_f32_e32 v85, s29, v18
  2b2c: v_fmac_f32_e32 v93, v84, v70
  2b30: v_fmac_f32_e32 v85, v84, v71
  2b34: v_subrev_f32_e32 v70, s30, v12
  2b38: v_mul_legacy_f32_e32 v71, s74, v85
  2b3c: v_fmac_f32_e32 v70, v84, v82
  2b40: v_mul_legacy_f32_e32 v82, s71, v85
  2b44: v_mul_legacy_f32_e32 v84, s77, v85
  2b48: v_fmac_f32_e32 v71, s73, v93
  2b4c: v_fmac_f32_e32 v82, s70, v93
  2b50: v_fmac_f32_e32 v84, s76, v93
  2b54: v_fmac_f32_e32 v71, s72, v70
  2b58: v_fmac_f32_e32 v82, s51, v70
  2b5c: v_fmac_f32_e32 v84, s75, v70
  2b60: v_cubema_f32 v93, -v71, v82, -v84
  2b68: v_cubetc_f32 v70, -v71, v82, -v84
  2b70: v_cubesc_f32 v85, -v71, v82, -v84
  2b78: v_cubeid_f32 v71, -v71, v82, -v84
  2b80: v_rcp_f32_e64 v93, |v93|
  2b88: v_mad_f32 v82, v85, v93, v107
  2b90: v_mac_f32_e32 v107, v70, v93
  2b94: image_sample_l v[95:97], [v82,v107,v71,v72], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2ba0: s_branch 0x357                                       ; -> L_3900
  2ba4: s_nop 0
L_2ba8:
  2ba8: v_rcp_f32_e32 v73, v69
  2bac: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  2bb4: s_mov_b32 s2, 0x3c257eb5                             ; 0x3c257eb5=0.01010101f
  2bbc: v_cmp_gt_f32_e32 vcc_lo, 0, v94
  2bc0: s_mov_b32 s27, 0
  2bc4: v_sqrt_f32_e64 v78, |v94|
  2bcc: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2bd4: s_mov_b32 s25, 0xc00000
  2bdc: s_movk_i32 s24, 0x92
  2be0: v_mov_b32_e32 v79, v71
  2be4: v_mul_legacy_f32_e32 v73, v108, v73
  2be8: v_rsq_f32_e32 v77, v73
  2bec: v_cndmask_b32_e64 v78, v78, -v78, vcc_lo
  2bf4: v_mul_legacy_f32_e32 v73, s42, v73
  2bf8: v_fma_f32 v78, v78, 0.5, 0.5
  2c00: v_fma_f32 v77, v77, s2, 0xbc257eb5 clamp             ; 0xbc257eb5=-0.01010101f
  2c0c: v_sqrt_f32_e32 v77, v77
  2c10: s_waitcnt lgkmcnt(0)
  2c14: image_sample_lz v[86:87], [v78,v77], s[16:23], s[24:27] dmask:0x3 dim:SQ_RSRC_IMG_2D
  2c20: v_mul_legacy_f32_e32 v77, v102, v69
  2c24: v_fma_f32 v78, v111, v69, s38 clamp
  2c2c: v_fma_f32 v77, -v77, v77, 1.0 clamp
  2c34: v_mul_legacy_f32_e32 v77, v77, v77
  2c38: v_mul_legacy_f32_e32 v77, v77, v85
  2c3c: v_mul_legacy_f32_e32 v83, v77, v78
  2c40: v_mov_b32_e32 v78, v70
  2c44: v_mov_b32_e32 v77, v68
  2c48: v_mul_legacy_f32_e32 v80, v73, v83
  2c4c: s_waitcnt vmcnt(0)
  2c50: v_mul_legacy_f32_e32 v81, v80, v87
  2c54: v_mul_legacy_f32_e32 v73, v80, v86
  2c58: s_and_saveexec_b32 s2, s0
  2c5c: s_cbranch_execz 32                                   ; -> L_2ce0
  2c60: v_mul_legacy_f32_e64 v77, -v35, v76
  2c68: v_fmac_f32_e64 v77, -v37, v75
  2c70: v_fmac_f32_e64 v77, -v40, v74
  2c78: v_fma_f32 v78, v77, -v35, -v76
  2c80: v_fma_f32 v79, v77, -v37, -v75
  2c88: v_fma_f32 v77, v77, -v40, -v74
  2c90: v_mul_legacy_f32_e32 v84, v78, v78
  2c94: v_fmac_f32_e32 v84, v79, v79
  2c98: v_fmac_f32_e32 v84, v77, v77
  2c9c: v_rsq_f32_e32 v84, v84
  2ca0: v_mul_legacy_f32_e64 v84, v84, s79 clamp
  2ca8: v_fma_f32 v85, v84, v78, v76
  2cb0: v_fma_f32 v78, v84, v79, v75
  2cb8: v_fma_f32 v77, v84, v77, v74
  2cc0: v_mul_legacy_f32_e32 v79, v85, v85
  2cc4: v_fmac_f32_e32 v79, v78, v78
  2cc8: v_fmac_f32_e32 v79, v77, v77
  2ccc: v_rsq_f32_e32 v84, v79
  2cd0: v_mul_legacy_f32_e32 v78, v78, v84
  2cd4: v_mul_legacy_f32_e32 v79, v85, v84
  2cd8: v_mul_legacy_f32_e32 v77, v77, v84
  2cdc: s_nop 0
L_2ce0:
  2ce0: s_mov_b32 exec_lo, s2
  2ce4: v_mul_legacy_f32_e32 v84, v76, v31
  2ce8: v_mul_legacy_f32_e32 v93, s77, v71
  2cec: v_mov_b32_e32 v92, 1.0
  2cf0: s_andn2_b32 vcc_lo, exec_lo, s78
  2cf4: v_fmac_f32_e32 v84, v75, v29
  2cf8: v_fmac_f32_e32 v93, s76, v70
  2cfc: v_mov_b32_e32 v91, v92
  2d00: v_mov_b32_e32 v90, v92
  2d04: v_fmac_f32_e32 v84, v74, v30
  2d08: v_fmac_f32_e32 v93, s75, v68
  2d0c: v_fma_f32 v86, v84, v31, -v76
  2d14: v_fma_f32 v85, v84, v29, -v75
  2d1c: v_fma_f32 v84, v84, v30, -v74
  2d24: v_mul_legacy_f32_e32 v87, v86, v86
  2d28: v_fmac_f32_e32 v87, v85, v85
  2d2c: v_fmac_f32_e32 v87, v84, v84
  2d30: v_rsq_f32_e32 v87, v87
  2d34: v_mul_legacy_f32_e64 v87, v87, s79 clamp
  2d3c: v_fma_f32 v88, v87, v86, v76
  2d44: v_fma_f32 v85, v87, v85, v75
  2d4c: v_fma_f32 v84, v87, v84, v74
  2d54: v_mul_legacy_f32_e32 v86, v88, v88
  2d58: v_fmac_f32_e32 v86, v85, v85
  2d5c: v_fmac_f32_e32 v86, v84, v84
  2d60: v_rsq_f32_e32 v86, v86
  2d64: v_mul_legacy_f32_e32 v89, v84, v86
  2d68: v_mul_legacy_f32_e32 v84, v86, v86
  2d6c: v_mul_legacy_f32_e32 v87, v85, v86
  2d70: v_mul_legacy_f32_e32 v85, s71, v71
  2d74: v_mul_legacy_f32_e32 v88, v88, v86
  2d78: v_mul_legacy_f32_e32 v83, v84, v83
  2d7c: v_mul_legacy_f32_e32 v84, s74, v71
  2d80: v_fmac_f32_e32 v85, s70, v70
  2d84: v_fmac_f32_e32 v84, s73, v70
  2d88: v_fma_f32 v85, -s51, v68, -v85
  2d90: v_fmac_f32_e32 v84, s72, v68
  2d94: s_cbranch_vccnz 28                                   ; -> L_2e08
  2d98: s_lshl_b32 s2, s81, 5
  2d9c: v_cubema_f32 v90, v84, v85, v93
  2da4: s_load_dwordx8 s[16:23], s[14:15], s2
  2dac: v_cubesc_f32 v91, v84, v85, v93
  2db4: v_mov_b32_e32 v92, 0x3fc00000                        ; 0x3fc00000=1.5f
  2dbc: v_cubetc_f32 v94, v84, v85, v93
  2dc4: v_rcp_f32_e64 v90, |v90|
  2dcc: v_cubeid_f32 v95, v84, v85, v93
  2dd4: s_movk_i32 s24, 0x92
  2dd8: s_mov_b32 s25, 0xc00000
  2de0: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2de8: s_mov_b32 s27, 0
  2dec: v_mad_f32 v91, v91, v90, v92
  2df4: v_mac_f32_e32 v92, v94, v90
  2df8: s_waitcnt lgkmcnt(0)
  2dfc: image_sample_lz v[90:92], [v91,v92,v95], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_2e08:
  2e08: v_mov_b32_e32 v97, 1.0
  2e0c: s_andn2_b32 vcc_lo, exec_lo, s7
  2e10: v_mov_b32_e32 v96, v97
  2e14: v_mov_b32_e32 v95, v97
  2e18: v_mov_b32_e32 v101, v97
  2e1c: v_mov_b32_e32 v100, v97
  2e20: v_mov_b32_e32 v99, v97
  2e24: s_cbranch_vccnz 0x2b2                                ; -> L_38f0
  2e28: s_lshl_b32 s2, s80, 5
  2e2c: v_cubema_f32 v98, v84, v85, v93
  2e34: s_load_dwordx8 s[16:23], s[14:15], s2
  2e3c: v_cubetc_f32 v94, v84, v85, v93
  2e44: v_cubeid_f32 v95, v84, v85, v93
  2e4c: v_cubesc_f32 v84, v84, v85, v93
  2e54: v_rcp_f32_e64 v85, |v98|
  2e5c: v_mov_b32_e32 v96, 0x3fc00000                        ; 0x3fc00000=1.5f
  2e64: v_mul_legacy_f32_e64 v99, 0x42200000, s79            ; 0x42200000=40f
  2e70: s_mov_b32 s24, 0
  2e74: s_mov_b32 s25, 0xc00000
  2e7c: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2e84: s_mov_b32 s27, 0
  2e88: v_mov_b32_e32 v93, v99
  2e8c: v_sub_f32_e32 v93, v68, v89
  2e90: v_sub_f32_e32 v97, v108, v69
  2e94: v_mad_f32 v84, v84, v85, v96
  2e9c: v_mad_f32 v85, v94, v85, v96
  2ea4: s_waitcnt lgkmcnt(0)
  2ea8: image_sample_l v[99:101], [v84,v85,v95,v99], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2eb4: v_sub_f32_e32 v84, v71, v88
  2eb8: v_sub_f32_e32 v85, v70, v87
  2ebc: v_fma_f32 v84, v84, v82, v88
  2ec4: v_fma_f32 v85, v85, v82, v87
  2ecc: v_fma_f32 v82, v93, v82, v89
  2ed4: v_mul_legacy_f32_e32 v93, v84, v76
  2ed8: v_fmac_f32_e32 v93, v85, v75
  2edc: v_fmac_f32_e32 v93, v82, v74
  2ee0: v_fmac_f32_e32 v97, v93, v93
  2ee4: v_sqrt_f32_e32 v94, v97
  2ee8: v_sub_f32_e32 v93, v93, v94
  2eec: v_fma_f32 v76, v93, v84, -v76
  2ef4: v_fma_f32 v74, v93, v82, -v74
  2efc: v_fma_f32 v75, v93, v85, -v75
  2f04: v_mul_legacy_f32_e32 v84, s71, v76
  2f08: v_mul_legacy_f32_e32 v82, s74, v76
  2f0c: v_mul_legacy_f32_e32 v76, s77, v76
  2f10: v_fmac_f32_e32 v84, s70, v75
  2f14: v_fmac_f32_e32 v82, s73, v75
  2f18: v_fmac_f32_e32 v76, s76, v75
  2f1c: v_fmac_f32_e32 v84, s51, v74
  2f20: v_fmac_f32_e32 v82, s72, v74
  2f24: v_fmac_f32_e32 v76, s75, v74
  2f28: v_cubema_f32 v74, -v82, v84, -v76
  2f30: v_cubetc_f32 v75, -v82, v84, -v76
  2f38: v_cubesc_f32 v85, -v82, v84, -v76
  2f40: v_cubeid_f32 v76, -v82, v84, -v76
  2f48: v_rcp_f32_e64 v74, |v74|
  2f50: v_mad_f32 v85, v85, v74, v96
  2f58: v_mac_f32_e32 v96, v75, v74
  2f5c: image_sample_l v[95:97], [v85,v96,v76,v72], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2f68: s_branch 0x261                                       ; -> L_38f0
  2f6c: s_nop 0
L_2f70:
  2f70: v_mov_b32_e32 v97, 1.0
  2f74: v_mov_b32_e32 v83, 0
  2f78: v_mov_b32_e32 v77, v68
  2f7c: v_mov_b32_e32 v79, v71
  2f80: v_mov_b32_e32 v78, v70
  2f84: v_mov_b32_e32 v96, v97
  2f88: v_mov_b32_e32 v95, v97
  2f8c: v_mov_b32_e32 v101, v97
  2f90: v_mov_b32_e32 v100, v97
  2f94: v_mov_b32_e32 v99, v97
  2f98: v_mov_b32_e32 v92, v97
  2f9c: v_mov_b32_e32 v91, v97
  2fa0: v_mov_b32_e32 v90, v97
  2fa4: v_mov_b32_e32 v86, v97
  2fa8: v_mov_b32_e32 v81, v83
  2fac: v_mov_b32_e32 v73, v83
  2fb0: v_mov_b32_e32 v89, v68
  2fb4: v_mov_b32_e32 v88, v71
  2fb8: v_mov_b32_e32 v87, v70
  2fbc: v_mov_b32_e32 v80, v83
  2fc0: s_mov_b32 s5, exec_lo
  2fc4: v_cmpx_gt_f32_e32 0x80000000, v84                    ; 0x80000000=-0f
  2fcc: s_cbranch_execz 0x246                                ; -> L_38e8
  2fd0: s_buffer_load_dwordx8 s[16:23], s[32:35], s69
  2fd8: v_sub_f32_e64 v82, 0, s31
  2fe0: v_sub_f32_e64 v81, 0, s79
  2fe8: s_lshr_b32 s2, s50, 16
  2fec: v_mov_b32_e32 v89, s31
  2ff0: v_cvt_f32_f16_e32 v99, s2
  2ff4: v_mul_legacy_f32_e32 v73, v102, v69
  2ff8: v_mov_b32_e32 v88, 0x40400000                        ; 0x40400000=3f
  3000: v_cvt_f32_f16_e32 v102, s50
  3004: v_fma_f32 v73, -v73, v73, 1.0 clamp
  300c: v_mul_legacy_f32_e64 v103, s72, s31
  3014: v_mov_b32_e32 v77, v68
  3018: v_mov_b32_e32 v79, v71
  301c: v_mov_b32_e32 v78, v70
  3020: s_waitcnt lgkmcnt(0)
  3024: v_subrev_f32_e32 v86, s17, v18
  3028: v_readfirstlane_b32 s17, v82
  302c: v_mul_legacy_f32_e32 v82, s71, v76
  3030: v_subrev_f32_e32 v83, s16, v17
  3034: v_readfirstlane_b32 s16, v81
  3038: v_mul_legacy_f32_e32 v81, s74, v76
  303c: v_cvt_f32_f16_sdwa v101, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  3044: v_fma_f32 v82, -v75, s70, -v82
  304c: v_cvt_f32_f16_e32 v100, s23
  3050: v_fma_f32 v93, -v75, s73, -v81
  3058: v_fmac_f32_e64 v82, -v74, s51
  3060: v_subrev_f32_e32 v87, s18, v12
  3064: v_fmac_f32_e64 v93, -v74, s72
  306c: v_cmp_le_f32_e64 s2, 0, v82
  3074: v_fma_f32 v90, -v82, s71, -v76
  307c: v_fma_f32 v91, -v82, s70, -v75
  3084: v_cmp_le_f32_e32 vcc_lo, 0, v93
  3088: v_fma_f32 v80, -v93, s74, -v76
  3090: v_cndmask_b32_e64 v95, s16, v98, s2
  3098: v_fma_f32 v81, -v93, s73, -v75
  30a0: v_fma_f32 v96, -v82, s51, -v74
  30a8: v_cndmask_b32_e32 v89, s17, v89, vcc_lo
  30ac: v_fma_f32 v92, -v93, s72, -v74
  30b4: v_fmac_f32_e64 v80, -v95, s71
  30bc: v_fmac_f32_e64 v81, -v95, s70
  30c4: v_mul_legacy_f32_e64 v98, s70, s79
  30cc: v_fmac_f32_e64 v90, -v89, s74
  30d4: v_fmac_f32_e64 v91, -v89, s73
  30dc: v_fmac_f32_e64 v96, -v89, s72
  30e4: v_mul_legacy_f32_e32 v89, v80, v80
  30e8: v_fmac_f32_e64 v92, -v95, s51
  30f0: v_mul_legacy_f32_e32 v97, v90, v90
  30f4: v_fmac_f32_e32 v89, v81, v81
  30f8: v_fmac_f32_e32 v97, v91, v91
  30fc: v_fmac_f32_e32 v89, v92, v92
  3100: v_fmac_f32_e32 v97, v96, v96
  3104: v_rsq_f32_e32 v89, v89
  3108: v_rsq_f32_e32 v95, v97
  310c: v_mul_legacy_f32_e64 v97, s51, s79
  3114: v_mul_legacy_f32_e32 v80, v89, v80
  3118: v_mul_legacy_f32_e32 v81, v89, v81
  311c: v_mul_legacy_f32_e32 v89, v89, v92
  3120: v_mul_legacy_f32_e64 v92, s71, s79
  3128: v_mul_legacy_f32_e32 v80, s71, v80
  312c: v_mul_legacy_f32_e32 v90, v95, v90
  3130: v_mul_legacy_f32_e32 v91, v95, v91
  3134: v_mul_legacy_f32_e32 v95, v95, v96
  3138: v_subrev_f32_e32 v96, v97, v74
  313c: v_fmac_f32_e32 v80, s70, v81
  3140: v_mul_legacy_f32_e32 v90, s74, v90
  3144: v_subrev_f32_e32 v81, v98, v75
  3148: v_fmac_f32_e32 v80, s51, v89
  314c: v_fmac_f32_e32 v90, s73, v91
  3150: v_cndmask_b32_e64 v80, v80, -v80, s2
  3158: v_fmac_f32_e32 v90, s72, v95
  315c: v_mul_legacy_f32_e64 v95, s74, s31
  3164: s_mov_b32 s2, 0x3c9f7a3d                             ; 0x3c9f7a3d=0.01946747f
  316c: v_fma_f32 v80, v80, v100, v101 clamp
  3174: v_cndmask_b32_e64 v89, v90, -v90, vcc_lo
  317c: v_mul_legacy_f32_e64 v90, s73, s31
  3184: v_subrev_f32_e32 v104, v90, v98
  3188: v_mac_f32_e32 v88, -2.0, v80
  318c: v_mul_f32_e32 v73, v73, v80
  3190: v_add_f32_e32 v80, v98, v75
  3194: v_fma_f32 v89, v89, v102, v99 clamp
  319c: v_subrev_f32_e32 v81, v90, v81
  31a0: v_subrev_f32_e32 v101, v95, v92
  31a4: v_add_f32_e32 v80, v90, v80
  31a8: v_subrev_f32_e32 v90, v92, v76
  31ac: v_mul_f32_e32 v73, v73, v89
  31b0: v_fma_f32 v91, v89, -2.0, 0x40400000                 ; 0x40400000=3f
  31bc: v_add_f32_e32 v99, v101, v76
  31c0: v_subrev_f32_e32 v101, v101, v76
  31c4: v_subrev_f32_e32 v89, v95, v90
  31c8: v_add_f32_e32 v90, v92, v76
  31cc: v_subrev_f32_e32 v98, v103, v97
  31d0: v_mul_legacy_f32_e32 v100, v99, v99
  31d4: v_mul_legacy_f32_e32 v102, v101, v101
  31d8: v_add_f32_e32 v90, v95, v90
  31dc: v_subrev_f32_e32 v95, v103, v96
  31e0: v_add_f32_e32 v96, v97, v74
  31e4: v_add_f32_e32 v97, v98, v74
  31e8: v_mul_legacy_f32_e32 v92, v90, v90
  31ec: v_subrev_f32_e32 v98, v98, v74
  31f0: v_add_f32_e32 v96, v103, v96
  31f4: v_subrev_f32_e32 v103, v104, v75
  31f8: v_mul_f32_e32 v73, v73, v73
  31fc: v_fmac_f32_e32 v92, v80, v80
  3200: v_fmac_f32_e32 v102, v103, v103
  3204: v_fmac_f32_e32 v92, v96, v96
  3208: v_fmac_f32_e32 v102, v98, v98
  320c: v_rsq_f32_e32 v92, v92
  3210: v_rsq_f32_e32 v102, v102
  3214: v_mul_legacy_f32_e32 v96, v92, v96
  3218: v_mul_legacy_f32_e32 v80, v92, v80
  321c: v_mul_legacy_f32_e32 v90, v92, v90
  3220: v_add_f32_e32 v92, v104, v75
  3224: v_mul_legacy_f32_e32 v98, v102, v98
  3228: v_mul_legacy_f32_e32 v101, v102, v101
  322c: v_fmac_f32_e32 v100, v92, v92
  3230: v_mul_legacy_f32_e32 v105, v98, v80
  3234: v_fmac_f32_e32 v100, v97, v97
  3238: v_rsq_f32_e32 v100, v100
  323c: v_mul_legacy_f32_e32 v97, v100, v97
  3240: v_mul_legacy_f32_e32 v92, v100, v92
  3244: v_mul_legacy_f32_e32 v99, v100, v99
  3248: v_mul_legacy_f32_e32 v100, v102, v103
  324c: v_mul_legacy_f32_e32 v107, v90, v97
  3250: v_mul_legacy_f32_e32 v104, v96, v92
  3254: v_mul_legacy_f32_e32 v103, v80, v99
  3258: v_mul_legacy_f32_e32 v106, v100, v90
  325c: v_fma_f32 v107, v96, v99, -v107
  3264: v_fma_f32 v102, v90, v92, -v103
  326c: v_fma_f32 v103, v80, v97, -v104
  3274: v_fma_f32 v104, v100, v96, -v105
  327c: v_fma_f32 v105, v101, v80, -v106
  3284: v_mul_legacy_f32_e32 v106, v101, v96
  3288: v_fma_f32 v106, v98, v90, -v106
  3290: v_mul_legacy_f32_e32 v90, v7, v90
  3294: v_fmac_f32_e32 v90, v6, v80
  3298: v_mul_legacy_f32_e32 v80, v89, v89
  329c: v_fmac_f32_e32 v90, v5, v96
  32a0: v_fmac_f32_e32 v80, v81, v81
  32a4: v_fmac_f32_e32 v80, v95, v95
  32a8: v_rsq_f32_e32 v80, v80
  32ac: v_mul_legacy_f32_e32 v95, v80, v95
  32b0: v_mul_legacy_f32_e32 v81, v80, v81
  32b4: v_mul_legacy_f32_e32 v80, v80, v89
  32b8: v_mul_legacy_f32_e32 v96, v100, v95
  32bc: v_mul_legacy_f32_e32 v109, v101, v81
  32c0: v_mul_legacy_f32_e32 v108, v99, v95
  32c4: v_mul_legacy_f32_e32 v110, v97, v81
  32c8: v_fma_f32 v89, v98, v81, -v96
  32d0: v_fma_f32 v96, v100, v80, -v109
  32d8: v_mul_legacy_f32_e32 v109, v98, v80
  32dc: v_fma_f32 v108, v97, v80, -v108
  32e4: v_fma_f32 v110, v92, v95, -v110
  32ec: v_fma_f32 v109, v101, v95, -v109
  32f4: v_mul_legacy_f32_e32 v101, v7, v101
  32f8: v_fmac_f32_e32 v101, v6, v100
  32fc: v_fmac_f32_e32 v101, v5, v98
  3300: v_mul_legacy_f32_e32 v98, v92, v80
  3304: v_mul_legacy_f32_e32 v80, v7, v80
  3308: v_fma_f32 v98, v99, v81, -v98
  3310: v_mul_legacy_f32_e32 v99, v7, v99
  3314: v_fmac_f32_e32 v80, v6, v81
  3318: v_fmac_f32_e32 v99, v6, v92
  331c: v_fmac_f32_e32 v80, v5, v95
  3320: v_fmac_f32_e32 v99, v5, v97
  3324: v_max_f32_e64 v81, v80, v80 clamp
  332c: v_max_f32_e64 v80, -v80, -v80 clamp
  3334: v_max_f32_e64 v92, v99, v99 clamp
  333c: v_add_f32_e32 v81, v92, v81
  3340: v_max_f32_e64 v92, -v99, -v99 clamp
  3348: v_add_f32_e32 v80, v92, v80
  334c: v_mul_legacy_f32_e32 v92, v110, v110
  3350: v_fmac_f32_e32 v92, v108, v108
  3354: v_fmac_f32_e32 v92, v98, v98
  3358: v_rsq_f32_e32 v92, v92
  335c: v_mul_legacy_f32_e32 v95, v92, v110
  3360: v_mul_legacy_f32_e32 v97, v92, v108
  3364: v_mul_legacy_f32_e32 v92, v92, v98
  3368: v_mul_legacy_f32_e32 v98, v103, v103
  336c: v_fmac_f32_e32 v98, v107, v107
  3370: v_fmac_f32_e32 v98, v102, v102
  3374: v_rsq_f32_e32 v98, v98
  3378: v_mul_legacy_f32_e32 v99, v98, v103
  337c: v_mul_legacy_f32_e32 v100, v98, v107
  3380: v_mul_legacy_f32_e32 v98, v98, v102
  3384: v_mul_legacy_f32_e32 v102, v104, v104
  3388: v_mul_legacy_f32_e32 v103, v95, v99
  338c: v_fmac_f32_e32 v102, v106, v106
  3390: v_fmac_f32_e32 v103, v97, v100
  3394: v_fmac_f32_e32 v102, v105, v105
  3398: v_fmac_f32_e32 v103, v92, v98
  339c: v_rsq_f32_e32 v102, v102
  33a0: v_mul_legacy_f32_e32 v104, v102, v104
  33a4: v_mul_legacy_f32_e32 v106, v102, v106
  33a8: v_mul_legacy_f32_e32 v102, v102, v105
  33ac: v_mul_legacy_f32_e32 v99, v99, v104
  33b0: v_fmac_f32_e32 v99, v100, v106
  33b4: v_max_f32_e64 v100, v90, v90 clamp
  33bc: v_max_f32_e64 v90, -v90, -v90 clamp
  33c4: v_fmac_f32_e32 v99, v98, v102
  33c8: v_fma_f32 v98, 0xbb8edf71, |v103|, s2                ; 0xbb8edf71=-0.004360132f
  33d4: v_add_f32_e32 v80, v80, v90
  33d8: v_add_f32_e32 v81, v81, v100
  33dc: v_max_f32_e64 v100, v101, v101 clamp
  33e4: v_fma_f32 v90, v98, |v103|, 0xbd38da84               ; 0xbd38da84=-0.04513027f
  33f0: v_max_f32_e64 v98, -v101, -v101 clamp
  33f8: v_add_f32_e32 v81, v81, v100
  33fc: v_fma_f32 v90, v90, |v103|, 0x3db42b3c               ; 0x3db42b3c=0.08797309f
  3408: v_add_f32_e32 v98, v80, v98
  340c: v_fma_f32 v80, v90, |v103|, 0xbe5bae85               ; 0xbe5bae85=-0.2145329f
  3418: v_mul_legacy_f32_e32 v90, v89, v89
  341c: v_fma_f32 v80, v80, |v103|, 0x3fc90fdb               ; 0x3fc90fdb=1.570796f
  3428: v_fmac_f32_e32 v90, v109, v109
  342c: v_fmac_f32_e32 v90, v96, v96
  3430: v_rsq_f32_e32 v90, v90
  3434: v_mul_legacy_f32_e32 v89, v90, v89
  3438: v_mul_legacy_f32_e32 v100, v90, v109
  343c: v_mul_legacy_f32_e32 v90, v90, v96
  3440: v_mul_legacy_f32_e32 v101, v104, v89
  3444: v_mul_legacy_f32_e32 v89, v89, v95
  3448: v_fma_f32 v95, 0xbb8edf71, |v99|, s2                 ; 0xbb8edf71=-0.004360132f
  3454: v_fmac_f32_e32 v101, v106, v100
  3458: v_fmac_f32_e32 v89, v100, v97
  345c: v_fma_f32 v95, v95, |v99|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  3468: v_fmac_f32_e32 v101, v102, v90
  346c: v_fmac_f32_e32 v89, v90, v92
  3470: v_fma_f32 v92, v95, |v99|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  347c: v_fma_f32 v96, 0xbb8edf71, |v101|, s2                ; 0xbb8edf71=-0.004360132f
  3488: v_fma_f32 v95, 0xbb8edf71, |v89|, s2                 ; 0xbb8edf71=-0.004360132f
  3494: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v89             ; 0x80000000=-0f
  349c: v_fma_f32 v92, v92, |v99|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  34a8: v_fma_f32 v90, v96, |v101|, 0xbd38da84               ; 0xbd38da84=-0.04513027f
  34b4: v_fma_f32 v95, v95, |v89|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  34c0: v_sub_f32_e64 v96, 1.0, |v89|
  34c8: v_fma_f32 v92, v92, |v99|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  34d4: v_fma_f32 v90, v90, |v101|, 0x3db42b3c               ; 0x3db42b3c=0.08797309f
  34e0: v_fma_f32 v95, v95, |v89|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  34ec: v_sqrt_f32_e32 v96, v96
  34f0: v_fma_f32 v90, v90, |v101|, 0xbe5bae85               ; 0xbe5bae85=-0.2145329f
  34fc: v_fma_f32 v95, v95, |v89|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  3508: v_fma_f32 v90, v90, |v101|, 0x3fc90fdb               ; 0x3fc90fdb=1.570796f
  3514: v_fma_f32 v95, v95, |v89|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  3520: v_mul_legacy_f32_e32 v97, v95, v96
  3524: v_fma_f32 v95, -v95, v96, 0x40490fdb                 ; 0x40490fdb=3.141593f
  3530: v_cndmask_b32_e32 v89, v95, v97, vcc_lo
  3534: v_sub_f32_e64 v95, 1.0, |v103|
  353c: v_sub_f32_e64 v97, 1.0, |v99|
  3544: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v103            ; 0x80000000=-0f
  354c: v_sqrt_f32_e32 v95, v95
  3550: v_mul_legacy_f32_e32 v96, v80, v95
  3554: v_fma_f32 v80, -v80, v95, 0x40490fdb                 ; 0x40490fdb=3.141593f
  3560: v_sqrt_f32_e32 v95, v97
  3564: v_fma_f32 v97, v111, v69, s38 clamp
  356c: v_cndmask_b32_e32 v80, v80, v96, vcc_lo
  3570: v_sub_f32_e64 v96, 1.0, |v101|
  3578: v_mul_legacy_f32_e32 v85, v97, v85
  357c: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v99             ; 0x80000000=-0f
  3584: v_add_f32_e32 v80, 0xc0c90fdb, v80                   ; 0xc0c90fdb=-6.283185f
  358c: v_sqrt_f32_e32 v96, v96
  3590: v_mul_legacy_f32_e32 v85, v85, v88
  3594: v_mul_legacy_f32_e32 v88, v92, v95
  3598: v_mul_legacy_f32_e32 v85, v85, v91
  359c: v_fma_f32 v91, -v92, v95, 0x40490fdb                 ; 0x40490fdb=3.141593f
  35a8: v_mul_legacy_f32_e32 v85, v85, v73
  35ac: v_cndmask_b32_e32 v88, v91, v88, vcc_lo
  35b0: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v101            ; 0x80000000=-0f
  35b8: v_mul_legacy_f32_e32 v73, s42, v85
  35bc: v_add_f32_e32 v80, v80, v88
  35c0: v_mul_legacy_f32_e32 v88, v90, v96
  35c4: v_fma_f32 v90, -v90, v96, 0x40490fdb                 ; 0x40490fdb=3.141593f
  35d0: v_cndmask_b32_e32 v88, v90, v88, vcc_lo
  35d4: v_add_f32_e32 v80, v80, v88
  35d8: v_add_f32_e32 v80, v80, v89
  35dc: v_max_f32_e32 v80, 0, v80
  35e0: v_mul_legacy_f32_e32 v80, v73, v80
  35e4: v_max_f32_e64 v73, v94, v94 clamp
  35ec: v_fmac_f32_e32 v81, 4.0, v73
  35f0: v_mul_legacy_f32_e32 v73, 0x3d22f983, v80            ; 0x3d22f983=0.03978873f
  35f8: v_mul_legacy_f32_e32 v73, v73, v81
  35fc: v_mul_legacy_f32_e32 v81, 0x3da2f983, v80            ; 0x3da2f983=0.07957747f
  3604: v_mul_legacy_f32_e32 v81, v81, v98
  3608: s_and_saveexec_b32 s2, s0
  360c: s_cbranch_execz 54                                   ; -> L_36e8
  3610: v_mul_legacy_f32_e32 v77, s77, v35
  3614: s_mov_b32 s18, 0x3f8ccccd                            ; 0x3f8ccccd=1.1f
  361c: v_fmac_f32_e32 v77, s76, v37
  3620: v_fmac_f32_e32 v77, s75, v40
  3624: v_fma_f32 v77, v77, s18, 0x3e4ccccd clamp            ; 0x3e4ccccd=0.2f
  3630: v_add_f32_e32 v77, 0x3a83126f, v77                   ; 0x3a83126f=0.001f
  3638: v_fma_f32 v78, s77, -v77, v35
  3640: v_fma_f32 v79, s76, -v77, v37
  3648: v_fma_f32 v77, s75, -v77, v40
  3650: v_mul_legacy_f32_e32 v88, s77, v78
  3654: v_fmac_f32_e32 v88, s76, v79
  3658: v_fmac_f32_e32 v88, s75, v77
  365c: v_rcp_f32_e32 v88, v88
  3660: v_mul_legacy_f32_e32 v88, v84, v88
  3664: v_fma_f32 v78, v78, v88, v86
  366c: v_fma_f32 v79, v79, v88, v83
  3674: v_fma_f32 v77, v77, v88, v87
  367c: v_mul_legacy_f32_e32 v89, s71, v78
  3680: v_mul_legacy_f32_e32 v78, s74, v78
  3684: v_fmac_f32_e32 v89, s70, v79
  3688: v_fmac_f32_e32 v78, s73, v79
  368c: v_fmac_f32_e32 v89, s51, v77
  3690: v_fmac_f32_e32 v78, s72, v77
  3694: v_med3_f32 v77, v89, s16, s79
  369c: v_med3_f32 v78, v78, s17, s31
  36a4: v_fma_f32 v79, s71, v77, v76
  36ac: v_fma_f32 v88, s70, v77, v75
  36b4: v_fma_f32 v77, s51, v77, v74
  36bc: v_fmac_f32_e32 v79, s74, v78
  36c0: v_fmac_f32_e32 v88, s73, v78
  36c4: v_fmac_f32_e32 v77, s72, v78
  36c8: v_mul_legacy_f32_e32 v89, v79, v79
  36cc: v_fmac_f32_e32 v89, v88, v88
  36d0: v_fmac_f32_e32 v89, v77, v77
  36d4: v_rsq_f32_e32 v89, v89
  36d8: v_mul_legacy_f32_e32 v78, v88, v89
  36dc: v_mul_legacy_f32_e32 v79, v79, v89
  36e0: v_mul_legacy_f32_e32 v77, v77, v89
  36e4: s_nop 0
L_36e8:
  36e8: s_mov_b32 exec_lo, s2
  36ec: v_mul_legacy_f32_e32 v88, s77, v31
  36f0: v_mov_b32_e32 v92, 1.0
  36f4: s_andn2_b32 vcc_lo, exec_lo, s78
  36f8: v_fmac_f32_e32 v88, s76, v29
  36fc: v_fmac_f32_e64 v88, v30, s75 clamp
  3704: v_add_f32_e32 v88, 0x3a83126f, v88                   ; 0x3a83126f=0.001f
  370c: v_fma_f32 v90, s77, -v88, v31
  3714: v_fma_f32 v89, s76, -v88, v29
  371c: v_fma_f32 v88, s75, -v88, v30
  3724: v_mul_legacy_f32_e32 v91, s77, v90
  3728: v_fmac_f32_e32 v91, s76, v89
  372c: v_fmac_f32_e32 v91, s75, v88
  3730: v_rcp_f32_e32 v91, v91
  3734: v_mul_legacy_f32_e32 v91, v84, v91
  3738: v_fmac_f32_e32 v86, v90, v91
  373c: v_fmac_f32_e32 v83, v89, v91
  3740: v_fmac_f32_e32 v87, v88, v91
  3744: v_mov_b32_e32 v91, v92
  3748: v_mov_b32_e32 v90, v92
  374c: v_mul_legacy_f32_e32 v94, s71, v86
  3750: v_mul_legacy_f32_e32 v98, s74, v86
  3754: v_fmac_f32_e32 v94, s70, v83
  3758: v_fmac_f32_e32 v98, s73, v83
  375c: v_fmac_f32_e32 v94, s51, v87
  3760: v_fmac_f32_e32 v98, s72, v87
  3764: v_med3_f32 v83, v94, s16, s79
  376c: v_med3_f32 v86, v98, s17, s31
  3774: v_fmac_f32_e32 v76, s71, v83
  3778: v_fmac_f32_e32 v75, s70, v83
  377c: v_fmac_f32_e32 v74, s51, v83
  3780: v_fmac_f32_e32 v76, s74, v86
  3784: v_fmac_f32_e32 v75, s73, v86
  3788: v_fmac_f32_e32 v74, s72, v86
  378c: v_mul_legacy_f32_e32 v83, v76, v76
  3790: v_fmac_f32_e32 v83, v75, v75
  3794: v_fmac_f32_e32 v83, v74, v74
  3798: v_add_f32_e32 v83, 0x358637bd, v83                   ; 0x358637bd=1e-06f
  37a0: v_rsq_f32_e32 v86, v83
  37a4: v_mul_legacy_f32_e32 v88, v76, v86
  37a8: v_mul_legacy_f32_e32 v87, v75, v86
  37ac: v_mul_legacy_f32_e32 v89, v74, v86
  37b0: v_mul_legacy_f32_e32 v75, v86, v86
  37b4: v_mul_legacy_f32_e32 v74, s77, v88
  37b8: v_mul_legacy_f32_e32 v75, v75, v85
  37bc: v_fmac_f32_e32 v74, s76, v87
  37c0: v_fma_f32 v74, s75, -v89, -v74 clamp
  37c8: v_mul_legacy_f32_e32 v83, v75, v74
  37cc: s_cbranch_vccnz 28                                   ; -> L_3840
  37d0: s_lshr_b32 s16, s44, 16
  37d4: v_sub_f32_e32 v76, 1.0, v84
  37d8: v_cvt_f32_f16_e32 v85, s16
  37dc: s_lshl_b32 s16, s81, 5
  37e0: v_mul_legacy_f32_e32 v74, s29, v93
  37e4: s_load_dwordx8 s[16:23], s[14:15], s16
  37ec: v_mul_legacy_f32_e32 v75, s83, v82
  37f0: v_rcp_f32_e64 v76, v76 div:2
  37f8: v_cvt_f32_f16_e32 v90, s44
  37fc: v_mul_legacy_f32_e32 v74, v90, v74
  3800: v_mul_legacy_f32_e32 v75, v85, v75
  3804: s_movk_i32 s24, 0x92
  3808: s_mov_b32 s25, 0xc00000
  3810: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3818: s_mov_b32 s27, 0
  381c: v_fma_f32 v74, v74, v76, 0.5
  3824: v_fma_f32 v75, -v75, v76, 0.5
  382c: s_waitcnt lgkmcnt(0)
  3830: image_sample_lz v[90:92], [v74,v75], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  383c: s_nop 0
L_3840:
  3840: v_mov_b32_e32 v97, 1.0
  3844: s_andn2_b32 vcc_lo, exec_lo, s7
  3848: v_mov_b32_e32 v96, v97
  384c: v_mov_b32_e32 v95, v97
  3850: v_mov_b32_e32 v101, v97
  3854: v_mov_b32_e32 v100, v97
  3858: v_mov_b32_e32 v99, v97
  385c: s_cbranch_vccnz 34                                   ; -> L_38e8
  3860: s_lshl_b32 s2, s80, 5
  3864: v_sub_f32_e32 v74, 1.0, v84
  3868: s_load_dwordx8 s[16:23], s[14:15], s2
  3870: v_mul_legacy_f32_e32 v76, -0.5, v84
  3874: v_add_f32_e64 v85, s29, s83
  387c: v_rcp_f32_e32 v74, v74
  3880: v_mul_legacy_f32_e32 v75, s46, v93
  3884: v_mul_legacy_f32_e64 v76, v76, v85 clamp
  388c: v_mul_legacy_f32_e32 v82, s47, v82
  3890: v_fma_f32 v84, v98, s46, s40
  3898: v_fma_f32 v85, -v94, s47, s45
  38a0: s_movk_i32 s24, 0x92
  38a4: v_mul_legacy_f32_e32 v76, s82, v76
  38a8: s_mov_b32 s25, 0xc00000
  38b0: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  38b8: v_fma_f32 v75, v75, v74, s40
  38c0: v_fma_f32 v74, -v82, v74, s45
  38c8: s_mov_b32 s27, 0
  38cc: s_waitcnt lgkmcnt(0)
  38d0: image_sample_l v[99:101], [v75,v74,v76], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  38dc: image_sample_l v[95:97], [v84,v85,v72], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_38e8:
  38e8: s_mov_b32 exec_lo, s5
  38ec: s_nop 0
L_38f0:
  38f0: v_mov_b32_e32 v74, v70
  38f4: v_mov_b32_e32 v75, v71
  38f8: v_mov_b32_e32 v76, v68
  38fc: s_nop 0
L_3900:
  3900: s_lshr_b32 s2, s41, 9
  3904: s_add_u32 s5, s69, 16
  3908: s_waitcnt vmcnt(1)
  390c: v_add_f32_e32 v85, -1.0, v99
  3910: s_buffer_load_dword s5, s[32:35], s5
  3918: s_load_dwordx4 s[16:19], s[8:9], 0x3c0
  3920: v_add_f32_e32 v93, -1.0, v100
  3924: v_add_f32_e32 v94, -1.0, v101
  3928: v_cvt_f32_ubyte0_e32 v70, s2
  392c: v_mul_legacy_f32_e32 v98, 0x3b808081, v70            ; 0x3b808081=0.003921569f
  3934: v_fma_f32 v70, v98, v94, 1.0
  393c: v_fma_f32 v71, v98, v93, 1.0
  3944: v_fma_f32 v72, v98, v85, 1.0
  394c: s_andn2_b32 vcc_lo, exec_lo, s78
  3950: s_waitcnt lgkmcnt(0)
  3954: s_and_b32 s5, 0x1ff, s5
  395c: s_lshl_b32 s5, s5, 4
  3960: s_buffer_load_dwordx4 s[16:19], s[16:19], s5
  3968: s_lshl_b32 s5, s6, 5
  396c: s_and_b32 s5, 0x7fe0, s5
  3974: v_cvt_f32_f16_e32 v103, s5
  3978: v_mov_b32_e32 v82, v103
  397c: s_waitcnt lgkmcnt(0)
  3980: v_mul_legacy_f32_e64 v102, s16, s19
  3988: v_mul_legacy_f32_e64 v104, s17, s19
  3990: v_mul_legacy_f32_e64 v105, s18, s19
  3998: v_mov_b32_e32 v84, v102
  399c: v_mov_b32_e32 v85, v104
  39a0: v_mov_b32_e32 v93, v105
  39a4: s_cbranch_vccnz 44                                   ; -> L_3a58
  39a8: s_and_b32 s4, s4, 0xffffff
  39b0: s_cmp_eq_u32 s4, 0
  39b4: s_cbranch_scc1 22                                    ; -> L_3a10
  39b8: v_cvt_f32_ubyte0_e32 v82, s4
  39bc: v_mul_legacy_f32_e32 v94, 0x3b808081, v82            ; 0x3b808081=0.003921569f
  39c4: s_waitcnt vmcnt(0)
  39c8: v_sub_f32_e32 v82, 1.0, v91
  39cc: v_cvt_f32_ubyte1_e32 v84, s4
  39d0: v_mul_legacy_f32_e32 v93, 0x3b808081, v84            ; 0x3b808081=0.003921569f
  39d8: v_add_f32_e64 v84, v94, v82 clamp
  39e0: v_cvt_f32_ubyte2_e32 v85, s4
  39e4: v_mul_legacy_f32_e32 v92, 0x3b808081, v85            ; 0x3b808081=0.003921569f
  39ec: v_add_f32_e64 v85, v93, v82 clamp
  39f4: v_add_f32_e64 v82, v92, v82 clamp
  39fc: v_mul_legacy_f32_e32 v84, v84, v90
  3a00: v_mul_legacy_f32_e32 v91, v85, v90
  3a04: v_mul_legacy_f32_e32 v92, v82, v90
  3a08: v_mov_b32_e32 v90, v84
  3a0c: s_nop 0
L_3a10:
  3a10: v_cvt_f32_f16_e32 v84, s37
  3a14: v_fma_f32 v69, v84, v69, s3 clamp
  3a1c: s_waitcnt vmcnt(0)
  3a20: v_sub_f32_e32 v82, 1.0, v90
  3a24: v_sub_f32_e32 v84, 1.0, v91
  3a28: v_sub_f32_e32 v85, 1.0, v92
  3a2c: v_fmac_f32_e32 v90, v69, v82
  3a30: v_fmac_f32_e32 v91, v69, v84
  3a34: v_fmac_f32_e32 v92, v69, v85
  3a38: v_mul_legacy_f32_e32 v82, 0x3eaaaaab, v103           ; 0x3eaaaaab=0.3333333f
  3a40: v_mul_legacy_f32_e32 v84, v102, v90
  3a44: v_add_f32_e32 v69, v90, v91
  3a48: v_mul_legacy_f32_e32 v85, v104, v91
  3a4c: v_mul_legacy_f32_e32 v93, v105, v92
  3a50: v_add_f32_e32 v69, v69, v92
  3a54: v_mul_legacy_f32_e32 v82, v82, v69
L_3a58:
  3a58: s_add_u32 s30, s69, 24
  3a5c: v_mov_b32_e32 v69, 1.0
  3a60: s_buffer_load_dword s2, s[32:35], s30
  3a68: s_waitcnt vmcnt(0)
  3a6c: v_mov_b32_e32 v90, v69
  3a70: v_mov_b32_e32 v91, v69
  3a74: s_waitcnt lgkmcnt(0)
  3a78: v_lshrrev_b32_e64 v92, 18, s2
  3a80: s_and_b32 s3, 0x40000, s2
  3a88: s_cmp_eq_u32 s3, 0
  3a8c: v_and_b32_e32 v92, 1, v92
  3a90: s_cselect_b32 vcc_lo, exec_lo, 0
  3a94: v_cmp_eq_u32_e64 s2, 1, v92
  3a9c: s_cbranch_vccnz 12                                   ; -> L_3ad0
  3aa0: v_mul_legacy_f32_e32 v69, 0xbfb8aa3b, v36            ; 0xbfb8aa3b=-1.442695f
  3aa8: v_mul_legacy_f32_e32 v90, 0xbfb8aa3b, v38            ; 0xbfb8aa3b=-1.442695f
  3ab0: v_mul_legacy_f32_e32 v91, 0xbfb8aa3b, v39            ; 0xbfb8aa3b=-1.442695f
  3ab8: v_mul_legacy_f32_e32 v69, v69, v67
  3abc: v_mul_legacy_f32_e32 v90, v90, v67
  3ac0: v_mul_legacy_f32_e32 v67, v91, v67
  3ac4: v_exp_f32_e32 v91, v69
  3ac8: v_exp_f32_e32 v90, v90
  3acc: v_exp_f32_e32 v69, v67
L_3ad0:
  3ad0: s_andn2_b32 vcc_lo, exec_lo, s2
  3ad4: s_cbranch_vccnz 8                                    ; -> L_3af8
  3ad8: v_max_f32_e64 v67, -v68, 0
  3ae0: v_mul_legacy_f32_e32 v68, v67, v67
  3ae4: v_mul_legacy_f32_e32 v67, v68, v67
  3ae8: v_mul_legacy_f32_e32 v91, v67, v91
  3aec: v_mul_legacy_f32_e32 v90, v67, v90
  3af0: v_mul_legacy_f32_e32 v69, v67, v69
  3af4: s_nop 0
L_3af8:
  3af8: v_sub_f32_e32 v68, v88, v35
  3afc: v_mul_legacy_f32_e32 v90, v90, v85
  3b00: v_sub_f32_e32 v67, v87, v37
  3b04: v_mul_legacy_f32_e32 v84, v91, v84
  3b08: v_mul_legacy_f32_e32 v91, v69, v93
  3b0c: v_mul_legacy_f32_e32 v85, v68, v68
  3b10: v_sub_f32_e32 v69, v89, v40
  3b14: v_sub_f32_e32 v92, v75, v35
  3b18: v_sub_f32_e32 v93, v76, v40
  3b1c: s_lshr_b32 s2, s6, 16
  3b20: v_fmac_f32_e32 v85, v67, v67
  3b24: v_mul_legacy_f32_e32 v100, v7, v75
  3b28: v_mul_legacy_f32_e32 v94, v92, v92
  3b2c: v_mul_legacy_f32_e64 v98, -v35, v79
  3b34: s_andn2_b32 vcc_lo, exec_lo, s7
  3b38: v_fmac_f32_e32 v85, v69, v69
  3b3c: v_fmac_f32_e32 v100, v6, v74
  3b40: v_fmac_f32_e64 v98, -v37, v78
  3b48: v_rsq_f32_e32 v85, v85
  3b4c: v_fmac_f32_e64 v100, v5, v76 clamp
  3b54: v_fmac_f32_e64 v98, -v40, v77
  3b5c: v_mul_legacy_f32_e32 v67, v85, v67
  3b60: v_mul_legacy_f32_e32 v68, v85, v68
  3b64: v_mul_legacy_f32_e32 v69, v85, v69
  3b68: v_sub_f32_e32 v85, v74, v37
  3b6c: v_fmac_f32_e32 v94, v85, v85
  3b70: v_fmac_f32_e32 v94, v93, v93
  3b74: v_rsq_f32_e32 v94, v94
  3b78: v_mul_legacy_f32_e32 v92, v94, v92
  3b7c: v_mul_legacy_f32_e32 v85, v94, v85
  3b80: v_mul_legacy_f32_e32 v93, v94, v93
  3b84: v_mul_legacy_f32_e32 v94, v7, v68
  3b88: v_mul_legacy_f32_e32 v99, v75, v92
  3b8c: v_mul_legacy_f32_e32 v92, v7, v88
  3b90: v_fmac_f32_e32 v94, v6, v67
  3b94: v_fmac_f32_e32 v99, v74, v85
  3b98: v_fmac_f32_e32 v92, v6, v87
  3b9c: v_fmac_f32_e64 v94, v5, v69 clamp
  3ba4: v_fmac_f32_e64 v99, v76, v93 clamp
  3bac: v_mul_legacy_f32_e32 v93, v88, v68
  3bb0: v_mul_legacy_f32_e32 v68, 0x3b808081, v81            ; 0x3b808081=0.003921569f
  3bb8: v_fmac_f32_e64 v92, v5, v89 clamp
  3bc0: v_fmac_f32_e32 v93, v87, v67
  3bc4: v_cvt_f32_f16_e32 v67, s2
  3bc8: s_bfe_u32 s2, s39, 0x80010
  3bd0: v_fmac_f32_e64 v93, v89, v69 clamp
  3bd8: v_mul_legacy_f32_e32 v86, v67, v86
  3bdc: v_cvt_f32_ubyte0_e32 v67, s2
  3be0: v_mul_legacy_f32_e32 v87, v67, v68
  3be4: v_mul_legacy_f32_e32 v67, s19, v73
  3be8: v_mul_legacy_f32_e32 v79, v67, v82
  3bec: s_cbranch_vccnz 8                                    ; -> L_3c10
  3bf0: v_mul_legacy_f32_e32 v89, v84, v72
  3bf4: v_mul_legacy_f32_e32 v88, v90, v71
  3bf8: v_mul_legacy_f32_e32 v81, v91, v70
  3bfc: v_mul_legacy_f32_e32 v84, v84, v95
  3c00: v_mul_legacy_f32_e32 v90, v90, v96
  3c04: v_mul_legacy_f32_e32 v91, v91, v97
  3c08: s_branch 5                                           ; -> L_3c20
  3c0c: s_nop 0
L_3c10:
  3c10: v_mov_b32_e32 v81, v91
  3c14: v_mov_b32_e32 v88, v90
  3c18: v_mov_b32_e32 v89, v84
  3c1c: s_nop 0
L_3c20:
  3c20: v_mul_legacy_f32_e32 v67, 0x3f372474, v90            ; 0x3f372474=0.7154f
  3c28: v_fmac_f32_e32 v67, 0x3e59999a, v84                  ; 0x3e59999a=0.2125f
  3c30: v_fmac_f32_e32 v67, 0x3d93a92a, v91                  ; 0x3d93a92a=0.0721f
  3c38: v_sub_f32_e32 v68, v67, v84
  3c3c: v_sub_f32_e32 v69, v67, v90
  3c40: v_sub_f32_e32 v67, v67, v91
  3c44: v_fmac_f32_e32 v84, v68, v28
  3c48: v_fmac_f32_e32 v90, v69, v28
  3c4c: v_fmac_f32_e32 v91, v67, v28
L_3c50:
  3c50: s_mov_b32 exec_lo, s48
  3c54: s_mov_b32 s2, exec_lo
  3c58: v_cmpx_lt_f32_e32 0, v80
  3c5c: s_cbranch_execz 0xb8                                 ; -> L_3f40
  3c60: v_sub_f32_e32 v70, 1.0, v33
  3c64: v_sub_f32_e32 v67, 1.0, v100
  3c68: v_mul_legacy_f32_e32 v72, v99, v99
  3c6c: v_cmp_eq_f32_e32 vcc_lo, 0, v46
  3c70: s_mov_b32 s3, 0x3ea2f983                             ; 0x3ea2f983=0.3183099f
  3c78: v_mul_legacy_f32_e32 v71, v70, v70
  3c7c: v_mul_legacy_f32_e32 v68, v67, v67
  3c80: v_mul_legacy_f32_e32 v71, v71, v71
  3c84: v_mul_legacy_f32_e32 v68, v68, v68
  3c88: v_mul_legacy_f32_e32 v70, v71, v70
  3c8c: v_add_f32_e32 v71, v65, v65
  3c90: v_mul_legacy_f32_e32 v69, v68, v67
  3c94: v_fma_f32 v67, v68, v67, v70
  3c9c: v_fma_f32 v68, v72, v71, -1.0
  3ca4: v_mul_legacy_f32_e32 v74, v72, v71
  3ca8: v_mov_b32_e32 v71, 0
  3cac: v_mul_legacy_f32_e32 v68, v68, v70
  3cb0: v_fmac_f32_e32 v67, v68, v69
  3cb4: v_fma_f32 v68, v65, 0.5, -1.0
  3cbc: v_cndmask_b32_e32 v68, -0.5, v68, vcc_lo
  3cc0: v_cmp_lt_f32_e32 vcc_lo, 0, v46
  3cc4: v_fma_f32 v69, v69, v68, 1.0
  3ccc: v_fma_f32 v68, v68, v70, 1.0
  3cd4: v_mov_b32_e32 v70, v43
  3cd8: v_mul_legacy_f32_e32 v72, v69, v68
  3cdc: v_fma_f32 v68, 0xbddc2d7d, v65, s3                   ; 0xbddc2d7d=-0.1075086f
  3ce8: v_mov_b32_e32 v69, v42
  3cec: s_and_b32 s3, s0, vcc_lo
  3cf0: v_fma_f32 v67, v67, v74, v72
  3cf8: v_mul_legacy_f32_e32 v67, v68, v67
  3cfc: v_mov_b32_e32 v68, v41
  3d00: s_and_saveexec_b32 s3, s3
  3d04: s_cbranch_execz 26                                   ; -> L_3d70
  3d08: v_fma_f32 v68, v45, v45, 1.0
  3d10: v_add_f32_e32 v69, v45, v45
  3d14: v_mul_legacy_f32_e32 v70, 0x3ea2f983, v46            ; 0x3ea2f983=0.3183099f
  3d1c: v_mul_legacy_f32_e32 v67, v67, v44
  3d20: v_fmac_f32_e32 v68, v69, v98
  3d24: v_fma_f32 v69, 0xbf6ba0d0, v45, 1.0                  ; 0xbf6ba0d0=-0.9204226f
  3d30: v_log_f32_e32 v68, v68
  3d34: v_mul_legacy_f32_e32 v69, v70, v69
  3d38: v_fma_f32 v70, -v45, v45, 1.0
  3d40: v_mul_legacy_f32_e32 v71, v69, v72
  3d44: v_mul_legacy_f32_e32 v69, v44, v42
  3d48: v_mul_legacy_f32_e32 v68, 0x3fc00000, v68            ; 0x3fc00000=1.5f
  3d50: v_exp_f32_e32 v68, v68
  3d54: v_rcp_f32_e32 v68, v68
  3d58: v_fma_f32 v70, v70, v68, 2.0
  3d60: v_mul_legacy_f32_e32 v68, v44, v41
  3d64: v_mul_legacy_f32_e32 v71, v71, v70
  3d68: v_mul_legacy_f32_e32 v70, v44, v43
  3d6c: s_nop 0
L_3d70:
  3d70: s_mov_b32 exec_lo, s3
  3d74: v_mul_legacy_f32_e32 v72, v65, v65
  3d78: v_fma_f32 v74, -v65, v65, 1.0
  3d80: v_mul_legacy_f32_e32 v75, v92, v92
  3d84: s_mov_b32 s3, 0x3f3bc212                             ; 0x3f3bc212=0.73343f
  3d8c: v_mul_legacy_f32_e32 v76, v94, v65
  3d90: v_fma_f32 v77, -v94, v94, 1.0
  3d98: v_mul_legacy_f32_e32 v66, v92, v66
  3d9c: v_fma_f32 v74, v75, v74, v72
  3da4: v_fma_f32 v75, v65, s3, 0xc02784cb                   ; 0xc02784cb=-2.61748f
  3db0: s_mov_b32 s3, 0x4090924f                             ; 0x4090924f=4.51786f
  3db8: v_fmac_f32_e32 v77, v76, v76
  3dbc: v_fma_f32 v78, v92, s3, 0xc15b4140                   ; 0xc15b4140=-13.70343f
  3dc8: v_sqrt_f32_e32 v74, v74
  3dcc: v_fmaak_f32 v75, v75, v65, 0x403168f1                ; 0x403168f1=2.77203f
  3dd4: v_mul_legacy_f32_e32 v80, 0xbfbacd9f, v65            ; 0xbfbacd9f=-1.4594f
  3ddc: v_add_f32_e32 v76, 0x3a83126f, v93                   ; 0x3a83126f=0.001f
  3de4: v_fmaak_f32 v78, v78, v92, 0x417e370d                ; 0x417e370d=15.88844f
  3dec: v_rcp_f32_e32 v77, v77
  3df0: v_fmaak_f32 v75, v75, v65, 0xbe4fa051                ; 0xbe4fa051=-0.20276f
  3df8: v_sub_f32_e32 v82, 1.0, v93
  3dfc: v_mul_legacy_f32_e32 v72, v76, v72
  3e00: v_mul_legacy_f32_e32 v76, 0x3e800000, v86            ; 0x3e800000=0.25f
  3e08: v_fmac_f32_e32 v66, v74, v33
  3e0c: v_mul_legacy_f32_e32 v74, v80, v75
  3e10: v_fmaak_f32 v75, v78, v92, 0xc111d1a2                ; 0xc111d1a2=-9.11368f
  3e18: v_fmac_f32_e32 v86, 0x40400000, v65                  ; 0x40400000=3f
  3e20: v_sub_f32_e32 v78, v34, v23
  3e24: v_mul_legacy_f32_e32 v65, v65, v77
  3e28: v_mul_legacy_f32_e32 v74, v74, v92
  3e2c: v_fmaak_f32 v75, v75, v92, 0x404615a0                ; 0x404615a0=3.09507f
  3e34: v_rcp_f32_e64 v66, v66 div:2
  3e3c: v_mul_legacy_f32_e32 v77, v82, v82
  3e40: v_fma_f32 v76, v76, v86, v72
  3e48: v_mul_legacy_f32_e32 v65, v65, v65
  3e4c: v_fma_f32 v74, v74, v75, 1.0
  3e54: v_sub_f32_e32 v80, v34, v22
  3e58: v_mul_legacy_f32_e32 v75, v77, v77
  3e5c: v_rcp_f32_e32 v76, v76
  3e60: v_sub_f32_e32 v77, v34, v24
  3e64: v_mul_f32_e32 v65, 0x3ea2f983, v65                   ; 0x3ea2f983=0.3183099f
  3e6c: v_mul_legacy_f32_e32 v66, v66, v92
  3e70: v_mul_legacy_f32_e32 v75, v75, v82
  3e74: v_rcp_f32_e32 v74, v74
  3e78: v_mul_legacy_f32_e32 v71, v71, v87
  3e7c: v_mul_legacy_f32_e32 v65, v66, v65
  3e80: v_fma_f32 v77, v75, v77, v24
  3e88: v_mul_legacy_f32_e32 v72, v72, v76
  3e8c: v_sub_f32_e32 v76, 1.0, v77
  3e90: v_add_f32_e32 v66, -1.0, v74
  3e94: v_fma_f32 v74, v75, v80, v22
  3e9c: v_fma_f32 v75, v75, v78, v23
  3ea4: v_mul_legacy_f32_e32 v65, v65, v72
  3ea8: v_mul_f32_e32 v80, v76, v67
  3eac: v_mul_f32_e32 v68, v76, v68
  3eb0: v_sub_f32_e32 v78, 1.0, v74
  3eb4: v_sub_f32_e32 v82, 1.0, v75
  3eb8: v_mul_legacy_f32_e32 v74, v74, v83
  3ebc: v_mul_legacy_f32_e32 v76, v77, v83
  3ec0: v_mul_legacy_f32_e32 v75, v75, v83
  3ec4: v_mul_f32_e32 v86, v78, v67
  3ec8: v_mul_f32_e32 v67, v82, v67
  3ecc: v_fma_f32 v80, v80, v73, v71
  3ed4: v_mul_legacy_f32_e32 v74, v74, v91
  3ed8: v_mul_f32_e32 v70, v78, v70
  3edc: v_mul_f32_e32 v69, v82, v69
  3ee0: v_fma_f32 v67, v67, v73, v71
  3ee8: v_fmac_f32_e32 v71, v86, v73
  3eec: v_mul_legacy_f32_e32 v73, v75, v90
  3ef0: v_fmac_f32_e32 v55, v68, v79
  3ef4: v_fma_f32 v72, v66, v24, 1.0
  3efc: v_fmac_f32_e32 v57, v67, v88
  3f00: v_mul_legacy_f32_e32 v67, v76, v84
  3f04: v_fma_f32 v85, v66, v23, 1.0
  3f0c: v_mul_legacy_f32_e32 v68, v73, v65
  3f10: v_fma_f32 v66, v66, v22, 1.0
  3f18: v_fmac_f32_e32 v58, v80, v89
  3f1c: v_mul_legacy_f32_e32 v67, v67, v65
  3f20: v_mul_legacy_f32_e32 v65, v74, v65
  3f24: v_fmac_f32_e32 v56, v71, v81
  3f28: v_fmac_f32_e32 v54, v69, v79
  3f2c: v_fmac_f32_e32 v53, v70, v79
  3f30: v_fmac_f32_e32 v61, v67, v72
  3f34: v_fmac_f32_e32 v60, v68, v85
  3f38: v_fmac_f32_e32 v59, v65, v66
  3f3c: s_nop 0
L_3f40:
  3f40: s_mov_b32 exec_lo, s68
  3f44: s_xor_b32 s2, s63, s62
  3f48: s_cmp_eq_u32 s62, s63
  3f4c: s_cbranch_scc0 -2530                                 ; -> L_17c8
L_3f50:
  3f50: s_cmp_gt_u32 s60, s94
  3f54: s_cbranch_scc0 -2566                                 ; -> L_1740
  3f58: s_branch 5                                           ; -> L_3f70
L_3f5c:
  3f5c: v_mov_b32_e32 v54, v53
  3f60: v_mov_b32_e32 v55, v53
  3f64: v_mov_b32_e32 v59, v53
  3f68: v_mov_b32_e32 v60, v53
  3f6c: v_mov_b32_e32 v61, v53
L_3f70:
  3f70: s_mov_b32 exec_lo, s12
  3f74: s_load_dwordx4 s[4:7], s[8:9], 0x2a0
  3f7c: s_load_dwordx8 s[20:27], s[8:9], 0x720
  3f84: s_load_dwordx8 s[12:19], s[8:9], 0x1080
  3f8c: s_mov_b32 s31, 0
  3f90: s_brev_b32 s30, 40
  3f94: s_mov_b32 s29, 0xc00000
  3f9c: s_movk_i32 s28, 0x92
  3fa0: v_sub_f32_e32 v48, v34, v22
  3fa4: v_sub_f32_e32 v49, v34, v23
  3fa8: v_sub_f32_e32 v50, v34, v24
  3fac: s_waitcnt lgkmcnt(0)
  3fb0: image_sample_lz v[35:37], [v16,v15], s[20:27], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3fbc: v_nop
  3fc0: s_mov_b32 s31, 0
  3fc4: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3fcc: s_mov_b32 s29, 0xc00000
  3fd4: s_movk_i32 s28, 0x92
  3fd8: s_load_dwordx8 s[20:27], s[8:9], 0xfc0
  3fe0: image_sample_lz v[38:40], [v33,v32], s[12:19], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3fec: v_nop
  3ff0: s_mov_b32 s15, 0
  3ff4: s_mov_b32 s14, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3ffc: s_mov_b32 s13, 0xc00000
  4004: s_movk_i32 s12, 0x92
  4008: s_xor_b32 s16, s1, -1
  400c: s_waitcnt lgkmcnt(0)
  4010: image_sample_lz v[41:43], [v16,v15], s[20:27], s[12:15] dmask:0x7 dim:SQ_RSRC_IMG_2D
  401c: v_nop
  4020: s_buffer_load_dwordx2 s[20:21], s[4:7], null
  4028: s_waitcnt vmcnt(2), lgkmcnt(0)
  402c: v_mul_legacy_f32_e32 v44, s20, v36
  4030: v_mul_legacy_f32_e32 v46, s20, v35
  4034: v_mul_legacy_f32_e32 v51, s20, v37
  4038: v_mul_legacy_f32_e32 v47, 0x3f372474, v44            ; 0x3f372474=0.7154f
  4040: s_waitcnt vmcnt(1)
  4044: v_rcp_f32_e32 v45, v39
  4048: v_fma_f32 v34, -v39, v22, 1.0
  4050: v_fma_f32 v62, -v39, v23, 1.0
  4058: v_fma_f32 v63, -v39, v24, 1.0
  4060: v_fmac_f32_e32 v47, 0x3e59999a, v46                  ; 0x3e59999a=0.2125f
  4068: v_mul_legacy_f32_e32 v25, v39, v24
  406c: v_fmac_f32_e64 v34, -v38, v48
  4074: v_fmac_f32_e64 v62, -v38, v49
  407c: v_mul_legacy_f32_e32 v26, v39, v23
  4080: v_fmac_f32_e32 v47, 0x3d93a92a, v51                  ; 0x3d93a92a=0.0721f
  4088: v_mul_legacy_f32_e32 v27, v39, v22
  408c: v_add_f32_e32 v39, -1.0, v45
  4090: v_fmac_f32_e64 v63, -v38, v50
  4098: v_fma_f32 v64, v38, v49, v26
  40a0: v_fma_f32 v36, v36, -s20, v47
  40a8: v_fma_f32 v35, v35, -s20, v47
  40b0: v_fmac_f32_e64 v47, -s20, v37
  40b8: v_and_b32_e32 v37, 3, v20
  40bc: v_fma_f32 v45, v38, v48, v27
  40c4: v_fma_f32 v22, v39, v22, 1.0
  40cc: v_fma_f32 v65, v38, v50, v25
  40d4: v_mul_legacy_f32_e32 v34, v34, v40
  40d8: v_mul_legacy_f32_e32 v62, v62, v40
  40dc: v_mul_legacy_f32_e32 v40, v63, v40
  40e0: v_fma_f32 v23, v39, v23, 1.0
  40e8: v_fma_f32 v24, v39, v24, 1.0
  40f0: v_mul_legacy_f32_e32 v45, v22, v45
  40f4: v_fmac_f32_e32 v46, v35, v28
  40f8: s_waitcnt vmcnt(0)
  40fc: v_mul_legacy_f32_e32 v39, v40, v41
  4100: v_mul_legacy_f32_e32 v41, v34, v43
  4104: v_mul_legacy_f32_e32 v40, v62, v42
  4108: v_cmp_eq_u32_e32 vcc_lo, 1, v37
  410c: v_mul_legacy_f32_e32 v42, v24, v65
  4110: v_mul_legacy_f32_e32 v43, v23, v64
  4114: v_fmac_f32_e32 v51, v47, v28
  4118: v_fmac_f32_e32 v44, v36, v28
  411c: v_mul_legacy_f32_e32 v47, s20, v39
  4120: v_cndmask_b32_e64 v34, 0, 1, vcc_lo
  4128: v_mul_legacy_f32_e32 v22, v38, v48
  412c: v_mul_legacy_f32_e32 v23, v38, v49
  4130: v_mul_legacy_f32_e32 v24, v38, v50
  4134: v_mul_legacy_f32_e32 v38, v45, v51
  4138: v_mul_legacy_f32_e32 v35, s20, v41
  413c: v_mul_legacy_f32_e32 v37, s20, v40
  4140: v_mul_legacy_f32_e32 v45, v43, v44
  4144: v_mul_legacy_f32_e32 v39, v42, v46
  4148: s_and_saveexec_b32 s4, s16
  414c: s_cbranch_execz 17                                   ; -> L_4194
  4150: s_load_dwordx4 s[0:3], s[8:9], 0x540
  4158: s_waitcnt lgkmcnt(0)
  415c: buffer_load_dword v41, v19, s[0:3], 0 idxen offset:12
  4164: v_nop
  4168: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  4170: s_waitcnt vmcnt(0)
  4174: v_lshrrev_b32_e32 v41, 16, v41
  4178: s_waitcnt lgkmcnt(0)
  417c: buffer_load_dword v41, v41, s[0:3], 0 idxen offset:4
  4184: s_waitcnt vmcnt(0)
  4188: v_lshrrev_b32_e32 v41, 1, v41
  418c: v_and_or_b32 v34, v41, 1, v34
L_4194:
  4194: s_mov_b32 exec_lo, s4
  4198: s_mov_b32 s17, exec_lo
  419c: v_cmpx_ne_u32_e32 0, v34
  41a0: s_cbranch_execz 43                                   ; -> L_4250
  41a4: s_load_dwordx4 s[12:15], s[8:9], 0x580
  41ac: v_sub_f32_e64 v33, 1.0, v33 clamp
  41b4: v_log_f32_e32 v33, v33
  41b8: s_waitcnt lgkmcnt(0)
  41bc: s_buffer_load_dwordx4 s[0:3], s[12:15], 0x90
  41c4: s_buffer_load_dwordx4 s[4:7], s[12:15], 0xa4
  41cc: s_waitcnt lgkmcnt(0)
  41d0: v_rcp_f32_e32 v34, s0
  41d4: v_mul_legacy_f32_e32 v33, s3, v33
  41d8: s_buffer_load_dword s0, s[12:15], 24
  41e0: v_sub_f32_e64 v41, s2, s1
  41e8: v_sub_f32_e64 v42, s5, s4
  41f0: s_buffer_load_dwordx4 s[12:15], s[12:15], null
  41f8: v_exp_f32_e32 v33, v33
  41fc: v_add_f32_e64 v43, s6, v5 clamp
  4204: v_mul_legacy_f32_e64 v34, v8, v34 clamp
  420c: v_fma_f32 v34, v41, v34, s1
  4214: v_fma_f32 v33, v42, v33, s4
  421c: v_mul_legacy_f32_e32 v34, v43, v34
  4220: v_mul_legacy_f32_e32 v33, v34, v33
  4224: s_waitcnt lgkmcnt(0)
  4228: v_mul_legacy_f32_e32 v33, s0, v33
  422c: v_mul_legacy_f32_e32 v34, s12, v33
  4230: v_mul_legacy_f32_e32 v43, s13, v33
  4234: v_mul_legacy_f32_e32 v33, s14, v33
  4238: v_fmac_f32_e32 v47, v34, v47
  423c: v_fmac_f32_e32 v37, v43, v37
  4240: v_fmac_f32_e32 v35, v33, v35
  4244: v_fmac_f32_e32 v39, v34, v39
  4248: v_fmac_f32_e32 v45, v43, v45
  424c: v_fmac_f32_e32 v38, v33, v38
L_4250:
  4250: s_mov_b32 exec_lo, s17
  4254: s_load_dwordx4 s[0:3], s[8:9], 0x2c0
  425c: v_and_b32_e32 v41, 7, v20
  4260: v_add_f32_e32 v46, v47, v58
  4264: v_add_f32_e32 v34, v37, v57
  4268: v_add_f32_e32 v20, v35, v56
  426c: v_add_f32_e32 v36, v45, v60
  4270: v_cmp_eq_u32_e32 vcc_lo, 6, v41
  4274: v_fmac_f32_e32 v46, v47, v52
  4278: v_fmac_f32_e32 v34, v37, v52
  427c: v_fmac_f32_e32 v20, v35, v52
  4280: v_add_f32_e32 v37, v39, v61
  4284: v_add_f32_e32 v35, v38, v59
  4288: s_waitcnt lgkmcnt(0)
  428c: s_buffer_load_dword s14, s[0:3], 0x228
  4294: s_waitcnt lgkmcnt(0)
  4298: s_mov_b32 null, 0
  429c: v_cmp_le_f32_e64 s0, s14, 0
  42a4: s_or_b32 s0, vcc_lo, s0
  42a8: s_xor_b32 s0, s0, -1
  42ac: s_and_saveexec_b32 s15, s0
  42b0: s_cbranch_execz 0x71                                 ; -> L_4478
  42b4: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  42bc: s_waitcnt lgkmcnt(0)
  42c0: s_buffer_load_dwordx2 s[12:13], s[0:3], 0x210
  42c8: s_load_dwordx8 s[0:7], s[8:9], 0x10c0
  42d0: s_waitcnt lgkmcnt(0)
  42d4: v_cvt_f32_u32_e32 v38, s12
  42d8: v_cvt_f32_u32_e32 v42, s13
  42dc: v_mul_legacy_f32_e32 v38, v38, v16
  42e0: v_mul_legacy_f32_e32 v39, v42, v15
  42e4: v_cvt_u32_f32_e32 v38, v38
  42e8: v_cvt_u32_f32_e32 v39, v39
  42ec: image_load v[42:44], v[38:39], s[0:7] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  42f4: v_nop
  42f8: s_mov_b32 s4, exec_lo
  42fc: s_waitcnt vmcnt(0)
  4300: v_fma_f32 v41, v43, 2.0, -1.0
  4308: v_fma_f32 v40, v42, 2.0, -1.0
  4310: v_fma_f32 v39, v44, 2.0, -1.0
  4318: v_mul_legacy_f32_e32 v42, v41, v41
  431c: v_fmac_f32_e32 v42, v40, v40
  4320: v_fmac_f32_e32 v42, v39, v39
  4324: v_sqrt_f32_e64 v38, v42 clamp
  432c: v_cmpx_gt_f32_e32 1.0, v38
  4330: s_cbranch_execz 81                                   ; -> L_4478
  4334: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  433c: s_mov_b32 s5, 0xc0490fdb                             ; 0xc0490fdb=-3.141593f
  4344: v_rsq_f32_e32 v42, v42
  4348: v_mul_legacy_f32_e32 v43, v42, v41
  434c: v_fma_f32 v41, v41, -v42, v7
  4354: v_mul_legacy_f32_e32 v33, v42, v40
  4358: v_fma_f32 v47, v40, -v42, v6
  4360: v_fmac_f32_e32 v43, v41, v38
  4364: v_mul_legacy_f32_e32 v41, v42, v39
  4368: v_fma_f32 v39, v39, -v42, v5
  4370: v_fmac_f32_e32 v33, v47, v38
  4374: s_waitcnt lgkmcnt(0)
  4378: s_buffer_load_dwordx4 s[0:3], s[0:3], 68
  4380: v_mul_legacy_f32_e32 v40, v43, v43
  4384: v_max_f32_e32 v42, 0x38d1b717, v38                   ; 0x38d1b717=0.0001f
  438c: v_fmac_f32_e32 v41, v39, v38
  4390: s_waitcnt lgkmcnt(0)
  4394: s_mov_b32 s3, 0xbf32b8b7                             ; 0xbf32b8b7=-0.698131f
  439c: v_fmac_f32_e32 v40, v33, v33
  43a0: v_rcp_f32_e32 v42, v42
  43a4: v_fmac_f32_e32 v40, v41, v41
  43a8: v_rsq_f32_e32 v39, v40
  43ac: v_sub_f32_e64 v44, s2, s1
  43b4: v_mul_legacy_f32_e32 v40, v43, v39
  43b8: v_mul_legacy_f32_e32 v43, v33, v39
  43bc: v_mul_legacy_f32_e32 v33, v41, v39
  43c0: v_mul_legacy_f32_e32 v31, v40, v31
  43c4: v_max_f32_e32 v40, 0x3dcccccd, v32                   ; 0x3dcccccd=0.1f
  43cc: v_fmac_f32_e32 v31, v43, v29
  43d0: v_sub_f32_e32 v29, v40, v38
  43d4: v_add_f32_e32 v38, v40, v38
  43d8: v_fmac_f32_e32 v31, v33, v30
  43dc: v_mul_legacy_f32_e64 v39, 0x40490fdb, |v29|          ; 0x40490fdb=3.141593f
  43e8: v_rcp_f32_e32 v30, v44
  43ec: v_fma_f32 v29, |v29|, s5, 0x3fc90fdb                 ; 0x3fc90fdb=1.570796f
  43f8: v_mul_legacy_f32_e32 v31, v31, v42
  43fc: v_fma_f32 v38, 0x40490fdb, v38, -v39                 ; 0x40490fdb=3.141593f
  4408: v_mul_legacy_f32_e32 v39, v31, v31
  440c: v_readfirstlane_b32 s2, v30
  4410: v_rcp_f32_e32 v30, v38
  4414: v_fma_f32 v38, v39, s3, 0xbf5f66e8                   ; 0xbf5f66e8=-0.872664f
  4420: s_and_b32 s3, s2, 0x7fffffff
  4428: v_cmp_class_f32_e64 vcc_lo, s2, 0x204
  4434: v_mov_b32_e32 v39, s3
  4438: v_fmac_f32_e32 v29, v38, v31
  443c: v_cndmask_b32_e32 v31, s2, v39, vcc_lo
  4440: v_mad_legacy_f32 v29, -v29, v30, 1.0 clamp
  4448: v_fma_f32 v30, -s0, v32, s14
  4450: v_subrev_f32_e32 v29, s1, v29
  4454: v_max_f32_e32 v30, 0, v30
  4458: v_mul_legacy_f32_e64 v29, v31, v29 clamp
  4460: v_add_f32_e32 v29, -1.0, v29
  4464: v_fma_f32 v30, v30, v29, 1.0
  446c: v_mul_legacy_f32_e32 v37, v30, v37
  4470: v_mul_legacy_f32_e32 v36, v30, v36
  4474: v_mul_legacy_f32_e32 v35, v30, v35
L_4478:
  4478: s_mov_b32 exec_lo, s15
  447c: v_add_f32_e32 v38, v37, v55
  4480: v_add_f32_e32 v30, v36, v54
  4484: v_add_f32_e32 v37, v35, v53
  4488: s_and_saveexec_b32 s16, s16
  448c: s_cbranch_execz 0x64                                 ; -> L_4620
  4490: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  4498: s_load_dwordx4 s[4:7], s[8:9], 0x540
  44a0: s_load_dwordx4 s[12:15], s[8:9], 0x1640
  44a8: s_waitcnt lgkmcnt(0)
  44ac: buffer_load_dword v19, v19, s[4:7], 0 idxen offset:12
  44b4: v_nop
  44b8: s_buffer_load_dword s4, s[12:15], 0x1ec
  44c0: s_mov_b32 s12, exec_lo
  44c4: s_waitcnt lgkmcnt(0)
  44c8: v_sub_f32_e64 v32, 1.0, s4
  44d0: s_waitcnt vmcnt(0)
  44d4: v_lshrrev_b32_e32 v29, 16, v19
  44d8: buffer_load_dword v31, v29, s[0:3], 0 idxen offset:4
  44e0: s_waitcnt vmcnt(0)
  44e4: v_cvt_f32_ubyte3_e32 v19, v31
  44e8: v_mul_legacy_f32_e32 v19, 0x3b808081, v19            ; 0x3b808081=0.003921569f
  44f0: v_mul_legacy_f32_e32 v19, v32, v19
  44f4: v_cmpx_ne_u32_e32 0, v19
  44f8: s_cbranch_execz 73                                   ; -> L_4620
  44fc: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  4504: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  450c: v_lshrrev_b32_e32 v31, 2, v31
  4510: v_and_b32_e32 v31, 14, v31
  4514: v_add_nc_u32_e32 v31, 14, v31
  4518: s_waitcnt lgkmcnt(0)
  451c: buffer_load_dword v35, v29, s[0:3], 0 idxen offset:20
  4524: buffer_load_dwordx3 v[40:42], v31, s[4:7], 0 idxen
  452c: v_nop
  4530: s_load_dwordx4 s[0:3], s[8:9], 0x300
  4538: s_waitcnt lgkmcnt(0)
  453c: s_buffer_load_dword s13, s[0:3], 0x608
  4544: s_buffer_load_dwordx4 s[0:3], s[4:7], 0xb0
  454c: s_buffer_load_dwordx4 s[4:7], s[4:7], 0xd0
  4554: s_waitcnt lgkmcnt(0)
  4558: v_mul_legacy_f32_e64 v29, s0, s13
  4560: s_waitcnt vmcnt(1)
  4564: v_add_f32_e32 v31, v35, v21
  4568: s_waitcnt vmcnt(0)
  456c: v_mul_legacy_f32_e32 v32, v40, v19
  4570: v_mul_legacy_f32_e32 v35, v41, v19
  4574: v_mul_legacy_f32_e32 v19, v42, v19
  4578: v_add_f32_e32 v21, v29, v31
  457c: v_mul_legacy_f32_e32 v29, 0.15915494, v21
  4580: v_trunc_f32_e32 v31, v29
  4584: v_sub_f32_e64 v29, 1.0, s6
  458c: v_fma_f32 v21, v21, 0.15915494, -v31
  4594: v_sin_f32_e32 v31, v21
  4598: v_fma_f32 v29, |v31|, v29, s6
  45a0: v_max_f32_e32 v29, 0x3c23d70a, v29                   ; 0x3c23d70a=0.01f
  45a8: v_rcp_f32_e32 v29, v29
  45ac: v_mul_legacy_f32_e64 v21, |v31|, v29
  45b4: v_fma_f32 v29, s4, v8, s5
  45bc: v_mul_legacy_f32_e32 v32, v32, v21
  45c0: v_mul_legacy_f32_e32 v31, v29, v29
  45c4: v_madak_f32 v29, -2.0, v29, 0x40400000               ; 0x40400000=3f
  45cc: v_mul_legacy_f32_e32 v35, v35, v21
  45d0: v_mul_legacy_f32_e32 v19, v19, v21
  45d4: v_mul_legacy_f32_e64 v29, v31, v29 clamp
  45dc: v_mul_legacy_f32_e32 v31, 0x3f372474, v34            ; 0x3f372474=0.7154f
  45e4: v_mul_legacy_f32_e32 v32, v32, v29
  45e8: v_fmac_f32_e32 v31, 0x3e59999a, v46                  ; 0x3e59999a=0.2125f
  45f0: v_mul_legacy_f32_e32 v35, v35, v29
  45f4: v_mul_legacy_f32_e32 v19, v19, v29
  45f8: v_mul_legacy_f32_e32 v32, s3, v32
  45fc: v_fmac_f32_e32 v31, 0x3d93a92a, v20                  ; 0x3d93a92a=0.0721f
  4604: v_mul_legacy_f32_e32 v33, s3, v35
  4608: v_mul_legacy_f32_e32 v42, s3, v19
  460c: v_max_f32_e32 v31, 0x3e4ccccd, v31                   ; 0x3e4ccccd=0.2f
  4614: v_fmac_f32_e32 v38, v32, v31
  4618: v_fmac_f32_e32 v30, v33, v31
  461c: v_fmac_f32_e32 v37, v42, v31
L_4620:
  4620: s_mov_b32 exec_lo, s16
  4624: s_load_dwordx4 s[4:7], s[8:9], 0x2c0
  462c: s_load_dwordx4 s[0:3], s[8:9], 0x300
  4634: v_lshlrev_b32_e32 v14, 7, v14
  4638: v_and_b32_e32 v13, 0x7f, v13
  4640: v_mul_legacy_f32_e32 v35, s65, v15
  4644: v_mul_legacy_f32_e32 v43, s64, v16
  4648: v_mov_b32_e32 v41, 0
  464c: v_and_b32_e32 v14, 0x3f80, v14
  4654: v_mul_legacy_f32_e32 v15, s21, v30
  4658: v_mov_b32_e32 v16, -1
  465c: s_mov_b32 s20, 0
  4660: v_mov_b32_e32 v44, v41
  4664: v_mov_b32_e32 v45, v41
  4668: v_mov_b32_e32 v47, v41
  466c: s_waitcnt lgkmcnt(0)
  4670: s_buffer_load_dword s12, s[0:3], 0x5f0
  4678: s_load_dwordx4 s[0:3], s[8:9], 0x520
  4680: s_buffer_load_dwordx4 s[4:7], s[4:7], 0x704
  4688: s_waitcnt lgkmcnt(0)
  468c: s_lshl_b32 s7, s12, 14
  4690: s_and_b32 s7, s7, 0x1c000
  4698: v_or3_b32 v13, v14, v13, s7
  46a0: buffer_load_format_x v29, v13, s[0:3], 0 idxen
  46a8: v_mul_legacy_f32_e32 v13, 0x3f372474, v34            ; 0x3f372474=0.7154f
  46b0: s_movk_i32 s0, 0xffc
  46b4: v_fmac_f32_e32 v13, 0x3e59999a, v46                  ; 0x3e59999a=0.2125f
  46bc: v_fmac_f32_e32 v13, 0x3d93a92a, v20                  ; 0x3d93a92a=0.0721f
  46c4: v_sub_f32_e32 v14, v13, v20
  46c8: v_sub_f32_e32 v19, v13, v34
  46cc: v_sub_f32_e32 v13, v13, v46
  46d0: v_fmac_f32_e32 v20, v14, v28
  46d4: v_fmac_f32_e32 v34, v19, v28
  46d8: v_fmac_f32_e32 v46, v13, v28
  46dc: v_mul_legacy_f32_e32 v13, s21, v20
  46e0: v_mul_legacy_f32_e32 v19, s21, v34
  46e4: v_mul_legacy_f32_e32 v14, s21, v46
  46e8: v_cvt_f32_u32_e32 v20, s6
  46ec: v_mov_b32_e32 v46, v41
  46f0: v_min_f32_e32 v31, 0x477fe000, v13                   ; 0x477fe000=65504f
  46f8: v_min_f32_e32 v28, 0x477fe000, v19                   ; 0x477fe000=65504f
  4700: v_min_f32_e32 v21, 0x477fe000, v14                   ; 0x477fe000=65504f
  4708: v_rcp_f32_e32 v42, v20
  470c: v_mov_b32_e32 v20, v41
  4710: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  4718: v_cvt_f16_f32_e32 v31, v31
  471c: v_cvt_f16_f32_e32 v28, v28
  4720: v_cvt_f16_f32_e32 v34, v21
  4724: v_mul_legacy_f32_e32 v21, v18, v7
  4728: v_fma_f32 v10, v19, v10, v15
  4730: v_lshrrev_b16 v31, 3, v31
  4738: v_mul_legacy_f32_e32 v11, v13, v11
  473c: v_lshlrev_b32_e32 v18, 17, v34
  4740: v_lshlrev_b32_e32 v34, 7, v28
  4744: v_fmac_f32_e32 v21, v17, v6
  4748: v_and_b32_sdwa v30, s0, v31 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  4750: v_mov_b32_e32 v17, v16
  4754: v_and_b32_e32 v31, 0x3ff000, v34
  475c: v_fmac_f32_e32 v21, v12, v5
  4760: s_waitcnt vmcnt(0)
  4764: v_cvt_f32_ubyte1_e32 v32, v29
  4768: v_cvt_f32_ubyte0_e32 v33, v29
  476c: v_cvt_f32_ubyte2_e32 v39, v29
  4770: v_add_f32_e32 v32, 0.5, v32
  4774: v_add_f32_e32 v33, 0.5, v33
  4778: v_fma_f32 v29, 0x3c000000, v32, -1.0                 ; 0x3c000000=0.0078125f
  4784: v_fma_f32 v28, 0x3c000000, v33, -1.0                 ; 0x3c000000=0.0078125f
  4790: v_and_b32_e32 v33, 0xffc00000, v18
  4798: v_add_f32_e32 v32, 0.5, v39
  479c: v_fmac_f32_e32 v29, v35, v42
  47a0: v_fmac_f32_e32 v28, v43, v42
  47a4: v_or3_b32 v12, v31, v33, v30
  47ac: v_mul_legacy_f32_e32 v18, 0x3b800000, v32            ; 0x3b800000=0.00390625f
  47b4: v_add_f32_e32 v48, -0.5, v29
  47b8: v_add_f32_e32 v49, -0.5, v28
  47bc: s_nop 0
L_47c0:
  47c0: s_mov_b32 s22, 0
  47c4: s_nop 0
L_47c8:
  47c8: v_cvt_i32_f32_e32 v30, v48
  47cc: v_cvt_i32_f32_e32 v31, v49
  47d0: s_add_i32 s6, s5, -1
  47d4: s_load_dwordx4 s[0:3], s[8:9], 0x380
  47dc: s_add_i32 s7, s4, -1
  47e0: v_add_nc_u32_e32 v30, s22, v30
  47e4: v_add_nc_u32_e32 v31, s20, v31
  47e8: s_load_dwordx4 s[16:19], s[10:11], 0x80
  47f0: v_mov_b32_e32 v43, s6
  47f4: v_mov_b32_e32 v42, s7
  47f8: v_med3_i32 v30, v30, 0, s6
  4800: v_med3_i32 v31, v31, 0, s7
  4808: v_mov_b32_e32 v36, s57
  480c: v_mov_b32_e32 v34, s56
  4810: v_mul_lo_u32 v30, s4, v30
  4818: v_add_nc_u32_e32 v50, v30, v31
  481c: v_mov_b32_e32 v31, s58
  4820: s_waitcnt lgkmcnt(0)
  4824: buffer_load_dwordx3 v[51:53], v50, s[0:3], 0 idxen
  482c: s_buffer_load_dwordx4 s[12:15], s[16:19], 28
  4834: v_nop
  4838: s_buffer_load_dwordx4 s[0:3], s[16:19], 40
  4840: s_waitcnt lgkmcnt(0)
  4844: s_mov_b32 s3, exec_lo
  4848: v_mov_b32_e32 v33, s14
  484c: v_mov_b32_e32 v40, s13
  4850: v_mov_b32_e32 v39, s12
  4854: v_mov_b32_e32 v30, s2
  4858: v_mov_b32_e32 v35, s1
  485c: v_mov_b32_e32 v32, s0
  4860: s_waitcnt vmcnt(0)
  4864: v_cmpx_le_f32_e32 0, v52
  4868: s_cbranch_execz 0xa9                                 ; -> L_4b10
  486c: s_nop 0
  4870: v_bfe_u32 v54, v51, 13, 13
  4878: v_and_b32_e32 v51, 0x1fff, v51
  4880: v_cvt_f32_ubyte1_e32 v55, v53
  4884: v_cvt_f32_ubyte0_e32 v56, v53
  4888: v_cvt_f32_ubyte2_e32 v53, v53
  488c: v_cvt_f32_u32_e32 v54, v54
  4890: v_cvt_f32_u32_e32 v51, v51
  4894: v_fma_f32 v55, 0x3c008081, v55, -1.0                 ; 0x3c008081=0.007843138f
  48a0: v_fma_f32 v56, 0x3c008081, v56, -1.0                 ; 0x3c008081=0.007843138f
  48ac: v_fma_f32 v53, 0x3c008081, v53, -1.0                 ; 0x3c008081=0.007843138f
  48b8: v_add_f32_e32 v54, 0.5, v54
  48bc: v_add_f32_e32 v51, 0.5, v51
  48c0: v_mul_legacy_f32_e32 v58, v55, v55
  48c4: v_cvt_f32_u32_e32 v62, s5
  48c8: v_cvt_f32_u32_e32 v63, s4
  48cc: v_mul_legacy_f32_e32 v54, s67, v54
  48d0: v_mul_legacy_f32_e32 v51, s66, v51
  48d4: v_fmac_f32_e32 v58, v56, v56
  48d8: v_rcp_f32_e32 v64, v8
  48dc: s_mov_b32 s6, exec_lo
  48e0: v_fma_f32 v57, v54, -2.0, 1.0
  48e8: v_fma_f32 v59, v51, 2.0, -1.0
  48f0: v_fmac_f32_e32 v58, v53, v53
  48f4: v_fma_f32 v54, v62, v54, -v29
  48fc: v_fma_f32 v51, v63, v51, -v28
  4904: v_fma_f32 v60, v57, s13, s14
  490c: v_fma_f32 v61, v57, s57, s58
  4914: v_rsq_f32_e32 v58, v58
  4918: v_fma_f32 v57, v57, s1, s2
  4920: v_mul_legacy_f32_e64 v54, |v54|, |v54|
  4928: v_fmac_f32_e32 v60, s12, v59
  492c: v_fmac_f32_e32 v61, s56, v59
  4930: v_fmac_f32_e32 v57, s0, v59
  4934: v_fmac_f32_e64 v54, |v51|, |v51|
  493c: v_mul_legacy_f32_e32 v60, v60, v52
  4940: v_mul_legacy_f32_e32 v61, v61, v52
  4944: v_mul_legacy_f32_e32 v55, v58, v55
  4948: v_mul_legacy_f32_e32 v57, v57, v52
  494c: v_mul_legacy_f32_e32 v56, v58, v56
  4950: v_mul_legacy_f32_e32 v60, v60, v7
  4954: v_mul_legacy_f32_e32 v51, v53, v58
  4958: v_mul_legacy_f32_e32 v55, v55, v7
  495c: v_mul_legacy_f32_e32 v54, 0xc038aa3b, v54            ; 0xc038aa3b=-2.88539f
  4964: v_sub_f32_e32 v52, v52, v8
  4968: v_fmac_f32_e32 v60, v61, v6
  496c: v_fmac_f32_e32 v55, v56, v6
  4970: v_max_f32_e32 v56, 0x3727c5ac, v8                    ; 0x3727c5ac=1e-05f
  4978: v_exp_f32_e32 v54, v54
  497c: v_sub_f32_e32 v59, v60, v21
  4980: v_fmac_f32_e32 v55, v51, v5
  4984: v_fmac_f32_e32 v59, v57, v5
  4988: v_max_f32_e32 v55, 0, v55
  498c: v_mul_legacy_f32_e64 v53, |v59|, v64
  4994: v_mul_legacy_f32_e32 v57, v55, v55
  4998: v_mul_legacy_f32_e32 v51, v53, v53
  499c: v_rcp_f32_e32 v53, v56
  49a0: v_add_f32_e64 v56, |v52|, 1.0
  49a8: v_mul_legacy_f32_e32 v51, 0xc8f42400, v51            ; 0xc8f42400=-500000f
  49b0: v_rcp_f32_e32 v56, v56
  49b4: v_mul_legacy_f32_e64 v52, |v52|, v53
  49bc: v_exp_f32_e32 v51, v51
  49c0: v_mul_legacy_f32_e32 v53, v57, v54
  49c4: v_max_f32_e32 v54, 0.5, v55
  49c8: v_mad_legacy_f32 v52, 0x3faaaaab, -v52, 1.0 clamp    ; 0x3faaaaab=1.333333f
  49d4: v_mul_legacy_f32_e32 v51, v53, v51
  49d8: v_mul_legacy_f32_e32 v53, v54, v56
  49dc: v_mul_legacy_f32_e32 v51, v51, v52
  49e0: v_cmp_gt_f32_e32 vcc_lo, v53, v20
  49e4: v_max_f32_e32 v20, v53, v20
  49e8: v_cndmask_b32_e32 v16, v16, v50, vcc_lo
  49ec: v_cmpx_lt_f32_e32 0, v51
  49f0: s_cbranch_execz 71                                   ; -> L_4b10
  49f4: s_nop 0
  49f8: v_add_nc_u32_e32 v52, v50, v18
  49fc: s_mov_b32 s0, 0xc083c5
  4a04: v_cmp_lt_f32_e32 vcc_lo, v45, v44
  4a08: v_add_f32_e32 v41, v51, v41
  4a0c: s_mov_b32 s7, exec_lo
  4a10: v_mad_u32_u24 v52, v52, s0, 0x3c6ef35f               ; 0x3c6ef35f=0.01458439f
  4a1c: v_cndmask_b32_e32 v54, v44, v45, vcc_lo
  4a20: v_rcp_f32_e32 v56, v41
  4a24: v_lshrrev_b32_e32 v53, 12, v52
  4a28: v_xor_b32_e32 v52, v53, v52
  4a2c: v_mad_u32_u24 v52, v52, s0, 0x4cdf5a75               ; 0x4cdf5a75=1.171015e+08f
  4a38: v_lshrrev_b32_e32 v53, 12, v52
  4a3c: v_xor_b32_e32 v52, v53, v52
  4a40: v_cndmask_b32_e64 v53, 0, 1, vcc_lo
  4a48: v_cmp_lt_f32_e32 vcc_lo, v46, v54
  4a4c: v_mad_u32_u24 v52, v52, s0, 0x61c88639               ; 0x61c88639=f16(-9.495e-05,740)
  4a58: v_cndmask_b32_e64 v53, v53, 2, vcc_lo
  4a60: v_lshrrev_b32_e32 v54, 12, v52
  4a64: v_and_b32_e32 v52, 0xffffff, v52
  4a6c: v_cmp_eq_u32_e64 s0, 1, v53
  4a74: v_xor_b32_e32 v52, v52, v54
  4a78: v_cndmask_b32_e64 v55, v44, v45, s0
  4a80: v_cvt_f32_u32_e32 v52, v52
  4a84: v_cndmask_b32_e32 v54, v55, v46, vcc_lo
  4a88: v_cmp_lt_f32_e32 vcc_lo, v47, v54
  4a8c: v_mul_legacy_f32_e32 v54, 0x33800000, v52            ; 0x33800000=f16(0,0.23438)
  4a94: v_cndmask_b32_e64 v52, v53, 3, vcc_lo
  4a9c: v_rcp_f32_e32 v53, v51
  4aa0: v_cmp_eq_u32_e64 s0, 1, v52
  4aa8: v_log_f32_e32 v55, v54
  4aac: v_cmp_eq_u32_e64 s1, 2, v52
  4ab4: v_cndmask_b32_e64 v57, v44, v45, s0
  4abc: v_mul_legacy_f32_e32 v53, v55, v53
  4ac0: v_mul_legacy_f32_e32 v55, v51, v56
  4ac4: v_cndmask_b32_e64 v56, v57, v46, s1
  4acc: v_exp_f32_e32 v53, v53
  4ad0: v_cmp_lt_f32_e64 s2, v54, v55
  4ad8: v_cndmask_b32_e32 v56, v56, v47, vcc_lo
  4adc: v_cndmask_b32_e64 v17, v17, v50, s2
  4ae4: v_cmpx_gt_f32_e32 v53, v56
  4ae8: v_cmp_eq_u32_e64 s2, 0, v52
  4af0: v_cndmask_b32_e64 v45, v45, v51, s0
  4af8: v_cndmask_b32_e64 v46, v46, v51, s1
  4b00: v_cndmask_b32_e32 v47, v47, v51, vcc_lo
  4b04: v_cndmask_b32_e64 v44, v44, v51, s2
  4b0c: s_nop 0
L_4b10:
  4b10: s_mov_b32 exec_lo, s3
  4b14: s_add_i32 s22, s22, 1
  4b18: s_cmp_eq_u32 s22, 2
  4b1c: s_cbranch_scc0 -214                                  ; -> L_47c8
  4b20: s_add_i32 s20, s20, 1
  4b24: s_cmp_eq_u32 s20, 2
  4b28: s_cbranch_scc0 -219                                  ; -> L_47c0
  4b2c: v_mul_legacy_f32_e32 v38, s21, v38
  4b30: v_mul_legacy_f32_e32 v44, s21, v37
  4b34: v_fmac_f32_e32 v11, s21, v37
  4b38: s_mov_b32 s6, exec_lo
  4b3c: v_fma_f32 v9, v14, v9, v38
  4b44: v_cmpx_eq_f32_e32 0, v41
  4b48: s_cbranch_execz 0x12c                                ; -> L_4ffc
  4b4c: v_floor_f32_e32 v47, v28
  4b50: v_sub_f32_e32 v45, 0.5, v28
  4b54: v_cvt_i32_f32_e32 v37, v28
  4b58: s_load_dwordx4 s[0:3], s[8:9], 0x380
  4b60: v_sub_f32_e32 v51, 0.5, v29
  4b64: v_add_f32_e32 v46, v45, v47
  4b68: v_cvt_i32_f32_e32 v45, v29
  4b6c: v_cmp_gt_f32_e32 vcc_lo, 0, v46
  4b70: v_med3_i32 v48, v45, 0, v43
  4b78: v_cndmask_b32_e64 v47, 0, -1, vcc_lo
  4b80: v_cmp_lt_f32_e32 vcc_lo, 0, v46
  4b84: v_add_co_ci_u32_e32 v46, vcc_lo, v47, v37, vcc_lo
  4b88: v_mul_lo_u32 v47, s4, v48
  4b90: v_med3_i32 v46, v46, 0, v42
  4b98: v_add_nc_u32_e32 v47, v47, v46
  4b9c: v_floor_f32_e32 v46, v29
  4ba0: s_waitcnt lgkmcnt(0)
  4ba4: buffer_load_dwordx3 v[48:50], v47, s[0:3], 0 idxen
  4bac: v_add_f32_e32 v46, v51, v46
  4bb0: v_mov_b32_e32 v51, 0
  4bb4: s_mov_b32 s0, exec_lo
  4bb8: s_waitcnt vmcnt(0)
  4bbc: v_cmpx_le_f32_e32 0, v49
  4bc0: s_cbranch_execz 0x7e                                 ; -> L_4dbc
  4bc4: v_bfe_u32 v51, v48, 13, 13
  4bcc: v_and_b32_e32 v48, 0x1fff, v48
  4bd4: v_cvt_f32_ubyte1_e32 v52, v50
  4bd8: v_cvt_f32_ubyte0_e32 v53, v50
  4bdc: v_cvt_f32_ubyte2_e32 v50, v50
  4be0: v_cvt_f32_u32_e32 v51, v51
  4be4: v_cvt_f32_u32_e32 v48, v48
  4be8: v_fma_f32 v52, 0x3c008081, v52, -1.0                 ; 0x3c008081=0.007843138f
  4bf4: v_fma_f32 v53, 0x3c008081, v53, -1.0                 ; 0x3c008081=0.007843138f
  4c00: v_fma_f32 v50, 0x3c008081, v50, -1.0                 ; 0x3c008081=0.007843138f
  4c0c: v_add_f32_e32 v51, 0.5, v51
  4c10: v_add_f32_e32 v48, 0.5, v48
  4c14: v_mul_legacy_f32_e32 v55, v52, v52
  4c18: v_cvt_f32_u32_e32 v59, s5
  4c1c: v_cvt_f32_u32_e32 v60, s4
  4c20: v_mul_legacy_f32_e32 v51, s67, v51
  4c24: v_mul_legacy_f32_e32 v48, s66, v48
  4c28: v_fmac_f32_e32 v55, v53, v53
  4c2c: v_rcp_f32_e32 v61, v8
  4c30: s_mov_b32 s1, exec_lo
  4c34: v_fma_f32 v54, v51, -2.0, 1.0
  4c3c: v_fma_f32 v56, v48, 2.0, -1.0
  4c44: v_fmac_f32_e32 v55, v50, v50
  4c48: v_fma_f32 v51, v59, v51, -v29
  4c50: v_fma_f32 v48, v60, v48, -v28
  4c58: v_fma_f32 v57, v54, v40, v33
  4c60: v_fma_f32 v58, v54, v36, v31
  4c68: v_rsq_f32_e32 v55, v55
  4c6c: v_fma_f32 v54, v54, v35, v30
  4c74: v_mul_legacy_f32_e64 v51, |v51|, |v51|
  4c7c: v_fmac_f32_e32 v57, v56, v39
  4c80: v_fmac_f32_e32 v58, v56, v34
  4c84: v_fmac_f32_e32 v54, v56, v32
  4c88: v_fmac_f32_e64 v51, |v48|, |v48|
  4c90: v_mul_legacy_f32_e32 v57, v57, v49
  4c94: v_mul_legacy_f32_e32 v58, v58, v49
  4c98: v_mul_legacy_f32_e32 v52, v55, v52
  4c9c: v_mul_legacy_f32_e32 v54, v54, v49
  4ca0: v_mul_legacy_f32_e32 v53, v55, v53
  4ca4: v_mul_legacy_f32_e32 v57, v57, v7
  4ca8: v_mul_legacy_f32_e32 v48, v50, v55
  4cac: v_mul_legacy_f32_e32 v52, v52, v7
  4cb0: v_sub_f32_e32 v49, v49, v8
  4cb4: v_mul_legacy_f32_e32 v51, 0xc038aa3b, v51            ; 0xc038aa3b=-2.88539f
  4cbc: v_fmac_f32_e32 v57, v58, v6
  4cc0: v_fmac_f32_e32 v52, v53, v6
  4cc4: v_max_f32_e32 v53, 0x3727c5ac, v8                    ; 0x3727c5ac=1e-05f
  4ccc: v_exp_f32_e32 v51, v51
  4cd0: v_sub_f32_e32 v56, v57, v21
  4cd4: v_fmac_f32_e32 v52, v48, v5
  4cd8: v_fmac_f32_e32 v56, v54, v5
  4cdc: v_max_f32_e32 v52, 0, v52
  4ce0: v_mul_legacy_f32_e64 v50, |v56|, v61
  4ce8: v_mul_legacy_f32_e32 v54, v52, v52
  4cec: v_max_f32_e32 v52, 0.5, v52
  4cf0: v_mul_legacy_f32_e32 v48, v50, v50
  4cf4: v_rcp_f32_e32 v50, v53
  4cf8: v_add_f32_e64 v53, |v49|, 1.0
  4d00: v_mul_legacy_f32_e32 v48, 0xc8f42400, v48            ; 0xc8f42400=-500000f
  4d08: v_rcp_f32_e32 v53, v53
  4d0c: v_mul_legacy_f32_e64 v49, |v49|, v50
  4d14: v_exp_f32_e32 v48, v48
  4d18: v_mul_legacy_f32_e32 v50, v54, v51
  4d1c: v_mad_legacy_f32 v49, 0x3faaaaab, -v49, 1.0 clamp    ; 0x3faaaaab=1.333333f
  4d28: v_mul_legacy_f32_e32 v51, v52, v53
  4d2c: v_mul_legacy_f32_e32 v48, v50, v48
  4d30: v_cmp_gt_f32_e32 vcc_lo, v51, v20
  4d34: v_max_f32_e32 v20, v51, v20
  4d38: v_mov_b32_e32 v51, 0
  4d3c: v_mul_legacy_f32_e32 v48, v48, v49
  4d40: v_cndmask_b32_e32 v16, v16, v47, vcc_lo
  4d44: v_cmpx_lt_f32_e32 0, v48
  4d48: s_cbranch_execz 28                                   ; -> L_4dbc
  4d4c: v_add_nc_u32_e32 v49, v47, v18
  4d50: s_mov_b32 s2, 0xc083c5
  4d58: v_add_f32_e32 v51, v48, v41
  4d5c: v_mad_u32_u24 v49, v49, s2, 0x3c6ef35f               ; 0x3c6ef35f=0.01458439f
  4d68: v_lshrrev_b32_e32 v50, 12, v49
  4d6c: v_xor_b32_e32 v49, v50, v49
  4d70: v_mad_u32_u24 v49, v49, s2, 0x4cdf5a75               ; 0x4cdf5a75=1.171015e+08f
  4d7c: v_lshrrev_b32_e32 v50, 12, v49
  4d80: v_xor_b32_e32 v49, v50, v49
  4d84: v_rcp_f32_e32 v50, v51
  4d88: v_mad_u32_u24 v49, v49, s2, 0x61c88639               ; 0x61c88639=f16(-9.495e-05,740)
  4d94: v_lshrrev_b32_e32 v41, 12, v49
  4d98: v_and_b32_e32 v49, 0xffffff, v49
  4da0: v_mul_legacy_f32_e32 v48, v48, v50
  4da4: v_xor_b32_e32 v41, v49, v41
  4da8: v_cvt_f32_u32_e32 v41, v41
  4dac: v_mul_legacy_f32_e32 v41, 0x33800000, v41            ; 0x33800000=f16(0,0.23438)
  4db4: v_cmp_lt_f32_e32 vcc_lo, v41, v48
  4db8: v_cndmask_b32_e32 v17, v17, v47, vcc_lo
L_4dbc:
  4dbc: s_mov_b32 exec_lo, s0
  4dc0: s_mov_b32 s7, exec_lo
  4dc4: v_cmpx_eq_f32_e32 0, v51
  4dc8: s_cbranch_execz 0x8c                                 ; -> L_4ffc
  4dcc: v_cmp_gt_f32_e32 vcc_lo, 0, v46
  4dd0: s_load_dwordx4 s[0:3], s[8:9], 0x380
  4dd8: v_cndmask_b32_e64 v47, 0, -1, vcc_lo
  4de0: v_cmp_lt_f32_e32 vcc_lo, 0, v46
  4de4: v_add_co_ci_u32_e32 v41, vcc_lo, v47, v45, vcc_lo
  4de8: v_med3_i32 v41, v41, 0, v43
  4df0: v_med3_i32 v43, v37, 0, v42
  4df8: v_mul_lo_u32 v41, s4, v41
  4e00: v_add_nc_u32_e32 v37, v41, v43
  4e04: s_waitcnt lgkmcnt(0)
  4e08: buffer_load_dwordx3 v[41:43], v37, s[0:3], 0 idxen
  4e10: v_nop
  4e14: s_mov_b32 s0, exec_lo
  4e18: s_waitcnt vmcnt(0)
  4e1c: v_cmpx_le_f32_e32 0, v42
  4e20: s_cbranch_execz 0x76                                 ; -> L_4ffc
  4e24: v_bfe_u32 v45, v41, 13, 13
  4e2c: v_and_b32_e32 v41, 0x1fff, v41
  4e34: v_cvt_f32_ubyte1_e32 v46, v43
  4e38: v_cvt_f32_ubyte0_e32 v47, v43
  4e3c: v_cvt_f32_ubyte2_e32 v43, v43
  4e40: v_cvt_f32_u32_e32 v45, v45
  4e44: v_cvt_f32_u32_e32 v41, v41
  4e48: v_fma_f32 v46, 0x3c008081, v46, -1.0                 ; 0x3c008081=0.007843138f
  4e54: v_fma_f32 v47, 0x3c008081, v47, -1.0                 ; 0x3c008081=0.007843138f
  4e60: v_fma_f32 v43, 0x3c008081, v43, -1.0                 ; 0x3c008081=0.007843138f
  4e6c: v_add_f32_e32 v45, 0.5, v45
  4e70: v_add_f32_e32 v41, 0.5, v41
  4e74: v_mul_legacy_f32_e32 v49, v46, v46
  4e78: s_mov_b32 s1, exec_lo
  4e7c: v_mul_legacy_f32_e32 v45, s67, v45
  4e80: v_mul_legacy_f32_e32 v41, s66, v41
  4e84: v_fmac_f32_e32 v49, v47, v47
  4e88: v_fma_f32 v48, v45, -2.0, 1.0
  4e90: v_fma_f32 v50, v41, 2.0, -1.0
  4e98: v_fmac_f32_e32 v49, v43, v43
  4e9c: v_fmac_f32_e32 v33, v48, v40
  4ea0: v_fmac_f32_e32 v31, v48, v36
  4ea4: v_fmac_f32_e32 v30, v48, v35
  4ea8: v_rsq_f32_e32 v36, v49
  4eac: v_cvt_f32_u32_e32 v35, s4
  4eb0: v_fmac_f32_e32 v33, v50, v39
  4eb4: v_fmac_f32_e32 v31, v50, v34
  4eb8: v_fmac_f32_e32 v30, v50, v32
  4ebc: v_cvt_f32_u32_e32 v34, s5
  4ec0: v_rcp_f32_e32 v39, v8
  4ec4: v_mul_legacy_f32_e32 v33, v33, v42
  4ec8: v_mul_legacy_f32_e32 v31, v31, v42
  4ecc: v_mul_legacy_f32_e32 v30, v30, v42
  4ed0: v_fma_f32 v29, v34, v45, -v29
  4ed8: v_mul_legacy_f32_e32 v34, v36, v46
  4edc: v_mul_legacy_f32_e32 v33, v33, v7
  4ee0: v_fma_f32 v28, v35, v41, -v28
  4ee8: v_mul_legacy_f32_e32 v32, v36, v47
  4eec: v_mul_legacy_f32_e64 v29, |v29|, |v29|
  4ef4: v_mul_legacy_f32_e32 v7, v34, v7
  4ef8: v_fmac_f32_e32 v33, v31, v6
  4efc: v_fmac_f32_e64 v29, |v28|, |v28|
  4f04: v_mul_legacy_f32_e32 v28, v43, v36
  4f08: v_sub_f32_e32 v21, v33, v21
  4f0c: v_fmac_f32_e32 v7, v32, v6
  4f10: v_mul_legacy_f32_e32 v29, 0xc038aa3b, v29            ; 0xc038aa3b=-2.88539f
  4f18: v_fmac_f32_e32 v21, v30, v5
  4f1c: v_fmac_f32_e32 v7, v28, v5
  4f20: v_mul_legacy_f32_e64 v6, |v21|, v39
  4f28: v_max_f32_e32 v21, 0x3727c5ac, v8                    ; 0x3727c5ac=1e-05f
  4f30: v_max_f32_e32 v7, 0, v7
  4f34: v_mul_legacy_f32_e32 v5, v6, v6
  4f38: v_sub_f32_e32 v6, v42, v8
  4f3c: v_rcp_f32_e32 v8, v21
  4f40: v_mul_legacy_f32_e32 v31, v7, v7
  4f44: v_max_f32_e32 v7, 0.5, v7
  4f48: v_mul_legacy_f32_e32 v5, 0xc8f42400, v5              ; 0xc8f42400=-500000f
  4f50: v_add_f32_e64 v28, |v6|, 1.0
  4f58: v_exp_f32_e32 v21, v29
  4f5c: v_rcp_f32_e32 v28, v28
  4f60: v_mul_legacy_f32_e64 v6, |v6|, v8
  4f68: v_exp_f32_e32 v5, v5
  4f6c: v_mul_legacy_f32_e32 v8, v31, v21
  4f70: v_mad_legacy_f32 v6, 0x3faaaaab, -v6, 1.0 clamp      ; 0x3faaaaab=1.333333f
  4f7c: v_mul_legacy_f32_e32 v7, v7, v28
  4f80: v_mul_legacy_f32_e32 v5, v8, v5
  4f84: v_cmp_gt_f32_e32 vcc_lo, v7, v20
  4f88: v_mul_legacy_f32_e32 v5, v5, v6
  4f8c: v_cndmask_b32_e32 v16, v16, v37, vcc_lo
  4f90: v_cmpx_lt_f32_e32 0, v5
  4f94: s_cbranch_execz 25                                   ; -> L_4ffc
  4f98: v_add_nc_u32_e32 v5, v37, v18
  4f9c: s_mov_b32 s2, 0xc083c5
  4fa4: v_mad_u32_u24 v5, v5, s2, 0x3c6ef35f                 ; 0x3c6ef35f=0.01458439f
  4fb0: v_lshrrev_b32_e32 v6, 12, v5
  4fb4: v_xor_b32_e32 v5, v6, v5
  4fb8: v_mad_u32_u24 v5, v5, s2, 0x4cdf5a75                 ; 0x4cdf5a75=1.171015e+08f
  4fc4: v_lshrrev_b32_e32 v6, 12, v5
  4fc8: v_xor_b32_e32 v5, v6, v5
  4fcc: v_mad_u32_u24 v5, v5, s2, 0x61c88639                 ; 0x61c88639=f16(-9.495e-05,740)
  4fd8: v_lshrrev_b32_e32 v6, 12, v5
  4fdc: v_and_b32_e32 v5, 0xffffff, v5
  4fe4: v_xor_b32_e32 v5, v5, v6
  4fe8: v_cvt_f32_u32_e32 v5, v5
  4fec: v_mul_legacy_f32_e32 v5, 0x33800000, v5              ; 0x33800000=f16(0,0.23438)
  4ff4: v_cmp_gt_f32_e32 vcc_lo, 1.0, v5
  4ff8: v_cndmask_b32_e32 v17, v17, v37, vcc_lo
L_4ffc:
  4ffc: s_mov_b32 exec_lo, s6
  5000: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  5008: s_load_dwordx4 s[0:3], s[10:11], 0xa0
  5010: v_cmp_ne_u32_e32 vcc_lo, -1, v17
  5014: v_mul_legacy_f32_e32 v2, 0x3ea2f983, v2              ; 0x3ea2f983=0.3183099f
  501c: v_mul_legacy_f32_e32 v3, 0x3ea2f983, v3              ; 0x3ea2f983=0.3183099f
  5024: v_mul_legacy_f32_e32 v4, 0x3ea2f983, v4              ; 0x3ea2f983=0.3183099f
  502c: v_sub_f32_e32 v6, 1.0, v25
  5030: v_cndmask_b32_e32 v5, v16, v17, vcc_lo
  5034: v_sub_f32_e32 v8, 1.0, v27
  5038: v_sub_f32_e32 v18, 1.0, v26
  503c: v_sub_f32_e32 v6, v6, v24
  5040: v_sub_f32_e32 v8, v8, v22
  5044: v_sub_f32_e32 v7, v18, v23
  5048: s_waitcnt lgkmcnt(0)
  504c: s_buffer_load_dword s4, s[4:7], 64
  5054: buffer_load_format_x v5, v5, s[0:3], 0 idxen
  505c: s_waitcnt lgkmcnt(0)
  5060: v_fmac_f32_e32 v38, s4, v14
  5064: v_fmac_f32_e32 v15, s4, v19
  5068: v_fmac_f32_e32 v44, s4, v13
  506c: v_mul_legacy_f32_e32 v13, 0x3f372474, v15            ; 0x3f372474=0.7154f
  5074: v_fmac_f32_e32 v13, 0x3e59999a, v38                  ; 0x3e59999a=0.2125f
  507c: v_fmac_f32_e32 v13, 0x3d93a92a, v44                  ; 0x3d93a92a=0.0721f
  5084: s_waitcnt vmcnt(0)
  5088: v_lshrrev_b32_e32 v14, 27, v5
  508c: v_and_b32_e32 v15, 0x1ff, v5
  5094: v_bfe_u32 v16, v5, 9, 9
  509c: v_bfe_u32 v5, v5, 18, 9
  50a4: v_subrev_nc_u32_e32 v14, 24, v14
  50a8: v_cvt_f32_u32_e32 v15, v15
  50ac: v_cvt_f32_u32_e32 v16, v16
  50b0: v_cvt_f32_u32_e32 v5, v5
  50b4: v_cvt_f32_i32_e32 v14, v14
  50b8: v_exp_f32_e32 v17, v14
  50bc: v_mul_legacy_f32_e32 v2, v2, v17
  50c0: v_mul_legacy_f32_e32 v3, v3, v17
  50c4: v_mul_legacy_f32_e32 v4, v4, v17
  50c8: v_mul_legacy_f32_e32 v15, v2, v15
  50cc: v_mul_legacy_f32_e32 v17, v3, v16
  50d0: v_mul_legacy_f32_e32 v2, v4, v5
  50d4: v_fmac_f32_e32 v9, v15, v6
  50d8: v_fmac_f32_e32 v10, v17, v7
  50dc: v_fmac_f32_e32 v11, v2, v8
  50e0: s_nop 0
  50e4: s_nop 0
  50e8: v_cvt_pkrtz_f16_f32_e32 v2, v9, v10
  50ec: v_cvt_pkrtz_f16_f32_e32 v3, v11, v13
  50f0: exp mrt0 v2, v2, v3, v3 compr
  50f8: s_nop 0
  50fc: s_nop 0
  5100: v_cvt_pkrtz_f16_f32_e32 v4, v12, v12
  5104: s_nop 0
  5108: exp mrt1 v4, v4, off, off done compr vm
  5110: s_endpgm
