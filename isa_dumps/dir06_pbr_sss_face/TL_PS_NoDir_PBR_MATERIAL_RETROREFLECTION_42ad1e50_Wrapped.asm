; ============================================================================
; SHADER: TL_PS_NoDir_PBR_MATERIAL_RETROREFLECTION_42ad1e50_Wrapped
; STAGE:  PS | WAVE: 32 | CODE: 0xf20..0x5928 (18952B, header) | INSNS: 3485 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (52 entries):
;   sampler root=immediate_sampler slot=13 sgpr=s0  tbl_off=0x000 (  0) reg= 13 stride=0 dw=4
;   sampler root=immediate_sampler slot= 5 sgpr=s0  tbl_off=0x000 (  0) reg=  8 stride=0 dw=4
;   sampler root=immediate_sampler slot=10 sgpr=s0  tbl_off=0x000 (  0) reg=  2 stride=0 dw=4
;   sampler root=immediate_sampler slot=20 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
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
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x488 (1160) reg=232 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x490 (1168) reg=116 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4c8 (1224) reg= 24 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4d8 (1240) reg=101 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4e0 (1248) reg=111 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x500 (1280) reg= 49 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x520 (1312) reg=102 stride=4 dw=8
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
  000c: v_cvt_u32_f32_e32 v56, v3
  0010: s_load_dwordx8 s[0:7], s[8:9], 0x1240
  0018: v_cvt_u32_f32_e32 v57, v2
  001c: s_mov_b32 s11, 0
  0020: s_load_dwordx4 s[64:67], s[8:9], 0x300
  0028: s_load_dwordx4 s[56:59], s[10:11], 0x80
  0030: s_load_dwordx8 s[16:23], s[8:9], 0x6c0
  0038: v_lshrrev_b32_e32 v2, 4, v56
  003c: v_cvt_f32_u32_e32 v53, v56
  0040: v_cvt_f32_u32_e32 v52, v57
  0044: v_and_b32_e32 v23, 15, v56
  0048: s_mov_b32 s15, 0
  004c: v_lshlrev_b32_e64 v23, v23, 1
  0054: s_waitcnt lgkmcnt(0)
  0058: image_load v[6:9], [v57,v56], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0064: s_buffer_load_dwordx4 s[60:63], s[56:59], 68
  006c: s_buffer_load_dwordx2 s[12:13], s[64:67], 0x384
  0074: s_load_dwordx8 s[48:55], s[8:9], 0xfa0
  007c: v_nop
  0080: s_load_dwordx8 s[0:7], s[8:9], 0x7a0
  0088: s_load_dwordx8 s[24:31], s[8:9], 0x920
  0090: s_load_dwordx8 s[40:47], s[8:9], 0xbc0
  0098: s_load_dwordx8 s[32:39], s[8:9], 0xf80
  00a0: s_buffer_load_dword s64, s[64:67], 0x70c
  00a8: s_waitcnt lgkmcnt(0)
  00ac: s_add_i32 s12, s12, -1
  00b0: image_load v[12:14], [v57,v56], s[48:55] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  00bc: image_load v11, [v57,v56], s[16:23] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  00c8: s_add_i32 s13, s13, -1
  00cc: v_min_u32_e32 v15, s12, v57
  00d0: v_min_u32_e32 v16, s13, v2
  00d4: image_load v[18:21], [v57,v56], s[40:47] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00e0: image_load v[2:5], [v57,v56], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00ec: image_load v10, v[15:16], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00f4: image_load v15, [v57,v56], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0100: s_buffer_load_dwordx4 s[16:19], s[56:59], 16
  0108: v_nop
  010c: s_buffer_load_dwordx8 s[0:7], s[56:59], 28
  0114: s_waitcnt lgkmcnt(0)
  0118: s_and_b32 s6, s64, 0x200000
  0120: s_cmp_eq_u32 s6, 0
  0124: s_cselect_b32 s72, exec_lo, 0
  0128: s_waitcnt vmcnt(6)
  012c: v_mul_legacy_f32_e32 v7, 0x437f0000, v7              ; 0x437f0000=255f
  0134: v_mul_legacy_f32_e32 v8, 0x437f0000, v8              ; 0x437f0000=255f
  013c: v_mul_legacy_f32_e32 v9, 0x437f0000, v9              ; 0x437f0000=255f
  0144: v_cvt_u32_f32_e32 v7, v7
  0148: v_cvt_u32_f32_e32 v8, v8
  014c: v_lshl_or_b32 v7, v8, 8, v7
  0154: v_cvt_u32_f32_e32 v8, v9
  0158: v_lshl_or_b32 v8, v8, 16, v7
  0160: v_and_b32_e32 v7, 0xfff, v7
  0168: v_bfe_u32 v8, v8, 12, 12
  0170: v_cvt_f32_u32_e32 v7, v7
  0174: s_waitcnt vmcnt(5)
  0178: v_mul_legacy_f32_e32 v13, 0x437f0000, v13            ; 0x437f0000=255f
  0180: v_cvt_f32_u32_e32 v8, v8
  0184: v_fma_f32 v7, 0x3a000801, v7, -1.0                   ; 0x3a000801=0.0004884005f
  0190: s_waitcnt vmcnt(4)
  0194: v_lshrrev_b32_e32 v26, 3, v11
  0198: v_mul_legacy_f32_e32 v14, 0x437f0000, v14            ; 0x437f0000=255f
  01a0: s_waitcnt vmcnt(3)
  01a4: v_fma_f32 v32, -v19, v19, 2.0
  01ac: v_fma_f32 v8, 0x3a000801, v8, -1.0                   ; 0x3a000801=0.0004884005f
  01b8: v_sub_f32_e64 v9, 1.0, |v7|
  01c0: v_mul_legacy_f32_e32 v19, v19, v19
  01c4: v_cvt_u32_f32_e32 v14, v14
  01c8: v_cvt_u32_f32_e32 v13, v13
  01cc: v_cmp_le_f32_e32 vcc_lo, 0, v8
  01d0: v_sub_f32_e64 v9, v9, |v8|
  01d8: s_waitcnt vmcnt(1)
  01dc: v_and_b32_e32 v23, v10, v23
  01e0: v_mul_legacy_f32_e32 v19, v19, v32
  01e4: v_sub_f32_e32 v29, 1.0, v12
  01e8: v_max_f32_e64 v16, -v9, -v9 clamp
  01f0: v_cndmask_b32_e64 v17, v16, -v16, vcc_lo
  01f8: v_cmp_le_f32_e32 vcc_lo, 0, v7
  01fc: v_add_f32_e32 v8, v17, v8
  0200: v_cndmask_b32_e64 v16, v16, -v16, vcc_lo
  0208: v_add_f32_e32 v17, 0.5, v52
  020c: v_add_f32_e32 v33, v16, v7
  0210: v_mul_legacy_f32_e32 v7, v8, v8
  0214: v_add_f32_e32 v16, 0.5, v53
  0218: v_add_f32_e32 v25, v17, v17
  021c: v_fmac_f32_e32 v7, v33, v33
  0220: v_add_f32_e32 v24, v16, v16
  0224: v_fma_f32 v34, v25, s62, -1.0
  022c: v_and_b32_e32 v25, 1, v26
  0230: v_sub_f32_e32 v26, 1.0, v6
  0234: v_fmac_f32_e32 v7, v9, v9
  0238: v_fma_f32 v24, -v24, s63, 1.0
  0240: s_waitcnt vmcnt(0)
  0244: v_and_b32_e32 v6, 0x7fffffff, v15
  024c: v_cmp_eq_u32_e32 vcc_lo, 1, v25
  0250: v_mov_b32_e32 v25, 0
  0254: v_rsq_f32_e32 v30, v7
  0258: v_fma_f32 v28, s1, v24, s2
  0260: v_fma_f32 v27, v24, s17, s18
  0268: v_fma_f32 v31, s4, v24, s5
  0270: v_mul_legacy_f32_e32 v24, 0x437f0000, v5             ; 0x437f0000=255f
  0278: v_fma_f32 v5, -v18, v18, 2.0
  0280: v_mul_legacy_f32_e32 v7, v18, v18
  0284: v_fma_f32 v18, -v20, v20, 2.0
  028c: v_mul_legacy_f32_e32 v20, v20, v20
  0290: v_fmac_f32_e32 v28, s0, v34
  0294: v_fmac_f32_e32 v31, s3, v34
  0298: v_fmac_f32_e32 v27, s16, v34
  029c: v_cvt_u32_f32_e32 v10, v24
  02a0: v_mul_legacy_f32_e32 v18, v20, v18
  02a4: v_mul_legacy_f32_e32 v20, v7, v5
  02a8: v_mul_legacy_f32_e32 v7, v30, v9
  02ac: v_mul_legacy_f32_e32 v9, v8, v30
  02b0: v_lshl_or_b32 v5, v14, 8, v13
  02b8: v_cndmask_b32_e64 v50, 0, 1.0, vcc_lo
  02c0: v_cmp_ne_u32_e64 s0, 0, v23
  02c8: v_mul_legacy_f32_e32 v8, v33, v30
  02cc: s_and_b32 s1, exec_lo, s72
  02d0: s_mov_b32 vcc_lo, s1
  02d4: s_cbranch_vccnz 34                                   ; -> L_0360
  02d8: v_and_b32_e32 v12, 7, v11
  02dc: s_mov_b32 s2, exec_lo
  02e0: v_cmpx_eq_u32_e32 2, v12
  02e4: v_bfe_u32 v12, v10, 7, 1
  02ec: v_cvt_f32_ubyte0_e32 v25, v12
  02f0: s_andn2_b32 exec_lo, s2, exec_lo
  02f4: s_cbranch_execz 25                                   ; -> L_035c
  02f8: v_and_b32_e32 v13, 3, v11
  02fc: v_cmp_eq_u32_e32 vcc_lo, 0, v12
  0300: v_mov_b32_e32 v25, 0
  0304: v_cmp_eq_u32_e64 s1, 1, v13
  030c: s_or_b32 s1, vcc_lo, s1
  0310: s_and_saveexec_b32 s1, s1
  0314: s_cbranch_execz 17                                   ; -> L_035c
  0318: s_load_dwordx4 s[4:7], s[8:9], 0x540
  0320: s_waitcnt lgkmcnt(0)
  0324: buffer_load_dword v12, v5, s[4:7], 0 idxen offset:12
  032c: v_nop
  0330: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  0338: s_waitcnt vmcnt(0)
  033c: v_lshrrev_b32_e32 v12, 16, v12
  0340: s_waitcnt lgkmcnt(0)
  0344: buffer_load_dword v12, v12, s[4:7], 0 idxen offset:24
  034c: s_waitcnt vmcnt(0)
  0350: v_cvt_f32_ubyte0_e32 v12, v12
  0354: v_mul_legacy_f32_e32 v25, 0x3b808081, v12            ; 0x3b808081=0.003921569f
L_035c:
  035c: s_mov_b32 exec_lo, s2
L_0360:
  0360: s_load_dwordx4 s[24:27], s[10:11], 0x180
  0368: s_buffer_load_dwordx8 s[16:23], s[56:59], 28
  0370: v_mov_b32_e32 v51, 0
  0374: s_waitcnt lgkmcnt(0)
  0378: v_sub_f32_e64 v55, s23, s22
  0380: v_mul_legacy_f32_e64 v54, s23, s22
  0388: v_fma_f32 v6, v55, v6, s22
  0390: v_rcp_f32_e32 v15, v6
  0394: v_mul_legacy_f32_e32 v6, v54, v15
  0398: v_mul_legacy_f32_e32 v13, v6, v27
  039c: v_mul_legacy_f32_e32 v15, v6, v28
  03a0: v_mul_legacy_f32_e32 v14, v6, v31
  03a4: s_and_saveexec_b32 s12, s0
  03a8: s_cbranch_execz 70                                   ; -> L_04c4
  03ac: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  03b4: s_buffer_load_dword s13, s[24:27], 0xc8
  03bc: s_waitcnt lgkmcnt(0)
  03c0: s_buffer_load_dword s28, s[0:3], 0x930
  03c8: s_waitcnt lgkmcnt(0)
  03cc: s_mov_b32 null, 0
  03d0: v_cmp_lg_f32_e64 s0, s28, -1.0
  03d8: s_and_b32 vcc_lo, exec_lo, s0
  03dc: s_cbranch_vccnz 5                                    ; -> L_03f4
  03e0: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  03e8: s_waitcnt lgkmcnt(0)
  03ec: s_buffer_load_dword s28, s[0:3], 0x74c
L_03f4:
  03f4: s_load_dwordx8 s[0:7], s[8:9], 0x1480
  03fc: s_load_dwordx8 s[16:23], s[8:9], 0xa60
  0404: v_mov_b32_e32 v22, 0xc47a0000                        ; 0xc47a0000=-1000f
  040c: s_waitcnt lgkmcnt(0)
  0410: image_load v12, [v57,v56], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  041c: image_load v23, [v57,v56], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0428: s_waitcnt vmcnt(1)
  042c: v_cmp_lt_f32_e32 vcc_lo, 0, v12
  0430: s_waitcnt vmcnt(0)
  0434: s_mov_b32 null, 0
  0438: v_cmp_lt_f32_e64 s0, 0, v23
  0440: s_or_b32 s0, vcc_lo, s0
  0444: s_and_saveexec_b32 s16, s0
  0448: s_cbranch_execz 21                                   ; -> L_04a0
  044c: s_mov_b32 s17, exec_lo
  0450: v_cmpx_gt_f32_e32 v23, v12
  0454: s_cbranch_execz 7                                    ; -> L_0474
  0458: s_load_dwordx4 s[0:3], s[8:9], 0x300
  0460: s_waitcnt lgkmcnt(0)
  0464: s_buffer_load_dword s0, s[0:3], 0x370
  046c: s_waitcnt lgkmcnt(0)
  0470: v_mov_b32_e32 v22, s0
L_0474:
  0474: s_andn2_b32 exec_lo, s17, exec_lo
  0478: s_cbranch_execz 9                                    ; -> L_04a0
  047c: s_buffer_load_dwordx8 s[0:7], s[56:59], 28
  0484: s_waitcnt lgkmcnt(0)
  0488: v_fma_f32 v12, v55, v12, s6
  0490: v_rcp_f32_e32 v12, v12
  0494: v_mul_legacy_f32_e32 v12, v54, v12
  0498: v_fma_f32 v22, v12, v31, -s13
L_04a0:
  04a0: s_mov_b32 exec_lo, s16
  04a4: v_cmp_lg_f32_e32 vcc_lo, 0xc47a0000, v22             ; 0xc47a0000=-1000f
  04ac: v_cndmask_b32_e32 v12, s28, v22, vcc_lo
  04b0: v_sub_f32_e32 v22, s13, v14
  04b4: v_add_f32_e32 v12, v22, v12
  04b8: v_max3_f32 v51, v12, 0, 0x38d1b717                   ; 0x38d1b717=0.0001f
L_04c4:
  04c4: s_mov_b32 exec_lo, s12
  04c8: v_and_b32_e32 v12, 7, v11
  04cc: v_and_b32_e32 v10, 0x9f, v10
  04d4: v_mov_b32_e32 v22, v7
  04d8: v_mov_b32_e32 v24, v9
  04dc: v_mov_b32_e32 v23, v8
  04e0: v_cmp_ne_u32_e32 vcc_lo, 2, v12
  04e4: v_cmp_eq_u32_e64 s0, 0x89, v10
  04f0: s_and_b32 s0, vcc_lo, s0
  04f4: s_and_saveexec_b32 s4, s0
  04f8: s_cbranch_execz 65                                   ; -> L_0600
  04fc: v_mul_legacy_f32_e32 v10, v28, v28
  0500: s_load_dwordx4 s[0:3], s[8:9], 0x300
  0508: v_fmac_f32_e32 v10, v27, v27
  050c: v_fmac_f32_e32 v10, v31, v31
  0510: v_rsq_f32_e32 v10, v10
  0514: s_waitcnt lgkmcnt(0)
  0518: s_buffer_load_dword s0, s[0:3], 0x630
  0520: v_mul_legacy_f32_e32 v22, v10, v28
  0524: v_mul_legacy_f32_e32 v23, v10, v27
  0528: v_mul_legacy_f32_e32 v10, v10, v31
  052c: v_mul_legacy_f32_e32 v30, v9, v22
  0530: v_mul_legacy_f32_e32 v35, v23, v7
  0534: v_mul_legacy_f32_e32 v33, v10, v9
  0538: v_fma_f32 v24, v8, -v23, -v30
  0540: v_fmac_f32_e64 v24, -v7, v10
  0548: v_fma_f32 v10, v10, v8, -v35
  0550: v_sub_f32_e64 v24, 1.0, v24 clamp
  0558: v_mul_legacy_f32_e32 v35, v10, v8
  055c: v_mul_legacy_f32_e32 v24, v24, v24
  0560: v_mul_legacy_f32_e32 v30, v24, v24
  0564: v_mul_legacy_f32_e32 v30, v30, v30
  0568: v_mul_legacy_f32_e32 v24, v30, v24
  056c: v_mul_legacy_f32_e32 v30, v22, v8
  0570: v_fma_f32 v22, v22, v7, -v33
  0578: v_mul_legacy_f32_e32 v33, v10, v9
  057c: s_waitcnt lgkmcnt(0)
  0580: v_mul_legacy_f32_e32 v39, s0, v24
  0584: v_fma_f32 v30, v23, v9, -v30
  058c: v_fma_f32 v34, v22, v9, -v35
  0594: v_fmac_f32_e32 v33, v22, v8
  0598: v_mul_legacy_f32_e32 v32, 0.15915494, v39
  059c: v_mul_legacy_f32_e32 v24, v30, v9
  05a0: v_fmac_f32_e32 v33, v30, v7
  05a4: v_trunc_f32_e32 v32, v32
  05a8: v_mul_legacy_f32_e32 v42, v33, v22
  05ac: v_mul_legacy_f32_e32 v35, v33, v30
  05b0: v_fma_f32 v23, v39, 0.15915494, -v32
  05b8: v_mul_legacy_f32_e32 v39, v22, v7
  05bc: v_sin_f32_e32 v37, v23
  05c0: v_cos_f32_e32 v38, v23
  05c4: v_fma_f32 v23, v10, v7, -v24
  05cc: v_fma_f32 v24, v30, v8, -v39
  05d4: v_mul_legacy_f32_e32 v10, v33, v10
  05d8: v_mul_legacy_f32_e32 v22, v37, v34
  05dc: v_mul_legacy_f32_e32 v23, v37, v23
  05e0: v_mul_legacy_f32_e32 v24, v37, v24
  05e4: v_sub_f32_e32 v33, 1.0, v38
  05e8: v_fmac_f32_e32 v23, v38, v8
  05ec: v_fmac_f32_e32 v24, v38, v9
  05f0: v_fmac_f32_e32 v22, v38, v7
  05f4: v_fmac_f32_e32 v23, v42, v33
  05f8: v_fmac_f32_e32 v24, v10, v33
  05fc: v_fmac_f32_e32 v22, v35, v33
L_0600:
  0600: s_mov_b32 exec_lo, s4
  0604: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  060c: s_buffer_load_dwordx4 s[48:51], s[24:27], 0xc0
  0614: s_waitcnt lgkmcnt(0)
  0618: s_buffer_load_dwordx4 s[64:67], s[0:3], 0x730
  0620: s_buffer_load_dword s12, s[0:3], 0x73c
  0628: s_buffer_load_dwordx4 s[52:55], s[0:3], 0x740
  0630: v_subrev_f32_e32 v10, s48, v13
  0634: v_subrev_f32_e32 v58, s49, v15
  0638: s_waitcnt lgkmcnt(0)
  063c: v_mov_b32_e32 v30, s66
  0640: v_mov_b32_e32 v32, s65
  0644: v_mov_b32_e32 v33, s54
  0648: v_mov_b32_e32 v34, s53
  064c: v_mov_b32_e32 v36, s52
  0650: v_mov_b32_e32 v35, s64
  0654: s_and_b32 s0, s12, 8
  0658: s_cmp_eq_u32 s0, 0
  065c: s_cbranch_scc1 95                                    ; -> L_07dc
  0660: s_load_dwordx4 s[0:3], s[8:9], 0x1680
  0668: s_movk_i32 s68, 0x92
  066c: s_mov_b32 s69, 0xc00000
  0674: s_mov_b32 s70, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  067c: s_mov_b32 s71, 0
  0680: s_waitcnt lgkmcnt(0)
  0684: s_buffer_load_dwordx8 s[0:7], s[0:3], null
  068c: s_load_dwordx8 s[88:95], s[8:9], 0x860
  0694: s_load_dwordx8 s[32:39], s[8:9], 0xe80
  069c: s_load_dwordx8 s[24:31], s[8:9], 0x6e0
  06a4: s_load_dwordx8 s[40:47], s[8:9], 0x1380
  06ac: s_waitcnt lgkmcnt(0)
  06b0: v_rcp_f32_e32 v30, s6
  06b4: v_subrev_f32_e32 v35, s4, v10
  06b8: v_subrev_f32_e32 v39, s5, v58
  06bc: v_subrev_f32_e32 v43, s0, v10
  06c0: v_subrev_f32_e32 v47, s1, v58
  06c4: v_rcp_f32_e32 v32, s7
  06c8: v_mul_legacy_f32_e64 v48, s7, 0.5
  06d0: v_rcp_f32_e32 v33, s2
  06d4: v_mul_legacy_f32_e32 v40, v35, v30
  06d8: v_mul_legacy_f32_e64 v30, s6, 0.5
  06e0: v_rcp_f32_e32 v34, s3
  06e4: v_fma_f32 v41, -v39, v32, 1.0
  06ec: v_mul_legacy_f32_e32 v44, v43, v33
  06f0: v_rcp_f32_e32 v49, v30
  06f4: v_subrev_f32_e32 v30, v30, v10
  06f8: v_fma_f32 v45, -v47, v34, 1.0
  0700: image_sample_lz v[32:35], v[40:41], s[32:39], s[68:71] dmask:0xf dim:SQ_RSRC_IMG_2D
  0708: v_rcp_f32_e32 v59, v48
  070c: v_subrev_f32_e32 v48, v48, v58
  0710: v_subrev_f32_e32 v30, s4, v30
  0714: image_sample_lz v[36:39], v[44:45], s[88:95], s[68:71] dmask:0xf dim:SQ_RSRC_IMG_2D
  071c: image_sample_lz v[40:43], v[40:41], s[40:47], s[68:71] dmask:0xf dim:SQ_RSRC_IMG_2D
  0724: image_sample_lz v[44:47], v[44:45], s[24:31], s[68:71] dmask:0xf dim:SQ_RSRC_IMG_2D
  072c: v_subrev_f32_e32 v48, s5, v48
  0730: v_mul_legacy_f32_e64 v30, |v30|, v49 clamp
  0738: v_mul_legacy_f32_e64 v48, |v48|, v59 clamp
  0740: v_max_f32_e32 v30, v30, v48
  0744: v_add_f32_e32 v30, 0xbf4ccccd, v30                   ; 0xbf4ccccd=-0.8f
  074c: v_mul_legacy_f32_e64 v30, 0x40a00001, v30 clamp      ; 0x40a00001=5f
  0758: v_madak_f32 v48, -2.0, v30, 0x40400000               ; 0x40400000=3f
  0760: v_mul_legacy_f32_e32 v30, v30, v30
  0764: v_mul_legacy_f32_e32 v30, v30, v48
  0768: s_waitcnt vmcnt(2)
  076c: v_sub_f32_e32 v36, v36, v32
  0770: v_sub_f32_e32 v37, v37, v33
  0774: v_sub_f32_e32 v38, v38, v34
  0778: v_sub_f32_e32 v39, v39, v35
  077c: s_waitcnt vmcnt(0)
  0780: v_sub_f32_e32 v44, v44, v40
  0784: v_sub_f32_e32 v45, v45, v41
  0788: v_sub_f32_e32 v46, v46, v42
  078c: v_sub_f32_e32 v47, v47, v43
  0790: v_fmac_f32_e32 v32, v30, v36
  0794: v_fma_f32 v36, v30, v39, v35
  079c: v_fmac_f32_e32 v33, v30, v37
  07a0: v_fmac_f32_e32 v34, v30, v38
  07a4: v_fma_f32 v37, v30, v44, v40
  07ac: v_fma_f32 v38, v30, v45, v41
  07b4: v_fma_f32 v39, v30, v47, v43
  07bc: v_fma_f32 v40, v30, v46, v42
  07c4: v_mul_legacy_f32_e32 v35, v32, v36
  07c8: v_mul_legacy_f32_e32 v32, v33, v36
  07cc: v_mul_legacy_f32_e32 v30, v34, v36
  07d0: v_mul_legacy_f32_e32 v36, v37, v39
  07d4: v_mul_legacy_f32_e32 v34, v38, v39
  07d8: v_mul_legacy_f32_e32 v33, v40, v39
L_07dc:
  07dc: s_and_b32 s0, s12, 40
  07e0: s_cmp_lg_u32 s0, 40
  07e4: s_cbranch_scc1 6                                     ; -> L_0800
  07e8: v_mul_legacy_f32_e32 v35, s64, v35
  07ec: v_mul_legacy_f32_e32 v32, s65, v32
  07f0: v_mul_legacy_f32_e32 v30, s66, v30
  07f4: v_mul_legacy_f32_e32 v36, s52, v36
  07f8: v_mul_legacy_f32_e32 v34, s53, v34
  07fc: v_mul_legacy_f32_e32 v33, s54, v33
L_0800:
  0800: s_and_b32 s0, s12, 16
  0804: s_cmp_eq_u32 s0, 0
  0808: s_cbranch_scc1 18                                    ; -> L_0854
  080c: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  0814: s_waitcnt lgkmcnt(0)
  0818: s_buffer_load_dwordx8 s[0:7], s[0:3], 0x700
  0820: s_waitcnt lgkmcnt(0)
  0824: v_sub_f32_e32 v37, s0, v35
  0828: v_sub_f32_e32 v38, s1, v32
  082c: v_sub_f32_e32 v39, s2, v30
  0830: v_sub_f32_e32 v43, s4, v36
  0834: v_sub_f32_e32 v41, s5, v34
  0838: v_sub_f32_e32 v42, s6, v33
  083c: v_fmac_f32_e32 v35, s3, v37
  0840: v_fmac_f32_e32 v32, s3, v38
  0844: v_fmac_f32_e32 v30, s3, v39
  0848: v_fmac_f32_e32 v36, s3, v43
  084c: v_fmac_f32_e32 v34, s3, v41
  0850: v_fmac_f32_e32 v33, s3, v42
