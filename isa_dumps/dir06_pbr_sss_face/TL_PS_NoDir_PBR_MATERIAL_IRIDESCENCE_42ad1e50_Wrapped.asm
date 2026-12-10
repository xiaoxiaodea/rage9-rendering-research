; ============================================================================
; SHADER: TL_PS_NoDir_PBR_MATERIAL_IRIDESCENCE_42ad1e50_Wrapped
; STAGE:  PS | WAVE: 32 | CODE: 0xf20..0x5a80 (19296B, header) | INSNS: 3522 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (54 entries):
;   sampler root=immediate_sampler slot=10 sgpr=s0  tbl_off=0x000 (  0) reg=  2 stride=0 dw=4
;   sampler root=immediate_sampler slot=20 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot= 5 sgpr=s0  tbl_off=0x000 (  0) reg=  8 stride=0 dw=4
;   sampler root=immediate_sampler slot=13 sgpr=s0  tbl_off=0x000 (  0) reg= 13 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x038 ( 56) reg= 64 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x050 ( 80) reg= 48 stride=8 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0a8 (168) reg= 90 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0b0 (176) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0c0 (192) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0d8 (216) reg= 47 stride=512 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0e8 (232) reg= 23 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0f0 (240) reg= 55 stride=16 dw=4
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
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x438 (1080) reg= 94 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x488 (1160) reg=232 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x490 (1168) reg=116 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4c0 (1216) reg= 74 stride=4 dw=8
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
  000c: s_mov_b32 s11, 0
  0010: s_load_dwordx8 s[32:39], s[8:9], 0x6c0
  0018: s_load_dwordx8 s[16:23], s[8:9], 0x13c0
  0020: s_load_dwordx8 s[24:31], s[8:9], 0xfa0
  0028: s_load_dwordx8 s[40:47], s[8:9], 0xbc0
  0030: s_load_dwordx8 s[48:55], s[8:9], 0x1240
  0038: s_load_dwordx8 s[56:63], s[8:9], 0x920
  0040: s_load_dwordx8 s[0:7], s[8:9], 0x7a0
  0048: s_load_dwordx8 s[64:71], s[8:9], 0xf80
  0050: s_load_dwordx4 s[80:83], s[10:11], 0x80
  0058: s_load_dwordx4 s[88:91], s[8:9], 0x300
  0060: v_cvt_u32_f32_e32 v55, v2
  0064: v_cvt_u32_f32_e32 v56, v3
  0068: s_mov_b32 s15, 0
  006c: v_cvt_f32_u32_e32 v50, v55
  0070: v_cvt_f32_u32_e32 v51, v56
  0074: v_add_f32_e32 v11, 0.5, v50
  0078: v_add_f32_e32 v12, 0.5, v51
  007c: v_add_f32_e32 v2, v11, v11
  0080: v_add_f32_e32 v3, v12, v12
  0084: s_waitcnt lgkmcnt(0)
  0088: s_buffer_load_dwordx4 s[92:95], s[80:83], 16
  0090: s_buffer_load_dwordx8 s[72:79], s[80:83], 28
  0098: s_buffer_load_dwordx4 s[84:87], s[80:83], 68
  00a0: s_buffer_load_dwordx2 s[12:13], s[88:91], 0x384
  00a8: s_waitcnt lgkmcnt(0)
  00ac: v_fma_f32 v4, v2, s86, -1.0
  00b4: image_load v2, [v55,v56], s[64:71] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00c0: v_fma_f32 v3, -v3, s87, 1.0
  00c8: s_add_i32 s12, s12, -1
  00cc: v_fma_f32 v17, v3, s93, s94
  00d4: v_fma_f32 v19, s73, v3, s74
  00dc: v_fma_f32 v22, s76, v3, s77
  00e4: v_min_u32_e32 v3, s12, v55
  00e8: s_add_i32 s12, s13, -1
  00ec: v_fmac_f32_e32 v17, s92, v4
  00f0: v_fmac_f32_e32 v19, s72, v4
  00f4: v_fmac_f32_e32 v22, s75, v4
  00f8: s_waitcnt vmcnt(0)
  00fc: v_and_b32_e32 v23, 0x7fffffff, v2
  0104: v_lshrrev_b32_e32 v2, 4, v56
  0108: v_min_u32_e32 v4, s12, v2
  010c: image_load v2, v[3:4], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0114: v_and_b32_e32 v3, 15, v56
  0118: v_lshlrev_b32_e64 v3, v3, 1
  0120: s_waitcnt vmcnt(0)
  0124: v_and_b32_e32 v2, v2, v3
  0128: v_cmp_ne_u32_e64 s0, 0, v2
  0130: image_load v10, [v55,v56], s[32:39] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  013c: image_load v[2:5], [v55,v56], s[56:63] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0148: image_load v[33:36], [v55,v56], s[48:55] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0154: image_load v[25:28], [v55,v56], s[40:47] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0160: image_load v[37:39], [v55,v56], s[24:31] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  016c: image_load v[29:32], [v55,v56], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0178: s_waitcnt vmcnt(3)
  017c: v_mul_legacy_f32_e32 v6, 0x437f0000, v34             ; 0x437f0000=255f
  0184: v_mul_legacy_f32_e32 v7, 0x437f0000, v35             ; 0x437f0000=255f
  018c: v_mul_legacy_f32_e32 v8, 0x437f0000, v36             ; 0x437f0000=255f
  0194: s_waitcnt vmcnt(2)
  0198: v_mul_legacy_f32_e32 v14, v26, v26
  019c: v_mul_legacy_f32_e32 v18, v27, v27
  01a0: v_cvt_u32_f32_e32 v6, v6
  01a4: v_cvt_u32_f32_e32 v7, v7
  01a8: v_fma_f32 v20, -v26, v26, 2.0
  01b0: v_fma_f32 v21, -v27, v27, 2.0
  01b8: s_waitcnt vmcnt(1)
  01bc: v_sub_f32_e32 v44, 1.0, v37
  01c0: v_sub_f32_e32 v45, 1.0, v33
  01c4: v_lshl_or_b32 v6, v7, 8, v6
  01cc: v_cvt_u32_f32_e32 v7, v8
  01d0: v_lshl_or_b32 v7, v7, 16, v6
  01d8: v_and_b32_e32 v6, 0xfff, v6
  01e0: v_bfe_u32 v7, v7, 12, 12
  01e8: v_cvt_f32_u32_e32 v6, v6
  01ec: v_cvt_f32_u32_e32 v7, v7
  01f0: v_fma_f32 v6, 0x3a000801, v6, -1.0                   ; 0x3a000801=0.0004884005f
  01fc: v_fma_f32 v7, 0x3a000801, v7, -1.0                   ; 0x3a000801=0.0004884005f
  0208: v_sub_f32_e64 v8, 1.0, |v6|
  0210: v_cmp_le_f32_e32 vcc_lo, 0, v6
  0214: v_cmp_le_f32_e64 s1, 0, v7
  021c: v_sub_f32_e64 v8, v8, |v7|
  0224: v_max_f32_e64 v9, -v8, -v8 clamp
  022c: v_cndmask_b32_e64 v15, v9, -v9, vcc_lo
  0234: v_cndmask_b32_e64 v9, v9, -v9, s1
  023c: s_buffer_load_dword s1, s[88:91], 0x70c
  0244: v_add_f32_e32 v6, v15, v6
  0248: v_add_f32_e32 v9, v9, v7
  024c: v_mul_legacy_f32_e32 v7, v9, v9
  0250: v_fmac_f32_e32 v7, v6, v6
  0254: v_fmac_f32_e32 v7, v8, v8
  0258: s_waitcnt lgkmcnt(0)
  025c: s_and_b32 s1, s1, 0x200000
  0264: s_cmp_eq_u32 s1, 0
  0268: v_rsq_f32_e32 v15, v7
  026c: s_cselect_b32 s68, exec_lo, 0
  0270: v_mul_legacy_f32_e32 v7, v6, v15
  0274: v_mul_legacy_f32_e32 v9, v9, v15
  0278: v_mul_legacy_f32_e32 v8, v15, v8
  027c: v_mul_legacy_f32_e32 v6, v25, v25
  0280: v_fma_f32 v15, -v25, v25, 2.0
  0288: v_mul_legacy_f32_e32 v16, v6, v15
  028c: v_mul_legacy_f32_e32 v15, v14, v20
  0290: v_mul_legacy_f32_e32 v14, v18, v21
  0294: v_mul_legacy_f32_e32 v18, 0x437f0000, v39            ; 0x437f0000=255f
  029c: v_mul_legacy_f32_e32 v6, 0x437f0000, v38             ; 0x437f0000=255f
  02a4: v_mov_b32_e32 v21, 0
  02a8: v_cvt_u32_f32_e32 v18, v18
  02ac: v_cvt_u32_f32_e32 v27, v6
  02b0: v_lshl_or_b32 v6, v18, 8, v27
  02b8: v_lshrrev_b32_e32 v18, 3, v10
  02bc: v_and_b32_e32 v18, 1, v18
  02c0: v_cmp_eq_u32_e32 vcc_lo, 1, v18
  02c4: v_cndmask_b32_e64 v48, 0, 1.0, vcc_lo
  02cc: s_and_b32 vcc_lo, exec_lo, s68
  02d0: s_cbranch_vccnz 37                                   ; -> L_0368
  02d4: v_and_b32_e32 v18, 7, v10
  02d8: s_mov_b32 s2, exec_lo
  02dc: v_cmpx_eq_u32_e32 2, v18
  02e0: v_mul_legacy_f32_e32 v5, 0x437f0000, v5              ; 0x437f0000=255f
  02e8: v_cvt_u32_f32_e32 v5, v5
  02ec: v_bfe_u32 v5, v5, 7, 1
  02f4: v_cvt_f32_ubyte0_e32 v21, v5
  02f8: s_andn2_b32 exec_lo, s2, exec_lo
  02fc: s_cbranch_execz 25                                   ; -> L_0364
  0300: v_and_b32_e32 v5, 3, v10
  0304: v_cmp_eq_u32_e32 vcc_lo, 0, v18
  0308: v_mov_b32_e32 v21, 0
  030c: v_cmp_eq_u32_e64 s1, 1, v5
  0314: s_or_b32 s1, vcc_lo, s1
  0318: s_and_saveexec_b32 s1, s1
  031c: s_cbranch_execz 17                                   ; -> L_0364
  0320: s_load_dwordx4 s[4:7], s[8:9], 0x540
  0328: s_waitcnt lgkmcnt(0)
  032c: buffer_load_dword v5, v6, s[4:7], 0 idxen offset:12
  0334: v_nop
  0338: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  0340: s_waitcnt vmcnt(0)
  0344: v_lshrrev_b32_e32 v5, 16, v5
  0348: s_waitcnt lgkmcnt(0)
  034c: buffer_load_dword v5, v5, s[4:7], 0 idxen offset:24
  0354: s_waitcnt vmcnt(0)
  0358: v_cvt_f32_ubyte0_e32 v5, v5
  035c: v_mul_legacy_f32_e32 v21, 0x3b808081, v5             ; 0x3b808081=0.003921569f
L_0364:
  0364: s_mov_b32 exec_lo, s2
L_0368:
  0368: s_load_dwordx4 s[24:27], s[10:11], 0x180
  0370: s_buffer_load_dwordx8 s[16:23], s[80:83], 28
  0378: v_mov_b32_e32 v49, 0
  037c: s_waitcnt lgkmcnt(0)
  0380: v_sub_f32_e64 v53, s23, s22
  0388: v_mul_legacy_f32_e64 v52, s23, s22
  0390: v_fma_f32 v5, v53, v23, s22
  0398: v_rcp_f32_e32 v5, v5
  039c: v_mul_legacy_f32_e32 v5, v52, v5
  03a0: v_mul_legacy_f32_e32 v23, v5, v17
  03a4: v_mul_legacy_f32_e32 v24, v5, v19
  03a8: v_mul_legacy_f32_e32 v25, v5, v22
  03ac: s_and_saveexec_b32 s12, s0
  03b0: s_cbranch_execz 70                                   ; -> L_04cc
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
  040c: v_mov_b32_e32 v18, 0xc47a0000                        ; 0xc47a0000=-1000f
  0414: s_waitcnt lgkmcnt(0)
  0418: image_load v27, [v55,v56], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0424: image_load v20, [v55,v56], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0430: s_waitcnt vmcnt(1)
  0434: v_cmp_lt_f32_e32 vcc_lo, 0, v27
  0438: s_waitcnt vmcnt(0)
  043c: s_mov_b32 null, 0
  0440: v_cmp_lt_f32_e64 s0, 0, v20
  0448: s_or_b32 s0, vcc_lo, s0
  044c: s_and_saveexec_b32 s16, s0
  0450: s_cbranch_execz 21                                   ; -> L_04a8
  0454: s_mov_b32 s17, exec_lo
  0458: v_cmpx_gt_f32_e32 v20, v27
  045c: s_cbranch_execz 7                                    ; -> L_047c
  0460: s_load_dwordx4 s[0:3], s[8:9], 0x300
  0468: s_waitcnt lgkmcnt(0)
  046c: s_buffer_load_dword s0, s[0:3], 0x370
  0474: s_waitcnt lgkmcnt(0)
  0478: v_mov_b32_e32 v18, s0
L_047c:
  047c: s_andn2_b32 exec_lo, s17, exec_lo
  0480: s_cbranch_execz 9                                    ; -> L_04a8
  0484: s_buffer_load_dwordx8 s[0:7], s[80:83], 28
  048c: s_waitcnt lgkmcnt(0)
  0490: v_fma_f32 v13, v53, v27, s6
  0498: v_rcp_f32_e32 v13, v13
  049c: v_mul_legacy_f32_e32 v13, v52, v13
  04a0: v_fma_f32 v18, v13, v22, -s13
L_04a8:
  04a8: s_mov_b32 exec_lo, s16
  04ac: v_cmp_lg_f32_e32 vcc_lo, 0xc47a0000, v18             ; 0xc47a0000=-1000f
  04b4: v_cndmask_b32_e32 v13, s28, v18, vcc_lo
  04b8: v_sub_f32_e32 v18, s13, v25
  04bc: v_add_f32_e32 v13, v18, v13
  04c0: v_max3_f32 v49, v13, 0, 0x38d1b717                   ; 0x38d1b717=0.0001f
L_04cc:
  04cc: s_mov_b32 exec_lo, s12
  04d0: s_load_dwordx4 s[16:19], s[8:9], 0x1620
  04d8: s_buffer_load_dwordx4 s[4:7], s[24:27], 0xc0
  04e0: v_cmp_lt_f32_e64 s1, 0, v28
  04e8: s_waitcnt vmcnt(0)
  04ec: v_mul_legacy_f32_e32 v27, 0x40400000, v30            ; 0x40400000=3f
  04f4: v_add_f32_e32 v26, v31, v31
  04f8: v_cmp_lg_f32_e64 s0, 0, v32
  0500: v_cndmask_b32_e64 v46, 0, v28, s1
  0508: v_fma_f32 v28, v31, 2.0, 1.0
  0510: s_waitcnt lgkmcnt(0)
  0514: s_buffer_load_dwordx4 s[60:63], s[16:19], 0x730
  051c: s_buffer_load_dword s2, s[16:19], 0x73c
  0524: s_buffer_load_dwordx4 s[56:59], s[16:19], 0x740
  052c: v_subrev_f32_e32 v13, s4, v23
  0530: v_subrev_f32_e32 v54, s5, v24
  0534: s_waitcnt lgkmcnt(0)
  0538: v_mov_b32_e32 v18, s62
  053c: v_mov_b32_e32 v33, s61
  0540: v_mov_b32_e32 v20, s58
  0544: v_mov_b32_e32 v34, s57
  0548: v_mov_b32_e32 v32, s56
  054c: v_mov_b32_e32 v31, s60
  0550: s_and_b32 s3, s2, 8
  0554: s_cmp_eq_u32 s3, 0
  0558: s_cbranch_scc1 98                                    ; -> L_06e4
  055c: s_load_dwordx4 s[16:19], s[8:9], 0x1680
  0564: s_movk_i32 s64, 0x92
  0568: s_mov_b32 s65, 0xc00000
  0570: s_mov_b32 s66, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0578: s_mov_b32 s67, 0
  057c: s_waitcnt lgkmcnt(0)
  0580: s_buffer_load_dwordx8 s[16:23], s[16:19], null
  0588: s_load_dwordx8 s[24:31], s[8:9], 0x860
  0590: s_load_dwordx8 s[40:47], s[8:9], 0xe80
  0598: s_load_dwordx8 s[88:95], s[8:9], 0x6e0
  05a0: s_load_dwordx8 s[72:79], s[8:9], 0x1380
  05a8: s_waitcnt lgkmcnt(0)
  05ac: v_rcp_f32_e32 v18, s22
  05b0: v_subrev_f32_e32 v33, s20, v13
  05b4: v_subrev_f32_e32 v34, s21, v54
  05b8: v_subrev_f32_e32 v38, s16, v13
  05bc: v_subrev_f32_e32 v35, s17, v54
  05c0: v_rcp_f32_e32 v20, s23
  05c4: v_rcp_f32_e32 v32, s19
  05c8: v_mul_legacy_f32_e32 v39, v33, v18
  05cc: v_rcp_f32_e32 v31, s18
  05d0: v_fma_f32 v40, -v34, v20, 1.0
  05d8: v_mul_legacy_f32_e64 v20, s23, 0.5
  05e0: v_fma_f32 v47, -v35, v32, 1.0
  05e8: v_mul_legacy_f32_e32 v18, v38, v31
  05ec: image_sample_lz v[31:34], v[39:40], s[40:47], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  05f4: image_sample_lz v[35:38], [v18,v47], s[24:31], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  0600: image_sample_lz v[39:42], v[39:40], s[72:79], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  0608: image_sample_lz v[57:60], [v18,v47], s[88:95], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  0614: v_mul_legacy_f32_e64 v18, s22, 0.5
  061c: v_rcp_f32_e32 v47, v20
  0620: v_subrev_f32_e32 v20, v20, v54
  0624: v_rcp_f32_e32 v43, v18
  0628: v_subrev_f32_e32 v18, v18, v13
  062c: v_subrev_f32_e32 v20, s21, v20
  0630: v_subrev_f32_e32 v18, s20, v18
  0634: v_mul_legacy_f32_e64 v20, |v20|, v47 clamp
  063c: v_mul_legacy_f32_e64 v18, |v18|, v43 clamp
  0644: v_max_f32_e32 v18, v18, v20
  0648: v_add_f32_e32 v18, 0xbf4ccccd, v18                   ; 0xbf4ccccd=-0.8f
  0650: v_mul_legacy_f32_e64 v18, 0x40a00001, v18 clamp      ; 0x40a00001=5f
  065c: v_madak_f32 v20, -2.0, v18, 0x40400000               ; 0x40400000=3f
  0664: v_mul_legacy_f32_e32 v18, v18, v18
  0668: v_mul_legacy_f32_e32 v18, v18, v20
  066c: s_waitcnt vmcnt(2)
  0670: v_sub_f32_e32 v20, v35, v31
  0674: v_sub_f32_e32 v35, v36, v32
  0678: v_sub_f32_e32 v36, v37, v33
  067c: v_sub_f32_e32 v37, v38, v34
  0680: s_waitcnt vmcnt(0)
  0684: v_sub_f32_e32 v38, v57, v39
  0688: v_sub_f32_e32 v43, v58, v40
  068c: v_sub_f32_e32 v47, v59, v41
  0690: v_sub_f32_e32 v57, v60, v42
  0694: v_fmac_f32_e32 v32, v18, v35
  0698: v_fma_f32 v35, v18, v36, v33
  06a0: v_fmac_f32_e32 v34, v18, v37
  06a4: v_fma_f32 v20, v18, v20, v31
  06ac: v_fma_f32 v36, v18, v38, v39
  06b4: v_fma_f32 v37, v18, v43, v40
  06bc: v_fma_f32 v38, v18, v57, v42
  06c4: v_fma_f32 v39, v18, v47, v41
  06cc: v_mul_legacy_f32_e32 v31, v20, v34
  06d0: v_mul_legacy_f32_e32 v33, v32, v34
  06d4: v_mul_legacy_f32_e32 v18, v35, v34
  06d8: v_mul_legacy_f32_e32 v32, v36, v38
  06dc: v_mul_legacy_f32_e32 v34, v37, v38
  06e0: v_mul_legacy_f32_e32 v20, v39, v38
L_06e4:
  06e4: s_and_b32 s3, s2, 40
  06e8: s_cmp_lg_u32 s3, 40
  06ec: s_cbranch_scc1 6                                     ; -> L_0708
  06f0: v_mul_legacy_f32_e32 v31, s60, v31
  06f4: v_mul_legacy_f32_e32 v33, s61, v33
  06f8: v_mul_legacy_f32_e32 v18, s62, v18
  06fc: v_mul_legacy_f32_e32 v32, s56, v32
  0700: v_mul_legacy_f32_e32 v34, s57, v34
  0704: v_mul_legacy_f32_e32 v20, s58, v20
L_0708:
  0708: s_and_b32 s2, s2, 16
  070c: s_cmp_eq_u32 s2, 0
  0710: s_cbranch_scc1 18                                    ; -> L_075c
  0714: s_load_dwordx4 s[16:19], s[8:9], 0x1620
  071c: s_waitcnt lgkmcnt(0)
  0720: s_buffer_load_dwordx8 s[16:23], s[16:19], 0x700
  0728: s_waitcnt lgkmcnt(0)
  072c: v_sub_f32_e32 v42, s16, v31
  0730: v_sub_f32_e32 v36, s17, v33
  0734: v_sub_f32_e32 v37, s18, v18
  0738: v_sub_f32_e32 v38, s20, v32
  073c: v_sub_f32_e32 v39, s21, v34
  0740: v_sub_f32_e32 v35, s22, v20
  0744: v_fmac_f32_e32 v31, s19, v42
  0748: v_fmac_f32_e32 v33, s19, v36
  074c: v_fmac_f32_e32 v18, s19, v37
  0750: v_fmac_f32_e32 v32, s19, v38
  0754: v_fmac_f32_e32 v34, s19, v39
  0758: v_fmac_f32_e32 v20, s19, v35
L_075c:
  075c: v_max_f32_e32 v32, v32, v31
  0760: v_mul_legacy_f32_e32 v31, 0x41700000, v4             ; 0x41700000=15f
  0768: s_load_dwordx4 s[24:27], s[8:9], 0x2c0
  0770: s_load_dwordx8 s[16:23], s[8:9], 0xba0
  0778: s_mov_b32 s3, 0x3d700000                             ; 0x3d700000=0.05859375f
  0780: s_mov_b32 s2, 0x3f700000                             ; 0x3f700000=0.9375f
  0788: v_max_f32_e32 v31, 0, v31
  078c: v_fma_f32 v35, v2, s3, 0x3b000000                    ; 0x3b000000=0.001953125f
  0798: v_fma_f32 v36, v3, s2, 0x3d000000                    ; 0x3d000000=0.03125f
  07a4: s_movk_i32 s28, 0x92
  07a8: s_mov_b32 s29, 0xc00000
  07b0: v_floor_f32_e32 v37, v31
  07b4: v_mov_b32_e32 v38, v35
  07b8: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  07c0: s_mov_b32 s31, 0
  07c4: v_mul_legacy_f32_e32 v40, v19, v19
  07c8: v_add_f32_e32 v42, 1.0, v37
  07cc: v_fmac_f32_e32 v38, 0x3d800000, v37                  ; 0x3d800000=0.0625f
  07d4: v_max_f32_e32 v33, v34, v33
  07d8: v_max_f32_e32 v34, v20, v18
  07dc: v_fmac_f32_e32 v40, v17, v17
  07e0: v_fmac_f32_e32 v35, 0x3d800000, v42                  ; 0x3d800000=0.0625f
  07e8: s_waitcnt lgkmcnt(0)
  07ec: s_buffer_load_dword s2, s[24:27], 0x144
  07f4: image_sample_lz v[41:43], [v38,v36], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0800: v_mul_legacy_f32_e32 v29, v29, v44
  0804: v_fmac_f32_e32 v40, v22, v22
  0808: image_sample_lz v[58:60], v[35:36], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0810: v_fract_f32_e32 v47, v31
  0814: v_mul_legacy_f32_e32 v31, 0x41840000, v15            ; 0x41840000=16.5f
  081c: v_mov_b32_e32 v39, 0
  0820: v_rsq_f32_e32 v61, v40
  0824: v_subrev_f32_e32 v57, s6, v25
  0828: v_mov_b32_e32 v40, 1.0
  082c: v_fmac_f32_e32 v31, 0x41840000, v16                  ; 0x41840000=16.5f
  0834: v_mov_b32_e32 v38, v39
  0838: v_fmac_f32_e64 v31, 0x41840000, v14 clamp            ; 0x41840000=16.5f
  0844: v_mul_legacy_f32_e32 v35, v61, v19
  0848: v_mul_legacy_f32_e32 v36, v61, v17
  084c: s_waitcnt lgkmcnt(0)
  0850: v_rcp_f32_e32 v18, s2
  0854: v_mul_legacy_f32_e32 v37, v61, v22
  0858: v_mul_legacy_f32_e32 v20, v35, v9
  085c: v_fma_f32 v62, v36, v7, v20
  0864: v_fma_f32 v20, -v36, v7, -v20
  086c: v_mul_legacy_f32_e64 v18, v30, v18 clamp
  0874: v_fmac_f32_e64 v62, v37, v8 mul:2
  087c: v_fmac_f32_e64 v20, -v37, v8
  0884: v_mul_legacy_f32_e32 v30, v18, v18
  0888: v_fmaak_f32 v63, -2.0, v18, 0x40400000               ; 0x40400000=3f
  0890: v_mul_legacy_f32_e32 v18, v62, v7
  0894: v_mul_legacy_f32_e32 v64, v62, v9
  0898: v_mul_legacy_f32_e32 v62, v62, v8
  089c: v_mul_legacy_f32_e32 v30, v30, v29
  08a0: v_max_f32_e64 v29, 0x38d1b717, |v20|                 ; 0x38d1b717=0.0001f
  08ac: v_fma_f32 v18, v61, v17, -v18
  08b4: v_fma_f32 v20, v61, v19, -v64
  08bc: v_fma_f32 v19, v61, v22, -v62
  08c4: v_mul_legacy_f32_e32 v30, v30, v63
  08c8: s_waitcnt vmcnt(0)
  08cc: v_sub_f32_e32 v17, v58, v41
  08d0: v_sub_f32_e32 v22, v59, v42
  08d4: v_sub_f32_e32 v58, v60, v43
  08d8: v_fma_f32 v17, v17, v47, v41
  08e0: v_fma_f32 v22, v22, v47, v42
  08e8: v_fmac_f32_e32 v43, v58, v47
  08ec: v_mul_legacy_f32_e32 v41, 0x3ea2f983, v17            ; 0x3ea2f983=0.3183099f
  08f4: v_mul_legacy_f32_e32 v42, 0x3ea2f983, v22            ; 0x3ea2f983=0.3183099f
  08fc: v_mul_legacy_f32_e32 v43, 0x3ea2f983, v43            ; 0x3ea2f983=0.3183099f
  0904: s_and_saveexec_b32 s2, s1
  0908: s_cbranch_execz 33                                   ; -> L_0990
  090c: v_mul_legacy_f32_e64 v17, v44, v46 clamp
  0914: v_mov_b32_e32 v38, 0
  0918: s_mov_b32 s3, exec_lo
  091c: v_mul_legacy_f32_e32 v39, 0x3e4ccccd, v17            ; 0x3e4ccccd=0.2f
  0924: v_add_f32_e64 v22, v17, v17 clamp
  092c: v_cmpx_lt_f32_e32 0, v39
  0930: v_max_f32_e32 v38, 0x38d1b717, v39                   ; 0x38d1b717=0.0001f
  0938: v_mul_legacy_f32_e32 v39, v22, v22
  093c: s_mov_b32 s4, 0x3dbb208e                             ; 0x3dbb208e=0.09137069f
  0944: v_rcp_f32_e32 v38, v38
  0948: v_fma_f32 v39, v39, s4, 0xbdc4f9d9                   ; 0xbdc4f9d9=-0.09617967f
  0954: v_mul_legacy_f32_e32 v38, v38, v39
  0958: v_exp_f32_e32 v38, v38
  095c: v_mul_legacy_f32_e32 v39, 0x3e800000, v38            ; 0x3e800000=0.25f
  0964: v_fmaak_f32 v38, v38, v38, 0x40400000                ; 0x40400000=3f
  096c: v_mul_legacy_f32_e32 v38, v39, v38
  0970: s_mov_b32 exec_lo, s3
  0974: v_add_f32_e64 v17, v17, -0.5 clamp mul:2
  097c: v_fma_f32 v40, 0xbf19999a, v22, 1.0                  ; 0xbf19999a=-0.6f
  0988: v_mul_legacy_f32_e32 v39, 0x3f666666, v17            ; 0x3f666666=0.9f
