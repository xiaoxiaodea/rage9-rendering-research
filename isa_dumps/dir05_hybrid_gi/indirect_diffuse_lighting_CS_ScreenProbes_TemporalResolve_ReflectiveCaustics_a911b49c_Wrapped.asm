; ============================================================================
; SHADER: indirect_diffuse_lighting:CS_ScreenProbes_TemporalResolve_ReflectiveCaustics_a911b49c_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x1f4c (7652B, header) | INSNS: 1414 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (40 entries):
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot= 2 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b8 (184) reg= 92 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x130 (304) reg= 93 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1c0 (448) reg=146 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1d0 (464) reg=213 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x208 (520) reg=214 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x280 (640) reg= 66 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2b0 (688) reg= 59 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x3c0 (960) reg= 16 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x3d8 (984) reg= 11 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=369 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=397 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=378 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=368 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=377 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=366 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=372 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=246 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg=367 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg=396 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg=376 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg=395 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg=379 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x070 (112) reg=371 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x078 (120) reg=365 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x080 (128) reg= 37 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x088 (136) reg= 31 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x090 (144) reg= 38 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x098 (152) reg= 33 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0a0 (160) reg= 35 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0a8 (168) reg= 40 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0b0 (176) reg= 36 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0b8 (184) reg= 32 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0c0 (192) reg= 41 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0c8 (200) reg= 39 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0d0 (208) reg= 34 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x0d8 (216) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x0e0 (224) reg=  3 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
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
;   slot= 1 type=table          sgpr=s5..s5 base_reg=366 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=369 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=397 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=378 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=368 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=377 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=372 tbl_off=0x038
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s72, s5
  0008: s_mov_b32 s73, 0
  000c: v_lshl_add_u32 v0, s6, 3, v0
  0014: s_load_dwordx4 s[60:63], s[72:73], 0x380
  001c: v_lshl_add_u32 v1, s7, 2, v1
  0024: v_cvt_f32_u32_e32 v5, v0
  0028: v_cvt_f32_u32_e32 v6, v1
  002c: s_waitcnt lgkmcnt(0)
  0030: s_buffer_load_dwordx4 s[52:55], s[60:63], 16
  0038: s_waitcnt lgkmcnt(0)
  003c: v_add_f32_e64 v52, s52, -1.0
  0044: v_add_f32_e64 v49, s53, -1.0
  004c: v_cmp_lt_f32_e32 vcc_lo, v52, v5
  0050: v_cmp_lt_f32_e64 s0, v49, v6
  0058: s_or_b32 s0, vcc_lo, s0
  005c: s_xor_b32 s0, s0, -1
  0060: s_and_saveexec_b32 s0, s0
  0064: s_cbranch_execz 0x75e                                ; -> L_1de0
  0068: s_mov_b32 s5, 0
  006c: s_load_dwordx8 s[24:31], s[72:73], 0x2a0
  0074: s_load_dwordx8 s[8:15], s[4:5], 0xac0
  007c: s_load_dwordx4 s[56:59], s[72:73], null
  0084: s_load_dwordx8 s[32:39], s[72:73], 0x280
  008c: s_mov_b32 s7, exec_lo
  0090: s_waitcnt lgkmcnt(0)
  0094: image_load v4, v[0:1], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  009c: s_waitcnt vmcnt(0)
  00a0: v_cmpx_eq_f32_e32 0, v4
  00a4: s_cbranch_execz 58                                   ; -> L_0190
  00a8: s_buffer_load_dword s0, s[60:63], 44
  00b0: s_waitcnt lgkmcnt(0)
  00b4: s_cmp_eq_u32 s0, 0
  00b8: s_cbranch_scc1 16                                    ; -> L_00fc
  00bc: s_load_dwordx8 s[8:15], s[72:73], 0x2e0
  00c4: s_mov_b32 s3, 0
  00c8: s_mov_b32 s0, 0
  00cc: s_mov_b32 s1, 0
  00d0: s_mov_b32 s2, 0
  00d4: v_mov_b32_e32 v5, s3
  00d8: v_mov_b32_e32 v4, s2
  00dc: v_mov_b32_e32 v3, s1
  00e0: v_mov_b32_e32 v2, s0
  00e4: s_waitcnt lgkmcnt(0)
  00e8: image_store v[2:5], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00f0: image_store v[2:5], v[0:1], s[32:39] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00f8: s_branch 15                                          ; -> L_0138
L_00fc:
  00fc: s_load_dwordx8 s[8:15], s[72:73], 0x2c0
  0104: s_mov_b32 s3, 0
  0108: s_mov_b32 s0, 0
  010c: s_mov_b32 s1, 0
  0110: s_mov_b32 s2, 0
  0114: v_mov_b32_e32 v5, s3
  0118: v_mov_b32_e32 v4, s2
  011c: v_mov_b32_e32 v3, s1
  0120: v_mov_b32_e32 v2, s0
  0124: s_waitcnt lgkmcnt(0)
  0128: image_store v[2:5], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0130: image_store v[2:5], v[0:1], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0138:
  0138: s_buffer_load_dword s0, s[56:59], 56
  0140: v_nop
  0144: s_load_dwordx8 s[8:15], s[72:73], 0x200
  014c: s_waitcnt lgkmcnt(0)
  0150: v_mov_b32_e32 v4, s0
  0154: v_mov_b32_e32 v3, s0
  0158: v_mov_b32_e32 v2, s0
  015c: v_mov_b32_e32 v5, s0
  0160: image_store v[2:5], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0168: v_nop
  016c: s_load_dwordx8 s[8:15], s[72:73], 0x240
  0174: v_mov_b32_e32 v2, 0
  0178: v_mov_b32_e32 v3, 0
  017c: v_mov_b32_e32 v4, 0
  0180: v_mov_b32_e32 v5, 0
  0184: s_waitcnt lgkmcnt(0)
  0188: image_store v[2:5], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0190:
  0190: s_andn2_b32 exec_lo, s7, exec_lo
  0194: s_cbranch_execz 0x712                                ; -> L_1de0
  0198: s_load_dwordx4 s[0:3], s[4:5], 0xf60
  01a0: v_add_nc_u32_e32 v2, 1, v0
  01a4: v_add_nc_u32_e32 v3, 1, v1
  01a8: v_add_f32_e32 v5, 0.5, v5
  01ac: v_add_f32_e32 v6, 0.5, v6
  01b0: v_lshrrev_b32_e32 v2, 1, v2
  01b4: v_lshrrev_b32_e32 v3, 1, v3
  01b8: v_mul_legacy_f32_e64 v24, s54, v5 clamp
  01c0: v_mul_legacy_f32_e64 v25, s55, v6 clamp
  01c8: v_mov_b32_e32 v5, 0
  01cc: s_waitcnt lgkmcnt(0)
  01d0: s_buffer_load_dwordx2 s[0:1], s[0:3], 0x9d8
  01d8: s_waitcnt lgkmcnt(0)
  01dc: s_cmp_eq_u32 s0, 0
  01e0: s_cselect_b32 s0, exec_lo, 0
  01e4: s_cmp_eq_u32 s1, 0
  01e8: s_cselect_b32 s1, exec_lo, 0
  01ec: s_or_b32 s0, s1, s0
  01f0: s_and_b32 vcc_lo, exec_lo, s0
  01f4: s_cbranch_vccnz 11                                   ; -> L_0224
  01f8: s_load_dwordx8 s[8:15], s[4:5], 0x700
  0200: v_lshrrev_b32_e32 v5, 4, v0
  0204: v_lshrrev_b32_e32 v6, 4, v1
  0208: s_waitcnt lgkmcnt(0)
  020c: image_load v5, v[5:6], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0214: s_waitcnt vmcnt(0)
  0218: v_cmp_ne_u32_e32 vcc_lo, 0, v5
  021c: v_cndmask_b32_e64 v5, 0, 1, vcc_lo