L_0854:
  0854: v_max_f32_e32 v37, v36, v35
  0858: v_mul_legacy_f32_e32 v35, 0x41700000, v4             ; 0x41700000=15f
  0860: s_load_dwordx8 s[0:7], s[8:9], 0xba0
  0868: s_mov_b32 s13, 0x3d700000                            ; 0x3d700000=0.05859375f
  0870: s_mov_b32 s12, 0x3f700000                            ; 0x3f700000=0.9375f
  0878: v_fma_f32 v36, v2, s13, 0x3b000000                   ; 0x3b000000=0.001953125f
  0884: v_max_f32_e32 v35, 0, v35
  0888: v_fma_f32 v39, v3, s12, 0x3d000000                   ; 0x3d000000=0.03125f
  0894: s_movk_i32 s24, 0x92
  0898: s_mov_b32 s25, 0xc00000
  08a0: v_mov_b32_e32 v38, v36
  08a4: v_floor_f32_e32 v40, v35
  08a8: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  08b0: s_mov_b32 s27, 0
  08b4: v_subrev_f32_e32 v59, s50, v14
  08b8: v_add_f32_e32 v41, 1.0, v40
  08bc: v_fmac_f32_e32 v38, 0x3d800000, v40                  ; 0x3d800000=0.0625f
  08c4: v_fmac_f32_e32 v36, 0x3d800000, v41                  ; 0x3d800000=0.0625f
  08cc: s_waitcnt lgkmcnt(0)
  08d0: image_sample_lz v[45:47], v[38:39], s[0:7], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  08d8: image_sample_lz v[60:62], [v36,v39], s[0:7], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  08e4: v_nop
  08e8: s_load_dwordx4 s[0:3], s[8:9], 0x300
  08f0: v_mul_legacy_f32_e32 v36, v28, v28
  08f4: s_load_dwordx4 s[4:7], s[8:9], 0x2c0
  08fc: v_max_f32_e32 v39, v33, v30
  0900: v_mul_legacy_f32_e32 v30, v29, v21
  0904: v_fract_f32_e32 v21, v35
  0908: v_fmac_f32_e32 v36, v27, v27
  090c: v_max_f32_e32 v38, v34, v32
  0910: v_fmac_f32_e32 v36, v31, v31
  0914: v_rsq_f32_e32 v44, v36
  0918: v_mul_legacy_f32_e32 v36, 0x41840000, v19            ; 0x41840000=16.5f
  0920: s_waitcnt lgkmcnt(0)
  0924: s_buffer_load_dwordx4 s[0:3], s[0:3], 0x634
  092c: s_buffer_load_dword s65, s[4:7], 0x124
  0934: v_fmac_f32_e32 v36, 0x41840000, v20                  ; 0x41840000=16.5f
  093c: v_mul_legacy_f32_e32 v40, v44, v28
  0940: v_mul_legacy_f32_e32 v41, v44, v27
  0944: v_mul_legacy_f32_e32 v42, v44, v31
  0948: v_fmac_f32_e64 v36, 0x41840000, v18 clamp            ; 0x41840000=16.5f
  0954: v_mul_legacy_f32_e32 v43, v40, v9
  0958: v_mul_legacy_f32_e32 v33, v40, v24
  095c: v_sub_f32_e32 v32, 0, v41
  0960: v_sub_f32_e32 v34, 0, v40
  0964: v_fma_f32 v35, v41, v8, v43
  096c: v_fma_f32 v29, -v41, v8, -v43
  0974: v_fma_f32 v43, -v41, v23, -v33
  097c: v_sub_f32_e32 v33, 0, v42
  0980: s_waitcnt lgkmcnt(0)
  0984: v_add_f32_e64 v26, v26, s0 clamp
  098c: v_fmac_f32_e64 v35, v42, v7 mul:2
  0994: v_fmac_f32_e64 v29, -v42, v7
  099c: v_fmac_f32_e64 v43, -v42, v22
  09a4: s_mov_b32 s0, exec_lo
  09a8: v_sub_f32_e32 v48, s1, v26
  09ac: v_mul_legacy_f32_e32 v49, v35, v8
  09b0: v_mul_legacy_f32_e32 v63, v35, v9
  09b4: v_mul_legacy_f32_e32 v64, v35, v7
  09b8: v_max_f32_e64 v35, 0x38d1b717, |v29|                 ; 0x38d1b717=0.0001f
  09c4: v_fmac_f32_e32 v26, s2, v48
  09c8: v_and_b32_e32 v66, 0x7fffffff, v43
  09d0: v_fma_f32 v29, v44, v28, -v63
  09d8: v_fma_f32 v28, v44, v31, -v64
  09e0: v_mul_legacy_f32_e64 v48, s65, s65
  09e8: v_mul_legacy_f32_e32 v65, v26, v26
  09ec: v_fma_f32 v27, v44, v27, -v49
  09f4: v_mul_legacy_f32_e32 v44, v35, v35
  09f8: v_med3_f32 v31, v66, 0x38d1b717, 1.0                 ; 0x38d1b717=0.0001f
  0a04: v_max_f32_e32 v64, 0x3a83126f, v48                   ; 0x3a83126f=0.001f
  0a0c: v_max_f32_e32 v43, 0x3a83126f, v65                   ; 0x3a83126f=0.001f
  0a14: v_readfirstlane_b32 s64, v64
  0a18: v_mul_legacy_f32_e32 v49, v43, v43
  0a1c: v_fma_f32 v63, -v43, v43, 1.0
  0a24: v_fmac_f32_e32 v49, v44, v63
  0a28: s_waitcnt vmcnt(0)
  0a2c: v_sub_f32_e32 v48, v60, v45
  0a30: v_sub_f32_e32 v60, v61, v46
  0a34: v_sub_f32_e32 v61, v62, v47
  0a38: v_add_f32_e32 v62, 0xbda3d70a, v26                   ; 0xbda3d70a=-0.08f
  0a40: v_fma_f32 v48, v48, v21, v45
  0a48: v_fma_f32 v60, v60, v21, v46
  0a50: v_fma_f32 v21, v61, v21, v47
  0a58: v_sqrt_f32_e32 v45, v49
  0a5c: v_mul_legacy_f32_e64 v46, 0x3f8b2164, v62 clamp      ; 0x3f8b2164=1.086957f
  0a68: v_mul_legacy_f32_e32 v47, 0x3ea2f983, v48            ; 0x3ea2f983=0.3183099f
  0a70: v_mul_legacy_f32_e32 v48, 0x3ea2f983, v60            ; 0x3ea2f983=0.3183099f
  0a78: v_mul_legacy_f32_e32 v49, 0x3ea2f983, v21            ; 0x3ea2f983=0.3183099f
  0a80: v_cmpx_lt_f32_e32 0, v51
  0a84: s_cbranch_execz 37                                   ; -> L_0b1c
  0a88: v_sqrt_f32_e32 v20, v20
  0a8c: s_mov_b32 s1, 0x40151eb8                             ; 0x40151eb8=2.33f
  0a94: v_sqrt_f32_e32 v19, v19
  0a98: v_sqrt_f32_e32 v18, v18
  0a9c: v_fma_f32 v21, 0xbea8f5c4, v20, s1                   ; 0xbea8f5c4=-0.33f
  0aa8: v_fma_f32 v51, 0xbea8f5c4, v19, s1                   ; 0xbea8f5c4=-0.33f
  0ab4: v_rcp_f32_e32 v21, v21
  0ab8: v_fma_f32 v60, 0xbea8f5c4, v18, s1                   ; 0xbea8f5c4=-0.33f
  0ac4: v_rcp_f32_e32 v51, v51
  0ac8: s_mov_b32 s1, 0xbea8f5c4                             ; 0xbea8f5c4=-0.33f
  0ad0: v_fma_f32 v20, 0x40151eb8, v20, s1                   ; 0x40151eb8=2.33f
  0adc: v_fma_f32 v19, 0x40151eb8, v19, s1                   ; 0x40151eb8=2.33f
  0ae8: v_rcp_f32_e32 v60, v60
  0aec: v_fma_f32 v18, 0x40151eb8, v18, s1                   ; 0x40151eb8=2.33f
  0af8: v_mul_legacy_f32_e64 v20, v20, v21 clamp
  0b00: v_mul_legacy_f32_e64 v19, v19, v51 clamp
  0b08: v_mul_legacy_f32_e32 v20, v20, v20
  0b0c: v_mul_legacy_f32_e64 v18, v18, v60 clamp
  0b14: v_mul_legacy_f32_e32 v19, v19, v19
  0b18: v_mul_legacy_f32_e32 v18, v18, v18
L_0b1c:
  0b1c: s_mov_b32 exec_lo, s0
  0b20: v_cmp_eq_u32_e64 s0, 0xffff, v5
  0b2c: v_mov_b32_e32 v21, 0
  0b30: s_mov_b32 s1, exec_lo
  0b34: v_cmpx_ne_u32_e32 0xffff, v5
  0b3c: s_cbranch_execz 27                                   ; -> L_0bac
  0b40: s_load_dwordx4 s[4:7], s[8:9], 0x540
  0b48: s_mov_b32 s2, exec_lo
  0b4c: s_waitcnt lgkmcnt(0)
  0b50: buffer_load_dword v21, v5, s[4:7], 0 idxen offset:12
  0b58: v_nop
  0b5c: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  0b64: s_waitcnt vmcnt(0)
  0b68: v_lshrrev_b32_e32 v21, 16, v21
  0b6c: s_waitcnt lgkmcnt(0)
  0b70: buffer_load_dword v21, v21, s[4:7], 0 idxen offset:4
  0b78: s_waitcnt vmcnt(0)
  0b7c: v_lshrrev_b32_e32 v21, 2, v21
  0b80: v_and_b32_e32 v51, 1, v21
  0b84: v_mov_b32_e32 v21, 0
  0b88: v_cmpx_eq_u32_e32 1, v51
  0b8c: s_cbranch_execz 7                                    ; -> L_0bac
  0b90: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0b98: s_waitcnt lgkmcnt(0)
  0b9c: s_buffer_load_dword s3, s[4:7], 0x1ec
  0ba4: s_waitcnt lgkmcnt(0)
  0ba8: v_mov_b32_e32 v21, s3
L_0bac:
  0bac: s_mov_b32 exec_lo, s1
  0bb0: s_load_dwordx8 s[16:23], s[8:9], 0x1400
  0bb8: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0bc0: v_mov_b32_e32 v51, 0
  0bc4: v_mov_b32_e32 v68, v51
  0bc8: s_waitcnt lgkmcnt(0)
  0bcc: image_load v60, [v57,v56], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0bd8: s_buffer_load_dwordx2 s[12:13], s[4:7], 0x1d8
  0be0: s_waitcnt lgkmcnt(0)
  0be4: v_cmp_le_f32_e64 s1, s13, 0
  0bec: v_cmp_le_f32_e64 s2, s12, 0
  0bf4: s_and_b32 s1, s2, s1
  0bf8: s_and_b32 vcc_lo, exec_lo, s1
  0bfc: s_waitcnt vmcnt(0)
  0c00: v_max_f32_e32 v50, v50, v60
  0c04: s_cbranch_vccnz 0x27b                                ; -> L_15f4
  0c08: s_load_dwordx8 s[16:23], s[10:11], 0x120
  0c10: v_add_f32_e32 v51, 1.0, v52
  0c14: v_add_f32_e32 v60, 1.0, v53
  0c18: s_movk_i32 s28, 0x92
  0c1c: s_mov_b32 s29, 0xc00000
  0c24: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0c2c: v_mul_legacy_f32_e32 v51, s62, v51
  0c30: v_mul_legacy_f32_e32 v60, s63, v60
  0c34: s_mov_b32 s31, 0
  0c38: s_waitcnt lgkmcnt(0)
  0c3c: image_gather4_lz v[69:72], [v51,v60], s[16:23], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0c48: s_waitcnt vmcnt(0)
  0c4c: v_bfe_u32 v51, v69, 6, 5
  0c54: v_bfe_u32 v60, v70, 6, 5
  0c5c: v_bfe_u32 v66, v72, 11, 5
  0c64: v_cvt_f32_ubyte0_e32 v51, v51
  0c68: v_cvt_f32_ubyte0_e32 v60, v60
  0c6c: v_mul_legacy_f32_e64 v62, 0x3d042108, v51 clamp      ; 0x3d042108=0.03225806f
  0c78: v_bfe_u32 v51, v71, 6, 5
  0c80: v_mul_legacy_f32_e64 v61, 0x3d042108, v60 clamp      ; 0x3d042108=0.03225806f
  0c8c: v_cmp_lt_f32_e32 vcc_lo, 0, v62
  0c90: v_cvt_f32_ubyte0_e32 v51, v51
  0c94: v_cmp_lt_f32_e64 s1, 0, v61
  0c9c: v_mul_legacy_f32_e64 v60, 0x3d042108, v51 clamp      ; 0x3d042108=0.03225806f
  0ca8: v_bfe_u32 v51, v72, 6, 5
  0cb0: s_or_b32 s1, vcc_lo, s1
  0cb4: v_cmp_lt_f32_e32 vcc_lo, 0, v60
  0cb8: v_cvt_f32_ubyte0_e32 v51, v51
  0cbc: s_or_b32 s1, s1, vcc_lo
  0cc0: v_mul_legacy_f32_e64 v63, 0x3d042108, v51 clamp      ; 0x3d042108=0.03225806f
  0ccc: v_bfe_u32 v51, v69, 11, 5
  0cd4: v_cmp_lt_f32_e32 vcc_lo, 0, v63
  0cd8: v_cvt_f32_ubyte0_e32 v51, v51
  0cdc: s_or_b32 s1, s1, vcc_lo
  0ce0: v_mul_legacy_f32_e64 v64, 0x3d042108, v51 clamp      ; 0x3d042108=0.03225806f
  0cec: v_bfe_u32 v51, v70, 11, 5
  0cf4: v_cvt_f32_ubyte0_e32 v51, v51
  0cf8: v_mul_legacy_f32_e64 v67, 0x3d042108, v51 clamp      ; 0x3d042108=0.03225806f
  0d04: v_bfe_u32 v51, v71, 11, 5
  0d0c: v_cvt_f32_ubyte0_e32 v51, v51
  0d10: v_mul_legacy_f32_e64 v65, 0x3d042108, v51 clamp      ; 0x3d042108=0.03225806f
  0d1c: v_cvt_f32_ubyte0_e32 v51, v66
  0d20: v_mul_legacy_f32_e64 v66, 0x3d042108, v51 clamp      ; 0x3d042108=0.03225806f
  0d2c: s_and_saveexec_b32 s32, s1
  0d30: s_cbranch_execz 0x110                                ; -> L_1174
  0d34: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  0d3c: v_add_f32_e64 v51, s61, -1.0
  0d44: v_add_f32_e64 v68, s60, -1.0
  0d4c: v_and_b32_e32 v56, -2, v56
  0d50: v_and_b32_e32 v57, -2, v57
  0d54: v_max_f32_e32 v75, 0x3727c5ac, v6                    ; 0x3727c5ac=1e-05f
  0d5c: v_cvt_u32_f32_e32 v51, v51
  0d60: v_cvt_u32_f32_e32 v68, v68
  0d64: v_add_nc_u32_e32 v73, 2, v56
  0d68: v_add_nc_u32_e32 v74, 2, v57
  0d6c: v_mul_legacy_f32_e32 v75, 0x3e000000, v75            ; 0x3e000000=0.125f
  0d74: v_and_b32_e32 v70, 63, v70
  0d78: v_min_u32_e32 v57, v68, v57
  0d7c: v_min_u32_e32 v73, v51, v73
  0d80: v_min_u32_e32 v74, v68, v74
  0d84: v_min_u32_e32 v51, v51, v56
  0d88: v_and_b32_e32 v69, 63, v69
  0d8c: v_cvt_f32_ubyte0_e32 v70, v70
  0d90: v_and_b32_e32 v72, 63, v72
  0d94: v_and_b32_e32 v71, 63, v71
  0d98: s_waitcnt lgkmcnt(0)
  0d9c: image_load v56, [v74,v73], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0da8: image_load v68, [v57,v51], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0db4: image_load v57, [v57,v73], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0dc0: image_load v51, [v74,v51], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0dcc: v_nop
  0dd0: s_buffer_load_dwordx8 s[16:23], s[56:59], 28
  0dd8: v_mul_legacy_f32_e32 v73, 0.5, v52
  0ddc: v_mul_legacy_f32_e32 v74, 0.5, v53
  0de0: v_cvt_f32_ubyte0_e32 v69, v69
  0de4: v_cvt_f32_ubyte0_e32 v72, v72
  0de8: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0df0: v_fract_f32_e32 v73, v73
  0df4: v_fract_f32_e32 v74, v74
  0df8: v_mul_legacy_f32_e64 v69, 0x3c820821, v69 clamp      ; 0x3c820821=0.01587302f
  0e04: v_sub_f32_e32 v76, 1.0, v73
  0e08: v_sub_f32_e32 v77, 1.0, v74
  0e0c: v_mul_legacy_f32_e32 v78, v74, v73
  0e10: v_mul_legacy_f32_e32 v74, v76, v74
  0e14: v_mul_legacy_f32_e32 v76, v77, v76
  0e18: v_mul_legacy_f32_e32 v73, v77, v73
  0e1c: s_waitcnt lgkmcnt(0)
  0e20: s_buffer_load_dwordx2 s[2:3], s[4:7], 0x1e4
  0e28: s_waitcnt vmcnt(3)
  0e2c: v_fma_f32 v56, v55, v56, s22
  0e34: s_waitcnt vmcnt(2)
  0e38: v_fma_f32 v68, v55, v68, s22
  0e40: s_waitcnt vmcnt(1)
  0e44: v_fma_f32 v57, v55, v57, s22
  0e4c: s_waitcnt vmcnt(0)
  0e50: v_fma_f32 v51, v55, v51, s22
  0e58: v_rcp_f32_e32 v56, v56
  0e5c: v_rcp_f32_e32 v68, v68
  0e60: v_rcp_f32_e32 v57, v57
  0e64: v_fma_f32 v56, v54, v56, -v6
  0e6c: v_rcp_f32_e32 v51, v51
  0e70: v_cmp_lt_f32_e64 s1, |v56|, v75
  0e78: v_fma_f32 v68, v54, v68, -v6
  0e80: v_fma_f32 v57, v54, v57, -v6
  0e88: v_cndmask_b32_e64 v56, 0, 1.0, s1
  0e90: v_cmp_lt_f32_e64 s1, |v68|, v75
  0e98: v_fma_f32 v51, v54, v51, -v6
  0ea0: v_cndmask_b32_e64 v68, 0, 1.0, s1
  0ea8: v_cmp_lt_f32_e64 s1, |v57|, v75
  0eb0: v_mul_legacy_f32_e32 v68, v76, v68
  0eb4: v_cndmask_b32_e64 v57, 0, 1.0, s1
  0ebc: v_cmp_lt_f32_e64 s1, |v51|, v75
  0ec4: v_mul_legacy_f32_e32 v75, v78, v56
  0ec8: v_mul_legacy_f32_e64 v56, 0x3c820821, v70 clamp      ; 0x3c820821=0.01587302f
  0ed4: v_mul_legacy_f32_e32 v70, v74, v57
  0ed8: v_cndmask_b32_e64 v51, 0, 1.0, s1
  0ee0: v_fma_f32 v57, v74, v57, v75
  0ee8: v_mul_legacy_f32_e32 v76, v56, v75
  0eec: v_cvt_f32_ubyte0_e32 v56, v71
  0ef0: v_mul_legacy_f32_e64 v71, 0x3c820821, v72 clamp      ; 0x3c820821=0.01587302f
  0efc: v_fma_f32 v74, v73, v51, v68
  0f04: v_mul_legacy_f32_e32 v51, v73, v51
  0f08: v_fmac_f32_e32 v76, v69, v70
  0f0c: v_mul_legacy_f32_e64 v56, 0x3c820821, v56 clamp      ; 0x3c820821=0.01587302f
  0f18: v_mul_legacy_f32_e32 v61, v61, v75
  0f1c: v_add_f32_e32 v57, v57, v74
  0f20: v_mul_legacy_f32_e32 v67, v67, v75
  0f24: v_fmac_f32_e32 v76, v71, v68
  0f28: s_mov_b32 s1, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  0f30: v_fmac_f32_e32 v61, v62, v70
  0f34: v_rcp_f32_e32 v57, v57
  0f38: v_fmac_f32_e32 v67, v64, v70
  0f3c: v_fmac_f32_e32 v76, v56, v51
  0f40: v_fmac_f32_e32 v61, v63, v68
  0f44: v_fmac_f32_e32 v67, v66, v68
  0f48: v_fmac_f32_e32 v61, v60, v51
  0f4c: v_mul_legacy_f32_e64 v56, v76, v57 clamp
  0f54: v_fmac_f32_e32 v67, v65, v51
  0f58: v_mad_legacy_f32 v60, -v76, v57, 1.0 clamp
  0f60: v_mul_legacy_f32_e64 v51, v61, v57 clamp
  0f68: v_add_f32_e32 v69, 0x3e4ccccd, v56                   ; 0x3e4ccccd=0.2f
  0f70: v_mul_legacy_f32_e64 v57, v67, v57 clamp
  0f78: v_mul_legacy_f32_e32 v51, s12, v51
  0f7c: v_mul_legacy_f32_e32 v69, v69, v69
  0f80: v_mul_legacy_f32_e32 v57, v60, v57
  0f84: v_rcp_f32_e32 v62, v69
  0f88: v_fma_f32 v62, v62, s1, 0xbcea4a8c                   ; 0xbcea4a8c=-0.0286f
  0f94: v_sub_f32_e32 v61, v62, v60
  0f98: s_waitcnt lgkmcnt(0)
  0f9c: v_fma_f32 v61, s3, v61, v60
  0fa4: v_mul_legacy_f32_e32 v68, v51, v61
  0fa8: v_mul_legacy_f32_e32 v51, s13, v57
  0fac: v_cmp_lt_f32_e32 vcc_lo, 0, v68
  0fb0: v_cmp_lt_f32_e64 s1, 0, v51
  0fb8: s_or_b32 s1, vcc_lo, s1
  0fbc: s_and_saveexec_b32 s3, s1
  0fc0: s_cbranch_execz 0x6b                                 ; -> L_1170
  0fc4: s_load_dwordx4 s[4:7], s[8:9], 0x300
  0fcc: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  0fd4: v_add_f32_e64 v61, |v7|, -0.5 clamp mul:2
  0fdc: v_fma_f32 v60, -s2, v56, -0.5
  0fe4: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0fec: s_mov_b32 s29, 0xc00000
  0ff4: s_mov_b32 s28, 0
  0ff8: s_mov_b32 s31, 0
  0ffc: v_exp_f32_e32 v60, v60
  1000: v_mul_legacy_f32_e32 v60, v60, v59
  1004: s_waitcnt lgkmcnt(0)
  1008: s_buffer_load_dword s24, s[4:7], 0x5f0
  1010: s_buffer_load_dword s1, s[4:7], 0x608
  1018: s_waitcnt lgkmcnt(0)
  101c: s_and_b32 s4, s24, 63
  1020: v_cvt_f32_ubyte0_e32 v57, s4
  1024: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  102c: v_mul_legacy_f32_e32 v57, 0x40b2d2d8, v57            ; 0x40b2d2d8=5.588238f
  1034: v_add_f32_e32 v53, v57, v53
  1038: v_add_f32_e32 v52, v57, v52
  103c: v_add_f32_e64 v57, |v8|, -0.5 clamp mul:2
  1044: v_mul_legacy_f32_e32 v53, 0x3bbf4590, v53            ; 0x3bbf4590=0.00583715f
  104c: v_fmac_f32_e32 v53, 0x3d897143, v52                  ; 0x3d897143=0.06711056f
  1054: v_add_f32_e64 v52, |v9|, -0.5 clamp mul:2
  105c: s_waitcnt lgkmcnt(0)
  1060: s_buffer_load_dword s2, s[4:7], 0x75c
  1068: s_buffer_load_dwordx4 s[24:27], s[4:7], 0x764
  1070: v_fract_f32_e32 v53, v53
  1074: v_add_f32_e32 v52, v57, v52
  1078: v_mul_legacy_f32_e32 v53, 0x4253ee82, v53            ; 0x4253ee82=52.98292f
  1080: v_add_f32_e32 v61, v52, v61
  1084: v_fract_f32_e32 v53, v53
  1088: v_mul_legacy_f32_e32 v53, v61, v53
  108c: v_mul_legacy_f32_e64 v61, 0x3cc391d1, s1             ; 0x3cc391d1=0.02387324f
  1098: v_cmp_lt_f32_e64 s1, v53, v52
  10a0: v_cmp_lt_f32_e32 vcc_lo, v53, v57
  10a4: s_or_b32 s1, vcc_lo, s1
  10a8: v_cndmask_b32_e64 v57, v58, v60, s1
  10b0: v_cndmask_b32_e32 v58, v10, v58, vcc_lo
  10b4: s_buffer_load_dword s1, s[4:7], 0xacc
  10bc: s_waitcnt lgkmcnt(0)
  10c0: v_fma_f32 v52, s24, v57, v61
  10c8: v_mul_legacy_f32_e32 v53, s24, v58
  10cc: v_fma_f32 v60, s24, v58, 0.5
  10d4: v_fma_f32 v62, s24, v57, 0.5
  10dc: v_fma_f32 v58, s24, v58, v61
  10e4: v_mul_legacy_f32_e32 v52, 0x3d99999a, v52            ; 0x3d99999a=0.075f
  10ec: v_mul_legacy_f32_e32 v53, 0x3d99999a, v53            ; 0x3d99999a=0.075f
  10f4: v_subrev_f32_e32 v60, v61, v60
  10f8: image_sample_lz v[52:53], [v53,v52], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  1104: v_nop
  1108: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  1110: v_mul_legacy_f32_e32 v56, s1, v56
  1114: v_fma_f32 v56, v56, s26, 1.0
  111c: v_log_f32_e32 v56, v56
  1120: v_max_f32_e32 v56, 0, v56
  1124: s_waitcnt vmcnt(0)
  1128: v_fma_f32 v57, s24, v57, v53
  1130: v_add_f32_e32 v58, v58, v52
  1134: v_sub_f32_e32 v53, v62, v53
  1138: v_sub_f32_e32 v52, v60, v52
  113c: s_waitcnt lgkmcnt(0)
  1140: image_sample_l v52, [v52,v53,v56], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  114c: image_sample_l v53, [v58,v57,v56], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1158: s_waitcnt vmcnt(0)
  115c: v_add_f32_e64 v52, v52, v53 div:2
  1164: v_mul_legacy_f32_e32 v52, s2, v52
  1168: v_mul_legacy_f32_e32 v51, v52, v51
  116c: v_mul_legacy_f32_e32 v68, v52, v68
L_1170:
  1170: s_mov_b32 exec_lo, s3
