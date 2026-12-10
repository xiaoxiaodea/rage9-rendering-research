; ============================================================================
; SHADER: cascadeshadows_rendering:CS_ShadowRenderTiledCascades_9945271c_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x7fc4 (32348B, header) | INSNS: 5814 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (50 entries):
;   sampler root=immediate_sampler slot=16 sgpr=s0  tbl_off=0x000 (  0) reg=  4 stride=0 dw=4
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot= 2 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=18 sgpr=s0  tbl_off=0x000 (  0) reg=  7 stride=0 dw=4
;   sampler root=immediate_sampler slot= 0 sgpr=s0  tbl_off=0x000 (  0) reg= 14 stride=0 dw=4
;   sampler root=immediate_sampler slot=19 sgpr=s0  tbl_off=0x000 (  0) reg= 19 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg= 64 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x028 ( 40) reg=162 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x050 ( 80) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x078 (120) reg=163 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x088 (136) reg= 56 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x098 (152) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg=166 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c8 (200) reg=158 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d0 (208) reg=150 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d8 (216) reg=234 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0e0 (224) reg=148 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f0 (240) reg=153 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f8 (248) reg=235 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x108 (264) reg=236 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x110 (272) reg=155 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x120 (288) reg=160 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x128 (296) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x130 (304) reg=149 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x138 (312) reg= 33 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x148 (328) reg=239 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x150 (336) reg= 60 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x158 (344) reg=156 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x178 (376) reg= 50 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1a0 (416) reg=154 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1a8 (424) reg=267 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1b8 (440) reg=266 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1c8 (456) reg=151 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1d0 (464) reg=157 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1d8 (472) reg= 49 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x1e0 (480) reg= 17 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x1f0 (496) reg= 31 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x1f8 (504) reg= 30 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x210 (528) reg=  5 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x218 (536) reg= 11 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x220 (544) reg= 15 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x228 (552) reg= 13 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 10 stride=340 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=242 stride=8 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 16 stride=288 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 27 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 23 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 22 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=269 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=270 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=241 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=165 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=162 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=271 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=167 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=242 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=9 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=268 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=248 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=23 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=27 tbl_off=0x030
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s80, s5
  0018: s_mov_b32 s81, 0
  001c: v_mbcnt_lo_u32_b32 v3, -1, 0
  0024: s_load_dwordx4 s[0:3], s[80:81], 0x80
  002c: v_mov_b32_e32 v2, 0
  0030: s_mov_b32 s16, s7
  0034: s_mov_b32 s5, 0
  0038: v_mbcnt_hi_u32_b32 v5, -1, v3
  0040: s_ff1_i32_b64 s7, exec
  0044: v_mov_b32_e32 v3, v2
  0048: v_mov_b32_e32 v4, v2
  004c: s_mov_b64 s[18:19], exec
  0050: v_cmpx_eq_i32_e32 s7, v5
  0054: s_cbranch_execz 33                                   ; -> L_00dc
  0058: s_load_dwordx4 s[8:11], s[80:81], 0xc0
  0060: s_waitcnt lgkmcnt(0)
  0064: s_buffer_load_dword s7, s[8:11], null
  006c: s_load_dwordx4 s[8:11], s[4:5], 0x780
  0074: s_load_dwordx4 s[12:15], s[80:81], 32
  007c: s_waitcnt lgkmcnt(0)
  0080: s_bfe_u32 s7, s7, 0x50000
  0088: s_lshl_b32 s7, s7, 3
  008c: s_buffer_load_dword s7, s[12:15], s7
  0094: s_waitcnt lgkmcnt(0)
  0098: s_add_i32 s7, s7, s16
  009c: v_mov_b32_e32 v2, s7
  00a0: buffer_load_format_x v2, v2, s[8:11], 0 idxen
  00a8: s_waitcnt vmcnt(0)
  00ac: v_readfirstlane_b32 s7, v2
  00b0: s_bfe_u32 s8, s7, 0x80000
  00b8: s_bfe_u32 s10, s7, 0x80008
  00c0: s_bfe_u32 s9, s7, 0x100010
  00c8: s_lshl_b32 s7, s10, 4
  00cc: s_lshl_b32 s8, s8, 4
  00d0: v_mov_b32_e32 v2, s9
  00d4: v_mov_b32_e32 v4, s8
  00d8: v_mov_b32_e32 v3, s7
L_00dc:
  00dc: s_mov_b64 exec, s[18:19]
  00e0: s_waitcnt lgkmcnt(0)
  00e4: s_buffer_load_dwordx4 s[64:67], s[0:3], 68
  00ec: v_readfirstlane_b32 s87, v4
  00f0: v_readfirstlane_b32 s86, v3
  00f4: v_readfirstlane_b32 s85, v2
  00f8: s_mov_b32 s7, 0
  00fc: v_add_nc_u32_e32 v0, s87, v0
  0100: v_add_nc_u32_e32 v1, s86, v1
  0104: v_cvt_f32_u32_e32 v3, v0
  0108: v_cvt_f32_u32_e32 v4, v1
  010c: s_waitcnt lgkmcnt(0)
  0110: v_cmp_gt_f32_e32 vcc, s64, v3
  0114: v_cmp_gt_f32_e64 s[0:1], s65, v4
  011c: s_and_b64 s[0:1], vcc, s[0:1]
  0120: s_and_saveexec_b64 s[0:1], s[0:1]
  0124: s_cbranch_execz 0x1f4c                               ; -> L_7e58
  0128: s_load_dwordx4 s[8:11], s[80:81], 0xe0
  0130: s_load_dwordx4 s[76:79], s[80:81], 0x120
  0138: s_load_dwordx8 s[16:23], s[4:5], 0x680
  0140: v_cvt_f32_i32_e32 v24, v0
  0144: v_cvt_f32_i32_e32 v29, v1
  0148: s_load_dwordx8 s[32:39], s[4:5], 0x3c0
  0150: s_load_dwordx8 s[48:55], s[4:5], 0x560
  0158: s_load_dwordx8 s[24:31], s[4:5], 0x540
  0160: v_add_f32_e32 v2, 0.5, v24
  0164: v_cvt_u32_f32_e32 v22, v24
  0168: v_cvt_u32_f32_e32 v21, v29
  016c: s_load_dwordx4 s[72:75], s[4:5], 0x140
  0174: s_load_dwordx8 s[56:63], s[4:5], 0x320
  017c: v_mul_legacy_f32_e32 v7, s66, v2
  0180: s_load_dwordx8 s[40:47], s[4:5], 0x440
  0188: v_add_f32_e32 v3, 0.5, v29
  018c: s_and_b32 s88, s85, 0x2004
  0194: s_mov_b32 s84, 0x40b84a12                            ; 0x40b84a12=5.759042f
  019c: v_fma_f32 v8, v7, 2.0, -1.0
  01a4: s_cmp_eq_u32 s88, 0
  01a8: v_mul_legacy_f32_e32 v9, s67, v3
  01ac: s_waitcnt lgkmcnt(0)
  01b0: s_buffer_load_dwordx4 s[68:71], s[8:11], 32
  01b8: image_load v[40:43], [v22,v21], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  01c4: s_buffer_load_dwordx4 s[0:3], s[76:79], 32
  01cc: s_buffer_load_dwordx2 s[82:83], s[76:79], 64
  01d4: image_load v2, [v22,v21], s[32:39] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  01e0: image_load v[37:39], [v22,v21], s[48:55] dmask:0xd dim:SQ_RSRC_IMG_2D unorm
  01ec: image_load v6, [v22,v21], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  01f8: v_nop
  01fc: s_buffer_load_dwordx8 s[16:23], s[76:79], null
  0204: s_buffer_load_dwordx8 s[8:15], s[8:11], null
  020c: v_fma_f32 v10, v9, -2.0, 1.0
  0214: s_buffer_load_dword s88, s[72:75], 0x134
  021c: image_load v13, [v22,v21], s[56:63] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  0228: s_cselect_b64 s[76:77], exec, 0
  022c: image_load v[3:5], [v22,v21], s[40:47] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  0238: s_waitcnt lgkmcnt(0)
  023c: s_and_b32 s3, s85, 8
  0240: s_cmp_eq_u32 s3, 0
  0244: s_cselect_b64 s[72:73], exec, 0
  0248: v_add_f32_e32 v8, s82, v8
  024c: v_add_f32_e32 v10, s83, v10
  0250: v_mul_legacy_f32_e32 v8, s19, v8
  0254: v_mul_legacy_f32_e32 v10, s23, v10
  0258: v_mul_legacy_f32_e32 v15, s16, v8
  025c: v_mul_legacy_f32_e32 v16, s17, v8
  0260: v_mul_legacy_f32_e32 v8, s18, v8
  0264: v_fmac_f32_e32 v15, s20, v10
  0268: v_fmac_f32_e32 v16, s21, v10
  026c: v_fmac_f32_e32 v8, s22, v10
  0270: v_subrev_f32_e32 v28, s0, v15
  0274: v_subrev_f32_e32 v25, s1, v16
  0278: v_subrev_f32_e32 v26, s2, v8
  027c: s_mov_b64 s[0:1], exec
  0280: v_mul_legacy_f32_e32 v31, s8, v28
  0284: v_mul_legacy_f32_e32 v32, s9, v28
  0288: v_mul_legacy_f32_e32 v33, s10, v28
  028c: v_fmac_f32_e32 v31, s12, v25
  0290: v_fmac_f32_e32 v32, s13, v25
  0294: v_fmac_f32_e32 v33, s14, v25
  0298: v_fmac_f32_e32 v31, s68, v26
  029c: v_fmac_f32_e32 v32, s69, v26
  02a0: v_fmac_f32_e32 v33, s70, v26
  02a4: s_waitcnt vmcnt(5)
  02a8: v_mul_legacy_f32_e32 v11, 0x437f0000, v41            ; 0x437f0000=255f
  02b0: v_mul_legacy_f32_e32 v12, 0x437f0000, v42            ; 0x437f0000=255f
  02b8: v_mul_legacy_f32_e32 v14, 0x437f0000, v43            ; 0x437f0000=255f
  02c0: s_waitcnt vmcnt(4)
  02c4: v_mul_legacy_f32_e32 v2, 0x437f0000, v2              ; 0x437f0000=255f
  02cc: s_waitcnt vmcnt(3)
  02d0: v_fma_f32 v15, v37, s84, 0xc0384a12                  ; 0xc0384a12=-2.879521f
  02dc: v_cvt_u32_f32_e32 v11, v11
  02e0: v_cvt_u32_f32_e32 v12, v12
  02e4: v_cvt_u32_f32_e32 v14, v14
  02e8: v_mul_legacy_f32_e32 v16, 0x437f0000, v38            ; 0x437f0000=255f
  02f0: v_lshl_or_b32 v11, v12, 8, v11
  02f8: v_lshl_or_b32 v12, v14, 16, v11
  0300: v_and_b32_e32 v11, 0xfff, v11
  0308: v_bfe_u32 v12, v12, 12, 12
  0310: v_cvt_f32_u32_e32 v11, v11
  0314: v_cvt_f32_u32_e32 v12, v12
  0318: v_fma_f32 v11, 0x3a000801, v11, -1.0                 ; 0x3a000801=0.0004884005f
  0324: v_fma_f32 v12, 0x3a000801, v12, -1.0                 ; 0x3a000801=0.0004884005f
  0330: v_sub_f32_e64 v14, 1.0, |v11|
  0338: v_cmp_le_f32_e32 vcc, 0, v12
  033c: v_sub_f32_e64 v20, v14, |v12|
  0344: v_max_f32_e64 v17, -v20, -v20 clamp
  034c: v_cndmask_b32_e64 v10, v17, -v17, vcc
  0354: v_cmp_le_f32_e32 vcc, 0, v11
  0358: v_add_f32_e32 v19, v10, v12
  035c: v_cndmask_b32_e64 v18, v17, -v17, vcc
  0364: v_fma_f32 v12, v37, 2.0, -1.0
  036c: v_mul_legacy_f32_e32 v17, 0x437f0000, v39            ; 0x437f0000=255f
  0374: v_add_f32_e32 v8, v18, v11
  0378: v_mul_legacy_f32_e32 v11, v19, v19
  037c: v_mul_legacy_f32_e64 v12, v15, |v12|
  0384: v_cvt_u32_f32_e32 v15, v16
  0388: v_cvt_u32_f32_e32 v16, v17
  038c: v_mov_b32_e32 v17, 0
  0390: v_fmac_f32_e32 v11, v8, v8
  0394: v_mul_legacy_f32_e32 v35, s88, v12
  0398: v_lshl_or_b32 v30, v16, 8, v15
  03a0: v_fmac_f32_e32 v11, v20, v20
  03a4: v_rsq_f32_e32 v18, v11
  03a8: v_cvt_u32_f32_e32 v11, v2
  03ac: s_waitcnt vmcnt(2)
  03b0: v_and_b32_e32 v2, 0x7fffffff, v6
  03b8: v_and_b32_e32 v27, 31, v11
  03bc: v_mul_legacy_f32_e32 v11, v8, v18
  03c0: v_mul_legacy_f32_e32 v12, v19, v18
  03c4: v_mul_legacy_f32_e32 v10, v18, v20
  03c8: v_cmpx_ne_u32_e32 0, v27
  03cc: s_cbranch_execz 0x81                                 ; -> L_05d4
  03d0: v_mov_b32_e32 v17, 1
  03d4: s_mov_b64 s[2:3], exec
  03d8: v_cmpx_ne_u32_e32 1, v27
  03dc: s_cbranch_execz 0x7d                                 ; -> L_05d4
  03e0: v_mov_b32_e32 v17, 4
  03e4: s_mov_b64 s[8:9], exec
  03e8: v_cmpx_ne_u32_e32 2, v27
  03ec: s_cbranch_execz 0x79                                 ; -> L_05d4
  03f0: v_mov_b32_e32 v17, 2
  03f4: s_mov_b64 s[10:11], exec
  03f8: v_cmpx_ne_u32_e32 3, v27
  03fc: s_cbranch_execz 0x75                                 ; -> L_05d4
  0400: v_mov_b32_e32 v17, 64
  0404: s_mov_b64 s[12:13], exec
  0408: v_cmpx_ne_u32_e32 4, v27
  040c: s_cbranch_execz 0x71                                 ; -> L_05d4
  0410: v_mov_b32_e32 v17, 16
  0414: s_mov_b64 s[14:15], exec
  0418: v_cmpx_ne_u32_e32 5, v27
  041c: s_cbranch_execz 0x6d                                 ; -> L_05d4
  0420: v_mov_b32_e32 v17, 0x80
  0428: s_mov_b64 s[16:17], exec
  042c: v_cmpx_ne_u32_e32 6, v27
  0430: s_cbranch_execz 0x68                                 ; -> L_05d4
  0434: v_mov_b32_e32 v17, 8
  0438: s_mov_b64 s[18:19], exec
  043c: v_cmpx_ne_u32_e32 7, v27
  0440: s_cbranch_execz 0x64                                 ; -> L_05d4
  0444: v_mov_b32_e32 v17, 0x1000
  044c: s_mov_b64 s[20:21], exec
  0450: v_cmpx_ne_u32_e32 8, v27
  0454: s_cbranch_execz 95                                   ; -> L_05d4
  0458: v_mov_b32_e32 v17, 0x200
  0460: s_mov_b64 s[22:23], exec
  0464: v_cmpx_ne_u32_e32 9, v27
  0468: s_cbranch_execz 90                                   ; -> L_05d4
  046c: v_mov_b32_e32 v17, 0x4000
  0474: s_mov_b64 s[24:25], exec
  0478: v_cmpx_ne_u32_e32 10, v27
  047c: s_cbranch_execz 85                                   ; -> L_05d4
  0480: v_mov_b32_e32 v17, 0x8000
  0488: s_mov_b64 s[26:27], exec
  048c: v_cmpx_ne_u32_e32 11, v27
  0490: s_cbranch_execz 80                                   ; -> L_05d4
  0494: v_mov_b32_e32 v17, 0x18000
  049c: s_mov_b64 s[28:29], exec
  04a0: v_cmpx_ne_u32_e32 12, v27
  04a4: s_cbranch_execz 75                                   ; -> L_05d4
  04a8: v_mov_b32_e32 v17, 0x40000
  04b0: s_mov_b64 s[30:31], exec
  04b4: v_cmpx_ne_u32_e32 28, v27
  04b8: s_cbranch_execz 70                                   ; -> L_05d4
  04bc: v_mov_b32_e32 v17, 0x2020
  04c4: s_mov_b64 s[32:33], exec
  04c8: v_cmpx_ne_u32_e32 29, v27
  04cc: s_cbranch_execz 65                                   ; -> L_05d4
  04d0: v_mov_b32_e32 v17, 5
  04d4: s_mov_b64 s[34:35], exec
  04d8: v_cmpx_ne_u32_e32 13, v27
  04dc: s_cbranch_execz 61                                   ; -> L_05d4
  04e0: v_mov_b32_e32 v17, 0x8001
  04e8: s_mov_b64 s[36:37], exec
  04ec: v_cmpx_ne_u32_e32 14, v27
  04f0: s_cbranch_execz 56                                   ; -> L_05d4
  04f4: v_mov_b32_e32 v17, 0x18001
  04fc: s_mov_b64 s[38:39], exec
  0500: v_cmpx_ne_u32_e32 15, v27
  0504: s_cbranch_execz 51                                   ; -> L_05d4
  0508: v_mov_b32_e32 v17, 3
  050c: s_mov_b64 s[40:41], exec
  0510: v_cmpx_ne_u32_e32 16, v27
  0514: s_cbranch_execz 47                                   ; -> L_05d4
  0518: v_mov_b32_e32 v17, 0x1001
  0520: s_mov_b64 s[42:43], exec
  0524: v_cmpx_ne_u32_e32 17, v27
  0528: s_cbranch_execz 42                                   ; -> L_05d4
  052c: v_mov_b32_e32 v17, 12
  0530: s_mov_b64 s[44:45], exec
  0534: v_cmpx_ne_u32_e32 18, v27
  0538: s_cbranch_execz 38                                   ; -> L_05d4
  053c: v_mov_b32_e32 v17, 44
  0540: s_mov_b64 s[46:47], exec
  0544: v_cmpx_ne_u32_e32 19, v27
  0548: s_cbranch_execz 34                                   ; -> L_05d4
  054c: v_mov_b32_e32 v17, 10
  0550: s_mov_b64 s[48:49], exec
  0554: v_cmpx_ne_u32_e32 20, v27
  0558: s_cbranch_execz 30                                   ; -> L_05d4
  055c: v_mov_b32_e32 v17, 0x422
  0564: s_mov_b64 s[50:51], exec
  0568: v_cmpx_ne_u32_e32 21, v27
  056c: s_cbranch_execz 25                                   ; -> L_05d4
  0570: v_mov_b32_e32 v17, 0x622
  0578: s_mov_b64 s[52:53], exec
  057c: v_cmpx_ne_u32_e32 22, v27
  0580: s_cbranch_execz 20                                   ; -> L_05d4
  0584: v_mov_b32_e32 v17, 0x240
  058c: s_mov_b64 s[54:55], exec
  0590: v_cmpx_ne_u32_e32 23, v27
  0594: s_cbranch_execz 15                                   ; -> L_05d4
  0598: v_mov_b32_e32 v17, 0x8040
  05a0: s_mov_b64 s[56:57], exec
  05a4: v_cmpx_ne_u32_e32 24, v27
  05a8: v_mov_b32_e32 v17, 0x8200
  05b0: s_mov_b64 s[58:59], exec
  05b4: v_cmpx_ne_u32_e32 25, v27
  05b8: v_cmp_eq_u32_e32 vcc, 27, v27
  05bc: v_cndmask_b32_e64 v6, 0, 0x21010, vcc
  05c8: v_cmp_ne_u32_e32 vcc, 26, v27
  05cc: v_cndmask_b32_e32 v17, 0x21000, v6, vcc
L_05d4:
  05d4: s_mov_b64 exec, s[0:1]
  05d8: v_add_f32_e64 v8, s64, -1.0
  05e0: v_cvt_f32_i32_e32 v6, v22
  05e4: s_load_dwordx8 s[8:15], s[4:5], 0x540
  05ec: v_add_f32_e64 v14, s65, -1.0
  05f4: s_waitcnt vmcnt(0)
  05f8: v_mov_b32_e32 v38, v5
  05fc: v_cvt_i32_f32_e32 v23, v8
  0600: v_cmp_eq_f32_e32 vcc, v6, v8
  0604: v_add_f32_e64 v6, v6, 0.5 mul:2
  060c: v_cvt_i32_f32_e32 v15, v14
  0610: s_mov_b64 s[24:25], exec
  0614: v_med3_i32 v8, v22, 0, v23
  061c: v_cndmask_b32_e64 v18, 1, -1, vcc
  0624: v_fma_f32 v6, v6, s66, -1.0
  062c: v_med3_i32 v20, v21, 0, v15
  0634: v_add_nc_u32_e32 v16, v18, v22
  0638: v_med3_i32 v19, v16, 0, v23
  0640: s_waitcnt lgkmcnt(0)
  0644: image_load v16, v[19:20], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  064c: v_cvt_f32_i32_e32 v19, v21
  0650: v_cmp_eq_f32_e32 vcc, v19, v14
  0654: v_cndmask_b32_e64 v20, 1, -1, vcc
  065c: v_add_nc_u32_e32 v14, v20, v21
  0660: v_cmp_ne_u32_e32 vcc, v18, v20
  0664: v_med3_i32 v14, v14, 0, v15
  066c: v_cvt_f32_i32_e64 v15, v20 mul:2
  0674: image_load v8, [v8,v14], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0680: s_load_dwordx4 s[48:51], s[80:81], 0x80
  0688: v_add_f32_e64 v14, v19, 0.5 mul:2
  0690: v_fma_f32 v14, -v14, s67, 1.0
  0698: s_waitcnt lgkmcnt(0)
  069c: s_buffer_load_dwordx8 s[8:15], s[48:51], 8
  06a4: s_buffer_load_dwordx4 s[0:3], s[48:51], 40
  06ac: s_waitcnt lgkmcnt(0)
  06b0: v_add_f32_e64 v34, s9, 1.0
  06b8: v_fma_f32 v19, s11, v14, s12
  06c0: v_fma_f32 v23, s14, v14, s15
  06c8: v_fma_f32 v36, v14, s1, s2
  06d0: v_fmac_f32_e64 v14, -v15, s67
  06d8: v_cvt_f32_i32_e64 v15, v18 mul:2
  06e0: v_sub_f32_e32 v2, v34, v2
  06e4: v_fma_f32 v39, s11, v14, s12
  06ec: v_fma_f32 v41, s14, v14, s15
  06f4: v_fma_f32 v42, v14, s1, s2
  06fc: v_fma_f32 v15, v15, s66, v6
  0704: v_rcp_f32_e32 v2, v2
  0708: v_fmac_f32_e32 v39, s10, v6
  070c: v_fmac_f32_e32 v41, s13, v6
  0710: v_fmac_f32_e32 v42, s0, v6
  0714: v_fmac_f32_e32 v19, s10, v15
  0718: v_fmac_f32_e32 v23, s13, v15
  071c: v_fmac_f32_e32 v36, s0, v15
  0720: v_mul_legacy_f32_e32 v2, s8, v2
  0724: v_mul_legacy_f32_e32 v14, v2, v25
  0728: v_mul_legacy_f32_e32 v15, v2, v26
  072c: s_waitcnt vmcnt(1)
  0730: v_sub_f32_e64 v6, v34, |v16|
  0738: v_mul_legacy_f32_e32 v16, v2, v28
  073c: v_rcp_f32_e32 v6, v6
  0740: v_mul_legacy_f32_e32 v6, s8, v6
  0744: v_fma_f32 v19, v19, v6, -v16
  074c: v_fma_f32 v23, v23, v6, -v14
  0754: v_fma_f32 v6, v36, v6, -v15
  075c: s_waitcnt vmcnt(0)
  0760: v_sub_f32_e64 v8, v34, |v8|
  0768: v_rcp_f32_e32 v8, v8
  076c: v_mul_legacy_f32_e32 v8, s8, v8
  0770: v_fma_f32 v36, v42, v8, -v15
  0778: v_fma_f32 v39, v39, v8, -v16
  0780: v_fma_f32 v8, v41, v8, -v14
  0788: v_mul_legacy_f32_e32 v41, v36, v23
  078c: v_fma_f32 v41, v8, v6, -v41
  0794: v_mul_legacy_f32_e32 v6, v39, v6
  0798: v_mul_legacy_f32_e32 v8, v8, v19
  079c: v_fma_f32 v6, v36, v19, -v6
  07a4: v_fma_f32 v8, v39, v23, -v8
  07ac: v_cndmask_b32_e64 v19, 1.0, -1.0, vcc
  07b4: v_sub_f32_e32 v36, 1.0, v40
  07b8: v_and_b32_e32 v39, 0x80, v17
  07c0: v_mul_legacy_f32_e32 v18, v6, v6
  07c4: v_fmac_f32_e32 v18, v41, v41
  07c8: v_fmac_f32_e32 v18, v8, v8
  07cc: v_rsq_f32_e32 v18, v18
  07d0: v_mul_legacy_f32_e32 v23, v18, v19
  07d4: v_mul_legacy_f32_e32 v6, v23, v6
  07d8: v_mul_legacy_f32_e32 v18, v23, v41
  07dc: v_mul_legacy_f32_e32 v8, v23, v8
  07e0: v_mul_legacy_f32_e32 v20, v6, v6
  07e4: v_fmac_f32_e32 v20, v18, v18
  07e8: v_fmac_f32_e32 v20, v8, v8
  07ec: v_rsq_f32_e32 v23, v20
  07f0: v_mul_legacy_f32_e32 v20, v18, v23
  07f4: v_mul_legacy_f32_e32 v18, v6, v23
  07f8: v_mul_legacy_f32_e32 v19, v8, v23
  07fc: v_cmpx_eq_u32_e32 0, v39
  0800: s_cbranch_execz 0x1f1                                ; -> L_0fc8
  0804: v_and_b32_e32 v6, 0x2400, v17
  080c: s_mov_b64 s[26:27], exec
  0810: v_cmpx_eq_u32_e32 0, v6
  0814: s_cbranch_execz 0x70                                 ; -> L_09d8
  0818: v_and_b32_e32 v4, 5, v17
  081c: v_mov_b32_e32 v3, 0
  0820: s_mov_b64 s[8:9], exec
  0824: v_cmpx_ne_u32_e32 5, v4
  0828: s_cbranch_execz 0x6a                                 ; -> L_09d4
  082c: v_and_b32_e32 v3, 0x8001, v17
  0834: v_and_b32_e32 v4, 3, v17
  0838: v_and_b32_e32 v6, 0x1001, v17
  0840: v_cmp_eq_u32_e64 s[2:3], 0x8001, v3
  084c: v_cmp_eq_u32_e32 vcc, 3, v4
  0850: v_cmp_eq_u32_e64 s[0:1], 0x1001, v6
  085c: v_mov_b32_e32 v3, 0
  0860: s_or_b64 s[2:3], s[2:3], vcc
  0864: s_or_b64 s[0:1], s[0:1], s[2:3]
  0868: s_xor_b64 s[0:1], s[0:1], -1
  086c: s_and_saveexec_b64 s[2:3], s[0:1]
  0870: s_cbranch_execz 88                                   ; -> L_09d4
  0874: v_and_b32_e32 v3, 12, v17
  0878: s_mov_b64 s[10:11], exec
  087c: v_cmpx_eq_u32_e32 12, v3
  0880: v_or_b32_e32 v3, 16, v17
  0884: v_cmp_lt_f32_e32 vcc, 0, v5
  0888: v_cndmask_b32_e32 v4, v17, v3, vcc
  088c: s_andn2_b64 exec, s[10:11], exec
  0890: s_cbranch_execz 77                                   ; -> L_09c8
  0894: v_and_b32_e32 v3, 10, v17
  0898: s_mov_b64 s[12:13], exec
  089c: v_cmpx_eq_u32_e32 10, v3
  08a0: v_or_b32_e32 v3, 16, v17
  08a4: v_cmp_lt_f32_e32 vcc, 0, v5
  08a8: v_cndmask_b32_e32 v4, v17, v3, vcc
  08ac: s_andn2_b64 exec, s[12:13], exec
  08b0: s_cbranch_execz 69                                   ; -> L_09c8
  08b4: v_and_b32_e32 v4, 0x8040, v17
  08bc: v_mov_b32_e32 v3, 0
  08c0: s_mov_b64 s[14:15], exec
  08c4: v_cmpx_ne_u32_e32 0x8040, v4
  08cc: s_cbranch_execz 59                                   ; -> L_09bc
  08d0: v_and_b32_e32 v3, 0x1000, v17
  08d8: s_mov_b64 s[16:17], exec
  08dc: v_cmpx_eq_u32_e32 0, v3
  08e0: s_cbranch_execz 34                                   ; -> L_096c
  08e4: v_and_b32_e32 v3, 16, v17
  08e8: s_mov_b64 s[18:19], exec
  08ec: v_cmpx_eq_u32_e32 0, v3
  08f0: s_cbranch_execz 14                                   ; -> L_092c
  08f4: v_and_b32_e32 v6, 0x4201, v17
  08fc: v_mov_b32_e32 v3, 0
  0900: v_mov_b32_e32 v4, v17
  0904: s_mov_b64 s[20:21], exec
  0908: v_cmpx_eq_u32_e32 0, v6
  090c: v_cmp_ne_u32_e32 vcc, 0, v17
  0910: v_cmp_lt_f32_e64 s[0:1], 0, v5
  0918: v_or_b32_e32 v4, 16, v17
  091c: s_and_b64 vcc, s[0:1], vcc
  0920: v_cndmask_b32_e32 v3, 0, v5, vcc
  0924: v_cndmask_b32_e32 v4, v17, v4, vcc
  0928: s_mov_b64 exec, s[20:21]
L_092c:
  092c: s_andn2_b64 exec, s[18:19], exec
  0930: s_cbranch_execz 13                                   ; -> L_0968
  0934: s_mov_b64 s[0:1], exec
  0938: v_cmpx_eq_u32_e32 27, v27
  093c: v_mul_legacy_f32_e32 v3, 0x437f0000, v5              ; 0x437f0000=255f
  0944: v_cvt_u32_f32_e32 v3, v3
  0948: v_bfe_u32 v3, v3, 4, 4
  0950: v_cvt_f32_ubyte0_e32 v3, v3
  0954: v_mul_legacy_f32_e32 v38, 0x3d888889, v3             ; 0x3d888889=0.06666667f
  095c: s_mov_b64 exec, s[0:1]
  0960: v_mov_b32_e32 v4, v17
  0964: v_mov_b32_e32 v3, v38
L_0968:
  0968: s_mov_b64 exec, s[18:19]
L_096c:
  096c: s_andn2_b64 exec, s[16:17], exec
  0970: s_cbranch_execz 16                                   ; -> L_09b4
  0974: v_and_b32_e32 v4, 0x20010, v17
  097c: v_mov_b32_e32 v3, 0
  0980: s_mov_b64 s[0:1], exec
  0984: v_cmpx_eq_u32_e32 0x20010, v4
  098c: v_mul_legacy_f32_e32 v3, 0x437f0000, v5              ; 0x437f0000=255f
  0994: v_cvt_u32_f32_e32 v3, v3
  0998: v_bfe_u32 v3, v3, 4, 4
  09a0: v_cvt_f32_ubyte0_e32 v3, v3
  09a4: v_mul_legacy_f32_e32 v3, 0x3d888889, v3              ; 0x3d888889=0.06666667f
  09ac: s_mov_b64 exec, s[0:1]
  09b0: v_mov_b32_e32 v4, v17
L_09b4:
  09b4: s_mov_b64 exec, s[16:17]
  09b8: v_mov_b32_e32 v17, v4
L_09bc:
  09bc: s_mov_b64 exec, s[14:15]
  09c0: v_mov_b32_e32 v4, v17
  09c4: v_mov_b32_e32 v38, v3
L_09c8:
  09c8: s_mov_b64 exec, s[10:11]
  09cc: v_mov_b32_e32 v17, v4
  09d0: v_mov_b32_e32 v3, v38
L_09d4:
  09d4: s_mov_b64 exec, s[8:9]
L_09d8:
  09d8: s_andn2_b64 exec, s[26:27], exec
  09dc: s_cbranch_execz 0x178                                ; -> L_0fc0
  09e0: s_load_dwordx8 s[8:15], s[4:5], 0x740
  09e8: s_load_dwordx4 s[0:3], s[4:5], 0xa0
  09f0: s_load_dwordx8 s[16:23], s[4:5], 0x480
  09f8: v_cvt_f32_u32_e32 v5, v21
  09fc: v_cvt_f32_u32_e32 v6, v22
  0a00: v_and_b32_e32 v39, 0x2000, v17
  0a08: v_fmac_f32_e32 v6, s64, v5
  0a0c: v_cvt_u32_f32_e32 v5, v6
  0a10: v_lshrrev_b32_e32 v6, 5, v5
  0a14: v_lshlrev_b32_e64 v5, v5, 1
  0a1c: s_waitcnt lgkmcnt(0)
  0a20: image_load v[44:47], [v22,v21], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0a2c: v_nop
  0a30: s_mov_b64 s[20:21], exec
  0a34: buffer_load_format_x v38, v6, s[0:3], 0 idxen
  0a3c: image_load v[40:43], [v22,v21], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0a48: s_waitcnt vmcnt(2)
  0a4c: v_mul_legacy_f32_e32 v6, 0x437f0000, v44             ; 0x437f0000=255f
  0a54: v_mul_legacy_f32_e32 v8, 0x437f0000, v45             ; 0x437f0000=255f
  0a5c: v_mul_legacy_f32_e32 v23, 0x437f0000, v46            ; 0x437f0000=255f
  0a64: s_waitcnt vmcnt(1)
  0a68: v_and_b32_e32 v5, v5, v38
  0a6c: v_cvt_u32_f32_e32 v6, v6
  0a70: v_cvt_u32_f32_e32 v8, v8
  0a74: v_cvt_u32_f32_e32 v23, v23
  0a78: v_lshl_or_b32 v6, v8, 8, v6
  0a80: v_lshl_or_b32 v8, v23, 16, v6
  0a88: v_and_b32_e32 v6, 0xfff, v6
  0a90: v_bfe_u32 v8, v8, 12, 12
  0a98: v_cvt_f32_u32_e32 v6, v6
  0a9c: v_cvt_f32_u32_e32 v8, v8
  0aa0: v_fma_f32 v6, 0x3a000801, v6, -1.0                   ; 0x3a000801=0.0004884005f
  0aac: v_fma_f32 v8, 0x3a000801, v8, -1.0                   ; 0x3a000801=0.0004884005f
  0ab8: v_sub_f32_e64 v23, 1.0, |v6|
  0ac0: v_cmp_le_f32_e32 vcc, 0, v8
  0ac4: v_sub_f32_e64 v44, v23, |v8|
  0acc: v_max_f32_e64 v23, -v44, -v44 clamp
  0ad4: v_cndmask_b32_e64 v38, v23, -v23, vcc
  0adc: v_cmp_le_f32_e32 vcc, 0, v6
  0ae0: v_add_f32_e32 v38, v38, v8
  0ae4: v_cndmask_b32_e64 v23, v23, -v23, vcc
  0aec: v_add_f32_e32 v6, v23, v6
  0af0: v_mul_legacy_f32_e32 v23, v38, v38
  0af4: v_fmac_f32_e32 v23, v6, v6
  0af8: v_fmac_f32_e32 v23, v44, v44
  0afc: v_rsq_f32_e32 v45, v23
  0b00: v_sub_f32_e32 v23, 1.0, v47
  0b04: v_mul_legacy_f32_e32 v8, v6, v45
  0b08: v_mul_legacy_f32_e32 v38, v38, v45
  0b0c: v_mul_legacy_f32_e32 v6, v45, v44
  0b10: v_cmpx_eq_u32_e32 0, v39
  0b14: s_cbranch_execz 0xe7                                 ; -> L_0eb4
  0b18: v_lshrrev_b32_e32 v39, 10, v17
  0b1c: v_mov_b32_e32 v44, 0
  0b20: s_mov_b64 s[22:23], exec
  0b24: s_waitcnt vmcnt(0)
  0b28: v_and_b32_e32 v43, 1, v39
  0b2c: v_mov_b32_e32 v39, 0
  0b30: v_cmpx_eq_u32_e32 1, v43
  0b34: s_cbranch_execz 0xdd                                 ; -> L_0eac
  0b38: v_mul_legacy_f32_e32 v35, 0x437f0000, v37            ; 0x437f0000=255f
  0b40: v_mul_legacy_f32_e32 v37, 0x437f0000, v41            ; 0x437f0000=255f
  0b48: s_load_dwordx4 s[16:19], s[4:5], 0x840
  0b50: v_mov_b32_e32 v41, 0
  0b54: v_mov_b32_e32 v47, 1.0
  0b58: v_cvt_u32_f32_e32 v39, v35
  0b5c: v_mul_legacy_f32_e32 v35, 0x437f0000, v40            ; 0x437f0000=255f
  0b64: v_cvt_u32_f32_e32 v40, v37
  0b68: v_mov_b32_e32 v44, v41
  0b6c: v_mov_b32_e32 v45, v47
  0b70: v_bfe_u32 v39, v39, 6, 1
  0b78: v_cvt_u32_f32_e32 v35, v35
  0b7c: v_lshlrev_b32_e32 v37, 8, v40
  0b80: v_mov_b32_e32 v43, v41
  0b84: v_mov_b32_e32 v48, v41
  0b88: v_mov_b32_e32 v46, v41
  0b8c: v_mov_b32_e32 v49, v47
  0b90: v_and_or_b32 v37, v37, 0x700, v35
  0b9c: v_and_b32_e32 v35, 8, v40
  0ba0: v_mov_b32_e32 v40, v41
  0ba4: v_mov_b32_e32 v50, v10
  0ba8: v_mov_b32_e32 v51, v12
  0bac: v_mov_b32_e32 v52, v11
  0bb0: v_cmp_eq_u32_e32 vcc, 0, v35
  0bb4: s_mov_b64 s[28:29], exec
  0bb8: v_cndmask_b32_e32 v35, 0, v42, vcc
  0bbc: v_cmpx_ne_u32_e32 0x7ff, v37
  0bc4: s_cbranch_execz 89                                   ; -> L_0d2c
  0bc8: s_load_dwordx4 s[0:3], s[4:5], 0x1e0
  0bd0: v_mov_b32_e32 v50, v10
  0bd4: v_mov_b32_e32 v51, v12
  0bd8: v_mov_b32_e32 v52, v11
  0bdc: s_mov_b64 s[30:31], exec
  0be0: s_waitcnt lgkmcnt(0)
  0be4: buffer_load_dwordx3 v[53:55], v37, s[0:3], 0 idxen
  0bec: buffer_load_dwordx3 v[43:45], v37, s[0:3], 0 idxen offset:12
  0bf4: s_waitcnt vmcnt(0)
  0bf8: v_mul_legacy_f32_e32 v40, v54, v44
  0bfc: v_fmac_f32_e32 v40, v53, v43
  0c00: v_fmac_f32_e32 v40, v55, v45
  0c04: v_fma_f32 v41, v44, -v40, v54
  0c0c: v_fma_f32 v47, v43, -v40, v53
  0c14: v_fma_f32 v40, v45, -v40, v55
  0c1c: v_mul_legacy_f32_e32 v46, v41, v41
  0c20: v_fmac_f32_e32 v46, v47, v47
  0c24: v_fmac_f32_e32 v46, v40, v40
  0c28: v_rsq_f32_e32 v48, v46
  0c2c: v_mul_legacy_f32_e32 v49, v47, v48
  0c30: v_mul_legacy_f32_e32 v47, v45, v53
  0c34: v_mul_legacy_f32_e32 v46, v41, v48
  0c38: v_mul_legacy_f32_e32 v41, v44, v55
  0c3c: v_mul_legacy_f32_e32 v40, v40, v48
  0c40: v_fma_f32 v47, v43, v55, -v47
  0c48: v_fma_f32 v41, v45, v54, -v41
  0c50: v_mul_legacy_f32_e32 v54, v43, v54
  0c54: v_mul_legacy_f32_e32 v48, v47, v47
  0c58: v_fma_f32 v53, v44, v53, -v54
  0c60: v_fmac_f32_e32 v48, v41, v41
  0c64: v_fmac_f32_e32 v48, v53, v53
  0c68: v_rsq_f32_e32 v54, v48
  0c6c: v_mul_legacy_f32_e32 v48, v41, v54
  0c70: v_mul_legacy_f32_e32 v47, v47, v54
  0c74: v_mul_legacy_f32_e32 v41, v53, v54
  0c78: v_cmpx_gt_f32_e32 1.0, v42
  0c7c: s_cbranch_execz 43                                   ; -> L_0d2c
  0c80: s_buffer_load_dwordx2 s[32:33], s[16:19], 56
  0c88: s_load_dwordx8 s[8:15], s[4:5], 0x2c0
  0c90: s_mov_b32 s0, 0
  0c94: s_mov_b32 s1, 0xc00000
  0c9c: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  0ca4: s_mov_b32 s3, 0
  0ca8: v_sub_f32_e32 v42, 1.0, v42
  0cac: s_waitcnt lgkmcnt(0)
  0cb0: v_mul_legacy_f32_e32 v50, s33, v3
  0cb4: v_mul_legacy_f32_e32 v51, s33, v4
  0cb8: image_sample_lz v[50:51], [v50,v51], s[8:15], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0cc4: s_waitcnt vmcnt(0)
  0cc8: v_fma_f32 v51, v51, 2.0, -1.0
  0cd0: v_fma_f32 v50, v50, 2.0, -1.0
  0cd8: v_mul_legacy_f32_e32 v51, s32, v51
  0cdc: v_mul_legacy_f32_e32 v50, s32, v50
  0ce0: v_mul_legacy_f32_e32 v52, v51, v47
  0ce4: v_mul_legacy_f32_e32 v53, v51, v48
  0ce8: v_mul_legacy_f32_e32 v51, v51, v41
  0cec: v_fmac_f32_e32 v52, v50, v46
  0cf0: v_fmac_f32_e32 v53, v50, v49
  0cf4: v_fmac_f32_e32 v51, v50, v40
  0cf8: v_fma_f32 v54, v52, v42, v12
  0d00: v_fma_f32 v50, v53, v42, v11
  0d08: v_fma_f32 v42, v51, v42, v10
  0d10: v_mul_legacy_f32_e32 v52, v54, v54
  0d14: v_fmac_f32_e32 v52, v50, v50
  0d18: v_fmac_f32_e32 v52, v42, v42
  0d1c: v_rsq_f32_e32 v53, v52
  0d20: v_mul_legacy_f32_e32 v52, v50, v53
  0d24: v_mul_legacy_f32_e32 v51, v54, v53
  0d28: v_mul_legacy_f32_e32 v50, v42, v53
L_0d2c:
  0d2c: s_mov_b64 exec, s[28:29]
  0d30: v_sub_f32_e32 v38, v38, v51
  0d34: v_sub_f32_e32 v8, v8, v52
  0d38: v_sub_f32_e32 v6, v6, v50
  0d3c: v_cmp_ne_u32_e32 vcc, 0x7ff, v37
  0d44: v_cmp_lt_f32_e64 s[0:1], 0x3ca0a0a1, v35             ; 0x3ca0a0a1=0.01960784f
  0d50: v_fmac_f32_e32 v51, v38, v23
  0d54: v_fmac_f32_e32 v52, v8, v23
  0d58: v_fmac_f32_e32 v50, v6, v23
  0d5c: v_or_b32_e32 v37, 1, v17
  0d60: s_and_b64 s[0:1], s[0:1], vcc
  0d64: v_mul_legacy_f32_e32 v8, v51, v51
  0d68: v_fmac_f32_e32 v8, v52, v52
  0d6c: v_fmac_f32_e32 v8, v50, v50
  0d70: v_rsq_f32_e32 v6, v8
  0d74: v_mul_legacy_f32_e32 v8, v6, v52
  0d78: v_mul_legacy_f32_e32 v38, v6, v51
  0d7c: v_mul_legacy_f32_e32 v6, v6, v50
  0d80: s_and_saveexec_b64 s[8:9], s[0:1]
  0d84: s_cbranch_execz 69                                   ; -> L_0e9c
  0d88: v_fma_f32 v4, v4, 2.0, -1.0
  0d90: v_fma_f32 v3, v3, 2.0, -1.0
  0d98: s_waitcnt lgkmcnt(0)
  0d9c: s_buffer_load_dwordx4 s[0:3], s[16:19], 80
  0da4: v_or_b32_e32 v37, 0x805, v17
  0dac: s_buffer_load_dword s10, s[16:19], 64
  0db4: v_mul_legacy_f32_e32 v36, v4, v4
  0db8: v_mul_legacy_f32_e32 v42, v46, v3
  0dbc: v_mul_legacy_f32_e32 v17, v49, v3
  0dc0: v_fmac_f32_e32 v36, v3, v3
  0dc4: v_fmac_f32_e32 v42, v47, v4
  0dc8: v_mul_legacy_f32_e32 v3, v40, v3
  0dcc: v_fmac_f32_e32 v17, v48, v4
  0dd0: v_sqrt_f32_e32 v36, v36
  0dd4: v_mul_legacy_f32_e32 v46, v42, v42
  0dd8: v_fmac_f32_e32 v3, v41, v4
  0ddc: v_fmac_f32_e32 v46, v17, v17
  0de0: s_waitcnt lgkmcnt(0)
  0de4: v_mul_legacy_f32_e64 v36, s0, v36 clamp
  0dec: v_fmac_f32_e32 v46, v3, v3
  0df0: v_log_f32_e32 v36, v36
  0df4: v_rsq_f32_e32 v4, v46
  0df8: v_mul_legacy_f32_e32 v36, s2, v36
  0dfc: v_fma_f32 v17, -v17, v4, -v43
  0e04: v_exp_f32_e32 v36, v36
  0e08: v_fma_f32 v3, -v3, v4, -v45
  0e10: v_mul_legacy_f32_e32 v40, s1, v17
  0e14: v_fmac_f32_e32 v43, s1, v17
  0e18: v_fma_f32 v17, -v42, v4, -v44
  0e20: v_mul_legacy_f32_e32 v4, s1, v3
  0e24: v_fmac_f32_e32 v45, s1, v3
  0e28: v_fmac_f32_e64 v43, -v36, v40
  0e30: v_mul_legacy_f32_e32 v40, s1, v17
  0e34: v_fmac_f32_e32 v44, s1, v17
  0e38: v_fmac_f32_e64 v45, -v36, v4
  0e40: v_fmac_f32_e64 v44, -v36, v40
  0e48: v_mov_b32_e32 v36, s10
  0e4c: v_mul_legacy_f32_e32 v17, v44, v44
  0e50: v_fmac_f32_e32 v17, v43, v43
  0e54: v_fmac_f32_e32 v17, v45, v45
  0e58: v_rsq_f32_e32 v3, v17
  0e5c: v_fma_f32 v17, v44, v3, -v12
  0e64: v_fma_f32 v4, v43, v3, -v11
  0e6c: v_fmac_f32_e32 v12, v17, v35
  0e70: v_fma_f32 v17, v45, v3, -v10
  0e78: v_fmac_f32_e32 v11, v4, v35
  0e7c: v_mul_legacy_f32_e32 v4, v12, v12
  0e80: v_fmac_f32_e32 v10, v17, v35
  0e84: v_fmac_f32_e32 v4, v11, v11
  0e88: v_fmac_f32_e32 v4, v10, v10
  0e8c: v_rsq_f32_e32 v17, v4
  0e90: v_mul_legacy_f32_e32 v11, v11, v17
  0e94: v_mul_legacy_f32_e32 v12, v12, v17
  0e98: v_mul_legacy_f32_e32 v10, v10, v17
L_0e9c:
  0e9c: s_mov_b64 exec, s[8:9]
  0ea0: v_mov_b32_e32 v17, v37
  0ea4: v_mov_b32_e32 v44, v23
  0ea8: v_mov_b32_e32 v35, 0
L_0eac:
  0eac: s_mov_b64 exec, s[22:23]
  0eb0: v_mov_b32_e32 v3, 0
L_0eb4:
  0eb4: s_andn2_b64 exec, s[20:21], exec
  0eb8: s_cbranch_execz 42                                   ; -> L_0f64
  0ebc: s_waitcnt vmcnt(0)
  0ec0: v_mul_legacy_f32_e32 v3, 0x437f0000, v40             ; 0x437f0000=255f
  0ec8: v_cmp_ne_u32_e32 vcc, 0, v5
  0ecc: v_or_b32_e32 v17, 16, v17
  0ed0: v_mov_b32_e32 v39, 0
  0ed4: s_mov_b64 s[0:1], exec
  0ed8: v_cvt_u32_f32_e32 v4, v3
  0edc: v_cndmask_b32_e32 v3, 0, v23, vcc
  0ee0: v_and_or_b32 v4, v4, 0x80, v5
  0eec: v_cmpx_ne_u32_e32 0, v4
  0ef0: v_mul_legacy_f32_e32 v4, 0x437f0000, v37             ; 0x437f0000=255f
  0ef8: v_cvt_u32_f32_e32 v4, v4
  0efc: v_bfe_u32 v39, v4, 6, 1
  0f04: s_mov_b64 exec, s[0:1]
  0f08: v_mov_b32_e32 v44, 0
  0f0c: s_and_saveexec_b64 s[0:1], vcc
  0f10: s_cbranch_execz 17                                   ; -> L_0f58
  0f14: v_sub_f32_e32 v4, v38, v12
  0f18: v_sub_f32_e32 v8, v8, v11
  0f1c: v_sub_f32_e32 v6, v6, v10
  0f20: v_mov_b32_e32 v44, v23
  0f24: v_fma_f32 v4, v3, v4, v12
  0f2c: v_fma_f32 v8, v3, v8, v11
  0f34: v_fma_f32 v3, v3, v6, v10
  0f3c: v_mul_legacy_f32_e32 v35, v4, v4
  0f40: v_fmac_f32_e32 v35, v8, v8
  0f44: v_fmac_f32_e32 v35, v3, v3
  0f48: v_rsq_f32_e32 v6, v35
  0f4c: v_mul_legacy_f32_e32 v8, v6, v8
  0f50: v_mul_legacy_f32_e32 v38, v6, v4
  0f54: v_mul_legacy_f32_e32 v6, v6, v3
L_0f58:
  0f58: s_mov_b64 exec, s[0:1]
  0f5c: v_mov_b32_e32 v35, 0
  0f60: v_mov_b32_e32 v3, v43
L_0f64:
  0f64: s_mov_b64 exec, s[20:21]
  0f68: v_and_or_b32 v4, v17, 0x400, v5
  0f74: v_cmp_ne_u32_e64 s[0:1], 0, v39
  0f7c: v_cmp_ne_u32_e32 vcc, 0, v4
  0f80: s_and_b64 s[0:1], vcc, s[0:1]
  0f84: s_and_saveexec_b64 s[0:1], s[0:1]
  0f88: s_cbranch_execz 13                                   ; -> L_0fc0
  0f8c: v_sub_f32_e32 v23, v38, v12
  0f90: v_sub_f32_e32 v5, v8, v11
  0f94: v_fmac_f32_e32 v12, v44, v23
  0f98: v_sub_f32_e32 v23, v6, v10
  0f9c: v_fmac_f32_e32 v11, v44, v5
  0fa0: v_mul_legacy_f32_e32 v5, v12, v12
  0fa4: v_fmac_f32_e32 v10, v44, v23
  0fa8: v_fmac_f32_e32 v5, v11, v11
  0fac: v_fmac_f32_e32 v5, v10, v10
  0fb0: v_rsq_f32_e32 v5, v5
  0fb4: v_mul_legacy_f32_e32 v11, v5, v11
  0fb8: v_mul_legacy_f32_e32 v12, v5, v12
  0fbc: v_mul_legacy_f32_e32 v10, v5, v10
L_0fc0:
  0fc0: s_mov_b64 exec, s[26:27]
  0fc4: v_mov_b32_e32 v38, v3
L_0fc8:
  0fc8: s_mov_b64 exec, s[24:25]
  0fcc: v_mov_b32_e32 v3, 0
  0fd0: v_and_b32_e32 v23, 7, v13
  0fd4: v_mov_b32_e32 v6, 0
  0fd8: s_mov_b64 s[66:67], exec
  0fdc: v_mov_b32_e32 v4, v3
  0fe0: v_mov_b32_e32 v5, v3
  0fe4: v_mov_b32_e32 v8, v3
  0fe8: v_cmpx_ne_u32_e32 7, v23
  0fec: s_cbranch_execz 0x1b5c                               ; -> L_7d60
  0ff0: s_load_dwordx8 s[8:15], s[4:5], 0x4a0
  0ff8: v_and_b32_e32 v3, 0x490, v17
  1000: s_mov_b64 s[68:69], exec
  1004: v_cmpx_eq_u32_e32 0, v3
  1008: s_cbranch_execz 0xdb4                                ; -> L_46dc
  100c: s_load_dwordx4 s[0:3], s[80:81], null
  1014: s_mov_b64 s[74:75], exec
  1018: s_waitcnt lgkmcnt(0)
  101c: s_buffer_load_dwordx4 s[0:3], s[0:3], 0x110
  1024: s_waitcnt lgkmcnt(0)
  1028: v_mul_legacy_f32_e32 v6, s1, v12
  102c: v_fma_f32 v3, v11, -s0, -v6
  1034: v_mov_b32_e32 v6, 0
  1038: v_fmac_f32_e64 v3, -v10, s2
  1040: v_add_f32_e32 v37, 0x3c23d70a, v3                    ; 0x3c23d70a=0.01f
  1048: v_mov_b32_e32 v3, 0
  104c: v_mov_b32_e32 v4, v3
  1050: v_mov_b32_e32 v5, v3
  1054: v_mov_b32_e32 v8, v3
  1058: v_cmpx_le_f32_e32 0, v37
  105c: s_cbranch_execz 0xd9e                                ; -> L_46d8
  1060: s_nop 0
  1064: s_nop 0
  1068: s_nop 0
  106c: image_load v3, [v22,v21], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1078: s_load_dwordx4 s[0:3], s[80:81], 0x120
  1080: v_nop
  1084: s_buffer_load_dword s8, s[48:51], 8
  108c: v_lshrrev_b32_e32 v4, 6, v17
  1090: v_cmp_eq_f32_e32 vcc, 0, v36
  1094: v_mov_b32_e32 v8, 1.0
  1098: v_and_b32_e32 v4, 1, v4
  109c: s_waitcnt lgkmcnt(0)
  10a0: s_buffer_load_dword s20, s[0:3], 0x118
  10a8: s_buffer_load_dwordx4 s[52:55], s[0:3], 48
  10b0: s_mov_b32 null, 0
  10b4: v_cmp_eq_u32_e64 s[0:1], 1, v4
  10bc: s_and_b64 vcc, vcc, s[0:1]
  10c0: s_waitcnt lgkmcnt(0)
  10c4: s_lshr_b32 s2, s20, 1
  10c8: s_and_b32 s2, 1, s2
  10cc: s_cmp_eq_u32 s2, 1
  10d0: s_cselect_b64 s[78:79], exec, 0
  10d4: s_waitcnt vmcnt(0)
  10d8: v_sub_f32_e32 v3, v34, v3
  10dc: v_rcp_f32_e32 v3, v3
  10e0: v_mul_legacy_f32_e32 v3, s8, v3
  10e4: v_cndmask_b32_e32 v34, v2, v3, vcc
  10e8: s_andn2_b64 vcc, exec, s[72:73]
  10ec: v_fma_f32 v39, v34, v28, s52
  10f4: v_fma_f32 v40, v34, v25, s53
  10fc: v_fma_f32 v41, v34, v26, s54
  1104: s_cbranch_vccz 76                                    ; -> L_1238
  1108: s_load_dwordx4 s[16:19], s[4:5], 0x120
  1110: s_load_dwordx4 s[0:3], s[80:81], 0xe0
  1118: v_mov_b32_e32 v3, 0
  111c: v_mov_b32_e32 v37, 1.0
  1120: s_waitcnt lgkmcnt(0)
  1124: s_buffer_load_dwordx2 s[16:17], s[16:19], 0x244
  112c: s_buffer_load_dwordx8 s[8:15], s[0:3], 0x210
  1134: s_buffer_load_dwordx4 s[0:3], s[0:3], 0x230
  113c: s_waitcnt lgkmcnt(0)
  1140: v_mul_legacy_f32_e32 v4, s8, v39
  1144: v_mul_legacy_f32_e32 v5, s12, v39
  1148: v_mul_legacy_f32_e32 v6, s0, v39
  114c: v_fmac_f32_e32 v4, s9, v40
  1150: v_fmac_f32_e32 v5, s13, v40
  1154: v_fmac_f32_e32 v6, s1, v40
  1158: v_fmac_f32_e32 v4, s10, v41
  115c: v_fmac_f32_e32 v5, s14, v41
  1160: v_fmac_f32_e32 v6, s2, v41
  1164: v_add_f32_e32 v8, s11, v4
  1168: v_add_f32_e32 v36, s15, v5
  116c: v_add_f32_e32 v6, s3, v6
  1170: v_fma_f32 v4, v8, 2.0, -1.0
  1178: v_fma_f32 v5, v36, 2.0, -1.0
  1180: s_mov_b32 null, 0
  1184: v_cmp_le_f32_e64 s[0:1], |v4|, 1.0
  118c: v_cmp_le_f32_e64 s[2:3], |v5|, 1.0
  1194: v_and_b32_e32 v42, 0x7fffffff, v4
  119c: v_and_b32_e32 v43, 0x7fffffff, v5
  11a4: v_mov_b32_e32 v4, v3
  11a8: v_mov_b32_e32 v5, v3
  11ac: s_and_b64 s[0:1], s[0:1], s[2:3]
  11b0: s_and_saveexec_b64 s[18:19], s[0:1]
  11b4: s_cbranch_execz 19                                   ; -> L_1204
  11b8: s_load_dwordx8 s[8:15], s[4:5], 0x4e0
  11c0: v_mov_b32_e32 v3, 1.0
  11c4: s_movk_i32 s0, 0x92
  11c8: s_mov_b32 s1, 0xc00000
  11d0: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  11d8: s_mov_b32 s3, 0
  11dc: s_waitcnt lgkmcnt(0)
  11e0: image_sample_l v[3:5], [v8,v36,v3], s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  11ec: v_max_f32_e32 v8, v42, v43
  11f0: v_add_f32_e32 v8, 0xbf666666, v8                     ; 0xbf666666=-0.9f
  11f8: v_mul_legacy_f32_e64 v37, 0x41200000, v8 clamp       ; 0x41200000=10f
L_1204:
  1204: s_mov_b64 exec, s[18:19]
  1208: s_waitcnt vmcnt(0)
  120c: v_fma_f32 v3, v4, v6, -v3
  1214: v_max_f32_e32 v3, 0, v3
  1218: v_min_f32_e32 v3, v5, v3
  121c: v_mul_legacy_f32_e32 v3, 0xbfb8aa3b, v3              ; 0xbfb8aa3b=-1.442695f
  1224: v_exp_f32_e32 v3, v3
  1228: v_add_f32_e64 v8, v3, s17 clamp
  1230: v_sub_f32_e32 v3, s16, v8
  1234: v_fmac_f32_e32 v8, v3, v37
L_1238:
  1238: s_and_b32 s89, s20, 2
  123c: s_load_dwordx4 s[20:23], s[4:5], 0x140
  1244: s_load_dwordx8 s[8:15], s[4:5], 0x5e0
  124c: v_cvt_i32_f32_e32 v36, v24
  1250: v_cvt_i32_f32_e32 v37, v29
  1254: v_mov_b32_e32 v4, 0
  1258: s_load_dwordx4 s[16:19], s[80:81], 0xe0
  1260: v_mul_legacy_f32_e32 v6, v34, v31
  1264: v_and_b32_e32 v3, 63, v36
  1268: v_and_b32_e32 v5, 63, v37
  126c: v_cmp_lt_f32_e64 s[0:1], 0, v38
  1274: v_cmp_eq_u32_e32 vcc, 0, v23
  1278: v_mul_legacy_f32_e32 v38, v34, v32
  127c: v_mul_legacy_f32_e32 v32, v34, v33
  1280: s_waitcnt lgkmcnt(0)
  1284: s_buffer_load_dword s54, s[20:23], 0x5f0
  128c: image_load v3, [v3,v5,v4], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  1298: s_waitcnt lgkmcnt(0)
  129c: s_and_b32 s2, s54, 63
  12a0: v_cvt_f32_ubyte0_e32 v5, s2
  12a4: s_buffer_load_dwordx2 s[52:53], s[16:19], 0x88
  12ac: s_buffer_load_dword s2, s[16:19], 0x1c4
  12b4: s_waitcnt lgkmcnt(0)
  12b8: s_cmp_lg_u32 s2, 0
  12bc: s_cselect_b64 s[84:85], exec, 0
  12c0: s_cmp_lg_u32 s52, 0
  12c4: s_cselect_b64 s[82:83], exec, 0
  12c8: s_and_b64 s[2:3], vcc, s[0:1]
  12cc: s_waitcnt vmcnt(0)
  12d0: v_fmac_f32_e32 v3, 0x3f1e377a, v5                    ; 0x3f1e377a=0.618034f
  12d8: v_fract_f32_e32 v24, v3
  12dc: v_trunc_f32_e32 v3, v24
  12e0: v_sub_f32_e32 v3, v24, v3
  12e4: v_sin_f32_e32 v29, v3
  12e8: v_cos_f32_e32 v31, v3
  12ec: v_mov_b32_e32 v3, v4
  12f0: s_and_saveexec_b64 s[2:3], s[2:3]
  12f4: s_cbranch_execz 20                                   ; -> L_1348
  12f8: s_load_dwordx4 s[8:11], s[4:5], 96
  1300: s_load_dwordx4 s[12:15], s[4:5], 0x260
  1308: s_waitcnt lgkmcnt(0)
  130c: buffer_load_dword v3, v30, s[12:15], 0 idxen offset:12
  1314: s_waitcnt vmcnt(0)
  1318: v_lshrrev_b32_e32 v3, 16, v3
  131c: buffer_load_dword v3, v3, s[8:11], 0 idxen offset:24
  1324: s_waitcnt vmcnt(0)
  1328: v_and_b32_e32 v4, 0x300000, v3
  1330: v_bfe_u32 v3, v3, 20, 1
  1338: v_cmp_eq_u32_e32 vcc, 0x200000, v4
  1340: v_cndmask_b32_e64 v4, 0, 1, vcc
L_1348:
  1348: s_mov_b64 exec, s[2:3]
  134c: s_load_dwordx4 s[8:11], s[80:81], 0xe0
  1354: v_cmp_ne_u32_e64 s[2:3], 0, v3
  135c: v_mov_b32_e32 v30, 0
  1360: v_mov_b32_e32 v3, 1.0
  1364: s_waitcnt lgkmcnt(0)
  1368: s_buffer_load_dword s8, s[8:11], 60
  1370: s_waitcnt lgkmcnt(0)
  1374: s_cmp_lg_u32 s8, 0
  1378: s_cbranch_scc0 0x4ad                                 ; -> L_2630
  137c: s_load_dwordx4 s[60:63], s[80:81], 0xe0
  1384: v_mul_legacy_f32_e32 v5, v12, v25
  1388: v_cmp_ne_u32_e32 vcc, 6, v27
  138c: v_fma_f32 v5, v11, -v28, -v5
  1394: v_fmac_f32_e64 v5, -v10, v26
  139c: v_mul_legacy_f32_e32 v3, v5, v35
  13a0: v_mul_legacy_f32_e64 v5, s88, -0.5
  13a8: s_waitcnt lgkmcnt(0)
  13ac: s_buffer_load_dwordx8 s[12:19], s[60:63], 80
  13b4: s_buffer_load_dwordx4 s[56:59], s[60:63], 0x150
  13bc: s_waitcnt lgkmcnt(0)
  13c0: v_cmp_ne_u32_e64 s[14:15], 0, v4
  13c8: v_mul_legacy_f32_e64 v4, s88, 0.5
  13d0: v_med3_f32 v3, v3, v5, v4
  13d8: v_min_f32_e64 v4, |v35|, v4 div:2
  13e0: v_cndmask_b32_e32 v26, 0, v4, vcc
  13e4: s_and_b64 vcc, exec, s[84:85]
  13e8: v_fmac_f32_e64 v26, 0x3fc00000, |v3|                 ; 0x3fc00000=1.5f
  13f4: v_fma_f32 v3, -s71, v24, 0.5
  13fc: v_mov_b32_e32 v30, s16
  1400: v_mul_legacy_f32_e64 v55, 0x3e800000, s59            ; 0x3e800000=0.25f
  140c: v_fma_f32 v4, s16, -s58, v3
  1414: v_fma_f32 v5, s17, -s58, v3
  141c: v_fma_f32 v33, s18, -s58, v3
  1424: s_buffer_load_dwordx16 s[16:31], s[60:63], 0x90
  142c: s_buffer_load_dwordx16 s[32:47], s[60:63], 0xd0
  1434: s_waitcnt lgkmcnt(0)
  1438: v_fma_f32 v25, s16, v6, s32
  1440: v_fma_f32 v27, s17, v38, s33
  1448: v_fma_f32 v28, s18, v32, s34
  1450: v_max_f32_e64 v3, |v25|, |v27|
  1458: s_cbranch_vccz 8                                     ; -> L_147c
  145c: v_add_f32_e32 v35, -0.5, v28
  1460: v_add_f32_e64 v35, 0xbecccccd, |v35|                 ; 0xbecccccd=-0.4f
  146c: v_max_f32_e32 v35, 0, v35
  1470: v_mul_legacy_f32_e32 v35, 0x40a00001, v35            ; 0x40a00001=5f
  1478: v_max_f32_e32 v3, v35, v3
L_147c:
  147c: v_mov_b32_e32 v46, 8
  1480: s_mov_b64 s[12:13], exec
  1484: v_cmpx_lt_f32_e32 v3, v4
  1488: s_cbranch_execz 29                                   ; -> L_1500
  148c: s_load_dwordx4 s[8:11], s[4:5], 0x140
  1494: v_mov_b32_e32 v4, -1
  1498: s_waitcnt lgkmcnt(0)
  149c: s_buffer_load_dword s8, s[8:11], 0x52c
  14a4: s_waitcnt lgkmcnt(0)
  14a8: s_cmp_lg_u32 s8, 1.0
  14ac: s_cbranch_scc0 17                                    ; -> L_14f4
  14b0: v_cvt_u32_f32_e32 v4, s64
  14b4: s_load_dwordx4 s[8:11], s[4:5], 0x220
  14bc: v_mul_lo_u32 v4, v4, v37
  14c4: v_add_nc_u32_e32 v4, v4, v36
  14c8: v_lshrrev_b32_e32 v35, 5, v4
  14cc: v_lshlrev_b32_e64 v4, v4, 1
  14d4: s_waitcnt lgkmcnt(0)
  14d8: buffer_load_dword v35, v35, s[8:11], 0 idxen
  14e0: s_waitcnt vmcnt(0)
  14e4: v_and_b32_e32 v4, v4, v35
  14e8: v_cmp_ne_u32_e32 vcc, 0, v4
  14ec: v_cndmask_b32_e64 v4, 0, -1, vcc
L_14f4:
  14f4: v_cmp_eq_u32_e32 vcc, -1, v4
  14f8: v_cndmask_b32_e64 v46, 8, 9, vcc
L_1500:
  1500: s_mov_b64 exec, s[12:13]
  1504: v_fma_f32 v35, s20, v6, s36
  150c: v_fma_f32 v42, s21, v38, s37
  1514: v_fma_f32 v43, s22, v32, s38
  151c: s_and_b64 vcc, exec, s[84:85]
  1520: v_max_f32_e64 v4, |v35|, |v42|
  1528: s_cbranch_vccz 8                                     ; -> L_154c
  152c: v_add_f32_e32 v44, -0.5, v43
  1530: v_add_f32_e64 v44, 0xbecccccd, |v44|                 ; 0xbecccccd=-0.4f
  153c: v_max_f32_e32 v44, 0, v44
  1540: v_mul_legacy_f32_e32 v44, 0x40a00001, v44            ; 0x40a00001=5f
  1548: v_max_f32_e32 v4, v44, v4
L_154c:
  154c: v_fma_f32 v44, s25, v38, s41
  1554: v_fma_f32 v45, s24, v6, s40
  155c: v_cmp_lt_f32_e32 vcc, v4, v5
  1560: v_or_b32_e32 v47, 2, v46
  1564: v_max_f32_e64 v5, |v45|, |v44|
  156c: v_cndmask_b32_e32 v50, v46, v47, vcc
  1570: v_fma_f32 v46, s26, v32, s42
  1578: s_and_b64 vcc, exec, s[84:85]
  157c: s_cbranch_vccz 8                                     ; -> L_15a0
  1580: v_add_f32_e32 v47, -0.5, v46
  1584: v_add_f32_e64 v47, 0xbecccccd, |v47|                 ; 0xbecccccd=-0.4f
  1590: v_max_f32_e32 v47, 0, v47
  1594: v_mul_legacy_f32_e32 v47, 0x40a00001, v47            ; 0x40a00001=5f
  159c: v_max_f32_e32 v5, v47, v5
L_15a0:
  15a0: v_mov_b32_e32 v47, s46
  15a4: v_fma_f32 v48, s29, v38, s45
  15ac: v_fma_f32 v49, s28, v6, s44
  15b4: v_or_b32_e32 v38, 4, v50
  15b8: v_cmp_lt_f32_e32 vcc, v5, v33
  15bc: v_fmac_f32_e32 v47, s30, v32
  15c0: v_max_f32_e64 v6, |v49|, |v48|
  15c8: v_cndmask_b32_e32 v33, v50, v38, vcc
  15cc: s_and_b64 vcc, exec, s[84:85]
  15d0: s_cbranch_vccz 8                                     ; -> L_15f4
  15d4: v_add_f32_e32 v32, -0.5, v47
  15d8: v_add_f32_e64 v32, 0xbecccccd, |v32|                 ; 0xbecccccd=-0.4f
  15e4: v_max_f32_e32 v32, 0, v32
  15e8: v_mul_legacy_f32_e32 v32, 0x40a00001, v32            ; 0x40a00001=5f
  15f0: v_max_f32_e32 v6, v32, v6
L_15f4:
  15f4: s_load_dwordx4 s[20:23], s[80:81], null
  15fc: s_load_dwordx4 s[16:19], s[80:81], 0xe0
  1604: v_ffbl_b32_e32 v32, v33
  1608: v_add_f32_e32 v33, 0xc20c0000, v34                   ; 0xc20c0000=-35f
  1610: s_load_dwordx4 s[28:31], s[80:81], 0x120
  1618: v_rcp_f32_e32 v52, s56
  161c: v_add_nc_u32_e32 v38, 9, v32
  1620: v_mul_legacy_f32_e64 v51, 0xbd4ccccd, v33 clamp      ; 0xbd4ccccd=-0.05f
  162c: v_cmp_eq_u32_e64 s[10:11], 1, v32
  1634: v_cmp_eq_u32_e64 s[12:13], 2, v32
  163c: v_cvt_f32_i32_e32 v50, v32
  1640: v_cmp_eq_u32_e32 vcc, 3, v32
  1644: v_cndmask_b32_e64 v28, v28, v43, s[10:11]
  164c: v_cndmask_b32_e64 v25, v25, v35, s[10:11]
  1654: v_cndmask_b32_e64 v27, v27, v42, s[10:11]
  165c: v_add_f32_e32 v35, 0.5, v50
  1660: v_cndmask_b32_e64 v42, v28, v46, s[12:13]
  1668: s_waitcnt lgkmcnt(0)
  166c: s_buffer_load_dwordx4 s[32:35], s[20:23], 0x110
  1674: buffer_load_dword v33, v38, s[16:19], 0 idxen offset:8
  167c: s_buffer_load_dwordx8 s[20:27], s[16:19], 0x110
  1684: v_cndmask_b32_e64 v25, v25, v45, s[12:13]
  168c: s_waitcnt lgkmcnt(0)
  1690: s_buffer_load_dword s35, s[28:31], 0x124
  1698: s_buffer_load_dwordx4 s[28:31], s[16:19], 0x130
  16a0: v_cndmask_b32_e64 v27, v27, v44, s[12:13]
  16a8: s_mov_b32 null, 0
  16ac: v_cmp_eq_u32_e64 s[16:17], 0, v32
  16b4: v_add_f32_e32 v32, v50, v50
  16b8: v_cndmask_b32_e32 v25, v25, v49, vcc
  16bc: v_mov_b32_e32 v38, v24
  16c0: v_cndmask_b32_e32 v43, v27, v48, vcc
  16c4: v_cndmask_b32_e32 v27, v42, v47, vcc
  16c8: v_fma_f32 v32, v32, v51, 1.0
  16d0: v_add_f32_e32 v25, 0.5, v25
  16d4: v_add_f32_e32 v35, v35, v43
  16d8: v_rcp_f32_e32 v46, v32
  16dc: v_mul_legacy_f32_e32 v28, s33, v12
  16e0: v_mov_b32_e32 v44, s25
  16e4: v_mov_b32_e32 v45, s21
  16e8: s_waitcnt lgkmcnt(0)
  16ec: s_cmp_lg_u32 s35, 0
  16f0: v_fmac_f32_e32 v28, s32, v11
  16f4: v_mov_b32_e32 v42, s29
  16f8: v_cndmask_b32_e64 v44, s24, v44, s[10:11]
  1700: v_cndmask_b32_e64 v45, s20, v45, s[10:11]
  1708: v_mul_legacy_f32_e32 v43, v46, v26
  170c: v_fmac_f32_e32 v28, s34, v10
  1710: v_cndmask_b32_e64 v32, s28, v42, s[10:11]
  1718: v_cndmask_b32_e64 v42, v44, s26, s[12:13]
  1720: v_cndmask_b32_e64 v44, v45, s22, s[12:13]
  1728: v_mul_legacy_f32_e32 v26, 0x3e800000, v35            ; 0x3e800000=0.25f
  1730: v_add_f32_e64 v45, v28, 1.0 clamp
  1738: v_cndmask_b32_e64 v47, v32, s30, s[12:13]
  1740: v_cndmask_b32_e64 v42, v42, s27, vcc
  1748: v_cndmask_b32_e64 v32, v44, s23, vcc
  1750: v_cmp_lt_f32_e64 s[8:9], 0, v28
  1758: v_mul_legacy_f32_e32 v44, v45, v52
  175c: v_cndmask_b32_e64 v45, v47, s31, vcc
  1764: s_cselect_b64 s[40:41], exec, 0
  1768: s_and_b64 s[14:15], s[14:15], s[8:9]
  176c: v_fma_f32 v42, v44, v42, v32
  1774: s_and_b64 s[14:15], s[16:17], s[14:15]
  1778: v_min_f32_e32 v35, v42, v45
  177c: v_mov_b32_e32 v42, v32
  1780: s_waitcnt vmcnt(0)
  1784: v_fmac_f32_e64 v27, -v43, v33
  178c: s_and_saveexec_b64 s[14:15], s[14:15]
  1790: v_sub_f32_e64 v28, 1.0, |v28|
  1798: v_fma_f32 v28, 0x40e00000, v28, 2.0                  ; 0x40e00000=7f
  17a4: v_add_f32_e32 v38, v28, v24
  17a8: v_mul_legacy_f32_e32 v42, v28, v32
  17ac: s_mov_b64 exec, s[14:15]
  17b0: s_load_dwordx4 s[16:19], s[80:81], 0x100
  17b8: s_load_dwordx4 s[20:23], s[4:5], 0x860
  17c0: v_sub_f32_e32 v27, v27, v42
  17c4: v_sub_f32_e32 v28, 1.0, v8
  17c8: v_fmac_f32_e64 v27, -v35, v38
  17d0: v_mul_legacy_f32_e64 v28, 0x3faaaaab, v28 clamp      ; 0x3faaaaab=1.333333f
  17dc: s_waitcnt lgkmcnt(0)
  17e0: s_buffer_load_dwordx4 s[16:19], s[16:19], 0xc0
  17e8: s_buffer_load_dword s42, s[20:23], 0x73c
  17f0: s_buffer_load_dwordx4 s[28:31], s[20:23], 0x740
  17f8: s_waitcnt lgkmcnt(0)
  17fc: v_subrev_f32_e32 v35, s18, v41
  1800: s_and_b32 s18, s42, 3
  1804: s_cmp_lg_u32 s18, 0
  1808: v_cmp_gt_f32_e64 s[14:15], s31, v35
  1810: s_cselect_b64 s[18:19], exec, 0
  1814: s_and_b64 s[14:15], s[14:15], s[18:19]
  1818: s_and_saveexec_b64 s[14:15], s[14:15]
  181c: s_cbranch_execz 0xb4                                 ; -> L_1af0
  1820: s_load_dwordx4 s[20:23], s[4:5], 0x860
  1828: v_mov_b32_e32 v41, s30
  182c: v_mov_b32_e32 v43, s29
  1830: v_mov_b32_e32 v45, s28
  1834: s_and_b32 s18, s42, 8
  1838: s_cmp_lg_u32 s18, 0
  183c: s_waitcnt lgkmcnt(0)
  1840: s_buffer_load_dwordx4 s[32:35], s[20:23], 0x730
  1848: s_waitcnt lgkmcnt(0)
  184c: v_mov_b32_e32 v38, s34
  1850: v_mov_b32_e32 v42, s33
  1854: v_mov_b32_e32 v44, s32
  1858: s_cbranch_scc0 0x6e                                  ; -> L_1a14
  185c: v_subrev_f32_e32 v42, s16, v39
  1860: v_subrev_f32_e32 v43, s17, v40
  1864: s_load_dwordx4 s[16:19], s[4:5], 0x8a0
  186c: s_movk_i32 s44, 0x92
  1870: s_mov_b32 s45, 0xc00000
  1878: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  1880: s_mov_b32 s47, 0
  1884: s_waitcnt lgkmcnt(0)
  1888: s_buffer_load_dwordx8 s[16:23], s[16:19], null
  1890: s_waitcnt lgkmcnt(0)
  1894: v_mul_legacy_f32_e64 v40, s22, 0.5
  189c: v_mul_legacy_f32_e64 v41, s23, 0.5
  18a4: v_fma_f32 v44, -0.5, s22, v42
  18ac: v_fma_f32 v45, -0.5, s23, v43
  18b4: v_rcp_f32_e32 v38, s22
  18b8: v_subrev_f32_e32 v44, s20, v44
  18bc: v_subrev_f32_e32 v45, s21, v45
  18c0: v_rcp_f32_e32 v40, v40
  18c4: v_rcp_f32_e32 v41, v41
  18c8: v_mul_legacy_f32_e64 v40, |v44|, v40 clamp
  18d0: v_rcp_f32_e32 v39, s23
  18d4: v_mul_legacy_f32_e64 v41, |v45|, v41 clamp
  18dc: v_rcp_f32_e32 v45, s18
  18e0: v_max_f32_e32 v46, v40, v41
  18e4: v_subrev_f32_e32 v40, s20, v42
  18e8: v_subrev_f32_e32 v41, s21, v43
  18ec: s_load_dwordx8 s[20:27], s[4:5], 0x4c0
  18f4: v_rcp_f32_e32 v44, s19
  18f8: v_subrev_f32_e32 v42, s16, v42
  18fc: v_mul_legacy_f32_e32 v47, v40, v38
  1900: v_fma_f32 v48, -v41, v39, 1.0
  1908: v_subrev_f32_e32 v43, s17, v43
  190c: v_mul_legacy_f32_e32 v49, v42, v45
  1910: v_add_f32_e32 v46, 0xbf4ccccd, v46                   ; 0xbf4ccccd=-0.8f
  1918: v_fma_f32 v50, -v43, v44, 1.0
  1920: v_mul_legacy_f32_e64 v46, 0x40a00001, v46 clamp      ; 0x40a00001=5f
  192c: v_madak_f32 v51, -2.0, v46, 0x40400000               ; 0x40400000=3f
  1934: v_mul_legacy_f32_e32 v46, v46, v46
  1938: s_waitcnt lgkmcnt(0)
  193c: image_sample_lz v[38:41], [v47,v48], s[20:27], s[44:47] dmask:0xf dim:SQ_RSRC_IMG_2D
  1948: v_nop
  194c: s_load_dwordx8 s[16:23], s[4:5], 0x380
  1954: v_mul_legacy_f32_e32 v46, v46, v51
  1958: s_waitcnt lgkmcnt(0)
  195c: image_sample_lz v[42:45], [v49,v50], s[16:23], s[44:47] dmask:0xf dim:SQ_RSRC_IMG_2D
  1968: v_nop
  196c: s_load_dwordx8 s[16:23], s[4:5], 0x720
  1974: s_waitcnt vmcnt(0)
  1978: v_sub_f32_e32 v42, v42, v38
  197c: v_sub_f32_e32 v43, v43, v39
  1980: v_sub_f32_e32 v44, v44, v40
  1984: v_sub_f32_e32 v45, v45, v41
  1988: v_fma_f32 v51, v46, v42, v38
  1990: v_fma_f32 v52, v46, v43, v39
  1998: v_fma_f32 v53, v46, v44, v40
  19a0: v_fma_f32 v54, v46, v45, v41
  19a8: s_waitcnt lgkmcnt(0)
  19ac: image_sample_lz v[38:41], [v47,v48], s[16:23], s[44:47] dmask:0xf dim:SQ_RSRC_IMG_2D
  19b8: v_nop
  19bc: s_load_dwordx8 s[16:23], s[4:5], 0x340
  19c4: s_waitcnt lgkmcnt(0)
  19c8: image_sample_lz v[42:45], [v49,v50], s[16:23], s[44:47] dmask:0xf dim:SQ_RSRC_IMG_2D
  19d4: s_waitcnt vmcnt(0)
  19d8: v_sub_f32_e32 v43, v43, v39
  19dc: v_sub_f32_e32 v44, v44, v40
  19e0: v_sub_f32_e32 v45, v45, v41
  19e4: v_sub_f32_e32 v42, v42, v38
  19e8: v_fmac_f32_e32 v39, v46, v43
  19ec: v_fmac_f32_e32 v40, v46, v44
  19f0: v_fmac_f32_e32 v41, v46, v45
  19f4: v_fma_f32 v47, v46, v42, v38
  19fc: v_mul_legacy_f32_e32 v44, v51, v54
  1a00: v_mul_legacy_f32_e32 v42, v52, v54
  1a04: v_mul_legacy_f32_e32 v38, v53, v54
  1a08: v_mul_legacy_f32_e32 v43, v39, v41
  1a0c: v_mul_legacy_f32_e32 v45, v47, v41
  1a10: v_mul_legacy_f32_e32 v41, v40, v41
L_1a14:
  1a14: s_and_b32 s16, s42, 40
  1a18: s_cmp_eq_u32 s16, 40
  1a1c: s_cbranch_scc0 6                                     ; -> L_1a38
  1a20: v_mul_legacy_f32_e32 v44, s32, v44
  1a24: v_mul_legacy_f32_e32 v42, s33, v42
  1a28: v_mul_legacy_f32_e32 v38, s34, v38
  1a2c: v_mul_legacy_f32_e32 v45, s28, v45
  1a30: v_mul_legacy_f32_e32 v43, s29, v43
  1a34: v_mul_legacy_f32_e32 v41, s30, v41
L_1a38:
  1a38: s_and_b32 s16, s42, 16
  1a3c: s_cmp_lg_u32 s16, 0
  1a40: s_cbranch_scc0 18                                    ; -> L_1a8c
  1a44: s_load_dwordx4 s[16:19], s[4:5], 0x860
  1a4c: s_waitcnt lgkmcnt(0)
  1a50: s_buffer_load_dwordx8 s[16:23], s[16:19], 0x700
  1a58: s_waitcnt lgkmcnt(0)
  1a5c: v_sub_f32_e32 v39, s16, v44
  1a60: v_sub_f32_e32 v40, s17, v42
  1a64: v_sub_f32_e32 v46, s18, v38
  1a68: v_sub_f32_e32 v47, s20, v45
  1a6c: v_sub_f32_e32 v48, s21, v43
  1a70: v_sub_f32_e32 v49, s22, v41
  1a74: v_fmac_f32_e32 v44, s19, v39
  1a78: v_fmac_f32_e32 v42, s19, v40
  1a7c: v_fmac_f32_e32 v38, s19, v46
  1a80: v_fmac_f32_e32 v45, s19, v47
  1a84: v_fmac_f32_e32 v43, s19, v48
  1a88: v_fmac_f32_e32 v41, s19, v49
L_1a8c:
  1a8c: s_load_dwordx4 s[16:19], s[80:81], 0xe0
  1a94: v_max_f32_e64 v39, 0x38d1b717, -s70                  ; 0x38d1b717=0.0001f
  1aa0: v_max_f32_e32 v40, v45, v44
  1aa4: v_max_f32_e32 v42, v43, v42
  1aa8: v_max_f32_e32 v38, v41, v38
  1aac: v_sub_f32_e32 v35, s31, v35
  1ab0: v_rcp_f32_e32 v39, v39
  1ab4: v_add_f32_e32 v40, v42, v40
  1ab8: v_add_f32_e32 v38, v40, v38
  1abc: v_mul_legacy_f32_e32 v35, v35, v39
  1ac0: v_mul_legacy_f32_e32 v38, 0xbfb8aa3b, v38            ; 0xbfb8aa3b=-1.442695f
  1ac8: s_waitcnt lgkmcnt(0)
  1acc: s_buffer_load_dword s16, s[16:19], 76
  1ad4: v_max_f32_e32 v35, 0, v35
  1ad8: v_mul_legacy_f32_e32 v35, v38, v35
  1adc: s_waitcnt lgkmcnt(0)
  1ae0: v_mul_legacy_f32_e32 v35, s16, v35
  1ae4: v_exp_f32_e32 v35, v35
  1ae8: v_sub_f32_e32 v35, 1.0, v35
  1aec: v_max_f32_e32 v28, v28, v35
L_1af0:
  1af0: s_mov_b64 exec, s[14:15]
  1af4: s_load_dwordx4 s[24:27], s[80:81], 0xe0
  1afc: s_buffer_load_dwordx8 s[16:23], s[60:63], 80
  1b04: v_max_f32_e64 v28, v28, v28 clamp
  1b0c: v_and_b32_e32 v39, 8, v13
  1b10: s_waitcnt lgkmcnt(0)
  1b14: s_buffer_load_dwordx4 s[24:27], s[24:27], 0x70
  1b1c: v_cndmask_b32_e64 v30, v30, s21, s[10:11]
  1b24: v_fma_f32 v28, s17, v28, s16
  1b2c: v_cndmask_b32_e64 v30, v30, s22, s[12:13]
  1b34: v_cndmask_b32_e64 v38, v30, s23, vcc
  1b3c: s_waitcnt lgkmcnt(0)
  1b40: v_mov_b32_e32 v30, s24
  1b44: v_cndmask_b32_e64 v30, v30, s25, s[10:11]
  1b4c: s_mov_b64 s[10:11], exec
  1b50: v_cndmask_b32_e64 v30, v30, s26, s[12:13]
  1b58: v_cndmask_b32_e64 v30, v30, s27, vcc
  1b60: v_mul_legacy_f32_e32 v35, v28, v30
  1b64: v_mov_b32_e32 v28, 1.0
  1b68: v_cmpx_eq_u32_e32 0, v39
  1b6c: s_cbranch_execz 7                                    ; -> L_1b8c
  1b70: s_load_dwordx8 s[12:19], s[4:5], 0x760
  1b78: s_waitcnt lgkmcnt(0)
  1b7c: s_nop 0
  1b80: image_load v28, [v36,v37], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
L_1b8c:
  1b8c: s_mov_b64 exec, s[10:11]
  1b90: v_mov_b32_e32 v30, 0
  1b94: s_mov_b64 s[10:11], exec
  1b98: s_waitcnt vmcnt(0)
  1b9c: v_cmpx_lt_f32_e32 0, v28
  1ba0: s_cbranch_execz 9                                    ; -> L_1bc8
  1ba4: s_buffer_load_dwordx8 s[12:19], s[60:63], 80
  1bac: s_waitcnt lgkmcnt(0)
  1bb0: v_add_f32_e64 v30, s14, -1.0
  1bb8: v_fma_f32 v30, v30, v28, 1.0
  1bc0: v_mul_legacy_f32_e32 v38, v30, v38
  1bc4: v_mov_b32_e32 v30, v28
L_1bc8:
  1bc8: s_mov_b64 exec, s[10:11]
  1bcc: s_load_dwordx8 s[12:19], s[4:5], 0x420
  1bd4: s_movk_i32 s20, 0x92
  1bd8: s_mov_b32 s21, 0xc00000
  1be0: s_brev_b32 s22, 40
  1be4: s_mov_b32 s23, 0
  1be8: v_cmp_gt_f32_e64 s[10:11], 2.0, v38
  1bf0: s_or_b64 s[10:11], vcc, s[10:11]
  1bf4: s_and_b64 vcc, exec, s[40:41]
  1bf8: v_cndmask_b32_e64 v39, 0, 1, s[10:11]
  1c00: s_waitcnt lgkmcnt(0)
  1c04: image_sample_lz v28, [v25,v26], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1c10: s_cbranch_vccz 30                                    ; -> L_1c8c
  1c14: v_mov_b32_e32 v36, -1
  1c18: s_xor_b64 s[10:11], s[10:11], -1
  1c1c: s_and_saveexec_b64 s[24:25], s[10:11]
  1c20: s_cbranch_execz 22                                   ; -> L_1c7c
  1c24: s_load_dwordx8 s[12:19], s[4:5], 0x520
  1c2c: s_movk_i32 s20, 0x92
  1c30: s_mov_b32 s21, 0xc00000
  1c38: s_brev_b32 s22, 40
  1c3c: s_mov_b32 s23, 0
  1c40: s_waitcnt lgkmcnt(0)
  1c44: image_sample_lz v[36:37], [v25,v26], s[12:19], s[20:23] dmask:0x3 dim:SQ_RSRC_IMG_2D
  1c50: s_waitcnt vmcnt(0)
  1c54: v_sub_f32_e32 v36, v27, v36
  1c58: v_fma_f32 v33, 0.5, v33, v37
  1c60: v_mul_legacy_f32_e32 v36, v36, v35
  1c64: v_cmp_gt_f32_e32 vcc, v27, v33
  1c68: v_cmp_nlt_f32_e64 s[10:11], 2.0, v36
  1c70: s_or_b64 s[10:11], s[10:11], vcc
  1c74: v_cndmask_b32_e64 v36, 0, -1, s[10:11]
L_1c7c:
  1c7c: s_mov_b64 exec, s[24:25]
  1c80: v_cmp_eq_u32_e32 vcc, -1, v36
  1c84: v_cndmask_b32_e64 v39, 0, 1, vcc
L_1c8c:
  1c8c: v_nop
  1c90: s_load_dwordx8 s[12:19], s[4:5], 0x360
  1c98: v_add_f32_e32 v33, v29, v29
  1c9c: v_mul_legacy_f32_e32 v36, 0.5, v31
  1ca0: v_mul_legacy_f32_e32 v37, 0x3e800000, v29            ; 0x3e800000=0.25f
  1ca8: v_mul_legacy_f32_e32 v41, 0.5, v29
  1cac: v_mul_legacy_f32_e32 v42, 0xbe000000, v31            ; 0xbe000000=-0.125f
  1cb4: v_fma_f32 v33, s58, v33, v25
  1cbc: v_fma_f32 v36, s59, v36, v26
  1cc4: v_fma_f32 v40, s58, -v31, v25
  1ccc: v_fma_f32 v37, s59, v37, v26
  1cd4: s_movk_i32 s20, 0x3092
  1cd8: s_mov_b32 s21, 0xc00000
  1ce0: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1ce8: s_mov_b32 s23, 0
  1cec: v_fma_f32 v41, s58, v41, v25
  1cf4: v_fma_f32 v42, s59, v42, v26
  1cfc: s_mov_b64 s[44:45], exec
  1d00: s_waitcnt lgkmcnt(0)
  1d04: image_sample_c_lz v33, [v27,v33,v36], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1d10: image_sample_c_lz v36, [v27,v40,v37], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1d1c: image_sample_c_lz v37, [v27,v41,v42], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1d28: s_waitcnt vmcnt(1)
  1d2c: v_add_f32_e32 v33, v33, v36
  1d30: s_waitcnt vmcnt(0)
  1d34: v_add_f32_e32 v36, v33, v37
  1d38: v_mov_b32_e32 v37, 0
  1d3c: v_mul_legacy_f32_e32 v33, 0x3eaaaaab, v36            ; 0x3eaaaaab=0.3333333f
  1d44: v_cmpx_eq_u32_e32 0, v39
  1d48: s_cbranch_execz 0x201                                ; -> L_2550
  1d4c: v_cmp_le_f32_e32 vcc, 0x38d1b717, v33                ; 0x38d1b717=0.0001f
  1d54: v_mov_b32_e32 v39, 0
  1d58: s_xor_b64 s[10:11], s[8:9], -1
  1d5c: s_or_b64 s[10:11], s[10:11], vcc
  1d60: s_and_saveexec_b64 s[46:47], s[10:11]
  1d64: s_cbranch_execz 0x1f7                                ; -> L_2544
  1d68: v_fma_f32 v37, v30, 0.5, 0.5 mul:2
  1d70: v_mul_legacy_f32_e32 v29, v38, v29
  1d74: v_rcp_f32_e32 v39, v38
  1d78: v_mul_legacy_f32_e32 v31, v38, v31
  1d7c: s_load_dwordx8 s[32:39], s[4:5], 0x360
  1d84: v_mul_legacy_f32_e32 v37, v38, v37
  1d88: v_mul_legacy_f32_e32 v38, s58, v29
  1d8c: v_mul_legacy_f32_e32 v29, v29, v55
  1d90: v_mov_b32_e32 v42, v25
  1d94: s_movk_i32 s40, 0x92
  1d98: v_mul_legacy_f32_e32 v32, v37, v32
  1d9c: v_mul_legacy_f32_e32 v37, s58, v31
  1da0: v_mul_legacy_f32_e32 v40, 0x3f7746ea, v38            ; 0x3f7746ea=0.9659258f
  1da8: v_mul_legacy_f32_e32 v31, v31, v55
  1dac: s_mov_b32 s41, 0xc00000
  1db4: s_brev_b32 s42, 40
  1db8: s_mov_b32 s43, 0
  1dbc: v_fma_f32 v40, 0x3e8483ef, v37, -v40                 ; 0x3e8483ef=0.2588191f
  1dc8: v_mul_legacy_f32_e32 v41, 0x3f7746ea, v31            ; 0x3f7746ea=0.9659258f
  1dd0: v_mul_legacy_f32_e32 v43, 0x3f3504f1, v29            ; 0x3f3504f1=0.7071066f
  1dd8: v_mov_b32_e32 v44, v25
  1ddc: v_fmac_f32_e32 v42, 0x3d3504f3, v40                  ; 0x3d3504f3=0.04419417f
  1de4: v_fmac_f32_e32 v41, 0x3e8483ef, v29                  ; 0x3e8483ef=0.2588191f
  1dec: v_mov_b32_e32 v40, v26
  1df0: v_fma_f32 v43, 0xbf3504f5, v31, -v43                 ; 0xbf3504f5=-0.7071069f
  1dfc: v_fmac_f32_e32 v40, 0x3d3504f3, v41                  ; 0x3d3504f3=0.04419417f
  1e04: v_mov_b32_e32 v41, v27
  1e08: s_waitcnt lgkmcnt(0)
  1e0c: image_sample_lz v40, [v42,v40], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1e18: v_mul_legacy_f32_e32 v42, 0x3f3504f1, v37            ; 0x3f3504f1=0.7071066f
  1e20: v_fmac_f32_e32 v41, 0xbd3504f3, v32                  ; 0xbd3504f3=-0.04419417f
  1e28: v_fma_f32 v42, 0x3f3504f5, v38, -v42                 ; 0x3f3504f5=0.7071069f
  1e34: v_fmac_f32_e32 v44, 0x3dc2beed, v42                  ; 0x3dc2beed=0.09509072f
  1e3c: v_mov_b32_e32 v42, v26
  1e40: v_fmac_f32_e32 v42, 0x3dc2beed, v43                  ; 0x3dc2beed=0.09509072f
  1e48: v_mov_b32_e32 v43, v27
  1e4c: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1e58: v_fmac_f32_e32 v43, 0xbdc2beed, v32                  ; 0xbdc2beed=-0.09509072f
  1e60: v_mov_b32_e32 v44, v25
  1e64: s_waitcnt vmcnt(1)
  1e68: v_cmp_gt_f32_e32 vcc, v41, v40
  1e6c: v_cndmask_b32_e64 v41, 0, 0x3f74afb1, vcc            ; 0x3f74afb1=0.9558058f
  1e78: v_mul_legacy_f32_e32 v40, v41, v40
  1e7c: s_waitcnt vmcnt(0)
  1e80: v_cmp_gt_f32_e64 s[10:11], v43, v42
  1e88: v_cndmask_b32_e64 v43, 0, 0x3f67a822, s[10:11]       ; 0x3f67a822=0.9049093f
  1e94: v_fmac_f32_e32 v40, v43, v42
  1e98: v_mul_legacy_f32_e32 v42, 0x3e8483f2, v38            ; 0x3e8483f2=0.2588192f
  1ea0: v_add_f32_e32 v41, v43, v41
  1ea4: v_mul_legacy_f32_e32 v43, 0x3e8483f2, v31            ; 0x3e8483f2=0.2588192f
  1eac: v_fma_f32 v42, 0x3f7746ea, v37, -v42                 ; 0x3f7746ea=0.9659258f
  1eb8: v_fmac_f32_e32 v43, 0x3f7746ea, v29                  ; 0x3f7746ea=0.9659258f
  1ec0: v_fmac_f32_e32 v44, 0x3e214c66, v42                  ; 0x3e214c66=0.157518f
  1ec8: v_mov_b32_e32 v42, v26
  1ecc: v_fmac_f32_e32 v42, 0x3e214c66, v43                  ; 0x3e214c66=0.157518f
  1ed4: v_mov_b32_e32 v43, v27
  1ed8: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1ee4: v_fmac_f32_e32 v43, 0xbe214c66, v32                  ; 0xbe214c66=-0.157518f
  1eec: v_mov_b32_e32 v44, v25
  1ef0: s_waitcnt vmcnt(0)
  1ef4: v_cmp_gt_f32_e64 s[12:13], v43, v42
  1efc: v_cndmask_b32_e64 v43, 0, 0x3f57ace6, s[12:13]       ; 0x3f57ace6=0.842482f
  1f08: v_fmac_f32_e32 v40, v43, v42
  1f0c: v_mul_legacy_f32_e32 v42, 0x3f7746e8, v37            ; 0x3f7746e8=0.9659257f
  1f14: v_add_f32_e32 v41, v41, v43
  1f18: v_mul_legacy_f32_e32 v43, 0x3f7746e8, v29            ; 0x3f7746e8=0.9659257f
  1f20: v_fma_f32 v42, 0xbe8483fb, v38, -v42                 ; 0xbe8483fb=-0.2588194f
  1f2c: v_fma_f32 v43, 0x3e8483fb, v31, -v43                 ; 0x3e8483fb=0.2588194f
  1f38: v_fmac_f32_e32 v44, 0x3e6b26a9, v42                  ; 0x3e6b26a9=0.2296397f
  1f40: v_mov_b32_e32 v42, v26
  1f44: v_fmac_f32_e32 v42, 0x3e6b26a9, v43                  ; 0x3e6b26a9=0.2296397f
  1f4c: v_mov_b32_e32 v43, v27
  1f50: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1f5c: v_fmac_f32_e32 v43, 0xbe6b26a9, v32                  ; 0xbe6b26a9=-0.2296397f
  1f64: v_mov_b32_e32 v44, v25
  1f68: s_waitcnt vmcnt(0)
  1f6c: v_cmp_gt_f32_e64 s[14:15], v43, v42
  1f74: v_cndmask_b32_e64 v43, 0, 0x3f453656, s[14:15]       ; 0x3f453656=0.7703604f
  1f80: v_fmac_f32_e32 v40, v43, v42
  1f84: v_mul_legacy_f32_e32 v42, 0x3f3504f3, v38            ; 0x3f3504f3=0.7071068f
  1f8c: v_add_f32_e32 v41, v41, v43
  1f90: v_mul_legacy_f32_e32 v43, 0x3f3504f3, v31            ; 0x3f3504f3=0.7071068f
  1f98: v_fmac_f32_e32 v42, 0x3f3504f4, v37                  ; 0x3f3504f4=0.7071068f
  1fa0: v_fma_f32 v43, 0x3f3504f4, v29, -v43                 ; 0x3f3504f4=0.7071068f
  1fac: v_fmac_f32_e32 v44, 0x3e9edebe, v42                  ; 0x3e9edebe=0.3102931f
  1fb4: v_mov_b32_e32 v42, v26
  1fb8: v_fmac_f32_e32 v42, 0x3e9edebe, v43                  ; 0x3e9edebe=0.3102931f
  1fc0: v_mov_b32_e32 v43, v27
  1fc4: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1fd0: v_fmac_f32_e32 v43, 0xbe9edebe, v32                  ; 0xbe9edebe=-0.3102931f
  1fd8: v_mov_b32_e32 v44, v25
  1fdc: s_waitcnt vmcnt(0)
  1fe0: v_cmp_gt_f32_e64 s[16:17], v43, v42
  1fe8: v_cndmask_b32_e64 v43, 0, 0x3f3090a1, s[16:17]       ; 0x3f3090a1=0.6897069f
  1ff4: v_fmac_f32_e32 v40, v43, v42
  1ff8: v_mul_legacy_f32_e32 v42, 0x3e8483fd, v37            ; 0x3e8483fd=0.2588195f
  2000: v_add_f32_e32 v41, v41, v43
  2004: v_mul_legacy_f32_e32 v43, 0x3e8483fd, v29            ; 0x3e8483fd=0.2588195f
  200c: v_fma_f32 v42, 0xbf7746e8, v38, -v42                 ; 0xbf7746e8=-0.9659257f
  2018: v_fma_f32 v43, 0x3f7746e8, v31, -v43                 ; 0x3f7746e8=0.9659257f
  2024: v_fmac_f32_e32 v44, 0x3ecc1ca0, v42                  ; 0x3ecc1ca0=0.3986559f
  202c: v_mov_b32_e32 v42, v26
  2030: v_fmac_f32_e32 v42, 0x3ecc1ca0, v43                  ; 0x3ecc1ca0=0.3986559f
  2038: v_mov_b32_e32 v43, v27
  203c: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2048: v_fmac_f32_e32 v43, 0xbecc1ca0, v32                  ; 0xbecc1ca0=-0.3986559f
  2050: v_mov_b32_e32 v44, v25
  2054: s_waitcnt vmcnt(0)
  2058: v_cmp_gt_f32_e64 s[18:19], v43, v42
  2060: v_cndmask_b32_e64 v43, 0, 0x3f19f1b0, s[18:19]       ; 0x3f19f1b0=0.6013441f
  206c: v_fmac_f32_e32 v40, v43, v42
  2070: v_mul_legacy_f32_e32 v42, 0x3e8483b2, v37            ; 0x3e8483b2=0.2588173f
  2078: v_add_f32_e32 v41, v41, v43
  207c: v_mul_legacy_f32_e32 v43, 0x3e8483b2, v29            ; 0x3e8483b2=0.2588173f
  2084: v_fma_f32 v42, 0x3f7746f2, v38, -v42                 ; 0x3f7746f2=0.9659263f
  2090: v_fma_f32 v43, 0xbf7746f2, v31, -v43                 ; 0xbf7746f2=-0.9659263f
  209c: v_fmac_f32_e32 v44, 0x3efcfb72, v42                  ; 0x3efcfb72=0.4941059f
  20a4: v_mov_b32_e32 v42, v26
  20a8: v_fmac_f32_e32 v42, 0x3efcfb72, v43                  ; 0x3efcfb72=0.4941059f
  20b0: v_mov_b32_e32 v43, v27
  20b4: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  20c0: v_fmac_f32_e32 v43, 0xbefcfb72, v32                  ; 0xbefcfb72=-0.4941059f
  20c8: v_mov_b32_e32 v44, v25
  20cc: s_waitcnt vmcnt(0)
  20d0: v_cmp_gt_f32_e64 s[20:21], v43, v42
  20d8: v_cndmask_b32_e64 v43, 0, 0x3f018247, s[20:21]       ; 0x3f018247=0.5058941f
  20e4: v_fmac_f32_e32 v40, v43, v42
  20e8: v_mul_legacy_f32_e32 v42, 0x3f3504f8, v38            ; 0x3f3504f8=0.7071071f
  20f0: v_add_f32_e32 v41, v41, v43
  20f4: v_mul_legacy_f32_e32 v43, 0x3f3504f8, v31            ; 0x3f3504f8=0.7071071f
  20fc: v_fma_f32 v42, 0x3f3504ef, v37, -v42                 ; 0x3f3504ef=0.7071065f
  2108: v_fmac_f32_e32 v43, 0x3f3504ef, v29                  ; 0x3f3504ef=0.7071065f
  2110: v_fmac_f32_e32 v44, 0x3f189d5f, v42                  ; 0x3f189d5f=0.5961513f
  2118: v_mov_b32_e32 v42, v26
  211c: v_fmac_f32_e32 v42, 0x3f189d5f, v43                  ; 0x3f189d5f=0.5961513f
  2124: v_mov_b32_e32 v43, v27
  2128: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2134: v_fmac_f32_e32 v43, 0xbf189d5f, v32                  ; 0xbf189d5f=-0.5961513f
  213c: v_mov_b32_e32 v44, v25
  2140: s_waitcnt vmcnt(0)
  2144: v_cmp_gt_f32_e64 s[22:23], v43, v42
  214c: v_cndmask_b32_e64 v43, 0, 0x3ecec542, s[22:23]       ; 0x3ecec542=0.4038487f
  2158: v_fmac_f32_e32 v40, v43, v42
  215c: v_mul_legacy_f32_e32 v42, 0x3f7746e7, v37            ; 0x3f7746e7=0.9659256f
  2164: v_add_f32_e32 v41, v41, v43
  2168: v_mul_legacy_f32_e32 v43, 0x3f7746e7, v29            ; 0x3f7746e7=0.9659256f
  2170: v_fma_f32 v42, 0x3e848408, v38, -v42                 ; 0x3e848408=0.2588198f
  217c: v_fma_f32 v43, 0xbe848408, v31, -v43                 ; 0xbe848408=-0.2588198f
  2188: v_fmac_f32_e32 v44, 0x3f3452f1, v42                  ; 0x3f3452f1=0.7043906f
  2190: v_mov_b32_e32 v42, v26
  2194: v_fmac_f32_e32 v42, 0x3f3452f1, v43                  ; 0x3f3452f1=0.7043906f
  219c: v_mov_b32_e32 v43, v27
  21a0: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  21ac: v_fmac_f32_e32 v43, 0xbf3452f1, v32                  ; 0xbf3452f1=-0.7043906f
  21b4: v_mov_b32_e32 v44, v25
  21b8: s_waitcnt vmcnt(0)
  21bc: v_cmp_gt_f32_e64 s[24:25], v43, v42
  21c4: v_cndmask_b32_e64 v43, 0, 0x3e975a1e, s[24:25]       ; 0x3e975a1e=0.2956094f
  21d0: v_fmac_f32_e32 v40, v43, v42
  21d4: v_mul_legacy_f32_e32 v42, 0x3e848388, v38            ; 0x3e848388=0.258816f
  21dc: v_add_f32_e32 v41, v41, v43
  21e0: v_mul_legacy_f32_e32 v43, 0x3e848388, v31            ; 0x3e848388=0.258816f
  21e8: v_fmac_f32_e32 v42, 0x3f7746f8, v37                  ; 0x3f7746f8=0.9659266f
  21f0: v_fma_f32 v43, 0x3f7746f8, v29, -v43                 ; 0x3f7746f8=0.9659266f
  21fc: v_fmac_f32_e32 v44, 0x3f518867, v42                  ; 0x3f518867=0.8184876f
  2204: v_mov_b32_e32 v42, v26
  2208: v_fmac_f32_e32 v42, 0x3f518867, v43                  ; 0x3f518867=0.8184876f
  2210: v_mov_b32_e32 v43, v27
  2214: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2220: v_fmac_f32_e32 v43, 0xbf518867, v32                  ; 0xbf518867=-0.8184876f
  2228: v_mov_b32_e32 v44, v25
  222c: s_waitcnt vmcnt(0)
  2230: v_cmp_gt_f32_e64 s[26:27], v43, v42
  2238: v_cndmask_b32_e64 v43, 0, 0x3e39de64, s[26:27]       ; 0x3e39de64=0.1815124f
  2244: v_fmac_f32_e32 v40, v43, v42
  2248: v_mul_legacy_f32_e32 v42, 0x3f350507, v37            ; 0x3f350507=0.707108f
  2250: v_add_f32_e32 v41, v41, v43
  2254: v_mul_legacy_f32_e32 v43, 0x3f350507, v29            ; 0x3f350507=0.707108f
  225c: v_fma_f32 v42, 0xbf3504e0, v38, -v42                 ; 0xbf3504e0=-0.7071056f
  2268: v_mul_legacy_f32_e32 v38, 0x3f7746e9, v38            ; 0x3f7746e9=0.9659258f
  2270: v_fma_f32 v43, 0x3f3504e0, v31, -v43                 ; 0x3f3504e0=0.7071056f
  227c: v_mul_legacy_f32_e32 v31, 0x3f7746e9, v31            ; 0x3f7746e9=0.9659258f
  2284: v_fmac_f32_e32 v44, 0x3f702af7, v42                  ; 0x3f702af7=0.9381556f
  228c: v_mov_b32_e32 v42, v26
  2290: v_fmac_f32_e32 v38, 0x3e8483f4, v37                  ; 0x3e8483f4=0.2588192f
  2298: v_fma_f32 v29, 0x3e8483f4, v29, -v31                 ; 0x3e8483f4=0.2588192f
  22a4: v_mov_b32_e32 v31, v25
  22a8: v_mov_b32_e32 v37, v26
  22ac: v_fmac_f32_e32 v42, 0x3f702af7, v43                  ; 0x3f702af7=0.9381556f
  22b4: v_mov_b32_e32 v43, v27
  22b8: v_fmac_f32_e32 v31, 0x3f88152f, v38                  ; 0x3f88152f=1.063146f
  22c0: v_fmac_f32_e32 v37, 0x3f88152f, v29                  ; 0x3f88152f=1.063146f
  22c8: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  22d4: v_fmac_f32_e32 v43, 0xbf702af7, v32                  ; 0xbf702af7=-0.9381556f
  22dc: image_sample_lz v29, [v31,v37], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  22e8: v_mov_b32_e32 v31, v27
  22ec: v_fmac_f32_e32 v31, 0xbf88152f, v32                  ; 0xbf88152f=-1.063146f
  22f4: s_waitcnt vmcnt(1)
  22f8: v_cmp_gt_f32_e64 s[28:29], v43, v42
  2300: s_waitcnt vmcnt(0)
  2304: v_cmp_gt_f32_e64 s[30:31], v31, v29
  230c: v_cndmask_b32_e64 v43, 0, 0x3d7d5090, s[28:29]       ; 0x3d7d5090=0.06184441f
  2318: v_cndmask_b32_e64 v31, 0, 0xbd8152f0, s[30:31]       ; 0xbd8152f0=-0.06314647f
  2324: v_fmac_f32_e32 v40, v43, v42
  2328: v_add_f32_e32 v41, v41, v43
  232c: v_fmac_f32_e32 v40, v31, v29
  2330: v_add_f32_e32 v29, v41, v31
  2334: v_max_f32_e32 v31, 0x3727c5ac, v29                   ; 0x3727c5ac=1e-05f
  233c: v_cmp_lg_f32_e64 s[32:33], 0, v29
  2344: v_rcp_f32_e32 v31, v31
  2348: v_fma_f32 v31, v31, -v40, v27
  2350: v_mul_legacy_f32_e32 v31, v31, v35
  2354: v_mul_legacy_f32_e32 v35, 0x39aaaaab, v36            ; 0x39aaaaab=0.0003255208f
  235c: v_cndmask_b32_e64 v29, 0, v31, s[32:33]
  2364: v_cndmask_b32_e64 v35, v35, 0x3a800000, s[8:9]       ; 0x3a800000=0.0009765625f
  2370: v_mul_legacy_f32_e64 v29, v29, v39 clamp
  2378: v_max_f32_e32 v29, 0x3d000000, v29                   ; 0x3d000000=0.03125f
  2380: v_mul_legacy_f32_e32 v31, v29, v29
  2384: v_mul_legacy_f32_e64 v29, 0x40400000, v29 clamp      ; 0x40400000=3f
  2390: v_min_f32_e32 v36, 0x3affffff, v31                   ; 0x3affffff=0.001953125f
  2398: v_rcp_f32_e32 v32, v31
  239c: v_mul_legacy_f32_e32 v29, v29, v30
  23a0: v_add_f32_e64 v36, 0xba800000, v36 clamp             ; 0xba800000=-0.0009765625f
  23ac: v_cndmask_b32_e64 v36, v36, 0, vcc
  23b4: v_add_f32_e32 v35, v36, v35
  23b8: v_min_f32_e32 v36, 0x3c1425ee, v31                   ; 0x3c1425ee=0.009042246f
  23c0: v_add_f32_e64 v36, 0xbaffffff, v36 clamp             ; 0xbaffffff=-0.001953125f
  23cc: v_cndmask_b32_e64 v36, v36, 0, s[10:11]
  23d4: v_add_f32_e32 v35, v35, v36
  23d8: v_min_f32_e32 v36, 0x3ccb425e, v31                   ; 0x3ccb425e=0.02481192f
  23e0: v_add_f32_e64 v36, 0xbc1425ee, v36 clamp             ; 0xbc1425ee=-0.009042246f
  23ec: v_cndmask_b32_e64 v36, v36, 0, s[12:13]
  23f4: v_add_f32_e32 v35, v35, v36
  23f8: v_min_f32_e32 v36, 0x3d580000, v31                   ; 0x3d580000=0.05273438f
  2400: v_add_f32_e64 v36, 0xbccb425e, v36 clamp             ; 0xbccb425e=-0.02481192f
  240c: v_cndmask_b32_e64 v36, v36, 0, s[14:15]
  2414: v_add_f32_e32 v35, v35, v36
  2418: v_min_f32_e32 v36, 0x3dc52f69, v31                   ; 0x3dc52f69=0.09628183f
  2420: v_add_f32_e64 v36, 0xbd580000, v36 clamp             ; 0xbd580000=-0.05273438f
  242c: v_cndmask_b32_e64 v36, v36, 0, s[16:17]
  2434: v_add_f32_e32 v35, v35, v36
  2438: v_min_f32_e32 v36, 0x3e22bda2, v31                   ; 0x3e22bda2=0.1589265f
  2440: v_add_f32_e64 v36, 0xbdc52f69, v36 clamp             ; 0xbdc52f69=-0.09628183f
  244c: v_cndmask_b32_e64 v36, v36, 0, s[18:19]
  2454: v_add_f32_e32 v35, v35, v36
  2458: v_min_f32_e32 v36, 0x3e79ffff, v31                   ; 0x3e79ffff=0.2441406f
  2460: v_add_f32_e64 v36, 0xbe22bda2, v36 clamp             ; 0xbe22bda2=-0.1589265f
  246c: v_cndmask_b32_e64 v36, v36, 0, s[20:21]
  2474: v_add_f32_e32 v35, v35, v36
  2478: v_min_f32_e32 v36, 0x3eb5f683, v31                   ; 0x3eb5f683=0.3553964f
  2480: v_add_f32_e64 v36, 0xbe79ffff, v36 clamp             ; 0xbe79ffff=-0.2441406f
  248c: v_cndmask_b32_e64 v36, v36, 0, s[22:23]
  2494: v_add_f32_e32 v35, v35, v36
  2498: v_min_f32_e32 v36, 0x3efe097c, v31                   ; 0x3efe097c=0.4961661f
  24a0: v_add_f32_e64 v36, 0xbeb5f683, v36 clamp             ; 0xbeb5f683=-0.3553964f
  24ac: v_cndmask_b32_e64 v36, v36, 0, s[24:25]
  24b4: v_add_f32_e32 v35, v35, v36
  24b8: v_min_f32_e32 v36, 0x3f2b8001, v31                   ; 0x3f2b8001=0.6699219f
  24c0: v_add_f32_e64 v36, 0xbefe097c, v36 clamp             ; 0xbefe097c=-0.4961661f
  24cc: v_cndmask_b32_e64 v36, v36, 0, s[26:27]
  24d4: v_add_f32_e32 v35, v35, v36
  24d8: v_min_f32_e32 v36, 0x3f615096, v31                   ; 0x3f615096=0.8801359f
  24e0: v_min_f32_e32 v31, 0x3f90ad07, v31                   ; 0x3f90ad07=1.13028f
  24e8: v_add_f32_e64 v36, 0xbf2b8001, v36 clamp             ; 0xbf2b8001=-0.6699219f
  24f4: v_add_f32_e64 v31, 0xbf615096, v31 clamp             ; 0xbf615096=-0.8801359f
  2500: v_cndmask_b32_e64 v36, v36, 0, s[28:29]
  2508: v_cndmask_b32_e64 v31, v31, 0, s[30:31]
  2510: v_add_f32_e32 v35, v35, v36
  2514: v_add_f32_e32 v31, v35, v31
  2518: v_mul_legacy_f32_e32 v31, v31, v32
  251c: v_mul_legacy_f32_e32 v32, v31, v33
  2520: v_cndmask_b32_e64 v31, v31, v32, s[8:9]
  2528: v_mul_legacy_f32_e32 v39, v31, v31
  252c: v_fma_f32 v30, v31, -2.0, 0x40400000                 ; 0x40400000=3f
  2538: v_fma_f32 v30, v39, v30, -v39
  2540: v_fmac_f32_e32 v39, v29, v30
L_2544:
  2544: s_mov_b64 exec, s[46:47]
  2548: v_mov_b32_e32 v37, 1
  254c: v_mov_b32_e32 v33, v39
L_2550:
  2550: s_mov_b64 exec, s[44:45]
  2554: v_mov_b32_e32 v29, 1.0
  2558: s_mov_b64 s[20:21], exec
  255c: v_mov_b32_e32 v30, v29
  2560: v_mov_b32_e32 v31, v29
  2564: v_cmpx_lt_f32_e32 v28, v27
  2568: s_cbranch_execz 12                                   ; -> L_259c
  256c: s_load_dwordx8 s[8:15], s[4:5], 0x3e0
  2574: s_movk_i32 s16, 0x92
  2578: s_mov_b32 s17, 0xc00000
  2580: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2588: s_mov_b32 s19, 0
  258c: s_waitcnt lgkmcnt(0)
  2590: image_sample_lz v[29:31], [v25,v26], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_259c:
  259c: s_mov_b64 exec, s[20:21]
  25a0: v_mov_b32_e32 v25, 1.0
  25a4: v_mov_b32_e32 v26, 0
  25a8: s_and_b64 vcc, exec, s[82:83]
  25ac: s_cbranch_vccz 19                                    ; -> L_25fc
  25b0: v_min3_f32 v3, v3, v4, v5
  25b8: v_cvt_i32_f32_e32 v4, s53
  25bc: v_min_f32_e32 v3, 1.0, v3
  25c0: v_readfirstlane_b32 s8, v4
  25c4: v_min_f32_e32 v4, v3, v6
  25c8: s_cmp_eq_u32 s8, 3
  25cc: s_cselect_b64 s[8:9], exec, 0
  25d0: v_cndmask_b32_e64 v3, v4, v3, s[8:9]
  25d8: s_mov_b32 s8, 0x41855556                             ; 0x41855556=16.66667f
  25e0: v_fma_f32 v4, v3, s8, 0xc0e00000 clamp               ; 0xc0e00000=-7f
  25ec: v_fma_f32 v25, v3, s8, 0xc0c00000 clamp              ; 0xc0c00000=-6f
  25f8: v_mul_legacy_f32_e32 v26, v4, v4
L_25fc:
  25fc: v_add_f32_e64 v6, v26, v33 clamp
  2604: v_add_f32_e64 v27, v26, 1.0 clamp
  260c: s_waitcnt vmcnt(0)
  2610: v_add_f32_e64 v4, v26, v30 clamp
  2618: v_add_f32_e64 v3, v26, v29 clamp
  2620: v_add_f32_e64 v5, v26, v31 clamp
  2628: v_mul_legacy_f32_e32 v30, v27, v6
  262c: s_branch 4                                           ; -> L_2640
L_2630:
  2630: v_mov_b32_e32 v25, v30
  2634: v_mov_b32_e32 v5, v3
  2638: v_mov_b32_e32 v4, v3
  263c: v_mov_b32_e32 v37, 0
L_2640:
  2640: v_cmp_ne_u32_e32 vcc, 0, v37
  2644: v_cndmask_b32_e64 v6, 0, -1, vcc
  264c: s_and_saveexec_b64 s[2:3], s[2:3]
  2650: s_cbranch_execz 18                                   ; -> L_269c
  2654: s_load_dwordx4 s[8:11], s[80:81], null
  265c: s_waitcnt lgkmcnt(0)
  2660: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x110
  2668: s_waitcnt lgkmcnt(0)
  266c: v_mul_legacy_f32_e32 v26, s9, v12
  2670: v_fmac_f32_e32 v26, s8, v11
  2674: v_fmac_f32_e32 v26, s10, v10
  2678: v_mul_legacy_f32_e64 v26, 0x40a00000, v26 clamp      ; 0x40a00000=5f
  2684: v_madak_f32 v27, -2.0, v26, 0x40400000               ; 0x40400000=3f
  268c: v_mul_legacy_f32_e32 v26, v26, v26
  2690: v_fma_f32 v26, -v26, v27, 1.0 clamp
  2698: v_mul_legacy_f32_e32 v30, v26, v30
L_269c:
  269c: s_mov_b64 exec, s[2:3]
  26a0: v_mul_legacy_f32_e32 v8, v30, v8
  26a4: v_cmp_lt_f32_e32 vcc, 0x38d1b717, v30                ; 0x38d1b717=0.0001f
  26ac: s_mov_b64 s[24:25], exec
  26b0: v_cndmask_b32_e32 v8, v30, v8, vcc
  26b4: v_cmpx_lt_f32_e32 0x38d1b717, v8                     ; 0x38d1b717=0.0001f
  26bc: s_cbranch_execz 0x7f7                                ; -> L_469c
  26c0: v_sub_f32_e32 v25, 1.0, v25
  26c4: s_andn2_b64 vcc, exec, s[76:77]
  26c8: s_cbranch_vccz 0xe2                                  ; -> L_2a54
  26cc: s_load_dwordx8 s[8:15], s[4:5], 0x6e0
  26d4: v_cndmask_b32_e64 v26, v25, 0, s[78:79]
  26dc: s_cmp_eq_u32 s89, 0
  26e0: s_cbranch_scc0 0xde                                  ; -> L_2a5c
  26e4: s_load_dwordx4 s[16:19], s[4:5], 0x140
  26ec: s_waitcnt lgkmcnt(0)
  26f0: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x5fc
  26f8: s_waitcnt lgkmcnt(0)
  26fc: v_add_nc_u32_e32 v27, s2, v22
  2700: v_add_nc_u32_e32 v28, s3, v21
  2704: s_mov_b64 s[2:3], exec
  2708: v_cvt_f32_u32_e32 v27, v27
  270c: v_cvt_f32_u32_e32 v28, v28
  2710: v_mul_legacy_f32_e32 v27, 0x3eaaaaab, v27            ; 0x3eaaaaab=0.3333333f
  2718: v_mul_legacy_f32_e32 v28, 0x3eaaaaab, v28            ; 0x3eaaaaab=0.3333333f
  2720: v_fract_f32_e32 v29, v27
  2724: v_cmp_ge_f32_e64 vcc, v27, -v27
  272c: v_cndmask_b32_e64 v27, -v29, v29, vcc
  2734: v_fract_f32_e32 v29, v28
  2738: v_cmp_ge_f32_e64 vcc, v28, -v28
  2740: v_mul_legacy_f32_e32 v27, 0x40400000, v27            ; 0x40400000=3f
  2748: v_cndmask_b32_e64 v28, -v29, v29, vcc
  2750: v_fmac_f32_e32 v27, 0x41100000, v28                  ; 0x41100000=9f
  2758: v_cvt_i32_f32_e32 v27, v27
  275c: v_add_nc_u32_e32 v27, s54, v27
  2760: v_mul_hi_u32 v28, 0x38e38e39, v27                    ; 0x38e38e39=0.0001085069f
  276c: v_lshrrev_b32_e32 v28, 1, v28
  2770: v_lshl_add_u32 v28, v28, 3, v28
  2778: v_sub_nc_u32_e32 v28, v27, v28
  277c: v_mov_b32_e32 v27, 0x3f666666                        ; 0x3f666666=0.9f
  2784: v_cmpx_ne_u32_e32 0, v28
  2788: v_lshl_add_u32 v27, v28, 2, 28
  2790: v_and_b32_e32 v27, 28, v27
  2794: v_bfe_u32 v27, 0x18476352, v27, 4                    ; 0x18476352=f16(937,0.0020885)
  27a0: v_cvt_f32_ubyte0_e32 v27, v27
  27a4: v_mul_legacy_f32_e32 v27, 0x3dcccccd, v27            ; 0x3dcccccd=0.1f
  27ac: s_mov_b64 exec, s[2:3]
  27b0: v_mul_legacy_f32_e32 v28, 0.5, v27
  27b4: v_cvt_f32_u32_e32 v29, v22
  27b8: s_load_dwordx8 s[16:23], s[4:5], 0x6a0
  27c0: v_lshrrev_b32_e32 v22, 1, v22
  27c4: v_trunc_f32_e32 v28, v28
  27c8: v_mov_b32_e32 v31, v29
  27cc: v_mov_b32_e32 v33, v29
  27d0: v_fma_f32 v27, v27, 0.5, -v28
  27d8: v_cvt_f32_u32_e32 v28, v21
  27dc: v_lshrrev_b32_e32 v21, 1, v21
  27e0: v_sin_f32_e32 v30, v27
  27e4: v_mov_b32_e32 v32, v28
  27e8: v_mov_b32_e32 v35, v28
  27ec: v_cos_f32_e32 v27, v27
  27f0: v_fmac_f32_e32 v33, 0x3f866666, v30                  ; 0x3f866666=1.05f
  27f8: v_fmac_f32_e32 v32, 0x3f866666, v30                  ; 0x3f866666=1.05f
  2800: v_fmac_f32_e32 v28, 0xbf866666, v30                  ; 0xbf866666=-1.05f
  2808: v_fmac_f32_e32 v35, 0x3f866666, v27                  ; 0x3f866666=1.05f
  2810: v_fmac_f32_e32 v31, 0xbf866666, v27                  ; 0xbf866666=-1.05f
  2818: v_fmac_f32_e32 v29, 0x3f866666, v27                  ; 0x3f866666=1.05f
  2820: v_cvt_u32_f32_e32 v30, v32
  2824: v_cvt_u32_f32_e32 v28, v28
  2828: v_cvt_u32_f32_e32 v32, v35
  282c: v_cvt_u32_f32_e32 v27, v31
  2830: v_cvt_u32_f32_e32 v31, v33
  2834: v_cvt_u32_f32_e32 v29, v29
  2838: v_lshrrev_b32_e32 v30, 1, v30
  283c: v_lshrrev_b32_e32 v32, 1, v32
  2840: v_lshrrev_b32_e32 v27, 1, v27
  2844: v_lshrrev_b32_e32 v31, 1, v31
  2848: v_lshrrev_b32_e32 v28, 1, v28
  284c: v_lshrrev_b32_e32 v29, 1, v29
  2850: s_waitcnt lgkmcnt(0)
  2854: image_load v33, [v27,v30], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2860: image_load v35, [v31,v32], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  286c: image_load v36, [v29,v28], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2878: image_load v37, [v27,v28], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2884: image_load v31, [v31,v32], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2890: image_load v30, [v27,v30], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  289c: image_load v29, [v29,v28], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  28a8: image_load v27, [v27,v28], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  28b4: image_load v21, [v22,v21], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  28c0: s_waitcnt vmcnt(8)
  28c4: v_rcp_f32_e64 v28, |v33|
  28cc: s_waitcnt vmcnt(7)
  28d0: v_rcp_f32_e64 v22, |v35|
  28d8: s_waitcnt vmcnt(4)
  28dc: v_cvt_f32_ubyte0_e32 v35, v31
  28e0: v_bfe_u32 v31, v31, 13, 1
  28e8: s_waitcnt vmcnt(1)
  28ec: v_bfe_u32 v38, v27, 13, 1
  28f4: v_cvt_f32_ubyte0_e32 v27, v27
  28f8: v_rcp_f32_e64 v32, |v36|
  2900: v_fma_f32 v28, -|v34|, v28, 1.0
  2908: v_bfe_u32 v36, v30, 13, 1
  2910: v_cvt_f32_ubyte0_e32 v31, v31
  2914: v_mul_legacy_f32_e32 v27, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  291c: v_rcp_f32_e64 v33, |v37|
  2924: v_fma_f32 v22, -|v34|, v22, 1.0
  292c: v_cmp_gt_f32_e64 s[8:9], 0x3d99999a, |v28|           ; 0x3d99999a=0.075f
  2938: v_mul_legacy_f32_e32 v28, 0x3b808081, v35            ; 0x3b808081=0.003921569f
  2940: v_bfe_u32 v37, v29, 13, 1
  2948: v_cvt_f32_ubyte0_e32 v36, v36
  294c: v_cmp_gt_f32_e64 s[2:3], 0x3d99999a, |v22|           ; 0x3d99999a=0.075f
  2958: v_cvt_f32_ubyte0_e32 v22, v30
  295c: v_fma_f32 v30, -|v34|, v32, 1.0
  2964: v_cndmask_b32_e64 v32, 0, 1.0, s[8:9]
  296c: v_cvt_f32_ubyte0_e32 v29, v29
  2970: v_cndmask_b32_e64 v35, 0, 1.0, s[2:3]
  2978: v_mul_legacy_f32_e32 v22, 0x3b808081, v22            ; 0x3b808081=0.003921569f
  2980: v_cmp_gt_f32_e64 s[2:3], 0x3d99999a, |v30|           ; 0x3d99999a=0.075f
  298c: v_fma_f32 v30, -|v34|, v33, 1.0
  2994: v_mul_legacy_f32_e32 v28, v28, v28
  2998: v_add_f32_e32 v33, v32, v35
  299c: v_add_f32_e32 v31, v36, v31
  29a0: v_cndmask_b32_e64 v34, 0, 1.0, s[2:3]
  29a8: v_cmp_gt_f32_e64 s[2:3], 0x3d99999a, |v30|           ; 0x3d99999a=0.075f
  29b4: v_cvt_f32_ubyte0_e32 v36, v37
  29b8: v_mul_legacy_f32_e32 v29, 0x3b808081, v29            ; 0x3b808081=0.003921569f
  29c0: v_mul_legacy_f32_e32 v28, v28, v35
  29c4: v_mul_legacy_f32_e32 v22, v22, v22
  29c8: v_cndmask_b32_e64 v30, 0, 1.0, s[2:3]
  29d0: v_add_f32_e32 v33, v33, v34
  29d4: s_waitcnt vmcnt(0)
  29d8: v_lshrrev_b32_e32 v35, 13, v21
  29dc: v_cvt_f32_ubyte0_e32 v37, v38
  29e0: v_add_f32_e32 v31, v31, v36
  29e4: v_cvt_f32_ubyte0_e32 v21, v21
  29e8: v_fmac_f32_e32 v28, v22, v32
  29ec: v_add_f32_e32 v22, v33, v30
  29f0: v_mul_legacy_f32_e32 v29, v29, v29
  29f4: v_and_b32_e32 v32, 1, v35
  29f8: v_add_f32_e32 v31, v31, v37
  29fc: v_mul_legacy_f32_e32 v21, 0x3b808081, v21            ; 0x3b808081=0.003921569f
  2a04: v_mul_legacy_f32_e32 v27, v27, v27
  2a08: v_fmac_f32_e32 v28, v29, v34
  2a0c: v_rcp_f32_e32 v33, v22
  2a10: v_cmp_eq_u32_e32 vcc, 1, v32
  2a14: v_cmp_lt_f32_e64 s[2:3], 0, v31
  2a1c: v_mul_legacy_f32_e32 v21, v21, v21
  2a20: v_fmac_f32_e32 v28, v27, v30
  2a24: s_or_b64 vcc, vcc, s[2:3]
  2a28: v_cmp_eq_f32_e64 s[2:3], 0, v22
  2a30: v_cndmask_b32_e64 v21, v21, 0, vcc
  2a38: v_mul_legacy_f32_e32 v27, v28, v33
  2a3c: v_cndmask_b32_e64 v21, v27, v21, s[2:3]
  2a44: v_add_f32_e64 v22, v21, v26 clamp
  2a4c: v_cndmask_b32_e32 v26, v22, v21, vcc
  2a50: s_branch 13                                          ; -> L_2a88
L_2a54:
  2a54: v_mov_b32_e32 v21, v8
  2a58: s_branch 15                                          ; -> L_2a98
L_2a5c:
  2a5c: s_waitcnt lgkmcnt(0)
  2a60: image_load v21, [v22,v21], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2a6c: s_waitcnt vmcnt(0)
  2a70: v_cvt_f32_ubyte0_e32 v21, v21
  2a74: v_mul_legacy_f32_e32 v21, 0x3b808081, v21            ; 0x3b808081=0.003921569f
  2a7c: v_fmac_f32_e64 v26, v21, v21 clamp
  2a84: s_nop 0
L_2a88:
  2a88: v_mul_legacy_f32_e32 v22, v26, v8
  2a8c: v_mul_legacy_f32_e32 v21, v26, v8
  2a90: v_mov_b32_e32 v8, v22
  2a94: s_nop 0
L_2a98:
  2a98: v_cmp_lt_f32_e32 vcc, 0x38d1b717, v8                 ; 0x38d1b717=0.0001f
  2aa0: v_cmp_lt_f32_e64 s[2:3], 0x38d1b717, v21             ; 0x38d1b717=0.0001f
  2aac: s_or_b64 s[2:3], vcc, s[2:3]
  2ab0: s_and_saveexec_b64 s[26:27], s[2:3]
  2ab4: s_cbranch_execz 0x6f9                                ; -> L_469c
  2ab8: s_load_dwordx4 s[8:11], s[80:81], null
  2ac0: s_load_dwordx4 s[12:15], s[80:81], 0x120
  2ac8: v_lshrrev_b32_e32 v21, 3, v13
  2acc: v_and_b32_e32 v22, 3, v13
  2ad0: v_mad_f32 v25, v25, -2.0, 1.0 clamp
  2ad8: v_mul_legacy_f32_e32 v26, v11, v2
  2adc: v_and_b32_e32 v21, 1, v21
  2ae0: v_cmp_eq_u32_e32 vcc, 1, v22
  2ae4: v_cmp_eq_f32_e64 s[2:3], 0, v25
  2aec: v_mul_legacy_f32_e32 v22, v10, v2
  2af0: s_waitcnt lgkmcnt(0)
  2af4: s_buffer_load_dwordx4 s[16:19], s[12:15], 96
  2afc: s_buffer_load_dword s20, s[12:15], 0x128
  2b04: s_buffer_load_dwordx4 s[12:15], s[8:11], 0x110
  2b0c: s_mov_b32 null, 0
  2b10: v_cmp_eq_u32_e64 s[8:9], 1, v21
  2b18: v_mul_legacy_f32_e32 v21, v12, v2
  2b1c: s_or_b64 s[10:11], vcc, s[8:9]
  2b20: s_and_b64 vcc, s[10:11], s[2:3]
  2b24: s_waitcnt lgkmcnt(0)
  2b28: v_fmac_f32_e32 v16, s19, v26
  2b2c: v_fmac_f32_e32 v14, s19, v21
  2b30: v_fmac_f32_e32 v15, s19, v22
  2b34: s_cmp_lg_u32 s20, 0
  2b38: s_cselect_b64 s[28:29], exec, 0
  2b3c: s_and_saveexec_b64 s[10:11], vcc
  2b40: s_cbranch_execz 7                                    ; -> L_2b60
  2b44: s_load_dwordx4 s[20:23], s[80:81], 0x120
  2b4c: s_waitcnt lgkmcnt(0)
  2b50: s_buffer_load_dword s15, s[20:23], 0xb8
  2b58: s_waitcnt lgkmcnt(0)
  2b5c: v_mov_b32_e32 v21, s15
L_2b60:
  2b60: s_andn2_b64 exec, s[10:11], exec
  2b64: s_cbranch_execz 8                                    ; -> L_2b88
  2b68: s_load_dwordx4 s[20:23], s[80:81], 0x120
  2b70: s_waitcnt lgkmcnt(0)
  2b74: s_buffer_load_dword s15, s[20:23], 0x74
  2b7c: s_waitcnt lgkmcnt(0)
  2b80: v_fma_f32 v21, s15, v25, s17
L_2b88:
  2b88: s_mov_b64 exec, s[10:11]
  2b8c: v_mov_b32_e32 v26, s16
  2b90: v_mov_b32_e32 v27, s18
  2b94: s_and_saveexec_b64 s[10:11], vcc
  2b98: s_cbranch_execz 7                                    ; -> L_2bb8
  2b9c: s_load_dwordx4 s[16:19], s[80:81], 0x120
  2ba4: s_waitcnt lgkmcnt(0)
  2ba8: s_buffer_load_dword s15, s[16:19], 0x98
  2bb0: s_waitcnt lgkmcnt(0)
  2bb4: v_mov_b32_e32 v27, s15
L_2bb8:
  2bb8: s_andn2_b64 exec, s[10:11], exec
  2bbc: s_cbranch_execz 7                                    ; -> L_2bdc
  2bc0: s_load_dwordx4 s[16:19], s[80:81], 0x120
  2bc8: s_waitcnt lgkmcnt(0)
  2bcc: s_buffer_load_dword s15, s[16:19], 0x78
  2bd4: s_waitcnt lgkmcnt(0)
  2bd8: v_fmac_f32_e32 v27, s15, v25
L_2bdc:
  2bdc: s_mov_b64 exec, s[10:11]
  2be0: s_load_dwordx4 s[16:19], s[80:81], 0x120
  2be8: s_waitcnt lgkmcnt(0)
  2bec: s_buffer_load_dwordx4 s[16:19], s[16:19], 0xf0
  2bf4: s_and_saveexec_b64 s[10:11], vcc
  2bf8: s_cbranch_execz 2                                    ; -> L_2c04
  2bfc: s_waitcnt lgkmcnt(0)
  2c00: v_mov_b32_e32 v22, s18
L_2c04:
  2c04: s_andn2_b64 exec, s[10:11], exec
  2c08: s_cbranch_execz 3                                    ; -> L_2c18
  2c0c: s_waitcnt lgkmcnt(0)
  2c10: v_fma_f32 v22, s17, v25, s16
L_2c18:
  2c18: s_mov_b64 exec, s[10:11]
  2c1c: s_and_saveexec_b64 s[10:11], vcc
  2c20: s_cbranch_execz 8                                    ; -> L_2c44
  2c24: s_waitcnt lgkmcnt(0)
  2c28: s_load_dwordx4 s[16:19], s[80:81], 0x120
  2c30: s_waitcnt lgkmcnt(0)
  2c34: s_buffer_load_dword s15, s[16:19], 0xb4
  2c3c: s_waitcnt lgkmcnt(0)
  2c40: v_mov_b32_e32 v28, s15
L_2c44:
  2c44: s_andn2_b64 exec, s[10:11], exec
  2c48: s_cbranch_execz 9                                    ; -> L_2c70
  2c4c: s_waitcnt lgkmcnt(0)
  2c50: s_load_dwordx4 s[16:19], s[80:81], 0x120
  2c58: s_waitcnt lgkmcnt(0)
  2c5c: s_buffer_load_dword s15, s[16:19], 0x70
  2c64: s_waitcnt lgkmcnt(0)
  2c68: v_fma_f32 v28, s15, v25, v26
L_2c70:
  2c70: s_mov_b64 exec, s[10:11]
  2c74: s_xor_b64 s[10:11], s[2:3], -1
  2c78: s_and_saveexec_b64 s[10:11], s[10:11]
  2c7c: s_cbranch_execz 24                                   ; -> L_2ce0
  2c80: s_load_dwordx4 s[20:23], s[80:81], 0x120
  2c88: s_waitcnt lgkmcnt(0)
  2c8c: s_buffer_load_dwordx4 s[16:19], s[20:23], 0x100
  2c94: s_buffer_load_dword s15, s[20:23], 0x110
  2c9c: s_waitcnt lgkmcnt(0)
  2ca0: v_sub_f32_e64 v26, s17, s16
  2ca8: v_subrev_f32_e32 v29, s16, v2
  2cac: v_sub_f32_e32 v30, s18, v22
  2cb0: v_sub_f32_e32 v31, s19, v28
  2cb4: v_sub_f32_e32 v32, s15, v27
  2cb8: v_rcp_f32_e32 v26, v26
  2cbc: v_mul_legacy_f32_e64 v26, v29, v26 clamp
  2cc4: v_mul_legacy_f32_e32 v29, v26, v26
  2cc8: v_madak_f32 v26, -2.0, v26, 0x40400000               ; 0x40400000=3f
  2cd0: v_mul_legacy_f32_e32 v26, v29, v26
  2cd4: v_fmac_f32_e32 v27, v32, v26
  2cd8: v_fmac_f32_e32 v28, v31, v26
  2cdc: v_fmac_f32_e32 v22, v26, v30
L_2ce0:
  2ce0: s_mov_b64 exec, s[10:11]
  2ce4: v_mov_b32_e32 v26, 0x3f666666                        ; 0x3f666666=0.9f
  2cec: s_xor_b64 s[8:9], s[8:9], -1
  2cf0: s_waitcnt lgkmcnt(0)
  2cf4: s_and_saveexec_b64 s[16:17], s[8:9]
  2cf8: s_cbranch_execz 7                                    ; -> L_2d18
  2cfc: s_load_dwordx4 s[8:11], s[80:81], 0x120
  2d04: s_waitcnt lgkmcnt(0)
  2d08: s_buffer_load_dword s8, s[8:11], 0x114
  2d10: s_waitcnt lgkmcnt(0)
  2d14: v_mov_b32_e32 v26, s8
L_2d18:
  2d18: s_mov_b64 exec, s[16:17]
  2d1c: v_lshrrev_b32_e32 v13, 6, v13
  2d20: v_and_b32_e32 v13, 1, v13
  2d24: v_cmp_eq_u32_e64 s[8:9], 1, v13
  2d2c: s_or_b64 s[8:9], s[8:9], vcc
  2d30: s_and_saveexec_b64 s[16:17], s[8:9]
  2d34: s_cbranch_execz 15                                   ; -> L_2d74
  2d38: v_mul_legacy_f32_e32 v13, v18, v12
  2d3c: s_mov_b32 s8, 0x3ba3d70a                             ; 0x3ba3d70a=0.005f
  2d44: v_fma_f32 v29, 0x3ba3d70a, v24, s8                   ; 0x3ba3d70a=0.005f
  2d50: v_fmac_f32_e32 v13, v20, v11
  2d54: v_fmac_f32_e32 v13, v19, v10
  2d58: v_mul_legacy_f32_e32 v13, v13, v13
  2d5c: v_fma_f32 v13, -v13, v13, 1.0 clamp
  2d64: v_mul_legacy_f32_e32 v13, v13, v29
  2d68: v_fmac_f32_e32 v16, v13, v20
  2d6c: v_fmac_f32_e32 v14, v13, v18
  2d70: v_fmac_f32_e32 v15, v13, v19
L_2d74:
  2d74: s_andn2_b64 exec, s[16:17], exec
  2d78: s_cbranch_execz 24                                   ; -> L_2ddc
  2d7c: v_and_b32_e32 v13, 0xc20, v17
  2d84: v_cmp_ne_u32_e64 s[10:11], 5, v23
  2d8c: v_cmp_eq_u32_e64 s[8:9], 0, v13
  2d94: s_and_b64 s[0:1], s[0:1], s[8:9]
  2d98: s_and_b64 s[0:1], s[0:1], s[10:11]
  2d9c: s_and_saveexec_b64 s[0:1], s[0:1]
  2da0: v_mul_legacy_f32_e32 v13, v18, v12
  2da4: s_mov_b32 s8, 0x3ba3d70a                             ; 0x3ba3d70a=0.005f
  2dac: v_fma_f32 v17, 0x3ba3d70a, v24, s8                   ; 0x3ba3d70a=0.005f
  2db8: v_fmac_f32_e32 v13, v20, v11
  2dbc: v_fmac_f32_e32 v13, v19, v10
  2dc0: v_mul_legacy_f32_e32 v13, v13, v13
  2dc4: v_fma_f32 v13, -v13, v13, 1.0 clamp
  2dcc: v_mul_legacy_f32_e32 v13, v13, v17
  2dd0: v_fmac_f32_e32 v16, v13, v20
  2dd4: v_fmac_f32_e32 v14, v13, v18
  2dd8: v_fmac_f32_e32 v15, v13, v19
L_2ddc:
  2ddc: s_mov_b64 exec, s[16:17]
  2de0: s_load_dwordx4 s[8:11], s[80:81], 0x120
  2de8: v_mov_b32_e32 v13, 0x3ecccccd                        ; 0x3ecccccd=0.4f
  2df0: v_cndmask_b32_e32 v13, 0x40200000, v13, vcc          ; 0x40200000=2.5f
  2df8: v_max_f32_e32 v13, v2, v13
  2dfc: v_mul_legacy_f32_e32 v17, v13, v28
  2e00: v_sqrt_f32_e32 v13, v27
  2e04: s_waitcnt lgkmcnt(0)
  2e08: s_buffer_load_dword s8, s[8:11], 0xfc
  2e10: s_and_saveexec_b64 s[2:3], s[2:3]
  2e14: s_cbranch_execz 7                                    ; -> L_2e34
  2e18: v_mov_b32_e32 v18, 0x3e4ccccd                        ; 0x3e4ccccd=0.2f
  2e20: v_cndmask_b32_e32 v18, 0x41000000, v18, vcc          ; 0x41000000=8f
  2e28: v_min_f32_e32 v19, v18, v17
  2e2c: s_waitcnt lgkmcnt(0)
  2e30: v_mov_b32_e32 v18, s8
L_2e34:
  2e34: s_andn2_b64 exec, s[2:3], exec
  2e38: s_cbranch_execz 15                                   ; -> L_2e78
  2e3c: v_fma_f32 v18, 0x3f266666, v25, 1.0                  ; 0x3f266666=0.65f
  2e48: s_waitcnt lgkmcnt(0)
  2e4c: s_and_b32 s0, s8, 0xffffffef
  2e54: v_mov_b32_e32 v19, s0
  2e58: v_cmp_gt_f32_e64 s[0:1], v25, v24
  2e60: v_fmaak_f32 v20, v17, v18, 0xc1000000                ; 0xc1000000=-8f
  2e68: v_cndmask_b32_e64 v18, s8, v19, s[0:1]
  2e70: v_fmaak_f32 v19, v20, v25, 0x41000000                ; 0x41000000=8f
L_2e78:
  2e78: s_mov_b64 exec, s[2:3]
  2e7c: v_mul_legacy_f32_e32 v20, s13, v12
  2e80: v_mul_legacy_f32_e32 v12, s12, v19
  2e84: v_mul_legacy_f32_e32 v17, s13, v19
  2e88: v_mul_legacy_f32_e32 v19, s14, v19
  2e8c: s_waitcnt lgkmcnt(0)
  2e90: s_xor_b64 s[8:9], vcc, -1
  2e94: v_fmac_f32_e32 v20, s12, v11
  2e98: v_add_nc_u32_e32 v11, -3, v23
  2e9c: v_fmac_f32_e32 v20, s14, v10
  2ea0: v_cmp_lt_u32_e64 s[0:1], 1, v11
  2ea8: v_mov_b32_e32 v11, 0x3c4ccccd                        ; 0x3c4ccccd=0.0125f
  2eb0: v_cmp_gt_f32_e64 s[2:3], 0x80000000, v20             ; 0x80000000=-0f
  2ebc: s_and_b64 s[0:1], s[0:1], s[8:9]
  2ec0: v_cndmask_b32_e64 v10, 0, 1.0, s[2:3]
  2ec8: s_and_saveexec_b64 s[8:9], s[0:1]
  2ecc: s_cbranch_execz 7                                    ; -> L_2eec
  2ed0: s_load_dwordx4 s[0:3], s[80:81], 0x120
  2ed8: s_waitcnt lgkmcnt(0)
  2edc: s_buffer_load_dword s0, s[0:3], 0x9c
  2ee4: s_waitcnt lgkmcnt(0)
  2ee8: v_mov_b32_e32 v11, s0
L_2eec:
  2eec: s_mov_b64 exec, s[8:9]
  2ef0: s_load_dwordx4 s[0:3], s[80:81], 0x100
  2ef8: s_load_dwordx4 s[8:11], s[80:81], 0x120
  2f00: v_mov_b32_e32 v20, 0x3f933333                        ; 0x3f933333=1.15f
  2f08: v_sub_f32_e32 v25, v16, v12
  2f0c: v_sub_f32_e32 v17, v14, v17
  2f10: v_cndmask_b32_e64 v29, 1.0, 2.0, s[28:29]
  2f18: v_sub_f32_e32 v19, v15, v19
  2f1c: v_cndmask_b32_e32 v12, 0x3fa00000, v20, vcc          ; 0x3fa00000=1.25f
  2f24: v_mov_b32_e32 v23, 0x40c00000                        ; 0x40c00000=6f
  2f2c: v_lshrrev_b32_e32 v28, 2, v18
  2f30: v_lshrrev_b32_e32 v30, 9, v18
  2f34: v_cndmask_b32_e32 v23, 0x42000000, v23, vcc          ; 0x42000000=32f
  2f3c: v_and_b32_e32 v30, 1, v30
  2f40: v_rcp_f32_e32 v23, v23
  2f44: s_waitcnt lgkmcnt(0)
  2f48: s_buffer_load_dwordx2 s[30:31], s[0:3], 0x168
  2f50: s_buffer_load_dwordx16 s[8:23], s[8:11], 0x1f0
  2f58: s_buffer_load_dwordx2 s[28:29], s[0:3], 0x178
  2f60: s_waitcnt lgkmcnt(0)
  2f64: v_mul_legacy_f32_e32 v33, s31, v16
  2f68: v_mul_legacy_f32_e32 v20, s11, v25
  2f6c: v_mul_legacy_f32_e32 v27, s9, v25
  2f70: v_mul_legacy_f32_e32 v31, s8, v25
  2f74: s_buffer_load_dwordx2 s[8:9], s[0:3], 0x188
  2f7c: s_buffer_load_dwordx2 s[0:1], s[0:3], 0x198
  2f84: v_fmac_f32_e32 v20, s15, v17
  2f88: v_fmac_f32_e32 v27, s13, v17
  2f8c: v_fmac_f32_e32 v31, s12, v17
  2f90: v_mul_legacy_f32_e32 v35, s10, v25
  2f94: v_fmac_f32_e32 v33, s29, v14
  2f98: v_fmac_f32_e32 v20, s19, v19
  2f9c: v_fmac_f32_e32 v27, s17, v19
  2fa0: v_fmac_f32_e32 v31, s16, v19
  2fa4: v_mul_legacy_f32_e32 v16, s30, v16
  2fa8: v_fmac_f32_e32 v35, s14, v17
  2fac: v_add_f32_e32 v20, s23, v20
  2fb0: v_sub_f32_e64 v27, -s21, v27
  2fb8: v_add_f32_e32 v31, s20, v31
  2fbc: v_fmac_f32_e32 v16, s28, v14
  2fc0: v_fmac_f32_e32 v35, s18, v19
  2fc4: v_rcp_f32_e32 v32, v20
  2fc8: v_add_f32_e64 v34, v27, v20 div:2
  2fd0: v_add_f32_e64 v20, v31, v20 div:2
  2fd8: s_waitcnt lgkmcnt(0)
  2fdc: v_fmac_f32_e32 v33, s9, v15
  2fe0: v_fmac_f32_e32 v16, s8, v15
  2fe4: v_add_f32_e32 v15, s22, v35
  2fe8: v_add_f32_e32 v17, s1, v33
  2fec: v_add_f32_e32 v33, s0, v16
  2ff0: v_fma_f32 v25, v34, v32, -v9
  2ff8: v_fma_f32 v14, v20, v32, -v7
  3000: v_mov_b32_e32 v16, -1
  3004: v_rcp_f32_e32 v19, v17
  3008: v_and_b32_e32 v17, 1, v28
  300c: v_mul_legacy_f32_e32 v25, v25, v23
  3010: v_mul_legacy_f32_e32 v27, v14, v23
  3014: v_mul_legacy_f32_e32 v28, v15, v32
  3018: v_mul_legacy_f32_e32 v20, v20, v32
  301c: v_cmp_eq_u32_e32 vcc, 1, v17
  3020: v_mul_legacy_f32_e32 v14, s65, v25
  3024: v_mul_legacy_f32_e32 v31, s64, v27
  3028: s_mov_b64 s[0:1], exec
  302c: v_fma_f32 v17, v19, -v33, v28
  3034: v_cndmask_b32_e32 v15, v21, v22, vcc
  3038: v_mul_legacy_f32_e32 v14, v14, v14
  303c: v_mul_legacy_f32_e32 v22, v17, v23
  3040: v_cndmask_b32_e32 v17, v13, v26, vcc
  3044: v_fmac_f32_e32 v14, v31, v31
  3048: v_mul_legacy_f32_e32 v26, v33, v19
  304c: v_mul_legacy_f32_e32 v31, v27, v29
  3050: v_mul_legacy_f32_e32 v33, v25, v29
  3054: v_mul_legacy_f32_e32 v29, v22, v29
  3058: v_rsq_f32_e32 v14, v14
  305c: v_mul_legacy_f32_e32 v19, v34, v32
  3060: v_fmac_f32_e32 v7, v31, v14
  3064: v_fmac_f32_e32 v9, v33, v14
  3068: v_fmac_f32_e32 v26, v29, v14
  306c: v_mov_b32_e32 v14, 1.0
  3070: v_cmpx_eq_u32_e32 1, v30
  3074: v_sub_f32_e32 v14, v28, v26
  3078: v_sub_f32_e32 v16, v26, v14
  307c: v_max_f32_e64 v14, |v14|, v16
  3084: v_mov_b32_e32 v16, 0
  3088: s_mov_b64 exec, s[0:1]
  308c: s_load_dwordx4 s[0:3], s[4:5], 0x880
  3094: v_fma_f32 v29, v27, v24, v7
  309c: v_fma_f32 v30, v25, v24, v9
  30a4: v_and_b32_e32 v31, 32, v18
  30a8: v_fma_f32 v28, v22, v24, v26
  30b0: s_mov_b64 s[28:29], exec
  30b4: s_waitcnt lgkmcnt(0)
  30b8: s_buffer_load_dword s0, s[0:3], 0x218
  30c0: s_mov_b32 s1, 0xc00000
  30c8: s_brev_b32 s2, 40
  30cc: s_mov_b32 s3, 0
  30d0: s_waitcnt lgkmcnt(0)
  30d4: s_lshl_b32 s0, s0, 5
  30d8: s_load_dwordx8 s[8:15], s[6:7], s0
  30e0: s_movk_i32 s0, 0x1b6
  30e4: s_waitcnt lgkmcnt(0)
  30e8: image_sample_lz v29, [v29,v30], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  30f4: s_waitcnt vmcnt(0)
  30f8: v_cmp_gt_f32_e32 vcc, 0, v29
  30fc: v_and_b32_e32 v30, 0x7fffffff, v29
  3104: v_cndmask_b32_e32 v29, v17, v13, vcc
  3108: v_cmpx_eq_u32_e32 0, v31
  310c: s_cbranch_execz 0x2c4                                ; -> L_3c20
  3110: s_mov_b64 s[2:3], exec
  3114: v_cmpx_eq_u32_e32 -1, v16
  3118: s_cbranch_execz 16                                   ; -> L_315c
  311c: v_add_f32_e64 v19, s55, 1.0
  3124: v_cndmask_b32_e32 v20, v21, v15, vcc
  3128: s_mov_b64 s[16:17], exec
  312c: v_sub_f32_e32 v31, v19, v30
  3130: v_sub_f32_e32 v32, v19, v28
  3134: v_mov_b32_e32 v19, 1.0
  3138: v_mul_legacy_f32_e32 v20, v20, v31
  313c: v_cmpx_lt_f32_e32 v32, v20
  3140: v_cmp_lt_f32_e64 s[0:1], v30, v28
  3148: v_cndmask_b32_e64 v19, -1.0, 0, s[0:1]
  3150: v_fma_f32 v19, v19, v29, 1.0
  3158: s_mov_b64 exec, s[16:17]
L_315c:
  315c: s_andn2_b64 exec, s[2:3], exec
  3160: v_fmac_f32_e32 v28, v14, v23
  3164: v_mul_legacy_f32_e32 v19, v14, v23
  3168: v_sub_f32_e32 v20, v28, v30
  316c: v_sub_f32_e32 v28, 1.0, v29
  3170: v_cmp_lt_f32_e64 s[0:1], |v20|, v19
  3178: v_cndmask_b32_e64 v19, 1.0, v28, s[0:1]
  3180: s_mov_b64 exec, s[2:3]
  3184: v_add_f32_e32 v20, v7, v27
  3188: v_mul_legacy_f32_e32 v29, v27, v12
  318c: v_add_f32_e32 v28, v9, v25
  3190: v_mul_legacy_f32_e32 v30, v25, v12
  3194: s_movk_i32 s0, 0x1b6
  3198: s_mov_b32 s1, 0xc00000
  31a0: v_fma_f32 v7, v29, v24, v20
  31a8: s_brev_b32 s2, 40
  31ac: v_fma_f32 v9, v30, v24, v28
  31b4: s_mov_b32 s3, 0
  31b8: v_add_f32_e32 v27, v26, v22
  31bc: v_mul_legacy_f32_e32 v31, v22, v12
  31c0: image_sample_lz v25, [v7,v9], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  31cc: v_mul_legacy_f32_e32 v7, v23, v12
  31d0: s_mov_b64 s[2:3], exec
  31d4: v_fma_f32 v9, v31, v24, v27
  31dc: s_waitcnt vmcnt(0)
  31e0: v_cmp_gt_f32_e64 s[0:1], 0, v25
  31e8: v_and_b32_e32 v23, 0x7fffffff, v25
  31f0: v_cndmask_b32_e64 v22, v17, v13, s[0:1]
  31f8: v_cmpx_eq_u32_e32 -1, v16
  31fc: s_cbranch_execz 17                                   ; -> L_3244
  3200: v_add_f32_e64 v25, s55, 1.0
  3208: v_cndmask_b32_e64 v26, v21, v15, s[0:1]
  3210: s_mov_b64 s[16:17], exec
  3214: v_sub_f32_e32 v32, v25, v23
  3218: v_sub_f32_e32 v25, v25, v9
  321c: v_mul_legacy_f32_e32 v26, v26, v32
  3220: v_mov_b32_e32 v32, 1.0
  3224: v_cmpx_lt_f32_e32 v25, v26
  3228: v_cmp_lt_f32_e64 s[0:1], v23, v9
  3230: v_cndmask_b32_e64 v9, -1.0, 0, s[0:1]
  3238: v_fma_f32 v32, v9, v22, 1.0
  3240: s_mov_b64 exec, s[16:17]
L_3244:
  3244: s_andn2_b64 exec, s[2:3], exec
  3248: v_fmac_f32_e32 v9, v14, v7
  324c: v_mul_legacy_f32_e32 v25, v14, v7
  3250: v_sub_f32_e32 v22, 1.0, v22
  3254: v_sub_f32_e32 v23, v9, v23
  3258: v_cmp_lt_f32_e64 s[0:1], |v23|, v25
  3260: v_cndmask_b32_e64 v32, 1.0, v22, s[0:1]
  3268: s_mov_b64 exec, s[2:3]
  326c: v_add_f32_e32 v22, v28, v30
  3270: v_mul_legacy_f32_e32 v26, v30, v12
  3274: v_add_f32_e32 v9, v20, v29
  3278: v_mul_legacy_f32_e32 v25, v29, v12
  327c: s_movk_i32 s0, 0x1b6
  3280: s_mov_b32 s1, 0xc00000
  3288: v_fma_f32 v23, v26, v24, v22
  3290: s_brev_b32 s2, 40
  3294: v_fma_f32 v20, v25, v24, v9
  329c: s_mov_b32 s3, 0
  32a0: v_mul_legacy_f32_e32 v28, v7, v12
  32a4: image_sample_lz v29, [v20,v23], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  32b0: v_add_f32_e32 v23, v27, v31
  32b4: v_mul_legacy_f32_e32 v27, v31, v12
  32b8: v_mul_legacy_f32_e32 v20, v32, v19
  32bc: s_mov_b64 s[2:3], exec
  32c0: v_fma_f32 v19, v27, v24, v23
  32c8: s_waitcnt vmcnt(0)
  32cc: v_cmp_gt_f32_e64 s[0:1], 0, v29
  32d4: v_and_b32_e32 v30, 0x7fffffff, v29
  32dc: v_cndmask_b32_e64 v29, v17, v13, s[0:1]
  32e4: v_cmpx_eq_u32_e32 -1, v16
  32e8: s_cbranch_execz 17                                   ; -> L_3330
  32ec: v_add_f32_e64 v7, s55, 1.0
  32f4: v_cndmask_b32_e64 v31, v21, v15, s[0:1]
  32fc: s_mov_b64 s[16:17], exec
  3300: v_sub_f32_e32 v32, v7, v30
  3304: v_sub_f32_e32 v33, v7, v19
  3308: v_mov_b32_e32 v7, 1.0
  330c: v_mul_legacy_f32_e32 v31, v31, v32
  3310: v_cmpx_lt_f32_e32 v33, v31
  3314: v_cmp_lt_f32_e64 s[0:1], v30, v19
  331c: v_cndmask_b32_e64 v7, -1.0, 0, s[0:1]
  3324: v_fma_f32 v7, v7, v29, 1.0
  332c: s_mov_b64 exec, s[16:17]
L_3330:
  3330: s_andn2_b64 exec, s[2:3], exec
  3334: v_fmac_f32_e32 v19, v14, v28
  3338: v_mul_legacy_f32_e32 v7, v14, v28
  333c: v_sub_f32_e32 v29, 1.0, v29
  3340: v_sub_f32_e32 v19, v19, v30
  3344: v_cmp_lt_f32_e64 s[0:1], |v19|, v7
  334c: v_cndmask_b32_e64 v7, 1.0, v29, s[0:1]
  3354: s_mov_b64 exec, s[2:3]
  3358: v_add_f32_e32 v29, v9, v25
  335c: v_add_f32_e32 v30, v22, v26
  3360: v_mul_legacy_f32_e32 v25, v25, v12
  3364: v_mul_legacy_f32_e32 v26, v26, v12
  3368: s_movk_i32 s0, 0x1b6
  336c: s_mov_b32 s1, 0xc00000
  3374: s_brev_b32 s2, 40
  3378: v_fma_f32 v9, v25, v24, v29
  3380: v_fma_f32 v19, v26, v24, v30
  3388: s_mov_b32 s3, 0
  338c: v_mul_legacy_f32_e32 v7, v20, v7
  3390: v_mul_legacy_f32_e32 v20, v28, v12
  3394: image_sample_lz v31, [v9,v19], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  33a0: v_add_f32_e32 v9, v23, v27
  33a4: v_mul_legacy_f32_e32 v19, v27, v12
  33a8: s_mov_b64 s[2:3], exec
  33ac: v_fma_f32 v22, v19, v24, v9
  33b4: s_waitcnt vmcnt(0)
  33b8: v_cmp_gt_f32_e64 s[0:1], 0, v31
  33c0: v_and_b32_e32 v28, 0x7fffffff, v31
  33c8: v_cndmask_b32_e64 v23, v17, v13, s[0:1]
  33d0: v_cmpx_eq_u32_e32 -1, v16
  33d4: s_cbranch_execz 17                                   ; -> L_341c
  33d8: v_add_f32_e64 v27, s55, 1.0
  33e0: v_cndmask_b32_e64 v31, v21, v15, s[0:1]
  33e8: s_mov_b64 s[16:17], exec
  33ec: v_sub_f32_e32 v32, v27, v28
  33f0: v_sub_f32_e32 v33, v27, v22
  33f4: v_mov_b32_e32 v27, 1.0
  33f8: v_mul_legacy_f32_e32 v31, v31, v32
  33fc: v_cmpx_lt_f32_e32 v33, v31
  3400: v_cmp_lt_f32_e64 s[0:1], v28, v22
  3408: v_cndmask_b32_e64 v22, -1.0, 0, s[0:1]
  3410: v_fma_f32 v27, v22, v23, 1.0
  3418: s_mov_b64 exec, s[16:17]
L_341c:
  341c: s_andn2_b64 exec, s[2:3], exec
  3420: v_fmac_f32_e32 v22, v14, v20
  3424: v_mul_legacy_f32_e32 v27, v14, v20
  3428: v_sub_f32_e32 v23, 1.0, v23
  342c: v_sub_f32_e32 v22, v22, v28
  3430: v_cmp_lt_f32_e64 s[0:1], |v22|, v27
  3438: v_cndmask_b32_e64 v27, 1.0, v23, s[0:1]
  3440: s_mov_b64 exec, s[2:3]
  3444: v_add_f32_e32 v22, v29, v25
  3448: v_add_f32_e32 v23, v30, v26
  344c: v_mul_legacy_f32_e32 v25, v25, v12
  3450: v_mul_legacy_f32_e32 v26, v26, v12
  3454: s_movk_i32 s0, 0x1b6
  3458: s_mov_b32 s1, 0xc00000
  3460: s_brev_b32 s2, 40
  3464: v_fma_f32 v28, v25, v24, v22
  346c: v_fma_f32 v29, v26, v24, v23
  3474: s_mov_b32 s3, 0
  3478: v_and_b32_e32 v18, 16, v18
  347c: v_add_f32_e32 v9, v9, v19
  3480: v_mul_legacy_f32_e32 v7, v7, v27
  3484: image_sample_lz v29, [v28,v29], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3490: v_cmp_eq_u32_e64 s[0:1], 0, v18
  3498: v_mul_legacy_f32_e32 v18, v19, v12
  349c: v_mul_legacy_f32_e32 v19, v20, v12
  34a0: s_waitcnt vmcnt(0)
  34a4: v_cmp_gt_f32_e64 s[2:3], 0, v29
  34ac: v_and_b32_e32 v29, 0x7fffffff, v29
  34b4: s_or_b64 s[16:17], s[0:1], s[2:3]
  34b8: v_cndmask_b32_e64 v28, 0, 1.0, s[16:17]
  34c0: s_mov_b64 s[16:17], exec
  34c4: v_mul_legacy_f32_e32 v30, v28, v17
  34c8: v_fma_f32 v28, v18, v24, v9
  34d0: v_cndmask_b32_e64 v20, v30, v13, s[2:3]
  34d8: v_cmpx_eq_u32_e32 -1, v16
  34dc: s_cbranch_execz 17                                   ; -> L_3524
  34e0: v_add_f32_e64 v27, s55, 1.0
  34e8: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  34f0: s_mov_b64 s[18:19], exec
  34f4: v_sub_f32_e32 v31, v27, v29
  34f8: v_sub_f32_e32 v32, v27, v28
  34fc: v_mov_b32_e32 v27, 1.0
  3500: v_mul_legacy_f32_e32 v30, v30, v31
  3504: v_cmpx_lt_f32_e32 v32, v30
  3508: v_cmp_lt_f32_e64 s[2:3], v29, v28
  3510: v_cndmask_b32_e64 v27, -1.0, 0, s[2:3]
  3518: v_fma_f32 v27, v20, v27, 1.0
  3520: s_mov_b64 exec, s[18:19]
L_3524:
  3524: s_andn2_b64 exec, s[16:17], exec
  3528: v_fmac_f32_e32 v28, v14, v19
  352c: v_mul_legacy_f32_e32 v27, v14, v19
  3530: v_sub_f32_e32 v20, 1.0, v20
  3534: v_sub_f32_e32 v28, v28, v29
  3538: v_cmp_lt_f32_e64 s[2:3], |v28|, v27
  3540: v_cndmask_b32_e64 v27, 1.0, v20, s[2:3]
  3548: s_mov_b64 exec, s[16:17]
  354c: v_add_f32_e32 v20, v22, v25
  3550: v_add_f32_e32 v22, v23, v26
  3554: v_mul_legacy_f32_e32 v23, v25, v12
  3558: v_mul_legacy_f32_e32 v25, v26, v12
  355c: s_movk_i32 s16, 0x1b6
  3560: s_mov_b32 s17, 0xc00000
  3568: s_brev_b32 s18, 40
  356c: v_fma_f32 v26, v23, v24, v20
  3574: v_fma_f32 v28, v25, v24, v22
  357c: s_mov_b32 s19, 0
  3580: v_add_f32_e32 v9, v9, v18
  3584: v_mul_legacy_f32_e32 v18, v18, v12
  3588: v_mul_legacy_f32_e32 v7, v7, v27
  358c: image_sample_lz v26, [v26,v28], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3598: v_mul_legacy_f32_e32 v19, v19, v12
  359c: v_fma_f32 v27, v18, v24, v9
  35a4: s_waitcnt vmcnt(0)
  35a8: v_cmp_gt_f32_e64 s[2:3], 0, v26
  35b0: v_and_b32_e32 v29, 0x7fffffff, v26
  35b8: s_or_b64 s[16:17], s[0:1], s[2:3]
  35bc: v_cndmask_b32_e64 v28, 0, 1.0, s[16:17]
  35c4: s_mov_b64 s[16:17], exec
  35c8: v_mul_legacy_f32_e32 v28, v28, v17
  35cc: v_cndmask_b32_e64 v28, v28, v13, s[2:3]
  35d4: v_cmpx_eq_u32_e32 -1, v16
  35d8: s_cbranch_execz 17                                   ; -> L_3620
  35dc: v_add_f32_e64 v26, s55, 1.0
  35e4: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  35ec: s_mov_b64 s[18:19], exec
  35f0: v_sub_f32_e32 v31, v26, v29
  35f4: v_sub_f32_e32 v32, v26, v27
  35f8: v_mov_b32_e32 v26, 1.0
  35fc: v_mul_legacy_f32_e32 v30, v30, v31
  3600: v_cmpx_lt_f32_e32 v32, v30
  3604: v_cmp_lt_f32_e64 s[2:3], v29, v27
  360c: v_cndmask_b32_e64 v26, -1.0, 0, s[2:3]
  3614: v_fma_f32 v26, v28, v26, 1.0
  361c: s_mov_b64 exec, s[18:19]
L_3620:
  3620: s_andn2_b64 exec, s[16:17], exec
  3624: v_fmac_f32_e32 v27, v14, v19
  3628: v_mul_legacy_f32_e32 v26, v14, v19
  362c: v_sub_f32_e32 v28, 1.0, v28
  3630: v_sub_f32_e32 v27, v27, v29
  3634: v_cmp_lt_f32_e64 s[2:3], |v27|, v26
  363c: v_cndmask_b32_e64 v26, 1.0, v28, s[2:3]
  3644: s_mov_b64 exec, s[16:17]
  3648: v_add_f32_e32 v20, v20, v23
  364c: v_add_f32_e32 v22, v22, v25
  3650: v_mul_legacy_f32_e32 v23, v23, v12
  3654: v_mul_legacy_f32_e32 v25, v25, v12
  3658: s_movk_i32 s16, 0x1b6
  365c: s_mov_b32 s17, 0xc00000
  3664: s_brev_b32 s18, 40
  3668: v_fma_f32 v27, v23, v24, v20
  3670: v_fma_f32 v28, v25, v24, v22
  3678: s_mov_b32 s19, 0
  367c: v_add_f32_e32 v9, v9, v18
  3680: v_mul_legacy_f32_e32 v18, v18, v12
  3684: v_mul_legacy_f32_e32 v7, v7, v26
  3688: image_sample_lz v28, [v27,v28], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3694: v_mul_legacy_f32_e32 v19, v19, v12
  3698: s_waitcnt vmcnt(0)
  369c: v_cmp_gt_f32_e64 s[2:3], 0, v28
  36a4: v_and_b32_e32 v29, 0x7fffffff, v28
  36ac: s_or_b64 s[16:17], s[0:1], s[2:3]
  36b0: v_cndmask_b32_e64 v27, 0, 1.0, s[16:17]
  36b8: s_mov_b64 s[16:17], exec
  36bc: v_mul_legacy_f32_e32 v30, v27, v17
  36c0: v_fma_f32 v27, v18, v24, v9
  36c8: v_cndmask_b32_e64 v28, v30, v13, s[2:3]
  36d0: v_cmpx_eq_u32_e32 -1, v16
  36d4: s_cbranch_execz 17                                   ; -> L_371c
  36d8: v_add_f32_e64 v26, s55, 1.0
  36e0: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  36e8: s_mov_b64 s[18:19], exec
  36ec: v_sub_f32_e32 v31, v26, v29
  36f0: v_sub_f32_e32 v32, v26, v27
  36f4: v_mov_b32_e32 v26, 1.0
  36f8: v_mul_legacy_f32_e32 v30, v30, v31
  36fc: v_cmpx_lt_f32_e32 v32, v30
  3700: v_cmp_lt_f32_e64 s[2:3], v29, v27
  3708: v_cndmask_b32_e64 v26, -1.0, 0, s[2:3]
  3710: v_fma_f32 v26, v28, v26, 1.0
  3718: s_mov_b64 exec, s[18:19]
L_371c:
  371c: s_andn2_b64 exec, s[16:17], exec
  3720: v_fmac_f32_e32 v27, v14, v19
  3724: v_mul_legacy_f32_e32 v26, v14, v19
  3728: v_sub_f32_e32 v28, 1.0, v28
  372c: v_sub_f32_e32 v27, v27, v29
  3730: v_cmp_lt_f32_e64 s[2:3], |v27|, v26
  3738: v_cndmask_b32_e64 v26, 1.0, v28, s[2:3]
  3740: s_mov_b64 exec, s[16:17]
  3744: v_add_f32_e32 v20, v20, v23
  3748: v_add_f32_e32 v22, v22, v25
  374c: v_mul_legacy_f32_e32 v23, v23, v12
  3750: v_mul_legacy_f32_e32 v25, v25, v12
  3754: s_movk_i32 s16, 0x1b6
  3758: s_mov_b32 s17, 0xc00000
  3760: s_brev_b32 s18, 40
  3764: v_fma_f32 v27, v23, v24, v20
  376c: v_fma_f32 v28, v25, v24, v22
  3774: s_mov_b32 s19, 0
  3778: v_add_f32_e32 v9, v9, v18
  377c: v_mul_legacy_f32_e32 v18, v18, v12
  3780: v_mul_legacy_f32_e32 v7, v7, v26
  3784: image_sample_lz v28, [v27,v28], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3790: v_mul_legacy_f32_e32 v19, v19, v12
  3794: s_waitcnt vmcnt(0)
  3798: v_cmp_gt_f32_e64 s[2:3], 0, v28
  37a0: v_and_b32_e32 v29, 0x7fffffff, v28
  37a8: s_or_b64 s[16:17], s[0:1], s[2:3]
  37ac: v_cndmask_b32_e64 v27, 0, 1.0, s[16:17]
  37b4: s_mov_b64 s[16:17], exec
  37b8: v_mul_legacy_f32_e32 v30, v27, v17
  37bc: v_fma_f32 v27, v18, v24, v9
  37c4: v_cndmask_b32_e64 v28, v30, v13, s[2:3]
  37cc: v_cmpx_eq_u32_e32 -1, v16
  37d0: s_cbranch_execz 17                                   ; -> L_3818
  37d4: v_add_f32_e64 v26, s55, 1.0
  37dc: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  37e4: s_mov_b64 s[18:19], exec
  37e8: v_sub_f32_e32 v31, v26, v29
  37ec: v_sub_f32_e32 v32, v26, v27
  37f0: v_mov_b32_e32 v26, 1.0
  37f4: v_mul_legacy_f32_e32 v30, v30, v31
  37f8: v_cmpx_lt_f32_e32 v32, v30
  37fc: v_cmp_lt_f32_e64 s[2:3], v29, v27
  3804: v_cndmask_b32_e64 v26, -1.0, 0, s[2:3]
  380c: v_fma_f32 v26, v28, v26, 1.0
  3814: s_mov_b64 exec, s[18:19]
L_3818:
  3818: s_andn2_b64 exec, s[16:17], exec
  381c: v_fmac_f32_e32 v27, v14, v19
  3820: v_mul_legacy_f32_e32 v26, v14, v19
  3824: v_sub_f32_e32 v28, 1.0, v28
  3828: v_sub_f32_e32 v27, v27, v29
  382c: v_cmp_lt_f32_e64 s[2:3], |v27|, v26
  3834: v_cndmask_b32_e64 v26, 1.0, v28, s[2:3]
  383c: s_mov_b64 exec, s[16:17]
  3840: v_add_f32_e32 v20, v20, v23
  3844: v_add_f32_e32 v22, v22, v25
  3848: v_mul_legacy_f32_e32 v23, v23, v12
  384c: v_mul_legacy_f32_e32 v25, v25, v12
  3850: s_movk_i32 s16, 0x1b6
  3854: s_mov_b32 s17, 0xc00000
  385c: s_brev_b32 s18, 40
  3860: v_fma_f32 v27, v23, v24, v20
  3868: v_fma_f32 v28, v25, v24, v22
  3870: s_mov_b32 s19, 0
  3874: v_add_f32_e32 v9, v9, v18
  3878: v_mul_legacy_f32_e32 v18, v18, v12
  387c: v_mul_legacy_f32_e32 v7, v7, v26
  3880: image_sample_lz v28, [v27,v28], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  388c: v_mul_legacy_f32_e32 v19, v19, v12
  3890: s_waitcnt vmcnt(0)
  3894: v_cmp_gt_f32_e64 s[2:3], 0, v28
  389c: v_and_b32_e32 v29, 0x7fffffff, v28
  38a4: s_or_b64 s[16:17], s[0:1], s[2:3]
  38a8: v_cndmask_b32_e64 v27, 0, 1.0, s[16:17]
  38b0: s_mov_b64 s[16:17], exec
  38b4: v_mul_legacy_f32_e32 v30, v27, v17
  38b8: v_fma_f32 v27, v18, v24, v9
  38c0: v_cndmask_b32_e64 v26, v30, v13, s[2:3]
  38c8: v_cmpx_eq_u32_e32 -1, v16
  38cc: s_cbranch_execz 17                                   ; -> L_3914
  38d0: v_add_f32_e64 v28, s55, 1.0
  38d8: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  38e0: s_mov_b64 s[18:19], exec
  38e4: v_sub_f32_e32 v31, v28, v29
  38e8: v_sub_f32_e32 v32, v28, v27
  38ec: v_mov_b32_e32 v28, 1.0
  38f0: v_mul_legacy_f32_e32 v30, v30, v31
  38f4: v_cmpx_lt_f32_e32 v32, v30
  38f8: v_cmp_lt_f32_e64 s[2:3], v29, v27
  3900: v_cndmask_b32_e64 v27, -1.0, 0, s[2:3]
  3908: v_fma_f32 v28, v26, v27, 1.0
  3910: s_mov_b64 exec, s[18:19]
L_3914:
  3914: s_andn2_b64 exec, s[16:17], exec
  3918: v_fmac_f32_e32 v27, v14, v19
  391c: v_mul_legacy_f32_e32 v28, v14, v19
  3920: v_sub_f32_e32 v26, 1.0, v26
  3924: v_sub_f32_e32 v27, v27, v29
  3928: v_cmp_lt_f32_e64 s[2:3], |v27|, v28
  3930: v_cndmask_b32_e64 v28, 1.0, v26, s[2:3]
  3938: s_mov_b64 exec, s[16:17]
  393c: v_add_f32_e32 v22, v22, v25
  3940: v_mul_legacy_f32_e32 v25, v25, v12
  3944: v_add_f32_e32 v20, v20, v23
  3948: v_mul_legacy_f32_e32 v26, v23, v12
  394c: s_movk_i32 s16, 0x1b6
  3950: s_mov_b32 s17, 0xc00000
  3958: v_fma_f32 v27, v25, v24, v22
  3960: s_brev_b32 s18, 40
  3964: v_fma_f32 v23, v26, v24, v20
  396c: s_mov_b32 s19, 0
  3970: v_mul_legacy_f32_e32 v7, v7, v28
  3974: v_mul_legacy_f32_e32 v28, v19, v12
  3978: image_sample_lz v29, [v23,v27], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3984: v_add_f32_e32 v23, v9, v18
  3988: v_mul_legacy_f32_e32 v27, v18, v12
  398c: v_fma_f32 v19, v27, v24, v23
  3994: s_waitcnt vmcnt(0)
  3998: v_cmp_gt_f32_e64 s[2:3], 0, v29
  39a0: v_and_b32_e32 v18, 0x7fffffff, v29
  39a8: s_or_b64 s[16:17], s[0:1], s[2:3]
  39ac: v_cndmask_b32_e64 v30, 0, 1.0, s[16:17]
  39b4: s_mov_b64 s[16:17], exec
  39b8: v_mul_legacy_f32_e32 v9, v30, v17
  39bc: v_cndmask_b32_e64 v9, v9, v13, s[2:3]
  39c4: v_cmpx_eq_u32_e32 -1, v16
  39c8: s_cbranch_execz 17                                   ; -> L_3a10
  39cc: v_add_f32_e64 v29, s55, 1.0
  39d4: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  39dc: s_mov_b64 s[18:19], exec
  39e0: v_sub_f32_e32 v31, v29, v18
  39e4: v_sub_f32_e32 v32, v29, v19
  39e8: v_mov_b32_e32 v29, 1.0
  39ec: v_mul_legacy_f32_e32 v30, v30, v31
  39f0: v_cmpx_lt_f32_e32 v32, v30
  39f4: v_cmp_lt_f32_e64 s[2:3], v18, v19
  39fc: v_cndmask_b32_e64 v18, -1.0, 0, s[2:3]
  3a04: v_fma_f32 v29, v9, v18, 1.0
  3a0c: s_mov_b64 exec, s[18:19]
L_3a10:
  3a10: s_andn2_b64 exec, s[16:17], exec
  3a14: v_fmac_f32_e32 v19, v14, v28
  3a18: v_mul_legacy_f32_e32 v29, v14, v28
  3a1c: v_sub_f32_e32 v9, 1.0, v9
  3a20: v_sub_f32_e32 v18, v19, v18
  3a24: v_cmp_lt_f32_e64 s[2:3], |v18|, v29
  3a2c: v_cndmask_b32_e64 v29, 1.0, v9, s[2:3]
  3a34: s_mov_b64 exec, s[16:17]
  3a38: v_add_f32_e32 v18, v20, v26
  3a3c: v_add_f32_e32 v9, v22, v25
  3a40: v_mul_legacy_f32_e32 v19, v25, v12
  3a44: v_mul_legacy_f32_e32 v20, v26, v12
  3a48: s_movk_i32 s16, 0x1b6
  3a4c: s_mov_b32 s17, 0xc00000
  3a54: s_brev_b32 s18, 40
  3a58: v_fma_f32 v25, v19, v24, v9
  3a60: v_fma_f32 v22, v20, v24, v18
  3a68: s_mov_b32 s19, 0
  3a6c: v_add_f32_e32 v23, v23, v27
  3a70: image_sample_lz v30, [v22,v25], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3a7c: v_mul_legacy_f32_e32 v25, v27, v12
  3a80: v_fma_f32 v26, v25, v24, v23
  3a88: s_waitcnt vmcnt(0)
  3a8c: v_cmp_gt_f32_e64 s[2:3], 0, v30
  3a94: s_or_b64 s[16:17], s[0:1], s[2:3]
  3a98: v_cndmask_b32_e64 v22, 0, 1.0, s[16:17]
  3aa0: s_mov_b64 s[16:17], exec
  3aa4: v_mul_legacy_f32_e32 v27, v22, v17
  3aa8: v_mul_legacy_f32_e32 v22, v7, v29
  3aac: v_mul_legacy_f32_e32 v7, v28, v12
  3ab0: v_and_b32_e32 v28, 0x7fffffff, v30
  3ab8: v_cndmask_b32_e64 v27, v27, v13, s[2:3]
  3ac0: v_cmpx_eq_u32_e32 -1, v16
  3ac4: s_cbranch_execz 17                                   ; -> L_3b0c
  3ac8: v_add_f32_e64 v29, s55, 1.0
  3ad0: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  3ad8: s_mov_b64 s[18:19], exec
  3adc: v_sub_f32_e32 v31, v29, v28
  3ae0: v_sub_f32_e32 v32, v29, v26
  3ae4: v_mov_b32_e32 v29, 1.0
  3ae8: v_mul_legacy_f32_e32 v30, v30, v31
  3aec: v_cmpx_lt_f32_e32 v32, v30
  3af0: v_cmp_lt_f32_e64 s[2:3], v28, v26
  3af8: v_cndmask_b32_e64 v26, -1.0, 0, s[2:3]
  3b00: v_fma_f32 v29, v27, v26, 1.0
  3b08: s_mov_b64 exec, s[18:19]
L_3b0c:
  3b0c: s_andn2_b64 exec, s[16:17], exec
  3b10: v_fmac_f32_e32 v26, v14, v7
  3b14: v_mul_legacy_f32_e32 v29, v14, v7
  3b18: v_sub_f32_e32 v27, 1.0, v27
  3b1c: v_sub_f32_e32 v26, v26, v28
  3b20: v_cmp_lt_f32_e64 s[2:3], |v26|, v29
  3b28: v_cndmask_b32_e64 v29, 1.0, v27, s[2:3]
  3b30: s_mov_b64 exec, s[16:17]
  3b34: v_mul_legacy_f32_e32 v24, v12, v24
  3b38: s_movk_i32 s16, 0x1b6
  3b3c: s_mov_b32 s17, 0xc00000
  3b44: s_brev_b32 s18, 40
  3b48: s_mov_b32 s19, 0
  3b4c: v_fmac_f32_e32 v19, v24, v19
  3b50: v_fmac_f32_e32 v20, v24, v20
  3b54: v_fmac_f32_e32 v25, v24, v25
  3b58: v_mul_legacy_f32_e32 v22, v22, v29
  3b5c: v_add_f32_e32 v19, v19, v9
  3b60: v_add_f32_e32 v18, v20, v18
  3b64: v_add_f32_e32 v9, v25, v23
  3b68: image_sample_lz v18, v[18:19], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3b70: v_nop
  3b74: s_mov_b64 s[16:17], exec
  3b78: s_waitcnt vmcnt(0)
  3b7c: v_cmp_gt_f32_e64 s[2:3], 0, v18
  3b84: v_and_b32_e32 v18, 0x7fffffff, v18
  3b8c: s_or_b64 s[0:1], s[0:1], s[2:3]
  3b90: v_cndmask_b32_e64 v19, 0, 1.0, s[0:1]
  3b98: v_mul_legacy_f32_e32 v19, v19, v17
  3b9c: v_cndmask_b32_e64 v13, v19, v13, s[2:3]
  3ba4: v_cmpx_eq_u32_e32 -1, v16
  3ba8: s_cbranch_execz 17                                   ; -> L_3bf0
  3bac: v_add_f32_e64 v7, s55, 1.0
  3bb4: v_cndmask_b32_e64 v15, v21, v15, s[2:3]
  3bbc: s_mov_b64 s[2:3], exec
  3bc0: v_sub_f32_e32 v16, v7, v18
  3bc4: v_sub_f32_e32 v17, v7, v9
  3bc8: v_mov_b32_e32 v7, 1.0
  3bcc: v_mul_legacy_f32_e32 v15, v15, v16
  3bd0: v_cmpx_lt_f32_e32 v17, v15
  3bd4: v_cmp_lt_f32_e64 s[0:1], v18, v9
  3bdc: v_cndmask_b32_e64 v7, -1.0, 0, s[0:1]
  3be4: v_fma_f32 v7, v13, v7, 1.0
  3bec: s_mov_b64 exec, s[2:3]
L_3bf0:
  3bf0: s_andn2_b64 exec, s[16:17], exec
  3bf4: v_mul_legacy_f32_e32 v7, v7, v12
  3bf8: v_sub_f32_e32 v12, 1.0, v13
  3bfc: v_fmac_f32_e32 v9, v14, v7
  3c00: v_mul_legacy_f32_e32 v7, v14, v7
  3c04: v_sub_f32_e32 v9, v9, v18
  3c08: v_cmp_lt_f32_e64 s[0:1], |v9|, v7
  3c10: v_cndmask_b32_e64 v7, 1.0, v12, s[0:1]
  3c18: s_mov_b64 exec, s[16:17]
  3c1c: v_mul_legacy_f32_e32 v7, v22, v7
L_3c20:
  3c20: s_andn2_b64 exec, s[28:29], exec
  3c24: s_cbranch_execz 0x293                                ; -> L_4674
  3c28: s_mov_b64 s[0:1], exec
  3c2c: v_cmpx_eq_u32_e32 -1, v16
  3c30: s_cbranch_execz 15                                   ; -> L_3c70
  3c34: v_add_f32_e64 v18, s55, 1.0
  3c3c: v_cndmask_b32_e32 v31, v21, v15, vcc
  3c40: s_mov_b64 s[2:3], exec
  3c44: v_sub_f32_e32 v32, v18, v30
  3c48: v_sub_f32_e32 v33, v18, v28
  3c4c: v_mov_b32_e32 v18, 1.0
  3c50: v_mul_legacy_f32_e32 v31, v31, v32
  3c54: v_cmpx_lt_f32_e32 v33, v31
  3c58: v_cmp_lt_f32_e32 vcc, v30, v28
  3c5c: v_cndmask_b32_e64 v18, -1.0, 0, vcc
  3c64: v_fma_f32 v18, v18, v29, 1.0
  3c6c: s_mov_b64 exec, s[2:3]
L_3c70:
  3c70: s_andn2_b64 exec, s[0:1], exec
  3c74: v_fmac_f32_e32 v28, v14, v23
  3c78: v_mul_legacy_f32_e32 v18, v14, v23
  3c7c: v_sub_f32_e32 v29, 1.0, v29
  3c80: v_sub_f32_e32 v28, v28, v30
  3c84: v_cmp_lt_f32_e64 vcc, |v28|, v18
  3c8c: v_cndmask_b32_e32 v18, 1.0, v29, vcc
  3c90: s_mov_b64 exec, s[0:1]
  3c94: v_add_f32_e32 v28, v7, v27
  3c98: v_mul_legacy_f32_e32 v27, v27, v12
  3c9c: v_add_f32_e32 v29, v9, v25
  3ca0: v_mul_legacy_f32_e32 v30, v25, v12
  3ca4: s_movk_i32 s0, 0x1b6
  3ca8: s_mov_b32 s1, 0xc00000
  3cb0: v_fma_f32 v7, v27, v24, v28
  3cb8: s_brev_b32 s2, 40
  3cbc: v_fma_f32 v9, v30, v24, v29
  3cc4: s_mov_b32 s3, 0
  3cc8: v_add_f32_e32 v25, v26, v22
  3ccc: v_mul_legacy_f32_e32 v31, v22, v12
  3cd0: image_sample_lz v9, [v7,v9], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3cdc: v_mul_legacy_f32_e32 v7, v23, v12
  3ce0: s_mov_b64 s[0:1], exec
  3ce4: v_fma_f32 v22, v31, v24, v25
  3cec: s_waitcnt vmcnt(0)
  3cf0: v_cmp_gt_f32_e32 vcc, 0, v9
  3cf4: v_and_b32_e32 v23, 0x7fffffff, v9
  3cfc: v_cndmask_b32_e32 v9, v17, v13, vcc
  3d00: v_cmpx_eq_u32_e32 -1, v16
  3d04: s_cbranch_execz 15                                   ; -> L_3d44
  3d08: v_add_f32_e64 v26, s55, 1.0
  3d10: v_cndmask_b32_e32 v32, v21, v15, vcc
  3d14: s_mov_b64 s[2:3], exec
  3d18: v_sub_f32_e32 v33, v26, v23
  3d1c: v_sub_f32_e32 v26, v26, v22
  3d20: v_mul_legacy_f32_e32 v33, v32, v33
  3d24: v_mov_b32_e32 v32, 1.0
  3d28: v_cmpx_lt_f32_e32 v26, v33
  3d2c: v_cmp_lt_f32_e32 vcc, v23, v22
  3d30: v_cndmask_b32_e64 v22, -1.0, 0, vcc
  3d38: v_fma_f32 v32, v22, v9, 1.0
  3d40: s_mov_b64 exec, s[2:3]
L_3d44:
  3d44: s_andn2_b64 exec, s[0:1], exec
  3d48: v_fmac_f32_e32 v22, v14, v7
  3d4c: v_mul_legacy_f32_e32 v26, v14, v7
  3d50: v_sub_f32_e32 v9, 1.0, v9
  3d54: v_sub_f32_e32 v23, v22, v23
  3d58: v_cmp_lt_f32_e64 vcc, |v23|, v26
  3d60: v_cndmask_b32_e32 v32, 1.0, v9, vcc
  3d64: s_mov_b64 exec, s[0:1]
  3d68: v_add_f32_e32 v9, v28, v27
  3d6c: v_add_f32_e32 v22, v29, v30
  3d70: v_mul_legacy_f32_e32 v26, v27, v12
  3d74: v_mul_legacy_f32_e32 v28, v30, v12
  3d78: s_movk_i32 s0, 0x1b6
  3d7c: s_mov_b32 s1, 0xc00000
  3d84: s_brev_b32 s2, 40
  3d88: v_fma_f32 v23, v26, v24, v9
  3d90: v_fma_f32 v27, v28, v24, v22
  3d98: s_mov_b32 s3, 0
  3d9c: v_mul_legacy_f32_e32 v29, v31, v12
  3da0: v_mul_legacy_f32_e32 v30, v7, v12
  3da4: image_sample_lz v33, [v23,v27], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3db0: v_add_f32_e32 v23, v25, v31
  3db4: v_mul_legacy_f32_e32 v25, v32, v18
  3db8: s_mov_b64 s[0:1], exec
  3dbc: v_fma_f32 v27, v29, v24, v23
  3dc4: s_waitcnt vmcnt(0)
  3dc8: v_cmp_gt_f32_e32 vcc, 0, v33
  3dcc: v_and_b32_e32 v18, 0x7fffffff, v33
  3dd4: v_cndmask_b32_e32 v7, v17, v13, vcc
  3dd8: v_cmpx_eq_u32_e32 -1, v16
  3ddc: s_cbranch_execz 15                                   ; -> L_3e1c
  3de0: v_add_f32_e64 v31, s55, 1.0
  3de8: v_cndmask_b32_e32 v32, v21, v15, vcc
  3dec: s_mov_b64 s[2:3], exec
  3df0: v_sub_f32_e32 v33, v31, v18
  3df4: v_sub_f32_e32 v34, v31, v27
  3df8: v_mov_b32_e32 v31, 1.0
  3dfc: v_mul_legacy_f32_e32 v32, v32, v33
  3e00: v_cmpx_lt_f32_e32 v34, v32
  3e04: v_cmp_lt_f32_e32 vcc, v18, v27
  3e08: v_cndmask_b32_e64 v18, -1.0, 0, vcc
  3e10: v_fma_f32 v31, v18, v7, 1.0
  3e18: s_mov_b64 exec, s[2:3]
L_3e1c:
  3e1c: s_andn2_b64 exec, s[0:1], exec
  3e20: v_fmac_f32_e32 v27, v14, v30
  3e24: v_mul_legacy_f32_e32 v31, v14, v30
  3e28: v_sub_f32_e32 v7, 1.0, v7
  3e2c: v_sub_f32_e32 v18, v27, v18
  3e30: v_cmp_lt_f32_e64 vcc, |v18|, v31
  3e38: v_cndmask_b32_e32 v31, 1.0, v7, vcc
  3e3c: s_mov_b64 exec, s[0:1]
  3e40: v_add_f32_e32 v7, v9, v26
  3e44: v_add_f32_e32 v27, v22, v28
  3e48: v_mul_legacy_f32_e32 v9, v26, v12
  3e4c: v_mul_legacy_f32_e32 v18, v28, v12
  3e50: s_movk_i32 s0, 0x1b6
  3e54: s_mov_b32 s1, 0xc00000
  3e5c: s_brev_b32 s2, 40
  3e60: v_fma_f32 v22, v9, v24, v7
  3e68: v_fma_f32 v26, v18, v24, v27
  3e70: s_mov_b32 s3, 0
  3e74: v_mul_legacy_f32_e32 v28, v25, v31
  3e78: v_mul_legacy_f32_e32 v25, v30, v12
  3e7c: image_sample_lz v26, [v22,v26], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3e88: v_add_f32_e32 v22, v23, v29
  3e8c: v_mul_legacy_f32_e32 v23, v29, v12
  3e90: s_mov_b64 s[0:1], exec
  3e94: v_fma_f32 v31, v23, v24, v22
  3e9c: s_waitcnt vmcnt(0)
  3ea0: v_cmp_gt_f32_e32 vcc, 0, v26
  3ea4: v_and_b32_e32 v30, 0x7fffffff, v26
  3eac: v_cndmask_b32_e32 v26, v17, v13, vcc
  3eb0: v_cmpx_eq_u32_e32 -1, v16
  3eb4: s_cbranch_execz 15                                   ; -> L_3ef4
  3eb8: v_add_f32_e64 v29, s55, 1.0
  3ec0: v_cndmask_b32_e32 v32, v21, v15, vcc
  3ec4: s_mov_b64 s[2:3], exec
  3ec8: v_sub_f32_e32 v33, v29, v30
  3ecc: v_sub_f32_e32 v34, v29, v31
  3ed0: v_mov_b32_e32 v29, 1.0
  3ed4: v_mul_legacy_f32_e32 v32, v32, v33
  3ed8: v_cmpx_lt_f32_e32 v34, v32
  3edc: v_cmp_lt_f32_e32 vcc, v30, v31
  3ee0: v_cndmask_b32_e64 v29, -1.0, 0, vcc
  3ee8: v_fma_f32 v29, v29, v26, 1.0
  3ef0: s_mov_b64 exec, s[2:3]
L_3ef4:
  3ef4: s_andn2_b64 exec, s[0:1], exec
  3ef8: v_fmac_f32_e32 v31, v14, v25
  3efc: v_mul_legacy_f32_e32 v29, v14, v25
  3f00: v_sub_f32_e32 v26, 1.0, v26
  3f04: v_sub_f32_e32 v30, v31, v30
  3f08: v_cmp_lt_f32_e64 vcc, |v30|, v29
  3f10: v_cndmask_b32_e32 v29, 1.0, v26, vcc
  3f14: s_mov_b64 exec, s[0:1]
  3f18: s_load_dwordx8 s[40:47], s[4:5], 0x540
  3f20: v_add_f32_e32 v26, v7, v9
  3f24: v_add_f32_e32 v27, v27, v18
  3f28: s_movk_i32 s0, 0x1b6
  3f2c: s_mov_b32 s1, 0xc00000
  3f34: s_brev_b32 s2, 40
  3f38: v_sub_f32_e32 v7, v20, v26
  3f3c: v_sub_f32_e32 v19, v19, v27
  3f40: s_mov_b32 s3, 0
  3f44: v_fma_f32 v20, v7, v24, v26
  3f4c: v_fma_f32 v19, v19, v24, v27
  3f54: s_waitcnt lgkmcnt(0)
  3f58: image_sample_lz v7, [v20,v19], s[40:47], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3f64: s_waitcnt vmcnt(0)
  3f68: v_cmp_gt_f32_e32 vcc, 0, v7
  3f6c: v_mul_legacy_f32_e32 v7, v28, v29
  3f70: s_bcnt1_i32_b64 s16, vcc
  3f74: s_cbranch_scc0 0x1bf                                 ; -> L_4674
  3f78: v_mul_f32_e32 v29, v12, v9
  3f7c: v_mul_f32_e32 v28, v12, v18
  3f80: v_add_f32_e32 v20, v22, v23
  3f84: v_mul_f32_e32 v22, v12, v23
  3f88: v_mul_f32_e32 v9, v12, v25
  3f8c: v_fma_f32 v18, v29, v24, v26
  3f94: v_fma_f32 v19, v28, v24, v27
  3f9c: image_sample_lz v18, v[18:19], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3fa4: v_nop
  3fa8: s_mov_b64 s[0:1], exec
  3fac: s_waitcnt vmcnt(0)
  3fb0: v_cmp_gt_f32_e32 vcc, 0, v18
  3fb4: v_and_b32_e32 v23, 0x7fffffff, v18
  3fbc: v_cndmask_b32_e64 v19, 0, 1.0, vcc
  3fc4: v_mul_legacy_f32_e32 v30, v19, v17
  3fc8: v_fma_f32 v19, v22, v24, v20
  3fd0: v_cndmask_b32_e32 v18, v30, v13, vcc
  3fd4: v_cmpx_eq_u32_e32 -1, v16
  3fd8: s_cbranch_execz 15                                   ; -> L_4018
  3fdc: v_add_f32_e64 v25, s55, 1.0
  3fe4: v_cndmask_b32_e32 v30, v21, v15, vcc
  3fe8: s_mov_b64 s[2:3], exec
  3fec: v_sub_f32_e32 v31, v25, v23
  3ff0: v_sub_f32_e32 v25, v25, v19
  3ff4: v_mul_legacy_f32_e32 v31, v30, v31
  3ff8: v_mov_b32_e32 v30, 1.0
  3ffc: v_cmpx_lt_f32_e32 v25, v31
  4000: v_cmp_lt_f32_e32 vcc, v23, v19
  4004: v_cndmask_b32_e64 v19, -1.0, 0, vcc
  400c: v_fma_f32 v30, v18, v19, 1.0
  4014: s_mov_b64 exec, s[2:3]
L_4018:
  4018: s_andn2_b64 exec, s[0:1], exec
  401c: v_fmac_f32_e32 v19, v9, v14
  4020: v_mul_legacy_f32_e32 v25, v9, v14
  4024: v_sub_f32_e32 v18, 1.0, v18
  4028: v_sub_f32_e32 v19, v19, v23
  402c: v_cmp_lt_f32_e64 vcc, |v19|, v25
  4034: v_cndmask_b32_e32 v30, 1.0, v18, vcc
  4038: s_mov_b64 exec, s[0:1]
  403c: v_add_f32_e32 v18, v26, v29
  4040: v_mul_f32_e32 v25, v12, v29
  4044: v_add_f32_e32 v19, v27, v28
  4048: v_mul_f32_e32 v23, v12, v28
  404c: s_movk_i32 s0, 0x1b6
  4050: s_mov_b32 s1, 0xc00000
  4058: v_fma_f32 v26, v25, v24, v18
  4060: s_brev_b32 s2, 40
  4064: v_fma_f32 v27, v23, v24, v19
  406c: s_mov_b32 s3, 0
  4070: v_add_f32_e32 v20, v20, v22
  4074: v_mul_f32_e32 v22, v12, v22
  4078: v_mul_legacy_f32_e32 v7, v30, v7
  407c: image_sample_lz v26, [v26,v27], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4088: v_mul_f32_e32 v9, v12, v9
  408c: s_mov_b64 s[0:1], exec
  4090: v_fma_f32 v29, v22, v24, v20
  4098: s_waitcnt vmcnt(0)
  409c: v_cmp_gt_f32_e32 vcc, 0, v26
  40a0: v_and_b32_e32 v28, 0x7fffffff, v26
  40a8: v_cndmask_b32_e64 v27, 0, 1.0, vcc
  40b0: v_mul_legacy_f32_e32 v27, v27, v17
  40b4: v_cndmask_b32_e32 v27, v27, v13, vcc
  40b8: v_cmpx_eq_u32_e32 -1, v16
  40bc: s_cbranch_execz 15                                   ; -> L_40fc
  40c0: v_add_f32_e64 v26, s55, 1.0
  40c8: v_cndmask_b32_e32 v30, v21, v15, vcc
  40cc: s_mov_b64 s[2:3], exec
  40d0: v_sub_f32_e32 v31, v26, v28
  40d4: v_sub_f32_e32 v32, v26, v29
  40d8: v_mov_b32_e32 v26, 1.0
  40dc: v_mul_legacy_f32_e32 v30, v30, v31
  40e0: v_cmpx_lt_f32_e32 v32, v30
  40e4: v_cmp_lt_f32_e32 vcc, v28, v29
  40e8: v_cndmask_b32_e64 v26, -1.0, 0, vcc
  40f0: v_fma_f32 v26, v27, v26, 1.0
  40f8: s_mov_b64 exec, s[2:3]
L_40fc:
  40fc: s_andn2_b64 exec, s[0:1], exec
  4100: v_fmac_f32_e32 v29, v9, v14
  4104: v_mul_legacy_f32_e32 v26, v9, v14
  4108: v_sub_f32_e32 v27, 1.0, v27
  410c: v_sub_f32_e32 v28, v29, v28
  4110: v_cmp_lt_f32_e64 vcc, |v28|, v26
  4118: v_cndmask_b32_e32 v26, 1.0, v27, vcc
  411c: s_mov_b64 exec, s[0:1]
  4120: v_add_f32_e32 v18, v18, v25
  4124: v_add_f32_e32 v19, v19, v23
  4128: v_mul_f32_e32 v25, v12, v25
  412c: v_mul_f32_e32 v23, v12, v23
  4130: s_movk_i32 s0, 0x1b6
  4134: s_mov_b32 s1, 0xc00000
  413c: s_brev_b32 s2, 40
  4140: v_fma_f32 v27, v25, v24, v18
  4148: v_fma_f32 v28, v23, v24, v19
  4150: s_mov_b32 s3, 0
  4154: v_add_f32_e32 v20, v20, v22
  4158: v_mul_f32_e32 v22, v12, v22
  415c: v_mul_legacy_f32_e32 v7, v26, v7
  4160: image_sample_lz v27, [v27,v28], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  416c: v_mul_f32_e32 v9, v12, v9
  4170: s_mov_b64 s[0:1], exec
  4174: s_waitcnt vmcnt(0)
  4178: v_cmp_gt_f32_e32 vcc, 0, v27
  417c: v_and_b32_e32 v29, 0x7fffffff, v27
  4184: v_cndmask_b32_e64 v28, 0, 1.0, vcc
  418c: v_mul_legacy_f32_e32 v30, v28, v17
  4190: v_fma_f32 v28, v22, v24, v20
  4198: v_cndmask_b32_e32 v27, v30, v13, vcc
  419c: v_cmpx_eq_u32_e32 -1, v16
  41a0: s_cbranch_execz 15                                   ; -> L_41e0
  41a4: v_add_f32_e64 v26, s55, 1.0
  41ac: v_cndmask_b32_e32 v30, v21, v15, vcc
  41b0: s_mov_b64 s[2:3], exec
  41b4: v_sub_f32_e32 v31, v26, v29
  41b8: v_sub_f32_e32 v32, v26, v28
  41bc: v_mov_b32_e32 v26, 1.0
  41c0: v_mul_legacy_f32_e32 v30, v30, v31
  41c4: v_cmpx_lt_f32_e32 v32, v30
  41c8: v_cmp_lt_f32_e32 vcc, v29, v28
  41cc: v_cndmask_b32_e64 v26, -1.0, 0, vcc
  41d4: v_fma_f32 v26, v27, v26, 1.0
  41dc: s_mov_b64 exec, s[2:3]
L_41e0:
  41e0: s_andn2_b64 exec, s[0:1], exec
  41e4: v_fmac_f32_e32 v28, v9, v14
  41e8: v_mul_legacy_f32_e32 v26, v9, v14
  41ec: v_sub_f32_e32 v27, 1.0, v27
  41f0: v_sub_f32_e32 v28, v28, v29
  41f4: v_cmp_lt_f32_e64 vcc, |v28|, v26
  41fc: v_cndmask_b32_e32 v26, 1.0, v27, vcc
  4200: s_mov_b64 exec, s[0:1]
  4204: v_add_f32_e32 v18, v18, v25
  4208: v_add_f32_e32 v19, v19, v23
  420c: v_mul_f32_e32 v25, v12, v25
  4210: v_mul_f32_e32 v23, v12, v23
  4214: s_movk_i32 s0, 0x1b6
  4218: s_mov_b32 s1, 0xc00000
  4220: s_brev_b32 s2, 40
  4224: v_fma_f32 v27, v25, v24, v18
  422c: v_fma_f32 v28, v23, v24, v19
  4234: s_mov_b32 s3, 0
  4238: v_add_f32_e32 v20, v20, v22
  423c: v_mul_f32_e32 v22, v12, v22
  4240: v_mul_legacy_f32_e32 v7, v26, v7
  4244: image_sample_lz v27, [v27,v28], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4250: v_mul_f32_e32 v9, v12, v9
  4254: s_mov_b64 s[0:1], exec
  4258: v_fma_f32 v29, v22, v24, v20
  4260: s_waitcnt vmcnt(0)
  4264: v_cmp_gt_f32_e32 vcc, 0, v27
  4268: v_cndmask_b32_e64 v28, 0, 1.0, vcc
  4270: v_mul_legacy_f32_e32 v30, v28, v17
  4274: v_and_b32_e32 v28, 0x7fffffff, v27
  427c: v_cndmask_b32_e32 v27, v30, v13, vcc
  4280: v_cmpx_eq_u32_e32 -1, v16
  4284: s_cbranch_execz 15                                   ; -> L_42c4
  4288: v_add_f32_e64 v26, s55, 1.0
  4290: v_cndmask_b32_e32 v30, v21, v15, vcc
  4294: s_mov_b64 s[2:3], exec
  4298: v_sub_f32_e32 v31, v26, v28
  429c: v_sub_f32_e32 v32, v26, v29
  42a0: v_mov_b32_e32 v26, 1.0
  42a4: v_mul_legacy_f32_e32 v30, v30, v31
  42a8: v_cmpx_lt_f32_e32 v32, v30
  42ac: v_cmp_lt_f32_e32 vcc, v28, v29
  42b0: v_cndmask_b32_e64 v26, -1.0, 0, vcc
  42b8: v_fma_f32 v26, v27, v26, 1.0
  42c0: s_mov_b64 exec, s[2:3]
L_42c4:
  42c4: s_andn2_b64 exec, s[0:1], exec
  42c8: v_fmac_f32_e32 v29, v9, v14
  42cc: v_mul_legacy_f32_e32 v26, v9, v14
  42d0: v_sub_f32_e32 v27, 1.0, v27
  42d4: v_sub_f32_e32 v28, v29, v28
  42d8: v_cmp_lt_f32_e64 vcc, |v28|, v26
  42e0: v_cndmask_b32_e32 v26, 1.0, v27, vcc
  42e4: s_mov_b64 exec, s[0:1]
  42e8: v_add_f32_e32 v18, v18, v25
  42ec: v_add_f32_e32 v19, v19, v23
  42f0: v_mul_f32_e32 v25, v12, v25
  42f4: v_mul_f32_e32 v23, v12, v23
  42f8: s_movk_i32 s0, 0x1b6
  42fc: s_mov_b32 s1, 0xc00000
  4304: s_brev_b32 s2, 40
  4308: v_fma_f32 v27, v25, v24, v18
  4310: v_fma_f32 v28, v23, v24, v19
  4318: s_mov_b32 s3, 0
  431c: v_add_f32_e32 v20, v20, v22
  4320: v_mul_f32_e32 v22, v12, v22
  4324: v_mul_legacy_f32_e32 v7, v26, v7
  4328: image_sample_lz v27, [v27,v28], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4334: v_mul_f32_e32 v9, v12, v9
  4338: s_mov_b64 s[0:1], exec
  433c: s_waitcnt vmcnt(0)
  4340: v_cmp_gt_f32_e32 vcc, 0, v27
  4344: v_and_b32_e32 v29, 0x7fffffff, v27
  434c: v_cndmask_b32_e64 v28, 0, 1.0, vcc
  4354: v_mul_legacy_f32_e32 v30, v28, v17
  4358: v_fma_f32 v28, v22, v24, v20
  4360: v_cndmask_b32_e32 v27, v30, v13, vcc
  4364: v_cmpx_eq_u32_e32 -1, v16
  4368: s_cbranch_execz 15                                   ; -> L_43a8
  436c: v_add_f32_e64 v26, s55, 1.0
  4374: v_cndmask_b32_e32 v30, v21, v15, vcc
  4378: s_mov_b64 s[2:3], exec
  437c: v_sub_f32_e32 v31, v26, v29
  4380: v_sub_f32_e32 v32, v26, v28
  4384: v_mov_b32_e32 v26, 1.0
  4388: v_mul_legacy_f32_e32 v30, v30, v31
  438c: v_cmpx_lt_f32_e32 v32, v30
  4390: v_cmp_lt_f32_e32 vcc, v29, v28
  4394: v_cndmask_b32_e64 v26, -1.0, 0, vcc
  439c: v_fma_f32 v26, v27, v26, 1.0
  43a4: s_mov_b64 exec, s[2:3]
L_43a8:
  43a8: s_andn2_b64 exec, s[0:1], exec
  43ac: v_fmac_f32_e32 v28, v9, v14
  43b0: v_mul_legacy_f32_e32 v26, v9, v14
  43b4: v_sub_f32_e32 v27, 1.0, v27
  43b8: v_sub_f32_e32 v28, v28, v29
  43bc: v_cmp_lt_f32_e64 vcc, |v28|, v26
  43c4: v_cndmask_b32_e32 v26, 1.0, v27, vcc
  43c8: s_mov_b64 exec, s[0:1]
  43cc: v_add_f32_e32 v18, v18, v25
  43d0: v_add_f32_e32 v19, v19, v23
  43d4: v_mul_f32_e32 v25, v12, v25
  43d8: v_mul_f32_e32 v23, v12, v23
  43dc: s_movk_i32 s0, 0x1b6
  43e0: s_mov_b32 s1, 0xc00000
  43e8: s_brev_b32 s2, 40
  43ec: v_fma_f32 v27, v25, v24, v18
  43f4: v_fma_f32 v28, v23, v24, v19
  43fc: s_mov_b32 s3, 0
  4400: v_add_f32_e32 v20, v20, v22
  4404: v_mul_f32_e32 v22, v12, v22
  4408: v_mul_legacy_f32_e32 v7, v26, v7
  440c: image_sample_lz v27, [v27,v28], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4418: v_mul_f32_e32 v9, v12, v9
  441c: s_mov_b64 s[0:1], exec
  4420: v_fma_f32 v29, v22, v24, v20
  4428: s_waitcnt vmcnt(0)
  442c: v_cmp_gt_f32_e32 vcc, 0, v27
  4430: v_cndmask_b32_e64 v28, 0, 1.0, vcc
  4438: v_mul_legacy_f32_e32 v30, v28, v17
  443c: v_and_b32_e32 v28, 0x7fffffff, v27
  4444: v_cndmask_b32_e32 v26, v30, v13, vcc
  4448: v_cmpx_eq_u32_e32 -1, v16
  444c: s_cbranch_execz 15                                   ; -> L_448c
  4450: v_add_f32_e64 v27, s55, 1.0
  4458: v_cndmask_b32_e32 v30, v21, v15, vcc
  445c: s_mov_b64 s[2:3], exec
  4460: v_sub_f32_e32 v31, v27, v28
  4464: v_sub_f32_e32 v32, v27, v29
  4468: v_mov_b32_e32 v27, 1.0
  446c: v_mul_legacy_f32_e32 v30, v30, v31
  4470: v_cmpx_lt_f32_e32 v32, v30
  4474: v_cmp_lt_f32_e32 vcc, v28, v29
  4478: v_cndmask_b32_e64 v27, -1.0, 0, vcc
  4480: v_fma_f32 v27, v26, v27, 1.0
  4488: s_mov_b64 exec, s[2:3]
L_448c:
  448c: s_andn2_b64 exec, s[0:1], exec
  4490: v_fmac_f32_e32 v29, v9, v14
  4494: v_mul_legacy_f32_e32 v27, v9, v14
  4498: v_sub_f32_e32 v26, 1.0, v26
  449c: v_sub_f32_e32 v28, v29, v28
  44a0: v_cmp_lt_f32_e64 vcc, |v28|, v27
  44a8: v_cndmask_b32_e32 v27, 1.0, v26, vcc
  44ac: s_mov_b64 exec, s[0:1]
  44b0: v_add_f32_e32 v26, v18, v25
  44b4: v_add_f32_e32 v19, v19, v23
  44b8: v_mul_f32_e32 v25, v12, v25
  44bc: v_mul_f32_e32 v23, v12, v23
  44c0: s_movk_i32 s0, 0x1b6
  44c4: s_mov_b32 s1, 0xc00000
  44cc: s_brev_b32 s2, 40
  44d0: v_fma_f32 v18, v25, v24, v26
  44d8: v_fma_f32 v28, v23, v24, v19
  44e0: s_mov_b32 s3, 0
  44e4: v_add_f32_e32 v20, v20, v22
  44e8: v_mul_f32_e32 v22, v12, v22
  44ec: image_sample_lz v28, [v18,v28], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  44f8: v_nop
  44fc: s_mov_b64 s[0:1], exec
  4500: s_waitcnt vmcnt(0)
  4504: v_cmp_gt_f32_e32 vcc, 0, v28
  4508: v_and_b32_e32 v29, 0x7fffffff, v28
  4510: v_cndmask_b32_e64 v18, 0, 1.0, vcc
  4518: v_mul_legacy_f32_e32 v30, v18, v17
  451c: v_mul_legacy_f32_e32 v18, v27, v7
  4520: v_mul_f32_e32 v7, v12, v9
  4524: v_fma_f32 v27, v22, v24, v20
  452c: v_cndmask_b32_e32 v28, v30, v13, vcc
  4530: v_cmpx_eq_u32_e32 -1, v16
  4534: s_cbranch_execz 15                                   ; -> L_4574
  4538: v_add_f32_e64 v9, s55, 1.0
  4540: v_cndmask_b32_e32 v30, v21, v15, vcc
  4544: s_mov_b64 s[2:3], exec
  4548: v_sub_f32_e32 v31, v9, v29
  454c: v_sub_f32_e32 v32, v9, v27
  4550: v_mov_b32_e32 v9, 1.0
  4554: v_mul_legacy_f32_e32 v30, v30, v31
  4558: v_cmpx_lt_f32_e32 v32, v30
  455c: v_cmp_lt_f32_e32 vcc, v29, v27
  4560: v_cndmask_b32_e64 v9, -1.0, 0, vcc
  4568: v_fma_f32 v9, v28, v9, 1.0
  4570: s_mov_b64 exec, s[2:3]
L_4574:
  4574: s_andn2_b64 exec, s[0:1], exec
  4578: v_fmac_f32_e32 v27, v7, v14
  457c: v_mul_legacy_f32_e32 v9, v7, v14
  4580: v_sub_f32_e32 v28, 1.0, v28
  4584: v_sub_f32_e32 v27, v27, v29
  4588: v_cmp_lt_f32_e64 vcc, |v27|, v9
  4590: v_cndmask_b32_e32 v9, 1.0, v28, vcc
  4594: s_mov_b64 exec, s[0:1]
  4598: v_add_f32_e32 v26, v26, v25
  459c: v_add_f32_e32 v19, v19, v23
  45a0: v_mul_f32_e32 v25, v12, v25
  45a4: v_mul_f32_e32 v23, v12, v23
  45a8: s_movk_i32 s0, 0x1b6
  45ac: s_mov_b32 s1, 0xc00000
  45b4: s_brev_b32 s2, 40
  45b8: v_fmac_f32_e32 v26, v25, v24
  45bc: v_fmac_f32_e32 v19, v23, v24
  45c0: s_mov_b32 s3, 0
  45c4: v_mul_legacy_f32_e32 v9, v9, v18
  45c8: image_sample_lz v23, [v26,v19], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  45d4: v_add_f32_e32 v19, v20, v22
  45d8: v_mul_f32_e32 v20, v12, v22
  45dc: s_mov_b64 s[0:1], exec
  45e0: v_fmac_f32_e32 v19, v20, v24
  45e4: s_waitcnt vmcnt(0)
  45e8: v_cmp_gt_f32_e32 vcc, 0, v23
  45ec: v_cndmask_b32_e64 v25, 0, 1.0, vcc
  45f4: v_mul_legacy_f32_e32 v22, v25, v17
  45f8: v_and_b32_e32 v17, 0x7fffffff, v23
  4600: v_cndmask_b32_e32 v13, v22, v13, vcc
  4604: v_cmpx_eq_u32_e32 -1, v16
  4608: s_cbranch_execz 15                                   ; -> L_4648
  460c: v_add_f32_e64 v18, s55, 1.0
  4614: v_cndmask_b32_e32 v12, v21, v15, vcc
  4618: v_mov_b32_e32 v7, 1.0
  461c: s_mov_b64 s[2:3], exec
  4620: v_sub_f32_e32 v14, v18, v17
  4624: v_sub_f32_e32 v15, v18, v19
  4628: v_mul_legacy_f32_e32 v12, v12, v14
  462c: v_cmpx_lt_f32_e32 v15, v12
  4630: v_cmp_lt_f32_e32 vcc, v17, v19
  4634: v_cndmask_b32_e64 v7, -1.0, 0, vcc
  463c: v_fma_f32 v7, v13, v7, 1.0
  4644: s_mov_b64 exec, s[2:3]
L_4648:
  4648: s_andn2_b64 exec, s[0:1], exec
  464c: v_mul_f32_e32 v21, v12, v7
  4650: v_sub_f32_e32 v13, 1.0, v13
  4654: v_fmac_f32_e32 v19, v21, v14
  4658: v_mul_legacy_f32_e32 v7, v21, v14
  465c: v_sub_f32_e32 v12, v19, v17
  4660: v_cmp_lt_f32_e64 vcc, |v12|, v7
  4668: v_cndmask_b32_e32 v7, 1.0, v13, vcc
  466c: s_mov_b64 exec, s[0:1]
  4670: v_mul_legacy_f32_e32 v7, v7, v9
L_4674:
  4674: s_mov_b64 exec, s[28:29]
  4678: v_add_f32_e32 v9, -1.0, v7
  467c: v_mul_legacy_f32_e64 v2, v11, v2 clamp
  4684: v_fma_f32 v9, v9, v10, 1.0
  468c: v_sub_f32_e32 v7, v7, v9
  4690: v_fmac_f32_e64 v9, v7, v2 clamp
  4698: v_mul_legacy_f32_e32 v8, v9, v8
L_469c:
  469c: s_mov_b64 exec, s[24:25]
  46a0: s_load_dwordx4 s[0:3], s[80:81], 0x120
  46a8: v_sub_f32_e32 v2, 1.0, v8
  46ac: v_sub_f32_e32 v14, 1.0, v3
  46b0: v_sub_f32_e32 v9, 1.0, v4
  46b4: v_sub_f32_e32 v10, 1.0, v5
  46b8: s_waitcnt lgkmcnt(0)
  46bc: s_buffer_load_dword s0, s[0:3], 88
  46c4: s_waitcnt lgkmcnt(0)
  46c8: v_fmac_f32_e32 v8, s0, v2
  46cc: v_fmac_f32_e32 v3, s0, v14
  46d0: v_fmac_f32_e32 v4, s0, v9
  46d4: v_fmac_f32_e32 v5, s0, v10
L_46d8:
  46d8: s_mov_b64 exec, s[74:75]
L_46dc:
  46dc: s_andn2_b64 exec, s[68:69], exec
  46e0: s_cbranch_execz 0xd9f                                ; -> L_7d60
  46e4: s_waitcnt lgkmcnt(0)
  46e8: s_load_dwordx8 s[8:15], s[4:5], 0x4a0
  46f0: v_lshrrev_b32_e32 v4, 6, v17
  46f4: v_cmp_eq_f32_e32 vcc, 0, v36
  46f8: v_mov_b32_e32 v8, 1.0
  46fc: v_and_b32_e32 v4, 1, v4
  4700: s_waitcnt lgkmcnt(0)
  4704: image_load v3, [v22,v21], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  4710: s_load_dwordx4 s[0:3], s[80:81], 0x120
  4718: v_nop
  471c: s_buffer_load_dword s8, s[48:51], 8
  4724: s_waitcnt lgkmcnt(0)
  4728: s_buffer_load_dword s20, s[0:3], 0x118
  4730: s_buffer_load_dwordx4 s[48:51], s[0:3], 48
  4738: s_mov_b32 null, 0
  473c: v_cmp_eq_u32_e64 s[0:1], 1, v4
  4744: s_and_b64 vcc, vcc, s[0:1]
  4748: s_waitcnt lgkmcnt(0)
  474c: s_lshr_b32 s2, s20, 1
  4750: s_and_b32 s2, 1, s2
  4754: s_cmp_eq_u32 s2, 1
  4758: s_cselect_b64 s[60:61], exec, 0
  475c: s_waitcnt vmcnt(0)
  4760: v_sub_f32_e32 v3, v34, v3
  4764: v_rcp_f32_e32 v3, v3
  4768: v_mul_legacy_f32_e32 v3, s8, v3
  476c: v_cndmask_b32_e32 v34, v2, v3, vcc
  4770: s_andn2_b64 vcc, exec, s[72:73]
  4774: v_fma_f32 v39, v34, v28, s48
  477c: v_fma_f32 v40, v34, v25, s49
  4784: v_fma_f32 v41, v34, v26, s50
  478c: s_cbranch_vccz 76                                    ; -> L_48c0
  4790: s_load_dwordx4 s[16:19], s[4:5], 0x120
  4798: s_load_dwordx4 s[0:3], s[80:81], 0xe0
  47a0: v_mov_b32_e32 v3, 0
  47a4: v_mov_b32_e32 v37, 1.0
  47a8: s_waitcnt lgkmcnt(0)
  47ac: s_buffer_load_dwordx2 s[16:17], s[16:19], 0x244
  47b4: s_buffer_load_dwordx8 s[8:15], s[0:3], 0x210
  47bc: s_buffer_load_dwordx4 s[0:3], s[0:3], 0x230
  47c4: s_waitcnt lgkmcnt(0)
  47c8: v_mul_legacy_f32_e32 v4, s8, v39
  47cc: v_mul_legacy_f32_e32 v5, s12, v39
  47d0: v_mul_legacy_f32_e32 v6, s0, v39
  47d4: v_fmac_f32_e32 v4, s9, v40
  47d8: v_fmac_f32_e32 v5, s13, v40
  47dc: v_fmac_f32_e32 v6, s1, v40
  47e0: v_fmac_f32_e32 v4, s10, v41
  47e4: v_fmac_f32_e32 v5, s14, v41
  47e8: v_fmac_f32_e32 v6, s2, v41
  47ec: v_add_f32_e32 v8, s11, v4
  47f0: v_add_f32_e32 v36, s15, v5
  47f4: v_add_f32_e32 v6, s3, v6
  47f8: v_fma_f32 v4, v8, 2.0, -1.0
  4800: v_fma_f32 v5, v36, 2.0, -1.0
  4808: s_mov_b32 null, 0
  480c: v_cmp_le_f32_e64 s[0:1], |v4|, 1.0
  4814: v_cmp_le_f32_e64 s[2:3], |v5|, 1.0
  481c: v_and_b32_e32 v42, 0x7fffffff, v4
  4824: v_and_b32_e32 v43, 0x7fffffff, v5
  482c: v_mov_b32_e32 v4, v3
  4830: v_mov_b32_e32 v5, v3
  4834: s_and_b64 s[0:1], s[0:1], s[2:3]
  4838: s_and_saveexec_b64 s[18:19], s[0:1]
  483c: s_cbranch_execz 19                                   ; -> L_488c
  4840: s_load_dwordx8 s[8:15], s[4:5], 0x4e0
  4848: v_mov_b32_e32 v3, 1.0
  484c: s_movk_i32 s0, 0x92
  4850: s_mov_b32 s1, 0xc00000
  4858: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  4860: s_mov_b32 s3, 0
  4864: s_waitcnt lgkmcnt(0)
  4868: image_sample_l v[3:5], [v8,v36,v3], s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  4874: v_max_f32_e32 v8, v42, v43
  4878: v_add_f32_e32 v8, 0xbf666666, v8                     ; 0xbf666666=-0.9f
  4880: v_mul_legacy_f32_e64 v37, 0x41200000, v8 clamp       ; 0x41200000=10f
L_488c:
  488c: s_mov_b64 exec, s[18:19]
  4890: s_waitcnt vmcnt(0)
  4894: v_fma_f32 v3, v4, v6, -v3
  489c: v_max_f32_e32 v3, 0, v3
  48a0: v_min_f32_e32 v3, v5, v3
  48a4: v_mul_legacy_f32_e32 v3, 0xbfb8aa3b, v3              ; 0xbfb8aa3b=-1.442695f
  48ac: v_exp_f32_e32 v3, v3
  48b0: v_add_f32_e64 v8, v3, s17 clamp
  48b8: v_sub_f32_e32 v3, s16, v8
  48bc: v_fmac_f32_e32 v8, v3, v37
L_48c0:
  48c0: s_and_b32 s74, s20, 2
  48c4: s_load_dwordx4 s[20:23], s[4:5], 0x140
  48cc: s_load_dwordx8 s[8:15], s[4:5], 0x5e0
  48d4: v_cvt_i32_f32_e32 v36, v24
  48d8: v_cvt_i32_f32_e32 v37, v29
  48dc: v_mov_b32_e32 v4, 0
  48e0: s_load_dwordx4 s[16:19], s[80:81], 0xe0
  48e8: v_mul_legacy_f32_e32 v6, v34, v31
  48ec: v_and_b32_e32 v3, 63, v36
  48f0: v_and_b32_e32 v5, 63, v37
  48f4: v_cmp_lt_f32_e64 s[0:1], 0, v38
  48fc: v_cmp_eq_u32_e32 vcc, 0, v23
  4900: v_mul_legacy_f32_e32 v38, v34, v32
  4904: v_mul_legacy_f32_e32 v32, v34, v33
  4908: s_waitcnt lgkmcnt(0)
  490c: s_buffer_load_dword s50, s[20:23], 0x5f0
  4914: image_load v3, [v3,v5,v4], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  4920: s_waitcnt lgkmcnt(0)
  4924: s_and_b32 s2, s50, 63
  4928: v_cvt_f32_ubyte0_e32 v5, s2
  492c: s_buffer_load_dwordx2 s[48:49], s[16:19], 0x88
  4934: s_buffer_load_dword s2, s[16:19], 0x1c4
  493c: s_waitcnt lgkmcnt(0)
  4940: s_cmp_lg_u32 s2, 0
  4944: s_cselect_b64 s[72:73], exec, 0
  4948: s_cmp_lg_u32 s48, 0
  494c: s_cselect_b64 s[62:63], exec, 0
  4950: s_and_b64 s[2:3], vcc, s[0:1]
  4954: s_waitcnt vmcnt(0)
  4958: v_fmac_f32_e32 v3, 0x3f1e377a, v5                    ; 0x3f1e377a=0.618034f
  4960: v_fract_f32_e32 v24, v3
  4964: v_trunc_f32_e32 v3, v24
  4968: v_sub_f32_e32 v3, v24, v3
  496c: v_sin_f32_e32 v29, v3
  4970: v_cos_f32_e32 v31, v3
  4974: v_mov_b32_e32 v3, v4
  4978: s_and_saveexec_b64 s[2:3], s[2:3]
  497c: s_cbranch_execz 20                                   ; -> L_49d0
  4980: s_load_dwordx4 s[8:11], s[4:5], 96
  4988: s_load_dwordx4 s[12:15], s[4:5], 0x260
  4990: s_waitcnt lgkmcnt(0)
  4994: buffer_load_dword v3, v30, s[12:15], 0 idxen offset:12
  499c: s_waitcnt vmcnt(0)
  49a0: v_lshrrev_b32_e32 v3, 16, v3
  49a4: buffer_load_dword v3, v3, s[8:11], 0 idxen offset:24
  49ac: s_waitcnt vmcnt(0)
  49b0: v_and_b32_e32 v4, 0x300000, v3
  49b8: v_bfe_u32 v3, v3, 20, 1
  49c0: v_cmp_eq_u32_e32 vcc, 0x200000, v4
  49c8: v_cndmask_b32_e64 v4, 0, 1, vcc
L_49d0:
  49d0: s_mov_b64 exec, s[2:3]
  49d4: s_load_dwordx4 s[8:11], s[80:81], 0xe0
  49dc: v_cmp_ne_u32_e64 s[2:3], 0, v3
  49e4: v_mov_b32_e32 v30, 0
  49e8: v_mov_b32_e32 v3, 1.0
  49ec: s_waitcnt lgkmcnt(0)
  49f0: s_buffer_load_dword s8, s[8:11], 60
  49f8: s_waitcnt lgkmcnt(0)
  49fc: s_cmp_lg_u32 s8, 0
  4a00: s_cbranch_scc0 0x4ad                                 ; -> L_5cb8
  4a04: s_load_dwordx4 s[56:59], s[80:81], 0xe0
  4a0c: v_mul_legacy_f32_e32 v5, v12, v25
  4a10: v_cmp_ne_u32_e32 vcc, 6, v27
  4a14: v_fma_f32 v5, v11, -v28, -v5
  4a1c: v_fmac_f32_e64 v5, -v10, v26
  4a24: v_mul_legacy_f32_e32 v3, v5, v35
  4a28: v_mul_legacy_f32_e64 v5, s88, -0.5
  4a30: s_waitcnt lgkmcnt(0)
  4a34: s_buffer_load_dwordx8 s[12:19], s[56:59], 80
  4a3c: s_buffer_load_dwordx4 s[52:55], s[56:59], 0x150
  4a44: s_waitcnt lgkmcnt(0)
  4a48: v_cmp_ne_u32_e64 s[14:15], 0, v4
  4a50: v_mul_legacy_f32_e64 v4, s88, 0.5
  4a58: v_med3_f32 v3, v3, v5, v4
  4a60: v_min_f32_e64 v4, |v35|, v4 div:2
  4a68: v_cndmask_b32_e32 v26, 0, v4, vcc
  4a6c: s_and_b64 vcc, exec, s[72:73]
  4a70: v_fmac_f32_e64 v26, 0x3fc00000, |v3|                 ; 0x3fc00000=1.5f
  4a7c: v_fma_f32 v3, -s71, v24, 0.5
  4a84: v_mov_b32_e32 v30, s16
  4a88: v_mul_legacy_f32_e64 v55, 0x3e800000, s55            ; 0x3e800000=0.25f
  4a94: v_fma_f32 v4, s16, -s54, v3
  4a9c: v_fma_f32 v5, s17, -s54, v3
  4aa4: v_fma_f32 v33, s18, -s54, v3
  4aac: s_buffer_load_dwordx16 s[16:31], s[56:59], 0x90
  4ab4: s_buffer_load_dwordx16 s[32:47], s[56:59], 0xd0
  4abc: s_waitcnt lgkmcnt(0)
  4ac0: v_fma_f32 v25, s16, v6, s32
  4ac8: v_fma_f32 v27, s17, v38, s33
  4ad0: v_fma_f32 v28, s18, v32, s34
  4ad8: v_max_f32_e64 v3, |v25|, |v27|
  4ae0: s_cbranch_vccz 8                                     ; -> L_4b04
  4ae4: v_add_f32_e32 v35, -0.5, v28
  4ae8: v_add_f32_e64 v35, 0xbecccccd, |v35|                 ; 0xbecccccd=-0.4f
  4af4: v_max_f32_e32 v35, 0, v35
  4af8: v_mul_legacy_f32_e32 v35, 0x40a00001, v35            ; 0x40a00001=5f
  4b00: v_max_f32_e32 v3, v35, v3
L_4b04:
  4b04: v_mov_b32_e32 v46, 8
  4b08: s_mov_b64 s[12:13], exec
  4b0c: v_cmpx_lt_f32_e32 v3, v4
  4b10: s_cbranch_execz 29                                   ; -> L_4b88
  4b14: s_load_dwordx4 s[8:11], s[4:5], 0x140
  4b1c: v_mov_b32_e32 v4, -1
  4b20: s_waitcnt lgkmcnt(0)
  4b24: s_buffer_load_dword s8, s[8:11], 0x52c
  4b2c: s_waitcnt lgkmcnt(0)
  4b30: s_cmp_lg_u32 s8, 1.0
  4b34: s_cbranch_scc0 17                                    ; -> L_4b7c
  4b38: v_cvt_u32_f32_e32 v4, s64
  4b3c: s_load_dwordx4 s[8:11], s[4:5], 0x220
  4b44: v_mul_lo_u32 v4, v4, v37
  4b4c: v_add_nc_u32_e32 v4, v4, v36
  4b50: v_lshrrev_b32_e32 v35, 5, v4
  4b54: v_lshlrev_b32_e64 v4, v4, 1
  4b5c: s_waitcnt lgkmcnt(0)
  4b60: buffer_load_dword v35, v35, s[8:11], 0 idxen
  4b68: s_waitcnt vmcnt(0)
  4b6c: v_and_b32_e32 v4, v4, v35
  4b70: v_cmp_ne_u32_e32 vcc, 0, v4
  4b74: v_cndmask_b32_e64 v4, 0, -1, vcc
L_4b7c:
  4b7c: v_cmp_eq_u32_e32 vcc, -1, v4
  4b80: v_cndmask_b32_e64 v46, 8, 9, vcc
L_4b88:
  4b88: s_mov_b64 exec, s[12:13]
  4b8c: v_fma_f32 v35, s20, v6, s36
  4b94: v_fma_f32 v42, s21, v38, s37
  4b9c: v_fma_f32 v43, s22, v32, s38
  4ba4: s_and_b64 vcc, exec, s[72:73]
  4ba8: v_max_f32_e64 v4, |v35|, |v42|
  4bb0: s_cbranch_vccz 8                                     ; -> L_4bd4
  4bb4: v_add_f32_e32 v44, -0.5, v43
  4bb8: v_add_f32_e64 v44, 0xbecccccd, |v44|                 ; 0xbecccccd=-0.4f
  4bc4: v_max_f32_e32 v44, 0, v44
  4bc8: v_mul_legacy_f32_e32 v44, 0x40a00001, v44            ; 0x40a00001=5f
  4bd0: v_max_f32_e32 v4, v44, v4
L_4bd4:
  4bd4: v_fma_f32 v44, s25, v38, s41
  4bdc: v_fma_f32 v45, s24, v6, s40
  4be4: v_cmp_lt_f32_e32 vcc, v4, v5
  4be8: v_or_b32_e32 v47, 2, v46
  4bec: v_max_f32_e64 v5, |v45|, |v44|
  4bf4: v_cndmask_b32_e32 v50, v46, v47, vcc
  4bf8: v_fma_f32 v46, s26, v32, s42
  4c00: s_and_b64 vcc, exec, s[72:73]
  4c04: s_cbranch_vccz 8                                     ; -> L_4c28
  4c08: v_add_f32_e32 v47, -0.5, v46
  4c0c: v_add_f32_e64 v47, 0xbecccccd, |v47|                 ; 0xbecccccd=-0.4f
  4c18: v_max_f32_e32 v47, 0, v47
  4c1c: v_mul_legacy_f32_e32 v47, 0x40a00001, v47            ; 0x40a00001=5f
  4c24: v_max_f32_e32 v5, v47, v5
L_4c28:
  4c28: v_mov_b32_e32 v47, s46
  4c2c: v_fma_f32 v48, s29, v38, s45
  4c34: v_fma_f32 v49, s28, v6, s44
  4c3c: v_or_b32_e32 v38, 4, v50
  4c40: v_cmp_lt_f32_e32 vcc, v5, v33
  4c44: v_fmac_f32_e32 v47, s30, v32
  4c48: v_max_f32_e64 v6, |v49|, |v48|
  4c50: v_cndmask_b32_e32 v33, v50, v38, vcc
  4c54: s_and_b64 vcc, exec, s[72:73]
  4c58: s_cbranch_vccz 8                                     ; -> L_4c7c
  4c5c: v_add_f32_e32 v32, -0.5, v47
  4c60: v_add_f32_e64 v32, 0xbecccccd, |v32|                 ; 0xbecccccd=-0.4f
  4c6c: v_max_f32_e32 v32, 0, v32
  4c70: v_mul_legacy_f32_e32 v32, 0x40a00001, v32            ; 0x40a00001=5f
  4c78: v_max_f32_e32 v6, v32, v6
L_4c7c:
  4c7c: s_load_dwordx4 s[20:23], s[80:81], null
  4c84: s_load_dwordx4 s[16:19], s[80:81], 0xe0
  4c8c: v_ffbl_b32_e32 v32, v33
  4c90: v_add_f32_e32 v33, 0xc20c0000, v34                   ; 0xc20c0000=-35f
  4c98: s_load_dwordx4 s[28:31], s[80:81], 0x120
  4ca0: v_rcp_f32_e32 v52, s52
  4ca4: v_add_nc_u32_e32 v38, 9, v32
  4ca8: v_mul_legacy_f32_e64 v51, 0xbd4ccccd, v33 clamp      ; 0xbd4ccccd=-0.05f
  4cb4: v_cmp_eq_u32_e64 s[10:11], 1, v32
  4cbc: v_cmp_eq_u32_e64 s[12:13], 2, v32
  4cc4: v_cvt_f32_i32_e32 v50, v32
  4cc8: v_cmp_eq_u32_e32 vcc, 3, v32
  4ccc: v_cndmask_b32_e64 v28, v28, v43, s[10:11]
  4cd4: v_cndmask_b32_e64 v25, v25, v35, s[10:11]
  4cdc: v_cndmask_b32_e64 v27, v27, v42, s[10:11]
  4ce4: v_add_f32_e32 v35, 0.5, v50
  4ce8: v_cndmask_b32_e64 v42, v28, v46, s[12:13]
  4cf0: s_waitcnt lgkmcnt(0)
  4cf4: s_buffer_load_dwordx4 s[32:35], s[20:23], 0x110
  4cfc: buffer_load_dword v33, v38, s[16:19], 0 idxen offset:8
  4d04: s_buffer_load_dwordx8 s[20:27], s[16:19], 0x110
  4d0c: v_cndmask_b32_e64 v25, v25, v45, s[12:13]
  4d14: s_waitcnt lgkmcnt(0)
  4d18: s_buffer_load_dword s35, s[28:31], 0x124
  4d20: s_buffer_load_dwordx4 s[28:31], s[16:19], 0x130
  4d28: v_cndmask_b32_e64 v27, v27, v44, s[12:13]
  4d30: s_mov_b32 null, 0
  4d34: v_cmp_eq_u32_e64 s[16:17], 0, v32
  4d3c: v_add_f32_e32 v32, v50, v50
  4d40: v_cndmask_b32_e32 v25, v25, v49, vcc
  4d44: v_mov_b32_e32 v38, v24
  4d48: v_cndmask_b32_e32 v43, v27, v48, vcc
  4d4c: v_cndmask_b32_e32 v27, v42, v47, vcc
  4d50: v_fma_f32 v32, v32, v51, 1.0
  4d58: v_add_f32_e32 v25, 0.5, v25
  4d5c: v_add_f32_e32 v35, v35, v43
  4d60: v_rcp_f32_e32 v46, v32
  4d64: v_mul_legacy_f32_e32 v28, s33, v12
  4d68: v_mov_b32_e32 v44, s25
  4d6c: v_mov_b32_e32 v45, s21
  4d70: s_waitcnt lgkmcnt(0)
  4d74: s_cmp_lg_u32 s35, 0
  4d78: v_fmac_f32_e32 v28, s32, v11
  4d7c: v_mov_b32_e32 v42, s29
  4d80: v_cndmask_b32_e64 v44, s24, v44, s[10:11]
  4d88: v_cndmask_b32_e64 v45, s20, v45, s[10:11]
  4d90: v_mul_legacy_f32_e32 v43, v46, v26
  4d94: v_fmac_f32_e32 v28, s34, v10
  4d98: v_cndmask_b32_e64 v32, s28, v42, s[10:11]
  4da0: v_cndmask_b32_e64 v42, v44, s26, s[12:13]
  4da8: v_cndmask_b32_e64 v44, v45, s22, s[12:13]
  4db0: v_mul_legacy_f32_e32 v26, 0x3e800000, v35            ; 0x3e800000=0.25f
  4db8: v_add_f32_e64 v45, v28, 1.0 clamp
  4dc0: v_cndmask_b32_e64 v47, v32, s30, s[12:13]
  4dc8: v_cndmask_b32_e64 v42, v42, s27, vcc
  4dd0: v_cndmask_b32_e64 v32, v44, s23, vcc
  4dd8: v_cmp_lt_f32_e64 s[8:9], 0, v28
  4de0: v_mul_legacy_f32_e32 v44, v45, v52
  4de4: v_cndmask_b32_e64 v45, v47, s31, vcc
  4dec: s_cselect_b64 s[40:41], exec, 0
  4df0: s_and_b64 s[14:15], s[14:15], s[8:9]
  4df4: v_fma_f32 v42, v44, v42, v32
  4dfc: s_and_b64 s[14:15], s[16:17], s[14:15]
  4e00: v_min_f32_e32 v35, v42, v45
  4e04: v_mov_b32_e32 v42, v32
  4e08: s_waitcnt vmcnt(0)
  4e0c: v_fmac_f32_e64 v27, -v43, v33
  4e14: s_and_saveexec_b64 s[14:15], s[14:15]
  4e18: v_sub_f32_e64 v28, 1.0, |v28|
  4e20: v_fma_f32 v28, 0x40e00000, v28, 2.0                  ; 0x40e00000=7f
  4e2c: v_add_f32_e32 v38, v28, v24
  4e30: v_mul_legacy_f32_e32 v42, v28, v32
  4e34: s_mov_b64 exec, s[14:15]
  4e38: s_load_dwordx4 s[16:19], s[80:81], 0x100
  4e40: s_load_dwordx4 s[20:23], s[4:5], 0x860
  4e48: v_sub_f32_e32 v27, v27, v42
  4e4c: v_sub_f32_e32 v28, 1.0, v8
  4e50: v_fmac_f32_e64 v27, -v35, v38
  4e58: v_mul_legacy_f32_e64 v28, 0x3faaaaab, v28 clamp      ; 0x3faaaaab=1.333333f
  4e64: s_waitcnt lgkmcnt(0)
  4e68: s_buffer_load_dwordx4 s[16:19], s[16:19], 0xc0
  4e70: s_buffer_load_dword s42, s[20:23], 0x73c
  4e78: s_buffer_load_dwordx4 s[28:31], s[20:23], 0x740
  4e80: s_waitcnt lgkmcnt(0)
  4e84: v_subrev_f32_e32 v35, s18, v41
  4e88: s_and_b32 s18, s42, 3
  4e8c: s_cmp_lg_u32 s18, 0
  4e90: v_cmp_gt_f32_e64 s[14:15], s31, v35
  4e98: s_cselect_b64 s[18:19], exec, 0
  4e9c: s_and_b64 s[14:15], s[14:15], s[18:19]
  4ea0: s_and_saveexec_b64 s[14:15], s[14:15]
  4ea4: s_cbranch_execz 0xb4                                 ; -> L_5178
  4ea8: s_load_dwordx4 s[20:23], s[4:5], 0x860
  4eb0: v_mov_b32_e32 v41, s30
  4eb4: v_mov_b32_e32 v43, s29
  4eb8: v_mov_b32_e32 v45, s28
  4ebc: s_and_b32 s18, s42, 8
  4ec0: s_cmp_lg_u32 s18, 0
  4ec4: s_waitcnt lgkmcnt(0)
  4ec8: s_buffer_load_dwordx4 s[32:35], s[20:23], 0x730
  4ed0: s_waitcnt lgkmcnt(0)
  4ed4: v_mov_b32_e32 v38, s34
  4ed8: v_mov_b32_e32 v42, s33
  4edc: v_mov_b32_e32 v44, s32
  4ee0: s_cbranch_scc0 0x6e                                  ; -> L_509c
  4ee4: v_subrev_f32_e32 v42, s16, v39
  4ee8: v_subrev_f32_e32 v43, s17, v40
  4eec: s_load_dwordx4 s[16:19], s[4:5], 0x8a0
  4ef4: s_movk_i32 s44, 0x92
  4ef8: s_mov_b32 s45, 0xc00000
  4f00: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  4f08: s_mov_b32 s47, 0
  4f0c: s_waitcnt lgkmcnt(0)
  4f10: s_buffer_load_dwordx8 s[16:23], s[16:19], null
  4f18: s_waitcnt lgkmcnt(0)
  4f1c: v_mul_legacy_f32_e64 v40, s22, 0.5
  4f24: v_mul_legacy_f32_e64 v41, s23, 0.5
  4f2c: v_fma_f32 v44, -0.5, s22, v42
  4f34: v_fma_f32 v45, -0.5, s23, v43
  4f3c: v_rcp_f32_e32 v38, s22
  4f40: v_subrev_f32_e32 v44, s20, v44
  4f44: v_subrev_f32_e32 v45, s21, v45
  4f48: v_rcp_f32_e32 v40, v40
  4f4c: v_rcp_f32_e32 v41, v41
  4f50: v_mul_legacy_f32_e64 v40, |v44|, v40 clamp
  4f58: v_rcp_f32_e32 v39, s23
  4f5c: v_mul_legacy_f32_e64 v41, |v45|, v41 clamp
  4f64: v_rcp_f32_e32 v45, s18
  4f68: v_max_f32_e32 v46, v40, v41
  4f6c: v_subrev_f32_e32 v40, s20, v42
  4f70: v_subrev_f32_e32 v41, s21, v43
  4f74: s_load_dwordx8 s[20:27], s[4:5], 0x4c0
  4f7c: v_rcp_f32_e32 v44, s19
  4f80: v_subrev_f32_e32 v42, s16, v42
  4f84: v_mul_legacy_f32_e32 v47, v40, v38
  4f88: v_fma_f32 v48, -v41, v39, 1.0
  4f90: v_subrev_f32_e32 v43, s17, v43
  4f94: v_mul_legacy_f32_e32 v49, v42, v45
  4f98: v_add_f32_e32 v46, 0xbf4ccccd, v46                   ; 0xbf4ccccd=-0.8f
  4fa0: v_fma_f32 v50, -v43, v44, 1.0
  4fa8: v_mul_legacy_f32_e64 v46, 0x40a00001, v46 clamp      ; 0x40a00001=5f
  4fb4: v_madak_f32 v51, -2.0, v46, 0x40400000               ; 0x40400000=3f
  4fbc: v_mul_legacy_f32_e32 v46, v46, v46
  4fc0: s_waitcnt lgkmcnt(0)
  4fc4: image_sample_lz v[38:41], [v47,v48], s[20:27], s[44:47] dmask:0xf dim:SQ_RSRC_IMG_2D
  4fd0: v_nop
  4fd4: s_load_dwordx8 s[16:23], s[4:5], 0x380
  4fdc: v_mul_legacy_f32_e32 v46, v46, v51
  4fe0: s_waitcnt lgkmcnt(0)
  4fe4: image_sample_lz v[42:45], [v49,v50], s[16:23], s[44:47] dmask:0xf dim:SQ_RSRC_IMG_2D
  4ff0: v_nop
  4ff4: s_load_dwordx8 s[16:23], s[4:5], 0x720
  4ffc: s_waitcnt vmcnt(0)
  5000: v_sub_f32_e32 v42, v42, v38
  5004: v_sub_f32_e32 v43, v43, v39
  5008: v_sub_f32_e32 v44, v44, v40
  500c: v_sub_f32_e32 v45, v45, v41
  5010: v_fma_f32 v51, v46, v42, v38
  5018: v_fma_f32 v52, v46, v43, v39
  5020: v_fma_f32 v53, v46, v44, v40
  5028: v_fma_f32 v54, v46, v45, v41
  5030: s_waitcnt lgkmcnt(0)
  5034: image_sample_lz v[38:41], [v47,v48], s[16:23], s[44:47] dmask:0xf dim:SQ_RSRC_IMG_2D
  5040: v_nop
  5044: s_load_dwordx8 s[16:23], s[4:5], 0x340
  504c: s_waitcnt lgkmcnt(0)
  5050: image_sample_lz v[42:45], [v49,v50], s[16:23], s[44:47] dmask:0xf dim:SQ_RSRC_IMG_2D
  505c: s_waitcnt vmcnt(0)
  5060: v_sub_f32_e32 v43, v43, v39
  5064: v_sub_f32_e32 v44, v44, v40
  5068: v_sub_f32_e32 v45, v45, v41
  506c: v_sub_f32_e32 v42, v42, v38
  5070: v_fmac_f32_e32 v39, v46, v43
  5074: v_fmac_f32_e32 v40, v46, v44
  5078: v_fmac_f32_e32 v41, v46, v45
  507c: v_fma_f32 v47, v46, v42, v38
  5084: v_mul_legacy_f32_e32 v44, v51, v54
  5088: v_mul_legacy_f32_e32 v42, v52, v54
  508c: v_mul_legacy_f32_e32 v38, v53, v54
  5090: v_mul_legacy_f32_e32 v43, v39, v41
  5094: v_mul_legacy_f32_e32 v45, v47, v41
  5098: v_mul_legacy_f32_e32 v41, v40, v41
L_509c:
  509c: s_and_b32 s16, s42, 40
  50a0: s_cmp_eq_u32 s16, 40
  50a4: s_cbranch_scc0 6                                     ; -> L_50c0
  50a8: v_mul_legacy_f32_e32 v44, s32, v44
  50ac: v_mul_legacy_f32_e32 v42, s33, v42
  50b0: v_mul_legacy_f32_e32 v38, s34, v38
  50b4: v_mul_legacy_f32_e32 v45, s28, v45
  50b8: v_mul_legacy_f32_e32 v43, s29, v43
  50bc: v_mul_legacy_f32_e32 v41, s30, v41
L_50c0:
  50c0: s_and_b32 s16, s42, 16
  50c4: s_cmp_lg_u32 s16, 0
  50c8: s_cbranch_scc0 18                                    ; -> L_5114
  50cc: s_load_dwordx4 s[16:19], s[4:5], 0x860
  50d4: s_waitcnt lgkmcnt(0)
  50d8: s_buffer_load_dwordx8 s[16:23], s[16:19], 0x700
  50e0: s_waitcnt lgkmcnt(0)
  50e4: v_sub_f32_e32 v39, s16, v44
  50e8: v_sub_f32_e32 v40, s17, v42
  50ec: v_sub_f32_e32 v46, s18, v38
  50f0: v_sub_f32_e32 v47, s20, v45
  50f4: v_sub_f32_e32 v48, s21, v43
  50f8: v_sub_f32_e32 v49, s22, v41
  50fc: v_fmac_f32_e32 v44, s19, v39
  5100: v_fmac_f32_e32 v42, s19, v40
  5104: v_fmac_f32_e32 v38, s19, v46
  5108: v_fmac_f32_e32 v45, s19, v47
  510c: v_fmac_f32_e32 v43, s19, v48
  5110: v_fmac_f32_e32 v41, s19, v49
L_5114:
  5114: s_load_dwordx4 s[16:19], s[80:81], 0xe0
  511c: v_max_f32_e64 v39, 0x38d1b717, -s70                  ; 0x38d1b717=0.0001f
  5128: v_max_f32_e32 v40, v45, v44
  512c: v_max_f32_e32 v42, v43, v42
  5130: v_max_f32_e32 v38, v41, v38
  5134: v_sub_f32_e32 v35, s31, v35
  5138: v_rcp_f32_e32 v39, v39
  513c: v_add_f32_e32 v40, v42, v40
  5140: v_add_f32_e32 v38, v40, v38
  5144: v_mul_legacy_f32_e32 v35, v35, v39
  5148: v_mul_legacy_f32_e32 v38, 0xbfb8aa3b, v38            ; 0xbfb8aa3b=-1.442695f
  5150: s_waitcnt lgkmcnt(0)
  5154: s_buffer_load_dword s16, s[16:19], 76
  515c: v_max_f32_e32 v35, 0, v35
  5160: v_mul_legacy_f32_e32 v35, v38, v35
  5164: s_waitcnt lgkmcnt(0)
  5168: v_mul_legacy_f32_e32 v35, s16, v35
  516c: v_exp_f32_e32 v35, v35
  5170: v_sub_f32_e32 v35, 1.0, v35
  5174: v_max_f32_e32 v28, v28, v35
L_5178:
  5178: s_mov_b64 exec, s[14:15]
  517c: s_load_dwordx4 s[24:27], s[80:81], 0xe0
  5184: s_buffer_load_dwordx8 s[16:23], s[56:59], 80
  518c: v_max_f32_e64 v28, v28, v28 clamp
  5194: v_and_b32_e32 v39, 8, v13
  5198: s_waitcnt lgkmcnt(0)
  519c: s_buffer_load_dwordx4 s[24:27], s[24:27], 0x70
  51a4: v_cndmask_b32_e64 v30, v30, s21, s[10:11]
  51ac: v_fma_f32 v28, s17, v28, s16
  51b4: v_cndmask_b32_e64 v30, v30, s22, s[12:13]
  51bc: v_cndmask_b32_e64 v38, v30, s23, vcc
  51c4: s_waitcnt lgkmcnt(0)
  51c8: v_mov_b32_e32 v30, s24
  51cc: v_cndmask_b32_e64 v30, v30, s25, s[10:11]
  51d4: s_mov_b64 s[10:11], exec
  51d8: v_cndmask_b32_e64 v30, v30, s26, s[12:13]
  51e0: v_cndmask_b32_e64 v30, v30, s27, vcc
  51e8: v_mul_legacy_f32_e32 v35, v28, v30
  51ec: v_mov_b32_e32 v28, 1.0
  51f0: v_cmpx_eq_u32_e32 0, v39
  51f4: s_cbranch_execz 7                                    ; -> L_5214
  51f8: s_load_dwordx8 s[12:19], s[4:5], 0x760
  5200: s_waitcnt lgkmcnt(0)
  5204: s_nop 0
  5208: image_load v28, [v36,v37], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
L_5214:
  5214: s_mov_b64 exec, s[10:11]
  5218: v_mov_b32_e32 v30, 0
  521c: s_mov_b64 s[10:11], exec
  5220: s_waitcnt vmcnt(0)
  5224: v_cmpx_lt_f32_e32 0, v28
  5228: s_cbranch_execz 9                                    ; -> L_5250
  522c: s_buffer_load_dwordx8 s[12:19], s[56:59], 80
  5234: s_waitcnt lgkmcnt(0)
  5238: v_add_f32_e64 v30, s14, -1.0
  5240: v_fma_f32 v30, v30, v28, 1.0
  5248: v_mul_legacy_f32_e32 v38, v30, v38
  524c: v_mov_b32_e32 v30, v28
L_5250:
  5250: s_mov_b64 exec, s[10:11]
  5254: s_load_dwordx8 s[12:19], s[4:5], 0x420
  525c: s_movk_i32 s20, 0x92
  5260: s_mov_b32 s21, 0xc00000
  5268: s_brev_b32 s22, 40
  526c: s_mov_b32 s23, 0
  5270: v_cmp_gt_f32_e64 s[10:11], 2.0, v38
  5278: s_or_b64 s[10:11], vcc, s[10:11]
  527c: s_and_b64 vcc, exec, s[40:41]
  5280: v_cndmask_b32_e64 v39, 0, 1, s[10:11]
  5288: s_waitcnt lgkmcnt(0)
  528c: image_sample_lz v28, [v25,v26], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5298: s_cbranch_vccz 30                                    ; -> L_5314
  529c: v_mov_b32_e32 v36, -1
  52a0: s_xor_b64 s[10:11], s[10:11], -1
  52a4: s_and_saveexec_b64 s[24:25], s[10:11]
  52a8: s_cbranch_execz 22                                   ; -> L_5304
  52ac: s_load_dwordx8 s[12:19], s[4:5], 0x520
  52b4: s_movk_i32 s20, 0x92
  52b8: s_mov_b32 s21, 0xc00000
  52c0: s_brev_b32 s22, 40
  52c4: s_mov_b32 s23, 0
  52c8: s_waitcnt lgkmcnt(0)
  52cc: image_sample_lz v[36:37], [v25,v26], s[12:19], s[20:23] dmask:0x3 dim:SQ_RSRC_IMG_2D
  52d8: s_waitcnt vmcnt(0)
  52dc: v_sub_f32_e32 v36, v27, v36
  52e0: v_fma_f32 v33, 0.5, v33, v37
  52e8: v_mul_legacy_f32_e32 v36, v36, v35
  52ec: v_cmp_gt_f32_e32 vcc, v27, v33
  52f0: v_cmp_nlt_f32_e64 s[10:11], 2.0, v36
  52f8: s_or_b64 s[10:11], s[10:11], vcc
  52fc: v_cndmask_b32_e64 v36, 0, -1, s[10:11]
L_5304:
  5304: s_mov_b64 exec, s[24:25]
  5308: v_cmp_eq_u32_e32 vcc, -1, v36
  530c: v_cndmask_b32_e64 v39, 0, 1, vcc
L_5314:
  5314: v_nop
  5318: s_load_dwordx8 s[12:19], s[4:5], 0x360
  5320: v_add_f32_e32 v33, v29, v29
  5324: v_mul_legacy_f32_e32 v36, 0.5, v31
  5328: v_mul_legacy_f32_e32 v37, 0x3e800000, v29            ; 0x3e800000=0.25f
  5330: v_mul_legacy_f32_e32 v41, 0.5, v29
  5334: v_mul_legacy_f32_e32 v42, 0xbe000000, v31            ; 0xbe000000=-0.125f
  533c: v_fma_f32 v33, s54, v33, v25
  5344: v_fma_f32 v36, s55, v36, v26
  534c: v_fma_f32 v40, s54, -v31, v25
  5354: v_fma_f32 v37, s55, v37, v26
  535c: s_movk_i32 s20, 0x3092
  5360: s_mov_b32 s21, 0xc00000
  5368: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  5370: s_mov_b32 s23, 0
  5374: v_fma_f32 v41, s54, v41, v25
  537c: v_fma_f32 v42, s55, v42, v26
  5384: s_mov_b64 s[44:45], exec
  5388: s_waitcnt lgkmcnt(0)
  538c: image_sample_c_lz v33, [v27,v33,v36], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5398: image_sample_c_lz v36, [v27,v40,v37], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  53a4: image_sample_c_lz v37, [v27,v41,v42], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  53b0: s_waitcnt vmcnt(1)
  53b4: v_add_f32_e32 v33, v33, v36
  53b8: s_waitcnt vmcnt(0)
  53bc: v_add_f32_e32 v36, v33, v37
  53c0: v_mov_b32_e32 v37, 0
  53c4: v_mul_legacy_f32_e32 v33, 0x3eaaaaab, v36            ; 0x3eaaaaab=0.3333333f
  53cc: v_cmpx_eq_u32_e32 0, v39
  53d0: s_cbranch_execz 0x201                                ; -> L_5bd8
  53d4: v_cmp_le_f32_e32 vcc, 0x38d1b717, v33                ; 0x38d1b717=0.0001f
  53dc: v_mov_b32_e32 v39, 0
  53e0: s_xor_b64 s[10:11], s[8:9], -1
  53e4: s_or_b64 s[10:11], s[10:11], vcc
  53e8: s_and_saveexec_b64 s[46:47], s[10:11]
  53ec: s_cbranch_execz 0x1f7                                ; -> L_5bcc
  53f0: v_fma_f32 v37, v30, 0.5, 0.5 mul:2
  53f8: v_mul_legacy_f32_e32 v29, v38, v29
  53fc: v_rcp_f32_e32 v39, v38
  5400: v_mul_legacy_f32_e32 v31, v38, v31
  5404: s_load_dwordx8 s[32:39], s[4:5], 0x360
  540c: v_mul_legacy_f32_e32 v37, v38, v37
  5410: v_mul_legacy_f32_e32 v38, s54, v29
  5414: v_mul_legacy_f32_e32 v29, v29, v55
  5418: v_mov_b32_e32 v42, v25
  541c: s_movk_i32 s40, 0x92
  5420: v_mul_legacy_f32_e32 v32, v37, v32
  5424: v_mul_legacy_f32_e32 v37, s54, v31
  5428: v_mul_legacy_f32_e32 v40, 0x3f7746ea, v38            ; 0x3f7746ea=0.9659258f
  5430: v_mul_legacy_f32_e32 v31, v31, v55
  5434: s_mov_b32 s41, 0xc00000
  543c: s_brev_b32 s42, 40
  5440: s_mov_b32 s43, 0
  5444: v_fma_f32 v40, 0x3e8483ef, v37, -v40                 ; 0x3e8483ef=0.2588191f
  5450: v_mul_legacy_f32_e32 v41, 0x3f7746ea, v31            ; 0x3f7746ea=0.9659258f
  5458: v_mul_legacy_f32_e32 v43, 0x3f3504f1, v29            ; 0x3f3504f1=0.7071066f
  5460: v_mov_b32_e32 v44, v25
  5464: v_fmac_f32_e32 v42, 0x3d3504f3, v40                  ; 0x3d3504f3=0.04419417f
  546c: v_fmac_f32_e32 v41, 0x3e8483ef, v29                  ; 0x3e8483ef=0.2588191f
  5474: v_mov_b32_e32 v40, v26
  5478: v_fma_f32 v43, 0xbf3504f5, v31, -v43                 ; 0xbf3504f5=-0.7071069f
  5484: v_fmac_f32_e32 v40, 0x3d3504f3, v41                  ; 0x3d3504f3=0.04419417f
  548c: v_mov_b32_e32 v41, v27
  5490: s_waitcnt lgkmcnt(0)
  5494: image_sample_lz v40, [v42,v40], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  54a0: v_mul_legacy_f32_e32 v42, 0x3f3504f1, v37            ; 0x3f3504f1=0.7071066f
  54a8: v_fmac_f32_e32 v41, 0xbd3504f3, v32                  ; 0xbd3504f3=-0.04419417f
  54b0: v_fma_f32 v42, 0x3f3504f5, v38, -v42                 ; 0x3f3504f5=0.7071069f
  54bc: v_fmac_f32_e32 v44, 0x3dc2beed, v42                  ; 0x3dc2beed=0.09509072f
  54c4: v_mov_b32_e32 v42, v26
  54c8: v_fmac_f32_e32 v42, 0x3dc2beed, v43                  ; 0x3dc2beed=0.09509072f
  54d0: v_mov_b32_e32 v43, v27
  54d4: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  54e0: v_fmac_f32_e32 v43, 0xbdc2beed, v32                  ; 0xbdc2beed=-0.09509072f
  54e8: v_mov_b32_e32 v44, v25
  54ec: s_waitcnt vmcnt(1)
  54f0: v_cmp_gt_f32_e32 vcc, v41, v40
  54f4: v_cndmask_b32_e64 v41, 0, 0x3f74afb1, vcc            ; 0x3f74afb1=0.9558058f
  5500: v_mul_legacy_f32_e32 v40, v41, v40
  5504: s_waitcnt vmcnt(0)
  5508: v_cmp_gt_f32_e64 s[10:11], v43, v42
  5510: v_cndmask_b32_e64 v43, 0, 0x3f67a822, s[10:11]       ; 0x3f67a822=0.9049093f
  551c: v_fmac_f32_e32 v40, v43, v42
  5520: v_mul_legacy_f32_e32 v42, 0x3e8483f2, v38            ; 0x3e8483f2=0.2588192f
  5528: v_add_f32_e32 v41, v43, v41
  552c: v_mul_legacy_f32_e32 v43, 0x3e8483f2, v31            ; 0x3e8483f2=0.2588192f
  5534: v_fma_f32 v42, 0x3f7746ea, v37, -v42                 ; 0x3f7746ea=0.9659258f
  5540: v_fmac_f32_e32 v43, 0x3f7746ea, v29                  ; 0x3f7746ea=0.9659258f
  5548: v_fmac_f32_e32 v44, 0x3e214c66, v42                  ; 0x3e214c66=0.157518f
  5550: v_mov_b32_e32 v42, v26
  5554: v_fmac_f32_e32 v42, 0x3e214c66, v43                  ; 0x3e214c66=0.157518f
  555c: v_mov_b32_e32 v43, v27
  5560: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  556c: v_fmac_f32_e32 v43, 0xbe214c66, v32                  ; 0xbe214c66=-0.157518f
  5574: v_mov_b32_e32 v44, v25
  5578: s_waitcnt vmcnt(0)
  557c: v_cmp_gt_f32_e64 s[12:13], v43, v42
  5584: v_cndmask_b32_e64 v43, 0, 0x3f57ace6, s[12:13]       ; 0x3f57ace6=0.842482f
  5590: v_fmac_f32_e32 v40, v43, v42
  5594: v_mul_legacy_f32_e32 v42, 0x3f7746e8, v37            ; 0x3f7746e8=0.9659257f
  559c: v_add_f32_e32 v41, v41, v43
  55a0: v_mul_legacy_f32_e32 v43, 0x3f7746e8, v29            ; 0x3f7746e8=0.9659257f
  55a8: v_fma_f32 v42, 0xbe8483fb, v38, -v42                 ; 0xbe8483fb=-0.2588194f
  55b4: v_fma_f32 v43, 0x3e8483fb, v31, -v43                 ; 0x3e8483fb=0.2588194f
  55c0: v_fmac_f32_e32 v44, 0x3e6b26a9, v42                  ; 0x3e6b26a9=0.2296397f
  55c8: v_mov_b32_e32 v42, v26
  55cc: v_fmac_f32_e32 v42, 0x3e6b26a9, v43                  ; 0x3e6b26a9=0.2296397f
  55d4: v_mov_b32_e32 v43, v27
  55d8: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  55e4: v_fmac_f32_e32 v43, 0xbe6b26a9, v32                  ; 0xbe6b26a9=-0.2296397f
  55ec: v_mov_b32_e32 v44, v25
  55f0: s_waitcnt vmcnt(0)
  55f4: v_cmp_gt_f32_e64 s[14:15], v43, v42
  55fc: v_cndmask_b32_e64 v43, 0, 0x3f453656, s[14:15]       ; 0x3f453656=0.7703604f
  5608: v_fmac_f32_e32 v40, v43, v42
  560c: v_mul_legacy_f32_e32 v42, 0x3f3504f3, v38            ; 0x3f3504f3=0.7071068f
  5614: v_add_f32_e32 v41, v41, v43
  5618: v_mul_legacy_f32_e32 v43, 0x3f3504f3, v31            ; 0x3f3504f3=0.7071068f
  5620: v_fmac_f32_e32 v42, 0x3f3504f4, v37                  ; 0x3f3504f4=0.7071068f
  5628: v_fma_f32 v43, 0x3f3504f4, v29, -v43                 ; 0x3f3504f4=0.7071068f
  5634: v_fmac_f32_e32 v44, 0x3e9edebe, v42                  ; 0x3e9edebe=0.3102931f
  563c: v_mov_b32_e32 v42, v26
  5640: v_fmac_f32_e32 v42, 0x3e9edebe, v43                  ; 0x3e9edebe=0.3102931f
  5648: v_mov_b32_e32 v43, v27
  564c: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5658: v_fmac_f32_e32 v43, 0xbe9edebe, v32                  ; 0xbe9edebe=-0.3102931f
  5660: v_mov_b32_e32 v44, v25
  5664: s_waitcnt vmcnt(0)
  5668: v_cmp_gt_f32_e64 s[16:17], v43, v42
  5670: v_cndmask_b32_e64 v43, 0, 0x3f3090a1, s[16:17]       ; 0x3f3090a1=0.6897069f
  567c: v_fmac_f32_e32 v40, v43, v42
  5680: v_mul_legacy_f32_e32 v42, 0x3e8483fd, v37            ; 0x3e8483fd=0.2588195f
  5688: v_add_f32_e32 v41, v41, v43
  568c: v_mul_legacy_f32_e32 v43, 0x3e8483fd, v29            ; 0x3e8483fd=0.2588195f
  5694: v_fma_f32 v42, 0xbf7746e8, v38, -v42                 ; 0xbf7746e8=-0.9659257f
  56a0: v_fma_f32 v43, 0x3f7746e8, v31, -v43                 ; 0x3f7746e8=0.9659257f
  56ac: v_fmac_f32_e32 v44, 0x3ecc1ca0, v42                  ; 0x3ecc1ca0=0.3986559f
  56b4: v_mov_b32_e32 v42, v26
  56b8: v_fmac_f32_e32 v42, 0x3ecc1ca0, v43                  ; 0x3ecc1ca0=0.3986559f
  56c0: v_mov_b32_e32 v43, v27
  56c4: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  56d0: v_fmac_f32_e32 v43, 0xbecc1ca0, v32                  ; 0xbecc1ca0=-0.3986559f
  56d8: v_mov_b32_e32 v44, v25
  56dc: s_waitcnt vmcnt(0)
  56e0: v_cmp_gt_f32_e64 s[18:19], v43, v42
  56e8: v_cndmask_b32_e64 v43, 0, 0x3f19f1b0, s[18:19]       ; 0x3f19f1b0=0.6013441f
  56f4: v_fmac_f32_e32 v40, v43, v42
  56f8: v_mul_legacy_f32_e32 v42, 0x3e8483b2, v37            ; 0x3e8483b2=0.2588173f
  5700: v_add_f32_e32 v41, v41, v43
  5704: v_mul_legacy_f32_e32 v43, 0x3e8483b2, v29            ; 0x3e8483b2=0.2588173f
  570c: v_fma_f32 v42, 0x3f7746f2, v38, -v42                 ; 0x3f7746f2=0.9659263f
  5718: v_fma_f32 v43, 0xbf7746f2, v31, -v43                 ; 0xbf7746f2=-0.9659263f
  5724: v_fmac_f32_e32 v44, 0x3efcfb72, v42                  ; 0x3efcfb72=0.4941059f
  572c: v_mov_b32_e32 v42, v26
  5730: v_fmac_f32_e32 v42, 0x3efcfb72, v43                  ; 0x3efcfb72=0.4941059f
  5738: v_mov_b32_e32 v43, v27
  573c: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5748: v_fmac_f32_e32 v43, 0xbefcfb72, v32                  ; 0xbefcfb72=-0.4941059f
  5750: v_mov_b32_e32 v44, v25
  5754: s_waitcnt vmcnt(0)
  5758: v_cmp_gt_f32_e64 s[20:21], v43, v42
  5760: v_cndmask_b32_e64 v43, 0, 0x3f018247, s[20:21]       ; 0x3f018247=0.5058941f
  576c: v_fmac_f32_e32 v40, v43, v42
  5770: v_mul_legacy_f32_e32 v42, 0x3f3504f8, v38            ; 0x3f3504f8=0.7071071f
  5778: v_add_f32_e32 v41, v41, v43
  577c: v_mul_legacy_f32_e32 v43, 0x3f3504f8, v31            ; 0x3f3504f8=0.7071071f
  5784: v_fma_f32 v42, 0x3f3504ef, v37, -v42                 ; 0x3f3504ef=0.7071065f
  5790: v_fmac_f32_e32 v43, 0x3f3504ef, v29                  ; 0x3f3504ef=0.7071065f
  5798: v_fmac_f32_e32 v44, 0x3f189d5f, v42                  ; 0x3f189d5f=0.5961513f
  57a0: v_mov_b32_e32 v42, v26
  57a4: v_fmac_f32_e32 v42, 0x3f189d5f, v43                  ; 0x3f189d5f=0.5961513f
  57ac: v_mov_b32_e32 v43, v27
  57b0: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  57bc: v_fmac_f32_e32 v43, 0xbf189d5f, v32                  ; 0xbf189d5f=-0.5961513f
  57c4: v_mov_b32_e32 v44, v25
  57c8: s_waitcnt vmcnt(0)
  57cc: v_cmp_gt_f32_e64 s[22:23], v43, v42
  57d4: v_cndmask_b32_e64 v43, 0, 0x3ecec542, s[22:23]       ; 0x3ecec542=0.4038487f
  57e0: v_fmac_f32_e32 v40, v43, v42
  57e4: v_mul_legacy_f32_e32 v42, 0x3f7746e7, v37            ; 0x3f7746e7=0.9659256f
  57ec: v_add_f32_e32 v41, v41, v43
  57f0: v_mul_legacy_f32_e32 v43, 0x3f7746e7, v29            ; 0x3f7746e7=0.9659256f
  57f8: v_fma_f32 v42, 0x3e848408, v38, -v42                 ; 0x3e848408=0.2588198f
  5804: v_fma_f32 v43, 0xbe848408, v31, -v43                 ; 0xbe848408=-0.2588198f
  5810: v_fmac_f32_e32 v44, 0x3f3452f1, v42                  ; 0x3f3452f1=0.7043906f
  5818: v_mov_b32_e32 v42, v26
  581c: v_fmac_f32_e32 v42, 0x3f3452f1, v43                  ; 0x3f3452f1=0.7043906f
  5824: v_mov_b32_e32 v43, v27
  5828: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5834: v_fmac_f32_e32 v43, 0xbf3452f1, v32                  ; 0xbf3452f1=-0.7043906f
  583c: v_mov_b32_e32 v44, v25
  5840: s_waitcnt vmcnt(0)
  5844: v_cmp_gt_f32_e64 s[24:25], v43, v42
  584c: v_cndmask_b32_e64 v43, 0, 0x3e975a1e, s[24:25]       ; 0x3e975a1e=0.2956094f
  5858: v_fmac_f32_e32 v40, v43, v42
  585c: v_mul_legacy_f32_e32 v42, 0x3e848388, v38            ; 0x3e848388=0.258816f
  5864: v_add_f32_e32 v41, v41, v43
  5868: v_mul_legacy_f32_e32 v43, 0x3e848388, v31            ; 0x3e848388=0.258816f
  5870: v_fmac_f32_e32 v42, 0x3f7746f8, v37                  ; 0x3f7746f8=0.9659266f
  5878: v_fma_f32 v43, 0x3f7746f8, v29, -v43                 ; 0x3f7746f8=0.9659266f
  5884: v_fmac_f32_e32 v44, 0x3f518867, v42                  ; 0x3f518867=0.8184876f
  588c: v_mov_b32_e32 v42, v26
  5890: v_fmac_f32_e32 v42, 0x3f518867, v43                  ; 0x3f518867=0.8184876f
  5898: v_mov_b32_e32 v43, v27
  589c: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  58a8: v_fmac_f32_e32 v43, 0xbf518867, v32                  ; 0xbf518867=-0.8184876f
  58b0: v_mov_b32_e32 v44, v25
  58b4: s_waitcnt vmcnt(0)
  58b8: v_cmp_gt_f32_e64 s[26:27], v43, v42
  58c0: v_cndmask_b32_e64 v43, 0, 0x3e39de64, s[26:27]       ; 0x3e39de64=0.1815124f
  58cc: v_fmac_f32_e32 v40, v43, v42
  58d0: v_mul_legacy_f32_e32 v42, 0x3f350507, v37            ; 0x3f350507=0.707108f
  58d8: v_add_f32_e32 v41, v41, v43
  58dc: v_mul_legacy_f32_e32 v43, 0x3f350507, v29            ; 0x3f350507=0.707108f
  58e4: v_fma_f32 v42, 0xbf3504e0, v38, -v42                 ; 0xbf3504e0=-0.7071056f
  58f0: v_mul_legacy_f32_e32 v38, 0x3f7746e9, v38            ; 0x3f7746e9=0.9659258f
  58f8: v_fma_f32 v43, 0x3f3504e0, v31, -v43                 ; 0x3f3504e0=0.7071056f
  5904: v_mul_legacy_f32_e32 v31, 0x3f7746e9, v31            ; 0x3f7746e9=0.9659258f
  590c: v_fmac_f32_e32 v44, 0x3f702af7, v42                  ; 0x3f702af7=0.9381556f
  5914: v_mov_b32_e32 v42, v26
  5918: v_fmac_f32_e32 v38, 0x3e8483f4, v37                  ; 0x3e8483f4=0.2588192f
  5920: v_fma_f32 v29, 0x3e8483f4, v29, -v31                 ; 0x3e8483f4=0.2588192f
  592c: v_mov_b32_e32 v31, v25
  5930: v_mov_b32_e32 v37, v26
  5934: v_fmac_f32_e32 v42, 0x3f702af7, v43                  ; 0x3f702af7=0.9381556f
  593c: v_mov_b32_e32 v43, v27
  5940: v_fmac_f32_e32 v31, 0x3f88152f, v38                  ; 0x3f88152f=1.063146f
  5948: v_fmac_f32_e32 v37, 0x3f88152f, v29                  ; 0x3f88152f=1.063146f
  5950: image_sample_lz v42, [v44,v42], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  595c: v_fmac_f32_e32 v43, 0xbf702af7, v32                  ; 0xbf702af7=-0.9381556f
  5964: image_sample_lz v29, [v31,v37], s[32:39], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5970: v_mov_b32_e32 v31, v27
  5974: v_fmac_f32_e32 v31, 0xbf88152f, v32                  ; 0xbf88152f=-1.063146f
  597c: s_waitcnt vmcnt(1)
  5980: v_cmp_gt_f32_e64 s[28:29], v43, v42
  5988: s_waitcnt vmcnt(0)
  598c: v_cmp_gt_f32_e64 s[30:31], v31, v29
  5994: v_cndmask_b32_e64 v43, 0, 0x3d7d5090, s[28:29]       ; 0x3d7d5090=0.06184441f
  59a0: v_cndmask_b32_e64 v31, 0, 0xbd8152f0, s[30:31]       ; 0xbd8152f0=-0.06314647f
  59ac: v_fmac_f32_e32 v40, v43, v42
  59b0: v_add_f32_e32 v41, v41, v43
  59b4: v_fmac_f32_e32 v40, v31, v29
  59b8: v_add_f32_e32 v29, v41, v31
  59bc: v_max_f32_e32 v31, 0x3727c5ac, v29                   ; 0x3727c5ac=1e-05f
  59c4: v_cmp_lg_f32_e64 s[32:33], 0, v29
  59cc: v_rcp_f32_e32 v31, v31
  59d0: v_fma_f32 v31, v31, -v40, v27
  59d8: v_mul_legacy_f32_e32 v31, v31, v35
  59dc: v_mul_legacy_f32_e32 v35, 0x39aaaaab, v36            ; 0x39aaaaab=0.0003255208f
  59e4: v_cndmask_b32_e64 v29, 0, v31, s[32:33]
  59ec: v_cndmask_b32_e64 v35, v35, 0x3a800000, s[8:9]       ; 0x3a800000=0.0009765625f
  59f8: v_mul_legacy_f32_e64 v29, v29, v39 clamp
  5a00: v_max_f32_e32 v29, 0x3d000000, v29                   ; 0x3d000000=0.03125f
  5a08: v_mul_legacy_f32_e32 v31, v29, v29
  5a0c: v_mul_legacy_f32_e64 v29, 0x40400000, v29 clamp      ; 0x40400000=3f
  5a18: v_min_f32_e32 v36, 0x3affffff, v31                   ; 0x3affffff=0.001953125f
  5a20: v_rcp_f32_e32 v32, v31
  5a24: v_mul_legacy_f32_e32 v29, v29, v30
  5a28: v_add_f32_e64 v36, 0xba800000, v36 clamp             ; 0xba800000=-0.0009765625f
  5a34: v_cndmask_b32_e64 v36, v36, 0, vcc
  5a3c: v_add_f32_e32 v35, v36, v35
  5a40: v_min_f32_e32 v36, 0x3c1425ee, v31                   ; 0x3c1425ee=0.009042246f
  5a48: v_add_f32_e64 v36, 0xbaffffff, v36 clamp             ; 0xbaffffff=-0.001953125f
  5a54: v_cndmask_b32_e64 v36, v36, 0, s[10:11]
  5a5c: v_add_f32_e32 v35, v35, v36
  5a60: v_min_f32_e32 v36, 0x3ccb425e, v31                   ; 0x3ccb425e=0.02481192f
  5a68: v_add_f32_e64 v36, 0xbc1425ee, v36 clamp             ; 0xbc1425ee=-0.009042246f
  5a74: v_cndmask_b32_e64 v36, v36, 0, s[12:13]
  5a7c: v_add_f32_e32 v35, v35, v36
  5a80: v_min_f32_e32 v36, 0x3d580000, v31                   ; 0x3d580000=0.05273438f
  5a88: v_add_f32_e64 v36, 0xbccb425e, v36 clamp             ; 0xbccb425e=-0.02481192f
  5a94: v_cndmask_b32_e64 v36, v36, 0, s[14:15]
  5a9c: v_add_f32_e32 v35, v35, v36
  5aa0: v_min_f32_e32 v36, 0x3dc52f69, v31                   ; 0x3dc52f69=0.09628183f
  5aa8: v_add_f32_e64 v36, 0xbd580000, v36 clamp             ; 0xbd580000=-0.05273438f
  5ab4: v_cndmask_b32_e64 v36, v36, 0, s[16:17]
  5abc: v_add_f32_e32 v35, v35, v36
  5ac0: v_min_f32_e32 v36, 0x3e22bda2, v31                   ; 0x3e22bda2=0.1589265f
  5ac8: v_add_f32_e64 v36, 0xbdc52f69, v36 clamp             ; 0xbdc52f69=-0.09628183f
  5ad4: v_cndmask_b32_e64 v36, v36, 0, s[18:19]
  5adc: v_add_f32_e32 v35, v35, v36
  5ae0: v_min_f32_e32 v36, 0x3e79ffff, v31                   ; 0x3e79ffff=0.2441406f
  5ae8: v_add_f32_e64 v36, 0xbe22bda2, v36 clamp             ; 0xbe22bda2=-0.1589265f
  5af4: v_cndmask_b32_e64 v36, v36, 0, s[20:21]
  5afc: v_add_f32_e32 v35, v35, v36
  5b00: v_min_f32_e32 v36, 0x3eb5f683, v31                   ; 0x3eb5f683=0.3553964f
  5b08: v_add_f32_e64 v36, 0xbe79ffff, v36 clamp             ; 0xbe79ffff=-0.2441406f
  5b14: v_cndmask_b32_e64 v36, v36, 0, s[22:23]
  5b1c: v_add_f32_e32 v35, v35, v36
  5b20: v_min_f32_e32 v36, 0x3efe097c, v31                   ; 0x3efe097c=0.4961661f
  5b28: v_add_f32_e64 v36, 0xbeb5f683, v36 clamp             ; 0xbeb5f683=-0.3553964f
  5b34: v_cndmask_b32_e64 v36, v36, 0, s[24:25]
  5b3c: v_add_f32_e32 v35, v35, v36
  5b40: v_min_f32_e32 v36, 0x3f2b8001, v31                   ; 0x3f2b8001=0.6699219f
  5b48: v_add_f32_e64 v36, 0xbefe097c, v36 clamp             ; 0xbefe097c=-0.4961661f
  5b54: v_cndmask_b32_e64 v36, v36, 0, s[26:27]
  5b5c: v_add_f32_e32 v35, v35, v36
  5b60: v_min_f32_e32 v36, 0x3f615096, v31                   ; 0x3f615096=0.8801359f
  5b68: v_min_f32_e32 v31, 0x3f90ad07, v31                   ; 0x3f90ad07=1.13028f
  5b70: v_add_f32_e64 v36, 0xbf2b8001, v36 clamp             ; 0xbf2b8001=-0.6699219f
  5b7c: v_add_f32_e64 v31, 0xbf615096, v31 clamp             ; 0xbf615096=-0.8801359f
  5b88: v_cndmask_b32_e64 v36, v36, 0, s[28:29]
  5b90: v_cndmask_b32_e64 v31, v31, 0, s[30:31]
  5b98: v_add_f32_e32 v35, v35, v36
  5b9c: v_add_f32_e32 v31, v35, v31
  5ba0: v_mul_legacy_f32_e32 v31, v31, v32
  5ba4: v_mul_legacy_f32_e32 v32, v31, v33
  5ba8: v_cndmask_b32_e64 v31, v31, v32, s[8:9]
  5bb0: v_mul_legacy_f32_e32 v39, v31, v31
  5bb4: v_fma_f32 v30, v31, -2.0, 0x40400000                 ; 0x40400000=3f
  5bc0: v_fma_f32 v30, v39, v30, -v39
  5bc8: v_fmac_f32_e32 v39, v29, v30
L_5bcc:
  5bcc: s_mov_b64 exec, s[46:47]
  5bd0: v_mov_b32_e32 v37, 1
  5bd4: v_mov_b32_e32 v33, v39
L_5bd8:
  5bd8: s_mov_b64 exec, s[44:45]
  5bdc: v_mov_b32_e32 v29, 1.0
  5be0: s_mov_b64 s[20:21], exec
  5be4: v_mov_b32_e32 v30, v29
  5be8: v_mov_b32_e32 v31, v29
  5bec: v_cmpx_lt_f32_e32 v28, v27
  5bf0: s_cbranch_execz 12                                   ; -> L_5c24
  5bf4: s_load_dwordx8 s[8:15], s[4:5], 0x3e0
  5bfc: s_movk_i32 s16, 0x92
  5c00: s_mov_b32 s17, 0xc00000
  5c08: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  5c10: s_mov_b32 s19, 0
  5c14: s_waitcnt lgkmcnt(0)
  5c18: image_sample_lz v[29:31], [v25,v26], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_5c24:
  5c24: s_mov_b64 exec, s[20:21]
  5c28: v_mov_b32_e32 v25, 1.0
  5c2c: v_mov_b32_e32 v26, 0
  5c30: s_and_b64 vcc, exec, s[62:63]
  5c34: s_cbranch_vccz 19                                    ; -> L_5c84
  5c38: v_min3_f32 v3, v3, v4, v5
  5c40: v_cvt_i32_f32_e32 v4, s49
  5c44: v_min_f32_e32 v3, 1.0, v3
  5c48: v_readfirstlane_b32 s8, v4
  5c4c: v_min_f32_e32 v4, v3, v6
  5c50: s_cmp_eq_u32 s8, 3
  5c54: s_cselect_b64 s[8:9], exec, 0
  5c58: v_cndmask_b32_e64 v3, v4, v3, s[8:9]
  5c60: s_mov_b32 s8, 0x41855556                             ; 0x41855556=16.66667f
  5c68: v_fma_f32 v4, v3, s8, 0xc0e00000 clamp               ; 0xc0e00000=-7f
  5c74: v_fma_f32 v25, v3, s8, 0xc0c00000 clamp              ; 0xc0c00000=-6f
  5c80: v_mul_legacy_f32_e32 v26, v4, v4
L_5c84:
  5c84: v_add_f32_e64 v6, v26, v33 clamp
  5c8c: v_add_f32_e64 v27, v26, 1.0 clamp
  5c94: s_waitcnt vmcnt(0)
  5c98: v_add_f32_e64 v4, v26, v30 clamp
  5ca0: v_add_f32_e64 v3, v26, v29 clamp
  5ca8: v_add_f32_e64 v5, v26, v31 clamp
  5cb0: v_mul_legacy_f32_e32 v30, v27, v6
  5cb4: s_branch 4                                           ; -> L_5cc8
L_5cb8:
  5cb8: v_mov_b32_e32 v25, v30
  5cbc: v_mov_b32_e32 v5, v3
  5cc0: v_mov_b32_e32 v4, v3
  5cc4: v_mov_b32_e32 v37, 0
L_5cc8:
  5cc8: v_cmp_ne_u32_e32 vcc, 0, v37
  5ccc: v_cndmask_b32_e64 v6, 0, -1, vcc
  5cd4: s_and_saveexec_b64 s[2:3], s[2:3]
  5cd8: s_cbranch_execz 18                                   ; -> L_5d24
  5cdc: s_load_dwordx4 s[8:11], s[80:81], null
  5ce4: s_waitcnt lgkmcnt(0)
  5ce8: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x110
  5cf0: s_waitcnt lgkmcnt(0)
  5cf4: v_mul_legacy_f32_e32 v26, s9, v12
  5cf8: v_fmac_f32_e32 v26, s8, v11
  5cfc: v_fmac_f32_e32 v26, s10, v10
  5d00: v_mul_legacy_f32_e64 v26, 0x40a00000, v26 clamp      ; 0x40a00000=5f
  5d0c: v_madak_f32 v27, -2.0, v26, 0x40400000               ; 0x40400000=3f
  5d14: v_mul_legacy_f32_e32 v26, v26, v26
  5d18: v_fma_f32 v26, -v26, v27, 1.0 clamp
  5d20: v_mul_legacy_f32_e32 v30, v26, v30
L_5d24:
  5d24: s_mov_b64 exec, s[2:3]
  5d28: v_mul_legacy_f32_e32 v8, v30, v8
  5d2c: v_cmp_lt_f32_e32 vcc, 0x38d1b717, v30                ; 0x38d1b717=0.0001f
  5d34: s_mov_b64 s[24:25], exec
  5d38: v_cndmask_b32_e32 v8, v30, v8, vcc
  5d3c: v_cmpx_lt_f32_e32 0x38d1b717, v8                     ; 0x38d1b717=0.0001f
  5d44: s_cbranch_execz 0x7f7                                ; -> L_7d24
  5d48: v_sub_f32_e32 v25, 1.0, v25
  5d4c: s_andn2_b64 vcc, exec, s[76:77]
  5d50: s_cbranch_vccz 0xe2                                  ; -> L_60dc
  5d54: s_load_dwordx8 s[8:15], s[4:5], 0x6e0
  5d5c: v_cndmask_b32_e64 v26, v25, 0, s[60:61]
  5d64: s_cmp_eq_u32 s74, 0
  5d68: s_cbranch_scc0 0xde                                  ; -> L_60e4
  5d6c: s_load_dwordx4 s[16:19], s[4:5], 0x140
  5d74: s_waitcnt lgkmcnt(0)
  5d78: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x5fc
  5d80: s_waitcnt lgkmcnt(0)
  5d84: v_add_nc_u32_e32 v27, s2, v22
  5d88: v_add_nc_u32_e32 v28, s3, v21
  5d8c: s_mov_b64 s[2:3], exec
  5d90: v_cvt_f32_u32_e32 v27, v27
  5d94: v_cvt_f32_u32_e32 v28, v28
  5d98: v_mul_legacy_f32_e32 v27, 0x3eaaaaab, v27            ; 0x3eaaaaab=0.3333333f
  5da0: v_mul_legacy_f32_e32 v28, 0x3eaaaaab, v28            ; 0x3eaaaaab=0.3333333f
  5da8: v_fract_f32_e32 v29, v27
  5dac: v_cmp_ge_f32_e64 vcc, v27, -v27
  5db4: v_cndmask_b32_e64 v27, -v29, v29, vcc
  5dbc: v_fract_f32_e32 v29, v28
  5dc0: v_cmp_ge_f32_e64 vcc, v28, -v28
  5dc8: v_mul_legacy_f32_e32 v27, 0x40400000, v27            ; 0x40400000=3f
  5dd0: v_cndmask_b32_e64 v28, -v29, v29, vcc
  5dd8: v_fmac_f32_e32 v27, 0x41100000, v28                  ; 0x41100000=9f
  5de0: v_cvt_i32_f32_e32 v27, v27
  5de4: v_add_nc_u32_e32 v27, s50, v27
  5de8: v_mul_hi_u32 v28, 0x38e38e39, v27                    ; 0x38e38e39=0.0001085069f
  5df4: v_lshrrev_b32_e32 v28, 1, v28
  5df8: v_lshl_add_u32 v28, v28, 3, v28
  5e00: v_sub_nc_u32_e32 v28, v27, v28
  5e04: v_mov_b32_e32 v27, 0x3f666666                        ; 0x3f666666=0.9f
  5e0c: v_cmpx_ne_u32_e32 0, v28
  5e10: v_lshl_add_u32 v27, v28, 2, 28
  5e18: v_and_b32_e32 v27, 28, v27
  5e1c: v_bfe_u32 v27, 0x18476352, v27, 4                    ; 0x18476352=f16(937,0.0020885)
  5e28: v_cvt_f32_ubyte0_e32 v27, v27
  5e2c: v_mul_legacy_f32_e32 v27, 0x3dcccccd, v27            ; 0x3dcccccd=0.1f
  5e34: s_mov_b64 exec, s[2:3]
  5e38: v_mul_legacy_f32_e32 v28, 0.5, v27
  5e3c: v_cvt_f32_u32_e32 v29, v22
  5e40: s_load_dwordx8 s[16:23], s[4:5], 0x6a0
  5e48: v_lshrrev_b32_e32 v22, 1, v22
  5e4c: v_trunc_f32_e32 v28, v28
  5e50: v_mov_b32_e32 v31, v29
  5e54: v_mov_b32_e32 v33, v29
  5e58: v_fma_f32 v27, v27, 0.5, -v28
  5e60: v_cvt_f32_u32_e32 v28, v21
  5e64: v_lshrrev_b32_e32 v21, 1, v21
  5e68: v_sin_f32_e32 v30, v27
  5e6c: v_mov_b32_e32 v32, v28
  5e70: v_mov_b32_e32 v35, v28
  5e74: v_cos_f32_e32 v27, v27
  5e78: v_fmac_f32_e32 v33, 0x3f866666, v30                  ; 0x3f866666=1.05f
  5e80: v_fmac_f32_e32 v32, 0x3f866666, v30                  ; 0x3f866666=1.05f
  5e88: v_fmac_f32_e32 v28, 0xbf866666, v30                  ; 0xbf866666=-1.05f
  5e90: v_fmac_f32_e32 v35, 0x3f866666, v27                  ; 0x3f866666=1.05f
  5e98: v_fmac_f32_e32 v31, 0xbf866666, v27                  ; 0xbf866666=-1.05f
  5ea0: v_fmac_f32_e32 v29, 0x3f866666, v27                  ; 0x3f866666=1.05f
  5ea8: v_cvt_u32_f32_e32 v30, v32
  5eac: v_cvt_u32_f32_e32 v28, v28
  5eb0: v_cvt_u32_f32_e32 v32, v35
  5eb4: v_cvt_u32_f32_e32 v27, v31
  5eb8: v_cvt_u32_f32_e32 v31, v33
  5ebc: v_cvt_u32_f32_e32 v29, v29
  5ec0: v_lshrrev_b32_e32 v30, 1, v30
  5ec4: v_lshrrev_b32_e32 v32, 1, v32
  5ec8: v_lshrrev_b32_e32 v27, 1, v27
  5ecc: v_lshrrev_b32_e32 v31, 1, v31
  5ed0: v_lshrrev_b32_e32 v28, 1, v28
  5ed4: v_lshrrev_b32_e32 v29, 1, v29
  5ed8: s_waitcnt lgkmcnt(0)
  5edc: image_load v33, [v27,v30], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5ee8: image_load v35, [v31,v32], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5ef4: image_load v36, [v29,v28], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5f00: image_load v37, [v27,v28], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5f0c: image_load v31, [v31,v32], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5f18: image_load v30, [v27,v30], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5f24: image_load v29, [v29,v28], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5f30: image_load v27, [v27,v28], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5f3c: image_load v21, [v22,v21], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5f48: s_waitcnt vmcnt(8)
  5f4c: v_rcp_f32_e64 v28, |v33|
  5f54: s_waitcnt vmcnt(7)
  5f58: v_rcp_f32_e64 v22, |v35|
  5f60: s_waitcnt vmcnt(4)
  5f64: v_cvt_f32_ubyte0_e32 v35, v31
  5f68: v_bfe_u32 v31, v31, 13, 1
  5f70: s_waitcnt vmcnt(1)
  5f74: v_bfe_u32 v38, v27, 13, 1
  5f7c: v_cvt_f32_ubyte0_e32 v27, v27
  5f80: v_rcp_f32_e64 v32, |v36|
  5f88: v_fma_f32 v28, -|v34|, v28, 1.0
  5f90: v_bfe_u32 v36, v30, 13, 1
  5f98: v_cvt_f32_ubyte0_e32 v31, v31
  5f9c: v_mul_legacy_f32_e32 v27, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  5fa4: v_rcp_f32_e64 v33, |v37|
  5fac: v_fma_f32 v22, -|v34|, v22, 1.0
  5fb4: v_cmp_gt_f32_e64 s[8:9], 0x3d99999a, |v28|           ; 0x3d99999a=0.075f
  5fc0: v_mul_legacy_f32_e32 v28, 0x3b808081, v35            ; 0x3b808081=0.003921569f
  5fc8: v_bfe_u32 v37, v29, 13, 1
  5fd0: v_cvt_f32_ubyte0_e32 v36, v36
  5fd4: v_cmp_gt_f32_e64 s[2:3], 0x3d99999a, |v22|           ; 0x3d99999a=0.075f
  5fe0: v_cvt_f32_ubyte0_e32 v22, v30
  5fe4: v_fma_f32 v30, -|v34|, v32, 1.0
  5fec: v_cndmask_b32_e64 v32, 0, 1.0, s[8:9]
  5ff4: v_cvt_f32_ubyte0_e32 v29, v29
  5ff8: v_cndmask_b32_e64 v35, 0, 1.0, s[2:3]
  6000: v_mul_legacy_f32_e32 v22, 0x3b808081, v22            ; 0x3b808081=0.003921569f
  6008: v_cmp_gt_f32_e64 s[2:3], 0x3d99999a, |v30|           ; 0x3d99999a=0.075f
  6014: v_fma_f32 v30, -|v34|, v33, 1.0
  601c: v_mul_legacy_f32_e32 v28, v28, v28
  6020: v_add_f32_e32 v33, v32, v35
  6024: v_add_f32_e32 v31, v36, v31
  6028: v_cndmask_b32_e64 v34, 0, 1.0, s[2:3]
  6030: v_cmp_gt_f32_e64 s[2:3], 0x3d99999a, |v30|           ; 0x3d99999a=0.075f
  603c: v_cvt_f32_ubyte0_e32 v36, v37
  6040: v_mul_legacy_f32_e32 v29, 0x3b808081, v29            ; 0x3b808081=0.003921569f
  6048: v_mul_legacy_f32_e32 v28, v28, v35
  604c: v_mul_legacy_f32_e32 v22, v22, v22
  6050: v_cndmask_b32_e64 v30, 0, 1.0, s[2:3]
  6058: v_add_f32_e32 v33, v33, v34
  605c: s_waitcnt vmcnt(0)
  6060: v_lshrrev_b32_e32 v35, 13, v21
  6064: v_cvt_f32_ubyte0_e32 v37, v38
  6068: v_add_f32_e32 v31, v31, v36
  606c: v_cvt_f32_ubyte0_e32 v21, v21
  6070: v_fmac_f32_e32 v28, v22, v32
  6074: v_add_f32_e32 v22, v33, v30
  6078: v_mul_legacy_f32_e32 v29, v29, v29
  607c: v_and_b32_e32 v32, 1, v35
  6080: v_add_f32_e32 v31, v31, v37
  6084: v_mul_legacy_f32_e32 v21, 0x3b808081, v21            ; 0x3b808081=0.003921569f
  608c: v_mul_legacy_f32_e32 v27, v27, v27
  6090: v_fmac_f32_e32 v28, v29, v34
  6094: v_rcp_f32_e32 v33, v22
  6098: v_cmp_eq_u32_e32 vcc, 1, v32
  609c: v_cmp_lt_f32_e64 s[2:3], 0, v31
  60a4: v_mul_legacy_f32_e32 v21, v21, v21
  60a8: v_fmac_f32_e32 v28, v27, v30
  60ac: s_or_b64 vcc, vcc, s[2:3]
  60b0: v_cmp_eq_f32_e64 s[2:3], 0, v22
  60b8: v_cndmask_b32_e64 v21, v21, 0, vcc
  60c0: v_mul_legacy_f32_e32 v27, v28, v33
  60c4: v_cndmask_b32_e64 v21, v27, v21, s[2:3]
  60cc: v_add_f32_e64 v22, v21, v26 clamp
  60d4: v_cndmask_b32_e32 v26, v22, v21, vcc
  60d8: s_branch 13                                          ; -> L_6110
L_60dc:
  60dc: v_mov_b32_e32 v21, v8
  60e0: s_branch 15                                          ; -> L_6120
L_60e4:
  60e4: s_waitcnt lgkmcnt(0)
  60e8: image_load v21, [v22,v21], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  60f4: s_waitcnt vmcnt(0)
  60f8: v_cvt_f32_ubyte0_e32 v21, v21
  60fc: v_mul_legacy_f32_e32 v21, 0x3b808081, v21            ; 0x3b808081=0.003921569f
  6104: v_fmac_f32_e64 v26, v21, v21 clamp
  610c: s_nop 0
L_6110:
  6110: v_mul_legacy_f32_e32 v22, v26, v8
  6114: v_mul_legacy_f32_e32 v21, v26, v8
  6118: v_mov_b32_e32 v8, v22
  611c: s_nop 0
L_6120:
  6120: v_cmp_lt_f32_e32 vcc, 0x38d1b717, v8                 ; 0x38d1b717=0.0001f
  6128: v_cmp_lt_f32_e64 s[2:3], 0x38d1b717, v21             ; 0x38d1b717=0.0001f
  6134: s_or_b64 s[2:3], vcc, s[2:3]
  6138: s_and_saveexec_b64 s[26:27], s[2:3]
  613c: s_cbranch_execz 0x6f9                                ; -> L_7d24
  6140: s_load_dwordx4 s[8:11], s[80:81], null
  6148: s_load_dwordx4 s[12:15], s[80:81], 0x120
  6150: v_lshrrev_b32_e32 v21, 3, v13
  6154: v_and_b32_e32 v22, 3, v13
  6158: v_mad_f32 v25, v25, -2.0, 1.0 clamp
  6160: v_mul_legacy_f32_e32 v26, v11, v2
  6164: v_and_b32_e32 v21, 1, v21
  6168: v_cmp_eq_u32_e32 vcc, 1, v22
  616c: v_cmp_eq_f32_e64 s[2:3], 0, v25
  6174: v_mul_legacy_f32_e32 v22, v10, v2
  6178: s_waitcnt lgkmcnt(0)
  617c: s_buffer_load_dwordx4 s[16:19], s[12:15], 96
  6184: s_buffer_load_dword s20, s[12:15], 0x128
  618c: s_buffer_load_dwordx4 s[12:15], s[8:11], 0x110
  6194: s_mov_b32 null, 0
  6198: v_cmp_eq_u32_e64 s[8:9], 1, v21
  61a0: v_mul_legacy_f32_e32 v21, v12, v2
  61a4: s_or_b64 s[10:11], vcc, s[8:9]
  61a8: s_and_b64 vcc, s[10:11], s[2:3]
  61ac: s_waitcnt lgkmcnt(0)
  61b0: v_fmac_f32_e32 v16, s19, v26
  61b4: v_fmac_f32_e32 v14, s19, v21
  61b8: v_fmac_f32_e32 v15, s19, v22
  61bc: s_cmp_lg_u32 s20, 0
  61c0: s_cselect_b64 s[28:29], exec, 0
  61c4: s_and_saveexec_b64 s[10:11], vcc
  61c8: s_cbranch_execz 7                                    ; -> L_61e8
  61cc: s_load_dwordx4 s[20:23], s[80:81], 0x120
  61d4: s_waitcnt lgkmcnt(0)
  61d8: s_buffer_load_dword s15, s[20:23], 0xb8
  61e0: s_waitcnt lgkmcnt(0)
  61e4: v_mov_b32_e32 v21, s15
L_61e8:
  61e8: s_andn2_b64 exec, s[10:11], exec
  61ec: s_cbranch_execz 8                                    ; -> L_6210
  61f0: s_load_dwordx4 s[20:23], s[80:81], 0x120
  61f8: s_waitcnt lgkmcnt(0)
  61fc: s_buffer_load_dword s15, s[20:23], 0x74
  6204: s_waitcnt lgkmcnt(0)
  6208: v_fma_f32 v21, s15, v25, s17
L_6210:
  6210: s_mov_b64 exec, s[10:11]
  6214: v_mov_b32_e32 v26, s16
  6218: v_mov_b32_e32 v27, s18
  621c: s_and_saveexec_b64 s[10:11], vcc
  6220: s_cbranch_execz 7                                    ; -> L_6240
  6224: s_load_dwordx4 s[16:19], s[80:81], 0x120
  622c: s_waitcnt lgkmcnt(0)
  6230: s_buffer_load_dword s15, s[16:19], 0x98
  6238: s_waitcnt lgkmcnt(0)
  623c: v_mov_b32_e32 v27, s15
L_6240:
  6240: s_andn2_b64 exec, s[10:11], exec
  6244: s_cbranch_execz 7                                    ; -> L_6264
  6248: s_load_dwordx4 s[16:19], s[80:81], 0x120
  6250: s_waitcnt lgkmcnt(0)
  6254: s_buffer_load_dword s15, s[16:19], 0x78
  625c: s_waitcnt lgkmcnt(0)
  6260: v_fmac_f32_e32 v27, s15, v25
L_6264:
  6264: s_mov_b64 exec, s[10:11]
  6268: s_load_dwordx4 s[16:19], s[80:81], 0x120
  6270: s_waitcnt lgkmcnt(0)
  6274: s_buffer_load_dwordx4 s[16:19], s[16:19], 0xf0
  627c: s_and_saveexec_b64 s[10:11], vcc
  6280: s_cbranch_execz 2                                    ; -> L_628c
  6284: s_waitcnt lgkmcnt(0)
  6288: v_mov_b32_e32 v22, s18
L_628c:
  628c: s_andn2_b64 exec, s[10:11], exec
  6290: s_cbranch_execz 3                                    ; -> L_62a0
  6294: s_waitcnt lgkmcnt(0)
  6298: v_fma_f32 v22, s17, v25, s16
L_62a0:
  62a0: s_mov_b64 exec, s[10:11]
  62a4: s_and_saveexec_b64 s[10:11], vcc
  62a8: s_cbranch_execz 8                                    ; -> L_62cc
  62ac: s_waitcnt lgkmcnt(0)
  62b0: s_load_dwordx4 s[16:19], s[80:81], 0x120
  62b8: s_waitcnt lgkmcnt(0)
  62bc: s_buffer_load_dword s15, s[16:19], 0xb4
  62c4: s_waitcnt lgkmcnt(0)
  62c8: v_mov_b32_e32 v28, s15
L_62cc:
  62cc: s_andn2_b64 exec, s[10:11], exec
  62d0: s_cbranch_execz 9                                    ; -> L_62f8
  62d4: s_waitcnt lgkmcnt(0)
  62d8: s_load_dwordx4 s[16:19], s[80:81], 0x120
  62e0: s_waitcnt lgkmcnt(0)
  62e4: s_buffer_load_dword s15, s[16:19], 0x70
  62ec: s_waitcnt lgkmcnt(0)
  62f0: v_fma_f32 v28, s15, v25, v26
L_62f8:
  62f8: s_mov_b64 exec, s[10:11]
  62fc: s_xor_b64 s[10:11], s[2:3], -1
  6300: s_and_saveexec_b64 s[10:11], s[10:11]
  6304: s_cbranch_execz 24                                   ; -> L_6368
  6308: s_load_dwordx4 s[20:23], s[80:81], 0x120
  6310: s_waitcnt lgkmcnt(0)
  6314: s_buffer_load_dwordx4 s[16:19], s[20:23], 0x100
  631c: s_buffer_load_dword s15, s[20:23], 0x110
  6324: s_waitcnt lgkmcnt(0)
  6328: v_sub_f32_e64 v26, s17, s16
  6330: v_subrev_f32_e32 v29, s16, v2
  6334: v_sub_f32_e32 v30, s18, v22
  6338: v_sub_f32_e32 v31, s19, v28
  633c: v_sub_f32_e32 v32, s15, v27
  6340: v_rcp_f32_e32 v26, v26
  6344: v_mul_legacy_f32_e64 v26, v29, v26 clamp
  634c: v_mul_legacy_f32_e32 v29, v26, v26
  6350: v_madak_f32 v26, -2.0, v26, 0x40400000               ; 0x40400000=3f
  6358: v_mul_legacy_f32_e32 v26, v29, v26
  635c: v_fmac_f32_e32 v27, v32, v26
  6360: v_fmac_f32_e32 v28, v31, v26
  6364: v_fmac_f32_e32 v22, v26, v30
L_6368:
  6368: s_mov_b64 exec, s[10:11]
  636c: v_mov_b32_e32 v26, 0x3f666666                        ; 0x3f666666=0.9f
  6374: s_xor_b64 s[8:9], s[8:9], -1
  6378: s_waitcnt lgkmcnt(0)
  637c: s_and_saveexec_b64 s[16:17], s[8:9]
  6380: s_cbranch_execz 7                                    ; -> L_63a0
  6384: s_load_dwordx4 s[8:11], s[80:81], 0x120
  638c: s_waitcnt lgkmcnt(0)
  6390: s_buffer_load_dword s8, s[8:11], 0x114
  6398: s_waitcnt lgkmcnt(0)
  639c: v_mov_b32_e32 v26, s8
L_63a0:
  63a0: s_mov_b64 exec, s[16:17]
  63a4: v_lshrrev_b32_e32 v13, 6, v13
  63a8: v_and_b32_e32 v13, 1, v13
  63ac: v_cmp_eq_u32_e64 s[8:9], 1, v13
  63b4: s_or_b64 s[8:9], s[8:9], vcc
  63b8: s_and_saveexec_b64 s[16:17], s[8:9]
  63bc: s_cbranch_execz 15                                   ; -> L_63fc
  63c0: v_mul_legacy_f32_e32 v13, v18, v12
  63c4: s_mov_b32 s8, 0x3ba3d70a                             ; 0x3ba3d70a=0.005f
  63cc: v_fma_f32 v17, 0x3ba3d70a, v24, s8                   ; 0x3ba3d70a=0.005f
  63d8: v_fmac_f32_e32 v13, v20, v11
  63dc: v_fmac_f32_e32 v13, v19, v10
  63e0: v_mul_legacy_f32_e32 v13, v13, v13
  63e4: v_fma_f32 v13, -v13, v13, 1.0 clamp
  63ec: v_mul_legacy_f32_e32 v13, v13, v17
  63f0: v_fmac_f32_e32 v16, v13, v20
  63f4: v_fmac_f32_e32 v14, v13, v18
  63f8: v_fmac_f32_e32 v15, v13, v19
L_63fc:
  63fc: s_andn2_b64 exec, s[16:17], exec
  6400: s_cbranch_execz 24                                   ; -> L_6464
  6404: v_and_b32_e32 v13, 0xc20, v17
  640c: v_cmp_ne_u32_e64 s[10:11], 5, v23
  6414: v_cmp_eq_u32_e64 s[8:9], 0, v13
  641c: s_and_b64 s[0:1], s[0:1], s[8:9]
  6420: s_and_b64 s[0:1], s[0:1], s[10:11]
  6424: s_and_saveexec_b64 s[0:1], s[0:1]
  6428: v_mul_legacy_f32_e32 v13, v18, v12
  642c: s_mov_b32 s8, 0x3ba3d70a                             ; 0x3ba3d70a=0.005f
  6434: v_fma_f32 v17, 0x3ba3d70a, v24, s8                   ; 0x3ba3d70a=0.005f
  6440: v_fmac_f32_e32 v13, v20, v11
  6444: v_fmac_f32_e32 v13, v19, v10
  6448: v_mul_legacy_f32_e32 v13, v13, v13
  644c: v_fma_f32 v13, -v13, v13, 1.0 clamp
  6454: v_mul_legacy_f32_e32 v13, v13, v17
  6458: v_fmac_f32_e32 v16, v13, v20
  645c: v_fmac_f32_e32 v14, v13, v18
  6460: v_fmac_f32_e32 v15, v13, v19
L_6464:
  6464: s_mov_b64 exec, s[16:17]
  6468: s_load_dwordx4 s[8:11], s[80:81], 0x120
  6470: v_mov_b32_e32 v13, 0x3ecccccd                        ; 0x3ecccccd=0.4f
  6478: v_cndmask_b32_e32 v13, 0x40200000, v13, vcc          ; 0x40200000=2.5f
  6480: v_max_f32_e32 v13, v2, v13
  6484: v_mul_legacy_f32_e32 v17, v13, v28
  6488: v_sqrt_f32_e32 v13, v27
  648c: s_waitcnt lgkmcnt(0)
  6490: s_buffer_load_dword s8, s[8:11], 0xfc
  6498: s_and_saveexec_b64 s[2:3], s[2:3]
  649c: s_cbranch_execz 7                                    ; -> L_64bc
  64a0: v_mov_b32_e32 v18, 0x3e4ccccd                        ; 0x3e4ccccd=0.2f
  64a8: v_cndmask_b32_e32 v18, 0x41000000, v18, vcc          ; 0x41000000=8f
  64b0: v_min_f32_e32 v19, v18, v17
  64b4: s_waitcnt lgkmcnt(0)
  64b8: v_mov_b32_e32 v18, s8
L_64bc:
  64bc: s_andn2_b64 exec, s[2:3], exec
  64c0: s_cbranch_execz 15                                   ; -> L_6500
  64c4: v_fma_f32 v18, 0x3f266666, v25, 1.0                  ; 0x3f266666=0.65f
  64d0: s_waitcnt lgkmcnt(0)
  64d4: s_and_b32 s0, s8, 0xffffffef
  64dc: v_mov_b32_e32 v19, s0
  64e0: v_cmp_gt_f32_e64 s[0:1], v25, v24
  64e8: v_fmaak_f32 v20, v17, v18, 0xc1000000                ; 0xc1000000=-8f
  64f0: v_cndmask_b32_e64 v18, s8, v19, s[0:1]
  64f8: v_fmaak_f32 v19, v20, v25, 0x41000000                ; 0x41000000=8f
L_6500:
  6500: s_mov_b64 exec, s[2:3]
  6504: v_mul_legacy_f32_e32 v20, s13, v12
  6508: v_mul_legacy_f32_e32 v12, s12, v19
  650c: v_mul_legacy_f32_e32 v17, s13, v19
  6510: v_mul_legacy_f32_e32 v19, s14, v19
  6514: s_waitcnt lgkmcnt(0)
  6518: s_xor_b64 s[8:9], vcc, -1
  651c: v_fmac_f32_e32 v20, s12, v11
  6520: v_add_nc_u32_e32 v11, -3, v23
  6524: v_fmac_f32_e32 v20, s14, v10
  6528: v_cmp_lt_u32_e64 s[0:1], 1, v11
  6530: v_mov_b32_e32 v11, 0x3c4ccccd                        ; 0x3c4ccccd=0.0125f
  6538: v_cmp_gt_f32_e64 s[2:3], 0x80000000, v20             ; 0x80000000=-0f
  6544: s_and_b64 s[0:1], s[0:1], s[8:9]
  6548: v_cndmask_b32_e64 v10, 0, 1.0, s[2:3]
  6550: s_and_saveexec_b64 s[8:9], s[0:1]
  6554: s_cbranch_execz 7                                    ; -> L_6574
  6558: s_load_dwordx4 s[0:3], s[80:81], 0x120
  6560: s_waitcnt lgkmcnt(0)
  6564: s_buffer_load_dword s0, s[0:3], 0x9c
  656c: s_waitcnt lgkmcnt(0)
  6570: v_mov_b32_e32 v11, s0
L_6574:
  6574: s_mov_b64 exec, s[8:9]
  6578: s_load_dwordx4 s[0:3], s[80:81], 0x100
  6580: s_load_dwordx4 s[8:11], s[80:81], 0x120
  6588: v_mov_b32_e32 v20, 0x3f933333                        ; 0x3f933333=1.15f
  6590: v_sub_f32_e32 v25, v16, v12
  6594: v_sub_f32_e32 v17, v14, v17
  6598: v_cndmask_b32_e64 v30, 1.0, 2.0, s[28:29]
  65a0: v_sub_f32_e32 v19, v15, v19
  65a4: v_cndmask_b32_e32 v12, 0x3fa00000, v20, vcc          ; 0x3fa00000=1.25f
  65ac: v_mov_b32_e32 v23, 0x40c00000                        ; 0x40c00000=6f
  65b4: v_lshrrev_b32_e32 v28, 2, v18
  65b8: v_lshrrev_b32_e32 v31, 9, v18
  65bc: v_cndmask_b32_e32 v23, 0x42000000, v23, vcc          ; 0x42000000=32f
  65c4: v_and_b32_e32 v31, 1, v31
  65c8: v_rcp_f32_e32 v23, v23
  65cc: s_waitcnt lgkmcnt(0)
  65d0: s_buffer_load_dwordx2 s[30:31], s[0:3], 0x168
  65d8: s_buffer_load_dwordx16 s[8:23], s[8:11], 0x1f0
  65e0: s_buffer_load_dwordx2 s[28:29], s[0:3], 0x178
  65e8: s_waitcnt lgkmcnt(0)
  65ec: v_mul_legacy_f32_e32 v33, s31, v16
  65f0: v_mul_legacy_f32_e32 v20, s11, v25
  65f4: v_mul_legacy_f32_e32 v27, s9, v25
  65f8: v_mul_legacy_f32_e32 v29, s8, v25
  65fc: s_buffer_load_dwordx2 s[8:9], s[0:3], 0x188
  6604: s_buffer_load_dwordx2 s[0:1], s[0:3], 0x198
  660c: v_fmac_f32_e32 v20, s15, v17
  6610: v_fmac_f32_e32 v27, s13, v17
  6614: v_fmac_f32_e32 v29, s12, v17
  6618: v_mul_legacy_f32_e32 v35, s10, v25
  661c: v_fmac_f32_e32 v33, s29, v14
  6620: v_fmac_f32_e32 v20, s19, v19
  6624: v_fmac_f32_e32 v27, s17, v19
  6628: v_fmac_f32_e32 v29, s16, v19
  662c: v_mul_legacy_f32_e32 v16, s30, v16
  6630: v_fmac_f32_e32 v35, s14, v17
  6634: v_add_f32_e32 v20, s23, v20
  6638: v_sub_f32_e64 v27, -s21, v27
  6640: v_add_f32_e32 v29, s20, v29
  6644: v_fmac_f32_e32 v16, s28, v14
  6648: v_fmac_f32_e32 v35, s18, v19
  664c: v_rcp_f32_e32 v32, v20
  6650: v_add_f32_e64 v34, v27, v20 div:2
  6658: v_add_f32_e64 v20, v29, v20 div:2
  6660: s_waitcnt lgkmcnt(0)
  6664: v_fmac_f32_e32 v33, s9, v15
  6668: v_fmac_f32_e32 v16, s8, v15
  666c: v_add_f32_e32 v15, s22, v35
  6670: v_add_f32_e32 v17, s1, v33
  6674: v_add_f32_e32 v33, s0, v16
  6678: v_fma_f32 v25, v34, v32, -v9
  6680: v_fma_f32 v14, v20, v32, -v7
  6688: v_mul_legacy_f32_e32 v29, v15, v32
  668c: v_rcp_f32_e32 v19, v17
  6690: v_and_b32_e32 v17, 1, v28
  6694: v_mul_legacy_f32_e32 v25, v25, v23
  6698: v_mul_legacy_f32_e32 v27, v14, v23
  669c: v_mov_b32_e32 v16, -1
  66a0: v_mul_legacy_f32_e32 v20, v20, v32
  66a4: v_cmp_eq_u32_e32 vcc, 1, v17
  66a8: v_mul_legacy_f32_e32 v14, s65, v25
  66ac: v_mul_legacy_f32_e32 v28, s64, v27
  66b0: s_mov_b64 s[0:1], exec
  66b4: v_fma_f32 v17, v19, -v33, v29
  66bc: v_cndmask_b32_e32 v15, v21, v22, vcc
  66c0: v_mul_legacy_f32_e32 v14, v14, v14
  66c4: v_mul_legacy_f32_e32 v22, v33, v19
  66c8: v_mul_legacy_f32_e32 v33, v25, v30
  66cc: v_mul_legacy_f32_e32 v19, v34, v32
  66d0: v_fmac_f32_e32 v14, v28, v28
  66d4: v_mul_legacy_f32_e32 v28, v17, v23
  66d8: v_cndmask_b32_e32 v17, v13, v26, vcc
  66dc: v_mul_legacy_f32_e32 v26, v27, v30
  66e0: v_rsq_f32_e32 v14, v14
  66e4: v_mul_legacy_f32_e32 v30, v28, v30
  66e8: v_fmac_f32_e32 v7, v26, v14
  66ec: v_fmac_f32_e32 v9, v33, v14
  66f0: v_fmac_f32_e32 v22, v30, v14
  66f4: v_mov_b32_e32 v14, 1.0
  66f8: v_cmpx_eq_u32_e32 1, v31
  66fc: v_sub_f32_e32 v14, v29, v22
  6700: v_sub_f32_e32 v16, v22, v14
  6704: v_max_f32_e64 v14, |v14|, v16
  670c: v_mov_b32_e32 v16, 0
  6710: s_mov_b64 exec, s[0:1]
  6714: s_load_dwordx4 s[0:3], s[4:5], 0x880
  671c: v_fma_f32 v29, v27, v24, v7
  6724: v_fma_f32 v30, v25, v24, v9
  672c: v_and_b32_e32 v31, 32, v18
  6730: v_fma_f32 v26, v28, v24, v22
  6738: s_waitcnt lgkmcnt(0)
  673c: s_buffer_load_dword s0, s[0:3], 0x218
  6744: s_mov_b32 s1, 0xc00000
  674c: s_brev_b32 s2, 40
  6750: s_mov_b32 s3, 0
  6754: s_waitcnt lgkmcnt(0)
  6758: s_lshl_b32 s0, s0, 5
  675c: s_load_dwordx8 s[8:15], s[6:7], s0
  6764: s_movk_i32 s0, 0x1b6
  6768: s_mov_b64 s[6:7], exec
  676c: s_waitcnt lgkmcnt(0)
  6770: image_sample_lz v29, [v29,v30], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  677c: s_waitcnt vmcnt(0)
  6780: v_cmp_gt_f32_e32 vcc, 0, v29
  6784: v_and_b32_e32 v30, 0x7fffffff, v29
  678c: v_cndmask_b32_e32 v29, v17, v13, vcc
  6790: v_cmpx_eq_u32_e32 0, v31
  6794: s_cbranch_execz 0x2c4                                ; -> L_72a8
  6798: s_mov_b64 s[2:3], exec
  679c: v_cmpx_eq_u32_e32 -1, v16
  67a0: s_cbranch_execz 16                                   ; -> L_67e4
  67a4: v_add_f32_e64 v19, s51, 1.0
  67ac: v_cndmask_b32_e32 v20, v21, v15, vcc
  67b0: s_mov_b64 s[16:17], exec
  67b4: v_sub_f32_e32 v31, v19, v30
  67b8: v_sub_f32_e32 v32, v19, v26
  67bc: v_mov_b32_e32 v19, 1.0
  67c0: v_mul_legacy_f32_e32 v20, v20, v31
  67c4: v_cmpx_lt_f32_e32 v32, v20
  67c8: v_cmp_lt_f32_e64 s[0:1], v30, v26
  67d0: v_cndmask_b32_e64 v19, -1.0, 0, s[0:1]
  67d8: v_fma_f32 v19, v19, v29, 1.0
  67e0: s_mov_b64 exec, s[16:17]
L_67e4:
  67e4: s_andn2_b64 exec, s[2:3], exec
  67e8: v_fmac_f32_e32 v26, v14, v23
  67ec: v_mul_legacy_f32_e32 v19, v14, v23
  67f0: v_sub_f32_e32 v20, v26, v30
  67f4: v_sub_f32_e32 v26, 1.0, v29
  67f8: v_cmp_lt_f32_e64 s[0:1], |v20|, v19
  6800: v_cndmask_b32_e64 v19, 1.0, v26, s[0:1]
  6808: s_mov_b64 exec, s[2:3]
  680c: v_add_f32_e32 v20, v7, v27
  6810: v_mul_legacy_f32_e32 v29, v27, v12
  6814: v_add_f32_e32 v26, v9, v25
  6818: v_mul_legacy_f32_e32 v30, v25, v12
  681c: s_movk_i32 s0, 0x1b6
  6820: s_mov_b32 s1, 0xc00000
  6828: v_fma_f32 v7, v29, v24, v20
  6830: s_brev_b32 s2, 40
  6834: v_fma_f32 v9, v30, v24, v26
  683c: s_mov_b32 s3, 0
  6840: v_add_f32_e32 v27, v22, v28
  6844: v_mul_legacy_f32_e32 v28, v28, v12
  6848: image_sample_lz v9, [v7,v9], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6854: v_mul_legacy_f32_e32 v7, v23, v12
  6858: s_mov_b64 s[2:3], exec
  685c: v_fma_f32 v23, v28, v24, v27
  6864: s_waitcnt vmcnt(0)
  6868: v_cmp_gt_f32_e64 s[0:1], 0, v9
  6870: v_and_b32_e32 v22, 0x7fffffff, v9
  6878: v_cndmask_b32_e64 v9, v17, v13, s[0:1]
  6880: v_cmpx_eq_u32_e32 -1, v16
  6884: s_cbranch_execz 17                                   ; -> L_68cc
  6888: v_add_f32_e64 v25, s51, 1.0
  6890: v_cndmask_b32_e64 v31, v21, v15, s[0:1]
  6898: s_mov_b64 s[16:17], exec
  689c: v_sub_f32_e32 v32, v25, v22
  68a0: v_sub_f32_e32 v25, v25, v23
  68a4: v_mul_legacy_f32_e32 v32, v31, v32
  68a8: v_mov_b32_e32 v31, 1.0
  68ac: v_cmpx_lt_f32_e32 v25, v32
  68b0: v_cmp_lt_f32_e64 s[0:1], v22, v23
  68b8: v_cndmask_b32_e64 v22, -1.0, 0, s[0:1]
  68c0: v_fma_f32 v31, v22, v9, 1.0
  68c8: s_mov_b64 exec, s[16:17]
L_68cc:
  68cc: s_andn2_b64 exec, s[2:3], exec
  68d0: v_fmac_f32_e32 v23, v14, v7
  68d4: v_mul_legacy_f32_e32 v25, v14, v7
  68d8: v_sub_f32_e32 v9, 1.0, v9
  68dc: v_sub_f32_e32 v22, v23, v22
  68e0: v_cmp_lt_f32_e64 s[0:1], |v22|, v25
  68e8: v_cndmask_b32_e64 v31, 1.0, v9, s[0:1]
  68f0: s_mov_b64 exec, s[2:3]
  68f4: v_add_f32_e32 v22, v26, v30
  68f8: v_mul_legacy_f32_e32 v26, v30, v12
  68fc: v_add_f32_e32 v9, v20, v29
  6900: v_mul_legacy_f32_e32 v25, v29, v12
  6904: s_movk_i32 s0, 0x1b6
  6908: s_mov_b32 s1, 0xc00000
  6910: v_fma_f32 v23, v26, v24, v22
  6918: s_brev_b32 s2, 40
  691c: v_fma_f32 v20, v25, v24, v9
  6924: s_mov_b32 s3, 0
  6928: image_sample_lz v29, [v20,v23], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6934: v_add_f32_e32 v23, v27, v28
  6938: v_mul_legacy_f32_e32 v27, v28, v12
  693c: v_mul_legacy_f32_e32 v20, v31, v19
  6940: v_mul_legacy_f32_e32 v28, v7, v12
  6944: s_mov_b64 s[2:3], exec
  6948: v_fma_f32 v19, v27, v24, v23
  6950: s_waitcnt vmcnt(0)
  6954: v_cmp_gt_f32_e64 s[0:1], 0, v29
  695c: v_and_b32_e32 v29, 0x7fffffff, v29
  6964: v_cndmask_b32_e64 v7, v17, v13, s[0:1]
  696c: v_cmpx_eq_u32_e32 -1, v16
  6970: s_cbranch_execz 17                                   ; -> L_69b8
  6974: v_add_f32_e64 v30, s51, 1.0
  697c: v_cndmask_b32_e64 v31, v21, v15, s[0:1]
  6984: s_mov_b64 s[16:17], exec
  6988: v_sub_f32_e32 v32, v30, v29
  698c: v_sub_f32_e32 v30, v30, v19
  6990: v_mul_legacy_f32_e32 v32, v31, v32
  6994: v_mov_b32_e32 v31, 1.0
  6998: v_cmpx_lt_f32_e32 v30, v32
  699c: v_cmp_lt_f32_e64 s[0:1], v29, v19
  69a4: v_cndmask_b32_e64 v19, -1.0, 0, s[0:1]
  69ac: v_fma_f32 v31, v19, v7, 1.0
  69b4: s_mov_b64 exec, s[16:17]
L_69b8:
  69b8: s_andn2_b64 exec, s[2:3], exec
  69bc: v_fmac_f32_e32 v19, v14, v28
  69c0: v_mul_legacy_f32_e32 v30, v14, v28
  69c4: v_sub_f32_e32 v7, 1.0, v7
  69c8: v_sub_f32_e32 v19, v19, v29
  69cc: v_cmp_lt_f32_e64 s[0:1], |v19|, v30
  69d4: v_cndmask_b32_e64 v31, 1.0, v7, s[0:1]
  69dc: s_mov_b64 exec, s[2:3]
  69e0: v_add_f32_e32 v29, v9, v25
  69e4: v_add_f32_e32 v30, v22, v26
  69e8: v_mul_legacy_f32_e32 v25, v25, v12
  69ec: v_mul_legacy_f32_e32 v26, v26, v12
  69f0: s_movk_i32 s0, 0x1b6
  69f4: s_mov_b32 s1, 0xc00000
  69fc: s_brev_b32 s2, 40
  6a00: v_fma_f32 v7, v25, v24, v29
  6a08: v_fma_f32 v9, v26, v24, v30
  6a10: s_mov_b32 s3, 0
  6a14: v_mul_legacy_f32_e32 v19, v27, v12
  6a18: image_sample_lz v22, [v7,v9], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6a24: v_add_f32_e32 v9, v23, v27
  6a28: v_mul_legacy_f32_e32 v7, v20, v31
  6a2c: v_mul_legacy_f32_e32 v20, v28, v12
  6a30: s_mov_b64 s[2:3], exec
  6a34: v_fma_f32 v23, v19, v24, v9
  6a3c: s_waitcnt vmcnt(0)
  6a40: v_cmp_gt_f32_e64 s[0:1], 0, v22
  6a48: v_and_b32_e32 v28, 0x7fffffff, v22
  6a50: v_cndmask_b32_e64 v22, v17, v13, s[0:1]
  6a58: v_cmpx_eq_u32_e32 -1, v16
  6a5c: s_cbranch_execz 17                                   ; -> L_6aa4
  6a60: v_add_f32_e64 v27, s51, 1.0
  6a68: v_cndmask_b32_e64 v31, v21, v15, s[0:1]
  6a70: s_mov_b64 s[16:17], exec
  6a74: v_sub_f32_e32 v32, v27, v28
  6a78: v_sub_f32_e32 v33, v27, v23
  6a7c: v_mov_b32_e32 v27, 1.0
  6a80: v_mul_legacy_f32_e32 v31, v31, v32
  6a84: v_cmpx_lt_f32_e32 v33, v31
  6a88: v_cmp_lt_f32_e64 s[0:1], v28, v23
  6a90: v_cndmask_b32_e64 v23, -1.0, 0, s[0:1]
  6a98: v_fma_f32 v27, v23, v22, 1.0
  6aa0: s_mov_b64 exec, s[16:17]
L_6aa4:
  6aa4: s_andn2_b64 exec, s[2:3], exec
  6aa8: v_fmac_f32_e32 v23, v14, v20
  6aac: v_mul_legacy_f32_e32 v27, v14, v20
  6ab0: v_sub_f32_e32 v22, 1.0, v22
  6ab4: v_sub_f32_e32 v23, v23, v28
  6ab8: v_cmp_lt_f32_e64 s[0:1], |v23|, v27
  6ac0: v_cndmask_b32_e64 v27, 1.0, v22, s[0:1]
  6ac8: s_mov_b64 exec, s[2:3]
  6acc: v_add_f32_e32 v22, v29, v25
  6ad0: v_add_f32_e32 v23, v30, v26
  6ad4: v_mul_legacy_f32_e32 v25, v25, v12
  6ad8: v_mul_legacy_f32_e32 v26, v26, v12
  6adc: s_movk_i32 s0, 0x1b6
  6ae0: s_mov_b32 s1, 0xc00000
  6ae8: s_brev_b32 s2, 40
  6aec: v_fma_f32 v28, v25, v24, v22
  6af4: v_fma_f32 v29, v26, v24, v23
  6afc: s_mov_b32 s3, 0
  6b00: v_and_b32_e32 v18, 16, v18
  6b04: v_add_f32_e32 v9, v9, v19
  6b08: v_mul_legacy_f32_e32 v7, v7, v27
  6b0c: image_sample_lz v28, [v28,v29], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6b18: v_cmp_eq_u32_e64 s[0:1], 0, v18
  6b20: v_mul_legacy_f32_e32 v18, v19, v12
  6b24: v_mul_legacy_f32_e32 v19, v20, v12
  6b28: s_waitcnt vmcnt(0)
  6b2c: v_cmp_gt_f32_e64 s[2:3], 0, v28
  6b34: v_and_b32_e32 v28, 0x7fffffff, v28
  6b3c: s_or_b64 s[16:17], s[0:1], s[2:3]
  6b40: v_cndmask_b32_e64 v29, 0, 1.0, s[16:17]
  6b48: s_mov_b64 s[16:17], exec
  6b4c: v_mul_legacy_f32_e32 v30, v29, v17
  6b50: v_fma_f32 v29, v18, v24, v9
  6b58: v_cndmask_b32_e64 v20, v30, v13, s[2:3]
  6b60: v_cmpx_eq_u32_e32 -1, v16
  6b64: s_cbranch_execz 17                                   ; -> L_6bac
  6b68: v_add_f32_e64 v27, s51, 1.0
  6b70: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  6b78: s_mov_b64 s[18:19], exec
  6b7c: v_sub_f32_e32 v31, v27, v28
  6b80: v_sub_f32_e32 v32, v27, v29
  6b84: v_mov_b32_e32 v27, 1.0
  6b88: v_mul_legacy_f32_e32 v30, v30, v31
  6b8c: v_cmpx_lt_f32_e32 v32, v30
  6b90: v_cmp_lt_f32_e64 s[2:3], v28, v29
  6b98: v_cndmask_b32_e64 v27, -1.0, 0, s[2:3]
  6ba0: v_fma_f32 v27, v20, v27, 1.0
  6ba8: s_mov_b64 exec, s[18:19]
L_6bac:
  6bac: s_andn2_b64 exec, s[16:17], exec
  6bb0: v_fmac_f32_e32 v29, v14, v19
  6bb4: v_mul_legacy_f32_e32 v27, v14, v19
  6bb8: v_sub_f32_e32 v20, 1.0, v20
  6bbc: v_sub_f32_e32 v28, v29, v28
  6bc0: v_cmp_lt_f32_e64 s[2:3], |v28|, v27
  6bc8: v_cndmask_b32_e64 v27, 1.0, v20, s[2:3]
  6bd0: s_mov_b64 exec, s[16:17]
  6bd4: v_add_f32_e32 v20, v22, v25
  6bd8: v_add_f32_e32 v22, v23, v26
  6bdc: v_mul_legacy_f32_e32 v23, v25, v12
  6be0: v_mul_legacy_f32_e32 v25, v26, v12
  6be4: s_movk_i32 s16, 0x1b6
  6be8: s_mov_b32 s17, 0xc00000
  6bf0: s_brev_b32 s18, 40
  6bf4: v_fma_f32 v26, v23, v24, v20
  6bfc: v_fma_f32 v28, v25, v24, v22
  6c04: s_mov_b32 s19, 0
  6c08: v_add_f32_e32 v9, v9, v18
  6c0c: v_mul_legacy_f32_e32 v18, v18, v12
  6c10: v_mul_legacy_f32_e32 v7, v7, v27
  6c14: image_sample_lz v26, [v26,v28], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6c20: v_mul_legacy_f32_e32 v19, v19, v12
  6c24: v_fma_f32 v27, v18, v24, v9
  6c2c: s_waitcnt vmcnt(0)
  6c30: v_cmp_gt_f32_e64 s[2:3], 0, v26
  6c38: v_and_b32_e32 v29, 0x7fffffff, v26
  6c40: s_or_b64 s[16:17], s[0:1], s[2:3]
  6c44: v_cndmask_b32_e64 v28, 0, 1.0, s[16:17]
  6c4c: s_mov_b64 s[16:17], exec
  6c50: v_mul_legacy_f32_e32 v28, v28, v17
  6c54: v_cndmask_b32_e64 v28, v28, v13, s[2:3]
  6c5c: v_cmpx_eq_u32_e32 -1, v16
  6c60: s_cbranch_execz 17                                   ; -> L_6ca8
  6c64: v_add_f32_e64 v26, s51, 1.0
  6c6c: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  6c74: s_mov_b64 s[18:19], exec
  6c78: v_sub_f32_e32 v31, v26, v29
  6c7c: v_sub_f32_e32 v32, v26, v27
  6c80: v_mov_b32_e32 v26, 1.0
  6c84: v_mul_legacy_f32_e32 v30, v30, v31
  6c88: v_cmpx_lt_f32_e32 v32, v30
  6c8c: v_cmp_lt_f32_e64 s[2:3], v29, v27
  6c94: v_cndmask_b32_e64 v26, -1.0, 0, s[2:3]
  6c9c: v_fma_f32 v26, v28, v26, 1.0
  6ca4: s_mov_b64 exec, s[18:19]
L_6ca8:
  6ca8: s_andn2_b64 exec, s[16:17], exec
  6cac: v_fmac_f32_e32 v27, v14, v19
  6cb0: v_mul_legacy_f32_e32 v26, v14, v19
  6cb4: v_sub_f32_e32 v28, 1.0, v28
  6cb8: v_sub_f32_e32 v27, v27, v29
  6cbc: v_cmp_lt_f32_e64 s[2:3], |v27|, v26
  6cc4: v_cndmask_b32_e64 v26, 1.0, v28, s[2:3]
  6ccc: s_mov_b64 exec, s[16:17]
  6cd0: v_add_f32_e32 v20, v20, v23
  6cd4: v_add_f32_e32 v22, v22, v25
  6cd8: v_mul_legacy_f32_e32 v23, v23, v12
  6cdc: v_mul_legacy_f32_e32 v25, v25, v12
  6ce0: s_movk_i32 s16, 0x1b6
  6ce4: s_mov_b32 s17, 0xc00000
  6cec: s_brev_b32 s18, 40
  6cf0: v_fma_f32 v27, v23, v24, v20
  6cf8: v_fma_f32 v28, v25, v24, v22
  6d00: s_mov_b32 s19, 0
  6d04: v_add_f32_e32 v9, v9, v18
  6d08: v_mul_legacy_f32_e32 v18, v18, v12
  6d0c: v_mul_legacy_f32_e32 v7, v7, v26
  6d10: image_sample_lz v27, [v27,v28], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6d1c: v_mul_legacy_f32_e32 v19, v19, v12
  6d20: s_waitcnt vmcnt(0)
  6d24: v_cmp_gt_f32_e64 s[2:3], 0, v27
  6d2c: v_and_b32_e32 v29, 0x7fffffff, v27
  6d34: s_or_b64 s[16:17], s[0:1], s[2:3]
  6d38: v_cndmask_b32_e64 v28, 0, 1.0, s[16:17]
  6d40: s_mov_b64 s[16:17], exec
  6d44: v_mul_legacy_f32_e32 v30, v28, v17
  6d48: v_fma_f32 v28, v18, v24, v9
  6d50: v_cndmask_b32_e64 v27, v30, v13, s[2:3]
  6d58: v_cmpx_eq_u32_e32 -1, v16
  6d5c: s_cbranch_execz 17                                   ; -> L_6da4
  6d60: v_add_f32_e64 v26, s51, 1.0
  6d68: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  6d70: s_mov_b64 s[18:19], exec
  6d74: v_sub_f32_e32 v31, v26, v29
  6d78: v_sub_f32_e32 v32, v26, v28
  6d7c: v_mov_b32_e32 v26, 1.0
  6d80: v_mul_legacy_f32_e32 v30, v30, v31
  6d84: v_cmpx_lt_f32_e32 v32, v30
  6d88: v_cmp_lt_f32_e64 s[2:3], v29, v28
  6d90: v_cndmask_b32_e64 v26, -1.0, 0, s[2:3]
  6d98: v_fma_f32 v26, v27, v26, 1.0
  6da0: s_mov_b64 exec, s[18:19]
L_6da4:
  6da4: s_andn2_b64 exec, s[16:17], exec
  6da8: v_fmac_f32_e32 v28, v14, v19
  6dac: v_mul_legacy_f32_e32 v26, v14, v19
  6db0: v_sub_f32_e32 v27, 1.0, v27
  6db4: v_sub_f32_e32 v28, v28, v29
  6db8: v_cmp_lt_f32_e64 s[2:3], |v28|, v26
  6dc0: v_cndmask_b32_e64 v26, 1.0, v27, s[2:3]
  6dc8: s_mov_b64 exec, s[16:17]
  6dcc: v_add_f32_e32 v20, v20, v23
  6dd0: v_add_f32_e32 v22, v22, v25
  6dd4: v_mul_legacy_f32_e32 v23, v23, v12
  6dd8: v_mul_legacy_f32_e32 v25, v25, v12
  6ddc: s_movk_i32 s16, 0x1b6
  6de0: s_mov_b32 s17, 0xc00000
  6de8: s_brev_b32 s18, 40
  6dec: v_fma_f32 v27, v23, v24, v20
  6df4: v_fma_f32 v28, v25, v24, v22
  6dfc: s_mov_b32 s19, 0
  6e00: v_add_f32_e32 v9, v9, v18
  6e04: v_mul_legacy_f32_e32 v18, v18, v12
  6e08: v_mul_legacy_f32_e32 v7, v7, v26
  6e0c: image_sample_lz v27, [v27,v28], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6e18: v_mul_legacy_f32_e32 v19, v19, v12
  6e1c: v_fma_f32 v29, v18, v24, v9
  6e24: s_waitcnt vmcnt(0)
  6e28: v_cmp_gt_f32_e64 s[2:3], 0, v27
  6e30: s_or_b64 s[16:17], s[0:1], s[2:3]
  6e34: v_cndmask_b32_e64 v28, 0, 1.0, s[16:17]
  6e3c: s_mov_b64 s[16:17], exec
  6e40: v_mul_legacy_f32_e32 v30, v28, v17
  6e44: v_and_b32_e32 v28, 0x7fffffff, v27
  6e4c: v_cndmask_b32_e64 v27, v30, v13, s[2:3]
  6e54: v_cmpx_eq_u32_e32 -1, v16
  6e58: s_cbranch_execz 17                                   ; -> L_6ea0
  6e5c: v_add_f32_e64 v26, s51, 1.0
  6e64: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  6e6c: s_mov_b64 s[18:19], exec
  6e70: v_sub_f32_e32 v31, v26, v28
  6e74: v_sub_f32_e32 v32, v26, v29
  6e78: v_mov_b32_e32 v26, 1.0
  6e7c: v_mul_legacy_f32_e32 v30, v30, v31
  6e80: v_cmpx_lt_f32_e32 v32, v30
  6e84: v_cmp_lt_f32_e64 s[2:3], v28, v29
  6e8c: v_cndmask_b32_e64 v26, -1.0, 0, s[2:3]
  6e94: v_fma_f32 v26, v27, v26, 1.0
  6e9c: s_mov_b64 exec, s[18:19]
L_6ea0:
  6ea0: s_andn2_b64 exec, s[16:17], exec
  6ea4: v_fmac_f32_e32 v29, v14, v19
  6ea8: v_mul_legacy_f32_e32 v26, v14, v19
  6eac: v_sub_f32_e32 v27, 1.0, v27
  6eb0: v_sub_f32_e32 v28, v29, v28
  6eb4: v_cmp_lt_f32_e64 s[2:3], |v28|, v26
  6ebc: v_cndmask_b32_e64 v26, 1.0, v27, s[2:3]
  6ec4: s_mov_b64 exec, s[16:17]
  6ec8: v_add_f32_e32 v20, v20, v23
  6ecc: v_add_f32_e32 v22, v22, v25
  6ed0: v_mul_legacy_f32_e32 v23, v23, v12
  6ed4: v_mul_legacy_f32_e32 v25, v25, v12
  6ed8: s_movk_i32 s16, 0x1b6
  6edc: s_mov_b32 s17, 0xc00000
  6ee4: s_brev_b32 s18, 40
  6ee8: v_fma_f32 v27, v23, v24, v20
  6ef0: v_fma_f32 v28, v25, v24, v22
  6ef8: s_mov_b32 s19, 0
  6efc: v_add_f32_e32 v9, v9, v18
  6f00: v_mul_legacy_f32_e32 v18, v18, v12
  6f04: v_mul_legacy_f32_e32 v7, v7, v26
  6f08: image_sample_lz v28, [v27,v28], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6f14: v_mul_legacy_f32_e32 v19, v19, v12
  6f18: s_waitcnt vmcnt(0)
  6f1c: v_cmp_gt_f32_e64 s[2:3], 0, v28
  6f24: v_and_b32_e32 v29, 0x7fffffff, v28
  6f2c: s_or_b64 s[16:17], s[0:1], s[2:3]
  6f30: v_cndmask_b32_e64 v27, 0, 1.0, s[16:17]
  6f38: s_mov_b64 s[16:17], exec
  6f3c: v_mul_legacy_f32_e32 v30, v27, v17
  6f40: v_fma_f32 v27, v18, v24, v9
  6f48: v_cndmask_b32_e64 v26, v30, v13, s[2:3]
  6f50: v_cmpx_eq_u32_e32 -1, v16
  6f54: s_cbranch_execz 17                                   ; -> L_6f9c
  6f58: v_add_f32_e64 v28, s51, 1.0
  6f60: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  6f68: s_mov_b64 s[18:19], exec
  6f6c: v_sub_f32_e32 v31, v28, v29
  6f70: v_sub_f32_e32 v32, v28, v27
  6f74: v_mov_b32_e32 v28, 1.0
  6f78: v_mul_legacy_f32_e32 v30, v30, v31
  6f7c: v_cmpx_lt_f32_e32 v32, v30
  6f80: v_cmp_lt_f32_e64 s[2:3], v29, v27
  6f88: v_cndmask_b32_e64 v27, -1.0, 0, s[2:3]
  6f90: v_fma_f32 v28, v26, v27, 1.0
  6f98: s_mov_b64 exec, s[18:19]
L_6f9c:
  6f9c: s_andn2_b64 exec, s[16:17], exec
  6fa0: v_fmac_f32_e32 v27, v14, v19
  6fa4: v_mul_legacy_f32_e32 v28, v14, v19
  6fa8: v_sub_f32_e32 v26, 1.0, v26
  6fac: v_sub_f32_e32 v27, v27, v29
  6fb0: v_cmp_lt_f32_e64 s[2:3], |v27|, v28
  6fb8: v_cndmask_b32_e64 v28, 1.0, v26, s[2:3]
  6fc0: s_mov_b64 exec, s[16:17]
  6fc4: v_add_f32_e32 v22, v22, v25
  6fc8: v_mul_legacy_f32_e32 v25, v25, v12
  6fcc: v_add_f32_e32 v20, v20, v23
  6fd0: v_mul_legacy_f32_e32 v26, v23, v12
  6fd4: s_movk_i32 s16, 0x1b6
  6fd8: s_mov_b32 s17, 0xc00000
  6fe0: v_fma_f32 v27, v25, v24, v22
  6fe8: s_brev_b32 s18, 40
  6fec: v_fma_f32 v23, v26, v24, v20
  6ff4: s_mov_b32 s19, 0
  6ff8: v_mul_legacy_f32_e32 v7, v7, v28
  6ffc: v_mul_legacy_f32_e32 v28, v19, v12
  7000: image_sample_lz v29, [v23,v27], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  700c: v_add_f32_e32 v23, v9, v18
  7010: v_mul_legacy_f32_e32 v27, v18, v12
  7014: v_fma_f32 v19, v27, v24, v23
  701c: s_waitcnt vmcnt(0)
  7020: v_cmp_gt_f32_e64 s[2:3], 0, v29
  7028: v_and_b32_e32 v18, 0x7fffffff, v29
  7030: s_or_b64 s[16:17], s[0:1], s[2:3]
  7034: v_cndmask_b32_e64 v30, 0, 1.0, s[16:17]
  703c: s_mov_b64 s[16:17], exec
  7040: v_mul_legacy_f32_e32 v9, v30, v17
  7044: v_cndmask_b32_e64 v9, v9, v13, s[2:3]
  704c: v_cmpx_eq_u32_e32 -1, v16
  7050: s_cbranch_execz 17                                   ; -> L_7098
  7054: v_add_f32_e64 v29, s51, 1.0
  705c: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  7064: s_mov_b64 s[18:19], exec
  7068: v_sub_f32_e32 v31, v29, v18
  706c: v_sub_f32_e32 v32, v29, v19
  7070: v_mov_b32_e32 v29, 1.0
  7074: v_mul_legacy_f32_e32 v30, v30, v31
  7078: v_cmpx_lt_f32_e32 v32, v30
  707c: v_cmp_lt_f32_e64 s[2:3], v18, v19
  7084: v_cndmask_b32_e64 v18, -1.0, 0, s[2:3]
  708c: v_fma_f32 v29, v9, v18, 1.0
  7094: s_mov_b64 exec, s[18:19]
L_7098:
  7098: s_andn2_b64 exec, s[16:17], exec
  709c: v_fmac_f32_e32 v19, v14, v28
  70a0: v_mul_legacy_f32_e32 v29, v14, v28
  70a4: v_sub_f32_e32 v9, 1.0, v9
  70a8: v_sub_f32_e32 v18, v19, v18
  70ac: v_cmp_lt_f32_e64 s[2:3], |v18|, v29
  70b4: v_cndmask_b32_e64 v29, 1.0, v9, s[2:3]
  70bc: s_mov_b64 exec, s[16:17]
  70c0: v_add_f32_e32 v18, v20, v26
  70c4: v_add_f32_e32 v9, v22, v25
  70c8: v_mul_legacy_f32_e32 v19, v25, v12
  70cc: v_mul_legacy_f32_e32 v20, v26, v12
  70d0: s_movk_i32 s16, 0x1b6
  70d4: s_mov_b32 s17, 0xc00000
  70dc: s_brev_b32 s18, 40
  70e0: v_fma_f32 v25, v19, v24, v9
  70e8: v_fma_f32 v22, v20, v24, v18
  70f0: s_mov_b32 s19, 0
  70f4: v_add_f32_e32 v23, v23, v27
  70f8: image_sample_lz v30, [v22,v25], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  7104: v_mul_legacy_f32_e32 v25, v27, v12
  7108: v_fma_f32 v26, v25, v24, v23
  7110: s_waitcnt vmcnt(0)
  7114: v_cmp_gt_f32_e64 s[2:3], 0, v30
  711c: s_or_b64 s[16:17], s[0:1], s[2:3]
  7120: v_cndmask_b32_e64 v22, 0, 1.0, s[16:17]
  7128: s_mov_b64 s[16:17], exec
  712c: v_mul_legacy_f32_e32 v27, v22, v17
  7130: v_mul_legacy_f32_e32 v22, v7, v29
  7134: v_mul_legacy_f32_e32 v7, v28, v12
  7138: v_and_b32_e32 v28, 0x7fffffff, v30
  7140: v_cndmask_b32_e64 v27, v27, v13, s[2:3]
  7148: v_cmpx_eq_u32_e32 -1, v16
  714c: s_cbranch_execz 17                                   ; -> L_7194
  7150: v_add_f32_e64 v29, s51, 1.0
  7158: v_cndmask_b32_e64 v30, v21, v15, s[2:3]
  7160: s_mov_b64 s[18:19], exec
  7164: v_sub_f32_e32 v31, v29, v28
  7168: v_sub_f32_e32 v32, v29, v26
  716c: v_mov_b32_e32 v29, 1.0
  7170: v_mul_legacy_f32_e32 v30, v30, v31
  7174: v_cmpx_lt_f32_e32 v32, v30
  7178: v_cmp_lt_f32_e64 s[2:3], v28, v26
  7180: v_cndmask_b32_e64 v26, -1.0, 0, s[2:3]
  7188: v_fma_f32 v29, v27, v26, 1.0
  7190: s_mov_b64 exec, s[18:19]
L_7194:
  7194: s_andn2_b64 exec, s[16:17], exec
  7198: v_fmac_f32_e32 v26, v14, v7
  719c: v_mul_legacy_f32_e32 v29, v14, v7
  71a0: v_sub_f32_e32 v27, 1.0, v27
  71a4: v_sub_f32_e32 v26, v26, v28
  71a8: v_cmp_lt_f32_e64 s[2:3], |v26|, v29
  71b0: v_cndmask_b32_e64 v29, 1.0, v27, s[2:3]
  71b8: s_mov_b64 exec, s[16:17]
  71bc: v_mul_legacy_f32_e32 v24, v12, v24
  71c0: s_movk_i32 s16, 0x1b6
  71c4: s_mov_b32 s17, 0xc00000
  71cc: s_brev_b32 s18, 40
  71d0: s_mov_b32 s19, 0
  71d4: v_fmac_f32_e32 v19, v24, v19
  71d8: v_fmac_f32_e32 v20, v24, v20
  71dc: v_fmac_f32_e32 v25, v24, v25
  71e0: v_mul_legacy_f32_e32 v22, v22, v29
  71e4: v_add_f32_e32 v19, v19, v9
  71e8: v_add_f32_e32 v18, v20, v18
  71ec: v_add_f32_e32 v9, v25, v23
  71f0: image_sample_lz v18, v[18:19], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  71f8: v_nop
  71fc: s_mov_b64 s[16:17], exec
  7200: s_waitcnt vmcnt(0)
  7204: v_cmp_gt_f32_e64 s[2:3], 0, v18
  720c: v_and_b32_e32 v18, 0x7fffffff, v18
  7214: s_or_b64 s[0:1], s[0:1], s[2:3]
  7218: v_cndmask_b32_e64 v19, 0, 1.0, s[0:1]
  7220: v_mul_legacy_f32_e32 v19, v19, v17
  7224: v_cndmask_b32_e64 v13, v19, v13, s[2:3]
  722c: v_cmpx_eq_u32_e32 -1, v16
  7230: s_cbranch_execz 17                                   ; -> L_7278
  7234: v_add_f32_e64 v7, s51, 1.0
  723c: v_cndmask_b32_e64 v15, v21, v15, s[2:3]
  7244: s_mov_b64 s[2:3], exec
  7248: v_sub_f32_e32 v16, v7, v18
  724c: v_sub_f32_e32 v17, v7, v9
  7250: v_mov_b32_e32 v7, 1.0
  7254: v_mul_legacy_f32_e32 v15, v15, v16
  7258: v_cmpx_lt_f32_e32 v17, v15
  725c: v_cmp_lt_f32_e64 s[0:1], v18, v9
  7264: v_cndmask_b32_e64 v7, -1.0, 0, s[0:1]
  726c: v_fma_f32 v7, v13, v7, 1.0
  7274: s_mov_b64 exec, s[2:3]
L_7278:
  7278: s_andn2_b64 exec, s[16:17], exec
  727c: v_mul_legacy_f32_e32 v7, v7, v12
  7280: v_sub_f32_e32 v12, 1.0, v13
  7284: v_fmac_f32_e32 v9, v14, v7
  7288: v_mul_legacy_f32_e32 v7, v14, v7
  728c: v_sub_f32_e32 v9, v9, v18
  7290: v_cmp_lt_f32_e64 s[0:1], |v9|, v7
  7298: v_cndmask_b32_e64 v7, 1.0, v12, s[0:1]
  72a0: s_mov_b64 exec, s[16:17]
  72a4: v_mul_legacy_f32_e32 v7, v22, v7
L_72a8:
  72a8: s_andn2_b64 exec, s[6:7], exec
  72ac: s_cbranch_execz 0x293                                ; -> L_7cfc
  72b0: s_mov_b64 s[0:1], exec
  72b4: v_cmpx_eq_u32_e32 -1, v16
  72b8: s_cbranch_execz 15                                   ; -> L_72f8
  72bc: v_add_f32_e64 v18, s51, 1.0
  72c4: v_cndmask_b32_e32 v31, v21, v15, vcc
  72c8: s_mov_b64 s[2:3], exec
  72cc: v_sub_f32_e32 v32, v18, v30
  72d0: v_sub_f32_e32 v33, v18, v26
  72d4: v_mov_b32_e32 v18, 1.0
  72d8: v_mul_legacy_f32_e32 v31, v31, v32
  72dc: v_cmpx_lt_f32_e32 v33, v31
  72e0: v_cmp_lt_f32_e32 vcc, v30, v26
  72e4: v_cndmask_b32_e64 v18, -1.0, 0, vcc
  72ec: v_fma_f32 v18, v18, v29, 1.0
  72f4: s_mov_b64 exec, s[2:3]
L_72f8:
  72f8: s_andn2_b64 exec, s[0:1], exec
  72fc: v_fmac_f32_e32 v26, v14, v23
  7300: v_mul_legacy_f32_e32 v18, v14, v23
  7304: v_sub_f32_e32 v29, 1.0, v29
  7308: v_sub_f32_e32 v26, v26, v30
  730c: v_cmp_lt_f32_e64 vcc, |v26|, v18
  7314: v_cndmask_b32_e32 v18, 1.0, v29, vcc
  7318: s_mov_b64 exec, s[0:1]
  731c: v_add_f32_e32 v26, v7, v27
  7320: v_mul_legacy_f32_e32 v27, v27, v12
  7324: v_add_f32_e32 v29, v9, v25
  7328: v_mul_legacy_f32_e32 v30, v25, v12
  732c: s_movk_i32 s0, 0x1b6
  7330: s_mov_b32 s1, 0xc00000
  7338: v_fma_f32 v7, v27, v24, v26
  7340: s_brev_b32 s2, 40
  7344: v_fma_f32 v9, v30, v24, v29
  734c: s_mov_b32 s3, 0
  7350: v_add_f32_e32 v25, v22, v28
  7354: v_mul_legacy_f32_e32 v31, v28, v12
  7358: image_sample_lz v9, [v7,v9], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  7364: v_mul_legacy_f32_e32 v7, v23, v12
  7368: s_mov_b64 s[0:1], exec
  736c: v_fma_f32 v22, v31, v24, v25
  7374: s_waitcnt vmcnt(0)
  7378: v_cmp_gt_f32_e32 vcc, 0, v9
  737c: v_and_b32_e32 v23, 0x7fffffff, v9
  7384: v_cndmask_b32_e32 v9, v17, v13, vcc
  7388: v_cmpx_eq_u32_e32 -1, v16
  738c: s_cbranch_execz 15                                   ; -> L_73cc
  7390: v_add_f32_e64 v28, s51, 1.0
  7398: v_cndmask_b32_e32 v32, v21, v15, vcc
  739c: s_mov_b64 s[2:3], exec
  73a0: v_sub_f32_e32 v33, v28, v23
  73a4: v_sub_f32_e32 v28, v28, v22
  73a8: v_mul_legacy_f32_e32 v33, v32, v33
  73ac: v_mov_b32_e32 v32, 1.0
  73b0: v_cmpx_lt_f32_e32 v28, v33
  73b4: v_cmp_lt_f32_e32 vcc, v23, v22
  73b8: v_cndmask_b32_e64 v22, -1.0, 0, vcc
  73c0: v_fma_f32 v32, v22, v9, 1.0
  73c8: s_mov_b64 exec, s[2:3]
L_73cc:
  73cc: s_andn2_b64 exec, s[0:1], exec
  73d0: v_fmac_f32_e32 v22, v14, v7
  73d4: v_mul_legacy_f32_e32 v28, v14, v7
  73d8: v_sub_f32_e32 v9, 1.0, v9
  73dc: v_sub_f32_e32 v22, v22, v23
  73e0: v_cmp_lt_f32_e64 vcc, |v22|, v28
  73e8: v_cndmask_b32_e32 v32, 1.0, v9, vcc
  73ec: s_mov_b64 exec, s[0:1]
  73f0: v_add_f32_e32 v9, v26, v27
  73f4: v_add_f32_e32 v22, v29, v30
  73f8: v_mul_legacy_f32_e32 v26, v27, v12
  73fc: v_mul_legacy_f32_e32 v28, v30, v12
  7400: s_movk_i32 s0, 0x1b6
  7404: s_mov_b32 s1, 0xc00000
  740c: s_brev_b32 s2, 40
  7410: v_fma_f32 v23, v26, v24, v9
  7418: v_fma_f32 v27, v28, v24, v22
  7420: s_mov_b32 s3, 0
  7424: v_mul_legacy_f32_e32 v29, v31, v12
  7428: v_mul_legacy_f32_e32 v30, v7, v12
  742c: image_sample_lz v27, [v23,v27], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  7438: v_add_f32_e32 v23, v25, v31
  743c: v_mul_legacy_f32_e32 v25, v32, v18
  7440: s_mov_b64 s[0:1], exec
  7444: v_fma_f32 v7, v29, v24, v23
  744c: s_waitcnt vmcnt(0)
  7450: v_cmp_gt_f32_e32 vcc, 0, v27
  7454: v_and_b32_e32 v27, 0x7fffffff, v27
  745c: v_cndmask_b32_e32 v18, v17, v13, vcc
  7460: v_cmpx_eq_u32_e32 -1, v16
  7464: s_cbranch_execz 15                                   ; -> L_74a4
  7468: v_add_f32_e64 v31, s51, 1.0
  7470: v_cndmask_b32_e32 v32, v21, v15, vcc
  7474: s_mov_b64 s[2:3], exec
  7478: v_sub_f32_e32 v33, v31, v27
  747c: v_sub_f32_e32 v34, v31, v7
  7480: v_mov_b32_e32 v31, 1.0
  7484: v_mul_legacy_f32_e32 v32, v32, v33
  7488: v_cmpx_lt_f32_e32 v34, v32
  748c: v_cmp_lt_f32_e32 vcc, v27, v7
  7490: v_cndmask_b32_e64 v7, -1.0, 0, vcc
  7498: v_fma_f32 v31, v7, v18, 1.0
  74a0: s_mov_b64 exec, s[2:3]
L_74a4:
  74a4: s_andn2_b64 exec, s[0:1], exec
  74a8: v_fmac_f32_e32 v7, v14, v30
  74ac: v_mul_legacy_f32_e32 v31, v14, v30
  74b0: v_sub_f32_e32 v18, 1.0, v18
  74b4: v_sub_f32_e32 v7, v7, v27
  74b8: v_cmp_lt_f32_e64 vcc, |v7|, v31
  74c0: v_cndmask_b32_e32 v31, 1.0, v18, vcc
  74c4: s_mov_b64 exec, s[0:1]
  74c8: v_add_f32_e32 v7, v9, v26
  74cc: v_add_f32_e32 v27, v22, v28
  74d0: v_mul_legacy_f32_e32 v9, v26, v12
  74d4: v_mul_legacy_f32_e32 v18, v28, v12
  74d8: s_movk_i32 s0, 0x1b6
  74dc: s_mov_b32 s1, 0xc00000
  74e4: s_brev_b32 s2, 40
  74e8: v_fma_f32 v22, v9, v24, v7
  74f0: v_fma_f32 v26, v18, v24, v27
  74f8: s_mov_b32 s3, 0
  74fc: v_mul_legacy_f32_e32 v28, v25, v31
  7500: v_mul_legacy_f32_e32 v25, v30, v12
  7504: image_sample_lz v26, [v22,v26], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  7510: v_add_f32_e32 v22, v23, v29
  7514: v_mul_legacy_f32_e32 v23, v29, v12
  7518: s_mov_b64 s[0:1], exec
  751c: v_fma_f32 v30, v23, v24, v22
  7524: s_waitcnt vmcnt(0)
  7528: v_cmp_gt_f32_e32 vcc, 0, v26
  752c: v_and_b32_e32 v31, 0x7fffffff, v26
  7534: v_cndmask_b32_e32 v26, v17, v13, vcc
  7538: v_cmpx_eq_u32_e32 -1, v16
  753c: s_cbranch_execz 15                                   ; -> L_757c
  7540: v_add_f32_e64 v29, s51, 1.0
  7548: v_cndmask_b32_e32 v32, v21, v15, vcc
  754c: s_mov_b64 s[2:3], exec
  7550: v_sub_f32_e32 v33, v29, v31
  7554: v_sub_f32_e32 v34, v29, v30
  7558: v_mov_b32_e32 v29, 1.0
  755c: v_mul_legacy_f32_e32 v32, v32, v33
  7560: v_cmpx_lt_f32_e32 v34, v32
  7564: v_cmp_lt_f32_e32 vcc, v31, v30
  7568: v_cndmask_b32_e64 v29, -1.0, 0, vcc
  7570: v_fma_f32 v29, v29, v26, 1.0
  7578: s_mov_b64 exec, s[2:3]
L_757c:
  757c: s_andn2_b64 exec, s[0:1], exec
  7580: v_fmac_f32_e32 v30, v14, v25
  7584: v_mul_legacy_f32_e32 v29, v14, v25
  7588: v_sub_f32_e32 v26, 1.0, v26
  758c: v_sub_f32_e32 v30, v30, v31
  7590: v_cmp_lt_f32_e64 vcc, |v30|, v29
  7598: v_cndmask_b32_e32 v29, 1.0, v26, vcc
  759c: s_mov_b64 exec, s[0:1]
  75a0: s_load_dwordx8 s[40:47], s[4:5], 0x540
  75a8: v_add_f32_e32 v26, v7, v9
  75ac: v_add_f32_e32 v27, v27, v18
  75b0: s_movk_i32 s0, 0x1b6
  75b4: s_mov_b32 s1, 0xc00000
  75bc: s_brev_b32 s2, 40
  75c0: v_sub_f32_e32 v7, v20, v26
  75c4: v_sub_f32_e32 v19, v19, v27
  75c8: s_mov_b32 s3, 0
  75cc: v_fma_f32 v20, v7, v24, v26
  75d4: v_fma_f32 v19, v19, v24, v27
  75dc: s_waitcnt lgkmcnt(0)
  75e0: image_sample_lz v7, [v20,v19], s[40:47], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  75ec: s_waitcnt vmcnt(0)
  75f0: v_cmp_gt_f32_e32 vcc, 0, v7
  75f4: v_mul_legacy_f32_e32 v7, v28, v29
  75f8: s_bcnt1_i32_b64 s16, vcc
  75fc: s_cbranch_scc0 0x1bf                                 ; -> L_7cfc
  7600: v_mul_f32_e32 v29, v12, v9
  7604: v_mul_f32_e32 v28, v12, v18
  7608: v_add_f32_e32 v20, v22, v23
  760c: v_mul_f32_e32 v22, v12, v23
  7610: v_mul_f32_e32 v9, v12, v25
  7614: v_fma_f32 v18, v29, v24, v26
  761c: v_fma_f32 v19, v28, v24, v27
  7624: image_sample_lz v19, v[18:19], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  762c: v_nop
  7630: s_mov_b64 s[0:1], exec
  7634: s_waitcnt vmcnt(0)
  7638: v_cmp_gt_f32_e32 vcc, 0, v19
  763c: v_and_b32_e32 v23, 0x7fffffff, v19
  7644: v_cndmask_b32_e64 v18, 0, 1.0, vcc
  764c: v_mul_legacy_f32_e32 v30, v18, v17
  7650: v_fma_f32 v18, v22, v24, v20
  7658: v_cndmask_b32_e32 v19, v30, v13, vcc
  765c: v_cmpx_eq_u32_e32 -1, v16
  7660: s_cbranch_execz 15                                   ; -> L_76a0
  7664: v_add_f32_e64 v25, s51, 1.0
  766c: v_cndmask_b32_e32 v30, v21, v15, vcc
  7670: s_mov_b64 s[2:3], exec
  7674: v_sub_f32_e32 v31, v25, v23
  7678: v_sub_f32_e32 v25, v25, v18
  767c: v_mul_legacy_f32_e32 v31, v30, v31
  7680: v_mov_b32_e32 v30, 1.0
  7684: v_cmpx_lt_f32_e32 v25, v31
  7688: v_cmp_lt_f32_e32 vcc, v23, v18
  768c: v_cndmask_b32_e64 v18, -1.0, 0, vcc
  7694: v_fma_f32 v30, v19, v18, 1.0
  769c: s_mov_b64 exec, s[2:3]
L_76a0:
  76a0: s_andn2_b64 exec, s[0:1], exec
  76a4: v_fmac_f32_e32 v18, v9, v14
  76a8: v_mul_legacy_f32_e32 v25, v9, v14
  76ac: v_sub_f32_e32 v19, 1.0, v19
  76b0: v_sub_f32_e32 v18, v18, v23
  76b4: v_cmp_lt_f32_e64 vcc, |v18|, v25
  76bc: v_cndmask_b32_e32 v30, 1.0, v19, vcc
  76c0: s_mov_b64 exec, s[0:1]
  76c4: v_add_f32_e32 v18, v26, v29
  76c8: v_mul_f32_e32 v25, v12, v29
  76cc: v_add_f32_e32 v19, v27, v28
  76d0: v_mul_f32_e32 v23, v12, v28
  76d4: s_movk_i32 s0, 0x1b6
  76d8: s_mov_b32 s1, 0xc00000
  76e0: v_fma_f32 v26, v25, v24, v18
  76e8: s_brev_b32 s2, 40
  76ec: v_fma_f32 v27, v23, v24, v19
  76f4: s_mov_b32 s3, 0
  76f8: v_add_f32_e32 v20, v20, v22
  76fc: v_mul_f32_e32 v22, v12, v22
  7700: v_mul_legacy_f32_e32 v7, v30, v7
  7704: image_sample_lz v26, [v26,v27], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  7710: v_mul_f32_e32 v9, v12, v9
  7714: s_mov_b64 s[0:1], exec
  7718: v_fma_f32 v29, v22, v24, v20
  7720: s_waitcnt vmcnt(0)
  7724: v_cmp_gt_f32_e32 vcc, 0, v26
  7728: v_and_b32_e32 v28, 0x7fffffff, v26
  7730: v_cndmask_b32_e64 v27, 0, 1.0, vcc
  7738: v_mul_legacy_f32_e32 v27, v27, v17
  773c: v_cndmask_b32_e32 v27, v27, v13, vcc
  7740: v_cmpx_eq_u32_e32 -1, v16
  7744: s_cbranch_execz 15                                   ; -> L_7784
  7748: v_add_f32_e64 v26, s51, 1.0
  7750: v_cndmask_b32_e32 v30, v21, v15, vcc
  7754: s_mov_b64 s[2:3], exec
  7758: v_sub_f32_e32 v31, v26, v28
  775c: v_sub_f32_e32 v32, v26, v29
  7760: v_mov_b32_e32 v26, 1.0
  7764: v_mul_legacy_f32_e32 v30, v30, v31
  7768: v_cmpx_lt_f32_e32 v32, v30
  776c: v_cmp_lt_f32_e32 vcc, v28, v29
  7770: v_cndmask_b32_e64 v26, -1.0, 0, vcc
  7778: v_fma_f32 v26, v27, v26, 1.0
  7780: s_mov_b64 exec, s[2:3]
L_7784:
  7784: s_andn2_b64 exec, s[0:1], exec
  7788: v_fmac_f32_e32 v29, v9, v14
  778c: v_mul_legacy_f32_e32 v26, v9, v14
  7790: v_sub_f32_e32 v27, 1.0, v27
  7794: v_sub_f32_e32 v28, v29, v28
  7798: v_cmp_lt_f32_e64 vcc, |v28|, v26
  77a0: v_cndmask_b32_e32 v26, 1.0, v27, vcc
  77a4: s_mov_b64 exec, s[0:1]
  77a8: v_add_f32_e32 v18, v18, v25
  77ac: v_add_f32_e32 v19, v19, v23
  77b0: v_mul_f32_e32 v25, v12, v25
  77b4: v_mul_f32_e32 v23, v12, v23
  77b8: s_movk_i32 s0, 0x1b6
  77bc: s_mov_b32 s1, 0xc00000
  77c4: s_brev_b32 s2, 40
  77c8: v_fma_f32 v27, v25, v24, v18
  77d0: v_fma_f32 v28, v23, v24, v19
  77d8: s_mov_b32 s3, 0
  77dc: v_add_f32_e32 v20, v20, v22
  77e0: v_mul_f32_e32 v22, v12, v22
  77e4: v_mul_legacy_f32_e32 v7, v26, v7
  77e8: image_sample_lz v27, [v27,v28], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  77f4: v_mul_f32_e32 v9, v12, v9
  77f8: s_mov_b64 s[0:1], exec
  77fc: s_waitcnt vmcnt(0)
  7800: v_cmp_gt_f32_e32 vcc, 0, v27
  7804: v_and_b32_e32 v29, 0x7fffffff, v27
  780c: v_cndmask_b32_e64 v28, 0, 1.0, vcc
  7814: v_mul_legacy_f32_e32 v30, v28, v17
  7818: v_fma_f32 v28, v22, v24, v20
  7820: v_cndmask_b32_e32 v27, v30, v13, vcc
  7824: v_cmpx_eq_u32_e32 -1, v16
  7828: s_cbranch_execz 15                                   ; -> L_7868
  782c: v_add_f32_e64 v26, s51, 1.0
  7834: v_cndmask_b32_e32 v30, v21, v15, vcc
  7838: s_mov_b64 s[2:3], exec
  783c: v_sub_f32_e32 v31, v26, v29
  7840: v_sub_f32_e32 v32, v26, v28
  7844: v_mov_b32_e32 v26, 1.0
  7848: v_mul_legacy_f32_e32 v30, v30, v31
  784c: v_cmpx_lt_f32_e32 v32, v30
  7850: v_cmp_lt_f32_e32 vcc, v29, v28
  7854: v_cndmask_b32_e64 v26, -1.0, 0, vcc
  785c: v_fma_f32 v26, v27, v26, 1.0
  7864: s_mov_b64 exec, s[2:3]
L_7868:
  7868: s_andn2_b64 exec, s[0:1], exec
  786c: v_fmac_f32_e32 v28, v9, v14
  7870: v_mul_legacy_f32_e32 v26, v9, v14
  7874: v_sub_f32_e32 v27, 1.0, v27
  7878: v_sub_f32_e32 v28, v28, v29
  787c: v_cmp_lt_f32_e64 vcc, |v28|, v26
  7884: v_cndmask_b32_e32 v26, 1.0, v27, vcc
  7888: s_mov_b64 exec, s[0:1]
  788c: v_add_f32_e32 v18, v18, v25
  7890: v_add_f32_e32 v19, v19, v23
  7894: v_mul_f32_e32 v25, v12, v25
  7898: v_mul_f32_e32 v23, v12, v23
  789c: s_movk_i32 s0, 0x1b6
  78a0: s_mov_b32 s1, 0xc00000
  78a8: s_brev_b32 s2, 40
  78ac: v_fma_f32 v27, v25, v24, v18
  78b4: v_fma_f32 v28, v23, v24, v19
  78bc: s_mov_b32 s3, 0
  78c0: v_add_f32_e32 v20, v20, v22
  78c4: v_mul_f32_e32 v22, v12, v22
  78c8: v_mul_legacy_f32_e32 v7, v26, v7
  78cc: image_sample_lz v28, [v27,v28], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  78d8: v_mul_f32_e32 v9, v12, v9
  78dc: s_mov_b64 s[0:1], exec
  78e0: s_waitcnt vmcnt(0)
  78e4: v_cmp_gt_f32_e32 vcc, 0, v28
  78e8: v_and_b32_e32 v29, 0x7fffffff, v28
  78f0: v_cndmask_b32_e64 v27, 0, 1.0, vcc
  78f8: v_mul_legacy_f32_e32 v30, v27, v17
  78fc: v_fma_f32 v27, v22, v24, v20
  7904: v_cndmask_b32_e32 v28, v30, v13, vcc
  7908: v_cmpx_eq_u32_e32 -1, v16
  790c: s_cbranch_execz 15                                   ; -> L_794c
  7910: v_add_f32_e64 v26, s51, 1.0
  7918: v_cndmask_b32_e32 v30, v21, v15, vcc
  791c: s_mov_b64 s[2:3], exec
  7920: v_sub_f32_e32 v31, v26, v29
  7924: v_sub_f32_e32 v32, v26, v27
  7928: v_mov_b32_e32 v26, 1.0
  792c: v_mul_legacy_f32_e32 v30, v30, v31
  7930: v_cmpx_lt_f32_e32 v32, v30
  7934: v_cmp_lt_f32_e32 vcc, v29, v27
  7938: v_cndmask_b32_e64 v26, -1.0, 0, vcc
  7940: v_fma_f32 v26, v28, v26, 1.0
  7948: s_mov_b64 exec, s[2:3]
L_794c:
  794c: s_andn2_b64 exec, s[0:1], exec
  7950: v_fmac_f32_e32 v27, v9, v14
  7954: v_mul_legacy_f32_e32 v26, v9, v14
  7958: v_sub_f32_e32 v28, 1.0, v28
  795c: v_sub_f32_e32 v27, v27, v29
  7960: v_cmp_lt_f32_e64 vcc, |v27|, v26
  7968: v_cndmask_b32_e32 v26, 1.0, v28, vcc
  796c: s_mov_b64 exec, s[0:1]
  7970: v_add_f32_e32 v18, v18, v25
  7974: v_add_f32_e32 v19, v19, v23
  7978: v_mul_f32_e32 v25, v12, v25
  797c: v_mul_f32_e32 v23, v12, v23
  7980: s_movk_i32 s0, 0x1b6
  7984: s_mov_b32 s1, 0xc00000
  798c: s_brev_b32 s2, 40
  7990: v_fma_f32 v27, v25, v24, v18
  7998: v_fma_f32 v28, v23, v24, v19
  79a0: s_mov_b32 s3, 0
  79a4: v_add_f32_e32 v20, v20, v22
  79a8: v_mul_f32_e32 v22, v12, v22
  79ac: v_mul_legacy_f32_e32 v7, v26, v7
  79b0: image_sample_lz v27, [v27,v28], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  79bc: v_mul_f32_e32 v9, v12, v9
  79c0: s_mov_b64 s[0:1], exec
  79c4: s_waitcnt vmcnt(0)
  79c8: v_cmp_gt_f32_e32 vcc, 0, v27
  79cc: v_and_b32_e32 v29, 0x7fffffff, v27
  79d4: v_cndmask_b32_e64 v28, 0, 1.0, vcc
  79dc: v_mul_legacy_f32_e32 v30, v28, v17
  79e0: v_fma_f32 v28, v22, v24, v20
  79e8: v_cndmask_b32_e32 v27, v30, v13, vcc
  79ec: v_cmpx_eq_u32_e32 -1, v16
  79f0: s_cbranch_execz 15                                   ; -> L_7a30
  79f4: v_add_f32_e64 v26, s51, 1.0
  79fc: v_cndmask_b32_e32 v30, v21, v15, vcc
  7a00: s_mov_b64 s[2:3], exec
  7a04: v_sub_f32_e32 v31, v26, v29
  7a08: v_sub_f32_e32 v32, v26, v28
  7a0c: v_mov_b32_e32 v26, 1.0
  7a10: v_mul_legacy_f32_e32 v30, v30, v31
  7a14: v_cmpx_lt_f32_e32 v32, v30
  7a18: v_cmp_lt_f32_e32 vcc, v29, v28
  7a1c: v_cndmask_b32_e64 v26, -1.0, 0, vcc
  7a24: v_fma_f32 v26, v27, v26, 1.0
  7a2c: s_mov_b64 exec, s[2:3]
L_7a30:
  7a30: s_andn2_b64 exec, s[0:1], exec
  7a34: v_fmac_f32_e32 v28, v9, v14
  7a38: v_mul_legacy_f32_e32 v26, v9, v14
  7a3c: v_sub_f32_e32 v27, 1.0, v27
  7a40: v_sub_f32_e32 v28, v28, v29
  7a44: v_cmp_lt_f32_e64 vcc, |v28|, v26
  7a4c: v_cndmask_b32_e32 v26, 1.0, v27, vcc
  7a50: s_mov_b64 exec, s[0:1]
  7a54: v_add_f32_e32 v18, v18, v25
  7a58: v_add_f32_e32 v19, v19, v23
  7a5c: v_mul_f32_e32 v25, v12, v25
  7a60: v_mul_f32_e32 v23, v12, v23
  7a64: s_movk_i32 s0, 0x1b6
  7a68: s_mov_b32 s1, 0xc00000
  7a70: s_brev_b32 s2, 40
  7a74: v_fma_f32 v27, v25, v24, v18
  7a7c: v_fma_f32 v28, v23, v24, v19
  7a84: s_mov_b32 s3, 0
  7a88: v_add_f32_e32 v20, v20, v22
  7a8c: v_mul_f32_e32 v22, v12, v22
  7a90: v_mul_legacy_f32_e32 v7, v26, v7
  7a94: image_sample_lz v27, [v27,v28], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  7aa0: v_mul_f32_e32 v9, v12, v9
  7aa4: s_mov_b64 s[0:1], exec
  7aa8: v_fma_f32 v29, v22, v24, v20
  7ab0: s_waitcnt vmcnt(0)
  7ab4: v_cmp_gt_f32_e32 vcc, 0, v27
  7ab8: v_cndmask_b32_e64 v28, 0, 1.0, vcc
  7ac0: v_mul_legacy_f32_e32 v30, v28, v17
  7ac4: v_and_b32_e32 v28, 0x7fffffff, v27
  7acc: v_cndmask_b32_e32 v26, v30, v13, vcc
  7ad0: v_cmpx_eq_u32_e32 -1, v16
  7ad4: s_cbranch_execz 15                                   ; -> L_7b14
  7ad8: v_add_f32_e64 v27, s51, 1.0
  7ae0: v_cndmask_b32_e32 v30, v21, v15, vcc
  7ae4: s_mov_b64 s[2:3], exec
  7ae8: v_sub_f32_e32 v31, v27, v28
  7aec: v_sub_f32_e32 v32, v27, v29
  7af0: v_mov_b32_e32 v27, 1.0
  7af4: v_mul_legacy_f32_e32 v30, v30, v31
  7af8: v_cmpx_lt_f32_e32 v32, v30
  7afc: v_cmp_lt_f32_e32 vcc, v28, v29
  7b00: v_cndmask_b32_e64 v27, -1.0, 0, vcc
  7b08: v_fma_f32 v27, v26, v27, 1.0
  7b10: s_mov_b64 exec, s[2:3]
L_7b14:
  7b14: s_andn2_b64 exec, s[0:1], exec
  7b18: v_fmac_f32_e32 v29, v9, v14
  7b1c: v_mul_legacy_f32_e32 v27, v9, v14
  7b20: v_sub_f32_e32 v26, 1.0, v26
  7b24: v_sub_f32_e32 v28, v29, v28
  7b28: v_cmp_lt_f32_e64 vcc, |v28|, v27
  7b30: v_cndmask_b32_e32 v27, 1.0, v26, vcc
  7b34: s_mov_b64 exec, s[0:1]
  7b38: v_add_f32_e32 v26, v18, v25
  7b3c: v_add_f32_e32 v19, v19, v23
  7b40: v_mul_f32_e32 v25, v12, v25
  7b44: v_mul_f32_e32 v23, v12, v23
  7b48: s_movk_i32 s0, 0x1b6
  7b4c: s_mov_b32 s1, 0xc00000
  7b54: s_brev_b32 s2, 40
  7b58: v_fma_f32 v18, v25, v24, v26
  7b60: v_fma_f32 v28, v23, v24, v19
  7b68: s_mov_b32 s3, 0
  7b6c: v_add_f32_e32 v20, v20, v22
  7b70: v_mul_f32_e32 v22, v12, v22
  7b74: image_sample_lz v28, [v18,v28], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  7b80: v_nop
  7b84: s_mov_b64 s[0:1], exec
  7b88: v_fma_f32 v29, v22, v24, v20
  7b90: s_waitcnt vmcnt(0)
  7b94: v_cmp_gt_f32_e32 vcc, 0, v28
  7b98: v_and_b32_e32 v28, 0x7fffffff, v28
  7ba0: v_cndmask_b32_e64 v18, 0, 1.0, vcc
  7ba8: v_mul_legacy_f32_e32 v30, v18, v17
  7bac: v_mul_legacy_f32_e32 v18, v27, v7
  7bb0: v_mul_f32_e32 v7, v12, v9
  7bb4: v_cndmask_b32_e32 v27, v30, v13, vcc
  7bb8: v_cmpx_eq_u32_e32 -1, v16
  7bbc: s_cbranch_execz 15                                   ; -> L_7bfc
  7bc0: v_add_f32_e64 v9, s51, 1.0
  7bc8: v_cndmask_b32_e32 v30, v21, v15, vcc
  7bcc: s_mov_b64 s[2:3], exec
  7bd0: v_sub_f32_e32 v31, v9, v28
  7bd4: v_sub_f32_e32 v32, v9, v29
  7bd8: v_mov_b32_e32 v9, 1.0
  7bdc: v_mul_legacy_f32_e32 v30, v30, v31
  7be0: v_cmpx_lt_f32_e32 v32, v30
  7be4: v_cmp_lt_f32_e32 vcc, v28, v29
  7be8: v_cndmask_b32_e64 v9, -1.0, 0, vcc
  7bf0: v_fma_f32 v9, v27, v9, 1.0
  7bf8: s_mov_b64 exec, s[2:3]
L_7bfc:
  7bfc: s_andn2_b64 exec, s[0:1], exec
  7c00: v_fmac_f32_e32 v29, v7, v14
  7c04: v_mul_legacy_f32_e32 v9, v7, v14
  7c08: v_sub_f32_e32 v27, 1.0, v27
  7c0c: v_sub_f32_e32 v28, v29, v28
  7c10: v_cmp_lt_f32_e64 vcc, |v28|, v9
  7c18: v_cndmask_b32_e32 v9, 1.0, v27, vcc
  7c1c: s_mov_b64 exec, s[0:1]
  7c20: v_add_f32_e32 v26, v26, v25
  7c24: v_add_f32_e32 v19, v19, v23
  7c28: v_mul_f32_e32 v25, v12, v25
  7c2c: v_mul_f32_e32 v23, v12, v23
  7c30: s_movk_i32 s0, 0x1b6
  7c34: s_mov_b32 s1, 0xc00000
  7c3c: s_brev_b32 s2, 40
  7c40: v_fmac_f32_e32 v26, v25, v24
  7c44: v_fmac_f32_e32 v19, v23, v24
  7c48: s_mov_b32 s3, 0
  7c4c: v_mul_legacy_f32_e32 v9, v9, v18
  7c50: image_sample_lz v23, [v26,v19], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  7c5c: v_add_f32_e32 v19, v20, v22
  7c60: v_mul_f32_e32 v20, v12, v22
  7c64: s_mov_b64 s[0:1], exec
  7c68: v_fmac_f32_e32 v19, v20, v24
  7c6c: s_waitcnt vmcnt(0)
  7c70: v_cmp_gt_f32_e32 vcc, 0, v23
  7c74: v_cndmask_b32_e64 v25, 0, 1.0, vcc
  7c7c: v_mul_legacy_f32_e32 v22, v25, v17
  7c80: v_and_b32_e32 v17, 0x7fffffff, v23
  7c88: v_cndmask_b32_e32 v13, v22, v13, vcc
  7c8c: v_cmpx_eq_u32_e32 -1, v16
  7c90: s_cbranch_execz 15                                   ; -> L_7cd0
  7c94: v_add_f32_e64 v18, s51, 1.0
  7c9c: v_cndmask_b32_e32 v12, v21, v15, vcc
  7ca0: v_mov_b32_e32 v7, 1.0
  7ca4: s_mov_b64 s[2:3], exec
  7ca8: v_sub_f32_e32 v14, v18, v17
  7cac: v_sub_f32_e32 v15, v18, v19
  7cb0: v_mul_legacy_f32_e32 v12, v12, v14
  7cb4: v_cmpx_lt_f32_e32 v15, v12
  7cb8: v_cmp_lt_f32_e32 vcc, v17, v19
  7cbc: v_cndmask_b32_e64 v7, -1.0, 0, vcc
  7cc4: v_fma_f32 v7, v13, v7, 1.0
  7ccc: s_mov_b64 exec, s[2:3]
L_7cd0:
  7cd0: s_andn2_b64 exec, s[0:1], exec
  7cd4: v_mul_f32_e32 v21, v12, v7
  7cd8: v_sub_f32_e32 v13, 1.0, v13
  7cdc: v_fmac_f32_e32 v19, v21, v14
  7ce0: v_mul_legacy_f32_e32 v7, v21, v14
  7ce4: v_sub_f32_e32 v12, v19, v17
  7ce8: v_cmp_lt_f32_e64 vcc, |v12|, v7
  7cf0: v_cndmask_b32_e32 v7, 1.0, v13, vcc
  7cf4: s_mov_b64 exec, s[0:1]
  7cf8: v_mul_legacy_f32_e32 v7, v7, v9
L_7cfc:
  7cfc: s_mov_b64 exec, s[6:7]
  7d00: v_add_f32_e32 v9, -1.0, v7
  7d04: v_mul_legacy_f32_e64 v2, v11, v2 clamp
  7d0c: v_fma_f32 v9, v9, v10, 1.0
  7d14: v_sub_f32_e32 v7, v7, v9
  7d18: v_fmac_f32_e64 v9, v7, v2 clamp
  7d20: v_mul_legacy_f32_e32 v8, v9, v8
L_7d24:
  7d24: s_mov_b64 exec, s[24:25]
  7d28: s_load_dwordx4 s[0:3], s[80:81], 0x120
  7d30: v_sub_f32_e32 v2, 1.0, v8
  7d34: v_sub_f32_e32 v14, 1.0, v3
  7d38: v_sub_f32_e32 v9, 1.0, v4
  7d3c: v_sub_f32_e32 v10, 1.0, v5
  7d40: s_waitcnt lgkmcnt(0)
  7d44: s_buffer_load_dword s0, s[0:3], 88
  7d4c: s_waitcnt lgkmcnt(0)
  7d50: v_fmac_f32_e32 v8, s0, v2
  7d54: v_fmac_f32_e32 v3, s0, v14
  7d58: v_fmac_f32_e32 v4, s0, v9
  7d5c: v_fmac_f32_e32 v5, s0, v10
L_7d60:
  7d60: s_mov_b64 exec, s[66:67]
  7d64: s_waitcnt lgkmcnt(0)
  7d68: s_load_dwordx8 s[8:15], s[4:5], 0x7e0
  7d70: s_load_dwordx8 s[16:23], s[4:5], 0x7c0
  7d78: v_sqrt_f32_e32 v7, v8
  7d7c: v_cmp_eq_u32_e32 vcc, -1, v6
  7d80: v_mov_b32_e32 v6, v3
  7d84: s_bcnt1_i32_b64 s0, vcc
  7d88: v_mov_b32_e32 v8, v7
  7d8c: v_mov_b32_e32 v9, v7
  7d90: v_mov_b32_e32 v10, v7
  7d94: s_waitcnt lgkmcnt(0)
  7d98: image_store v[7:10], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  7da0: image_store v[3:6], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  7da8: s_cbranch_scc0 43                                    ; -> L_7e58
  7dac: v_mbcnt_lo_u32_b32 v0, -1, 0
  7db4: s_ff1_i32_b64 s0, exec
  7db8: v_mbcnt_hi_u32_b32 v0, -1, v0
  7dc0: v_cmpx_eq_i32_e32 s0, v0
  7dc4: s_cbranch_execz 36                                   ; -> L_7e58
  7dc8: s_load_dwordx4 s[0:3], s[4:5], 0x780
  7dd0: s_load_dwordx4 s[4:7], s[80:81], 0x80
  7dd8: s_lshr_b32 s9, s86, 4
  7ddc: s_lshr_b32 s8, s87, 4
  7de0: s_waitcnt lgkmcnt(0)
  7de4: s_buffer_load_dwordx2 s[4:5], s[4:7], 68
  7dec: s_waitcnt lgkmcnt(0)
  7df0: v_cvt_u32_f32_e32 v0, s4
  7df4: v_cvt_u32_f32_e32 v1, s5
  7df8: s_mov_b32 null, 0
  7dfc: v_readfirstlane_b32 s4, v0
  7e00: v_readfirstlane_b32 s5, v1
  7e04: s_add_i32 s4, s4, 15
  7e08: s_add_i32 s5, s5, 15
  7e0c: s_lshr_b32 s4, s4, 4
  7e10: s_lshr_b32 s6, s5, 4
  7e14: s_mul_i32 s5, s4, s9
  7e18: s_mul_i32 s6, s6, s4
  7e1c: s_add_i32 s4, s5, s8
  7e20: s_lshl_b32 s5, s6, 1
  7e24: s_add_i32 s4, s4, s5
  7e28: v_mov_b32_e32 v4, s4
  7e2c: buffer_load_format_x v0, v4, s[0:3], 0 idxen
  7e34: s_waitcnt vmcnt(0)
  7e38: v_readfirstlane_b32 s4, v0
  7e3c: s_bitset1_b32 s4, 14
  7e40: v_mov_b32_e32 v0, s4
  7e44: v_mov_b32_e32 v1, s4
  7e48: v_mov_b32_e32 v2, s4
  7e4c: v_mov_b32_e32 v3, s4
  7e50: buffer_store_format_xyzw v[0:3], v4, s[0:3], 0 idxen
L_7e58:
  7e58: s_endpgm