L_0224:
  0224: s_mov_b32 s76, exec_lo
  0228: v_cmpx_eq_u32_e32 0, v5
  022c: s_cbranch_execz 0x6af                                ; -> L_1cec
  0230: s_load_dwordx8 s[8:15], s[72:73], 64
  0238: v_fma_f32 v10, v25, -2.0, 1.0
  0240: s_waitcnt lgkmcnt(0)
  0244: image_load v[5:7], v[0:1], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  024c: v_nop
  0250: s_load_dwordx8 s[8:15], s[72:73], 0xc0
  0258: s_load_dwordx4 s[0:3], s[4:5], 0x2e0
  0260: s_load_dwordx8 s[16:23], s[4:5], 0x740
  0268: s_load_dwordx8 s[40:47], s[72:73], 0x1e0
  0270: s_waitcnt lgkmcnt(0)
  0274: image_load v8, v[0:1], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  027c: s_buffer_load_dwordx2 s[74:75], s[0:3], null
  0284: image_load v26, v[0:1], s[16:23] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  028c: image_load v[11:13], v[0:1], s[40:47] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0294: v_nop
  0298: s_buffer_load_dwordx8 s[8:15], s[56:59], 8
  02a0: s_buffer_load_dwordx4 s[16:19], s[56:59], 40
  02a8: s_mov_b32 s2, exec_lo
  02ac: s_waitcnt lgkmcnt(0)
  02b0: v_add_f32_e64 v14, s9, 1.0
  02b8: v_fma_f32 v17, v10, s17, s18
  02c0: v_fma_f32 v20, s11, v10, s12
  02c8: v_sub_f32_e32 v4, v14, v4
  02cc: v_rcp_f32_e32 v4, v4
  02d0: s_waitcnt vmcnt(3)
  02d4: v_mul_legacy_f32_e32 v5, 0x437f0000, v5              ; 0x437f0000=255f
  02dc: v_mul_legacy_f32_e32 v6, 0x437f0000, v6              ; 0x437f0000=255f
  02e4: v_mul_legacy_f32_e32 v7, 0x437f0000, v7              ; 0x437f0000=255f
  02ec: v_cvt_u32_f32_e32 v5, v5
  02f0: v_cvt_u32_f32_e32 v6, v6
  02f4: v_lshl_or_b32 v5, v6, 8, v5
  02fc: v_cvt_u32_f32_e32 v6, v7
  0300: v_lshl_or_b32 v6, v6, 16, v5
  0308: v_and_b32_e32 v5, 0xfff, v5
  0310: s_waitcnt vmcnt(2)
  0314: v_bfe_u32 v16, v8, 4, 3
  031c: v_bfe_u32 v6, v6, 12, 12
  0324: v_cvt_f32_u32_e32 v5, v5
  0328: s_waitcnt vmcnt(0)
  032c: v_mul_legacy_f32_e32 v21, s74, v12
  0330: v_mul_legacy_f32_e32 v22, s74, v11
  0334: v_cvt_f32_ubyte0_e32 v16, v16
  0338: v_cvt_f32_u32_e32 v6, v6
  033c: v_fma_f32 v5, 0x3a000801, v5, -1.0                   ; 0x3a000801=0.0004884005f
  0348: v_and_b32_e32 v28, 7, v26
  034c: v_mul_legacy_f32_e32 v31, 0x3e124925, v16            ; 0x3e124925=0.1428571f
  0354: v_fma_f32 v6, 0x3a000801, v6, -1.0                   ; 0x3a000801=0.0004884005f
  0360: v_sub_f32_e64 v7, 1.0, |v5|
  0368: v_cmp_le_f32_e32 vcc_lo, 0, v6
  036c: v_sub_f32_e64 v7, v7, |v6|
  0374: v_max_f32_e64 v9, -v7, -v7 clamp
  037c: v_cndmask_b32_e64 v15, v9, -v9, vcc_lo
  0384: v_cmp_le_f32_e32 vcc_lo, 0, v5
  0388: v_add_f32_e32 v6, v15, v6
  038c: v_cndmask_b32_e64 v19, v9, -v9, vcc_lo
  0394: v_lshrrev_b32_e32 v15, 7, v8
  0398: v_and_b32_e32 v8, 15, v8
  039c: v_mul_legacy_f32_e32 v9, v6, v6
  03a0: v_add_f32_e32 v23, v19, v5
  03a4: v_fma_f32 v19, v24, 2.0, -1.0
  03ac: v_fma_f32 v5, s14, v10, s15
  03b4: v_and_b32_e32 v14, 1, v15
  03b8: v_mul_legacy_f32_e32 v10, s8, v4
  03bc: v_fmac_f32_e32 v9, v23, v23
  03c0: v_fmac_f32_e32 v20, s10, v19
  03c4: v_and_b32_e32 v4, 3, v26
  03c8: v_cvt_f32_ubyte0_e32 v8, v8
  03cc: v_cmp_eq_u32_e32 vcc_lo, 1, v14
  03d0: v_fmac_f32_e32 v9, v7, v7
  03d4: v_fmac_f32_e32 v17, s16, v19
  03d8: v_fmac_f32_e32 v5, s13, v19
  03dc: v_mul_legacy_f32_e32 v18, v20, v10
  03e0: v_mov_b32_e32 v15, 1
  03e4: v_rsq_f32_e32 v9, v9
  03e8: v_mul_legacy_f32_e32 v14, v17, v10
  03ec: v_mul_legacy_f32_e32 v20, s74, v13
  03f0: v_mul_legacy_f32_e32 v19, v5, v10
  03f4: v_cmp_eq_u32_e64 s0, 1, v4
  03fc: v_cndmask_b32_e64 v30, 1.0, 0, vcc_lo
  0404: v_mul_legacy_f32_e32 v27, 0x3d888889, v8             ; 0x3d888889=0.06666667f
  040c: v_mul_legacy_f32_e32 v17, v9, v7
  0410: v_mul_legacy_f32_e32 v13, v6, v9
  0414: v_mul_legacy_f32_e32 v12, v23, v9
  0418: v_cmpx_ne_u32_e32 1, v4
  041c: v_mov_b32_e32 v15, 2
  0420: s_mov_b32 s3, exec_lo
  0424: v_cmpx_ne_u32_e32 2, v28
  0428: v_lshrrev_b32_e32 v4, 6, v26
  042c: v_cmp_eq_u32_e32 vcc_lo, 3, v28
  0430: v_and_b32_e32 v4, 1, v4
  0434: v_cmp_eq_u32_e64 s1, 1, v4
  043c: s_or_b32 s1, vcc_lo, s1
  0440: v_cndmask_b32_e64 v15, 0, 3, s1
  0448: s_mov_b32 exec_lo, s2
  044c: s_load_dwordx8 s[8:15], s[4:5], 0x820
  0454: s_movk_i32 s16, 0x92
  0458: s_mov_b32 s17, 0xc00000
  0460: s_brev_b32 s18, 40
  0464: s_mov_b32 s19, 0
  0468: s_buffer_load_dwordx2 s[2:3], s[56:59], 76
  0470: s_buffer_load_dwordx4 s[48:51], s[60:63], 32
  0478: s_load_dwordx4 s[64:67], s[4:5], 0x4c0
  0480: v_mov_b32_e32 v35, 1.0
  0484: v_mov_b32_e32 v33, 0
  0488: v_bfrev_b32_e32 v39, 1
  048c: v_mov_b32_e32 v36, 1
  0490: s_waitcnt lgkmcnt(0)
  0494: image_sample_lz v[7:8], v[24:25], s[8:15], s[16:19] dmask:0x3 dim:SQ_RSRC_IMG_2D
  049c: s_cmp_eq_u32 s48, 0
  04a0: s_waitcnt vmcnt(0)
  04a4: v_fma_f32 v6, s2, v7, v24
  04ac: v_fma_f32 v7, s3, v8, v25
  04b4: v_fma_f32 v4, s52, v6, -0.5
  04bc: v_fma_f32 v5, s53, v7, -0.5
  04c4: v_floor_f32_e32 v8, v4
  04c8: v_floor_f32_e32 v9, v5
  04cc: v_add_f32_e32 v8, 1.0, v8
  04d0: v_add_f32_e32 v11, 1.0, v9
  04d4: v_mul_legacy_f32_e32 v8, s54, v8
  04d8: v_mul_legacy_f32_e32 v9, s55, v11
  04dc: s_cbranch_scc1 0x331                                 ; -> L_11a4
  04e0: v_fma_f32 v11, v6, 2.0, -1.0
  04e8: v_fma_f32 v23, v7, -2.0, 1.0
  04f0: v_mov_b32_e32 v33, 0
  04f4: v_mov_b32_e32 v35, 1.0
  04f8: v_bfrev_b32_e32 v39, 1
  04fc: v_cmp_lt_f32_e64 s1, |v11|, 1.0
  0504: v_cmp_lt_f32_e64 s2, |v23|, 1.0
  050c: v_mov_b32_e32 v36, 1
  0510: v_mov_b32_e32 v29, v33
  0514: v_mov_b32_e32 v23, v33
  0518: v_mov_b32_e32 v11, v33
  051c: v_mov_b32_e32 v34, v33
  0520: s_and_b32 s1, s1, s2
  0524: s_and_saveexec_b32 s7, s1
  0528: s_cbranch_execz 0x31c                                ; -> L_119c
  052c: s_load_dwordx8 s[88:95], s[72:73], 32
  0534: s_load_dwordx8 s[8:15], s[72:73], 0x80
  053c: s_load_dwordx8 s[40:47], s[72:73], 0x1c0
  0544: s_movk_i32 s52, 0x92
  0548: s_mov_b32 s53, 0xc00000
  0550: s_brev_b32 s54, 40
  0554: s_mov_b32 s55, 0
  0558: v_add_f32_e32 v48, -0.5, v6
  055c: s_mov_b32 s1, exec_lo
  0560: s_waitcnt lgkmcnt(0)
  0564: image_gather4_lz v[32:35], v[8:9], s[88:95], s[52:55] dmask:0x1 dim:SQ_RSRC_IMG_2D
  056c: image_gather4_lz v[36:39], v[8:9], s[40:47], s[52:55] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0574: image_gather4_lz v[40:43], v[8:9], s[40:47], s[52:55] dmask:0x2 dim:SQ_RSRC_IMG_2D
  057c: image_gather4_lz v[44:47], v[8:9], s[8:15], s[52:55] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0584: v_nop
  0588: s_load_dwordx4 s[8:11], s[72:73], 0x360
  0590: s_waitcnt lgkmcnt(0)
  0594: s_buffer_load_dwordx16 s[8:23], s[8:11], 0x1a0
  059c: s_waitcnt lgkmcnt(0)
  05a0: v_mul_legacy_f32_e32 v11, s11, v18
  05a4: v_mul_legacy_f32_e32 v23, s9, v18
  05a8: v_mul_legacy_f32_e32 v29, s8, v18
  05ac: v_fmac_f32_e32 v11, s15, v19
  05b0: v_fmac_f32_e32 v23, s13, v19
  05b4: v_fmac_f32_e32 v29, s12, v19
  05b8: v_fmac_f32_e32 v11, s19, v14
  05bc: v_fmac_f32_e32 v23, s17, v14
  05c0: v_fmac_f32_e32 v29, s16, v14
  05c4: v_add_f32_e32 v11, s23, v11
  05c8: v_add_f32_e32 v23, s21, v23
  05cc: v_add_f32_e32 v29, s20, v29
  05d0: v_rcp_f32_e32 v11, v11
  05d4: v_mul_legacy_f32_e32 v23, v23, v11
  05d8: v_mul_legacy_f32_e32 v11, v29, v11
  05dc: v_fma_f32 v29, v23, -0.5, 0.5
  05e4: v_fmac_f32_e32 v48, -0.5, v11
  05e8: v_sub_f32_e32 v11, v7, v29
  05ec: v_mul_legacy_f32_e32 v29, v48, v48
  05f0: v_fract_f32_e32 v48, v5
  05f4: v_fmac_f32_e32 v29, v11, v11
  05f8: v_sqrt_f32_e32 v11, v29
  05fc: s_waitcnt vmcnt(3)
  0600: v_and_b32_e32 v23, 0x7fffffff, v35
  0608: v_and_b32_e32 v58, 0x7fffffff, v34
  0610: v_and_b32_e32 v55, 0x7fffffff, v32
  0618: v_fract_f32_e32 v34, v4
  061c: v_and_b32_e32 v50, 0x7fffffff, v33
  0624: v_mul_legacy_f32_e64 v35, 0x4479ffff, v11 clamp      ; 0x4479ffff=999.9999f
  0630: v_max3_f32 v32, v23, v58, v55
  0638: v_max_f32_e64 v32, v32, |v33|
  0640: v_cmpx_lt_f32_e32 0.5, v35
  0644: s_cbranch_execz 4                                    ; -> L_0658
  0648: s_buffer_load_dword s2, s[60:63], 0x108
  0650: s_waitcnt lgkmcnt(0)
  0654: v_mov_b32_e32 v51, s2
L_0658:
  0658: s_andn2_b32 exec_lo, s1, exec_lo
  065c: s_cbranch_execz 4                                    ; -> L_0670
  0660: s_buffer_load_dword s2, s[60:63], 0x7c
  0668: s_waitcnt lgkmcnt(0)
  066c: v_mov_b32_e32 v51, s2
L_0670:
  0670: s_mov_b32 exec_lo, s1
  0674: s_buffer_load_dwordx4 s[40:43], s[60:63], 0x84
  067c: v_cvt_i32_f32_e32 v29, v4
  0680: v_cvt_i32_f32_e32 v56, v5
  0684: v_cvt_i32_f32_e32 v62, v52
  0688: v_mul_legacy_f32_e64 v52, 0x437a0000, v11 clamp      ; 0x437a0000=250f
  0694: v_cvt_i32_f32_e32 v61, v49
  0698: v_or_b32_e32 v11, v29, v56
  069c: v_cmp_le_i32_e64 s1, v62, v29
  06a4: v_cmp_le_i32_e64 s3, v61, v56
  06ac: v_sub_f32_e32 v59, 1.0, v34
  06b0: v_cmp_gt_i32_e64 s2, 0, v11
  06b8: v_mov_b32_e32 v11, 0
  06bc: v_sub_f32_e32 v60, 1.0, v48
  06c0: v_cmp_eq_f32_e32 vcc_lo, 0, v23
  06c4: s_or_b32 s9, s1, s3
  06c8: v_mul_legacy_f32_e32 v33, v59, v48
  06cc: s_or_b32 s2, s2, s9
  06d0: v_mul_legacy_f32_e32 v57, v60, v34
  06d4: s_waitcnt lgkmcnt(0)
  06d8: v_mul_legacy_f32_e32 v49, s42, v52
  06dc: v_mul_legacy_f32_e32 v48, v48, v34
  06e0: v_mov_b32_e32 v53, v11
  06e4: v_mov_b32_e32 v52, v11
  06e8: v_mov_b32_e32 v54, v11
  06ec: v_mov_b32_e32 v34, v11
  06f0: s_or_b32 s2, vcc_lo, s2
  06f4: s_xor_b32 s2, s2, -1
  06f8: s_and_saveexec_b32 s9, s2
  06fc: s_cbranch_execz 89                                   ; -> L_0864
  0700: s_buffer_load_dword s2, s[60:63], 0x10c
  0708: v_max_f32_e32 v11, 0x3727c5ac, v10                   ; 0x3727c5ac=1e-05f
  0710: v_sub_f32_e32 v23, v23, v10
  0714: s_waitcnt vmcnt(0)
  0718: v_lshrrev_b32_e32 v52, 6, v47
  071c: v_rcp_f32_e32 v11, v11
  0720: s_waitcnt lgkmcnt(0)
  0724: v_add_f32_e32 v34, s2, v23
  0728: v_mul_legacy_f32_e64 v23, |v23|, v11
  0730: v_cmp_le_f32_e64 s2, s42, 0
  0738: v_mul_legacy_f32_e64 v11, |v34|, v11
  0740: v_bfe_u32 v34, v47, 4, 2
  0748: s_and_b32 vcc_lo, exec_lo, s2
  074c: v_cmp_eq_u32_e64 s2, v52, v15
  0754: v_and_b32_e32 v47, 15, v47
  0758: v_min_f32_e32 v23, v23, v11
  075c: v_cvt_f32_ubyte0_e32 v34, v34
  0760: v_mul_legacy_f32_e32 v11, v60, v59
  0764: v_mov_b32_e32 v52, 0
  0768: v_mul_legacy_f32_e64 v53, v23, v51 clamp
  0770: v_mul_legacy_f32_e32 v34, 0x3eaaaaab, v34            ; 0x3eaaaaab=0.3333333f
  0778: v_cndmask_b32_e64 v53, 1.0, v53, s2
  0780: s_cbranch_vccnz 45                                   ; -> L_0838
  0784: v_fma_f32 v39, v39, 2.0, -1.0
  078c: v_fma_f32 v43, v43, 2.0, -1.0
  0794: s_mov_b32 s2, exec_lo
  0798: v_sub_f32_e64 v52, 1.0, |v39|
  07a0: v_cmp_le_f32_e32 vcc_lo, 0, v43
  07a4: v_sub_f32_e64 v52, v52, |v43|
  07ac: v_max_f32_e64 v54, -v52, -v52 clamp
  07b4: v_cndmask_b32_e64 v59, v54, -v54, vcc_lo
  07bc: v_cmp_le_f32_e32 vcc_lo, 0, v39
  07c0: v_add_f32_e32 v43, v59, v43
  07c4: v_cndmask_b32_e64 v54, v54, -v54, vcc_lo
  07cc: v_add_f32_e32 v39, v54, v39
  07d0: v_mul_legacy_f32_e32 v54, v43, v43
  07d4: v_fmac_f32_e32 v54, v39, v39
  07d8: v_fmac_f32_e32 v54, v52, v52
  07dc: v_rsq_f32_e32 v54, v54
  07e0: v_mul_legacy_f32_e32 v43, v43, v54
  07e4: v_mul_legacy_f32_e32 v59, v39, v54
  07e8: v_mul_legacy_f32_e32 v39, v43, v13
  07ec: v_mul_legacy_f32_e32 v43, v54, v52
  07f0: v_add_nc_u32_e32 v54, -1, v15
  07f4: v_mov_b32_e32 v52, 1.0
  07f8: v_fmac_f32_e32 v39, v59, v12
  07fc: v_fmac_f32_e32 v39, v43, v17
  0800: v_cmpx_gt_u32_e32 2, v54
  0804: v_sub_f32_e32 v43, 0x3c23d70a, v49                   ; 0x3c23d70a=0.01f
  080c: v_add_f32_e32 v43, v43, v39
  0810: v_mul_legacy_f32_e32 v43, 0x42c80000, v43            ; 0x42c80000=100f
  0818: v_max_f32_e64 v52, v43, 0 clamp
  0820: s_mov_b32 exec_lo, s2
  0824: v_cmp_gt_f32_e32 vcc_lo, 0x3f400000, v39             ; 0x3f400000=0.75f
  082c: v_cndmask_b32_e64 v39, 0, 1.0, vcc_lo
  0834: v_max_f32_e32 v53, v53, v39