L_1174:
  1174: s_andn2_b32 exec_lo, s32, exec_lo
  1178: s_cbranch_execz 0x11d                                ; -> L_15f0
  117c: v_cmp_lt_f32_e32 vcc_lo, 0, v67
  1180: v_cmp_lt_f32_e64 s2, 0, v64
  1188: v_mov_b32_e32 v51, 0
  118c: v_cmp_lt_f32_e64 s1, 0, v65
  1194: v_cmp_lt_f32_e64 s3, 0, v66
  119c: s_or_b32 s2, s2, vcc_lo
  11a0: v_mov_b32_e32 v68, v51
  11a4: s_or_b32 s1, s2, s1
  11a8: s_or_b32 s1, s1, s3
  11ac: s_and_saveexec_b32 s33, s1
  11b0: s_cbranch_execz 0x10f                                ; -> L_15f0
  11b4: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  11bc: v_add_f32_e64 v51, s61, -1.0
  11c4: v_add_f32_e64 v68, s60, -1.0
  11cc: v_and_b32_e32 v56, -2, v56
  11d0: v_and_b32_e32 v57, -2, v57
  11d4: v_max_f32_e32 v75, 0x3727c5ac, v6                    ; 0x3727c5ac=1e-05f
  11dc: v_cvt_u32_f32_e32 v51, v51
  11e0: v_cvt_u32_f32_e32 v68, v68
  11e4: v_add_nc_u32_e32 v73, 2, v56
  11e8: v_add_nc_u32_e32 v74, 2, v57
  11ec: v_mul_legacy_f32_e32 v75, 0x3e000000, v75            ; 0x3e000000=0.125f
  11f4: v_and_b32_e32 v70, 63, v70
  11f8: v_min_u32_e32 v57, v68, v57
  11fc: v_min_u32_e32 v73, v51, v73
  1200: v_min_u32_e32 v74, v68, v74
  1204: v_min_u32_e32 v51, v51, v56
  1208: v_and_b32_e32 v69, 63, v69
  120c: v_cvt_f32_ubyte0_e32 v70, v70
  1210: v_and_b32_e32 v72, 63, v72
  1214: v_and_b32_e32 v71, 63, v71
  1218: s_waitcnt lgkmcnt(0)
  121c: image_load v56, [v74,v73], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1228: image_load v68, [v57,v51], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1234: image_load v57, [v57,v73], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1240: image_load v51, [v74,v51], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  124c: v_nop
  1250: s_buffer_load_dwordx8 s[16:23], s[56:59], 28
  1258: v_mul_legacy_f32_e32 v73, 0.5, v52
  125c: v_mul_legacy_f32_e32 v74, 0.5, v53
  1260: v_cvt_f32_ubyte0_e32 v69, v69
  1264: v_cvt_f32_ubyte0_e32 v72, v72
  1268: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  1270: v_fract_f32_e32 v73, v73
  1274: v_fract_f32_e32 v74, v74
  1278: v_sub_f32_e32 v76, 1.0, v73
  127c: v_mul_legacy_f32_e32 v77, v74, v73
  1280: s_waitcnt lgkmcnt(0)
  1284: s_buffer_load_dwordx2 s[2:3], s[4:7], 0x1e4
  128c: s_waitcnt vmcnt(3)
  1290: v_fma_f32 v56, v55, v56, s22
  1298: s_waitcnt vmcnt(2)
  129c: v_fma_f32 v68, v55, v68, s22
  12a4: s_waitcnt vmcnt(1)
  12a8: v_fma_f32 v57, v55, v57, s22
  12b0: s_waitcnt vmcnt(0)
  12b4: v_fma_f32 v51, v55, v51, s22
  12bc: v_rcp_f32_e32 v55, v56
  12c0: v_sub_f32_e32 v56, 1.0, v74
  12c4: v_mul_legacy_f32_e32 v74, v76, v74
  12c8: v_rcp_f32_e32 v68, v68
  12cc: v_mul_legacy_f32_e32 v73, v56, v73
  12d0: v_mul_legacy_f32_e32 v56, v56, v76
  12d4: v_rcp_f32_e32 v57, v57
  12d8: v_fma_f32 v55, v54, v55, -v6
  12e0: v_rcp_f32_e32 v51, v51
  12e4: v_fma_f32 v68, v54, v68, -v6
  12ec: v_cmp_lt_f32_e64 s1, |v55|, v75
  12f4: v_fma_f32 v57, v54, v57, -v6
  12fc: v_fma_f32 v51, v54, v51, -v6
  1304: v_cndmask_b32_e64 v54, 0, 1.0, s1
  130c: v_cmp_lt_f32_e64 s1, |v68|, v75
  1314: v_mul_legacy_f32_e32 v68, v77, v54
  1318: v_cndmask_b32_e64 v55, 0, 1.0, s1
  1320: v_cmp_lt_f32_e64 s1, |v57|, v75
  1328: v_mul_legacy_f32_e64 v54, 0x3c820821, v70 clamp      ; 0x3c820821=0.01587302f
  1334: v_mul_legacy_f32_e32 v61, v61, v68
  1338: v_mul_legacy_f32_e32 v55, v56, v55
  133c: v_cndmask_b32_e64 v57, 0, 1.0, s1
  1344: v_cmp_lt_f32_e64 s1, |v51|, v75
  134c: v_mul_legacy_f32_e64 v56, 0x3c820821, v69 clamp      ; 0x3c820821=0.01587302f
  1358: v_mul_legacy_f32_e32 v67, v67, v68
  135c: v_mul_legacy_f32_e32 v69, v74, v57
  1360: v_cndmask_b32_e64 v51, 0, 1.0, s1
  1368: v_fma_f32 v57, v74, v57, v68
  1370: v_mul_legacy_f32_e32 v74, v54, v68
  1374: v_cvt_f32_ubyte0_e32 v54, v71
  1378: v_mul_legacy_f32_e64 v71, 0x3c820821, v72 clamp      ; 0x3c820821=0.01587302f
  1384: v_fma_f32 v70, v73, v51, v55
  138c: v_mul_legacy_f32_e32 v51, v73, v51
  1390: v_fmac_f32_e32 v74, v56, v69
  1394: v_mul_legacy_f32_e64 v54, 0x3c820821, v54 clamp      ; 0x3c820821=0.01587302f
  13a0: v_fmac_f32_e32 v61, v62, v69
  13a4: v_add_f32_e32 v57, v57, v70
  13a8: v_fmac_f32_e32 v67, v64, v69
  13ac: v_fmac_f32_e32 v74, v71, v55
  13b0: s_mov_b32 s1, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  13b8: v_fmac_f32_e32 v61, v63, v55
  13bc: v_rcp_f32_e32 v56, v57
  13c0: v_fmac_f32_e32 v67, v66, v55
  13c4: v_fmac_f32_e32 v74, v54, v51
  13c8: v_fmac_f32_e32 v61, v60, v51
  13cc: v_fmac_f32_e32 v67, v65, v51
  13d0: v_mul_legacy_f32_e64 v54, v74, v56 clamp
  13d8: v_mad_legacy_f32 v55, -v74, v56, 1.0 clamp
  13e0: v_mul_legacy_f32_e64 v51, v61, v56 clamp
  13e8: v_mul_legacy_f32_e64 v56, v67, v56 clamp
  13f0: v_add_f32_e32 v57, 0x3e4ccccd, v54                   ; 0x3e4ccccd=0.2f
  13f8: v_mul_legacy_f32_e32 v51, s12, v51
  13fc: v_mul_legacy_f32_e32 v57, v57, v57
  1400: v_rcp_f32_e32 v57, v57
  1404: v_fma_f32 v57, v57, s1, 0xbcea4a8c                   ; 0xbcea4a8c=-0.0286f
  1410: v_sub_f32_e32 v57, v57, v55
  1414: s_waitcnt lgkmcnt(0)
  1418: v_fma_f32 v57, s3, v57, v55
  1420: v_mul_legacy_f32_e32 v55, v55, v56
  1424: v_mul_legacy_f32_e32 v68, v51, v57
  1428: v_mul_legacy_f32_e32 v51, s13, v55
  142c: v_cmp_lt_f32_e32 vcc_lo, 0, v68
  1430: v_cmp_lt_f32_e64 s1, 0, v51
  1438: s_or_b32 s1, vcc_lo, s1
  143c: s_and_saveexec_b32 s3, s1
  1440: s_cbranch_execz 0x6b                                 ; -> L_15f0
  1444: s_load_dwordx4 s[4:7], s[8:9], 0x300
  144c: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  1454: v_add_f32_e64 v57, |v7|, -0.5 clamp mul:2
  145c: v_fma_f32 v56, -s2, v54, -0.5
  1464: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  146c: s_mov_b32 s29, 0xc00000
  1474: s_mov_b32 s28, 0
  1478: s_mov_b32 s31, 0
  147c: v_exp_f32_e32 v56, v56
  1480: v_mul_legacy_f32_e32 v56, v56, v59
  1484: s_waitcnt lgkmcnt(0)
  1488: s_buffer_load_dword s12, s[4:7], 0x5f0
  1490: s_buffer_load_dword s1, s[4:7], 0x608
  1498: s_waitcnt lgkmcnt(0)
  149c: s_and_b32 s4, s12, 63
  14a0: v_cvt_f32_ubyte0_e32 v55, s4
  14a4: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  14ac: v_mul_legacy_f32_e32 v55, 0x40b2d2d8, v55            ; 0x40b2d2d8=5.588238f
  14b4: v_add_f32_e32 v53, v55, v53
  14b8: v_add_f32_e32 v52, v55, v52
  14bc: v_add_f32_e64 v55, |v8|, -0.5 clamp mul:2
  14c4: v_mul_legacy_f32_e32 v53, 0x3bbf4590, v53            ; 0x3bbf4590=0.00583715f
  14cc: v_fmac_f32_e32 v53, 0x3d897143, v52                  ; 0x3d897143=0.06711056f
  14d4: v_add_f32_e64 v52, |v9|, -0.5 clamp mul:2
  14dc: s_waitcnt lgkmcnt(0)
  14e0: s_buffer_load_dword s2, s[4:7], 0x75c
  14e8: s_buffer_load_dwordx4 s[24:27], s[4:7], 0x764
  14f0: v_fract_f32_e32 v53, v53
  14f4: v_add_f32_e32 v52, v55, v52
  14f8: v_mul_legacy_f32_e32 v53, 0x4253ee82, v53            ; 0x4253ee82=52.98292f
  1500: v_add_f32_e32 v57, v52, v57
  1504: v_fract_f32_e32 v53, v53
  1508: v_mul_legacy_f32_e32 v53, v57, v53
  150c: v_mul_legacy_f32_e64 v57, 0x3cc391d1, s1             ; 0x3cc391d1=0.02387324f
  1518: v_cmp_lt_f32_e64 s1, v53, v52
  1520: v_cmp_lt_f32_e32 vcc_lo, v53, v55
  1524: s_or_b32 s1, vcc_lo, s1
  1528: v_cndmask_b32_e64 v55, v58, v56, s1
  1530: v_cndmask_b32_e32 v56, v10, v58, vcc_lo
  1534: s_buffer_load_dword s1, s[4:7], 0xacc
  153c: s_waitcnt lgkmcnt(0)
  1540: v_fma_f32 v52, s24, v55, v57
  1548: v_mul_legacy_f32_e32 v53, s24, v56
  154c: v_fma_f32 v58, s24, v56, 0.5
  1554: v_fma_f32 v56, s24, v56, v57
  155c: v_fma_f32 v60, s24, v55, 0.5
  1564: v_mul_legacy_f32_e32 v52, 0x3d99999a, v52            ; 0x3d99999a=0.075f
  156c: v_mul_legacy_f32_e32 v53, 0x3d99999a, v53            ; 0x3d99999a=0.075f
  1574: v_subrev_f32_e32 v57, v57, v58
  1578: image_sample_lz v[52:53], [v53,v52], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  1584: v_nop
  1588: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  1590: v_mul_legacy_f32_e32 v54, s1, v54
  1594: v_fma_f32 v54, v54, s26, 1.0
  159c: v_log_f32_e32 v54, v54
  15a0: v_max_f32_e32 v54, 0, v54
  15a4: s_waitcnt vmcnt(0)
  15a8: v_fma_f32 v55, s24, v55, v53
  15b0: v_add_f32_e32 v56, v56, v52
  15b4: v_sub_f32_e32 v53, v60, v53
  15b8: v_sub_f32_e32 v52, v57, v52
  15bc: s_waitcnt lgkmcnt(0)
  15c0: image_sample_l v52, [v52,v53,v54], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  15cc: image_sample_l v53, [v56,v55,v54], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  15d8: s_waitcnt vmcnt(0)
  15dc: v_add_f32_e64 v52, v52, v53 div:2
  15e4: v_mul_legacy_f32_e32 v52, s2, v52
  15e8: v_mul_legacy_f32_e32 v51, v52, v51
  15ec: v_mul_legacy_f32_e32 v68, v52, v68
L_15f0:
  15f0: s_mov_b32 exec_lo, s32
L_15f4:
  15f4: v_mov_b32_e32 v55, 0
  15f8: s_mov_b32 s1, exec_lo
  15fc: v_mov_b32_e32 v56, v55
  1600: v_mov_b32_e32 v57, v55
  1604: v_cmpx_lt_f32_e32 0, v68
  1608: s_cbranch_execz 64                                   ; -> L_170c
  160c: v_mul_legacy_f32_e32 v52, 0x3903126f, v59            ; 0x3903126f=0.000125f
  1614: s_load_dwordx4 s[24:27], s[8:9], 0x3a0
  161c: s_load_dwordx8 s[16:23], s[8:9], 0x1320
  1624: s_movk_i32 s40, 0x92
  1628: s_mov_b32 s41, 0xc00000
  1630: v_log_f32_e32 v52, v52
  1634: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  163c: s_mov_b32 s43, 0
  1640: s_load_dwordx4 s[4:7], s[10:11], null
  1648: v_mul_legacy_f32_e32 v55, 0x3ea2f983, v68            ; 0x3ea2f983=0.3183099f
  1650: v_mul_legacy_f32_e32 v52, 0x3e800000, v52            ; 0x3e800000=0.25f
  1658: v_exp_f32_e32 v52, v52
  165c: s_waitcnt lgkmcnt(0)
  1660: s_buffer_load_dword s2, s[24:27], 84
  1668: s_buffer_load_dwordx4 s[28:31], s[4:7], 0x110
  1670: s_buffer_load_dwordx4 s[4:7], s[4:7], 0x12c
  1678: image_sample_lz v[52:54], v52, s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_1D
  1680: s_waitcnt lgkmcnt(0)
  1684: v_add_f32_e64 v56, s30, s30
  168c: v_mul_legacy_f32_e64 v57, -s29, v9
  1694: v_mul_legacy_f32_e64 v58, s2, s4
  169c: v_mul_legacy_f32_e64 v59, s2, s5
  16a4: v_mul_legacy_f32_e64 v60, s2, s6
  16ac: v_sub_f32_e32 v56, s30, v56
  16b0: v_fmac_f32_e64 v57, -s28, v8
  16b8: v_sub_f32_e32 v61, 0, v56
  16bc: v_fmac_f32_e64 v57, -v56, v7 clamp
  16c4: v_sub_f32_e64 v56, 1.0, |v61|
  16cc: v_mul_legacy_f32_e32 v55, v55, v57
  16d0: v_mul_legacy_f32_e32 v57, v56, v56
  16d4: v_mul_legacy_f32_e32 v56, 0x3f7ae148, v56            ; 0x3f7ae148=0.98f
  16dc: v_mul_legacy_f32_e32 v57, v57, v57
  16e0: v_mul_legacy_f32_e32 v56, v56, v57
  16e4: v_add_f32_e32 v56, 0x3ca3d70a, v56                   ; 0x3ca3d70a=0.02f
  16ec: v_mul_legacy_f32_e32 v55, v56, v55
  16f0: s_waitcnt vmcnt(0)
  16f4: v_mul_legacy_f32_e32 v52, v58, v52
  16f8: v_mul_legacy_f32_e32 v53, v59, v53
  16fc: v_mul_legacy_f32_e32 v54, v60, v54
  1700: v_mul_legacy_f32_e32 v57, v52, v55
  1704: v_mul_legacy_f32_e32 v56, v53, v55
  1708: v_mul_legacy_f32_e32 v55, v54, v55
L_170c:
  170c: s_mov_b32 exec_lo, s1
  1710: s_load_dwordx8 s[16:23], s[10:11], 0x140
  1718: v_mul_legacy_f32_e32 v52, 0x3e000000, v17            ; 0x3e000000=0.125f
  1720: v_mul_legacy_f32_e32 v53, 0x3e000000, v16            ; 0x3e000000=0.125f
  1728: s_mov_b32 s12, exec_lo
  172c: v_cvt_u32_f32_e32 v61, v52
  1730: v_mov_b32_e32 v52, 0
  1734: v_cvt_u32_f32_e32 v62, v53
  1738: v_mov_b32_e32 v53, v52
  173c: v_mov_b32_e32 v54, v52
  1740: v_mov_b32_e32 v58, v52
  1744: v_mov_b32_e32 v59, v52
  1748: v_mov_b32_e32 v60, v52
  174c: s_waitcnt lgkmcnt(0)
  1750: image_load v63, [v61,v62,v52], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  175c: s_waitcnt vmcnt(0)
  1760: v_cmpx_ne_u32_e32 -1, v63
  1764: s_cbranch_execz 0xa22                                ; -> L_3ff0
  1768: v_and_b32_e32 v52, 0xffff, v63
  1770: v_lshrrev_b32_e32 v53, 16, v63
  1774: s_or_saveexec_b32 s2, -1
  1778: v_cndmask_b32_e64 v0, -1, v52, s2
  1780: v_min_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  1788: v_min_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  1790: v_min_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  1798: v_min_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  17a0: v_permlanex16_b32 v1, v0, 0, 0
  17a8: v_min_u32_e32 v0, v1, v0
  17ac: v_readlane_b32 s1, v0, 0
  17b4: s_mov_b32 exec_lo, s2
  17b8: s_or_saveexec_b32 s2, -1
  17bc: v_cndmask_b32_e64 v0, 0, v53, s2
  17c4: v_max_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  17cc: v_max_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  17d4: v_max_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  17dc: v_max_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  17e4: v_permlanex16_b32 v1, v0, 0, 0
  17ec: v_max_u32_e32 v0, v1, v0
  17f0: v_readlane_b32 s13, v0, 0
  17f8: s_mov_b32 exec_lo, s2
  17fc: v_mov_b32_e32 v52, 0
  1800: s_cmp_gt_u32 s1, s13
  1804: s_cbranch_scc1 0x9f5                                 ; -> L_3fdc
  1808: v_mov_b32_e32 v52, 0
  180c: v_mov_b32_e32 v63, s1
  1810: s_mov_b32 s55, 0
  1814: s_mov_b32 s54, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  181c: v_mov_b32_e32 v53, v52
  1820: v_mov_b32_e32 v54, v52
  1824: v_mov_b32_e32 v58, v52
  1828: v_mov_b32_e32 v59, v52
  182c: v_mov_b32_e32 v60, v52
  1830: s_branch 3                                           ; -> L_1840
  1834: s_nop 0
L_1838:
  1838: v_mov_b32_e32 v63, s56
  183c: s_nop 0
L_1840:
  1840: s_load_dwordx8 s[16:23], s[10:11], 0x140
  1848: v_readfirstlane_b32 s57, v63
  184c: s_add_i32 s56, s57, 1
  1850: v_mov_b32_e32 v63, s56
  1854: s_waitcnt lgkmcnt(0)
  1858: image_load v63, [v61,v62,v63], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  1864: s_or_saveexec_b32 s1, -1
  1868: s_waitcnt vmcnt(0)
  186c: v_cndmask_b32_e64 v0, 0, v63, s1
  1874: v_or_b32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  187c: v_or_b32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  1884: v_or_b32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  188c: v_or_b32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  1894: v_permlanex16_b32 v1, v0, 0, 0
  189c: v_or_b32_e32 v0, v1, v0
  18a0: v_readlane_b32 s2, v0, 0
  18a8: s_mov_b32 exec_lo, s1
  18ac: s_cmp_eq_u32 s2, 0
  18b0: s_cbranch_scc1 0x9c7                                 ; -> L_3fd0
  18b4: s_nop 0
  18b8: v_mov_b32_e32 v64, s2
  18bc: s_branch 2                                           ; -> L_18c8
L_18c0:
  18c0: v_mov_b32_e32 v64, s1
  18c4: s_nop 0
L_18c8:
  18c8: v_readfirstlane_b32 s58, v64
  18cc: s_mov_b32 s60, exec_lo
  18d0: s_ff1_i32_b32 s78, s58
  18d4: s_and_b32 s1, s78, 31
  18d8: s_lshl_b32 s59, 1, s1
  18dc: v_and_b32_e32 v64, s59, v63
  18e0: v_cmpx_ne_u32_e32 0, v64
  18e4: s_cbranch_execz 0x9b6                                ; -> L_3fc0
  18e8: s_load_dwordx4 s[32:35], s[8:9], 0x360
  18f0: s_lshl_b32 s1, s57, 5
  18f4: v_mov_b32_e32 v71, v46
  18f8: s_add_i32 s78, s78, s1
  18fc: v_mov_b32_e32 v65, v45
  1900: s_lshl_b32 s61, s78, 9
  1904: v_mov_b32_e32 v76, v26
  1908: s_or_b32 s30, s61, 64
  190c: s_mov_b32 s80, s64
  1910: s_waitcnt lgkmcnt(0)
  1914: s_buffer_load_dwordx4 s[4:7], s[32:35], s30
  191c: s_waitcnt lgkmcnt(0)
  1920: v_cvt_f32_ubyte3_e32 v64, s7
  1924: v_mul_legacy_f32_e32 v66, 0x3b808081, v64            ; 0x3b808081=0.003921569f
  192c: v_mov_b32_e32 v64, v43
  1930: v_cmp_ge_f32_e64 s1, 0, v66
  1938: s_and_b32 vcc_lo, exec_lo, s1
  193c: s_cbranch_vccnz 24                                   ; -> L_19a0
  1940: v_sub_f32_e32 v65, 1.0, v26
  1944: v_sub_f32_e64 v64, 1.0, s65
  194c: v_fma_f32 v76, v66, v65, v26
  1954: v_mul_legacy_f32_e32 v64, v64, v66
  1958: v_mul_legacy_f32_e32 v65, v76, v76
  195c: v_add_f32_e32 v66, s65, v64
  1960: v_max_f32_e32 v64, 0x3a83126f, v65                   ; 0x3a83126f=0.001f
  1968: v_mul_legacy_f32_e32 v66, v66, v66
  196c: v_mul_legacy_f32_e32 v65, v64, v64
  1970: v_fma_f32 v67, -v64, v64, 1.0
  1978: v_max_f32_e32 v66, 0x3a83126f, v66                   ; 0x3a83126f=0.001f
  1980: v_fmac_f32_e32 v65, v44, v67
  1984: v_add_f32_e32 v67, 0xbda3d70a, v76                   ; 0xbda3d70a=-0.08f
  198c: v_readfirstlane_b32 s80, v66
  1990: v_sqrt_f32_e32 v65, v65
  1994: v_mul_legacy_f32_e64 v71, 0x3f8b2164, v67 clamp      ; 0x3f8b2164=1.086957f
L_19a0:
  19a0: s_load_dwordx4 s[24:27], s[8:9], 0x360
  19a8: s_add_i32 s1, s61, 32
  19ac: s_buffer_load_dwordx8 s[16:23], s[32:35], s61
  19b4: v_mov_b32_e32 v82, 0
  19b8: s_waitcnt lgkmcnt(0)
  19bc: s_buffer_load_dwordx4 s[44:47], s[24:27], s1
  19c4: v_cvt_f32_f16_e32 v67, s21
  19c8: v_cvt_f32_f16_sdwa v69, s21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  19d0: v_cvt_f32_f16_e32 v70, s22
  19d4: v_sub_f32_e32 v74, s17, v15
  19d8: s_and_b32 s2, 0x20000, s22
  19e0: v_mul_legacy_f32_e32 v66, v67, v67
  19e4: v_mul_legacy_f32_e32 v68, v69, v69
  19e8: v_mul_legacy_f32_e32 v79, v70, v70
  19ec: v_add_f32_e32 v66, v68, v66
  19f0: v_mul_legacy_f32_e32 v68, v74, v74
  19f4: v_add_f32_e32 v66, v79, v66
  19f8: s_waitcnt lgkmcnt(0)
  19fc: s_lshr_b32 s1, s44, 16
  1a00: v_cvt_f32_f16_e32 v75, s44
  1a04: v_cvt_f32_f16_e32 v77, s1
  1a08: v_cvt_f32_f16_e32 v78, s45
  1a0c: v_rsq_f32_e32 v81, v66
  1a10: s_lshr_b32 s1, s47, 16
  1a14: v_mul_legacy_f32_e32 v72, v75, v75
  1a18: v_mul_legacy_f32_e32 v73, v77, v77
  1a1c: v_mul_legacy_f32_e32 v80, v78, v78
  1a20: v_cvt_f32_f16_e32 v84, s1
  1a24: s_cmp_eq_u32 s2, 0
  1a28: v_cvt_f32_f16_e32 v108, s47
  1a2c: v_add_f32_e32 v72, v73, v72
  1a30: v_sub_f32_e32 v73, s16, v13
  1a34: v_mul_legacy_f32_e32 v110, v67, v81
  1a38: v_mul_legacy_f32_e32 v109, v69, v81
  1a3c: v_mul_legacy_f32_e32 v111, v70, v81
  1a40: v_add_f32_e32 v79, v80, v72
  1a44: v_and_b32_e32 v80, 3, v11
  1a48: v_sub_f32_e32 v72, s18, v14
  1a4c: v_fmac_f32_e32 v68, v73, v73
  1a50: v_cmp_eq_u32_e32 vcc_lo, 1, v80
  1a54: v_rsq_f32_e32 v80, v79
  1a58: v_fmac_f32_e32 v68, v72, v72
  1a5c: v_lshrrev_b32_e64 v79, 30, s22
  1a64: v_readfirstlane_b32 s52, v84
  1a68: s_cselect_b32 s1, exec_lo, 0
  1a6c: v_rsq_f32_e32 v83, v68
  1a70: s_or_b32 s1, vcc_lo, s1
  1a74: v_mul_legacy_f32_e32 v78, v78, v80
  1a78: v_mul_legacy_f32_e32 v77, v77, v80
  1a7c: v_mul_legacy_f32_e32 v75, v75, v80
  1a80: v_sqrt_f32_e32 v66, v68
  1a84: v_readfirstlane_b32 s45, v78
  1a88: v_readfirstlane_b32 s63, v77
  1a8c: v_readfirstlane_b32 s62, v75
  1a90: v_mul_legacy_f32_e32 v69, v83, v73
  1a94: v_mul_legacy_f32_e32 v67, s45, v109
  1a98: v_mul_legacy_f32_e32 v70, s63, v111
  1a9c: v_mul_legacy_f32_e32 v75, s62, v111
  1aa0: v_mul_legacy_f32_e32 v77, s45, v110
  1aa4: v_mul_legacy_f32_e32 v78, s63, v110
  1aa8: v_mul_legacy_f32_e32 v80, s62, v109
  1aac: v_subrev_f32_e32 v81, v70, v67
  1ab0: v_mul_legacy_f32_e32 v70, v83, v74
  1ab4: v_subrev_f32_e32 v75, v77, v75
  1ab8: v_mul_legacy_f32_e32 v67, v83, v72
  1abc: v_subrev_f32_e32 v77, v80, v78
  1ac0: v_readfirstlane_b32 s66, v81
  1ac4: v_readfirstlane_b32 s67, v75
  1ac8: v_readfirstlane_b32 s47, v77
  1acc: s_and_saveexec_b32 s2, s1
  1ad0: s_cbranch_execz 0x71                                 ; -> L_1c98
  1ad4: s_nop 0
  1ad8: s_add_u32 s30, s61, 24
  1adc: v_mov_b32_e32 v82, 0
  1ae0: s_buffer_load_dword s1, s[32:35], s30
  1ae8: s_waitcnt lgkmcnt(0)
  1aec: v_lshrrev_b32_e64 v75, 26, s1
  1af4: v_and_b32_e32 v75, 1, v75
  1af8: v_cmp_eq_u32_e64 s1, 1, v75
  1b00: s_and_b32 s1, vcc_lo, s1
  1b04: s_xor_b32 s1, s1, -1
  1b08: s_and_saveexec_b32 s3, s1
  1b0c: s_cbranch_execz 98                                   ; -> L_1c98
  1b10: v_mov_b32_e32 v75, 1.0
  1b14: s_and_b32 vcc_lo, exec_lo, s72
  1b18: s_cbranch_vccnz 17                                   ; -> L_1b60
  1b1c: s_nop 0
  1b20: s_add_u32 s30, s61, 24
  1b24: v_sub_f32_e32 v78, 1.0, v25
  1b28: s_buffer_load_dword s1, s[32:35], s30
  1b30: s_waitcnt lgkmcnt(0)
  1b34: v_lshrrev_b32_e64 v75, 22, s1
  1b3c: v_lshrrev_b32_e64 v77, 23, s1
  1b44: v_and_b32_e32 v75, 1, v75
  1b48: v_and_b32_e32 v77, 1, v77
  1b4c: v_cmp_eq_u32_e32 vcc_lo, 1, v75
  1b50: v_cndmask_b32_e32 v75, 1.0, v25, vcc_lo
  1b54: v_cmp_eq_u32_e32 vcc_lo, 1, v77
  1b58: v_cndmask_b32_e32 v75, v75, v78, vcc_lo
  1b5c: s_nop 0
L_1b60:
  1b60: s_add_u32 s30, s61, 24
  1b64: s_mov_b32 s1, 0x1000000
  1b6c: s_buffer_load_dword s30, s[32:35], s30
  1b74: v_mul_legacy_f32_e32 v80, v75, v50
  1b78: v_sub_f32_e32 v77, 1.0, v50
  1b7c: s_waitcnt lgkmcnt(0)
  1b80: v_lshrrev_b32_e64 v78, 20, s30
  1b88: s_and_b32 s1, s1, s30
  1b8c: s_cmp_eq_u32 s1, 0
  1b90: v_and_b32_e32 v78, 1, v78
  1b94: s_cselect_b32 vcc_lo, exec_lo, 0
  1b98: v_cmp_eq_u32_e64 s1, 1, v78
  1ba0: v_lshrrev_b32_e64 v78, 21, s30
  1ba8: v_cndmask_b32_e64 v75, v75, v80, s1
  1bb0: v_and_b32_e32 v78, 1, v78
  1bb4: v_mul_legacy_f32_e32 v77, v75, v77
  1bb8: v_cmp_eq_u32_e64 s1, 1, v78
  1bc0: v_cndmask_b32_e64 v82, v75, v77, s1
  1bc8: s_cbranch_vccnz 51                                   ; -> L_1c98
  1bcc: s_nop 0
  1bd0: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1bd8: s_add_i32 s30, s61, 60
  1bdc: v_mov_b32_e32 v75, 1.0
  1be0: s_waitcnt lgkmcnt(0)
  1be4: s_buffer_load_dword s1, s[16:19], s30
  1bec: s_mov_b32 s30, 0x1000000
  1bf4: s_waitcnt lgkmcnt(0)
  1bf8: s_cmp_lt_u32 s1, s30
  1bfc: s_cbranch_scc1 26                                    ; -> L_1c68
  1c00: v_mov_b32_e32 v75, 1.0
  1c04: s_mov_b32 s21, 0
L_1c08:
  1c08: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1c10: s_lshl_b32 s20, s21, 5
  1c14: s_add_i32 s21, s21, 1
  1c18: s_or_b32 s20, s20, 16
  1c1c: s_addk_i32 s20, 0x90
  1c20: s_add_i32 s20, s61, s20
  1c24: s_waitcnt lgkmcnt(0)
  1c28: s_buffer_load_dwordx4 s[16:19], s[16:19], s20
  1c30: s_waitcnt lgkmcnt(0)
  1c34: v_mul_legacy_f32_e64 v77, -v74, s17
  1c3c: v_fmac_f32_e64 v77, -v73, s16
  1c44: s_lshr_b32 s16, s1, 24
  1c48: s_cmp_ge_u32 s21, s16
  1c4c: v_fmac_f32_e64 v77, -v72, s18
  1c54: v_add_f32_e64 v77, v77, s19 clamp
  1c5c: v_mul_legacy_f32_e32 v77, v77, v77
  1c60: v_mul_legacy_f32_e32 v75, v77, v75
  1c64: s_cbranch_scc0 -24                                   ; -> L_1c08
L_1c68:
  1c68: s_add_u32 s30, s61, 24
  1c6c: v_sub_f32_e32 v78, 1.0, v75
  1c70: s_buffer_load_dword s1, s[32:35], s30
  1c78: s_waitcnt lgkmcnt(0)
  1c7c: v_lshrrev_b32_e64 v77, 27, s1
  1c84: v_and_b32_e32 v77, 1, v77
  1c88: v_cmp_eq_u32_e32 vcc_lo, 1, v77
  1c8c: v_cndmask_b32_e32 v75, v75, v78, vcc_lo
  1c90: v_mul_legacy_f32_e32 v82, v75, v82
  1c94: s_nop 0