L_0990:
  0990: s_mov_b32 exec_lo, s2
  0994: s_load_dwordx4 s[4:7], s[8:9], 0x300
  099c: v_mul_legacy_f32_e32 v44, v29, v29
  09a0: s_mov_b32 s2, exec_lo
  09a4: s_waitcnt lgkmcnt(0)
  09a8: s_buffer_load_dwordx4 s[4:7], s[4:7], 0x634
  09b0: s_waitcnt lgkmcnt(0)
  09b4: v_add_f32_e64 v22, v45, s4 clamp
  09bc: v_sub_f32_e32 v17, s5, v22
  09c0: v_fmac_f32_e32 v22, s6, v17
  09c4: v_mul_legacy_f32_e32 v17, v22, v22
  09c8: v_max_f32_e32 v45, 0x3a83126f, v17                   ; 0x3a83126f=0.001f
  09d0: v_fma_f32 v17, -v45, v45, 1.0
  09d8: v_mul_legacy_f32_e32 v46, v45, v45
  09dc: v_fmac_f32_e32 v46, v44, v17
  09e0: v_add_f32_e32 v17, 0xbda3d70a, v22                   ; 0xbda3d70a=-0.08f
  09e8: v_sqrt_f32_e32 v46, v46
  09ec: v_mul_legacy_f32_e64 v47, 0x3f8b2164, v17 clamp      ; 0x3f8b2164=1.086957f
  09f8: v_cmpx_lt_f32_e32 0, v49
  09fc: s_cbranch_execz 37                                   ; -> L_0a94
  0a00: s_mov_b32 s3, 0x40151eb8                             ; 0x40151eb8=2.33f
  0a08: v_sqrt_f32_e32 v16, v16
  0a0c: v_sqrt_f32_e32 v15, v15
  0a10: v_sqrt_f32_e32 v14, v14
  0a14: v_fma_f32 v17, 0xbea8f5c4, v16, s3                   ; 0xbea8f5c4=-0.33f
  0a20: v_fma_f32 v49, 0xbea8f5c4, v15, s3                   ; 0xbea8f5c4=-0.33f
  0a2c: v_rcp_f32_e32 v17, v17
  0a30: v_fma_f32 v58, 0xbea8f5c4, v14, s3                   ; 0xbea8f5c4=-0.33f
  0a3c: v_rcp_f32_e32 v49, v49
  0a40: s_mov_b32 s3, 0xbea8f5c4                             ; 0xbea8f5c4=-0.33f
  0a48: v_fma_f32 v16, 0x40151eb8, v16, s3                   ; 0x40151eb8=2.33f
  0a54: v_fma_f32 v15, 0x40151eb8, v15, s3                   ; 0x40151eb8=2.33f
  0a60: v_rcp_f32_e32 v58, v58
  0a64: v_fma_f32 v14, 0x40151eb8, v14, s3                   ; 0x40151eb8=2.33f
  0a70: v_mul_legacy_f32_e64 v16, v16, v17 clamp
  0a78: v_mul_legacy_f32_e64 v15, v15, v49 clamp
  0a80: v_mul_legacy_f32_e32 v16, v16, v16
  0a84: v_mul_legacy_f32_e64 v14, v14, v58 clamp
  0a8c: v_mul_legacy_f32_e32 v15, v15, v15
  0a90: v_mul_legacy_f32_e32 v14, v14, v14
L_0a94:
  0a94: s_mov_b32 exec_lo, s2
  0a98: v_cmp_eq_u32_e64 s2, 0xffff, v6
  0aa4: v_mov_b32_e32 v17, 0
  0aa8: s_mov_b32 s3, exec_lo
  0aac: v_cmpx_ne_u32_e32 0xffff, v6
  0ab4: s_cbranch_execz 27                                   ; -> L_0b24
  0ab8: s_load_dwordx4 s[4:7], s[8:9], 0x540
  0ac0: s_mov_b32 s12, exec_lo
  0ac4: s_waitcnt lgkmcnt(0)
  0ac8: buffer_load_dword v17, v6, s[4:7], 0 idxen offset:12
  0ad0: v_nop
  0ad4: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  0adc: s_waitcnt vmcnt(0)
  0ae0: v_lshrrev_b32_e32 v17, 16, v17
  0ae4: s_waitcnt lgkmcnt(0)
  0ae8: buffer_load_dword v17, v17, s[4:7], 0 idxen offset:4
  0af0: s_waitcnt vmcnt(0)
  0af4: v_lshrrev_b32_e32 v17, 2, v17
  0af8: v_and_b32_e32 v49, 1, v17
  0afc: v_mov_b32_e32 v17, 0
  0b00: v_cmpx_eq_u32_e32 1, v49
  0b04: s_cbranch_execz 7                                    ; -> L_0b24
  0b08: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0b10: s_waitcnt lgkmcnt(0)
  0b14: s_buffer_load_dword s4, s[4:7], 0x1ec
  0b1c: s_waitcnt lgkmcnt(0)
  0b20: v_mov_b32_e32 v17, s4
L_0b24:
  0b24: s_mov_b32 exec_lo, s3
  0b28: s_load_dwordx8 s[16:23], s[8:9], 0x1400
  0b30: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0b38: v_mov_b32_e32 v49, 0
  0b3c: v_mov_b32_e32 v66, v49
  0b40: s_waitcnt lgkmcnt(0)
  0b44: image_load v58, [v55,v56], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0b50: s_buffer_load_dwordx2 s[12:13], s[4:7], 0x1d8
  0b58: s_waitcnt lgkmcnt(0)
  0b5c: v_cmp_le_f32_e64 s3, s13, 0
  0b64: s_mov_b32 null, 0
  0b68: v_cmp_le_f32_e64 s4, s12, 0
  0b70: s_and_b32 s3, s4, s3
  0b74: s_and_b32 vcc_lo, exec_lo, s3
  0b78: s_waitcnt vmcnt(0)
  0b7c: v_max_f32_e32 v48, v48, v58
  0b80: s_cbranch_vccnz 0x27b                                ; -> L_1570
  0b84: s_load_dwordx8 s[16:23], s[10:11], 0x120
  0b8c: v_add_f32_e32 v49, 1.0, v50
  0b90: v_add_f32_e32 v58, 1.0, v51
  0b94: s_movk_i32 s28, 0x92
  0b98: s_mov_b32 s29, 0xc00000
  0ba0: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0ba8: v_mul_legacy_f32_e32 v49, s86, v49
  0bac: v_mul_legacy_f32_e32 v58, s87, v58
  0bb0: s_mov_b32 s31, 0
  0bb4: s_waitcnt lgkmcnt(0)
  0bb8: image_gather4_lz v[67:70], [v49,v58], s[16:23], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0bc4: s_waitcnt vmcnt(0)
  0bc8: v_bfe_u32 v49, v67, 6, 5
  0bd0: v_bfe_u32 v58, v68, 6, 5
  0bd8: v_bfe_u32 v65, v70, 11, 5
  0be0: v_cvt_f32_ubyte0_e32 v49, v49
  0be4: v_cvt_f32_ubyte0_e32 v58, v58
  0be8: v_mul_legacy_f32_e64 v60, 0x3d042108, v49 clamp      ; 0x3d042108=0.03225806f
  0bf4: v_bfe_u32 v49, v69, 6, 5
  0bfc: v_mul_legacy_f32_e64 v59, 0x3d042108, v58 clamp      ; 0x3d042108=0.03225806f
  0c08: v_cmp_lt_f32_e32 vcc_lo, 0, v60
  0c0c: v_cvt_f32_ubyte0_e32 v49, v49
  0c10: v_cmp_lt_f32_e64 s3, 0, v59
  0c18: v_mul_legacy_f32_e64 v58, 0x3d042108, v49 clamp      ; 0x3d042108=0.03225806f
  0c24: v_bfe_u32 v49, v70, 6, 5
  0c2c: s_or_b32 s3, vcc_lo, s3
  0c30: v_cmp_lt_f32_e32 vcc_lo, 0, v58
  0c34: v_cvt_f32_ubyte0_e32 v49, v49
  0c38: s_or_b32 s3, s3, vcc_lo
  0c3c: v_mul_legacy_f32_e64 v61, 0x3d042108, v49 clamp      ; 0x3d042108=0.03225806f
  0c48: v_bfe_u32 v49, v67, 11, 5
  0c50: v_cmp_lt_f32_e32 vcc_lo, 0, v61
  0c54: v_cvt_f32_ubyte0_e32 v49, v49
  0c58: s_or_b32 s3, s3, vcc_lo
  0c5c: v_mul_legacy_f32_e64 v63, 0x3d042108, v49 clamp      ; 0x3d042108=0.03225806f
  0c68: v_bfe_u32 v49, v68, 11, 5
  0c70: v_cvt_f32_ubyte0_e32 v49, v49
  0c74: v_mul_legacy_f32_e64 v64, 0x3d042108, v49 clamp      ; 0x3d042108=0.03225806f
  0c80: v_bfe_u32 v49, v69, 11, 5
  0c88: v_cvt_f32_ubyte0_e32 v49, v49
  0c8c: v_mul_legacy_f32_e64 v62, 0x3d042108, v49 clamp      ; 0x3d042108=0.03225806f
  0c98: v_cvt_f32_ubyte0_e32 v49, v65
  0c9c: v_mul_legacy_f32_e64 v65, 0x3d042108, v49 clamp      ; 0x3d042108=0.03225806f
  0ca8: s_and_saveexec_b32 s32, s3
  0cac: s_cbranch_execz 0x110                                ; -> L_10f0
  0cb0: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  0cb8: v_add_f32_e64 v49, s85, -1.0
  0cc0: v_add_f32_e64 v66, s84, -1.0
  0cc8: v_and_b32_e32 v56, -2, v56
  0ccc: v_and_b32_e32 v55, -2, v55
  0cd0: v_max_f32_e32 v73, 0x3727c5ac, v5                    ; 0x3727c5ac=1e-05f
  0cd8: v_cvt_u32_f32_e32 v49, v49
  0cdc: v_cvt_u32_f32_e32 v66, v66
  0ce0: v_add_nc_u32_e32 v71, 2, v56
  0ce4: v_add_nc_u32_e32 v72, 2, v55
  0ce8: v_mul_legacy_f32_e32 v73, 0x3e000000, v73            ; 0x3e000000=0.125f
  0cf0: v_and_b32_e32 v68, 63, v68
  0cf4: v_min_u32_e32 v55, v66, v55
  0cf8: v_min_u32_e32 v71, v49, v71
  0cfc: v_min_u32_e32 v72, v66, v72
  0d00: v_min_u32_e32 v49, v49, v56
  0d04: v_and_b32_e32 v67, 63, v67
  0d08: v_cvt_f32_ubyte0_e32 v68, v68
  0d0c: v_and_b32_e32 v70, 63, v70
  0d10: v_and_b32_e32 v69, 63, v69
  0d14: s_waitcnt lgkmcnt(0)
  0d18: image_load v56, [v72,v71], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0d24: image_load v66, [v55,v49], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0d30: image_load v55, [v55,v71], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0d3c: image_load v49, [v72,v49], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0d48: v_nop
  0d4c: s_buffer_load_dwordx8 s[16:23], s[80:83], 28
  0d54: v_mul_legacy_f32_e32 v71, 0.5, v50
  0d58: v_mul_legacy_f32_e32 v72, 0.5, v51
  0d5c: v_cvt_f32_ubyte0_e32 v67, v67
  0d60: v_mul_legacy_f32_e64 v68, 0x3c820821, v68 clamp      ; 0x3c820821=0.01587302f
  0d6c: v_cvt_f32_ubyte0_e32 v70, v70
  0d70: v_fract_f32_e32 v71, v71
  0d74: v_fract_f32_e32 v72, v72
  0d78: v_mul_legacy_f32_e64 v67, 0x3c820821, v67 clamp      ; 0x3c820821=0.01587302f
  0d84: v_cvt_f32_ubyte0_e32 v69, v69
  0d88: v_mul_legacy_f32_e64 v70, 0x3c820821, v70 clamp      ; 0x3c820821=0.01587302f
  0d94: v_sub_f32_e32 v74, 1.0, v71
  0d98: v_sub_f32_e32 v75, 1.0, v72
  0d9c: v_mul_legacy_f32_e32 v76, v72, v71
  0da0: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0da8: v_mul_legacy_f32_e32 v72, v74, v72
  0dac: v_mul_legacy_f32_e32 v74, v75, v74
  0db0: v_mul_legacy_f32_e32 v71, v75, v71
  0db4: s_waitcnt lgkmcnt(0)
  0db8: s_buffer_load_dwordx2 s[24:25], s[4:7], 0x1e4
  0dc0: s_waitcnt vmcnt(3)
  0dc4: v_fma_f32 v56, v53, v56, s22
  0dcc: s_waitcnt vmcnt(2)
  0dd0: v_fma_f32 v66, v53, v66, s22
  0dd8: s_waitcnt vmcnt(1)
  0ddc: v_fma_f32 v55, v53, v55, s22
  0de4: s_waitcnt vmcnt(0)
  0de8: v_fma_f32 v49, v53, v49, s22
  0df0: v_rcp_f32_e32 v56, v56
  0df4: v_rcp_f32_e32 v66, v66
  0df8: v_rcp_f32_e32 v55, v55
  0dfc: v_fma_f32 v56, v52, v56, -v5
  0e04: v_rcp_f32_e32 v49, v49
  0e08: v_cmp_lt_f32_e64 s3, |v56|, v73
  0e10: v_fma_f32 v66, v52, v66, -v5
  0e18: v_fma_f32 v55, v52, v55, -v5
  0e20: v_cndmask_b32_e64 v56, 0, 1.0, s3
  0e28: v_cmp_lt_f32_e64 s3, |v66|, v73
  0e30: v_fma_f32 v49, v52, v49, -v5
  0e38: v_mul_legacy_f32_e32 v56, v76, v56
  0e3c: v_cndmask_b32_e64 v66, 0, 1.0, s3
  0e44: v_cmp_lt_f32_e64 s3, |v55|, v73
  0e4c: v_mul_legacy_f32_e32 v68, v68, v56
  0e50: v_mul_legacy_f32_e32 v66, v74, v66
  0e54: v_cndmask_b32_e64 v55, 0, 1.0, s3
  0e5c: v_cmp_lt_f32_e64 s3, |v49|, v73
  0e64: v_mul_legacy_f32_e32 v59, v59, v56
  0e68: v_mul_legacy_f32_e32 v73, v72, v55
  0e6c: v_cndmask_b32_e64 v49, 0, 1.0, s3
  0e74: v_fma_f32 v55, v72, v55, v56
  0e7c: v_mul_legacy_f32_e32 v56, v64, v56
  0e80: s_mov_b32 s3, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  0e88: v_fmac_f32_e32 v68, v67, v73
  0e8c: v_fma_f32 v72, v71, v49, v66
  0e94: v_mul_legacy_f32_e64 v67, 0x3c820821, v69 clamp      ; 0x3c820821=0.01587302f
  0ea0: v_mul_legacy_f32_e32 v49, v71, v49
  0ea4: v_fmac_f32_e32 v59, v60, v73
  0ea8: v_fmac_f32_e32 v68, v70, v66
  0eac: v_add_f32_e32 v55, v55, v72
  0eb0: v_fmac_f32_e32 v56, v63, v73
  0eb4: v_fmac_f32_e32 v59, v61, v66
  0eb8: v_fmac_f32_e32 v68, v67, v49
  0ebc: v_rcp_f32_e32 v69, v55
  0ec0: v_fmac_f32_e32 v56, v65, v66
  0ec4: v_fmac_f32_e32 v59, v58, v49
  0ec8: v_fmac_f32_e32 v56, v62, v49
  0ecc: v_mul_legacy_f32_e64 v55, v68, v69 clamp
  0ed4: v_mad_legacy_f32 v58, -v68, v69, 1.0 clamp
  0edc: v_mul_legacy_f32_e64 v49, v59, v69 clamp
  0ee4: v_mul_legacy_f32_e64 v56, v56, v69 clamp
  0eec: v_add_f32_e32 v67, 0x3e4ccccd, v55                   ; 0x3e4ccccd=0.2f
  0ef4: v_mul_legacy_f32_e32 v49, s12, v49
  0ef8: v_mul_legacy_f32_e32 v56, v58, v56
  0efc: v_mul_legacy_f32_e32 v67, v67, v67
  0f00: v_rcp_f32_e32 v60, v67
  0f04: v_fma_f32 v60, v60, s3, 0xbcea4a8c                   ; 0xbcea4a8c=-0.0286f
  0f10: v_sub_f32_e32 v59, v60, v58
  0f14: s_waitcnt lgkmcnt(0)
  0f18: v_fma_f32 v59, s25, v59, v58
  0f20: v_mul_legacy_f32_e32 v66, v49, v59
  0f24: v_mul_legacy_f32_e32 v49, s13, v56
  0f28: v_cmp_lt_f32_e32 vcc_lo, 0, v66
  0f2c: v_cmp_lt_f32_e64 s3, 0, v49
  0f34: s_or_b32 s3, vcc_lo, s3
  0f38: s_and_saveexec_b32 s33, s3
  0f3c: s_cbranch_execz 0x6b                                 ; -> L_10ec
  0f40: s_load_dwordx4 s[4:7], s[8:9], 0x300
  0f48: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  0f50: v_add_f32_e64 v59, |v8|, -0.5 clamp mul:2
  0f58: v_fma_f32 v58, -s24, v55, -0.5
  0f60: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0f68: s_mov_b32 s29, 0xc00000
  0f70: s_mov_b32 s28, 0
  0f74: s_mov_b32 s31, 0
  0f78: v_exp_f32_e32 v58, v58
  0f7c: v_mul_legacy_f32_e32 v58, v58, v57
  0f80: s_waitcnt lgkmcnt(0)
  0f84: s_buffer_load_dword s25, s[4:7], 0x5f0
  0f8c: s_buffer_load_dword s3, s[4:7], 0x608
  0f94: s_waitcnt lgkmcnt(0)
  0f98: s_and_b32 s4, s25, 63
  0f9c: v_cvt_f32_ubyte0_e32 v56, s4
  0fa0: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  0fa8: v_mul_legacy_f32_e32 v56, 0x40b2d2d8, v56            ; 0x40b2d2d8=5.588238f
  0fb0: v_add_f32_e32 v51, v56, v51
  0fb4: v_add_f32_e32 v50, v56, v50
  0fb8: v_add_f32_e64 v56, |v7|, -0.5 clamp mul:2
  0fc0: v_mul_legacy_f32_e32 v51, 0x3bbf4590, v51            ; 0x3bbf4590=0.00583715f
  0fc8: v_fmac_f32_e32 v51, 0x3d897143, v50                  ; 0x3d897143=0.06711056f
  0fd0: v_add_f32_e64 v50, |v9|, -0.5 clamp mul:2
  0fd8: s_waitcnt lgkmcnt(0)
  0fdc: s_buffer_load_dword s34, s[4:7], 0x75c
  0fe4: s_buffer_load_dwordx4 s[24:27], s[4:7], 0x764
  0fec: v_fract_f32_e32 v51, v51
  0ff0: v_add_f32_e32 v50, v56, v50
  0ff4: v_mul_legacy_f32_e32 v51, 0x4253ee82, v51            ; 0x4253ee82=52.98292f
  0ffc: v_add_f32_e32 v59, v50, v59
  1000: v_fract_f32_e32 v51, v51
  1004: v_mul_legacy_f32_e32 v51, v59, v51
  1008: v_mul_legacy_f32_e64 v59, 0x3cc391d1, s3             ; 0x3cc391d1=0.02387324f
  1014: v_cmp_lt_f32_e64 s3, v51, v50
  101c: v_cmp_lt_f32_e32 vcc_lo, v51, v56
  1020: s_or_b32 s3, vcc_lo, s3
  1024: v_cndmask_b32_e64 v56, v54, v58, s3
  102c: v_cndmask_b32_e32 v54, v13, v54, vcc_lo
  1030: s_buffer_load_dword s3, s[4:7], 0xacc
  1038: s_waitcnt lgkmcnt(0)
  103c: v_fma_f32 v50, s24, v56, v59
  1044: v_mul_legacy_f32_e32 v51, s24, v54
  1048: v_fma_f32 v58, s24, v54, 0.5
  1050: v_fma_f32 v60, s24, v56, 0.5
  1058: v_fma_f32 v54, s24, v54, v59
  1060: v_mul_legacy_f32_e32 v50, 0x3d99999a, v50            ; 0x3d99999a=0.075f
  1068: v_mul_legacy_f32_e32 v51, 0x3d99999a, v51            ; 0x3d99999a=0.075f
  1070: v_subrev_f32_e32 v58, v59, v58
  1074: image_sample_lz v[50:51], [v51,v50], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  1080: v_nop
  1084: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  108c: v_mul_legacy_f32_e32 v55, s3, v55
  1090: v_fma_f32 v55, v55, s26, 1.0
  1098: v_log_f32_e32 v55, v55
  109c: v_max_f32_e32 v55, 0, v55
  10a0: s_waitcnt vmcnt(0)
  10a4: v_fma_f32 v56, s24, v56, v51
  10ac: v_add_f32_e32 v54, v54, v50
  10b0: v_sub_f32_e32 v51, v60, v51
  10b4: v_sub_f32_e32 v50, v58, v50
  10b8: s_waitcnt lgkmcnt(0)
  10bc: image_sample_l v50, [v50,v51,v55], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  10c8: image_sample_l v51, [v54,v56,v55], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  10d4: s_waitcnt vmcnt(0)
  10d8: v_add_f32_e64 v50, v50, v51 div:2
  10e0: v_mul_legacy_f32_e32 v50, s34, v50
  10e4: v_mul_legacy_f32_e32 v49, v50, v49
  10e8: v_mul_legacy_f32_e32 v66, v50, v66
L_10ec:
  10ec: s_mov_b32 exec_lo, s33
L_10f0:
  10f0: s_andn2_b32 exec_lo, s32, exec_lo
  10f4: s_cbranch_execz 0x11d                                ; -> L_156c
  10f8: v_cmp_lt_f32_e32 vcc_lo, 0, v64
  10fc: v_cmp_lt_f32_e64 s4, 0, v63
  1104: v_mov_b32_e32 v49, 0
  1108: v_cmp_lt_f32_e64 s3, 0, v62
  1110: v_cmp_lt_f32_e64 s5, 0, v65
  1118: s_or_b32 s4, s4, vcc_lo
  111c: v_mov_b32_e32 v66, v49
  1120: s_or_b32 s3, s4, s3
  1124: s_or_b32 s3, s3, s5
  1128: s_and_saveexec_b32 s33, s3
  112c: s_cbranch_execz 0x10f                                ; -> L_156c
  1130: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  1138: v_add_f32_e64 v49, s85, -1.0
  1140: v_add_f32_e64 v66, s84, -1.0
  1148: v_and_b32_e32 v56, -2, v56
  114c: v_and_b32_e32 v55, -2, v55
  1150: v_max_f32_e32 v73, 0x3727c5ac, v5                    ; 0x3727c5ac=1e-05f
  1158: v_cvt_u32_f32_e32 v49, v49
  115c: v_cvt_u32_f32_e32 v66, v66
  1160: v_add_nc_u32_e32 v71, 2, v56
  1164: v_add_nc_u32_e32 v72, 2, v55
  1168: v_mul_legacy_f32_e32 v73, 0x3e000000, v73            ; 0x3e000000=0.125f
  1170: v_and_b32_e32 v68, 63, v68
  1174: v_min_u32_e32 v55, v66, v55
  1178: v_min_u32_e32 v71, v49, v71
  117c: v_min_u32_e32 v72, v66, v72
  1180: v_min_u32_e32 v49, v49, v56
  1184: v_and_b32_e32 v67, 63, v67
  1188: v_cvt_f32_ubyte0_e32 v68, v68
  118c: v_and_b32_e32 v70, 63, v70
  1190: v_and_b32_e32 v69, 63, v69
  1194: s_waitcnt lgkmcnt(0)
  1198: image_load v56, [v72,v71], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  11a4: image_load v66, [v55,v49], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  11b0: image_load v55, [v55,v71], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  11bc: image_load v49, [v72,v49], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  11c8: v_nop
  11cc: s_buffer_load_dwordx8 s[16:23], s[80:83], 28
  11d4: v_mul_legacy_f32_e32 v71, 0.5, v50
  11d8: v_mul_legacy_f32_e32 v72, 0.5, v51
  11dc: v_cvt_f32_ubyte0_e32 v67, v67
  11e0: v_cvt_f32_ubyte0_e32 v70, v70
  11e4: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  11ec: v_fract_f32_e32 v71, v71
  11f0: v_fract_f32_e32 v72, v72
  11f4: v_sub_f32_e32 v74, 1.0, v71
  11f8: v_mul_legacy_f32_e32 v75, v72, v71
  11fc: s_waitcnt lgkmcnt(0)
  1200: s_buffer_load_dwordx2 s[24:25], s[4:7], 0x1e4
  1208: s_waitcnt vmcnt(3)
  120c: v_fma_f32 v56, v53, v56, s22
  1214: s_waitcnt vmcnt(2)
  1218: v_fma_f32 v66, v53, v66, s22
  1220: s_waitcnt vmcnt(1)
  1224: v_fma_f32 v55, v53, v55, s22
  122c: s_waitcnt vmcnt(0)
  1230: v_fma_f32 v49, v53, v49, s22
  1238: v_rcp_f32_e32 v53, v56
  123c: v_sub_f32_e32 v56, 1.0, v72
  1240: v_mul_legacy_f32_e32 v72, v74, v72
  1244: v_rcp_f32_e32 v66, v66
  1248: v_mul_legacy_f32_e32 v71, v56, v71
  124c: v_mul_legacy_f32_e32 v56, v56, v74
  1250: v_rcp_f32_e32 v55, v55
  1254: v_fma_f32 v53, v52, v53, -v5
  125c: v_rcp_f32_e32 v49, v49
  1260: v_fma_f32 v66, v52, v66, -v5
  1268: v_cmp_lt_f32_e64 s3, |v53|, v73
  1270: v_fma_f32 v55, v52, v55, -v5
  1278: v_fma_f32 v49, v52, v49, -v5
  1280: v_cndmask_b32_e64 v52, 0, 1.0, s3
  1288: v_cmp_lt_f32_e64 s3, |v66|, v73
  1290: v_mul_legacy_f32_e32 v66, v75, v52
  1294: v_cndmask_b32_e64 v53, 0, 1.0, s3
  129c: v_cmp_lt_f32_e64 s3, |v55|, v73
  12a4: v_mul_legacy_f32_e64 v52, 0x3c820821, v68 clamp      ; 0x3c820821=0.01587302f
  12b0: v_mul_legacy_f32_e32 v59, v59, v66
  12b4: v_mul_legacy_f32_e32 v53, v56, v53
  12b8: v_cndmask_b32_e64 v55, 0, 1.0, s3
  12c0: v_cmp_lt_f32_e64 s3, |v49|, v73
  12c8: v_mul_legacy_f32_e64 v56, 0x3c820821, v67 clamp      ; 0x3c820821=0.01587302f
  12d4: v_mul_legacy_f32_e32 v64, v64, v66
  12d8: v_mul_legacy_f32_e32 v67, v72, v55
  12dc: v_cndmask_b32_e64 v49, 0, 1.0, s3
  12e4: v_fma_f32 v55, v72, v55, v66
  12ec: v_mul_legacy_f32_e32 v72, v52, v66
  12f0: v_cvt_f32_ubyte0_e32 v52, v69
  12f4: v_mul_legacy_f32_e64 v69, 0x3c820821, v70 clamp      ; 0x3c820821=0.01587302f
  1300: v_fma_f32 v68, v71, v49, v53
  1308: v_mul_legacy_f32_e32 v49, v71, v49
  130c: v_fmac_f32_e32 v72, v56, v67
  1310: v_mul_legacy_f32_e64 v52, 0x3c820821, v52 clamp      ; 0x3c820821=0.01587302f
  131c: v_fmac_f32_e32 v59, v60, v67
  1320: v_add_f32_e32 v55, v55, v68
  1324: v_fmac_f32_e32 v64, v63, v67
  1328: v_fmac_f32_e32 v72, v69, v53
  132c: s_mov_b32 s3, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  1334: v_fmac_f32_e32 v59, v61, v53
  1338: v_rcp_f32_e32 v55, v55
  133c: v_fmac_f32_e32 v64, v65, v53
  1340: v_fmac_f32_e32 v72, v52, v49
  1344: v_fmac_f32_e32 v59, v58, v49
  1348: v_fmac_f32_e32 v64, v62, v49
  134c: v_mul_legacy_f32_e64 v52, v72, v55 clamp
  1354: v_mad_legacy_f32 v53, -v72, v55, 1.0 clamp
  135c: v_mul_legacy_f32_e64 v49, v59, v55 clamp
  1364: v_mul_legacy_f32_e64 v55, v64, v55 clamp
  136c: v_add_f32_e32 v56, 0x3e4ccccd, v52                   ; 0x3e4ccccd=0.2f
  1374: v_mul_legacy_f32_e32 v49, s12, v49
  1378: v_mul_legacy_f32_e32 v56, v56, v56
  137c: v_rcp_f32_e32 v56, v56
  1380: v_fma_f32 v56, v56, s3, 0xbcea4a8c                   ; 0xbcea4a8c=-0.0286f
  138c: v_sub_f32_e32 v56, v56, v53
  1390: s_waitcnt lgkmcnt(0)
  1394: v_fma_f32 v56, s25, v56, v53
  139c: v_mul_legacy_f32_e32 v53, v53, v55
  13a0: v_mul_legacy_f32_e32 v66, v49, v56
  13a4: v_mul_legacy_f32_e32 v49, s13, v53
  13a8: v_cmp_lt_f32_e32 vcc_lo, 0, v66
  13ac: v_cmp_lt_f32_e64 s3, 0, v49
  13b4: s_or_b32 s3, vcc_lo, s3
  13b8: s_and_saveexec_b32 s12, s3
  13bc: s_cbranch_execz 0x6b                                 ; -> L_156c
  13c0: s_load_dwordx4 s[4:7], s[8:9], 0x300
  13c8: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  13d0: v_add_f32_e64 v56, |v8|, -0.5 clamp mul:2
  13d8: v_fma_f32 v55, -s24, v52, -0.5
  13e0: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  13e8: s_mov_b32 s29, 0xc00000
  13f0: s_mov_b32 s28, 0
  13f4: s_mov_b32 s31, 0
  13f8: v_exp_f32_e32 v55, v55
  13fc: v_mul_legacy_f32_e32 v55, v55, v57
  1400: s_waitcnt lgkmcnt(0)
  1404: s_buffer_load_dword s13, s[4:7], 0x5f0
  140c: s_buffer_load_dword s3, s[4:7], 0x608
  1414: s_waitcnt lgkmcnt(0)
  1418: s_and_b32 s4, s13, 63
  141c: v_cvt_f32_ubyte0_e32 v53, s4
  1420: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  1428: v_mul_legacy_f32_e32 v53, 0x40b2d2d8, v53            ; 0x40b2d2d8=5.588238f
  1430: v_add_f32_e32 v51, v53, v51
  1434: v_add_f32_e32 v50, v53, v50
  1438: v_add_f32_e64 v53, |v7|, -0.5 clamp mul:2
  1440: v_mul_legacy_f32_e32 v51, 0x3bbf4590, v51            ; 0x3bbf4590=0.00583715f
  1448: v_fmac_f32_e32 v51, 0x3d897143, v50                  ; 0x3d897143=0.06711056f
  1450: v_add_f32_e64 v50, |v9|, -0.5 clamp mul:2
  1458: s_waitcnt lgkmcnt(0)
  145c: s_buffer_load_dword s13, s[4:7], 0x75c
  1464: s_buffer_load_dwordx4 s[24:27], s[4:7], 0x764
  146c: v_fract_f32_e32 v51, v51
  1470: v_add_f32_e32 v50, v53, v50
  1474: v_mul_legacy_f32_e32 v51, 0x4253ee82, v51            ; 0x4253ee82=52.98292f
  147c: v_add_f32_e32 v56, v50, v56
  1480: v_fract_f32_e32 v51, v51
  1484: v_mul_legacy_f32_e32 v51, v56, v51
  1488: v_mul_legacy_f32_e64 v56, 0x3cc391d1, s3             ; 0x3cc391d1=0.02387324f
  1494: v_cmp_lt_f32_e64 s3, v51, v50
  149c: v_cmp_lt_f32_e32 vcc_lo, v51, v53
  14a0: s_or_b32 s3, vcc_lo, s3
  14a4: v_cndmask_b32_e64 v53, v54, v55, s3
  14ac: v_cndmask_b32_e32 v54, v13, v54, vcc_lo
  14b0: s_buffer_load_dword s3, s[4:7], 0xacc
  14b8: s_waitcnt lgkmcnt(0)
  14bc: v_fma_f32 v50, s24, v53, v56
  14c4: v_mul_legacy_f32_e32 v51, s24, v54
  14c8: v_fma_f32 v55, s24, v54, 0.5
  14d0: v_fma_f32 v58, s24, v53, 0.5
  14d8: v_fma_f32 v54, s24, v54, v56
  14e0: v_mul_legacy_f32_e32 v50, 0x3d99999a, v50            ; 0x3d99999a=0.075f
  14e8: v_mul_legacy_f32_e32 v51, 0x3d99999a, v51            ; 0x3d99999a=0.075f
  14f0: v_subrev_f32_e32 v55, v56, v55
  14f4: image_sample_lz v[50:51], [v51,v50], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  1500: v_nop
  1504: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  150c: v_mul_legacy_f32_e32 v52, s3, v52
  1510: v_fma_f32 v52, v52, s26, 1.0
  1518: v_log_f32_e32 v52, v52
  151c: v_max_f32_e32 v52, 0, v52
  1520: s_waitcnt vmcnt(0)
  1524: v_fma_f32 v53, s24, v53, v51
  152c: v_add_f32_e32 v54, v54, v50
  1530: v_sub_f32_e32 v51, v58, v51
  1534: v_sub_f32_e32 v50, v55, v50
  1538: s_waitcnt lgkmcnt(0)
  153c: image_sample_l v50, [v50,v51,v52], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1548: image_sample_l v51, [v54,v53,v52], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1554: s_waitcnt vmcnt(0)
  1558: v_add_f32_e64 v50, v50, v51 div:2
  1560: v_mul_legacy_f32_e32 v50, s13, v50
  1564: v_mul_legacy_f32_e32 v49, v50, v49
  1568: v_mul_legacy_f32_e32 v66, v50, v66