L_0838:
  0838: v_mul_legacy_f32_e64 v23, 0x42800000, v23 clamp      ; 0x42800000=64f
  0844: v_sub_f32_e32 v39, 1.0, v53
  0848: v_mul_legacy_f32_e32 v23, -0.5, v23
  084c: v_mul_legacy_f32_e32 v11, v11, v39
  0850: v_cvt_f32_ubyte0_e32 v39, v47
  0854: v_fma_f32 v23, v23, v35, 1.0
  085c: v_mul_legacy_f32_e32 v53, v11, v39
  0860: v_mul_legacy_f32_e32 v54, v23, v11
L_0864:
  0864: s_mov_b32 exec_lo, s9
  0868: s_waitcnt vmcnt(0)
  086c: v_add_nc_u32_e32 v47, 1, v29
  0870: v_mov_b32_e32 v39, 0
  0874: v_cmp_eq_f32_e32 vcc_lo, 0, v58
  0878: v_mov_b32_e32 v43, v11
  087c: v_or_b32_e32 v23, v47, v56
  0880: v_cmp_le_i32_e64 s2, v62, v47
  0888: v_cmp_gt_i32_e64 s6, 0, v23
  0890: s_or_b32 s3, s2, s3
  0894: v_mov_b32_e32 v23, v39
  0898: s_or_b32 s3, s6, s3
  089c: s_or_b32 s3, vcc_lo, s3
  08a0: s_xor_b32 s3, s3, -1
  08a4: s_and_saveexec_b32 s3, s3
  08a8: s_cbranch_execz 87                                   ; -> L_0a08
  08ac: s_buffer_load_dword s6, s[60:63], 0x10c
  08b4: v_max_f32_e32 v23, 0x3727c5ac, v10                   ; 0x3727c5ac=1e-05f
  08bc: v_sub_f32_e32 v39, v58, v10
  08c0: v_lshrrev_b32_e32 v58, 6, v46
  08c4: v_rcp_f32_e32 v23, v23
  08c8: v_cmp_eq_u32_e32 vcc_lo, v58, v15
  08cc: s_waitcnt lgkmcnt(0)
  08d0: v_add_f32_e32 v43, s6, v39
  08d4: v_mul_legacy_f32_e64 v39, |v39|, v23
  08dc: v_cmp_le_f32_e64 s6, s42, 0
  08e4: v_mul_legacy_f32_e64 v23, |v43|, v23
  08ec: v_bfe_u32 v43, v46, 4, 2
  08f4: v_min_f32_e32 v23, v39, v23
  08f8: v_cvt_f32_ubyte0_e32 v39, v43
  08fc: v_and_b32_e32 v43, 15, v46
  0900: v_mul_legacy_f32_e64 v59, v23, v51 clamp
  0908: v_mul_legacy_f32_e32 v39, 0x3eaaaaab, v39            ; 0x3eaaaaab=0.3333333f
  0910: v_cndmask_b32_e32 v46, 1.0, v59, vcc_lo
  0914: s_and_b32 vcc_lo, exec_lo, s6
  0918: s_cbranch_vccnz 46                                   ; -> L_09d4
  091c: v_fma_f32 v38, v38, 2.0, -1.0
  0924: v_fma_f32 v42, v42, 2.0, -1.0
  092c: s_mov_b32 s6, exec_lo
  0930: v_sub_f32_e64 v58, 1.0, |v38|
  0938: v_cmp_le_f32_e32 vcc_lo, 0, v42
  093c: v_sub_f32_e64 v58, v58, |v42|
  0944: v_max_f32_e64 v59, -v58, -v58 clamp
  094c: v_cndmask_b32_e64 v60, v59, -v59, vcc_lo
  0954: v_cmp_le_f32_e32 vcc_lo, 0, v38
  0958: v_add_f32_e32 v42, v60, v42
  095c: v_cndmask_b32_e64 v59, v59, -v59, vcc_lo
  0964: v_add_f32_e32 v38, v59, v38
  0968: v_mul_legacy_f32_e32 v59, v42, v42
  096c: v_fmac_f32_e32 v59, v38, v38
  0970: v_fmac_f32_e32 v59, v58, v58
  0974: v_rsq_f32_e32 v59, v59
  0978: v_mul_legacy_f32_e32 v42, v42, v59
  097c: v_mul_legacy_f32_e32 v60, v38, v59
  0980: v_mul_legacy_f32_e32 v38, v42, v13
  0984: v_mul_legacy_f32_e32 v42, v59, v58
  0988: v_add_nc_u32_e32 v58, -1, v15
  098c: v_fmac_f32_e32 v38, v60, v12
  0990: v_fmac_f32_e32 v38, v42, v17
  0994: v_mov_b32_e32 v42, 1.0
  0998: v_cmpx_gt_u32_e32 2, v58
  099c: v_sub_f32_e32 v42, 0x3c23d70a, v49                   ; 0x3c23d70a=0.01f
  09a4: v_add_f32_e32 v42, v42, v38
  09a8: v_mul_legacy_f32_e64 v42, 0x42c80000, v42 clamp      ; 0x42c80000=100f
  09b4: v_max_f32_e32 v42, v52, v42
  09b8: s_mov_b32 exec_lo, s6
  09bc: v_cmp_gt_f32_e32 vcc_lo, 0x3f400000, v38             ; 0x3f400000=0.75f
  09c4: v_mov_b32_e32 v52, v42
  09c8: v_cndmask_b32_e64 v38, 0, 1.0, vcc_lo
  09d0: v_max_f32_e32 v46, v46, v38
L_09d4:
  09d4: v_mul_legacy_f32_e64 v23, 0x42800000, v23 clamp      ; 0x42800000=64f
  09e0: v_sub_f32_e32 v38, 1.0, v46
  09e4: v_cvt_f32_ubyte0_e32 v46, v43
  09e8: v_mul_legacy_f32_e32 v42, -0.5, v23
  09ec: v_mul_legacy_f32_e32 v23, v57, v38
  09f0: v_fma_f32 v43, v57, v38, v11
  09f8: v_fma_f32 v42, v42, v35, 1.0
  0a00: v_fmac_f32_e32 v53, v23, v46
  0a04: v_fmac_f32_e32 v54, v42, v23
L_0a08:
  0a08: s_mov_b32 exec_lo, s3
  0a0c: v_add_nc_u32_e32 v42, 1, v56
  0a10: v_mov_b32_e32 v38, 0
  0a14: v_cmp_eq_f32_e64 s6, 0, v55
  0a1c: v_or_b32_e32 v29, v42, v29
  0a20: v_cmp_le_i32_e64 s3, v61, v42
  0a28: v_cmp_gt_i32_e32 vcc_lo, 0, v29
  0a2c: s_or_b32 s1, s1, s3
  0a30: v_mov_b32_e32 v29, v38
  0a34: s_or_b32 s1, vcc_lo, s1
  0a38: s_or_b32 s1, s6, s1
  0a3c: s_xor_b32 s1, s1, -1
  0a40: s_and_saveexec_b32 s1, s1
  0a44: s_cbranch_execz 86                                   ; -> L_0ba0
  0a48: s_buffer_load_dword s6, s[60:63], 0x10c
  0a50: v_max_f32_e32 v29, 0x3727c5ac, v10                   ; 0x3727c5ac=1e-05f
  0a58: v_sub_f32_e32 v38, v55, v10
  0a5c: v_rcp_f32_e32 v29, v29
  0a60: s_waitcnt lgkmcnt(0)
  0a64: v_add_f32_e32 v46, s6, v38
  0a68: v_mul_legacy_f32_e64 v38, |v38|, v29
  0a70: v_cmp_le_f32_e64 s6, s42, 0
  0a78: v_mul_legacy_f32_e64 v29, |v46|, v29
  0a80: v_bfe_u32 v46, v44, 4, 2
  0a88: v_min_f32_e32 v29, v38, v29
  0a8c: v_cvt_f32_ubyte0_e32 v38, v46
  0a90: v_lshrrev_b32_e32 v46, 6, v44
  0a94: v_and_b32_e32 v44, 15, v44
  0a98: v_mul_legacy_f32_e64 v55, v29, v51 clamp
  0aa0: v_mul_legacy_f32_e32 v38, 0x3eaaaaab, v38            ; 0x3eaaaaab=0.3333333f
  0aa8: v_cmp_eq_u32_e32 vcc_lo, v46, v15
  0aac: v_cndmask_b32_e32 v46, 1.0, v55, vcc_lo
  0ab0: s_and_b32 vcc_lo, exec_lo, s6
  0ab4: s_cbranch_vccnz 46                                   ; -> L_0b70
  0ab8: v_fma_f32 v36, v36, 2.0, -1.0
  0ac0: v_fma_f32 v40, v40, 2.0, -1.0
  0ac8: s_mov_b32 s6, exec_lo
  0acc: v_sub_f32_e64 v55, 1.0, |v36|
  0ad4: v_cmp_le_f32_e32 vcc_lo, 0, v40
  0ad8: v_sub_f32_e64 v55, v55, |v40|
  0ae0: v_max_f32_e64 v56, -v55, -v55 clamp
  0ae8: v_cndmask_b32_e64 v57, v56, -v56, vcc_lo
  0af0: v_cmp_le_f32_e32 vcc_lo, 0, v36
  0af4: v_add_f32_e32 v40, v57, v40
  0af8: v_cndmask_b32_e64 v56, v56, -v56, vcc_lo
  0b00: v_add_f32_e32 v36, v56, v36
  0b04: v_mul_legacy_f32_e32 v56, v40, v40
  0b08: v_fmac_f32_e32 v56, v36, v36
  0b0c: v_fmac_f32_e32 v56, v55, v55
  0b10: v_rsq_f32_e32 v56, v56
  0b14: v_mul_legacy_f32_e32 v40, v40, v56
  0b18: v_mul_legacy_f32_e32 v57, v36, v56
  0b1c: v_mul_legacy_f32_e32 v36, v40, v13
  0b20: v_mul_legacy_f32_e32 v40, v56, v55
  0b24: v_add_nc_u32_e32 v55, -1, v15
  0b28: v_fmac_f32_e32 v36, v57, v12
  0b2c: v_fmac_f32_e32 v36, v40, v17
  0b30: v_mov_b32_e32 v40, 1.0
  0b34: v_cmpx_gt_u32_e32 2, v55
  0b38: v_sub_f32_e32 v40, 0x3c23d70a, v49                   ; 0x3c23d70a=0.01f
  0b40: v_add_f32_e32 v40, v40, v36
  0b44: v_mul_legacy_f32_e64 v40, 0x42c80000, v40 clamp      ; 0x42c80000=100f
  0b50: v_max_f32_e32 v40, v52, v40
  0b54: s_mov_b32 exec_lo, s6
  0b58: v_cmp_gt_f32_e32 vcc_lo, 0x3f400000, v36             ; 0x3f400000=0.75f
  0b60: v_mov_b32_e32 v52, v40
  0b64: v_cndmask_b32_e64 v36, 0, 1.0, vcc_lo
  0b6c: v_max_f32_e32 v46, v46, v36
