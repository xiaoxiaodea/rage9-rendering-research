; ============================================================================
; SHADER: TL_PS_NoDir_PBR_MATERIAL_DIFFRACTION_GLOBAL_GLINTS_27310b67_Wrapped
; STAGE:  PS | WAVE: 32 | CODE: 0xf20..0x8aec (31692B, header) | INSNS: 5765 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (55 entries):
;   sampler root=immediate_sampler slot=13 sgpr=s0  tbl_off=0x000 (  0) reg= 13 stride=0 dw=4
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot= 5 sgpr=s0  tbl_off=0x000 (  0) reg=  8 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot=10 sgpr=s0  tbl_off=0x000 (  0) reg=  2 stride=0 dw=4
;   sampler root=immediate_sampler slot=20 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x000 (  0) reg= 22 stride=136 dw=4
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
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s82, exec_lo
  0018: s_wqm_b32 exec_lo, exec_lo
  001c: s_mov_b32 s12, s9
  0020: s_mov_b32 s9, 0
  0024: v_cvt_u32_f32_e32 v83, v3
  0028: s_load_dwordx8 s[0:7], s[8:9], 0x1240
  0030: v_cvt_u32_f32_e32 v84, v2
  0034: s_mov_b32 s13, 0
  0038: s_load_dwordx4 s[72:75], s[8:9], 0x300
  0040: s_load_dwordx4 s[68:71], s[12:13], 0x80
  0048: s_load_dwordx8 s[24:31], s[8:9], 0x920
  0050: v_lshrrev_b32_e32 v7, 4, v83
  0054: s_load_dwordx8 s[40:47], s[8:9], 0x13c0
  005c: v_cvt_f32_u32_e32 v81, v83
  0060: v_cvt_f32_u32_e32 v82, v84
  0064: s_mov_b32 s15, 0
  0068: s_waitcnt lgkmcnt(0)
  006c: image_load v[20:23], [v84,v83], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0078: s_load_dwordx4 s[76:79], s[12:13], 0x180
  0080: v_nop
  0084: s_load_dwordx8 s[0:7], s[8:9], 0x6c0
  008c: s_buffer_load_dwordx4 s[64:67], s[68:71], 40
  0094: s_buffer_load_dwordx2 s[10:11], s[68:71], 76
  009c: s_buffer_load_dwordx2 s[80:81], s[72:75], 0x384
  00a4: s_load_dwordx8 s[56:63], s[8:9], 0xfa0
  00ac: s_load_dwordx8 s[16:23], s[8:9], 0x7a0
  00b4: s_load_dwordx8 s[48:55], s[8:9], 0xbc0
  00bc: s_load_dwordx8 s[32:39], s[8:9], 0xf80
  00c4: image_load v[2:5], [v84,v83], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00d0: s_waitcnt lgkmcnt(0)
  00d4: s_buffer_load_dwordx2 s[76:77], s[76:79], 96
  00dc: v_nop
  00e0: s_add_i32 s24, s80, -1
  00e4: image_load v[24:26], [v84,v83], s[56:63] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  00f0: image_load v6, [v84,v83], s[0:7] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  00fc: s_add_i32 s25, s81, -1
  0100: v_min_u32_e32 v12, s24, v84
  0104: v_min_u32_e32 v13, s25, v7
  0108: image_load v[8:11], [v84,v83], s[48:55] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0114: s_buffer_load_dword s0, s[72:75], 0x70c
  011c: image_load v34, v[12:13], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0124: image_load v27, [v84,v83], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0130: image_load v[14:16], [v84,v83], s[40:47] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  013c: s_buffer_load_dwordx4 s[4:7], s[68:71], 16
  0144: v_nop
  0148: s_buffer_load_dwordx4 s[16:19], s[68:71], 28
  0150: s_waitcnt lgkmcnt(0)
  0154: s_and_b32 s0, s0, 0x200000
  015c: s_cmp_eq_u32 s0, 0
  0160: s_cselect_b32 s68, exec_lo, 0
  0164: s_waitcnt vmcnt(7)
  0168: v_mul_legacy_f32_e32 v12, 0x437f0000, v21            ; 0x437f0000=255f
  0170: v_mul_legacy_f32_e32 v13, 0x437f0000, v22            ; 0x437f0000=255f
  0178: v_mul_legacy_f32_e32 v17, 0x437f0000, v23            ; 0x437f0000=255f
  0180: v_sub_f32_e64 v23, -1.0, s76
  0188: v_cvt_u32_f32_e32 v12, v12
  018c: v_cvt_u32_f32_e32 v13, v13
  0190: v_lshl_or_b32 v12, v13, 8, v12
  0198: v_cvt_u32_f32_e32 v13, v17
  019c: s_waitcnt vmcnt(6)
  01a0: v_mul_legacy_f32_e32 v5, 0x437f0000, v5              ; 0x437f0000=255f
  01a8: v_lshl_or_b32 v13, v13, 16, v12
  01b0: v_and_b32_e32 v12, 0xfff, v12
  01b8: v_cvt_u32_f32_e32 v32, v5
  01bc: v_bfe_u32 v13, v13, 12, 12
  01c4: v_cvt_f32_u32_e32 v12, v12
  01c8: v_cvt_f32_u32_e32 v13, v13
  01cc: v_fma_f32 v17, 0x3a000801, v12, -1.0                 ; 0x3a000801=0.0004884005f
  01d8: s_waitcnt vmcnt(4)
  01dc: v_lshrrev_b32_e32 v31, 3, v6
  01e0: v_mul_legacy_f32_e32 v26, 0x437f0000, v26            ; 0x437f0000=255f
  01e8: v_mul_legacy_f32_e32 v25, 0x437f0000, v25            ; 0x437f0000=255f
  01f0: v_fma_f32 v13, 0x3a000801, v13, -1.0                 ; 0x3a000801=0.0004884005f
  01fc: v_sub_f32_e64 v12, 1.0, |v17|
  0204: s_waitcnt vmcnt(3)
  0208: v_fma_f32 v5, -v8, v8, 2.0
  0210: v_mul_legacy_f32_e32 v8, v8, v8
  0214: v_cvt_u32_f32_e32 v25, v25
  0218: v_cmp_le_f32_e32 vcc_lo, 0, v13
  021c: v_sub_f32_e64 v22, v12, |v13|
  0224: v_max_f32_e64 v12, -v22, -v22 clamp
  022c: v_cndmask_b32_e64 v18, v12, -v12, vcc_lo
  0234: v_cmp_le_f32_e32 vcc_lo, 0, v17
  0238: v_add_f32_e32 v28, v18, v13
  023c: v_cndmask_b32_e64 v19, v12, -v12, vcc_lo
  0244: v_add_f32_e32 v12, 0.5, v81
  0248: v_add_f32_e32 v13, 0.5, v82
  024c: s_and_b32 vcc_lo, exec_lo, s68
  0250: v_add_f32_e32 v35, v19, v17
  0254: v_mul_legacy_f32_e32 v17, v28, v28
  0258: v_add_f32_e32 v18, v12, v12
  025c: v_and_b32_e32 v19, 15, v83
  0260: v_add_f32_e32 v30, v13, v13
  0264: v_fmac_f32_e32 v17, v35, v35
  0268: v_fma_f32 v21, -v18, s11, 1.0
  0270: v_lshlrev_b32_e64 v19, v19, 1
  0278: v_fma_f32 v59, v30, s10, v23
  0280: v_cvt_u32_f32_e32 v30, v26
  0284: v_fmac_f32_e32 v17, v22, v22
  0288: v_subrev_f32_e32 v21, s77, v21
  028c: v_and_b32_e32 v26, 31, v32
  0290: v_fma_f32 v23, -v9, v9, 2.0
  0298: v_mul_legacy_f32_e32 v9, v9, v9
  029c: v_rsq_f32_e32 v33, v17
  02a0: v_fma_f32 v58, v21, s5, s6
  02a8: v_fma_f32 v60, v21, s17, s18
  02b0: v_fma_f32 v61, v21, s65, s66
  02b8: v_and_b32_e32 v21, 1, v31
  02bc: s_waitcnt vmcnt(2)
  02c0: v_and_b32_e32 v31, v34, v19
  02c4: v_cmp_ne_u32_e64 s0, 11, v26
  02cc: v_fma_f32 v17, -v10, v10, 2.0
  02d4: v_mul_legacy_f32_e32 v10, v10, v10
  02d8: v_cmp_eq_u32_e64 s1, 1, v21
  02e0: v_mul_legacy_f32_e32 v19, v8, v5
  02e4: v_mul_legacy_f32_e32 v62, s11, v18
  02e8: v_mul_legacy_f32_e32 v18, v9, v23
  02ec: v_mul_legacy_f32_e32 v17, v10, v17
  02f0: v_sub_f32_e32 v26, 1.0, v20
  02f4: v_cndmask_b32_e64 v36, 0, 1, s0
  02fc: v_mov_b32_e32 v21, 0
  0300: v_fmac_f32_e32 v61, s64, v59
  0304: v_fmac_f32_e32 v60, s16, v59
  0308: v_fmac_f32_e32 v58, s4, v59
  030c: v_sub_f32_e32 v20, 1.0, v24
  0310: s_waitcnt vmcnt(1)
  0314: v_and_b32_e32 v34, 0x7fffffff, v27
  031c: v_lshl_or_b32 v5, v30, 8, v25
  0324: v_cndmask_b32_e64 v79, 0, 1.0, s1
  032c: v_and_b32_e32 v23, 0x80, v32
  0334: v_cmp_ne_u32_e64 s0, 0, v31
  033c: v_mul_legacy_f32_e32 v8, v33, v22
  0340: v_mul_legacy_f32_e32 v10, v28, v33
  0344: v_mul_legacy_f32_e32 v9, v35, v33
  0348: s_cbranch_vccnz 32                                   ; -> L_03cc
  034c: s_load_dwordx4 s[4:7], s[8:9], 0x540
  0354: v_and_b32_e32 v21, 7, v6
  0358: s_mov_b32 s2, exec_lo
  035c: s_waitcnt lgkmcnt(0)
  0360: buffer_load_dword v22, v5, s[4:7], 0 idxen offset:12
  0368: s_waitcnt vmcnt(0)
  036c: v_lshrrev_b32_e32 v22, 16, v22
  0370: v_cmpx_eq_u32_e32 2, v21
  0374: v_lshrrev_b32_e32 v21, 7, v23
  0378: v_cvt_f32_ubyte0_e32 v21, v21
  037c: s_andn2_b32 exec_lo, s2, exec_lo
  0380: s_cbranch_execz 17                                   ; -> L_03c8
  0384: v_and_b32_e32 v23, 3, v6
  0388: v_cmp_eq_u32_e32 vcc_lo, 0, v21
  038c: v_mov_b32_e32 v21, 0
  0390: v_cmp_eq_u32_e64 s1, 1, v23
  0398: s_or_b32 s1, vcc_lo, s1
  039c: s_and_saveexec_b32 s1, s1
  03a0: s_cbranch_execz 9                                    ; -> L_03c8
  03a4: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  03ac: s_waitcnt lgkmcnt(0)
  03b0: buffer_load_dword v21, v22, s[4:7], 0 idxen offset:24
  03b8: s_waitcnt vmcnt(0)
  03bc: v_cvt_f32_ubyte0_e32 v21, v21
  03c0: v_mul_legacy_f32_e32 v21, 0x3b808081, v21            ; 0x3b808081=0.003921569f
L_03c8:
  03c8: s_mov_b32 exec_lo, s2
L_03cc:
  03cc: s_load_dwordx4 s[4:7], s[12:13], 0x80
  03d4: v_mov_b32_e32 v57, 0
  03d8: s_waitcnt lgkmcnt(0)
  03dc: buffer_load_dwordx2 v[63:64], off, s[4:7], 0 offset:52
  03e4: s_waitcnt vmcnt(0)
  03e8: v_subrev_f32_e32 v65, v63, v64
  03ec: v_mul_legacy_f32_e32 v64, v63, v64
  03f0: v_fma_f32 v7, v65, v34, v63
  03f8: v_rcp_f32_e32 v7, v7
  03fc: v_mul_legacy_f32_e32 v7, v64, v7
  0400: v_mul_legacy_f32_e32 v22, v7, v58
  0404: v_mul_legacy_f32_e32 v23, v7, v60
  0408: v_mul_legacy_f32_e32 v24, v7, v61
  040c: s_and_saveexec_b32 s24, s0
  0410: s_cbranch_execz 68                                   ; -> L_0524
  0414: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  041c: s_load_dwordx4 s[0:3], s[12:13], 0x180
  0424: s_waitcnt lgkmcnt(0)
  0428: s_buffer_load_dword s30, s[4:7], 0x930
  0430: s_buffer_load_dword s25, s[0:3], 0xc8
  0438: s_waitcnt lgkmcnt(0)
  043c: s_mov_b32 null, 0
  0440: v_cmp_lg_f32_e64 s0, s30, -1.0
  0448: s_and_b32 vcc_lo, exec_lo, s0
  044c: s_cbranch_vccnz 5                                    ; -> L_0464
  0450: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  0458: s_waitcnt lgkmcnt(0)
  045c: s_buffer_load_dword s30, s[0:3], 0x74c
L_0464:
  0464: s_load_dwordx8 s[0:7], s[8:9], 0x1480
  046c: s_load_dwordx8 s[16:23], s[8:9], 0xa60
  0474: v_mov_b32_e32 v27, 0xc47a0000                        ; 0xc47a0000=-1000f
  047c: s_waitcnt lgkmcnt(0)
  0480: image_load v30, [v84,v83], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  048c: image_load v28, [v84,v83], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0498: s_waitcnt vmcnt(1)
  049c: v_cmp_lt_f32_e32 vcc_lo, 0, v30
  04a0: s_waitcnt vmcnt(0)
  04a4: s_mov_b32 null, 0
  04a8: v_cmp_lt_f32_e64 s0, 0, v28
  04b0: s_or_b32 s0, vcc_lo, s0
  04b4: s_and_saveexec_b32 s4, s0
  04b8: s_cbranch_execz 17                                   ; -> L_0500
  04bc: s_mov_b32 s5, exec_lo
  04c0: v_cmpx_gt_f32_e32 v28, v30
  04c4: s_cbranch_execz 7                                    ; -> L_04e4
  04c8: s_load_dwordx4 s[0:3], s[8:9], 0x300
  04d0: s_waitcnt lgkmcnt(0)
  04d4: s_buffer_load_dword s0, s[0:3], 0x370
  04dc: s_waitcnt lgkmcnt(0)
  04e0: v_mov_b32_e32 v27, s0
L_04e4:
  04e4: s_andn2_b32 exec_lo, s5, exec_lo
  04e8: v_fma_f32 v25, v65, v30, v63
  04f0: v_rcp_f32_e32 v25, v25
  04f4: v_mul_legacy_f32_e32 v27, v64, v25
  04f8: v_fma_f32 v27, v27, v61, -s25
L_0500:
  0500: s_mov_b32 exec_lo, s4
  0504: v_cmp_lg_f32_e32 vcc_lo, 0xc47a0000, v27             ; 0xc47a0000=-1000f
  050c: v_cndmask_b32_e32 v25, s30, v27, vcc_lo
  0510: v_sub_f32_e32 v27, s25, v24
  0514: v_add_f32_e32 v25, v27, v25
  0518: v_max3_f32 v57, v25, 0, 0x38d1b717                   ; 0x38d1b717=0.0001f
L_0524:
  0524: s_mov_b32 exec_lo, s24
  0528: v_mul_legacy_f32_e32 v15, 0x437f0000, v15            ; 0x437f0000=255f
  0530: s_load_dwordx4 s[0:3], s[8:9], 0x300
  0538: s_load_dwordx4 s[4:7], s[8:9], 0x15e0
  0540: v_cmp_le_f32_e32 vcc_lo, 0, v8
  0544: v_mul_legacy_f32_e32 v16, 0x3f3504f3, v16            ; 0x3f3504f3=0.7071068f
  054c: v_cvt_u32_f32_e32 v15, v15
  0550: v_max_f32_e32 v56, 0, v11
  0554: v_cndmask_b32_e64 v29, -1.0, 1.0, vcc_lo
  055c: v_lshrrev_b32_e32 v25, 2, v15
  0560: v_and_b32_e32 v30, 1, v15
  0564: v_lshrrev_b32_e32 v15, 1, v15
  0568: v_add_f32_e32 v28, v29, v8
  056c: v_and_b32_e32 v92, 62, v25
  0570: v_cmp_eq_u32_e32 vcc_lo, 1, v30
  0574: v_and_b32_e32 v25, 1, v25
  0578: v_rcp_f32_e32 v28, v28
  057c: v_mul_legacy_f32_e32 v30, v29, v9
  0580: v_or_b32_e32 v27, 1, v92
  0584: s_waitcnt lgkmcnt(0)
  0588: s_buffer_load_dword s1, s[0:3], 0x648
  0590: s_mov_b32 null, 0
  0594: v_cmp_eq_u32_e64 s0, 1, v25
  059c: v_and_b32_e32 v15, 1, v15
  05a0: v_mul_legacy_f32_e32 v25, v30, v9
  05a4: buffer_load_dwordx2 v[49:50], v27, s[4:7], 0 idxen
  05ac: v_fma_f32 v27, -v16, v16, 1.0
  05b4: v_mul_legacy_f32_e32 v32, v28, v10
  05b8: v_fma_f32 v25, v25, v28, -1.0
  05c0: v_sqrt_f32_e32 v27, v27
  05c4: v_mul_legacy_f32_e32 v34, v32, v9
  05c8: v_fma_f32 v35, v32, v10, -v29
  05d0: v_cndmask_b32_e32 v31, v16, v27, vcc_lo
  05d4: v_cndmask_b32_e32 v16, v27, v16, vcc_lo
  05d8: v_cmp_eq_u32_e32 vcc_lo, 1, v15
  05dc: v_mov_b32_e32 v15, 0x8010
  05e4: v_cndmask_b32_e64 v31, v31, -v31, s0
  05ec: s_waitcnt lgkmcnt(0)
  05f0: v_cmp_gt_f32_e64 s0, 0x3f7fbe77, s1                  ; 0x3f7fbe77=0.999f
  05fc: v_cndmask_b32_e64 v16, v16, -v16, vcc_lo
  0604: v_cmp_lt_f32_e32 vcc_lo, 0, v11
  0608: v_mul_legacy_f32_e32 v33, v31, v29
  060c: v_mul_legacy_f32_e32 v27, v31, v30
  0610: v_mul_legacy_f32_e32 v28, v25, v31
  0614: v_cndmask_b32_e32 v31, 0x8000, v15, vcc_lo
  061c: s_and_b32 vcc_lo, exec_lo, s0
  0620: v_mul_legacy_f32_e32 v29, v33, v34
  0624: v_mov_b32_e32 v15, -1
  0628: v_fmac_f32_e32 v28, v34, v16
  062c: v_fmac_f32_e32 v27, v16, v10
  0630: v_fmac_f32_e32 v29, v35, v16
  0634: s_waitcnt vmcnt(0)
  0638: v_cmp_eq_u32_e64 s0, 0, v50
  0640: s_cbranch_vccnz 11                                   ; -> L_0670
  0644: s_load_dwordx4 s[4:7], s[8:9], 0x300
  064c: s_waitcnt lgkmcnt(0)
  0650: s_buffer_load_dword s2, s[4:7], 0x64c
  0658: s_waitcnt lgkmcnt(0)
  065c: v_cmp_lt_f32_e64 s2, 0x3a83126f, s2                  ; 0x3a83126f=0.001f
  0668: v_cndmask_b32_e64 v15, 0, -1, s2
L_0670:
  0670: v_cmp_eq_u32_e32 vcc_lo, -1, v15
  0674: v_mov_b32_e32 v11, 0
  0678: s_mov_b32 s69, 0
  067c: s_mov_b32 s70, 1.0
  0680: s_andn2_b32 vcc_lo, exec_lo, vcc_lo
  0684: s_cbranch_vccnz 9                                    ; -> L_06ac
  0688: s_load_dwordx4 s[4:7], s[8:9], 0x300
  0690: v_or_b32_e32 v31, 0x1000, v31
  0698: v_mov_b32_e32 v36, v11
  069c: s_mov_b32 s70, s1
  06a0: s_waitcnt lgkmcnt(0)
  06a4: s_buffer_load_dword s69, s[4:7], 0x64c
L_06ac:
  06ac: s_load_dwordx4 s[16:19], s[8:9], 0x1620
  06b4: s_load_dwordx4 s[4:7], s[12:13], 0x180
  06bc: s_waitcnt lgkmcnt(0)
  06c0: s_buffer_load_dword s1, s[16:19], 0x73c
  06c8: s_buffer_load_dwordx4 s[56:59], s[16:19], 0x740
  06d0: s_buffer_load_dwordx4 s[4:7], s[4:7], 0xc0
  06d8: s_buffer_load_dwordx4 s[60:63], s[16:19], 0x730
  06e0: s_waitcnt lgkmcnt(0)
  06e4: s_and_b32 s2, s1, 8
  06e8: v_mov_b32_e32 v15, s58
  06ec: v_subrev_f32_e32 v11, s4, v22
  06f0: v_subrev_f32_e32 v85, s5, v23
  06f4: v_mov_b32_e32 v30, s57
  06f8: v_mov_b32_e32 v33, s56
  06fc: v_mov_b32_e32 v16, s62
  0700: v_mov_b32_e32 v25, s61
  0704: v_mov_b32_e32 v32, s60
  0708: s_cmp_eq_u32 s2, 0
  070c: s_cbranch_scc1 98                                    ; -> L_0898
  0710: s_load_dwordx4 s[16:19], s[8:9], 0x1680
  0718: s_movk_i32 s64, 0x92
  071c: s_mov_b32 s65, 0xc00000
  0724: s_mov_b32 s66, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  072c: s_mov_b32 s67, 0
  0730: s_waitcnt lgkmcnt(0)
  0734: s_buffer_load_dwordx8 s[16:23], s[16:19], null
  073c: s_load_dwordx8 s[24:31], s[8:9], 0x860
  0744: s_load_dwordx8 s[40:47], s[8:9], 0xe80
  074c: s_load_dwordx8 s[32:39], s[8:9], 0x6e0
  0754: s_load_dwordx8 s[88:95], s[8:9], 0x1380
  075c: s_waitcnt lgkmcnt(0)
  0760: v_rcp_f32_e32 v15, s22
  0764: v_subrev_f32_e32 v32, s20, v11
  0768: v_subrev_f32_e32 v33, s21, v85
  076c: v_subrev_f32_e32 v34, s16, v11
  0770: v_subrev_f32_e32 v35, s17, v85
  0774: v_rcp_f32_e32 v16, s23
  0778: v_rcp_f32_e32 v25, s18
  077c: v_mul_legacy_f32_e32 v15, v32, v15
  0780: v_rcp_f32_e32 v30, s19
  0784: v_fma_f32 v16, -v33, v16, 1.0
  078c: v_mul_legacy_f32_e32 v45, v34, v25
  0790: v_fma_f32 v46, -v35, v30, 1.0
  0798: image_sample_lz v[32:35], v[15:16], s[40:47], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  07a0: v_mul_legacy_f32_e64 v30, s22, 0.5
  07a8: image_sample_lz v[37:40], v[45:46], s[24:31], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  07b0: image_sample_lz v[41:44], v[15:16], s[88:95], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  07b8: image_sample_lz v[45:48], v[45:46], s[32:39], s[64:67] dmask:0xf dim:SQ_RSRC_IMG_2D
  07c0: v_mul_legacy_f32_e64 v16, s23, 0.5
  07c8: v_subrev_f32_e32 v15, v30, v11
  07cc: v_rcp_f32_e32 v25, v30
  07d0: v_subrev_f32_e32 v15, s20, v15
  07d4: v_rcp_f32_e32 v30, v16
  07d8: v_subrev_f32_e32 v16, v16, v85
  07dc: v_mul_legacy_f32_e64 v15, |v15|, v25 clamp
  07e4: v_subrev_f32_e32 v16, s21, v16
  07e8: v_mul_legacy_f32_e64 v16, |v16|, v30 clamp
  07f0: v_max_f32_e32 v15, v15, v16
  07f4: v_add_f32_e32 v15, 0xbf4ccccd, v15                   ; 0xbf4ccccd=-0.8f
  07fc: v_mul_legacy_f32_e64 v15, 0x40a00001, v15 clamp      ; 0x40a00001=5f
  0808: v_madak_f32 v16, -2.0, v15, 0x40400000               ; 0x40400000=3f
  0810: v_mul_legacy_f32_e32 v15, v15, v15
  0814: v_mul_legacy_f32_e32 v15, v15, v16
  0818: s_waitcnt vmcnt(2)
  081c: v_sub_f32_e32 v16, v37, v32
  0820: v_sub_f32_e32 v30, v39, v34
  0824: v_sub_f32_e32 v25, v38, v33
  0828: v_sub_f32_e32 v37, v40, v35
  082c: s_waitcnt vmcnt(0)
  0830: v_sub_f32_e32 v38, v45, v41
  0834: v_sub_f32_e32 v40, v47, v43
  0838: v_sub_f32_e32 v39, v46, v42
  083c: v_sub_f32_e32 v45, v48, v44
  0840: v_fma_f32 v47, v15, v25, v33
  0848: v_fma_f32 v33, v15, v37, v35
  0850: v_fma_f32 v16, v15, v16, v32
  0858: v_fma_f32 v30, v15, v30, v34
  0860: v_fma_f32 v34, v15, v38, v41
  0868: v_fma_f32 v35, v15, v39, v42
  0870: v_fma_f32 v37, v15, v45, v44
  0878: v_fma_f32 v15, v15, v40, v43
  0880: v_mul_legacy_f32_e32 v32, v16, v33
  0884: v_mul_legacy_f32_e32 v16, v30, v33
  0888: v_mul_legacy_f32_e32 v25, v47, v33
  088c: v_mul_legacy_f32_e32 v33, v34, v37
  0890: v_mul_legacy_f32_e32 v30, v35, v37
  0894: v_mul_legacy_f32_e32 v15, v15, v37
L_0898:
  0898: s_and_b32 s2, s1, 40
  089c: s_cmp_lg_u32 s2, 40
  08a0: s_cbranch_scc1 6                                     ; -> L_08bc
  08a4: v_mul_legacy_f32_e32 v32, s60, v32
  08a8: v_mul_legacy_f32_e32 v25, s61, v25
  08ac: v_mul_legacy_f32_e32 v16, s62, v16
  08b0: v_mul_legacy_f32_e32 v33, s56, v33
  08b4: v_mul_legacy_f32_e32 v30, s57, v30
  08b8: v_mul_legacy_f32_e32 v15, s58, v15
L_08bc:
  08bc: s_and_b32 s1, s1, 16
  08c0: s_cmp_eq_u32 s1, 0
  08c4: s_cbranch_scc1 18                                    ; -> L_0910
  08c8: s_load_dwordx4 s[16:19], s[8:9], 0x1620
  08d0: s_waitcnt lgkmcnt(0)
  08d4: s_buffer_load_dwordx8 s[16:23], s[16:19], 0x700
  08dc: s_waitcnt lgkmcnt(0)
  08e0: v_sub_f32_e32 v34, s16, v32
  08e4: v_sub_f32_e32 v35, s17, v25
  08e8: v_sub_f32_e32 v37, s18, v16
  08ec: v_sub_f32_e32 v38, s20, v33
  08f0: v_sub_f32_e32 v39, s21, v30
  08f4: v_sub_f32_e32 v40, s22, v15
  08f8: v_fmac_f32_e32 v32, s19, v34
  08fc: v_fmac_f32_e32 v25, s19, v35
  0900: v_fmac_f32_e32 v16, s19, v37
  0904: v_fmac_f32_e32 v33, s19, v38
  0908: v_fmac_f32_e32 v30, s19, v39
  090c: v_fmac_f32_e32 v15, s19, v40
L_0910:
  0910: v_mul_legacy_f32_e32 v39, v60, v60
  0914: v_mul_legacy_f32_e32 v34, v28, v8
  0918: v_mul_legacy_f32_e32 v43, v27, v10
  091c: v_mul_legacy_f32_e32 v35, v29, v9
  0920: v_mov_b32_e32 v37, 0x3f733333                        ; 0x3f733333=0.95f
  0928: v_fmac_f32_e32 v39, v58, v58
  092c: v_fma_f32 v44, v27, v9, -v34
  0934: v_fma_f32 v43, v29, v8, -v43
  093c: v_fma_f32 v46, v28, v10, -v35
  0944: v_max_f32_e32 v34, v30, v25
  0948: v_fmac_f32_e32 v39, v61, v61
  094c: v_mul_legacy_f32_e32 v40, v44, v44
  0950: v_med3_f32 v47, 0, 0xbf733333, v37                   ; 0xbf733333=-0.95f
  095c: v_max_f32_e32 v35, v15, v16
  0960: v_and_b32_e32 v37, 0x1000, v31
  0968: v_rsq_f32_e32 v48, v39
  096c: v_fmac_f32_e32 v40, v43, v43
  0970: v_mul_legacy_f32_e32 v41, v47, v20
  0974: v_max_f32_e32 v33, v33, v32
  0978: v_lshrrev_b32_e32 v50, 12, v31
  097c: v_cmp_ne_u32_e64 s1, 0, v36
  0984: v_fmac_f32_e32 v40, v46, v46
  0988: v_subrev_f32_e32 v87, s6, v24
  098c: v_cmp_eq_u32_e32 vcc_lo, 0, v37
  0990: v_mov_b32_e32 v36, 0
  0994: v_mul_legacy_f32_e32 v38, v48, v60
  0998: v_rsq_f32_e32 v25, v40
  099c: v_mul_legacy_f32_e32 v40, v48, v58
  09a0: v_mul_legacy_f32_e32 v39, v48, v61
  09a4: s_mov_b32 s2, exec_lo
  09a8: v_mul_legacy_f32_e32 v15, v38, v10
  09ac: v_mul_legacy_f32_e32 v30, v38, v29
  09b0: v_fma_f32 v42, v48, v61, v39
  09b8: v_and_b32_e32 v32, 0x7fffffff, v39
  09c0: v_fma_f32 v47, v40, v9, v15
  09c8: v_mul_legacy_f32_e32 v44, v25, v44
  09cc: v_fma_f32 v45, -v40, v28, -v30
  09d4: v_fma_f32 v30, -v40, v9, -v15
  09dc: v_mul_legacy_f32_e32 v43, v25, v43
  09e0: v_fmac_f32_e64 v47, v39, v8 mul:2
  09e8: v_mul_legacy_f32_e32 v16, v38, v44
  09ec: v_mul_legacy_f32_e32 v46, v25, v46
  09f0: v_fmac_f32_e64 v30, -v39, v8
  09f8: v_fma_f32 v42, v48, v61, -v42
  0a00: v_mul_legacy_f32_e32 v25, v47, v9
  0a04: v_mul_legacy_f32_e32 v51, v47, v10
  0a08: v_mul_legacy_f32_e32 v52, v47, v8
  0a0c: v_fma_f32 v47, -v40, v43, -v16
  0a14: v_med3_f32 v32, v32, 0x38d1b717, 1.0                 ; 0x38d1b717=0.0001f
  0a20: v_fma_f32 v15, v48, v58, -v25
  0a28: v_fmac_f32_e64 v45, -v39, v27
  0a30: v_max_f32_e64 v30, 0x38d1b717, |v30|                 ; 0x38d1b717=0.0001f
  0a3c: v_fma_f32 v25, v48, v60, -v51
  0a44: v_fma_f32 v16, v48, v61, -v52
  0a4c: v_fmac_f32_e64 v47, -v39, v46
  0a54: v_and_b32_e32 v48, 1, v50
  0a58: v_cmpx_eq_u32_e32 1, v48
  0a5c: v_mov_b32_e32 v36, 0
  0a60: v_mov_b32_dpp v36, v36 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0a68: v_mov_b32_dpp v48, v36 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0a70: v_add_f32_e32 v36, v48, v36
  0a74: v_mul_legacy_f32_e32 v36, 0x3e800000, v36            ; 0x3e800000=0.25f
  0a7c: s_mov_b32 exec_lo, s2
  0a80: v_mul_legacy_f32_e32 v48, 0x41700000, v4             ; 0x41700000=15f
  0a88: s_load_dwordx8 s[16:23], s[8:9], 0xba0
  0a90: s_mov_b32 s2, 0x3d700000                             ; 0x3d700000=0.05859375f
  0a98: s_movk_i32 s24, 0x92
  0a9c: s_mov_b32 s25, 0xc00000
  0aa4: v_max_f32_e32 v55, 0, v48
  0aa8: v_fma_f32 v48, v2, s2, 0x3b000000                    ; 0x3b000000=0.001953125f
  0ab4: s_mov_b32 s2, 0x3f700000                             ; 0x3f700000=0.9375f
  0abc: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0ac4: v_fma_f32 v53, v3, s2, 0x3d000000                    ; 0x3d000000=0.03125f
  0ad0: v_floor_f32_e32 v50, v55
  0ad4: v_mov_b32_e32 v51, v48
  0ad8: s_mov_b32 s27, 0
  0adc: v_fract_f32_e32 v55, v55
  0ae0: v_and_b32_e32 v69, 16, v31
  0ae4: v_add_f32_e32 v52, 1.0, v50
  0ae8: v_fmac_f32_e32 v51, 0x3d800000, v50                  ; 0x3d800000=0.0625f
  0af0: v_lshrrev_b32_e32 v70, 4, v31
  0af4: v_mov_b32_e32 v54, 0
  0af8: v_cvt_f32_u32_e32 v49, v49
  0afc: v_fmac_f32_e32 v48, 0x3d800000, v52                  ; 0x3d800000=0.0625f
  0b04: s_waitcnt lgkmcnt(0)
  0b08: image_sample_lz v[50:52], [v51,v53], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0b14: v_cmp_eq_u32_e64 s2, 0, v69
  0b1c: s_mov_b32 s3, exec_lo
  0b20: image_sample_lz v[66:68], [v48,v53], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0b2c: v_mul_legacy_f32_e32 v48, 0x41840000, v18            ; 0x41840000=16.5f
  0b34: v_mov_b32_e32 v53, 1.0
  0b38: v_fmac_f32_e32 v48, 0x41840000, v19                  ; 0x41840000=16.5f
  0b40: v_fmac_f32_e64 v48, 0x41840000, v17 clamp            ; 0x41840000=16.5f
  0b4c: s_waitcnt vmcnt(0)
  0b50: v_sub_f32_e32 v66, v66, v50
  0b54: v_sub_f32_e32 v67, v67, v51
  0b58: v_sub_f32_e32 v68, v68, v52
  0b5c: v_fmac_f32_e32 v50, v66, v55
  0b60: v_fmac_f32_e32 v51, v67, v55
  0b64: v_fmac_f32_e32 v52, v68, v55
  0b68: v_and_b32_e32 v66, 1, v70
  0b6c: v_mov_b32_e32 v55, v54
  0b70: v_mul_legacy_f32_e32 v50, 0x3ea2f983, v50            ; 0x3ea2f983=0.3183099f
  0b78: v_mul_legacy_f32_e32 v51, 0x3ea2f983, v51            ; 0x3ea2f983=0.3183099f
  0b80: v_mul_legacy_f32_e32 v52, 0x3ea2f983, v52            ; 0x3ea2f983=0.3183099f
  0b88: v_cmpx_eq_u32_e32 1, v66
  0b8c: s_cbranch_execz 33                                   ; -> L_0c14
  0b90: v_mul_legacy_f32_e64 v53, v20, v56 clamp
  0b98: v_mov_b32_e32 v55, 0
  0b9c: s_mov_b32 s7, exec_lo
  0ba0: v_mul_legacy_f32_e32 v56, 0x3e4ccccd, v53            ; 0x3e4ccccd=0.2f
  0ba8: v_add_f32_e64 v54, v53, v53 clamp
  0bb0: v_cmpx_lt_f32_e32 0, v56
  0bb4: v_max_f32_e32 v55, 0x38d1b717, v56                   ; 0x38d1b717=0.0001f
  0bbc: v_mul_legacy_f32_e32 v56, v54, v54
  0bc0: s_mov_b32 s16, 0x3dbb208e                            ; 0x3dbb208e=0.09137069f
  0bc8: v_rcp_f32_e32 v55, v55
  0bcc: v_fma_f32 v56, v56, s16, 0xbdc4f9d9                  ; 0xbdc4f9d9=-0.09617967f
  0bd8: v_mul_legacy_f32_e32 v55, v55, v56
  0bdc: v_exp_f32_e32 v55, v55
  0be0: v_mul_legacy_f32_e32 v56, 0x3e800000, v55            ; 0x3e800000=0.25f
  0be8: v_fmaak_f32 v55, v55, v55, 0x40400000                ; 0x40400000=3f
  0bf0: v_mul_legacy_f32_e32 v55, v56, v55
  0bf4: s_mov_b32 exec_lo, s7
  0bf8: v_add_f32_e64 v56, v53, -0.5 clamp mul:2
  0c00: v_fma_f32 v53, 0xbf19999a, v54, 1.0                  ; 0xbf19999a=-0.6f
  0c0c: v_mul_legacy_f32_e32 v54, 0x3f666666, v56            ; 0x3f666666=0.9f
L_0c14:
  0c14: s_mov_b32 exec_lo, s3
  0c18: s_load_dwordx4 s[16:19], s[8:9], 0x300
  0c20: v_mov_b32_e32 v56, 0
  0c24: s_mov_b32 s3, exec_lo
  0c28: s_waitcnt lgkmcnt(0)
  0c2c: s_buffer_load_dwordx4 s[16:19], s[16:19], 0x634
  0c34: s_waitcnt lgkmcnt(0)
  0c38: v_add_f32_e64 v26, v26, s16 clamp
  0c40: v_sub_f32_e32 v66, s17, v26
  0c44: v_fmac_f32_e32 v26, s18, v66
  0c48: v_cmpx_lt_f32_e32 0, v36
  0c4c: s_cbranch_execz 50                                   ; -> L_0d18
  0c50: v_and_b32_e32 v56, 7, v6
  0c54: s_mov_b32 s7, exec_lo
  0c58: v_cmpx_eq_u32_e32 2, v56
  0c5c: s_cbranch_execz 8                                    ; -> L_0c80
  0c60: s_load_dwordx4 s[16:19], s[8:9], 0x2c0
  0c68: s_waitcnt lgkmcnt(0)
  0c6c: s_buffer_load_dword s16, s[16:19], 0x1f0
  0c74: s_waitcnt lgkmcnt(0)
  0c78: s_lshr_b32 s16, s16, 16
  0c7c: v_cvt_f32_f16_e32 v56, s16
L_0c80:
  0c80: s_andn2_b32 exec_lo, s7, exec_lo
  0c84: s_cbranch_execz 36                                   ; -> L_0d18
  0c88: v_and_b32_e32 v66, 23, v6
  0c8c: v_mul_legacy_f32_e32 v56, v36, v36
  0c90: s_mov_b32 s20, exec_lo
  0c94: v_cmpx_eq_u32_e32 3, v66
  0c98: s_cbranch_execz 9                                    ; -> L_0cc0
  0c9c: s_load_dwordx4 s[16:19], s[8:9], 0x2c0
  0ca4: s_waitcnt lgkmcnt(0)
  0ca8: s_buffer_load_dword s16, s[16:19], 0x15c
  0cb0: s_waitcnt lgkmcnt(0)
  0cb4: v_sub_f32_e32 v66, s16, v26
  0cb8: v_fma_f32 v56, v56, v66, v26
L_0cc0:
  0cc0: s_andn2_b32 exec_lo, s20, exec_lo
  0cc4: s_cbranch_execz 20                                   ; -> L_0d18
  0cc8: s_load_dwordx4 s[16:19], s[8:9], 0x2c0
  0cd0: v_add_f32_e32 v66, 0xbf7d70a4, v36                   ; 0xbf7d70a4=-0.99f
  0cd8: v_mul_legacy_f32_e64 v66, 0x42c8000d, v66 clamp      ; 0x42c8000d=100.0001f
  0ce4: v_madak_f32 v67, -2.0, v66, 0x40400000               ; 0x40400000=3f
  0cec: v_mul_legacy_f32_e32 v66, v66, v66
  0cf0: v_mul_legacy_f32_e32 v66, v66, v67
  0cf4: s_waitcnt lgkmcnt(0)
  0cf8: s_buffer_load_dword s16, s[16:19], 0x158
  0d00: s_waitcnt lgkmcnt(0)
  0d04: v_sub_f32_e32 v67, s16, v26
  0d08: v_fmac_f32_e64 v67, -v66, s16
  0d10: v_fma_f32 v56, v56, v67, v26
L_0d18:
  0d18: s_mov_b32 exec_lo, s3
  0d1c: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  0d24: v_add_f32_e64 v66, s77, -1.0
  0d2c: v_fma_f32 v59, v59, 0.5, 0.5
  0d34: s_mov_b32 s27, 0
  0d38: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0d40: s_mov_b32 s25, 0xc00000
  0d48: v_add_f32_e32 v62, v66, v62
  0d4c: s_movk_i32 s24, 0x92
  0d50: v_mov_b32_e32 v72, 0
  0d54: v_mov_b32_e32 v71, 1
  0d58: s_xor_b32 s50, vcc_lo, -1
  0d5c: v_fma_f32 v62, v62, 0.5, 0.5
  0d64: s_waitcnt lgkmcnt(0)
  0d68: image_sample_lz v59, [v59,v62], s[16:23], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0d74: s_waitcnt vmcnt(0)
  0d78: v_fma_f32 v59, v65, v59, v63
  0d80: v_rcp_f32_e32 v59, v59
  0d84: v_mul_legacy_f32_e32 v62, v64, v59
  0d88: v_mov_b32_e32 v59, 0
  0d8c: v_mul_legacy_f32_e32 v76, v62, v61
  0d90: v_mul_legacy_f32_e32 v75, v62, v58
  0d94: v_mul_legacy_f32_e32 v77, v62, v60
  0d98: v_mov_b32_e32 v60, v59
  0d9c: v_mov_b32_e32 v64, v59
  0da0: v_mov_b32_e32 v66, v59
  0da4: v_mov_b32_e32 v63, v59
  0da8: v_mov_b32_e32 v65, v59
  0dac: v_mov_b32_e32 v68, v59
  0db0: v_mov_b32_e32 v62, v59
  0db4: v_mov_b32_e32 v67, v59
  0db8: v_mov_b32_e32 v69, v59
  0dbc: v_mov_b32_e32 v61, v59
  0dc0: v_mov_b32_e32 v70, v59
  0dc4: v_subrev_f32_e32 v73, s6, v76
  0dc8: v_subrev_f32_e32 v58, s5, v77
  0dcc: v_subrev_f32_e32 v74, s4, v75
  0dd0: s_and_saveexec_b32 s16, s50
  0dd4: s_cbranch_execz 0x3ae                                ; -> L_1c90
  0dd8: ds_swizzle_b32 v59, v73 offset:swizzle(QUAD_PERM,2,2,2,2)
  0de0: ds_swizzle_b32 v60, v73 offset:swizzle(QUAD_PERM,0,0,0,0)
  0de8: ds_swizzle_b32 v61, v74 offset:swizzle(QUAD_PERM,1,1,1,1)
  0df0: ds_swizzle_b32 v62, v74 offset:swizzle(QUAD_PERM,0,0,0,0)
  0df8: ds_swizzle_b32 v63, v58 offset:swizzle(QUAD_PERM,2,2,2,2)
  0e00: ds_swizzle_b32 v64, v58 offset:swizzle(QUAD_PERM,0,0,0,0)
  0e08: ds_swizzle_b32 v65, v73 offset:swizzle(QUAD_PERM,1,1,1,1)
  0e10: ds_swizzle_b32 v66, v74 offset:swizzle(QUAD_PERM,2,2,2,2)
  0e18: ds_swizzle_b32 v67, v58 offset:swizzle(QUAD_PERM,1,1,1,1)
  0e20: ds_swizzle_b32 v69, v77 offset:swizzle(QUAD_PERM,2,2,2,2)
  0e28: ds_swizzle_b32 v70, v77 offset:swizzle(QUAD_PERM,0,0,0,0)
  0e30: ds_swizzle_b32 v71, v76 offset:swizzle(QUAD_PERM,2,2,2,2)
  0e38: ds_swizzle_b32 v72, v75 offset:swizzle(QUAD_PERM,1,1,1,1)
  0e40: s_mov_b32 s17, exec_lo
  0e44: s_waitcnt lgkmcnt(11)
  0e48: v_sub_f32_e32 v59, v59, v60
  0e4c: s_waitcnt lgkmcnt(9)
  0e50: v_sub_f32_e32 v61, v61, v62
  0e54: s_waitcnt lgkmcnt(7)
  0e58: v_sub_f32_e32 v63, v63, v64
  0e5c: s_waitcnt lgkmcnt(6)
  0e60: v_sub_f32_e32 v60, v65, v60
  0e64: s_waitcnt lgkmcnt(5)
  0e68: v_sub_f32_e32 v62, v66, v62
  0e6c: v_mul_legacy_f32_e32 v68, v61, v59
  0e70: s_waitcnt lgkmcnt(4)
  0e74: v_sub_f32_e32 v64, v67, v64
  0e78: ds_swizzle_b32 v66, v76 offset:swizzle(QUAD_PERM,0,0,0,0)
  0e80: v_mul_legacy_f32_e32 v65, v60, v63
  0e84: ds_swizzle_b32 v67, v75 offset:swizzle(QUAD_PERM,2,2,2,2)
  0e8c: v_fma_f32 v60, v60, v62, -v68
  0e94: v_mul_legacy_f32_e32 v62, v64, v62
  0e98: ds_swizzle_b32 v68, v75 offset:swizzle(QUAD_PERM,0,0,0,0)
  0ea0: v_fma_f32 v59, v64, v59, -v65
  0ea8: ds_swizzle_b32 v65, v76 offset:swizzle(QUAD_PERM,1,1,1,1)
  0eb0: v_mul_legacy_f32_e32 v64, v60, v60
  0eb4: v_fma_f32 v61, v61, v63, -v62
  0ebc: v_mov_b32_e32 v62, s70
  0ec0: v_fmac_f32_e32 v64, v59, v59
  0ec4: v_mov_b32_dpp v62, v62 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0ecc: v_fmac_f32_e32 v64, v61, v61
  0ed0: v_add_f32_e32 v62, s70, v62
  0ed4: v_rsq_f32_e32 v63, v64
  0ed8: ds_swizzle_b32 v64, v77 offset:swizzle(QUAD_PERM,1,1,1,1)
  0ee0: v_mul_legacy_f32_e64 v61, |v63|, |v61|
  0ee8: v_mul_legacy_f32_e64 v60, |v60|, |v63|
  0ef0: v_mul_legacy_f32_e64 v59, |v59|, |v63|
  0ef8: v_max3_f32 v61, v59, v60, v61
  0f00: s_waitcnt lgkmcnt(0)
  0f04: v_sub_f32_e32 v63, v64, v70
  0f08: v_cmp_eq_f32_e64 s3, v61, v60
  0f10: v_cmp_eq_f32_e32 vcc_lo, v61, v59
  0f14: v_sub_f32_e32 v61, v65, v66
  0f18: v_sub_f32_e32 v60, v67, v68
  0f1c: v_sub_f32_e32 v59, v69, v70
  0f20: v_mov_b32_dpp v65, v62 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0f28: s_or_b32 s3, vcc_lo, s3
  0f2c: v_sub_f32_e32 v67, v72, v68
  0f30: v_cndmask_b32_e64 v61, v63, v61, s3
  0f38: v_sub_f32_e32 v66, v71, v66
  0f3c: v_cndmask_b32_e32 v60, v60, v59, vcc_lo
  0f40: v_add_f32_e32 v62, v62, v65
  0f44: v_mov_b32_e32 v64, s69
  0f48: v_mov_b32_dpp v65, v61 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0f50: v_cndmask_b32_e64 v59, v59, v66, s3
  0f58: v_mov_b32_dpp v66, v60 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0f60: v_cndmask_b32_e32 v63, v67, v63, vcc_lo
  0f64: v_mov_b32_e32 v68, 1
  0f68: v_mov_b32_dpp v64, v64 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0f70: v_add_f32_e32 v61, v65, v61
  0f74: v_add_f32_e32 v60, v66, v60
  0f78: v_mov_b32_dpp v69, v63 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0f80: v_mov_b32_dpp v67, v68 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0f88: v_mov_b32_dpp v68, v59 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0f90: v_cndmask_b32_e64 v66, v58, v73, s3
  0f98: v_cndmask_b32_e32 v58, v74, v58, vcc_lo
  0f9c: v_add_f32_e32 v63, v69, v63
  0fa0: v_min_u32_e32 v65, 1, v67
  0fa4: v_add_f32_e32 v59, v68, v59
  0fa8: v_mov_b32_dpp v67, v61 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0fb0: v_mov_b32_dpp v68, v60 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0fb8: v_mov_b32_dpp v69, v66 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0fc0: v_mov_b32_dpp v70, v58 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0fc8: v_add_f32_e32 v64, s69, v64
  0fcc: v_mul_legacy_f32_e32 v62, 0x3e800000, v62            ; 0x3e800000=0.25f
  0fd4: v_mov_b32_dpp v71, v59 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0fdc: v_mov_b32_dpp v72, v63 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0fe4: v_add_f32_e32 v61, v67, v61
  0fe8: v_add_f32_e32 v60, v68, v60
  0fec: v_mov_b32_dpp v67, v64 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  0ff4: v_add_f32_e32 v66, v69, v66
  0ff8: v_add_f32_e32 v58, v70, v58
  0ffc: v_add_f32_e32 v59, v71, v59
  1000: v_add_f32_e32 v62, -1.0, v62
  1004: v_add_f32_e32 v63, v72, v63
  1008: v_mul_legacy_f32_e32 v76, 0x3e800000, v61            ; 0x3e800000=0.25f
  1010: v_mul_legacy_f32_e32 v77, 0x3e800000, v60            ; 0x3e800000=0.25f
  1018: v_add_f32_e32 v73, v64, v67
  101c: v_mov_b32_dpp v61, v66 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  1024: v_mov_b32_dpp v64, v58 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  102c: v_mov_b32_dpp v60, v65 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  1034: v_mul_legacy_f32_e32 v80, 0x3e800000, v59            ; 0x3e800000=0.25f
  103c: v_mov_b32_e32 v59, 0
  1040: v_add_f32_e32 v88, v61, v66
  1044: v_mul_legacy_f32_e32 v78, 0x3e800000, v63            ; 0x3e800000=0.25f
  104c: v_mul_legacy_f32_e32 v63, v77, v76
  1050: v_mul_legacy_f32_e32 v74, 0x41480000, v20            ; 0x41480000=12.5f
  1058: v_fma_f32 v75, v62, v20, 1.0
  1060: v_add_f32_e32 v89, v64, v58
  1064: v_min_u32_e32 v72, v65, v60
  1068: v_fma_f32 v86, v80, v78, -v63
  1070: v_mul_legacy_f32_e32 v73, v73, v74
  1074: v_mul_legacy_f32_e32 v58, 0x42000000, v75            ; 0x42000000=32f
  107c: v_mov_b32_e32 v60, v59
  1080: v_mov_b32_e32 v64, v59
  1084: v_mov_b32_e32 v66, v59
  1088: v_mov_b32_e32 v63, v59
  108c: v_mov_b32_e32 v65, v59
  1090: v_mov_b32_e32 v68, v59
  1094: v_mov_b32_e32 v62, v59
  1098: v_mov_b32_e32 v67, v59
  109c: v_mov_b32_e32 v69, v59
  10a0: v_mov_b32_e32 v61, v59
  10a4: v_mov_b32_e32 v70, v59
  10a8: v_mov_b32_e32 v71, 0
  10ac: v_mul_legacy_f32_e32 v74, 0x3e800000, v89            ; 0x3e800000=0.25f
  10b4: v_mul_legacy_f32_e32 v75, 0x3e800000, v88            ; 0x3e800000=0.25f
  10bc: v_cmpx_lg_f32_e32 0, v86
  10c0: s_cbranch_execz 0x2f3                                ; -> L_1c90
  10c4: v_rcp_f32_e32 v59, v86
  10c8: s_load_dwordx4 s[4:7], s[8:9], 0x2c0
  10d0: s_mov_b32 s3, 0x3caaae5f                             ; 0x3caaae5f=0.0208351f
  10d8: v_mul_legacy_f32_e32 v60, v80, v59
  10dc: v_mul_legacy_f32_e64 v61, -v77, v59
  10e4: v_mul_legacy_f32_e64 v62, -v76, v59
  10ec: v_mul_legacy_f32_e32 v59, v78, v59
  10f0: v_mul_legacy_f32_e32 v63, v60, v60
  10f4: v_mul_legacy_f32_e32 v64, v61, v61
  10f8: v_mul_legacy_f32_e32 v60, v61, v60
  10fc: v_fmac_f32_e32 v63, v62, v62
  1100: v_fmac_f32_e32 v64, v59, v59
  1104: v_fmac_f32_e32 v60, v62, v59
  1108: s_waitcnt lgkmcnt(0)
  110c: s_buffer_load_dword s4, s[4:7], 0x120
  1114: v_add_f32_e32 v62, v64, v63
  1118: v_mul_legacy_f32_e32 v63, v64, v63
  111c: v_mul_legacy_f32_e32 v64, 0x3f00000a, v62            ; 0x3f00000a=0.5000006f
  1124: v_fma_f32 v63, v60, v60, -v63
  112c: v_fmac_f32_e32 v63, v64, v64
  1130: v_sqrt_f32_e32 v63, v63
  1134: v_fma_f32 v64, 0x3f00000a, v62, -v63                 ; 0x3f00000a=0.5000006f
  1140: v_fmac_f32_e32 v63, 0x3f00000a, v62                  ; 0x3f00000a=0.5000006f
  1148: v_rsq_f32_e32 v65, v64
  114c: v_fmac_f32_e64 v64, -v61, v61
  1154: v_mul_legacy_f32_e32 v61, v60, v60
  1158: v_sqrt_f32_e32 v62, v63
  115c: v_fmac_f32_e64 v64, -v59, v59
  1164: v_rsq_f32_e64 v63, v63 div:2
  116c: v_fmac_f32_e32 v61, v64, v64
  1170: v_mul_legacy_f32_e32 v62, v65, v62
  1174: v_rsq_f32_e32 v59, v61
  1178: v_min_f32_e32 v66, 0x44800000, v62                   ; 0x44800000=1024f
  1180: s_waitcnt lgkmcnt(0)
  1184: v_mul_legacy_f32_e32 v63, s4, v63
  1188: v_log_f32_e32 v62, v66
  118c: v_mul_legacy_f32_e32 v60, v59, v60
  1190: v_mul_legacy_f32_e32 v59, v64, v59
  1194: v_max_f32_e32 v63, 0x38d1b717, v63                   ; 0x38d1b717=0.0001f
  119c: v_rcp_f32_e32 v61, v60
  11a0: s_mov_b32 null, 0
  11a4: v_cmp_lt_f32_e64 s4, 0x80000000, v59                 ; 0x80000000=-0f
  11b0: v_cvt_i32_f32_e32 v62, v62
  11b4: v_cvt_f32_i32_e32 v62, v62
  11b8: v_mul_legacy_f32_e64 v64, -v59, v61
  11c0: v_exp_f32_e32 v62, v62
  11c4: v_and_b32_e32 v65, 0x7fffffff, v64
  11cc: v_cmp_nle_f32_e64 vcc_lo, |v64|, 1.0
  11d4: v_rcp_f32_e64 v61, |v64|
  11dc: v_cndmask_b32_e32 v61, v65, v61, vcc_lo
  11e0: v_mul_f32_e32 v65, v61, v61
  11e4: v_fma_f32 v67, v65, s3, 0xbdae5a36                   ; 0xbdae5a36=-0.085133f
  11f0: v_cmp_gt_f32_e64 s3, 0, v60
  11f8: v_fmaak_f32 v67, v67, v65, 0x3e3876e2                ; 0x3e3876e2=0.180141f
  1200: v_fmaak_f32 v67, v67, v65, 0xbea91d04                ; 0xbea91d04=-0.3302995f
  1208: v_fmaak_f32 v65, v67, v65, 0x3f7ff738                ; 0x3f7ff738=0.999866f
  1210: v_mul_f32_e32 v67, v61, v65
  1214: v_fma_f32 v65, -v61, v65, 0x3fc90fdb                 ; 0x3fc90fdb=1.570796f
  1220: v_max_f32_e32 v61, 1.0, v62
  1224: v_cndmask_b32_e32 v62, v67, v65, vcc_lo
  1228: v_cmp_nle_f32_e32 vcc_lo, 0, v64
  122c: v_max_f32_e32 v70, 2.0, v61
  1230: v_rcp_f32_e32 v78, v61
  1234: v_sub_f32_e32 v86, v66, v61
  1238: v_cndmask_b32_e64 v62, v62, -v62, vcc_lo
  1240: v_cmp_ge_f32_e32 vcc_lo, 0x80000000, v59             ; 0x80000000=-0f
  1248: v_rcp_f32_e32 v76, v70
  124c: v_mul_legacy_f32_e32 v66, 0x3fa2f983, v70            ; 0x3fa2f983=1.273239f
  1254: v_add_f32_e32 v64, 0x40490fdb, v62                   ; 0x40490fdb=3.141593f
  125c: s_and_b32 s5, s3, vcc_lo
  1260: v_add_f32_e32 v59, 0xc0490fdb, v62                   ; 0xc0490fdb=-3.141593f
  1268: s_and_b32 s3, s3, s4
  126c: v_mad_legacy_f32 v95, -v78, v86, 1.0 clamp
  1274: v_cndmask_b32_e64 v62, v62, v64, s5
  127c: v_cmp_eq_f32_e64 s5, 0, v60
  1284: v_mul_legacy_f32_e32 v60, 0x3fc90fdb, v76            ; 0x3fc90fdb=1.570796f
  128c: v_cndmask_b32_e64 v59, v62, v59, s3
  1294: s_and_b32 s3, s5, s4
  1298: v_log_f32_e32 v62, v63
  129c: v_cndmask_b32_e64 v59, v59, 0xbfc90fdb, s3           ; 0xbfc90fdb=-1.570796f
  12a8: s_and_b32 s3, s5, vcc_lo
  12ac: v_rcp_f32_e32 v63, v60
  12b0: v_cndmask_b32_e64 v77, v59, 0x3fc90fdb, s3           ; 0x3fc90fdb=1.570796f
  12bc: v_cvt_i32_f32_e32 v59, v62
  12c0: v_fract_f32_e32 v62, v62
  12c4: v_mul_legacy_f32_e32 v63, v77, v63
  12c8: v_add_nc_u32_e32 v65, 1, v59
  12cc: v_cvt_f32_i32_e32 v64, v59
  12d0: v_cvt_i32_f32_e32 v63, v63
  12d4: v_cvt_f32_i32_e32 v65, v65
  12d8: v_exp_f32_e32 v67, v64
  12dc: v_cvt_f32_i32_e32 v59, v63
  12e0: v_exp_f32_e32 v68, v65
  12e4: v_add_f32_e32 v63, 0.5, v59
  12e8: v_mul_legacy_f32_e32 v69, v59, v60
  12ec: v_mul_legacy_f32_e32 v59, v67, v67
  12f0: v_mul_legacy_f32_e32 v63, v63, v60
  12f4: v_mul_legacy_f32_e32 v60, v68, v68
  12f8: v_cmp_lt_f32_e32 vcc_lo, v77, v63
  12fc: v_cndmask_b32_e32 v80, v63, v69, vcc_lo
  1300: v_add_f32_e32 v69, v61, v61
  1304: v_cmp_eq_f32_e32 vcc_lo, 1.0, v61
  1308: v_mul_legacy_f32_e64 v63, v78, v86 clamp
  1310: v_mov_b32_e32 v70, v80
  1314: v_mov_b32_e32 v71, v80
  1318: v_sub_f32_e32 v77, v77, v80
  131c: v_add_f32_e32 v88, 0x40490fdb, v80                   ; 0x40490fdb=3.141593f
  1324: v_cmp_ge_f32_e64 s3, 0, v80
  132c: v_fmac_f32_e32 v70, 0x3ec90fdb, v76                  ; 0x3ec90fdb=0.3926991f
  1334: v_fmac_f32_e32 v71, 0x3f490fdb, v76                  ; 0x3f490fdb=0.7853982f
  133c: v_mul_legacy_f32_e64 v66, v77, v66 clamp
  1344: v_cndmask_b32_e64 v76, v80, v88, s3
  134c: s_and_saveexec_b32 s5, vcc_lo
  1350: s_cbranch_execz 33                                   ; -> L_13d8
  1354: v_mov_b32_e32 v80, 0
  1358: v_mov_b32_e32 v90, 1.0
  135c: s_mov_b32 s3, exec_lo
  1360: v_mov_b32_e32 v94, v80
  1364: v_mov_b32_e32 v77, v80
  1368: v_mov_b32_e32 v93, v90
  136c: v_mov_b32_e32 v89, v90
  1370: v_cmpx_gt_f32_e32 v62, v95
  1374: s_cbranch_execz 16                                   ; -> L_13b8
  1378: v_add_f32_e32 v78, -1.0, v62
  137c: v_rcp_f32_e32 v77, v63
  1380: v_mov_b32_e32 v80, 0
  1384: s_mov_b32 s4, exec_lo
  1388: v_add_f32_e32 v78, v78, v63
  138c: v_mul_legacy_f32_e64 v78, v77, v78 clamp
  1394: v_mov_b32_e32 v77, 1.0
  1398: v_cmpx_le_f32_e32 v78, v66
  139c: v_mov_b32_e32 v77, 0
  13a0: v_mov_b32_e32 v80, 1.0
  13a4: s_mov_b32 exec_lo, s4
  13a8: v_mov_b32_e32 v89, v80
  13ac: v_mov_b32_e32 v90, v77
  13b0: v_mov_b32_e32 v94, 1.0
  13b4: v_mov_b32_e32 v93, 0
L_13b8:
  13b8: s_mov_b32 exec_lo, s3
  13bc: v_mov_b32_e32 v88, v77
  13c0: v_mov_b32_e32 v86, v94
  13c4: v_mov_b32_e32 v96, v80
  13c8: v_mov_b32_e32 v78, v94
  13cc: v_mov_b32_e32 v95, 0
  13d0: v_mov_b32_e32 v91, 1.0
  13d4: v_mul_legacy_f32_e32 v66, v66, v63
L_13d8:
  13d8: s_andn2_b32 exec_lo, s5, exec_lo
  13dc: s_cbranch_execz 0x8b                                 ; -> L_160c
  13e0: v_add_f32_e32 v77, v66, v66
  13e4: v_cmp_gt_f32_e64 s3, 0.5, v66
  13ec: v_cmp_lt_f32_e64 s4, v77, v63
  13f4: s_and_b32 s3, s3, s4
  13f8: s_and_saveexec_b32 s4, s3
  13fc: s_cbranch_execz 29                                   ; -> L_1474
  1400: v_mov_b32_e32 v86, 0
  1404: s_mov_b32 s3, exec_lo
  1408: v_mov_b32_e32 v88, v86
  140c: v_mov_b32_e32 v80, v86
  1410: v_cmpx_gt_f32_e32 v62, v95
  1414: s_cbranch_execz 15                                   ; -> L_1454
  1418: v_add_f32_e32 v80, -1.0, v62
  141c: v_rcp_f32_e32 v78, v63
  1420: v_mov_b32_e32 v86, 1.0
  1424: s_mov_b32 s6, exec_lo
  1428: v_add_f32_e32 v80, v80, v63
  142c: v_mul_legacy_f32_e64 v88, v78, v80 clamp
  1434: v_mul_legacy_f32_e64 v77, v77, v78 clamp
  143c: v_mov_b32_e32 v80, 0
  1440: v_cmpx_le_f32_e32 v88, v77
  1444: v_mov_b32_e32 v80, 0.5
  1448: v_mov_b32_e32 v86, 0
  144c: s_mov_b32 exec_lo, s6
  1450: v_mov_b32_e32 v88, 1.0
L_1454:
  1454: s_mov_b32 exec_lo, s3
  1458: v_mov_b32_e32 v78, 0
  145c: v_mov_b32_e32 v91, 1.0
  1460: v_mov_b32_e32 v89, 0.5
  1464: v_mov_b32_e32 v94, v88
  1468: v_mov_b32_e32 v95, v78
  146c: v_mov_b32_e32 v93, v91
  1470: v_mov_b32_e32 v77, v78
L_1474:
  1474: s_andn2_b32 exec_lo, s4, exec_lo
  1478: s_cbranch_execz 97                                   ; -> L_1600
  147c: v_add_f32_e32 v77, -0.5, v66
  1480: s_mov_b32 s6, exec_lo
  1484: v_fma_f32 v78, v77, -2.0, 1.0
  148c: v_add_f32_e32 v77, v77, v77
  1490: v_cmpx_gt_f32_e32 v78, v63
  1494: s_cbranch_execz 54                                   ; -> L_1570
  1498: v_mov_b32_e32 v86, 1.0
  149c: v_mov_b32_e32 v80, 0.5
  14a0: v_mov_b32_e32 v78, 0
  14a4: s_mov_b32 s7, exec_lo
  14a8: v_mov_b32_e32 v91, v86
  14ac: v_mov_b32_e32 v94, v86
  14b0: v_mov_b32_e32 v89, v80
  14b4: v_mov_b32_e32 v77, v86
  14b8: v_cmpx_lt_f32_e32 v62, v95
  14bc: s_cbranch_execz 40                                   ; -> L_1560
  14c0: v_fma_f32 v77, v95, 0.5, 0.5
  14c8: v_fma_f32 v78, v95, -0.5, 0.5
  14d0: v_rcp_f32_e32 v80, v95
  14d4: v_mov_b32_e32 v91, 0
  14d8: v_sub_f32_e32 v77, v77, v78
  14dc: v_sub_f32_e32 v78, v66, v78
  14e0: v_rcp_f32_e32 v77, v77
  14e4: v_and_b32_e32 v86, 0x7fffffff, v80
  14ec: v_cmp_class_f32_e64 s3, v80, 0x204
  14f8: v_cndmask_b32_e64 v80, v80, v86, s3
  1500: v_mov_b32_e32 v86, 1.0
  1504: v_and_b32_e32 v88, 0x7fffffff, v77
  150c: v_cmp_class_f32_e64 s3, v77, 0x204
  1518: v_mul_legacy_f32_e64 v80, v80, v62 clamp
  1520: v_mov_b32_e32 v89, v86
  1524: v_cndmask_b32_e64 v88, v77, v88, s3
  152c: v_mov_b32_e32 v77, 0.5
  1530: s_mov_b32 s3, exec_lo
  1534: v_mul_legacy_f32_e64 v78, v88, v78 clamp
  153c: v_cmpx_le_f32_e32 v80, v78
  1540: v_mov_b32_e32 v91, 1.0
  1544: v_mov_b32_e32 v89, 0.5
  1548: v_mov_b32_e32 v86, 0
  154c: v_mov_b32_e32 v77, v91
  1550: s_mov_b32 exec_lo, s3
  1554: v_mov_b32_e32 v80, v91
  1558: v_mov_b32_e32 v78, v86
  155c: v_mov_b32_e32 v94, 0
L_1560:
  1560: s_mov_b32 exec_lo, s7
  1564: v_mov_b32_e32 v93, 0
  1568: v_mov_b32_e32 v88, v86
  156c: v_mov_b32_e32 v95, v93
L_1570:
  1570: s_andn2_b32 exec_lo, s6, exec_lo
  1574: s_cbranch_execz 34                                   ; -> L_1600
  1578: v_mov_b32_e32 v86, 0
  157c: v_mov_b32_e32 v93, 1.0
  1580: s_mov_b32 s3, exec_lo
  1584: v_mov_b32_e32 v88, v86
  1588: v_mov_b32_e32 v78, v86
  158c: v_mov_b32_e32 v80, v93
  1590: v_cmpx_gt_f32_e32 v62, v95
  1594: s_cbranch_execz 20                                   ; -> L_15e8
  1598: v_add_f32_e32 v80, -1.0, v62
  159c: v_add_f32_e32 v86, -1.0, v63
  15a0: v_rcp_f32_e32 v78, v63
  15a4: s_mov_b32 s7, exec_lo
  15a8: v_add_f32_e32 v88, v80, v63
  15ac: v_add_f32_e32 v77, v86, v77
  15b0: v_mov_b32_e32 v80, 0.5
  15b4: v_mul_legacy_f32_e64 v86, v78, v88 clamp
  15bc: v_mul_legacy_f32_e64 v77, v78, v77 clamp
  15c4: v_mov_b32_e32 v78, 0
  15c8: v_mov_b32_e32 v88, 1.0
  15cc: v_cmpx_le_f32_e32 v86, v77
  15d0: v_mov_b32_e32 v78, 1.0
  15d4: v_mov_b32_e32 v88, 0
  15d8: v_mov_b32_e32 v80, v78
  15dc: s_mov_b32 exec_lo, s7
  15e0: v_mov_b32_e32 v86, 1.0
  15e4: v_mov_b32_e32 v93, v88
L_15e8:
  15e8: s_mov_b32 exec_lo, s3
  15ec: v_mov_b32_e32 v91, 1.0
  15f0: v_mov_b32_e32 v89, 0.5
  15f4: v_mov_b32_e32 v94, v86
  15f8: v_mov_b32_e32 v95, v91
  15fc: v_mov_b32_e32 v77, v91
L_1600:
  1600: s_mov_b32 exec_lo, s4
  1604: v_mov_b32_e32 v96, 0
  1608: v_mov_b32_e32 v90, v91
L_160c:
  160c: s_mov_b32 exec_lo, s5
  1610: v_floor_f32_e32 v97, v13
  1614: v_floor_f32_e32 v98, v12
  1618: v_sub_f32_e32 v66, v77, v66
  161c: v_sub_f32_e32 v63, v78, v63
  1620: v_sub_f32_e32 v62, v62, v90
  1624: v_mul_f32_e32 v99, 0.5, v97
  1628: v_mul_f32_e32 v100, 0.5, v98
  162c: s_mov_b32 s7, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  1634: v_trunc_f32_e32 v99, v99
  1638: v_trunc_f32_e32 v100, v100
  163c: v_mac_f32_e64 v97, 2.0, -v99
  1644: v_mac_f32_e64 v98, 2.0, -v100
  164c: v_cvt_u32_f32_e32 v97, v97
  1650: v_cvt_u32_f32_e32 v98, v98
  1654: v_lshl_add_u32 v97, v97, 1, v98
  165c: v_cmp_eq_u32_e64 s5, 1, v97
  1664: v_cmp_eq_u32_e64 s4, 2, v97
  166c: v_cmp_eq_u32_e64 s3, 3, v97
  1674: v_cndmask_b32_e64 v98, v94, v93, s5
  167c: v_sub_f32_e32 v93, v93, v78
  1680: v_cndmask_b32_e64 v97, v98, v91, s4
  1688: v_cndmask_b32_e64 v98, v80, v95, s5
  1690: v_sub_f32_e32 v95, v95, v77
  1694: v_sub_f32_e32 v91, v91, v78
  1698: v_cndmask_b32_e64 v97, v97, v78, s3
  16a0: v_cndmask_b32_e64 v98, v98, v89, s4
  16a8: v_sub_f32_e32 v89, v89, v77
  16ac: v_cvt_u32_f32_e32 v97, v97
  16b0: v_cndmask_b32_e64 v98, v98, v77, s3
  16b8: v_cmp_eq_u32_e64 s6, 0, v97
  16c0: v_add_f32_e32 v98, v98, v98
  16c4: s_and_b32 s6, vcc_lo, s6
  16c8: v_cvt_u32_f32_e32 v98, v98
  16cc: v_cndmask_b32_e64 v76, v76, 0, s6
  16d4: v_cndmask_b32_e64 v70, v70, 0, s6
  16dc: v_cndmask_b32_e64 v71, v71, 0, s6
  16e4: v_cmp_eq_u32_e64 s6, 1, v97
  16ec: v_cmp_eq_u32_e32 vcc_lo, 1, v98
  16f0: v_cndmask_b32_e64 v61, v61, v69, s6
  16f8: v_cndmask_b32_e32 v70, v76, v70, vcc_lo
  16fc: v_cmp_eq_u32_e32 vcc_lo, 2, v98
  1700: v_sub_f32_e32 v76, v80, v77
  1704: v_cndmask_b32_e64 v80, v96, v86, s5
  170c: v_sub_f32_e32 v86, v86, v90
  1710: v_cndmask_b32_e32 v70, v70, v71, vcc_lo
  1714: v_cmp_ne_u32_e32 vcc_lo, 3, v98
  1718: v_cndmask_b32_e64 v80, v80, v88, s4
  1720: v_sub_f32_e32 v71, v94, v78
  1724: v_sub_f32_e32 v94, v96, v90
  1728: v_sub_f32_e32 v88, v88, v90
  172c: v_cndmask_b32_e32 v70, 0, v70, vcc_lo
  1730: v_cndmask_b32_e64 v80, v80, v90, s3
  1738: v_mul_legacy_f32_e32 v96, 0.15915494, v70
  173c: v_mul_f32_e32 v98, 0.15915494, v70
  1740: v_cvt_u32_f32_e32 v80, v80
  1744: v_mov_b32_e32 v99, v70
  1748: v_trunc_f32_e32 v96, v96
  174c: v_trunc_f32_e32 v98, v98
  1750: v_cmp_eq_u32_e32 vcc_lo, 1, v80
  1754: v_fma_f32 v70, v70, 0.15915494, -v96
  175c: v_mac_f32_e32 v99, 0xc0c90fdb, v98                   ; 0xc0c90fdb=-6.283185f
  1764: v_cndmask_b32_e32 v67, v67, v68, vcc_lo
  1768: v_cndmask_b32_e32 v64, v64, v65, vcc_lo
  176c: v_mul_legacy_f32_e32 v65, 0x3dd32618, v61            ; 0x3dd32618=0.1031f
  1774: v_sin_f32_e32 v68, v70
  1778: v_mul_legacy_f32_e32 v69, 0x3dd32618, v99            ; 0x3dd32618=0.1031f
  1780: v_mul_legacy_f32_e32 v80, v61, v67
  1784: v_mul_legacy_f32_e32 v64, 0x3dd32618, v64            ; 0x3dd32618=0.1031f
  178c: v_fract_f32_e32 v65, v65
  1790: v_cos_f32_e32 v70, v70
  1794: v_fract_f32_e32 v69, v69
  1798: v_cndmask_b32_e32 v59, v59, v60, vcc_lo
  179c: v_fract_f32_e32 v64, v64
  17a0: v_mul_legacy_f32_e32 v96, v68, v75
  17a4: v_mul_legacy_f32_e32 v68, v68, v74
  17a8: v_rcp_f32_e32 v67, v67
  17ac: v_add_f32_e32 v97, 0x420551ec, v69                   ; 0x420551ec=33.33f
  17b4: v_mul_legacy_f32_e32 v59, v59, v61
  17b8: v_fmac_f32_e32 v96, v70, v74
  17bc: v_fma_f32 v68, v70, v75, -v68
  17c4: v_rcp_f32_e32 v80, v80
  17c8: v_add_f32_e32 v70, 0x420551ec, v65                   ; 0x420551ec=33.33f
  17d0: v_mul_legacy_f32_e32 v74, v69, v97
  17d4: v_mul_legacy_f32_e32 v67, v96, v67
  17d8: v_rcp_f32_e32 v75, v89
  17dc: v_fmac_f32_e32 v74, v64, v70
  17e0: v_mul_legacy_f32_e32 v68, v68, v80
  17e4: v_add_f32_e32 v80, 0x420551ec, v64                   ; 0x420551ec=33.33f
  17ec: v_add_f32_e32 v64, v69, v64
  17f0: v_fmac_f32_e32 v67, 0xbf13cd3a, v68                  ; 0xbf13cd3a=-0.5773503f
  17f8: v_fmac_f32_e32 v74, v65, v80
  17fc: v_mul_legacy_f32_e32 v68, 0x3f93cd3a, v68            ; 0x3f93cd3a=1.154701f
  1804: v_mul_legacy_f32_e32 v70, v91, v75
  1808: v_mul_legacy_f32_e32 v78, v88, v75
  180c: v_fract_f32_e32 v69, v67
  1810: v_add_f32_e32 v65, v74, v65
  1814: v_fmac_f32_e32 v64, 2.0, v74
  1818: v_fract_f32_e32 v74, v68
  181c: v_floor_f32_e32 v67, v67
  1820: v_sub_f32_e32 v77, 1.0, v69
  1824: v_floor_f32_e32 v68, v68
  1828: v_mul_legacy_f32_e32 v64, v64, v65
  182c: v_fmac_f32_e64 v93, -v70, v95
  1834: v_cvt_i32_f32_e32 v67, v67
  1838: v_sub_f32_e32 v65, v77, v74
  183c: v_cvt_i32_f32_e32 v68, v68
  1840: v_fract_f32_e32 v64, v64
  1844: v_fmac_f32_e64 v71, -v70, v76
  184c: v_fmac_f32_e64 v63, -v70, v66
  1854: v_cmp_lt_f32_e64 s6, 0x80000000, v65                 ; 0x80000000=-0f
  1860: v_rcp_f32_e32 v88, v93
  1864: v_mul_legacy_f32_e32 v64, 0x4f800000, v64            ; 0x4f800000=f16(0,30)
  186c: v_fmac_f32_e64 v86, -v78, v95
  1874: v_fmac_f32_e64 v94, -v78, v76
  187c: v_cndmask_b32_e64 v77, 1.0, 0, s6
  1884: v_fmac_f32_e32 v62, v78, v66
  1888: v_cvt_u32_f32_e32 v64, v64
  188c: v_cvt_i32_f32_e32 v80, v77
  1890: v_sub_f32_e32 v89, 1.0, v77
  1894: v_mad_u32_u24 v64, 0xc083c5, v64, s7
  18a0: v_mul_legacy_f32_e32 v86, v86, v88
  18a4: v_add_nc_u32_e32 v90, v80, v67
  18a8: v_add_nc_u32_e32 v80, v80, v68
  18ac: v_cvt_i32_f32_e32 v70, v89
  18b0: v_fmac_f32_e64 v94, -v71, v86
  18b8: v_fmac_f32_e32 v62, v63, v86
  18bc: v_mad_u32_u24 v89, 0xc083c5, v90, s7
  18c8: v_mad_u32_u24 v80, 0xc083c5, v80, s7
  18d4: v_add_nc_u32_e32 v68, v70, v68
  18d8: v_add_nc_u32_e32 v67, v70, v67
  18dc: v_rcp_f32_e32 v86, v94
  18e0: v_mad_u32_u24 v70, v80, v64, v89
  18e8: v_mad_u32_u24 v68, 0xc083c5, v68, s7
  18f4: v_mad_u32_u24 v67, 0xc083c5, v67, s7
  1900: v_mad_u32_u24 v78, v70, v64, v80
  1908: v_mad_u32_u24 v89, v68, v64, v89
  1910: v_mad_u32_u24 v67, v80, v64, v67
  1918: v_lshrrev_b32_e32 v90, 12, v70
  191c: v_lshrrev_b32_e32 v93, 12, v78
  1920: v_mad_u32_u24 v68, v89, v64, v68
  1928: v_mad_u32_u24 v80, v67, v64, v80
  1930: v_mad_u32_u24 v91, v70, v78, v64
  1938: v_xor_b32_e32 v70, v90, v70
  193c: v_xor_b32_e32 v78, v93, v78
  1940: v_mad_u32_u24 v93, v89, v68, v64
  1948: v_lshrrev_b32_e32 v90, 12, v89
  194c: v_mad_u32_u24 v64, v67, v80, v64
  1954: v_lshrrev_b32_e32 v94, 12, v67
  1958: v_lshrrev_b32_e32 v96, 12, v91
  195c: v_lshrrev_b32_e32 v97, 12, v68
  1960: v_xor_b32_e32 v89, v90, v89
  1964: v_lshrrev_b32_e32 v90, 12, v80
  1968: v_lshrrev_b32_e32 v98, 12, v64
  196c: v_xor_b32_e32 v67, v94, v67
  1970: v_lshrrev_b32_e32 v94, 12, v93
  1974: v_xor_b32_e32 v91, v96, v91
  1978: v_xor_b32_e32 v80, v90, v80
  197c: v_xor_b32_e32 v64, v98, v64
  1980: v_xor_b32_e32 v68, v97, v68
  1984: v_xor_b32_e32 v90, v94, v93
  1988: v_mul_legacy_f32_e32 v93, v62, v86
  198c: v_mad_u32_u24 v70, v78, v91, v70
  1994: v_mad_u32_u24 v67, v80, v64, v67
  199c: v_fma_f32 v62, -v62, v86, 1.0
  19a4: v_mad_u32_u24 v89, v68, v90, v89
  19ac: v_fmac_f32_e32 v63, v93, v71
  19b0: v_and_b32_e32 v71, 0xffffff, v70
  19b8: v_and_b32_e32 v94, 0xffffff, v67
  19c0: v_and_b32_e32 v86, 0xffffff, v89
  19c8: v_mul_legacy_f32_e64 v60, -v63, v88
  19d0: v_cvt_f32_u32_e32 v71, v71
  19d4: v_cvt_f32_u32_e32 v94, v94
  19d8: v_fmac_f32_e32 v62, v63, v88
  19dc: v_cvt_f32_u32_e32 v86, v86
  19e0: v_fmac_f32_e32 v66, v60, v95
  19e4: v_fma_f32 v63, 0x34000000, v71, -1.0                 ; 0x34000000=1.192093e-07f
  19f0: v_cndmask_b32_e64 v60, v93, v60, s5
  19f8: v_fma_f32 v71, 0x34000000, v86, -1.0                 ; 0x34000000=1.192093e-07f
  1a04: v_fma_f32 v86, 0x34000000, v94, -1.0                 ; 0x34000000=1.192093e-07f
  1a10: v_fmac_f32_e32 v66, v93, v76
  1a14: v_add_f32_e64 v61, 0xbe7dc8b8, |v63|                 ; 0xbe7dc8b8=-0.247836f
  1a20: v_cmp_lg_f32_e32 vcc_lo, 0, v63
  1a24: v_add_f32_e64 v76, 0xbe7dc8b8, |v71|                 ; 0xbe7dc8b8=-0.247836f
  1a30: v_add_f32_e64 v88, 0xbe7dc8b8, |v86|                 ; 0xbe7dc8b8=-0.247836f
  1a3c: v_mul_legacy_f32_e64 v93, -v66, v75
  1a44: v_max_f32_e32 v61, 0, v61
  1a48: v_fmac_f32_e32 v62, v66, v75
  1a4c: v_max_f32_e32 v76, 0, v76
  1a50: v_max_f32_e32 v88, 0, v88
  1a54: v_cndmask_b32_e64 v60, v60, v93, s4
  1a5c: v_mul_legacy_f32_e32 v61, v61, v61
  1a60: v_mul_legacy_f32_e32 v66, v76, v76
  1a64: v_mul_legacy_f32_e32 v75, v88, v88
  1a68: v_cndmask_b32_e64 v60, v60, v62, s3
  1a70: v_fma_f32 v61, 0xbfe2209b, v61, 1.0                  ; 0xbfe2209b=-1.76662f
  1a7c: v_fma_f32 v76, v77, 2.0, -1.0
  1a84: v_fma_f32 v62, 0xbfe2209b, v66, 1.0                  ; 0xbfe2209b=-1.76662f
  1a90: v_fma_f32 v66, 0xbfe2209b, v75, 1.0                  ; 0xbfe2209b=-1.76662f
  1a9c: v_bfi_b32 v75, 0x7fffffff, 1.0, v63
  1aa8: v_log_f32_e32 v61, v61
  1aac: v_fma_f32 v74, v74, -v76, v77
  1ab4: v_fmac_f32_e64 v77, -v76, v69
  1abc: v_mul_legacy_f32_e32 v76, v65, v76
  1ac0: v_cndmask_b32_e32 v69, 0, v75, vcc_lo
  1ac4: v_log_f32_e32 v62, v62
  1ac8: v_bfi_b32 v75, 0x7fffffff, 1.0, v71
  1ad4: v_cmp_lg_f32_e32 vcc_lo, 0, v71
  1ad8: v_mad_u32_u24 v65, v70, v91, v78
  1ae0: v_bfi_b32 v78, 0x7fffffff, 1.0, v86
  1aec: v_log_f32_e32 v66, v66
  1af0: v_mul_legacy_f32_e32 v61, 0x3e831e5c, v61            ; 0x3e831e5c=0.256091f
  1af8: v_cndmask_b32_e32 v75, 0, v75, vcc_lo
  1afc: v_cmp_lg_f32_e32 vcc_lo, 0, v86
  1b00: v_mad_u32_u24 v70, v70, v65, v91
  1b08: v_mul_legacy_f32_e32 v62, 0x3e831e5c, v62            ; 0x3e831e5c=0.256091f
  1b10: v_fma_f32 v61, 0x3fa06c99, |v63|, -v61               ; 0x3fa06c99=1.253314f
  1b1c: v_and_b32_e32 v65, 0xffffff, v65
  1b24: v_mul_legacy_f32_e32 v66, 0x3e831e5c, v66            ; 0x3e831e5c=0.256091f
  1b2c: v_fma_f32 v62, 0x3fa06c99, |v71|, -v62               ; 0x3fa06c99=1.253314f
  1b38: v_mul_legacy_f32_e32 v61, v61, v73
  1b3c: v_cvt_f32_u32_e32 v65, v65
  1b40: v_fma_f32 v63, 0x3fa06c99, |v86|, -v66               ; 0x3fa06c99=1.253314f
  1b4c: v_mul_legacy_f32_e32 v62, v62, v73
  1b50: v_cndmask_b32_e32 v66, 0, v78, vcc_lo
  1b54: v_fma_f32 v61, v61, v69, v58
  1b5c: v_mul_legacy_f32_e32 v63, v63, v73
  1b60: v_fma_f32 v62, v62, v75, v58
  1b68: v_med3_f32 v61, v61, 0, 0x42480000                   ; 0x42480000=50f
  1b74: v_fmac_f32_e32 v58, v63, v66
  1b78: v_med3_f32 v62, v62, 0, 0x42480000                   ; 0x42480000=50f
  1b84: v_mad_u32_u24 v63, v89, v90, v68
  1b8c: v_mul_legacy_f32_e32 v61, 0x3fb8aa3b, v61            ; 0x3fb8aa3b=1.442695f
  1b94: v_mad_u32_u24 v66, v67, v64, v80
  1b9c: v_med3_f32 v58, v58, 0, 0x42480000                   ; 0x42480000=50f
  1ba8: v_mul_legacy_f32_e32 v62, 0x3fb8aa3b, v62            ; 0x3fb8aa3b=1.442695f
  1bb0: v_mad_u32_u24 v69, v89, v63, v90
  1bb8: v_exp_f32_e32 v61, v61
  1bbc: v_and_b32_e32 v68, 0xffffff, v70
  1bc4: v_mul_legacy_f32_e32 v58, 0x3fb8aa3b, v58            ; 0x3fb8aa3b=1.442695f
  1bcc: v_mad_u32_u24 v64, v67, v66, v64
  1bd4: v_and_b32_e32 v63, 0xffffff, v63
  1bdc: v_exp_f32_e32 v62, v62
  1be0: v_cvt_f32_u32_e32 v67, v68
  1be4: v_and_b32_e32 v68, 0xffffff, v69
  1bec: v_and_b32_e32 v66, 0xffffff, v66
  1bf4: v_and_b32_e32 v64, 0xffffff, v64
  1bfc: v_exp_f32_e32 v58, v58
  1c00: v_mul_legacy_f32_e32 v69, v61, v59
  1c04: v_mul_legacy_f32_e32 v61, 0x38000000, v65            ; 0x38000000=3.051758e-05f
  1c0c: v_cvt_f32_u32_e32 v65, v68
  1c10: v_cvt_f32_u32_e32 v63, v63
  1c14: v_mul_legacy_f32_e32 v62, v62, v59
  1c18: v_max_f32_e32 v68, 0x38d1b717, v69                   ; 0x38d1b717=0.0001f
  1c20: v_cvt_f32_u32_e32 v64, v64
  1c24: v_cvt_f32_u32_e32 v66, v66
  1c28: v_mul_legacy_f32_e32 v70, 0x38000000, v63            ; 0x38000000=3.051758e-05f
  1c30: v_mul_legacy_f32_e32 v58, v58, v59
  1c34: v_max_f32_e32 v71, 0x38d1b717, v62                   ; 0x38d1b717=0.0001f
  1c3c: v_rcp_f32_e64 v73, -v68
  1c44: v_mul_legacy_f32_e32 v62, 0x38000000, v67            ; 0x38000000=3.051758e-05f
  1c4c: v_mul_legacy_f32_e32 v67, 0x38000000, v65            ; 0x38000000=3.051758e-05f
  1c54: v_max_f32_e32 v58, 0x38d1b717, v58                   ; 0x38d1b717=0.0001f
  1c5c: v_mul_legacy_f32_e32 v63, v68, v60
  1c60: v_rcp_f32_e32 v75, v71
  1c64: v_mul_legacy_f32_e32 v69, 0x38000000, v64            ; 0x38000000=3.051758e-05f
  1c6c: v_mul_legacy_f32_e32 v65, v71, v60
  1c70: v_mul_legacy_f32_e32 v68, v58, v60
  1c74: v_mul_legacy_f32_e32 v59, 0x38000000, v66            ; 0x38000000=3.051758e-05f
  1c7c: v_rcp_f32_e32 v78, v58
  1c80: v_mul_legacy_f32_e32 v60, v76, v73
  1c84: v_mov_b32_e32 v71, 1
  1c88: v_mul_legacy_f32_e32 v64, v75, v74
  1c8c: v_mul_legacy_f32_e32 v66, v78, v77
L_1c90:
  1c90: s_mov_b32 exec_lo, s16
  1c94: s_load_dwordx4 s[4:7], s[8:9], 0x300
  1c9c: s_waitcnt lgkmcnt(0)
  1ca0: s_buffer_load_dword s38, s[4:7], 0x5f0
  1ca8: s_waitcnt lgkmcnt(0)
  1cac: s_add_i32 s3, s38, 18
  1cb0: s_and_b32 s3, s3, 63
  1cb4: v_cvt_f32_ubyte0_e32 v58, s3
  1cb8: v_cmp_lt_f32_e64 s3, 0, v36
  1cc0: v_mul_legacy_f32_e32 v73, 0x40b2d2d8, v58            ; 0x40b2d2d8=5.588238f
  1cc8: v_mov_b32_e32 v58, 0
  1ccc: s_and_saveexec_b32 s4, s3
  1cd0: s_cbranch_execz 23                                   ; -> L_1d30
  1cd4: v_cvt_i32_f32_e32 v58, v12
  1cd8: v_cvt_i32_f32_e32 v74, v13
  1cdc: v_cvt_f32_i32_e32 v58, v58
  1ce0: v_cvt_f32_i32_e32 v74, v74
  1ce4: v_add_f32_e32 v58, v73, v58
  1ce8: v_add_f32_e32 v73, v73, v74
  1cec: v_mul_legacy_f32_e64 v74, 0x40a00000, v36 clamp      ; 0x40a00000=5f
  1cf8: v_mul_legacy_f32_e32 v58, 0x3bbf4590, v58            ; 0x3bbf4590=0.00583715f
  1d00: v_fmac_f32_e32 v58, 0x3d897143, v73                  ; 0x3d897143=0.06711056f
  1d08: v_and_b32_e32 v73, 7, v6
  1d0c: v_fract_f32_e32 v58, v58
  1d10: v_cmp_eq_u32_e32 vcc_lo, 2, v73
  1d14: v_mul_legacy_f32_e32 v58, 0x4253ee82, v58            ; 0x4253ee82=52.98292f
  1d1c: v_cndmask_b32_e64 v73, 3, 0, vcc_lo
  1d24: v_fract_f32_e32 v58, v58
  1d28: v_cmp_lt_f32_e32 vcc_lo, v58, v74
  1d2c: v_cndmask_b32_e32 v58, 0, v73, vcc_lo
L_1d30:
  1d30: s_mov_b32 exec_lo, s4
  1d34: v_mul_legacy_f32_e32 v73, v26, v26
  1d38: v_mul_legacy_f32_e32 v74, v30, v30
  1d3c: v_mov_b32_e32 v77, 0x3a83126f                        ; 0x3a83126f=0.001f
  1d44: v_mov_b32_e32 v78, 0
  1d48: v_max_f32_e32 v73, 0x3a83126f, v73                   ; 0x3a83126f=0.001f
  1d50: v_mul_legacy_f32_e32 v75, v73, v73
  1d54: v_fma_f32 v76, -v73, v73, 1.0
  1d5c: v_fmac_f32_e32 v75, v74, v76
  1d60: v_add_f32_e32 v76, 0xbda3d70a, v26                   ; 0xbda3d70a=-0.08f
  1d68: v_sqrt_f32_e32 v75, v75
  1d6c: v_mul_legacy_f32_e64 v76, 0x3f8b2164, v76 clamp      ; 0x3f8b2164=1.086957f
  1d78: s_and_saveexec_b32 s4, s3
  1d7c: v_mul_legacy_f32_e32 v77, v56, v56
  1d80: v_add_f32_e32 v78, 0xbda3d70a, v56                   ; 0xbda3d70a=-0.08f
  1d88: v_max_f32_e32 v77, 0x3a83126f, v77                   ; 0x3a83126f=0.001f
  1d90: v_mul_legacy_f32_e64 v78, 0x3f8b2164, v78 clamp      ; 0x3f8b2164=1.086957f
  1d9c: s_mov_b32 exec_lo, s4
  1da0: s_and_saveexec_b32 s4, s3
  1da4: s_cbranch_execz 43                                   ; -> L_1e54
  1da8: v_sqrt_f32_e32 v80, v19
  1dac: s_mov_b32 s5, 0x40151eb8                             ; 0x40151eb8=2.33f
  1db4: v_sqrt_f32_e32 v86, v18
  1db8: v_sqrt_f32_e32 v88, v17
  1dbc: v_fma_f32 v89, 0xbea8f5c4, v80, s5                   ; 0xbea8f5c4=-0.33f
  1dc8: v_fma_f32 v90, 0xbea8f5c4, v86, s5                   ; 0xbea8f5c4=-0.33f
  1dd4: v_rcp_f32_e32 v89, v89
  1dd8: v_fma_f32 v91, 0xbea8f5c4, v88, s5                   ; 0xbea8f5c4=-0.33f
  1de4: v_rcp_f32_e32 v90, v90
  1de8: s_mov_b32 s5, 0xbea8f5c4                             ; 0xbea8f5c4=-0.33f
  1df0: v_fma_f32 v80, 0x40151eb8, v80, s5                   ; 0x40151eb8=2.33f
  1dfc: v_fma_f32 v86, 0x40151eb8, v86, s5                   ; 0x40151eb8=2.33f
  1e08: v_rcp_f32_e32 v91, v91
  1e0c: v_fma_f32 v88, 0x40151eb8, v88, s5                   ; 0x40151eb8=2.33f
  1e18: v_mul_legacy_f32_e64 v80, v80, v89 clamp
  1e20: v_mul_legacy_f32_e64 v86, v86, v90 clamp
  1e28: v_fma_f32 v80, v80, v80, -v19
  1e30: v_mul_legacy_f32_e64 v88, v88, v91 clamp
  1e38: v_fma_f32 v86, v86, v86, -v18
  1e40: v_fmac_f32_e32 v19, v80, v36
  1e44: v_fma_f32 v88, v88, v88, -v17
  1e4c: v_fmac_f32_e32 v18, v86, v36
  1e50: v_fmac_f32_e32 v17, v88, v36
L_1e54:
  1e54: s_mov_b32 exec_lo, s4
  1e58: s_mov_b32 s4, exec_lo
  1e5c: v_cmpx_lt_f32_e32 0, v57
  1e60: s_cbranch_execz 37                                   ; -> L_1ef8
  1e64: v_sqrt_f32_e32 v19, v19
  1e68: s_mov_b32 s5, 0x40151eb8                             ; 0x40151eb8=2.33f
  1e70: v_sqrt_f32_e32 v18, v18
  1e74: v_sqrt_f32_e32 v17, v17
  1e78: v_fma_f32 v57, 0xbea8f5c4, v19, s5                   ; 0xbea8f5c4=-0.33f
  1e84: v_fma_f32 v80, 0xbea8f5c4, v18, s5                   ; 0xbea8f5c4=-0.33f
  1e90: v_rcp_f32_e32 v57, v57
  1e94: v_fma_f32 v86, 0xbea8f5c4, v17, s5                   ; 0xbea8f5c4=-0.33f
  1ea0: v_rcp_f32_e32 v80, v80
  1ea4: s_mov_b32 s5, 0xbea8f5c4                             ; 0xbea8f5c4=-0.33f
  1eac: v_fma_f32 v19, 0x40151eb8, v19, s5                   ; 0x40151eb8=2.33f
  1eb8: v_fma_f32 v18, 0x40151eb8, v18, s5                   ; 0x40151eb8=2.33f
  1ec4: v_rcp_f32_e32 v86, v86
  1ec8: v_fma_f32 v17, 0x40151eb8, v17, s5                   ; 0x40151eb8=2.33f
  1ed4: v_mul_legacy_f32_e64 v19, v19, v57 clamp
  1edc: v_mul_legacy_f32_e64 v18, v18, v80 clamp
  1ee4: v_mul_legacy_f32_e32 v19, v19, v19
  1ee8: v_mul_legacy_f32_e64 v17, v17, v86 clamp
  1ef0: v_mul_legacy_f32_e32 v18, v18, v18
  1ef4: v_mul_legacy_f32_e32 v17, v17, v17
L_1ef8:
  1ef8: s_mov_b32 exec_lo, s4
  1efc: v_cmp_eq_u32_e64 s4, 0xffff, v5
  1f08: v_mov_b32_e32 v57, 0
  1f0c: s_mov_b32 s5, exec_lo
  1f10: v_cmpx_ne_u32_e32 0xffff, v5
  1f18: s_cbranch_execz 27                                   ; -> L_1f88
  1f1c: s_load_dwordx4 s[16:19], s[8:9], 0x540
  1f24: s_mov_b32 s6, exec_lo
  1f28: s_waitcnt lgkmcnt(0)
  1f2c: buffer_load_dword v57, v5, s[16:19], 0 idxen offset:12
  1f34: v_nop
  1f38: s_load_dwordx4 s[16:19], s[8:9], 0xe0
  1f40: s_waitcnt vmcnt(0)
  1f44: v_lshrrev_b32_e32 v57, 16, v57
  1f48: s_waitcnt lgkmcnt(0)
  1f4c: buffer_load_dword v57, v57, s[16:19], 0 idxen offset:4
  1f54: s_waitcnt vmcnt(0)
  1f58: v_lshrrev_b32_e32 v57, 2, v57
  1f5c: v_and_b32_e32 v80, 1, v57
  1f60: v_mov_b32_e32 v57, 0
  1f64: v_cmpx_eq_u32_e32 1, v80
  1f68: s_cbranch_execz 7                                    ; -> L_1f88
  1f6c: s_load_dwordx4 s[16:19], s[8:9], 0x1640
  1f74: s_waitcnt lgkmcnt(0)
  1f78: s_buffer_load_dword s7, s[16:19], 0x1ec
  1f80: s_waitcnt lgkmcnt(0)
  1f84: v_mov_b32_e32 v57, s7
L_1f88:
  1f88: s_mov_b32 exec_lo, s5
  1f8c: s_load_dwordx8 s[16:23], s[8:9], 0x1400
  1f94: v_mov_b32_e32 v80, 0
  1f98: v_mov_b32_e32 v96, v80
  1f9c: s_waitcnt lgkmcnt(0)
  1fa0: image_load v86, [v84,v83], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1fac: v_nop
  1fb0: s_load_dwordx4 s[16:19], s[8:9], 0x1640
  1fb8: s_waitcnt lgkmcnt(0)
  1fbc: s_buffer_load_dwordx2 s[36:37], s[16:19], 0x1d8
  1fc4: s_waitcnt lgkmcnt(0)
  1fc8: v_cmp_le_f32_e64 s5, s37, 0
  1fd0: v_cmp_le_f32_e64 s6, s36, 0
  1fd8: s_and_b32 s5, s6, s5
  1fdc: s_and_b32 vcc_lo, exec_lo, s5
  1fe0: s_waitcnt vmcnt(0)
  1fe4: v_max_f32_e32 v79, v79, v86
  1fe8: s_cbranch_vccnz 0x270                                ; -> L_29ac
  1fec: s_load_dwordx4 s[24:27], s[12:13], 0x80
  1ff4: s_load_dwordx8 s[16:23], s[12:13], 0x120
  1ffc: v_add_f32_e32 v80, 1.0, v82
  2000: v_add_f32_e32 v86, 1.0, v81
  2004: s_mov_b32 s29, 0xc00000
  200c: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2014: s_mov_b32 s31, 0
  2018: s_movk_i32 s28, 0x92
  201c: v_and_b32_e32 v84, -2, v84
  2020: v_and_b32_e32 v83, -2, v83
  2024: s_waitcnt lgkmcnt(0)
  2028: s_buffer_load_dwordx4 s[24:27], s[24:27], 68
  2030: s_waitcnt lgkmcnt(0)
  2034: v_mul_legacy_f32_e32 v80, s26, v80
  2038: v_mul_legacy_f32_e32 v86, s27, v86
  203c: image_gather4_lz v[98:101], [v80,v86], s[16:23], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2048: s_waitcnt vmcnt(0)
  204c: v_bfe_u32 v80, v98, 6, 5
  2054: v_bfe_u32 v86, v99, 6, 5
  205c: v_and_b32_e32 v96, 63, v101
  2060: v_cvt_f32_ubyte0_e32 v80, v80
  2064: v_cvt_f32_ubyte0_e32 v88, v86
  2068: v_mul_legacy_f32_e64 v86, 0x3d042108, v80 clamp      ; 0x3d042108=0.03225806f
  2074: v_bfe_u32 v80, v100, 6, 5
  207c: v_mul_legacy_f32_e64 v89, 0x3d042108, v88 clamp      ; 0x3d042108=0.03225806f
  2088: v_cmp_lt_f32_e32 vcc_lo, 0, v86
  208c: v_cvt_f32_ubyte0_e32 v80, v80
  2090: v_cmp_lt_f32_e64 s5, 0, v89
  2098: v_mul_legacy_f32_e64 v88, 0x3d042108, v80 clamp      ; 0x3d042108=0.03225806f
  20a4: v_bfe_u32 v80, v101, 6, 5
  20ac: s_or_b32 s5, vcc_lo, s5
  20b0: v_cmp_lt_f32_e32 vcc_lo, 0, v88
  20b4: v_cvt_f32_ubyte0_e32 v80, v80
  20b8: s_or_b32 s5, s5, vcc_lo
  20bc: v_mul_legacy_f32_e64 v90, 0x3d042108, v80 clamp      ; 0x3d042108=0.03225806f
  20c8: v_bfe_u32 v80, v98, 11, 5
  20d0: v_cmp_lt_f32_e32 vcc_lo, 0, v90
  20d4: v_cvt_f32_ubyte0_e32 v80, v80
  20d8: s_or_b32 s5, s5, vcc_lo
  20dc: v_mul_legacy_f32_e64 v93, 0x3d042108, v80 clamp      ; 0x3d042108=0.03225806f
  20e8: v_and_b32_e32 v80, 63, v98
  20ec: v_cvt_f32_ubyte0_e32 v80, v80
  20f0: v_mul_legacy_f32_e64 v98, 0x3c820821, v80 clamp      ; 0x3c820821=0.01587302f
  20fc: v_bfe_u32 v80, v99, 11, 5
  2104: v_cvt_f32_ubyte0_e32 v80, v80
  2108: v_mul_legacy_f32_e64 v95, 0x3d042108, v80 clamp      ; 0x3d042108=0.03225806f
  2114: v_and_b32_e32 v80, 63, v99
  2118: v_cvt_f32_ubyte0_e32 v80, v80
  211c: v_mul_legacy_f32_e64 v99, 0x3c820821, v80 clamp      ; 0x3c820821=0.01587302f
  2128: v_bfe_u32 v80, v100, 11, 5
  2130: v_cvt_f32_ubyte0_e32 v80, v80
  2134: v_mul_legacy_f32_e64 v91, 0x3d042108, v80 clamp      ; 0x3d042108=0.03225806f
  2140: v_and_b32_e32 v80, 63, v100
  2144: v_cvt_f32_ubyte0_e32 v80, v80
  2148: v_mul_legacy_f32_e64 v97, 0x3c820821, v80 clamp      ; 0x3c820821=0.01587302f
  2154: v_bfe_u32 v80, v101, 11, 5
  215c: v_cvt_f32_ubyte0_e32 v80, v80
  2160: v_mul_legacy_f32_e64 v94, 0x3d042108, v80 clamp      ; 0x3d042108=0.03225806f
  216c: v_cvt_f32_ubyte0_e32 v80, v96
  2170: v_mul_legacy_f32_e64 v100, 0x3c820821, v80 clamp     ; 0x3c820821=0.01587302f
  217c: s_and_saveexec_b32 s39, s5
  2180: s_cbranch_execz 0xfd                                 ; -> L_2578
  2184: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  218c: v_add_f32_e64 v80, s24, -1.0
  2194: v_add_f32_e64 v96, s25, -1.0
  219c: v_add_nc_u32_e32 v101, 2, v83
  21a0: v_add_nc_u32_e32 v102, 2, v84
  21a4: s_load_dwordx4 s[28:31], s[12:13], 0x80
  21ac: v_cvt_u32_f32_e32 v80, v80
  21b0: v_cvt_u32_f32_e32 v96, v96
  21b4: v_mul_legacy_f32_e32 v103, 0.5, v82
  21b8: v_mul_legacy_f32_e32 v104, 0.5, v81
  21bc: v_max_f32_e32 v105, 0x3727c5ac, v7                   ; 0x3727c5ac=1e-05f
  21c4: v_min_u32_e32 v84, v80, v84
  21c8: v_min_u32_e32 v101, v96, v101
  21cc: v_min_u32_e32 v80, v80, v102
  21d0: v_min_u32_e32 v83, v96, v83
  21d4: v_fract_f32_e32 v103, v103
  21d8: v_fract_f32_e32 v104, v104
  21dc: v_mul_legacy_f32_e32 v105, 0x3e000000, v105          ; 0x3e000000=0.125f
  21e4: s_waitcnt lgkmcnt(0)
  21e8: image_load v108, [v84,v101], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  21f4: image_load v101, [v80,v101], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2200: image_load v84, [v84,v83], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  220c: image_load v80, [v80,v83], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2218: v_sub_f32_e32 v106, 1.0, v103
  221c: s_buffer_load_dwordx2 s[6:7], s[28:31], 52
  2224: v_sub_f32_e32 v107, 1.0, v104
  2228: v_mul_legacy_f32_e32 v96, v104, v103
  222c: s_load_dwordx4 s[20:23], s[8:9], 0x1640
  2234: v_mul_legacy_f32_e32 v83, v106, v104
  2238: s_load_dwordx4 s[16:19], s[8:9], 0x1620
  2240: v_mul_legacy_f32_e32 v102, v107, v106
  2244: v_mul_legacy_f32_e32 v103, v107, v103
  2248: s_waitcnt lgkmcnt(0)
  224c: v_sub_f32_e64 v104, s7, s6
  2254: v_mov_b32_e32 v106, s6
  2258: v_mul_legacy_f32_e64 v107, s7, s6
  2260: s_buffer_load_dword s16, s[16:19], 0xacc
  2268: s_waitcnt vmcnt(3)
  226c: v_fma_f32 v108, v104, v108, s6
  2274: s_waitcnt vmcnt(2)
  2278: v_fma_f32 v101, v104, v101, s6
  2280: s_waitcnt vmcnt(1)
  2284: v_fmac_f32_e32 v106, v104, v84
  2288: s_waitcnt vmcnt(0)
  228c: v_fma_f32 v80, v104, v80, s6
  2294: s_buffer_load_dwordx2 s[6:7], s[20:23], 0x1e4
  229c: v_rcp_f32_e32 v84, v108
  22a0: v_rcp_f32_e32 v101, v101
  22a4: v_rcp_f32_e32 v104, v106
  22a8: v_fma_f32 v84, v107, v84, -v7
  22b0: v_rcp_f32_e32 v80, v80
  22b4: v_cmp_lt_f32_e64 s5, |v84|, v105
  22bc: v_fma_f32 v101, v107, v101, -v7
  22c4: v_fma_f32 v104, v107, v104, -v7
  22cc: v_cndmask_b32_e64 v84, 0, 1.0, s5
  22d4: v_cmp_lt_f32_e64 s5, |v101|, v105
  22dc: v_fma_f32 v80, v107, v80, -v7
  22e4: v_cndmask_b32_e64 v101, 0, 1.0, s5
  22ec: v_cmp_lt_f32_e64 s5, |v104|, v105
  22f4: v_mul_legacy_f32_e32 v96, v96, v101
  22f8: v_cndmask_b32_e64 v104, 0, 1.0, s5
  2300: v_cmp_lt_f32_e64 s5, |v80|, v105
  2308: v_mul_legacy_f32_e32 v101, v83, v84
  230c: v_fma_f32 v83, v83, v84, v96
  2314: v_mul_legacy_f32_e32 v102, v102, v104
  2318: v_cndmask_b32_e64 v80, 0, 1.0, s5
  2320: v_mul_legacy_f32_e32 v84, v99, v96
  2324: v_mul_legacy_f32_e32 v89, v89, v96
  2328: v_mul_legacy_f32_e32 v95, v95, v96
  232c: s_mov_b32 s5, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  2334: v_mul_legacy_f32_e32 v104, v103, v80
  2338: v_fma_f32 v80, v103, v80, v102
  2340: v_fmac_f32_e32 v84, v98, v101
  2344: v_fmac_f32_e32 v89, v86, v101
  2348: v_fmac_f32_e32 v95, v93, v101
  234c: v_add_f32_e32 v80, v83, v80
  2350: v_fmac_f32_e32 v84, v100, v102
  2354: v_fmac_f32_e32 v89, v90, v102
  2358: v_fmac_f32_e32 v95, v94, v102
  235c: v_rcp_f32_e32 v80, v80
  2360: v_fmac_f32_e32 v84, v97, v104
  2364: v_fmac_f32_e32 v89, v88, v104
  2368: v_fmac_f32_e32 v95, v91, v104
  236c: v_mul_legacy_f32_e64 v83, v84, v80 clamp
  2374: v_mad_legacy_f32 v84, -v84, v80, 1.0 clamp
  237c: v_mul_legacy_f32_e64 v88, v89, v80 clamp
  2384: v_mul_legacy_f32_e64 v80, v95, v80 clamp
  238c: v_add_f32_e32 v97, 0x3e4ccccd, v83                   ; 0x3e4ccccd=0.2f
  2394: s_waitcnt lgkmcnt(0)
  2398: v_fma_f32 v89, -s6, v83, -0.5
  23a0: v_mul_legacy_f32_e32 v88, s36, v88
  23a4: v_mul_legacy_f32_e32 v80, v84, v80
  23a8: v_mul_legacy_f32_e32 v83, s16, v83
  23ac: v_mul_legacy_f32_e32 v97, v97, v97
  23b0: v_mul_legacy_f32_e32 v80, s37, v80
  23b4: v_rcp_f32_e32 v86, v97
  23b8: v_fma_f32 v86, v86, s5, 0xbcea4a8c                   ; 0xbcea4a8c=-0.0286f
  23c4: v_cmp_lt_f32_e64 s5, 0, v80
  23cc: v_sub_f32_e32 v86, v86, v84
  23d0: v_fma_f32 v86, s7, v86, v84
  23d8: v_exp_f32_e32 v84, v89
  23dc: v_mul_legacy_f32_e32 v96, v88, v86
  23e0: v_cmp_lt_f32_e32 vcc_lo, 0, v96
  23e4: v_mul_legacy_f32_e32 v84, v84, v87
  23e8: s_or_b32 s5, vcc_lo, s5
  23ec: s_and_saveexec_b32 s6, s5
  23f0: s_cbranch_execz 96                                   ; -> L_2574
  23f4: s_and_b32 s5, s38, 63
  23f8: s_load_dwordx4 s[32:35], s[8:9], 0x300
  2400: v_cvt_f32_ubyte0_e32 v86, s5
  2404: s_load_dwordx4 s[28:31], s[8:9], 0x1620
  240c: v_add_f32_e64 v88, |v8|, -0.5 clamp mul:2
  2414: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  241c: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2424: v_mul_legacy_f32_e32 v86, 0x40b2d2d8, v86            ; 0x40b2d2d8=5.588238f
  242c: s_mov_b32 s41, 0xc00000
  2434: s_mov_b32 s40, 0
  2438: s_mov_b32 s43, 0
  243c: v_add_f32_e32 v81, v86, v81
  2440: v_add_f32_e32 v82, v86, v82
  2444: v_add_f32_e64 v86, |v9|, -0.5 clamp mul:2
  244c: v_mul_legacy_f32_e32 v81, 0x3bbf4590, v81            ; 0x3bbf4590=0.00583715f
  2454: s_waitcnt lgkmcnt(0)
  2458: s_buffer_load_dword s5, s[32:35], 0x608
  2460: v_fmac_f32_e32 v81, 0x3d897143, v82                  ; 0x3d897143=0.06711056f
  2468: v_add_f32_e64 v82, |v10|, -0.5 clamp mul:2
  2470: s_buffer_load_dword s7, s[28:31], 0x75c
  2478: s_buffer_load_dwordx4 s[28:31], s[28:31], 0x764
  2480: v_fract_f32_e32 v81, v81
  2484: v_add_f32_e32 v82, v86, v82
  2488: v_mul_legacy_f32_e32 v81, 0x4253ee82, v81            ; 0x4253ee82=52.98292f
  2490: v_add_f32_e32 v88, v82, v88
  2494: v_fract_f32_e32 v81, v81
  2498: v_mul_legacy_f32_e32 v81, v88, v81
  249c: s_waitcnt lgkmcnt(0)
  24a0: v_mul_legacy_f32_e64 v88, 0x3cc391d1, s5             ; 0x3cc391d1=0.02387324f
  24ac: v_fma_f32 v83, v83, s30, 1.0
  24b4: v_cmp_lt_f32_e64 s5, v81, v82
  24bc: v_cmp_lt_f32_e32 vcc_lo, v81, v86
  24c0: v_log_f32_e32 v83, v83
  24c4: s_or_b32 s5, vcc_lo, s5
  24c8: v_cndmask_b32_e64 v84, v85, v84, s5
  24d0: v_cndmask_b32_e32 v85, v11, v85, vcc_lo
  24d4: v_fma_f32 v81, s28, v84, v88
  24dc: v_mul_legacy_f32_e32 v82, s28, v85
  24e0: v_fma_f32 v86, s28, v85, 0.5
  24e8: v_fma_f32 v89, s28, v84, 0.5
  24f0: v_fma_f32 v85, s28, v85, v88
  24f8: v_mul_legacy_f32_e32 v81, 0x3d99999a, v81            ; 0x3d99999a=0.075f
  2500: v_mul_legacy_f32_e32 v82, 0x3d99999a, v82            ; 0x3d99999a=0.075f
  2508: v_subrev_f32_e32 v86, v88, v86
  250c: v_max_f32_e32 v83, 0, v83
  2510: image_sample_lz v[81:82], [v82,v81], s[16:23], s[40:43] dmask:0x6 dim:SQ_RSRC_IMG_2D
  251c: v_nop
  2520: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  2528: s_waitcnt vmcnt(0)
  252c: v_fma_f32 v84, s28, v84, v82
  2534: v_add_f32_e32 v85, v85, v81
  2538: v_sub_f32_e32 v82, v89, v82
  253c: v_sub_f32_e32 v81, v86, v81
  2540: s_waitcnt lgkmcnt(0)
  2544: image_sample_l v81, [v81,v82,v83], s[16:23], s[40:43] dmask:0x4 dim:SQ_RSRC_IMG_2D
  2550: image_sample_l v82, [v85,v84,v83], s[16:23], s[40:43] dmask:0x4 dim:SQ_RSRC_IMG_2D
  255c: s_waitcnt vmcnt(0)
  2560: v_add_f32_e64 v81, v81, v82 div:2
  2568: v_mul_legacy_f32_e32 v81, s7, v81
  256c: v_mul_legacy_f32_e32 v80, v81, v80
  2570: v_mul_legacy_f32_e32 v96, v81, v96
L_2574:
  2574: s_mov_b32 exec_lo, s6
L_2578:
  2578: s_andn2_b32 exec_lo, s39, exec_lo
  257c: s_cbranch_execz 0x10a                                ; -> L_29a8
  2580: v_cmp_lt_f32_e32 vcc_lo, 0, v95
  2584: v_cmp_lt_f32_e64 s6, 0, v93
  258c: v_mov_b32_e32 v80, 0
  2590: v_cmp_lt_f32_e64 s5, 0, v91
  2598: v_cmp_lt_f32_e64 s7, 0, v94
  25a0: s_or_b32 s6, s6, vcc_lo
  25a4: v_mov_b32_e32 v96, v80
  25a8: s_or_b32 s5, s6, s5
  25ac: s_or_b32 s5, s5, s7
  25b0: s_and_saveexec_b32 s32, s5
  25b4: s_cbranch_execz 0xfc                                 ; -> L_29a8
  25b8: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  25c0: v_add_f32_e64 v80, s24, -1.0
  25c8: v_add_f32_e64 v96, s25, -1.0
  25d0: v_add_nc_u32_e32 v101, 2, v83
  25d4: v_add_nc_u32_e32 v102, 2, v84
  25d8: s_load_dwordx4 s[24:27], s[12:13], 0x80
  25e0: v_cvt_u32_f32_e32 v80, v80
  25e4: v_cvt_u32_f32_e32 v96, v96
  25e8: v_mul_legacy_f32_e32 v103, 0.5, v82
  25ec: v_mul_legacy_f32_e32 v104, 0.5, v81
  25f0: v_max_f32_e32 v105, 0x3727c5ac, v7                   ; 0x3727c5ac=1e-05f
  25f8: v_min_u32_e32 v84, v80, v84
  25fc: v_min_u32_e32 v101, v96, v101
  2600: v_min_u32_e32 v80, v80, v102
  2604: v_min_u32_e32 v83, v96, v83
  2608: v_fract_f32_e32 v103, v103
  260c: v_fract_f32_e32 v104, v104
  2610: v_mul_legacy_f32_e32 v105, 0x3e000000, v105          ; 0x3e000000=0.125f
  2618: s_waitcnt lgkmcnt(0)
  261c: image_load v108, [v84,v101], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2628: image_load v101, [v80,v101], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2634: image_load v84, [v84,v83], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2640: image_load v80, [v80,v83], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  264c: v_sub_f32_e32 v106, 1.0, v103
  2650: s_buffer_load_dwordx2 s[6:7], s[24:27], 52
  2658: v_sub_f32_e32 v107, 1.0, v104
  265c: v_mul_legacy_f32_e32 v96, v104, v103
  2660: s_load_dwordx4 s[20:23], s[8:9], 0x1640
  2668: v_mul_legacy_f32_e32 v83, v106, v104
  266c: s_load_dwordx4 s[16:19], s[8:9], 0x1620
  2674: v_mul_legacy_f32_e32 v102, v107, v106
  2678: v_mul_legacy_f32_e32 v103, v107, v103
  267c: s_waitcnt lgkmcnt(0)
  2680: v_sub_f32_e64 v104, s7, s6
  2688: v_mov_b32_e32 v106, s6
  268c: v_mul_legacy_f32_e64 v107, s7, s6
  2694: s_buffer_load_dword s16, s[16:19], 0xacc
  269c: s_waitcnt vmcnt(3)
  26a0: v_fma_f32 v108, v104, v108, s6
  26a8: s_waitcnt vmcnt(2)
  26ac: v_fma_f32 v101, v104, v101, s6
  26b4: s_waitcnt vmcnt(1)
  26b8: v_fmac_f32_e32 v106, v104, v84
  26bc: s_waitcnt vmcnt(0)
  26c0: v_fma_f32 v80, v104, v80, s6
  26c8: s_buffer_load_dwordx2 s[6:7], s[20:23], 0x1e4
  26d0: v_rcp_f32_e32 v84, v108
  26d4: v_rcp_f32_e32 v101, v101
  26d8: v_rcp_f32_e32 v104, v106
  26dc: v_fma_f32 v84, v107, v84, -v7
  26e4: v_rcp_f32_e32 v80, v80
  26e8: v_cmp_lt_f32_e64 s5, |v84|, v105
  26f0: v_fma_f32 v101, v107, v101, -v7
  26f8: v_fma_f32 v104, v107, v104, -v7
  2700: v_cndmask_b32_e64 v84, 0, 1.0, s5
  2708: v_cmp_lt_f32_e64 s5, |v101|, v105
  2710: v_fma_f32 v80, v107, v80, -v7
  2718: v_cndmask_b32_e64 v101, 0, 1.0, s5
  2720: v_cmp_lt_f32_e64 s5, |v104|, v105
  2728: v_mul_legacy_f32_e32 v96, v96, v101
  272c: v_cndmask_b32_e64 v104, 0, 1.0, s5
  2734: v_cmp_lt_f32_e64 s5, |v80|, v105
  273c: v_mul_legacy_f32_e32 v101, v83, v84
  2740: v_fma_f32 v83, v83, v84, v96
  2748: v_mul_legacy_f32_e32 v102, v102, v104
  274c: v_cndmask_b32_e64 v80, 0, 1.0, s5
  2754: v_mul_legacy_f32_e32 v84, v99, v96
  2758: v_mul_legacy_f32_e32 v89, v89, v96
  275c: v_mul_legacy_f32_e32 v95, v95, v96
  2760: s_mov_b32 s5, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  2768: v_mul_legacy_f32_e32 v104, v103, v80
  276c: v_fma_f32 v80, v103, v80, v102
  2774: v_fmac_f32_e32 v84, v98, v101
  2778: v_fmac_f32_e32 v89, v86, v101
  277c: v_fmac_f32_e32 v95, v93, v101
  2780: v_add_f32_e32 v80, v83, v80
  2784: v_fmac_f32_e32 v84, v100, v102
  2788: v_fmac_f32_e32 v89, v90, v102
  278c: v_fmac_f32_e32 v95, v94, v102
  2790: v_rcp_f32_e32 v80, v80
  2794: v_fmac_f32_e32 v84, v97, v104
  2798: v_fmac_f32_e32 v89, v88, v104
  279c: v_fmac_f32_e32 v95, v91, v104
  27a0: v_mul_legacy_f32_e64 v83, v84, v80 clamp
  27a8: v_mad_legacy_f32 v84, -v84, v80, 1.0 clamp
  27b0: v_mul_legacy_f32_e64 v88, v89, v80 clamp
  27b8: v_mul_legacy_f32_e64 v80, v95, v80 clamp
  27c0: v_add_f32_e32 v97, 0x3e4ccccd, v83                   ; 0x3e4ccccd=0.2f
  27c8: s_waitcnt lgkmcnt(0)
  27cc: v_fma_f32 v89, -s6, v83, -0.5
  27d4: v_mul_legacy_f32_e32 v88, s36, v88
  27d8: v_mul_legacy_f32_e32 v80, v84, v80
  27dc: v_mul_legacy_f32_e32 v83, s16, v83
  27e0: v_mul_legacy_f32_e32 v97, v97, v97
  27e4: v_mul_legacy_f32_e32 v80, s37, v80
  27e8: v_rcp_f32_e32 v86, v97
  27ec: v_fma_f32 v86, v86, s5, 0xbcea4a8c                   ; 0xbcea4a8c=-0.0286f
  27f8: v_cmp_lt_f32_e64 s5, 0, v80
  2800: v_sub_f32_e32 v86, v86, v84
  2804: v_fma_f32 v86, s7, v86, v84
  280c: v_exp_f32_e32 v84, v89
  2810: v_mul_legacy_f32_e32 v96, v88, v86
  2814: v_cmp_lt_f32_e32 vcc_lo, 0, v96
  2818: v_mul_legacy_f32_e32 v84, v84, v87
  281c: s_or_b32 s5, vcc_lo, s5
  2820: s_and_saveexec_b32 s6, s5
  2824: s_cbranch_execz 96                                   ; -> L_29a8
  2828: s_and_b32 s5, s38, 63
  282c: s_load_dwordx4 s[28:31], s[8:9], 0x300
  2834: v_cvt_f32_ubyte0_e32 v86, s5
  2838: s_load_dwordx4 s[24:27], s[8:9], 0x1620
  2840: v_add_f32_e64 v88, |v8|, -0.5 clamp mul:2
  2848: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  2850: v_mul_legacy_f32_e32 v86, 0x40b2d2d8, v86            ; 0x40b2d2d8=5.588238f
  2858: v_add_f32_e32 v81, v86, v81
  285c: v_add_f32_e32 v82, v86, v82
  2860: v_add_f32_e64 v86, |v9|, -0.5 clamp mul:2
  2868: v_mul_legacy_f32_e32 v81, 0x3bbf4590, v81            ; 0x3bbf4590=0.00583715f
  2870: s_waitcnt lgkmcnt(0)
  2874: s_buffer_load_dword s5, s[28:31], 0x608
  287c: v_fmac_f32_e32 v81, 0x3d897143, v82                  ; 0x3d897143=0.06711056f
  2884: v_add_f32_e64 v82, |v10|, -0.5 clamp mul:2
  288c: s_buffer_load_dword s7, s[24:27], 0x75c
  2894: s_buffer_load_dwordx4 s[24:27], s[24:27], 0x764
  289c: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  28a4: v_fract_f32_e32 v81, v81
  28a8: v_add_f32_e32 v82, v86, v82
  28ac: s_mov_b32 s29, 0xc00000
  28b4: s_mov_b32 s28, 0
  28b8: s_mov_b32 s31, 0
  28bc: v_mul_legacy_f32_e32 v81, 0x4253ee82, v81            ; 0x4253ee82=52.98292f
  28c4: v_add_f32_e32 v88, v82, v88
  28c8: v_fract_f32_e32 v81, v81
  28cc: v_mul_legacy_f32_e32 v81, v88, v81
  28d0: s_waitcnt lgkmcnt(0)
  28d4: v_mul_legacy_f32_e64 v88, 0x3cc391d1, s5             ; 0x3cc391d1=0.02387324f
  28e0: v_fma_f32 v83, v83, s26, 1.0
  28e8: v_cmp_lt_f32_e64 s5, v81, v82
  28f0: v_cmp_lt_f32_e32 vcc_lo, v81, v86
  28f4: v_log_f32_e32 v83, v83
  28f8: s_or_b32 s5, vcc_lo, s5
  28fc: v_cndmask_b32_e64 v84, v85, v84, s5
  2904: v_cndmask_b32_e32 v85, v11, v85, vcc_lo
  2908: v_fma_f32 v81, s24, v84, v88
  2910: v_mul_legacy_f32_e32 v82, s24, v85
  2914: v_fma_f32 v86, s24, v85, 0.5
  291c: v_fma_f32 v89, s24, v84, 0.5
  2924: v_fma_f32 v85, s24, v85, v88
  292c: v_mul_legacy_f32_e32 v81, 0x3d99999a, v81            ; 0x3d99999a=0.075f
  2934: v_mul_legacy_f32_e32 v82, 0x3d99999a, v82            ; 0x3d99999a=0.075f
  293c: v_subrev_f32_e32 v86, v88, v86
  2940: v_max_f32_e32 v83, 0, v83
  2944: image_sample_lz v[81:82], [v82,v81], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  2950: v_nop
  2954: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  295c: s_waitcnt vmcnt(0)
  2960: v_fma_f32 v84, s24, v84, v82
  2968: v_add_f32_e32 v85, v85, v81
  296c: v_sub_f32_e32 v82, v89, v82
  2970: v_sub_f32_e32 v81, v86, v81
  2974: s_waitcnt lgkmcnt(0)
  2978: image_sample_l v81, [v81,v82,v83], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  2984: image_sample_l v82, [v85,v84,v83], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  2990: s_waitcnt vmcnt(0)
  2994: v_add_f32_e64 v81, v81, v82 div:2
  299c: v_mul_legacy_f32_e32 v81, s7, v81
  29a0: v_mul_legacy_f32_e32 v80, v81, v80
  29a4: v_mul_legacy_f32_e32 v96, v81, v96
L_29a8:
  29a8: s_mov_b32 exec_lo, s39
L_29ac:
  29ac: v_mov_b32_e32 v84, 0
  29b0: s_mov_b32 s5, exec_lo
  29b4: v_mov_b32_e32 v85, v84
  29b8: v_mov_b32_e32 v86, v84
  29bc: v_cmpx_lt_f32_e32 0, v96
  29c0: s_cbranch_execz 64                                   ; -> L_2ac4
  29c4: v_mul_legacy_f32_e32 v81, 0x3903126f, v87            ; 0x3903126f=0.000125f
  29cc: s_load_dwordx4 s[28:31], s[8:9], 0x3a0
  29d4: s_load_dwordx8 s[16:23], s[8:9], 0x1320
  29dc: s_movk_i32 s44, 0x92
  29e0: s_mov_b32 s45, 0xc00000
  29e8: v_log_f32_e32 v81, v81
  29ec: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  29f4: s_mov_b32 s47, 0
  29f8: s_load_dwordx4 s[24:27], s[12:13], null
  2a00: v_mul_legacy_f32_e32 v84, 0x3ea2f983, v96            ; 0x3ea2f983=0.3183099f
  2a08: v_mul_legacy_f32_e32 v81, 0x3e800000, v81            ; 0x3e800000=0.25f
  2a10: v_exp_f32_e32 v81, v81
  2a14: s_waitcnt lgkmcnt(0)
  2a18: s_buffer_load_dword s6, s[28:31], 84
  2a20: s_buffer_load_dwordx4 s[32:35], s[24:27], 0x110
  2a28: s_buffer_load_dwordx4 s[24:27], s[24:27], 0x12c
  2a30: image_sample_lz v[81:83], v81, s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_1D
  2a38: s_waitcnt lgkmcnt(0)
  2a3c: v_add_f32_e64 v85, s34, s34
  2a44: v_mul_legacy_f32_e64 v86, -s33, v10
  2a4c: v_mul_legacy_f32_e64 v87, s6, s24
  2a54: v_mul_legacy_f32_e64 v88, s6, s25
  2a5c: v_mul_legacy_f32_e64 v89, s6, s26
  2a64: v_sub_f32_e32 v85, s34, v85
  2a68: v_fmac_f32_e64 v86, -s32, v9
  2a70: v_sub_f32_e32 v90, 0, v85
  2a74: v_fmac_f32_e64 v86, -v85, v8 clamp
  2a7c: v_sub_f32_e64 v85, 1.0, |v90|
  2a84: v_mul_legacy_f32_e32 v84, v84, v86
  2a88: v_mul_legacy_f32_e32 v86, v85, v85
  2a8c: v_mul_legacy_f32_e32 v85, 0x3f7ae148, v85            ; 0x3f7ae148=0.98f
  2a94: v_mul_legacy_f32_e32 v86, v86, v86
  2a98: v_mul_legacy_f32_e32 v85, v85, v86
  2a9c: v_add_f32_e32 v85, 0x3ca3d70a, v85                   ; 0x3ca3d70a=0.02f
  2aa4: v_mul_legacy_f32_e32 v84, v85, v84
  2aa8: s_waitcnt vmcnt(0)
  2aac: v_mul_legacy_f32_e32 v81, v87, v81
  2ab0: v_mul_legacy_f32_e32 v82, v88, v82
  2ab4: v_mul_legacy_f32_e32 v83, v89, v83
  2ab8: v_mul_legacy_f32_e32 v86, v81, v84
  2abc: v_mul_legacy_f32_e32 v85, v82, v84
  2ac0: v_mul_legacy_f32_e32 v84, v83, v84
L_2ac4:
  2ac4: s_mov_b32 exec_lo, s5
  2ac8: s_load_dwordx8 s[16:23], s[12:13], 0x140
  2ad0: v_mul_legacy_f32_e32 v81, 0x3e000000, v13            ; 0x3e000000=0.125f
  2ad8: v_mul_legacy_f32_e32 v82, 0x3e000000, v12            ; 0x3e000000=0.125f
  2ae0: s_mov_b32 s51, exec_lo
  2ae4: v_cvt_u32_f32_e32 v90, v81
  2ae8: v_mov_b32_e32 v81, 0
  2aec: v_cvt_u32_f32_e32 v91, v82
  2af0: v_mov_b32_e32 v82, v81
  2af4: v_mov_b32_e32 v83, v81
  2af8: v_mov_b32_e32 v87, v81
  2afc: v_mov_b32_e32 v88, v81
  2b00: v_mov_b32_e32 v89, v81
  2b04: s_waitcnt lgkmcnt(0)
  2b08: image_load v93, [v90,v91,v81], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  2b14: s_waitcnt vmcnt(0)
  2b18: v_cmpx_ne_u32_e32 -1, v93
  2b1c: s_cbranch_execz 0x11e6                               ; -> L_72b8
  2b20: v_and_b32_e32 v81, 0xffff, v93
  2b28: v_lshrrev_b32_e32 v82, 16, v93
  2b2c: s_or_saveexec_b32 s6, -1
  2b30: s_and_b32 s5, s82, s6
  2b34: v_cndmask_b32_e64 v0, -1, v81, s5
  2b3c: v_min_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  2b44: v_min_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  2b4c: v_min_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  2b54: v_min_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  2b5c: v_permlanex16_b32 v1, v0, 0, 0
  2b64: v_min_u32_e32 v0, v1, v0
  2b68: v_readlane_b32 s30, v0, 0
  2b70: s_mov_b32 exec_lo, s6
  2b74: s_or_saveexec_b32 s6, -1
  2b78: s_and_b32 s7, s82, s6
  2b7c: v_cndmask_b32_e64 v0, 0, v82, s7
  2b84: v_max_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  2b8c: v_max_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  2b94: v_max_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  2b9c: v_max_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  2ba4: v_permlanex16_b32 v1, v0, 0, 0
  2bac: v_max_u32_e32 v0, v1, v0
  2bb0: v_readlane_b32 s52, v0, 0
  2bb8: s_mov_b32 exec_lo, s6
  2bbc: v_mov_b32_e32 v81, 0
  2bc0: s_cmp_gt_u32 s30, s52
  2bc4: s_cbranch_scc1 0x11b7                                ; -> L_72a4
  2bc8: s_load_dwordx4 s[16:19], s[8:9], 0x15e0
  2bd0: v_mov_b32_e32 v81, 0
  2bd4: v_mov_b32_e32 v96, s30
  2bd8: v_mov_b32_e32 v82, v81
  2bdc: v_mov_b32_e32 v83, v81
  2be0: v_mov_b32_e32 v87, v81
  2be4: v_mov_b32_e32 v88, v81
  2be8: v_mov_b32_e32 v89, v81
  2bec: s_waitcnt lgkmcnt(0)
  2bf0: buffer_load_dwordx4 v[92:95], v92, s[16:19], 0 idxen
  2bf8: s_branch 3                                           ; -> L_2c08
  2bfc: s_nop 0
L_2c00:
  2c00: v_mov_b32_e32 v96, s53
  2c04: s_nop 0
L_2c08:
  2c08: v_nop
  2c0c: s_load_dwordx8 s[16:23], s[12:13], 0x140
  2c14: v_readfirstlane_b32 s54, v96
  2c18: s_add_i32 s53, s54, 1
  2c1c: v_mov_b32_e32 v96, s53
  2c20: s_waitcnt lgkmcnt(0)
  2c24: image_load v96, [v90,v91,v96], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  2c30: s_or_saveexec_b32 s5, -1
  2c34: s_and_b32 s6, s82, s5
  2c38: s_waitcnt vmcnt(0)
  2c3c: v_cndmask_b32_e64 v0, 0, v96, s6
  2c44: v_or_b32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  2c4c: v_or_b32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  2c54: v_or_b32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  2c5c: v_or_b32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  2c64: v_permlanex16_b32 v1, v0, 0, 0
  2c6c: v_or_b32_e32 v0, v1, v0
  2c70: v_readlane_b32 s6, v0, 0
  2c78: s_mov_b32 exec_lo, s5
  2c7c: s_cmp_eq_u32 s6, 0
  2c80: s_cbranch_scc1 0x1185                                ; -> L_7298
  2c84: s_nop 0
  2c88: v_mov_b32_e32 v97, s6
  2c8c: s_branch 2                                           ; -> L_2c98
L_2c90:
  2c90: v_mov_b32_e32 v97, s5
  2c94: s_nop 0
L_2c98:
  2c98: v_readfirstlane_b32 s55, v97
  2c9c: s_mov_b32 s57, exec_lo
  2ca0: s_ff1_i32_b32 s78, s55
  2ca4: s_and_b32 s5, s78, 31
  2ca8: s_lshl_b32 s56, 1, s5
  2cac: v_and_b32_e32 v97, s56, v96
  2cb0: v_cmpx_ne_u32_e32 0, v97
  2cb4: s_cbranch_execz 0x1174                               ; -> L_7288
  2cb8: s_load_dwordx4 s[16:19], s[8:9], 0x360
  2cc0: s_lshl_b32 s5, s54, 5
  2cc4: v_mov_b32_e32 v136, v78
  2cc8: s_add_i32 s78, s78, s5
  2ccc: v_mov_b32_e32 v135, v76
  2cd0: s_lshl_b32 s59, s78, 9
  2cd4: v_mov_b32_e32 v97, v77
  2cd8: s_or_b32 s5, s59, 76
  2ce0: v_mov_b32_e32 v103, v56
  2ce4: v_mov_b32_e32 v100, v75
  2ce8: v_mov_b32_e32 v98, v73
  2cec: v_mov_b32_e32 v102, v26
  2cf0: s_waitcnt lgkmcnt(0)
  2cf4: s_buffer_load_dword s5, s[16:19], s5
  2cfc: s_buffer_load_dwordx4 s[36:39], s[16:19], s59
  2d04: s_waitcnt lgkmcnt(0)
  2d08: v_cvt_f32_ubyte3_e32 v99, s5
  2d0c: v_mul_legacy_f32_e32 v99, 0x3b808081, v99            ; 0x3b808081=0.003921569f
  2d14: s_mov_b32 null, 0
  2d18: v_cmp_ge_f32_e64 s5, 0, v99
  2d20: s_and_b32 vcc_lo, exec_lo, s5
  2d24: s_cbranch_vccnz 34                                   ; -> L_2db0
  2d28: v_sub_f32_e32 v97, 1.0, v26
  2d2c: v_sub_f32_e32 v101, 1.0, v56
  2d30: v_mov_b32_e32 v136, 0
  2d34: v_fma_f32 v102, v99, v97, v26
  2d3c: v_fma_f32 v103, v99, v101, v56
  2d44: v_mul_legacy_f32_e32 v97, v102, v102
  2d48: v_add_f32_e32 v104, 0xbda3d70a, v102                 ; 0xbda3d70a=-0.08f
  2d50: v_max_f32_e32 v98, 0x3a83126f, v97                   ; 0x3a83126f=0.001f
  2d58: v_mul_legacy_f32_e64 v135, 0x3f8b2164, v104 clamp    ; 0x3f8b2164=1.086957f
  2d64: v_mul_legacy_f32_e32 v97, v98, v98
  2d68: v_fma_f32 v100, -v98, v98, 1.0
  2d70: v_fmac_f32_e32 v97, v74, v100
  2d74: v_sqrt_f32_e32 v100, v97
  2d78: v_mov_b32_e32 v97, 0x3a83126f                        ; 0x3a83126f=0.001f
  2d80: s_and_saveexec_b32 s5, s3
  2d84: s_nop 0
  2d88: v_mul_legacy_f32_e32 v97, v103, v103
  2d8c: v_add_f32_e32 v99, 0xbda3d70a, v103                  ; 0xbda3d70a=-0.08f
  2d94: v_max_f32_e32 v97, 0x3a83126f, v97                   ; 0x3a83126f=0.001f
  2d9c: v_mul_legacy_f32_e64 v136, 0x3f8b2164, v99 clamp     ; 0x3f8b2164=1.086957f
  2da8: s_mov_b32 exec_lo, s5
  2dac: s_nop 0
L_2db0:
  2db0: s_load_dwordx4 s[16:19], s[8:9], 0x360
  2db8: s_add_i32 s5, s59, 20
  2dbc: v_sub_f32_e32 v127, s37, v23
  2dc0: v_sub_f32_e32 v126, s36, v22
  2dc4: v_sub_f32_e32 v125, s38, v24
  2dc8: v_mov_b32_e32 v134, 0
  2dcc: s_waitcnt lgkmcnt(0)
  2dd0: s_buffer_load_dwordx2 s[6:7], s[16:19], s5
  2dd8: s_add_i32 s5, s59, 32
  2ddc: s_buffer_load_dwordx2 s[20:21], s[16:19], s5
  2de4: s_waitcnt lgkmcnt(0)
  2de8: s_lshr_b32 s5, s6, 16
  2dec: v_cvt_f32_f16_e32 v99, s6
  2df0: v_cvt_f32_f16_e32 v109, s5
  2df4: s_lshr_b32 s5, s20, 16
  2df8: v_cvt_f32_f16_e32 v110, s20
  2dfc: v_cvt_f32_f16_e32 v111, s5
  2e00: v_mul_legacy_f32_e32 v104, v99, v99
  2e04: v_mul_legacy_f32_e32 v105, v109, v109
  2e08: v_cvt_f32_f16_e32 v101, s7
  2e0c: v_cvt_f32_f16_e32 v112, s21
  2e10: v_mul_legacy_f32_e32 v106, v110, v110
  2e14: v_mul_legacy_f32_e32 v107, v111, v111
  2e18: v_add_f32_e32 v105, v105, v104
  2e1c: v_mul_legacy_f32_e32 v104, v127, v127
  2e20: s_add_i32 s5, s59, 44
  2e24: v_mul_legacy_f32_e32 v108, v101, v101
  2e28: s_buffer_load_dword s6, s[16:19], s5
  2e30: v_add_f32_e32 v106, v107, v106
  2e34: v_mul_legacy_f32_e32 v113, v112, v112
  2e38: v_fmac_f32_e32 v104, v126, v126
  2e3c: v_add_f32_e32 v105, v108, v105
  2e40: v_and_b32_e32 v107, 3, v6
  2e44: v_add_f32_e32 v106, v113, v106
  2e48: v_fmac_f32_e32 v104, v125, v125
  2e4c: v_rsq_f32_e32 v114, v105
  2e50: v_cmp_eq_u32_e32 vcc_lo, 1, v107
  2e54: v_rsq_f32_e32 v115, v106
  2e58: v_rsq_f32_e32 v113, v104
  2e5c: s_waitcnt lgkmcnt(0)
  2e60: v_cvt_f32_f16_e32 v148, s6
  2e64: s_lshr_b32 s5, s6, 16
  2e68: s_and_b32 s6, s7, 0x20000
  2e70: v_mul_legacy_f32_e32 v150, v99, v114
  2e74: v_sqrt_f32_e32 v106, v104
  2e78: v_mul_legacy_f32_e32 v149, v109, v114
  2e7c: v_mul_legacy_f32_e32 v151, v101, v114
  2e80: v_mul_legacy_f32_e32 v157, v112, v115
  2e84: v_mul_legacy_f32_e32 v154, v111, v115
  2e88: v_mul_legacy_f32_e32 v155, v110, v115
  2e8c: s_cmp_eq_u32 s6, 0
  2e90: v_mul_legacy_f32_e32 v99, v149, v157
  2e94: v_mul_legacy_f32_e32 v101, v151, v154
  2e98: v_mul_legacy_f32_e32 v109, v151, v155
  2e9c: v_mul_legacy_f32_e32 v110, v150, v157
  2ea0: v_mul_legacy_f32_e32 v111, v150, v154
  2ea4: v_mul_legacy_f32_e32 v112, v149, v155
  2ea8: v_mul_legacy_f32_e32 v107, v113, v126
  2eac: v_mul_legacy_f32_e32 v108, v113, v127
  2eb0: v_mul_legacy_f32_e32 v105, v113, v125
  2eb4: v_cvt_f32_f16_e32 v159, s5
  2eb8: s_cselect_b32 s5, exec_lo, 0
  2ebc: v_subrev_f32_e32 v153, v101, v99
  2ec0: s_or_b32 s5, vcc_lo, s5
  2ec4: v_subrev_f32_e32 v152, v110, v109
  2ec8: v_subrev_f32_e32 v156, v112, v111
  2ecc: s_and_saveexec_b32 s5, s5
  2ed0: s_cbranch_execz 95                                   ; -> L_3050
  2ed4: s_nop 0
  2ed8: s_lshr_b32 s6, s7, 26
  2edc: v_mov_b32_e32 v134, 0
  2ee0: s_and_b32 s6, 1, s6
  2ee4: s_cmp_eq_u32 s6, 1
  2ee8: s_cselect_b32 s6, exec_lo, 0
  2eec: s_and_b32 s6, vcc_lo, s6
  2ef0: s_xor_b32 s6, s6, -1
  2ef4: s_and_saveexec_b32 s6, s6
  2ef8: s_cbranch_execz 85                                   ; -> L_3050
  2efc: s_nop 0
  2f00: v_mov_b32_e32 v99, 1.0
  2f04: s_and_b32 vcc_lo, exec_lo, s68
  2f08: s_cbranch_vccnz 15                                   ; -> L_2f48
  2f0c: s_nop 0
  2f10: s_lshr_b32 s16, s7, 22
  2f14: v_sub_f32_e32 v101, 1.0, v21
  2f18: s_and_b32 s16, 1, s16
  2f1c: s_cmp_eq_u32 s16, 1
  2f20: s_cselect_b32 s16, exec_lo, 0
  2f24: s_lshr_b32 s17, s7, 23
  2f28: v_cndmask_b32_e64 v99, 1.0, v21, s16
  2f30: s_and_b32 s17, 1, s17
  2f34: s_cmp_eq_u32 s17, 1
  2f38: s_cselect_b32 s17, exec_lo, 0
  2f3c: v_cndmask_b32_e64 v99, v99, v101, s17
  2f44: s_nop 0
L_2f48:
  2f48: s_lshr_b32 s16, s7, 20
  2f4c: v_mul_legacy_f32_e32 v101, v99, v79
  2f50: s_and_b32 s16, 1, s16
  2f54: s_cmp_eq_u32 s16, 1
  2f58: s_cselect_b32 s16, exec_lo, 0
  2f5c: v_cndmask_b32_e64 v99, v99, v101, s16
  2f64: v_sub_f32_e32 v101, 1.0, v79
  2f68: s_lshr_b32 s16, s7, 21
  2f6c: s_and_b32 s16, 1, s16
  2f70: v_mul_legacy_f32_e32 v101, v99, v101
  2f74: s_cmp_eq_u32 s16, 1
  2f78: s_cselect_b32 s16, exec_lo, 0
  2f7c: v_cndmask_b32_e64 v134, v99, v101, s16
  2f84: s_mov_b32 s16, 0x1000000
  2f8c: s_and_b32 s16, s7, s16
  2f90: s_cmp_eq_u32 s16, 0
  2f94: s_cbranch_scc1 46                                    ; -> L_3050
  2f98: s_load_dwordx4 s[16:19], s[8:9], 0x360
  2fa0: s_add_i32 s20, s59, 60
  2fa4: v_mov_b32_e32 v99, 1.0
  2fa8: s_waitcnt lgkmcnt(0)
  2fac: s_buffer_load_dword s20, s[16:19], s20
  2fb4: s_mov_b32 s16, 0x1000000
  2fbc: s_waitcnt lgkmcnt(0)
  2fc0: s_cmp_lt_u32 s20, s16
  2fc4: s_cbranch_scc1 26                                    ; -> L_3030
  2fc8: v_mov_b32_e32 v99, 1.0
  2fcc: s_mov_b32 s22, 0
L_2fd0:
  2fd0: s_load_dwordx4 s[16:19], s[8:9], 0x360
  2fd8: s_lshl_b32 s21, s22, 5
  2fdc: s_add_i32 s22, s22, 1
  2fe0: s_or_b32 s21, s21, 16
  2fe4: s_addk_i32 s21, 0x90
  2fe8: s_add_i32 s21, s59, s21
  2fec: s_waitcnt lgkmcnt(0)
  2ff0: s_buffer_load_dwordx4 s[16:19], s[16:19], s21
  2ff8: s_waitcnt lgkmcnt(0)
  2ffc: v_mul_legacy_f32_e64 v101, -v127, s17
  3004: v_fmac_f32_e64 v101, -v126, s16
  300c: s_lshr_b32 s16, s20, 24
  3010: s_cmp_ge_u32 s22, s16
  3014: v_fmac_f32_e64 v101, -v125, s18
  301c: v_add_f32_e64 v101, v101, s19 clamp
  3024: v_mul_legacy_f32_e32 v101, v101, v101
  3028: v_mul_legacy_f32_e32 v99, v101, v99
  302c: s_cbranch_scc0 -24                                   ; -> L_2fd0
L_3030:
  3030: s_lshr_b32 s16, s7, 27
  3034: v_sub_f32_e32 v101, 1.0, v99
  3038: s_and_b32 s16, 1, s16
  303c: s_cmp_eq_u32 s16, 1
  3040: s_cselect_b32 s16, exec_lo, 0
  3044: v_cndmask_b32_e64 v99, v99, v101, s16
  304c: v_mul_legacy_f32_e32 v134, v99, v134
L_3050:
  3050: s_mov_b32 exec_lo, s5
  3054: v_mov_b32_e32 v139, v134
  3058: s_lshr_b32 s46, s7, 30
  305c: s_and_saveexec_b32 s5, s50
  3060: v_mov_b32_dpp v99, v134 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  3068: v_add_f32_e32 v99, v99, v134
  306c: v_mov_b32_dpp v101, v99 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  3074: v_add_f32_e32 v139, v99, v101
  3078: s_mov_b32 exec_lo, s5
  307c: v_mov_b32_e32 v133, 0
  3080: s_mov_b32 s58, exec_lo
  3084: v_mov_b32_e32 v144, v133
  3088: v_mov_b32_e32 v143, v133
  308c: v_mov_b32_e32 v112, v133
  3090: v_mov_b32_e32 v142, v133
  3094: v_mov_b32_e32 v117, v133
  3098: v_mov_b32_e32 v116, v133
  309c: v_mov_b32_e32 v128, v133
  30a0: v_mov_b32_e32 v129, v133
  30a4: v_mov_b32_e32 v113, v133
  30a8: v_mov_b32_e32 v115, v133
  30ac: v_mov_b32_e32 v114, v133
  30b0: v_mov_b32_e32 v124, v133
  30b4: v_mov_b32_e32 v99, v133
  30b8: v_mov_b32_e32 v101, v133
  30bc: v_mov_b32_e32 v120, v133
  30c0: v_mov_b32_e32 v119, v133
  30c4: v_mov_b32_e32 v121, v133
  30c8: v_mov_b32_e32 v122, v133
  30cc: v_mov_b32_e32 v123, v133
  30d0: v_mov_b32_e32 v130, v133
  30d4: v_mov_b32_e32 v131, v133
  30d8: v_mov_b32_e32 v132, v133
  30dc: v_mov_b32_e32 v109, v133
  30e0: v_mov_b32_e32 v110, v133
  30e4: v_mov_b32_e32 v111, v133
  30e8: v_mov_b32_e32 v138, v133
  30ec: v_mov_b32_e32 v137, v133
  30f0: v_mov_b32_e32 v118, v133
  30f4: v_mov_b32_e32 v145, v133
  30f8: v_cmpx_lg_f32_e32 0, v139
  30fc: s_cbranch_execz 0x9fc                                ; -> L_58f0
  3100: s_load_dwordx4 s[16:19], s[8:9], 0x360
  3108: s_add_i32 s5, s59, 84
  3110: s_movk_i32 s6, 0x1ff
  3114: v_mov_b32_e32 v99, 1.0
  3118: s_waitcnt lgkmcnt(0)
  311c: s_buffer_load_dword s5, s[16:19], s5
  3124: s_waitcnt lgkmcnt(0)
  3128: s_and_b32 s5, s5, s6
  312c: s_cmp_eq_u32 s5, s6
  3130: s_cbranch_scc1 0x8f                                  ; -> L_3370
  3134: s_nop 0
  3138: s_load_dwordx4 s[24:27], s[8:9], 0x1640
  3140: s_load_dwordx4 s[16:19], s[12:13], 96
  3148: s_lshl_b32 s5, s5, 3
  314c: v_cvt_i32_f32_e32 v101, v12
  3150: v_cvt_i32_f32_e32 v99, v13
  3154: s_waitcnt lgkmcnt(0)
  3158: s_buffer_load_dwordx2 s[6:7], s[16:19], s5
  3160: s_load_dwordx8 s[16:23], s[8:9], 0xf20
  3168: s_mov_b32 s5, 0x41700000                             ; 0x41700000=15f
  3170: s_waitcnt lgkmcnt(0)
  3174: v_add_nc_u32_e32 v110, s7, v101
  3178: v_add_nc_u32_e32 v109, s6, v99
  317c: s_buffer_load_dword s7, s[24:27], 0x88
  3184: v_ashrrev_i32_e32 v111, 31, v110
  3188: v_ashrrev_i32_e32 v112, 31, v109
  318c: v_lshrrev_b32_e32 v111, 29, v111
  3190: v_lshrrev_b32_e32 v112, 29, v112
  3194: v_add_nc_u32_e32 v110, v110, v111
  3198: v_add_nc_u32_e32 v109, v109, v112
  319c: v_ashrrev_i32_e32 v110, 3, v110
  31a0: v_ashrrev_i32_e32 v109, 3, v109
  31a4: s_waitcnt lgkmcnt(0)
  31a8: s_and_b32 s6, 1, s7
  31ac: s_cmp_eq_u32 s6, 1
  31b0: image_load v109, [v109,v110], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  31bc: s_cselect_b32 s5, s5, 0x437f0000                     ; 0x437f0000=255f
  31c4: v_rcp_f32_e32 v110, s5
  31c8: s_mov_b32 s5, exec_lo
  31cc: s_waitcnt vmcnt(0)
  31d0: v_cvt_f32_u32_e32 v111, v109
  31d4: v_mul_legacy_f32_e32 v110, v111, v110
  31d8: v_mov_b32_e32 v111, v110
  31dc: v_cmpx_lt_u32_e32 0xff, v109
  31e4: s_cbranch_execz 94                                   ; -> L_3360
  31e8: s_load_dwordx4 s[16:19], s[8:9], 0x1640
  31f0: s_add_i32 s24, s6, 1
  31f4: v_add_nc_u32_e32 v109, 0xffffff00, v109
  31fc: v_cvt_f32_ubyte0_e32 v111, s24
  3200: s_lshl_b32 s7, s7, 2
  3204: v_and_b32_e32 v101, 7, v101
  3208: s_and_b32 s7, s7, 4
  320c: v_rcp_f32_e32 v111, v111
  3210: s_xor_b32 s25, s7, 4
  3214: s_xor_b32 s7, s7, 7
  3218: s_add_i32 s25, s25, 4
  321c: v_mul_legacy_f32_e32 v111, 0x4f7ffffe, v111
  3224: s_waitcnt lgkmcnt(0)
  3228: s_buffer_load_dword s16, s[16:19], 80
  3230: s_waitcnt lgkmcnt(0)
  3234: v_cvt_f32_u32_e32 v110, s16
  3238: s_sub_i32 s18, 0, s16
  323c: v_rcp_f32_e32 v110, v110
  3240: v_mul_legacy_f32_e32 v110, 0x4f7ffffe, v110
  3248: v_cvt_u32_f32_e32 v110, v110
  324c: v_readfirstlane_b32 s17, v110
  3250: v_cvt_u32_f32_e32 v110, v111
  3254: s_mul_i32 s18, s18, s17
  3258: s_mul_hi_u32 s18, s17, s18
  325c: s_add_i32 s17, s17, s18
  3260: s_not_b32 s18, s6
  3264: v_mul_hi_u32 v111, v109, s17
  326c: v_readfirstlane_b32 s17, v110
  3270: s_mul_i32 s18, s18, s17
  3274: v_mul_lo_u32 v110, v111, s16
  327c: s_mul_hi_u32 s18, s17, s18
  3280: v_add_nc_u32_e32 v113, 1, v111
  3284: s_add_i32 s17, s17, s18
  3288: s_cmp_eq_u32 s6, 0
  328c: v_mul_hi_u32 v112, v99, s17
  3294: v_sub_nc_u32_e32 v110, v109, v110
  3298: v_cmp_le_u32_e32 vcc_lo, s16, v110
  329c: v_subrev_nc_u32_e32 v115, s16, v110
  32a0: v_mul_lo_u32 v114, v112, s24
  32a8: v_cndmask_b32_e32 v111, v111, v113, vcc_lo
  32ac: v_cndmask_b32_e32 v110, v110, v115, vcc_lo
  32b0: v_add_nc_u32_e32 v115, 1, v112
  32b4: v_add_nc_u32_e32 v113, 1, v111
  32b8: v_cmp_le_u32_e32 vcc_lo, s16, v110
  32bc: v_sub_nc_u32_e32 v114, v99, v114
  32c0: v_cndmask_b32_e32 v110, v111, v113, vcc_lo
  32c4: v_cmp_le_u32_e32 vcc_lo, s24, v114
  32c8: v_subrev_nc_u32_e32 v111, s24, v114
  32cc: v_mul_lo_u32 v113, v110, s16
  32d4: v_cndmask_b32_e32 v112, v112, v115, vcc_lo
  32d8: v_cndmask_b32_e32 v111, v114, v111, vcc_lo
  32dc: s_load_dwordx8 s[16:23], s[8:9], 0x1220
  32e4: v_lshl_or_b32 v101, v110, 3, v101
  32ec: v_add_nc_u32_e32 v114, 1, v112
  32f0: v_cmp_le_u32_e32 vcc_lo, s24, v111
  32f4: v_sub_nc_u32_e32 v109, v109, v113
  32f8: v_cndmask_b32_e32 v111, v112, v114, vcc_lo
  32fc: v_mul_lo_u32 v109, s25, v109
  3304: v_and_b32_e32 v111, s7, v111
  3308: v_add_nc_u32_e32 v109, v111, v109
  330c: s_waitcnt lgkmcnt(0)
  3310: image_load v101, [v109,v101], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  331c: s_cbranch_scc0 6                                     ; -> L_3338
  3320: s_waitcnt vmcnt(0)
  3324: v_cvt_f32_u32_e32 v101, v101
  3328: v_mul_legacy_f32_e32 v110, 0x3b808081, v101          ; 0x3b808081=0.003921569f
  3330: v_mov_b32_e32 v111, v110
  3334: s_branch 10                                          ; -> L_3360
L_3338:
  3338: s_waitcnt vmcnt(0)
  333c: v_and_b32_e32 v109, 15, v101
  3340: v_bfe_u32 v101, v101, 4, 4
  3348: v_cvt_f32_ubyte0_e32 v109, v109
  334c: v_cvt_f32_ubyte0_e32 v101, v101
  3350: v_mul_legacy_f32_e32 v111, 0x3d888889, v109          ; 0x3d888889=0.06666667f
  3358: v_mul_legacy_f32_e32 v110, 0x3d888889, v101          ; 0x3d888889=0.06666667f
L_3360:
  3360: s_mov_b32 exec_lo, s5
  3364: v_and_b32_e32 v99, 1, v99
  3368: v_cmp_eq_u32_e32 vcc_lo, 1, v99
  336c: v_cndmask_b32_e32 v99, v111, v110, vcc_lo
L_3370:
  3370: s_load_dwordx4 s[16:19], s[8:9], 0x360
  3378: s_add_i32 s5, s59, 96
  3380: v_add_f32_e32 v99, -1.0, v99
  3384: v_mul_legacy_f32_e32 v99, 0x3b808081, v99            ; 0x3b808081=0.003921569f
  338c: s_waitcnt lgkmcnt(0)
  3390: s_buffer_load_dword s5, s[16:19], s5
  3398: s_waitcnt lgkmcnt(0)
  339c: v_cvt_f32_ubyte3_e32 v101, s5
  33a0: v_fma_f32 v99, v99, v101, 1.0
  33a8: v_mul_legacy_f32_e32 v134, v99, v134
  33ac: v_mov_b32_e32 v139, v134
  33b0: s_and_saveexec_b32 s5, s50
  33b4: s_nop 0
  33b8: v_mov_b32_dpp v99, v134 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  33c0: v_add_f32_e32 v99, v99, v134
  33c4: v_mov_b32_dpp v101, v99 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  33cc: v_add_f32_e32 v139, v99, v101
  33d0: s_mov_b32 exec_lo, s5
  33d4: v_mov_b32_e32 v133, 0
  33d8: s_mov_b32 s60, exec_lo
  33dc: v_mov_b32_e32 v144, v133
  33e0: v_mov_b32_e32 v143, v133
  33e4: v_mov_b32_e32 v112, v133
  33e8: v_mov_b32_e32 v142, v133
  33ec: v_mov_b32_e32 v117, v133
  33f0: v_mov_b32_e32 v116, v133
  33f4: v_mov_b32_e32 v128, v133
  33f8: v_mov_b32_e32 v129, v133
  33fc: v_mov_b32_e32 v113, v133
  3400: v_mov_b32_e32 v115, v133
  3404: v_mov_b32_e32 v114, v133
  3408: v_mov_b32_e32 v124, v133
  340c: v_mov_b32_e32 v99, v133
  3410: v_mov_b32_e32 v101, v133
  3414: v_mov_b32_e32 v120, v133
  3418: v_mov_b32_e32 v119, v133
  341c: v_mov_b32_e32 v121, v133
  3420: v_mov_b32_e32 v122, v133
  3424: v_mov_b32_e32 v123, v133
  3428: v_mov_b32_e32 v130, v133
  342c: v_mov_b32_e32 v131, v133
  3430: v_mov_b32_e32 v132, v133
  3434: v_mov_b32_e32 v109, v133
  3438: v_mov_b32_e32 v110, v133
  343c: v_mov_b32_e32 v111, v133
  3440: v_mov_b32_e32 v138, v133
  3444: v_mov_b32_e32 v137, v133
  3448: v_mov_b32_e32 v118, v133
  344c: v_mov_b32_e32 v145, v133
  3450: v_cmpx_lg_f32_e32 0, v139
  3454: s_cbranch_execz 0x926                                ; -> L_58f0
  3458: s_load_dwordx4 s[16:19], s[8:9], 0x360
  3460: s_add_i32 s6, s59, 48
  3464: s_add_i32 s5, s59, 80
  346c: v_mul_legacy_f32_e32 v110, v149, v127
  3470: v_mov_b32_e32 v122, v148
  3474: v_mul_legacy_f32_e32 v165, v148, v148
  3478: v_fmac_f32_e32 v110, v150, v126
  347c: v_fmac_f32_e32 v110, v151, v125
  3480: s_waitcnt lgkmcnt(0)
  3484: s_buffer_load_dwordx4 s[24:27], s[16:19], s6
  348c: s_buffer_load_dwordx4 s[32:35], s[16:19], s5
  3494: s_mov_b32 s6, 0xffffff
  349c: s_waitcnt lgkmcnt(0)
  34a0: s_and_b32 s75, s24, s6
  34a4: s_lshr_b32 s5, s32, 16
  34a8: s_cmp_lg_u32 s75, 0
  34ac: v_cvt_f32_f16_e32 v158, s5
  34b0: s_cselect_b32 s73, exec_lo, 0
  34b4: s_add_i32 s7, s59, 64
  34b8: v_cvt_f32_f16_e32 v146, s32
  34bc: s_buffer_load_dwordx4 s[28:31], s[16:19], s7
  34c4: s_waitcnt lgkmcnt(0)
  34c8: s_and_b32 s74, s31, s6
  34cc: s_cmp_lg_u32 s74, 0
  34d0: s_cselect_b32 s61, exec_lo, 0
  34d4: s_add_i32 s6, s59, 16
  34d8: s_add_i32 s20, s59, 0x70
  34e0: s_buffer_load_dword s7, s[16:19], s6
  34e8: s_buffer_load_dwordx4 s[40:43], s[16:19], s20
  34f0: s_add_i32 s5, s59, 24
  34f4: s_buffer_load_dwordx2 s[48:49], s[16:19], s5
  34fc: s_waitcnt lgkmcnt(0)
  3500: s_bfe_u32 s5, s7, 0x40012
  3508: s_lshr_b32 s16, s41, 16
  350c: s_lshr_b32 s17, s42, 16
  3510: s_cmp_eq_u32 s46, 1
  3514: v_cvt_f32_f16_e32 v161, s41
  3518: s_cselect_b32 s20, exec_lo, 0
  351c: s_cmp_lg_u32 s46, 1
  3520: v_cvt_f32_f16_e32 v163, s42
  3524: v_cvt_f32_ubyte0_e32 v147, s5
  3528: v_cvt_f32_f16_e32 v160, s16
  352c: v_cvt_f32_f16_e32 v162, s17
  3530: s_cbranch_scc1 23                                    ; -> L_3590
  3534: s_nop 0
  3538: s_load_dwordx4 s[16:19], s[8:9], 0x300
  3540: v_sqrt_f32_e32 v109, v135
  3544: v_sub_f32_e32 v112, v135, v109
  3548: s_waitcnt lgkmcnt(0)
  354c: s_buffer_load_dword s5, s[16:19], 0x7fc
  3554: s_waitcnt lgkmcnt(0)
  3558: s_lshr_b32 s16, s5, 16
  355c: v_cvt_f32_f16_e32 v101, s5
  3560: v_cvt_f32_f16_e32 v99, s16
  3564: v_mul_legacy_f32_e32 v99, v148, v99
  3568: v_add_f32_e32 v99, v101, v99
  356c: v_sqrt_f32_e32 v101, v136
  3570: v_max_f32_e64 v99, v99, v99 clamp
  3578: v_fmac_f32_e32 v109, v99, v112
  357c: v_sub_f32_e32 v111, v136, v101
  3580: v_mov_b32_e32 v135, v109
  3584: v_fmac_f32_e32 v101, v99, v111
  3588: v_mov_b32_e32 v136, v101
  358c: s_nop 0
L_3590:
  3590: v_mul_legacy_f32_e32 v117, v10, v108
  3594: v_cmp_eq_u32_e64 s5, 3, v58
  359c: s_andn2_b32 vcc_lo, exec_lo, s20
  35a0: v_cvt_f32_f16_e32 v145, s27
  35a4: v_cvt_f32_f16_e32 v164, s39
  35a8: v_fmac_f32_e32 v117, v9, v107
  35ac: v_cndmask_b32_e64 v109, v135, v136, s5
  35b4: v_fmac_f32_e32 v117, v8, v105
  35b8: v_mul_f32_e32 v109, v147, v109
  35bc: s_cbranch_vccnz 0x19a                                ; -> L_3c28
  35c0: v_cvt_f32_ubyte3_e32 v99, s28
  35c4: v_sqrt_f32_e64 v113, |v117|
  35cc: s_mov_b32 s6, 0x3c257eb5                             ; 0x3c257eb5=0.01010101f
  35d4: v_cmp_gt_f32_e32 vcc_lo, 0, v117
  35d8: s_mov_b32 s47, 0
  35dc: v_mul_legacy_f32_e32 v132, 0x3b808081, v99           ; 0x3b808081=0.003921569f
  35e4: v_mul_legacy_f32_e32 v99, v149, v132
  35e8: v_mul_legacy_f32_e32 v101, v150, v132
  35ec: v_mul_legacy_f32_e32 v111, v151, v132
  35f0: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  35f8: v_cndmask_b32_e64 v113, v113, -v113, vcc_lo
  3600: v_add_f32_e32 v131, s37, v99
  3604: v_sub_f32_e32 v129, v131, v23
  3608: v_add_f32_e32 v130, s36, v101
  360c: v_sub_f32_e32 v128, v130, v22
  3610: v_add_f32_e32 v123, s38, v111
  3614: v_mul_legacy_f32_e32 v99, v129, v129
  3618: v_sub_f32_e32 v112, v123, v24
  361c: s_load_dwordx4 s[36:39], s[8:9], 0x140
  3624: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  362c: v_fmac_f32_e32 v99, v128, v128
  3630: v_fma_f32 v113, v113, 0.5, 0.5
  3638: s_mov_b32 s45, 0xc00000
  3640: s_movk_i32 s44, 0x92
  3644: v_fma_f32 v115, -v150, -v110, -v126
  364c: v_fmac_f32_e32 v99, v112, v112
  3650: v_mul_legacy_f32_e32 v121, v164, v104
  3654: v_fma_f32 v117, -v151, -v110, -v125
  365c: v_cvt_f32_f16_e32 v122, s29
  3660: v_add_f32_e32 v101, v165, v99
  3664: v_fma_f32 v121, -v121, v121, 1.0 clamp
  366c: v_cvt_f32_f16_e32 v120, s49
  3670: v_rsq_f32_e32 v99, v99
  3674: v_rcp_f32_e32 v101, v101
  3678: v_mul_legacy_f32_e32 v111, v165, v101
  367c: v_rsq_f32_e32 v101, v111
  3680: v_mul_legacy_f32_e32 v111, s34, v111
  3684: v_fma_f32 v101, v101, s6, 0xbc257eb5 clamp           ; 0xbc257eb5=-0.01010101f
  3690: s_lshr_b32 s6, s35, 16
  3694: v_cvt_f32_f16_e32 v114, s6
  3698: v_sqrt_f32_e32 v101, v101
  369c: v_sub_f32_e64 v116, -v110, v114
  36a4: v_mul_legacy_f32_e32 v114, v149, v108
  36a8: s_xor_b32 s6, s2, -1
  36ac: v_fma_f32 v114, v150, -v107, -v114
  36b4: s_waitcnt lgkmcnt(0)
  36b8: image_sample_lz v[118:119], [v113,v101], s[16:23], s[44:47] dmask:0x3 dim:SQ_RSRC_IMG_2D
  36c4: v_nop
  36c8: s_lshl_b32 s16, s78, 3
  36cc: v_fma_f32 v113, -v149, -v110, -v127
  36d4: s_buffer_load_dword s16, s[36:39], s16
  36dc: v_max_f32_e32 v101, 0, v116
  36e0: v_cvt_f32_f16_e32 v127, s35
  36e4: v_mul_legacy_f32_e32 v113, v113, v113
  36e8: v_fmac_f32_e64 v114, -v151, v105 clamp
  36f0: v_mul_legacy_f32_e64 v101, v101, v127 clamp
  36f8: s_lshr_b32 s17, s29, 16
  36fc: s_lshr_b32 s19, s49, 16
  3700: v_fmac_f32_e32 v113, v115, v115
  3704: v_cvt_f32_f16_e32 v133, s17
  3708: v_mul_legacy_f32_e32 v115, v101, v101
  370c: v_cvt_f32_f16_e32 v124, s19
  3710: v_fmac_f32_e32 v113, v117, v117
  3714: v_subrev_f32_e32 v122, v133, v122
  3718: v_fma_f32 v114, v114, v120, v124 clamp
  3720: v_mul_legacy_f32_e32 v117, v121, v121
  3724: s_waitcnt lgkmcnt(0)
  3728: v_cmp_le_f32_e64 vcc_lo, -v110, s16
  3730: v_mul_legacy_f32_e32 v115, v122, v115
  3734: v_fma_f32 v101, v101, -2.0, 0x40400000               ; 0x40400000=3f
  3740: v_sqrt_f32_e32 v113, v113
  3744: v_fma_f32 v122, -v114, v114, 0x40400000              ; 0x40400000=3f
  3750: v_cndmask_b32_e64 v116, 0, 1.0, vcc_lo
  3758: v_fma_f32 v120, v145, v104, s26 clamp
  3760: v_fma_f32 v101, v115, v101, v133
  3768: v_mul_legacy_f32_e32 v121, v114, v114
  376c: v_fmac_f32_e64 v122, -v114, v114
  3774: v_mul_legacy_f32_e32 v116, v116, v134
  3778: v_sub_f32_e64 v110, -v110, v132
  3780: v_subrev_f32_e32 v132, v123, v24
  3784: v_mul_legacy_f32_e64 v101, v101, v113 clamp
  378c: v_subrev_f32_e32 v133, v131, v23
  3790: v_mul_legacy_f32_e32 v115, v117, v116
  3794: v_fma_f32 v116, v114, -v114, v114
  379c: v_mul_legacy_f32_e32 v117, v121, v121
  37a0: v_subrev_f32_e32 v134, v130, v22
  37a4: v_mul_legacy_f32_e32 v113, v115, v120
  37a8: v_fma_f32 v115, v101, -2.0, 0x40400000               ; 0x40400000=3f
  37b4: v_fmac_f32_e32 v116, v117, v122
  37b8: v_mul_legacy_f32_e32 v101, v101, v101
  37bc: v_mul_legacy_f32_e32 v122, v129, v99
  37c0: v_mul_legacy_f32_e32 v113, v113, v114
  37c4: v_mov_b32_e32 v114, v107
  37c8: v_mul_legacy_f32_e32 v117, v128, v99
  37cc: v_fma_f32 v101, -v101, v115, 1.0
  37d4: v_mul_legacy_f32_e32 v113, v113, v116
  37d8: v_mul_legacy_f32_e32 v116, v112, v99
  37dc: v_mul_legacy_f32_e32 v101, v113, v101
  37e0: v_mov_b32_e32 v113, v105
  37e4: v_mul_legacy_f32_e32 v124, v111, v101
  37e8: v_mov_b32_e32 v111, v108
  37ec: s_waitcnt vmcnt(0)
  37f0: v_mul_legacy_f32_e32 v119, v124, v119
  37f4: v_mul_legacy_f32_e32 v99, v124, v118
  37f8: s_and_saveexec_b32 s6, s6
  37fc: s_cbranch_execz 52                                   ; -> L_38d0
  3800: v_mul_legacy_f32_e32 v111, v149, v38
  3804: s_mov_b32 s16, 0x3f8ccccd                            ; 0x3f8ccccd=1.1f
  380c: v_fmac_f32_e32 v111, v150, v40
  3810: v_fmac_f32_e32 v111, v151, v39
  3814: v_fma_f32 v111, v111, s16, 0x3e4ccccd clamp          ; 0x3e4ccccd=0.2f
  3820: s_mov_b32 s16, exec_lo
  3824: v_add_f32_e32 v111, 0x3a83126f, v111                 ; 0x3a83126f=0.001f
  382c: v_fma_f32 v114, v149, -v111, v38
  3834: v_fma_f32 v113, v150, -v111, v40
  383c: v_fma_f32 v111, v151, -v111, v39
  3844: v_mul_legacy_f32_e32 v115, v149, v114
  3848: v_fmac_f32_e32 v115, v150, v113
  384c: v_fmac_f32_e32 v115, v151, v111
  3850: v_rcp_f32_e32 v115, v115
  3854: v_mul_legacy_f32_e32 v115, v110, v115
  3858: v_fma_f32 v114, v114, v115, v133
  3860: v_fma_f32 v113, v113, v115, v134
  3868: v_fma_f32 v111, v111, v115, v132
  3870: v_mul_legacy_f32_e32 v115, v114, v114
  3874: v_fmac_f32_e32 v115, v113, v113
  3878: v_fmac_f32_e32 v115, v111, v111
  387c: v_rsq_f32_e32 v115, v115
  3880: v_mul_legacy_f32_e64 v120, v148, v115 clamp
  3888: v_fma_f32 v118, v114, v120, v129
  3890: v_fma_f32 v115, v113, v120, v128
  3898: v_fma_f32 v120, v111, v120, v112
  38a0: v_mov_b32_e32 v113, v105
  38a4: v_mov_b32_e32 v111, v108
  38a8: v_mul_legacy_f32_e32 v121, v118, v118
  38ac: v_mov_b32_e32 v114, v107
  38b0: v_fmac_f32_e32 v121, v115, v115
  38b4: v_fmac_f32_e32 v121, v120, v120
  38b8: v_cmpx_lt_f32_e32 0x38d1b717, v121                   ; 0x38d1b717=0.0001f
  38c0: v_rsq_f32_e32 v113, v121
  38c4: v_mul_legacy_f32_e32 v114, v113, v115
  38c8: v_mul_legacy_f32_e32 v111, v113, v118
  38cc: v_mul_legacy_f32_e32 v113, v113, v120
L_38d0:
  38d0: s_mov_b32 exec_lo, s6
  38d4: v_mul_legacy_f32_e32 v115, v149, v25
  38d8: v_mul_legacy_f32_e32 v135, v149, v129
  38dc: v_mov_b32_e32 v131, v108
  38e0: v_mov_b32_e32 v130, v107
  38e4: v_fmac_f32_e32 v115, v150, v15
  38e8: v_fmac_f32_e32 v135, v150, v128
  38ec: v_fmac_f32_e64 v115, v16, v151 clamp
  38f4: v_fmac_f32_e32 v135, v151, v112
  38f8: v_add_f32_e32 v115, 0x3a83126f, v115                 ; 0x3a83126f=0.001f
  3900: v_fma_f32 v120, v149, -v115, v25
  3908: v_fma_f32 v118, v150, -v115, v15
  3910: v_fma_f32 v115, v151, -v115, v16
  3918: v_mul_legacy_f32_e32 v121, v149, v120
  391c: v_fmac_f32_e32 v121, v150, v118
  3920: v_fmac_f32_e32 v121, v151, v115
  3924: v_rcp_f32_e32 v121, v121
  3928: v_mul_legacy_f32_e32 v121, v135, v121
  392c: v_fma_f32 v127, v120, v121, v133
  3934: v_fma_f32 v125, v115, v121, v132
  393c: v_fma_f32 v126, v118, v121, v134
  3944: v_mul_legacy_f32_e32 v115, v127, v127
  3948: v_fmac_f32_e32 v115, v126, v126
  394c: v_fmac_f32_e32 v115, v125, v125
  3950: v_rsq_f32_e32 v115, v115
  3954: v_mul_legacy_f32_e64 v115, v148, v115 clamp
  395c: v_fma_f32 v121, v115, v127, v129
  3964: v_fma_f32 v120, v115, v126, v128
  396c: v_fma_f32 v123, v115, v125, v112
  3974: v_mul_legacy_f32_e32 v115, v121, v121
  3978: v_fmac_f32_e32 v115, v120, v120
  397c: v_fmac_f32_e32 v115, v123, v123
  3980: v_add_f32_e32 v115, 0x358637bd, v115                 ; 0x358637bd=1e-06f
  3988: v_rsq_f32_e32 v118, v115
  398c: v_mul_legacy_f32_e32 v115, v120, v118
  3990: v_mul_legacy_f32_e32 v120, v123, v118
  3994: v_mul_legacy_f32_e32 v123, v118, v118
  3998: v_mul_legacy_f32_e32 v121, v121, v118
  399c: v_mul_legacy_f32_e32 v101, v123, v101
  39a0: v_mov_b32_e32 v123, v105
  39a4: s_and_saveexec_b32 s6, s3
  39a8: s_cbranch_execz 49                                   ; -> L_3a70
  39ac: s_nop 0
  39b0: v_mul_legacy_f32_e32 v123, v149, v38
  39b4: v_fmac_f32_e32 v123, v150, v40
  39b8: v_fmac_f32_e64 v123, v42, v151 clamp
  39c0: v_add_f32_e32 v123, 0x3a83126f, v123                 ; 0x3a83126f=0.001f
  39c8: v_fma_f32 v130, v149, -v123, v38
  39d0: v_fma_f32 v131, v150, -v123, v40
  39d8: v_fma_f32 v123, v151, -v123, v42
  39e0: v_mul_legacy_f32_e32 v136, v149, v130
  39e4: v_fmac_f32_e32 v136, v150, v131
  39e8: v_fmac_f32_e32 v136, v151, v123
  39ec: v_rcp_f32_e32 v136, v136
  39f0: v_mul_legacy_f32_e32 v135, v135, v136
  39f4: v_fmac_f32_e32 v133, v130, v135
  39f8: v_fmac_f32_e32 v134, v131, v135
  39fc: v_fmac_f32_e32 v132, v123, v135
  3a00: v_mul_legacy_f32_e32 v130, v133, v133
  3a04: v_cndmask_b32_e64 v126, v126, v134, s5
  3a0c: v_cndmask_b32_e64 v127, v127, v133, s5
  3a14: v_cndmask_b32_e64 v125, v125, v132, s5
  3a1c: v_fmac_f32_e32 v130, v134, v134
  3a20: v_fmac_f32_e32 v130, v132, v132
  3a24: v_rsq_f32_e32 v123, v130
  3a28: v_mul_legacy_f32_e64 v123, v148, v123 clamp
  3a30: v_fma_f32 v131, v123, v133, v129
  3a38: v_fma_f32 v130, v123, v134, v128
  3a40: v_fma_f32 v123, v123, v132, v112
  3a48: v_mul_legacy_f32_e32 v135, v131, v131
  3a4c: v_fmac_f32_e32 v135, v130, v130
  3a50: v_fmac_f32_e32 v135, v123, v123
  3a54: v_add_f32_e32 v135, 0x358637bd, v135                 ; 0x358637bd=1e-06f
  3a5c: v_rsq_f32_e32 v135, v135
  3a60: v_mul_legacy_f32_e32 v130, v130, v135
  3a64: v_mul_legacy_f32_e32 v131, v131, v135
  3a68: v_mul_legacy_f32_e32 v123, v123, v135
  3a6c: s_nop 0
L_3a70:
  3a70: s_mov_b32 exec_lo, s6
  3a74: v_mov_b32_e32 v137, 1.0
  3a78: s_andn2_b32 vcc_lo, exec_lo, s73
  3a7c: v_mov_b32_e32 v136, v137
  3a80: v_mov_b32_e32 v135, v137
  3a84: s_cbranch_vccnz 48                                   ; -> L_3b48
  3a88: s_load_dwordx4 s[16:19], s[8:9], 0x360
  3a90: s_add_i32 s6, s59, 40
  3a94: v_mul_legacy_f32_e32 v132, v149, v108
  3a98: v_mul_legacy_f32_e32 v133, v152, v108
  3a9c: v_mul_legacy_f32_e32 v108, v154, v108
  3aa0: v_cvt_f32_f16_e32 v135, s40
  3aa4: v_fmac_f32_e32 v132, v150, v107
  3aa8: v_fmac_f32_e32 v133, v153, v107
  3aac: v_fmac_f32_e32 v108, v155, v107
  3ab0: v_mul_legacy_f32_e32 v135, 0.5, v135
  3ab4: v_fmac_f32_e32 v132, v151, v105
  3ab8: v_fmac_f32_e32 v133, v156, v105
  3abc: v_fmac_f32_e32 v108, v157, v105
  3ac0: s_movk_i32 s44, 0x1b6
  3ac4: s_mov_b32 s45, 0xc00000
  3acc: s_mov_b32 s46, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3ad4: s_mov_b32 s47, 0
  3ad8: s_waitcnt lgkmcnt(0)
  3adc: s_buffer_load_dword s6, s[16:19], s6
  3ae4: s_lshr_b32 s18, s40, 16
  3ae8: v_cvt_f32_f16_e32 v134, s18
  3aec: v_mul_legacy_f32_e32 v134, 0.5, v134
  3af0: s_waitcnt lgkmcnt(0)
  3af4: s_lshr_b32 s16, s6, 16
  3af8: v_cvt_f32_f16_e32 v136, s6
  3afc: v_cvt_f32_f16_e32 v137, s16
  3b00: v_mul_legacy_f32_e32 v132, v137, v132
  3b04: s_lshl_b32 s16, s75, 5
  3b08: s_load_dwordx8 s[16:23], s[14:15], s16
  3b10: v_mul_legacy_f32_e32 v133, v136, v133
  3b14: v_rcp_f32_e32 v107, v132
  3b18: v_mul_legacy_f32_e32 v108, v136, v108
  3b1c: v_mul_legacy_f32_e32 v132, v133, v107
  3b20: v_mul_legacy_f32_e32 v107, v108, v107
  3b24: v_fma_f32 v108, v135, v132, 0.5
  3b2c: v_fma_f32 v107, -v134, v107, 0.5
  3b34: s_waitcnt lgkmcnt(0)
  3b38: image_sample_lz v[135:137], [v108,v107], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3b44: s_nop 0
L_3b48:
  3b48: v_mov_b32_e32 v141, 1.0
  3b4c: s_andn2_b32 vcc_lo, exec_lo, s61
  3b50: v_mov_b32_e32 v140, v141
  3b54: v_mov_b32_e32 v139, v141
  3b58: v_mov_b32_e32 v144, v141
  3b5c: v_mov_b32_e32 v143, v141
  3b60: v_mov_b32_e32 v142, v141
  3b64: s_cbranch_vccnz 0x5b2                                ; -> L_5230
  3b68: v_mul_legacy_f32_e32 v107, v152, v129
  3b6c: v_mul_legacy_f32_e32 v108, v154, v129
  3b70: s_lshl_b32 s6, s74, 5
  3b74: v_add_f32_e32 v129, 1.0, v110
  3b78: s_load_dwordx8 s[16:23], s[14:15], s6
  3b80: v_fma_f32 v107, -v128, v153, -v107
  3b88: v_fma_f32 v108, -v128, v155, -v108
  3b90: v_mul_legacy_f32_e64 v110, v110, v146 clamp
  3b98: v_rcp_f32_e32 v128, v129
  3b9c: s_movk_i32 s44, 0x92
  3ba0: v_fmac_f32_e64 v107, -v112, v156
  3ba8: v_fmac_f32_e64 v108, -v112, v157
  3bb0: v_mul_legacy_f32_e32 v110, v147, v110
  3bb4: s_mov_b32 s45, 0xc00000
  3bbc: s_mov_b32 s46, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3bc4: v_mul_legacy_f32_e32 v107, v161, v107
  3bc8: v_mul_legacy_f32_e32 v108, v160, v108
  3bcc: s_mov_b32 s47, 0
  3bd0: v_fma_f32 v107, v107, v128, v163
  3bd8: v_fma_f32 v108, -v108, v128, v162
  3be0: s_waitcnt lgkmcnt(0)
  3be4: image_sample_l v[142:144], [v107,v108,v110], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3bf0: v_mul_legacy_f32_e32 v107, v152, v127
  3bf4: v_mul_legacy_f32_e32 v108, v154, v127
  3bf8: v_fmac_f32_e32 v107, v153, v126
  3bfc: v_fmac_f32_e32 v108, v155, v126
  3c00: v_fmac_f32_e32 v107, v156, v125
  3c04: v_fmac_f32_e32 v108, v157, v125
  3c08: v_fma_f32 v107, v107, v161, v163
  3c10: v_fma_f32 v108, -v108, v160, v162
  3c18: image_sample_l v[139:141], [v107,v108,v109], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3c24: s_branch 0x582                                       ; -> L_5230
L_3c28:
  3c28: s_cmp_lg_u32 s46, 0
  3c2c: s_cbranch_scc0 0x1be                                 ; -> L_4328
  3c30: s_cmp_lg_u32 s46, 2
  3c34: s_cbranch_scc1 0x2da                                 ; -> L_47a0
  3c38: v_mul_legacy_f32_e32 v104, 0.5, v159
  3c3c: v_mul_legacy_f32_e32 v143, v150, v159
  3c40: v_mul_legacy_f32_e32 v142, v149, v159
  3c44: v_mul_legacy_f32_e32 v111, v149, v104
  3c48: v_mul_legacy_f32_e32 v99, v150, v104
  3c4c: v_mul_legacy_f32_e32 v104, v151, v104
  3c50: v_mul_legacy_f32_e32 v101, v143, v143
  3c54: v_mul_legacy_f32_e32 v110, v142, v142
  3c58: v_sub_f32_e32 v111, s37, v111
  3c5c: v_mul_legacy_f32_e32 v141, v151, v159
  3c60: v_sub_f32_e32 v115, s38, v104
  3c64: v_sub_f32_e32 v99, s36, v99
  3c68: v_subrev_f32_e32 v104, v111, v23
  3c6c: v_add_f32_e32 v101, v110, v101
  3c70: v_mul_legacy_f32_e32 v112, v141, v141
  3c74: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  3c7c: v_subrev_f32_e32 v110, v99, v22
  3c80: v_mul_legacy_f32_e32 v104, v142, v104
  3c84: s_mov_b32 s39, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  3c8c: v_add_f32_e32 v101, v112, v101
  3c90: v_subrev_f32_e32 v112, v115, v24
  3c94: s_mov_b32 s43, 0
  3c98: v_fmac_f32_e32 v104, v143, v110
  3c9c: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3ca4: v_rcp_f32_e32 v101, v101
  3ca8: s_mov_b32 s41, 0xc00000
  3cb0: s_movk_i32 s40, 0x92
  3cb4: v_fmac_f32_e32 v104, v141, v112
  3cb8: v_sub_f32_e32 v130, v111, v23
  3cbc: v_sub_f32_e32 v131, v99, v22
  3cc0: v_sub_f32_e32 v135, v115, v24
  3cc4: v_mul_legacy_f32_e32 v123, v159, v159
  3cc8: v_mul_legacy_f32_e32 v136, v142, v130
  3ccc: v_mul_legacy_f32_e64 v101, v104, v101 clamp
  3cd4: v_fmac_f32_e32 v136, v143, v131
  3cd8: v_fma_f32 v126, v101, v142, v111
  3ce0: v_fma_f32 v127, v101, v143, v99
  3ce8: v_fma_f32 v128, v101, v141, v115
  3cf0: v_fmac_f32_e32 v136, v141, v135
  3cf4: v_sub_f32_e32 v110, v126, v23
  3cf8: v_sub_f32_e32 v112, v127, v22
  3cfc: v_sub_f32_e32 v125, v128, v24
  3d00: v_mul_legacy_f32_e32 v104, v110, v110
  3d04: v_fmac_f32_e32 v104, v112, v112
  3d08: v_fmac_f32_e32 v104, v125, v125
  3d0c: v_rsq_f32_e32 v101, v104
  3d10: v_fma_f32 v111, v104, v145, s26 clamp
  3d18: v_rcp_f32_e32 v113, v104
  3d1c: v_mul_legacy_f32_e32 v122, v110, v101
  3d20: v_mul_legacy_f32_e32 v117, v112, v101
  3d24: v_mul_legacy_f32_e32 v116, v125, v101
  3d28: v_mul_legacy_f32_e32 v114, v10, v122
  3d2c: v_mul_legacy_f32_e32 v118, v165, v113
  3d30: v_fmac_f32_e32 v114, v9, v117
  3d34: v_rsq_f32_e32 v101, v118
  3d38: v_mul_legacy_f32_e32 v99, s34, v118
  3d3c: v_fmac_f32_e32 v114, v8, v116
  3d40: v_sqrt_f32_e64 v113, |v114|
  3d48: v_fma_f32 v101, v101, s39, 0xbc257eb5 clamp          ; 0xbc257eb5=-0.01010101f
  3d54: v_cmp_gt_f32_e32 vcc_lo, 0, v114
  3d58: v_sqrt_f32_e32 v101, v101
  3d5c: v_cndmask_b32_e64 v113, v113, -v113, vcc_lo
  3d64: v_fma_f32 v113, v113, 0.5, 0.5
  3d6c: s_waitcnt lgkmcnt(0)
  3d70: image_sample_lz v[113:114], [v113,v101], s[16:23], s[40:43] dmask:0x3 dim:SQ_RSRC_IMG_2D
  3d7c: v_mul_legacy_f32_e32 v101, v164, v104
  3d80: v_fma_f32 v101, -v101, v101, 1.0 clamp
  3d88: v_mul_legacy_f32_e32 v101, v101, v101
  3d8c: v_mul_legacy_f32_e32 v101, v101, v134
  3d90: v_mul_legacy_f32_e32 v101, v101, v111
  3d94: v_mul_legacy_f32_e32 v124, v99, v101
  3d98: s_waitcnt vmcnt(0)
  3d9c: v_mul_legacy_f32_e32 v119, v124, v114
  3da0: v_mul_legacy_f32_e32 v99, v124, v113
  3da4: s_and_saveexec_b32 s17, s2
  3da8: v_mov_b32_e32 v113, v105
  3dac: v_mov_b32_e32 v111, v108
  3db0: v_mov_b32_e32 v114, v107
  3db4: v_mov_b32_e32 v137, v123
  3db8: s_andn2_b32 exec_lo, s17, exec_lo
  3dbc: s_cbranch_execz 54                                   ; -> L_3e98
  3dc0: v_mul_legacy_f32_e64 v111, -v38, v142
  3dc8: v_mul_legacy_f32_e64 v113, v130, -v38
  3dd0: v_mov_b32_e32 v137, v123
  3dd4: v_fmac_f32_e64 v111, -v40, v143
  3ddc: v_fmac_f32_e64 v113, v131, -v40
  3de4: v_fmac_f32_e64 v111, -v39, v141
  3dec: v_fmac_f32_e64 v113, v135, -v39
  3df4: v_fma_f32 v114, -v111, v111, v123
  3dfc: v_fma_f32 v111, v111, v113, -v136
  3e04: v_rcp_f32_e32 v114, v114
  3e08: v_mul_legacy_f32_e64 v111, v111, v114 clamp
  3e10: v_fma_f32 v113, v142, v111, v130
  3e18: v_fma_f32 v114, v143, v111, v131
  3e20: v_fma_f32 v118, v141, v111, v135
  3e28: v_mul_legacy_f32_e64 v115, -v38, v113
  3e30: v_fmac_f32_e64 v115, -v40, v114
  3e38: v_fmac_f32_e64 v115, -v39, v118
  3e40: v_fma_f32 v111, v115, -v38, -v113
  3e48: v_fma_f32 v120, v115, -v40, -v114
  3e50: v_fma_f32 v115, v115, -v39, -v118
  3e58: v_mul_legacy_f32_e32 v121, v111, v111
  3e5c: v_fmac_f32_e32 v121, v120, v120
  3e60: v_fmac_f32_e32 v121, v115, v115
  3e64: v_rsq_f32_e32 v121, v121
  3e68: v_mul_legacy_f32_e64 v121, v121, v148 clamp
  3e70: v_fmac_f32_e32 v113, v121, v111
  3e74: v_fmac_f32_e32 v114, v121, v120
  3e78: v_fmac_f32_e32 v118, v121, v115
  3e7c: v_mul_legacy_f32_e32 v111, v113, v113
  3e80: v_fmac_f32_e32 v111, v114, v114
  3e84: v_fmac_f32_e32 v111, v118, v118
  3e88: v_rsq_f32_e32 v115, v111
  3e8c: v_mul_legacy_f32_e32 v111, v113, v115
  3e90: v_mul_legacy_f32_e32 v114, v114, v115
  3e94: v_mul_legacy_f32_e32 v113, v118, v115
L_3e98:
  3e98: s_mov_b32 exec_lo, s17
  3e9c: v_mul_legacy_f32_e32 v115, v98, v98
  3ea0: v_sub_f32_e32 v120, v122, v25
  3ea4: v_sub_f32_e32 v118, v117, v15
  3ea8: v_sub_f32_e32 v121, v116, v16
  3eac: v_mov_b32_e32 v147, v102
  3eb0: v_fma_f32 v120, v120, v115, v25
  3eb8: v_fma_f32 v118, v118, v115, v15
  3ec0: v_fma_f32 v115, v121, v115, v16
  3ec8: v_mul_legacy_f32_e32 v121, v120, v130
  3ecc: v_mul_legacy_f32_e32 v123, v142, v120
  3ed0: v_fmac_f32_e32 v121, v118, v131
  3ed4: v_fmac_f32_e32 v123, v143, v118
  3ed8: v_fmac_f32_e32 v121, v115, v135
  3edc: v_fmac_f32_e32 v123, v141, v115
  3ee0: v_fma_f32 v121, v123, v121, -v136
  3ee8: v_fma_f32 v123, v123, -v123, v137
  3ef0: v_rcp_f32_e32 v123, v123
  3ef4: v_mul_legacy_f32_e64 v121, v121, v123 clamp
  3efc: v_fma_f32 v133, v142, v121, v130
  3f04: v_fma_f32 v129, v143, v121, v131
  3f0c: v_fma_f32 v132, v141, v121, v135
  3f14: v_mul_legacy_f32_e32 v121, v133, v120
  3f18: v_fmac_f32_e32 v121, v129, v118
  3f1c: v_fmac_f32_e32 v121, v132, v115
  3f20: v_fma_f32 v120, v121, v120, -v133
  3f28: v_fma_f32 v118, v121, v118, -v129
  3f30: v_fma_f32 v115, v121, v115, -v132
  3f38: v_mul_legacy_f32_e32 v121, v120, v120
  3f3c: v_fmac_f32_e32 v121, v118, v118
  3f40: v_fmac_f32_e32 v121, v115, v115
  3f44: v_add_f32_e32 v121, 0x38d1b717, v121                 ; 0x38d1b717=0.0001f
  3f4c: v_rsq_f32_e32 v121, v121
  3f50: v_mul_legacy_f32_e64 v121, v121, v148 clamp
  3f58: v_fma_f32 v138, v121, v120, v133
  3f60: v_fma_f32 v145, v121, v115, v132
  3f68: v_fma_f32 v134, v121, v118, v129
  3f70: v_mul_legacy_f32_e32 v115, v138, v138
  3f74: v_fmac_f32_e32 v115, v134, v134
  3f78: v_fmac_f32_e32 v115, v145, v145
  3f7c: v_add_f32_e32 v115, 0x38d1b717, v115                 ; 0x38d1b717=0.0001f
  3f84: v_rsq_f32_e32 v118, v115
  3f88: v_mul_legacy_f32_e32 v123, v118, v118
  3f8c: v_mul_legacy_f32_e32 v115, v134, v118
  3f90: v_mul_legacy_f32_e32 v121, v138, v118
  3f94: v_mul_legacy_f32_e32 v120, v145, v118
  3f98: v_mov_b32_e32 v146, v118
  3f9c: v_mul_legacy_f32_e32 v101, v123, v101
  3fa0: v_mov_b32_e32 v123, v105
  3fa4: s_and_saveexec_b32 s16, s3
  3fa8: s_cbranch_execz 75                                   ; -> L_40d8
  3fac: s_nop 0
  3fb0: v_mul_legacy_f32_e32 v107, v97, v97
  3fb4: v_sub_f32_e32 v108, v122, v38
  3fb8: v_sub_f32_e32 v123, v117, v40
  3fbc: v_sub_f32_e32 v139, v116, v42
  3fc0: v_cndmask_b32_e64 v147, v102, v103, s5
  3fc8: v_fma_f32 v108, v108, v107, v38
  3fd0: v_fma_f32 v123, v123, v107, v40
  3fd8: v_fma_f32 v107, v139, v107, v42
  3fe0: v_mul_legacy_f32_e32 v140, v142, v108
  3fe4: v_mul_legacy_f32_e32 v139, v108, v130
  3fe8: v_fmac_f32_e32 v140, v143, v123
  3fec: v_fmac_f32_e32 v139, v123, v131
  3ff0: v_fmac_f32_e32 v140, v141, v107
  3ff4: v_fmac_f32_e32 v139, v107, v135
  3ff8: v_fmac_f32_e64 v137, -v140, v140
  4000: v_fma_f32 v136, v140, v139, -v136
  4008: v_rcp_f32_e32 v137, v137
  400c: v_mul_legacy_f32_e64 v136, v136, v137 clamp
  4014: v_fmac_f32_e32 v130, v142, v136
  4018: v_fmac_f32_e32 v131, v143, v136
  401c: v_fmac_f32_e32 v135, v141, v136
  4020: v_mul_legacy_f32_e32 v137, v130, v108
  4024: v_cndmask_b32_e64 v129, v129, v131, s5
  402c: v_cndmask_b32_e64 v133, v133, v130, s5
  4034: v_cndmask_b32_e64 v132, v132, v135, s5
  403c: v_fmac_f32_e32 v137, v131, v123
  4040: v_fmac_f32_e32 v137, v135, v107
  4044: v_fma_f32 v108, v137, v108, -v130
  404c: v_fma_f32 v123, v137, v123, -v131
  4054: v_fma_f32 v107, v137, v107, -v135
  405c: v_mul_legacy_f32_e32 v136, v108, v108
  4060: v_fmac_f32_e32 v136, v123, v123
  4064: v_fmac_f32_e32 v136, v107, v107
  4068: v_add_f32_e32 v136, 0x38d1b717, v136                 ; 0x38d1b717=0.0001f
  4070: v_rsq_f32_e32 v136, v136
  4074: v_mul_legacy_f32_e64 v136, v136, v148 clamp
  407c: v_fma_f32 v108, v136, v108, v130
  4084: v_fma_f32 v123, v136, v123, v131
  408c: v_fma_f32 v136, v136, v107, v135
  4094: v_mul_legacy_f32_e32 v137, v108, v108
  4098: v_cndmask_b32_e64 v134, v134, v123, s5
  40a0: v_cndmask_b32_e64 v138, v138, v108, s5
  40a8: v_cndmask_b32_e64 v145, v145, v136, s5
  40b0: v_fmac_f32_e32 v137, v123, v123
  40b4: v_fmac_f32_e32 v137, v136, v136
  40b8: v_add_f32_e32 v107, 0x38d1b717, v137                 ; 0x38d1b717=0.0001f
  40c0: v_rsq_f32_e32 v137, v107
  40c4: v_mul_legacy_f32_e32 v107, v123, v137
  40c8: v_mul_legacy_f32_e32 v108, v108, v137
  40cc: v_mul_legacy_f32_e32 v123, v136, v137
  40d0: v_cndmask_b32_e64 v146, v118, v137, s5
L_40d8:
  40d8: s_mov_b32 exec_lo, s16
  40dc: v_mov_b32_e32 v131, v108
  40e0: v_sub_f32_e32 v108, s37, v126
  40e4: v_mov_b32_e32 v130, v107
  40e8: v_cvt_f32_ubyte3_e32 v107, s24
  40ec: v_mul_legacy_f32_e32 v135, 0x3b808081, v107          ; 0x3b808081=0.003921569f
  40f4: v_fmac_f32_e32 v110, v135, v108
  40f8: v_sub_f32_e32 v107, s36, v127
  40fc: v_sub_f32_e32 v126, s38, v128
  4100: v_mov_b32_e32 v137, 1.0
  4104: s_andn2_b32 vcc_lo, exec_lo, s73
  4108: v_mul_legacy_f32_e32 v108, v154, v110
  410c: v_fmac_f32_e32 v112, v135, v107
  4110: v_mul_legacy_f32_e32 v107, v152, v110
  4114: v_mul_legacy_f32_e32 v110, v149, v110
  4118: v_fmac_f32_e32 v125, v135, v126
  411c: v_mov_b32_e32 v136, v137
  4120: v_fmac_f32_e32 v108, v155, v112
  4124: v_fmac_f32_e32 v107, v153, v112
  4128: v_fmac_f32_e32 v110, v150, v112
  412c: v_mov_b32_e32 v135, v137
  4130: v_fma_f32 v108, -v157, v125, -v108
  4138: v_fmac_f32_e32 v107, v156, v125
  413c: v_fmac_f32_e32 v110, v151, v125
  4140: s_cbranch_vccnz 29                                   ; -> L_41b8
  4144: s_nop 0
  4148: s_lshl_b32 s16, s75, 5
  414c: v_cubema_f32 v112, v107, v108, v110
  4154: s_load_dwordx8 s[16:23], s[14:15], s16
  415c: v_cubesc_f32 v125, v107, v108, v110
  4164: v_mov_b32_e32 v126, 0x3fc00000                       ; 0x3fc00000=1.5f
  416c: v_cubetc_f32 v127, v107, v108, v110
  4174: v_rcp_f32_e64 v112, |v112|
  417c: v_cubeid_f32 v128, v107, v108, v110
  4184: s_movk_i32 s40, 0x92
  4188: s_mov_b32 s41, 0xc00000
  4190: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  4198: s_mov_b32 s43, 0
  419c: v_mad_f32 v125, v125, v112, v126
  41a4: v_mac_f32_e32 v126, v127, v112
  41a8: s_waitcnt lgkmcnt(0)
  41ac: image_sample_lz v[135:137], [v125,v126,v128], s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_41b8:
  41b8: v_mov_b32_e32 v141, 1.0
  41bc: s_andn2_b32 vcc_lo, exec_lo, s61
  41c0: v_mov_b32_e32 v140, v141
  41c4: v_mov_b32_e32 v139, v141
  41c8: v_mov_b32_e32 v144, v141
  41cc: v_mov_b32_e32 v143, v141
  41d0: v_mov_b32_e32 v142, v141
  41d4: s_cbranch_vccnz 0x416                                ; -> L_5230
  41d8: s_lshl_b32 s16, s74, 5
  41dc: v_cubema_f32 v127, v107, v108, v110
  41e4: s_load_dwordx8 s[16:23], s[14:15], s16
  41ec: v_cubetc_f32 v112, v107, v108, v110
  41f4: v_cubeid_f32 v125, v107, v108, v110
  41fc: v_cubesc_f32 v107, v107, v108, v110
  4204: v_rcp_f32_e64 v108, |v127|
  420c: v_mov_b32_e32 v126, 0x3fc00000                       ; 0x3fc00000=1.5f
  4214: v_mul_legacy_f32_e32 v128, 0x42200000, v148          ; 0x42200000=40f
  421c: s_mov_b32 s40, 0
  4220: s_mov_b32 s41, 0xc00000
  4228: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  4230: s_mov_b32 s43, 0
  4234: v_mov_b32_e32 v110, v128
  4238: v_sub_f32_e32 v110, v129, v134
  423c: v_subrev_f32_e32 v127, s36, v22
  4240: v_mad_f32 v107, v107, v108, v126
  4248: v_mad_f32 v108, v112, v108, v126
  4250: v_mul_legacy_f32_e32 v112, v133, v133
  4254: v_fmac_f32_e32 v134, v147, v110
  4258: s_waitcnt lgkmcnt(0)
  425c: image_sample_l v[142:144], [v107,v108,v125,v128], s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  4268: v_sub_f32_e32 v108, v133, v138
  426c: v_sub_f32_e32 v107, v132, v145
  4270: v_fmac_f32_e32 v112, v129, v129
  4274: v_mul_legacy_f32_e32 v110, v134, v146
  4278: v_fmac_f32_e32 v138, v147, v108
  427c: v_fmac_f32_e32 v145, v147, v107
  4280: v_fmac_f32_e32 v112, v132, v132
  4284: v_mul_legacy_f32_e32 v108, v138, v146
  4288: v_mul_legacy_f32_e32 v107, v145, v146
  428c: v_sub_f32_e32 v112, v165, v112
  4290: v_mul_legacy_f32_e32 v125, v108, v133
  4294: v_fmac_f32_e32 v125, v110, v129
  4298: v_fmac_f32_e32 v125, v107, v132
  429c: v_fmac_f32_e32 v112, v125, v125
  42a0: v_sqrt_f32_e32 v112, v112
  42a4: v_sub_f32_e32 v112, v125, v112
  42a8: v_subrev_f32_e32 v125, s37, v23
  42ac: v_fmac_f32_e32 v127, v112, v110
  42b0: v_fmac_f32_e32 v125, v112, v108
  42b4: v_mul_legacy_f32_e32 v108, v154, v125
  42b8: v_mul_legacy_f32_e32 v110, v152, v125
  42bc: v_mul_legacy_f32_e32 v125, v149, v125
  42c0: v_fmac_f32_e32 v108, v155, v127
  42c4: v_fmac_f32_e32 v110, v153, v127
  42c8: v_fmac_f32_e32 v125, v150, v127
  42cc: v_subrev_f32_e32 v127, s38, v24
  42d0: v_fmac_f32_e32 v127, v112, v107
  42d4: v_fmac_f32_e32 v108, v157, v127
  42d8: v_fmac_f32_e32 v110, v156, v127
  42dc: v_fmac_f32_e32 v125, v151, v127
  42e0: v_cubema_f32 v107, -v110, v108, -v125
  42e8: v_cubetc_f32 v112, -v110, v108, -v125
  42f0: v_cubesc_f32 v127, -v110, v108, -v125
  42f8: v_cubeid_f32 v108, -v110, v108, -v125
  4300: v_rcp_f32_e64 v107, |v107|
  4308: v_mad_f32 v127, v127, v107, v126
  4310: v_mac_f32_e32 v126, v112, v107
  4314: image_sample_l v[139:141], [v127,v126,v108,v109], s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  4320: s_branch 0x3c3                                       ; -> L_5230
  4324: s_nop 0
L_4328:
  4328: v_rcp_f32_e32 v99, v104
  432c: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  4334: s_mov_b32 s24, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  433c: v_cmp_gt_f32_e32 vcc_lo, 0, v117
  4340: s_mov_b32 s47, 0
  4344: v_sqrt_f32_e64 v110, |v117|
  434c: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  4354: s_mov_b32 s45, 0xc00000
  435c: s_movk_i32 s44, 0x92
  4360: v_mov_b32_e32 v114, v107
  4364: v_mul_legacy_f32_e32 v99, v165, v99
  4368: v_mov_b32_e32 v111, v108
  436c: v_mov_b32_e32 v113, v105
  4370: v_rsq_f32_e32 v101, v99
  4374: v_cndmask_b32_e64 v110, v110, -v110, vcc_lo
  437c: v_mul_legacy_f32_e32 v99, s34, v99
  4380: v_fma_f32 v110, v110, 0.5, 0.5
  4388: v_fma_f32 v101, v101, s24, 0xbc257eb5 clamp          ; 0xbc257eb5=-0.01010101f
  4394: v_sqrt_f32_e32 v101, v101
  4398: s_waitcnt lgkmcnt(0)
  439c: image_sample_lz v[115:116], [v110,v101], s[16:23], s[44:47] dmask:0x3 dim:SQ_RSRC_IMG_2D
  43a8: v_mul_legacy_f32_e32 v101, v164, v104
  43ac: v_fma_f32 v110, v145, v104, s26 clamp
  43b4: s_xor_b32 s16, s2, -1
  43b8: v_fma_f32 v101, -v101, v101, 1.0 clamp
  43c0: v_mul_legacy_f32_e32 v101, v101, v101
  43c4: v_mul_legacy_f32_e32 v101, v101, v134
  43c8: v_mul_legacy_f32_e32 v101, v101, v110
  43cc: v_mul_legacy_f32_e32 v124, v99, v101
  43d0: s_waitcnt vmcnt(0)
  43d4: v_mul_legacy_f32_e32 v119, v124, v116
  43d8: v_mul_legacy_f32_e32 v99, v124, v115
  43dc: s_and_saveexec_b32 s16, s16
  43e0: s_cbranch_execz 33                                   ; -> L_4468
  43e4: s_nop 0
  43e8: v_mul_legacy_f32_e64 v110, -v38, v127
  43f0: v_fmac_f32_e64 v110, -v40, v126
  43f8: v_fmac_f32_e64 v110, -v39, v125
  4400: v_fma_f32 v111, v110, -v38, -v127
  4408: v_fma_f32 v112, v110, -v40, -v126
  4410: v_fma_f32 v110, v110, -v39, -v125
  4418: v_mul_legacy_f32_e32 v113, v111, v111
  441c: v_fmac_f32_e32 v113, v112, v112
  4420: v_fmac_f32_e32 v113, v110, v110
  4424: v_rsq_f32_e32 v113, v113
  4428: v_mul_legacy_f32_e64 v113, v113, v148 clamp
  4430: v_fma_f32 v111, v113, v111, v127
  4438: v_fma_f32 v112, v113, v112, v126
  4440: v_fma_f32 v110, v113, v110, v125
  4448: v_mul_legacy_f32_e32 v114, v111, v111
  444c: v_fmac_f32_e32 v114, v112, v112
  4450: v_fmac_f32_e32 v114, v110, v110
  4454: v_rsq_f32_e32 v113, v114
  4458: v_mul_legacy_f32_e32 v114, v112, v113
  445c: v_mul_legacy_f32_e32 v111, v111, v113
  4460: v_mul_legacy_f32_e32 v113, v110, v113
  4464: s_nop 0
L_4468:
  4468: s_mov_b32 exec_lo, s16
  446c: v_mul_legacy_f32_e32 v110, v127, v25
  4470: v_mov_b32_e32 v123, v105
  4474: v_mov_b32_e32 v131, v108
  4478: v_mov_b32_e32 v130, v107
  447c: v_fmac_f32_e32 v110, v126, v15
  4480: v_fmac_f32_e32 v110, v125, v16
  4484: v_fma_f32 v115, v110, v25, -v127
  448c: v_fma_f32 v112, v110, v15, -v126
  4494: v_fma_f32 v110, v110, v16, -v125
  449c: v_mul_legacy_f32_e32 v116, v115, v115
  44a0: v_fmac_f32_e32 v116, v112, v112
  44a4: v_fmac_f32_e32 v116, v110, v110
  44a8: v_rsq_f32_e32 v116, v116
  44ac: v_mul_legacy_f32_e64 v116, v116, v148 clamp
  44b4: v_fma_f32 v117, v116, v115, v127
  44bc: v_fma_f32 v112, v116, v112, v126
  44c4: v_fma_f32 v110, v116, v110, v125
  44cc: v_mul_legacy_f32_e32 v115, v117, v117
  44d0: v_fmac_f32_e32 v115, v112, v112
  44d4: v_fmac_f32_e32 v115, v110, v110
  44d8: v_rsq_f32_e32 v118, v115
  44dc: v_mul_legacy_f32_e32 v115, v112, v118
  44e0: v_mul_legacy_f32_e32 v121, v117, v118
  44e4: v_mul_legacy_f32_e32 v120, v110, v118
  44e8: v_mul_legacy_f32_e32 v110, v118, v118
  44ec: v_mov_b32_e32 v117, v102
  44f0: v_mov_b32_e32 v112, v115
  44f4: v_mov_b32_e32 v116, v121
  44f8: v_mul_legacy_f32_e32 v101, v110, v101
  44fc: v_mov_b32_e32 v110, v120
  4500: s_and_saveexec_b32 s16, s3
  4504: s_cbranch_execz 36                                   ; -> L_4598
  4508: v_mul_legacy_f32_e32 v110, v127, v38
  450c: v_fmac_f32_e32 v110, v126, v40
  4510: v_fmac_f32_e32 v110, v125, v42
  4514: v_fma_f32 v112, v110, v38, -v127
  451c: v_fma_f32 v116, v110, v40, -v126
  4524: v_fma_f32 v110, v110, v42, -v125
  452c: v_mul_legacy_f32_e32 v117, v112, v112
  4530: v_fmac_f32_e32 v117, v116, v116
  4534: v_fmac_f32_e32 v117, v110, v110
  4538: v_rsq_f32_e32 v117, v117
  453c: v_mul_legacy_f32_e64 v117, v117, v148 clamp
  4544: v_fma_f32 v112, v117, v112, v127
  454c: v_fma_f32 v116, v117, v116, v126
  4554: v_fma_f32 v110, v117, v110, v125
  455c: v_mul_legacy_f32_e32 v122, v112, v112
  4560: v_fmac_f32_e32 v122, v116, v116
  4564: v_fmac_f32_e32 v122, v110, v110
  4568: v_rsq_f32_e32 v117, v122
  456c: v_mul_legacy_f32_e32 v123, v110, v117
  4570: v_mul_legacy_f32_e32 v130, v116, v117
  4574: v_mul_legacy_f32_e32 v131, v112, v117
  4578: v_cndmask_b32_e64 v117, v102, v103, s5
  4580: v_cndmask_b32_e64 v110, v120, v123, s5
  4588: v_cndmask_b32_e64 v112, v115, v130, s5
  4590: v_cndmask_b32_e64 v116, v121, v131, s5
L_4598:
  4598: s_mov_b32 exec_lo, s16
  459c: v_mul_legacy_f32_e32 v122, v152, v108
  45a0: v_mul_legacy_f32_e32 v128, v154, v108
  45a4: v_mul_legacy_f32_e32 v129, v149, v108
  45a8: v_mov_b32_e32 v137, 1.0
  45ac: s_andn2_b32 vcc_lo, exec_lo, s73
  45b0: v_fmac_f32_e32 v122, v153, v107
  45b4: v_fmac_f32_e32 v128, v155, v107
  45b8: v_fmac_f32_e32 v129, v150, v107
  45bc: v_mov_b32_e32 v136, v137
  45c0: v_mov_b32_e32 v135, v137
  45c4: v_fmac_f32_e32 v122, v156, v105
  45c8: v_fma_f32 v128, -v157, v105, -v128
  45d0: v_fmac_f32_e32 v129, v151, v105
  45d4: s_cbranch_vccnz 28                                   ; -> L_4648
  45d8: s_lshl_b32 s16, s75, 5
  45dc: v_cubema_f32 v132, v122, v128, v129
  45e4: s_load_dwordx8 s[16:23], s[14:15], s16
  45ec: v_cubesc_f32 v133, v122, v128, v129
  45f4: v_mov_b32_e32 v134, 0x3fc00000                       ; 0x3fc00000=1.5f
  45fc: v_cubetc_f32 v135, v122, v128, v129
  4604: v_rcp_f32_e64 v132, |v132|
  460c: v_cubeid_f32 v136, v122, v128, v129
  4614: s_movk_i32 s44, 0x92
  4618: s_mov_b32 s45, 0xc00000
  4620: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  4628: s_mov_b32 s47, 0
  462c: v_mad_f32 v133, v133, v132, v134
  4634: v_mac_f32_e32 v134, v135, v132
  4638: s_waitcnt lgkmcnt(0)
  463c: image_sample_lz v[135:137], [v133,v134,v136], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_4648:
  4648: v_mov_b32_e32 v141, 1.0
  464c: s_andn2_b32 vcc_lo, exec_lo, s61
  4650: v_mov_b32_e32 v140, v141
  4654: v_mov_b32_e32 v139, v141
  4658: v_mov_b32_e32 v144, v141
  465c: v_mov_b32_e32 v143, v141
  4660: v_mov_b32_e32 v142, v141
  4664: s_cbranch_vccnz 0x2ee                                ; -> L_5220
  4668: s_lshl_b32 s6, s74, 5
  466c: v_cubema_f32 v139, v122, v128, v129
  4674: s_load_dwordx8 s[16:23], s[14:15], s6
  467c: v_cubetc_f32 v132, v122, v128, v129
  4684: v_cubeid_f32 v133, v122, v128, v129
  468c: v_cubesc_f32 v122, v122, v128, v129
  4694: v_rcp_f32_e64 v128, |v139|
  469c: v_mov_b32_e32 v134, 0x3fc00000                       ; 0x3fc00000=1.5f
  46a4: v_mul_legacy_f32_e32 v140, 0x42200000, v148          ; 0x42200000=40f
  46ac: s_mov_b32 s44, 0
  46b0: s_mov_b32 s45, 0xc00000
  46b8: s_mov_b32 s46, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  46c0: s_mov_b32 s47, 0
  46c4: v_mov_b32_e32 v129, v140
  46c8: v_sub_f32_e32 v129, v105, v110
  46cc: v_sub_f32_e32 v138, v165, v104
  46d0: v_mad_f32 v122, v122, v128, v134
  46d8: v_mad_f32 v128, v132, v128, v134
  46e0: v_fmac_f32_e32 v110, v117, v129
  46e4: s_waitcnt lgkmcnt(0)
  46e8: image_sample_l v[142:144], [v122,v128,v133,v140], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  46f4: v_sub_f32_e32 v122, v108, v116
  46f8: v_sub_f32_e32 v128, v107, v112
  46fc: v_fmac_f32_e32 v116, v117, v122
  4700: v_fmac_f32_e32 v112, v117, v128
  4704: v_mul_legacy_f32_e32 v117, v116, v127
  4708: v_fmac_f32_e32 v117, v112, v126
  470c: v_fmac_f32_e32 v117, v110, v125
  4710: v_fmac_f32_e32 v138, v117, v117
  4714: v_sqrt_f32_e32 v122, v138
  4718: v_sub_f32_e32 v117, v117, v122
  471c: v_fma_f32 v116, v117, v116, -v127
  4724: v_fma_f32 v112, v117, v112, -v126
  472c: v_fma_f32 v110, v117, v110, -v125
  4734: v_mul_legacy_f32_e32 v122, v154, v116
  4738: v_mul_legacy_f32_e32 v117, v152, v116
  473c: v_mul_legacy_f32_e32 v116, v149, v116
  4740: v_fmac_f32_e32 v122, v155, v112
  4744: v_fmac_f32_e32 v117, v153, v112
  4748: v_fmac_f32_e32 v116, v150, v112
  474c: v_fmac_f32_e32 v122, v157, v110
  4750: v_fmac_f32_e32 v117, v156, v110
  4754: v_fmac_f32_e32 v116, v151, v110
  4758: v_cubema_f32 v110, -v117, v122, -v116
  4760: v_cubetc_f32 v112, -v117, v122, -v116
  4768: v_cubesc_f32 v125, -v117, v122, -v116
  4770: v_cubeid_f32 v116, -v117, v122, -v116
  4778: v_rcp_f32_e64 v110, |v110|
  4780: v_mad_f32 v125, v125, v110, v134
  4788: v_mac_f32_e32 v134, v112, v110
  478c: image_sample_l v[139:141], [v125,v134,v116,v109], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  4798: s_branch 0x2a1                                       ; -> L_5220
  479c: s_nop 0
L_47a0:
  47a0: v_mov_b32_e32 v141, 1.0
  47a4: v_mov_b32_e32 v101, 0
  47a8: v_mov_b32_e32 v123, v105
  47ac: v_mov_b32_e32 v131, v108
  47b0: v_mov_b32_e32 v130, v107
  47b4: v_mov_b32_e32 v113, v105
  47b8: v_mov_b32_e32 v119, v101
  47bc: v_mov_b32_e32 v99, v101
  47c0: v_mov_b32_e32 v111, v108
  47c4: v_mov_b32_e32 v114, v107
  47c8: v_mov_b32_e32 v120, v105
  47cc: v_mov_b32_e32 v121, v108
  47d0: v_mov_b32_e32 v115, v107
  47d4: v_mov_b32_e32 v140, v141
  47d8: v_mov_b32_e32 v139, v141
  47dc: v_mov_b32_e32 v144, v141
  47e0: v_mov_b32_e32 v143, v141
  47e4: v_mov_b32_e32 v142, v141
  47e8: v_mov_b32_e32 v137, v141
  47ec: v_mov_b32_e32 v136, v141
  47f0: v_mov_b32_e32 v135, v141
  47f4: v_mov_b32_e32 v118, v141
  47f8: v_mov_b32_e32 v124, v101
  47fc: s_mov_b32 s24, exec_lo
  4800: v_cmpx_gt_f32_e32 0x80000000, v110                   ; 0x80000000=-0f
  4808: s_cbranch_execz 0x283                                ; -> L_5218
  480c: s_nop 0
  4810: v_mul_legacy_f32_e32 v101, v154, v127
  4814: s_load_dwordx4 s[16:19], s[8:9], 0x360
  481c: v_mul_legacy_f32_e32 v111, v152, v127
  4820: s_add_i32 s6, s59, 40
  4824: v_sub_f32_e32 v141, 0, v148
  4828: v_fma_f32 v112, -v126, v155, -v101
  4830: v_mov_b32_e32 v118, v159
  4834: v_fma_f32 v116, -v126, v153, -v111
  483c: v_sub_f32_e32 v140, 0, v159
  4840: v_fmac_f32_e64 v112, -v125, v157
  4848: v_fmac_f32_e64 v116, -v125, v156
  4850: v_mul_legacy_f32_e32 v99, v164, v104
  4854: s_lshr_b32 s21, s49, 16
  4858: v_cmp_le_f32_e32 vcc_lo, 0, v112
  485c: v_fma_f32 v101, -v112, v154, -v127
  4864: v_fma_f32 v113, -v116, v152, -v127
  486c: v_fma_f32 v114, -v116, v153, -v126
  4874: v_fma_f32 v111, -v112, v155, -v126
  487c: v_cndmask_b32_e32 v121, v141, v122, vcc_lo
  4880: s_waitcnt lgkmcnt(0)
  4884: s_buffer_load_dword s18, s[16:19], s6
  488c: s_mov_b32 null, 0
  4890: v_cmp_le_f32_e64 s6, 0, v116
  4898: v_fma_f32 v123, -v116, v156, -v125
  48a0: v_fma_f32 v122, -v112, v157, -v125
  48a8: v_fmac_f32_e64 v113, -v121, v154
  48b0: v_fmac_f32_e64 v114, -v121, v155
  48b8: v_cndmask_b32_e64 v118, v140, v118, s6
  48c0: v_fmac_f32_e64 v123, -v121, v157
  48c8: v_cvt_f32_f16_e32 v131, s21
  48cc: v_mul_legacy_f32_e32 v119, v113, v113
  48d0: v_cvt_f32_f16_e32 v130, s49
  48d4: v_fmac_f32_e64 v101, -v118, v152
  48dc: v_fmac_f32_e64 v111, -v118, v153
  48e4: v_fmac_f32_e64 v122, -v118, v156
  48ec: v_fmac_f32_e32 v119, v114, v114
  48f0: v_fma_f32 v99, -v99, v99, 1.0 clamp
  48f8: v_mul_legacy_f32_e32 v120, v101, v101
  48fc: v_fmac_f32_e32 v119, v123, v123
  4900: s_waitcnt lgkmcnt(0)
  4904: s_lshr_b32 s21, s18, 16
  4908: v_fmac_f32_e32 v120, v111, v111
  490c: v_cvt_f32_f16_e32 v129, s21
  4910: v_cvt_f32_f16_e32 v128, s18
  4914: v_rsq_f32_e32 v118, v119
  4918: v_fmac_f32_e32 v120, v122, v122
  491c: v_mul_legacy_f32_e32 v124, v148, v155
  4920: v_mov_b32_e32 v115, 0x40400000                       ; 0x40400000=3f
  4928: v_mul_legacy_f32_e32 v132, v159, v156
  492c: v_rsq_f32_e32 v119, v120
  4930: v_mul_legacy_f32_e32 v120, v159, v152
  4934: v_mul_legacy_f32_e32 v113, v118, v113
  4938: v_mul_legacy_f32_e32 v114, v118, v114
  493c: v_mul_legacy_f32_e32 v118, v118, v123
  4940: v_mul_legacy_f32_e32 v113, v154, v113
  4944: v_mul_legacy_f32_e32 v101, v119, v101
  4948: v_mul_legacy_f32_e32 v111, v119, v111
  494c: v_fmac_f32_e32 v113, v155, v114
  4950: v_mul_legacy_f32_e32 v119, v119, v122
  4954: v_mul_legacy_f32_e32 v122, v148, v157
  4958: v_mul_legacy_f32_e32 v101, v152, v101
  495c: v_fmac_f32_e32 v113, v157, v118
  4960: v_mul_legacy_f32_e32 v118, v159, v153
  4964: v_fmac_f32_e32 v101, v153, v111
  4968: v_subrev_f32_e32 v111, v124, v126
  496c: v_cndmask_b32_e64 v113, v113, -v113, vcc_lo
  4974: v_subrev_f32_e32 v121, v122, v125
  4978: v_subrev_f32_e32 v123, v132, v122
  497c: v_fmac_f32_e32 v101, v156, v119
  4980: v_mul_legacy_f32_e32 v119, v148, v154
  4984: v_fma_f32 v113, v113, v130, v131 clamp
  498c: v_subrev_f32_e32 v131, v118, v124
  4990: v_subrev_f32_e32 v111, v118, v111
  4994: v_cndmask_b32_e64 v101, v101, -v101, s6
  499c: v_mul_f32_e32 v99, v99, v113
  49a0: v_mac_f32_e32 v115, -2.0, v113
  49a4: v_fma_f32 v101, v101, v128, v129 clamp
  49ac: v_subrev_f32_e32 v129, v120, v119
  49b0: s_mov_b32 s6, 0x3c9f7a3d                             ; 0x3c9f7a3d=0.01946747f
  49b8: v_mul_f32_e32 v99, v99, v101
  49bc: v_fma_f32 v114, v101, -2.0, 0x40400000               ; 0x40400000=3f
  49c8: v_add_f32_e32 v101, v124, v126
  49cc: v_add_f32_e32 v124, v129, v127
  49d0: v_subrev_f32_e32 v129, v129, v127
  49d4: v_mul_f32_e32 v99, v99, v99
  49d8: v_add_f32_e32 v101, v118, v101
  49dc: v_subrev_f32_e32 v118, v119, v127
  49e0: v_mul_legacy_f32_e32 v128, v124, v124
  49e4: v_mul_legacy_f32_e32 v130, v129, v129
  49e8: v_subrev_f32_e32 v113, v120, v118
  49ec: v_add_f32_e32 v118, v119, v127
  49f0: v_add_f32_e32 v118, v120, v118
  49f4: v_subrev_f32_e32 v120, v132, v121
  49f8: v_add_f32_e32 v121, v122, v125
  49fc: v_add_f32_e32 v122, v123, v125
  4a00: v_subrev_f32_e32 v123, v123, v125
  4a04: v_mul_legacy_f32_e32 v119, v118, v118
  4a08: v_add_f32_e32 v121, v132, v121
  4a0c: v_fmac_f32_e32 v119, v101, v101
  4a10: v_fmac_f32_e32 v119, v121, v121
  4a14: v_rsq_f32_e32 v119, v119
  4a18: v_mul_legacy_f32_e32 v121, v119, v121
  4a1c: v_mul_legacy_f32_e32 v101, v119, v101
  4a20: v_mul_legacy_f32_e32 v118, v119, v118
  4a24: v_add_f32_e32 v119, v131, v126
  4a28: v_subrev_f32_e32 v131, v131, v126
  4a2c: v_fmac_f32_e32 v128, v119, v119
  4a30: v_fmac_f32_e32 v130, v131, v131
  4a34: v_fmac_f32_e32 v128, v122, v122
  4a38: v_fmac_f32_e32 v130, v123, v123
  4a3c: v_rsq_f32_e32 v128, v128
  4a40: v_rsq_f32_e32 v130, v130
  4a44: v_mul_legacy_f32_e32 v122, v128, v122
  4a48: v_mul_legacy_f32_e32 v119, v128, v119
  4a4c: v_mul_legacy_f32_e32 v124, v128, v124
  4a50: v_mul_legacy_f32_e32 v128, v130, v131
  4a54: v_mul_legacy_f32_e32 v123, v130, v123
  4a58: v_mul_legacy_f32_e32 v131, v101, v124
  4a5c: v_mul_legacy_f32_e32 v129, v130, v129
  4a60: v_mul_legacy_f32_e32 v132, v121, v119
  4a64: v_mul_legacy_f32_e32 v135, v128, v118
  4a68: v_mul_legacy_f32_e32 v133, v123, v101
  4a6c: v_fma_f32 v130, v118, v119, -v131
  4a74: v_mul_legacy_f32_e32 v136, v118, v122
  4a78: v_fma_f32 v131, v101, v122, -v132
  4a80: v_fma_f32 v132, v128, v121, -v133
  4a88: v_fma_f32 v133, v129, v101, -v135
  4a90: v_mul_legacy_f32_e32 v135, v129, v121
  4a94: v_fma_f32 v136, v121, v124, -v136
  4a9c: v_fma_f32 v135, v123, v118, -v135
  4aa4: v_mul_legacy_f32_e32 v118, v10, v118
  4aa8: v_fmac_f32_e32 v118, v9, v101
  4aac: v_mul_legacy_f32_e32 v101, v113, v113
  4ab0: v_fmac_f32_e32 v118, v8, v121
  4ab4: v_fmac_f32_e32 v101, v111, v111
  4ab8: v_fmac_f32_e32 v101, v120, v120
  4abc: v_rsq_f32_e32 v101, v101
  4ac0: v_mul_legacy_f32_e32 v120, v101, v120
  4ac4: v_mul_legacy_f32_e32 v111, v101, v111
  4ac8: v_mul_legacy_f32_e32 v101, v101, v113
  4acc: v_mul_legacy_f32_e32 v121, v128, v120
  4ad0: v_mul_legacy_f32_e32 v138, v129, v111
  4ad4: v_mul_legacy_f32_e32 v137, v124, v120
  4ad8: v_mul_legacy_f32_e32 v139, v122, v111
  4adc: v_fma_f32 v113, v123, v111, -v121
  4ae4: v_fma_f32 v121, v128, v101, -v138
  4aec: v_mul_legacy_f32_e32 v138, v123, v101
  4af0: v_fma_f32 v137, v122, v101, -v137
  4af8: v_fma_f32 v139, v119, v120, -v139
  4b00: v_fma_f32 v138, v129, v120, -v138
  4b08: v_mul_legacy_f32_e32 v129, v10, v129
  4b0c: v_fmac_f32_e32 v129, v9, v128
  4b10: v_fmac_f32_e32 v129, v8, v123
  4b14: v_mul_legacy_f32_e32 v123, v119, v101
  4b18: v_mul_legacy_f32_e32 v101, v10, v101
  4b1c: v_fma_f32 v123, v124, v111, -v123
  4b24: v_mul_legacy_f32_e32 v124, v10, v124
  4b28: v_fmac_f32_e32 v101, v9, v111
  4b2c: v_fmac_f32_e32 v124, v9, v119
  4b30: v_fmac_f32_e32 v101, v8, v120
  4b34: v_max_f32_e64 v120, v118, v118 clamp
  4b3c: v_max_f32_e64 v118, -v118, -v118 clamp
  4b44: v_fmac_f32_e32 v124, v8, v122
  4b48: v_max_f32_e64 v111, v101, v101 clamp
  4b50: v_max_f32_e64 v101, -v101, -v101 clamp
  4b58: v_mul_legacy_f32_e32 v122, v113, v113
  4b5c: v_max_f32_e64 v119, v124, v124 clamp
  4b64: v_fmac_f32_e32 v122, v138, v138
  4b68: v_add_f32_e32 v111, v119, v111
  4b6c: v_max_f32_e64 v119, -v124, -v124 clamp
  4b74: v_fmac_f32_e32 v122, v121, v121
  4b78: v_add_f32_e32 v111, v111, v120
  4b7c: v_add_f32_e32 v101, v119, v101
  4b80: v_mul_legacy_f32_e32 v119, v139, v139
  4b84: v_rsq_f32_e32 v122, v122
  4b88: v_add_f32_e32 v101, v101, v118
  4b8c: v_fmac_f32_e32 v119, v137, v137
  4b90: v_max_f32_e64 v118, v129, v129 clamp
  4b98: v_fmac_f32_e32 v119, v123, v123
  4b9c: v_add_f32_e32 v111, v111, v118
  4ba0: v_max_f32_e64 v118, -v129, -v129 clamp
  4ba8: v_mul_legacy_f32_e32 v129, v132, v132
  4bac: v_mul_legacy_f32_e32 v113, v122, v113
  4bb0: v_rsq_f32_e32 v119, v119
  4bb4: v_mul_legacy_f32_e32 v124, v122, v138
  4bb8: v_add_f32_e32 v118, v101, v118
  4bbc: v_fmac_f32_e32 v129, v135, v135
  4bc0: v_mul_legacy_f32_e32 v121, v122, v121
  4bc4: v_fmac_f32_e32 v129, v133, v133
  4bc8: v_mul_legacy_f32_e32 v101, v119, v139
  4bcc: v_mul_legacy_f32_e32 v120, v119, v137
  4bd0: v_mul_legacy_f32_e32 v119, v119, v123
  4bd4: v_mul_legacy_f32_e32 v123, v131, v131
  4bd8: v_rsq_f32_e32 v129, v129
  4bdc: v_fmac_f32_e32 v123, v136, v136
  4be0: v_fmac_f32_e32 v123, v130, v130
  4be4: v_rsq_f32_e32 v123, v123
  4be8: v_mul_legacy_f32_e32 v122, v123, v131
  4bec: v_mul_legacy_f32_e32 v128, v123, v136
  4bf0: v_mul_legacy_f32_e32 v123, v123, v130
  4bf4: v_mul_legacy_f32_e32 v130, v129, v132
  4bf8: v_mul_legacy_f32_e32 v131, v129, v135
  4bfc: v_mul_legacy_f32_e32 v132, v101, v122
  4c00: v_mul_legacy_f32_e32 v129, v129, v133
  4c04: v_mul_legacy_f32_e32 v122, v122, v130
  4c08: v_fmac_f32_e32 v132, v120, v128
  4c0c: v_fmac_f32_e32 v122, v128, v131
  4c10: v_mul_legacy_f32_e32 v128, v130, v113
  4c14: v_fmac_f32_e32 v132, v119, v123
  4c18: v_mul_legacy_f32_e32 v113, v113, v101
  4c1c: v_fmac_f32_e32 v122, v123, v129
  4c20: v_fmac_f32_e32 v128, v131, v124
  4c24: v_fma_f32 v101, 0xbb8edf71, |v132|, s6               ; 0xbb8edf71=-0.004360132f
  4c30: v_sub_f32_e64 v123, 1.0, |v132|
  4c38: v_fmac_f32_e32 v113, v124, v120
  4c3c: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v132            ; 0x80000000=-0f
  4c44: v_fma_f32 v124, v145, v104, s26 clamp
  4c4c: v_fma_f32 v101, v101, |v132|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  4c58: v_sqrt_f32_e32 v120, v123
  4c5c: v_fmac_f32_e32 v113, v121, v119
  4c60: v_sub_f32_e64 v119, 1.0, |v122|
  4c68: v_mul_legacy_f32_e32 v124, v124, v134
  4c6c: v_fma_f32 v101, v101, |v132|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  4c78: v_fmac_f32_e32 v128, v129, v121
  4c7c: v_sqrt_f32_e32 v119, v119
  4c80: v_fma_f32 v101, v101, |v132|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  4c8c: v_sub_f32_e64 v121, 1.0, |v128|
  4c94: v_fma_f32 v101, v101, |v132|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  4ca0: v_sqrt_f32_e32 v121, v121
  4ca4: v_subrev_f32_e32 v132, s37, v23
  4ca8: v_mul_legacy_f32_e32 v123, v101, v120
  4cac: v_fma_f32 v101, -v101, v120, 0x40490fdb              ; 0x40490fdb=3.141593f
  4cb8: v_cndmask_b32_e32 v101, v101, v123, vcc_lo
  4cbc: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v122            ; 0x80000000=-0f
  4cc4: v_sub_f32_e64 v123, 1.0, |v113|
  4ccc: v_add_f32_e32 v120, 0xc0c90fdb, v101                 ; 0xc0c90fdb=-6.283185f
  4cd4: v_fma_f32 v101, 0xbb8edf71, |v122|, s6               ; 0xbb8edf71=-0.004360132f
  4ce0: v_sqrt_f32_e32 v123, v123
  4ce4: v_fma_f32 v101, v101, |v122|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  4cf0: v_fma_f32 v101, v101, |v122|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  4cfc: v_fma_f32 v101, v101, |v122|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  4d08: v_fma_f32 v129, v101, |v122|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  4d14: v_mul_legacy_f32_e32 v101, v124, v115
  4d18: v_fma_f32 v115, -v129, v119, 0x40490fdb              ; 0x40490fdb=3.141593f
  4d24: v_mul_legacy_f32_e32 v101, v101, v114
  4d28: v_mul_legacy_f32_e32 v114, v129, v119
  4d2c: v_fma_f32 v119, 0xbb8edf71, |v113|, s6               ; 0xbb8edf71=-0.004360132f
  4d38: v_subrev_f32_e32 v129, s38, v24
  4d3c: v_mul_legacy_f32_e32 v101, v101, v99
  4d40: v_cndmask_b32_e32 v114, v115, v114, vcc_lo
  4d44: v_fma_f32 v115, 0xbb8edf71, |v128|, s6               ; 0xbb8edf71=-0.004360132f
  4d50: v_fma_f32 v119, v119, |v113|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  4d5c: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v128            ; 0x80000000=-0f
  4d64: v_mul_legacy_f32_e32 v99, s34, v101
  4d68: v_add_f32_e32 v114, v120, v114
  4d6c: v_fma_f32 v115, v115, |v128|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  4d78: v_fma_f32 v119, v119, |v113|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  4d84: s_xor_b32 s6, s2, -1
  4d88: v_fma_f32 v115, v115, |v128|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  4d94: v_fma_f32 v119, v119, |v113|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  4da0: v_fma_f32 v115, v115, |v128|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  4dac: v_fma_f32 v119, v119, |v113|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  4db8: v_fma_f32 v115, v115, |v128|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  4dc4: v_subrev_f32_e32 v128, s36, v22
  4dc8: v_mul_legacy_f32_e32 v120, v115, v121
  4dcc: v_fma_f32 v115, -v115, v121, 0x40490fdb              ; 0x40490fdb=3.141593f
  4dd8: v_cndmask_b32_e32 v115, v115, v120, vcc_lo
  4ddc: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v113            ; 0x80000000=-0f
  4de4: v_add_f32_e32 v114, v114, v115
  4de8: v_mul_legacy_f32_e32 v115, v119, v123
  4dec: v_fma_f32 v119, -v119, v123, 0x40490fdb              ; 0x40490fdb=3.141593f
  4df8: v_cndmask_b32_e32 v113, v119, v115, vcc_lo
  4dfc: v_add_f32_e32 v113, v114, v113
  4e00: v_mov_b32_e32 v114, v107
  4e04: v_max_f32_e32 v113, 0, v113
  4e08: v_mul_legacy_f32_e32 v124, v99, v113
  4e0c: v_max_f32_e64 v99, v117, v117 clamp
  4e14: v_mov_b32_e32 v113, v105
  4e18: v_fmac_f32_e32 v111, 4.0, v99
  4e1c: v_mul_legacy_f32_e32 v99, 0x3d22f983, v124           ; 0x3d22f983=0.03978873f
  4e24: v_mul_legacy_f32_e32 v99, v99, v111
  4e28: v_mul_legacy_f32_e32 v111, 0x3da2f983, v124          ; 0x3da2f983=0.07957747f
  4e30: v_mul_legacy_f32_e32 v119, v111, v118
  4e34: v_mov_b32_e32 v111, v108
  4e38: s_and_saveexec_b32 s6, s6
  4e3c: s_cbranch_execz 54                                   ; -> L_4f18
  4e40: v_mul_legacy_f32_e32 v111, v149, v38
  4e44: s_mov_b32 s18, 0x3f8ccccd                            ; 0x3f8ccccd=1.1f
  4e4c: v_fmac_f32_e32 v111, v150, v40
  4e50: v_fmac_f32_e32 v111, v151, v39
  4e54: v_fma_f32 v111, v111, s18, 0x3e4ccccd clamp          ; 0x3e4ccccd=0.2f
  4e60: v_add_f32_e32 v111, 0x3a83126f, v111                 ; 0x3a83126f=0.001f
  4e68: v_fma_f32 v113, v149, -v111, v38
  4e70: v_fma_f32 v114, v150, -v111, v40
  4e78: v_fma_f32 v111, v151, -v111, v39
  4e80: v_mul_legacy_f32_e32 v115, v149, v113
  4e84: v_fmac_f32_e32 v115, v150, v114
  4e88: v_fmac_f32_e32 v115, v151, v111
  4e8c: v_rcp_f32_e32 v115, v115
  4e90: v_mul_legacy_f32_e32 v115, v110, v115
  4e94: v_fma_f32 v113, v113, v115, v132
  4e9c: v_fma_f32 v114, v114, v115, v128
  4ea4: v_fma_f32 v111, v111, v115, v129
  4eac: v_mul_legacy_f32_e32 v117, v154, v113
  4eb0: v_mul_legacy_f32_e32 v113, v152, v113
  4eb4: v_fmac_f32_e32 v117, v155, v114
  4eb8: v_fmac_f32_e32 v113, v153, v114
  4ebc: v_fmac_f32_e32 v117, v157, v111
  4ec0: v_fmac_f32_e32 v113, v156, v111
  4ec4: v_med3_f32 v111, v117, v141, v148
  4ecc: v_med3_f32 v113, v113, v140, v159
  4ed4: v_fma_f32 v115, v154, v111, v127
  4edc: v_fma_f32 v114, v155, v111, v126
  4ee4: v_fma_f32 v117, v157, v111, v125
  4eec: v_fmac_f32_e32 v115, v152, v113
  4ef0: v_fmac_f32_e32 v114, v153, v113
  4ef4: v_fmac_f32_e32 v117, v156, v113
  4ef8: v_mul_legacy_f32_e32 v111, v115, v115
  4efc: v_fmac_f32_e32 v111, v114, v114
  4f00: v_fmac_f32_e32 v111, v117, v117
  4f04: v_rsq_f32_e32 v113, v111
  4f08: v_mul_legacy_f32_e32 v114, v114, v113
  4f0c: v_mul_legacy_f32_e32 v111, v115, v113
  4f10: v_mul_legacy_f32_e32 v113, v117, v113
  4f14: s_nop 0
L_4f18:
  4f18: s_mov_b32 exec_lo, s6
  4f1c: v_mul_legacy_f32_e32 v115, v149, v25
  4f20: v_mov_b32_e32 v131, v108
  4f24: v_mov_b32_e32 v130, v107
  4f28: v_fmac_f32_e32 v115, v150, v15
  4f2c: v_fmac_f32_e64 v115, v16, v151 clamp
  4f34: v_add_f32_e32 v115, 0x3a83126f, v115                 ; 0x3a83126f=0.001f
  4f3c: v_fma_f32 v118, v149, -v115, v25
  4f44: v_fma_f32 v117, v150, -v115, v15
  4f4c: v_fma_f32 v115, v151, -v115, v16
  4f54: v_mul_legacy_f32_e32 v120, v149, v118
  4f58: v_fmac_f32_e32 v120, v150, v117
  4f5c: v_fmac_f32_e32 v120, v151, v115
  4f60: v_rcp_f32_e32 v120, v120
  4f64: v_mul_legacy_f32_e32 v120, v110, v120
  4f68: v_fma_f32 v118, v118, v120, v132
  4f70: v_fma_f32 v121, v117, v120, v128
  4f78: v_fma_f32 v115, v115, v120, v129
  4f80: v_mul_legacy_f32_e32 v117, v154, v118
  4f84: v_mul_legacy_f32_e32 v122, v152, v118
  4f88: v_fmac_f32_e32 v117, v155, v121
  4f8c: v_fmac_f32_e32 v122, v153, v121
  4f90: v_fmac_f32_e32 v117, v157, v115
  4f94: v_fmac_f32_e32 v122, v156, v115
  4f98: v_med3_f32 v115, v117, v141, v148
  4fa0: v_med3_f32 v118, v122, v140, v159
  4fa8: v_fma_f32 v121, v154, v115, v127
  4fb0: v_fma_f32 v120, v155, v115, v126
  4fb8: v_fma_f32 v123, v157, v115, v125
  4fc0: v_fmac_f32_e32 v121, v152, v118
  4fc4: v_fmac_f32_e32 v120, v153, v118
  4fc8: v_fmac_f32_e32 v123, v156, v118
  4fcc: v_mul_legacy_f32_e32 v115, v121, v121
  4fd0: v_fmac_f32_e32 v115, v120, v120
  4fd4: v_fmac_f32_e32 v115, v123, v123
  4fd8: v_add_f32_e32 v115, 0x358637bd, v115                 ; 0x358637bd=1e-06f
  4fe0: v_rsq_f32_e32 v118, v115
  4fe4: v_mul_legacy_f32_e32 v115, v120, v118
  4fe8: v_mul_legacy_f32_e32 v120, v123, v118
  4fec: v_mul_legacy_f32_e32 v121, v121, v118
  4ff0: v_mov_b32_e32 v123, v105
  4ff4: s_and_saveexec_b32 s6, s3
  4ff8: s_cbranch_execz 51                                   ; -> L_50c8
  4ffc: s_nop 0
  5000: v_mul_legacy_f32_e32 v123, v149, v38
  5004: v_fmac_f32_e32 v123, v150, v40
  5008: v_fmac_f32_e64 v123, v42, v151 clamp
  5010: v_add_f32_e32 v123, 0x3a83126f, v123                 ; 0x3a83126f=0.001f
  5018: v_fma_f32 v130, v149, -v123, v38
  5020: v_fma_f32 v131, v150, -v123, v40
  5028: v_fma_f32 v123, v151, -v123, v42
  5030: v_mul_legacy_f32_e32 v133, v149, v130
  5034: v_fmac_f32_e32 v133, v150, v131
  5038: v_fmac_f32_e32 v133, v151, v123
  503c: v_rcp_f32_e32 v133, v133
  5040: v_mul_legacy_f32_e32 v133, v110, v133
  5044: v_fmac_f32_e32 v132, v130, v133
  5048: v_fmac_f32_e32 v128, v131, v133
  504c: v_fmac_f32_e32 v129, v123, v133
  5050: v_mul_legacy_f32_e32 v130, v154, v132
  5054: v_mul_legacy_f32_e32 v132, v152, v132
  5058: v_fmac_f32_e32 v130, v155, v128
  505c: v_fmac_f32_e32 v132, v153, v128
  5060: v_fmac_f32_e32 v130, v157, v129
  5064: v_fmac_f32_e32 v132, v156, v129
  5068: v_med3_f32 v123, v130, v141, v148
  5070: v_med3_f32 v128, v132, v140, v159
  5078: v_cndmask_b32_e64 v117, v117, v130, s5
  5080: v_cndmask_b32_e64 v122, v122, v132, s5
  5088: v_fmac_f32_e32 v127, v154, v123
  508c: v_fmac_f32_e32 v126, v155, v123
  5090: v_fmac_f32_e32 v125, v157, v123
  5094: v_fmac_f32_e32 v127, v152, v128
  5098: v_fmac_f32_e32 v126, v153, v128
  509c: v_fmac_f32_e32 v125, v156, v128
  50a0: v_mul_legacy_f32_e32 v123, v127, v127
  50a4: v_fmac_f32_e32 v123, v126, v126
  50a8: v_fmac_f32_e32 v123, v125, v125
  50ac: v_add_f32_e32 v123, 0x358637bd, v123                 ; 0x358637bd=1e-06f
  50b4: v_rsq_f32_e32 v123, v123
  50b8: v_mul_legacy_f32_e32 v130, v126, v123
  50bc: v_mul_legacy_f32_e32 v131, v127, v123
  50c0: v_mul_legacy_f32_e32 v123, v125, v123
  50c4: s_nop 0
L_50c8:
  50c8: s_mov_b32 exec_lo, s6
  50cc: v_mul_legacy_f32_e32 v125, v149, v121
  50d0: v_mul_legacy_f32_e32 v126, v118, v118
  50d4: v_mov_b32_e32 v137, 1.0
  50d8: s_andn2_b32 vcc_lo, exec_lo, s73
  50dc: v_fmac_f32_e32 v125, v150, v115
  50e0: v_mul_legacy_f32_e32 v101, v126, v101
  50e4: v_mov_b32_e32 v136, v137
  50e8: v_mov_b32_e32 v135, v137
  50ec: v_fma_f32 v125, v151, -v120, -v125 clamp
  50f4: v_mul_legacy_f32_e32 v101, v101, v125
  50f8: s_cbranch_vccnz 29                                   ; -> L_5170
  50fc: s_nop 0
  5100: s_lshr_b32 s6, s40, 16
  5104: v_sub_f32_e32 v129, 1.0, v110
  5108: v_cvt_f32_f16_e32 v126, s6
  510c: s_lshl_b32 s6, s75, 5
  5110: v_mul_legacy_f32_e32 v128, v146, v112
  5114: s_load_dwordx8 s[16:23], s[14:15], s6
  511c: v_cvt_f32_f16_e32 v125, s40
  5120: v_mul_legacy_f32_e32 v127, v158, v116
  5124: v_rcp_f32_e64 v129, v129 div:2
  512c: v_mul_legacy_f32_e32 v126, v126, v128
  5130: s_movk_i32 s44, 0x92
  5134: s_mov_b32 s45, 0xc00000
  513c: v_mul_legacy_f32_e32 v125, v125, v127
  5140: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  5148: s_mov_b32 s47, 0
  514c: v_fma_f32 v125, v125, v129, 0.5
  5154: v_fma_f32 v126, -v126, v129, 0.5
  515c: s_waitcnt lgkmcnt(0)
  5160: image_sample_lz v[135:137], [v125,v126], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
  516c: s_nop 0
L_5170:
  5170: v_mov_b32_e32 v141, 1.0
  5174: s_andn2_b32 vcc_lo, exec_lo, s61
  5178: v_mov_b32_e32 v140, v141
  517c: v_mov_b32_e32 v139, v141
  5180: v_mov_b32_e32 v144, v141
  5184: v_mov_b32_e32 v143, v141
  5188: v_mov_b32_e32 v142, v141
  518c: s_cbranch_vccnz 34                                   ; -> L_5218
  5190: s_lshl_b32 s6, s74, 5
  5194: v_sub_f32_e32 v125, 1.0, v110
  5198: s_load_dwordx8 s[16:23], s[14:15], s6
  51a0: v_add_f32_e32 v126, v146, v158
  51a4: v_mul_legacy_f32_e32 v110, -0.5, v110
  51a8: v_mul_legacy_f32_e32 v116, v161, v116
  51ac: v_rcp_f32_e32 v125, v125
  51b0: v_mul_legacy_f32_e32 v112, v160, v112
  51b4: v_fma_f32 v122, v122, v161, v163
  51bc: v_mul_legacy_f32_e64 v110, v110, v126 clamp
  51c4: v_fma_f32 v117, -v117, v160, v162
  51cc: s_movk_i32 s44, 0x92
  51d0: s_mov_b32 s45, 0xc00000
  51d8: s_mov_b32 s46, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  51e0: v_mul_legacy_f32_e32 v110, v147, v110
  51e4: s_mov_b32 s47, 0
  51e8: v_fma_f32 v116, v116, v125, v163
  51f0: v_fma_f32 v112, -v112, v125, v162
  51f8: s_waitcnt lgkmcnt(0)
  51fc: image_sample_l v[142:144], [v116,v112,v110], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
  5208: image_sample_l v[139:141], [v122,v117,v109], s[16:23], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
  5214: s_nop 0
L_5218:
  5218: s_mov_b32 exec_lo, s24
  521c: s_nop 0
L_5220:
  5220: v_mov_b32_e32 v117, v107
  5224: v_mov_b32_e32 v122, v108
  5228: v_mov_b32_e32 v116, v105
  522c: s_nop 0
L_5230:
  5230: v_nop
  5234: s_load_dwordx4 s[16:19], s[8:9], 0x3c0
  523c: s_and_b32 s20, s7, 0x1ff
  5244: s_lshr_b32 s6, s33, 9
  5248: s_lshl_b32 s20, s20, 4
  524c: v_cvt_f32_ubyte0_e32 v107, s6
  5250: s_waitcnt vmcnt(1)
  5254: v_add_f32_e32 v108, -1.0, v142
  5258: v_add_f32_e32 v112, -1.0, v143
  525c: v_add_f32_e32 v128, -1.0, v144
  5260: s_lshl_b32 s6, s30, 5
  5264: v_mul_legacy_f32_e32 v107, 0x3b808081, v107          ; 0x3b808081=0.003921569f
  526c: s_and_b32 s6, 0x7fe0, s6
  5274: s_andn2_b32 vcc_lo, exec_lo, s73
  5278: v_cvt_f32_f16_e32 v126, s6
  527c: v_fma_f32 v108, v107, v108, 1.0
  5284: v_fma_f32 v125, v107, v112, 1.0
  528c: v_fma_f32 v107, v107, v128, 1.0
  5294: s_waitcnt lgkmcnt(0)
  5298: s_buffer_load_dwordx4 s[16:19], s[16:19], s20
  52a0: s_waitcnt lgkmcnt(0)
  52a4: v_mul_legacy_f32_e64 v109, s16, s19
  52ac: v_mul_legacy_f32_e64 v110, s17, s19
  52b4: v_mul_legacy_f32_e64 v127, s18, s19
  52bc: s_cbranch_vccnz 52                                   ; -> L_5390
  52c0: s_and_b32 s6, s28, 0xffffff
  52c8: s_cmp_eq_u32 s6, 0
  52cc: s_cbranch_scc1 22                                    ; -> L_5328
  52d0: v_cvt_f32_ubyte0_e32 v112, s6
  52d4: v_cvt_f32_ubyte1_e32 v128, s6
  52d8: v_cvt_f32_ubyte2_e32 v129, s6
  52dc: s_waitcnt vmcnt(0)
  52e0: v_sub_f32_e32 v132, 1.0, v136
  52e4: v_mul_legacy_f32_e32 v112, 0x3b808081, v112          ; 0x3b808081=0.003921569f
  52ec: v_mul_legacy_f32_e32 v128, 0x3b808081, v128          ; 0x3b808081=0.003921569f
  52f4: v_mul_legacy_f32_e32 v129, 0x3b808081, v129          ; 0x3b808081=0.003921569f
  52fc: v_add_f32_e64 v112, v112, v132 clamp
  5304: v_add_f32_e64 v128, v128, v132 clamp
  530c: v_add_f32_e64 v129, v129, v132 clamp
  5314: v_mul_legacy_f32_e32 v112, v112, v135
  5318: v_mul_legacy_f32_e32 v136, v128, v135
  531c: v_mul_legacy_f32_e32 v137, v129, v135
  5320: v_mov_b32_e32 v135, v112
  5324: s_nop 0
L_5328:
  5328: s_load_dwordx4 s[20:23], s[8:9], 0x360
  5330: s_addk_i32 s59, 0x64
  5334: v_cvt_f32_f16_e32 v112, s25
  5338: s_waitcnt vmcnt(0)
  533c: v_sub_f32_e32 v128, 1.0, v135
  5340: v_sub_f32_e32 v129, 1.0, v136
  5344: v_sub_f32_e32 v132, 1.0, v137
  5348: v_mul_legacy_f32_e32 v126, 0x3eaaaaab, v126          ; 0x3eaaaaab=0.3333333f
  5350: s_waitcnt lgkmcnt(0)
  5354: s_buffer_load_dword s6, s[20:23], s59
  535c: s_waitcnt lgkmcnt(0)
  5360: v_fma_f32 v112, v112, v104, s6 clamp
  5368: v_fmac_f32_e32 v135, v112, v128
  536c: v_fmac_f32_e32 v136, v112, v129
  5370: v_fmac_f32_e32 v137, v112, v132
  5374: v_mul_legacy_f32_e32 v109, v109, v135
  5378: v_add_f32_e32 v112, v135, v136
  537c: v_mul_legacy_f32_e32 v110, v110, v136
  5380: v_mul_legacy_f32_e32 v127, v127, v137
  5384: v_add_f32_e32 v112, v112, v137
  5388: v_mul_legacy_f32_e32 v126, v126, v112
  538c: s_nop 0
L_5390:
  5390: v_mov_b32_e32 v128, 1.0
  5394: s_lshr_b32 s6, s48, 18
  5398: s_and_b32 s16, s48, 0x40000
  53a0: s_and_b32 s6, 1, s6
  53a4: v_mov_b32_e32 v129, v128
  53a8: v_mov_b32_e32 v112, v128
  53ac: s_cmp_eq_u32 s6, 1
  53b0: s_cselect_b32 s6, exec_lo, 0
  53b4: s_cmp_eq_u32 s16, 0
  53b8: s_cbranch_scc1 13                                    ; -> L_53f0
  53bc: s_nop 0
  53c0: v_mul_legacy_f32_e32 v112, 0xbfb8aa3b, v33           ; 0xbfb8aa3b=-1.442695f
  53c8: v_mul_legacy_f32_e32 v128, 0xbfb8aa3b, v34           ; 0xbfb8aa3b=-1.442695f
  53d0: v_mul_legacy_f32_e32 v129, 0xbfb8aa3b, v35           ; 0xbfb8aa3b=-1.442695f
  53d8: v_mul_legacy_f32_e32 v112, v112, v106
  53dc: v_mul_legacy_f32_e32 v128, v128, v106
  53e0: v_mul_legacy_f32_e32 v106, v129, v106
  53e4: v_exp_f32_e32 v129, v112
  53e8: v_exp_f32_e32 v112, v128
  53ec: v_exp_f32_e32 v128, v106
L_53f0:
  53f0: s_andn2_b32 vcc_lo, exec_lo, s6
  53f4: s_cbranch_vccnz 8                                    ; -> L_5418
  53f8: v_max_f32_e64 v105, -v105, 0
  5400: v_mul_legacy_f32_e32 v106, v105, v105
  5404: v_mul_legacy_f32_e32 v105, v106, v105
  5408: v_mul_legacy_f32_e32 v129, v105, v129
  540c: v_mul_legacy_f32_e32 v112, v105, v112
  5410: v_mul_legacy_f32_e32 v128, v105, v128
  5414: s_nop 0
L_5418:
  5418: v_sub_f32_e32 v105, v122, v38
  541c: v_sub_f32_e32 v132, v121, v38
  5420: v_sub_f32_e32 v134, v117, v40
  5424: s_waitcnt vmcnt(0)
  5428: v_sub_f32_e32 v136, v131, v38
  542c: v_sub_f32_e32 v106, v115, v40
  5430: v_mul_legacy_f32_e32 v135, v105, v105
  5434: v_mul_legacy_f32_e32 v137, v132, v132
  5438: v_sub_f32_e32 v146, v116, v39
  543c: v_sub_f32_e32 v133, v120, v39
  5440: v_sub_f32_e32 v142, v130, v40
  5444: v_fmac_f32_e32 v135, v134, v134
  5448: v_mul_legacy_f32_e32 v138, v136, v136
  544c: v_fmac_f32_e32 v137, v106, v106
  5450: v_mul_legacy_f32_e32 v109, v129, v109
  5454: v_sub_f32_e32 v129, v123, v39
  5458: v_fmac_f32_e32 v135, v146, v146
  545c: v_fmac_f32_e32 v138, v142, v142
  5460: v_fmac_f32_e32 v137, v133, v133
  5464: v_mul_legacy_f32_e64 v143, -v38, v111
  546c: v_mul_legacy_f32_e32 v111, v128, v127
  5470: v_rsq_f32_e32 v135, v135
  5474: v_fmac_f32_e32 v138, v129, v129
  5478: v_mul_legacy_f32_e32 v145, v10, v122
  547c: v_fmac_f32_e64 v143, -v40, v114
  5484: v_mul_legacy_f32_e32 v128, v29, v121
  5488: v_rsq_f32_e32 v147, v137
  548c: v_mul_legacy_f32_e32 v110, v112, v110
  5490: v_fmac_f32_e32 v145, v9, v117
  5494: v_mul_legacy_f32_e32 v112, v10, v121
  5498: s_lshr_b32 s6, s30, 16
  549c: v_rsq_f32_e32 v127, v138
  54a0: v_mul_legacy_f32_e32 v105, v135, v105
  54a4: v_mul_legacy_f32_e32 v114, v135, v146
  54a8: v_fmac_f32_e64 v145, v8, v116 clamp
  54b0: v_fmac_f32_e32 v112, v9, v115
  54b4: v_mul_legacy_f32_e32 v138, v147, v106
  54b8: v_mul_legacy_f32_e32 v144, v122, v105
  54bc: v_mul_legacy_f32_e32 v106, v135, v134
  54c0: v_mul_legacy_f32_e32 v137, v147, v132
  54c4: v_mul_legacy_f32_e32 v105, v147, v133
  54c8: v_mul_legacy_f32_e32 v122, v127, v142
  54cc: v_fmac_f32_e32 v128, v28, v115
  54d0: v_fmac_f32_e32 v144, v117, v106
  54d4: v_mul_legacy_f32_e32 v142, v10, v137
  54d8: v_mul_legacy_f32_e32 v117, v121, v137
  54dc: v_mul_legacy_f32_e32 v106, v127, v136
  54e0: v_mul_legacy_f32_e32 v127, v127, v129
  54e4: v_fmac_f32_e64 v144, v116, v114 clamp
  54ec: v_fmac_f32_e32 v142, v9, v138
  54f0: v_fmac_f32_e32 v117, v115, v138
  54f4: v_mul_legacy_f32_e32 v114, v131, v106
  54f8: v_mul_legacy_f32_e64 v116, -v38, v121
  5500: v_mul_legacy_f32_e32 v129, v44, v121
  5504: v_fmac_f32_e64 v142, v8, v105 clamp
  550c: v_fmac_f32_e64 v117, v120, v105 clamp
  5514: v_cvt_f32_f16_e32 v105, s6
  5518: v_fmac_f32_e64 v116, -v40, v115
  5520: v_fmac_f32_e32 v129, v43, v115
  5524: v_fmac_f32_e32 v114, v130, v122
  5528: v_fmac_f32_e64 v143, -v39, v113
  5530: v_mul_legacy_f32_e32 v118, v105, v118
  5534: v_fmac_f32_e64 v112, v8, v120 clamp
  553c: v_fmac_f32_e64 v116, v120, -v39 clamp
  5544: v_fmac_f32_e32 v128, v27, v120
  5548: v_fmac_f32_e32 v129, v46, v120
  554c: v_max_f32_e64 v113, v123, v123 clamp
  5554: v_fmac_f32_e64 v114, v123, v127 clamp
  555c: v_max_f32_e64 v115, v127, v127 clamp
  5564: v_and_b32_e32 v106, 0x1000, v31
  556c: v_mov_b32_e32 v105, 0
  5570: s_mov_b32 s6, exec_lo
  5574: v_cmpx_eq_u32_e32 0x21000, v106
  557c: s_cbranch_execz 68                                   ; -> L_5690
  5580: v_mov_b32_e32 v105, -1
  5584: s_bfe_u32 s7, s7, 0x90009
  558c: s_cmpk_eq_i32 s7, 0x1ff
  5590: s_cbranch_scc1 15                                    ; -> L_55d0
  5594: s_nop 0
  5598: s_load_dwordx4 s[20:23], s[8:9], null
  55a0: s_mul_i32 s30, s7, 0x88
  55a8: s_waitcnt lgkmcnt(0)
  55ac: s_buffer_load_dword s7, s[20:23], s30
  55b4: s_waitcnt lgkmcnt(0)
  55b8: s_bfe_u32 s7, s7, 0x10005
  55c0: s_cmp_lg_u32 s7, 0
  55c4: s_cselect_b32 s7, -1, 0
  55c8: v_mov_b32_e32 v105, s7
  55cc: s_nop 0
L_55d0:
  55d0: v_cmp_eq_u32_e32 vcc_lo, -1, v105
  55d4: s_andn2_b32 vcc_lo, exec_lo, vcc_lo
  55d8: s_cbranch_vccnz 7                                    ; -> L_55f8
  55dc: s_nop 0
  55e0: s_load_dwordx4 s[20:23], s[8:9], 0x300
  55e8: s_waitcnt lgkmcnt(0)
  55ec: s_buffer_load_dword s16, s[20:23], 0x660
  55f4: s_branch 6                                           ; -> L_5610
L_55f8:
  55f8: s_load_dwordx4 s[20:23], s[8:9], 0x300
  5600: s_waitcnt lgkmcnt(0)
  5604: s_buffer_load_dword s16, s[20:23], 0x65c
  560c: s_nop 0
L_5610:
  5610: s_waitcnt lgkmcnt(0)
  5614: v_cmp_ge_f32_e64 s7, s16, 1.0
  561c: v_mov_b32_e32 v105, 0
  5620: s_and_b32 vcc_lo, exec_lo, s7
  5624: s_cbranch_vccnz 26                                   ; -> L_5690
  5628: s_load_dwordx4 s[20:23], s[8:9], 0x300
  5630: s_waitcnt lgkmcnt(0)
  5634: s_buffer_load_dword s7, s[20:23], 0x664
  563c: s_waitcnt lgkmcnt(0)
  5640: v_max_f32_e64 v105, 0x38d1b717, s7                   ; 0x38d1b717=0.0001f
  564c: v_sub_f32_e32 v105, s16, v105
  5650: v_max_f32_e64 v105, v105, v105 clamp
  5658: v_sub_f32_e32 v106, s16, v105
  565c: v_fma_f32 v104, v104, v164, -v105
  5664: v_rcp_f32_e32 v106, v106
  5668: v_readfirstlane_b32 s7, v106
  566c: s_and_b32 s16, s7, 0x7fffffff
  5674: v_cmp_class_f32_e64 vcc_lo, s7, 0x204
  5680: v_mov_b32_e32 v106, s16
  5684: v_cndmask_b32_e32 v106, s7, v106, vcc_lo
  5688: v_mul_legacy_f32_e64 v105, v106, v104 clamp
L_5690:
  5690: s_mov_b32 exec_lo, s6
  5694: v_cmp_ne_u32_e32 vcc_lo, 0, v37
  5698: v_cmp_gt_f32_e64 s6, 1.0, v105
  56a0: v_mov_b32_e32 v106, 0
  56a4: s_and_b32 s6, vcc_lo, s6
  56a8: s_and_saveexec_b32 s16, s6
  56ac: s_cbranch_execz 64                                   ; -> L_57b0
  56b0: s_load_dwordx4 s[20:23], s[8:9], 0x300
  56b8: s_load_dwordx4 s[28:31], s[12:13], 0x80
  56c0: s_load_dwordx4 s[32:35], s[12:13], 0x180
  56c8: s_waitcnt lgkmcnt(0)
  56cc: s_buffer_load_dword s17, s[32:35], 84
  56d4: s_buffer_load_dword s18, s[28:31], 72
  56dc: s_buffer_load_dwordx2 s[6:7], s[20:23], 0x668
  56e4: s_waitcnt lgkmcnt(0)
  56e8: v_mul_legacy_f32_e64 v104, s17, s18
  56f0: v_add_f32_e64 v106, s7, s6
  56f8: s_mov_b32 s17, exec_lo
  56fc: v_rcp_f32_e32 v104, v104
  5700: v_mul_legacy_f32_e32 v104, v7, v104
  5704: v_cmpx_gt_f32_e32 v106, v104
  5708: s_cbranch_execz 15                                   ; -> L_5748
  570c: s_nop 0
  5710: v_rcp_f32_e64 v120, -s7
  5718: v_subrev_f32_e32 v104, v106, v104
  571c: v_readfirstlane_b32 s6, v120
  5720: s_and_b32 s7, s6, 0x7fffffff
  5728: v_cmp_class_f32_e64 vcc_lo, s6, 0x204
  5734: v_mov_b32_e32 v120, s7
  5738: v_cndmask_b32_e32 v120, s6, v120, vcc_lo
  573c: v_mul_legacy_f32_e64 v106, v120, v104 clamp
  5744: s_nop 0
L_5748:
  5748: s_andn2_b32 exec_lo, s17, exec_lo
  574c: s_cbranch_execz 24                                   ; -> L_57b0
  5750: s_load_dwordx4 s[20:23], s[8:9], 0x300
  5758: v_mov_b32_e32 v106, 0
  575c: s_waitcnt lgkmcnt(0)
  5760: s_buffer_load_dwordx2 s[6:7], s[20:23], 0x670
  5768: s_waitcnt lgkmcnt(0)
  576c: v_sub_f32_e64 v120, s6, s7
  5774: s_mov_b32 s6, exec_lo
  5778: v_cmpx_lt_f32_e32 v120, v104
  577c: s_cbranch_execz 12                                   ; -> L_57b0
  5780: v_rcp_f32_e32 v106, s7
  5784: v_subrev_f32_e32 v104, v120, v104
  5788: v_readfirstlane_b32 s7, v106
  578c: s_and_b32 s18, s7, 0x7fffffff
  5794: v_cmp_class_f32_e64 vcc_lo, s7, 0x204
  57a0: v_mov_b32_e32 v106, s18
  57a4: v_cndmask_b32_e32 v106, s7, v106, vcc_lo
  57a8: v_mul_legacy_f32_e64 v106, v106, v104 clamp
L_57b0:
  57b0: s_mov_b32 exec_lo, s16
  57b4: s_bfe_u32 s6, s27, 0x80010
  57bc: v_max_f32_e32 v133, v105, v106
  57c0: v_cvt_f32_ubyte0_e32 v104, s6
  57c4: v_mul_legacy_f32_e32 v105, 0x3b808081, v119          ; 0x3b808081=0.003921569f
  57cc: s_andn2_b32 vcc_lo, exec_lo, s61
  57d0: v_mul_legacy_f32_e32 v120, v104, v105
  57d4: v_mul_legacy_f32_e32 v104, s19, v99
  57d8: v_mul_legacy_f32_e32 v119, v104, v126
  57dc: s_cbranch_vccnz 38                                   ; -> L_5878
  57e0: v_cndmask_b32_e64 v104, v102, v103, s5
  57e8: v_sub_f32_e32 v105, 1.0, v140
  57ec: v_sub_f32_e32 v106, 1.0, v141
  57f0: v_mul_legacy_f32_e32 v121, v109, v108
  57f4: v_mul_legacy_f32_e32 v123, v111, v107
  57f8: v_sub_f32_e32 v102, v104, v102
  57fc: v_sub_f32_e32 v103, v104, v103
  5800: v_sub_f32_e32 v104, 1.0, v139
  5804: v_mul_legacy_f32_e32 v122, v110, v125
  5808: v_add_f32_e64 v102, 0xbdcccccd, |v102|               ; 0xbdcccccd=-0.1f
  5814: v_add_f32_e64 v103, 0xbdcccccd, |v103|               ; 0xbdcccccd=-0.1f
  5820: v_mul_legacy_f32_e64 v102, 0x41200000, v102 clamp    ; 0x41200000=10f
  582c: v_mul_legacy_f32_e64 v103, 0x41200000, v103 clamp    ; 0x41200000=10f
  5838: v_fma_f32 v107, v102, v104, v139
  5840: v_fma_f32 v108, v102, v105, v140
  5848: v_fma_f32 v102, v102, v106, v141
  5850: v_fmac_f32_e32 v139, v103, v104
  5854: v_fmac_f32_e32 v140, v103, v105
  5858: v_fmac_f32_e32 v141, v103, v106
  585c: v_mul_legacy_f32_e32 v130, v107, v109
  5860: v_mul_legacy_f32_e32 v131, v108, v110
  5864: v_mul_legacy_f32_e32 v132, v102, v111
  5868: v_mul_legacy_f32_e32 v109, v139, v109
  586c: v_mul_legacy_f32_e32 v110, v140, v110
  5870: v_mul_legacy_f32_e32 v111, v141, v111
  5874: s_branch 6                                           ; -> L_5890
L_5878:
  5878: v_mov_b32_e32 v132, v111
  587c: v_mov_b32_e32 v131, v110
  5880: v_mov_b32_e32 v130, v109
  5884: v_mov_b32_e32 v123, v111
  5888: v_mov_b32_e32 v122, v110
  588c: v_mov_b32_e32 v121, v109
L_5890:
  5890: v_mul_legacy_f32_e32 v102, 0x3f372474, v131          ; 0x3f372474=0.7154f
  5898: v_mul_legacy_f32_e32 v103, 0x3f372474, v110          ; 0x3f372474=0.7154f
  58a0: v_fmac_f32_e32 v102, 0x3e59999a, v130                ; 0x3e59999a=0.2125f
  58a8: v_fmac_f32_e32 v103, 0x3e59999a, v109                ; 0x3e59999a=0.2125f
  58b0: v_fmac_f32_e32 v102, 0x3d93a92a, v132                ; 0x3d93a92a=0.0721f
  58b8: v_fmac_f32_e32 v103, 0x3d93a92a, v111                ; 0x3d93a92a=0.0721f
  58c0: v_sub_f32_e32 v104, v102, v130
  58c4: v_sub_f32_e32 v105, v102, v131
  58c8: v_sub_f32_e32 v102, v102, v132
  58cc: v_sub_f32_e32 v106, v103, v109
  58d0: v_sub_f32_e32 v107, v103, v110
  58d4: v_sub_f32_e32 v103, v103, v111
  58d8: v_fmac_f32_e32 v130, v104, v57
  58dc: v_fmac_f32_e32 v131, v105, v57
  58e0: v_fmac_f32_e32 v132, v102, v57
  58e4: v_fmac_f32_e32 v109, v106, v57
  58e8: v_fmac_f32_e32 v110, v107, v57
  58ec: v_fmac_f32_e32 v111, v103, v57
L_58f0:
  58f0: s_mov_b32 exec_lo, s58
  58f4: s_and_saveexec_b32 s5, s50
  58f8: v_mov_b32_dpp v102, v124 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5900: v_add_f32_e32 v102, v102, v124
  5904: v_mov_b32_dpp v103, v102 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  590c: v_add_f32_e32 v124, v102, v103
  5910: s_mov_b32 exec_lo, s5
  5914: s_mov_b32 s6, exec_lo
  5918: v_cmpx_lt_f32_e32 0, v124
  591c: s_cbranch_execz 0x65a                                ; -> L_7288
  5920: v_sub_f32_e32 v105, 1.0, v30
  5924: v_sub_f32_e32 v102, 1.0, v145
  5928: v_mul_legacy_f32_e32 v107, v144, v144
  592c: v_cmp_eq_f32_e32 vcc_lo, 0, v55
  5930: s_mov_b32 s5, 0x3ea2f983                             ; 0x3ea2f983=0.3183099f
  5938: v_mul_legacy_f32_e32 v106, v105, v105
  593c: v_mul_legacy_f32_e32 v103, v102, v102
  5940: v_mul_legacy_f32_e32 v106, v106, v106
  5944: v_mul_legacy_f32_e32 v103, v103, v103
  5948: v_mul_legacy_f32_e32 v105, v106, v105
  594c: v_add_f32_e32 v106, v98, v98
  5950: v_mul_legacy_f32_e32 v104, v103, v102
  5954: v_fma_f32 v102, v103, v102, v105
  595c: v_fma_f32 v103, v107, v106, -1.0
  5964: v_mul_legacy_f32_e32 v108, v107, v106
  5968: v_mov_b32_e32 v106, v52
  596c: v_mul_legacy_f32_e32 v103, v103, v105
  5970: v_fmac_f32_e32 v102, v103, v104
  5974: v_fma_f32 v103, v98, 0.5, -1.0
  597c: v_cndmask_b32_e32 v103, -0.5, v103, vcc_lo
  5980: v_cmp_lt_f32_e32 vcc_lo, 0, v55
  5984: v_fma_f32 v104, v104, v103, 1.0
  598c: v_fma_f32 v103, v103, v105, 1.0
  5994: v_mov_b32_e32 v105, v51
  5998: v_mul_legacy_f32_e32 v107, v104, v103
  599c: v_fma_f32 v103, 0xbddc2d7d, v98, s5                  ; 0xbddc2d7d=-0.1075086f
  59a8: v_mov_b32_e32 v104, v50
  59ac: s_xor_b32 s5, s2, -1
  59b0: v_fma_f32 v102, v102, v108, v107
  59b8: s_and_b32 s5, vcc_lo, s5
  59bc: v_mul_legacy_f32_e32 v103, v103, v102
  59c0: v_mov_b32_e32 v102, 0
  59c4: s_and_saveexec_b32 s5, s5
  59c8: s_cbranch_execz 27                                   ; -> L_5a38
  59cc: s_nop 0
  59d0: v_fma_f32 v102, v54, v54, 1.0
  59d8: v_add_f32_e32 v104, v54, v54
  59dc: v_mul_legacy_f32_e32 v105, 0x3ea2f983, v55           ; 0x3ea2f983=0.3183099f
  59e4: v_mul_legacy_f32_e32 v103, v103, v53
  59e8: v_fmac_f32_e32 v102, v104, v143
  59ec: v_fma_f32 v104, 0xbf6ba0d0, v54, 1.0                 ; 0xbf6ba0d0=-0.9204226f
  59f8: v_log_f32_e32 v102, v102
  59fc: v_mul_legacy_f32_e32 v104, v105, v104
  5a00: v_fma_f32 v105, -v54, v54, 1.0
  5a08: v_mul_legacy_f32_e32 v106, v104, v107
  5a0c: v_mul_legacy_f32_e32 v104, v53, v50
  5a10: v_mul_legacy_f32_e32 v102, 0x3fc00000, v102          ; 0x3fc00000=1.5f
  5a18: v_exp_f32_e32 v102, v102
  5a1c: v_rcp_f32_e32 v102, v102
  5a20: v_fma_f32 v102, v105, v102, 2.0
  5a28: v_mul_legacy_f32_e32 v105, v53, v51
  5a2c: v_mul_legacy_f32_e32 v102, v106, v102
  5a30: v_mul_legacy_f32_e32 v106, v53, v52
  5a34: s_nop 0
L_5a38:
  5a38: s_mov_b32 exec_lo, s5
  5a3c: v_mul_legacy_f32_e32 v107, v98, v98
  5a40: v_fma_f32 v108, -v98, v98, 1.0
  5a48: v_mul_legacy_f32_e32 v124, v112, v112
  5a4c: v_mul_legacy_f32_e32 v125, v142, v98
  5a50: v_fma_f32 v126, -v142, v142, 1.0
  5a58: v_mul_legacy_f32_e32 v100, v112, v100
  5a5c: s_mov_b32 s7, exec_lo
  5a60: v_fma_f32 v108, v124, v108, v107
  5a68: v_fmac_f32_e32 v126, v125, v125
  5a6c: v_lshrrev_b32_e32 v125, 14, v31
  5a70: v_sqrt_f32_e32 v108, v108
  5a74: v_rcp_f32_e32 v124, v126
  5a78: v_lshrrev_b32_e32 v126, 13, v31
  5a7c: v_fmac_f32_e32 v100, v108, v30
  5a80: v_or_b32_e32 v108, v125, v126
  5a84: v_mul_legacy_f32_e32 v124, v98, v124
  5a88: v_rcp_f32_e64 v100, v100 div:2
  5a90: v_and_b32_e32 v125, 1, v108
  5a94: v_mul_legacy_f32_e32 v108, v124, v124
  5a98: v_cmpx_eq_u32_e32 0, v125
  5a9c: s_cbranch_execz 0x33a                                ; -> L_6788
  5aa0: v_cmp_ne_u32_e32 vcc_lo, 0, v37
  5aa4: v_cmp_eq_u32_e64 s5, 1, v72
  5aac: v_mul_f32_e32 v108, 0x3ea2f983, v108                 ; 0x3ea2f983=0.3183099f
  5ab4: s_and_b32 s5, vcc_lo, s5
  5ab8: s_and_saveexec_b32 s5, s5
  5abc: s_cbranch_execz 0x2ec                                ; -> L_6670
  5ac0: v_cmp_gt_f32_e32 vcc_lo, 1.0, v133
  5ac4: s_mov_b32 s16, exec_lo
  5ac8: v_cndmask_b32_e64 v124, 0, 1, vcc_lo
  5ad0: v_mov_b32_dpp v124, v124 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5ad8: v_add_co_ci_u32_e32 v124, vcc_lo, 0, v124, vcc_lo
  5adc: v_mov_b32_dpp v125, v124 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5ae4: v_sub_nc_u32_e32 v125, 0, v125
  5ae8: v_cmpx_ne_u32_e32 v124, v125
  5aec: s_cbranch_execz 0x2e0                                ; -> L_6670
  5af0: v_rcp_f32_e32 v124, v107
  5af4: v_cmp_ne_u32_e32 vcc_lo, 0, v71
  5af8: s_xor_b32 s17, s1, -1
  5afc: v_min_f32_e32 v134, 0x3f7ff972, v98                  ; 0x3f7ff972=0.9999f
  5b04: s_and_b32 vcc_lo, vcc_lo, s17
  5b08: s_mov_b32 s17, exec_lo
  5b0c: v_cndmask_b32_e32 v127, 0, v108, vcc_lo
  5b10: v_cndmask_b32_e32 v126, 0, v134, vcc_lo
  5b14: v_mul_legacy_f32_e32 v124, v98, v124
  5b18: v_mul_legacy_f32_e32 v125, v124, v124
  5b1c: v_cndmask_b32_e64 v124, 0, 1.0, vcc_lo
  5b24: v_mul_legacy_f32_e32 v136, 0x3ea2f983, v125          ; 0x3ea2f983=0.3183099f
  5b2c: v_mov_b32_dpp v139, v124 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5b34: v_mov_b32_e32 v135, v124
  5b38: v_cndmask_b32_e32 v125, 0, v136, vcc_lo
  5b3c: v_cmpx_lg_f32_e32 0, v139
  5b40: v_mov_b32_dpp v135, v136 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5b48: v_mov_b32_dpp v139, v108 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5b50: v_mov_b32_dpp v140, v134 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5b58: v_add_f32_e32 v125, v135, v125
  5b5c: v_add_f32_e32 v127, v139, v127
  5b60: v_add_f32_e32 v126, v140, v126
  5b64: v_add_f32_e32 v135, 1.0, v124
  5b68: s_mov_b32 exec_lo, s17
  5b6c: v_mov_b32_dpp v139, v124 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5b74: s_mov_b32 s17, exec_lo
  5b78: v_cmpx_lg_f32_e32 0, v139
  5b7c: s_nop 0
  5b80: v_mov_b32_dpp v139, v136 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5b88: v_mov_b32_dpp v140, v108 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5b90: v_mov_b32_dpp v141, v134 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5b98: v_add_f32_e32 v135, 1.0, v135
  5b9c: v_add_f32_e32 v125, v139, v125
  5ba0: v_add_f32_e32 v127, v140, v127
  5ba4: v_add_f32_e32 v126, v141, v126
  5ba8: s_mov_b32 exec_lo, s17
  5bac: v_mov_b32_dpp v139, v124 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5bb4: s_mov_b32 s17, exec_lo
  5bb8: v_cmpx_lg_f32_e32 0, v139
  5bbc: s_nop 0
  5bc0: v_mov_b32_dpp v136, v136 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5bc8: v_mov_b32_dpp v139, v108 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5bd0: v_mov_b32_dpp v134, v134 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5bd8: v_add_f32_e32 v135, 1.0, v135
  5bdc: v_add_f32_e32 v125, v136, v125
  5be0: v_add_f32_e32 v127, v139, v127
  5be4: v_add_f32_e32 v126, v134, v126
  5be8: s_mov_b32 exec_lo, s17
  5bec: v_mov_b32_e32 v134, v108
  5bf0: s_mov_b32 s17, exec_lo
  5bf4: v_cmpx_lg_f32_e32 0, v135
  5bf8: s_cbranch_execz 0x299                                ; -> L_6660
  5bfc: s_nop 0
  5c00: v_rcp_f32_e32 v134, v135
  5c04: v_add_f32_e32 v136, -1.0, v63
  5c08: v_add_f32_e32 v140, -1.0, v65
  5c0c: s_mov_b32 s19, 0xc083c5
  5c14: s_mov_b32 s18, 0x3c6ef35f                            ; 0x3c6ef35f=0.01458439f
  5c1c: v_add_f32_e32 v141, -1.0, v68
  5c20: s_bfe_u32 s21, s19, 0x180000
  5c28: s_mul_i32 s20, s21, 0x7b
  5c30: s_mul_i32 s22, s21, 0x1c8
  5c38: v_mul_legacy_f32_e32 v135, v134, v126
  5c3c: v_mul_legacy_f32_e32 v125, v134, v125
  5c40: v_mul_legacy_f32_e32 v127, v134, v127
  5c44: s_add_u32 s21, 0x3c6ef35f, s20                       ; 0x3c6ef35f=0.01458439f
  5c4c: s_add_u32 s20, 0x3c6ef35f, s22                       ; 0x3c6ef35f=0.01458439f
  5c54: v_rcp_f32_e32 v126, v135
  5c58: v_rcp_f32_e32 v139, v125
  5c5c: v_fma_f32 v146, v126, |v138|, v61
  5c64: v_fma_f32 v148, v126, |v137|, v62
  5c6c: v_mul_legacy_f32_e64 v138, |v138|, v126
  5c74: v_mul_legacy_f32_e32 v127, v127, v139
  5c78: v_floor_f32_e32 v142, v148
  5c7c: v_fma_f32 v134, -v135, v127, 1.0
  5c84: v_mul_legacy_f32_e32 v127, v135, v127
  5c88: v_floor_f32_e32 v135, v146
  5c8c: v_fract_f32_e32 v146, v146
  5c90: v_log_f32_e32 v143, v134
  5c94: v_mul_legacy_f32_e32 v144, v127, v136
  5c98: v_cvt_u32_f32_e32 v135, v135
  5c9c: v_mul_legacy_f32_e32 v139, v127, v140
  5ca0: v_cvt_u32_f32_e32 v136, v142
  5ca4: v_mul_legacy_f32_e32 v127, v127, v141
  5ca8: v_mul_legacy_f32_e32 v141, v144, v134
  5cac: v_mad_u32_u24 v140, v135, s19, 0x61c88639            ; 0x61c88639=f16(-9.495e-05,740)
  5cb8: v_mad_u32_u24 v135, 0xc083c5, v135, s18
  5cc4: v_mad_u32_u24 v136, 0xc083c5, v136, s18
  5cd0: v_mul_legacy_f32_e32 v147, v143, v65
  5cd4: v_mul_legacy_f32_e32 v145, v143, v63
  5cd8: v_mad_u32_u24 v149, 0xc083c5, v140, s18
  5ce4: v_mul_legacy_f32_e32 v143, v143, v68
  5ce8: v_mul_legacy_f32_e32 v142, v139, v134
  5cec: v_mul_legacy_f32_e32 v134, v127, v134
  5cf0: v_exp_f32_e32 v150, v145
  5cf4: v_mad_u32_u24 v151, v136, v149, v135
  5cfc: v_mul_legacy_f32_e64 v140, |v137|, v126
  5d04: s_mov_b32 s18, exec_lo
  5d08: v_exp_f32_e32 v143, v143
  5d0c: v_lshrrev_b32_e32 v152, 12, v151
  5d10: v_mad_u32_u24 v137, v151, s21, v136
  5d18: v_mad_u32_u24 v136, v151, s20, v136
  5d20: v_exp_f32_e32 v147, v147
  5d24: v_xor_b32_e32 v152, v152, v151
  5d28: v_sub_f32_e32 v145, 1.0, v150
  5d2c: v_lshrrev_b32_e32 v156, 12, v136
  5d30: v_mul_legacy_f32_e64 v150, 0x41200000, v150 clamp    ; 0x41200000=10f
  5d3c: v_sqrt_f32_e32 v135, v134
  5d40: v_sub_f32_e32 v134, 1.0, v143
  5d44: v_mul_legacy_f32_e64 v154, 0x41200000, v143 clamp    ; 0x41200000=10f
  5d50: v_mad_u32_u24 v143, v151, v137, s21
  5d58: v_mad_u32_u24 v151, v151, v136, s20
  5d60: v_mul_legacy_f32_e64 v157, 0x41200000, v145 clamp    ; 0x41200000=10f
  5d6c: v_sqrt_f32_e32 v155, v141
  5d70: v_sub_f32_e32 v141, 1.0, v147
  5d74: v_mad_u32_u24 v159, v137, v143, v149
  5d7c: v_mad_u32_u24 v149, v136, v151, v149
  5d84: v_mul_legacy_f32_e64 v153, 0x41200000, v147 clamp    ; 0x41200000=10f
  5d90: v_lshrrev_b32_e32 v147, 12, v137
  5d94: v_xor_b32_e32 v156, v156, v136
  5d98: v_mul_legacy_f32_e64 v158, 0x41200000, v141 clamp    ; 0x41200000=10f
  5da4: v_lshrrev_b32_e32 v136, 12, v149
  5da8: v_lshrrev_b32_e32 v162, 12, v151
  5dac: v_xor_b32_e32 v137, v147, v137
  5db0: v_lshrrev_b32_e32 v147, 12, v159
  5db4: v_mul_legacy_f32_e32 v157, 0x3dcccccd, v157          ; 0x3dcccccd=0.1f
  5dbc: v_xor_b32_e32 v149, v136, v149
  5dc0: v_mul_legacy_f32_e64 v160, 0x41200000, v134 clamp    ; 0x41200000=10f
  5dcc: v_lshrrev_b32_e32 v161, 12, v143
  5dd0: v_xor_b32_e32 v159, v147, v159
  5dd4: v_mul_legacy_f32_e32 v147, v157, v150
  5dd8: v_mul_legacy_f32_e32 v158, 0x3dcccccd, v158          ; 0x3dcccccd=0.1f
  5de0: v_xor_b32_e32 v151, v162, v151
  5de4: v_mad_u32_u24 v150, v156, v149, v152
  5dec: v_mad_u32_u24 v163, v137, v159, v152
  5df4: v_xor_b32_e32 v161, v161, v143
  5df8: v_mul_legacy_f32_e32 v160, 0x3dcccccd, v160          ; 0x3dcccccd=0.1f
  5e00: v_mul_legacy_f32_e32 v143, v158, v153
  5e04: v_mad_u32_u24 v153, v150, v151, v156
  5e0c: v_and_b32_e32 v152, 0xffffff, v163
  5e14: v_mad_u32_u24 v137, v163, v161, v137
  5e1c: v_mul_legacy_f32_e32 v136, v160, v154
  5e20: v_and_b32_e32 v154, 0xffffff, v150
  5e28: v_mad_u32_u24 v150, v150, v153, v151
  5e30: v_and_b32_e32 v158, 0xffffff, v153
  5e38: v_mad_u32_u24 v156, v163, v137, v161
  5e40: v_and_b32_e32 v157, 0xffffff, v137
  5e48: v_cvt_f32_u32_e32 v152, v152
  5e4c: v_mad_u32_u24 v149, v153, v150, v149
  5e54: v_and_b32_e32 v150, 0xffffff, v150
  5e5c: v_mad_u32_u24 v137, v137, v156, v159
  5e64: v_cvt_f32_u32_e32 v160, v154
  5e68: v_and_b32_e32 v154, 0xffffff, v156
  5e70: v_and_b32_e32 v149, 0xffffff, v149
  5e78: v_cvt_f32_u32_e32 v156, v157
  5e7c: v_and_b32_e32 v137, 0xffffff, v137
  5e84: v_cvt_f32_u32_e32 v157, v158
  5e88: v_cvt_f32_u32_e32 v150, v150
  5e8c: v_cvt_f32_u32_e32 v149, v149
  5e90: v_cvt_f32_u32_e32 v153, v154
  5e94: v_mul_legacy_f32_e32 v151, 0x33800000, v152          ; 0x33800000=f16(0,0.23438)
  5e9c: v_cvt_f32_u32_e32 v137, v137
  5ea0: v_mul_legacy_f32_e32 v152, 0x33800000, v156          ; 0x33800000=f16(0,0.23438)
  5ea8: v_sqrt_f32_e32 v142, v142
  5eac: v_fma_f32 v156, 0x34000000, v160, -1.0               ; 0x34000000=1.192093e-07f
  5eb8: v_fma_f32 v158, 0x34000000, v150, -1.0               ; 0x34000000=1.192093e-07f
  5ec4: v_fma_f32 v159, 0x34000000, v149, -1.0               ; 0x34000000=1.192093e-07f
  5ed0: v_fma_f32 v157, 0x34000000, v157, -1.0               ; 0x34000000=1.192093e-07f
  5edc: v_mul_legacy_f32_e32 v154, 0x33800000, v137          ; 0x33800000=f16(0,0.23438)
  5ee4: v_fract_f32_e32 v137, v148
  5ee8: v_mul_legacy_f32_e32 v153, 0x33800000, v153          ; 0x33800000=f16(0,0.23438)
  5ef0: v_fma_f32 v150, v156, v155, v144
  5ef8: v_fma_f32 v148, v157, v155, v144
  5f00: v_fma_f32 v149, v158, v155, v144
  5f08: v_fmac_f32_e32 v144, v159, v155
  5f0c: v_cmpx_lt_f32_e32 0x33d6bf95, v147                   ; 0x33d6bf95=1e-07f
  5f14: s_cbranch_execz 16                                   ; -> L_5f58
  5f18: v_rcp_f32_e32 v155, v147
  5f1c: v_add_f32_e32 v145, v147, v145
  5f20: v_sub_f32_e32 v147, v151, v145
  5f24: v_sub_f32_e32 v151, v152, v145
  5f28: v_sub_f32_e32 v153, v153, v145
  5f2c: v_sub_f32_e32 v145, v154, v145
  5f30: v_mul_legacy_f32_e32 v155, -0.5, v155
  5f34: v_mul_legacy_f32_e64 v152, v155, v151 clamp
  5f3c: v_mul_legacy_f32_e64 v147, v155, v147 clamp
  5f44: v_mul_legacy_f32_e64 v151, v155, v153 clamp
  5f4c: v_mul_legacy_f32_e64 v145, v155, v145 clamp
  5f54: s_nop 0
L_5f58:
  5f58: s_andn2_b32 exec_lo, s18, exec_lo
  5f5c: s_nop 0
  5f60: v_cmp_lt_f32_e32 vcc_lo, v151, v145
  5f64: v_cndmask_b32_e64 v147, 0, 1.0, vcc_lo
  5f6c: v_cmp_lt_f32_e32 vcc_lo, v152, v145
  5f70: v_cndmask_b32_e64 v152, 0, 1.0, vcc_lo
  5f78: v_cmp_lt_f32_e32 vcc_lo, v153, v145
  5f7c: v_cndmask_b32_e64 v151, 0, 1.0, vcc_lo
  5f84: v_cmp_lt_f32_e32 vcc_lo, v154, v145
  5f88: v_cndmask_b32_e64 v145, 0, 1.0, vcc_lo
  5f90: s_mov_b32 exec_lo, s18
  5f94: v_add_f32_e32 v153, v138, v70
  5f98: v_floor_f32_e32 v148, v148
  5f9c: v_add_f32_e32 v154, v140, v67
  5fa0: v_floor_f32_e32 v150, v150
  5fa4: v_floor_f32_e32 v144, v144
  5fa8: v_floor_f32_e32 v155, v153
  5fac: v_med3_f32 v148, v148, 0, v63
  5fb4: v_floor_f32_e32 v156, v154
  5fb8: s_mov_b32 s18, 0xc083c5
  5fc0: v_floor_f32_e32 v149, v149
  5fc4: v_cvt_u32_f32_e32 v155, v155
  5fc8: v_med3_f32 v150, v150, 0, v63
  5fd0: v_med3_f32 v144, v144, 0, v63
  5fd8: v_add_f32_e32 v148, 1.0, v148
  5fdc: v_cvt_u32_f32_e32 v156, v156
  5fe0: v_mad_u32_u24 v157, v155, s18, 0x61c88639            ; 0x61c88639=f16(-9.495e-05,740)
  5fec: s_mov_b32 s18, 0x3c6ef35f                            ; 0x3c6ef35f=0.01458439f
  5ff4: v_med3_f32 v149, v149, 0, v63
  5ffc: v_add_f32_e32 v144, 1.0, v144
  6000: v_mul_legacy_f32_e32 v148, v148, v152
  6004: v_mad_u32_u24 v155, 0xc083c5, v155, s18
  6010: v_mad_u32_u24 v156, 0xc083c5, v156, s18
  601c: v_mad_u32_u24 v157, 0xc083c5, v157, s18
  6028: v_add_f32_e32 v150, 1.0, v150
  602c: v_fma_f32 v144, v144, v145, -v148
  6034: v_add_f32_e32 v149, 1.0, v149
  6038: s_mov_b32 s18, exec_lo
  603c: v_mad_u32_u24 v152, v156, v157, v155
  6044: v_mul_legacy_f32_e32 v145, v150, v147
  6048: v_fmac_f32_e32 v148, v144, v146
  604c: v_mad_u32_u24 v155, v152, s21, v156
  6054: v_fma_f32 v144, v149, v151, -v145
  605c: v_mad_u32_u24 v149, v152, s20, v156
  6064: v_fmac_f32_e64 v148, -v150, v147
  606c: v_lshrrev_b32_e32 v150, 12, v152
  6070: v_mad_u32_u24 v151, v152, v155, s21
  6078: v_fmac_f32_e32 v145, v144, v146
  607c: v_mad_u32_u24 v147, v152, v149, s20
  6084: v_fmac_f32_e64 v148, -v144, v146
  608c: v_lshrrev_b32_e32 v144, 12, v155
  6090: v_mad_u32_u24 v156, v155, v151, v157
  6098: v_xor_b32_e32 v150, v150, v152
  609c: v_mad_u32_u24 v146, v149, v147, v157
  60a4: v_lshrrev_b32_e32 v157, 12, v149
  60a8: v_xor_b32_e32 v155, v144, v155
  60ac: v_lshrrev_b32_e32 v152, 12, v156
  60b0: v_lshrrev_b32_e32 v144, 12, v147
  60b4: v_lshrrev_b32_e32 v159, 12, v146
  60b8: v_xor_b32_e32 v149, v157, v149
  60bc: v_lshrrev_b32_e32 v158, 12, v151
  60c0: v_xor_b32_e32 v152, v152, v156
  60c4: v_fmac_f32_e32 v145, v148, v137
  60c8: v_xor_b32_e32 v146, v159, v146
  60cc: v_xor_b32_e32 v147, v144, v147
  60d0: v_xor_b32_e32 v151, v158, v151
  60d4: v_mad_u32_u24 v156, v155, v152, v150
  60dc: v_mul_legacy_f32_e32 v137, v145, v60
  60e0: v_mad_u32_u24 v148, v149, v146, v150
  60e8: v_fract_f32_e32 v144, v153
  60ec: v_and_b32_e32 v145, 0xffffff, v156
  60f4: v_mad_u32_u24 v150, v156, v151, v155
  60fc: v_mad_u32_u24 v153, v148, v147, v149
  6104: v_and_b32_e32 v149, 0xffffff, v148
  610c: v_cvt_f32_u32_e32 v145, v145
  6110: v_mad_u32_u24 v151, v156, v150, v151
  6118: v_mad_u32_u24 v147, v148, v153, v147
  6120: v_cvt_f32_u32_e32 v156, v149
  6124: v_and_b32_e32 v155, 0xffffff, v150
  612c: v_mul_legacy_f32_e32 v149, 0x33800000, v145          ; 0x33800000=f16(0,0.23438)
  6134: v_mad_u32_u24 v150, v150, v151, v152
  613c: v_mad_u32_u24 v145, v153, v147, v146
  6144: v_and_b32_e32 v146, 0xffffff, v147
  614c: v_and_b32_e32 v148, 0xffffff, v153
  6154: v_and_b32_e32 v151, 0xffffff, v151
  615c: v_cvt_f32_u32_e32 v152, v155
  6160: v_and_b32_e32 v145, 0xffffff, v145
  6168: v_cvt_f32_u32_e32 v146, v146
  616c: v_cvt_f32_u32_e32 v147, v148
  6170: v_and_b32_e32 v148, 0xffffff, v150
  6178: v_cvt_f32_u32_e32 v150, v151
  617c: v_cvt_f32_u32_e32 v145, v145
  6180: v_fma_f32 v153, 0x34000000, v156, -1.0               ; 0x34000000=1.192093e-07f
  618c: v_fma_f32 v147, 0x34000000, v147, -1.0               ; 0x34000000=1.192093e-07f
  6198: v_fma_f32 v155, 0x34000000, v146, -1.0               ; 0x34000000=1.192093e-07f
  61a4: v_cvt_f32_u32_e32 v148, v148
  61a8: v_fma_f32 v156, 0x34000000, v145, -1.0               ; 0x34000000=1.192093e-07f
  61b4: v_mul_legacy_f32_e32 v151, 0x33800000, v152          ; 0x33800000=f16(0,0.23438)
  61bc: v_mul_legacy_f32_e32 v152, 0x33800000, v150          ; 0x33800000=f16(0,0.23438)
  61c4: v_fma_f32 v146, v147, v142, v139
  61cc: v_mul_legacy_f32_e32 v150, 0x33800000, v148          ; 0x33800000=f16(0,0.23438)
  61d4: v_fract_f32_e32 v145, v154
  61d8: v_fma_f32 v148, v153, v142, v139
  61e0: v_fma_f32 v147, v155, v142, v139
  61e8: v_fmac_f32_e32 v139, v156, v142
  61ec: v_cmpx_lt_f32_e32 0x33d6bf95, v143                   ; 0x33d6bf95=1e-07f
  61f4: s_cbranch_execz 16                                   ; -> L_6238
  61f8: v_rcp_f32_e32 v142, v143
  61fc: v_add_f32_e32 v141, v143, v141
  6200: v_sub_f32_e32 v143, v149, v141
  6204: v_sub_f32_e32 v149, v151, v141
  6208: v_sub_f32_e32 v151, v152, v141
  620c: v_sub_f32_e32 v141, v150, v141
  6210: v_mul_legacy_f32_e32 v153, -0.5, v142
  6214: v_mul_legacy_f32_e64 v142, v153, v143 clamp
  621c: v_mul_legacy_f32_e64 v149, v153, v149 clamp
  6224: v_mul_legacy_f32_e64 v143, v153, v151 clamp
  622c: v_mul_legacy_f32_e64 v141, v153, v141 clamp
  6234: s_nop 0
L_6238:
  6238: s_andn2_b32 exec_lo, s18, exec_lo
  623c: s_nop 0
  6240: v_cmp_lt_f32_e32 vcc_lo, v149, v141
  6244: v_cndmask_b32_e64 v142, 0, 1.0, vcc_lo
  624c: v_cmp_lt_f32_e32 vcc_lo, v151, v141
  6250: v_cndmask_b32_e64 v149, 0, 1.0, vcc_lo
  6258: v_cmp_lt_f32_e32 vcc_lo, v152, v141
  625c: v_cndmask_b32_e64 v143, 0, 1.0, vcc_lo
  6264: v_cmp_lt_f32_e32 vcc_lo, v150, v141
  6268: v_cndmask_b32_e64 v141, 0, 1.0, vcc_lo
  6270: s_mov_b32 exec_lo, s18
  6274: v_add_f32_e32 v138, v138, v59
  6278: v_floor_f32_e32 v146, v146
  627c: v_add_f32_e32 v140, v140, v69
  6280: v_floor_f32_e32 v148, v148
  6284: v_floor_f32_e32 v139, v139
  6288: v_floor_f32_e32 v150, v138
  628c: v_med3_f32 v146, v146, 0, v65
  6294: v_floor_f32_e32 v151, v140
  6298: s_mov_b32 s18, 0xc083c5
  62a0: v_floor_f32_e32 v147, v147
  62a4: v_cvt_u32_f32_e32 v150, v150
  62a8: v_med3_f32 v148, v148, 0, v65
  62b0: v_med3_f32 v139, v139, 0, v65
  62b8: v_add_f32_e32 v146, 1.0, v146
  62bc: v_cvt_u32_f32_e32 v151, v151
  62c0: v_mad_u32_u24 v152, v150, s18, 0x61c88639            ; 0x61c88639=f16(-9.495e-05,740)
  62cc: s_mov_b32 s18, 0x3c6ef35f                            ; 0x3c6ef35f=0.01458439f
  62d4: v_med3_f32 v147, v147, 0, v65
  62dc: v_add_f32_e32 v139, 1.0, v139
  62e0: v_mul_legacy_f32_e32 v146, v146, v149
  62e4: v_mad_u32_u24 v150, 0xc083c5, v150, s18
  62f0: v_mad_u32_u24 v151, 0xc083c5, v151, s18
  62fc: v_mad_u32_u24 v152, 0xc083c5, v152, s18
  6308: v_add_f32_e32 v148, 1.0, v148
  630c: v_fma_f32 v139, v139, v141, -v146
  6314: v_add_f32_e32 v147, 1.0, v147
  6318: v_fract_f32_e32 v138, v138
  631c: v_mad_u32_u24 v149, v151, v152, v150
  6324: v_mul_legacy_f32_e32 v141, v148, v142
  6328: v_fmac_f32_e32 v146, v139, v144
  632c: s_mov_b32 s18, exec_lo
  6330: v_mad_u32_u24 v150, v149, s21, v151
  6338: v_fma_f32 v139, v147, v143, -v141
  6340: v_mad_u32_u24 v143, v149, s20, v151
  6348: v_fmac_f32_e64 v146, -v148, v142
  6350: v_lshrrev_b32_e32 v148, 12, v149
  6354: v_mad_u32_u24 v147, v149, v150, s21
  635c: v_fmac_f32_e32 v141, v139, v144
  6360: v_mad_u32_u24 v142, v149, v143, s20
  6368: v_fmac_f32_e64 v146, -v139, v144
  6370: v_lshrrev_b32_e32 v139, 12, v150
  6374: v_mad_u32_u24 v151, v150, v147, v152
  637c: v_xor_b32_e32 v148, v148, v149
  6380: v_mad_u32_u24 v144, v143, v142, v152
  6388: v_lshrrev_b32_e32 v152, 12, v143
  638c: v_xor_b32_e32 v139, v139, v150
  6390: v_lshrrev_b32_e32 v149, 12, v151
  6394: v_lshrrev_b32_e32 v150, 12, v142
  6398: v_lshrrev_b32_e32 v154, 12, v144
  639c: v_xor_b32_e32 v143, v152, v143
  63a0: v_lshrrev_b32_e32 v153, 12, v147
  63a4: v_xor_b32_e32 v149, v149, v151
  63a8: v_fmac_f32_e32 v141, v146, v145
  63ac: v_xor_b32_e32 v144, v154, v144
  63b0: v_xor_b32_e32 v142, v150, v142
  63b4: v_xor_b32_e32 v147, v153, v147
  63b8: v_mad_u32_u24 v151, v139, v149, v148
  63c0: v_fmac_f32_e32 v137, v141, v64
  63c4: v_mad_u32_u24 v145, v143, v144, v148
  63cc: v_and_b32_e32 v141, 0xffffff, v151
  63d4: v_mad_u32_u24 v139, v151, v147, v139
  63dc: v_mad_u32_u24 v146, v145, v142, v143
  63e4: v_and_b32_e32 v143, 0xffffff, v145
  63ec: v_cvt_f32_u32_e32 v141, v141
  63f0: v_mad_u32_u24 v147, v151, v139, v147
  63f8: v_mad_u32_u24 v142, v145, v146, v142
  6400: v_cvt_f32_u32_e32 v150, v143
  6404: v_and_b32_e32 v148, 0xffffff, v139
  640c: v_mul_legacy_f32_e32 v143, 0x33800000, v141          ; 0x33800000=f16(0,0.23438)
  6414: v_mad_u32_u24 v139, v139, v147, v149
  641c: v_mad_u32_u24 v141, v146, v142, v144
  6424: v_and_b32_e32 v145, 0xffffff, v146
  642c: v_and_b32_e32 v142, 0xffffff, v142
  6434: v_and_b32_e32 v147, 0xffffff, v147
  643c: v_and_b32_e32 v139, 0xffffff, v139
  6444: v_and_b32_e32 v141, 0xffffff, v141
  644c: v_cvt_f32_u32_e32 v148, v148
  6450: v_cvt_f32_u32_e32 v145, v145
  6454: v_cvt_f32_u32_e32 v142, v142
  6458: v_cvt_f32_u32_e32 v146, v147
  645c: v_cvt_f32_u32_e32 v141, v141
  6460: v_fma_f32 v149, 0x34000000, v150, -1.0               ; 0x34000000=1.192093e-07f
  646c: v_mul_legacy_f32_e32 v144, 0x33800000, v148          ; 0x33800000=f16(0,0.23438)
  6474: v_cvt_f32_u32_e32 v139, v139
  6478: v_fma_f32 v147, 0x34000000, v145, -1.0               ; 0x34000000=1.192093e-07f
  6484: v_fma_f32 v148, 0x34000000, v142, -1.0               ; 0x34000000=1.192093e-07f
  6490: v_fma_f32 v150, 0x34000000, v141, -1.0               ; 0x34000000=1.192093e-07f
  649c: v_mul_legacy_f32_e32 v146, 0x33800000, v146          ; 0x33800000=f16(0,0.23438)
  64a4: v_mul_legacy_f32_e32 v145, 0x33800000, v139          ; 0x33800000=f16(0,0.23438)
  64ac: v_fract_f32_e32 v139, v140
  64b0: v_fma_f32 v141, v149, v135, v127
  64b8: v_fma_f32 v142, v147, v135, v127
  64c0: v_fma_f32 v140, v148, v135, v127
  64c8: v_fmac_f32_e32 v127, v150, v135
  64cc: v_cmpx_lt_f32_e32 0x33d6bf95, v136                   ; 0x33d6bf95=1e-07f
  64d4: s_cbranch_execz 16                                   ; -> L_6518
  64d8: v_rcp_f32_e32 v135, v136
  64dc: v_add_f32_e32 v134, v136, v134
  64e0: v_sub_f32_e32 v136, v143, v134
  64e4: v_sub_f32_e32 v143, v144, v134
  64e8: v_sub_f32_e32 v144, v146, v134
  64ec: v_sub_f32_e32 v134, v145, v134
  64f0: v_mul_legacy_f32_e32 v147, -0.5, v135
  64f4: v_mul_legacy_f32_e64 v135, v147, v136 clamp
  64fc: v_mul_legacy_f32_e64 v143, v147, v143 clamp
  6504: v_mul_legacy_f32_e64 v136, v147, v144 clamp
  650c: v_mul_legacy_f32_e64 v134, v147, v134 clamp
  6514: s_nop 0
L_6518:
  6518: s_andn2_b32 exec_lo, s18, exec_lo
  651c: s_nop 0
  6520: v_cmp_lt_f32_e32 vcc_lo, v143, v134
  6524: v_cndmask_b32_e64 v135, 0, 1.0, vcc_lo
  652c: v_cmp_lt_f32_e32 vcc_lo, v144, v134
  6530: v_cndmask_b32_e64 v143, 0, 1.0, vcc_lo
  6538: v_cmp_lt_f32_e32 vcc_lo, v146, v134
  653c: v_cndmask_b32_e64 v136, 0, 1.0, vcc_lo
  6544: v_cmp_lt_f32_e32 vcc_lo, v145, v134
  6548: v_cndmask_b32_e64 v134, 0, 1.0, vcc_lo
  6550: s_mov_b32 exec_lo, s18
  6554: v_floor_f32_e32 v142, v142
  6558: v_floor_f32_e32 v127, v127
  655c: v_floor_f32_e32 v141, v141
  6560: v_floor_f32_e32 v140, v140
  6564: s_mov_b32 s18, exec_lo
  6568: v_med3_f32 v142, v142, 0, v68
  6570: v_med3_f32 v127, v127, 0, v68
  6578: v_med3_f32 v141, v141, 0, v68
  6580: v_med3_f32 v140, v140, 0, v68
  6588: v_add_f32_e32 v142, 1.0, v142
  658c: v_add_f32_e32 v127, 1.0, v127
  6590: v_add_f32_e32 v141, 1.0, v141
  6594: v_mul_legacy_f32_e32 v142, v142, v143
  6598: v_fma_f32 v127, v127, v134, -v142
  65a0: v_add_f32_e32 v134, 1.0, v140
  65a4: v_mul_legacy_f32_e32 v140, v141, v135
  65a8: v_fmac_f32_e32 v142, v127, v138
  65ac: v_fma_f32 v127, v134, v136, -v140
  65b4: v_mov_b32_e32 v134, 1.0
  65b8: v_fmac_f32_e64 v142, -v141, v135
  65c0: v_mov_b32_dpp v135, v124 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  65c8: v_fmac_f32_e32 v140, v127, v138
  65cc: v_fmac_f32_e64 v142, -v127, v138
  65d4: v_fmac_f32_e32 v140, v142, v139
  65d8: v_fmac_f32_e32 v137, v140, v66
  65dc: v_mov_b32_e32 v127, v137
  65e0: v_cmpx_lg_f32_e32 0, v135
  65e4: s_nop 0
  65e8: v_mov_b32_dpp v127, v137 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  65f0: v_mov_b32_e32 v134, 2.0
  65f4: v_add_f32_e32 v127, v127, v137
  65f8: s_mov_b32 exec_lo, s18
  65fc: v_mov_b32_dpp v135, v124 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  6604: s_mov_b32 s18, exec_lo
  6608: v_cmpx_lg_f32_e32 0, v135
  660c: s_nop 0
  6610: v_mov_b32_dpp v135, v137 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  6618: v_add_f32_e32 v134, 1.0, v134
  661c: v_add_f32_e32 v127, v135, v127
  6620: s_mov_b32 exec_lo, s18
  6624: v_mov_b32_dpp v124, v124 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  662c: s_mov_b32 s18, exec_lo
  6630: v_cmpx_lg_f32_e32 0, v124
  6634: s_nop 0
  6638: v_mov_b32_dpp v124, v137 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  6640: v_add_f32_e32 v134, 1.0, v134
  6644: v_add_f32_e32 v127, v124, v127
  6648: s_mov_b32 exec_lo, s18
  664c: v_rcp_f32_e32 v124, v134
  6650: v_mul_legacy_f32_e32 v125, 4.0, v125
  6654: v_mul_legacy_f32_e32 v125, v125, v126
  6658: v_mul_legacy_f32_e32 v124, v127, v124
  665c: v_mul_legacy_f32_e32 v134, v125, v124
L_6660:
  6660: s_mov_b32 exec_lo, s17
  6664: v_sub_f32_e32 v108, v108, v134
  6668: v_fmac_f32_e32 v134, v108, v133
  666c: v_mov_b32_e32 v108, v134
L_6670:
  6670: s_mov_b32 exec_lo, s5
  6674: v_mov_b32_e32 v124, v118
  6678: v_add_f32_e32 v125, 0x3a83126f, v117                 ; 0x3a83126f=0.001f
  6680: s_mov_b32 s5, 0x3f3bc212                             ; 0x3f3bc212=0.73343f
  6688: v_mul_legacy_f32_e32 v100, v100, v112
  668c: v_fmac_f32_e32 v124, 0x40400000, v98                 ; 0x40400000=3f
  6694: v_mul_legacy_f32_e32 v107, v125, v107
  6698: v_mul_legacy_f32_e32 v125, 0x3e800000, v118          ; 0x3e800000=0.25f
  66a0: v_mul_legacy_f32_e32 v100, v100, v108
  66a4: v_fma_f32 v124, v125, v124, v107
  66ac: v_fma_f32 v125, v98, s5, 0xc02784cb                  ; 0xc02784cb=-2.61748f
  66b8: s_mov_b32 s5, 0x4090924f                             ; 0x4090924f=4.51786f
  66c0: v_rcp_f32_e32 v124, v124
  66c4: v_fmaak_f32 v125, v125, v98, 0x403168f1              ; 0x403168f1=2.77203f
  66cc: v_fmaak_f32 v125, v125, v98, 0xbe4fa051              ; 0xbe4fa051=-0.20276f
  66d4: v_mul_legacy_f32_e32 v98, 0xbfbacd9f, v98            ; 0xbfbacd9f=-1.4594f
  66dc: v_mul_legacy_f32_e32 v107, v107, v124
  66e0: v_mul_legacy_f32_e32 v98, v98, v125
  66e4: v_fma_f32 v125, v112, s5, 0xc15b4140                 ; 0xc15b4140=-13.70343f
  66f0: v_mul_legacy_f32_e32 v108, v100, v107
  66f4: v_sub_f32_e32 v100, 1.0, v117
  66f8: v_mul_legacy_f32_e32 v98, v98, v112
  66fc: v_fmaak_f32 v125, v125, v112, 0x417e370d             ; 0x417e370d=15.88844f
  6704: v_mul_legacy_f32_e32 v107, v100, v100
  6708: v_fmaak_f32 v125, v125, v112, 0xc111d1a2             ; 0xc111d1a2=-9.11368f
  6710: v_mul_legacy_f32_e32 v107, v107, v107
  6714: v_fmaak_f32 v125, v125, v112, 0x404615a0             ; 0x404615a0=3.09507f
  671c: v_mul_legacy_f32_e32 v107, v107, v100
  6720: v_sub_f32_e32 v100, v48, v19
  6724: v_fma_f32 v98, v98, v125, 1.0
  672c: v_fma_f32 v100, v107, v100, v19
  6734: v_rcp_f32_e32 v98, v98
  6738: v_mul_legacy_f32_e32 v124, v108, v100
  673c: v_add_f32_e32 v127, -1.0, v98
  6740: v_fma_f32 v98, v127, v19, 1.0
  6748: v_mul_legacy_f32_e32 v125, v124, v98
  674c: v_sub_f32_e32 v98, v48, v18
  6750: v_fma_f32 v124, v127, v18, 1.0
  6758: v_fma_f32 v98, v107, v98, v18
  6760: v_mul_legacy_f32_e32 v126, v108, v98
  6764: v_mul_legacy_f32_e32 v126, v126, v124
  6768: v_fma_f32 v124, v127, v17, 1.0
  6770: v_sub_f32_e32 v127, v48, v17
  6774: v_fma_f32 v107, v107, v127, v17
  677c: v_mul_legacy_f32_e32 v108, v108, v107
  6780: v_mul_legacy_f32_e32 v127, v108, v124
  6784: s_nop 0
L_6788:
  6788: s_andn2_b32 exec_lo, s7, exec_lo
  678c: s_cbranch_execz 70                                   ; -> L_68a8
  6790: v_mov_b32_e32 v124, v118
  6794: v_add_f32_e32 v125, 0x3a83126f, v117                 ; 0x3a83126f=0.001f
  679c: s_mov_b32 s5, 0x3f3bc212                             ; 0x3f3bc212=0.73343f
  67a4: v_fmac_f32_e32 v124, 0x40400000, v98                 ; 0x40400000=3f
  67ac: v_mul_legacy_f32_e32 v107, v125, v107
  67b0: v_mul_legacy_f32_e32 v125, 0x3e800000, v118          ; 0x3e800000=0.25f
  67b8: v_fma_f32 v124, v125, v124, v107
  67c0: v_fma_f32 v125, v98, s5, 0xc02784cb                  ; 0xc02784cb=-2.61748f
  67cc: s_mov_b32 s5, 0x4090924f                             ; 0x4090924f=4.51786f
  67d4: v_rcp_f32_e32 v124, v124
  67d8: v_fmaak_f32 v125, v125, v98, 0x403168f1              ; 0x403168f1=2.77203f
  67e0: v_fmaak_f32 v125, v125, v98, 0xbe4fa051              ; 0xbe4fa051=-0.20276f
  67e8: v_mul_legacy_f32_e32 v98, 0xbfbacd9f, v98            ; 0xbfbacd9f=-1.4594f
  67f0: v_mul_legacy_f32_e32 v107, v107, v124
  67f4: v_mul_legacy_f32_e32 v124, 0x3ea2f983, v112          ; 0x3ea2f983=0.3183099f
  67fc: v_mul_legacy_f32_e32 v98, v98, v125
  6800: v_fma_f32 v125, v112, s5, 0xc15b4140                 ; 0xc15b4140=-13.70343f
  680c: v_mul_legacy_f32_e32 v108, v108, v124
  6810: v_mul_legacy_f32_e32 v98, v98, v112
  6814: v_fmaak_f32 v125, v125, v112, 0x417e370d             ; 0x417e370d=15.88844f
  681c: v_mul_legacy_f32_e32 v100, v108, v100
  6820: v_fmaak_f32 v125, v125, v112, 0xc111d1a2             ; 0xc111d1a2=-9.11368f
  6828: v_mul_legacy_f32_e32 v108, v100, v107
  682c: v_sub_f32_e32 v100, 1.0, v117
  6830: v_fmaak_f32 v125, v125, v112, 0x404615a0             ; 0x404615a0=3.09507f
  6838: v_mul_legacy_f32_e32 v107, v100, v100
  683c: v_fma_f32 v98, v98, v125, 1.0
  6844: v_mul_legacy_f32_e32 v107, v107, v107
  6848: v_rcp_f32_e32 v98, v98
  684c: v_mul_legacy_f32_e32 v107, v107, v100
  6850: v_sub_f32_e32 v100, v48, v19
  6854: v_add_f32_e32 v127, -1.0, v98
  6858: v_fma_f32 v100, v107, v100, v19
  6860: v_fma_f32 v98, v127, v19, 1.0
  6868: v_mul_legacy_f32_e32 v124, v108, v100
  686c: v_mul_legacy_f32_e32 v125, v124, v98
  6870: v_sub_f32_e32 v98, v48, v18
  6874: v_fma_f32 v124, v127, v18, 1.0
  687c: v_fma_f32 v98, v107, v98, v18
  6884: v_mul_legacy_f32_e32 v126, v108, v98
  6888: v_mul_legacy_f32_e32 v126, v126, v124
  688c: v_fma_f32 v124, v127, v17, 1.0
  6894: v_sub_f32_e32 v127, v48, v17
  6898: v_fma_f32 v107, v107, v127, v17
  68a0: v_mul_legacy_f32_e32 v108, v108, v107
  68a4: v_mul_legacy_f32_e32 v127, v108, v124
L_68a8:
  68a8: s_mov_b32 exec_lo, s7
  68ac: v_sub_f32_e32 v124, 1.0, v107
  68b0: v_sub_f32_e32 v133, 1.0, v98
  68b4: v_sub_f32_e32 v100, 1.0, v100
  68b8: v_mul_f32_e32 v98, v103, v124
  68bc: v_mul_f32_e32 v106, v106, v124
  68c0: v_mul_f32_e32 v124, v104, v100
  68c4: v_mul_f32_e32 v108, v103, v100
  68c8: v_mul_f32_e32 v107, v103, v133
  68cc: v_mul_f32_e32 v105, v105, v133
  68d0: v_mul_legacy_f32_e32 v104, v125, v130
  68d4: v_mul_legacy_f32_e32 v103, v126, v131
  68d8: v_mul_legacy_f32_e32 v100, v127, v132
  68dc: s_and_saveexec_b32 s5, s0
  68e0: s_cbranch_execz 0x215                                ; -> L_7138
  68e4: s_nop 0
  68e8: v_add_f32_e32 v126, v129, v47
  68ec: v_add_f32_e32 v125, v128, v45
  68f0: v_cmp_gt_f32_e32 vcc_lo, 0, v41
  68f4: v_mul_legacy_f32_e64 v127, 0x3d088889, v49 clamp     ; 0x3d088889=0.03333334f
  6900: s_mov_b32 s7, 0xb951b717                             ; 0xb951b717=-0.0002f
  6908: v_add_f32_e32 v131, v95, v93
  690c: v_mul_legacy_f32_e32 v132, 0x447a0000, v93           ; 0x447a0000=1000f
  6914: v_cndmask_b32_e32 v128, v126, v125, vcc_lo
  6918: v_fma_f32 v127, v127, s7, 0x3951b717                 ; 0x3951b717=0.0002f
  6924: v_cndmask_b32_e32 v125, v125, v126, vcc_lo
  6928: v_mul_legacy_f32_e32 v129, 0x447a0000, v94           ; 0x447a0000=1000f
  6930: v_mul_legacy_f32_e32 v130, 0x447a0000, v95           ; 0x447a0000=1000f
  6938: v_mul_legacy_f32_e32 v131, 0x447a0000, v131          ; 0x447a0000=1000f
  6940: v_fma_f32 v126, v128, v128, v127
  6948: v_fma_f32 v125, v125, v125, v127
  6950: v_add_f32_e32 v128, v94, v92
  6954: s_mov_b32 s7, exec_lo
  6958: v_sqrt_f32_e32 v127, v126
  695c: v_mul_legacy_f32_e32 v126, 0x447a0000, v128          ; 0x447a0000=1000f
  6964: v_sqrt_f32_e32 v128, v125
  6968: v_mul_legacy_f32_e32 v125, v127, v126
  696c: v_cmpx_lt_f32_e32 0, v132
  6970: s_cbranch_execz 0x10b                                ; -> L_6da0
  6974: s_nop 0
  6978: v_fmac_f32_e32 v125, v128, v131
  697c: s_mov_b32 s16, exec_lo
  6980: v_mul_legacy_f32_e32 v132, 0x3ab4c9fa, v125          ; 0x3ab4c9fa=0.00137931f
  6988: v_mul_legacy_f32_e32 v133, 0x3b2ec33e, v125          ; 0x3b2ec33e=0.002666667f
  6990: v_ceil_f32_e32 v132, v132
  6994: v_floor_f32_e32 v133, v133
  6998: v_cvt_i32_f32_e32 v136, v132
  699c: v_cvt_i32_f32_e32 v133, v133
  69a0: v_sub_nc_u32_e32 v132, -12, v136
  69a4: v_add_nc_u32_e32 v132, v132, v133
  69a8: v_max_i32_e32 v134, 0, v132
  69ac: v_mov_b32_e32 v132, 0
  69b0: v_sub_nc_u32_e32 v135, v133, v134
  69b4: v_mov_b32_e32 v133, v132
  69b8: v_mov_b32_e32 v134, v132
  69bc: v_cmpx_le_i32_e32 v136, v135
  69c0: s_cbranch_execz 0xe3                                 ; -> L_6d50
  69c4: s_nop 0
  69c8: v_mov_b32_e32 v132, 0
  69cc: s_mov_b32 s17, exec_lo
  69d0: s_mov_b32 s18, exec_lo
  69d4: v_mov_b32_e32 v133, v132
  69d8: v_mov_b32_e32 v134, v132
  69dc: s_branch 2                                           ; -> L_69e8
L_69e0:
  69e0: s_and_b32 exec_lo, s19, s18
  69e4: v_mov_b32_e32 v136, v137
L_69e8:
  69e8: v_cvt_f32_i32_e32 v138, v136
  69ec: v_mul_legacy_f32_e32 v141, 0.5, v127
  69f0: s_mov_b32 s19, exec_lo
  69f4: v_rcp_iflag_f32_e32 v137, v138
  69f8: v_mul_legacy_f32_e32 v137, v125, v137
  69fc: v_rcp_f32_e32 v139, v137
  6a00: v_mul_legacy_f32_e32 v140, 0x40c90fdb, v139          ; 0x40c90fdb=6.283185f
  6a08: v_mul_legacy_f32_e32 v139, v141, v140
  6a0c: v_mul_legacy_f32_e32 v141, v139, v126
  6a10: v_mul_legacy_f32_e32 v142, v129, v139
  6a14: v_mov_b32_e32 v139, 1.0
  6a18: v_cmpx_le_f32_e64 0x38d1b717, |v142|                 ; 0x38d1b717=0.0001f
  6a24: s_nop 0
  6a28: v_mul_legacy_f32_e32 v139, 0.15915494, v142
  6a2c: v_trunc_f32_e32 v139, v139
  6a30: v_fma_f32 v139, v142, 0.15915494, -v139
  6a38: v_rcp_f32_e32 v142, v142
  6a3c: v_sin_f32_e32 v139, v139
  6a40: v_mul_legacy_f32_e32 v139, v139, v142
  6a44: s_nop 0
  6a48: s_mov_b32 exec_lo, s19
  6a4c: v_mul_legacy_f32_e32 v142, 0.15915494, v141
  6a50: s_mov_b32 s19, exec_lo
  6a54: v_trunc_f32_e32 v142, v142
  6a58: v_fma_f32 v142, v141, 0.15915494, -v142
  6a60: v_sin_f32_e32 v142, v142
  6a64: v_cmpx_gt_f32_e64 0x38d1b717, |v142|                 ; 0x38d1b717=0.0001f
  6a70: v_mul_legacy_f32_e32 v139, v139, v139
  6a74: s_nop 0
  6a78: s_andn2_b32 exec_lo, s19, exec_lo
  6a7c: s_nop 0
  6a80: v_mul_legacy_f32_e32 v141, v141, v49
  6a84: v_mul_legacy_f32_e32 v142, v142, v49
  6a88: v_mul_legacy_f32_e32 v143, 0.15915494, v141
  6a8c: v_rcp_f32_e32 v142, v142
  6a90: v_trunc_f32_e32 v143, v143
  6a94: v_fma_f32 v141, v141, 0.15915494, -v143
  6a9c: v_sin_f32_e32 v141, v141
  6aa0: v_mul_legacy_f32_e32 v141, v141, v142
  6aa4: v_mul_legacy_f32_e32 v139, v141, v139
  6aa8: v_mul_legacy_f32_e32 v139, v139, v139
  6aac: s_nop 0
  6ab0: s_mov_b32 exec_lo, s19
  6ab4: v_mul_legacy_f32_e32 v141, 0.5, v128
  6ab8: s_mov_b32 s19, exec_lo
  6abc: v_mul_legacy_f32_e32 v140, v141, v140
  6ac0: v_mul_legacy_f32_e32 v141, v140, v131
  6ac4: v_mul_legacy_f32_e32 v142, v130, v140
  6ac8: v_mov_b32_e32 v140, 1.0
  6acc: v_cmpx_le_f32_e64 0x38d1b717, |v142|                 ; 0x38d1b717=0.0001f
  6ad8: v_mul_legacy_f32_e32 v140, 0.15915494, v142
  6adc: v_trunc_f32_e32 v140, v140
  6ae0: v_fma_f32 v140, v142, 0.15915494, -v140
  6ae8: v_rcp_f32_e32 v142, v142
  6aec: v_sin_f32_e32 v140, v140
  6af0: v_mul_legacy_f32_e32 v140, v140, v142
  6af4: s_nop 0
  6af8: s_mov_b32 exec_lo, s19
  6afc: v_mul_legacy_f32_e32 v142, 0.15915494, v141
  6b00: s_mov_b32 s19, exec_lo
  6b04: v_trunc_f32_e32 v142, v142
  6b08: v_fma_f32 v142, v141, 0.15915494, -v142
  6b10: v_sin_f32_e32 v142, v142
  6b14: v_cmpx_gt_f32_e64 0x38d1b717, |v142|                 ; 0x38d1b717=0.0001f
  6b20: v_mul_legacy_f32_e32 v140, v140, v140
  6b24: s_nop 0
  6b28: s_andn2_b32 exec_lo, s19, exec_lo
  6b2c: s_nop 0
  6b30: v_mul_legacy_f32_e32 v141, v141, v49
  6b34: v_mul_legacy_f32_e32 v142, v142, v49
  6b38: v_mul_legacy_f32_e32 v143, 0.15915494, v141
  6b3c: v_rcp_f32_e32 v142, v142
  6b40: v_trunc_f32_e32 v143, v143
  6b44: v_fma_f32 v141, v141, 0.15915494, -v143
  6b4c: v_sin_f32_e32 v141, v141
  6b50: v_mul_legacy_f32_e32 v141, v141, v142
  6b54: v_mul_legacy_f32_e32 v140, v141, v140
  6b58: v_mul_legacy_f32_e32 v140, v140, v140
  6b5c: s_nop 0
  6b60: s_mov_b32 exec_lo, s19
  6b64: v_mul_legacy_f32_e32 v139, v140, v139
  6b68: s_mov_b32 s19, exec_lo
  6b6c: v_cmpx_le_f32_e32 0x38d1b717, v139                   ; 0x38d1b717=0.0001f
  6b74: s_cbranch_execz 0x70                                 ; -> L_6d38
  6b78: v_mov_b32_e32 v140, 0x3d7f9724                       ; 0x3d7f9724=0.0624f
  6b80: v_cmp_gt_f32_e32 vcc_lo, 0x43dd0000, v137            ; 0x43dd0000=442f
  6b88: v_mov_b32_e32 v142, 0x3cd844d0                       ; 0x3cd844d0=0.0264f
  6b90: v_add_f32_e32 v143, 0xc415f333, v137                 ; 0xc415f333=-599.8f
  6b98: v_mov_b32_e32 v144, 0x3d48b439                       ; 0x3d48b439=0.049f
  6ba0: v_add_f32_e32 v141, 0xc3dd0000, v137                 ; 0xc3dd0000=-442f
  6ba8: v_cndmask_b32_e32 v140, 0x3d1930be, v140, vcc_lo     ; 0x3d1930be=0.0374f
  6bb0: v_cmp_gt_f32_e32 vcc_lo, 0x4415f333, v137            ; 0x4415f333=599.8f
  6bb8: v_mov_b32_e32 v146, 0x3dad0e56                       ; 0x3dad0e56=0.0845f
  6bc0: v_add_f32_e32 v145, 0xc40e3333, v137                 ; 0xc40e3333=-568.8f
  6bc8: v_mov_b32_e32 v148, 0x3d1db22d                       ; 0x3d1db22d=0.0385f
  6bd0: v_mul_legacy_f32_e32 v140, v140, v141
  6bd4: v_cndmask_b32_e32 v142, 0x3d044d01, v142, vcc_lo     ; 0x3d044d01=0.0323f
  6bdc: v_cmp_gt_f32_e32 vcc_lo, 0x43fa8ccd, v137            ; 0x43fa8ccd=501.1f
  6be4: v_add_f32_e32 v141, 0xc3fa8ccd, v137                 ; 0xc3fa8ccd=-501.1f
  6bec: v_add_f32_e32 v147, 0xc404b99a, v137                 ; 0xc404b99a=-530.9f
  6bf4: v_mul_legacy_f32_e32 v140, v140, v140
  6bf8: v_mul_legacy_f32_e32 v142, v142, v143
  6bfc: v_cndmask_b32_e32 v144, 0x3d1c779a, v144, vcc_lo     ; 0x3d1c779a=0.0382f
  6c04: v_mov_b32_e32 v143, 0x3cae7d56                       ; 0x3cae7d56=0.0213f
  6c0c: v_cmp_gt_f32_e32 vcc_lo, 0x440e3333, v137            ; 0x440e3333=568.8f
  6c14: v_mul_legacy_f32_e32 v140, 0xbf38aa3b, v140          ; 0xbf38aa3b=-0.7213475f
  6c1c: v_mul_legacy_f32_e32 v142, v142, v142
  6c20: v_mul_legacy_f32_e32 v141, v144, v141
  6c24: v_mov_b32_e32 v144, 0x3d7b15b5                       ; 0x3d7b15b5=0.0613f
  6c2c: v_cndmask_b32_e32 v143, 0x3cca57a8, v143, vcc_lo     ; 0x3cca57a8=0.0247f
  6c34: v_cmp_gt_f32_e32 vcc_lo, 0x43da8000, v137            ; 0x43da8000=437f
  6c3c: v_mul_legacy_f32_e32 v142, 0xbf38aa3b, v142          ; 0xbf38aa3b=-0.7213475f
  6c44: v_exp_f32_e32 v140, v140
  6c48: v_mul_legacy_f32_e32 v141, v141, v141
  6c4c: v_mul_legacy_f32_e32 v143, v143, v145
  6c50: v_cndmask_b32_e32 v146, 0x3ce3bcd3, v146, vcc_lo     ; 0x3ce3bcd3=0.0278f
  6c58: v_cmp_gt_f32_e32 vcc_lo, 0x4404b99a, v137            ; 0x4404b99a=530.9f
  6c60: v_add_f32_e32 v145, 0xc3da8000, v137                 ; 0xc3da8000=-437f
  6c68: v_mul_legacy_f32_e32 v138, v138, v49
  6c6c: v_mul_legacy_f32_e32 v143, v143, v143
  6c70: v_mul_legacy_f32_e32 v141, 0xbf38aa3b, v141          ; 0xbf38aa3b=-0.7213475f
  6c78: v_cndmask_b32_e32 v144, 0x3d03e426, v144, vcc_lo     ; 0x3d03e426=0.0322f
  6c80: v_cmp_gt_f32_e32 vcc_lo, 0x43e58000, v137            ; 0x43e58000=459f
  6c88: v_mul_legacy_f32_e32 v145, v146, v145
  6c8c: v_add_f32_e32 v146, 0xc3e58000, v137                 ; 0xc3e58000=-459f
  6c94: v_mul_legacy_f32_e32 v143, 0xbf38aa3b, v143          ; 0xbf38aa3b=-0.7213475f
  6c9c: v_mul_legacy_f32_e32 v144, v144, v147
  6ca0: v_cndmask_b32_e32 v137, 0x3d947ae1, v148, vcc_lo     ; 0x3d947ae1=0.0725f
  6ca8: v_mul_legacy_f32_e32 v145, v145, v145
  6cac: v_exp_f32_e32 v142, v142
  6cb0: v_mul_legacy_f32_e32 v140, 0x3eb95810, v140          ; 0x3eb95810=0.362f
  6cb8: v_mul_legacy_f32_e32 v144, v144, v144
  6cbc: v_mul_legacy_f32_e32 v137, v137, v146
  6cc0: v_mul_legacy_f32_e32 v145, 0xbf38aa3b, v145          ; 0xbf38aa3b=-0.7213475f
  6cc8: v_exp_f32_e32 v143, v143
  6ccc: v_mul_legacy_f32_e32 v144, 0xbf38aa3b, v144          ; 0xbf38aa3b=-0.7213475f
  6cd4: v_mul_legacy_f32_e32 v137, v137, v137
  6cd8: v_exp_f32_e32 v145, v145
  6cdc: v_fmac_f32_e32 v140, 0x3f872b02, v142                ; 0x3f872b02=1.056f
  6ce4: v_mul_legacy_f32_e32 v137, 0xbf38aa3b, v137          ; 0xbf38aa3b=-0.7213475f
  6cec: v_rcp_f32_e32 v138, v138
  6cf0: v_mul_legacy_f32_e32 v142, 0x3f522d0e, v143          ; 0x3f522d0e=0.821f
  6cf8: v_exp_f32_e32 v141, v141
  6cfc: v_mul_legacy_f32_e32 v143, 0x3f9bc6a8, v145          ; 0x3f9bc6a8=1.217f
  6d04: v_exp_f32_e32 v144, v144
  6d08: v_mul_legacy_f32_e32 v138, v139, v138
  6d0c: v_exp_f32_e32 v137, v137
  6d10: v_fmac_f32_e32 v140, 0xbd851eb8, v141                ; 0xbd851eb8=-0.065f
  6d18: v_fmac_f32_e32 v142, 0x3e926e98, v144                ; 0x3e926e98=0.286f
  6d20: v_fmac_f32_e32 v134, v138, v140
  6d24: v_fmac_f32_e32 v143, 0x3f2e5604, v137                ; 0x3f2e5604=0.681f
  6d2c: v_fmac_f32_e32 v133, v138, v142
  6d30: v_fmac_f32_e32 v132, v143, v138
  6d34: s_nop 0
L_6d38:
  6d38: s_mov_b32 exec_lo, s19
  6d3c: v_add_nc_u32_e32 v137, 1, v136
  6d40: s_mov_b32 s19, exec_lo
  6d44: v_cmpx_ge_i32_e32 v136, v135
  6d48: s_andn2_b32 s18, s18, exec_lo
  6d4c: s_cbranch_scc1 -220                                  ; -> L_69e0
L_6d50:
  6d50: s_mov_b32 exec_lo, s16
  6d54: v_mul_legacy_f32_e32 v128, 0x4097b921, v134          ; 0x4097b921=4.741349f
  6d5c: v_mul_legacy_f32_e32 v130, 0xbf838df8, v134          ; 0xbf838df8=-1.02777f
  6d64: v_mul_legacy_f32_e32 v125, 0x3c2d9c86, v134          ; 0x3c2d9c86=0.0105964f
  6d6c: v_fmac_f32_e32 v128, 0xbfe6690e, v133                ; 0xbfe6690e=-1.800081f
  6d74: v_fmac_f32_e32 v130, 0x40367059, v133                ; 0x40367059=2.850607f
  6d7c: v_fmac_f32_e32 v125, 0xbcf0c2e1, v133                ; 0xbcf0c2e1=-0.0293898f
  6d84: v_fmac_f32_e32 v128, 0xbf70f6ea, v132                ; 0xbf70f6ea=-0.9412676f
  6d8c: v_fmac_f32_e32 v130, 0x3e356a2a, v132                ; 0x3e356a2a=0.1771628f
  6d94: v_fmac_f32_e32 v125, 0x400133ea, v132                ; 0x400133ea=2.018794f
  6d9c: s_nop 0
L_6da0:
  6da0: s_andn2_b32 exec_lo, s7, exec_lo
  6da4: s_cbranch_execz 0xba                                 ; -> L_7090
  6da8: v_mul_legacy_f32_e32 v127, 0x3ab4c9fa, v125          ; 0x3ab4c9fa=0.00137931f
  6db0: v_mul_legacy_f32_e32 v128, 0x3b2ec33e, v125          ; 0x3b2ec33e=0.002666667f
  6db8: v_rcp_f32_e32 v129, v126
  6dbc: s_mov_b32 s16, exec_lo
  6dc0: v_ceil_f32_e32 v127, v127
  6dc4: v_floor_f32_e32 v128, v128
  6dc8: v_cvt_i32_f32_e32 v131, v127
  6dcc: v_cvt_i32_f32_e32 v127, v128
  6dd0: v_sub_nc_u32_e32 v128, -12, v131
  6dd4: v_add_nc_u32_e32 v126, v128, v127
  6dd8: v_mul_legacy_f32_e32 v128, 0x4544597c, v94           ; 0x4544597c=3141.593f
  6de0: v_max_i32_e32 v130, 0, v126
  6de4: v_mov_b32_e32 v126, 0
  6de8: v_mul_legacy_f32_e32 v128, v128, v129
  6dec: v_sub_nc_u32_e32 v130, v127, v130
  6df0: v_mov_b32_e32 v127, v126
  6df4: v_mov_b32_e32 v129, v126
  6df8: v_cmpx_le_i32_e32 v131, v130
  6dfc: s_cbranch_execz 0x90                                 ; -> L_7040
  6e00: v_mov_b32_e32 v126, 0
  6e04: s_mov_b32 s17, exec_lo
  6e08: s_mov_b32 s18, exec_lo
  6e0c: v_mov_b32_e32 v127, v126
  6e10: v_mov_b32_e32 v129, v126
  6e14: s_branch 2                                           ; -> L_6e20
L_6e18:
  6e18: s_and_b32 exec_lo, s19, s18
  6e1c: v_mov_b32_e32 v131, v132
L_6e20:
  6e20: v_cvt_f32_i32_e32 v134, v131
  6e24: s_mov_b32 s19, exec_lo
  6e28: v_rcp_iflag_f32_e32 v132, v134
  6e2c: v_mul_legacy_f32_e32 v135, v134, v128
  6e30: v_mul_legacy_f32_e32 v133, v125, v132
  6e34: v_mov_b32_e32 v132, 1.0
  6e38: v_cmpx_le_f32_e64 0x38d1b717, |v135|                 ; 0x38d1b717=0.0001f
  6e44: s_nop 0
  6e48: v_mul_legacy_f32_e32 v132, 0.15915494, v135
  6e4c: v_trunc_f32_e32 v132, v132
  6e50: v_fma_f32 v132, v135, 0.15915494, -v132
  6e58: v_rcp_f32_e32 v135, v135
  6e5c: v_sin_f32_e32 v132, v132
  6e60: v_mul_legacy_f32_e32 v132, v132, v135
  6e64: s_nop 0
  6e68: s_mov_b32 exec_lo, s19
  6e6c: v_mov_b32_e32 v135, 0x3d7f9724                       ; 0x3d7f9724=0.0624f
  6e74: v_cmp_gt_f32_e32 vcc_lo, 0x43dd0000, v133            ; 0x43dd0000=442f
  6e7c: v_mov_b32_e32 v137, 0x3cd844d0                       ; 0x3cd844d0=0.0264f
  6e84: v_add_f32_e32 v138, 0xc415f333, v133                 ; 0xc415f333=-599.8f
  6e8c: v_mov_b32_e32 v139, 0x3d48b439                       ; 0x3d48b439=0.049f
  6e94: v_add_f32_e32 v136, 0xc3dd0000, v133                 ; 0xc3dd0000=-442f
  6e9c: v_cndmask_b32_e32 v135, 0x3d1930be, v135, vcc_lo     ; 0x3d1930be=0.0374f
  6ea4: v_cmp_gt_f32_e32 vcc_lo, 0x4415f333, v133            ; 0x4415f333=599.8f
  6eac: v_mov_b32_e32 v141, 0x3dad0e56                       ; 0x3dad0e56=0.0845f
  6eb4: v_add_f32_e32 v140, 0xc40e3333, v133                 ; 0xc40e3333=-568.8f
  6ebc: v_mov_b32_e32 v143, 0x3d1db22d                       ; 0x3d1db22d=0.0385f
  6ec4: v_mul_legacy_f32_e32 v135, v135, v136
  6ec8: v_cndmask_b32_e32 v137, 0x3d044d01, v137, vcc_lo     ; 0x3d044d01=0.0323f
  6ed0: v_cmp_gt_f32_e32 vcc_lo, 0x43fa8ccd, v133            ; 0x43fa8ccd=501.1f
  6ed8: v_add_f32_e32 v136, 0xc3fa8ccd, v133                 ; 0xc3fa8ccd=-501.1f
  6ee0: v_add_f32_e32 v142, 0xc404b99a, v133                 ; 0xc404b99a=-530.9f
  6ee8: v_mul_legacy_f32_e32 v135, v135, v135
  6eec: v_mul_legacy_f32_e32 v137, v137, v138
  6ef0: v_cndmask_b32_e32 v139, 0x3d1c779a, v139, vcc_lo     ; 0x3d1c779a=0.0382f
  6ef8: v_mov_b32_e32 v138, 0x3cae7d56                       ; 0x3cae7d56=0.0213f
  6f00: v_cmp_gt_f32_e32 vcc_lo, 0x440e3333, v133            ; 0x440e3333=568.8f
  6f08: v_mul_legacy_f32_e32 v135, 0xbf38aa3b, v135          ; 0xbf38aa3b=-0.7213475f
  6f10: v_mul_legacy_f32_e32 v137, v137, v137
  6f14: v_mul_legacy_f32_e32 v136, v139, v136
  6f18: v_mov_b32_e32 v139, 0x3d7b15b5                       ; 0x3d7b15b5=0.0613f
  6f20: v_cndmask_b32_e32 v138, 0x3cca57a8, v138, vcc_lo     ; 0x3cca57a8=0.0247f
  6f28: v_cmp_gt_f32_e32 vcc_lo, 0x43da8000, v133            ; 0x43da8000=437f
  6f30: v_mul_legacy_f32_e32 v137, 0xbf38aa3b, v137          ; 0xbf38aa3b=-0.7213475f
  6f38: v_exp_f32_e32 v135, v135
  6f3c: v_mul_legacy_f32_e32 v136, v136, v136
  6f40: v_mul_legacy_f32_e32 v138, v138, v140
  6f44: v_cndmask_b32_e32 v141, 0x3ce3bcd3, v141, vcc_lo     ; 0x3ce3bcd3=0.0278f
  6f4c: v_cmp_gt_f32_e32 vcc_lo, 0x4404b99a, v133            ; 0x4404b99a=530.9f
  6f54: v_add_f32_e32 v140, 0xc3da8000, v133                 ; 0xc3da8000=-437f
  6f5c: v_mul_legacy_f32_e32 v134, v134, v49
  6f60: v_mul_legacy_f32_e32 v138, v138, v138
  6f64: v_mul_legacy_f32_e32 v136, 0xbf38aa3b, v136          ; 0xbf38aa3b=-0.7213475f
  6f6c: v_cndmask_b32_e32 v139, 0x3d03e426, v139, vcc_lo     ; 0x3d03e426=0.0322f
  6f74: v_cmp_gt_f32_e32 vcc_lo, 0x43e58000, v133            ; 0x43e58000=459f
  6f7c: v_mul_legacy_f32_e32 v140, v141, v140
  6f80: v_add_f32_e32 v141, 0xc3e58000, v133                 ; 0xc3e58000=-459f
  6f88: v_mul_legacy_f32_e32 v138, 0xbf38aa3b, v138          ; 0xbf38aa3b=-0.7213475f
  6f90: v_mul_legacy_f32_e32 v139, v139, v142
  6f94: v_cndmask_b32_e32 v133, 0x3d947ae1, v143, vcc_lo     ; 0x3d947ae1=0.0725f
  6f9c: v_mul_legacy_f32_e32 v140, v140, v140
  6fa0: v_exp_f32_e32 v137, v137
  6fa4: v_mul_legacy_f32_e32 v135, 0x3eb95810, v135          ; 0x3eb95810=0.362f
  6fac: v_mul_legacy_f32_e32 v139, v139, v139
  6fb0: v_mul_legacy_f32_e32 v133, v133, v141
  6fb4: v_mul_legacy_f32_e32 v140, 0xbf38aa3b, v140          ; 0xbf38aa3b=-0.7213475f
  6fbc: v_exp_f32_e32 v138, v138
  6fc0: v_mul_legacy_f32_e32 v132, v132, v132
  6fc4: v_mul_legacy_f32_e32 v139, 0xbf38aa3b, v139          ; 0xbf38aa3b=-0.7213475f
  6fcc: v_mul_legacy_f32_e32 v133, v133, v133
  6fd0: s_mov_b32 s19, exec_lo
  6fd4: v_exp_f32_e32 v140, v140
  6fd8: v_fmac_f32_e32 v135, 0x3f872b02, v137                ; 0x3f872b02=1.056f
  6fe0: v_mul_legacy_f32_e32 v133, 0xbf38aa3b, v133          ; 0xbf38aa3b=-0.7213475f
  6fe8: v_exp_f32_e32 v136, v136
  6fec: v_mul_legacy_f32_e32 v137, 0x3f522d0e, v138          ; 0x3f522d0e=0.821f
  6ff4: v_rcp_f32_e32 v134, v134
  6ff8: v_mul_legacy_f32_e32 v138, 0x3f9bc6a8, v140          ; 0x3f9bc6a8=1.217f
  7000: v_exp_f32_e32 v139, v139
  7004: v_fmac_f32_e32 v135, 0xbd851eb8, v136                ; 0xbd851eb8=-0.065f
  700c: v_exp_f32_e32 v133, v133
  7010: v_mul_legacy_f32_e32 v132, v132, v134
  7014: v_fmac_f32_e32 v137, 0x3e926e98, v139                ; 0x3e926e98=0.286f
  701c: v_fmac_f32_e32 v129, v132, v135
  7020: v_fmac_f32_e32 v138, 0x3f2e5604, v133                ; 0x3f2e5604=0.681f
  7028: v_fmac_f32_e32 v127, v132, v137
  702c: v_fmac_f32_e32 v126, v138, v132
  7030: v_add_nc_u32_e32 v132, 1, v131
  7034: v_cmpx_ge_i32_e32 v131, v130
  7038: s_andn2_b32 s18, s18, exec_lo
  703c: s_cbranch_scc1 -138                                  ; -> L_6e18
L_7040:
  7040: s_mov_b32 exec_lo, s16
  7044: v_mul_legacy_f32_e32 v128, 0x4097b921, v129          ; 0x4097b921=4.741349f
  704c: v_mul_legacy_f32_e32 v130, 0xbf838df8, v129          ; 0xbf838df8=-1.02777f
  7054: v_mul_legacy_f32_e32 v125, 0x3c2d9c86, v129          ; 0x3c2d9c86=0.0105964f
  705c: v_fmac_f32_e32 v128, 0xbfe6690e, v127                ; 0xbfe6690e=-1.800081f
  7064: v_fmac_f32_e32 v130, 0x40367059, v127                ; 0x40367059=2.850607f
  706c: v_fmac_f32_e32 v125, 0xbcf0c2e1, v127                ; 0xbcf0c2e1=-0.0293898f
  7074: v_fmac_f32_e32 v128, 0xbf70f6ea, v126                ; 0xbf70f6ea=-0.9412676f
  707c: v_fmac_f32_e32 v130, 0x3e356a2a, v126                ; 0x3e356a2a=0.1771628f
  7084: v_fmac_f32_e32 v125, 0x400133ea, v126                ; 0x400133ea=2.018794f
  708c: s_nop 0
L_7090:
  7090: s_mov_b32 exec_lo, s7
  7094: v_sub_f32_e32 v117, 1.0, v117
  7098: v_mul_legacy_f32_e32 v127, v112, v30
  709c: v_max_f32_e64 v129, v130, v130 clamp
  70a4: v_add_f32_e32 v116, 1.0, v116
  70a8: v_max_f32_e64 v128, v128, v128 clamp
  70b0: v_mul_legacy_f32_e32 v126, v117, v117
  70b4: v_max_f32_e32 v127, 0x3c23d70a, v127                 ; 0x3c23d70a=0.01f
  70bc: v_max_f32_e64 v125, v125, v125 clamp
  70c4: v_mul_legacy_f32_e32 v116, v116, v116
  70c8: v_mul_legacy_f32_e32 v126, v126, v126
  70cc: v_rcp_f32_e32 v127, v127
  70d0: v_mul_legacy_f32_e32 v130, v126, v117
  70d4: v_fma_f32 v117, -v126, v117, 1.0
  70dc: v_mul_legacy_f32_e32 v126, 0x421de9e7, v20           ; 0x421de9e7=39.47842f
  70e4: v_fma_f32 v131, v117, v19, v130
  70ec: v_fma_f32 v132, v117, v18, v130
  70f4: v_fmac_f32_e32 v130, v117, v17
  70f8: v_mul_legacy_f32_e32 v117, v126, v14
  70fc: v_mul_legacy_f32_e32 v116, v116, v127
  7100: v_mul_legacy_f32_e32 v126, v131, v131
  7104: v_mul_legacy_f32_e32 v131, v132, v132
  7108: v_mul_legacy_f32_e32 v130, v130, v130
  710c: v_mul_legacy_f32_e32 v112, v117, v112
  7110: v_mul_legacy_f32_e32 v117, v126, v121
  7114: v_mul_legacy_f32_e32 v126, v131, v122
  7118: v_mul_legacy_f32_e32 v127, v130, v123
  711c: v_mul_legacy_f32_e32 v112, v112, v116
  7120: v_mul_legacy_f32_e32 v116, v117, v128
  7124: v_mul_legacy_f32_e32 v117, v126, v129
  7128: v_mul_legacy_f32_e32 v125, v127, v125
  712c: v_fmac_f32_e32 v104, v116, v112
  7130: v_fmac_f32_e32 v103, v117, v112
  7134: v_fmac_f32_e32 v100, v125, v112
L_7138:
  7138: s_mov_b32 exec_lo, s5
  713c: s_and_saveexec_b32 s5, s3
  7140: s_cbranch_execz 65                                   ; -> L_7248
  7144: s_nop 0
  7148: v_mul_legacy_f32_e32 v112, v115, v97
  714c: v_fma_f32 v115, -v115, v115, 1.0
  7154: v_mul_legacy_f32_e32 v116, v97, v97
  7158: v_mul_legacy_f32_e32 v117, v32, v32
  715c: v_fma_f32 v125, -v97, v97, 1.0
  7164: v_add_f32_e32 v126, 0x3a83126f, v114                 ; 0x3a83126f=0.001f
  716c: v_fmac_f32_e32 v115, v112, v112
  7170: v_sub_f32_e32 v114, 1.0, v114
  7174: v_fma_f32 v112, v117, v125, v116
  717c: v_mul_legacy_f32_e32 v117, v113, v113
  7180: v_rcp_f32_e32 v115, v115
  7184: v_fma_f32 v117, v117, v125, v116
  718c: v_sqrt_f32_e32 v112, v112
  7190: v_mul_legacy_f32_e32 v125, 0x3e800000, v118          ; 0x3e800000=0.25f
  7198: v_fmac_f32_e32 v118, 0x40400000, v97                 ; 0x40400000=3f
  71a0: v_mul_legacy_f32_e32 v116, v126, v116
  71a4: v_mul_legacy_f32_e32 v126, v114, v114
  71a8: v_sqrt_f32_e32 v117, v117
  71ac: v_mul_legacy_f32_e32 v97, v97, v115
  71b0: v_mul_legacy_f32_e32 v114, 0x3f7ae148, v114          ; 0x3f7ae148=0.98f
  71b8: v_fma_f32 v118, v125, v118, v116
  71c0: v_mul_legacy_f32_e32 v115, v126, v126
  71c4: v_mul_legacy_f32_e32 v112, v112, v113
  71c8: v_mul_legacy_f32_e32 v97, v97, v97
  71cc: v_rcp_f32_e32 v118, v118
  71d0: v_fmaak_f32 v114, v115, v114, 0x3ca3d70a             ; 0x3ca3d70a=0.02f
  71d8: v_fmac_f32_e32 v112, v117, v32
  71dc: v_mul_legacy_f32_e32 v97, 0x3ea2f983, v97            ; 0x3ea2f983=0.3183099f
  71e4: v_fma_f32 v115, -v114, v36, 1.0
  71ec: v_rcp_f32_e64 v112, v112 div:2
  71f4: v_mul_legacy_f32_e32 v97, v97, v113
  71f8: v_mul_legacy_f32_e32 v114, v114, v36
  71fc: v_mul_legacy_f32_e32 v116, v116, v118
  7200: v_mul_legacy_f32_e32 v104, v104, v115
  7204: v_mul_legacy_f32_e32 v103, v103, v115
  7208: v_mul_legacy_f32_e32 v100, v100, v115
  720c: v_mul_legacy_f32_e32 v109, v109, v114
  7210: v_mul_legacy_f32_e32 v110, v110, v114
  7214: v_mul_legacy_f32_e32 v111, v111, v114
  7218: v_mul_legacy_f32_e32 v97, v97, v112
  721c: v_mul_legacy_f32_e32 v108, v108, v115
  7220: v_mul_legacy_f32_e32 v107, v107, v115
  7224: v_mul_legacy_f32_e32 v98, v98, v115
  7228: v_mul_legacy_f32_e32 v124, v124, v115
  722c: v_mul_legacy_f32_e32 v97, v97, v116
  7230: v_mul_legacy_f32_e32 v105, v105, v115
  7234: v_mul_legacy_f32_e32 v106, v106, v115
  7238: v_fmac_f32_e32 v104, v109, v97
  723c: v_fmac_f32_e32 v103, v110, v97
  7240: v_fmac_f32_e32 v100, v111, v97
  7244: s_nop 0
L_7248:
  7248: s_mov_b32 exec_lo, s5
  724c: v_mul_legacy_f32_e32 v97, v102, v120
  7250: v_fmac_f32_e32 v82, v105, v119
  7254: v_fmac_f32_e32 v83, v124, v119
  7258: v_fmac_f32_e32 v81, v106, v119
  725c: v_fmac_f32_e32 v89, v104, v101
  7260: v_fma_f32 v102, v108, v99, v97
  7268: v_fma_f32 v105, v107, v99, v97
  7270: v_fmac_f32_e32 v97, v98, v99
  7274: v_fmac_f32_e32 v88, v103, v101
  7278: v_fmac_f32_e32 v87, v100, v101
  727c: v_fmac_f32_e32 v86, v102, v121
  7280: v_fmac_f32_e32 v85, v105, v122
  7284: v_fmac_f32_e32 v84, v97, v123
L_7288:
  7288: s_mov_b32 exec_lo, s57
  728c: s_xor_b32 s5, s56, s55
  7290: s_cmp_eq_u32 s55, s56
  7294: s_cbranch_scc0 -4482                                 ; -> L_2c90
L_7298:
  7298: s_cmp_gt_u32 s53, s52
  729c: s_cbranch_scc0 -4520                                 ; -> L_2c00
  72a0: s_branch 5                                           ; -> L_72b8
L_72a4:
  72a4: v_mov_b32_e32 v82, v81
  72a8: v_mov_b32_e32 v83, v81
  72ac: v_mov_b32_e32 v87, v81
  72b0: v_mov_b32_e32 v88, v81
  72b4: v_mov_b32_e32 v89, v81
L_72b8:
  72b8: s_mov_b32 exec_lo, s51
  72bc: s_load_dwordx8 s[12:19], s[8:9], 0x1080
  72c4: s_movk_i32 s20, 0x92
  72c8: s_mov_b32 s21, 0xc00000
  72d0: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  72d8: s_mov_b32 s23, 0
  72dc: v_sub_f32_e32 v27, v48, v19
  72e0: v_sub_f32_e32 v28, v48, v18
  72e4: v_sub_f32_e32 v31, v48, v17
  72e8: s_waitcnt lgkmcnt(0)
  72ec: image_sample_lz v[38:40], [v30,v26], s[12:19], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
  72f8: s_waitcnt vmcnt(0)
  72fc: v_rcp_f32_e32 v14, v39
  7300: v_mul_legacy_f32_e32 v24, v39, v19
  7304: v_mul_legacy_f32_e32 v23, v39, v18
  7308: v_mul_legacy_f32_e32 v21, v39, v17
  730c: v_fmac_f32_e32 v24, v38, v27
  7310: v_fmac_f32_e32 v23, v38, v28
  7314: v_fmac_f32_e32 v21, v38, v31
  7318: v_add_f32_e32 v20, -1.0, v14
  731c: v_mov_b32_e32 v14, 1.0
  7320: v_fma_f32 v19, v20, v19, 1.0
  7328: v_fma_f32 v18, v20, v18, 1.0
  7330: v_fma_f32 v43, v20, v17, 1.0
  7338: s_and_saveexec_b32 s0, s3
  733c: s_cbranch_execz 12                                   ; -> L_7370
  7340: s_load_dwordx8 s[12:19], s[8:9], 0x1080
  7348: s_waitcnt lgkmcnt(0)
  734c: image_sample_lz v[27:28], [v32,v56], s[12:19], s[20:23] dmask:0x3 dim:SQ_RSRC_IMG_2D
  7358: s_waitcnt vmcnt(0)
  735c: v_mul_legacy_f32_e32 v14, 0x3ca3d70a, v28            ; 0x3ca3d70a=0.02f
  7364: v_fmac_f32_e32 v14, 0x3f7ae148, v27                  ; 0x3f7ae148=0.98f
  736c: v_mul_legacy_f32_e32 v14, v14, v36
L_7370:
  7370: s_mov_b32 exec_lo, s0
  7374: s_load_dwordx4 s[20:23], s[8:9], 0x2a0
  737c: s_load_dwordx8 s[12:19], s[8:9], 0xfc0
  7384: v_mul_legacy_f32_e32 v39, s11, v12
  7388: v_mul_legacy_f32_e32 v38, s10, v13
  738c: s_mov_b32 s27, 0
  7390: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  7398: s_mov_b32 s25, 0xc00000
  73a0: s_movk_i32 s24, 0x92
  73a4: s_mov_b32 s0, exec_lo
  73a8: s_waitcnt lgkmcnt(0)
  73ac: s_buffer_load_dwordx2 s[10:11], s[20:23], null
  73b4: image_sample_lz v[27:29], v[38:39], s[12:19], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  73bc: v_cmpx_eq_u32_e32 0, v58
  73c0: s_cbranch_execz 10                                   ; -> L_73ec
  73c4: s_load_dwordx8 s[12:19], s[8:9], 0x720
  73cc: s_movk_i32 s20, 0x92
  73d0: s_mov_b32 s21, 0xc00000
  73d8: s_brev_b32 s22, 40
  73dc: s_mov_b32 s23, 0
  73e0: s_waitcnt lgkmcnt(0)
  73e4: image_sample_lz v[44:46], v[38:39], s[12:19], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_73ec:
  73ec: s_andn2_b32 exec_lo, s0, exec_lo
  73f0: s_cbranch_execz 10                                   ; -> L_741c
  73f4: s_load_dwordx8 s[12:19], s[8:9], 0x640
  73fc: s_movk_i32 s20, 0x92
  7400: s_mov_b32 s21, 0xc00000
  7408: s_brev_b32 s22, 40
  740c: s_mov_b32 s23, 0
  7410: s_waitcnt lgkmcnt(0)
  7414: image_sample_lz v[44:46], v[38:39], s[12:19], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_741c:
  741c: s_mov_b32 exec_lo, s0
  7420: s_waitcnt vmcnt(0), lgkmcnt(0)
  7424: v_mul_f32_e32 v34, s10, v45
  7428: v_mul_f32_e32 v20, s10, v44
  742c: v_mul_f32_e32 v36, s10, v46
  7430: v_sub_f32_e32 v31, 1.0, v24
  7434: v_mul_legacy_f32_e32 v19, v19, v24
  7438: v_mul_legacy_f32_e32 v35, 0x3f372474, v34            ; 0x3f372474=0.7154f
  7440: v_mul_legacy_f32_e32 v47, v18, v23
  7444: v_sub_f32_e32 v37, 1.0, v21
  7448: v_sub_f32_e32 v23, 1.0, v23
  744c: v_mul_legacy_f32_e32 v24, v31, v40
  7450: v_fmac_f32_e32 v35, 0x3e59999a, v20                  ; 0x3e59999a=0.2125f
  7458: v_mul_legacy_f32_e32 v17, v43, v21
  745c: v_mul_legacy_f32_e32 v22, v37, v40
  7460: v_mul_legacy_f32_e32 v21, v23, v40
  7464: v_mul_legacy_f32_e32 v23, v24, v27
  7468: v_fmac_f32_e32 v35, 0x3d93a92a, v36                  ; 0x3d93a92a=0.0721f
  7470: v_mul_legacy_f32_e32 v21, v21, v28
  7474: v_mul_legacy_f32_e32 v28, v22, v29
  7478: v_fma_f32 v43, v44, -s10, v35
  7480: v_fma_f32 v27, v45, -s10, v35
  7488: v_fma_f32 v31, v46, -s10, v35
  7490: v_mul_legacy_f32_e32 v12, s10, v23
  7494: v_mul_legacy_f32_e32 v35, s10, v21
  7498: v_fmac_f32_e32 v20, v43, v57
  749c: v_fmac_f32_e32 v34, v27, v57
  74a0: v_fmac_f32_e32 v36, v31, v57
  74a4: v_mul_legacy_f32_e32 v23, s10, v28
  74a8: v_mul_legacy_f32_e32 v43, v19, v20
  74ac: v_mul_legacy_f32_e32 v19, v47, v34
  74b0: v_mul_legacy_f32_e32 v47, v17, v36
  74b4: s_and_saveexec_b32 s5, s3
  74b8: s_cbranch_execz 55                                   ; -> L_7598
  74bc: s_mov_b32 s6, exec_lo
  74c0: v_cmpx_eq_u32_e32 3, v58
  74c4: s_cbranch_execz 10                                   ; -> L_74f0
  74c8: s_load_dwordx8 s[12:19], s[8:9], 0x720
  74d0: s_movk_i32 s24, 0x92
  74d4: s_mov_b32 s25, 0xc00000
  74dc: s_brev_b32 s26, 40
  74e0: s_mov_b32 s27, 0
  74e4: s_waitcnt lgkmcnt(0)
  74e8: image_sample_lz v[40:42], v[38:39], s[12:19], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_74f0:
  74f0: s_andn2_b32 exec_lo, s6, exec_lo
  74f4: s_cbranch_execz 10                                   ; -> L_7520
  74f8: s_load_dwordx8 s[12:19], s[8:9], 0x640
  7500: s_movk_i32 s24, 0x92
  7504: s_mov_b32 s25, 0xc00000
  750c: s_brev_b32 s26, 40
  7510: s_mov_b32 s27, 0
  7514: s_waitcnt lgkmcnt(0)
  7518: image_sample_lz v[40:42], v[38:39], s[12:19], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_7520:
  7520: s_mov_b32 exec_lo, s6
  7524: s_waitcnt vmcnt(0)
  7528: v_mul_f32_e32 v17, s10, v41
  752c: v_mul_f32_e32 v24, s10, v40
  7530: v_mul_f32_e32 v32, s10, v42
  7534: v_sub_f32_e32 v33, 1.0, v14
  7538: v_mul_legacy_f32_e32 v31, 0x3f372474, v17            ; 0x3f372474=0.7154f
  7540: v_mul_legacy_f32_e32 v43, v43, v33
  7544: v_mul_legacy_f32_e32 v19, v19, v33
  7548: v_fmac_f32_e32 v31, 0x3e59999a, v24                  ; 0x3e59999a=0.2125f
  7550: v_mul_legacy_f32_e32 v47, v47, v33
  7554: v_mul_legacy_f32_e32 v12, v12, v33
  7558: v_mul_legacy_f32_e32 v35, v35, v33
  755c: v_mul_legacy_f32_e32 v23, v23, v33
  7560: v_fmac_f32_e32 v31, 0x3d93a92a, v32                  ; 0x3d93a92a=0.0721f
  7568: v_fma_f32 v27, v40, -s10, v31
  7570: v_fma_f32 v28, v41, -s10, v31
  7578: v_fmac_f32_e64 v31, -s10, v42
  7580: v_fmac_f32_e32 v24, v27, v57
  7584: v_fmac_f32_e32 v17, v28, v57
  7588: v_fmac_f32_e32 v32, v31, v57
  758c: v_fmac_f32_e32 v43, v24, v14
  7590: v_fmac_f32_e32 v19, v17, v14
  7594: v_fmac_f32_e32 v47, v32, v14
L_7598:
  7598: s_mov_b32 exec_lo, s5
  759c: s_and_b32 exec_lo, exec_lo, s82
  75a0: v_and_b32_e32 v14, 3, v6
  75a4: s_xor_b32 s10, s4, -1
  75a8: v_cmp_eq_u32_e32 vcc_lo, 1, v14
  75ac: v_cndmask_b32_e64 v14, 0, 1, vcc_lo
  75b4: s_and_saveexec_b32 s4, s10
  75b8: s_cbranch_execz 17                                   ; -> L_7600
  75bc: s_load_dwordx4 s[0:3], s[8:9], 0x540
  75c4: s_waitcnt lgkmcnt(0)
  75c8: buffer_load_dword v17, v5, s[0:3], 0 idxen offset:12
  75d0: v_nop
  75d4: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  75dc: s_waitcnt vmcnt(0)
  75e0: v_lshrrev_b32_e32 v17, 16, v17
  75e4: s_waitcnt lgkmcnt(0)
  75e8: buffer_load_dword v17, v17, s[0:3], 0 idxen offset:4
  75f0: s_waitcnt vmcnt(0)
  75f4: v_lshrrev_b32_e32 v17, 1, v17
  75f8: v_and_or_b32 v14, v17, 1, v14
L_7600:
  7600: s_mov_b32 exec_lo, s4
  7604: s_mov_b32 s16, exec_lo
  7608: v_cmpx_ne_u32_e32 0, v14
  760c: s_cbranch_execz 43                                   ; -> L_76bc
  7610: s_load_dwordx4 s[12:15], s[8:9], 0x580
  7618: v_sub_f32_e64 v14, 1.0, v30 clamp
  7620: v_log_f32_e32 v14, v14
  7624: s_waitcnt lgkmcnt(0)
  7628: s_buffer_load_dwordx4 s[0:3], s[12:15], 0x90
  7630: s_buffer_load_dwordx4 s[4:7], s[12:15], 0xa4
  7638: s_waitcnt lgkmcnt(0)
  763c: v_rcp_f32_e32 v17, s0
  7640: v_mul_legacy_f32_e32 v14, s3, v14
  7644: s_buffer_load_dword s0, s[12:15], 24
  764c: v_sub_f32_e64 v24, s2, s1
  7654: v_sub_f32_e64 v27, s5, s4
  765c: s_buffer_load_dwordx4 s[12:15], s[12:15], null
  7664: v_exp_f32_e32 v14, v14
  7668: v_add_f32_e64 v28, s6, v8 clamp
  7670: v_mul_legacy_f32_e64 v17, v7, v17 clamp
  7678: v_fma_f32 v17, v24, v17, s1
  7680: v_fma_f32 v14, v27, v14, s4
  7688: v_mul_legacy_f32_e32 v17, v28, v17
  768c: v_mul_legacy_f32_e32 v14, v17, v14
  7690: s_waitcnt lgkmcnt(0)
  7694: v_mul_legacy_f32_e32 v14, s0, v14
  7698: v_mul_legacy_f32_e32 v17, s12, v14
  769c: v_mul_legacy_f32_e32 v24, s13, v14
  76a0: v_mul_legacy_f32_e32 v14, s14, v14
  76a4: v_fmac_f32_e32 v12, v17, v12
  76a8: v_fmac_f32_e32 v35, v24, v35
  76ac: v_fmac_f32_e32 v23, v14, v23
  76b0: v_fmac_f32_e32 v43, v17, v43
  76b4: v_fmac_f32_e32 v19, v24, v19
  76b8: v_fmac_f32_e32 v47, v14, v47
L_76bc:
  76bc: s_mov_b32 exec_lo, s16
  76c0: s_load_dwordx4 s[0:3], s[8:9], 0x2c0
  76c8: v_and_b32_e32 v24, 7, v6
  76cc: v_add_f32_e32 v14, v12, v86
  76d0: v_add_f32_e32 v42, v35, v85
  76d4: v_add_f32_e32 v6, v23, v84
  76d8: v_add_f32_e32 v30, v43, v89
  76dc: v_cmp_eq_u32_e32 vcc_lo, 6, v24
  76e0: v_fmac_f32_e32 v14, v12, v80
  76e4: v_fmac_f32_e32 v42, v35, v80
  76e8: v_fmac_f32_e32 v6, v23, v80
  76ec: v_add_f32_e32 v19, v19, v88
  76f0: v_add_f32_e32 v18, v47, v87
  76f4: s_waitcnt lgkmcnt(0)
  76f8: s_buffer_load_dword s14, s[0:3], 0x228
  7700: s_waitcnt lgkmcnt(0)
  7704: s_mov_b32 null, 0
  7708: v_cmp_le_f32_e64 s0, s14, 0
  7710: s_or_b32 s0, vcc_lo, s0
  7714: s_xor_b32 s0, s0, -1
  7718: s_and_saveexec_b32 s15, s0
  771c: s_cbranch_execz 0x71                                 ; -> L_78e4
  7720: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  7728: s_waitcnt lgkmcnt(0)
  772c: s_buffer_load_dwordx2 s[12:13], s[0:3], 0x210
  7734: s_load_dwordx8 s[0:7], s[8:9], 0x10c0
  773c: s_waitcnt lgkmcnt(0)
  7740: v_cvt_f32_u32_e32 v21, s12
  7744: v_cvt_f32_u32_e32 v22, s13
  7748: v_mul_legacy_f32_e32 v13, v21, v38
  774c: v_mul_legacy_f32_e32 v12, v22, v39
  7750: v_cvt_u32_f32_e32 v21, v13
  7754: v_cvt_u32_f32_e32 v22, v12
  7758: image_load v[27:29], v[21:22], s[0:7] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  7760: v_nop
  7764: s_mov_b32 s4, exec_lo
  7768: s_waitcnt vmcnt(0)
  776c: v_fma_f32 v33, v28, 2.0, -1.0
  7774: v_fma_f32 v34, v27, 2.0, -1.0
  777c: v_fma_f32 v13, v29, 2.0, -1.0
  7784: v_mul_legacy_f32_e32 v23, v33, v33
  7788: v_fmac_f32_e32 v23, v34, v34
  778c: v_fmac_f32_e32 v23, v13, v13
  7790: v_sqrt_f32_e64 v31, v23 clamp
  7798: v_cmpx_gt_f32_e32 1.0, v31
  779c: s_cbranch_execz 81                                   ; -> L_78e4
  77a0: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  77a8: s_mov_b32 s5, 0xc0490fdb                             ; 0xc0490fdb=-3.141593f
  77b0: v_rsq_f32_e32 v23, v23
  77b4: v_mul_legacy_f32_e32 v24, v23, v33
  77b8: v_fmac_f32_e64 v10, -v23, v33
  77c0: v_mul_legacy_f32_e32 v22, v23, v34
  77c4: v_fmac_f32_e64 v9, -v23, v34
  77cc: v_fmac_f32_e64 v8, -v23, v13
  77d4: v_fmac_f32_e32 v24, v10, v31
  77d8: v_mul_legacy_f32_e32 v10, v23, v13
  77dc: v_fmac_f32_e32 v22, v9, v31
  77e0: s_waitcnt lgkmcnt(0)
  77e4: s_buffer_load_dwordx4 s[0:3], s[0:3], 68
  77ec: v_max_f32_e32 v13, 0x38d1b717, v31                   ; 0x38d1b717=0.0001f
  77f4: v_mul_legacy_f32_e32 v9, v24, v24
  77f8: v_fmac_f32_e32 v10, v8, v31
  77fc: s_waitcnt lgkmcnt(0)
  7800: s_mov_b32 s3, 0xbf32b8b7                             ; 0xbf32b8b7=-0.698131f
  7808: v_rcp_f32_e32 v35, v13
  780c: v_fmac_f32_e32 v9, v22, v22
  7810: v_fmac_f32_e32 v9, v10, v10
  7814: v_rsq_f32_e32 v27, v9
  7818: v_mul_legacy_f32_e32 v23, v24, v27
  781c: v_mul_legacy_f32_e32 v34, v22, v27
  7820: v_max_f32_e32 v22, 0x3dcccccd, v26                   ; 0x3dcccccd=0.1f
  7828: v_mul_legacy_f32_e32 v27, v10, v27
  782c: v_mul_legacy_f32_e32 v9, v23, v25
  7830: v_sub_f32_e64 v23, s2, s1
  7838: v_sub_f32_e32 v10, v22, v31
  783c: v_add_f32_e32 v12, v22, v31
  7840: v_fmac_f32_e32 v9, v34, v15
  7844: v_rcp_f32_e32 v8, v23
  7848: v_mul_legacy_f32_e64 v15, 0x40490fdb, |v10|          ; 0x40490fdb=3.141593f
  7854: v_fmac_f32_e32 v9, v27, v16
  7858: v_fma_f32 v12, 0x40490fdb, v12, -v15                 ; 0x40490fdb=3.141593f
  7864: v_mul_legacy_f32_e32 v9, v9, v35
  7868: v_readfirstlane_b32 s2, v8
  786c: v_fma_f32 v8, |v10|, s5, 0x3fc90fdb                  ; 0x3fc90fdb=1.570796f
  7878: v_rcp_f32_e32 v10, v12
  787c: v_mul_legacy_f32_e32 v13, v9, v9
  7880: v_cmp_class_f32_e64 vcc_lo, s2, 0x204
  788c: v_fma_f32 v15, v13, s3, 0xbf5f66e8                   ; 0xbf5f66e8=-0.872664f
  7898: s_and_b32 s3, s2, 0x7fffffff
  78a0: v_mov_b32_e32 v13, s3
  78a4: v_fmac_f32_e32 v8, v15, v9
  78a8: v_cndmask_b32_e32 v9, s2, v13, vcc_lo
  78ac: v_mad_legacy_f32 v8, -v8, v10, 1.0 clamp
  78b4: v_fma_f32 v10, -s0, v26, s14
  78bc: v_subrev_f32_e32 v8, s1, v8
  78c0: v_mul_legacy_f32_e64 v8, v9, v8 clamp
  78c8: v_max_f32_e32 v9, 0, v10
  78cc: v_add_f32_e32 v8, -1.0, v8
  78d0: v_fma_f32 v8, v9, v8, 1.0
  78d8: v_mul_legacy_f32_e32 v30, v8, v30
  78dc: v_mul_legacy_f32_e32 v19, v8, v19
  78e0: v_mul_legacy_f32_e32 v18, v8, v18
L_78e4:
  78e4: s_mov_b32 exec_lo, s15
  78e8: v_add_f32_e32 v23, v30, v83
  78ec: v_add_f32_e32 v9, v19, v82
  78f0: v_add_f32_e32 v10, v18, v81
  78f4: s_and_saveexec_b32 s10, s10
  78f8: s_cbranch_execz 0x64                                 ; -> L_7a8c
  78fc: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  7904: s_load_dwordx4 s[4:7], s[8:9], 0x540
  790c: s_load_dwordx4 s[12:15], s[8:9], 0x1640
  7914: s_waitcnt lgkmcnt(0)
  7918: buffer_load_dword v5, v5, s[4:7], 0 idxen offset:12
  7920: v_nop
  7924: s_buffer_load_dword s4, s[12:15], 0x1ec
  792c: s_mov_b32 s12, exec_lo
  7930: s_waitcnt lgkmcnt(0)
  7934: v_sub_f32_e64 v15, 1.0, s4
  793c: s_waitcnt vmcnt(0)
  7940: v_lshrrev_b32_e32 v12, 16, v5
  7944: buffer_load_dword v13, v12, s[0:3], 0 idxen offset:4
  794c: s_waitcnt vmcnt(0)
  7950: v_cvt_f32_ubyte3_e32 v5, v13
  7954: v_mul_legacy_f32_e32 v5, 0x3b808081, v5              ; 0x3b808081=0.003921569f
  795c: v_mul_legacy_f32_e32 v5, v15, v5
  7960: v_cmpx_ne_u32_e32 0, v5
  7964: s_cbranch_execz 73                                   ; -> L_7a8c
  7968: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  7970: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  7978: v_lshrrev_b32_e32 v13, 2, v13
  797c: v_and_b32_e32 v13, 14, v13
  7980: v_add_nc_u32_e32 v13, 14, v13
  7984: s_waitcnt lgkmcnt(0)
  7988: buffer_load_dword v12, v12, s[0:3], 0 idxen offset:20
  7990: buffer_load_dwordx3 v[18:20], v13, s[4:7], 0 idxen
  7998: v_nop
  799c: s_load_dwordx4 s[0:3], s[8:9], 0x300
  79a4: s_waitcnt lgkmcnt(0)
  79a8: s_buffer_load_dword s13, s[0:3], 0x608
  79b0: s_buffer_load_dwordx4 s[0:3], s[4:7], 0xb0
  79b8: s_buffer_load_dwordx4 s[4:7], s[4:7], 0xd0
  79c0: s_waitcnt lgkmcnt(0)
  79c4: v_fma_f32 v7, s4, v7, s5
  79cc: s_waitcnt vmcnt(1)
  79d0: v_add_f32_e32 v11, v12, v11
  79d4: v_mul_legacy_f32_e64 v12, s0, s13
  79dc: s_waitcnt vmcnt(0)
  79e0: v_mul_legacy_f32_e32 v13, v18, v5
  79e4: v_mul_legacy_f32_e32 v15, v19, v5
  79e8: v_mul_legacy_f32_e32 v5, v20, v5
  79ec: v_add_f32_e32 v11, v12, v11
  79f0: v_mul_legacy_f32_e32 v12, 0.15915494, v11
  79f4: v_trunc_f32_e32 v12, v12
  79f8: v_fma_f32 v11, v11, 0.15915494, -v12
  7a00: v_sub_f32_e64 v12, 1.0, s6
  7a08: v_sin_f32_e32 v11, v11
  7a0c: v_fma_f32 v12, |v11|, v12, s6
  7a14: v_max_f32_e32 v12, 0x3c23d70a, v12                   ; 0x3c23d70a=0.01f
  7a1c: v_rcp_f32_e32 v12, v12
  7a20: v_mul_legacy_f32_e64 v26, |v11|, v12
  7a28: v_mul_legacy_f32_e32 v12, v7, v7
  7a2c: v_madak_f32 v7, -2.0, v7, 0x40400000                 ; 0x40400000=3f
  7a34: v_mul_legacy_f32_e32 v13, v13, v26
  7a38: v_mul_legacy_f32_e32 v15, v15, v26
  7a3c: v_mul_legacy_f32_e64 v22, v12, v7 clamp
  7a44: v_mul_legacy_f32_e32 v12, 0x3f372474, v42            ; 0x3f372474=0.7154f
  7a4c: v_mul_legacy_f32_e32 v5, v5, v26
  7a50: v_mul_legacy_f32_e32 v13, v13, v22
  7a54: v_fmac_f32_e32 v12, 0x3e59999a, v14                  ; 0x3e59999a=0.2125f
  7a5c: v_mul_legacy_f32_e32 v15, v15, v22
  7a60: v_mul_legacy_f32_e32 v5, v5, v22
  7a64: v_mul_legacy_f32_e32 v13, s3, v13
  7a68: v_fmac_f32_e32 v12, 0x3d93a92a, v6                   ; 0x3d93a92a=0.0721f
  7a70: v_mul_legacy_f32_e32 v15, s3, v15
  7a74: v_mul_legacy_f32_e32 v5, s3, v5
  7a78: v_max_f32_e32 v12, 0x3e4ccccd, v12                   ; 0x3e4ccccd=0.2f
  7a80: v_fmac_f32_e32 v23, v13, v12
  7a84: v_fmac_f32_e32 v9, v15, v12
  7a88: v_fmac_f32_e32 v10, v5, v12
L_7a8c:
  7a8c: s_mov_b32 exec_lo, s10
  7a90: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  7a98: v_mul_legacy_f32_e32 v15, 0x3f372474, v42            ; 0x3f372474=0.7154f
  7aa0: v_mul_legacy_f32_e32 v13, s11, v23
  7aa4: v_mul_legacy_f32_e32 v16, s11, v10
  7aa8: v_fmac_f32_e32 v15, 0x3e59999a, v14                  ; 0x3e59999a=0.2125f
  7ab0: v_fmac_f32_e32 v15, 0x3d93a92a, v6                   ; 0x3d93a92a=0.0721f
  7ab8: v_sub_f32_e32 v11, v15, v42
  7abc: v_sub_f32_e32 v7, v15, v14
  7ac0: v_sub_f32_e32 v15, v15, v6
  7ac4: s_waitcnt lgkmcnt(0)
  7ac8: s_buffer_load_dword s0, s[0:3], 64
  7ad0: v_fmac_f32_e32 v42, v11, v57
  7ad4: v_fmac_f32_e32 v14, v7, v57
  7ad8: v_fmac_f32_e32 v6, v15, v57
  7adc: v_mul_legacy_f32_e32 v15, s11, v9
  7ae0: s_movk_i32 s1, 0xffc
  7ae4: v_mul_legacy_f32_e32 v18, s11, v42
  7ae8: v_mul_legacy_f32_e32 v7, s11, v14
  7aec: v_mul_legacy_f32_e32 v6, s11, v6
  7af0: v_mul_legacy_f32_e32 v3, v18, v3
  7af4: v_mul_legacy_f32_e32 v2, v7, v2
  7af8: v_mul_legacy_f32_e32 v4, v6, v4
  7afc: v_min_f32_e32 v11, 0x477fe000, v7                    ; 0x477fe000=65504f
  7b04: v_min_f32_e32 v12, 0x477fe000, v18                   ; 0x477fe000=65504f
  7b0c: v_min_f32_e32 v14, 0x477fe000, v6                    ; 0x477fe000=65504f
  7b14: v_mad_legacy_f32 v8, s11, v23, v2
  7b1c: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  7b24: v_cvt_f16_f32_e32 v11, v11
  7b28: s_waitcnt lgkmcnt(0)
  7b2c: v_fmac_f32_e32 v15, s0, v18
  7b30: v_fmac_f32_e32 v13, s0, v7
  7b34: v_fmac_f32_e32 v16, s0, v6
  7b38: v_mad_legacy_f32 v6, s11, v10, v4
  7b40: v_cvt_f16_f32_e32 v12, v12
  7b44: v_mul_legacy_f32_e32 v15, 0x3f372474, v15            ; 0x3f372474=0.7154f
  7b4c: v_cvt_f16_f32_e32 v14, v14
  7b50: v_lshlrev_b32_e32 v11, 17, v11
  7b54: v_lshlrev_b32_e32 v12, 7, v12
  7b58: v_fmac_f32_e32 v15, 0x3e59999a, v13                  ; 0x3e59999a=0.2125f
  7b60: v_mad_legacy_f32 v13, s11, v9, v3
  7b68: v_lshrrev_b16 v14, 3, v14
  7b70: v_and_b32_e32 v11, 0xffc00000, v11
  7b78: v_and_b32_e32 v12, 0x3ff000, v12
  7b80: v_fmac_f32_e32 v15, 0x3d93a92a, v16                  ; 0x3d93a92a=0.0721f
  7b88: v_and_b32_sdwa v5, s1, v14 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  7b90: s_nop 0
  7b94: s_nop 0
  7b98: v_cvt_pkrtz_f16_f32_e32 v2, v8, v13
  7b9c: v_cvt_pkrtz_f16_f32_e32 v3, v6, v15
  7ba0: exp mrt0 v2, v2, v3, v3 compr
  7ba8: v_or3_b32 v9, v12, v11, v5
  7bb0: s_nop 0
  7bb4: s_nop 0
  7bb8: v_cvt_pkrtz_f16_f32_e32 v4, v9, v9
  7bbc: s_nop 0
  7bc0: exp mrt1 v4, v4, off, off done compr vm
  7bc8: s_endpgm