L_1c98:
  1c98: s_mov_b32 exec_lo, s2
  1c9c: v_mov_b32_e32 v86, 0
  1ca0: s_mov_b32 s44, exec_lo
  1ca4: v_mov_b32_e32 v98, v86
  1ca8: v_mov_b32_e32 v90, v86
  1cac: v_mov_b32_e32 v96, v86
  1cb0: v_mov_b32_e32 v95, v86
  1cb4: v_mov_b32_e32 v91, v86
  1cb8: v_mov_b32_e32 v100, v86
  1cbc: v_mov_b32_e32 v97, v86
  1cc0: v_mov_b32_e32 v78, v86
  1cc4: v_mov_b32_e32 v75, v86
  1cc8: v_mov_b32_e32 v77, v86
  1ccc: v_mov_b32_e32 v80, v86
  1cd0: v_mov_b32_e32 v85, v86
  1cd4: v_mov_b32_e32 v83, v86
  1cd8: v_mov_b32_e32 v84, v86
  1cdc: v_mov_b32_e32 v81, v86
  1ce0: v_mov_b32_e32 v88, v86
  1ce4: v_mov_b32_e32 v89, v86
  1ce8: v_mov_b32_e32 v99, v86
  1cec: v_cmpx_lg_f32_e32 0, v82
  1cf0: s_cbranch_execz 0x7c1                                ; -> L_3bf8
  1cf4: s_nop 0
  1cf8: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1d00: s_add_i32 s30, s61, 80
  1d08: s_movk_i32 s2, 0x1ff
  1d0c: v_mov_b32_e32 v75, 1.0
  1d10: s_waitcnt lgkmcnt(0)
  1d14: s_buffer_load_dwordx4 s[36:39], s[16:19], s30
  1d1c: s_waitcnt lgkmcnt(0)
  1d20: s_and_b32 s1, s37, s2
  1d24: s_cmp_eq_u32 s1, s2
  1d28: s_cbranch_scc1 0x8f                                  ; -> L_1f68
  1d2c: s_nop 0
  1d30: s_load_dwordx4 s[24:27], s[8:9], 0x1640
  1d38: s_load_dwordx4 s[16:19], s[10:11], 96
  1d40: s_lshl_b32 s30, s1, 3
  1d44: v_cvt_i32_f32_e32 v77, v16
  1d48: v_cvt_i32_f32_e32 v75, v17
  1d4c: s_mov_b32 s1, 0x41700000                             ; 0x41700000=15f
  1d54: s_waitcnt lgkmcnt(0)
  1d58: s_buffer_load_dwordx2 s[2:3], s[16:19], s30
  1d60: s_load_dwordx8 s[16:23], s[8:9], 0xf20
  1d68: s_waitcnt lgkmcnt(0)
  1d6c: v_add_nc_u32_e32 v80, s3, v77
  1d70: v_add_nc_u32_e32 v78, s2, v75
  1d74: s_buffer_load_dword s3, s[24:27], 0x88
  1d7c: v_ashrrev_i32_e32 v81, 31, v80
  1d80: v_ashrrev_i32_e32 v83, 31, v78
  1d84: v_lshrrev_b32_e32 v81, 29, v81
  1d88: v_lshrrev_b32_e32 v83, 29, v83
  1d8c: v_add_nc_u32_e32 v80, v80, v81
  1d90: v_add_nc_u32_e32 v78, v78, v83
  1d94: v_ashrrev_i32_e32 v80, 3, v80
  1d98: v_ashrrev_i32_e32 v78, 3, v78
  1d9c: s_waitcnt lgkmcnt(0)
  1da0: s_and_b32 s2, 1, s3
  1da4: s_cmp_eq_u32 s2, 1
  1da8: image_load v78, [v78,v80], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1db4: s_cselect_b32 s1, s1, 0x437f0000                     ; 0x437f0000=255f
  1dbc: v_rcp_f32_e32 v80, s1
  1dc0: s_mov_b32 s1, exec_lo
  1dc4: s_waitcnt vmcnt(0)
  1dc8: v_cvt_f32_u32_e32 v81, v78
  1dcc: v_mul_legacy_f32_e32 v80, v81, v80
  1dd0: v_mov_b32_e32 v81, v80
  1dd4: v_cmpx_lt_u32_e32 0xff, v78
  1ddc: s_cbranch_execz 94                                   ; -> L_1f58
  1de0: s_load_dwordx4 s[16:19], s[8:9], 0x1640
  1de8: s_add_i32 s24, s2, 1
  1dec: v_add_nc_u32_e32 v78, 0xffffff00, v78
  1df4: v_cvt_f32_ubyte0_e32 v81, s24
  1df8: s_lshl_b32 s3, s3, 2
  1dfc: v_and_b32_e32 v77, 7, v77
  1e00: s_and_b32 s3, s3, 4
  1e04: v_rcp_f32_e32 v81, v81
  1e08: s_xor_b32 s25, s3, 4
  1e0c: s_xor_b32 s3, s3, 7
  1e10: s_add_i32 s25, s25, 4
  1e14: v_mul_legacy_f32_e32 v81, 0x4f7ffffe, v81
  1e1c: s_waitcnt lgkmcnt(0)
  1e20: s_buffer_load_dword s16, s[16:19], 80
  1e28: s_waitcnt lgkmcnt(0)
  1e2c: v_cvt_f32_u32_e32 v80, s16
  1e30: s_sub_i32 s18, 0, s16
  1e34: v_rcp_f32_e32 v80, v80
  1e38: v_mul_legacy_f32_e32 v80, 0x4f7ffffe, v80
  1e40: v_cvt_u32_f32_e32 v80, v80
  1e44: v_readfirstlane_b32 s17, v80
  1e48: v_cvt_u32_f32_e32 v80, v81
  1e4c: s_mul_i32 s18, s18, s17
  1e50: s_mul_hi_u32 s18, s17, s18
  1e54: s_add_i32 s17, s17, s18
  1e58: s_not_b32 s18, s2
  1e5c: v_mul_hi_u32 v81, v78, s17
  1e64: v_readfirstlane_b32 s17, v80
  1e68: s_mul_i32 s18, s18, s17
  1e6c: v_mul_lo_u32 v80, v81, s16
  1e74: s_mul_hi_u32 s18, s17, s18
  1e78: v_add_nc_u32_e32 v84, 1, v81
  1e7c: s_add_i32 s17, s17, s18
  1e80: s_cmp_eq_u32 s2, 0
  1e84: v_mul_hi_u32 v83, v75, s17
  1e8c: v_sub_nc_u32_e32 v80, v78, v80
  1e90: v_cmp_le_u32_e32 vcc_lo, s16, v80
  1e94: v_subrev_nc_u32_e32 v86, s16, v80
  1e98: v_mul_lo_u32 v85, v83, s24
  1ea0: v_cndmask_b32_e32 v81, v81, v84, vcc_lo
  1ea4: v_cndmask_b32_e32 v80, v80, v86, vcc_lo
  1ea8: v_add_nc_u32_e32 v86, 1, v83
  1eac: v_add_nc_u32_e32 v84, 1, v81
  1eb0: v_cmp_le_u32_e32 vcc_lo, s16, v80
  1eb4: v_sub_nc_u32_e32 v85, v75, v85
  1eb8: v_cndmask_b32_e32 v80, v81, v84, vcc_lo
  1ebc: v_cmp_le_u32_e32 vcc_lo, s24, v85
  1ec0: v_subrev_nc_u32_e32 v81, s24, v85
  1ec4: v_mul_lo_u32 v84, v80, s16
  1ecc: v_cndmask_b32_e32 v83, v83, v86, vcc_lo
  1ed0: v_cndmask_b32_e32 v81, v85, v81, vcc_lo
  1ed4: s_load_dwordx8 s[16:23], s[8:9], 0x1220
  1edc: v_lshl_or_b32 v77, v80, 3, v77
  1ee4: v_add_nc_u32_e32 v85, 1, v83
  1ee8: v_cmp_le_u32_e32 vcc_lo, s24, v81
  1eec: v_sub_nc_u32_e32 v78, v78, v84
  1ef0: v_cndmask_b32_e32 v81, v83, v85, vcc_lo
  1ef4: v_mul_lo_u32 v78, s25, v78
  1efc: v_and_b32_e32 v81, s3, v81
  1f00: v_add_nc_u32_e32 v78, v81, v78
  1f04: s_waitcnt lgkmcnt(0)
  1f08: image_load v77, [v78,v77], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1f14: s_cbranch_scc0 6                                     ; -> L_1f30
  1f18: s_waitcnt vmcnt(0)
  1f1c: v_cvt_f32_u32_e32 v77, v77
  1f20: v_mul_legacy_f32_e32 v80, 0x3b808081, v77            ; 0x3b808081=0.003921569f
  1f28: v_mov_b32_e32 v81, v80
  1f2c: s_branch 10                                          ; -> L_1f58
L_1f30:
  1f30: s_waitcnt vmcnt(0)
  1f34: v_and_b32_e32 v78, 15, v77
  1f38: v_bfe_u32 v77, v77, 4, 4
  1f40: v_cvt_f32_ubyte0_e32 v78, v78
  1f44: v_cvt_f32_ubyte0_e32 v77, v77
  1f48: v_mul_legacy_f32_e32 v81, 0x3d888889, v78            ; 0x3d888889=0.06666667f
  1f50: v_mul_legacy_f32_e32 v80, 0x3d888889, v77            ; 0x3d888889=0.06666667f
L_1f58:
  1f58: s_mov_b32 exec_lo, s1
  1f5c: v_and_b32_e32 v75, 1, v75
  1f60: v_cmp_eq_u32_e32 vcc_lo, 1, v75
  1f64: v_cndmask_b32_e32 v75, v81, v80, vcc_lo
L_1f68:
  1f68: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1f70: s_add_i32 s30, s61, 96
  1f78: v_add_f32_e32 v75, -1.0, v75
  1f7c: v_mov_b32_e32 v86, 0
  1f80: v_mul_legacy_f32_e32 v75, 0x3b808081, v75            ; 0x3b808081=0.003921569f
  1f88: v_mov_b32_e32 v99, v86
  1f8c: v_mov_b32_e32 v98, v86
  1f90: v_mov_b32_e32 v90, v86
  1f94: v_mov_b32_e32 v96, v86
  1f98: v_mov_b32_e32 v95, v86
  1f9c: v_mov_b32_e32 v91, v86
  1fa0: v_mov_b32_e32 v100, v86
  1fa4: v_mov_b32_e32 v97, v86
  1fa8: v_mov_b32_e32 v78, v86
  1fac: v_mov_b32_e32 v80, v86
  1fb0: v_mov_b32_e32 v85, v86
  1fb4: v_mov_b32_e32 v83, v86
  1fb8: s_waitcnt lgkmcnt(0)
  1fbc: s_buffer_load_dwordx2 s[2:3], s[16:19], s30
  1fc4: v_mov_b32_e32 v84, v86
  1fc8: v_mov_b32_e32 v81, v86
  1fcc: v_mov_b32_e32 v88, v86
  1fd0: v_mov_b32_e32 v89, v86
  1fd4: s_waitcnt lgkmcnt(0)
  1fd8: v_cvt_f32_ubyte3_e32 v77, s2
  1fdc: s_mov_b32 s2, exec_lo
  1fe0: v_fma_f32 v75, v75, v77, 1.0
  1fe8: v_mov_b32_e32 v77, v86
  1fec: v_mul_legacy_f32_e32 v87, v75, v82
  1ff0: v_mov_b32_e32 v75, v86
  1ff4: v_cmpx_lg_f32_e32 0, v87
  1ff8: s_cbranch_execz 0x6ff                                ; -> L_3bf8
  1ffc: s_nop 0
  2000: s_load_dwordx4 s[16:19], s[8:9], 0x360
  2008: s_add_i32 s30, s61, 48
  200c: s_mov_b32 s20, 0xffffff
  2014: s_lshr_b32 s1, s36, 16
  2018: v_mul_legacy_f32_e32 v81, v109, v74
  201c: v_mul_legacy_f32_e32 v75, v108, v108
  2020: v_cvt_f32_f16_e32 v78, s1
  2024: v_cvt_f32_f16_e32 v106, s36
  2028: v_mov_b32_e32 v95, v108
  202c: v_fmac_f32_e32 v81, v110, v73
  2030: v_readfirstlane_b32 s53, v75
  2034: v_cmp_ne_u32_e32 vcc_lo, 1, v79
  2038: v_readfirstlane_b32 s28, v78
  203c: v_fmac_f32_e32 v81, v111, v72
  2040: s_waitcnt lgkmcnt(0)
  2044: s_buffer_load_dwordx4 s[40:43], s[16:19], s30
  204c: s_waitcnt lgkmcnt(0)
  2050: s_and_b32 s75, s40, s20
  2054: s_cmp_lg_u32 s75, 0
  2058: s_cselect_b32 s71, exec_lo, 0
  205c: s_and_b32 s74, s7, s20
  2060: s_cmp_lg_u32 s74, 0
  2064: s_cselect_b32 s7, exec_lo, 0
  2068: s_or_b32 s22, 18, 0x40000
  2070: s_add_u32 s20, s61, 16
  2074: s_add_i32 s21, s61, 0x70
  207c: s_buffer_load_dword s20, s[32:35], s20
  2084: s_buffer_load_dwordx4 s[48:51], s[16:19], s21
  208c: s_waitcnt lgkmcnt(0)
  2090: s_bfe_u32 s17, s20, s22
  2094: s_lshr_b32 s1, s49, 16
  2098: s_lshr_b32 s16, s50, 16
  209c: v_cvt_f32_f16_e32 v80, s1
  20a0: v_cvt_f32_f16_e32 v77, s50
  20a4: v_cvt_f32_f16_e32 v75, s49
  20a8: v_cvt_f32_f16_e32 v82, s16
  20ac: v_cmp_eq_u32_e64 s1, 1, v79
  20b4: v_readfirstlane_b32 s51, v80
  20b8: v_readfirstlane_b32 s36, v77
  20bc: v_readfirstlane_b32 s50, v75
  20c0: v_readfirstlane_b32 s49, v82
  20c4: v_cvt_f32_ubyte0_e32 v107, s17
  20c8: s_cbranch_vccnz 19                                   ; -> L_2118
  20cc: s_nop 0
  20d0: s_load_dwordx4 s[16:19], s[8:9], 0x300
  20d8: s_waitcnt lgkmcnt(0)
  20dc: s_buffer_load_dword s16, s[16:19], 0x7fc
  20e4: s_waitcnt lgkmcnt(0)
  20e8: s_lshr_b32 s17, s16, 16
  20ec: v_cvt_f32_f16_e32 v75, s16
  20f0: v_cvt_f32_f16_e32 v77, s17
  20f4: v_mul_legacy_f32_e32 v77, v108, v77
  20f8: v_add_f32_e32 v77, v75, v77
  20fc: v_sqrt_f32_e32 v75, v71
  2100: v_max_f32_e64 v77, v77, v77 clamp
  2108: v_sub_f32_e32 v71, v71, v75
  210c: v_fmac_f32_e32 v75, v77, v71
  2110: v_mov_b32_e32 v71, v75
  2114: s_nop 0
L_2118:
  2118: s_add_u32 s30, s61, 12
  211c: v_mul_legacy_f32_e32 v91, v9, v70
  2120: s_buffer_load_dword s16, s[32:35], s30
  2128: v_mul_f32_e32 v71, v107, v71
  212c: s_andn2_b32 vcc_lo, exec_lo, s1
  2130: v_cvt_f32_f16_e32 v104, s43
  2134: v_fmac_f32_e32 v91, v8, v69
  2138: v_fmac_f32_e32 v91, v7, v67
  213c: s_waitcnt lgkmcnt(0)
  2140: v_cvt_f32_f16_e32 v103, s16
  2144: s_cbranch_vccnz 0x14c                                ; -> L_2678
  2148: s_buffer_load_dwordx8 s[16:23], s[32:35], s61
  2150: v_cvt_f32_ubyte3_e32 v75, s4
  2154: v_mul_legacy_f32_e32 v83, 0x3b808081, v75            ; 0x3b808081=0.003921569f
  215c: v_mul_legacy_f32_e32 v77, v109, v83
  2160: v_mul_legacy_f32_e32 v76, v110, v83
  2164: v_mul_legacy_f32_e32 v75, v111, v83
  2168: v_sqrt_f32_e64 v79, |v91|
  2170: s_mov_b32 s40, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  2178: v_cmp_gt_f32_e32 vcc_lo, 0, v91
  217c: s_movk_i32 s52, 0x92
  2180: v_sub_f32_e64 v98, -v81, v83
  2188: v_fma_f32 v74, -v109, -v81, -v74
  2190: v_fma_f32 v73, -v110, -v81, -v73
  2198: v_cvt_f32_f16_e32 v92, s39
  219c: s_waitcnt lgkmcnt(0)
  21a0: v_add_f32_e32 v84, s17, v77
  21a4: v_sub_f32_e32 v96, v84, v15
  21a8: v_add_f32_e32 v89, s16, v76
  21ac: v_add_f32_e32 v85, s18, v75
  21b0: v_sub_f32_e32 v95, v89, v13
  21b4: v_mul_legacy_f32_e32 v75, v96, v96
  21b8: v_sub_f32_e32 v76, v85, v14
  21bc: s_load_dwordx4 s[16:19], s[8:9], 0x140
  21c4: s_load_dwordx8 s[24:31], s[8:9], 0xc80
  21cc: v_fmac_f32_e32 v75, v95, v95
  21d0: v_cndmask_b32_e64 v79, v79, -v79, vcc_lo
  21d8: v_subrev_f32_e32 v91, v84, v15
  21dc: v_mul_legacy_f32_e32 v74, v74, v74
  21e0: v_subrev_f32_e32 v97, v89, v13
  21e4: v_fmac_f32_e32 v75, v76, v76
  21e8: v_fma_f32 v79, v79, 0.5, 0.5
  21f0: v_mul_legacy_f32_e32 v84, v109, v70
  21f4: v_fmac_f32_e32 v74, v73, v73
  21f8: v_fma_f32 v72, -v111, -v81, -v72
  2200: v_add_f32_e32 v77, s53, v75
  2204: v_subrev_f32_e32 v99, v85, v14
  2208: v_fma_f32 v73, v110, -v69, -v84
  2210: v_cvt_f32_f16_e32 v90, s5
  2214: v_fmac_f32_e32 v74, v72, v72
  2218: v_rcp_f32_e32 v77, v77
  221c: v_fmac_f32_e64 v73, -v111, v67 clamp
  2224: v_cvt_f32_f16_e32 v89, s23
  2228: s_mov_b32 s1, exec_lo
  222c: v_sqrt_f32_e32 v74, v74
  2230: v_mul_legacy_f32_e32 v78, s53, v77
  2234: s_mov_b32 s53, 0xc00000
  223c: v_rsq_f32_e32 v75, v75
  2240: v_rsq_f32_e32 v77, v78
  2244: v_fma_f32 v77, v77, s40, 0xbc257eb5 clamp            ; 0xbc257eb5=-0.01010101f
  2250: v_sqrt_f32_e32 v77, v77
  2254: s_waitcnt lgkmcnt(0)
  2258: image_sample_lz v86, [v79,v77], s[24:31], s[52:55] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2264: v_mul_legacy_f32_e32 v77, v109, v34
  2268: s_lshr_b32 s24, s39, 16
  226c: v_cvt_f32_f16_e32 v88, s24
  2270: s_lshl_b32 s24, s78, 3
  2274: v_fmac_f32_e32 v77, v110, v32
  2278: s_buffer_load_dword s16, s[16:19], s24
  2280: v_sub_f32_e64 v88, -v81, v88
  2288: s_lshr_b32 s17, s5, 16
  228c: v_fmac_f32_e64 v77, v33, v111 clamp
  2294: v_cvt_f32_f16_e32 v93, s17
  2298: v_max_f32_e32 v83, 0, v88
  229c: v_mul_legacy_f32_e32 v88, v103, v68
  22a0: v_add_f32_e32 v77, 0x3a83126f, v77                   ; 0x3a83126f=0.001f
  22a8: v_subrev_f32_e32 v84, v93, v90
  22ac: v_cvt_f32_f16_sdwa v90, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  22b4: v_mul_legacy_f32_e64 v83, v83, v92 clamp
  22bc: v_fma_f32 v79, v109, -v77, v34
  22c4: v_fma_f32 v80, v110, -v77, v32
  22cc: v_fma_f32 v77, v111, -v77, v33
  22d4: v_mul_legacy_f32_e32 v72, v83, v83
  22d8: v_mul_legacy_f32_e32 v82, v109, v79
  22dc: s_waitcnt lgkmcnt(0)
  22e0: v_cmp_le_f32_e64 vcc_lo, -v81, s16
  22e8: v_fma_f32 v73, v73, v89, v90 clamp
  22f0: v_mul_legacy_f32_e32 v72, v84, v72
  22f4: v_fma_f32 v84, v104, v68, s42 clamp
  22fc: v_fmac_f32_e32 v82, v110, v80
  2300: v_cndmask_b32_e64 v81, 0, 1.0, vcc_lo
  2308: v_fmac_f32_e32 v82, v111, v77
  230c: v_mul_legacy_f32_e32 v81, v81, v87
  2310: v_fma_f32 v87, v73, -v73, v73
  2318: v_rcp_f32_e32 v82, v82
  231c: v_mul_legacy_f32_e32 v82, v98, v82
  2320: v_fma_f32 v79, v79, v82, v91
  2328: v_fma_f32 v80, v80, v82, v97
  2330: v_fma_f32 v92, v77, v82, v99
  2338: v_fma_f32 v77, -v88, v88, 1.0 clamp
  2340: v_fma_f32 v82, v83, -2.0, 0x40400000                 ; 0x40400000=3f
  234c: v_mul_legacy_f32_e32 v85, v79, v79
  2350: v_mul_legacy_f32_e32 v77, v77, v77
  2354: v_fma_f32 v72, v72, v82, v93
  235c: v_fmac_f32_e32 v85, v80, v80
  2360: v_mul_legacy_f32_e32 v82, v73, v73
  2364: v_mul_legacy_f32_e32 v77, v77, v81
  2368: v_mul_legacy_f32_e64 v72, v72, v74 clamp
  2370: v_fmac_f32_e32 v85, v92, v92
  2374: v_mul_legacy_f32_e32 v74, v82, v82
  2378: v_mul_legacy_f32_e32 v77, v77, v84
  237c: v_rsq_f32_e32 v83, v85
  2380: v_fma_f32 v85, -v73, v73, 0x40400000                 ; 0x40400000=3f
  238c: v_fmac_f32_e64 v85, -v73, v73
  2394: v_mul_legacy_f32_e32 v73, v77, v73
  2398: v_mul_legacy_f32_e64 v83, v108, v83 clamp
  23a0: v_fmac_f32_e32 v87, v74, v85
  23a4: v_fma_f32 v74, v72, -2.0, 0x40400000                 ; 0x40400000=3f
  23b0: v_mul_legacy_f32_e32 v72, v72, v72
  23b4: v_fma_f32 v81, v79, v83, v96
  23bc: v_mul_legacy_f32_e32 v73, v73, v87
  23c0: v_fma_f32 v82, v80, v83, v95
  23c8: v_fma_f32 v72, -v72, v74, 1.0
  23d0: v_fma_f32 v85, v92, v83, v76
  23d8: v_mul_legacy_f32_e32 v84, v81, v81
  23dc: v_mov_b32_e32 v80, v69
  23e0: v_mov_b32_e32 v83, v70
  23e4: v_mul_legacy_f32_e32 v77, v73, v72
  23e8: v_mul_legacy_f32_e32 v72, s38, v78
  23ec: v_fmac_f32_e32 v84, v82, v82
  23f0: v_mov_b32_e32 v79, v67
  23f4: v_mul_legacy_f32_e32 v73, v76, v75
  23f8: v_mul_legacy_f32_e32 v74, v96, v75
  23fc: v_mul_legacy_f32_e32 v78, v72, v77
  2400: v_mul_legacy_f32_e32 v72, v95, v75
  2404: v_fmac_f32_e32 v84, v85, v85
  2408: s_waitcnt vmcnt(0)
  240c: v_mul_legacy_f32_e32 v75, v78, v86
  2410: v_cmpx_lt_f32_e32 0x38d1b717, v84                    ; 0x38d1b717=0.0001f
  2418: v_rsq_f32_e32 v79, v84
  241c: v_mul_legacy_f32_e32 v80, v79, v82
  2420: v_mul_legacy_f32_e32 v83, v79, v81
  2424: v_mul_legacy_f32_e32 v79, v79, v85
  2428: s_mov_b32 exec_lo, s1
  242c: v_mul_legacy_f32_e32 v81, v109, v29
  2430: v_mul_legacy_f32_e32 v85, v109, v96
  2434: v_mov_b32_e32 v90, 1.0
  2438: s_andn2_b32 vcc_lo, exec_lo, s71
  243c: v_fmac_f32_e32 v81, v110, v27
  2440: v_fmac_f32_e32 v85, v110, v95
  2444: v_mov_b32_e32 v89, v90
  2448: v_mov_b32_e32 v88, v90
  244c: v_fmac_f32_e64 v81, v28, v111 clamp
  2454: v_fmac_f32_e32 v85, v111, v76
  2458: v_add_f32_e32 v81, 0x3a83126f, v81                   ; 0x3a83126f=0.001f
  2460: v_fma_f32 v84, v109, -v81, v29
  2468: v_fma_f32 v82, v110, -v81, v27
  2470: v_fma_f32 v81, v111, -v81, v28
  2478: v_mul_legacy_f32_e32 v86, v109, v84
  247c: v_fmac_f32_e32 v86, v110, v82
  2480: v_fmac_f32_e32 v86, v111, v81
  2484: v_rcp_f32_e32 v86, v86
  2488: v_mul_legacy_f32_e32 v85, v85, v86
  248c: v_fmac_f32_e32 v91, v84, v85
  2490: v_fmac_f32_e32 v99, v81, v85
  2494: v_fmac_f32_e32 v97, v82, v85
  2498: v_mul_legacy_f32_e32 v81, v91, v91
  249c: v_fmac_f32_e32 v81, v97, v97
  24a0: v_fmac_f32_e32 v81, v99, v99
  24a4: v_rsq_f32_e32 v81, v81
  24a8: v_mul_legacy_f32_e64 v81, v108, v81 clamp
  24b0: v_fma_f32 v86, v81, v91, v96
  24b8: v_fma_f32 v84, v81, v97, v95
  24c0: v_fma_f32 v81, v81, v99, v76
  24c8: v_mul_legacy_f32_e32 v82, v86, v86
  24cc: v_fmac_f32_e32 v82, v84, v84
  24d0: v_fmac_f32_e32 v82, v81, v81
  24d4: v_add_f32_e32 v82, 0x358637bd, v82                   ; 0x358637bd=1e-06f
  24dc: v_rsq_f32_e32 v82, v82
  24e0: v_mul_legacy_f32_e32 v85, v84, v82
  24e4: v_mul_legacy_f32_e32 v84, v81, v82
  24e8: v_mul_legacy_f32_e32 v81, v82, v82
  24ec: v_mul_legacy_f32_e32 v86, v86, v82
  24f0: v_mul_legacy_f32_e32 v77, v81, v77
  24f4: s_cbranch_vccnz 40                                   ; -> L_2598
  24f8: v_mul_legacy_f32_e32 v81, v109, v70
  24fc: v_mul_legacy_f32_e32 v87, s67, v70
  2500: v_mul_legacy_f32_e32 v70, s63, v70
  2504: s_lshr_b32 s1, s46, 16
  2508: s_lshr_b32 s16, s48, 16
  250c: v_fmac_f32_e32 v81, v110, v69
  2510: v_cvt_f32_f16_e32 v92, s1
  2514: v_fmac_f32_e32 v87, s66, v69
  2518: v_fmac_f32_e32 v70, s62, v69
  251c: v_fmac_f32_e32 v81, v111, v67
  2520: s_lshl_b32 s1, s75, 5
  2524: v_cvt_f32_f16_e32 v88, s16
  2528: v_fmac_f32_e32 v87, s47, v67
  252c: v_fmac_f32_e32 v70, s45, v67
  2530: v_mul_legacy_f32_e32 v69, v92, v81
  2534: s_load_dwordx8 s[16:23], s[14:15], s1
  253c: v_cvt_f32_f16_e32 v90, s46
  2540: v_mul_legacy_f32_e32 v87, v90, v87
  2544: v_rcp_f32_e32 v69, v69
  2548: v_mul_legacy_f32_e32 v70, v90, v70
  254c: v_cvt_f32_f16_e32 v89, s48
  2550: v_mul_legacy_f32_e32 v89, 0.5, v89
  2554: v_mul_legacy_f32_e32 v88, 0.5, v88
  2558: s_movk_i32 s24, 0x1b6
  255c: v_mul_legacy_f32_e32 v81, v87, v69
  2560: v_mul_legacy_f32_e32 v69, v70, v69
  2564: s_mov_b32 s25, 0xc00000
  256c: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2574: s_mov_b32 s27, 0
  2578: v_fma_f32 v70, v89, v81, 0.5
  2580: v_fma_f32 v69, -v88, v69, 0.5
  2588: s_waitcnt lgkmcnt(0)
  258c: image_sample_lz v[88:90], [v70,v69], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_2598:
  2598: v_mov_b32_e32 v94, 1.0
  259c: s_andn2_b32 vcc_lo, exec_lo, s7
  25a0: v_mov_b32_e32 v93, v94
  25a4: v_mov_b32_e32 v92, v94
  25a8: v_mov_b32_e32 v102, v94
  25ac: v_mov_b32_e32 v101, v94
  25b0: v_mov_b32_e32 v100, v94
  25b4: s_cbranch_vccnz 0x4b8                                ; -> L_3898
  25b8: v_mul_legacy_f32_e32 v69, s67, v96
  25bc: v_mul_legacy_f32_e32 v70, s63, v96
  25c0: s_lshl_b32 s1, s74, 5
  25c4: v_add_f32_e32 v81, 1.0, v98
  25c8: s_load_dwordx8 s[16:23], s[14:15], s1
  25d0: v_fma_f32 v69, -v95, s66, -v69
  25d8: v_fma_f32 v70, -v95, s62, -v70
  25e0: v_mul_legacy_f32_e64 v87, v98, v106 clamp
  25e8: v_rcp_f32_e32 v81, v81
  25ec: s_movk_i32 s24, 0x92
  25f0: v_fmac_f32_e64 v69, -v76, s47
  25f8: v_fmac_f32_e64 v70, -v76, s45
  2600: v_mul_legacy_f32_e32 v87, v107, v87
  2604: s_mov_b32 s25, 0xc00000
  260c: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2614: v_mul_legacy_f32_e32 v69, s50, v69
  2618: v_mul_legacy_f32_e32 v70, s51, v70
  261c: s_mov_b32 s27, 0
  2620: v_fma_f32 v69, v69, v81, s36
  2628: v_fma_f32 v70, -v70, v81, s49
  2630: s_waitcnt lgkmcnt(0)
  2634: image_sample_l v[100:102], [v69,v70,v87], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2640: v_mul_legacy_f32_e32 v69, s67, v91
  2644: v_mul_legacy_f32_e32 v70, s63, v91
  2648: v_fmac_f32_e32 v69, s66, v97
  264c: v_fmac_f32_e32 v70, s62, v97
  2650: v_fmac_f32_e32 v69, s47, v99
  2654: v_fmac_f32_e32 v70, s45, v99
  2658: v_fma_f32 v69, v69, s50, s36
  2660: v_fma_f32 v70, -v70, s51, s49
  2668: image_sample_l v[92:94], [v69,v70,v71], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2674: s_branch 0x488                                       ; -> L_3898