L_0b70:
  0b70: v_mul_legacy_f32_e64 v29, 0x42800000, v29 clamp      ; 0x42800000=64f
  0b7c: v_sub_f32_e32 v36, 1.0, v46
  0b80: v_cvt_f32_ubyte0_e32 v44, v44
  0b84: v_mul_legacy_f32_e32 v40, -0.5, v29
  0b88: v_mul_legacy_f32_e32 v29, v33, v36
  0b8c: v_fmac_f32_e32 v43, v33, v36
  0b90: v_fma_f32 v40, v40, v35, 1.0
  0b98: v_fmac_f32_e32 v53, v29, v44
  0b9c: v_fmac_f32_e32 v54, v40, v29
L_0ba0:
  0ba0: s_mov_b32 exec_lo, s1
  0ba4: v_or_b32_e32 v33, v47, v42
  0ba8: v_mov_b32_e32 v36, 0
  0bac: v_cmp_eq_f32_e64 s1, 0, v50
  0bb4: s_or_b32 s2, s2, s3
  0bb8: v_cmp_gt_i32_e32 vcc_lo, 0, v33
  0bbc: v_mov_b32_e32 v33, v36
  0bc0: s_or_b32 s2, vcc_lo, s2
  0bc4: s_or_b32 s1, s1, s2
  0bc8: s_xor_b32 s1, s1, -1
  0bcc: s_and_saveexec_b32 s1, s1
  0bd0: s_cbranch_execz 86                                   ; -> L_0d2c
  0bd4: s_buffer_load_dword s2, s[60:63], 0x10c
  0bdc: v_max_f32_e32 v33, 0x3727c5ac, v10                   ; 0x3727c5ac=1e-05f
  0be4: v_sub_f32_e32 v36, v50, v10
  0be8: v_lshrrev_b32_e32 v42, 6, v45
  0bec: v_rcp_f32_e32 v33, v33
  0bf0: v_cmp_eq_u32_e32 vcc_lo, v42, v15
  0bf4: s_waitcnt lgkmcnt(0)
  0bf8: v_add_f32_e32 v40, s2, v36
  0bfc: v_mul_legacy_f32_e64 v36, |v36|, v33
  0c04: v_cmp_le_f32_e64 s2, s42, 0
  0c0c: v_mul_legacy_f32_e64 v33, |v40|, v33
  0c14: v_bfe_u32 v40, v45, 4, 2
  0c1c: v_min_f32_e32 v33, v36, v33
  0c20: v_cvt_f32_ubyte0_e32 v36, v40
  0c24: v_and_b32_e32 v40, 15, v45
  0c28: v_mul_legacy_f32_e64 v44, v33, v51 clamp
  0c30: v_mul_legacy_f32_e32 v36, 0x3eaaaaab, v36            ; 0x3eaaaaab=0.3333333f
  0c38: v_cndmask_b32_e32 v42, 1.0, v44, vcc_lo
  0c3c: s_and_b32 vcc_lo, exec_lo, s2
  0c40: s_cbranch_vccnz 46                                   ; -> L_0cfc
  0c44: v_fma_f32 v37, v37, 2.0, -1.0
  0c4c: v_fma_f32 v41, v41, 2.0, -1.0
  0c54: s_mov_b32 s2, exec_lo
  0c58: v_sub_f32_e64 v44, 1.0, |v37|
  0c60: v_cmp_le_f32_e32 vcc_lo, 0, v41
  0c64: v_sub_f32_e64 v44, v44, |v41|
  0c6c: v_max_f32_e64 v45, -v44, -v44 clamp
  0c74: v_cndmask_b32_e64 v46, v45, -v45, vcc_lo
  0c7c: v_cmp_le_f32_e32 vcc_lo, 0, v37
  0c80: v_add_f32_e32 v47, v46, v41
  0c84: v_cndmask_b32_e64 v45, v45, -v45, vcc_lo
  0c8c: v_mul_legacy_f32_e32 v46, v47, v47
  0c90: v_add_f32_e32 v37, v45, v37
  0c94: v_fmac_f32_e32 v46, v37, v37
  0c98: v_fmac_f32_e32 v46, v44, v44
  0c9c: v_rsq_f32_e32 v45, v46
  0ca0: v_mul_legacy_f32_e32 v47, v47, v45
  0ca4: v_mul_legacy_f32_e32 v46, v37, v45
  0ca8: v_mul_legacy_f32_e32 v41, v45, v44
  0cac: v_add_nc_u32_e32 v44, -1, v15
  0cb0: v_mul_legacy_f32_e32 v47, v47, v13
  0cb4: v_fmac_f32_e32 v47, v46, v12
  0cb8: v_fmac_f32_e32 v47, v41, v17
  0cbc: v_mov_b32_e32 v41, 1.0
  0cc0: v_cmpx_gt_u32_e32 2, v44
  0cc4: v_sub_f32_e32 v41, 0x3c23d70a, v49                   ; 0x3c23d70a=0.01f
  0ccc: v_add_f32_e32 v41, v41, v47
  0cd0: v_mul_legacy_f32_e64 v41, 0x42c80000, v41 clamp      ; 0x42c80000=100f
  0cdc: v_max_f32_e32 v41, v52, v41
  0ce0: s_mov_b32 exec_lo, s2
  0ce4: v_cmp_gt_f32_e32 vcc_lo, 0x3f400000, v47             ; 0x3f400000=0.75f
  0cec: v_mov_b32_e32 v52, v41
  0cf0: v_cndmask_b32_e64 v37, 0, 1.0, vcc_lo
  0cf8: v_max_f32_e32 v42, v42, v37
L_0cfc:
  0cfc: v_mul_legacy_f32_e64 v33, 0x42800000, v33 clamp      ; 0x42800000=64f
  0d08: v_sub_f32_e32 v37, 1.0, v42
  0d0c: v_cvt_f32_ubyte0_e32 v40, v40
  0d10: v_mul_legacy_f32_e32 v41, -0.5, v33
  0d14: v_mul_legacy_f32_e32 v33, v48, v37
  0d18: v_fmac_f32_e32 v43, v48, v37
  0d1c: v_fma_f32 v35, v41, v35, 1.0
  0d24: v_fmac_f32_e32 v53, v33, v40
  0d28: v_fmac_f32_e32 v54, v35, v33
L_0d2c:
  0d2c: s_mov_b32 exec_lo, s1
  0d30: v_mov_b32_e32 v40, 1.0
  0d34: v_mov_b32_e32 v37, 1
  0d38: s_mov_b32 s1, exec_lo
  0d3c: v_mov_b32_e32 v35, v40
  0d40: v_cmpx_lt_f32_e32 0, v43
  0d44: v_rcp_f32_e32 v44, v43
  0d48: v_mov_b32_e32 v40, 0
  0d4c: v_fma_f32 v37, v53, v44, 0.5
  0d54: v_mul_legacy_f32_e32 v35, v54, v44
  0d58: v_mul_legacy_f32_e32 v11, v11, v44
  0d5c: v_mul_legacy_f32_e32 v23, v23, v44
  0d60: v_mul_legacy_f32_e32 v29, v29, v44
  0d64: v_cvt_i32_f32_e32 v37, v37
  0d68: v_mul_legacy_f32_e32 v33, v33, v44
  0d6c: v_mul_legacy_f32_e32 v35, v35, v52
  0d70: v_add_nc_u32_e32 v37, 1, v37
  0d74: s_mov_b32 exec_lo, s1
  0d78: s_load_dwordx8 s[16:23], s[72:73], 0x120
  0d80: s_load_dwordx8 s[8:15], s[72:73], 0xe0
  0d88: s_movk_i32 s44, 0x92
  0d8c: s_mov_b32 s45, 0xc00000
  0d94: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0d9c: s_mov_b32 s47, 0
  0da0: v_max_f32_e32 v59, 0x3a83126f, v10                   ; 0x3a83126f=0.001f
  0da8: v_cmp_lt_f32_e64 s1, 0, v23
  0db0: v_cmp_lt_f32_e32 vcc_lo, 0, v11
  0db4: v_cmp_lt_f32_e64 s3, 0, v33
  0dbc: v_cmp_lt_f32_e64 s2, 0, v29
  0dc4: v_rcp_f32_e32 v59, v59
  0dc8: s_buffer_load_dword s6, s[64:67], null
  0dd0: s_waitcnt lgkmcnt(0)
  0dd4: image_gather4_lz v[41:44], v[8:9], s[16:23], s[44:47] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0ddc: image_gather4_lz v[45:48], v[8:9], s[16:23], s[44:47] dmask:0x2 dim:SQ_RSRC_IMG_2D
  0de4: image_gather4_lz v[49:52], v[8:9], s[16:23], s[44:47] dmask:0x4 dim:SQ_RSRC_IMG_2D
  0dec: image_gather4_lz v[53:56], v[24:25], s[8:15], s[44:47] dmask:0x2 dim:SQ_RSRC_IMG_2D
  0df4: v_nop
  0df8: s_buffer_load_dwordx4 s[16:19], s[60:63], 0x200
  0e00: s_waitcnt lgkmcnt(0)
  0e04: v_fma_f32 v57, s16, v24, -0.5
  0e0c: v_fma_f32 v58, s17, v25, -0.5
  0e14: v_fract_f32_e32 v57, v57
  0e18: v_fract_f32_e32 v58, v58
  0e1c: v_sub_f32_e32 v60, 1.0, v57
  0e20: v_sub_f32_e32 v61, 1.0, v58
  0e24: s_waitcnt vmcnt(3)
  0e28: v_cndmask_b32_e64 v43, 0, v43, s1
  0e30: s_waitcnt vmcnt(2)
  0e34: v_cndmask_b32_e64 v47, 0, v47, s1
  0e3c: v_cndmask_b32_e32 v44, 0, v44, vcc_lo
  0e40: s_waitcnt vmcnt(0)
  0e44: v_sub_f32_e32 v53, v53, v10
  0e48: v_sub_f32_e32 v54, v54, v10
  0e4c: v_mul_legacy_f32_e32 v43, v43, v23
  0e50: v_mul_legacy_f32_e32 v62, v47, v23
  0e54: v_cndmask_b32_e32 v48, 0, v48, vcc_lo
  0e58: v_mul_legacy_f32_e64 v47, |v53|, v59
  0e60: v_cndmask_b32_e32 v52, 0, v52, vcc_lo
  0e64: v_sub_f32_e32 v55, v55, v10
  0e68: v_mul_legacy_f32_e64 v53, |v54|, v59
  0e70: v_sub_f32_e32 v56, v56, v10
  0e74: v_cmp_gt_f32_e32 vcc_lo, 0x3d4ccccd, v47             ; 0x3d4ccccd=0.05f
  0e7c: v_fmac_f32_e32 v43, v44, v11
  0e80: v_mul_legacy_f32_e64 v54, |v55|, v59
  0e88: v_cndmask_b32_e64 v51, 0, v51, s1
  0e90: v_mul_legacy_f32_e64 v55, |v56|, v59
  0e98: v_cndmask_b32_e64 v44, 0, 1.0, vcc_lo
  0ea0: v_cmp_gt_f32_e32 vcc_lo, 0x3d4ccccd, v53             ; 0x3d4ccccd=0.05f
  0ea8: v_fmac_f32_e32 v62, v48, v11
  0eac: v_mul_legacy_f32_e32 v51, v51, v23
  0eb0: v_cndmask_b32_e64 v42, 0, v42, s3
  0eb8: v_cndmask_b32_e64 v46, 0, v46, s3
  0ec0: v_cndmask_b32_e64 v47, 0, 1.0, vcc_lo
  0ec8: v_cmp_gt_f32_e32 vcc_lo, 0x3d4ccccd, v54             ; 0x3d4ccccd=0.05f
  0ed0: v_fmac_f32_e32 v51, v52, v11
  0ed4: v_fmac_f32_e32 v43, v42, v33
  0ed8: v_mul_legacy_f32_e32 v42, v58, v44
  0edc: v_mul_legacy_f32_e32 v44, v57, v47
  0ee0: v_cndmask_b32_e64 v48, 0, 1.0, vcc_lo
  0ee8: v_cmp_gt_f32_e32 vcc_lo, 0x3d4ccccd, v55             ; 0x3d4ccccd=0.05f
  0ef0: v_fmac_f32_e32 v62, v46, v33
  0ef4: v_cndmask_b32_e64 v45, 0, v45, s2
  0efc: v_cndmask_b32_e64 v50, 0, v50, s3
  0f04: v_mul_legacy_f32_e32 v46, v57, v48
  0f08: v_cndmask_b32_e64 v52, 0, 1.0, vcc_lo
  0f10: v_mul_legacy_f32_e32 v47, v44, v58
  0f14: v_fmac_f32_e32 v62, v45, v29
  0f18: v_mul_legacy_f32_e32 v45, v42, v60
  0f1c: v_cndmask_b32_e64 v41, 0, v41, s2
  0f24: v_mul_legacy_f32_e32 v48, v60, v52
  0f28: v_cndmask_b32_e64 v49, 0, v49, s2
  0f30: v_fmac_f32_e32 v51, v50, v33
  0f34: v_mul_legacy_f32_e32 v44, v46, v61
  0f38: v_cmp_lt_f32_e32 vcc_lo, 0, v45
  0f3c: v_mul_legacy_f32_e32 v46, v48, v61
  0f40: v_cmp_lt_f32_e64 s1, 0, v47
  0f48: v_fmac_f32_e32 v43, v41, v29
  0f4c: v_fmac_f32_e32 v51, v49, v29
  0f50: v_cmp_lt_f32_e64 s2, 0, v44
  0f58: v_cmp_lt_f32_e64 s3, 0, v46
  0f60: s_or_b32 s1, vcc_lo, s1
  0f64: v_mul_legacy_f32_e32 v41, s6, v43
  0f68: v_mul_legacy_f32_e32 v43, s6, v62
  0f6c: v_mul_legacy_f32_e32 v42, s6, v51
  0f70: v_mov_b32_e32 v48, 1.0
  0f74: s_or_b32 s1, s1, s2
  0f78: s_or_b32 s1, s3, s1
  0f7c: s_and_saveexec_b32 s1, s1
  0f80: s_cbranch_execz 12                                   ; -> L_0fb4
  0f84: image_gather4_lz v[48:51], v[24:25], s[8:15], s[44:47] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0f8c: v_add_f32_e32 v25, v45, v47
  0f90: v_add_f32_e32 v24, v44, v46
  0f94: v_add_f32_e32 v24, v25, v24
  0f98: v_rcp_f32_e32 v24, v24
  0f9c: s_waitcnt vmcnt(0)
  0fa0: v_mul_legacy_f32_e32 v47, v49, v47
  0fa4: v_fmac_f32_e32 v47, v48, v45
  0fa8: v_fmac_f32_e32 v47, v51, v46
  0fac: v_fmac_f32_e32 v47, v50, v44
  0fb0: v_mul_legacy_f32_e32 v48, v47, v24
