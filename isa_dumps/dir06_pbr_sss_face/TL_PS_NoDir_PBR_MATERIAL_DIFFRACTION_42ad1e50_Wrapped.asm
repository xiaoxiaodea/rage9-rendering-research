; ============================================================================
; SHADER: TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION_42ad1e50_Wrapped
; STAGE:  PS | WAVE: 32 | CODE: 0xf20..0x6038 (20760B, header) | INSNS: 3806 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (53 entries):
;   sampler root=immediate_sampler slot=13 sgpr=s0  tbl_off=0x000 (  0) reg= 13 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot=10 sgpr=s0  tbl_off=0x000 (  0) reg=  2 stride=0 dw=4
;   sampler root=immediate_sampler slot=20 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot= 5 sgpr=s0  tbl_off=0x000 (  0) reg=  8 stride=0 dw=4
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
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4f0 (1264) reg=119 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x500 (1280) reg= 49 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x520 (1312) reg=102 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s8  tbl_off=0x578 (1400) reg=  8 stride=0 dw=4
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
  000c: v_cvt_u32_f32_e32 v62, v3
  0010: s_load_dwordx8 s[0:7], s[8:9], 0x1240
  0018: v_cvt_u32_f32_e32 v63, v2
  001c: s_mov_b32 s11, 0
  0020: s_load_dwordx4 s[72:75], s[8:9], 0x300
  0028: v_lshrrev_b32_e32 v2, 4, v62
  002c: s_load_dwordx8 s[24:31], s[8:9], 0x920
  0034: v_cvt_f32_u32_e32 v59, v62
  0038: v_cvt_f32_u32_e32 v58, v63
  003c: s_mov_b32 s15, 0
  0040: s_waitcnt lgkmcnt(0)
  0044: image_load v[20:23], [v63,v62], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0050: s_load_dwordx4 s[64:67], s[10:11], 0x80
  0058: v_nop
  005c: s_load_dwordx8 s[0:7], s[8:9], 0x6c0
  0064: s_waitcnt lgkmcnt(0)
  0068: s_buffer_load_dwordx4 s[68:71], s[64:67], 68
  0070: s_buffer_load_dwordx2 s[12:13], s[72:75], 0x384
  0078: s_load_dwordx8 s[56:63], s[8:9], 0xfa0
  0080: s_load_dwordx8 s[16:23], s[8:9], 0x7a0
  0088: s_load_dwordx8 s[40:47], s[8:9], 0xbc0
  0090: s_load_dwordx8 s[32:39], s[8:9], 0xf80
  0098: s_load_dwordx8 s[48:55], s[8:9], 0x13c0
  00a0: s_buffer_load_dword s72, s[72:75], 0x70c
  00a8: s_waitcnt lgkmcnt(0)
  00ac: s_add_i32 s13, s13, -1
  00b0: image_load v[24:26], [v63,v62], s[56:63] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  00bc: image_load v7, [v63,v62], s[0:7] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  00c8: s_add_i32 s12, s12, -1
  00cc: v_min_u32_e32 v3, s13, v2
  00d0: v_min_u32_e32 v2, s12, v63
  00d4: image_load v[8:11], [v63,v62], s[40:47] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00e0: image_load v43, v[2:3], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00e8: image_load v27, [v63,v62], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00f4: image_load v[12:14], [v63,v62], s[48:55] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0100: image_load v[2:5], [v63,v62], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  010c: v_nop
  0110: s_buffer_load_dwordx4 s[16:19], s[64:67], 16
  0118: s_buffer_load_dwordx8 s[0:7], s[64:67], 28
  0120: s_waitcnt lgkmcnt(0)
  0124: s_and_b32 s6, s72, 0x200000
  012c: s_cmp_eq_u32 s6, 0
  0130: s_cselect_b32 s76, exec_lo, 0
  0134: s_waitcnt vmcnt(7)
  0138: v_mul_legacy_f32_e32 v16, 0x437f0000, v22            ; 0x437f0000=255f
  0140: v_mul_legacy_f32_e32 v15, 0x437f0000, v21            ; 0x437f0000=255f
  0148: v_mul_legacy_f32_e32 v17, 0x437f0000, v23            ; 0x437f0000=255f
  0150: v_cvt_u32_f32_e32 v16, v16
  0154: v_cvt_u32_f32_e32 v15, v15
  0158: v_lshl_or_b32 v15, v16, 8, v15
  0160: v_cvt_u32_f32_e32 v16, v17
  0164: v_lshl_or_b32 v16, v16, 16, v15
  016c: v_and_b32_e32 v15, 0xfff, v15
  0174: v_bfe_u32 v16, v16, 12, 12
  017c: v_cvt_f32_u32_e32 v15, v15
  0180: v_cvt_f32_u32_e32 v16, v16
  0184: v_fma_f32 v15, 0x3a000801, v15, -1.0                 ; 0x3a000801=0.0004884005f
  0190: v_fma_f32 v16, 0x3a000801, v16, -1.0                 ; 0x3a000801=0.0004884005f
  019c: v_sub_f32_e64 v17, 1.0, |v15|
  01a4: v_cmp_le_f32_e32 vcc_lo, 0, v16
  01a8: v_sub_f32_e64 v23, v17, |v16|
  01b0: v_max_f32_e64 v17, -v23, -v23 clamp
  01b8: s_waitcnt vmcnt(5)
  01bc: v_lshrrev_b32_e32 v22, 3, v7
  01c0: v_mul_legacy_f32_e32 v30, 0x437f0000, v25            ; 0x437f0000=255f
  01c8: v_mul_legacy_f32_e32 v31, 0x437f0000, v26            ; 0x437f0000=255f
  01d0: v_cndmask_b32_e64 v18, v17, -v17, vcc_lo
  01d8: v_cmp_le_f32_e32 vcc_lo, 0, v15
  01dc: v_cvt_u32_f32_e32 v35, v30
  01e0: s_waitcnt vmcnt(4)
  01e4: v_fma_f32 v33, -v9, v9, 2.0
  01ec: v_mul_legacy_f32_e32 v6, v9, v9
  01f0: v_add_f32_e32 v38, v18, v16
  01f4: v_cndmask_b32_e64 v17, v17, -v17, vcc_lo
  01fc: v_add_f32_e32 v16, 0.5, v58
  0200: v_and_b32_e32 v18, 15, v62
  0204: v_fma_f32 v34, -v10, v10, 2.0
  020c: v_sub_f32_e32 v30, 1.0, v20
  0210: v_add_f32_e32 v39, v17, v15
  0214: v_mul_legacy_f32_e32 v17, v38, v38
  0218: v_add_f32_e32 v15, 0.5, v59
  021c: v_add_f32_e32 v21, v16, v16
  0220: v_lshlrev_b32_e64 v18, v18, 1
  0228: v_sub_f32_e32 v20, 1.0, v24
  022c: v_fmac_f32_e32 v17, v39, v39
  0230: v_add_f32_e32 v19, v15, v15
  0234: v_fma_f32 v47, v21, s70, -1.0
  023c: v_and_b32_e32 v21, 1, v22
  0240: s_waitcnt vmcnt(3)
  0244: v_and_b32_e32 v36, v43, v18
  0248: v_fmac_f32_e32 v17, v23, v23
  024c: v_fma_f32 v19, -v19, s71, 1.0
  0254: v_mul_legacy_f32_e32 v18, v6, v33
  0258: v_cmp_eq_u32_e32 vcc_lo, 1, v21
  025c: v_mov_b32_e32 v21, 0
  0260: v_rsq_f32_e32 v32, v17
  0264: v_fma_f32 v48, s1, v19, s2
  026c: v_mul_legacy_f32_e32 v17, v10, v10
  0270: v_fma_f32 v26, v19, s17, s18
  0278: v_fma_f32 v25, s4, v19, s5
  0280: v_fma_f32 v19, -v8, v8, 2.0
  0288: v_mul_legacy_f32_e32 v8, v8, v8
  028c: v_cvt_u32_f32_e32 v10, v31
  0290: v_fmac_f32_e32 v48, s0, v47
  0294: v_fmac_f32_e32 v25, s3, v47
  0298: v_fmac_f32_e32 v26, s16, v47
  029c: v_mul_legacy_f32_e32 v19, v8, v19
  02a0: v_lshl_or_b32 v6, v10, 8, v35
  02a8: v_mul_legacy_f32_e32 v17, v17, v34
  02ac: s_waitcnt vmcnt(2)
  02b0: v_and_b32_e32 v22, 0x7fffffff, v27
  02b8: v_cndmask_b32_e64 v56, 0, 1.0, vcc_lo
  02c0: v_cmp_ne_u32_e64 s0, 0, v36
  02c8: v_mul_legacy_f32_e32 v8, v32, v23
  02cc: v_mul_legacy_f32_e32 v10, v38, v32
  02d0: v_mul_legacy_f32_e32 v9, v39, v32
  02d4: s_and_b32 s1, exec_lo, s76
  02d8: s_mov_b32 vcc_lo, s1
  02dc: s_cbranch_vccnz 40                                   ; -> L_0380
  02e0: v_and_b32_e32 v21, 7, v7
  02e4: s_mov_b32 s2, exec_lo
  02e8: v_cmpx_eq_u32_e32 2, v21
  02ec: s_cbranch_execz 7                                    ; -> L_030c
  02f0: s_waitcnt vmcnt(0)
  02f4: v_mul_legacy_f32_e32 v5, 0x437f0000, v5              ; 0x437f0000=255f
  02fc: v_cvt_u32_f32_e32 v5, v5
  0300: v_bfe_u32 v5, v5, 7, 1
  0308: v_cvt_f32_ubyte0_e32 v21, v5
L_030c:
  030c: s_andn2_b32 exec_lo, s2, exec_lo
  0310: s_cbranch_execz 26                                   ; -> L_037c
  0314: s_waitcnt vmcnt(0)
  0318: v_and_b32_e32 v5, 3, v7
  031c: v_cmp_eq_u32_e32 vcc_lo, 0, v21
  0320: v_mov_b32_e32 v21, 0
  0324: v_cmp_eq_u32_e64 s1, 1, v5
  032c: s_or_b32 s1, vcc_lo, s1
  0330: s_and_saveexec_b32 s1, s1
  0334: s_cbranch_execz 17                                   ; -> L_037c
  0338: s_load_dwordx4 s[4:7], s[8:9], 0x540
  0340: s_waitcnt lgkmcnt(0)
  0344: buffer_load_dword v5, v6, s[4:7], 0 idxen offset:12
  034c: v_nop
  0350: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  0358: s_waitcnt vmcnt(0)
  035c: v_lshrrev_b32_e32 v5, 16, v5
  0360: s_waitcnt lgkmcnt(0)
  0364: buffer_load_dword v5, v5, s[4:7], 0 idxen offset:24
  036c: s_waitcnt vmcnt(0)
  0370: v_cvt_f32_ubyte0_e32 v5, v5
  0374: v_mul_legacy_f32_e32 v21, 0x3b808081, v5             ; 0x3b808081=0.003921569f
L_037c:
  037c: s_mov_b32 exec_lo, s2
L_0380:
  0380: s_load_dwordx4 s[24:27], s[10:11], 0x180
  0388: s_buffer_load_dwordx8 s[16:23], s[64:67], 28
  0390: v_mov_b32_e32 v57, 0
  0394: s_waitcnt lgkmcnt(0)
  0398: v_sub_f32_e64 v61, s23, s22
  03a0: v_mul_legacy_f32_e64 v60, s23, s22
  03a8: s_waitcnt vmcnt(0)
  03ac: v_fma_f32 v5, v61, v22, s22
  03b4: v_rcp_f32_e32 v5, v5
  03b8: v_mul_legacy_f32_e32 v5, v60, v5
  03bc: v_mul_legacy_f32_e32 v22, v5, v26
  03c0: v_mul_legacy_f32_e32 v23, v5, v48
  03c4: v_mul_legacy_f32_e32 v24, v5, v25
  03c8: s_and_saveexec_b32 s12, s0
  03cc: s_cbranch_execz 70                                   ; -> L_04e8
  03d0: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  03d8: s_buffer_load_dword s13, s[24:27], 0xc8
  03e0: s_waitcnt lgkmcnt(0)
  03e4: s_buffer_load_dword s28, s[0:3], 0x930
  03ec: s_waitcnt lgkmcnt(0)
  03f0: s_mov_b32 null, 0
  03f4: v_cmp_lg_f32_e64 s0, s28, -1.0
  03fc: s_and_b32 vcc_lo, exec_lo, s0
  0400: s_cbranch_vccnz 5                                    ; -> L_0418
  0404: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  040c: s_waitcnt lgkmcnt(0)
  0410: s_buffer_load_dword s28, s[0:3], 0x74c
L_0418:
  0418: s_load_dwordx8 s[0:7], s[8:9], 0x1480
  0420: s_load_dwordx8 s[16:23], s[8:9], 0xa60
  0428: v_mov_b32_e32 v28, 0xc47a0000                        ; 0xc47a0000=-1000f
  0430: s_waitcnt lgkmcnt(0)
  0434: image_load v27, [v63,v62], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0440: image_load v29, [v63,v62], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  044c: s_waitcnt vmcnt(1)
  0450: v_cmp_lt_f32_e32 vcc_lo, 0, v27
  0454: s_waitcnt vmcnt(0)
  0458: s_mov_b32 null, 0
  045c: v_cmp_lt_f32_e64 s0, 0, v29
  0464: s_or_b32 s0, vcc_lo, s0
  0468: s_and_saveexec_b32 s16, s0
  046c: s_cbranch_execz 21                                   ; -> L_04c4
  0470: s_mov_b32 s17, exec_lo
  0474: v_cmpx_gt_f32_e32 v29, v27
  0478: s_cbranch_execz 7                                    ; -> L_0498
  047c: s_load_dwordx4 s[0:3], s[8:9], 0x300
  0484: s_waitcnt lgkmcnt(0)
  0488: s_buffer_load_dword s0, s[0:3], 0x370
  0490: s_waitcnt lgkmcnt(0)
  0494: v_mov_b32_e32 v28, s0
L_0498:
  0498: s_andn2_b32 exec_lo, s17, exec_lo
  049c: s_cbranch_execz 9                                    ; -> L_04c4
  04a0: s_buffer_load_dwordx8 s[0:7], s[64:67], 28
  04a8: s_waitcnt lgkmcnt(0)
  04ac: v_fma_f32 v27, v61, v27, s6
  04b4: v_rcp_f32_e32 v27, v27
  04b8: v_mul_legacy_f32_e32 v27, v60, v27
  04bc: v_fma_f32 v28, v27, v25, -s13
L_04c4:
  04c4: s_mov_b32 exec_lo, s16
  04c8: v_cmp_lg_f32_e32 vcc_lo, 0xc47a0000, v28             ; 0xc47a0000=-1000f
  04d0: v_cndmask_b32_e32 v27, s28, v28, vcc_lo
  04d4: v_sub_f32_e32 v28, s13, v24
  04d8: v_add_f32_e32 v27, v28, v27
  04dc: v_max3_f32 v57, v27, 0, 0x38d1b717                   ; 0x38d1b717=0.0001f
L_04e8:
  04e8: s_mov_b32 exec_lo, s12
  04ec: v_mul_legacy_f32_e32 v13, 0x437f0000, v13            ; 0x437f0000=255f
  04f4: s_load_dwordx4 s[4:7], s[8:9], 0x15e0
  04fc: v_cmp_le_f32_e32 vcc_lo, 0, v8
  0500: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  0508: v_mul_legacy_f32_e32 v14, 0x3f3504f3, v14            ; 0x3f3504f3=0.7071068f
  0510: v_cvt_u32_f32_e32 v13, v13
  0514: v_cndmask_b32_e64 v29, -1.0, 1.0, vcc_lo
  051c: v_lshrrev_b32_e32 v27, 2, v13
  0520: v_and_b32_e32 v34, 1, v13
  0524: v_add_f32_e32 v33, v29, v8
  0528: v_lshrrev_b32_e32 v13, 1, v13
  052c: v_and_b32_e32 v69, 62, v27
  0530: v_cmp_eq_u32_e32 vcc_lo, 1, v34
  0534: v_rcp_f32_e32 v33, v33
  0538: v_and_b32_e32 v27, 1, v27
  053c: v_mul_legacy_f32_e32 v34, v29, v9
  0540: v_or_b32_e32 v28, 1, v69
  0544: v_and_b32_e32 v13, 1, v13
  0548: s_waitcnt lgkmcnt(0)
  054c: buffer_load_dwordx2 v[31:32], v28, s[4:7], 0 idxen
  0554: v_fma_f32 v28, -v14, v14, 1.0
  055c: s_buffer_load_dwordx4 s[4:7], s[24:27], 0xc0
  0564: s_buffer_load_dwordx4 s[60:63], s[0:3], 0x730
  056c: s_waitcnt lgkmcnt(0)
  0570: s_buffer_load_dword s7, s[0:3], 0x73c
  0578: s_buffer_load_dwordx4 s[56:59], s[0:3], 0x740
  0580: v_sqrt_f32_e32 v28, v28
  0584: s_mov_b32 null, 0
  0588: v_cmp_eq_u32_e64 s0, 1, v27
  0590: v_mul_legacy_f32_e32 v36, v33, v10
  0594: v_mul_legacy_f32_e32 v27, v34, v9
  0598: v_mul_legacy_f32_e32 v37, v36, v9
  059c: v_cndmask_b32_e32 v35, v14, v28, vcc_lo
  05a0: v_cndmask_b32_e32 v14, v28, v14, vcc_lo
  05a4: v_fma_f32 v28, v27, v33, -1.0
  05ac: v_cmp_eq_u32_e32 vcc_lo, 1, v13
  05b0: v_cndmask_b32_e64 v35, v35, -v35, s0
  05b8: v_cmp_lt_f32_e64 s0, 0, v11
  05c0: v_subrev_f32_e32 v64, s5, v23
  05c4: v_cndmask_b32_e64 v14, v14, -v14, vcc_lo
  05cc: v_mov_b32_e32 v33, s60
  05d0: v_mul_legacy_f32_e32 v39, v35, v29
  05d4: v_mul_legacy_f32_e32 v27, v35, v34
  05d8: v_mul_legacy_f32_e32 v28, v28, v35
  05dc: v_fma_f32 v35, v36, v10, -v29
  05e4: v_cndmask_b32_e64 v13, 0, v11, s0
  05ec: v_mul_legacy_f32_e32 v29, v39, v37
  05f0: v_subrev_f32_e32 v11, s4, v22
  05f4: v_fmac_f32_e32 v28, v37, v14
  05f8: v_fmac_f32_e32 v27, v14, v10
  05fc: v_mov_b32_e32 v34, s61
  0600: v_fmac_f32_e32 v29, v35, v14
  0604: v_mov_b32_e32 v14, s62
  0608: s_waitcnt lgkmcnt(0)
  060c: v_mov_b32_e32 v47, s56
  0610: v_mov_b32_e32 v36, s57
  0614: v_mov_b32_e32 v35, s58
  0618: s_and_b32 s2, s7, 8
  061c: s_cmp_eq_u32 s2, 0
  0620: s_waitcnt vmcnt(0)
  0624: v_cmp_eq_u32_e64 s1, 0, v32
  062c: s_cbranch_scc1 96                                    ; -> L_07b0
  0630: s_load_dwordx4 s[16:19], s[8:9], 0x1680
  0638: s_movk_i32 s72, 0x92
  063c: s_mov_b32 s73, 0xc00000
  0644: s_mov_b32 s74, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  064c: s_mov_b32 s75, 0
  0650: s_waitcnt lgkmcnt(0)
  0654: s_buffer_load_dwordx8 s[16:23], s[16:19], null
  065c: s_load_dwordx8 s[24:31], s[8:9], 0x860
  0664: s_load_dwordx8 s[40:47], s[8:9], 0xe80
  066c: s_load_dwordx8 s[32:39], s[8:9], 0x6e0
  0674: s_load_dwordx8 s[48:55], s[8:9], 0x1380
  067c: s_waitcnt lgkmcnt(0)
  0680: v_rcp_f32_e32 v14, s22
  0684: v_subrev_f32_e32 v35, s20, v11
  0688: v_subrev_f32_e32 v39, s21, v64
  068c: v_subrev_f32_e32 v43, s16, v11
  0690: v_subrev_f32_e32 v47, s17, v64
  0694: v_rcp_f32_e32 v32, s23
  0698: v_mul_legacy_f32_e64 v49, s23, 0.5
  06a0: v_rcp_f32_e32 v33, s18
  06a4: v_mul_legacy_f32_e32 v40, v35, v14
  06a8: v_mul_legacy_f32_e64 v14, s22, 0.5
  06b0: v_rcp_f32_e32 v34, s19
  06b4: v_fma_f32 v41, -v39, v32, 1.0
  06bc: v_mul_legacy_f32_e32 v44, v43, v33
  06c0: v_rcp_f32_e32 v50, v14
  06c4: v_subrev_f32_e32 v14, v14, v11
  06c8: v_fma_f32 v45, -v47, v34, 1.0
  06d0: image_sample_lz v[32:35], v[40:41], s[40:47], s[72:75] dmask:0xf dim:SQ_RSRC_IMG_2D
  06d8: v_rcp_f32_e32 v51, v49
  06dc: v_subrev_f32_e32 v49, v49, v64
  06e0: v_subrev_f32_e32 v14, s20, v14
  06e4: image_sample_lz v[36:39], v[44:45], s[24:31], s[72:75] dmask:0xf dim:SQ_RSRC_IMG_2D
  06ec: image_sample_lz v[40:43], v[40:41], s[48:55], s[72:75] dmask:0xf dim:SQ_RSRC_IMG_2D
  06f4: image_sample_lz v[44:47], v[44:45], s[32:39], s[72:75] dmask:0xf dim:SQ_RSRC_IMG_2D
  06fc: v_subrev_f32_e32 v49, s21, v49
  0700: v_mul_legacy_f32_e64 v14, |v14|, v50 clamp
  0708: v_mul_legacy_f32_e64 v49, |v49|, v51 clamp
  0710: v_max_f32_e32 v14, v14, v49
  0714: v_add_f32_e32 v14, 0xbf4ccccd, v14                   ; 0xbf4ccccd=-0.8f
  071c: v_mul_legacy_f32_e64 v14, 0x40a00001, v14 clamp      ; 0x40a00001=5f
  0728: v_madak_f32 v49, -2.0, v14, 0x40400000               ; 0x40400000=3f
  0730: v_mul_legacy_f32_e32 v14, v14, v14
  0734: v_mul_legacy_f32_e32 v14, v14, v49
  0738: s_waitcnt vmcnt(2)
  073c: v_sub_f32_e32 v36, v36, v32
  0740: v_sub_f32_e32 v39, v39, v35
  0744: v_sub_f32_e32 v37, v37, v33
  0748: v_sub_f32_e32 v38, v38, v34
  074c: s_waitcnt vmcnt(0)
  0750: v_sub_f32_e32 v44, v44, v40
  0754: v_sub_f32_e32 v45, v45, v41
  0758: v_sub_f32_e32 v46, v46, v42
  075c: v_sub_f32_e32 v47, v47, v43
  0760: v_fmac_f32_e32 v32, v14, v36
  0764: v_fma_f32 v36, v14, v37, v33
  076c: v_fmac_f32_e32 v35, v14, v39
  0770: v_fma_f32 v37, v14, v38, v34
  0778: v_fma_f32 v38, v14, v44, v40
  0780: v_fma_f32 v40, v14, v47, v43
  0788: v_fma_f32 v39, v14, v45, v41
  0790: v_fma_f32 v41, v14, v46, v42
  0798: v_mul_legacy_f32_e32 v34, v36, v35
  079c: v_mul_legacy_f32_e32 v33, v32, v35
  07a0: v_mul_legacy_f32_e32 v14, v37, v35
  07a4: v_mul_legacy_f32_e32 v47, v38, v40
  07a8: v_mul_legacy_f32_e32 v36, v39, v40
  07ac: v_mul_legacy_f32_e32 v35, v41, v40
L_07b0:
  07b0: s_and_b32 s2, s7, 40
  07b4: s_cmp_lg_u32 s2, 40
  07b8: s_cbranch_scc1 6                                     ; -> L_07d4
  07bc: v_mul_legacy_f32_e32 v33, s60, v33
  07c0: v_mul_legacy_f32_e32 v34, s61, v34
  07c4: v_mul_legacy_f32_e32 v14, s62, v14
  07c8: v_mul_legacy_f32_e32 v47, s56, v47
  07cc: v_mul_legacy_f32_e32 v36, s57, v36
  07d0: v_mul_legacy_f32_e32 v35, s58, v35
L_07d4:
  07d4: s_and_b32 s2, s7, 16
  07d8: s_cmp_eq_u32 s2, 0
  07dc: s_cbranch_scc1 18                                    ; -> L_0828
  07e0: s_load_dwordx4 s[16:19], s[8:9], 0x1620
  07e8: s_waitcnt lgkmcnt(0)
  07ec: s_buffer_load_dwordx8 s[16:23], s[16:19], 0x700
  07f4: s_waitcnt lgkmcnt(0)
  07f8: v_sub_f32_e32 v32, s16, v33
  07fc: v_sub_f32_e32 v43, s17, v34
  0800: v_sub_f32_e32 v39, s18, v14
  0804: v_sub_f32_e32 v40, s20, v47
  0808: v_sub_f32_e32 v41, s21, v36
  080c: v_sub_f32_e32 v42, s22, v35
  0810: v_fmac_f32_e32 v33, s19, v32
  0814: v_fmac_f32_e32 v34, s19, v43
  0818: v_fmac_f32_e32 v14, s19, v39
  081c: v_fmac_f32_e32 v47, s19, v40
  0820: v_fmac_f32_e32 v36, s19, v41
  0824: v_fmac_f32_e32 v35, s19, v42
L_0828:
  0828: v_mul_legacy_f32_e32 v32, 0x41700000, v4             ; 0x41700000=15f
  0830: s_load_dwordx8 s[16:23], s[8:9], 0xba0
  0838: s_mov_b32 s2, 0x3d700000                             ; 0x3d700000=0.05859375f
  0840: s_movk_i32 s24, 0x92
  0844: s_mov_b32 s25, 0xc00000
  084c: v_max_f32_e32 v38, 0, v32
  0850: v_fma_f32 v32, v2, s2, 0x3b000000                    ; 0x3b000000=0.001953125f
  085c: s_mov_b32 s2, 0x3f700000                             ; 0x3f700000=0.9375f
  0864: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  086c: v_fma_f32 v43, v3, s2, 0x3d000000                    ; 0x3d000000=0.03125f
  0878: v_floor_f32_e32 v39, v38
  087c: v_mov_b32_e32 v42, v32
  0880: s_mov_b32 s27, 0
  0884: v_max_f32_e32 v33, v47, v33
  0888: v_mul_legacy_f32_e32 v47, v29, v9
  088c: v_add_f32_e32 v41, 1.0, v39
  0890: v_fmac_f32_e32 v42, 0x3d800000, v39                  ; 0x3d800000=0.0625f
  0898: v_mul_legacy_f32_e32 v39, v27, v10
  089c: v_max_f32_e32 v35, v35, v14
  08a0: v_fma_f32 v44, v28, v10, -v47
  08a8: v_fmac_f32_e32 v32, 0x3d800000, v41                  ; 0x3d800000=0.0625f
  08b0: s_waitcnt lgkmcnt(0)
  08b4: image_sample_lz v[49:51], v[42:43], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  08bc: v_fma_f32 v41, v29, v8, -v39
  08c4: v_mov_b32_e32 v14, 0x3f733333                        ; 0x3f733333=0.95f
  08cc: v_max_f32_e32 v34, v36, v34
  08d0: image_sample_lz v[52:54], [v32,v43], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  08dc: v_mul_legacy_f32_e32 v32, v48, v48
  08e0: v_mul_legacy_f32_e32 v42, v28, v8
  08e4: v_cvt_f32_u32_e32 v36, v31
  08e8: v_med3_f32 v14, 0, 0xbf733333, v14                   ; 0xbf733333=-0.95f
  08f4: v_fract_f32_e32 v66, v38
  08f8: v_fmac_f32_e32 v32, v26, v26
  08fc: v_fma_f32 v43, v27, v9, -v42
  0904: v_mov_b32_e32 v47, 0
  0908: v_subrev_f32_e32 v65, s6, v24
  090c: v_mov_b32_e32 v45, 1.0
  0910: v_fmac_f32_e32 v32, v25, v25
  0914: v_mul_legacy_f32_e32 v39, v43, v43
  0918: v_rsq_f32_e32 v55, v32
  091c: v_fmac_f32_e32 v39, v41, v41
  0920: v_mul_legacy_f32_e32 v32, 0x41840000, v18            ; 0x41840000=16.5f
  0928: v_fmac_f32_e32 v39, v44, v44
  092c: v_fmac_f32_e32 v32, 0x41840000, v19                  ; 0x41840000=16.5f
  0934: v_mul_legacy_f32_e32 v37, v55, v48
  0938: v_rsq_f32_e32 v31, v39
  093c: v_mul_legacy_f32_e32 v38, v55, v26
  0940: v_mul_legacy_f32_e32 v39, v14, v20
  0944: v_mul_legacy_f32_e32 v40, v55, v25
  0948: v_mul_legacy_f32_e32 v46, v37, v10
  094c: v_mul_legacy_f32_e32 v42, v37, v29
  0950: v_fmac_f32_e64 v32, 0x41840000, v17 clamp            ; 0x41840000=16.5f
  095c: v_fma_f32 v14, v38, v9, v46
  0964: v_mul_legacy_f32_e32 v43, v31, v43
  0968: v_fma_f32 v67, -v38, v9, -v46
  0970: v_mul_legacy_f32_e32 v41, v31, v41
  0974: v_mul_legacy_f32_e32 v44, v31, v44
  0978: v_fmac_f32_e64 v14, v40, v8 mul:2
  0980: v_mul_legacy_f32_e32 v31, v37, v43
  0984: v_fma_f32 v42, -v38, v28, -v42
  098c: v_fmac_f32_e64 v67, -v40, v8
  0994: v_mul_legacy_f32_e32 v68, v14, v9
  0998: v_mul_legacy_f32_e32 v70, v14, v10
  099c: v_fma_f32 v46, -v38, v41, -v31
  09a4: v_mul_legacy_f32_e32 v71, v14, v8
  09a8: v_fmac_f32_e64 v42, -v40, v27
  09b0: v_fma_f32 v14, v55, v26, -v68
  09b8: v_fma_f32 v26, v55, v48, -v70
  09c0: v_max_f32_e64 v31, 0x38d1b717, |v67|                 ; 0x38d1b717=0.0001f
  09cc: v_fma_f32 v25, v55, v25, -v71
  09d4: v_fmac_f32_e64 v46, -v40, v44
  09dc: s_waitcnt vmcnt(0)
  09e0: v_sub_f32_e32 v52, v52, v49
  09e4: v_sub_f32_e32 v53, v53, v50
  09e8: v_sub_f32_e32 v54, v54, v51
  09ec: v_fma_f32 v48, v52, v66, v49
  09f4: v_fma_f32 v49, v53, v66, v50
  09fc: v_fma_f32 v50, v54, v66, v51
  0a04: v_mov_b32_e32 v51, v47
  0a08: v_mul_legacy_f32_e32 v48, 0x3ea2f983, v48            ; 0x3ea2f983=0.3183099f
  0a10: v_mul_legacy_f32_e32 v49, 0x3ea2f983, v49            ; 0x3ea2f983=0.3183099f
  0a18: v_mul_legacy_f32_e32 v50, 0x3ea2f983, v50            ; 0x3ea2f983=0.3183099f
  0a20: s_and_saveexec_b32 s2, s0
  0a24: s_cbranch_execz 33                                   ; -> L_0aac
  0a28: v_mul_legacy_f32_e64 v13, v20, v13 clamp
  0a30: v_mov_b32_e32 v51, 0
  0a34: s_mov_b32 s3, exec_lo
  0a38: v_mul_legacy_f32_e32 v47, 0x3e4ccccd, v13            ; 0x3e4ccccd=0.2f
  0a40: v_add_f32_e64 v45, v13, v13 clamp
  0a48: v_cmpx_lt_f32_e32 0, v47
  0a4c: v_max_f32_e32 v47, 0x38d1b717, v47                   ; 0x38d1b717=0.0001f
  0a54: v_mul_legacy_f32_e32 v51, v45, v45
  0a58: s_mov_b32 s4, 0x3dbb208e                             ; 0x3dbb208e=0.09137069f
  0a60: v_rcp_f32_e32 v47, v47
  0a64: v_fma_f32 v51, v51, s4, 0xbdc4f9d9                   ; 0xbdc4f9d9=-0.09617967f
  0a70: v_mul_legacy_f32_e32 v47, v47, v51
  0a74: v_exp_f32_e32 v47, v47
  0a78: v_mul_legacy_f32_e32 v51, 0x3e800000, v47            ; 0x3e800000=0.25f
  0a80: v_fmaak_f32 v47, v47, v47, 0x40400000                ; 0x40400000=3f
  0a88: v_mul_legacy_f32_e32 v51, v51, v47
  0a8c: s_mov_b32 exec_lo, s3
  0a90: v_add_f32_e64 v13, v13, -0.5 clamp mul:2
  0a98: v_fma_f32 v45, 0xbf19999a, v45, 1.0                  ; 0xbf19999a=-0.6f
  0aa4: v_mul_legacy_f32_e32 v47, 0x3f666666, v13            ; 0x3f666666=0.9f