L_2678:
  2678: v_cmp_ne_u32_e32 vcc_lo, 0, v79
  267c: s_cbranch_vccz 0x158                                 ; -> L_2be0
  2680: v_cmp_ne_u32_e32 vcc_lo, 2, v79
  2684: s_cbranch_vccnz 0x23c                                ; -> L_2f78
  2688: s_buffer_load_dwordx4 s[28:31], s[32:35], s61
  2690: v_mul_legacy_f32_e64 v68, s52, 0.5
  2698: v_mul_legacy_f32_e32 v99, s52, v110
  269c: v_mul_legacy_f32_e32 v96, s52, v109
  26a0: v_mul_legacy_f32_e32 v70, v109, v68
  26a4: v_mul_legacy_f32_e32 v69, v110, v68
  26a8: v_mul_legacy_f32_e32 v72, v99, v99
  26ac: v_mul_legacy_f32_e32 v73, v96, v96
  26b0: v_mul_legacy_f32_e32 v68, v111, v68
  26b4: v_mul_legacy_f32_e32 v98, s52, v111
  26b8: v_mul_legacy_f32_e32 v74, v98, v98
  26bc: v_add_f32_e32 v72, v73, v72
  26c0: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  26c8: s_mov_b32 s24, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  26d0: s_mov_b32 s25, 0xc00000
  26d8: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  26e0: v_add_f32_e32 v72, v74, v72
  26e4: s_waitcnt lgkmcnt(0)
  26e8: v_sub_f32_e32 v90, s29, v70
  26ec: v_sub_f32_e32 v92, s28, v69
  26f0: v_subrev_f32_e32 v69, v90, v15
  26f4: v_sub_f32_e32 v95, s30, v68
  26f8: v_subrev_f32_e32 v68, v92, v13
  26fc: v_mul_legacy_f32_e32 v69, v96, v69
  2700: v_subrev_f32_e32 v70, v95, v14
  2704: s_mov_b32 s27, 0
  2708: v_mul_legacy_f32_e64 v97, s52, s52
  2710: v_fmac_f32_e32 v69, v99, v68
  2714: v_rcp_f32_e32 v68, v72
  2718: v_fmac_f32_e32 v69, v98, v70
  271c: v_mul_legacy_f32_e64 v68, v69, v68 clamp
  2724: v_fma_f32 v75, v68, v96, v90
  272c: v_fma_f32 v77, v68, v99, v92
  2734: v_fma_f32 v79, v68, v98, v95
  273c: v_sub_f32_e32 v78, v75, v15
  2740: v_sub_f32_e32 v80, v77, v13
  2744: v_sub_f32_e32 v83, v79, v14
  2748: v_sub_f32_e32 v77, s28, v77
  274c: v_sub_f32_e32 v75, s29, v75
  2750: v_mul_legacy_f32_e32 v68, v78, v78
  2754: v_sub_f32_e32 v79, s30, v79
  2758: v_fmac_f32_e32 v68, v80, v80
  275c: v_fmac_f32_e32 v68, v83, v83
  2760: v_rsq_f32_e32 v69, v68
  2764: v_rcp_f32_e32 v70, v68
  2768: v_mul_legacy_f32_e32 v74, v78, v69
  276c: v_mul_legacy_f32_e32 v72, v80, v69
  2770: v_mul_legacy_f32_e32 v73, v83, v69
  2774: v_fma_f32 v86, v80, v69, -v27
  277c: v_mul_legacy_f32_e32 v81, v9, v74
  2780: v_mul_legacy_f32_e32 v82, s53, v70
  2784: v_fmac_f32_e32 v81, v8, v72
  2788: v_rsq_f32_e32 v70, v82
  278c: v_fmac_f32_e32 v81, v7, v73
  2790: v_sqrt_f32_e64 v84, |v81|
  2798: v_fma_f32 v70, v70, s24, 0xbc257eb5 clamp            ; 0xbc257eb5=-0.01010101f
  27a4: v_cmp_gt_f32_e32 vcc_lo, 0, v81
  27a8: s_movk_i32 s24, 0x92
  27ac: v_sqrt_f32_e32 v70, v70
  27b0: v_cndmask_b32_e64 v81, v84, -v84, vcc_lo
  27b8: v_mul_legacy_f32_e32 v84, v96, v40
  27bc: s_andn2_b32 vcc_lo, exec_lo, s71
  27c0: v_fma_f32 v81, v81, 0.5, 0.5
  27c8: v_fmac_f32_e32 v84, v99, v41
  27cc: image_sample_lz v88, [v81,v70], s[16:23], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  27d8: v_mul_legacy_f32_e32 v70, v64, v64
  27dc: v_fma_f32 v81, v78, v69, -v29
  27e4: v_fmac_f32_e32 v84, v98, v42
  27e8: v_fma_f32 v85, v86, v70, v27
  27f0: v_fma_f32 v89, v81, v70, v29
  27f8: v_fma_f32 v81, v83, v69, -v28
  2800: v_sub_f32_e32 v69, v90, v15
  2804: v_fma_f32 v90, -v84, v84, v97
  280c: v_mul_legacy_f32_e32 v86, v96, v89
  2810: v_fma_f32 v91, v81, v70, v28
  2818: v_sub_f32_e32 v70, v92, v13
  281c: v_mul_legacy_f32_e32 v92, v40, v69
  2820: v_mul_legacy_f32_e32 v93, v96, v69
  2824: v_fmac_f32_e32 v86, v99, v85
  2828: v_mul_legacy_f32_e32 v94, v89, v69
  282c: v_sub_f32_e32 v81, v95, v14
  2830: v_fmac_f32_e32 v92, v41, v70
  2834: v_fmac_f32_e32 v93, v99, v70
  2838: v_fmac_f32_e32 v86, v98, v91
  283c: v_fmac_f32_e32 v94, v85, v70
  2840: v_rcp_f32_e32 v90, v90
  2844: v_fmac_f32_e32 v92, v42, v81
  2848: v_fmac_f32_e32 v93, v98, v81
  284c: v_fma_f32 v95, -v86, v86, v97
  2854: v_fmac_f32_e32 v94, v91, v81
  2858: v_fma_f32 v84, v84, v92, -v93
  2860: v_rcp_f32_e32 v95, v95
  2864: v_fma_f32 v86, v86, v94, -v93
  286c: v_mul_legacy_f32_e64 v84, v84, v90 clamp
  2874: v_fma_f32 v92, v96, v84, v69
  287c: v_mul_legacy_f32_e64 v86, v86, v95 clamp
  2884: v_fma_f32 v93, v99, v84, v70
  288c: v_fma_f32 v84, v98, v84, v81
  2894: v_mul_legacy_f32_e32 v94, v92, v40
  2898: v_fmac_f32_e32 v69, v96, v86
  289c: v_fmac_f32_e32 v70, v99, v86
  28a0: v_fmac_f32_e32 v81, v98, v86
  28a4: v_cvt_f32_ubyte3_e32 v98, s40
  28a8: v_fmac_f32_e32 v94, v93, v41
  28ac: v_mul_legacy_f32_e32 v90, v69, v89
  28b0: v_mul_legacy_f32_e32 v105, 0x3b808081, v98           ; 0x3b808081=0.003921569f
  28b8: v_mul_legacy_f32_e32 v99, v103, v68
  28bc: v_fmac_f32_e32 v94, v84, v42
  28c0: v_fmac_f32_e32 v90, v70, v85
  28c4: v_fmac_f32_e32 v80, v105, v77
  28c8: v_fmac_f32_e32 v78, v105, v75
  28cc: v_fma_f32 v95, v94, v40, -v92
  28d4: v_fmac_f32_e32 v90, v81, v91
  28d8: v_fma_f32 v96, v94, v41, -v93
  28e0: v_fma_f32 v94, v94, v42, -v84
  28e8: v_fmac_f32_e32 v83, v105, v79
  28ec: v_mul_legacy_f32_e32 v97, v95, v95
  28f0: v_fma_f32 v86, v90, v89, -v69
  28f8: v_fma_f32 v85, v90, v85, -v70
  2900: v_fma_f32 v100, v90, v91, -v81
  2908: v_mul_legacy_f32_e32 v79, s38, v82
  290c: v_fmac_f32_e32 v97, v96, v96
  2910: v_mul_legacy_f32_e32 v89, v86, v86
  2914: v_mov_b32_e32 v90, 1.0
  2918: v_fmac_f32_e32 v97, v94, v94
  291c: v_fmac_f32_e32 v89, v85, v85
  2920: v_rsq_f32_e32 v91, v97
  2924: v_fmac_f32_e32 v89, v100, v100
  2928: v_add_f32_e32 v89, 0x38d1b717, v89                   ; 0x38d1b717=0.0001f
  2930: v_mul_legacy_f32_e64 v97, v91, v108 clamp
  2938: v_rsq_f32_e32 v98, v89
  293c: v_fma_f32 v91, -v99, v99, 1.0 clamp
  2944: v_mov_b32_e32 v89, v90
  2948: v_fmac_f32_e32 v92, v97, v95
  294c: v_fmac_f32_e32 v93, v97, v96
  2950: v_mul_legacy_f32_e32 v99, v91, v91
  2954: v_fmac_f32_e32 v84, v97, v94
  2958: v_mul_legacy_f32_e32 v94, s63, v78
  295c: v_mul_legacy_f32_e32 v77, v92, v92
  2960: v_mul_legacy_f32_e64 v101, v98, v108 clamp
  2968: v_mul_legacy_f32_e32 v75, v99, v87
  296c: v_mul_legacy_f32_e32 v87, s67, v78
  2970: v_mul_legacy_f32_e32 v97, v109, v78
  2974: v_fmac_f32_e32 v77, v93, v93
  2978: v_fma_f32 v91, v101, v86, v69
  2980: v_fma_f32 v95, v101, v85, v70
  2988: v_fma_f32 v96, v101, v100, v81
  2990: v_fma_f32 v98, v68, v104, s42 clamp
  2998: v_fmac_f32_e32 v77, v84, v84
  299c: v_mul_legacy_f32_e32 v102, v91, v91
  29a0: v_fmac_f32_e32 v87, s66, v80
  29a4: v_fmac_f32_e32 v97, v110, v80
  29a8: v_mul_legacy_f32_e32 v75, v75, v98
  29ac: v_rsq_f32_e32 v77, v77
  29b0: v_fmac_f32_e32 v102, v95, v95
  29b4: v_fmac_f32_e32 v94, s62, v80
  29b8: v_fmac_f32_e32 v87, s47, v83
  29bc: v_fmac_f32_e32 v97, v111, v83
  29c0: v_mul_legacy_f32_e32 v98, v101, v85
  29c4: v_fmac_f32_e32 v102, v96, v96
  29c8: v_fma_f32 v104, -s45, v83, -v94
  29d0: v_mul_legacy_f32_e32 v99, v101, v86
  29d4: v_mul_legacy_f32_e32 v103, v101, v100
  29d8: v_mul_legacy_f32_e32 v80, v93, v77
  29dc: v_add_f32_e32 v78, 0x38d1b717, v102                  ; 0x38d1b717=0.0001f
  29e4: v_mul_legacy_f32_e32 v83, v92, v77
  29e8: v_rsq_f32_e32 v82, v78
  29ec: v_mul_legacy_f32_e32 v78, v79, v75
  29f0: v_mul_legacy_f32_e32 v79, v84, v77
  29f4: v_mul_legacy_f32_e32 v77, v82, v82
  29f8: v_mul_legacy_f32_e32 v85, v95, v82
  29fc: v_mul_legacy_f32_e32 v86, v91, v82
  2a00: v_mul_legacy_f32_e32 v84, v96, v82
  2a04: v_mul_legacy_f32_e32 v77, v77, v75
  2a08: s_waitcnt vmcnt(0)
  2a0c: v_mul_legacy_f32_e32 v75, v78, v88
  2a10: v_mov_b32_e32 v88, v90
  2a14: s_cbranch_vccnz 22                                   ; -> L_2a70
  2a18: s_lshl_b32 s1, s75, 5
  2a1c: v_cubema_f32 v88, v87, v104, v97
  2a24: s_load_dwordx8 s[16:23], s[14:15], s1
  2a2c: v_mov_b32_e32 v89, 0x3fc00000                        ; 0x3fc00000=1.5f
  2a34: v_cubesc_f32 v90, v87, v104, v97
  2a3c: v_cubetc_f32 v92, v87, v104, v97
  2a44: v_rcp_f32_e64 v88, |v88|
  2a4c: v_mad_f32 v90, v90, v88, v89
  2a54: v_mac_f32_e32 v89, v92, v88
  2a58: v_cubeid_f32 v88, v87, v104, v97
  2a60: s_waitcnt lgkmcnt(0)
  2a64: image_sample_lz v[88:90], [v90,v89,v88], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_2a70:
  2a70: v_mov_b32_e32 v94, 1.0
  2a74: s_andn2_b32 vcc_lo, exec_lo, s7
  2a78: v_mov_b32_e32 v93, v94
  2a7c: v_mov_b32_e32 v92, v94
  2a80: v_mov_b32_e32 v102, v94
  2a84: v_mov_b32_e32 v101, v94
  2a88: v_mov_b32_e32 v100, v94
  2a8c: s_cbranch_vccnz 0x382                                ; -> L_3898
  2a90: s_lshl_b32 s1, s74, 5
  2a94: v_cubesc_f32 v92, v87, v104, v97
  2a9c: v_cubetc_f32 v93, v87, v104, v97
  2aa4: v_cubeid_f32 v94, v87, v104, v97
  2aac: v_cubema_f32 v87, v87, v104, v97
  2ab4: s_load_dwordx8 s[16:23], s[14:15], s1
  2abc: v_mov_b32_e32 v105, 0x3fc00000                       ; 0x3fc00000=1.5f
  2ac4: v_fmac_f32_e64 v91, -v99, v76
  2acc: s_mov_b32 s24, 0
  2ad0: v_rcp_f32_e64 v87, |v87|
  2ad8: s_mov_b32 s25, 0xc00000
  2ae0: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2ae8: s_mov_b32 s27, 0
  2aec: v_mul_legacy_f32_e32 v97, 0x42200000, v108           ; 0x42200000=40f
  2af4: v_fmac_f32_e64 v95, -v98, v76
  2afc: v_mul_legacy_f32_e32 v91, v91, v82
  2b00: v_fmac_f32_e64 v96, -v103, v76
  2b08: s_buffer_load_dwordx4 s[28:31], s[32:35], s61
  2b10: v_mad_f32 v92, v92, v87, v105
  2b18: v_mad_f32 v87, v93, v87, v105
  2b20: v_mul_legacy_f32_e32 v76, v96, v82
  2b24: s_waitcnt lgkmcnt(0)
  2b28: image_sample_l v[100:102], [v92,v87,v94,v97], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2b34: v_mul_legacy_f32_e32 v87, v69, v69
  2b38: v_mul_legacy_f32_e32 v92, v95, v82
  2b3c: v_mul_legacy_f32_e32 v69, v91, v69
  2b40: v_fmac_f32_e32 v87, v70, v70
  2b44: v_fmac_f32_e32 v69, v92, v70
  2b48: v_fmac_f32_e32 v87, v81, v81
  2b4c: v_fmac_f32_e32 v69, v76, v81
  2b50: v_subrev_f32_e32 v81, s28, v13
  2b54: v_sub_f32_e32 v70, s53, v87
  2b58: v_subrev_f32_e32 v87, s30, v14
  2b5c: v_fmac_f32_e32 v70, v69, v69
  2b60: v_sqrt_f32_e32 v70, v70
  2b64: v_sub_f32_e32 v69, v69, v70
  2b68: v_subrev_f32_e32 v70, s29, v15
  2b6c: v_fmac_f32_e32 v81, v69, v92
  2b70: v_fmac_f32_e32 v70, v69, v91
  2b74: v_fmac_f32_e32 v87, v69, v76
  2b78: v_mul_legacy_f32_e32 v69, s67, v70
  2b7c: v_mul_legacy_f32_e32 v76, s63, v70
  2b80: v_mul_legacy_f32_e32 v70, v109, v70
  2b84: v_fmac_f32_e32 v69, s66, v81
  2b88: v_fmac_f32_e32 v76, s62, v81
  2b8c: v_fmac_f32_e32 v70, v110, v81
  2b90: v_fmac_f32_e32 v69, s47, v87
  2b94: v_fmac_f32_e32 v76, s45, v87
  2b98: v_fmac_f32_e32 v70, v111, v87
  2b9c: v_cubema_f32 v91, -v69, v76, -v70
  2ba4: v_cubetc_f32 v81, -v69, v76, -v70
  2bac: v_cubesc_f32 v87, -v69, v76, -v70
  2bb4: v_cubeid_f32 v69, -v69, v76, -v70
  2bbc: v_rcp_f32_e64 v91, |v91|
  2bc4: v_mad_f32 v70, v87, v91, v105
  2bcc: v_mac_f32_e32 v105, v81, v91
  2bd0: image_sample_l v[92:94], [v70,v105,v69,v71], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2bdc: s_branch 0x32e                                       ; -> L_3898
L_2be0:
  2be0: v_rcp_f32_e32 v75, v68
  2be4: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  2bec: s_mov_b32 s1, 0x3c257eb5                             ; 0x3c257eb5=0.01010101f
  2bf4: v_cmp_gt_f32_e32 vcc_lo, 0, v91
  2bf8: s_mov_b32 s27, 0
  2bfc: v_sqrt_f32_e64 v78, |v91|
  2c04: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2c0c: s_mov_b32 s25, 0xc00000
  2c14: s_movk_i32 s24, 0x92
  2c18: v_mul_legacy_f32_e32 v85, v103, v68
  2c1c: v_mul_legacy_f32_e32 v75, s53, v75
  2c20: v_mov_b32_e32 v90, 1.0
  2c24: v_fma_f32 v85, -v85, v85, 1.0 clamp
  2c2c: v_rsq_f32_e32 v77, v75
  2c30: v_cndmask_b32_e64 v78, v78, -v78, vcc_lo
  2c38: v_mul_legacy_f32_e32 v75, s38, v75
  2c3c: v_mov_b32_e32 v88, v90
  2c40: v_mov_b32_e32 v89, v90
  2c44: s_andn2_b32 vcc_lo, exec_lo, s71
  2c48: v_fma_f32 v78, v78, 0.5, 0.5
  2c50: v_fma_f32 v77, v77, s1, 0xbc257eb5 clamp             ; 0xbc257eb5=-0.01010101f
  2c5c: v_sqrt_f32_e32 v77, v77
  2c60: s_waitcnt lgkmcnt(0)
  2c64: image_sample_lz v92, [v78,v77], s[16:23], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2c70: v_mul_legacy_f32_e32 v77, v74, v29
  2c74: v_mul_legacy_f32_e32 v78, v74, v40
  2c78: v_fmac_f32_e32 v77, v73, v27
  2c7c: v_fmac_f32_e32 v78, v73, v41
  2c80: v_fmac_f32_e32 v77, v72, v28
  2c84: v_fmac_f32_e32 v78, v72, v42
  2c88: v_fma_f32 v79, v77, v29, -v74
  2c90: v_fma_f32 v80, v78, v40, -v74
  2c98: v_fma_f32 v81, v77, v27, -v73
  2ca0: v_fma_f32 v83, v78, v41, -v73
  2ca8: v_fma_f32 v77, v77, v28, -v72
  2cb0: v_mul_legacy_f32_e32 v82, v79, v79
  2cb4: v_mul_legacy_f32_e32 v84, v80, v80
  2cb8: v_fma_f32 v78, v78, v42, -v72
  2cc0: v_fmac_f32_e32 v82, v81, v81
  2cc4: v_fmac_f32_e32 v84, v83, v83
  2cc8: v_fmac_f32_e32 v82, v77, v77
  2ccc: v_fmac_f32_e32 v84, v78, v78
  2cd0: v_rsq_f32_e32 v82, v82
  2cd4: v_rsq_f32_e32 v84, v84
  2cd8: v_mul_legacy_f32_e64 v82, v82, v108 clamp
  2ce0: v_mul_legacy_f32_e64 v84, v84, v108 clamp
  2ce8: v_fma_f32 v79, v82, v79, v74
  2cf0: v_fma_f32 v93, v82, v81, v73
  2cf8: v_fma_f32 v77, v82, v77, v72
  2d00: v_mul_legacy_f32_e32 v82, v85, v85
  2d04: v_fma_f32 v80, v84, v80, v74
  2d0c: v_mul_legacy_f32_e32 v81, v79, v79
  2d10: v_fma_f32 v94, v84, v83, v73
  2d18: v_fma_f32 v95, v84, v78, v72
  2d20: v_mul_legacy_f32_e32 v84, v82, v87
  2d24: v_mul_legacy_f32_e32 v83, v80, v80
  2d28: v_fmac_f32_e32 v81, v93, v93
  2d2c: v_fma_f32 v78, v104, v68, s42 clamp
  2d34: v_mul_legacy_f32_e32 v85, s63, v70
  2d38: v_mul_legacy_f32_e32 v87, s67, v70
  2d3c: v_fmac_f32_e32 v83, v94, v94
  2d40: v_fmac_f32_e32 v81, v77, v77
  2d44: v_mul_legacy_f32_e32 v96, v84, v78
  2d48: v_fmac_f32_e32 v85, s62, v69
  2d4c: v_fmac_f32_e32 v87, s66, v69
  2d50: v_fmac_f32_e32 v83, v95, v95
  2d54: v_rsq_f32_e32 v82, v81
  2d58: v_mul_legacy_f32_e32 v81, v109, v70
  2d5c: v_mul_legacy_f32_e32 v78, v75, v96
  2d60: v_fma_f32 v91, -s45, v67, -v85
  2d68: v_fmac_f32_e32 v87, s47, v67
  2d6c: v_rsq_f32_e32 v97, v83
  2d70: v_fmac_f32_e32 v81, v110, v69
  2d74: v_mul_legacy_f32_e32 v75, v82, v82
  2d78: v_mul_legacy_f32_e32 v84, v77, v82
  2d7c: v_mul_legacy_f32_e32 v86, v79, v82
  2d80: v_fmac_f32_e32 v81, v111, v67
  2d84: v_mul_legacy_f32_e32 v85, v93, v82
  2d88: v_mul_legacy_f32_e32 v83, v80, v97
  2d8c: v_mul_legacy_f32_e32 v77, v75, v96
  2d90: v_mul_legacy_f32_e32 v79, v95, v97
  2d94: v_mul_legacy_f32_e32 v80, v94, v97
  2d98: s_waitcnt vmcnt(0)
  2d9c: v_mul_legacy_f32_e32 v75, v78, v92
  2da0: s_cbranch_vccnz 29                                   ; -> L_2e18
  2da4: s_nop 0
  2da8: s_lshl_b32 s1, s75, 5
  2dac: v_cubema_f32 v88, v87, v91, v81
  2db4: s_load_dwordx8 s[16:23], s[14:15], s1
  2dbc: v_cubesc_f32 v89, v87, v91, v81
  2dc4: v_mov_b32_e32 v90, 0x3fc00000                        ; 0x3fc00000=1.5f
  2dcc: v_cubetc_f32 v92, v87, v91, v81
  2dd4: v_rcp_f32_e64 v88, |v88|
  2ddc: v_cubeid_f32 v93, v87, v91, v81
  2de4: s_movk_i32 s24, 0x92
  2de8: s_mov_b32 s25, 0xc00000
  2df0: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2df8: s_mov_b32 s27, 0
  2dfc: v_mad_f32 v89, v89, v88, v90
  2e04: v_mac_f32_e32 v90, v92, v88
  2e08: s_waitcnt lgkmcnt(0)
  2e0c: image_sample_lz v[88:90], [v89,v90,v93], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_2e18:
  2e18: v_mov_b32_e32 v94, 1.0
  2e1c: s_andn2_b32 vcc_lo, exec_lo, s7
  2e20: v_mov_b32_e32 v93, v94
  2e24: v_mov_b32_e32 v92, v94
  2e28: v_mov_b32_e32 v102, v94
  2e2c: v_mov_b32_e32 v101, v94
  2e30: v_mov_b32_e32 v100, v94
  2e34: s_cbranch_vccnz 0x294                                ; -> L_3888
  2e38: s_lshl_b32 s1, s74, 5
  2e3c: v_cubema_f32 v96, v87, v91, v81
  2e44: s_load_dwordx8 s[16:23], s[14:15], s1
  2e4c: v_cubetc_f32 v92, v87, v91, v81
  2e54: v_cubeid_f32 v93, v87, v91, v81
  2e5c: v_cubesc_f32 v81, v87, v91, v81
  2e64: v_rcp_f32_e64 v87, |v96|
  2e6c: v_mov_b32_e32 v94, 0x3fc00000                        ; 0x3fc00000=1.5f
  2e74: v_mul_legacy_f32_e32 v97, 0x42200000, v108           ; 0x42200000=40f
  2e7c: s_mov_b32 s24, 0
  2e80: s_mov_b32 s25, 0xc00000
  2e88: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2e90: s_mov_b32 s27, 0
  2e94: v_mov_b32_e32 v91, v97
  2e98: v_sub_f32_e32 v91, v67, v84
  2e9c: v_sub_f32_e32 v95, s53, v68
  2ea0: v_mad_f32 v81, v81, v87, v94
  2ea8: v_mad_f32 v87, v92, v87, v94
  2eb0: s_waitcnt lgkmcnt(0)
  2eb4: image_sample_l v[100:102], [v81,v87,v93,v97], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2ec0: v_sub_f32_e32 v81, v70, v86
  2ec4: v_sub_f32_e32 v87, v69, v85
  2ec8: v_fma_f32 v81, v81, v76, v86
  2ed0: v_fma_f32 v87, v87, v76, v85
  2ed8: v_fma_f32 v76, v91, v76, v84
  2ee0: v_mul_legacy_f32_e32 v91, v81, v74
  2ee4: v_fmac_f32_e32 v91, v87, v73
  2ee8: v_fmac_f32_e32 v91, v76, v72
  2eec: v_fmac_f32_e32 v95, v91, v91
  2ef0: v_sqrt_f32_e32 v92, v95
  2ef4: v_sub_f32_e32 v91, v91, v92
  2ef8: v_fma_f32 v74, v91, v81, -v74
  2f00: v_fma_f32 v72, v91, v76, -v72
  2f08: v_fma_f32 v73, v91, v87, -v73
  2f10: v_mul_legacy_f32_e32 v81, s63, v74
  2f14: v_mul_legacy_f32_e32 v76, s67, v74
  2f18: v_mul_legacy_f32_e32 v74, v109, v74
  2f1c: v_fmac_f32_e32 v81, s62, v73
  2f20: v_fmac_f32_e32 v76, s66, v73
  2f24: v_fmac_f32_e32 v74, v110, v73
  2f28: v_fmac_f32_e32 v81, s45, v72
  2f2c: v_fmac_f32_e32 v76, s47, v72
  2f30: v_fmac_f32_e32 v74, v111, v72
  2f34: v_cubema_f32 v72, -v76, v81, -v74
  2f3c: v_cubetc_f32 v73, -v76, v81, -v74
  2f44: v_cubesc_f32 v87, -v76, v81, -v74
  2f4c: v_cubeid_f32 v74, -v76, v81, -v74
  2f54: v_rcp_f32_e64 v72, |v72|
  2f5c: v_mad_f32 v87, v87, v72, v94
  2f64: v_mac_f32_e32 v94, v73, v72
  2f68: image_sample_l v[92:94], [v87,v94,v74,v71], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2f74: s_branch 0x244                                       ; -> L_3888