L_0fb4:
  0fb4: s_mov_b32 exec_lo, s1
  0fb8: s_buffer_load_dwordx2 s[2:3], s[60:63], 0xb8
  0fc0: v_mul_legacy_f32_e32 v44, v39, v23
  0fc4: v_and_b32_e32 v26, 23, v26
  0fc8: s_buffer_load_dword s6, s[60:63], 0xdc
  0fd0: v_cmp_gt_f32_e64 s1, 0.5, v40
  0fd8: v_max_f32_e64 v24, v48, v48 clamp
  0fe0: v_fmac_f32_e32 v44, v34, v11
  0fe4: v_cmp_ne_u32_e32 vcc_lo, 3, v26
  0fe8: v_add_f32_e32 v39, -1.0, v31
  0fec: v_mul_legacy_f32_e32 v24, v24, v24
  0ff0: v_fmac_f32_e32 v44, v36, v33
  0ff4: v_fma_f32 v34, s18, v39, 1.0
  0ffc: v_mul_legacy_f32_e32 v24, v24, v24
  1000: v_fmac_f32_e32 v44, v38, v29
  1004: s_waitcnt lgkmcnt(0)
  1008: v_sub_f32_e64 v26, s2, s3
  1010: v_sub_f32_e32 v25, v31, v44
  1014: v_mul_legacy_f32_e32 v24, v24, v35
  1018: v_cmp_gt_f32_e64 s2, s6, 0
  1020: v_rcp_f32_e32 v26, v26
  1024: v_sub_f32_e64 v25, |v25|, s3
  102c: s_and_b32 s2, s1, s2
  1030: s_and_b32 s2, vcc_lo, s2
  1034: v_cmp_lt_f32_e32 vcc_lo, 0, v30
  1038: v_readfirstlane_b32 s3, v26
  103c: s_and_b32 s1, s3, 0x7fffffff
  1044: v_mov_b32_e32 v26, s1
  1048: v_cmp_class_f32_e64 s1, s3, 0x204
  1054: v_cndmask_b32_e64 v26, s3, v26, s1
  105c: v_cmp_ne_u32_e64 s1, 5, v28
  1064: v_mul_legacy_f32_e64 v25, v26, v25 clamp
  106c: s_and_b32 s2, s1, s2
  1070: v_cmp_eq_u32_e64 s1, 2, v28
  1078: s_and_b32 vcc_lo, vcc_lo, s2
  107c: v_mul_legacy_f32_e32 v24, v24, v25
  1080: v_mul_legacy_f32_e32 v24, v24, v34
  1084: v_cndmask_b32_e32 v24, v35, v24, vcc_lo
  1088: s_or_b32 vcc_lo, s0, s1
  108c: s_and_saveexec_b32 s2, vcc_lo
  1090: s_cbranch_execz 10                                   ; -> L_10bc
  1094: s_buffer_load_dwordx2 s[0:1], s[60:63], 0x190
  109c: v_sub_f32_e32 v25, 1.0, v27
  10a0: s_waitcnt lgkmcnt(0)
  10a4: v_fma_f32 v25, s1, v25, v27
  10ac: v_cmp_gt_f32_e64 s0, s0, 0
  10b4: v_cndmask_b32_e64 v27, v27, v25, s0
L_10bc:
  10bc: s_mov_b32 exec_lo, s2
  10c0: s_buffer_load_dword s1, s[60:63], 0x1e8
  10c8: v_mov_b32_e32 v36, 1
  10cc: s_mov_b32 s0, exec_lo
  10d0: s_waitcnt lgkmcnt(0)
  10d4: v_mul_legacy_f32_e32 v35, s1, v27
  10d8: v_cmpx_gt_f32_e32 0.5, v40
  10dc: v_mul_legacy_f32_e32 v24, 0x41800000, v24            ; 0x41800000=16f
  10e4: v_mul_legacy_f32_e32 v24, v24, v27
  10e8: v_mul_legacy_f32_e32 v24, s1, v24
  10ec: v_max_f32_e32 v24, 1.0, v24
  10f0: v_cvt_i32_f32_e32 v24, v24
  10f4: v_min_i32_e32 v36, v24, v37
  10f8: s_mov_b32 exec_lo, s0
  10fc: v_mov_b32_e32 v24, s41
  1100: v_sqrt_f32_e32 v39, v41
  1104: v_cndmask_b32_e32 v27, s40, v24, vcc_lo
  1108: v_cmp_lt_f32_e32 vcc_lo, 1.0, v41
  110c: v_sqrt_f32_e32 v26, v43
  1110: v_min_i32_e32 v24, v27, v36
  1114: v_cndmask_b32_e32 v25, v41, v39, vcc_lo
  1118: v_cmp_lt_f32_e32 vcc_lo, 1.0, v43
  111c: v_sqrt_f32_e32 v27, v42
  1120: v_cvt_f32_i32_e32 v24, v24
  1124: v_cndmask_b32_e32 v26, v43, v26, vcc_lo
  1128: v_cmp_lt_f32_e32 vcc_lo, 1.0, v42
  112c: v_sqrt_f32_e32 v28, v22
  1130: v_rcp_iflag_f32_e32 v24, v24
  1134: v_cndmask_b32_e32 v27, v42, v27, vcc_lo
  1138: v_cmp_lt_f32_e32 vcc_lo, 1.0, v22
  113c: v_sqrt_f32_e32 v30, v21
  1140: v_cndmask_b32_e32 v39, v22, v28, vcc_lo
  1144: v_cmp_lt_f32_e32 vcc_lo, 1.0, v21
  1148: v_sqrt_f32_e32 v31, v20
  114c: v_sub_f32_e32 v34, 1.0, v24
  1150: v_sub_f32_e32 v25, v25, v39
  1154: v_cndmask_b32_e32 v43, v21, v30, vcc_lo
  1158: v_cmp_lt_f32_e32 vcc_lo, 1.0, v20
  115c: v_fmac_f32_e32 v39, v25, v34
  1160: v_sub_f32_e32 v24, v26, v43
  1164: v_cndmask_b32_e32 v20, v20, v31, vcc_lo
  1168: v_cmp_lt_f32_e32 vcc_lo, 1.0, v39
  116c: v_fmac_f32_e32 v43, v24, v34
  1170: v_sub_f32_e32 v27, v27, v20
  1174: v_mul_legacy_f32_e32 v24, v39, v39
  1178: v_mul_legacy_f32_e32 v25, v43, v43
  117c: v_fmac_f32_e32 v20, v27, v34
  1180: v_cndmask_b32_e32 v22, v39, v24, vcc_lo
  1184: v_cmp_lt_f32_e32 vcc_lo, 1.0, v43
  1188: v_sub_f32_e32 v39, 0, v32
  118c: v_mul_legacy_f32_e32 v26, v20, v20
  1190: v_cndmask_b32_e32 v21, v43, v25, vcc_lo
  1194: v_cmp_lt_f32_e32 vcc_lo, 1.0, v20
  1198: v_cndmask_b32_e32 v20, v20, v26, vcc_lo
L_119c:
  119c: s_mov_b32 exec_lo, s7
  11a0: s_branch 5                                           ; -> L_11b8
L_11a4:
  11a4: v_mov_b32_e32 v29, v33
  11a8: v_mov_b32_e32 v23, v33
  11ac: v_mov_b32_e32 v11, v33
  11b0: v_mov_b32_e32 v34, v33
  11b4: s_nop 0
L_11b8:
  11b8: s_load_dwordx8 s[8:15], s[72:73], 0x100
  11c0: v_mul_legacy_f32_e32 v26, s75, v20
  11c4: v_mul_legacy_f32_e32 v25, s75, v21
  11c8: v_mul_legacy_f32_e32 v24, s75, v22
  11cc: s_cmp_eq_u32 s51, 0
  11d0: s_waitcnt lgkmcnt(0)
  11d4: image_load v20, v[0:1], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  11dc: s_waitcnt vmcnt(0)
  11e0: v_lshrrev_b32_e32 v21, 2, v20
  11e4: v_and_b32_e32 v21, 1, v21
  11e8: v_cmp_eq_u32_e32 vcc_lo, 1, v21
  11ec: s_cbranch_scc1 36                                    ; -> L_1280
  11f0: v_med3_f32 v21, v24, 0, 0x477f8000                   ; 0x477f8000=65408f
  11fc: v_med3_f32 v22, v25, 0, 0x477f8000                   ; 0x477f8000=65408f
  1208: v_med3_f32 v24, v26, 0, 0x477f8000                   ; 0x477f8000=65408f
  1214: s_load_dwordx8 s[8:15], s[72:73], 0x2e0
  121c: v_max3_f32 v25, 0x37800000, v21, v22                 ; 0x37800000=1.525879e-05f
  1228: v_max_f32_e32 v25, v25, v24
  122c: v_add_nc_u32_e32 v25, 0x7804000, v25
  1234: v_and_b32_e32 v27, 0x7f800000, v25
  123c: v_add_f32_e32 v22, v27, v22
  1240: v_add_f32_e32 v21, v27, v21
  1244: v_add_f32_e32 v24, v27, v24
  1248: v_lshl_add_u32 v26, v27, 4, 0x10000000               ; 0x10000000=f16(0,0.00048828)
  1254: v_lshlrev_b32_e32 v22, 9, v22
  1258: v_and_b32_e32 v21, 0x1ff, v21
  1260: v_lshl_or_b32 v24, v24, 18, v26
  1268: v_or3_b32 v24, v24, v22, v21
  1270: v_mov_b32_e32 v25, v24
  1274: v_mov_b32_e32 v26, v24
  1278: v_mov_b32_e32 v27, v24
  127c: s_branch 4                                           ; -> L_1290