L_156c:
  156c: s_mov_b32 exec_lo, s32
L_1570:
  1570: v_mov_b32_e32 v53, 0
  1574: s_mov_b32 s3, exec_lo
  1578: v_mov_b32_e32 v54, v53
  157c: v_mov_b32_e32 v55, v53
  1580: v_cmpx_lt_f32_e32 0, v66
  1584: s_cbranch_execz 65                                   ; -> L_168c
  1588: v_mul_legacy_f32_e32 v50, 0x3903126f, v57            ; 0x3903126f=0.000125f
  1590: s_load_dwordx4 s[24:27], s[8:9], 0x3a0
  1598: s_load_dwordx8 s[16:23], s[8:9], 0x1320
  15a0: s_movk_i32 s40, 0x92
  15a4: s_mov_b32 s41, 0xc00000
  15ac: v_log_f32_e32 v50, v50
  15b0: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  15b8: s_mov_b32 s43, 0
  15bc: s_load_dwordx4 s[4:7], s[10:11], null
  15c4: v_mul_legacy_f32_e32 v53, 0x3ea2f983, v66            ; 0x3ea2f983=0.3183099f
  15cc: v_mul_legacy_f32_e32 v50, 0x3e800000, v50            ; 0x3e800000=0.25f
  15d4: v_exp_f32_e32 v50, v50
  15d8: s_waitcnt lgkmcnt(0)
  15dc: s_buffer_load_dwordx4 s[28:31], s[4:7], 0x110
  15e4: s_buffer_load_dwordx4 s[4:7], s[4:7], 0x12c
  15ec: image_sample_lz v[50:52], v50, s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_1D
  15f4: s_waitcnt lgkmcnt(0)
  15f8: s_buffer_load_dword s7, s[24:27], 84
  1600: v_add_f32_e64 v54, s30, s30
  1608: v_mul_legacy_f32_e64 v55, -s29, v9
  1610: s_waitcnt lgkmcnt(0)
  1614: v_mul_legacy_f32_e64 v56, s7, s4
  161c: v_mul_legacy_f32_e64 v57, s7, s5
  1624: v_sub_f32_e32 v54, s30, v54
  1628: v_fmac_f32_e64 v55, -s28, v7
  1630: v_mul_legacy_f32_e64 v58, s7, s6
  1638: v_sub_f32_e32 v59, 0, v54
  163c: v_fmac_f32_e64 v55, -v54, v8 clamp
  1644: v_sub_f32_e64 v54, 1.0, |v59|
  164c: v_mul_legacy_f32_e32 v53, v53, v55
  1650: v_mul_legacy_f32_e32 v55, v54, v54
  1654: v_mul_legacy_f32_e32 v54, 0x3f7ae148, v54            ; 0x3f7ae148=0.98f
  165c: v_mul_legacy_f32_e32 v55, v55, v55
  1660: v_mul_legacy_f32_e32 v54, v54, v55
  1664: v_add_f32_e32 v54, 0x3ca3d70a, v54                   ; 0x3ca3d70a=0.02f
  166c: v_mul_legacy_f32_e32 v53, v54, v53
  1670: s_waitcnt vmcnt(0)
  1674: v_mul_legacy_f32_e32 v50, v56, v50
  1678: v_mul_legacy_f32_e32 v51, v57, v51
  167c: v_mul_legacy_f32_e32 v52, v58, v52
  1680: v_mul_legacy_f32_e32 v55, v50, v53
  1684: v_mul_legacy_f32_e32 v54, v51, v53
  1688: v_mul_legacy_f32_e32 v53, v52, v53
L_168c:
  168c: s_mov_b32 exec_lo, s3
  1690: s_load_dwordx8 s[16:23], s[10:11], 0x140
  1698: v_mul_legacy_f32_e32 v50, 0x3e000000, v11            ; 0x3e000000=0.125f
  16a0: v_mul_legacy_f32_e32 v51, 0x3e000000, v12            ; 0x3e000000=0.125f
  16a8: s_mov_b32 s56, exec_lo
  16ac: v_cvt_u32_f32_e32 v59, v50
  16b0: v_mov_b32_e32 v50, 0
  16b4: v_cvt_u32_f32_e32 v60, v51
  16b8: v_mov_b32_e32 v51, v50
  16bc: v_mov_b32_e32 v52, v50
  16c0: v_mov_b32_e32 v56, v50
  16c4: v_mov_b32_e32 v57, v50
  16c8: v_mov_b32_e32 v58, v50
  16cc: s_waitcnt lgkmcnt(0)
  16d0: image_load v61, [v59,v60,v50], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  16dc: s_waitcnt vmcnt(0)
  16e0: v_cmpx_ne_u32_e32 -1, v61
  16e4: s_cbranch_execz 0xaae                                ; -> L_41a0
  16e8: v_and_b32_e32 v50, 0xffff, v61
  16f0: v_lshrrev_b32_e32 v51, 16, v61
  16f4: s_or_saveexec_b32 s4, -1
  16f8: v_cndmask_b32_e64 v0, -1, v50, s4
  1700: v_min_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  1708: v_min_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  1710: v_min_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  1718: v_min_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  1720: v_permlanex16_b32 v1, v0, 0, 0
  1728: v_min_u32_e32 v0, v1, v0
  172c: v_readlane_b32 s3, v0, 0
  1734: s_mov_b32 exec_lo, s4
  1738: s_or_saveexec_b32 s4, -1
  173c: v_cndmask_b32_e64 v0, 0, v51, s4
  1744: v_max_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  174c: v_max_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  1754: v_max_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  175c: v_max_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  1764: v_permlanex16_b32 v1, v0, 0, 0
  176c: v_max_u32_e32 v0, v1, v0
  1770: v_readlane_b32 s57, v0, 0
  1778: s_mov_b32 exec_lo, s4
  177c: v_mov_b32_e32 v50, 0
  1780: s_cmp_gt_u32 s3, s57
  1784: s_cbranch_scc1 0xa81                                 ; -> L_418c
  1788: v_mov_b32_e32 v50, 0
  178c: v_mov_b32_e32 v61, s3
  1790: s_mov_b32 s55, 0
  1794: s_mov_b32 s54, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  179c: s_mov_b32 s53, 0xc00000
  17a4: v_mov_b32_e32 v51, v50
  17a8: v_mov_b32_e32 v52, v50
  17ac: v_mov_b32_e32 v56, v50
  17b0: v_mov_b32_e32 v57, v50
  17b4: v_mov_b32_e32 v58, v50
  17b8: s_movk_i32 s52, 0x92
  17bc: s_branch 2                                           ; -> L_17c8
L_17c0:
  17c0: v_mov_b32_e32 v61, s58
  17c4: s_nop 0
L_17c8:
  17c8: s_load_dwordx8 s[16:23], s[10:11], 0x140
  17d0: v_readfirstlane_b32 s59, v61
  17d4: s_add_i32 s58, s59, 1
  17d8: v_mov_b32_e32 v61, s58
  17dc: s_waitcnt lgkmcnt(0)
  17e0: image_load v61, [v59,v60,v61], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  17ec: s_or_saveexec_b32 s3, -1
  17f0: s_waitcnt vmcnt(0)
  17f4: v_cndmask_b32_e64 v0, 0, v61, s3
  17fc: v_or_b32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  1804: v_or_b32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  180c: v_or_b32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  1814: v_or_b32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  181c: v_permlanex16_b32 v1, v0, 0, 0
  1824: v_or_b32_e32 v0, v1, v0
  1828: v_readlane_b32 s4, v0, 0
  1830: s_mov_b32 exec_lo, s3
  1834: s_cmp_eq_u32 s4, 0
  1838: s_cbranch_scc1 0xa51                                 ; -> L_4180
  183c: s_nop 0
  1840: v_mov_b32_e32 v62, s4
  1844: s_branch 2                                           ; -> L_1850
L_1848:
  1848: v_mov_b32_e32 v62, s3
  184c: s_nop 0
L_1850:
  1850: v_readfirstlane_b32 s60, v62
  1854: s_mov_b32 s62, exec_lo
  1858: s_ff1_i32_b32 s78, s60
  185c: s_and_b32 s3, s78, 31
  1860: s_lshl_b32 s61, 1, s3
  1864: v_and_b32_e32 v62, s61, v61
  1868: v_cmpx_ne_u32_e32 0, v62
  186c: s_cbranch_execz 0xa40                                ; -> L_4170
  1870: s_load_dwordx4 s[32:35], s[8:9], 0x360
  1878: s_lshl_b32 s3, s59, 5
  187c: v_mov_b32_e32 v69, v47
  1880: s_add_i32 s78, s78, s3
  1884: v_mov_b32_e32 v63, v46
  1888: s_lshl_b32 s63, s78, 9
  188c: v_mov_b32_e32 v79, v22
  1890: s_or_b32 s30, s63, 64
  1894: s_waitcnt lgkmcnt(0)
  1898: s_buffer_load_dwordx4 s[4:7], s[32:35], s30
  18a0: s_waitcnt lgkmcnt(0)
  18a4: v_cvt_f32_ubyte3_e32 v62, s7
  18a8: v_mul_legacy_f32_e32 v64, 0x3b808081, v62            ; 0x3b808081=0.003921569f
  18b0: v_mov_b32_e32 v62, v45
  18b4: v_cmp_ge_f32_e64 s3, 0, v64
  18bc: s_and_b32 vcc_lo, exec_lo, s3
  18c0: s_cbranch_vccnz 17                                   ; -> L_1908
  18c4: s_nop 0
  18c8: v_sub_f32_e32 v62, 1.0, v22
  18cc: v_fma_f32 v79, v64, v62, v22
  18d4: v_mul_legacy_f32_e32 v62, v79, v79
  18d8: v_max_f32_e32 v62, 0x3a83126f, v62                   ; 0x3a83126f=0.001f
  18e0: v_mul_legacy_f32_e32 v63, v62, v62
  18e4: v_fma_f32 v64, -v62, v62, 1.0
  18ec: v_fmac_f32_e32 v63, v44, v64
  18f0: v_add_f32_e32 v64, 0xbda3d70a, v79                   ; 0xbda3d70a=-0.08f
  18f8: v_sqrt_f32_e32 v63, v63
  18fc: v_mul_legacy_f32_e64 v69, 0x3f8b2164, v64 clamp      ; 0x3f8b2164=1.086957f
L_1908:
  1908: s_load_dwordx4 s[24:27], s[8:9], 0x360
  1910: s_add_i32 s3, s63, 32
  1914: s_buffer_load_dwordx8 s[16:23], s[32:35], s63
  191c: s_waitcnt lgkmcnt(0)
  1920: s_buffer_load_dwordx4 s[48:51], s[24:27], s3
  1928: v_cvt_f32_f16_e32 v65, s21
  192c: v_cvt_f32_f16_sdwa v67, s21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1934: v_cvt_f32_f16_e32 v68, s22
  1938: v_sub_f32_e32 v74, s17, v24
  193c: s_and_b32 s12, 0x20000, s22
  1944: v_mul_legacy_f32_e32 v64, v65, v65
  1948: v_mul_legacy_f32_e32 v66, v67, v67
  194c: v_mul_legacy_f32_e32 v73, v68, v68
  1950: v_add_f32_e32 v64, v66, v64
  1954: v_mul_legacy_f32_e32 v66, v74, v74
  1958: v_add_f32_e32 v64, v73, v64
  195c: v_sub_f32_e32 v73, s16, v23
  1960: s_waitcnt lgkmcnt(0)
  1964: s_lshr_b32 s3, s48, 16
  1968: v_cvt_f32_f16_e32 v70, s48
  196c: v_cvt_f32_f16_e32 v75, s3
  1970: v_cvt_f32_f16_e32 v76, s49
  1974: v_rsq_f32_e32 v78, v64
  1978: v_fmac_f32_e32 v66, v73, v73
  197c: v_mul_legacy_f32_e32 v71, v70, v70
  1980: v_mul_legacy_f32_e32 v72, v75, v75
  1984: v_mul_legacy_f32_e32 v77, v76, v76
  1988: s_lshr_b32 s3, s51, 16
  198c: v_cvt_f32_f16_e32 v111, s51
  1990: v_cvt_f32_f16_e32 v82, s3
  1994: v_add_f32_e32 v71, v72, v71
  1998: v_sub_f32_e32 v72, s18, v25
  199c: v_mul_legacy_f32_e32 v65, v65, v78
  19a0: v_mul_legacy_f32_e32 v67, v67, v78
  19a4: v_mul_legacy_f32_e32 v68, v68, v78
  19a8: v_add_f32_e32 v71, v77, v71
  19ac: v_and_b32_e32 v77, 3, v10
  19b0: v_fmac_f32_e32 v66, v72, v72
  19b4: v_readfirstlane_b32 s71, v67
  19b8: v_readfirstlane_b32 s69, v68
  19bc: v_readfirstlane_b32 s70, v65
  19c0: v_cmp_eq_u32_e32 vcc_lo, 1, v77
  19c4: v_rsq_f32_e32 v77, v71
  19c8: s_cmp_eq_u32 s12, 0
  19cc: v_readfirstlane_b32 s28, v82
  19d0: v_lshrrev_b32_e64 v71, 30, s22
  19d8: v_mov_b32_e32 v82, 0
  19dc: v_rsq_f32_e32 v81, v66
  19e0: s_cselect_b32 s3, exec_lo, 0
  19e4: s_or_b32 s3, vcc_lo, s3
  19e8: v_mul_legacy_f32_e32 v76, v76, v77
  19ec: v_mul_legacy_f32_e32 v75, v75, v77
  19f0: v_mul_legacy_f32_e32 v70, v70, v77
  19f4: v_sqrt_f32_e32 v64, v66
  19f8: v_readfirstlane_b32 s49, v76
  19fc: v_readfirstlane_b32 s64, v75
  1a00: v_readfirstlane_b32 s51, v70
  1a04: v_mul_legacy_f32_e32 v67, v81, v73
  1a08: v_mul_legacy_f32_e64 v65, s49, s71
  1a10: v_mul_legacy_f32_e64 v68, s64, s69
  1a18: v_mul_legacy_f32_e64 v70, s51, s69
  1a20: v_mul_legacy_f32_e64 v75, s49, s70
  1a28: v_mul_legacy_f32_e64 v76, s64, s70
  1a30: v_mul_legacy_f32_e64 v77, s51, s71
  1a38: v_subrev_f32_e32 v78, v68, v65
  1a3c: v_mul_legacy_f32_e32 v68, v81, v74
  1a40: v_subrev_f32_e32 v70, v75, v70
  1a44: v_mul_legacy_f32_e32 v65, v81, v72
  1a48: v_subrev_f32_e32 v75, v77, v76
  1a4c: v_readfirstlane_b32 s66, v78
  1a50: v_readfirstlane_b32 s67, v70
  1a54: v_readfirstlane_b32 s65, v75
  1a58: s_and_saveexec_b32 s12, s3
  1a5c: s_cbranch_execz 0x70                                 ; -> L_1c20
  1a60: s_add_u32 s30, s63, 24
  1a64: v_mov_b32_e32 v82, 0
  1a68: s_buffer_load_dword s3, s[32:35], s30
  1a70: s_waitcnt lgkmcnt(0)
  1a74: v_lshrrev_b32_e64 v70, 26, s3
  1a7c: v_and_b32_e32 v70, 1, v70
  1a80: v_cmp_eq_u32_e64 s3, 1, v70
  1a88: s_and_b32 s3, vcc_lo, s3
  1a8c: s_xor_b32 s3, s3, -1
  1a90: s_and_saveexec_b32 s13, s3
  1a94: s_cbranch_execz 98                                   ; -> L_1c20
  1a98: v_mov_b32_e32 v70, 1.0
  1a9c: s_and_b32 vcc_lo, exec_lo, s68
  1aa0: s_cbranch_vccnz 17                                   ; -> L_1ae8
  1aa4: s_nop 0
  1aa8: s_add_u32 s30, s63, 24
  1aac: v_sub_f32_e32 v76, 1.0, v21
  1ab0: s_buffer_load_dword s3, s[32:35], s30
  1ab8: s_waitcnt lgkmcnt(0)
  1abc: v_lshrrev_b32_e64 v70, 22, s3
  1ac4: v_lshrrev_b32_e64 v75, 23, s3
  1acc: v_and_b32_e32 v70, 1, v70
  1ad0: v_and_b32_e32 v75, 1, v75
  1ad4: v_cmp_eq_u32_e32 vcc_lo, 1, v70
  1ad8: v_cndmask_b32_e32 v70, 1.0, v21, vcc_lo
  1adc: v_cmp_eq_u32_e32 vcc_lo, 1, v75
  1ae0: v_cndmask_b32_e32 v70, v70, v76, vcc_lo
  1ae4: s_nop 0
L_1ae8:
  1ae8: s_add_u32 s30, s63, 24
  1aec: s_mov_b32 s3, 0x1000000
  1af4: s_buffer_load_dword s16, s[32:35], s30
  1afc: v_mul_legacy_f32_e32 v77, v70, v48
  1b00: v_sub_f32_e32 v75, 1.0, v48
  1b04: s_waitcnt lgkmcnt(0)
  1b08: v_lshrrev_b32_e64 v76, 20, s16
  1b10: s_and_b32 s3, s3, s16
  1b14: s_cmp_eq_u32 s3, 0
  1b18: v_and_b32_e32 v76, 1, v76
  1b1c: s_cselect_b32 vcc_lo, exec_lo, 0
  1b20: v_cmp_eq_u32_e64 s3, 1, v76
  1b28: v_lshrrev_b32_e64 v76, 21, s16
  1b30: v_cndmask_b32_e64 v70, v70, v77, s3
  1b38: v_and_b32_e32 v76, 1, v76
  1b3c: v_mul_legacy_f32_e32 v75, v70, v75
  1b40: v_cmp_eq_u32_e64 s3, 1, v76
  1b48: v_cndmask_b32_e64 v82, v70, v75, s3
  1b50: s_cbranch_vccnz 51                                   ; -> L_1c20
  1b54: s_nop 0
  1b58: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1b60: s_add_i32 s30, s63, 60
  1b64: v_mov_b32_e32 v70, 1.0
  1b68: s_waitcnt lgkmcnt(0)
  1b6c: s_buffer_load_dword s3, s[16:19], s30
  1b74: s_mov_b32 s16, 0x1000000
  1b7c: s_waitcnt lgkmcnt(0)
  1b80: s_cmp_lt_u32 s3, s16
  1b84: s_cbranch_scc1 26                                    ; -> L_1bf0
  1b88: v_mov_b32_e32 v70, 1.0
  1b8c: s_mov_b32 s21, 0
L_1b90:
  1b90: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1b98: s_lshl_b32 s20, s21, 5
  1b9c: s_add_i32 s21, s21, 1
  1ba0: s_or_b32 s20, s20, 16
  1ba4: s_addk_i32 s20, 0x90
  1ba8: s_add_i32 s20, s63, s20
  1bac: s_waitcnt lgkmcnt(0)
  1bb0: s_buffer_load_dwordx4 s[16:19], s[16:19], s20
  1bb8: s_waitcnt lgkmcnt(0)
  1bbc: v_mul_legacy_f32_e64 v75, -v74, s17
  1bc4: v_fmac_f32_e64 v75, -v73, s16
  1bcc: s_lshr_b32 s16, s3, 24
  1bd0: s_cmp_ge_u32 s21, s16
  1bd4: v_fmac_f32_e64 v75, -v72, s18
  1bdc: v_add_f32_e64 v75, v75, s19 clamp
  1be4: v_mul_legacy_f32_e32 v75, v75, v75
  1be8: v_mul_legacy_f32_e32 v70, v75, v70
  1bec: s_cbranch_scc0 -24                                   ; -> L_1b90
L_1bf0:
  1bf0: s_add_u32 s30, s63, 24
  1bf4: v_sub_f32_e32 v76, 1.0, v70
  1bf8: s_buffer_load_dword s3, s[32:35], s30
  1c00: s_waitcnt lgkmcnt(0)
  1c04: v_lshrrev_b32_e64 v75, 27, s3
  1c0c: v_and_b32_e32 v75, 1, v75
  1c10: v_cmp_eq_u32_e32 vcc_lo, 1, v75
  1c14: v_cndmask_b32_e32 v70, v70, v76, vcc_lo
  1c18: v_mul_legacy_f32_e32 v82, v70, v82
  1c1c: s_nop 0