L_2f78:
  2f78: v_mov_b32_e32 v94, 1.0
  2f7c: v_mov_b32_e32 v77, 0
  2f80: v_mov_b32_e32 v79, v67
  2f84: v_mov_b32_e32 v83, v70
  2f88: v_mov_b32_e32 v80, v69
  2f8c: v_mov_b32_e32 v84, v67
  2f90: v_mov_b32_e32 v75, v77
  2f94: v_mov_b32_e32 v86, v70
  2f98: v_mov_b32_e32 v85, v69
  2f9c: v_mov_b32_e32 v93, v94
  2fa0: v_mov_b32_e32 v92, v94
  2fa4: v_mov_b32_e32 v102, v94
  2fa8: v_mov_b32_e32 v101, v94
  2fac: v_mov_b32_e32 v100, v94
  2fb0: v_mov_b32_e32 v90, v94
  2fb4: v_mov_b32_e32 v89, v94
  2fb8: v_mov_b32_e32 v88, v94
  2fbc: v_mov_b32_e32 v82, v94
  2fc0: v_mov_b32_e32 v78, v77
  2fc4: s_mov_b32 s5, exec_lo
  2fc8: v_cmpx_gt_f32_e32 0x80000000, v81                    ; 0x80000000=-0f
  2fd0: s_cbranch_execz 0x22b                                ; -> L_3880
  2fd4: s_nop 0
  2fd8: s_buffer_load_dwordx8 s[16:23], s[32:35], s61
  2fe0: v_sub_f32_e64 v79, 0, s52
  2fe8: v_fma_f32 v76, v104, v68, s42 clamp
  2ff0: s_lshr_b32 s1, s46, 16
  2ff4: v_mov_b32_e32 v80, s52
  2ff8: v_cvt_f32_f16_e32 v96, s1
  2ffc: s_mov_b32 s1, 0x3f8ccccd                             ; 0x3f8ccccd=1.1f
  3004: v_mul_legacy_f32_e32 v82, v76, v87
  3008: v_mul_legacy_f32_e32 v75, v103, v68
  300c: v_mov_b32_e32 v78, 0x40400000                        ; 0x40400000=3f
  3014: v_cvt_f32_f16_e32 v97, s46
  3018: v_fma_f32 v75, -v75, v75, 1.0 clamp
  3020: v_mul_legacy_f32_e64 v100, s67, s52
  3028: v_mul_legacy_f32_e32 v105, v109, v29
  302c: s_waitcnt lgkmcnt(0)
  3030: v_subrev_f32_e32 v85, s16, v13
  3034: v_readfirstlane_b32 s16, v79
  3038: v_mul_legacy_f32_e32 v79, v109, v34
  303c: v_subrev_f32_e32 v84, s17, v15
  3040: v_subrev_f32_e32 v83, s18, v14
  3044: v_cvt_f32_f16_e32 v99, s23
  3048: v_cvt_f32_f16_sdwa v98, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  3050: v_fmac_f32_e32 v79, v110, v32
  3054: v_fmac_f32_e32 v105, v110, v27
  3058: s_mov_b32 s17, 0x3c9f7a3d                            ; 0x3c9f7a3d=0.01946747f
  3060: v_fmac_f32_e32 v79, v111, v33
  3064: v_fmac_f32_e64 v105, v28, v111 clamp
  306c: v_fma_f32 v76, v79, s1, 0x3e4ccccd clamp             ; 0x3e4ccccd=0.2f
  3078: v_add_f32_e32 v76, 0x3a83126f, v76                   ; 0x3a83126f=0.001f
  3080: v_fma_f32 v79, v109, -v76, v34
  3088: v_fma_f32 v86, v110, -v76, v32
  3090: v_fma_f32 v76, v111, -v76, v33
  3098: v_mul_legacy_f32_e32 v77, v109, v79
  309c: v_fmac_f32_e32 v77, v110, v86
  30a0: v_fmac_f32_e32 v77, v111, v76
  30a4: v_rcp_f32_e32 v77, v77
  30a8: v_mul_legacy_f32_e32 v77, v81, v77
  30ac: v_fma_f32 v79, v79, v77, v84
  30b4: v_fma_f32 v86, v86, v77, v85
  30bc: v_fma_f32 v77, v76, v77, v83
  30c4: v_mul_legacy_f32_e32 v76, s67, v74
  30c8: v_mul_legacy_f32_e32 v88, s63, v79
  30cc: v_mul_legacy_f32_e32 v79, s67, v79
  30d0: v_fma_f32 v76, -v73, s66, -v76
  30d8: v_fmac_f32_e32 v88, s62, v86
  30dc: v_fmac_f32_e32 v79, s66, v86
  30e0: v_fmac_f32_e64 v76, -v72, s47
  30e8: v_fmac_f32_e32 v88, s45, v77
  30ec: v_fmac_f32_e32 v79, s47, v77
  30f0: v_mul_legacy_f32_e32 v77, s63, v74
  30f4: v_cmp_le_f32_e64 s30, 0, v76
  30fc: v_fma_f32 v86, -v76, s67, -v74
  3104: v_fma_f32 v89, -v76, s66, -v73
  310c: v_med3_f32 v79, v79, s16, s52
  3114: v_fma_f32 v87, -v73, s62, -v77
  311c: v_cndmask_b32_e64 v77, s16, v80, s30
  3124: v_fma_f32 v80, -v76, s47, -v72
  312c: v_fmac_f32_e64 v87, -v72, s45
  3134: v_fma_f32 v90, -v87, s63, -v74
  313c: v_fma_f32 v92, -v87, s62, -v73
  3144: v_fma_f32 v93, -v87, s45, -v72
  314c: v_cmp_le_f32_e32 vcc_lo, 0, v87
  3150: v_fmac_f32_e64 v90, -v77, s67
  3158: v_fmac_f32_e64 v92, -v77, s66
  3160: v_fmac_f32_e64 v93, -v77, s47
  3168: v_mul_legacy_f32_e32 v94, v90, v90
  316c: v_fmac_f32_e32 v94, v92, v92
  3170: v_fmac_f32_e32 v94, v93, v93
  3174: v_rsq_f32_e32 v77, v94
  3178: v_mul_legacy_f32_e64 v94, s47, s52
  3180: v_mul_legacy_f32_e32 v90, v77, v90
  3184: v_mul_legacy_f32_e32 v92, v77, v92
  3188: v_mul_legacy_f32_e32 v77, v77, v93
  318c: v_mul_legacy_f32_e32 v90, s67, v90
  3190: v_fmac_f32_e32 v90, s66, v92
  3194: v_sub_f32_e32 v92, 0, v108
  3198: v_fmac_f32_e32 v90, s47, v77
  319c: v_readfirstlane_b32 s1, v92
  31a0: v_cndmask_b32_e64 v77, v90, -v90, s30
  31a8: v_cndmask_b32_e32 v92, s1, v95, vcc_lo
  31ac: v_med3_f32 v88, v88, s1, v108
  31b4: v_fma_f32 v77, v77, v97, v96 clamp
  31bc: v_fmac_f32_e64 v86, -v92, s63
  31c4: v_fmac_f32_e64 v89, -v92, s62
  31cc: v_fmac_f32_e64 v80, -v92, s45
  31d4: v_fma_f32 v90, v77, -2.0, 0x40400000                 ; 0x40400000=3f
  31e0: v_mul_legacy_f32_e32 v93, v86, v86
  31e4: v_fmac_f32_e32 v93, v89, v89
  31e8: v_fmac_f32_e32 v93, v80, v80
  31ec: v_rsq_f32_e32 v92, v93
  31f0: v_mul_legacy_f32_e32 v86, v92, v86
  31f4: v_mul_legacy_f32_e32 v89, v92, v89
  31f8: v_mul_legacy_f32_e32 v80, v92, v80
  31fc: v_mul_legacy_f32_e32 v92, s45, v108
  3200: v_mul_legacy_f32_e32 v86, s63, v86
  3204: v_subrev_f32_e32 v93, v94, v92
  3208: v_fmac_f32_e32 v86, s62, v89
  320c: v_mul_legacy_f32_e64 v89, s66, s52
  3214: v_fmac_f32_e32 v86, s45, v80
  3218: v_cndmask_b32_e64 v80, v86, -v86, vcc_lo
  3220: v_mul_legacy_f32_e32 v86, s63, v108
  3224: v_subrev_f32_e32 v96, v100, v86
  3228: v_fma_f32 v80, v80, v99, v98 clamp
  3230: v_mac_f32_e32 v78, -2.0, v80
  3234: v_mul_f32_e32 v75, v75, v80
  3238: v_mul_legacy_f32_e32 v78, v82, v78
  323c: v_mul_f32_e32 v75, v75, v77
  3240: v_mul_legacy_f32_e32 v82, s62, v108
  3244: v_subrev_f32_e32 v77, v82, v73
  3248: v_mul_legacy_f32_e32 v78, v78, v90
  324c: v_mul_f32_e32 v75, v75, v75
  3250: v_subrev_f32_e32 v98, v89, v82
  3254: v_subrev_f32_e32 v90, v92, v72
  3258: v_mul_legacy_f32_e32 v80, v78, v75
  325c: v_subrev_f32_e32 v75, v89, v77
  3260: v_add_f32_e32 v77, v82, v73
  3264: v_subrev_f32_e32 v82, v86, v74
  3268: v_add_f32_e32 v77, v89, v77
  326c: v_subrev_f32_e32 v78, v100, v82
  3270: v_add_f32_e32 v82, v86, v74
  3274: v_subrev_f32_e32 v89, v94, v90
  3278: v_add_f32_e32 v90, v92, v72
  327c: v_add_f32_e32 v92, v93, v72
  3280: v_subrev_f32_e32 v93, v93, v72
  3284: v_add_f32_e32 v82, v100, v82
  3288: v_add_f32_e32 v90, v94, v90
  328c: v_add_f32_e32 v94, v96, v74
  3290: v_subrev_f32_e32 v96, v96, v74
  3294: v_mul_legacy_f32_e32 v86, v82, v82
  3298: v_mul_legacy_f32_e32 v95, v94, v94
  329c: v_mul_legacy_f32_e32 v97, v96, v96
  32a0: v_fmac_f32_e32 v86, v77, v77
  32a4: v_fmac_f32_e32 v86, v90, v90
  32a8: v_rsq_f32_e32 v86, v86
  32ac: v_mul_legacy_f32_e32 v90, v86, v90
  32b0: v_mul_legacy_f32_e32 v77, v86, v77
  32b4: v_mul_legacy_f32_e32 v82, v86, v82
  32b8: v_add_f32_e32 v86, v98, v73
  32bc: v_subrev_f32_e32 v98, v98, v73
  32c0: v_fmac_f32_e32 v95, v86, v86
  32c4: v_fmac_f32_e32 v97, v98, v98
  32c8: v_fmac_f32_e32 v95, v92, v92
  32cc: v_fmac_f32_e32 v97, v93, v93
  32d0: v_rsq_f32_e32 v95, v95
  32d4: v_rsq_f32_e32 v97, v97
  32d8: v_mul_legacy_f32_e32 v92, v95, v92
  32dc: v_mul_legacy_f32_e32 v86, v95, v86
  32e0: v_mul_legacy_f32_e32 v94, v95, v94
  32e4: v_mul_legacy_f32_e32 v95, v97, v98
  32e8: v_mul_legacy_f32_e32 v93, v97, v93
  32ec: v_mul_legacy_f32_e32 v98, v77, v94
  32f0: v_mul_legacy_f32_e32 v96, v97, v96
  32f4: v_mul_legacy_f32_e32 v99, v90, v86
  32f8: v_mul_legacy_f32_e32 v101, v95, v82
  32fc: v_mul_legacy_f32_e32 v100, v93, v77
  3300: v_fma_f32 v97, v82, v86, -v98
  3308: v_mul_legacy_f32_e32 v102, v82, v92
  330c: v_fma_f32 v98, v77, v92, -v99
  3314: v_fma_f32 v99, v95, v90, -v100
  331c: v_fma_f32 v100, v96, v77, -v101
  3324: v_mul_legacy_f32_e32 v101, v96, v90
  3328: v_fma_f32 v102, v90, v94, -v102
  3330: v_fma_f32 v101, v93, v82, -v101
  3338: v_mul_legacy_f32_e32 v82, v9, v82
  333c: v_fmac_f32_e32 v82, v8, v77
  3340: v_mul_legacy_f32_e32 v77, v78, v78
  3344: v_fmac_f32_e64 v82, v7, v90 clamp
  334c: v_fmac_f32_e32 v77, v75, v75
  3350: v_fmac_f32_e32 v77, v89, v89
  3354: v_rsq_f32_e32 v77, v77
  3358: v_mul_legacy_f32_e32 v75, v77, v75
  335c: v_mul_legacy_f32_e32 v89, v77, v89
  3360: v_mul_legacy_f32_e32 v77, v77, v78
  3364: v_mul_legacy_f32_e32 v104, v92, v75
  3368: v_mul_legacy_f32_e32 v90, v95, v89
  336c: v_mul_legacy_f32_e32 v103, v96, v75
  3370: v_fma_f32 v78, v93, v75, -v90
  3378: v_fma_f32 v90, v86, v89, -v104
  3380: v_mul_legacy_f32_e32 v104, v93, v77
  3384: v_fma_f32 v103, v95, v77, -v103
  338c: v_fma_f32 v104, v96, v89, -v104
  3394: v_mul_legacy_f32_e32 v96, v9, v96
  3398: v_fmac_f32_e32 v96, v8, v95
  339c: v_add_f32_e32 v95, 0x3a83126f, v105                  ; 0x3a83126f=0.001f
  33a4: v_mul_legacy_f32_e32 v105, v86, v77
  33a8: v_fmac_f32_e64 v96, v7, v93 clamp
  33b0: v_mul_legacy_f32_e32 v93, v94, v89
  33b4: v_fma_f32 v105, v94, v75, -v105
  33bc: v_mul_legacy_f32_e32 v94, v9, v94
  33c0: v_fma_f32 v93, v92, v77, -v93
  33c8: v_mul_legacy_f32_e32 v77, v9, v77
  33cc: v_fmac_f32_e32 v94, v8, v86
  33d0: v_fmac_f32_e32 v77, v8, v75
  33d4: v_fmac_f32_e64 v94, v7, v92 clamp
  33dc: v_fmac_f32_e64 v77, v7, v89 clamp
  33e4: v_add_f32_e32 v75, v94, v77
  33e8: v_mul_legacy_f32_e32 v77, v90, v90
  33ec: v_mul_legacy_f32_e32 v94, v78, v78
  33f0: v_add_f32_e32 v75, v75, v82
  33f4: v_fmac_f32_e32 v77, v93, v93
  33f8: v_mul_legacy_f32_e32 v82, v99, v99
  33fc: v_fmac_f32_e32 v94, v104, v104
  3400: v_add_f32_e32 v75, v75, v96
  3404: v_fmac_f32_e32 v77, v105, v105
  3408: v_fmac_f32_e32 v82, v101, v101
  340c: v_fmac_f32_e32 v94, v103, v103
  3410: v_rsq_f32_e32 v77, v77
  3414: v_fmac_f32_e32 v82, v100, v100
  3418: v_rsq_f32_e32 v94, v94
  341c: v_mul_legacy_f32_e32 v89, v77, v93
  3420: v_mul_legacy_f32_e32 v93, v98, v98
  3424: v_rsq_f32_e32 v82, v82
  3428: v_mul_legacy_f32_e32 v86, v77, v90
  342c: v_mul_legacy_f32_e32 v77, v77, v105
  3430: v_mul_legacy_f32_e32 v78, v94, v78
  3434: v_fmac_f32_e32 v93, v102, v102
  3438: v_fmac_f32_e32 v93, v97, v97
  343c: v_mul_legacy_f32_e32 v90, v82, v99
  3440: v_mul_legacy_f32_e32 v92, v82, v101
  3444: v_mul_legacy_f32_e32 v82, v82, v100
  3448: v_rsq_f32_e32 v93, v93
  344c: v_mul_legacy_f32_e32 v96, v93, v98
  3450: v_mul_legacy_f32_e32 v98, v93, v102
  3454: v_mul_legacy_f32_e32 v93, v93, v97
  3458: v_mul_legacy_f32_e32 v97, v94, v104
  345c: v_mul_legacy_f32_e32 v94, v94, v103
  3460: v_mul_legacy_f32_e32 v99, v86, v96
  3464: v_mul_legacy_f32_e32 v96, v96, v90
  3468: v_mul_legacy_f32_e32 v90, v90, v78
  346c: v_mul_legacy_f32_e32 v78, v78, v86
  3470: v_fmac_f32_e32 v99, v89, v98
  3474: v_fmac_f32_e32 v96, v98, v92
  3478: v_fmac_f32_e32 v90, v92, v97
  347c: v_fmac_f32_e32 v78, v97, v89
  3480: v_fmac_f32_e32 v99, v77, v93
  3484: v_fmac_f32_e32 v96, v93, v82
  3488: v_fmac_f32_e32 v90, v82, v94
  348c: v_fmac_f32_e32 v78, v94, v77
  3490: v_fma_f32 v86, 0xbb8edf71, |v99|, s17                ; 0xbb8edf71=-0.004360132f
  349c: v_fma_f32 v82, 0xbb8edf71, |v96|, s17                ; 0xbb8edf71=-0.004360132f
  34a8: v_fma_f32 v77, 0xbb8edf71, |v90|, s17                ; 0xbb8edf71=-0.004360132f
  34b4: v_fma_f32 v92, 0xbb8edf71, |v78|, s17                ; 0xbb8edf71=-0.004360132f
  34c0: v_sub_f32_e64 v89, 1.0, |v78|
  34c8: v_fma_f32 v86, v86, |v99|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  34d4: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v78             ; 0x80000000=-0f
  34dc: v_fma_f32 v82, v82, |v96|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  34e8: v_fma_f32 v92, v92, |v78|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  34f4: v_sqrt_f32_e32 v89, v89
  34f8: v_fma_f32 v86, v86, |v99|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  3504: v_fma_f32 v77, v77, |v90|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  3510: v_fma_f32 v82, v82, |v96|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  351c: v_fma_f32 v92, v92, |v78|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  3528: v_fma_f32 v86, v86, |v99|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  3534: v_fma_f32 v77, v77, |v90|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  3540: v_fma_f32 v82, v82, |v96|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  354c: v_fma_f32 v92, v92, |v78|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  3558: v_fma_f32 v86, v86, |v99|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  3564: v_fma_f32 v77, v77, |v90|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  3570: v_fma_f32 v82, v82, |v96|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  357c: v_fma_f32 v92, v92, |v78|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  3588: v_fma_f32 v77, v77, |v90|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  3594: v_mul_legacy_f32_e32 v93, v92, v89
  3598: v_fma_f32 v89, -v92, v89, 0x40490fdb                 ; 0x40490fdb=3.141593f
  35a4: v_cndmask_b32_e32 v78, v89, v93, vcc_lo
  35a8: v_sub_f32_e64 v89, 1.0, |v99|
  35b0: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v99             ; 0x80000000=-0f
  35b8: v_fma_f32 v93, s62, v88, v73
  35c0: v_sqrt_f32_e32 v89, v89
  35c4: v_fmac_f32_e32 v93, s66, v79
  35c8: v_mul_legacy_f32_e32 v92, v86, v89
  35cc: v_fma_f32 v86, -v86, v89, 0x40490fdb                 ; 0x40490fdb=3.141593f
  35d8: v_sub_f32_e64 v89, 1.0, |v96|
  35e0: v_cndmask_b32_e32 v86, v86, v92, vcc_lo
  35e4: v_sqrt_f32_e32 v89, v89
  35e8: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v96             ; 0x80000000=-0f
  35f0: v_add_f32_e32 v86, 0xc0c90fdb, v86                   ; 0xc0c90fdb=-6.283185f
  35f8: v_mul_legacy_f32_e32 v92, v82, v89
  35fc: v_fma_f32 v82, -v82, v89, 0x40490fdb                 ; 0x40490fdb=3.141593f
  3608: v_mul_legacy_f32_e32 v89, s38, v80
  360c: v_cndmask_b32_e32 v82, v82, v92, vcc_lo
  3610: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v90             ; 0x80000000=-0f
  3618: v_add_f32_e32 v82, v86, v82
  361c: v_sub_f32_e64 v86, 1.0, |v90|
  3624: v_mov_b32_e32 v90, 1.0
  3628: v_sqrt_f32_e32 v86, v86
  362c: v_mul_legacy_f32_e32 v92, v77, v86
  3630: v_fma_f32 v77, -v77, v86, 0x40490fdb                 ; 0x40490fdb=3.141593f
  363c: v_cndmask_b32_e32 v77, v77, v92, vcc_lo
  3640: s_andn2_b32 vcc_lo, exec_lo, s71
  3644: v_add_f32_e32 v77, v82, v77
  3648: v_max_f32_e64 v82, v91, v91 clamp
  3650: v_add_f32_e32 v77, v77, v78
  3654: v_fmac_f32_e32 v75, 4.0, v82
  3658: v_fma_f32 v82, v110, -v95, v27
  3660: v_max_f32_e32 v77, 0, v77
  3664: v_mul_legacy_f32_e32 v78, v89, v77
  3668: v_fma_f32 v89, v111, -v95, v28
  3670: v_mul_legacy_f32_e32 v77, 0x3d22f983, v78            ; 0x3d22f983=0.03978873f
  3678: v_mul_legacy_f32_e32 v75, v77, v75
  367c: v_fma_f32 v77, v109, -v95, v29
  3684: v_mul_legacy_f32_e32 v86, v109, v77
  3688: v_fmac_f32_e32 v86, v110, v82
  368c: v_fmac_f32_e32 v86, v111, v89
  3690: v_rcp_f32_e32 v86, v86
  3694: v_mul_legacy_f32_e32 v86, v81, v86
  3698: v_fmac_f32_e32 v84, v77, v86
  369c: v_fmac_f32_e32 v85, v82, v86
  36a0: v_fmac_f32_e32 v83, v89, v86
  36a4: v_mov_b32_e32 v89, v90
  36a8: v_mul_legacy_f32_e32 v91, s63, v84
  36ac: v_mul_legacy_f32_e32 v95, s67, v84
  36b0: v_fmac_f32_e32 v91, s62, v85
  36b4: v_fmac_f32_e32 v95, s66, v85
  36b8: v_fmac_f32_e32 v91, s45, v83
  36bc: v_fmac_f32_e32 v95, s47, v83
  36c0: v_fma_f32 v83, s63, v88, v74
  36c8: v_fma_f32 v88, s45, v88, v72
  36d0: v_med3_f32 v77, v91, s1, v108
  36d8: v_med3_f32 v82, v95, s16, s52
  36e0: v_fmac_f32_e32 v83, s67, v79
  36e4: v_fmac_f32_e32 v88, s47, v79
  36e8: v_fmac_f32_e32 v74, s63, v77
  36ec: v_fmac_f32_e32 v73, s62, v77
  36f0: v_fmac_f32_e32 v72, s45, v77
  36f4: v_fmac_f32_e32 v74, s67, v82
  36f8: v_fmac_f32_e32 v73, s66, v82
  36fc: v_fmac_f32_e32 v72, s47, v82
  3700: v_mul_legacy_f32_e32 v77, v74, v74
  3704: v_fmac_f32_e32 v77, v73, v73
  3708: v_fmac_f32_e32 v77, v72, v72
  370c: v_add_f32_e32 v77, 0x358637bd, v77                   ; 0x358637bd=1e-06f
  3714: v_rsq_f32_e32 v82, v77
  3718: v_mul_legacy_f32_e32 v86, v74, v82
  371c: v_mul_legacy_f32_e32 v84, v72, v82
  3720: v_mul_legacy_f32_e32 v85, v73, v82
  3724: v_mul_legacy_f32_e32 v73, v82, v82
  3728: v_mul_legacy_f32_e32 v72, v109, v86
  372c: v_mul_legacy_f32_e32 v73, v73, v80
  3730: v_fmac_f32_e32 v72, v110, v85
  3734: v_fma_f32 v72, v111, -v84, -v72 clamp
  373c: v_mul_legacy_f32_e32 v77, v73, v72
  3740: v_mul_legacy_f32_e32 v72, v83, v83
  3744: v_fmac_f32_e32 v72, v93, v93
  3748: v_fmac_f32_e32 v72, v88, v88
  374c: v_rsq_f32_e32 v72, v72
  3750: v_mul_legacy_f32_e32 v79, v88, v72
  3754: v_mul_legacy_f32_e32 v83, v83, v72
  3758: v_mul_legacy_f32_e32 v80, v93, v72
  375c: v_mov_b32_e32 v88, v90
  3760: s_cbranch_vccnz 29                                   ; -> L_37d8
  3764: s_nop 0
  3768: s_lshr_b32 s16, s48, 16
  376c: v_sub_f32_e32 v74, 1.0, v81
  3770: v_cvt_f32_f16_e32 v88, s16
  3774: s_lshl_b32 s16, s75, 5
  3778: v_mul_legacy_f32_e32 v72, s28, v76
  377c: s_load_dwordx8 s[16:23], s[14:15], s16
  3784: v_mul_legacy_f32_e32 v73, v106, v87
  3788: v_rcp_f32_e64 v74, v74 div:2
  3790: v_cvt_f32_f16_e32 v89, s48
  3794: v_mul_legacy_f32_e32 v72, v89, v72
  3798: v_mul_legacy_f32_e32 v73, v88, v73
  379c: s_movk_i32 s24, 0x92
  37a0: s_mov_b32 s25, 0xc00000
  37a8: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  37b0: s_mov_b32 s27, 0
  37b4: v_fma_f32 v72, v72, v74, 0.5
  37bc: v_fma_f32 v73, -v73, v74, 0.5
  37c4: s_waitcnt lgkmcnt(0)
  37c8: image_sample_lz v[88:90], [v72,v73], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  37d4: s_nop 0
L_37d8:
  37d8: v_mov_b32_e32 v94, 1.0
  37dc: s_andn2_b32 vcc_lo, exec_lo, s7
  37e0: v_mov_b32_e32 v93, v94
  37e4: v_mov_b32_e32 v92, v94
  37e8: v_mov_b32_e32 v102, v94
  37ec: v_mov_b32_e32 v101, v94
  37f0: v_mov_b32_e32 v100, v94
  37f4: s_cbranch_vccnz 34                                   ; -> L_3880
  37f8: s_lshl_b32 s1, s74, 5
  37fc: v_sub_f32_e32 v72, 1.0, v81
  3800: s_load_dwordx8 s[16:23], s[14:15], s1
  3808: v_mul_legacy_f32_e32 v74, -0.5, v81
  380c: v_add_f32_e32 v92, s28, v106
  3810: v_rcp_f32_e32 v72, v72
  3814: v_mul_legacy_f32_e32 v73, s50, v76
  3818: v_mul_legacy_f32_e64 v74, v74, v92 clamp
  3820: v_mul_legacy_f32_e32 v76, s51, v87
  3824: v_fma_f32 v81, v95, s50, s36
  382c: v_fma_f32 v87, -v91, s51, s49
  3834: s_movk_i32 s24, 0x92
  3838: v_mul_legacy_f32_e32 v74, v107, v74
  383c: s_mov_b32 s25, 0xc00000
  3844: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  384c: v_fma_f32 v73, v73, v72, s36
  3854: v_fma_f32 v72, -v76, v72, s49
  385c: s_mov_b32 s27, 0
  3860: s_waitcnt lgkmcnt(0)
  3864: image_sample_l v[100:102], [v73,v72,v74], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3870: image_sample_l v[92:94], [v81,v87,v71], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  387c: s_nop 0
L_3880:
  3880: s_mov_b32 exec_lo, s5
  3884: s_nop 0
L_3888:
  3888: v_mov_b32_e32 v72, v69
  388c: v_mov_b32_e32 v74, v70
  3890: v_mov_b32_e32 v73, v67
  3894: s_nop 0