L_1280:
  1280: s_load_dwordx8 s[8:15], s[72:73], 0x2c0
  1288: v_mov_b32_e32 v27, 0
  128c: s_nop 0
L_1290:
  1290: s_buffer_load_dwordx8 s[16:23], s[60:63], 0x150
  1298: s_buffer_load_dwordx4 s[0:3], s[60:63], 0x170
  12a0: v_fma_f32 v21, v7, -2.0, 1.0
  12a8: s_waitcnt lgkmcnt(0)
  12ac: image_store v[24:27], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  12b4: v_fma_f32 v22, v6, 2.0, -1.0
  12bc: v_mul_legacy_f32_e32 v37, v18, v18
  12c0: v_add_f32_e64 v27, |v13|, |v12|
  12c8: v_mul_legacy_f32_e32 v16, 0x3edb6db8, v16            ; 0x3edb6db8=0.4285715f
  12d0: s_load_dwordx8 s[8:15], s[4:5], 0xa00
  12d8: s_load_dwordx4 s[68:71], s[4:5], 0xf00
  12e0: v_fmac_f32_e32 v37, v19, v19
  12e4: v_add_f32_e64 v27, v27, |v17|
  12ec: v_cvt_u32_f32_e32 v16, v16
  12f0: v_mov_b32_e32 v38, 0
  12f4: v_fmac_f32_e32 v37, v14, v14
  12f8: v_rcp_f32_e32 v27, v27
  12fc: v_lshlrev_b32_e32 v16, 4, v16
  1300: v_fma_f32 v24, s21, v21, s22
  1308: v_fma_f32 v25, s17, v21, s18
  1310: v_fma_f32 v21, s1, v21, s2
  1318: v_fmac_f32_e32 v24, s20, v22
  131c: v_fmac_f32_e32 v25, s16, v22
  1320: v_fmac_f32_e32 v21, s0, v22
  1324: v_mul_legacy_f32_e32 v28, v13, v27
  1328: s_load_dwordx8 s[16:23], s[72:73], 0x220
  1330: v_mul_legacy_f32_e32 v24, v39, v24
  1334: v_mul_legacy_f32_e32 v22, v39, v25
  1338: v_mul_legacy_f32_e32 v31, v39, v21
  133c: v_rsq_f32_e32 v21, v37
  1340: s_load_dwordx8 s[40:47], s[72:73], 0x240
  1348: v_mul_legacy_f32_e32 v25, v24, v24
  134c: s_load_dwordx8 s[48:55], s[72:73], 0x200
  1354: v_mul_legacy_f32_e64 v17, v17, -v27 clamp
  135c: v_cmp_le_f32_e64 s0, 0, v28
  1364: v_fmac_f32_e32 v25, v22, v22
  1368: v_mul_legacy_f32_e32 v19, v21, v19
  136c: v_mul_legacy_f32_e64 v37, v21, -v18
  1374: v_fmac_f32_e32 v25, v31, v31
  1378: v_mul_legacy_f32_e32 v39, v21, v14
  137c: v_cndmask_b32_e64 v30, -v17, v17, s0
  1384: v_rsq_f32_e32 v25, v25
  1388: v_fmac_f32_e32 v30, v13, v27
  138c: v_mul_legacy_f32_e32 v24, v25, v24
  1390: v_mul_legacy_f32_e32 v22, v25, v22
  1394: v_mul_legacy_f32_e32 v21, v25, v31
  1398: v_cndmask_b32_e64 v31, 1.0, -1.0, vcc_lo
  13a0: v_mul_legacy_f32_e32 v19, v19, v24
  13a4: v_mul_legacy_f32_e32 v24, v12, v27
  13a8: v_mul_legacy_f32_e32 v14, v31, v10
  13ac: v_fma_f32 v18, v37, v22, -v19
  13b4: v_cmp_le_f32_e64 s1, 0, v24
  13bc: v_lshlrev_b32_e32 v22, 6, v15
  13c0: v_min_i32_e32 v19, 15, v36
  13c4: v_mov_b32_e32 v15, v14
  13c8: v_fmac_f32_e64 v18, -v39, v21
  13d0: v_cndmask_b32_e64 v42, -v17, v17, s1
  13d8: v_mov_b32_e32 v39, 0
  13dc: v_or3_b32 v24, v22, v16, v19
  13e4: v_mov_b32_e32 v17, v14
  13e8: v_add_f32_e32 v10, 0xbf7eb852, v18                   ; 0xbf7eb852=-0.995f
  13f0: v_fmac_f32_e32 v42, v12, v27
  13f4: v_mov_b32_e32 v16, v14
  13f8: v_mov_b32_e32 v27, v24
  13fc: v_mov_b32_e32 v26, v24
  1400: v_mul_legacy_f32_e64 v10, 0x4348000d, v10 clamp      ; 0x4348000d=200.0002f
  140c: v_mov_b32_e32 v25, v24
  1410: v_fma_f32 v36, v42, 0.5, 0.5
  1418: v_fma_f32 v37, v30, 0.5, 0.5
  1420: s_waitcnt lgkmcnt(0)
  1424: image_store v[14:17], v[0:1], s[48:55] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  142c: image_store v[36:39], v[0:1], s[40:47] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1434: image_store v[24:27], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  143c: v_nop
  1440: s_and_saveexec_b32 s20, vcc_lo
  1444: s_cbranch_execz 0xbe                                 ; -> L_1740
  1448: s_load_dwordx8 s[0:7], s[72:73], 0x160
  1450: v_mov_b32_e32 v15, 0
  1454: s_mov_b32 s21, exec_lo
  1458: s_waitcnt lgkmcnt(0)
  145c: image_load v[12:14], v[0:1], s[0:7] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1464: image_load v15, v15, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  146c: v_nop
  1470: s_buffer_load_dword s0, s[68:71], 0x90
  1478: s_waitcnt vmcnt(1)
  147c: v_mul_legacy_f32_e32 v13, s74, v13
  1480: v_mul_legacy_f32_e32 v16, s74, v12
  1484: v_mul_legacy_f32_e32 v18, s74, v14
  1488: s_waitcnt vmcnt(0), lgkmcnt(0)
  148c: v_mul_legacy_f32_e32 v42, s0, v15
  1490: v_mul_legacy_f32_e32 v17, 0x3f372474, v13            ; 0x3f372474=0.7154f
  1498: v_fmac_f32_e32 v17, 0x3e59999a, v16                  ; 0x3e59999a=0.2125f
  14a0: v_fmac_f32_e32 v17, 0x3d93a92a, v18                  ; 0x3d93a92a=0.0721f
  14a8: v_fma_f32 v14, v42, v17, 1.0
  14b0: v_rcp_f32_e32 v19, v14
  14b4: v_mul_legacy_f32_e32 v14, v19, v13
  14b8: v_mul_legacy_f32_e32 v15, v19, v16
  14bc: v_mul_legacy_f32_e32 v13, v19, v18
  14c0: v_cmpx_lt_f32_e32 0, v34
  14c4: s_cbranch_execz 84                                   ; -> L_1618
  14c8: s_load_dwordx8 s[0:7], s[72:73], 0xa0
  14d0: s_movk_i32 s40, 0x92
  14d4: s_mov_b32 s41, 0xc00000
  14dc: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  14e4: s_mov_b32 s43, 0
  14e8: v_cmp_lt_f32_e32 vcc_lo, 0, v11
  14ec: s_waitcnt lgkmcnt(0)
  14f0: image_gather4_lz v[16:19], v[8:9], s[0:7], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  14f8: image_gather4_lz v[24:27], v[8:9], s[0:7], s[40:43] dmask:0x2 dim:SQ_RSRC_IMG_2D
  1500: image_gather4_lz v[36:39], v[8:9], s[0:7], s[40:43] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1508: v_cmp_lt_f32_e64 s0, 0, v23
  1510: v_cmp_lt_f32_e64 s2, 0, v33
  1518: v_cmp_lt_f32_e64 s1, 0, v29
  1520: s_waitcnt vmcnt(2)
  1524: v_cndmask_b32_e64 v18, 0, v18, s0
  152c: s_waitcnt vmcnt(1)
  1530: v_cndmask_b32_e64 v22, 0, v26, s0
  1538: v_cndmask_b32_e32 v41, 0, v19, vcc_lo
  153c: v_cndmask_b32_e32 v21, 0, v27, vcc_lo
  1540: s_waitcnt vmcnt(0)
  1544: v_cndmask_b32_e64 v38, 0, v38, s0
  154c: v_mul_legacy_f32_e32 v18, v18, v23
  1550: v_mul_legacy_f32_e32 v22, v22, v23
  1554: v_cndmask_b32_e64 v19, 0, v17, s2
  155c: s_buffer_load_dword s0, s[64:67], null
  1564: v_cndmask_b32_e64 v27, 0, v25, s2
  156c: v_fmac_f32_e32 v18, v41, v11
  1570: v_fmac_f32_e32 v22, v21, v11
  1574: v_cndmask_b32_e32 v26, 0, v39, vcc_lo
  1578: v_cndmask_b32_e64 v24, 0, v24, s1
  1580: v_cndmask_b32_e64 v30, 0, v37, s2
  1588: v_fmac_f32_e32 v18, v19, v33
  158c: v_mul_legacy_f32_e32 v19, v38, v23
  1590: v_fmac_f32_e32 v22, v27, v33
  1594: v_cndmask_b32_e64 v16, 0, v16, s1
  159c: v_cndmask_b32_e64 v28, 0, v36, s1
  15a4: v_mul_legacy_f32_e32 v21, v34, v35
  15a8: v_fmac_f32_e32 v19, v26, v11
  15ac: v_fmac_f32_e32 v22, v24, v29
  15b0: v_fmac_f32_e32 v18, v16, v29
  15b4: v_mul_legacy_f32_e32 v21, v21, v10
  15b8: v_fmac_f32_e32 v19, v30, v33
  15bc: s_waitcnt lgkmcnt(0)
  15c0: v_mul_legacy_f32_e32 v16, s0, v22
  15c4: v_mul_legacy_f32_e32 v18, s0, v18
  15c8: v_fmac_f32_e32 v19, v28, v29
  15cc: v_mul_legacy_f32_e32 v22, s0, v19
  15d0: v_mul_legacy_f32_e32 v19, 0x3f372474, v16            ; 0x3f372474=0.7154f
  15d8: v_fmac_f32_e32 v19, 0x3e59999a, v18                  ; 0x3e59999a=0.2125f
  15e0: v_fmac_f32_e32 v19, 0x3d93a92a, v22                  ; 0x3d93a92a=0.0721f
  15e8: v_fma_f32 v19, v19, v42, 1.0
  15f0: v_rcp_f32_e32 v19, v19
  15f4: v_fma_f32 v18, v18, v19, -v15
  15fc: v_fma_f32 v16, v16, v19, -v14
  1604: v_fma_f32 v19, v22, v19, -v13
  160c: v_fmac_f32_e32 v15, v18, v21
  1610: v_fmac_f32_e32 v14, v16, v21
  1614: v_fmac_f32_e32 v13, v19, v21
