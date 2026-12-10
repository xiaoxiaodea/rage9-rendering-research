; ============================================================================
; SHADER: rtdirectionalshadows:CS_RTShadowTrace32TemporalHQ_OneOver8RPP_0c84ea88_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x132dc (78196B, header) | INSNS: 14341 | BAD: 0 | CONST_POOL: 64B
; ----------------------------------------------------------------------------
; USED RESOURCES (41 entries):
;   sampler root=immediate_sampler slot=21 sgpr=s0  tbl_off=0x000 (  0) reg=  7 stride=0 dw=4
;   sampler root=immediate_sampler slot=18 sgpr=s0  tbl_off=0x000 (  0) reg=  4 stride=0 dw=4
;   sampler root=immediate_sampler slot=19 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=347 stride=68 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg= 64 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x028 ( 40) reg=213 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x040 ( 64) reg=340 stride=116 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x050 ( 80) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x078 (120) reg=214 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x090 (144) reg= 37 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x098 (152) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a0 (160) reg= 93 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a8 (168) reg=351 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg=217 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c8 (200) reg=209 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f0 (240) reg=204 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x110 (272) reg=206 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x120 (288) reg=211 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x138 (312) reg= 33 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x150 (336) reg= 60 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x158 (344) reg=207 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1a0 (416) reg=205 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1d0 (464) reg=208 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1d8 (472) reg= 49 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x210 (528) reg=  5 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x230 (560) reg= 33 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 10 stride=340 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=356 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=355 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=366 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=364 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=365 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=363 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 46 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg= 45 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg= 44 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg= 18 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x078 (120) reg= 17 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=22 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=22 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=293 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=347 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=361 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=216 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=213 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=359 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=218 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=365 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=356 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=355 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=386 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=366 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=364 tbl_off=0x030
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s84, exec_lo
  0018: s_wqm_b32 exec_lo, exec_lo
  001c: s_mov_b32 s80, s5
  0020: s_mov_b32 s81, 0
  0024: v_lshl_add_u32 v6, s7, 3, v0
  002c: s_load_dwordx8 s[12:19], s[80:81], 0x140
  0034: v_lshl_add_u32 v11, s8, 2, v1
  003c: s_mov_b32 s5, 0
  0040: v_lshlrev_b32_e32 v1, 3, v1
  0044: v_bfe_u32 v4, v6, 2, 29
  004c: s_load_dwordx4 s[44:47], s[4:5], 0x8c0
  0054: v_bfe_u32 v5, v11, 1, 29
  005c: s_load_dwordx4 s[40:43], s[80:81], 96
  0064: v_lshlrev_b32_e32 v10, 1, v6
  0068: v_lshlrev_b32_e32 v11, 2, v11
  006c: s_waitcnt lgkmcnt(0)
  0070: image_load v7, v[4:5], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0078: s_getpc_b64 s[94:95]
  007c: s_add_u32 s94, s94, 0x130fc
  0084: s_addc_u32 s95, s95, 0
  0088: s_buffer_load_dword s0, s[44:47], 0xdc
  0090: s_buffer_load_dwordx4 s[48:51], s[40:43], 72
  0098: s_waitcnt vmcnt(0)
  009c: v_and_b32_e32 v7, 2, v7
  00a0: v_cmp_eq_u32_e32 vcc_lo, 0, v7
  00a4: s_waitcnt lgkmcnt(0)
  00a8: v_cndmask_b32_e64 v7, 0, s0, vcc_lo
  00b0: v_add3_u32 v13, v1, v0, v7
  00b8: v_and_b32_e32 v0, 7, v13
  00bc: v_lshlrev_b32_e32 v0, 3, v0
  00c0: v_add_co_u32 v0, vcc_lo, v0, s94
  00c8: v_add_co_ci_u32_e64 v1, vcc_lo, 0, s95, vcc_lo
  00d0: global_load_dwordx2 v[8:9], v[0:1], off
  00d8: s_waitcnt vmcnt(0)
  00dc: v_add_nc_u32_e32 v1, v8, v10
  00e0: v_add_nc_u32_e32 v6, v9, v11
  00e4: v_cvt_f32_u32_e32 v0, v1
  00e8: v_cvt_f32_u32_e32 v8, v6
  00ec: v_add_f32_e32 v0, 0.5, v0
  00f0: v_add_f32_e32 v9, 0.5, v8
  00f4: v_mul_f32_e32 v8, s49, v0
  00f8: v_mul_f32_e32 v9, s50, v9
  00fc: v_cmp_gt_f32_e32 vcc_lo, 0, v8
  0100: v_cmp_le_f32_e64 s1, 1.0, v8
  0108: v_cmp_gt_f32_e64 s0, 0, v9
  0110: v_cmp_le_f32_e64 s2, 1.0, v9
  0118: s_or_b32 s1, s1, vcc_lo
  011c: s_or_b32 s0, s2, s0
  0120: s_or_b32 s0, s1, s0
  0124: s_xor_b32 s0, s0, -1
  0128: s_and_saveexec_b32 s0, s0
  012c: s_cbranch_execz 0x4c0b                               ; -> L_1315c
  0130: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  0138: s_load_dwordx8 s[8:15], s[4:5], 0x320
  0140: s_buffer_load_dwordx4 s[52:55], s[40:43], 4
  0148: s_mov_b32 s51, exec_lo
  014c: s_mov_b32 s7, 0
  0150: s_waitcnt lgkmcnt(0)
  0154: image_load v15, [v1,v6], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0160: image_load v12, [v1,v6], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  016c: v_add_f32_e64 v14, s54, 1.0
  0174: s_waitcnt vmcnt(1)
  0178: v_sub_f32_e32 v0, v14, v15
  017c: s_waitcnt vmcnt(0)
  0180: v_lshrrev_b32_e32 v16, 6, v12
  0184: v_and_b32_e32 v17, 3, v12
  0188: v_and_b32_e32 v18, 7, v12
  018c: v_rcp_f32_e32 v0, v0
  0190: v_and_b32_e32 v16, 1, v16
  0194: v_cmp_eq_u32_e64 s0, 1, v17
  019c: v_cmp_eq_u32_e32 vcc_lo, 2, v18
  01a0: v_cmp_eq_u32_e64 s1, 1, v16
  01a8: s_or_b32 s0, s0, vcc_lo
  01ac: v_mul_legacy_f32_e32 v0, s53, v0
  01b0: s_or_b32 vcc_lo, s1, s0
  01b4: v_cndmask_b32_e64 v0, v0, -v0, vcc_lo
  01bc: v_cmpx_eq_f32_e32 0, v15
  01c0: s_cbranch_execz 0x2627                               ; -> L_9a60
  01c4: s_load_dwordx8 s[8:15], s[80:81], 0xc0
  01cc: v_and_b32_e32 v22, -2, v1
  01d0: v_or_b32_e32 v16, 1, v1
  01d4: v_and_b32_e32 v17, -2, v6
  01d8: v_or_b32_e32 v23, 1, v6
  01dc: s_mov_b32 s54, exec_lo
  01e0: s_waitcnt lgkmcnt(0)
  01e4: image_load v18, v[16:17], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  01ec: image_load v19, [v22,v17], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  01f8: image_load v21, v[22:23], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0200: image_load v16, [v16,v23], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  020c: s_waitcnt vmcnt(2)
  0210: v_cmp_gt_f32_e32 vcc_lo, v18, v19
  0214: v_cndmask_b32_e32 v18, v19, v18, vcc_lo
  0218: v_cndmask_b32_e64 v19, 0, 1, vcc_lo
  0220: s_waitcnt vmcnt(1)
  0224: v_cmp_gt_f32_e64 s0, v21, v18
  022c: v_cndmask_b32_e64 v18, v18, v21, s0
  0234: v_cndmask_b32_e64 v19, v19, 2, s0
  023c: s_waitcnt vmcnt(0)
  0240: v_cmp_gt_f32_e32 vcc_lo, v16, v18
  0244: v_cndmask_b32_e64 v19, v19, 3, vcc_lo
  024c: v_cndmask_b32_e32 v16, v18, v16, vcc_lo
  0250: v_lshrrev_b32_e32 v20, 1, v19
  0254: v_and_or_b32 v30, v19, 1, v22
  025c: v_or_b32_e32 v31, v20, v17
  0260: v_cmpx_eq_f32_e32 0, v16
  0264: s_cbranch_execz 12                                   ; -> L_0298
  0268: s_and_saveexec_b32 s0, s84
  026c: s_cbranch_execz 9                                    ; -> L_0294
  0270: s_load_dwordx8 s[8:15], s[80:81], 0x140
  0278: v_mov_b32_e32 v14, 0
  027c: v_mov_b32_e32 v15, 0
  0280: v_mov_b32_e32 v16, 0
  0284: v_mov_b32_e32 v17, 0
  0288: s_waitcnt lgkmcnt(0)
  028c: image_store v[14:17], v[4:5], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0294:
  0294: s_mov_b32 exec_lo, s0
L_0298:
  0298: s_andn2_b32 exec_lo, s54, exec_lo
  029c: s_cbranch_execz 0x25ef                               ; -> L_9a5c
  02a0: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  02a8: s_load_dwordx8 s[8:15], s[4:5], 0x320
  02b0: v_add_nc_u32_e32 v15, -1, v13
  02b4: v_add_nc_u32_e32 v16, 6, v13
  02b8: v_add_nc_u32_e32 v17, 5, v13
  02bc: v_add_nc_u32_e32 v18, 4, v13
  02c0: v_add_nc_u32_e32 v19, 3, v13
  02c4: v_add_nc_u32_e32 v20, 2, v13
  02c8: v_add_nc_u32_e32 v21, 1, v13
  02cc: v_and_b32_e32 v16, 7, v16
  02d0: v_and_b32_e32 v18, 7, v18
  02d4: v_and_b32_e32 v19, 7, v19
  02d8: v_and_b32_e32 v17, 7, v17
  02dc: v_and_b32_e32 v15, 7, v15
  02e0: v_and_b32_e32 v21, 7, v21
  02e4: v_and_b32_e32 v20, 7, v20
  02e8: v_lshlrev_b32_e32 v19, 3, v19
  02ec: v_lshlrev_b32_e32 v23, 3, v17
  02f0: v_lshlrev_b32_e32 v22, 3, v15
  02f4: v_lshlrev_b32_e32 v15, 3, v21
  02f8: s_waitcnt lgkmcnt(0)
  02fc: image_load v29, v[30:31], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0304: image_load v32, v[30:31], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  030c: v_lshlrev_b32_e32 v17, 3, v20
  0310: v_lshlrev_b32_e32 v16, 3, v16
  0314: v_lshlrev_b32_e32 v18, 3, v18
  0318: v_add_co_u32 v19, s1, v19, s94
  0320: v_add_co_u32 v23, s3, v23, s94
  0328: v_add_co_u32 v27, s9, v22, s94
  0330: v_add_co_u32 v25, s8, v16, s94
  0338: v_add_co_u32 v15, vcc_lo, v15, s94
  0340: v_add_co_u32 v21, s2, v18, s94
  0348: v_add_co_u32 v17, s0, v17, s94
  0350: v_add_co_ci_u32_e64 v22, s2, 0, s95, s2
  0358: v_add_co_ci_u32_e64 v28, s9, 0, s95, s9
  0360: v_add_co_ci_u32_e64 v26, s8, 0, s95, s8
  0368: v_add_co_ci_u32_e64 v24, s3, 0, s95, s3
  0370: v_add_co_ci_u32_e64 v20, s1, 0, s95, s1
  0378: v_add_co_ci_u32_e64 v18, s0, 0, s95, s0
  0380: v_add_co_ci_u32_e64 v16, vcc_lo, 0, s95, vcc_lo
  0388: s_buffer_load_dword s2, s[44:47], 0xd0
  0390: global_load_dwordx2 v[37:38], v[15:16], off
  0398: global_load_dwordx2 v[39:40], v[17:18], off
  03a0: global_load_dwordx2 v[41:42], v[19:20], off
  03a8: global_load_dwordx2 v[43:44], v[21:22], off
  03b0: global_load_dwordx2 v[21:22], v[23:24], off
  03b8: global_load_dwordx2 v[19:20], v[25:26], off
  03c0: global_load_dwordx2 v[15:16], v[27:28], off
  03c8: s_waitcnt vmcnt(8)
  03cc: v_sub_f32_e32 v14, v14, v29
  03d0: s_waitcnt vmcnt(7)
  03d4: v_lshrrev_b32_e32 v17, 6, v32
  03d8: v_and_b32_e32 v18, 3, v32
  03dc: v_and_b32_e32 v23, 7, v32
  03e0: v_lshrrev_b32_e32 v24, 3, v32
  03e4: v_rcp_f32_e32 v14, v14
  03e8: v_and_b32_e32 v17, 1, v17
  03ec: v_cmp_eq_u32_e64 s0, 1, v18
  03f4: v_cmp_eq_u32_e32 vcc_lo, 2, v23
  03f8: v_cvt_f32_u32_e32 v18, v31
  03fc: v_cvt_f32_u32_e32 v23, v30
  0400: v_cmp_eq_u32_e64 s1, 1, v17
  0408: v_and_b32_e32 v34, 1, v24
  040c: s_or_b32 s0, s0, vcc_lo
  0410: v_add_f32_e32 v18, 0.5, v18
  0414: v_mul_legacy_f32_e32 v14, s53, v14
  0418: s_or_b32 vcc_lo, s1, s0
  041c: v_mov_b32_e32 v32, 0
  0420: v_mul_legacy_f32_e32 v36, s50, v18
  0424: v_cndmask_b32_e64 v17, v14, -v14, vcc_lo
  042c: v_add_f32_e32 v14, 0.5, v23
  0430: v_cmp_eq_u32_e32 vcc_lo, 1, v34
  0434: s_waitcnt vmcnt(6)
  0438: v_add_nc_u32_e32 v29, v38, v11
  043c: s_waitcnt vmcnt(5)
  0440: v_add_nc_u32_e32 v27, v40, v11
  0444: v_add_f32_e64 v33, |v17|, |v17|
  044c: v_mul_legacy_f32_e32 v35, s49, v14
  0450: v_cmp_gt_f32_e64 s0, 0, v17
  0458: s_waitcnt vmcnt(1)
  045c: v_add_nc_u32_e32 v18, v20, v11
  0460: s_waitcnt vmcnt(0)
  0464: v_add_nc_u32_e32 v14, v16, v11
  0468: v_add_nc_u32_e32 v20, v22, v11
  046c: v_add_nc_u32_e32 v15, v15, v10
  0470: v_add_nc_u32_e32 v19, v19, v10
  0474: v_add_nc_u32_e32 v21, v21, v10
  0478: v_add_nc_u32_e32 v23, v44, v11
  047c: v_add_nc_u32_e32 v22, v43, v10
  0480: v_add_nc_u32_e32 v25, v42, v11
  0484: v_add_nc_u32_e32 v24, v41, v10
  0488: v_add_nc_u32_e32 v26, v39, v10
  048c: v_add_nc_u32_e32 v28, v37, v10
  0490: s_waitcnt lgkmcnt(0)
  0494: v_mul_legacy_f32_e32 v34, s2, v33
  0498: v_and_b32_e32 v16, 0x7fffffff, v17
  04a0: s_and_saveexec_b32 s2, s0
  04a4: s_cbranch_execz 0x74                                 ; -> L_0678
  04a8: s_load_dwordx8 s[8:15], s[80:81], 0x100
  04b0: v_mov_b32_e32 v40, 0
  04b4: s_waitcnt lgkmcnt(0)
  04b8: image_load v[37:38], v[30:31], s[8:15] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  04c0: s_waitcnt vmcnt(0)
  04c4: v_fma_f32 v42, s50, v38, v36
  04cc: v_fma_f32 v41, s49, v37, v35
  04d4: v_fma_f32 v38, v42, 2.0, -1.0
  04dc: v_fma_f32 v47, v41, 2.0, -1.0
  04e4: v_cmp_lt_f32_e64 s3, |v38|, 1.0
  04ec: v_cmp_lt_f32_e64 s1, |v47|, 1.0
  04f4: v_add_f32_e32 v38, v42, v42
  04f8: s_and_b32 s1, s1, s3
  04fc: s_and_saveexec_b32 s3, s1
  0500: s_cbranch_execz 84                                   ; -> L_0654
  0504: s_load_dwordx4 s[28:31], s[80:81], null
  050c: s_load_dwordx8 s[8:15], s[80:81], 0xe0
  0514: s_mov_b32 s19, 0
  0518: s_brev_b32 s18, 40
  051c: s_mov_b32 s17, 0xc00000
  0524: s_movk_i32 s16, 0x92
  0528: v_sub_f32_e32 v38, 1.0, v38
  052c: v_fma_f32 v39, v36, -2.0, 1.0
  0534: s_waitcnt lgkmcnt(0)
  0538: image_sample v37, v[41:42], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0540: v_nop
  0544: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  054c: s_buffer_load_dwordx4 s[32:35], s[40:43], 16
  0554: s_buffer_load_dwordx4 s[36:39], s[40:43], 28
  055c: s_buffer_load_dwordx4 s[24:27], s[40:43], 40
  0564: v_fma_f32 v41, v35, 2.0, -1.0
  056c: s_waitcnt lgkmcnt(0)
  0570: v_fma_f32 v40, s13, v38, s14
  0578: v_fma_f32 v42, s9, v38, s10
  0580: v_fma_f32 v43, v39, s37, s38
  0588: v_fma_f32 v44, v39, s33, s34
  0590: v_fma_f32 v38, s17, v38, s18
  0598: v_fmac_f32_e32 v40, s12, v47
  059c: s_buffer_load_dwordx4 s[12:15], s[28:31], 0x110
  05a4: v_fmac_f32_e32 v43, s36, v41
  05a8: v_fmac_f32_e32 v42, s8, v47
  05ac: v_fma_f32 v39, v39, s25, s26
  05b4: v_fmac_f32_e32 v38, s16, v47
  05b8: v_fmac_f32_e32 v44, s32, v41
  05bc: v_fmac_f32_e32 v39, s24, v41
  05c0: s_waitcnt vmcnt(0)
  05c4: v_mul_legacy_f32_e64 v46, v40, |v37|
  05cc: v_mul_legacy_f32_e64 v47, v42, |v37|
  05d4: v_mul_legacy_f32_e64 v37, v38, |v37|
  05dc: v_fma_f32 v40, v43, v16, -v46
  05e4: v_fma_f32 v32, v44, v16, -v47
  05ec: v_fma_f32 v37, v39, v16, -v37
  05f4: v_add_f32_e32 v38, s21, v40
  05f8: v_add_f32_e32 v32, s20, v32
  05fc: v_add_f32_e32 v37, s22, v37
  0600: s_waitcnt lgkmcnt(0)
  0604: v_mul_legacy_f32_e32 v39, s13, v38
  0608: v_mul_legacy_f32_e32 v38, v38, v38
  060c: v_fma_f32 v39, v32, -s12, -v39
  0614: v_fmac_f32_e32 v38, v32, v32
  0618: v_rcp_f32_e32 v32, s48
  061c: v_fmac_f32_e64 v39, -v37, s14
  0624: v_fmac_f32_e32 v38, v37, v37
  0628: v_mul_legacy_f32_e32 v37, s52, v33
  062c: v_fmac_f32_e64 v38, -v39, v39
  0634: v_mul_legacy_f32_e32 v32, v37, v32
  0638: v_sqrt_f32_e32 v37, v38
  063c: v_mul_legacy_f32_e32 v32, 0x40400000, v32            ; 0x40400000=3f
  0644: v_cmp_gt_f32_e64 s1, v37, v32
  064c: v_cndmask_b32_e64 v40, 0, -1, s1
L_0654:
  0654: s_mov_b32 exec_lo, s3
  0658: v_cmp_eq_u32_e64 s1, -1, v40
  0660: s_and_b32 s3, s84, exec_lo
  0664: s_and_b32 s1, s1, s3
  0668: s_bcnt1_i32_b32 s1, s1
  066c: s_cmp_gt_u32 s1, 16
  0670: s_cselect_b32 s1, 1, 0
  0674: v_mov_b32_e32 v32, s1
L_0678:
  0678: s_mov_b32 exec_lo, s2
  067c: s_load_dwordx4 s[32:35], s[80:81], 0x1a0
  0684: s_load_dwordx8 s[16:23], s[4:5], 0x680
  068c: s_load_dwordx4 s[36:39], s[4:5], 0x140
  0694: s_load_dwordx8 s[24:31], s[4:5], 0x560
  069c: s_buffer_load_dwordx8 s[8:15], s[40:43], 8
  06a4: s_buffer_load_dwordx4 s[60:63], s[40:43], 40
  06ac: v_fma_f32 v36, v36, -2.0, 1.0
  06b4: v_fma_f32 v35, v35, 2.0, -1.0
  06bc: s_xor_b32 s2, s0, -1
  06c0: s_waitcnt lgkmcnt(0)
  06c4: s_buffer_load_dword s53, s[32:35], 8
  06cc: image_load v[37:39], v[30:31], s[16:23] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  06d4: s_buffer_load_dword s55, s[32:35], 24
  06dc: image_load v[57:59], v[30:31], s[24:31] dmask:0xd dim:SQ_RSRC_IMG_2D unorm
  06e4: s_buffer_load_dword s63, s[32:35], 40
  06ec: v_fma_f32 v45, s11, v36, s12
  06f4: v_fma_f32 v60, s14, v36, s15
  06fc: v_fmac_f32_e32 v45, s10, v35
  0700: v_fmac_f32_e32 v60, s13, v35
  0704: v_mul_legacy_f32_e32 v47, v45, v16
  0708: v_mul_legacy_f32_e32 v48, v60, v16
  070c: s_waitcnt vmcnt(1)
  0710: v_mul_legacy_f32_e32 v37, 0x437f0000, v37            ; 0x437f0000=255f
  0718: v_mul_legacy_f32_e32 v38, 0x437f0000, v38            ; 0x437f0000=255f
  0720: v_mul_legacy_f32_e32 v39, 0x437f0000, v39            ; 0x437f0000=255f
  0728: s_waitcnt vmcnt(0)
  072c: v_fma_f32 v42, v57, 2.0, -1.0
  0734: v_cvt_u32_f32_e32 v37, v37
  0738: v_cvt_u32_f32_e32 v38, v38
  073c: v_cvt_u32_f32_e32 v39, v39
  0740: v_mul_legacy_f32_e64 v43, 0x40384a12, |v42|          ; 0x40384a12=2.879521f
  074c: v_lshl_or_b32 v37, v38, 8, v37
  0754: v_lshl_or_b32 v38, v39, 16, v37
  075c: v_and_b32_e32 v37, 0xfff, v37
  0764: v_bfe_u32 v38, v38, 12, 12
  076c: v_cvt_f32_u32_e32 v37, v37
  0770: v_cvt_f32_u32_e32 v38, v38
  0774: v_fma_f32 v37, 0x3a000801, v37, -1.0                 ; 0x3a000801=0.0004884005f
  0780: v_fma_f32 v38, 0x3a000801, v38, -1.0                 ; 0x3a000801=0.0004884005f
  078c: v_sub_f32_e64 v39, 1.0, |v37|
  0794: v_cmp_le_f32_e64 s1, 0, v38
  079c: v_sub_f32_e64 v39, v39, |v38|
  07a4: v_max_f32_e64 v40, -v39, -v39 clamp
  07ac: v_cndmask_b32_e64 v41, v40, -v40, s1
  07b4: v_cmp_le_f32_e64 s1, 0, v37
  07bc: v_add_f32_e32 v38, v41, v38
  07c0: v_cndmask_b32_e64 v40, v40, -v40, s1
  07c8: s_buffer_load_dword s1, s[36:39], 0x134
  07d0: v_fma_f32 v41, s61, v36, s62
  07d8: v_add_f32_e32 v46, v40, v37
  07dc: v_mul_legacy_f32_e32 v37, v38, v38
  07e0: v_fmac_f32_e32 v41, s60, v35
  07e4: v_fmac_f32_e32 v37, v46, v46
  07e8: v_mul_legacy_f32_e32 v49, v41, v16
  07ec: v_fmac_f32_e32 v37, v39, v39
  07f0: v_rsq_f32_e32 v44, v37
  07f4: v_mul_legacy_f32_e32 v37, v43, v42
  07f8: s_waitcnt lgkmcnt(0)
  07fc: v_mul_legacy_f32_e32 v37, s1, v37
  0800: v_mul_legacy_f32_e32 v50, v46, v44
  0804: v_mul_legacy_f32_e32 v51, v38, v44
  0808: v_mul_legacy_f32_e32 v52, v44, v39
  080c: v_mov_b32_e32 v46, 0
  0810: s_and_saveexec_b32 s2, s2
  0814: v_mul_legacy_f32_e32 v39, v51, v60
  0818: v_mul_legacy_f32_e64 v40, s1, -0.5
  0820: v_fma_f32 v38, v50, -v45, -v39
  0828: v_mul_legacy_f32_e64 v39, s1, 0.5
  0830: v_fmac_f32_e64 v38, -v52, v41
  0838: v_mul_legacy_f32_e32 v38, v38, v37
  083c: v_min_f32_e64 v37, |v37|, v39
  0844: v_med3_f32 v38, v38, v40, v39
  084c: v_mul_legacy_f32_e64 v46, 0x3fc00000, |v38|          ; 0x3fc00000=1.5f
  0858: v_fmac_f32_e32 v46, 0.5, v37
  085c: s_mov_b32 exec_lo, s2
  0860: s_load_dwordx4 s[28:31], s[4:5], 0x120
  0868: s_buffer_load_dwordx8 s[16:23], s[32:35], 0x210
  0870: s_buffer_load_dwordx4 s[24:27], s[32:35], 0x230
  0878: v_mov_b32_e32 v37, 0
  087c: s_waitcnt lgkmcnt(0)
  0880: s_buffer_load_dwordx2 s[2:3], s[28:31], 0x244
  0888: v_mul_legacy_f32_e32 v38, s16, v47
  088c: v_mul_legacy_f32_e32 v39, s20, v47
  0890: v_mul_legacy_f32_e32 v43, s24, v47
  0894: v_fmac_f32_e32 v38, s17, v48
  0898: v_fmac_f32_e32 v39, s21, v48
  089c: v_fmac_f32_e32 v43, s25, v48
  08a0: v_fmac_f32_e32 v38, s18, v49
  08a4: v_fmac_f32_e32 v39, s22, v49
  08a8: v_fmac_f32_e32 v43, s26, v49
  08ac: v_add_f32_e32 v42, s19, v38
  08b0: v_add_f32_e32 v44, s23, v39
  08b4: v_add_f32_e32 v40, s27, v43
  08b8: v_mov_b32_e32 v43, 1.0
  08bc: v_fma_f32 v38, v42, 2.0, -1.0
  08c4: v_fma_f32 v39, v44, 2.0, -1.0
  08cc: s_mov_b32 null, 0
  08d0: v_cmp_le_f32_e64 s30, |v38|, 1.0
  08d8: v_cmp_le_f32_e64 s16, |v39|, 1.0
  08e0: v_and_b32_e32 v53, 0x7fffffff, v38
  08e8: v_and_b32_e32 v54, 0x7fffffff, v39
  08f0: v_mov_b32_e32 v38, v37
  08f4: v_mov_b32_e32 v39, v37
  08f8: s_and_b32 s1, s30, s16
  08fc: s_and_saveexec_b32 s1, s1
  0900: s_cbranch_execz 19                                   ; -> L_0950
  0904: s_load_dwordx8 s[16:23], s[4:5], 0x4e0
  090c: v_mov_b32_e32 v37, 1.0
  0910: s_movk_i32 s24, 0x92
  0914: s_mov_b32 s25, 0xc00000
  091c: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0924: s_mov_b32 s27, 0
  0928: s_waitcnt lgkmcnt(0)
  092c: image_sample_l v[37:39], [v42,v44,v37], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0938: v_max_f32_e32 v42, v53, v54
  093c: v_add_f32_e32 v42, 0xbf666666, v42                   ; 0xbf666666=-0.9f
  0944: v_mul_legacy_f32_e64 v43, 0x41200000, v42 clamp      ; 0x41200000=10f
L_0950:
  0950: s_mov_b32 exec_lo, s1
  0954: s_load_dwordx8 s[16:23], s[4:5], 0x760
  095c: s_waitcnt vmcnt(0)
  0960: v_fma_f32 v37, v38, v40, -v37
  0968: s_buffer_load_dwordx4 s[56:59], s[44:47], 0xb0
  0970: v_max_f32_e32 v37, 0, v37
  0974: v_min_f32_e32 v37, v39, v37
  0978: v_cndmask_b32_e64 v39, 0, 1.0, vcc_lo
  0980: v_mul_legacy_f32_e32 v37, 0xbfb8aa3b, v37            ; 0xbfb8aa3b=-1.442695f
  0988: s_waitcnt lgkmcnt(0)
  098c: image_load v42, v[30:31], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0994: v_exp_f32_e32 v37, v37
  0998: v_add_f32_e64 v37, v37, s3 clamp
  09a0: v_sub_f32_e32 v38, s2, v37
  09a4: v_fmac_f32_e32 v37, v38, v43
  09a8: v_sub_f32_e64 v38, s58, s59
  09b0: v_fma_f32 v38, v38, v37, s59
  09b8: s_waitcnt vmcnt(0)
  09bc: v_max_f32_e32 v42, v39, v42
  09c0: v_cmp_lt_f32_e32 vcc_lo, 0, v42
  09c4: s_and_saveexec_b32 s1, vcc_lo
  09c8: s_cbranch_execz 8                                    ; -> L_09ec
  09cc: s_buffer_load_dwordx2 s[2:3], s[44:47], 0xc8
  09d4: s_waitcnt lgkmcnt(0)
  09d8: v_sub_f32_e64 v39, s2, s3
  09e0: v_sub_f32_e32 v40, s3, v38
  09e4: v_fmac_f32_e32 v40, v39, v37
  09e8: v_fmac_f32_e32 v38, v40, v42
L_09ec:
  09ec: s_mov_b32 exec_lo, s1
  09f0: s_load_dwordx4 s[16:19], s[4:5], 0x240
  09f8: v_lshlrev_b32_e32 v39, 11, v7
  09fc: v_lshlrev_b32_e32 v40, 7, v31
  0a00: v_and_b32_e32 v43, 0x7f, v30
  0a08: v_fma_f32 v38, -v38, v38, 1.0
  0a10: s_mov_b32 s1, exec_lo
  0a14: v_and_b32_e32 v39, 0x1c000, v39
  0a1c: v_and_b32_e32 v40, 0x3f80, v40
  0a24: v_sqrt_f32_e32 v38, v38
  0a28: v_or3_b32 v39, v43, v39, v40
  0a30: s_waitcnt lgkmcnt(0)
  0a34: buffer_load_format_x v39, v39, s[16:19], 0 idxen
  0a3c: s_waitcnt vmcnt(0)
  0a40: v_cvt_f32_ubyte0_e32 v40, v39
  0a44: v_cvt_f32_ubyte1_e32 v43, v39
  0a48: v_cvt_f32_ubyte2_e32 v39, v39
  0a4c: v_add_f32_e32 v40, 0.5, v40
  0a50: v_add_f32_e32 v43, 0.5, v43
  0a54: v_add_f32_e32 v44, 0.5, v39
  0a58: v_fma_f32 v39, 0x3c000000, v40, -1.0                 ; 0x3c000000=0.0078125f
  0a64: v_fma_f32 v40, 0x3c000000, v43, -1.0                 ; 0x3c000000=0.0078125f
  0a70: v_mul_legacy_f32_e32 v43, 0x3b800000, v44            ; 0x3b800000=0.00390625f
  0a78: v_cmpx_gt_f32_e64 |v39|, |v40|
  0a80: v_rcp_f32_e32 v44, v39
  0a84: v_mul_legacy_f32_e32 v40, v40, v44
  0a88: v_mul_legacy_f32_e32 v44, 0x3f490fdb, v40            ; 0x3f490fdb=0.7853982f
  0a90: s_andn2_b32 exec_lo, s1, exec_lo
  0a94: v_rcp_f32_e32 v44, v40
  0a98: s_mov_b32 s2, 0xbf490fdb                             ; 0xbf490fdb=-0.7853982f
  0aa0: v_mul_legacy_f32_e32 v39, v39, v44
  0aa4: v_fma_f32 v44, v39, s2, 0x3fc90fdb                   ; 0x3fc90fdb=1.570796f
  0ab0: v_mov_b32_e32 v39, v40
  0ab4: s_mov_b32 exec_lo, s1
  0ab8: s_load_dwordx8 s[24:31], s[4:5], 0x3c0
  0ac0: s_load_dwordx8 s[16:23], s[4:5], 0x540
  0ac8: s_load_dwordx8 s[32:39], s[4:5], 0x440
  0ad0: v_mul_legacy_f32_e32 v61, 0.15915494, v44
  0ad4: v_mul_legacy_f32_e32 v38, v39, v38
  0ad8: v_mul_legacy_f32_e32 v39, 0x437f0000, v58            ; 0x437f0000=255f
  0ae0: v_mul_legacy_f32_e32 v58, 0x437f0000, v59            ; 0x437f0000=255f
  0ae8: s_mov_b32 s2, exec_lo
  0aec: v_trunc_f32_e32 v61, v61
  0af0: v_cvt_u32_f32_e32 v65, v39
  0af4: v_fma_f32 v44, v44, 0.15915494, -v61
  0afc: v_sin_f32_e32 v61, v44
  0b00: s_waitcnt lgkmcnt(0)
  0b04: image_load v40, v[30:31], s[24:31] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  0b0c: image_load v53, v[30:31], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0b14: image_load v[54:56], v[30:31], s[32:39] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  0b1c: v_nop
  0b20: s_load_dwordx4 s[32:35], s[80:81], 0x1e0
  0b28: v_cos_f32_e32 v44, v44
  0b2c: v_mul_legacy_f32_e32 v61, v38, v61
  0b30: v_mul_legacy_f32_e32 v44, v38, v44
  0b34: v_fma_f32 v38, -v61, v61, 1.0
  0b3c: v_fmac_f32_e64 v38, -v44, v44
  0b44: s_waitcnt lgkmcnt(0)
  0b48: s_buffer_load_dwordx8 s[16:23], s[32:35], 0xd0
  0b50: v_sqrt_f32_e32 v38, v38
  0b54: v_mul_legacy_f32_e32 v62, s55, v38
  0b58: v_mul_legacy_f32_e32 v59, s53, v38
  0b5c: v_mul_legacy_f32_e32 v63, s63, v38
  0b60: s_waitcnt lgkmcnt(0)
  0b64: v_fma_f32 v38, s16, v44, -v59
  0b6c: v_fma_f32 v39, s17, v44, -v62
  0b74: v_fmac_f32_e32 v38, s20, v61
  0b78: v_fmac_f32_e32 v39, s21, v61
  0b7c: s_waitcnt vmcnt(2)
  0b80: v_mul_legacy_f32_e32 v64, 0x437f0000, v40            ; 0x437f0000=255f
  0b88: v_fma_f32 v40, s18, v44, -v63
  0b90: v_cvt_u32_f32_e32 v44, v58
  0b94: s_waitcnt vmcnt(1)
  0b98: v_and_b32_e32 v58, 0x7fffffff, v53
  0ba0: v_cvt_u32_f32_e32 v59, v64
  0ba4: v_fmac_f32_e32 v40, s22, v61
  0ba8: v_lshl_or_b32 v53, v44, 8, v65
  0bb0: v_mov_b32_e32 v44, 0
  0bb4: v_and_b32_e32 v64, 31, v59
  0bb8: v_cmpx_ne_u32_e32 0, v64
  0bbc: s_cbranch_execz 0x84                                 ; -> L_0dd0
  0bc0: v_mov_b32_e32 v44, 1
  0bc4: s_mov_b32 s3, exec_lo
  0bc8: v_cmpx_ne_u32_e32 1, v64
  0bcc: s_cbranch_execz 0x80                                 ; -> L_0dd0
  0bd0: v_mov_b32_e32 v44, 4
  0bd4: s_mov_b32 s16, exec_lo
  0bd8: v_cmpx_ne_u32_e32 2, v64
  0bdc: s_cbranch_execz 0x7c                                 ; -> L_0dd0
  0be0: v_mov_b32_e32 v44, 2
  0be4: s_mov_b32 s17, exec_lo
  0be8: v_cmpx_ne_u32_e32 3, v64
  0bec: s_cbranch_execz 0x78                                 ; -> L_0dd0
  0bf0: v_mov_b32_e32 v44, 64
  0bf4: s_mov_b32 s18, exec_lo
  0bf8: v_cmpx_ne_u32_e32 4, v64
  0bfc: s_cbranch_execz 0x74                                 ; -> L_0dd0
  0c00: v_mov_b32_e32 v44, 16
  0c04: s_mov_b32 s19, exec_lo
  0c08: v_cmpx_ne_u32_e32 5, v64
  0c0c: s_cbranch_execz 0x70                                 ; -> L_0dd0
  0c10: v_mov_b32_e32 v44, 0x80
  0c18: s_mov_b32 s20, exec_lo
  0c1c: v_cmpx_ne_u32_e32 6, v64
  0c20: s_cbranch_execz 0x6b                                 ; -> L_0dd0
  0c24: v_mov_b32_e32 v44, 8
  0c28: s_mov_b32 s21, exec_lo
  0c2c: v_cmpx_ne_u32_e32 7, v64
  0c30: s_cbranch_execz 0x67                                 ; -> L_0dd0
  0c34: v_mov_b32_e32 v44, 0x1000
  0c3c: s_mov_b32 s22, exec_lo
  0c40: v_cmpx_ne_u32_e32 8, v64
  0c44: s_cbranch_execz 98                                   ; -> L_0dd0
  0c48: v_mov_b32_e32 v44, 0x200
  0c50: s_mov_b32 s23, exec_lo
  0c54: v_cmpx_ne_u32_e32 9, v64
  0c58: s_cbranch_execz 93                                   ; -> L_0dd0
  0c5c: v_mov_b32_e32 v44, 0x4000
  0c64: s_mov_b32 s24, exec_lo
  0c68: v_cmpx_ne_u32_e32 10, v64
  0c6c: s_cbranch_execz 88                                   ; -> L_0dd0
  0c70: v_mov_b32_e32 v44, 0x8000
  0c78: s_mov_b32 s25, exec_lo
  0c7c: v_cmpx_ne_u32_e32 11, v64
  0c80: s_cbranch_execz 83                                   ; -> L_0dd0
  0c84: v_mov_b32_e32 v44, 0x18000
  0c8c: s_mov_b32 s26, exec_lo
  0c90: v_cmpx_ne_u32_e32 12, v64
  0c94: s_cbranch_execz 78                                   ; -> L_0dd0
  0c98: v_mov_b32_e32 v44, 0x40000
  0ca0: s_mov_b32 s27, exec_lo
  0ca4: v_cmpx_ne_u32_e32 28, v64
  0ca8: s_cbranch_execz 73                                   ; -> L_0dd0
  0cac: v_mov_b32_e32 v44, 0x2020
  0cb4: s_mov_b32 s28, exec_lo
  0cb8: v_cmpx_ne_u32_e32 29, v64
  0cbc: s_cbranch_execz 68                                   ; -> L_0dd0
  0cc0: v_mov_b32_e32 v44, 5
  0cc4: s_mov_b32 s29, exec_lo
  0cc8: v_cmpx_ne_u32_e32 13, v64
  0ccc: s_cbranch_execz 64                                   ; -> L_0dd0
  0cd0: v_mov_b32_e32 v44, 0x8001
  0cd8: s_mov_b32 s30, exec_lo
  0cdc: v_cmpx_ne_u32_e32 14, v64
  0ce0: s_cbranch_execz 59                                   ; -> L_0dd0
  0ce4: v_mov_b32_e32 v44, 0x18001
  0cec: s_mov_b32 s31, exec_lo
  0cf0: v_cmpx_ne_u32_e32 15, v64
  0cf4: s_cbranch_execz 54                                   ; -> L_0dd0
  0cf8: v_mov_b32_e32 v44, 3
  0cfc: s_mov_b32 s36, exec_lo
  0d00: v_cmpx_ne_u32_e32 16, v64
  0d04: s_cbranch_execz 50                                   ; -> L_0dd0
  0d08: v_mov_b32_e32 v44, 0x1001
  0d10: s_mov_b32 s37, exec_lo
  0d14: v_cmpx_ne_u32_e32 17, v64
  0d18: s_cbranch_execz 45                                   ; -> L_0dd0
  0d1c: v_mov_b32_e32 v44, 12
  0d20: s_mov_b32 s38, exec_lo
  0d24: v_cmpx_ne_u32_e32 18, v64
  0d28: s_cbranch_execz 41                                   ; -> L_0dd0
  0d2c: v_mov_b32_e32 v44, 44
  0d30: s_mov_b32 s39, exec_lo
  0d34: v_cmpx_ne_u32_e32 19, v64
  0d38: s_cbranch_execz 37                                   ; -> L_0dd0
  0d3c: v_mov_b32_e32 v44, 10
  0d40: s_mov_b32 s53, exec_lo
  0d44: v_cmpx_ne_u32_e32 20, v64
  0d48: s_cbranch_execz 33                                   ; -> L_0dd0
  0d4c: v_mov_b32_e32 v44, 0x422
  0d54: s_mov_b32 s55, exec_lo
  0d58: v_cmpx_ne_u32_e32 21, v64
  0d5c: s_cbranch_execz 28                                   ; -> L_0dd0
  0d60: v_mov_b32_e32 v44, 0x622
  0d68: s_mov_b32 s58, exec_lo
  0d6c: v_cmpx_ne_u32_e32 22, v64
  0d70: s_cbranch_execz 23                                   ; -> L_0dd0
  0d74: v_mov_b32_e32 v44, 0x240
  0d7c: s_mov_b32 s59, exec_lo
  0d80: v_cmpx_ne_u32_e32 23, v64
  0d84: s_cbranch_execz 18                                   ; -> L_0dd0
  0d88: v_mov_b32_e32 v44, 0x8040
  0d90: s_mov_b32 s63, exec_lo
  0d94: v_cmpx_ne_u32_e32 24, v64
  0d98: v_mov_b32_e32 v44, 0x8200
  0da0: s_mov_b32 s64, exec_lo
  0da4: v_cmpx_ne_u32_e32 25, v64
  0da8: v_cmp_eq_u32_e64 s1, 27, v64
  0db0: v_cndmask_b32_e64 v44, 0, 0x21010, s1
  0dbc: v_cmp_ne_u32_e64 s1, 26, v64
  0dc4: v_cndmask_b32_e64 v44, 0x21000, v44, s1
L_0dd0:
  0dd0: s_mov_b32 exec_lo, s2
  0dd4: s_buffer_load_dwordx4 s[36:39], s[40:43], 68
  0ddc: v_cvt_f32_i32_e32 v59, v30
  0de0: v_cvt_f32_i32_e32 v62, v31
  0de4: s_load_dwordx8 s[24:31], s[4:5], 0x540
  0dec: s_load_dwordx8 s[16:23], s[4:5], 0x480
  0df4: v_add_f32_e64 v72, s9, 1.0
  0dfc: s_waitcnt vmcnt(0)
  0e00: v_mov_b32_e32 v65, v56
  0e04: v_sub_f32_e32 v58, v72, v58
  0e08: v_rcp_f32_e32 v58, v58
  0e0c: s_waitcnt lgkmcnt(0)
  0e10: v_add_f32_e64 v61, s36, -1.0
  0e18: v_add_f32_e64 v63, s37, -1.0
  0e20: v_cmp_eq_f32_e64 s1, v59, v61
  0e28: v_cvt_i32_f32_e32 v66, v63
  0e2c: v_cvt_i32_f32_e32 v61, v61
  0e30: v_mul_legacy_f32_e32 v58, s8, v58
  0e34: v_add_f32_e64 v59, v59, 0.5 mul:2
  0e3c: v_cndmask_b32_e64 v70, 1, -1, s1
  0e44: v_cmp_eq_f32_e64 s1, v62, v63
  0e4c: v_med3_i32 v69, v31, 0, v66
  0e54: v_add_f32_e64 v62, v62, 0.5 mul:2
  0e5c: v_fma_f32 v59, v59, s38, -1.0
  0e64: v_add_nc_u32_e32 v67, v70, v30
  0e68: v_cndmask_b32_e64 v63, 1, -1, s1
  0e70: v_cvt_f32_i32_e64 v73, v70 mul:2
  0e78: v_fma_f32 v62, -v62, s39, 1.0
  0e80: v_mul_legacy_f32_e32 v45, v58, v45
  0e84: v_med3_i32 v67, v67, 0, v61
  0e8c: v_add_nc_u32_e32 v68, v63, v31
  0e90: v_med3_i32 v61, v30, 0, v61
  0e98: v_cvt_f32_i32_e64 v75, v63 mul:2
  0ea0: v_mul_legacy_f32_e32 v60, v58, v60
  0ea4: v_mul_legacy_f32_e32 v41, v58, v41
  0ea8: v_med3_i32 v66, v68, 0, v66
  0eb0: image_load v71, [v67,v69], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0ebc: v_fma_f32 v74, s11, v62, s12
  0ec4: v_fma_f32 v58, s14, v62, s15
  0ecc: v_fma_f32 v76, s61, v62, s62
  0ed4: image_load v61, [v61,v66], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0ee0: image_load v[66:69], v[30:31], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0ee8: v_fmac_f32_e64 v62, -v75, s39
  0ef0: v_fma_f32 v73, s38, v73, v59
  0ef8: v_cmp_ne_u32_e64 s1, v70, v63
  0f00: s_mov_b32 s24, exec_lo
  0f04: v_fma_f32 v75, s14, v62, s15
  0f0c: v_fmac_f32_e32 v76, s60, v73
  0f10: v_fmac_f32_e32 v74, s10, v73
  0f14: v_fmac_f32_e32 v58, s13, v73
  0f18: v_cndmask_b32_e64 v63, 1.0, -1.0, s1
  0f20: v_fmac_f32_e32 v75, s13, v59
  0f24: v_mov_b32_e32 v73, v50
  0f28: s_waitcnt vmcnt(2)
  0f2c: v_sub_f32_e64 v71, v72, |v71|
  0f34: s_waitcnt vmcnt(1)
  0f38: v_sub_f32_e64 v61, v72, |v61|
  0f40: v_rcp_f32_e32 v71, v71
  0f44: v_fma_f32 v72, s11, v62, s12
  0f4c: v_fma_f32 v62, s61, v62, s62
  0f54: s_waitcnt vmcnt(0)
  0f58: v_mul_legacy_f32_e32 v66, 0x437f0000, v66            ; 0x437f0000=255f
  0f60: v_mul_legacy_f32_e32 v67, 0x437f0000, v67            ; 0x437f0000=255f
  0f68: v_rcp_f32_e32 v61, v61
  0f6c: v_fmac_f32_e32 v72, s10, v59
  0f70: v_mul_legacy_f32_e32 v68, 0x437f0000, v68            ; 0x437f0000=255f
  0f78: v_fmac_f32_e32 v62, s60, v59
  0f7c: v_cvt_u32_f32_e32 v66, v66
  0f80: v_mul_legacy_f32_e32 v71, s8, v71
  0f84: v_cvt_u32_f32_e32 v67, v67
  0f88: v_cvt_u32_f32_e32 v59, v68
  0f8c: v_sub_f32_e32 v69, 1.0, v69
  0f90: v_mul_legacy_f32_e32 v61, s8, v61
  0f94: v_fma_f32 v68, v76, v71, -v41
  0f9c: v_lshl_or_b32 v66, v67, 8, v66
  0fa4: v_fma_f32 v58, v58, v71, -v60
  0fac: v_fma_f32 v72, v72, v61, -v45
  0fb4: v_fma_f32 v45, v74, v71, -v45
  0fbc: v_fma_f32 v41, v62, v61, -v41
  0fc4: v_lshl_or_b32 v59, v59, 16, v66
  0fcc: v_fma_f32 v60, v75, v61, -v60
  0fd4: v_mul_legacy_f32_e32 v62, v72, v68
  0fd8: v_and_b32_e32 v66, 0xfff, v66
  0fe0: v_mul_legacy_f32_e32 v61, v41, v58
  0fe4: v_bfe_u32 v59, v59, 12, 12
  0fec: v_mov_b32_e32 v74, v51
  0ff0: v_fma_f32 v41, v41, v45, -v62
  0ff8: v_mul_legacy_f32_e32 v45, v60, v45
  0ffc: v_cvt_f32_u32_e32 v62, v66
  1000: v_fma_f32 v60, v60, v68, -v61
  1008: v_cvt_f32_u32_e32 v59, v59
  100c: v_mul_legacy_f32_e32 v61, v41, v41
  1010: v_fma_f32 v45, v72, v58, -v45
  1018: v_fma_f32 v62, 0x3a000801, v62, -1.0                 ; 0x3a000801=0.0004884005f
  1024: v_mov_b32_e32 v75, v52
  1028: v_fma_f32 v58, 0x3a000801, v59, -1.0                 ; 0x3a000801=0.0004884005f
  1034: v_fmac_f32_e32 v61, v60, v60
  1038: v_sub_f32_e64 v59, 1.0, |v62|
  1040: v_cmp_le_f32_e64 s1, 0, v58
  1048: v_fmac_f32_e32 v61, v45, v45
  104c: v_sub_f32_e64 v59, v59, |v58|
  1054: v_rsq_f32_e32 v61, v61
  1058: v_max_f32_e64 v66, -v59, -v59 clamp
  1060: v_cndmask_b32_e64 v67, v66, -v66, s1
  1068: v_cmp_le_f32_e64 s1, 0, v62
  1070: v_mul_legacy_f32_e32 v61, v61, v63
  1074: v_add_f32_e32 v58, v67, v58
  1078: v_cndmask_b32_e64 v63, v66, -v66, s1
  1080: v_mov_b32_e32 v66, 0
  1084: v_mul_legacy_f32_e32 v70, v61, v41
  1088: v_mul_legacy_f32_e32 v60, v61, v60
  108c: v_mul_legacy_f32_e32 v45, v61, v45
  1090: v_add_f32_e32 v41, v63, v62
  1094: v_mul_legacy_f32_e32 v62, v58, v58
  1098: v_mul_legacy_f32_e32 v63, v70, v70
  109c: v_fmac_f32_e32 v62, v41, v41
  10a0: v_fmac_f32_e32 v63, v60, v60
  10a4: v_fmac_f32_e32 v62, v59, v59
  10a8: v_fmac_f32_e32 v63, v45, v45
  10ac: v_rsq_f32_e32 v61, v62
  10b0: v_rsq_f32_e32 v62, v63
  10b4: v_and_b32_e32 v63, 0x80, v44
  10bc: v_mul_legacy_f32_e32 v67, v58, v61
  10c0: v_mul_legacy_f32_e32 v68, v61, v59
  10c4: v_mul_legacy_f32_e32 v41, v41, v61
  10c8: v_mul_legacy_f32_e32 v58, v60, v62
  10cc: v_mul_legacy_f32_e32 v59, v70, v62
  10d0: v_mul_legacy_f32_e32 v45, v45, v62
  10d4: v_cmpx_eq_u32_e32 0, v63
  10d8: s_cbranch_execz 0x202                                ; -> L_18e4
  10dc: s_load_dwordx8 s[8:15], s[4:5], 0x740
  10e4: v_and_b32_e32 v66, 0x2400, v44
  10ec: s_mov_b32 s25, exec_lo
  10f0: s_waitcnt lgkmcnt(0)
  10f4: image_load v[60:63], v[30:31], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  10fc: v_cmpx_eq_u32_e32 0, v66
  1100: s_cbranch_execz 0xa3                                 ; -> L_1390
  1104: v_and_b32_e32 v41, 5, v44
  1108: v_mov_b32_e32 v54, 0
  110c: v_mov_b32_e32 v66, 0
  1110: s_mov_b32 s12, exec_lo
  1114: v_cmpx_ne_u32_e32 5, v41
  1118: s_cbranch_execz 0x99                                 ; -> L_1380
  111c: v_and_b32_e32 v41, 0x8001, v44
  1124: v_and_b32_e32 v54, 3, v44
  1128: v_and_b32_e32 v55, 0x1001, v44
  1130: v_mov_b32_e32 v66, 0
  1134: v_cmp_ne_u32_e64 s2, 0x8001, v41
  1140: v_cmp_ne_u32_e64 s1, 3, v54
  1148: v_cmp_ne_u32_e64 s3, 0x1001, v55
  1154: v_mov_b32_e32 v54, 0
  1158: s_and_b32 s1, s2, s1
  115c: s_and_b32 s1, s3, s1
  1160: s_and_saveexec_b32 s3, s1
  1164: s_cbranch_execz 0x86                                 ; -> L_1380
  1168: v_and_b32_e32 v41, 12, v44
  116c: s_mov_b32 s13, exec_lo
  1170: v_cmpx_eq_u32_e32 12, v41
  1174: s_cbranch_execz 41                                   ; -> L_121c
  1178: v_lshrrev_b32_e32 v41, 5, v44
  117c: v_mov_b32_e32 v66, 0
  1180: s_mov_b32 s1, exec_lo
  1184: v_and_b32_e32 v41, 1, v41
  1188: v_cmpx_eq_u32_e32 1, v41
  118c: s_cbranch_execz 29                                   ; -> L_1204
  1190: s_waitcnt vmcnt(0)
  1194: v_mul_legacy_f32_e32 v41, 0x437f0000, v62            ; 0x437f0000=255f
  119c: v_mul_legacy_f32_e32 v54, 0x437f0000, v63            ; 0x437f0000=255f
  11a4: s_mov_b32 s2, exec_lo
  11a8: v_cvt_u32_f32_e32 v41, v41
  11ac: v_cvt_u32_f32_e32 v54, v54
  11b0: v_lshl_add_u32 v41, v54, 8, v41
  11b8: v_cmpx_lt_u32_e32 0x7fff, v41
  11c0: s_cbranch_execz 7                                    ; -> L_11e0
  11c4: s_load_dwordx4 s[8:11], s[4:5], 0x140
  11cc: s_waitcnt lgkmcnt(0)
  11d0: s_buffer_load_dword s8, s[8:11], 0x5e0
  11d8: s_waitcnt lgkmcnt(0)
  11dc: v_mov_b32_e32 v66, s8
L_11e0:
  11e0: s_andn2_b32 exec_lo, s2, exec_lo
  11e4: s_cbranch_execz 7                                    ; -> L_1204
  11e8: s_load_dwordx4 s[8:11], s[4:5], 0x140
  11f0: s_waitcnt lgkmcnt(0)
  11f4: s_buffer_load_dword s8, s[8:11], 0x5e4
  11fc: s_waitcnt lgkmcnt(0)
  1200: v_mov_b32_e32 v66, s8
L_1204:
  1204: s_mov_b32 exec_lo, s1
  1208: v_or_b32_e32 v41, 16, v44
  120c: v_cmp_lt_f32_e64 s1, 0, v56
  1214: v_cndmask_b32_e64 v41, v44, v41, s1
L_121c:
  121c: s_andn2_b32 exec_lo, s13, exec_lo
  1220: s_cbranch_execz 84                                   ; -> L_1374
  1224: v_and_b32_e32 v41, 10, v44
  1228: s_mov_b32 s8, exec_lo
  122c: v_cmpx_eq_u32_e32 10, v41
  1230: v_or_b32_e32 v41, 16, v44
  1234: v_cmp_lt_f32_e64 s1, 0, v56
  123c: v_cndmask_b32_e64 v41, v44, v41, s1
  1244: s_andn2_b32 exec_lo, s8, exec_lo
  1248: s_cbranch_execz 72                                   ; -> L_136c
  124c: v_and_b32_e32 v54, 0x8040, v44
  1254: v_mov_b32_e32 v41, 0
  1258: s_mov_b32 s9, exec_lo
  125c: v_cmpx_ne_u32_e32 0x8040, v54
  1264: s_cbranch_execz 62                                   ; -> L_1360
  1268: v_and_b32_e32 v41, 0x1000, v44
  1270: s_mov_b32 s10, exec_lo
  1274: v_cmpx_eq_u32_e32 0, v41
  1278: s_cbranch_execz 37                                   ; -> L_1310
  127c: v_and_b32_e32 v41, 16, v44
  1280: s_mov_b32 s11, exec_lo
  1284: v_cmpx_eq_u32_e32 0, v41
  1288: s_cbranch_execz 17                                   ; -> L_12d0
  128c: v_and_b32_e32 v55, 0x4201, v44
  1294: v_mov_b32_e32 v41, 0
  1298: v_mov_b32_e32 v54, v44
  129c: s_mov_b32 s14, exec_lo
  12a0: v_cmpx_eq_u32_e32 0, v55
  12a4: v_cmp_ne_u32_e64 s1, 0, v44
  12ac: v_cmp_lt_f32_e64 s2, 0, v56
  12b4: v_or_b32_e32 v54, 16, v44
  12b8: s_and_b32 s1, s2, s1
  12bc: v_cndmask_b32_e64 v41, 0, v56, s1
  12c4: v_cndmask_b32_e64 v54, v44, v54, s1
  12cc: s_mov_b32 exec_lo, s14
L_12d0:
  12d0: s_andn2_b32 exec_lo, s11, exec_lo
  12d4: s_cbranch_execz 13                                   ; -> L_130c
  12d8: s_mov_b32 s1, exec_lo
  12dc: v_cmpx_eq_u32_e32 27, v64
  12e0: v_mul_legacy_f32_e32 v41, 0x437f0000, v56            ; 0x437f0000=255f
  12e8: v_cvt_u32_f32_e32 v41, v41
  12ec: v_bfe_u32 v41, v41, 4, 4
  12f4: v_cvt_f32_ubyte0_e32 v41, v41
  12f8: v_mul_legacy_f32_e32 v65, 0x3d888889, v41            ; 0x3d888889=0.06666667f
  1300: s_mov_b32 exec_lo, s1
  1304: v_mov_b32_e32 v41, v65
  1308: v_mov_b32_e32 v54, v44
L_130c:
  130c: s_mov_b32 exec_lo, s11
L_1310:
  1310: s_andn2_b32 exec_lo, s10, exec_lo
  1314: s_cbranch_execz 16                                   ; -> L_1358
  1318: v_and_b32_e32 v54, 0x20010, v44
  1320: v_mov_b32_e32 v41, 0
  1324: s_mov_b32 s1, exec_lo
  1328: v_cmpx_eq_u32_e32 0x20010, v54
  1330: v_mul_legacy_f32_e32 v41, 0x437f0000, v56            ; 0x437f0000=255f
  1338: v_cvt_u32_f32_e32 v41, v41
  133c: v_bfe_u32 v41, v41, 4, 4
  1344: v_cvt_f32_ubyte0_e32 v41, v41
  1348: v_mul_legacy_f32_e32 v41, 0x3d888889, v41            ; 0x3d888889=0.06666667f
  1350: s_mov_b32 exec_lo, s1
  1354: v_mov_b32_e32 v54, v44
L_1358:
  1358: s_mov_b32 exec_lo, s10
  135c: v_mov_b32_e32 v44, v54
L_1360:
  1360: s_mov_b32 exec_lo, s9
  1364: v_mov_b32_e32 v65, v41
  1368: v_mov_b32_e32 v41, v44
L_136c:
  136c: s_mov_b32 exec_lo, s8
  1370: v_mov_b32_e32 v66, 0
L_1374:
  1374: s_mov_b32 exec_lo, s13
  1378: v_mov_b32_e32 v54, v65
  137c: v_mov_b32_e32 v44, v41
L_1380:
  1380: s_mov_b32 exec_lo, s12
  1384: v_mov_b32_e32 v73, v50
  1388: v_mov_b32_e32 v74, v51
  138c: v_mov_b32_e32 v75, v52
L_1390:
  1390: s_andn2_b32 exec_lo, s25, exec_lo
  1394: s_cbranch_execz 0x151                                ; -> L_18dc
  1398: s_load_dwordx4 s[8:11], s[4:5], 0xa0
  13a0: v_cvt_f32_u32_e32 v56, v31
  13a4: v_cvt_f32_u32_e32 v64, v30
  13a8: s_mov_b32 s26, exec_lo
  13ac: v_fmac_f32_e32 v64, s36, v56
  13b0: v_cvt_u32_f32_e32 v56, v64
  13b4: v_lshrrev_b32_e32 v64, 5, v56
  13b8: v_lshlrev_b32_e64 v56, v56, 1
  13c0: s_waitcnt lgkmcnt(0)
  13c4: buffer_load_format_x v64, v64, s[8:11], 0 idxen
  13cc: s_waitcnt vmcnt(0)
  13d0: v_and_b32_e32 v56, v56, v64
  13d4: v_and_b32_e32 v64, 0x2000, v44
  13dc: v_cmp_ne_u32_e64 s1, 0, v56
  13e4: v_cmpx_eq_u32_e32 0, v64
  13e8: s_cbranch_execz 0xf5                                 ; -> L_17c0
  13ec: v_lshrrev_b32_e32 v64, 10, v44
  13f0: v_mov_b32_e32 v66, 0
  13f4: v_mov_b32_e32 v65, 0
  13f8: v_mov_b32_e32 v73, v50
  13fc: v_mov_b32_e32 v74, v51
  1400: v_and_b32_e32 v70, 1, v64
  1404: v_mov_b32_e32 v75, v52
  1408: v_mov_b32_e32 v64, v66
  140c: s_mov_b32 s27, exec_lo
  1410: v_cmpx_eq_u32_e32 1, v70
  1414: s_cbranch_execz 0xe8                                 ; -> L_17b8
  1418: s_load_dwordx4 s[8:11], s[4:5], 0x140
  1420: v_mul_legacy_f32_e32 v57, 0x437f0000, v57            ; 0x437f0000=255f
  1428: v_mul_legacy_f32_e32 v61, 0x437f0000, v61            ; 0x437f0000=255f
  1430: s_load_dwordx4 s[16:19], s[4:5], 0x840
  1438: v_mov_b32_e32 v70, 0
  143c: v_mov_b32_e32 v72, 1.0
  1440: v_cvt_u32_f32_e32 v64, v57
  1444: v_mul_legacy_f32_e32 v57, 0x437f0000, v60            ; 0x437f0000=255f
  144c: v_cvt_u32_f32_e32 v65, v61
  1450: v_mov_b32_e32 v73, v50
  1454: v_mov_b32_e32 v74, v51
  1458: v_bfe_u32 v64, v64, 6, 1
  1460: v_cvt_u32_f32_e32 v57, v57
  1464: v_lshlrev_b32_e32 v61, 8, v65
  1468: v_mov_b32_e32 v75, v52
  146c: v_mov_b32_e32 v71, v70
  1470: v_mov_b32_e32 v76, v70
  1474: v_mov_b32_e32 v66, v70
  1478: v_and_or_b32 v61, v61, 0x700, v57
  1484: v_and_b32_e32 v57, 8, v65
  1488: s_waitcnt lgkmcnt(0)
  148c: s_buffer_load_dword s28, s[8:11], 0x5dc
  1494: v_mov_b32_e32 v65, v72
  1498: v_mov_b32_e32 v77, v70
  149c: v_mov_b32_e32 v79, v72
  14a0: v_cmp_eq_u32_e64 s2, 0, v57
  14a8: v_mov_b32_e32 v78, v70
  14ac: s_mov_b32 s29, exec_lo
  14b0: v_cndmask_b32_e64 v57, 0, v62, s2
  14b8: v_cmpx_ne_u32_e32 0x7ff, v61
  14c0: s_cbranch_execz 89                                   ; -> L_1628
  14c4: s_load_dwordx4 s[8:11], s[4:5], 0x1e0
  14cc: v_mov_b32_e32 v73, v50
  14d0: v_mov_b32_e32 v74, v51
  14d4: v_mov_b32_e32 v75, v52
  14d8: s_mov_b32 s30, exec_lo
  14dc: s_waitcnt lgkmcnt(0)
  14e0: buffer_load_dwordx3 v[77:79], v61, s[8:11], 0 idxen
  14e8: buffer_load_dwordx3 v[70:72], v61, s[8:11], 0 idxen offset:12
  14f0: s_waitcnt vmcnt(0)
  14f4: v_mul_legacy_f32_e32 v65, v78, v71
  14f8: v_fmac_f32_e32 v65, v77, v70
  14fc: v_fmac_f32_e32 v65, v79, v72
  1500: v_fma_f32 v66, v71, -v65, v78
  1508: v_fma_f32 v80, v70, -v65, v77
  1510: v_fma_f32 v81, v72, -v65, v79
  1518: v_mul_legacy_f32_e32 v76, v66, v66
  151c: v_fmac_f32_e32 v76, v80, v80
  1520: v_fmac_f32_e32 v76, v81, v81
  1524: v_rsq_f32_e32 v65, v76
  1528: v_mul_legacy_f32_e32 v76, v66, v65
  152c: v_mul_legacy_f32_e32 v66, v81, v65
  1530: v_mul_legacy_f32_e32 v81, v72, v77
  1534: v_mul_legacy_f32_e32 v65, v80, v65
  1538: v_mul_legacy_f32_e32 v80, v71, v79
  153c: v_fma_f32 v79, v70, v79, -v81
  1544: v_fma_f32 v80, v72, v78, -v80
  154c: v_mul_legacy_f32_e32 v78, v70, v78
  1550: v_mul_legacy_f32_e32 v81, v79, v79
  1554: v_fma_f32 v78, v71, v77, -v78
  155c: v_fmac_f32_e32 v81, v80, v80
  1560: v_fmac_f32_e32 v81, v78, v78
  1564: v_rsq_f32_e32 v81, v81
  1568: v_mul_legacy_f32_e32 v77, v80, v81
  156c: v_mul_legacy_f32_e32 v79, v79, v81
  1570: v_mul_legacy_f32_e32 v78, v78, v81
  1574: v_cmpx_gt_f32_e32 1.0, v62
  1578: s_cbranch_execz 43                                   ; -> L_1628
  157c: s_buffer_load_dwordx2 s[2:3], s[16:19], 56
  1584: s_load_dwordx8 s[8:15], s[4:5], 0x2c0
  158c: s_mov_b32 s20, 0
  1590: s_mov_b32 s21, 0xc00000
  1598: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  15a0: s_mov_b32 s23, 0
  15a4: v_sub_f32_e32 v62, 1.0, v62
  15a8: s_waitcnt lgkmcnt(0)
  15ac: v_mul_legacy_f32_e32 v73, s3, v54
  15b0: v_mul_legacy_f32_e32 v74, s3, v55
  15b4: image_sample_lz v[73:74], [v73,v74], s[8:15], s[20:23] dmask:0x3 dim:SQ_RSRC_IMG_2D
  15c0: s_waitcnt vmcnt(0)
  15c4: v_fma_f32 v74, v74, 2.0, -1.0
  15cc: v_fma_f32 v73, v73, 2.0, -1.0
  15d4: v_mul_legacy_f32_e32 v74, s2, v74
  15d8: v_mul_legacy_f32_e32 v73, s2, v73
  15dc: v_mul_legacy_f32_e32 v75, v74, v79
  15e0: v_mul_legacy_f32_e32 v80, v74, v77
  15e4: v_mul_legacy_f32_e32 v74, v74, v78
  15e8: v_fmac_f32_e32 v75, v73, v76
  15ec: v_fmac_f32_e32 v80, v73, v65
  15f0: v_fmac_f32_e32 v74, v73, v66
  15f4: v_fma_f32 v75, v75, v62, v51
  15fc: v_fma_f32 v73, v80, v62, v50
  1604: v_fma_f32 v62, v74, v62, v52
  160c: v_mul_legacy_f32_e32 v80, v75, v75
  1610: v_fmac_f32_e32 v80, v73, v73
  1614: v_fmac_f32_e32 v80, v62, v62
  1618: v_rsq_f32_e32 v80, v80
  161c: v_mul_legacy_f32_e32 v74, v75, v80
  1620: v_mul_legacy_f32_e32 v73, v73, v80
  1624: v_mul_legacy_f32_e32 v75, v62, v80
L_1628:
  1628: s_mov_b32 exec_lo, s29
  162c: v_sub_f32_e32 v62, v67, v74
  1630: v_sub_f32_e32 v41, v41, v73
  1634: v_sub_f32_e32 v67, v68, v75
  1638: v_cmp_lt_f32_e64 s2, 0x3ca0a0a1, v57                 ; 0x3ca0a0a1=0.01960784f
  1644: v_cmp_ne_u32_e64 s3, 0x7ff, v61
  1650: v_fmac_f32_e32 v74, v62, v69
  1654: v_fmac_f32_e32 v73, v41, v69
  1658: v_fmac_f32_e32 v75, v67, v69
  165c: s_and_b32 s2, s2, s3
  1660: v_mul_legacy_f32_e32 v41, v74, v74
  1664: v_fmac_f32_e32 v41, v73, v73
  1668: v_fmac_f32_e32 v41, v75, v75
  166c: v_rsq_f32_e32 v62, v41
  1670: v_mul_legacy_f32_e32 v41, v62, v73
  1674: v_mul_legacy_f32_e32 v67, v62, v74
  1678: v_mul_legacy_f32_e32 v68, v62, v75
  167c: v_or_b32_e32 v62, 1, v44
  1680: v_mov_b32_e32 v73, v50
  1684: v_mov_b32_e32 v74, v51
  1688: v_mov_b32_e32 v75, v52
  168c: s_and_saveexec_b32 s2, s2
  1690: s_cbranch_execz 68                                   ; -> L_17a4
  1694: v_fma_f32 v55, v55, 2.0, -1.0
  169c: v_fma_f32 v54, v54, 2.0, -1.0
  16a4: s_buffer_load_dwordx4 s[8:11], s[16:19], 80
  16ac: v_mul_legacy_f32_e32 v61, v55, v55
  16b0: v_mul_legacy_f32_e32 v62, v76, v54
  16b4: v_mul_legacy_f32_e32 v65, v65, v54
  16b8: v_fmac_f32_e32 v61, v54, v54
  16bc: v_fmac_f32_e32 v62, v79, v55
  16c0: v_mul_legacy_f32_e32 v54, v66, v54
  16c4: v_fmac_f32_e32 v65, v77, v55
  16c8: v_sqrt_f32_e32 v61, v61
  16cc: v_mul_legacy_f32_e32 v66, v62, v62
  16d0: v_fmac_f32_e32 v54, v78, v55
  16d4: v_fmac_f32_e32 v66, v65, v65
  16d8: s_waitcnt lgkmcnt(0)
  16dc: v_mul_legacy_f32_e64 v55, s8, v61 clamp
  16e4: v_fmac_f32_e32 v66, v54, v54
  16e8: v_log_f32_e32 v55, v55
  16ec: v_rsq_f32_e32 v61, v66
  16f0: v_mul_legacy_f32_e32 v55, s10, v55
  16f4: v_fma_f32 v62, -v62, v61, -v71
  16fc: v_exp_f32_e32 v55, v55
  1700: v_fma_f32 v65, -v65, v61, -v70
  1708: v_fma_f32 v54, -v54, v61, -v72
  1710: v_mul_legacy_f32_e32 v66, s9, v62
  1714: v_fmac_f32_e32 v71, s9, v62
  1718: v_mul_legacy_f32_e32 v61, s9, v65
  171c: v_fmac_f32_e32 v70, s9, v65
  1720: v_mul_legacy_f32_e32 v62, s9, v54
  1724: v_fmac_f32_e32 v72, s9, v54
  1728: v_fmac_f32_e64 v71, -v55, v66
  1730: v_fmac_f32_e64 v70, -v55, v61
  1738: v_fmac_f32_e64 v72, -v55, v62
  1740: v_mul_legacy_f32_e32 v54, v71, v71
  1744: v_fmac_f32_e32 v54, v70, v70
  1748: v_fmac_f32_e32 v54, v72, v72
  174c: v_rsq_f32_e32 v54, v54
  1750: v_fma_f32 v55, v71, v54, -v51
  1758: v_fma_f32 v61, v70, v54, -v50
  1760: v_fma_f32 v54, v72, v54, -v52
  1768: v_fma_f32 v55, v55, v57, v51
  1770: v_fma_f32 v61, v61, v57, v50
  1778: v_fma_f32 v54, v54, v57, v52
  1780: v_mul_legacy_f32_e32 v62, v55, v55
  1784: v_fmac_f32_e32 v62, v61, v61
  1788: v_fmac_f32_e32 v62, v54, v54
  178c: v_rsq_f32_e32 v57, v62
  1790: v_or_b32_e32 v62, 0x805, v44
  1798: v_mul_legacy_f32_e32 v73, v61, v57
  179c: v_mul_legacy_f32_e32 v74, v55, v57
  17a0: v_mul_legacy_f32_e32 v75, v54, v57
L_17a4:
  17a4: s_mov_b32 exec_lo, s2
  17a8: v_mov_b32_e32 v44, v62
  17ac: s_waitcnt lgkmcnt(0)
  17b0: v_mov_b32_e32 v66, s28
  17b4: v_mov_b32_e32 v65, v69
L_17b8:
  17b8: s_mov_b32 exec_lo, s27
  17bc: v_mov_b32_e32 v54, 0
L_17c0:
  17c0: s_andn2_b32 exec_lo, s26, exec_lo
  17c4: s_cbranch_execz 45                                   ; -> L_187c
  17c8: v_mul_legacy_f32_e32 v54, 0x437f0000, v60            ; 0x437f0000=255f
  17d0: v_or_b32_e32 v44, 16, v44
  17d4: v_mov_b32_e32 v64, 0
  17d8: s_mov_b32 s2, exec_lo
  17dc: v_cvt_u32_f32_e32 v55, v54
  17e0: v_cndmask_b32_e64 v54, 0, v69, s1
  17e8: v_and_b32_e32 v66, 0x7f, v55
  17f0: v_and_or_b32 v55, v55, 0x80, v56
  17fc: v_cmpx_ne_u32_e32 0, v55
  1800: v_mul_legacy_f32_e32 v55, 0x437f0000, v57            ; 0x437f0000=255f
  1808: v_cvt_u32_f32_e32 v55, v55
  180c: v_bfe_u32 v64, v55, 6, 1
  1814: s_mov_b32 exec_lo, s2
  1818: v_mov_b32_e32 v65, 0
  181c: s_and_saveexec_b32 s1, s1
  1820: s_cbranch_execz 17                                   ; -> L_1868
  1824: v_sub_f32_e32 v55, v67, v51
  1828: v_sub_f32_e32 v41, v41, v50
  182c: v_sub_f32_e32 v57, v68, v52
  1830: v_mov_b32_e32 v65, v69
  1834: v_fma_f32 v55, v54, v55, v51
  183c: v_fma_f32 v41, v54, v41, v50
  1844: v_fma_f32 v54, v54, v57, v52
  184c: v_mul_legacy_f32_e32 v60, v55, v55
  1850: v_fmac_f32_e32 v60, v41, v41
  1854: v_fmac_f32_e32 v60, v54, v54
  1858: v_rsq_f32_e32 v57, v60
  185c: v_mul_legacy_f32_e32 v41, v57, v41
  1860: v_mul_legacy_f32_e32 v67, v57, v55
  1864: v_mul_legacy_f32_e32 v68, v57, v54
L_1868:
  1868: s_mov_b32 exec_lo, s1
  186c: v_mov_b32_e32 v73, v50
  1870: v_mov_b32_e32 v74, v51
  1874: v_mov_b32_e32 v75, v52
  1878: v_mov_b32_e32 v54, v63
L_187c:
  187c: s_mov_b32 exec_lo, s26
  1880: v_and_or_b32 v55, v44, 0x400, v56
  188c: v_cmp_ne_u32_e64 s2, 0, v64
  1894: v_cmp_ne_u32_e64 s1, 0, v55
  189c: s_and_b32 s1, s1, s2
  18a0: s_and_saveexec_b32 s1, s1
  18a4: s_cbranch_execz 13                                   ; -> L_18dc
  18a8: v_sub_f32_e32 v55, v67, v74
  18ac: v_sub_f32_e32 v41, v41, v73
  18b0: v_fmac_f32_e32 v74, v65, v55
  18b4: v_sub_f32_e32 v55, v68, v75
  18b8: v_fmac_f32_e32 v73, v65, v41
  18bc: v_mul_legacy_f32_e32 v41, v74, v74
  18c0: v_fmac_f32_e32 v75, v65, v55
  18c4: v_fmac_f32_e32 v41, v73, v73
  18c8: v_fmac_f32_e32 v41, v75, v75
  18cc: v_rsq_f32_e32 v41, v41
  18d0: v_mul_legacy_f32_e32 v73, v41, v73
  18d4: v_mul_legacy_f32_e32 v74, v41, v74
  18d8: v_mul_legacy_f32_e32 v75, v41, v75
L_18dc:
  18dc: s_mov_b32 exec_lo, s25
  18e0: v_mov_b32_e32 v65, v54
L_18e4:
  18e4: s_mov_b32 exec_lo, s24
  18e8: v_sub_f32_e64 v41, s56, s57
  18f0: v_fma_f32 v41, v41, v37, s57
  18f8: s_and_saveexec_b32 s1, vcc_lo
  18fc: s_cbranch_execz 8                                    ; -> L_1920
  1900: s_buffer_load_dwordx2 s[2:3], s[44:47], 0xc0
  1908: s_waitcnt lgkmcnt(0)
  190c: v_sub_f32_e64 v54, s2, s3
  1914: v_sub_f32_e32 v55, s3, v41
  1918: v_fmac_f32_e32 v55, v54, v37
  191c: v_fmac_f32_e32 v41, v55, v42
L_1920:
  1920: s_mov_b32 exec_lo, s1
  1924: v_mul_legacy_f32_e32 v54, v39, v51
  1928: v_cmp_eq_f32_e64 s2, 0, v65
  1930: v_mov_b32_e32 v37, 0
  1934: v_mov_b32_e32 v56, 0
  1938: v_fmac_f32_e32 v54, v38, v50
  193c: v_mov_b32_e32 v55, v37
  1940: v_mov_b32_e32 v42, v37
  1944: v_fmac_f32_e32 v54, v40, v52
  1948: v_cmp_ge_f32_e64 s1, 0, v54
  1950: s_and_b32 s1, s2, s1
  1954: s_and_b32 s2, s84, exec_lo
  1958: s_and_b32 s1, s1, exec_lo
  195c: s_and_b32 s1, s1, s2
  1960: s_xor_b32 s1, s1, s2
  1964: s_bcnt1_i32_b32 s1, s1
  1968: s_cbranch_scc0 0xf32                                 ; -> L_5634
  196c: s_load_dwordx8 s[8:15], s[4:5], 0x320
  1974: v_mul_legacy_f32_e32 v55, v59, v74
  1978: v_and_b32_e32 v44, 0xc20, v44
  1980: v_cmp_lt_f32_e64 s2, 0, v65
  1988: s_mov_b32 s16, exec_lo
  198c: v_fmac_f32_e32 v55, v58, v73
  1990: v_cmp_eq_u32_e64 s1, 0, v44
  1998: v_mov_b32_e32 v44, 0x3ba3d70a                        ; 0x3ba3d70a=0.005f
  19a0: v_fmac_f32_e32 v55, v45, v75
  19a4: s_and_b32 s1, s2, s1
  19a8: v_mul_legacy_f32_e32 v45, v55, v55
  19ac: v_mul_legacy_f32_e32 v55, 0x3b23d70a, v16            ; 0x3b23d70a=0.0025f
  19b4: s_waitcnt lgkmcnt(0)
  19b8: image_load v42, v[30:31], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  19c0: v_fma_f32 v45, -v45, v45, 1.0 clamp
  19c8: s_buffer_load_dwordx2 s[12:13], s[32:35], 0x100
  19d0: s_waitcnt vmcnt(0)
  19d4: v_and_b32_e32 v37, 7, v42
  19d8: v_and_b32_e32 v42, 3, v42
  19dc: v_cmp_ne_u32_e64 s3, 5, v37
  19e4: s_and_b32 s1, s1, s3
  19e8: v_cndmask_b32_e64 v44, 0x3a83126f, v44, s1           ; 0x3a83126f=0.001f
  19f4: v_cmp_eq_u32_e64 s1, 1, v42
  19fc: v_fmac_f32_e32 v44, v43, v44
  1a00: v_cndmask_b32_e64 v42, v55, 0, s1
  1a08: v_mul_legacy_f32_e32 v43, v44, v45
  1a0c: v_max_f32_e32 v42, v43, v42
  1a10: v_fma_f32 v43, v42, v50, v47
  1a18: v_fma_f32 v44, v42, v51, v48
  1a20: v_fma_f32 v45, v42, v52, v49
  1a28: v_cndmask_b32_e64 v42, 32, 16, vcc_lo
  1a30: s_waitcnt lgkmcnt(0)
  1a34: v_cmpx_le_f32_e32 s12, v16
  1a38: s_cbranch_execz 64                                   ; -> L_1b3c
  1a3c: s_load_dwordx4 s[8:11], s[4:5], 0x140
  1a44: s_waitcnt lgkmcnt(0)
  1a48: s_buffer_load_dwordx2 s[14:15], s[8:11], 0x5fc
  1a50: s_buffer_load_dword s8, s[8:11], 0x5f0
  1a58: s_waitcnt lgkmcnt(0)
  1a5c: v_add_nc_u32_e32 v55, s14, v30
  1a60: v_add_nc_u32_e32 v56, s15, v31
  1a64: v_cvt_f32_u32_e32 v55, v55
  1a68: v_cvt_f32_u32_e32 v56, v56
  1a6c: v_mul_legacy_f32_e32 v55, 0x3eaaaaab, v55            ; 0x3eaaaaab=0.3333333f
  1a74: v_mul_legacy_f32_e32 v56, 0x3eaaaaab, v56            ; 0x3eaaaaab=0.3333333f
  1a7c: v_fract_f32_e32 v57, v55
  1a80: v_cmp_ge_f32_e64 vcc_lo, v55, -v55
  1a88: v_cndmask_b32_e64 v55, -v57, v57, vcc_lo
  1a90: v_fract_f32_e32 v57, v56
  1a94: v_cmp_ge_f32_e64 vcc_lo, v56, -v56
  1a9c: v_mul_legacy_f32_e32 v55, 0x40400000, v55            ; 0x40400000=3f
  1aa4: v_cndmask_b32_e64 v56, -v57, v57, vcc_lo
  1aac: v_fmac_f32_e32 v55, 0x41100000, v56                  ; 0x41100000=9f
  1ab4: v_cvt_i32_f32_e32 v55, v55
  1ab8: v_add_nc_u32_e32 v55, s8, v55
  1abc: s_mov_b32 s8, exec_lo
  1ac0: v_mul_hi_u32 v56, 0x38e38e39, v55                    ; 0x38e38e39=0.0001085069f
  1acc: v_lshrrev_b32_e32 v56, 1, v56
  1ad0: v_lshl_add_u32 v56, v56, 3, v56
  1ad8: v_sub_nc_u32_e32 v56, v55, v56
  1adc: v_mov_b32_e32 v55, 0x3f666666                        ; 0x3f666666=0.9f
  1ae4: v_cmpx_ne_u32_e32 0, v56
  1ae8: v_lshl_add_u32 v55, v56, 2, 28
  1af0: v_and_b32_e32 v55, 28, v55
  1af4: v_bfe_u32 v55, 0x18476352, v55, 4                    ; 0x18476352=f16(937,0.0020885)
  1b00: v_cvt_f32_ubyte0_e32 v55, v55
  1b04: v_mul_legacy_f32_e32 v55, 0x3dcccccd, v55            ; 0x3dcccccd=0.1f
  1b0c: s_mov_b32 exec_lo, s8
  1b10: v_sub_f32_e64 v56, s13, s12
  1b18: v_subrev_f32_e32 v57, s12, v16
  1b1c: v_rcp_f32_e32 v56, v56
  1b20: v_mul_legacy_f32_e64 v56, v57, v56 clamp
  1b28: v_cmp_gt_f32_e32 vcc_lo, v55, v56
  1b2c: v_cndmask_b32_e64 v55, 0x80, 0, vcc_lo
  1b38: v_or_b32_e32 v42, v55, v42
L_1b3c:
  1b3c: s_mov_b32 exec_lo, s16
  1b40: v_cmp_gt_f32_e32 vcc_lo, 0, v54
  1b44: s_and_b32 s2, s2, s3
  1b48: s_and_b32 s2, s2, vcc_lo
  1b4c: s_and_saveexec_b32 s2, s2
  1b50: s_cbranch_execz 64                                   ; -> L_1c54
  1b54: v_mov_b32_e32 v55, 0
  1b58: s_mov_b32 s3, exec_lo
  1b5c: v_cmpx_eq_u32_e32 0, v37
  1b60: s_cbranch_execz 20                                   ; -> L_1bb4
  1b64: s_load_dwordx4 s[8:11], s[4:5], 0x260
  1b6c: s_waitcnt lgkmcnt(0)
  1b70: s_nop 0
  1b74: buffer_load_dword v37, v53, s[8:11], 0 idxen offset:12
  1b7c: v_nop
  1b80: s_load_dwordx4 s[8:11], s[4:5], 96
  1b88: s_waitcnt vmcnt(0)
  1b8c: v_lshrrev_b32_e32 v37, 16, v37
  1b90: s_waitcnt lgkmcnt(0)
  1b94: buffer_load_dword v37, v37, s[8:11], 0 idxen offset:24
  1b9c: s_waitcnt vmcnt(0)
  1ba0: v_lshrrev_b32_e32 v37, 20, v37
  1ba4: v_and_b32_e32 v37, 1, v37
  1ba8: v_cmp_eq_u32_e32 vcc_lo, 1, v37
  1bac: v_cndmask_b32_e64 v55, 0, -1, vcc_lo
L_1bb4:
  1bb4: s_mov_b32 exec_lo, s3
  1bb8: v_cmp_eq_u32_e32 vcc_lo, -1, v55
  1bbc: s_xor_b32 s3, vcc_lo, -1
  1bc0: s_and_saveexec_b32 s3, s3
  1bc4: s_cbranch_execz 35                                   ; -> L_1c54
  1bc8: v_mov_b32_e32 v37, 0x3cf5c28f                        ; 0x3cf5c28f=0.03f
  1bd0: v_cndmask_b32_e64 v37, 0x3dcccccd, v37, s1           ; 0x3dcccccd=0.1f
  1bdc: s_mov_b32 s1, exec_lo
  1be0: v_cmpx_ne_u32_e32 0, v66
  1be4: s_cbranch_execz 17                                   ; -> L_1c2c
  1be8: s_load_dwordx4 s[8:11], s[4:5], 0x280
  1bf0: v_sub_f32_e32 v45, 1.0, v65
  1bf4: v_log_f32_e32 v45, v45
  1bf8: s_waitcnt lgkmcnt(0)
  1bfc: buffer_load_dword v43, v66, s[8:11], 0 idxen offset:36
  1c04: buffer_load_dword v37, v66, s[8:11], 0 idxen offset:40
  1c0c: buffer_load_dword v44, v66, s[8:11], 0 idxen offset:44
  1c14: s_waitcnt vmcnt(2)
  1c18: v_mul_legacy_f32_e32 v43, v45, v43
  1c1c: s_waitcnt vmcnt(0)
  1c20: v_sub_f32_e32 v44, v44, v37
  1c24: v_exp_f32_e32 v43, v43
  1c28: v_fmac_f32_e32 v37, v43, v44
L_1c2c:
  1c2c: s_mov_b32 exec_lo, s1
  1c30: v_fmac_f32_e64 v47, -v37, v50
  1c38: v_fmac_f32_e64 v48, -v37, v51
  1c40: v_fmac_f32_e64 v49, -v37, v52
  1c48: v_mov_b32_e32 v43, v47
  1c4c: v_mov_b32_e32 v44, v48
  1c50: v_mov_b32_e32 v45, v49
L_1c54:
  1c54: s_mov_b32 exec_lo, s2
  1c58: s_load_dwordx4 s[16:19], s[80:81], 64
  1c60: v_add_f32_e32 v47, 0xc30c0000, v16                   ; 0xc30c0000=-140f
  1c68: v_max_f32_e64 v37, 0x3dcccccd, |v54|                 ; 0x3dcccccd=0.1f
  1c74: s_and_b32 s1, s84, exec_lo
  1c78: s_mov_b32 s3, 0
  1c7c: s_ff1_i32_b32 s1, s1
  1c80: v_mul_legacy_f32_e64 v47, 0x3c888889, v47 clamp      ; 0x3c888889=0.01666667f
  1c8c: v_rcp_f32_e32 v37, v37
  1c90: v_mov_b32_e32 v54, 0x45800000                        ; 0x45800000=4096f
  1c98: s_mov_b32 s53, 0
  1c9c: v_madak_f32 v48, -2.0, v47, 0x40400000               ; 0x40400000=3f
  1ca4: v_mul_legacy_f32_e32 v47, v47, v47
  1ca8: v_mul_legacy_f32_e32 v49, 0xc0a00000, v47            ; 0xc0a00000=-5f
  1cb0: v_add_f32_e32 v47, v46, v34
  1cb4: v_add_f32_e32 v46, 0x41080000, v46                   ; 0x41080000=8.5f
  1cbc: s_waitcnt lgkmcnt(0)
  1cc0: s_and_b32 s17, s17, 0xffff
  1cc8: s_lshr_b64 s[28:29], s[16:17], 8
  1ccc: v_max_f32_e32 v55, 0x3a83126f, v47                   ; 0x3a83126f=0.001f
  1cd4: v_fmac_f32_e32 v46, 0x3e4ccccd, v37                  ; 0x3e4ccccd=0.2f
  1cdc: v_mov_b32_e32 v37, s28
  1ce0: v_add_f32_e32 v47, v46, v55
  1ce4: v_readlane_b32 s2, v37, s1
  1cec: v_mov_b32_e32 v46, 0
  1cf0: v_fmac_f32_e32 v47, v49, v48
  1cf4: s_lshl_b64 s[8:9], s[2:3], 8
  1cf8: v_mov_b32_e32 v58, v46
  1cfc: s_or_b32 s8, s8, 48
  1d00: v_mbcnt_lo_u32_b32 v49, -1, 0
  1d08: s_load_dword s55, s[8:9], null
  1d10: v_writelane_b32 v58, 0, 12
  1d18: v_writelane_b32 v58, 0, 13
  1d20: v_writelane_b32 v58, 0, 14
  1d28: s_waitcnt lgkmcnt(0)
  1d2c: s_cmp_gt_i32 s55, 0
  1d30: s_cselect_b32 s1, exec_lo, 0
  1d34: s_and_b32 s3, s84, exec_lo
  1d38: s_and_b32 s1, s1, exec_lo
  1d3c: s_and_b32 s38, s1, s3
  1d40: s_cmp_lg_u32 s38, 0
  1d44: s_cbranch_scc0 0x3b9                                 ; -> L_2c2c
  1d48: v_mov_b32_e32 v46, 0
  1d4c: v_bfi_b32 v48, 0xffffff80, 0, 0
  1d58: v_rcp_f32_e32 v37, v40
  1d5c: v_mov_b32_e32 v54, 0x45800000                        ; 0x45800000=4096f
  1d64: s_mov_b32 s14, s38
  1d68: v_mov_b32_e32 v50, v46
  1d6c: v_readfirstlane_b32 s39, v48
  1d70: v_rcp_f32_e32 v53, v39
  1d74: v_mov_b32_e32 v48, v46
  1d78: v_mov_b32_e32 v52, v46
  1d7c: v_mov_b32_e32 v51, v46
  1d80: v_mov_b32_e32 v56, v46
  1d84: v_rcp_f32_e32 v57, v38
  1d88: v_mov_b32_e32 v59, v46
  1d8c: s_nop 0
L_1d90:
  1d90: v_lshlrev_b32_e64 v71, v49, 1
  1d98: v_mov_b32_e32 v61, -1
  1d9c: s_and_b32 s1, s55, 7
  1da0: v_add_nc_u32_e32 v50, 1, v50
  1da4: s_cmp_lg_u32 s1, 6
  1da8: v_and_b32_e32 v62, s14, v71
  1dac: v_mov_b32_e32 v63, v61
  1db0: v_mov_b32_e32 v64, v61
  1db4: s_cselect_b32 s3, exec_lo, 0
  1db8: v_cmp_ne_u32_e32 vcc_lo, 0, v62
  1dbc: v_mov_b32_e32 v62, v61
  1dc0: s_and_b32 s3, s3, vcc_lo
  1dc4: s_and_saveexec_b32 s3, s3
  1dc8: s_cbranch_execz 13                                   ; -> L_1e00
  1dcc: s_nop 0
  1dd0: v_mov_b32_e32 v61, s55
  1dd4: s_mov_b32 s8, s2
  1dd8: s_brev_b32 s9, 1
  1ddc: s_mov_b32 s10, -1
  1de0: s_mov_b32 s11, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  1de8: image_bvh_intersect_ray v[61:64], [v61,v54,v43,v44,v45,v38,v39,v40,v57,v53,v37], s[8:11]
  1dfc: s_nop 0
L_1e00:
  1e00: s_mov_b32 exec_lo, s3
  1e04: s_mov_b32 s3, 0
  1e08: v_nop
  1e0c: s_lshr_b32 s10, s55, 3
  1e10: s_mov_b32 s11, 0
  1e14: s_lshl_b64 s[8:9], s[2:3], 8
  1e18: s_lshl_b64 s[18:19], s[10:11], 6
  1e1c: s_add_u32 s12, s18, s8
  1e20: s_addc_u32 s13, s19, s9
  1e24: s_or_b32 s3, s12, 48
  1e28: s_cmp_eq_u32 s1, 6
  1e2c: v_mov_b32_e32 v65, s3
  1e30: s_cselect_b32 s1, exec_lo, 0
  1e34: s_mov_b32 s9, s13
  1e38: v_readlane_b32 s3, v58, 14
  1e40: v_cndmask_b32_e64 v65, s12, v65, s1
  1e48: v_readfirstlane_b32 s8, v65
  1e4c: v_mov_b32_e32 v65, s3
  1e50: s_load_dwordx4 s[20:23], s[8:9], null
  1e58: s_mov_b32 null, 0
  1e5c: v_readlane_b32 s8, v58, 12
  1e64: v_readlane_b32 s9, v58, 13
  1e6c: v_max3_u32 v65, s8, s9, v65
  1e74: v_cmp_lt_u32_e32 vcc_lo, 7, v65
  1e78: s_cbranch_vccz 79                                    ; -> L_1fb8
  1e7c: s_nop 0
  1e80: v_mov_b32_e32 v66, s3
  1e84: v_med3_u32 v66, s8, s9, v66
  1e8c: v_cmp_lt_u32_e32 vcc_lo, 7, v66
  1e90: s_cbranch_vccz 51                                    ; -> L_1f60
  1e94: s_nop 0
  1e98: v_mov_b32_e32 v67, s3
  1e9c: v_min3_u32 v67, s8, s9, v67
  1ea4: v_cmp_lt_u32_e32 vcc_lo, 7, v67
  1ea8: s_cbranch_vccz 23                                    ; -> L_1f08
  1eac: s_nop 0
  1eb0: v_and_b32_e32 v67, 7, v67
  1eb4: v_mov_b32_e32 v68, s53
  1eb8: s_add_i32 s3, s53, 2
  1ebc: s_cmpk_lt_i32 s3, 0x101
  1ec0: s_cbranch_scc0 15                                    ; -> L_1f00
  1ec4: s_nop 0
  1ec8: v_add_nc_u32_e32 v68, 1, v67
  1ecc: v_readfirstlane_b32 s8, v67
  1ed0: s_lshl_b32 s10, s53, 2
  1ed4: v_mov_b32_e32 v67, s10
  1ed8: v_readfirstlane_b32 s9, v68
  1edc: v_readlane_b32 s8, v58, s8
  1ee4: v_mov_b32_e32 v68, s3
  1ee8: v_readlane_b32 s9, v58, s9
  1ef0: v_mov_b32_e32 v69, s8
  1ef4: v_mov_b32_e32 v70, s9
  1ef8: ds_write2_b32 v67, v69, v70 offset1:1
L_1f00:
  1f00: v_readfirstlane_b32 s53, v68
  1f04: s_nop 0
L_1f08:
  1f08: v_and_b32_e32 v66, 7, v66
  1f0c: v_mov_b32_e32 v67, s53
  1f10: s_add_i32 s3, s53, 2
  1f14: s_cmpk_lt_i32 s3, 0x101
  1f18: s_cbranch_scc0 15                                    ; -> L_1f58
  1f1c: s_nop 0
  1f20: v_add_nc_u32_e32 v67, 1, v66
  1f24: v_readfirstlane_b32 s8, v66
  1f28: s_lshl_b32 s10, s53, 2
  1f2c: v_mov_b32_e32 v66, s10
  1f30: v_readfirstlane_b32 s9, v67
  1f34: v_readlane_b32 s8, v58, s8
  1f3c: v_mov_b32_e32 v67, s3
  1f40: v_readlane_b32 s9, v58, s9
  1f48: v_mov_b32_e32 v68, s8
  1f4c: v_mov_b32_e32 v69, s9
  1f50: ds_write2_b32 v66, v68, v69 offset1:1
L_1f58:
  1f58: v_readfirstlane_b32 s53, v67
  1f5c: s_nop 0
L_1f60:
  1f60: v_and_b32_e32 v65, 7, v65
  1f64: v_mov_b32_e32 v66, s53
  1f68: s_add_i32 s3, s53, 2
  1f6c: s_cmpk_lt_i32 s3, 0x101
  1f70: s_cbranch_scc0 15                                    ; -> L_1fb0
  1f74: s_nop 0
  1f78: v_add_nc_u32_e32 v66, 1, v65
  1f7c: v_readfirstlane_b32 s8, v65
  1f80: s_lshl_b32 s10, s53, 2
  1f84: v_readfirstlane_b32 s9, v66
  1f88: v_readlane_b32 s8, v58, s8
  1f90: v_mov_b32_e32 v66, s3
  1f94: v_readlane_b32 s9, v58, s9
  1f9c: v_mov_b32_e32 v58, s10
  1fa0: v_mov_b32_e32 v65, s8
  1fa4: v_mov_b32_e32 v67, s9
  1fa8: ds_write2_b32 v58, v65, v67 offset1:1
L_1fb0:
  1fb0: v_readfirstlane_b32 s53, v66
  1fb4: s_nop 0
L_1fb8:
  1fb8: v_mov_b32_e32 v58, 0
  1fbc: s_and_b32 vcc_lo, exec_lo, s1
  1fc0: v_writelane_b32 v58, 0, 12
  1fc8: v_writelane_b32 v58, 0, 13
  1fd0: v_writelane_b32 v58, 0, 14
  1fd8: s_cbranch_vccz 73                                    ; -> L_2100
  1fdc: s_nop 0
  1fe0: s_waitcnt lgkmcnt(0)
  1fe4: s_and_b32 s1, s20, 0xe5000000                        ; 0xe5000000=f16(0,-1280)
  1fec: s_cmp_lg_u32 s1, 0
  1ff0: s_cselect_b32 s1, exec_lo, 0
  1ff4: s_and_b32 s3, s84, exec_lo
  1ff8: s_and_b32 s1, s1, exec_lo
  1ffc: s_and_b32 s1, s1, s3
  2000: s_and_b32 s20, s1, s14
  2004: s_cmp_lg_u32 s20, 0
  2008: s_cbranch_scc0 0xf9                                  ; -> L_23f0
  200c: s_nop 0
  2010: s_brev_b32 s3, -4
  2014: s_mov_b32 s2, s23
  2018: s_and_b32 s1, s22, s3
  201c: s_load_dwordx4 s[8:11], s[12:13], 64
  2024: s_cmp_lg_u32 s3, s1
  2028: s_mov_b32 s3, 0
  202c: s_cselect_b32 s1, s1, -1
  2030: s_lshl_b64 s[30:31], s[2:3], 8
  2034: s_mov_b32 s33, s31
  2038: s_mov_b32 s35, s31
  203c: s_or_b32 s32, s30, 52
  2040: s_or_b32 s34, s30, 56
  2044: s_waitcnt vmcnt(0)
  2048: v_mov_b32_e32 v62, s33
  204c: v_mov_b32_e32 v64, s35
  2050: v_mov_b32_e32 v61, s32
  2054: v_mov_b32_e32 v63, s34
  2058: s_cmp_gt_i32 s22, -1
  205c: global_load_dword v61, v[61:62], off
  2064: global_load_dword v62, v[63:64], off
  206c: s_waitcnt vmcnt(1)
  2070: v_lshrrev_b32_e32 v61, 6, v61
  2074: s_waitcnt vmcnt(0)
  2078: v_lshrrev_b32_e32 v62, 2, v62
  207c: v_sub_nc_u32_e32 v61, v61, v62
  2080: s_cbranch_scc0 0xdf                                  ; -> L_2400
  2084: s_nop 0
  2088: s_load_dwordx4 s[24:27], s[12:13], 80
  2090: s_load_dwordx4 s[12:15], s[12:13], 96
  2098: s_waitcnt lgkmcnt(0)
  209c: v_mul_legacy_f32_e32 v62, s11, v38
  20a0: v_fma_f32 v65, s11, v43, s8
  20a8: v_mul_legacy_f32_e32 v63, s27, v39
  20ac: v_mul_legacy_f32_e32 v64, s14, v39
  20b0: v_fmac_f32_e32 v62, s24, v39
  20b4: v_fma_f32 v67, s27, v44, s9
  20bc: v_fma_f32 v68, s14, v44, s10
  20c4: v_fmac_f32_e32 v63, s26, v38
  20c8: v_fmac_f32_e32 v64, s13, v38
  20cc: v_fmac_f32_e32 v65, s24, v44
  20d0: v_fmac_f32_e32 v67, s26, v43
  20d4: v_fmac_f32_e32 v68, s13, v43
  20d8: v_fmac_f32_e32 v62, s25, v40
  20dc: v_fmac_f32_e32 v63, s12, v40
  20e0: v_fmac_f32_e32 v64, s15, v40
  20e4: v_fmac_f32_e32 v65, s25, v45
  20e8: v_fmac_f32_e32 v67, s12, v45
  20ec: v_rcp_f32_e32 v66, v62
  20f0: v_fmac_f32_e32 v68, s15, v45
  20f4: v_rcp_f32_e32 v69, v63
  20f8: v_rcp_f32_e32 v70, v64
  20fc: s_branch 0xca                                        ; -> L_2428
L_2100:
  2100: s_waitcnt lgkmcnt(0)
  2104: s_max_i32 s1, s21, 0
  2108: s_and_b32 s8, s84, exec_lo
  210c: s_waitcnt vmcnt(0)
  2110: v_cmp_eq_u32_e32 vcc_lo, s1, v61
  2114: s_and_b32 s14, s84, exec_lo
  2118: s_max_i32 s3, s20, 0
  211c: s_and_b32 s30, s84, exec_lo
  2120: s_and_b32 s62, s84, exec_lo
  2124: s_and_b32 s8, vcc_lo, s8
  2128: v_cmp_eq_u32_e32 vcc_lo, s1, v62
  212c: s_bcnt1_i32_b32 s9, s8
  2130: v_writelane_b32 v58, s3, 6
  2138: s_bfe_u32 s9, s9, 0x180000
  2140: s_mul_i32 s11, s9, 32
  2144: s_and_b32 s9, s84, exec_lo
  2148: s_and_b32 s9, vcc_lo, s9
  214c: v_cmp_eq_u32_e32 vcc_lo, s1, v63
  2150: s_bcnt1_i32_b32 s10, s9
  2154: s_add_u32 s10, s10, s11
  2158: s_bfe_u32 s10, s10, 0x180000
  2160: s_mul_i32 s12, s10, 32
  2164: s_and_b32 s10, vcc_lo, s14
  2168: v_cmp_eq_u32_e32 vcc_lo, s1, v64
  216c: s_bcnt1_i32_b32 s11, s10
  2170: s_and_b32 s14, s84, exec_lo
  2174: s_add_u32 s11, s11, s12
  2178: s_bfe_u32 s11, s11, 0x180000
  2180: s_and_b32 s12, vcc_lo, s14
  2184: s_mul_i32 s13, s11, 32
  2188: s_bcnt1_i32_b32 s11, s12
  218c: s_add_u32 s11, s11, s13
  2190: s_and_b32 s13, s84, exec_lo
  2194: v_lshl_or_b32 v65, s11, 3, 4
  219c: s_max_i32 s11, s22, 0
  21a0: v_cmp_eq_u32_e32 vcc_lo, s11, v61
  21a4: s_and_b32 s13, vcc_lo, s13
  21a8: v_cmp_eq_u32_e32 vcc_lo, s11, v62
  21ac: s_bcnt1_i32_b32 s14, s13
  21b0: s_bfe_u32 s14, s14, 0x180000
  21b8: s_mul_i32 s18, s14, 32
  21bc: s_and_b32 s14, s84, exec_lo
  21c0: s_and_b32 s14, vcc_lo, s14
  21c4: v_cmp_eq_u32_e32 vcc_lo, s11, v63
  21c8: s_bcnt1_i32_b32 s15, s14
  21cc: s_add_u32 s15, s15, s18
  21d0: s_bfe_u32 s15, s15, 0x180000
  21d8: s_mul_i32 s19, s15, 32
  21dc: s_and_b32 s15, s84, exec_lo
  21e0: s_and_b32 s15, vcc_lo, s15
  21e4: v_cmp_eq_u32_e32 vcc_lo, s11, v64
  21e8: s_bcnt1_i32_b32 s18, s15
  21ec: s_add_u32 s18, s18, s19
  21f0: s_bfe_u32 s18, s18, 0x180000
  21f8: s_mul_i32 s20, s18, 32
  21fc: s_and_b32 s18, s84, exec_lo
  2200: s_and_b32 s19, vcc_lo, s18
  2204: s_bcnt1_i32_b32 s18, s19
  2208: s_add_u32 s18, s18, s20
  220c: s_and_b32 s20, s84, exec_lo
  2210: v_lshl_or_b32 v66, s18, 3, 2
  2218: s_max_i32 s18, s23, 0
  221c: v_cmp_eq_u32_e32 vcc_lo, s18, v61
  2220: s_and_b32 s20, vcc_lo, s20
  2224: v_cmp_eq_u32_e32 vcc_lo, s18, v62
  2228: s_bcnt1_i32_b32 s21, s20
  222c: s_bfe_u32 s21, s21, 0x180000
  2234: s_mul_i32 s23, s21, 32
  2238: s_and_b32 s21, s84, exec_lo
  223c: s_and_b32 s21, vcc_lo, s21
  2240: v_cmp_eq_u32_e32 vcc_lo, s18, v63
  2244: s_bcnt1_i32_b32 s22, s21
  2248: s_add_u32 s22, s22, s23
  224c: s_bfe_u32 s22, s22, 0x180000
  2254: s_mul_i32 s24, s22, 32
  2258: s_and_b32 s22, s84, exec_lo
  225c: s_and_b32 s22, vcc_lo, s22
  2260: v_cmp_eq_u32_e32 vcc_lo, s18, v64
  2264: s_bcnt1_i32_b32 s23, s22
  2268: s_add_u32 s23, s23, s24
  226c: s_bfe_u32 s23, s23, 0x180000
  2274: s_mul_i32 s25, s23, 32
  2278: s_and_b32 s23, s84, exec_lo
  227c: s_and_b32 s24, vcc_lo, s23
  2280: v_cmp_eq_u32_e32 vcc_lo, s3, v61
  2284: s_bcnt1_i32_b32 s23, s24
  2288: s_add_u32 s23, s23, s25
  228c: s_and_b32 s30, vcc_lo, s30
  2290: v_cmp_eq_u32_e32 vcc_lo, s3, v62
  2294: s_bcnt1_i32_b32 s26, s30
  2298: s_lshl_b32 s27, s23, 3
  229c: s_bfe_u32 s26, s26, 0x180000
  22a4: v_max3_u32 v62, v65, v66, s27
  22ac: s_and_b32 s32, vcc_lo, s62
  22b0: v_cmp_eq_u32_e32 vcc_lo, s3, v63
  22b4: s_mul_i32 s31, s26, 32
  22b8: s_bcnt1_i32_b32 s26, s32
  22bc: s_and_b32 s62, s84, exec_lo
  22c0: s_add_u32 s26, s26, s31
  22c4: s_and_b32 s33, vcc_lo, s62
  22c8: s_bfe_u32 s26, s26, 0x180000
  22d0: v_cmp_eq_u32_e32 vcc_lo, s3, v64
  22d4: s_mul_i32 s31, s26, 32
  22d8: s_bcnt1_i32_b32 s26, s33
  22dc: s_and_b32 s62, s84, exec_lo
  22e0: s_add_u32 s26, s26, s31
  22e4: s_and_b32 s34, vcc_lo, s62
  22e8: s_bfe_u32 s26, s26, 0x180000
  22f0: s_or_b32 s30, s32, s30
  22f4: s_mul_i32 s31, s26, 32
  22f8: s_bcnt1_i32_b32 s26, s34
  22fc: v_min3_u32 v67, v65, v66, s27
  2304: s_add_u32 s26, s26, s31
  2308: v_lshl_or_b32 v61, s26, 3, 6
  2310: v_readfirstlane_b32 s23, v67
  2314: v_med3_u32 v67, v65, v66, s27
  231c: v_max_u32_e32 v63, v61, v62
  2320: v_min_u32_e32 v61, v61, v62
  2324: v_readfirstlane_b32 s25, v67
  2328: v_readfirstlane_b32 s26, v63
  232c: v_readfirstlane_b32 s31, v61
  2330: v_mov_b32_e32 v61, s34
  2334: s_and_b32 s26, s26, 7
  2338: v_or3_b32 v61, s30, s33, v61
  2340: s_add_i32 s27, s26, 1
  2344: v_readfirstlane_b32 s30, v61
  2348: v_mov_b32_e32 v61, s12
  234c: v_writelane_b32 v58, s30, 7
  2354: v_writelane_b32 v58, s1, 4
  235c: s_or_b32 s1, s9, s8
  2360: v_or3_b32 v61, s1, s10, v61
  2368: v_readfirstlane_b32 s1, v61
  236c: v_mov_b32_e32 v61, s19
  2370: v_writelane_b32 v58, s1, 5
  2378: s_or_b32 s1, s14, s13
  237c: v_or3_b32 v61, s1, s15, v61
  2384: v_writelane_b32 v58, s11, 2
  238c: v_readfirstlane_b32 s1, v61
  2390: v_mov_b32_e32 v61, s24
  2394: v_writelane_b32 v58, s1, 3
  239c: s_or_b32 s1, s21, s20
  23a0: v_or3_b32 v61, s1, s22, v61
  23a8: v_writelane_b32 v58, s18, 0
  23b0: v_readfirstlane_b32 s1, v61
  23b4: v_writelane_b32 v58, s1, 1
  23bc: v_writelane_b32 v58, s31, 12
  23c4: v_writelane_b32 v58, s25, 13
  23cc: v_writelane_b32 v58, s23, 14
  23d4: v_readlane_b32 s55, v58, s26
  23dc: v_readlane_b32 s14, v58, s27
  23e4: s_cmp_eq_u32 s14, 0
  23e8: s_cbranch_scc0 0x20d                                 ; -> L_2c20
  23ec: s_branch 0x1f8                                       ; -> L_2bd0
L_23f0:
  23f0: s_waitcnt vmcnt(0)
  23f4: v_mov_b32_e32 v61, s2
  23f8: s_branch 0x1f1                                       ; -> L_2bc0
  23fc: s_nop 0
L_2400:
  2400: v_mov_b32_e32 v66, v57
  2404: v_mov_b32_e32 v69, v53
  2408: v_mov_b32_e32 v70, v37
  240c: v_mov_b32_e32 v62, v38
  2410: v_mov_b32_e32 v63, v39
  2414: v_mov_b32_e32 v64, v40
  2418: s_waitcnt lgkmcnt(0)
  241c: v_add_f32_e32 v68, s10, v45
  2420: v_add_f32_e32 v67, s9, v44
  2424: v_add_f32_e32 v65, s8, v43
L_2428:
  2428: s_lshr_b32 s2, s21, 24
  242c: v_and_b32_e32 v71, s20, v71
  2430: s_xor_b32 s3, s2, 1
  2434: v_bfi_b32 v73, 2, s2, s39
  243c: s_bfe_i32 s3, s3, 0x20000
  2444: v_mov_b32_e32 v77, 3
  2448: s_and_b32 s8, s3, 1
  244c: v_cmp_ne_u32_e32 vcc_lo, 0, v71
  2450: v_mul_i32_i24_e64 v72, s3, s8
  2458: s_and_b32 s3, s2, 12
  245c: s_lshl_b32 s2, s21, 7
  2460: s_and_b32 s2, s2, 0x7fffff80
  2468: v_mul_i32_i24_e32 v72, 0, v72
  246c: s_cmp_gt_i32 s1, 0
  2470: v_and_b32_e32 v72, 3, v72
  2474: v_or_b32_e32 v72, s3, v72
  2478: v_lshlrev_b32_e32 v72, 2, v72
  247c: v_bfi_b32 v72, 60, v72, v73
  2484: v_bfi_b32 v72, 0xffffff80, s2, v72
  2490: s_cselect_b32 s2, exec_lo, 0
  2494: s_and_b32 s3, vcc_lo, s2
  2498: s_movk_i32 s2, -128
  249c: v_readfirstlane_b32 s56, v72
  24a0: s_mov_b32 s39, s56
  24a4: s_and_saveexec_b32 s3, s3
  24a8: s_cbranch_execz 0x1b9                                ; -> L_2b90
  24ac: s_nop 0
  24b0: v_mov_b32_e32 v75, -1
  24b4: v_lshl_add_u32 v71, v49, 2, s2
  24bc: v_mov_b32_e32 v72, s1
  24c0: v_mov_b32_e32 v73, s1
  24c4: s_mov_b32 s20, exec_lo
  24c8: v_mov_b32_e32 v74, v75
  24cc: v_mov_b32_e32 v76, v75
  24d0: s_mov_b32 s21, exec_lo
  24d4: s_branch 2                                           ; -> L_24e0
L_24d8:
  24d8: s_and_b32 exec_lo, s1, s21
  24dc: s_nop 0
L_24e0:
  24e0: s_mov_b32 s8, s23
  24e4: s_brev_b32 s9, 1
  24e8: s_mov_b32 s10, -1
  24ec: s_mov_b32 s11, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  24f4: v_and_b32_e32 v81, 6, v73
  24f8: image_bvh_intersect_ray v[77:80], [v73,v54,v65,v67,v68,v62,v63,v64,v66,v69,v70], s[8:11]
  250c: v_add_nc_u32_e32 v50, 1, v50
  2510: v_and_b32_e32 v82, 7, v73
  2514: s_mov_b32 s2, exec_lo
  2518: v_cmp_eq_u32_e32 vcc_lo, 4, v81
  251c: v_cmpx_ne_u32_e32 4, v81
  2520: v_lshrrev_b32_e32 v59, 3, v73
  2524: v_mov_b32_e32 v60, 0
  2528: v_lshlrev_b64 v[59:60], 6, v[59:60]
  2530: v_add_co_u32 v59, s1, v59, s30
  2538: v_add_co_ci_u32_e64 v60, s1, s31, v60, s1
  2540: v_or_b32_e32 v59, 48, v59
  2544: global_load_dword v60, v[59:60], off
  254c: v_mov_b32_e32 v59, v73
  2550: s_mov_b32 exec_lo, s2
  2554: v_min3_u32 v81, v76, v74, v75
  255c: s_mov_b32 s1, exec_lo
  2560: v_cmpx_ne_u32_e32 -1, v81
  2564: s_cbranch_execz 38                                   ; -> L_2600
  2568: v_med3_u32 v83, v76, v74, v75
  2570: s_mov_b32 s2, exec_lo
  2574: v_cmpx_ne_u32_e32 -1, v83
  2578: s_cbranch_execz 23                                   ; -> L_25d8
  257c: s_nop 0
  2580: v_max3_u32 v74, v76, v74, v75
  2588: s_mov_b32 s8, exec_lo
  258c: v_cmpx_ne_u32_e32 -1, v74
  2590: v_add_nc_u32_e32 v71, 0x80, v71
  2598: v_bfe_u32 v74, v74, 0, 29
  25a0: v_and_b32_e32 v75, 0x3fc, v71
  25a8: ds_write_b32 v75, v74 offset:1024
  25b0: s_mov_b32 exec_lo, s8
  25b4: v_add_nc_u32_e32 v71, 0x80, v71
  25bc: v_bfe_u32 v74, v83, 0, 29
  25c4: v_and_b32_e32 v75, 0x3fc, v71
  25cc: ds_write_b32 v75, v74 offset:1024
  25d4: s_nop 0
L_25d8:
  25d8: s_mov_b32 exec_lo, s2
  25dc: v_add_nc_u32_e32 v71, 0x80, v71
  25e4: v_bfe_u32 v74, v81, 0, 29
  25ec: v_and_b32_e32 v75, 0x3fc, v71
  25f4: ds_write_b32 v75, v74 offset:1024
  25fc: s_nop 0
L_2600:
  2600: s_mov_b32 exec_lo, s1
  2604: s_and_saveexec_b32 s22, vcc_lo
  2608: s_cbranch_execz 65                                   ; -> L_2710
  260c: s_nop 0
  2610: s_waitcnt vmcnt(0)
  2614: v_and_or_b32 v74, v78, 4, 1
  261c: v_and_or_b32 v75, v79, 4, 2
  2624: v_lshlrev_b32_e32 v76, 29, v80
  2628: v_lshlrev_b32_e32 v81, 29, v77
  262c: s_mov_b32 s2, exec_lo
  2630: v_lshl_or_b32 v78, v74, 29, v78
  2638: v_lshl_or_b32 v75, v75, 29, v79
  2640: v_or3_b32 v76, v80, v76, 0x60000000                  ; 0x60000000=f16(0,512)
  264c: v_and_or_b32 v79, v81, 0x80000000, v77               ; 0x80000000=-0f
  2658: v_min3_u32 v80, v78, v75, v76
  2660: v_med3_u32 v74, v78, v75, v76
  2668: v_max3_u32 v75, v78, v75, v76
  2670: v_min_u32_e32 v77, v79, v80
  2674: v_max_u32_e32 v76, v79, v80
  2678: v_cmpx_ne_u32_e32 v72, v73
  267c: s_cbranch_execz 28                                   ; -> L_26f0
  2680: v_med3_u32 v79, v76, v74, v75
  2688: v_min3_u32 v78, v76, v74, v75
  2690: v_max3_u32 v75, v76, v74, v75
  2698: v_bfe_i32 v74, v77, 0, 29
  26a0: v_bfe_i32 v81, v79, 0, 29
  26a8: v_bfe_i32 v80, v78, 0, 29
  26b0: v_cmp_eq_u32_e64 s1, v81, v72
  26b8: v_cmp_eq_u32_e32 vcc_lo, v80, v72
  26bc: v_cndmask_b32_e64 v76, -1, v75, s1
  26c4: v_cmp_eq_u32_e64 s1, v74, v72
  26cc: v_cndmask_b32_e32 v72, v76, v79, vcc_lo
  26d0: s_or_b32 vcc_lo, s1, vcc_lo
  26d4: v_cndmask_b32_e64 v74, -1, v79, s1
  26dc: v_cndmask_b32_e32 v76, -1, v75, vcc_lo
  26e0: v_mov_b32_e32 v75, -1
  26e4: v_cndmask_b32_e64 v77, v72, v78, s1
  26ec: s_nop 0
L_26f0:
  26f0: s_mov_b32 exec_lo, s2
  26f4: v_bfe_i32 v78, v77, 0, 29
  26fc: v_cmp_gt_i32_e32 vcc_lo, -1, v77
  2700: v_mov_b32_e32 v81, 3
  2704: v_cndmask_b32_e32 v72, v73, v78, vcc_lo
  2708: v_mov_b32_e32 v73, v78
  270c: s_nop 0
L_2710:
  2710: s_andn2_b32 exec_lo, s22, exec_lo
  2714: s_cbranch_execz 0xdc                                 ; -> L_2a88
  2718: v_mov_b32_e32 v74, -1
  271c: v_mov_b32_e32 v81, 3
  2720: s_mov_b32 s36, exec_lo
  2724: v_cmpx_ne_u32_e32 7, v82
  2728: s_cbranch_execz 0xd1                                 ; -> L_2a70
  272c: s_nop 0
  2730: v_cmp_eq_u32_e32 vcc_lo, 0, v82
  2734: s_waitcnt vmcnt(0)
  2738: v_lshrrev_b32_e32 v76, 7, v60
  273c: v_rcp_f32_e32 v83, v78
  2740: v_bfe_i32 v75, s56, 2, 2
  2748: v_mov_b32_e32 v81, 3
  274c: v_cndmask_b32_e64 v74, 0, 1, vcc_lo
  2754: v_and_b32_e32 v74, v76, v74
  2758: v_mul_i32_i24_sdwa v76, sext(v78), v75 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  2760: v_mul_legacy_f32_e32 v75, v83, v77
  2764: v_cmp_ne_u32_e32 vcc_lo, 0, v74
  2768: v_cmp_ge_f32_e64 s1, v75, v55
  2770: v_cmp_lt_f32_e64 s2, v75, v54
  2778: v_cndmask_b32_e64 v74, -1, 1, vcc_lo
  2780: v_cmp_lt_i32_e32 vcc_lo, -1, v76
  2784: v_or_b32_e32 v74, v74, v73
  2788: s_and_b32 s1, s1, vcc_lo
  278c: s_and_b32 s1, s2, s1
  2790: s_and_saveexec_b32 s1, s1
  2794: s_cbranch_execz 0xb6                                 ; -> L_2a70
  2798: v_cmp_lt_f32_e32 vcc_lo, 0, v83
  279c: v_mov_b32_e32 v77, 0xfe
  27a4: v_bfe_u32 v73, s56, 4, 2
  27ac: v_bfe_u32 v78, s56, 1, 1
  27b4: v_mul_legacy_f32_e32 v76, v83, v80
  27b8: v_mov_b32_e32 v81, 0
  27bc: v_cndmask_b32_e32 v77, 0xff, v77, vcc_lo
  27c4: v_and_or_b32 v82, v60, 1, v73
  27cc: v_mul_legacy_f32_e32 v73, v83, v79
  27d0: v_mov_b32_e32 v79, v59
  27d4: s_movk_i32 s8, 0xff
  27d8: v_xor_b32_e32 v77, v78, v77
  27dc: v_mov_b32_e32 v78, s55
  27e0: s_mov_b32 s2, exec_lo
  27e4: v_cmpx_ne_u32_e32 1, v82
  27e8: s_cbranch_execz 0x99                                 ; -> L_2a50
  27ec: s_nop 0
  27f0: s_and_b32 s9, s16, 0xffffff00
  27f8: s_and_b32 s8, s17, s8
  27fc: s_add_u32 s13, s18, s9
  2800: s_addc_u32 s12, s19, s8
  2804: s_or_b32 s9, s13, 52
  2808: v_mov_b32_e32 v80, s12
  280c: v_mov_b32_e32 v79, s9
  2810: v_cmp_ne_u32_e32 vcc_lo, 0, v59
  2814: s_cmp_lg_u32 s55, 0
  2818: v_mov_b32_e32 v78, 0
  281c: s_cselect_b32 s8, exec_lo, 0
  2820: global_load_dword v79, v[79:80], off
  2828: s_and_b32 s8, s8, vcc_lo
  282c: s_waitcnt vmcnt(0)
  2830: v_and_b32_e32 v82, 0x3fff, v79
  2838: s_and_saveexec_b32 s8, s8
  283c: s_cbranch_execz 22                                   ; -> L_2898
  2840: s_or_b32 s9, s13, 60
  2844: v_mov_b32_e32 v79, s12
  2848: v_mov_b32_e32 v78, s9
  284c: v_lshrrev_b32_e32 v80, 3, v59
  2850: v_mov_b32_e32 v81, 0
  2854: global_load_dword v78, v[78:79], off
  285c: v_mov_b32_e32 v79, 0
  2860: v_lshlrev_b64 v[80:81], 6, v[80:81]
  2868: s_waitcnt vmcnt(0)
  286c: v_lshlrev_b64 v[78:79], 8, v[78:79]
  2874: v_add_co_u32 v78, vcc_lo, v78, v80
  287c: v_add_co_ci_u32_e32 v79, vcc_lo, v79, v81, vcc_lo
  2880: v_or_b32_e32 v78, 48, v78
  2884: global_load_dword v78, v[78:79], off
  288c: s_waitcnt vmcnt(0)
  2890: v_lshrrev_b32_e32 v78, 8, v78
  2894: s_nop 0
L_2898:
  2898: s_mov_b32 exec_lo, s8
  289c: s_load_dwordx4 s[8:11], s[4:5], 0x100
  28a4: v_add_nc_u32_e32 v78, v82, v78
  28a8: s_mov_b32 s37, exec_lo
  28ac: s_waitcnt lgkmcnt(0)
  28b0: buffer_load_dword v79, v78, s[8:11], 0 idxen offset:4
  28b8: s_waitcnt vmcnt(0)
  28bc: v_and_b32_e32 v79, 32, v79
  28c0: v_cmpx_eq_u32_e32 0, v79
  28c4: s_cbranch_execz 12                                   ; -> L_28f8
  28c8: s_load_dwordx4 s[8:11], s[4:5], 0x100
  28d0: s_waitcnt lgkmcnt(0)
  28d4: s_nop 0
  28d8: buffer_load_dword v78, v78, s[8:11], 0 idxen
  28e0: s_waitcnt vmcnt(0)
  28e4: v_and_b32_e32 v78, 7, v78
  28e8: v_cmp_eq_u32_e32 vcc_lo, 3, v78
  28ec: v_cndmask_b32_e64 v78, 0, -1, vcc_lo
  28f4: s_nop 0
L_28f8:
  28f8: s_andn2_b32 exec_lo, s37, exec_lo
  28fc: s_cbranch_execz 72                                   ; -> L_2a20
  2900: s_load_dwordx4 s[8:11], s[4:5], 0x100
  2908: v_mov_b32_e32 v79, s12
  290c: v_fma_f32 v81, v75, v39, v44
  2914: v_fma_f32 v82, v75, v38, v43
  291c: s_mov_b32 s25, 0xc00000
  2924: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  292c: s_mov_b32 s27, 0
  2930: s_waitcnt lgkmcnt(0)
  2934: buffer_load_dword v80, v78, s[8:11], 0 idxen offset:84
  293c: v_nop
  2940: s_or_b32 s8, s13, 48
  2944: v_mov_b32_e32 v78, s8
  2948: global_load_dword v78, v[78:79], off
  2950: s_waitcnt vmcnt(0)
  2954: v_and_b32_e32 v79, 0x3ff, v78
  295c: v_bfe_u32 v78, v78, 10, 13
  2964: v_readfirstlane_b32 s8, v78
  2968: s_mul_i32 s12, s8, 68
  2970: s_add_i32 s13, s12, 48
  2974: s_load_dwordx4 s[8:11], s[4:5], 32
  297c: s_add_i32 s12, s12, 60
  2980: s_waitcnt lgkmcnt(0)
  2984: s_buffer_load_dword s24, s[8:11], s13
  298c: s_buffer_load_dword s8, s[8:11], s12
  2994: s_waitcnt lgkmcnt(0)
  2998: s_lshr_b32 s8, s8, 16
  299c: v_add_nc_u32_e32 v78, s8, v79
  29a0: v_readfirstlane_b32 s8, v78
  29a4: v_fma_f32 v78, v75, v40, v45
  29ac: s_lshl_b32 s12, s8, 5
  29b0: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  29b8: s_waitcnt lgkmcnt(0)
  29bc: s_buffer_load_dwordx8 s[8:15], s[8:11], s12
  29c4: s_waitcnt lgkmcnt(0)
  29c8: v_fma_f32 v79, s10, v78, s11
  29d0: v_fma_f32 v78, s14, v78, s15
  29d8: v_fmac_f32_e32 v79, s9, v81
  29dc: v_fmac_f32_e32 v78, s13, v81
  29e0: v_fmac_f32_e32 v79, s8, v82
  29e4: s_lshl_b32 s8, s24, 5
  29e8: v_fmac_f32_e32 v78, s12, v82
  29ec: s_load_dwordx8 s[8:15], s[6:7], s8
  29f4: s_movk_i32 s24, 0x92
  29f8: s_waitcnt lgkmcnt(0)
  29fc: image_sample_lz v78, [v79,v78], s[8:15], s[24:27] dmask:0x3 dim:SQ_RSRC_IMG_2D d16
  2a08: s_waitcnt vmcnt(0)
  2a0c: v_cvt_f32_f16_sdwa v78, v78 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  2a14: v_cmp_ge_f32_e32 vcc_lo, v78, v80
  2a18: v_cndmask_b32_e64 v78, 0, -1, vcc_lo
L_2a20:
  2a20: s_mov_b32 exec_lo, s37
  2a24: v_cmp_eq_u32_e32 vcc_lo, -1, v78
  2a28: v_cndmask_b32_e32 v76, v46, v76, vcc_lo
  2a2c: v_cndmask_b32_e32 v73, v48, v73, vcc_lo
  2a30: v_cndmask_b32_e64 v81, 3, 0, vcc_lo
  2a38: v_cndmask_b32_e64 v78, v52, s55, vcc_lo
  2a40: v_cndmask_b32_e32 v79, v51, v59, vcc_lo
  2a44: v_cndmask_b32_e32 v77, v56, v77, vcc_lo
  2a48: v_cndmask_b32_e32 v75, v54, v75, vcc_lo
  2a4c: s_nop 0
L_2a50:
  2a50: s_mov_b32 exec_lo, s2
  2a54: v_mov_b32_e32 v46, v76
  2a58: v_mov_b32_e32 v48, v73
  2a5c: v_mov_b32_e32 v52, v78
  2a60: v_mov_b32_e32 v51, v79
  2a64: v_mov_b32_e32 v56, v77
  2a68: v_mov_b32_e32 v54, v75
  2a6c: s_nop 0
L_2a70:
  2a70: s_mov_b32 exec_lo, s36
  2a74: v_mov_b32_e32 v73, v74
  2a78: v_mov_b32_e32 v76, -1
  2a7c: v_mov_b32_e32 v75, -1
  2a80: v_mov_b32_e32 v74, -1
  2a84: s_nop 0
L_2a88:
  2a88: s_mov_b32 exec_lo, s22
  2a8c: v_cmp_gt_i32_e32 vcc_lo, 1, v73
  2a90: v_cmp_lt_i32_e64 s1, -1, v71
  2a98: s_and_b32 s1, vcc_lo, s1
  2a9c: s_and_saveexec_b32 s1, s1
  2aa0: s_cbranch_execz 47                                   ; -> L_2b60
  2aa4: s_nop 0
  2aa8: v_and_b32_e32 v73, 0x3fc, v71
  2ab0: s_waitcnt vmcnt(0)
  2ab4: v_mov_b32_e32 v77, -1
  2ab8: s_mov_b32 s2, exec_lo
  2abc: ds_wrxchg_rtn_b32 v73, v73, v77 offset:1024
  2ac4: s_waitcnt lgkmcnt(0)
  2ac8: v_cmpx_lt_i32_e32 0, v73
  2acc: s_nop 0
  2ad0: v_bfe_i32 v77, v73, 2, 1
  2ad8: v_add_nc_u32_e32 v71, 0xffffff80, v71
  2ae0: v_bfi_b32 v72, v77, v73, v72
  2ae8: s_andn2_b32 exec_lo, s2, exec_lo
  2aec: s_cbranch_execz 28                                   ; -> L_2b60
  2af0: s_mov_b32 s8, exec_lo
  2af4: v_cmpx_eq_u32_e32 0, v61
  2af8: s_cbranch_execz 15                                   ; -> L_2b38
  2afc: s_nop 0
  2b00: v_mov_b32_e32 v78, s33
  2b04: v_mov_b32_e32 v80, s35
  2b08: v_mov_b32_e32 v77, s32
  2b0c: v_mov_b32_e32 v79, s34
  2b10: global_load_dword v61, v[77:78], off
  2b18: global_load_dword v73, v[79:80], off
  2b20: s_waitcnt vmcnt(1)
  2b24: v_lshrrev_b32_e32 v61, 6, v61
  2b28: s_waitcnt vmcnt(0)
  2b2c: v_lshrrev_b32_e32 v73, 2, v73
  2b30: v_sub_nc_u32_e32 v61, v61, v73
  2b34: s_nop 0
L_2b38:
  2b38: s_mov_b32 exec_lo, s8
  2b3c: v_lshrrev_b32_e32 v73, 3, v72
  2b40: v_sub_nc_u32_e32 v73, v73, v61
  2b44: v_lshlrev_b32_e32 v73, 2, v73
  2b48: v_add_co_u32 v77, s8, v73, s30
  2b50: v_add_co_ci_u32_e64 v78, s8, 0, s31, s8
  2b58: global_load_dword v73, v[77:78], off
L_2b60:
  2b60: s_mov_b32 exec_lo, s1
  2b64: v_cmp_gt_u32_e32 vcc_lo, 0xffff, v50
  2b6c: s_waitcnt vmcnt(0)
  2b70: v_cndmask_b32_e32 v77, 0, v81, vcc_lo
  2b74: v_cmp_gt_i32_e32 vcc_lo, 1, v73
  2b78: v_cmp_ne_u32_e64 s1, 3, v77
  2b80: s_or_b32 s1, vcc_lo, s1
  2b84: s_and_saveexec_b32 s1, s1
  2b88: s_andn2_b32 s21, s21, exec_lo
  2b8c: s_cbranch_scc1 -430                                  ; -> L_24d8
L_2b90:
  2b90: s_mov_b32 exec_lo, s3
  2b94: v_mov_b32_e32 v61, s28
  2b98: s_and_b32 s1, s84, exec_lo
  2b9c: v_cmp_eq_u32_e32 vcc_lo, 0, v77
  2ba0: s_ff1_i32_b32 s1, s1
  2ba4: s_and_b32 s2, s84, exec_lo
  2ba8: v_readlane_b32 s1, v61, s1
  2bb0: s_and_b32 s2, vcc_lo, s2
  2bb4: v_mov_b32_e32 v61, s1
  2bb8: s_not_b32 s1, s2
  2bbc: s_and_b32 s38, s38, s1
L_2bc0:
  2bc0: v_readfirstlane_b32 s2, v61
  2bc4: s_mov_b32 s14, 0
  2bc8: s_cmp_eq_u32 s14, 0
  2bcc: s_cbranch_scc0 20                                    ; -> L_2c20
L_2bd0:
  2bd0: v_mov_b32_e32 v61, s53
  2bd4: s_nop 0
L_2bd8:
  2bd8: v_cmp_gt_i32_e32 vcc_lo, 1, v61
  2bdc: s_cbranch_vccnz 12                                   ; -> L_2c10
  2be0: v_add_nc_u32_e32 v61, -2, v61
  2be4: v_lshlrev_b32_e32 v62, 2, v61
  2be8: ds_read2_b32 v[63:64], v62 offset1:1
  2bf0: s_waitcnt lgkmcnt(0)
  2bf4: v_and_b32_e32 v62, s38, v64
  2bf8: v_cmp_ne_u32_e32 vcc_lo, 0, v62
  2bfc: s_cbranch_vccz -10                                   ; -> L_2bd8
  2c00: v_readfirstlane_b32 s55, v63
  2c04: v_readfirstlane_b32 s53, v61
  2c08: v_readfirstlane_b32 s14, v62
  2c0c: s_branch 4                                           ; -> L_2c20
L_2c10:
  2c10: v_readfirstlane_b32 s53, v61
  2c14: s_mov_b32 s55, -1
  2c18: s_mov_b32 s14, 0
  2c1c: s_nop 0
L_2c20:
  2c20: s_cmp_lt_i32 s55, 1
  2c24: s_cbranch_scc0 -934                                  ; -> L_1d90
  2c28: s_branch 5                                           ; -> L_2c40
L_2c2c:
  2c2c: v_mov_b32_e32 v48, v46
  2c30: v_mov_b32_e32 v50, v46
  2c34: v_mov_b32_e32 v52, v46
  2c38: v_mov_b32_e32 v51, v46
  2c3c: v_mov_b32_e32 v56, v46
L_2c40:
  2c40: v_mov_b32_e32 v37, 0xc47a0000                        ; 0xc47a0000=-1000f
  2c48: v_mov_b32_e32 v53, 0
  2c4c: s_mov_b32 s21, exec_lo
  2c50: v_cmpx_ne_u32_e32 0, v51
  2c54: s_cbranch_execz 0x41d                                ; -> L_3ccc
  2c58: v_lshrrev_b32_e32 v57, 3, v52
  2c5c: v_mov_b32_e32 v58, 0
  2c60: s_and_b32 s20, s16, 0xffffff00
  2c68: s_and_b32 s3, s17, 0xff
  2c70: v_cmp_ne_u32_e64 s1, 0, v51
  2c78: v_mov_b32_e32 v53, 0
  2c7c: v_lshlrev_b64 v[57:58], 6, v[57:58]
  2c84: v_add_co_u32 v57, vcc_lo, v57, s20
  2c8c: v_add_co_ci_u32_e32 v59, vcc_lo, s3, v58, vcc_lo
  2c90: v_cmp_ne_u32_e32 vcc_lo, 0, v52
  2c94: v_or_b32_e32 v58, 52, v57
  2c98: s_and_b32 s1, vcc_lo, s1
  2c9c: global_load_dword v37, v[58:59], off
  2ca4: s_waitcnt vmcnt(0)
  2ca8: v_and_b32_e32 v37, 0x3fff, v37
  2cb0: s_and_saveexec_b32 s1, s1
  2cb4: s_cbranch_execz 19                                   ; -> L_2d04
  2cb8: v_or_b32_e32 v58, 60, v57
  2cbc: v_mov_b32_e32 v60, 0
  2cc0: global_load_dword v57, v[58:59], off
  2cc8: v_mov_b32_e32 v58, 0
  2ccc: v_lshrrev_b32_e32 v59, 3, v51
  2cd0: v_lshlrev_b64 v[59:60], 6, v[59:60]
  2cd8: s_waitcnt vmcnt(0)
  2cdc: v_lshlrev_b64 v[57:58], 8, v[57:58]
  2ce4: v_add_co_u32 v53, vcc_lo, v57, v59
  2cec: v_add_co_ci_u32_e32 v58, vcc_lo, v58, v60, vcc_lo
  2cf0: v_or_b32_e32 v57, 48, v53
  2cf4: global_load_dword v53, v[57:58], off
  2cfc: s_waitcnt vmcnt(0)
  2d00: v_lshrrev_b32_e32 v53, 8, v53
L_2d04:
  2d04: s_mov_b32 exec_lo, s1
  2d08: v_cmp_ne_u32_e32 vcc_lo, 0xfe, v56
  2d10: v_cmp_gt_f32_e64 s1, 0x3ecccccd, v54                 ; 0x3ecccccd=0.4f
  2d1c: v_add_nc_u32_e32 v53, v53, v37
  2d20: v_mov_b32_e32 v58, v54
  2d24: s_and_b32 s1, vcc_lo, s1
  2d28: s_and_saveexec_b32 s36, s1
  2d2c: s_cbranch_execz 0x3e4                                ; -> L_3cc0
  2d30: s_load_dwordx4 s[8:11], s[4:5], 0x100
  2d38: v_mov_b32_e32 v58, v54
  2d3c: s_mov_b32 s37, exec_lo
  2d40: s_waitcnt lgkmcnt(0)
  2d44: buffer_load_dword v37, v53, s[8:11], 0 idxen
  2d4c: s_waitcnt vmcnt(0)
  2d50: v_lshrrev_b32_e32 v37, 13, v37
  2d54: v_and_b32_e32 v37, 1, v37
  2d58: v_cmpx_eq_u32_e32 1, v37
  2d5c: s_cbranch_execz 0x3d8                                ; -> L_3cc0
  2d60: v_mov_b32_e32 v37, s28
  2d64: s_and_b32 s1, s84, exec_lo
  2d68: s_mov_b32 s13, 0
  2d6c: s_ff1_i32_b32 s1, s1
  2d70: v_mov_b32_e32 v50, 0
  2d74: v_readlane_b32 s12, v37, s1
  2d7c: v_add_f32_e32 v51, 0x3a83126f, v54                   ; 0x3a83126f=0.001f
  2d84: v_mov_b32_e32 v58, 0x45800000                        ; 0x45800000=4096f
  2d8c: v_mov_b32_e32 v57, v50
  2d90: s_lshl_b64 s[8:9], s[12:13], 8
  2d94: v_fma_f32 v37, v51, v40, v45
  2d9c: s_or_b32 s8, s8, 48
  2da0: v_fma_f32 v54, v51, v39, v44
  2da8: s_load_dword s62, s[8:9], null
  2db0: v_writelane_b32 v57, 0, 12
  2db8: v_fma_f32 v56, v51, v38, v43
  2dc0: v_writelane_b32 v57, 0, 13
  2dc8: v_writelane_b32 v57, 0, 14
  2dd0: s_waitcnt lgkmcnt(0)
  2dd4: s_cmp_gt_i32 s62, 0
  2dd8: s_cselect_b32 s1, exec_lo, 0
  2ddc: s_and_b32 s2, s84, exec_lo
  2de0: s_and_b32 s1, s1, exec_lo
  2de4: s_and_b32 s56, s1, s2
  2de8: s_cmp_lg_u32 s56, 0
  2dec: s_cbranch_scc0 0x3af                                 ; -> L_3cac
  2df0: v_mov_b32_e32 v50, 0
  2df4: v_bfi_b32 v51, 0xffffff80, 0, 0
  2e00: v_rcp_f32_e32 v59, v40
  2e04: v_mov_b32_e32 v58, 0x45800000                        ; 0x45800000=4096f
  2e0c: s_mov_b32 s58, 0
  2e10: v_mov_b32_e32 v52, v50
  2e14: v_readfirstlane_b32 s57, v51
  2e18: v_rcp_f32_e32 v60, v39
  2e1c: v_mov_b32_e32 v51, v50
  2e20: v_mov_b32_e32 v63, v50
  2e24: s_mov_b32 s14, s56
  2e28: v_rcp_f32_e32 v61, v38
  2e2c: s_nop 0
L_2e30:
  2e30: v_lshlrev_b32_e64 v74, v49, 1
  2e38: v_mov_b32_e32 v64, -1
  2e3c: s_and_b32 s1, s62, 7
  2e40: v_add_nc_u32_e32 v50, 1, v50
  2e44: s_cmp_lg_u32 s1, 6
  2e48: v_and_b32_e32 v65, s14, v74
  2e4c: v_mov_b32_e32 v66, v64
  2e50: v_mov_b32_e32 v67, v64
  2e54: s_cselect_b32 s2, exec_lo, 0
  2e58: v_cmp_ne_u32_e32 vcc_lo, 0, v65
  2e5c: v_mov_b32_e32 v65, v64
  2e60: s_and_b32 s2, s2, vcc_lo
  2e64: s_and_saveexec_b32 s2, s2
  2e68: s_cbranch_execz 13                                   ; -> L_2ea0
  2e6c: s_nop 0
  2e70: v_mov_b32_e32 v64, s62
  2e74: s_mov_b32 s8, s12
  2e78: s_brev_b32 s9, 1
  2e7c: s_mov_b32 s10, -1
  2e80: s_mov_b32 s11, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  2e88: image_bvh_intersect_ray v[64:67], [v64,v58,v56,v54,v37,v38,v39,v40,v61,v60,v59], s[8:11]
  2e9c: s_nop 0
L_2ea0:
  2ea0: s_mov_b32 exec_lo, s2
  2ea4: s_mov_b32 s13, 0
  2ea8: v_nop
  2eac: s_mov_b32 s9, 0
  2eb0: s_lshr_b32 s8, s62, 3
  2eb4: v_readlane_b32 s2, v57, 14
  2ebc: s_lshl_b64 s[22:23], s[8:9], 6
  2ec0: s_lshl_b64 s[8:9], s[12:13], 8
  2ec4: v_readlane_b32 s10, v57, 12
  2ecc: s_add_u32 s34, s22, s8
  2ed0: s_addc_u32 s35, s23, s9
  2ed4: s_or_b32 s8, s34, 48
  2ed8: v_mov_b32_e32 v68, s2
  2edc: v_readlane_b32 s11, v57, 13
  2ee4: v_mov_b32_e32 v69, s8
  2ee8: s_cmp_eq_u32 s1, 6
  2eec: s_mov_b32 s25, s35
  2ef0: s_cselect_b32 s1, exec_lo, 0
  2ef4: v_max3_u32 v68, s10, s11, v68
  2efc: v_cndmask_b32_e64 v69, s34, v69, s1
  2f04: v_cmp_lt_u32_e32 vcc_lo, 7, v68
  2f08: v_readfirstlane_b32 s24, v69
  2f0c: s_cbranch_vccz 78                                    ; -> L_3048
  2f10: v_mov_b32_e32 v69, s2
  2f14: v_med3_u32 v69, s10, s11, v69
  2f1c: v_cmp_lt_u32_e32 vcc_lo, 7, v69
  2f20: s_cbranch_vccz 51                                    ; -> L_2ff0
  2f24: s_nop 0
  2f28: v_mov_b32_e32 v70, s2
  2f2c: v_min3_u32 v70, s10, s11, v70
  2f34: v_cmp_lt_u32_e32 vcc_lo, 7, v70
  2f38: s_cbranch_vccz 23                                    ; -> L_2f98
  2f3c: s_nop 0
  2f40: v_and_b32_e32 v70, 7, v70
  2f44: v_mov_b32_e32 v71, s58
  2f48: s_add_i32 s2, s58, 2
  2f4c: s_cmpk_lt_i32 s2, 0x101
  2f50: s_cbranch_scc0 15                                    ; -> L_2f90
  2f54: s_nop 0
  2f58: v_add_nc_u32_e32 v71, 1, v70
  2f5c: v_readfirstlane_b32 s8, v70
  2f60: s_lshl_b32 s10, s58, 2
  2f64: v_mov_b32_e32 v70, s10
  2f68: v_readfirstlane_b32 s9, v71
  2f6c: v_readlane_b32 s8, v57, s8
  2f74: v_mov_b32_e32 v71, s2
  2f78: v_readlane_b32 s9, v57, s9
  2f80: v_mov_b32_e32 v72, s8
  2f84: v_mov_b32_e32 v73, s9
  2f88: ds_write2_b32 v70, v72, v73 offset1:1
L_2f90:
  2f90: v_readfirstlane_b32 s58, v71
  2f94: s_nop 0
L_2f98:
  2f98: v_and_b32_e32 v69, 7, v69
  2f9c: v_mov_b32_e32 v70, s58
  2fa0: s_add_i32 s2, s58, 2
  2fa4: s_cmpk_lt_i32 s2, 0x101
  2fa8: s_cbranch_scc0 15                                    ; -> L_2fe8
  2fac: s_nop 0
  2fb0: v_add_nc_u32_e32 v70, 1, v69
  2fb4: v_readfirstlane_b32 s8, v69
  2fb8: s_lshl_b32 s10, s58, 2
  2fbc: v_mov_b32_e32 v69, s10
  2fc0: v_readfirstlane_b32 s9, v70
  2fc4: v_readlane_b32 s8, v57, s8
  2fcc: v_mov_b32_e32 v70, s2
  2fd0: v_readlane_b32 s9, v57, s9
  2fd8: v_mov_b32_e32 v71, s8
  2fdc: v_mov_b32_e32 v72, s9
  2fe0: ds_write2_b32 v69, v71, v72 offset1:1
L_2fe8:
  2fe8: v_readfirstlane_b32 s58, v70
  2fec: s_nop 0
L_2ff0:
  2ff0: v_and_b32_e32 v68, 7, v68
  2ff4: v_mov_b32_e32 v69, s58
  2ff8: s_add_i32 s2, s58, 2
  2ffc: s_cmpk_lt_i32 s2, 0x101
  3000: s_cbranch_scc0 15                                    ; -> L_3040
  3004: s_nop 0
  3008: v_add_nc_u32_e32 v69, 1, v68
  300c: v_readfirstlane_b32 s8, v68
  3010: s_lshl_b32 s10, s58, 2
  3014: v_readfirstlane_b32 s9, v69
  3018: v_readlane_b32 s8, v57, s8
  3020: v_mov_b32_e32 v69, s2
  3024: v_readlane_b32 s9, v57, s9
  302c: v_mov_b32_e32 v57, s10
  3030: v_mov_b32_e32 v68, s8
  3034: v_mov_b32_e32 v70, s9
  3038: ds_write2_b32 v57, v68, v70 offset1:1
L_3040:
  3040: v_readfirstlane_b32 s58, v69
  3044: s_nop 0
L_3048:
  3048: v_mov_b32_e32 v57, 0
  304c: s_and_b32 vcc_lo, exec_lo, s1
  3050: v_writelane_b32 v57, 0, 12
  3058: v_writelane_b32 v57, 0, 13
  3060: v_writelane_b32 v57, 0, 14
  3068: s_cbranch_vccz 77                                    ; -> L_31a0
  306c: s_nop 0
  3070: s_load_dwordx4 s[8:11], s[24:25], null
  3078: s_waitcnt lgkmcnt(0)
  307c: s_and_b32 s1, s8, 0xe5000000                         ; 0xe5000000=f16(0,-1280)
  3084: s_cmp_lg_u32 s1, 0
  3088: s_cselect_b32 s1, exec_lo, 0
  308c: s_and_b32 s2, s84, exec_lo
  3090: s_and_b32 s1, s1, exec_lo
  3094: s_and_b32 s1, s1, s2
  3098: s_and_b32 s2, s1, s14
  309c: s_cmp_lg_u32 s2, 0
  30a0: s_cbranch_scc0 0xfd                                  ; -> L_3498
  30a4: s_nop 0
  30a8: s_load_dwordx4 s[12:15], s[24:25], null
  30b0: s_brev_b32 s8, -4
  30b4: s_mov_b32 s9, 0
  30b8: s_waitcnt lgkmcnt(0)
  30bc: s_and_b32 s1, s14, s8
  30c0: s_cmp_lg_u32 s8, s1
  30c4: s_mov_b32 s8, s15
  30c8: s_cselect_b32 s1, s1, -1
  30cc: s_lshl_b64 s[26:27], s[8:9], 8
  30d0: s_load_dwordx4 s[8:11], s[34:35], 64
  30d8: s_mov_b32 s31, s27
  30dc: s_mov_b32 s33, s27
  30e0: s_or_b32 s30, s26, 52
  30e4: s_or_b32 s32, s26, 56
  30e8: s_waitcnt vmcnt(0)
  30ec: v_mov_b32_e32 v65, s31
  30f0: v_mov_b32_e32 v67, s33
  30f4: v_mov_b32_e32 v64, s30
  30f8: v_mov_b32_e32 v66, s32
  30fc: s_cmp_gt_i32 s14, -1
  3100: global_load_dword v64, v[64:65], off
  3108: global_load_dword v65, v[66:67], off
  3110: s_waitcnt vmcnt(1)
  3114: v_lshrrev_b32_e32 v64, 6, v64
  3118: s_waitcnt vmcnt(0)
  311c: v_lshrrev_b32_e32 v65, 2, v65
  3120: v_sub_nc_u32_e32 v65, v64, v65
  3124: s_cbranch_scc0 0xe0                                  ; -> L_34a8
  3128: s_load_dwordx4 s[16:19], s[34:35], 80
  3130: s_load_dwordx4 s[12:15], s[34:35], 96
  3138: s_waitcnt lgkmcnt(0)
  313c: v_mul_legacy_f32_e32 v64, s11, v38
  3140: v_fma_f32 v68, s11, v56, s8
  3148: v_mul_legacy_f32_e32 v66, s19, v39
  314c: v_mul_legacy_f32_e32 v67, s14, v39
  3150: v_fmac_f32_e32 v64, s16, v39
  3154: v_fma_f32 v70, s19, v54, s9
  315c: v_fma_f32 v71, s14, v54, s10
  3164: v_fmac_f32_e32 v66, s18, v38
  3168: v_fmac_f32_e32 v67, s13, v38
  316c: v_fmac_f32_e32 v68, s16, v54
  3170: v_fmac_f32_e32 v70, s18, v56
  3174: v_fmac_f32_e32 v71, s13, v56
  3178: v_fmac_f32_e32 v64, s17, v40
  317c: v_fmac_f32_e32 v66, s12, v40
  3180: v_fmac_f32_e32 v67, s15, v40
  3184: v_fmac_f32_e32 v68, s17, v37
  3188: v_fmac_f32_e32 v70, s12, v37
  318c: v_rcp_f32_e32 v69, v64
  3190: v_fmac_f32_e32 v71, s15, v37
  3194: v_rcp_f32_e32 v72, v66
  3198: v_rcp_f32_e32 v73, v67
  319c: s_branch 0xcc                                        ; -> L_34d0
L_31a0:
  31a0: s_load_dwordx4 s[8:11], s[24:25], null
  31a8: s_and_b32 s2, s84, exec_lo
  31ac: s_and_b32 s31, s84, exec_lo
  31b0: s_waitcnt lgkmcnt(0)
  31b4: s_max_i32 s1, s8, 0
  31b8: s_max_i32 s9, s9, 0
  31bc: s_waitcnt vmcnt(0)
  31c0: v_cmp_eq_u32_e32 vcc_lo, s1, v64
  31c4: s_max_i32 s10, s10, 0
  31c8: s_max_i32 s11, s11, 0
  31cc: v_writelane_b32 v57, s1, 6
  31d4: s_and_b32 s2, vcc_lo, s2
  31d8: v_cmp_eq_u32_e32 vcc_lo, s1, v65
  31dc: s_bcnt1_i32_b32 s8, s2
  31e0: s_bfe_u32 s8, s8, 0x180000
  31e8: s_mul_i32 s14, s8, 32
  31ec: s_and_b32 s8, s84, exec_lo
  31f0: s_and_b32 s8, vcc_lo, s8
  31f4: v_cmp_eq_u32_e32 vcc_lo, s1, v66
  31f8: s_bcnt1_i32_b32 s13, s8
  31fc: s_or_b32 s2, s8, s2
  3200: s_add_u32 s13, s13, s14
  3204: s_bfe_u32 s13, s13, 0x180000
  320c: s_mul_i32 s15, s13, 32
  3210: s_and_b32 s13, s84, exec_lo
  3214: s_and_b32 s13, vcc_lo, s13
  3218: v_cmp_eq_u32_e32 vcc_lo, s1, v67
  321c: s_bcnt1_i32_b32 s14, s13
  3220: s_add_u32 s14, s14, s15
  3224: s_bfe_u32 s14, s14, 0x180000
  322c: s_mul_i32 s16, s14, 32
  3230: s_and_b32 s14, s84, exec_lo
  3234: s_and_b32 s14, vcc_lo, s14
  3238: v_cmp_eq_u32_e32 vcc_lo, s9, v64
  323c: s_bcnt1_i32_b32 s15, s14
  3240: s_add_u32 s15, s15, s16
  3244: v_lshl_or_b32 v68, s15, 3, 6
  324c: s_and_b32 s15, s84, exec_lo
  3250: s_and_b32 s15, vcc_lo, s15
  3254: v_cmp_eq_u32_e32 vcc_lo, s9, v65
  3258: s_bcnt1_i32_b32 s16, s15
  325c: s_bfe_u32 s16, s16, 0x180000
  3264: s_mul_i32 s18, s16, 32
  3268: s_and_b32 s16, s84, exec_lo
  326c: s_and_b32 s16, vcc_lo, s16
  3270: v_cmp_eq_u32_e32 vcc_lo, s9, v66
  3274: s_bcnt1_i32_b32 s17, s16
  3278: s_or_b32 s1, s16, s15
  327c: s_add_u32 s17, s17, s18
  3280: s_bfe_u32 s17, s17, 0x180000
  3288: s_mul_i32 s19, s17, 32
  328c: s_and_b32 s17, s84, exec_lo
  3290: s_and_b32 s62, vcc_lo, s17
  3294: v_cmp_eq_u32_e32 vcc_lo, s9, v67
  3298: s_bcnt1_i32_b32 s18, s62
  329c: s_add_u32 s18, s18, s19
  32a0: s_bfe_u32 s18, s18, 0x180000
  32a8: s_mul_i32 s22, s18, 32
  32ac: s_and_b32 s18, s84, exec_lo
  32b0: s_and_b32 s18, vcc_lo, s18
  32b4: v_cmp_eq_u32_e32 vcc_lo, s10, v64
  32b8: s_bcnt1_i32_b32 s19, s18
  32bc: s_add_u32 s19, s19, s22
  32c0: v_lshl_or_b32 v69, s19, 3, 4
  32c8: s_and_b32 s19, s84, exec_lo
  32cc: s_and_b32 s19, vcc_lo, s19
  32d0: v_cmp_eq_u32_e32 vcc_lo, s10, v65
  32d4: s_bcnt1_i32_b32 s22, s19
  32d8: s_bfe_u32 s22, s22, 0x180000
  32e0: s_mul_i32 s24, s22, 32
  32e4: s_and_b32 s22, s84, exec_lo
  32e8: s_and_b32 s22, vcc_lo, s22
  32ec: v_cmp_eq_u32_e32 vcc_lo, s10, v66
  32f0: s_bcnt1_i32_b32 s23, s22
  32f4: s_add_u32 s23, s23, s24
  32f8: s_bfe_u32 s23, s23, 0x180000
  3300: s_mul_i32 s25, s23, 32
  3304: s_and_b32 s23, s84, exec_lo
  3308: s_and_b32 s23, vcc_lo, s23
  330c: v_cmp_eq_u32_e32 vcc_lo, s10, v67
  3310: s_bcnt1_i32_b32 s24, s23
  3314: s_add_u32 s24, s24, s25
  3318: s_bfe_u32 s24, s24, 0x180000
  3320: s_mul_i32 s26, s24, 32
  3324: s_and_b32 s24, s84, exec_lo
  3328: s_and_b32 s24, vcc_lo, s24
  332c: v_cmp_eq_u32_e32 vcc_lo, s11, v64
  3330: s_bcnt1_i32_b32 s25, s24
  3334: s_add_u32 s25, s25, s26
  3338: v_lshl_or_b32 v70, s25, 3, 2
  3340: s_and_b32 s25, s84, exec_lo
  3344: s_and_b32 s25, vcc_lo, s25
  3348: v_cmp_eq_u32_e32 vcc_lo, s11, v65
  334c: s_bcnt1_i32_b32 s26, s25
  3350: s_bfe_u32 s26, s26, 0x180000
  3358: s_mul_i32 s30, s26, 32
  335c: s_and_b32 s26, vcc_lo, s31
  3360: v_cmp_eq_u32_e32 vcc_lo, s11, v66
  3364: s_bcnt1_i32_b32 s27, s26
  3368: s_add_u32 s27, s27, s30
  336c: s_and_b32 s30, s84, exec_lo
  3370: s_bfe_u32 s27, s27, 0x180000
  3378: s_mul_i32 s31, s27, 32
  337c: s_and_b32 s27, vcc_lo, s30
  3380: v_cmp_eq_u32_e32 vcc_lo, s11, v67
  3384: s_bcnt1_i32_b32 s30, s27
  3388: s_add_u32 s30, s30, s31
  338c: s_bfe_u32 s30, s30, 0x180000
  3394: s_mul_i32 s31, s30, 32
  3398: s_and_b32 s30, s84, exec_lo
  339c: s_and_b32 s32, vcc_lo, s30
  33a0: s_bcnt1_i32_b32 s30, s32
  33a4: s_add_u32 s30, s30, s31
  33a8: s_lshl_b32 s34, s30, 3
  33ac: v_max3_u32 v64, v69, v70, s34
  33b4: v_max_u32_e32 v65, v68, v64
  33b8: v_min_u32_e32 v64, v68, v64
  33bc: v_readfirstlane_b32 s30, v65
  33c0: v_readfirstlane_b32 s35, v64
  33c4: v_mov_b32_e32 v64, s14
  33c8: v_min3_u32 v65, v69, v70, s34
  33d0: s_and_b32 s30, s30, 7
  33d4: v_or3_b32 v64, s2, s13, v64
  33dc: v_readfirstlane_b32 s33, v65
  33e0: v_med3_u32 v65, v69, v70, s34
  33e8: s_add_i32 s31, s30, 1
  33ec: v_readfirstlane_b32 s2, v64
  33f0: v_mov_b32_e32 v64, s18
  33f4: v_readfirstlane_b32 s34, v65
  33f8: v_writelane_b32 v57, s2, 7
  3400: v_or3_b32 v64, s1, s62, v64
  3408: v_writelane_b32 v57, s9, 4
  3410: v_readfirstlane_b32 s1, v64
  3414: v_mov_b32_e32 v64, s24
  3418: v_writelane_b32 v57, s1, 5
  3420: s_or_b32 s1, s22, s19
  3424: v_or3_b32 v64, s1, s23, v64
  342c: v_writelane_b32 v57, s10, 2
  3434: v_readfirstlane_b32 s1, v64
  3438: v_mov_b32_e32 v64, s32
  343c: v_writelane_b32 v57, s1, 3
  3444: s_or_b32 s1, s26, s25
  3448: v_or3_b32 v64, s1, s27, v64
  3450: v_writelane_b32 v57, s11, 0
  3458: v_readfirstlane_b32 s1, v64
  345c: v_writelane_b32 v57, s1, 1
  3464: v_writelane_b32 v57, s35, 12
  346c: v_writelane_b32 v57, s34, 13
  3474: v_writelane_b32 v57, s33, 14
  347c: v_readlane_b32 s62, v57, s30
  3484: v_readlane_b32 s14, v57, s31
  348c: s_cmp_eq_u32 s14, 0
  3490: s_cbranch_scc0 0x203                                 ; -> L_3ca0
  3494: s_branch 0x1ee                                       ; -> L_3c50
L_3498:
  3498: s_waitcnt vmcnt(0)
  349c: v_mov_b32_e32 v64, s12
  34a0: s_branch 0x1e7                                       ; -> L_3c40
  34a4: s_nop 0
L_34a8:
  34a8: v_mov_b32_e32 v69, v61
  34ac: v_mov_b32_e32 v72, v60
  34b0: v_mov_b32_e32 v73, v59
  34b4: v_mov_b32_e32 v64, v38
  34b8: v_mov_b32_e32 v66, v39
  34bc: v_mov_b32_e32 v67, v40
  34c0: s_waitcnt lgkmcnt(0)
  34c4: v_add_f32_e32 v71, s10, v37
  34c8: v_add_f32_e32 v70, s9, v54
  34cc: v_add_f32_e32 v68, s8, v56
L_34d0:
  34d0: s_load_dwordx4 s[8:11], s[24:25], null
  34d8: v_and_b32_e32 v74, s2, v74
  34dc: v_mov_b32_e32 v80, 3
  34e0: v_cmp_ne_u32_e32 vcc_lo, 0, v74
  34e4: s_waitcnt lgkmcnt(0)
  34e8: s_lshr_b32 s2, s9, 24
  34ec: s_xor_b32 s8, s2, 1
  34f0: v_bfi_b32 v75, 2, s2, s57
  34f8: s_bfe_i32 s8, s8, 0x20000
  3500: s_and_b32 s10, s8, 1
  3504: v_mul_i32_i24_e64 v74, s8, s10
  350c: s_and_b32 s8, s2, 12
  3510: s_lshl_b32 s2, s9, 7
  3514: s_and_b32 s2, s2, 0x7fffff80
  351c: v_mul_i32_i24_e32 v74, 0, v74
  3520: s_cmp_gt_i32 s1, 0
  3524: v_and_b32_e32 v74, 3, v74
  3528: v_or_b32_e32 v74, s8, v74
  352c: v_lshlrev_b32_e32 v74, 2, v74
  3530: v_bfi_b32 v74, 60, v74, v75
  3538: v_bfi_b32 v74, 0xffffff80, s2, v74
  3544: s_cselect_b32 s2, exec_lo, 0
  3548: s_and_b32 s8, vcc_lo, s2
  354c: s_movk_i32 s2, -128
  3550: v_readfirstlane_b32 s60, v74
  3554: s_mov_b32 s57, s60
  3558: s_and_saveexec_b32 s34, s8
  355c: s_cbranch_execz 0x1ac                                ; -> L_3c10
  3560: v_mov_b32_e32 v78, -1
  3564: v_lshl_add_u32 v74, v49, 2, s2
  356c: v_mov_b32_e32 v75, s1
  3570: v_mov_b32_e32 v76, s1
  3574: s_mov_b32 s35, exec_lo
  3578: v_mov_b32_e32 v77, v78
  357c: v_mov_b32_e32 v79, v78
  3580: s_mov_b32 s38, exec_lo
  3584: s_branch 2                                           ; -> L_3590
L_3588:
  3588: s_and_b32 exec_lo, s1, s38
  358c: s_nop 0
L_3590:
  3590: s_load_dwordx4 s[8:11], s[24:25], null
  3598: s_waitcnt lgkmcnt(0)
  359c: s_brev_b32 s9, 1
  35a0: s_mov_b32 s10, -1
  35a4: v_and_b32_e32 v84, 6, v76
  35a8: v_add_nc_u32_e32 v50, 1, v50
  35ac: v_and_b32_e32 v85, 7, v76
  35b0: s_mov_b32 s2, exec_lo
  35b4: v_cmp_eq_u32_e32 vcc_lo, 4, v84
  35b8: s_mov_b32 s8, s11
  35bc: s_mov_b32 s11, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  35c4: image_bvh_intersect_ray v[80:83], [v76,v58,v68,v70,v71,v64,v66,v67,v69,v72,v73], s[8:11]
  35d8: v_cmpx_ne_u32_e32 4, v84
  35dc: s_nop 0
  35e0: v_lshrrev_b32_e32 v62, 3, v76
  35e4: v_mov_b32_e32 v63, 0
  35e8: v_lshlrev_b64 v[62:63], 6, v[62:63]
  35f0: v_add_co_u32 v62, s1, v62, s26
  35f8: v_add_co_ci_u32_e64 v63, s1, s27, v63, s1
  3600: v_or_b32_e32 v62, 48, v62
  3604: global_load_dword v62, v[62:63], off
  360c: v_mov_b32_e32 v63, v76
  3610: s_mov_b32 exec_lo, s2
  3614: v_min3_u32 v84, v79, v77, v78
  361c: s_mov_b32 s1, exec_lo
  3620: v_cmpx_ne_u32_e32 -1, v84
  3624: s_cbranch_execz 38                                   ; -> L_36c0
  3628: v_med3_u32 v86, v79, v77, v78
  3630: s_mov_b32 s2, exec_lo
  3634: v_cmpx_ne_u32_e32 -1, v86
  3638: s_cbranch_execz 23                                   ; -> L_3698
  363c: s_nop 0
  3640: v_max3_u32 v77, v79, v77, v78
  3648: s_mov_b32 s8, exec_lo
  364c: v_cmpx_ne_u32_e32 -1, v77
  3650: v_add_nc_u32_e32 v74, 0x80, v74
  3658: v_bfe_u32 v77, v77, 0, 29
  3660: v_and_b32_e32 v78, 0x3fc, v74
  3668: ds_write_b32 v78, v77 offset:1024
  3670: s_mov_b32 exec_lo, s8
  3674: v_add_nc_u32_e32 v74, 0x80, v74
  367c: v_bfe_u32 v77, v86, 0, 29
  3684: v_and_b32_e32 v78, 0x3fc, v74
  368c: ds_write_b32 v78, v77 offset:1024
  3694: s_nop 0
L_3698:
  3698: s_mov_b32 exec_lo, s2
  369c: v_add_nc_u32_e32 v74, 0x80, v74
  36a4: v_bfe_u32 v77, v84, 0, 29
  36ac: v_and_b32_e32 v78, 0x3fc, v74
  36b4: ds_write_b32 v78, v77 offset:1024
  36bc: s_nop 0
L_36c0:
  36c0: s_mov_b32 exec_lo, s1
  36c4: s_and_saveexec_b32 s39, vcc_lo
  36c8: s_cbranch_execz 65                                   ; -> L_37d0
  36cc: s_nop 0
  36d0: s_waitcnt vmcnt(0)
  36d4: v_and_or_b32 v77, v81, 4, 1
  36dc: v_and_or_b32 v78, v82, 4, 2
  36e4: v_lshlrev_b32_e32 v79, 29, v83
  36e8: v_lshlrev_b32_e32 v84, 29, v80
  36ec: s_mov_b32 s2, exec_lo
  36f0: v_lshl_or_b32 v81, v77, 29, v81
  36f8: v_lshl_or_b32 v78, v78, 29, v82
  3700: v_or3_b32 v79, v83, v79, 0x60000000                  ; 0x60000000=f16(0,512)
  370c: v_and_or_b32 v82, v84, 0x80000000, v80               ; 0x80000000=-0f
  3718: v_min3_u32 v83, v81, v78, v79
  3720: v_med3_u32 v77, v81, v78, v79
  3728: v_max3_u32 v78, v81, v78, v79
  3730: v_min_u32_e32 v80, v82, v83
  3734: v_max_u32_e32 v79, v82, v83
  3738: v_cmpx_ne_u32_e32 v75, v76
  373c: s_cbranch_execz 28                                   ; -> L_37b0
  3740: v_med3_u32 v82, v79, v77, v78
  3748: v_min3_u32 v81, v79, v77, v78
  3750: v_max3_u32 v78, v79, v77, v78
  3758: v_bfe_i32 v77, v80, 0, 29
  3760: v_bfe_i32 v84, v82, 0, 29
  3768: v_bfe_i32 v83, v81, 0, 29
  3770: v_cmp_eq_u32_e64 s1, v84, v75
  3778: v_cmp_eq_u32_e32 vcc_lo, v83, v75
  377c: v_cndmask_b32_e64 v79, -1, v78, s1
  3784: v_cmp_eq_u32_e64 s1, v77, v75
  378c: v_cndmask_b32_e32 v75, v79, v82, vcc_lo
  3790: s_or_b32 vcc_lo, s1, vcc_lo
  3794: v_cndmask_b32_e64 v77, -1, v82, s1
  379c: v_cndmask_b32_e32 v79, -1, v78, vcc_lo
  37a0: v_mov_b32_e32 v78, -1
  37a4: v_cndmask_b32_e64 v80, v75, v81, s1
  37ac: s_nop 0
L_37b0:
  37b0: s_mov_b32 exec_lo, s2
  37b4: v_bfe_i32 v81, v80, 0, 29
  37bc: v_cmp_gt_i32_e32 vcc_lo, -1, v80
  37c0: v_mov_b32_e32 v84, 3
  37c4: v_cndmask_b32_e32 v75, v76, v81, vcc_lo
  37c8: v_mov_b32_e32 v76, v81
  37cc: s_nop 0
L_37d0:
  37d0: s_andn2_b32 exec_lo, s39, exec_lo
  37d4: s_cbranch_execz 0xcc                                 ; -> L_3b08
  37d8: v_mov_b32_e32 v77, -1
  37dc: v_mov_b32_e32 v84, 3
  37e0: s_mov_b32 s53, exec_lo
  37e4: v_cmpx_ne_u32_e32 7, v85
  37e8: s_cbranch_execz 0xc1                                 ; -> L_3af0
  37ec: s_nop 0
  37f0: v_cmp_eq_u32_e32 vcc_lo, 0, v85
  37f4: s_waitcnt vmcnt(0)
  37f8: v_lshrrev_b32_e32 v77, 7, v62
  37fc: v_rcp_f32_e32 v79, v81
  3800: v_bfe_i32 v84, s60, 2, 2
  3808: v_cndmask_b32_e64 v78, 0, 1, vcc_lo
  3810: v_mul_i32_i24_sdwa v81, sext(v81), v84 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  3818: v_mov_b32_e32 v84, 3
  381c: v_and_b32_e32 v77, v77, v78
  3820: v_cmp_lt_i32_e64 s1, -1, v81
  3828: v_mul_legacy_f32_e32 v78, v79, v80
  382c: v_cmp_ne_u32_e32 vcc_lo, 0, v77
  3830: v_cmp_lt_f32_e64 s2, v78, v58
  3838: v_cndmask_b32_e64 v77, -1, 1, vcc_lo
  3840: v_cmp_ge_f32_e32 vcc_lo, v78, v55
  3844: v_or_b32_e32 v77, v77, v76
  3848: s_and_b32 s1, vcc_lo, s1
  384c: s_and_b32 s1, s2, s1
  3850: s_and_saveexec_b32 s1, s1
  3854: s_cbranch_execz 0xa6                                 ; -> L_3af0
  3858: v_bfe_u32 v80, s60, 4, 2
  3860: v_mul_legacy_f32_e32 v76, v79, v82
  3864: v_and_or_b32 v82, v62, 1, v80
  386c: v_mul_legacy_f32_e32 v79, v79, v83
  3870: v_mov_b32_e32 v84, 0
  3874: v_mov_b32_e32 v80, s62
  3878: v_mov_b32_e32 v81, v63
  387c: s_mov_b32 s2, exec_lo
  3880: v_cmpx_ne_u32_e32 1, v82
  3884: s_cbranch_execz 0x94                                 ; -> L_3ad8
  3888: s_add_u32 s13, s22, s20
  388c: s_addc_u32 s12, s23, s3
  3890: s_or_b32 s9, s13, 52
  3894: v_cmp_ne_u32_e32 vcc_lo, 0, v63
  3898: v_mov_b32_e32 v81, s9
  389c: v_mov_b32_e32 v82, s12
  38a0: s_cmp_lg_u32 s62, 0
  38a4: v_mov_b32_e32 v80, 0
  38a8: s_cselect_b32 s8, exec_lo, 0
  38ac: global_load_dword v81, v[81:82], off
  38b4: s_and_b32 s8, s8, vcc_lo
  38b8: s_waitcnt vmcnt(0)
  38bc: v_and_b32_e32 v84, 0x3fff, v81
  38c4: s_and_saveexec_b32 s8, s8
  38c8: s_cbranch_execz 23                                   ; -> L_3928
  38cc: s_nop 0
  38d0: s_or_b32 s9, s13, 60
  38d4: v_mov_b32_e32 v81, s12
  38d8: v_mov_b32_e32 v80, s9
  38dc: v_lshrrev_b32_e32 v82, 3, v63
  38e0: v_mov_b32_e32 v83, 0
  38e4: global_load_dword v80, v[80:81], off
  38ec: v_mov_b32_e32 v81, 0
  38f0: v_lshlrev_b64 v[82:83], 6, v[82:83]
  38f8: s_waitcnt vmcnt(0)
  38fc: v_lshlrev_b64 v[80:81], 8, v[80:81]
  3904: v_add_co_u32 v80, vcc_lo, v80, v82
  390c: v_add_co_ci_u32_e32 v81, vcc_lo, v81, v83, vcc_lo
  3910: v_or_b32_e32 v80, 48, v80
  3914: global_load_dword v80, v[80:81], off
  391c: s_waitcnt vmcnt(0)
  3920: v_lshrrev_b32_e32 v80, 8, v80
  3924: s_nop 0
L_3928:
  3928: s_mov_b32 exec_lo, s8
  392c: s_load_dwordx4 s[8:11], s[4:5], 0x100
  3934: v_add_nc_u32_e32 v80, v84, v80
  3938: s_mov_b32 s55, exec_lo
  393c: s_waitcnt lgkmcnt(0)
  3940: buffer_load_dword v81, v80, s[8:11], 0 idxen offset:4
  3948: s_waitcnt vmcnt(0)
  394c: v_and_b32_e32 v81, 32, v81
  3950: v_cmpx_eq_u32_e32 0, v81
  3954: s_cbranch_execz 12                                   ; -> L_3988
  3958: s_load_dwordx4 s[8:11], s[4:5], 0x100
  3960: s_waitcnt lgkmcnt(0)
  3964: s_nop 0
  3968: buffer_load_dword v80, v80, s[8:11], 0 idxen
  3970: s_waitcnt vmcnt(0)
  3974: v_and_b32_e32 v80, 7, v80
  3978: v_cmp_eq_u32_e32 vcc_lo, 3, v80
  397c: v_cndmask_b32_e64 v80, 0, -1, vcc_lo
  3984: s_nop 0
L_3988:
  3988: s_andn2_b32 exec_lo, s55, exec_lo
  398c: s_cbranch_execz 72                                   ; -> L_3ab0
  3990: s_load_dwordx4 s[8:11], s[4:5], 0x100
  3998: v_mov_b32_e32 v81, s12
  399c: v_fma_f32 v83, v78, v39, v54
  39a4: v_fma_f32 v84, v78, v38, v56
  39ac: s_mov_b32 s17, 0xc00000
  39b4: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  39bc: s_mov_b32 s19, 0
  39c0: s_waitcnt lgkmcnt(0)
  39c4: buffer_load_dword v82, v80, s[8:11], 0 idxen offset:84
  39cc: v_nop
  39d0: s_or_b32 s8, s13, 48
  39d4: v_mov_b32_e32 v80, s8
  39d8: global_load_dword v80, v[80:81], off
  39e0: s_waitcnt vmcnt(0)
  39e4: v_and_b32_e32 v81, 0x3ff, v80
  39ec: v_bfe_u32 v80, v80, 10, 13
  39f4: v_readfirstlane_b32 s8, v80
  39f8: s_mul_i32 s12, s8, 68
  3a00: s_add_i32 s13, s12, 48
  3a04: s_load_dwordx4 s[8:11], s[4:5], 32
  3a0c: s_add_i32 s12, s12, 60
  3a10: s_waitcnt lgkmcnt(0)
  3a14: s_buffer_load_dword s16, s[8:11], s13
  3a1c: s_buffer_load_dword s8, s[8:11], s12
  3a24: s_waitcnt lgkmcnt(0)
  3a28: s_lshr_b32 s8, s8, 16
  3a2c: v_add_nc_u32_e32 v80, s8, v81
  3a30: v_readfirstlane_b32 s8, v80
  3a34: v_fma_f32 v80, v78, v40, v37
  3a3c: s_lshl_b32 s12, s8, 5
  3a40: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  3a48: s_waitcnt lgkmcnt(0)
  3a4c: s_buffer_load_dwordx8 s[8:15], s[8:11], s12
  3a54: s_waitcnt lgkmcnt(0)
  3a58: v_fma_f32 v81, s10, v80, s11
  3a60: v_fma_f32 v80, s14, v80, s15
  3a68: v_fmac_f32_e32 v81, s9, v83
  3a6c: v_fmac_f32_e32 v80, s13, v83
  3a70: v_fmac_f32_e32 v81, s8, v84
  3a74: s_lshl_b32 s8, s16, 5
  3a78: v_fmac_f32_e32 v80, s12, v84
  3a7c: s_load_dwordx8 s[8:15], s[6:7], s8
  3a84: s_movk_i32 s16, 0x92
  3a88: s_waitcnt lgkmcnt(0)
  3a8c: image_sample_lz v80, [v81,v80], s[8:15], s[16:19] dmask:0x3 dim:SQ_RSRC_IMG_2D d16
  3a98: s_waitcnt vmcnt(0)
  3a9c: v_cvt_f32_f16_sdwa v80, v80 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  3aa4: v_cmp_ge_f32_e32 vcc_lo, v80, v82
  3aa8: v_cndmask_b32_e64 v80, 0, -1, vcc_lo
L_3ab0:
  3ab0: s_mov_b32 exec_lo, s55
  3ab4: v_cmp_eq_u32_e32 vcc_lo, -1, v80
  3ab8: v_cndmask_b32_e32 v79, v46, v79, vcc_lo
  3abc: v_cndmask_b32_e32 v76, v48, v76, vcc_lo
  3ac0: v_cndmask_b32_e64 v84, 3, 0, vcc_lo
  3ac8: v_cndmask_b32_e64 v80, v52, s62, vcc_lo
  3ad0: v_cndmask_b32_e32 v81, v51, v63, vcc_lo
  3ad4: v_cndmask_b32_e32 v78, v58, v78, vcc_lo
L_3ad8:
  3ad8: s_mov_b32 exec_lo, s2
  3adc: v_mov_b32_e32 v46, v79
  3ae0: v_mov_b32_e32 v48, v76
  3ae4: v_mov_b32_e32 v52, v80
  3ae8: v_mov_b32_e32 v51, v81
  3aec: v_mov_b32_e32 v58, v78
L_3af0:
  3af0: s_mov_b32 exec_lo, s53
  3af4: v_mov_b32_e32 v76, v77
  3af8: v_mov_b32_e32 v79, -1
  3afc: v_mov_b32_e32 v78, -1
  3b00: v_mov_b32_e32 v77, -1
  3b04: s_nop 0
L_3b08:
  3b08: s_mov_b32 exec_lo, s39
  3b0c: v_cmp_gt_i32_e32 vcc_lo, 1, v76
  3b10: v_cmp_lt_i32_e64 s1, -1, v74
  3b18: s_and_b32 s1, vcc_lo, s1
  3b1c: s_and_saveexec_b32 s1, s1
  3b20: s_cbranch_execz 47                                   ; -> L_3be0
  3b24: s_nop 0
  3b28: v_and_b32_e32 v76, 0x3fc, v74
  3b30: s_waitcnt vmcnt(0)
  3b34: v_mov_b32_e32 v80, -1
  3b38: s_mov_b32 s2, exec_lo
  3b3c: ds_wrxchg_rtn_b32 v76, v76, v80 offset:1024
  3b44: s_waitcnt lgkmcnt(0)
  3b48: v_cmpx_lt_i32_e32 0, v76
  3b4c: s_nop 0
  3b50: v_bfe_i32 v80, v76, 2, 1
  3b58: v_add_nc_u32_e32 v74, 0xffffff80, v74
  3b60: v_bfi_b32 v75, v80, v76, v75
  3b68: s_andn2_b32 exec_lo, s2, exec_lo
  3b6c: s_cbranch_execz 28                                   ; -> L_3be0
  3b70: s_mov_b32 s8, exec_lo
  3b74: v_cmpx_eq_u32_e32 0, v65
  3b78: s_cbranch_execz 15                                   ; -> L_3bb8
  3b7c: s_nop 0
  3b80: v_mov_b32_e32 v81, s31
  3b84: v_mov_b32_e32 v83, s33
  3b88: v_mov_b32_e32 v80, s30
  3b8c: v_mov_b32_e32 v82, s32
  3b90: global_load_dword v65, v[80:81], off
  3b98: global_load_dword v76, v[82:83], off
  3ba0: s_waitcnt vmcnt(1)
  3ba4: v_lshrrev_b32_e32 v65, 6, v65
  3ba8: s_waitcnt vmcnt(0)
  3bac: v_lshrrev_b32_e32 v76, 2, v76
  3bb0: v_sub_nc_u32_e32 v65, v65, v76
  3bb4: s_nop 0
L_3bb8:
  3bb8: s_mov_b32 exec_lo, s8
  3bbc: v_lshrrev_b32_e32 v76, 3, v75
  3bc0: v_sub_nc_u32_e32 v76, v76, v65
  3bc4: v_lshlrev_b32_e32 v76, 2, v76
  3bc8: v_add_co_u32 v80, s8, v76, s26
  3bd0: v_add_co_ci_u32_e64 v81, s8, 0, s27, s8
  3bd8: global_load_dword v76, v[80:81], off
L_3be0:
  3be0: s_mov_b32 exec_lo, s1
  3be4: v_cmp_gt_u32_e32 vcc_lo, 0xffff, v50
  3bec: s_waitcnt vmcnt(0)
  3bf0: v_cndmask_b32_e32 v80, 0, v84, vcc_lo
  3bf4: v_cmp_gt_i32_e32 vcc_lo, 1, v76
  3bf8: v_cmp_ne_u32_e64 s1, 3, v80
  3c00: s_or_b32 s1, vcc_lo, s1
  3c04: s_and_saveexec_b32 s1, s1
  3c08: s_andn2_b32 s38, s38, exec_lo
  3c0c: s_cbranch_scc1 -418                                  ; -> L_3588
L_3c10:
  3c10: s_mov_b32 exec_lo, s34
  3c14: v_mov_b32_e32 v64, s28
  3c18: s_and_b32 s1, s84, exec_lo
  3c1c: v_cmp_eq_u32_e32 vcc_lo, 0, v80
  3c20: s_ff1_i32_b32 s1, s1
  3c24: s_and_b32 s2, s84, exec_lo
  3c28: v_readlane_b32 s1, v64, s1
  3c30: s_and_b32 s2, vcc_lo, s2
  3c34: v_mov_b32_e32 v64, s1
  3c38: s_not_b32 s1, s2
  3c3c: s_and_b32 s56, s56, s1
L_3c40:
  3c40: v_readfirstlane_b32 s12, v64
  3c44: s_mov_b32 s14, 0
  3c48: s_cmp_eq_u32 s14, 0
  3c4c: s_cbranch_scc0 20                                    ; -> L_3ca0
L_3c50:
  3c50: v_mov_b32_e32 v64, s58
  3c54: s_nop 0
L_3c58:
  3c58: v_cmp_gt_i32_e32 vcc_lo, 1, v64
  3c5c: s_cbranch_vccnz 12                                   ; -> L_3c90
  3c60: v_add_nc_u32_e32 v64, -2, v64
  3c64: v_lshlrev_b32_e32 v65, 2, v64
  3c68: ds_read2_b32 v[66:67], v65 offset1:1
  3c70: s_waitcnt lgkmcnt(0)
  3c74: v_and_b32_e32 v65, s56, v67
  3c78: v_cmp_ne_u32_e32 vcc_lo, 0, v65
  3c7c: s_cbranch_vccz -10                                   ; -> L_3c58
  3c80: v_readfirstlane_b32 s62, v66
  3c84: v_readfirstlane_b32 s58, v64
  3c88: v_readfirstlane_b32 s14, v65
  3c8c: s_branch 4                                           ; -> L_3ca0
L_3c90:
  3c90: v_readfirstlane_b32 s58, v64
  3c94: s_mov_b32 s62, -1
  3c98: s_mov_b32 s14, 0
  3c9c: s_nop 0
L_3ca0:
  3ca0: s_cmp_lt_i32 s62, 1
  3ca4: s_cbranch_scc0 -926                                  ; -> L_2e30
  3ca8: s_branch 3                                           ; -> L_3cb8
L_3cac:
  3cac: v_mov_b32_e32 v52, v50
  3cb0: v_mov_b32_e32 v51, v50
  3cb4: s_nop 0
L_3cb8:
  3cb8: v_mov_b32_e32 v54, 0xc47a0000                        ; 0xc47a0000=-1000f
L_3cc0:
  3cc0: s_mov_b32 exec_lo, s36
  3cc4: v_mov_b32_e32 v37, v54
  3cc8: v_mov_b32_e32 v54, v58
L_3ccc:
  3ccc: s_mov_b32 exec_lo, s21
  3cd0: v_mov_b32_e32 v56, s29
  3cd4: v_mov_b32_e32 v55, s28
  3cd8: s_mov_b32 s36, exec_lo
  3cdc: v_cmpx_eq_u32_e32 0, v51
  3ce0: s_cbranch_execz 0x3f3                                ; -> L_4cb0
  3ce4: s_load_dwordx4 s[16:19], s[80:81], 32
  3cec: s_and_b32 s1, s84, exec_lo
  3cf0: s_mov_b32 s3, 0
  3cf4: s_ff1_i32_b32 s1, s1
  3cf8: v_mov_b32_e32 v54, 0x45800000                        ; 0x45800000=4096f
  3d00: v_or_b32_e32 v55, 0x204, v42
  3d08: s_waitcnt lgkmcnt(0)
  3d0c: s_and_b32 s17, s17, 0xffff
  3d14: s_lshr_b64 s[18:19], s[16:17], 8
  3d18: v_mov_b32_e32 v50, s18
  3d1c: v_readlane_b32 s2, v50, s1
  3d24: v_mov_b32_e32 v50, 0
  3d28: s_lshl_b64 s[8:9], s[2:3], 8
  3d2c: v_mov_b32_e32 v56, v50
  3d30: s_or_b32 s8, s8, 48
  3d34: s_load_dword s57, s[8:9], null
  3d3c: v_writelane_b32 v56, 0, 12
  3d44: v_writelane_b32 v56, 0, 13
  3d4c: v_writelane_b32 v56, 0, 14
  3d54: s_waitcnt lgkmcnt(0)
  3d58: s_cmp_gt_i32 s57, 0
  3d5c: s_cselect_b32 s1, exec_lo, 0
  3d60: s_and_b32 s3, s84, exec_lo
  3d64: s_and_b32 s1, s1, exec_lo
  3d68: s_and_b32 s55, s1, s3
  3d6c: s_cmp_lg_u32 s55, 0
  3d70: s_cbranch_scc0 0x3ca                                 ; -> L_4c9c
  3d74: v_mov_b32_e32 v50, 0
  3d78: v_rcp_f32_e32 v57, v40
  3d7c: v_bfi_b32 v61, 0xffffff80, 0, 0
  3d88: v_mov_b32_e32 v54, 0x45800000                        ; 0x45800000=4096f
  3d90: s_mov_b32 s56, 0
  3d94: v_mov_b32_e32 v52, v50
  3d98: v_rcp_f32_e32 v58, v39
  3d9c: v_mov_b32_e32 v51, v50
  3da0: v_mov_b32_e32 v62, v50
  3da4: s_mov_b32 s13, s55
  3da8: v_rcp_f32_e32 v59, v38
  3dac: s_nop 0
L_3db0:
  3db0: v_lshlrev_b32_e64 v73, v49, 1
  3db8: v_mov_b32_e32 v63, -1
  3dbc: s_and_b32 s1, s57, 7
  3dc0: v_add_nc_u32_e32 v50, 1, v50
  3dc4: s_cmp_lg_u32 s1, 6
  3dc8: v_and_b32_e32 v64, s13, v73
  3dcc: v_mov_b32_e32 v65, v63
  3dd0: v_mov_b32_e32 v66, v63
  3dd4: s_cselect_b32 s3, exec_lo, 0
  3dd8: v_cmp_ne_u32_e32 vcc_lo, 0, v64
  3ddc: v_mov_b32_e32 v64, v63
  3de0: s_and_b32 s3, s3, vcc_lo
  3de4: s_and_saveexec_b32 s3, s3
  3de8: s_cbranch_execz 13                                   ; -> L_3e20
  3dec: s_nop 0
  3df0: v_mov_b32_e32 v63, s57
  3df4: s_mov_b32 s8, s2
  3df8: s_brev_b32 s9, 1
  3dfc: s_mov_b32 s10, -1
  3e00: s_mov_b32 s11, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  3e08: image_bvh_intersect_ray v[63:66], [v63,v54,v43,v44,v45,v38,v39,v40,v59,v58,v57], s[8:11]
  3e1c: s_nop 0
L_3e20:
  3e20: s_mov_b32 exec_lo, s3
  3e24: s_mov_b32 s3, 0
  3e28: v_nop
  3e2c: s_mov_b32 s9, 0
  3e30: s_lshr_b32 s8, s57, 3
  3e34: v_readlane_b32 s10, v56, 14
  3e3c: s_lshl_b64 s[24:25], s[8:9], 6
  3e40: s_lshl_b64 s[8:9], s[2:3], 8
  3e44: v_readlane_b32 s11, v56, 12
  3e4c: s_add_u32 s34, s24, s8
  3e50: s_addc_u32 s35, s25, s9
  3e54: s_or_b32 s3, s34, 48
  3e58: v_mov_b32_e32 v67, s10
  3e5c: v_readlane_b32 s12, v56, 13
  3e64: v_mov_b32_e32 v68, s3
  3e68: s_cmp_eq_u32 s1, 6
  3e6c: s_mov_b32 s27, s35
  3e70: s_cselect_b32 s1, exec_lo, 0
  3e74: v_max3_u32 v67, s11, s12, v67
  3e7c: v_cndmask_b32_e64 v68, s34, v68, s1
  3e84: v_cmp_lt_u32_e32 vcc_lo, 7, v67
  3e88: v_readfirstlane_b32 s26, v68
  3e8c: s_cbranch_vccz 78                                    ; -> L_3fc8
  3e90: v_mov_b32_e32 v68, s10
  3e94: v_med3_u32 v68, s11, s12, v68
  3e9c: v_cmp_lt_u32_e32 vcc_lo, 7, v68
  3ea0: s_cbranch_vccz 51                                    ; -> L_3f70
  3ea4: s_nop 0
  3ea8: v_mov_b32_e32 v69, s10
  3eac: v_min3_u32 v69, s11, s12, v69
  3eb4: v_cmp_lt_u32_e32 vcc_lo, 7, v69
  3eb8: s_cbranch_vccz 23                                    ; -> L_3f18
  3ebc: s_nop 0
  3ec0: v_and_b32_e32 v69, 7, v69
  3ec4: v_mov_b32_e32 v70, s56
  3ec8: s_add_i32 s3, s56, 2
  3ecc: s_cmpk_lt_i32 s3, 0x101
  3ed0: s_cbranch_scc0 15                                    ; -> L_3f10
  3ed4: s_nop 0
  3ed8: v_add_nc_u32_e32 v70, 1, v69
  3edc: v_readfirstlane_b32 s8, v69
  3ee0: s_lshl_b32 s10, s56, 2
  3ee4: v_mov_b32_e32 v69, s10
  3ee8: v_readfirstlane_b32 s9, v70
  3eec: v_readlane_b32 s8, v56, s8
  3ef4: v_mov_b32_e32 v70, s3
  3ef8: v_readlane_b32 s9, v56, s9
  3f00: v_mov_b32_e32 v71, s8
  3f04: v_mov_b32_e32 v72, s9
  3f08: ds_write2_b32 v69, v71, v72 offset1:1
L_3f10:
  3f10: v_readfirstlane_b32 s56, v70
  3f14: s_nop 0
L_3f18:
  3f18: v_and_b32_e32 v68, 7, v68
  3f1c: v_mov_b32_e32 v69, s56
  3f20: s_add_i32 s3, s56, 2
  3f24: s_cmpk_lt_i32 s3, 0x101
  3f28: s_cbranch_scc0 15                                    ; -> L_3f68
  3f2c: s_nop 0
  3f30: v_add_nc_u32_e32 v69, 1, v68
  3f34: v_readfirstlane_b32 s8, v68
  3f38: s_lshl_b32 s10, s56, 2
  3f3c: v_mov_b32_e32 v68, s10
  3f40: v_readfirstlane_b32 s9, v69
  3f44: v_readlane_b32 s8, v56, s8
  3f4c: v_mov_b32_e32 v69, s3
  3f50: v_readlane_b32 s9, v56, s9
  3f58: v_mov_b32_e32 v70, s8
  3f5c: v_mov_b32_e32 v71, s9
  3f60: ds_write2_b32 v68, v70, v71 offset1:1
L_3f68:
  3f68: v_readfirstlane_b32 s56, v69
  3f6c: s_nop 0
L_3f70:
  3f70: v_and_b32_e32 v67, 7, v67
  3f74: v_mov_b32_e32 v68, s56
  3f78: s_add_i32 s3, s56, 2
  3f7c: s_cmpk_lt_i32 s3, 0x101
  3f80: s_cbranch_scc0 15                                    ; -> L_3fc0
  3f84: s_nop 0
  3f88: v_add_nc_u32_e32 v68, 1, v67
  3f8c: v_readfirstlane_b32 s8, v67
  3f90: s_lshl_b32 s10, s56, 2
  3f94: v_readfirstlane_b32 s9, v68
  3f98: v_readlane_b32 s8, v56, s8
  3fa0: v_mov_b32_e32 v68, s3
  3fa4: v_readlane_b32 s9, v56, s9
  3fac: v_mov_b32_e32 v56, s10
  3fb0: v_mov_b32_e32 v67, s8
  3fb4: v_mov_b32_e32 v69, s9
  3fb8: ds_write2_b32 v56, v67, v69 offset1:1
L_3fc0:
  3fc0: v_readfirstlane_b32 s56, v68
  3fc4: s_nop 0
L_3fc8:
  3fc8: v_mov_b32_e32 v56, 0
  3fcc: s_and_b32 vcc_lo, exec_lo, s1
  3fd0: v_writelane_b32 v56, 0, 12
  3fd8: v_writelane_b32 v56, 0, 13
  3fe0: v_writelane_b32 v56, 0, 14
  3fe8: s_cbranch_vccz 77                                    ; -> L_4120
  3fec: s_nop 0
  3ff0: s_load_dwordx4 s[8:11], s[26:27], null
  3ff8: s_waitcnt lgkmcnt(0)
  3ffc: s_and_b32 s1, s8, 0xa0000000                         ; 0xa0000000=f16(0,-0.0078125)
  4004: s_cmp_lg_u32 s1, 0
  4008: s_cselect_b32 s1, exec_lo, 0
  400c: s_and_b32 s3, s84, exec_lo
  4010: s_and_b32 s1, s1, exec_lo
  4014: s_and_b32 s1, s1, s3
  4018: s_and_b32 s37, s1, s13
  401c: s_cmp_lg_u32 s37, 0
  4020: s_cbranch_scc0 0xfd                                  ; -> L_4418
  4024: s_nop 0
  4028: s_load_dwordx4 s[12:15], s[26:27], null
  4030: s_brev_b32 s2, -4
  4034: s_mov_b32 s3, 0
  4038: s_load_dwordx4 s[8:11], s[34:35], 64
  4040: s_waitcnt lgkmcnt(0)
  4044: s_and_b32 s1, s14, s2
  4048: s_cmp_lg_u32 s2, s1
  404c: s_mov_b32 s2, s15
  4050: s_cselect_b32 s1, s1, -1
  4054: s_lshl_b64 s[28:29], s[2:3], 8
  4058: s_mov_b32 s31, s29
  405c: s_mov_b32 s33, s29
  4060: s_or_b32 s30, s28, 52
  4064: s_or_b32 s32, s28, 56
  4068: s_waitcnt vmcnt(0)
  406c: v_mov_b32_e32 v64, s31
  4070: v_mov_b32_e32 v66, s33
  4074: v_mov_b32_e32 v63, s30
  4078: v_mov_b32_e32 v65, s32
  407c: s_cmp_gt_i32 s14, -1
  4080: global_load_dword v63, v[63:64], off
  4088: global_load_dword v64, v[65:66], off
  4090: s_waitcnt vmcnt(1)
  4094: v_lshrrev_b32_e32 v63, 6, v63
  4098: s_waitcnt vmcnt(0)
  409c: v_lshrrev_b32_e32 v64, 2, v64
  40a0: v_sub_nc_u32_e32 v63, v63, v64
  40a4: s_cbranch_scc0 0xe0                                  ; -> L_4428
  40a8: s_load_dwordx4 s[20:23], s[34:35], 80
  40b0: s_load_dwordx4 s[12:15], s[34:35], 96
  40b8: v_mul_legacy_f32_e32 v64, s11, v38
  40bc: v_fma_f32 v67, s11, v43, s8
  40c4: s_waitcnt lgkmcnt(0)
  40c8: v_mul_legacy_f32_e32 v65, s23, v39
  40cc: v_mul_legacy_f32_e32 v66, s14, v39
  40d0: v_fmac_f32_e32 v64, s20, v39
  40d4: v_fma_f32 v69, s23, v44, s9
  40dc: v_fma_f32 v70, s14, v44, s10
  40e4: v_fmac_f32_e32 v65, s22, v38
  40e8: v_fmac_f32_e32 v66, s13, v38
  40ec: v_fmac_f32_e32 v67, s20, v44
  40f0: v_fmac_f32_e32 v69, s22, v43
  40f4: v_fmac_f32_e32 v70, s13, v43
  40f8: v_fmac_f32_e32 v64, s21, v40
  40fc: v_fmac_f32_e32 v65, s12, v40
  4100: v_fmac_f32_e32 v66, s15, v40
  4104: v_fmac_f32_e32 v67, s21, v45
  4108: v_fmac_f32_e32 v69, s12, v45
  410c: v_rcp_f32_e32 v68, v64
  4110: v_fmac_f32_e32 v70, s15, v45
  4114: v_rcp_f32_e32 v71, v65
  4118: v_rcp_f32_e32 v72, v66
  411c: s_branch 0xcc                                        ; -> L_4450
L_4120:
  4120: s_load_dwordx4 s[8:11], s[26:27], null
  4128: s_and_b32 s3, s84, exec_lo
  412c: s_and_b32 s30, s84, exec_lo
  4130: s_waitcnt lgkmcnt(0)
  4134: s_max_i32 s1, s8, 0
  4138: s_max_i32 s9, s9, 0
  413c: s_waitcnt vmcnt(0)
  4140: v_cmp_eq_u32_e32 vcc_lo, s1, v63
  4144: s_max_i32 s10, s10, 0
  4148: s_max_i32 s11, s11, 0
  414c: v_writelane_b32 v56, s1, 6
  4154: s_and_b32 s3, vcc_lo, s3
  4158: v_cmp_eq_u32_e32 vcc_lo, s1, v64
  415c: s_bcnt1_i32_b32 s8, s3
  4160: s_bfe_u32 s8, s8, 0x180000
  4168: s_mul_i32 s13, s8, 32
  416c: s_and_b32 s8, s84, exec_lo
  4170: s_and_b32 s8, vcc_lo, s8
  4174: v_cmp_eq_u32_e32 vcc_lo, s1, v65
  4178: s_bcnt1_i32_b32 s12, s8
  417c: s_or_b32 s3, s8, s3
  4180: s_add_u32 s12, s12, s13
  4184: s_bfe_u32 s12, s12, 0x180000
  418c: s_mul_i32 s14, s12, 32
  4190: s_and_b32 s12, s84, exec_lo
  4194: s_and_b32 s12, vcc_lo, s12
  4198: v_cmp_eq_u32_e32 vcc_lo, s1, v66
  419c: s_bcnt1_i32_b32 s13, s12
  41a0: s_add_u32 s13, s13, s14
  41a4: s_bfe_u32 s13, s13, 0x180000
  41ac: s_mul_i32 s15, s13, 32
  41b0: s_and_b32 s13, s84, exec_lo
  41b4: s_and_b32 s13, vcc_lo, s13
  41b8: v_cmp_eq_u32_e32 vcc_lo, s9, v63
  41bc: s_bcnt1_i32_b32 s14, s13
  41c0: s_add_u32 s14, s14, s15
  41c4: v_lshl_or_b32 v67, s14, 3, 6
  41cc: s_and_b32 s14, s84, exec_lo
  41d0: s_and_b32 s14, vcc_lo, s14
  41d4: v_cmp_eq_u32_e32 vcc_lo, s9, v64
  41d8: s_bcnt1_i32_b32 s15, s14
  41dc: s_bfe_u32 s15, s15, 0x180000
  41e4: s_mul_i32 s21, s15, 32
  41e8: s_and_b32 s15, s84, exec_lo
  41ec: s_and_b32 s15, vcc_lo, s15
  41f0: v_cmp_eq_u32_e32 vcc_lo, s9, v65
  41f4: s_bcnt1_i32_b32 s20, s15
  41f8: s_or_b32 s1, s15, s14
  41fc: s_add_u32 s20, s20, s21
  4200: s_bfe_u32 s20, s20, 0x180000
  4208: s_mul_i32 s22, s20, 32
  420c: s_and_b32 s20, s84, exec_lo
  4210: s_and_b32 s20, vcc_lo, s20
  4214: v_cmp_eq_u32_e32 vcc_lo, s9, v66
  4218: s_bcnt1_i32_b32 s21, s20
  421c: s_add_u32 s21, s21, s22
  4220: s_bfe_u32 s21, s21, 0x180000
  4228: s_mul_i32 s23, s21, 32
  422c: s_and_b32 s21, s84, exec_lo
  4230: s_and_b32 s21, vcc_lo, s21
  4234: v_cmp_eq_u32_e32 vcc_lo, s10, v63
  4238: s_bcnt1_i32_b32 s22, s21
  423c: s_add_u32 s22, s22, s23
  4240: v_lshl_or_b32 v68, s22, 3, 4
  4248: s_and_b32 s22, s84, exec_lo
  424c: s_and_b32 s22, vcc_lo, s22
  4250: v_cmp_eq_u32_e32 vcc_lo, s10, v64
  4254: s_bcnt1_i32_b32 s23, s22
  4258: s_bfe_u32 s23, s23, 0x180000
  4260: s_mul_i32 s25, s23, 32
  4264: s_and_b32 s23, s84, exec_lo
  4268: s_and_b32 s23, vcc_lo, s23
  426c: v_cmp_eq_u32_e32 vcc_lo, s10, v65
  4270: s_bcnt1_i32_b32 s24, s23
  4274: s_add_u32 s24, s24, s25
  4278: s_bfe_u32 s24, s24, 0x180000
  4280: s_mul_i32 s26, s24, 32
  4284: s_and_b32 s24, s84, exec_lo
  4288: s_and_b32 s24, vcc_lo, s24
  428c: v_cmp_eq_u32_e32 vcc_lo, s10, v66
  4290: s_bcnt1_i32_b32 s25, s24
  4294: s_add_u32 s25, s25, s26
  4298: s_bfe_u32 s25, s25, 0x180000
  42a0: s_mul_i32 s27, s25, 32
  42a4: s_and_b32 s25, s84, exec_lo
  42a8: s_and_b32 s25, vcc_lo, s25
  42ac: v_cmp_eq_u32_e32 vcc_lo, s11, v63
  42b0: s_bcnt1_i32_b32 s26, s25
  42b4: s_add_u32 s26, s26, s27
  42b8: v_lshl_or_b32 v69, s26, 3, 2
  42c0: s_and_b32 s26, vcc_lo, s30
  42c4: v_cmp_eq_u32_e32 vcc_lo, s11, v64
  42c8: s_bcnt1_i32_b32 s27, s26
  42cc: s_and_b32 s30, s84, exec_lo
  42d0: s_bfe_u32 s27, s27, 0x180000
  42d8: s_mul_i32 s29, s27, 32
  42dc: s_and_b32 s27, vcc_lo, s30
  42e0: v_cmp_eq_u32_e32 vcc_lo, s11, v65
  42e4: s_bcnt1_i32_b32 s28, s27
  42e8: s_add_u32 s28, s28, s29
  42ec: s_bfe_u32 s28, s28, 0x180000
  42f4: s_mul_i32 s30, s28, 32
  42f8: s_and_b32 s28, s84, exec_lo
  42fc: s_and_b32 s28, vcc_lo, s28
  4300: v_cmp_eq_u32_e32 vcc_lo, s11, v66
  4304: s_bcnt1_i32_b32 s29, s28
  4308: s_add_u32 s29, s29, s30
  430c: s_bfe_u32 s29, s29, 0x180000
  4314: s_mul_i32 s30, s29, 32
  4318: s_and_b32 s29, s84, exec_lo
  431c: s_and_b32 s31, vcc_lo, s29
  4320: s_bcnt1_i32_b32 s29, s31
  4324: s_add_u32 s29, s29, s30
  4328: s_lshl_b32 s33, s29, 3
  432c: v_max3_u32 v63, v68, v69, s33
  4334: v_max_u32_e32 v64, v67, v63
  4338: v_min_u32_e32 v63, v67, v63
  433c: v_readfirstlane_b32 s29, v64
  4340: v_readfirstlane_b32 s34, v63
  4344: v_mov_b32_e32 v63, s13
  4348: v_min3_u32 v64, v68, v69, s33
  4350: s_and_b32 s29, s29, 7
  4354: v_or3_b32 v63, s3, s12, v63
  435c: v_readfirstlane_b32 s32, v64
  4360: v_med3_u32 v64, v68, v69, s33
  4368: s_add_i32 s30, s29, 1
  436c: v_readfirstlane_b32 s3, v63
  4370: v_mov_b32_e32 v63, s21
  4374: v_readfirstlane_b32 s33, v64
  4378: v_writelane_b32 v56, s3, 7
  4380: v_or3_b32 v63, s1, s20, v63
  4388: v_writelane_b32 v56, s9, 4
  4390: v_readfirstlane_b32 s1, v63
  4394: v_mov_b32_e32 v63, s25
  4398: v_writelane_b32 v56, s1, 5
  43a0: s_or_b32 s1, s23, s22
  43a4: v_or3_b32 v63, s1, s24, v63
  43ac: v_writelane_b32 v56, s10, 2
  43b4: v_readfirstlane_b32 s1, v63
  43b8: v_mov_b32_e32 v63, s31
  43bc: v_writelane_b32 v56, s1, 3
  43c4: s_or_b32 s1, s27, s26
  43c8: v_or3_b32 v63, s1, s28, v63
  43d0: v_writelane_b32 v56, s11, 0
  43d8: v_readfirstlane_b32 s1, v63
  43dc: v_writelane_b32 v56, s1, 1
  43e4: v_writelane_b32 v56, s34, 12
  43ec: v_writelane_b32 v56, s33, 13
  43f4: v_writelane_b32 v56, s32, 14
  43fc: v_readlane_b32 s57, v56, s29
  4404: v_readlane_b32 s13, v56, s30
  440c: s_cmp_eq_u32 s13, 0
  4410: s_cbranch_scc0 0x21f                                 ; -> L_4c90
  4414: s_branch 0x20a                                       ; -> L_4c40
L_4418:
  4418: s_waitcnt vmcnt(0)
  441c: v_mov_b32_e32 v63, s2
  4420: s_branch 0x203                                       ; -> L_4c30
  4424: s_nop 0
L_4428:
  4428: v_mov_b32_e32 v68, v59
  442c: v_mov_b32_e32 v71, v58
  4430: v_mov_b32_e32 v72, v57
  4434: v_mov_b32_e32 v64, v38
  4438: v_mov_b32_e32 v65, v39
  443c: v_mov_b32_e32 v66, v40
  4440: v_add_f32_e32 v70, s10, v45
  4444: v_add_f32_e32 v69, s9, v44
  4448: v_add_f32_e32 v67, s8, v43
  444c: s_nop 0
L_4450:
  4450: s_load_dwordx4 s[8:11], s[26:27], null
  4458: v_bfe_i32 v74, v55, 4, 2
  4460: v_and_b32_e32 v73, s37, v73
  4464: v_mov_b32_e32 v79, 3
  4468: v_max_i32_e32 v74, -1, v74
  446c: s_waitcnt lgkmcnt(0)
  4470: s_lshr_b32 s2, s9, 24
  4474: s_xor_b32 s3, s2, 1
  4478: v_bfi_b32 v61, 2, s2, v61
  4480: s_bfe_i32 s3, s3, 0x20000
  4488: s_and_b32 s8, s3, 1
  448c: v_mul_i32_i24_e64 v75, s3, s8
  4494: s_and_b32 s3, s2, 12
  4498: s_lshl_b32 s2, s9, 7
  449c: s_and_b32 s2, s2, 0x7fffff80
  44a4: v_mul_i32_i24_e32 v74, v75, v74
  44a8: v_lshlrev_b32_e32 v75, 2, v42
  44ac: s_cmp_gt_i32 s1, 0
  44b0: v_and_b32_e32 v75, 12, v75
  44b4: v_cmp_ne_u32_e32 vcc_lo, 0, v75
  44b8: v_cndmask_b32_e32 v75, s3, v75, vcc_lo
  44bc: v_cmp_ne_u32_e32 vcc_lo, 0, v73
  44c0: s_cselect_b32 s3, exec_lo, 0
  44c4: v_and_or_b32 v74, v74, 3, v75
  44cc: s_and_b32 s3, vcc_lo, s3
  44d0: v_lshlrev_b32_e32 v74, 2, v74
  44d4: v_bfi_b32 v61, 60, v74, v61
  44dc: v_bfi_b32 v61, 0xffffff80, s2, v61
  44e8: s_movk_i32 s2, -128
  44ec: s_and_saveexec_b32 s34, s3
  44f0: s_cbranch_execz 0x1c3                                ; -> L_4c00
  44f4: s_nop 0
  44f8: v_mov_b32_e32 v77, -1
  44fc: v_lshl_add_u32 v73, v49, 2, s2
  4504: v_mov_b32_e32 v74, s1
  4508: v_mov_b32_e32 v75, s1
  450c: s_mov_b32 s35, exec_lo
  4510: v_mov_b32_e32 v76, v77
  4514: v_mov_b32_e32 v78, v77
  4518: s_mov_b32 s37, exec_lo
  451c: s_branch 2                                           ; -> L_4528
L_4520:
  4520: s_and_b32 exec_lo, s1, s37
  4524: s_nop 0
L_4528:
  4528: s_load_dwordx4 s[8:11], s[26:27], null
  4530: s_waitcnt lgkmcnt(0)
  4534: s_brev_b32 s9, 1
  4538: s_mov_b32 s10, -1
  453c: v_and_b32_e32 v83, 6, v75
  4540: v_add_nc_u32_e32 v50, 1, v50
  4544: v_and_b32_e32 v84, 7, v75
  4548: s_mov_b32 s2, exec_lo
  454c: v_cmp_eq_u32_e32 vcc_lo, 4, v83
  4550: s_mov_b32 s8, s11
  4554: s_mov_b32 s11, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  455c: image_bvh_intersect_ray v[79:82], [v75,v54,v67,v69,v70,v64,v65,v66,v68,v71,v72], s[8:11]
  4570: v_cmpx_ne_u32_e32 4, v83
  4574: s_nop 0
  4578: v_lshrrev_b32_e32 v85, 3, v75
  457c: v_mov_b32_e32 v86, 0
  4580: v_mov_b32_e32 v62, v75
  4584: v_lshlrev_b64 v[85:86], 6, v[85:86]
  458c: v_add_co_u32 v60, s1, v85, s28
  4594: v_add_co_ci_u32_e64 v86, s1, s29, v86, s1
  459c: v_or_b32_e32 v85, 48, v60
  45a0: global_load_dword v60, v[85:86], off
  45a8: s_mov_b32 exec_lo, s2
  45ac: v_min3_u32 v83, v78, v76, v77
  45b4: s_mov_b32 s1, exec_lo
  45b8: v_cmpx_ne_u32_e32 -1, v83
  45bc: s_cbranch_execz 38                                   ; -> L_4658
  45c0: v_med3_u32 v85, v78, v76, v77
  45c8: s_mov_b32 s2, exec_lo
  45cc: v_cmpx_ne_u32_e32 -1, v85
  45d0: s_cbranch_execz 23                                   ; -> L_4630
  45d4: s_nop 0
  45d8: v_max3_u32 v76, v78, v76, v77
  45e0: s_mov_b32 s3, exec_lo
  45e4: v_cmpx_ne_u32_e32 -1, v76
  45e8: v_add_nc_u32_e32 v73, 0x80, v73
  45f0: v_bfe_u32 v76, v76, 0, 29
  45f8: v_and_b32_e32 v77, 0x3fc, v73
  4600: ds_write_b32 v77, v76 offset:1024
  4608: s_mov_b32 exec_lo, s3
  460c: v_add_nc_u32_e32 v73, 0x80, v73
  4614: v_bfe_u32 v76, v85, 0, 29
  461c: v_and_b32_e32 v77, 0x3fc, v73
  4624: ds_write_b32 v77, v76 offset:1024
  462c: s_nop 0
L_4630:
  4630: s_mov_b32 exec_lo, s2
  4634: v_add_nc_u32_e32 v73, 0x80, v73
  463c: v_bfe_u32 v76, v83, 0, 29
  4644: v_and_b32_e32 v77, 0x3fc, v73
  464c: ds_write_b32 v77, v76 offset:1024
  4654: s_nop 0
L_4658:
  4658: s_mov_b32 exec_lo, s1
  465c: s_and_saveexec_b32 s38, vcc_lo
  4660: s_cbranch_execz 65                                   ; -> L_4768
  4664: s_nop 0
  4668: s_waitcnt vmcnt(0)
  466c: v_and_or_b32 v76, v80, 4, 1
  4674: v_and_or_b32 v77, v81, 4, 2
  467c: v_lshlrev_b32_e32 v78, 29, v82
  4680: v_lshlrev_b32_e32 v83, 29, v79
  4684: s_mov_b32 s2, exec_lo
  4688: v_lshl_or_b32 v80, v76, 29, v80
  4690: v_lshl_or_b32 v77, v77, 29, v81
  4698: v_or3_b32 v78, v82, v78, 0x60000000                  ; 0x60000000=f16(0,512)
  46a4: v_and_or_b32 v81, v83, 0x80000000, v79               ; 0x80000000=-0f
  46b0: v_min3_u32 v82, v80, v77, v78
  46b8: v_med3_u32 v76, v80, v77, v78
  46c0: v_max3_u32 v77, v80, v77, v78
  46c8: v_min_u32_e32 v79, v81, v82
  46cc: v_max_u32_e32 v78, v81, v82
  46d0: v_cmpx_ne_u32_e32 v74, v75
  46d4: s_cbranch_execz 28                                   ; -> L_4748
  46d8: v_med3_u32 v81, v78, v76, v77
  46e0: v_min3_u32 v80, v78, v76, v77
  46e8: v_max3_u32 v77, v78, v76, v77
  46f0: v_bfe_i32 v76, v79, 0, 29
  46f8: v_bfe_i32 v83, v81, 0, 29
  4700: v_bfe_i32 v82, v80, 0, 29
  4708: v_cmp_eq_u32_e64 s1, v83, v74
  4710: v_cmp_eq_u32_e32 vcc_lo, v82, v74
  4714: v_cndmask_b32_e64 v78, -1, v77, s1
  471c: v_cmp_eq_u32_e64 s1, v76, v74
  4724: v_cndmask_b32_e32 v74, v78, v81, vcc_lo
  4728: s_or_b32 vcc_lo, s1, vcc_lo
  472c: v_cndmask_b32_e64 v76, -1, v81, s1
  4734: v_cndmask_b32_e32 v78, -1, v77, vcc_lo
  4738: v_mov_b32_e32 v77, -1
  473c: v_cndmask_b32_e64 v79, v74, v80, s1
  4744: s_nop 0
L_4748:
  4748: s_mov_b32 exec_lo, s2
  474c: v_bfe_i32 v80, v79, 0, 29
  4754: v_cmp_gt_i32_e32 vcc_lo, -1, v79
  4758: v_mov_b32_e32 v83, 3
  475c: v_cndmask_b32_e32 v74, v75, v80, vcc_lo
  4760: v_mov_b32_e32 v75, v80
  4764: s_nop 0
L_4768:
  4768: s_andn2_b32 exec_lo, s38, exec_lo
  476c: s_cbranch_execz 0xe2                                 ; -> L_4af8
  4770: v_mov_b32_e32 v76, -1
  4774: v_mov_b32_e32 v83, 3
  4778: s_mov_b32 s39, exec_lo
  477c: v_cmpx_ne_u32_e32 7, v84
  4780: s_cbranch_execz 0xd7                                 ; -> L_4ae0
  4784: s_nop 0
  4788: v_bfe_u32 v76, v61, 4, 2
  4790: v_cmp_eq_u32_e64 s1, 0, v84
  4798: s_waitcnt vmcnt(0)
  479c: v_lshrrev_b32_e32 v78, 7, v60
  47a0: v_mov_b32_e32 v83, 3
  47a4: v_and_or_b32 v76, v60, 1, v76
  47ac: v_cndmask_b32_e64 v77, 0, 1, s1
  47b4: v_cmp_eq_u32_e32 vcc_lo, 1, v76
  47b8: v_cndmask_b32_e64 v76, 0x80, 64, vcc_lo
  47c4: v_and_b32_e32 v76, v76, v42
  47c8: v_cmp_eq_u32_e64 s1, 0, v76
  47d0: v_and_b32_e32 v76, v78, v77
  47d4: v_cndmask_b32_e64 v77, 0, 1, s1
  47dc: v_and_b32_e32 v76, v76, v77
  47e0: v_cmp_ne_u32_e64 s2, 0, v76
  47e8: v_cndmask_b32_e64 v76, -1, 1, s2
  47f0: v_or_b32_e32 v76, v76, v75
  47f4: s_and_saveexec_b32 s53, s1
  47f8: s_cbranch_execz 0xb9                                 ; -> L_4ae0
  47fc: s_nop 0
  4800: v_rcp_f32_e32 v77, v80
  4804: v_bfe_i32 v75, v61, 2, 2
  480c: v_mov_b32_e32 v83, 3
  4810: v_mul_i32_i24_sdwa v78, sext(v80), v75 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  4818: v_mul_legacy_f32_e32 v75, v77, v79
  481c: v_cmp_lt_i32_e64 s1, -1, v78
  4824: v_cmp_ge_f32_e64 s2, v75, v47
  482c: v_cmp_lt_f32_e64 s3, v75, v54
  4834: s_and_b32 s1, s2, s1
  4838: s_and_b32 s1, s3, s1
  483c: s_and_saveexec_b32 s1, s1
  4840: s_cbranch_execz 0xa7                                 ; -> L_4ae0
  4844: s_nop 0
  4848: v_mul_legacy_f32_e32 v78, v77, v82
  484c: v_mov_b32_e32 v79, v62
  4850: v_mov_b32_e32 v80, s57
  4854: v_mov_b32_e32 v83, 0
  4858: v_mul_legacy_f32_e32 v77, v77, v81
  485c: s_xor_b32 s2, vcc_lo, -1
  4860: s_and_saveexec_b32 s2, s2
  4864: s_cbranch_execz 0x98                                 ; -> L_4ac8
  4868: s_and_b32 s14, s16, 0xffffff00
  4870: s_and_b32 s3, s17, 0xff
  4878: s_add_u32 s13, s24, s14
  487c: s_addc_u32 s12, s25, s3
  4880: s_or_b32 s8, s13, 52
  4884: v_mov_b32_e32 v81, s12
  4888: v_mov_b32_e32 v80, s8
  488c: v_cmp_ne_u32_e32 vcc_lo, 0, v62
  4890: s_cmp_lg_u32 s57, 0
  4894: v_mov_b32_e32 v79, 0
  4898: s_cselect_b32 s3, exec_lo, 0
  489c: global_load_dword v80, v[80:81], off
  48a4: s_and_b32 s3, s3, vcc_lo
  48a8: s_waitcnt vmcnt(0)
  48ac: v_and_b32_e32 v83, 0x3fff, v80
  48b4: s_and_saveexec_b32 s3, s3
  48b8: s_cbranch_execz 23                                   ; -> L_4918
  48bc: s_nop 0
  48c0: s_or_b32 s8, s13, 60
  48c4: v_mov_b32_e32 v80, s12
  48c8: v_mov_b32_e32 v79, s8
  48cc: v_lshrrev_b32_e32 v81, 3, v62
  48d0: v_mov_b32_e32 v82, 0
  48d4: global_load_dword v79, v[79:80], off
  48dc: v_mov_b32_e32 v80, 0
  48e0: v_lshlrev_b64 v[81:82], 6, v[81:82]
  48e8: s_waitcnt vmcnt(0)
  48ec: v_lshlrev_b64 v[79:80], 8, v[79:80]
  48f4: v_add_co_u32 v79, vcc_lo, v79, v81
  48fc: v_add_co_ci_u32_e32 v80, vcc_lo, v80, v82, vcc_lo
  4900: v_or_b32_e32 v79, 48, v79
  4904: global_load_dword v79, v[79:80], off
  490c: s_waitcnt vmcnt(0)
  4910: v_lshrrev_b32_e32 v79, 8, v79
  4914: s_nop 0
L_4918:
  4918: s_mov_b32 exec_lo, s3
  491c: s_load_dwordx4 s[8:11], s[4:5], 0x100
  4924: v_add_nc_u32_e32 v79, v83, v79
  4928: s_mov_b32 s3, exec_lo
  492c: s_waitcnt lgkmcnt(0)
  4930: buffer_load_dword v80, v79, s[8:11], 0 idxen offset:4
  4938: s_waitcnt vmcnt(0)
  493c: v_and_b32_e32 v80, 32, v80
  4940: v_cmpx_eq_u32_e32 0, v80
  4944: s_cbranch_execz 12                                   ; -> L_4978
  4948: s_load_dwordx4 s[8:11], s[4:5], 0x100
  4950: s_waitcnt lgkmcnt(0)
  4954: s_nop 0
  4958: buffer_load_dword v79, v79, s[8:11], 0 idxen
  4960: s_waitcnt vmcnt(0)
  4964: v_and_b32_e32 v79, 7, v79
  4968: v_cmp_eq_u32_e32 vcc_lo, 3, v79
  496c: v_cndmask_b32_e64 v79, 0, -1, vcc_lo
  4974: s_nop 0
L_4978:
  4978: s_andn2_b32 exec_lo, s3, exec_lo
  497c: s_cbranch_execz 72                                   ; -> L_4aa0
  4980: s_load_dwordx4 s[8:11], s[4:5], 0x100
  4988: v_mov_b32_e32 v80, s12
  498c: v_fma_f32 v82, v75, v39, v44
  4994: v_fma_f32 v83, v75, v38, v43
  499c: s_mov_b32 s21, 0xc00000
  49a4: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  49ac: s_mov_b32 s23, 0
  49b0: s_waitcnt lgkmcnt(0)
  49b4: buffer_load_dword v81, v79, s[8:11], 0 idxen offset:84
  49bc: v_nop
  49c0: s_or_b32 s8, s13, 48
  49c4: v_mov_b32_e32 v79, s8
  49c8: global_load_dword v79, v[79:80], off
  49d0: s_waitcnt vmcnt(0)
  49d4: v_and_b32_e32 v80, 0x3ff, v79
  49dc: v_bfe_u32 v79, v79, 10, 13
  49e4: v_readfirstlane_b32 s8, v79
  49e8: s_mul_i32 s12, s8, 68
  49f0: s_add_i32 s13, s12, 48
  49f4: s_load_dwordx4 s[8:11], s[4:5], 32
  49fc: s_add_i32 s12, s12, 60
  4a00: s_waitcnt lgkmcnt(0)
  4a04: s_buffer_load_dword s20, s[8:11], s13
  4a0c: s_buffer_load_dword s8, s[8:11], s12
  4a14: s_waitcnt lgkmcnt(0)
  4a18: s_lshr_b32 s8, s8, 16
  4a1c: v_add_nc_u32_e32 v79, s8, v80
  4a20: v_readfirstlane_b32 s8, v79
  4a24: v_fma_f32 v79, v75, v40, v45
  4a2c: s_lshl_b32 s12, s8, 5
  4a30: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  4a38: s_waitcnt lgkmcnt(0)
  4a3c: s_buffer_load_dwordx8 s[8:15], s[8:11], s12
  4a44: s_waitcnt lgkmcnt(0)
  4a48: v_fma_f32 v80, s10, v79, s11
  4a50: v_fma_f32 v79, s14, v79, s15
  4a58: v_fmac_f32_e32 v80, s9, v82
  4a5c: v_fmac_f32_e32 v79, s13, v82
  4a60: v_fmac_f32_e32 v80, s8, v83
  4a64: s_lshl_b32 s8, s20, 5
  4a68: v_fmac_f32_e32 v79, s12, v83
  4a6c: s_load_dwordx8 s[8:15], s[6:7], s8
  4a74: s_movk_i32 s20, 0x92
  4a78: s_waitcnt lgkmcnt(0)
  4a7c: image_sample_lz v79, [v80,v79], s[8:15], s[20:23] dmask:0x3 dim:SQ_RSRC_IMG_2D d16
  4a88: s_waitcnt vmcnt(0)
  4a8c: v_cvt_f32_f16_sdwa v79, v79 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  4a94: v_cmp_ge_f32_e32 vcc_lo, v79, v81
  4a98: v_cndmask_b32_e64 v79, 0, -1, vcc_lo
L_4aa0:
  4aa0: s_mov_b32 exec_lo, s3
  4aa4: v_cmp_eq_u32_e32 vcc_lo, -1, v79
  4aa8: v_cndmask_b32_e32 v78, v46, v78, vcc_lo
  4aac: v_cndmask_b32_e32 v77, v48, v77, vcc_lo
  4ab0: v_cndmask_b32_e64 v83, 3, 0, vcc_lo
  4ab8: v_cndmask_b32_e64 v80, v52, s57, vcc_lo
  4ac0: v_cndmask_b32_e32 v79, v51, v62, vcc_lo
  4ac4: v_cndmask_b32_e32 v75, v54, v75, vcc_lo
L_4ac8:
  4ac8: s_mov_b32 exec_lo, s2
  4acc: v_mov_b32_e32 v46, v78
  4ad0: v_mov_b32_e32 v48, v77
  4ad4: v_mov_b32_e32 v52, v80
  4ad8: v_mov_b32_e32 v51, v79
  4adc: v_mov_b32_e32 v54, v75
L_4ae0:
  4ae0: s_mov_b32 exec_lo, s39
  4ae4: v_mov_b32_e32 v75, v76
  4ae8: v_mov_b32_e32 v78, -1
  4aec: v_mov_b32_e32 v77, -1
  4af0: v_mov_b32_e32 v76, -1
  4af4: s_nop 0
L_4af8:
  4af8: s_mov_b32 exec_lo, s38
  4afc: v_cmp_gt_i32_e32 vcc_lo, 1, v75
  4b00: v_cmp_lt_i32_e64 s1, -1, v73
  4b08: s_and_b32 s1, vcc_lo, s1
  4b0c: s_and_saveexec_b32 s1, s1
  4b10: s_cbranch_execz 47                                   ; -> L_4bd0
  4b14: s_nop 0
  4b18: v_and_b32_e32 v75, 0x3fc, v73
  4b20: s_waitcnt vmcnt(0)
  4b24: v_mov_b32_e32 v79, -1
  4b28: s_mov_b32 s2, exec_lo
  4b2c: ds_wrxchg_rtn_b32 v75, v75, v79 offset:1024
  4b34: s_waitcnt lgkmcnt(0)
  4b38: v_cmpx_lt_i32_e32 0, v75
  4b3c: s_nop 0
  4b40: v_bfe_i32 v79, v75, 2, 1
  4b48: v_add_nc_u32_e32 v73, 0xffffff80, v73
  4b50: v_bfi_b32 v74, v79, v75, v74
  4b58: s_andn2_b32 exec_lo, s2, exec_lo
  4b5c: s_cbranch_execz 28                                   ; -> L_4bd0
  4b60: s_mov_b32 s3, exec_lo
  4b64: v_cmpx_eq_u32_e32 0, v63
  4b68: s_cbranch_execz 15                                   ; -> L_4ba8
  4b6c: s_nop 0
  4b70: v_mov_b32_e32 v80, s31
  4b74: v_mov_b32_e32 v82, s33
  4b78: v_mov_b32_e32 v79, s30
  4b7c: v_mov_b32_e32 v81, s32
  4b80: global_load_dword v63, v[79:80], off
  4b88: global_load_dword v75, v[81:82], off
  4b90: s_waitcnt vmcnt(1)
  4b94: v_lshrrev_b32_e32 v63, 6, v63
  4b98: s_waitcnt vmcnt(0)
  4b9c: v_lshrrev_b32_e32 v75, 2, v75
  4ba0: v_sub_nc_u32_e32 v63, v63, v75
  4ba4: s_nop 0
L_4ba8:
  4ba8: s_mov_b32 exec_lo, s3
  4bac: v_lshrrev_b32_e32 v75, 3, v74
  4bb0: v_sub_nc_u32_e32 v75, v75, v63
  4bb4: v_lshlrev_b32_e32 v75, 2, v75
  4bb8: v_add_co_u32 v79, s3, v75, s28
  4bc0: v_add_co_ci_u32_e64 v80, s3, 0, s29, s3
  4bc8: global_load_dword v75, v[79:80], off
L_4bd0:
  4bd0: s_mov_b32 exec_lo, s1
  4bd4: v_cmp_gt_u32_e32 vcc_lo, 0xffff, v50
  4bdc: s_waitcnt vmcnt(0)
  4be0: v_cndmask_b32_e32 v79, 0, v83, vcc_lo
  4be4: v_cmp_gt_i32_e32 vcc_lo, 1, v75
  4be8: v_cmp_ne_u32_e64 s1, 3, v79
  4bf0: s_or_b32 s1, vcc_lo, s1
  4bf4: s_and_saveexec_b32 s1, s1
  4bf8: s_andn2_b32 s37, s37, exec_lo
  4bfc: s_cbranch_scc1 -440                                  ; -> L_4520
L_4c00:
  4c00: s_mov_b32 exec_lo, s34
  4c04: v_mov_b32_e32 v63, s18
  4c08: s_and_b32 s1, s84, exec_lo
  4c0c: v_cmp_eq_u32_e32 vcc_lo, 0, v79
  4c10: s_ff1_i32_b32 s1, s1
  4c14: s_and_b32 s2, s84, exec_lo
  4c18: v_readlane_b32 s1, v63, s1
  4c20: s_and_b32 s2, vcc_lo, s2
  4c24: v_mov_b32_e32 v63, s1
  4c28: s_not_b32 s1, s2
  4c2c: s_and_b32 s55, s55, s1
L_4c30:
  4c30: v_readfirstlane_b32 s2, v63
  4c34: s_mov_b32 s13, 0
  4c38: s_cmp_eq_u32 s13, 0
  4c3c: s_cbranch_scc0 20                                    ; -> L_4c90
L_4c40:
  4c40: v_mov_b32_e32 v63, s56
  4c44: s_nop 0
L_4c48:
  4c48: v_cmp_gt_i32_e32 vcc_lo, 1, v63
  4c4c: s_cbranch_vccnz 12                                   ; -> L_4c80
  4c50: v_add_nc_u32_e32 v63, -2, v63
  4c54: v_lshlrev_b32_e32 v64, 2, v63
  4c58: ds_read2_b32 v[65:66], v64 offset1:1
  4c60: s_waitcnt lgkmcnt(0)
  4c64: v_and_b32_e32 v64, s55, v66
  4c68: v_cmp_ne_u32_e32 vcc_lo, 0, v64
  4c6c: s_cbranch_vccz -10                                   ; -> L_4c48
  4c70: v_readfirstlane_b32 s57, v65
  4c74: v_readfirstlane_b32 s56, v63
  4c78: v_readfirstlane_b32 s13, v64
  4c7c: s_branch 4                                           ; -> L_4c90
L_4c80:
  4c80: v_readfirstlane_b32 s56, v63
  4c84: s_mov_b32 s57, -1
  4c88: s_mov_b32 s13, 0
  4c8c: s_nop 0
L_4c90:
  4c90: s_cmp_lt_i32 s57, 1
  4c94: s_cbranch_scc0 -954                                  ; -> L_3db0
  4c98: s_branch 3                                           ; -> L_4ca8
L_4c9c:
  4c9c: v_mov_b32_e32 v52, v50
  4ca0: v_mov_b32_e32 v51, v50
  4ca4: s_nop 0
L_4ca8:
  4ca8: v_mov_b32_e32 v56, s19
  4cac: v_mov_b32_e32 v55, s18
L_4cb0:
  4cb0: s_mov_b32 exec_lo, s36
  4cb4: v_and_b32_e32 v38, 4, v51
  4cb8: v_mov_b32_e32 v40, 0
  4cbc: v_cmp_lt_u32_e64 s1, 0xfffe, v50
  4cc8: v_mov_b32_e32 v45, 0
  4ccc: v_cmp_gt_u32_e32 vcc_lo, 4, v38
  4cd0: v_mov_b32_e32 v39, v40
  4cd4: v_cndmask_b32_e64 v38, 2, 1, vcc_lo
  4cdc: v_cmp_ne_u32_e32 vcc_lo, 0, v51
  4ce0: v_cndmask_b32_e32 v38, 0, v38, vcc_lo
  4ce4: v_cmp_ne_u32_e32 vcc_lo, 0, v38
  4ce8: v_mov_b32_e32 v38, 0
  4cec: s_or_b32 s1, s1, vcc_lo
  4cf0: s_and_saveexec_b32 s2, s1
  4cf4: s_cbranch_execz 78                                   ; -> L_4e30
  4cf8: v_lshrrev_b32_e32 v37, 3, v52
  4cfc: v_mov_b32_e32 v38, 0
  4d00: v_lshlrev_b64 v[39:40], 8, v[55:56]
  4d08: v_cmp_ne_u32_e64 s1, 0, v51
  4d10: v_lshlrev_b64 v[37:38], 6, v[37:38]
  4d18: v_and_b32_e32 v40, 0xff, v40
  4d20: v_add_co_u32 v37, vcc_lo, v37, v39
  4d28: v_add_co_ci_u32_e32 v39, vcc_lo, v38, v40, vcc_lo
  4d2c: v_cmp_ne_u32_e32 vcc_lo, 0, v52
  4d30: v_mov_b32_e32 v40, 0
  4d34: v_or_b32_e32 v38, 52, v37
  4d38: s_and_b32 s1, vcc_lo, s1
  4d3c: global_load_dword v38, v[38:39], off
  4d44: s_waitcnt vmcnt(0)
  4d48: v_and_b32_e32 v38, 0x3fff, v38
  4d50: s_and_saveexec_b32 s3, s1
  4d54: s_cbranch_execz 20                                   ; -> L_4da8
  4d58: v_or_b32_e32 v42, 60, v37
  4d5c: v_mov_b32_e32 v43, v39
  4d60: v_lshrrev_b32_e32 v44, 3, v51
  4d64: v_mov_b32_e32 v45, 0
  4d68: global_load_dword v42, v[42:43], off
  4d70: v_mov_b32_e32 v43, 0
  4d74: v_lshlrev_b64 v[44:45], 6, v[44:45]
  4d7c: s_waitcnt vmcnt(0)
  4d80: v_lshlrev_b64 v[42:43], 8, v[42:43]
  4d88: v_add_co_u32 v40, vcc_lo, v42, v44
  4d90: v_add_co_ci_u32_e32 v43, vcc_lo, v43, v45, vcc_lo
  4d94: v_or_b32_e32 v42, 48, v40
  4d98: global_load_dword v40, v[42:43], off
  4da0: s_waitcnt vmcnt(0)
  4da4: v_lshrrev_b32_e32 v40, 8, v40
L_4da8:
  4da8: s_mov_b32 exec_lo, s3
  4dac: v_add_nc_u32_e32 v53, v40, v38
  4db0: v_mov_b32_e32 v45, -1
  4db4: s_and_saveexec_b32 s1, s1
  4db8: s_cbranch_execz 24                                   ; -> L_4e1c
  4dbc: v_or_b32_e32 v38, 60, v37
  4dc0: v_and_b32_e32 v42, 7, v51
  4dc4: v_mov_b32_e32 v40, 0
  4dc8: global_load_dword v37, v[38:39], off
  4dd0: v_lshrrev_b32_e32 v39, 3, v51
  4dd4: v_lshl_add_u32 v43, v42, 2, 52
  4ddc: v_cmp_gt_u32_e32 vcc_lo, 2, v42
  4de0: v_mov_b32_e32 v38, 0
  4de4: v_lshlrev_b64 v[39:40], 6, v[39:40]
  4dec: v_cndmask_b32_e32 v42, 52, v43, vcc_lo
  4df0: v_add_co_u32 v39, vcc_lo, v42, v39
  4df8: v_add_co_ci_u32_e32 v40, vcc_lo, 0, v40, vcc_lo
  4dfc: s_waitcnt vmcnt(0)
  4e00: v_lshlrev_b64 v[37:38], 8, v[37:38]
  4e08: v_add_co_u32 v37, vcc_lo, v39, v37
  4e10: v_add_co_ci_u32_e32 v38, vcc_lo, v40, v38, vcc_lo
  4e14: global_load_dword v45, v[37:38], off
L_4e1c:
  4e1c: s_mov_b32 exec_lo, s1
  4e20: v_mov_b32_e32 v39, v46
  4e24: v_mov_b32_e32 v40, v48
  4e28: v_mov_b32_e32 v37, v54
  4e2c: v_mov_b32_e32 v38, -1
L_4e30:
  4e30: s_mov_b32 exec_lo, s2
  4e34: v_mov_b32_e32 v42, 1.0
  4e38: v_mov_b32_e32 v55, 0
  4e3c: v_mov_b32_e32 v56, 0
  4e40: s_mov_b32 s1, exec_lo
  4e44: v_cmpx_eq_u32_e32 -1, v38
  4e48: s_cbranch_execz 0x1f9                                ; -> L_5630
  4e4c: s_load_dwordx4 s[12:15], s[4:5], 0x100
  4e54: s_load_dwordx4 s[8:11], s[4:5], 0x140
  4e5c: v_mov_b32_e32 v42, 0
  4e60: s_mov_b32 s2, exec_lo
  4e64: s_waitcnt lgkmcnt(0)
  4e68: buffer_load_dword v43, v53, s[12:15], 0 idxen offset:8
  4e70: buffer_load_dword v38, v53, s[12:15], 0 idxen
  4e78: s_buffer_load_dword s3, s[8:11], 0x710
  4e80: s_waitcnt vmcnt(1), lgkmcnt(0)
  4e84: v_cmpx_eq_u32_e32 s3, v43
  4e88: s_cbranch_execz 0x1e0                                ; -> L_560c
  4e8c: s_load_dwordx4 s[8:11], s[4:5], 0x100
  4e94: s_mov_b32 s3, exec_lo
  4e98: s_waitcnt lgkmcnt(0)
  4e9c: buffer_load_dword v42, v53, s[8:11], 0 idxen offset:4
  4ea4: s_waitcnt vmcnt(0)
  4ea8: v_and_b32_e32 v43, 8, v42
  4eac: v_mov_b32_e32 v42, 1.0
  4eb0: v_cmpx_eq_u32_e32 0, v43
  4eb4: s_cbranch_execz 0x1d5                                ; -> L_560c
  4eb8: s_load_dwordx4 s[8:11], s[4:5], 0x100
  4ec0: s_mov_b32 s12, exec_lo
  4ec4: s_waitcnt lgkmcnt(0)
  4ec8: buffer_load_dword v43, v53, s[8:11], 0 idxen offset:20
  4ed0: s_waitcnt vmcnt(0)
  4ed4: v_cmpx_eq_u32_e32 0, v43
  4ed8: s_cbranch_execz 45                                   ; -> L_4f90
  4edc: s_load_dwordx4 s[8:11], s[4:5], 0x100
  4ee4: s_waitcnt lgkmcnt(0)
  4ee8: s_nop 0
  4eec: buffer_load_dword v39, v53, s[8:11], 0 idxen offset:88
  4ef4: s_waitcnt vmcnt(0)
  4ef8: v_lshrrev_b32_e32 v40, 27, v39
  4efc: v_and_b32_e32 v44, 0x1fe, v39
  4f04: v_lshrrev_b32_e32 v42, 9, v39
  4f08: v_lshrrev_b32_e32 v43, 18, v39
  4f0c: v_and_b32_e32 v39, 1, v39
  4f10: v_subrev_nc_u32_e32 v40, 24, v40
  4f14: v_cvt_f32_u32_e32 v44, v44
  4f18: v_and_b32_e32 v45, 0x1fe, v42
  4f20: v_and_b32_e32 v42, 1, v42
  4f24: v_cmp_eq_u32_e32 vcc_lo, 1, v39
  4f28: v_cvt_f32_i32_e32 v40, v40
  4f2c: v_and_b32_e32 v46, 0x1fe, v43
  4f34: v_and_b32_e32 v43, 1, v43
  4f38: v_cvt_f32_u32_e32 v45, v45
  4f3c: v_cndmask_b32_e64 v39, 1.0, -1.0, vcc_lo
  4f44: v_cmp_eq_u32_e32 vcc_lo, 1, v42
  4f48: v_exp_f32_e32 v40, v40
  4f4c: v_mul_legacy_f32_e32 v39, v39, v44
  4f50: v_cndmask_b32_e64 v42, 1.0, -1.0, vcc_lo
  4f58: v_cmp_eq_u32_e32 vcc_lo, 1, v43
  4f5c: v_cvt_f32_u32_e32 v44, v46
  4f60: v_mul_legacy_f32_e32 v42, v42, v45
  4f64: v_cndmask_b32_e64 v43, 1.0, -1.0, vcc_lo
  4f6c: v_mul_legacy_f32_e32 v39, v39, v40
  4f70: v_mul_legacy_f32_e32 v42, v42, v40
  4f74: v_mul_legacy_f32_e32 v43, v43, v44
  4f78: v_mul_legacy_f32_e32 v39, v39, v39
  4f7c: v_mul_legacy_f32_e32 v40, v43, v40
  4f80: v_fmac_f32_e32 v39, v42, v42
  4f84: v_fmac_f32_e32 v39, v40, v40
  4f88: v_sqrt_f32_e64 v42, v39 clamp
L_4f90:
  4f90: s_andn2_b32 exec_lo, s12, exec_lo
  4f94: s_cbranch_execz 0x19d                                ; -> L_560c
  4f98: s_load_dwordx4 s[8:11], s[4:5], 0x100
  4fa0: v_sub_f32_e32 v42, 1.0, v40
  4fa4: s_mov_b32 s13, exec_lo
  4fa8: v_sub_f32_e32 v42, v42, v39
  4fac: s_waitcnt lgkmcnt(0)
  4fb0: buffer_load_dword v44, v53, s[8:11], 0 idxen offset:12
  4fb8: buffer_load_dword v46, v53, s[8:11], 0 idxen offset:24
  4fc0: s_waitcnt vmcnt(1)
  4fc4: v_lshlrev_b32_e32 v44, 5, v44
  4fc8: s_waitcnt vmcnt(0)
  4fcc: v_cmpx_gt_i32_e32 0, v46
  4fd0: s_cbranch_execz 1                                    ; -> L_4fd8
  4fd4: s_branch 56                                          ; -> L_50b8
L_4fd8:
  4fd8: s_andn2_b32 exec_lo, s13, exec_lo
  4fdc: s_cbranch_execz 0xd4                                 ; -> L_5330
  4fe0: v_and_b32_e32 v46, 0x7fffffff, v46
  4fe8: v_lshl_add_u32 v45, v45, 1, v45
  4ff0: s_mov_b32 s14, exec_lo
  4ff4: s_mov_b32 s15, exec_lo
  4ff8: v_add_nc_u32_e32 v46, v46, v45
  4ffc: s_nop 0
L_5000:
  5000: v_readfirstlane_b32 s8, v44
  5004: v_cmpx_eq_u32_e32 s8, v44
  5008: s_load_dwordx4 s[8:11], s[6:7], s8
  5010: s_waitcnt lgkmcnt(0)
  5014: s_nop 0
  5018: s_nop 0
  501c: s_nop 0
  5020: buffer_load_format_x v45, v46, s[8:11], 0 idxen
  5028: s_andn2_wrexec_b32 s15, s15
  502c: s_cbranch_execnz -12                                 ; -> L_5000
  5030: s_mov_b32 exec_lo, s14
  5034: v_add_nc_u32_e32 v48, 1, v46
  5038: s_mov_b32 s14, exec_lo
  503c: s_mov_b32 s15, exec_lo
L_5040:
  5040: v_readfirstlane_b32 s8, v44
  5044: v_cmpx_eq_u32_e32 s8, v44
  5048: s_load_dwordx4 s[8:11], s[6:7], s8
  5050: s_waitcnt lgkmcnt(0)
  5054: s_nop 0
  5058: s_nop 0
  505c: s_nop 0
  5060: buffer_load_format_x v47, v48, s[8:11], 0 idxen
  5068: s_andn2_wrexec_b32 s15, s15
  506c: s_cbranch_execnz -12                                 ; -> L_5040
  5070: s_mov_b32 exec_lo, s14
  5074: v_add_nc_u32_e32 v48, 2, v46
  5078: s_mov_b32 s14, exec_lo
  507c: s_mov_b32 s15, exec_lo
L_5080:
  5080: v_readfirstlane_b32 s8, v44
  5084: v_cmpx_eq_u32_e32 s8, v44
  5088: s_load_dwordx4 s[8:11], s[6:7], s8
  5090: s_waitcnt lgkmcnt(0)
  5094: s_nop 0
  5098: s_nop 0
  509c: s_nop 0
  50a0: buffer_load_format_x v46, v48, s[8:11], 0 idxen
  50a8: s_andn2_wrexec_b32 s15, s15
  50ac: s_cbranch_execnz -12                                 ; -> L_5080
  50b0: s_mov_b32 exec_lo, s14
  50b4: s_branch 0x9e                                        ; -> L_5330
L_50b8:
  50b8: s_mov_b32 s14, exec_lo
  50bc: s_mov_b32 s15, exec_lo
L_50c0:
  50c0: v_readfirstlane_b32 s8, v44
  50c4: v_cmpx_eq_u32_e32 s8, v44
  50c8: s_load_dwordx4 s[8:11], s[6:7], s8
  50d0: s_waitcnt lgkmcnt(0)
  50d4: s_nop 0
  50d8: s_nop 0
  50dc: s_nop 0
  50e0: buffer_load_dwordx2 v[46:47], off, s[8:11], 0
  50e8: s_andn2_wrexec_b32 s15, s15
  50ec: s_cbranch_execnz -12                                 ; -> L_50c0
  50f0: s_mov_b32 exec_lo, s14
  50f4: s_waitcnt vmcnt(0)
  50f8: v_lshlrev_b32_e32 v46, 4, v46
  50fc: s_mov_b32 s14, exec_lo
  5100: s_mov_b32 s15, exec_lo
  5104: v_and_or_b32 v48, v46, 0x1ffff0, 12
  5110: v_lshl_add_u32 v45, v45, 2, v48
L_5118:
  5118: v_readfirstlane_b32 s8, v44
  511c: v_cmpx_eq_u32_e32 s8, v44
  5120: s_load_dwordx4 s[8:11], s[6:7], s8
  5128: s_waitcnt lgkmcnt(0)
  512c: s_nop 0
  5130: s_nop 0
  5134: s_nop 0
  5138: buffer_load_dword v46, v45, s[8:11], 0 offen
  5140: s_andn2_wrexec_b32 s15, s15
  5144: s_cbranch_execnz -12                                 ; -> L_5118
  5148: s_mov_b32 exec_lo, s14
  514c: s_waitcnt vmcnt(0)
  5150: v_lshrrev_b32_e32 v45, 17, v46
  5154: s_mov_b32 s14, exec_lo
  5158: s_mov_b32 s15, exec_lo
  515c: v_and_b32_e32 v45, 0x7ff0, v45
  5164: s_nop 0
L_5168:
  5168: v_readfirstlane_b32 s8, v44
  516c: v_cmpx_eq_u32_e32 s8, v44
  5170: s_load_dwordx4 s[8:11], s[6:7], s8
  5178: s_waitcnt lgkmcnt(0)
  517c: s_nop 0
  5180: s_nop 0
  5184: s_nop 0
  5188: buffer_load_dwordx2 v[49:50], v45, s[8:11], 0 offen offset:12
  5190: s_andn2_wrexec_b32 s15, s15
  5194: s_cbranch_execnz -12                                 ; -> L_5168
  5198: s_mov_b32 exec_lo, s14
  519c: s_waitcnt vmcnt(0)
  51a0: v_and_b32_e32 v45, 0xffff, v50
  51a8: v_lshlrev_b32_e32 v49, 2, v49
  51ac: v_lshlrev_b32_e32 v47, 2, v47
  51b0: s_mov_b32 s14, exec_lo
  51b4: s_mov_b32 s15, exec_lo
  51b8: v_and_or_b32 v45, v49, 0x10000, v45
  51c4: v_lshlrev_b32_e32 v49, 1, v46
  51c8: v_lshlrev_b32_e32 v45, 1, v45
  51cc: v_add3_u32 v47, v48, v47, v45
  51d4: v_and_b32_e32 v45, 0xfe, v49
  51dc: v_add_nc_u32_e32 v45, v47, v45
  51e0: v_and_b32_e32 v48, 0x7ffffffc, v45
L_51e8:
  51e8: v_readfirstlane_b32 s8, v44
  51ec: v_cmpx_eq_u32_e32 s8, v44
  51f0: s_load_dwordx4 s[8:11], s[6:7], s8
  51f8: s_waitcnt lgkmcnt(0)
  51fc: s_nop 0
  5200: s_nop 0
  5204: s_nop 0
  5208: buffer_load_dword v49, v48, s[8:11], 0 offen
  5210: s_andn2_wrexec_b32 s15, s15
  5214: s_cbranch_execnz -12                                 ; -> L_51e8
  5218: s_mov_b32 exec_lo, s14
  521c: v_lshrrev_b32_e32 v48, 6, v46
  5220: v_lshrrev_b32_e32 v45, 1, v45
  5224: s_waitcnt vmcnt(0)
  5228: v_lshrrev_b32_e32 v50, 16, v49
  522c: v_and_b32_e32 v49, 0xffff, v49
  5234: s_mov_b32 s14, exec_lo
  5238: v_and_b32_e32 v48, 0xfe, v48
  5240: v_and_b32_e32 v45, 1, v45
  5244: s_mov_b32 s15, exec_lo
  5248: v_add_nc_u32_e32 v48, v47, v48
  524c: v_cmp_eq_u32_e32 vcc_lo, 1, v45
  5250: v_cndmask_b32_e32 v45, v49, v50, vcc_lo
  5254: v_and_b32_e32 v49, 0x7ffffffc, v48
  525c: s_nop 0
L_5260:
  5260: v_readfirstlane_b32 s8, v44
  5264: v_cmpx_eq_u32_e32 s8, v44
  5268: s_load_dwordx4 s[8:11], s[6:7], s8
  5270: s_waitcnt lgkmcnt(0)
  5274: s_nop 0
  5278: s_nop 0
  527c: s_nop 0
  5280: buffer_load_dword v50, v49, s[8:11], 0 offen
  5288: s_andn2_wrexec_b32 s15, s15
  528c: s_cbranch_execnz -12                                 ; -> L_5260
  5290: s_mov_b32 exec_lo, s14
  5294: v_lshrrev_b32_e32 v46, 13, v46
  5298: v_lshrrev_b32_e32 v48, 1, v48
  529c: s_waitcnt vmcnt(0)
  52a0: v_lshrrev_b32_e32 v49, 16, v50
  52a4: v_and_b32_e32 v50, 0xffff, v50
  52ac: s_mov_b32 s14, exec_lo
  52b0: v_and_b32_e32 v46, 0xfe, v46
  52b8: v_and_b32_e32 v48, 1, v48
  52bc: s_mov_b32 s15, exec_lo
  52c0: v_add_nc_u32_e32 v46, v47, v46
  52c4: v_cmp_eq_u32_e32 vcc_lo, 1, v48
  52c8: v_and_b32_e32 v48, 0x7ffffffc, v46
  52d0: v_cndmask_b32_e32 v47, v50, v49, vcc_lo
  52d4: s_nop 0
L_52d8:
  52d8: v_readfirstlane_b32 s8, v44
  52dc: v_cmpx_eq_u32_e32 s8, v44
  52e0: s_load_dwordx4 s[8:11], s[6:7], s8
  52e8: s_waitcnt lgkmcnt(0)
  52ec: s_nop 0
  52f0: s_nop 0
  52f4: s_nop 0
  52f8: buffer_load_dword v49, v48, s[8:11], 0 offen
  5300: s_andn2_wrexec_b32 s15, s15
  5304: s_cbranch_execnz -12                                 ; -> L_52d8
  5308: s_mov_b32 exec_lo, s14
  530c: v_lshrrev_b32_e32 v44, 1, v46
  5310: s_waitcnt vmcnt(0)
  5314: v_lshrrev_b32_e32 v46, 16, v49
  5318: v_and_b32_e32 v48, 0xffff, v49
  5320: v_and_b32_e32 v44, 1, v44
  5324: v_cmp_eq_u32_e32 vcc_lo, 1, v44
  5328: v_cndmask_b32_e32 v46, v48, v46, vcc_lo
  532c: s_branch 0x378e                                      ; -> L_13168
L_5330:
  5330: s_mov_b32 exec_lo, s13
  5334: v_nop
  5338: s_load_dwordx4 s[8:11], s[4:5], 0x100
  5340: v_lshlrev_b32_e32 v43, 5, v43
  5344: s_mov_b32 s13, exec_lo
  5348: s_mov_b32 s14, exec_lo
  534c: s_waitcnt lgkmcnt(0)
  5350: buffer_load_dwordx2 v[48:49], v53, s[8:11], 0 idxen offset:28
  5358: s_waitcnt vmcnt(0)
  535c: v_add_nc_u32_e32 v44, v45, v48
  5360: v_mul_lo_u32 v44, v44, v49
  5368: v_add_nc_u32_e32 v44, 1, v44
  536c: s_nop 0
L_5370:
  5370: v_readfirstlane_b32 s8, v43
  5374: v_cmpx_eq_u32_e32 s8, v43
  5378: s_load_dwordx4 s[8:11], s[6:7], s8
  5380: s_waitcnt lgkmcnt(0)
  5384: s_nop 0
  5388: s_nop 0
  538c: s_nop 0
  5390: buffer_load_format_x v45, v44, s[8:11], 0 idxen
  5398: s_andn2_wrexec_b32 s14, s14
  539c: s_cbranch_execnz -12                                 ; -> L_5370
  53a0: s_mov_b32 exec_lo, s13
  53a4: s_waitcnt vmcnt(0)
  53a8: v_lshrrev_b32_e32 v44, 27, v45
  53ac: v_and_b32_e32 v52, 0x1fe, v45
  53b4: v_lshrrev_b32_e32 v50, 9, v45
  53b8: v_lshrrev_b32_e32 v51, 18, v45
  53bc: v_and_b32_e32 v45, 1, v45
  53c0: v_subrev_nc_u32_e32 v44, 24, v44
  53c4: v_add_nc_u32_e32 v47, v47, v48
  53c8: v_and_b32_e32 v53, 0x1fe, v50
  53d0: v_and_b32_e32 v50, 1, v50
  53d4: v_cmp_eq_u32_e32 vcc_lo, 1, v45
  53d8: v_cvt_f32_i32_e32 v44, v44
  53dc: v_and_b32_e32 v54, 0x1fe, v51
  53e4: v_and_b32_e32 v51, 1, v51
  53e8: v_cvt_f32_u32_e32 v52, v52
  53ec: v_cndmask_b32_e64 v45, 1.0, -1.0, vcc_lo
  53f4: v_exp_f32_e32 v44, v44
  53f8: v_cmp_eq_u32_e32 vcc_lo, 1, v50
  53fc: v_cvt_f32_u32_e32 v53, v53
  5400: v_cvt_f32_u32_e32 v54, v54
  5404: v_mul_lo_u32 v47, v47, v49
  540c: s_mov_b32 s13, exec_lo
  5410: s_mov_b32 s14, exec_lo
  5414: v_mul_legacy_f32_e32 v42, v44, v42
  5418: v_cndmask_b32_e64 v44, 1.0, -1.0, vcc_lo
  5420: v_cmp_eq_u32_e32 vcc_lo, 1, v51
  5424: v_add_nc_u32_e32 v47, 1, v47
  5428: v_mul_legacy_f32_e32 v51, v42, v52
  542c: v_mul_legacy_f32_e32 v52, v42, v53
  5430: v_cndmask_b32_e64 v50, 1.0, -1.0, vcc_lo
  5438: v_mul_legacy_f32_e32 v42, v42, v54
  543c: v_mul_legacy_f32_e32 v45, v51, v45
  5440: v_mul_legacy_f32_e32 v44, v52, v44
  5444: v_mul_legacy_f32_e32 v42, v42, v50
L_5448:
  5448: v_readfirstlane_b32 s8, v43
  544c: v_cmpx_eq_u32_e32 s8, v43
  5450: s_load_dwordx4 s[8:11], s[6:7], s8
  5458: s_waitcnt lgkmcnt(0)
  545c: s_nop 0
  5460: s_nop 0
  5464: s_nop 0
  5468: buffer_load_format_x v50, v47, s[8:11], 0 idxen
  5470: s_andn2_wrexec_b32 s14, s14
  5474: s_cbranch_execnz -12                                 ; -> L_5448
  5478: s_mov_b32 exec_lo, s13
  547c: s_waitcnt vmcnt(0)
  5480: v_lshrrev_b32_e32 v47, 27, v50
  5484: v_and_b32_e32 v53, 0x1fe, v50
  548c: v_lshrrev_b32_e32 v52, 18, v50
  5490: v_lshrrev_b32_e32 v51, 9, v50
  5494: v_and_b32_e32 v50, 1, v50
  5498: v_subrev_nc_u32_e32 v47, 24, v47
  549c: v_add_nc_u32_e32 v46, v46, v48
  54a0: v_and_b32_e32 v54, 0x1fe, v52
  54a8: v_and_b32_e32 v48, 0x1fe, v51
  54b0: v_cmp_eq_u32_e32 vcc_lo, 1, v50
  54b4: v_cvt_f32_i32_e32 v47, v47
  54b8: v_and_b32_e32 v51, 1, v51
  54bc: v_and_b32_e32 v52, 1, v52
  54c0: v_mul_lo_u32 v46, v46, v49
  54c8: v_cndmask_b32_e64 v50, 1.0, -1.0, vcc_lo
  54d0: v_exp_f32_e32 v47, v47
  54d4: v_cmp_eq_u32_e32 vcc_lo, 1, v51
  54d8: v_cvt_f32_u32_e32 v53, v53
  54dc: v_cvt_f32_u32_e32 v48, v48
  54e0: v_cvt_f32_u32_e32 v49, v54
  54e4: s_mov_b32 s13, exec_lo
  54e8: v_add_nc_u32_e32 v46, 1, v46
  54ec: s_mov_b32 s14, exec_lo
  54f0: v_mul_legacy_f32_e32 v40, v47, v40
  54f4: v_cndmask_b32_e64 v47, 1.0, -1.0, vcc_lo
  54fc: v_cmp_eq_u32_e32 vcc_lo, 1, v52
  5500: v_mul_legacy_f32_e32 v52, v40, v53
  5504: v_mul_legacy_f32_e32 v48, v40, v48
  5508: v_cndmask_b32_e64 v51, 1.0, -1.0, vcc_lo
  5510: v_mul_legacy_f32_e32 v40, v40, v49
  5514: v_fmac_f32_e32 v45, v52, v50
  5518: v_fmac_f32_e32 v44, v48, v47
  551c: v_fmac_f32_e32 v42, v40, v51
L_5520:
  5520: v_readfirstlane_b32 s8, v43
  5524: v_cmpx_eq_u32_e32 s8, v43
  5528: s_load_dwordx4 s[8:11], s[6:7], s8
  5530: s_waitcnt lgkmcnt(0)
  5534: s_nop 0
  5538: s_nop 0
  553c: s_nop 0
  5540: buffer_load_format_x v40, v46, s[8:11], 0 idxen
  5548: s_andn2_wrexec_b32 s14, s14
  554c: s_cbranch_execnz -12                                 ; -> L_5520
  5550: s_mov_b32 exec_lo, s13
  5554: s_waitcnt vmcnt(0)
  5558: v_lshrrev_b32_e32 v43, 27, v40
  555c: v_and_b32_e32 v48, 0x1fe, v40
  5564: v_lshrrev_b32_e32 v46, 9, v40
  5568: v_lshrrev_b32_e32 v47, 18, v40
  556c: v_and_b32_e32 v40, 1, v40
  5570: v_subrev_nc_u32_e32 v43, 24, v43
  5574: v_cvt_f32_u32_e32 v48, v48
  5578: v_and_b32_e32 v49, 0x1fe, v46
  5580: v_and_b32_e32 v46, 1, v46
  5584: v_cmp_eq_u32_e32 vcc_lo, 1, v40
  5588: v_cvt_f32_i32_e32 v43, v43
  558c: v_and_b32_e32 v50, 0x1fe, v47
  5594: v_cvt_f32_u32_e32 v49, v49
  5598: v_and_b32_e32 v47, 1, v47
  559c: v_cndmask_b32_e64 v40, 1.0, -1.0, vcc_lo
  55a4: v_exp_f32_e32 v43, v43
  55a8: v_cmp_eq_u32_e32 vcc_lo, 1, v46
  55ac: v_cndmask_b32_e64 v46, 1.0, -1.0, vcc_lo
  55b4: v_cmp_eq_u32_e32 vcc_lo, 1, v47
  55b8: v_mul_legacy_f32_e32 v39, v43, v39
  55bc: v_cvt_f32_u32_e32 v43, v50
  55c0: v_mul_legacy_f32_e32 v48, v39, v48
  55c4: v_mul_legacy_f32_e32 v49, v39, v49
  55c8: v_mul_legacy_f32_e32 v39, v39, v43
  55cc: v_fmac_f32_e32 v45, v48, v40
  55d0: v_cndmask_b32_e64 v40, 1.0, -1.0, vcc_lo
  55d8: v_fmac_f32_e32 v44, v49, v46
  55dc: v_mul_legacy_f32_e32 v43, 0x41a00000, v45            ; 0x41a00000=20f
  55e4: v_fmac_f32_e32 v42, v39, v40
  55e8: v_mul_legacy_f32_e32 v39, 0x41a00000, v44            ; 0x41a00000=20f
  55f0: v_mul_legacy_f32_e32 v40, v43, v43
  55f4: v_mul_legacy_f32_e32 v42, 0x41a00000, v42            ; 0x41a00000=20f
  55fc: v_fmac_f32_e32 v40, v39, v39
  5600: v_fmac_f32_e32 v40, v42, v42
  5604: v_sqrt_f32_e64 v42, v40 clamp
L_560c:
  560c: s_mov_b32 exec_lo, s2
  5610: s_waitcnt vmcnt(0)
  5614: v_and_b32_e32 v38, 23, v38
  5618: v_cmp_eq_u32_e32 vcc_lo, 3, v38
  561c: v_cndmask_b32_e64 v55, v42, 0, vcc_lo
  5624: v_cndmask_b32_e64 v56, 0, 1, vcc_lo
  562c: v_mov_b32_e32 v42, 0
L_5630:
  5630: s_mov_b32 exec_lo, s1
L_5634:
  5634: v_mul_f32_e32 v38, 0.15915494, v41
  5638: v_cmp_ne_u32_e32 vcc_lo, 0, v56
  563c: s_and_b32 s3, s84, exec_lo
  5640: s_mov_b32 s1, exec_lo
  5644: v_trunc_f32_e32 v38, v38
  5648: s_and_b32 s2, vcc_lo, exec_lo
  564c: s_and_b32 s2, s2, s3
  5650: v_fma_f32 v38, v41, 0.15915494, -v38
  5658: s_bcnt1_i32_b32 s2, s2
  565c: s_cselect_b32 s2, 1, 0
  5660: v_cmp_ne_u32_e64 s36, s2, 0
  5668: v_cos_f32_e32 v39, v38
  566c: v_sin_f32_e32 v38, v38
  5670: v_rcp_f32_e32 v39, v39
  5674: v_mul_f32_e32 v38, v38, v39
  5678: v_mul_legacy_f32_e32 v47, v38, v37
  567c: v_mov_b32_e32 v38, -1
  5680: v_max_f32_e32 v46, 0x3d4ccccd, v47                   ; 0x3d4ccccd=0.05f
  5688: v_cmpx_le_f32_e32 v55, v46
  568c: s_cbranch_execz 6                                    ; -> L_56a8
  5690: s_buffer_load_dword s2, s[44:47], 0xd4
  5698: s_waitcnt lgkmcnt(0)
  569c: s_cmp_lg_u32 s2, 0
  56a0: s_cselect_b32 s2, -1, 0
  56a4: v_mov_b32_e32 v38, s2
L_56a8:
  56a8: s_mov_b32 exec_lo, s1
  56ac: s_load_dwordx8 s[8:15], s[4:5], 0x680
  56b4: s_mov_b32 s3, 0x3c75c290                             ; 0x3c75c290=0.015f
  56bc: v_mov_b32_e32 v49, 0
  56c0: s_waitcnt lgkmcnt(0)
  56c4: image_load v[39:41], v[30:31], s[8:15] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  56cc: buffer_load_dwordx3 v[54:56], off, s[40:43], 0 offset:28
  56d4: buffer_load_dwordx3 v[57:59], off, s[40:43], 0 offset:16
  56dc: buffer_load_dwordx3 v[51:53], off, s[40:43], 0 offset:40
  56e4: v_nop
  56e8: s_load_dwordx8 s[8:15], s[4:5], 0x320
  56f0: s_waitcnt lgkmcnt(0)
  56f4: image_load v43, v[30:31], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  56fc: v_nop
  5700: s_and_b32 s8, s84, exec_lo
  5704: s_waitcnt vmcnt(4)
  5708: v_mul_legacy_f32_e32 v39, 0x437f0000, v39            ; 0x437f0000=255f
  5710: v_mul_legacy_f32_e32 v40, 0x437f0000, v40            ; 0x437f0000=255f
  5718: v_mul_legacy_f32_e32 v41, 0x437f0000, v41            ; 0x437f0000=255f
  5720: s_waitcnt vmcnt(2)
  5724: v_fma_f32 v48, v36, v58, v59
  572c: v_cvt_u32_f32_e32 v39, v39
  5730: v_cvt_u32_f32_e32 v40, v40
  5734: v_cvt_u32_f32_e32 v41, v41
  5738: v_fmac_f32_e32 v48, v35, v57
  573c: v_lshl_or_b32 v39, v40, 8, v39
  5744: v_lshl_or_b32 v40, v41, 16, v39
  574c: v_and_b32_e32 v39, 0xfff, v39
  5754: v_bfe_u32 v40, v40, 12, 12
  575c: v_cvt_f32_u32_e32 v39, v39
  5760: s_waitcnt vmcnt(0)
  5764: v_and_b32_e32 v43, 7, v43
  5768: v_cvt_f32_u32_e32 v40, v40
  576c: v_fma_f32 v39, 0x3a000801, v39, -1.0                 ; 0x3a000801=0.0004884005f
  5778: v_cmp_eq_u32_e64 s2, 3, v43
  5780: v_fma_f32 v40, 0x3a000801, v40, -1.0                 ; 0x3a000801=0.0004884005f
  578c: v_sub_f32_e64 v41, 1.0, |v39|
  5794: v_cmp_le_f32_e64 s1, 0, v40
  579c: v_sub_f32_e64 v41, v41, |v40|
  57a4: v_max_f32_e64 v44, -v41, -v41 clamp
  57ac: v_cndmask_b32_e64 v45, v44, -v44, s1
  57b4: v_cmp_le_f32_e64 s1, 0, v39
  57bc: v_add_f32_e32 v40, v45, v40
  57c0: v_cndmask_b32_e64 v44, v44, -v44, s1
  57c8: v_fma_f32 v45, v36, v55, v56
  57d0: v_fma_f32 v36, v36, v52, v53
  57d8: v_cmp_eq_u32_e64 s1, -1, v38
  57e0: v_add_f32_e32 v39, v44, v39
  57e4: v_mul_legacy_f32_e32 v44, v40, v40
  57e8: v_fmac_f32_e32 v45, v35, v54
  57ec: v_fmac_f32_e32 v36, v35, v51
  57f0: v_mov_b32_dpp v35, v42 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  57f8: v_fmac_f32_e32 v44, v39, v39
  57fc: v_fmac_f32_e32 v44, v41, v41
  5800: v_rsq_f32_e32 v46, v44
  5804: v_mov_b32_dpp v44, v17 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  580c: v_mul_legacy_f32_e32 v40, v40, v46
  5810: v_mul_legacy_f32_e32 v39, v39, v46
  5814: v_mul_legacy_f32_e32 v41, v46, v41
  5818: v_mov_b32_dpp v46, v17 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5820: v_mul_legacy_f32_e32 v50, v45, v40
  5824: v_cndmask_b32_e64 v40, 1.0, 0, s1
  582c: v_cmp_le_f32_e64 s1, 0, v37
  5834: v_mov_b32_dpp v45, v17 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  583c: v_fmac_f32_e32 v50, v48, v39
  5840: v_rcp_f32_e32 v48, v34
  5844: s_and_b32 s9, s1, exec_lo
  5848: v_mov_b32_dpp v39, v42 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5850: v_mov_b32_dpp v34, v40 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5858: v_fmac_f32_e32 v50, v36, v41
  585c: v_mov_b32_dpp v36, v42 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5864: v_mov_b32_dpp v43, v40 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  586c: v_sub_f32_e64 v41, 1.0, |v50|
  5874: v_mul_legacy_f32_e32 v50, v41, v41
  5878: v_mov_b32_dpp v41, v40 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  5880: v_fma_f32 v61, v50, s3, 0x3ca3d70a                   ; 0x3ca3d70a=0.02f
  588c: v_fma_f32 v60, 0x40a00000, v50, 1.0                  ; 0x40a00000=5f
  5898: s_and_b32 s3, s9, s8
  589c: v_mul_legacy_f32_e32 v50, v47, v48
  58a0: v_cndmask_b32_e64 v47, v61, 0x3d0f5c29, s2           ; 0x3d0f5c29=0.035f
  58ac: v_cndmask_b32_e64 v48, v60, 0x41200000, s2           ; 0x41200000=10f
  58b8: s_bcnt1_i32_b32 s2, s3
  58bc: s_cmp_lg_u32 s2, 0
  58c0: s_cbranch_scc0 25                                    ; -> L_5928
  58c4: v_cvt_f32_ubyte0_e32 v49, s2
  58c8: v_rcp_f32_e32 v50, v50
  58cc: v_rcp_iflag_f32_e32 v49, v49
  58d0: v_cndmask_b32_e64 v50, 0, v50, s1
  58d8: s_or_saveexec_b32 s1, -1
  58dc: s_and_b32 s2, s84, s1
  58e0: v_cndmask_b32_e64 v2, 0, v50, s2
  58e8: v_add_f32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  58f0: v_add_f32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  58f8: v_add_f32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  5900: v_add_f32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  5908: v_permlanex16_b32 v3, v2, 0, 0
  5910: v_add_f32_e32 v2, v3, v2
  5914: v_readlane_b32 s2, v2, 0
  591c: s_mov_b32 exec_lo, s1
  5920: v_mul_legacy_f32_e32 v49, s2, v49
  5924: v_rcp_f32_e32 v49, v49
L_5928:
  5928: v_cmp_eq_u32_e64 s1, -1, v38
  5930: s_or_b32 s2, s0, vcc_lo
  5934: v_mov_b32_e32 v76, 0
  5938: v_cndmask_b32_e64 v50, 2.0, 1.0, s2
  5940: v_mov_b32_e32 v80, v42
  5944: s_xor_b32 s1, s1, -1
  5948: s_and_saveexec_b32 s37, s1
  594c: s_cbranch_execz 0x13c                                ; -> L_5e40
  5950: s_load_dwordx8 s[16:23], s[80:81], 0x100
  5958: v_cvt_f32_u32_e32 v60, v30
  595c: v_cvt_f32_u32_e32 v61, v31
  5960: s_buffer_load_dwordx4 s[28:31], s[40:43], 68
  5968: s_load_dwordx4 s[24:27], s[80:81], null
  5970: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  5978: v_add_f32_e32 v77, 0.5, v60
  597c: v_add_f32_e32 v78, 0.5, v61
  5980: s_movk_i32 s32, 0x92
  5984: s_mov_b32 s33, 0xc00000
  598c: s_brev_b32 s34, 40
  5990: s_mov_b32 s35, 0
  5994: v_mov_b32_e32 v76, 1.0
  5998: s_waitcnt lgkmcnt(0)
  599c: image_load v[60:61], v[30:31], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  59a4: s_buffer_load_dwordx4 s[24:27], s[24:27], 0x110
  59ac: s_waitcnt vmcnt(0)
  59b0: v_add_f32_e32 v64, v61, v78
  59b4: v_add_f32_e32 v60, v60, v77
  59b8: v_rcp_f32_e32 v61, s29
  59bc: v_mul_legacy_f32_e32 v66, s31, v64
  59c0: v_mul_legacy_f32_e32 v65, s30, v60
  59c4: v_rcp_f32_e32 v60, s28
  59c8: v_fma_f32 v68, s29, v66, -0.5
  59d0: v_fma_f32 v67, s28, v65, -0.5
  59d8: v_fma_f32 v69, v66, 2.0, -1.0
  59e0: v_fma_f32 v79, v65, 2.0, -1.0
  59e8: v_fma_f32 v83, s31, v64, v66
  59f0: v_floor_f32_e32 v63, v68
  59f4: v_floor_f32_e32 v62, v67
  59f8: v_fract_f32_e32 v67, v67
  59fc: v_fract_f32_e32 v68, v68
  5a00: v_cmp_lt_f32_e64 s1, |v69|, 1.0
  5a08: v_add_f32_e32 v82, 1.0, v63
  5a0c: v_add_f32_e32 v81, 1.0, v62
  5a10: v_sub_f32_e32 v65, 1.0, v67
  5a14: v_sub_f32_e32 v70, 1.0, v68
  5a18: v_mul_legacy_f32_e32 v69, v68, v67
  5a1c: v_mul_legacy_f32_e32 v61, v82, v61
  5a20: v_mul_legacy_f32_e32 v60, v81, v60
  5a24: v_mul_legacy_f32_e32 v66, v65, v68
  5a28: v_mul_legacy_f32_e32 v64, v70, v65
  5a2c: v_mul_legacy_f32_e32 v71, v70, v67
  5a30: v_cmp_lt_f32_e64 s2, |v79|, 1.0
  5a38: image_gather4_lz v[60:63], [v60,v61], s[8:15], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5a44: s_and_b32 s1, s2, s1
  5a48: s_waitcnt vmcnt(0)
  5a4c: v_cvt_f32_ubyte0_e32 v68, v60
  5a50: v_cvt_f32_ubyte0_e32 v70, v61
  5a54: v_cvt_f32_ubyte0_e32 v65, v63
  5a58: v_cvt_f32_ubyte0_e32 v67, v62
  5a5c: v_bfe_u32 v73, v63, 8, 4
  5a64: v_bfe_u32 v75, v60, 8, 4
  5a6c: v_bfe_u32 v74, v62, 8, 4
  5a74: v_mul_legacy_f32_e32 v60, 0x3b808081, v65            ; 0x3b808081=0.003921569f
  5a7c: v_bfe_u32 v72, v61, 8, 4
  5a84: v_mul_legacy_f32_e32 v63, 0x3b808081, v67            ; 0x3b808081=0.003921569f
  5a8c: v_mul_legacy_f32_e32 v80, 0x3b808081, v68            ; 0x3b808081=0.003921569f
  5a94: v_mul_legacy_f32_e32 v84, 0x3b808081, v70            ; 0x3b808081=0.003921569f
  5a9c: v_mul_legacy_f32_e32 v61, v60, v60
  5aa0: v_cvt_f32_ubyte0_e32 v65, v73
  5aa4: v_mul_legacy_f32_e32 v68, v63, v63
  5aa8: v_mul_legacy_f32_e32 v60, v80, v80
  5aac: v_cvt_f32_ubyte0_e32 v70, v74
  5ab0: v_cvt_f32_ubyte0_e32 v62, v75
  5ab4: v_cvt_f32_ubyte0_e32 v67, v72
  5ab8: v_mul_legacy_f32_e32 v63, v84, v84
  5abc: v_mov_b32_e32 v80, v42
  5ac0: s_waitcnt lgkmcnt(0)
  5ac4: s_and_saveexec_b32 s27, s1
  5ac8: s_cbranch_execz 0xdd                                 ; -> L_5e40
  5acc: s_load_dwordx8 s[8:15], s[80:81], 0xe0
  5ad4: v_mul_legacy_f32_e32 v76, s30, v81
  5ad8: v_mul_legacy_f32_e32 v80, s31, v82
  5adc: v_add_f32_e32 v77, v77, v77
  5ae0: v_max_f32_e32 v82, 1.0, v48
  5ae4: s_buffer_load_dword s1, s[40:43], 4
  5aec: v_rcp_f32_e32 v81, s29
  5af0: v_cmp_ne_u32_e64 s2, 0, v75
  5af8: v_fma_f32 v77, v77, s30, -1.0
  5b00: s_waitcnt lgkmcnt(0)
  5b04: image_gather4_lz v[84:87], [v76,v80], s[8:15], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  5b10: v_nop
  5b14: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  5b1c: v_add_f32_e32 v76, v78, v78
  5b20: v_sub_f32_e32 v80, 1.0, v83
  5b24: v_mov_b32_e32 v78, 0x40400000                        ; 0x40400000=3f
  5b2c: v_mul_legacy_f32_e32 v33, s1, v33
  5b30: v_cmp_ne_u32_e64 s1, 0, v73
  5b38: v_fma_f32 v76, -v76, s31, 1.0
  5b40: v_cndmask_b32_e64 v78, 0x41900000, v78, s0           ; 0x41900000=18f
  5b4c: v_mul_legacy_f32_e32 v33, v33, v81
  5b50: v_fma_f32 v58, v76, v58, v59
  5b58: v_fma_f32 v55, v76, v55, v56
  5b60: v_fma_f32 v52, v76, v52, v53
  5b68: v_mul_f32_e32 v53, v82, v78
  5b6c: v_fmac_f32_e32 v58, v77, v57
  5b70: v_fmac_f32_e32 v55, v77, v54
  5b74: v_fmac_f32_e32 v52, v77, v51
  5b78: v_mul_legacy_f32_e32 v33, v53, v33
  5b7c: s_waitcnt lgkmcnt(0)
  5b80: v_fma_f32 v59, s13, v80, s14
  5b88: v_fma_f32 v56, s9, v80, s10
  5b90: v_fma_f32 v76, s17, v80, s18
  5b98: v_cmp_ne_u32_e64 s10, 0, v72
  5ba0: v_fmac_f32_e32 v59, s12, v79
  5ba4: v_fmac_f32_e32 v56, s8, v79
  5ba8: v_fmac_f32_e32 v76, s16, v79
  5bac: v_cmp_ne_u32_e64 s8, 0, v74
  5bb4: s_waitcnt vmcnt(0)
  5bb8: v_mul_legacy_f32_e64 v78, v59, |v86|
  5bc0: v_mul_legacy_f32_e64 v54, v59, |v87|
  5bc8: v_mul_legacy_f32_e64 v82, v59, |v84|
  5bd0: v_mul_legacy_f32_e64 v59, v59, |v85|
  5bd8: v_mul_legacy_f32_e64 v77, v56, |v86|
  5be0: v_fma_f32 v78, v55, v16, -v78
  5be8: v_mul_legacy_f32_e64 v51, v56, |v87|
  5bf0: v_mul_legacy_f32_e64 v80, v56, |v84|
  5bf8: v_mul_legacy_f32_e64 v56, v56, |v85|
  5c00: v_fma_f32 v54, v55, v16, -v54
  5c08: v_fma_f32 v82, v55, v16, -v82
  5c10: v_fma_f32 v55, v55, v16, -v59
  5c18: v_mul_legacy_f32_e64 v79, v76, |v86|
  5c20: v_add_f32_e32 v59, s21, v78
  5c24: v_fma_f32 v77, v58, v16, -v77
  5c2c: v_mul_legacy_f32_e64 v57, v76, |v87|
  5c34: v_mul_legacy_f32_e64 v83, v76, |v84|
  5c3c: v_fma_f32 v56, v58, v16, -v56
  5c44: v_add_f32_e32 v55, s21, v55
  5c48: v_mul_legacy_f32_e64 v76, v76, |v85|
  5c50: v_fma_f32 v51, v58, v16, -v51
  5c58: v_fma_f32 v80, v58, v16, -v80
  5c60: v_add_f32_e32 v58, s20, v77
  5c64: v_add_f32_e32 v78, s21, v82
  5c68: v_mul_legacy_f32_e64 v82, -s25, v59
  5c70: v_mul_legacy_f32_e32 v59, v59, v59
  5c74: v_fma_f32 v79, v52, v16, -v79
  5c7c: v_add_f32_e32 v54, s21, v54
  5c80: v_fma_f32 v57, v52, v16, -v57
  5c88: v_fma_f32 v83, v52, v16, -v83
  5c90: v_fma_f32 v52, v52, v16, -v76
  5c98: v_mul_legacy_f32_e64 v84, -s25, v55
  5ca0: v_add_f32_e32 v56, s20, v56
  5ca4: v_mul_legacy_f32_e32 v55, v55, v55
  5ca8: v_add_f32_e32 v76, s22, v79
  5cac: v_fmac_f32_e64 v82, -s24, v58
  5cb4: v_fmac_f32_e32 v59, v58, v58
  5cb8: v_add_f32_e32 v77, s20, v80
  5cbc: v_mul_legacy_f32_e64 v80, -s25, v54
  5cc4: v_add_f32_e32 v51, s20, v51
  5cc8: v_mul_legacy_f32_e32 v54, v54, v54
  5ccc: v_add_f32_e32 v79, s22, v83
  5cd0: v_mul_legacy_f32_e64 v83, -s25, v78
  5cd8: v_mul_legacy_f32_e32 v78, v78, v78
  5cdc: v_add_f32_e32 v52, s22, v52
  5ce0: v_fmac_f32_e64 v84, -s24, v56
  5ce8: v_fmac_f32_e32 v55, v56, v56
  5cec: v_add_f32_e32 v57, s22, v57
  5cf0: v_fmac_f32_e64 v80, -s24, v51
  5cf8: v_fmac_f32_e32 v54, v51, v51
  5cfc: v_fmac_f32_e64 v82, -s26, v76
  5d04: v_fmac_f32_e32 v59, v76, v76
  5d08: v_fmac_f32_e64 v83, -s24, v77
  5d10: v_fmac_f32_e32 v78, v77, v77
  5d14: v_fmac_f32_e64 v84, -s26, v52
  5d1c: v_fmac_f32_e32 v55, v52, v52
  5d20: v_fmac_f32_e64 v59, -v82, v82
  5d28: v_fmac_f32_e64 v80, -s26, v57
  5d30: v_fmac_f32_e32 v54, v57, v57
  5d34: v_fmac_f32_e64 v83, -s26, v79
  5d3c: v_fmac_f32_e32 v78, v79, v79
  5d40: v_fmac_f32_e64 v55, -v84, v84
  5d48: v_sqrt_f32_e32 v51, v59
  5d4c: v_fmac_f32_e64 v54, -v80, v80
  5d54: v_mov_b32_e32 v76, 1.0
  5d58: v_fmac_f32_e64 v78, -v83, v83
  5d60: v_mov_b32_e32 v80, v42
  5d64: v_sqrt_f32_e32 v52, v55
  5d68: v_sqrt_f32_e32 v54, v54
  5d6c: v_cmp_lt_f32_e64 s11, v51, v33
  5d74: v_sqrt_f32_e32 v55, v78
  5d78: v_cmp_lt_f32_e64 s12, v52, v33
  5d80: s_and_b32 s8, s8, s11
  5d84: v_cmp_lt_f32_e64 s9, v54, v33
  5d8c: v_cmp_lt_f32_e64 s3, v55, v33
  5d94: v_cndmask_b32_e64 v33, 0, 1.0, s8
  5d9c: s_and_b32 s8, s10, s12
  5da0: s_and_b32 s1, s1, s9
  5da4: v_cndmask_b32_e64 v52, 0, 1.0, s8
  5dac: v_cndmask_b32_e64 v53, 0, 1.0, s1
  5db4: s_and_b32 s1, s2, s3
  5db8: v_mul_legacy_f32_e32 v51, v71, v33
  5dbc: v_cndmask_b32_e64 v54, 0, 1.0, s1
  5dc4: v_mul_legacy_f32_e32 v33, v69, v52
  5dc8: s_mov_b32 s1, exec_lo
  5dcc: v_fma_f32 v55, v64, v53, v51
  5dd4: v_mul_legacy_f32_e32 v53, v64, v53
  5dd8: v_fma_f32 v56, v66, v54, v33
  5de0: v_mul_legacy_f32_e32 v52, v66, v54
  5de4: v_add_f32_e32 v54, v55, v56
  5de8: v_cmpx_lt_f32_e32 0x38d1b717, v54                    ; 0x38d1b717=0.0001f
  5df0: s_cbranch_execz 19                                   ; -> L_5e40
  5df4: v_rcp_f32_e32 v54, v54
  5df8: v_mul_legacy_f32_e32 v51, v54, v51
  5dfc: v_mul_legacy_f32_e32 v53, v54, v53
  5e00: v_mul_legacy_f32_e32 v33, v54, v33
  5e04: v_mul_legacy_f32_e32 v52, v54, v52
  5e08: v_mul_legacy_f32_e32 v55, v70, v51
  5e0c: v_mul_legacy_f32_e32 v80, v68, v51
  5e10: v_fmac_f32_e32 v55, v65, v53
  5e14: v_fmac_f32_e32 v80, v61, v53
  5e18: v_fmac_f32_e32 v55, v67, v33
  5e1c: v_fmac_f32_e32 v80, v63, v33
  5e20: v_fmac_f32_e32 v55, v62, v52
  5e24: v_fmac_f32_e32 v80, v60, v52
  5e28: v_add_f32_e32 v51, 1.0, v55
  5e2c: v_min_f32_e32 v76, v51, v50
  5e30: v_sub_f32_e32 v50, v42, v80
  5e34: v_max_f32_e32 v33, 1.0, v76
  5e38: v_rcp_f32_e32 v33, v33
  5e3c: v_fmac_f32_e32 v80, v33, v50
L_5e40:
  5e40: s_mov_b32 exec_lo, s37
  5e44: s_load_dwordx8 s[8:15], s[80:81], 0x160
  5e4c: s_or_saveexec_b32 s1, -1
  5e50: v_mov_b32_e32 v2, 0x7f800000
  5e58: s_and_b32 s2, s84, s1
  5e5c: v_cndmask_b32_e64 v2, v2, v76, s2
  5e64: v_min_f32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  5e6c: v_min_f32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  5e74: v_min_f32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  5e7c: v_min_f32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  5e84: v_permlanex16_b32 v3, v2, 0, 0
  5e8c: v_min_f32_e32 v2, v3, v2
  5e90: v_readlane_b32 s2, v2, 0
  5e98: s_mov_b32 exec_lo, s1
  5e9c: v_max_f32_e64 v33, s2, 1.0
  5ea4: v_cmp_ne_u32_e64 s1, 0, v32
  5eac: v_add_f32_e32 v32, v49, v49
  5eb0: v_cmp_eq_u32_e64 s3, -1, v38
  5eb8: v_rcp_f32_e32 v33, v33
  5ebc: s_and_b32 s2, s1, s36
  5ec0: s_and_saveexec_b32 s16, s84
  5ec4: s_cbranch_execz 41                                   ; -> L_5f6c
  5ec8: v_cmp_le_f32_e64 s1, 0x39800000, v80                 ; 0x39800000=0.0002441406f
  5ed4: v_add_f32_e32 v52, 0.5, v76
  5ed8: v_cndmask_b32_e64 v50, 0, v80, s1
  5ee0: s_or_b32 s1, s3, s2
  5ee4: v_cndmask_b32_e64 v32, v49, v32, s1
  5eec: v_cvt_u32_f32_e32 v49, v52
  5ef0: v_sqrt_f32_e32 v51, v50
  5ef4: v_readfirstlane_b32 s17, v50
  5ef8: v_cmp_eq_f32_e64 s1, 0, v50
  5f00: v_max_f32_e32 v32, 2.0, v32
  5f04: v_min_u32_e32 v49, 15, v49
  5f08: v_cmp_eq_f32_e64 s2, s17, v50
  5f10: v_mul_legacy_f32_e32 v32, v33, v32
  5f14: v_fma_f32 v51, 0x437f0000, v51, 0.5                  ; 0x437f0000=255f
  5f20: s_xor_b32 s2, s2, exec_lo
  5f24: s_bcnt1_i32_b32 s2, s2
  5f28: s_cselect_b32 s17, 0, 1
  5f2c: v_cvt_u32_f32_e32 v51, v51
  5f30: v_cmp_ne_u32_e64 s55, s17, 0
  5f38: v_cmp_eq_f32_e64 s2, 1.0, v50
  5f40: v_readfirstlane_b32 s53, v32
  5f44: v_lshl_or_b32 v49, v49, 8, v51
  5f4c: v_cndmask_b32_e64 v33, 0, 1, s55
  5f54: v_mov_b32_e32 v50, v49
  5f58: v_mov_b32_e32 v51, v49
  5f5c: v_mov_b32_e32 v52, v49
  5f60: s_waitcnt lgkmcnt(0)
  5f64: image_store v[49:52], v[30:31], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_5f6c:
  5f6c: s_mov_b32 exec_lo, s16
  5f70: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  5f78: s_waitcnt lgkmcnt(0)
  5f7c: v_nop
  5f80: s_load_dwordx8 s[8:15], s[4:5], 0x320
  5f88: s_buffer_load_dwordx4 s[36:39], s[40:43], 4
  5f90: image_load v31, v[28:29], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5f98: s_waitcnt lgkmcnt(0)
  5f9c: image_load v32, v[28:29], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  5fa4: v_add_f32_e64 v30, s38, 1.0
  5fac: s_waitcnt vmcnt(1)
  5fb0: v_sub_f32_e32 v31, v30, v31
  5fb4: s_waitcnt vmcnt(0)
  5fb8: v_lshrrev_b32_e32 v49, 6, v32
  5fbc: v_and_b32_e32 v50, 3, v32
  5fc0: v_and_b32_e32 v32, 7, v32
  5fc4: v_rcp_f32_e32 v31, v31
  5fc8: v_and_b32_e32 v49, 1, v49
  5fcc: v_cmp_eq_u32_e64 s9, 1, v50
  5fd4: v_cmp_eq_u32_e64 s8, 2, v32
  5fdc: v_cmp_eq_u32_e64 s10, 1, v49
  5fe4: s_or_b32 s8, s9, s8
  5fe8: v_mul_legacy_f32_e32 v31, s37, v31
  5fec: s_or_b32 s8, s10, s8
  5ff0: v_cndmask_b32_e64 v31, v31, -v31, s8
  5ff8: s_and_saveexec_b32 s38, s3
  5ffc: s_cbranch_execz 30                                   ; -> L_6078
  6000: v_rcp_f32_e64 v32, |v31|
  6008: s_mov_b32 s8, exec_lo
  600c: v_fma_f32 v49, -v16, v32, 1.0
  6014: v_mov_b32_e32 v32, -1
  6018: v_cmpx_gt_f32_e64 0x3ca3d70a, |v49|                  ; 0x3ca3d70a=0.02f
  6024: v_cmp_gt_f32_e64 s3, 0, v31
  602c: v_cndmask_b32_e64 v49, 0, -1, s0
  6034: v_cndmask_b32_e64 v32, 0, -1, s3
  603c: v_cmp_lt_f32_e64 s3, 0, v31
  6044: v_add_co_ci_u32_e64 v32, s3, 0, v32, s3
  604c: v_cmp_lt_f32_e64 s3, 0, v17
  6054: v_add_co_ci_u32_e64 v49, s3, 0, v49, s3
  605c: v_cmp_ne_u32_e64 s3, v32, v49
  6064: v_cndmask_b32_e64 v32, 0, -1, s3
  606c: s_mov_b32 exec_lo, s8
  6070: v_mov_b32_e32 v49, 0
  6074: v_mov_b32_e32 v62, v42
L_6078:
  6078: s_andn2_b32 exec_lo, s38, exec_lo
  607c: s_cbranch_execz 0x152                                ; -> L_65c8
  6080: s_load_dwordx8 s[16:23], s[80:81], 0x100
  6088: v_cvt_f32_u32_e32 v49, v29
  608c: s_buffer_load_dwordx4 s[64:67], s[40:43], 68
  6094: s_load_dwordx4 s[24:27], s[80:81], null
  609c: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  60a4: v_cvt_f32_u32_e32 v32, v28
  60a8: v_add_f32_e32 v65, 0.5, v49
  60ac: s_movk_i32 s60, 0x92
  60b0: s_mov_b32 s61, 0xc00000
  60b8: s_brev_b32 s62, 40
  60bc: v_add_f32_e32 v63, 0.5, v32
  60c0: s_mov_b32 s63, 0
  60c4: v_mov_b32_e32 v61, -1
  60c8: s_waitcnt lgkmcnt(0)
  60cc: image_load v[49:50], v[28:29], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  60d4: v_rcp_f32_e32 v54, s65
  60d8: s_buffer_load_dwordx4 s[56:59], s[24:27], 0x110
  60e0: s_waitcnt vmcnt(0)
  60e4: v_add_f32_e32 v32, v49, v63
  60e8: v_add_f32_e32 v50, v50, v65
  60ec: v_rcp_f32_e32 v49, s64
  60f0: v_mul_legacy_f32_e32 v32, s66, v32
  60f4: v_mul_legacy_f32_e32 v51, s67, v50
  60f8: v_fma_f32 v52, s64, v32, -0.5
  6100: v_fma_f32 v53, s65, v51, -0.5
  6108: v_fma_f32 v64, v32, 2.0, -1.0
  6110: v_fma_f32 v32, v51, 2.0, -1.0
  6118: v_fma_f32 v70, s67, v50, v51
  6120: v_floor_f32_e32 v55, v52
  6124: v_floor_f32_e32 v56, v53
  6128: v_fract_f32_e32 v52, v52
  612c: v_fract_f32_e32 v53, v53
  6130: v_cmp_lt_f32_e64 s3, |v64|, 1.0
  6138: v_add_f32_e32 v69, 1.0, v55
  613c: v_add_f32_e32 v68, 1.0, v56
  6140: v_sub_f32_e32 v56, 1.0, v53
  6144: v_mul_legacy_f32_e32 v55, v53, v52
  6148: v_mul_legacy_f32_e32 v49, v69, v49
  614c: v_mul_legacy_f32_e32 v54, v68, v54
  6150: v_mul_legacy_f32_e32 v59, v56, v52
  6154: image_gather4_lz v[72:75], [v49,v54], s[8:15], s[60:63] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6160: v_sub_f32_e32 v54, 1.0, v52
  6164: v_cmp_lt_f32_e64 s8, |v32|, 1.0
  616c: v_mov_b32_e32 v49, 1.0
  6170: v_mul_legacy_f32_e32 v50, v56, v54
  6174: v_mul_legacy_f32_e32 v54, v54, v53
  6178: s_and_b32 s3, s3, s8
  617c: s_waitcnt vmcnt(0)
  6180: v_cvt_f32_ubyte0_e32 v32, v75
  6184: v_cvt_f32_ubyte0_e32 v51, v74
  6188: v_cvt_f32_ubyte0_e32 v52, v72
  618c: v_cvt_f32_ubyte0_e32 v53, v73
  6190: v_bfe_u32 v71, v74, 8, 4
  6198: v_mul_legacy_f32_e32 v56, 0x3b808081, v32            ; 0x3b808081=0.003921569f
  61a0: v_bfe_u32 v67, v72, 8, 4
  61a8: v_bfe_u32 v72, v73, 8, 4
  61b0: v_mul_legacy_f32_e32 v57, 0x3b808081, v51            ; 0x3b808081=0.003921569f
  61b8: v_bfe_u32 v66, v75, 8, 4
  61c0: v_mul_legacy_f32_e32 v62, 0x3b808081, v52            ; 0x3b808081=0.003921569f
  61c8: v_mul_legacy_f32_e32 v73, 0x3b808081, v53            ; 0x3b808081=0.003921569f
  61d0: v_cvt_f32_ubyte0_e32 v58, v71
  61d4: v_mul_legacy_f32_e32 v60, v57, v57
  61d8: v_cvt_f32_ubyte0_e32 v51, v66
  61dc: v_mul_legacy_f32_e32 v53, v62, v62
  61e0: v_cvt_f32_ubyte0_e32 v32, v67
  61e4: v_cvt_f32_ubyte0_e32 v52, v72
  61e8: v_mul_legacy_f32_e32 v56, v56, v56
  61ec: v_mul_legacy_f32_e32 v57, v73, v73
  61f0: v_mov_b32_e32 v62, v42
  61f4: s_and_saveexec_b32 s39, s3
  61f8: s_cbranch_execz 0xe0                                 ; -> L_657c
  61fc: s_load_dwordx8 s[28:35], s[80:81], 0xe0
  6204: v_mul_legacy_f32_e32 v49, s66, v69
  6208: v_mul_legacy_f32_e32 v61, s67, v68
  620c: v_add_f32_e64 v68, s36, s36
  6214: v_mov_b32_e32 v69, 0x40400000                        ; 0x40400000=3f
  621c: v_cmp_gt_f32_e64 s3, 0, v31
  6224: v_add_f32_e32 v62, v65, v65
  6228: v_sub_f32_e32 v65, 1.0, v70
  622c: v_mul_legacy_f32_e64 v74, |v31|, v68
  6234: v_cmp_ne_u32_e64 s8, 0, v71
  623c: v_cndmask_b32_e64 v76, 0x41900000, v69, s3           ; 0x41900000=18f
  6248: s_buffer_load_dwordx16 s[12:27], s[44:47], null
  6250: s_buffer_load_dwordx4 s[72:75], s[40:43], 16
  6258: s_buffer_load_dwordx4 s[76:79], s[40:43], 28
  6260: s_buffer_load_dwordx4 s[68:71], s[40:43], 40
  6268: v_rcp_f32_e32 v73, s65
  626c: v_add_f32_e32 v63, v63, v63
  6270: v_fma_f32 v62, -v62, s67, 1.0
  6278: v_cmp_ne_u32_e64 s3, 0, v72
  6280: v_max_f32_e32 v75, 1.0, v48
  6284: s_waitcnt lgkmcnt(0)
  6288: image_gather4_lz v[68:71], [v49,v61], s[28:35], s[60:63] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6294: v_fma_f32 v63, v63, s66, -1.0
  629c: v_cmp_ne_u32_e64 s9, 0, v67
  62a4: v_cmp_ne_u32_e64 s10, 0, v66
  62ac: v_mov_b32_e32 v49, 1.0
  62b0: v_mul_legacy_f32_e32 v61, v74, v73
  62b4: v_fma_f32 v72, s17, v65, s18
  62bc: v_fma_f32 v73, s13, v65, s14
  62c4: v_fma_f32 v65, s21, v65, s22
  62cc: v_fma_f32 v74, v62, s77, s78
  62d4: v_fma_f32 v77, v62, s73, s74
  62dc: v_fmac_f32_e32 v72, s16, v64
  62e0: v_fmac_f32_e32 v73, s12, v64
  62e4: v_fma_f32 v62, v62, s69, s70
  62ec: v_fmac_f32_e32 v65, s20, v64
  62f0: v_mul_f32_e32 v64, v75, v76
  62f4: v_fmac_f32_e32 v74, s76, v63
  62f8: v_fmac_f32_e32 v77, s72, v63
  62fc: v_fmac_f32_e32 v62, s68, v63
  6300: v_mul_legacy_f32_e32 v63, v64, v61
  6304: v_mov_b32_e32 v61, -1
  6308: s_waitcnt vmcnt(0)
  630c: v_mul_legacy_f32_e64 v64, v72, |v70|
  6314: v_mul_legacy_f32_e64 v78, v72, |v69|
  631c: v_mul_legacy_f32_e64 v67, v72, |v71|
  6324: v_mul_legacy_f32_e64 v75, v73, |v70|
  632c: v_mul_legacy_f32_e64 v72, v72, |v68|
  6334: v_fma_f32 v64, v74, |v31|, -v64
  633c: v_fma_f32 v78, v74, |v31|, -v78
  6344: v_mul_legacy_f32_e64 v79, v73, |v69|
  634c: v_mul_legacy_f32_e64 v66, v73, |v71|
  6354: v_fma_f32 v67, v74, |v31|, -v67
  635c: v_fma_f32 v72, v74, |v31|, -v72
  6364: v_mul_legacy_f32_e64 v70, v65, |v70|
  636c: v_fma_f32 v75, v77, |v31|, -v75
  6374: v_mul_legacy_f32_e64 v69, v65, |v69|
  637c: v_add_f32_e32 v64, s25, v64
  6380: v_fma_f32 v74, v77, |v31|, -v79
  6388: v_mul_legacy_f32_e64 v73, v73, |v68|
  6390: v_add_f32_e32 v78, s25, v78
  6394: v_mul_legacy_f32_e64 v71, v65, |v71|
  639c: v_fma_f32 v66, v77, |v31|, -v66
  63a4: v_add_f32_e32 v67, s25, v67
  63a8: v_fma_f32 v70, v62, |v31|, -v70
  63b0: v_fma_f32 v69, v62, |v31|, -v69
  63b8: v_mul_legacy_f32_e64 v79, -s57, v64
  63c0: v_add_f32_e32 v75, s24, v75
  63c4: v_mul_legacy_f32_e32 v64, v64, v64
  63c8: v_mul_legacy_f32_e64 v65, v65, |v68|
  63d0: v_fma_f32 v68, v77, |v31|, -v73
  63d8: v_add_f32_e32 v73, s24, v74
  63dc: v_mul_legacy_f32_e64 v74, -s57, v78
  63e4: v_mul_legacy_f32_e32 v77, v78, v78
  63e8: v_add_f32_e32 v72, s25, v72
  63ec: v_fma_f32 v71, v62, |v31|, -v71
  63f4: v_mul_legacy_f32_e64 v76, -s57, v67
  63fc: v_add_f32_e32 v66, s24, v66
  6400: v_mul_legacy_f32_e32 v67, v67, v67
  6404: v_fma_f32 v62, v62, |v31|, -v65
  640c: v_add_f32_e32 v65, s24, v68
  6410: v_mul_legacy_f32_e64 v68, -s57, v72
  6418: v_mul_legacy_f32_e32 v72, v72, v72
  641c: v_add_f32_e32 v70, s26, v70
  6420: v_fmac_f32_e64 v79, -s56, v75
  6428: v_fmac_f32_e32 v64, v75, v75
  642c: v_add_f32_e32 v69, s26, v69
  6430: v_fmac_f32_e64 v74, -s56, v73
  6438: v_fmac_f32_e32 v77, v73, v73
  643c: v_add_f32_e32 v71, s26, v71
  6440: v_fmac_f32_e64 v76, -s56, v66
  6448: v_fmac_f32_e32 v67, v66, v66
  644c: v_fmac_f32_e64 v79, -s58, v70
  6454: v_fmac_f32_e32 v64, v70, v70
  6458: v_add_f32_e32 v62, s26, v62
  645c: v_fmac_f32_e64 v68, -s56, v65
  6464: v_fmac_f32_e32 v72, v65, v65
  6468: v_fmac_f32_e64 v74, -s58, v69
  6470: v_fmac_f32_e32 v77, v69, v69
  6474: v_fmac_f32_e64 v76, -s58, v71
  647c: v_fmac_f32_e32 v67, v71, v71
  6480: v_fmac_f32_e64 v68, -s58, v62
  6488: v_fmac_f32_e32 v72, v62, v62
  648c: v_fmac_f32_e64 v64, -v79, v79
  6494: v_fmac_f32_e64 v77, -v74, v74
  649c: v_fmac_f32_e64 v67, -v76, v76
  64a4: v_fmac_f32_e64 v72, -v68, v68
  64ac: v_sqrt_f32_e32 v62, v64
  64b0: v_sqrt_f32_e32 v64, v77
  64b4: v_sqrt_f32_e32 v65, v67
  64b8: v_cmp_lt_f32_e64 s14, v62, v63
  64c0: v_sqrt_f32_e32 v66, v72
  64c4: v_cmp_lt_f32_e64 s13, v64, v63
  64cc: s_and_b32 s8, s8, s14
  64d0: v_cndmask_b32_e64 v62, 0, 1.0, s8
  64d8: v_cmp_lt_f32_e64 s12, v65, v63
  64e0: s_and_b32 s3, s3, s13
  64e4: v_mul_legacy_f32_e32 v59, v59, v62
  64e8: v_cmp_lt_f32_e64 s11, v66, v63
  64f0: v_cndmask_b32_e64 v63, 0, 1.0, s3
  64f8: s_and_b32 s3, s10, s12
  64fc: v_cndmask_b32_e64 v64, 0, 1.0, s3
  6504: s_and_b32 s3, s9, s11
  6508: v_mul_legacy_f32_e32 v55, v55, v63
  650c: v_cndmask_b32_e64 v65, 0, 1.0, s3
  6514: s_mov_b32 s3, exec_lo
  6518: v_fma_f32 v62, v50, v64, v59
  6520: v_mul_legacy_f32_e32 v63, v50, v64
  6524: v_fma_f32 v66, v54, v65, v55
  652c: v_mul_legacy_f32_e32 v50, v54, v65
  6530: v_add_f32_e32 v54, v62, v66
  6534: v_mov_b32_e32 v62, v42
  6538: v_cmpx_lt_f32_e32 0x38d1b717, v54                    ; 0x38d1b717=0.0001f
  6540: s_cbranch_execz 14                                   ; -> L_657c
  6544: v_rcp_f32_e32 v54, v54
  6548: v_mul_legacy_f32_e32 v59, v54, v59
  654c: v_mul_legacy_f32_e32 v61, v54, v63
  6550: v_mul_legacy_f32_e32 v55, v54, v55
  6554: v_mul_legacy_f32_e32 v50, v54, v50
  6558: v_mul_legacy_f32_e32 v49, v58, v59
  655c: v_mul_legacy_f32_e32 v62, v60, v59
  6560: v_fmac_f32_e32 v49, v51, v61
  6564: v_fmac_f32_e32 v62, v56, v61
  6568: v_mov_b32_e32 v61, 0
  656c: v_fmac_f32_e32 v49, v52, v55
  6570: v_fmac_f32_e32 v62, v57, v55
  6574: v_fmac_f32_e32 v49, v32, v50
  6578: v_fmac_f32_e32 v62, v53, v50
L_657c:
  657c: s_mov_b32 exec_lo, s39
  6580: v_cmp_eq_u32_e64 s3, -1, v61
  6588: v_cndmask_b32_e64 v32, 0, 1, s3
  6590: s_and_saveexec_b32 s8, s3
  6594: v_rcp_f32_e64 v50, |v31|
  659c: v_fma_f32 v50, -v16, v50, 1.0
  65a4: v_cmp_ge_f32_e64 s3, |v50|, v47
  65ac: v_cndmask_b32_e64 v32, 0, v32, s3
  65b4: s_mov_b32 exec_lo, s8
  65b8: v_cmp_ne_u32_e64 s3, 0, v32
  65c0: v_cndmask_b32_e64 v32, 0, -1, s3
L_65c8:
  65c8: s_mov_b32 exec_lo, s38
  65cc: s_mov_b32 s3, exec_lo
  65d0: v_cmpx_eq_u32_e32 -1, v32
  65d4: s_cbranch_execz 65                                   ; -> L_66dc
  65d8: v_rcp_f32_e64 v32, |v45|
  65e0: v_mul_legacy_f32_e32 v62, 0x3e800000, v39            ; 0x3e800000=0.25f
  65e8: v_rcp_f32_e32 v49, v16
  65ec: v_fmac_f32_e32 v62, 0x3e800000, v42                  ; 0x3e800000=0.25f
  65f4: v_rcp_f32_e64 v51, |v46|
  65fc: v_fma_f32 v32, -|v31|, v32, 1.0
  6604: v_fmac_f32_e32 v62, 0x3e800000, v36                  ; 0x3e800000=0.25f
  660c: v_rcp_f32_e64 v50, |v44|
  6614: v_fma_f32 v49, -|v31|, v49, 1.0
  661c: v_cmp_gt_f32_e64 s9, 0x3ccccccd, |v32|               ; 0x3ccccccd=0.025f
  6628: v_fmac_f32_e32 v62, 0x3e800000, v35                  ; 0x3e800000=0.25f
  6630: v_fma_f32 v51, -|v31|, v51, 1.0
  6638: v_cmp_gt_f32_e64 s8, 0x3ccccccd, |v49|               ; 0x3ccccccd=0.025f
  6644: v_mov_b32_e32 v49, 0
  6648: v_fma_f32 v31, -|v31|, v50, 1.0
  6650: v_cmp_gt_f32_e64 s11, 0x3ccccccd, |v51|              ; 0x3ccccccd=0.025f
  665c: s_or_b32 s12, s8, s9
  6660: v_cndmask_b32_e64 v51, 0, 1.0, s9
  6668: v_cndmask_b32_e64 v50, 0, 1.0, s8
  6670: v_cmp_gt_f32_e64 s10, 0x3ccccccd, |v31|              ; 0x3ccccccd=0.025f
  667c: v_cndmask_b32_e64 v32, 0, 1.0, s11
  6684: v_cndmask_b32_e64 v31, 0, 1.0, s10
  668c: s_or_b32 s8, s12, s10
  6690: s_or_b32 s8, s8, s11
  6694: s_and_saveexec_b32 s8, s8
  6698: s_cbranch_execz 16                                   ; -> L_66dc
  669c: v_add_f32_e32 v49, v50, v51
  66a0: v_add_f32_e32 v52, v31, v32
  66a4: v_add_f32_e32 v49, v49, v52
  66a8: v_rcp_f32_e32 v52, v49
  66ac: v_mul_legacy_f32_e32 v49, v52, v51
  66b0: v_mul_legacy_f32_e32 v50, v52, v50
  66b4: v_mul_legacy_f32_e32 v32, v52, v32
  66b8: v_mul_legacy_f32_e32 v31, v52, v31
  66bc: v_mul_legacy_f32_e32 v62, v39, v49
  66c0: v_mul_legacy_f32_e32 v49, v41, v49
  66c4: v_fmac_f32_e32 v62, v42, v50
  66c8: v_fmac_f32_e32 v49, v40, v50
  66cc: v_fmac_f32_e32 v62, v36, v32
  66d0: v_fmac_f32_e32 v49, v43, v32
  66d4: v_fmac_f32_e32 v62, v35, v31
  66d8: v_fmac_f32_e32 v49, v34, v31
L_66dc:
  66dc: s_mov_b32 exec_lo, s3
  66e0: v_cmp_le_f32_e64 s3, 0x39800000, v62                 ; 0x39800000=0.0002441406f
  66ec: s_and_b32 s8, s84, exec_lo
  66f0: v_mov_b32_e32 v51, 0
  66f4: v_cndmask_b32_e64 v50, 0, v62, s3
  66fc: s_and_b32 s3, s84, exec_lo
  6700: s_ff1_i32_b32 s3, s3
  6704: v_readlane_b32 s3, v50, s3
  670c: v_cmp_eq_f32_e64 s3, s3, v50
  6714: s_and_b32 s3, s3, s8
  6718: s_xor_b32 s3, s3, s8
  671c: s_bcnt1_i32_b32 s3, s3
  6720: s_cbranch_scc1 14                                    ; -> L_675c
  6724: v_cmp_eq_f32_e64 s8, 0, v50
  672c: v_cmp_eq_f32_e64 s3, 1.0, v50
  6734: s_and_b32 s9, s1, s55
  6738: s_and_b32 s1, s2, s55
  673c: v_mov_b32_e32 v51, v33
  6740: s_and_b32 s2, s9, s8
  6744: s_and_b32 s1, s1, s3
  6748: v_cndmask_b32_e64 v31, 0, 1, s2
  6750: v_cndmask_b32_e64 v32, 0, 1, s1
  6758: s_branch 3                                           ; -> L_6768
L_675c:
  675c: v_mov_b32_e32 v31, 0
  6760: v_mov_b32_e32 v32, v31
  6764: s_nop 0
L_6768:
  6768: s_and_saveexec_b32 s1, s84
  676c: s_cbranch_execz 19                                   ; -> L_67bc
  6770: v_sqrt_f32_e32 v33, v50
  6774: v_add_f32_e32 v49, 0.5, v49
  6778: s_load_dwordx8 s[8:15], s[80:81], 0x160
  6780: v_readfirstlane_b32 s39, v51
  6784: v_cvt_u32_f32_e32 v49, v49
  6788: v_fma_f32 v33, 0x437f0000, v33, 0.5                  ; 0x437f0000=255f
  6794: v_min_u32_e32 v49, 15, v49
  6798: v_cvt_u32_f32_e32 v33, v33
  679c: v_lshl_or_b32 v52, v49, 8, v33
  67a4: v_mov_b32_e32 v53, v52
  67a8: v_mov_b32_e32 v54, v52
  67ac: v_mov_b32_e32 v55, v52
  67b0: s_waitcnt lgkmcnt(0)
  67b4: image_store v[52:55], v[28:29], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_67bc:
  67bc: s_mov_b32 exec_lo, s1
  67c0: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  67c8: v_nop
  67cc: s_load_dwordx8 s[8:15], s[4:5], 0x320
  67d4: s_mov_b32 s38, exec_lo
  67d8: s_waitcnt lgkmcnt(0)
  67dc: image_load v28, v[26:27], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  67e4: image_load v29, v[26:27], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  67ec: s_waitcnt vmcnt(1)
  67f0: v_sub_f32_e32 v28, v30, v28
  67f4: s_waitcnt vmcnt(0)
  67f8: v_lshrrev_b32_e32 v33, 6, v29
  67fc: v_and_b32_e32 v49, 3, v29
  6800: v_and_b32_e32 v29, 7, v29
  6804: v_rcp_f32_e32 v28, v28
  6808: v_and_b32_e32 v33, 1, v33
  680c: v_cmp_eq_u32_e64 s2, 1, v49
  6814: v_cmp_eq_u32_e64 s1, 2, v29
  681c: v_cmp_eq_u32_e64 s3, 1, v33
  6824: s_or_b32 s1, s2, s1
  6828: v_mul_legacy_f32_e32 v28, s37, v28
  682c: s_or_b32 s1, s3, s1
  6830: v_cndmask_b32_e64 v28, v28, -v28, s1
  6838: v_cmpx_eq_u32_e32 -1, v38
  683c: s_cbranch_execz 30                                   ; -> L_68b8
  6840: v_rcp_f32_e64 v29, |v28|
  6848: s_mov_b32 s2, exec_lo
  684c: v_fma_f32 v33, -v16, v29, 1.0
  6854: v_mov_b32_e32 v29, -1
  6858: v_cmpx_gt_f32_e64 0x3ca3d70a, |v33|                  ; 0x3ca3d70a=0.02f
  6864: v_cmp_gt_f32_e64 s1, 0, v28
  686c: v_cndmask_b32_e64 v33, 0, -1, s0
  6874: v_cndmask_b32_e64 v29, 0, -1, s1
  687c: v_cmp_lt_f32_e64 s1, 0, v28
  6884: v_add_co_ci_u32_e64 v29, s1, 0, v29, s1
  688c: v_cmp_lt_f32_e64 s1, 0, v17
  6894: v_add_co_ci_u32_e64 v33, s1, 0, v33, s1
  689c: v_cmp_ne_u32_e64 s1, v29, v33
  68a4: v_cndmask_b32_e64 v29, 0, -1, s1
  68ac: s_mov_b32 exec_lo, s2
  68b0: v_mov_b32_e32 v33, 0
  68b4: v_mov_b32_e32 v61, v42
L_68b8:
  68b8: s_andn2_b32 exec_lo, s38, exec_lo
  68bc: s_cbranch_execz 0x153                                ; -> L_6e0c
  68c0: s_load_dwordx8 s[16:23], s[80:81], 0x100
  68c8: s_buffer_load_dwordx4 s[60:63], s[40:43], 68
  68d0: s_load_dwordx4 s[24:27], s[80:81], null
  68d8: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  68e0: v_cvt_f32_u32_e32 v29, v26
  68e4: v_cvt_f32_u32_e32 v33, v27
  68e8: s_movk_i32 s56, 0x92
  68ec: s_mov_b32 s57, 0xc00000
  68f4: s_brev_b32 s58, 40
  68f8: v_add_f32_e32 v62, 0.5, v29
  68fc: v_add_f32_e32 v64, 0.5, v33
  6900: s_mov_b32 s59, 0
  6904: v_mov_b32_e32 v60, -1
  6908: s_waitcnt lgkmcnt(0)
  690c: image_load v[49:50], v[26:27], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  6914: v_rcp_f32_e32 v33, s60
  6918: s_buffer_load_dwordx4 s[32:35], s[24:27], 0x110
  6920: v_rcp_f32_e32 v53, s61
  6924: s_waitcnt vmcnt(0)
  6928: v_add_f32_e32 v29, v49, v62
  692c: v_add_f32_e32 v49, v50, v64
  6930: v_mul_legacy_f32_e32 v29, s62, v29
  6934: v_mul_legacy_f32_e32 v50, s63, v49
  6938: v_fma_f32 v51, s60, v29, -0.5
  6940: v_fma_f32 v52, s61, v50, -0.5
  6948: v_fma_f32 v63, v29, 2.0, -1.0
  6950: v_fma_f32 v29, v50, 2.0, -1.0
  6958: v_fma_f32 v69, s63, v49, v50
  6960: v_floor_f32_e32 v54, v51
  6964: v_floor_f32_e32 v55, v52
  6968: v_fract_f32_e32 v51, v51
  696c: v_fract_f32_e32 v52, v52
  6970: v_cmp_lt_f32_e64 s2, |v29|, 1.0
  6978: v_add_f32_e32 v68, 1.0, v54
  697c: v_add_f32_e32 v67, 1.0, v55
  6980: v_cmp_lt_f32_e64 s1, |v63|, 1.0
  6988: v_sub_f32_e32 v55, 1.0, v52
  698c: v_mul_legacy_f32_e32 v54, v52, v51
  6990: v_mul_legacy_f32_e32 v33, v68, v33
  6994: v_mul_legacy_f32_e32 v53, v67, v53
  6998: s_and_b32 s1, s1, s2
  699c: v_mul_legacy_f32_e32 v58, v55, v51
  69a0: image_gather4_lz v[71:74], [v33,v53], s[8:15], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  69ac: v_sub_f32_e32 v53, 1.0, v51
  69b0: v_mov_b32_e32 v33, 1.0
  69b4: v_mul_legacy_f32_e32 v49, v55, v53
  69b8: v_mul_legacy_f32_e32 v53, v53, v52
  69bc: s_waitcnt vmcnt(0)
  69c0: v_cvt_f32_ubyte0_e32 v29, v74
  69c4: v_cvt_f32_ubyte0_e32 v50, v73
  69c8: v_cvt_f32_ubyte0_e32 v51, v71
  69cc: v_cvt_f32_ubyte0_e32 v52, v72
  69d0: v_bfe_u32 v70, v73, 8, 4
  69d8: v_mul_legacy_f32_e32 v55, 0x3b808081, v29            ; 0x3b808081=0.003921569f
  69e0: v_bfe_u32 v66, v71, 8, 4
  69e8: v_bfe_u32 v71, v72, 8, 4
  69f0: v_mul_legacy_f32_e32 v56, 0x3b808081, v50            ; 0x3b808081=0.003921569f
  69f8: v_bfe_u32 v65, v74, 8, 4
  6a00: v_mul_legacy_f32_e32 v61, 0x3b808081, v51            ; 0x3b808081=0.003921569f
  6a08: v_mul_legacy_f32_e32 v72, 0x3b808081, v52            ; 0x3b808081=0.003921569f
  6a10: v_cvt_f32_ubyte0_e32 v57, v70
  6a14: v_mul_legacy_f32_e32 v59, v56, v56
  6a18: v_cvt_f32_ubyte0_e32 v50, v65
  6a1c: v_mul_legacy_f32_e32 v52, v61, v61
  6a20: v_cvt_f32_ubyte0_e32 v29, v66
  6a24: v_cvt_f32_ubyte0_e32 v51, v71
  6a28: v_mul_legacy_f32_e32 v55, v55, v55
  6a2c: v_mul_legacy_f32_e32 v56, v72, v72
  6a30: v_mov_b32_e32 v61, v42
  6a34: s_waitcnt lgkmcnt(0)
  6a38: s_and_saveexec_b32 s35, s1
  6a3c: s_cbranch_execz 0xe0                                 ; -> L_6dc0
  6a40: s_load_dwordx8 s[24:31], s[80:81], 0xe0
  6a48: v_mul_legacy_f32_e32 v33, s62, v68
  6a4c: v_mul_legacy_f32_e32 v60, s63, v67
  6a50: v_add_f32_e64 v67, s36, s36
  6a58: v_mov_b32_e32 v68, 0x40400000                        ; 0x40400000=3f
  6a60: v_cmp_gt_f32_e64 s1, 0, v28
  6a68: v_add_f32_e32 v61, v64, v64
  6a6c: v_sub_f32_e32 v64, 1.0, v69
  6a70: v_mul_legacy_f32_e64 v73, |v28|, v67
  6a78: v_cmp_ne_u32_e64 s2, 0, v70
  6a80: v_cndmask_b32_e64 v75, 0x41900000, v68, s1           ; 0x41900000=18f
  6a8c: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  6a94: s_buffer_load_dwordx4 s[68:71], s[40:43], 16
  6a9c: s_buffer_load_dwordx4 s[72:75], s[40:43], 28
  6aa4: s_buffer_load_dwordx4 s[64:67], s[40:43], 40
  6aac: v_rcp_f32_e32 v72, s61
  6ab0: v_add_f32_e32 v62, v62, v62
  6ab4: v_fma_f32 v61, -v61, s63, 1.0
  6abc: v_cmp_ne_u32_e64 s1, 0, v71
  6ac4: v_max_f32_e32 v74, 1.0, v48
  6ac8: s_waitcnt lgkmcnt(0)
  6acc: image_gather4_lz v[67:70], [v33,v60], s[24:31], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6ad8: v_fma_f32 v62, v62, s62, -1.0
  6ae0: v_cmp_ne_u32_e64 s3, 0, v66
  6ae8: v_mov_b32_e32 v33, 1.0
  6aec: v_mul_legacy_f32_e32 v60, v73, v72
  6af0: v_fma_f32 v71, s13, v64, s14
  6af8: v_fma_f32 v72, s9, v64, s10
  6b00: v_fma_f32 v64, s17, v64, s18
  6b08: v_fma_f32 v73, v61, s73, s74
  6b10: v_fma_f32 v76, v61, s69, s70
  6b18: v_fmac_f32_e32 v71, s12, v63
  6b1c: v_fmac_f32_e32 v72, s8, v63
  6b20: v_fma_f32 v61, v61, s65, s66
  6b28: v_fmac_f32_e32 v64, s16, v63
  6b2c: v_mul_f32_e32 v63, v74, v75
  6b30: v_fmac_f32_e32 v73, s72, v62
  6b34: v_fmac_f32_e32 v76, s68, v62
  6b38: v_fmac_f32_e32 v61, s64, v62
  6b3c: v_cmp_ne_u32_e64 s8, 0, v65
  6b44: v_mul_legacy_f32_e32 v62, v63, v60
  6b48: v_mov_b32_e32 v60, -1
  6b4c: s_waitcnt vmcnt(0)
  6b50: v_mul_legacy_f32_e64 v63, v71, |v69|
  6b58: v_mul_legacy_f32_e64 v77, v71, |v68|
  6b60: v_mul_legacy_f32_e64 v66, v71, |v70|
  6b68: v_mul_legacy_f32_e64 v74, v72, |v69|
  6b70: v_mul_legacy_f32_e64 v71, v71, |v67|
  6b78: v_fma_f32 v63, v73, |v28|, -v63
  6b80: v_fma_f32 v77, v73, |v28|, -v77
  6b88: v_mul_legacy_f32_e64 v78, v72, |v68|
  6b90: v_mul_legacy_f32_e64 v65, v72, |v70|
  6b98: v_fma_f32 v66, v73, |v28|, -v66
  6ba0: v_fma_f32 v71, v73, |v28|, -v71
  6ba8: v_mul_legacy_f32_e64 v69, v64, |v69|
  6bb0: v_fma_f32 v74, v76, |v28|, -v74
  6bb8: v_mul_legacy_f32_e64 v68, v64, |v68|
  6bc0: v_add_f32_e32 v63, s21, v63
  6bc4: v_fma_f32 v73, v76, |v28|, -v78
  6bcc: v_mul_legacy_f32_e64 v72, v72, |v67|
  6bd4: v_add_f32_e32 v77, s21, v77
  6bd8: v_mul_legacy_f32_e64 v70, v64, |v70|
  6be0: v_fma_f32 v65, v76, |v28|, -v65
  6be8: v_add_f32_e32 v66, s21, v66
  6bec: v_fma_f32 v69, v61, |v28|, -v69
  6bf4: v_fma_f32 v68, v61, |v28|, -v68
  6bfc: v_mul_legacy_f32_e64 v78, -s33, v63
  6c04: v_add_f32_e32 v74, s20, v74
  6c08: v_mul_legacy_f32_e32 v63, v63, v63
  6c0c: v_mul_legacy_f32_e64 v64, v64, |v67|
  6c14: v_fma_f32 v67, v76, |v28|, -v72
  6c1c: v_add_f32_e32 v72, s20, v73
  6c20: v_mul_legacy_f32_e64 v73, -s33, v77
  6c28: v_mul_legacy_f32_e32 v76, v77, v77
  6c2c: v_add_f32_e32 v71, s21, v71
  6c30: v_fma_f32 v70, v61, |v28|, -v70
  6c38: v_mul_legacy_f32_e64 v75, -s33, v66
  6c40: v_add_f32_e32 v65, s20, v65
  6c44: v_mul_legacy_f32_e32 v66, v66, v66
  6c48: v_fma_f32 v61, v61, |v28|, -v64
  6c50: v_add_f32_e32 v64, s20, v67
  6c54: v_mul_legacy_f32_e64 v67, -s33, v71
  6c5c: v_mul_legacy_f32_e32 v71, v71, v71
  6c60: v_add_f32_e32 v69, s22, v69
  6c64: v_fmac_f32_e64 v78, -s32, v74
  6c6c: v_fmac_f32_e32 v63, v74, v74
  6c70: v_add_f32_e32 v68, s22, v68
  6c74: v_fmac_f32_e64 v73, -s32, v72
  6c7c: v_fmac_f32_e32 v76, v72, v72
  6c80: v_add_f32_e32 v70, s22, v70
  6c84: v_fmac_f32_e64 v75, -s32, v65
  6c8c: v_fmac_f32_e32 v66, v65, v65
  6c90: v_fmac_f32_e64 v78, -s34, v69
  6c98: v_fmac_f32_e32 v63, v69, v69
  6c9c: v_add_f32_e32 v61, s22, v61
  6ca0: v_fmac_f32_e64 v67, -s32, v64
  6ca8: v_fmac_f32_e32 v71, v64, v64
  6cac: v_fmac_f32_e64 v73, -s34, v68
  6cb4: v_fmac_f32_e32 v76, v68, v68
  6cb8: v_fmac_f32_e64 v75, -s34, v70
  6cc0: v_fmac_f32_e32 v66, v70, v70
  6cc4: v_fmac_f32_e64 v67, -s34, v61
  6ccc: v_fmac_f32_e32 v71, v61, v61
  6cd0: v_fmac_f32_e64 v63, -v78, v78
  6cd8: v_fmac_f32_e64 v76, -v73, v73
  6ce0: v_fmac_f32_e64 v66, -v75, v75
  6ce8: v_fmac_f32_e64 v71, -v67, v67
  6cf0: v_sqrt_f32_e32 v61, v63
  6cf4: v_sqrt_f32_e32 v63, v76
  6cf8: v_sqrt_f32_e32 v64, v66
  6cfc: v_cmp_lt_f32_e64 s12, v61, v62
  6d04: v_sqrt_f32_e32 v65, v71
  6d08: v_cmp_lt_f32_e64 s11, v63, v62
  6d10: s_and_b32 s2, s2, s12
  6d14: v_cndmask_b32_e64 v61, 0, 1.0, s2
  6d1c: v_cmp_lt_f32_e64 s10, v64, v62
  6d24: s_and_b32 s1, s1, s11
  6d28: v_mul_legacy_f32_e32 v58, v58, v61
  6d2c: v_cmp_lt_f32_e64 s9, v65, v62
  6d34: v_cndmask_b32_e64 v62, 0, 1.0, s1
  6d3c: s_and_b32 s1, s8, s10
  6d40: v_cndmask_b32_e64 v63, 0, 1.0, s1
  6d48: s_and_b32 s1, s3, s9
  6d4c: v_mul_legacy_f32_e32 v54, v54, v62
  6d50: v_cndmask_b32_e64 v64, 0, 1.0, s1
  6d58: s_mov_b32 s1, exec_lo
  6d5c: v_fma_f32 v61, v49, v63, v58
  6d64: v_mul_legacy_f32_e32 v62, v49, v63
  6d68: v_fma_f32 v65, v53, v64, v54
  6d70: v_mul_legacy_f32_e32 v49, v53, v64
  6d74: v_add_f32_e32 v53, v61, v65
  6d78: v_mov_b32_e32 v61, v42
  6d7c: v_cmpx_lt_f32_e32 0x38d1b717, v53                    ; 0x38d1b717=0.0001f
  6d84: s_cbranch_execz 14                                   ; -> L_6dc0
  6d88: v_rcp_f32_e32 v53, v53
  6d8c: v_mul_legacy_f32_e32 v58, v53, v58
  6d90: v_mul_legacy_f32_e32 v60, v53, v62
  6d94: v_mul_legacy_f32_e32 v54, v53, v54
  6d98: v_mul_legacy_f32_e32 v49, v53, v49
  6d9c: v_mul_legacy_f32_e32 v33, v57, v58
  6da0: v_mul_legacy_f32_e32 v61, v59, v58
  6da4: v_fmac_f32_e32 v33, v50, v60
  6da8: v_fmac_f32_e32 v61, v55, v60
  6dac: v_mov_b32_e32 v60, 0
  6db0: v_fmac_f32_e32 v33, v51, v54
  6db4: v_fmac_f32_e32 v61, v56, v54
  6db8: v_fmac_f32_e32 v33, v29, v49
  6dbc: v_fmac_f32_e32 v61, v52, v49
L_6dc0:
  6dc0: s_mov_b32 exec_lo, s35
  6dc4: v_cmp_eq_u32_e64 s1, -1, v60
  6dcc: v_cndmask_b32_e64 v29, 0, 1, s1
  6dd4: s_and_saveexec_b32 s2, s1
  6dd8: v_rcp_f32_e64 v49, |v28|
  6de0: v_fma_f32 v49, -v16, v49, 1.0
  6de8: v_cmp_ge_f32_e64 s1, |v49|, v47
  6df0: v_cndmask_b32_e64 v29, 0, v29, s1
  6df8: s_mov_b32 exec_lo, s2
  6dfc: v_cmp_ne_u32_e64 s1, 0, v29
  6e04: v_cndmask_b32_e64 v29, 0, -1, s1
L_6e0c:
  6e0c: s_mov_b32 exec_lo, s38
  6e10: s_mov_b32 s1, exec_lo
  6e14: v_cmpx_eq_u32_e32 -1, v29
  6e18: s_cbranch_execz 65                                   ; -> L_6f20
  6e1c: v_rcp_f32_e64 v29, |v45|
  6e24: v_mul_legacy_f32_e32 v61, 0x3e800000, v39            ; 0x3e800000=0.25f
  6e2c: v_rcp_f32_e32 v33, v16
  6e30: v_fmac_f32_e32 v61, 0x3e800000, v42                  ; 0x3e800000=0.25f
  6e38: v_rcp_f32_e64 v50, |v46|
  6e40: v_fma_f32 v29, -|v28|, v29, 1.0
  6e48: v_fmac_f32_e32 v61, 0x3e800000, v36                  ; 0x3e800000=0.25f
  6e50: v_rcp_f32_e64 v49, |v44|
  6e58: v_fma_f32 v33, -|v28|, v33, 1.0
  6e60: v_cmp_gt_f32_e64 s3, 0x3ccccccd, |v29|               ; 0x3ccccccd=0.025f
  6e6c: v_fmac_f32_e32 v61, 0x3e800000, v35                  ; 0x3e800000=0.25f
  6e74: v_fma_f32 v50, -|v28|, v50, 1.0
  6e7c: v_cmp_gt_f32_e64 s2, 0x3ccccccd, |v33|               ; 0x3ccccccd=0.025f
  6e88: v_mov_b32_e32 v33, 0
  6e8c: v_fma_f32 v28, -|v28|, v49, 1.0
  6e94: v_cmp_gt_f32_e64 s9, 0x3ccccccd, |v50|               ; 0x3ccccccd=0.025f
  6ea0: s_or_b32 s10, s2, s3
  6ea4: v_cndmask_b32_e64 v50, 0, 1.0, s3
  6eac: v_cndmask_b32_e64 v49, 0, 1.0, s2
  6eb4: v_cmp_gt_f32_e64 s8, 0x3ccccccd, |v28|               ; 0x3ccccccd=0.025f
  6ec0: v_cndmask_b32_e64 v29, 0, 1.0, s9
  6ec8: v_cndmask_b32_e64 v28, 0, 1.0, s8
  6ed0: s_or_b32 s2, s10, s8
  6ed4: s_or_b32 s2, s2, s9
  6ed8: s_and_saveexec_b32 s2, s2
  6edc: s_cbranch_execz 16                                   ; -> L_6f20
  6ee0: v_add_f32_e32 v33, v49, v50
  6ee4: v_add_f32_e32 v51, v28, v29
  6ee8: v_add_f32_e32 v33, v33, v51
  6eec: v_rcp_f32_e32 v51, v33
  6ef0: v_mul_legacy_f32_e32 v33, v51, v50
  6ef4: v_mul_legacy_f32_e32 v49, v51, v49
  6ef8: v_mul_legacy_f32_e32 v29, v51, v29
  6efc: v_mul_legacy_f32_e32 v28, v51, v28
  6f00: v_mul_legacy_f32_e32 v61, v39, v33
  6f04: v_mul_legacy_f32_e32 v33, v41, v33
  6f08: v_fmac_f32_e32 v61, v42, v49
  6f0c: v_fmac_f32_e32 v33, v40, v49
  6f10: v_fmac_f32_e32 v61, v36, v29
  6f14: v_fmac_f32_e32 v33, v43, v29
  6f18: v_fmac_f32_e32 v61, v35, v28
  6f1c: v_fmac_f32_e32 v33, v34, v28
L_6f20:
  6f20: s_mov_b32 exec_lo, s1
  6f24: v_cmp_le_f32_e64 s1, 0x39800000, v61                 ; 0x39800000=0.0002441406f
  6f30: s_and_b32 s2, s84, exec_lo
  6f34: v_cndmask_b32_e64 v49, 0, v61, s1
  6f3c: s_and_b32 s1, s84, exec_lo
  6f40: s_ff1_i32_b32 s1, s1
  6f44: v_readlane_b32 s1, v49, s1
  6f4c: v_cmp_eq_f32_e64 s1, s1, v49
  6f54: s_and_b32 s1, s1, s2
  6f58: s_xor_b32 s1, s1, s2
  6f5c: s_bcnt1_i32_b32 s1, s1
  6f60: s_cbranch_scc1 15                                    ; -> L_6fa0
  6f64: v_cmp_ne_u32_e64 s1, 0, v31
  6f6c: v_cmp_eq_f32_e64 s3, 0, v49
  6f74: v_cmp_ne_u32_e64 s2, 0, v32
  6f7c: v_cmp_eq_f32_e64 s8, 1.0, v49
  6f84: s_and_b32 s1, s1, s3
  6f88: v_cndmask_b32_e64 v28, 0, 1, s1
  6f90: s_and_b32 s1, s2, s8
  6f94: v_cndmask_b32_e64 v29, 0, 1, s1
  6f9c: s_branch 4                                           ; -> L_6fb0
L_6fa0:
  6fa0: v_mov_b32_e32 v28, 0
  6fa4: s_mov_b32 s39, 0
  6fa8: v_mov_b32_e32 v29, v28
  6fac: s_nop 0
L_6fb0:
  6fb0: s_and_saveexec_b32 s1, s84
  6fb4: s_cbranch_execz 18                                   ; -> L_7000
  6fb8: v_sqrt_f32_e32 v31, v49
  6fbc: v_add_f32_e32 v32, 0.5, v33
  6fc0: s_load_dwordx8 s[8:15], s[80:81], 0x160
  6fc8: v_cvt_u32_f32_e32 v32, v32
  6fcc: v_fma_f32 v31, 0x437f0000, v31, 0.5                  ; 0x437f0000=255f
  6fd8: v_min_u32_e32 v32, 15, v32
  6fdc: v_cvt_u32_f32_e32 v31, v31
  6fe0: v_lshl_or_b32 v49, v32, 8, v31
  6fe8: v_mov_b32_e32 v50, v49
  6fec: v_mov_b32_e32 v51, v49
  6ff0: v_mov_b32_e32 v52, v49
  6ff4: s_waitcnt lgkmcnt(0)
  6ff8: image_store v[49:52], v[26:27], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_7000:
  7000: s_mov_b32 exec_lo, s1
  7004: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  700c: v_nop
  7010: s_load_dwordx8 s[8:15], s[4:5], 0x320
  7018: s_mov_b32 s38, exec_lo
  701c: s_waitcnt lgkmcnt(0)
  7020: image_load v31, v[24:25], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  7028: image_load v27, v[24:25], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  7030: s_waitcnt vmcnt(1)
  7034: v_sub_f32_e32 v26, v30, v31
  7038: s_waitcnt vmcnt(0)
  703c: v_lshrrev_b32_e32 v31, 6, v27
  7040: v_and_b32_e32 v32, 3, v27
  7044: v_and_b32_e32 v27, 7, v27
  7048: v_rcp_f32_e32 v26, v26
  704c: v_and_b32_e32 v31, 1, v31
  7050: v_cmp_eq_u32_e64 s2, 1, v32
  7058: v_cmp_eq_u32_e64 s1, 2, v27
  7060: v_cmp_eq_u32_e64 s3, 1, v31
  7068: s_or_b32 s1, s2, s1
  706c: v_mul_legacy_f32_e32 v26, s37, v26
  7070: s_or_b32 s1, s3, s1
  7074: v_cndmask_b32_e64 v26, v26, -v26, s1
  707c: v_cmpx_eq_u32_e32 -1, v38
  7080: s_cbranch_execz 30                                   ; -> L_70fc
  7084: v_rcp_f32_e64 v27, |v26|
  708c: s_mov_b32 s2, exec_lo
  7090: v_fma_f32 v31, -v16, v27, 1.0
  7098: v_mov_b32_e32 v27, -1
  709c: v_cmpx_gt_f32_e64 0x3ca3d70a, |v31|                  ; 0x3ca3d70a=0.02f
  70a8: v_cmp_gt_f32_e64 s1, 0, v26
  70b0: v_cndmask_b32_e64 v31, 0, -1, s0
  70b8: v_cndmask_b32_e64 v27, 0, -1, s1
  70c0: v_cmp_lt_f32_e64 s1, 0, v26
  70c8: v_add_co_ci_u32_e64 v27, s1, 0, v27, s1
  70d0: v_cmp_lt_f32_e64 s1, 0, v17
  70d8: v_add_co_ci_u32_e64 v33, s1, 0, v31, s1
  70e0: v_cmp_ne_u32_e64 s1, v27, v33
  70e8: v_cndmask_b32_e64 v27, 0, -1, s1
  70f0: s_mov_b32 exec_lo, s2
  70f4: v_mov_b32_e32 v31, 0
  70f8: v_mov_b32_e32 v59, v42
L_70fc:
  70fc: s_andn2_b32 exec_lo, s38, exec_lo
  7100: s_cbranch_execz 0x153                                ; -> L_7650
  7104: s_load_dwordx8 s[16:23], s[80:81], 0x100
  710c: v_cvt_f32_u32_e32 v31, v25
  7110: s_buffer_load_dwordx4 s[60:63], s[40:43], 68
  7118: s_load_dwordx4 s[24:27], s[80:81], null
  7120: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  7128: v_cvt_f32_u32_e32 v27, v24
  712c: v_add_f32_e32 v62, 0.5, v31
  7130: s_movk_i32 s56, 0x92
  7134: s_mov_b32 s57, 0xc00000
  713c: s_brev_b32 s58, 40
  7140: v_add_f32_e32 v60, 0.5, v27
  7144: s_mov_b32 s59, 0
  7148: v_mov_b32_e32 v58, -1
  714c: s_waitcnt lgkmcnt(0)
  7150: image_load v[31:32], v[24:25], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  7158: v_rcp_f32_e32 v51, s61
  715c: s_buffer_load_dwordx4 s[32:35], s[24:27], 0x110
  7164: s_waitcnt vmcnt(0)
  7168: v_add_f32_e32 v27, v31, v60
  716c: v_add_f32_e32 v32, v32, v62
  7170: v_rcp_f32_e32 v31, s60
  7174: v_mul_legacy_f32_e32 v27, s62, v27
  7178: v_mul_legacy_f32_e32 v33, s63, v32
  717c: v_fma_f32 v49, s60, v27, -0.5
  7184: v_fma_f32 v50, s61, v33, -0.5
  718c: v_fma_f32 v61, v27, 2.0, -1.0
  7194: v_fma_f32 v27, v33, 2.0, -1.0
  719c: v_fma_f32 v67, s63, v32, v33
  71a4: v_floor_f32_e32 v52, v49
  71a8: v_floor_f32_e32 v53, v50
  71ac: v_fract_f32_e32 v49, v49
  71b0: v_fract_f32_e32 v50, v50
  71b4: v_cmp_lt_f32_e64 s2, |v27|, 1.0
  71bc: v_add_f32_e32 v66, 1.0, v52
  71c0: v_add_f32_e32 v65, 1.0, v53
  71c4: v_cmp_lt_f32_e64 s1, |v61|, 1.0
  71cc: v_sub_f32_e32 v53, 1.0, v50
  71d0: v_mul_legacy_f32_e32 v52, v50, v49
  71d4: v_mul_legacy_f32_e32 v31, v66, v31
  71d8: v_mul_legacy_f32_e32 v51, v65, v51
  71dc: s_and_b32 s1, s1, s2
  71e0: v_mul_legacy_f32_e32 v56, v53, v49
  71e4: image_gather4_lz v[69:72], [v31,v51], s[8:15], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  71f0: v_sub_f32_e32 v51, 1.0, v49
  71f4: v_mov_b32_e32 v31, 1.0
  71f8: v_mul_legacy_f32_e32 v32, v53, v51
  71fc: v_mul_legacy_f32_e32 v51, v51, v50
  7200: s_waitcnt vmcnt(0)
  7204: v_cvt_f32_ubyte0_e32 v27, v72
  7208: v_cvt_f32_ubyte0_e32 v33, v71
  720c: v_cvt_f32_ubyte0_e32 v49, v69
  7210: v_cvt_f32_ubyte0_e32 v50, v70
  7214: v_bfe_u32 v68, v71, 8, 4
  721c: v_mul_legacy_f32_e32 v53, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  7224: v_bfe_u32 v64, v69, 8, 4
  722c: v_bfe_u32 v69, v70, 8, 4
  7234: v_mul_legacy_f32_e32 v54, 0x3b808081, v33            ; 0x3b808081=0.003921569f
  723c: v_bfe_u32 v63, v72, 8, 4
  7244: v_mul_legacy_f32_e32 v59, 0x3b808081, v49            ; 0x3b808081=0.003921569f
  724c: v_mul_legacy_f32_e32 v70, 0x3b808081, v50            ; 0x3b808081=0.003921569f
  7254: v_cvt_f32_ubyte0_e32 v55, v68
  7258: v_mul_legacy_f32_e32 v57, v54, v54
  725c: v_cvt_f32_ubyte0_e32 v33, v63
  7260: v_mul_legacy_f32_e32 v50, v59, v59
  7264: v_cvt_f32_ubyte0_e32 v27, v64
  7268: v_cvt_f32_ubyte0_e32 v49, v69
  726c: v_mul_legacy_f32_e32 v53, v53, v53
  7270: v_mul_legacy_f32_e32 v54, v70, v70
  7274: v_mov_b32_e32 v59, v42
  7278: s_waitcnt lgkmcnt(0)
  727c: s_and_saveexec_b32 s35, s1
  7280: s_cbranch_execz 0xe0                                 ; -> L_7604
  7284: s_load_dwordx8 s[24:31], s[80:81], 0xe0
  728c: v_mul_legacy_f32_e32 v31, s62, v66
  7290: v_mul_legacy_f32_e32 v58, s63, v65
  7294: v_add_f32_e64 v65, s36, s36
  729c: v_mov_b32_e32 v66, 0x40400000                        ; 0x40400000=3f
  72a4: v_cmp_gt_f32_e64 s1, 0, v26
  72ac: v_add_f32_e32 v59, v62, v62
  72b0: v_sub_f32_e32 v62, 1.0, v67
  72b4: v_mul_legacy_f32_e64 v71, |v26|, v65
  72bc: v_cmp_ne_u32_e64 s2, 0, v68
  72c4: v_cndmask_b32_e64 v73, 0x41900000, v66, s1           ; 0x41900000=18f
  72d0: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  72d8: s_buffer_load_dwordx4 s[68:71], s[40:43], 16
  72e0: s_buffer_load_dwordx4 s[72:75], s[40:43], 28
  72e8: s_buffer_load_dwordx4 s[64:67], s[40:43], 40
  72f0: v_rcp_f32_e32 v70, s61
  72f4: v_add_f32_e32 v60, v60, v60
  72f8: v_fma_f32 v59, -v59, s63, 1.0
  7300: v_cmp_ne_u32_e64 s1, 0, v69
  7308: v_max_f32_e32 v72, 1.0, v48
  730c: s_waitcnt lgkmcnt(0)
  7310: image_gather4_lz v[65:68], [v31,v58], s[24:31], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  731c: v_fma_f32 v60, v60, s62, -1.0
  7324: v_cmp_ne_u32_e64 s3, 0, v64
  732c: v_mov_b32_e32 v31, 1.0
  7330: v_mul_legacy_f32_e32 v58, v71, v70
  7334: v_fma_f32 v69, s13, v62, s14
  733c: v_fma_f32 v70, s9, v62, s10
  7344: v_fma_f32 v62, s17, v62, s18
  734c: v_fma_f32 v71, v59, s73, s74
  7354: v_fma_f32 v74, v59, s69, s70
  735c: v_fmac_f32_e32 v69, s12, v61
  7360: v_fmac_f32_e32 v70, s8, v61
  7364: v_fma_f32 v59, v59, s65, s66
  736c: v_fmac_f32_e32 v62, s16, v61
  7370: v_mul_f32_e32 v61, v72, v73
  7374: v_fmac_f32_e32 v71, s72, v60
  7378: v_fmac_f32_e32 v74, s68, v60
  737c: v_fmac_f32_e32 v59, s64, v60
  7380: v_cmp_ne_u32_e64 s8, 0, v63
  7388: v_mul_legacy_f32_e32 v60, v61, v58
  738c: v_mov_b32_e32 v58, -1
  7390: s_waitcnt vmcnt(0)
  7394: v_mul_legacy_f32_e64 v61, v69, |v67|
  739c: v_mul_legacy_f32_e64 v75, v69, |v66|
  73a4: v_mul_legacy_f32_e64 v64, v69, |v68|
  73ac: v_mul_legacy_f32_e64 v72, v70, |v67|
  73b4: v_mul_legacy_f32_e64 v69, v69, |v65|
  73bc: v_fma_f32 v61, v71, |v26|, -v61
  73c4: v_fma_f32 v75, v71, |v26|, -v75
  73cc: v_mul_legacy_f32_e64 v76, v70, |v66|
  73d4: v_mul_legacy_f32_e64 v63, v70, |v68|
  73dc: v_fma_f32 v64, v71, |v26|, -v64
  73e4: v_fma_f32 v69, v71, |v26|, -v69
  73ec: v_mul_legacy_f32_e64 v67, v62, |v67|
  73f4: v_fma_f32 v72, v74, |v26|, -v72
  73fc: v_mul_legacy_f32_e64 v66, v62, |v66|
  7404: v_add_f32_e32 v61, s21, v61
  7408: v_fma_f32 v71, v74, |v26|, -v76
  7410: v_mul_legacy_f32_e64 v70, v70, |v65|
  7418: v_add_f32_e32 v75, s21, v75
  741c: v_mul_legacy_f32_e64 v68, v62, |v68|
  7424: v_fma_f32 v63, v74, |v26|, -v63
  742c: v_add_f32_e32 v64, s21, v64
  7430: v_fma_f32 v67, v59, |v26|, -v67
  7438: v_fma_f32 v66, v59, |v26|, -v66
  7440: v_mul_legacy_f32_e64 v76, -s33, v61
  7448: v_add_f32_e32 v72, s20, v72
  744c: v_mul_legacy_f32_e32 v61, v61, v61
  7450: v_mul_legacy_f32_e64 v62, v62, |v65|
  7458: v_fma_f32 v65, v74, |v26|, -v70
  7460: v_add_f32_e32 v70, s20, v71
  7464: v_mul_legacy_f32_e64 v71, -s33, v75
  746c: v_mul_legacy_f32_e32 v74, v75, v75
  7470: v_add_f32_e32 v69, s21, v69
  7474: v_fma_f32 v68, v59, |v26|, -v68
  747c: v_mul_legacy_f32_e64 v73, -s33, v64
  7484: v_add_f32_e32 v63, s20, v63
  7488: v_mul_legacy_f32_e32 v64, v64, v64
  748c: v_fma_f32 v59, v59, |v26|, -v62
  7494: v_add_f32_e32 v62, s20, v65
  7498: v_mul_legacy_f32_e64 v65, -s33, v69
  74a0: v_mul_legacy_f32_e32 v69, v69, v69
  74a4: v_add_f32_e32 v67, s22, v67
  74a8: v_fmac_f32_e64 v76, -s32, v72
  74b0: v_fmac_f32_e32 v61, v72, v72
  74b4: v_add_f32_e32 v66, s22, v66
  74b8: v_fmac_f32_e64 v71, -s32, v70
  74c0: v_fmac_f32_e32 v74, v70, v70
  74c4: v_add_f32_e32 v68, s22, v68
  74c8: v_fmac_f32_e64 v73, -s32, v63
  74d0: v_fmac_f32_e32 v64, v63, v63
  74d4: v_fmac_f32_e64 v76, -s34, v67
  74dc: v_fmac_f32_e32 v61, v67, v67
  74e0: v_add_f32_e32 v59, s22, v59
  74e4: v_fmac_f32_e64 v65, -s32, v62
  74ec: v_fmac_f32_e32 v69, v62, v62
  74f0: v_fmac_f32_e64 v71, -s34, v66
  74f8: v_fmac_f32_e32 v74, v66, v66
  74fc: v_fmac_f32_e64 v73, -s34, v68
  7504: v_fmac_f32_e32 v64, v68, v68
  7508: v_fmac_f32_e64 v65, -s34, v59
  7510: v_fmac_f32_e32 v69, v59, v59
  7514: v_fmac_f32_e64 v61, -v76, v76
  751c: v_fmac_f32_e64 v74, -v71, v71
  7524: v_fmac_f32_e64 v64, -v73, v73
  752c: v_fmac_f32_e64 v69, -v65, v65
  7534: v_sqrt_f32_e32 v59, v61
  7538: v_sqrt_f32_e32 v61, v74
  753c: v_sqrt_f32_e32 v62, v64
  7540: v_cmp_lt_f32_e64 s12, v59, v60
  7548: v_sqrt_f32_e32 v63, v69
  754c: v_cmp_lt_f32_e64 s11, v61, v60
  7554: s_and_b32 s2, s2, s12
  7558: v_cndmask_b32_e64 v59, 0, 1.0, s2
  7560: v_cmp_lt_f32_e64 s10, v62, v60
  7568: s_and_b32 s1, s1, s11
  756c: v_mul_legacy_f32_e32 v56, v56, v59
  7570: v_cmp_lt_f32_e64 s9, v63, v60
  7578: v_cndmask_b32_e64 v60, 0, 1.0, s1
  7580: s_and_b32 s1, s8, s10
  7584: v_cndmask_b32_e64 v61, 0, 1.0, s1
  758c: s_and_b32 s1, s3, s9
  7590: v_mul_legacy_f32_e32 v52, v52, v60
  7594: v_cndmask_b32_e64 v62, 0, 1.0, s1
  759c: s_mov_b32 s1, exec_lo
  75a0: v_fma_f32 v59, v32, v61, v56
  75a8: v_mul_legacy_f32_e32 v60, v32, v61
  75ac: v_fma_f32 v63, v51, v62, v52
  75b4: v_mul_legacy_f32_e32 v32, v51, v62
  75b8: v_add_f32_e32 v51, v59, v63
  75bc: v_mov_b32_e32 v59, v42
  75c0: v_cmpx_lt_f32_e32 0x38d1b717, v51                    ; 0x38d1b717=0.0001f
  75c8: s_cbranch_execz 14                                   ; -> L_7604
  75cc: v_rcp_f32_e32 v51, v51
  75d0: v_mul_legacy_f32_e32 v56, v51, v56
  75d4: v_mul_legacy_f32_e32 v58, v51, v60
  75d8: v_mul_legacy_f32_e32 v52, v51, v52
  75dc: v_mul_legacy_f32_e32 v32, v51, v32
  75e0: v_mul_legacy_f32_e32 v31, v55, v56
  75e4: v_mul_legacy_f32_e32 v59, v57, v56
  75e8: v_fmac_f32_e32 v31, v33, v58
  75ec: v_fmac_f32_e32 v59, v53, v58
  75f0: v_mov_b32_e32 v58, 0
  75f4: v_fmac_f32_e32 v31, v49, v52
  75f8: v_fmac_f32_e32 v59, v54, v52
  75fc: v_fmac_f32_e32 v31, v27, v32
  7600: v_fmac_f32_e32 v59, v50, v32
L_7604:
  7604: s_mov_b32 exec_lo, s35
  7608: v_cmp_eq_u32_e64 s1, -1, v58
  7610: v_cndmask_b32_e64 v27, 0, 1, s1
  7618: s_and_saveexec_b32 s2, s1
  761c: v_rcp_f32_e64 v33, |v26|
  7624: v_fma_f32 v32, -v16, v33, 1.0
  762c: v_cmp_ge_f32_e64 s1, |v32|, v47
  7634: v_cndmask_b32_e64 v27, 0, v27, s1
  763c: s_mov_b32 exec_lo, s2
  7640: v_cmp_ne_u32_e64 s1, 0, v27
  7648: v_cndmask_b32_e64 v27, 0, -1, s1
L_7650:
  7650: s_mov_b32 exec_lo, s38
  7654: s_mov_b32 s1, exec_lo
  7658: v_cmpx_eq_u32_e32 -1, v27
  765c: s_cbranch_execz 65                                   ; -> L_7764
  7660: v_rcp_f32_e64 v27, |v45|
  7668: v_mul_legacy_f32_e32 v59, 0x3e800000, v39            ; 0x3e800000=0.25f
  7670: v_rcp_f32_e32 v31, v16
  7674: v_fmac_f32_e32 v59, 0x3e800000, v42                  ; 0x3e800000=0.25f
  767c: v_rcp_f32_e64 v33, |v46|
  7684: v_fma_f32 v27, -|v26|, v27, 1.0
  768c: v_fmac_f32_e32 v59, 0x3e800000, v36                  ; 0x3e800000=0.25f
  7694: v_rcp_f32_e64 v32, |v44|
  769c: v_fma_f32 v31, -|v26|, v31, 1.0
  76a4: v_cmp_gt_f32_e64 s3, 0x3ccccccd, |v27|               ; 0x3ccccccd=0.025f
  76b0: v_fmac_f32_e32 v59, 0x3e800000, v35                  ; 0x3e800000=0.25f
  76b8: v_fma_f32 v33, -|v26|, v33, 1.0
  76c0: v_cmp_gt_f32_e64 s2, 0x3ccccccd, |v31|               ; 0x3ccccccd=0.025f
  76cc: v_mov_b32_e32 v31, 0
  76d0: v_fma_f32 v26, -|v26|, v32, 1.0
  76d8: v_cmp_gt_f32_e64 s9, 0x3ccccccd, |v33|               ; 0x3ccccccd=0.025f
  76e4: s_or_b32 s10, s2, s3
  76e8: v_cndmask_b32_e64 v33, 0, 1.0, s3
  76f0: v_cndmask_b32_e64 v32, 0, 1.0, s2
  76f8: v_cmp_gt_f32_e64 s8, 0x3ccccccd, |v26|               ; 0x3ccccccd=0.025f
  7704: v_cndmask_b32_e64 v27, 0, 1.0, s9
  770c: v_cndmask_b32_e64 v26, 0, 1.0, s8
  7714: s_or_b32 s2, s10, s8
  7718: s_or_b32 s2, s2, s9
  771c: s_and_saveexec_b32 s2, s2
  7720: s_cbranch_execz 16                                   ; -> L_7764
  7724: v_add_f32_e32 v31, v32, v33
  7728: v_add_f32_e32 v49, v26, v27
  772c: v_add_f32_e32 v31, v31, v49
  7730: v_rcp_f32_e32 v49, v31
  7734: v_mul_legacy_f32_e32 v31, v49, v33
  7738: v_mul_legacy_f32_e32 v33, v49, v32
  773c: v_mul_legacy_f32_e32 v32, v49, v27
  7740: v_mul_legacy_f32_e32 v59, v39, v31
  7744: v_mul_legacy_f32_e32 v31, v41, v31
  7748: v_fmac_f32_e32 v59, v42, v33
  774c: v_fmac_f32_e32 v31, v40, v33
  7750: v_mul_legacy_f32_e32 v33, v49, v26
  7754: v_fmac_f32_e32 v59, v36, v32
  7758: v_fmac_f32_e32 v31, v43, v32
  775c: v_fmac_f32_e32 v59, v35, v33
  7760: v_fmac_f32_e32 v31, v34, v33
L_7764:
  7764: s_mov_b32 exec_lo, s1
  7768: v_cmp_le_f32_e64 s1, 0x39800000, v59                 ; 0x39800000=0.0002441406f
  7774: s_and_b32 s2, s84, exec_lo
  7778: v_cndmask_b32_e64 v32, 0, v59, s1
  7780: s_and_b32 s1, s84, exec_lo
  7784: s_ff1_i32_b32 s1, s1
  7788: v_readlane_b32 s1, v32, s1
  7790: v_cmp_eq_f32_e64 s1, s1, v32
  7798: s_and_b32 s1, s1, s2
  779c: s_xor_b32 s1, s1, s2
  77a0: s_bcnt1_i32_b32 s1, s1
  77a4: s_cbranch_scc1 15                                    ; -> L_77e4
  77a8: v_cmp_ne_u32_e64 s1, 0, v28
  77b0: v_cmp_eq_f32_e64 s3, 0, v32
  77b8: v_cmp_ne_u32_e64 s2, 0, v29
  77c0: v_cmp_eq_f32_e64 s8, 1.0, v32
  77c8: s_and_b32 s1, s1, s3
  77cc: v_cndmask_b32_e64 v26, 0, 1, s1
  77d4: s_and_b32 s1, s2, s8
  77d8: v_cndmask_b32_e64 v27, 0, 1, s1
  77e0: s_branch 3                                           ; -> L_77f0
L_77e4:
  77e4: v_mov_b32_e32 v26, 0
  77e8: s_mov_b32 s39, 0
  77ec: v_mov_b32_e32 v27, v26
L_77f0:
  77f0: s_and_saveexec_b32 s1, s84
  77f4: s_cbranch_execz 18                                   ; -> L_7840
  77f8: v_sqrt_f32_e32 v28, v32
  77fc: v_add_f32_e32 v29, 0.5, v31
  7800: s_load_dwordx8 s[8:15], s[80:81], 0x160
  7808: v_cvt_u32_f32_e32 v29, v29
  780c: v_fma_f32 v28, 0x437f0000, v28, 0.5                  ; 0x437f0000=255f
  7818: v_min_u32_e32 v29, 15, v29
  781c: v_cvt_u32_f32_e32 v28, v28
  7820: v_lshl_or_b32 v49, v29, 8, v28
  7828: v_mov_b32_e32 v50, v49
  782c: v_mov_b32_e32 v51, v49
  7830: v_mov_b32_e32 v52, v49
  7834: s_waitcnt lgkmcnt(0)
  7838: image_store v[49:52], v[24:25], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_7840:
  7840: s_mov_b32 exec_lo, s1
  7844: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  784c: v_nop
  7850: s_load_dwordx8 s[8:15], s[4:5], 0x320
  7858: s_mov_b32 s38, exec_lo
  785c: s_waitcnt lgkmcnt(0)
  7860: image_load v24, v[22:23], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  7868: image_load v25, v[22:23], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  7870: s_waitcnt vmcnt(1)
  7874: v_sub_f32_e32 v24, v30, v24
  7878: s_waitcnt vmcnt(0)
  787c: v_lshrrev_b32_e32 v28, 6, v25
  7880: v_and_b32_e32 v29, 3, v25
  7884: v_and_b32_e32 v25, 7, v25
  7888: v_rcp_f32_e32 v24, v24
  788c: v_and_b32_e32 v28, 1, v28
  7890: v_cmp_eq_u32_e64 s2, 1, v29
  7898: v_cmp_eq_u32_e64 s1, 2, v25
  78a0: v_cmp_eq_u32_e64 s3, 1, v28
  78a8: s_or_b32 s1, s2, s1
  78ac: v_mul_legacy_f32_e32 v24, s37, v24
  78b0: s_or_b32 s1, s3, s1
  78b4: v_cndmask_b32_e64 v24, v24, -v24, s1
  78bc: v_cmpx_eq_u32_e32 -1, v38
  78c0: s_cbranch_execz 30                                   ; -> L_793c
  78c4: v_rcp_f32_e64 v25, |v24|
  78cc: s_mov_b32 s2, exec_lo
  78d0: v_fma_f32 v28, -v16, v25, 1.0
  78d8: v_mov_b32_e32 v25, -1
  78dc: v_cmpx_gt_f32_e64 0x3ca3d70a, |v28|                  ; 0x3ca3d70a=0.02f
  78e8: v_cmp_gt_f32_e64 s1, 0, v24
  78f0: v_cndmask_b32_e64 v28, 0, -1, s0
  78f8: v_cndmask_b32_e64 v25, 0, -1, s1
  7900: v_cmp_lt_f32_e64 s1, 0, v24
  7908: v_add_co_ci_u32_e64 v25, s1, 0, v25, s1
  7910: v_cmp_lt_f32_e64 s1, 0, v17
  7918: v_add_co_ci_u32_e64 v28, s1, 0, v28, s1
  7920: v_cmp_ne_u32_e64 s1, v25, v28
  7928: v_cndmask_b32_e64 v25, 0, -1, s1
  7930: s_mov_b32 exec_lo, s2
  7934: v_mov_b32_e32 v28, 0
  7938: v_mov_b32_e32 v57, v42
L_793c:
  793c: s_andn2_b32 exec_lo, s38, exec_lo
  7940: s_cbranch_execz 0x153                                ; -> L_7e90
  7944: s_load_dwordx8 s[16:23], s[80:81], 0x100
  794c: v_cvt_f32_u32_e32 v28, v23
  7950: s_buffer_load_dwordx4 s[60:63], s[40:43], 68
  7958: s_load_dwordx4 s[24:27], s[80:81], null
  7960: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  7968: v_cvt_f32_u32_e32 v25, v22
  796c: v_add_f32_e32 v60, 0.5, v28
  7970: s_movk_i32 s56, 0x92
  7974: s_mov_b32 s57, 0xc00000
  797c: s_brev_b32 s58, 40
  7980: v_add_f32_e32 v58, 0.5, v25
  7984: s_mov_b32 s59, 0
  7988: v_mov_b32_e32 v56, -1
  798c: s_waitcnt lgkmcnt(0)
  7990: image_load v[28:29], v[22:23], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  7998: v_rcp_f32_e32 v49, s61
  799c: s_buffer_load_dwordx4 s[32:35], s[24:27], 0x110
  79a4: s_waitcnt vmcnt(0)
  79a8: v_add_f32_e32 v25, v28, v58
  79ac: v_add_f32_e32 v29, v29, v60
  79b0: v_rcp_f32_e32 v28, s60
  79b4: v_mul_legacy_f32_e32 v25, s62, v25
  79b8: v_mul_legacy_f32_e32 v31, s63, v29
  79bc: v_fma_f32 v32, s60, v25, -0.5
  79c4: v_fma_f32 v33, s61, v31, -0.5
  79cc: v_fma_f32 v59, v25, 2.0, -1.0
  79d4: v_fma_f32 v25, v31, 2.0, -1.0
  79dc: v_fma_f32 v65, s63, v29, v31
  79e4: v_floor_f32_e32 v50, v32
  79e8: v_floor_f32_e32 v51, v33
  79ec: v_fract_f32_e32 v32, v32
  79f0: v_fract_f32_e32 v33, v33
  79f4: v_cmp_lt_f32_e64 s2, |v25|, 1.0
  79fc: v_add_f32_e32 v64, 1.0, v50
  7a00: v_add_f32_e32 v63, 1.0, v51
  7a04: v_cmp_lt_f32_e64 s1, |v59|, 1.0
  7a0c: v_sub_f32_e32 v51, 1.0, v33
  7a10: v_mul_legacy_f32_e32 v50, v33, v32
  7a14: v_mul_legacy_f32_e32 v28, v64, v28
  7a18: v_mul_legacy_f32_e32 v49, v63, v49
  7a1c: s_and_b32 s1, s1, s2
  7a20: v_mul_legacy_f32_e32 v54, v51, v32
  7a24: image_gather4_lz v[67:70], [v28,v49], s[8:15], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  7a30: v_sub_f32_e32 v49, 1.0, v32
  7a34: v_mov_b32_e32 v28, 1.0
  7a38: v_mul_legacy_f32_e32 v29, v51, v49
  7a3c: v_mul_legacy_f32_e32 v49, v49, v33
  7a40: s_waitcnt vmcnt(0)
  7a44: v_cvt_f32_ubyte0_e32 v25, v70
  7a48: v_cvt_f32_ubyte0_e32 v31, v69
  7a4c: v_cvt_f32_ubyte0_e32 v32, v67
  7a50: v_cvt_f32_ubyte0_e32 v33, v68
  7a54: v_bfe_u32 v66, v69, 8, 4
  7a5c: v_mul_legacy_f32_e32 v51, 0x3b808081, v25            ; 0x3b808081=0.003921569f
  7a64: v_bfe_u32 v62, v67, 8, 4
  7a6c: v_bfe_u32 v67, v68, 8, 4
  7a74: v_mul_legacy_f32_e32 v52, 0x3b808081, v31            ; 0x3b808081=0.003921569f
  7a7c: v_bfe_u32 v61, v70, 8, 4
  7a84: v_mul_legacy_f32_e32 v57, 0x3b808081, v32            ; 0x3b808081=0.003921569f
  7a8c: v_mul_legacy_f32_e32 v68, 0x3b808081, v33            ; 0x3b808081=0.003921569f
  7a94: v_cvt_f32_ubyte0_e32 v53, v66
  7a98: v_mul_legacy_f32_e32 v55, v52, v52
  7a9c: v_cvt_f32_ubyte0_e32 v31, v61
  7aa0: v_mul_legacy_f32_e32 v33, v57, v57
  7aa4: v_cvt_f32_ubyte0_e32 v25, v62
  7aa8: v_cvt_f32_ubyte0_e32 v32, v67
  7aac: v_mul_legacy_f32_e32 v51, v51, v51
  7ab0: v_mul_legacy_f32_e32 v52, v68, v68
  7ab4: v_mov_b32_e32 v57, v42
  7ab8: s_waitcnt lgkmcnt(0)
  7abc: s_and_saveexec_b32 s35, s1
  7ac0: s_cbranch_execz 0xe0                                 ; -> L_7e44
  7ac4: s_load_dwordx8 s[24:31], s[80:81], 0xe0
  7acc: v_mul_legacy_f32_e32 v28, s62, v64
  7ad0: v_mul_legacy_f32_e32 v56, s63, v63
  7ad4: v_add_f32_e64 v63, s36, s36
  7adc: v_mov_b32_e32 v64, 0x40400000                        ; 0x40400000=3f
  7ae4: v_cmp_gt_f32_e64 s1, 0, v24
  7aec: v_add_f32_e32 v57, v60, v60
  7af0: v_sub_f32_e32 v60, 1.0, v65
  7af4: v_mul_legacy_f32_e64 v69, |v24|, v63
  7afc: v_cmp_ne_u32_e64 s2, 0, v66
  7b04: v_cndmask_b32_e64 v71, 0x41900000, v64, s1           ; 0x41900000=18f
  7b10: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  7b18: s_buffer_load_dwordx4 s[68:71], s[40:43], 16
  7b20: s_buffer_load_dwordx4 s[72:75], s[40:43], 28
  7b28: s_buffer_load_dwordx4 s[64:67], s[40:43], 40
  7b30: v_rcp_f32_e32 v68, s61
  7b34: v_add_f32_e32 v58, v58, v58
  7b38: v_fma_f32 v57, -v57, s63, 1.0
  7b40: v_cmp_ne_u32_e64 s1, 0, v67
  7b48: v_max_f32_e32 v70, 1.0, v48
  7b4c: s_waitcnt lgkmcnt(0)
  7b50: image_gather4_lz v[63:66], [v28,v56], s[24:31], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  7b5c: v_fma_f32 v58, v58, s62, -1.0
  7b64: v_cmp_ne_u32_e64 s3, 0, v62
  7b6c: v_mov_b32_e32 v28, 1.0
  7b70: v_mul_legacy_f32_e32 v56, v69, v68
  7b74: v_fma_f32 v67, s13, v60, s14
  7b7c: v_fma_f32 v68, s9, v60, s10
  7b84: v_fma_f32 v60, s17, v60, s18
  7b8c: v_fma_f32 v69, v57, s73, s74
  7b94: v_fma_f32 v72, v57, s69, s70
  7b9c: v_fmac_f32_e32 v67, s12, v59
  7ba0: v_fmac_f32_e32 v68, s8, v59
  7ba4: v_fma_f32 v57, v57, s65, s66
  7bac: v_fmac_f32_e32 v60, s16, v59
  7bb0: v_mul_f32_e32 v59, v70, v71
  7bb4: v_fmac_f32_e32 v69, s72, v58
  7bb8: v_fmac_f32_e32 v72, s68, v58
  7bbc: v_fmac_f32_e32 v57, s64, v58
  7bc0: v_cmp_ne_u32_e64 s8, 0, v61
  7bc8: v_mul_legacy_f32_e32 v58, v59, v56
  7bcc: v_mov_b32_e32 v56, -1
  7bd0: s_waitcnt vmcnt(0)
  7bd4: v_mul_legacy_f32_e64 v59, v67, |v65|
  7bdc: v_mul_legacy_f32_e64 v73, v67, |v64|
  7be4: v_mul_legacy_f32_e64 v62, v67, |v66|
  7bec: v_mul_legacy_f32_e64 v70, v68, |v65|
  7bf4: v_mul_legacy_f32_e64 v67, v67, |v63|
  7bfc: v_fma_f32 v59, v69, |v24|, -v59
  7c04: v_fma_f32 v73, v69, |v24|, -v73
  7c0c: v_mul_legacy_f32_e64 v74, v68, |v64|
  7c14: v_mul_legacy_f32_e64 v61, v68, |v66|
  7c1c: v_fma_f32 v62, v69, |v24|, -v62
  7c24: v_fma_f32 v67, v69, |v24|, -v67
  7c2c: v_mul_legacy_f32_e64 v65, v60, |v65|
  7c34: v_fma_f32 v70, v72, |v24|, -v70
  7c3c: v_mul_legacy_f32_e64 v64, v60, |v64|
  7c44: v_add_f32_e32 v59, s21, v59
  7c48: v_fma_f32 v69, v72, |v24|, -v74
  7c50: v_mul_legacy_f32_e64 v68, v68, |v63|
  7c58: v_add_f32_e32 v73, s21, v73
  7c5c: v_mul_legacy_f32_e64 v66, v60, |v66|
  7c64: v_fma_f32 v61, v72, |v24|, -v61
  7c6c: v_add_f32_e32 v62, s21, v62
  7c70: v_fma_f32 v65, v57, |v24|, -v65
  7c78: v_fma_f32 v64, v57, |v24|, -v64
  7c80: v_mul_legacy_f32_e64 v74, -s33, v59
  7c88: v_add_f32_e32 v70, s20, v70
  7c8c: v_mul_legacy_f32_e32 v59, v59, v59
  7c90: v_mul_legacy_f32_e64 v60, v60, |v63|
  7c98: v_fma_f32 v63, v72, |v24|, -v68
  7ca0: v_add_f32_e32 v68, s20, v69
  7ca4: v_mul_legacy_f32_e64 v69, -s33, v73
  7cac: v_mul_legacy_f32_e32 v72, v73, v73
  7cb0: v_add_f32_e32 v67, s21, v67
  7cb4: v_fma_f32 v66, v57, |v24|, -v66
  7cbc: v_mul_legacy_f32_e64 v71, -s33, v62
  7cc4: v_add_f32_e32 v61, s20, v61
  7cc8: v_mul_legacy_f32_e32 v62, v62, v62
  7ccc: v_fma_f32 v57, v57, |v24|, -v60
  7cd4: v_add_f32_e32 v60, s20, v63
  7cd8: v_mul_legacy_f32_e64 v63, -s33, v67
  7ce0: v_mul_legacy_f32_e32 v67, v67, v67
  7ce4: v_add_f32_e32 v65, s22, v65
  7ce8: v_fmac_f32_e64 v74, -s32, v70
  7cf0: v_fmac_f32_e32 v59, v70, v70
  7cf4: v_add_f32_e32 v64, s22, v64
  7cf8: v_fmac_f32_e64 v69, -s32, v68
  7d00: v_fmac_f32_e32 v72, v68, v68
  7d04: v_add_f32_e32 v66, s22, v66
  7d08: v_fmac_f32_e64 v71, -s32, v61
  7d10: v_fmac_f32_e32 v62, v61, v61
  7d14: v_fmac_f32_e64 v74, -s34, v65
  7d1c: v_fmac_f32_e32 v59, v65, v65
  7d20: v_add_f32_e32 v57, s22, v57
  7d24: v_fmac_f32_e64 v63, -s32, v60
  7d2c: v_fmac_f32_e32 v67, v60, v60
  7d30: v_fmac_f32_e64 v69, -s34, v64
  7d38: v_fmac_f32_e32 v72, v64, v64
  7d3c: v_fmac_f32_e64 v71, -s34, v66
  7d44: v_fmac_f32_e32 v62, v66, v66
  7d48: v_fmac_f32_e64 v63, -s34, v57
  7d50: v_fmac_f32_e32 v67, v57, v57
  7d54: v_fmac_f32_e64 v59, -v74, v74
  7d5c: v_fmac_f32_e64 v72, -v69, v69
  7d64: v_fmac_f32_e64 v62, -v71, v71
  7d6c: v_fmac_f32_e64 v67, -v63, v63
  7d74: v_sqrt_f32_e32 v57, v59
  7d78: v_sqrt_f32_e32 v59, v72
  7d7c: v_sqrt_f32_e32 v60, v62
  7d80: v_cmp_lt_f32_e64 s12, v57, v58
  7d88: v_sqrt_f32_e32 v61, v67
  7d8c: v_cmp_lt_f32_e64 s11, v59, v58
  7d94: s_and_b32 s2, s2, s12
  7d98: v_cndmask_b32_e64 v57, 0, 1.0, s2
  7da0: v_cmp_lt_f32_e64 s10, v60, v58
  7da8: s_and_b32 s1, s1, s11
  7dac: v_mul_legacy_f32_e32 v54, v54, v57
  7db0: v_cmp_lt_f32_e64 s9, v61, v58
  7db8: v_cndmask_b32_e64 v58, 0, 1.0, s1
  7dc0: s_and_b32 s1, s8, s10
  7dc4: v_cndmask_b32_e64 v59, 0, 1.0, s1
  7dcc: s_and_b32 s1, s3, s9
  7dd0: v_mul_legacy_f32_e32 v50, v50, v58
  7dd4: v_cndmask_b32_e64 v60, 0, 1.0, s1
  7ddc: s_mov_b32 s1, exec_lo
  7de0: v_fma_f32 v57, v29, v59, v54
  7de8: v_mul_legacy_f32_e32 v58, v29, v59
  7dec: v_fma_f32 v61, v49, v60, v50
  7df4: v_mul_legacy_f32_e32 v29, v49, v60
  7df8: v_add_f32_e32 v49, v57, v61
  7dfc: v_mov_b32_e32 v57, v42
  7e00: v_cmpx_lt_f32_e32 0x38d1b717, v49                    ; 0x38d1b717=0.0001f
  7e08: s_cbranch_execz 14                                   ; -> L_7e44
  7e0c: v_rcp_f32_e32 v49, v49
  7e10: v_mul_legacy_f32_e32 v54, v49, v54
  7e14: v_mul_legacy_f32_e32 v56, v49, v58
  7e18: v_mul_legacy_f32_e32 v50, v49, v50
  7e1c: v_mul_legacy_f32_e32 v28, v53, v54
  7e20: v_mul_legacy_f32_e32 v57, v55, v54
  7e24: v_fmac_f32_e32 v28, v31, v56
  7e28: v_fmac_f32_e32 v57, v51, v56
  7e2c: v_mul_legacy_f32_e32 v31, v49, v29
  7e30: v_mov_b32_e32 v56, 0
  7e34: v_fmac_f32_e32 v28, v32, v50
  7e38: v_fmac_f32_e32 v57, v52, v50
  7e3c: v_fmac_f32_e32 v28, v25, v31
  7e40: v_fmac_f32_e32 v57, v33, v31
L_7e44:
  7e44: s_mov_b32 exec_lo, s35
  7e48: v_cmp_eq_u32_e64 s1, -1, v56
  7e50: v_cndmask_b32_e64 v25, 0, 1, s1
  7e58: s_and_saveexec_b32 s2, s1
  7e5c: v_rcp_f32_e64 v29, |v24|
  7e64: v_fma_f32 v29, -v16, v29, 1.0
  7e6c: v_cmp_ge_f32_e64 s1, |v29|, v47
  7e74: v_cndmask_b32_e64 v25, 0, v25, s1
  7e7c: s_mov_b32 exec_lo, s2
  7e80: v_cmp_ne_u32_e64 s1, 0, v25
  7e88: v_cndmask_b32_e64 v25, 0, -1, s1
L_7e90:
  7e90: s_mov_b32 exec_lo, s38
  7e94: s_mov_b32 s1, exec_lo
  7e98: v_cmpx_eq_u32_e32 -1, v25
  7e9c: s_cbranch_execz 65                                   ; -> L_7fa4
  7ea0: v_rcp_f32_e64 v25, |v45|
  7ea8: v_mul_legacy_f32_e32 v57, 0x3e800000, v39            ; 0x3e800000=0.25f
  7eb0: v_rcp_f32_e32 v33, v16
  7eb4: v_fmac_f32_e32 v57, 0x3e800000, v42                  ; 0x3e800000=0.25f
  7ebc: v_rcp_f32_e64 v31, |v46|
  7ec4: v_fma_f32 v25, -|v24|, v25, 1.0
  7ecc: v_fmac_f32_e32 v57, 0x3e800000, v36                  ; 0x3e800000=0.25f
  7ed4: v_rcp_f32_e64 v29, |v44|
  7edc: v_fma_f32 v28, -|v24|, v33, 1.0
  7ee4: v_cmp_gt_f32_e64 s3, 0x3ccccccd, |v25|               ; 0x3ccccccd=0.025f
  7ef0: v_fmac_f32_e32 v57, 0x3e800000, v35                  ; 0x3e800000=0.25f
  7ef8: v_fma_f32 v31, -|v24|, v31, 1.0
  7f00: v_cmp_gt_f32_e64 s2, 0x3ccccccd, |v28|               ; 0x3ccccccd=0.025f
  7f0c: v_mov_b32_e32 v28, 0
  7f10: v_fma_f32 v24, -|v24|, v29, 1.0
  7f18: v_cmp_gt_f32_e64 s9, 0x3ccccccd, |v31|               ; 0x3ccccccd=0.025f
  7f24: s_or_b32 s10, s2, s3
  7f28: v_cndmask_b32_e64 v31, 0, 1.0, s3
  7f30: v_cndmask_b32_e64 v29, 0, 1.0, s2
  7f38: v_cmp_gt_f32_e64 s8, 0x3ccccccd, |v24|               ; 0x3ccccccd=0.025f
  7f44: v_cndmask_b32_e64 v25, 0, 1.0, s9
  7f4c: v_cndmask_b32_e64 v24, 0, 1.0, s8
  7f54: s_or_b32 s2, s10, s8
  7f58: s_or_b32 s2, s2, s9
  7f5c: s_and_saveexec_b32 s2, s2
  7f60: s_cbranch_execz 16                                   ; -> L_7fa4
  7f64: v_add_f32_e32 v28, v29, v31
  7f68: v_add_f32_e32 v33, v24, v25
  7f6c: v_add_f32_e32 v28, v28, v33
  7f70: v_rcp_f32_e32 v32, v28
  7f74: v_mul_legacy_f32_e32 v28, v32, v31
  7f78: v_mul_legacy_f32_e32 v31, v32, v29
  7f7c: v_mul_legacy_f32_e32 v25, v32, v25
  7f80: v_mul_legacy_f32_e32 v24, v32, v24
  7f84: v_mul_legacy_f32_e32 v57, v39, v28
  7f88: v_mul_legacy_f32_e32 v28, v41, v28
  7f8c: v_fmac_f32_e32 v57, v42, v31
  7f90: v_fmac_f32_e32 v28, v40, v31
  7f94: v_fmac_f32_e32 v57, v36, v25
  7f98: v_fmac_f32_e32 v28, v43, v25
  7f9c: v_fmac_f32_e32 v57, v35, v24
  7fa0: v_fmac_f32_e32 v28, v34, v24
L_7fa4:
  7fa4: s_mov_b32 exec_lo, s1
  7fa8: v_cmp_le_f32_e64 s1, 0x39800000, v57                 ; 0x39800000=0.0002441406f
  7fb4: s_and_b32 s2, s84, exec_lo
  7fb8: v_cndmask_b32_e64 v29, 0, v57, s1
  7fc0: s_and_b32 s1, s84, exec_lo
  7fc4: s_ff1_i32_b32 s1, s1
  7fc8: v_readlane_b32 s1, v29, s1
  7fd0: v_cmp_eq_f32_e64 s1, s1, v29
  7fd8: s_and_b32 s1, s1, s2
  7fdc: s_xor_b32 s1, s1, s2
  7fe0: s_bcnt1_i32_b32 s1, s1
  7fe4: s_cbranch_scc1 15                                    ; -> L_8024
  7fe8: v_cmp_ne_u32_e64 s1, 0, v26
  7ff0: v_cmp_eq_f32_e64 s3, 0, v29
  7ff8: v_cmp_ne_u32_e64 s2, 0, v27
  8000: v_cmp_eq_f32_e64 s8, 1.0, v29
  8008: s_and_b32 s1, s1, s3
  800c: v_cndmask_b32_e64 v24, 0, 1, s1
  8014: s_and_b32 s1, s2, s8
  8018: v_cndmask_b32_e64 v25, 0, 1, s1
  8020: s_branch 3                                           ; -> L_8030
L_8024:
  8024: v_mov_b32_e32 v24, 0
  8028: s_mov_b32 s39, 0
  802c: v_mov_b32_e32 v25, v24
L_8030:
  8030: s_and_saveexec_b32 s1, s84
  8034: s_cbranch_execz 18                                   ; -> L_8080
  8038: v_sqrt_f32_e32 v26, v29
  803c: v_add_f32_e32 v27, 0.5, v28
  8040: s_load_dwordx8 s[8:15], s[80:81], 0x160
  8048: v_cvt_u32_f32_e32 v27, v27
  804c: v_fma_f32 v26, 0x437f0000, v26, 0.5                  ; 0x437f0000=255f
  8058: v_min_u32_e32 v27, 15, v27
  805c: v_cvt_u32_f32_e32 v26, v26
  8060: v_lshl_or_b32 v26, v27, 8, v26
  8068: v_mov_b32_e32 v27, v26
  806c: v_mov_b32_e32 v28, v26
  8070: v_mov_b32_e32 v29, v26
  8074: s_waitcnt lgkmcnt(0)
  8078: image_store v[26:29], v[22:23], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_8080:
  8080: s_mov_b32 exec_lo, s1
  8084: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  808c: v_nop
  8090: s_load_dwordx8 s[8:15], s[4:5], 0x320
  8098: s_mov_b32 s38, exec_lo
  809c: s_waitcnt lgkmcnt(0)
  80a0: image_load v27, [v21,v20], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  80ac: image_load v23, [v21,v20], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  80b8: s_waitcnt vmcnt(1)
  80bc: v_sub_f32_e32 v22, v30, v27
  80c0: s_waitcnt vmcnt(0)
  80c4: v_lshrrev_b32_e32 v26, 6, v23
  80c8: v_and_b32_e32 v27, 3, v23
  80cc: v_and_b32_e32 v23, 7, v23
  80d0: v_rcp_f32_e32 v22, v22
  80d4: v_and_b32_e32 v26, 1, v26
  80d8: v_cmp_eq_u32_e64 s2, 1, v27
  80e0: v_cmp_eq_u32_e64 s1, 2, v23
  80e8: v_cmp_eq_u32_e64 s3, 1, v26
  80f0: s_or_b32 s1, s2, s1
  80f4: v_mul_legacy_f32_e32 v22, s37, v22
  80f8: s_or_b32 s1, s3, s1
  80fc: v_cndmask_b32_e64 v22, v22, -v22, s1
  8104: v_cmpx_eq_u32_e32 -1, v38
  8108: s_cbranch_execz 30                                   ; -> L_8184
  810c: v_rcp_f32_e64 v23, |v22|
  8114: s_mov_b32 s2, exec_lo
  8118: v_fma_f32 v26, -v16, v23, 1.0
  8120: v_mov_b32_e32 v23, -1
  8124: v_cmpx_gt_f32_e64 0x3ca3d70a, |v26|                  ; 0x3ca3d70a=0.02f
  8130: v_cmp_gt_f32_e64 s1, 0, v22
  8138: v_cndmask_b32_e64 v26, 0, -1, s0
  8140: v_cndmask_b32_e64 v23, 0, -1, s1
  8148: v_cmp_lt_f32_e64 s1, 0, v22
  8150: v_add_co_ci_u32_e64 v23, s1, 0, v23, s1
  8158: v_cmp_lt_f32_e64 s1, 0, v17
  8160: v_add_co_ci_u32_e64 v26, s1, 0, v26, s1
  8168: v_cmp_ne_u32_e64 s1, v23, v26
  8170: v_cndmask_b32_e64 v23, 0, -1, s1
  8178: s_mov_b32 exec_lo, s2
  817c: v_mov_b32_e32 v26, 0
  8180: v_mov_b32_e32 v55, v42
L_8184:
  8184: s_andn2_b32 exec_lo, s38, exec_lo
  8188: s_cbranch_execz 0x154                                ; -> L_86dc
  818c: s_load_dwordx8 s[16:23], s[80:81], 0x100
  8194: v_cvt_f32_u32_e32 v26, v20
  8198: s_buffer_load_dwordx4 s[60:63], s[40:43], 68
  81a0: s_load_dwordx4 s[24:27], s[80:81], null
  81a8: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  81b0: v_cvt_f32_u32_e32 v23, v21
  81b4: v_add_f32_e32 v58, 0.5, v26
  81b8: s_movk_i32 s56, 0x92
  81bc: s_mov_b32 s57, 0xc00000
  81c4: s_brev_b32 s58, 40
  81c8: v_add_f32_e32 v56, 0.5, v23
  81cc: s_mov_b32 s59, 0
  81d0: v_mov_b32_e32 v54, -1
  81d4: s_waitcnt lgkmcnt(0)
  81d8: image_load v[26:27], [v21,v20], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  81e4: v_rcp_f32_e32 v32, s61
  81e8: s_buffer_load_dwordx4 s[32:35], s[24:27], 0x110
  81f0: s_waitcnt vmcnt(0)
  81f4: v_add_f32_e32 v23, v26, v56
  81f8: v_add_f32_e32 v27, v27, v58
  81fc: v_rcp_f32_e32 v26, s60
  8200: v_mul_legacy_f32_e32 v23, s62, v23
  8204: v_mul_legacy_f32_e32 v28, s63, v27
  8208: v_fma_f32 v29, s60, v23, -0.5
  8210: v_fma_f32 v31, s61, v28, -0.5
  8218: v_fma_f32 v57, v23, 2.0, -1.0
  8220: v_fma_f32 v23, v28, 2.0, -1.0
  8228: v_fma_f32 v63, s63, v27, v28
  8230: v_floor_f32_e32 v33, v29
  8234: v_floor_f32_e32 v49, v31
  8238: v_fract_f32_e32 v29, v29
  823c: v_fract_f32_e32 v31, v31
  8240: v_cmp_lt_f32_e64 s2, |v23|, 1.0
  8248: v_add_f32_e32 v62, 1.0, v33
  824c: v_add_f32_e32 v61, 1.0, v49
  8250: v_cmp_lt_f32_e64 s1, |v57|, 1.0
  8258: v_sub_f32_e32 v49, 1.0, v31
  825c: v_mul_legacy_f32_e32 v33, v31, v29
  8260: v_mul_legacy_f32_e32 v26, v62, v26
  8264: v_mul_legacy_f32_e32 v32, v61, v32
  8268: s_and_b32 s1, s1, s2
  826c: v_mul_legacy_f32_e32 v52, v49, v29
  8270: image_gather4_lz v[65:68], [v26,v32], s[8:15], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  827c: v_sub_f32_e32 v32, 1.0, v29
  8280: v_mov_b32_e32 v26, 1.0
  8284: v_mul_legacy_f32_e32 v27, v49, v32
  8288: v_mul_legacy_f32_e32 v32, v32, v31
  828c: s_waitcnt vmcnt(0)
  8290: v_cvt_f32_ubyte0_e32 v23, v68
  8294: v_cvt_f32_ubyte0_e32 v28, v67
  8298: v_cvt_f32_ubyte0_e32 v29, v65
  829c: v_cvt_f32_ubyte0_e32 v31, v66
  82a0: v_bfe_u32 v64, v67, 8, 4
  82a8: v_mul_legacy_f32_e32 v49, 0x3b808081, v23            ; 0x3b808081=0.003921569f
  82b0: v_bfe_u32 v60, v65, 8, 4
  82b8: v_bfe_u32 v65, v66, 8, 4
  82c0: v_mul_legacy_f32_e32 v50, 0x3b808081, v28            ; 0x3b808081=0.003921569f
  82c8: v_bfe_u32 v59, v68, 8, 4
  82d0: v_mul_legacy_f32_e32 v55, 0x3b808081, v29            ; 0x3b808081=0.003921569f
  82d8: v_mul_legacy_f32_e32 v66, 0x3b808081, v31            ; 0x3b808081=0.003921569f
  82e0: v_cvt_f32_ubyte0_e32 v51, v64
  82e4: v_mul_legacy_f32_e32 v53, v50, v50
  82e8: v_cvt_f32_ubyte0_e32 v28, v59
  82ec: v_mul_legacy_f32_e32 v31, v55, v55
  82f0: v_cvt_f32_ubyte0_e32 v23, v60
  82f4: v_cvt_f32_ubyte0_e32 v29, v65
  82f8: v_mul_legacy_f32_e32 v49, v49, v49
  82fc: v_mul_legacy_f32_e32 v50, v66, v66
  8300: v_mov_b32_e32 v55, v42
  8304: s_waitcnt lgkmcnt(0)
  8308: s_and_saveexec_b32 s35, s1
  830c: s_cbranch_execz 0xe0                                 ; -> L_8690
  8310: s_load_dwordx8 s[24:31], s[80:81], 0xe0
  8318: v_mul_legacy_f32_e32 v26, s62, v62
  831c: v_mul_legacy_f32_e32 v54, s63, v61
  8320: v_add_f32_e64 v61, s36, s36
  8328: v_mov_b32_e32 v62, 0x40400000                        ; 0x40400000=3f
  8330: v_cmp_gt_f32_e64 s1, 0, v22
  8338: v_add_f32_e32 v55, v58, v58
  833c: v_sub_f32_e32 v58, 1.0, v63
  8340: v_mul_legacy_f32_e64 v67, |v22|, v61
  8348: v_cmp_ne_u32_e64 s2, 0, v64
  8350: v_cndmask_b32_e64 v69, 0x41900000, v62, s1           ; 0x41900000=18f
  835c: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  8364: s_buffer_load_dwordx4 s[68:71], s[40:43], 16
  836c: s_buffer_load_dwordx4 s[72:75], s[40:43], 28
  8374: s_buffer_load_dwordx4 s[64:67], s[40:43], 40
  837c: v_rcp_f32_e32 v66, s61
  8380: v_add_f32_e32 v56, v56, v56
  8384: v_fma_f32 v55, -v55, s63, 1.0
  838c: v_cmp_ne_u32_e64 s1, 0, v65
  8394: v_max_f32_e32 v68, 1.0, v48
  8398: s_waitcnt lgkmcnt(0)
  839c: image_gather4_lz v[61:64], [v26,v54], s[24:31], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  83a8: v_fma_f32 v56, v56, s62, -1.0
  83b0: v_cmp_ne_u32_e64 s3, 0, v60
  83b8: v_mov_b32_e32 v26, 1.0
  83bc: v_mul_legacy_f32_e32 v54, v67, v66
  83c0: v_fma_f32 v65, s13, v58, s14
  83c8: v_fma_f32 v66, s9, v58, s10
  83d0: v_fma_f32 v58, s17, v58, s18
  83d8: v_fma_f32 v67, v55, s73, s74
  83e0: v_fma_f32 v70, v55, s69, s70
  83e8: v_fmac_f32_e32 v65, s12, v57
  83ec: v_fmac_f32_e32 v66, s8, v57
  83f0: v_fma_f32 v55, v55, s65, s66
  83f8: v_fmac_f32_e32 v58, s16, v57
  83fc: v_mul_f32_e32 v57, v68, v69
  8400: v_fmac_f32_e32 v67, s72, v56
  8404: v_fmac_f32_e32 v70, s68, v56
  8408: v_fmac_f32_e32 v55, s64, v56
  840c: v_cmp_ne_u32_e64 s8, 0, v59
  8414: v_mul_legacy_f32_e32 v56, v57, v54
  8418: v_mov_b32_e32 v54, -1
  841c: s_waitcnt vmcnt(0)
  8420: v_mul_legacy_f32_e64 v57, v65, |v63|
  8428: v_mul_legacy_f32_e64 v71, v65, |v62|
  8430: v_mul_legacy_f32_e64 v60, v65, |v64|
  8438: v_mul_legacy_f32_e64 v68, v66, |v63|
  8440: v_mul_legacy_f32_e64 v65, v65, |v61|
  8448: v_fma_f32 v57, v67, |v22|, -v57
  8450: v_fma_f32 v71, v67, |v22|, -v71
  8458: v_mul_legacy_f32_e64 v72, v66, |v62|
  8460: v_mul_legacy_f32_e64 v59, v66, |v64|
  8468: v_fma_f32 v60, v67, |v22|, -v60
  8470: v_fma_f32 v65, v67, |v22|, -v65
  8478: v_mul_legacy_f32_e64 v63, v58, |v63|
  8480: v_fma_f32 v68, v70, |v22|, -v68
  8488: v_mul_legacy_f32_e64 v62, v58, |v62|
  8490: v_add_f32_e32 v57, s21, v57
  8494: v_fma_f32 v67, v70, |v22|, -v72
  849c: v_mul_legacy_f32_e64 v66, v66, |v61|
  84a4: v_add_f32_e32 v71, s21, v71
  84a8: v_mul_legacy_f32_e64 v64, v58, |v64|
  84b0: v_fma_f32 v59, v70, |v22|, -v59
  84b8: v_add_f32_e32 v60, s21, v60
  84bc: v_fma_f32 v63, v55, |v22|, -v63
  84c4: v_fma_f32 v62, v55, |v22|, -v62
  84cc: v_mul_legacy_f32_e64 v72, -s33, v57
  84d4: v_add_f32_e32 v68, s20, v68
  84d8: v_mul_legacy_f32_e32 v57, v57, v57
  84dc: v_mul_legacy_f32_e64 v58, v58, |v61|
  84e4: v_fma_f32 v61, v70, |v22|, -v66
  84ec: v_add_f32_e32 v66, s20, v67
  84f0: v_mul_legacy_f32_e64 v67, -s33, v71
  84f8: v_mul_legacy_f32_e32 v70, v71, v71
  84fc: v_add_f32_e32 v65, s21, v65
  8500: v_fma_f32 v64, v55, |v22|, -v64
  8508: v_mul_legacy_f32_e64 v69, -s33, v60
  8510: v_add_f32_e32 v59, s20, v59
  8514: v_mul_legacy_f32_e32 v60, v60, v60
  8518: v_fma_f32 v55, v55, |v22|, -v58
  8520: v_add_f32_e32 v58, s20, v61
  8524: v_mul_legacy_f32_e64 v61, -s33, v65
  852c: v_mul_legacy_f32_e32 v65, v65, v65
  8530: v_add_f32_e32 v63, s22, v63
  8534: v_fmac_f32_e64 v72, -s32, v68
  853c: v_fmac_f32_e32 v57, v68, v68
  8540: v_add_f32_e32 v62, s22, v62
  8544: v_fmac_f32_e64 v67, -s32, v66
  854c: v_fmac_f32_e32 v70, v66, v66
  8550: v_add_f32_e32 v64, s22, v64
  8554: v_fmac_f32_e64 v69, -s32, v59
  855c: v_fmac_f32_e32 v60, v59, v59
  8560: v_fmac_f32_e64 v72, -s34, v63
  8568: v_fmac_f32_e32 v57, v63, v63
  856c: v_add_f32_e32 v55, s22, v55
  8570: v_fmac_f32_e64 v61, -s32, v58
  8578: v_fmac_f32_e32 v65, v58, v58
  857c: v_fmac_f32_e64 v67, -s34, v62
  8584: v_fmac_f32_e32 v70, v62, v62
  8588: v_fmac_f32_e64 v69, -s34, v64
  8590: v_fmac_f32_e32 v60, v64, v64
  8594: v_fmac_f32_e64 v61, -s34, v55
  859c: v_fmac_f32_e32 v65, v55, v55
  85a0: v_fmac_f32_e64 v57, -v72, v72
  85a8: v_fmac_f32_e64 v70, -v67, v67
  85b0: v_fmac_f32_e64 v60, -v69, v69
  85b8: v_fmac_f32_e64 v65, -v61, v61
  85c0: v_sqrt_f32_e32 v55, v57
  85c4: v_sqrt_f32_e32 v57, v70
  85c8: v_sqrt_f32_e32 v58, v60
  85cc: v_cmp_lt_f32_e64 s12, v55, v56
  85d4: v_sqrt_f32_e32 v59, v65
  85d8: v_cmp_lt_f32_e64 s11, v57, v56
  85e0: s_and_b32 s2, s2, s12
  85e4: v_cndmask_b32_e64 v55, 0, 1.0, s2
  85ec: v_cmp_lt_f32_e64 s10, v58, v56
  85f4: s_and_b32 s1, s1, s11
  85f8: v_mul_legacy_f32_e32 v52, v52, v55
  85fc: v_cmp_lt_f32_e64 s9, v59, v56
  8604: v_cndmask_b32_e64 v56, 0, 1.0, s1
  860c: s_and_b32 s1, s8, s10
  8610: v_cndmask_b32_e64 v57, 0, 1.0, s1
  8618: s_and_b32 s1, s3, s9
  861c: v_mul_legacy_f32_e32 v33, v33, v56
  8620: v_cndmask_b32_e64 v58, 0, 1.0, s1
  8628: s_mov_b32 s1, exec_lo
  862c: v_fma_f32 v55, v27, v57, v52
  8634: v_mul_legacy_f32_e32 v56, v27, v57
  8638: v_fma_f32 v59, v32, v58, v33
  8640: v_mul_legacy_f32_e32 v27, v32, v58
  8644: v_add_f32_e32 v32, v55, v59
  8648: v_mov_b32_e32 v55, v42
  864c: v_cmpx_lt_f32_e32 0x38d1b717, v32                    ; 0x38d1b717=0.0001f
  8654: s_cbranch_execz 14                                   ; -> L_8690
  8658: v_rcp_f32_e32 v32, v32
  865c: v_mul_legacy_f32_e32 v52, v32, v52
  8660: v_mul_legacy_f32_e32 v54, v32, v56
  8664: v_mul_legacy_f32_e32 v33, v32, v33
  8668: v_mul_legacy_f32_e32 v26, v51, v52
  866c: v_mul_legacy_f32_e32 v55, v53, v52
  8670: v_fmac_f32_e32 v26, v28, v54
  8674: v_fmac_f32_e32 v55, v49, v54
  8678: v_mul_legacy_f32_e32 v28, v32, v27
  867c: v_mov_b32_e32 v54, 0
  8680: v_fmac_f32_e32 v26, v29, v33
  8684: v_fmac_f32_e32 v55, v50, v33
  8688: v_fmac_f32_e32 v26, v23, v28
  868c: v_fmac_f32_e32 v55, v31, v28
L_8690:
  8690: s_mov_b32 exec_lo, s35
  8694: v_cmp_eq_u32_e64 s1, -1, v54
  869c: v_cndmask_b32_e64 v23, 0, 1, s1
  86a4: s_and_saveexec_b32 s2, s1
  86a8: v_rcp_f32_e64 v27, |v22|
  86b0: v_fma_f32 v29, -v16, v27, 1.0
  86b8: v_cmp_ge_f32_e64 s1, |v29|, v47
  86c0: v_cndmask_b32_e64 v23, 0, v23, s1
  86c8: s_mov_b32 exec_lo, s2
  86cc: v_cmp_ne_u32_e64 s1, 0, v23
  86d4: v_cndmask_b32_e64 v23, 0, -1, s1
L_86dc:
  86dc: s_mov_b32 exec_lo, s38
  86e0: s_mov_b32 s1, exec_lo
  86e4: v_cmpx_eq_u32_e32 -1, v23
  86e8: s_cbranch_execz 65                                   ; -> L_87f0
  86ec: v_rcp_f32_e64 v23, |v45|
  86f4: v_mul_legacy_f32_e32 v55, 0x3e800000, v39            ; 0x3e800000=0.25f
  86fc: v_rcp_f32_e32 v31, v16
  8700: v_fmac_f32_e32 v55, 0x3e800000, v42                  ; 0x3e800000=0.25f
  8708: v_rcp_f32_e64 v28, |v46|
  8710: v_fma_f32 v23, -|v22|, v23, 1.0
  8718: v_fmac_f32_e32 v55, 0x3e800000, v36                  ; 0x3e800000=0.25f
  8720: v_rcp_f32_e64 v27, |v44|
  8728: v_fma_f32 v26, -|v22|, v31, 1.0
  8730: v_cmp_gt_f32_e64 s3, 0x3ccccccd, |v23|               ; 0x3ccccccd=0.025f
  873c: v_fmac_f32_e32 v55, 0x3e800000, v35                  ; 0x3e800000=0.25f
  8744: v_fma_f32 v28, -|v22|, v28, 1.0
  874c: v_cmp_gt_f32_e64 s2, 0x3ccccccd, |v26|               ; 0x3ccccccd=0.025f
  8758: v_mov_b32_e32 v26, 0
  875c: v_fma_f32 v22, -|v22|, v27, 1.0
  8764: v_cmp_gt_f32_e64 s9, 0x3ccccccd, |v28|               ; 0x3ccccccd=0.025f
  8770: s_or_b32 s10, s2, s3
  8774: v_cndmask_b32_e64 v28, 0, 1.0, s3
  877c: v_cndmask_b32_e64 v27, 0, 1.0, s2
  8784: v_cmp_gt_f32_e64 s8, 0x3ccccccd, |v22|               ; 0x3ccccccd=0.025f
  8790: v_cndmask_b32_e64 v23, 0, 1.0, s9
  8798: v_cndmask_b32_e64 v22, 0, 1.0, s8
  87a0: s_or_b32 s2, s10, s8
  87a4: s_or_b32 s2, s2, s9
  87a8: s_and_saveexec_b32 s2, s2
  87ac: s_cbranch_execz 16                                   ; -> L_87f0
  87b0: v_add_f32_e32 v26, v27, v28
  87b4: v_add_f32_e32 v29, v22, v23
  87b8: v_add_f32_e32 v26, v26, v29
  87bc: v_rcp_f32_e32 v29, v26
  87c0: v_mul_legacy_f32_e32 v26, v29, v28
  87c4: v_mul_legacy_f32_e32 v33, v29, v27
  87c8: v_mul_legacy_f32_e32 v28, v29, v23
  87cc: v_mul_legacy_f32_e32 v29, v29, v22
  87d0: v_mul_legacy_f32_e32 v55, v39, v26
  87d4: v_mul_legacy_f32_e32 v26, v41, v26
  87d8: v_fmac_f32_e32 v55, v42, v33
  87dc: v_fmac_f32_e32 v26, v40, v33
  87e0: v_fmac_f32_e32 v55, v36, v28
  87e4: v_fmac_f32_e32 v26, v43, v28
  87e8: v_fmac_f32_e32 v55, v35, v29
  87ec: v_fmac_f32_e32 v26, v34, v29
L_87f0:
  87f0: s_mov_b32 exec_lo, s1
  87f4: v_cmp_le_f32_e64 s1, 0x39800000, v55                 ; 0x39800000=0.0002441406f
  8800: s_and_b32 s2, s84, exec_lo
  8804: v_cndmask_b32_e64 v27, 0, v55, s1
  880c: s_and_b32 s1, s84, exec_lo
  8810: s_ff1_i32_b32 s1, s1
  8814: v_readlane_b32 s1, v27, s1
  881c: v_cmp_eq_f32_e64 s1, s1, v27
  8824: s_and_b32 s1, s1, s2
  8828: s_xor_b32 s1, s1, s2
  882c: s_bcnt1_i32_b32 s1, s1
  8830: s_cbranch_scc1 15                                    ; -> L_8870
  8834: v_cmp_ne_u32_e64 s1, 0, v24
  883c: v_cmp_eq_f32_e64 s3, 0, v27
  8844: v_cmp_ne_u32_e64 s2, 0, v25
  884c: v_cmp_eq_f32_e64 s8, 1.0, v27
  8854: s_and_b32 s1, s1, s3
  8858: v_cndmask_b32_e64 v22, 0, 1, s1
  8860: s_and_b32 s1, s2, s8
  8864: v_cndmask_b32_e64 v23, 0, 1, s1
  886c: s_branch 4                                           ; -> L_8880
L_8870:
  8870: v_mov_b32_e32 v22, 0
  8874: s_mov_b32 s39, 0
  8878: v_mov_b32_e32 v23, v22
  887c: s_nop 0
L_8880:
  8880: s_and_saveexec_b32 s1, s84
  8884: s_cbranch_execz 19                                   ; -> L_88d4
  8888: v_sqrt_f32_e32 v24, v27
  888c: v_add_f32_e32 v25, 0.5, v26
  8890: s_load_dwordx8 s[8:15], s[80:81], 0x160
  8898: v_cvt_u32_f32_e32 v25, v25
  889c: v_fma_f32 v24, 0x437f0000, v24, 0.5                  ; 0x437f0000=255f
  88a8: v_min_u32_e32 v25, 15, v25
  88ac: v_cvt_u32_f32_e32 v24, v24
  88b0: v_lshl_or_b32 v24, v25, 8, v24
  88b8: v_mov_b32_e32 v25, v24
  88bc: v_mov_b32_e32 v26, v24
  88c0: v_mov_b32_e32 v27, v24
  88c4: s_waitcnt lgkmcnt(0)
  88c8: image_store v[24:27], [v21,v20], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_88d4:
  88d4: s_mov_b32 exec_lo, s1
  88d8: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  88e0: v_nop
  88e4: s_load_dwordx8 s[8:15], s[4:5], 0x320
  88ec: s_mov_b32 s38, exec_lo
  88f0: s_waitcnt lgkmcnt(0)
  88f4: image_load v20, [v19,v18], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  8900: image_load v21, [v19,v18], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  890c: s_waitcnt vmcnt(1)
  8910: v_sub_f32_e32 v20, v30, v20
  8914: s_waitcnt vmcnt(0)
  8918: v_lshrrev_b32_e32 v24, 6, v21
  891c: v_and_b32_e32 v25, 3, v21
  8920: v_and_b32_e32 v21, 7, v21
  8924: v_rcp_f32_e32 v20, v20
  8928: v_and_b32_e32 v24, 1, v24
  892c: v_cmp_eq_u32_e64 s2, 1, v25
  8934: v_cmp_eq_u32_e64 s1, 2, v21
  893c: v_cmp_eq_u32_e64 s3, 1, v24
  8944: s_or_b32 s1, s2, s1
  8948: v_mul_legacy_f32_e32 v20, s37, v20
  894c: s_or_b32 s1, s3, s1
  8950: v_cndmask_b32_e64 v20, v20, -v20, s1
  8958: v_cmpx_eq_u32_e32 -1, v38
  895c: s_cbranch_execz 30                                   ; -> L_89d8
  8960: v_rcp_f32_e64 v21, |v20|
  8968: s_mov_b32 s2, exec_lo
  896c: v_fma_f32 v24, -v16, v21, 1.0
  8974: v_mov_b32_e32 v21, -1
  8978: v_cmpx_gt_f32_e64 0x3ca3d70a, |v24|                  ; 0x3ca3d70a=0.02f
  8984: v_cmp_gt_f32_e64 s1, 0, v20
  898c: v_cndmask_b32_e64 v24, 0, -1, s0
  8994: v_cndmask_b32_e64 v21, 0, -1, s1
  899c: v_cmp_lt_f32_e64 s1, 0, v20
  89a4: v_add_co_ci_u32_e64 v21, s1, 0, v21, s1
  89ac: v_cmp_lt_f32_e64 s1, 0, v17
  89b4: v_add_co_ci_u32_e64 v24, s1, 0, v24, s1
  89bc: v_cmp_ne_u32_e64 s1, v21, v24
  89c4: v_cndmask_b32_e64 v21, 0, -1, s1
  89cc: s_mov_b32 exec_lo, s2
  89d0: v_mov_b32_e32 v24, 0
  89d4: v_mov_b32_e32 v53, v42
L_89d8:
  89d8: s_andn2_b32 exec_lo, s38, exec_lo
  89dc: s_cbranch_execz 0x153                                ; -> L_8f2c
  89e0: s_load_dwordx8 s[16:23], s[80:81], 0x100
  89e8: v_cvt_f32_u32_e32 v24, v18
  89ec: s_buffer_load_dwordx4 s[60:63], s[40:43], 68
  89f4: s_load_dwordx4 s[24:27], s[80:81], null
  89fc: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  8a04: v_cvt_f32_u32_e32 v21, v19
  8a08: v_add_f32_e32 v56, 0.5, v24
  8a0c: s_movk_i32 s56, 0x92
  8a10: s_mov_b32 s57, 0xc00000
  8a18: s_brev_b32 s58, 40
  8a1c: v_add_f32_e32 v54, 0.5, v21
  8a20: s_mov_b32 s59, 0
  8a24: v_mov_b32_e32 v52, -1
  8a28: s_waitcnt lgkmcnt(0)
  8a2c: image_load v[24:25], [v19,v18], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  8a38: v_rcp_f32_e32 v33, s60
  8a3c: s_buffer_load_dwordx4 s[32:35], s[24:27], 0x110
  8a44: v_rcp_f32_e32 v29, s61
  8a48: s_waitcnt vmcnt(0)
  8a4c: v_add_f32_e32 v21, v24, v54
  8a50: v_add_f32_e32 v25, v25, v56
  8a54: v_mov_b32_e32 v24, 1.0
  8a58: v_mul_legacy_f32_e32 v21, s62, v21
  8a5c: v_mul_legacy_f32_e32 v26, s63, v25
  8a60: v_fma_f32 v27, s60, v21, -0.5
  8a68: v_fma_f32 v28, s61, v26, -0.5
  8a70: v_fma_f32 v55, v21, 2.0, -1.0
  8a78: v_fma_f32 v21, v26, 2.0, -1.0
  8a80: v_fma_f32 v61, s63, v25, v26
  8a88: v_floor_f32_e32 v31, v27
  8a8c: v_floor_f32_e32 v32, v28
  8a90: v_fract_f32_e32 v27, v27
  8a94: v_fract_f32_e32 v28, v28
  8a98: v_cmp_lt_f32_e64 s2, |v21|, 1.0
  8aa0: v_add_f32_e32 v60, 1.0, v31
  8aa4: v_add_f32_e32 v59, 1.0, v32
  8aa8: v_cmp_lt_f32_e64 s1, |v55|, 1.0
  8ab0: v_mul_legacy_f32_e32 v31, v60, v33
  8ab4: v_mul_legacy_f32_e32 v32, v59, v29
  8ab8: v_sub_f32_e32 v29, 1.0, v27
  8abc: s_and_b32 s1, s1, s2
  8ac0: image_gather4_lz v[63:66], v[31:32], s[8:15], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  8ac8: v_sub_f32_e32 v32, 1.0, v28
  8acc: v_mul_legacy_f32_e32 v31, v28, v27
  8ad0: v_mul_legacy_f32_e32 v25, v32, v29
  8ad4: v_mul_legacy_f32_e32 v50, v32, v27
  8ad8: v_mul_legacy_f32_e32 v29, v29, v28
  8adc: s_waitcnt vmcnt(0)
  8ae0: v_cvt_f32_ubyte0_e32 v21, v66
  8ae4: v_cvt_f32_ubyte0_e32 v26, v65
  8ae8: v_cvt_f32_ubyte0_e32 v27, v63
  8aec: v_cvt_f32_ubyte0_e32 v28, v64
  8af0: v_bfe_u32 v62, v65, 8, 4
  8af8: v_mul_legacy_f32_e32 v32, 0x3b808081, v21            ; 0x3b808081=0.003921569f
  8b00: v_bfe_u32 v58, v63, 8, 4
  8b08: v_bfe_u32 v63, v64, 8, 4
  8b10: v_mul_legacy_f32_e32 v33, 0x3b808081, v26            ; 0x3b808081=0.003921569f
  8b18: v_bfe_u32 v57, v66, 8, 4
  8b20: v_mul_legacy_f32_e32 v53, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  8b28: v_mul_legacy_f32_e32 v64, 0x3b808081, v28            ; 0x3b808081=0.003921569f
  8b30: v_cvt_f32_ubyte0_e32 v49, v62
  8b34: v_mul_legacy_f32_e32 v51, v33, v33
  8b38: v_cvt_f32_ubyte0_e32 v26, v57
  8b3c: v_mul_legacy_f32_e32 v28, v53, v53
  8b40: v_cvt_f32_ubyte0_e32 v21, v58
  8b44: v_cvt_f32_ubyte0_e32 v27, v63
  8b48: v_mul_legacy_f32_e32 v32, v32, v32
  8b4c: v_mul_legacy_f32_e32 v33, v64, v64
  8b50: v_mov_b32_e32 v53, v42
  8b54: s_waitcnt lgkmcnt(0)
  8b58: s_and_saveexec_b32 s35, s1
  8b5c: s_cbranch_execz 0xe0                                 ; -> L_8ee0
  8b60: s_load_dwordx8 s[24:31], s[80:81], 0xe0
  8b68: v_mul_legacy_f32_e32 v24, s62, v60
  8b6c: v_mul_legacy_f32_e32 v52, s63, v59
  8b70: v_add_f32_e64 v59, s36, s36
  8b78: v_mov_b32_e32 v60, 0x40400000                        ; 0x40400000=3f
  8b80: v_cmp_gt_f32_e64 s1, 0, v20
  8b88: v_add_f32_e32 v53, v56, v56
  8b8c: v_sub_f32_e32 v56, 1.0, v61
  8b90: v_mul_legacy_f32_e64 v65, |v20|, v59
  8b98: v_cmp_ne_u32_e64 s2, 0, v62
  8ba0: v_cndmask_b32_e64 v67, 0x41900000, v60, s1           ; 0x41900000=18f
  8bac: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  8bb4: s_buffer_load_dwordx4 s[68:71], s[40:43], 16
  8bbc: s_buffer_load_dwordx4 s[72:75], s[40:43], 28
  8bc4: s_buffer_load_dwordx4 s[64:67], s[40:43], 40
  8bcc: v_rcp_f32_e32 v64, s61
  8bd0: v_add_f32_e32 v54, v54, v54
  8bd4: v_fma_f32 v53, -v53, s63, 1.0
  8bdc: v_cmp_ne_u32_e64 s1, 0, v63
  8be4: v_max_f32_e32 v66, 1.0, v48
  8be8: s_waitcnt lgkmcnt(0)
  8bec: image_gather4_lz v[59:62], [v24,v52], s[24:31], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  8bf8: v_fma_f32 v54, v54, s62, -1.0
  8c00: v_cmp_ne_u32_e64 s3, 0, v58
  8c08: v_mov_b32_e32 v24, 1.0
  8c0c: v_mul_legacy_f32_e32 v52, v65, v64
  8c10: v_fma_f32 v63, s13, v56, s14
  8c18: v_fma_f32 v64, s9, v56, s10
  8c20: v_fma_f32 v56, s17, v56, s18
  8c28: v_fma_f32 v65, v53, s73, s74
  8c30: v_fma_f32 v68, v53, s69, s70
  8c38: v_fmac_f32_e32 v63, s12, v55
  8c3c: v_fmac_f32_e32 v64, s8, v55
  8c40: v_fma_f32 v53, v53, s65, s66
  8c48: v_fmac_f32_e32 v56, s16, v55
  8c4c: v_mul_f32_e32 v55, v66, v67
  8c50: v_fmac_f32_e32 v65, s72, v54
  8c54: v_fmac_f32_e32 v68, s68, v54
  8c58: v_fmac_f32_e32 v53, s64, v54
  8c5c: v_cmp_ne_u32_e64 s8, 0, v57
  8c64: v_mul_legacy_f32_e32 v54, v55, v52
  8c68: v_mov_b32_e32 v52, -1
  8c6c: s_waitcnt vmcnt(0)
  8c70: v_mul_legacy_f32_e64 v55, v63, |v61|
  8c78: v_mul_legacy_f32_e64 v69, v63, |v60|
  8c80: v_mul_legacy_f32_e64 v58, v63, |v62|
  8c88: v_mul_legacy_f32_e64 v66, v64, |v61|
  8c90: v_mul_legacy_f32_e64 v63, v63, |v59|
  8c98: v_fma_f32 v55, v65, |v20|, -v55
  8ca0: v_fma_f32 v69, v65, |v20|, -v69
  8ca8: v_mul_legacy_f32_e64 v70, v64, |v60|
  8cb0: v_mul_legacy_f32_e64 v57, v64, |v62|
  8cb8: v_fma_f32 v58, v65, |v20|, -v58
  8cc0: v_fma_f32 v63, v65, |v20|, -v63
  8cc8: v_mul_legacy_f32_e64 v61, v56, |v61|
  8cd0: v_fma_f32 v66, v68, |v20|, -v66
  8cd8: v_mul_legacy_f32_e64 v60, v56, |v60|
  8ce0: v_add_f32_e32 v55, s21, v55
  8ce4: v_fma_f32 v65, v68, |v20|, -v70
  8cec: v_mul_legacy_f32_e64 v64, v64, |v59|
  8cf4: v_add_f32_e32 v69, s21, v69
  8cf8: v_mul_legacy_f32_e64 v62, v56, |v62|
  8d00: v_fma_f32 v57, v68, |v20|, -v57
  8d08: v_add_f32_e32 v58, s21, v58
  8d0c: v_fma_f32 v61, v53, |v20|, -v61
  8d14: v_fma_f32 v60, v53, |v20|, -v60
  8d1c: v_mul_legacy_f32_e64 v70, -s33, v55
  8d24: v_add_f32_e32 v66, s20, v66
  8d28: v_mul_legacy_f32_e32 v55, v55, v55
  8d2c: v_mul_legacy_f32_e64 v56, v56, |v59|
  8d34: v_fma_f32 v59, v68, |v20|, -v64
  8d3c: v_add_f32_e32 v64, s20, v65
  8d40: v_mul_legacy_f32_e64 v65, -s33, v69
  8d48: v_mul_legacy_f32_e32 v68, v69, v69
  8d4c: v_add_f32_e32 v63, s21, v63
  8d50: v_fma_f32 v62, v53, |v20|, -v62
  8d58: v_mul_legacy_f32_e64 v67, -s33, v58
  8d60: v_add_f32_e32 v57, s20, v57
  8d64: v_mul_legacy_f32_e32 v58, v58, v58
  8d68: v_fma_f32 v53, v53, |v20|, -v56
  8d70: v_add_f32_e32 v56, s20, v59
  8d74: v_mul_legacy_f32_e64 v59, -s33, v63
  8d7c: v_mul_legacy_f32_e32 v63, v63, v63
  8d80: v_add_f32_e32 v61, s22, v61
  8d84: v_fmac_f32_e64 v70, -s32, v66
  8d8c: v_fmac_f32_e32 v55, v66, v66
  8d90: v_add_f32_e32 v60, s22, v60
  8d94: v_fmac_f32_e64 v65, -s32, v64
  8d9c: v_fmac_f32_e32 v68, v64, v64
  8da0: v_add_f32_e32 v62, s22, v62
  8da4: v_fmac_f32_e64 v67, -s32, v57
  8dac: v_fmac_f32_e32 v58, v57, v57
  8db0: v_fmac_f32_e64 v70, -s34, v61
  8db8: v_fmac_f32_e32 v55, v61, v61
  8dbc: v_add_f32_e32 v53, s22, v53
  8dc0: v_fmac_f32_e64 v59, -s32, v56
  8dc8: v_fmac_f32_e32 v63, v56, v56
  8dcc: v_fmac_f32_e64 v65, -s34, v60
  8dd4: v_fmac_f32_e32 v68, v60, v60
  8dd8: v_fmac_f32_e64 v67, -s34, v62
  8de0: v_fmac_f32_e32 v58, v62, v62
  8de4: v_fmac_f32_e64 v59, -s34, v53
  8dec: v_fmac_f32_e32 v63, v53, v53
  8df0: v_fmac_f32_e64 v55, -v70, v70
  8df8: v_fmac_f32_e64 v68, -v65, v65
  8e00: v_fmac_f32_e64 v58, -v67, v67
  8e08: v_fmac_f32_e64 v63, -v59, v59
  8e10: v_sqrt_f32_e32 v53, v55
  8e14: v_sqrt_f32_e32 v55, v68
  8e18: v_sqrt_f32_e32 v56, v58
  8e1c: v_cmp_lt_f32_e64 s12, v53, v54
  8e24: v_sqrt_f32_e32 v57, v63
  8e28: v_cmp_lt_f32_e64 s11, v55, v54
  8e30: s_and_b32 s2, s2, s12
  8e34: v_cndmask_b32_e64 v53, 0, 1.0, s2
  8e3c: v_cmp_lt_f32_e64 s10, v56, v54
  8e44: s_and_b32 s1, s1, s11
  8e48: v_mul_legacy_f32_e32 v50, v50, v53
  8e4c: v_cmp_lt_f32_e64 s9, v57, v54
  8e54: v_cndmask_b32_e64 v54, 0, 1.0, s1
  8e5c: s_and_b32 s1, s8, s10
  8e60: v_cndmask_b32_e64 v55, 0, 1.0, s1
  8e68: s_and_b32 s1, s3, s9
  8e6c: v_mul_legacy_f32_e32 v31, v31, v54
  8e70: v_cndmask_b32_e64 v56, 0, 1.0, s1
  8e78: s_mov_b32 s1, exec_lo
  8e7c: v_fma_f32 v53, v25, v55, v50
  8e84: v_mul_legacy_f32_e32 v54, v25, v55
  8e88: v_fma_f32 v57, v29, v56, v31
  8e90: v_mul_legacy_f32_e32 v25, v29, v56
  8e94: v_add_f32_e32 v29, v53, v57
  8e98: v_mov_b32_e32 v53, v42
  8e9c: v_cmpx_lt_f32_e32 0x38d1b717, v29                    ; 0x38d1b717=0.0001f
  8ea4: s_cbranch_execz 14                                   ; -> L_8ee0
  8ea8: v_rcp_f32_e32 v29, v29
  8eac: v_mul_legacy_f32_e32 v50, v29, v50
  8eb0: v_mul_legacy_f32_e32 v52, v29, v54
  8eb4: v_mul_legacy_f32_e32 v31, v29, v31
  8eb8: v_mul_legacy_f32_e32 v24, v49, v50
  8ebc: v_mul_legacy_f32_e32 v53, v51, v50
  8ec0: v_fmac_f32_e32 v24, v26, v52
  8ec4: v_fmac_f32_e32 v53, v32, v52
  8ec8: v_mul_legacy_f32_e32 v26, v29, v25
  8ecc: v_mov_b32_e32 v52, 0
  8ed0: v_fmac_f32_e32 v24, v27, v31
  8ed4: v_fmac_f32_e32 v53, v33, v31
  8ed8: v_fmac_f32_e32 v24, v21, v26
  8edc: v_fmac_f32_e32 v53, v28, v26
L_8ee0:
  8ee0: s_mov_b32 exec_lo, s35
  8ee4: v_cmp_eq_u32_e64 s1, -1, v52
  8eec: v_cndmask_b32_e64 v21, 0, 1, s1
  8ef4: s_and_saveexec_b32 s2, s1
  8ef8: v_rcp_f32_e64 v25, |v20|
  8f00: v_fma_f32 v25, -v16, v25, 1.0
  8f08: v_cmp_ge_f32_e64 s1, |v25|, v47
  8f10: v_cndmask_b32_e64 v21, 0, v21, s1
  8f18: s_mov_b32 exec_lo, s2
  8f1c: v_cmp_ne_u32_e64 s1, 0, v21
  8f24: v_cndmask_b32_e64 v21, 0, -1, s1
L_8f2c:
  8f2c: s_mov_b32 exec_lo, s38
  8f30: s_mov_b32 s1, exec_lo
  8f34: v_cmpx_eq_u32_e32 -1, v21
  8f38: s_cbranch_execz 65                                   ; -> L_9040
  8f3c: v_rcp_f32_e64 v21, |v45|
  8f44: v_mul_legacy_f32_e32 v53, 0x3e800000, v39            ; 0x3e800000=0.25f
  8f4c: v_rcp_f32_e32 v27, v16
  8f50: v_fmac_f32_e32 v53, 0x3e800000, v42                  ; 0x3e800000=0.25f
  8f58: v_rcp_f32_e64 v26, |v46|
  8f60: v_fma_f32 v21, -|v20|, v21, 1.0
  8f68: v_fmac_f32_e32 v53, 0x3e800000, v36                  ; 0x3e800000=0.25f
  8f70: v_rcp_f32_e64 v25, |v44|
  8f78: v_fma_f32 v24, -|v20|, v27, 1.0
  8f80: v_cmp_gt_f32_e64 s3, 0x3ccccccd, |v21|               ; 0x3ccccccd=0.025f
  8f8c: v_fmac_f32_e32 v53, 0x3e800000, v35                  ; 0x3e800000=0.25f
  8f94: v_fma_f32 v26, -|v20|, v26, 1.0
  8f9c: v_cmp_gt_f32_e64 s2, 0x3ccccccd, |v24|               ; 0x3ccccccd=0.025f
  8fa8: v_mov_b32_e32 v24, 0
  8fac: v_fma_f32 v20, -|v20|, v25, 1.0
  8fb4: v_cmp_gt_f32_e64 s9, 0x3ccccccd, |v26|               ; 0x3ccccccd=0.025f
  8fc0: s_or_b32 s10, s2, s3
  8fc4: v_cndmask_b32_e64 v26, 0, 1.0, s3
  8fcc: v_cndmask_b32_e64 v25, 0, 1.0, s2
  8fd4: v_cmp_gt_f32_e64 s8, 0x3ccccccd, |v20|               ; 0x3ccccccd=0.025f
  8fe0: v_cndmask_b32_e64 v21, 0, 1.0, s9
  8fe8: v_cndmask_b32_e64 v20, 0, 1.0, s8
  8ff0: s_or_b32 s2, s10, s8
  8ff4: s_or_b32 s2, s2, s9
  8ff8: s_and_saveexec_b32 s2, s2
  8ffc: s_cbranch_execz 16                                   ; -> L_9040
  9000: v_add_f32_e32 v24, v25, v26
  9004: v_add_f32_e32 v27, v20, v21
  9008: v_add_f32_e32 v24, v24, v27
  900c: v_rcp_f32_e32 v27, v24
  9010: v_mul_legacy_f32_e32 v24, v27, v26
  9014: v_mul_legacy_f32_e32 v31, v27, v25
  9018: v_mul_legacy_f32_e32 v26, v27, v21
  901c: v_mul_legacy_f32_e32 v20, v27, v20
  9020: v_mul_legacy_f32_e32 v53, v39, v24
  9024: v_mul_legacy_f32_e32 v24, v41, v24
  9028: v_fmac_f32_e32 v53, v42, v31
  902c: v_fmac_f32_e32 v24, v40, v31
  9030: v_fmac_f32_e32 v53, v36, v26
  9034: v_fmac_f32_e32 v24, v43, v26
  9038: v_fmac_f32_e32 v53, v35, v20
  903c: v_fmac_f32_e32 v24, v34, v20
L_9040:
  9040: s_mov_b32 exec_lo, s1
  9044: v_cmp_le_f32_e64 s1, 0x39800000, v53                 ; 0x39800000=0.0002441406f
  9050: s_and_b32 s2, s84, exec_lo
  9054: v_cndmask_b32_e64 v25, 0, v53, s1
  905c: s_and_b32 s1, s84, exec_lo
  9060: s_ff1_i32_b32 s1, s1
  9064: v_readlane_b32 s1, v25, s1
  906c: v_cmp_eq_f32_e64 s1, s1, v25
  9074: s_and_b32 s1, s1, s2
  9078: s_xor_b32 s1, s1, s2
  907c: s_bcnt1_i32_b32 s1, s1
  9080: s_cbranch_scc1 15                                    ; -> L_90c0
  9084: v_cmp_ne_u32_e64 s1, 0, v22
  908c: v_cmp_eq_f32_e64 s3, 0, v25
  9094: v_cmp_ne_u32_e64 s2, 0, v23
  909c: v_cmp_eq_f32_e64 s8, 1.0, v25
  90a4: s_and_b32 s1, s1, s3
  90a8: v_cndmask_b32_e64 v20, 0, 1, s1
  90b0: s_and_b32 s1, s2, s8
  90b4: v_cndmask_b32_e64 v21, 0, 1, s1
  90bc: s_branch 4                                           ; -> L_90d0
L_90c0:
  90c0: v_mov_b32_e32 v20, 0
  90c4: s_mov_b32 s39, 0
  90c8: v_mov_b32_e32 v21, v20
  90cc: s_nop 0
L_90d0:
  90d0: s_and_saveexec_b32 s1, s84
  90d4: s_cbranch_execz 19                                   ; -> L_9124
  90d8: v_sqrt_f32_e32 v22, v25
  90dc: v_add_f32_e32 v23, 0.5, v24
  90e0: s_load_dwordx8 s[8:15], s[80:81], 0x160
  90e8: v_cvt_u32_f32_e32 v23, v23
  90ec: v_fma_f32 v22, 0x437f0000, v22, 0.5                  ; 0x437f0000=255f
  90f8: v_min_u32_e32 v23, 15, v23
  90fc: v_cvt_u32_f32_e32 v22, v22
  9100: v_lshl_or_b32 v22, v23, 8, v22
  9108: v_mov_b32_e32 v23, v22
  910c: v_mov_b32_e32 v24, v22
  9110: v_mov_b32_e32 v25, v22
  9114: s_waitcnt lgkmcnt(0)
  9118: image_store v[22:25], [v19,v18], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_9124:
  9124: s_mov_b32 exec_lo, s1
  9128: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  9130: v_nop
  9134: s_load_dwordx8 s[8:15], s[4:5], 0x320
  913c: s_waitcnt lgkmcnt(0)
  9140: image_load v23, [v15,v14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  914c: image_load v19, [v15,v14], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  9158: s_waitcnt vmcnt(1)
  915c: v_sub_f32_e32 v18, v30, v23
  9160: s_waitcnt vmcnt(0)
  9164: v_lshrrev_b32_e32 v22, 6, v19
  9168: v_and_b32_e32 v23, 3, v19
  916c: v_and_b32_e32 v19, 7, v19
  9170: v_rcp_f32_e32 v18, v18
  9174: v_and_b32_e32 v22, 1, v22
  9178: v_cmp_eq_u32_e64 s2, 1, v23
  9180: v_cmp_eq_u32_e64 s1, 2, v19
  9188: v_cmp_eq_u32_e64 s3, 1, v22
  9190: s_or_b32 s1, s2, s1
  9194: v_mul_legacy_f32_e32 v18, s37, v18
  9198: s_or_b32 s1, s3, s1
  919c: s_mov_b32 s37, exec_lo
  91a0: v_cndmask_b32_e64 v18, v18, -v18, s1
  91a8: v_cmpx_eq_u32_e32 -1, v38
  91ac: s_cbranch_execz 30                                   ; -> L_9228
  91b0: v_rcp_f32_e64 v19, |v18|
  91b8: s_mov_b32 s2, exec_lo
  91bc: v_fma_f32 v22, -v16, v19, 1.0
  91c4: v_mov_b32_e32 v19, -1
  91c8: v_cmpx_gt_f32_e64 0x3ca3d70a, |v22|                  ; 0x3ca3d70a=0.02f
  91d4: v_cmp_gt_f32_e64 s1, 0, v18
  91dc: v_cndmask_b32_e64 v22, 0, -1, s0
  91e4: v_cmp_lt_f32_e64 s0, 0, v18
  91ec: v_cndmask_b32_e64 v19, 0, -1, s1
  91f4: v_add_co_ci_u32_e64 v19, s0, 0, v19, s0
  91fc: v_cmp_lt_f32_e64 s0, 0, v17
  9204: v_add_co_ci_u32_e64 v17, s0, 0, v22, s0
  920c: v_cmp_ne_u32_e64 s0, v19, v17
  9214: v_cndmask_b32_e64 v19, 0, -1, s0
  921c: s_mov_b32 exec_lo, s2
  9220: v_mov_b32_e32 v17, 0
  9224: v_mov_b32_e32 v49, v42
L_9228:
  9228: s_andn2_b32 exec_lo, s37, exec_lo
  922c: s_cbranch_execz 0x153                                ; -> L_977c
  9230: s_load_dwordx8 s[16:23], s[80:81], 0x100
  9238: s_buffer_load_dwordx4 s[0:3], s[40:43], 68
  9240: s_load_dwordx4 s[24:27], s[80:81], null
  9248: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  9250: v_cvt_f32_u32_e32 v17, v15
  9254: v_cvt_f32_u32_e32 v19, v14
  9258: s_movk_i32 s56, 0x92
  925c: s_mov_b32 s57, 0xc00000
  9264: s_brev_b32 s58, 40
  9268: v_add_f32_e32 v50, 0.5, v17
  926c: v_add_f32_e32 v52, 0.5, v19
  9270: s_mov_b32 s59, 0
  9274: v_mov_b32_e32 v33, -1
  9278: s_waitcnt lgkmcnt(0)
  927c: image_load v[25:26], [v15,v14], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  9288: s_buffer_load_dwordx4 s[32:35], s[24:27], 0x110
  9290: s_waitcnt vmcnt(0)
  9294: v_add_f32_e32 v30, v26, v52
  9298: v_add_f32_e32 v17, v25, v50
  929c: v_rcp_f32_e32 v26, s1
  92a0: v_mul_legacy_f32_e32 v23, s3, v30
  92a4: v_mul_legacy_f32_e32 v22, s2, v17
  92a8: v_rcp_f32_e32 v17, s0
  92ac: v_fma_f32 v25, s1, v23, -0.5
  92b4: v_fma_f32 v24, s0, v22, -0.5
  92bc: v_fma_f32 v51, v22, 2.0, -1.0
  92c4: v_fma_f32 v22, v23, 2.0, -1.0
  92cc: v_fma_f32 v57, s3, v30, v23
  92d4: v_floor_f32_e32 v28, v25
  92d8: v_floor_f32_e32 v27, v24
  92dc: v_fract_f32_e32 v25, v25
  92e0: v_fract_f32_e32 v24, v24
  92e4: v_cmp_lt_f32_e64 s0, |v51|, 1.0
  92ec: v_add_f32_e32 v55, 1.0, v28
  92f0: v_add_f32_e32 v56, 1.0, v27
  92f4: v_sub_f32_e32 v19, 1.0, v25
  92f8: v_mul_legacy_f32_e32 v28, v55, v26
  92fc: v_mul_legacy_f32_e32 v27, v56, v17
  9300: v_sub_f32_e32 v26, 1.0, v24
  9304: v_mul_legacy_f32_e32 v31, v19, v24
  9308: v_mov_b32_e32 v17, 1.0
  930c: image_gather4_lz v[59:62], v[27:28], s[8:15], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  9314: v_cmp_lt_f32_e64 s8, |v22|, 1.0
  931c: v_mul_legacy_f32_e32 v22, v19, v26
  9320: v_mul_legacy_f32_e32 v27, v25, v24
  9324: v_mul_legacy_f32_e32 v26, v26, v25
  9328: s_and_b32 s0, s0, s8
  932c: s_waitcnt vmcnt(0)
  9330: v_cvt_f32_ubyte0_e32 v19, v62
  9334: v_cvt_f32_ubyte0_e32 v23, v61
  9338: v_cvt_f32_ubyte0_e32 v24, v59
  933c: v_cvt_f32_ubyte0_e32 v25, v60
  9340: v_bfe_u32 v58, v61, 8, 4
  9348: v_mul_legacy_f32_e32 v28, 0x3b808081, v19            ; 0x3b808081=0.003921569f
  9350: v_bfe_u32 v54, v59, 8, 4
  9358: v_bfe_u32 v59, v60, 8, 4
  9360: v_mul_legacy_f32_e32 v29, 0x3b808081, v23            ; 0x3b808081=0.003921569f
  9368: v_bfe_u32 v53, v62, 8, 4
  9370: v_mul_legacy_f32_e32 v49, 0x3b808081, v24            ; 0x3b808081=0.003921569f
  9378: v_mul_legacy_f32_e32 v60, 0x3b808081, v25            ; 0x3b808081=0.003921569f
  9380: v_cvt_f32_ubyte0_e32 v30, v58
  9384: v_mul_legacy_f32_e32 v32, v29, v29
  9388: v_cvt_f32_ubyte0_e32 v23, v53
  938c: v_mul_legacy_f32_e32 v25, v49, v49
  9390: v_cvt_f32_ubyte0_e32 v19, v54
  9394: v_cvt_f32_ubyte0_e32 v24, v59
  9398: v_mul_legacy_f32_e32 v28, v28, v28
  939c: v_mul_legacy_f32_e32 v29, v60, v60
  93a0: v_mov_b32_e32 v49, v42
  93a4: s_waitcnt lgkmcnt(0)
  93a8: s_and_saveexec_b32 s35, s0
  93ac: s_cbranch_execz 0xe0                                 ; -> L_9730
  93b0: s_load_dwordx8 s[24:31], s[80:81], 0xe0
  93b8: v_mul_legacy_f32_e32 v17, s2, v56
  93bc: v_mul_legacy_f32_e32 v33, s3, v55
  93c0: v_add_f32_e64 v55, s36, s36
  93c8: v_mov_b32_e32 v56, 0x40400000                        ; 0x40400000=3f
  93d0: v_cmp_gt_f32_e64 s0, 0, v18
  93d8: v_add_f32_e32 v49, v52, v52
  93dc: v_rcp_f32_e32 v60, s1
  93e0: v_sub_f32_e32 v52, 1.0, v57
  93e4: v_mul_legacy_f32_e64 v61, |v18|, v55
  93ec: v_cndmask_b32_e64 v62, 0x41900000, v56, s0           ; 0x41900000=18f
  93f8: v_cmp_ne_u32_e64 s1, 0, v58
  9400: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  9408: s_buffer_load_dwordx4 s[64:67], s[40:43], 16
  9410: s_buffer_load_dwordx4 s[68:71], s[40:43], 28
  9418: s_buffer_load_dwordx4 s[60:63], s[40:43], 40
  9420: v_add_f32_e32 v50, v50, v50
  9424: v_fma_f32 v49, -v49, s3, 1.0
  942c: v_cmp_ne_u32_e64 s0, 0, v59
  9434: v_cmp_ne_u32_e64 s3, 0, v53
  943c: s_waitcnt lgkmcnt(0)
  9440: image_gather4_lz v[55:58], [v17,v33], s[24:31], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  944c: v_mul_legacy_f32_e32 v33, v61, v60
  9450: v_fma_f32 v50, v50, s2, -1.0
  9458: v_cmp_ne_u32_e64 s2, 0, v54
  9460: v_max_f32_e32 v48, 1.0, v48
  9464: v_mov_b32_e32 v17, 1.0
  9468: v_mul_f32_e32 v48, v48, v62
  946c: v_fma_f32 v59, s13, v52, s14
  9474: v_fma_f32 v60, s9, v52, s10
  947c: v_fma_f32 v61, v49, s69, s70
  9484: v_fma_f32 v63, v49, s65, s66
  948c: v_fma_f32 v52, s17, v52, s18
  9494: v_fmac_f32_e32 v59, s12, v51
  9498: v_fma_f32 v49, v49, s61, s62
  94a0: v_fmac_f32_e32 v60, s8, v51
  94a4: v_fmac_f32_e32 v61, s68, v50
  94a8: v_fmac_f32_e32 v52, s16, v51
  94ac: v_fmac_f32_e32 v63, s64, v50
  94b0: v_fmac_f32_e32 v49, s60, v50
  94b4: v_mul_legacy_f32_e32 v48, v48, v33
  94b8: v_mov_b32_e32 v33, -1
  94bc: s_waitcnt vmcnt(0)
  94c0: v_mul_legacy_f32_e64 v50, v59, |v57|
  94c8: v_mul_legacy_f32_e64 v64, v59, |v56|
  94d0: v_mul_legacy_f32_e64 v53, v59, |v58|
  94d8: v_mul_legacy_f32_e64 v51, v60, |v58|
  94e0: v_mul_legacy_f32_e64 v54, v52, |v58|
  94e8: v_mul_legacy_f32_e64 v58, v60, |v57|
  94f0: v_fma_f32 v50, v61, |v18|, -v50
  94f8: v_mul_legacy_f32_e64 v59, v59, |v55|
  9500: v_mul_legacy_f32_e64 v65, v60, |v56|
  9508: v_fma_f32 v64, v61, |v18|, -v64
  9510: v_fma_f32 v53, v61, |v18|, -v53
  9518: v_mul_legacy_f32_e64 v57, v52, |v57|
  9520: v_mul_legacy_f32_e64 v56, v52, |v56|
  9528: v_fma_f32 v59, v61, |v18|, -v59
  9530: v_fma_f32 v58, v63, |v18|, -v58
  9538: v_add_f32_e32 v50, s21, v50
  953c: v_fma_f32 v61, v63, |v18|, -v65
  9544: v_mul_legacy_f32_e64 v60, v60, |v55|
  954c: v_add_f32_e32 v64, s21, v64
  9550: v_fma_f32 v51, v63, |v18|, -v51
  9558: v_add_f32_e32 v53, s21, v53
  955c: v_fma_f32 v57, v49, |v18|, -v57
  9564: v_fma_f32 v56, v49, |v18|, -v56
  956c: v_mul_legacy_f32_e64 v65, -s33, v50
  9574: v_add_f32_e32 v58, s20, v58
  9578: v_mul_legacy_f32_e32 v50, v50, v50
  957c: v_mul_legacy_f32_e64 v52, v52, |v55|
  9584: v_fma_f32 v55, v63, |v18|, -v60
  958c: v_add_f32_e32 v60, s20, v61
  9590: v_mul_legacy_f32_e64 v61, -s33, v64
  9598: v_mul_legacy_f32_e32 v63, v64, v64
  959c: v_add_f32_e32 v59, s21, v59
  95a0: v_fma_f32 v54, v49, |v18|, -v54
  95a8: v_mul_legacy_f32_e64 v62, -s33, v53
  95b0: v_add_f32_e32 v51, s20, v51
  95b4: v_mul_legacy_f32_e32 v53, v53, v53
  95b8: v_fma_f32 v49, v49, |v18|, -v52
  95c0: v_add_f32_e32 v52, s20, v55
  95c4: v_mul_legacy_f32_e64 v55, -s33, v59
  95cc: v_add_f32_e32 v57, s22, v57
  95d0: v_fmac_f32_e64 v65, -s32, v58
  95d8: v_fmac_f32_e32 v50, v58, v58
  95dc: v_mul_legacy_f32_e32 v58, v59, v59
  95e0: v_add_f32_e32 v56, s22, v56
  95e4: v_fmac_f32_e64 v61, -s32, v60
  95ec: v_fmac_f32_e32 v63, v60, v60
  95f0: v_add_f32_e32 v54, s22, v54
  95f4: v_fmac_f32_e64 v62, -s32, v51
  95fc: v_fmac_f32_e32 v53, v51, v51
  9600: v_fmac_f32_e64 v65, -s34, v57
  9608: v_fmac_f32_e32 v50, v57, v57
  960c: v_add_f32_e32 v49, s22, v49
  9610: v_fmac_f32_e64 v55, -s32, v52
  9618: v_fmac_f32_e32 v58, v52, v52
  961c: v_fmac_f32_e64 v61, -s34, v56
  9624: v_fmac_f32_e32 v63, v56, v56
  9628: v_fmac_f32_e64 v62, -s34, v54
  9630: v_fmac_f32_e32 v53, v54, v54
  9634: v_fmac_f32_e64 v55, -s34, v49
  963c: v_fmac_f32_e32 v58, v49, v49
  9640: v_fmac_f32_e64 v50, -v65, v65
  9648: v_fmac_f32_e64 v63, -v61, v61
  9650: v_fmac_f32_e64 v53, -v62, v62
  9658: v_fmac_f32_e64 v58, -v55, v55
  9660: v_sqrt_f32_e32 v49, v50
  9664: v_sqrt_f32_e32 v50, v63
  9668: v_sqrt_f32_e32 v51, v53
  966c: v_cmp_lt_f32_e64 s11, v49, v48
  9674: v_sqrt_f32_e32 v52, v58
  9678: v_cmp_lt_f32_e64 s10, v50, v48
  9680: s_and_b32 s1, s1, s11
  9684: v_cmp_lt_f32_e64 s9, v51, v48
  968c: s_and_b32 s0, s0, s10
  9690: v_cndmask_b32_e64 v49, 0, 1.0, s0
  9698: v_cmp_lt_f32_e64 s8, v52, v48
  96a0: v_cndmask_b32_e64 v48, 0, 1.0, s1
  96a8: s_and_b32 s0, s3, s9
  96ac: v_mul_legacy_f32_e32 v27, v27, v49
  96b0: v_cndmask_b32_e64 v50, 0, 1.0, s0
  96b8: s_and_b32 s0, s2, s8
  96bc: v_mul_legacy_f32_e32 v31, v31, v48
  96c0: v_cndmask_b32_e64 v51, 0, 1.0, s0
  96c8: s_mov_b32 s0, exec_lo
  96cc: v_mul_legacy_f32_e32 v48, v22, v50
  96d0: v_fma_f32 v49, v22, v50, v31
  96d8: v_fma_f32 v52, v26, v51, v27
  96e0: v_mul_legacy_f32_e32 v22, v26, v51
  96e4: v_add_f32_e32 v26, v49, v52
  96e8: v_mov_b32_e32 v49, v42
  96ec: v_cmpx_lt_f32_e32 0x38d1b717, v26                    ; 0x38d1b717=0.0001f
  96f4: s_cbranch_execz 14                                   ; -> L_9730
  96f8: v_rcp_f32_e32 v26, v26
  96fc: v_mul_legacy_f32_e32 v31, v26, v31
  9700: v_mul_legacy_f32_e32 v33, v26, v48
  9704: v_mul_legacy_f32_e32 v27, v26, v27
  9708: v_mul_legacy_f32_e32 v22, v26, v22
  970c: v_mul_legacy_f32_e32 v17, v30, v31
  9710: v_mul_legacy_f32_e32 v49, v32, v31
  9714: v_fmac_f32_e32 v17, v23, v33
  9718: v_fmac_f32_e32 v49, v28, v33
  971c: v_mov_b32_e32 v33, 0
  9720: v_fmac_f32_e32 v17, v24, v27
  9724: v_fmac_f32_e32 v49, v29, v27
  9728: v_fmac_f32_e32 v17, v19, v22
  972c: v_fmac_f32_e32 v49, v25, v22
L_9730:
  9730: s_mov_b32 exec_lo, s35
  9734: v_cmp_eq_u32_e64 s0, -1, v33
  973c: v_cndmask_b32_e64 v19, 0, 1, s0
  9744: s_and_saveexec_b32 s1, s0
  9748: v_rcp_f32_e64 v22, |v18|
  9750: v_fma_f32 v22, -v16, v22, 1.0
  9758: v_cmp_ge_f32_e64 s0, |v22|, v47
  9760: v_cndmask_b32_e64 v19, 0, v19, s0
  9768: s_mov_b32 exec_lo, s1
  976c: v_cmp_ne_u32_e64 s0, 0, v19
  9774: v_cndmask_b32_e64 v19, 0, -1, s0
L_977c:
  977c: s_mov_b32 exec_lo, s37
  9780: s_mov_b32 s0, exec_lo
  9784: v_cmpx_eq_u32_e32 -1, v19
  9788: s_cbranch_execz 65                                   ; -> L_9890
  978c: v_rcp_f32_e64 v17, |v45|
  9794: v_mul_legacy_f32_e32 v49, 0x3e800000, v39            ; 0x3e800000=0.25f
  979c: v_rcp_f32_e32 v16, v16
  97a0: v_fmac_f32_e32 v49, 0x3e800000, v42                  ; 0x3e800000=0.25f
  97a8: v_rcp_f32_e64 v23, |v46|
  97b0: v_fma_f32 v17, -|v18|, v17, 1.0
  97b8: v_fmac_f32_e32 v49, 0x3e800000, v36                  ; 0x3e800000=0.25f
  97c0: v_rcp_f32_e64 v19, |v44|
  97c8: v_fma_f32 v16, -|v18|, v16, 1.0
  97d0: v_cmp_gt_f32_e64 s2, 0x3ccccccd, |v17|               ; 0x3ccccccd=0.025f
  97dc: v_mov_b32_e32 v17, 0
  97e0: v_fmac_f32_e32 v49, 0x3e800000, v35                  ; 0x3e800000=0.25f
  97e8: v_fma_f32 v22, -|v18|, v23, 1.0
  97f0: v_cmp_gt_f32_e64 s1, 0x3ccccccd, |v16|               ; 0x3ccccccd=0.025f
  97fc: v_fma_f32 v18, -|v18|, v19, 1.0
  9804: v_cmp_gt_f32_e64 s8, 0x3ccccccd, |v22|               ; 0x3ccccccd=0.025f
  9810: s_or_b32 s9, s1, s2
  9814: v_cndmask_b32_e64 v22, 0, 1.0, s2
  981c: v_cndmask_b32_e64 v19, 0, 1.0, s1
  9824: v_cmp_gt_f32_e64 s3, 0x3ccccccd, |v18|               ; 0x3ccccccd=0.025f
  9830: v_cndmask_b32_e64 v18, 0, 1.0, s8
  9838: v_cndmask_b32_e64 v16, 0, 1.0, s3
  9840: s_or_b32 s1, s9, s3
  9844: s_or_b32 s1, s1, s8
  9848: s_and_saveexec_b32 s1, s1
  984c: s_cbranch_execz 16                                   ; -> L_9890
  9850: v_add_f32_e32 v17, v19, v22
  9854: v_add_f32_e32 v23, v16, v18
  9858: v_add_f32_e32 v17, v17, v23
  985c: v_rcp_f32_e32 v25, v17
  9860: v_mul_legacy_f32_e32 v22, v25, v22
  9864: v_mul_legacy_f32_e32 v19, v25, v19
  9868: v_mul_legacy_f32_e32 v18, v25, v18
  986c: v_mul_legacy_f32_e32 v16, v25, v16
  9870: v_mul_legacy_f32_e32 v49, v39, v22
  9874: v_mul_legacy_f32_e32 v17, v41, v22
  9878: v_fmac_f32_e32 v49, v42, v19
  987c: v_fmac_f32_e32 v17, v40, v19
  9880: v_fmac_f32_e32 v49, v36, v18
  9884: v_fmac_f32_e32 v17, v43, v18
  9888: v_fmac_f32_e32 v49, v35, v16
  988c: v_fmac_f32_e32 v17, v34, v16
L_9890:
  9890: s_mov_b32 exec_lo, s0
  9894: v_cmp_le_f32_e64 s0, 0x39800000, v49                 ; 0x39800000=0.0002441406f
  98a0: s_and_b32 s1, s84, exec_lo
  98a4: v_cndmask_b32_e64 v16, 0, v49, s0
  98ac: s_and_b32 s0, s84, exec_lo
  98b0: s_ff1_i32_b32 s0, s0
  98b4: v_readlane_b32 s0, v16, s0
  98bc: v_cmp_eq_f32_e64 s0, s0, v16
  98c4: s_and_b32 s0, s0, s1
  98c8: s_xor_b32 s0, s0, s1
  98cc: s_bcnt1_i32_b32 s0, s0
  98d0: s_cbranch_scc1 16                                    ; -> L_9914
  98d4: v_cmp_ne_u32_e64 s0, 0, v20
  98dc: v_cmp_eq_f32_e64 s2, 0, v16
  98e4: v_cmp_ne_u32_e64 s1, 0, v21
  98ec: v_cmp_eq_f32_e64 s3, 1.0, v16
  98f4: s_and_b32 s0, s0, s2
  98f8: v_cndmask_b32_e64 v18, 0, 0x80, s0
  9904: s_and_b32 s0, s1, s3
  9908: v_cndmask_b32_e64 v19, 0, 32, s0
  9910: s_branch 3                                           ; -> L_9920
L_9914:
  9914: v_mov_b32_e32 v18, 0
  9918: s_mov_b32 s39, 0
  991c: v_mov_b32_e32 v19, v18
L_9920:
  9920: s_and_saveexec_b32 s0, s84
  9924: s_cbranch_execz 19                                   ; -> L_9974
  9928: v_sqrt_f32_e32 v16, v16
  992c: v_add_f32_e32 v17, 0.5, v17
  9930: s_load_dwordx8 s[8:15], s[80:81], 0x160
  9938: v_cvt_u32_f32_e32 v17, v17
  993c: v_fma_f32 v16, 0x437f0000, v16, 0.5                  ; 0x437f0000=255f
  9948: v_min_u32_e32 v17, 15, v17
  994c: v_cvt_u32_f32_e32 v16, v16
  9950: v_lshl_or_b32 v20, v17, 8, v16
  9958: v_mov_b32_e32 v21, v20
  995c: v_mov_b32_e32 v22, v20
  9960: v_mov_b32_e32 v23, v20
  9964: s_waitcnt lgkmcnt(0)
  9968: image_store v[20:23], [v15,v14], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_9974:
  9974: s_mov_b32 exec_lo, s0
  9978: v_cmp_eq_u32_e64 s0, -1, v38
  9980: v_mov_b32_e32 v15, 0
  9984: v_cndmask_b32_e64 v17, 0, 2, s0
  998c: s_xor_b32 s0, s0, -1
  9990: v_or3_b32 v14, v18, v17, v19
  9998: s_and_saveexec_b32 s1, s0
  999c: s_cbranch_execz 20                                   ; -> L_99f0
  99a0: v_cmp_nle_f32_e64 s0, 0, v37
  99a8: s_and_b32 s3, s84, exec_lo
  99ac: v_mov_b32_e32 v15, 0
  99b0: s_and_b32 s2, s0, exec_lo
  99b4: s_and_b32 s2, s2, s3
  99b8: s_xor_b32 s2, s2, s3
  99bc: s_bcnt1_i32_b32 s2, s2
  99c0: s_cbranch_scc0 11                                    ; -> L_99f0
  99c4: s_or_b32 s2, vcc_lo, s0
  99c8: s_and_b32 s0, s84, exec_lo
  99cc: s_and_b32 s2, s2, exec_lo
  99d0: s_and_b32 s2, s2, s0
  99d4: s_xor_b32 s0, s2, s0
  99d8: s_bcnt1_i32_b32 s0, s0
  99dc: s_cselect_b32 s0, 0, 1
  99e0: v_cmp_ne_u32_e64 s0, s0, 0
  99e8: v_cndmask_b32_e64 v15, 0, 16, s0
L_99f0:
  99f0: s_mov_b32 exec_lo, s1
  99f4: s_and_saveexec_b32 s0, s84
  99f8: s_cbranch_execz 24                                   ; -> L_9a5c
  99fc: s_load_dwordx8 s[16:23], s[80:81], 0x140
  9a04: v_or_b32_e32 v14, v14, v15
  9a08: s_load_dwordx8 s[8:15], s[80:81], 0x120
  9a10: v_cmp_ne_u32_e64 s1, s39, 0
  9a18: v_mov_b32_e32 v15, v14
  9a1c: v_mov_b32_e32 v16, v14
  9a20: v_mov_b32_e32 v17, v14
  9a24: s_waitcnt lgkmcnt(0)
  9a28: image_store v[14:17], v[4:5], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  9a30: v_mul_legacy_f32_e64 v14, 0x3caaaaab, s53            ; 0x3caaaaab=0.02083333f
  9a3c: v_cndmask_b32_e64 v15, 1.0, 0, s1
  9a44: v_cndmask_b32_e64 v14, v14, 0, s1
  9a4c: v_mov_b32_e32 v16, v14
  9a50: v_mov_b32_e32 v17, v14
  9a54: image_store v[14:17], v[4:5], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_9a5c:
  9a5c: s_mov_b32 exec_lo, s54
L_9a60:
  9a60: s_andn2_b32 exec_lo, s51, exec_lo
  9a64: s_cbranch_execz 0x25bd                               ; -> L_1315c
  9a68: v_add_nc_u32_e32 v14, -1, v13
  9a6c: v_add_nc_u32_e32 v15, 6, v13
  9a70: v_add_nc_u32_e32 v16, 5, v13
  9a74: v_add_nc_u32_e32 v17, 4, v13
  9a78: v_add_nc_u32_e32 v18, 3, v13
  9a7c: v_add_nc_u32_e32 v19, 2, v13
  9a80: v_add_nc_u32_e32 v13, 1, v13
  9a84: v_and_b32_e32 v16, 7, v16
  9a88: v_and_b32_e32 v14, 7, v14
  9a8c: v_and_b32_e32 v17, 7, v17
  9a90: v_and_b32_e32 v15, 7, v15
  9a94: v_and_b32_e32 v13, 7, v13
  9a98: v_and_b32_e32 v19, 7, v19
  9a9c: v_and_b32_e32 v18, 7, v18
  9aa0: v_lshlrev_b32_e32 v14, 3, v14
  9aa4: v_lshlrev_b32_e32 v20, 3, v15
  9aa8: v_lshlrev_b32_e32 v13, 3, v13
  9aac: v_lshlrev_b32_e32 v15, 3, v19
  9ab0: v_lshlrev_b32_e32 v21, 3, v17
  9ab4: v_lshlrev_b32_e32 v17, 3, v18
  9ab8: v_lshlrev_b32_e32 v16, 3, v16
  9abc: v_add_co_u32 v23, s8, v20, s94
  9ac4: v_add_co_u32 v25, s9, v14, s94
  9acc: v_add_co_u32 v19, s2, v21, s94
  9ad4: v_add_co_u32 v13, vcc_lo, v13, s94
  9adc: v_add_co_u32 v17, s1, v17, s94
  9ae4: v_add_co_u32 v21, s3, v16, s94
  9aec: v_add_co_u32 v15, s0, v15, s94
  9af4: v_add_co_ci_u32_e64 v18, s1, 0, s95, s1
  9afc: v_add_co_ci_u32_e64 v16, s0, 0, s95, s0
  9b04: v_add_co_ci_u32_e64 v14, vcc_lo, 0, s95, vcc_lo
  9b0c: v_add_co_ci_u32_e64 v26, s9, 0, s95, s9
  9b14: v_add_co_ci_u32_e64 v24, s8, 0, s95, s8
  9b1c: v_add_co_ci_u32_e64 v22, s3, 0, s95, s3
  9b24: v_add_co_ci_u32_e64 v20, s2, 0, s95, s2
  9b2c: global_load_dwordx2 v[28:29], v[13:14], off
  9b34: global_load_dwordx2 v[44:45], v[15:16], off
  9b3c: global_load_dwordx2 v[32:33], v[17:18], off
  9b44: s_buffer_load_dword s1, s[44:47], 0xd0
  9b4c: global_load_dwordx2 v[40:41], v[19:20], off
  9b54: global_load_dwordx2 v[36:37], v[21:22], off
  9b5c: global_load_dwordx2 v[16:17], v[23:24], off
  9b64: global_load_dwordx2 v[20:21], v[25:26], off
  9b6c: v_lshrrev_b32_e32 v12, 3, v12
  9b70: v_add_f32_e64 v26, |v0|, |v0|
  9b78: v_cmp_gt_f32_e64 s0, 0, v0
  9b80: v_mov_b32_e32 v25, 0
  9b84: v_and_b32_e32 v14, 0x7fffffff, v0
  9b8c: v_and_b32_e32 v12, 1, v12
  9b90: v_cmp_eq_u32_e32 vcc_lo, 1, v12
  9b94: s_waitcnt lgkmcnt(0)
  9b98: v_mul_legacy_f32_e32 v27, s1, v26
  9b9c: s_waitcnt vmcnt(5)
  9ba0: v_add_nc_u32_e32 v24, v45, v11
  9ba4: s_waitcnt vmcnt(4)
  9ba8: v_add_nc_u32_e32 v22, v33, v11
  9bac: v_add_nc_u32_e32 v23, v44, v10
  9bb0: s_waitcnt vmcnt(3)
  9bb4: v_add_nc_u32_e32 v19, v40, v10
  9bb8: s_waitcnt vmcnt(2)
  9bbc: v_add_nc_u32_e32 v18, v36, v10
  9bc0: s_waitcnt vmcnt(1)
  9bc4: v_add_nc_u32_e32 v15, v17, v11
  9bc8: s_waitcnt vmcnt(0)
  9bcc: v_add_nc_u32_e32 v13, v21, v11
  9bd0: v_add_nc_u32_e32 v12, v20, v10
  9bd4: v_add_nc_u32_e32 v16, v16, v10
  9bd8: v_add_nc_u32_e32 v21, v32, v10
  9bdc: v_add_nc_u32_e32 v17, v37, v11
  9be0: v_add_nc_u32_e32 v20, v41, v11
  9be4: v_add_nc_u32_e32 v11, v29, v11
  9be8: v_add_nc_u32_e32 v10, v28, v10
  9bec: s_and_saveexec_b32 s2, s0
  9bf0: s_cbranch_execz 0x75                                 ; -> L_9dc8
  9bf4: s_load_dwordx8 s[8:15], s[80:81], 0x100
  9bfc: v_mov_b32_e32 v31, 0
  9c00: s_waitcnt lgkmcnt(0)
  9c04: image_load v[35:36], [v1,v6], s[8:15] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  9c10: s_waitcnt vmcnt(0)
  9c14: v_fma_f32 v32, s49, v35, v8
  9c1c: v_fma_f32 v33, s50, v36, v9
  9c24: v_fma_f32 v38, v32, 2.0, -1.0
  9c2c: v_fma_f32 v29, v33, 2.0, -1.0
  9c34: v_cmp_lt_f32_e64 s1, |v38|, 1.0
  9c3c: v_cmp_lt_f32_e64 s3, |v29|, 1.0
  9c44: v_add_f32_e32 v29, v33, v33
  9c48: s_and_b32 s1, s1, s3
  9c4c: s_and_saveexec_b32 s3, s1
  9c50: s_cbranch_execz 84                                   ; -> L_9da4
  9c54: s_load_dwordx4 s[28:31], s[80:81], null
  9c5c: s_load_dwordx8 s[8:15], s[80:81], 0xe0
  9c64: s_mov_b32 s19, 0
  9c68: s_brev_b32 s18, 40
  9c6c: s_mov_b32 s17, 0xc00000
  9c74: s_movk_i32 s16, 0x92
  9c78: v_sub_f32_e32 v29, 1.0, v29
  9c7c: v_fma_f32 v30, v9, -2.0, 1.0
  9c84: s_waitcnt lgkmcnt(0)
  9c88: image_sample v28, v[32:33], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  9c90: v_nop
  9c94: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  9c9c: s_buffer_load_dwordx4 s[32:35], s[40:43], 16
  9ca4: s_buffer_load_dwordx4 s[36:39], s[40:43], 28
  9cac: s_buffer_load_dwordx4 s[24:27], s[40:43], 40
  9cb4: v_fma_f32 v32, v8, 2.0, -1.0
  9cbc: s_waitcnt lgkmcnt(0)
  9cc0: v_fma_f32 v31, s13, v29, s14
  9cc8: v_fma_f32 v33, s9, v29, s10
  9cd0: v_fma_f32 v37, v30, s37, s38
  9cd8: v_fma_f32 v29, s17, v29, s18
  9ce0: v_fma_f32 v35, v30, s33, s34
  9ce8: v_fmac_f32_e32 v31, s12, v38
  9cec: s_buffer_load_dwordx4 s[12:15], s[28:31], 0x110
  9cf4: v_fmac_f32_e32 v33, s8, v38
  9cf8: v_fmac_f32_e32 v37, s36, v32
  9cfc: v_fma_f32 v39, v30, s25, s26
  9d04: v_fmac_f32_e32 v35, s32, v32
  9d08: v_fmac_f32_e32 v29, s16, v38
  9d0c: v_fmac_f32_e32 v39, s24, v32
  9d10: s_waitcnt vmcnt(0)
  9d14: v_mul_legacy_f32_e64 v31, v31, |v28|
  9d1c: v_mul_legacy_f32_e64 v25, v33, |v28|
  9d24: v_mul_legacy_f32_e64 v28, v29, |v28|
  9d2c: v_fma_f32 v31, v37, v14, -v31
  9d34: v_fma_f32 v25, v35, v14, -v25
  9d3c: v_fma_f32 v28, v39, v14, -v28
  9d44: v_add_f32_e32 v29, s21, v31
  9d48: v_add_f32_e32 v31, s20, v25
  9d4c: v_add_f32_e32 v28, s22, v28
  9d50: v_rcp_f32_e32 v25, s48
  9d54: s_waitcnt lgkmcnt(0)
  9d58: v_mul_legacy_f32_e32 v30, s13, v29
  9d5c: v_mul_legacy_f32_e32 v29, v29, v29
  9d60: v_fma_f32 v30, v31, -s12, -v30
  9d68: v_fmac_f32_e32 v29, v31, v31
  9d6c: v_fmac_f32_e64 v30, -v28, s14
  9d74: v_fmac_f32_e32 v29, v28, v28
  9d78: v_mul_legacy_f32_e32 v28, s52, v26
  9d7c: v_fmac_f32_e64 v29, -v30, v30
  9d84: v_mul_legacy_f32_e32 v25, v28, v25
  9d88: v_sqrt_f32_e32 v28, v29
  9d8c: v_mul_legacy_f32_e32 v25, 0x40400000, v25            ; 0x40400000=3f
  9d94: v_cmp_gt_f32_e64 s1, v28, v25
  9d9c: v_cndmask_b32_e64 v31, 0, -1, s1
L_9da4:
  9da4: s_mov_b32 exec_lo, s3
  9da8: v_cmp_eq_u32_e64 s1, -1, v31
  9db0: s_and_b32 s3, s84, exec_lo
  9db4: s_and_b32 s1, s1, s3
  9db8: s_bcnt1_i32_b32 s1, s1
  9dbc: s_cmp_gt_u32 s1, 16
  9dc0: s_cselect_b32 s1, 1, 0
  9dc4: v_mov_b32_e32 v25, s1
L_9dc8:
  9dc8: s_mov_b32 exec_lo, s2
  9dcc: s_load_dwordx4 s[32:35], s[80:81], 0x1a0
  9dd4: s_load_dwordx8 s[16:23], s[4:5], 0x680
  9ddc: s_load_dwordx4 s[48:51], s[4:5], 0x140
  9de4: s_load_dwordx8 s[24:31], s[4:5], 0x560
  9dec: s_buffer_load_dwordx8 s[8:15], s[40:43], 8
  9df4: s_buffer_load_dwordx4 s[36:39], s[40:43], 40
  9dfc: v_fma_f32 v9, v9, -2.0, 1.0
  9e04: v_fma_f32 v8, v8, 2.0, -1.0
  9e0c: v_mov_b32_e32 v36, 0
  9e10: s_xor_b32 s2, s0, -1
  9e14: s_waitcnt lgkmcnt(0)
  9e18: s_buffer_load_dword s39, s[32:35], 8
  9e20: image_load v[28:30], [v1,v6], s[16:23] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  9e2c: s_buffer_load_dword s52, s[32:35], 24
  9e34: image_load v[47:49], [v1,v6], s[24:31] dmask:0xd dim:SQ_RSRC_IMG_2D unorm
  9e40: s_buffer_load_dword s53, s[32:35], 40
  9e48: v_fma_f32 v51, s11, v9, s12
  9e50: v_fma_f32 v50, s37, v9, s38
  9e58: v_fmac_f32_e32 v51, s10, v8
  9e5c: v_fmac_f32_e32 v50, s36, v8
  9e60: v_mul_legacy_f32_e32 v37, v51, v14
  9e64: v_mul_legacy_f32_e32 v39, v50, v14
  9e68: s_waitcnt vmcnt(1)
  9e6c: v_mul_legacy_f32_e32 v28, 0x437f0000, v28            ; 0x437f0000=255f
  9e74: v_mul_legacy_f32_e32 v29, 0x437f0000, v29            ; 0x437f0000=255f
  9e7c: v_mul_legacy_f32_e32 v30, 0x437f0000, v30            ; 0x437f0000=255f
  9e84: s_waitcnt vmcnt(0)
  9e88: v_fma_f32 v33, v47, 2.0, -1.0
  9e90: v_cvt_u32_f32_e32 v28, v28
  9e94: v_cvt_u32_f32_e32 v29, v29
  9e98: v_cvt_u32_f32_e32 v30, v30
  9e9c: v_mul_legacy_f32_e64 v34, 0x40384a12, |v33|          ; 0x40384a12=2.879521f
  9ea8: v_lshl_or_b32 v28, v29, 8, v28
  9eb0: v_lshl_or_b32 v29, v30, 16, v28
  9eb8: v_and_b32_e32 v28, 0xfff, v28
  9ec0: v_bfe_u32 v29, v29, 12, 12
  9ec8: v_cvt_f32_u32_e32 v28, v28
  9ecc: v_cvt_f32_u32_e32 v29, v29
  9ed0: v_fma_f32 v28, 0x3a000801, v28, -1.0                 ; 0x3a000801=0.0004884005f
  9edc: v_fma_f32 v29, 0x3a000801, v29, -1.0                 ; 0x3a000801=0.0004884005f
  9ee8: v_sub_f32_e64 v30, 1.0, |v28|
  9ef0: v_cmp_le_f32_e64 s1, 0, v29
  9ef8: v_sub_f32_e64 v30, v30, |v29|
  9f00: v_max_f32_e64 v31, -v30, -v30 clamp
  9f08: v_cndmask_b32_e64 v32, v31, -v31, s1
  9f10: v_cmp_le_f32_e64 s1, 0, v28
  9f18: v_add_f32_e32 v29, v32, v29
  9f1c: v_cndmask_b32_e64 v31, v31, -v31, s1
  9f24: s_buffer_load_dword s1, s[48:51], 0x134
  9f2c: v_add_f32_e32 v42, v31, v28
  9f30: v_mul_legacy_f32_e32 v28, v29, v29
  9f34: v_fma_f32 v31, s14, v9, s15
  9f3c: v_fmac_f32_e32 v28, v42, v42
  9f40: v_fmac_f32_e32 v31, s13, v8
  9f44: v_fmac_f32_e32 v28, v30, v30
  9f48: v_mul_legacy_f32_e32 v38, v31, v14
  9f4c: v_rsq_f32_e32 v35, v28
  9f50: v_mul_legacy_f32_e32 v28, v34, v33
  9f54: s_waitcnt lgkmcnt(0)
  9f58: v_mul_legacy_f32_e32 v28, s1, v28
  9f5c: v_mul_legacy_f32_e32 v40, v42, v35
  9f60: v_mul_legacy_f32_e32 v41, v29, v35
  9f64: v_mul_legacy_f32_e32 v42, v35, v30
  9f68: s_and_saveexec_b32 s2, s2
  9f6c: v_mul_legacy_f32_e32 v29, v41, v31
  9f70: v_mul_legacy_f32_e64 v30, s1, 0.5
  9f78: v_mul_legacy_f32_e64 v32, s1, -0.5
  9f80: v_fma_f32 v29, v40, -v51, -v29
  9f88: v_min_f32_e64 v35, |v28|, v30
  9f90: v_fmac_f32_e64 v29, -v42, v50
  9f98: v_mul_legacy_f32_e32 v29, v29, v28
  9f9c: v_med3_f32 v29, v29, v32, v30
  9fa4: v_mul_legacy_f32_e64 v36, 0x3fc00000, |v29|          ; 0x3fc00000=1.5f
  9fb0: v_fmac_f32_e32 v36, 0.5, v35
  9fb4: s_mov_b32 exec_lo, s2
  9fb8: s_load_dwordx4 s[20:23], s[4:5], 0x120
  9fc0: s_buffer_load_dwordx8 s[8:15], s[32:35], 0x210
  9fc8: s_buffer_load_dwordx4 s[16:19], s[32:35], 0x230
  9fd0: v_mov_b32_e32 v28, 0
  9fd4: v_mov_b32_e32 v34, 1.0
  9fd8: s_waitcnt lgkmcnt(0)
  9fdc: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x244
  9fe4: v_mul_legacy_f32_e32 v29, s8, v37
  9fe8: v_mul_legacy_f32_e32 v45, s12, v37
  9fec: v_mul_legacy_f32_e32 v32, s16, v37
  9ff0: v_fmac_f32_e32 v29, s9, v38
  9ff4: v_fmac_f32_e32 v45, s13, v38
  9ff8: v_fmac_f32_e32 v32, s17, v38
  9ffc: v_fmac_f32_e32 v29, s10, v39
  a000: v_fmac_f32_e32 v45, s14, v39
  a004: v_fmac_f32_e32 v32, s18, v39
  a008: v_add_f32_e32 v33, s11, v29
  a00c: v_add_f32_e32 v35, s15, v45
  a010: v_add_f32_e32 v46, s19, v32
  a014: v_fma_f32 v29, v33, 2.0, -1.0
  a01c: v_fma_f32 v30, v35, 2.0, -1.0
  a024: v_cmp_le_f32_e64 s1, |v29|, 1.0
  a02c: v_cmp_le_f32_e64 s8, |v30|, 1.0
  a034: v_and_b32_e32 v43, 0x7fffffff, v29
  a03c: v_and_b32_e32 v44, 0x7fffffff, v30
  a044: v_mov_b32_e32 v29, v28
  a048: v_mov_b32_e32 v30, v28
  a04c: s_and_b32 s1, s1, s8
  a050: s_and_saveexec_b32 s1, s1
  a054: s_cbranch_execz 19                                   ; -> L_a0a4
  a058: s_load_dwordx8 s[8:15], s[4:5], 0x4e0
  a060: v_mov_b32_e32 v28, 1.0
  a064: s_movk_i32 s16, 0x92
  a068: s_mov_b32 s17, 0xc00000
  a070: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  a078: s_mov_b32 s19, 0
  a07c: s_waitcnt lgkmcnt(0)
  a080: image_sample_l v[28:30], [v33,v35,v28], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  a08c: v_max_f32_e32 v33, v43, v44
  a090: v_add_f32_e32 v33, 0xbf666666, v33                   ; 0xbf666666=-0.9f
  a098: v_mul_legacy_f32_e64 v34, 0x41200000, v33 clamp      ; 0x41200000=10f
L_a0a4:
  a0a4: s_mov_b32 exec_lo, s1
  a0a8: s_load_dwordx8 s[8:15], s[4:5], 0x760
  a0b0: s_waitcnt vmcnt(0)
  a0b4: v_fma_f32 v28, v29, v46, -v28
  a0bc: s_buffer_load_dwordx4 s[32:35], s[44:47], 0xb0
  a0c4: v_cndmask_b32_e64 v43, 0, 1.0, vcc_lo
  a0cc: v_max_f32_e32 v28, 0, v28
  a0d0: v_min_f32_e32 v28, v30, v28
  a0d4: v_mul_legacy_f32_e32 v28, 0xbfb8aa3b, v28            ; 0xbfb8aa3b=-1.442695f
  a0dc: s_waitcnt lgkmcnt(0)
  a0e0: image_load v33, [v1,v6], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  a0ec: v_exp_f32_e32 v28, v28
  a0f0: v_add_f32_e64 v32, v28, s3 clamp
  a0f8: v_sub_f32_e32 v35, s2, v32
  a0fc: v_fmac_f32_e32 v32, v35, v34
  a100: v_sub_f32_e64 v35, s34, s35
  a108: v_fma_f32 v28, v35, v32, s35
  a110: s_waitcnt vmcnt(0)
  a114: v_max_f32_e32 v34, v43, v33
  a118: v_cmp_lt_f32_e32 vcc_lo, 0, v34
  a11c: s_and_saveexec_b32 s1, vcc_lo
  a120: s_cbranch_execz 8                                    ; -> L_a144
  a124: s_buffer_load_dwordx2 s[2:3], s[44:47], 0xc8
  a12c: s_waitcnt lgkmcnt(0)
  a130: v_sub_f32_e64 v29, s2, s3
  a138: v_sub_f32_e32 v35, s3, v28
  a13c: v_fmac_f32_e32 v35, v29, v32
  a140: v_fmac_f32_e32 v28, v35, v34
L_a144:
  a144: s_mov_b32 exec_lo, s1
  a148: s_load_dwordx4 s[8:11], s[4:5], 0x240
  a150: v_lshlrev_b32_e32 v7, 11, v7
  a154: v_lshlrev_b32_e32 v29, 7, v6
  a158: v_and_b32_e32 v30, 0x7f, v1
  a160: v_fma_f32 v28, -v28, v28, 1.0
  a168: s_mov_b32 s1, exec_lo
  a16c: v_and_b32_e32 v7, 0x1c000, v7
  a174: v_and_b32_e32 v29, 0x3f80, v29
  a17c: v_or3_b32 v7, v30, v7, v29
  a184: s_waitcnt lgkmcnt(0)
  a188: buffer_load_format_x v7, v7, s[8:11], 0 idxen
  a190: s_waitcnt vmcnt(0)
  a194: v_cvt_f32_ubyte0_e32 v29, v7
  a198: v_cvt_f32_ubyte1_e32 v30, v7
  a19c: v_cvt_f32_ubyte2_e32 v33, v7
  a1a0: v_sqrt_f32_e32 v7, v28
  a1a4: v_add_f32_e32 v28, 0.5, v29
  a1a8: v_add_f32_e32 v29, 0.5, v30
  a1ac: v_add_f32_e32 v30, 0.5, v33
  a1b0: v_fma_f32 v28, 0x3c000000, v28, -1.0                 ; 0x3c000000=0.0078125f
  a1bc: v_fma_f32 v29, 0x3c000000, v29, -1.0                 ; 0x3c000000=0.0078125f
  a1c8: v_mul_legacy_f32_e32 v33, 0x3b800000, v30            ; 0x3b800000=0.00390625f
  a1d0: v_cmpx_gt_f32_e64 |v28|, |v29|
  a1d8: v_rcp_f32_e32 v30, v28
  a1dc: v_mul_legacy_f32_e32 v29, v29, v30
  a1e0: v_mul_legacy_f32_e32 v30, 0x3f490fdb, v29            ; 0x3f490fdb=0.7853982f
  a1e8: s_andn2_b32 exec_lo, s1, exec_lo
  a1ec: v_rcp_f32_e32 v30, v29
  a1f0: s_mov_b32 s2, 0xbf490fdb                             ; 0xbf490fdb=-0.7853982f
  a1f8: v_mul_legacy_f32_e32 v28, v28, v30
  a1fc: v_fma_f32 v30, v28, s2, 0x3fc90fdb                   ; 0x3fc90fdb=1.570796f
  a208: v_mov_b32_e32 v28, v29
  a20c: s_mov_b32 exec_lo, s1
  a210: s_load_dwordx8 s[16:23], s[4:5], 0x3c0
  a218: s_load_dwordx8 s[8:15], s[4:5], 0x540
  a220: s_load_dwordx8 s[24:31], s[4:5], 0x440
  a228: v_mul_legacy_f32_e32 v43, 0.15915494, v30
  a22c: v_mul_legacy_f32_e32 v28, v28, v7
  a230: s_mov_b32 s2, exec_lo
  a234: v_trunc_f32_e32 v43, v43
  a238: v_fma_f32 v30, v30, 0.15915494, -v43
  a240: v_sin_f32_e32 v43, v30
  a244: s_waitcnt lgkmcnt(0)
  a248: image_load v29, [v1,v6], s[16:23] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  a254: image_load v35, [v1,v6], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  a260: image_load v[44:46], [v1,v6], s[24:31] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  a26c: v_nop
  a270: s_load_dwordx4 s[24:27], s[80:81], 0x1e0
  a278: v_cos_f32_e32 v30, v30
  a27c: v_mul_legacy_f32_e32 v43, v28, v43
  a280: v_mul_legacy_f32_e32 v7, v28, v30
  a284: v_fma_f32 v28, -v43, v43, 1.0
  a28c: v_mul_legacy_f32_e32 v30, 0x437f0000, v48            ; 0x437f0000=255f
  a294: v_mul_legacy_f32_e32 v48, 0x437f0000, v49            ; 0x437f0000=255f
  a29c: v_fmac_f32_e64 v28, -v7, v7
  a2a4: v_cvt_u32_f32_e32 v54, v30
  a2a8: s_waitcnt lgkmcnt(0)
  a2ac: s_buffer_load_dwordx8 s[8:15], s[24:27], 0xd0
  a2b4: v_sqrt_f32_e32 v28, v28
  a2b8: v_mul_legacy_f32_e32 v53, s53, v28
  a2bc: v_mul_legacy_f32_e32 v49, s39, v28
  a2c0: v_mul_legacy_f32_e32 v52, s52, v28
  a2c4: s_waitcnt lgkmcnt(0)
  a2c8: v_fma_f32 v28, s8, v7, -v49
  a2d0: v_fma_f32 v30, s10, v7, -v53
  a2d8: v_cvt_u32_f32_e32 v49, v48
  a2dc: v_fmac_f32_e32 v28, s12, v43
  a2e0: v_fmac_f32_e32 v30, s14, v43
  a2e4: s_waitcnt vmcnt(2)
  a2e8: v_mul_legacy_f32_e32 v55, 0x437f0000, v29            ; 0x437f0000=255f
  a2f0: v_fma_f32 v29, s9, v7, -v52
  a2f8: s_waitcnt vmcnt(1)
  a2fc: v_and_b32_e32 v48, 0x7fffffff, v35
  a304: v_mov_b32_e32 v35, 0
  a308: v_cvt_u32_f32_e32 v7, v55
  a30c: v_fmac_f32_e32 v29, s13, v43
  a310: v_lshl_or_b32 v43, v49, 8, v54
  a318: v_and_b32_e32 v7, 31, v7
  a31c: v_cmpx_ne_u32_e32 0, v7
  a320: s_cbranch_execz 0x84                                 ; -> L_a534
  a324: v_mov_b32_e32 v35, 1
  a328: s_mov_b32 s3, exec_lo
  a32c: v_cmpx_ne_u32_e32 1, v7
  a330: s_cbranch_execz 0x80                                 ; -> L_a534
  a334: v_mov_b32_e32 v35, 4
  a338: s_mov_b32 s8, exec_lo
  a33c: v_cmpx_ne_u32_e32 2, v7
  a340: s_cbranch_execz 0x7c                                 ; -> L_a534
  a344: v_mov_b32_e32 v35, 2
  a348: s_mov_b32 s9, exec_lo
  a34c: v_cmpx_ne_u32_e32 3, v7
  a350: s_cbranch_execz 0x78                                 ; -> L_a534
  a354: v_mov_b32_e32 v35, 64
  a358: s_mov_b32 s10, exec_lo
  a35c: v_cmpx_ne_u32_e32 4, v7
  a360: s_cbranch_execz 0x74                                 ; -> L_a534
  a364: v_mov_b32_e32 v35, 16
  a368: s_mov_b32 s11, exec_lo
  a36c: v_cmpx_ne_u32_e32 5, v7
  a370: s_cbranch_execz 0x70                                 ; -> L_a534
  a374: v_mov_b32_e32 v35, 0x80
  a37c: s_mov_b32 s12, exec_lo
  a380: v_cmpx_ne_u32_e32 6, v7
  a384: s_cbranch_execz 0x6b                                 ; -> L_a534
  a388: v_mov_b32_e32 v35, 8
  a38c: s_mov_b32 s13, exec_lo
  a390: v_cmpx_ne_u32_e32 7, v7
  a394: s_cbranch_execz 0x67                                 ; -> L_a534
  a398: v_mov_b32_e32 v35, 0x1000
  a3a0: s_mov_b32 s14, exec_lo
  a3a4: v_cmpx_ne_u32_e32 8, v7
  a3a8: s_cbranch_execz 98                                   ; -> L_a534
  a3ac: v_mov_b32_e32 v35, 0x200
  a3b4: s_mov_b32 s15, exec_lo
  a3b8: v_cmpx_ne_u32_e32 9, v7
  a3bc: s_cbranch_execz 93                                   ; -> L_a534
  a3c0: v_mov_b32_e32 v35, 0x4000
  a3c8: s_mov_b32 s16, exec_lo
  a3cc: v_cmpx_ne_u32_e32 10, v7
  a3d0: s_cbranch_execz 88                                   ; -> L_a534
  a3d4: v_mov_b32_e32 v35, 0x8000
  a3dc: s_mov_b32 s17, exec_lo
  a3e0: v_cmpx_ne_u32_e32 11, v7
  a3e4: s_cbranch_execz 83                                   ; -> L_a534
  a3e8: v_mov_b32_e32 v35, 0x18000
  a3f0: s_mov_b32 s18, exec_lo
  a3f4: v_cmpx_ne_u32_e32 12, v7
  a3f8: s_cbranch_execz 78                                   ; -> L_a534
  a3fc: v_mov_b32_e32 v35, 0x40000
  a404: s_mov_b32 s19, exec_lo
  a408: v_cmpx_ne_u32_e32 28, v7
  a40c: s_cbranch_execz 73                                   ; -> L_a534
  a410: v_mov_b32_e32 v35, 0x2020
  a418: s_mov_b32 s20, exec_lo
  a41c: v_cmpx_ne_u32_e32 29, v7
  a420: s_cbranch_execz 68                                   ; -> L_a534
  a424: v_mov_b32_e32 v35, 5
  a428: s_mov_b32 s21, exec_lo
  a42c: v_cmpx_ne_u32_e32 13, v7
  a430: s_cbranch_execz 64                                   ; -> L_a534
  a434: v_mov_b32_e32 v35, 0x8001
  a43c: s_mov_b32 s22, exec_lo
  a440: v_cmpx_ne_u32_e32 14, v7
  a444: s_cbranch_execz 59                                   ; -> L_a534
  a448: v_mov_b32_e32 v35, 0x18001
  a450: s_mov_b32 s23, exec_lo
  a454: v_cmpx_ne_u32_e32 15, v7
  a458: s_cbranch_execz 54                                   ; -> L_a534
  a45c: v_mov_b32_e32 v35, 3
  a460: s_mov_b32 s28, exec_lo
  a464: v_cmpx_ne_u32_e32 16, v7
  a468: s_cbranch_execz 50                                   ; -> L_a534
  a46c: v_mov_b32_e32 v35, 0x1001
  a474: s_mov_b32 s29, exec_lo
  a478: v_cmpx_ne_u32_e32 17, v7
  a47c: s_cbranch_execz 45                                   ; -> L_a534
  a480: v_mov_b32_e32 v35, 12
  a484: s_mov_b32 s30, exec_lo
  a488: v_cmpx_ne_u32_e32 18, v7
  a48c: s_cbranch_execz 41                                   ; -> L_a534
  a490: v_mov_b32_e32 v35, 44
  a494: s_mov_b32 s31, exec_lo
  a498: v_cmpx_ne_u32_e32 19, v7
  a49c: s_cbranch_execz 37                                   ; -> L_a534
  a4a0: v_mov_b32_e32 v35, 10
  a4a4: s_mov_b32 s34, exec_lo
  a4a8: v_cmpx_ne_u32_e32 20, v7
  a4ac: s_cbranch_execz 33                                   ; -> L_a534
  a4b0: v_mov_b32_e32 v35, 0x422
  a4b8: s_mov_b32 s35, exec_lo
  a4bc: v_cmpx_ne_u32_e32 21, v7
  a4c0: s_cbranch_execz 28                                   ; -> L_a534
  a4c4: v_mov_b32_e32 v35, 0x622
  a4cc: s_mov_b32 s39, exec_lo
  a4d0: v_cmpx_ne_u32_e32 22, v7
  a4d4: s_cbranch_execz 23                                   ; -> L_a534
  a4d8: v_mov_b32_e32 v35, 0x240
  a4e0: s_mov_b32 s48, exec_lo
  a4e4: v_cmpx_ne_u32_e32 23, v7
  a4e8: s_cbranch_execz 18                                   ; -> L_a534
  a4ec: v_mov_b32_e32 v35, 0x8040
  a4f4: s_mov_b32 s49, exec_lo
  a4f8: v_cmpx_ne_u32_e32 24, v7
  a4fc: v_mov_b32_e32 v35, 0x8200
  a504: s_mov_b32 s50, exec_lo
  a508: v_cmpx_ne_u32_e32 25, v7
  a50c: v_cmp_eq_u32_e64 s1, 27, v7
  a514: v_cndmask_b32_e64 v35, 0, 0x21010, s1
  a520: v_cmp_ne_u32_e64 s1, 26, v7
  a528: v_cndmask_b32_e64 v35, 0x21000, v35, s1
L_a534:
  a534: s_mov_b32 exec_lo, s2
  a538: s_buffer_load_dwordx4 s[28:31], s[40:43], 68
  a540: v_cvt_f32_i32_e32 v49, v1
  a544: v_cvt_f32_i32_e32 v53, v6
  a548: s_load_dwordx8 s[16:23], s[4:5], 0x540
  a550: s_load_dwordx8 s[8:15], s[4:5], 0x480
  a558: s_waitcnt vmcnt(0)
  a55c: v_mov_b32_e32 v55, v46
  a560: s_waitcnt lgkmcnt(0)
  a564: v_add_f32_e64 v52, s28, -1.0
  a56c: v_add_f32_e64 v54, s29, -1.0
  a574: s_mov_b32 s29, exec_lo
  a578: v_cmp_eq_f32_e64 s1, v49, v52
  a580: v_cvt_i32_f32_e32 v56, v54
  a584: v_cvt_i32_f32_e32 v52, v52
  a588: v_add_f32_e64 v49, v49, 0.5 mul:2
  a590: v_cndmask_b32_e64 v60, 1, -1, s1
  a598: v_cmp_eq_f32_e64 s1, v53, v54
  a5a0: v_med3_i32 v59, v6, 0, v56
  a5a8: v_add_f32_e64 v53, v53, 0.5 mul:2
  a5b0: v_fma_f32 v49, v49, s30, -1.0
  a5b8: v_add_nc_u32_e32 v57, v60, v1
  a5bc: v_cndmask_b32_e64 v54, 1, -1, s1
  a5c4: v_cvt_f32_i32_e64 v63, v60 mul:2
  a5cc: v_fma_f32 v53, -v53, s31, 1.0
  a5d4: v_med3_i32 v57, v57, 0, v52
  a5dc: v_add_nc_u32_e32 v58, v54, v6
  a5e0: v_med3_i32 v52, v1, 0, v52
  a5e8: v_cvt_f32_i32_e64 v64, v54 mul:2
  a5f0: v_fma_f32 v63, s30, v63, v49
  a5f8: v_fma_f32 v67, s37, v53, s38
  a600: v_med3_i32 v56, v58, 0, v56
  a608: image_load v61, [v57,v59], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  a614: v_cmp_ne_u32_e64 s1, v60, v54
  a61c: v_fmac_f32_e32 v67, s36, v63
  a620: image_load v52, [v52,v56], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  a62c: image_load v[56:59], [v1,v6], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  a638: v_nop
  a63c: s_buffer_load_dwordx8 s[8:15], s[40:43], 8
  a644: v_cndmask_b32_e64 v54, 1.0, -1.0, s1
  a64c: s_waitcnt lgkmcnt(0)
  a650: v_add_f32_e64 v62, s9, 1.0
  a658: v_fma_f32 v65, s11, v53, s12
  a660: v_fma_f32 v66, s14, v53, s15
  a668: v_fmac_f32_e64 v53, -v64, s31
  a670: v_mov_b32_e32 v64, v41
  a674: v_sub_f32_e32 v48, v62, v48
  a678: v_fmac_f32_e32 v65, s10, v63
  a67c: v_fmac_f32_e32 v66, s13, v63
  a680: v_fma_f32 v63, s11, v53, s12
  a688: v_rcp_f32_e32 v48, v48
  a68c: v_fmac_f32_e32 v63, s10, v49
  a690: v_mul_legacy_f32_e32 v48, s8, v48
  a694: v_mul_legacy_f32_e32 v51, v48, v51
  a698: v_mul_legacy_f32_e32 v31, v48, v31
  a69c: v_mul_legacy_f32_e32 v48, v48, v50
  a6a0: s_waitcnt vmcnt(2)
  a6a4: v_sub_f32_e64 v61, v62, |v61|
  a6ac: s_waitcnt vmcnt(1)
  a6b0: v_sub_f32_e64 v52, v62, |v52|
  a6b8: v_rcp_f32_e32 v61, v61
  a6bc: v_fma_f32 v62, s14, v53, s15
  a6c4: s_waitcnt vmcnt(0)
  a6c8: v_mul_legacy_f32_e32 v50, 0x437f0000, v56            ; 0x437f0000=255f
  a6d0: v_mul_legacy_f32_e32 v56, 0x437f0000, v57            ; 0x437f0000=255f
  a6d8: v_fma_f32 v53, s37, v53, s38
  a6e0: v_rcp_f32_e32 v52, v52
  a6e4: v_mul_legacy_f32_e32 v57, 0x437f0000, v58            ; 0x437f0000=255f
  a6ec: v_fmac_f32_e32 v62, s13, v49
  a6f0: v_cvt_u32_f32_e32 v50, v50
  a6f4: v_cvt_u32_f32_e32 v56, v56
  a6f8: v_mul_legacy_f32_e32 v58, s8, v61
  a6fc: v_fmac_f32_e32 v53, s36, v49
  a700: v_cvt_u32_f32_e32 v49, v57
  a704: v_sub_f32_e32 v59, 1.0, v59
  a708: v_lshl_or_b32 v50, v56, 8, v50
  a710: v_mul_legacy_f32_e32 v52, s8, v52
  a714: v_fma_f32 v57, v67, v58, -v48
  a71c: v_fma_f32 v56, v66, v58, -v31
  a724: v_lshl_or_b32 v49, v49, 16, v50
  a72c: v_fma_f32 v61, v63, v52, -v51
  a734: v_fma_f32 v51, v65, v58, -v51
  a73c: v_fma_f32 v48, v53, v52, -v48
  a744: v_and_b32_e32 v50, 0xfff, v50
  a74c: v_fma_f32 v31, v62, v52, -v31
  a754: v_mul_legacy_f32_e32 v53, v61, v57
  a758: v_bfe_u32 v49, v49, 12, 12
  a760: v_mul_legacy_f32_e32 v52, v48, v56
  a764: v_cvt_f32_u32_e32 v50, v50
  a768: v_mov_b32_e32 v63, v40
  a76c: v_fma_f32 v48, v48, v51, -v53
  a774: v_mul_legacy_f32_e32 v51, v31, v51
  a778: v_fma_f32 v31, v31, v57, -v52
  a780: v_cvt_f32_u32_e32 v49, v49
  a784: v_fma_f32 v50, 0x3a000801, v50, -1.0                 ; 0x3a000801=0.0004884005f
  a790: v_mul_legacy_f32_e32 v52, v48, v48
  a794: v_fma_f32 v51, v61, v56, -v51
  a79c: v_and_b32_e32 v61, 0x80, v35
  a7a4: v_fma_f32 v49, 0x3a000801, v49, -1.0                 ; 0x3a000801=0.0004884005f
  a7b0: v_sub_f32_e64 v53, 1.0, |v50|
  a7b8: v_fmac_f32_e32 v52, v31, v31
  a7bc: v_mov_b32_e32 v65, v42
  a7c0: v_cmp_le_f32_e64 s1, 0, v49
  a7c8: v_sub_f32_e64 v53, v53, |v49|
  a7d0: v_fmac_f32_e32 v52, v51, v51
  a7d4: v_max_f32_e64 v56, -v53, -v53 clamp
  a7dc: v_rsq_f32_e32 v52, v52
  a7e0: v_cndmask_b32_e64 v57, v56, -v56, s1
  a7e8: v_cmp_le_f32_e64 s1, 0, v50
  a7f0: v_add_f32_e32 v49, v57, v49
  a7f4: v_mul_legacy_f32_e32 v52, v52, v54
  a7f8: v_cndmask_b32_e64 v54, v56, -v56, s1
  a800: v_mov_b32_e32 v56, 0
  a804: v_mul_legacy_f32_e32 v48, v52, v48
  a808: v_add_f32_e32 v50, v54, v50
  a80c: v_mul_legacy_f32_e32 v54, v49, v49
  a810: v_mul_legacy_f32_e32 v60, v52, v31
  a814: v_mul_legacy_f32_e32 v51, v52, v51
  a818: v_mul_legacy_f32_e32 v31, v48, v48
  a81c: v_fmac_f32_e32 v54, v50, v50
  a820: v_fmac_f32_e32 v31, v60, v60
  a824: v_fmac_f32_e32 v54, v53, v53
  a828: v_fmac_f32_e32 v31, v51, v51
  a82c: v_rsq_f32_e32 v52, v54
  a830: v_rsq_f32_e32 v54, v31
  a834: v_mul_legacy_f32_e32 v31, v50, v52
  a838: v_mul_legacy_f32_e32 v57, v49, v52
  a83c: v_mul_legacy_f32_e32 v58, v52, v53
  a840: v_mul_legacy_f32_e32 v50, v48, v54
  a844: v_mul_legacy_f32_e32 v49, v60, v54
  a848: v_mul_legacy_f32_e32 v48, v51, v54
  a84c: v_cmpx_eq_u32_e32 0, v61
  a850: s_cbranch_execz 0x203                                ; -> L_b060
  a854: s_load_dwordx8 s[8:15], s[4:5], 0x740
  a85c: v_and_b32_e32 v56, 0x2400, v35
  a864: s_mov_b32 s30, exec_lo
  a868: s_waitcnt lgkmcnt(0)
  a86c: image_load v[51:54], [v1,v6], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  a878: v_cmpx_eq_u32_e32 0, v56
  a87c: s_cbranch_execz 0xa3                                 ; -> L_ab0c
  a880: v_and_b32_e32 v31, 5, v35
  a884: v_mov_b32_e32 v44, 0
  a888: v_mov_b32_e32 v56, 0
  a88c: s_mov_b32 s12, exec_lo
  a890: v_cmpx_ne_u32_e32 5, v31
  a894: s_cbranch_execz 0x99                                 ; -> L_aafc
  a898: v_and_b32_e32 v31, 0x8001, v35
  a8a0: v_and_b32_e32 v44, 3, v35
  a8a4: v_and_b32_e32 v45, 0x1001, v35
  a8ac: v_mov_b32_e32 v56, 0
  a8b0: v_cmp_ne_u32_e64 s2, 0x8001, v31
  a8bc: v_cmp_ne_u32_e64 s1, 3, v44
  a8c4: v_cmp_ne_u32_e64 s3, 0x1001, v45
  a8d0: v_mov_b32_e32 v44, 0
  a8d4: s_and_b32 s1, s2, s1
  a8d8: s_and_b32 s1, s3, s1
  a8dc: s_and_saveexec_b32 s3, s1
  a8e0: s_cbranch_execz 0x86                                 ; -> L_aafc
  a8e4: v_and_b32_e32 v31, 12, v35
  a8e8: s_mov_b32 s13, exec_lo
  a8ec: v_cmpx_eq_u32_e32 12, v31
  a8f0: s_cbranch_execz 41                                   ; -> L_a998
  a8f4: v_lshrrev_b32_e32 v7, 5, v35
  a8f8: v_mov_b32_e32 v56, 0
  a8fc: s_mov_b32 s1, exec_lo
  a900: v_and_b32_e32 v7, 1, v7
  a904: v_cmpx_eq_u32_e32 1, v7
  a908: s_cbranch_execz 29                                   ; -> L_a980
  a90c: s_waitcnt vmcnt(0)
  a910: v_mul_legacy_f32_e32 v31, 0x437f0000, v54            ; 0x437f0000=255f
  a918: v_mul_legacy_f32_e32 v7, 0x437f0000, v53             ; 0x437f0000=255f
  a920: s_mov_b32 s2, exec_lo
  a924: v_cvt_u32_f32_e32 v31, v31
  a928: v_cvt_u32_f32_e32 v45, v7
  a92c: v_lshl_add_u32 v7, v31, 8, v45
  a934: v_cmpx_lt_u32_e32 0x7fff, v7
  a93c: s_cbranch_execz 7                                    ; -> L_a95c
  a940: s_load_dwordx4 s[8:11], s[4:5], 0x140
  a948: s_waitcnt lgkmcnt(0)
  a94c: s_buffer_load_dword s8, s[8:11], 0x5e0
  a954: s_waitcnt lgkmcnt(0)
  a958: v_mov_b32_e32 v56, s8
L_a95c:
  a95c: s_andn2_b32 exec_lo, s2, exec_lo
  a960: s_cbranch_execz 7                                    ; -> L_a980
  a964: s_load_dwordx4 s[8:11], s[4:5], 0x140
  a96c: s_waitcnt lgkmcnt(0)
  a970: s_buffer_load_dword s8, s[8:11], 0x5e4
  a978: s_waitcnt lgkmcnt(0)
  a97c: v_mov_b32_e32 v56, s8
L_a980:
  a980: s_mov_b32 exec_lo, s1
  a984: v_or_b32_e32 v45, 16, v35
  a988: v_cmp_lt_f32_e64 s1, 0, v46
  a990: v_cndmask_b32_e64 v7, v35, v45, s1
L_a998:
  a998: s_andn2_b32 exec_lo, s13, exec_lo
  a99c: s_cbranch_execz 84                                   ; -> L_aaf0
  a9a0: v_and_b32_e32 v31, 10, v35
  a9a4: s_mov_b32 s8, exec_lo
  a9a8: v_cmpx_eq_u32_e32 10, v31
  a9ac: v_or_b32_e32 v45, 16, v35
  a9b0: v_cmp_lt_f32_e64 s1, 0, v46
  a9b8: v_cndmask_b32_e64 v7, v35, v45, s1
  a9c0: s_andn2_b32 exec_lo, s8, exec_lo
  a9c4: s_cbranch_execz 72                                   ; -> L_aae8
  a9c8: v_and_b32_e32 v44, 0x8040, v35
  a9d0: v_mov_b32_e32 v31, 0
  a9d4: s_mov_b32 s9, exec_lo
  a9d8: v_cmpx_ne_u32_e32 0x8040, v44
  a9e0: s_cbranch_execz 62                                   ; -> L_aadc
  a9e4: v_and_b32_e32 v31, 0x1000, v35
  a9ec: s_mov_b32 s10, exec_lo
  a9f0: v_cmpx_eq_u32_e32 0, v31
  a9f4: s_cbranch_execz 37                                   ; -> L_aa8c
  a9f8: v_and_b32_e32 v31, 16, v35
  a9fc: s_mov_b32 s11, exec_lo
  aa00: v_cmpx_eq_u32_e32 0, v31
  aa04: s_cbranch_execz 17                                   ; -> L_aa4c
  aa08: v_and_b32_e32 v44, 0x4201, v35
  aa10: v_mov_b32_e32 v31, 0
  aa14: v_mov_b32_e32 v7, v35
  aa18: s_mov_b32 s14, exec_lo
  aa1c: v_cmpx_eq_u32_e32 0, v44
  aa20: v_cmp_ne_u32_e64 s1, 0, v35
  aa28: v_cmp_lt_f32_e64 s2, 0, v46
  aa30: v_or_b32_e32 v45, 16, v35
  aa34: s_and_b32 s1, s2, s1
  aa38: v_cndmask_b32_e64 v31, 0, v46, s1
  aa40: v_cndmask_b32_e64 v7, v35, v45, s1
  aa48: s_mov_b32 exec_lo, s14
L_aa4c:
  aa4c: s_andn2_b32 exec_lo, s11, exec_lo
  aa50: s_cbranch_execz 13                                   ; -> L_aa88
  aa54: s_mov_b32 s1, exec_lo
  aa58: v_cmpx_eq_u32_e32 27, v7
  aa5c: v_mul_legacy_f32_e32 v7, 0x437f0000, v46             ; 0x437f0000=255f
  aa64: v_cvt_u32_f32_e32 v7, v7
  aa68: v_bfe_u32 v7, v7, 4, 4
  aa70: v_cvt_f32_ubyte0_e32 v7, v7
  aa74: v_mul_legacy_f32_e32 v55, 0x3d888889, v7             ; 0x3d888889=0.06666667f
  aa7c: s_mov_b32 exec_lo, s1
  aa80: v_mov_b32_e32 v31, v55
  aa84: v_mov_b32_e32 v7, v35
L_aa88:
  aa88: s_mov_b32 exec_lo, s11
L_aa8c:
  aa8c: s_andn2_b32 exec_lo, s10, exec_lo
  aa90: s_cbranch_execz 16                                   ; -> L_aad4
  aa94: v_and_b32_e32 v7, 0x20010, v35
  aa9c: v_mov_b32_e32 v31, 0
  aaa0: s_mov_b32 s1, exec_lo
  aaa4: v_cmpx_eq_u32_e32 0x20010, v7
  aaac: v_mul_legacy_f32_e32 v7, 0x437f0000, v46             ; 0x437f0000=255f
  aab4: v_cvt_u32_f32_e32 v7, v7
  aab8: v_bfe_u32 v7, v7, 4, 4
  aac0: v_cvt_f32_ubyte0_e32 v7, v7
  aac4: v_mul_legacy_f32_e32 v31, 0x3d888889, v7             ; 0x3d888889=0.06666667f
  aacc: s_mov_b32 exec_lo, s1
  aad0: v_mov_b32_e32 v7, v35
L_aad4:
  aad4: s_mov_b32 exec_lo, s10
  aad8: v_mov_b32_e32 v35, v7
L_aadc:
  aadc: s_mov_b32 exec_lo, s9
  aae0: v_mov_b32_e32 v55, v31
  aae4: v_mov_b32_e32 v7, v35
L_aae8:
  aae8: s_mov_b32 exec_lo, s8
  aaec: v_mov_b32_e32 v56, 0
L_aaf0:
  aaf0: s_mov_b32 exec_lo, s13
  aaf4: v_mov_b32_e32 v44, v55
  aaf8: v_mov_b32_e32 v35, v7
L_aafc:
  aafc: s_mov_b32 exec_lo, s12
  ab00: v_mov_b32_e32 v63, v40
  ab04: v_mov_b32_e32 v64, v41
  ab08: v_mov_b32_e32 v65, v42
L_ab0c:
  ab0c: s_andn2_b32 exec_lo, s30, exec_lo
  ab10: s_cbranch_execz 0x151                                ; -> L_b058
  ab14: s_load_dwordx4 s[8:11], s[4:5], 0xa0
  ab1c: v_cvt_f32_u32_e32 v7, v6
  ab20: v_cvt_f32_u32_e32 v46, v1
  ab24: v_fmac_f32_e32 v46, s28, v7
  ab28: s_mov_b32 s28, exec_lo
  ab2c: v_cvt_u32_f32_e32 v7, v46
  ab30: v_lshrrev_b32_e32 v46, 5, v7
  ab34: v_lshlrev_b32_e64 v7, v7, 1
  ab3c: s_waitcnt lgkmcnt(0)
  ab40: buffer_load_format_x v46, v46, s[8:11], 0 idxen
  ab48: s_waitcnt vmcnt(0)
  ab4c: v_and_b32_e32 v7, v7, v46
  ab50: v_and_b32_e32 v46, 0x2000, v35
  ab58: v_cmp_ne_u32_e64 s1, 0, v7
  ab60: v_cmpx_eq_u32_e32 0, v46
  ab64: s_cbranch_execz 0xf5                                 ; -> L_af3c
  ab68: v_lshrrev_b32_e32 v46, 10, v35
  ab6c: v_mov_b32_e32 v56, 0
  ab70: v_mov_b32_e32 v55, 0
  ab74: v_mov_b32_e32 v63, v40
  ab78: v_mov_b32_e32 v64, v41
  ab7c: v_and_b32_e32 v60, 1, v46
  ab80: v_mov_b32_e32 v65, v42
  ab84: v_mov_b32_e32 v46, v56
  ab88: s_mov_b32 s31, exec_lo
  ab8c: v_cmpx_eq_u32_e32 1, v60
  ab90: s_cbranch_execz 0xe8                                 ; -> L_af34
  ab94: s_load_dwordx4 s[8:11], s[4:5], 0x140
  ab9c: v_mul_legacy_f32_e32 v52, 0x437f0000, v52            ; 0x437f0000=255f
  aba4: v_mul_legacy_f32_e32 v46, 0x437f0000, v47            ; 0x437f0000=255f
  abac: v_mul_legacy_f32_e32 v47, 0x437f0000, v51            ; 0x437f0000=255f
  abb4: s_load_dwordx4 s[16:19], s[4:5], 0x840
  abbc: v_mov_b32_e32 v60, 0
  abc0: v_cvt_u32_f32_e32 v55, v52
  abc4: v_cvt_u32_f32_e32 v46, v46
  abc8: v_cvt_u32_f32_e32 v47, v47
  abcc: v_mov_b32_e32 v62, 1.0
  abd0: v_mov_b32_e32 v63, v40
  abd4: v_lshlrev_b32_e32 v52, 8, v55
  abd8: v_bfe_u32 v46, v46, 6, 1
  abe0: v_mov_b32_e32 v64, v41
  abe4: v_mov_b32_e32 v65, v42
  abe8: v_mov_b32_e32 v61, v60
  abec: v_and_or_b32 v52, v52, 0x700, v47
  abf8: v_and_b32_e32 v47, 8, v55
  abfc: v_mov_b32_e32 v55, v62
  ac00: v_mov_b32_e32 v66, v60
  ac04: s_waitcnt lgkmcnt(0)
  ac08: s_buffer_load_dword s34, s[8:11], 0x5dc
  ac10: v_mov_b32_e32 v56, v60
  ac14: v_cmp_eq_u32_e64 s2, 0, v47
  ac1c: v_mov_b32_e32 v67, v60
  ac20: v_mov_b32_e32 v69, v62
  ac24: v_mov_b32_e32 v68, v60
  ac28: s_mov_b32 s35, exec_lo
  ac2c: v_cndmask_b32_e64 v47, 0, v53, s2
  ac34: v_cmpx_ne_u32_e32 0x7ff, v52
  ac3c: s_cbranch_execz 89                                   ; -> L_ada4
  ac40: s_load_dwordx4 s[8:11], s[4:5], 0x1e0
  ac48: v_mov_b32_e32 v63, v40
  ac4c: v_mov_b32_e32 v64, v41
  ac50: v_mov_b32_e32 v65, v42
  ac54: s_mov_b32 s36, exec_lo
  ac58: s_waitcnt lgkmcnt(0)
  ac5c: buffer_load_dwordx3 v[67:69], v52, s[8:11], 0 idxen
  ac64: buffer_load_dwordx3 v[60:62], v52, s[8:11], 0 idxen offset:12
  ac6c: s_waitcnt vmcnt(0)
  ac70: v_mul_legacy_f32_e32 v55, v68, v61
  ac74: v_fmac_f32_e32 v55, v67, v60
  ac78: v_fmac_f32_e32 v55, v69, v62
  ac7c: v_fma_f32 v56, v61, -v55, v68
  ac84: v_fma_f32 v70, v60, -v55, v67
  ac8c: v_fma_f32 v71, v62, -v55, v69
  ac94: v_mul_legacy_f32_e32 v66, v56, v56
  ac98: v_fmac_f32_e32 v66, v70, v70
  ac9c: v_fmac_f32_e32 v66, v71, v71
  aca0: v_rsq_f32_e32 v72, v66
  aca4: v_mul_legacy_f32_e32 v66, v56, v72
  aca8: v_mul_legacy_f32_e32 v56, v71, v72
  acac: v_mul_legacy_f32_e32 v71, v62, v67
  acb0: v_mul_legacy_f32_e32 v55, v70, v72
  acb4: v_mul_legacy_f32_e32 v70, v61, v69
  acb8: v_fma_f32 v69, v60, v69, -v71
  acc0: v_fma_f32 v70, v62, v68, -v70
  acc8: v_mul_legacy_f32_e32 v68, v60, v68
  accc: v_mul_legacy_f32_e32 v71, v69, v69
  acd0: v_fma_f32 v68, v61, v67, -v68
  acd8: v_fmac_f32_e32 v71, v70, v70
  acdc: v_fmac_f32_e32 v71, v68, v68
  ace0: v_rsq_f32_e32 v71, v71
  ace4: v_mul_legacy_f32_e32 v67, v70, v71
  ace8: v_mul_legacy_f32_e32 v69, v69, v71
  acec: v_mul_legacy_f32_e32 v68, v68, v71
  acf0: v_cmpx_gt_f32_e32 1.0, v53
  acf4: s_cbranch_execz 43                                   ; -> L_ada4
  acf8: s_buffer_load_dwordx2 s[2:3], s[16:19], 56
  ad00: s_load_dwordx8 s[8:15], s[4:5], 0x2c0
  ad08: s_mov_b32 s20, 0
  ad0c: s_mov_b32 s21, 0xc00000
  ad14: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  ad1c: s_mov_b32 s23, 0
  ad20: v_sub_f32_e32 v53, 1.0, v53
  ad24: s_waitcnt lgkmcnt(0)
  ad28: v_mul_legacy_f32_e32 v63, s3, v44
  ad2c: v_mul_legacy_f32_e32 v64, s3, v45
  ad30: image_sample_lz v[63:64], [v63,v64], s[8:15], s[20:23] dmask:0x3 dim:SQ_RSRC_IMG_2D
  ad3c: s_waitcnt vmcnt(0)
  ad40: v_fma_f32 v64, v64, 2.0, -1.0
  ad48: v_fma_f32 v63, v63, 2.0, -1.0
  ad50: v_mul_legacy_f32_e32 v64, s2, v64
  ad54: v_mul_legacy_f32_e32 v63, s2, v63
  ad58: v_mul_legacy_f32_e32 v65, v64, v69
  ad5c: v_mul_legacy_f32_e32 v70, v64, v67
  ad60: v_mul_legacy_f32_e32 v64, v64, v68
  ad64: v_fmac_f32_e32 v65, v63, v66
  ad68: v_fmac_f32_e32 v70, v63, v55
  ad6c: v_fmac_f32_e32 v64, v63, v56
  ad70: v_fma_f32 v65, v65, v53, v41
  ad78: v_fma_f32 v63, v70, v53, v40
  ad80: v_fma_f32 v53, v64, v53, v42
  ad88: v_mul_legacy_f32_e32 v70, v65, v65
  ad8c: v_fmac_f32_e32 v70, v63, v63
  ad90: v_fmac_f32_e32 v70, v53, v53
  ad94: v_rsq_f32_e32 v70, v70
  ad98: v_mul_legacy_f32_e32 v64, v65, v70
  ad9c: v_mul_legacy_f32_e32 v63, v63, v70
  ada0: v_mul_legacy_f32_e32 v65, v53, v70
L_ada4:
  ada4: s_mov_b32 exec_lo, s35
  ada8: v_sub_f32_e32 v53, v57, v64
  adac: v_sub_f32_e32 v31, v31, v63
  adb0: v_sub_f32_e32 v57, v58, v65
  adb4: v_cmp_lt_f32_e64 s2, 0x3ca0a0a1, v47                 ; 0x3ca0a0a1=0.01960784f
  adc0: v_cmp_ne_u32_e64 s3, 0x7ff, v52
  adcc: v_fmac_f32_e32 v64, v53, v59
  add0: v_fmac_f32_e32 v63, v31, v59
  add4: v_fmac_f32_e32 v65, v57, v59
  add8: s_and_b32 s2, s2, s3
  addc: v_mul_legacy_f32_e32 v31, v64, v64
  ade0: v_fmac_f32_e32 v31, v63, v63
  ade4: v_fmac_f32_e32 v31, v65, v65
  ade8: v_rsq_f32_e32 v53, v31
  adec: v_mul_legacy_f32_e32 v31, v53, v63
  adf0: v_mul_legacy_f32_e32 v57, v53, v64
  adf4: v_mul_legacy_f32_e32 v58, v53, v65
  adf8: v_or_b32_e32 v53, 1, v35
  adfc: v_mov_b32_e32 v63, v40
  ae00: v_mov_b32_e32 v64, v41
  ae04: v_mov_b32_e32 v65, v42
  ae08: s_and_saveexec_b32 s2, s2
  ae0c: s_cbranch_execz 68                                   ; -> L_af20
  ae10: v_fma_f32 v45, v45, 2.0, -1.0
  ae18: v_fma_f32 v44, v44, 2.0, -1.0
  ae20: s_buffer_load_dwordx4 s[8:11], s[16:19], 80
  ae28: v_mul_legacy_f32_e32 v52, v45, v45
  ae2c: v_mul_legacy_f32_e32 v53, v66, v44
  ae30: v_mul_legacy_f32_e32 v55, v55, v44
  ae34: v_fmac_f32_e32 v52, v44, v44
  ae38: v_fmac_f32_e32 v53, v69, v45
  ae3c: v_mul_legacy_f32_e32 v44, v56, v44
  ae40: v_fmac_f32_e32 v55, v67, v45
  ae44: v_sqrt_f32_e32 v52, v52
  ae48: v_mul_legacy_f32_e32 v56, v53, v53
  ae4c: v_fmac_f32_e32 v44, v68, v45
  ae50: v_fmac_f32_e32 v56, v55, v55
  ae54: s_waitcnt lgkmcnt(0)
  ae58: v_mul_legacy_f32_e64 v45, s8, v52 clamp
  ae60: v_fmac_f32_e32 v56, v44, v44
  ae64: v_log_f32_e32 v45, v45
  ae68: v_rsq_f32_e32 v52, v56
  ae6c: v_mul_legacy_f32_e32 v45, s10, v45
  ae70: v_fma_f32 v53, -v53, v52, -v61
  ae78: v_exp_f32_e32 v45, v45
  ae7c: v_fma_f32 v55, -v55, v52, -v60
  ae84: v_fma_f32 v44, -v44, v52, -v62
  ae8c: v_mul_legacy_f32_e32 v56, s9, v53
  ae90: v_fmac_f32_e32 v61, s9, v53
  ae94: v_mul_legacy_f32_e32 v52, s9, v55
  ae98: v_fmac_f32_e32 v60, s9, v55
  ae9c: v_mul_legacy_f32_e32 v53, s9, v44
  aea0: v_fmac_f32_e32 v62, s9, v44
  aea4: v_fmac_f32_e64 v61, -v45, v56
  aeac: v_fmac_f32_e64 v60, -v45, v52
  aeb4: v_fmac_f32_e64 v62, -v45, v53
  aebc: v_mul_legacy_f32_e32 v44, v61, v61
  aec0: v_fmac_f32_e32 v44, v60, v60
  aec4: v_fmac_f32_e32 v44, v62, v62
  aec8: v_rsq_f32_e32 v44, v44
  aecc: v_fma_f32 v45, v61, v44, -v41
  aed4: v_fma_f32 v52, v60, v44, -v40
  aedc: v_fma_f32 v44, v62, v44, -v42
  aee4: v_fma_f32 v45, v45, v47, v41
  aeec: v_fma_f32 v52, v52, v47, v40
  aef4: v_fma_f32 v44, v44, v47, v42
  aefc: v_mul_legacy_f32_e32 v53, v45, v45
  af00: v_fmac_f32_e32 v53, v52, v52
  af04: v_fmac_f32_e32 v53, v44, v44
  af08: v_rsq_f32_e32 v47, v53
  af0c: v_or_b32_e32 v53, 0x805, v35
  af14: v_mul_legacy_f32_e32 v63, v52, v47
  af18: v_mul_legacy_f32_e32 v64, v45, v47
  af1c: v_mul_legacy_f32_e32 v65, v44, v47
L_af20:
  af20: s_mov_b32 exec_lo, s2
  af24: v_mov_b32_e32 v35, v53
  af28: s_waitcnt lgkmcnt(0)
  af2c: v_mov_b32_e32 v56, s34
  af30: v_mov_b32_e32 v55, v59
L_af34:
  af34: s_mov_b32 exec_lo, s31
  af38: v_mov_b32_e32 v44, 0
L_af3c:
  af3c: s_andn2_b32 exec_lo, s28, exec_lo
  af40: s_cbranch_execz 45                                   ; -> L_aff8
  af44: v_mul_legacy_f32_e32 v44, 0x437f0000, v51            ; 0x437f0000=255f
  af4c: v_or_b32_e32 v35, 16, v35
  af50: v_mov_b32_e32 v46, 0
  af54: s_mov_b32 s2, exec_lo
  af58: v_cvt_u32_f32_e32 v45, v44
  af5c: v_cndmask_b32_e64 v44, 0, v59, s1
  af64: v_and_b32_e32 v56, 0x7f, v45
  af6c: v_and_or_b32 v45, v45, 0x80, v7
  af78: v_cmpx_ne_u32_e32 0, v45
  af7c: v_mul_legacy_f32_e32 v45, 0x437f0000, v47            ; 0x437f0000=255f
  af84: v_cvt_u32_f32_e32 v45, v45
  af88: v_bfe_u32 v46, v45, 6, 1
  af90: s_mov_b32 exec_lo, s2
  af94: v_mov_b32_e32 v55, 0
  af98: s_and_saveexec_b32 s1, s1
  af9c: s_cbranch_execz 17                                   ; -> L_afe4
  afa0: v_sub_f32_e32 v47, v57, v41
  afa4: v_sub_f32_e32 v31, v31, v40
  afa8: v_mov_b32_e32 v55, v59
  afac: v_fma_f32 v45, v44, v47, v41
  afb4: v_sub_f32_e32 v47, v58, v42
  afb8: v_fma_f32 v31, v44, v31, v40
  afc0: v_mul_legacy_f32_e32 v51, v45, v45
  afc4: v_fma_f32 v44, v44, v47, v42
  afcc: v_fmac_f32_e32 v51, v31, v31
  afd0: v_fmac_f32_e32 v51, v44, v44
  afd4: v_rsq_f32_e32 v47, v51
  afd8: v_mul_legacy_f32_e32 v31, v47, v31
  afdc: v_mul_legacy_f32_e32 v57, v47, v45
  afe0: v_mul_legacy_f32_e32 v58, v47, v44
L_afe4:
  afe4: s_mov_b32 exec_lo, s1
  afe8: v_mov_b32_e32 v63, v40
  afec: v_mov_b32_e32 v64, v41
  aff0: v_mov_b32_e32 v65, v42
  aff4: v_mov_b32_e32 v44, v54
L_aff8:
  aff8: s_mov_b32 exec_lo, s28
  affc: v_and_or_b32 v7, v35, 0x400, v7
  b008: v_cmp_ne_u32_e64 s2, 0, v46
  b010: v_cmp_ne_u32_e64 s1, 0, v7
  b018: s_and_b32 s1, s1, s2
  b01c: s_and_saveexec_b32 s1, s1
  b020: s_cbranch_execz 13                                   ; -> L_b058
  b024: v_sub_f32_e32 v46, v57, v64
  b028: v_sub_f32_e32 v45, v31, v63
  b02c: v_fmac_f32_e32 v64, v55, v46
  b030: v_sub_f32_e32 v46, v58, v65
  b034: v_fmac_f32_e32 v63, v55, v45
  b038: v_mul_legacy_f32_e32 v31, v64, v64
  b03c: v_fmac_f32_e32 v65, v55, v46
  b040: v_fmac_f32_e32 v31, v63, v63
  b044: v_fmac_f32_e32 v31, v65, v65
  b048: v_rsq_f32_e32 v46, v31
  b04c: v_mul_legacy_f32_e32 v63, v46, v63
  b050: v_mul_legacy_f32_e32 v64, v46, v64
  b054: v_mul_legacy_f32_e32 v65, v46, v65
L_b058:
  b058: s_mov_b32 exec_lo, s30
  b05c: v_mov_b32_e32 v55, v44
L_b060:
  b060: s_mov_b32 exec_lo, s29
  b064: v_sub_f32_e64 v7, s32, s33
  b06c: v_fma_f32 v31, v7, v32, s33
  b074: s_and_saveexec_b32 s1, vcc_lo
  b078: s_cbranch_execz 8                                    ; -> L_b09c
  b07c: s_buffer_load_dwordx2 s[2:3], s[44:47], 0xc0
  b084: s_waitcnt lgkmcnt(0)
  b088: v_sub_f32_e64 v7, s2, s3
  b090: v_sub_f32_e32 v45, s3, v31
  b094: v_fmac_f32_e32 v45, v7, v32
  b098: v_fmac_f32_e32 v31, v45, v34
L_b09c:
  b09c: s_mov_b32 exec_lo, s1
  b0a0: v_mul_legacy_f32_e32 v44, v29, v41
  b0a4: v_cmp_eq_f32_e64 s2, 0, v55
  b0ac: v_mov_b32_e32 v7, 0
  b0b0: v_mov_b32_e32 v45, 0
  b0b4: v_fmac_f32_e32 v44, v28, v40
  b0b8: v_mov_b32_e32 v34, v7
  b0bc: v_mov_b32_e32 v32, v7
  b0c0: v_fmac_f32_e32 v44, v30, v42
  b0c4: v_cmp_ge_f32_e64 s1, 0, v44
  b0cc: s_and_b32 s1, s2, s1
  b0d0: s_and_b32 s2, s84, exec_lo
  b0d4: s_and_b32 s1, s1, exec_lo
  b0d8: s_and_b32 s1, s1, s2
  b0dc: s_xor_b32 s1, s1, s2
  b0e0: s_bcnt1_i32_b32 s1, s1
  b0e4: s_cbranch_scc0 0xf3b                                 ; -> L_edd4
  b0e8: s_load_dwordx8 s[8:15], s[4:5], 0x320
  b0f0: v_mul_legacy_f32_e32 v34, v50, v64
  b0f4: v_and_b32_e32 v35, 0xc20, v35
  b0fc: v_cmp_lt_f32_e64 s2, 0, v55
  b104: v_mul_legacy_f32_e32 v45, 0x3b23d70a, v14            ; 0x3b23d70a=0.0025f
  b10c: s_mov_b32 s16, exec_lo
  b110: v_fmac_f32_e32 v34, v49, v63
  b114: v_cmp_eq_u32_e64 s1, 0, v35
  b11c: v_mov_b32_e32 v35, 0x3ba3d70a                        ; 0x3ba3d70a=0.005f
  b124: v_fmac_f32_e32 v34, v48, v65
  b128: s_and_b32 s1, s2, s1
  b12c: v_mul_legacy_f32_e32 v34, v34, v34
  b130: s_waitcnt lgkmcnt(0)
  b134: image_load v32, [v1,v6], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  b140: v_fma_f32 v34, -v34, v34, 1.0 clamp
  b148: s_buffer_load_dwordx2 s[12:13], s[24:27], 0x100
  b150: s_waitcnt vmcnt(0)
  b154: v_and_b32_e32 v7, 7, v32
  b158: v_and_b32_e32 v32, 3, v32
  b15c: v_cmp_ne_u32_e64 s3, 5, v7
  b164: s_and_b32 s1, s1, s3
  b168: v_cndmask_b32_e64 v35, 0x3a83126f, v35, s1           ; 0x3a83126f=0.001f
  b174: v_cmp_eq_u32_e64 s1, 1, v32
  b17c: v_fmac_f32_e32 v35, v33, v35
  b180: v_cndmask_b32_e64 v32, v45, 0, s1
  b188: v_mul_legacy_f32_e32 v33, v35, v34
  b18c: v_max_f32_e32 v32, v33, v32
  b190: v_fma_f32 v33, v32, v40, v37
  b198: v_fma_f32 v34, v32, v41, v38
  b1a0: v_fma_f32 v35, v32, v42, v39
  b1a8: v_cndmask_b32_e64 v32, 32, 16, vcc_lo
  b1b0: s_waitcnt lgkmcnt(0)
  b1b4: v_cmpx_le_f32_e32 s12, v14
  b1b8: s_cbranch_execz 64                                   ; -> L_b2bc
  b1bc: s_load_dwordx4 s[8:11], s[4:5], 0x140
  b1c4: s_waitcnt lgkmcnt(0)
  b1c8: s_buffer_load_dwordx2 s[14:15], s[8:11], 0x5fc
  b1d0: s_buffer_load_dword s8, s[8:11], 0x5f0
  b1d8: s_waitcnt lgkmcnt(0)
  b1dc: v_add_nc_u32_e32 v45, s14, v1
  b1e0: v_add_nc_u32_e32 v46, s15, v6
  b1e4: v_cvt_f32_u32_e32 v45, v45
  b1e8: v_cvt_f32_u32_e32 v46, v46
  b1ec: v_mul_legacy_f32_e32 v45, 0x3eaaaaab, v45            ; 0x3eaaaaab=0.3333333f
  b1f4: v_mul_legacy_f32_e32 v46, 0x3eaaaaab, v46            ; 0x3eaaaaab=0.3333333f
  b1fc: v_fract_f32_e32 v47, v45
  b200: v_cmp_ge_f32_e64 vcc_lo, v45, -v45
  b208: v_cndmask_b32_e64 v45, -v47, v47, vcc_lo
  b210: v_fract_f32_e32 v47, v46
  b214: v_cmp_ge_f32_e64 vcc_lo, v46, -v46
  b21c: v_mul_legacy_f32_e32 v45, 0x40400000, v45            ; 0x40400000=3f
  b224: v_cndmask_b32_e64 v46, -v47, v47, vcc_lo
  b22c: v_fmac_f32_e32 v45, 0x41100000, v46                  ; 0x41100000=9f
  b234: v_cvt_i32_f32_e32 v45, v45
  b238: v_add_nc_u32_e32 v45, s8, v45
  b23c: s_mov_b32 s8, exec_lo
  b240: v_mul_hi_u32 v46, 0x38e38e39, v45                    ; 0x38e38e39=0.0001085069f
  b24c: v_lshrrev_b32_e32 v46, 1, v46
  b250: v_lshl_add_u32 v46, v46, 3, v46
  b258: v_sub_nc_u32_e32 v46, v45, v46
  b25c: v_mov_b32_e32 v45, 0x3f666666                        ; 0x3f666666=0.9f
  b264: v_cmpx_ne_u32_e32 0, v46
  b268: v_lshl_add_u32 v45, v46, 2, 28
  b270: v_and_b32_e32 v45, 28, v45
  b274: v_bfe_u32 v45, 0x18476352, v45, 4                    ; 0x18476352=f16(937,0.0020885)
  b280: v_cvt_f32_ubyte0_e32 v45, v45
  b284: v_mul_legacy_f32_e32 v45, 0x3dcccccd, v45            ; 0x3dcccccd=0.1f
  b28c: s_mov_b32 exec_lo, s8
  b290: v_sub_f32_e64 v46, s13, s12
  b298: v_subrev_f32_e32 v47, s12, v14
  b29c: v_rcp_f32_e32 v46, v46
  b2a0: v_mul_legacy_f32_e64 v46, v47, v46 clamp
  b2a8: v_cmp_gt_f32_e32 vcc_lo, v45, v46
  b2ac: v_cndmask_b32_e64 v45, 0x80, 0, vcc_lo
  b2b8: v_or_b32_e32 v32, v45, v32
L_b2bc:
  b2bc: s_mov_b32 exec_lo, s16
  b2c0: v_cmp_gt_f32_e32 vcc_lo, 0, v44
  b2c4: s_and_b32 s2, s2, s3
  b2c8: s_and_b32 s2, s2, vcc_lo
  b2cc: s_and_saveexec_b32 s2, s2
  b2d0: s_cbranch_execz 64                                   ; -> L_b3d4
  b2d4: v_mov_b32_e32 v45, 0
  b2d8: s_mov_b32 s3, exec_lo
  b2dc: v_cmpx_eq_u32_e32 0, v7
  b2e0: s_cbranch_execz 20                                   ; -> L_b334
  b2e4: s_load_dwordx4 s[8:11], s[4:5], 0x260
  b2ec: s_waitcnt lgkmcnt(0)
  b2f0: s_nop 0
  b2f4: buffer_load_dword v7, v43, s[8:11], 0 idxen offset:12
  b2fc: v_nop
  b300: s_load_dwordx4 s[8:11], s[4:5], 96
  b308: s_waitcnt vmcnt(0)
  b30c: v_lshrrev_b32_e32 v7, 16, v7
  b310: s_waitcnt lgkmcnt(0)
  b314: buffer_load_dword v7, v7, s[8:11], 0 idxen offset:24
  b31c: s_waitcnt vmcnt(0)
  b320: v_lshrrev_b32_e32 v7, 20, v7
  b324: v_and_b32_e32 v7, 1, v7
  b328: v_cmp_eq_u32_e32 vcc_lo, 1, v7
  b32c: v_cndmask_b32_e64 v45, 0, -1, vcc_lo
L_b334:
  b334: s_mov_b32 exec_lo, s3
  b338: v_cmp_eq_u32_e32 vcc_lo, -1, v45
  b33c: s_xor_b32 s3, vcc_lo, -1
  b340: s_and_saveexec_b32 s3, s3
  b344: s_cbranch_execz 35                                   ; -> L_b3d4
  b348: v_mov_b32_e32 v7, 0x3cf5c28f                         ; 0x3cf5c28f=0.03f
  b350: v_cndmask_b32_e64 v7, 0x3dcccccd, v7, s1             ; 0x3dcccccd=0.1f
  b35c: s_mov_b32 s1, exec_lo
  b360: v_cmpx_ne_u32_e32 0, v56
  b364: s_cbranch_execz 17                                   ; -> L_b3ac
  b368: s_load_dwordx4 s[8:11], s[4:5], 0x280
  b370: v_sub_f32_e32 v35, 1.0, v55
  b374: v_log_f32_e32 v35, v35
  b378: s_waitcnt lgkmcnt(0)
  b37c: buffer_load_dword v33, v56, s[8:11], 0 idxen offset:36
  b384: buffer_load_dword v7, v56, s[8:11], 0 idxen offset:40
  b38c: buffer_load_dword v34, v56, s[8:11], 0 idxen offset:44
  b394: s_waitcnt vmcnt(2)
  b398: v_mul_legacy_f32_e32 v33, v35, v33
  b39c: s_waitcnt vmcnt(0)
  b3a0: v_sub_f32_e32 v34, v34, v7
  b3a4: v_exp_f32_e32 v33, v33
  b3a8: v_fmac_f32_e32 v7, v33, v34
L_b3ac:
  b3ac: s_mov_b32 exec_lo, s1
  b3b0: v_fmac_f32_e64 v37, -v7, v40
  b3b8: v_fmac_f32_e64 v38, -v7, v41
  b3c0: v_fmac_f32_e64 v39, -v7, v42
  b3c8: v_mov_b32_e32 v33, v37
  b3cc: v_mov_b32_e32 v34, v38
  b3d0: v_mov_b32_e32 v35, v39
L_b3d4:
  b3d4: s_mov_b32 exec_lo, s2
  b3d8: s_load_dwordx4 s[16:19], s[80:81], 64
  b3e0: v_max_f32_e64 v7, 0x3dcccccd, |v44|                  ; 0x3dcccccd=0.1f
  b3ec: v_add_f32_e32 v38, v36, v27
  b3f0: v_add_f32_e32 v36, 0x41080000, v36                   ; 0x41080000=8.5f
  b3f8: v_add_f32_e32 v37, 0xc30c0000, v14                   ; 0xc30c0000=-140f
  b400: s_and_b32 s1, s84, exec_lo
  b404: v_rcp_f32_e32 v7, v7
  b408: s_ff1_i32_b32 s1, s1
  b40c: s_mov_b32 s3, 0
  b410: v_mul_legacy_f32_e64 v37, 0x3c888889, v37 clamp      ; 0x3c888889=0.01666667f
  b41c: v_max_f32_e32 v45, 0x3a83126f, v38                   ; 0x3a83126f=0.001f
  b424: v_mov_b32_e32 v44, 0x45800000                        ; 0x45800000=4096f
  b42c: s_mov_b32 s48, 0
  b430: v_madak_f32 v39, -2.0, v37, 0x40400000               ; 0x40400000=3f
  b438: v_mul_legacy_f32_e32 v37, v37, v37
  b43c: v_fmac_f32_e32 v36, 0x3e4ccccd, v7                   ; 0x3e4ccccd=0.2f
  b444: s_waitcnt lgkmcnt(0)
  b448: s_and_b32 s17, s17, 0xffff
  b450: v_mul_legacy_f32_e32 v37, 0xc0a00000, v37            ; 0xc0a00000=-5f
  b458: s_lshr_b64 s[28:29], s[16:17], 8
  b45c: v_add_f32_e32 v38, v36, v45
  b460: v_mov_b32_e32 v7, s28
  b464: v_fmac_f32_e32 v38, v37, v39
  b468: v_readlane_b32 s2, v7, s1
  b470: v_mov_b32_e32 v37, 0
  b474: v_mbcnt_lo_u32_b32 v39, -1, 0
  b47c: s_lshl_b64 s[8:9], s[2:3], 8
  b480: v_mov_b32_e32 v48, v37
  b484: s_or_b32 s8, s8, 48
  b488: s_load_dword s49, s[8:9], null
  b490: v_writelane_b32 v48, 0, 12
  b498: v_writelane_b32 v48, 0, 13
  b4a0: v_writelane_b32 v48, 0, 14
  b4a8: s_waitcnt lgkmcnt(0)
  b4ac: s_cmp_gt_i32 s49, 0
  b4b0: s_cselect_b32 s1, exec_lo, 0
  b4b4: s_and_b32 s3, s84, exec_lo
  b4b8: s_and_b32 s1, s1, exec_lo
  b4bc: s_and_b32 s38, s1, s3
  b4c0: s_cmp_lg_u32 s38, 0
  b4c4: s_cbranch_scc0 0x3bc                                 ; -> L_c3b8
  b4c8: v_mov_b32_e32 v37, 0
  b4cc: v_bfi_b32 v36, 0xffffff80, 0, 0
  b4d8: v_rcp_f32_e32 v7, v30
  b4dc: v_mov_b32_e32 v44, 0x45800000                        ; 0x45800000=4096f
  b4e4: s_mov_b32 s14, s38
  b4e8: v_mov_b32_e32 v40, v37
  b4ec: v_readfirstlane_b32 s39, v36
  b4f0: v_rcp_f32_e32 v43, v29
  b4f4: v_mov_b32_e32 v36, v37
  b4f8: v_mov_b32_e32 v42, v37
  b4fc: v_mov_b32_e32 v41, v37
  b500: v_mov_b32_e32 v46, v37
  b504: v_rcp_f32_e32 v47, v28
  b508: v_mov_b32_e32 v49, v37
  b50c: s_nop 0
L_b510:
  b510: v_lshlrev_b32_e64 v61, v39, 1
  b518: v_mov_b32_e32 v51, -1
  b51c: s_and_b32 s1, s49, 7
  b520: v_add_nc_u32_e32 v40, 1, v40
  b524: s_cmp_lg_u32 s1, 6
  b528: v_and_b32_e32 v52, s14, v61
  b52c: v_mov_b32_e32 v53, v51
  b530: v_mov_b32_e32 v54, v51
  b534: s_cselect_b32 s3, exec_lo, 0
  b538: v_cmp_ne_u32_e32 vcc_lo, 0, v52
  b53c: v_mov_b32_e32 v52, v51
  b540: s_and_b32 s3, s3, vcc_lo
  b544: s_and_saveexec_b32 s3, s3
  b548: s_cbranch_execz 13                                   ; -> L_b580
  b54c: s_nop 0
  b550: v_mov_b32_e32 v51, s49
  b554: s_mov_b32 s8, s2
  b558: s_brev_b32 s9, 1
  b55c: s_mov_b32 s10, -1
  b560: s_mov_b32 s11, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  b568: image_bvh_intersect_ray v[51:54], [v51,v44,v33,v34,v35,v28,v29,v30,v47,v43,v7], s[8:11]
  b57c: s_nop 0
L_b580:
  b580: s_mov_b32 exec_lo, s3
  b584: s_mov_b32 s3, 0
  b588: v_nop
  b58c: s_lshr_b32 s10, s49, 3
  b590: s_mov_b32 s11, 0
  b594: s_lshl_b64 s[8:9], s[2:3], 8
  b598: s_lshl_b64 s[18:19], s[10:11], 6
  b59c: s_add_u32 s12, s18, s8
  b5a0: s_addc_u32 s13, s19, s9
  b5a4: s_or_b32 s3, s12, 48
  b5a8: s_cmp_eq_u32 s1, 6
  b5ac: v_mov_b32_e32 v55, s3
  b5b0: s_cselect_b32 s1, exec_lo, 0
  b5b4: s_mov_b32 s9, s13
  b5b8: v_readlane_b32 s3, v48, 14
  b5c0: v_cndmask_b32_e64 v55, s12, v55, s1
  b5c8: v_readfirstlane_b32 s8, v55
  b5cc: v_mov_b32_e32 v55, s3
  b5d0: s_load_dwordx4 s[20:23], s[8:9], null
  b5d8: s_mov_b32 null, 0
  b5dc: v_readlane_b32 s8, v48, 12
  b5e4: v_readlane_b32 s9, v48, 13
  b5ec: v_max3_u32 v55, s8, s9, v55
  b5f4: v_cmp_lt_u32_e32 vcc_lo, 7, v55
  b5f8: s_cbranch_vccz 79                                    ; -> L_b738
  b5fc: s_nop 0
  b600: v_mov_b32_e32 v56, s3
  b604: v_med3_u32 v56, s8, s9, v56
  b60c: v_cmp_lt_u32_e32 vcc_lo, 7, v56
  b610: s_cbranch_vccz 51                                    ; -> L_b6e0
  b614: s_nop 0
  b618: v_mov_b32_e32 v57, s3
  b61c: v_min3_u32 v57, s8, s9, v57
  b624: v_cmp_lt_u32_e32 vcc_lo, 7, v57
  b628: s_cbranch_vccz 23                                    ; -> L_b688
  b62c: s_nop 0
  b630: v_and_b32_e32 v57, 7, v57
  b634: v_mov_b32_e32 v58, s48
  b638: s_add_i32 s3, s48, 2
  b63c: s_cmpk_lt_i32 s3, 0x101
  b640: s_cbranch_scc0 15                                    ; -> L_b680
  b644: s_nop 0
  b648: v_add_nc_u32_e32 v58, 1, v57
  b64c: v_readfirstlane_b32 s8, v57
  b650: s_lshl_b32 s10, s48, 2
  b654: v_mov_b32_e32 v57, s10
  b658: v_readfirstlane_b32 s9, v58
  b65c: v_readlane_b32 s8, v48, s8
  b664: v_mov_b32_e32 v58, s3
  b668: v_readlane_b32 s9, v48, s9
  b670: v_mov_b32_e32 v59, s8
  b674: v_mov_b32_e32 v60, s9
  b678: ds_write2_b32 v57, v59, v60 offset1:1
L_b680:
  b680: v_readfirstlane_b32 s48, v58
  b684: s_nop 0
L_b688:
  b688: v_and_b32_e32 v56, 7, v56
  b68c: v_mov_b32_e32 v57, s48
  b690: s_add_i32 s3, s48, 2
  b694: s_cmpk_lt_i32 s3, 0x101
  b698: s_cbranch_scc0 15                                    ; -> L_b6d8
  b69c: s_nop 0
  b6a0: v_add_nc_u32_e32 v57, 1, v56
  b6a4: v_readfirstlane_b32 s8, v56
  b6a8: s_lshl_b32 s10, s48, 2
  b6ac: v_mov_b32_e32 v56, s10
  b6b0: v_readfirstlane_b32 s9, v57
  b6b4: v_readlane_b32 s8, v48, s8
  b6bc: v_mov_b32_e32 v57, s3
  b6c0: v_readlane_b32 s9, v48, s9
  b6c8: v_mov_b32_e32 v58, s8
  b6cc: v_mov_b32_e32 v59, s9
  b6d0: ds_write2_b32 v56, v58, v59 offset1:1
L_b6d8:
  b6d8: v_readfirstlane_b32 s48, v57
  b6dc: s_nop 0
L_b6e0:
  b6e0: v_and_b32_e32 v55, 7, v55
  b6e4: v_mov_b32_e32 v56, s48
  b6e8: s_add_i32 s3, s48, 2
  b6ec: s_cmpk_lt_i32 s3, 0x101
  b6f0: s_cbranch_scc0 15                                    ; -> L_b730
  b6f4: s_nop 0
  b6f8: v_add_nc_u32_e32 v56, 1, v55
  b6fc: v_readfirstlane_b32 s8, v55
  b700: s_lshl_b32 s10, s48, 2
  b704: v_readfirstlane_b32 s9, v56
  b708: v_readlane_b32 s8, v48, s8
  b710: v_mov_b32_e32 v56, s3
  b714: v_readlane_b32 s9, v48, s9
  b71c: v_mov_b32_e32 v48, s10
  b720: v_mov_b32_e32 v55, s8
  b724: v_mov_b32_e32 v57, s9
  b728: ds_write2_b32 v48, v55, v57 offset1:1
L_b730:
  b730: v_readfirstlane_b32 s48, v56
  b734: s_nop 0
L_b738:
  b738: v_mov_b32_e32 v48, 0
  b73c: s_and_b32 vcc_lo, exec_lo, s1
  b740: v_writelane_b32 v48, 0, 12
  b748: v_writelane_b32 v48, 0, 13
  b750: v_writelane_b32 v48, 0, 14
  b758: s_cbranch_vccz 73                                    ; -> L_b880
  b75c: s_nop 0
  b760: s_waitcnt lgkmcnt(0)
  b764: s_and_b32 s1, s20, 0xe5000000                        ; 0xe5000000=f16(0,-1280)
  b76c: s_cmp_lg_u32 s1, 0
  b770: s_cselect_b32 s1, exec_lo, 0
  b774: s_and_b32 s3, s84, exec_lo
  b778: s_and_b32 s1, s1, exec_lo
  b77c: s_and_b32 s1, s1, s3
  b780: s_and_b32 s20, s1, s14
  b784: s_cmp_lg_u32 s20, 0
  b788: s_cbranch_scc0 0xfd                                  ; -> L_bb80
  b78c: s_nop 0
  b790: s_brev_b32 s3, -4
  b794: s_mov_b32 s2, s23
  b798: s_and_b32 s1, s22, s3
  b79c: s_load_dwordx4 s[8:11], s[12:13], 64
  b7a4: s_cmp_lg_u32 s3, s1
  b7a8: s_mov_b32 s3, 0
  b7ac: s_cselect_b32 s1, s1, -1
  b7b0: s_lshl_b64 s[30:31], s[2:3], 8
  b7b4: s_mov_b32 s33, s31
  b7b8: s_mov_b32 s35, s31
  b7bc: s_or_b32 s32, s30, 52
  b7c0: s_or_b32 s34, s30, 56
  b7c4: s_waitcnt vmcnt(0)
  b7c8: v_mov_b32_e32 v52, s33
  b7cc: v_mov_b32_e32 v54, s35
  b7d0: v_mov_b32_e32 v51, s32
  b7d4: v_mov_b32_e32 v53, s34
  b7d8: s_cmp_gt_i32 s22, -1
  b7dc: global_load_dword v51, v[51:52], off
  b7e4: global_load_dword v52, v[53:54], off
  b7ec: s_waitcnt vmcnt(1)
  b7f0: v_lshrrev_b32_e32 v51, 6, v51
  b7f4: s_waitcnt vmcnt(0)
  b7f8: v_lshrrev_b32_e32 v52, 2, v52
  b7fc: v_sub_nc_u32_e32 v51, v51, v52
  b800: s_cbranch_scc0 0xe3                                  ; -> L_bb90
  b804: s_nop 0
  b808: s_load_dwordx4 s[24:27], s[12:13], 80
  b810: s_load_dwordx4 s[12:15], s[12:13], 96
  b818: s_waitcnt lgkmcnt(0)
  b81c: v_mul_legacy_f32_e32 v52, s11, v28
  b820: v_fma_f32 v55, s11, v33, s8
  b828: v_mul_legacy_f32_e32 v53, s27, v29
  b82c: v_mul_legacy_f32_e32 v54, s14, v29
  b830: v_fmac_f32_e32 v52, s24, v29
  b834: v_fma_f32 v57, s27, v34, s9
  b83c: v_fma_f32 v58, s14, v34, s10
  b844: v_fmac_f32_e32 v53, s26, v28
  b848: v_fmac_f32_e32 v54, s13, v28
  b84c: v_fmac_f32_e32 v55, s24, v34
  b850: v_fmac_f32_e32 v57, s26, v33
  b854: v_fmac_f32_e32 v58, s13, v33
  b858: v_fmac_f32_e32 v52, s25, v30
  b85c: v_fmac_f32_e32 v53, s12, v30
  b860: v_fmac_f32_e32 v54, s15, v30
  b864: v_fmac_f32_e32 v55, s25, v35
  b868: v_fmac_f32_e32 v57, s12, v35
  b86c: v_rcp_f32_e32 v56, v52
  b870: v_fmac_f32_e32 v58, s15, v35
  b874: v_rcp_f32_e32 v59, v53
  b878: v_rcp_f32_e32 v60, v54
  b87c: s_branch 0xce                                        ; -> L_bbb8
L_b880:
  b880: s_waitcnt lgkmcnt(0)
  b884: s_max_i32 s1, s21, 0
  b888: s_and_b32 s8, s84, exec_lo
  b88c: s_waitcnt vmcnt(0)
  b890: v_cmp_eq_u32_e32 vcc_lo, s1, v51
  b894: s_and_b32 s14, s84, exec_lo
  b898: s_max_i32 s3, s20, 0
  b89c: s_and_b32 s30, s84, exec_lo
  b8a0: s_and_b32 s62, s84, exec_lo
  b8a4: s_and_b32 s8, vcc_lo, s8
  b8a8: v_cmp_eq_u32_e32 vcc_lo, s1, v52
  b8ac: s_bcnt1_i32_b32 s9, s8
  b8b0: v_writelane_b32 v48, s3, 6
  b8b8: s_bfe_u32 s9, s9, 0x180000
  b8c0: s_mul_i32 s11, s9, 32
  b8c4: s_and_b32 s9, s84, exec_lo
  b8c8: s_and_b32 s9, vcc_lo, s9
  b8cc: v_cmp_eq_u32_e32 vcc_lo, s1, v53
  b8d0: s_bcnt1_i32_b32 s10, s9
  b8d4: s_add_u32 s10, s10, s11
  b8d8: s_bfe_u32 s10, s10, 0x180000
  b8e0: s_mul_i32 s12, s10, 32
  b8e4: s_and_b32 s10, vcc_lo, s14
  b8e8: v_cmp_eq_u32_e32 vcc_lo, s1, v54
  b8ec: s_bcnt1_i32_b32 s11, s10
  b8f0: s_and_b32 s14, s84, exec_lo
  b8f4: s_add_u32 s11, s11, s12
  b8f8: s_bfe_u32 s11, s11, 0x180000
  b900: s_and_b32 s12, vcc_lo, s14
  b904: s_mul_i32 s13, s11, 32
  b908: s_bcnt1_i32_b32 s11, s12
  b90c: s_add_u32 s11, s11, s13
  b910: s_and_b32 s13, s84, exec_lo
  b914: v_lshl_or_b32 v55, s11, 3, 4
  b91c: s_max_i32 s11, s22, 0
  b920: v_cmp_eq_u32_e32 vcc_lo, s11, v51
  b924: s_and_b32 s13, vcc_lo, s13
  b928: v_cmp_eq_u32_e32 vcc_lo, s11, v52
  b92c: s_bcnt1_i32_b32 s14, s13
  b930: s_bfe_u32 s14, s14, 0x180000
  b938: s_mul_i32 s18, s14, 32
  b93c: s_and_b32 s14, s84, exec_lo
  b940: s_and_b32 s14, vcc_lo, s14
  b944: v_cmp_eq_u32_e32 vcc_lo, s11, v53
  b948: s_bcnt1_i32_b32 s15, s14
  b94c: s_add_u32 s15, s15, s18
  b950: s_bfe_u32 s15, s15, 0x180000
  b958: s_mul_i32 s19, s15, 32
  b95c: s_and_b32 s15, s84, exec_lo
  b960: s_and_b32 s15, vcc_lo, s15
  b964: v_cmp_eq_u32_e32 vcc_lo, s11, v54
  b968: s_bcnt1_i32_b32 s18, s15
  b96c: s_add_u32 s18, s18, s19
  b970: s_bfe_u32 s18, s18, 0x180000
  b978: s_mul_i32 s20, s18, 32
  b97c: s_and_b32 s18, s84, exec_lo
  b980: s_and_b32 s19, vcc_lo, s18
  b984: s_bcnt1_i32_b32 s18, s19
  b988: s_add_u32 s18, s18, s20
  b98c: s_and_b32 s20, s84, exec_lo
  b990: v_lshl_or_b32 v56, s18, 3, 2
  b998: s_max_i32 s18, s23, 0
  b99c: v_cmp_eq_u32_e32 vcc_lo, s18, v51
  b9a0: s_and_b32 s20, vcc_lo, s20
  b9a4: v_cmp_eq_u32_e32 vcc_lo, s18, v52
  b9a8: s_bcnt1_i32_b32 s21, s20
  b9ac: s_bfe_u32 s21, s21, 0x180000
  b9b4: s_mul_i32 s23, s21, 32
  b9b8: s_and_b32 s21, s84, exec_lo
  b9bc: s_and_b32 s21, vcc_lo, s21
  b9c0: v_cmp_eq_u32_e32 vcc_lo, s18, v53
  b9c4: s_bcnt1_i32_b32 s22, s21
  b9c8: s_add_u32 s22, s22, s23
  b9cc: s_bfe_u32 s22, s22, 0x180000
  b9d4: s_mul_i32 s24, s22, 32
  b9d8: s_and_b32 s22, s84, exec_lo
  b9dc: s_and_b32 s22, vcc_lo, s22
  b9e0: v_cmp_eq_u32_e32 vcc_lo, s18, v54
  b9e4: s_bcnt1_i32_b32 s23, s22
  b9e8: s_add_u32 s23, s23, s24
  b9ec: s_bfe_u32 s23, s23, 0x180000
  b9f4: s_mul_i32 s25, s23, 32
  b9f8: s_and_b32 s23, s84, exec_lo
  b9fc: s_and_b32 s24, vcc_lo, s23
  ba00: v_cmp_eq_u32_e32 vcc_lo, s3, v51
  ba04: s_bcnt1_i32_b32 s23, s24
  ba08: s_add_u32 s23, s23, s25
  ba0c: s_and_b32 s30, vcc_lo, s30
  ba10: v_cmp_eq_u32_e32 vcc_lo, s3, v52
  ba14: s_bcnt1_i32_b32 s26, s30
  ba18: s_lshl_b32 s27, s23, 3
  ba1c: s_bfe_u32 s26, s26, 0x180000
  ba24: v_max3_u32 v52, v55, v56, s27
  ba2c: s_and_b32 s32, vcc_lo, s62
  ba30: v_cmp_eq_u32_e32 vcc_lo, s3, v53
  ba34: s_mul_i32 s31, s26, 32
  ba38: s_bcnt1_i32_b32 s26, s32
  ba3c: s_and_b32 s62, s84, exec_lo
  ba40: s_add_u32 s26, s26, s31
  ba44: s_and_b32 s33, vcc_lo, s62
  ba48: s_bfe_u32 s26, s26, 0x180000
  ba50: v_cmp_eq_u32_e32 vcc_lo, s3, v54
  ba54: s_mul_i32 s31, s26, 32
  ba58: s_bcnt1_i32_b32 s26, s33
  ba5c: s_and_b32 s62, s84, exec_lo
  ba60: s_add_u32 s26, s26, s31
  ba64: s_and_b32 s34, vcc_lo, s62
  ba68: s_bfe_u32 s26, s26, 0x180000
  ba70: s_or_b32 s30, s32, s30
  ba74: s_mul_i32 s31, s26, 32
  ba78: s_bcnt1_i32_b32 s26, s34
  ba7c: v_min3_u32 v57, v55, v56, s27
  ba84: s_add_u32 s26, s26, s31
  ba88: v_lshl_or_b32 v51, s26, 3, 6
  ba90: v_readfirstlane_b32 s23, v57
  ba94: v_med3_u32 v57, v55, v56, s27
  ba9c: v_max_u32_e32 v53, v51, v52
  baa0: v_min_u32_e32 v51, v51, v52
  baa4: v_readfirstlane_b32 s25, v57
  baa8: v_readfirstlane_b32 s26, v53
  baac: v_readfirstlane_b32 s31, v51
  bab0: v_mov_b32_e32 v51, s34
  bab4: s_and_b32 s26, s26, 7
  bab8: v_or3_b32 v51, s30, s33, v51
  bac0: s_add_i32 s27, s26, 1
  bac4: v_readfirstlane_b32 s30, v51
  bac8: v_mov_b32_e32 v51, s12
  bacc: v_writelane_b32 v48, s30, 7
  bad4: v_writelane_b32 v48, s1, 4
  badc: s_or_b32 s1, s9, s8
  bae0: v_or3_b32 v51, s1, s10, v51
  bae8: v_readfirstlane_b32 s1, v51
  baec: v_mov_b32_e32 v51, s19
  baf0: v_writelane_b32 v48, s1, 5
  baf8: s_or_b32 s1, s14, s13
  bafc: v_or3_b32 v51, s1, s15, v51
  bb04: v_writelane_b32 v48, s11, 2
  bb0c: v_readfirstlane_b32 s1, v51
  bb10: v_mov_b32_e32 v51, s24
  bb14: v_writelane_b32 v48, s1, 3
  bb1c: s_or_b32 s1, s21, s20
  bb20: v_or3_b32 v51, s1, s22, v51
  bb28: v_writelane_b32 v48, s18, 0
  bb30: v_readfirstlane_b32 s1, v51
  bb34: v_writelane_b32 v48, s1, 1
  bb3c: v_writelane_b32 v48, s31, 12
  bb44: v_writelane_b32 v48, s25, 13
  bb4c: v_writelane_b32 v48, s23, 14
  bb54: v_readlane_b32 s49, v48, s26
  bb5c: v_readlane_b32 s14, v48, s27
  bb64: s_cmp_eq_u32 s14, 0
  bb68: s_cbranch_scc1 0x1fb                                 ; -> L_c358
  bb6c: s_nop 0
L_bb70:
  bb70: s_cmp_lt_i32 s49, 1
  bb74: s_cbranch_scc0 -410                                  ; -> L_b510
  bb78: s_branch 0x215                                       ; -> L_c3d0
  bb7c: s_nop 0
L_bb80:
  bb80: s_waitcnt vmcnt(0)
  bb84: v_mov_b32_e32 v51, s2
  bb88: s_branch 0x1ef                                       ; -> L_c348
  bb8c: s_nop 0
L_bb90:
  bb90: v_mov_b32_e32 v56, v47
  bb94: v_mov_b32_e32 v59, v43
  bb98: v_mov_b32_e32 v60, v7
  bb9c: v_mov_b32_e32 v52, v28
  bba0: v_mov_b32_e32 v53, v29
  bba4: v_mov_b32_e32 v54, v30
  bba8: s_waitcnt lgkmcnt(0)
  bbac: v_add_f32_e32 v58, s10, v35
  bbb0: v_add_f32_e32 v57, s9, v34
  bbb4: v_add_f32_e32 v55, s8, v33
L_bbb8:
  bbb8: s_lshr_b32 s2, s21, 24
  bbbc: v_mov_b32_e32 v68, 3
  bbc0: s_xor_b32 s3, s2, 1
  bbc4: v_bfi_b32 v63, 2, s2, s39
  bbcc: s_bfe_i32 s3, s3, 0x20000
  bbd4: s_and_b32 s8, s3, 1
  bbd8: v_mul_i32_i24_e64 v62, s3, s8
  bbe0: s_and_b32 s3, s2, 12
  bbe4: s_lshl_b32 s2, s21, 7
  bbe8: s_and_b32 s2, s2, 0x7fffff80
  bbf0: v_mul_i32_i24_e32 v62, 0, v62
  bbf4: s_cmp_gt_i32 s1, 0
  bbf8: v_and_b32_e32 v62, 3, v62
  bbfc: v_or_b32_e32 v62, s3, v62
  bc00: v_lshlrev_b32_e32 v62, 2, v62
  bc04: v_bfi_b32 v62, 60, v62, v63
  bc0c: v_and_b32_e32 v63, s20, v61
  bc10: v_bfi_b32 v61, 0xffffff80, s2, v62
  bc1c: v_cmp_ne_u32_e32 vcc_lo, 0, v63
  bc20: s_cselect_b32 s2, exec_lo, 0
  bc24: v_readfirstlane_b32 s39, v61
  bc28: s_and_b32 s3, vcc_lo, s2
  bc2c: s_movk_i32 s2, -128
  bc30: s_and_saveexec_b32 s3, s3
  bc34: s_cbranch_execz 0x1b8                                ; -> L_c318
  bc38: v_mov_b32_e32 v66, -1
  bc3c: v_lshl_add_u32 v62, v39, 2, s2
  bc44: v_mov_b32_e32 v63, s1
  bc48: v_mov_b32_e32 v64, s1
  bc4c: s_mov_b32 s20, exec_lo
  bc50: v_mov_b32_e32 v65, v66
  bc54: v_mov_b32_e32 v67, v66
  bc58: s_mov_b32 s21, exec_lo
  bc5c: s_branch 2                                           ; -> L_bc68
L_bc60:
  bc60: s_and_b32 exec_lo, s1, s21
  bc64: s_nop 0
L_bc68:
  bc68: s_mov_b32 s8, s23
  bc6c: s_brev_b32 s9, 1
  bc70: s_mov_b32 s10, -1
  bc74: s_mov_b32 s11, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  bc7c: v_and_b32_e32 v72, 6, v64
  bc80: image_bvh_intersect_ray v[68:71], [v64,v44,v55,v57,v58,v52,v53,v54,v56,v59,v60], s[8:11]
  bc94: v_add_nc_u32_e32 v40, 1, v40
  bc98: v_and_b32_e32 v73, 7, v64
  bc9c: s_mov_b32 s2, exec_lo
  bca0: v_cmp_eq_u32_e32 vcc_lo, 4, v72
  bca4: v_cmpx_ne_u32_e32 4, v72
  bca8: v_lshrrev_b32_e32 v49, 3, v64
  bcac: v_mov_b32_e32 v50, 0
  bcb0: v_lshlrev_b64 v[49:50], 6, v[49:50]
  bcb8: v_add_co_u32 v49, s1, v49, s30
  bcc0: v_add_co_ci_u32_e64 v50, s1, s31, v50, s1
  bcc8: v_or_b32_e32 v49, 48, v49
  bccc: global_load_dword v50, v[49:50], off
  bcd4: v_mov_b32_e32 v49, v64
  bcd8: s_mov_b32 exec_lo, s2
  bcdc: v_min3_u32 v72, v67, v65, v66
  bce4: s_mov_b32 s1, exec_lo
  bce8: v_cmpx_ne_u32_e32 -1, v72
  bcec: s_cbranch_execz 38                                   ; -> L_bd88
  bcf0: v_med3_u32 v74, v67, v65, v66
  bcf8: s_mov_b32 s2, exec_lo
  bcfc: v_cmpx_ne_u32_e32 -1, v74
  bd00: s_cbranch_execz 23                                   ; -> L_bd60
  bd04: s_nop 0
  bd08: v_max3_u32 v65, v67, v65, v66
  bd10: s_mov_b32 s8, exec_lo
  bd14: v_cmpx_ne_u32_e32 -1, v65
  bd18: v_add_nc_u32_e32 v62, 0x80, v62
  bd20: v_bfe_u32 v65, v65, 0, 29
  bd28: v_and_b32_e32 v66, 0x3fc, v62
  bd30: ds_write_b32 v66, v65 offset:1024
  bd38: s_mov_b32 exec_lo, s8
  bd3c: v_add_nc_u32_e32 v62, 0x80, v62
  bd44: v_bfe_u32 v65, v74, 0, 29
  bd4c: v_and_b32_e32 v66, 0x3fc, v62
  bd54: ds_write_b32 v66, v65 offset:1024
  bd5c: s_nop 0
L_bd60:
  bd60: s_mov_b32 exec_lo, s2
  bd64: v_add_nc_u32_e32 v62, 0x80, v62
  bd6c: v_bfe_u32 v65, v72, 0, 29
  bd74: v_and_b32_e32 v66, 0x3fc, v62
  bd7c: ds_write_b32 v66, v65 offset:1024
  bd84: s_nop 0
L_bd88:
  bd88: s_mov_b32 exec_lo, s1
  bd8c: s_and_saveexec_b32 s22, vcc_lo
  bd90: s_cbranch_execz 65                                   ; -> L_be98
  bd94: s_nop 0
  bd98: s_waitcnt vmcnt(0)
  bd9c: v_and_or_b32 v65, v69, 4, 1
  bda4: v_and_or_b32 v66, v70, 4, 2
  bdac: v_lshlrev_b32_e32 v67, 29, v71
  bdb0: v_lshlrev_b32_e32 v72, 29, v68
  bdb4: s_mov_b32 s2, exec_lo
  bdb8: v_lshl_or_b32 v69, v65, 29, v69
  bdc0: v_lshl_or_b32 v66, v66, 29, v70
  bdc8: v_or3_b32 v67, v71, v67, 0x60000000                  ; 0x60000000=f16(0,512)
  bdd4: v_and_or_b32 v70, v72, 0x80000000, v68               ; 0x80000000=-0f
  bde0: v_min3_u32 v71, v69, v66, v67
  bde8: v_med3_u32 v65, v69, v66, v67
  bdf0: v_max3_u32 v66, v69, v66, v67
  bdf8: v_min_u32_e32 v68, v70, v71
  bdfc: v_max_u32_e32 v67, v70, v71
  be00: v_cmpx_ne_u32_e32 v63, v64
  be04: s_cbranch_execz 28                                   ; -> L_be78
  be08: v_med3_u32 v70, v67, v65, v66
  be10: v_min3_u32 v69, v67, v65, v66
  be18: v_max3_u32 v66, v67, v65, v66
  be20: v_bfe_i32 v65, v68, 0, 29
  be28: v_bfe_i32 v72, v70, 0, 29
  be30: v_bfe_i32 v71, v69, 0, 29
  be38: v_cmp_eq_u32_e64 s1, v72, v63
  be40: v_cmp_eq_u32_e32 vcc_lo, v71, v63
  be44: v_cndmask_b32_e64 v67, -1, v66, s1
  be4c: v_cmp_eq_u32_e64 s1, v65, v63
  be54: v_cndmask_b32_e32 v63, v67, v70, vcc_lo
  be58: s_or_b32 vcc_lo, s1, vcc_lo
  be5c: v_cndmask_b32_e64 v65, -1, v70, s1
  be64: v_cndmask_b32_e32 v67, -1, v66, vcc_lo
  be68: v_mov_b32_e32 v66, -1
  be6c: v_cndmask_b32_e64 v68, v63, v69, s1
  be74: s_nop 0
L_be78:
  be78: s_mov_b32 exec_lo, s2
  be7c: v_bfe_i32 v69, v68, 0, 29
  be84: v_cmp_gt_i32_e32 vcc_lo, -1, v68
  be88: v_mov_b32_e32 v72, 3
  be8c: v_cndmask_b32_e32 v63, v64, v69, vcc_lo
  be90: v_mov_b32_e32 v64, v69
  be94: s_nop 0
L_be98:
  be98: s_andn2_b32 exec_lo, s22, exec_lo
  be9c: s_cbranch_execz 0xdc                                 ; -> L_c210
  bea0: v_mov_b32_e32 v65, -1
  bea4: v_mov_b32_e32 v72, 3
  bea8: s_mov_b32 s36, exec_lo
  beac: v_cmpx_ne_u32_e32 7, v73
  beb0: s_cbranch_execz 0xd1                                 ; -> L_c1f8
  beb4: s_nop 0
  beb8: v_cmp_eq_u32_e32 vcc_lo, 0, v73
  bebc: s_waitcnt vmcnt(0)
  bec0: v_lshrrev_b32_e32 v67, 7, v50
  bec4: v_rcp_f32_e32 v74, v69
  bec8: v_bfe_i32 v66, v61, 2, 2
  bed0: v_mov_b32_e32 v72, 3
  bed4: v_cndmask_b32_e64 v65, 0, 1, vcc_lo
  bedc: v_and_b32_e32 v65, v67, v65
  bee0: v_mul_i32_i24_sdwa v67, sext(v69), v66 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  bee8: v_mul_legacy_f32_e32 v66, v74, v68
  beec: v_cmp_ne_u32_e32 vcc_lo, 0, v65
  bef0: v_cmp_ge_f32_e64 s1, v66, v45
  bef8: v_cmp_lt_f32_e64 s2, v66, v44
  bf00: v_cndmask_b32_e64 v65, -1, 1, vcc_lo
  bf08: v_cmp_lt_i32_e32 vcc_lo, -1, v67
  bf0c: v_or_b32_e32 v65, v65, v64
  bf10: s_and_b32 s1, s1, vcc_lo
  bf14: s_and_b32 s1, s2, s1
  bf18: s_and_saveexec_b32 s1, s1
  bf1c: s_cbranch_execz 0xb6                                 ; -> L_c1f8
  bf20: v_cmp_lt_f32_e32 vcc_lo, 0, v74
  bf24: v_mov_b32_e32 v68, 0xfe
  bf2c: v_bfe_u32 v64, v61, 4, 2
  bf34: v_bfe_u32 v69, v61, 1, 1
  bf3c: v_mul_legacy_f32_e32 v67, v74, v71
  bf40: v_mov_b32_e32 v72, 0
  bf44: v_cndmask_b32_e32 v68, 0xff, v68, vcc_lo
  bf4c: v_and_or_b32 v73, v50, 1, v64
  bf54: v_mul_legacy_f32_e32 v64, v74, v70
  bf58: v_mov_b32_e32 v70, v49
  bf5c: s_movk_i32 s8, 0xff
  bf60: v_xor_b32_e32 v68, v69, v68
  bf64: v_mov_b32_e32 v69, s49
  bf68: s_mov_b32 s2, exec_lo
  bf6c: v_cmpx_ne_u32_e32 1, v73
  bf70: s_cbranch_execz 0x99                                 ; -> L_c1d8
  bf74: s_nop 0
  bf78: s_and_b32 s9, s16, 0xffffff00
  bf80: s_and_b32 s8, s17, s8
  bf84: s_add_u32 s13, s18, s9
  bf88: s_addc_u32 s12, s19, s8
  bf8c: s_or_b32 s9, s13, 52
  bf90: v_mov_b32_e32 v72, s12
  bf94: v_mov_b32_e32 v71, s9
  bf98: v_cmp_ne_u32_e32 vcc_lo, 0, v49
  bf9c: s_cmp_lg_u32 s49, 0
  bfa0: v_mov_b32_e32 v70, 0
  bfa4: s_cselect_b32 s8, exec_lo, 0
  bfa8: global_load_dword v69, v[71:72], off
  bfb0: s_and_b32 s8, s8, vcc_lo
  bfb4: s_waitcnt vmcnt(0)
  bfb8: v_and_b32_e32 v69, 0x3fff, v69
  bfc0: s_and_saveexec_b32 s8, s8
  bfc4: s_cbranch_execz 22                                   ; -> L_c020
  bfc8: s_or_b32 s9, s13, 60
  bfcc: v_mov_b32_e32 v71, s12
  bfd0: v_mov_b32_e32 v70, s9
  bfd4: v_lshrrev_b32_e32 v72, 3, v49
  bfd8: v_mov_b32_e32 v73, 0
  bfdc: global_load_dword v70, v[70:71], off
  bfe4: v_mov_b32_e32 v71, 0
  bfe8: v_lshlrev_b64 v[72:73], 6, v[72:73]
  bff0: s_waitcnt vmcnt(0)
  bff4: v_lshlrev_b64 v[70:71], 8, v[70:71]
  bffc: v_add_co_u32 v70, vcc_lo, v70, v72
  c004: v_add_co_ci_u32_e32 v71, vcc_lo, v71, v73, vcc_lo
  c008: v_or_b32_e32 v70, 48, v70
  c00c: global_load_dword v70, v[70:71], off
  c014: s_waitcnt vmcnt(0)
  c018: v_lshrrev_b32_e32 v70, 8, v70
  c01c: s_nop 0
L_c020:
  c020: s_mov_b32 exec_lo, s8
  c024: s_load_dwordx4 s[8:11], s[4:5], 0x100
  c02c: v_add_nc_u32_e32 v69, v70, v69
  c030: s_mov_b32 s37, exec_lo
  c034: s_waitcnt lgkmcnt(0)
  c038: buffer_load_dword v70, v69, s[8:11], 0 idxen offset:4
  c040: s_waitcnt vmcnt(0)
  c044: v_and_b32_e32 v70, 32, v70
  c048: v_cmpx_eq_u32_e32 0, v70
  c04c: s_cbranch_execz 12                                   ; -> L_c080
  c050: s_load_dwordx4 s[8:11], s[4:5], 0x100
  c058: s_waitcnt lgkmcnt(0)
  c05c: s_nop 0
  c060: buffer_load_dword v69, v69, s[8:11], 0 idxen
  c068: s_waitcnt vmcnt(0)
  c06c: v_and_b32_e32 v69, 7, v69
  c070: v_cmp_eq_u32_e32 vcc_lo, 3, v69
  c074: v_cndmask_b32_e64 v69, 0, -1, vcc_lo
  c07c: s_nop 0
L_c080:
  c080: s_andn2_b32 exec_lo, s37, exec_lo
  c084: s_cbranch_execz 72                                   ; -> L_c1a8
  c088: s_load_dwordx4 s[8:11], s[4:5], 0x100
  c090: v_mov_b32_e32 v70, s12
  c094: v_fma_f32 v73, v66, v30, v35
  c09c: v_fma_f32 v72, v66, v29, v34
  c0a4: s_mov_b32 s25, 0xc00000
  c0ac: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  c0b4: s_mov_b32 s27, 0
  c0b8: s_waitcnt lgkmcnt(0)
  c0bc: buffer_load_dword v71, v69, s[8:11], 0 idxen offset:84
  c0c4: v_nop
  c0c8: s_or_b32 s8, s13, 48
  c0cc: v_mov_b32_e32 v69, s8
  c0d0: global_load_dword v69, v[69:70], off
  c0d8: s_waitcnt vmcnt(0)
  c0dc: v_and_b32_e32 v70, 0x3ff, v69
  c0e4: v_bfe_u32 v69, v69, 10, 13
  c0ec: v_readfirstlane_b32 s12, v69
  c0f0: v_fma_f32 v69, v66, v28, v33
  c0f8: s_mulk_i32 s12, 68
  c0fc: s_add_i32 s13, s12, 48
  c100: s_load_dwordx4 s[8:11], s[4:5], 32
  c108: s_add_i32 s12, s12, 60
  c10c: s_waitcnt lgkmcnt(0)
  c110: s_buffer_load_dword s24, s[8:11], s13
  c118: s_buffer_load_dword s8, s[8:11], s12
  c120: s_waitcnt lgkmcnt(0)
  c124: s_lshr_b32 s8, s8, 16
  c128: v_add_nc_u32_e32 v70, s8, v70
  c12c: v_readfirstlane_b32 s8, v70
  c130: s_lshl_b32 s12, s8, 5
  c134: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  c13c: s_waitcnt lgkmcnt(0)
  c140: s_buffer_load_dwordx8 s[8:15], s[8:11], s12
  c148: s_waitcnt lgkmcnt(0)
  c14c: v_fma_f32 v70, s10, v73, s11
  c154: v_fma_f32 v73, s14, v73, s15
  c15c: v_fmac_f32_e32 v70, s9, v72
  c160: v_fmac_f32_e32 v73, s13, v72
  c164: v_fmac_f32_e32 v70, s8, v69
  c168: s_lshl_b32 s8, s24, 5
  c16c: v_fmac_f32_e32 v73, s12, v69
  c170: s_load_dwordx8 s[8:15], s[6:7], s8
  c178: s_movk_i32 s24, 0x92
  c17c: s_waitcnt lgkmcnt(0)
  c180: image_sample_lz v69, [v70,v73], s[8:15], s[24:27] dmask:0x3 dim:SQ_RSRC_IMG_2D d16
  c18c: s_waitcnt vmcnt(0)
  c190: v_cvt_f32_f16_sdwa v69, v69 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  c198: v_cmp_ge_f32_e32 vcc_lo, v69, v71
  c19c: v_cndmask_b32_e64 v69, 0, -1, vcc_lo
  c1a4: s_nop 0
L_c1a8:
  c1a8: s_mov_b32 exec_lo, s37
  c1ac: v_cmp_eq_u32_e32 vcc_lo, -1, v69
  c1b0: v_cndmask_b32_e32 v67, v37, v67, vcc_lo
  c1b4: v_cndmask_b32_e32 v64, v36, v64, vcc_lo
  c1b8: v_cndmask_b32_e64 v72, 3, 0, vcc_lo
  c1c0: v_cndmask_b32_e64 v69, v42, s49, vcc_lo
  c1c8: v_cndmask_b32_e32 v70, v41, v49, vcc_lo
  c1cc: v_cndmask_b32_e32 v68, v46, v68, vcc_lo
  c1d0: v_cndmask_b32_e32 v66, v44, v66, vcc_lo
  c1d4: s_nop 0
L_c1d8:
  c1d8: s_mov_b32 exec_lo, s2
  c1dc: v_mov_b32_e32 v37, v67
  c1e0: v_mov_b32_e32 v36, v64
  c1e4: v_mov_b32_e32 v42, v69
  c1e8: v_mov_b32_e32 v41, v70
  c1ec: v_mov_b32_e32 v46, v68
  c1f0: v_mov_b32_e32 v44, v66
  c1f4: s_nop 0
L_c1f8:
  c1f8: s_mov_b32 exec_lo, s36
  c1fc: v_mov_b32_e32 v64, v65
  c200: v_mov_b32_e32 v67, -1
  c204: v_mov_b32_e32 v66, -1
  c208: v_mov_b32_e32 v65, -1
  c20c: s_nop 0
L_c210:
  c210: s_mov_b32 exec_lo, s22
  c214: v_cmp_gt_i32_e32 vcc_lo, 1, v64
  c218: v_cmp_lt_i32_e64 s1, -1, v62
  c220: s_and_b32 s1, vcc_lo, s1
  c224: s_and_saveexec_b32 s1, s1
  c228: s_cbranch_execz 47                                   ; -> L_c2e8
  c22c: s_nop 0
  c230: v_and_b32_e32 v64, 0x3fc, v62
  c238: s_waitcnt vmcnt(0)
  c23c: v_mov_b32_e32 v68, -1
  c240: s_mov_b32 s2, exec_lo
  c244: ds_wrxchg_rtn_b32 v64, v64, v68 offset:1024
  c24c: s_waitcnt lgkmcnt(0)
  c250: v_cmpx_lt_i32_e32 0, v64
  c254: s_nop 0
  c258: v_bfe_i32 v68, v64, 2, 1
  c260: v_add_nc_u32_e32 v62, 0xffffff80, v62
  c268: v_bfi_b32 v63, v68, v64, v63
  c270: s_andn2_b32 exec_lo, s2, exec_lo
  c274: s_cbranch_execz 28                                   ; -> L_c2e8
  c278: s_mov_b32 s8, exec_lo
  c27c: v_cmpx_eq_u32_e32 0, v51
  c280: s_cbranch_execz 15                                   ; -> L_c2c0
  c284: s_nop 0
  c288: v_mov_b32_e32 v69, s33
  c28c: v_mov_b32_e32 v71, s35
  c290: v_mov_b32_e32 v68, s32
  c294: v_mov_b32_e32 v70, s34
  c298: global_load_dword v51, v[68:69], off
  c2a0: global_load_dword v64, v[70:71], off
  c2a8: s_waitcnt vmcnt(1)
  c2ac: v_lshrrev_b32_e32 v51, 6, v51
  c2b0: s_waitcnt vmcnt(0)
  c2b4: v_lshrrev_b32_e32 v64, 2, v64
  c2b8: v_sub_nc_u32_e32 v51, v51, v64
  c2bc: s_nop 0
L_c2c0:
  c2c0: s_mov_b32 exec_lo, s8
  c2c4: v_lshrrev_b32_e32 v64, 3, v63
  c2c8: v_sub_nc_u32_e32 v64, v64, v51
  c2cc: v_lshlrev_b32_e32 v64, 2, v64
  c2d0: v_add_co_u32 v68, s8, v64, s30
  c2d8: v_add_co_ci_u32_e64 v69, s8, 0, s31, s8
  c2e0: global_load_dword v64, v[68:69], off
L_c2e8:
  c2e8: s_mov_b32 exec_lo, s1
  c2ec: v_cmp_gt_u32_e32 vcc_lo, 0xffff, v40
  c2f4: s_waitcnt vmcnt(0)
  c2f8: v_cndmask_b32_e32 v68, 0, v72, vcc_lo
  c2fc: v_cmp_gt_i32_e32 vcc_lo, 1, v64
  c300: v_cmp_ne_u32_e64 s1, 3, v68
  c308: s_or_b32 s1, vcc_lo, s1
  c30c: s_and_saveexec_b32 s1, s1
  c310: s_andn2_b32 s21, s21, exec_lo
  c314: s_cbranch_scc1 -430                                  ; -> L_bc60
L_c318:
  c318: s_mov_b32 exec_lo, s3
  c31c: v_mov_b32_e32 v51, s28
  c320: s_and_b32 s1, s84, exec_lo
  c324: v_cmp_eq_u32_e32 vcc_lo, 0, v68
  c328: s_ff1_i32_b32 s1, s1
  c32c: s_and_b32 s2, s84, exec_lo
  c330: v_readlane_b32 s1, v51, s1
  c338: s_and_b32 s2, vcc_lo, s2
  c33c: v_mov_b32_e32 v51, s1
  c340: s_not_b32 s1, s2
  c344: s_and_b32 s38, s38, s1
L_c348:
  c348: v_readfirstlane_b32 s2, v51
  c34c: s_mov_b32 s14, 0
  c350: s_cmp_eq_u32 s14, 0
  c354: s_cbranch_scc0 -506                                  ; -> L_bb70
L_c358:
  c358: v_mov_b32_e32 v51, s48
  c35c: s_nop 0
L_c360:
  c360: v_cmp_gt_i32_e32 vcc_lo, 1, v51
  c364: s_cbranch_vccnz 14                                   ; -> L_c3a0
  c368: v_add_nc_u32_e32 v51, -2, v51
  c36c: v_lshlrev_b32_e32 v52, 2, v51
  c370: ds_read2_b32 v[53:54], v52 offset1:1
  c378: s_waitcnt lgkmcnt(0)
  c37c: v_and_b32_e32 v52, s38, v54
  c380: v_cmp_ne_u32_e32 vcc_lo, 0, v52
  c384: s_cbranch_vccz -10                                   ; -> L_c360
  c388: v_readfirstlane_b32 s49, v53
  c38c: v_readfirstlane_b32 s48, v51
  c390: v_readfirstlane_b32 s14, v52
  c394: s_cmp_lt_i32 s49, 1
  c398: s_cbranch_scc0 -931                                  ; -> L_b510
  c39c: s_branch 12                                          ; -> L_c3d0
L_c3a0:
  c3a0: v_readfirstlane_b32 s48, v51
  c3a4: s_mov_b32 s49, -1
  c3a8: s_mov_b32 s14, 0
  c3ac: s_cmp_lt_i32 s49, 1
  c3b0: s_cbranch_scc0 -937                                  ; -> L_b510
  c3b4: s_branch 6                                           ; -> L_c3d0
L_c3b8:
  c3b8: v_mov_b32_e32 v36, v37
  c3bc: v_mov_b32_e32 v40, v37
  c3c0: v_mov_b32_e32 v42, v37
  c3c4: v_mov_b32_e32 v41, v37
  c3c8: v_mov_b32_e32 v46, v37
  c3cc: s_nop 0
L_c3d0:
  c3d0: v_mov_b32_e32 v7, 0xc47a0000                         ; 0xc47a0000=-1000f
  c3d8: v_mov_b32_e32 v43, 0
  c3dc: s_mov_b32 s21, exec_lo
  c3e0: v_cmpx_ne_u32_e32 0, v41
  c3e4: s_cbranch_execz 0x41d                                ; -> L_d45c
  c3e8: v_lshrrev_b32_e32 v47, 3, v42
  c3ec: v_mov_b32_e32 v48, 0
  c3f0: s_and_b32 s20, s16, 0xffffff00
  c3f8: s_and_b32 s3, s17, 0xff
  c400: v_cmp_ne_u32_e64 s1, 0, v41
  c408: v_mov_b32_e32 v43, 0
  c40c: v_lshlrev_b64 v[47:48], 6, v[47:48]
  c414: v_add_co_u32 v47, vcc_lo, v47, s20
  c41c: v_add_co_ci_u32_e32 v49, vcc_lo, s3, v48, vcc_lo
  c420: v_cmp_ne_u32_e32 vcc_lo, 0, v42
  c424: v_or_b32_e32 v48, 52, v47
  c428: s_and_b32 s1, vcc_lo, s1
  c42c: global_load_dword v7, v[48:49], off
  c434: s_waitcnt vmcnt(0)
  c438: v_and_b32_e32 v7, 0x3fff, v7
  c440: s_and_saveexec_b32 s1, s1
  c444: s_cbranch_execz 19                                   ; -> L_c494
  c448: v_or_b32_e32 v48, 60, v47
  c44c: v_mov_b32_e32 v50, 0
  c450: global_load_dword v47, v[48:49], off
  c458: v_mov_b32_e32 v48, 0
  c45c: v_lshrrev_b32_e32 v49, 3, v41
  c460: v_lshlrev_b64 v[49:50], 6, v[49:50]
  c468: s_waitcnt vmcnt(0)
  c46c: v_lshlrev_b64 v[47:48], 8, v[47:48]
  c474: v_add_co_u32 v43, vcc_lo, v47, v49
  c47c: v_add_co_ci_u32_e32 v48, vcc_lo, v48, v50, vcc_lo
  c480: v_or_b32_e32 v47, 48, v43
  c484: global_load_dword v43, v[47:48], off
  c48c: s_waitcnt vmcnt(0)
  c490: v_lshrrev_b32_e32 v43, 8, v43
L_c494:
  c494: s_mov_b32 exec_lo, s1
  c498: v_cmp_ne_u32_e32 vcc_lo, 0xfe, v46
  c4a0: v_cmp_gt_f32_e64 s1, 0x3ecccccd, v44                 ; 0x3ecccccd=0.4f
  c4ac: v_add_nc_u32_e32 v43, v43, v7
  c4b0: v_mov_b32_e32 v46, v44
  c4b4: s_and_b32 s1, vcc_lo, s1
  c4b8: s_and_saveexec_b32 s36, s1
  c4bc: s_cbranch_execz 0x3e4                                ; -> L_d450
  c4c0: s_load_dwordx4 s[8:11], s[4:5], 0x100
  c4c8: v_mov_b32_e32 v46, v44
  c4cc: s_mov_b32 s37, exec_lo
  c4d0: s_waitcnt lgkmcnt(0)
  c4d4: buffer_load_dword v7, v43, s[8:11], 0 idxen
  c4dc: s_waitcnt vmcnt(0)
  c4e0: v_lshrrev_b32_e32 v7, 13, v7
  c4e4: v_and_b32_e32 v7, 1, v7
  c4e8: v_cmpx_eq_u32_e32 1, v7
  c4ec: s_cbranch_execz 0x3d8                                ; -> L_d450
  c4f0: v_mov_b32_e32 v7, s28
  c4f4: s_and_b32 s1, s84, exec_lo
  c4f8: s_mov_b32 s13, 0
  c4fc: s_ff1_i32_b32 s1, s1
  c500: v_mov_b32_e32 v40, 0
  c504: v_readlane_b32 s12, v7, s1
  c50c: v_add_f32_e32 v47, 0x3a83126f, v44                   ; 0x3a83126f=0.001f
  c514: v_mov_b32_e32 v46, 0x45800000                        ; 0x45800000=4096f
  c51c: v_mov_b32_e32 v48, v40
  c520: s_lshl_b64 s[8:9], s[12:13], 8
  c524: v_fma_f32 v7, v47, v30, v35
  c52c: s_or_b32 s8, s8, 48
  c530: v_fma_f32 v44, v47, v29, v34
  c538: s_load_dword s53, s[8:9], null
  c540: v_writelane_b32 v48, 0, 12
  c548: v_fma_f32 v47, v47, v28, v33
  c550: v_writelane_b32 v48, 0, 13
  c558: v_writelane_b32 v48, 0, 14
  c560: s_waitcnt lgkmcnt(0)
  c564: s_cmp_gt_i32 s53, 0
  c568: s_cselect_b32 s1, exec_lo, 0
  c56c: s_and_b32 s2, s84, exec_lo
  c570: s_and_b32 s1, s1, exec_lo
  c574: s_and_b32 s50, s1, s2
  c578: s_cmp_lg_u32 s50, 0
  c57c: s_cbranch_scc0 0x3af                                 ; -> L_d43c
  c580: v_mov_b32_e32 v40, 0
  c584: v_bfi_b32 v41, 0xffffff80, 0, 0
  c590: v_rcp_f32_e32 v49, v30
  c594: v_mov_b32_e32 v46, 0x45800000                        ; 0x45800000=4096f
  c59c: s_mov_b32 s52, 0
  c5a0: v_mov_b32_e32 v42, v40
  c5a4: v_readfirstlane_b32 s63, v41
  c5a8: v_rcp_f32_e32 v50, v29
  c5ac: v_mov_b32_e32 v41, v40
  c5b0: v_mov_b32_e32 v53, v40
  c5b4: s_mov_b32 s14, s50
  c5b8: v_rcp_f32_e32 v51, v28
  c5bc: s_nop 0
L_c5c0:
  c5c0: v_lshlrev_b32_e64 v64, v39, 1
  c5c8: v_mov_b32_e32 v54, -1
  c5cc: s_and_b32 s1, s53, 7
  c5d0: v_add_nc_u32_e32 v40, 1, v40
  c5d4: s_cmp_lg_u32 s1, 6
  c5d8: v_and_b32_e32 v55, s14, v64
  c5dc: v_mov_b32_e32 v56, v54
  c5e0: v_mov_b32_e32 v57, v54
  c5e4: s_cselect_b32 s2, exec_lo, 0
  c5e8: v_cmp_ne_u32_e32 vcc_lo, 0, v55
  c5ec: v_mov_b32_e32 v55, v54
  c5f0: s_and_b32 s2, s2, vcc_lo
  c5f4: s_and_saveexec_b32 s2, s2
  c5f8: s_cbranch_execz 13                                   ; -> L_c630
  c5fc: s_nop 0
  c600: v_mov_b32_e32 v54, s53
  c604: s_mov_b32 s8, s12
  c608: s_brev_b32 s9, 1
  c60c: s_mov_b32 s10, -1
  c610: s_mov_b32 s11, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  c618: image_bvh_intersect_ray v[54:57], [v54,v46,v47,v44,v7,v28,v29,v30,v51,v50,v49], s[8:11]
  c62c: s_nop 0
L_c630:
  c630: s_mov_b32 exec_lo, s2
  c634: s_mov_b32 s13, 0
  c638: v_nop
  c63c: s_mov_b32 s9, 0
  c640: s_lshr_b32 s8, s53, 3
  c644: v_readlane_b32 s2, v48, 14
  c64c: s_lshl_b64 s[22:23], s[8:9], 6
  c650: s_lshl_b64 s[8:9], s[12:13], 8
  c654: v_readlane_b32 s10, v48, 12
  c65c: s_add_u32 s34, s22, s8
  c660: s_addc_u32 s35, s23, s9
  c664: s_or_b32 s8, s34, 48
  c668: v_mov_b32_e32 v58, s2
  c66c: v_readlane_b32 s11, v48, 13
  c674: v_mov_b32_e32 v59, s8
  c678: s_cmp_eq_u32 s1, 6
  c67c: s_mov_b32 s25, s35
  c680: s_cselect_b32 s1, exec_lo, 0
  c684: v_max3_u32 v58, s10, s11, v58
  c68c: v_cndmask_b32_e64 v59, s34, v59, s1
  c694: v_cmp_lt_u32_e32 vcc_lo, 7, v58
  c698: v_readfirstlane_b32 s24, v59
  c69c: s_cbranch_vccz 78                                    ; -> L_c7d8
  c6a0: v_mov_b32_e32 v59, s2
  c6a4: v_med3_u32 v59, s10, s11, v59
  c6ac: v_cmp_lt_u32_e32 vcc_lo, 7, v59
  c6b0: s_cbranch_vccz 51                                    ; -> L_c780
  c6b4: s_nop 0
  c6b8: v_mov_b32_e32 v60, s2
  c6bc: v_min3_u32 v60, s10, s11, v60
  c6c4: v_cmp_lt_u32_e32 vcc_lo, 7, v60
  c6c8: s_cbranch_vccz 23                                    ; -> L_c728
  c6cc: s_nop 0
  c6d0: v_and_b32_e32 v60, 7, v60
  c6d4: v_mov_b32_e32 v61, s52
  c6d8: s_add_i32 s2, s52, 2
  c6dc: s_cmpk_lt_i32 s2, 0x101
  c6e0: s_cbranch_scc0 15                                    ; -> L_c720
  c6e4: s_nop 0
  c6e8: v_add_nc_u32_e32 v61, 1, v60
  c6ec: v_readfirstlane_b32 s8, v60
  c6f0: s_lshl_b32 s10, s52, 2
  c6f4: v_mov_b32_e32 v60, s10
  c6f8: v_readfirstlane_b32 s9, v61
  c6fc: v_readlane_b32 s8, v48, s8
  c704: v_mov_b32_e32 v61, s2
  c708: v_readlane_b32 s9, v48, s9
  c710: v_mov_b32_e32 v62, s8
  c714: v_mov_b32_e32 v63, s9
  c718: ds_write2_b32 v60, v62, v63 offset1:1
L_c720:
  c720: v_readfirstlane_b32 s52, v61
  c724: s_nop 0
L_c728:
  c728: v_and_b32_e32 v59, 7, v59
  c72c: v_mov_b32_e32 v60, s52
  c730: s_add_i32 s2, s52, 2
  c734: s_cmpk_lt_i32 s2, 0x101
  c738: s_cbranch_scc0 15                                    ; -> L_c778
  c73c: s_nop 0
  c740: v_add_nc_u32_e32 v60, 1, v59
  c744: v_readfirstlane_b32 s8, v59
  c748: s_lshl_b32 s10, s52, 2
  c74c: v_mov_b32_e32 v59, s10
  c750: v_readfirstlane_b32 s9, v60
  c754: v_readlane_b32 s8, v48, s8
  c75c: v_mov_b32_e32 v60, s2
  c760: v_readlane_b32 s9, v48, s9
  c768: v_mov_b32_e32 v61, s8
  c76c: v_mov_b32_e32 v62, s9
  c770: ds_write2_b32 v59, v61, v62 offset1:1
L_c778:
  c778: v_readfirstlane_b32 s52, v60
  c77c: s_nop 0
L_c780:
  c780: v_and_b32_e32 v58, 7, v58
  c784: v_mov_b32_e32 v59, s52
  c788: s_add_i32 s2, s52, 2
  c78c: s_cmpk_lt_i32 s2, 0x101
  c790: s_cbranch_scc0 15                                    ; -> L_c7d0
  c794: s_nop 0
  c798: v_add_nc_u32_e32 v59, 1, v58
  c79c: v_readfirstlane_b32 s8, v58
  c7a0: s_lshl_b32 s10, s52, 2
  c7a4: v_readfirstlane_b32 s9, v59
  c7a8: v_readlane_b32 s8, v48, s8
  c7b0: v_mov_b32_e32 v59, s2
  c7b4: v_readlane_b32 s9, v48, s9
  c7bc: v_mov_b32_e32 v48, s10
  c7c0: v_mov_b32_e32 v58, s8
  c7c4: v_mov_b32_e32 v60, s9
  c7c8: ds_write2_b32 v48, v58, v60 offset1:1
L_c7d0:
  c7d0: v_readfirstlane_b32 s52, v59
  c7d4: s_nop 0
L_c7d8:
  c7d8: v_mov_b32_e32 v48, 0
  c7dc: s_and_b32 vcc_lo, exec_lo, s1
  c7e0: v_writelane_b32 v48, 0, 12
  c7e8: v_writelane_b32 v48, 0, 13
  c7f0: v_writelane_b32 v48, 0, 14
  c7f8: s_cbranch_vccz 77                                    ; -> L_c930
  c7fc: s_nop 0
  c800: s_load_dwordx4 s[8:11], s[24:25], null
  c808: s_waitcnt lgkmcnt(0)
  c80c: s_and_b32 s1, s8, 0xe5000000                         ; 0xe5000000=f16(0,-1280)
  c814: s_cmp_lg_u32 s1, 0
  c818: s_cselect_b32 s1, exec_lo, 0
  c81c: s_and_b32 s2, s84, exec_lo
  c820: s_and_b32 s1, s1, exec_lo
  c824: s_and_b32 s1, s1, s2
  c828: s_and_b32 s2, s1, s14
  c82c: s_cmp_lg_u32 s2, 0
  c830: s_cbranch_scc0 0xfd                                  ; -> L_cc28
  c834: s_nop 0
  c838: s_load_dwordx4 s[12:15], s[24:25], null
  c840: s_brev_b32 s8, -4
  c844: s_mov_b32 s9, 0
  c848: s_waitcnt lgkmcnt(0)
  c84c: s_and_b32 s1, s14, s8
  c850: s_cmp_lg_u32 s8, s1
  c854: s_mov_b32 s8, s15
  c858: s_cselect_b32 s1, s1, -1
  c85c: s_lshl_b64 s[26:27], s[8:9], 8
  c860: s_load_dwordx4 s[8:11], s[34:35], 64
  c868: s_mov_b32 s31, s27
  c86c: s_mov_b32 s33, s27
  c870: s_or_b32 s30, s26, 52
  c874: s_or_b32 s32, s26, 56
  c878: s_waitcnt vmcnt(0)
  c87c: v_mov_b32_e32 v55, s31
  c880: v_mov_b32_e32 v57, s33
  c884: v_mov_b32_e32 v54, s30
  c888: v_mov_b32_e32 v56, s32
  c88c: s_cmp_gt_i32 s14, -1
  c890: global_load_dword v54, v[54:55], off
  c898: global_load_dword v55, v[56:57], off
  c8a0: s_waitcnt vmcnt(1)
  c8a4: v_lshrrev_b32_e32 v54, 6, v54
  c8a8: s_waitcnt vmcnt(0)
  c8ac: v_lshrrev_b32_e32 v55, 2, v55
  c8b0: v_sub_nc_u32_e32 v54, v54, v55
  c8b4: s_cbranch_scc0 0xe0                                  ; -> L_cc38
  c8b8: s_load_dwordx4 s[16:19], s[34:35], 80
  c8c0: s_load_dwordx4 s[12:15], s[34:35], 96
  c8c8: s_waitcnt lgkmcnt(0)
  c8cc: v_mul_legacy_f32_e32 v55, s11, v28
  c8d0: v_fma_f32 v58, s11, v47, s8
  c8d8: v_mul_legacy_f32_e32 v56, s19, v29
  c8dc: v_mul_legacy_f32_e32 v57, s14, v29
  c8e0: v_fmac_f32_e32 v55, s16, v29
  c8e4: v_fma_f32 v60, s19, v44, s9
  c8ec: v_fma_f32 v61, s14, v44, s10
  c8f4: v_fmac_f32_e32 v56, s18, v28
  c8f8: v_fmac_f32_e32 v57, s13, v28
  c8fc: v_fmac_f32_e32 v58, s16, v44
  c900: v_fmac_f32_e32 v60, s18, v47
  c904: v_fmac_f32_e32 v61, s13, v47
  c908: v_fmac_f32_e32 v55, s17, v30
  c90c: v_fmac_f32_e32 v56, s12, v30
  c910: v_fmac_f32_e32 v57, s15, v30
  c914: v_fmac_f32_e32 v58, s17, v7
  c918: v_fmac_f32_e32 v60, s12, v7
  c91c: v_rcp_f32_e32 v59, v55
  c920: v_fmac_f32_e32 v61, s15, v7
  c924: v_rcp_f32_e32 v62, v56
  c928: v_rcp_f32_e32 v63, v57
  c92c: s_branch 0xcc                                        ; -> L_cc60
L_c930:
  c930: s_load_dwordx4 s[8:11], s[24:25], null
  c938: s_and_b32 s2, s84, exec_lo
  c93c: s_and_b32 s31, s84, exec_lo
  c940: s_waitcnt lgkmcnt(0)
  c944: s_max_i32 s1, s8, 0
  c948: s_max_i32 s9, s9, 0
  c94c: s_waitcnt vmcnt(0)
  c950: v_cmp_eq_u32_e32 vcc_lo, s1, v54
  c954: s_max_i32 s10, s10, 0
  c958: s_max_i32 s11, s11, 0
  c95c: v_writelane_b32 v48, s1, 6
  c964: s_and_b32 s2, vcc_lo, s2
  c968: v_cmp_eq_u32_e32 vcc_lo, s1, v55
  c96c: s_bcnt1_i32_b32 s8, s2
  c970: s_bfe_u32 s8, s8, 0x180000
  c978: s_mul_i32 s14, s8, 32
  c97c: s_and_b32 s8, s84, exec_lo
  c980: s_and_b32 s8, vcc_lo, s8
  c984: v_cmp_eq_u32_e32 vcc_lo, s1, v56
  c988: s_bcnt1_i32_b32 s13, s8
  c98c: s_or_b32 s2, s8, s2
  c990: s_add_u32 s13, s13, s14
  c994: s_bfe_u32 s13, s13, 0x180000
  c99c: s_mul_i32 s15, s13, 32
  c9a0: s_and_b32 s13, s84, exec_lo
  c9a4: s_and_b32 s13, vcc_lo, s13
  c9a8: v_cmp_eq_u32_e32 vcc_lo, s1, v57
  c9ac: s_bcnt1_i32_b32 s14, s13
  c9b0: s_add_u32 s14, s14, s15
  c9b4: s_bfe_u32 s14, s14, 0x180000
  c9bc: s_mul_i32 s16, s14, 32
  c9c0: s_and_b32 s14, s84, exec_lo
  c9c4: s_and_b32 s14, vcc_lo, s14
  c9c8: v_cmp_eq_u32_e32 vcc_lo, s9, v54
  c9cc: s_bcnt1_i32_b32 s15, s14
  c9d0: s_add_u32 s15, s15, s16
  c9d4: v_lshl_or_b32 v58, s15, 3, 6
  c9dc: s_and_b32 s15, s84, exec_lo
  c9e0: s_and_b32 s15, vcc_lo, s15
  c9e4: v_cmp_eq_u32_e32 vcc_lo, s9, v55
  c9e8: s_bcnt1_i32_b32 s16, s15
  c9ec: s_bfe_u32 s16, s16, 0x180000
  c9f4: s_mul_i32 s18, s16, 32
  c9f8: s_and_b32 s16, s84, exec_lo
  c9fc: s_and_b32 s16, vcc_lo, s16
  ca00: v_cmp_eq_u32_e32 vcc_lo, s9, v56
  ca04: s_bcnt1_i32_b32 s17, s16
  ca08: s_or_b32 s1, s16, s15
  ca0c: s_add_u32 s17, s17, s18
  ca10: s_bfe_u32 s17, s17, 0x180000
  ca18: s_mul_i32 s19, s17, 32
  ca1c: s_and_b32 s17, s84, exec_lo
  ca20: s_and_b32 s62, vcc_lo, s17
  ca24: v_cmp_eq_u32_e32 vcc_lo, s9, v57
  ca28: s_bcnt1_i32_b32 s18, s62
  ca2c: s_add_u32 s18, s18, s19
  ca30: s_bfe_u32 s18, s18, 0x180000
  ca38: s_mul_i32 s22, s18, 32
  ca3c: s_and_b32 s18, s84, exec_lo
  ca40: s_and_b32 s18, vcc_lo, s18
  ca44: v_cmp_eq_u32_e32 vcc_lo, s10, v54
  ca48: s_bcnt1_i32_b32 s19, s18
  ca4c: s_add_u32 s19, s19, s22
  ca50: v_lshl_or_b32 v59, s19, 3, 4
  ca58: s_and_b32 s19, s84, exec_lo
  ca5c: s_and_b32 s19, vcc_lo, s19
  ca60: v_cmp_eq_u32_e32 vcc_lo, s10, v55
  ca64: s_bcnt1_i32_b32 s22, s19
  ca68: s_bfe_u32 s22, s22, 0x180000
  ca70: s_mul_i32 s24, s22, 32
  ca74: s_and_b32 s22, s84, exec_lo
  ca78: s_and_b32 s22, vcc_lo, s22
  ca7c: v_cmp_eq_u32_e32 vcc_lo, s10, v56
  ca80: s_bcnt1_i32_b32 s23, s22
  ca84: s_add_u32 s23, s23, s24
  ca88: s_bfe_u32 s23, s23, 0x180000
  ca90: s_mul_i32 s25, s23, 32
  ca94: s_and_b32 s23, s84, exec_lo
  ca98: s_and_b32 s23, vcc_lo, s23
  ca9c: v_cmp_eq_u32_e32 vcc_lo, s10, v57
  caa0: s_bcnt1_i32_b32 s24, s23
  caa4: s_add_u32 s24, s24, s25
  caa8: s_bfe_u32 s24, s24, 0x180000
  cab0: s_mul_i32 s26, s24, 32
  cab4: s_and_b32 s24, s84, exec_lo
  cab8: s_and_b32 s24, vcc_lo, s24
  cabc: v_cmp_eq_u32_e32 vcc_lo, s11, v54
  cac0: s_bcnt1_i32_b32 s25, s24
  cac4: s_add_u32 s25, s25, s26
  cac8: v_lshl_or_b32 v60, s25, 3, 2
  cad0: s_and_b32 s25, s84, exec_lo
  cad4: s_and_b32 s25, vcc_lo, s25
  cad8: v_cmp_eq_u32_e32 vcc_lo, s11, v55
  cadc: s_bcnt1_i32_b32 s26, s25
  cae0: s_bfe_u32 s26, s26, 0x180000
  cae8: s_mul_i32 s30, s26, 32
  caec: s_and_b32 s26, vcc_lo, s31
  caf0: v_cmp_eq_u32_e32 vcc_lo, s11, v56
  caf4: s_bcnt1_i32_b32 s27, s26
  caf8: s_add_u32 s27, s27, s30
  cafc: s_and_b32 s30, s84, exec_lo
  cb00: s_bfe_u32 s27, s27, 0x180000
  cb08: s_mul_i32 s31, s27, 32
  cb0c: s_and_b32 s27, vcc_lo, s30
  cb10: v_cmp_eq_u32_e32 vcc_lo, s11, v57
  cb14: s_bcnt1_i32_b32 s30, s27
  cb18: s_add_u32 s30, s30, s31
  cb1c: s_bfe_u32 s30, s30, 0x180000
  cb24: s_mul_i32 s31, s30, 32
  cb28: s_and_b32 s30, s84, exec_lo
  cb2c: s_and_b32 s32, vcc_lo, s30
  cb30: s_bcnt1_i32_b32 s30, s32
  cb34: s_add_u32 s30, s30, s31
  cb38: s_lshl_b32 s34, s30, 3
  cb3c: v_max3_u32 v54, v59, v60, s34
  cb44: v_max_u32_e32 v55, v58, v54
  cb48: v_min_u32_e32 v54, v58, v54
  cb4c: v_readfirstlane_b32 s30, v55
  cb50: v_readfirstlane_b32 s35, v54
  cb54: v_mov_b32_e32 v54, s14
  cb58: v_min3_u32 v55, v59, v60, s34
  cb60: s_and_b32 s30, s30, 7
  cb64: v_or3_b32 v54, s2, s13, v54
  cb6c: v_readfirstlane_b32 s33, v55
  cb70: v_med3_u32 v55, v59, v60, s34
  cb78: s_add_i32 s31, s30, 1
  cb7c: v_readfirstlane_b32 s2, v54
  cb80: v_mov_b32_e32 v54, s18
  cb84: v_readfirstlane_b32 s34, v55
  cb88: v_writelane_b32 v48, s2, 7
  cb90: v_or3_b32 v54, s1, s62, v54
  cb98: v_writelane_b32 v48, s9, 4
  cba0: v_readfirstlane_b32 s1, v54
  cba4: v_mov_b32_e32 v54, s24
  cba8: v_writelane_b32 v48, s1, 5
  cbb0: s_or_b32 s1, s22, s19
  cbb4: v_or3_b32 v54, s1, s23, v54
  cbbc: v_writelane_b32 v48, s10, 2
  cbc4: v_readfirstlane_b32 s1, v54
  cbc8: v_mov_b32_e32 v54, s32
  cbcc: v_writelane_b32 v48, s1, 3
  cbd4: s_or_b32 s1, s26, s25
  cbd8: v_or3_b32 v54, s1, s27, v54
  cbe0: v_writelane_b32 v48, s11, 0
  cbe8: v_readfirstlane_b32 s1, v54
  cbec: v_writelane_b32 v48, s1, 1
  cbf4: v_writelane_b32 v48, s35, 12
  cbfc: v_writelane_b32 v48, s34, 13
  cc04: v_writelane_b32 v48, s33, 14
  cc0c: v_readlane_b32 s53, v48, s30
  cc14: v_readlane_b32 s14, v48, s31
  cc1c: s_cmp_eq_u32 s14, 0
  cc20: s_cbranch_scc0 0x203                                 ; -> L_d430
  cc24: s_branch 0x1ee                                       ; -> L_d3e0
L_cc28:
  cc28: s_waitcnt vmcnt(0)
  cc2c: v_mov_b32_e32 v54, s12
  cc30: s_branch 0x1e7                                       ; -> L_d3d0
  cc34: s_nop 0
L_cc38:
  cc38: v_mov_b32_e32 v59, v51
  cc3c: v_mov_b32_e32 v62, v50
  cc40: v_mov_b32_e32 v63, v49
  cc44: v_mov_b32_e32 v55, v28
  cc48: v_mov_b32_e32 v56, v29
  cc4c: v_mov_b32_e32 v57, v30
  cc50: s_waitcnt lgkmcnt(0)
  cc54: v_add_f32_e32 v61, s10, v7
  cc58: v_add_f32_e32 v60, s9, v44
  cc5c: v_add_f32_e32 v58, s8, v47
L_cc60:
  cc60: s_load_dwordx4 s[8:11], s[24:25], null
  cc68: v_and_b32_e32 v64, s2, v64
  cc6c: v_mov_b32_e32 v71, 3
  cc70: v_cmp_ne_u32_e32 vcc_lo, 0, v64
  cc74: s_waitcnt lgkmcnt(0)
  cc78: s_lshr_b32 s2, s9, 24
  cc7c: s_xor_b32 s8, s2, 1
  cc80: v_bfi_b32 v65, 2, s2, s63
  cc88: s_bfe_i32 s8, s8, 0x20000
  cc90: s_and_b32 s10, s8, 1
  cc94: v_mul_i32_i24_e64 v64, s8, s10
  cc9c: s_and_b32 s8, s2, 12
  cca0: s_lshl_b32 s2, s9, 7
  cca4: s_and_b32 s2, s2, 0x7fffff80
  ccac: v_mul_i32_i24_e32 v64, 0, v64
  ccb0: s_cmp_gt_i32 s1, 0
  ccb4: v_and_b32_e32 v64, 3, v64
  ccb8: v_or_b32_e32 v64, s8, v64
  ccbc: v_lshlrev_b32_e32 v64, 2, v64
  ccc0: v_bfi_b32 v64, 60, v64, v65
  ccc8: v_bfi_b32 v64, 0xffffff80, s2, v64
  ccd4: s_cselect_b32 s2, exec_lo, 0
  ccd8: s_and_b32 s8, vcc_lo, s2
  ccdc: s_movk_i32 s2, -128
  cce0: v_readfirstlane_b32 s63, v64
  cce4: s_and_saveexec_b32 s34, s8
  cce8: s_cbranch_execz 0x1ad                                ; -> L_d3a0
  ccec: s_nop 0
  ccf0: v_mov_b32_e32 v69, -1
  ccf4: v_lshl_add_u32 v65, v39, 2, s2
  ccfc: v_mov_b32_e32 v66, s1
  cd00: v_mov_b32_e32 v67, s1
  cd04: s_mov_b32 s35, exec_lo
  cd08: v_mov_b32_e32 v68, v69
  cd0c: v_mov_b32_e32 v70, v69
  cd10: s_mov_b32 s38, exec_lo
  cd14: s_branch 2                                           ; -> L_cd20
L_cd18:
  cd18: s_and_b32 exec_lo, s1, s38
  cd1c: s_nop 0
L_cd20:
  cd20: s_load_dwordx4 s[8:11], s[24:25], null
  cd28: s_waitcnt lgkmcnt(0)
  cd2c: s_brev_b32 s9, 1
  cd30: s_mov_b32 s10, -1
  cd34: v_and_b32_e32 v75, 6, v67
  cd38: v_add_nc_u32_e32 v40, 1, v40
  cd3c: v_and_b32_e32 v76, 7, v67
  cd40: s_mov_b32 s2, exec_lo
  cd44: v_cmp_eq_u32_e32 vcc_lo, 4, v75
  cd48: s_mov_b32 s8, s11
  cd4c: s_mov_b32 s11, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  cd54: image_bvh_intersect_ray v[71:74], [v67,v46,v58,v60,v61,v55,v56,v57,v59,v62,v63], s[8:11]
  cd68: v_cmpx_ne_u32_e32 4, v75
  cd6c: s_nop 0
  cd70: v_lshrrev_b32_e32 v52, 3, v67
  cd74: v_mov_b32_e32 v53, 0
  cd78: v_lshlrev_b64 v[52:53], 6, v[52:53]
  cd80: v_add_co_u32 v52, s1, v52, s26
  cd88: v_add_co_ci_u32_e64 v53, s1, s27, v53, s1
  cd90: v_or_b32_e32 v52, 48, v52
  cd94: global_load_dword v52, v[52:53], off
  cd9c: v_mov_b32_e32 v53, v67
  cda0: s_mov_b32 exec_lo, s2
  cda4: v_min3_u32 v75, v70, v68, v69
  cdac: s_mov_b32 s1, exec_lo
  cdb0: v_cmpx_ne_u32_e32 -1, v75
  cdb4: s_cbranch_execz 38                                   ; -> L_ce50
  cdb8: v_med3_u32 v77, v70, v68, v69
  cdc0: s_mov_b32 s2, exec_lo
  cdc4: v_cmpx_ne_u32_e32 -1, v77
  cdc8: s_cbranch_execz 23                                   ; -> L_ce28
  cdcc: s_nop 0
  cdd0: v_max3_u32 v68, v70, v68, v69
  cdd8: s_mov_b32 s8, exec_lo
  cddc: v_cmpx_ne_u32_e32 -1, v68
  cde0: v_add_nc_u32_e32 v65, 0x80, v65
  cde8: v_bfe_u32 v68, v68, 0, 29
  cdf0: v_and_b32_e32 v69, 0x3fc, v65
  cdf8: ds_write_b32 v69, v68 offset:1024
  ce00: s_mov_b32 exec_lo, s8
  ce04: v_add_nc_u32_e32 v65, 0x80, v65
  ce0c: v_bfe_u32 v68, v77, 0, 29
  ce14: v_and_b32_e32 v69, 0x3fc, v65
  ce1c: ds_write_b32 v69, v68 offset:1024
  ce24: s_nop 0
L_ce28:
  ce28: s_mov_b32 exec_lo, s2
  ce2c: v_add_nc_u32_e32 v65, 0x80, v65
  ce34: v_bfe_u32 v68, v75, 0, 29
  ce3c: v_and_b32_e32 v69, 0x3fc, v65
  ce44: ds_write_b32 v69, v68 offset:1024
  ce4c: s_nop 0
L_ce50:
  ce50: s_mov_b32 exec_lo, s1
  ce54: s_and_saveexec_b32 s39, vcc_lo
  ce58: s_cbranch_execz 65                                   ; -> L_cf60
  ce5c: s_nop 0
  ce60: s_waitcnt vmcnt(0)
  ce64: v_and_or_b32 v68, v72, 4, 1
  ce6c: v_and_or_b32 v69, v73, 4, 2
  ce74: v_lshlrev_b32_e32 v70, 29, v74
  ce78: v_lshlrev_b32_e32 v75, 29, v71
  ce7c: s_mov_b32 s2, exec_lo
  ce80: v_lshl_or_b32 v72, v68, 29, v72
  ce88: v_lshl_or_b32 v69, v69, 29, v73
  ce90: v_or3_b32 v70, v74, v70, 0x60000000                  ; 0x60000000=f16(0,512)
  ce9c: v_and_or_b32 v73, v75, 0x80000000, v71               ; 0x80000000=-0f
  cea8: v_min3_u32 v74, v72, v69, v70
  ceb0: v_med3_u32 v68, v72, v69, v70
  ceb8: v_max3_u32 v69, v72, v69, v70
  cec0: v_min_u32_e32 v71, v73, v74
  cec4: v_max_u32_e32 v70, v73, v74
  cec8: v_cmpx_ne_u32_e32 v66, v67
  cecc: s_cbranch_execz 28                                   ; -> L_cf40
  ced0: v_med3_u32 v73, v70, v68, v69
  ced8: v_min3_u32 v72, v70, v68, v69
  cee0: v_max3_u32 v69, v70, v68, v69
  cee8: v_bfe_i32 v68, v71, 0, 29
  cef0: v_bfe_i32 v75, v73, 0, 29
  cef8: v_bfe_i32 v74, v72, 0, 29
  cf00: v_cmp_eq_u32_e64 s1, v75, v66
  cf08: v_cmp_eq_u32_e32 vcc_lo, v74, v66
  cf0c: v_cndmask_b32_e64 v70, -1, v69, s1
  cf14: v_cmp_eq_u32_e64 s1, v68, v66
  cf1c: v_cndmask_b32_e32 v66, v70, v73, vcc_lo
  cf20: s_or_b32 vcc_lo, s1, vcc_lo
  cf24: v_cndmask_b32_e64 v68, -1, v73, s1
  cf2c: v_cndmask_b32_e32 v70, -1, v69, vcc_lo
  cf30: v_mov_b32_e32 v69, -1
  cf34: v_cndmask_b32_e64 v71, v66, v72, s1
  cf3c: s_nop 0
L_cf40:
  cf40: s_mov_b32 exec_lo, s2
  cf44: v_bfe_i32 v72, v71, 0, 29
  cf4c: v_cmp_gt_i32_e32 vcc_lo, -1, v71
  cf50: v_mov_b32_e32 v75, 3
  cf54: v_cndmask_b32_e32 v66, v67, v72, vcc_lo
  cf58: v_mov_b32_e32 v67, v72
  cf5c: s_nop 0
L_cf60:
  cf60: s_andn2_b32 exec_lo, s39, exec_lo
  cf64: s_cbranch_execz 0xcc                                 ; -> L_d298
  cf68: v_mov_b32_e32 v68, -1
  cf6c: v_mov_b32_e32 v75, 3
  cf70: s_mov_b32 s48, exec_lo
  cf74: v_cmpx_ne_u32_e32 7, v76
  cf78: s_cbranch_execz 0xc1                                 ; -> L_d280
  cf7c: s_nop 0
  cf80: v_cmp_eq_u32_e32 vcc_lo, 0, v76
  cf84: s_waitcnt vmcnt(0)
  cf88: v_lshrrev_b32_e32 v75, 7, v52
  cf8c: v_rcp_f32_e32 v70, v72
  cf90: v_bfe_i32 v69, v64, 2, 2
  cf98: v_cndmask_b32_e64 v68, 0, 1, vcc_lo
  cfa0: v_mul_i32_i24_sdwa v72, sext(v72), v69 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  cfa8: v_and_b32_e32 v68, v75, v68
  cfac: v_mov_b32_e32 v75, 3
  cfb0: v_mul_legacy_f32_e32 v69, v70, v71
  cfb4: v_cmp_ne_u32_e32 vcc_lo, 0, v68
  cfb8: v_cmp_ge_f32_e64 s1, v69, v45
  cfc0: v_cmp_lt_f32_e64 s2, v69, v46
  cfc8: v_cndmask_b32_e64 v68, -1, 1, vcc_lo
  cfd0: v_cmp_lt_i32_e32 vcc_lo, -1, v72
  cfd4: v_or_b32_e32 v68, v68, v67
  cfd8: s_and_b32 s1, s1, vcc_lo
  cfdc: s_and_b32 s1, s2, s1
  cfe0: s_and_saveexec_b32 s1, s1
  cfe4: s_cbranch_execz 0xa6                                 ; -> L_d280
  cfe8: v_bfe_u32 v71, v64, 4, 2
  cff0: v_mul_legacy_f32_e32 v67, v70, v73
  cff4: v_mul_legacy_f32_e32 v70, v70, v74
  cff8: v_mov_b32_e32 v75, 0
  cffc: v_mov_b32_e32 v72, v53
  d000: v_and_or_b32 v73, v52, 1, v71
  d008: v_mov_b32_e32 v71, s53
  d00c: s_mov_b32 s2, exec_lo
  d010: v_cmpx_ne_u32_e32 1, v73
  d014: s_cbranch_execz 0x94                                 ; -> L_d268
  d018: s_add_u32 s13, s22, s20
  d01c: s_addc_u32 s12, s23, s3
  d020: s_or_b32 s9, s13, 52
  d024: v_mov_b32_e32 v74, s12
  d028: v_mov_b32_e32 v73, s9
  d02c: v_cmp_ne_u32_e32 vcc_lo, 0, v53
  d030: s_cmp_lg_u32 s53, 0
  d034: v_mov_b32_e32 v72, 0
  d038: s_cselect_b32 s8, exec_lo, 0
  d03c: global_load_dword v71, v[73:74], off
  d044: s_and_b32 s8, s8, vcc_lo
  d048: s_waitcnt vmcnt(0)
  d04c: v_and_b32_e32 v71, 0x3fff, v71
  d054: s_and_saveexec_b32 s8, s8
  d058: s_cbranch_execz 23                                   ; -> L_d0b8
  d05c: s_nop 0
  d060: s_or_b32 s9, s13, 60
  d064: v_mov_b32_e32 v73, s12
  d068: v_mov_b32_e32 v72, s9
  d06c: v_lshrrev_b32_e32 v74, 3, v53
  d070: v_mov_b32_e32 v75, 0
  d074: global_load_dword v72, v[72:73], off
  d07c: v_mov_b32_e32 v73, 0
  d080: v_lshlrev_b64 v[74:75], 6, v[74:75]
  d088: s_waitcnt vmcnt(0)
  d08c: v_lshlrev_b64 v[72:73], 8, v[72:73]
  d094: v_add_co_u32 v72, vcc_lo, v72, v74
  d09c: v_add_co_ci_u32_e32 v73, vcc_lo, v73, v75, vcc_lo
  d0a0: v_or_b32_e32 v72, 48, v72
  d0a4: global_load_dword v72, v[72:73], off
  d0ac: s_waitcnt vmcnt(0)
  d0b0: v_lshrrev_b32_e32 v72, 8, v72
  d0b4: s_nop 0
L_d0b8:
  d0b8: s_mov_b32 exec_lo, s8
  d0bc: s_load_dwordx4 s[8:11], s[4:5], 0x100
  d0c4: v_add_nc_u32_e32 v71, v72, v71
  d0c8: s_mov_b32 s49, exec_lo
  d0cc: s_waitcnt lgkmcnt(0)
  d0d0: buffer_load_dword v72, v71, s[8:11], 0 idxen offset:4
  d0d8: s_waitcnt vmcnt(0)
  d0dc: v_and_b32_e32 v72, 32, v72
  d0e0: v_cmpx_eq_u32_e32 0, v72
  d0e4: s_cbranch_execz 12                                   ; -> L_d118
  d0e8: s_load_dwordx4 s[8:11], s[4:5], 0x100
  d0f0: s_waitcnt lgkmcnt(0)
  d0f4: s_nop 0
  d0f8: buffer_load_dword v71, v71, s[8:11], 0 idxen
  d100: s_waitcnt vmcnt(0)
  d104: v_and_b32_e32 v71, 7, v71
  d108: v_cmp_eq_u32_e32 vcc_lo, 3, v71
  d10c: v_cndmask_b32_e64 v71, 0, -1, vcc_lo
  d114: s_nop 0
L_d118:
  d118: s_andn2_b32 exec_lo, s49, exec_lo
  d11c: s_cbranch_execz 72                                   ; -> L_d240
  d120: s_load_dwordx4 s[8:11], s[4:5], 0x100
  d128: v_mov_b32_e32 v72, s12
  d12c: v_fma_f32 v75, v69, v30, v7
  d134: v_fma_f32 v74, v69, v29, v44
  d13c: s_mov_b32 s17, 0xc00000
  d144: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  d14c: s_mov_b32 s19, 0
  d150: s_waitcnt lgkmcnt(0)
  d154: buffer_load_dword v73, v71, s[8:11], 0 idxen offset:84
  d15c: v_nop
  d160: s_or_b32 s8, s13, 48
  d164: v_mov_b32_e32 v71, s8
  d168: global_load_dword v71, v[71:72], off
  d170: s_waitcnt vmcnt(0)
  d174: v_and_b32_e32 v72, 0x3ff, v71
  d17c: v_bfe_u32 v71, v71, 10, 13
  d184: v_readfirstlane_b32 s12, v71
  d188: v_fma_f32 v71, v69, v28, v47
  d190: s_mulk_i32 s12, 68
  d194: s_add_i32 s13, s12, 48
  d198: s_load_dwordx4 s[8:11], s[4:5], 32
  d1a0: s_add_i32 s12, s12, 60
  d1a4: s_waitcnt lgkmcnt(0)
  d1a8: s_buffer_load_dword s16, s[8:11], s13
  d1b0: s_buffer_load_dword s8, s[8:11], s12
  d1b8: s_waitcnt lgkmcnt(0)
  d1bc: s_lshr_b32 s8, s8, 16
  d1c0: v_add_nc_u32_e32 v72, s8, v72
  d1c4: v_readfirstlane_b32 s8, v72
  d1c8: s_lshl_b32 s12, s8, 5
  d1cc: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  d1d4: s_waitcnt lgkmcnt(0)
  d1d8: s_buffer_load_dwordx8 s[8:15], s[8:11], s12
  d1e0: s_waitcnt lgkmcnt(0)
  d1e4: v_fma_f32 v72, s10, v75, s11
  d1ec: v_fma_f32 v75, s14, v75, s15
  d1f4: v_fmac_f32_e32 v72, s9, v74
  d1f8: v_fmac_f32_e32 v75, s13, v74
  d1fc: v_fmac_f32_e32 v72, s8, v71
  d200: s_lshl_b32 s8, s16, 5
  d204: v_fmac_f32_e32 v75, s12, v71
  d208: s_load_dwordx8 s[8:15], s[6:7], s8
  d210: s_movk_i32 s16, 0x92
  d214: s_waitcnt lgkmcnt(0)
  d218: image_sample_lz v71, [v72,v75], s[8:15], s[16:19] dmask:0x3 dim:SQ_RSRC_IMG_2D d16
  d224: s_waitcnt vmcnt(0)
  d228: v_cvt_f32_f16_sdwa v71, v71 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  d230: v_cmp_ge_f32_e32 vcc_lo, v71, v73
  d234: v_cndmask_b32_e64 v71, 0, -1, vcc_lo
  d23c: s_nop 0
L_d240:
  d240: s_mov_b32 exec_lo, s49
  d244: v_cmp_eq_u32_e32 vcc_lo, -1, v71
  d248: v_cndmask_b32_e32 v70, v37, v70, vcc_lo
  d24c: v_cndmask_b32_e32 v67, v36, v67, vcc_lo
  d250: v_cndmask_b32_e64 v75, 3, 0, vcc_lo
  d258: v_cndmask_b32_e64 v71, v42, s53, vcc_lo
  d260: v_cndmask_b32_e32 v72, v41, v53, vcc_lo
  d264: v_cndmask_b32_e32 v69, v46, v69, vcc_lo
L_d268:
  d268: s_mov_b32 exec_lo, s2
  d26c: v_mov_b32_e32 v37, v70
  d270: v_mov_b32_e32 v36, v67
  d274: v_mov_b32_e32 v42, v71
  d278: v_mov_b32_e32 v41, v72
  d27c: v_mov_b32_e32 v46, v69
L_d280:
  d280: s_mov_b32 exec_lo, s48
  d284: v_mov_b32_e32 v67, v68
  d288: v_mov_b32_e32 v70, -1
  d28c: v_mov_b32_e32 v69, -1
  d290: v_mov_b32_e32 v68, -1
  d294: s_nop 0
L_d298:
  d298: s_mov_b32 exec_lo, s39
  d29c: v_cmp_gt_i32_e32 vcc_lo, 1, v67
  d2a0: v_cmp_lt_i32_e64 s1, -1, v65
  d2a8: s_and_b32 s1, vcc_lo, s1
  d2ac: s_and_saveexec_b32 s1, s1
  d2b0: s_cbranch_execz 47                                   ; -> L_d370
  d2b4: s_nop 0
  d2b8: v_and_b32_e32 v67, 0x3fc, v65
  d2c0: s_waitcnt vmcnt(0)
  d2c4: v_mov_b32_e32 v71, -1
  d2c8: s_mov_b32 s2, exec_lo
  d2cc: ds_wrxchg_rtn_b32 v67, v67, v71 offset:1024
  d2d4: s_waitcnt lgkmcnt(0)
  d2d8: v_cmpx_lt_i32_e32 0, v67
  d2dc: s_nop 0
  d2e0: v_bfe_i32 v71, v67, 2, 1
  d2e8: v_add_nc_u32_e32 v65, 0xffffff80, v65
  d2f0: v_bfi_b32 v66, v71, v67, v66
  d2f8: s_andn2_b32 exec_lo, s2, exec_lo
  d2fc: s_cbranch_execz 28                                   ; -> L_d370
  d300: s_mov_b32 s8, exec_lo
  d304: v_cmpx_eq_u32_e32 0, v54
  d308: s_cbranch_execz 15                                   ; -> L_d348
  d30c: s_nop 0
  d310: v_mov_b32_e32 v72, s31
  d314: v_mov_b32_e32 v74, s33
  d318: v_mov_b32_e32 v71, s30
  d31c: v_mov_b32_e32 v73, s32
  d320: global_load_dword v54, v[71:72], off
  d328: global_load_dword v67, v[73:74], off
  d330: s_waitcnt vmcnt(1)
  d334: v_lshrrev_b32_e32 v54, 6, v54
  d338: s_waitcnt vmcnt(0)
  d33c: v_lshrrev_b32_e32 v67, 2, v67
  d340: v_sub_nc_u32_e32 v54, v54, v67
  d344: s_nop 0
L_d348:
  d348: s_mov_b32 exec_lo, s8
  d34c: v_lshrrev_b32_e32 v67, 3, v66
  d350: v_sub_nc_u32_e32 v67, v67, v54
  d354: v_lshlrev_b32_e32 v67, 2, v67
  d358: v_add_co_u32 v71, s8, v67, s26
  d360: v_add_co_ci_u32_e64 v72, s8, 0, s27, s8
  d368: global_load_dword v67, v[71:72], off
L_d370:
  d370: s_mov_b32 exec_lo, s1
  d374: v_cmp_gt_u32_e32 vcc_lo, 0xffff, v40
  d37c: s_waitcnt vmcnt(0)
  d380: v_cndmask_b32_e32 v71, 0, v75, vcc_lo
  d384: v_cmp_gt_i32_e32 vcc_lo, 1, v67
  d388: v_cmp_ne_u32_e64 s1, 3, v71
  d390: s_or_b32 s1, vcc_lo, s1
  d394: s_and_saveexec_b32 s1, s1
  d398: s_andn2_b32 s38, s38, exec_lo
  d39c: s_cbranch_scc1 -418                                  ; -> L_cd18
L_d3a0:
  d3a0: s_mov_b32 exec_lo, s34
  d3a4: v_mov_b32_e32 v54, s28
  d3a8: s_and_b32 s1, s84, exec_lo
  d3ac: v_cmp_eq_u32_e32 vcc_lo, 0, v71
  d3b0: s_ff1_i32_b32 s1, s1
  d3b4: s_and_b32 s2, s84, exec_lo
  d3b8: v_readlane_b32 s1, v54, s1
  d3c0: s_and_b32 s2, vcc_lo, s2
  d3c4: v_mov_b32_e32 v54, s1
  d3c8: s_not_b32 s1, s2
  d3cc: s_and_b32 s50, s50, s1
L_d3d0:
  d3d0: v_readfirstlane_b32 s12, v54
  d3d4: s_mov_b32 s14, 0
  d3d8: s_cmp_eq_u32 s14, 0
  d3dc: s_cbranch_scc0 20                                    ; -> L_d430
L_d3e0:
  d3e0: v_mov_b32_e32 v54, s52
  d3e4: s_nop 0
L_d3e8:
  d3e8: v_cmp_gt_i32_e32 vcc_lo, 1, v54
  d3ec: s_cbranch_vccnz 12                                   ; -> L_d420
  d3f0: v_add_nc_u32_e32 v54, -2, v54
  d3f4: v_lshlrev_b32_e32 v55, 2, v54
  d3f8: ds_read2_b32 v[56:57], v55 offset1:1
  d400: s_waitcnt lgkmcnt(0)
  d404: v_and_b32_e32 v55, s50, v57
  d408: v_cmp_ne_u32_e32 vcc_lo, 0, v55
  d40c: s_cbranch_vccz -10                                   ; -> L_d3e8
  d410: v_readfirstlane_b32 s53, v56
  d414: v_readfirstlane_b32 s52, v54
  d418: v_readfirstlane_b32 s14, v55
  d41c: s_branch 4                                           ; -> L_d430
L_d420:
  d420: v_readfirstlane_b32 s52, v54
  d424: s_mov_b32 s53, -1
  d428: s_mov_b32 s14, 0
  d42c: s_nop 0
L_d430:
  d430: s_cmp_lt_i32 s53, 1
  d434: s_cbranch_scc0 -926                                  ; -> L_c5c0
  d438: s_branch 3                                           ; -> L_d448
L_d43c:
  d43c: v_mov_b32_e32 v42, v40
  d440: v_mov_b32_e32 v41, v40
  d444: s_nop 0
L_d448:
  d448: v_mov_b32_e32 v44, 0xc47a0000                        ; 0xc47a0000=-1000f
L_d450:
  d450: s_mov_b32 exec_lo, s36
  d454: v_mov_b32_e32 v7, v44
  d458: v_mov_b32_e32 v44, v46
L_d45c:
  d45c: s_mov_b32 exec_lo, s21
  d460: v_mov_b32_e32 v46, s29
  d464: v_mov_b32_e32 v45, s28
  d468: s_mov_b32 s36, exec_lo
  d46c: v_cmpx_eq_u32_e32 0, v41
  d470: s_cbranch_execz 0x3f7                                ; -> L_e450
  d474: s_load_dwordx4 s[16:19], s[80:81], 32
  d47c: s_and_b32 s1, s84, exec_lo
  d480: s_mov_b32 s3, 0
  d484: s_ff1_i32_b32 s1, s1
  d488: v_mov_b32_e32 v44, 0x45800000                        ; 0x45800000=4096f
  d490: v_or_b32_e32 v45, 0x204, v32
  d498: s_waitcnt lgkmcnt(0)
  d49c: s_and_b32 s17, s17, 0xffff
  d4a4: s_lshr_b64 s[18:19], s[16:17], 8
  d4a8: v_mov_b32_e32 v40, s18
  d4ac: v_readlane_b32 s2, v40, s1
  d4b4: v_mov_b32_e32 v40, 0
  d4b8: s_lshl_b64 s[8:9], s[2:3], 8
  d4bc: v_mov_b32_e32 v46, v40
  d4c0: s_or_b32 s8, s8, 48
  d4c4: s_load_dword s51, s[8:9], null
  d4cc: v_writelane_b32 v46, 0, 12
  d4d4: v_writelane_b32 v46, 0, 13
  d4dc: v_writelane_b32 v46, 0, 14
  d4e4: s_waitcnt lgkmcnt(0)
  d4e8: s_cmp_gt_i32 s51, 0
  d4ec: s_cselect_b32 s1, exec_lo, 0
  d4f0: s_and_b32 s3, s84, exec_lo
  d4f4: s_and_b32 s1, s1, exec_lo
  d4f8: s_and_b32 s49, s1, s3
  d4fc: s_cmp_lg_u32 s49, 0
  d500: s_cbranch_scc0 0x3cf                                 ; -> L_e440
  d504: v_mov_b32_e32 v40, 0
  d508: v_rcp_f32_e32 v47, v30
  d50c: v_bfi_b32 v51, 0xffffff80, 0, 0
  d518: v_mov_b32_e32 v44, 0x45800000                        ; 0x45800000=4096f
  d520: s_mov_b32 s50, 0
  d524: v_mov_b32_e32 v42, v40
  d528: v_rcp_f32_e32 v48, v29
  d52c: v_mov_b32_e32 v41, v40
  d530: v_mov_b32_e32 v52, v40
  d534: s_mov_b32 s13, s49
  d538: v_rcp_f32_e32 v49, v28
  d53c: s_nop 0
L_d540:
  d540: v_lshlrev_b32_e64 v63, v39, 1
  d548: v_mov_b32_e32 v53, -1
  d54c: s_and_b32 s1, s51, 7
  d550: v_add_nc_u32_e32 v40, 1, v40
  d554: s_cmp_lg_u32 s1, 6
  d558: v_and_b32_e32 v54, s13, v63
  d55c: v_mov_b32_e32 v55, v53
  d560: v_mov_b32_e32 v56, v53
  d564: s_cselect_b32 s3, exec_lo, 0
  d568: v_cmp_ne_u32_e32 vcc_lo, 0, v54
  d56c: v_mov_b32_e32 v54, v53
  d570: s_and_b32 s3, s3, vcc_lo
  d574: s_and_saveexec_b32 s3, s3
  d578: s_cbranch_execz 13                                   ; -> L_d5b0
  d57c: s_nop 0
  d580: v_mov_b32_e32 v53, s51
  d584: s_mov_b32 s8, s2
  d588: s_brev_b32 s9, 1
  d58c: s_mov_b32 s10, -1
  d590: s_mov_b32 s11, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  d598: image_bvh_intersect_ray v[53:56], [v53,v44,v33,v34,v35,v28,v29,v30,v49,v48,v47], s[8:11]
  d5ac: s_nop 0
L_d5b0:
  d5b0: s_mov_b32 exec_lo, s3
  d5b4: s_mov_b32 s3, 0
  d5b8: v_nop
  d5bc: s_mov_b32 s9, 0
  d5c0: s_lshr_b32 s8, s51, 3
  d5c4: v_readlane_b32 s10, v46, 14
  d5cc: s_lshl_b64 s[24:25], s[8:9], 6
  d5d0: s_lshl_b64 s[8:9], s[2:3], 8
  d5d4: v_readlane_b32 s11, v46, 12
  d5dc: s_add_u32 s34, s24, s8
  d5e0: s_addc_u32 s35, s25, s9
  d5e4: s_or_b32 s3, s34, 48
  d5e8: v_mov_b32_e32 v57, s10
  d5ec: v_readlane_b32 s12, v46, 13
  d5f4: v_mov_b32_e32 v58, s3
  d5f8: s_cmp_eq_u32 s1, 6
  d5fc: s_mov_b32 s27, s35
  d600: s_cselect_b32 s1, exec_lo, 0
  d604: v_max3_u32 v57, s11, s12, v57
  d60c: v_cndmask_b32_e64 v58, s34, v58, s1
  d614: v_cmp_lt_u32_e32 vcc_lo, 7, v57
  d618: v_readfirstlane_b32 s26, v58
  d61c: s_cbranch_vccz 78                                    ; -> L_d758
  d620: v_mov_b32_e32 v58, s10
  d624: v_med3_u32 v58, s11, s12, v58
  d62c: v_cmp_lt_u32_e32 vcc_lo, 7, v58
  d630: s_cbranch_vccz 51                                    ; -> L_d700
  d634: s_nop 0
  d638: v_mov_b32_e32 v59, s10
  d63c: v_min3_u32 v59, s11, s12, v59
  d644: v_cmp_lt_u32_e32 vcc_lo, 7, v59
  d648: s_cbranch_vccz 23                                    ; -> L_d6a8
  d64c: s_nop 0
  d650: v_and_b32_e32 v59, 7, v59
  d654: v_mov_b32_e32 v60, s50
  d658: s_add_i32 s3, s50, 2
  d65c: s_cmpk_lt_i32 s3, 0x101
  d660: s_cbranch_scc0 15                                    ; -> L_d6a0
  d664: s_nop 0
  d668: v_add_nc_u32_e32 v60, 1, v59
  d66c: v_readfirstlane_b32 s8, v59
  d670: s_lshl_b32 s10, s50, 2
  d674: v_mov_b32_e32 v59, s10
  d678: v_readfirstlane_b32 s9, v60
  d67c: v_readlane_b32 s8, v46, s8
  d684: v_mov_b32_e32 v60, s3
  d688: v_readlane_b32 s9, v46, s9
  d690: v_mov_b32_e32 v61, s8
  d694: v_mov_b32_e32 v62, s9
  d698: ds_write2_b32 v59, v61, v62 offset1:1
L_d6a0:
  d6a0: v_readfirstlane_b32 s50, v60
  d6a4: s_nop 0
L_d6a8:
  d6a8: v_and_b32_e32 v58, 7, v58
  d6ac: v_mov_b32_e32 v59, s50
  d6b0: s_add_i32 s3, s50, 2
  d6b4: s_cmpk_lt_i32 s3, 0x101
  d6b8: s_cbranch_scc0 15                                    ; -> L_d6f8
  d6bc: s_nop 0
  d6c0: v_add_nc_u32_e32 v59, 1, v58
  d6c4: v_readfirstlane_b32 s8, v58
  d6c8: s_lshl_b32 s10, s50, 2
  d6cc: v_mov_b32_e32 v58, s10
  d6d0: v_readfirstlane_b32 s9, v59
  d6d4: v_readlane_b32 s8, v46, s8
  d6dc: v_mov_b32_e32 v59, s3
  d6e0: v_readlane_b32 s9, v46, s9
  d6e8: v_mov_b32_e32 v60, s8
  d6ec: v_mov_b32_e32 v61, s9
  d6f0: ds_write2_b32 v58, v60, v61 offset1:1
L_d6f8:
  d6f8: v_readfirstlane_b32 s50, v59
  d6fc: s_nop 0
L_d700:
  d700: v_and_b32_e32 v57, 7, v57
  d704: v_mov_b32_e32 v58, s50
  d708: s_add_i32 s3, s50, 2
  d70c: s_cmpk_lt_i32 s3, 0x101
  d710: s_cbranch_scc0 15                                    ; -> L_d750
  d714: s_nop 0
  d718: v_add_nc_u32_e32 v58, 1, v57
  d71c: v_readfirstlane_b32 s8, v57
  d720: s_lshl_b32 s10, s50, 2
  d724: v_readfirstlane_b32 s9, v58
  d728: v_readlane_b32 s8, v46, s8
  d730: v_mov_b32_e32 v58, s3
  d734: v_readlane_b32 s9, v46, s9
  d73c: v_mov_b32_e32 v46, s10
  d740: v_mov_b32_e32 v57, s8
  d744: v_mov_b32_e32 v59, s9
  d748: ds_write2_b32 v46, v57, v59 offset1:1
L_d750:
  d750: v_readfirstlane_b32 s50, v58
  d754: s_nop 0
L_d758:
  d758: v_mov_b32_e32 v46, 0
  d75c: s_and_b32 vcc_lo, exec_lo, s1
  d760: v_writelane_b32 v46, 0, 12
  d768: v_writelane_b32 v46, 0, 13
  d770: v_writelane_b32 v46, 0, 14
  d778: s_cbranch_vccz 77                                    ; -> L_d8b0
  d77c: s_nop 0
  d780: s_load_dwordx4 s[8:11], s[26:27], null
  d788: s_waitcnt lgkmcnt(0)
  d78c: s_and_b32 s1, s8, 0xa0000000                         ; 0xa0000000=f16(0,-0.0078125)
  d794: s_cmp_lg_u32 s1, 0
  d798: s_cselect_b32 s1, exec_lo, 0
  d79c: s_and_b32 s3, s84, exec_lo
  d7a0: s_and_b32 s1, s1, exec_lo
  d7a4: s_and_b32 s1, s1, s3
  d7a8: s_and_b32 s37, s1, s13
  d7ac: s_cmp_lg_u32 s37, 0
  d7b0: s_cbranch_scc0 0x101                                 ; -> L_dbb8
  d7b4: s_nop 0
  d7b8: s_load_dwordx4 s[12:15], s[26:27], null
  d7c0: s_brev_b32 s2, -4
  d7c4: s_mov_b32 s3, 0
  d7c8: s_load_dwordx4 s[8:11], s[34:35], 64
  d7d0: s_waitcnt lgkmcnt(0)
  d7d4: s_and_b32 s1, s14, s2
  d7d8: s_cmp_lg_u32 s2, s1
  d7dc: s_mov_b32 s2, s15
  d7e0: s_cselect_b32 s1, s1, -1
  d7e4: s_lshl_b64 s[28:29], s[2:3], 8
  d7e8: s_mov_b32 s31, s29
  d7ec: s_mov_b32 s33, s29
  d7f0: s_or_b32 s30, s28, 52
  d7f4: s_or_b32 s32, s28, 56
  d7f8: s_waitcnt vmcnt(0)
  d7fc: v_mov_b32_e32 v54, s31
  d800: v_mov_b32_e32 v56, s33
  d804: v_mov_b32_e32 v53, s30
  d808: v_mov_b32_e32 v55, s32
  d80c: s_cmp_gt_i32 s14, -1
  d810: global_load_dword v53, v[53:54], off
  d818: global_load_dword v54, v[55:56], off
  d820: s_waitcnt vmcnt(1)
  d824: v_lshrrev_b32_e32 v53, 6, v53
  d828: s_waitcnt vmcnt(0)
  d82c: v_lshrrev_b32_e32 v54, 2, v54
  d830: v_sub_nc_u32_e32 v53, v53, v54
  d834: s_cbranch_scc0 0xe4                                  ; -> L_dbc8
  d838: s_load_dwordx4 s[20:23], s[34:35], 80
  d840: s_load_dwordx4 s[12:15], s[34:35], 96
  d848: v_mul_legacy_f32_e32 v54, s11, v28
  d84c: v_fma_f32 v57, s11, v33, s8
  d854: s_waitcnt lgkmcnt(0)
  d858: v_mul_legacy_f32_e32 v55, s23, v29
  d85c: v_mul_legacy_f32_e32 v56, s14, v29
  d860: v_fmac_f32_e32 v54, s20, v29
  d864: v_fma_f32 v59, s23, v34, s9
  d86c: v_fma_f32 v60, s14, v34, s10
  d874: v_fmac_f32_e32 v55, s22, v28
  d878: v_fmac_f32_e32 v56, s13, v28
  d87c: v_fmac_f32_e32 v57, s20, v34
  d880: v_fmac_f32_e32 v59, s22, v33
  d884: v_fmac_f32_e32 v60, s13, v33
  d888: v_fmac_f32_e32 v54, s21, v30
  d88c: v_fmac_f32_e32 v55, s12, v30
  d890: v_fmac_f32_e32 v56, s15, v30
  d894: v_fmac_f32_e32 v57, s21, v35
  d898: v_fmac_f32_e32 v59, s12, v35
  d89c: v_rcp_f32_e32 v58, v54
  d8a0: v_fmac_f32_e32 v60, s15, v35
  d8a4: v_rcp_f32_e32 v61, v55
  d8a8: v_rcp_f32_e32 v62, v56
  d8ac: s_branch 0xd0                                        ; -> L_dbf0
L_d8b0:
  d8b0: s_load_dwordx4 s[8:11], s[26:27], null
  d8b8: s_and_b32 s3, s84, exec_lo
  d8bc: s_and_b32 s30, s84, exec_lo
  d8c0: s_waitcnt lgkmcnt(0)
  d8c4: s_max_i32 s1, s8, 0
  d8c8: s_max_i32 s9, s9, 0
  d8cc: s_waitcnt vmcnt(0)
  d8d0: v_cmp_eq_u32_e32 vcc_lo, s1, v53
  d8d4: s_max_i32 s10, s10, 0
  d8d8: s_max_i32 s11, s11, 0
  d8dc: v_writelane_b32 v46, s1, 6
  d8e4: s_and_b32 s3, vcc_lo, s3
  d8e8: v_cmp_eq_u32_e32 vcc_lo, s1, v54
  d8ec: s_bcnt1_i32_b32 s8, s3
  d8f0: s_bfe_u32 s8, s8, 0x180000
  d8f8: s_mul_i32 s13, s8, 32
  d8fc: s_and_b32 s8, s84, exec_lo
  d900: s_and_b32 s8, vcc_lo, s8
  d904: v_cmp_eq_u32_e32 vcc_lo, s1, v55
  d908: s_bcnt1_i32_b32 s12, s8
  d90c: s_or_b32 s3, s8, s3
  d910: s_add_u32 s12, s12, s13
  d914: s_bfe_u32 s12, s12, 0x180000
  d91c: s_mul_i32 s14, s12, 32
  d920: s_and_b32 s12, s84, exec_lo
  d924: s_and_b32 s12, vcc_lo, s12
  d928: v_cmp_eq_u32_e32 vcc_lo, s1, v56
  d92c: s_bcnt1_i32_b32 s13, s12
  d930: s_add_u32 s13, s13, s14
  d934: s_bfe_u32 s13, s13, 0x180000
  d93c: s_mul_i32 s15, s13, 32
  d940: s_and_b32 s13, s84, exec_lo
  d944: s_and_b32 s13, vcc_lo, s13
  d948: v_cmp_eq_u32_e32 vcc_lo, s9, v53
  d94c: s_bcnt1_i32_b32 s14, s13
  d950: s_add_u32 s14, s14, s15
  d954: v_lshl_or_b32 v57, s14, 3, 6
  d95c: s_and_b32 s14, s84, exec_lo
  d960: s_and_b32 s14, vcc_lo, s14
  d964: v_cmp_eq_u32_e32 vcc_lo, s9, v54
  d968: s_bcnt1_i32_b32 s15, s14
  d96c: s_bfe_u32 s15, s15, 0x180000
  d974: s_mul_i32 s21, s15, 32
  d978: s_and_b32 s15, s84, exec_lo
  d97c: s_and_b32 s15, vcc_lo, s15
  d980: v_cmp_eq_u32_e32 vcc_lo, s9, v55
  d984: s_bcnt1_i32_b32 s20, s15
  d988: s_or_b32 s1, s15, s14
  d98c: s_add_u32 s20, s20, s21
  d990: s_bfe_u32 s20, s20, 0x180000
  d998: s_mul_i32 s22, s20, 32
  d99c: s_and_b32 s20, s84, exec_lo
  d9a0: s_and_b32 s20, vcc_lo, s20
  d9a4: v_cmp_eq_u32_e32 vcc_lo, s9, v56
  d9a8: s_bcnt1_i32_b32 s21, s20
  d9ac: s_add_u32 s21, s21, s22
  d9b0: s_bfe_u32 s21, s21, 0x180000
  d9b8: s_mul_i32 s23, s21, 32
  d9bc: s_and_b32 s21, s84, exec_lo
  d9c0: s_and_b32 s21, vcc_lo, s21
  d9c4: v_cmp_eq_u32_e32 vcc_lo, s10, v53
  d9c8: s_bcnt1_i32_b32 s22, s21
  d9cc: s_add_u32 s22, s22, s23
  d9d0: v_lshl_or_b32 v58, s22, 3, 4
  d9d8: s_and_b32 s22, s84, exec_lo
  d9dc: s_and_b32 s22, vcc_lo, s22
  d9e0: v_cmp_eq_u32_e32 vcc_lo, s10, v54
  d9e4: s_bcnt1_i32_b32 s23, s22
  d9e8: s_bfe_u32 s23, s23, 0x180000
  d9f0: s_mul_i32 s25, s23, 32
  d9f4: s_and_b32 s23, s84, exec_lo
  d9f8: s_and_b32 s23, vcc_lo, s23
  d9fc: v_cmp_eq_u32_e32 vcc_lo, s10, v55
  da00: s_bcnt1_i32_b32 s24, s23
  da04: s_add_u32 s24, s24, s25
  da08: s_bfe_u32 s24, s24, 0x180000
  da10: s_mul_i32 s26, s24, 32
  da14: s_and_b32 s24, s84, exec_lo
  da18: s_and_b32 s24, vcc_lo, s24
  da1c: v_cmp_eq_u32_e32 vcc_lo, s10, v56
  da20: s_bcnt1_i32_b32 s25, s24
  da24: s_add_u32 s25, s25, s26
  da28: s_bfe_u32 s25, s25, 0x180000
  da30: s_mul_i32 s27, s25, 32
  da34: s_and_b32 s25, s84, exec_lo
  da38: s_and_b32 s25, vcc_lo, s25
  da3c: v_cmp_eq_u32_e32 vcc_lo, s11, v53
  da40: s_bcnt1_i32_b32 s26, s25
  da44: s_add_u32 s26, s26, s27
  da48: v_lshl_or_b32 v59, s26, 3, 2
  da50: s_and_b32 s26, vcc_lo, s30
  da54: v_cmp_eq_u32_e32 vcc_lo, s11, v54
  da58: s_bcnt1_i32_b32 s27, s26
  da5c: s_and_b32 s30, s84, exec_lo
  da60: s_bfe_u32 s27, s27, 0x180000
  da68: s_mul_i32 s29, s27, 32
  da6c: s_and_b32 s27, vcc_lo, s30
  da70: v_cmp_eq_u32_e32 vcc_lo, s11, v55
  da74: s_bcnt1_i32_b32 s28, s27
  da78: s_add_u32 s28, s28, s29
  da7c: s_bfe_u32 s28, s28, 0x180000
  da84: s_mul_i32 s30, s28, 32
  da88: s_and_b32 s28, s84, exec_lo
  da8c: s_and_b32 s28, vcc_lo, s28
  da90: v_cmp_eq_u32_e32 vcc_lo, s11, v56
  da94: s_bcnt1_i32_b32 s29, s28
  da98: s_add_u32 s29, s29, s30
  da9c: s_bfe_u32 s29, s29, 0x180000
  daa4: s_mul_i32 s30, s29, 32
  daa8: s_and_b32 s29, s84, exec_lo
  daac: s_and_b32 s31, vcc_lo, s29
  dab0: s_bcnt1_i32_b32 s29, s31
  dab4: s_add_u32 s29, s29, s30
  dab8: s_lshl_b32 s33, s29, 3
  dabc: v_max3_u32 v53, v58, v59, s33
  dac4: v_max_u32_e32 v54, v57, v53
  dac8: v_min_u32_e32 v53, v57, v53
  dacc: v_readfirstlane_b32 s29, v54
  dad0: v_readfirstlane_b32 s34, v53
  dad4: v_mov_b32_e32 v53, s13
  dad8: v_min3_u32 v54, v58, v59, s33
  dae0: s_and_b32 s29, s29, 7
  dae4: v_or3_b32 v53, s3, s12, v53
  daec: v_readfirstlane_b32 s32, v54
  daf0: v_med3_u32 v54, v58, v59, s33
  daf8: s_add_i32 s30, s29, 1
  dafc: v_readfirstlane_b32 s3, v53
  db00: v_mov_b32_e32 v53, s21
  db04: v_readfirstlane_b32 s33, v54
  db08: v_writelane_b32 v46, s3, 7
  db10: v_or3_b32 v53, s1, s20, v53
  db18: v_writelane_b32 v46, s9, 4
  db20: v_readfirstlane_b32 s1, v53
  db24: v_mov_b32_e32 v53, s25
  db28: v_writelane_b32 v46, s1, 5
  db30: s_or_b32 s1, s23, s22
  db34: v_or3_b32 v53, s1, s24, v53
  db3c: v_writelane_b32 v46, s10, 2
  db44: v_readfirstlane_b32 s1, v53
  db48: v_mov_b32_e32 v53, s31
  db4c: v_writelane_b32 v46, s1, 3
  db54: s_or_b32 s1, s27, s26
  db58: v_or3_b32 v53, s1, s28, v53
  db60: v_writelane_b32 v46, s11, 0
  db68: v_readfirstlane_b32 s1, v53
  db6c: v_writelane_b32 v46, s1, 1
  db74: v_writelane_b32 v46, s34, 12
  db7c: v_writelane_b32 v46, s33, 13
  db84: v_writelane_b32 v46, s32, 14
  db8c: v_readlane_b32 s51, v46, s29
  db94: v_readlane_b32 s13, v46, s30
  db9c: s_cmp_eq_u32 s13, 0
  dba0: s_cbranch_scc1 0x20f                                 ; -> L_e3e0
  dba4: s_nop 0
L_dba8:
  dba8: s_cmp_lt_i32 s51, 1
  dbac: s_cbranch_scc0 -412                                  ; -> L_d540
  dbb0: s_branch 0x225                                       ; -> L_e448
  dbb4: s_nop 0
L_dbb8:
  dbb8: s_waitcnt vmcnt(0)
  dbbc: v_mov_b32_e32 v53, s2
  dbc0: s_branch 0x203                                       ; -> L_e3d0
  dbc4: s_nop 0
L_dbc8:
  dbc8: v_mov_b32_e32 v58, v49
  dbcc: v_mov_b32_e32 v61, v48
  dbd0: v_mov_b32_e32 v62, v47
  dbd4: v_mov_b32_e32 v54, v28
  dbd8: v_mov_b32_e32 v55, v29
  dbdc: v_mov_b32_e32 v56, v30
  dbe0: v_add_f32_e32 v60, s10, v35
  dbe4: v_add_f32_e32 v59, s9, v34
  dbe8: v_add_f32_e32 v57, s8, v33
  dbec: s_nop 0
L_dbf0:
  dbf0: s_load_dwordx4 s[8:11], s[26:27], null
  dbf8: v_bfe_i32 v64, v45, 4, 2
  dc00: v_and_b32_e32 v63, s37, v63
  dc04: v_mov_b32_e32 v69, 3
  dc08: v_max_i32_e32 v64, -1, v64
  dc0c: s_waitcnt lgkmcnt(0)
  dc10: s_lshr_b32 s2, s9, 24
  dc14: s_xor_b32 s3, s2, 1
  dc18: v_bfi_b32 v51, 2, s2, v51
  dc20: s_bfe_i32 s3, s3, 0x20000
  dc28: s_and_b32 s8, s3, 1
  dc2c: v_mul_i32_i24_e64 v65, s3, s8
  dc34: s_and_b32 s3, s2, 12
  dc38: s_lshl_b32 s2, s9, 7
  dc3c: s_and_b32 s2, s2, 0x7fffff80
  dc44: v_mul_i32_i24_e32 v64, v65, v64
  dc48: v_lshlrev_b32_e32 v65, 2, v32
  dc4c: s_cmp_gt_i32 s1, 0
  dc50: v_and_b32_e32 v65, 12, v65
  dc54: v_cmp_ne_u32_e32 vcc_lo, 0, v65
  dc58: v_cndmask_b32_e32 v65, s3, v65, vcc_lo
  dc5c: v_cmp_ne_u32_e32 vcc_lo, 0, v63
  dc60: s_cselect_b32 s3, exec_lo, 0
  dc64: v_and_or_b32 v64, v64, 3, v65
  dc6c: s_and_b32 s3, vcc_lo, s3
  dc70: v_lshlrev_b32_e32 v64, 2, v64
  dc74: v_bfi_b32 v51, 60, v64, v51
  dc7c: v_bfi_b32 v51, 0xffffff80, s2, v51
  dc88: s_movk_i32 s2, -128
  dc8c: s_and_saveexec_b32 s34, s3
  dc90: s_cbranch_execz 0x1c3                                ; -> L_e3a0
  dc94: s_nop 0
  dc98: v_mov_b32_e32 v67, -1
  dc9c: v_lshl_add_u32 v63, v39, 2, s2
  dca4: v_mov_b32_e32 v64, s1
  dca8: v_mov_b32_e32 v65, s1
  dcac: s_mov_b32 s35, exec_lo
  dcb0: v_mov_b32_e32 v66, v67
  dcb4: v_mov_b32_e32 v68, v67
  dcb8: s_mov_b32 s37, exec_lo
  dcbc: s_branch 2                                           ; -> L_dcc8
L_dcc0:
  dcc0: s_and_b32 exec_lo, s1, s37
  dcc4: s_nop 0
L_dcc8:
  dcc8: s_load_dwordx4 s[8:11], s[26:27], null
  dcd0: s_waitcnt lgkmcnt(0)
  dcd4: s_brev_b32 s9, 1
  dcd8: s_mov_b32 s10, -1
  dcdc: v_and_b32_e32 v73, 6, v65
  dce0: v_add_nc_u32_e32 v40, 1, v40
  dce4: v_and_b32_e32 v74, 7, v65
  dce8: s_mov_b32 s2, exec_lo
  dcec: v_cmp_eq_u32_e32 vcc_lo, 4, v73
  dcf0: s_mov_b32 s8, s11
  dcf4: s_mov_b32 s11, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  dcfc: image_bvh_intersect_ray v[69:72], [v65,v44,v57,v59,v60,v54,v55,v56,v58,v61,v62], s[8:11]
  dd10: v_cmpx_ne_u32_e32 4, v73
  dd14: s_nop 0
  dd18: v_lshrrev_b32_e32 v75, 3, v65
  dd1c: v_mov_b32_e32 v76, 0
  dd20: v_mov_b32_e32 v52, v65
  dd24: v_lshlrev_b64 v[75:76], 6, v[75:76]
  dd2c: v_add_co_u32 v50, s1, v75, s28
  dd34: v_add_co_ci_u32_e64 v76, s1, s29, v76, s1
  dd3c: v_or_b32_e32 v75, 48, v50
  dd40: global_load_dword v50, v[75:76], off
  dd48: s_mov_b32 exec_lo, s2
  dd4c: v_min3_u32 v73, v68, v66, v67
  dd54: s_mov_b32 s1, exec_lo
  dd58: v_cmpx_ne_u32_e32 -1, v73
  dd5c: s_cbranch_execz 38                                   ; -> L_ddf8
  dd60: v_med3_u32 v75, v68, v66, v67
  dd68: s_mov_b32 s2, exec_lo
  dd6c: v_cmpx_ne_u32_e32 -1, v75
  dd70: s_cbranch_execz 23                                   ; -> L_ddd0
  dd74: s_nop 0
  dd78: v_max3_u32 v66, v68, v66, v67
  dd80: s_mov_b32 s3, exec_lo
  dd84: v_cmpx_ne_u32_e32 -1, v66
  dd88: v_add_nc_u32_e32 v63, 0x80, v63
  dd90: v_bfe_u32 v66, v66, 0, 29
  dd98: v_and_b32_e32 v67, 0x3fc, v63
  dda0: ds_write_b32 v67, v66 offset:1024
  dda8: s_mov_b32 exec_lo, s3
  ddac: v_add_nc_u32_e32 v63, 0x80, v63
  ddb4: v_bfe_u32 v66, v75, 0, 29
  ddbc: v_and_b32_e32 v67, 0x3fc, v63
  ddc4: ds_write_b32 v67, v66 offset:1024
  ddcc: s_nop 0
L_ddd0:
  ddd0: s_mov_b32 exec_lo, s2
  ddd4: v_add_nc_u32_e32 v63, 0x80, v63
  dddc: v_bfe_u32 v66, v73, 0, 29
  dde4: v_and_b32_e32 v67, 0x3fc, v63
  ddec: ds_write_b32 v67, v66 offset:1024
  ddf4: s_nop 0
L_ddf8:
  ddf8: s_mov_b32 exec_lo, s1
  ddfc: s_and_saveexec_b32 s38, vcc_lo
  de00: s_cbranch_execz 65                                   ; -> L_df08
  de04: s_nop 0
  de08: s_waitcnt vmcnt(0)
  de0c: v_and_or_b32 v66, v70, 4, 1
  de14: v_and_or_b32 v67, v71, 4, 2
  de1c: v_lshlrev_b32_e32 v68, 29, v72
  de20: v_lshlrev_b32_e32 v73, 29, v69
  de24: s_mov_b32 s2, exec_lo
  de28: v_lshl_or_b32 v70, v66, 29, v70
  de30: v_lshl_or_b32 v67, v67, 29, v71
  de38: v_or3_b32 v68, v72, v68, 0x60000000                  ; 0x60000000=f16(0,512)
  de44: v_and_or_b32 v71, v73, 0x80000000, v69               ; 0x80000000=-0f
  de50: v_min3_u32 v72, v70, v67, v68
  de58: v_med3_u32 v66, v70, v67, v68
  de60: v_max3_u32 v67, v70, v67, v68
  de68: v_min_u32_e32 v69, v71, v72
  de6c: v_max_u32_e32 v68, v71, v72
  de70: v_cmpx_ne_u32_e32 v64, v65
  de74: s_cbranch_execz 28                                   ; -> L_dee8
  de78: v_med3_u32 v71, v68, v66, v67
  de80: v_min3_u32 v70, v68, v66, v67
  de88: v_max3_u32 v67, v68, v66, v67
  de90: v_bfe_i32 v66, v69, 0, 29
  de98: v_bfe_i32 v73, v71, 0, 29
  dea0: v_bfe_i32 v72, v70, 0, 29
  dea8: v_cmp_eq_u32_e64 s1, v73, v64
  deb0: v_cmp_eq_u32_e32 vcc_lo, v72, v64
  deb4: v_cndmask_b32_e64 v68, -1, v67, s1
  debc: v_cmp_eq_u32_e64 s1, v66, v64
  dec4: v_cndmask_b32_e32 v64, v68, v71, vcc_lo
  dec8: s_or_b32 vcc_lo, s1, vcc_lo
  decc: v_cndmask_b32_e64 v66, -1, v71, s1
  ded4: v_cndmask_b32_e32 v68, -1, v67, vcc_lo
  ded8: v_mov_b32_e32 v67, -1
  dedc: v_cndmask_b32_e64 v69, v64, v70, s1
  dee4: s_nop 0
L_dee8:
  dee8: s_mov_b32 exec_lo, s2
  deec: v_bfe_i32 v70, v69, 0, 29
  def4: v_cmp_gt_i32_e32 vcc_lo, -1, v69
  def8: v_mov_b32_e32 v73, 3
  defc: v_cndmask_b32_e32 v64, v65, v70, vcc_lo
  df00: v_mov_b32_e32 v65, v70
  df04: s_nop 0
L_df08:
  df08: s_andn2_b32 exec_lo, s38, exec_lo
  df0c: s_cbranch_execz 0xe2                                 ; -> L_e298
  df10: v_mov_b32_e32 v66, -1
  df14: v_mov_b32_e32 v73, 3
  df18: s_mov_b32 s39, exec_lo
  df1c: v_cmpx_ne_u32_e32 7, v74
  df20: s_cbranch_execz 0xd7                                 ; -> L_e280
  df24: s_nop 0
  df28: v_bfe_u32 v66, v51, 4, 2
  df30: v_cmp_eq_u32_e64 s1, 0, v74
  df38: s_waitcnt vmcnt(0)
  df3c: v_lshrrev_b32_e32 v67, 7, v50
  df40: v_mov_b32_e32 v73, 3
  df44: v_and_or_b32 v66, v50, 1, v66
  df4c: v_cndmask_b32_e64 v68, 0, 1, s1
  df54: v_cmp_eq_u32_e32 vcc_lo, 1, v66
  df58: v_cndmask_b32_e64 v66, 0x80, 64, vcc_lo
  df64: v_and_b32_e32 v66, v66, v32
  df68: v_cmp_eq_u32_e64 s1, 0, v66
  df70: v_and_b32_e32 v66, v67, v68
  df74: v_cndmask_b32_e64 v67, 0, 1, s1
  df7c: v_and_b32_e32 v66, v66, v67
  df80: v_cmp_ne_u32_e64 s2, 0, v66
  df88: v_cndmask_b32_e64 v66, -1, 1, s2
  df90: v_or_b32_e32 v66, v66, v65
  df94: s_and_saveexec_b32 s48, s1
  df98: s_cbranch_execz 0xb9                                 ; -> L_e280
  df9c: s_nop 0
  dfa0: v_rcp_f32_e32 v67, v70
  dfa4: v_bfe_i32 v65, v51, 2, 2
  dfac: v_mov_b32_e32 v73, 3
  dfb0: v_mul_i32_i24_sdwa v68, sext(v70), v65 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  dfb8: v_mul_legacy_f32_e32 v65, v67, v69
  dfbc: v_cmp_lt_i32_e64 s1, -1, v68
  dfc4: v_cmp_ge_f32_e64 s2, v65, v38
  dfcc: v_cmp_lt_f32_e64 s3, v65, v44
  dfd4: s_and_b32 s1, s2, s1
  dfd8: s_and_b32 s1, s3, s1
  dfdc: s_and_saveexec_b32 s1, s1
  dfe0: s_cbranch_execz 0xa7                                 ; -> L_e280
  dfe4: s_nop 0
  dfe8: v_mul_legacy_f32_e32 v68, v67, v72
  dfec: v_mov_b32_e32 v69, v52
  dff0: v_mov_b32_e32 v70, s51
  dff4: v_mov_b32_e32 v73, 0
  dff8: v_mul_legacy_f32_e32 v67, v67, v71
  dffc: s_xor_b32 s2, vcc_lo, -1
  e000: s_and_saveexec_b32 s2, s2
  e004: s_cbranch_execz 0x98                                 ; -> L_e268
  e008: s_and_b32 s14, s16, 0xffffff00
  e010: s_and_b32 s3, s17, 0xff
  e018: s_add_u32 s13, s24, s14
  e01c: s_addc_u32 s12, s25, s3
  e020: s_or_b32 s8, s13, 52
  e024: v_mov_b32_e32 v72, s12
  e028: v_mov_b32_e32 v71, s8
  e02c: v_cmp_ne_u32_e32 vcc_lo, 0, v52
  e030: s_cmp_lg_u32 s51, 0
  e034: v_mov_b32_e32 v70, 0
  e038: s_cselect_b32 s3, exec_lo, 0
  e03c: global_load_dword v69, v[71:72], off
  e044: s_and_b32 s3, s3, vcc_lo
  e048: s_waitcnt vmcnt(0)
  e04c: v_and_b32_e32 v69, 0x3fff, v69
  e054: s_and_saveexec_b32 s3, s3
  e058: s_cbranch_execz 23                                   ; -> L_e0b8
  e05c: s_nop 0
  e060: s_or_b32 s8, s13, 60
  e064: v_mov_b32_e32 v71, s12
  e068: v_mov_b32_e32 v70, s8
  e06c: v_lshrrev_b32_e32 v72, 3, v52
  e070: v_mov_b32_e32 v73, 0
  e074: global_load_dword v70, v[70:71], off
  e07c: v_mov_b32_e32 v71, 0
  e080: v_lshlrev_b64 v[72:73], 6, v[72:73]
  e088: s_waitcnt vmcnt(0)
  e08c: v_lshlrev_b64 v[70:71], 8, v[70:71]
  e094: v_add_co_u32 v70, vcc_lo, v70, v72
  e09c: v_add_co_ci_u32_e32 v71, vcc_lo, v71, v73, vcc_lo
  e0a0: v_or_b32_e32 v70, 48, v70
  e0a4: global_load_dword v70, v[70:71], off
  e0ac: s_waitcnt vmcnt(0)
  e0b0: v_lshrrev_b32_e32 v70, 8, v70
  e0b4: s_nop 0
L_e0b8:
  e0b8: s_mov_b32 exec_lo, s3
  e0bc: s_load_dwordx4 s[8:11], s[4:5], 0x100
  e0c4: v_add_nc_u32_e32 v69, v70, v69
  e0c8: s_mov_b32 s3, exec_lo
  e0cc: s_waitcnt lgkmcnt(0)
  e0d0: buffer_load_dword v70, v69, s[8:11], 0 idxen offset:4
  e0d8: s_waitcnt vmcnt(0)
  e0dc: v_and_b32_e32 v70, 32, v70
  e0e0: v_cmpx_eq_u32_e32 0, v70
  e0e4: s_cbranch_execz 12                                   ; -> L_e118
  e0e8: s_load_dwordx4 s[8:11], s[4:5], 0x100
  e0f0: s_waitcnt lgkmcnt(0)
  e0f4: s_nop 0
  e0f8: buffer_load_dword v69, v69, s[8:11], 0 idxen
  e100: s_waitcnt vmcnt(0)
  e104: v_and_b32_e32 v69, 7, v69
  e108: v_cmp_eq_u32_e32 vcc_lo, 3, v69
  e10c: v_cndmask_b32_e64 v69, 0, -1, vcc_lo
  e114: s_nop 0
L_e118:
  e118: s_andn2_b32 exec_lo, s3, exec_lo
  e11c: s_cbranch_execz 72                                   ; -> L_e240
  e120: s_load_dwordx4 s[8:11], s[4:5], 0x100
  e128: v_mov_b32_e32 v70, s12
  e12c: v_fma_f32 v73, v65, v30, v35
  e134: v_fma_f32 v72, v65, v29, v34
  e13c: s_mov_b32 s21, 0xc00000
  e144: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  e14c: s_mov_b32 s23, 0
  e150: s_waitcnt lgkmcnt(0)
  e154: buffer_load_dword v71, v69, s[8:11], 0 idxen offset:84
  e15c: v_nop
  e160: s_or_b32 s8, s13, 48
  e164: v_mov_b32_e32 v69, s8
  e168: global_load_dword v69, v[69:70], off
  e170: s_waitcnt vmcnt(0)
  e174: v_and_b32_e32 v70, 0x3ff, v69
  e17c: v_bfe_u32 v69, v69, 10, 13
  e184: v_readfirstlane_b32 s12, v69
  e188: v_fma_f32 v69, v65, v28, v33
  e190: s_mulk_i32 s12, 68
  e194: s_add_i32 s13, s12, 48
  e198: s_load_dwordx4 s[8:11], s[4:5], 32
  e1a0: s_add_i32 s12, s12, 60
  e1a4: s_waitcnt lgkmcnt(0)
  e1a8: s_buffer_load_dword s20, s[8:11], s13
  e1b0: s_buffer_load_dword s8, s[8:11], s12
  e1b8: s_waitcnt lgkmcnt(0)
  e1bc: s_lshr_b32 s8, s8, 16
  e1c0: v_add_nc_u32_e32 v70, s8, v70
  e1c4: v_readfirstlane_b32 s8, v70
  e1c8: s_lshl_b32 s12, s8, 5
  e1cc: s_load_dwordx4 s[8:11], s[4:5], 0x2a0
  e1d4: s_waitcnt lgkmcnt(0)
  e1d8: s_buffer_load_dwordx8 s[8:15], s[8:11], s12
  e1e0: s_waitcnt lgkmcnt(0)
  e1e4: v_fma_f32 v70, s10, v73, s11
  e1ec: v_fma_f32 v73, s14, v73, s15
  e1f4: v_fmac_f32_e32 v70, s9, v72
  e1f8: v_fmac_f32_e32 v73, s13, v72
  e1fc: v_fmac_f32_e32 v70, s8, v69
  e200: s_lshl_b32 s8, s20, 5
  e204: v_fmac_f32_e32 v73, s12, v69
  e208: s_load_dwordx8 s[8:15], s[6:7], s8
  e210: s_movk_i32 s20, 0x92
  e214: s_waitcnt lgkmcnt(0)
  e218: image_sample_lz v69, [v70,v73], s[8:15], s[20:23] dmask:0x3 dim:SQ_RSRC_IMG_2D d16
  e224: s_waitcnt vmcnt(0)
  e228: v_cvt_f32_f16_sdwa v69, v69 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  e230: v_cmp_ge_f32_e32 vcc_lo, v69, v71
  e234: v_cndmask_b32_e64 v69, 0, -1, vcc_lo
  e23c: s_nop 0
L_e240:
  e240: s_mov_b32 exec_lo, s3
  e244: v_cmp_eq_u32_e32 vcc_lo, -1, v69
  e248: v_cndmask_b32_e32 v68, v37, v68, vcc_lo
  e24c: v_cndmask_b32_e32 v67, v36, v67, vcc_lo
  e250: v_cndmask_b32_e64 v73, 3, 0, vcc_lo
  e258: v_cndmask_b32_e64 v70, v42, s51, vcc_lo
  e260: v_cndmask_b32_e32 v69, v41, v52, vcc_lo
  e264: v_cndmask_b32_e32 v65, v44, v65, vcc_lo
L_e268:
  e268: s_mov_b32 exec_lo, s2
  e26c: v_mov_b32_e32 v37, v68
  e270: v_mov_b32_e32 v36, v67
  e274: v_mov_b32_e32 v42, v70
  e278: v_mov_b32_e32 v41, v69
  e27c: v_mov_b32_e32 v44, v65
L_e280:
  e280: s_mov_b32 exec_lo, s39
  e284: v_mov_b32_e32 v65, v66
  e288: v_mov_b32_e32 v68, -1
  e28c: v_mov_b32_e32 v67, -1
  e290: v_mov_b32_e32 v66, -1
  e294: s_nop 0
L_e298:
  e298: s_mov_b32 exec_lo, s38
  e29c: v_cmp_gt_i32_e32 vcc_lo, 1, v65
  e2a0: v_cmp_lt_i32_e64 s1, -1, v63
  e2a8: s_and_b32 s1, vcc_lo, s1
  e2ac: s_and_saveexec_b32 s1, s1
  e2b0: s_cbranch_execz 47                                   ; -> L_e370
  e2b4: s_nop 0
  e2b8: v_and_b32_e32 v65, 0x3fc, v63
  e2c0: s_waitcnt vmcnt(0)
  e2c4: v_mov_b32_e32 v69, -1
  e2c8: s_mov_b32 s2, exec_lo
  e2cc: ds_wrxchg_rtn_b32 v65, v65, v69 offset:1024
  e2d4: s_waitcnt lgkmcnt(0)
  e2d8: v_cmpx_lt_i32_e32 0, v65
  e2dc: s_nop 0
  e2e0: v_bfe_i32 v69, v65, 2, 1
  e2e8: v_add_nc_u32_e32 v63, 0xffffff80, v63
  e2f0: v_bfi_b32 v64, v69, v65, v64
  e2f8: s_andn2_b32 exec_lo, s2, exec_lo
  e2fc: s_cbranch_execz 28                                   ; -> L_e370
  e300: s_mov_b32 s3, exec_lo
  e304: v_cmpx_eq_u32_e32 0, v53
  e308: s_cbranch_execz 15                                   ; -> L_e348
  e30c: s_nop 0
  e310: v_mov_b32_e32 v70, s31
  e314: v_mov_b32_e32 v72, s33
  e318: v_mov_b32_e32 v69, s30
  e31c: v_mov_b32_e32 v71, s32
  e320: global_load_dword v53, v[69:70], off
  e328: global_load_dword v65, v[71:72], off
  e330: s_waitcnt vmcnt(1)
  e334: v_lshrrev_b32_e32 v53, 6, v53
  e338: s_waitcnt vmcnt(0)
  e33c: v_lshrrev_b32_e32 v65, 2, v65
  e340: v_sub_nc_u32_e32 v53, v53, v65
  e344: s_nop 0
L_e348:
  e348: s_mov_b32 exec_lo, s3
  e34c: v_lshrrev_b32_e32 v65, 3, v64
  e350: v_sub_nc_u32_e32 v65, v65, v53
  e354: v_lshlrev_b32_e32 v65, 2, v65
  e358: v_add_co_u32 v69, s3, v65, s28
  e360: v_add_co_ci_u32_e64 v70, s3, 0, s29, s3
  e368: global_load_dword v65, v[69:70], off
L_e370:
  e370: s_mov_b32 exec_lo, s1
  e374: v_cmp_gt_u32_e32 vcc_lo, 0xffff, v40
  e37c: s_waitcnt vmcnt(0)
  e380: v_cndmask_b32_e32 v69, 0, v73, vcc_lo
  e384: v_cmp_gt_i32_e32 vcc_lo, 1, v65
  e388: v_cmp_ne_u32_e64 s1, 3, v69
  e390: s_or_b32 s1, vcc_lo, s1
  e394: s_and_saveexec_b32 s1, s1
  e398: s_andn2_b32 s37, s37, exec_lo
  e39c: s_cbranch_scc1 -440                                  ; -> L_dcc0
L_e3a0:
  e3a0: s_mov_b32 exec_lo, s34
  e3a4: v_mov_b32_e32 v53, s18
  e3a8: s_and_b32 s1, s84, exec_lo
  e3ac: v_cmp_eq_u32_e32 vcc_lo, 0, v69
  e3b0: s_ff1_i32_b32 s1, s1
  e3b4: s_and_b32 s2, s84, exec_lo
  e3b8: v_readlane_b32 s1, v53, s1
  e3c0: s_and_b32 s2, vcc_lo, s2
  e3c4: s_not_b32 s14, s2
  e3c8: v_mov_b32_e32 v53, s1
  e3cc: s_and_b32 s49, s49, s14
L_e3d0:
  e3d0: v_readfirstlane_b32 s2, v53
  e3d4: s_mov_b32 s13, 0
  e3d8: s_cmp_eq_u32 s13, 0
  e3dc: s_cbranch_scc0 -526                                  ; -> L_dba8
L_e3e0:
  e3e0: v_mov_b32_e32 v53, s50
  e3e4: s_nop 0
L_e3e8:
  e3e8: v_cmp_gt_i32_e32 vcc_lo, 1, v53
  e3ec: s_cbranch_vccnz 14                                   ; -> L_e428
  e3f0: v_add_nc_u32_e32 v53, -2, v53
  e3f4: v_lshlrev_b32_e32 v54, 2, v53
  e3f8: ds_read2_b32 v[55:56], v54 offset1:1
  e400: s_waitcnt lgkmcnt(0)
  e404: v_and_b32_e32 v54, s49, v56
  e408: v_cmp_ne_u32_e32 vcc_lo, 0, v54
  e40c: s_cbranch_vccz -10                                   ; -> L_e3e8
  e410: v_readfirstlane_b32 s51, v55
  e414: v_readfirstlane_b32 s50, v53
  e418: v_readfirstlane_b32 s13, v54
  e41c: s_cmp_lt_i32 s51, 1
  e420: s_cbranch_scc0 -953                                  ; -> L_d540
  e424: s_branch 8                                           ; -> L_e448
L_e428:
  e428: v_readfirstlane_b32 s50, v53
  e42c: s_mov_b32 s51, -1
  e430: s_mov_b32 s13, 0
  e434: s_cmp_lt_i32 s51, 1
  e438: s_cbranch_scc0 -959                                  ; -> L_d540
  e43c: s_branch 2                                           ; -> L_e448
L_e440:
  e440: v_mov_b32_e32 v42, v40
  e444: v_mov_b32_e32 v41, v40
L_e448:
  e448: v_mov_b32_e32 v46, s19
  e44c: v_mov_b32_e32 v45, s18
L_e450:
  e450: s_mov_b32 exec_lo, s36
  e454: v_and_b32_e32 v28, 4, v41
  e458: v_mov_b32_e32 v30, 0
  e45c: v_cmp_lt_u32_e64 s1, 0xfffe, v40
  e468: v_mov_b32_e32 v35, 0
  e46c: v_cmp_gt_u32_e32 vcc_lo, 4, v28
  e470: v_mov_b32_e32 v29, v30
  e474: v_cndmask_b32_e64 v28, 2, 1, vcc_lo
  e47c: v_cmp_ne_u32_e32 vcc_lo, 0, v41
  e480: v_cndmask_b32_e32 v28, 0, v28, vcc_lo
  e484: v_cmp_ne_u32_e32 vcc_lo, 0, v28
  e488: v_mov_b32_e32 v28, 0
  e48c: s_or_b32 s1, s1, vcc_lo
  e490: s_and_saveexec_b32 s2, s1
  e494: s_cbranch_execz 78                                   ; -> L_e5d0
  e498: v_lshrrev_b32_e32 v28, 3, v42
  e49c: v_mov_b32_e32 v29, 0
  e4a0: v_lshlrev_b64 v[32:33], 8, v[45:46]
  e4a8: v_cmp_ne_u32_e64 s1, 0, v41
  e4b0: v_lshlrev_b64 v[39:40], 6, v[28:29]
  e4b8: v_and_b32_e32 v30, 0xff, v33
  e4c0: v_add_co_u32 v7, vcc_lo, v39, v32
  e4c8: v_add_co_ci_u32_e32 v29, vcc_lo, v40, v30, vcc_lo
  e4cc: v_cmp_ne_u32_e32 vcc_lo, 0, v42
  e4d0: v_mov_b32_e32 v30, 0
  e4d4: v_or_b32_e32 v28, 52, v7
  e4d8: s_and_b32 s1, vcc_lo, s1
  e4dc: global_load_dword v28, v[28:29], off
  e4e4: s_waitcnt vmcnt(0)
  e4e8: v_and_b32_e32 v28, 0x3fff, v28
  e4f0: s_and_saveexec_b32 s3, s1
  e4f4: s_cbranch_execz 20                                   ; -> L_e548
  e4f8: v_or_b32_e32 v32, 60, v7
  e4fc: v_mov_b32_e32 v33, v29
  e500: v_lshrrev_b32_e32 v34, 3, v41
  e504: v_mov_b32_e32 v35, 0
  e508: global_load_dword v32, v[32:33], off
  e510: v_mov_b32_e32 v33, 0
  e514: v_lshlrev_b64 v[34:35], 6, v[34:35]
  e51c: s_waitcnt vmcnt(0)
  e520: v_lshlrev_b64 v[32:33], 8, v[32:33]
  e528: v_add_co_u32 v30, vcc_lo, v32, v34
  e530: v_add_co_ci_u32_e32 v33, vcc_lo, v33, v35, vcc_lo
  e534: v_or_b32_e32 v32, 48, v30
  e538: global_load_dword v30, v[32:33], off
  e540: s_waitcnt vmcnt(0)
  e544: v_lshrrev_b32_e32 v30, 8, v30
L_e548:
  e548: s_mov_b32 exec_lo, s3
  e54c: v_add_nc_u32_e32 v43, v30, v28
  e550: v_mov_b32_e32 v35, -1
  e554: s_and_saveexec_b32 s1, s1
  e558: s_cbranch_execz 24                                   ; -> L_e5bc
  e55c: v_or_b32_e32 v28, 60, v7
  e560: v_and_b32_e32 v7, 7, v41
  e564: v_lshrrev_b32_e32 v32, 3, v41
  e568: v_mov_b32_e32 v33, 0
  e56c: global_load_dword v28, v[28:29], off
  e574: v_lshl_add_u32 v30, v7, 2, 52
  e57c: v_cmp_gt_u32_e32 vcc_lo, 2, v7
  e580: v_mov_b32_e32 v29, 0
  e584: v_lshlrev_b64 v[32:33], 6, v[32:33]
  e58c: v_cndmask_b32_e32 v7, 52, v30, vcc_lo
  e590: v_add_co_u32 v7, vcc_lo, v7, v32
  e598: v_add_co_ci_u32_e32 v30, vcc_lo, 0, v33, vcc_lo
  e59c: s_waitcnt vmcnt(0)
  e5a0: v_lshlrev_b64 v[28:29], 8, v[28:29]
  e5a8: v_add_co_u32 v28, vcc_lo, v7, v28
  e5b0: v_add_co_ci_u32_e32 v29, vcc_lo, v30, v29, vcc_lo
  e5b4: global_load_dword v35, v[28:29], off
L_e5bc:
  e5bc: s_mov_b32 exec_lo, s1
  e5c0: v_mov_b32_e32 v29, v37
  e5c4: v_mov_b32_e32 v30, v36
  e5c8: v_mov_b32_e32 v7, v44
  e5cc: v_mov_b32_e32 v28, -1
L_e5d0:
  e5d0: s_mov_b32 exec_lo, s2
  e5d4: v_mov_b32_e32 v32, 1.0
  e5d8: v_mov_b32_e32 v34, 0
  e5dc: v_mov_b32_e32 v45, 0
  e5e0: s_mov_b32 s1, exec_lo
  e5e4: v_cmpx_eq_u32_e32 -1, v28
  e5e8: s_cbranch_execz 0x1f9                                ; -> L_edd0
  e5ec: s_load_dwordx4 s[12:15], s[4:5], 0x100
  e5f4: s_load_dwordx4 s[8:11], s[4:5], 0x140
  e5fc: v_mov_b32_e32 v32, 0
  e600: s_mov_b32 s2, exec_lo
  e604: s_waitcnt lgkmcnt(0)
  e608: buffer_load_dword v33, v43, s[12:15], 0 idxen offset:8
  e610: buffer_load_dword v28, v43, s[12:15], 0 idxen
  e618: s_buffer_load_dword s3, s[8:11], 0x710
  e620: s_waitcnt vmcnt(1), lgkmcnt(0)
  e624: v_cmpx_eq_u32_e32 s3, v33
  e628: s_cbranch_execz 0x1e0                                ; -> L_edac
  e62c: s_load_dwordx4 s[8:11], s[4:5], 0x100
  e634: s_mov_b32 s3, exec_lo
  e638: s_waitcnt lgkmcnt(0)
  e63c: buffer_load_dword v32, v43, s[8:11], 0 idxen offset:4
  e644: s_waitcnt vmcnt(0)
  e648: v_and_b32_e32 v33, 8, v32
  e64c: v_mov_b32_e32 v32, 1.0
  e650: v_cmpx_eq_u32_e32 0, v33
  e654: s_cbranch_execz 0x1d5                                ; -> L_edac
  e658: s_load_dwordx4 s[8:11], s[4:5], 0x100
  e660: s_mov_b32 s12, exec_lo
  e664: s_waitcnt lgkmcnt(0)
  e668: buffer_load_dword v33, v43, s[8:11], 0 idxen offset:20
  e670: s_waitcnt vmcnt(0)
  e674: v_cmpx_eq_u32_e32 0, v33
  e678: s_cbranch_execz 45                                   ; -> L_e730
  e67c: s_load_dwordx4 s[8:11], s[4:5], 0x100
  e684: s_waitcnt lgkmcnt(0)
  e688: s_nop 0
  e68c: buffer_load_dword v29, v43, s[8:11], 0 idxen offset:88
  e694: s_waitcnt vmcnt(0)
  e698: v_lshrrev_b32_e32 v30, 27, v29
  e69c: v_and_b32_e32 v34, 0x1fe, v29
  e6a4: v_lshrrev_b32_e32 v32, 9, v29
  e6a8: v_lshrrev_b32_e32 v33, 18, v29
  e6ac: v_and_b32_e32 v29, 1, v29
  e6b0: v_subrev_nc_u32_e32 v30, 24, v30
  e6b4: v_cvt_f32_u32_e32 v34, v34
  e6b8: v_and_b32_e32 v35, 0x1fe, v32
  e6c0: v_and_b32_e32 v32, 1, v32
  e6c4: v_cmp_eq_u32_e32 vcc_lo, 1, v29
  e6c8: v_cvt_f32_i32_e32 v30, v30
  e6cc: v_and_b32_e32 v36, 0x1fe, v33
  e6d4: v_and_b32_e32 v33, 1, v33
  e6d8: v_cvt_f32_u32_e32 v35, v35
  e6dc: v_cndmask_b32_e64 v29, 1.0, -1.0, vcc_lo
  e6e4: v_cmp_eq_u32_e32 vcc_lo, 1, v32
  e6e8: v_exp_f32_e32 v30, v30
  e6ec: v_mul_legacy_f32_e32 v29, v29, v34
  e6f0: v_cndmask_b32_e64 v32, 1.0, -1.0, vcc_lo
  e6f8: v_cmp_eq_u32_e32 vcc_lo, 1, v33
  e6fc: v_cvt_f32_u32_e32 v34, v36
  e700: v_mul_legacy_f32_e32 v32, v32, v35
  e704: v_cndmask_b32_e64 v33, 1.0, -1.0, vcc_lo
  e70c: v_mul_legacy_f32_e32 v29, v29, v30
  e710: v_mul_legacy_f32_e32 v32, v32, v30
  e714: v_mul_legacy_f32_e32 v33, v33, v34
  e718: v_mul_legacy_f32_e32 v29, v29, v29
  e71c: v_mul_legacy_f32_e32 v30, v33, v30
  e720: v_fmac_f32_e32 v29, v32, v32
  e724: v_fmac_f32_e32 v29, v30, v30
  e728: v_sqrt_f32_e64 v32, v29 clamp
L_e730:
  e730: s_andn2_b32 exec_lo, s12, exec_lo
  e734: s_cbranch_execz 0x19d                                ; -> L_edac
  e738: s_load_dwordx4 s[8:11], s[4:5], 0x100
  e740: v_sub_f32_e32 v32, 1.0, v30
  e744: s_mov_b32 s13, exec_lo
  e748: v_sub_f32_e32 v32, v32, v29
  e74c: s_waitcnt lgkmcnt(0)
  e750: buffer_load_dword v34, v43, s[8:11], 0 idxen offset:12
  e758: buffer_load_dword v36, v43, s[8:11], 0 idxen offset:24
  e760: s_waitcnt vmcnt(1)
  e764: v_lshlrev_b32_e32 v34, 5, v34
  e768: s_waitcnt vmcnt(0)
  e76c: v_cmpx_gt_i32_e32 0, v36
  e770: s_cbranch_execz 1                                    ; -> L_e778
  e774: s_branch 56                                          ; -> L_e858
L_e778:
  e778: s_andn2_b32 exec_lo, s13, exec_lo
  e77c: s_cbranch_execz 0xd4                                 ; -> L_ead0
  e780: v_and_b32_e32 v36, 0x7fffffff, v36
  e788: v_lshl_add_u32 v35, v35, 1, v35
  e790: s_mov_b32 s14, exec_lo
  e794: s_mov_b32 s15, exec_lo
  e798: v_add_nc_u32_e32 v36, v36, v35
  e79c: s_nop 0
L_e7a0:
  e7a0: v_readfirstlane_b32 s8, v34
  e7a4: v_cmpx_eq_u32_e32 s8, v34
  e7a8: s_load_dwordx4 s[8:11], s[6:7], s8
  e7b0: s_waitcnt lgkmcnt(0)
  e7b4: s_nop 0
  e7b8: s_nop 0
  e7bc: s_nop 0
  e7c0: buffer_load_format_x v35, v36, s[8:11], 0 idxen
  e7c8: s_andn2_wrexec_b32 s15, s15
  e7cc: s_cbranch_execnz -12                                 ; -> L_e7a0
  e7d0: s_mov_b32 exec_lo, s14
  e7d4: v_add_nc_u32_e32 v38, 1, v36
  e7d8: s_mov_b32 s14, exec_lo
  e7dc: s_mov_b32 s15, exec_lo
L_e7e0:
  e7e0: v_readfirstlane_b32 s8, v34
  e7e4: v_cmpx_eq_u32_e32 s8, v34
  e7e8: s_load_dwordx4 s[8:11], s[6:7], s8
  e7f0: s_waitcnt vmcnt(0), lgkmcnt(0)
  e7f4: s_nop 0
  e7f8: s_nop 0
  e7fc: s_nop 0
  e800: buffer_load_format_x v37, v38, s[8:11], 0 idxen
  e808: s_andn2_wrexec_b32 s15, s15
  e80c: s_cbranch_execnz -12                                 ; -> L_e7e0
  e810: s_mov_b32 exec_lo, s14
  e814: v_add_nc_u32_e32 v38, 2, v36
  e818: s_mov_b32 s14, exec_lo
  e81c: s_mov_b32 s15, exec_lo
L_e820:
  e820: v_readfirstlane_b32 s8, v34
  e824: v_cmpx_eq_u32_e32 s8, v34
  e828: s_load_dwordx4 s[8:11], s[6:7], s8
  e830: s_waitcnt lgkmcnt(0)
  e834: s_nop 0
  e838: s_nop 0
  e83c: s_nop 0
  e840: buffer_load_format_x v36, v38, s[8:11], 0 idxen
  e848: s_andn2_wrexec_b32 s15, s15
  e84c: s_cbranch_execnz -12                                 ; -> L_e820
  e850: s_mov_b32 exec_lo, s14
  e854: s_branch 0x9e                                        ; -> L_ead0
L_e858:
  e858: s_mov_b32 s14, exec_lo
  e85c: s_mov_b32 s15, exec_lo
L_e860:
  e860: v_readfirstlane_b32 s8, v34
  e864: v_cmpx_eq_u32_e32 s8, v34
  e868: s_load_dwordx4 s[8:11], s[6:7], s8
  e870: s_waitcnt vmcnt(0), lgkmcnt(0)
  e874: s_nop 0
  e878: s_nop 0
  e87c: s_nop 0
  e880: buffer_load_dwordx2 v[36:37], off, s[8:11], 0
  e888: s_andn2_wrexec_b32 s15, s15
  e88c: s_cbranch_execnz -12                                 ; -> L_e860
  e890: s_mov_b32 exec_lo, s14
  e894: s_waitcnt vmcnt(0)
  e898: v_lshlrev_b32_e32 v36, 4, v36
  e89c: s_mov_b32 s14, exec_lo
  e8a0: s_mov_b32 s15, exec_lo
  e8a4: v_and_or_b32 v38, v36, 0x1ffff0, 12
  e8b0: v_lshl_add_u32 v35, v35, 2, v38
L_e8b8:
  e8b8: v_readfirstlane_b32 s8, v34
  e8bc: v_cmpx_eq_u32_e32 s8, v34
  e8c0: s_load_dwordx4 s[8:11], s[6:7], s8
  e8c8: s_waitcnt lgkmcnt(0)
  e8cc: s_nop 0
  e8d0: s_nop 0
  e8d4: s_nop 0
  e8d8: buffer_load_dword v36, v35, s[8:11], 0 offen
  e8e0: s_andn2_wrexec_b32 s15, s15
  e8e4: s_cbranch_execnz -12                                 ; -> L_e8b8
  e8e8: s_mov_b32 exec_lo, s14
  e8ec: s_waitcnt vmcnt(0)
  e8f0: v_lshrrev_b32_e32 v35, 17, v36
  e8f4: s_mov_b32 s14, exec_lo
  e8f8: s_mov_b32 s15, exec_lo
  e8fc: v_and_b32_e32 v35, 0x7ff0, v35
  e904: s_nop 0
L_e908:
  e908: v_readfirstlane_b32 s8, v34
  e90c: v_cmpx_eq_u32_e32 s8, v34
  e910: s_load_dwordx4 s[8:11], s[6:7], s8
  e918: s_waitcnt lgkmcnt(0)
  e91c: s_nop 0
  e920: s_nop 0
  e924: s_nop 0
  e928: buffer_load_dwordx2 v[39:40], v35, s[8:11], 0 offen offset:12
  e930: s_andn2_wrexec_b32 s15, s15
  e934: s_cbranch_execnz -12                                 ; -> L_e908
  e938: s_mov_b32 exec_lo, s14
  e93c: s_waitcnt vmcnt(0)
  e940: v_and_b32_e32 v42, 0xffff, v40
  e948: v_lshlrev_b32_e32 v39, 2, v39
  e94c: v_lshlrev_b32_e32 v37, 2, v37
  e950: s_mov_b32 s14, exec_lo
  e954: s_mov_b32 s15, exec_lo
  e958: v_and_or_b32 v35, v39, 0x10000, v42
  e964: v_lshlrev_b32_e32 v39, 1, v36
  e968: v_lshlrev_b32_e32 v35, 1, v35
  e96c: v_add3_u32 v37, v38, v37, v35
  e974: v_and_b32_e32 v35, 0xfe, v39
  e97c: v_add_nc_u32_e32 v35, v37, v35
  e980: v_and_b32_e32 v38, 0x7ffffffc, v35
L_e988:
  e988: v_readfirstlane_b32 s8, v34
  e98c: v_cmpx_eq_u32_e32 s8, v34
  e990: s_load_dwordx4 s[8:11], s[6:7], s8
  e998: s_waitcnt lgkmcnt(0)
  e99c: s_nop 0
  e9a0: s_nop 0
  e9a4: s_nop 0
  e9a8: buffer_load_dword v39, v38, s[8:11], 0 offen
  e9b0: s_andn2_wrexec_b32 s15, s15
  e9b4: s_cbranch_execnz -12                                 ; -> L_e988
  e9b8: s_mov_b32 exec_lo, s14
  e9bc: v_lshrrev_b32_e32 v38, 6, v36
  e9c0: v_lshrrev_b32_e32 v35, 1, v35
  e9c4: s_waitcnt vmcnt(0)
  e9c8: v_lshrrev_b32_e32 v40, 16, v39
  e9cc: v_and_b32_e32 v39, 0xffff, v39
  e9d4: s_mov_b32 s14, exec_lo
  e9d8: v_and_b32_e32 v38, 0xfe, v38
  e9e0: v_and_b32_e32 v35, 1, v35
  e9e4: s_mov_b32 s15, exec_lo
  e9e8: v_add_nc_u32_e32 v38, v37, v38
  e9ec: v_cmp_eq_u32_e32 vcc_lo, 1, v35
  e9f0: v_cndmask_b32_e32 v35, v39, v40, vcc_lo
  e9f4: v_and_b32_e32 v39, 0x7ffffffc, v38
  e9fc: s_nop 0
L_ea00:
  ea00: v_readfirstlane_b32 s8, v34
  ea04: v_cmpx_eq_u32_e32 s8, v34
  ea08: s_load_dwordx4 s[8:11], s[6:7], s8
  ea10: s_waitcnt lgkmcnt(0)
  ea14: s_nop 0
  ea18: s_nop 0
  ea1c: s_nop 0
  ea20: buffer_load_dword v40, v39, s[8:11], 0 offen
  ea28: s_andn2_wrexec_b32 s15, s15
  ea2c: s_cbranch_execnz -12                                 ; -> L_ea00
  ea30: s_mov_b32 exec_lo, s14
  ea34: v_lshrrev_b32_e32 v36, 13, v36
  ea38: v_lshrrev_b32_e32 v38, 1, v38
  ea3c: s_waitcnt vmcnt(0)
  ea40: v_lshrrev_b32_e32 v39, 16, v40
  ea44: v_and_b32_e32 v40, 0xffff, v40
  ea4c: s_mov_b32 s14, exec_lo
  ea50: v_and_b32_e32 v36, 0xfe, v36
  ea58: v_and_b32_e32 v38, 1, v38
  ea5c: s_mov_b32 s15, exec_lo
  ea60: v_add_nc_u32_e32 v36, v37, v36
  ea64: v_cmp_eq_u32_e32 vcc_lo, 1, v38
  ea68: v_and_b32_e32 v38, 0x7ffffffc, v36
  ea70: v_cndmask_b32_e32 v37, v40, v39, vcc_lo
  ea74: s_nop 0
L_ea78:
  ea78: v_readfirstlane_b32 s8, v34
  ea7c: v_cmpx_eq_u32_e32 s8, v34
  ea80: s_load_dwordx4 s[8:11], s[6:7], s8
  ea88: s_waitcnt lgkmcnt(0)
  ea8c: s_nop 0
  ea90: s_nop 0
  ea94: s_nop 0
  ea98: buffer_load_dword v39, v38, s[8:11], 0 offen
  eaa0: s_andn2_wrexec_b32 s15, s15
  eaa4: s_cbranch_execnz -12                                 ; -> L_ea78
  eaa8: s_mov_b32 exec_lo, s14
  eaac: v_lshrrev_b32_e32 v34, 1, v36
  eab0: s_waitcnt vmcnt(0)
  eab4: v_lshrrev_b32_e32 v36, 16, v39
  eab8: v_and_b32_e32 v38, 0xffff, v39
  eac0: v_and_b32_e32 v34, 1, v34
  eac4: v_cmp_eq_u32_e32 vcc_lo, 1, v34
  eac8: v_cndmask_b32_e32 v36, v38, v36, vcc_lo
  eacc: s_branch 0x11a4                                      ; -> L_13160
L_ead0:
  ead0: s_mov_b32 exec_lo, s13
  ead4: v_nop
  ead8: s_load_dwordx4 s[8:11], s[4:5], 0x100
  eae0: v_lshlrev_b32_e32 v33, 5, v33
  eae4: s_mov_b32 s13, exec_lo
  eae8: s_mov_b32 s14, exec_lo
  eaec: s_waitcnt lgkmcnt(0)
  eaf0: buffer_load_dwordx2 v[38:39], v43, s[8:11], 0 idxen offset:28
  eaf8: s_waitcnt vmcnt(0)
  eafc: v_add_nc_u32_e32 v34, v35, v38
  eb00: v_mul_lo_u32 v34, v34, v39
  eb08: v_add_nc_u32_e32 v34, 1, v34
  eb0c: s_nop 0
L_eb10:
  eb10: v_readfirstlane_b32 s8, v33
  eb14: v_cmpx_eq_u32_e32 s8, v33
  eb18: s_load_dwordx4 s[8:11], s[6:7], s8
  eb20: s_waitcnt lgkmcnt(0)
  eb24: s_nop 0
  eb28: s_nop 0
  eb2c: s_nop 0
  eb30: buffer_load_format_x v35, v34, s[8:11], 0 idxen
  eb38: s_andn2_wrexec_b32 s14, s14
  eb3c: s_cbranch_execnz -12                                 ; -> L_eb10
  eb40: s_mov_b32 exec_lo, s13
  eb44: s_waitcnt vmcnt(0)
  eb48: v_lshrrev_b32_e32 v34, 27, v35
  eb4c: v_and_b32_e32 v42, 0x1fe, v35
  eb54: v_lshrrev_b32_e32 v40, 9, v35
  eb58: v_lshrrev_b32_e32 v41, 18, v35
  eb5c: v_and_b32_e32 v35, 1, v35
  eb60: v_subrev_nc_u32_e32 v34, 24, v34
  eb64: v_add_nc_u32_e32 v37, v37, v38
  eb68: v_and_b32_e32 v43, 0x1fe, v40
  eb70: v_and_b32_e32 v40, 1, v40
  eb74: v_cmp_eq_u32_e32 vcc_lo, 1, v35
  eb78: v_cvt_f32_i32_e32 v34, v34
  eb7c: v_and_b32_e32 v44, 0x1fe, v41
  eb84: v_and_b32_e32 v41, 1, v41
  eb88: v_cvt_f32_u32_e32 v42, v42
  eb8c: v_cndmask_b32_e64 v35, 1.0, -1.0, vcc_lo
  eb94: v_exp_f32_e32 v34, v34
  eb98: v_cmp_eq_u32_e32 vcc_lo, 1, v40
  eb9c: v_cvt_f32_u32_e32 v43, v43
  eba0: v_cvt_f32_u32_e32 v44, v44
  eba4: v_mul_lo_u32 v37, v37, v39
  ebac: s_mov_b32 s13, exec_lo
  ebb0: s_mov_b32 s14, exec_lo
  ebb4: v_mul_legacy_f32_e32 v45, v34, v32
  ebb8: v_cndmask_b32_e64 v34, 1.0, -1.0, vcc_lo
  ebc0: v_cmp_eq_u32_e32 vcc_lo, 1, v41
  ebc4: v_add_nc_u32_e32 v37, 1, v37
  ebc8: v_mul_legacy_f32_e32 v41, v45, v42
  ebcc: v_mul_legacy_f32_e32 v43, v45, v43
  ebd0: v_cndmask_b32_e64 v40, 1.0, -1.0, vcc_lo
  ebd8: v_mul_legacy_f32_e32 v47, v45, v44
  ebdc: v_mul_legacy_f32_e32 v35, v41, v35
  ebe0: v_mul_legacy_f32_e32 v34, v43, v34
  ebe4: v_mul_legacy_f32_e32 v32, v47, v40
L_ebe8:
  ebe8: v_readfirstlane_b32 s8, v33
  ebec: v_cmpx_eq_u32_e32 s8, v33
  ebf0: s_load_dwordx4 s[8:11], s[6:7], s8
  ebf8: s_waitcnt lgkmcnt(0)
  ebfc: s_nop 0
  ec00: s_nop 0
  ec04: s_nop 0
  ec08: buffer_load_format_x v40, v37, s[8:11], 0 idxen
  ec10: s_andn2_wrexec_b32 s14, s14
  ec14: s_cbranch_execnz -12                                 ; -> L_ebe8
  ec18: s_mov_b32 exec_lo, s13
  ec1c: s_waitcnt vmcnt(0)
  ec20: v_lshrrev_b32_e32 v37, 27, v40
  ec24: v_and_b32_e32 v43, 0x1fe, v40
  ec2c: v_lshrrev_b32_e32 v42, 18, v40
  ec30: v_lshrrev_b32_e32 v41, 9, v40
  ec34: v_and_b32_e32 v40, 1, v40
  ec38: v_subrev_nc_u32_e32 v37, 24, v37
  ec3c: v_add_nc_u32_e32 v36, v36, v38
  ec40: v_and_b32_e32 v44, 0x1fe, v42
  ec48: v_and_b32_e32 v38, 0x1fe, v41
  ec50: v_cmp_eq_u32_e32 vcc_lo, 1, v40
  ec54: v_cvt_f32_i32_e32 v37, v37
  ec58: v_and_b32_e32 v41, 1, v41
  ec5c: v_and_b32_e32 v42, 1, v42
  ec60: v_mul_lo_u32 v36, v36, v39
  ec68: v_cndmask_b32_e64 v40, 1.0, -1.0, vcc_lo
  ec70: v_exp_f32_e32 v37, v37
  ec74: v_cmp_eq_u32_e32 vcc_lo, 1, v41
  ec78: v_cvt_f32_u32_e32 v43, v43
  ec7c: v_cvt_f32_u32_e32 v38, v38
  ec80: v_cvt_f32_u32_e32 v39, v44
  ec84: s_mov_b32 s13, exec_lo
  ec88: v_add_nc_u32_e32 v36, 1, v36
  ec8c: s_mov_b32 s14, exec_lo
  ec90: v_mul_legacy_f32_e32 v45, v37, v30
  ec94: v_cndmask_b32_e64 v37, 1.0, -1.0, vcc_lo
  ec9c: v_cmp_eq_u32_e32 vcc_lo, 1, v42
  eca0: v_mul_legacy_f32_e32 v42, v45, v43
  eca4: v_mul_legacy_f32_e32 v43, v45, v38
  eca8: v_cndmask_b32_e64 v41, 1.0, -1.0, vcc_lo
  ecb0: v_mul_legacy_f32_e32 v30, v45, v39
  ecb4: v_fmac_f32_e32 v35, v42, v40
  ecb8: v_fmac_f32_e32 v34, v43, v37
  ecbc: v_fmac_f32_e32 v32, v30, v41
L_ecc0:
  ecc0: v_readfirstlane_b32 s8, v33
  ecc4: v_cmpx_eq_u32_e32 s8, v33
  ecc8: s_load_dwordx4 s[8:11], s[6:7], s8
  ecd0: s_waitcnt vmcnt(0), lgkmcnt(0)
  ecd4: s_nop 0
  ecd8: s_nop 0
  ecdc: s_nop 0
  ece0: buffer_load_format_x v30, v36, s[8:11], 0 idxen
  ece8: s_andn2_wrexec_b32 s14, s14
  ecec: s_cbranch_execnz -12                                 ; -> L_ecc0
  ecf0: s_mov_b32 exec_lo, s13
  ecf4: s_waitcnt vmcnt(0)
  ecf8: v_lshrrev_b32_e32 v33, 27, v30
  ecfc: v_and_b32_e32 v38, 0x1fe, v30
  ed04: v_lshrrev_b32_e32 v36, 9, v30
  ed08: v_lshrrev_b32_e32 v37, 18, v30
  ed0c: v_and_b32_e32 v30, 1, v30
  ed10: v_subrev_nc_u32_e32 v33, 24, v33
  ed14: v_cvt_f32_u32_e32 v38, v38
  ed18: v_and_b32_e32 v39, 0x1fe, v36
  ed20: v_and_b32_e32 v36, 1, v36
  ed24: v_cmp_eq_u32_e32 vcc_lo, 1, v30
  ed28: v_cvt_f32_i32_e32 v33, v33
  ed2c: v_and_b32_e32 v40, 0x1fe, v37
  ed34: v_cvt_f32_u32_e32 v39, v39
  ed38: v_and_b32_e32 v37, 1, v37
  ed3c: v_cndmask_b32_e64 v30, 1.0, -1.0, vcc_lo
  ed44: v_exp_f32_e32 v43, v33
  ed48: v_cmp_eq_u32_e32 vcc_lo, 1, v36
  ed4c: v_cvt_f32_u32_e32 v33, v40
  ed50: v_cndmask_b32_e64 v36, 1.0, -1.0, vcc_lo
  ed58: v_cmp_eq_u32_e32 vcc_lo, 1, v37
  ed5c: v_mul_legacy_f32_e32 v44, v43, v29
  ed60: v_mul_legacy_f32_e32 v41, v44, v38
  ed64: v_mul_legacy_f32_e32 v39, v44, v39
  ed68: v_mul_legacy_f32_e32 v29, v44, v33
  ed6c: v_fmac_f32_e32 v35, v41, v30
  ed70: v_cndmask_b32_e64 v30, 1.0, -1.0, vcc_lo
  ed78: v_fmac_f32_e32 v34, v39, v36
  ed7c: v_mul_legacy_f32_e32 v33, 0x41a00000, v35            ; 0x41a00000=20f
  ed84: v_fmac_f32_e32 v32, v29, v30
  ed88: v_mul_legacy_f32_e32 v29, 0x41a00000, v34            ; 0x41a00000=20f
  ed90: v_mul_legacy_f32_e32 v30, v33, v33
  ed94: v_mul_legacy_f32_e32 v32, 0x41a00000, v32            ; 0x41a00000=20f
  ed9c: v_fmac_f32_e32 v30, v29, v29
  eda0: v_fmac_f32_e32 v30, v32, v32
  eda4: v_sqrt_f32_e64 v32, v30 clamp
L_edac:
  edac: s_mov_b32 exec_lo, s2
  edb0: s_waitcnt vmcnt(0)
  edb4: v_and_b32_e32 v28, 23, v28
  edb8: v_cmp_eq_u32_e32 vcc_lo, 3, v28
  edbc: v_cndmask_b32_e64 v34, v32, 0, vcc_lo
  edc4: v_cndmask_b32_e64 v45, 0, 1, vcc_lo
  edcc: v_mov_b32_e32 v32, 0
L_edd0:
  edd0: s_mov_b32 exec_lo, s1
L_edd4:
  edd4: v_mul_f32_e32 v28, 0.15915494, v31
  edd8: v_cmp_ne_u32_e32 vcc_lo, 0, v45
  eddc: s_and_b32 s3, s84, exec_lo
  ede0: s_mov_b32 s1, exec_lo
  ede4: v_trunc_f32_e32 v28, v28
  ede8: s_and_b32 s2, vcc_lo, exec_lo
  edec: s_and_b32 s2, s2, s3
  edf0: v_fma_f32 v28, v31, 0.15915494, -v28
  edf8: s_bcnt1_i32_b32 s2, s2
  edfc: s_cselect_b32 s2, 1, 0
  ee00: v_cmp_ne_u32_e64 s36, s2, 0
  ee08: v_cos_f32_e32 v29, v28
  ee0c: v_sin_f32_e32 v28, v28
  ee10: v_rcp_f32_e32 v29, v29
  ee14: v_mul_f32_e32 v28, v28, v29
  ee18: v_mul_legacy_f32_e32 v37, v28, v7
  ee1c: v_mov_b32_e32 v28, -1
  ee20: v_max_f32_e32 v29, 0x3d4ccccd, v37                   ; 0x3d4ccccd=0.05f
  ee28: v_cmpx_le_f32_e32 v34, v29
  ee2c: s_cbranch_execz 6                                    ; -> L_ee48
  ee30: s_buffer_load_dword s2, s[44:47], 0xd4
  ee38: s_waitcnt lgkmcnt(0)
  ee3c: s_cmp_lg_u32 s2, 0
  ee40: s_cselect_b32 s2, -1, 0
  ee44: v_mov_b32_e32 v28, s2
L_ee48:
  ee48: s_mov_b32 exec_lo, s1
  ee4c: s_load_dwordx8 s[8:15], s[4:5], 0x680
  ee54: s_mov_b32 s3, 0x3c75c290                             ; 0x3c75c290=0.015f
  ee5c: s_and_b32 s6, s84, exec_lo
  ee60: s_waitcnt lgkmcnt(0)
  ee64: image_load v[29:31], [v1,v6], s[8:15] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  ee70: buffer_load_dwordx3 v[44:46], off, s[40:43], 0 offset:28
  ee78: buffer_load_dwordx3 v[47:49], off, s[40:43], 0 offset:16
  ee80: buffer_load_dwordx3 v[41:43], off, s[40:43], 0 offset:40
  ee88: v_nop
  ee8c: s_load_dwordx8 s[8:15], s[4:5], 0x320
  ee94: s_waitcnt lgkmcnt(0)
  ee98: image_load v33, [v1,v6], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  eea4: s_waitcnt vmcnt(4)
  eea8: v_mul_legacy_f32_e32 v29, 0x437f0000, v29            ; 0x437f0000=255f
  eeb0: v_mul_legacy_f32_e32 v30, 0x437f0000, v30            ; 0x437f0000=255f
  eeb8: v_mul_legacy_f32_e32 v31, 0x437f0000, v31            ; 0x437f0000=255f
  eec0: s_waitcnt vmcnt(2)
  eec4: v_fma_f32 v38, v9, v48, v49
  eecc: s_waitcnt vmcnt(1)
  eed0: v_fma_f32 v39, v9, v42, v43
  eed8: v_cvt_u32_f32_e32 v29, v29
  eedc: v_cvt_u32_f32_e32 v30, v30
  eee0: v_cvt_u32_f32_e32 v31, v31
  eee4: v_fmac_f32_e32 v38, v8, v47
  eee8: v_fmac_f32_e32 v39, v8, v41
  eeec: v_lshl_or_b32 v29, v30, 8, v29
  eef4: v_lshl_or_b32 v30, v31, 16, v29
  eefc: v_and_b32_e32 v29, 0xfff, v29
  ef04: v_bfe_u32 v30, v30, 12, 12
  ef0c: v_cvt_f32_u32_e32 v29, v29
  ef10: s_waitcnt vmcnt(0)
  ef14: v_and_b32_e32 v33, 7, v33
  ef18: v_cvt_f32_u32_e32 v30, v30
  ef1c: v_fma_f32 v29, 0x3a000801, v29, -1.0                 ; 0x3a000801=0.0004884005f
  ef28: v_cmp_eq_u32_e64 s2, 3, v33
  ef30: v_fma_f32 v30, 0x3a000801, v30, -1.0                 ; 0x3a000801=0.0004884005f
  ef3c: v_sub_f32_e64 v31, 1.0, |v29|
  ef44: v_cmp_le_f32_e64 s1, 0, v30
  ef4c: v_sub_f32_e64 v31, v31, |v30|
  ef54: v_max_f32_e64 v34, -v31, -v31 clamp
  ef5c: v_cndmask_b32_e64 v35, v34, -v34, s1
  ef64: v_cmp_le_f32_e64 s1, 0, v29
  ef6c: v_add_f32_e32 v30, v35, v30
  ef70: v_cndmask_b32_e64 v34, v34, -v34, s1
  ef78: v_fma_f32 v35, v9, v45, v46
  ef80: v_cmp_eq_u32_e64 s1, -1, v28
  ef88: v_mov_b32_dpp v9, v32 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  ef90: v_add_f32_e32 v29, v34, v29
  ef94: v_mul_legacy_f32_e32 v34, v30, v30
  ef98: v_fmac_f32_e32 v35, v8, v44
  ef9c: v_mov_b32_dpp v8, v32 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  efa4: v_fmac_f32_e32 v34, v29, v29
  efa8: v_fmac_f32_e32 v34, v31, v31
  efac: v_rsq_f32_e32 v36, v34
  efb0: v_mov_b32_dpp v34, v0 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  efb8: v_mul_legacy_f32_e32 v30, v30, v36
  efbc: v_mul_legacy_f32_e32 v29, v29, v36
  efc0: v_mul_legacy_f32_e32 v40, v35, v30
  efc4: v_mul_legacy_f32_e32 v30, v36, v31
  efc8: v_mov_b32_dpp v35, v0 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  efd0: v_mov_b32_dpp v36, v0 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  efd8: v_fmac_f32_e32 v40, v38, v29
  efdc: v_rcp_f32_e32 v38, v27
  efe0: v_mov_b32_dpp v29, v32 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  efe8: v_fmac_f32_e32 v40, v39, v30
  efec: v_cndmask_b32_e64 v30, 1.0, 0, s1
  eff4: v_cmp_le_f32_e64 s1, 0, v7
  effc: v_mov_b32_e32 v39, 0
  f000: v_sub_f32_e64 v31, 1.0, |v40|
  f008: v_mov_b32_dpp v27, v30 quad_perm:[3,2,1,0] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  f010: s_and_b32 s7, s1, exec_lo
  f014: v_mov_b32_dpp v33, v30 quad_perm:[2,3,0,1] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  f01c: v_mul_legacy_f32_e32 v40, v31, v31
  f020: v_mov_b32_dpp v31, v30 quad_perm:[1,0,3,2] row_mask:0xf bank_mask:0xf bound_ctrl:1 fi:1
  f028: v_fma_f32 v51, v40, s3, 0x3ca3d70a                   ; 0x3ca3d70a=0.02f
  f034: v_fma_f32 v50, 0x40a00000, v40, 1.0                  ; 0x40a00000=5f
  f040: s_and_b32 s3, s7, s6
  f044: v_mul_legacy_f32_e32 v40, v37, v38
  f048: v_cndmask_b32_e64 v37, v51, 0x3d0f5c29, s2           ; 0x3d0f5c29=0.035f
  f054: v_cndmask_b32_e64 v38, v50, 0x41200000, s2           ; 0x41200000=10f
  f060: s_bcnt1_i32_b32 s2, s3
  f064: s_cmp_lg_u32 s2, 0
  f068: s_cbranch_scc0 25                                    ; -> L_f0d0
  f06c: v_cvt_f32_ubyte0_e32 v39, s2
  f070: v_rcp_f32_e32 v40, v40
  f074: v_rcp_iflag_f32_e32 v39, v39
  f078: v_cndmask_b32_e64 v40, 0, v40, s1
  f080: s_or_saveexec_b32 s1, -1
  f084: s_and_b32 s2, s84, s1
  f088: v_cndmask_b32_e64 v2, 0, v40, s2
  f090: v_add_f32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  f098: v_add_f32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  f0a0: v_add_f32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  f0a8: v_add_f32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  f0b0: v_permlanex16_b32 v3, v2, 0, 0
  f0b8: v_add_f32_e32 v2, v3, v2
  f0bc: v_readlane_b32 s2, v2, 0
  f0c4: s_mov_b32 exec_lo, s1
  f0c8: v_mul_legacy_f32_e32 v39, s2, v39
  f0cc: v_rcp_f32_e32 v39, v39
L_f0d0:
  f0d0: v_cmp_eq_u32_e64 s1, -1, v28
  f0d8: s_or_b32 s2, s0, vcc_lo
  f0dc: v_mov_b32_e32 v66, 0
  f0e0: v_cndmask_b32_e64 v40, 2.0, 1.0, s2
  f0e8: v_mov_b32_e32 v70, v32
  f0ec: s_xor_b32 s1, s1, -1
  f0f0: s_and_saveexec_b32 s37, s1
  f0f4: s_cbranch_execz 0x13d                                ; -> L_f5ec
  f0f8: s_load_dwordx8 s[16:23], s[80:81], 0x100
  f100: v_cvt_f32_u32_e32 v50, v1
  f104: v_cvt_f32_u32_e32 v51, v6
  f108: s_buffer_load_dwordx4 s[28:31], s[40:43], 68
  f110: s_load_dwordx4 s[24:27], s[80:81], null
  f118: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  f120: v_add_f32_e32 v67, 0.5, v50
  f124: v_add_f32_e32 v68, 0.5, v51
  f128: s_movk_i32 s32, 0x92
  f12c: s_mov_b32 s33, 0xc00000
  f134: s_brev_b32 s34, 40
  f138: s_mov_b32 s35, 0
  f13c: v_mov_b32_e32 v66, 1.0
  f140: s_waitcnt lgkmcnt(0)
  f144: image_load v[50:51], [v1,v6], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  f150: v_rcp_f32_e32 v55, s28
  f154: s_buffer_load_dwordx4 s[24:27], s[24:27], 0x110
  f15c: v_rcp_f32_e32 v56, s29
  f160: s_waitcnt vmcnt(0)
  f164: v_add_f32_e32 v50, v50, v67
  f168: v_add_f32_e32 v51, v51, v68
  f16c: v_mul_legacy_f32_e32 v50, s30, v50
  f170: v_mul_legacy_f32_e32 v52, s31, v51
  f174: v_fma_f32 v53, s28, v50, -0.5
  f17c: v_fma_f32 v54, s29, v52, -0.5
  f184: v_fma_f32 v69, v50, 2.0, -1.0
  f18c: v_fma_f32 v50, v52, 2.0, -1.0
  f194: v_fma_f32 v73, s31, v51, v52
  f19c: v_floor_f32_e32 v57, v53
  f1a0: v_floor_f32_e32 v58, v54
  f1a4: v_fract_f32_e32 v53, v53
  f1a8: v_fract_f32_e32 v54, v54
  f1ac: v_cmp_lt_f32_e64 s2, |v50|, 1.0
  f1b4: v_add_f32_e32 v71, 1.0, v57
  f1b8: v_add_f32_e32 v72, 1.0, v58
  f1bc: v_cmp_lt_f32_e64 s1, |v69|, 1.0
  f1c4: v_mul_legacy_f32_e32 v59, v54, v53
  f1c8: v_mul_legacy_f32_e32 v55, v71, v55
  f1cc: v_mul_legacy_f32_e32 v56, v72, v56
  f1d0: s_and_b32 s1, s1, s2
  f1d4: image_gather4_lz v[74:77], [v55,v56], s[8:15], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  f1e0: v_sub_f32_e32 v56, 1.0, v54
  f1e4: v_sub_f32_e32 v55, 1.0, v53
  f1e8: v_mul_legacy_f32_e32 v61, v56, v53
  f1ec: v_mul_legacy_f32_e32 v52, v56, v55
  f1f0: v_mul_legacy_f32_e32 v55, v55, v54
  f1f4: s_waitcnt vmcnt(0)
  f1f8: v_cvt_f32_ubyte0_e32 v50, v77
  f1fc: v_cvt_f32_ubyte0_e32 v54, v75
  f200: v_cvt_f32_ubyte0_e32 v51, v76
  f204: v_cvt_f32_ubyte0_e32 v53, v74
  f208: v_bfe_u32 v63, v77, 8, 4
  f210: v_bfe_u32 v64, v76, 8, 4
  f218: v_mul_legacy_f32_e32 v54, 0x3b808081, v54            ; 0x3b808081=0.003921569f
  f220: v_mul_legacy_f32_e32 v58, 0x3b808081, v51            ; 0x3b808081=0.003921569f
  f228: v_bfe_u32 v62, v75, 8, 4
  f230: v_mul_legacy_f32_e32 v50, 0x3b808081, v50            ; 0x3b808081=0.003921569f
  f238: v_bfe_u32 v65, v74, 8, 4
  f240: v_mul_legacy_f32_e32 v70, 0x3b808081, v53            ; 0x3b808081=0.003921569f
  f248: v_cvt_f32_ubyte0_e32 v56, v63
  f24c: v_cvt_f32_ubyte0_e32 v60, v64
  f250: v_mul_legacy_f32_e32 v51, v50, v50
  f254: v_cvt_f32_ubyte0_e32 v53, v65
  f258: v_mul_legacy_f32_e32 v50, v70, v70
  f25c: v_cvt_f32_ubyte0_e32 v57, v62
  f260: v_mul_legacy_f32_e32 v58, v58, v58
  f264: v_mul_legacy_f32_e32 v54, v54, v54
  f268: v_mov_b32_e32 v70, v32
  f26c: s_waitcnt lgkmcnt(0)
  f270: s_and_saveexec_b32 s27, s1
  f274: s_cbranch_execz 0xdd                                 ; -> L_f5ec
  f278: s_load_dwordx8 s[8:15], s[80:81], 0xe0
  f280: v_mul_legacy_f32_e32 v66, s30, v71
  f284: v_mul_legacy_f32_e32 v70, s31, v72
  f288: v_add_f32_e32 v67, v67, v67
  f28c: v_max_f32_e32 v72, 1.0, v38
  f290: s_buffer_load_dword s1, s[40:43], 4
  f298: v_rcp_f32_e32 v71, s29
  f29c: v_cmp_ne_u32_e64 s6, 0, v64
  f2a4: v_fma_f32 v67, v67, s30, -1.0
  f2ac: v_cmp_ne_u32_e64 s2, 0, v65
  f2b4: s_waitcnt lgkmcnt(0)
  f2b8: image_gather4_lz v[74:77], [v66,v70], s[8:15], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  f2c4: v_nop
  f2c8: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  f2d0: v_add_f32_e32 v66, v68, v68
  f2d4: v_sub_f32_e32 v70, 1.0, v73
  f2d8: v_mov_b32_e32 v68, 0x40400000                        ; 0x40400000=3f
  f2e0: v_mul_legacy_f32_e32 v26, s1, v26
  f2e4: v_cmp_ne_u32_e64 s1, 0, v63
  f2ec: v_fma_f32 v66, -v66, s31, 1.0
  f2f4: v_cndmask_b32_e64 v68, 0x41900000, v68, s0           ; 0x41900000=18f
  f300: v_mul_legacy_f32_e32 v26, v26, v71
  f304: v_fma_f32 v48, v66, v48, v49
  f30c: v_fma_f32 v45, v66, v45, v46
  f314: v_fma_f32 v42, v66, v42, v43
  f31c: v_mul_f32_e32 v43, v72, v68
  f320: v_fmac_f32_e32 v48, v67, v47
  f324: v_fmac_f32_e32 v45, v67, v44
  f328: v_fmac_f32_e32 v42, v67, v41
  f32c: v_mul_legacy_f32_e32 v26, v43, v26
  f330: s_waitcnt lgkmcnt(0)
  f334: v_fma_f32 v49, s13, v70, s14
  f33c: v_fma_f32 v46, s9, v70, s10
  f344: v_fma_f32 v66, s17, v70, s18
  f34c: v_fmac_f32_e32 v49, s12, v69
  f350: v_fmac_f32_e32 v46, s8, v69
  f354: v_fmac_f32_e32 v66, s16, v69
  f358: v_cmp_ne_u32_e64 s8, 0, v62
  f360: s_waitcnt vmcnt(0)
  f364: v_mul_legacy_f32_e64 v68, v49, |v76|
  f36c: v_mul_legacy_f32_e64 v44, v49, |v77|
  f374: v_mul_legacy_f32_e64 v72, v49, |v74|
  f37c: v_mul_legacy_f32_e64 v49, v49, |v75|
  f384: v_mul_legacy_f32_e64 v67, v46, |v76|
  f38c: v_fma_f32 v68, v45, v14, -v68
  f394: v_mul_legacy_f32_e64 v41, v46, |v77|
  f39c: v_mul_legacy_f32_e64 v70, v46, |v74|
  f3a4: v_mul_legacy_f32_e64 v46, v46, |v75|
  f3ac: v_fma_f32 v44, v45, v14, -v44
  f3b4: v_fma_f32 v72, v45, v14, -v72
  f3bc: v_fma_f32 v45, v45, v14, -v49
  f3c4: v_mul_legacy_f32_e64 v69, v66, |v76|
  f3cc: v_add_f32_e32 v49, s21, v68
  f3d0: v_fma_f32 v67, v48, v14, -v67
  f3d8: v_mul_legacy_f32_e64 v47, v66, |v77|
  f3e0: v_mul_legacy_f32_e64 v73, v66, |v74|
  f3e8: v_fma_f32 v46, v48, v14, -v46
  f3f0: v_add_f32_e32 v45, s21, v45
  f3f4: v_mul_legacy_f32_e64 v66, v66, |v75|
  f3fc: v_fma_f32 v41, v48, v14, -v41
  f404: v_fma_f32 v70, v48, v14, -v70
  f40c: v_add_f32_e32 v48, s20, v67
  f410: v_add_f32_e32 v68, s21, v72
  f414: v_mul_legacy_f32_e64 v72, -s25, v49
  f41c: v_mul_legacy_f32_e32 v49, v49, v49
  f420: v_fma_f32 v69, v42, v14, -v69
  f428: v_add_f32_e32 v44, s21, v44
  f42c: v_fma_f32 v47, v42, v14, -v47
  f434: v_fma_f32 v73, v42, v14, -v73
  f43c: v_fma_f32 v42, v42, v14, -v66
  f444: v_mul_legacy_f32_e64 v74, -s25, v45
  f44c: v_add_f32_e32 v46, s20, v46
  f450: v_mul_legacy_f32_e32 v45, v45, v45
  f454: v_add_f32_e32 v66, s22, v69
  f458: v_fmac_f32_e64 v72, -s24, v48
  f460: v_fmac_f32_e32 v49, v48, v48
  f464: v_add_f32_e32 v67, s20, v70
  f468: v_mul_legacy_f32_e64 v70, -s25, v44
  f470: v_add_f32_e32 v41, s20, v41
  f474: v_mul_legacy_f32_e32 v44, v44, v44
  f478: v_add_f32_e32 v69, s22, v73
  f47c: v_mul_legacy_f32_e64 v73, -s25, v68
  f484: v_mul_legacy_f32_e32 v68, v68, v68
  f488: v_add_f32_e32 v42, s22, v42
  f48c: v_fmac_f32_e64 v74, -s24, v46
  f494: v_fmac_f32_e32 v45, v46, v46
  f498: v_add_f32_e32 v47, s22, v47
  f49c: v_fmac_f32_e64 v70, -s24, v41
  f4a4: v_fmac_f32_e32 v44, v41, v41
  f4a8: v_fmac_f32_e64 v72, -s26, v66
  f4b0: v_fmac_f32_e32 v49, v66, v66
  f4b4: v_fmac_f32_e64 v73, -s24, v67
  f4bc: v_fmac_f32_e32 v68, v67, v67
  f4c0: v_fmac_f32_e64 v74, -s26, v42
  f4c8: v_fmac_f32_e32 v45, v42, v42
  f4cc: v_fmac_f32_e64 v49, -v72, v72
  f4d4: v_fmac_f32_e64 v70, -s26, v47
  f4dc: v_fmac_f32_e32 v44, v47, v47
  f4e0: v_fmac_f32_e64 v73, -s26, v69
  f4e8: v_fmac_f32_e32 v68, v69, v69
  f4ec: v_fmac_f32_e64 v45, -v74, v74
  f4f4: v_sqrt_f32_e32 v41, v49
  f4f8: v_fmac_f32_e64 v44, -v70, v70
  f500: v_mov_b32_e32 v66, 1.0
  f504: v_fmac_f32_e64 v68, -v73, v73
  f50c: v_mov_b32_e32 v70, v32
  f510: v_sqrt_f32_e32 v47, v45
  f514: v_sqrt_f32_e32 v44, v44
  f518: v_cmp_lt_f32_e64 s9, v41, v26
  f520: v_sqrt_f32_e32 v45, v68
  f524: v_cmp_lt_f32_e64 s10, v47, v26
  f52c: s_and_b32 s6, s6, s9
  f530: v_cmp_lt_f32_e64 s7, v44, v26
  f538: v_cmp_lt_f32_e64 s3, v45, v26
  f540: v_cndmask_b32_e64 v26, 0, 1.0, s6
  f548: s_and_b32 s6, s8, s10
  f54c: s_and_b32 s1, s1, s7
  f550: v_cndmask_b32_e64 v42, 0, 1.0, s6
  f558: v_cndmask_b32_e64 v43, 0, 1.0, s1
  f560: s_and_b32 s1, s2, s3
  f564: v_mul_legacy_f32_e32 v41, v61, v26
  f568: v_cndmask_b32_e64 v44, 0, 1.0, s1
  f570: v_mul_legacy_f32_e32 v26, v59, v42
  f574: s_mov_b32 s1, exec_lo
  f578: v_fma_f32 v45, v52, v43, v41
  f580: v_mul_legacy_f32_e32 v43, v52, v43
  f584: v_fma_f32 v46, v55, v44, v26
  f58c: v_mul_legacy_f32_e32 v42, v55, v44
  f590: v_add_f32_e32 v44, v45, v46
  f594: v_cmpx_lt_f32_e32 0x38d1b717, v44                    ; 0x38d1b717=0.0001f
  f59c: s_cbranch_execz 19                                   ; -> L_f5ec
  f5a0: v_rcp_f32_e32 v44, v44
  f5a4: v_mul_legacy_f32_e32 v41, v44, v41
  f5a8: v_mul_legacy_f32_e32 v43, v44, v43
  f5ac: v_mul_legacy_f32_e32 v45, v44, v26
  f5b0: v_mul_legacy_f32_e32 v47, v44, v42
  f5b4: v_mul_legacy_f32_e32 v46, v60, v41
  f5b8: v_mul_legacy_f32_e32 v70, v58, v41
  f5bc: v_fmac_f32_e32 v46, v56, v43
  f5c0: v_fmac_f32_e32 v70, v51, v43
  f5c4: v_fmac_f32_e32 v46, v57, v45
  f5c8: v_fmac_f32_e32 v70, v54, v45
  f5cc: v_fmac_f32_e32 v46, v53, v47
  f5d0: v_fmac_f32_e32 v70, v50, v47
  f5d4: v_add_f32_e32 v41, 1.0, v46
  f5d8: v_min_f32_e32 v66, v41, v40
  f5dc: v_sub_f32_e32 v40, v32, v70
  f5e0: v_max_f32_e32 v26, 1.0, v66
  f5e4: v_rcp_f32_e32 v43, v26
  f5e8: v_fmac_f32_e32 v70, v43, v40
L_f5ec:
  f5ec: s_mov_b32 exec_lo, s37
  f5f0: s_load_dwordx8 s[24:31], s[80:81], 0x160
  f5f8: s_or_saveexec_b32 s1, -1
  f5fc: v_mov_b32_e32 v2, 0x7f800000
  f604: s_and_b32 s2, s84, s1
  f608: v_cndmask_b32_e64 v2, v2, v66, s2
  f610: v_min_f32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  f618: v_min_f32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  f620: v_min_f32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  f628: v_min_f32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  f630: v_permlanex16_b32 v3, v2, 0, 0
  f638: v_min_f32_e32 v2, v3, v2
  f63c: v_readlane_b32 s2, v2, 0
  f644: s_mov_b32 exec_lo, s1
  f648: v_max_f32_e64 v26, s2, 1.0
  f650: v_cmp_ne_u32_e64 s1, 0, v25
  f658: v_add_f32_e32 v25, v39, v39
  f65c: v_cmp_eq_u32_e64 s3, -1, v28
  f664: v_rcp_f32_e32 v26, v26
  f668: s_and_b32 s2, s1, s36
  f66c: s_and_saveexec_b32 s6, s84
  f670: s_cbranch_execz 42                                   ; -> L_f71c
  f674: v_cmp_le_f32_e64 s1, 0x39800000, v70                 ; 0x39800000=0.0002441406f
  f680: v_add_f32_e32 v42, 0.5, v66
  f684: v_cndmask_b32_e64 v40, 0, v70, s1
  f68c: s_or_b32 s1, s3, s2
  f690: v_cndmask_b32_e64 v25, v39, v25, s1
  f698: v_cvt_u32_f32_e32 v39, v42
  f69c: v_sqrt_f32_e32 v41, v40
  f6a0: v_readfirstlane_b32 s7, v40
  f6a4: v_cmp_eq_f32_e64 s1, 0, v40
  f6ac: v_max_f32_e32 v25, 2.0, v25
  f6b0: v_min_u32_e32 v39, 15, v39
  f6b4: v_cmp_eq_f32_e64 s2, s7, v40
  f6bc: v_mul_legacy_f32_e32 v25, v26, v25
  f6c0: v_fma_f32 v41, 0x437f0000, v41, 0.5                  ; 0x437f0000=255f
  f6cc: s_xor_b32 s2, s2, exec_lo
  f6d0: s_bcnt1_i32_b32 s2, s2
  f6d4: s_cselect_b32 s7, 0, 1
  f6d8: v_cvt_u32_f32_e32 v41, v41
  f6dc: v_cmp_ne_u32_e64 s77, s7, 0
  f6e4: v_cmp_eq_f32_e64 s2, 1.0, v40
  f6ec: v_readfirstlane_b32 s76, v25
  f6f0: v_lshl_or_b32 v39, v39, 8, v41
  f6f8: v_cndmask_b32_e64 v26, 0, 1, s77
  f700: v_mov_b32_e32 v40, v39
  f704: v_mov_b32_e32 v41, v39
  f708: v_mov_b32_e32 v42, v39
  f70c: s_waitcnt lgkmcnt(0)
  f710: image_store v[39:42], [v1,v6], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_f71c:
  f71c: s_mov_b32 exec_lo, s6
  f720: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  f728: s_load_dwordx8 s[8:15], s[4:5], 0x320
  f730: s_buffer_load_dwordx4 s[48:51], s[40:43], 4
  f738: s_waitcnt lgkmcnt(0)
  f73c: image_load v6, v[10:11], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  f744: image_load v25, v[10:11], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  f74c: v_add_f32_e64 v1, s50, 1.0
  f754: s_waitcnt vmcnt(1)
  f758: v_sub_f32_e32 v6, v1, v6
  f75c: s_waitcnt vmcnt(0)
  f760: v_lshrrev_b32_e32 v39, 6, v25
  f764: v_and_b32_e32 v40, 3, v25
  f768: v_and_b32_e32 v25, 7, v25
  f76c: v_rcp_f32_e32 v6, v6
  f770: v_and_b32_e32 v39, 1, v39
  f774: v_cmp_eq_u32_e64 s7, 1, v40
  f77c: v_cmp_eq_u32_e64 s6, 2, v25
  f784: v_cmp_eq_u32_e64 s8, 1, v39
  f78c: s_or_b32 s6, s7, s6
  f790: v_mul_legacy_f32_e32 v6, s49, v6
  f794: s_or_b32 s6, s8, s6
  f798: v_cndmask_b32_e64 v6, v6, -v6, s6
  f7a0: s_and_saveexec_b32 s50, s3
  f7a4: s_cbranch_execz 30                                   ; -> L_f820
  f7a8: v_rcp_f32_e64 v25, |v6|
  f7b0: s_mov_b32 s6, exec_lo
  f7b4: v_fma_f32 v39, -v14, v25, 1.0
  f7bc: v_mov_b32_e32 v25, -1
  f7c0: v_cmpx_gt_f32_e64 0x3ca3d70a, |v39|                  ; 0x3ca3d70a=0.02f
  f7cc: v_cmp_gt_f32_e64 s3, 0, v6
  f7d4: v_cndmask_b32_e64 v39, 0, -1, s0
  f7dc: v_cndmask_b32_e64 v25, 0, -1, s3
  f7e4: v_cmp_lt_f32_e64 s3, 0, v6
  f7ec: v_add_co_ci_u32_e64 v25, s3, 0, v25, s3
  f7f4: v_cmp_lt_f32_e64 s3, 0, v0
  f7fc: v_add_co_ci_u32_e64 v39, s3, 0, v39, s3
  f804: v_cmp_ne_u32_e64 s3, v25, v39
  f80c: v_cndmask_b32_e64 v25, 0, -1, s3
  f814: s_mov_b32 exec_lo, s6
  f818: v_mov_b32_e32 v39, 0
  f81c: v_mov_b32_e32 v52, v32
L_f820:
  f820: s_andn2_b32 exec_lo, s50, exec_lo
  f824: s_cbranch_execz 0x151                                ; -> L_fd6c
  f828: s_load_dwordx8 s[16:23], s[80:81], 0x100
  f830: v_cvt_f32_u32_e32 v39, v11
  f834: s_buffer_load_dwordx4 s[60:63], s[40:43], 68
  f83c: s_load_dwordx4 s[32:35], s[80:81], null
  f844: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  f84c: v_cvt_f32_u32_e32 v25, v10
  f850: v_add_f32_e32 v55, 0.5, v39
  f854: s_movk_i32 s56, 0x92
  f858: s_mov_b32 s57, 0xc00000
  f860: s_brev_b32 s58, 40
  f864: v_add_f32_e32 v53, 0.5, v25
  f868: s_mov_b32 s59, 0
  f86c: v_mov_b32_e32 v51, -1
  f870: s_waitcnt lgkmcnt(0)
  f874: image_load v[39:40], v[10:11], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  f87c: v_rcp_f32_e32 v44, s61
  f880: s_buffer_load_dwordx4 s[52:55], s[32:35], 0x110
  f888: s_waitcnt vmcnt(0)
  f88c: v_add_f32_e32 v25, v39, v53
  f890: v_add_f32_e32 v40, v40, v55
  f894: v_rcp_f32_e32 v39, s60
  f898: v_mul_legacy_f32_e32 v25, s62, v25
  f89c: v_mul_legacy_f32_e32 v41, s63, v40
  f8a0: v_fma_f32 v42, s60, v25, -0.5
  f8a8: v_fma_f32 v43, s61, v41, -0.5
  f8b0: v_fma_f32 v54, v25, 2.0, -1.0
  f8b8: v_fma_f32 v25, v41, 2.0, -1.0
  f8c0: v_fma_f32 v60, s63, v40, v41
  f8c8: v_floor_f32_e32 v45, v42
  f8cc: v_floor_f32_e32 v46, v43
  f8d0: v_fract_f32_e32 v43, v43
  f8d4: v_fract_f32_e32 v42, v42
  f8d8: v_cmp_lt_f32_e64 s6, |v25|, 1.0
  f8e0: v_add_f32_e32 v59, 1.0, v45
  f8e4: v_add_f32_e32 v58, 1.0, v46
  f8e8: v_sub_f32_e32 v47, 1.0, v43
  f8ec: v_cmp_lt_f32_e64 s3, |v54|, 1.0
  f8f4: v_mul_legacy_f32_e32 v45, v59, v39
  f8f8: v_mul_legacy_f32_e32 v46, v58, v44
  f8fc: v_sub_f32_e32 v44, 1.0, v42
  f900: v_mul_legacy_f32_e32 v49, v47, v42
  f904: v_mov_b32_e32 v39, 1.0
  f908: s_and_b32 s3, s3, s6
  f90c: image_gather4_lz v[62:65], v[45:46], s[8:15], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  f914: v_mul_legacy_f32_e32 v45, v43, v42
  f918: v_mul_legacy_f32_e32 v40, v47, v44
  f91c: v_mul_legacy_f32_e32 v44, v44, v43
  f920: s_waitcnt vmcnt(0)
  f924: v_cvt_f32_ubyte0_e32 v25, v65
  f928: v_cvt_f32_ubyte0_e32 v41, v64
  f92c: v_cvt_f32_ubyte0_e32 v42, v62
  f930: v_cvt_f32_ubyte0_e32 v43, v63
  f934: v_bfe_u32 v61, v64, 8, 4
  f93c: v_mul_legacy_f32_e32 v46, 0x3b808081, v25            ; 0x3b808081=0.003921569f
  f944: v_bfe_u32 v57, v62, 8, 4
  f94c: v_bfe_u32 v62, v63, 8, 4
  f954: v_mul_legacy_f32_e32 v47, 0x3b808081, v41            ; 0x3b808081=0.003921569f
  f95c: v_bfe_u32 v56, v65, 8, 4
  f964: v_mul_legacy_f32_e32 v52, 0x3b808081, v42            ; 0x3b808081=0.003921569f
  f96c: v_mul_legacy_f32_e32 v63, 0x3b808081, v43            ; 0x3b808081=0.003921569f
  f974: v_cvt_f32_ubyte0_e32 v48, v61
  f978: v_mul_legacy_f32_e32 v50, v47, v47
  f97c: v_cvt_f32_ubyte0_e32 v41, v56
  f980: v_mul_legacy_f32_e32 v43, v52, v52
  f984: v_cvt_f32_ubyte0_e32 v25, v57
  f988: v_cvt_f32_ubyte0_e32 v42, v62
  f98c: v_mul_legacy_f32_e32 v46, v46, v46
  f990: v_mul_legacy_f32_e32 v47, v63, v63
  f994: v_mov_b32_e32 v52, v32
  f998: s_and_saveexec_b32 s51, s3
  f99c: s_cbranch_execz 0xe0                                 ; -> L_fd20
  f9a0: s_load_dwordx8 s[32:39], s[80:81], 0xe0
  f9a8: v_mul_legacy_f32_e32 v39, s62, v59
  f9ac: v_mul_legacy_f32_e32 v51, s63, v58
  f9b0: v_add_f32_e64 v58, s48, s48
  f9b8: v_mov_b32_e32 v59, 0x40400000                        ; 0x40400000=3f
  f9c0: v_cmp_gt_f32_e64 s3, 0, v6
  f9c8: v_add_f32_e32 v52, v55, v55
  f9cc: v_sub_f32_e32 v55, 1.0, v60
  f9d0: v_mul_legacy_f32_e64 v64, |v6|, v58
  f9d8: v_cmp_ne_u32_e64 s6, 0, v61
  f9e0: v_cndmask_b32_e64 v66, 0x41900000, v59, s3           ; 0x41900000=18f
  f9ec: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  f9f4: s_buffer_load_dwordx4 s[68:71], s[40:43], 16
  f9fc: s_buffer_load_dwordx4 s[72:75], s[40:43], 28
  fa04: s_buffer_load_dwordx4 s[64:67], s[40:43], 40
  fa0c: v_rcp_f32_e32 v63, s61
  fa10: v_add_f32_e32 v53, v53, v53
  fa14: v_fma_f32 v52, -v52, s63, 1.0
  fa1c: v_cmp_ne_u32_e64 s3, 0, v62
  fa24: v_max_f32_e32 v65, 1.0, v38
  fa28: s_waitcnt lgkmcnt(0)
  fa2c: image_gather4_lz v[58:61], [v39,v51], s[32:39], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  fa38: v_fma_f32 v53, v53, s62, -1.0
  fa40: v_cmp_ne_u32_e64 s7, 0, v57
  fa48: v_mov_b32_e32 v39, 1.0
  fa4c: v_mul_legacy_f32_e32 v51, v64, v63
  fa50: v_fma_f32 v62, s13, v55, s14
  fa58: v_fma_f32 v63, s9, v55, s10
  fa60: v_fma_f32 v55, s17, v55, s18
  fa68: v_fma_f32 v64, v52, s73, s74
  fa70: v_fma_f32 v67, v52, s69, s70
  fa78: v_fmac_f32_e32 v62, s12, v54
  fa7c: v_fmac_f32_e32 v63, s8, v54
  fa80: v_fma_f32 v52, v52, s65, s66
  fa88: v_fmac_f32_e32 v55, s16, v54
  fa8c: v_mul_f32_e32 v54, v65, v66
  fa90: v_fmac_f32_e32 v64, s72, v53
  fa94: v_fmac_f32_e32 v67, s68, v53
  fa98: v_fmac_f32_e32 v52, s64, v53
  fa9c: v_cmp_ne_u32_e64 s8, 0, v56
  faa4: v_mul_legacy_f32_e32 v53, v54, v51
  faa8: v_mov_b32_e32 v51, -1
  faac: s_waitcnt vmcnt(0)
  fab0: v_mul_legacy_f32_e64 v54, v62, |v60|
  fab8: v_mul_legacy_f32_e64 v68, v62, |v59|
  fac0: v_mul_legacy_f32_e64 v57, v62, |v61|
  fac8: v_mul_legacy_f32_e64 v65, v63, |v60|
  fad0: v_mul_legacy_f32_e64 v62, v62, |v58|
  fad8: v_fma_f32 v54, v64, |v6|, -v54
  fae0: v_fma_f32 v68, v64, |v6|, -v68
  fae8: v_mul_legacy_f32_e64 v69, v63, |v59|
  faf0: v_mul_legacy_f32_e64 v56, v63, |v61|
  faf8: v_fma_f32 v57, v64, |v6|, -v57
  fb00: v_fma_f32 v62, v64, |v6|, -v62
  fb08: v_mul_legacy_f32_e64 v60, v55, |v60|
  fb10: v_fma_f32 v65, v67, |v6|, -v65
  fb18: v_mul_legacy_f32_e64 v59, v55, |v59|
  fb20: v_add_f32_e32 v54, s21, v54
  fb24: v_fma_f32 v64, v67, |v6|, -v69
  fb2c: v_mul_legacy_f32_e64 v63, v63, |v58|
  fb34: v_add_f32_e32 v68, s21, v68
  fb38: v_mul_legacy_f32_e64 v61, v55, |v61|
  fb40: v_fma_f32 v56, v67, |v6|, -v56
  fb48: v_add_f32_e32 v57, s21, v57
  fb4c: v_fma_f32 v60, v52, |v6|, -v60
  fb54: v_fma_f32 v59, v52, |v6|, -v59
  fb5c: v_mul_legacy_f32_e64 v69, -s53, v54
  fb64: v_add_f32_e32 v65, s20, v65
  fb68: v_mul_legacy_f32_e32 v54, v54, v54
  fb6c: v_mul_legacy_f32_e64 v55, v55, |v58|
  fb74: v_fma_f32 v58, v67, |v6|, -v63
  fb7c: v_add_f32_e32 v63, s20, v64
  fb80: v_mul_legacy_f32_e64 v64, -s53, v68
  fb88: v_mul_legacy_f32_e32 v67, v68, v68
  fb8c: v_add_f32_e32 v62, s21, v62
  fb90: v_fma_f32 v61, v52, |v6|, -v61
  fb98: v_mul_legacy_f32_e64 v66, -s53, v57
  fba0: v_add_f32_e32 v56, s20, v56
  fba4: v_mul_legacy_f32_e32 v57, v57, v57
  fba8: v_fma_f32 v52, v52, |v6|, -v55
  fbb0: v_add_f32_e32 v55, s20, v58
  fbb4: v_mul_legacy_f32_e64 v58, -s53, v62
  fbbc: v_mul_legacy_f32_e32 v62, v62, v62
  fbc0: v_add_f32_e32 v60, s22, v60
  fbc4: v_fmac_f32_e64 v69, -s52, v65
  fbcc: v_fmac_f32_e32 v54, v65, v65
  fbd0: v_add_f32_e32 v59, s22, v59
  fbd4: v_fmac_f32_e64 v64, -s52, v63
  fbdc: v_fmac_f32_e32 v67, v63, v63
  fbe0: v_add_f32_e32 v61, s22, v61
  fbe4: v_fmac_f32_e64 v66, -s52, v56
  fbec: v_fmac_f32_e32 v57, v56, v56
  fbf0: v_fmac_f32_e64 v69, -s54, v60
  fbf8: v_fmac_f32_e32 v54, v60, v60
  fbfc: v_add_f32_e32 v52, s22, v52
  fc00: v_fmac_f32_e64 v58, -s52, v55
  fc08: v_fmac_f32_e32 v62, v55, v55
  fc0c: v_fmac_f32_e64 v64, -s54, v59
  fc14: v_fmac_f32_e32 v67, v59, v59
  fc18: v_fmac_f32_e64 v66, -s54, v61
  fc20: v_fmac_f32_e32 v57, v61, v61
  fc24: v_fmac_f32_e64 v58, -s54, v52
  fc2c: v_fmac_f32_e32 v62, v52, v52
  fc30: v_fmac_f32_e64 v54, -v69, v69
  fc38: v_fmac_f32_e64 v67, -v64, v64
  fc40: v_fmac_f32_e64 v57, -v66, v66
  fc48: v_fmac_f32_e64 v62, -v58, v58
  fc50: v_sqrt_f32_e32 v52, v54
  fc54: v_sqrt_f32_e32 v54, v67
  fc58: v_sqrt_f32_e32 v55, v57
  fc5c: v_cmp_lt_f32_e64 s12, v52, v53
  fc64: v_sqrt_f32_e32 v56, v62
  fc68: v_cmp_lt_f32_e64 s11, v54, v53
  fc70: s_and_b32 s6, s6, s12
  fc74: v_cndmask_b32_e64 v52, 0, 1.0, s6
  fc7c: v_cmp_lt_f32_e64 s10, v55, v53
  fc84: s_and_b32 s3, s3, s11
  fc88: v_mul_legacy_f32_e32 v49, v49, v52
  fc8c: v_cmp_lt_f32_e64 s9, v56, v53
  fc94: v_cndmask_b32_e64 v53, 0, 1.0, s3
  fc9c: s_and_b32 s3, s8, s10
  fca0: v_cndmask_b32_e64 v54, 0, 1.0, s3
  fca8: s_and_b32 s3, s7, s9
  fcac: v_mul_legacy_f32_e32 v45, v45, v53
  fcb0: v_cndmask_b32_e64 v55, 0, 1.0, s3
  fcb8: s_mov_b32 s3, exec_lo
  fcbc: v_fma_f32 v52, v40, v54, v49
  fcc4: v_mul_legacy_f32_e32 v53, v40, v54
  fcc8: v_fma_f32 v56, v44, v55, v45
  fcd0: v_mul_legacy_f32_e32 v40, v44, v55
  fcd4: v_add_f32_e32 v44, v52, v56
  fcd8: v_mov_b32_e32 v52, v32
  fcdc: v_cmpx_lt_f32_e32 0x38d1b717, v44                    ; 0x38d1b717=0.0001f
  fce4: s_cbranch_execz 14                                   ; -> L_fd20
  fce8: v_rcp_f32_e32 v44, v44
  fcec: v_mul_legacy_f32_e32 v49, v44, v49
  fcf0: v_mul_legacy_f32_e32 v51, v44, v53
  fcf4: v_mul_legacy_f32_e32 v45, v44, v45
  fcf8: v_mul_legacy_f32_e32 v39, v48, v49
  fcfc: v_mul_legacy_f32_e32 v52, v50, v49
  fd00: v_fmac_f32_e32 v39, v41, v51
  fd04: v_fmac_f32_e32 v52, v46, v51
  fd08: v_mul_legacy_f32_e32 v46, v44, v40
  fd0c: v_mov_b32_e32 v51, 0
  fd10: v_fmac_f32_e32 v39, v42, v45
  fd14: v_fmac_f32_e32 v52, v47, v45
  fd18: v_fmac_f32_e32 v39, v25, v46
  fd1c: v_fmac_f32_e32 v52, v43, v46
L_fd20:
  fd20: s_mov_b32 exec_lo, s51
  fd24: v_cmp_eq_u32_e64 s3, -1, v51
  fd2c: v_cndmask_b32_e64 v25, 0, 1, s3
  fd34: s_and_saveexec_b32 s6, s3
  fd38: v_rcp_f32_e64 v40, |v6|
  fd40: v_fma_f32 v40, -v14, v40, 1.0
  fd48: v_cmp_ge_f32_e64 s3, |v40|, v37
  fd50: v_cndmask_b32_e64 v25, 0, v25, s3
  fd58: s_mov_b32 exec_lo, s6
  fd5c: v_cmp_ne_u32_e64 s3, 0, v25
  fd64: v_cndmask_b32_e64 v25, 0, -1, s3
L_fd6c:
  fd6c: s_mov_b32 exec_lo, s50
  fd70: s_mov_b32 s3, exec_lo
  fd74: v_cmpx_eq_u32_e32 -1, v25
  fd78: s_cbranch_execz 65                                   ; -> L_fe80
  fd7c: v_rcp_f32_e64 v25, |v35|
  fd84: v_mul_legacy_f32_e32 v52, 0x3e800000, v29            ; 0x3e800000=0.25f
  fd8c: v_rcp_f32_e32 v39, v14
  fd90: v_fmac_f32_e32 v52, 0x3e800000, v32                  ; 0x3e800000=0.25f
  fd98: v_rcp_f32_e64 v41, |v36|
  fda0: v_fma_f32 v25, -|v6|, v25, 1.0
  fda8: v_fmac_f32_e32 v52, 0x3e800000, v9                   ; 0x3e800000=0.25f
  fdb0: v_rcp_f32_e64 v40, |v34|
  fdb8: v_fma_f32 v39, -|v6|, v39, 1.0
  fdc0: v_cmp_gt_f32_e64 s7, 0x3ccccccd, |v25|               ; 0x3ccccccd=0.025f
  fdcc: v_fmac_f32_e32 v52, 0x3e800000, v8                   ; 0x3e800000=0.25f
  fdd4: v_fma_f32 v41, -|v6|, v41, 1.0
  fddc: v_cmp_gt_f32_e64 s6, 0x3ccccccd, |v39|               ; 0x3ccccccd=0.025f
  fde8: v_mov_b32_e32 v39, 0
  fdec: v_fma_f32 v6, -|v6|, v40, 1.0
  fdf4: v_cmp_gt_f32_e64 s9, 0x3ccccccd, |v41|               ; 0x3ccccccd=0.025f
  fe00: s_or_b32 s10, s6, s7
  fe04: v_cndmask_b32_e64 v41, 0, 1.0, s7
  fe0c: v_cndmask_b32_e64 v40, 0, 1.0, s6
  fe14: v_cmp_gt_f32_e64 s8, 0x3ccccccd, |v6|                ; 0x3ccccccd=0.025f
  fe20: v_cndmask_b32_e64 v25, 0, 1.0, s9
  fe28: v_cndmask_b32_e64 v6, 0, 1.0, s8
  fe30: s_or_b32 s6, s10, s8
  fe34: s_or_b32 s6, s6, s9
  fe38: s_and_saveexec_b32 s6, s6
  fe3c: s_cbranch_execz 16                                   ; -> L_fe80
  fe40: v_add_f32_e32 v39, v40, v41
  fe44: v_add_f32_e32 v42, v6, v25
  fe48: v_add_f32_e32 v39, v39, v42
  fe4c: v_rcp_f32_e32 v43, v39
  fe50: v_mul_legacy_f32_e32 v46, v43, v41
  fe54: v_mul_legacy_f32_e32 v41, v43, v40
  fe58: v_mul_legacy_f32_e32 v42, v43, v25
  fe5c: v_mul_legacy_f32_e32 v6, v43, v6
  fe60: v_mul_legacy_f32_e32 v52, v29, v46
  fe64: v_mul_legacy_f32_e32 v39, v31, v46
  fe68: v_fmac_f32_e32 v52, v32, v41
  fe6c: v_fmac_f32_e32 v39, v30, v41
  fe70: v_fmac_f32_e32 v52, v9, v42
  fe74: v_fmac_f32_e32 v39, v33, v42
  fe78: v_fmac_f32_e32 v52, v8, v6
  fe7c: v_fmac_f32_e32 v39, v27, v6
L_fe80:
  fe80: s_mov_b32 exec_lo, s3
  fe84: v_cmp_le_f32_e64 s3, 0x39800000, v52                 ; 0x39800000=0.0002441406f
  fe90: s_and_b32 s6, s84, exec_lo
  fe94: v_mov_b32_e32 v41, 0
  fe98: v_cndmask_b32_e64 v40, 0, v52, s3
  fea0: s_and_b32 s3, s84, exec_lo
  fea4: s_ff1_i32_b32 s3, s3
  fea8: v_readlane_b32 s3, v40, s3
  feb0: v_cmp_eq_f32_e64 s3, s3, v40
  feb8: s_and_b32 s3, s3, s6
  febc: s_xor_b32 s3, s3, s6
  fec0: s_bcnt1_i32_b32 s3, s3
  fec4: s_cbranch_scc1 14                                    ; -> L_ff00
  fec8: v_cmp_eq_f32_e64 s6, 0, v40
  fed0: v_cmp_eq_f32_e64 s3, 1.0, v40
  fed8: s_and_b32 s7, s1, s77
  fedc: s_and_b32 s1, s2, s77
  fee0: v_mov_b32_e32 v41, v26
  fee4: s_and_b32 s2, s7, s6
  fee8: s_and_b32 s1, s1, s3
  feec: v_cndmask_b32_e64 v6, 0, 1, s2
  fef4: v_cndmask_b32_e64 v25, 0, 1, s1
  fefc: s_branch 2                                           ; -> L_ff08
L_ff00:
  ff00: v_mov_b32_e32 v6, 0
  ff04: v_mov_b32_e32 v25, v6
L_ff08:
  ff08: s_and_saveexec_b32 s1, s84
  ff0c: s_cbranch_execz 16                                   ; -> L_ff50
  ff10: v_sqrt_f32_e32 v26, v40
  ff14: v_add_f32_e32 v39, 0.5, v39
  ff18: v_readfirstlane_b32 s77, v41
  ff1c: v_cvt_u32_f32_e32 v39, v39
  ff20: v_fma_f32 v26, 0x437f0000, v26, 0.5                  ; 0x437f0000=255f
  ff2c: v_min_u32_e32 v39, 15, v39
  ff30: v_cvt_u32_f32_e32 v26, v26
  ff34: v_lshl_or_b32 v42, v39, 8, v26
  ff3c: v_mov_b32_e32 v43, v42
  ff40: v_mov_b32_e32 v44, v42
  ff44: v_mov_b32_e32 v45, v42
  ff48: image_store v[42:45], v[10:11], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_ff50:
  ff50: s_mov_b32 exec_lo, s1
  ff54: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  ff5c: s_load_dwordx8 s[8:15], s[4:5], 0x320
  ff64: s_mov_b32 s50, exec_lo
  ff68: s_waitcnt lgkmcnt(0)
  ff6c: image_load v10, v[23:24], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  ff74: image_load v11, v[23:24], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  ff7c: s_waitcnt vmcnt(1)
  ff80: v_sub_f32_e32 v10, v1, v10
  ff84: s_waitcnt vmcnt(0)
  ff88: v_lshrrev_b32_e32 v26, 6, v11
  ff8c: v_and_b32_e32 v39, 3, v11
  ff90: v_and_b32_e32 v11, 7, v11
  ff94: v_rcp_f32_e32 v10, v10
  ff98: v_and_b32_e32 v26, 1, v26
  ff9c: v_cmp_eq_u32_e64 s2, 1, v39
  ffa4: v_cmp_eq_u32_e64 s1, 2, v11
  ffac: v_cmp_eq_u32_e64 s3, 1, v26
  ffb4: s_or_b32 s1, s2, s1
  ffb8: v_mul_legacy_f32_e32 v10, s49, v10
  ffbc: s_or_b32 s1, s3, s1
  ffc0: v_cndmask_b32_e64 v10, v10, -v10, s1
  ffc8: v_cmpx_eq_u32_e32 -1, v28
  ffcc: s_cbranch_execz 30                                   ; -> L_10048
  ffd0: v_rcp_f32_e64 v11, |v10|
  ffd8: v_mov_b32_e32 v26, -1
  ffdc: s_mov_b32 s2, exec_lo
  ffe0: v_fma_f32 v11, -v14, v11, 1.0
  ffe8: v_cmpx_gt_f32_e64 0x3ca3d70a, |v11|                  ; 0x3ca3d70a=0.02f
  fff4: v_cmp_gt_f32_e64 s1, 0, v10
  fffc: v_cndmask_b32_e64 v26, 0, -1, s0
  10004: v_cndmask_b32_e64 v11, 0, -1, s1
  1000c: v_cmp_lt_f32_e64 s1, 0, v10
  10014: v_add_co_ci_u32_e64 v11, s1, 0, v11, s1
  1001c: v_cmp_lt_f32_e64 s1, 0, v0
  10024: v_add_co_ci_u32_e64 v26, s1, 0, v26, s1
  1002c: v_cmp_ne_u32_e64 s1, v11, v26
  10034: v_cndmask_b32_e64 v26, 0, -1, s1
  1003c: s_mov_b32 exec_lo, s2
  10040: v_mov_b32_e32 v11, 0
  10044: v_mov_b32_e32 v51, v32
L_10048:
  10048: s_andn2_b32 exec_lo, s50, exec_lo
  1004c: s_cbranch_execz 0x151                                ; -> L_10594
  10050: s_load_dwordx8 s[16:23], s[80:81], 0x100
  10058: s_buffer_load_dwordx4 s[60:63], s[40:43], 68
  10060: s_load_dwordx4 s[32:35], s[80:81], null
  10068: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  10070: v_cvt_f32_u32_e32 v11, v23
  10074: v_cvt_f32_u32_e32 v26, v24
  10078: s_movk_i32 s56, 0x92
  1007c: s_mov_b32 s57, 0xc00000
  10084: s_brev_b32 s58, 40
  10088: v_add_f32_e32 v52, 0.5, v11
  1008c: v_add_f32_e32 v54, 0.5, v26
  10090: s_mov_b32 s59, 0
  10094: v_mov_b32_e32 v50, -1
  10098: s_waitcnt lgkmcnt(0)
  1009c: image_load v[39:40], v[23:24], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  100a4: v_rcp_f32_e32 v43, s61
  100a8: s_buffer_load_dwordx4 s[52:55], s[32:35], 0x110
  100b0: s_waitcnt vmcnt(0)
  100b4: v_add_f32_e32 v11, v39, v52
  100b8: v_add_f32_e32 v26, v40, v54
  100bc: v_mul_legacy_f32_e32 v39, s62, v11
  100c0: v_mul_legacy_f32_e32 v40, s63, v26
  100c4: v_rcp_f32_e32 v11, s60
  100c8: v_fma_f32 v41, s60, v39, -0.5
  100d0: v_fma_f32 v42, s61, v40, -0.5
  100d8: v_fma_f32 v53, v39, 2.0, -1.0
  100e0: v_fma_f32 v39, v40, 2.0, -1.0
  100e8: v_fma_f32 v59, s63, v26, v40
  100f0: v_floor_f32_e32 v44, v41
  100f4: v_floor_f32_e32 v45, v42
  100f8: v_fract_f32_e32 v42, v42
  100fc: v_fract_f32_e32 v41, v41
  10100: v_cmp_lt_f32_e64 s2, |v39|, 1.0
  10108: v_add_f32_e32 v58, 1.0, v44
  1010c: v_add_f32_e32 v57, 1.0, v45
  10110: v_sub_f32_e32 v46, 1.0, v42
  10114: v_cmp_lt_f32_e64 s1, |v53|, 1.0
  1011c: v_mul_legacy_f32_e32 v44, v58, v11
  10120: v_mul_legacy_f32_e32 v45, v57, v43
  10124: v_sub_f32_e32 v43, 1.0, v41
  10128: v_mul_legacy_f32_e32 v48, v46, v41
  1012c: v_mov_b32_e32 v11, 1.0
  10130: s_and_b32 s1, s1, s2
  10134: image_gather4_lz v[61:64], v[44:45], s[8:15], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1013c: v_mul_legacy_f32_e32 v44, v42, v41
  10140: v_mul_legacy_f32_e32 v39, v46, v43
  10144: v_mul_legacy_f32_e32 v43, v43, v42
  10148: s_waitcnt vmcnt(0)
  1014c: v_cvt_f32_ubyte0_e32 v26, v64
  10150: v_cvt_f32_ubyte0_e32 v40, v63
  10154: v_cvt_f32_ubyte0_e32 v41, v61
  10158: v_cvt_f32_ubyte0_e32 v42, v62
  1015c: v_bfe_u32 v60, v63, 8, 4
  10164: v_mul_legacy_f32_e32 v45, 0x3b808081, v26            ; 0x3b808081=0.003921569f
  1016c: v_bfe_u32 v56, v61, 8, 4
  10174: v_bfe_u32 v61, v62, 8, 4
  1017c: v_mul_legacy_f32_e32 v46, 0x3b808081, v40            ; 0x3b808081=0.003921569f
  10184: v_bfe_u32 v55, v64, 8, 4
  1018c: v_mul_legacy_f32_e32 v51, 0x3b808081, v41            ; 0x3b808081=0.003921569f
  10194: v_mul_legacy_f32_e32 v62, 0x3b808081, v42            ; 0x3b808081=0.003921569f
  1019c: v_cvt_f32_ubyte0_e32 v47, v60
  101a0: v_mul_legacy_f32_e32 v49, v46, v46
  101a4: v_cvt_f32_ubyte0_e32 v40, v55
  101a8: v_mul_legacy_f32_e32 v42, v51, v51
  101ac: v_cvt_f32_ubyte0_e32 v26, v56
  101b0: v_cvt_f32_ubyte0_e32 v41, v61
  101b4: v_mul_legacy_f32_e32 v45, v45, v45
  101b8: v_mul_legacy_f32_e32 v46, v62, v62
  101bc: v_mov_b32_e32 v51, v32
  101c0: s_and_saveexec_b32 s51, s1
  101c4: s_cbranch_execz 0xe0                                 ; -> L_10548
  101c8: s_load_dwordx8 s[32:39], s[80:81], 0xe0
  101d0: v_mul_legacy_f32_e32 v11, s62, v58
  101d4: v_mul_legacy_f32_e32 v50, s63, v57
  101d8: v_add_f32_e64 v57, s48, s48
  101e0: v_mov_b32_e32 v58, 0x40400000                        ; 0x40400000=3f
  101e8: v_cmp_gt_f32_e64 s1, 0, v10
  101f0: v_add_f32_e32 v51, v54, v54
  101f4: v_sub_f32_e32 v54, 1.0, v59
  101f8: v_mul_legacy_f32_e64 v63, |v10|, v57
  10200: v_cmp_ne_u32_e64 s2, 0, v60
  10208: v_cndmask_b32_e64 v65, 0x41900000, v58, s1           ; 0x41900000=18f
  10214: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  1021c: s_buffer_load_dwordx4 s[68:71], s[40:43], 16
  10224: s_buffer_load_dwordx4 s[72:75], s[40:43], 28
  1022c: s_buffer_load_dwordx4 s[64:67], s[40:43], 40
  10234: v_rcp_f32_e32 v62, s61
  10238: v_add_f32_e32 v52, v52, v52
  1023c: v_fma_f32 v51, -v51, s63, 1.0
  10244: v_cmp_ne_u32_e64 s1, 0, v61
  1024c: v_max_f32_e32 v64, 1.0, v38
  10250: s_waitcnt lgkmcnt(0)
  10254: image_gather4_lz v[57:60], [v11,v50], s[32:39], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  10260: v_fma_f32 v52, v52, s62, -1.0
  10268: v_cmp_ne_u32_e64 s3, 0, v56
  10270: v_cmp_ne_u32_e64 s6, 0, v55
  10278: v_mov_b32_e32 v11, 1.0
  1027c: v_mul_legacy_f32_e32 v50, v63, v62
  10280: v_fma_f32 v61, s13, v54, s14
  10288: v_fma_f32 v62, s9, v54, s10
  10290: v_fma_f32 v54, s17, v54, s18
  10298: v_fma_f32 v63, v51, s73, s74
  102a0: v_fma_f32 v66, v51, s69, s70
  102a8: v_fmac_f32_e32 v61, s12, v53
  102ac: v_fmac_f32_e32 v62, s8, v53
  102b0: v_fma_f32 v51, v51, s65, s66
  102b8: v_fmac_f32_e32 v54, s16, v53
  102bc: v_mul_f32_e32 v53, v64, v65
  102c0: v_fmac_f32_e32 v63, s72, v52
  102c4: v_fmac_f32_e32 v66, s68, v52
  102c8: v_fmac_f32_e32 v51, s64, v52
  102cc: v_mul_legacy_f32_e32 v52, v53, v50
  102d0: v_mov_b32_e32 v50, -1
  102d4: s_waitcnt vmcnt(0)
  102d8: v_mul_legacy_f32_e64 v53, v61, |v59|
  102e0: v_mul_legacy_f32_e64 v67, v61, |v58|
  102e8: v_mul_legacy_f32_e64 v56, v61, |v60|
  102f0: v_mul_legacy_f32_e64 v64, v62, |v59|
  102f8: v_mul_legacy_f32_e64 v61, v61, |v57|
  10300: v_fma_f32 v53, v63, |v10|, -v53
  10308: v_fma_f32 v67, v63, |v10|, -v67
  10310: v_mul_legacy_f32_e64 v68, v62, |v58|
  10318: v_mul_legacy_f32_e64 v55, v62, |v60|
  10320: v_fma_f32 v56, v63, |v10|, -v56
  10328: v_fma_f32 v61, v63, |v10|, -v61
  10330: v_mul_legacy_f32_e64 v59, v54, |v59|
  10338: v_fma_f32 v64, v66, |v10|, -v64
  10340: v_mul_legacy_f32_e64 v58, v54, |v58|
  10348: v_add_f32_e32 v53, s21, v53
  1034c: v_fma_f32 v63, v66, |v10|, -v68
  10354: v_mul_legacy_f32_e64 v62, v62, |v57|
  1035c: v_add_f32_e32 v67, s21, v67
  10360: v_mul_legacy_f32_e64 v60, v54, |v60|
  10368: v_fma_f32 v55, v66, |v10|, -v55
  10370: v_add_f32_e32 v56, s21, v56
  10374: v_fma_f32 v59, v51, |v10|, -v59
  1037c: v_fma_f32 v58, v51, |v10|, -v58
  10384: v_mul_legacy_f32_e64 v68, -s53, v53
  1038c: v_add_f32_e32 v64, s20, v64
  10390: v_mul_legacy_f32_e32 v53, v53, v53
  10394: v_mul_legacy_f32_e64 v54, v54, |v57|
  1039c: v_fma_f32 v57, v66, |v10|, -v62
  103a4: v_add_f32_e32 v62, s20, v63
  103a8: v_mul_legacy_f32_e64 v63, -s53, v67
  103b0: v_mul_legacy_f32_e32 v66, v67, v67
  103b4: v_add_f32_e32 v61, s21, v61
  103b8: v_fma_f32 v60, v51, |v10|, -v60
  103c0: v_mul_legacy_f32_e64 v65, -s53, v56
  103c8: v_add_f32_e32 v55, s20, v55
  103cc: v_mul_legacy_f32_e32 v56, v56, v56
  103d0: v_fma_f32 v51, v51, |v10|, -v54
  103d8: v_add_f32_e32 v54, s20, v57
  103dc: v_mul_legacy_f32_e64 v57, -s53, v61
  103e4: v_mul_legacy_f32_e32 v61, v61, v61
  103e8: v_add_f32_e32 v59, s22, v59
  103ec: v_fmac_f32_e64 v68, -s52, v64
  103f4: v_fmac_f32_e32 v53, v64, v64
  103f8: v_add_f32_e32 v58, s22, v58
  103fc: v_fmac_f32_e64 v63, -s52, v62
  10404: v_fmac_f32_e32 v66, v62, v62
  10408: v_add_f32_e32 v60, s22, v60
  1040c: v_fmac_f32_e64 v65, -s52, v55
  10414: v_fmac_f32_e32 v56, v55, v55
  10418: v_fmac_f32_e64 v68, -s54, v59
  10420: v_fmac_f32_e32 v53, v59, v59
  10424: v_add_f32_e32 v51, s22, v51
  10428: v_fmac_f32_e64 v57, -s52, v54
  10430: v_fmac_f32_e32 v61, v54, v54
  10434: v_fmac_f32_e64 v63, -s54, v58
  1043c: v_fmac_f32_e32 v66, v58, v58
  10440: v_fmac_f32_e64 v65, -s54, v60
  10448: v_fmac_f32_e32 v56, v60, v60
  1044c: v_fmac_f32_e64 v57, -s54, v51
  10454: v_fmac_f32_e32 v61, v51, v51
  10458: v_fmac_f32_e64 v53, -v68, v68
  10460: v_fmac_f32_e64 v66, -v63, v63
  10468: v_fmac_f32_e64 v56, -v65, v65
  10470: v_fmac_f32_e64 v61, -v57, v57
  10478: v_sqrt_f32_e32 v51, v53
  1047c: v_sqrt_f32_e32 v53, v66
  10480: v_sqrt_f32_e32 v54, v56
  10484: v_cmp_lt_f32_e64 s10, v51, v52
  1048c: v_sqrt_f32_e32 v55, v61
  10490: v_cmp_lt_f32_e64 s9, v53, v52
  10498: s_and_b32 s2, s2, s10
  1049c: v_cndmask_b32_e64 v51, 0, 1.0, s2
  104a4: v_cmp_lt_f32_e64 s8, v54, v52
  104ac: s_and_b32 s1, s1, s9
  104b0: v_mul_legacy_f32_e32 v48, v48, v51
  104b4: v_cmp_lt_f32_e64 s7, v55, v52
  104bc: v_cndmask_b32_e64 v52, 0, 1.0, s1
  104c4: s_and_b32 s1, s6, s8
  104c8: v_cndmask_b32_e64 v53, 0, 1.0, s1
  104d0: s_and_b32 s1, s3, s7
  104d4: v_mul_legacy_f32_e32 v44, v44, v52
  104d8: v_cndmask_b32_e64 v54, 0, 1.0, s1
  104e0: s_mov_b32 s1, exec_lo
  104e4: v_fma_f32 v51, v39, v53, v48
  104ec: v_mul_legacy_f32_e32 v52, v39, v53
  104f0: v_fma_f32 v55, v43, v54, v44
  104f8: v_mul_legacy_f32_e32 v39, v43, v54
  104fc: v_add_f32_e32 v43, v51, v55
  10500: v_mov_b32_e32 v51, v32
  10504: v_cmpx_lt_f32_e32 0x38d1b717, v43                    ; 0x38d1b717=0.0001f
  1050c: s_cbranch_execz 14                                   ; -> L_10548
  10510: v_rcp_f32_e32 v43, v43
  10514: v_mul_legacy_f32_e32 v48, v43, v48
  10518: v_mul_legacy_f32_e32 v50, v43, v52
  1051c: v_mul_legacy_f32_e32 v44, v43, v44
  10520: v_mul_legacy_f32_e32 v11, v47, v48
  10524: v_mul_legacy_f32_e32 v51, v49, v48
  10528: v_fmac_f32_e32 v11, v40, v50
  1052c: v_fmac_f32_e32 v51, v45, v50
  10530: v_mul_legacy_f32_e32 v45, v43, v39
  10534: v_mov_b32_e32 v50, 0
  10538: v_fmac_f32_e32 v11, v41, v44
  1053c: v_fmac_f32_e32 v51, v46, v44
  10540: v_fmac_f32_e32 v11, v26, v45
  10544: v_fmac_f32_e32 v51, v42, v45
L_10548:
  10548: s_mov_b32 exec_lo, s51
  1054c: v_cmp_eq_u32_e64 s1, -1, v50
  10554: v_cndmask_b32_e64 v26, 0, 1, s1
  1055c: s_and_saveexec_b32 s2, s1
  10560: v_rcp_f32_e64 v39, |v10|
  10568: v_fma_f32 v39, -v14, v39, 1.0
  10570: v_cmp_ge_f32_e64 s1, |v39|, v37
  10578: v_cndmask_b32_e64 v26, 0, v26, s1
  10580: s_mov_b32 exec_lo, s2
  10584: v_cmp_ne_u32_e64 s1, 0, v26
  1058c: v_cndmask_b32_e64 v26, 0, -1, s1
L_10594:
  10594: s_mov_b32 exec_lo, s50
  10598: s_mov_b32 s1, exec_lo
  1059c: v_cmpx_eq_u32_e32 -1, v26
  105a0: s_cbranch_execz 65                                   ; -> L_106a8
  105a4: v_rcp_f32_e64 v11, |v35|
  105ac: v_mul_legacy_f32_e32 v51, 0x3e800000, v29            ; 0x3e800000=0.25f
  105b4: v_rcp_f32_e32 v43, v14
  105b8: v_fmac_f32_e32 v51, 0x3e800000, v32                  ; 0x3e800000=0.25f
  105c0: v_rcp_f32_e64 v40, |v36|
  105c8: v_fma_f32 v11, -|v10|, v11, 1.0
  105d0: v_fmac_f32_e32 v51, 0x3e800000, v9                   ; 0x3e800000=0.25f
  105d8: v_rcp_f32_e64 v39, |v34|
  105e0: v_fma_f32 v26, -|v10|, v43, 1.0
  105e8: v_cmp_gt_f32_e64 s3, 0x3ccccccd, |v11|               ; 0x3ccccccd=0.025f
  105f4: v_mov_b32_e32 v11, 0
  105f8: v_fmac_f32_e32 v51, 0x3e800000, v8                   ; 0x3e800000=0.25f
  10600: v_fma_f32 v40, -|v10|, v40, 1.0
  10608: v_cmp_gt_f32_e64 s2, 0x3ccccccd, |v26|               ; 0x3ccccccd=0.025f
  10614: v_fma_f32 v10, -|v10|, v39, 1.0
  1061c: v_cmp_gt_f32_e64 s7, 0x3ccccccd, |v40|               ; 0x3ccccccd=0.025f
  10628: s_or_b32 s8, s2, s3
  1062c: v_cndmask_b32_e64 v40, 0, 1.0, s3
  10634: v_cndmask_b32_e64 v39, 0, 1.0, s2
  1063c: v_cmp_gt_f32_e64 s6, 0x3ccccccd, |v10|               ; 0x3ccccccd=0.025f
  10648: v_cndmask_b32_e64 v26, 0, 1.0, s7
  10650: v_cndmask_b32_e64 v43, 0, 1.0, s6
  10658: s_or_b32 s2, s8, s6
  1065c: s_or_b32 s2, s2, s7
  10660: s_and_saveexec_b32 s2, s2
  10664: s_cbranch_execz 16                                   ; -> L_106a8
  10668: v_add_f32_e32 v11, v39, v40
  1066c: v_add_f32_e32 v41, v43, v26
  10670: v_add_f32_e32 v11, v11, v41
  10674: v_rcp_f32_e32 v41, v11
  10678: v_mul_legacy_f32_e32 v10, v41, v40
  1067c: v_mul_legacy_f32_e32 v45, v41, v39
  10680: v_mul_legacy_f32_e32 v26, v41, v26
  10684: v_mul_legacy_f32_e32 v51, v29, v10
  10688: v_mul_legacy_f32_e32 v11, v31, v10
  1068c: v_mul_legacy_f32_e32 v10, v41, v43
  10690: v_fmac_f32_e32 v51, v32, v45
  10694: v_fmac_f32_e32 v11, v30, v45
  10698: v_fmac_f32_e32 v51, v9, v26
  1069c: v_fmac_f32_e32 v11, v33, v26
  106a0: v_fmac_f32_e32 v51, v8, v10
  106a4: v_fmac_f32_e32 v11, v27, v10
L_106a8:
  106a8: s_mov_b32 exec_lo, s1
  106ac: v_cmp_le_f32_e64 s1, 0x39800000, v51                 ; 0x39800000=0.0002441406f
  106b8: s_and_b32 s2, s84, exec_lo
  106bc: v_cndmask_b32_e64 v26, 0, v51, s1
  106c4: s_and_b32 s1, s84, exec_lo
  106c8: s_ff1_i32_b32 s1, s1
  106cc: v_readlane_b32 s1, v26, s1
  106d4: v_cmp_eq_f32_e64 s1, s1, v26
  106dc: s_and_b32 s1, s1, s2
  106e0: s_xor_b32 s1, s1, s2
  106e4: s_bcnt1_i32_b32 s1, s1
  106e8: s_cbranch_scc1 15                                    ; -> L_10728
  106ec: v_cmp_ne_u32_e64 s1, 0, v6
  106f4: v_cmp_eq_f32_e64 s3, 0, v26
  106fc: v_cmp_ne_u32_e64 s2, 0, v25
  10704: v_cmp_eq_f32_e64 s6, 1.0, v26
  1070c: s_and_b32 s1, s1, s3
  10710: v_cndmask_b32_e64 v6, 0, 1, s1
  10718: s_and_b32 s1, s2, s6
  1071c: v_cndmask_b32_e64 v10, 0, 1, s1
  10724: s_branch 4                                           ; -> L_10738
L_10728:
  10728: v_mov_b32_e32 v6, 0
  1072c: s_mov_b32 s77, 0
  10730: v_mov_b32_e32 v10, v6
  10734: s_nop 0
L_10738:
  10738: s_and_saveexec_b32 s1, s84
  1073c: s_cbranch_execz 15                                   ; -> L_1077c
  10740: v_sqrt_f32_e32 v25, v26
  10744: v_add_f32_e32 v11, 0.5, v11
  10748: v_cvt_u32_f32_e32 v11, v11
  1074c: v_fma_f32 v25, 0x437f0000, v25, 0.5                  ; 0x437f0000=255f
  10758: v_min_u32_e32 v11, 15, v11
  1075c: v_cvt_u32_f32_e32 v25, v25
  10760: v_lshl_or_b32 v39, v11, 8, v25
  10768: v_mov_b32_e32 v40, v39
  1076c: v_mov_b32_e32 v41, v39
  10770: v_mov_b32_e32 v42, v39
  10774: image_store v[39:42], v[23:24], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1077c:
  1077c: s_mov_b32 exec_lo, s1
  10780: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  10788: s_load_dwordx8 s[8:15], s[4:5], 0x320
  10790: s_mov_b32 s50, exec_lo
  10794: s_waitcnt lgkmcnt(0)
  10798: image_load v11, v[21:22], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  107a0: image_load v23, v[21:22], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  107a8: s_waitcnt vmcnt(1)
  107ac: v_sub_f32_e32 v11, v1, v11
  107b0: s_waitcnt vmcnt(0)
  107b4: v_lshrrev_b32_e32 v24, 6, v23
  107b8: v_and_b32_e32 v25, 3, v23
  107bc: v_and_b32_e32 v23, 7, v23
  107c0: v_rcp_f32_e32 v11, v11
  107c4: v_and_b32_e32 v24, 1, v24
  107c8: v_cmp_eq_u32_e64 s2, 1, v25
  107d0: v_cmp_eq_u32_e64 s1, 2, v23
  107d8: v_cmp_eq_u32_e64 s3, 1, v24
  107e0: s_or_b32 s1, s2, s1
  107e4: v_mul_legacy_f32_e32 v11, s49, v11
  107e8: s_or_b32 s1, s3, s1
  107ec: v_cndmask_b32_e64 v11, v11, -v11, s1
  107f4: v_cmpx_eq_u32_e32 -1, v28
  107f8: s_cbranch_execz 30                                   ; -> L_10874
  107fc: v_rcp_f32_e64 v23, |v11|
  10804: v_mov_b32_e32 v24, -1
  10808: s_mov_b32 s2, exec_lo
  1080c: v_fma_f32 v23, -v14, v23, 1.0
  10814: v_cmpx_gt_f32_e64 0x3ca3d70a, |v23|                  ; 0x3ca3d70a=0.02f
  10820: v_cmp_gt_f32_e64 s1, 0, v11
  10828: v_cndmask_b32_e64 v24, 0, -1, s0
  10830: v_cndmask_b32_e64 v23, 0, -1, s1
  10838: v_cmp_lt_f32_e64 s1, 0, v11
  10840: v_add_co_ci_u32_e64 v23, s1, 0, v23, s1
  10848: v_cmp_lt_f32_e64 s1, 0, v0
  10850: v_add_co_ci_u32_e64 v24, s1, 0, v24, s1
  10858: v_cmp_ne_u32_e64 s1, v23, v24
  10860: v_cndmask_b32_e64 v24, 0, -1, s1
  10868: s_mov_b32 exec_lo, s2
  1086c: v_mov_b32_e32 v23, 0
  10870: v_mov_b32_e32 v49, v32
L_10874:
  10874: s_andn2_b32 exec_lo, s50, exec_lo
  10878: s_cbranch_execz 0x151                                ; -> L_10dc0
  1087c: s_load_dwordx8 s[16:23], s[80:81], 0x100
  10884: s_buffer_load_dwordx4 s[60:63], s[40:43], 68
  1088c: s_load_dwordx4 s[32:35], s[80:81], null
  10894: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  1089c: v_cvt_f32_u32_e32 v23, v21
  108a0: v_cvt_f32_u32_e32 v24, v22
  108a4: s_movk_i32 s56, 0x92
  108a8: s_mov_b32 s57, 0xc00000
  108b0: s_brev_b32 s58, 40
  108b4: v_add_f32_e32 v50, 0.5, v23
  108b8: v_add_f32_e32 v52, 0.5, v24
  108bc: s_mov_b32 s59, 0
  108c0: v_mov_b32_e32 v48, -1
  108c4: s_waitcnt lgkmcnt(0)
  108c8: image_load v[25:26], v[21:22], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  108d0: v_rcp_f32_e32 v41, s61
  108d4: s_buffer_load_dwordx4 s[52:55], s[32:35], 0x110
  108dc: s_waitcnt vmcnt(0)
  108e0: v_add_f32_e32 v23, v25, v50
  108e4: v_add_f32_e32 v24, v26, v52
  108e8: v_mul_legacy_f32_e32 v25, s62, v23
  108ec: v_mul_legacy_f32_e32 v26, s63, v24
  108f0: v_rcp_f32_e32 v23, s60
  108f4: v_fma_f32 v39, s60, v25, -0.5
  108fc: v_fma_f32 v40, s61, v26, -0.5
  10904: v_fma_f32 v51, v25, 2.0, -1.0
  1090c: v_fma_f32 v25, v26, 2.0, -1.0
  10914: v_fma_f32 v57, s63, v24, v26
  1091c: v_floor_f32_e32 v42, v39
  10920: v_floor_f32_e32 v43, v40
  10924: v_fract_f32_e32 v40, v40
  10928: v_fract_f32_e32 v39, v39
  1092c: v_cmp_lt_f32_e64 s2, |v25|, 1.0
  10934: v_add_f32_e32 v56, 1.0, v42
  10938: v_add_f32_e32 v55, 1.0, v43
  1093c: v_sub_f32_e32 v46, 1.0, v40
  10940: v_cmp_lt_f32_e64 s1, |v51|, 1.0
  10948: v_mul_legacy_f32_e32 v42, v56, v23
  1094c: v_mul_legacy_f32_e32 v43, v55, v41
  10950: v_sub_f32_e32 v41, 1.0, v39
  10954: v_mov_b32_e32 v23, 1.0
  10958: s_and_b32 s1, s1, s2
  1095c: image_gather4_lz v[59:62], v[42:43], s[8:15], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  10964: v_mul_legacy_f32_e32 v25, v46, v41
  10968: v_mul_legacy_f32_e32 v42, v40, v39
  1096c: v_mul_legacy_f32_e32 v46, v46, v39
  10970: v_mul_legacy_f32_e32 v41, v41, v40
  10974: s_waitcnt vmcnt(0)
  10978: v_cvt_f32_ubyte0_e32 v24, v62
  1097c: v_cvt_f32_ubyte0_e32 v26, v61
  10980: v_cvt_f32_ubyte0_e32 v39, v59
  10984: v_cvt_f32_ubyte0_e32 v40, v60
  10988: v_bfe_u32 v58, v61, 8, 4
  10990: v_mul_legacy_f32_e32 v43, 0x3b808081, v24            ; 0x3b808081=0.003921569f
  10998: v_bfe_u32 v54, v59, 8, 4
  109a0: v_bfe_u32 v59, v60, 8, 4
  109a8: v_mul_legacy_f32_e32 v44, 0x3b808081, v26            ; 0x3b808081=0.003921569f
  109b0: v_bfe_u32 v53, v62, 8, 4
  109b8: v_mul_legacy_f32_e32 v49, 0x3b808081, v39            ; 0x3b808081=0.003921569f
  109c0: v_mul_legacy_f32_e32 v60, 0x3b808081, v40            ; 0x3b808081=0.003921569f
  109c8: v_cvt_f32_ubyte0_e32 v45, v58
  109cc: v_mul_legacy_f32_e32 v47, v44, v44
  109d0: v_cvt_f32_ubyte0_e32 v26, v53
  109d4: v_mul_legacy_f32_e32 v40, v49, v49
  109d8: v_cvt_f32_ubyte0_e32 v24, v54
  109dc: v_cvt_f32_ubyte0_e32 v39, v59
  109e0: v_mul_legacy_f32_e32 v43, v43, v43
  109e4: v_mul_legacy_f32_e32 v44, v60, v60
  109e8: v_mov_b32_e32 v49, v32
  109ec: s_and_saveexec_b32 s51, s1
  109f0: s_cbranch_execz 0xe0                                 ; -> L_10d74
  109f4: s_load_dwordx8 s[32:39], s[80:81], 0xe0
  109fc: v_mul_legacy_f32_e32 v23, s62, v56
  10a00: v_mul_legacy_f32_e32 v48, s63, v55
  10a04: v_add_f32_e64 v55, s48, s48
  10a0c: v_mov_b32_e32 v56, 0x40400000                        ; 0x40400000=3f
  10a14: v_cmp_gt_f32_e64 s1, 0, v11
  10a1c: v_add_f32_e32 v49, v52, v52
  10a20: v_sub_f32_e32 v52, 1.0, v57
  10a24: v_mul_legacy_f32_e64 v61, |v11|, v55
  10a2c: v_cmp_ne_u32_e64 s2, 0, v58
  10a34: v_cndmask_b32_e64 v63, 0x41900000, v56, s1           ; 0x41900000=18f
  10a40: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  10a48: s_buffer_load_dwordx4 s[68:71], s[40:43], 16
  10a50: s_buffer_load_dwordx4 s[72:75], s[40:43], 28
  10a58: s_buffer_load_dwordx4 s[64:67], s[40:43], 40
  10a60: v_rcp_f32_e32 v60, s61
  10a64: v_add_f32_e32 v50, v50, v50
  10a68: v_fma_f32 v49, -v49, s63, 1.0
  10a70: v_cmp_ne_u32_e64 s1, 0, v59
  10a78: v_max_f32_e32 v62, 1.0, v38
  10a7c: s_waitcnt lgkmcnt(0)
  10a80: image_gather4_lz v[55:58], [v23,v48], s[32:39], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  10a8c: v_fma_f32 v50, v50, s62, -1.0
  10a94: v_cmp_ne_u32_e64 s3, 0, v54
  10a9c: v_cmp_ne_u32_e64 s6, 0, v53
  10aa4: v_mov_b32_e32 v23, 1.0
  10aa8: v_mul_legacy_f32_e32 v48, v61, v60
  10aac: v_fma_f32 v59, s13, v52, s14
  10ab4: v_fma_f32 v60, s9, v52, s10
  10abc: v_fma_f32 v52, s17, v52, s18
  10ac4: v_fma_f32 v61, v49, s73, s74
  10acc: v_fma_f32 v64, v49, s69, s70
  10ad4: v_fmac_f32_e32 v59, s12, v51
  10ad8: v_fmac_f32_e32 v60, s8, v51
  10adc: v_fma_f32 v49, v49, s65, s66
  10ae4: v_fmac_f32_e32 v52, s16, v51
  10ae8: v_mul_f32_e32 v51, v62, v63
  10aec: v_fmac_f32_e32 v61, s72, v50
  10af0: v_fmac_f32_e32 v64, s68, v50
  10af4: v_fmac_f32_e32 v49, s64, v50
  10af8: v_mul_legacy_f32_e32 v50, v51, v48
  10afc: v_mov_b32_e32 v48, -1
  10b00: s_waitcnt vmcnt(0)
  10b04: v_mul_legacy_f32_e64 v51, v59, |v57|
  10b0c: v_mul_legacy_f32_e64 v65, v59, |v56|
  10b14: v_mul_legacy_f32_e64 v54, v59, |v58|
  10b1c: v_mul_legacy_f32_e64 v62, v60, |v57|
  10b24: v_mul_legacy_f32_e64 v59, v59, |v55|
  10b2c: v_fma_f32 v51, v61, |v11|, -v51
  10b34: v_fma_f32 v65, v61, |v11|, -v65
  10b3c: v_mul_legacy_f32_e64 v66, v60, |v56|
  10b44: v_mul_legacy_f32_e64 v53, v60, |v58|
  10b4c: v_fma_f32 v54, v61, |v11|, -v54
  10b54: v_fma_f32 v59, v61, |v11|, -v59
  10b5c: v_mul_legacy_f32_e64 v57, v52, |v57|
  10b64: v_fma_f32 v62, v64, |v11|, -v62
  10b6c: v_mul_legacy_f32_e64 v56, v52, |v56|
  10b74: v_add_f32_e32 v51, s21, v51
  10b78: v_fma_f32 v61, v64, |v11|, -v66
  10b80: v_mul_legacy_f32_e64 v60, v60, |v55|
  10b88: v_add_f32_e32 v65, s21, v65
  10b8c: v_mul_legacy_f32_e64 v58, v52, |v58|
  10b94: v_fma_f32 v53, v64, |v11|, -v53
  10b9c: v_add_f32_e32 v54, s21, v54
  10ba0: v_fma_f32 v57, v49, |v11|, -v57
  10ba8: v_fma_f32 v56, v49, |v11|, -v56
  10bb0: v_mul_legacy_f32_e64 v66, -s53, v51
  10bb8: v_add_f32_e32 v62, s20, v62
  10bbc: v_mul_legacy_f32_e32 v51, v51, v51
  10bc0: v_mul_legacy_f32_e64 v52, v52, |v55|
  10bc8: v_fma_f32 v55, v64, |v11|, -v60
  10bd0: v_add_f32_e32 v60, s20, v61
  10bd4: v_mul_legacy_f32_e64 v61, -s53, v65
  10bdc: v_mul_legacy_f32_e32 v64, v65, v65
  10be0: v_add_f32_e32 v59, s21, v59
  10be4: v_fma_f32 v58, v49, |v11|, -v58
  10bec: v_mul_legacy_f32_e64 v63, -s53, v54
  10bf4: v_add_f32_e32 v53, s20, v53
  10bf8: v_mul_legacy_f32_e32 v54, v54, v54
  10bfc: v_fma_f32 v49, v49, |v11|, -v52
  10c04: v_add_f32_e32 v52, s20, v55
  10c08: v_mul_legacy_f32_e64 v55, -s53, v59
  10c10: v_mul_legacy_f32_e32 v59, v59, v59
  10c14: v_add_f32_e32 v57, s22, v57
  10c18: v_fmac_f32_e64 v66, -s52, v62
  10c20: v_fmac_f32_e32 v51, v62, v62
  10c24: v_add_f32_e32 v56, s22, v56
  10c28: v_fmac_f32_e64 v61, -s52, v60
  10c30: v_fmac_f32_e32 v64, v60, v60
  10c34: v_add_f32_e32 v58, s22, v58
  10c38: v_fmac_f32_e64 v63, -s52, v53
  10c40: v_fmac_f32_e32 v54, v53, v53
  10c44: v_fmac_f32_e64 v66, -s54, v57
  10c4c: v_fmac_f32_e32 v51, v57, v57
  10c50: v_add_f32_e32 v49, s22, v49
  10c54: v_fmac_f32_e64 v55, -s52, v52
  10c5c: v_fmac_f32_e32 v59, v52, v52
  10c60: v_fmac_f32_e64 v61, -s54, v56
  10c68: v_fmac_f32_e32 v64, v56, v56
  10c6c: v_fmac_f32_e64 v63, -s54, v58
  10c74: v_fmac_f32_e32 v54, v58, v58
  10c78: v_fmac_f32_e64 v55, -s54, v49
  10c80: v_fmac_f32_e32 v59, v49, v49
  10c84: v_fmac_f32_e64 v51, -v66, v66
  10c8c: v_fmac_f32_e64 v64, -v61, v61
  10c94: v_fmac_f32_e64 v54, -v63, v63
  10c9c: v_fmac_f32_e64 v59, -v55, v55
  10ca4: v_sqrt_f32_e32 v49, v51
  10ca8: v_sqrt_f32_e32 v51, v64
  10cac: v_sqrt_f32_e32 v52, v54
  10cb0: v_cmp_lt_f32_e64 s10, v49, v50
  10cb8: v_sqrt_f32_e32 v53, v59
  10cbc: v_cmp_lt_f32_e64 s9, v51, v50
  10cc4: s_and_b32 s2, s2, s10
  10cc8: v_cndmask_b32_e64 v49, 0, 1.0, s2
  10cd0: v_cmp_lt_f32_e64 s8, v52, v50
  10cd8: s_and_b32 s1, s1, s9
  10cdc: v_mul_legacy_f32_e32 v46, v46, v49
  10ce0: v_cmp_lt_f32_e64 s7, v53, v50
  10ce8: v_cndmask_b32_e64 v50, 0, 1.0, s1
  10cf0: s_and_b32 s1, s6, s8
  10cf4: v_cndmask_b32_e64 v51, 0, 1.0, s1
  10cfc: s_and_b32 s1, s3, s7
  10d00: v_mul_legacy_f32_e32 v42, v42, v50
  10d04: v_cndmask_b32_e64 v52, 0, 1.0, s1
  10d0c: s_mov_b32 s1, exec_lo
  10d10: v_fma_f32 v49, v25, v51, v46
  10d18: v_mul_legacy_f32_e32 v50, v25, v51
  10d1c: v_fma_f32 v53, v41, v52, v42
  10d24: v_mul_legacy_f32_e32 v25, v41, v52
  10d28: v_add_f32_e32 v41, v49, v53
  10d2c: v_mov_b32_e32 v49, v32
  10d30: v_cmpx_lt_f32_e32 0x38d1b717, v41                    ; 0x38d1b717=0.0001f
  10d38: s_cbranch_execz 14                                   ; -> L_10d74
  10d3c: v_rcp_f32_e32 v41, v41
  10d40: v_mul_legacy_f32_e32 v46, v41, v46
  10d44: v_mul_legacy_f32_e32 v48, v41, v50
  10d48: v_mul_legacy_f32_e32 v42, v41, v42
  10d4c: v_mul_legacy_f32_e32 v23, v45, v46
  10d50: v_mul_legacy_f32_e32 v49, v47, v46
  10d54: v_fmac_f32_e32 v23, v26, v48
  10d58: v_fmac_f32_e32 v49, v43, v48
  10d5c: v_mul_legacy_f32_e32 v26, v41, v25
  10d60: v_mov_b32_e32 v48, 0
  10d64: v_fmac_f32_e32 v23, v39, v42
  10d68: v_fmac_f32_e32 v49, v44, v42
  10d6c: v_fmac_f32_e32 v23, v24, v26
  10d70: v_fmac_f32_e32 v49, v40, v26
L_10d74:
  10d74: s_mov_b32 exec_lo, s51
  10d78: v_cmp_eq_u32_e64 s1, -1, v48
  10d80: v_cndmask_b32_e64 v24, 0, 1, s1
  10d88: s_and_saveexec_b32 s2, s1
  10d8c: v_rcp_f32_e64 v25, |v11|
  10d94: v_fma_f32 v39, -v14, v25, 1.0
  10d9c: v_cmp_ge_f32_e64 s1, |v39|, v37
  10da4: v_cndmask_b32_e64 v24, 0, v24, s1
  10dac: s_mov_b32 exec_lo, s2
  10db0: v_cmp_ne_u32_e64 s1, 0, v24
  10db8: v_cndmask_b32_e64 v24, 0, -1, s1
L_10dc0:
  10dc0: s_mov_b32 exec_lo, s50
  10dc4: s_mov_b32 s1, exec_lo
  10dc8: v_cmpx_eq_u32_e32 -1, v24
  10dcc: s_cbranch_execz 65                                   ; -> L_10ed4
  10dd0: v_rcp_f32_e32 v24, v14
  10dd4: v_mul_legacy_f32_e32 v49, 0x3e800000, v29            ; 0x3e800000=0.25f
  10ddc: v_rcp_f32_e64 v42, |v35|
  10de4: v_fmac_f32_e32 v49, 0x3e800000, v32                  ; 0x3e800000=0.25f
  10dec: v_rcp_f32_e64 v26, |v36|
  10df4: v_fma_f32 v24, -|v11|, v24, 1.0
  10dfc: v_fmac_f32_e32 v49, 0x3e800000, v9                   ; 0x3e800000=0.25f
  10e04: v_rcp_f32_e64 v25, |v34|
  10e0c: v_fma_f32 v23, -|v11|, v42, 1.0
  10e14: v_cmp_gt_f32_e64 s2, 0x3ccccccd, |v24|               ; 0x3ccccccd=0.025f
  10e20: v_fmac_f32_e32 v49, 0x3e800000, v8                   ; 0x3e800000=0.25f
  10e28: v_fma_f32 v26, -|v11|, v26, 1.0
  10e30: v_cmp_gt_f32_e64 s3, 0x3ccccccd, |v23|               ; 0x3ccccccd=0.025f
  10e3c: v_mov_b32_e32 v23, 0
  10e40: v_fma_f32 v11, -|v11|, v25, 1.0
  10e48: v_cmp_gt_f32_e64 s7, 0x3ccccccd, |v26|               ; 0x3ccccccd=0.025f
  10e54: s_or_b32 s8, s2, s3
  10e58: v_cndmask_b32_e64 v26, 0, 1.0, s3
  10e60: v_cndmask_b32_e64 v25, 0, 1.0, s2
  10e68: v_cmp_gt_f32_e64 s6, 0x3ccccccd, |v11|               ; 0x3ccccccd=0.025f
  10e74: v_cndmask_b32_e64 v24, 0, 1.0, s7
  10e7c: v_cndmask_b32_e64 v46, 0, 1.0, s6
  10e84: s_or_b32 s2, s8, s6
  10e88: s_or_b32 s2, s2, s7
  10e8c: s_and_saveexec_b32 s2, s2
  10e90: s_cbranch_execz 16                                   ; -> L_10ed4
  10e94: v_add_f32_e32 v23, v25, v26
  10e98: v_add_f32_e32 v42, v46, v24
  10e9c: v_add_f32_e32 v23, v23, v42
  10ea0: v_rcp_f32_e32 v39, v23
  10ea4: v_mul_legacy_f32_e32 v26, v39, v26
  10ea8: v_mul_legacy_f32_e32 v25, v39, v25
  10eac: v_mul_legacy_f32_e32 v24, v39, v24
  10eb0: v_mul_legacy_f32_e32 v49, v29, v26
  10eb4: v_mul_legacy_f32_e32 v23, v31, v26
  10eb8: v_mul_legacy_f32_e32 v26, v39, v46
  10ebc: v_fmac_f32_e32 v49, v32, v25
  10ec0: v_fmac_f32_e32 v23, v30, v25
  10ec4: v_fmac_f32_e32 v49, v9, v24
  10ec8: v_fmac_f32_e32 v23, v33, v24
  10ecc: v_fmac_f32_e32 v49, v8, v26
  10ed0: v_fmac_f32_e32 v23, v27, v26
L_10ed4:
  10ed4: s_mov_b32 exec_lo, s1
  10ed8: v_cmp_le_f32_e64 s1, 0x39800000, v49                 ; 0x39800000=0.0002441406f
  10ee4: s_and_b32 s2, s84, exec_lo
  10ee8: v_cndmask_b32_e64 v11, 0, v49, s1
  10ef0: s_and_b32 s1, s84, exec_lo
  10ef4: s_ff1_i32_b32 s1, s1
  10ef8: v_readlane_b32 s1, v11, s1
  10f00: v_cmp_eq_f32_e64 s1, s1, v11
  10f08: s_and_b32 s1, s1, s2
  10f0c: s_xor_b32 s1, s1, s2
  10f10: s_bcnt1_i32_b32 s1, s1
  10f14: s_cbranch_scc1 15                                    ; -> L_10f54
  10f18: v_cmp_ne_u32_e64 s1, 0, v6
  10f20: v_cmp_eq_f32_e64 s3, 0, v11
  10f28: v_cmp_ne_u32_e64 s2, 0, v10
  10f30: v_cmp_eq_f32_e64 s6, 1.0, v11
  10f38: s_and_b32 s1, s1, s3
  10f3c: v_cndmask_b32_e64 v6, 0, 1, s1
  10f44: s_and_b32 s1, s2, s6
  10f48: v_cndmask_b32_e64 v10, 0, 1, s1
  10f50: s_branch 3                                           ; -> L_10f60
L_10f54:
  10f54: v_mov_b32_e32 v6, 0
  10f58: s_mov_b32 s77, 0
  10f5c: v_mov_b32_e32 v10, v6
L_10f60:
  10f60: s_and_saveexec_b32 s1, s84
  10f64: s_cbranch_execz 15                                   ; -> L_10fa4
  10f68: v_sqrt_f32_e32 v11, v11
  10f6c: v_add_f32_e32 v23, 0.5, v23
  10f70: v_cvt_u32_f32_e32 v23, v23
  10f74: v_fma_f32 v11, 0x437f0000, v11, 0.5                  ; 0x437f0000=255f
  10f80: v_min_u32_e32 v23, 15, v23
  10f84: v_cvt_u32_f32_e32 v26, v11
  10f88: v_lshl_or_b32 v23, v23, 8, v26
  10f90: v_mov_b32_e32 v24, v23
  10f94: v_mov_b32_e32 v25, v23
  10f98: v_mov_b32_e32 v26, v23
  10f9c: image_store v[23:26], v[21:22], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_10fa4:
  10fa4: s_mov_b32 exec_lo, s1
  10fa8: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  10fb0: s_load_dwordx8 s[8:15], s[4:5], 0x320
  10fb8: s_mov_b32 s50, exec_lo
  10fbc: s_waitcnt lgkmcnt(0)
  10fc0: image_load v11, v[19:20], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  10fc8: image_load v21, v[19:20], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  10fd0: s_waitcnt vmcnt(1)
  10fd4: v_sub_f32_e32 v11, v1, v11
  10fd8: s_waitcnt vmcnt(0)
  10fdc: v_lshrrev_b32_e32 v22, 6, v21
  10fe0: v_and_b32_e32 v23, 3, v21
  10fe4: v_and_b32_e32 v21, 7, v21
  10fe8: v_rcp_f32_e32 v11, v11
  10fec: v_and_b32_e32 v22, 1, v22
  10ff0: v_cmp_eq_u32_e64 s2, 1, v23
  10ff8: v_cmp_eq_u32_e64 s1, 2, v21
  11000: v_cmp_eq_u32_e64 s3, 1, v22
  11008: s_or_b32 s1, s2, s1
  1100c: v_mul_legacy_f32_e32 v11, s49, v11
  11010: s_or_b32 s1, s3, s1
  11014: v_cndmask_b32_e64 v11, v11, -v11, s1
  1101c: v_cmpx_eq_u32_e32 -1, v28
  11020: s_cbranch_execz 30                                   ; -> L_1109c
  11024: v_rcp_f32_e64 v21, |v11|
  1102c: v_mov_b32_e32 v22, -1
  11030: s_mov_b32 s2, exec_lo
  11034: v_fma_f32 v21, -v14, v21, 1.0
  1103c: v_cmpx_gt_f32_e64 0x3ca3d70a, |v21|                  ; 0x3ca3d70a=0.02f
  11048: v_cmp_gt_f32_e64 s1, 0, v11
  11050: v_cndmask_b32_e64 v22, 0, -1, s0
  11058: v_cndmask_b32_e64 v21, 0, -1, s1
  11060: v_cmp_lt_f32_e64 s1, 0, v11
  11068: v_add_co_ci_u32_e64 v21, s1, 0, v21, s1
  11070: v_cmp_lt_f32_e64 s1, 0, v0
  11078: v_add_co_ci_u32_e64 v22, s1, 0, v22, s1
  11080: v_cmp_ne_u32_e64 s1, v21, v22
  11088: v_cndmask_b32_e64 v22, 0, -1, s1
  11090: s_mov_b32 exec_lo, s2
  11094: v_mov_b32_e32 v21, 0
  11098: v_mov_b32_e32 v47, v32
L_1109c:
  1109c: s_andn2_b32 exec_lo, s50, exec_lo
  110a0: s_cbranch_execz 0x151                                ; -> L_115e8
  110a4: s_load_dwordx8 s[16:23], s[80:81], 0x100
  110ac: v_cvt_f32_u32_e32 v22, v20
  110b0: s_buffer_load_dwordx4 s[60:63], s[40:43], 68
  110b8: s_load_dwordx4 s[32:35], s[80:81], null
  110c0: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  110c8: v_cvt_f32_u32_e32 v21, v19
  110cc: v_add_f32_e32 v50, 0.5, v22
  110d0: s_movk_i32 s56, 0x92
  110d4: s_mov_b32 s57, 0xc00000
  110dc: s_brev_b32 s58, 40
  110e0: v_add_f32_e32 v48, 0.5, v21
  110e4: s_mov_b32 s59, 0
  110e8: v_mov_b32_e32 v46, -1
  110ec: s_waitcnt lgkmcnt(0)
  110f0: image_load v[22:23], v[19:20], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  110f8: v_rcp_f32_e32 v39, s61
  110fc: s_buffer_load_dwordx4 s[52:55], s[32:35], 0x110
  11104: s_waitcnt vmcnt(0)
  11108: v_add_f32_e32 v21, v22, v48
  1110c: v_add_f32_e32 v22, v23, v50
  11110: v_mul_legacy_f32_e32 v23, s62, v21
  11114: v_mul_legacy_f32_e32 v24, s63, v22
  11118: v_rcp_f32_e32 v21, s60
  1111c: v_fma_f32 v25, s60, v23, -0.5
  11124: v_fma_f32 v26, s61, v24, -0.5
  1112c: v_fma_f32 v49, v23, 2.0, -1.0
  11134: v_fma_f32 v23, v24, 2.0, -1.0
  1113c: v_fma_f32 v55, s63, v22, v24
  11144: v_floor_f32_e32 v40, v25
  11148: v_floor_f32_e32 v41, v26
  1114c: v_fract_f32_e32 v26, v26
  11150: v_fract_f32_e32 v25, v25
  11154: v_cmp_lt_f32_e64 s2, |v23|, 1.0
  1115c: v_add_f32_e32 v54, 1.0, v40
  11160: v_add_f32_e32 v53, 1.0, v41
  11164: v_sub_f32_e32 v42, 1.0, v26
  11168: v_cmp_lt_f32_e64 s1, |v49|, 1.0
  11170: v_mul_legacy_f32_e32 v40, v54, v21
  11174: v_mul_legacy_f32_e32 v41, v53, v39
  11178: v_sub_f32_e32 v39, 1.0, v25
  1117c: v_mul_legacy_f32_e32 v44, v42, v25
  11180: v_mov_b32_e32 v21, 1.0
  11184: s_and_b32 s1, s1, s2
  11188: image_gather4_lz v[57:60], v[40:41], s[8:15], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  11190: v_mul_legacy_f32_e32 v40, v26, v25
  11194: v_mul_legacy_f32_e32 v23, v42, v39
  11198: v_mul_legacy_f32_e32 v39, v39, v26
  1119c: s_waitcnt vmcnt(0)
  111a0: v_cvt_f32_ubyte0_e32 v22, v60
  111a4: v_cvt_f32_ubyte0_e32 v24, v59
  111a8: v_cvt_f32_ubyte0_e32 v25, v57
  111ac: v_cvt_f32_ubyte0_e32 v26, v58
  111b0: v_bfe_u32 v56, v59, 8, 4
  111b8: v_mul_legacy_f32_e32 v41, 0x3b808081, v22            ; 0x3b808081=0.003921569f
  111c0: v_bfe_u32 v52, v57, 8, 4
  111c8: v_bfe_u32 v57, v58, 8, 4
  111d0: v_mul_legacy_f32_e32 v42, 0x3b808081, v24            ; 0x3b808081=0.003921569f
  111d8: v_bfe_u32 v51, v60, 8, 4
  111e0: v_mul_legacy_f32_e32 v47, 0x3b808081, v25            ; 0x3b808081=0.003921569f
  111e8: v_mul_legacy_f32_e32 v58, 0x3b808081, v26            ; 0x3b808081=0.003921569f
  111f0: v_cvt_f32_ubyte0_e32 v43, v56
  111f4: v_mul_legacy_f32_e32 v45, v42, v42
  111f8: v_cvt_f32_ubyte0_e32 v24, v51
  111fc: v_mul_legacy_f32_e32 v26, v47, v47
  11200: v_cvt_f32_ubyte0_e32 v22, v52
  11204: v_cvt_f32_ubyte0_e32 v25, v57
  11208: v_mul_legacy_f32_e32 v41, v41, v41
  1120c: v_mul_legacy_f32_e32 v42, v58, v58
  11210: v_mov_b32_e32 v47, v32
  11214: s_and_saveexec_b32 s51, s1
  11218: s_cbranch_execz 0xe0                                 ; -> L_1159c
  1121c: s_load_dwordx8 s[32:39], s[80:81], 0xe0
  11224: v_mul_legacy_f32_e32 v21, s62, v54
  11228: v_mul_legacy_f32_e32 v46, s63, v53
  1122c: v_add_f32_e64 v53, s48, s48
  11234: v_mov_b32_e32 v54, 0x40400000                        ; 0x40400000=3f
  1123c: v_cmp_gt_f32_e64 s1, 0, v11
  11244: v_add_f32_e32 v47, v50, v50
  11248: v_sub_f32_e32 v50, 1.0, v55
  1124c: v_mul_legacy_f32_e64 v59, |v11|, v53
  11254: v_cmp_ne_u32_e64 s2, 0, v56
  1125c: v_cndmask_b32_e64 v61, 0x41900000, v54, s1           ; 0x41900000=18f
  11268: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  11270: s_buffer_load_dwordx4 s[68:71], s[40:43], 16
  11278: s_buffer_load_dwordx4 s[72:75], s[40:43], 28
  11280: s_buffer_load_dwordx4 s[64:67], s[40:43], 40
  11288: v_rcp_f32_e32 v58, s61
  1128c: v_add_f32_e32 v48, v48, v48
  11290: v_fma_f32 v47, -v47, s63, 1.0
  11298: v_cmp_ne_u32_e64 s1, 0, v57
  112a0: v_max_f32_e32 v60, 1.0, v38
  112a4: s_waitcnt lgkmcnt(0)
  112a8: image_gather4_lz v[53:56], [v21,v46], s[32:39], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  112b4: v_fma_f32 v48, v48, s62, -1.0
  112bc: v_cmp_ne_u32_e64 s3, 0, v52
  112c4: v_cmp_ne_u32_e64 s6, 0, v51
  112cc: v_mov_b32_e32 v21, 1.0
  112d0: v_mul_legacy_f32_e32 v46, v59, v58
  112d4: v_fma_f32 v57, s13, v50, s14
  112dc: v_fma_f32 v58, s9, v50, s10
  112e4: v_fma_f32 v50, s17, v50, s18
  112ec: v_fma_f32 v59, v47, s73, s74
  112f4: v_fma_f32 v62, v47, s69, s70
  112fc: v_fmac_f32_e32 v57, s12, v49
  11300: v_fmac_f32_e32 v58, s8, v49
  11304: v_fma_f32 v47, v47, s65, s66
  1130c: v_fmac_f32_e32 v50, s16, v49
  11310: v_mul_f32_e32 v49, v60, v61
  11314: v_fmac_f32_e32 v59, s72, v48
  11318: v_fmac_f32_e32 v62, s68, v48
  1131c: v_fmac_f32_e32 v47, s64, v48
  11320: v_mul_legacy_f32_e32 v48, v49, v46
  11324: v_mov_b32_e32 v46, -1
  11328: s_waitcnt vmcnt(0)
  1132c: v_mul_legacy_f32_e64 v49, v57, |v55|
  11334: v_mul_legacy_f32_e64 v63, v57, |v54|
  1133c: v_mul_legacy_f32_e64 v52, v57, |v56|
  11344: v_mul_legacy_f32_e64 v60, v58, |v55|
  1134c: v_mul_legacy_f32_e64 v57, v57, |v53|
  11354: v_fma_f32 v49, v59, |v11|, -v49
  1135c: v_fma_f32 v63, v59, |v11|, -v63
  11364: v_mul_legacy_f32_e64 v64, v58, |v54|
  1136c: v_mul_legacy_f32_e64 v51, v58, |v56|
  11374: v_fma_f32 v52, v59, |v11|, -v52
  1137c: v_fma_f32 v57, v59, |v11|, -v57
  11384: v_mul_legacy_f32_e64 v55, v50, |v55|
  1138c: v_fma_f32 v60, v62, |v11|, -v60
  11394: v_mul_legacy_f32_e64 v54, v50, |v54|
  1139c: v_add_f32_e32 v49, s21, v49
  113a0: v_fma_f32 v59, v62, |v11|, -v64
  113a8: v_mul_legacy_f32_e64 v58, v58, |v53|
  113b0: v_add_f32_e32 v63, s21, v63
  113b4: v_mul_legacy_f32_e64 v56, v50, |v56|
  113bc: v_fma_f32 v51, v62, |v11|, -v51
  113c4: v_add_f32_e32 v52, s21, v52
  113c8: v_fma_f32 v55, v47, |v11|, -v55
  113d0: v_fma_f32 v54, v47, |v11|, -v54
  113d8: v_mul_legacy_f32_e64 v64, -s53, v49
  113e0: v_add_f32_e32 v60, s20, v60
  113e4: v_mul_legacy_f32_e32 v49, v49, v49
  113e8: v_mul_legacy_f32_e64 v50, v50, |v53|
  113f0: v_fma_f32 v53, v62, |v11|, -v58
  113f8: v_add_f32_e32 v58, s20, v59
  113fc: v_mul_legacy_f32_e64 v59, -s53, v63
  11404: v_mul_legacy_f32_e32 v62, v63, v63
  11408: v_add_f32_e32 v57, s21, v57
  1140c: v_fma_f32 v56, v47, |v11|, -v56
  11414: v_mul_legacy_f32_e64 v61, -s53, v52
  1141c: v_add_f32_e32 v51, s20, v51
  11420: v_mul_legacy_f32_e32 v52, v52, v52
  11424: v_fma_f32 v47, v47, |v11|, -v50
  1142c: v_add_f32_e32 v50, s20, v53
  11430: v_mul_legacy_f32_e64 v53, -s53, v57
  11438: v_mul_legacy_f32_e32 v57, v57, v57
  1143c: v_add_f32_e32 v55, s22, v55
  11440: v_fmac_f32_e64 v64, -s52, v60
  11448: v_fmac_f32_e32 v49, v60, v60
  1144c: v_add_f32_e32 v54, s22, v54
  11450: v_fmac_f32_e64 v59, -s52, v58
  11458: v_fmac_f32_e32 v62, v58, v58
  1145c: v_add_f32_e32 v56, s22, v56
  11460: v_fmac_f32_e64 v61, -s52, v51
  11468: v_fmac_f32_e32 v52, v51, v51
  1146c: v_fmac_f32_e64 v64, -s54, v55
  11474: v_fmac_f32_e32 v49, v55, v55
  11478: v_add_f32_e32 v47, s22, v47
  1147c: v_fmac_f32_e64 v53, -s52, v50
  11484: v_fmac_f32_e32 v57, v50, v50
  11488: v_fmac_f32_e64 v59, -s54, v54
  11490: v_fmac_f32_e32 v62, v54, v54
  11494: v_fmac_f32_e64 v61, -s54, v56
  1149c: v_fmac_f32_e32 v52, v56, v56
  114a0: v_fmac_f32_e64 v53, -s54, v47
  114a8: v_fmac_f32_e32 v57, v47, v47
  114ac: v_fmac_f32_e64 v49, -v64, v64
  114b4: v_fmac_f32_e64 v62, -v59, v59
  114bc: v_fmac_f32_e64 v52, -v61, v61
  114c4: v_fmac_f32_e64 v57, -v53, v53
  114cc: v_sqrt_f32_e32 v47, v49
  114d0: v_sqrt_f32_e32 v49, v62
  114d4: v_sqrt_f32_e32 v50, v52
  114d8: v_cmp_lt_f32_e64 s10, v47, v48
  114e0: v_sqrt_f32_e32 v51, v57
  114e4: v_cmp_lt_f32_e64 s9, v49, v48
  114ec: s_and_b32 s2, s2, s10
  114f0: v_cndmask_b32_e64 v47, 0, 1.0, s2
  114f8: v_cmp_lt_f32_e64 s8, v50, v48
  11500: s_and_b32 s1, s1, s9
  11504: v_mul_legacy_f32_e32 v44, v44, v47
  11508: v_cmp_lt_f32_e64 s7, v51, v48
  11510: v_cndmask_b32_e64 v48, 0, 1.0, s1
  11518: s_and_b32 s1, s6, s8
  1151c: v_cndmask_b32_e64 v49, 0, 1.0, s1
  11524: s_and_b32 s1, s3, s7
  11528: v_mul_legacy_f32_e32 v40, v40, v48
  1152c: v_cndmask_b32_e64 v50, 0, 1.0, s1
  11534: s_mov_b32 s1, exec_lo
  11538: v_fma_f32 v47, v23, v49, v44
  11540: v_mul_legacy_f32_e32 v48, v23, v49
  11544: v_fma_f32 v51, v39, v50, v40
  1154c: v_mul_legacy_f32_e32 v23, v39, v50
  11550: v_add_f32_e32 v39, v47, v51
  11554: v_mov_b32_e32 v47, v32
  11558: v_cmpx_lt_f32_e32 0x38d1b717, v39                    ; 0x38d1b717=0.0001f
  11560: s_cbranch_execz 14                                   ; -> L_1159c
  11564: v_rcp_f32_e32 v39, v39
  11568: v_mul_legacy_f32_e32 v44, v39, v44
  1156c: v_mul_legacy_f32_e32 v46, v39, v48
  11570: v_mul_legacy_f32_e32 v40, v39, v40
  11574: v_mul_legacy_f32_e32 v21, v43, v44
  11578: v_mul_legacy_f32_e32 v47, v45, v44
  1157c: v_fmac_f32_e32 v21, v24, v46
  11580: v_fmac_f32_e32 v47, v41, v46
  11584: v_mul_legacy_f32_e32 v24, v39, v23
  11588: v_mov_b32_e32 v46, 0
  1158c: v_fmac_f32_e32 v21, v25, v40
  11590: v_fmac_f32_e32 v47, v42, v40
  11594: v_fmac_f32_e32 v21, v22, v24
  11598: v_fmac_f32_e32 v47, v26, v24
L_1159c:
  1159c: s_mov_b32 exec_lo, s51
  115a0: v_cmp_eq_u32_e64 s1, -1, v46
  115a8: v_cndmask_b32_e64 v22, 0, 1, s1
  115b0: s_and_saveexec_b32 s2, s1
  115b4: v_rcp_f32_e64 v23, |v11|
  115bc: v_fma_f32 v23, -v14, v23, 1.0
  115c4: v_cmp_ge_f32_e64 s1, |v23|, v37
  115cc: v_cndmask_b32_e64 v22, 0, v22, s1
  115d4: s_mov_b32 exec_lo, s2
  115d8: v_cmp_ne_u32_e64 s1, 0, v22
  115e0: v_cndmask_b32_e64 v22, 0, -1, s1
L_115e8:
  115e8: s_mov_b32 exec_lo, s50
  115ec: s_mov_b32 s1, exec_lo
  115f0: v_cmpx_eq_u32_e32 -1, v22
  115f4: s_cbranch_execz 65                                   ; -> L_116fc
  115f8: v_rcp_f32_e64 v21, |v35|
  11600: v_mul_legacy_f32_e32 v47, 0x3e800000, v29            ; 0x3e800000=0.25f
  11608: v_rcp_f32_e32 v22, v14
  1160c: v_fmac_f32_e32 v47, 0x3e800000, v32                  ; 0x3e800000=0.25f
  11614: v_rcp_f32_e64 v24, |v36|
  1161c: v_fma_f32 v21, -|v11|, v21, 1.0
  11624: v_fmac_f32_e32 v47, 0x3e800000, v9                   ; 0x3e800000=0.25f
  1162c: v_rcp_f32_e64 v26, |v34|
  11634: v_fma_f32 v22, -|v11|, v22, 1.0
  1163c: v_cmp_gt_f32_e64 s3, 0x3ccccccd, |v21|               ; 0x3ccccccd=0.025f
  11648: v_mov_b32_e32 v21, 0
  1164c: v_fmac_f32_e32 v47, 0x3e800000, v8                   ; 0x3e800000=0.25f
  11654: v_fma_f32 v24, -|v11|, v24, 1.0
  1165c: v_cmp_gt_f32_e64 s2, 0x3ccccccd, |v22|               ; 0x3ccccccd=0.025f
  11668: v_fma_f32 v11, -|v11|, v26, 1.0
  11670: v_cmp_gt_f32_e64 s7, 0x3ccccccd, |v24|               ; 0x3ccccccd=0.025f
  1167c: s_or_b32 s8, s2, s3
  11680: v_cndmask_b32_e64 v24, 0, 1.0, s3
  11688: v_cndmask_b32_e64 v23, 0, 1.0, s2
  11690: v_cmp_gt_f32_e64 s6, 0x3ccccccd, |v11|               ; 0x3ccccccd=0.025f
  1169c: v_cndmask_b32_e64 v22, 0, 1.0, s7
  116a4: v_cndmask_b32_e64 v11, 0, 1.0, s6
  116ac: s_or_b32 s2, s8, s6
  116b0: s_or_b32 s2, s2, s7
  116b4: s_and_saveexec_b32 s2, s2
  116b8: s_cbranch_execz 16                                   ; -> L_116fc
  116bc: v_add_f32_e32 v21, v23, v24
  116c0: v_add_f32_e32 v39, v11, v22
  116c4: v_add_f32_e32 v21, v21, v39
  116c8: v_rcp_f32_e32 v25, v21
  116cc: v_mul_legacy_f32_e32 v26, v25, v24
  116d0: v_mul_legacy_f32_e32 v23, v25, v23
  116d4: v_mul_legacy_f32_e32 v22, v25, v22
  116d8: v_mul_legacy_f32_e32 v47, v29, v26
  116dc: v_mul_legacy_f32_e32 v21, v31, v26
  116e0: v_mul_legacy_f32_e32 v26, v25, v11
  116e4: v_fmac_f32_e32 v47, v32, v23
  116e8: v_fmac_f32_e32 v21, v30, v23
  116ec: v_fmac_f32_e32 v47, v9, v22
  116f0: v_fmac_f32_e32 v21, v33, v22
  116f4: v_fmac_f32_e32 v47, v8, v26
  116f8: v_fmac_f32_e32 v21, v27, v26
L_116fc:
  116fc: s_mov_b32 exec_lo, s1
  11700: v_cmp_le_f32_e64 s1, 0x39800000, v47                 ; 0x39800000=0.0002441406f
  1170c: s_and_b32 s2, s84, exec_lo
  11710: v_cndmask_b32_e64 v11, 0, v47, s1
  11718: s_and_b32 s1, s84, exec_lo
  1171c: s_ff1_i32_b32 s1, s1
  11720: v_readlane_b32 s1, v11, s1
  11728: v_cmp_eq_f32_e64 s1, s1, v11
  11730: s_and_b32 s1, s1, s2
  11734: s_xor_b32 s1, s1, s2
  11738: s_bcnt1_i32_b32 s1, s1
  1173c: s_cbranch_scc1 15                                    ; -> L_1177c
  11740: v_cmp_ne_u32_e64 s1, 0, v6
  11748: v_cmp_eq_f32_e64 s3, 0, v11
  11750: v_cmp_ne_u32_e64 s2, 0, v10
  11758: v_cmp_eq_f32_e64 s6, 1.0, v11
  11760: s_and_b32 s1, s1, s3
  11764: v_cndmask_b32_e64 v6, 0, 1, s1
  1176c: s_and_b32 s1, s2, s6
  11770: v_cndmask_b32_e64 v10, 0, 1, s1
  11778: s_branch 3                                           ; -> L_11788
L_1177c:
  1177c: v_mov_b32_e32 v6, 0
  11780: s_mov_b32 s77, 0
  11784: v_mov_b32_e32 v10, v6
L_11788:
  11788: s_and_saveexec_b32 s1, s84
  1178c: s_cbranch_execz 15                                   ; -> L_117cc
  11790: v_sqrt_f32_e32 v11, v11
  11794: v_add_f32_e32 v21, 0.5, v21
  11798: v_cvt_u32_f32_e32 v21, v21
  1179c: v_fma_f32 v11, 0x437f0000, v11, 0.5                  ; 0x437f0000=255f
  117a8: v_min_u32_e32 v21, 15, v21
  117ac: v_cvt_u32_f32_e32 v11, v11
  117b0: v_lshl_or_b32 v21, v21, 8, v11
  117b8: v_mov_b32_e32 v22, v21
  117bc: v_mov_b32_e32 v23, v21
  117c0: v_mov_b32_e32 v24, v21
  117c4: image_store v[21:24], v[19:20], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_117cc:
  117cc: s_mov_b32 exec_lo, s1
  117d0: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  117d8: s_load_dwordx8 s[8:15], s[4:5], 0x320
  117e0: s_mov_b32 s50, exec_lo
  117e4: s_waitcnt lgkmcnt(0)
  117e8: image_load v11, [v18,v17], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  117f4: image_load v19, [v18,v17], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  11800: s_waitcnt vmcnt(1)
  11804: v_sub_f32_e32 v11, v1, v11
  11808: s_waitcnt vmcnt(0)
  1180c: v_lshrrev_b32_e32 v20, 6, v19
  11810: v_and_b32_e32 v21, 3, v19
  11814: v_and_b32_e32 v19, 7, v19
  11818: v_rcp_f32_e32 v11, v11
  1181c: v_and_b32_e32 v20, 1, v20
  11820: v_cmp_eq_u32_e64 s2, 1, v21
  11828: v_cmp_eq_u32_e64 s1, 2, v19
  11830: v_cmp_eq_u32_e64 s3, 1, v20
  11838: s_or_b32 s1, s2, s1
  1183c: v_mul_legacy_f32_e32 v11, s49, v11
  11840: s_or_b32 s1, s3, s1
  11844: v_cndmask_b32_e64 v11, v11, -v11, s1
  1184c: v_cmpx_eq_u32_e32 -1, v28
  11850: s_cbranch_execz 30                                   ; -> L_118cc
  11854: v_rcp_f32_e64 v19, |v11|
  1185c: v_mov_b32_e32 v20, -1
  11860: s_mov_b32 s2, exec_lo
  11864: v_fma_f32 v19, -v14, v19, 1.0
  1186c: v_cmpx_gt_f32_e64 0x3ca3d70a, |v19|                  ; 0x3ca3d70a=0.02f
  11878: v_cmp_gt_f32_e64 s1, 0, v11
  11880: v_cndmask_b32_e64 v20, 0, -1, s0
  11888: v_cndmask_b32_e64 v19, 0, -1, s1
  11890: v_cmp_lt_f32_e64 s1, 0, v11
  11898: v_add_co_ci_u32_e64 v19, s1, 0, v19, s1
  118a0: v_cmp_lt_f32_e64 s1, 0, v0
  118a8: v_add_co_ci_u32_e64 v20, s1, 0, v20, s1
  118b0: v_cmp_ne_u32_e64 s1, v19, v20
  118b8: v_cndmask_b32_e64 v20, 0, -1, s1
  118c0: s_mov_b32 exec_lo, s2
  118c4: v_mov_b32_e32 v19, 0
  118c8: v_mov_b32_e32 v45, v32
L_118cc:
  118cc: s_andn2_b32 exec_lo, s50, exec_lo
  118d0: s_cbranch_execz 0x152                                ; -> L_11e1c
  118d4: s_load_dwordx8 s[16:23], s[80:81], 0x100
  118dc: s_buffer_load_dwordx4 s[60:63], s[40:43], 68
  118e4: s_load_dwordx4 s[32:35], s[80:81], null
  118ec: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  118f4: v_cvt_f32_u32_e32 v19, v18
  118f8: v_cvt_f32_u32_e32 v20, v17
  118fc: s_movk_i32 s56, 0x92
  11900: s_mov_b32 s57, 0xc00000
  11908: s_brev_b32 s58, 40
  1190c: v_add_f32_e32 v46, 0.5, v19
  11910: v_add_f32_e32 v48, 0.5, v20
  11914: s_mov_b32 s59, 0
  11918: v_mov_b32_e32 v44, -1
  1191c: s_waitcnt lgkmcnt(0)
  11920: image_load v[21:22], [v18,v17], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  1192c: v_rcp_f32_e32 v25, s61
  11930: s_buffer_load_dwordx4 s[52:55], s[32:35], 0x110
  11938: s_waitcnt vmcnt(0)
  1193c: v_add_f32_e32 v19, v21, v46
  11940: v_add_f32_e32 v20, v22, v48
  11944: v_mul_legacy_f32_e32 v21, s62, v19
  11948: v_mul_legacy_f32_e32 v22, s63, v20
  1194c: v_rcp_f32_e32 v19, s60
  11950: v_fma_f32 v23, s60, v21, -0.5
  11958: v_fma_f32 v24, s61, v22, -0.5
  11960: v_fma_f32 v47, v21, 2.0, -1.0
  11968: v_fma_f32 v21, v22, 2.0, -1.0
  11970: v_fma_f32 v53, s63, v20, v22
  11978: v_floor_f32_e32 v26, v23
  1197c: v_floor_f32_e32 v39, v24
  11980: v_fract_f32_e32 v24, v24
  11984: v_fract_f32_e32 v23, v23
  11988: v_cmp_lt_f32_e64 s2, |v21|, 1.0
  11990: v_add_f32_e32 v52, 1.0, v26
  11994: v_add_f32_e32 v51, 1.0, v39
  11998: v_sub_f32_e32 v42, 1.0, v24
  1199c: v_mul_legacy_f32_e32 v26, v24, v23
  119a0: v_cmp_lt_f32_e64 s1, |v47|, 1.0
  119a8: v_mul_legacy_f32_e32 v39, v52, v19
  119ac: v_mul_legacy_f32_e32 v40, v51, v25
  119b0: v_sub_f32_e32 v25, 1.0, v23
  119b4: v_mov_b32_e32 v19, 1.0
  119b8: s_and_b32 s1, s1, s2
  119bc: image_gather4_lz v[55:58], v[39:40], s[8:15], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  119c4: v_mul_legacy_f32_e32 v21, v42, v25
  119c8: v_mul_legacy_f32_e32 v42, v42, v23
  119cc: v_mul_legacy_f32_e32 v25, v25, v24
  119d0: s_waitcnt vmcnt(0)
  119d4: v_cvt_f32_ubyte0_e32 v20, v58
  119d8: v_cvt_f32_ubyte0_e32 v22, v57
  119dc: v_cvt_f32_ubyte0_e32 v23, v55
  119e0: v_cvt_f32_ubyte0_e32 v24, v56
  119e4: v_bfe_u32 v54, v57, 8, 4
  119ec: v_mul_legacy_f32_e32 v39, 0x3b808081, v20            ; 0x3b808081=0.003921569f
  119f4: v_bfe_u32 v50, v55, 8, 4
  119fc: v_bfe_u32 v55, v56, 8, 4
  11a04: v_mul_legacy_f32_e32 v40, 0x3b808081, v22            ; 0x3b808081=0.003921569f
  11a0c: v_bfe_u32 v49, v58, 8, 4
  11a14: v_mul_legacy_f32_e32 v45, 0x3b808081, v23            ; 0x3b808081=0.003921569f
  11a1c: v_mul_legacy_f32_e32 v56, 0x3b808081, v24            ; 0x3b808081=0.003921569f
  11a24: v_cvt_f32_ubyte0_e32 v41, v54
  11a28: v_mul_legacy_f32_e32 v43, v40, v40
  11a2c: v_cvt_f32_ubyte0_e32 v22, v49
  11a30: v_mul_legacy_f32_e32 v24, v45, v45
  11a34: v_cvt_f32_ubyte0_e32 v20, v50
  11a38: v_cvt_f32_ubyte0_e32 v23, v55
  11a3c: v_mul_legacy_f32_e32 v39, v39, v39
  11a40: v_mul_legacy_f32_e32 v40, v56, v56
  11a44: v_mov_b32_e32 v45, v32
  11a48: s_and_saveexec_b32 s51, s1
  11a4c: s_cbranch_execz 0xe0                                 ; -> L_11dd0
  11a50: s_load_dwordx8 s[32:39], s[80:81], 0xe0
  11a58: v_mul_legacy_f32_e32 v19, s62, v52
  11a5c: v_mul_legacy_f32_e32 v44, s63, v51
  11a60: v_add_f32_e64 v51, s48, s48
  11a68: v_mov_b32_e32 v52, 0x40400000                        ; 0x40400000=3f
  11a70: v_cmp_gt_f32_e64 s1, 0, v11
  11a78: v_add_f32_e32 v45, v48, v48
  11a7c: v_sub_f32_e32 v48, 1.0, v53
  11a80: v_mul_legacy_f32_e64 v57, |v11|, v51
  11a88: v_cmp_ne_u32_e64 s2, 0, v54
  11a90: v_cndmask_b32_e64 v59, 0x41900000, v52, s1           ; 0x41900000=18f
  11a9c: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  11aa4: s_buffer_load_dwordx4 s[68:71], s[40:43], 16
  11aac: s_buffer_load_dwordx4 s[72:75], s[40:43], 28
  11ab4: s_buffer_load_dwordx4 s[64:67], s[40:43], 40
  11abc: v_rcp_f32_e32 v56, s61
  11ac0: v_add_f32_e32 v46, v46, v46
  11ac4: v_fma_f32 v45, -v45, s63, 1.0
  11acc: v_cmp_ne_u32_e64 s1, 0, v55
  11ad4: v_max_f32_e32 v58, 1.0, v38
  11ad8: s_waitcnt lgkmcnt(0)
  11adc: image_gather4_lz v[51:54], [v19,v44], s[32:39], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  11ae8: v_fma_f32 v46, v46, s62, -1.0
  11af0: v_cmp_ne_u32_e64 s3, 0, v50
  11af8: v_cmp_ne_u32_e64 s6, 0, v49
  11b00: v_mov_b32_e32 v19, 1.0
  11b04: v_mul_legacy_f32_e32 v44, v57, v56
  11b08: v_fma_f32 v55, s13, v48, s14
  11b10: v_fma_f32 v56, s9, v48, s10
  11b18: v_fma_f32 v48, s17, v48, s18
  11b20: v_fma_f32 v57, v45, s73, s74
  11b28: v_fma_f32 v60, v45, s69, s70
  11b30: v_fmac_f32_e32 v55, s12, v47
  11b34: v_fmac_f32_e32 v56, s8, v47
  11b38: v_fma_f32 v45, v45, s65, s66
  11b40: v_fmac_f32_e32 v48, s16, v47
  11b44: v_mul_f32_e32 v47, v58, v59
  11b48: v_fmac_f32_e32 v57, s72, v46
  11b4c: v_fmac_f32_e32 v60, s68, v46
  11b50: v_fmac_f32_e32 v45, s64, v46
  11b54: v_mul_legacy_f32_e32 v46, v47, v44
  11b58: v_mov_b32_e32 v44, -1
  11b5c: s_waitcnt vmcnt(0)
  11b60: v_mul_legacy_f32_e64 v47, v55, |v53|
  11b68: v_mul_legacy_f32_e64 v61, v55, |v52|
  11b70: v_mul_legacy_f32_e64 v50, v55, |v54|
  11b78: v_mul_legacy_f32_e64 v58, v56, |v53|
  11b80: v_mul_legacy_f32_e64 v55, v55, |v51|
  11b88: v_fma_f32 v47, v57, |v11|, -v47
  11b90: v_fma_f32 v61, v57, |v11|, -v61
  11b98: v_mul_legacy_f32_e64 v62, v56, |v52|
  11ba0: v_mul_legacy_f32_e64 v49, v56, |v54|
  11ba8: v_fma_f32 v50, v57, |v11|, -v50
  11bb0: v_fma_f32 v55, v57, |v11|, -v55
  11bb8: v_mul_legacy_f32_e64 v53, v48, |v53|
  11bc0: v_fma_f32 v58, v60, |v11|, -v58
  11bc8: v_mul_legacy_f32_e64 v52, v48, |v52|
  11bd0: v_add_f32_e32 v47, s21, v47
  11bd4: v_fma_f32 v57, v60, |v11|, -v62
  11bdc: v_mul_legacy_f32_e64 v56, v56, |v51|
  11be4: v_add_f32_e32 v61, s21, v61
  11be8: v_mul_legacy_f32_e64 v54, v48, |v54|
  11bf0: v_fma_f32 v49, v60, |v11|, -v49
  11bf8: v_add_f32_e32 v50, s21, v50
  11bfc: v_fma_f32 v53, v45, |v11|, -v53
  11c04: v_fma_f32 v52, v45, |v11|, -v52
  11c0c: v_mul_legacy_f32_e64 v62, -s53, v47
  11c14: v_add_f32_e32 v58, s20, v58
  11c18: v_mul_legacy_f32_e32 v47, v47, v47
  11c1c: v_mul_legacy_f32_e64 v48, v48, |v51|
  11c24: v_fma_f32 v51, v60, |v11|, -v56
  11c2c: v_add_f32_e32 v56, s20, v57
  11c30: v_mul_legacy_f32_e64 v57, -s53, v61
  11c38: v_mul_legacy_f32_e32 v60, v61, v61
  11c3c: v_add_f32_e32 v55, s21, v55
  11c40: v_fma_f32 v54, v45, |v11|, -v54
  11c48: v_mul_legacy_f32_e64 v59, -s53, v50
  11c50: v_add_f32_e32 v49, s20, v49
  11c54: v_mul_legacy_f32_e32 v50, v50, v50
  11c58: v_fma_f32 v45, v45, |v11|, -v48
  11c60: v_add_f32_e32 v48, s20, v51
  11c64: v_mul_legacy_f32_e64 v51, -s53, v55
  11c6c: v_mul_legacy_f32_e32 v55, v55, v55
  11c70: v_add_f32_e32 v53, s22, v53
  11c74: v_fmac_f32_e64 v62, -s52, v58
  11c7c: v_fmac_f32_e32 v47, v58, v58
  11c80: v_add_f32_e32 v52, s22, v52
  11c84: v_fmac_f32_e64 v57, -s52, v56
  11c8c: v_fmac_f32_e32 v60, v56, v56
  11c90: v_add_f32_e32 v54, s22, v54
  11c94: v_fmac_f32_e64 v59, -s52, v49
  11c9c: v_fmac_f32_e32 v50, v49, v49
  11ca0: v_fmac_f32_e64 v62, -s54, v53
  11ca8: v_fmac_f32_e32 v47, v53, v53
  11cac: v_add_f32_e32 v45, s22, v45
  11cb0: v_fmac_f32_e64 v51, -s52, v48
  11cb8: v_fmac_f32_e32 v55, v48, v48
  11cbc: v_fmac_f32_e64 v57, -s54, v52
  11cc4: v_fmac_f32_e32 v60, v52, v52
  11cc8: v_fmac_f32_e64 v59, -s54, v54
  11cd0: v_fmac_f32_e32 v50, v54, v54
  11cd4: v_fmac_f32_e64 v51, -s54, v45
  11cdc: v_fmac_f32_e32 v55, v45, v45
  11ce0: v_fmac_f32_e64 v47, -v62, v62
  11ce8: v_fmac_f32_e64 v60, -v57, v57
  11cf0: v_fmac_f32_e64 v50, -v59, v59
  11cf8: v_fmac_f32_e64 v55, -v51, v51
  11d00: v_sqrt_f32_e32 v45, v47
  11d04: v_sqrt_f32_e32 v47, v60
  11d08: v_sqrt_f32_e32 v48, v50
  11d0c: v_cmp_lt_f32_e64 s10, v45, v46
  11d14: v_sqrt_f32_e32 v49, v55
  11d18: v_cmp_lt_f32_e64 s9, v47, v46
  11d20: s_and_b32 s2, s2, s10
  11d24: v_cndmask_b32_e64 v45, 0, 1.0, s2
  11d2c: v_cmp_lt_f32_e64 s8, v48, v46
  11d34: s_and_b32 s1, s1, s9
  11d38: v_mul_legacy_f32_e32 v42, v42, v45
  11d3c: v_cmp_lt_f32_e64 s7, v49, v46
  11d44: v_cndmask_b32_e64 v46, 0, 1.0, s1
  11d4c: s_and_b32 s1, s6, s8
  11d50: v_cndmask_b32_e64 v47, 0, 1.0, s1
  11d58: s_and_b32 s1, s3, s7
  11d5c: v_mul_legacy_f32_e32 v26, v26, v46
  11d60: v_cndmask_b32_e64 v48, 0, 1.0, s1
  11d68: s_mov_b32 s1, exec_lo
  11d6c: v_fma_f32 v45, v21, v47, v42
  11d74: v_mul_legacy_f32_e32 v46, v21, v47
  11d78: v_fma_f32 v49, v25, v48, v26
  11d80: v_mul_legacy_f32_e32 v21, v25, v48
  11d84: v_add_f32_e32 v25, v45, v49
  11d88: v_mov_b32_e32 v45, v32
  11d8c: v_cmpx_lt_f32_e32 0x38d1b717, v25                    ; 0x38d1b717=0.0001f
  11d94: s_cbranch_execz 14                                   ; -> L_11dd0
  11d98: v_rcp_f32_e32 v47, v25
  11d9c: v_mul_legacy_f32_e32 v42, v47, v42
  11da0: v_mul_legacy_f32_e32 v44, v47, v46
  11da4: v_mul_legacy_f32_e32 v26, v47, v26
  11da8: v_mul_legacy_f32_e32 v19, v41, v42
  11dac: v_mul_legacy_f32_e32 v45, v43, v42
  11db0: v_fmac_f32_e32 v19, v22, v44
  11db4: v_fmac_f32_e32 v45, v39, v44
  11db8: v_mul_legacy_f32_e32 v22, v47, v21
  11dbc: v_mov_b32_e32 v44, 0
  11dc0: v_fmac_f32_e32 v19, v23, v26
  11dc4: v_fmac_f32_e32 v45, v40, v26
  11dc8: v_fmac_f32_e32 v19, v20, v22
  11dcc: v_fmac_f32_e32 v45, v24, v22
L_11dd0:
  11dd0: s_mov_b32 exec_lo, s51
  11dd4: v_cmp_eq_u32_e64 s1, -1, v44
  11ddc: v_cndmask_b32_e64 v20, 0, 1, s1
  11de4: s_and_saveexec_b32 s2, s1
  11de8: v_rcp_f32_e64 v21, |v11|
  11df0: v_fma_f32 v23, -v14, v21, 1.0
  11df8: v_cmp_ge_f32_e64 s1, |v23|, v37
  11e00: v_cndmask_b32_e64 v20, 0, v20, s1
  11e08: s_mov_b32 exec_lo, s2
  11e0c: v_cmp_ne_u32_e64 s1, 0, v20
  11e14: v_cndmask_b32_e64 v20, 0, -1, s1
L_11e1c:
  11e1c: s_mov_b32 exec_lo, s50
  11e20: s_mov_b32 s1, exec_lo
  11e24: v_cmpx_eq_u32_e32 -1, v20
  11e28: s_cbranch_execz 65                                   ; -> L_11f30
  11e2c: v_rcp_f32_e32 v20, v14
  11e30: v_mul_legacy_f32_e32 v45, 0x3e800000, v29            ; 0x3e800000=0.25f
  11e38: v_rcp_f32_e64 v26, |v35|
  11e40: v_fmac_f32_e32 v45, 0x3e800000, v32                  ; 0x3e800000=0.25f
  11e48: v_rcp_f32_e64 v22, |v36|
  11e50: v_fma_f32 v20, -|v11|, v20, 1.0
  11e58: v_fmac_f32_e32 v45, 0x3e800000, v9                   ; 0x3e800000=0.25f
  11e60: v_rcp_f32_e64 v21, |v34|
  11e68: v_fma_f32 v19, -|v11|, v26, 1.0
  11e70: v_cmp_gt_f32_e64 s2, 0x3ccccccd, |v20|               ; 0x3ccccccd=0.025f
  11e7c: v_fmac_f32_e32 v45, 0x3e800000, v8                   ; 0x3e800000=0.25f
  11e84: v_fma_f32 v22, -|v11|, v22, 1.0
  11e8c: v_cmp_gt_f32_e64 s3, 0x3ccccccd, |v19|               ; 0x3ccccccd=0.025f
  11e98: v_mov_b32_e32 v19, 0
  11e9c: v_fma_f32 v11, -|v11|, v21, 1.0
  11ea4: v_cmp_gt_f32_e64 s7, 0x3ccccccd, |v22|               ; 0x3ccccccd=0.025f
  11eb0: s_or_b32 s8, s2, s3
  11eb4: v_cndmask_b32_e64 v22, 0, 1.0, s3
  11ebc: v_cndmask_b32_e64 v21, 0, 1.0, s2
  11ec4: v_cmp_gt_f32_e64 s6, 0x3ccccccd, |v11|               ; 0x3ccccccd=0.025f
  11ed0: v_cndmask_b32_e64 v20, 0, 1.0, s7
  11ed8: v_cndmask_b32_e64 v42, 0, 1.0, s6
  11ee0: s_or_b32 s2, s8, s6
  11ee4: s_or_b32 s2, s2, s7
  11ee8: s_and_saveexec_b32 s2, s2
  11eec: s_cbranch_execz 16                                   ; -> L_11f30
  11ef0: v_add_f32_e32 v19, v21, v22
  11ef4: v_add_f32_e32 v26, v42, v20
  11ef8: v_add_f32_e32 v19, v19, v26
  11efc: v_rcp_f32_e32 v23, v19
  11f00: v_mul_legacy_f32_e32 v22, v23, v22
  11f04: v_mul_legacy_f32_e32 v21, v23, v21
  11f08: v_mul_legacy_f32_e32 v20, v23, v20
  11f0c: v_mul_legacy_f32_e32 v45, v29, v22
  11f10: v_mul_legacy_f32_e32 v19, v31, v22
  11f14: v_mul_legacy_f32_e32 v22, v23, v42
  11f18: v_fmac_f32_e32 v45, v32, v21
  11f1c: v_fmac_f32_e32 v19, v30, v21
  11f20: v_fmac_f32_e32 v45, v9, v20
  11f24: v_fmac_f32_e32 v19, v33, v20
  11f28: v_fmac_f32_e32 v45, v8, v22
  11f2c: v_fmac_f32_e32 v19, v27, v22
L_11f30:
  11f30: s_mov_b32 exec_lo, s1
  11f34: v_cmp_le_f32_e64 s1, 0x39800000, v45                 ; 0x39800000=0.0002441406f
  11f40: s_and_b32 s2, s84, exec_lo
  11f44: v_cndmask_b32_e64 v11, 0, v45, s1
  11f4c: s_and_b32 s1, s84, exec_lo
  11f50: s_ff1_i32_b32 s1, s1
  11f54: v_readlane_b32 s1, v11, s1
  11f5c: v_cmp_eq_f32_e64 s1, s1, v11
  11f64: s_and_b32 s1, s1, s2
  11f68: s_xor_b32 s1, s1, s2
  11f6c: s_bcnt1_i32_b32 s1, s1
  11f70: s_cbranch_scc1 15                                    ; -> L_11fb0
  11f74: v_cmp_ne_u32_e64 s1, 0, v6
  11f7c: v_cmp_eq_f32_e64 s3, 0, v11
  11f84: v_cmp_ne_u32_e64 s2, 0, v10
  11f8c: v_cmp_eq_f32_e64 s6, 1.0, v11
  11f94: s_and_b32 s1, s1, s3
  11f98: v_cndmask_b32_e64 v6, 0, 1, s1
  11fa0: s_and_b32 s1, s2, s6
  11fa4: v_cndmask_b32_e64 v10, 0, 1, s1
  11fac: s_branch 4                                           ; -> L_11fc0
L_11fb0:
  11fb0: v_mov_b32_e32 v6, 0
  11fb4: s_mov_b32 s77, 0
  11fb8: v_mov_b32_e32 v10, v6
  11fbc: s_nop 0
L_11fc0:
  11fc0: s_and_saveexec_b32 s1, s84
  11fc4: s_cbranch_execz 16                                   ; -> L_12008
  11fc8: v_sqrt_f32_e32 v11, v11
  11fcc: v_add_f32_e32 v19, 0.5, v19
  11fd0: v_cvt_u32_f32_e32 v19, v19
  11fd4: v_fma_f32 v11, 0x437f0000, v11, 0.5                  ; 0x437f0000=255f
  11fe0: v_min_u32_e32 v19, 15, v19
  11fe4: v_cvt_u32_f32_e32 v22, v11
  11fe8: v_lshl_or_b32 v19, v19, 8, v22
  11ff0: v_mov_b32_e32 v20, v19
  11ff4: v_mov_b32_e32 v21, v19
  11ff8: v_mov_b32_e32 v22, v19
  11ffc: image_store v[19:22], [v18,v17], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_12008:
  12008: s_mov_b32 exec_lo, s1
  1200c: s_load_dwordx8 s[16:23], s[80:81], 0xc0
  12014: s_load_dwordx8 s[8:15], s[4:5], 0x320
  1201c: s_mov_b32 s50, exec_lo
  12020: s_waitcnt lgkmcnt(0)
  12024: image_load v11, [v16,v15], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  12030: image_load v17, [v16,v15], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  1203c: s_waitcnt vmcnt(1)
  12040: v_sub_f32_e32 v11, v1, v11
  12044: s_waitcnt vmcnt(0)
  12048: v_lshrrev_b32_e32 v18, 6, v17
  1204c: v_and_b32_e32 v19, 3, v17
  12050: v_and_b32_e32 v17, 7, v17
  12054: v_rcp_f32_e32 v11, v11
  12058: v_and_b32_e32 v18, 1, v18
  1205c: v_cmp_eq_u32_e64 s2, 1, v19
  12064: v_cmp_eq_u32_e64 s1, 2, v17
  1206c: v_cmp_eq_u32_e64 s3, 1, v18
  12074: s_or_b32 s1, s2, s1
  12078: v_mul_legacy_f32_e32 v11, s49, v11
  1207c: s_or_b32 s1, s3, s1
  12080: v_cndmask_b32_e64 v11, v11, -v11, s1
  12088: v_cmpx_eq_u32_e32 -1, v28
  1208c: s_cbranch_execz 30                                   ; -> L_12108
  12090: v_rcp_f32_e64 v17, |v11|
  12098: v_mov_b32_e32 v18, -1
  1209c: s_mov_b32 s2, exec_lo
  120a0: v_fma_f32 v17, -v14, v17, 1.0
  120a8: v_cmpx_gt_f32_e64 0x3ca3d70a, |v17|                  ; 0x3ca3d70a=0.02f
  120b4: v_cmp_gt_f32_e64 s1, 0, v11
  120bc: v_cndmask_b32_e64 v18, 0, -1, s0
  120c4: v_cndmask_b32_e64 v17, 0, -1, s1
  120cc: v_cmp_lt_f32_e64 s1, 0, v11
  120d4: v_add_co_ci_u32_e64 v17, s1, 0, v17, s1
  120dc: v_cmp_lt_f32_e64 s1, 0, v0
  120e4: v_add_co_ci_u32_e64 v18, s1, 0, v18, s1
  120ec: v_cmp_ne_u32_e64 s1, v17, v18
  120f4: v_cndmask_b32_e64 v18, 0, -1, s1
  120fc: s_mov_b32 exec_lo, s2
  12100: v_mov_b32_e32 v17, 0
  12104: v_mov_b32_e32 v43, v32
L_12108:
  12108: s_andn2_b32 exec_lo, s50, exec_lo
  1210c: s_cbranch_execz 0x152                                ; -> L_12658
  12110: s_load_dwordx8 s[16:23], s[80:81], 0x100
  12118: v_cvt_f32_u32_e32 v18, v15
  1211c: s_buffer_load_dwordx4 s[60:63], s[40:43], 68
  12124: s_load_dwordx4 s[32:35], s[80:81], null
  1212c: s_load_dwordx8 s[8:15], s[80:81], 0xa0
  12134: v_cvt_f32_u32_e32 v17, v16
  12138: v_add_f32_e32 v46, 0.5, v18
  1213c: s_movk_i32 s56, 0x92
  12140: s_mov_b32 s57, 0xc00000
  12148: s_brev_b32 s58, 40
  1214c: v_add_f32_e32 v44, 0.5, v17
  12150: s_mov_b32 s59, 0
  12154: v_mov_b32_e32 v42, -1
  12158: s_waitcnt lgkmcnt(0)
  1215c: image_load v[18:19], [v16,v15], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  12168: v_rcp_f32_e32 v23, s61
  1216c: s_buffer_load_dwordx4 s[52:55], s[32:35], 0x110
  12174: s_waitcnt vmcnt(0)
  12178: v_add_f32_e32 v17, v18, v44
  1217c: v_add_f32_e32 v18, v19, v46
  12180: v_mul_legacy_f32_e32 v19, s62, v17
  12184: v_mul_legacy_f32_e32 v20, s63, v18
  12188: v_rcp_f32_e32 v17, s60
  1218c: v_fma_f32 v21, s60, v19, -0.5
  12194: v_fma_f32 v22, s61, v20, -0.5
  1219c: v_fma_f32 v45, v19, 2.0, -1.0
  121a4: v_fma_f32 v19, v20, 2.0, -1.0
  121ac: v_fma_f32 v51, s63, v18, v20
  121b4: v_floor_f32_e32 v24, v21
  121b8: v_floor_f32_e32 v25, v22
  121bc: v_fract_f32_e32 v22, v22
  121c0: v_fract_f32_e32 v21, v21
  121c4: v_cmp_lt_f32_e64 s2, |v19|, 1.0
  121cc: v_add_f32_e32 v50, 1.0, v24
  121d0: v_add_f32_e32 v49, 1.0, v25
  121d4: v_sub_f32_e32 v26, 1.0, v22
  121d8: v_cmp_lt_f32_e64 s1, |v45|, 1.0
  121e0: v_mul_legacy_f32_e32 v24, v50, v17
  121e4: v_mul_legacy_f32_e32 v25, v49, v23
  121e8: v_sub_f32_e32 v23, 1.0, v21
  121ec: v_mul_legacy_f32_e32 v40, v26, v21
  121f0: v_mov_b32_e32 v17, 1.0
  121f4: s_and_b32 s1, s1, s2
  121f8: image_gather4_lz v[53:56], v[24:25], s[8:15], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  12200: v_mul_legacy_f32_e32 v24, v22, v21
  12204: v_mul_legacy_f32_e32 v19, v26, v23
  12208: v_mul_legacy_f32_e32 v23, v23, v22
  1220c: s_waitcnt vmcnt(0)
  12210: v_cvt_f32_ubyte0_e32 v18, v56
  12214: v_cvt_f32_ubyte0_e32 v20, v55
  12218: v_cvt_f32_ubyte0_e32 v21, v53
  1221c: v_cvt_f32_ubyte0_e32 v22, v54
  12220: v_bfe_u32 v52, v55, 8, 4
  12228: v_mul_legacy_f32_e32 v25, 0x3b808081, v18            ; 0x3b808081=0.003921569f
  12230: v_bfe_u32 v48, v53, 8, 4
  12238: v_bfe_u32 v53, v54, 8, 4
  12240: v_mul_legacy_f32_e32 v26, 0x3b808081, v20            ; 0x3b808081=0.003921569f
  12248: v_bfe_u32 v47, v56, 8, 4
  12250: v_mul_legacy_f32_e32 v43, 0x3b808081, v21            ; 0x3b808081=0.003921569f
  12258: v_mul_legacy_f32_e32 v54, 0x3b808081, v22            ; 0x3b808081=0.003921569f
  12260: v_cvt_f32_ubyte0_e32 v39, v52
  12264: v_mul_legacy_f32_e32 v41, v26, v26
  12268: v_cvt_f32_ubyte0_e32 v20, v47
  1226c: v_mul_legacy_f32_e32 v22, v43, v43
  12270: v_cvt_f32_ubyte0_e32 v18, v48
  12274: v_cvt_f32_ubyte0_e32 v21, v53
  12278: v_mul_legacy_f32_e32 v25, v25, v25
  1227c: v_mul_legacy_f32_e32 v26, v54, v54
  12280: v_mov_b32_e32 v43, v32
  12284: s_and_saveexec_b32 s51, s1
  12288: s_cbranch_execz 0xe0                                 ; -> L_1260c
  1228c: s_load_dwordx8 s[32:39], s[80:81], 0xe0
  12294: v_mul_legacy_f32_e32 v17, s62, v50
  12298: v_mul_legacy_f32_e32 v42, s63, v49
  1229c: v_add_f32_e64 v49, s48, s48
  122a4: v_mov_b32_e32 v50, 0x40400000                        ; 0x40400000=3f
  122ac: v_cmp_gt_f32_e64 s1, 0, v11
  122b4: v_add_f32_e32 v43, v46, v46
  122b8: v_sub_f32_e32 v46, 1.0, v51
  122bc: v_mul_legacy_f32_e64 v55, |v11|, v49
  122c4: v_cmp_ne_u32_e64 s2, 0, v52
  122cc: v_cndmask_b32_e64 v57, 0x41900000, v50, s1           ; 0x41900000=18f
  122d8: s_buffer_load_dwordx16 s[8:23], s[44:47], null
  122e0: s_buffer_load_dwordx4 s[68:71], s[40:43], 16
  122e8: s_buffer_load_dwordx4 s[72:75], s[40:43], 28
  122f0: s_buffer_load_dwordx4 s[64:67], s[40:43], 40
  122f8: v_rcp_f32_e32 v54, s61
  122fc: v_add_f32_e32 v44, v44, v44
  12300: v_fma_f32 v43, -v43, s63, 1.0
  12308: v_cmp_ne_u32_e64 s1, 0, v53
  12310: v_max_f32_e32 v56, 1.0, v38
  12314: s_waitcnt lgkmcnt(0)
  12318: image_gather4_lz v[49:52], [v17,v42], s[32:39], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  12324: v_fma_f32 v44, v44, s62, -1.0
  1232c: v_cmp_ne_u32_e64 s3, 0, v48
  12334: v_cmp_ne_u32_e64 s6, 0, v47
  1233c: v_mov_b32_e32 v17, 1.0
  12340: v_mul_legacy_f32_e32 v42, v55, v54
  12344: v_fma_f32 v53, s13, v46, s14
  1234c: v_fma_f32 v54, s9, v46, s10
  12354: v_fma_f32 v46, s17, v46, s18
  1235c: v_fma_f32 v55, v43, s73, s74
  12364: v_fma_f32 v58, v43, s69, s70
  1236c: v_fmac_f32_e32 v53, s12, v45
  12370: v_fmac_f32_e32 v54, s8, v45
  12374: v_fma_f32 v43, v43, s65, s66
  1237c: v_fmac_f32_e32 v46, s16, v45
  12380: v_mul_f32_e32 v45, v56, v57
  12384: v_fmac_f32_e32 v55, s72, v44
  12388: v_fmac_f32_e32 v58, s68, v44
  1238c: v_fmac_f32_e32 v43, s64, v44
  12390: v_mul_legacy_f32_e32 v44, v45, v42
  12394: v_mov_b32_e32 v42, -1
  12398: s_waitcnt vmcnt(0)
  1239c: v_mul_legacy_f32_e64 v45, v53, |v51|
  123a4: v_mul_legacy_f32_e64 v59, v53, |v50|
  123ac: v_mul_legacy_f32_e64 v48, v53, |v52|
  123b4: v_mul_legacy_f32_e64 v56, v54, |v51|
  123bc: v_mul_legacy_f32_e64 v53, v53, |v49|
  123c4: v_fma_f32 v45, v55, |v11|, -v45
  123cc: v_fma_f32 v59, v55, |v11|, -v59
  123d4: v_mul_legacy_f32_e64 v60, v54, |v50|
  123dc: v_mul_legacy_f32_e64 v47, v54, |v52|
  123e4: v_fma_f32 v48, v55, |v11|, -v48
  123ec: v_fma_f32 v53, v55, |v11|, -v53
  123f4: v_mul_legacy_f32_e64 v51, v46, |v51|
  123fc: v_fma_f32 v56, v58, |v11|, -v56
  12404: v_mul_legacy_f32_e64 v50, v46, |v50|
  1240c: v_add_f32_e32 v45, s21, v45
  12410: v_fma_f32 v55, v58, |v11|, -v60
  12418: v_mul_legacy_f32_e64 v54, v54, |v49|
  12420: v_add_f32_e32 v59, s21, v59
  12424: v_mul_legacy_f32_e64 v52, v46, |v52|
  1242c: v_fma_f32 v47, v58, |v11|, -v47
  12434: v_add_f32_e32 v48, s21, v48
  12438: v_fma_f32 v51, v43, |v11|, -v51
  12440: v_fma_f32 v50, v43, |v11|, -v50
  12448: v_mul_legacy_f32_e64 v60, -s53, v45
  12450: v_add_f32_e32 v56, s20, v56
  12454: v_mul_legacy_f32_e32 v45, v45, v45
  12458: v_mul_legacy_f32_e64 v46, v46, |v49|
  12460: v_fma_f32 v49, v58, |v11|, -v54
  12468: v_add_f32_e32 v54, s20, v55
  1246c: v_mul_legacy_f32_e64 v55, -s53, v59
  12474: v_mul_legacy_f32_e32 v58, v59, v59
  12478: v_add_f32_e32 v53, s21, v53
  1247c: v_fma_f32 v52, v43, |v11|, -v52
  12484: v_mul_legacy_f32_e64 v57, -s53, v48
  1248c: v_add_f32_e32 v47, s20, v47
  12490: v_mul_legacy_f32_e32 v48, v48, v48
  12494: v_fma_f32 v43, v43, |v11|, -v46
  1249c: v_add_f32_e32 v46, s20, v49
  124a0: v_mul_legacy_f32_e64 v49, -s53, v53
  124a8: v_mul_legacy_f32_e32 v53, v53, v53
  124ac: v_add_f32_e32 v51, s22, v51
  124b0: v_fmac_f32_e64 v60, -s52, v56
  124b8: v_fmac_f32_e32 v45, v56, v56
  124bc: v_add_f32_e32 v50, s22, v50
  124c0: v_fmac_f32_e64 v55, -s52, v54
  124c8: v_fmac_f32_e32 v58, v54, v54
  124cc: v_add_f32_e32 v52, s22, v52
  124d0: v_fmac_f32_e64 v57, -s52, v47
  124d8: v_fmac_f32_e32 v48, v47, v47
  124dc: v_fmac_f32_e64 v60, -s54, v51
  124e4: v_fmac_f32_e32 v45, v51, v51
  124e8: v_add_f32_e32 v43, s22, v43
  124ec: v_fmac_f32_e64 v49, -s52, v46
  124f4: v_fmac_f32_e32 v53, v46, v46
  124f8: v_fmac_f32_e64 v55, -s54, v50
  12500: v_fmac_f32_e32 v58, v50, v50
  12504: v_fmac_f32_e64 v57, -s54, v52
  1250c: v_fmac_f32_e32 v48, v52, v52
  12510: v_fmac_f32_e64 v49, -s54, v43
  12518: v_fmac_f32_e32 v53, v43, v43
  1251c: v_fmac_f32_e64 v45, -v60, v60
  12524: v_fmac_f32_e64 v58, -v55, v55
  1252c: v_fmac_f32_e64 v48, -v57, v57
  12534: v_fmac_f32_e64 v53, -v49, v49
  1253c: v_sqrt_f32_e32 v43, v45
  12540: v_sqrt_f32_e32 v45, v58
  12544: v_sqrt_f32_e32 v46, v48
  12548: v_cmp_lt_f32_e64 s10, v43, v44
  12550: v_sqrt_f32_e32 v47, v53
  12554: v_cmp_lt_f32_e64 s9, v45, v44
  1255c: s_and_b32 s2, s2, s10
  12560: v_cndmask_b32_e64 v43, 0, 1.0, s2
  12568: v_cmp_lt_f32_e64 s8, v46, v44
  12570: s_and_b32 s1, s1, s9
  12574: v_mul_legacy_f32_e32 v40, v40, v43
  12578: v_cmp_lt_f32_e64 s7, v47, v44
  12580: v_cndmask_b32_e64 v47, 0, 1.0, s1
  12588: s_and_b32 s1, s6, s8
  1258c: v_cndmask_b32_e64 v45, 0, 1.0, s1
  12594: s_and_b32 s1, s3, s7
  12598: v_mul_legacy_f32_e32 v24, v24, v47
  1259c: v_cndmask_b32_e64 v46, 0, 1.0, s1
  125a4: s_mov_b32 s1, exec_lo
  125a8: v_fma_f32 v43, v19, v45, v40
  125b0: v_mul_legacy_f32_e32 v44, v19, v45
  125b4: v_fma_f32 v47, v23, v46, v24
  125bc: v_mul_legacy_f32_e32 v19, v23, v46
  125c0: v_add_f32_e32 v23, v43, v47
  125c4: v_mov_b32_e32 v43, v32
  125c8: v_cmpx_lt_f32_e32 0x38d1b717, v23                    ; 0x38d1b717=0.0001f
  125d0: s_cbranch_execz 14                                   ; -> L_1260c
  125d4: v_rcp_f32_e32 v46, v23
  125d8: v_mul_legacy_f32_e32 v40, v46, v40
  125dc: v_mul_legacy_f32_e32 v42, v46, v44
  125e0: v_mul_legacy_f32_e32 v24, v46, v24
  125e4: v_mul_legacy_f32_e32 v17, v39, v40
  125e8: v_mul_legacy_f32_e32 v43, v41, v40
  125ec: v_fmac_f32_e32 v17, v20, v42
  125f0: v_fmac_f32_e32 v43, v25, v42
  125f4: v_mul_legacy_f32_e32 v20, v46, v19
  125f8: v_mov_b32_e32 v42, 0
  125fc: v_fmac_f32_e32 v17, v21, v24
  12600: v_fmac_f32_e32 v43, v26, v24
  12604: v_fmac_f32_e32 v17, v18, v20
  12608: v_fmac_f32_e32 v43, v22, v20
L_1260c:
  1260c: s_mov_b32 exec_lo, s51
  12610: v_cmp_eq_u32_e64 s1, -1, v42
  12618: v_cndmask_b32_e64 v18, 0, 1, s1
  12620: s_and_saveexec_b32 s2, s1
  12624: v_rcp_f32_e64 v19, |v11|
  1262c: v_fma_f32 v19, -v14, v19, 1.0
  12634: v_cmp_ge_f32_e64 s1, |v19|, v37
  1263c: v_cndmask_b32_e64 v18, 0, v18, s1
  12644: s_mov_b32 exec_lo, s2
  12648: v_cmp_ne_u32_e64 s1, 0, v18
  12650: v_cndmask_b32_e64 v18, 0, -1, s1
L_12658:
  12658: s_mov_b32 exec_lo, s50
  1265c: s_mov_b32 s1, exec_lo
  12660: v_cmpx_eq_u32_e32 -1, v18
  12664: s_cbranch_execz 65                                   ; -> L_1276c
  12668: v_rcp_f32_e64 v17, |v35|
  12670: v_mul_legacy_f32_e32 v43, 0x3e800000, v29            ; 0x3e800000=0.25f
  12678: v_rcp_f32_e32 v18, v14
  1267c: v_fmac_f32_e32 v43, 0x3e800000, v32                  ; 0x3e800000=0.25f
  12684: v_rcp_f32_e64 v20, |v36|
  1268c: v_fma_f32 v17, -|v11|, v17, 1.0
  12694: v_fmac_f32_e32 v43, 0x3e800000, v9                   ; 0x3e800000=0.25f
  1269c: v_rcp_f32_e64 v22, |v34|
  126a4: v_fma_f32 v18, -|v11|, v18, 1.0
  126ac: v_cmp_gt_f32_e64 s3, 0x3ccccccd, |v17|               ; 0x3ccccccd=0.025f
  126b8: v_mov_b32_e32 v17, 0
  126bc: v_fmac_f32_e32 v43, 0x3e800000, v8                   ; 0x3e800000=0.25f
  126c4: v_fma_f32 v20, -|v11|, v20, 1.0
  126cc: v_cmp_gt_f32_e64 s2, 0x3ccccccd, |v18|               ; 0x3ccccccd=0.025f
  126d8: v_fma_f32 v11, -|v11|, v22, 1.0
  126e0: v_cmp_gt_f32_e64 s7, 0x3ccccccd, |v20|               ; 0x3ccccccd=0.025f
  126ec: s_or_b32 s8, s2, s3
  126f0: v_cndmask_b32_e64 v20, 0, 1.0, s3
  126f8: v_cndmask_b32_e64 v19, 0, 1.0, s2
  12700: v_cmp_gt_f32_e64 s6, 0x3ccccccd, |v11|               ; 0x3ccccccd=0.025f
  1270c: v_cndmask_b32_e64 v18, 0, 1.0, s7
  12714: v_cndmask_b32_e64 v11, 0, 1.0, s6
  1271c: s_or_b32 s2, s8, s6
  12720: s_or_b32 s2, s2, s7
  12724: s_and_saveexec_b32 s2, s2
  12728: s_cbranch_execz 16                                   ; -> L_1276c
  1272c: v_add_f32_e32 v17, v19, v20
  12730: v_add_f32_e32 v23, v11, v18
  12734: v_add_f32_e32 v17, v17, v23
  12738: v_rcp_f32_e32 v21, v17
  1273c: v_mul_legacy_f32_e32 v22, v21, v20
  12740: v_mul_legacy_f32_e32 v19, v21, v19
  12744: v_mul_legacy_f32_e32 v18, v21, v18
  12748: v_mul_legacy_f32_e32 v43, v29, v22
  1274c: v_mul_legacy_f32_e32 v17, v31, v22
  12750: v_mul_legacy_f32_e32 v22, v21, v11
  12754: v_fmac_f32_e32 v43, v32, v19
  12758: v_fmac_f32_e32 v17, v30, v19
  1275c: v_fmac_f32_e32 v43, v9, v18
  12760: v_fmac_f32_e32 v17, v33, v18
  12764: v_fmac_f32_e32 v43, v8, v22
  12768: v_fmac_f32_e32 v17, v27, v22
L_1276c:
  1276c: s_mov_b32 exec_lo, s1
  12770: v_cmp_le_f32_e64 s1, 0x39800000, v43                 ; 0x39800000=0.0002441406f
  1277c: s_and_b32 s2, s84, exec_lo
  12780: v_cndmask_b32_e64 v11, 0, v43, s1
  12788: s_and_b32 s1, s84, exec_lo
  1278c: s_ff1_i32_b32 s1, s1
  12790: v_readlane_b32 s1, v11, s1
  12798: v_cmp_eq_f32_e64 s1, s1, v11
  127a0: s_and_b32 s1, s1, s2
  127a4: s_xor_b32 s1, s1, s2
  127a8: s_bcnt1_i32_b32 s1, s1
  127ac: s_cbranch_scc1 15                                    ; -> L_127ec
  127b0: v_cmp_ne_u32_e64 s1, 0, v6
  127b8: v_cmp_eq_f32_e64 s3, 0, v11
  127c0: v_cmp_ne_u32_e64 s2, 0, v10
  127c8: v_cmp_eq_f32_e64 s6, 1.0, v11
  127d0: s_and_b32 s1, s1, s3
  127d4: v_cndmask_b32_e64 v6, 0, 1, s1
  127dc: s_and_b32 s1, s2, s6
  127e0: v_cndmask_b32_e64 v10, 0, 1, s1
  127e8: s_branch 3                                           ; -> L_127f8
L_127ec:
  127ec: v_mov_b32_e32 v6, 0
  127f0: s_mov_b32 s77, 0
  127f4: v_mov_b32_e32 v10, v6
L_127f8:
  127f8: s_and_saveexec_b32 s1, s84
  127fc: s_cbranch_execz 16                                   ; -> L_12840
  12800: v_sqrt_f32_e32 v11, v11
  12804: v_add_f32_e32 v17, 0.5, v17
  12808: v_cvt_u32_f32_e32 v17, v17
  1280c: v_fma_f32 v11, 0x437f0000, v11, 0.5                  ; 0x437f0000=255f
  12818: v_min_u32_e32 v17, 15, v17
  1281c: v_cvt_u32_f32_e32 v11, v11
  12820: v_lshl_or_b32 v17, v17, 8, v11
  12828: v_mov_b32_e32 v18, v17
  1282c: v_mov_b32_e32 v19, v17
  12830: v_mov_b32_e32 v20, v17
  12834: image_store v[17:20], [v16,v15], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_12840:
  12840: s_mov_b32 exec_lo, s1
  12844: s_load_dwordx8 s[12:19], s[80:81], 0xc0
  1284c: s_load_dwordx8 s[4:11], s[4:5], 0x320
  12854: s_waitcnt lgkmcnt(0)
  12858: image_load v11, v[12:13], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  12860: image_load v15, v[12:13], s[4:11] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  12868: s_waitcnt vmcnt(1)
  1286c: v_sub_f32_e32 v1, v1, v11
  12870: s_waitcnt vmcnt(0)
  12874: v_lshrrev_b32_e32 v11, 6, v15
  12878: v_and_b32_e32 v16, 3, v15
  1287c: v_and_b32_e32 v15, 7, v15
  12880: v_rcp_f32_e32 v1, v1
  12884: v_and_b32_e32 v11, 1, v11
  12888: v_cmp_eq_u32_e64 s2, 1, v16
  12890: v_cmp_eq_u32_e64 s1, 2, v15
  12898: v_cmp_eq_u32_e64 s3, 1, v11
  128a0: s_or_b32 s1, s2, s1
  128a4: v_mul_legacy_f32_e32 v1, s49, v1
  128a8: s_or_b32 s1, s3, s1
  128ac: s_mov_b32 s49, exec_lo
  128b0: v_cndmask_b32_e64 v1, v1, -v1, s1
  128b8: v_cmpx_eq_u32_e32 -1, v28
  128bc: s_cbranch_execz 30                                   ; -> L_12938
  128c0: v_rcp_f32_e64 v11, |v1|
  128c8: s_mov_b32 s2, exec_lo
  128cc: v_fma_f32 v15, -v14, v11, 1.0
  128d4: v_mov_b32_e32 v11, -1
  128d8: v_cmpx_gt_f32_e64 0x3ca3d70a, |v15|                  ; 0x3ca3d70a=0.02f
  128e4: v_cmp_gt_f32_e64 s1, 0, v1
  128ec: v_cndmask_b32_e64 v15, 0, -1, s0
  128f4: v_cmp_lt_f32_e64 s0, 0, v1
  128fc: v_cndmask_b32_e64 v11, 0, -1, s1
  12904: v_add_co_ci_u32_e64 v11, s0, 0, v11, s0
  1290c: v_cmp_lt_f32_e64 s0, 0, v0
  12914: v_add_co_ci_u32_e64 v0, s0, 0, v15, s0
  1291c: v_cmp_ne_u32_e64 s0, v11, v0
  12924: v_cndmask_b32_e64 v11, 0, -1, s0
  1292c: s_mov_b32 exec_lo, s2
  12930: v_mov_b32_e32 v0, 0
  12934: v_mov_b32_e32 v39, v32
L_12938:
  12938: s_andn2_b32 exec_lo, s49, exec_lo
  1293c: s_cbranch_execz 0x152                                ; -> L_12e88
  12940: s_load_dwordx8 s[8:15], s[80:81], 0x100
  12948: s_buffer_load_dwordx4 s[56:59], s[40:43], 68
  12950: s_load_dwordx4 s[16:19], s[80:81], null
  12958: s_load_dwordx8 s[0:7], s[80:81], 0xa0
  12960: v_cvt_f32_u32_e32 v0, v12
  12964: v_cvt_f32_u32_e32 v11, v13
  12968: s_movk_i32 s92, 0x92
  1296c: s_mov_b32 s93, 0xc00000
  12974: s_brev_b32 s94, 40
  12978: v_add_f32_e32 v40, 0.5, v0
  1297c: v_add_f32_e32 v42, 0.5, v11
  12980: s_mov_b32 s95, 0
  12984: v_mov_b32_e32 v26, -1
  12988: s_waitcnt lgkmcnt(0)
  1298c: image_load v[15:16], v[12:13], s[8:15] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  12994: v_rcp_f32_e32 v19, s57
  12998: s_buffer_load_dwordx4 s[20:23], s[16:19], 0x110
  129a0: s_waitcnt vmcnt(0)
  129a4: v_add_f32_e32 v0, v15, v40
  129a8: v_add_f32_e32 v11, v16, v42
  129ac: v_mul_legacy_f32_e32 v15, s58, v0
  129b0: v_mul_legacy_f32_e32 v16, s59, v11
  129b4: v_rcp_f32_e32 v0, s56
  129b8: v_fma_f32 v17, s56, v15, -0.5
  129c0: v_fma_f32 v18, s57, v16, -0.5
  129c8: v_fma_f32 v41, v15, 2.0, -1.0
  129d0: v_fma_f32 v15, v16, 2.0, -1.0
  129d8: v_fma_f32 v47, s59, v11, v16
  129e0: v_floor_f32_e32 v20, v17
  129e4: v_floor_f32_e32 v21, v18
  129e8: v_fract_f32_e32 v18, v18
  129ec: v_fract_f32_e32 v17, v17
  129f0: v_add_f32_e32 v46, 1.0, v20
  129f4: v_add_f32_e32 v45, 1.0, v21
  129f8: v_sub_f32_e32 v22, 1.0, v18
  129fc: v_mul_legacy_f32_e32 v20, v46, v0
  12a00: v_mul_legacy_f32_e32 v21, v45, v19
  12a04: v_sub_f32_e32 v19, 1.0, v17
  12a08: v_mul_legacy_f32_e32 v24, v22, v17
  12a0c: v_mov_b32_e32 v0, 1.0
  12a10: image_gather4_lz v[49:52], v[20:21], s[0:7], s[92:95] dmask:0x1 dim:SQ_RSRC_IMG_2D
  12a18: v_cmp_lt_f32_e64 s1, |v15|, 1.0
  12a20: v_mul_legacy_f32_e32 v20, v18, v17
  12a24: v_mul_legacy_f32_e32 v15, v22, v19
  12a28: v_mul_legacy_f32_e32 v19, v19, v18
  12a2c: v_cmp_lt_f32_e64 s0, |v41|, 1.0
  12a34: s_and_b32 s0, s0, s1
  12a38: s_waitcnt vmcnt(0)
  12a3c: v_cvt_f32_ubyte0_e32 v11, v52
  12a40: v_cvt_f32_ubyte0_e32 v16, v51
  12a44: v_cvt_f32_ubyte0_e32 v17, v49
  12a48: v_cvt_f32_ubyte0_e32 v18, v50
  12a4c: v_bfe_u32 v48, v51, 8, 4
  12a54: v_mul_legacy_f32_e32 v21, 0x3b808081, v11            ; 0x3b808081=0.003921569f
  12a5c: v_bfe_u32 v44, v49, 8, 4
  12a64: v_bfe_u32 v49, v50, 8, 4
  12a6c: v_mul_legacy_f32_e32 v22, 0x3b808081, v16            ; 0x3b808081=0.003921569f
  12a74: v_bfe_u32 v43, v52, 8, 4
  12a7c: v_mul_legacy_f32_e32 v39, 0x3b808081, v17            ; 0x3b808081=0.003921569f
  12a84: v_mul_legacy_f32_e32 v50, 0x3b808081, v18            ; 0x3b808081=0.003921569f
  12a8c: v_cvt_f32_ubyte0_e32 v23, v48
  12a90: v_mul_legacy_f32_e32 v25, v22, v22
  12a94: v_cvt_f32_ubyte0_e32 v16, v43
  12a98: v_mul_legacy_f32_e32 v18, v39, v39
  12a9c: v_cvt_f32_ubyte0_e32 v11, v44
  12aa0: v_cvt_f32_ubyte0_e32 v17, v49
  12aa4: v_mul_legacy_f32_e32 v21, v21, v21
  12aa8: v_mul_legacy_f32_e32 v22, v50, v50
  12aac: v_mov_b32_e32 v39, v32
  12ab0: s_waitcnt lgkmcnt(0)
  12ab4: s_and_saveexec_b32 s23, s0
  12ab8: s_cbranch_execz 0xe0                                 ; -> L_12e3c
  12abc: s_load_dwordx8 s[32:39], s[80:81], 0xe0
  12ac4: v_add_f32_e32 v39, v42, v42
  12ac8: v_mul_legacy_f32_e32 v0, s58, v46
  12acc: v_sub_f32_e32 v42, 1.0, v47
  12ad0: v_add_f32_e64 v47, s48, s48
  12ad8: v_mul_legacy_f32_e32 v26, s59, v45
  12adc: v_mov_b32_e32 v46, 0x40400000                        ; 0x40400000=3f
  12ae4: v_cmp_gt_f32_e64 s0, 0, v1
  12aec: v_cmp_ne_u32_e64 s1, 0, v48
  12af4: v_mul_legacy_f32_e64 v51, |v1|, v47
  12afc: s_buffer_load_dwordx16 s[4:19], s[44:47], null
  12b04: s_buffer_load_dwordx4 s[44:47], s[40:43], 16
  12b0c: v_cndmask_b32_e64 v52, 0x41900000, v46, s0           ; 0x41900000=18f
  12b18: s_buffer_load_dwordx4 s[60:63], s[40:43], 28
  12b20: s_buffer_load_dwordx4 s[40:43], s[40:43], 40
  12b28: v_rcp_f32_e32 v50, s57
  12b2c: v_add_f32_e32 v40, v40, v40
  12b30: v_fma_f32 v39, -v39, s59, 1.0
  12b38: v_cmp_ne_u32_e64 s0, 0, v49
  12b40: v_max_f32_e32 v38, 1.0, v38
  12b44: s_waitcnt lgkmcnt(0)
  12b48: image_gather4_lz v[45:48], [v0,v26], s[32:39], s[92:95] dmask:0x1 dim:SQ_RSRC_IMG_2D
  12b54: v_fma_f32 v40, v40, s58, -1.0
  12b5c: v_cmp_ne_u32_e64 s3, 0, v43
  12b64: v_cmp_ne_u32_e64 s2, 0, v44
  12b6c: v_mov_b32_e32 v0, 1.0
  12b70: v_mul_legacy_f32_e32 v26, v51, v50
  12b74: v_fma_f32 v49, s9, v42, s10
  12b7c: v_fma_f32 v50, s5, v42, s6
  12b84: v_fma_f32 v53, v39, s45, s46
  12b8c: v_fma_f32 v51, v39, s61, s62
  12b94: v_fma_f32 v42, s13, v42, s14
  12b9c: v_fmac_f32_e32 v49, s8, v41
  12ba0: v_fma_f32 v39, v39, s41, s42
  12ba8: v_fmac_f32_e32 v50, s4, v41
  12bac: v_fmac_f32_e32 v51, s60, v40
  12bb0: v_fmac_f32_e32 v42, s12, v41
  12bb4: v_mul_f32_e32 v41, v38, v52
  12bb8: v_fmac_f32_e32 v53, s44, v40
  12bbc: v_fmac_f32_e32 v39, s40, v40
  12bc0: v_mul_legacy_f32_e32 v38, v41, v26
  12bc4: v_mov_b32_e32 v26, -1
  12bc8: s_waitcnt vmcnt(0)
  12bcc: v_mul_legacy_f32_e64 v40, v49, |v47|
  12bd4: v_mul_legacy_f32_e64 v54, v49, |v46|
  12bdc: v_mul_legacy_f32_e64 v43, v49, |v48|
  12be4: v_mul_legacy_f32_e64 v41, v50, |v48|
  12bec: v_mul_legacy_f32_e64 v44, v42, |v48|
  12bf4: v_mul_legacy_f32_e64 v48, v50, |v47|
  12bfc: v_fma_f32 v40, v51, |v1|, -v40
  12c04: v_mul_legacy_f32_e64 v49, v49, |v45|
  12c0c: v_mul_legacy_f32_e64 v55, v50, |v46|
  12c14: v_fma_f32 v54, v51, |v1|, -v54
  12c1c: v_fma_f32 v43, v51, |v1|, -v43
  12c24: v_mul_legacy_f32_e64 v47, v42, |v47|
  12c2c: v_mul_legacy_f32_e64 v46, v42, |v46|
  12c34: v_fma_f32 v49, v51, |v1|, -v49
  12c3c: v_fma_f32 v48, v53, |v1|, -v48
  12c44: v_add_f32_e32 v40, s17, v40
  12c48: v_fma_f32 v51, v53, |v1|, -v55
  12c50: v_mul_legacy_f32_e64 v50, v50, |v45|
  12c58: v_add_f32_e32 v54, s17, v54
  12c5c: v_fma_f32 v41, v53, |v1|, -v41
  12c64: v_add_f32_e32 v43, s17, v43
  12c68: v_fma_f32 v47, v39, |v1|, -v47
  12c70: v_fma_f32 v46, v39, |v1|, -v46
  12c78: v_mul_legacy_f32_e64 v55, -s21, v40
  12c80: v_add_f32_e32 v48, s16, v48
  12c84: v_mul_legacy_f32_e32 v40, v40, v40
  12c88: v_mul_legacy_f32_e64 v42, v42, |v45|
  12c90: v_fma_f32 v45, v53, |v1|, -v50
  12c98: v_add_f32_e32 v50, s16, v51
  12c9c: v_mul_legacy_f32_e64 v51, -s21, v54
  12ca4: v_mul_legacy_f32_e32 v53, v54, v54
  12ca8: v_add_f32_e32 v49, s17, v49
  12cac: v_fma_f32 v44, v39, |v1|, -v44
  12cb4: v_mul_legacy_f32_e64 v52, -s21, v43
  12cbc: v_add_f32_e32 v41, s16, v41
  12cc0: v_mul_legacy_f32_e32 v43, v43, v43
  12cc4: v_fma_f32 v39, v39, |v1|, -v42
  12ccc: v_add_f32_e32 v42, s16, v45
  12cd0: v_mul_legacy_f32_e64 v45, -s21, v49
  12cd8: v_add_f32_e32 v47, s18, v47
  12cdc: v_fmac_f32_e64 v55, -s20, v48
  12ce4: v_fmac_f32_e32 v40, v48, v48
  12ce8: v_mul_legacy_f32_e32 v48, v49, v49
  12cec: v_add_f32_e32 v46, s18, v46
  12cf0: v_fmac_f32_e64 v51, -s20, v50
  12cf8: v_fmac_f32_e32 v53, v50, v50
  12cfc: v_add_f32_e32 v44, s18, v44
  12d00: v_fmac_f32_e64 v52, -s20, v41
  12d08: v_fmac_f32_e32 v43, v41, v41
  12d0c: v_fmac_f32_e64 v55, -s22, v47
  12d14: v_fmac_f32_e32 v40, v47, v47
  12d18: v_add_f32_e32 v39, s18, v39
  12d1c: v_fmac_f32_e64 v45, -s20, v42
  12d24: v_fmac_f32_e32 v48, v42, v42
  12d28: v_fmac_f32_e64 v51, -s22, v46
  12d30: v_fmac_f32_e32 v53, v46, v46
  12d34: v_fmac_f32_e64 v52, -s22, v44
  12d3c: v_fmac_f32_e32 v43, v44, v44
  12d40: v_fmac_f32_e64 v45, -s22, v39
  12d48: v_fmac_f32_e32 v48, v39, v39
  12d4c: v_fmac_f32_e64 v40, -v55, v55
  12d54: v_fmac_f32_e64 v53, -v51, v51
  12d5c: v_fmac_f32_e64 v43, -v52, v52
  12d64: v_fmac_f32_e64 v48, -v45, v45
  12d6c: v_sqrt_f32_e32 v39, v40
  12d70: v_sqrt_f32_e32 v40, v53
  12d74: v_sqrt_f32_e32 v41, v43
  12d78: v_cmp_lt_f32_e64 s7, v39, v38
  12d80: v_sqrt_f32_e32 v43, v48
  12d84: v_cmp_lt_f32_e64 s6, v40, v38
  12d8c: s_and_b32 s1, s1, s7
  12d90: v_cmp_lt_f32_e64 s5, v41, v38
  12d98: s_and_b32 s0, s0, s6
  12d9c: v_cndmask_b32_e64 v39, 0, 1.0, s0
  12da4: v_cmp_lt_f32_e64 s4, v43, v38
  12dac: v_cndmask_b32_e64 v38, 0, 1.0, s1
  12db4: s_and_b32 s0, s3, s5
  12db8: v_mul_legacy_f32_e32 v20, v20, v39
  12dbc: v_cndmask_b32_e64 v46, 0, 1.0, s0
  12dc4: s_and_b32 s0, s2, s4
  12dc8: v_mul_legacy_f32_e32 v24, v24, v38
  12dcc: v_cndmask_b32_e64 v41, 0, 1.0, s0
  12dd4: s_mov_b32 s0, exec_lo
  12dd8: v_mul_legacy_f32_e32 v38, v15, v46
  12ddc: v_fma_f32 v39, v15, v46, v24
  12de4: v_fma_f32 v42, v19, v41, v20
  12dec: v_mul_legacy_f32_e32 v15, v19, v41
  12df0: v_add_f32_e32 v19, v39, v42
  12df4: v_mov_b32_e32 v39, v32
  12df8: v_cmpx_lt_f32_e32 0x38d1b717, v19                    ; 0x38d1b717=0.0001f
  12e00: s_cbranch_execz 14                                   ; -> L_12e3c
  12e04: v_rcp_f32_e32 v41, v19
  12e08: v_mul_legacy_f32_e32 v24, v41, v24
  12e0c: v_mul_legacy_f32_e32 v26, v41, v38
  12e10: v_mul_legacy_f32_e32 v20, v41, v20
  12e14: v_mul_legacy_f32_e32 v0, v23, v24
  12e18: v_mul_legacy_f32_e32 v39, v25, v24
  12e1c: v_fmac_f32_e32 v0, v16, v26
  12e20: v_fmac_f32_e32 v39, v21, v26
  12e24: v_mul_legacy_f32_e32 v21, v41, v15
  12e28: v_mov_b32_e32 v26, 0
  12e2c: v_fmac_f32_e32 v0, v17, v20
  12e30: v_fmac_f32_e32 v39, v22, v20
  12e34: v_fmac_f32_e32 v0, v11, v21
  12e38: v_fmac_f32_e32 v39, v18, v21
L_12e3c:
  12e3c: s_mov_b32 exec_lo, s23
  12e40: v_cmp_eq_u32_e64 s0, -1, v26
  12e48: v_cndmask_b32_e64 v11, 0, 1, s0
  12e50: s_and_saveexec_b32 s1, s0
  12e54: v_rcp_f32_e64 v15, |v1|
  12e5c: v_fma_f32 v15, -v14, v15, 1.0
  12e64: v_cmp_ge_f32_e64 s0, |v15|, v37
  12e6c: v_cndmask_b32_e64 v11, 0, v11, s0
  12e74: s_mov_b32 exec_lo, s1
  12e78: v_cmp_ne_u32_e64 s0, 0, v11
  12e80: v_cndmask_b32_e64 v11, 0, -1, s0
L_12e88:
  12e88: s_mov_b32 exec_lo, s49
  12e8c: s_mov_b32 s0, exec_lo
  12e90: v_cmpx_eq_u32_e32 -1, v11
  12e94: s_cbranch_execz 65                                   ; -> L_12f9c
  12e98: v_rcp_f32_e32 v11, v14
  12e9c: v_mul_legacy_f32_e32 v39, 0x3e800000, v29            ; 0x3e800000=0.25f
  12ea4: v_rcp_f32_e64 v0, |v35|
  12eac: v_fmac_f32_e32 v39, 0x3e800000, v32                  ; 0x3e800000=0.25f
  12eb4: v_rcp_f32_e64 v15, |v36|
  12ebc: v_fma_f32 v11, -|v1|, v11, 1.0
  12ec4: v_fmac_f32_e32 v39, 0x3e800000, v9                   ; 0x3e800000=0.25f
  12ecc: v_rcp_f32_e64 v14, |v34|
  12ed4: v_fma_f32 v0, -|v1|, v0, 1.0
  12edc: v_cmp_gt_f32_e64 s1, 0x3ccccccd, |v11|               ; 0x3ccccccd=0.025f
  12ee8: v_fmac_f32_e32 v39, 0x3e800000, v8                   ; 0x3e800000=0.25f
  12ef0: v_fma_f32 v15, -|v1|, v15, 1.0
  12ef8: v_cmp_gt_f32_e64 s2, 0x3ccccccd, |v0|                ; 0x3ccccccd=0.025f
  12f04: v_mov_b32_e32 v0, 0
  12f08: v_fma_f32 v1, -|v1|, v14, 1.0
  12f10: v_cmp_gt_f32_e64 s4, 0x3ccccccd, |v15|               ; 0x3ccccccd=0.025f
  12f1c: s_or_b32 s5, s1, s2
  12f20: v_cndmask_b32_e64 v15, 0, 1.0, s2
  12f28: v_cndmask_b32_e64 v14, 0, 1.0, s1
  12f30: v_cmp_gt_f32_e64 s3, 0x3ccccccd, |v1|                ; 0x3ccccccd=0.025f
  12f3c: v_cndmask_b32_e64 v11, 0, 1.0, s4
  12f44: v_cndmask_b32_e64 v1, 0, 1.0, s3
  12f4c: s_or_b32 s1, s5, s3
  12f50: s_or_b32 s1, s1, s4
  12f54: s_and_saveexec_b32 s1, s1
  12f58: s_cbranch_execz 16                                   ; -> L_12f9c
  12f5c: v_add_f32_e32 v0, v14, v15
  12f60: v_add_f32_e32 v19, v1, v11
  12f64: v_add_f32_e32 v0, v0, v19
  12f68: v_rcp_f32_e32 v16, v0
  12f6c: v_mul_legacy_f32_e32 v0, v16, v15
  12f70: v_mul_legacy_f32_e32 v17, v16, v14
  12f74: v_mul_legacy_f32_e32 v14, v16, v11
  12f78: v_mul_legacy_f32_e32 v1, v16, v1
  12f7c: v_mul_legacy_f32_e32 v39, v29, v0
  12f80: v_mul_legacy_f32_e32 v0, v31, v0
  12f84: v_fmac_f32_e32 v39, v32, v17
  12f88: v_fmac_f32_e32 v0, v30, v17
  12f8c: v_fmac_f32_e32 v39, v9, v14
  12f90: v_fmac_f32_e32 v0, v33, v14
  12f94: v_fmac_f32_e32 v39, v8, v1
  12f98: v_fmac_f32_e32 v0, v27, v1
L_12f9c:
  12f9c: s_mov_b32 exec_lo, s0
  12fa0: v_cmp_le_f32_e64 s0, 0x39800000, v39                 ; 0x39800000=0.0002441406f
  12fac: s_and_b32 s1, s84, exec_lo
  12fb0: v_cndmask_b32_e64 v1, 0, v39, s0
  12fb8: s_and_b32 s0, s84, exec_lo
  12fbc: s_ff1_i32_b32 s0, s0
  12fc0: v_readlane_b32 s0, v1, s0
  12fc8: v_cmp_eq_f32_e64 s0, s0, v1
  12fd0: s_and_b32 s0, s0, s1
  12fd4: s_xor_b32 s0, s0, s1
  12fd8: s_bcnt1_i32_b32 s0, s0
  12fdc: s_cbranch_scc1 16                                    ; -> L_13020
  12fe0: v_cmp_ne_u32_e64 s0, 0, v6
  12fe8: v_cmp_eq_f32_e64 s2, 0, v1
  12ff0: v_cmp_ne_u32_e64 s1, 0, v10
  12ff8: v_cmp_eq_f32_e64 s3, 1.0, v1
  13000: s_and_b32 s0, s0, s2
  13004: v_cndmask_b32_e64 v6, 0, 0x80, s0
  13010: s_and_b32 s0, s1, s3
  13014: v_cndmask_b32_e64 v11, 0, 32, s0
  1301c: s_branch 4                                           ; -> L_13030
L_13020:
  13020: v_mov_b32_e32 v6, 0
  13024: s_mov_b32 s77, 0
  13028: v_mov_b32_e32 v11, v6
  1302c: s_nop 0
L_13030:
  13030: s_and_saveexec_b32 s0, s84
  13034: s_cbranch_execz 15                                   ; -> L_13074
  13038: v_sqrt_f32_e32 v1, v1
  1303c: v_add_f32_e32 v0, 0.5, v0
  13040: v_cvt_u32_f32_e32 v0, v0
  13044: v_fma_f32 v1, 0x437f0000, v1, 0.5                    ; 0x437f0000=255f
  13050: v_min_u32_e32 v0, 15, v0
  13054: v_cvt_u32_f32_e32 v1, v1
  13058: v_lshl_or_b32 v14, v0, 8, v1
  13060: v_mov_b32_e32 v15, v14
  13064: v_mov_b32_e32 v16, v14
  13068: v_mov_b32_e32 v17, v14
  1306c: image_store v[14:17], v[12:13], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_13074:
  13074: s_mov_b32 exec_lo, s0
  13078: v_cmp_eq_u32_e64 s0, -1, v28
  13080: v_mov_b32_e32 v1, 0
  13084: v_cndmask_b32_e64 v0, 0, 2, s0
  1308c: s_xor_b32 s0, s0, -1
  13090: v_or3_b32 v0, v6, v0, v11
  13098: s_and_saveexec_b32 s1, s0
  1309c: s_cbranch_execz 20                                   ; -> L_130f0
  130a0: v_cmp_nle_f32_e64 s0, 0, v7
  130a8: s_and_b32 s3, s84, exec_lo
  130ac: v_mov_b32_e32 v1, 0
  130b0: s_and_b32 s2, s0, exec_lo
  130b4: s_and_b32 s2, s2, s3
  130b8: s_xor_b32 s2, s2, s3
  130bc: s_bcnt1_i32_b32 s2, s2
  130c0: s_cbranch_scc0 11                                    ; -> L_130f0
  130c4: s_or_b32 s2, vcc_lo, s0
  130c8: s_and_b32 s0, s84, exec_lo
  130cc: s_and_b32 s2, s2, exec_lo
  130d0: s_and_b32 s2, s2, s0
  130d4: s_xor_b32 s0, s2, s0
  130d8: s_bcnt1_i32_b32 s0, s0
  130dc: s_cselect_b32 s0, 0, 1
  130e0: v_cmp_ne_u32_e64 s0, s0, 0
  130e8: v_cndmask_b32_e64 v1, 0, 16, s0
L_130f0:
  130f0: s_mov_b32 exec_lo, s1
  130f4: s_and_saveexec_b32 s0, s84
  130f8: s_cbranch_execz 24                                   ; -> L_1315c
  130fc: s_load_dwordx8 s[8:15], s[80:81], 0x140
  13104: v_or_b32_e32 v6, v0, v1
  13108: s_load_dwordx8 s[0:7], s[80:81], 0x120
  13110: v_mul_legacy_f32_e64 v0, 0x3caaaaab, s76             ; 0x3caaaaab=0.02083333f
  1311c: v_mov_b32_e32 v7, v6
  13120: v_mov_b32_e32 v8, v6
  13124: v_mov_b32_e32 v9, v6
  13128: s_waitcnt lgkmcnt(0)
  1312c: image_store v[6:9], v[4:5], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  13134: v_cmp_ne_u32_e64 s8, s77, 0
  1313c: v_cndmask_b32_e64 v6, v0, 0, s8
  13144: v_cndmask_b32_e64 v7, 1.0, 0, s8
  1314c: v_mov_b32_e32 v8, v6
  13150: v_mov_b32_e32 v9, v6
  13154: image_store v[6:9], v[4:5], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1315c:
  1315c: s_endpgm
L_13160:
  13160: s_branch -4731                                       ; -> L_e778
  13164: s_nop 0
L_13168:
  13168: s_branch -14437                                      ; -> L_4fd8
  1316c: s_endpgm
  13170: s_endpgm

; === EMBEDDED CONSTANT POOL (64 bytes / 16 dwords) ===
;   +0000: 0x00000000 0x00000000 0x00000000 0x00000002  | f32:          0          0          0 2.8026e-45
;   +0010: 0x00000001 0x00000001 0x00000001 0x00000003  | f32: 1.4013e-45 1.4013e-45 1.4013e-45 4.2039e-45
;   +0020: 0x00000000 0x00000001 0x00000000 0x00000003  | f32:          0 1.4013e-45          0 4.2039e-45
;   +0030: 0x00000001 0x00000000 0x00000001 0x00000002  | f32: 1.4013e-45          0 1.4013e-45 2.8026e-45