L_3898:
  3898: s_lshr_b32 s1, s37, 9
  389c: s_add_u32 s5, s61, 16
  38a0: v_cvt_f32_ubyte0_e32 v69, s1
  38a4: s_buffer_load_dword s5, s[32:35], s5
  38ac: s_load_dwordx4 s[16:19], s[8:9], 0x3c0
  38b4: s_lshl_b32 s1, s6, 5
  38b8: s_waitcnt vmcnt(1)
  38bc: v_add_f32_e32 v87, -1.0, v100
  38c0: v_add_f32_e32 v91, -1.0, v101
  38c4: v_add_f32_e32 v95, -1.0, v102
  38c8: s_and_b32 s1, 0x7fe0, s1
  38d0: v_mul_legacy_f32_e32 v96, 0x3b808081, v69            ; 0x3b808081=0.003921569f
  38d8: v_cvt_f32_f16_e32 v98, s1
  38dc: v_fma_f32 v69, v96, v95, 1.0
  38e4: v_fma_f32 v70, v96, v91, 1.0
  38ec: v_fma_f32 v71, v96, v87, 1.0
  38f4: v_mov_b32_e32 v76, v98
  38f8: s_andn2_b32 vcc_lo, exec_lo, s71
  38fc: s_waitcnt lgkmcnt(0)
  3900: s_and_b32 s5, 0x1ff, s5
  3908: s_lshl_b32 s5, s5, 4
  390c: s_buffer_load_dwordx4 s[16:19], s[16:19], s5
  3914: s_waitcnt lgkmcnt(0)
  3918: v_mul_legacy_f32_e64 v97, s16, s19
  3920: v_mul_legacy_f32_e64 v99, s17, s19
  3928: v_mul_legacy_f32_e64 v103, s18, s19
  3930: v_mov_b32_e32 v81, v97
  3934: v_mov_b32_e32 v87, v99
  3938: v_mov_b32_e32 v95, v103
  393c: s_cbranch_vccnz 44                                   ; -> L_39f0
  3940: s_and_b32 s4, s4, 0xffffff
  3948: s_cmp_eq_u32 s4, 0
  394c: s_cbranch_scc1 22                                    ; -> L_39a8
  3950: v_cvt_f32_ubyte0_e32 v76, s4
  3954: v_mul_legacy_f32_e32 v95, 0x3b808081, v76            ; 0x3b808081=0.003921569f
  395c: s_waitcnt vmcnt(0)
  3960: v_sub_f32_e32 v76, 1.0, v89
  3964: v_cvt_f32_ubyte1_e32 v81, s4
  3968: v_mul_legacy_f32_e32 v91, 0x3b808081, v81            ; 0x3b808081=0.003921569f
  3970: v_add_f32_e64 v81, v95, v76 clamp
  3978: v_cvt_f32_ubyte2_e32 v87, s4
  397c: v_mul_legacy_f32_e32 v90, 0x3b808081, v87            ; 0x3b808081=0.003921569f
  3984: v_add_f32_e64 v87, v91, v76 clamp
  398c: v_add_f32_e64 v76, v90, v76 clamp
  3994: v_mul_legacy_f32_e32 v81, v81, v88
  3998: v_mul_legacy_f32_e32 v89, v87, v88
  399c: v_mul_legacy_f32_e32 v90, v76, v88
  39a0: v_mov_b32_e32 v88, v81
  39a4: s_nop 0
L_39a8:
  39a8: v_cvt_f32_f16_e32 v81, s41
  39ac: v_fma_f32 v68, v81, v68, s3 clamp
  39b4: s_waitcnt vmcnt(0)
  39b8: v_sub_f32_e32 v76, 1.0, v88
  39bc: v_sub_f32_e32 v81, 1.0, v89
  39c0: v_sub_f32_e32 v87, 1.0, v90
  39c4: v_fmac_f32_e32 v88, v68, v76
  39c8: v_fmac_f32_e32 v89, v68, v81
  39cc: v_fmac_f32_e32 v90, v68, v87
  39d0: v_mul_legacy_f32_e32 v76, 0x3eaaaaab, v98            ; 0x3eaaaaab=0.3333333f
  39d8: v_mul_legacy_f32_e32 v81, v97, v88
  39dc: v_add_f32_e32 v68, v88, v89
  39e0: v_mul_legacy_f32_e32 v87, v99, v89
  39e4: v_mul_legacy_f32_e32 v95, v103, v90
  39e8: v_add_f32_e32 v68, v68, v90
  39ec: v_mul_legacy_f32_e32 v76, v76, v68
L_39f0:
  39f0: s_add_u32 s30, s61, 24
  39f4: v_mov_b32_e32 v68, 1.0
  39f8: s_buffer_load_dword s1, s[32:35], s30
  3a00: s_waitcnt vmcnt(0)
  3a04: v_mov_b32_e32 v88, v68
  3a08: v_mov_b32_e32 v89, v68
  3a0c: s_waitcnt lgkmcnt(0)
  3a10: v_lshrrev_b32_e64 v90, 18, s1
  3a18: s_and_b32 s3, 0x40000, s1
  3a20: s_cmp_eq_u32 s3, 0
  3a24: v_and_b32_e32 v90, 1, v90
  3a28: s_cselect_b32 vcc_lo, exec_lo, 0
  3a2c: v_cmp_eq_u32_e64 s1, 1, v90
  3a34: s_cbranch_vccnz 12                                   ; -> L_3a68
  3a38: v_mul_legacy_f32_e32 v68, 0xbfb8aa3b, v37            ; 0xbfb8aa3b=-1.442695f
  3a40: v_mul_legacy_f32_e32 v88, 0xbfb8aa3b, v38            ; 0xbfb8aa3b=-1.442695f
  3a48: v_mul_legacy_f32_e32 v89, 0xbfb8aa3b, v39            ; 0xbfb8aa3b=-1.442695f
  3a50: v_mul_legacy_f32_e32 v68, v68, v66
  3a54: v_mul_legacy_f32_e32 v88, v88, v66
  3a58: v_mul_legacy_f32_e32 v66, v89, v66
  3a5c: v_exp_f32_e32 v89, v68
  3a60: v_exp_f32_e32 v88, v88
  3a64: v_exp_f32_e32 v68, v66
L_3a68:
  3a68: s_andn2_b32 vcc_lo, exec_lo, s1
  3a6c: s_cbranch_vccnz 8                                    ; -> L_3a90
  3a70: v_max_f32_e64 v66, -v67, 0
  3a78: v_mul_legacy_f32_e32 v67, v66, v66
  3a7c: v_mul_legacy_f32_e32 v66, v67, v66
  3a80: v_mul_legacy_f32_e32 v89, v66, v89
  3a84: v_mul_legacy_f32_e32 v88, v66, v88
  3a88: v_mul_legacy_f32_e32 v68, v66, v68
  3a8c: s_nop 0
L_3a90:
  3a90: v_sub_f32_e32 v66, v74, v40
  3a94: v_sub_f32_e32 v67, v86, v40
  3a98: v_sub_f32_e32 v98, v72, v41
  3a9c: v_sub_f32_e32 v96, v85, v41
  3aa0: v_sub_f32_e32 v102, v73, v42
  3aa4: v_mul_legacy_f32_e32 v97, v66, v66
  3aa8: v_mul_legacy_f32_e32 v100, v67, v67
  3aac: v_mul_legacy_f32_e32 v91, v24, v83
  3ab0: v_sub_f32_e32 v101, v84, v42
  3ab4: v_mul_legacy_f32_e32 v81, v89, v81
  3ab8: v_fmac_f32_e32 v97, v98, v98
  3abc: v_fmac_f32_e32 v100, v96, v96
  3ac0: v_fmac_f32_e32 v91, v23, v80
  3ac4: v_mul_legacy_f32_e32 v89, v68, v95
  3ac8: v_mul_legacy_f32_e32 v88, v88, v87
  3acc: v_fmac_f32_e32 v97, v102, v102
  3ad0: v_fmac_f32_e32 v100, v101, v101
  3ad4: v_fmac_f32_e64 v91, v22, v79 clamp
  3adc: v_mul_legacy_f32_e32 v99, v9, v74
  3ae0: v_mul_legacy_f32_e32 v90, v9, v86
  3ae4: v_rsq_f32_e32 v68, v97
  3ae8: v_mul_legacy_f32_e32 v97, v83, v34
  3aec: v_fma_f32 v95, -v91, v91, 1.0
  3af4: s_lshr_b32 s1, s6, 16
  3af8: v_fmac_f32_e32 v99, v8, v72
  3afc: v_rsq_f32_e32 v87, v100
  3b00: v_fmac_f32_e32 v90, v8, v85
  3b04: v_fma_f32 v100, 0xbee38e3a, v95, 1.0                 ; 0xbee38e3a=-0.4444445f
  3b10: v_fmac_f32_e32 v97, v80, v32
  3b14: v_cvt_f32_f16_e32 v83, s1
  3b18: v_mul_legacy_f32_e32 v66, v68, v66
  3b1c: v_mul_legacy_f32_e32 v104, v68, v98
  3b20: v_mul_legacy_f32_e32 v68, v68, v102
  3b24: v_fmac_f32_e64 v99, v7, v73 clamp
  3b2c: v_fmac_f32_e64 v90, v7, v84 clamp
  3b34: v_mul_legacy_f32_e32 v98, v74, v66
  3b38: v_mul_legacy_f32_e32 v67, v87, v67
  3b3c: v_mul_legacy_f32_e32 v103, v87, v96
  3b40: v_mul_legacy_f32_e32 v66, v87, v101
  3b44: v_fmac_f32_e64 v97, v79, v33 clamp
  3b4c: v_fmac_f32_e32 v98, v72, v104
  3b50: v_mul_legacy_f32_e32 v95, v86, v67
  3b54: v_mul_legacy_f32_e32 v96, v9, v67
  3b58: v_max_f32_e32 v67, 0, v100
  3b5c: v_mul_legacy_f32_e32 v86, v83, v82
  3b60: v_fmac_f32_e64 v98, v73, v68 clamp
  3b68: v_fmac_f32_e32 v95, v85, v103
  3b6c: v_fmac_f32_e32 v96, v8, v103
  3b70: v_mul_legacy_f32_e32 v68, s19, v75
  3b74: v_sqrt_f32_e32 v100, v67
  3b78: s_andn2_b32 vcc_lo, exec_lo, s7
  3b7c: v_fmac_f32_e64 v95, v84, v66 clamp
  3b84: v_fmac_f32_e64 v96, v7, v66 clamp
  3b8c: v_mul_legacy_f32_e32 v80, v68, v76
  3b90: s_cbranch_vccnz 9                                    ; -> L_3bb8
  3b94: s_nop 0
  3b98: v_mul_legacy_f32_e32 v85, v81, v71
  3b9c: v_mul_legacy_f32_e32 v83, v88, v70
  3ba0: v_mul_legacy_f32_e32 v84, v89, v69
  3ba4: v_mul_legacy_f32_e32 v81, v81, v92
  3ba8: v_mul_legacy_f32_e32 v88, v88, v93
  3bac: v_mul_legacy_f32_e32 v89, v89, v94
  3bb0: s_branch 5                                           ; -> L_3bc8
  3bb4: s_nop 0
L_3bb8:
  3bb8: v_mov_b32_e32 v84, v89
  3bbc: v_mov_b32_e32 v83, v88
  3bc0: v_mov_b32_e32 v85, v81
  3bc4: s_nop 0
L_3bc8:
  3bc8: v_mul_legacy_f32_e32 v66, 0x3f372474, v88            ; 0x3f372474=0.7154f
  3bd0: v_fmac_f32_e32 v66, 0x3e59999a, v81                  ; 0x3e59999a=0.2125f
  3bd8: v_fmac_f32_e32 v66, 0x3d93a92a, v89                  ; 0x3d93a92a=0.0721f
  3be0: v_sub_f32_e32 v67, v66, v81
  3be4: v_sub_f32_e32 v68, v66, v88
  3be8: v_sub_f32_e32 v66, v66, v89
  3bec: v_fmac_f32_e32 v81, v67, v21
  3bf0: v_fmac_f32_e32 v88, v68, v21
  3bf4: v_fmac_f32_e32 v89, v66, v21
L_3bf8:
  3bf8: s_mov_b32 exec_lo, s44
  3bfc: s_mov_b32 s1, exec_lo
  3c00: v_cmpx_lt_f32_e32 0, v78
  3c04: s_cbranch_execz 0xee                                 ; -> L_3fc0
  3c08: v_sub_f32_e32 v66, 1.0, v35
  3c0c: v_add_f32_e32 v70, v64, v64
  3c10: v_fma_f32 v72, -v31, v31, 1.0
  3c18: v_mul_legacy_f32_e32 v65, v90, v65
  3c1c: s_mov_b32 s2, 0x3f3bc212                             ; 0x3f3bc212=0.73343f
  3c24: v_mul_legacy_f32_e32 v67, v66, v66
  3c28: v_mul_legacy_f32_e32 v76, 0x3e800000, v86            ; 0x3e800000=0.25f
  3c30: s_load_dwordx4 s[4:7], s[8:9], 0x2c0
  3c38: v_rcp_f32_e32 v78, v31
  3c3c: v_mul_legacy_f32_e32 v67, v67, v67
  3c40: v_mul_legacy_f32_e32 v66, v67, v66
  3c44: v_sub_f32_e32 v67, 1.0, v99
  3c48: v_mul_legacy_f32_e32 v68, v67, v67
  3c4c: v_mul_legacy_f32_e32 v68, v68, v68
  3c50: v_mul_legacy_f32_e32 v69, v68, v67
  3c54: v_fma_f32 v67, v68, v67, v66
  3c5c: v_mul_legacy_f32_e32 v68, v98, v98
  3c60: v_fma_f32 v71, v68, v70, -1.0
  3c68: v_mul_legacy_f32_e32 v68, v68, v70
  3c6c: v_fma_f32 v70, -v97, v97, 1.0
  3c74: v_mul_legacy_f32_e32 v71, v71, v66
  3c78: v_fmac_f32_e32 v67, v71, v69
  3c7c: v_fma_f32 v71, v64, 0.5, -1.0
  3c84: v_fma_f32 v69, v69, v71, 1.0
  3c8c: v_fma_f32 v66, v71, v66, 1.0
  3c94: v_fma_f32 v71, -v100, v100, 1.0
  3c9c: v_mul_legacy_f32_e32 v66, v69, v66
  3ca0: v_mul_legacy_f32_e32 v69, s80, v97
  3ca4: v_fmac_f32_e32 v66, v67, v68
  3ca8: v_mul_legacy_f32_e32 v68, v100, v100
  3cac: v_mul_legacy_f32_e64 v67, s80, s80
  3cb4: v_fmac_f32_e32 v70, v69, v69
  3cb8: v_rcp_f32_e32 v68, v68
  3cbc: v_mul_legacy_f32_e32 v69, v67, v71
  3cc0: v_mul_legacy_f32_e32 v71, v91, v91
  3cc4: v_mul_legacy_f32_e32 v72, v67, v72
  3cc8: v_rcp_f32_e32 v70, v70
  3ccc: v_fma_f32 v68, v69, v68, 1.0
  3cd4: v_rcp_f32_e32 v69, v71
  3cd8: v_fma_f32 v71, -v91, v91, 1.0
  3ce0: v_mul_legacy_f32_e32 v70, s80, v70
  3ce4: v_sqrt_f32_e32 v68, v68
  3ce8: v_mul_legacy_f32_e32 v71, v67, v71
  3cec: v_mul_legacy_f32_e32 v67, 0x3f8020c5, v67            ; 0x3f8020c5=1.001f
  3cf4: v_fma_f32 v69, v71, v69, 1.0
  3cfc: v_mul_legacy_f32_e32 v71, v31, v31
  3d00: v_add_f32_e32 v68, 1.0, v68
  3d04: v_sqrt_f32_e32 v69, v69
  3d08: v_rcp_f32_e32 v71, v71
  3d0c: v_rcp_f32_e64 v68, v68 mul:2
  3d14: v_add_f32_e32 v69, 1.0, v69
  3d18: v_fma_f32 v71, v72, v71, 1.0
  3d20: v_sub_f32_e32 v72, 1.0, v91
  3d24: v_rcp_f32_e64 v69, v69 mul:2
  3d2c: v_mul_f32_e32 v68, v70, v68
  3d30: v_mul_legacy_f32_e32 v73, v72, v72
  3d34: v_mul_legacy_f32_e32 v72, 0x3f75c28f, v72            ; 0x3f75c28f=0.96f
  3d3c: v_sqrt_f32_e32 v71, v71
  3d40: v_mul_f32_e32 v68, v68, v68
  3d44: v_mul_legacy_f32_e32 v73, v73, v73
  3d48: v_fma_f32 v72, -v73, v72, 0x3f75c28f                 ; 0x3f75c28f=0.96f
  3d54: v_sub_f32_e32 v73, 1.0, v31
  3d58: v_add_f32_e32 v71, 1.0, v71
  3d5c: v_mul_legacy_f32_e32 v74, v73, v73
  3d60: v_mul_legacy_f32_e32 v73, 0x3f75c28f, v73            ; 0x3f75c28f=0.96f
  3d68: v_rcp_f32_e64 v71, v71 mul:2
  3d70: v_mul_legacy_f32_e32 v74, v74, v74
  3d74: v_fma_f32 v73, -v74, v73, 0x3f75c28f                 ; 0x3f75c28f=0.96f
  3d80: v_mul_legacy_f32_e32 v74, 0x3ea2f983, v30            ; 0x3ea2f983=0.3183099f
  3d88: v_mul_legacy_f32_e32 v73, v74, v73
  3d8c: v_mul_legacy_f32_e32 v74, v90, v90
  3d90: v_mul_legacy_f32_e32 v70, v73, v91
  3d94: v_fma_f32 v73, -v64, v64, 1.0
  3d9c: v_mul_legacy_f32_e32 v70, v70, v72
  3da0: v_mul_legacy_f32_e64 v72, 0x40400000, s80            ; 0x40400000=3f
  3dac: v_mul_legacy_f32_e32 v68, v70, v68
  3db0: v_mul_legacy_f32_e32 v70, v64, v64
  3db4: v_mul_legacy_f32_e32 v68, v68, v69
  3db8: v_fma_f32 v73, v74, v73, v70
  3dc0: v_mul_legacy_f32_e32 v69, v96, v64
  3dc4: v_fma_f32 v74, -v96, v96, 1.0
  3dcc: v_mul_legacy_f32_e32 v68, v68, v71
  3dd0: v_sqrt_f32_e32 v73, v73
  3dd4: v_add_f32_e32 v71, 0x3a83126f, v95                   ; 0x3a83126f=0.001f
  3ddc: v_fmac_f32_e32 v74, v69, v69
  3de0: v_sub_f32_e32 v69, 1.0, v95
  3de4: v_mul_legacy_f32_e32 v68, v68, v78
  3de8: v_sub_f32_e32 v78, v36, v19
  3dec: v_mul_legacy_f32_e32 v70, v71, v70
  3df0: v_rcp_f32_e32 v74, v74
  3df4: v_add_f32_e32 v71, v72, v86
  3df8: v_fmac_f32_e32 v86, 0x40400000, v64                  ; 0x40400000=3f
  3e00: v_fmac_f32_e32 v65, v73, v35
  3e04: v_mul_legacy_f32_e32 v73, v69, v69
  3e08: v_fma_f32 v71, v76, v71, v67
  3e10: v_rcp_f32_e64 v65, v65 div:2
  3e18: v_mul_legacy_f32_e32 v72, v73, v73
  3e1c: v_mul_legacy_f32_e32 v73, v64, v74
  3e20: v_fma_f32 v74, v76, v86, v70
  3e28: v_mul_legacy_f32_e32 v76, 0x3ea2f983, v90            ; 0x3ea2f983=0.3183099f
  3e30: v_rcp_f32_e32 v71, v71
  3e34: v_mul_legacy_f32_e32 v69, v72, v69
  3e38: v_fma_f32 v72, v64, s2, 0xc02784cb                   ; 0xc02784cb=-2.61748f
  3e44: v_mul_legacy_f32_e32 v73, v73, v73
  3e48: s_mov_b32 s2, 0x4090924f                             ; 0x4090924f=4.51786f
  3e50: v_rcp_f32_e32 v74, v74
  3e54: v_fmaak_f32 v72, v72, v64, 0x403168f1                ; 0x403168f1=2.77203f
  3e5c: v_mul_legacy_f32_e32 v73, v73, v76
  3e60: v_mul_legacy_f32_e32 v76, 0xbfbacd9f, v64            ; 0xbfbacd9f=-1.4594f
  3e68: v_mul_legacy_f32_e32 v67, v67, v71
  3e6c: v_fmaak_f32 v72, v72, v64, 0xbe4fa051                ; 0xbe4fa051=-0.20276f
  3e74: v_mul_legacy_f32_e32 v65, v73, v65
  3e78: v_fma_f32 v64, 0xbeaced5a, v64, 1.0                  ; 0xbeaced5a=-0.3377483f
  3e84: v_mul_legacy_f32_e32 v70, v70, v74
  3e88: v_sub_f32_e32 v74, v36, v20
  3e8c: v_mul_legacy_f32_e32 v72, v76, v72
  3e90: v_fma_f32 v76, v90, s2, 0xc15b4140                   ; 0xc15b4140=-13.70343f
  3e9c: s_waitcnt lgkmcnt(0)
  3ea0: s_buffer_load_dword s2, s[4:7], 0x12c
  3ea8: v_mul_legacy_f32_e32 v65, v65, v70
  3eac: v_fma_f32 v71, v69, v74, v20
  3eb4: v_mul_legacy_f32_e32 v72, v72, v90
  3eb8: v_fmaak_f32 v76, v76, v90, 0x417e370d                ; 0x417e370d=15.88844f
  3ec0: v_mul_legacy_f32_e32 v67, v68, v67
  3ec4: v_mul_legacy_f32_e32 v64, v64, v66
  3ec8: v_fmaak_f32 v76, v76, v90, 0xc111d1a2                ; 0xc111d1a2=-9.11368f
  3ed0: v_mul_legacy_f32_e32 v64, 0x3ea2f983, v64            ; 0x3ea2f983=0.3183099f
  3ed8: v_fmaak_f32 v76, v76, v90, 0x404615a0                ; 0x404615a0=3.09507f
  3ee0: v_fma_f32 v72, v72, v76, 1.0
  3ee8: v_sub_f32_e32 v76, v36, v18
  3eec: v_rcp_f32_e32 v72, v72
  3ef0: v_fma_f32 v76, v69, v76, v18
  3ef8: v_fma_f32 v69, v69, v78, v19
  3f00: v_sub_f32_e32 v73, 1.0, v76
  3f04: v_mul_legacy_f32_e32 v74, v65, v69
  3f08: v_sub_f32_e32 v69, 1.0, v69
  3f0c: v_add_f32_e32 v68, -1.0, v72
  3f10: v_mul_legacy_f32_e32 v70, v73, v4
  3f14: v_mul_legacy_f32_e32 v72, v65, v71
  3f18: v_mul_legacy_f32_e32 v65, v65, v76
  3f1c: v_sub_f32_e32 v71, 1.0, v71
  3f20: v_fma_f32 v76, v68, v18, 1.0
  3f28: s_waitcnt lgkmcnt(0)
  3f2c: v_mul_legacy_f32_e32 v70, s2, v70
  3f30: v_mul_legacy_f32_e32 v70, v70, v67
  3f34: v_fmac_f32_e32 v70, v65, v76
  3f38: v_mul_legacy_f32_e32 v65, v71, v2
  3f3c: v_mul_legacy_f32_e32 v76, v69, v3
  3f40: v_mul_f32_e32 v66, v89, v70
  3f44: v_mul_legacy_f32_e32 v65, s2, v65
  3f48: v_mul_legacy_f32_e32 v76, s2, v76
  3f4c: v_mul_f32_e32 v70, v64, v73
  3f50: v_fmac_f32_e32 v58, v66, v77
  3f54: v_mul_legacy_f32_e32 v65, v65, v67
  3f58: v_mul_legacy_f32_e32 v67, v76, v67
  3f5c: v_fma_f32 v76, v68, v19, 1.0
  3f64: v_fma_f32 v68, v68, v20, 1.0
  3f6c: v_mul_legacy_f32_e32 v70, v70, v75
  3f70: v_fmac_f32_e32 v67, v74, v76
  3f74: v_fmac_f32_e32 v65, v72, v68
  3f78: v_mul_f32_e32 v68, v64, v69
  3f7c: v_mul_f32_e32 v72, v49, v73
  3f80: v_mul_f32_e32 v64, v64, v71
  3f84: v_mul_f32_e32 v67, v88, v67
  3f88: v_mul_f32_e32 v65, v81, v65
  3f8c: v_mul_legacy_f32_e32 v73, v85, v75
  3f90: v_mul_legacy_f32_e32 v68, v68, v75
  3f94: v_mul_f32_e32 v71, v47, v71
  3f98: v_mul_f32_e32 v69, v48, v69
  3f9c: v_fmac_f32_e32 v55, v70, v84
  3fa0: v_fmac_f32_e32 v57, v73, v64
  3fa4: v_fmac_f32_e32 v56, v68, v83
  3fa8: v_fmac_f32_e32 v54, v71, v80
  3fac: v_fmac_f32_e32 v53, v69, v80
  3fb0: v_fmac_f32_e32 v52, v72, v80
  3fb4: v_fmac_f32_e32 v60, v65, v77
  3fb8: v_fmac_f32_e32 v59, v67, v77
  3fbc: s_nop 0
L_3fc0:
  3fc0: s_mov_b32 exec_lo, s60
  3fc4: s_xor_b32 s1, s59, s58
  3fc8: s_cmp_eq_u32 s58, s59
  3fcc: s_cbranch_scc0 -2500                                 ; -> L_18c0
L_3fd0:
  3fd0: s_cmp_gt_u32 s56, s13
  3fd4: s_cbranch_scc0 -2536                                 ; -> L_1838
  3fd8: s_branch 5                                           ; -> L_3ff0
L_3fdc:
  3fdc: v_mov_b32_e32 v53, v52
  3fe0: v_mov_b32_e32 v54, v52
  3fe4: v_mov_b32_e32 v58, v52
  3fe8: v_mov_b32_e32 v59, v52
  3fec: v_mov_b32_e32 v60, v52