L_1618:
  1618: s_mov_b32 exec_lo, s21
  161c: v_mul_legacy_f32_e32 v16, 0x3f372474, v14            ; 0x3f372474=0.7154f
  1624: s_buffer_load_dword s0, s[68:71], 0x2a0
  162c: v_fmac_f32_e32 v16, 0x3e59999a, v15                  ; 0x3e59999a=0.2125f
  1634: v_fmac_f32_e32 v16, 0x3d93a92a, v13                  ; 0x3d93a92a=0.0721f
  163c: v_fma_f32 v12, -v16, v42, 1.0
  1644: v_rcp_f32_e32 v12, v12
  1648: s_waitcnt lgkmcnt(0)
  164c: s_cmp_eq_u32 s0, 0
  1650: v_mul_legacy_f32_e32 v15, v12, v15
  1654: v_mul_legacy_f32_e32 v14, v12, v14
  1658: v_mul_legacy_f32_e32 v16, v12, v13
  165c: v_mul_legacy_f32_e32 v12, s75, v15
  1660: v_mul_legacy_f32_e32 v13, s75, v14
  1664: v_mul_legacy_f32_e32 v14, s75, v16
  1668: s_cbranch_scc1 40                                    ; -> L_170c
  166c: v_med3_f32 v15, v12, 0, 0x477f8000                   ; 0x477f8000=65408f
  1678: v_med3_f32 v16, v13, 0, 0x477f8000                   ; 0x477f8000=65408f
  1684: v_med3_f32 v17, v14, 0, 0x477f8000                   ; 0x477f8000=65408f
  1690: s_load_dwordx8 s[0:7], s[72:73], 0x260
  1698: v_max3_f32 v18, 0x37800000, v15, v16                 ; 0x37800000=1.525879e-05f
  16a4: v_max_f32_e32 v18, v18, v17
  16a8: v_add_nc_u32_e32 v18, 0x7804000, v18
  16b0: v_and_b32_e32 v18, 0x7f800000, v18
  16b8: v_add_f32_e32 v16, v18, v16
  16bc: v_add_f32_e32 v15, v18, v15
  16c0: v_add_f32_e32 v17, v18, v17
  16c4: v_lshl_add_u32 v19, v18, 4, 0x10000000               ; 0x10000000=f16(0,0.00048828)
  16d0: v_lshlrev_b32_e32 v16, 9, v16
  16d4: v_and_b32_e32 v15, 0x1ff, v15
  16dc: v_lshl_or_b32 v17, v17, 18, v19
  16e4: v_or3_b32 v16, v17, v16, v15
  16ec: v_mov_b32_e32 v15, 0
  16f0: v_mov_b32_e32 v17, v16
  16f4: v_mov_b32_e32 v18, v16
  16f8: v_mov_b32_e32 v19, v16
  16fc: s_waitcnt lgkmcnt(0)
  1700: image_store v[16:19], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1708: s_branch 7                                           ; -> L_1728
L_170c:
  170c: s_load_dwordx8 s[0:7], s[72:73], 0x320
  1714: v_mov_b32_e32 v15, 0
  1718: s_waitcnt lgkmcnt(0)
  171c: image_store v[12:15], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1724: s_nop 0
L_1728:
  1728: v_nop
  172c: s_load_dwordx8 s[0:7], s[72:73], 0x300
  1734: s_waitcnt lgkmcnt(0)
  1738: image_store v[12:15], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1740:
  1740: s_mov_b32 exec_lo, s20
  1744: v_and_b32_e32 v12, 8, v20
  1748: s_mov_b32 s20, exec_lo
  174c: v_cmpx_eq_u32_e32 0, v12
  1750: s_cbranch_execz 43                                   ; -> L_1800
  1754: s_buffer_load_dword s0, s[68:71], 0x2a0
  175c: s_waitcnt lgkmcnt(0)
  1760: s_cmp_eq_u32 s0, 0
  1764: s_cbranch_scc1 31                                    ; -> L_17e4
  1768: v_med3_f32 v8, 0, 0, 0x477f8000                      ; 0x477f8000=65408f
  1774: v_max3_f32 v9, 0x37800000, v8, v8                    ; 0x37800000=1.525879e-05f
  1780: v_max_f32_e32 v9, v8, v9
  1784: v_readfirstlane_b32 s0, v9
  1788: s_add_i32 s0, s0, 0x7804000
  1790: s_and_b32 s1, s0, 0x7f800000
  1798: v_add_f32_e32 v8, s1, v8
  179c: s_lshl_b32 s1, s1, 4
  17a0: s_add_i32 s1, s1, 0x10000000                         ; 0x10000000=f16(0,0.00048828)
  17a8: v_readfirstlane_b32 s0, v8
  17ac: s_lshl_b32 s3, s0, 18
  17b0: s_lshl_b32 s2, s0, 9
  17b4: s_or_b32 s1, s3, s1
  17b8: s_and_b32 s0, s0, 0x1ff
  17c0: s_or_b32 s1, s1, s2
  17c4: s_or_b32 s0, s1, s0
  17c8: v_mov_b32_e32 v8, s0
  17cc: v_mov_b32_e32 v9, s0
  17d0: v_mov_b32_e32 v10, s0
  17d4: v_mov_b32_e32 v11, s0
  17d8: image_store v[8:11], v[0:1], s[32:39] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  17e0: s_branch 7                                           ; -> L_1800
L_17e4:
  17e4: v_mov_b32_e32 v8, 0
  17e8: v_mov_b32_e32 v9, 0
  17ec: v_mov_b32_e32 v10, 0
  17f0: v_mov_b32_e32 v11, 0
  17f4: image_store v[8:11], v[0:1], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  17fc: s_nop 0
L_1800:
  1800: s_andn2_b32 exec_lo, s20, exec_lo
  1804: s_cbranch_execz 0xd0                                 ; -> L_1b48
  1808: s_load_dwordx8 s[0:7], s[72:73], 96
  1810: s_mov_b32 s21, exec_lo
  1814: s_waitcnt lgkmcnt(0)
  1818: image_load v[13:15], v[0:1], s[0:7] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1820: s_waitcnt vmcnt(0)
  1824: v_mul_legacy_f32_e32 v12, s74, v14
  1828: v_mul_legacy_f32_e32 v13, s74, v13
  182c: v_mul_legacy_f32_e32 v14, s74, v15
  1830: v_cmpx_lt_f32_e32 0, v34
  1834: s_cbranch_execz 0x94                                 ; -> L_1a88
  1838: s_load_dwordx8 s[0:7], s[72:73], 0x1a0
  1840: s_mov_b32 s43, 0
  1844: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  184c: s_mov_b32 s41, 0xc00000
  1854: s_movk_i32 s40, 0x92
  1858: s_waitcnt lgkmcnt(0)
  185c: image_gather4_lz v[36:39], v[8:9], s[0:7], s[40:43] dmask:0x2 dim:SQ_RSRC_IMG_2D
  1864: image_gather4_lz v[19:22], v[8:9], s[0:7], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  186c: image_gather4_lz v[24:27], v[8:9], s[0:7], s[40:43] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1874: v_mov_b32_e32 v8, 0
  1878: s_buffer_load_dword s1, s[68:71], 0x90
  1880: image_load v8, v8, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  1888: s_waitcnt vmcnt(2)
  188c: v_add_f32_e32 v9, v38, v21
  1890: v_add_f32_e32 v28, v39, v22
  1894: v_add_f32_e32 v15, v37, v20
  1898: v_add_f32_e32 v31, v36, v19
  189c: s_waitcnt vmcnt(1)
  18a0: v_add_f32_e32 v9, v9, v26
  18a4: v_add_f32_e32 v28, v28, v27
  18a8: v_add_f32_e32 v31, v31, v24
  18ac: v_cmp_lt_f32_e32 vcc_lo, 0, v9
  18b0: v_add_f32_e32 v9, v15, v25
  18b4: v_cndmask_b32_e64 v30, 0, 1.0, vcc_lo
  18bc: v_cmp_lt_f32_e32 vcc_lo, 0, v28
  18c0: v_mul_legacy_f32_e32 v23, v30, v23
  18c4: v_cndmask_b32_e64 v28, 0, 1.0, vcc_lo
  18cc: v_cmp_lt_f32_e32 vcc_lo, 0, v9
  18d0: v_mul_legacy_f32_e32 v32, v28, v11
  18d4: v_cndmask_b32_e64 v15, 0, 1.0, vcc_lo
  18dc: v_cmp_lt_f32_e32 vcc_lo, 0, v23
  18e0: v_cmp_lt_f32_e64 s0, 0, v32
  18e8: v_mul_legacy_f32_e32 v30, v15, v33
  18ec: v_cndmask_b32_e32 v17, 0, v38, vcc_lo
  18f0: v_cndmask_b32_e32 v21, 0, v21, vcc_lo
  18f4: v_cndmask_b32_e32 v26, 0, v26, vcc_lo
  18f8: v_cndmask_b32_e64 v39, 0, v39, s0
  1900: v_cmp_lt_f32_e32 vcc_lo, 0, v30
  1904: v_mul_legacy_f32_e32 v17, v17, v23
  1908: v_cndmask_b32_e64 v15, 0, v22, s0
  1910: v_mul_legacy_f32_e32 v21, v21, v23
  1914: v_mul_legacy_f32_e32 v33, v26, v23
  1918: v_cndmask_b32_e64 v27, 0, v27, s0
  1920: v_cmp_lt_f32_e64 s0, 0, v31
  1928: v_cndmask_b32_e32 v16, 0, v37, vcc_lo
  192c: v_fmac_f32_e32 v17, v39, v32
  1930: v_cndmask_b32_e32 v20, 0, v20, vcc_lo
  1934: v_fmac_f32_e32 v21, v15, v32
  1938: v_cndmask_b32_e64 v31, 0, 1.0, s0
  1940: v_fmac_f32_e32 v33, v27, v32
  1944: v_cndmask_b32_e32 v43, 0, v25, vcc_lo
  1948: v_fmac_f32_e32 v17, v16, v30
  194c: v_mul_legacy_f32_e32 v16, 0x3f372474, v12            ; 0x3f372474=0.7154f
  1954: v_mul_legacy_f32_e32 v18, v31, v29
  1958: v_fmac_f32_e32 v21, v20, v30
  195c: v_fmac_f32_e32 v33, v43, v30
  1960: v_fmac_f32_e32 v23, v28, v11
  1964: v_fmac_f32_e32 v30, v31, v29
  1968: v_fmac_f32_e32 v16, 0x3e59999a, v13                  ; 0x3e59999a=0.2125f
  1970: v_cmp_lt_f32_e32 vcc_lo, 0, v18
  1974: s_waitcnt vmcnt(0), lgkmcnt(0)
  1978: v_mul_legacy_f32_e32 v27, s1, v8
  197c: v_add_f32_e32 v9, v23, v30
  1980: v_fmac_f32_e32 v16, 0x3d93a92a, v14                  ; 0x3d93a92a=0.0721f
  1988: v_cndmask_b32_e32 v11, 0, v19, vcc_lo
  198c: v_cndmask_b32_e32 v15, 0, v36, vcc_lo
  1990: v_cndmask_b32_e32 v19, 0, v24, vcc_lo
  1994: v_rcp_f32_e32 v23, v9
  1998: v_fma_f32 v16, v27, v16, 1.0
  19a0: v_fmac_f32_e32 v21, v11, v18
  19a4: v_fmac_f32_e32 v17, v15, v18
  19a8: v_fmac_f32_e32 v33, v19, v18
  19ac: v_rcp_f32_e32 v31, v16
  19b0: v_mul_legacy_f32_e32 v15, v21, v23
  19b4: v_mul_legacy_f32_e32 v17, v17, v23
  19b8: v_mul_legacy_f32_e32 v16, v33, v23
  19bc: v_cmp_lt_f32_e64 s0, 0, v15
  19c4: v_cmp_lt_f32_e32 vcc_lo, 0, v17
  19c8: v_cmp_lt_f32_e64 s1, 0, v16
  19d0: v_mul_legacy_f32_e32 v19, v31, v14
  19d4: v_mul_legacy_f32_e32 v11, v31, v12
  19d8: v_mul_legacy_f32_e32 v21, v31, v13
  19dc: s_or_b32 s0, s0, vcc_lo
  19e0: s_or_b32 s0, s0, s1
  19e4: s_and_saveexec_b32 s0, s0
  19e8: s_cbranch_execz 26                                   ; -> L_1a54
  19ec: s_buffer_load_dword s1, s[64:67], null
  19f4: v_mul_legacy_f32_e32 v13, v34, v35
  19f8: v_mul_legacy_f32_e32 v10, v13, v10
  19fc: s_waitcnt lgkmcnt(0)
  1a00: v_mul_legacy_f32_e32 v13, s1, v17
  1a04: v_mul_legacy_f32_e32 v15, s1, v15
  1a08: v_mul_legacy_f32_e32 v16, s1, v16
  1a0c: v_mul_legacy_f32_e32 v14, 0x3f372474, v13            ; 0x3f372474=0.7154f
  1a14: v_fmac_f32_e32 v14, 0x3e59999a, v15                  ; 0x3e59999a=0.2125f
  1a1c: v_fmac_f32_e32 v14, 0x3d93a92a, v16                  ; 0x3d93a92a=0.0721f
  1a24: v_fma_f32 v14, v14, v27, 1.0
  1a2c: v_rcp_f32_e32 v14, v14
  1a30: v_fma_f32 v13, v13, v14, -v11
  1a38: v_fma_f32 v15, v15, v14, -v21
  1a40: v_fmac_f32_e32 v11, v13, v10
  1a44: v_fma_f32 v13, v16, v14, -v19
  1a4c: v_fmac_f32_e32 v21, v15, v10
  1a50: v_fmac_f32_e32 v19, v13, v10