L_0aac:
  0aac: s_mov_b32 exec_lo, s2
  0ab0: s_load_dwordx4 s[4:7], s[8:9], 0x300
  0ab8: v_mul_legacy_f32_e32 v52, v31, v31
  0abc: s_mov_b32 s2, exec_lo
  0ac0: s_waitcnt lgkmcnt(0)
  0ac4: s_buffer_load_dwordx4 s[4:7], s[4:7], 0x634
  0acc: s_waitcnt lgkmcnt(0)
  0ad0: v_add_f32_e64 v30, v30, s4 clamp
  0ad8: v_sub_f32_e32 v13, s5, v30
  0adc: v_fmac_f32_e32 v30, s6, v13
  0ae0: v_mul_legacy_f32_e32 v13, v30, v30
  0ae4: v_max_f32_e32 v53, 0x3a83126f, v13                   ; 0x3a83126f=0.001f
  0aec: v_fma_f32 v13, -v53, v53, 1.0
  0af4: v_mul_legacy_f32_e32 v54, v53, v53
  0af8: v_fmac_f32_e32 v54, v52, v13
  0afc: v_add_f32_e32 v13, 0xbda3d70a, v30                   ; 0xbda3d70a=-0.08f
  0b04: v_sqrt_f32_e32 v54, v54
  0b08: v_mul_legacy_f32_e64 v55, 0x3f8b2164, v13 clamp      ; 0x3f8b2164=1.086957f
  0b14: v_cmpx_lt_f32_e32 0, v57
  0b18: s_cbranch_execz 37                                   ; -> L_0bb0
  0b1c: s_mov_b32 s3, 0x40151eb8                             ; 0x40151eb8=2.33f
  0b24: v_sqrt_f32_e32 v13, v19
  0b28: v_sqrt_f32_e32 v18, v18
  0b2c: v_sqrt_f32_e32 v17, v17
  0b30: v_fma_f32 v19, 0xbea8f5c4, v13, s3                   ; 0xbea8f5c4=-0.33f
  0b3c: v_fma_f32 v57, 0xbea8f5c4, v18, s3                   ; 0xbea8f5c4=-0.33f
  0b48: v_rcp_f32_e32 v19, v19
  0b4c: v_fma_f32 v66, 0xbea8f5c4, v17, s3                   ; 0xbea8f5c4=-0.33f
  0b58: v_rcp_f32_e32 v57, v57
  0b5c: s_mov_b32 s3, 0xbea8f5c4                             ; 0xbea8f5c4=-0.33f
  0b64: v_fma_f32 v13, 0x40151eb8, v13, s3                   ; 0x40151eb8=2.33f
  0b70: v_fma_f32 v18, 0x40151eb8, v18, s3                   ; 0x40151eb8=2.33f
  0b7c: v_rcp_f32_e32 v66, v66
  0b80: v_fma_f32 v17, 0x40151eb8, v17, s3                   ; 0x40151eb8=2.33f
  0b8c: v_mul_legacy_f32_e64 v13, v13, v19 clamp
  0b94: v_mul_legacy_f32_e64 v18, v18, v57 clamp
  0b9c: v_mul_legacy_f32_e32 v19, v13, v13
  0ba0: v_mul_legacy_f32_e64 v17, v17, v66 clamp
  0ba8: v_mul_legacy_f32_e32 v18, v18, v18
  0bac: v_mul_legacy_f32_e32 v17, v17, v17
L_0bb0:
  0bb0: s_mov_b32 exec_lo, s2
  0bb4: v_cmp_eq_u32_e64 s2, 0xffff, v6
  0bc0: v_mov_b32_e32 v13, 0
  0bc4: s_mov_b32 s3, exec_lo
  0bc8: v_cmpx_ne_u32_e32 0xffff, v6
  0bd0: s_cbranch_execz 27                                   ; -> L_0c40
  0bd4: s_load_dwordx4 s[4:7], s[8:9], 0x540
  0bdc: s_mov_b32 s12, exec_lo
  0be0: s_waitcnt lgkmcnt(0)
  0be4: buffer_load_dword v13, v6, s[4:7], 0 idxen offset:12
  0bec: v_nop
  0bf0: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  0bf8: s_waitcnt vmcnt(0)
  0bfc: v_lshrrev_b32_e32 v13, 16, v13
  0c00: s_waitcnt lgkmcnt(0)
  0c04: buffer_load_dword v13, v13, s[4:7], 0 idxen offset:4
  0c0c: s_waitcnt vmcnt(0)
  0c10: v_lshrrev_b32_e32 v13, 2, v13
  0c14: v_and_b32_e32 v57, 1, v13
  0c18: v_mov_b32_e32 v13, 0
  0c1c: v_cmpx_eq_u32_e32 1, v57
  0c20: s_cbranch_execz 7                                    ; -> L_0c40
  0c24: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0c2c: s_waitcnt lgkmcnt(0)
  0c30: s_buffer_load_dword s4, s[4:7], 0x1ec
  0c38: s_waitcnt lgkmcnt(0)
  0c3c: v_mov_b32_e32 v13, s4