L_3ff0:
  3ff0: s_mov_b32 exec_lo, s12
  3ff4: s_load_dwordx4 s[4:7], s[10:11], 0x80
  3ffc: s_load_dwordx4 s[12:15], s[8:9], 0x2a0
  4004: s_load_dwordx8 s[20:27], s[8:9], 0x720
  400c: s_mov_b32 s47, 0
  4010: s_brev_b32 s46, 40
  4014: s_mov_b32 s45, 0xc00000
  401c: s_movk_i32 s44, 0x92
  4020: v_sub_f32_e32 v49, v36, v18
  4024: v_sub_f32_e32 v50, v36, v19
  4028: v_sub_f32_e32 v36, v36, v20
  402c: v_and_b32_e32 v11, 3, v11
  4030: v_cmp_eq_u32_e32 vcc_lo, 1, v11
  4034: v_cndmask_b32_e64 v11, 0, 1, vcc_lo
  403c: s_waitcnt lgkmcnt(0)
  4040: s_buffer_load_dwordx2 s[28:29], s[12:15], null
  4048: s_buffer_load_dwordx2 s[2:3], s[4:7], 76
  4050: s_load_dwordx8 s[12:19], s[8:9], 0x1080
  4058: s_mov_b32 s7, 0
  405c: s_mov_b32 s6, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  4064: s_mov_b32 s5, 0xc00000
  406c: s_movk_i32 s4, 0x92
  4070: s_waitcnt lgkmcnt(0)
  4074: v_mul_legacy_f32_e32 v25, s2, v17
  4078: v_mul_legacy_f32_e32 v37, s3, v16
  407c: image_sample_lz v[41:43], [v35,v26], s[12:19], s[4:7] dmask:0x7 dim:SQ_RSRC_IMG_2D
  4088: v_nop
  408c: s_mov_b32 s15, 0
  4090: s_mov_b32 s14, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  4098: s_mov_b32 s13, 0xc00000
  40a0: image_sample_lz v[38:40], [v25,v37], s[20:27], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
  40ac: v_nop
  40b0: s_load_dwordx8 s[20:27], s[8:9], 0xfc0
  40b8: s_movk_i32 s12, 0x92
  40bc: s_xor_b32 s16, s0, -1
  40c0: s_waitcnt lgkmcnt(0)
  40c4: image_sample_lz v[44:46], [v25,v37], s[20:27], s[12:15] dmask:0x7 dim:SQ_RSRC_IMG_2D
  40d0: s_waitcnt vmcnt(2)
  40d4: v_rcp_f32_e32 v17, v42
  40d8: v_fma_f32 v61, -v42, v18, 1.0
  40e0: v_fma_f32 v62, -v42, v19, 1.0
  40e8: v_fma_f32 v63, -v42, v20, 1.0
  40f0: s_waitcnt vmcnt(1)
  40f4: v_mul_legacy_f32_e32 v16, s28, v39
  40f8: v_mul_legacy_f32_e32 v47, s28, v38
  40fc: v_mul_legacy_f32_e32 v64, s28, v40
  4100: v_mul_legacy_f32_e32 v65, v42, v20
  4104: v_mul_legacy_f32_e32 v66, v42, v19
  4108: v_mul_legacy_f32_e32 v48, 0x3f372474, v16            ; 0x3f372474=0.7154f
  4110: v_mul_legacy_f32_e32 v42, v42, v18
  4114: v_add_f32_e32 v17, -1.0, v17
  4118: v_fmac_f32_e64 v63, -v41, v36
  4120: v_fmac_f32_e64 v62, -v41, v50
  4128: v_fmac_f32_e32 v48, 0x3e59999a, v47                  ; 0x3e59999a=0.2125f
  4130: v_fmac_f32_e64 v61, -v41, v49
  4138: v_fmac_f32_e32 v65, v41, v36
  413c: v_fmac_f32_e32 v42, v41, v49
  4140: v_fmac_f32_e32 v66, v41, v50
  4144: v_fmac_f32_e32 v48, 0x3d93a92a, v64                  ; 0x3d93a92a=0.0721f
  414c: v_mul_legacy_f32_e32 v41, v62, v43
  4150: v_fma_f32 v19, v17, v19, 1.0
  4158: v_fma_f32 v18, v17, v18, 1.0
  4160: v_fma_f32 v17, v17, v20, 1.0
  4168: v_mul_legacy_f32_e32 v36, v61, v43
  416c: v_fma_f32 v39, v39, -s28, v48
  4174: v_fma_f32 v38, v38, -s28, v48
  417c: v_fmac_f32_e64 v48, -s28, v40
  4184: v_mul_legacy_f32_e32 v43, v63, v43
  4188: s_waitcnt vmcnt(0)
  418c: v_mul_legacy_f32_e32 v20, v36, v46
  4190: v_mul_legacy_f32_e32 v41, v41, v45
  4194: v_mul_legacy_f32_e32 v17, v17, v65
  4198: v_mul_legacy_f32_e32 v19, v19, v66
  419c: v_fmac_f32_e32 v16, v39, v21
  41a0: v_mul_legacy_f32_e32 v40, v43, v44
  41a4: v_mul_legacy_f32_e32 v42, v18, v42
  41a8: v_fmac_f32_e32 v47, v38, v21
  41ac: v_fmac_f32_e32 v64, v48, v21
  41b0: v_mul_legacy_f32_e32 v46, s28, v41
  41b4: v_mul_legacy_f32_e32 v36, v19, v16
  41b8: v_mul_legacy_f32_e32 v20, s28, v20
  41bc: v_mul_legacy_f32_e32 v18, s28, v40
  41c0: v_mul_legacy_f32_e32 v41, v42, v64
  41c4: v_mul_legacy_f32_e32 v19, v17, v47
  41c8: s_and_saveexec_b32 s4, s16
  41cc: s_cbranch_execz 17                                   ; -> L_4214
  41d0: s_load_dwordx4 s[0:3], s[8:9], 0x540
  41d8: s_waitcnt lgkmcnt(0)
  41dc: buffer_load_dword v16, v5, s[0:3], 0 idxen offset:12
  41e4: v_nop
  41e8: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  41f0: s_waitcnt vmcnt(0)
  41f4: v_lshrrev_b32_e32 v16, 16, v16
  41f8: s_waitcnt lgkmcnt(0)
  41fc: buffer_load_dword v16, v16, s[0:3], 0 idxen offset:4
  4204: s_waitcnt vmcnt(0)
  4208: v_lshrrev_b32_e32 v16, 1, v16
  420c: v_and_or_b32 v11, v16, 1, v11
L_4214:
  4214: s_mov_b32 exec_lo, s4
  4218: s_mov_b32 s17, exec_lo
  421c: v_cmpx_ne_u32_e32 0, v11
  4220: s_cbranch_execz 43                                   ; -> L_42d0
  4224: s_load_dwordx4 s[12:15], s[8:9], 0x580
  422c: v_sub_f32_e64 v11, 1.0, v35 clamp
  4234: v_log_f32_e32 v11, v11
  4238: s_waitcnt lgkmcnt(0)
  423c: s_buffer_load_dwordx4 s[0:3], s[12:15], 0x90
  4244: s_buffer_load_dwordx4 s[4:7], s[12:15], 0xa4
  424c: s_waitcnt lgkmcnt(0)
  4250: v_rcp_f32_e32 v16, s0
  4254: v_mul_legacy_f32_e32 v11, s3, v11
  4258: s_buffer_load_dword s0, s[12:15], 24
  4260: v_sub_f32_e64 v17, s2, s1
  4268: v_sub_f32_e64 v42, s5, s4
  4270: s_buffer_load_dwordx4 s[12:15], s[12:15], null
  4278: v_exp_f32_e32 v11, v11
  427c: v_add_f32_e64 v35, s6, v7 clamp
  4284: v_mul_legacy_f32_e64 v16, v6, v16 clamp
  428c: v_fma_f32 v16, v17, v16, s1
  4294: v_fma_f32 v11, v42, v11, s4
  429c: v_mul_legacy_f32_e32 v16, v35, v16
  42a0: v_mul_legacy_f32_e32 v11, v16, v11
  42a4: s_waitcnt lgkmcnt(0)
  42a8: v_mul_legacy_f32_e32 v11, s0, v11
  42ac: v_mul_legacy_f32_e32 v16, s12, v11
  42b0: v_mul_legacy_f32_e32 v17, s13, v11
  42b4: v_mul_legacy_f32_e32 v11, s14, v11
  42b8: v_fmac_f32_e32 v18, v16, v18
  42bc: v_fmac_f32_e32 v46, v17, v46
  42c0: v_fmac_f32_e32 v20, v11, v20
  42c4: v_fmac_f32_e32 v19, v16, v19
  42c8: v_fmac_f32_e32 v36, v17, v36
  42cc: v_fmac_f32_e32 v41, v11, v41
L_42d0:
  42d0: s_mov_b32 exec_lo, s17
  42d4: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  42dc: s_load_dwordx4 s[0:3], s[10:11], 64
  42e4: v_add_f32_e32 v11, v18, v57
  42e8: v_add_f32_e32 v16, v46, v56
  42ec: v_add_f32_e32 v17, v20, v55
  42f0: v_add_f32_e32 v44, v19, v60
  42f4: v_fmac_f32_e32 v11, v18, v51
  42f8: v_add_f32_e32 v18, v36, v59
  42fc: v_fmac_f32_e32 v17, v20, v51
  4300: v_fmac_f32_e32 v16, v46, v51
  4304: v_add_f32_e32 v20, v41, v58
  4308: s_waitcnt lgkmcnt(0)
  430c: s_buffer_load_dwordx4 s[4:7], s[4:7], 0x1a0
  4314: s_buffer_load_dwordx4 s[0:3], s[0:3], null
  431c: s_waitcnt lgkmcnt(0)
  4320: v_mul_legacy_f32_e64 v35, s7, s3
  4328: s_mov_b32 null, 0
  432c: v_cmp_ge_f32_e64 s3, 0, v35
  4334: s_and_b32 vcc_lo, exec_lo, s3
  4338: s_cbranch_vccnz 0x7d                                 ; -> L_4530
  433c: v_sub_f32_e32 v15, s5, v15
  4340: v_sub_f32_e32 v13, s4, v13
  4344: v_sub_f32_e32 v14, s6, v14
  4348: s_load_dwordx4 s[4:7], s[8:9], 0x2c0
  4350: s_load_dwordx4 s[12:15], s[8:9], 0x1640
  4358: v_mul_legacy_f32_e32 v36, v15, v15
  435c: v_mul_legacy_f32_e64 v45, s64, s64
  4364: v_mul_legacy_f32_e32 v30, 0x3ea2f983, v30            ; 0x3ea2f983=0.3183099f
  436c: v_fmac_f32_e32 v36, v13, v13
  4370: v_fmac_f32_e32 v36, v14, v14
  4374: v_rsq_f32_e32 v40, v36
  4378: s_waitcnt lgkmcnt(0)
  437c: s_buffer_load_dword s3, s[4:7], 0x12c
  4384: s_buffer_load_dwordx4 s[12:15], s[12:15], 0x1b0
  438c: v_mul_legacy_f32_e32 v15, v40, v15
  4390: v_mul_legacy_f32_e32 v13, v40, v13
  4394: v_mul_legacy_f32_e32 v19, v40, v14
  4398: v_mul_legacy_f32_e32 v24, v24, v15
  439c: v_mul_legacy_f32_e32 v34, v15, v34
  43a0: v_fmac_f32_e32 v24, v23, v13
  43a4: v_fmac_f32_e32 v34, v13, v32
  43a8: v_fmac_f32_e32 v24, v22, v19
  43ac: v_fmac_f32_e64 v34, v19, v33 clamp
  43b4: v_max_f32_e64 v22, v24, v24 clamp
  43bc: v_fma_f32 v41, -v34, v34, 1.0
  43c4: v_mul_legacy_f32_e32 v34, s64, v34
  43c8: v_sub_f32_e64 v24, 1.0, v24 clamp
  43d0: v_fma_f32 v23, -v22, v22, 1.0
  43d8: v_mul_legacy_f32_e32 v33, v22, v22
  43dc: v_fmac_f32_e32 v41, v34, v34
  43e0: v_fma_f32 v38, 0xbee38e3a, v23, 1.0                  ; 0xbee38e3a=-0.4444445f
  43ec: v_rcp_f32_e32 v33, v33
  43f0: v_mul_legacy_f32_e32 v23, v45, v23
  43f4: v_max_f32_e32 v38, 0, v38
  43f8: v_rcp_f32_e32 v41, v41
  43fc: v_rcp_f32_e32 v40, v38
  4400: v_sub_f32_e32 v38, 1.0, v38
  4404: v_fma_f32 v23, v23, v33, 1.0
  440c: v_mul_legacy_f32_e32 v43, v45, v38
  4410: v_sub_f32_e32 v38, 1.0, v31
  4414: v_sqrt_f32_e32 v23, v23
  4418: v_fma_f32 v32, v43, v40, 1.0
  4420: v_mul_legacy_f32_e32 v40, v31, v31
  4424: v_mul_legacy_f32_e32 v42, v38, v38
  4428: v_fma_f32 v43, -v31, v31, 1.0
  4430: v_mul_legacy_f32_e32 v38, 0x3f75c28f, v38            ; 0x3f75c28f=0.96f
  4438: v_sqrt_f32_e32 v32, v32
  443c: v_mul_legacy_f32_e32 v39, v42, v42
  4440: v_mul_legacy_f32_e32 v34, v45, v43
  4444: s_waitcnt lgkmcnt(0)
  4448: v_mul_legacy_f32_e64 v42, v15, -s13
  4450: v_rcp_f32_e32 v40, v40
  4454: v_mul_legacy_f32_e32 v43, s64, v41
  4458: v_fma_f32 v33, -v39, v38, 0x3f75c28f                 ; 0x3f75c28f=0.96f
  4464: v_mul_legacy_f32_e32 v38, v24, v24
  4468: v_fmac_f32_e64 v42, v13, -s12
  4470: v_add_f32_e32 v32, 1.0, v32
  4474: v_mul_legacy_f32_e32 v13, 0x3f75c28f, v24            ; 0x3f75c28f=0.96f
  447c: v_mul_legacy_f32_e32 v39, v30, v33
  4480: v_max_f32_e32 v33, 1.0, v36
  4484: v_mul_legacy_f32_e32 v24, v38, v38
  4488: v_fma_f32 v34, v34, v40, 1.0
  4490: v_rcp_f32_e64 v32, v32 mul:2
  4498: v_fmac_f32_e64 v42, v19, -s14 clamp
  44a0: v_mul_legacy_f32_e32 v14, v39, v22
  44a4: v_fma_f32 v13, -v24, v13, 0x3f75c28f                 ; 0x3f75c28f=0.96f
  44b0: v_add_f32_e32 v22, 1.0, v23
  44b4: v_sqrt_f32_e32 v34, v34
  44b8: v_mul_legacy_f32_e32 v15, v42, v42
  44bc: v_mul_legacy_f32_e32 v30, s0, v2
  44c0: v_mul_legacy_f32_e32 v13, v14, v13
  44c4: v_mul_f32_e32 v23, v43, v32
  44c8: v_rcp_f32_e32 v33, v33
  44cc: v_mul_legacy_f32_e32 v15, v15, v15
  44d0: v_mul_legacy_f32_e32 v32, s2, v4
  44d4: v_add_f32_e32 v24, 1.0, v34
  44d8: v_rcp_f32_e64 v14, v22 mul:2
  44e0: v_mul_f32_e32 v22, v23, v23
  44e4: v_mul_legacy_f32_e32 v34, s1, v3
  44e8: v_rcp_f32_e64 v23, v24 mul:2
  44f0: v_mul_legacy_f32_e32 v13, v13, v22
  44f4: v_mul_legacy_f32_e32 v24, v35, v33
  44f8: v_rcp_f32_e32 v22, v31
  44fc: v_mul_legacy_f32_e32 v13, v13, v14
  4500: v_mul_legacy_f32_e32 v15, v15, v24
  4504: v_mul_legacy_f32_e32 v13, v13, v23
  4508: v_mul_legacy_f32_e32 v14, v32, v15
  450c: v_mul_legacy_f32_e32 v24, v34, v15
  4510: v_mul_legacy_f32_e32 v15, v30, v15
  4514: v_mul_legacy_f32_e32 v13, v13, v22
  4518: v_mul_legacy_f32_e32 v14, s3, v14
  451c: v_mul_legacy_f32_e32 v23, s3, v24
  4520: v_mul_legacy_f32_e32 v15, s3, v15
  4524: v_fmac_f32_e32 v20, v14, v13
  4528: v_fmac_f32_e32 v18, v23, v13
  452c: v_fmac_f32_e32 v44, v15, v13
L_4530:
  4530: s_load_dwordx4 s[0:3], s[8:9], 0x2c0
  4538: v_cmp_eq_u32_e32 vcc_lo, 6, v12
  453c: s_waitcnt lgkmcnt(0)
  4540: s_buffer_load_dword s13, s[0:3], 0x228
  4548: s_waitcnt lgkmcnt(0)
  454c: s_mov_b32 null, 0
  4550: v_cmp_le_f32_e64 s0, s13, 0
  4558: s_or_b32 s0, vcc_lo, s0
  455c: s_xor_b32 s0, s0, -1
  4560: s_and_saveexec_b32 s12, s0
  4564: s_cbranch_execz 0x71                                 ; -> L_472c
  4568: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  4570: s_waitcnt lgkmcnt(0)
  4574: s_buffer_load_dwordx2 s[10:11], s[0:3], 0x210
  457c: s_load_dwordx8 s[0:7], s[8:9], 0x10c0
  4584: s_waitcnt lgkmcnt(0)
  4588: v_cvt_f32_u32_e32 v12, s10
  458c: v_cvt_f32_u32_e32 v15, s11
  4590: v_mul_legacy_f32_e32 v12, v12, v25
  4594: v_mul_legacy_f32_e32 v13, v15, v37
  4598: v_cvt_u32_f32_e32 v12, v12
  459c: v_cvt_u32_f32_e32 v13, v13
  45a0: image_load v[22:24], v[12:13], s[0:7] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  45a8: v_nop
  45ac: s_mov_b32 s4, exec_lo
  45b0: s_waitcnt vmcnt(0)
  45b4: v_fma_f32 v15, v23, 2.0, -1.0
  45bc: v_fma_f32 v19, v22, 2.0, -1.0
  45c4: v_fma_f32 v13, v24, 2.0, -1.0
  45cc: v_mul_legacy_f32_e32 v22, v15, v15
  45d0: v_fmac_f32_e32 v22, v19, v19
  45d4: v_fmac_f32_e32 v22, v13, v13
  45d8: v_sqrt_f32_e64 v34, v22 clamp
  45e0: v_cmpx_gt_f32_e32 1.0, v34
  45e4: s_cbranch_execz 81                                   ; -> L_472c
  45e8: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  45f0: s_mov_b32 s5, 0xc0490fdb                             ; 0xc0490fdb=-3.141593f
  45f8: v_rsq_f32_e32 v22, v22
  45fc: v_mul_legacy_f32_e32 v23, v22, v15
  4600: v_fmac_f32_e64 v9, -v22, v15
  4608: v_mul_legacy_f32_e32 v15, v22, v19
  460c: v_fmac_f32_e64 v8, -v22, v19
  4614: v_fmac_f32_e64 v7, -v22, v13
  461c: v_fmac_f32_e32 v23, v9, v34
  4620: v_mul_legacy_f32_e32 v9, v22, v13
  4624: v_fmac_f32_e32 v15, v8, v34
  4628: s_waitcnt lgkmcnt(0)
  462c: s_buffer_load_dwordx4 s[0:3], s[0:3], 68
  4634: v_max_f32_e32 v13, 0x38d1b717, v34                   ; 0x38d1b717=0.0001f
  463c: v_mul_legacy_f32_e32 v8, v23, v23
  4640: v_fmac_f32_e32 v9, v7, v34
  4644: s_waitcnt lgkmcnt(0)
  4648: s_mov_b32 s3, 0xbf32b8b7                             ; 0xbf32b8b7=-0.698131f
  4650: v_rcp_f32_e32 v13, v13
  4654: v_fmac_f32_e32 v8, v15, v15
  4658: v_fmac_f32_e32 v8, v9, v9
  465c: v_rsq_f32_e32 v30, v8
  4660: v_sub_f32_e64 v22, s2, s1
  4668: v_mul_legacy_f32_e32 v8, v23, v30
  466c: v_mul_legacy_f32_e32 v14, v15, v30
  4670: v_max_f32_e32 v15, 0x3dcccccd, v26                   ; 0x3dcccccd=0.1f
  4678: v_mul_legacy_f32_e32 v7, v9, v30
  467c: v_mul_legacy_f32_e32 v8, v8, v29
  4680: v_sub_f32_e32 v9, v15, v34
  4684: v_add_f32_e32 v12, v15, v34
  4688: v_fmac_f32_e32 v8, v14, v27
  468c: v_mul_legacy_f32_e64 v14, 0x40490fdb, |v9|           ; 0x40490fdb=3.141593f
  4698: v_fmac_f32_e32 v8, v7, v28
  469c: v_rcp_f32_e32 v7, v22
  46a0: v_fma_f32 v12, 0x40490fdb, v12, -v14                 ; 0x40490fdb=3.141593f
  46ac: v_mul_legacy_f32_e32 v8, v8, v13
  46b0: v_mul_legacy_f32_e32 v13, v8, v8
  46b4: v_readfirstlane_b32 s2, v7
  46b8: v_fma_f32 v7, |v9|, s5, 0x3fc90fdb                   ; 0x3fc90fdb=1.570796f
  46c4: v_rcp_f32_e32 v9, v12
  46c8: v_fma_f32 v14, v13, s3, 0xbf5f66e8                   ; 0xbf5f66e8=-0.872664f
  46d4: s_and_b32 s3, s2, 0x7fffffff
  46dc: v_cmp_class_f32_e64 vcc_lo, s2, 0x204
  46e8: v_mov_b32_e32 v13, s3
  46ec: v_fmac_f32_e32 v7, v14, v8
  46f0: v_cndmask_b32_e32 v8, s2, v13, vcc_lo
  46f4: v_mad_legacy_f32 v7, -v7, v9, 1.0 clamp
  46fc: v_fma_f32 v9, -s0, v26, s13
  4704: v_subrev_f32_e32 v7, s1, v7
  4708: v_mul_legacy_f32_e64 v7, v8, v7 clamp
  4710: v_max_f32_e32 v8, 0, v9
  4714: v_add_f32_e32 v7, -1.0, v7
  4718: v_fma_f32 v7, v8, v7, 1.0
  4720: v_mul_legacy_f32_e32 v44, v7, v44
  4724: v_mul_legacy_f32_e32 v18, v7, v18
  4728: v_mul_legacy_f32_e32 v20, v7, v20
L_472c:
  472c: s_mov_b32 exec_lo, s12
  4730: v_add_f32_e32 v7, v44, v54
  4734: v_add_f32_e32 v8, v18, v53
  4738: v_add_f32_e32 v9, v20, v52
  473c: s_and_saveexec_b32 s10, s16
  4740: s_cbranch_execz 0x64                                 ; -> L_48d4
  4744: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  474c: s_load_dwordx4 s[4:7], s[8:9], 0x540
  4754: s_load_dwordx4 s[12:15], s[8:9], 0x1640
  475c: s_mov_b32 s11, exec_lo
  4760: s_waitcnt lgkmcnt(0)
  4764: buffer_load_dword v5, v5, s[4:7], 0 idxen offset:12
  476c: v_nop
  4770: s_buffer_load_dword s4, s[12:15], 0x1ec
  4778: s_waitcnt lgkmcnt(0)
  477c: v_sub_f32_e64 v14, 1.0, s4
  4784: s_waitcnt vmcnt(0)
  4788: v_lshrrev_b32_e32 v12, 16, v5
  478c: buffer_load_dword v13, v12, s[0:3], 0 idxen offset:4
  4794: s_waitcnt vmcnt(0)
  4798: v_cvt_f32_ubyte3_e32 v5, v13
  479c: v_mul_legacy_f32_e32 v5, 0x3b808081, v5              ; 0x3b808081=0.003921569f
  47a4: v_mul_legacy_f32_e32 v5, v14, v5
  47a8: v_cmpx_ne_u32_e32 0, v5
  47ac: s_cbranch_execz 73                                   ; -> L_48d4
  47b0: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  47b8: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  47c0: v_mul_legacy_f32_e32 v18, 0x3f372474, v16            ; 0x3f372474=0.7154f
  47c8: v_fmac_f32_e32 v18, 0x3e59999a, v11                  ; 0x3e59999a=0.2125f
  47d0: v_fmac_f32_e32 v18, 0x3d93a92a, v17                  ; 0x3d93a92a=0.0721f
  47d8: v_max_f32_e32 v14, 0x3e4ccccd, v18                   ; 0x3e4ccccd=0.2f
  47e0: s_waitcnt lgkmcnt(0)
  47e4: buffer_load_dword v15, v12, s[0:3], 0 idxen offset:20
  47ec: v_lshrrev_b32_e32 v12, 2, v13
  47f0: s_load_dwordx4 s[0:3], s[8:9], 0x300
  47f8: v_and_b32_e32 v12, 14, v12
  47fc: v_add_nc_u32_e32 v12, 14, v12
  4800: buffer_load_dwordx3 v[22:24], v12, s[4:7], 0 idxen
  4808: s_waitcnt lgkmcnt(0)
  480c: s_buffer_load_dword s12, s[0:3], 0x608
  4814: s_buffer_load_dwordx4 s[0:3], s[4:7], 0xb0
  481c: v_nop
  4820: s_buffer_load_dwordx4 s[4:7], s[4:7], 0xd0
  4828: s_waitcnt lgkmcnt(0)
  482c: v_fma_f32 v6, s4, v6, s5
  4834: s_waitcnt vmcnt(1)
  4838: v_add_f32_e32 v10, v15, v10
  483c: v_mul_legacy_f32_e64 v15, s0, s12
  4844: v_add_f32_e32 v10, v15, v10
  4848: v_mul_legacy_f32_e32 v15, 0.15915494, v10
  484c: v_trunc_f32_e32 v15, v15
  4850: s_waitcnt vmcnt(0)
  4854: v_mul_legacy_f32_e32 v12, v22, v5
  4858: v_mul_legacy_f32_e32 v13, v23, v5
  485c: v_mul_legacy_f32_e32 v5, v24, v5
  4860: v_fma_f32 v10, v10, 0.15915494, -v15
  4868: v_sub_f32_e64 v15, 1.0, s6
  4870: v_sin_f32_e32 v10, v10
  4874: v_fma_f32 v15, |v10|, v15, s6
  487c: v_max_f32_e32 v15, 0x3c23d70a, v15                   ; 0x3c23d70a=0.01f
  4884: v_rcp_f32_e32 v15, v15
  4888: v_mul_legacy_f32_e64 v10, |v10|, v15
  4890: v_mul_legacy_f32_e32 v15, v6, v6
  4894: v_madak_f32 v6, -2.0, v6, 0x40400000                 ; 0x40400000=3f
  489c: v_mul_legacy_f32_e32 v12, v12, v10
  48a0: v_mul_legacy_f32_e32 v13, v13, v10
  48a4: v_mul_legacy_f32_e64 v6, v15, v6 clamp
  48ac: v_mul_legacy_f32_e32 v5, v5, v10
  48b0: v_mul_legacy_f32_e32 v12, v12, v6
  48b4: v_mul_legacy_f32_e32 v13, v13, v6
  48b8: v_mul_legacy_f32_e32 v5, v5, v6
  48bc: v_mul_legacy_f32_e32 v12, s3, v12
  48c0: v_mul_legacy_f32_e32 v13, s3, v13
  48c4: v_mul_legacy_f32_e32 v15, s3, v5
  48c8: v_fmac_f32_e32 v7, v12, v14
  48cc: v_fmac_f32_e32 v8, v13, v14
  48d0: v_fmac_f32_e32 v9, v15, v14
L_48d4:
  48d4: s_mov_b32 exec_lo, s10
  48d8: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  48e0: v_mul_legacy_f32_e32 v14, 0x3f372474, v16            ; 0x3f372474=0.7154f
  48e8: v_mul_legacy_f32_e32 v8, s29, v8
  48ec: v_mul_legacy_f32_e32 v7, s29, v7
  48f0: v_fmac_f32_e32 v14, 0x3e59999a, v11                  ; 0x3e59999a=0.2125f
  48f8: v_fmac_f32_e32 v14, 0x3d93a92a, v17                  ; 0x3d93a92a=0.0721f
  4900: v_sub_f32_e32 v6, v14, v11
  4904: v_sub_f32_e32 v10, v14, v16
  4908: v_sub_f32_e32 v15, v14, v17
  490c: s_waitcnt lgkmcnt(0)
  4910: s_buffer_load_dword s0, s[0:3], 64
  4918: v_fmac_f32_e32 v11, v6, v21
  491c: v_fmac_f32_e32 v16, v10, v21
  4920: v_fmac_f32_e32 v17, v15, v21
  4924: v_mul_legacy_f32_e32 v6, s29, v9
  4928: s_movk_i32 s1, 0xffc
  492c: v_mul_legacy_f32_e32 v5, s29, v11
  4930: v_mul_legacy_f32_e32 v9, s29, v16
  4934: v_mul_legacy_f32_e32 v15, s29, v17
  4938: v_min_f32_e32 v11, 0x477fe000, v5                    ; 0x477fe000=65504f
  4940: v_min_f32_e32 v12, 0x477fe000, v9                    ; 0x477fe000=65504f
  4948: v_fma_f32 v13, v15, v4, v6
  4950: v_fma_f32 v14, v5, v2, v7
  4958: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  4960: v_cvt_f16_f32_e32 v4, v11
  4964: v_fma_f32 v11, v9, v3, v8
  496c: v_min_f32_e32 v3, 0x477fe000, v15                    ; 0x477fe000=65504f
  4974: v_cvt_f16_f32_e32 v12, v12
  4978: s_waitcnt lgkmcnt(0)
  497c: v_fmac_f32_e32 v8, s0, v9
  4980: v_fmac_f32_e32 v7, s0, v5
  4984: v_lshlrev_b32_e32 v2, 17, v4
  4988: v_cvt_f16_f32_e32 v3, v3
  498c: v_lshlrev_b32_e32 v4, 7, v12
  4990: v_mul_legacy_f32_e32 v8, 0x3f372474, v8              ; 0x3f372474=0.7154f
  4998: v_fmac_f32_e32 v6, s0, v15
  499c: v_and_b32_e32 v2, 0xffc00000, v2
  49a4: v_lshrrev_b16 v3, 3, v3
  49ac: v_and_b32_e32 v4, 0x3ff000, v4
  49b4: v_fmac_f32_e32 v8, 0x3e59999a, v7                    ; 0x3e59999a=0.2125f
  49bc: v_and_b32_sdwa v3, s1, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  49c4: v_fmac_f32_e32 v8, 0x3d93a92a, v6                    ; 0x3d93a92a=0.0721f
  49cc: v_or3_b32 v6, v4, v2, v3
  49d4: s_nop 0
  49d8: s_nop 0
  49dc: v_cvt_pkrtz_f16_f32_e32 v2, v14, v11
  49e0: v_cvt_pkrtz_f16_f32_e32 v3, v13, v8
  49e4: exp mrt0 v2, v2, v3, v3 compr
  49ec: s_nop 0
  49f0: s_nop 0
  49f4: v_cvt_pkrtz_f16_f32_e32 v4, v6, v6
  49f8: s_nop 0
  49fc: exp mrt1 v4, v4, off, off done compr vm
  4a04: s_endpgm