L_1a54:
  1a54: s_mov_b32 exec_lo, s0
  1a58: v_mul_legacy_f32_e32 v10, 0x3f372474, v11            ; 0x3f372474=0.7154f
  1a60: v_fmac_f32_e32 v10, 0x3e59999a, v21                  ; 0x3e59999a=0.2125f
  1a68: v_fmac_f32_e32 v10, 0x3d93a92a, v19                  ; 0x3d93a92a=0.0721f
  1a70: v_fma_f32 v8, -v10, v27, 1.0
  1a78: v_rcp_f32_e32 v8, v8
  1a7c: v_mul_legacy_f32_e32 v13, v8, v21
  1a80: v_mul_legacy_f32_e32 v12, v8, v11
  1a84: v_mul_legacy_f32_e32 v14, v8, v19
L_1a88:
  1a88: s_mov_b32 exec_lo, s21
  1a8c: s_buffer_load_dword s0, s[68:71], 0x2a0
  1a94: v_mul_legacy_f32_e32 v8, s75, v13
  1a98: v_mul_legacy_f32_e32 v9, s75, v12
  1a9c: v_mul_legacy_f32_e32 v10, s75, v14
  1aa0: s_waitcnt lgkmcnt(0)
  1aa4: s_cmp_eq_u32 s0, 0
  1aa8: s_cbranch_scc1 36                                    ; -> L_1b3c
  1aac: v_med3_f32 v8, v8, 0, 0x477f8000                     ; 0x477f8000=65408f
  1ab8: v_med3_f32 v9, v9, 0, 0x477f8000                     ; 0x477f8000=65408f
  1ac4: v_med3_f32 v10, v10, 0, 0x477f8000                   ; 0x477f8000=65408f
  1ad0: v_max3_f32 v11, 0x37800000, v8, v9                   ; 0x37800000=1.525879e-05f
  1adc: v_max_f32_e32 v11, v11, v10
  1ae0: v_add_nc_u32_e32 v11, 0x7804000, v11
  1ae8: v_and_b32_e32 v11, 0x7f800000, v11
  1af0: v_add_f32_e32 v9, v11, v9
  1af4: v_add_f32_e32 v8, v11, v8
  1af8: v_add_f32_e32 v10, v11, v10
  1afc: v_lshl_add_u32 v12, v11, 4, 0x10000000               ; 0x10000000=f16(0,0.00048828)
  1b08: v_lshlrev_b32_e32 v9, 9, v9
  1b0c: v_and_b32_e32 v8, 0x1ff, v8
  1b14: v_lshl_or_b32 v10, v10, 18, v12
  1b1c: v_or3_b32 v8, v10, v9, v8
  1b24: v_mov_b32_e32 v9, v8
  1b28: v_mov_b32_e32 v10, v8
  1b2c: v_mov_b32_e32 v11, v8
  1b30: image_store v[8:11], v[0:1], s[32:39] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1b38: s_branch 3                                           ; -> L_1b48
L_1b3c:
  1b3c: v_mov_b32_e32 v11, 0
  1b40: image_store v[8:11], v[0:1], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1b48:
  1b48: s_mov_b32 exec_lo, s20
  1b4c: v_or_b32_e32 v8, v1, v0
  1b50: s_mov_b32 s8, exec_lo
  1b54: v_and_b32_e32 v8, 1, v8
  1b58: v_cmpx_eq_u32_e32 0, v8
  1b5c: s_cbranch_execz 98                                   ; -> L_1ce8
  1b60: s_load_dwordx8 s[0:7], s[72:73], 0x180
  1b68: v_lshrrev_b32_e32 v0, 1, v0
  1b6c: v_lshrrev_b32_e32 v1, 1, v1
  1b70: v_max_f32_e64 v9, v6, v6 clamp
  1b78: v_max_f32_e64 v10, v7, v7 clamp
  1b80: v_cmp_eq_f32_e32 vcc_lo, v9, v6
  1b84: s_waitcnt lgkmcnt(0)
  1b88: image_load v0, v[0:1], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1b90: v_cmp_eq_f32_e64 s0, v10, v7
  1b98: s_and_b32 s0, vcc_lo, s0
  1b9c: s_waitcnt vmcnt(0)
  1ba0: v_and_b32_e32 v1, 63, v0
  1ba4: v_bfe_u32 v8, v0, 6, 5
  1bac: v_bfe_u32 v0, v0, 11, 5
  1bb4: v_cvt_f32_ubyte0_e32 v1, v1
  1bb8: v_cvt_f32_ubyte0_e32 v8, v8
  1bbc: v_cvt_f32_ubyte0_e32 v11, v0
  1bc0: v_mul_legacy_f32_e64 v0, 0x3c820821, v1 clamp        ; 0x3c820821=0.01587302f
  1bcc: v_mul_legacy_f32_e64 v15, 0x3d042108, v8 clamp       ; 0x3d042108=0.03225806f
  1bd8: v_mul_legacy_f32_e64 v1, 0x3d042108, v11 clamp       ; 0x3d042108=0.03225806f
  1be4: s_and_saveexec_b32 s9, s0
  1be8: s_cbranch_execz 35                                   ; -> L_1c78
  1bec: s_load_dwordx8 s[0:7], s[72:73], 0x140
  1bf4: v_mul_legacy_f32_e32 v4, 0.5, v4
  1bf8: v_mul_legacy_f32_e32 v5, 0.5, v5
  1bfc: v_rndne_f32_e32 v4, v4
  1c00: v_rndne_f32_e32 v5, v5
  1c04: v_cvt_u32_f32_e32 v4, v4
  1c08: v_cvt_u32_f32_e32 v5, v5
  1c0c: s_waitcnt lgkmcnt(0)
  1c10: image_load v4, v[4:5], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1c18: s_waitcnt vmcnt(0)
  1c1c: v_bfe_u32 v5, v4, 6, 5
  1c24: v_bfe_u32 v7, v4, 11, 5
  1c2c: v_and_b32_e32 v4, 63, v4
  1c30: v_cvt_f32_ubyte0_e32 v5, v5
  1c34: v_cvt_f32_ubyte0_e32 v7, v7
  1c38: v_cvt_f32_ubyte0_e32 v4, v4
  1c3c: v_mul_legacy_f32_e64 v5, 0x3d042108, v5 clamp        ; 0x3d042108=0.03225806f
  1c48: v_mul_legacy_f32_e64 v7, 0x3d042108, v7 clamp        ; 0x3d042108=0.03225806f
  1c54: v_mul_legacy_f32_e64 v11, 0x3c820821, v4 clamp       ; 0x3c820821=0.01587302f
  1c60: v_sub_f32_e32 v5, v5, v15
  1c64: v_sub_f32_e32 v7, v7, v1
  1c68: v_sub_f32_e32 v11, v11, v0
  1c6c: v_fmac_f32_e32 v15, v5, v34
  1c70: v_fmac_f32_e32 v1, v7, v34
  1c74: v_fmac_f32_e32 v0, v11, v34
L_1c78:
  1c78: s_mov_b32 exec_lo, s9
  1c7c: v_max_f32_e64 v4, v15, v15 clamp
  1c84: v_max_f32_e64 v1, v1, v1 clamp
  1c8c: v_max_f32_e64 v0, v0, v0 clamp
  1c94: s_load_dwordx8 s[0:7], s[72:73], 0x340
  1c9c: v_mul_legacy_f32_e32 v4, 0x41f80000, v4              ; 0x41f80000=31f
  1ca4: v_mul_legacy_f32_e32 v1, 0x41f80000, v1              ; 0x41f80000=31f
  1cac: v_mul_legacy_f32_e32 v0, 0x427c0000, v0              ; 0x427c0000=63f
  1cb4: v_cvt_u32_f32_e32 v4, v4
  1cb8: v_cvt_u32_f32_e32 v1, v1
  1cbc: v_cvt_u32_f32_e32 v0, v0
  1cc0: v_lshlrev_b32_e32 v7, 6, v4
  1cc4: v_lshlrev_b32_e32 v1, 11, v1
  1cc8: v_or3_b32 v4, v7, v0, v1
  1cd0: v_mov_b32_e32 v5, v4
  1cd4: v_mov_b32_e32 v6, v4
  1cd8: v_mov_b32_e32 v7, v4
  1cdc: s_waitcnt lgkmcnt(0)
  1ce0: image_store v[4:7], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1ce8:
  1ce8: s_mov_b32 exec_lo, s8
L_1cec:
  1cec: s_andn2_b32 exec_lo, s76, exec_lo
  1cf0: s_cbranch_execz 59                                   ; -> L_1de0
  1cf4: s_buffer_load_dword s0, s[60:63], 44
  1cfc: s_waitcnt lgkmcnt(0)
  1d00: s_cmp_eq_u32 s0, 0
  1d04: s_cbranch_scc1 16                                    ; -> L_1d48
  1d08: s_load_dwordx8 s[0:7], s[72:73], 0x2e0
  1d10: s_mov_b32 s8, 0
  1d14: s_mov_b32 s9, 0
  1d18: s_mov_b32 s10, 0
  1d1c: s_mov_b32 s11, 0
  1d20: v_mov_b32_e32 v2, s8
  1d24: v_mov_b32_e32 v3, s9
  1d28: v_mov_b32_e32 v4, s10
  1d2c: v_mov_b32_e32 v5, s11
  1d30: s_waitcnt lgkmcnt(0)
  1d34: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1d3c: image_store v[2:5], v[0:1], s[32:39] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1d44: s_branch 16                                          ; -> L_1d88
L_1d48:
  1d48: s_load_dwordx8 s[0:7], s[72:73], 0x2c0
  1d50: s_mov_b32 s8, 0
  1d54: s_mov_b32 s9, 0
  1d58: s_mov_b32 s10, 0
  1d5c: s_mov_b32 s11, 0
  1d60: v_mov_b32_e32 v2, s8
  1d64: v_mov_b32_e32 v3, s9
  1d68: v_mov_b32_e32 v4, s10
  1d6c: v_mov_b32_e32 v5, s11
  1d70: s_waitcnt lgkmcnt(0)
  1d74: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1d7c: image_store v[2:5], v[0:1], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1d84: s_nop 0
L_1d88:
  1d88: s_buffer_load_dword s8, s[56:59], 56
  1d90: v_nop
  1d94: s_load_dwordx8 s[0:7], s[72:73], 0x200
  1d9c: s_waitcnt lgkmcnt(0)
  1da0: v_mov_b32_e32 v4, s8
  1da4: v_mov_b32_e32 v3, s8
  1da8: v_mov_b32_e32 v2, s8
  1dac: v_mov_b32_e32 v5, s8
  1db0: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1db8: v_nop
  1dbc: s_load_dwordx8 s[0:7], s[72:73], 0x240
  1dc4: v_mov_b32_e32 v2, 0
  1dc8: v_mov_b32_e32 v3, 0
  1dcc: v_mov_b32_e32 v4, 0
  1dd0: v_mov_b32_e32 v5, 0
  1dd4: s_waitcnt lgkmcnt(0)
  1dd8: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1de0:
  1de0: s_endpgm