L_1c20:
  1c20: s_mov_b32 exec_lo, s12
  1c24: v_mov_b32_e32 v83, 0
  1c28: s_mov_b32 s48, exec_lo
  1c2c: v_mov_b32_e32 v95, v83
  1c30: v_mov_b32_e32 v91, v83
  1c34: v_mov_b32_e32 v75, v83
  1c38: v_mov_b32_e32 v90, v83
  1c3c: v_mov_b32_e32 v89, v83
  1c40: v_mov_b32_e32 v77, v83
  1c44: v_mov_b32_e32 v70, v83
  1c48: v_mov_b32_e32 v80, v83
  1c4c: v_mov_b32_e32 v78, v83
  1c50: v_mov_b32_e32 v76, v83
  1c54: v_mov_b32_e32 v86, v83
  1c58: v_mov_b32_e32 v85, v83
  1c5c: v_mov_b32_e32 v84, v83
  1c60: v_mov_b32_e32 v88, v83
  1c64: v_mov_b32_e32 v87, v83
  1c68: v_mov_b32_e32 v81, v83
  1c6c: v_mov_b32_e32 v96, v83
  1c70: v_cmpx_lg_f32_e32 0, v82
  1c74: s_cbranch_execz 0x802                                ; -> L_3c80
  1c78: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1c80: s_add_i32 s30, s63, 80
  1c88: s_movk_i32 s12, 0x1ff
  1c8c: v_mov_b32_e32 v70, 1.0
  1c90: s_waitcnt lgkmcnt(0)
  1c94: s_buffer_load_dwordx4 s[40:43], s[16:19], s30
  1c9c: s_waitcnt lgkmcnt(0)
  1ca0: s_and_b32 s3, s41, s12
  1ca4: s_cmp_eq_u32 s3, s12
  1ca8: s_cbranch_scc1 0x8f                                  ; -> L_1ee8
  1cac: s_nop 0
  1cb0: s_load_dwordx4 s[24:27], s[8:9], 0x1640
  1cb8: s_load_dwordx4 s[16:19], s[10:11], 96
  1cc0: s_lshl_b32 s30, s3, 3
  1cc4: v_cvt_i32_f32_e32 v75, v12
  1cc8: v_cvt_i32_f32_e32 v70, v11
  1ccc: s_mov_b32 s3, 0x41700000                             ; 0x41700000=15f
  1cd4: s_waitcnt lgkmcnt(0)
  1cd8: s_buffer_load_dwordx2 s[12:13], s[16:19], s30
  1ce0: s_load_dwordx8 s[16:23], s[8:9], 0xf20
  1ce8: s_waitcnt lgkmcnt(0)
  1cec: v_add_nc_u32_e32 v77, s13, v75
  1cf0: v_add_nc_u32_e32 v76, s12, v70
  1cf4: s_buffer_load_dword s13, s[24:27], 0x88
  1cfc: v_ashrrev_i32_e32 v78, 31, v77
  1d00: v_ashrrev_i32_e32 v80, 31, v76
  1d04: v_lshrrev_b32_e32 v78, 29, v78
  1d08: v_lshrrev_b32_e32 v80, 29, v80
  1d0c: v_add_nc_u32_e32 v77, v77, v78
  1d10: v_add_nc_u32_e32 v76, v76, v80
  1d14: v_ashrrev_i32_e32 v77, 3, v77
  1d18: v_ashrrev_i32_e32 v76, 3, v76
  1d1c: s_waitcnt lgkmcnt(0)
  1d20: s_and_b32 s12, 1, s13
  1d24: s_cmp_eq_u32 s12, 1
  1d28: image_load v76, [v76,v77], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1d34: s_cselect_b32 s3, s3, 0x437f0000                     ; 0x437f0000=255f
  1d3c: v_rcp_f32_e32 v77, s3
  1d40: s_mov_b32 s3, exec_lo
  1d44: s_waitcnt vmcnt(0)
  1d48: v_cvt_f32_u32_e32 v78, v76
  1d4c: v_mul_legacy_f32_e32 v77, v78, v77
  1d50: v_mov_b32_e32 v78, v77
  1d54: v_cmpx_lt_u32_e32 0xff, v76
  1d5c: s_cbranch_execz 94                                   ; -> L_1ed8
  1d60: s_load_dwordx4 s[16:19], s[8:9], 0x1640
  1d68: s_add_i32 s24, s12, 1
  1d6c: v_add_nc_u32_e32 v76, 0xffffff00, v76
  1d74: v_cvt_f32_ubyte0_e32 v78, s24
  1d78: s_lshl_b32 s13, s13, 2
  1d7c: v_and_b32_e32 v75, 7, v75
  1d80: s_and_b32 s13, s13, 4
  1d84: v_rcp_f32_e32 v78, v78
  1d88: s_xor_b32 s25, s13, 4
  1d8c: s_xor_b32 s13, s13, 7
  1d90: s_add_i32 s25, s25, 4
  1d94: v_mul_legacy_f32_e32 v78, 0x4f7ffffe, v78
  1d9c: s_waitcnt lgkmcnt(0)
  1da0: s_buffer_load_dword s16, s[16:19], 80
  1da8: s_waitcnt lgkmcnt(0)
  1dac: v_cvt_f32_u32_e32 v77, s16
  1db0: s_sub_i32 s18, 0, s16
  1db4: v_rcp_f32_e32 v77, v77
  1db8: v_mul_legacy_f32_e32 v77, 0x4f7ffffe, v77
  1dc0: v_cvt_u32_f32_e32 v77, v77
  1dc4: v_readfirstlane_b32 s17, v77
  1dc8: v_cvt_u32_f32_e32 v77, v78
  1dcc: s_mul_i32 s18, s18, s17
  1dd0: s_mul_hi_u32 s18, s17, s18
  1dd4: s_add_i32 s17, s17, s18
  1dd8: s_not_b32 s18, s12
  1ddc: v_mul_hi_u32 v78, v76, s17
  1de4: v_readfirstlane_b32 s17, v77
  1de8: s_mul_i32 s18, s18, s17
  1dec: v_mul_lo_u32 v77, v78, s16
  1df4: s_mul_hi_u32 s18, s17, s18
  1df8: v_add_nc_u32_e32 v81, 1, v78
  1dfc: s_add_i32 s17, s17, s18
  1e00: s_cmp_eq_u32 s12, 0
  1e04: v_mul_hi_u32 v80, v70, s17
  1e0c: v_sub_nc_u32_e32 v77, v76, v77
  1e10: v_cmp_le_u32_e32 vcc_lo, s16, v77
  1e14: v_subrev_nc_u32_e32 v84, s16, v77
  1e18: v_mul_lo_u32 v83, v80, s24
  1e20: v_cndmask_b32_e32 v78, v78, v81, vcc_lo
  1e24: v_cndmask_b32_e32 v77, v77, v84, vcc_lo
  1e28: v_add_nc_u32_e32 v84, 1, v80
  1e2c: v_add_nc_u32_e32 v81, 1, v78
  1e30: v_cmp_le_u32_e32 vcc_lo, s16, v77
  1e34: v_sub_nc_u32_e32 v83, v70, v83
  1e38: v_cndmask_b32_e32 v77, v78, v81, vcc_lo
  1e3c: v_cmp_le_u32_e32 vcc_lo, s24, v83
  1e40: v_subrev_nc_u32_e32 v78, s24, v83
  1e44: v_mul_lo_u32 v81, v77, s16
  1e4c: v_cndmask_b32_e32 v80, v80, v84, vcc_lo
  1e50: v_cndmask_b32_e32 v78, v83, v78, vcc_lo
  1e54: s_load_dwordx8 s[16:23], s[8:9], 0x1220
  1e5c: v_lshl_or_b32 v75, v77, 3, v75
  1e64: v_add_nc_u32_e32 v83, 1, v80
  1e68: v_cmp_le_u32_e32 vcc_lo, s24, v78
  1e6c: v_sub_nc_u32_e32 v76, v76, v81
  1e70: v_cndmask_b32_e32 v78, v80, v83, vcc_lo
  1e74: v_mul_lo_u32 v76, s25, v76
  1e7c: v_and_b32_e32 v78, s13, v78
  1e80: v_add_nc_u32_e32 v76, v78, v76
  1e84: s_waitcnt lgkmcnt(0)
  1e88: image_load v75, [v76,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1e94: s_cbranch_scc0 6                                     ; -> L_1eb0
  1e98: s_waitcnt vmcnt(0)
  1e9c: v_cvt_f32_u32_e32 v75, v75
  1ea0: v_mul_legacy_f32_e32 v77, 0x3b808081, v75            ; 0x3b808081=0.003921569f
  1ea8: v_mov_b32_e32 v78, v77
  1eac: s_branch 10                                          ; -> L_1ed8
L_1eb0:
  1eb0: s_waitcnt vmcnt(0)
  1eb4: v_and_b32_e32 v76, 15, v75
  1eb8: v_bfe_u32 v75, v75, 4, 4
  1ec0: v_cvt_f32_ubyte0_e32 v76, v76
  1ec4: v_cvt_f32_ubyte0_e32 v75, v75
  1ec8: v_mul_legacy_f32_e32 v78, 0x3d888889, v76            ; 0x3d888889=0.06666667f
  1ed0: v_mul_legacy_f32_e32 v77, 0x3d888889, v75            ; 0x3d888889=0.06666667f
L_1ed8:
  1ed8: s_mov_b32 exec_lo, s3
  1edc: v_and_b32_e32 v70, 1, v70
  1ee0: v_cmp_eq_u32_e32 vcc_lo, 1, v70
  1ee4: v_cndmask_b32_e32 v70, v78, v77, vcc_lo
L_1ee8:
  1ee8: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1ef0: s_add_i32 s30, s63, 96
  1ef8: v_add_f32_e32 v70, -1.0, v70
  1efc: v_mov_b32_e32 v83, 0
  1f00: v_mul_legacy_f32_e32 v70, 0x3b808081, v70            ; 0x3b808081=0.003921569f
  1f08: v_mov_b32_e32 v96, v83
  1f0c: v_mov_b32_e32 v95, v83
  1f10: v_mov_b32_e32 v91, v83
  1f14: v_mov_b32_e32 v90, v83
  1f18: v_mov_b32_e32 v89, v83
  1f1c: v_mov_b32_e32 v77, v83
  1f20: v_mov_b32_e32 v80, v83
  1f24: v_mov_b32_e32 v78, v83
  1f28: v_mov_b32_e32 v76, v83
  1f2c: v_mov_b32_e32 v86, v83
  1f30: v_mov_b32_e32 v85, v83
  1f34: v_mov_b32_e32 v84, v83
  1f38: s_waitcnt lgkmcnt(0)
  1f3c: s_buffer_load_dwordx2 s[12:13], s[16:19], s30
  1f44: v_mov_b32_e32 v88, v83
  1f48: v_mov_b32_e32 v87, v83
  1f4c: v_mov_b32_e32 v81, v83
  1f50: s_waitcnt lgkmcnt(0)
  1f54: v_cvt_f32_ubyte3_e32 v75, s12
  1f58: s_mov_b32 s12, exec_lo
  1f5c: v_fma_f32 v70, v70, v75, 1.0
  1f64: v_mov_b32_e32 v75, v83
  1f68: v_mul_legacy_f32_e32 v82, v70, v82
  1f6c: v_mov_b32_e32 v70, v83
  1f70: v_cmpx_lg_f32_e32 0, v82
  1f74: s_cbranch_execz 0x742                                ; -> L_3c80
  1f78: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1f80: s_add_i32 s30, s63, 48
  1f84: s_lshr_b32 s3, s40, 16
  1f88: v_mul_legacy_f32_e32 v81, s71, v74
  1f8c: v_cvt_f32_f16_e32 v76, s3
  1f90: v_cvt_f32_f16_e32 v109, s40
  1f94: v_mov_b32_e32 v95, v111
  1f98: v_cmp_ne_u32_e32 vcc_lo, 1, v71
  1f9c: v_fmac_f32_e32 v81, s70, v73
  1fa0: v_readfirstlane_b32 s29, v76
  1fa4: v_mul_legacy_f32_e32 v105, v111, v111
  1fa8: v_fmac_f32_e32 v81, s69, v72
  1fac: s_waitcnt lgkmcnt(0)
  1fb0: s_buffer_load_dwordx4 s[36:39], s[16:19], s30
  1fb8: s_mov_b32 s30, 0xffffff
  1fc0: s_waitcnt lgkmcnt(0)
  1fc4: s_and_b32 s75, s36, s30
  1fc8: s_cmp_lg_u32 s75, 0
  1fcc: s_cselect_b32 s72, exec_lo, 0
  1fd0: s_and_b32 s74, s7, s30
  1fd4: s_cmp_lg_u32 s74, 0
  1fd8: s_cselect_b32 s7, exec_lo, 0
  1fdc: s_or_b32 s22, 18, 0x40000
  1fe4: s_add_u32 s20, s63, 16
  1fe8: s_add_i32 s21, s63, 0x70
  1ff0: s_buffer_load_dword s20, s[32:35], s20
  1ff8: s_buffer_load_dwordx4 s[44:47], s[16:19], s21
  2000: s_waitcnt lgkmcnt(0)
  2004: s_bfe_u32 s17, s20, s22
  2008: s_lshr_b32 s3, s45, 16
  200c: s_lshr_b32 s16, s46, 16
  2010: v_cvt_f32_f16_e32 v77, s3
  2014: v_cvt_f32_f16_e32 v75, s46
  2018: v_cvt_f32_f16_e32 v70, s45
  201c: v_cvt_f32_f16_e32 v78, s16
  2020: v_cmp_eq_u32_e64 s3, 1, v71
  2028: v_readfirstlane_b32 s47, v77
  202c: v_readfirstlane_b32 s40, v75
  2030: v_readfirstlane_b32 s46, v70
  2034: v_readfirstlane_b32 s45, v78
  2038: v_cvt_f32_ubyte0_e32 v110, s17
  203c: s_cbranch_vccnz 18                                   ; -> L_2088
  2040: s_load_dwordx4 s[16:19], s[8:9], 0x300
  2048: s_waitcnt lgkmcnt(0)
  204c: s_buffer_load_dword s16, s[16:19], 0x7fc
  2054: s_waitcnt lgkmcnt(0)
  2058: s_lshr_b32 s17, s16, 16
  205c: v_cvt_f32_f16_e32 v70, s16
  2060: v_cvt_f32_f16_e32 v75, s17
  2064: v_mul_legacy_f32_e32 v75, v111, v75
  2068: v_add_f32_e32 v75, v70, v75
  206c: v_sqrt_f32_e32 v70, v69
  2070: v_max_f32_e64 v75, v75, v75 clamp
  2078: v_sub_f32_e32 v69, v69, v70
  207c: v_fmac_f32_e32 v70, v75, v69
  2080: v_mov_b32_e32 v69, v70
  2084: s_nop 0
L_2088:
  2088: s_add_u32 s30, s63, 12
  208c: v_mul_legacy_f32_e32 v91, v9, v68
  2090: s_buffer_load_dword s16, s[32:35], s30
  2098: v_mul_f32_e32 v69, v110, v69
  209c: s_andn2_b32 vcc_lo, exec_lo, s3
  20a0: v_cvt_f32_f16_e32 v108, s39
  20a4: v_fmac_f32_e32 v91, v7, v67
  20a8: v_fmac_f32_e32 v91, v8, v65
  20ac: s_waitcnt lgkmcnt(0)
  20b0: v_cvt_f32_f16_e32 v96, s16
  20b4: s_cbranch_vccnz 0x154                                ; -> L_2608
  20b8: s_buffer_load_dwordx8 s[16:23], s[32:35], s63
  20c0: v_cvt_f32_ubyte3_e32 v70, s4
  20c4: v_mul_legacy_f32_e32 v92, 0x3b808081, v70            ; 0x3b808081=0.003921569f
  20cc: v_mul_legacy_f32_e32 v75, s71, v92
  20d0: v_mul_legacy_f32_e32 v71, s70, v92
  20d4: v_mul_legacy_f32_e32 v70, s69, v92
  20d8: v_sqrt_f32_e64 v76, |v91|
  20e0: s_mov_b32 s36, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  20e8: v_cmp_gt_f32_e32 vcc_lo, 0, v91
  20ec: v_fma_f32 v74, -s71, -v81, -v74
  20f4: v_fma_f32 v73, -s70, -v81, -v73
  20fc: v_cvt_f32_f16_e32 v88, s43
  2100: v_mul_legacy_f32_e32 v77, v96, v66
  2104: v_mul_legacy_f32_e32 v74, v74, v74
  2108: s_waitcnt lgkmcnt(0)
  210c: v_add_f32_e32 v87, s17, v75
  2110: v_sub_f32_e32 v95, v87, v24
  2114: v_add_f32_e32 v86, s16, v71
  2118: v_add_f32_e32 v85, s18, v70
  211c: v_sub_f32_e32 v90, v86, v23
  2120: v_mul_legacy_f32_e32 v70, v95, v95
  2124: v_sub_f32_e32 v79, v85, v25
  2128: s_load_dwordx4 s[16:19], s[8:9], 0x140
  2130: s_load_dwordx8 s[24:31], s[8:9], 0xc80
  2138: v_fmac_f32_e32 v70, v90, v90
  213c: v_cndmask_b32_e64 v76, v76, -v76, vcc_lo
  2144: v_fma_f32 v72, -s69, -v81, -v72
  214c: v_fmac_f32_e32 v74, v73, v73
  2150: v_fma_f32 v77, -v77, v77, 1.0 clamp
  2158: v_fmac_f32_e32 v70, v79, v79
  215c: v_fma_f32 v76, v76, 0.5, 0.5
  2164: v_cvt_f32_f16_e32 v80, s5
  2168: v_fmac_f32_e32 v74, v72, v72
  216c: v_add_f32_e32 v71, v105, v70
  2170: v_mul_legacy_f32_e32 v77, v77, v77
  2174: v_rsq_f32_e32 v70, v70
  2178: v_sub_f32_e64 v96, -v81, v92
  2180: v_rcp_f32_e32 v71, v71
  2184: v_sqrt_f32_e32 v74, v74
  2188: v_mul_legacy_f32_e32 v71, v105, v71
  218c: v_rsq_f32_e32 v75, v71
  2190: v_mul_legacy_f32_e32 v71, s42, v71
  2194: v_fma_f32 v75, v75, s36, 0xbc257eb5 clamp            ; 0xbc257eb5=-0.01010101f
  21a0: v_sqrt_f32_e32 v75, v75
  21a4: s_waitcnt lgkmcnt(0)
  21a8: image_sample_lz v[83:84], [v76,v75], s[24:31], s[52:55] dmask:0x3 dim:SQ_RSRC_IMG_2D
  21b4: v_nop
  21b8: s_lshl_b32 s25, s78, 3
  21bc: s_lshr_b32 s24, s43, 16
  21c0: s_buffer_load_dword s16, s[16:19], s25
  21c8: v_cvt_f32_f16_e32 v78, s24
  21cc: v_sub_f32_e64 v78, -v81, v78
  21d4: v_mul_legacy_f32_e32 v76, s71, v68
  21d8: s_lshr_b32 s17, s5, 16
  21dc: v_cvt_f32_f16_e32 v91, s17
  21e0: v_max_f32_e32 v75, 0, v78
  21e4: v_fma_f32 v73, s70, -v67, -v76
  21ec: v_cvt_f32_f16_e32 v78, s23
  21f0: v_subrev_f32_e32 v89, v91, v80
  21f4: v_mul_legacy_f32_e64 v75, v75, v88 clamp
  21fc: v_fmac_f32_e64 v73, -s69, v65 clamp
  2204: v_cvt_f32_f16_sdwa v80, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  220c: v_mul_legacy_f32_e32 v72, v75, v75
  2210: s_waitcnt lgkmcnt(0)
  2214: v_cmp_le_f32_e64 vcc_lo, -v81, s16
  221c: v_fma_f32 v73, v73, v78, v80 clamp
  2224: v_fma_f32 v75, v75, -2.0, 0x40400000                 ; 0x40400000=3f
  2230: v_mul_legacy_f32_e32 v72, v89, v72
  2234: v_fma_f32 v78, v108, v66, s38 clamp
  223c: v_cndmask_b32_e64 v76, 0, 1.0, vcc_lo
  2244: v_fma_f32 v80, -v73, v73, 0x40400000                 ; 0x40400000=3f
  2250: v_subrev_f32_e32 v81, v85, v25
  2254: v_fma_f32 v72, v72, v75, v91
  225c: v_mul_legacy_f32_e32 v75, v73, v73
  2260: v_mul_legacy_f32_e32 v76, v76, v82
  2264: v_fmac_f32_e64 v80, -v73, v73
  226c: v_subrev_f32_e32 v91, v87, v24
  2270: v_mul_legacy_f32_e64 v72, v72, v74 clamp
  2278: v_mul_legacy_f32_e32 v74, v75, v75
  227c: v_mul_legacy_f32_e32 v76, v77, v76
  2280: v_fma_f32 v77, v73, -v73, v73
  2288: v_subrev_f32_e32 v82, v86, v23
  228c: v_mul_legacy_f32_e32 v75, v76, v78
  2290: v_fmac_f32_e32 v77, v74, v80
  2294: v_fma_f32 v74, v72, -2.0, 0x40400000                 ; 0x40400000=3f
  22a0: v_mul_legacy_f32_e32 v72, v72, v72
  22a4: v_mov_b32_e32 v76, v68
  22a8: v_mul_legacy_f32_e32 v73, v75, v73
  22ac: v_mov_b32_e32 v75, v67
  22b0: v_fma_f32 v72, -v72, v74, 1.0
  22b8: v_mul_legacy_f32_e32 v74, v79, v70
  22bc: v_mul_legacy_f32_e32 v73, v73, v77
  22c0: v_mul_legacy_f32_e32 v80, v73, v72
  22c4: v_mul_legacy_f32_e32 v73, v95, v70
  22c8: v_mul_legacy_f32_e32 v72, v90, v70
  22cc: v_mul_legacy_f32_e32 v77, v71, v80
  22d0: v_mov_b32_e32 v71, v65
  22d4: s_waitcnt vmcnt(0)
  22d8: v_mul_legacy_f32_e32 v78, v77, v84
  22dc: v_mul_legacy_f32_e32 v70, v77, v83
  22e0: s_and_saveexec_b32 s3, s1
  22e4: s_cbranch_execz 52                                   ; -> L_23b8
  22e8: v_mul_legacy_f32_e32 v71, s71, v35
  22ec: s_mov_b32 s5, 0x3f8ccccd                             ; 0x3f8ccccd=1.1f
  22f4: v_fmac_f32_e32 v71, s70, v36
  22f8: v_fmac_f32_e32 v71, s69, v37
  22fc: v_fma_f32 v71, v71, s5, 0x3e4ccccd clamp             ; 0x3e4ccccd=0.2f
  2308: s_mov_b32 s5, exec_lo
  230c: v_add_f32_e32 v71, 0x3a83126f, v71                   ; 0x3a83126f=0.001f
  2314: v_fma_f32 v76, s71, -v71, v35
  231c: v_fma_f32 v75, s70, -v71, v36
  2324: v_fma_f32 v71, s69, -v71, v37
  232c: v_mul_legacy_f32_e32 v83, s71, v76
  2330: v_fmac_f32_e32 v83, s70, v75
  2334: v_fmac_f32_e32 v83, s69, v71
  2338: v_rcp_f32_e32 v83, v83
  233c: v_mul_legacy_f32_e32 v83, v96, v83
  2340: v_fma_f32 v76, v76, v83, v91
  2348: v_fma_f32 v75, v75, v83, v82
  2350: v_fma_f32 v71, v71, v83, v81
  2358: v_mul_legacy_f32_e32 v83, v76, v76
  235c: v_fmac_f32_e32 v83, v75, v75
  2360: v_fmac_f32_e32 v83, v71, v71
  2364: v_rsq_f32_e32 v83, v83
  2368: v_mul_legacy_f32_e64 v85, v111, v83 clamp
  2370: v_fma_f32 v84, v76, v85, v95
  2378: v_fma_f32 v83, v75, v85, v90
  2380: v_fma_f32 v85, v71, v85, v79
  2388: v_mov_b32_e32 v71, v65
  238c: v_mov_b32_e32 v76, v68
  2390: v_mul_legacy_f32_e32 v86, v84, v84
  2394: v_mov_b32_e32 v75, v67
  2398: v_fmac_f32_e32 v86, v83, v83
  239c: v_fmac_f32_e32 v86, v85, v85
  23a0: v_cmpx_lt_f32_e32 0x38d1b717, v86                    ; 0x38d1b717=0.0001f
  23a8: v_rsq_f32_e32 v71, v86
  23ac: v_mul_legacy_f32_e32 v75, v71, v83
  23b0: v_mul_legacy_f32_e32 v76, v71, v84
  23b4: v_mul_legacy_f32_e32 v71, v71, v85
L_23b8:
  23b8: s_mov_b32 exec_lo, s3
  23bc: v_mul_legacy_f32_e32 v83, s71, v20
  23c0: v_mul_legacy_f32_e32 v86, s71, v95
  23c4: v_mov_b32_e32 v89, 1.0
  23c8: s_andn2_b32 vcc_lo, exec_lo, s72
  23cc: v_fmac_f32_e32 v83, s70, v18
  23d0: v_fmac_f32_e32 v86, s70, v90
  23d4: v_mov_b32_e32 v88, v89
  23d8: v_fmac_f32_e64 v83, v19, s69 clamp
  23e0: v_fmac_f32_e32 v86, s69, v79
  23e4: v_add_f32_e32 v83, 0x3a83126f, v83                   ; 0x3a83126f=0.001f
  23ec: v_fma_f32 v85, s71, -v83, v20
  23f4: v_fma_f32 v84, s70, -v83, v18
  23fc: v_fma_f32 v83, s69, -v83, v19
  2404: v_mul_legacy_f32_e32 v87, s71, v85
  2408: v_fmac_f32_e32 v87, s70, v84
  240c: v_fmac_f32_e32 v87, s69, v83
  2410: v_rcp_f32_e32 v87, v87
  2414: v_mul_legacy_f32_e32 v86, v86, v87
  2418: v_fmac_f32_e32 v91, v85, v86
  241c: v_fmac_f32_e32 v81, v83, v86
  2420: v_fmac_f32_e32 v82, v84, v86
  2424: v_mul_legacy_f32_e32 v83, v91, v91
  2428: v_fmac_f32_e32 v83, v82, v82
  242c: v_fmac_f32_e32 v83, v81, v81
  2430: v_rsq_f32_e32 v83, v83
  2434: v_mul_legacy_f32_e64 v83, v111, v83 clamp
  243c: v_fma_f32 v85, v83, v91, v95
  2444: v_fma_f32 v84, v83, v82, v90
  244c: v_fma_f32 v86, v83, v81, v79
  2454: v_mul_legacy_f32_e32 v83, v85, v85
  2458: v_fmac_f32_e32 v83, v84, v84
  245c: v_fmac_f32_e32 v83, v86, v86
  2460: v_add_f32_e32 v83, 0x358637bd, v83                   ; 0x358637bd=1e-06f
  2468: v_rsq_f32_e32 v83, v83
  246c: v_mul_legacy_f32_e32 v87, v83, v83
  2470: v_mul_legacy_f32_e32 v84, v84, v83
  2474: v_mul_legacy_f32_e32 v85, v85, v83
  2478: v_mul_legacy_f32_e32 v86, v86, v83
  247c: v_mul_legacy_f32_e32 v80, v87, v80
  2480: v_mov_b32_e32 v87, v89
  2484: s_cbranch_vccnz 40                                   ; -> L_2528
  2488: v_mul_legacy_f32_e32 v87, s71, v68
  248c: v_mul_legacy_f32_e32 v88, s67, v68
  2490: v_mul_legacy_f32_e32 v68, s64, v68
  2494: s_lshr_b32 s3, s50, 16
  2498: s_lshr_b32 s16, s44, 16
  249c: v_fmac_f32_e32 v87, s70, v67
  24a0: v_cvt_f32_f16_e32 v94, s3
  24a4: v_fmac_f32_e32 v88, s66, v67
  24a8: v_fmac_f32_e32 v68, s51, v67
  24ac: v_fmac_f32_e32 v87, s69, v65
  24b0: s_lshl_b32 s3, s75, 5
  24b4: v_cvt_f32_f16_e32 v89, s16
  24b8: v_fmac_f32_e32 v88, s65, v65
  24bc: v_fmac_f32_e32 v68, s49, v65
  24c0: v_mul_legacy_f32_e32 v67, v94, v87
  24c4: s_load_dwordx8 s[16:23], s[14:15], s3
  24cc: v_cvt_f32_f16_e32 v93, s50
  24d0: v_mul_legacy_f32_e32 v88, v93, v88
  24d4: v_rcp_f32_e32 v67, v67
  24d8: v_mul_legacy_f32_e32 v68, v93, v68
  24dc: v_cvt_f32_f16_e32 v92, s44
  24e0: v_mul_legacy_f32_e32 v92, 0.5, v92
  24e4: v_mul_legacy_f32_e32 v89, 0.5, v89
  24e8: s_movk_i32 s24, 0x1b6
  24ec: v_mul_legacy_f32_e32 v87, v88, v67
  24f0: v_mul_legacy_f32_e32 v67, v68, v67
  24f4: s_mov_b32 s25, 0xc00000
  24fc: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2504: s_mov_b32 s27, 0
  2508: v_fma_f32 v68, v92, v87, 0.5
  2510: v_fma_f32 v67, -v89, v67, 0.5
  2518: s_waitcnt lgkmcnt(0)
  251c: image_sample_lz v[87:89], [v68,v67], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_2528:
  2528: v_mov_b32_e32 v94, 1.0
  252c: s_andn2_b32 vcc_lo, exec_lo, s7
  2530: v_mov_b32_e32 v93, v94
  2534: v_mov_b32_e32 v92, v94
  2538: v_mov_b32_e32 v99, v94
  253c: v_mov_b32_e32 v98, v94
  2540: v_mov_b32_e32 v97, v94
  2544: s_cbranch_vccnz 0x4fa                                ; -> L_3930
  2548: v_mul_legacy_f32_e32 v67, s67, v95
  254c: v_mul_legacy_f32_e32 v68, s64, v95
  2550: s_lshl_b32 s3, s74, 5
  2554: v_add_f32_e32 v92, 1.0, v96
  2558: s_load_dwordx8 s[16:23], s[14:15], s3
  2560: v_fma_f32 v67, -v90, s66, -v67
  2568: v_fma_f32 v68, -v90, s51, -v68
  2570: v_mul_legacy_f32_e64 v93, v96, v109 clamp
  2578: v_rcp_f32_e32 v90, v92
  257c: s_movk_i32 s24, 0x92
  2580: v_fmac_f32_e64 v67, -v79, s65
  2588: v_fmac_f32_e64 v68, -v79, s49
  2590: v_mul_legacy_f32_e32 v92, v110, v93
  2594: s_mov_b32 s25, 0xc00000
  259c: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  25a4: v_mul_legacy_f32_e32 v67, s46, v67
  25a8: v_mul_legacy_f32_e32 v68, s47, v68
  25ac: s_mov_b32 s27, 0
  25b0: v_fma_f32 v67, v67, v90, s40
  25b8: v_fma_f32 v68, -v68, v90, s45
  25c0: s_waitcnt lgkmcnt(0)
  25c4: image_sample_l v[97:99], [v67,v68,v92], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  25d0: v_mul_legacy_f32_e32 v67, s67, v91
  25d4: v_mul_legacy_f32_e32 v68, s64, v91
  25d8: v_fmac_f32_e32 v67, s66, v82
  25dc: v_fmac_f32_e32 v68, s51, v82
  25e0: v_fmac_f32_e32 v67, s65, v81
  25e4: v_fmac_f32_e32 v68, s49, v81
  25e8: v_fma_f32 v67, v67, s46, s40
  25f0: v_fma_f32 v68, -v68, s47, s45
  25f8: image_sample_l v[92:94], [v67,v68,v69], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2604: s_branch 0x4ca                                       ; -> L_3930
L_2608:
  2608: v_cmp_ne_u32_e32 vcc_lo, 0, v71
  260c: s_cbranch_vccz 0x178                                 ; -> L_2bf0
  2610: v_cmp_ne_u32_e32 vcc_lo, 2, v71
  2614: s_cbranch_vccnz 0x266                                ; -> L_2fb0
  2618: s_buffer_load_dwordx4 s[16:19], s[32:35], s63
  2620: v_mul_legacy_f32_e64 v71, s28, 0.5
  2628: v_mul_legacy_f32_e64 v98, s28, s70
  2630: v_mul_legacy_f32_e64 v97, s28, s71
  2638: v_mul_legacy_f32_e32 v73, s71, v71
  263c: v_mul_legacy_f32_e32 v66, s70, v71
  2640: v_mul_legacy_f32_e32 v70, v98, v98
  2644: v_mul_legacy_f32_e32 v72, v97, v97
  2648: v_mul_legacy_f32_e32 v71, s69, v71
  264c: v_mul_legacy_f32_e64 v94, s28, s69
  2654: v_mul_legacy_f32_e32 v74, v94, v94
  2658: v_add_f32_e32 v70, v72, v70
  265c: s_mov_b32 s24, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  2664: s_mov_b32 s27, 0
  2668: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2670: s_mov_b32 s25, 0xc00000
  2678: v_add_f32_e32 v72, v74, v70
  267c: s_waitcnt lgkmcnt(0)
  2680: v_sub_f32_e32 v80, s17, v73
  2684: v_sub_f32_e32 v87, s16, v66
  2688: v_subrev_f32_e32 v66, v80, v24
  268c: v_sub_f32_e32 v88, s18, v71
  2690: v_subrev_f32_e32 v71, v87, v23
  2694: v_mul_legacy_f32_e32 v66, v97, v66
  2698: v_subrev_f32_e32 v70, v88, v25
  269c: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  26a4: v_sub_f32_e32 v81, v80, v24
  26a8: v_fmac_f32_e32 v66, v98, v71
  26ac: v_rcp_f32_e32 v71, v72
  26b0: v_sub_f32_e32 v90, v88, v25
  26b4: v_mul_legacy_f32_e64 v93, s28, s28
  26bc: v_mul_legacy_f32_e32 v91, v97, v81
  26c0: v_fmac_f32_e32 v66, v94, v70
  26c4: v_mul_legacy_f32_e64 v66, v66, v71 clamp
  26cc: v_fma_f32 v85, v66, v97, v80
  26d4: v_fma_f32 v86, v66, v98, v87
  26dc: v_fma_f32 v84, v66, v94, v88
  26e4: v_sub_f32_e32 v75, v85, v24
  26e8: v_sub_f32_e32 v76, v86, v23
  26ec: v_sub_f32_e32 v83, v84, v25
  26f0: v_mul_legacy_f32_e32 v66, v75, v75
  26f4: v_fmac_f32_e32 v66, v76, v76
  26f8: v_fmac_f32_e32 v66, v83, v83
  26fc: v_rsq_f32_e32 v70, v66
  2700: v_fma_f32 v80, v66, v108, s38 clamp
  2708: v_rcp_f32_e32 v71, v66
  270c: v_mul_legacy_f32_e32 v73, v75, v70
  2710: v_mul_legacy_f32_e32 v72, v76, v70
  2714: v_mul_legacy_f32_e32 v74, v83, v70
  2718: v_mul_legacy_f32_e32 v77, v9, v73
  271c: v_mul_legacy_f32_e32 v78, v105, v71
  2720: v_fmac_f32_e32 v77, v7, v72
  2724: v_rsq_f32_e32 v70, v78
  2728: v_fmac_f32_e32 v77, v8, v74
  272c: v_sqrt_f32_e64 v71, |v77|
  2734: v_fma_f32 v70, v70, s24, 0xbc257eb5 clamp            ; 0xbc257eb5=-0.01010101f
  2740: v_cmp_gt_f32_e32 vcc_lo, 0, v77
  2744: s_movk_i32 s24, 0x92
  2748: v_mul_legacy_f32_e32 v77, v96, v66
  274c: v_sqrt_f32_e32 v70, v70
  2750: v_fma_f32 v77, -v77, v77, 1.0 clamp
  2758: v_cndmask_b32_e64 v71, v71, -v71, vcc_lo
  2760: v_mul_legacy_f32_e32 v77, v77, v77
  2764: v_fma_f32 v71, v71, 0.5, 0.5
  276c: v_mul_legacy_f32_e32 v77, v77, v82
  2770: s_waitcnt lgkmcnt(0)
  2774: image_sample_lz v[70:71], [v71,v70], s[16:23], s[24:27] dmask:0x3 dim:SQ_RSRC_IMG_2D
  2780: v_sub_f32_e32 v82, v87, v23
  2784: v_mul_legacy_f32_e32 v80, v77, v80
  2788: v_mul_legacy_f32_e32 v77, s42, v78
  278c: v_fmac_f32_e32 v91, v98, v82
  2790: v_mul_legacy_f32_e32 v77, v77, v80
  2794: v_fmac_f32_e32 v91, v94, v90
  2798: s_waitcnt vmcnt(0)
  279c: v_mul_legacy_f32_e32 v78, v77, v71
  27a0: v_mul_legacy_f32_e32 v70, v77, v70
  27a4: s_and_saveexec_b32 s17, s1
  27a8: s_cbranch_execz 55                                   ; -> L_2888
  27ac: s_nop 0
  27b0: v_mul_legacy_f32_e64 v67, -v35, v97
  27b8: v_mul_legacy_f32_e64 v68, v81, -v35
  27c0: v_fmac_f32_e64 v67, -v36, v98
  27c8: v_fmac_f32_e64 v68, v82, -v36
  27d0: v_fmac_f32_e64 v67, -v37, v94
  27d8: v_fmac_f32_e64 v68, v90, -v37
  27e0: v_fma_f32 v71, -v67, v67, v93
  27e8: v_fma_f32 v67, v67, v68, -v91
  27f0: v_rcp_f32_e32 v71, v71
  27f4: v_mul_legacy_f32_e64 v67, v67, v71 clamp
  27fc: v_fma_f32 v68, v97, v67, v81
  2804: v_fma_f32 v71, v98, v67, v82
  280c: v_fma_f32 v88, v94, v67, v90
  2814: v_mul_legacy_f32_e64 v87, -v35, v68
  281c: v_fmac_f32_e64 v87, -v36, v71
  2824: v_fmac_f32_e64 v87, -v37, v88
  282c: v_fma_f32 v67, v87, -v35, -v68
  2834: v_fma_f32 v89, v87, -v36, -v71
  283c: v_fma_f32 v87, v87, -v37, -v88
  2844: v_mul_legacy_f32_e32 v92, v67, v67
  2848: v_fmac_f32_e32 v92, v89, v89
  284c: v_fmac_f32_e32 v92, v87, v87
  2850: v_rsq_f32_e32 v92, v92
  2854: v_mul_legacy_f32_e64 v92, v92, v111 clamp
  285c: v_fmac_f32_e32 v68, v92, v67
  2860: v_fmac_f32_e32 v71, v92, v89
  2864: v_fmac_f32_e32 v88, v92, v87
  2868: v_mov_b32_e32 v92, v93
  286c: v_mul_legacy_f32_e32 v67, v68, v68
  2870: v_fmac_f32_e32 v67, v71, v71
  2874: v_fmac_f32_e32 v67, v88, v88
  2878: v_rsq_f32_e32 v87, v67
  287c: v_mul_legacy_f32_e32 v67, v71, v87
  2880: v_mul_legacy_f32_e32 v68, v68, v87
  2884: v_mul_legacy_f32_e32 v71, v88, v87
L_2888:
  2888: s_andn2_b32 exec_lo, s17, exec_lo
  288c: s_nop 0
  2890: v_mov_b32_e32 v71, v65
  2894: v_mov_b32_e32 v92, v93
  2898: s_mov_b32 exec_lo, s17
  289c: s_buffer_load_dwordx4 s[16:19], s[32:35], s63
  28a4: v_cvt_f32_ubyte3_e32 v93, s36
  28a8: v_mul_legacy_f32_e32 v93, 0x3b808081, v93            ; 0x3b808081=0.003921569f
  28b0: v_mov_b32_e32 v89, 1.0
  28b4: s_andn2_b32 vcc_lo, exec_lo, s72
  28b8: v_mov_b32_e32 v88, v89
  28bc: v_mov_b32_e32 v87, v89
  28c0: s_waitcnt lgkmcnt(0)
  28c4: v_sub_f32_e32 v85, s17, v85
  28c8: v_sub_f32_e32 v86, s16, v86
  28cc: v_sub_f32_e32 v84, s18, v84
  28d0: v_fmac_f32_e32 v75, v93, v85
  28d4: v_fmac_f32_e32 v76, v93, v86
  28d8: v_fmac_f32_e32 v83, v93, v84
  28dc: v_sub_f32_e32 v85, v74, v19
  28e0: v_mul_legacy_f32_e32 v95, s67, v75
  28e4: v_mul_legacy_f32_e32 v84, s64, v75
  28e8: v_mul_legacy_f32_e32 v100, s71, v75
  28ec: v_mov_b32_e32 v75, v67
  28f0: v_sub_f32_e32 v67, v72, v18
  28f4: v_fmac_f32_e32 v95, s66, v76
  28f8: v_fmac_f32_e32 v84, s51, v76
  28fc: v_fmac_f32_e32 v100, s70, v76
  2900: v_mov_b32_e32 v76, v68
  2904: v_mul_legacy_f32_e32 v68, v62, v62
  2908: v_fmac_f32_e32 v95, s65, v83
  290c: v_fma_f32 v96, -s49, v83, -v84
  2914: v_fmac_f32_e32 v100, s69, v83
  2918: v_sub_f32_e32 v83, v73, v20
  291c: v_fma_f32 v67, v67, v68, v18
  2924: v_fma_f32 v83, v83, v68, v20
  292c: v_fma_f32 v68, v85, v68, v19
  2934: v_mul_legacy_f32_e32 v84, v97, v83
  2938: v_mul_legacy_f32_e32 v86, v83, v81
  293c: v_fmac_f32_e32 v84, v98, v67
  2940: v_fmac_f32_e32 v86, v67, v82
  2944: v_fmac_f32_e32 v84, v94, v68
  2948: v_fmac_f32_e32 v86, v68, v90
  294c: v_fmac_f32_e64 v92, -v84, v84
  2954: v_fma_f32 v84, v84, v86, -v91
  295c: v_rcp_f32_e32 v85, v92
  2960: v_mul_legacy_f32_e64 v84, v84, v85 clamp
  2968: v_fmac_f32_e32 v81, v97, v84
  296c: v_fmac_f32_e32 v82, v98, v84
  2970: v_fmac_f32_e32 v90, v94, v84
  2974: v_mul_legacy_f32_e32 v85, v81, v83
  2978: v_fmac_f32_e32 v85, v82, v67
  297c: v_fmac_f32_e32 v85, v90, v68
  2980: v_fma_f32 v92, v85, v83, -v81
  2988: v_fma_f32 v93, v85, v67, -v82
  2990: v_fma_f32 v94, v85, v68, -v90
  2998: v_mul_legacy_f32_e32 v83, v92, v92
  299c: v_fmac_f32_e32 v83, v93, v93
  29a0: v_fmac_f32_e32 v83, v94, v94
  29a4: v_add_f32_e32 v67, 0x38d1b717, v83                   ; 0x38d1b717=0.0001f
  29ac: v_rsq_f32_e32 v67, v67
  29b0: v_mul_legacy_f32_e64 v97, v67, v111 clamp
  29b8: v_fma_f32 v68, v97, v92, v81
  29c0: v_fma_f32 v67, v97, v93, v82
  29c8: v_fma_f32 v91, v97, v94, v90
  29d0: v_mul_legacy_f32_e32 v101, v97, v93
  29d4: v_mul_legacy_f32_e32 v102, v97, v92
  29d8: v_mul_legacy_f32_e32 v83, v68, v68
  29dc: v_mul_legacy_f32_e32 v103, v97, v94
  29e0: v_fmac_f32_e32 v83, v67, v67
  29e4: v_fmac_f32_e32 v83, v91, v91
  29e8: v_add_f32_e32 v83, 0x38d1b717, v83                   ; 0x38d1b717=0.0001f
  29f0: v_rsq_f32_e32 v83, v83
  29f4: v_mul_legacy_f32_e32 v84, v83, v83
  29f8: v_mul_legacy_f32_e32 v85, v68, v83
  29fc: v_mul_legacy_f32_e32 v86, v91, v83
  2a00: v_mul_legacy_f32_e32 v80, v84, v80
  2a04: v_mul_legacy_f32_e32 v84, v67, v83
  2a08: s_cbranch_vccnz 29                                   ; -> L_2a80
  2a0c: s_nop 0
  2a10: s_lshl_b32 s3, s75, 5
  2a14: v_cubema_f32 v87, v95, v96, v100
  2a1c: s_load_dwordx8 s[16:23], s[14:15], s3
  2a24: v_mov_b32_e32 v88, 0x3fc00000                        ; 0x3fc00000=1.5f
  2a2c: v_cubesc_f32 v89, v95, v96, v100
  2a34: v_cubetc_f32 v92, v95, v96, v100
  2a3c: v_rcp_f32_e64 v87, |v87|
  2a44: s_movk_i32 s24, 0x92
  2a48: s_mov_b32 s25, 0xc00000
  2a50: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2a58: s_mov_b32 s27, 0
  2a5c: v_mad_f32 v89, v89, v87, v88
  2a64: v_mac_f32_e32 v88, v92, v87
  2a68: v_cubeid_f32 v87, v95, v96, v100
  2a70: s_waitcnt lgkmcnt(0)
  2a74: image_sample_lz v[87:89], [v89,v88,v87], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_2a80:
  2a80: v_mov_b32_e32 v94, 1.0
  2a84: s_andn2_b32 vcc_lo, exec_lo, s7
  2a88: v_mov_b32_e32 v93, v94
  2a8c: v_mov_b32_e32 v92, v94
  2a90: v_mov_b32_e32 v99, v94
  2a94: v_mov_b32_e32 v98, v94
  2a98: v_mov_b32_e32 v97, v94
  2a9c: s_cbranch_vccnz 0x3a4                                ; -> L_3930
  2aa0: s_lshl_b32 s3, s74, 5
  2aa4: v_cubesc_f32 v92, v95, v96, v100
  2aac: v_cubetc_f32 v93, v95, v96, v100
  2ab4: v_cubeid_f32 v94, v95, v96, v100
  2abc: v_cubema_f32 v95, v95, v96, v100
  2ac4: s_load_dwordx8 s[16:23], s[14:15], s3
  2acc: v_mov_b32_e32 v104, 0x3fc00000                       ; 0x3fc00000=1.5f
  2ad4: v_fmac_f32_e64 v68, -v102, v79
  2adc: s_mov_b32 s24, 0
  2ae0: v_rcp_f32_e64 v95, |v95|
  2ae8: s_mov_b32 s25, 0xc00000
  2af0: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2af8: s_mov_b32 s27, 0
  2afc: v_mul_legacy_f32_e32 v96, 0x42200000, v111           ; 0x42200000=40f
  2b04: v_fmac_f32_e64 v67, -v101, v79
  2b0c: v_mul_legacy_f32_e32 v68, v68, v83
  2b10: v_fmac_f32_e64 v91, -v103, v79
  2b18: s_buffer_load_dwordx4 s[28:31], s[32:35], s63
  2b20: v_mad_f32 v92, v92, v95, v104
  2b28: v_mad_f32 v93, v93, v95, v104
  2b30: v_mul_legacy_f32_e32 v67, v67, v83
  2b34: v_mul_legacy_f32_e32 v79, v91, v83
  2b38: s_waitcnt lgkmcnt(0)
  2b3c: image_sample_l v[97:99], [v92,v93,v94,v96], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2b48: v_mul_legacy_f32_e32 v92, v81, v81
  2b4c: v_mul_legacy_f32_e32 v81, v68, v81
  2b50: v_fmac_f32_e32 v92, v82, v82
  2b54: v_fmac_f32_e32 v81, v67, v82
  2b58: v_fmac_f32_e32 v92, v90, v90
  2b5c: v_fmac_f32_e32 v81, v79, v90
  2b60: v_subrev_f32_e32 v90, s28, v23
  2b64: v_sub_f32_e32 v82, v105, v92
  2b68: v_fmac_f32_e32 v82, v81, v81
  2b6c: v_sqrt_f32_e32 v82, v82
  2b70: v_sub_f32_e32 v81, v81, v82
  2b74: v_subrev_f32_e32 v82, s29, v24
  2b78: v_fmac_f32_e32 v90, v81, v67
  2b7c: v_fmac_f32_e32 v82, v81, v68
  2b80: v_subrev_f32_e32 v67, s30, v25
  2b84: v_mul_legacy_f32_e32 v68, s67, v82
  2b88: v_fmac_f32_e32 v67, v81, v79
  2b8c: v_mul_legacy_f32_e32 v79, s64, v82
  2b90: v_mul_legacy_f32_e32 v81, s71, v82
  2b94: v_fmac_f32_e32 v68, s66, v90
  2b98: v_fmac_f32_e32 v79, s51, v90
  2b9c: v_fmac_f32_e32 v81, s70, v90
  2ba0: v_fmac_f32_e32 v68, s65, v67
  2ba4: v_fmac_f32_e32 v79, s49, v67
  2ba8: v_fmac_f32_e32 v81, s69, v67
  2bac: v_cubema_f32 v90, -v68, v79, -v81
  2bb4: v_cubetc_f32 v67, -v68, v79, -v81
  2bbc: v_cubesc_f32 v82, -v68, v79, -v81
  2bc4: v_cubeid_f32 v68, -v68, v79, -v81
  2bcc: v_rcp_f32_e64 v90, |v90|
  2bd4: v_mad_f32 v79, v82, v90, v104
  2bdc: v_mac_f32_e32 v104, v67, v90
  2be0: image_sample_l v[92:94], [v79,v104,v68,v69], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2bec: s_branch 0x350                                       ; -> L_3930
L_2bf0:
  2bf0: v_rcp_f32_e32 v70, v66
  2bf4: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  2bfc: s_mov_b32 s3, 0x3c257eb5                             ; 0x3c257eb5=0.01010101f
  2c04: v_cmp_gt_f32_e32 vcc_lo, 0, v91
  2c08: s_mov_b32 s27, 0
  2c0c: v_sqrt_f32_e64 v75, |v91|
  2c14: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2c1c: s_mov_b32 s25, 0xc00000
  2c24: s_movk_i32 s24, 0x92
  2c28: v_mov_b32_e32 v76, v68
  2c2c: v_mul_legacy_f32_e32 v70, v105, v70
  2c30: v_rsq_f32_e32 v71, v70
  2c34: v_cndmask_b32_e64 v75, v75, -v75, vcc_lo
  2c3c: v_mul_legacy_f32_e32 v70, s42, v70
  2c40: v_fma_f32 v75, v75, 0.5, 0.5
  2c48: v_fma_f32 v71, v71, s3, 0xbc257eb5 clamp             ; 0xbc257eb5=-0.01010101f
  2c54: v_sqrt_f32_e32 v71, v71
  2c58: s_waitcnt lgkmcnt(0)
  2c5c: image_sample_lz v[83:84], [v75,v71], s[16:23], s[24:27] dmask:0x3 dim:SQ_RSRC_IMG_2D
  2c68: v_mul_legacy_f32_e32 v71, v96, v66
  2c6c: v_fma_f32 v75, v108, v66, s38 clamp
  2c74: v_fma_f32 v71, -v71, v71, 1.0 clamp
  2c7c: v_mul_legacy_f32_e32 v71, v71, v71
  2c80: v_mul_legacy_f32_e32 v71, v71, v82
  2c84: v_mul_legacy_f32_e32 v80, v71, v75
  2c88: v_mov_b32_e32 v75, v67
  2c8c: v_mov_b32_e32 v71, v65
  2c90: v_mul_legacy_f32_e32 v77, v70, v80
  2c94: s_waitcnt vmcnt(0)
  2c98: v_mul_legacy_f32_e32 v78, v77, v84
  2c9c: v_mul_legacy_f32_e32 v70, v77, v83
  2ca0: s_and_saveexec_b32 s3, s1
  2ca4: s_cbranch_execz 32                                   ; -> L_2d28
  2ca8: v_mul_legacy_f32_e64 v71, -v35, v74
  2cb0: v_fmac_f32_e64 v71, -v36, v73
  2cb8: v_fmac_f32_e64 v71, -v37, v72
  2cc0: v_fma_f32 v75, v71, -v35, -v74
  2cc8: v_fma_f32 v76, v71, -v36, -v73
  2cd0: v_fma_f32 v71, v71, -v37, -v72
  2cd8: v_mul_legacy_f32_e32 v81, v75, v75
  2cdc: v_fmac_f32_e32 v81, v76, v76
  2ce0: v_fmac_f32_e32 v81, v71, v71
  2ce4: v_rsq_f32_e32 v81, v81
  2ce8: v_mul_legacy_f32_e64 v81, v81, v111 clamp
  2cf0: v_fma_f32 v82, v81, v75, v74
  2cf8: v_fma_f32 v75, v81, v76, v73
  2d00: v_fma_f32 v71, v81, v71, v72
  2d08: v_mul_legacy_f32_e32 v76, v82, v82
  2d0c: v_fmac_f32_e32 v76, v75, v75
  2d10: v_fmac_f32_e32 v76, v71, v71
  2d14: v_rsq_f32_e32 v81, v76
  2d18: v_mul_legacy_f32_e32 v75, v75, v81
  2d1c: v_mul_legacy_f32_e32 v76, v82, v81
  2d20: v_mul_legacy_f32_e32 v71, v71, v81
  2d24: s_nop 0
L_2d28:
  2d28: s_mov_b32 exec_lo, s3
  2d2c: v_mul_legacy_f32_e32 v81, v74, v20
  2d30: v_mul_legacy_f32_e32 v90, s71, v68
  2d34: v_mov_b32_e32 v89, 1.0
  2d38: s_andn2_b32 vcc_lo, exec_lo, s72
  2d3c: v_fmac_f32_e32 v81, v73, v18
  2d40: v_fmac_f32_e32 v90, s70, v67
  2d44: v_mov_b32_e32 v88, v89
  2d48: v_mov_b32_e32 v87, v89
  2d4c: v_fmac_f32_e32 v81, v72, v19
  2d50: v_fmac_f32_e32 v90, s69, v65
  2d54: v_fma_f32 v83, v81, v20, -v74
  2d5c: v_fma_f32 v82, v81, v18, -v73
  2d64: v_fma_f32 v81, v81, v19, -v72
  2d6c: v_mul_legacy_f32_e32 v84, v83, v83
  2d70: v_fmac_f32_e32 v84, v82, v82
  2d74: v_fmac_f32_e32 v84, v81, v81
  2d78: v_rsq_f32_e32 v84, v84
  2d7c: v_mul_legacy_f32_e64 v84, v84, v111 clamp
  2d84: v_fma_f32 v85, v84, v83, v74
  2d8c: v_fma_f32 v82, v84, v82, v73
  2d94: v_fma_f32 v81, v84, v81, v72
  2d9c: v_mul_legacy_f32_e32 v83, v85, v85
  2da0: v_fmac_f32_e32 v83, v82, v82
  2da4: v_fmac_f32_e32 v83, v81, v81
  2da8: v_rsq_f32_e32 v83, v83
  2dac: v_mul_legacy_f32_e32 v86, v81, v83
  2db0: v_mul_legacy_f32_e32 v81, v83, v83
  2db4: v_mul_legacy_f32_e32 v84, v82, v83
  2db8: v_mul_legacy_f32_e32 v82, s64, v68
  2dbc: v_mul_legacy_f32_e32 v85, v85, v83
  2dc0: v_mul_legacy_f32_e32 v80, v81, v80
  2dc4: v_mul_legacy_f32_e32 v81, s67, v68
  2dc8: v_fmac_f32_e32 v82, s51, v67
  2dcc: v_fmac_f32_e32 v81, s66, v67
  2dd0: v_fma_f32 v82, -s49, v65, -v82
  2dd8: v_fmac_f32_e32 v81, s65, v65
  2ddc: s_cbranch_vccnz 28                                   ; -> L_2e50
  2de0: s_lshl_b32 s3, s75, 5
  2de4: v_cubema_f32 v87, v81, v82, v90
  2dec: s_load_dwordx8 s[16:23], s[14:15], s3
  2df4: v_cubesc_f32 v88, v81, v82, v90
  2dfc: v_mov_b32_e32 v89, 0x3fc00000                        ; 0x3fc00000=1.5f
  2e04: v_cubetc_f32 v91, v81, v82, v90
  2e0c: v_rcp_f32_e64 v87, |v87|
  2e14: v_cubeid_f32 v92, v81, v82, v90
  2e1c: s_movk_i32 s24, 0x92
  2e20: s_mov_b32 s25, 0xc00000
  2e28: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2e30: s_mov_b32 s27, 0
  2e34: v_mad_f32 v88, v88, v87, v89
  2e3c: v_mac_f32_e32 v89, v91, v87
  2e40: s_waitcnt lgkmcnt(0)
  2e44: image_sample_lz v[87:89], [v88,v89,v92], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_2e50:
  2e50: v_mov_b32_e32 v94, 1.0
  2e54: s_andn2_b32 vcc_lo, exec_lo, s7
  2e58: v_mov_b32_e32 v93, v94
  2e5c: v_mov_b32_e32 v92, v94
  2e60: v_mov_b32_e32 v99, v94
  2e64: v_mov_b32_e32 v98, v94
  2e68: v_mov_b32_e32 v97, v94
  2e6c: s_cbranch_vccnz 0x2ac                                ; -> L_3920
  2e70: s_lshl_b32 s3, s74, 5
  2e74: v_cubema_f32 v95, v81, v82, v90
  2e7c: s_load_dwordx8 s[16:23], s[14:15], s3
  2e84: v_cubetc_f32 v91, v81, v82, v90
  2e8c: v_cubeid_f32 v92, v81, v82, v90
  2e94: v_cubesc_f32 v81, v81, v82, v90
  2e9c: v_rcp_f32_e64 v82, |v95|
  2ea4: v_mov_b32_e32 v93, 0x3fc00000                        ; 0x3fc00000=1.5f
  2eac: v_mul_legacy_f32_e32 v96, 0x42200000, v111           ; 0x42200000=40f
  2eb4: s_mov_b32 s24, 0
  2eb8: s_mov_b32 s25, 0xc00000
  2ec0: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2ec8: s_mov_b32 s27, 0
  2ecc: v_mov_b32_e32 v90, v96
  2ed0: v_sub_f32_e32 v90, v65, v86
  2ed4: v_sub_f32_e32 v94, v105, v66
  2ed8: v_mad_f32 v81, v81, v82, v93
  2ee0: v_mad_f32 v82, v91, v82, v93
  2ee8: s_waitcnt lgkmcnt(0)
  2eec: image_sample_l v[97:99], [v81,v82,v92,v96], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2ef8: v_sub_f32_e32 v81, v68, v85
  2efc: v_sub_f32_e32 v82, v67, v84
  2f00: v_fma_f32 v81, v81, v79, v85
  2f08: v_fma_f32 v82, v82, v79, v84
  2f10: v_fma_f32 v79, v90, v79, v86
  2f18: v_mul_legacy_f32_e32 v90, v81, v74
  2f1c: v_fmac_f32_e32 v90, v82, v73
  2f20: v_fmac_f32_e32 v90, v79, v72
  2f24: v_fmac_f32_e32 v94, v90, v90
  2f28: v_sqrt_f32_e32 v91, v94
  2f2c: v_sub_f32_e32 v90, v90, v91
  2f30: v_fma_f32 v74, v90, v81, -v74
  2f38: v_fma_f32 v72, v90, v79, -v72
  2f40: v_fma_f32 v73, v90, v82, -v73
  2f48: v_mul_legacy_f32_e32 v81, s64, v74
  2f4c: v_mul_legacy_f32_e32 v79, s67, v74
  2f50: v_mul_legacy_f32_e32 v74, s71, v74
  2f54: v_fmac_f32_e32 v81, s51, v73
  2f58: v_fmac_f32_e32 v79, s66, v73
  2f5c: v_fmac_f32_e32 v74, s70, v73
  2f60: v_fmac_f32_e32 v81, s49, v72
  2f64: v_fmac_f32_e32 v79, s65, v72
  2f68: v_fmac_f32_e32 v74, s69, v72
  2f6c: v_cubema_f32 v72, -v79, v81, -v74
  2f74: v_cubetc_f32 v73, -v79, v81, -v74
  2f7c: v_cubesc_f32 v82, -v79, v81, -v74
  2f84: v_cubeid_f32 v74, -v79, v81, -v74
  2f8c: v_rcp_f32_e64 v72, |v72|
  2f94: v_mad_f32 v82, v82, v72, v93
  2f9c: v_mac_f32_e32 v93, v73, v72
  2fa0: image_sample_l v[92:94], [v82,v93,v74,v69], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2fac: s_branch 0x25c                                       ; -> L_3920
L_2fb0:
  2fb0: v_mov_b32_e32 v94, 1.0
  2fb4: v_mov_b32_e32 v80, 0
  2fb8: v_mov_b32_e32 v71, v65
  2fbc: v_mov_b32_e32 v76, v68
  2fc0: v_mov_b32_e32 v75, v67
  2fc4: v_mov_b32_e32 v86, v65
  2fc8: v_mov_b32_e32 v78, v80
  2fcc: v_mov_b32_e32 v70, v80
  2fd0: v_mov_b32_e32 v85, v68
  2fd4: v_mov_b32_e32 v84, v67
  2fd8: v_mov_b32_e32 v93, v94
  2fdc: v_mov_b32_e32 v92, v94
  2fe0: v_mov_b32_e32 v99, v94
  2fe4: v_mov_b32_e32 v98, v94
  2fe8: v_mov_b32_e32 v97, v94
  2fec: v_mov_b32_e32 v89, v94
  2ff0: v_mov_b32_e32 v88, v94
  2ff4: v_mov_b32_e32 v87, v94
  2ff8: v_mov_b32_e32 v83, v94
  2ffc: v_mov_b32_e32 v77, v80
  3000: s_mov_b32 s5, exec_lo
  3004: v_cmpx_gt_f32_e32 0x80000000, v81                    ; 0x80000000=-0f
  300c: s_cbranch_execz 0x242                                ; -> L_3918
  3010: s_buffer_load_dwordx8 s[16:23], s[32:35], s63
  3018: v_sub_f32_e64 v79, 0, s28
  3020: v_sub_f32_e32 v78, 0, v111
  3024: s_lshr_b32 s3, s50, 16
  3028: v_mul_legacy_f32_e32 v70, v96, v66
  302c: v_cvt_f32_f16_e32 v96, s3
  3030: v_mov_b32_e32 v86, s28
  3034: v_mov_b32_e32 v85, 0x40400000                        ; 0x40400000=3f
  303c: v_cvt_f32_f16_e32 v99, s50
  3040: v_fma_f32 v70, -v70, v70, 1.0 clamp
  3048: v_mul_legacy_f32_e64 v100, s65, s28
  3050: v_mov_b32_e32 v71, v65
  3054: v_mov_b32_e32 v76, v68
  3058: v_mov_b32_e32 v75, v67
  305c: s_waitcnt lgkmcnt(0)
  3060: v_subrev_f32_e32 v83, s17, v24
  3064: v_readfirstlane_b32 s17, v79
  3068: v_mul_legacy_f32_e32 v79, s64, v74
  306c: v_subrev_f32_e32 v80, s16, v23
  3070: v_readfirstlane_b32 s16, v78
  3074: v_mul_legacy_f32_e32 v78, s67, v74
  3078: v_cvt_f32_f16_sdwa v98, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  3080: v_fma_f32 v79, -v73, s51, -v79
  3088: v_cvt_f32_f16_e32 v97, s23
  308c: v_fma_f32 v90, -v73, s66, -v78
  3094: v_fmac_f32_e64 v79, -v72, s49
  309c: v_subrev_f32_e32 v84, s18, v25
  30a0: v_fmac_f32_e64 v90, -v72, s65
  30a8: v_cmp_le_f32_e64 s3, 0, v79
  30b0: v_fma_f32 v87, -v79, s64, -v74
  30b8: v_fma_f32 v88, -v79, s51, -v73
  30c0: v_cmp_le_f32_e32 vcc_lo, 0, v90
  30c4: v_fma_f32 v77, -v90, s67, -v74
  30cc: v_cndmask_b32_e64 v92, s16, v95, s3
  30d4: v_fma_f32 v78, -v90, s66, -v73
  30dc: v_fma_f32 v93, -v79, s49, -v72
  30e4: v_cndmask_b32_e32 v86, s17, v86, vcc_lo
  30e8: v_fma_f32 v89, -v90, s65, -v72
  30f0: v_fmac_f32_e64 v77, -v92, s64
  30f8: v_fmac_f32_e64 v78, -v92, s51
  3100: v_mul_legacy_f32_e32 v95, s51, v111
  3104: v_fmac_f32_e64 v87, -v86, s67
  310c: v_fmac_f32_e64 v88, -v86, s66
  3114: v_fmac_f32_e64 v93, -v86, s65
  311c: v_mul_legacy_f32_e32 v86, v77, v77
  3120: v_fmac_f32_e64 v89, -v92, s49
  3128: v_mul_legacy_f32_e32 v94, v87, v87
  312c: v_fmac_f32_e32 v86, v78, v78
  3130: v_fmac_f32_e32 v94, v88, v88
  3134: v_fmac_f32_e32 v86, v89, v89
  3138: v_fmac_f32_e32 v94, v93, v93
  313c: v_rsq_f32_e32 v86, v86
  3140: v_rsq_f32_e32 v92, v94
  3144: v_mul_legacy_f32_e32 v94, s49, v111
  3148: v_mul_legacy_f32_e32 v77, v86, v77
  314c: v_mul_legacy_f32_e32 v78, v86, v78
  3150: v_mul_legacy_f32_e32 v86, v86, v89
  3154: v_mul_legacy_f32_e32 v89, s64, v111
  3158: v_mul_legacy_f32_e32 v77, s64, v77
  315c: v_mul_legacy_f32_e32 v87, v92, v87
  3160: v_mul_legacy_f32_e32 v88, v92, v88
  3164: v_mul_legacy_f32_e32 v92, v92, v93
  3168: v_subrev_f32_e32 v93, v94, v72
  316c: v_fmac_f32_e32 v77, s51, v78
  3170: v_mul_legacy_f32_e32 v87, s67, v87
  3174: v_subrev_f32_e32 v78, v95, v73
  3178: v_fmac_f32_e32 v77, s49, v86
  317c: v_fmac_f32_e32 v87, s66, v88
  3180: v_cndmask_b32_e64 v77, v77, -v77, s3
  3188: v_fmac_f32_e32 v87, s65, v92
  318c: v_mul_legacy_f32_e64 v92, s67, s28
  3194: s_mov_b32 s3, 0x3c9f7a3d                             ; 0x3c9f7a3d=0.01946747f
  319c: v_fma_f32 v77, v77, v97, v98 clamp
  31a4: v_cndmask_b32_e64 v86, v87, -v87, vcc_lo
  31ac: v_mul_legacy_f32_e64 v87, s66, s28
  31b4: v_subrev_f32_e32 v101, v87, v95
  31b8: v_mac_f32_e32 v85, -2.0, v77
  31bc: v_mul_f32_e32 v70, v70, v77
  31c0: v_add_f32_e32 v77, v95, v73
  31c4: v_fma_f32 v86, v86, v99, v96 clamp
  31cc: v_subrev_f32_e32 v78, v87, v78
  31d0: v_subrev_f32_e32 v98, v92, v89
  31d4: v_add_f32_e32 v77, v87, v77
  31d8: v_subrev_f32_e32 v87, v89, v74
  31dc: v_mul_f32_e32 v70, v70, v86
  31e0: v_fma_f32 v88, v86, -2.0, 0x40400000                 ; 0x40400000=3f
  31ec: v_add_f32_e32 v96, v98, v74
  31f0: v_subrev_f32_e32 v98, v98, v74
  31f4: v_subrev_f32_e32 v86, v92, v87
  31f8: v_add_f32_e32 v87, v89, v74
  31fc: v_subrev_f32_e32 v95, v100, v94
  3200: v_mul_legacy_f32_e32 v97, v96, v96
  3204: v_mul_legacy_f32_e32 v99, v98, v98
  3208: v_add_f32_e32 v87, v92, v87
  320c: v_subrev_f32_e32 v92, v100, v93
  3210: v_add_f32_e32 v93, v94, v72
  3214: v_add_f32_e32 v94, v95, v72
  3218: v_mul_legacy_f32_e32 v89, v87, v87
  321c: v_subrev_f32_e32 v95, v95, v72
  3220: v_add_f32_e32 v93, v100, v93
  3224: v_subrev_f32_e32 v100, v101, v73
  3228: v_mul_f32_e32 v70, v70, v70
  322c: v_fmac_f32_e32 v89, v77, v77
  3230: v_fmac_f32_e32 v99, v100, v100
  3234: v_fmac_f32_e32 v89, v93, v93
  3238: v_fmac_f32_e32 v99, v95, v95
  323c: v_rsq_f32_e32 v89, v89
  3240: v_rsq_f32_e32 v99, v99
  3244: v_mul_legacy_f32_e32 v93, v89, v93
  3248: v_mul_legacy_f32_e32 v77, v89, v77
  324c: v_mul_legacy_f32_e32 v87, v89, v87
  3250: v_add_f32_e32 v89, v101, v73
  3254: v_mul_legacy_f32_e32 v95, v99, v95
  3258: v_mul_legacy_f32_e32 v98, v99, v98
  325c: v_fmac_f32_e32 v97, v89, v89
  3260: v_mul_legacy_f32_e32 v102, v95, v77
  3264: v_fmac_f32_e32 v97, v94, v94
  3268: v_rsq_f32_e32 v97, v97
  326c: v_mul_legacy_f32_e32 v94, v97, v94
  3270: v_mul_legacy_f32_e32 v89, v97, v89
  3274: v_mul_legacy_f32_e32 v96, v97, v96
  3278: v_mul_legacy_f32_e32 v97, v99, v100
  327c: v_mul_legacy_f32_e32 v104, v87, v94
  3280: v_mul_legacy_f32_e32 v101, v93, v89
  3284: v_mul_legacy_f32_e32 v100, v77, v96
  3288: v_mul_legacy_f32_e32 v103, v97, v87
  328c: v_fma_f32 v104, v93, v96, -v104
  3294: v_fma_f32 v99, v87, v89, -v100
  329c: v_fma_f32 v100, v77, v94, -v101
  32a4: v_fma_f32 v101, v97, v93, -v102
  32ac: v_fma_f32 v102, v98, v77, -v103
  32b4: v_mul_legacy_f32_e32 v103, v98, v93
  32b8: v_fma_f32 v103, v95, v87, -v103
  32c0: v_mul_legacy_f32_e32 v87, v9, v87
  32c4: v_fmac_f32_e32 v87, v7, v77
  32c8: v_mul_legacy_f32_e32 v77, v86, v86
  32cc: v_fmac_f32_e32 v87, v8, v93
  32d0: v_fmac_f32_e32 v77, v78, v78
  32d4: v_fmac_f32_e32 v77, v92, v92
  32d8: v_rsq_f32_e32 v77, v77
  32dc: v_mul_legacy_f32_e32 v92, v77, v92
  32e0: v_mul_legacy_f32_e32 v78, v77, v78
  32e4: v_mul_legacy_f32_e32 v77, v77, v86
  32e8: v_mul_legacy_f32_e32 v93, v97, v92
  32ec: v_mul_legacy_f32_e32 v106, v98, v78
  32f0: v_mul_legacy_f32_e32 v105, v96, v92
  32f4: v_mul_legacy_f32_e32 v107, v94, v78
  32f8: v_fma_f32 v86, v95, v78, -v93
  3300: v_fma_f32 v93, v97, v77, -v106
  3308: v_mul_legacy_f32_e32 v106, v95, v77
  330c: v_fma_f32 v105, v94, v77, -v105
  3314: v_fma_f32 v107, v89, v92, -v107
  331c: v_fma_f32 v106, v98, v92, -v106
  3324: v_mul_legacy_f32_e32 v98, v9, v98
  3328: v_fmac_f32_e32 v98, v7, v97
  332c: v_fmac_f32_e32 v98, v8, v95
  3330: v_mul_legacy_f32_e32 v95, v89, v77
  3334: v_mul_legacy_f32_e32 v77, v9, v77
  3338: v_fma_f32 v95, v96, v78, -v95
  3340: v_mul_legacy_f32_e32 v96, v9, v96
  3344: v_fmac_f32_e32 v77, v7, v78
  3348: v_fmac_f32_e32 v96, v7, v89
  334c: v_fmac_f32_e32 v77, v8, v92
  3350: v_fmac_f32_e32 v96, v8, v94
  3354: v_max_f32_e64 v78, v77, v77 clamp
  335c: v_max_f32_e64 v77, -v77, -v77 clamp
  3364: v_max_f32_e64 v89, v96, v96 clamp
  336c: v_add_f32_e32 v78, v89, v78
  3370: v_max_f32_e64 v89, -v96, -v96 clamp
  3378: v_add_f32_e32 v77, v89, v77
  337c: v_mul_legacy_f32_e32 v89, v107, v107
  3380: v_fmac_f32_e32 v89, v105, v105
  3384: v_fmac_f32_e32 v89, v95, v95
  3388: v_rsq_f32_e32 v89, v89
  338c: v_mul_legacy_f32_e32 v92, v89, v107
  3390: v_mul_legacy_f32_e32 v94, v89, v105
  3394: v_mul_legacy_f32_e32 v89, v89, v95
  3398: v_mul_legacy_f32_e32 v95, v100, v100
  339c: v_fmac_f32_e32 v95, v104, v104
  33a0: v_fmac_f32_e32 v95, v99, v99
  33a4: v_rsq_f32_e32 v95, v95
  33a8: v_mul_legacy_f32_e32 v96, v95, v100
  33ac: v_mul_legacy_f32_e32 v97, v95, v104
  33b0: v_mul_legacy_f32_e32 v95, v95, v99
  33b4: v_mul_legacy_f32_e32 v99, v101, v101
  33b8: v_mul_legacy_f32_e32 v100, v92, v96
  33bc: v_fmac_f32_e32 v99, v103, v103
  33c0: v_fmac_f32_e32 v100, v94, v97
  33c4: v_fmac_f32_e32 v99, v102, v102
  33c8: v_fmac_f32_e32 v100, v89, v95
  33cc: v_rsq_f32_e32 v99, v99
  33d0: v_mul_legacy_f32_e32 v101, v99, v101
  33d4: v_mul_legacy_f32_e32 v103, v99, v103
  33d8: v_mul_legacy_f32_e32 v99, v99, v102
  33dc: v_mul_legacy_f32_e32 v96, v96, v101
  33e0: v_fmac_f32_e32 v96, v97, v103
  33e4: v_max_f32_e64 v97, v87, v87 clamp
  33ec: v_max_f32_e64 v87, -v87, -v87 clamp
  33f4: v_fmac_f32_e32 v96, v95, v99
  33f8: v_fma_f32 v95, 0xbb8edf71, |v100|, s3                ; 0xbb8edf71=-0.004360132f
  3404: v_add_f32_e32 v77, v77, v87
  3408: v_add_f32_e32 v78, v78, v97
  340c: v_max_f32_e64 v97, v98, v98 clamp
  3414: v_fma_f32 v87, v95, |v100|, 0xbd38da84               ; 0xbd38da84=-0.04513027f
  3420: v_max_f32_e64 v95, -v98, -v98 clamp
  3428: v_add_f32_e32 v78, v78, v97
  342c: v_fma_f32 v87, v87, |v100|, 0x3db42b3c               ; 0x3db42b3c=0.08797309f
  3438: v_add_f32_e32 v95, v77, v95
  343c: v_fma_f32 v77, v87, |v100|, 0xbe5bae85               ; 0xbe5bae85=-0.2145329f
  3448: v_mul_legacy_f32_e32 v87, v86, v86
  344c: v_fma_f32 v77, v77, |v100|, 0x3fc90fdb               ; 0x3fc90fdb=1.570796f
  3458: v_fmac_f32_e32 v87, v106, v106
  345c: v_fmac_f32_e32 v87, v93, v93
  3460: v_rsq_f32_e32 v87, v87
  3464: v_mul_legacy_f32_e32 v86, v87, v86
  3468: v_mul_legacy_f32_e32 v97, v87, v106
  346c: v_mul_legacy_f32_e32 v87, v87, v93
  3470: v_mul_legacy_f32_e32 v98, v101, v86
  3474: v_mul_legacy_f32_e32 v86, v86, v92
  3478: v_fma_f32 v92, 0xbb8edf71, |v96|, s3                 ; 0xbb8edf71=-0.004360132f
  3484: v_fmac_f32_e32 v98, v103, v97
  3488: v_fmac_f32_e32 v86, v97, v94
  348c: v_fma_f32 v92, v92, |v96|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  3498: v_fmac_f32_e32 v98, v99, v87
  349c: v_fmac_f32_e32 v86, v87, v89
  34a0: v_fma_f32 v89, v92, |v96|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  34ac: v_fma_f32 v93, 0xbb8edf71, |v98|, s3                 ; 0xbb8edf71=-0.004360132f
  34b8: v_fma_f32 v92, 0xbb8edf71, |v86|, s3                 ; 0xbb8edf71=-0.004360132f
  34c4: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v86             ; 0x80000000=-0f
  34cc: v_fma_f32 v89, v89, |v96|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  34d8: v_fma_f32 v87, v93, |v98|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  34e4: v_fma_f32 v92, v92, |v86|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  34f0: v_sub_f32_e64 v93, 1.0, |v86|
  34f8: v_fma_f32 v89, v89, |v96|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  3504: v_fma_f32 v87, v87, |v98|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  3510: v_fma_f32 v92, v92, |v86|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  351c: v_sqrt_f32_e32 v93, v93
  3520: v_fma_f32 v87, v87, |v98|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  352c: v_fma_f32 v92, v92, |v86|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  3538: v_fma_f32 v87, v87, |v98|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  3544: v_fma_f32 v92, v92, |v86|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  3550: v_mul_legacy_f32_e32 v94, v92, v93
  3554: v_fma_f32 v92, -v92, v93, 0x40490fdb                 ; 0x40490fdb=3.141593f
  3560: v_cndmask_b32_e32 v86, v92, v94, vcc_lo
  3564: v_sub_f32_e64 v92, 1.0, |v100|
  356c: v_sub_f32_e64 v94, 1.0, |v96|
  3574: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v100            ; 0x80000000=-0f
  357c: v_sqrt_f32_e32 v92, v92
  3580: v_mul_legacy_f32_e32 v93, v77, v92
  3584: v_fma_f32 v77, -v77, v92, 0x40490fdb                 ; 0x40490fdb=3.141593f
  3590: v_sqrt_f32_e32 v92, v94
  3594: v_fma_f32 v94, v108, v66, s38 clamp
  359c: v_cndmask_b32_e32 v77, v77, v93, vcc_lo
  35a0: v_sub_f32_e64 v93, 1.0, |v98|
  35a8: v_mul_legacy_f32_e32 v82, v94, v82
  35ac: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v96             ; 0x80000000=-0f
  35b4: v_add_f32_e32 v77, 0xc0c90fdb, v77                   ; 0xc0c90fdb=-6.283185f
  35bc: v_sqrt_f32_e32 v93, v93
  35c0: v_mul_legacy_f32_e32 v82, v82, v85
  35c4: v_mul_legacy_f32_e32 v85, v89, v92
  35c8: v_mul_legacy_f32_e32 v82, v82, v88
  35cc: v_fma_f32 v88, -v89, v92, 0x40490fdb                 ; 0x40490fdb=3.141593f
  35d8: v_mul_legacy_f32_e32 v82, v82, v70
  35dc: v_cndmask_b32_e32 v85, v88, v85, vcc_lo
  35e0: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v98             ; 0x80000000=-0f
  35e8: v_mul_legacy_f32_e32 v70, s42, v82
  35ec: v_add_f32_e32 v77, v77, v85
  35f0: v_mul_legacy_f32_e32 v85, v87, v93
  35f4: v_fma_f32 v87, -v87, v93, 0x40490fdb                 ; 0x40490fdb=3.141593f
  3600: v_cndmask_b32_e32 v85, v87, v85, vcc_lo
  3604: v_add_f32_e32 v77, v77, v85
  3608: v_add_f32_e32 v77, v77, v86
  360c: v_max_f32_e32 v77, 0, v77
  3610: v_mul_legacy_f32_e32 v77, v70, v77
  3614: v_max_f32_e64 v70, v91, v91 clamp
  361c: v_fmac_f32_e32 v78, 4.0, v70
  3620: v_mul_legacy_f32_e32 v70, 0x3d22f983, v77            ; 0x3d22f983=0.03978873f
  3628: v_mul_legacy_f32_e32 v70, v70, v78
  362c: v_mul_legacy_f32_e32 v78, 0x3da2f983, v77            ; 0x3da2f983=0.07957747f
  3634: v_mul_legacy_f32_e32 v78, v78, v95
  3638: s_and_saveexec_b32 s3, s1
  363c: s_cbranch_execz 54                                   ; -> L_3718
  3640: v_mul_legacy_f32_e32 v71, s71, v35
  3644: s_mov_b32 s18, 0x3f8ccccd                            ; 0x3f8ccccd=1.1f
  364c: v_fmac_f32_e32 v71, s70, v36
  3650: v_fmac_f32_e32 v71, s69, v37
  3654: v_fma_f32 v71, v71, s18, 0x3e4ccccd clamp            ; 0x3e4ccccd=0.2f
  3660: v_add_f32_e32 v71, 0x3a83126f, v71                   ; 0x3a83126f=0.001f
  3668: v_fma_f32 v75, s71, -v71, v35
  3670: v_fma_f32 v76, s70, -v71, v36
  3678: v_fma_f32 v71, s69, -v71, v37
  3680: v_mul_legacy_f32_e32 v85, s71, v75
  3684: v_fmac_f32_e32 v85, s70, v76
  3688: v_fmac_f32_e32 v85, s69, v71
  368c: v_rcp_f32_e32 v85, v85
  3690: v_mul_legacy_f32_e32 v85, v81, v85
  3694: v_fma_f32 v75, v75, v85, v83
  369c: v_fma_f32 v76, v76, v85, v80
  36a4: v_fma_f32 v71, v71, v85, v84
  36ac: v_mul_legacy_f32_e32 v86, s64, v75
  36b0: v_mul_legacy_f32_e32 v75, s67, v75
  36b4: v_fmac_f32_e32 v86, s51, v76
  36b8: v_fmac_f32_e32 v75, s66, v76
  36bc: v_fmac_f32_e32 v86, s49, v71
  36c0: v_fmac_f32_e32 v75, s65, v71
  36c4: v_med3_f32 v71, v86, s16, v111
  36cc: v_med3_f32 v75, v75, s17, s28
  36d4: v_fma_f32 v76, s64, v71, v74
  36dc: v_fma_f32 v85, s51, v71, v73
  36e4: v_fma_f32 v71, s49, v71, v72
  36ec: v_fmac_f32_e32 v76, s67, v75
  36f0: v_fmac_f32_e32 v85, s66, v75
  36f4: v_fmac_f32_e32 v71, s65, v75
  36f8: v_mul_legacy_f32_e32 v86, v76, v76
  36fc: v_fmac_f32_e32 v86, v85, v85
  3700: v_fmac_f32_e32 v86, v71, v71
  3704: v_rsq_f32_e32 v86, v86
  3708: v_mul_legacy_f32_e32 v75, v85, v86
  370c: v_mul_legacy_f32_e32 v76, v76, v86
  3710: v_mul_legacy_f32_e32 v71, v71, v86
  3714: s_nop 0
L_3718:
  3718: s_mov_b32 exec_lo, s3
  371c: v_mul_legacy_f32_e32 v85, s71, v20
  3720: v_mov_b32_e32 v89, 1.0
  3724: s_andn2_b32 vcc_lo, exec_lo, s72
  3728: v_fmac_f32_e32 v85, s70, v18
  372c: v_fmac_f32_e64 v85, v19, s69 clamp
  3734: v_add_f32_e32 v85, 0x3a83126f, v85                   ; 0x3a83126f=0.001f
  373c: v_fma_f32 v87, s71, -v85, v20
  3744: v_fma_f32 v86, s70, -v85, v18
  374c: v_fma_f32 v85, s69, -v85, v19
  3754: v_mul_legacy_f32_e32 v88, s71, v87
  3758: v_fmac_f32_e32 v88, s70, v86
  375c: v_fmac_f32_e32 v88, s69, v85
  3760: v_rcp_f32_e32 v88, v88
  3764: v_mul_legacy_f32_e32 v88, v81, v88
  3768: v_fmac_f32_e32 v83, v87, v88
  376c: v_fmac_f32_e32 v80, v86, v88
  3770: v_fmac_f32_e32 v84, v85, v88
  3774: v_mov_b32_e32 v88, v89
  3778: v_mov_b32_e32 v87, v89
  377c: v_mul_legacy_f32_e32 v91, s64, v83
  3780: v_mul_legacy_f32_e32 v95, s67, v83
  3784: v_fmac_f32_e32 v91, s51, v80
  3788: v_fmac_f32_e32 v95, s66, v80
  378c: v_fmac_f32_e32 v91, s49, v84
  3790: v_fmac_f32_e32 v95, s65, v84
  3794: v_med3_f32 v80, v91, s16, v111
  379c: v_med3_f32 v83, v95, s17, s28
  37a4: v_fmac_f32_e32 v74, s64, v80
  37a8: v_fmac_f32_e32 v73, s51, v80
  37ac: v_fmac_f32_e32 v72, s49, v80
  37b0: v_fmac_f32_e32 v74, s67, v83
  37b4: v_fmac_f32_e32 v73, s66, v83
  37b8: v_fmac_f32_e32 v72, s65, v83
  37bc: v_mul_legacy_f32_e32 v80, v74, v74
  37c0: v_fmac_f32_e32 v80, v73, v73
  37c4: v_fmac_f32_e32 v80, v72, v72
  37c8: v_add_f32_e32 v80, 0x358637bd, v80                   ; 0x358637bd=1e-06f
  37d0: v_rsq_f32_e32 v83, v80
  37d4: v_mul_legacy_f32_e32 v85, v74, v83
  37d8: v_mul_legacy_f32_e32 v84, v73, v83
  37dc: v_mul_legacy_f32_e32 v86, v72, v83
  37e0: v_mul_legacy_f32_e32 v73, v83, v83
  37e4: v_mul_legacy_f32_e32 v72, s71, v85
  37e8: v_mul_legacy_f32_e32 v73, v73, v82
  37ec: v_fmac_f32_e32 v72, s70, v84
  37f0: v_fma_f32 v72, s69, -v86, -v72 clamp
  37f8: v_mul_legacy_f32_e32 v80, v73, v72
  37fc: s_cbranch_vccnz 28                                   ; -> L_3870
  3800: s_lshr_b32 s16, s44, 16
  3804: v_sub_f32_e32 v74, 1.0, v81
  3808: v_cvt_f32_f16_e32 v82, s16
  380c: s_lshl_b32 s16, s75, 5
  3810: v_mul_legacy_f32_e32 v72, s29, v90
  3814: s_load_dwordx8 s[16:23], s[14:15], s16
  381c: v_mul_legacy_f32_e32 v73, v109, v79
  3820: v_rcp_f32_e64 v74, v74 div:2
  3828: v_cvt_f32_f16_e32 v87, s44
  382c: v_mul_legacy_f32_e32 v72, v87, v72
  3830: v_mul_legacy_f32_e32 v73, v82, v73
  3834: s_movk_i32 s24, 0x92
  3838: s_mov_b32 s25, 0xc00000
  3840: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3848: s_mov_b32 s27, 0
  384c: v_fma_f32 v72, v72, v74, 0.5
  3854: v_fma_f32 v73, -v73, v74, 0.5
  385c: s_waitcnt lgkmcnt(0)
  3860: image_sample_lz v[87:89], [v72,v73], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  386c: s_nop 0
L_3870:
  3870: v_mov_b32_e32 v94, 1.0
  3874: s_andn2_b32 vcc_lo, exec_lo, s7
  3878: v_mov_b32_e32 v93, v94
  387c: v_mov_b32_e32 v92, v94
  3880: v_mov_b32_e32 v99, v94
  3884: v_mov_b32_e32 v98, v94
  3888: v_mov_b32_e32 v97, v94
  388c: s_cbranch_vccnz 34                                   ; -> L_3918
  3890: s_lshl_b32 s3, s74, 5
  3894: v_sub_f32_e32 v72, 1.0, v81
  3898: s_load_dwordx8 s[16:23], s[14:15], s3
  38a0: v_mul_legacy_f32_e32 v74, -0.5, v81
  38a4: v_add_f32_e32 v82, s29, v109
  38a8: v_rcp_f32_e32 v72, v72
  38ac: v_mul_legacy_f32_e32 v73, s46, v90
  38b0: v_mul_legacy_f32_e64 v74, v74, v82 clamp
  38b8: v_mul_legacy_f32_e32 v79, s47, v79
  38bc: v_fma_f32 v81, v95, s46, s40
  38c4: v_fma_f32 v82, -v91, s47, s45
  38cc: s_movk_i32 s24, 0x92
  38d0: v_mul_legacy_f32_e32 v74, v110, v74
  38d4: s_mov_b32 s25, 0xc00000
  38dc: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  38e4: v_fma_f32 v73, v73, v72, s40
  38ec: v_fma_f32 v72, -v79, v72, s45
  38f4: s_mov_b32 s27, 0
  38f8: s_waitcnt lgkmcnt(0)
  38fc: image_sample_l v[97:99], [v73,v72,v74], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3908: image_sample_l v[92:94], [v81,v82,v69], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3914: s_nop 0
L_3918:
  3918: s_mov_b32 exec_lo, s5
  391c: s_nop 0
L_3920:
  3920: v_mov_b32_e32 v72, v67
  3924: v_mov_b32_e32 v73, v68
  3928: v_mov_b32_e32 v74, v65
  392c: s_nop 0
L_3930:
  3930: s_lshr_b32 s3, s41, 9
  3934: s_add_u32 s5, s63, 16
  3938: v_cvt_f32_ubyte0_e32 v67, s3
  393c: s_buffer_load_dword s5, s[32:35], s5
  3944: s_load_dwordx4 s[16:19], s[8:9], 0x3c0
  394c: s_lshl_b32 s3, s6, 5
  3950: s_waitcnt vmcnt(1)
  3954: v_add_f32_e32 v82, -1.0, v97
  3958: v_add_f32_e32 v90, -1.0, v98
  395c: v_add_f32_e32 v91, -1.0, v99
  3960: s_and_b32 s3, 0x7fe0, s3
  3968: v_mul_legacy_f32_e32 v95, 0x3b808081, v67            ; 0x3b808081=0.003921569f
  3970: v_cvt_f32_f16_e32 v100, s3
  3974: v_fma_f32 v67, v95, v91, 1.0
  397c: v_fma_f32 v68, v95, v90, 1.0
  3984: v_fma_f32 v69, v95, v82, 1.0
  398c: v_mov_b32_e32 v79, v100
  3990: s_andn2_b32 vcc_lo, exec_lo, s72
  3994: s_waitcnt lgkmcnt(0)
  3998: s_and_b32 s5, 0x1ff, s5
  39a0: s_lshl_b32 s5, s5, 4
  39a4: s_buffer_load_dwordx4 s[16:19], s[16:19], s5
  39ac: s_waitcnt lgkmcnt(0)
  39b0: v_mul_legacy_f32_e64 v96, s16, s19
  39b8: v_mul_legacy_f32_e64 v101, s17, s19
  39c0: v_mul_legacy_f32_e64 v102, s18, s19
  39c8: v_mov_b32_e32 v81, v96
  39cc: v_mov_b32_e32 v82, v101
  39d0: v_mov_b32_e32 v90, v102
  39d4: s_cbranch_vccnz 44                                   ; -> L_3a88
  39d8: s_and_b32 s4, s4, 0xffffff
  39e0: s_cmp_eq_u32 s4, 0
  39e4: s_cbranch_scc1 22                                    ; -> L_3a40
  39e8: v_cvt_f32_ubyte0_e32 v79, s4
  39ec: v_mul_legacy_f32_e32 v91, 0x3b808081, v79            ; 0x3b808081=0.003921569f
  39f4: s_waitcnt vmcnt(0)
  39f8: v_sub_f32_e32 v79, 1.0, v88
  39fc: v_cvt_f32_ubyte1_e32 v81, s4
  3a00: v_mul_legacy_f32_e32 v90, 0x3b808081, v81            ; 0x3b808081=0.003921569f
  3a08: v_add_f32_e64 v81, v91, v79 clamp
  3a10: v_cvt_f32_ubyte2_e32 v82, s4
  3a14: v_mul_legacy_f32_e32 v89, 0x3b808081, v82            ; 0x3b808081=0.003921569f
  3a1c: v_add_f32_e64 v82, v90, v79 clamp
  3a24: v_add_f32_e64 v79, v89, v79 clamp
  3a2c: v_mul_legacy_f32_e32 v81, v81, v87
  3a30: v_mul_legacy_f32_e32 v88, v82, v87
  3a34: v_mul_legacy_f32_e32 v89, v79, v87
  3a38: v_mov_b32_e32 v87, v81
  3a3c: s_nop 0
L_3a40:
  3a40: v_cvt_f32_f16_e32 v81, s37
  3a44: v_fma_f32 v66, v81, v66, s13 clamp
  3a4c: s_waitcnt vmcnt(0)
  3a50: v_sub_f32_e32 v79, 1.0, v87
  3a54: v_sub_f32_e32 v81, 1.0, v88
  3a58: v_sub_f32_e32 v82, 1.0, v89
  3a5c: v_fmac_f32_e32 v87, v66, v79
  3a60: v_fmac_f32_e32 v88, v66, v81
  3a64: v_fmac_f32_e32 v89, v66, v82
  3a68: v_mul_legacy_f32_e32 v79, 0x3eaaaaab, v100           ; 0x3eaaaaab=0.3333333f
  3a70: v_mul_legacy_f32_e32 v81, v96, v87
  3a74: v_add_f32_e32 v66, v87, v88
  3a78: v_mul_legacy_f32_e32 v82, v101, v88
  3a7c: v_mul_legacy_f32_e32 v90, v102, v89
  3a80: v_add_f32_e32 v66, v66, v89
  3a84: v_mul_legacy_f32_e32 v79, v79, v66
L_3a88:
  3a88: s_add_u32 s30, s63, 24
  3a8c: v_mov_b32_e32 v66, 1.0
  3a90: s_buffer_load_dword s3, s[32:35], s30
  3a98: s_waitcnt vmcnt(0)
  3a9c: v_mov_b32_e32 v87, v66
  3aa0: v_mov_b32_e32 v88, v66
  3aa4: s_waitcnt lgkmcnt(0)
  3aa8: v_lshrrev_b32_e64 v89, 18, s3
  3ab0: s_and_b32 s4, 0x40000, s3
  3ab8: s_cmp_eq_u32 s4, 0
  3abc: v_and_b32_e32 v89, 1, v89
  3ac0: s_cselect_b32 vcc_lo, exec_lo, 0
  3ac4: v_cmp_eq_u32_e64 s3, 1, v89
  3acc: s_cbranch_vccnz 12                                   ; -> L_3b00
  3ad0: v_mul_legacy_f32_e32 v66, 0xbfb8aa3b, v32            ; 0xbfb8aa3b=-1.442695f
  3ad8: v_mul_legacy_f32_e32 v87, 0xbfb8aa3b, v33            ; 0xbfb8aa3b=-1.442695f
  3ae0: v_mul_legacy_f32_e32 v88, 0xbfb8aa3b, v34            ; 0xbfb8aa3b=-1.442695f
  3ae8: v_mul_legacy_f32_e32 v66, v66, v64
  3aec: v_mul_legacy_f32_e32 v87, v87, v64
  3af0: v_mul_legacy_f32_e32 v64, v88, v64
  3af4: v_exp_f32_e32 v88, v66
  3af8: v_exp_f32_e32 v87, v87
  3afc: v_exp_f32_e32 v66, v64
L_3b00:
  3b00: s_andn2_b32 vcc_lo, exec_lo, s3
  3b04: s_cbranch_vccnz 8                                    ; -> L_3b28
  3b08: v_max_f32_e64 v64, -v65, 0
  3b10: v_mul_legacy_f32_e32 v65, v64, v64
  3b14: v_mul_legacy_f32_e32 v64, v65, v64
  3b18: v_mul_legacy_f32_e32 v88, v64, v88
  3b1c: v_mul_legacy_f32_e32 v87, v64, v87
  3b20: v_mul_legacy_f32_e32 v66, v64, v66
  3b24: s_nop 0
L_3b28:
  3b28: v_sub_f32_e32 v65, v85, v35
  3b2c: v_mul_legacy_f32_e32 v87, v87, v82
  3b30: v_sub_f32_e32 v64, v84, v36
  3b34: v_mul_legacy_f32_e32 v88, v88, v81
  3b38: v_mul_legacy_f32_e32 v81, v66, v90
  3b3c: v_mul_legacy_f32_e32 v82, v65, v65
  3b40: v_sub_f32_e32 v66, v86, v37
  3b44: v_sub_f32_e32 v89, v73, v35
  3b48: v_sub_f32_e32 v90, v74, v37
  3b4c: s_lshr_b32 s3, s6, 16
  3b50: v_fmac_f32_e32 v82, v64, v64
  3b54: v_mul_legacy_f32_e32 v96, v9, v73
  3b58: v_mul_legacy_f32_e32 v91, v89, v89
  3b5c: s_andn2_b32 vcc_lo, exec_lo, s7
  3b60: v_fmac_f32_e32 v82, v66, v66
  3b64: v_fmac_f32_e32 v96, v7, v72
  3b68: v_rsq_f32_e32 v82, v82
  3b6c: v_fmac_f32_e64 v96, v8, v74 clamp
  3b74: v_mul_legacy_f32_e32 v64, v82, v64
  3b78: v_mul_legacy_f32_e32 v65, v82, v65
  3b7c: v_mul_legacy_f32_e32 v66, v82, v66
  3b80: v_sub_f32_e32 v82, v72, v36
  3b84: v_fmac_f32_e32 v91, v82, v82
  3b88: v_fmac_f32_e32 v91, v90, v90
  3b8c: v_rsq_f32_e32 v91, v91
  3b90: v_mul_legacy_f32_e32 v89, v91, v89
  3b94: v_mul_legacy_f32_e32 v82, v91, v82
  3b98: v_mul_legacy_f32_e32 v90, v91, v90
  3b9c: v_mul_legacy_f32_e64 v91, -v35, v76
  3ba4: v_mul_legacy_f32_e32 v95, v73, v89
  3ba8: v_mul_legacy_f32_e32 v89, v85, v65
  3bac: v_fmac_f32_e64 v91, -v36, v75
  3bb4: v_mul_legacy_f32_e32 v75, v9, v85
  3bb8: v_fmac_f32_e32 v95, v72, v82
  3bbc: v_fmac_f32_e32 v89, v84, v64
  3bc0: v_fmac_f32_e64 v91, -v37, v71
  3bc8: v_fmac_f32_e32 v75, v7, v84
  3bcc: v_fmac_f32_e64 v95, v74, v90 clamp
  3bd4: v_mul_legacy_f32_e32 v90, v9, v65
  3bd8: v_mul_legacy_f32_e32 v65, 0x3b808081, v78            ; 0x3b808081=0.003921569f
  3be0: v_fmac_f32_e64 v89, v86, v66 clamp
  3be8: v_fmac_f32_e64 v75, v8, v86 clamp
  3bf0: v_fmac_f32_e32 v90, v7, v64
  3bf4: v_cvt_f32_f16_e32 v64, s3
  3bf8: s_bfe_u32 s3, s39, 0x80010
  3c00: v_fmac_f32_e64 v90, v8, v66 clamp
  3c08: v_mul_legacy_f32_e32 v83, v64, v83
  3c0c: v_cvt_f32_ubyte0_e32 v64, s3
  3c10: v_mul_legacy_f32_e32 v78, v64, v65
  3c14: v_mul_legacy_f32_e32 v64, s19, v70
  3c18: v_mul_legacy_f32_e32 v76, v64, v79
  3c1c: s_cbranch_vccnz 8                                    ; -> L_3c40
  3c20: v_mul_legacy_f32_e32 v86, v88, v69
  3c24: v_mul_legacy_f32_e32 v85, v87, v68
  3c28: v_mul_legacy_f32_e32 v84, v81, v67
  3c2c: v_mul_legacy_f32_e32 v88, v88, v92
  3c30: v_mul_legacy_f32_e32 v87, v87, v93
  3c34: v_mul_legacy_f32_e32 v81, v81, v94
  3c38: s_branch 5                                           ; -> L_3c50
  3c3c: s_nop 0
L_3c40:
  3c40: v_mov_b32_e32 v84, v81
  3c44: v_mov_b32_e32 v85, v87
  3c48: v_mov_b32_e32 v86, v88
  3c4c: s_nop 0
L_3c50:
  3c50: v_mul_legacy_f32_e32 v64, 0x3f372474, v87            ; 0x3f372474=0.7154f
  3c58: v_fmac_f32_e32 v64, 0x3e59999a, v88                  ; 0x3e59999a=0.2125f
  3c60: v_fmac_f32_e32 v64, 0x3d93a92a, v81                  ; 0x3d93a92a=0.0721f
  3c68: v_sub_f32_e32 v65, v64, v88
  3c6c: v_sub_f32_e32 v66, v64, v87
  3c70: v_sub_f32_e32 v64, v64, v81
  3c74: v_fmac_f32_e32 v88, v65, v17
  3c78: v_fmac_f32_e32 v87, v66, v17
  3c7c: v_fmac_f32_e32 v81, v64, v17
L_3c80:
  3c80: s_mov_b32 exec_lo, s48
  3c84: s_mov_b32 s3, exec_lo
  3c88: v_cmpx_lt_f32_e32 0, v77
  3c8c: s_cbranch_execz 0x138                                ; -> L_4170
  3c90: v_sub_f32_e32 v67, 1.0, v29
  3c94: v_sub_f32_e32 v64, 1.0, v96
  3c98: v_mul_legacy_f32_e32 v69, v95, v95
  3c9c: v_cmp_eq_f32_e32 vcc_lo, 0, v38
  3ca0: s_mov_b32 s4, 0x3ea2f983                             ; 0x3ea2f983=0.3183099f
  3ca8: v_mul_legacy_f32_e32 v68, v67, v67
  3cac: v_mul_legacy_f32_e32 v65, v64, v64
  3cb0: v_mul_legacy_f32_e32 v68, v68, v68
  3cb4: v_mul_legacy_f32_e32 v65, v65, v65
  3cb8: v_mul_legacy_f32_e32 v67, v68, v67
  3cbc: v_add_f32_e32 v68, v62, v62
  3cc0: v_mul_legacy_f32_e32 v66, v65, v64
  3cc4: v_fma_f32 v64, v65, v64, v67
  3ccc: v_fma_f32 v65, v69, v68, -1.0
  3cd4: v_mul_legacy_f32_e32 v71, v69, v68
  3cd8: v_mov_b32_e32 v68, v43
  3cdc: v_mul_legacy_f32_e32 v65, v65, v67
  3ce0: v_fmac_f32_e32 v64, v65, v66
  3ce4: v_fma_f32 v65, v62, 0.5, -1.0
  3cec: v_cndmask_b32_e32 v65, -0.5, v65, vcc_lo
  3cf0: v_cmp_lt_f32_e32 vcc_lo, 0, v38
  3cf4: v_fma_f32 v66, v66, v65, 1.0
  3cfc: v_fma_f32 v65, v65, v67, 1.0
  3d04: v_mov_b32_e32 v67, v42
  3d08: v_mul_legacy_f32_e32 v69, v66, v65
  3d0c: v_fma_f32 v65, 0xbddc2d7d, v62, s4                   ; 0xbddc2d7d=-0.1075086f
  3d18: v_mov_b32_e32 v66, v41
  3d1c: s_and_b32 s4, s1, vcc_lo
  3d20: v_fma_f32 v64, v64, v71, v69
  3d28: v_mul_legacy_f32_e32 v64, v65, v64
  3d2c: v_mov_b32_e32 v65, 0
  3d30: s_and_saveexec_b32 s4, s4
  3d34: s_cbranch_execz 26                                   ; -> L_3da0
  3d38: v_fma_f32 v65, v39, v39, 1.0
  3d40: v_add_f32_e32 v66, v39, v39
  3d44: v_mul_legacy_f32_e32 v67, 0x3ea2f983, v38            ; 0x3ea2f983=0.3183099f
  3d4c: v_mul_legacy_f32_e32 v64, v64, v40
  3d50: v_fmac_f32_e32 v65, v66, v91
  3d54: v_fma_f32 v66, 0xbf6ba0d0, v39, 1.0                  ; 0xbf6ba0d0=-0.9204226f
  3d60: v_log_f32_e32 v65, v65
  3d64: v_mul_legacy_f32_e32 v66, v67, v66
  3d68: v_fma_f32 v67, -v39, v39, 1.0
  3d70: v_mul_legacy_f32_e32 v68, v66, v69
  3d74: v_mul_legacy_f32_e32 v66, v40, v41
  3d78: v_mul_legacy_f32_e32 v65, 0x3fc00000, v65            ; 0x3fc00000=1.5f
  3d80: v_exp_f32_e32 v65, v65
  3d84: v_rcp_f32_e32 v65, v65
  3d88: v_fma_f32 v65, v67, v65, 2.0
  3d90: v_mul_legacy_f32_e32 v67, v40, v42
  3d94: v_mul_legacy_f32_e32 v65, v68, v65
  3d98: v_mul_legacy_f32_e32 v68, v40, v43
  3d9c: s_nop 0
L_3da0:
  3da0: s_mov_b32 exec_lo, s4
  3da4: v_mul_legacy_f32_e32 v69, v90, v62
  3da8: v_fma_f32 v71, -v90, v90, 1.0
  3db0: v_mul_legacy_f32_e32 v72, v62, v62
  3db4: v_fma_f32 v73, -v62, v62, 1.0
  3dbc: v_mul_legacy_f32_e32 v74, v75, v75
  3dc0: v_mul_legacy_f32_e32 v63, v75, v63
  3dc4: v_fmac_f32_e32 v71, v69, v69
  3dc8: v_sub_f32_e32 v79, v31, v16
  3dcc: v_sub_f32_e32 v82, v31, v15
  3dd0: v_fma_f32 v69, v74, v73, v72
  3dd8: v_sub_f32_e32 v73, 1.0, v89
  3ddc: v_rcp_f32_e32 v71, v71
  3de0: v_sub_f32_e32 v90, v31, v14
  3de4: v_mul_legacy_f32_e32 v74, v73, v73
  3de8: v_sqrt_f32_e32 v69, v69
  3dec: v_mul_legacy_f32_e32 v74, v74, v74
  3df0: v_mul_legacy_f32_e32 v71, v62, v71
  3df4: v_mul_legacy_f32_e32 v77, v74, v73
  3df8: v_fmac_f32_e32 v63, v69, v29
  3dfc: v_mul_legacy_f32_e32 v74, v71, v71
  3e00: v_fma_f32 v71, v77, v79, v16
  3e08: v_rcp_f32_e64 v73, v63 div:2
  3e10: v_fma_f32 v69, v77, v82, v15
  3e18: v_mul_f32_e32 v74, 0x3ea2f983, v74                   ; 0x3ea2f983=0.3183099f
  3e20: v_fma_f32 v63, v77, v90, v14
  3e28: s_and_saveexec_b32 s12, s0
  3e2c: s_cbranch_execz 0x7e                                 ; -> L_4028
  3e30: v_fma_f32 v92, -v89, v89, 1.0
  3e38: v_rcp_f32_e32 v91, v28
  3e3c: s_load_dwordx8 s[16:23], s[8:9], 0x10e0
  3e44: v_mov_b32_e32 v93, 1.0
  3e48: s_movk_i32 s28, 0x92
  3e4c: s_mov_b32 s29, 0xc00000
  3e54: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3e5c: s_mov_b32 s31, 0
  3e60: v_mov_b32_e32 v95, v93
  3e64: v_add_f32_e32 v98, 2.0, v26
  3e68: v_sub_f32_e32 v100, 1.0, v77
  3e6c: v_mul_legacy_f32_e32 v91, v91, v91
  3e70: v_rcp_f32_e32 v98, v98
  3e74: v_fma_f32 v91, -v91, v92, 1.0
  3e7c: v_mov_b32_e32 v92, 0
  3e80: v_max_f32_e32 v91, 0, v91
  3e84: v_mul_legacy_f32_e32 v98, v26, v98
  3e88: v_sqrt_f32_e32 v97, v91
  3e8c: v_mul_legacy_f32_e32 v98, v98, v98
  3e90: v_fmac_f32_e32 v77, v98, v100
  3e94: v_mul_legacy_f32_e32 v91, v97, v27
  3e98: v_sub_f32_e32 v97, 1.0, v97
  3e9c: v_sub_f32_e32 v98, 1.0, v77
  3ea0: v_mul_legacy_f32_e32 v94, 0x3eaaaaab, v91            ; 0x3eaaaaab=0.3333333f
  3ea8: v_mul_legacy_f32_e32 v99, v97, v97
  3eac: s_waitcnt lgkmcnt(0)
  3eb0: image_sample_lz v[91:93], [v94,v92], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3ebc: image_sample_lz v[94:96], [v94,v95], s[16:23], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3ec8: v_mul_legacy_f32_e32 v99, v99, v99
  3ecc: v_mul_legacy_f32_e32 v97, v99, v97
  3ed0: v_fma_f32 v79, v97, v79, v16
  3ed8: v_fma_f32 v82, v97, v82, v15
  3ee0: v_fma_f32 v90, v97, v90, v14
  3ee8: v_mul_legacy_f32_e32 v97, v98, v98
  3eec: v_fma_f32 v99, -v79, v77, 1.0
  3ef4: v_fma_f32 v100, -v82, v77, 1.0
  3efc: v_mul_legacy_f32_e32 v102, v79, v77
  3f00: v_fma_f32 v101, -v90, v77, 1.0
  3f08: v_mul_legacy_f32_e32 v103, v82, v77
  3f0c: v_rcp_f32_e32 v99, v99
  3f10: v_mul_legacy_f32_e32 v104, v90, v77
  3f14: v_mul_legacy_f32_e32 v79, v97, v79
  3f18: v_mul_legacy_f32_e32 v82, v97, v82
  3f1c: v_mul_legacy_f32_e32 v90, v97, v90
  3f20: v_rcp_f32_e32 v100, v100
  3f24: v_sqrt_f32_e32 v97, v102
  3f28: v_sqrt_f32_e32 v102, v103
  3f2c: v_fma_f32 v105, v82, v100, -v98
  3f34: v_fma_f32 v82, v82, v100, v77
  3f3c: v_sqrt_f32_e32 v103, v104
  3f40: v_fma_f32 v104, v79, v99, -v98
  3f48: v_fma_f32 v79, v79, v99, v77
  3f50: v_rcp_f32_e32 v101, v101
  3f54: v_mul_legacy_f32_e32 v99, v104, v97
  3f58: v_fma_f32 v98, v90, v101, -v98
  3f60: v_fmac_f32_e32 v77, v90, v101
  3f64: v_mul_legacy_f32_e32 v90, v98, v103
  3f68: s_waitcnt vmcnt(1)
  3f6c: v_fma_f32 v91, v91, 4.0, -2.0
  3f74: s_waitcnt vmcnt(0)
  3f78: v_fma_f32 v94, v94, 4.0, -2.0
  3f80: v_fma_f32 v92, v92, 4.0, -2.0
  3f88: v_fma_f32 v95, v95, 4.0, -2.0
  3f90: v_fma_f32 v93, v93, 4.0, -2.0
  3f98: v_fma_f32 v96, v96, 4.0, -2.0
  3fa0: v_fmac_f32_e32 v91, v94, v97
  3fa4: v_mul_legacy_f32_e32 v94, v105, v102
  3fa8: v_fmac_f32_e32 v92, v95, v102
  3fac: v_fmac_f32_e32 v93, v96, v103
  3fb0: v_fmac_f32_e32 v79, v99, v91
  3fb4: v_fmac_f32_e32 v82, v94, v92
  3fb8: v_fmac_f32_e32 v77, v90, v93
  3fbc: v_mul_legacy_f32_e32 v91, 0x4017b921, v79            ; 0x4017b921=2.370674f
  3fc4: v_mul_legacy_f32_e32 v92, 0xbf038df8, v79            ; 0xbf038df8=-0.513885f
  3fcc: v_mul_legacy_f32_e32 v79, 0x3bad9c86, v79            ; 0x3bad9c86=0.0052982f
  3fd4: v_fmac_f32_e32 v91, 0xbf66690e, v82                  ; 0xbf66690e=-0.9000405f
  3fdc: v_fmac_f32_e32 v92, 0x3fb67059, v82                  ; 0x3fb67059=1.425304f
  3fe4: v_fmac_f32_e32 v79, 0xbc70c2e1, v82                  ; 0xbc70c2e1=-0.0146949f
  3fec: v_fmac_f32_e64 v91, 0xbef0f6ea, v77 clamp            ; 0xbef0f6ea=-0.4706338f
  3ff8: v_fmac_f32_e64 v92, 0x3db56a2a, v77 clamp            ; 0x3db56a2a=0.0885814f
  4004: v_fmac_f32_e64 v79, 0x3f8133ea, v77 clamp            ; 0x3f8133ea=1.009397f
  4010: v_sub_f32_e32 v77, v91, v71
  4014: v_sub_f32_e32 v82, v92, v69
  4018: v_sub_f32_e32 v79, v79, v63
  401c: v_fmac_f32_e32 v71, v77, v30
  4020: v_fmac_f32_e32 v69, v82, v30
  4024: v_fmac_f32_e32 v63, v79, v30
L_4028:
  4028: s_mov_b32 exec_lo, s12
  402c: v_add_f32_e32 v77, 0x3a83126f, v89                   ; 0x3a83126f=0.001f
  4034: v_mul_legacy_f32_e32 v73, v73, v75
  4038: s_mov_b32 s4, 0x3f3bc212                             ; 0x3f3bc212=0.73343f
  4040: v_sub_f32_e32 v79, 1.0, v63
  4044: v_mul_legacy_f32_e32 v65, v65, v78
  4048: v_mul_legacy_f32_e32 v72, v77, v72
  404c: v_mul_legacy_f32_e32 v77, 0x3e800000, v83            ; 0x3e800000=0.25f
  4054: v_fmac_f32_e32 v83, 0x40400000, v62                  ; 0x40400000=3f
  405c: v_mul_legacy_f32_e32 v73, v73, v74
  4060: v_fma_f32 v74, v62, s4, 0xc02784cb                   ; 0xc02784cb=-2.61748f
  406c: s_mov_b32 s4, 0x4090924f                             ; 0x4090924f=4.51786f
  4074: v_mul_f32_e32 v82, v64, v79
  4078: v_fma_f32 v77, v77, v83, v72
  4080: v_mul_f32_e32 v68, v68, v79
  4084: v_fmaak_f32 v74, v74, v62, 0x403168f1                ; 0x403168f1=2.77203f
  408c: v_rcp_f32_e32 v77, v77
  4090: v_fmac_f32_e32 v50, v68, v76
  4094: v_mul_legacy_f32_e32 v72, v72, v77
  4098: v_sub_f32_e32 v77, 1.0, v69
  409c: v_mul_legacy_f32_e32 v72, v73, v72
  40a0: v_mul_legacy_f32_e32 v73, 0xbfbacd9f, v62            ; 0xbfbacd9f=-1.4594f
  40a8: v_fmaak_f32 v62, v74, v62, 0xbe4fa051                ; 0xbe4fa051=-0.20276f
  40b0: v_mul_f32_e32 v83, v64, v77
  40b4: v_mul_f32_e32 v67, v67, v77
  40b8: v_mul_legacy_f32_e32 v62, v73, v62
  40bc: v_fma_f32 v73, v75, s4, 0xc15b4140                   ; 0xc15b4140=-13.70343f
  40c8: v_fmac_f32_e32 v51, v67, v76
  40cc: v_mul_legacy_f32_e32 v62, v62, v75
  40d0: v_fmaak_f32 v73, v73, v75, 0x417e370d                ; 0x417e370d=15.88844f
  40d8: v_fmaak_f32 v73, v73, v75, 0xc111d1a2                ; 0xc111d1a2=-9.11368f
  40e0: v_fmaak_f32 v73, v73, v75, 0x404615a0                ; 0x404615a0=3.09507f
  40e8: v_sub_f32_e32 v75, 1.0, v71
  40ec: v_fma_f32 v62, v62, v73, 1.0
  40f4: v_mul_f32_e32 v64, v64, v75
  40f8: v_mul_f32_e32 v66, v66, v75
  40fc: v_rcp_f32_e32 v62, v62
  4100: v_fma_f32 v64, v64, v70, v65
  4108: v_fmac_f32_e32 v52, v66, v76
  410c: v_mul_legacy_f32_e32 v66, v81, v80
  4110: v_fmac_f32_e32 v55, v64, v86
  4114: v_fma_f32 v64, v83, v70, v65
  411c: v_fmac_f32_e32 v65, v82, v70
  4120: v_mul_legacy_f32_e32 v63, v66, v63
  4124: v_add_f32_e32 v62, -1.0, v62
  4128: v_fmac_f32_e32 v54, v64, v85
  412c: v_mul_legacy_f32_e32 v64, v88, v80
  4130: v_fmac_f32_e32 v53, v65, v84
  4134: v_mul_legacy_f32_e32 v65, v87, v80
  4138: v_fma_f32 v73, v62, v16, 1.0
  4140: v_fma_f32 v74, v62, v15, 1.0
  4148: v_mul_legacy_f32_e32 v64, v64, v71
  414c: v_fma_f32 v62, v62, v14, 1.0
  4154: v_mul_legacy_f32_e32 v65, v65, v69
  4158: v_mul_legacy_f32_e32 v63, v63, v72
  415c: v_mul_legacy_f32_e32 v64, v64, v72
  4160: v_mul_legacy_f32_e32 v65, v65, v72
  4164: v_fmac_f32_e32 v56, v63, v62
  4168: v_fmac_f32_e32 v58, v64, v73
  416c: v_fmac_f32_e32 v57, v65, v74
L_4170:
  4170: s_mov_b32 exec_lo, s62
  4174: s_xor_b32 s3, s61, s60
  4178: s_cmp_eq_u32 s60, s61
  417c: s_cbranch_scc0 -2638                                 ; -> L_1848
L_4180:
  4180: s_cmp_gt_u32 s58, s57
  4184: s_cbranch_scc0 -2674                                 ; -> L_17c0
  4188: s_branch 5                                           ; -> L_41a0
L_418c:
  418c: v_mov_b32_e32 v51, v50
  4190: v_mov_b32_e32 v52, v50
  4194: v_mov_b32_e32 v56, v50
  4198: v_mov_b32_e32 v57, v50
  419c: v_mov_b32_e32 v58, v50
L_41a0:
  41a0: s_mov_b32 exec_lo, s56
  41a4: s_load_dwordx8 s[12:19], s[8:9], 0x1080
  41ac: s_movk_i32 s4, 0x92
  41b0: s_mov_b32 s5, 0xc00000
  41b8: s_mov_b32 s6, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  41c0: s_mov_b32 s7, 0
  41c4: v_sub_f32_e32 v34, v31, v16
  41c8: v_sub_f32_e32 v46, v31, v15
  41cc: v_sub_f32_e32 v36, v31, v14
  41d0: s_waitcnt lgkmcnt(0)
  41d4: image_sample_lz v[23:25], [v29,v22], s[12:19], s[4:7] dmask:0x7 dim:SQ_RSRC_IMG_2D
  41e0: s_waitcnt vmcnt(0)
  41e4: v_rcp_f32_e32 v33, v24
  41e8: v_mul_legacy_f32_e32 v32, v24, v16
  41ec: v_mul_legacy_f32_e32 v31, v24, v15
  41f0: v_mul_legacy_f32_e32 v21, v24, v14
  41f4: v_fmac_f32_e32 v32, v23, v34
  41f8: v_fmac_f32_e32 v31, v23, v46
  41fc: v_fmac_f32_e32 v21, v23, v36
  4200: v_add_f32_e32 v33, -1.0, v33
  4204: v_fma_f32 v23, v33, v16, 1.0
  420c: v_fma_f32 v24, v33, v15, 1.0
  4214: v_fma_f32 v33, v33, v14, 1.0
  421c: s_and_saveexec_b32 s0, s0
  4220: s_cbranch_execz 0x7c                                 ; -> L_4414
  4224: s_load_dwordx8 s[12:19], s[8:9], 0x1300
  422c: v_rcp_f32_e32 v28, v28
  4230: v_mov_b32_e32 v42, 0
  4234: v_mov_b32_e32 v40, 1.0
  4238: v_mul_legacy_f32_e32 v28, v28, v28
  423c: s_waitcnt lgkmcnt(0)
  4240: image_sample_lz v[43:44], [v29,v22], s[12:19], s[4:7] dmask:0x3 dim:SQ_RSRC_IMG_2D
  424c: v_nop
  4250: s_load_dwordx8 s[12:19], s[8:9], 0x10e0
  4258: s_waitcnt vmcnt(0)
  425c: v_fma_f32 v37, -v44, v44, 1.0
  4264: v_sub_f32_e32 v44, 1.0, v43
  4268: v_fma_f32 v28, -v28, v37, 1.0
  4270: v_max_f32_e32 v28, 0, v28
  4274: v_sqrt_f32_e32 v28, v28
  4278: v_mul_legacy_f32_e32 v27, v28, v27
  427c: v_sub_f32_e32 v28, 1.0, v28
  4280: v_mul_legacy_f32_e32 v41, 0x3eaaaaab, v27            ; 0x3eaaaaab=0.3333333f
  4288: v_add_f32_e32 v27, 2.0, v26
  428c: s_waitcnt lgkmcnt(0)
  4290: image_sample_lz v[37:39], v[41:42], s[12:19], s[4:7] dmask:0x7 dim:SQ_RSRC_IMG_2D
  4298: image_sample_lz v[40:42], [v41,v40], s[12:19], s[4:7] dmask:0x7 dim:SQ_RSRC_IMG_2D
  42a4: v_rcp_f32_e32 v27, v27
  42a8: v_mul_legacy_f32_e32 v26, v26, v27
  42ac: v_mul_legacy_f32_e32 v27, v28, v28
  42b0: v_mul_legacy_f32_e32 v26, v26, v26
  42b4: v_mul_legacy_f32_e32 v27, v27, v27
  42b8: v_fma_f32 v47, v26, v44, v43
  42c0: v_mul_legacy_f32_e32 v45, v27, v28
  42c4: v_sub_f32_e32 v28, 1.0, v47
  42c8: v_fmac_f32_e32 v16, v45, v34
  42cc: v_fmac_f32_e32 v15, v45, v46
  42d0: v_fmac_f32_e32 v14, v45, v36
  42d4: v_mul_legacy_f32_e32 v27, v28, v28
  42d8: v_fma_f32 v34, -v16, v47, 1.0
  42e0: v_fma_f32 v35, -v15, v47, 1.0
  42e8: v_mul_legacy_f32_e32 v43, v16, v47
  42ec: v_fma_f32 v36, -v14, v47, 1.0
  42f4: v_mul_legacy_f32_e32 v45, v14, v47
  42f8: v_rcp_f32_e32 v34, v34
  42fc: v_mul_legacy_f32_e32 v44, v15, v47
  4300: v_mul_legacy_f32_e32 v16, v27, v16
  4304: v_mul_legacy_f32_e32 v26, v27, v15
  4308: v_mul_legacy_f32_e32 v14, v27, v14
  430c: v_rcp_f32_e32 v35, v35
  4310: v_sqrt_f32_e32 v27, v43
  4314: v_sqrt_f32_e32 v43, v44
  4318: v_fma_f32 v46, v26, v35, -v28
  4320: v_fma_f32 v15, v26, v35, v47
  4328: v_sqrt_f32_e32 v44, v45
  432c: v_fma_f32 v45, v16, v34, -v28
  4334: v_fma_f32 v16, v16, v34, v47
  433c: v_rcp_f32_e32 v36, v36
  4340: v_mul_legacy_f32_e32 v35, v45, v27
  4344: v_fma_f32 v28, v14, v36, -v28
  434c: v_fmac_f32_e32 v47, v14, v36
  4350: v_mul_legacy_f32_e32 v14, v28, v44
  4354: s_waitcnt vmcnt(1)
  4358: v_fma_f32 v34, v37, 4.0, -2.0
  4360: s_waitcnt vmcnt(0)
  4364: v_fma_f32 v37, v40, 4.0, -2.0
  436c: v_fma_f32 v40, v41, 4.0, -2.0
  4374: v_fma_f32 v38, v38, 4.0, -2.0
  437c: v_mul_legacy_f32_e32 v41, v46, v43
  4380: v_fmac_f32_e32 v34, v37, v27
  4384: v_fma_f32 v37, v39, 4.0, -2.0
  438c: v_fma_f32 v39, v42, 4.0, -2.0
  4394: v_fmac_f32_e32 v38, v40, v43
  4398: v_fmac_f32_e32 v16, v35, v34
  439c: v_fmac_f32_e32 v37, v39, v44
  43a0: v_fmac_f32_e32 v15, v41, v38
  43a4: v_mul_legacy_f32_e32 v26, 0x4017b921, v16            ; 0x4017b921=2.370674f
  43ac: v_mul_legacy_f32_e32 v28, 0xbf038df8, v16            ; 0xbf038df8=-0.513885f
  43b4: v_mul_legacy_f32_e32 v16, 0x3bad9c86, v16            ; 0x3bad9c86=0.0052982f
  43bc: v_fmac_f32_e32 v47, v14, v37
  43c0: v_fmac_f32_e32 v26, 0xbf66690e, v15                  ; 0xbf66690e=-0.9000405f
  43c8: v_fmac_f32_e32 v28, 0x3fb67059, v15                  ; 0x3fb67059=1.425304f
  43d0: v_fmac_f32_e32 v16, 0xbc70c2e1, v15                  ; 0xbc70c2e1=-0.0146949f
  43d8: v_fmac_f32_e64 v26, 0xbef0f6ea, v47 clamp            ; 0xbef0f6ea=-0.4706338f
  43e4: v_fmac_f32_e64 v28, 0x3db56a2a, v47 clamp            ; 0x3db56a2a=0.0885814f
  43f0: v_fmac_f32_e64 v16, 0x3f8133ea, v47 clamp            ; 0x3f8133ea=1.009397f
  43fc: v_sub_f32_e32 v27, v26, v32
  4400: v_sub_f32_e32 v37, v28, v31
  4404: v_sub_f32_e32 v16, v16, v21
  4408: v_fmac_f32_e32 v32, v27, v30
  440c: v_fmac_f32_e32 v31, v37, v30
  4410: v_fmac_f32_e32 v21, v16, v30
L_4414:
  4414: s_mov_b32 exec_lo, s0
  4418: s_load_dwordx4 s[4:7], s[10:11], 0x80
  4420: s_load_dwordx4 s[20:23], s[8:9], 0x2a0
  4428: s_load_dwordx8 s[12:19], s[8:9], 0x720
  4430: v_sub_f32_e32 v39, 1.0, v21
  4434: v_sub_f32_e32 v16, 1.0, v32
  4438: v_sub_f32_e32 v38, 1.0, v31
  443c: v_mul_legacy_f32_e32 v47, v31, v24
  4440: v_mul_legacy_f32_e32 v21, v21, v33
  4444: v_mul_legacy_f32_e32 v39, v39, v25
  4448: v_mul_legacy_f32_e32 v16, v16, v25
  444c: v_mul_legacy_f32_e32 v38, v38, v25
  4450: v_mul_legacy_f32_e32 v25, v32, v23
  4454: v_and_b32_e32 v23, 3, v10
  4458: v_cmp_eq_u32_e32 vcc_lo, 1, v23
  445c: s_waitcnt lgkmcnt(0)
  4460: s_buffer_load_dwordx2 s[10:11], s[20:23], null
  4468: s_buffer_load_dwordx2 s[0:1], s[4:7], 76
  4470: s_mov_b32 s7, 0
  4474: s_brev_b32 s6, 40
  4478: s_mov_b32 s5, 0xc00000
  4480: s_movk_i32 s4, 0x92
  4484: s_waitcnt lgkmcnt(0)
  4488: v_mul_legacy_f32_e32 v14, s0, v11
  448c: v_mul_legacy_f32_e32 v15, s1, v12
  4490: image_sample_lz v[40:42], v[14:15], s[12:19], s[4:7] dmask:0x7 dim:SQ_RSRC_IMG_2D
  4498: v_nop
  449c: s_load_dwordx8 s[12:19], s[8:9], 0xfc0
  44a4: s_mov_b32 s7, 0
  44a8: s_mov_b32 s6, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  44b0: s_mov_b32 s5, 0xc00000
  44b8: s_movk_i32 s4, 0x92
  44bc: s_waitcnt lgkmcnt(0)
  44c0: image_sample_lz v[34:36], v[14:15], s[12:19], s[4:7] dmask:0x7 dim:SQ_RSRC_IMG_2D
  44c8: s_waitcnt vmcnt(1)
  44cc: v_mul_legacy_f32_e32 v12, s10, v41
  44d0: v_mul_legacy_f32_e32 v30, s10, v40
  44d4: v_mul_legacy_f32_e32 v46, s10, v42
  44d8: v_mul_legacy_f32_e32 v11, 0x3f372474, v12            ; 0x3f372474=0.7154f
  44e0: v_fmac_f32_e32 v11, 0x3e59999a, v30                  ; 0x3e59999a=0.2125f
  44e8: v_fmac_f32_e32 v11, 0x3d93a92a, v46                  ; 0x3d93a92a=0.0721f
  44f0: v_fma_f32 v27, v41, -s10, v11
  44f8: v_fma_f32 v43, v40, -s10, v11
  4500: v_fmac_f32_e64 v11, -s10, v42
  4508: s_waitcnt vmcnt(0)
  450c: v_mul_legacy_f32_e32 v24, v16, v34
  4510: v_mul_legacy_f32_e32 v16, v39, v36
  4514: v_mul_legacy_f32_e32 v31, v38, v35
  4518: v_fmac_f32_e32 v30, v43, v17
  451c: v_fmac_f32_e32 v46, v11, v17
  4520: v_fmac_f32_e32 v12, v27, v17
  4524: v_cndmask_b32_e64 v11, 0, 1, vcc_lo
  452c: v_mul_legacy_f32_e32 v23, s10, v31
  4530: v_mul_legacy_f32_e32 v16, s10, v16
  4534: v_mul_legacy_f32_e32 v26, s10, v24
  4538: v_mul_legacy_f32_e32 v34, v21, v46
  453c: v_mul_legacy_f32_e32 v31, v47, v12
  4540: v_mul_legacy_f32_e32 v25, v25, v30
  4544: s_xor_b32 s10, s2, -1
  4548: s_and_saveexec_b32 s4, s10
  454c: s_cbranch_execz 17                                   ; -> L_4594
  4550: s_load_dwordx4 s[0:3], s[8:9], 0x540
  4558: s_waitcnt lgkmcnt(0)
  455c: buffer_load_dword v12, v6, s[0:3], 0 idxen offset:12
  4564: v_nop
  4568: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  4570: s_waitcnt vmcnt(0)
  4574: v_lshrrev_b32_e32 v12, 16, v12
  4578: s_waitcnt lgkmcnt(0)
  457c: buffer_load_dword v12, v12, s[0:3], 0 idxen offset:4
  4584: s_waitcnt vmcnt(0)
  4588: v_lshrrev_b32_e32 v12, 1, v12
  458c: v_and_or_b32 v11, v12, 1, v11
L_4594:
  4594: s_mov_b32 exec_lo, s4
  4598: s_mov_b32 s16, exec_lo
  459c: v_cmpx_ne_u32_e32 0, v11
  45a0: s_cbranch_execz 43                                   ; -> L_4650
  45a4: s_load_dwordx4 s[12:15], s[8:9], 0x580
  45ac: v_sub_f32_e64 v11, 1.0, v29 clamp
  45b4: v_log_f32_e32 v11, v11
  45b8: s_waitcnt lgkmcnt(0)
  45bc: s_buffer_load_dwordx4 s[0:3], s[12:15], 0x90
  45c4: s_buffer_load_dwordx4 s[4:7], s[12:15], 0xa4
  45cc: s_waitcnt lgkmcnt(0)
  45d0: v_rcp_f32_e32 v12, s0
  45d4: v_mul_legacy_f32_e32 v11, s3, v11
  45d8: s_buffer_load_dword s0, s[12:15], 24
  45e0: v_sub_f32_e64 v27, s2, s1
  45e8: v_sub_f32_e64 v28, s5, s4
  45f0: s_buffer_load_dwordx4 s[12:15], s[12:15], null
  45f8: v_exp_f32_e32 v11, v11
  45fc: v_add_f32_e64 v29, s6, v8 clamp
  4604: v_mul_legacy_f32_e64 v12, v5, v12 clamp
  460c: v_fma_f32 v12, v27, v12, s1
  4614: v_fma_f32 v11, v28, v11, s4
  461c: v_mul_legacy_f32_e32 v12, v29, v12
  4620: v_mul_legacy_f32_e32 v11, v12, v11
  4624: s_waitcnt lgkmcnt(0)
  4628: v_mul_legacy_f32_e32 v11, s0, v11
  462c: v_mul_legacy_f32_e32 v12, s12, v11
  4630: v_mul_legacy_f32_e32 v30, s13, v11
  4634: v_mul_legacy_f32_e32 v11, s14, v11
  4638: v_fmac_f32_e32 v26, v12, v26
  463c: v_fmac_f32_e32 v23, v30, v23
  4640: v_fmac_f32_e32 v16, v11, v16
  4644: v_fmac_f32_e32 v25, v12, v25
  4648: v_fmac_f32_e32 v31, v30, v31
  464c: v_fmac_f32_e32 v34, v11, v34
L_4650:
  4650: s_mov_b32 exec_lo, s16
  4654: s_load_dwordx4 s[0:3], s[8:9], 0x2c0
  465c: v_and_b32_e32 v27, 7, v10
  4660: v_add_f32_e32 v11, v26, v55
  4664: v_add_f32_e32 v12, v23, v54
  4668: v_add_f32_e32 v10, v16, v53
  466c: v_add_f32_e32 v30, v25, v58
  4670: v_cmp_eq_u32_e32 vcc_lo, 6, v27
  4674: v_fmac_f32_e32 v11, v26, v49
  4678: v_fmac_f32_e32 v12, v23, v49
  467c: v_fmac_f32_e32 v10, v16, v49
  4680: v_add_f32_e32 v21, v31, v57
  4684: v_add_f32_e32 v16, v34, v56
  4688: s_waitcnt lgkmcnt(0)
  468c: s_buffer_load_dword s14, s[0:3], 0x228
  4694: s_waitcnt lgkmcnt(0)
  4698: s_mov_b32 null, 0
  469c: v_cmp_le_f32_e64 s0, s14, 0
  46a4: s_or_b32 s0, vcc_lo, s0
  46a8: s_xor_b32 s0, s0, -1
  46ac: s_and_saveexec_b32 s15, s0
  46b0: s_cbranch_execz 0x71                                 ; -> L_4878
  46b4: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  46bc: s_waitcnt lgkmcnt(0)
  46c0: s_buffer_load_dwordx2 s[12:13], s[0:3], 0x210
  46c8: s_load_dwordx8 s[0:7], s[8:9], 0x10c0
  46d0: s_waitcnt lgkmcnt(0)
  46d4: v_cvt_f32_u32_e32 v24, s12
  46d8: v_cvt_f32_u32_e32 v25, s13
  46dc: v_mul_legacy_f32_e32 v14, v24, v14
  46e0: v_mul_legacy_f32_e32 v15, v25, v15
  46e4: v_cvt_u32_f32_e32 v14, v14
  46e8: v_cvt_u32_f32_e32 v15, v15
  46ec: image_load v[26:28], v[14:15], s[0:7] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  46f4: v_nop
  46f8: s_mov_b32 s4, exec_lo
  46fc: s_waitcnt vmcnt(0)
  4700: v_fma_f32 v23, v27, 2.0, -1.0
  4708: v_fma_f32 v24, v26, 2.0, -1.0
  4710: v_fma_f32 v15, v28, 2.0, -1.0
  4718: v_mul_legacy_f32_e32 v26, v23, v23
  471c: v_fmac_f32_e32 v26, v24, v24
  4720: v_fmac_f32_e32 v26, v15, v15
  4724: v_sqrt_f32_e64 v14, v26 clamp
  472c: v_cmpx_gt_f32_e32 1.0, v14
  4730: s_cbranch_execz 81                                   ; -> L_4878
  4734: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  473c: s_mov_b32 s5, 0xc0490fdb                             ; 0xc0490fdb=-3.141593f
  4744: v_rsq_f32_e32 v26, v26
  4748: v_mul_legacy_f32_e32 v27, v26, v23
  474c: v_fmac_f32_e64 v9, -v26, v23
  4754: v_mul_legacy_f32_e32 v25, v26, v24
  4758: v_fmac_f32_e64 v7, -v26, v24
  4760: v_fmac_f32_e64 v8, -v26, v15
  4768: v_fmac_f32_e32 v27, v9, v14
  476c: v_mul_legacy_f32_e32 v9, v26, v15
  4770: v_fmac_f32_e32 v25, v7, v14
  4774: s_waitcnt lgkmcnt(0)
  4778: s_buffer_load_dwordx4 s[0:3], s[0:3], 68
  4780: v_max_f32_e32 v15, 0x38d1b717, v14                   ; 0x38d1b717=0.0001f
  4788: v_mul_legacy_f32_e32 v7, v27, v27
  478c: v_fmac_f32_e32 v9, v8, v14
  4790: s_waitcnt lgkmcnt(0)
  4794: s_mov_b32 s3, 0xbf32b8b7                             ; 0xbf32b8b7=-0.698131f
  479c: v_rcp_f32_e32 v15, v15
  47a0: v_fmac_f32_e32 v7, v25, v25
  47a4: v_fmac_f32_e32 v7, v9, v9
  47a8: v_rsq_f32_e32 v26, v7
  47ac: v_mul_legacy_f32_e32 v7, v27, v26
  47b0: v_mul_legacy_f32_e32 v23, v25, v26
  47b4: v_mul_legacy_f32_e32 v26, v9, v26
  47b8: v_sub_f32_e64 v25, s2, s1
  47c0: v_mul_legacy_f32_e32 v8, v7, v20
  47c4: v_max_f32_e32 v20, 0x3dcccccd, v22                   ; 0x3dcccccd=0.1f
  47cc: v_rcp_f32_e32 v7, v25
  47d0: v_fmac_f32_e32 v8, v23, v18
  47d4: v_sub_f32_e32 v9, v20, v14
  47d8: v_fmac_f32_e32 v8, v26, v19
  47dc: v_add_f32_e32 v19, v20, v14
  47e0: v_mul_legacy_f32_e64 v18, 0x40490fdb, |v9|           ; 0x40490fdb=3.141593f
  47ec: v_readfirstlane_b32 s2, v7
  47f0: v_fma_f32 v7, |v9|, s5, 0x3fc90fdb                   ; 0x3fc90fdb=1.570796f
  47fc: v_mul_legacy_f32_e32 v8, v8, v15
  4800: v_fma_f32 v14, 0x40490fdb, v19, -v18                 ; 0x40490fdb=3.141593f
  480c: v_cmp_class_f32_e64 vcc_lo, s2, 0x204
  4818: v_mul_legacy_f32_e32 v15, v8, v8
  481c: v_rcp_f32_e32 v9, v14
  4820: v_fma_f32 v14, v15, s3, 0xbf5f66e8                   ; 0xbf5f66e8=-0.872664f
  482c: s_and_b32 s3, s2, 0x7fffffff
  4834: v_mov_b32_e32 v15, s3
  4838: v_fmac_f32_e32 v7, v14, v8
  483c: v_cndmask_b32_e32 v8, s2, v15, vcc_lo
  4840: v_mad_legacy_f32 v7, -v7, v9, 1.0 clamp
  4848: v_fma_f32 v9, -s0, v22, s14
  4850: v_subrev_f32_e32 v7, s1, v7
  4854: v_mul_legacy_f32_e64 v7, v8, v7 clamp
  485c: v_max_f32_e32 v8, 0, v9
  4860: v_add_f32_e32 v7, -1.0, v7
  4864: v_fma_f32 v7, v8, v7, 1.0
  486c: v_mul_legacy_f32_e32 v30, v7, v30
  4870: v_mul_legacy_f32_e32 v21, v7, v21
  4874: v_mul_legacy_f32_e32 v16, v7, v16
L_4878:
  4878: s_mov_b32 exec_lo, s15
  487c: v_add_f32_e32 v7, v30, v52
  4880: v_add_f32_e32 v8, v21, v51
  4884: v_add_f32_e32 v9, v16, v50
  4888: s_and_saveexec_b32 s10, s10
  488c: s_cbranch_execz 0x64                                 ; -> L_4a20
  4890: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  4898: s_load_dwordx4 s[4:7], s[8:9], 0x540
  48a0: s_load_dwordx4 s[12:15], s[8:9], 0x1640
  48a8: s_waitcnt lgkmcnt(0)
  48ac: buffer_load_dword v6, v6, s[4:7], 0 idxen offset:12
  48b4: v_nop
  48b8: s_buffer_load_dword s4, s[12:15], 0x1ec
  48c0: s_mov_b32 s12, exec_lo
  48c4: s_waitcnt lgkmcnt(0)
  48c8: v_sub_f32_e64 v16, 1.0, s4
  48d0: s_waitcnt vmcnt(0)
  48d4: v_lshrrev_b32_e32 v14, 16, v6
  48d8: buffer_load_dword v15, v14, s[0:3], 0 idxen offset:4
  48e0: s_waitcnt vmcnt(0)
  48e4: v_cvt_f32_ubyte3_e32 v6, v15
  48e8: v_mul_legacy_f32_e32 v6, 0x3b808081, v6              ; 0x3b808081=0.003921569f
  48f0: v_mul_legacy_f32_e32 v6, v16, v6
  48f4: v_cmpx_ne_u32_e32 0, v6
  48f8: s_cbranch_execz 73                                   ; -> L_4a20
  48fc: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  4904: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  490c: v_mul_legacy_f32_e32 v21, 0x3f372474, v12            ; 0x3f372474=0.7154f
  4914: v_fmac_f32_e32 v21, 0x3e59999a, v11                  ; 0x3e59999a=0.2125f
  491c: v_fmac_f32_e32 v21, 0x3d93a92a, v10                  ; 0x3d93a92a=0.0721f
  4924: s_waitcnt lgkmcnt(0)
  4928: buffer_load_dword v18, v14, s[0:3], 0 idxen offset:20
  4930: v_lshrrev_b32_e32 v14, 2, v15
  4934: s_load_dwordx4 s[0:3], s[8:9], 0x300
  493c: v_and_b32_e32 v14, 14, v14
  4940: v_add_nc_u32_e32 v14, 14, v14
  4944: buffer_load_dwordx3 v[23:25], v14, s[4:7], 0 idxen
  494c: s_waitcnt lgkmcnt(0)
  4950: s_buffer_load_dword s13, s[0:3], 0x608
  4958: s_buffer_load_dwordx4 s[0:3], s[4:7], 0xb0
  4960: v_nop
  4964: s_buffer_load_dwordx4 s[4:7], s[4:7], 0xd0
  496c: s_waitcnt lgkmcnt(0)
  4970: v_fma_f32 v5, s4, v5, s5
  4978: s_waitcnt vmcnt(1)
  497c: v_add_f32_e32 v13, v18, v13
  4980: v_mul_legacy_f32_e64 v18, s0, s13
  4988: v_add_f32_e32 v13, v18, v13
  498c: v_mul_legacy_f32_e32 v18, 0.15915494, v13
  4990: v_trunc_f32_e32 v18, v18
  4994: s_waitcnt vmcnt(0)
  4998: v_mul_legacy_f32_e32 v14, v23, v6
  499c: v_mul_legacy_f32_e32 v15, v24, v6
  49a0: v_mul_legacy_f32_e32 v6, v25, v6
  49a4: v_fma_f32 v13, v13, 0.15915494, -v18
  49ac: v_sub_f32_e64 v18, 1.0, s6
  49b4: v_sin_f32_e32 v13, v13
  49b8: v_fma_f32 v18, |v13|, v18, s6
  49c0: v_max_f32_e32 v18, 0x3c23d70a, v18                   ; 0x3c23d70a=0.01f
  49c8: v_rcp_f32_e32 v18, v18
  49cc: v_mul_legacy_f32_e64 v13, |v13|, v18
  49d4: v_mul_legacy_f32_e32 v18, v5, v5
  49d8: v_madak_f32 v5, -2.0, v5, 0x40400000                 ; 0x40400000=3f
  49e0: v_mul_legacy_f32_e32 v14, v14, v13
  49e4: v_mul_legacy_f32_e32 v15, v15, v13
  49e8: v_mul_legacy_f32_e64 v5, v18, v5 clamp
  49f0: v_mul_legacy_f32_e32 v6, v6, v13
  49f4: v_max_f32_e32 v18, 0x3e4ccccd, v21                   ; 0x3e4ccccd=0.2f
  49fc: v_mul_legacy_f32_e32 v15, v15, v5
  4a00: v_mul_legacy_f32_e32 v14, v14, v5
  4a04: v_mul_legacy_f32_e32 v5, v6, v5
  4a08: v_mul_legacy_f32_e32 v15, s3, v15
  4a0c: v_mul_legacy_f32_e32 v21, s3, v14
  4a10: v_mul_legacy_f32_e32 v19, s3, v5
  4a14: v_fmac_f32_e32 v8, v15, v18
  4a18: v_fmac_f32_e32 v7, v21, v18
  4a1c: v_fmac_f32_e32 v9, v19, v18
L_4a20:
  4a20: s_mov_b32 exec_lo, s10
  4a24: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  4a2c: v_mul_legacy_f32_e32 v5, 0x3f372474, v12             ; 0x3f372474=0.7154f
  4a34: v_mul_legacy_f32_e32 v13, s11, v7
  4a38: v_mul_legacy_f32_e32 v16, s11, v9
  4a3c: v_fmac_f32_e32 v5, 0x3e59999a, v11                   ; 0x3e59999a=0.2125f
  4a44: v_fmac_f32_e32 v5, 0x3d93a92a, v10                   ; 0x3d93a92a=0.0721f
  4a4c: v_sub_f32_e32 v15, v5, v12
  4a50: v_sub_f32_e32 v6, v5, v11
  4a54: v_sub_f32_e32 v19, v5, v10
  4a58: s_waitcnt lgkmcnt(0)
  4a5c: s_buffer_load_dword s0, s[0:3], 64
  4a64: v_fmac_f32_e32 v12, v15, v17
  4a68: v_fmac_f32_e32 v11, v6, v17
  4a6c: v_mul_legacy_f32_e32 v15, s11, v8
  4a70: v_fmac_f32_e32 v10, v19, v17
  4a74: s_movk_i32 s1, 0xffc
  4a78: v_mul_legacy_f32_e32 v6, s11, v12
  4a7c: v_mul_legacy_f32_e32 v19, s11, v11
  4a80: v_mul_legacy_f32_e32 v10, s11, v10
  4a84: v_mul_legacy_f32_e32 v3, v6, v3
  4a88: v_mul_legacy_f32_e32 v2, v19, v2
  4a8c: v_min_f32_e32 v11, 0x477fe000, v19                   ; 0x477fe000=65504f
  4a94: v_mul_legacy_f32_e32 v4, v10, v4
  4a98: v_min_f32_e32 v12, 0x477fe000, v6                    ; 0x477fe000=65504f
  4aa0: v_min_f32_e32 v14, 0x477fe000, v10                   ; 0x477fe000=65504f
  4aa8: v_mad_legacy_f32 v8, s11, v8, v3
  4ab0: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  4ab8: v_cvt_f16_f32_e32 v11, v11
  4abc: s_waitcnt lgkmcnt(0)
  4ac0: v_fmac_f32_e32 v15, s0, v6
  4ac4: v_fmac_f32_e32 v13, s0, v19
  4ac8: v_fmac_f32_e32 v16, s0, v10
  4acc: v_mad_legacy_f32 v6, s11, v9, v4
  4ad4: v_cvt_f16_f32_e32 v12, v12
  4ad8: v_mul_legacy_f32_e32 v15, 0x3f372474, v15            ; 0x3f372474=0.7154f
  4ae0: v_cvt_f16_f32_e32 v14, v14
  4ae4: v_lshlrev_b32_e32 v11, 17, v11
  4ae8: v_lshlrev_b32_e32 v12, 7, v12
  4aec: v_fmac_f32_e32 v15, 0x3e59999a, v13                  ; 0x3e59999a=0.2125f
  4af4: v_mad_legacy_f32 v13, s11, v7, v2
  4afc: v_lshrrev_b16 v14, 3, v14
  4b04: v_and_b32_e32 v11, 0xffc00000, v11
  4b0c: v_and_b32_e32 v12, 0x3ff000, v12
  4b14: v_fmac_f32_e32 v15, 0x3d93a92a, v16                  ; 0x3d93a92a=0.0721f
  4b1c: v_and_b32_sdwa v5, s1, v14 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  4b24: s_nop 0
  4b28: s_nop 0
  4b2c: v_cvt_pkrtz_f16_f32_e32 v2, v13, v8
  4b30: v_cvt_pkrtz_f16_f32_e32 v3, v6, v15
  4b34: exp mrt0 v2, v2, v3, v3 compr
  4b3c: v_or3_b32 v9, v12, v11, v5
  4b44: s_nop 0
  4b48: s_nop 0
  4b4c: v_cvt_pkrtz_f16_f32_e32 v4, v9, v9
  4b50: s_nop 0
  4b54: exp mrt1 v4, v4, off, off done compr vm
  4b5c: s_endpgm