L_0c40:
  0c40: s_mov_b32 exec_lo, s3
  0c44: s_load_dwordx8 s[16:23], s[8:9], 0x1400
  0c4c: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0c54: v_mov_b32_e32 v57, 0
  0c58: v_mov_b32_e32 v75, v57
  0c5c: s_waitcnt lgkmcnt(0)
  0c60: image_load v66, [v63,v62], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0c6c: s_buffer_load_dwordx2 s[12:13], s[4:7], 0x1d8
  0c74: s_waitcnt lgkmcnt(0)
  0c78: v_cmp_le_f32_e64 s3, s13, 0
  0c80: s_mov_b32 null, 0
  0c84: v_cmp_le_f32_e64 s4, s12, 0
  0c8c: s_and_b32 s3, s4, s3
  0c90: s_and_b32 vcc_lo, exec_lo, s3
  0c94: s_waitcnt vmcnt(0)
  0c98: v_max_f32_e32 v56, v56, v66
  0c9c: s_cbranch_vccnz 0x27b                                ; -> L_168c
  0ca0: s_load_dwordx8 s[16:23], s[10:11], 0x120
  0ca8: v_add_f32_e32 v57, 1.0, v58
  0cac: v_add_f32_e32 v66, 1.0, v59
  0cb0: s_movk_i32 s28, 0x92
  0cb4: s_mov_b32 s29, 0xc00000
  0cbc: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0cc4: v_mul_legacy_f32_e32 v57, s70, v57
  0cc8: v_mul_legacy_f32_e32 v66, s71, v66
  0ccc: s_mov_b32 s31, 0
  0cd0: s_waitcnt lgkmcnt(0)
  0cd4: image_gather4_lz v[76:79], [v57,v66], s[16:23], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0ce0: s_waitcnt vmcnt(0)
  0ce4: v_bfe_u32 v57, v76, 6, 5
  0cec: v_bfe_u32 v66, v77, 6, 5
  0cf4: v_bfe_u32 v72, v79, 11, 5
  0cfc: v_cvt_f32_ubyte0_e32 v57, v57
  0d00: v_cvt_f32_ubyte0_e32 v66, v66
  0d04: v_mul_legacy_f32_e64 v71, 0x3d042108, v57 clamp      ; 0x3d042108=0.03225806f
  0d10: v_bfe_u32 v57, v78, 6, 5
  0d18: v_mul_legacy_f32_e64 v70, 0x3d042108, v66 clamp      ; 0x3d042108=0.03225806f
  0d24: v_cmp_lt_f32_e32 vcc_lo, 0, v71
  0d28: v_cvt_f32_ubyte0_e32 v57, v57
  0d2c: v_cmp_lt_f32_e64 s3, 0, v70
  0d34: v_mul_legacy_f32_e64 v66, 0x3d042108, v57 clamp      ; 0x3d042108=0.03225806f
  0d40: v_bfe_u32 v57, v79, 6, 5
  0d48: s_or_b32 s3, vcc_lo, s3
  0d4c: v_cmp_lt_f32_e32 vcc_lo, 0, v66
  0d50: v_cvt_f32_ubyte0_e32 v57, v57
  0d54: s_or_b32 s3, s3, vcc_lo
  0d58: v_mul_legacy_f32_e64 v67, 0x3d042108, v57 clamp      ; 0x3d042108=0.03225806f
  0d64: v_bfe_u32 v57, v76, 11, 5
  0d6c: v_cmp_lt_f32_e32 vcc_lo, 0, v67
  0d70: v_cvt_f32_ubyte0_e32 v57, v57
  0d74: s_or_b32 s3, s3, vcc_lo
  0d78: v_mul_legacy_f32_e64 v73, 0x3d042108, v57 clamp      ; 0x3d042108=0.03225806f
  0d84: v_bfe_u32 v57, v77, 11, 5
  0d8c: v_cvt_f32_ubyte0_e32 v57, v57
  0d90: v_mul_legacy_f32_e64 v74, 0x3d042108, v57 clamp      ; 0x3d042108=0.03225806f
  0d9c: v_bfe_u32 v57, v78, 11, 5
  0da4: v_cvt_f32_ubyte0_e32 v57, v57
  0da8: v_mul_legacy_f32_e64 v68, 0x3d042108, v57 clamp      ; 0x3d042108=0.03225806f
  0db4: v_cvt_f32_ubyte0_e32 v57, v72
  0db8: v_mul_legacy_f32_e64 v72, 0x3d042108, v57 clamp      ; 0x3d042108=0.03225806f
  0dc4: s_and_saveexec_b32 s32, s3
  0dc8: s_cbranch_execz 0x110                                ; -> L_120c
  0dcc: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  0dd4: v_add_f32_e64 v57, s69, -1.0
  0ddc: v_add_f32_e64 v75, s68, -1.0
  0de4: v_and_b32_e32 v62, -2, v62
  0de8: v_and_b32_e32 v63, -2, v63
  0dec: v_max_f32_e32 v82, 0x3727c5ac, v5                    ; 0x3727c5ac=1e-05f
  0df4: v_cvt_u32_f32_e32 v57, v57
  0df8: v_cvt_u32_f32_e32 v75, v75
  0dfc: v_add_nc_u32_e32 v80, 2, v62
  0e00: v_add_nc_u32_e32 v81, 2, v63
  0e04: v_mul_legacy_f32_e32 v82, 0x3e000000, v82            ; 0x3e000000=0.125f
  0e0c: v_and_b32_e32 v77, 63, v77
  0e10: v_min_u32_e32 v63, v75, v63
  0e14: v_min_u32_e32 v80, v57, v80
  0e18: v_min_u32_e32 v81, v75, v81
  0e1c: v_min_u32_e32 v57, v57, v62
  0e20: v_and_b32_e32 v76, 63, v76
  0e24: v_cvt_f32_ubyte0_e32 v77, v77
  0e28: v_and_b32_e32 v79, 63, v79
  0e2c: v_and_b32_e32 v78, 63, v78
  0e30: s_waitcnt lgkmcnt(0)
  0e34: image_load v62, [v81,v80], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0e40: image_load v75, [v63,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0e4c: image_load v63, [v63,v80], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0e58: image_load v57, [v81,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0e64: v_nop
  0e68: s_buffer_load_dwordx8 s[16:23], s[64:67], 28
  0e70: v_mul_legacy_f32_e32 v80, 0.5, v58
  0e74: v_mul_legacy_f32_e32 v81, 0.5, v59
  0e78: v_cvt_f32_ubyte0_e32 v76, v76
  0e7c: v_cvt_f32_ubyte0_e32 v79, v79
  0e80: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0e88: v_fract_f32_e32 v80, v80
  0e8c: v_fract_f32_e32 v81, v81
  0e90: v_mul_legacy_f32_e64 v76, 0x3c820821, v76 clamp      ; 0x3c820821=0.01587302f
  0e9c: v_sub_f32_e32 v83, 1.0, v80
  0ea0: v_sub_f32_e32 v84, 1.0, v81
  0ea4: v_mul_legacy_f32_e32 v85, v81, v80
  0ea8: v_mul_legacy_f32_e32 v81, v83, v81
  0eac: v_mul_legacy_f32_e32 v83, v84, v83
  0eb0: v_mul_legacy_f32_e32 v80, v84, v80
  0eb4: s_waitcnt lgkmcnt(0)
  0eb8: s_buffer_load_dwordx2 s[24:25], s[4:7], 0x1e4
  0ec0: s_waitcnt vmcnt(3)
  0ec4: v_fma_f32 v62, v61, v62, s22
  0ecc: s_waitcnt vmcnt(2)
  0ed0: v_fma_f32 v75, v61, v75, s22
  0ed8: s_waitcnt vmcnt(1)
  0edc: v_fma_f32 v63, v61, v63, s22
  0ee4: s_waitcnt vmcnt(0)
  0ee8: v_fma_f32 v57, v61, v57, s22
  0ef0: v_rcp_f32_e32 v62, v62
  0ef4: v_rcp_f32_e32 v75, v75
  0ef8: v_rcp_f32_e32 v63, v63
  0efc: v_fma_f32 v62, v60, v62, -v5
  0f04: v_rcp_f32_e32 v57, v57
  0f08: v_cmp_lt_f32_e64 s3, |v62|, v82
  0f10: v_fma_f32 v75, v60, v75, -v5
  0f18: v_fma_f32 v63, v60, v63, -v5
  0f20: v_cndmask_b32_e64 v62, 0, 1.0, s3
  0f28: v_cmp_lt_f32_e64 s3, |v75|, v82
  0f30: v_fma_f32 v57, v60, v57, -v5
  0f38: v_cndmask_b32_e64 v75, 0, 1.0, s3
  0f40: v_cmp_lt_f32_e64 s3, |v63|, v82
  0f48: v_mul_legacy_f32_e32 v75, v83, v75
  0f4c: v_cndmask_b32_e64 v63, 0, 1.0, s3
  0f54: v_cmp_lt_f32_e64 s3, |v57|, v82
  0f5c: v_mul_legacy_f32_e32 v82, v85, v62
  0f60: v_mul_legacy_f32_e64 v62, 0x3c820821, v77 clamp      ; 0x3c820821=0.01587302f
  0f6c: v_mul_legacy_f32_e32 v77, v81, v63
  0f70: v_cndmask_b32_e64 v57, 0, 1.0, s3
  0f78: v_fma_f32 v63, v81, v63, v82
  0f80: v_mul_legacy_f32_e32 v83, v62, v82
  0f84: v_cvt_f32_ubyte0_e32 v62, v78
  0f88: v_mul_legacy_f32_e64 v78, 0x3c820821, v79 clamp      ; 0x3c820821=0.01587302f
  0f94: v_fma_f32 v81, v80, v57, v75
  0f9c: v_mul_legacy_f32_e32 v57, v80, v57
  0fa0: v_fmac_f32_e32 v83, v76, v77
  0fa4: v_mul_legacy_f32_e64 v62, 0x3c820821, v62 clamp      ; 0x3c820821=0.01587302f
  0fb0: v_mul_legacy_f32_e32 v70, v70, v82
  0fb4: v_add_f32_e32 v63, v63, v81
  0fb8: v_mul_legacy_f32_e32 v74, v74, v82
  0fbc: v_fmac_f32_e32 v83, v78, v75
  0fc0: s_mov_b32 s3, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  0fc8: v_fmac_f32_e32 v70, v71, v77
  0fcc: v_rcp_f32_e32 v63, v63
  0fd0: v_fmac_f32_e32 v74, v73, v77
  0fd4: v_fmac_f32_e32 v83, v62, v57
  0fd8: v_fmac_f32_e32 v70, v67, v75
  0fdc: v_fmac_f32_e32 v74, v72, v75
  0fe0: v_fmac_f32_e32 v70, v66, v57
  0fe4: v_mul_legacy_f32_e64 v62, v83, v63 clamp
  0fec: v_fmac_f32_e32 v74, v68, v57
  0ff0: v_mad_legacy_f32 v66, -v83, v63, 1.0 clamp
  0ff8: v_mul_legacy_f32_e64 v57, v70, v63 clamp
  1000: v_add_f32_e32 v76, 0x3e4ccccd, v62                   ; 0x3e4ccccd=0.2f
  1008: v_mul_legacy_f32_e64 v63, v74, v63 clamp
  1010: v_mul_legacy_f32_e32 v57, s12, v57
  1014: v_mul_legacy_f32_e32 v76, v76, v76
  1018: v_mul_legacy_f32_e32 v63, v66, v63
  101c: v_rcp_f32_e32 v71, v76
  1020: v_fma_f32 v67, v71, s3, 0xbcea4a8c                   ; 0xbcea4a8c=-0.0286f
  102c: v_sub_f32_e32 v67, v67, v66
  1030: s_waitcnt lgkmcnt(0)
  1034: v_fma_f32 v67, s25, v67, v66
  103c: v_mul_legacy_f32_e32 v75, v57, v67
  1040: v_mul_legacy_f32_e32 v57, s13, v63
  1044: v_cmp_lt_f32_e32 vcc_lo, 0, v75
  1048: v_cmp_lt_f32_e64 s3, 0, v57
  1050: s_or_b32 s3, vcc_lo, s3
  1054: s_and_saveexec_b32 s33, s3
  1058: s_cbranch_execz 0x6b                                 ; -> L_1208
  105c: s_load_dwordx4 s[4:7], s[8:9], 0x300
  1064: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  106c: v_add_f32_e64 v67, |v8|, -0.5 clamp mul:2
  1074: v_fma_f32 v66, -s24, v62, -0.5
  107c: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1084: s_mov_b32 s29, 0xc00000
  108c: s_mov_b32 s28, 0
  1090: s_mov_b32 s31, 0
  1094: v_exp_f32_e32 v66, v66
  1098: v_mul_legacy_f32_e32 v66, v66, v65
  109c: s_waitcnt lgkmcnt(0)
  10a0: s_buffer_load_dword s25, s[4:7], 0x5f0
  10a8: s_buffer_load_dword s3, s[4:7], 0x608
  10b0: s_waitcnt lgkmcnt(0)
  10b4: s_and_b32 s4, s25, 63
  10b8: v_cvt_f32_ubyte0_e32 v63, s4
  10bc: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  10c4: v_mul_legacy_f32_e32 v63, 0x40b2d2d8, v63            ; 0x40b2d2d8=5.588238f
  10cc: v_add_f32_e32 v59, v63, v59
  10d0: v_add_f32_e32 v58, v63, v58
  10d4: v_add_f32_e64 v63, |v9|, -0.5 clamp mul:2
  10dc: v_mul_legacy_f32_e32 v59, 0x3bbf4590, v59            ; 0x3bbf4590=0.00583715f
  10e4: v_fmac_f32_e32 v59, 0x3d897143, v58                  ; 0x3d897143=0.06711056f
  10ec: v_add_f32_e64 v58, |v10|, -0.5 clamp mul:2
  10f4: s_waitcnt lgkmcnt(0)
  10f8: s_buffer_load_dword s34, s[4:7], 0x75c
  1100: s_buffer_load_dwordx4 s[24:27], s[4:7], 0x764
  1108: v_fract_f32_e32 v59, v59
  110c: v_add_f32_e32 v58, v63, v58
  1110: v_mul_legacy_f32_e32 v59, 0x4253ee82, v59            ; 0x4253ee82=52.98292f
  1118: v_add_f32_e32 v67, v58, v67
  111c: v_fract_f32_e32 v59, v59
  1120: v_mul_legacy_f32_e32 v59, v67, v59
  1124: v_mul_legacy_f32_e64 v67, 0x3cc391d1, s3             ; 0x3cc391d1=0.02387324f
  1130: v_cmp_lt_f32_e64 s3, v59, v58
  1138: v_cmp_lt_f32_e32 vcc_lo, v59, v63
  113c: s_or_b32 s3, vcc_lo, s3
  1140: v_cndmask_b32_e64 v63, v64, v66, s3
  1148: v_cndmask_b32_e32 v64, v11, v64, vcc_lo
  114c: s_buffer_load_dword s3, s[4:7], 0xacc
  1154: s_waitcnt lgkmcnt(0)
  1158: v_fma_f32 v58, s24, v63, v67
  1160: v_mul_legacy_f32_e32 v59, s24, v64
  1164: v_fma_f32 v66, s24, v64, 0.5
  116c: v_fma_f32 v68, s24, v63, 0.5
  1174: v_fma_f32 v64, s24, v64, v67
  117c: v_mul_legacy_f32_e32 v58, 0x3d99999a, v58            ; 0x3d99999a=0.075f
  1184: v_mul_legacy_f32_e32 v59, 0x3d99999a, v59            ; 0x3d99999a=0.075f
  118c: v_subrev_f32_e32 v66, v67, v66
  1190: image_sample_lz v[58:59], [v59,v58], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  119c: v_nop
  11a0: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  11a8: v_mul_legacy_f32_e32 v62, s3, v62
  11ac: v_fma_f32 v62, v62, s26, 1.0
  11b4: v_log_f32_e32 v62, v62
  11b8: v_max_f32_e32 v62, 0, v62
  11bc: s_waitcnt vmcnt(0)
  11c0: v_fma_f32 v63, s24, v63, v59
  11c8: v_add_f32_e32 v64, v64, v58
  11cc: v_sub_f32_e32 v59, v68, v59
  11d0: v_sub_f32_e32 v58, v66, v58
  11d4: s_waitcnt lgkmcnt(0)
  11d8: image_sample_l v58, [v58,v59,v62], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  11e4: image_sample_l v59, [v64,v63,v62], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  11f0: s_waitcnt vmcnt(0)
  11f4: v_add_f32_e64 v58, v58, v59 div:2
  11fc: v_mul_legacy_f32_e32 v58, s34, v58
  1200: v_mul_legacy_f32_e32 v57, v58, v57
  1204: v_mul_legacy_f32_e32 v75, v58, v75
L_1208:
  1208: s_mov_b32 exec_lo, s33
L_120c:
  120c: s_andn2_b32 exec_lo, s32, exec_lo
  1210: s_cbranch_execz 0x11d                                ; -> L_1688
  1214: v_cmp_lt_f32_e32 vcc_lo, 0, v74
  1218: v_cmp_lt_f32_e64 s4, 0, v73
  1220: v_mov_b32_e32 v57, 0
  1224: v_cmp_lt_f32_e64 s3, 0, v68
  122c: v_cmp_lt_f32_e64 s5, 0, v72
  1234: s_or_b32 s4, s4, vcc_lo
  1238: v_mov_b32_e32 v75, v57
  123c: s_or_b32 s3, s4, s3
  1240: s_or_b32 s3, s3, s5
  1244: s_and_saveexec_b32 s33, s3
  1248: s_cbranch_execz 0x10f                                ; -> L_1688
  124c: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  1254: v_add_f32_e64 v57, s69, -1.0
  125c: v_add_f32_e64 v75, s68, -1.0
  1264: v_and_b32_e32 v62, -2, v62
  1268: v_and_b32_e32 v63, -2, v63
  126c: v_max_f32_e32 v82, 0x3727c5ac, v5                    ; 0x3727c5ac=1e-05f
  1274: v_cvt_u32_f32_e32 v57, v57
  1278: v_cvt_u32_f32_e32 v75, v75
  127c: v_add_nc_u32_e32 v80, 2, v62
  1280: v_add_nc_u32_e32 v81, 2, v63
  1284: v_mul_legacy_f32_e32 v82, 0x3e000000, v82            ; 0x3e000000=0.125f
  128c: v_and_b32_e32 v77, 63, v77
  1290: v_min_u32_e32 v63, v75, v63
  1294: v_min_u32_e32 v80, v57, v80
  1298: v_min_u32_e32 v81, v75, v81
  129c: v_min_u32_e32 v57, v57, v62
  12a0: v_and_b32_e32 v76, 63, v76
  12a4: v_cvt_f32_ubyte0_e32 v77, v77
  12a8: v_and_b32_e32 v79, 63, v79
  12ac: v_and_b32_e32 v78, 63, v78
  12b0: s_waitcnt lgkmcnt(0)
  12b4: image_load v62, [v81,v80], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  12c0: image_load v75, [v63,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  12cc: image_load v63, [v63,v80], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  12d8: image_load v57, [v81,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  12e4: v_nop
  12e8: s_buffer_load_dwordx8 s[16:23], s[64:67], 28
  12f0: v_mul_legacy_f32_e32 v80, 0.5, v58
  12f4: v_mul_legacy_f32_e32 v81, 0.5, v59
  12f8: v_cvt_f32_ubyte0_e32 v76, v76
  12fc: v_cvt_f32_ubyte0_e32 v79, v79
  1300: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  1308: v_fract_f32_e32 v80, v80
  130c: v_fract_f32_e32 v81, v81
  1310: v_sub_f32_e32 v83, 1.0, v80
  1314: v_mul_legacy_f32_e32 v84, v81, v80
  1318: s_waitcnt lgkmcnt(0)
  131c: s_buffer_load_dwordx2 s[24:25], s[4:7], 0x1e4
  1324: s_waitcnt vmcnt(3)
  1328: v_fma_f32 v62, v61, v62, s22
  1330: s_waitcnt vmcnt(2)
  1334: v_fma_f32 v75, v61, v75, s22
  133c: s_waitcnt vmcnt(1)
  1340: v_fma_f32 v63, v61, v63, s22
  1348: s_waitcnt vmcnt(0)
  134c: v_fma_f32 v57, v61, v57, s22
  1354: v_rcp_f32_e32 v61, v62
  1358: v_sub_f32_e32 v62, 1.0, v81
  135c: v_mul_legacy_f32_e32 v81, v83, v81
  1360: v_rcp_f32_e32 v75, v75
  1364: v_mul_legacy_f32_e32 v80, v62, v80
  1368: v_mul_legacy_f32_e32 v62, v62, v83
  136c: v_rcp_f32_e32 v63, v63
  1370: v_fma_f32 v61, v60, v61, -v5
  1378: v_rcp_f32_e32 v57, v57
  137c: v_fma_f32 v75, v60, v75, -v5
  1384: v_cmp_lt_f32_e64 s3, |v61|, v82
  138c: v_fma_f32 v63, v60, v63, -v5
  1394: v_fma_f32 v57, v60, v57, -v5
  139c: v_cndmask_b32_e64 v60, 0, 1.0, s3
  13a4: v_cmp_lt_f32_e64 s3, |v75|, v82
  13ac: v_mul_legacy_f32_e32 v75, v84, v60
  13b0: v_cndmask_b32_e64 v61, 0, 1.0, s3
  13b8: v_cmp_lt_f32_e64 s3, |v63|, v82
  13c0: v_mul_legacy_f32_e64 v60, 0x3c820821, v77 clamp      ; 0x3c820821=0.01587302f
  13cc: v_mul_legacy_f32_e32 v70, v70, v75
  13d0: v_mul_legacy_f32_e32 v61, v62, v61
  13d4: v_cndmask_b32_e64 v63, 0, 1.0, s3
  13dc: v_cmp_lt_f32_e64 s3, |v57|, v82
  13e4: v_mul_legacy_f32_e64 v62, 0x3c820821, v76 clamp      ; 0x3c820821=0.01587302f
  13f0: v_mul_legacy_f32_e32 v74, v74, v75
  13f4: v_mul_legacy_f32_e32 v76, v81, v63
  13f8: v_cndmask_b32_e64 v57, 0, 1.0, s3
  1400: v_fma_f32 v63, v81, v63, v75
  1408: v_mul_legacy_f32_e32 v81, v60, v75
  140c: v_cvt_f32_ubyte0_e32 v60, v78
  1410: v_mul_legacy_f32_e64 v78, 0x3c820821, v79 clamp      ; 0x3c820821=0.01587302f
  141c: v_fma_f32 v77, v80, v57, v61
  1424: v_mul_legacy_f32_e32 v57, v80, v57
  1428: v_fmac_f32_e32 v81, v62, v76
  142c: v_mul_legacy_f32_e64 v60, 0x3c820821, v60 clamp      ; 0x3c820821=0.01587302f
  1438: v_fmac_f32_e32 v70, v71, v76
  143c: v_add_f32_e32 v63, v63, v77
  1440: v_fmac_f32_e32 v74, v73, v76
  1444: v_fmac_f32_e32 v81, v78, v61
  1448: s_mov_b32 s3, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  1450: v_fmac_f32_e32 v70, v67, v61
  1454: v_rcp_f32_e32 v62, v63
  1458: v_fmac_f32_e32 v74, v72, v61
  145c: v_fmac_f32_e32 v81, v60, v57
  1460: v_fmac_f32_e32 v70, v66, v57
  1464: v_fmac_f32_e32 v74, v68, v57
  1468: v_mul_legacy_f32_e64 v60, v81, v62 clamp
  1470: v_mad_legacy_f32 v61, -v81, v62, 1.0 clamp
  1478: v_mul_legacy_f32_e64 v57, v70, v62 clamp
  1480: v_mul_legacy_f32_e64 v62, v74, v62 clamp
  1488: v_add_f32_e32 v63, 0x3e4ccccd, v60                   ; 0x3e4ccccd=0.2f
  1490: v_mul_legacy_f32_e32 v57, s12, v57
  1494: v_mul_legacy_f32_e32 v63, v63, v63
  1498: v_rcp_f32_e32 v63, v63
  149c: v_fma_f32 v63, v63, s3, 0xbcea4a8c                   ; 0xbcea4a8c=-0.0286f
  14a8: v_sub_f32_e32 v63, v63, v61
  14ac: s_waitcnt lgkmcnt(0)
  14b0: v_fma_f32 v63, s25, v63, v61
  14b8: v_mul_legacy_f32_e32 v61, v61, v62
  14bc: v_mul_legacy_f32_e32 v75, v57, v63
  14c0: v_mul_legacy_f32_e32 v57, s13, v61
  14c4: v_cmp_lt_f32_e32 vcc_lo, 0, v75
  14c8: v_cmp_lt_f32_e64 s3, 0, v57
  14d0: s_or_b32 s3, vcc_lo, s3
  14d4: s_and_saveexec_b32 s12, s3
  14d8: s_cbranch_execz 0x6b                                 ; -> L_1688
  14dc: s_load_dwordx4 s[4:7], s[8:9], 0x300
  14e4: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  14ec: v_add_f32_e64 v63, |v8|, -0.5 clamp mul:2
  14f4: v_fma_f32 v62, -s24, v60, -0.5
  14fc: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1504: s_mov_b32 s29, 0xc00000
  150c: s_mov_b32 s28, 0
  1510: s_mov_b32 s31, 0
  1514: v_exp_f32_e32 v62, v62
  1518: v_mul_legacy_f32_e32 v62, v62, v65
  151c: s_waitcnt lgkmcnt(0)
  1520: s_buffer_load_dword s13, s[4:7], 0x5f0
  1528: s_buffer_load_dword s3, s[4:7], 0x608
  1530: s_waitcnt lgkmcnt(0)
  1534: s_and_b32 s4, s13, 63
  1538: v_cvt_f32_ubyte0_e32 v61, s4
  153c: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  1544: v_mul_legacy_f32_e32 v61, 0x40b2d2d8, v61            ; 0x40b2d2d8=5.588238f
  154c: v_add_f32_e32 v59, v61, v59
  1550: v_add_f32_e32 v58, v61, v58
  1554: v_add_f32_e64 v61, |v9|, -0.5 clamp mul:2
  155c: v_mul_legacy_f32_e32 v59, 0x3bbf4590, v59            ; 0x3bbf4590=0.00583715f
  1564: v_fmac_f32_e32 v59, 0x3d897143, v58                  ; 0x3d897143=0.06711056f
  156c: v_add_f32_e64 v58, |v10|, -0.5 clamp mul:2
  1574: s_waitcnt lgkmcnt(0)
  1578: s_buffer_load_dword s13, s[4:7], 0x75c
  1580: s_buffer_load_dwordx4 s[24:27], s[4:7], 0x764
  1588: v_fract_f32_e32 v59, v59
  158c: v_add_f32_e32 v58, v61, v58
  1590: v_mul_legacy_f32_e32 v59, 0x4253ee82, v59            ; 0x4253ee82=52.98292f
  1598: v_add_f32_e32 v63, v58, v63
  159c: v_fract_f32_e32 v59, v59
  15a0: v_mul_legacy_f32_e32 v59, v63, v59
  15a4: v_mul_legacy_f32_e64 v63, 0x3cc391d1, s3             ; 0x3cc391d1=0.02387324f
  15b0: v_cmp_lt_f32_e64 s3, v59, v58
  15b8: v_cmp_lt_f32_e32 vcc_lo, v59, v61
  15bc: s_or_b32 s3, vcc_lo, s3
  15c0: v_cndmask_b32_e64 v61, v64, v62, s3
  15c8: v_cndmask_b32_e32 v62, v11, v64, vcc_lo
  15cc: s_buffer_load_dword s3, s[4:7], 0xacc
  15d4: s_waitcnt lgkmcnt(0)
  15d8: v_fma_f32 v58, s24, v61, v63
  15e0: v_mul_legacy_f32_e32 v59, s24, v62
  15e4: v_fma_f32 v64, s24, v62, 0.5
  15ec: v_fma_f32 v62, s24, v62, v63
  15f4: v_fma_f32 v66, s24, v61, 0.5
  15fc: v_mul_legacy_f32_e32 v58, 0x3d99999a, v58            ; 0x3d99999a=0.075f
  1604: v_mul_legacy_f32_e32 v59, 0x3d99999a, v59            ; 0x3d99999a=0.075f
  160c: v_subrev_f32_e32 v63, v63, v64
  1610: image_sample_lz v[58:59], [v59,v58], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  161c: v_nop
  1620: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  1628: v_mul_legacy_f32_e32 v60, s3, v60
  162c: v_fma_f32 v60, v60, s26, 1.0
  1634: v_log_f32_e32 v60, v60
  1638: v_max_f32_e32 v60, 0, v60
  163c: s_waitcnt vmcnt(0)
  1640: v_fma_f32 v61, s24, v61, v59
  1648: v_add_f32_e32 v62, v62, v58
  164c: v_sub_f32_e32 v59, v66, v59
  1650: v_sub_f32_e32 v58, v63, v58
  1654: s_waitcnt lgkmcnt(0)
  1658: image_sample_l v58, [v58,v59,v60], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1664: image_sample_l v59, [v62,v61,v60], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1670: s_waitcnt vmcnt(0)
  1674: v_add_f32_e64 v58, v58, v59 div:2
  167c: v_mul_legacy_f32_e32 v58, s13, v58
  1680: v_mul_legacy_f32_e32 v57, v58, v57
  1684: v_mul_legacy_f32_e32 v75, v58, v75
L_1688:
  1688: s_mov_b32 exec_lo, s32
L_168c:
  168c: v_mov_b32_e32 v61, 0
  1690: s_mov_b32 s3, exec_lo
  1694: v_mov_b32_e32 v62, v61
  1698: v_mov_b32_e32 v63, v61
  169c: v_cmpx_lt_f32_e32 0, v75
  16a0: s_cbranch_execz 65                                   ; -> L_17a8
  16a4: v_mul_legacy_f32_e32 v58, 0x3903126f, v65            ; 0x3903126f=0.000125f
  16ac: s_load_dwordx4 s[24:27], s[8:9], 0x3a0
  16b4: s_load_dwordx8 s[16:23], s[8:9], 0x1320
  16bc: s_movk_i32 s40, 0x92
  16c0: s_mov_b32 s41, 0xc00000
  16c8: v_log_f32_e32 v58, v58
  16cc: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  16d4: s_mov_b32 s43, 0
  16d8: s_load_dwordx4 s[4:7], s[10:11], null
  16e0: v_mul_legacy_f32_e32 v61, 0x3ea2f983, v75            ; 0x3ea2f983=0.3183099f
  16e8: v_mul_legacy_f32_e32 v58, 0x3e800000, v58            ; 0x3e800000=0.25f
  16f0: v_exp_f32_e32 v58, v58
  16f4: s_waitcnt lgkmcnt(0)
  16f8: s_buffer_load_dwordx4 s[28:31], s[4:7], 0x110
  1700: s_buffer_load_dwordx4 s[4:7], s[4:7], 0x12c
  1708: image_sample_lz v[58:60], v58, s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_1D
  1710: s_waitcnt lgkmcnt(0)
  1714: s_buffer_load_dword s7, s[24:27], 84
  171c: v_add_f32_e64 v62, s30, s30
  1724: v_mul_legacy_f32_e64 v63, -s29, v10
  172c: s_waitcnt lgkmcnt(0)
  1730: v_mul_legacy_f32_e64 v64, s7, s4
  1738: v_mul_legacy_f32_e64 v65, s7, s5
  1740: v_sub_f32_e32 v62, s30, v62
  1744: v_fmac_f32_e64 v63, -s28, v9
  174c: v_mul_legacy_f32_e64 v66, s7, s6
  1754: v_sub_f32_e32 v67, 0, v62
  1758: v_fmac_f32_e64 v63, -v62, v8 clamp
  1760: v_sub_f32_e64 v62, 1.0, |v67|
  1768: v_mul_legacy_f32_e32 v61, v61, v63
  176c: v_mul_legacy_f32_e32 v63, v62, v62
  1770: v_mul_legacy_f32_e32 v62, 0x3f7ae148, v62            ; 0x3f7ae148=0.98f
  1778: v_mul_legacy_f32_e32 v63, v63, v63
  177c: v_mul_legacy_f32_e32 v62, v62, v63
  1780: v_add_f32_e32 v62, 0x3ca3d70a, v62                   ; 0x3ca3d70a=0.02f
  1788: v_mul_legacy_f32_e32 v61, v62, v61
  178c: s_waitcnt vmcnt(0)
  1790: v_mul_legacy_f32_e32 v58, v64, v58
  1794: v_mul_legacy_f32_e32 v59, v65, v59
  1798: v_mul_legacy_f32_e32 v60, v66, v60
  179c: v_mul_legacy_f32_e32 v63, v58, v61
  17a0: v_mul_legacy_f32_e32 v62, v59, v61
  17a4: v_mul_legacy_f32_e32 v61, v60, v61
L_17a8:
  17a8: s_mov_b32 exec_lo, s3
  17ac: s_load_dwordx8 s[16:23], s[10:11], 0x140
  17b4: v_mul_legacy_f32_e32 v58, 0x3e000000, v16            ; 0x3e000000=0.125f
  17bc: v_mul_legacy_f32_e32 v59, 0x3e000000, v15            ; 0x3e000000=0.125f
  17c4: s_mov_b32 s56, exec_lo
  17c8: v_cvt_u32_f32_e32 v67, v58
  17cc: v_mov_b32_e32 v58, 0
  17d0: v_cvt_u32_f32_e32 v68, v59
  17d4: v_mov_b32_e32 v59, v58
  17d8: v_mov_b32_e32 v60, v58
  17dc: v_mov_b32_e32 v64, v58
  17e0: v_mov_b32_e32 v65, v58
  17e4: v_mov_b32_e32 v66, v58
  17e8: s_waitcnt lgkmcnt(0)
  17ec: image_load v70, [v67,v68,v58], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  17f8: s_waitcnt vmcnt(0)
  17fc: v_cmpx_ne_u32_e32 -1, v70
  1800: s_cbranch_execz 0xc4b                                ; -> L_4930
  1804: v_and_b32_e32 v58, 0xffff, v70
  180c: v_lshrrev_b32_e32 v59, 16, v70
  1810: s_or_saveexec_b32 s4, -1
  1814: v_cndmask_b32_e64 v0, -1, v58, s4
  181c: v_min_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  1824: v_min_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  182c: v_min_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  1834: v_min_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  183c: v_permlanex16_b32 v1, v0, 0, 0
  1844: v_min_u32_e32 v0, v1, v0
  1848: v_readlane_b32 s3, v0, 0
  1850: s_mov_b32 exec_lo, s4
  1854: s_or_saveexec_b32 s4, -1
  1858: v_cndmask_b32_e64 v0, 0, v59, s4
  1860: v_max_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  1868: v_max_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  1870: v_max_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  1878: v_max_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  1880: v_permlanex16_b32 v1, v0, 0, 0
  1888: v_max_u32_e32 v0, v1, v0
  188c: v_readlane_b32 s57, v0, 0
  1894: s_mov_b32 exec_lo, s4
  1898: v_mov_b32_e32 v58, 0
  189c: s_cmp_gt_u32 s3, s57
  18a0: s_cbranch_scc1 0xc1e                                 ; -> L_491c
  18a4: s_load_dwordx4 s[4:7], s[8:9], 0x15e0
  18ac: v_mov_b32_e32 v58, 0
  18b0: v_mov_b32_e32 v73, s3
  18b4: s_mov_b32 s55, 0
  18b8: s_mov_b32 s54, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  18c0: s_mov_b32 s53, 0xc00000
  18c8: v_mov_b32_e32 v59, v58
  18cc: v_mov_b32_e32 v60, v58
  18d0: v_mov_b32_e32 v64, v58
  18d4: v_mov_b32_e32 v65, v58
  18d8: v_mov_b32_e32 v66, v58
  18dc: s_movk_i32 s52, 0x92
  18e0: s_waitcnt lgkmcnt(0)
  18e4: buffer_load_dwordx4 v[69:72], v69, s[4:7], 0 idxen
  18ec: s_branch 2                                           ; -> L_18f8
L_18f0:
  18f0: v_mov_b32_e32 v73, s58
  18f4: s_nop 0
L_18f8:
  18f8: s_load_dwordx8 s[16:23], s[10:11], 0x140
  1900: v_readfirstlane_b32 s59, v73
  1904: s_add_i32 s58, s59, 1
  1908: v_mov_b32_e32 v73, s58
  190c: s_waitcnt lgkmcnt(0)
  1910: image_load v73, [v67,v68,v73], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  191c: s_or_saveexec_b32 s3, -1
  1920: s_waitcnt vmcnt(0)
  1924: v_cndmask_b32_e64 v0, 0, v73, s3
  192c: v_or_b32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  1934: v_or_b32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  193c: v_or_b32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  1944: v_or_b32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  194c: v_permlanex16_b32 v1, v0, 0, 0
  1954: v_or_b32_e32 v0, v1, v0
  1958: v_readlane_b32 s4, v0, 0
  1960: s_mov_b32 exec_lo, s3
  1964: s_cmp_eq_u32 s4, 0
  1968: s_cbranch_scc1 0xbe9                                 ; -> L_4910
  196c: s_nop 0
  1970: v_mov_b32_e32 v74, s4
  1974: s_branch 2                                           ; -> L_1980
L_1978:
  1978: v_mov_b32_e32 v74, s3
  197c: s_nop 0
L_1980:
  1980: v_readfirstlane_b32 s60, v74
  1984: s_mov_b32 s62, exec_lo
  1988: s_ff1_i32_b32 s78, s60
  198c: s_and_b32 s3, s78, 31
  1990: s_lshl_b32 s61, 1, s3
  1994: v_and_b32_e32 v74, s61, v73
  1998: v_cmpx_ne_u32_e32 0, v74
  199c: s_cbranch_execz 0xbd8                                ; -> L_4900
  19a0: s_load_dwordx4 s[32:35], s[8:9], 0x360
  19a8: s_lshl_b32 s3, s59, 5
  19ac: v_mov_b32_e32 v96, v55
  19b0: s_add_i32 s78, s78, s3
  19b4: v_mov_b32_e32 v75, v54
  19b8: s_lshl_b32 s63, s78, 9
  19bc: v_mov_b32_e32 v92, v30
  19c0: s_or_b32 s30, s63, 64
  19c4: s_waitcnt lgkmcnt(0)
  19c8: s_buffer_load_dwordx4 s[4:7], s[32:35], s30
  19d0: s_waitcnt lgkmcnt(0)
  19d4: v_cvt_f32_ubyte3_e32 v74, s7
  19d8: v_mul_legacy_f32_e32 v76, 0x3b808081, v74            ; 0x3b808081=0.003921569f
  19e0: v_mov_b32_e32 v74, v53
  19e4: v_cmp_ge_f32_e64 s3, 0, v76
  19ec: s_and_b32 vcc_lo, exec_lo, s3
  19f0: s_cbranch_vccnz 17                                   ; -> L_1a38
  19f4: s_nop 0
  19f8: v_sub_f32_e32 v74, 1.0, v30
  19fc: v_fma_f32 v92, v76, v74, v30
  1a04: v_mul_legacy_f32_e32 v74, v92, v92
  1a08: v_max_f32_e32 v74, 0x3a83126f, v74                   ; 0x3a83126f=0.001f
  1a10: v_mul_legacy_f32_e32 v75, v74, v74
  1a14: v_fma_f32 v76, -v74, v74, 1.0
  1a1c: v_fmac_f32_e32 v75, v52, v76
  1a20: v_add_f32_e32 v76, 0xbda3d70a, v92                   ; 0xbda3d70a=-0.08f
  1a28: v_sqrt_f32_e32 v75, v75
  1a2c: v_mul_legacy_f32_e64 v96, 0x3f8b2164, v76 clamp      ; 0x3f8b2164=1.086957f
L_1a38:
  1a38: s_load_dwordx4 s[24:27], s[8:9], 0x360
  1a40: s_add_i32 s3, s63, 32
  1a44: s_buffer_load_dwordx8 s[16:23], s[32:35], s63
  1a4c: v_mov_b32_e32 v95, 0
  1a50: s_waitcnt lgkmcnt(0)
  1a54: s_buffer_load_dwordx4 s[48:51], s[24:27], s3
  1a5c: v_cvt_f32_f16_e32 v77, s21
  1a60: v_cvt_f32_f16_sdwa v79, s21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1a68: v_cvt_f32_f16_e32 v80, s22
  1a6c: v_sub_f32_e32 v87, s17, v23
  1a70: s_and_b32 s12, 0x20000, s22
  1a78: v_mul_legacy_f32_e32 v76, v77, v77
  1a7c: v_mul_legacy_f32_e32 v78, v79, v79
  1a80: v_mul_legacy_f32_e32 v86, v80, v80
  1a84: v_lshrrev_b32_e64 v97, 30, s22
  1a8c: v_add_f32_e32 v76, v78, v76
  1a90: v_mul_legacy_f32_e32 v78, v87, v87
  1a94: v_add_f32_e32 v76, v86, v76
  1a98: s_waitcnt lgkmcnt(0)
  1a9c: s_lshr_b32 s3, s48, 16
  1aa0: v_cvt_f32_f16_e32 v81, s48
  1aa4: v_cvt_f32_f16_e32 v82, s3
  1aa8: v_cvt_f32_f16_e32 v83, s49
  1aac: v_rsq_f32_e32 v89, v76
  1ab0: s_lshr_b32 s3, s51, 16
  1ab4: v_mul_legacy_f32_e32 v84, v81, v81
  1ab8: v_mul_legacy_f32_e32 v85, v82, v82
  1abc: v_mul_legacy_f32_e32 v88, v83, v83
  1ac0: v_cvt_f32_f16_e32 v123, s51
  1ac4: v_cvt_f32_f16_e32 v91, s3
  1ac8: s_cmp_eq_u32 s12, 0
  1acc: v_add_f32_e32 v84, v85, v84
  1ad0: v_sub_f32_e32 v85, s16, v22
  1ad4: v_mul_legacy_f32_e32 v125, v77, v89
  1ad8: v_mul_legacy_f32_e32 v124, v79, v89
  1adc: v_mul_legacy_f32_e32 v126, v80, v89
  1ae0: v_add_f32_e32 v86, v88, v84
  1ae4: v_sub_f32_e32 v84, s18, v24
  1ae8: v_fmac_f32_e32 v78, v85, v85
  1aec: v_rsq_f32_e32 v86, v86
  1af0: v_fmac_f32_e32 v78, v84, v84
  1af4: v_and_b32_e32 v88, 3, v7
  1af8: v_readfirstlane_b32 s28, v91
  1afc: s_cselect_b32 s3, exec_lo, 0
  1b00: v_rsq_f32_e32 v90, v78
  1b04: v_cmp_eq_u32_e32 vcc_lo, 1, v88
  1b08: v_mul_legacy_f32_e32 v83, v83, v86
  1b0c: v_mul_legacy_f32_e32 v82, v82, v86
  1b10: v_mul_legacy_f32_e32 v81, v81, v86
  1b14: v_sqrt_f32_e32 v76, v78
  1b18: s_or_b32 s3, vcc_lo, s3
  1b1c: v_readfirstlane_b32 s49, v83
  1b20: v_readfirstlane_b32 s64, v82
  1b24: v_readfirstlane_b32 s51, v81
  1b28: v_mul_legacy_f32_e32 v80, v90, v85
  1b2c: v_mul_legacy_f32_e32 v77, s49, v124
  1b30: v_mul_legacy_f32_e32 v79, s64, v126
  1b34: v_mul_legacy_f32_e32 v83, s64, v125
  1b38: v_mul_legacy_f32_e32 v86, s51, v124
  1b3c: v_mul_legacy_f32_e32 v81, s51, v126
  1b40: v_mul_legacy_f32_e32 v82, s49, v125
  1b44: v_subrev_f32_e32 v79, v79, v77
  1b48: v_mul_legacy_f32_e32 v77, v90, v84
  1b4c: v_subrev_f32_e32 v83, v86, v83
  1b50: v_subrev_f32_e32 v127, v82, v81
  1b54: v_mul_legacy_f32_e32 v81, v90, v87
  1b58: v_readfirstlane_b32 s66, v79
  1b5c: v_readfirstlane_b32 s65, v83
  1b60: s_and_saveexec_b32 s12, s3
  1b64: s_cbranch_execz 0x70                                 ; -> L_1d28
  1b68: s_add_u32 s30, s63, 24
  1b6c: v_mov_b32_e32 v95, 0
  1b70: s_buffer_load_dword s3, s[32:35], s30
  1b78: s_waitcnt lgkmcnt(0)
  1b7c: v_lshrrev_b32_e64 v79, 26, s3
  1b84: v_and_b32_e32 v79, 1, v79
  1b88: v_cmp_eq_u32_e64 s3, 1, v79
  1b90: s_and_b32 s3, vcc_lo, s3
  1b94: s_xor_b32 s3, s3, -1
  1b98: s_and_saveexec_b32 s13, s3
  1b9c: s_cbranch_execz 98                                   ; -> L_1d28
  1ba0: v_mov_b32_e32 v79, 1.0
  1ba4: s_and_b32 vcc_lo, exec_lo, s76
  1ba8: s_cbranch_vccnz 17                                   ; -> L_1bf0
  1bac: s_nop 0
  1bb0: s_add_u32 s30, s63, 24
  1bb4: v_sub_f32_e32 v83, 1.0, v21
  1bb8: s_buffer_load_dword s3, s[32:35], s30
  1bc0: s_waitcnt lgkmcnt(0)
  1bc4: v_lshrrev_b32_e64 v79, 22, s3
  1bcc: v_lshrrev_b32_e64 v82, 23, s3
  1bd4: v_and_b32_e32 v79, 1, v79
  1bd8: v_and_b32_e32 v82, 1, v82
  1bdc: v_cmp_eq_u32_e32 vcc_lo, 1, v79
  1be0: v_cndmask_b32_e32 v79, 1.0, v21, vcc_lo
  1be4: v_cmp_eq_u32_e32 vcc_lo, 1, v82
  1be8: v_cndmask_b32_e32 v79, v79, v83, vcc_lo
  1bec: s_nop 0
L_1bf0:
  1bf0: s_add_u32 s30, s63, 24
  1bf4: s_mov_b32 s3, 0x1000000
  1bfc: s_buffer_load_dword s16, s[32:35], s30
  1c04: v_mul_legacy_f32_e32 v86, v79, v56
  1c08: v_sub_f32_e32 v82, 1.0, v56
  1c0c: s_waitcnt lgkmcnt(0)
  1c10: v_lshrrev_b32_e64 v83, 20, s16
  1c18: s_and_b32 s3, s3, s16
  1c1c: s_cmp_eq_u32 s3, 0
  1c20: v_and_b32_e32 v83, 1, v83
  1c24: s_cselect_b32 vcc_lo, exec_lo, 0
  1c28: v_cmp_eq_u32_e64 s3, 1, v83
  1c30: v_lshrrev_b32_e64 v83, 21, s16
  1c38: v_cndmask_b32_e64 v79, v79, v86, s3
  1c40: v_and_b32_e32 v83, 1, v83
  1c44: v_mul_legacy_f32_e32 v82, v79, v82
  1c48: v_cmp_eq_u32_e64 s3, 1, v83
  1c50: v_cndmask_b32_e64 v95, v79, v82, s3
  1c58: s_cbranch_vccnz 51                                   ; -> L_1d28
  1c5c: s_nop 0
  1c60: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1c68: s_add_i32 s30, s63, 60
  1c6c: v_mov_b32_e32 v79, 1.0
  1c70: s_waitcnt lgkmcnt(0)
  1c74: s_buffer_load_dword s3, s[16:19], s30
  1c7c: s_mov_b32 s16, 0x1000000
  1c84: s_waitcnt lgkmcnt(0)
  1c88: s_cmp_lt_u32 s3, s16
  1c8c: s_cbranch_scc1 26                                    ; -> L_1cf8
  1c90: v_mov_b32_e32 v79, 1.0
  1c94: s_mov_b32 s21, 0
L_1c98:
  1c98: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1ca0: s_lshl_b32 s20, s21, 5
  1ca4: s_add_i32 s21, s21, 1
  1ca8: s_or_b32 s20, s20, 16
  1cac: s_addk_i32 s20, 0x90
  1cb0: s_add_i32 s20, s63, s20
  1cb4: s_waitcnt lgkmcnt(0)
  1cb8: s_buffer_load_dwordx4 s[16:19], s[16:19], s20
  1cc0: s_waitcnt lgkmcnt(0)
  1cc4: v_mul_legacy_f32_e64 v82, -v87, s17
  1ccc: v_fmac_f32_e64 v82, -v85, s16
  1cd4: s_lshr_b32 s16, s3, 24
  1cd8: s_cmp_ge_u32 s21, s16
  1cdc: v_fmac_f32_e64 v82, -v84, s18
  1ce4: v_add_f32_e64 v82, v82, s19 clamp
  1cec: v_mul_legacy_f32_e32 v82, v82, v82
  1cf0: v_mul_legacy_f32_e32 v79, v82, v79
  1cf4: s_cbranch_scc0 -24                                   ; -> L_1c98
L_1cf8:
  1cf8: s_add_u32 s30, s63, 24
  1cfc: v_sub_f32_e32 v83, 1.0, v79
  1d00: s_buffer_load_dword s3, s[32:35], s30
  1d08: s_waitcnt lgkmcnt(0)
  1d0c: v_lshrrev_b32_e64 v82, 27, s3
  1d14: v_and_b32_e32 v82, 1, v82
  1d18: v_cmp_eq_u32_e32 vcc_lo, 1, v82
  1d1c: v_cndmask_b32_e32 v79, v79, v83, vcc_lo
  1d20: v_mul_legacy_f32_e32 v95, v79, v95
  1d24: s_nop 0
L_1d28:
  1d28: s_mov_b32 exec_lo, s12
  1d2c: v_mov_b32_e32 v107, 0
  1d30: s_mov_b32 s48, exec_lo
  1d34: v_mov_b32_e32 v110, v107
  1d38: v_mov_b32_e32 v109, v107
  1d3c: v_mov_b32_e32 v82, v107
  1d40: v_mov_b32_e32 v108, v107
  1d44: v_mov_b32_e32 v98, v107
  1d48: v_mov_b32_e32 v89, v107
  1d4c: v_mov_b32_e32 v99, v107
  1d50: v_mov_b32_e32 v100, v107
  1d54: v_mov_b32_e32 v90, v107
  1d58: v_mov_b32_e32 v79, v107
  1d5c: v_mov_b32_e32 v83, v107
  1d60: v_mov_b32_e32 v88, v107
  1d64: v_mov_b32_e32 v86, v107
  1d68: v_mov_b32_e32 v91, v107
  1d6c: v_mov_b32_e32 v93, v107
  1d70: v_mov_b32_e32 v94, v107
  1d74: v_mov_b32_e32 v101, v107
  1d78: v_mov_b32_e32 v102, v107
  1d7c: v_mov_b32_e32 v103, v107
  1d80: v_mov_b32_e32 v111, v107
  1d84: v_cmpx_lg_f32_e32 0, v95
  1d88: s_cbranch_execz 0x80f                                ; -> L_3dc8
  1d8c: s_nop 0
  1d90: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1d98: s_add_i32 s30, s63, 80
  1da0: s_movk_i32 s12, 0x1ff
  1da4: v_mov_b32_e32 v79, 1.0
  1da8: s_waitcnt lgkmcnt(0)
  1dac: s_buffer_load_dwordx4 s[36:39], s[16:19], s30
  1db4: s_waitcnt lgkmcnt(0)
  1db8: s_and_b32 s3, s37, s12
  1dbc: s_cmp_eq_u32 s3, s12
  1dc0: s_cbranch_scc1 0x8f                                  ; -> L_2000
  1dc4: s_nop 0
  1dc8: s_load_dwordx4 s[24:27], s[8:9], 0x1640
  1dd0: s_load_dwordx4 s[16:19], s[10:11], 96
  1dd8: s_lshl_b32 s30, s3, 3
  1ddc: v_cvt_i32_f32_e32 v82, v15
  1de0: v_cvt_i32_f32_e32 v79, v16
  1de4: s_mov_b32 s3, 0x41700000                             ; 0x41700000=15f
  1dec: s_waitcnt lgkmcnt(0)
  1df0: s_buffer_load_dwordx2 s[12:13], s[16:19], s30
  1df8: s_load_dwordx8 s[16:23], s[8:9], 0xf20
  1e00: s_waitcnt lgkmcnt(0)
  1e04: v_add_nc_u32_e32 v86, s13, v82
  1e08: v_add_nc_u32_e32 v83, s12, v79
  1e0c: s_buffer_load_dword s13, s[24:27], 0x88
  1e14: v_ashrrev_i32_e32 v88, 31, v86
  1e18: v_ashrrev_i32_e32 v89, 31, v83
  1e1c: v_lshrrev_b32_e32 v88, 29, v88
  1e20: v_lshrrev_b32_e32 v89, 29, v89
  1e24: v_add_nc_u32_e32 v86, v86, v88
  1e28: v_add_nc_u32_e32 v83, v83, v89
  1e2c: v_ashrrev_i32_e32 v86, 3, v86
  1e30: v_ashrrev_i32_e32 v83, 3, v83
  1e34: s_waitcnt lgkmcnt(0)
  1e38: s_and_b32 s12, 1, s13
  1e3c: s_cmp_eq_u32 s12, 1
  1e40: image_load v83, [v83,v86], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1e4c: s_cselect_b32 s3, s3, 0x437f0000                     ; 0x437f0000=255f
  1e54: v_rcp_f32_e32 v86, s3
  1e58: s_mov_b32 s3, exec_lo
  1e5c: s_waitcnt vmcnt(0)
  1e60: v_cvt_f32_u32_e32 v88, v83
  1e64: v_mul_legacy_f32_e32 v86, v88, v86
  1e68: v_mov_b32_e32 v88, v86
  1e6c: v_cmpx_lt_u32_e32 0xff, v83
  1e74: s_cbranch_execz 94                                   ; -> L_1ff0
  1e78: s_load_dwordx4 s[16:19], s[8:9], 0x1640
  1e80: s_add_i32 s24, s12, 1
  1e84: v_add_nc_u32_e32 v83, 0xffffff00, v83
  1e8c: v_cvt_f32_ubyte0_e32 v88, s24
  1e90: s_lshl_b32 s13, s13, 2
  1e94: v_and_b32_e32 v82, 7, v82
  1e98: s_and_b32 s13, s13, 4
  1e9c: v_rcp_f32_e32 v88, v88
  1ea0: s_xor_b32 s25, s13, 4
  1ea4: s_xor_b32 s13, s13, 7
  1ea8: s_add_i32 s25, s25, 4
  1eac: v_mul_legacy_f32_e32 v88, 0x4f7ffffe, v88
  1eb4: s_waitcnt lgkmcnt(0)
  1eb8: s_buffer_load_dword s16, s[16:19], 80
  1ec0: s_waitcnt lgkmcnt(0)
  1ec4: v_cvt_f32_u32_e32 v86, s16
  1ec8: s_sub_i32 s18, 0, s16
  1ecc: v_rcp_f32_e32 v86, v86
  1ed0: v_mul_legacy_f32_e32 v86, 0x4f7ffffe, v86
  1ed8: v_cvt_u32_f32_e32 v86, v86
  1edc: v_readfirstlane_b32 s17, v86
  1ee0: v_cvt_u32_f32_e32 v86, v88
  1ee4: s_mul_i32 s18, s18, s17
  1ee8: s_mul_hi_u32 s18, s17, s18
  1eec: s_add_i32 s17, s17, s18
  1ef0: s_not_b32 s18, s12
  1ef4: v_mul_hi_u32 v88, v83, s17
  1efc: v_readfirstlane_b32 s17, v86
  1f00: s_mul_i32 s18, s18, s17
  1f04: v_mul_lo_u32 v86, v88, s16
  1f0c: s_mul_hi_u32 s18, s17, s18
  1f10: v_add_nc_u32_e32 v90, 1, v88
  1f14: s_add_i32 s17, s17, s18
  1f18: s_cmp_eq_u32 s12, 0
  1f1c: v_mul_hi_u32 v89, v79, s17
  1f24: v_sub_nc_u32_e32 v86, v83, v86
  1f28: v_cmp_le_u32_e32 vcc_lo, s16, v86
  1f2c: v_subrev_nc_u32_e32 v93, s16, v86
  1f30: v_mul_lo_u32 v91, v89, s24
  1f38: v_cndmask_b32_e32 v88, v88, v90, vcc_lo
  1f3c: v_cndmask_b32_e32 v86, v86, v93, vcc_lo
  1f40: v_add_nc_u32_e32 v93, 1, v89
  1f44: v_add_nc_u32_e32 v90, 1, v88
  1f48: v_cmp_le_u32_e32 vcc_lo, s16, v86
  1f4c: v_sub_nc_u32_e32 v91, v79, v91
  1f50: v_cndmask_b32_e32 v86, v88, v90, vcc_lo
  1f54: v_cmp_le_u32_e32 vcc_lo, s24, v91
  1f58: v_subrev_nc_u32_e32 v88, s24, v91
  1f5c: v_mul_lo_u32 v90, v86, s16
  1f64: v_cndmask_b32_e32 v89, v89, v93, vcc_lo
  1f68: v_cndmask_b32_e32 v88, v91, v88, vcc_lo
  1f6c: s_load_dwordx8 s[16:23], s[8:9], 0x1220
  1f74: v_lshl_or_b32 v82, v86, 3, v82
  1f7c: v_add_nc_u32_e32 v91, 1, v89
  1f80: v_cmp_le_u32_e32 vcc_lo, s24, v88
  1f84: v_sub_nc_u32_e32 v83, v83, v90
  1f88: v_cndmask_b32_e32 v88, v89, v91, vcc_lo
  1f8c: v_mul_lo_u32 v83, s25, v83
  1f94: v_and_b32_e32 v88, s13, v88
  1f98: v_add_nc_u32_e32 v83, v88, v83
  1f9c: s_waitcnt lgkmcnt(0)
  1fa0: image_load v82, [v83,v82], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1fac: s_cbranch_scc0 6                                     ; -> L_1fc8
  1fb0: s_waitcnt vmcnt(0)
  1fb4: v_cvt_f32_u32_e32 v82, v82
  1fb8: v_mul_legacy_f32_e32 v86, 0x3b808081, v82            ; 0x3b808081=0.003921569f
  1fc0: v_mov_b32_e32 v88, v86
  1fc4: s_branch 10                                          ; -> L_1ff0
L_1fc8:
  1fc8: s_waitcnt vmcnt(0)
  1fcc: v_and_b32_e32 v83, 15, v82
  1fd0: v_bfe_u32 v82, v82, 4, 4
  1fd8: v_cvt_f32_ubyte0_e32 v83, v83
  1fdc: v_cvt_f32_ubyte0_e32 v82, v82
  1fe0: v_mul_legacy_f32_e32 v88, 0x3d888889, v83            ; 0x3d888889=0.06666667f
  1fe8: v_mul_legacy_f32_e32 v86, 0x3d888889, v82            ; 0x3d888889=0.06666667f
L_1ff0:
  1ff0: s_mov_b32 exec_lo, s3
  1ff4: v_and_b32_e32 v79, 1, v79
  1ff8: v_cmp_eq_u32_e32 vcc_lo, 1, v79
  1ffc: v_cndmask_b32_e32 v79, v88, v86, vcc_lo
L_2000:
  2000: s_load_dwordx4 s[16:19], s[8:9], 0x360
  2008: s_add_i32 s30, s63, 96
  2010: v_add_f32_e32 v79, -1.0, v79
  2014: v_mov_b32_e32 v107, 0
  2018: v_mul_legacy_f32_e32 v79, 0x3b808081, v79            ; 0x3b808081=0.003921569f
  2020: v_mov_b32_e32 v111, v107
  2024: v_mov_b32_e32 v110, v107
  2028: v_mov_b32_e32 v109, v107
  202c: v_mov_b32_e32 v108, v107
  2030: v_mov_b32_e32 v98, v107
  2034: v_mov_b32_e32 v89, v107
  2038: v_mov_b32_e32 v99, v107
  203c: v_mov_b32_e32 v100, v107
  2040: v_mov_b32_e32 v90, v107
  2044: v_mov_b32_e32 v83, v107
  2048: v_mov_b32_e32 v88, v107
  204c: v_mov_b32_e32 v86, v107
  2050: s_waitcnt lgkmcnt(0)
  2054: s_buffer_load_dwordx2 s[12:13], s[16:19], s30
  205c: v_mov_b32_e32 v91, v107
  2060: v_mov_b32_e32 v93, v107
  2064: v_mov_b32_e32 v94, v107
  2068: v_mov_b32_e32 v101, v107
  206c: v_mov_b32_e32 v102, v107
  2070: v_mov_b32_e32 v103, v107
  2074: s_waitcnt lgkmcnt(0)
  2078: v_cvt_f32_ubyte3_e32 v82, s12
  207c: s_mov_b32 s12, exec_lo
  2080: v_fma_f32 v79, v79, v82, 1.0
  2088: v_mov_b32_e32 v82, v107
  208c: v_mul_legacy_f32_e32 v95, v79, v95
  2090: v_mov_b32_e32 v79, v107
  2094: v_cmpx_lg_f32_e32 0, v95
  2098: s_cbranch_execz 0x74b                                ; -> L_3dc8
  209c: s_nop 0
  20a0: s_load_dwordx4 s[16:19], s[8:9], 0x360
  20a8: s_add_i32 s30, s63, 48
  20ac: s_mov_b32 s20, 0xffffff
  20b4: s_lshr_b32 s3, s36, 16
  20b8: v_mul_legacy_f32_e32 v93, v124, v87
  20bc: v_cvt_f32_f16_e32 v83, s3
  20c0: v_cvt_f32_f16_e32 v121, s36
  20c4: v_mov_b32_e32 v107, v123
  20c8: v_cmp_ne_u32_e32 vcc_lo, 1, v97
  20cc: v_fmac_f32_e32 v93, v125, v85
  20d0: v_readfirstlane_b32 s29, v83
  20d4: v_mul_legacy_f32_e32 v117, v123, v123
  20d8: v_fmac_f32_e32 v93, v126, v84
  20dc: s_waitcnt lgkmcnt(0)
  20e0: s_buffer_load_dwordx4 s[40:43], s[16:19], s30
  20e8: s_waitcnt lgkmcnt(0)
  20ec: s_and_b32 s74, s40, s20
  20f0: s_cmp_lg_u32 s74, 0
  20f4: s_cselect_b32 s72, exec_lo, 0
  20f8: s_and_b32 s73, s7, s20
  20fc: s_cmp_lg_u32 s73, 0
  2100: s_cselect_b32 s7, exec_lo, 0
  2104: s_or_b32 s22, 18, 0x40000
  210c: s_add_u32 s20, s63, 16
  2110: s_add_i32 s21, s63, 0x70
  2118: s_buffer_load_dword s20, s[32:35], s20
  2120: s_buffer_load_dwordx4 s[44:47], s[16:19], s21
  2128: s_waitcnt lgkmcnt(0)
  212c: s_bfe_u32 s17, s20, s22
  2130: s_lshr_b32 s3, s45, 16
  2134: s_lshr_b32 s16, s46, 16
  2138: v_cvt_f32_f16_e32 v86, s3
  213c: v_cvt_f32_f16_e32 v82, s46
  2140: v_cvt_f32_f16_e32 v79, s45
  2144: v_cvt_f32_f16_e32 v88, s16
  2148: v_cmp_eq_u32_e64 s3, 1, v97
  2150: v_readfirstlane_b32 s47, v86
  2154: v_readfirstlane_b32 s36, v82
  2158: v_readfirstlane_b32 s46, v79
  215c: v_readfirstlane_b32 s45, v88
  2160: v_cvt_f32_ubyte0_e32 v122, s17
  2164: s_cbranch_vccnz 18                                   ; -> L_21b0
  2168: s_load_dwordx4 s[16:19], s[8:9], 0x300
  2170: s_waitcnt lgkmcnt(0)
  2174: s_buffer_load_dword s16, s[16:19], 0x7fc
  217c: s_waitcnt lgkmcnt(0)
  2180: s_lshr_b32 s17, s16, 16
  2184: v_cvt_f32_f16_e32 v79, s16
  2188: v_cvt_f32_f16_e32 v82, s17
  218c: v_mul_legacy_f32_e32 v82, v123, v82
  2190: v_add_f32_e32 v82, v79, v82
  2194: v_sqrt_f32_e32 v79, v96
  2198: v_max_f32_e64 v83, v82, v82 clamp
  21a0: v_sub_f32_e32 v82, v96, v79
  21a4: v_fmac_f32_e32 v79, v83, v82
  21a8: v_mov_b32_e32 v96, v79
  21ac: s_nop 0
L_21b0:
  21b0: s_add_u32 s30, s63, 12
  21b4: v_mul_legacy_f32_e32 v103, v10, v81
  21b8: s_buffer_load_dword s16, s[32:35], s30
  21c0: v_mul_f32_e32 v82, v122, v96
  21c4: s_andn2_b32 vcc_lo, exec_lo, s3
  21c8: v_cvt_f32_f16_e32 v120, s43
  21cc: v_fmac_f32_e32 v103, v9, v80
  21d0: v_fmac_f32_e32 v103, v8, v77
  21d4: s_waitcnt lgkmcnt(0)
  21d8: v_cvt_f32_f16_e32 v108, s16
  21dc: s_cbranch_vccnz 0x154                                ; -> L_2730
  21e0: s_buffer_load_dwordx8 s[16:23], s[32:35], s63
  21e8: v_cvt_f32_ubyte3_e32 v79, s4
  21ec: v_sqrt_f32_e64 v88, |v103|
  21f4: s_mov_b32 s40, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  21fc: v_cmp_gt_f32_e32 vcc_lo, 0, v103
  2200: v_fma_f32 v87, -v124, -v93, -v87
  2208: v_mul_legacy_f32_e32 v104, 0x3b808081, v79           ; 0x3b808081=0.003921569f
  2210: v_mul_legacy_f32_e32 v86, v124, v104
  2214: v_mul_legacy_f32_e32 v83, v125, v104
  2218: v_mul_legacy_f32_e32 v79, v126, v104
  221c: v_cndmask_b32_e64 v88, v88, -v88, vcc_lo
  2224: v_mul_legacy_f32_e32 v87, v87, v87
  2228: v_fma_f32 v85, -v125, -v93, -v85
  2230: v_cvt_f32_f16_e32 v100, s39
  2234: v_mul_legacy_f32_e32 v89, v108, v78
  2238: v_fma_f32 v88, v88, 0.5, 0.5
  2240: s_waitcnt lgkmcnt(0)
  2244: v_add_f32_e32 v99, s17, v86
  2248: v_sub_f32_e32 v107, v99, v23
  224c: v_add_f32_e32 v98, s16, v83
  2250: v_add_f32_e32 v94, s18, v79
  2254: v_sub_f32_e32 v102, v98, v22
  2258: v_mul_legacy_f32_e32 v79, v107, v107
  225c: v_sub_f32_e32 v92, v94, v24
  2260: s_load_dwordx4 s[16:19], s[8:9], 0x140
  2268: s_load_dwordx8 s[24:31], s[8:9], 0xc80
  2270: v_fmac_f32_e32 v79, v102, v102
  2274: v_fma_f32 v84, -v126, -v93, -v84
  227c: v_fmac_f32_e32 v87, v85, v85
  2280: v_fma_f32 v89, -v89, v89, 1.0 clamp
  2288: v_fmac_f32_e32 v79, v92, v92
  228c: v_cvt_f32_f16_e32 v91, s5
  2290: v_fmac_f32_e32 v87, v84, v84
  2294: v_mul_legacy_f32_e32 v89, v89, v89
  2298: v_add_f32_e32 v83, v117, v79
  229c: v_rsq_f32_e32 v79, v79
  22a0: v_sub_f32_e64 v108, -v93, v104
  22a8: v_rcp_f32_e32 v83, v83
  22ac: v_sqrt_f32_e32 v87, v87
  22b0: v_mul_legacy_f32_e32 v86, v117, v83
  22b4: v_rsq_f32_e32 v83, v86
  22b8: v_fma_f32 v83, v83, s40, 0xbc257eb5 clamp            ; 0xbc257eb5=-0.01010101f
  22c4: v_sqrt_f32_e32 v83, v83
  22c8: s_waitcnt lgkmcnt(0)
  22cc: image_sample_lz v[96:97], [v88,v83], s[24:31], s[52:55] dmask:0x3 dim:SQ_RSRC_IMG_2D
  22d8: v_nop
  22dc: s_lshl_b32 s25, s78, 3
  22e0: s_lshr_b32 s24, s39, 16
  22e4: s_buffer_load_dword s16, s[16:19], s25
  22ec: v_cvt_f32_f16_e32 v90, s24
  22f0: v_sub_f32_e64 v90, -v93, v90
  22f8: v_mul_legacy_f32_e32 v88, v124, v81
  22fc: s_lshr_b32 s17, s5, 16
  2300: v_cvt_f32_f16_e32 v103, s17
  2304: v_max_f32_e32 v83, 0, v90
  2308: v_fma_f32 v85, v125, -v80, -v88
  2310: v_cvt_f32_f16_e32 v90, s23
  2314: v_subrev_f32_e32 v101, v103, v91
  2318: v_mul_legacy_f32_e64 v83, v83, v100 clamp
  2320: v_fmac_f32_e64 v85, -v126, v77 clamp
  2328: v_cvt_f32_f16_sdwa v91, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  2330: v_mul_legacy_f32_e32 v84, v83, v83
  2334: s_waitcnt lgkmcnt(0)
  2338: v_cmp_le_f32_e64 vcc_lo, -v93, s16
  2340: v_fma_f32 v85, v85, v90, v91 clamp
  2348: v_fma_f32 v83, v83, -2.0, 0x40400000                 ; 0x40400000=3f
  2354: v_mul_legacy_f32_e32 v84, v101, v84
  2358: v_fma_f32 v90, v120, v78, s42 clamp
  2360: v_cndmask_b32_e64 v88, 0, 1.0, vcc_lo
  2368: v_fma_f32 v91, -v85, v85, 0x40400000                 ; 0x40400000=3f
  2374: v_subrev_f32_e32 v93, v94, v24
  2378: v_fma_f32 v83, v84, v83, v103
  2380: v_mul_legacy_f32_e32 v84, v85, v85
  2384: v_mul_legacy_f32_e32 v88, v88, v95
  2388: v_fmac_f32_e64 v91, -v85, v85
  2390: v_subrev_f32_e32 v103, v99, v23
  2394: v_mul_legacy_f32_e64 v83, v83, v87 clamp
  239c: v_mul_legacy_f32_e32 v84, v84, v84
  23a0: v_mul_legacy_f32_e32 v88, v89, v88
  23a4: v_fma_f32 v89, v85, -v85, v85
  23ac: v_subrev_f32_e32 v95, v98, v22
  23b0: v_mul_legacy_f32_e32 v87, v88, v90
  23b4: v_fmac_f32_e32 v89, v84, v91
  23b8: v_fma_f32 v84, v83, -2.0, 0x40400000                 ; 0x40400000=3f
  23c4: v_mul_legacy_f32_e32 v83, v83, v83
  23c8: v_mov_b32_e32 v88, v80
  23cc: v_mul_legacy_f32_e32 v85, v87, v85
  23d0: v_mul_legacy_f32_e32 v87, v107, v79
  23d4: v_fma_f32 v83, -v83, v84, 1.0
  23dc: v_mul_legacy_f32_e32 v84, v85, v89
  23e0: v_mov_b32_e32 v89, v81
  23e4: v_mul_legacy_f32_e32 v85, v102, v79
  23e8: v_mul_legacy_f32_e32 v83, v84, v83
  23ec: v_mul_legacy_f32_e32 v84, s38, v86
  23f0: v_mov_b32_e32 v86, v77
  23f4: v_mul_legacy_f32_e32 v90, v84, v83
  23f8: v_mul_legacy_f32_e32 v84, v92, v79
  23fc: s_waitcnt vmcnt(0)
  2400: v_mul_legacy_f32_e32 v91, v90, v97
  2404: v_mul_legacy_f32_e32 v79, v90, v96
  2408: s_and_saveexec_b32 s3, s0
  240c: s_cbranch_execz 52                                   ; -> L_24e0
  2410: v_mul_legacy_f32_e32 v86, v124, v37
  2414: s_mov_b32 s5, 0x3f8ccccd                             ; 0x3f8ccccd=1.1f
  241c: v_fmac_f32_e32 v86, v125, v38
  2420: v_fmac_f32_e32 v86, v126, v40
  2424: v_fma_f32 v86, v86, s5, 0x3e4ccccd clamp             ; 0x3e4ccccd=0.2f
  2430: s_mov_b32 s5, exec_lo
  2434: v_add_f32_e32 v86, 0x3a83126f, v86                   ; 0x3a83126f=0.001f
  243c: v_fma_f32 v89, v124, -v86, v37
  2444: v_fma_f32 v88, v125, -v86, v38
  244c: v_fma_f32 v86, v126, -v86, v40
  2454: v_mul_legacy_f32_e32 v94, v124, v89
  2458: v_fmac_f32_e32 v94, v125, v88
  245c: v_fmac_f32_e32 v94, v126, v86
  2460: v_rcp_f32_e32 v94, v94
  2464: v_mul_legacy_f32_e32 v94, v108, v94
  2468: v_fma_f32 v89, v89, v94, v103
  2470: v_fma_f32 v88, v88, v94, v95
  2478: v_fma_f32 v86, v86, v94, v93
  2480: v_mul_legacy_f32_e32 v94, v89, v89
  2484: v_fmac_f32_e32 v94, v88, v88
  2488: v_fmac_f32_e32 v94, v86, v86
  248c: v_rsq_f32_e32 v94, v94
  2490: v_mul_legacy_f32_e64 v97, v123, v94 clamp
  2498: v_fma_f32 v96, v89, v97, v107
  24a0: v_fma_f32 v94, v88, v97, v102
  24a8: v_fma_f32 v97, v86, v97, v92
  24b0: v_mov_b32_e32 v86, v77
  24b4: v_mov_b32_e32 v89, v81
  24b8: v_mul_legacy_f32_e32 v98, v96, v96
  24bc: v_mov_b32_e32 v88, v80
  24c0: v_fmac_f32_e32 v98, v94, v94
  24c4: v_fmac_f32_e32 v98, v97, v97
  24c8: v_cmpx_lt_f32_e32 0x38d1b717, v98                    ; 0x38d1b717=0.0001f
  24d0: v_rsq_f32_e32 v86, v98
  24d4: v_mul_legacy_f32_e32 v88, v86, v94
  24d8: v_mul_legacy_f32_e32 v89, v86, v96
  24dc: v_mul_legacy_f32_e32 v86, v86, v97
L_24e0:
  24e0: s_mov_b32 exec_lo, s3
  24e4: v_mul_legacy_f32_e32 v94, v124, v26
  24e8: v_mul_legacy_f32_e32 v98, v124, v107
  24ec: v_mov_b32_e32 v101, 1.0
  24f0: s_andn2_b32 vcc_lo, exec_lo, s72
  24f4: v_fmac_f32_e32 v94, v125, v14
  24f8: v_fmac_f32_e32 v98, v125, v102
  24fc: v_mov_b32_e32 v100, v101
  2500: v_fmac_f32_e64 v94, v25, v126 clamp
  2508: v_fmac_f32_e32 v98, v126, v92
  250c: v_add_f32_e32 v94, 0x3a83126f, v94                   ; 0x3a83126f=0.001f
  2514: v_fma_f32 v97, v124, -v94, v26
  251c: v_fma_f32 v96, v125, -v94, v14
  2524: v_fma_f32 v94, v126, -v94, v25
  252c: v_mul_legacy_f32_e32 v99, v124, v97
  2530: v_fmac_f32_e32 v99, v125, v96
  2534: v_fmac_f32_e32 v99, v126, v94
  2538: v_rcp_f32_e32 v99, v99
  253c: v_mul_legacy_f32_e32 v98, v98, v99
  2540: v_fmac_f32_e32 v103, v97, v98
  2544: v_fmac_f32_e32 v93, v94, v98
  2548: v_fmac_f32_e32 v95, v96, v98
  254c: v_mul_legacy_f32_e32 v94, v103, v103
  2550: v_fmac_f32_e32 v94, v95, v95
  2554: v_fmac_f32_e32 v94, v93, v93
  2558: v_rsq_f32_e32 v94, v94
  255c: v_mul_legacy_f32_e64 v94, v123, v94 clamp
  2564: v_fma_f32 v97, v94, v103, v107
  256c: v_fma_f32 v96, v94, v95, v102
  2574: v_fma_f32 v99, v94, v93, v92
  257c: v_mul_legacy_f32_e32 v94, v97, v97
  2580: v_fmac_f32_e32 v94, v96, v96
  2584: v_fmac_f32_e32 v94, v99, v99
  2588: v_add_f32_e32 v94, 0x358637bd, v94                   ; 0x358637bd=1e-06f
  2590: v_rsq_f32_e32 v94, v94
  2594: v_mul_legacy_f32_e32 v98, v97, v94
  2598: v_mul_legacy_f32_e32 v97, v99, v94
  259c: v_mul_legacy_f32_e32 v99, v94, v94
  25a0: v_mul_legacy_f32_e32 v96, v96, v94
  25a4: v_mul_legacy_f32_e32 v83, v99, v83
  25a8: v_mov_b32_e32 v99, v101
  25ac: s_cbranch_vccnz 40                                   ; -> L_2650
  25b0: v_mul_legacy_f32_e32 v99, v124, v81
  25b4: v_mul_legacy_f32_e32 v100, v127, v81
  25b8: v_mul_legacy_f32_e32 v81, s64, v81
  25bc: s_lshr_b32 s3, s50, 16
  25c0: s_lshr_b32 s16, s44, 16
  25c4: v_fmac_f32_e32 v99, v125, v80
  25c8: v_cvt_f32_f16_e32 v106, s3
  25cc: v_fmac_f32_e32 v100, s66, v80
  25d0: v_fmac_f32_e32 v81, s51, v80
  25d4: v_fmac_f32_e32 v99, v126, v77
  25d8: s_lshl_b32 s3, s74, 5
  25dc: v_cvt_f32_f16_e32 v101, s16
  25e0: v_fmac_f32_e32 v100, s65, v77
  25e4: v_fmac_f32_e32 v81, s49, v77
  25e8: v_mul_legacy_f32_e32 v80, v106, v99
  25ec: s_load_dwordx8 s[16:23], s[14:15], s3
  25f4: v_cvt_f32_f16_e32 v105, s50
  25f8: v_mul_legacy_f32_e32 v100, v105, v100
  25fc: v_rcp_f32_e32 v80, v80
  2600: v_mul_legacy_f32_e32 v81, v105, v81
  2604: v_cvt_f32_f16_e32 v104, s44
  2608: v_mul_legacy_f32_e32 v104, 0.5, v104
  260c: v_mul_legacy_f32_e32 v101, 0.5, v101
  2610: s_movk_i32 s24, 0x1b6
  2614: v_mul_legacy_f32_e32 v99, v100, v80
  2618: v_mul_legacy_f32_e32 v80, v81, v80
  261c: s_mov_b32 s25, 0xc00000
  2624: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  262c: s_mov_b32 s27, 0
  2630: v_fma_f32 v81, v104, v99, 0.5
  2638: v_fma_f32 v80, -v101, v80, 0.5
  2640: s_waitcnt lgkmcnt(0)
  2644: image_sample_lz v[99:101], [v81,v80], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_2650:
  2650: v_mov_b32_e32 v106, 1.0
  2654: s_andn2_b32 vcc_lo, exec_lo, s7
  2658: v_mov_b32_e32 v105, v106
  265c: v_mov_b32_e32 v104, v106
  2660: v_mov_b32_e32 v111, v106
  2664: v_mov_b32_e32 v110, v106
  2668: v_mov_b32_e32 v109, v106
  266c: s_cbranch_vccnz 0x4f6                                ; -> L_3a48
  2670: v_mul_legacy_f32_e32 v80, v127, v107
  2674: v_mul_legacy_f32_e32 v81, s64, v107
  2678: s_lshl_b32 s3, s73, 5
  267c: v_add_f32_e32 v104, 1.0, v108
  2680: s_load_dwordx8 s[16:23], s[14:15], s3
  2688: v_fma_f32 v80, -v102, s66, -v80
  2690: v_fma_f32 v81, -v102, s51, -v81
  2698: v_mul_legacy_f32_e64 v105, v108, v121 clamp
  26a0: v_rcp_f32_e32 v102, v104
  26a4: s_movk_i32 s24, 0x92
  26a8: v_fmac_f32_e64 v80, -v92, s65
  26b0: v_fmac_f32_e64 v81, -v92, s49
  26b8: v_mul_legacy_f32_e32 v104, v122, v105
  26bc: s_mov_b32 s25, 0xc00000
  26c4: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  26cc: v_mul_legacy_f32_e32 v80, s46, v80
  26d0: v_mul_legacy_f32_e32 v81, s47, v81
  26d4: s_mov_b32 s27, 0
  26d8: v_fma_f32 v80, v80, v102, s36
  26e0: v_fma_f32 v81, -v81, v102, s45
  26e8: s_waitcnt lgkmcnt(0)
  26ec: image_sample_l v[109:111], [v80,v81,v104], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  26f8: v_mul_legacy_f32_e32 v80, v127, v103
  26fc: v_mul_legacy_f32_e32 v81, s64, v103
  2700: v_fmac_f32_e32 v80, s66, v95
  2704: v_fmac_f32_e32 v81, s51, v95
  2708: v_fmac_f32_e32 v80, s65, v93
  270c: v_fmac_f32_e32 v81, s49, v93
  2710: v_fma_f32 v80, v80, s46, s36
  2718: v_fma_f32 v81, -v81, s47, s45
  2720: image_sample_l v[104:106], [v80,v81,v82], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  272c: s_branch 0x4c6                                       ; -> L_3a48
L_2730:
  2730: v_cmp_ne_u32_e32 vcc_lo, 0, v97
  2734: s_cbranch_vccz 0x174                                 ; -> L_2d08
  2738: v_cmp_ne_u32_e32 vcc_lo, 2, v97
  273c: s_cbranch_vccnz 0x262                                ; -> L_30c8
  2740: s_buffer_load_dwordx4 s[16:19], s[32:35], s63
  2748: v_mul_legacy_f32_e64 v83, s28, 0.5
  2750: v_mul_legacy_f32_e32 v110, s28, v125
  2754: v_mul_legacy_f32_e32 v109, s28, v124
  2758: v_mul_legacy_f32_e32 v85, v124, v83
  275c: v_mul_legacy_f32_e32 v78, v125, v83
  2760: v_mul_legacy_f32_e32 v79, v110, v110
  2764: v_mul_legacy_f32_e32 v84, v109, v109
  2768: v_mul_legacy_f32_e32 v106, s28, v126
  276c: v_mul_legacy_f32_e32 v83, v126, v83
  2770: v_mul_legacy_f32_e32 v86, v106, v106
  2774: v_add_f32_e32 v79, v84, v79
  2778: s_mov_b32 s24, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  2780: s_mov_b32 s27, 0
  2784: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  278c: s_mov_b32 s25, 0xc00000
  2794: v_add_f32_e32 v79, v86, v79
  2798: s_waitcnt lgkmcnt(0)
  279c: v_sub_f32_e32 v91, s17, v85
  27a0: v_sub_f32_e32 v101, s16, v78
  27a4: v_subrev_f32_e32 v78, v91, v23
  27a8: v_sub_f32_e32 v102, s18, v83
  27ac: v_subrev_f32_e32 v83, v101, v22
  27b0: v_mul_legacy_f32_e32 v78, v109, v78
  27b4: v_subrev_f32_e32 v84, v102, v24
  27b8: v_rcp_f32_e32 v79, v79
  27bc: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  27c4: v_sub_f32_e32 v93, v91, v23
  27c8: v_fmac_f32_e32 v78, v110, v83
  27cc: v_mul_legacy_f32_e64 v105, s28, s28
  27d4: v_mul_legacy_f32_e32 v103, v109, v93
  27d8: v_fmac_f32_e32 v78, v106, v84
  27dc: v_mul_legacy_f32_e64 v78, v78, v79 clamp
  27e4: v_fma_f32 v97, v78, v109, v91
  27ec: v_fma_f32 v98, v78, v110, v101
  27f4: v_fma_f32 v96, v78, v106, v102
  27fc: v_sub_f32_e32 v102, v102, v24
  2800: v_sub_f32_e32 v88, v97, v23
  2804: v_sub_f32_e32 v89, v98, v22
  2808: v_sub_f32_e32 v94, v96, v24
  280c: v_mul_legacy_f32_e32 v78, v88, v88
  2810: v_fmac_f32_e32 v78, v89, v89
  2814: v_fmac_f32_e32 v78, v94, v94
  2818: v_rsq_f32_e32 v79, v78
  281c: v_rcp_f32_e32 v83, v78
  2820: v_mul_legacy_f32_e32 v87, v88, v79
  2824: v_mul_legacy_f32_e32 v85, v89, v79
  2828: v_mul_legacy_f32_e32 v84, v94, v79
  282c: v_mul_legacy_f32_e32 v86, v10, v87
  2830: v_mul_legacy_f32_e32 v79, v117, v83
  2834: v_fmac_f32_e32 v86, v9, v85
  2838: v_rsq_f32_e32 v83, v79
  283c: v_mul_legacy_f32_e32 v79, s38, v79
  2840: v_fmac_f32_e32 v86, v8, v84
  2844: v_sqrt_f32_e64 v90, |v86|
  284c: v_fma_f32 v83, v83, s24, 0xbc257eb5 clamp            ; 0xbc257eb5=-0.01010101f
  2858: v_cmp_gt_f32_e32 vcc_lo, 0, v86
  285c: s_movk_i32 s24, 0x92
  2860: v_sqrt_f32_e32 v83, v83
  2864: v_cndmask_b32_e64 v86, v90, -v90, vcc_lo
  286c: v_fma_f32 v86, v86, 0.5, 0.5
  2874: s_waitcnt lgkmcnt(0)
  2878: image_sample_lz v[99:100], [v86,v83], s[16:23], s[24:27] dmask:0x3 dim:SQ_RSRC_IMG_2D
  2884: v_mul_legacy_f32_e32 v83, v108, v78
  2888: v_fma_f32 v86, v78, v120, s42 clamp
  2890: v_fma_f32 v83, -v83, v83, 1.0 clamp
  2898: v_mul_legacy_f32_e32 v83, v83, v83
  289c: v_mul_legacy_f32_e32 v83, v83, v95
  28a0: v_sub_f32_e32 v95, v101, v22
  28a4: v_mul_legacy_f32_e32 v83, v83, v86
  28a8: v_fmac_f32_e32 v103, v110, v95
  28ac: v_mul_legacy_f32_e32 v90, v79, v83
  28b0: v_fmac_f32_e32 v103, v106, v102
  28b4: s_waitcnt vmcnt(0)
  28b8: v_mul_legacy_f32_e32 v91, v90, v100
  28bc: v_mul_legacy_f32_e32 v79, v90, v99
  28c0: s_and_saveexec_b32 s17, s0
  28c4: s_cbranch_execz 54                                   ; -> L_29a0
  28c8: v_mul_legacy_f32_e64 v80, -v37, v109
  28d0: v_mul_legacy_f32_e64 v81, v93, -v37
  28d8: v_fmac_f32_e64 v80, -v38, v110
  28e0: v_fmac_f32_e64 v81, v95, -v38
  28e8: v_fmac_f32_e64 v80, -v40, v106
  28f0: v_fmac_f32_e64 v81, v102, -v40
  28f8: v_fma_f32 v86, -v80, v80, v105
  2900: v_fma_f32 v80, v80, v81, -v103
  2908: v_rcp_f32_e32 v86, v86
  290c: v_mul_legacy_f32_e64 v80, v80, v86 clamp
  2914: v_fma_f32 v81, v109, v80, v93
  291c: v_fma_f32 v86, v110, v80, v95
  2924: v_fma_f32 v100, v106, v80, v102
  292c: v_mul_legacy_f32_e64 v99, -v37, v81
  2934: v_fmac_f32_e64 v99, -v38, v86
  293c: v_fmac_f32_e64 v99, -v40, v100
  2944: v_fma_f32 v80, v99, -v37, -v81
  294c: v_fma_f32 v101, v99, -v38, -v86
  2954: v_fma_f32 v99, v99, -v40, -v100
  295c: v_mul_legacy_f32_e32 v104, v80, v80
  2960: v_fmac_f32_e32 v104, v101, v101
  2964: v_fmac_f32_e32 v104, v99, v99
  2968: v_rsq_f32_e32 v104, v104
  296c: v_mul_legacy_f32_e64 v104, v104, v123 clamp
  2974: v_fmac_f32_e32 v81, v104, v80
  2978: v_fmac_f32_e32 v86, v104, v101
  297c: v_fmac_f32_e32 v100, v104, v99
  2980: v_mov_b32_e32 v104, v105
  2984: v_mul_legacy_f32_e32 v80, v81, v81
  2988: v_fmac_f32_e32 v80, v86, v86
  298c: v_fmac_f32_e32 v80, v100, v100
  2990: v_rsq_f32_e32 v99, v80
  2994: v_mul_legacy_f32_e32 v80, v86, v99
  2998: v_mul_legacy_f32_e32 v81, v81, v99
  299c: v_mul_legacy_f32_e32 v86, v100, v99
L_29a0:
  29a0: s_andn2_b32 exec_lo, s17, exec_lo
  29a4: s_nop 0
  29a8: v_mov_b32_e32 v86, v77
  29ac: v_mov_b32_e32 v104, v105
  29b0: s_mov_b32 exec_lo, s17
  29b4: s_buffer_load_dwordx4 s[16:19], s[32:35], s63
  29bc: v_cvt_f32_ubyte3_e32 v105, s40
  29c0: v_mul_legacy_f32_e32 v105, 0x3b808081, v105          ; 0x3b808081=0.003921569f
  29c8: v_mov_b32_e32 v101, 1.0
  29cc: s_andn2_b32 vcc_lo, exec_lo, s72
  29d0: v_mov_b32_e32 v100, v101
  29d4: v_mov_b32_e32 v99, v101
  29d8: s_waitcnt lgkmcnt(0)
  29dc: v_sub_f32_e32 v97, s17, v97
  29e0: v_sub_f32_e32 v98, s16, v98
  29e4: v_sub_f32_e32 v96, s18, v96
  29e8: v_fmac_f32_e32 v88, v105, v97
  29ec: v_fmac_f32_e32 v89, v105, v98
  29f0: v_fmac_f32_e32 v94, v105, v96
  29f4: v_sub_f32_e32 v97, v84, v25
  29f8: v_mul_legacy_f32_e32 v107, v127, v88
  29fc: v_mul_legacy_f32_e32 v96, s64, v88
  2a00: v_mul_legacy_f32_e32 v112, v124, v88
  2a04: v_mov_b32_e32 v88, v80
  2a08: v_sub_f32_e32 v80, v85, v14
  2a0c: v_fmac_f32_e32 v107, s66, v89
  2a10: v_fmac_f32_e32 v96, s51, v89
  2a14: v_fmac_f32_e32 v112, v125, v89
  2a18: v_mov_b32_e32 v89, v81
  2a1c: v_mul_legacy_f32_e32 v81, v74, v74
  2a20: v_fmac_f32_e32 v107, s65, v94
  2a24: v_fma_f32 v108, -s49, v94, -v96
  2a2c: v_fmac_f32_e32 v112, v126, v94
  2a30: v_sub_f32_e32 v94, v87, v26
  2a34: v_fma_f32 v80, v80, v81, v14
  2a3c: v_fma_f32 v94, v94, v81, v26
  2a44: v_fma_f32 v81, v97, v81, v25
  2a4c: v_mul_legacy_f32_e32 v96, v109, v94
  2a50: v_mul_legacy_f32_e32 v98, v94, v93
  2a54: v_fmac_f32_e32 v96, v110, v80
  2a58: v_fmac_f32_e32 v98, v80, v95
  2a5c: v_fmac_f32_e32 v96, v106, v81
  2a60: v_fmac_f32_e32 v98, v81, v102
  2a64: v_fmac_f32_e64 v104, -v96, v96
  2a6c: v_fma_f32 v96, v96, v98, -v103
  2a74: v_rcp_f32_e32 v97, v104
  2a78: v_mul_legacy_f32_e64 v96, v96, v97 clamp
  2a80: v_fmac_f32_e32 v93, v109, v96
  2a84: v_fmac_f32_e32 v95, v110, v96
  2a88: v_fmac_f32_e32 v102, v106, v96
  2a8c: v_mul_legacy_f32_e32 v97, v93, v94
  2a90: v_fmac_f32_e32 v97, v95, v80
  2a94: v_fmac_f32_e32 v97, v102, v81
  2a98: v_fma_f32 v104, v97, v94, -v93
  2aa0: v_fma_f32 v105, v97, v80, -v95
  2aa8: v_fma_f32 v106, v97, v81, -v102
  2ab0: v_mul_legacy_f32_e32 v94, v104, v104
  2ab4: v_fmac_f32_e32 v94, v105, v105
  2ab8: v_fmac_f32_e32 v94, v106, v106
  2abc: v_add_f32_e32 v80, 0x38d1b717, v94                   ; 0x38d1b717=0.0001f
  2ac4: v_rsq_f32_e32 v80, v80
  2ac8: v_mul_legacy_f32_e64 v109, v80, v123 clamp
  2ad0: v_fma_f32 v81, v109, v104, v93
  2ad8: v_fma_f32 v80, v109, v105, v95
  2ae0: v_fma_f32 v103, v109, v106, v102
  2ae8: v_mul_legacy_f32_e32 v113, v109, v105
  2aec: v_mul_legacy_f32_e32 v114, v109, v104
  2af0: v_mul_legacy_f32_e32 v94, v81, v81
  2af4: v_mul_legacy_f32_e32 v115, v109, v106
  2af8: v_fmac_f32_e32 v94, v80, v80
  2afc: v_fmac_f32_e32 v94, v103, v103
  2b00: v_add_f32_e32 v94, 0x38d1b717, v94                   ; 0x38d1b717=0.0001f
  2b08: v_rsq_f32_e32 v94, v94
  2b0c: v_mul_legacy_f32_e32 v96, v94, v94
  2b10: v_mul_legacy_f32_e32 v98, v81, v94
  2b14: v_mul_legacy_f32_e32 v97, v103, v94
  2b18: v_mul_legacy_f32_e32 v83, v96, v83
  2b1c: v_mul_legacy_f32_e32 v96, v80, v94
  2b20: s_cbranch_vccnz 29                                   ; -> L_2b98
  2b24: s_nop 0
  2b28: s_lshl_b32 s3, s74, 5
  2b2c: v_cubema_f32 v99, v107, v108, v112
  2b34: s_load_dwordx8 s[16:23], s[14:15], s3
  2b3c: v_cubesc_f32 v100, v107, v108, v112
  2b44: v_mov_b32_e32 v101, 0x3fc00000                       ; 0x3fc00000=1.5f
  2b4c: v_cubetc_f32 v104, v107, v108, v112
  2b54: v_rcp_f32_e64 v99, |v99|
  2b5c: v_cubeid_f32 v105, v107, v108, v112
  2b64: s_movk_i32 s24, 0x92
  2b68: s_mov_b32 s25, 0xc00000
  2b70: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2b78: s_mov_b32 s27, 0
  2b7c: v_mad_f32 v100, v100, v99, v101
  2b84: v_mac_f32_e32 v101, v104, v99
  2b88: s_waitcnt lgkmcnt(0)
  2b8c: image_sample_lz v[99:101], [v100,v101,v105], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_2b98:
  2b98: v_mov_b32_e32 v106, 1.0
  2b9c: s_andn2_b32 vcc_lo, exec_lo, s7
  2ba0: v_mov_b32_e32 v105, v106
  2ba4: v_mov_b32_e32 v104, v106
  2ba8: v_mov_b32_e32 v111, v106
  2bac: v_mov_b32_e32 v110, v106
  2bb0: v_mov_b32_e32 v109, v106
  2bb4: s_cbranch_vccnz 0x3a4                                ; -> L_3a48
  2bb8: s_lshl_b32 s3, s73, 5
  2bbc: v_cubesc_f32 v104, v107, v108, v112
  2bc4: v_cubetc_f32 v105, v107, v108, v112
  2bcc: v_cubeid_f32 v106, v107, v108, v112
  2bd4: v_cubema_f32 v107, v107, v108, v112
  2bdc: s_load_dwordx8 s[16:23], s[14:15], s3
  2be4: v_mov_b32_e32 v116, 0x3fc00000                       ; 0x3fc00000=1.5f
  2bec: v_fmac_f32_e64 v81, -v114, v92
  2bf4: s_mov_b32 s24, 0
  2bf8: v_rcp_f32_e64 v107, |v107|
  2c00: s_mov_b32 s25, 0xc00000
  2c08: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2c10: s_mov_b32 s27, 0
  2c14: v_mul_legacy_f32_e32 v108, 0x42200000, v123          ; 0x42200000=40f
  2c1c: v_fmac_f32_e64 v80, -v113, v92
  2c24: v_mul_legacy_f32_e32 v81, v81, v94
  2c28: v_fmac_f32_e64 v103, -v115, v92
  2c30: s_buffer_load_dwordx4 s[28:31], s[32:35], s63
  2c38: v_mad_f32 v104, v104, v107, v116
  2c40: v_mad_f32 v105, v105, v107, v116
  2c48: v_mul_legacy_f32_e32 v80, v80, v94
  2c4c: v_mul_legacy_f32_e32 v92, v103, v94
  2c50: s_waitcnt lgkmcnt(0)
  2c54: image_sample_l v[109:111], [v104,v105,v106,v108], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2c60: v_mul_legacy_f32_e32 v104, v93, v93
  2c64: v_mul_legacy_f32_e32 v93, v81, v93
  2c68: v_fmac_f32_e32 v104, v95, v95
  2c6c: v_fmac_f32_e32 v93, v80, v95
  2c70: v_fmac_f32_e32 v104, v102, v102
  2c74: v_fmac_f32_e32 v93, v92, v102
  2c78: v_subrev_f32_e32 v102, s28, v22
  2c7c: v_sub_f32_e32 v95, v117, v104
  2c80: v_fmac_f32_e32 v95, v93, v93
  2c84: v_sqrt_f32_e32 v95, v95
  2c88: v_sub_f32_e32 v93, v93, v95
  2c8c: v_subrev_f32_e32 v95, s29, v23
  2c90: v_fmac_f32_e32 v102, v93, v80
  2c94: v_fmac_f32_e32 v95, v93, v81
  2c98: v_subrev_f32_e32 v80, s30, v24
  2c9c: v_mul_legacy_f32_e32 v81, v127, v95
  2ca0: v_fmac_f32_e32 v80, v93, v92
  2ca4: v_mul_legacy_f32_e32 v92, s64, v95
  2ca8: v_mul_legacy_f32_e32 v93, v124, v95
  2cac: v_fmac_f32_e32 v81, s66, v102
  2cb0: v_fmac_f32_e32 v92, s51, v102
  2cb4: v_fmac_f32_e32 v93, v125, v102
  2cb8: v_fmac_f32_e32 v81, s65, v80
  2cbc: v_fmac_f32_e32 v92, s49, v80
  2cc0: v_fmac_f32_e32 v93, v126, v80
  2cc4: v_cubema_f32 v102, -v81, v92, -v93
  2ccc: v_cubetc_f32 v80, -v81, v92, -v93
  2cd4: v_cubesc_f32 v95, -v81, v92, -v93
  2cdc: v_cubeid_f32 v81, -v81, v92, -v93
  2ce4: v_rcp_f32_e64 v102, |v102|
  2cec: v_mad_f32 v92, v95, v102, v116
  2cf4: v_mac_f32_e32 v116, v80, v102
  2cf8: image_sample_l v[104:106], [v92,v116,v81,v82], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2d04: s_branch 0x350                                       ; -> L_3a48
L_2d08:
  2d08: v_rcp_f32_e32 v79, v78
  2d0c: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  2d14: s_mov_b32 s3, 0x3c257eb5                             ; 0x3c257eb5=0.01010101f
  2d1c: v_cmp_gt_f32_e32 vcc_lo, 0, v103
  2d20: s_mov_b32 s27, 0
  2d24: v_sqrt_f32_e64 v86, |v103|
  2d2c: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2d34: s_mov_b32 s25, 0xc00000
  2d3c: s_movk_i32 s24, 0x92
  2d40: v_mov_b32_e32 v88, v80
  2d44: v_mul_legacy_f32_e32 v79, v117, v79
  2d48: v_mov_b32_e32 v89, v81
  2d4c: v_rsq_f32_e32 v83, v79
  2d50: v_cndmask_b32_e64 v86, v86, -v86, vcc_lo
  2d58: v_mul_legacy_f32_e32 v79, s38, v79
  2d5c: v_fma_f32 v86, v86, 0.5, 0.5
  2d64: v_fma_f32 v83, v83, s3, 0xbc257eb5 clamp             ; 0xbc257eb5=-0.01010101f
  2d70: v_sqrt_f32_e32 v83, v83
  2d74: s_waitcnt lgkmcnt(0)
  2d78: image_sample_lz v[93:94], [v86,v83], s[16:23], s[24:27] dmask:0x3 dim:SQ_RSRC_IMG_2D
  2d84: v_mul_legacy_f32_e32 v83, v108, v78
  2d88: v_fma_f32 v86, v120, v78, s42 clamp
  2d90: v_fma_f32 v83, -v83, v83, 1.0 clamp
  2d98: v_mul_legacy_f32_e32 v83, v83, v83
  2d9c: v_mul_legacy_f32_e32 v83, v83, v95
  2da0: v_mul_legacy_f32_e32 v83, v83, v86
  2da4: v_mov_b32_e32 v86, v77
  2da8: v_mul_legacy_f32_e32 v90, v79, v83
  2dac: s_waitcnt vmcnt(0)
  2db0: v_mul_legacy_f32_e32 v91, v90, v94
  2db4: v_mul_legacy_f32_e32 v79, v90, v93
  2db8: s_and_saveexec_b32 s3, s0
  2dbc: s_cbranch_execz 32                                   ; -> L_2e40
  2dc0: v_mul_legacy_f32_e64 v86, -v37, v87
  2dc8: v_fmac_f32_e64 v86, -v38, v85
  2dd0: v_fmac_f32_e64 v86, -v40, v84
  2dd8: v_fma_f32 v88, v86, -v37, -v87
  2de0: v_fma_f32 v89, v86, -v38, -v85
  2de8: v_fma_f32 v86, v86, -v40, -v84
  2df0: v_mul_legacy_f32_e32 v93, v88, v88
  2df4: v_fmac_f32_e32 v93, v89, v89
  2df8: v_fmac_f32_e32 v93, v86, v86
  2dfc: v_rsq_f32_e32 v93, v93
  2e00: v_mul_legacy_f32_e64 v93, v93, v123 clamp
  2e08: v_fma_f32 v94, v93, v88, v87
  2e10: v_fma_f32 v88, v93, v89, v85
  2e18: v_fma_f32 v86, v93, v86, v84
  2e20: v_mul_legacy_f32_e32 v89, v94, v94
  2e24: v_fmac_f32_e32 v89, v88, v88
  2e28: v_fmac_f32_e32 v89, v86, v86
  2e2c: v_rsq_f32_e32 v93, v89
  2e30: v_mul_legacy_f32_e32 v88, v88, v93
  2e34: v_mul_legacy_f32_e32 v89, v94, v93
  2e38: v_mul_legacy_f32_e32 v86, v86, v93
  2e3c: s_nop 0
L_2e40:
  2e40: s_mov_b32 exec_lo, s3
  2e44: v_mul_legacy_f32_e32 v93, v87, v26
  2e48: v_mul_legacy_f32_e32 v102, v124, v81
  2e4c: v_mov_b32_e32 v101, 1.0
  2e50: s_andn2_b32 vcc_lo, exec_lo, s72
  2e54: v_fmac_f32_e32 v93, v85, v14
  2e58: v_fmac_f32_e32 v102, v125, v80
  2e5c: v_mov_b32_e32 v100, v101
  2e60: v_mov_b32_e32 v99, v101
  2e64: v_fmac_f32_e32 v93, v84, v25
  2e68: v_fmac_f32_e32 v102, v126, v77
  2e6c: v_fma_f32 v95, v93, v26, -v87
  2e74: v_fma_f32 v94, v93, v14, -v85
  2e7c: v_fma_f32 v93, v93, v25, -v84
  2e84: v_mul_legacy_f32_e32 v96, v95, v95
  2e88: v_fmac_f32_e32 v96, v94, v94
  2e8c: v_fmac_f32_e32 v96, v93, v93
  2e90: v_rsq_f32_e32 v96, v96
  2e94: v_mul_legacy_f32_e64 v96, v96, v123 clamp
  2e9c: v_fma_f32 v95, v96, v95, v87
  2ea4: v_fma_f32 v97, v96, v94, v85
  2eac: v_fma_f32 v93, v96, v93, v84
  2eb4: v_mul_legacy_f32_e32 v94, v95, v95
  2eb8: v_fmac_f32_e32 v94, v97, v97
  2ebc: v_fmac_f32_e32 v94, v93, v93
  2ec0: v_rsq_f32_e32 v94, v94
  2ec4: v_mul_legacy_f32_e32 v96, v97, v94
  2ec8: v_mul_legacy_f32_e32 v97, v93, v94
  2ecc: v_mul_legacy_f32_e32 v93, v94, v94
  2ed0: v_mul_legacy_f32_e32 v98, v95, v94
  2ed4: v_mul_legacy_f32_e32 v95, s64, v81
  2ed8: v_mul_legacy_f32_e32 v83, v93, v83
  2edc: v_mul_legacy_f32_e32 v93, v127, v81
  2ee0: v_fmac_f32_e32 v95, s51, v80
  2ee4: v_fmac_f32_e32 v93, s66, v80
  2ee8: v_fma_f32 v95, -s49, v77, -v95
  2ef0: v_fmac_f32_e32 v93, s65, v77
  2ef4: s_cbranch_vccnz 28                                   ; -> L_2f68
  2ef8: s_lshl_b32 s3, s74, 5
  2efc: v_cubema_f32 v99, v93, v95, v102
  2f04: s_load_dwordx8 s[16:23], s[14:15], s3
  2f0c: v_cubesc_f32 v100, v93, v95, v102
  2f14: v_mov_b32_e32 v101, 0x3fc00000                       ; 0x3fc00000=1.5f
  2f1c: v_cubetc_f32 v103, v93, v95, v102
  2f24: v_rcp_f32_e64 v99, |v99|
  2f2c: v_cubeid_f32 v104, v93, v95, v102
  2f34: s_movk_i32 s24, 0x92
  2f38: s_mov_b32 s25, 0xc00000
  2f40: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2f48: s_mov_b32 s27, 0
  2f4c: v_mad_f32 v100, v100, v99, v101
  2f54: v_mac_f32_e32 v101, v103, v99
  2f58: s_waitcnt lgkmcnt(0)
  2f5c: image_sample_lz v[99:101], [v100,v101,v104], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_2f68:
  2f68: v_mov_b32_e32 v106, 1.0
  2f6c: s_andn2_b32 vcc_lo, exec_lo, s7
  2f70: v_mov_b32_e32 v105, v106
  2f74: v_mov_b32_e32 v104, v106
  2f78: v_mov_b32_e32 v111, v106
  2f7c: v_mov_b32_e32 v110, v106
  2f80: v_mov_b32_e32 v109, v106
  2f84: s_cbranch_vccnz 0x2ac                                ; -> L_3a38
  2f88: s_lshl_b32 s3, s73, 5
  2f8c: v_cubema_f32 v107, v93, v95, v102
  2f94: s_load_dwordx8 s[16:23], s[14:15], s3
  2f9c: v_cubetc_f32 v103, v93, v95, v102
  2fa4: v_cubeid_f32 v104, v93, v95, v102
  2fac: v_cubesc_f32 v93, v93, v95, v102
  2fb4: v_rcp_f32_e64 v95, |v107|
  2fbc: v_mov_b32_e32 v105, 0x3fc00000                       ; 0x3fc00000=1.5f
  2fc4: v_mul_legacy_f32_e32 v108, 0x42200000, v123          ; 0x42200000=40f
  2fcc: s_mov_b32 s24, 0
  2fd0: s_mov_b32 s25, 0xc00000
  2fd8: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2fe0: s_mov_b32 s27, 0
  2fe4: v_mov_b32_e32 v102, v108
  2fe8: v_sub_f32_e32 v102, v77, v97
  2fec: v_sub_f32_e32 v106, v117, v78
  2ff0: v_mad_f32 v93, v93, v95, v105
  2ff8: v_mad_f32 v95, v103, v95, v105
  3000: s_waitcnt lgkmcnt(0)
  3004: image_sample_l v[109:111], [v93,v95,v104,v108], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  3010: v_sub_f32_e32 v93, v81, v98
  3014: v_sub_f32_e32 v95, v80, v96
  3018: v_fma_f32 v93, v93, v92, v98
  3020: v_fma_f32 v95, v95, v92, v96
  3028: v_fma_f32 v92, v102, v92, v97
  3030: v_mul_legacy_f32_e32 v102, v93, v87
  3034: v_fmac_f32_e32 v102, v95, v85
  3038: v_fmac_f32_e32 v102, v92, v84
  303c: v_fmac_f32_e32 v106, v102, v102
  3040: v_sqrt_f32_e32 v103, v106
  3044: v_sub_f32_e32 v102, v102, v103
  3048: v_fma_f32 v87, v102, v93, -v87
  3050: v_fma_f32 v84, v102, v92, -v84
  3058: v_fma_f32 v85, v102, v95, -v85
  3060: v_mul_legacy_f32_e32 v93, s64, v87
  3064: v_mul_legacy_f32_e32 v92, v127, v87
  3068: v_mul_legacy_f32_e32 v87, v124, v87
  306c: v_fmac_f32_e32 v93, s51, v85
  3070: v_fmac_f32_e32 v92, s66, v85
  3074: v_fmac_f32_e32 v87, v125, v85
  3078: v_fmac_f32_e32 v93, s49, v84
  307c: v_fmac_f32_e32 v92, s65, v84
  3080: v_fmac_f32_e32 v87, v126, v84
  3084: v_cubema_f32 v84, -v92, v93, -v87
  308c: v_cubetc_f32 v85, -v92, v93, -v87
  3094: v_cubesc_f32 v95, -v92, v93, -v87
  309c: v_cubeid_f32 v87, -v92, v93, -v87
  30a4: v_rcp_f32_e64 v84, |v84|
  30ac: v_mad_f32 v95, v95, v84, v105
  30b4: v_mac_f32_e32 v105, v85, v84
  30b8: image_sample_l v[104:106], [v95,v105,v87,v82], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  30c4: s_branch 0x25c                                       ; -> L_3a38
L_30c8:
  30c8: v_mov_b32_e32 v106, 1.0
  30cc: v_mov_b32_e32 v83, 0
  30d0: v_mov_b32_e32 v86, v77
  30d4: v_mov_b32_e32 v89, v81
  30d8: v_mov_b32_e32 v88, v80
  30dc: v_mov_b32_e32 v97, v77
  30e0: v_mov_b32_e32 v91, v83
  30e4: v_mov_b32_e32 v79, v83
  30e8: v_mov_b32_e32 v98, v81
  30ec: v_mov_b32_e32 v96, v80
  30f0: v_mov_b32_e32 v105, v106
  30f4: v_mov_b32_e32 v104, v106
  30f8: v_mov_b32_e32 v111, v106
  30fc: v_mov_b32_e32 v110, v106
  3100: v_mov_b32_e32 v109, v106
  3104: v_mov_b32_e32 v101, v106
  3108: v_mov_b32_e32 v100, v106
  310c: v_mov_b32_e32 v99, v106
  3110: v_mov_b32_e32 v94, v106
  3114: v_mov_b32_e32 v90, v83
  3118: s_mov_b32 s5, exec_lo
  311c: v_cmpx_gt_f32_e32 0x80000000, v93                    ; 0x80000000=-0f
  3124: s_cbranch_execz 0x242                                ; -> L_3a30
  3128: s_buffer_load_dwordx8 s[16:23], s[32:35], s63
  3130: v_sub_f32_e64 v92, 0, s28
  3138: v_sub_f32_e32 v91, 0, v123
  313c: s_lshr_b32 s3, s50, 16
  3140: v_mul_legacy_f32_e32 v79, v108, v78
  3144: v_cvt_f32_f16_e32 v108, s3
  3148: v_mov_b32_e32 v98, s28
  314c: v_mov_b32_e32 v97, 0x40400000                        ; 0x40400000=3f
  3154: v_cvt_f32_f16_e32 v111, s50
  3158: v_fma_f32 v79, -v79, v79, 1.0 clamp
  3160: v_mul_legacy_f32_e64 v112, s65, s28
  3168: v_mov_b32_e32 v86, v77
  316c: v_mov_b32_e32 v89, v81
  3170: v_mov_b32_e32 v88, v80
  3174: s_waitcnt lgkmcnt(0)
  3178: v_subrev_f32_e32 v94, s17, v23
  317c: v_readfirstlane_b32 s17, v92
  3180: v_mul_legacy_f32_e32 v92, s64, v87
  3184: v_subrev_f32_e32 v83, s16, v22
  3188: v_readfirstlane_b32 s16, v91
  318c: v_mul_legacy_f32_e32 v91, v127, v87
  3190: v_cvt_f32_f16_sdwa v110, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  3198: v_fma_f32 v92, -v85, s51, -v92
  31a0: v_cvt_f32_f16_e32 v109, s23
  31a4: v_fma_f32 v102, -v85, s66, -v91
  31ac: v_fmac_f32_e64 v92, -v84, s49
  31b4: v_subrev_f32_e32 v96, s18, v24
  31b8: v_fmac_f32_e64 v102, -v84, s65
  31c0: v_cmp_le_f32_e64 s3, 0, v92
  31c8: v_fma_f32 v99, -v92, s64, -v87
  31d0: v_fma_f32 v100, -v92, s51, -v85
  31d8: v_cmp_le_f32_e32 vcc_lo, 0, v102
  31dc: v_fma_f32 v90, -v102, v127, -v87
  31e4: v_cndmask_b32_e64 v104, s16, v107, s3
  31ec: v_fma_f32 v91, -v102, s66, -v85
  31f4: v_fma_f32 v105, -v92, s49, -v84
  31fc: v_cndmask_b32_e32 v98, s17, v98, vcc_lo
  3200: v_fma_f32 v101, -v102, s65, -v84
  3208: v_fmac_f32_e64 v90, -v104, s64
  3210: v_fmac_f32_e64 v91, -v104, s51
  3218: v_mul_legacy_f32_e32 v107, s51, v123
  321c: v_fmac_f32_e64 v99, -v98, v127
  3224: v_fmac_f32_e64 v100, -v98, s66
  322c: v_fmac_f32_e64 v105, -v98, s65
  3234: v_mul_legacy_f32_e32 v98, v90, v90
  3238: v_fmac_f32_e64 v101, -v104, s49
  3240: v_mul_legacy_f32_e32 v106, v99, v99
  3244: v_fmac_f32_e32 v98, v91, v91
  3248: v_fmac_f32_e32 v106, v100, v100
  324c: v_fmac_f32_e32 v98, v101, v101
  3250: v_fmac_f32_e32 v106, v105, v105
  3254: v_rsq_f32_e32 v98, v98
  3258: v_rsq_f32_e32 v104, v106
  325c: v_mul_legacy_f32_e32 v106, s49, v123
  3260: v_mul_legacy_f32_e32 v90, v98, v90
  3264: v_mul_legacy_f32_e32 v91, v98, v91
  3268: v_mul_legacy_f32_e32 v98, v98, v101
  326c: v_mul_legacy_f32_e32 v101, s64, v123
  3270: v_mul_legacy_f32_e32 v90, s64, v90
  3274: v_mul_legacy_f32_e32 v99, v104, v99
  3278: v_mul_legacy_f32_e32 v100, v104, v100
  327c: v_mul_legacy_f32_e32 v104, v104, v105
  3280: v_subrev_f32_e32 v105, v106, v84
  3284: v_fmac_f32_e32 v90, s51, v91
  3288: v_mul_legacy_f32_e32 v99, v127, v99
  328c: v_subrev_f32_e32 v91, v107, v85
  3290: v_fmac_f32_e32 v90, s49, v98
  3294: v_fmac_f32_e32 v99, s66, v100
  3298: v_cndmask_b32_e64 v90, v90, -v90, s3
  32a0: v_fmac_f32_e32 v99, s65, v104
  32a4: v_mul_legacy_f32_e32 v104, s28, v127
  32a8: s_mov_b32 s3, 0x3c9f7a3d                             ; 0x3c9f7a3d=0.01946747f
  32b0: v_fma_f32 v90, v90, v109, v110 clamp
  32b8: v_cndmask_b32_e64 v98, v99, -v99, vcc_lo
  32c0: v_mul_legacy_f32_e64 v99, s66, s28
  32c8: v_subrev_f32_e32 v113, v99, v107
  32cc: v_mac_f32_e32 v97, -2.0, v90
  32d0: v_mul_f32_e32 v79, v79, v90
  32d4: v_add_f32_e32 v90, v107, v85
  32d8: v_fma_f32 v98, v98, v111, v108 clamp
  32e0: v_subrev_f32_e32 v91, v99, v91
  32e4: v_subrev_f32_e32 v110, v104, v101
  32e8: v_add_f32_e32 v90, v99, v90
  32ec: v_subrev_f32_e32 v99, v101, v87
  32f0: v_mul_f32_e32 v79, v79, v98
  32f4: v_fma_f32 v100, v98, -2.0, 0x40400000                ; 0x40400000=3f
  3300: v_add_f32_e32 v108, v110, v87
  3304: v_subrev_f32_e32 v110, v110, v87
  3308: v_subrev_f32_e32 v98, v104, v99
  330c: v_add_f32_e32 v99, v101, v87
  3310: v_subrev_f32_e32 v107, v112, v106
  3314: v_mul_legacy_f32_e32 v109, v108, v108
  3318: v_mul_legacy_f32_e32 v111, v110, v110
  331c: v_add_f32_e32 v99, v104, v99
  3320: v_subrev_f32_e32 v104, v112, v105
  3324: v_add_f32_e32 v105, v106, v84
  3328: v_add_f32_e32 v106, v107, v84
  332c: v_mul_legacy_f32_e32 v101, v99, v99
  3330: v_subrev_f32_e32 v107, v107, v84
  3334: v_add_f32_e32 v105, v112, v105
  3338: v_subrev_f32_e32 v112, v113, v85
  333c: v_mul_f32_e32 v79, v79, v79
  3340: v_fmac_f32_e32 v101, v90, v90
  3344: v_fmac_f32_e32 v111, v112, v112
  3348: v_fmac_f32_e32 v101, v105, v105
  334c: v_fmac_f32_e32 v111, v107, v107
  3350: v_rsq_f32_e32 v101, v101
  3354: v_rsq_f32_e32 v111, v111
  3358: v_mul_legacy_f32_e32 v105, v101, v105
  335c: v_mul_legacy_f32_e32 v90, v101, v90
  3360: v_mul_legacy_f32_e32 v99, v101, v99
  3364: v_add_f32_e32 v101, v113, v85
  3368: v_mul_legacy_f32_e32 v107, v111, v107
  336c: v_mul_legacy_f32_e32 v110, v111, v110
  3370: v_fmac_f32_e32 v109, v101, v101
  3374: v_mul_legacy_f32_e32 v114, v107, v90
  3378: v_fmac_f32_e32 v109, v106, v106
  337c: v_rsq_f32_e32 v109, v109
  3380: v_mul_legacy_f32_e32 v106, v109, v106
  3384: v_mul_legacy_f32_e32 v101, v109, v101
  3388: v_mul_legacy_f32_e32 v108, v109, v108
  338c: v_mul_legacy_f32_e32 v109, v111, v112
  3390: v_mul_legacy_f32_e32 v116, v99, v106
  3394: v_mul_legacy_f32_e32 v113, v105, v101
  3398: v_mul_legacy_f32_e32 v112, v90, v108
  339c: v_mul_legacy_f32_e32 v115, v109, v99
  33a0: v_fma_f32 v116, v105, v108, -v116
  33a8: v_fma_f32 v111, v99, v101, -v112
  33b0: v_fma_f32 v112, v90, v106, -v113
  33b8: v_fma_f32 v113, v109, v105, -v114
  33c0: v_fma_f32 v114, v110, v90, -v115
  33c8: v_mul_legacy_f32_e32 v115, v110, v105
  33cc: v_fma_f32 v115, v107, v99, -v115
  33d4: v_mul_legacy_f32_e32 v99, v10, v99
  33d8: v_fmac_f32_e32 v99, v9, v90
  33dc: v_mul_legacy_f32_e32 v90, v98, v98
  33e0: v_fmac_f32_e32 v99, v8, v105
  33e4: v_fmac_f32_e32 v90, v91, v91
  33e8: v_fmac_f32_e32 v90, v104, v104
  33ec: v_rsq_f32_e32 v90, v90
  33f0: v_mul_legacy_f32_e32 v104, v90, v104
  33f4: v_mul_legacy_f32_e32 v91, v90, v91
  33f8: v_mul_legacy_f32_e32 v90, v90, v98
  33fc: v_mul_legacy_f32_e32 v105, v109, v104
  3400: v_mul_legacy_f32_e32 v118, v110, v91
  3404: v_mul_legacy_f32_e32 v117, v108, v104
  3408: v_mul_legacy_f32_e32 v119, v106, v91
  340c: v_fma_f32 v98, v107, v91, -v105
  3414: v_fma_f32 v105, v109, v90, -v118
  341c: v_mul_legacy_f32_e32 v118, v107, v90
  3420: v_fma_f32 v117, v106, v90, -v117
  3428: v_fma_f32 v119, v101, v104, -v119
  3430: v_fma_f32 v118, v110, v104, -v118
  3438: v_mul_legacy_f32_e32 v110, v10, v110
  343c: v_fmac_f32_e32 v110, v9, v109
  3440: v_fmac_f32_e32 v110, v8, v107
  3444: v_mul_legacy_f32_e32 v107, v101, v90
  3448: v_mul_legacy_f32_e32 v90, v10, v90
  344c: v_fma_f32 v107, v108, v91, -v107
  3454: v_mul_legacy_f32_e32 v108, v10, v108
  3458: v_fmac_f32_e32 v90, v9, v91
  345c: v_fmac_f32_e32 v108, v9, v101
  3460: v_fmac_f32_e32 v90, v8, v104
  3464: v_fmac_f32_e32 v108, v8, v106
  3468: v_max_f32_e64 v91, v90, v90 clamp
  3470: v_max_f32_e64 v90, -v90, -v90 clamp
  3478: v_max_f32_e64 v101, v108, v108 clamp
  3480: v_add_f32_e32 v91, v101, v91
  3484: v_max_f32_e64 v101, -v108, -v108 clamp
  348c: v_add_f32_e32 v90, v101, v90
  3490: v_mul_legacy_f32_e32 v101, v119, v119
  3494: v_fmac_f32_e32 v101, v117, v117
  3498: v_fmac_f32_e32 v101, v107, v107
  349c: v_rsq_f32_e32 v101, v101
  34a0: v_mul_legacy_f32_e32 v104, v101, v119
  34a4: v_mul_legacy_f32_e32 v106, v101, v117
  34a8: v_mul_legacy_f32_e32 v101, v101, v107
  34ac: v_mul_legacy_f32_e32 v107, v112, v112
  34b0: v_fmac_f32_e32 v107, v116, v116
  34b4: v_fmac_f32_e32 v107, v111, v111
  34b8: v_rsq_f32_e32 v107, v107
  34bc: v_mul_legacy_f32_e32 v108, v107, v112
  34c0: v_mul_legacy_f32_e32 v109, v107, v116
  34c4: v_mul_legacy_f32_e32 v107, v107, v111
  34c8: v_mul_legacy_f32_e32 v111, v113, v113
  34cc: v_mul_legacy_f32_e32 v112, v104, v108
  34d0: v_fmac_f32_e32 v111, v115, v115
  34d4: v_fmac_f32_e32 v112, v106, v109
  34d8: v_fmac_f32_e32 v111, v114, v114
  34dc: v_fmac_f32_e32 v112, v101, v107
  34e0: v_rsq_f32_e32 v111, v111
  34e4: v_mul_legacy_f32_e32 v113, v111, v113
  34e8: v_mul_legacy_f32_e32 v115, v111, v115
  34ec: v_mul_legacy_f32_e32 v111, v111, v114
  34f0: v_mul_legacy_f32_e32 v108, v108, v113
  34f4: v_fmac_f32_e32 v108, v109, v115
  34f8: v_max_f32_e64 v109, v99, v99 clamp
  3500: v_max_f32_e64 v99, -v99, -v99 clamp
  3508: v_fmac_f32_e32 v108, v107, v111
  350c: v_fma_f32 v107, 0xbb8edf71, |v112|, s3               ; 0xbb8edf71=-0.004360132f
  3518: v_add_f32_e32 v90, v90, v99
  351c: v_add_f32_e32 v91, v91, v109
  3520: v_max_f32_e64 v109, v110, v110 clamp
  3528: v_fma_f32 v99, v107, |v112|, 0xbd38da84              ; 0xbd38da84=-0.04513027f
  3534: v_max_f32_e64 v107, -v110, -v110 clamp
  353c: v_add_f32_e32 v91, v91, v109
  3540: v_fma_f32 v99, v99, |v112|, 0x3db42b3c               ; 0x3db42b3c=0.08797309f
  354c: v_add_f32_e32 v107, v90, v107
  3550: v_fma_f32 v90, v99, |v112|, 0xbe5bae85               ; 0xbe5bae85=-0.2145329f
  355c: v_mul_legacy_f32_e32 v99, v98, v98
  3560: v_fma_f32 v90, v90, |v112|, 0x3fc90fdb               ; 0x3fc90fdb=1.570796f
  356c: v_fmac_f32_e32 v99, v118, v118
  3570: v_fmac_f32_e32 v99, v105, v105
  3574: v_rsq_f32_e32 v99, v99
  3578: v_mul_legacy_f32_e32 v98, v99, v98
  357c: v_mul_legacy_f32_e32 v109, v99, v118
  3580: v_mul_legacy_f32_e32 v99, v99, v105
  3584: v_mul_legacy_f32_e32 v110, v113, v98
  3588: v_mul_legacy_f32_e32 v98, v98, v104
  358c: v_fma_f32 v104, 0xbb8edf71, |v108|, s3               ; 0xbb8edf71=-0.004360132f
  3598: v_fmac_f32_e32 v110, v115, v109
  359c: v_fmac_f32_e32 v98, v109, v106
  35a0: v_fma_f32 v104, v104, |v108|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  35ac: v_fmac_f32_e32 v110, v111, v99
  35b0: v_fmac_f32_e32 v98, v99, v101
  35b4: v_fma_f32 v101, v104, |v108|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  35c0: v_fma_f32 v105, 0xbb8edf71, |v110|, s3               ; 0xbb8edf71=-0.004360132f
  35cc: v_fma_f32 v104, 0xbb8edf71, |v98|, s3                ; 0xbb8edf71=-0.004360132f
  35d8: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v98             ; 0x80000000=-0f
  35e0: v_fma_f32 v101, v101, |v108|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  35ec: v_fma_f32 v99, v105, |v110|, 0xbd38da84              ; 0xbd38da84=-0.04513027f
  35f8: v_fma_f32 v104, v104, |v98|, 0xbd38da84              ; 0xbd38da84=-0.04513027f
  3604: v_sub_f32_e64 v105, 1.0, |v98|
  360c: v_fma_f32 v101, v101, |v108|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  3618: v_fma_f32 v99, v99, |v110|, 0x3db42b3c               ; 0x3db42b3c=0.08797309f
  3624: v_fma_f32 v104, v104, |v98|, 0x3db42b3c              ; 0x3db42b3c=0.08797309f
  3630: v_sqrt_f32_e32 v105, v105
  3634: v_fma_f32 v99, v99, |v110|, 0xbe5bae85               ; 0xbe5bae85=-0.2145329f
  3640: v_fma_f32 v104, v104, |v98|, 0xbe5bae85              ; 0xbe5bae85=-0.2145329f
  364c: v_fma_f32 v99, v99, |v110|, 0x3fc90fdb               ; 0x3fc90fdb=1.570796f
  3658: v_fma_f32 v104, v104, |v98|, 0x3fc90fdb              ; 0x3fc90fdb=1.570796f
  3664: v_mul_legacy_f32_e32 v106, v104, v105
  3668: v_fma_f32 v104, -v104, v105, 0x40490fdb              ; 0x40490fdb=3.141593f
  3674: v_cndmask_b32_e32 v98, v104, v106, vcc_lo
  3678: v_sub_f32_e64 v104, 1.0, |v112|
  3680: v_sub_f32_e64 v106, 1.0, |v108|
  3688: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v112            ; 0x80000000=-0f
  3690: v_sqrt_f32_e32 v104, v104
  3694: v_mul_legacy_f32_e32 v105, v90, v104
  3698: v_fma_f32 v90, -v90, v104, 0x40490fdb                ; 0x40490fdb=3.141593f
  36a4: v_sqrt_f32_e32 v104, v106
  36a8: v_fma_f32 v106, v120, v78, s42 clamp
  36b0: v_cndmask_b32_e32 v90, v90, v105, vcc_lo
  36b4: v_sub_f32_e64 v105, 1.0, |v110|
  36bc: v_mul_legacy_f32_e32 v95, v106, v95
  36c0: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v108            ; 0x80000000=-0f
  36c8: v_add_f32_e32 v90, 0xc0c90fdb, v90                   ; 0xc0c90fdb=-6.283185f
  36d0: v_sqrt_f32_e32 v105, v105
  36d4: v_mul_legacy_f32_e32 v95, v95, v97
  36d8: v_mul_legacy_f32_e32 v97, v101, v104
  36dc: v_mul_legacy_f32_e32 v95, v95, v100
  36e0: v_fma_f32 v100, -v101, v104, 0x40490fdb              ; 0x40490fdb=3.141593f
  36ec: v_mul_legacy_f32_e32 v95, v95, v79
  36f0: v_cndmask_b32_e32 v97, v100, v97, vcc_lo
  36f4: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v110            ; 0x80000000=-0f
  36fc: v_mul_legacy_f32_e32 v79, s38, v95
  3700: v_add_f32_e32 v90, v90, v97
  3704: v_mul_legacy_f32_e32 v97, v99, v105
  3708: v_fma_f32 v99, -v99, v105, 0x40490fdb                ; 0x40490fdb=3.141593f
  3714: v_cndmask_b32_e32 v97, v99, v97, vcc_lo
  3718: v_add_f32_e32 v90, v90, v97
  371c: v_add_f32_e32 v90, v90, v98
  3720: v_max_f32_e32 v90, 0, v90
  3724: v_mul_legacy_f32_e32 v90, v79, v90
  3728: v_max_f32_e64 v79, v103, v103 clamp
  3730: v_fmac_f32_e32 v91, 4.0, v79
  3734: v_mul_legacy_f32_e32 v79, 0x3d22f983, v90            ; 0x3d22f983=0.03978873f
  373c: v_mul_legacy_f32_e32 v79, v79, v91
  3740: v_mul_legacy_f32_e32 v91, 0x3da2f983, v90            ; 0x3da2f983=0.07957747f
  3748: v_mul_legacy_f32_e32 v91, v91, v107
  374c: s_and_saveexec_b32 s3, s0
  3750: s_cbranch_execz 55                                   ; -> L_3830
  3754: s_nop 0
  3758: v_mul_legacy_f32_e32 v86, v124, v37
  375c: s_mov_b32 s18, 0x3f8ccccd                            ; 0x3f8ccccd=1.1f
  3764: v_fmac_f32_e32 v86, v125, v38
  3768: v_fmac_f32_e32 v86, v126, v40
  376c: v_fma_f32 v86, v86, s18, 0x3e4ccccd clamp            ; 0x3e4ccccd=0.2f
  3778: v_add_f32_e32 v86, 0x3a83126f, v86                   ; 0x3a83126f=0.001f
  3780: v_fma_f32 v88, v124, -v86, v37
  3788: v_fma_f32 v89, v125, -v86, v38
  3790: v_fma_f32 v86, v126, -v86, v40
  3798: v_mul_legacy_f32_e32 v97, v124, v88
  379c: v_fmac_f32_e32 v97, v125, v89
  37a0: v_fmac_f32_e32 v97, v126, v86
  37a4: v_rcp_f32_e32 v97, v97
  37a8: v_mul_legacy_f32_e32 v97, v93, v97
  37ac: v_fma_f32 v88, v88, v97, v94
  37b4: v_fma_f32 v89, v89, v97, v83
  37bc: v_fma_f32 v86, v86, v97, v96
  37c4: v_mul_legacy_f32_e32 v98, s64, v88
  37c8: v_mul_legacy_f32_e32 v88, v127, v88
  37cc: v_fmac_f32_e32 v98, s51, v89
  37d0: v_fmac_f32_e32 v88, s66, v89
  37d4: v_fmac_f32_e32 v98, s49, v86
  37d8: v_fmac_f32_e32 v88, s65, v86
  37dc: v_med3_f32 v86, v98, s16, v123
  37e4: v_med3_f32 v88, v88, s17, s28
  37ec: v_fma_f32 v89, s64, v86, v87
  37f4: v_fma_f32 v97, s51, v86, v85
  37fc: v_fma_f32 v86, s49, v86, v84
  3804: v_fmac_f32_e32 v89, v127, v88
  3808: v_fmac_f32_e32 v97, s66, v88
  380c: v_fmac_f32_e32 v86, s65, v88
  3810: v_mul_legacy_f32_e32 v98, v89, v89
  3814: v_fmac_f32_e32 v98, v97, v97
  3818: v_fmac_f32_e32 v98, v86, v86
  381c: v_rsq_f32_e32 v98, v98
  3820: v_mul_legacy_f32_e32 v88, v97, v98
  3824: v_mul_legacy_f32_e32 v89, v89, v98
  3828: v_mul_legacy_f32_e32 v86, v86, v98
  382c: s_nop 0
L_3830:
  3830: s_mov_b32 exec_lo, s3
  3834: v_mul_legacy_f32_e32 v97, v124, v26
  3838: v_mov_b32_e32 v101, 1.0
  383c: s_andn2_b32 vcc_lo, exec_lo, s72
  3840: v_fmac_f32_e32 v97, v125, v14
  3844: v_fmac_f32_e64 v97, v25, v126 clamp
  384c: v_add_f32_e32 v97, 0x3a83126f, v97                   ; 0x3a83126f=0.001f
  3854: v_fma_f32 v99, v124, -v97, v26
  385c: v_fma_f32 v98, v125, -v97, v14
  3864: v_fma_f32 v97, v126, -v97, v25
  386c: v_mul_legacy_f32_e32 v100, v124, v99
  3870: v_fmac_f32_e32 v100, v125, v98
  3874: v_fmac_f32_e32 v100, v126, v97
  3878: v_rcp_f32_e32 v100, v100
  387c: v_mul_legacy_f32_e32 v100, v93, v100
  3880: v_fmac_f32_e32 v94, v99, v100
  3884: v_fmac_f32_e32 v83, v98, v100
  3888: v_fmac_f32_e32 v96, v97, v100
  388c: v_mov_b32_e32 v100, v101
  3890: v_mov_b32_e32 v99, v101
  3894: v_mul_legacy_f32_e32 v103, s64, v94
  3898: v_mul_legacy_f32_e32 v107, v127, v94
  389c: v_fmac_f32_e32 v103, s51, v83
  38a0: v_fmac_f32_e32 v107, s66, v83
  38a4: v_fmac_f32_e32 v103, s49, v96
  38a8: v_fmac_f32_e32 v107, s65, v96
  38ac: v_med3_f32 v83, v103, s16, v123
  38b4: v_med3_f32 v94, v107, s17, s28
  38bc: v_fmac_f32_e32 v87, s64, v83
  38c0: v_fmac_f32_e32 v85, s51, v83
  38c4: v_fmac_f32_e32 v84, s49, v83
  38c8: v_fmac_f32_e32 v87, v127, v94
  38cc: v_fmac_f32_e32 v85, s66, v94
  38d0: v_fmac_f32_e32 v84, s65, v94
  38d4: v_mul_legacy_f32_e32 v83, v87, v87
  38d8: v_fmac_f32_e32 v83, v85, v85
  38dc: v_fmac_f32_e32 v83, v84, v84
  38e0: v_add_f32_e32 v83, 0x358637bd, v83                   ; 0x358637bd=1e-06f
  38e8: v_rsq_f32_e32 v94, v83
  38ec: v_mul_legacy_f32_e32 v98, v87, v94
  38f0: v_mul_legacy_f32_e32 v96, v85, v94
  38f4: v_mul_legacy_f32_e32 v97, v84, v94
  38f8: v_mul_legacy_f32_e32 v84, v94, v94
  38fc: v_mul_legacy_f32_e32 v83, v124, v98
  3900: v_mul_legacy_f32_e32 v84, v84, v95
  3904: v_fmac_f32_e32 v83, v125, v96
  3908: v_fma_f32 v83, v126, -v97, -v83 clamp
  3910: v_mul_legacy_f32_e32 v83, v84, v83
  3914: s_cbranch_vccnz 28                                   ; -> L_3988
  3918: s_lshr_b32 s3, s44, 16
  391c: v_sub_f32_e32 v99, 1.0, v93
  3920: v_cvt_f32_f16_e32 v85, s3
  3924: s_lshl_b32 s3, s74, 5
  3928: v_mul_legacy_f32_e32 v95, v121, v92
  392c: s_load_dwordx8 s[16:23], s[14:15], s3
  3934: v_cvt_f32_f16_e32 v84, s44
  3938: v_mul_legacy_f32_e32 v87, s29, v102
  393c: v_rcp_f32_e64 v99, v99 div:2
  3944: v_mul_legacy_f32_e32 v85, v85, v95
  3948: s_movk_i32 s24, 0x92
  394c: s_mov_b32 s25, 0xc00000
  3954: v_mul_legacy_f32_e32 v84, v84, v87
  3958: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3960: s_mov_b32 s27, 0
  3964: v_fma_f32 v84, v84, v99, 0.5
  396c: v_fma_f32 v85, -v85, v99, 0.5
  3974: s_waitcnt lgkmcnt(0)
  3978: image_sample_lz v[99:101], [v84,v85], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3984: s_nop 0
L_3988:
  3988: v_mov_b32_e32 v106, 1.0
  398c: s_andn2_b32 vcc_lo, exec_lo, s7
  3990: v_mov_b32_e32 v105, v106
  3994: v_mov_b32_e32 v104, v106
  3998: v_mov_b32_e32 v111, v106
  399c: v_mov_b32_e32 v110, v106
  39a0: v_mov_b32_e32 v109, v106
  39a4: s_cbranch_vccnz 34                                   ; -> L_3a30
  39a8: s_lshl_b32 s3, s73, 5
  39ac: v_sub_f32_e32 v84, 1.0, v93
  39b0: s_load_dwordx8 s[16:23], s[14:15], s3
  39b8: v_mul_legacy_f32_e32 v87, -0.5, v93
  39bc: v_add_f32_e32 v85, s29, v121
  39c0: v_mul_legacy_f32_e32 v93, s46, v102
  39c4: v_rcp_f32_e32 v84, v84
  39c8: v_mul_legacy_f32_e32 v92, s47, v92
  39cc: v_fma_f32 v95, v107, s46, s36
  39d4: v_mul_legacy_f32_e64 v85, v87, v85 clamp
  39dc: v_fma_f32 v87, -v103, s47, s45
  39e4: s_movk_i32 s24, 0x92
  39e8: s_mov_b32 s25, 0xc00000
  39f0: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  39f8: v_mul_legacy_f32_e32 v85, v122, v85
  39fc: s_mov_b32 s27, 0
  3a00: v_fma_f32 v93, v93, v84, s36
  3a08: v_fma_f32 v84, -v92, v84, s45
  3a10: s_waitcnt lgkmcnt(0)
  3a14: image_sample_l v[109:111], [v93,v84,v85], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3a20: image_sample_l v[104:106], [v95,v87,v82], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3a2c: s_nop 0
L_3a30:
  3a30: s_mov_b32 exec_lo, s5
  3a34: s_nop 0
L_3a38:
  3a38: v_mov_b32_e32 v85, v80
  3a3c: v_mov_b32_e32 v87, v81
  3a40: v_mov_b32_e32 v84, v77
  3a44: s_nop 0
L_3a48:
  3a48: s_lshr_b32 s3, s37, 9
  3a4c: s_add_u32 s5, s63, 16
  3a50: v_cvt_f32_ubyte0_e32 v80, s3
  3a54: s_buffer_load_dword s5, s[32:35], s5
  3a5c: s_load_dwordx4 s[16:19], s[8:9], 0x3c0
  3a64: s_lshl_b32 s3, s6, 5
  3a68: s_waitcnt vmcnt(1)
  3a6c: v_add_f32_e32 v92, -1.0, v109
  3a70: s_and_b32 s3, 0x7fe0, s3
  3a78: v_mul_legacy_f32_e32 v82, 0x3b808081, v80            ; 0x3b808081=0.003921569f
  3a80: v_add_f32_e32 v81, -1.0, v110
  3a84: v_add_f32_e32 v80, -1.0, v111
  3a88: v_cvt_f32_f16_e32 v112, s3
  3a8c: s_andn2_b32 vcc_lo, exec_lo, s72
  3a90: v_fma_f32 v92, v82, v92, 1.0
  3a98: v_fma_f32 v81, v82, v81, 1.0
  3aa0: v_fma_f32 v80, v82, v80, 1.0
  3aa8: v_mov_b32_e32 v93, v112
  3aac: s_waitcnt lgkmcnt(0)
  3ab0: s_and_b32 s5, 0x1ff, s5
  3ab8: s_lshl_b32 s5, s5, 4
  3abc: s_buffer_load_dwordx4 s[16:19], s[16:19], s5
  3ac4: s_waitcnt lgkmcnt(0)
  3ac8: v_mul_legacy_f32_e64 v102, s16, s19
  3ad0: v_mul_legacy_f32_e64 v107, s17, s19
  3ad8: v_mul_legacy_f32_e64 v108, s18, s19
  3ae0: v_mov_b32_e32 v82, v102
  3ae4: v_mov_b32_e32 v95, v107
  3ae8: v_mov_b32_e32 v103, v108
  3aec: s_cbranch_vccnz 44                                   ; -> L_3ba0
  3af0: s_and_b32 s3, s4, 0xffffff
  3af8: s_cmp_eq_u32 s3, 0
  3afc: s_cbranch_scc1 22                                    ; -> L_3b58
  3b00: v_cvt_f32_ubyte0_e32 v82, s3
  3b04: v_cvt_f32_ubyte1_e32 v93, s3
  3b08: v_cvt_f32_ubyte2_e32 v95, s3
  3b0c: s_waitcnt vmcnt(0)
  3b10: v_sub_f32_e32 v100, 1.0, v100
  3b14: v_mul_legacy_f32_e32 v82, 0x3b808081, v82            ; 0x3b808081=0.003921569f
  3b1c: v_mul_legacy_f32_e32 v93, 0x3b808081, v93            ; 0x3b808081=0.003921569f
  3b24: v_mul_legacy_f32_e32 v95, 0x3b808081, v95            ; 0x3b808081=0.003921569f
  3b2c: v_add_f32_e64 v82, v82, v100 clamp
  3b34: v_add_f32_e64 v93, v93, v100 clamp
  3b3c: v_add_f32_e64 v95, v95, v100 clamp
  3b44: v_mul_legacy_f32_e32 v82, v82, v99
  3b48: v_mul_legacy_f32_e32 v100, v93, v99
  3b4c: v_mul_legacy_f32_e32 v101, v95, v99
  3b50: v_mov_b32_e32 v99, v82
  3b54: s_nop 0
L_3b58:
  3b58: v_cvt_f32_f16_e32 v82, s41
  3b5c: s_waitcnt vmcnt(0)
  3b60: v_sub_f32_e32 v93, 1.0, v99
  3b64: v_sub_f32_e32 v95, 1.0, v101
  3b68: v_fma_f32 v78, v82, v78, s13 clamp
  3b70: v_sub_f32_e32 v82, 1.0, v100
  3b74: v_fmac_f32_e32 v99, v78, v93
  3b78: v_fmac_f32_e32 v100, v78, v82
  3b7c: v_fmac_f32_e32 v101, v78, v95
  3b80: v_mul_legacy_f32_e32 v93, 0x3eaaaaab, v112           ; 0x3eaaaaab=0.3333333f
  3b88: v_mul_legacy_f32_e32 v82, v102, v99
  3b8c: v_add_f32_e32 v78, v99, v100
  3b90: v_mul_legacy_f32_e32 v95, v107, v100
  3b94: v_mul_legacy_f32_e32 v103, v108, v101
  3b98: v_add_f32_e32 v78, v78, v101
  3b9c: v_mul_legacy_f32_e32 v93, v93, v78
L_3ba0:
  3ba0: s_add_u32 s30, s63, 24
  3ba4: v_mov_b32_e32 v78, 1.0
  3ba8: s_buffer_load_dword s3, s[32:35], s30
  3bb0: s_waitcnt vmcnt(0)
  3bb4: v_mov_b32_e32 v99, v78
  3bb8: v_mov_b32_e32 v100, v78
  3bbc: s_waitcnt lgkmcnt(0)
  3bc0: v_lshrrev_b32_e64 v101, 18, s3
  3bc8: s_and_b32 s4, 0x40000, s3
  3bd0: s_cmp_eq_u32 s4, 0
  3bd4: v_and_b32_e32 v101, 1, v101
  3bd8: s_cselect_b32 vcc_lo, exec_lo, 0
  3bdc: v_cmp_eq_u32_e64 s3, 1, v101
  3be4: s_cbranch_vccnz 12                                   ; -> L_3c18
  3be8: v_mul_legacy_f32_e32 v78, 0xbfb8aa3b, v33            ; 0xbfb8aa3b=-1.442695f
  3bf0: v_mul_legacy_f32_e32 v99, 0xbfb8aa3b, v34            ; 0xbfb8aa3b=-1.442695f
  3bf8: v_mul_legacy_f32_e32 v100, 0xbfb8aa3b, v35           ; 0xbfb8aa3b=-1.442695f
  3c00: v_mul_legacy_f32_e32 v78, v78, v76
  3c04: v_mul_legacy_f32_e32 v99, v99, v76
  3c08: v_mul_legacy_f32_e32 v76, v100, v76
  3c0c: v_exp_f32_e32 v100, v78
  3c10: v_exp_f32_e32 v99, v99
  3c14: v_exp_f32_e32 v78, v76
L_3c18:
  3c18: s_andn2_b32 vcc_lo, exec_lo, s3
  3c1c: s_cbranch_vccnz 8                                    ; -> L_3c40
  3c20: v_max_f32_e64 v76, -v77, 0
  3c28: v_mul_legacy_f32_e32 v77, v76, v76
  3c2c: v_mul_legacy_f32_e32 v76, v77, v76
  3c30: v_mul_legacy_f32_e32 v100, v76, v100
  3c34: v_mul_legacy_f32_e32 v99, v76, v99
  3c38: v_mul_legacy_f32_e32 v78, v76, v78
  3c3c: s_nop 0
L_3c40:
  3c40: v_sub_f32_e32 v76, v87, v37
  3c44: v_sub_f32_e32 v77, v98, v37
  3c48: v_sub_f32_e32 v107, v96, v38
  3c4c: v_sub_f32_e32 v108, v85, v38
  3c50: v_sub_f32_e32 v113, v97, v40
  3c54: v_mul_legacy_f32_e32 v110, v76, v76
  3c58: v_mul_legacy_f32_e32 v112, v77, v77
  3c5c: v_sub_f32_e32 v114, v84, v40
  3c60: v_mul_legacy_f32_e32 v102, v99, v95
  3c64: v_mul_legacy_f32_e32 v103, v78, v103
  3c68: v_fmac_f32_e32 v110, v108, v108
  3c6c: v_fmac_f32_e32 v112, v107, v107
  3c70: v_mul_legacy_f32_e64 v109, -v37, v89
  3c78: v_mul_legacy_f32_e32 v101, v100, v82
  3c7c: v_mul_legacy_f32_e32 v111, v10, v87
  3c80: v_fmac_f32_e32 v110, v114, v114
  3c84: v_fmac_f32_e32 v112, v113, v113
  3c88: v_mul_legacy_f32_e32 v82, v10, v98
  3c8c: v_mul_legacy_f32_e64 v89, -v37, v98
  3c94: v_mul_legacy_f32_e32 v99, v29, v98
  3c98: v_rsq_f32_e32 v78, v110
  3c9c: v_mul_legacy_f32_e32 v100, v43, v98
  3ca0: v_fmac_f32_e64 v109, -v38, v88
  3ca8: v_fmac_f32_e32 v111, v9, v85
  3cac: s_lshr_b32 s3, s6, 16
  3cb0: v_rsq_f32_e32 v95, v112
  3cb4: s_bfe_u32 s4, s43, 0x80010
  3cbc: v_fmac_f32_e32 v82, v9, v96
  3cc0: v_fmac_f32_e64 v89, -v38, v96
  3cc8: v_fmac_f32_e32 v99, v28, v96
  3ccc: v_mul_legacy_f32_e32 v76, v78, v76
  3cd0: v_fmac_f32_e32 v100, v41, v96
  3cd4: v_fmac_f32_e64 v111, v8, v84 clamp
  3cdc: v_fmac_f32_e64 v109, -v40, v86
  3ce4: v_fmac_f32_e64 v82, v8, v97 clamp
  3cec: v_mul_legacy_f32_e32 v77, v95, v77
  3cf0: v_mul_legacy_f32_e32 v88, v95, v107
  3cf4: v_mul_legacy_f32_e32 v107, v78, v108
  3cf8: v_mul_legacy_f32_e32 v110, v87, v76
  3cfc: v_mul_legacy_f32_e32 v76, v95, v113
  3d00: v_mul_legacy_f32_e32 v108, v10, v77
  3d04: v_mul_legacy_f32_e32 v98, v98, v77
  3d08: v_mul_legacy_f32_e32 v77, v78, v114
  3d0c: v_fmac_f32_e32 v110, v85, v107
  3d10: v_mul_legacy_f32_e32 v78, 0x3b808081, v91            ; 0x3b808081=0.003921569f
  3d18: v_fmac_f32_e32 v108, v9, v88
  3d1c: v_fmac_f32_e32 v98, v96, v88
  3d20: v_fmac_f32_e64 v89, v97, -v40 clamp
  3d28: v_fmac_f32_e64 v110, v84, v77 clamp
  3d30: v_cvt_f32_ubyte0_e32 v77, s4
  3d34: v_mul_legacy_f32_e32 v84, s19, v79
  3d38: v_fmac_f32_e64 v108, v8, v76 clamp
  3d40: v_fmac_f32_e64 v98, v97, v76 clamp
  3d48: v_cvt_f32_f16_e32 v76, s3
  3d4c: v_fmac_f32_e32 v99, v27, v97
  3d50: v_fmac_f32_e32 v100, v44, v97
  3d54: v_mul_legacy_f32_e32 v88, v77, v78
  3d58: v_mul_legacy_f32_e32 v86, v84, v93
  3d5c: v_mul_legacy_f32_e32 v107, v76, v94
  3d60: s_andn2_b32 vcc_lo, exec_lo, s7
  3d64: s_cbranch_vccnz 8                                    ; -> L_3d88
  3d68: v_mul_legacy_f32_e32 v91, v101, v92
  3d6c: v_mul_legacy_f32_e32 v93, v102, v81
  3d70: v_mul_legacy_f32_e32 v94, v103, v80
  3d74: v_mul_legacy_f32_e32 v101, v101, v104
  3d78: v_mul_legacy_f32_e32 v102, v102, v105
  3d7c: v_mul_legacy_f32_e32 v103, v103, v106
  3d80: s_branch 5                                           ; -> L_3d98
  3d84: s_nop 0
L_3d88:
  3d88: v_mov_b32_e32 v94, v103
  3d8c: v_mov_b32_e32 v93, v102
  3d90: v_mov_b32_e32 v91, v101
  3d94: s_nop 0
L_3d98:
  3d98: v_mul_legacy_f32_e32 v76, 0x3f372474, v102           ; 0x3f372474=0.7154f
  3da0: v_fmac_f32_e32 v76, 0x3e59999a, v101                 ; 0x3e59999a=0.2125f
  3da8: v_fmac_f32_e32 v76, 0x3d93a92a, v103                 ; 0x3d93a92a=0.0721f
  3db0: v_sub_f32_e32 v77, v76, v101
  3db4: v_sub_f32_e32 v78, v76, v102
  3db8: v_sub_f32_e32 v76, v76, v103
  3dbc: v_fmac_f32_e32 v101, v77, v13
  3dc0: v_fmac_f32_e32 v102, v78, v13
  3dc4: v_fmac_f32_e32 v103, v76, v13
L_3dc8:
  3dc8: s_mov_b32 exec_lo, s48
  3dcc: s_mov_b32 s3, exec_lo
  3dd0: v_cmpx_lt_f32_e32 0, v90
  3dd4: s_cbranch_execz 0x2ca                                ; -> L_4900
  3dd8: v_sub_f32_e32 v80, 1.0, v31
  3ddc: v_sub_f32_e32 v76, 1.0, v111
  3de0: v_mul_legacy_f32_e32 v84, v110, v110
  3de4: v_cmp_eq_f32_e32 vcc_lo, 0, v51
  3de8: s_mov_b32 s4, 0x3ea2f983                             ; 0x3ea2f983=0.3183099f
  3df0: v_mul_legacy_f32_e32 v81, v80, v80
  3df4: v_mul_legacy_f32_e32 v77, v76, v76
  3df8: v_mul_legacy_f32_e32 v81, v81, v81
  3dfc: v_mul_legacy_f32_e32 v77, v77, v77
  3e00: v_mul_legacy_f32_e32 v80, v81, v80
  3e04: v_add_f32_e32 v81, v74, v74
  3e08: v_mul_legacy_f32_e32 v78, v77, v76
  3e0c: v_fma_f32 v76, v77, v76, v80
  3e14: v_fma_f32 v77, v84, v81, -1.0
  3e1c: v_mul_legacy_f32_e32 v85, v84, v81
  3e20: v_mov_b32_e32 v84, v49
  3e24: v_mov_b32_e32 v81, v48
  3e28: v_mul_legacy_f32_e32 v77, v77, v80
  3e2c: v_fmac_f32_e32 v76, v77, v78
  3e30: v_fma_f32 v77, v74, 0.5, -1.0
  3e38: v_cndmask_b32_e32 v77, -0.5, v77, vcc_lo
  3e3c: v_cmp_lt_f32_e32 vcc_lo, 0, v51
  3e40: v_fma_f32 v78, v78, v77, 1.0
  3e48: v_fma_f32 v77, v77, v80, 1.0
  3e50: v_mul_legacy_f32_e32 v78, v78, v77
  3e54: v_fma_f32 v77, 0xbddc2d7d, v74, s4                   ; 0xbddc2d7d=-0.1075086f
  3e60: s_and_b32 s4, s0, vcc_lo
  3e64: v_fma_f32 v76, v76, v85, v78
  3e6c: v_mov_b32_e32 v85, v50
  3e70: v_mul_legacy_f32_e32 v77, v77, v76
  3e74: v_mov_b32_e32 v76, 0
  3e78: s_and_saveexec_b32 s4, s4
  3e7c: s_cbranch_execz 26                                   ; -> L_3ee8
  3e80: v_fma_f32 v76, v47, v47, 1.0
  3e88: v_add_f32_e32 v80, v47, v47
  3e8c: v_mul_legacy_f32_e32 v81, 0x3ea2f983, v51            ; 0x3ea2f983=0.3183099f
  3e94: v_mul_legacy_f32_e32 v77, v77, v45
  3e98: v_mul_legacy_f32_e32 v84, v45, v49
  3e9c: v_mul_legacy_f32_e32 v85, v45, v50
  3ea0: v_fmac_f32_e32 v76, v80, v109
  3ea4: v_fma_f32 v80, 0xbf6ba0d0, v47, 1.0                  ; 0xbf6ba0d0=-0.9204226f
  3eb0: v_log_f32_e32 v76, v76
  3eb4: v_mul_legacy_f32_e32 v80, v81, v80
  3eb8: v_fma_f32 v81, -v47, v47, 1.0
  3ec0: v_mul_legacy_f32_e32 v78, v80, v78
  3ec4: v_mul_legacy_f32_e32 v76, 0x3fc00000, v76            ; 0x3fc00000=1.5f
  3ecc: v_exp_f32_e32 v76, v76
  3ed0: v_rcp_f32_e32 v76, v76
  3ed4: v_fma_f32 v76, v81, v76, 2.0
  3edc: v_mul_legacy_f32_e32 v81, v45, v48
  3ee0: v_mul_legacy_f32_e32 v76, v78, v76
  3ee4: s_nop 0
L_3ee8:
  3ee8: s_mov_b32 exec_lo, s4
  3eec: v_mul_legacy_f32_e32 v78, v74, v74
  3ef0: v_fma_f32 v80, -v74, v74, 1.0
  3ef8: v_mul_legacy_f32_e32 v87, v82, v82
  3efc: s_mov_b32 s4, 0x3f3bc212                             ; 0x3f3bc212=0.73343f
  3f04: v_fma_f32 v92, -v108, v108, 1.0
  3f0c: v_fma_f32 v90, v74, s4, 0xc02784cb                   ; 0xc02784cb=-2.61748f
  3f18: s_mov_b32 s4, 0x4090924f                             ; 0x4090924f=4.51786f
  3f20: v_fma_f32 v80, v87, v80, v78
  3f28: v_mul_legacy_f32_e32 v87, v108, v74
  3f2c: v_fma_f32 v95, v82, s4, 0xc15b4140                   ; 0xc15b4140=-13.70343f
  3f38: v_fmaak_f32 v90, v90, v74, 0x403168f1                ; 0x403168f1=2.77203f
  3f40: v_mul_legacy_f32_e32 v96, 0xbfbacd9f, v74            ; 0xbfbacd9f=-1.4594f
  3f48: v_sqrt_f32_e32 v80, v80
  3f4c: v_fmac_f32_e32 v92, v87, v87
  3f50: v_mul_legacy_f32_e32 v75, v82, v75
  3f54: v_fmaak_f32 v87, v90, v74, 0xbe4fa051                ; 0xbe4fa051=-0.20276f
  3f5c: v_fmaak_f32 v90, v95, v82, 0x417e370d                ; 0x417e370d=15.88844f
  3f64: v_add_f32_e32 v95, 0x3a83126f, v98                   ; 0x3a83126f=0.001f
  3f6c: v_rcp_f32_e32 v92, v92
  3f70: v_mul_legacy_f32_e32 v87, v96, v87
  3f74: v_sub_f32_e32 v96, v32, v17
  3f78: v_fmac_f32_e32 v75, v80, v31
  3f7c: v_fmaak_f32 v80, v90, v82, 0xc111d1a2                ; 0xc111d1a2=-9.11368f
  3f84: v_mul_legacy_f32_e32 v90, v95, v78
  3f88: v_mul_legacy_f32_e32 v78, 0x3e800000, v107           ; 0x3e800000=0.25f
  3f90: v_fmac_f32_e32 v107, 0x40400000, v74                 ; 0x40400000=3f
  3f98: v_mul_legacy_f32_e32 v87, v87, v82
  3f9c: v_fmaak_f32 v80, v80, v82, 0x404615a0                ; 0x404615a0=3.09507f
  3fa4: v_sub_f32_e32 v95, 1.0, v98
  3fa8: v_mul_legacy_f32_e32 v74, v74, v92
  3fac: v_rcp_f32_e64 v75, v75 div:2
  3fb4: v_fma_f32 v78, v78, v107, v90
  3fbc: v_fma_f32 v80, v87, v80, 1.0
  3fc4: v_mul_legacy_f32_e32 v87, v95, v95
  3fc8: v_mul_legacy_f32_e32 v74, v74, v74
  3fcc: v_rcp_f32_e32 v92, v78
  3fd0: v_mul_legacy_f32_e32 v78, v87, v87
  3fd4: v_mul_f32_e32 v74, 0x3ea2f983, v74                   ; 0x3ea2f983=0.3183099f
  3fdc: v_mul_legacy_f32_e32 v75, v75, v82
  3fe0: v_rcp_f32_e32 v80, v80
  3fe4: v_sub_f32_e32 v87, v32, v19
  3fe8: v_mul_legacy_f32_e32 v78, v78, v95
  3fec: v_sub_f32_e32 v95, v32, v18
  3ff0: v_mul_legacy_f32_e32 v74, v75, v74
  3ff4: v_mul_legacy_f32_e32 v90, v90, v92
  3ff8: v_fma_f32 v87, v78, v87, v19
  4000: v_fma_f32 v92, v78, v95, v18
  4008: v_add_f32_e32 v75, -1.0, v80
  400c: v_fma_f32 v80, v78, v96, v17
  4014: v_sub_f32_e32 v105, 1.0, v87
  4018: v_sub_f32_e32 v97, 1.0, v92
  401c: v_mul_legacy_f32_e32 v87, v101, v87
  4020: v_mul_legacy_f32_e32 v90, v74, v90
  4024: v_mul_legacy_f32_e32 v92, v102, v92
  4028: v_sub_f32_e32 v96, 1.0, v80
  402c: v_mul_legacy_f32_e32 v101, v103, v80
  4030: v_fma_f32 v95, v75, v19, 1.0
  4038: v_fma_f32 v98, v75, v18, 1.0
  4040: v_fma_f32 v104, v75, v17, 1.0
  4048: v_mul_f32_e32 v74, v96, v77
  404c: v_mul_f32_e32 v75, v97, v77
  4050: v_mul_f32_e32 v80, v105, v77
  4054: v_mul_f32_e32 v77, v96, v85
  4058: v_mul_legacy_f32_e32 v85, v87, v90
  405c: v_mul_legacy_f32_e32 v92, v92, v90
  4060: v_mul_legacy_f32_e32 v96, v101, v90
  4064: v_mul_f32_e32 v87, v97, v84
  4068: v_mul_f32_e32 v90, v105, v81
  406c: v_mul_legacy_f32_e32 v85, v85, v95
  4070: v_mul_legacy_f32_e32 v84, v92, v98
  4074: v_mul_legacy_f32_e32 v81, v96, v104
  4078: s_and_saveexec_b32 s4, s1
  407c: s_cbranch_execz 0x210                                ; -> L_48c0
  4080: v_add_f32_e32 v96, v99, v42
  4084: v_add_f32_e32 v97, v100, v46
  4088: v_cmp_gt_f32_e32 vcc_lo, 0, v39
  408c: v_mul_legacy_f32_e64 v92, 0x3d088889, v36 clamp      ; 0x3d088889=0.03333334f
  4098: s_mov_b32 s5, 0xb951b717                             ; 0xb951b717=-0.0002f
  40a0: v_add_f32_e32 v99, v71, v69
  40a4: v_mul_legacy_f32_e32 v100, 0x447a0000, v70           ; 0x447a0000=1000f
  40ac: v_cndmask_b32_e32 v95, v97, v96, vcc_lo
  40b0: v_fma_f32 v98, v92, s5, 0x3951b717                   ; 0x3951b717=0.0002f
  40bc: s_mov_b32 s5, exec_lo
  40c0: v_fma_f32 v92, v95, v95, v98
  40c8: v_sqrt_f32_e32 v95, v92
  40cc: v_mul_legacy_f32_e32 v92, 0x447a0000, v99            ; 0x447a0000=1000f
  40d4: v_cmpx_lt_f32_e32 0, v100
  40d8: s_cbranch_execz 0x115                                ; -> L_4530
  40dc: s_nop 0
  40e0: v_cndmask_b32_e32 v96, v96, v97, vcc_lo
  40e4: v_add_f32_e32 v97, v72, v70
  40e8: s_mov_b32 s6, exec_lo
  40ec: v_fmac_f32_e32 v98, v96, v96
  40f0: v_mul_legacy_f32_e32 v97, 0x447a0000, v97            ; 0x447a0000=1000f
  40f8: v_sqrt_f32_e32 v96, v98
  40fc: v_mul_legacy_f32_e32 v98, v96, v97
  4100: v_fmac_f32_e32 v98, v95, v92
  4104: v_mul_legacy_f32_e32 v99, 0x3ab4c9fa, v98            ; 0x3ab4c9fa=0.00137931f
  410c: v_mul_legacy_f32_e32 v100, 0x3b2ec33e, v98           ; 0x3b2ec33e=0.002666667f
  4114: v_ceil_f32_e32 v99, v99
  4118: v_floor_f32_e32 v100, v100
  411c: v_cvt_i32_f32_e32 v102, v99
  4120: v_cvt_i32_f32_e32 v100, v100
  4124: v_sub_nc_u32_e32 v99, -12, v102
  4128: v_add_nc_u32_e32 v99, v99, v100
  412c: v_max_i32_e32 v101, 0, v99
  4130: v_mov_b32_e32 v99, 0
  4134: v_sub_nc_u32_e32 v101, v100, v101
  4138: v_mov_b32_e32 v100, v99
  413c: v_mov_b32_e32 v103, v99
  4140: v_cmpx_le_i32_e32 v102, v101
  4144: s_cbranch_execz 0xe6                                 ; -> L_44e0
  4148: v_mov_b32_e32 v99, 0
  414c: v_mul_legacy_f32_e32 v104, 0x447a0000, v71           ; 0x447a0000=1000f
  4154: v_mul_legacy_f32_e32 v105, 0x447a0000, v72           ; 0x447a0000=1000f
  415c: s_mov_b32 s7, exec_lo
  4160: s_mov_b32 s12, exec_lo
  4164: v_mov_b32_e32 v100, v99
  4168: v_mov_b32_e32 v103, v99
  416c: s_branch 2                                           ; -> L_4178
L_4170:
  4170: s_and_b32 exec_lo, s13, s12
  4174: v_mov_b32_e32 v102, v106
L_4178:
  4178: v_cvt_f32_i32_e32 v107, v102
  417c: v_mul_legacy_f32_e32 v110, 0.5, v95
  4180: s_mov_b32 s13, exec_lo
  4184: v_rcp_iflag_f32_e32 v106, v107
  4188: v_mul_legacy_f32_e32 v106, v98, v106
  418c: v_rcp_f32_e32 v108, v106
  4190: v_mul_legacy_f32_e32 v109, 0x40c90fdb, v108          ; 0x40c90fdb=6.283185f
  4198: v_mul_legacy_f32_e32 v110, v110, v109
  419c: v_mul_legacy_f32_e32 v108, v110, v92
  41a0: v_mul_legacy_f32_e32 v111, v104, v110
  41a4: v_mov_b32_e32 v110, 1.0
  41a8: v_cmpx_le_f32_e64 0x38d1b717, |v111|                 ; 0x38d1b717=0.0001f
  41b4: s_nop 0
  41b8: v_mul_legacy_f32_e32 v110, 0.15915494, v111
  41bc: v_trunc_f32_e32 v110, v110
  41c0: v_fma_f32 v110, v111, 0.15915494, -v110
  41c8: v_rcp_f32_e32 v111, v111
  41cc: v_sin_f32_e32 v110, v110
  41d0: v_mul_legacy_f32_e32 v110, v110, v111
  41d4: s_nop 0
  41d8: s_mov_b32 exec_lo, s13
  41dc: v_mul_legacy_f32_e32 v111, 0.15915494, v108
  41e0: s_mov_b32 s13, exec_lo
  41e4: v_trunc_f32_e32 v111, v111
  41e8: v_fma_f32 v111, v108, 0.15915494, -v111
  41f0: v_sin_f32_e32 v111, v111
  41f4: v_cmpx_gt_f32_e64 0x38d1b717, |v111|                 ; 0x38d1b717=0.0001f
  4200: v_mul_legacy_f32_e32 v108, v110, v110
  4204: s_nop 0
  4208: s_andn2_b32 exec_lo, s13, exec_lo
  420c: s_nop 0
  4210: v_mul_legacy_f32_e32 v108, v108, v36
  4214: v_mul_legacy_f32_e32 v111, v111, v36
  4218: v_mul_legacy_f32_e32 v112, 0.15915494, v108
  421c: v_rcp_f32_e32 v111, v111
  4220: v_trunc_f32_e32 v112, v112
  4224: v_fma_f32 v108, v108, 0.15915494, -v112
  422c: v_sin_f32_e32 v108, v108
  4230: v_mul_legacy_f32_e32 v108, v108, v111
  4234: v_mul_legacy_f32_e32 v108, v108, v110
  4238: v_mul_legacy_f32_e32 v108, v108, v108
  423c: s_nop 0
  4240: s_mov_b32 exec_lo, s13
  4244: v_mul_legacy_f32_e32 v110, 0.5, v96
  4248: s_mov_b32 s13, exec_lo
  424c: v_mul_legacy_f32_e32 v109, v110, v109
  4250: v_mul_legacy_f32_e32 v110, v109, v97
  4254: v_mul_legacy_f32_e32 v111, v105, v109
  4258: v_mov_b32_e32 v109, 1.0
  425c: v_cmpx_le_f32_e64 0x38d1b717, |v111|                 ; 0x38d1b717=0.0001f
  4268: v_mul_legacy_f32_e32 v109, 0.15915494, v111
  426c: v_trunc_f32_e32 v109, v109
  4270: v_fma_f32 v109, v111, 0.15915494, -v109
  4278: v_rcp_f32_e32 v111, v111
  427c: v_sin_f32_e32 v109, v109
  4280: v_mul_legacy_f32_e32 v109, v109, v111
  4284: s_nop 0
  4288: s_mov_b32 exec_lo, s13
  428c: v_mul_legacy_f32_e32 v111, 0.15915494, v110
  4290: s_mov_b32 s13, exec_lo
  4294: v_trunc_f32_e32 v111, v111
  4298: v_fma_f32 v111, v110, 0.15915494, -v111
  42a0: v_sin_f32_e32 v111, v111
  42a4: v_cmpx_gt_f32_e64 0x38d1b717, |v111|                 ; 0x38d1b717=0.0001f
  42b0: v_mul_legacy_f32_e32 v109, v109, v109
  42b4: s_nop 0
  42b8: s_andn2_b32 exec_lo, s13, exec_lo
  42bc: s_nop 0
  42c0: v_mul_legacy_f32_e32 v110, v110, v36
  42c4: v_mul_legacy_f32_e32 v111, v111, v36
  42c8: v_mul_legacy_f32_e32 v112, 0.15915494, v110
  42cc: v_rcp_f32_e32 v111, v111
  42d0: v_trunc_f32_e32 v112, v112
  42d4: v_fma_f32 v110, v110, 0.15915494, -v112
  42dc: v_sin_f32_e32 v110, v110
  42e0: v_mul_legacy_f32_e32 v110, v110, v111
  42e4: v_mul_legacy_f32_e32 v109, v110, v109
  42e8: v_mul_legacy_f32_e32 v109, v109, v109
  42ec: s_nop 0
  42f0: s_mov_b32 exec_lo, s13
  42f4: v_mul_legacy_f32_e32 v108, v109, v108
  42f8: s_mov_b32 s13, exec_lo
  42fc: v_cmpx_le_f32_e32 0x38d1b717, v108                   ; 0x38d1b717=0.0001f
  4304: s_cbranch_execz 0x70                                 ; -> L_44c8
  4308: v_mov_b32_e32 v109, 0x3d7f9724                       ; 0x3d7f9724=0.0624f
  4310: v_cmp_gt_f32_e32 vcc_lo, 0x43dd0000, v106            ; 0x43dd0000=442f
  4318: v_mov_b32_e32 v111, 0x3cd844d0                       ; 0x3cd844d0=0.0264f
  4320: v_add_f32_e32 v112, 0xc415f333, v106                 ; 0xc415f333=-599.8f
  4328: v_mov_b32_e32 v113, 0x3d48b439                       ; 0x3d48b439=0.049f
  4330: v_add_f32_e32 v110, 0xc3dd0000, v106                 ; 0xc3dd0000=-442f
  4338: v_cndmask_b32_e32 v109, 0x3d1930be, v109, vcc_lo     ; 0x3d1930be=0.0374f
  4340: v_cmp_gt_f32_e32 vcc_lo, 0x4415f333, v106            ; 0x4415f333=599.8f
  4348: v_mov_b32_e32 v115, 0x3dad0e56                       ; 0x3dad0e56=0.0845f
  4350: v_add_f32_e32 v114, 0xc40e3333, v106                 ; 0xc40e3333=-568.8f
  4358: v_mov_b32_e32 v117, 0x3d1db22d                       ; 0x3d1db22d=0.0385f
  4360: v_mul_legacy_f32_e32 v109, v109, v110
  4364: v_cndmask_b32_e32 v111, 0x3d044d01, v111, vcc_lo     ; 0x3d044d01=0.0323f
  436c: v_cmp_gt_f32_e32 vcc_lo, 0x43fa8ccd, v106            ; 0x43fa8ccd=501.1f
  4374: v_add_f32_e32 v110, 0xc3fa8ccd, v106                 ; 0xc3fa8ccd=-501.1f
  437c: v_add_f32_e32 v116, 0xc404b99a, v106                 ; 0xc404b99a=-530.9f
  4384: v_mul_legacy_f32_e32 v109, v109, v109
  4388: v_mul_legacy_f32_e32 v111, v111, v112
  438c: v_cndmask_b32_e32 v113, 0x3d1c779a, v113, vcc_lo     ; 0x3d1c779a=0.0382f
  4394: v_mov_b32_e32 v112, 0x3cae7d56                       ; 0x3cae7d56=0.0213f
  439c: v_cmp_gt_f32_e32 vcc_lo, 0x440e3333, v106            ; 0x440e3333=568.8f
  43a4: v_mul_legacy_f32_e32 v109, 0xbf38aa3b, v109          ; 0xbf38aa3b=-0.7213475f
  43ac: v_mul_legacy_f32_e32 v111, v111, v111
  43b0: v_mul_legacy_f32_e32 v110, v113, v110
  43b4: v_mov_b32_e32 v113, 0x3d7b15b5                       ; 0x3d7b15b5=0.0613f
  43bc: v_cndmask_b32_e32 v112, 0x3cca57a8, v112, vcc_lo     ; 0x3cca57a8=0.0247f
  43c4: v_cmp_gt_f32_e32 vcc_lo, 0x43da8000, v106            ; 0x43da8000=437f
  43cc: v_mul_legacy_f32_e32 v111, 0xbf38aa3b, v111          ; 0xbf38aa3b=-0.7213475f
  43d4: v_exp_f32_e32 v109, v109
  43d8: v_mul_legacy_f32_e32 v110, v110, v110
  43dc: v_mul_legacy_f32_e32 v112, v112, v114
  43e0: v_cndmask_b32_e32 v115, 0x3ce3bcd3, v115, vcc_lo     ; 0x3ce3bcd3=0.0278f
  43e8: v_cmp_gt_f32_e32 vcc_lo, 0x4404b99a, v106            ; 0x4404b99a=530.9f
  43f0: v_add_f32_e32 v114, 0xc3da8000, v106                 ; 0xc3da8000=-437f
  43f8: v_mul_legacy_f32_e32 v107, v107, v36
  43fc: v_mul_legacy_f32_e32 v112, v112, v112
  4400: v_mul_legacy_f32_e32 v110, 0xbf38aa3b, v110          ; 0xbf38aa3b=-0.7213475f
  4408: v_cndmask_b32_e32 v113, 0x3d03e426, v113, vcc_lo     ; 0x3d03e426=0.0322f
  4410: v_cmp_gt_f32_e32 vcc_lo, 0x43e58000, v106            ; 0x43e58000=459f
  4418: v_mul_legacy_f32_e32 v114, v115, v114
  441c: v_add_f32_e32 v115, 0xc3e58000, v106                 ; 0xc3e58000=-459f
  4424: v_mul_legacy_f32_e32 v112, 0xbf38aa3b, v112          ; 0xbf38aa3b=-0.7213475f
  442c: v_mul_legacy_f32_e32 v113, v113, v116
  4430: v_cndmask_b32_e32 v106, 0x3d947ae1, v117, vcc_lo     ; 0x3d947ae1=0.0725f
  4438: v_mul_legacy_f32_e32 v114, v114, v114
  443c: v_exp_f32_e32 v111, v111
  4440: v_mul_legacy_f32_e32 v109, 0x3eb95810, v109          ; 0x3eb95810=0.362f
  4448: v_mul_legacy_f32_e32 v113, v113, v113
  444c: v_mul_legacy_f32_e32 v106, v106, v115
  4450: v_mul_legacy_f32_e32 v114, 0xbf38aa3b, v114          ; 0xbf38aa3b=-0.7213475f
  4458: v_exp_f32_e32 v112, v112
  445c: v_mul_legacy_f32_e32 v113, 0xbf38aa3b, v113          ; 0xbf38aa3b=-0.7213475f
  4464: v_mul_legacy_f32_e32 v106, v106, v106
  4468: v_exp_f32_e32 v114, v114
  446c: v_fmac_f32_e32 v109, 0x3f872b02, v111                ; 0x3f872b02=1.056f
  4474: v_mul_legacy_f32_e32 v106, 0xbf38aa3b, v106          ; 0xbf38aa3b=-0.7213475f
  447c: v_rcp_f32_e32 v107, v107
  4480: v_mul_legacy_f32_e32 v111, 0x3f522d0e, v112          ; 0x3f522d0e=0.821f
  4488: v_exp_f32_e32 v110, v110
  448c: v_mul_legacy_f32_e32 v112, 0x3f9bc6a8, v114          ; 0x3f9bc6a8=1.217f
  4494: v_exp_f32_e32 v113, v113
  4498: v_mul_legacy_f32_e32 v107, v108, v107
  449c: v_exp_f32_e32 v106, v106
  44a0: v_fmac_f32_e32 v109, 0xbd851eb8, v110                ; 0xbd851eb8=-0.065f
  44a8: v_fmac_f32_e32 v111, 0x3e926e98, v113                ; 0x3e926e98=0.286f
  44b0: v_fmac_f32_e32 v103, v107, v109
  44b4: v_fmac_f32_e32 v112, 0x3f2e5604, v106                ; 0x3f2e5604=0.681f
  44bc: v_fmac_f32_e32 v100, v107, v111
  44c0: v_fmac_f32_e32 v99, v112, v107
  44c4: s_nop 0
L_44c8:
  44c8: s_mov_b32 exec_lo, s13
  44cc: v_add_nc_u32_e32 v106, 1, v102
  44d0: s_mov_b32 s13, exec_lo
  44d4: v_cmpx_ge_i32_e32 v102, v101
  44d8: s_andn2_b32 s12, s12, exec_lo
  44dc: s_cbranch_scc1 -220                                  ; -> L_4170
L_44e0:
  44e0: s_mov_b32 exec_lo, s6
  44e4: v_mul_legacy_f32_e32 v95, 0x4097b921, v103           ; 0x4097b921=4.741349f
  44ec: v_mul_legacy_f32_e32 v98, 0xbf838df8, v103           ; 0xbf838df8=-1.02777f
  44f4: v_mul_legacy_f32_e32 v92, 0x3c2d9c86, v103           ; 0x3c2d9c86=0.0105964f
  44fc: v_fmac_f32_e32 v95, 0xbfe6690e, v100                 ; 0xbfe6690e=-1.800081f
  4504: v_fmac_f32_e32 v98, 0x40367059, v100                 ; 0x40367059=2.850607f
  450c: v_fmac_f32_e32 v92, 0xbcf0c2e1, v100                 ; 0xbcf0c2e1=-0.0293898f
  4514: v_fmac_f32_e32 v95, 0xbf70f6ea, v99                  ; 0xbf70f6ea=-0.9412676f
  451c: v_fmac_f32_e32 v98, 0x3e356a2a, v99                  ; 0x3e356a2a=0.1771628f
  4524: v_fmac_f32_e32 v92, 0x400133ea, v99                  ; 0x400133ea=2.018794f
  452c: s_nop 0
L_4530:
  4530: s_andn2_b32 exec_lo, s5, exec_lo
  4534: s_cbranch_execz 0xbc                                 ; -> L_4828
  4538: v_mul_legacy_f32_e32 v95, v95, v92
  453c: s_mov_b32 s6, exec_lo
  4540: v_mul_legacy_f32_e32 v96, 0x3ab4c9fa, v95            ; 0x3ab4c9fa=0.00137931f
  4548: v_mul_legacy_f32_e32 v97, 0x3b2ec33e, v95            ; 0x3b2ec33e=0.002666667f
  4550: v_ceil_f32_e32 v96, v96
  4554: v_floor_f32_e32 v97, v97
  4558: v_cvt_i32_f32_e32 v99, v96
  455c: v_cvt_i32_f32_e32 v97, v97
  4560: v_sub_nc_u32_e32 v96, -12, v99
  4564: v_add_nc_u32_e32 v96, v96, v97
  4568: v_max_i32_e32 v98, 0, v96
  456c: v_mov_b32_e32 v96, 0
  4570: v_sub_nc_u32_e32 v98, v97, v98
  4574: v_mov_b32_e32 v97, v96
  4578: v_mov_b32_e32 v100, v96
  457c: v_cmpx_le_i32_e32 v99, v98
  4580: s_cbranch_execz 0x95                                 ; -> L_47d8
  4584: s_nop 0
  4588: v_rcp_f32_e32 v92, v92
  458c: v_mul_legacy_f32_e32 v96, 0x4544597c, v71            ; 0x4544597c=3141.593f
  4594: s_mov_b32 s7, exec_lo
  4598: s_mov_b32 s12, exec_lo
  459c: v_mul_legacy_f32_e32 v92, v96, v92
  45a0: v_mov_b32_e32 v96, 0
  45a4: v_mov_b32_e32 v97, v96
  45a8: v_mov_b32_e32 v100, v96
  45ac: s_branch 2                                           ; -> L_45b8
L_45b0:
  45b0: s_and_b32 exec_lo, s13, s12
  45b4: v_mov_b32_e32 v99, v101
L_45b8:
  45b8: v_cvt_f32_i32_e32 v103, v99
  45bc: s_mov_b32 s13, exec_lo
  45c0: v_rcp_iflag_f32_e32 v101, v103
  45c4: v_mul_legacy_f32_e32 v104, v103, v92
  45c8: v_mul_legacy_f32_e32 v102, v95, v101
  45cc: v_mov_b32_e32 v101, 1.0
  45d0: v_cmpx_le_f32_e64 0x38d1b717, |v104|                 ; 0x38d1b717=0.0001f
  45dc: s_nop 0
  45e0: v_mul_legacy_f32_e32 v101, 0.15915494, v104
  45e4: v_trunc_f32_e32 v101, v101
  45e8: v_fma_f32 v101, v104, 0.15915494, -v101
  45f0: v_rcp_f32_e32 v104, v104
  45f4: v_sin_f32_e32 v101, v101
  45f8: v_mul_legacy_f32_e32 v101, v101, v104
  45fc: s_nop 0
  4600: s_mov_b32 exec_lo, s13
  4604: v_mov_b32_e32 v104, 0x3d7f9724                       ; 0x3d7f9724=0.0624f
  460c: v_cmp_gt_f32_e32 vcc_lo, 0x43dd0000, v102            ; 0x43dd0000=442f
  4614: v_mov_b32_e32 v106, 0x3cd844d0                       ; 0x3cd844d0=0.0264f
  461c: v_add_f32_e32 v107, 0xc415f333, v102                 ; 0xc415f333=-599.8f
  4624: v_mov_b32_e32 v108, 0x3d48b439                       ; 0x3d48b439=0.049f
  462c: v_add_f32_e32 v105, 0xc3dd0000, v102                 ; 0xc3dd0000=-442f
  4634: v_cndmask_b32_e32 v104, 0x3d1930be, v104, vcc_lo     ; 0x3d1930be=0.0374f
  463c: v_cmp_gt_f32_e32 vcc_lo, 0x4415f333, v102            ; 0x4415f333=599.8f
  4644: v_mov_b32_e32 v110, 0x3dad0e56                       ; 0x3dad0e56=0.0845f
  464c: v_add_f32_e32 v109, 0xc40e3333, v102                 ; 0xc40e3333=-568.8f
  4654: v_mov_b32_e32 v112, 0x3d1db22d                       ; 0x3d1db22d=0.0385f
  465c: v_mul_legacy_f32_e32 v104, v104, v105
  4660: v_cndmask_b32_e32 v106, 0x3d044d01, v106, vcc_lo     ; 0x3d044d01=0.0323f
  4668: v_cmp_gt_f32_e32 vcc_lo, 0x43fa8ccd, v102            ; 0x43fa8ccd=501.1f
  4670: v_add_f32_e32 v105, 0xc3fa8ccd, v102                 ; 0xc3fa8ccd=-501.1f
  4678: v_add_f32_e32 v111, 0xc404b99a, v102                 ; 0xc404b99a=-530.9f
  4680: v_mul_legacy_f32_e32 v104, v104, v104
  4684: v_mul_legacy_f32_e32 v106, v106, v107
  4688: v_cndmask_b32_e32 v108, 0x3d1c779a, v108, vcc_lo     ; 0x3d1c779a=0.0382f
  4690: v_mov_b32_e32 v107, 0x3cae7d56                       ; 0x3cae7d56=0.0213f
  4698: v_cmp_gt_f32_e32 vcc_lo, 0x440e3333, v102            ; 0x440e3333=568.8f
  46a0: v_mul_legacy_f32_e32 v104, 0xbf38aa3b, v104          ; 0xbf38aa3b=-0.7213475f
  46a8: v_mul_legacy_f32_e32 v106, v106, v106
  46ac: v_mul_legacy_f32_e32 v105, v108, v105
  46b0: v_mov_b32_e32 v108, 0x3d7b15b5                       ; 0x3d7b15b5=0.0613f
  46b8: v_cndmask_b32_e32 v107, 0x3cca57a8, v107, vcc_lo     ; 0x3cca57a8=0.0247f
  46c0: v_cmp_gt_f32_e32 vcc_lo, 0x43da8000, v102            ; 0x43da8000=437f
  46c8: v_mul_legacy_f32_e32 v106, 0xbf38aa3b, v106          ; 0xbf38aa3b=-0.7213475f
  46d0: v_exp_f32_e32 v104, v104
  46d4: v_mul_legacy_f32_e32 v105, v105, v105
  46d8: v_mul_legacy_f32_e32 v107, v107, v109
  46dc: v_cndmask_b32_e32 v110, 0x3ce3bcd3, v110, vcc_lo     ; 0x3ce3bcd3=0.0278f
  46e4: v_cmp_gt_f32_e32 vcc_lo, 0x4404b99a, v102            ; 0x4404b99a=530.9f
  46ec: v_add_f32_e32 v109, 0xc3da8000, v102                 ; 0xc3da8000=-437f
  46f4: v_mul_legacy_f32_e32 v103, v103, v36
  46f8: v_mul_legacy_f32_e32 v107, v107, v107
  46fc: v_mul_legacy_f32_e32 v105, 0xbf38aa3b, v105          ; 0xbf38aa3b=-0.7213475f
  4704: v_cndmask_b32_e32 v108, 0x3d03e426, v108, vcc_lo     ; 0x3d03e426=0.0322f
  470c: v_cmp_gt_f32_e32 vcc_lo, 0x43e58000, v102            ; 0x43e58000=459f
  4714: v_mul_legacy_f32_e32 v109, v110, v109
  4718: v_add_f32_e32 v110, 0xc3e58000, v102                 ; 0xc3e58000=-459f
  4720: v_mul_legacy_f32_e32 v107, 0xbf38aa3b, v107          ; 0xbf38aa3b=-0.7213475f
  4728: v_mul_legacy_f32_e32 v108, v108, v111
  472c: v_cndmask_b32_e32 v102, 0x3d947ae1, v112, vcc_lo     ; 0x3d947ae1=0.0725f
  4734: v_mul_legacy_f32_e32 v109, v109, v109
  4738: v_exp_f32_e32 v106, v106
  473c: v_mul_legacy_f32_e32 v104, 0x3eb95810, v104          ; 0x3eb95810=0.362f
  4744: v_mul_legacy_f32_e32 v108, v108, v108
  4748: v_mul_legacy_f32_e32 v102, v102, v110
  474c: v_mul_legacy_f32_e32 v109, 0xbf38aa3b, v109          ; 0xbf38aa3b=-0.7213475f
  4754: v_exp_f32_e32 v107, v107
  4758: v_mul_legacy_f32_e32 v101, v101, v101
  475c: v_mul_legacy_f32_e32 v108, 0xbf38aa3b, v108          ; 0xbf38aa3b=-0.7213475f
  4764: v_mul_legacy_f32_e32 v102, v102, v102
  4768: s_mov_b32 s13, exec_lo
  476c: v_exp_f32_e32 v109, v109
  4770: v_fmac_f32_e32 v104, 0x3f872b02, v106                ; 0x3f872b02=1.056f
  4778: v_mul_legacy_f32_e32 v102, 0xbf38aa3b, v102          ; 0xbf38aa3b=-0.7213475f
  4780: v_exp_f32_e32 v105, v105
  4784: v_mul_legacy_f32_e32 v106, 0x3f522d0e, v107          ; 0x3f522d0e=0.821f
  478c: v_rcp_f32_e32 v103, v103
  4790: v_mul_legacy_f32_e32 v107, 0x3f9bc6a8, v109          ; 0x3f9bc6a8=1.217f
  4798: v_exp_f32_e32 v108, v108
  479c: v_fmac_f32_e32 v104, 0xbd851eb8, v105                ; 0xbd851eb8=-0.065f
  47a4: v_exp_f32_e32 v102, v102
  47a8: v_mul_legacy_f32_e32 v101, v101, v103
  47ac: v_fmac_f32_e32 v106, 0x3e926e98, v108                ; 0x3e926e98=0.286f
  47b4: v_fmac_f32_e32 v100, v101, v104
  47b8: v_fmac_f32_e32 v107, 0x3f2e5604, v102                ; 0x3f2e5604=0.681f
  47c0: v_fmac_f32_e32 v97, v101, v106
  47c4: v_fmac_f32_e32 v96, v107, v101
  47c8: v_add_nc_u32_e32 v101, 1, v99
  47cc: v_cmpx_ge_i32_e32 v99, v98
  47d0: s_andn2_b32 s12, s12, exec_lo
  47d4: s_cbranch_scc1 -138                                  ; -> L_45b0
L_47d8:
  47d8: s_mov_b32 exec_lo, s6
  47dc: v_mul_legacy_f32_e32 v95, 0x4097b921, v100           ; 0x4097b921=4.741349f
  47e4: v_mul_legacy_f32_e32 v98, 0xbf838df8, v100           ; 0xbf838df8=-1.02777f
  47ec: v_mul_legacy_f32_e32 v92, 0x3c2d9c86, v100           ; 0x3c2d9c86=0.0105964f
  47f4: v_fmac_f32_e32 v95, 0xbfe6690e, v97                  ; 0xbfe6690e=-1.800081f
  47fc: v_fmac_f32_e32 v98, 0x40367059, v97                  ; 0x40367059=2.850607f
  4804: v_fmac_f32_e32 v92, 0xbcf0c2e1, v97                  ; 0xbcf0c2e1=-0.0293898f
  480c: v_fmac_f32_e32 v95, 0xbf70f6ea, v96                  ; 0xbf70f6ea=-0.9412676f
  4814: v_fmac_f32_e32 v98, 0x3e356a2a, v96                  ; 0x3e356a2a=0.1771628f
  481c: v_fmac_f32_e32 v92, 0x400133ea, v96                  ; 0x400133ea=2.018794f
  4824: s_nop 0
L_4828:
  4828: s_mov_b32 exec_lo, s5
  482c: v_mul_legacy_f32_e32 v96, v82, v31
  4830: v_max_f32_e64 v97, v98, v98 clamp
  4838: v_sub_f32_e32 v98, 1.0, v78
  483c: v_add_f32_e32 v89, 1.0, v89
  4840: v_mul_legacy_f32_e32 v99, 0x421de9e7, v20            ; 0x421de9e7=39.47842f
  4848: v_max_f32_e32 v96, 0x3c23d70a, v96                   ; 0x3c23d70a=0.01f
  4850: v_max_f32_e64 v95, v95, v95 clamp
  4858: v_fma_f32 v100, v98, v19, v78
  4860: v_fma_f32 v101, v98, v18, v78
  4868: v_fmac_f32_e32 v78, v98, v17
  486c: v_rcp_f32_e32 v96, v96
  4870: v_mul_legacy_f32_e32 v98, v99, v12
  4874: v_mul_legacy_f32_e32 v89, v89, v89
  4878: v_mul_legacy_f32_e32 v99, v100, v100
  487c: v_mul_legacy_f32_e32 v78, v78, v78
  4880: v_mul_legacy_f32_e32 v100, v101, v101
  4884: v_mul_legacy_f32_e32 v82, v98, v82
  4888: v_max_f32_e64 v92, v92, v92 clamp
  4890: v_mul_legacy_f32_e32 v98, v99, v91
  4894: v_mul_legacy_f32_e32 v78, v78, v94
  4898: v_mul_legacy_f32_e32 v89, v89, v96
  489c: v_mul_legacy_f32_e32 v96, v100, v93
  48a0: v_mul_legacy_f32_e32 v95, v98, v95
  48a4: v_mul_legacy_f32_e32 v78, v78, v92
  48a8: v_mul_legacy_f32_e32 v82, v82, v89
  48ac: v_mul_legacy_f32_e32 v89, v96, v97
  48b0: v_fmac_f32_e32 v85, v95, v82
  48b4: v_fmac_f32_e32 v84, v89, v82
  48b8: v_fmac_f32_e32 v81, v78, v82
  48bc: s_nop 0
L_48c0:
  48c0: s_mov_b32 exec_lo, s4
  48c4: v_mul_legacy_f32_e32 v76, v76, v88
  48c8: v_fmac_f32_e32 v60, v90, v86
  48cc: v_fmac_f32_e32 v59, v87, v86
  48d0: v_fmac_f32_e32 v58, v77, v86
  48d4: v_fmac_f32_e32 v66, v85, v83
  48d8: v_fma_f32 v78, v80, v79, v76
  48e0: v_fma_f32 v75, v75, v79, v76
  48e8: v_fmac_f32_e32 v76, v74, v79
  48ec: v_fmac_f32_e32 v65, v84, v83
  48f0: v_fmac_f32_e32 v64, v81, v83
  48f4: v_fmac_f32_e32 v63, v78, v91
  48f8: v_fmac_f32_e32 v62, v75, v93
  48fc: v_fmac_f32_e32 v61, v76, v94
L_4900:
  4900: s_mov_b32 exec_lo, s62
  4904: s_xor_b32 s3, s61, s60
  4908: s_cmp_eq_u32 s60, s61
  490c: s_cbranch_scc0 -3046                                 ; -> L_1978
L_4910:
  4910: s_cmp_gt_u32 s58, s57
  4914: s_cbranch_scc0 -3082                                 ; -> L_18f0
  4918: s_branch 5                                           ; -> L_4930
L_491c:
  491c: v_mov_b32_e32 v59, v58
  4920: v_mov_b32_e32 v60, v58
  4924: v_mov_b32_e32 v64, v58
  4928: v_mov_b32_e32 v65, v58
  492c: v_mov_b32_e32 v66, v58
L_4930:
  4930: s_mov_b32 exec_lo, s56
  4934: s_load_dwordx4 s[4:7], s[10:11], 0x80
  493c: s_load_dwordx4 s[12:15], s[8:9], 0x2a0
  4944: s_load_dwordx8 s[20:27], s[8:9], 0x720
  494c: s_mov_b32 s31, 0
  4950: s_brev_b32 s30, 40
  4954: s_mov_b32 s29, 0xc00000
  495c: s_movk_i32 s28, 0x92
  4960: v_sub_f32_e32 v37, v32, v17
  4964: v_sub_f32_e32 v38, v32, v18
  4968: v_sub_f32_e32 v32, v32, v19
  496c: s_waitcnt lgkmcnt(0)
  4970: s_buffer_load_dwordx2 s[10:11], s[12:15], null
  4978: s_buffer_load_dwordx2 s[0:1], s[4:7], 76
  4980: s_load_dwordx8 s[12:19], s[8:9], 0x1080
  4988: s_mov_b32 s7, 0
  498c: s_mov_b32 s6, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  4994: s_mov_b32 s5, 0xc00000
  499c: s_movk_i32 s4, 0x92
  49a0: s_waitcnt lgkmcnt(0)
  49a4: v_mul_legacy_f32_e32 v45, s0, v16
  49a8: v_mul_legacy_f32_e32 v46, s1, v15
  49ac: image_sample_lz v[27:29], [v31,v30], s[12:19], s[4:7] dmask:0x7 dim:SQ_RSRC_IMG_2D
  49b8: v_nop
  49bc: s_mov_b32 s15, 0
  49c0: s_mov_b32 s14, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  49c8: s_mov_b32 s13, 0xc00000
  49d0: image_sample_lz v[21:23], v[45:46], s[20:27], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  49d8: v_nop
  49dc: s_load_dwordx8 s[20:27], s[8:9], 0xfc0
  49e4: s_movk_i32 s12, 0x92
  49e8: s_waitcnt lgkmcnt(0)
  49ec: image_sample_lz v[33:35], v[45:46], s[20:27], s[12:15] dmask:0x7 dim:SQ_RSRC_IMG_2D
  49f4: s_waitcnt vmcnt(2)
  49f8: v_rcp_f32_e32 v12, v28
  49fc: v_fma_f32 v16, -v28, v17, 1.0
  4a04: v_fma_f32 v40, -v28, v18, 1.0
  4a0c: v_fma_f32 v41, -v28, v19, 1.0
  4a14: s_waitcnt vmcnt(1)
  4a18: v_mul_legacy_f32_e32 v15, s10, v22
  4a1c: v_mul_legacy_f32_e32 v47, s10, v21
  4a20: v_mul_legacy_f32_e32 v42, s10, v23
  4a24: v_mul_legacy_f32_e32 v43, v28, v19
  4a28: v_mul_legacy_f32_e32 v44, v28, v18
  4a2c: v_mul_legacy_f32_e32 v36, 0x3f372474, v15            ; 0x3f372474=0.7154f
  4a34: v_mul_legacy_f32_e32 v28, v28, v17
  4a38: v_add_f32_e32 v12, -1.0, v12
  4a3c: v_fmac_f32_e64 v41, -v27, v32
  4a44: v_fmac_f32_e64 v40, -v27, v38
  4a4c: v_fmac_f32_e32 v36, 0x3e59999a, v47                  ; 0x3e59999a=0.2125f
  4a54: v_fmac_f32_e64 v16, -v27, v37
  4a5c: v_fmac_f32_e32 v44, v27, v38
  4a60: v_fma_f32 v18, v12, v18, 1.0
  4a68: v_fmac_f32_e32 v43, v27, v32
  4a6c: v_fmac_f32_e32 v36, 0x3d93a92a, v42                  ; 0x3d93a92a=0.0721f
  4a74: v_fma_f32 v17, v12, v17, 1.0
  4a7c: v_fmac_f32_e32 v28, v27, v37
  4a80: v_mul_legacy_f32_e32 v38, v16, v29
  4a84: v_fma_f32 v12, v12, v19, 1.0
  4a8c: v_fma_f32 v22, v22, -s10, v36
  4a94: v_fma_f32 v20, v21, -s10, v36
  4a9c: v_fmac_f32_e64 v36, -s10, v23
  4aa4: v_mul_legacy_f32_e32 v39, v41, v29
  4aa8: v_mul_legacy_f32_e32 v32, v40, v29
  4aac: v_and_b32_e32 v19, 3, v7
  4ab0: s_waitcnt vmcnt(0)
  4ab4: v_mul_legacy_f32_e32 v27, v38, v35
  4ab8: v_mul_legacy_f32_e32 v18, v18, v44
  4abc: v_fmac_f32_e32 v15, v22, v13
  4ac0: v_mul_legacy_f32_e32 v29, v32, v34
  4ac4: v_mul_legacy_f32_e32 v23, v39, v33
  4ac8: v_cmp_eq_u32_e32 vcc_lo, 1, v19
  4acc: v_mul_legacy_f32_e32 v32, v12, v43
  4ad0: v_mul_legacy_f32_e32 v28, v17, v28
  4ad4: v_fmac_f32_e32 v42, v36, v13
  4ad8: v_fmac_f32_e32 v47, v20, v13
  4adc: v_mul_legacy_f32_e32 v34, s10, v23
  4ae0: v_cndmask_b32_e64 v12, 0, 1, vcc_lo
  4ae8: v_mul_legacy_f32_e32 v38, s10, v27
  4aec: v_mul_legacy_f32_e32 v19, s10, v29
  4af0: v_mul_legacy_f32_e32 v21, v28, v42
  4af4: v_mul_legacy_f32_e32 v18, v18, v15
  4af8: v_mul_legacy_f32_e32 v23, v32, v47
  4afc: s_xor_b32 s10, s2, -1
  4b00: s_and_saveexec_b32 s4, s10
  4b04: s_cbranch_execz 17                                   ; -> L_4b4c
  4b08: s_load_dwordx4 s[0:3], s[8:9], 0x540
  4b10: s_waitcnt lgkmcnt(0)
  4b14: buffer_load_dword v15, v6, s[0:3], 0 idxen offset:12
  4b1c: v_nop
  4b20: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  4b28: s_waitcnt vmcnt(0)
  4b2c: v_lshrrev_b32_e32 v15, 16, v15
  4b30: s_waitcnt lgkmcnt(0)
  4b34: buffer_load_dword v15, v15, s[0:3], 0 idxen offset:4
  4b3c: s_waitcnt vmcnt(0)
  4b40: v_lshrrev_b32_e32 v15, 1, v15
  4b44: v_and_or_b32 v12, v15, 1, v12
L_4b4c:
  4b4c: s_mov_b32 exec_lo, s4
  4b50: s_mov_b32 s16, exec_lo
  4b54: v_cmpx_ne_u32_e32 0, v12
  4b58: s_cbranch_execz 43                                   ; -> L_4c08
  4b5c: s_load_dwordx4 s[12:15], s[8:9], 0x580
  4b64: v_sub_f32_e64 v12, 1.0, v31 clamp
  4b6c: v_log_f32_e32 v12, v12
  4b70: s_waitcnt lgkmcnt(0)
  4b74: s_buffer_load_dwordx4 s[0:3], s[12:15], 0x90
  4b7c: s_buffer_load_dwordx4 s[4:7], s[12:15], 0xa4
  4b84: s_waitcnt lgkmcnt(0)
  4b88: v_rcp_f32_e32 v15, s0
  4b8c: v_mul_legacy_f32_e32 v12, s3, v12
  4b90: s_buffer_load_dword s0, s[12:15], 24
  4b98: v_sub_f32_e64 v24, s2, s1
  4ba0: v_sub_f32_e64 v27, s5, s4
  4ba8: s_buffer_load_dwordx4 s[12:15], s[12:15], null
  4bb0: v_exp_f32_e32 v12, v12
  4bb4: v_add_f32_e64 v28, s6, v8 clamp
  4bbc: v_mul_legacy_f32_e64 v15, v5, v15 clamp
  4bc4: v_fma_f32 v15, v24, v15, s1
  4bcc: v_fma_f32 v12, v27, v12, s4
  4bd4: v_mul_legacy_f32_e32 v15, v28, v15
  4bd8: v_mul_legacy_f32_e32 v12, v15, v12
  4bdc: s_waitcnt lgkmcnt(0)
  4be0: v_mul_legacy_f32_e32 v12, s0, v12
  4be4: v_mul_legacy_f32_e32 v29, s12, v12
  4be8: v_mul_legacy_f32_e32 v24, s13, v12
  4bec: v_mul_legacy_f32_e32 v12, s14, v12
  4bf0: v_fmac_f32_e32 v34, v29, v34
  4bf4: v_fmac_f32_e32 v19, v24, v19
  4bf8: v_fmac_f32_e32 v38, v12, v38
  4bfc: v_fmac_f32_e32 v23, v29, v23
  4c00: v_fmac_f32_e32 v18, v24, v18
  4c04: v_fmac_f32_e32 v21, v12, v21
L_4c08:
  4c08: s_mov_b32 exec_lo, s16
  4c0c: s_load_dwordx4 s[0:3], s[8:9], 0x2c0
  4c14: v_and_b32_e32 v24, 7, v7
  4c18: v_add_f32_e32 v12, v34, v63
  4c1c: v_add_f32_e32 v42, v19, v62
  4c20: v_add_f32_e32 v7, v38, v61
  4c24: v_add_f32_e32 v18, v18, v65
  4c28: v_cmp_eq_u32_e32 vcc_lo, 6, v24
  4c2c: v_fmac_f32_e32 v12, v34, v57
  4c30: v_fmac_f32_e32 v42, v19, v57
  4c34: v_fmac_f32_e32 v7, v38, v57
  4c38: v_add_f32_e32 v19, v23, v66
  4c3c: v_add_f32_e32 v17, v21, v64
  4c40: s_waitcnt lgkmcnt(0)
  4c44: s_buffer_load_dword s14, s[0:3], 0x228
  4c4c: s_waitcnt lgkmcnt(0)
  4c50: s_mov_b32 null, 0
  4c54: v_cmp_le_f32_e64 s0, s14, 0
  4c5c: s_or_b32 s0, vcc_lo, s0
  4c60: s_xor_b32 s0, s0, -1
  4c64: s_and_saveexec_b32 s15, s0
  4c68: s_cbranch_execz 0x71                                 ; -> L_4e30
  4c6c: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  4c74: s_waitcnt lgkmcnt(0)
  4c78: s_buffer_load_dwordx2 s[12:13], s[0:3], 0x210
  4c80: s_load_dwordx8 s[0:7], s[8:9], 0x10c0
  4c88: s_waitcnt lgkmcnt(0)
  4c8c: v_cvt_f32_u32_e32 v15, s12
  4c90: v_cvt_f32_u32_e32 v23, s13
  4c94: v_mul_legacy_f32_e32 v16, v15, v45
  4c98: v_mul_legacy_f32_e32 v20, v23, v46
  4c9c: v_cvt_u32_f32_e32 v21, v16
  4ca0: v_cvt_u32_f32_e32 v22, v20
  4ca4: image_load v[27:29], v[21:22], s[0:7] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  4cac: v_nop
  4cb0: s_mov_b32 s4, exec_lo
  4cb4: s_waitcnt vmcnt(0)
  4cb8: v_fma_f32 v33, v28, 2.0, -1.0
  4cc0: v_fma_f32 v34, v27, 2.0, -1.0
  4cc8: v_fma_f32 v38, v29, 2.0, -1.0
  4cd0: v_mul_legacy_f32_e32 v23, v33, v33
  4cd4: v_fmac_f32_e32 v23, v34, v34
  4cd8: v_fmac_f32_e32 v23, v38, v38
  4cdc: v_sqrt_f32_e64 v15, v23 clamp
  4ce4: v_cmpx_gt_f32_e32 1.0, v15
  4ce8: s_cbranch_execz 81                                   ; -> L_4e30
  4cec: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  4cf4: v_max_f32_e32 v20, 0x38d1b717, v15                   ; 0x38d1b717=0.0001f
  4cfc: s_mov_b32 s5, 0xc0490fdb                             ; 0xc0490fdb=-3.141593f
  4d04: v_rsq_f32_e32 v23, v23
  4d08: v_rcp_f32_e32 v20, v20
  4d0c: v_mul_legacy_f32_e32 v24, v23, v33
  4d10: v_fmac_f32_e64 v10, -v23, v33
  4d18: v_mul_legacy_f32_e32 v22, v23, v34
  4d1c: v_fmac_f32_e64 v9, -v23, v34
  4d24: v_fmac_f32_e64 v8, -v23, v38
  4d2c: v_fmac_f32_e32 v24, v10, v15
  4d30: v_mul_legacy_f32_e32 v10, v23, v38
  4d34: v_fmac_f32_e32 v22, v9, v15
  4d38: s_waitcnt lgkmcnt(0)
  4d3c: s_buffer_load_dwordx4 s[0:3], s[0:3], 68
  4d44: s_waitcnt lgkmcnt(0)
  4d48: s_mov_b32 s3, 0xbf32b8b7                             ; 0xbf32b8b7=-0.698131f
  4d50: v_mul_legacy_f32_e32 v9, v24, v24
  4d54: v_fmac_f32_e32 v10, v8, v15
  4d58: v_fmac_f32_e32 v9, v22, v22
  4d5c: v_fmac_f32_e32 v9, v10, v10
  4d60: v_rsq_f32_e32 v27, v9
  4d64: v_sub_f32_e64 v23, s2, s1
  4d6c: v_mul_legacy_f32_e32 v9, v24, v27
  4d70: v_mul_legacy_f32_e32 v31, v22, v27
  4d74: v_max_f32_e32 v22, 0x3dcccccd, v30                   ; 0x3dcccccd=0.1f
  4d7c: v_mul_legacy_f32_e32 v8, v10, v27
  4d80: v_mul_legacy_f32_e32 v9, v9, v26
  4d84: v_sub_f32_e32 v10, v22, v15
  4d88: v_fmac_f32_e32 v9, v31, v14
  4d8c: v_add_f32_e32 v14, v22, v15
  4d90: v_mul_legacy_f32_e64 v16, 0x40490fdb, |v10|          ; 0x40490fdb=3.141593f
  4d9c: v_fmac_f32_e32 v9, v8, v25
  4da0: v_rcp_f32_e32 v8, v23
  4da4: v_fma_f32 v14, 0x40490fdb, v14, -v16                 ; 0x40490fdb=3.141593f
  4db0: v_mul_legacy_f32_e32 v9, v9, v20
  4db4: v_mul_legacy_f32_e32 v16, v9, v9
  4db8: v_readfirstlane_b32 s2, v8
  4dbc: v_fma_f32 v8, |v10|, s5, 0x3fc90fdb                  ; 0x3fc90fdb=1.570796f
  4dc8: v_rcp_f32_e32 v10, v14
  4dcc: v_fma_f32 v14, v16, s3, 0xbf5f66e8                   ; 0xbf5f66e8=-0.872664f
  4dd8: s_and_b32 s3, s2, 0x7fffffff
  4de0: v_cmp_class_f32_e64 vcc_lo, s2, 0x204
  4dec: v_mov_b32_e32 v16, s3
  4df0: v_fmac_f32_e32 v8, v14, v9
  4df4: v_cndmask_b32_e32 v9, s2, v16, vcc_lo
  4df8: v_mad_legacy_f32 v8, -v8, v10, 1.0 clamp
  4e00: v_fma_f32 v10, -s0, v30, s14
  4e08: v_subrev_f32_e32 v8, s1, v8
  4e0c: v_mul_legacy_f32_e64 v8, v9, v8 clamp
  4e14: v_max_f32_e32 v9, 0, v10
  4e18: v_add_f32_e32 v8, -1.0, v8
  4e1c: v_fma_f32 v8, v9, v8, 1.0
  4e24: v_mul_legacy_f32_e32 v19, v8, v19
  4e28: v_mul_legacy_f32_e32 v18, v8, v18
  4e2c: v_mul_legacy_f32_e32 v17, v8, v17
L_4e30:
  4e30: s_mov_b32 exec_lo, s15
  4e34: v_add_f32_e32 v8, v19, v60
  4e38: v_add_f32_e32 v9, v18, v59
  4e3c: v_add_f32_e32 v27, v17, v58
  4e40: s_and_saveexec_b32 s10, s10
  4e44: s_cbranch_execz 0x64                                 ; -> L_4fd8
  4e48: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  4e50: s_load_dwordx4 s[4:7], s[8:9], 0x540
  4e58: s_load_dwordx4 s[12:15], s[8:9], 0x1640
  4e60: s_waitcnt lgkmcnt(0)
  4e64: buffer_load_dword v6, v6, s[4:7], 0 idxen offset:12
  4e6c: v_nop
  4e70: s_buffer_load_dword s4, s[12:15], 0x1ec
  4e78: s_mov_b32 s12, exec_lo
  4e7c: s_waitcnt lgkmcnt(0)
  4e80: v_sub_f32_e64 v17, 1.0, s4
  4e88: s_waitcnt vmcnt(0)
  4e8c: v_lshrrev_b32_e32 v14, 16, v6
  4e90: buffer_load_dword v16, v14, s[0:3], 0 idxen offset:4
  4e98: s_waitcnt vmcnt(0)
  4e9c: v_cvt_f32_ubyte3_e32 v6, v16
  4ea0: v_mul_legacy_f32_e32 v6, 0x3b808081, v6              ; 0x3b808081=0.003921569f
  4ea8: v_mul_legacy_f32_e32 v6, v17, v6
  4eac: v_cmpx_ne_u32_e32 0, v6
  4eb0: s_cbranch_execz 73                                   ; -> L_4fd8
  4eb4: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  4ebc: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  4ec4: v_lshrrev_b32_e32 v16, 2, v16
  4ec8: v_and_b32_e32 v16, 14, v16
  4ecc: v_add_nc_u32_e32 v16, 14, v16
  4ed0: s_waitcnt lgkmcnt(0)
  4ed4: buffer_load_dword v14, v14, s[0:3], 0 idxen offset:20
  4edc: buffer_load_dwordx3 v[23:25], v16, s[4:7], 0 idxen
  4ee4: v_nop
  4ee8: s_load_dwordx4 s[0:3], s[8:9], 0x300
  4ef0: s_waitcnt lgkmcnt(0)
  4ef4: s_buffer_load_dword s13, s[0:3], 0x608
  4efc: s_buffer_load_dwordx4 s[0:3], s[4:7], 0xb0
  4f04: s_buffer_load_dwordx4 s[4:7], s[4:7], 0xd0
  4f0c: s_waitcnt lgkmcnt(0)
  4f10: v_fma_f32 v5, s4, v5, s5
  4f18: s_waitcnt vmcnt(1)
  4f1c: v_add_f32_e32 v11, v14, v11
  4f20: v_mul_legacy_f32_e64 v14, s0, s13
  4f28: s_waitcnt vmcnt(0)
  4f2c: v_mul_legacy_f32_e32 v16, v23, v6
  4f30: v_mul_legacy_f32_e32 v17, v24, v6
  4f34: v_mul_legacy_f32_e32 v6, v25, v6
  4f38: v_add_f32_e32 v11, v14, v11
  4f3c: v_mul_legacy_f32_e32 v14, 0.15915494, v11
  4f40: v_trunc_f32_e32 v14, v14
  4f44: v_fma_f32 v11, v11, 0.15915494, -v14
  4f4c: v_sub_f32_e64 v14, 1.0, s6
  4f54: v_sin_f32_e32 v11, v11
  4f58: v_fma_f32 v14, |v11|, v14, s6
  4f60: v_max_f32_e32 v14, 0x3c23d70a, v14                   ; 0x3c23d70a=0.01f
  4f68: v_rcp_f32_e32 v14, v14
  4f6c: v_mul_legacy_f32_e64 v11, |v11|, v14
  4f74: v_mul_legacy_f32_e32 v14, v5, v5
  4f78: v_madak_f32 v5, -2.0, v5, 0x40400000                 ; 0x40400000=3f
  4f80: v_mul_legacy_f32_e32 v16, v16, v11
  4f84: v_mul_legacy_f32_e32 v17, v17, v11
  4f88: v_mul_legacy_f32_e64 v19, v14, v5 clamp
  4f90: v_mul_legacy_f32_e32 v14, 0x3f372474, v42            ; 0x3f372474=0.7154f
  4f98: v_mul_legacy_f32_e32 v6, v6, v11
  4f9c: v_mul_legacy_f32_e32 v16, v16, v19
  4fa0: v_fmac_f32_e32 v14, 0x3e59999a, v12                  ; 0x3e59999a=0.2125f
  4fa8: v_mul_legacy_f32_e32 v5, v6, v19
  4fac: v_mul_legacy_f32_e32 v17, v17, v19
  4fb0: v_mul_legacy_f32_e32 v15, s3, v16
  4fb4: v_fmac_f32_e32 v14, 0x3d93a92a, v7                   ; 0x3d93a92a=0.0721f
  4fbc: v_mul_legacy_f32_e32 v5, s3, v5
  4fc0: v_mul_legacy_f32_e32 v23, s3, v17
  4fc4: v_max_f32_e32 v14, 0x3e4ccccd, v14                   ; 0x3e4ccccd=0.2f
  4fcc: v_fmac_f32_e32 v8, v15, v14
  4fd0: v_fmac_f32_e32 v9, v23, v14
  4fd4: v_fmac_f32_e32 v27, v5, v14
L_4fd8:
  4fd8: s_mov_b32 exec_lo, s10
  4fdc: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  4fe4: v_mul_legacy_f32_e32 v5, 0x3f372474, v42             ; 0x3f372474=0.7154f
  4fec: v_mul_legacy_f32_e32 v15, s11, v9
  4ff0: v_mul_legacy_f32_e32 v16, s11, v27
  4ff4: v_fmac_f32_e32 v5, 0x3e59999a, v12                   ; 0x3e59999a=0.2125f
  4ffc: v_fmac_f32_e32 v5, 0x3d93a92a, v7                    ; 0x3d93a92a=0.0721f
  5004: v_sub_f32_e32 v11, v5, v42
  5008: v_sub_f32_e32 v6, v5, v12
  500c: v_sub_f32_e32 v10, v5, v7
  5010: s_waitcnt lgkmcnt(0)
  5014: s_buffer_load_dword s0, s[0:3], 64
  501c: v_fmac_f32_e32 v42, v11, v13
  5020: v_fmac_f32_e32 v12, v6, v13
  5024: v_fmac_f32_e32 v7, v10, v13
  5028: v_mul_legacy_f32_e32 v13, s11, v8
  502c: s_movk_i32 s1, 0xffc
  5030: v_mul_legacy_f32_e32 v6, s11, v42
  5034: v_mul_legacy_f32_e32 v19, s11, v12
  5038: v_mul_legacy_f32_e32 v7, s11, v7
  503c: v_mul_legacy_f32_e32 v3, v6, v3
  5040: v_mul_legacy_f32_e32 v2, v19, v2
  5044: v_mul_legacy_f32_e32 v4, v7, v4
  5048: v_min_f32_e32 v11, 0x477fe000, v19                   ; 0x477fe000=65504f
  5050: v_min_f32_e32 v12, 0x477fe000, v6                    ; 0x477fe000=65504f
  5058: v_min_f32_e32 v14, 0x477fe000, v7                    ; 0x477fe000=65504f
  5060: v_mad_legacy_f32 v8, s11, v8, v2
  5068: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  5070: v_cvt_f16_f32_e32 v11, v11
  5074: s_waitcnt lgkmcnt(0)
  5078: v_fmac_f32_e32 v15, s0, v6
  507c: v_fmac_f32_e32 v13, s0, v19
  5080: v_fmac_f32_e32 v16, s0, v7
  5084: v_mad_legacy_f32 v6, s11, v27, v4
  508c: v_cvt_f16_f32_e32 v12, v12
  5090: v_mul_legacy_f32_e32 v15, 0x3f372474, v15            ; 0x3f372474=0.7154f
  5098: v_cvt_f16_f32_e32 v14, v14
  509c: v_lshlrev_b32_e32 v11, 17, v11
  50a0: v_lshlrev_b32_e32 v12, 7, v12
  50a4: v_fmac_f32_e32 v15, 0x3e59999a, v13                  ; 0x3e59999a=0.2125f
  50ac: v_mad_legacy_f32 v13, s11, v9, v3
  50b4: v_lshrrev_b16 v14, 3, v14
  50bc: v_and_b32_e32 v11, 0xffc00000, v11
  50c4: v_and_b32_e32 v12, 0x3ff000, v12
  50cc: v_fmac_f32_e32 v15, 0x3d93a92a, v16                  ; 0x3d93a92a=0.0721f
  50d4: v_and_b32_sdwa v5, s1, v14 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  50dc: s_nop 0
  50e0: s_nop 0
  50e4: v_cvt_pkrtz_f16_f32_e32 v2, v8, v13
  50e8: v_cvt_pkrtz_f16_f32_e32 v3, v6, v15
  50ec: exp mrt0 v2, v2, v3, v3 compr
  50f4: v_or3_b32 v9, v12, v11, v5
  50fc: s_nop 0
  5100: s_nop 0
  5104: v_cvt_pkrtz_f16_f32_e32 v4, v9, v9
  5108: s_nop 0
  510c: exp mrt1 v4, v4, off, off done compr vm
  5114: s_endpgm
