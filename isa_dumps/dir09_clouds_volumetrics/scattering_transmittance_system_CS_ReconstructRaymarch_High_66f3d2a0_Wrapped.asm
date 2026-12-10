; ============================================================================
; SHADER: scattering_transmittance_system:CS_ReconstructRaymarch_High_66f3d2a0_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x46a8 (17728B, header) | INSNS: 3158 | BAD: 0 | CONST_POOL: 432B
; ----------------------------------------------------------------------------
; USED RESOURCES (52 entries):
;   sampler root=immediate_sampler slot= 2 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=18 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot=17 sgpr=s0  tbl_off=0x000 (  0) reg=  4 stride=0 dw=4
;   sampler root=immediate_sampler slot=20 sgpr=s0  tbl_off=0x000 (  0) reg=  7 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x030 ( 48) reg= 90 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x040 ( 64) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x058 ( 88) reg= 23 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x068 (104) reg= 91 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a8 (168) reg=110 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d8 (216) reg=108 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x110 (272) reg=263 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x120 (288) reg= 34 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x138 (312) reg=284 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x160 (352) reg=262 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x198 (408) reg= 73 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1f8 (504) reg=109 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x200 (512) reg= 33 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x258 (600) reg= 50 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2c8 (712) reg= 24 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2e8 (744) reg=111 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x318 (792) reg= 10 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x328 (808) reg= 11 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x338 (824) reg= 13 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 10 stride=340 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=311 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=276 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=274 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=269 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=340 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=273 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=314 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg=266 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg=341 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg=310 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg=338 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg=275 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x070 (112) reg=337 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x078 (120) reg=272 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x080 (128) reg= 21 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x088 (136) reg= 31 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x090 (144) reg= 25 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x098 (152) reg= 23 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0a0 (160) reg= 22 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0a8 (168) reg= 32 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0b0 (176) reg= 20 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0b8 (184) reg= 29 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0c0 (192) reg= 26 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x0c8 (200) reg= 18 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x0d0 (208) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=46 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=29 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=248 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=90 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=18 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=311 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=276 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=274 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=269 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=340 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=273 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: v_lshl_add_u32 v4, s7, 3, v0
  000c: v_lshl_add_u32 v5, s8, 3, v1
  0014: s_getpc_b64 s[10:11]
  0018: s_add_u32 s10, s10, 0x452c
  0020: s_addc_u32 s11, s11, 0
  0024: s_mov_b32 s88, s5
  0028: s_mov_b32 s89, 0
  002c: v_and_b32_e32 v2, 1, v4
  0030: v_lshlrev_b32_e32 v3, 1, v5
  0034: s_load_dwordx8 s[20:27], s[88:89], 0x120
  003c: s_load_dwordx8 s[12:19], s[88:89], 0x1c0
  0044: v_lshrrev_b32_e32 v49, 1, v4
  0048: v_lshrrev_b32_e32 v50, 1, v5
  004c: v_and_or_b32 v12, v3, 2, v2
  0054: s_mov_b32 s5, 0
  0058: s_mov_b32 s6, exec_lo
  005c: s_load_dwordx4 s[60:63], s[4:5], 0xca0
  0064: s_load_dwordx4 s[44:47], s[88:89], 32
  006c: v_lshlrev_b32_e32 v2, 3, v12
  0070: s_load_dwordx4 s[64:67], s[4:5], 0xc0
  0078: v_add_co_u32 v2, vcc_lo, v2, s10
  0080: v_add_co_ci_u32_e64 v3, vcc_lo, 0, s11, vcc_lo
  0088: s_waitcnt lgkmcnt(0)
  008c: image_load v4, [v49,v50], s[20:27] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0098: global_load_dwordx2 v[2:3], v[2:3], off
  00a0: s_waitcnt vmcnt(0)
  00a4: v_lshl_add_u32 v2, v49, 1, v2
  00ac: v_lshl_add_u32 v3, v50, 1, v3
  00b4: v_cvt_f32_i32_e32 v21, v2
  00b8: image_load v9, v[2:3], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00c0: s_buffer_load_dwordx4 s[48:51], s[60:63], 0x1b0
  00c8: v_nop
  00cc: s_load_dwordx8 s[12:19], s[88:89], 96
  00d4: v_cvt_f32_i32_e32 v20, v3
  00d8: s_buffer_load_dwordx4 s[20:23], s[44:47], 28
  00e0: s_buffer_load_dwordx4 s[0:3], s[44:47], 16
  00e8: v_add_f32_e32 v6, 0.5, v21
  00ec: s_buffer_load_dwordx4 s[24:27], s[44:47], 40
  00f4: v_add_f32_e32 v5, 0.5, v20
  00f8: s_waitcnt lgkmcnt(0)
  00fc: v_mul_legacy_f32_e32 v48, s49, v5
  0100: v_mul_legacy_f32_e32 v51, s48, v6
  0104: v_fma_f32 v5, v48, -2.0, 1.0
  010c: v_fma_f32 v13, v51, 2.0, -1.0
  0114: v_fma_f32 v18, v5, s21, s22
  011c: v_fma_f32 v19, v5, s1, s2
  0124: v_fma_f32 v22, v5, s25, s26
  012c: s_buffer_load_dword s1, s[44:47], 56
  0134: v_fmac_f32_e32 v18, s20, v13
  0138: v_fmac_f32_e32 v19, s0, v13
  013c: v_fmac_f32_e32 v22, s24, v13
  0140: s_load_dwordx8 s[28:35], s[88:89], 0x100
  0148: s_load_dwordx8 s[20:27], s[88:89], 0x1e0
  0150: v_mul_legacy_f32_e32 v5, v18, v18
  0154: v_cvt_u32_f32_e32 v13, v4
  0158: v_lshl_add_u32 v4, v1, 3, v0
  0160: v_fmac_f32_e32 v5, v19, v19
  0164: v_fmac_f32_e32 v5, v22, v22
  0168: v_rsq_f32_e32 v5, v5
  016c: v_mul_legacy_f32_e32 v10, v5, v19
  0170: v_mul_legacy_f32_e32 v11, v5, v18
  0174: v_mul_legacy_f32_e32 v8, v5, v22
  0178: v_cmpx_gt_u32_e32 64, v4
  017c: s_cbranch_execz 0x74                                 ; -> L_0350
  0180: s_buffer_load_dwordx2 s[2:3], s[60:63], 0x1c8
  0188: s_lshl_b32 s0, s7, 2
  018c: s_mov_b32 s7, 0x7ffffffc
  0194: s_lshl_b32 s8, s8, 2
  0198: s_and_b32 s0, s0, s7
  019c: s_and_b32 s9, s8, s7
  01a0: s_add_i32 s7, s0, -2
  01a4: s_add_i32 s9, s9, -2
  01a8: s_mov_b32 s8, exec_lo
  01ac: s_mov_b32 s78, exec_lo
  01b0: s_branch 3                                           ; -> L_01c0
  01b4: s_nop 0
L_01b8:
  01b8: s_and_b32 exec_lo, s0, s78
  01bc: v_mov_b32_e32 v4, v5
L_01c0:
  01c0: v_and_b32_e32 v6, 7, v4
  01c4: v_lshrrev_b32_e32 v5, 3, v4
  01c8: s_mov_b32 s49, exec_lo
  01cc: v_add_nc_u32_e32 v23, s7, v6
  01d0: v_add_nc_u32_e32 v24, s9, v5
  01d4: v_or_b32_e32 v15, v23, v24
  01d8: v_cmpx_lt_i32_e32 -1, v15
  01dc: s_cbranch_execz 68                                   ; -> L_02f0
  01e0: v_cvt_f32_i32_e32 v15, v23
  01e4: v_cvt_f32_i32_e32 v16, v24
  01e8: s_waitcnt lgkmcnt(0)
  01ec: v_cmp_gt_f32_e32 vcc_lo, s2, v15
  01f0: v_cmp_gt_f32_e64 s0, s3, v16
  01f8: s_and_b32 s0, vcc_lo, s0
  01fc: s_and_saveexec_b32 s0, s0
  0200: s_cbranch_execz 41                                   ; -> L_02a8
  0204: s_nop 0
  0208: s_load_dwordx8 s[36:43], s[88:89], 0x120
  0210: v_lshlrev_b32_e32 v7, 3, v6
  0214: s_waitcnt lgkmcnt(0)
  0218: image_load v[26:27], v[23:24], s[36:43] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  0220: v_nop
  0224: s_load_dwordx8 s[36:43], s[88:89], 0x160
  022c: s_waitcnt lgkmcnt(0)
  0230: image_load v[15:17], v[23:24], s[36:43] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0238: v_nop
  023c: s_load_dwordx8 s[36:43], s[88:89], 64
  0244: s_waitcnt lgkmcnt(0)
  0248: image_load v[30:32], v[23:24], s[36:43] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0250: v_nop
  0254: s_buffer_load_dword s36, s[64:67], null
  025c: s_waitcnt vmcnt(1), lgkmcnt(0)
  0260: v_mul_legacy_f32_e32 v34, s36, v17
  0264: v_add_lshl_u32 v17, v5, v7, 4
  026c: v_mul_legacy_f32_e32 v14, s36, v15
  0270: v_mul_legacy_f32_e32 v15, s36, v16
  0274: v_mov_b32_e32 v7, v26
  0278: v_add_nc_u32_e32 v28, 0x400, v17
  0280: ds_write2_b32 v28, v34, v26 offset0:2 offset1:3
  0288: ds_write2_b32 v28, v14, v15 offset1:1
  0290: s_waitcnt vmcnt(0)
  0294: ds_write2_b32 v17, v32, v27 offset0:2 offset1:3
  029c: ds_write2_b32 v17, v30, v31 offset1:1
  02a4: s_nop 0
L_02a8:
  02a8: s_andn2_b32 exec_lo, s0, exec_lo
  02ac: s_nop 0
  02b0: v_lshlrev_b32_e32 v6, 3, v6
  02b4: v_add_lshl_u32 v5, v5, v6, 4
  02bc: v_mov_b32_e32 v6, 0
  02c0: v_add_nc_u32_e32 v7, 0x400, v5
  02c8: ds_write2_b32 v5, v6, v6 offset0:2 offset1:3
  02d0: ds_write2_b32 v7, v6, v6 offset0:2 offset1:3
  02d8: ds_write2_b32 v7, v6, v6 offset1:1
  02e0: ds_write2_b32 v5, v6, v6 offset1:1
  02e8: s_mov_b32 exec_lo, s0
  02ec: s_nop 0
L_02f0:
  02f0: s_andn2_b32 exec_lo, s49, exec_lo
  02f4: s_nop 0
  02f8: v_lshlrev_b32_e32 v6, 3, v6
  02fc: v_add_lshl_u32 v5, v5, v6, 4
  0304: v_mov_b32_e32 v6, 0
  0308: v_add_nc_u32_e32 v7, 0x400, v5
  0310: ds_write2_b32 v5, v6, v6 offset0:2 offset1:3
  0318: ds_write2_b32 v7, v6, v6 offset0:2 offset1:3
  0320: ds_write2_b32 v7, v6, v6 offset1:1
  0328: ds_write2_b32 v5, v6, v6 offset1:1
  0330: s_mov_b32 exec_lo, s49
  0334: v_add_nc_u32_e32 v5, 64, v4
  0338: s_mov_b32 s0, exec_lo
  033c: v_cmpx_gt_u32_e32 0xffffffc0, v4
  0344: s_nop 0
  0348: s_andn2_b32 s78, s78, exec_lo
  034c: s_cbranch_scc1 -102                                  ; -> L_01b8
L_0350:
  0350: s_mov_b32 exec_lo, s6
  0354: s_waitcnt vmcnt(0), lgkmcnt(0)
  0358: s_barrier
  035c: s_buffer_load_dword s0, s[60:63], 0x180
  0364: v_lshrrev_b32_e32 v7, 31, v0
  0368: s_buffer_load_dwordx2 s[6:7], s[60:63], 0x1c8
  0370: s_buffer_load_dwordx2 s[36:37], s[60:63], 0x4f8
  0378: v_mov_b32_e32 v17, 0
  037c: v_cmp_nlt_f32_e32 vcc_lo, s1, v9
  0380: v_add_nc_u32_e32 v0, v0, v7
  0384: s_mov_b32 s43, exec_lo
  0388: s_mov_b32 s78, exec_lo
  038c: v_mov_b32_e32 v52, v17
  0390: v_mov_b32_e32 v53, v17
  0394: v_ashrrev_i32_e32 v15, 1, v0
  0398: v_lshrrev_b32_e32 v0, 31, v1
  039c: v_mov_b32_e32 v33, v17
  03a0: v_mov_b32_e32 v26, v17
  03a4: v_mov_b32_e32 v27, v17
  03a8: v_mov_b32_e32 v28, v17
  03ac: v_add_nc_u32_e32 v0, v1, v0
  03b0: v_mov_b32_e32 v30, v17
  03b4: v_mov_b32_e32 v34, v17
  03b8: s_waitcnt lgkmcnt(0)
  03bc: v_cvt_u32_f32_e32 v4, s0
  03c0: v_mov_b32_e32 v35, v17
  03c4: v_ashrrev_i32_e32 v16, 1, v0
  03c8: v_mov_b32_e32 v24, v17
  03cc: v_mov_b32_e32 v23, v17
  03d0: v_readfirstlane_b32 s0, v4
  03d4: v_mov_b32_e32 v25, v17
  03d8: v_mov_b32_e32 v31, v17
  03dc: v_mov_b32_e32 v29, v17
  03e0: v_mov_b32_e32 v32, v17
  03e4: s_and_b32 s2, s0, 1
  03e8: v_cmp_eq_u32_e64 s0, v12, v13
  03f0: s_lshl_b32 s42, s2, 3
  03f4: v_mul_u32_u24_e64 v14, s2, 17
  03fc: v_mov_b32_e32 v0, v17
  0400: v_mov_b32_e32 v5, v17
  0404: v_mov_b32_e32 v4, v17
  0408: v_mov_b32_e32 v1, v17
  040c: v_mov_b32_e32 v6, v17
  0410: v_mov_b32_e32 v7, v17
  0414: v_mov_b32_e32 v43, v17
  0418: v_mov_b32_e32 v36, v17
  041c: v_mov_b32_e32 v37, v17
  0420: v_mov_b32_e32 v38, v17
  0424: v_mov_b32_e32 v39, v17
  0428: v_mov_b32_e32 v40, v17
  042c: v_mov_b32_e32 v41, v17
  0430: v_mov_b32_e32 v42, v17
  0434: s_getpc_b64 s[8:9]
  0438: s_add_u32 s8, s8, 0x412c
  0440: s_addc_u32 s9, s9, 0
  0444: s_getpc_b64 s[38:39]
  0448: s_add_u32 s38, s38, 0x422c
  0450: s_addc_u32 s39, s39, 0
  0454: s_mov_b32 s53, 0
  0458: s_xor_b32 s49, s0, -1
  045c: s_cmp_lg_u32 s53, 17
  0460: s_cbranch_scc1 13                                    ; -> L_0498
  0464: s_branch 4                                           ; -> L_0478
L_0468:
  0468: s_mov_b32 exec_lo, s3
  046c: s_add_i32 s53, s52, 1
  0470: s_cmp_lg_u32 s53, 17
  0474: s_cbranch_scc1 8                                     ; -> L_0498
L_0478:
  0478: v_cmp_lt_f32_e64 s1, 0, v42
  0480: s_or_b32 s1, vcc_lo, s1
  0484: s_or_b32 s1, s0, s1
  0488: s_and_saveexec_b32 s1, s1
  048c: s_andn2_b32 s78, s78, exec_lo
  0490: s_cbranch_scc0 0x1a2                                 ; -> L_0b1c
  0494: s_and_b32 exec_lo, s1, s78
L_0498:
  0498: s_cmp_gt_u32 s53, 16
  049c: s_cbranch_scc1 12                                    ; -> L_04d0
  04a0: v_add_nc_u32_e32 v44, s53, v14
  04a4: v_lshlrev_b32_e32 v44, 1, v44
  04a8: v_ashrrev_i32_e32 v45, 31, v44
  04ac: v_lshlrev_b64 v[44:45], 2, v[44:45]
  04b4: v_add_co_u32 v44, s1, v44, s8
  04bc: v_add_co_ci_u32_e64 v45, s1, s9, v45, s1
  04c4: v_readfirstlane_b32 s2, v44
  04c8: v_readfirstlane_b32 s3, v45
  04cc: s_branch 8                                           ; -> L_04f0
L_04d0:
  04d0: s_add_i32 s1, s53, s42
  04d4: s_lshl_b32 s1, s1, 1
  04d8: s_sub_i32 s2, s1, 34
  04dc: s_ashr_i32 s3, s2, 31
  04e0: s_lshl_b64 s[2:3], s[2:3], 2
  04e4: s_add_u32 s2, s2, s38
  04e8: s_addc_u32 s3, s3, s39
  04ec: s_nop 0
L_04f0:
  04f0: s_load_dwordx2 s[40:41], s[2:3], null
  04f8: s_mov_b32 s3, exec_lo
  04fc: s_waitcnt lgkmcnt(0)
  0500: v_add_nc_u32_e32 v47, s40, v49
  0504: v_add_nc_u32_e32 v46, s41, v50
  0508: v_or_b32_e32 v44, v46, v47
  050c: v_cmpx_lt_i32_e32 -1, v44
  0510: s_cbranch_execz 0xa9                                 ; -> L_07b8
  0514: s_nop 0
  0518: v_cvt_f32_i32_e32 v44, v47
  051c: v_cvt_f32_i32_e32 v45, v46
  0520: v_cmp_le_f32_e64 s1, s6, v44
  0528: v_cmp_le_f32_e64 s2, s7, v45
  0530: s_or_b32 s1, s1, s2
  0534: s_xor_b32 s1, s1, -1
  0538: s_and_saveexec_b32 s52, s1
  053c: s_cbranch_execz 0x9e                                 ; -> L_07b8
  0540: v_add_nc_u32_e32 v44, s41, v16
  0544: v_add_lshl_u32 v45, s40, v15, 3
  054c: image_load v[61:63], [v47,v46], s[28:35] dmask:0xb dim:SQ_RSRC_IMG_2D unorm
  0558: v_lshlrev_b32_e32 v59, 1, v46
  055c: v_add_lshl_u32 v58, v44, v45, 4
  0564: v_add_nc_u32_e32 v60, 0x520, v58
  056c: ds_read2_b32 v[44:45], v60 offset0:2 offset1:3
  0574: s_waitcnt lgkmcnt(0)
  0578: v_cvt_u32_f32_e32 v45, v45
  057c: v_lshlrev_b32_e32 v54, 1, v45
  0580: v_lshlrev_b32_e32 v45, 1, v47
  0584: v_ashrrev_i32_e32 v55, 31, v54
  0588: v_sub_nc_u32_e32 v47, v2, v45
  058c: v_lshlrev_b64 v[54:55], 2, v[54:55]
  0594: v_add_co_u32 v54, s1, v54, s10
  059c: v_add_co_ci_u32_e64 v55, s1, s11, v55, s1
  05a4: global_load_dwordx2 v[56:57], v[54:55], off
  05ac: ds_read2_b32 v[45:46], v58 offset0:72 offset1:73
  05b4: ds_read2_b32 v[54:55], v58 offset0:74 offset1:75
  05bc: v_sub_nc_u32_e32 v58, v3, v59
  05c0: s_waitcnt lgkmcnt(0)
  05c4: v_sub_f32_e32 v64, v55, v9
  05c8: s_waitcnt vmcnt(1)
  05cc: v_cmp_gt_f32_e64 s1, v63, v17
  05d4: v_max_f32_e32 v17, v63, v17
  05d8: v_cndmask_b32_e64 v52, v52, v62, s1
  05e0: v_cndmask_b32_e64 v53, v53, v61, s1
  05e8: s_waitcnt vmcnt(0)
  05ec: v_sub_nc_u32_e32 v47, v47, v56
  05f0: v_sub_nc_u32_e32 v56, v58, v57
  05f4: v_cvt_f32_i32_e32 v47, v47
  05f8: v_cvt_f32_i32_e32 v58, v56
  05fc: ds_read2_b32 v[56:57], v60 offset1:1
  0604: v_mul_legacy_f32_e32 v59, v47, v47
  0608: v_fmac_f32_e32 v59, v58, v58
  060c: v_rcp_f32_e32 v58, v55
  0610: v_fma_f32 v47, v59, v59, 1.0
  0618: v_rcp_f32_e32 v47, v47
  061c: v_mul_legacy_f32_e64 v60, |v64|, v58
  0624: v_and_b32_e32 v58, 0x7fffffff, v64
  062c: s_and_saveexec_b32 s1, s49
  0630: s_cbranch_execz 13                                   ; -> L_0668
  0634: s_nop 0
  0638: v_mad_legacy_f32 v61, -s36, v60, 1.0 clamp
  0640: v_mul_legacy_f32_e32 v62, v61, v47
  0644: v_fmac_f32_e32 v42, v61, v47
  0648: s_waitcnt lgkmcnt(0)
  064c: v_fmac_f32_e32 v41, v62, v56
  0650: v_fmac_f32_e32 v40, v62, v57
  0654: v_fmac_f32_e32 v39, v62, v44
  0658: v_fmac_f32_e32 v38, v62, v45
  065c: v_fmac_f32_e32 v37, v62, v46
  0660: v_fmac_f32_e32 v36, v62, v54
  0664: s_nop 0
L_0668:
  0668: s_mov_b32 exec_lo, s1
  066c: v_mad_f32 v60, v60, -2.0, 1.0 clamp
  0674: s_mov_b32 s40, exec_lo
  0678: v_cmpx_lt_f32_e32 0, v60
  067c: s_cbranch_execz 24                                   ; -> L_06e0
  0680: v_fma_f32 v55, v59, 2.0, 1.0
  0688: s_waitcnt lgkmcnt(0)
  068c: v_mul_legacy_f32_e32 v59, v56, v56
  0690: v_mul_legacy_f32_e32 v60, v57, v57
  0694: v_mul_legacy_f32_e32 v61, v44, v44
  0698: v_mul_legacy_f32_e32 v62, v45, v45
  069c: v_rcp_f32_e32 v55, v55
  06a0: v_mul_legacy_f32_e32 v63, v46, v46
  06a4: v_mul_legacy_f32_e32 v64, v54, v54
  06a8: v_add_f32_e32 v33, v55, v33
  06ac: v_fmac_f32_e32 v32, v55, v56
  06b0: v_fmac_f32_e32 v29, v55, v57
  06b4: v_fmac_f32_e32 v31, v55, v44
  06b8: v_fmac_f32_e32 v35, v59, v55
  06bc: v_fmac_f32_e32 v34, v60, v55
  06c0: v_fmac_f32_e32 v30, v61, v55
  06c4: v_fmac_f32_e32 v25, v55, v45
  06c8: v_fmac_f32_e32 v23, v55, v46
  06cc: v_fmac_f32_e32 v24, v55, v54
  06d0: v_fmac_f32_e32 v28, v62, v55
  06d4: v_fmac_f32_e32 v27, v63, v55
  06d8: v_fmac_f32_e32 v26, v64, v55
  06dc: s_nop 0
L_06e0:
  06e0: s_andn2_b32 exec_lo, s40, exec_lo
  06e4: s_cbranch_execz 32                                   ; -> L_0768
  06e8: s_buffer_load_dword s2, s[44:47], 56
  06f0: s_waitcnt lgkmcnt(0)
  06f4: v_cmp_lt_f32_e64 s1, s2, v55
  06fc: v_cmp_lt_f32_e64 s2, s2, v9
  0704: s_and_b32 s1, s1, s2
  0708: s_and_saveexec_b32 s1, s1
  070c: s_cbranch_execz 22                                   ; -> L_0768
  0710: v_fma_f32 v55, v59, 2.0, 1.0
  0718: v_mul_legacy_f32_e32 v59, v56, v56
  071c: v_mul_legacy_f32_e32 v60, v57, v57
  0720: v_mul_legacy_f32_e32 v61, v44, v44
  0724: v_mul_legacy_f32_e32 v62, v45, v45
  0728: v_rcp_f32_e32 v55, v55
  072c: v_mul_legacy_f32_e32 v63, v46, v46
  0730: v_mul_legacy_f32_e32 v64, v54, v54
  0734: v_add_f32_e32 v33, v55, v33
  0738: v_fmac_f32_e32 v32, v55, v56
  073c: v_fmac_f32_e32 v29, v55, v57
  0740: v_fmac_f32_e32 v31, v55, v44
  0744: v_fmac_f32_e32 v35, v59, v55
  0748: v_fmac_f32_e32 v34, v60, v55
  074c: v_fmac_f32_e32 v30, v61, v55
  0750: v_fmac_f32_e32 v25, v55, v45
  0754: v_fmac_f32_e32 v23, v55, v46
  0758: v_fmac_f32_e32 v24, v55, v54
  075c: v_fmac_f32_e32 v28, v62, v55
  0760: v_fmac_f32_e32 v27, v63, v55
  0764: v_fmac_f32_e32 v26, v64, v55
L_0768:
  0768: s_mov_b32 exec_lo, s40
  076c: v_add_f32_e32 v55, 1.0, v58
  0770: v_rcp_f32_e32 v55, v55
  0774: v_mul_legacy_f32_e32 v47, v47, v55
  0778: v_cmp_gt_f32_e64 s1, v47, v43
  0780: v_max_f32_e32 v43, v47, v43
  0784: s_waitcnt lgkmcnt(0)
  0788: v_cndmask_b32_e64 v7, v7, v56, s1
  0790: v_cndmask_b32_e64 v6, v6, v57, s1
  0798: v_cndmask_b32_e64 v1, v1, v44, s1
  07a0: v_cndmask_b32_e64 v4, v4, v45, s1
  07a8: v_cndmask_b32_e64 v5, v5, v46, s1
  07b0: v_cndmask_b32_e64 v0, v0, v54, s1
L_07b8:
  07b8: s_mov_b32 exec_lo, s3
  07bc: s_add_i32 s52, s53, 1
  07c0: s_cmp_gt_u32 s52, 24
  07c4: s_cbranch_scc1 0xd5                                  ; -> L_0b1c
  07c8: s_cmp_lg_u32 s52, 17
  07cc: s_cbranch_scc1 10                                    ; -> L_07f8
  07d0: v_cmp_lt_f32_e64 s1, 0, v42
  07d8: s_or_b32 s1, vcc_lo, s1
  07dc: s_or_b32 s1, s0, s1
  07e0: s_and_saveexec_b32 s1, s1
  07e4: s_nop 0
  07e8: s_andn2_b32 s78, s78, exec_lo
  07ec: s_cbranch_scc0 0xcb                                  ; -> L_0b1c
  07f0: s_and_b32 exec_lo, s1, s78
  07f4: s_nop 0
L_07f8:
  07f8: s_cmp_lt_u32 s52, 17
  07fc: s_cbranch_scc0 12                                    ; -> L_0830
  0800: v_add_nc_u32_e32 v44, s52, v14
  0804: v_lshlrev_b32_e32 v44, 1, v44
  0808: v_ashrrev_i32_e32 v45, 31, v44
  080c: v_lshlrev_b64 v[44:45], 2, v[44:45]
  0814: v_add_co_u32 v44, s1, v44, s8
  081c: v_add_co_ci_u32_e64 v45, s1, s9, v45, s1
  0824: v_readfirstlane_b32 s2, v44
  0828: v_readfirstlane_b32 s3, v45
  082c: s_branch 8                                           ; -> L_0850
L_0830:
  0830: s_add_i32 s1, s52, s42
  0834: s_lshl_b32 s1, s1, 1
  0838: s_sub_i32 s2, s1, 34
  083c: s_ashr_i32 s3, s2, 31
  0840: s_lshl_b64 s[2:3], s[2:3], 2
  0844: s_add_u32 s2, s2, s38
  0848: s_addc_u32 s3, s3, s39
  084c: s_nop 0
L_0850:
  0850: s_load_dwordx2 s[40:41], s[2:3], null
  0858: s_mov_b32 s3, exec_lo
  085c: s_waitcnt lgkmcnt(0)
  0860: v_add_nc_u32_e32 v47, s40, v49
  0864: v_add_nc_u32_e32 v46, s41, v50
  0868: v_or_b32_e32 v44, v46, v47
  086c: v_cmpx_lt_i32_e32 -1, v44
  0870: s_cbranch_execz -259                                 ; -> L_0468
  0874: s_nop 0
  0878: v_cvt_f32_i32_e32 v44, v47
  087c: v_cvt_f32_i32_e32 v45, v46
  0880: v_cmp_le_f32_e64 s1, s6, v44
  0888: v_cmp_le_f32_e64 s2, s7, v45
  0890: s_or_b32 s1, s1, s2
  0894: s_xor_b32 s1, s1, -1
  0898: s_and_saveexec_b32 s53, s1
  089c: s_cbranch_execz -270                                 ; -> L_0468
  08a0: v_add_nc_u32_e32 v44, s41, v16
  08a4: v_add_lshl_u32 v45, s40, v15, 3
  08ac: image_load v[61:63], [v47,v46], s[28:35] dmask:0xb dim:SQ_RSRC_IMG_2D unorm
  08b8: v_lshlrev_b32_e32 v59, 1, v46
  08bc: v_add_lshl_u32 v58, v44, v45, 4
  08c4: v_add_nc_u32_e32 v60, 0x520, v58
  08cc: ds_read2_b32 v[44:45], v60 offset0:2 offset1:3
  08d4: s_waitcnt lgkmcnt(0)
  08d8: v_cvt_u32_f32_e32 v45, v45
  08dc: v_lshlrev_b32_e32 v54, 1, v45
  08e0: v_lshlrev_b32_e32 v45, 1, v47
  08e4: v_ashrrev_i32_e32 v55, 31, v54
  08e8: v_sub_nc_u32_e32 v47, v2, v45
  08ec: v_lshlrev_b64 v[54:55], 2, v[54:55]
  08f4: v_add_co_u32 v54, s1, v54, s10
  08fc: v_add_co_ci_u32_e64 v55, s1, s11, v55, s1
  0904: global_load_dwordx2 v[56:57], v[54:55], off
  090c: ds_read2_b32 v[45:46], v58 offset0:72 offset1:73
  0914: ds_read2_b32 v[54:55], v58 offset0:74 offset1:75
  091c: v_sub_nc_u32_e32 v58, v3, v59
  0920: s_waitcnt lgkmcnt(0)
  0924: v_sub_f32_e32 v64, v55, v9
  0928: s_waitcnt vmcnt(1)
  092c: v_cmp_gt_f32_e64 s1, v63, v17
  0934: v_max_f32_e32 v17, v63, v17
  0938: v_cndmask_b32_e64 v52, v52, v62, s1
  0940: v_cndmask_b32_e64 v53, v53, v61, s1
  0948: s_waitcnt vmcnt(0)
  094c: v_sub_nc_u32_e32 v47, v47, v56
  0950: v_sub_nc_u32_e32 v56, v58, v57
  0954: v_cvt_f32_i32_e32 v47, v47
  0958: v_cvt_f32_i32_e32 v58, v56
  095c: ds_read2_b32 v[56:57], v60 offset1:1
  0964: v_mul_legacy_f32_e32 v59, v47, v47
  0968: v_fmac_f32_e32 v59, v58, v58
  096c: v_rcp_f32_e32 v58, v55
  0970: v_fma_f32 v47, v59, v59, 1.0
  0978: v_rcp_f32_e32 v47, v47
  097c: v_mul_legacy_f32_e64 v60, |v64|, v58
  0984: v_and_b32_e32 v58, 0x7fffffff, v64
  098c: s_and_saveexec_b32 s1, s49
  0990: s_cbranch_execz 13                                   ; -> L_09c8
  0994: s_nop 0
  0998: v_mad_legacy_f32 v61, -s36, v60, 1.0 clamp
  09a0: v_mul_legacy_f32_e32 v62, v61, v47
  09a4: v_fmac_f32_e32 v42, v61, v47
  09a8: s_waitcnt lgkmcnt(0)
  09ac: v_fmac_f32_e32 v41, v62, v56
  09b0: v_fmac_f32_e32 v40, v62, v57
  09b4: v_fmac_f32_e32 v39, v62, v44
  09b8: v_fmac_f32_e32 v38, v62, v45
  09bc: v_fmac_f32_e32 v37, v62, v46
  09c0: v_fmac_f32_e32 v36, v62, v54
  09c4: s_nop 0
L_09c8:
  09c8: s_mov_b32 exec_lo, s1
  09cc: v_mad_f32 v60, v60, -2.0, 1.0 clamp
  09d4: s_mov_b32 s40, exec_lo
  09d8: v_cmpx_lt_f32_e32 0, v60
  09dc: s_cbranch_execz 24                                   ; -> L_0a40
  09e0: v_fma_f32 v55, v59, 2.0, 1.0
  09e8: s_waitcnt lgkmcnt(0)
  09ec: v_mul_legacy_f32_e32 v59, v56, v56
  09f0: v_mul_legacy_f32_e32 v60, v57, v57
  09f4: v_mul_legacy_f32_e32 v61, v44, v44
  09f8: v_mul_legacy_f32_e32 v62, v45, v45
  09fc: v_rcp_f32_e32 v55, v55
  0a00: v_mul_legacy_f32_e32 v63, v46, v46
  0a04: v_mul_legacy_f32_e32 v64, v54, v54
  0a08: v_add_f32_e32 v33, v55, v33
  0a0c: v_fmac_f32_e32 v32, v55, v56
  0a10: v_fmac_f32_e32 v29, v55, v57
  0a14: v_fmac_f32_e32 v31, v55, v44
  0a18: v_fmac_f32_e32 v35, v59, v55
  0a1c: v_fmac_f32_e32 v34, v60, v55
  0a20: v_fmac_f32_e32 v30, v61, v55
  0a24: v_fmac_f32_e32 v25, v55, v45
  0a28: v_fmac_f32_e32 v23, v55, v46
  0a2c: v_fmac_f32_e32 v24, v55, v54
  0a30: v_fmac_f32_e32 v28, v62, v55
  0a34: v_fmac_f32_e32 v27, v63, v55
  0a38: v_fmac_f32_e32 v26, v64, v55
  0a3c: s_nop 0
L_0a40:
  0a40: s_andn2_b32 exec_lo, s40, exec_lo
  0a44: s_cbranch_execz 32                                   ; -> L_0ac8
  0a48: s_buffer_load_dword s2, s[44:47], 56
  0a50: s_waitcnt lgkmcnt(0)
  0a54: v_cmp_lt_f32_e64 s1, s2, v55
  0a5c: v_cmp_lt_f32_e64 s2, s2, v9
  0a64: s_and_b32 s1, s1, s2
  0a68: s_and_saveexec_b32 s1, s1
  0a6c: s_cbranch_execz 22                                   ; -> L_0ac8
  0a70: v_fma_f32 v55, v59, 2.0, 1.0
  0a78: v_mul_legacy_f32_e32 v59, v56, v56
  0a7c: v_mul_legacy_f32_e32 v60, v57, v57
  0a80: v_mul_legacy_f32_e32 v61, v44, v44
  0a84: v_mul_legacy_f32_e32 v62, v45, v45
  0a88: v_rcp_f32_e32 v55, v55
  0a8c: v_mul_legacy_f32_e32 v63, v46, v46
  0a90: v_mul_legacy_f32_e32 v64, v54, v54
  0a94: v_add_f32_e32 v33, v55, v33
  0a98: v_fmac_f32_e32 v32, v55, v56
  0a9c: v_fmac_f32_e32 v29, v55, v57
  0aa0: v_fmac_f32_e32 v31, v55, v44
  0aa4: v_fmac_f32_e32 v35, v59, v55
  0aa8: v_fmac_f32_e32 v34, v60, v55
  0aac: v_fmac_f32_e32 v30, v61, v55
  0ab0: v_fmac_f32_e32 v25, v55, v45
  0ab4: v_fmac_f32_e32 v23, v55, v46
  0ab8: v_fmac_f32_e32 v24, v55, v54
  0abc: v_fmac_f32_e32 v28, v62, v55
  0ac0: v_fmac_f32_e32 v27, v63, v55
  0ac4: v_fmac_f32_e32 v26, v64, v55
L_0ac8:
  0ac8: s_mov_b32 exec_lo, s40
  0acc: v_add_f32_e32 v55, 1.0, v58
  0ad0: v_rcp_f32_e32 v55, v55
  0ad4: v_mul_legacy_f32_e32 v47, v47, v55
  0ad8: v_cmp_gt_f32_e64 s1, v47, v43
  0ae0: v_max_f32_e32 v43, v47, v43
  0ae4: s_waitcnt lgkmcnt(0)
  0ae8: v_cndmask_b32_e64 v7, v7, v56, s1
  0af0: v_cndmask_b32_e64 v6, v6, v57, s1
  0af8: v_cndmask_b32_e64 v1, v1, v44, s1
  0b00: v_cndmask_b32_e64 v4, v4, v45, s1
  0b08: v_cndmask_b32_e64 v5, v5, v46, s1
  0b10: v_cndmask_b32_e64 v0, v0, v54, s1
  0b18: s_branch -429                                        ; -> L_0468
L_0b1c:
  0b1c: s_mov_b32 exec_lo, s43
  0b20: v_cmp_lt_f32_e64 s1, 0, v42
  0b28: v_cmp_ne_u32_e32 vcc_lo, v12, v13
  0b2c: s_and_b32 s1, vcc_lo, s1
  0b30: s_and_saveexec_b32 s1, s1
  0b34: v_rcp_f32_e32 v15, v42
  0b38: v_mul_legacy_f32_e32 v7, v41, v15
  0b3c: v_mul_legacy_f32_e32 v6, v40, v15
  0b40: v_mul_legacy_f32_e32 v1, v39, v15
  0b44: v_mul_legacy_f32_e32 v4, v38, v15
  0b48: v_mul_legacy_f32_e32 v5, v37, v15
  0b4c: v_mul_legacy_f32_e32 v0, v36, v15
  0b50: s_mov_b32 exec_lo, s1
  0b54: s_load_dwordx8 s[28:35], s[88:89], 0xa0
  0b5c: v_mov_b32_e32 v14, 0
  0b60: v_mov_b32_e32 v36, 0x7f7fffff
  0b68: s_mov_b32 s11, -1
  0b6c: v_mov_b32_e32 v13, v14
  0b70: v_mov_b32_e32 v12, v14
  0b74: v_mov_b32_e32 v15, v14
  0b78: v_mov_b32_e32 v16, v14
  0b7c: v_mov_b32_e32 v17, v14
  0b80: v_mov_b32_e32 v60, v14
  0b84: v_mov_b32_e32 v54, v14
  0b88: v_mov_b32_e32 v55, v14
  0b8c: v_mov_b32_e32 v56, v14
  0b90: v_mov_b32_e32 v57, v14
  0b94: v_mov_b32_e32 v58, v14
  0b98: v_mov_b32_e32 v59, v14
  0b9c: v_mov_b32_e32 v37, v14
  0ba0: v_mov_b32_e32 v38, v14
  0ba4: s_waitcnt lgkmcnt(0)
  0ba8: image_load v61, v[2:3], s[28:35] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0bb0: v_mov_b32_e32 v40, v14
  0bb4: v_mov_b32_e32 v41, v36
  0bb8: v_mov_b32_e32 v44, v36
  0bbc: v_mov_b32_e32 v39, v14
  0bc0: v_mov_b32_e32 v42, v14
  0bc4: v_mov_b32_e32 v45, v14
  0bc8: v_mov_b32_e32 v43, v36
  0bcc: v_mov_b32_e32 v46, v36
  0bd0: v_mov_b32_e32 v47, v36
  0bd4: s_waitcnt vmcnt(0)
  0bd8: v_cmp_class_f32_e64 s1, v61, 3
  0be0: v_cndmask_b32_e64 v62, v61, 0x461c4000, s1           ; 0x461c4000=10000f
  0bec: v_mov_b32_e32 v61, v14
L_0bf0:
  0bf0: v_add_nc_u32_e32 v63, s11, v49
  0bf4: s_sub_i32 s1, 0, s11
  0bf8: s_mov_b32 s10, -1
  0bfc: v_cvt_f32_i32_e32 v65, s1
  0c00: v_cvt_f32_i32_e32 v64, v63
  0c04: v_cmp_le_f32_e64 s1, s6, v64
  0c0c: v_mul_legacy_f32_e32 v64, v65, v65
  0c10: s_branch 3                                           ; -> L_0c20
  0c14: s_nop 0
L_0c18:
  0c18: s_mov_b32 exec_lo, s8
  0c1c: s_add_i32 s10, s3, 1
L_0c20:
  0c20: v_add_nc_u32_e32 v65, s10, v50
  0c24: s_mov_b32 s3, exec_lo
  0c28: v_or_b32_e32 v66, v65, v63
  0c2c: v_cmpx_lt_i32_e32 -1, v66
  0c30: s_cbranch_execz 0x65                                 ; -> L_0dc8
  0c34: s_nop 0
  0c38: v_cvt_f32_i32_e32 v66, v65
  0c3c: v_cmp_le_f32_e64 s2, s7, v66
  0c44: s_or_b32 s2, s1, s2
  0c48: s_xor_b32 s2, s2, -1
  0c4c: s_and_saveexec_b32 s8, s2
  0c50: s_cbranch_execz 93                                   ; -> L_0dc8
  0c54: s_nop 0
  0c58: image_load v68, [v63,v65], s[20:27] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0c64: s_waitcnt vmcnt(0)
  0c68: v_cmp_class_f32_e64 s2, v68, 3
  0c70: s_xor_b32 s2, s2, -1
  0c74: s_and_saveexec_b32 s9, s2
  0c78: s_cbranch_execz 83                                   ; -> L_0dc8
  0c7c: s_nop 0
  0c80: s_load_dwordx8 s[28:35], s[88:89], 0x1a0
  0c88: s_sub_i32 s2, 0, s10
  0c8c: v_rcp_f32_e32 v73, v68
  0c90: v_cvt_f32_i32_e32 v72, s2
  0c94: s_buffer_load_dword s2, s[64:67], null
  0c9c: v_sub_f32_e32 v68, v68, v62
  0ca0: v_fma_f32 v72, v72, v72, v64
  0ca8: v_mul_legacy_f32_e64 v74, |v68|, v73
  0cb0: v_sqrt_f32_e32 v72, v72
  0cb4: v_mad_legacy_f32 v75, -s36, v74, 1.0 clamp
  0cbc: v_fmac_f32_e64 v74, |v68|, v73
  0cc4: v_and_b32_e32 v73, 0x7fffffff, v68
  0ccc: s_waitcnt lgkmcnt(0)
  0cd0: image_load v[69:71], [v63,v65], s[28:35] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0cdc: image_load v[65:67], [v63,v65], s[12:19] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0ce8: v_add_f32_e32 v72, 1.0, v72
  0cec: v_sub_f32_e64 v74, 1.0, v74 clamp
  0cf4: v_mul_legacy_f32_e32 v72, v72, v72
  0cf8: v_mul_legacy_f32_e32 v72, v72, v72
  0cfc: v_rcp_f32_e32 v72, v72
  0d00: s_waitcnt vmcnt(1)
  0d04: v_mul_legacy_f32_e32 v68, s2, v69
  0d08: v_mul_legacy_f32_e32 v69, s2, v70
  0d0c: v_mul_legacy_f32_e32 v70, s2, v71
  0d10: v_mul_legacy_f32_e32 v71, v75, v72
  0d14: s_mov_b32 s2, exec_lo
  0d18: v_cmpx_lt_f32_e32 0, v74
  0d1c: s_cbranch_execz 14                                   ; -> L_0d58
  0d20: v_max_f32_e32 v45, v45, v68
  0d24: v_max_f32_e32 v42, v42, v69
  0d28: v_max_f32_e32 v39, v39, v70
  0d2c: v_min_f32_e32 v47, v47, v68
  0d30: v_min_f32_e32 v46, v46, v69
  0d34: v_min_f32_e32 v43, v43, v70
  0d38: s_waitcnt vmcnt(0)
  0d3c: v_max_f32_e32 v40, v40, v65
  0d40: v_max_f32_e32 v38, v38, v66
  0d44: v_max_f32_e32 v37, v37, v67
  0d48: v_min_f32_e32 v44, v44, v65
  0d4c: v_min_f32_e32 v41, v41, v66
  0d50: v_min_f32_e32 v36, v36, v67
  0d54: s_nop 0
L_0d58:
  0d58: s_mov_b32 exec_lo, s2
  0d5c: v_add_f32_e32 v73, 1.0, v73
  0d60: v_fmac_f32_e32 v59, v71, v68
  0d64: v_fmac_f32_e32 v58, v71, v69
  0d68: v_fmac_f32_e32 v57, v71, v70
  0d6c: s_waitcnt vmcnt(0)
  0d70: v_fmac_f32_e32 v56, v71, v65
  0d74: v_rcp_f32_e32 v73, v73
  0d78: v_fmac_f32_e32 v55, v71, v66
  0d7c: v_fmac_f32_e32 v54, v71, v67
  0d80: v_add_f32_e32 v61, v71, v61
  0d84: v_mul_legacy_f32_e32 v72, v72, v73
  0d88: v_cmp_gt_f32_e64 s2, v72, v60
  0d90: v_max_f32_e32 v60, v72, v60
  0d94: v_cndmask_b32_e64 v17, v17, v68, s2
  0d9c: v_cndmask_b32_e64 v16, v16, v69, s2
  0da4: v_cndmask_b32_e64 v15, v15, v70, s2
  0dac: v_cndmask_b32_e64 v12, v12, v65, s2
  0db4: v_cndmask_b32_e64 v13, v13, v66, s2
  0dbc: v_cndmask_b32_e64 v14, v14, v67, s2
  0dc4: s_nop 0
L_0dc8:
  0dc8: s_mov_b32 exec_lo, s3
  0dcc: s_add_i32 s3, s10, 1
  0dd0: s_cmp_eq_u32 s3, 2
  0dd4: s_cbranch_scc1 0x6a                                  ; -> L_0f80
  0dd8: v_add_nc_u32_e32 v65, s3, v50
  0ddc: s_mov_b32 s8, exec_lo
  0de0: v_or_b32_e32 v66, v65, v63
  0de4: v_cmpx_lt_i32_e32 -1, v66
  0de8: s_cbranch_execz -117                                 ; -> L_0c18
  0dec: s_nop 0
  0df0: v_cvt_f32_i32_e32 v66, v65
  0df4: v_cmp_le_f32_e64 s2, s7, v66
  0dfc: s_or_b32 s2, s1, s2
  0e00: s_xor_b32 s2, s2, -1
  0e04: s_and_saveexec_b32 s9, s2
  0e08: s_cbranch_execz -125                                 ; -> L_0c18
  0e0c: s_nop 0
  0e10: image_load v68, [v63,v65], s[20:27] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0e1c: s_waitcnt vmcnt(0)
  0e20: v_cmp_class_f32_e64 s2, v68, 3
  0e28: s_xor_b32 s2, s2, -1
  0e2c: s_and_saveexec_b32 s10, s2
  0e30: s_cbranch_execz -135                                 ; -> L_0c18
  0e34: s_nop 0
  0e38: s_load_dwordx8 s[28:35], s[88:89], 0x1a0
  0e40: s_sub_i32 s2, 0, s3
  0e44: v_rcp_f32_e32 v73, v68
  0e48: v_cvt_f32_i32_e32 v72, s2
  0e4c: s_buffer_load_dword s2, s[64:67], null
  0e54: v_sub_f32_e32 v68, v68, v62
  0e58: v_fma_f32 v72, v72, v72, v64
  0e60: v_mul_legacy_f32_e64 v74, |v68|, v73
  0e68: v_sqrt_f32_e32 v72, v72
  0e6c: v_mad_legacy_f32 v75, -s36, v74, 1.0 clamp
  0e74: v_fmac_f32_e64 v74, |v68|, v73
  0e7c: v_and_b32_e32 v73, 0x7fffffff, v68
  0e84: s_waitcnt lgkmcnt(0)
  0e88: image_load v[69:71], [v63,v65], s[28:35] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0e94: image_load v[65:67], [v63,v65], s[12:19] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0ea0: v_add_f32_e32 v72, 1.0, v72
  0ea4: v_sub_f32_e64 v74, 1.0, v74 clamp
  0eac: v_mul_legacy_f32_e32 v72, v72, v72
  0eb0: v_mul_legacy_f32_e32 v72, v72, v72
  0eb4: v_rcp_f32_e32 v72, v72
  0eb8: s_waitcnt vmcnt(1)
  0ebc: v_mul_legacy_f32_e32 v68, s2, v69
  0ec0: v_mul_legacy_f32_e32 v69, s2, v70
  0ec4: v_mul_legacy_f32_e32 v70, s2, v71
  0ec8: v_mul_legacy_f32_e32 v71, v75, v72
  0ecc: s_mov_b32 s2, exec_lo
  0ed0: v_cmpx_lt_f32_e32 0, v74
  0ed4: s_cbranch_execz 14                                   ; -> L_0f10
  0ed8: v_max_f32_e32 v45, v45, v68
  0edc: v_max_f32_e32 v42, v42, v69
  0ee0: v_max_f32_e32 v39, v39, v70
  0ee4: v_min_f32_e32 v47, v47, v68
  0ee8: v_min_f32_e32 v46, v46, v69
  0eec: v_min_f32_e32 v43, v43, v70
  0ef0: s_waitcnt vmcnt(0)
  0ef4: v_max_f32_e32 v40, v40, v65
  0ef8: v_max_f32_e32 v38, v38, v66
  0efc: v_max_f32_e32 v37, v37, v67
  0f00: v_min_f32_e32 v44, v44, v65
  0f04: v_min_f32_e32 v41, v41, v66
  0f08: v_min_f32_e32 v36, v36, v67
  0f0c: s_nop 0
L_0f10:
  0f10: s_mov_b32 exec_lo, s2
  0f14: v_add_f32_e32 v73, 1.0, v73
  0f18: v_fmac_f32_e32 v59, v71, v68
  0f1c: v_fmac_f32_e32 v58, v71, v69
  0f20: v_fmac_f32_e32 v57, v71, v70
  0f24: s_waitcnt vmcnt(0)
  0f28: v_fmac_f32_e32 v56, v71, v65
  0f2c: v_rcp_f32_e32 v73, v73
  0f30: v_fmac_f32_e32 v55, v71, v66
  0f34: v_fmac_f32_e32 v54, v71, v67
  0f38: v_add_f32_e32 v61, v71, v61
  0f3c: v_mul_legacy_f32_e32 v72, v72, v73
  0f40: v_cmp_gt_f32_e64 s2, v72, v60
  0f48: v_max_f32_e32 v60, v72, v60
  0f4c: v_cndmask_b32_e64 v17, v17, v68, s2
  0f54: v_cndmask_b32_e64 v16, v16, v69, s2
  0f5c: v_cndmask_b32_e64 v15, v15, v70, s2
  0f64: v_cndmask_b32_e64 v12, v12, v65, s2
  0f6c: v_cndmask_b32_e64 v13, v13, v66, s2
  0f74: v_cndmask_b32_e64 v14, v14, v67, s2
  0f7c: s_branch -218                                        ; -> L_0c18
L_0f80:
  0f80: s_add_i32 s11, s11, 1
  0f84: s_cmp_eq_u32 s11, 2
  0f88: s_cbranch_scc0 -231                                  ; -> L_0bf0
  0f8c: v_cmp_lt_f32_e64 s1, 0, v61
  0f94: s_and_b32 s2, vcc_lo, s1
  0f98: s_and_saveexec_b32 s2, s2
  0f9c: v_rcp_f32_e32 v14, v61
  0fa0: v_mul_legacy_f32_e32 v17, v59, v14
  0fa4: v_mul_legacy_f32_e32 v16, v58, v14
  0fa8: v_mul_legacy_f32_e32 v15, v57, v14
  0fac: v_mul_legacy_f32_e32 v12, v56, v14
  0fb0: v_mul_legacy_f32_e32 v13, v55, v14
  0fb4: v_mul_legacy_f32_e32 v14, v54, v14
  0fb8: s_mov_b32 exec_lo, s2
  0fbc: v_add_f32_e32 v52, v52, v48
  0fc0: v_add_f32_e32 v49, v53, v51
  0fc4: v_mov_b32_e32 v48, 1
  0fc8: v_cmp_gt_f32_e64 s2, 1.0, v52
  0fd0: v_cmp_gt_f32_e32 vcc_lo, 1.0, v49
  0fd4: s_and_b32 s2, vcc_lo, s2
  0fd8: s_and_saveexec_b32 s36, s2
  0fdc: s_cbranch_execz 0x770                                ; -> L_2da0
  0fe0: v_cmp_lt_f32_e32 vcc_lo, 0, v49
  0fe4: v_cmp_lt_f32_e64 s3, 0, v52
  0fec: v_cmp_lt_f32_e64 s2, 0, v33
  0ff4: v_mov_b32_e32 v48, 1
  0ff8: s_and_b32 s3, vcc_lo, s3
  0ffc: s_and_b32 s2, s2, s3
  1000: s_and_saveexec_b32 s38, s2
  1004: s_cbranch_execz 0x766                                ; -> L_2da0
  1008: s_buffer_load_dword s2, s[60:63], 0x1dc
  1010: v_mov_b32_e32 v48, 1
  1014: s_waitcnt lgkmcnt(0)
  1018: v_cmp_le_f32_e64 s2, s2, 0
  1020: s_and_b32 vcc_lo, exec_lo, s2
  1024: s_cbranch_vccnz 0x75e                                ; -> L_2da0
  1028: v_fma_f32 v48, s50, v49, -0.5
  1030: v_fma_f32 v64, s51, v52, -0.5
  1038: v_rcp_f32_e32 v72, s51
  103c: s_load_dwordx8 s[8:15], s[88:89], 0x180
  1044: s_movk_i32 s16, 0x92
  1048: v_floor_f32_e32 v63, v48
  104c: v_floor_f32_e32 v65, v64
  1050: s_mov_b32 s17, 0xc00000
  1058: s_brev_b32 s18, 40
  105c: s_mov_b32 s19, 0
  1060: v_add_f32_e32 v50, 0.5, v63
  1064: v_add_f32_e32 v75, 0.5, v65
  1068: v_add_f32_e32 v77, 0x40200000, v65                   ; 0x40200000=2.5f
  1070: s_buffer_load_dword s39, s[44:47], 56
  1078: v_fma_f32 v49, s50, v49, -v50
  1080: v_fma_f32 v52, s51, v52, -v75
  1088: v_mul_legacy_f32_e32 v51, v49, v49
  108c: v_fma_f32 v53, v49, v49, -v49
  1094: v_mul_legacy_f32_e32 v54, 0.5, v49
  1098: v_fma_f32 v61, v52, v52, -v52
  10a0: v_mul_legacy_f32_e32 v74, 0.5, v52
  10a4: v_fma_f32 v55, v49, v51, v49 div:2
  10ac: v_mul_legacy_f32_e32 v56, v51, v49
  10b0: v_mul_legacy_f32_e32 v51, 0x40200000, v51            ; 0x40200000=2.5f
  10b8: v_fma_f32 v57, -v54, v53, 1.0
  10c0: v_fma_f32 v76, -v74, v61, 1.0
  10c8: v_fma_f32 v62, v49, v49, -v55
  10d0: v_mul_legacy_f32_e32 v61, v74, v61
  10d4: v_fma_f32 v51, 0x3fc00000, v56, -v51                 ; 0x3fc00000=1.5f
  10e0: v_rcp_f32_e32 v56, s50
  10e4: v_mul_legacy_f32_e32 v53, v54, v53
  10e8: v_sub_f32_e32 v49, v57, v62
  10ec: v_add_f32_e32 v57, -0.5, v65
  10f0: v_add_f32_e32 v51, 1.0, v51
  10f4: s_waitcnt lgkmcnt(0)
  10f8: v_cmp_lt_f32_e32 vcc_lo, s39, v9
  10fc: v_rcp_f32_e32 v55, v49
  1100: v_sub_f32_e32 v51, v49, v51
  1104: v_fmac_f32_e32 v50, v51, v55
  1108: v_mul_legacy_f32_e32 v51, v57, v72
  110c: v_mul_legacy_f32_e32 v50, v50, v56
  1110: v_fma_f32 v57, v51, s51, -0.5
  1118: v_fma_f32 v73, v50, s50, -0.5
  1120: v_floor_f32_e32 v55, v57
  1124: v_floor_f32_e32 v58, v73
  1128: v_add_f32_e32 v55, 1.0, v55
  112c: v_fract_f32_e32 v73, v73
  1130: v_add_f32_e32 v58, 1.0, v58
  1134: v_mul_legacy_f32_e32 v67, v55, v72
  1138: v_mul_legacy_f32_e32 v55, v52, v52
  113c: v_sub_f32_e32 v74, 1.0, v73
  1140: v_mul_legacy_f32_e32 v66, v58, v56
  1144: v_fma_f32 v58, v52, v55, v52 div:2
  114c: v_mul_legacy_f32_e32 v59, v55, v52
  1150: v_mul_legacy_f32_e32 v60, 0x40200000, v55            ; 0x40200000=2.5f
  1158: image_gather4_lz v[68:71], [v66,v67], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1164: v_fma_f32 v55, v52, v52, -v58
  116c: v_add_f32_e32 v52, -0.5, v63
  1170: v_fma_f32 v78, 0x3fc00000, v59, -v60                 ; 0x3fc00000=1.5f
  117c: v_add_f32_e32 v58, 0x40200000, v63                   ; 0x40200000=2.5f
  1184: v_sub_f32_e32 v76, v76, v55
  1188: v_mul_legacy_f32_e32 v60, v52, v56
  118c: v_add_f32_e32 v52, 1.0, v78
  1190: v_mul_legacy_f32_e32 v59, v58, v56
  1194: v_mul_legacy_f32_e32 v58, v77, v72
  1198: v_rcp_f32_e32 v77, v76
  119c: v_fract_f32_e32 v78, v57
  11a0: v_sub_f32_e32 v52, v76, v52
  11a4: v_mul_legacy_f32_e32 v56, v76, v62
  11a8: v_mul_legacy_f32_e32 v54, v76, v49
  11ac: v_mul_legacy_f32_e32 v53, v76, v53
  11b0: v_sub_f32_e32 v79, 1.0, v78
  11b4: v_mul_legacy_f32_e32 v85, v74, v78
  11b8: v_mul_legacy_f32_e32 v57, v49, v55
  11bc: v_fmac_f32_e32 v75, v52, v77
  11c0: v_mul_legacy_f32_e32 v83, v79, v73
  11c4: v_mul_legacy_f32_e32 v84, v79, v74
  11c8: v_mul_legacy_f32_e32 v52, v49, v61
  11cc: v_mul_legacy_f32_e32 v62, v75, v72
  11d0: v_mul_legacy_f32_e32 v72, v78, v73
  11d4: s_waitcnt vmcnt(0)
  11d8: v_sub_f32_e32 v75, v68, v9
  11dc: v_mul_legacy_f32_e32 v78, s37, v68
  11e0: v_sub_f32_e32 v76, v69, v9
  11e4: v_mul_legacy_f32_e32 v80, s37, v69
  11e8: v_sub_f32_e32 v77, v70, v9
  11ec: v_mul_legacy_f32_e32 v81, s37, v70
  11f0: v_cmp_lt_f32_e64 s2, |v75|, v78
  11f8: v_sub_f32_e32 v79, v71, v9
  11fc: v_mul_legacy_f32_e32 v82, s37, v71
  1200: v_cndmask_b32_e64 v86, 0, 1.0, s2
  1208: v_cmp_lt_f32_e64 s2, |v76|, v80
  1210: v_cndmask_b32_e64 v89, 0, 1.0, s2
  1218: v_cmp_lt_f32_e64 s2, |v77|, v81
  1220: v_cndmask_b32_e64 v88, 0, 1.0, s2
  1228: v_cmp_lt_f32_e64 s2, |v79|, v82
  1230: v_cndmask_b32_e64 v87, 0, 1.0, s2
  1238: s_and_saveexec_b32 s3, vcc_lo
  123c: v_cmp_ge_f32_e64 s2, s39, v68
  1244: v_cndmask_b32_e64 v86, 1.0, v86, s2
  124c: v_cmp_ge_f32_e64 s2, s39, v69
  1254: v_cndmask_b32_e64 v89, 1.0, v89, s2
  125c: v_cmp_ge_f32_e64 s2, s39, v70
  1264: v_cndmask_b32_e64 v88, 1.0, v88, s2
  126c: v_cmp_ge_f32_e64 s2, s39, v71
  1274: v_cndmask_b32_e64 v87, 1.0, v87, s2
  127c: s_mov_b32 exec_lo, s3
  1280: s_load_dwordx8 s[72:79], s[88:89], 0x140
  1288: s_mov_b32 s35, 0
  128c: s_brev_b32 s34, 40
  1290: s_mov_b32 s33, 0xc00000
  1298: s_movk_i32 s32, 0x92
  129c: v_cmp_eq_f32_e64 s7, 0, v86
  12a4: v_cmp_eq_f32_e64 s6, 0, v89
  12ac: s_load_dwordx8 s[24:31], s[88:89], 0xc0
  12b4: s_waitcnt lgkmcnt(0)
  12b8: image_gather4_lz v[79:82], [v66,v67], s[72:79], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  12c4: image_gather4_lz v[68:71], [v66,v67], s[72:79], s[32:35] dmask:0x2 dim:SQ_RSRC_IMG_2D
  12d0: image_gather4_lz v[75:78], [v66,v67], s[72:79], s[32:35] dmask:0x4 dim:SQ_RSRC_IMG_2D
  12dc: s_waitcnt vmcnt(2)
  12e0: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v80                 ; 0x3d4ccccd=0.05f
  12ec: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v79                 ; 0x3d4ccccd=0.05f
  12f8: v_cndmask_b32_e64 v91, 0, -1, s2
  1300: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v81                 ; 0x3d4ccccd=0.05f
  130c: v_cndmask_b32_e64 v90, 0, -1, s3
  1314: s_waitcnt vmcnt(1)
  1318: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v68                 ; 0x3d4ccccd=0.05f
  1324: v_cndmask_b32_e64 v91, 0, v91, s6
  132c: v_cndmask_b32_e64 v92, 0, -1, s2
  1334: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v82                 ; 0x3d4ccccd=0.05f
  1340: v_cndmask_b32_e64 v94, 0, 1, s3
  1348: v_cmp_eq_f32_e64 s3, 0, v88
  1350: v_cndmask_b32_e64 v90, 0, v90, s7
  1358: v_cndmask_b32_e64 v93, 0, -1, s2
  1360: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v69                 ; 0x3d4ccccd=0.05f
  136c: v_cndmask_b32_e64 v92, 0, v92, s3
  1374: v_cmp_eq_f32_e64 s3, 0, v87
  137c: v_and_b32_e32 v90, v94, v90
  1380: v_cndmask_b32_e64 v95, 0, 1, s2
  1388: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v70                 ; 0x3d4ccccd=0.05f
  1394: v_cndmask_b32_e64 v93, 0, v93, s3
  139c: s_waitcnt vmcnt(0)
  13a0: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v75                 ; 0x3d4ccccd=0.05f
  13ac: v_sub_nc_u32_e32 v90, 0, v90
  13b0: v_and_b32_e32 v91, v95, v91
  13b4: v_cndmask_b32_e64 v96, 0, 1, s2
  13bc: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v71                 ; 0x3d4ccccd=0.05f
  13c8: v_cndmask_b32_e64 v94, 0, 1, s3
  13d0: v_sub_nc_u32_e32 v91, 0, v91
  13d4: v_and_b32_e32 v92, v96, v92
  13d8: v_cndmask_b32_e64 v97, 0, 1, s2
  13e0: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v76                 ; 0x3d4ccccd=0.05f
  13ec: v_and_b32_e32 v90, v94, v90
  13f0: v_sub_nc_u32_e32 v92, 0, v92
  13f4: v_and_b32_e32 v93, v97, v93
  13f8: v_cndmask_b32_e64 v95, 0, 1, s2
  1400: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v77                 ; 0x3d4ccccd=0.05f
  140c: v_sub_nc_u32_e32 v93, 0, v93
  1410: v_and_b32_e32 v91, v95, v91
  1414: v_cndmask_b32_e64 v96, 0, 1, s2
  141c: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v78                 ; 0x3d4ccccd=0.05f
  1428: v_cmp_eq_u32_e64 s3, 0, v91
  1430: v_and_b32_e32 v92, v96, v92
  1434: v_cndmask_b32_e64 v97, 0, 1, s2
  143c: v_cmp_eq_u32_e64 s2, 0, v90
  1444: v_cndmask_b32_e64 v89, 1.0, v89, s3
  144c: v_and_b32_e32 v93, v97, v93
  1450: v_cndmask_b32_e64 v86, 1.0, v86, s2
  1458: v_cmp_eq_u32_e64 s2, 0, v92
  1460: v_mul_legacy_f32_e32 v91, v72, v89
  1464: v_mul_legacy_f32_e32 v90, v85, v86
  1468: v_cndmask_b32_e64 v88, 1.0, v88, s2
  1470: v_cmp_eq_u32_e64 s2, 0, v93
  1478: v_cmp_lt_f32_e64 s6, 0, v91
  1480: v_mov_b32_e32 v85, 0
  1484: v_cmp_lt_f32_e64 s7, 0, v90
  148c: v_mul_legacy_f32_e32 v88, v83, v88
  1490: v_cndmask_b32_e64 v87, 1.0, v87, s2
  1498: v_mov_b32_e32 v83, v85
  149c: s_or_b32 s6, s7, s6
  14a0: v_cmp_lt_f32_e64 s2, 0, v88
  14a8: v_mul_legacy_f32_e32 v89, v84, v87
  14ac: v_mov_b32_e32 v72, v85
  14b0: v_mov_b32_e32 v84, v85
  14b4: v_mov_b32_e32 v92, v85
  14b8: v_mov_b32_e32 v87, v85
  14bc: v_cmp_lt_f32_e64 s3, 0, v89
  14c4: v_mov_b32_e32 v86, v85
  14c8: s_or_b32 s2, s2, s6
  14cc: s_or_b32 s2, s3, s2
  14d0: s_and_saveexec_b32 s2, s2
  14d4: s_cbranch_execz 45                                   ; -> L_158c
  14d8: image_gather4_lz v[92:95], [v66,v67], s[24:31], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  14e4: image_gather4_lz v[96:99], [v66,v67], s[24:31], s[32:35] dmask:0x2 dim:SQ_RSRC_IMG_2D
  14f0: image_gather4_lz v[100:103], [v66,v67], s[24:31], s[32:35] dmask:0x4 dim:SQ_RSRC_IMG_2D
  14fc: v_add_f32_e32 v67, v90, v91
  1500: v_add_f32_e32 v72, v88, v89
  1504: v_add_f32_e32 v67, v67, v72
  1508: v_rcp_f32_e32 v67, v67
  150c: v_mul_legacy_f32_e32 v85, v91, v67
  1510: v_mul_legacy_f32_e32 v90, v90, v67
  1514: v_mul_legacy_f32_e32 v72, v69, v85
  1518: v_mul_legacy_f32_e32 v83, v80, v85
  151c: v_mul_legacy_f32_e32 v84, v76, v85
  1520: v_mul_legacy_f32_e32 v69, v88, v67
  1524: v_mul_legacy_f32_e32 v67, v89, v67
  1528: v_fmac_f32_e32 v72, v68, v90
  152c: v_fmac_f32_e32 v83, v79, v90
  1530: v_fmac_f32_e32 v84, v75, v90
  1534: v_fmac_f32_e32 v72, v71, v67
  1538: v_fmac_f32_e32 v83, v82, v67
  153c: v_fmac_f32_e32 v84, v78, v67
  1540: v_fmac_f32_e32 v72, v70, v69
  1544: v_fmac_f32_e32 v83, v81, v69
  1548: v_fmac_f32_e32 v84, v77, v69
  154c: s_waitcnt vmcnt(2)
  1550: v_mul_legacy_f32_e32 v87, v93, v85
  1554: s_waitcnt vmcnt(1)
  1558: v_mul_legacy_f32_e32 v86, v97, v85
  155c: s_waitcnt vmcnt(0)
  1560: v_mul_legacy_f32_e32 v85, v101, v85
  1564: v_fmac_f32_e32 v87, v92, v90
  1568: v_fmac_f32_e32 v86, v96, v90
  156c: v_fmac_f32_e32 v85, v100, v90
  1570: v_mov_b32_e32 v92, 1.0
  1574: v_fmac_f32_e32 v87, v95, v67
  1578: v_fmac_f32_e32 v86, v99, v67
  157c: v_fmac_f32_e32 v85, v103, v67
  1580: v_fmac_f32_e32 v87, v94, v69
  1584: v_fmac_f32_e32 v86, v98, v69
  1588: v_fmac_f32_e32 v85, v102, v69
L_158c:
  158c: s_mov_b32 exec_lo, s2
  1590: v_fma_f32 v68, v60, s50, -0.5
  1598: v_fma_f32 v69, v62, s51, -0.5
  15a0: v_rcp_f32_e32 v67, s50
  15a4: s_movk_i32 s32, 0x92
  15a8: s_mov_b32 s33, 0xc00000
  15b0: v_floor_f32_e32 v71, v68
  15b4: v_floor_f32_e32 v75, v69
  15b8: v_rcp_f32_e32 v70, s51
  15bc: s_brev_b32 s34, 40
  15c0: s_mov_b32 s35, 0
  15c4: v_add_f32_e32 v71, 1.0, v71
  15c8: v_add_f32_e32 v75, 1.0, v75
  15cc: v_fract_f32_e32 v78, v69
  15d0: v_fract_f32_e32 v80, v68
  15d4: v_mul_legacy_f32_e32 v76, v71, v67
  15d8: v_mul_legacy_f32_e32 v77, v75, v70
  15dc: v_mul_legacy_f32_e32 v75, v57, v92
  15e0: v_sub_f32_e32 v79, 1.0, v78
  15e4: v_sub_f32_e32 v81, 1.0, v80
  15e8: v_mul_legacy_f32_e32 v92, v78, v80
  15ec: image_gather4_lz v[88:91], [v76,v77], s[8:15], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  15f8: v_mul_legacy_f32_e32 v70, v75, v83
  15fc: v_mul_legacy_f32_e32 v93, v79, v80
  1600: v_mul_legacy_f32_e32 v69, v85, v75
  1604: v_mul_legacy_f32_e32 v95, v81, v78
  1608: v_mul_legacy_f32_e32 v94, v79, v81
  160c: v_mul_legacy_f32_e32 v68, v86, v75
  1610: v_mul_legacy_f32_e32 v67, v87, v75
  1614: v_mul_legacy_f32_e32 v71, v75, v72
  1618: v_mul_legacy_f32_e32 v72, v75, v84
  161c: s_waitcnt vmcnt(0)
  1620: v_sub_f32_e32 v80, v88, v9
  1624: v_mul_legacy_f32_e32 v83, s37, v88
  1628: v_sub_f32_e32 v81, v89, v9
  162c: v_mul_legacy_f32_e32 v85, s37, v89
  1630: v_sub_f32_e32 v82, v90, v9
  1634: v_mul_legacy_f32_e32 v86, s37, v90
  1638: v_cmp_lt_f32_e64 s2, |v80|, v83
  1640: v_sub_f32_e32 v84, v91, v9
  1644: v_mul_legacy_f32_e32 v87, s37, v91
  1648: v_cndmask_b32_e64 v96, 0, 1.0, s2
  1650: v_cmp_lt_f32_e64 s2, |v81|, v85
  1658: v_cndmask_b32_e64 v99, 0, 1.0, s2
  1660: v_cmp_lt_f32_e64 s2, |v82|, v86
  1668: v_cndmask_b32_e64 v98, 0, 1.0, s2
  1670: v_cmp_lt_f32_e64 s2, |v84|, v87
  1678: v_cndmask_b32_e64 v97, 0, 1.0, s2
  1680: s_and_saveexec_b32 s3, vcc_lo
  1684: v_cmp_ge_f32_e64 s2, s39, v88
  168c: v_cndmask_b32_e64 v96, 1.0, v96, s2
  1694: v_cmp_ge_f32_e64 s2, s39, v89
  169c: v_cndmask_b32_e64 v99, 1.0, v99, s2
  16a4: v_cmp_ge_f32_e64 s2, s39, v90
  16ac: v_cndmask_b32_e64 v98, 1.0, v98, s2
  16b4: v_cmp_ge_f32_e64 s2, s39, v91
  16bc: v_cndmask_b32_e64 v97, 1.0, v97, s2
  16c4: s_mov_b32 exec_lo, s3
  16c8: s_mov_b32 s35, 0
  16cc: s_brev_b32 s34, 40
  16d0: s_mov_b32 s33, 0xc00000
  16d8: s_movk_i32 s32, 0x92
  16dc: v_cmp_eq_f32_e64 s7, 0, v96
  16e4: image_gather4_lz v[88:91], [v76,v77], s[72:79], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  16f0: image_gather4_lz v[80:83], [v76,v77], s[72:79], s[32:35] dmask:0x2 dim:SQ_RSRC_IMG_2D
  16fc: image_gather4_lz v[84:87], [v76,v77], s[72:79], s[32:35] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1708: v_cmp_eq_f32_e64 s6, 0, v99
  1710: s_waitcnt vmcnt(2)
  1714: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v89                 ; 0x3d4ccccd=0.05f
  1720: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v88                 ; 0x3d4ccccd=0.05f
  172c: v_cndmask_b32_e64 v101, 0, -1, s2
  1734: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v90                 ; 0x3d4ccccd=0.05f
  1740: v_cndmask_b32_e64 v100, 0, -1, s3
  1748: s_waitcnt vmcnt(1)
  174c: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v80                 ; 0x3d4ccccd=0.05f
  1758: v_cndmask_b32_e64 v101, 0, v101, s6
  1760: v_cndmask_b32_e64 v102, 0, -1, s2
  1768: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v91                 ; 0x3d4ccccd=0.05f
  1774: v_cndmask_b32_e64 v104, 0, 1, s3
  177c: v_cmp_eq_f32_e64 s3, 0, v98
  1784: v_cndmask_b32_e64 v100, 0, v100, s7
  178c: v_cndmask_b32_e64 v103, 0, -1, s2
  1794: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v81                 ; 0x3d4ccccd=0.05f
  17a0: v_cndmask_b32_e64 v102, 0, v102, s3
  17a8: v_cmp_eq_f32_e64 s3, 0, v97
  17b0: v_and_b32_e32 v100, v104, v100
  17b4: v_cndmask_b32_e64 v105, 0, 1, s2
  17bc: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v82                 ; 0x3d4ccccd=0.05f
  17c8: v_cndmask_b32_e64 v103, 0, v103, s3
  17d0: s_waitcnt vmcnt(0)
  17d4: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v84                 ; 0x3d4ccccd=0.05f
  17e0: v_sub_nc_u32_e32 v100, 0, v100
  17e4: v_and_b32_e32 v101, v105, v101
  17e8: v_cndmask_b32_e64 v106, 0, 1, s2
  17f0: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v83                 ; 0x3d4ccccd=0.05f
  17fc: v_cndmask_b32_e64 v104, 0, 1, s3
  1804: v_sub_nc_u32_e32 v101, 0, v101
  1808: v_and_b32_e32 v102, v106, v102
  180c: v_cndmask_b32_e64 v107, 0, 1, s2
  1814: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v85                 ; 0x3d4ccccd=0.05f
  1820: v_and_b32_e32 v100, v104, v100
  1824: v_sub_nc_u32_e32 v102, 0, v102
  1828: v_and_b32_e32 v103, v107, v103
  182c: v_cndmask_b32_e64 v105, 0, 1, s2
  1834: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v86                 ; 0x3d4ccccd=0.05f
  1840: v_sub_nc_u32_e32 v103, 0, v103
  1844: v_and_b32_e32 v101, v105, v101
  1848: v_cndmask_b32_e64 v106, 0, 1, s2
  1850: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v87                 ; 0x3d4ccccd=0.05f
  185c: v_cmp_eq_u32_e64 s3, 0, v101
  1864: v_and_b32_e32 v102, v106, v102
  1868: v_cndmask_b32_e64 v107, 0, 1, s2
  1870: v_cmp_eq_u32_e64 s2, 0, v100
  1878: v_cndmask_b32_e64 v99, 1.0, v99, s3
  1880: v_and_b32_e32 v103, v107, v103
  1884: v_cndmask_b32_e64 v96, 1.0, v96, s2
  188c: v_cmp_eq_u32_e64 s2, 0, v102
  1894: v_mul_legacy_f32_e32 v102, v92, v99
  1898: v_mov_b32_e32 v99, 0
  189c: v_mul_legacy_f32_e32 v95, v95, v96
  18a0: v_cndmask_b32_e64 v98, 1.0, v98, s2
  18a8: v_cmp_eq_u32_e64 s2, 0, v103
  18b0: v_cmp_lt_f32_e64 s6, 0, v102
  18b8: v_mov_b32_e32 v96, v99
  18bc: v_cmp_lt_f32_e64 s7, 0, v95
  18c4: v_mul_legacy_f32_e32 v92, v93, v98
  18c8: v_cndmask_b32_e64 v97, 1.0, v97, s2
  18d0: v_mov_b32_e32 v98, v99
  18d4: v_mov_b32_e32 v100, v99
  18d8: s_or_b32 s6, s7, s6
  18dc: v_cmp_lt_f32_e64 s2, 0, v92
  18e4: v_mul_legacy_f32_e32 v93, v94, v97
  18e8: v_mov_b32_e32 v97, v99
  18ec: v_mov_b32_e32 v94, v99
  18f0: v_mov_b32_e32 v101, v99
  18f4: s_or_b32 s2, s2, s6
  18f8: v_cmp_lt_f32_e64 s3, 0, v93
  1900: s_or_b32 s2, s3, s2
  1904: s_and_saveexec_b32 s2, s2
  1908: s_cbranch_execz 45                                   ; -> L_19c0
  190c: image_gather4_lz v[103:106], [v76,v77], s[24:31], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1918: image_gather4_lz v[107:110], [v76,v77], s[24:31], s[32:35] dmask:0x2 dim:SQ_RSRC_IMG_2D
  1924: image_gather4_lz v[111:114], [v76,v77], s[24:31], s[32:35] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1930: v_add_f32_e32 v76, v95, v102
  1934: v_add_f32_e32 v94, v92, v93
  1938: v_add_f32_e32 v76, v76, v94
  193c: v_rcp_f32_e32 v76, v76
  1940: v_mul_legacy_f32_e32 v94, v102, v76
  1944: v_mul_legacy_f32_e32 v95, v95, v76
  1948: v_mul_legacy_f32_e32 v97, v81, v94
  194c: v_mul_legacy_f32_e32 v96, v89, v94
  1950: v_mul_legacy_f32_e32 v98, v85, v94
  1954: v_mul_legacy_f32_e32 v81, v92, v76
  1958: v_mul_legacy_f32_e32 v76, v93, v76
  195c: v_fmac_f32_e32 v97, v80, v95
  1960: v_fmac_f32_e32 v96, v88, v95
  1964: v_fmac_f32_e32 v98, v84, v95
  1968: v_fmac_f32_e32 v97, v83, v76
  196c: v_fmac_f32_e32 v96, v91, v76
  1970: v_fmac_f32_e32 v98, v87, v76
  1974: v_fmac_f32_e32 v97, v82, v81
  1978: v_fmac_f32_e32 v96, v90, v81
  197c: v_fmac_f32_e32 v98, v86, v81
  1980: s_waitcnt vmcnt(2)
  1984: v_mul_legacy_f32_e32 v100, v104, v94
  1988: s_waitcnt vmcnt(1)
  198c: v_mul_legacy_f32_e32 v101, v108, v94
  1990: s_waitcnt vmcnt(0)
  1994: v_mul_legacy_f32_e32 v99, v112, v94
  1998: v_mov_b32_e32 v94, 1.0
  199c: v_fmac_f32_e32 v100, v103, v95
  19a0: v_fmac_f32_e32 v101, v107, v95
  19a4: v_fmac_f32_e32 v99, v111, v95
  19a8: v_fmac_f32_e32 v100, v106, v76
  19ac: v_fmac_f32_e32 v101, v110, v76
  19b0: v_fmac_f32_e32 v99, v114, v76
  19b4: v_fmac_f32_e32 v100, v105, v81
  19b8: v_fmac_f32_e32 v101, v109, v81
  19bc: v_fmac_f32_e32 v99, v113, v81
L_19c0:
  19c0: s_mov_b32 exec_lo, s2
  19c4: s_movk_i32 s32, 0x92
  19c8: s_mov_b32 s33, 0xc00000
  19d0: s_brev_b32 s34, 40
  19d4: s_mov_b32 s35, 0
  19d8: v_mul_legacy_f32_e32 v76, v56, v94
  19dc: image_gather4_lz v[80:83], [v66,v77], s[8:15], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  19e8: v_mul_legacy_f32_e32 v92, v74, v78
  19ec: v_mul_legacy_f32_e32 v93, v78, v73
  19f0: v_mul_legacy_f32_e32 v94, v79, v73
  19f4: v_fmac_f32_e32 v70, v76, v96
  19f8: v_fmac_f32_e32 v69, v99, v76
  19fc: v_fmac_f32_e32 v72, v76, v98
  1a00: v_mul_legacy_f32_e32 v95, v79, v74
  1a04: v_fmac_f32_e32 v67, v100, v76
  1a08: v_fmac_f32_e32 v68, v101, v76
  1a0c: v_fmac_f32_e32 v71, v76, v97
  1a10: s_waitcnt vmcnt(0)
  1a14: v_sub_f32_e32 v84, v80, v9
  1a18: v_mul_legacy_f32_e32 v87, s37, v80
  1a1c: v_sub_f32_e32 v85, v81, v9
  1a20: v_mul_legacy_f32_e32 v89, s37, v81
  1a24: v_sub_f32_e32 v86, v82, v9
  1a28: v_mul_legacy_f32_e32 v90, s37, v82
  1a2c: v_cmp_lt_f32_e64 s2, |v84|, v87
  1a34: v_sub_f32_e32 v88, v83, v9
  1a38: v_mul_legacy_f32_e32 v91, s37, v83
  1a3c: v_cndmask_b32_e64 v96, 0, 1.0, s2
  1a44: v_cmp_lt_f32_e64 s2, |v85|, v89
  1a4c: v_cndmask_b32_e64 v99, 0, 1.0, s2
  1a54: v_cmp_lt_f32_e64 s2, |v86|, v90
  1a5c: v_cndmask_b32_e64 v98, 0, 1.0, s2
  1a64: v_cmp_lt_f32_e64 s2, |v88|, v91
  1a6c: v_cndmask_b32_e64 v97, 0, 1.0, s2
  1a74: s_and_saveexec_b32 s3, vcc_lo
  1a78: v_cmp_ge_f32_e64 s2, s39, v80
  1a80: v_cndmask_b32_e64 v96, 1.0, v96, s2
  1a88: v_cmp_ge_f32_e64 s2, s39, v81
  1a90: v_cndmask_b32_e64 v99, 1.0, v99, s2
  1a98: v_cmp_ge_f32_e64 s2, s39, v82
  1aa0: v_cndmask_b32_e64 v98, 1.0, v98, s2
  1aa8: v_cmp_ge_f32_e64 s2, s39, v83
  1ab0: v_cndmask_b32_e64 v97, 1.0, v97, s2
  1ab8: s_mov_b32 exec_lo, s3
  1abc: s_mov_b32 s35, 0
  1ac0: s_brev_b32 s34, 40
  1ac4: s_mov_b32 s33, 0xc00000
  1acc: s_movk_i32 s32, 0x92
  1ad0: v_cmp_eq_f32_e64 s7, 0, v96
  1ad8: image_gather4_lz v[88:91], [v66,v77], s[72:79], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1ae4: image_gather4_lz v[80:83], [v66,v77], s[72:79], s[32:35] dmask:0x2 dim:SQ_RSRC_IMG_2D
  1af0: image_gather4_lz v[84:87], [v66,v77], s[72:79], s[32:35] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1afc: v_cmp_eq_f32_e64 s6, 0, v99
  1b04: s_waitcnt vmcnt(2)
  1b08: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v89                 ; 0x3d4ccccd=0.05f
  1b14: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v88                 ; 0x3d4ccccd=0.05f
  1b20: v_cndmask_b32_e64 v101, 0, -1, s2
  1b28: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v90                 ; 0x3d4ccccd=0.05f
  1b34: v_cndmask_b32_e64 v100, 0, -1, s3
  1b3c: s_waitcnt vmcnt(1)
  1b40: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v80                 ; 0x3d4ccccd=0.05f
  1b4c: v_cndmask_b32_e64 v101, 0, v101, s6
  1b54: v_cndmask_b32_e64 v102, 0, -1, s2
  1b5c: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v91                 ; 0x3d4ccccd=0.05f
  1b68: v_cndmask_b32_e64 v104, 0, 1, s3
  1b70: v_cmp_eq_f32_e64 s3, 0, v98
  1b78: v_cndmask_b32_e64 v100, 0, v100, s7
  1b80: v_cndmask_b32_e64 v103, 0, -1, s2
  1b88: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v81                 ; 0x3d4ccccd=0.05f
  1b94: v_cndmask_b32_e64 v102, 0, v102, s3
  1b9c: v_cmp_eq_f32_e64 s3, 0, v97
  1ba4: v_and_b32_e32 v100, v104, v100
  1ba8: v_cndmask_b32_e64 v105, 0, 1, s2
  1bb0: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v82                 ; 0x3d4ccccd=0.05f
  1bbc: v_cndmask_b32_e64 v103, 0, v103, s3
  1bc4: s_waitcnt vmcnt(0)
  1bc8: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v84                 ; 0x3d4ccccd=0.05f
  1bd4: v_sub_nc_u32_e32 v100, 0, v100
  1bd8: v_and_b32_e32 v101, v105, v101
  1bdc: v_cndmask_b32_e64 v106, 0, 1, s2
  1be4: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v83                 ; 0x3d4ccccd=0.05f
  1bf0: v_cndmask_b32_e64 v104, 0, 1, s3
  1bf8: v_sub_nc_u32_e32 v101, 0, v101
  1bfc: v_and_b32_e32 v102, v106, v102
  1c00: v_cndmask_b32_e64 v107, 0, 1, s2
  1c08: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v85                 ; 0x3d4ccccd=0.05f
  1c14: v_and_b32_e32 v100, v104, v100
  1c18: v_sub_nc_u32_e32 v102, 0, v102
  1c1c: v_and_b32_e32 v103, v107, v103
  1c20: v_cndmask_b32_e64 v105, 0, 1, s2
  1c28: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v86                 ; 0x3d4ccccd=0.05f
  1c34: v_sub_nc_u32_e32 v103, 0, v103
  1c38: v_and_b32_e32 v101, v105, v101
  1c3c: v_cndmask_b32_e64 v106, 0, 1, s2
  1c44: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v87                 ; 0x3d4ccccd=0.05f
  1c50: v_cmp_eq_u32_e64 s3, 0, v101
  1c58: v_and_b32_e32 v102, v106, v102
  1c5c: v_cndmask_b32_e64 v107, 0, 1, s2
  1c64: v_cmp_eq_u32_e64 s2, 0, v100
  1c6c: v_cndmask_b32_e64 v99, 1.0, v99, s3
  1c74: v_and_b32_e32 v103, v107, v103
  1c78: v_cndmask_b32_e64 v96, 1.0, v96, s2
  1c80: v_cmp_eq_u32_e64 s2, 0, v102
  1c88: v_mul_legacy_f32_e32 v101, v93, v99
  1c8c: v_mul_legacy_f32_e32 v100, v92, v96
  1c90: v_cndmask_b32_e64 v98, 1.0, v98, s2
  1c98: v_cmp_eq_u32_e64 s2, 0, v103
  1ca0: v_cmp_lt_f32_e64 s6, 0, v101
  1ca8: v_cmp_lt_f32_e64 s7, 0, v100
  1cb0: v_mul_legacy_f32_e32 v98, v94, v98
  1cb4: v_cndmask_b32_e64 v97, 1.0, v97, s2
  1cbc: s_or_b32 s6, s7, s6
  1cc0: v_cmp_lt_f32_e64 s2, 0, v98
  1cc8: v_mul_legacy_f32_e32 v99, v95, v97
  1ccc: v_mov_b32_e32 v95, 0
  1cd0: s_or_b32 s2, s2, s6
  1cd4: v_cmp_lt_f32_e64 s3, 0, v99
  1cdc: v_mov_b32_e32 v92, v95
  1ce0: v_mov_b32_e32 v93, v95
  1ce4: v_mov_b32_e32 v94, v95
  1ce8: v_mov_b32_e32 v102, v95
  1cec: v_mov_b32_e32 v96, v95
  1cf0: v_mov_b32_e32 v97, v95
  1cf4: s_or_b32 s2, s3, s2
  1cf8: s_and_saveexec_b32 s2, s2
  1cfc: s_cbranch_execz 45                                   ; -> L_1db4
  1d00: image_gather4_lz v[102:105], [v66,v77], s[24:31], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1d0c: image_gather4_lz v[106:109], [v66,v77], s[24:31], s[32:35] dmask:0x2 dim:SQ_RSRC_IMG_2D
  1d18: image_gather4_lz v[110:113], [v66,v77], s[24:31], s[32:35] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1d24: v_add_f32_e32 v92, v100, v101
  1d28: v_add_f32_e32 v93, v98, v99
  1d2c: v_add_f32_e32 v92, v92, v93
  1d30: v_rcp_f32_e32 v95, v92
  1d34: v_mul_legacy_f32_e32 v101, v101, v95
  1d38: v_mul_legacy_f32_e32 v100, v100, v95
  1d3c: v_mul_legacy_f32_e32 v93, v81, v101
  1d40: v_mul_legacy_f32_e32 v94, v85, v101
  1d44: v_mul_legacy_f32_e32 v92, v89, v101
  1d48: v_mul_legacy_f32_e32 v81, v98, v95
  1d4c: v_mul_legacy_f32_e32 v85, v99, v95
  1d50: v_fmac_f32_e32 v93, v80, v100
  1d54: v_fmac_f32_e32 v94, v84, v100
  1d58: v_fmac_f32_e32 v92, v88, v100
  1d5c: v_fmac_f32_e32 v93, v83, v85
  1d60: v_fmac_f32_e32 v94, v87, v85
  1d64: v_fmac_f32_e32 v92, v91, v85
  1d68: v_fmac_f32_e32 v93, v82, v81
  1d6c: v_fmac_f32_e32 v94, v86, v81
  1d70: v_fmac_f32_e32 v92, v90, v81
  1d74: s_waitcnt vmcnt(2)
  1d78: v_mul_legacy_f32_e32 v96, v103, v101
  1d7c: s_waitcnt vmcnt(1)
  1d80: v_mul_legacy_f32_e32 v97, v107, v101
  1d84: s_waitcnt vmcnt(0)
  1d88: v_mul_legacy_f32_e32 v95, v111, v101
  1d8c: v_fmac_f32_e32 v96, v102, v100
  1d90: v_fmac_f32_e32 v97, v106, v100
  1d94: v_fmac_f32_e32 v95, v110, v100
  1d98: v_mov_b32_e32 v102, 1.0
  1d9c: v_fmac_f32_e32 v96, v105, v85
  1da0: v_fmac_f32_e32 v97, v109, v85
  1da4: v_fmac_f32_e32 v95, v113, v85
  1da8: v_fmac_f32_e32 v96, v104, v81
  1dac: v_fmac_f32_e32 v97, v108, v81
  1db0: v_fmac_f32_e32 v95, v112, v81
L_1db4:
  1db4: s_mov_b32 exec_lo, s2
  1db8: v_fma_f32 v86, v59, s50, -0.5
  1dc0: v_rcp_f32_e32 v80, s50
  1dc4: s_movk_i32 s32, 0x92
  1dc8: s_mov_b32 s33, 0xc00000
  1dd0: s_brev_b32 s34, 40
  1dd4: v_floor_f32_e32 v81, v86
  1dd8: s_mov_b32 s35, 0
  1ddc: v_fract_f32_e32 v86, v86
  1de0: v_add_f32_e32 v81, 1.0, v81
  1de4: v_sub_f32_e32 v87, 1.0, v86
  1de8: v_mul_legacy_f32_e32 v81, v81, v80
  1dec: v_mul_legacy_f32_e32 v80, v54, v102
  1df0: image_gather4_lz v[82:85], [v81,v77], s[8:15], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1dfc: v_fmac_f32_e32 v67, v96, v80
  1e00: v_fmac_f32_e32 v69, v95, v80
  1e04: v_fmac_f32_e32 v72, v80, v94
  1e08: v_mul_legacy_f32_e32 v94, v78, v86
  1e0c: v_mul_legacy_f32_e32 v95, v79, v86
  1e10: v_mul_legacy_f32_e32 v96, v87, v78
  1e14: v_mul_legacy_f32_e32 v78, v79, v87
  1e18: v_fmac_f32_e32 v70, v80, v92
  1e1c: v_fmac_f32_e32 v68, v97, v80
  1e20: v_fmac_f32_e32 v71, v80, v93
  1e24: s_waitcnt vmcnt(0)
  1e28: v_sub_f32_e32 v79, v82, v9
  1e2c: v_mul_legacy_f32_e32 v88, s37, v82
  1e30: v_sub_f32_e32 v86, v83, v9
  1e34: v_mul_legacy_f32_e32 v90, s37, v83
  1e38: v_sub_f32_e32 v87, v84, v9
  1e3c: v_mul_legacy_f32_e32 v91, s37, v84
  1e40: v_cmp_lt_f32_e64 s2, |v79|, v88
  1e48: v_sub_f32_e32 v89, v85, v9
  1e4c: v_mul_legacy_f32_e32 v92, s37, v85
  1e50: v_cndmask_b32_e64 v79, 0, 1.0, s2
  1e58: v_cmp_lt_f32_e64 s2, |v86|, v90
  1e60: v_cndmask_b32_e64 v99, 0, 1.0, s2
  1e68: v_cmp_lt_f32_e64 s2, |v87|, v91
  1e70: v_cndmask_b32_e64 v98, 0, 1.0, s2
  1e78: v_cmp_lt_f32_e64 s2, |v89|, v92
  1e80: v_cndmask_b32_e64 v97, 0, 1.0, s2
  1e88: s_and_saveexec_b32 s3, vcc_lo
  1e8c: v_cmp_ge_f32_e64 s2, s39, v82
  1e94: v_cndmask_b32_e64 v79, 1.0, v79, s2
  1e9c: v_cmp_ge_f32_e64 s2, s39, v83
  1ea4: v_cndmask_b32_e64 v99, 1.0, v99, s2
  1eac: v_cmp_ge_f32_e64 s2, s39, v84
  1eb4: v_cndmask_b32_e64 v98, 1.0, v98, s2
  1ebc: v_cmp_ge_f32_e64 s2, s39, v85
  1ec4: v_cndmask_b32_e64 v97, 1.0, v97, s2
  1ecc: s_mov_b32 exec_lo, s3
  1ed0: s_mov_b32 s35, 0
  1ed4: s_brev_b32 s34, 40
  1ed8: s_mov_b32 s33, 0xc00000
  1ee0: s_movk_i32 s32, 0x92
  1ee4: v_cmp_eq_f32_e64 s7, 0, v79
  1eec: image_gather4_lz v[90:93], [v81,v77], s[72:79], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1ef8: image_gather4_lz v[82:85], [v81,v77], s[72:79], s[32:35] dmask:0x2 dim:SQ_RSRC_IMG_2D
  1f04: image_gather4_lz v[86:89], [v81,v77], s[72:79], s[32:35] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1f10: v_cmp_eq_f32_e64 s6, 0, v99
  1f18: s_waitcnt vmcnt(2)
  1f1c: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v91                 ; 0x3d4ccccd=0.05f
  1f28: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v90                 ; 0x3d4ccccd=0.05f
  1f34: v_cndmask_b32_e64 v101, 0, -1, s2
  1f3c: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v92                 ; 0x3d4ccccd=0.05f
  1f48: v_cndmask_b32_e64 v100, 0, -1, s3
  1f50: s_waitcnt vmcnt(1)
  1f54: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v82                 ; 0x3d4ccccd=0.05f
  1f60: v_cndmask_b32_e64 v101, 0, v101, s6
  1f68: v_cndmask_b32_e64 v102, 0, -1, s2
  1f70: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v93                 ; 0x3d4ccccd=0.05f
  1f7c: v_cndmask_b32_e64 v104, 0, 1, s3
  1f84: v_cmp_eq_f32_e64 s3, 0, v98
  1f8c: v_cndmask_b32_e64 v100, 0, v100, s7
  1f94: v_cndmask_b32_e64 v103, 0, -1, s2
  1f9c: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v83                 ; 0x3d4ccccd=0.05f
  1fa8: v_cndmask_b32_e64 v102, 0, v102, s3
  1fb0: v_cmp_eq_f32_e64 s3, 0, v97
  1fb8: v_and_b32_e32 v100, v104, v100
  1fbc: v_cndmask_b32_e64 v105, 0, 1, s2
  1fc4: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v84                 ; 0x3d4ccccd=0.05f
  1fd0: v_cndmask_b32_e64 v103, 0, v103, s3
  1fd8: s_waitcnt vmcnt(0)
  1fdc: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v86                 ; 0x3d4ccccd=0.05f
  1fe8: v_sub_nc_u32_e32 v100, 0, v100
  1fec: v_and_b32_e32 v101, v105, v101
  1ff0: v_cndmask_b32_e64 v106, 0, 1, s2
  1ff8: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v85                 ; 0x3d4ccccd=0.05f
  2004: v_cndmask_b32_e64 v104, 0, 1, s3
  200c: v_sub_nc_u32_e32 v101, 0, v101
  2010: v_and_b32_e32 v102, v106, v102
  2014: v_cndmask_b32_e64 v107, 0, 1, s2
  201c: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v87                 ; 0x3d4ccccd=0.05f
  2028: v_and_b32_e32 v100, v104, v100
  202c: v_sub_nc_u32_e32 v102, 0, v102
  2030: v_and_b32_e32 v103, v107, v103
  2034: v_cndmask_b32_e64 v105, 0, 1, s2
  203c: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v88                 ; 0x3d4ccccd=0.05f
  2048: v_sub_nc_u32_e32 v103, 0, v103
  204c: v_and_b32_e32 v101, v105, v101
  2050: v_cndmask_b32_e64 v106, 0, 1, s2
  2058: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v89                 ; 0x3d4ccccd=0.05f
  2064: v_cmp_eq_u32_e64 s3, 0, v101
  206c: v_and_b32_e32 v102, v106, v102
  2070: v_cndmask_b32_e64 v107, 0, 1, s2
  2078: v_cmp_eq_u32_e64 s2, 0, v100
  2080: v_cndmask_b32_e64 v99, 1.0, v99, s3
  2088: v_and_b32_e32 v103, v107, v103
  208c: v_cndmask_b32_e64 v79, 1.0, v79, s2
  2094: v_cmp_eq_u32_e64 s2, 0, v102
  209c: v_mul_legacy_f32_e32 v101, v94, v99
  20a0: v_mul_legacy_f32_e32 v100, v96, v79
  20a4: v_cndmask_b32_e64 v98, 1.0, v98, s2
  20ac: v_cmp_eq_u32_e64 s2, 0, v103
  20b4: v_cmp_lt_f32_e64 s6, 0, v101
  20bc: v_mov_b32_e32 v96, 0
  20c0: v_cmp_lt_f32_e64 s7, 0, v100
  20c8: v_mul_legacy_f32_e32 v99, v95, v98
  20cc: v_cndmask_b32_e64 v97, 1.0, v97, s2
  20d4: v_mov_b32_e32 v79, v96
  20d8: s_or_b32 s6, s7, s6
  20dc: v_cmp_lt_f32_e64 s2, 0, v99
  20e4: v_mul_legacy_f32_e32 v78, v78, v97
  20e8: v_mov_b32_e32 v94, v96
  20ec: v_mov_b32_e32 v95, v96
  20f0: v_mov_b32_e32 v102, v96
  20f4: v_mov_b32_e32 v97, v96
  20f8: v_cmp_lt_f32_e64 s3, 0, v78
  2100: v_mov_b32_e32 v98, v96
  2104: s_or_b32 s2, s2, s6
  2108: s_or_b32 s2, s3, s2
  210c: s_and_saveexec_b32 s2, s2
  2110: s_cbranch_execz 45                                   ; -> L_21c8
  2114: image_gather4_lz v[102:105], [v81,v77], s[24:31], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2120: image_gather4_lz v[106:109], [v81,v77], s[24:31], s[32:35] dmask:0x2 dim:SQ_RSRC_IMG_2D
  212c: image_gather4_lz v[110:113], [v81,v77], s[24:31], s[32:35] dmask:0x4 dim:SQ_RSRC_IMG_2D
  2138: v_add_f32_e32 v77, v100, v101
  213c: v_add_f32_e32 v79, v99, v78
  2140: v_add_f32_e32 v77, v77, v79
  2144: v_rcp_f32_e32 v77, v77
  2148: v_mul_legacy_f32_e32 v81, v101, v77
  214c: v_mul_legacy_f32_e32 v100, v100, v77
  2150: v_mul_legacy_f32_e32 v94, v83, v81
  2154: v_mul_legacy_f32_e32 v79, v91, v81
  2158: v_mul_legacy_f32_e32 v95, v87, v81
  215c: v_mul_legacy_f32_e32 v83, v99, v77
  2160: v_mul_legacy_f32_e32 v77, v78, v77
  2164: v_fmac_f32_e32 v94, v82, v100
  2168: v_fmac_f32_e32 v79, v90, v100
  216c: v_fmac_f32_e32 v95, v86, v100
  2170: v_fmac_f32_e32 v94, v85, v77
  2174: v_fmac_f32_e32 v79, v93, v77
  2178: v_fmac_f32_e32 v95, v89, v77
  217c: v_fmac_f32_e32 v94, v84, v83
  2180: v_fmac_f32_e32 v79, v92, v83
  2184: v_fmac_f32_e32 v95, v88, v83
  2188: s_waitcnt vmcnt(2)
  218c: v_mul_legacy_f32_e32 v97, v103, v81
  2190: s_waitcnt vmcnt(1)
  2194: v_mul_legacy_f32_e32 v98, v107, v81
  2198: s_waitcnt vmcnt(0)
  219c: v_mul_legacy_f32_e32 v96, v111, v81
  21a0: v_fmac_f32_e32 v97, v102, v100
  21a4: v_fmac_f32_e32 v98, v106, v100
  21a8: v_fmac_f32_e32 v96, v110, v100
  21ac: v_mov_b32_e32 v102, 1.0
  21b0: v_fmac_f32_e32 v97, v105, v77
  21b4: v_fmac_f32_e32 v98, v109, v77
  21b8: v_fmac_f32_e32 v96, v113, v77
  21bc: v_fmac_f32_e32 v97, v104, v83
  21c0: v_fmac_f32_e32 v98, v108, v83
  21c4: v_fmac_f32_e32 v96, v112, v83
L_21c8:
  21c8: s_mov_b32 exec_lo, s2
  21cc: v_fma_f32 v85, v58, s51, -0.5
  21d4: v_rcp_f32_e32 v77, s51
  21d8: s_movk_i32 s32, 0x92
  21dc: s_mov_b32 s33, 0xc00000
  21e4: s_brev_b32 s34, 40
  21e8: v_floor_f32_e32 v78, v85
  21ec: s_mov_b32 s35, 0
  21f0: v_fract_f32_e32 v85, v85
  21f4: v_add_f32_e32 v78, 1.0, v78
  21f8: v_sub_f32_e32 v86, 1.0, v85
  21fc: v_mul_legacy_f32_e32 v93, v85, v73
  2200: v_mul_legacy_f32_e32 v78, v78, v77
  2204: v_mul_legacy_f32_e32 v77, v53, v102
  2208: v_mul_legacy_f32_e32 v73, v86, v73
  220c: image_gather4_lz v[81:84], [v66,v78], s[8:15], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2218: v_fmac_f32_e32 v70, v77, v79
  221c: v_mul_legacy_f32_e32 v79, v74, v85
  2220: v_mul_legacy_f32_e32 v74, v86, v74
  2224: v_fmac_f32_e32 v71, v77, v94
  2228: v_fmac_f32_e32 v67, v97, v77
  222c: v_fmac_f32_e32 v69, v96, v77
  2230: v_fmac_f32_e32 v68, v98, v77
  2234: v_fmac_f32_e32 v72, v77, v95
  2238: s_waitcnt vmcnt(0)
  223c: v_sub_f32_e32 v85, v81, v9
  2240: v_mul_legacy_f32_e32 v88, s37, v81
  2244: v_sub_f32_e32 v86, v82, v9
  2248: v_mul_legacy_f32_e32 v90, s37, v82
  224c: v_sub_f32_e32 v87, v83, v9
  2250: v_mul_legacy_f32_e32 v91, s37, v83
  2254: v_cmp_lt_f32_e64 s2, |v85|, v88
  225c: v_sub_f32_e32 v89, v84, v9
  2260: v_mul_legacy_f32_e32 v92, s37, v84
  2264: v_cndmask_b32_e64 v94, 0, 1.0, s2
  226c: v_cmp_lt_f32_e64 s2, |v86|, v90
  2274: v_cndmask_b32_e64 v97, 0, 1.0, s2
  227c: v_cmp_lt_f32_e64 s2, |v87|, v91
  2284: v_cndmask_b32_e64 v96, 0, 1.0, s2
  228c: v_cmp_lt_f32_e64 s2, |v89|, v92
  2294: v_cndmask_b32_e64 v95, 0, 1.0, s2
  229c: s_and_saveexec_b32 s3, vcc_lo
  22a0: v_cmp_ge_f32_e64 s2, s39, v81
  22a8: v_cndmask_b32_e64 v94, 1.0, v94, s2
  22b0: v_cmp_ge_f32_e64 s2, s39, v82
  22b8: v_cndmask_b32_e64 v97, 1.0, v97, s2
  22c0: v_cmp_ge_f32_e64 s2, s39, v83
  22c8: v_cndmask_b32_e64 v96, 1.0, v96, s2
  22d0: v_cmp_ge_f32_e64 s2, s39, v84
  22d8: v_cndmask_b32_e64 v95, 1.0, v95, s2
  22e0: s_mov_b32 exec_lo, s3
  22e4: s_mov_b32 s35, 0
  22e8: s_brev_b32 s34, 40
  22ec: s_mov_b32 s33, 0xc00000
  22f4: s_movk_i32 s32, 0x92
  22f8: v_cmp_eq_f32_e64 s7, 0, v94
  2300: image_gather4_lz v[89:92], [v66,v78], s[72:79], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  230c: image_gather4_lz v[81:84], [v66,v78], s[72:79], s[32:35] dmask:0x2 dim:SQ_RSRC_IMG_2D
  2318: image_gather4_lz v[85:88], [v66,v78], s[72:79], s[32:35] dmask:0x4 dim:SQ_RSRC_IMG_2D
  2324: v_cmp_eq_f32_e64 s6, 0, v97
  232c: s_waitcnt vmcnt(2)
  2330: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v90                 ; 0x3d4ccccd=0.05f
  233c: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v89                 ; 0x3d4ccccd=0.05f
  2348: v_cndmask_b32_e64 v99, 0, -1, s2
  2350: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v91                 ; 0x3d4ccccd=0.05f
  235c: v_cndmask_b32_e64 v98, 0, -1, s3
  2364: s_waitcnt vmcnt(1)
  2368: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v81                 ; 0x3d4ccccd=0.05f
  2374: v_cndmask_b32_e64 v99, 0, v99, s6
  237c: v_cndmask_b32_e64 v100, 0, -1, s2
  2384: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v92                 ; 0x3d4ccccd=0.05f
  2390: v_cndmask_b32_e64 v102, 0, 1, s3
  2398: v_cmp_eq_f32_e64 s3, 0, v96
  23a0: v_cndmask_b32_e64 v98, 0, v98, s7
  23a8: v_cndmask_b32_e64 v101, 0, -1, s2
  23b0: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v82                 ; 0x3d4ccccd=0.05f
  23bc: v_cndmask_b32_e64 v100, 0, v100, s3
  23c4: v_cmp_eq_f32_e64 s3, 0, v95
  23cc: v_and_b32_e32 v98, v102, v98
  23d0: v_cndmask_b32_e64 v103, 0, 1, s2
  23d8: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v83                 ; 0x3d4ccccd=0.05f
  23e4: v_cndmask_b32_e64 v101, 0, v101, s3
  23ec: s_waitcnt vmcnt(0)
  23f0: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v85                 ; 0x3d4ccccd=0.05f
  23fc: v_sub_nc_u32_e32 v98, 0, v98
  2400: v_and_b32_e32 v99, v103, v99
  2404: v_cndmask_b32_e64 v104, 0, 1, s2
  240c: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v84                 ; 0x3d4ccccd=0.05f
  2418: v_cndmask_b32_e64 v102, 0, 1, s3
  2420: v_sub_nc_u32_e32 v99, 0, v99
  2424: v_and_b32_e32 v100, v104, v100
  2428: v_cndmask_b32_e64 v105, 0, 1, s2
  2430: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v86                 ; 0x3d4ccccd=0.05f
  243c: v_and_b32_e32 v98, v102, v98
  2440: v_sub_nc_u32_e32 v100, 0, v100
  2444: v_and_b32_e32 v101, v105, v101
  2448: v_cndmask_b32_e64 v103, 0, 1, s2
  2450: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v87                 ; 0x3d4ccccd=0.05f
  245c: v_sub_nc_u32_e32 v101, 0, v101
  2460: v_and_b32_e32 v99, v103, v99
  2464: v_cndmask_b32_e64 v104, 0, 1, s2
  246c: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v88                 ; 0x3d4ccccd=0.05f
  2478: v_cmp_eq_u32_e64 s3, 0, v99
  2480: v_and_b32_e32 v100, v104, v100
  2484: v_cndmask_b32_e64 v105, 0, 1, s2
  248c: v_cmp_eq_u32_e64 s2, 0, v98
  2494: v_cndmask_b32_e64 v97, 1.0, v97, s3
  249c: v_and_b32_e32 v101, v105, v101
  24a0: v_cndmask_b32_e64 v94, 1.0, v94, s2
  24a8: v_cmp_eq_u32_e64 s2, 0, v100
  24b0: v_mul_legacy_f32_e32 v99, v93, v97
  24b4: v_mov_b32_e32 v93, 0
  24b8: v_mul_legacy_f32_e32 v98, v79, v94
  24bc: v_cndmask_b32_e64 v96, 1.0, v96, s2
  24c4: v_cmp_eq_u32_e64 s2, 0, v101
  24cc: v_cmp_lt_f32_e64 s6, 0, v99
  24d4: v_mov_b32_e32 v79, v93
  24d8: v_cmp_lt_f32_e64 s7, 0, v98
  24e0: v_mul_legacy_f32_e32 v94, v73, v96
  24e4: v_cndmask_b32_e64 v95, 1.0, v95, s2
  24ec: v_mov_b32_e32 v73, v93
  24f0: v_mov_b32_e32 v100, v93
  24f4: s_or_b32 s6, s7, s6
  24f8: v_cmp_lt_f32_e64 s2, 0, v94
  2500: v_mul_legacy_f32_e32 v95, v74, v95
  2504: v_mov_b32_e32 v74, v93
  2508: v_mov_b32_e32 v96, v93
  250c: v_mov_b32_e32 v97, v93
  2510: s_or_b32 s2, s2, s6
  2514: v_cmp_lt_f32_e64 s3, 0, v95
  251c: s_or_b32 s2, s3, s2
  2520: s_and_saveexec_b32 s2, s2
  2524: s_cbranch_execz 45                                   ; -> L_25dc
  2528: image_gather4_lz v[100:103], [v66,v78], s[24:31], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2534: image_gather4_lz v[104:107], [v66,v78], s[24:31], s[32:35] dmask:0x2 dim:SQ_RSRC_IMG_2D
  2540: image_gather4_lz v[108:111], [v66,v78], s[24:31], s[32:35] dmask:0x4 dim:SQ_RSRC_IMG_2D
  254c: v_add_f32_e32 v66, v98, v99
  2550: v_add_f32_e32 v73, v94, v95
  2554: v_add_f32_e32 v66, v66, v73
  2558: v_rcp_f32_e32 v66, v66
  255c: v_mul_legacy_f32_e32 v78, v99, v66
  2560: v_mul_legacy_f32_e32 v98, v98, v66
  2564: v_mul_legacy_f32_e32 v74, v82, v78
  2568: v_mul_legacy_f32_e32 v73, v90, v78
  256c: v_mul_legacy_f32_e32 v79, v86, v78
  2570: v_mul_legacy_f32_e32 v82, v94, v66
  2574: v_mul_legacy_f32_e32 v66, v95, v66
  2578: v_fmac_f32_e32 v74, v81, v98
  257c: v_fmac_f32_e32 v73, v89, v98
  2580: v_fmac_f32_e32 v79, v85, v98
  2584: v_fmac_f32_e32 v74, v84, v66
  2588: v_fmac_f32_e32 v73, v92, v66
  258c: v_fmac_f32_e32 v79, v88, v66
  2590: v_fmac_f32_e32 v74, v83, v82
  2594: v_fmac_f32_e32 v73, v91, v82
  2598: v_fmac_f32_e32 v79, v87, v82
  259c: s_waitcnt vmcnt(2)
  25a0: v_mul_legacy_f32_e32 v96, v101, v78
  25a4: s_waitcnt vmcnt(1)
  25a8: v_mul_legacy_f32_e32 v97, v105, v78
  25ac: s_waitcnt vmcnt(0)
  25b0: v_mul_legacy_f32_e32 v93, v109, v78
  25b4: v_fmac_f32_e32 v96, v100, v98
  25b8: v_fmac_f32_e32 v97, v104, v98
  25bc: v_fmac_f32_e32 v93, v108, v98
  25c0: v_mov_b32_e32 v100, 1.0
  25c4: v_fmac_f32_e32 v96, v103, v66
  25c8: v_fmac_f32_e32 v97, v107, v66
  25cc: v_fmac_f32_e32 v93, v111, v66
  25d0: v_fmac_f32_e32 v96, v102, v82
  25d4: v_fmac_f32_e32 v97, v106, v82
  25d8: v_fmac_f32_e32 v93, v110, v82
L_25dc:
  25dc: s_mov_b32 exec_lo, s2
  25e0: v_add_f32_e32 v66, v76, v75
  25e4: v_mul_legacy_f32_e32 v75, v52, v100
  25e8: s_mov_b32 s2, exec_lo
  25ec: v_add_f32_e32 v66, v66, v80
  25f0: v_fmac_f32_e32 v67, v96, v75
  25f4: v_fmac_f32_e32 v68, v97, v75
  25f8: v_fmac_f32_e32 v69, v93, v75
  25fc: v_fmac_f32_e32 v70, v75, v73
  2600: v_add_f32_e32 v66, v66, v77
  2604: v_fmac_f32_e32 v71, v75, v74
  2608: v_fmac_f32_e32 v72, v75, v79
  260c: v_fmac_f32_e32 v66, v52, v100
  2610: v_cmpx_lg_f32_e32 0, v66
  2614: v_rcp_f32_e32 v66, v66
  2618: v_mul_legacy_f32_e32 v67, v67, v66
  261c: v_mul_legacy_f32_e32 v68, v68, v66
  2620: v_mul_legacy_f32_e32 v69, v69, v66
  2624: v_mul_legacy_f32_e32 v70, v70, v66
  2628: v_mul_legacy_f32_e32 v71, v71, v66
  262c: v_mul_legacy_f32_e32 v72, v72, v66
  2630: s_mov_b32 exec_lo, s2
  2634: v_rcp_f32_e32 v66, s50
  2638: v_add_f32_e32 v73, 1.0, v63
  263c: v_add_f32_e32 v75, 1.0, v65
  2640: s_movk_i32 s24, 0x92
  2644: s_mov_b32 s25, 0xc00000
  264c: v_rcp_f32_e32 v74, s51
  2650: s_brev_b32 s26, 40
  2654: s_mov_b32 s27, 0
  2658: v_sub_f32_e32 v76, v64, v65
  265c: v_max_f32_e32 v64, 0, v71
  2660: v_mul_legacy_f32_e32 v73, v73, v66
  2664: v_max_f32_e32 v65, 0, v72
  2668: v_max_f32_e32 v66, 0, v69
  266c: v_sub_f32_e32 v77, 1.0, v76
  2670: v_max_f32_e32 v67, 0, v67
  2674: v_mul_legacy_f32_e32 v74, v75, v74
  2678: v_sub_f32_e32 v75, v48, v63
  267c: v_max_f32_e32 v63, 0, v70
  2680: v_max_f32_e32 v68, 0, v68
  2684: image_gather4_lz v[78:81], [v73,v74], s[8:15], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2690: v_sub_f32_e32 v70, 1.0, v75
  2694: v_mul_legacy_f32_e32 v48, v76, v75
  2698: v_mul_legacy_f32_e32 v69, v77, v75
  269c: v_mul_legacy_f32_e32 v71, v70, v76
  26a0: v_mul_legacy_f32_e32 v70, v77, v70
  26a4: s_waitcnt vmcnt(0)
  26a8: v_sub_f32_e32 v72, v78, v9
  26ac: v_mul_legacy_f32_e32 v76, s37, v78
  26b0: v_sub_f32_e32 v75, v79, v9
  26b4: v_mul_legacy_f32_e32 v84, s37, v79
  26b8: v_sub_f32_e32 v82, v80, v9
  26bc: v_mul_legacy_f32_e32 v85, s37, v80
  26c0: v_cmp_lt_f32_e64 s2, |v72|, v76
  26c8: v_sub_f32_e32 v83, v81, v9
  26cc: v_mul_legacy_f32_e32 v86, s37, v81
  26d0: v_cndmask_b32_e64 v77, 0, 1.0, s2
  26d8: v_cmp_lt_f32_e64 s2, |v75|, v84
  26e0: v_cndmask_b32_e64 v76, 0, 1.0, s2
  26e8: v_cmp_lt_f32_e64 s2, |v82|, v85
  26f0: v_cndmask_b32_e64 v75, 0, 1.0, s2
  26f8: v_cmp_lt_f32_e64 s2, |v83|, v86
  2700: v_cndmask_b32_e64 v72, 0, 1.0, s2
  2708: s_and_saveexec_b32 s2, vcc_lo
  270c: v_cmp_ge_f32_e32 vcc_lo, s39, v78
  2710: v_cndmask_b32_e32 v77, 1.0, v77, vcc_lo
  2714: v_cmp_ge_f32_e32 vcc_lo, s39, v79
  2718: v_cndmask_b32_e32 v76, 1.0, v76, vcc_lo
  271c: v_cmp_ge_f32_e32 vcc_lo, s39, v80
  2720: v_cndmask_b32_e32 v75, 1.0, v75, vcc_lo
  2724: v_cmp_ge_f32_e32 vcc_lo, s39, v81
  2728: v_cndmask_b32_e32 v72, 1.0, v72, vcc_lo
  272c: s_mov_b32 exec_lo, s2
  2730: s_movk_i32 s24, 0x92
  2734: s_mov_b32 s25, 0xc00000
  273c: s_brev_b32 s26, 40
  2740: s_mov_b32 s27, 0
  2744: v_cmp_eq_f32_e64 s7, 0, v77
  274c: image_gather4_lz v[78:81], [v73,v74], s[72:79], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2758: image_gather4_lz v[82:85], [v73,v74], s[72:79], s[24:27] dmask:0x2 dim:SQ_RSRC_IMG_2D
  2764: image_gather4_lz v[86:89], [v73,v74], s[72:79], s[24:27] dmask:0x4 dim:SQ_RSRC_IMG_2D
  2770: v_cmp_eq_f32_e64 s3, 0, v76
  2778: v_cmp_eq_f32_e64 s2, 0, v75
  2780: v_cmp_eq_f32_e32 vcc_lo, 0, v72
  2784: s_waitcnt vmcnt(2)
  2788: v_cmp_gt_f32_e64 s10, 0x3d4ccccd, v78                ; 0x3d4ccccd=0.05f
  2794: s_waitcnt vmcnt(1)
  2798: v_cmp_gt_f32_e64 s11, 0x3d4ccccd, v82                ; 0x3d4ccccd=0.05f
  27a4: v_cmp_gt_f32_e64 s9, 0x3d4ccccd, v79                 ; 0x3d4ccccd=0.05f
  27b0: v_cmp_gt_f32_e64 s12, 0x3d4ccccd, v83                ; 0x3d4ccccd=0.05f
  27bc: v_cmp_gt_f32_e64 s8, 0x3d4ccccd, v80                 ; 0x3d4ccccd=0.05f
  27c8: v_cndmask_b32_e64 v82, 0, -1, s10
  27d0: v_cndmask_b32_e64 v78, 0, 1, s11
  27d8: v_cmp_gt_f32_e64 s13, 0x3d4ccccd, v84                ; 0x3d4ccccd=0.05f
  27e4: v_cndmask_b32_e64 v79, 0, 1, s12
  27ec: v_cmp_gt_f32_e64 s6, 0x3d4ccccd, v81                 ; 0x3d4ccccd=0.05f
  27f8: v_cndmask_b32_e64 v82, 0, v82, s7
  2800: v_cmp_gt_f32_e64 s14, 0x3d4ccccd, v85                ; 0x3d4ccccd=0.05f
  280c: v_cndmask_b32_e64 v80, 0, 1, s13
  2814: v_and_b32_e32 v78, v78, v82
  2818: v_cndmask_b32_e64 v82, 0, -1, s9
  2820: v_cndmask_b32_e64 v81, 0, 1, s14
  2828: v_sub_nc_u32_e32 v78, 0, v78
  282c: v_cndmask_b32_e64 v82, 0, v82, s3
  2834: s_waitcnt vmcnt(0)
  2838: v_cmp_gt_f32_e64 s3, 0x3d4ccccd, v88                 ; 0x3d4ccccd=0.05f
  2844: v_and_b32_e32 v79, v79, v82
  2848: v_cndmask_b32_e64 v82, 0, -1, s8
  2850: v_cndmask_b32_e64 v84, 0, 1, s3
  2858: v_sub_nc_u32_e32 v79, 0, v79
  285c: v_cndmask_b32_e64 v82, 0, v82, s2
  2864: v_cmp_gt_f32_e64 s2, 0x3d4ccccd, v87                 ; 0x3d4ccccd=0.05f
  2870: v_and_b32_e32 v80, v80, v82
  2874: v_cndmask_b32_e64 v82, 0, -1, s6
  287c: v_cndmask_b32_e64 v83, 0, 1, s2
  2884: v_cmp_gt_f32_e64 s6, 0x3d4ccccd, v89                 ; 0x3d4ccccd=0.05f
  2890: v_sub_nc_u32_e32 v80, 0, v80
  2894: v_cndmask_b32_e32 v82, 0, v82, vcc_lo
  2898: v_cmp_gt_f32_e32 vcc_lo, 0x3d4ccccd, v86             ; 0x3d4ccccd=0.05f
  28a0: v_and_b32_e32 v79, v83, v79
  28a4: v_cndmask_b32_e64 v85, 0, 1, s6
  28ac: v_and_b32_e32 v80, v84, v80
  28b0: v_and_b32_e32 v81, v81, v82
  28b4: v_cndmask_b32_e64 v82, 0, 1, vcc_lo
  28bc: v_sub_nc_u32_e32 v81, 0, v81
  28c0: v_and_b32_e32 v78, v82, v78
  28c4: v_and_b32_e32 v81, v85, v81
  28c8: v_cmp_eq_u32_e32 vcc_lo, 0, v78
  28cc: v_cndmask_b32_e32 v77, 1.0, v77, vcc_lo
  28d0: v_cmp_eq_u32_e32 vcc_lo, 0, v79
  28d4: v_mul_legacy_f32_e32 v71, v71, v77
  28d8: v_cndmask_b32_e32 v76, 1.0, v76, vcc_lo
  28dc: v_cmp_eq_u32_e32 vcc_lo, 0, v80
  28e0: v_cndmask_b32_e32 v75, 1.0, v75, vcc_lo
  28e4: v_cmp_eq_u32_e32 vcc_lo, 0, v81
  28e8: v_cndmask_b32_e32 v78, 1.0, v72, vcc_lo
  28ec: v_mul_legacy_f32_e32 v72, v48, v76
  28f0: v_mul_legacy_f32_e32 v48, v69, v75
  28f4: v_cmp_lt_f32_e32 vcc_lo, 0, v71
  28f8: v_mov_b32_e32 v69, 0
  28fc: v_mul_legacy_f32_e32 v70, v70, v78
  2900: v_cmp_lt_f32_e64 s2, 0, v72
  2908: v_cmp_lt_f32_e64 s3, 0, v48
  2910: v_cmp_lt_f32_e64 s6, 0, v70
  2918: s_or_b32 s2, vcc_lo, s2
  291c: s_or_b32 s2, s3, s2
  2920: s_or_b32 s2, s6, s2
  2924: s_and_saveexec_b32 s2, s2
  2928: s_cbranch_execz 19                                   ; -> L_2978
  292c: image_gather4_lz v[73:76], [v73,v74], s[72:79], s[24:27] dmask:0x8 dim:SQ_RSRC_IMG_2D
  2938: v_add_f32_e32 v69, v71, v72
  293c: v_add_f32_e32 v77, v48, v70
  2940: v_add_f32_e32 v69, v69, v77
  2944: v_rcp_f32_e32 v69, v69
  2948: v_mul_legacy_f32_e32 v72, v72, v69
  294c: v_mul_legacy_f32_e32 v71, v71, v69
  2950: v_mul_legacy_f32_e32 v70, v70, v69
  2954: v_mul_legacy_f32_e32 v48, v48, v69
  2958: s_waitcnt vmcnt(0)
  295c: v_mul_legacy_f32_e32 v72, v74, v72
  2960: v_fmac_f32_e32 v72, v73, v71
  2964: v_fmac_f32_e32 v72, v76, v70
  2968: v_fmac_f32_e32 v72, v75, v48
  296c: v_fma_f32 v69, 0x40400000, v72, 1.0                  ; 0x40400000=3f
L_2978:
  2978: s_mov_b32 exec_lo, s2
  297c: v_mov_b32_e32 v48, 1
  2980: s_mov_b32 s6, exec_lo
  2984: v_cmpx_lt_f32_e32 0, v69
  2988: s_cbranch_execz 0x104                                ; -> L_2d9c
  298c: v_rcp_f32_e32 v33, v33
  2990: s_load_dwordx4 s[8:11], s[4:5], 0x1a0
  2998: v_ceil_f32_e32 v69, v69
  299c: v_mul_legacy_f32_e32 v70, v33, v29
  29a0: v_mul_legacy_f32_e32 v71, v33, v32
  29a4: v_mul_legacy_f32_e32 v72, v33, v31
  29a8: v_mul_legacy_f32_e32 v74, v33, v23
  29ac: v_mul_legacy_f32_e32 v75, v33, v25
  29b0: v_mul_legacy_f32_e32 v48, v70, v70
  29b4: v_mul_legacy_f32_e32 v77, v74, v74
  29b8: v_mul_legacy_f32_e32 v76, v75, v75
  29bc: v_fma_f32 v34, v33, v34, -v48
  29c4: s_waitcnt lgkmcnt(0)
  29c8: s_buffer_load_dword s7, s[8:11], null
  29d0: v_mul_legacy_f32_e32 v48, v71, v71
  29d4: v_fma_f32 v27, v33, v27, -v77
  29dc: v_fma_f32 v28, v33, v28, -v76
  29e4: v_sqrt_f32_e64 v34, |v34|
  29ec: v_fma_f32 v35, v33, v35, -v48
  29f4: v_mul_legacy_f32_e32 v48, v72, v72
  29f8: v_sqrt_f32_e64 v28, |v28|
  2a00: v_fma_f32 v30, v33, v30, -v48
  2a08: v_cvt_i32_f32_e32 v48, v69
  2a0c: v_sqrt_f32_e64 v35, |v35|
  2a14: v_cndmask_b32_e64 v69, 0, 1, s0
  2a1c: v_add_f32_e32 v73, v34, v34
  2a20: v_fmac_f32_e32 v70, 2.0, v34
  2a24: v_mul_legacy_f32_e32 v34, 0x3fb72474, v34            ; 0x3fb72474=1.4308f
  2a2c: v_sqrt_f32_e64 v30, |v30|
  2a34: v_add_nc_u32_e32 v48, v48, v69
  2a38: v_mul_legacy_f32_e32 v69, v33, v24
  2a3c: v_fma_f32 v29, v33, v29, -v73
  2a44: s_waitcnt lgkmcnt(0)
  2a48: v_mul_legacy_f32_e32 v68, s7, v68
  2a4c: v_add_f32_e32 v73, v35, v35
  2a50: v_min_i32_e32 v48, 4, v48
  2a54: v_mul_legacy_f32_e32 v78, v69, v69
  2a58: v_fmac_f32_e32 v71, 2.0, v35
  2a5c: v_med3_f32 v29, v68, v29, v70
  2a64: v_fma_f32 v32, v33, v32, -v73
  2a6c: v_add_f32_e32 v73, v30, v30
  2a70: v_mul_legacy_f32_e32 v67, s7, v67
  2a74: v_fma_f32 v26, v33, v26, -v78
  2a7c: v_cvt_f32_i32_e32 v70, v48
  2a80: v_mul_legacy_f32_e32 v68, 0x3f372474, v68            ; 0x3f372474=0.7154f
  2a88: v_fmac_f32_e32 v72, 2.0, v30
  2a8c: v_med3_f32 v32, v67, v32, v71
  2a94: v_mul_legacy_f32_e32 v71, 0x3f372474, v29            ; 0x3f372474=0.7154f
  2a9c: v_fma_f32 v31, v33, v31, -v73
  2aa4: v_mul_legacy_f32_e32 v66, s7, v66
  2aa8: v_fmac_f32_e32 v68, 0x3e59999a, v67                  ; 0x3e59999a=0.2125f
  2ab0: v_fmac_f32_e32 v34, 0x3ed9999a, v35                  ; 0x3ed9999a=0.425f
  2ab8: v_sqrt_f32_e64 v26, |v26|
  2ac0: v_rcp_iflag_f32_e32 v70, v70
  2ac4: v_med3_f32 v31, v66, v31, v72
  2acc: v_fmac_f32_e32 v71, 0x3e59999a, v32                  ; 0x3e59999a=0.2125f
  2ad4: v_fmac_f32_e32 v34, 0x3e13a92a, v30                  ; 0x3e13a92a=0.1442f
  2adc: v_sqrt_f32_e64 v27, |v27|
  2ae4: v_fmac_f32_e32 v68, 0x3d93a92a, v66                  ; 0x3d93a92a=0.0721f
  2aec: v_add_f32_e32 v67, v28, v28
  2af0: v_fmac_f32_e32 v71, 0x3d93a92a, v31                  ; 0x3d93a92a=0.0721f
  2af8: v_fmac_f32_e32 v75, 2.0, v28
  2afc: v_add_f32_e32 v35, v26, v26
  2b00: v_sub_f32_e32 v30, 1.0, v70
  2b04: v_rcp_f32_e32 v70, v34
  2b08: v_sub_f32_e32 v68, v68, v71
  2b0c: v_fma_f32 v25, v33, v25, -v67
  2b14: v_add_f32_e32 v66, v27, v27
  2b18: v_fmac_f32_e32 v74, 2.0, v27
  2b1c: v_fmac_f32_e32 v69, 2.0, v26
  2b20: v_fma_f32 v24, v33, v24, -v35
  2b28: v_sub_f32_e64 v27, |v68|, v34
  2b30: v_fma_f32 v26, v33, v23, -v66
  2b38: v_cndmask_b32_e64 v23, 1.0, v30, s0
  2b40: v_med3_f32 v25, v63, v25, v75
  2b48: v_med3_f32 v35, v65, v24, v69
  2b50: v_mul_legacy_f32_e64 v34, v70, v27 clamp
  2b58: v_med3_f32 v26, v64, v26, v74
  2b60: v_sub_f32_e32 v28, 0x3e4ccccd, v23                   ; 0x3e4ccccd=0.2f
  2b68: v_sub_f32_e32 v30, v32, v7
  2b6c: v_sub_f32_e32 v29, v29, v6
  2b70: v_sub_f32_e32 v24, v31, v1
  2b74: v_sub_f32_e32 v25, v25, v4
  2b78: v_fmac_f32_e32 v23, v34, v28
  2b7c: v_sub_f32_e32 v26, v26, v5
  2b80: v_sub_f32_e32 v33, v35, v0
  2b84: v_fmac_f32_e32 v4, v25, v23
  2b88: v_fmac_f32_e32 v5, v26, v23
  2b8c: v_fmac_f32_e32 v0, v33, v23
  2b90: v_fmac_f32_e32 v1, v23, v24
  2b94: v_fmac_f32_e32 v6, v23, v29
  2b98: v_fmac_f32_e32 v7, v23, v30
  2b9c: s_and_saveexec_b32 s24, s1
  2ba0: s_cbranch_execz 0x7e                                 ; -> L_2d9c
  2ba4: s_load_dwordx8 s[8:15], s[88:89], 0xe0
  2bac: s_load_dwordx8 s[72:79], s[88:89], 0x80
  2bb4: s_movk_i32 s0, 0x92
  2bb8: s_mov_b32 s1, 0xc00000
  2bc0: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  2bc8: s_mov_b32 s3, 0
  2bcc: s_waitcnt lgkmcnt(0)
  2bd0: image_sample_lz v[24:26], [v50,v51], s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2bdc: image_sample_lz v[27:29], [v50,v51], s[72:79], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2be8: image_sample_lz v[30:32], [v60,v62], s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2bf4: image_sample_lz v[33:35], [v60,v62], s[72:79], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2c00: image_sample_lz v[63:65], [v50,v62], s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2c0c: image_sample_lz v[66:68], [v50,v62], s[72:79], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2c18: image_sample_lz v[69:71], [v59,v62], s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2c24: image_sample_lz v[72:74], [v59,v62], s[72:79], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2c30: image_sample_lz v[75:77], [v50,v58], s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2c3c: image_sample_lz v[58:60], [v50,v58], s[72:79], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2c48: v_add_f32_e32 v50, v61, v55
  2c4c: v_fma_f32 v49, v49, v50, v56
  2c54: v_add_f32_e32 v49, v49, v54
  2c58: v_add_f32_e32 v49, v49, v53
  2c5c: v_rcp_f32_e32 v49, v49
  2c60: s_waitcnt vmcnt(9)
  2c64: v_mul_legacy_f32_e32 v24, v24, v57
  2c68: v_mul_legacy_f32_e32 v25, v25, v57
  2c6c: v_mul_legacy_f32_e32 v26, v26, v57
  2c70: s_waitcnt vmcnt(8)
  2c74: v_mul_legacy_f32_e32 v27, v27, v57
  2c78: v_mul_legacy_f32_e32 v28, v28, v57
  2c7c: v_mul_legacy_f32_e32 v29, v29, v57
  2c80: s_waitcnt vmcnt(7)
  2c84: v_fmac_f32_e32 v24, v30, v56
  2c88: v_fmac_f32_e32 v25, v31, v56
  2c8c: v_fmac_f32_e32 v26, v32, v56
  2c90: s_waitcnt vmcnt(6)
  2c94: v_fmac_f32_e32 v27, v33, v56
  2c98: v_fmac_f32_e32 v28, v34, v56
  2c9c: v_fmac_f32_e32 v29, v35, v56
  2ca0: s_waitcnt vmcnt(5)
  2ca4: v_fmac_f32_e32 v24, v63, v54
  2ca8: v_fmac_f32_e32 v25, v64, v54
  2cac: v_fmac_f32_e32 v26, v65, v54
  2cb0: s_waitcnt vmcnt(4)
  2cb4: v_fmac_f32_e32 v27, v66, v54
  2cb8: v_fmac_f32_e32 v28, v67, v54
  2cbc: v_fmac_f32_e32 v29, v68, v54
  2cc0: s_waitcnt vmcnt(3)
  2cc4: v_fmac_f32_e32 v24, v69, v53
  2cc8: v_fmac_f32_e32 v25, v70, v53
  2ccc: v_fmac_f32_e32 v26, v71, v53
  2cd0: s_waitcnt vmcnt(2)
  2cd4: v_fmac_f32_e32 v27, v72, v53
  2cd8: v_fmac_f32_e32 v28, v73, v53
  2cdc: v_fmac_f32_e32 v29, v74, v53
  2ce0: s_waitcnt vmcnt(1)
  2ce4: v_fmac_f32_e32 v24, v75, v52
  2ce8: v_fmac_f32_e32 v25, v76, v52
  2cec: v_fmac_f32_e32 v26, v77, v52
  2cf0: s_waitcnt vmcnt(0)
  2cf4: v_fmac_f32_e32 v27, v58, v52
  2cf8: v_fmac_f32_e32 v28, v59, v52
  2cfc: v_fmac_f32_e32 v29, v60, v52
  2d00: v_mul_legacy_f32_e32 v24, v24, v49
  2d04: v_mul_legacy_f32_e32 v25, v25, v49
  2d08: v_mul_legacy_f32_e32 v26, v26, v49
  2d0c: v_mul_legacy_f32_e32 v27, v27, v49
  2d10: v_mul_legacy_f32_e32 v28, v28, v49
  2d14: v_max_f32_e32 v24, 0, v24
  2d18: v_max_f32_e32 v25, 0, v25
  2d1c: v_max_f32_e32 v26, 0, v26
  2d20: v_mul_legacy_f32_e32 v29, v29, v49
  2d24: v_max_f32_e32 v27, 0, v27
  2d28: v_max_f32_e32 v28, 0, v28
  2d2c: v_mul_legacy_f32_e32 v24, s7, v24
  2d30: v_mul_legacy_f32_e32 v25, s7, v25
  2d34: v_max_f32_e32 v31, 0, v29
  2d38: v_mul_legacy_f32_e32 v26, s7, v26
  2d3c: v_med3_f32 v28, v28, v41, v38
  2d44: v_med3_f32 v24, v24, v47, v45
  2d4c: v_med3_f32 v25, v25, v46, v42
  2d54: v_med3_f32 v29, v31, v36, v37
  2d5c: v_med3_f32 v26, v26, v43, v39
  2d64: v_med3_f32 v27, v27, v44, v40
  2d6c: v_sub_f32_e32 v28, v28, v13
  2d70: v_sub_f32_e32 v24, v24, v17
  2d74: v_sub_f32_e32 v29, v29, v14
  2d78: v_sub_f32_e32 v25, v25, v16
  2d7c: v_sub_f32_e32 v30, v27, v12
  2d80: v_sub_f32_e32 v26, v26, v15
  2d84: v_fmac_f32_e32 v13, v28, v23
  2d88: v_fmac_f32_e32 v17, v24, v23
  2d8c: v_fmac_f32_e32 v16, v25, v23
  2d90: v_fmac_f32_e32 v12, v30, v23
  2d94: v_fmac_f32_e32 v15, v26, v23
  2d98: v_fmac_f32_e32 v14, v29, v23
L_2d9c:
  2d9c: s_mov_b32 exec_lo, s6
L_2da0:
  2da0: s_mov_b32 exec_lo, s36
  2da4: v_cmp_lt_f32_e64 s0, 0, v5
  2dac: v_cmp_lt_f32_e64 s1, 0, v4
  2db4: v_cmp_lt_f32_e32 vcc_lo, 0, v0
  2db8: v_mov_b32_e32 v31, v7
  2dbc: v_mov_b32_e32 v30, v6
  2dc0: v_mov_b32_e32 v47, v1
  2dc4: v_mov_b32_e32 v23, v4
  2dc8: v_mov_b32_e32 v24, v5
  2dcc: v_mov_b32_e32 v25, v0
  2dd0: s_or_b32 s0, s1, s0
  2dd4: s_or_b32 s0, s0, vcc_lo
  2dd8: s_and_saveexec_b32 s90, s0
  2ddc: s_cbranch_execz 0x530                                ; -> L_42a0
  2de0: s_buffer_load_dword s93, s[44:47], 56
  2de8: v_mov_b32_e32 v25, v0
  2dec: v_mov_b32_e32 v24, v5
  2df0: v_mov_b32_e32 v23, v4
  2df4: v_mov_b32_e32 v47, v1
  2df8: v_mov_b32_e32 v30, v6
  2dfc: v_mov_b32_e32 v31, v7
  2e00: s_mov_b32 s91, exec_lo
  2e04: s_waitcnt lgkmcnt(0)
  2e08: v_cmpx_lt_f32_e32 s93, v9
  2e0c: s_cbranch_execz 0x524                                ; -> L_42a0
  2e10: s_buffer_load_dwordx2 s[44:45], s[60:63], 0x918
  2e18: s_load_dwordx4 s[76:79], s[88:89], 0x340
  2e20: s_load_dwordx4 s[72:75], s[4:5], 0x100
  2e28: s_load_dwordx4 s[68:71], s[4:5], 0x160
  2e30: s_load_dwordx8 s[8:15], s[4:5], 0xb20
  2e38: s_mov_b32 s92, exec_lo
  2e3c: s_waitcnt lgkmcnt(0)
  2e40: v_add_f32_e64 v23, s45, s45
  2e48: v_cmpx_eq_f32_e32 v9, v23
  2e4c: s_cbranch_execz 0x24a                                ; -> L_3778
  2e50: s_load_dwordx8 s[16:23], s[4:5], 0x960
  2e58: v_cvt_i32_f32_e32 v18, v21
  2e5c: v_cvt_i32_f32_e32 v9, v20
  2e60: s_buffer_load_dwordx4 s[0:3], s[76:79], 0xc0
  2e68: s_buffer_load_dwordx2 s[28:29], s[72:75], 0x258
  2e70: s_load_dwordx4 s[80:83], s[4:5], 0x120
  2e78: v_and_b32_e32 v18, 63, v18
  2e7c: v_and_b32_e32 v19, 63, v9
  2e80: v_mov_b32_e32 v9, 0
  2e84: s_load_dwordx4 s[32:35], s[4:5], 0xc60
  2e8c: s_buffer_load_dwordx2 s[6:7], s[60:63], 0x470
  2e94: s_buffer_load_dwordx2 s[84:85], s[60:63], 0x518
  2e9c: s_buffer_load_dwordx8 s[36:43], s[60:63], 0x520
  2ea4: s_load_dwordx8 s[52:59], s[4:5], 0x580
  2eac: s_waitcnt lgkmcnt(0)
  2eb0: image_load v20, [v18,v19,v9], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  2ebc: image_load v18, [v19,v18,v9], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  2ec8: v_sub_f32_e64 v25, s44, s2
  2ed0: v_sub_f32_e64 v26, -s29, s1
  2ed8: v_sub_f32_e64 v21, -s28, s0
  2ee0: s_load_dwordx8 s[24:31], s[4:5], 0x440
  2ee8: s_buffer_load_dword s3, s[80:83], 0x5f0
  2ef0: s_buffer_load_dwordx8 s[16:23], s[60:63], 0x2a0
  2ef8: v_mul_legacy_f32_e32 v22, v26, v26
  2efc: v_mul_legacy_f32_e32 v19, v26, v11
  2f00: s_buffer_load_dwordx8 s[44:51], s[32:35], 0x90
  2f08: s_mov_b32 s34, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2f10: s_mov_b32 s33, 0xc00000
  2f18: v_fmac_f32_e32 v22, v21, v21
  2f1c: v_fmac_f32_e32 v19, v21, v10
  2f20: s_movk_i32 s32, 0x92
  2f24: s_mov_b32 s35, 0
  2f28: v_fmac_f32_e32 v22, v25, v25
  2f2c: v_fmac_f32_e32 v19, v25, v8
  2f30: v_sub_f32_e32 v21, s38, v22
  2f34: v_max_f32_e32 v22, 0, v8
  2f38: s_waitcnt lgkmcnt(0)
  2f3c: s_and_b32 s2, s3, 15
  2f40: s_mov_b32 s3, 0
  2f44: v_fmac_f32_e32 v21, v19, v19
  2f48: v_cvt_f32_ubyte0_e32 v23, s2
  2f4c: v_mul_legacy_f32_e32 v26, s45, v11
  2f50: s_mov_b32 s2, 0xba449ba6                             ; 0xba449ba6=-0.00075f
  2f58: v_sqrt_f32_e32 v21, v21
  2f5c: v_fmac_f32_e32 v26, s44, v10
  2f60: v_fmac_f32_e32 v26, s46, v8
  2f64: v_sub_f32_e32 v25, v21, v19
  2f68: v_sub_f32_e32 v21, 0x3e4ccccc, v22                   ; 0x3e4ccccc=0.2f
  2f70: v_sub_f32_e64 v24, 1.0, |v26|
  2f78: v_cmp_lt_f32_e32 vcc_lo, 0, v26
  2f7c: v_fma_f32 v22, v25, v11, -s1
  2f84: v_fma_f32 v19, v25, v10, -s0
  2f8c: s_mov_b32 s0, 0xbc996e30                             ; 0xbc996e30=-0.0187293f
  2f94: v_mul_legacy_f32_e64 v21, 0x40a00001, v21 clamp      ; 0x40a00001=5f
  2fa0: s_mov_b32 s1, 0xc00000
  2fa8: v_fma_f32 v27, s85, v22, s37
  2fb0: v_fma_f32 v25, s85, v19, s36
  2fb8: v_mul_legacy_f32_e32 v30, 4.0, v21
  2fbc: s_waitcnt vmcnt(1)
  2fc0: v_fmac_f32_e32 v20, 0x3f1e377a, v23                  ; 0x3f1e377a=0.618034f
  2fc8: s_waitcnt vmcnt(0)
  2fcc: v_fmac_f32_e32 v18, 0x3f1e377a, v23                  ; 0x3f1e377a=0.618034f
  2fd4: v_fma_f32 v23, |v26|, s0, 0x3d981627                 ; 0x3d981627=0.074261f
  2fe0: s_mov_b32 s0, 0
  2fe4: v_fract_f32_e32 v20, v20
  2fe8: v_fract_f32_e32 v18, v18
  2fec: v_fma_f32 v21, |v26|, v23, 0xbe593484                ; 0xbe593484=-0.2121144f
  2ff8: v_fma_f32 v20, 0x3ac49ba6, v20, s2                   ; 0x3ac49ba6=0.0015f
  3004: v_fma_f32 v33, 0x3ac49ba6, v18, s2                   ; 0x3ac49ba6=0.0015f
  3010: v_sqrt_f32_e32 v18, v24
  3014: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  301c: v_add_f32_e32 v28, s36, v20
  3020: v_add_f32_e32 v29, s37, v33
  3024: v_fmac_f32_e32 v33, 2.0, v27
  3028: v_fmac_f32_e32 v20, 2.0, v25
  302c: v_mul_legacy_f32_e32 v27, s49, v11
  3030: v_fmac_f32_e32 v28, s84, v19
  3034: v_fmac_f32_e32 v29, s84, v22
  3038: v_fma_f32 v19, |v26|, v21, 0x3fc90da4                ; 0x3fc90da4=1.570729f
  3044: image_sample_l v[21:22], [v20,v33,v30], s[52:59], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  3050: v_fmac_f32_e32 v27, s48, v10
  3054: image_sample_l v24, v[28:30], s[52:59], s[0:3] dmask:0x4 dim:SQ_RSRC_IMG_2D
  305c: v_fma_f32 v25, -v18, v19, 0x40490fdb                 ; 0x40490fdb=3.141593f
  3068: v_mul_f32_e32 v23, v18, v19
  306c: v_cmp_nge_f32_e64 s0, |v26|, 0
  3074: v_mov_b32_e32 v18, 0x3ee00000                        ; 0x3ee00000=0.4375f
  307c: v_mov_b32_e32 v29, v9
  3080: v_mov_b32_e32 v30, v9
  3084: v_cmp_gt_f32_e64 s1, s16, 0
  308c: v_cndmask_b32_e64 v19, v23, v25, s0
  3094: v_cndmask_b32_e32 v18, 0x3f100000, v18, vcc_lo       ; 0x3f100000=0.5625f
  309c: v_cmp_nge_f32_e64 s0, 0x80000000, v26                ; 0x80000000=-0f
  30a8: v_fmac_f32_e32 v27, s50, v8
  30ac: v_mul_legacy_f32_e64 v19, 0x403758b4, v19 clamp      ; 0x403758b4=2.864789f
  30b8: v_cndmask_b32_e64 v11, v23, v25, s0
  30c0: v_cmp_le_f32_e64 s0, s16, 0
  30c8: image_sample_lz v[18:20], v[18:19], s[24:31], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D
  30d0: v_add_f32_e32 v11, 0xbf060a92, v11                   ; 0xbf060a92=-0.5235988f
  30d8: s_and_b32 s0, exec_lo, s0
  30dc: v_mul_legacy_f32_e64 v11, 0x3ff47645, v11 clamp      ; 0x3ff47645=1.909859f
  30e8: s_waitcnt vmcnt(1)
  30ec: v_mul_legacy_f32_e32 v21, v21, v24
  30f0: v_sub_f32_e32 v24, 1.0, v24
  30f4: v_mul_legacy_f32_e32 v21, s40, v21
  30f8: v_mul_legacy_f32_e32 v22, v22, v24
  30fc: v_mov_b32_e32 v24, s7
  3100: v_fmac_f32_e64 v21, v22, s41 clamp
  3108: v_cndmask_b32_e64 v10, v24, s6, vcc_lo
  3110: s_mov_b32 vcc_lo, s0
  3114: v_mul_legacy_f32_e32 v31, v21, v21
  3118: s_cbranch_vccnz 10                                   ; -> L_3144
  311c: v_mul_legacy_f32_e64 v9, 0x3ea00000, s17             ; 0x3ea00000=0.3125f
  3128: image_sample_lz v[21:23], [v9,v11], s[24:31], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3134: s_waitcnt vmcnt(0)
  3138: v_mul_legacy_f32_e32 v29, s16, v21
  313c: v_mul_legacy_f32_e32 v30, s16, v22
  3140: v_mul_legacy_f32_e32 v9, s16, v23
L_3144:
  3144: v_cmp_le_f32_e64 s0, s18, 0
  314c: v_cmp_gt_f32_e64 s2, s18, 0
  3154: s_and_b32 vcc_lo, exec_lo, s0
  3158: s_cbranch_vccnz 7                                    ; -> L_3178
  315c: s_waitcnt vmcnt(0)
  3160: v_mul_legacy_f32_e32 v35, s18, v18
  3164: v_mul_legacy_f32_e32 v39, s18, v19
  3168: v_mul_legacy_f32_e32 v23, s18, v20
  316c: v_fmac_f32_e32 v29, v35, v10
  3170: v_fmac_f32_e32 v30, v39, v10
  3174: v_fmac_f32_e32 v9, v23, v10
L_3178:
  3178: s_mov_b32 s0, 0xbc996e30                             ; 0xbc996e30=-0.0187293f
  3180: v_sub_f32_e64 v21, 1.0, |v27|
  3188: v_fma_f32 v22, |v27|, s0, 0x3d981627                 ; 0x3d981627=0.074261f
  3194: v_cmp_nge_f32_e64 s0, |v27|, 0
  319c: v_cmp_lt_f32_e32 vcc_lo, 0, v27
  31a0: s_movk_i32 s32, 0x92
  31a4: v_sqrt_f32_e32 v21, v21
  31a8: v_fma_f32 v22, |v27|, v22, 0xbe593484                ; 0xbe593484=-0.2121144f
  31b4: s_mov_b32 s33, 0xc00000
  31bc: s_mov_b32 s34, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  31c4: s_mov_b32 s35, 0
  31c8: v_mov_b32_e32 v33, 0
  31cc: v_fma_f32 v22, |v27|, v22, 0x3fc90da4                ; 0x3fc90da4=1.570729f
  31d8: v_cndmask_b32_e64 v24, v24, s6, vcc_lo
  31e0: v_mov_b32_e32 v34, v33
  31e4: v_mul_f32_e32 v25, v21, v22
  31e8: v_fma_f32 v28, -v21, v22, 0x40490fdb                 ; 0x40490fdb=3.141593f
  31f4: v_mov_b32_e32 v21, 0x3ee00000                        ; 0x3ee00000=0.4375f
  31fc: v_mov_b32_e32 v35, v33
  3200: v_cndmask_b32_e64 v22, v25, v28, s0
  3208: v_cndmask_b32_e32 v21, 0x3f100000, v21, vcc_lo       ; 0x3f100000=0.5625f
  3210: v_cmp_nge_f32_e64 s0, 0x80000000, v27                ; 0x80000000=-0f
  321c: s_andn2_b32 vcc_lo, exec_lo, s1
  3220: v_mul_legacy_f32_e64 v22, 0x403758b4, v22 clamp      ; 0x403758b4=2.864789f
  322c: v_cndmask_b32_e64 v25, v25, v28, s0
  3234: image_sample_lz v[21:23], v[21:22], s[24:31], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D
  323c: v_add_f32_e32 v25, 0xbf060a92, v25                   ; 0xbf060a92=-0.5235988f
  3244: v_mul_legacy_f32_e64 v25, 0x3ff47645, v25 clamp      ; 0x3ff47645=1.909859f
  3250: s_cbranch_vccnz 10                                   ; -> L_327c
  3254: v_mul_legacy_f32_e64 v28, 0x3ea00000, s17            ; 0x3ea00000=0.3125f
  3260: image_sample_lz v[35:37], [v28,v25], s[24:31], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D
  326c: s_waitcnt vmcnt(0)
  3270: v_mul_legacy_f32_e32 v35, s16, v35
  3274: v_mul_legacy_f32_e32 v34, s16, v36
  3278: v_mul_legacy_f32_e32 v33, s16, v37
L_327c:
  327c: s_andn2_b32 vcc_lo, exec_lo, s2
  3280: s_cbranch_vccnz 7                                    ; -> L_32a0
  3284: s_waitcnt vmcnt(0)
  3288: v_mul_legacy_f32_e32 v38, s18, v21
  328c: v_mul_legacy_f32_e32 v39, s18, v22
  3290: v_mul_legacy_f32_e32 v43, s18, v23
  3294: v_fmac_f32_e32 v35, v38, v24
  3298: v_fmac_f32_e32 v34, v39, v24
  329c: v_fmac_f32_e32 v33, v43, v24
L_32a0:
  32a0: s_buffer_load_dword s94, s[60:63], 0x23c
  32a8: s_buffer_load_dwordx8 s[32:39], s[60:63], 0x360
  32b0: s_buffer_load_dwordx4 s[48:51], s[60:63], 0x450
  32b8: s_buffer_load_dword s0, s[60:63], 0x54c
  32c0: v_mul_legacy_f32_e64 v28, 0x3f2aaaab, s42            ; 0x3f2aaaab=0.6666667f
  32cc: v_fma_f32 v32, s42, s42, 1.0
  32d4: v_mul_legacy_f32_e32 v39, -2.0, v26
  32d8: v_add_f32_e32 v37, v27, v27
  32dc: v_mul_legacy_f32_e32 v43, 0x3faaaaab, v26            ; 0x3faaaaab=1.333333f
  32e4: v_fma_f32 v38, v28, v28, 1.0
  32ec: v_mul_legacy_f32_e32 v27, 0x3faaaaab, v27            ; 0x3faaaaab=1.333333f
  32f4: v_fma_f32 v36, s42, v39, v32
  32fc: s_buffer_load_dword s1, s[60:63], 0x87c
  3304: s_movk_i32 s16, 0x92
  3308: v_fma_f32 v26, s42, -v43, v38
  3310: v_fmac_f32_e64 v38, -v27, s42
  3318: v_log_f32_e32 v27, v36
  331c: s_mov_b32 s17, 0xc00000
  3324: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  332c: s_mov_b32 s19, 0
  3330: v_fmac_f32_e64 v32, -v37, s42
  3338: v_log_f32_e32 v40, v38
  333c: v_fma_f32 v39, -s42, s42, 1.0
  3344: s_waitcnt lgkmcnt(0)
  3348: v_mul_legacy_f32_e64 v36, 0x3903126f, s0             ; 0x3903126f=0.000125f
  3354: s_buffer_load_dwordx8 s[40:47], s[60:63], 0x3c0
  335c: v_fma_f32 v43, -v28, v28, 1.0
  3364: v_log_f32_e32 v26, v26
  3368: v_mul_legacy_f32_e32 v27, 0x3fc00000, v27            ; 0x3fc00000=1.5f
  3370: s_buffer_load_dwordx4 s[84:87], s[68:71], 72
  3378: s_buffer_load_dwordx4 s[52:55], s[80:83], 0x4d8
  3380: s_buffer_load_dwordx2 s[2:3], s[80:83], 0x4e4
  3388: v_log_f32_e32 v36, v36
  338c: v_mul_legacy_f32_e32 v40, 0x3fc00000, v40            ; 0x3fc00000=1.5f
  3394: s_buffer_load_dwordx4 s[56:59], s[80:83], 0x4f0
  339c: v_mul_legacy_f32_e32 v44, s32, v31
  33a0: v_mul_legacy_f32_e32 v46, s33, v31
  33a4: v_log_f32_e32 v32, v32
  33a8: v_mul_legacy_f32_e32 v26, 0x3fc00000, v26            ; 0x3fc00000=1.5f
  33b0: v_mul_legacy_f32_e32 v47, s34, v31
  33b4: v_cmp_le_f32_e64 vcc_lo, s20, 0
  33bc: v_cmp_gt_f32_e64 s0, s20, 0
  33c4: v_mul_legacy_f32_e32 v36, 0x3e800000, v36            ; 0x3e800000=0.25f
  33cc: v_exp_f32_e32 v41, v27
  33d0: s_waitcnt lgkmcnt(0)
  33d4: v_mul_legacy_f32_e32 v49, s40, v31
  33d8: v_mul_legacy_f32_e32 v51, s42, v31
  33dc: v_mul_legacy_f32_e32 v32, 0x3fc00000, v32            ; 0x3fc00000=1.5f
  33e4: v_exp_f32_e32 v36, v36
  33e8: v_mul_legacy_f32_e32 v50, s41, v31
  33ec: v_mul_legacy_f32_e64 v27, s85, s94
  33f4: v_mul_legacy_f32_e64 v28, s86, s94
  33fc: s_and_b32 vcc_lo, exec_lo, vcc_lo
  3400: v_exp_f32_e32 v42, v26
  3404: v_mul_legacy_f32_e64 v26, s84, s94
  340c: image_sample_lz v[36:38], v36, s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_1D
  3414: v_exp_f32_e32 v40, v40
  3418: v_exp_f32_e32 v32, v32
  341c: v_rcp_f32_e32 v41, v41
  3420: v_rcp_f32_e32 v42, v42
  3424: v_rcp_f32_e32 v40, v40
  3428: v_rcp_f32_e32 v45, v32
  342c: v_mul_legacy_f32_e32 v32, v39, v41
  3430: v_mul_legacy_f32_e32 v41, v43, v42
  3434: v_mul_legacy_f32_e32 v42, 0xbfb8aa3b, v49            ; 0xbfb8aa3b=-1.442695f
  343c: v_max_f32_e32 v49, 0x358637bd, v49                   ; 0x358637bd=1e-06f
  3444: v_mul_legacy_f32_e32 v40, v43, v40
  3448: v_mul_legacy_f32_e32 v43, 0xbfb8aa3b, v50            ; 0xbfb8aa3b=-1.442695f
  3450: v_fma_f32 v41, v41, v31, v32
  3458: v_rcp_f32_e32 v49, v49
  345c: v_mul_legacy_f32_e32 v39, v39, v45
  3460: v_mul_legacy_f32_e32 v45, 0xbfb8aa3b, v51            ; 0xbfb8aa3b=-1.442695f
  3468: v_exp_f32_e32 v43, v43
  346c: v_fmac_f32_e32 v39, v40, v31
  3470: v_mul_legacy_f32_e32 v40, 0x3da2f983, v41            ; 0x3da2f983=0.07957747f
  3478: v_max_f32_e32 v41, 0x358637bd, v51                   ; 0x358637bd=1e-06f
  3480: v_max_f32_e32 v31, 0x358637bd, v50                   ; 0x358637bd=1e-06f
  3488: v_exp_f32_e32 v50, v42
  348c: v_mul_legacy_f32_e32 v39, 0x3da2f983, v39            ; 0x3da2f983=0.07957747f
  3494: v_max_f32_e32 v40, s1, v40
  3498: v_exp_f32_e32 v45, v45
  349c: v_max_f32_e32 v39, s1, v39
  34a0: v_add_f32_e32 v29, v40, v29
  34a4: v_add_f32_e32 v30, v40, v30
  34a8: v_add_f32_e32 v9, v40, v9
  34ac: v_rcp_f32_e32 v31, v31
  34b0: v_add_f32_e32 v42, v39, v35
  34b4: v_add_f32_e32 v34, v39, v34
  34b8: v_add_f32_e32 v33, v39, v33
  34bc: s_waitcnt vmcnt(0)
  34c0: v_mul_legacy_f32_e32 v40, s48, v36
  34c4: v_mul_legacy_f32_e32 v51, s49, v37
  34c8: v_mul_legacy_f32_e32 v52, s50, v38
  34cc: v_mul_legacy_f32_e32 v35, s52, v40
  34d0: v_mul_legacy_f32_e32 v36, s53, v51
  34d4: v_mul_legacy_f32_e32 v37, s54, v52
  34d8: v_mul_legacy_f32_e32 v38, s56, v40
  34dc: v_mul_legacy_f32_e32 v39, s57, v51
  34e0: v_mul_legacy_f32_e32 v40, s58, v52
  34e4: v_mul_legacy_f32_e32 v29, v35, v29
  34e8: v_mul_legacy_f32_e32 v30, v36, v30
  34ec: v_mul_legacy_f32_e32 v9, v37, v9
  34f0: v_mul_legacy_f32_e32 v42, v38, v42
  34f4: v_mul_legacy_f32_e32 v34, v39, v34
  34f8: v_fma_f32 v29, s2, v29, v26
  3500: v_fma_f32 v30, s2, v30, v27
  3508: v_mul_legacy_f32_e32 v33, v40, v33
  350c: v_fma_f32 v9, s2, v9, v28
  3514: v_rcp_f32_e32 v51, v41
  3518: v_fmac_f32_e32 v29, s3, v42
  351c: v_fmac_f32_e32 v30, s3, v34
  3520: v_sub_f32_e32 v52, 1.0, v50
  3524: v_fmac_f32_e32 v9, s3, v33
  3528: v_sub_f32_e32 v33, 1.0, v43
  352c: v_sub_f32_e32 v34, 1.0, v45
  3530: v_mul_legacy_f32_e32 v30, v46, v30
  3534: v_mul_legacy_f32_e32 v29, v44, v29
  3538: v_mul_legacy_f32_e32 v9, v47, v9
  353c: v_mov_b32_e32 v41, 0
  3540: v_mul_legacy_f32_e32 v30, v30, v33
  3544: v_mul_legacy_f32_e32 v47, v29, v52
  3548: v_mul_legacy_f32_e32 v33, v9, v34
  354c: v_mov_b32_e32 v42, v41
  3550: v_mul_legacy_f32_e32 v9, v50, v4
  3554: v_mul_legacy_f32_e32 v34, v43, v5
  3558: v_mul_legacy_f32_e32 v29, v47, v49
  355c: v_mul_legacy_f32_e32 v47, v30, v31
  3560: v_mul_legacy_f32_e32 v46, v33, v51
  3564: v_mul_legacy_f32_e32 v33, v45, v0
  3568: v_fma_f32 v31, v29, v4, v7
  3570: v_fma_f32 v30, v47, v5, v6
  3578: v_fma_f32 v47, v46, v0, v1
  3580: v_mov_b32_e32 v29, v41
  3584: s_cbranch_vccnz 10                                   ; -> L_35b0
  3588: v_mul_legacy_f32_e64 v41, 0x3ea00000, s21            ; 0x3ea00000=0.3125f
  3594: image_sample_lz v[43:45], [v41,v11], s[24:31], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  35a0: s_waitcnt vmcnt(0)
  35a4: v_mul_legacy_f32_e32 v29, s20, v43
  35a8: v_mul_legacy_f32_e32 v42, s20, v44
  35ac: v_mul_legacy_f32_e32 v41, s20, v45
L_35b0:
  35b0: v_cmp_le_f32_e64 vcc_lo, s22, 0
  35b8: v_cmp_gt_f32_e64 s1, s22, 0
  35c0: s_and_b32 vcc_lo, exec_lo, vcc_lo
  35c4: s_cbranch_vccnz 6                                    ; -> L_35e0
  35c8: v_mul_legacy_f32_e32 v43, s22, v19
  35cc: v_mul_legacy_f32_e32 v11, s22, v18
  35d0: v_mul_legacy_f32_e32 v19, s22, v20
  35d4: v_fmac_f32_e32 v42, v43, v10
  35d8: v_fmac_f32_e32 v29, v11, v10
  35dc: v_fmac_f32_e32 v41, v19, v10
L_35e0:
  35e0: v_mov_b32_e32 v10, 0
  35e4: s_andn2_b32 vcc_lo, exec_lo, s0
  35e8: v_mov_b32_e32 v11, v10
  35ec: v_mov_b32_e32 v18, v10
  35f0: s_cbranch_vccnz 16                                   ; -> L_3634
  35f4: v_mul_legacy_f32_e64 v10, 0x3ea00000, s21            ; 0x3ea00000=0.3125f
  3600: s_movk_i32 s16, 0x92
  3604: s_mov_b32 s17, 0xc00000
  360c: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3614: s_mov_b32 s19, 0
  3618: image_sample_lz v[18:20], [v10,v25], s[24:31], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3624: s_waitcnt vmcnt(0)
  3628: v_mul_legacy_f32_e32 v18, s20, v18
  362c: v_mul_legacy_f32_e32 v11, s20, v19
  3630: v_mul_legacy_f32_e32 v10, s20, v20
L_3634:
  3634: s_andn2_b32 vcc_lo, exec_lo, s1
  3638: s_cbranch_vccnz 6                                    ; -> L_3654
  363c: v_mul_legacy_f32_e32 v19, s22, v21
  3640: v_mul_legacy_f32_e32 v22, s22, v22
  3644: v_mul_legacy_f32_e32 v21, s22, v23
  3648: v_fmac_f32_e32 v18, v19, v24
  364c: v_fmac_f32_e32 v11, v22, v24
  3650: v_fmac_f32_e32 v10, v21, v24
L_3654:
  3654: v_max_f32_e32 v8, 0, v8
  3658: s_buffer_load_dwordx2 s[0:1], s[60:63], 0x4d8
  3660: v_mul_legacy_f32_e32 v19, 0x3da2f983, v32            ; 0x3da2f983=0.07957747f
  3668: v_sub_f32_e32 v8, 1.0, v8
  366c: v_max_f32_e32 v24, 0x3dcccccd, v19                   ; 0x3dcccccd=0.1f
  3674: v_log_f32_e32 v8, v8
  3678: v_add_f32_e32 v20, v24, v29
  367c: v_add_f32_e32 v21, v24, v42
  3680: v_add_f32_e32 v22, v24, v41
  3684: v_add_f32_e32 v23, v24, v18
  3688: v_add_f32_e32 v10, v24, v10
  368c: v_mul_legacy_f32_e32 v19, v35, v20
  3690: v_mul_legacy_f32_e32 v20, v36, v21
  3694: v_add_f32_e32 v42, v24, v11
  3698: v_mul_legacy_f32_e32 v21, v37, v22
  369c: s_waitcnt lgkmcnt(0)
  36a0: v_mul_legacy_f32_e32 v8, s1, v8
  36a4: v_mul_legacy_f32_e32 v23, v38, v23
  36a8: v_fmac_f32_e32 v26, s2, v19
  36ac: v_mul_legacy_f32_e32 v18, v39, v42
  36b0: v_fmac_f32_e32 v27, s2, v20
  36b4: v_exp_f32_e32 v8, v8
  36b8: v_fmac_f32_e32 v28, s2, v21
  36bc: v_mul_legacy_f32_e32 v10, v40, v10
  36c0: v_fmac_f32_e32 v26, s3, v23
  36c4: v_fmac_f32_e32 v27, s3, v18
  36c8: v_fmac_f32_e32 v28, s3, v10
  36cc: v_mul_legacy_f32_e32 v21, s0, v8
  36d0: v_mul_legacy_f32_e32 v11, s45, v21
  36d4: v_mul_legacy_f32_e32 v18, s46, v21
  36d8: v_mul_legacy_f32_e32 v10, s44, v21
  36dc: v_mul_legacy_f32_e32 v20, v21, v27
  36e0: v_mul_legacy_f32_e32 v8, v21, v28
  36e4: v_mul_legacy_f32_e32 v19, v21, v26
  36e8: v_mul_legacy_f32_e32 v22, 0xbfb8aa3b, v11            ; 0xbfb8aa3b=-1.442695f
  36f0: v_mul_legacy_f32_e32 v21, 0xbfb8aa3b, v10            ; 0xbfb8aa3b=-1.442695f
  36f8: v_mul_legacy_f32_e32 v23, 0xbfb8aa3b, v18            ; 0xbfb8aa3b=-1.442695f
  3700: v_max_f32_e32 v10, 0x358637bd, v10                   ; 0x358637bd=1e-06f
  3708: v_max_f32_e32 v11, 0x358637bd, v11                   ; 0x358637bd=1e-06f
  3710: v_exp_f32_e32 v39, v22
  3714: v_max_f32_e32 v18, 0x358637bd, v18                   ; 0x358637bd=1e-06f
  371c: v_mul_legacy_f32_e32 v38, s36, v19
  3720: v_mul_legacy_f32_e32 v27, s37, v20
  3724: v_mul_legacy_f32_e32 v8, s38, v8
  3728: v_exp_f32_e32 v43, v23
  372c: v_exp_f32_e32 v35, v21
  3730: v_sub_f32_e32 v24, 1.0, v39
  3734: v_sub_f32_e32 v26, 1.0, v43
  3738: v_rcp_f32_e32 v10, v10
  373c: v_mul_legacy_f32_e32 v20, v27, v24
  3740: v_mul_legacy_f32_e32 v24, v39, v34
  3744: v_mul_legacy_f32_e32 v25, v43, v33
  3748: v_sub_f32_e32 v23, 1.0, v35
  374c: v_rcp_f32_e32 v11, v11
  3750: v_mul_legacy_f32_e32 v8, v8, v26
  3754: v_mul_legacy_f32_e32 v19, v38, v23
  3758: v_rcp_f32_e32 v18, v18
  375c: v_mul_legacy_f32_e32 v23, v35, v9
  3760: v_mul_legacy_f32_e32 v10, v19, v10
  3764: v_mul_legacy_f32_e32 v11, v20, v11
  3768: v_fmac_f32_e32 v31, v10, v9
  376c: v_mul_legacy_f32_e32 v8, v8, v18
  3770: v_fmac_f32_e32 v30, v11, v34
  3774: v_fmac_f32_e32 v47, v8, v33
L_3778:
  3778: s_andn2_b32 exec_lo, s92, exec_lo
  377c: s_cbranch_execz 0x2c8                                ; -> L_42a0
  3780: s_load_dwordx4 s[0:3], s[88:89], 0x320
  3788: s_buffer_load_dwordx4 s[24:27], s[76:79], 0xc0
  3790: v_mul_legacy_f32_e32 v24, v19, v9
  3794: v_mul_legacy_f32_e32 v26, v18, v9
  3798: v_rcp_f32_e32 v20, s93
  379c: v_mul_legacy_f32_e32 v42, v22, v9
  37a0: s_buffer_load_dwordx2 s[6:7], s[72:75], 0x244
  37a8: v_mov_b32_e32 v28, 0
  37ac: v_fma_f32 v43, -0.5, s93, v9
  37b4: v_med3_f32 v22, -v8, 0x38d1b717, 1.0                 ; 0x38d1b717=0.0001f
  37c0: v_mov_b32_e32 v23, 1.0
  37c4: v_mov_b32_e32 v29, v28
  37c8: v_mov_b32_e32 v30, v28
  37cc: v_add_f32_e32 v32, v20, v20
  37d0: v_and_b32_e32 v25, 0x7fffffff, v20
  37d8: v_cmp_class_f32_e64 vcc_lo, v20, 0x204
  37e4: v_and_b32_e32 v34, 0x7fffffff, v32
  37ec: s_waitcnt lgkmcnt(0)
  37f0: s_buffer_load_dwordx8 s[16:23], s[0:3], 0x210
  37f8: s_buffer_load_dwordx4 s[0:3], s[0:3], 0x230
  3800: v_cndmask_b32_e32 v27, v20, v25, vcc_lo
  3804: v_cmp_class_f32_e64 vcc_lo, v32, 0x204
  3810: v_fma_f32 v20, v19, v9, -s24
  3818: v_mul_legacy_f32_e64 v19, v27, v9 clamp
  3820: s_waitcnt lgkmcnt(0)
  3824: v_mul_legacy_f32_e32 v21, s16, v24
  3828: v_mul_legacy_f32_e32 v31, s20, v24
  382c: v_mul_legacy_f32_e32 v35, s0, v24
  3830: v_fmac_f32_e32 v21, s17, v26
  3834: v_fmac_f32_e32 v31, s21, v26
  3838: v_fmac_f32_e32 v35, s1, v26
  383c: v_fmac_f32_e32 v21, s18, v42
  3840: v_fmac_f32_e32 v31, s22, v42
  3844: v_fmac_f32_e32 v35, s2, v42
  3848: v_add_f32_e32 v38, s19, v21
  384c: v_add_f32_e32 v39, s23, v31
  3850: v_fma_f32 v21, v18, v9, -s25
  3858: v_cndmask_b32_e32 v18, v32, v34, vcc_lo
  385c: v_add_f32_e32 v27, s3, v35
  3860: v_fma_f32 v36, v38, 2.0, -1.0
  3868: v_fma_f32 v37, v39, 2.0, -1.0
  3870: v_mul_legacy_f32_e64 v18, v18, v43 clamp
  3878: s_mov_b32 null, 0
  387c: v_cmp_gt_f32_e64 s0, |v36|, 1.0
  3884: v_cmp_gt_f32_e64 s1, |v37|, 1.0
  388c: v_and_b32_e32 v33, 0x7fffffff, v36
  3894: v_and_b32_e32 v34, 0x7fffffff, v37
  389c: s_or_b32 s0, s0, s1
  38a0: s_xor_b32 s0, s0, -1
  38a4: s_and_saveexec_b32 s24, s0
  38a8: s_cbranch_execz 18                                   ; -> L_38f4
  38ac: s_load_dwordx8 s[16:23], s[4:5], 0x800
  38b4: v_mov_b32_e32 v40, 1.0
  38b8: s_movk_i32 s40, 0x92
  38bc: s_mov_b32 s41, 0xc00000
  38c4: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  38cc: s_mov_b32 s43, 0
  38d0: v_max_f32_e32 v23, v33, v34
  38d4: v_add_f32_e32 v23, 0xbf666666, v23                   ; 0xbf666666=-0.9f
  38dc: v_mul_legacy_f32_e64 v23, 0x41200000, v23 clamp      ; 0x41200000=10f
  38e8: s_waitcnt lgkmcnt(0)
  38ec: image_sample_l v[28:30], v[38:40], s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_38f4:
  38f4: s_mov_b32 exec_lo, s24
  38f8: s_waitcnt vmcnt(0)
  38fc: v_fma_f32 v25, v29, v27, -v28
  3904: s_buffer_load_dword s40, s[60:63], 0x92c
  390c: v_max_f32_e32 v25, 0, v25
  3910: v_min_f32_e32 v25, v30, v25
  3914: v_mul_legacy_f32_e32 v25, 0xbfb8aa3b, v25            ; 0xbfb8aa3b=-1.442695f
  391c: v_exp_f32_e32 v25, v25
  3920: v_add_f32_e64 v25, v25, s7 clamp
  3928: v_sub_f32_e32 v28, s6, v25
  392c: s_mov_b32 s6, exec_lo
  3930: v_fmac_f32_e32 v25, v28, v23
  3934: s_waitcnt lgkmcnt(0)
  3938: v_mov_b32_e32 v23, s40
  393c: v_cmpx_lt_f32_e32 0, v25
  3940: s_cbranch_execz 0x148                                ; -> L_3e64
  3944: s_load_dwordx4 s[28:31], s[88:89], null
  394c: s_buffer_load_dwordx4 s[0:3], s[72:75], 0x108
  3954: s_buffer_load_dwordx4 s[36:39], s[72:75], 0x7cc
  395c: s_load_dwordx8 s[16:23], s[4:5], 0x480
  3964: v_subrev_f32_e32 v27, s26, v42
  3968: v_mov_b32_e32 v28, 0
  396c: v_mul_legacy_f32_e64 v29, s40, s40
  3974: s_movk_i32 s56, 0x92
  3978: s_mov_b32 s57, 0xc00000
  3980: v_mul_legacy_f32_e32 v30, 0x3903126f, v27            ; 0x3903126f=0.000125f
  3988: s_mov_b32 s58, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3990: s_mov_b32 s59, 0
  3994: v_mov_b32_e32 v32, 2.0
  3998: v_mov_b32_e32 v36, 1.0
  399c: v_log_f32_e32 v56, v30
  39a0: v_mov_b32_e32 v40, 4.0
  39a4: v_mov_b32_e32 v44, 0x40400000                        ; 0x40400000=3f
  39ac: v_mov_b32_e32 v49, 0x40a00000                        ; 0x40a00000=5f
  39b4: v_mov_b32_e32 v53, 0x40c00000                        ; 0x40c00000=6f
  39bc: s_buffer_load_dword s7, s[64:67], 8
  39c4: s_buffer_load_dwordx4 s[24:27], s[72:75], 0xec
  39cc: v_max_f32_e32 v60, 0x3a83126f, v25                   ; 0x3a83126f=0.001f
  39d4: s_waitcnt lgkmcnt(0)
  39d8: v_fma_f32 v54, s38, v24, s36
  39e0: v_fma_f32 v26, s38, v26, s37
  39e8: v_max_f32_e32 v24, 0x3a83126f, v29                   ; 0x3a83126f=0.001f
  39f0: v_mul_legacy_f32_e32 v27, v22, v22
  39f4: v_rcp_f32_e32 v60, v60
  39f8: image_sample_lz v[28:31], [v54,v26,v28], s[16:23], s[56:59] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  3a04: image_sample_lz v[32:35], [v54,v26,v32], s[16:23], s[56:59] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  3a10: image_sample_lz v[36:39], [v54,v26,v36], s[16:23], s[56:59] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  3a1c: image_sample_lz v[40:43], [v54,v26,v40], s[16:23], s[56:59] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  3a28: image_sample_lz v[44:47], [v54,v26,v44], s[16:23], s[56:59] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  3a34: image_sample_lz v[49:52], [v54,v26,v49], s[16:23], s[56:59] dmask:0xf dim:SQ_RSRC_IMG_2D_ARRAY
  3a40: image_sample_lz v[53:55], [v54,v26,v53], s[16:23], s[56:59] dmask:0x7 dim:SQ_RSRC_IMG_2D_ARRAY
  3a4c: v_mul_legacy_f32_e32 v26, 0x3e800000, v56            ; 0x3e800000=0.25f
  3a54: s_mov_b32 s17, 0x3f3e3d6f                            ; 0x3f3e3d6f=0.7431249f
  3a5c: v_fma_f32 v59, -v24, v24, 1.0
  3a64: v_exp_f32_e32 v26, v26
  3a68: v_mul_legacy_f32_e64 v63, 0x3f82fc67, s26            ; 0x3f82fc67=1.023328f
  3a74: v_mul_legacy_f32_e64 v62, 0x3f82fc67, s25            ; 0x3f82fc67=1.023328f
  3a80: v_mul_legacy_f32_e64 v64, 0x3f82fc67, s24            ; 0x3f82fc67=1.023328f
  3a8c: v_mul_legacy_f32_e64 v66, 0x3f5bab79, s25            ; 0x3f5bab79=0.8580852f
  3a98: v_mul_legacy_f32_e64 v65, 0x3f5bab79, s24            ; 0x3f5bab79=0.8580852f
  3aa4: v_mul_legacy_f32_e64 v61, s25, s25
  3aac: v_mul_legacy_f32_e64 v67, s26, s26
  3ab4: image_sample_lz v[56:58], v26, s[8:15], s[56:59] dmask:0x7 dim:SQ_RSRC_IMG_1D
  3abc: s_buffer_load_dword s16, s[68:71], 84
  3ac4: v_nop
  3ac8: s_buffer_load_dwordx4 s[8:11], s[28:31], 0x110
  3ad0: s_buffer_load_dwordx4 s[12:15], s[28:31], 0x12c
  3ad8: v_mul_legacy_f32_e32 v26, v24, v24
  3adc: v_fmac_f32_e32 v26, v27, v59
  3ae0: v_sub_f32_e32 v59, 1.0, v25
  3ae4: v_sqrt_f32_e32 v26, v26
  3ae8: v_mul_legacy_f32_e32 v59, s3, v59
  3aec: s_waitcnt vmcnt(7)
  3af0: v_mul_legacy_f32_e32 v28, 0x3f62dfcf, v28            ; 0x3f62dfcf=0.8862275f
  3af8: v_mul_legacy_f32_e32 v29, 0x3f62dfcf, v29            ; 0x3f62dfcf=0.8862275f
  3b00: v_mul_legacy_f32_e32 v30, 0x3f62dfcf, v30            ; 0x3f62dfcf=0.8862275f
  3b08: s_waitcnt vmcnt(6)
  3b0c: v_fmac_f32_e32 v28, v63, v32
  3b10: v_fmac_f32_e32 v29, v63, v33
  3b14: v_fmac_f32_e32 v30, v63, v34
  3b18: v_mul_legacy_f32_e32 v34, s26, v65
  3b1c: v_fma_f32 v33, s24, s24, -v61
  3b24: s_waitcnt vmcnt(5)
  3b28: v_fmac_f32_e32 v28, v62, v36
  3b2c: v_fmac_f32_e32 v29, v62, v37
  3b30: v_fmac_f32_e32 v30, v62, v38
  3b34: v_mul_legacy_f32_e32 v36, s26, v66
  3b38: s_waitcnt lgkmcnt(0)
  3b3c: v_sub_f32_e64 v37, -v11, s9
  3b44: v_fmac_f32_e32 v28, v64, v31
  3b48: v_fmac_f32_e32 v29, v64, v39
  3b4c: v_fmac_f32_e32 v30, v64, v35
  3b50: v_mul_legacy_f32_e32 v31, s24, v66
  3b54: v_fma_f32 v35, v67, s17, 0xbe7da73e                  ; 0xbe7da73e=-0.2477083f
  3b60: s_waitcnt vmcnt(4)
  3b64: v_fmac_f32_e32 v28, v36, v40
  3b68: v_fmac_f32_e32 v29, v36, v41
  3b6c: v_fmac_f32_e32 v30, v36, v42
  3b70: v_mul_legacy_f32_e32 v42, 0x3edbab79, v33            ; 0x3edbab79=0.4290426f
  3b78: v_sub_f32_e64 v41, -v10, s8
  3b80: s_waitcnt vmcnt(3)
  3b84: v_fmac_f32_e32 v28, v34, v44
  3b88: v_fmac_f32_e32 v29, v34, v45
  3b8c: v_fmac_f32_e32 v30, v34, v46
  3b90: v_mul_legacy_f32_e32 v38, v37, v37
  3b94: v_sub_f32_e64 v32, s0, s1
  3b9c: s_waitcnt vmcnt(2)
  3ba0: v_fmac_f32_e32 v28, v31, v49
  3ba4: v_fmac_f32_e32 v29, v31, v50
  3ba8: v_fmac_f32_e32 v30, v31, v51
  3bac: v_sub_f32_e64 v31, -v8, s10
  3bb4: v_fmac_f32_e32 v38, v41, v41
  3bb8: s_waitcnt vmcnt(1)
  3bbc: v_fmac_f32_e32 v28, v35, v53
  3bc0: v_fmac_f32_e32 v29, v35, v54
  3bc4: v_fmac_f32_e32 v30, v35, v55
  3bc8: v_mul_legacy_f32_e64 v46, s16, s12
  3bd0: v_fmac_f32_e32 v38, v31, v31
  3bd4: v_fmac_f32_e32 v28, v42, v47
  3bd8: v_fmac_f32_e32 v29, v42, v43
  3bdc: v_fmac_f32_e32 v30, v42, v52
  3be0: v_mul_legacy_f32_e64 v43, s16, s14
  3be8: v_rsq_f32_e32 v44, v38
  3bec: v_mul_legacy_f32_e32 v28, s7, v28
  3bf0: v_mul_legacy_f32_e32 v29, s7, v29
  3bf4: v_mul_legacy_f32_e32 v30, s7, v30
  3bf8: v_mul_legacy_f32_e64 v36, s16, s13
  3c00: v_fma_f32 v33, v32, v25, s1
  3c08: v_max_f32_e32 v39, 0, v28
  3c0c: v_max_f32_e32 v29, 0, v29
  3c10: v_max_f32_e32 v30, 0, v30
  3c14: s_waitcnt vmcnt(0)
  3c18: v_mul_legacy_f32_e32 v40, v46, v56
  3c1c: v_mul_legacy_f32_e32 v37, v44, v37
  3c20: v_mul_legacy_f32_e32 v39, s2, v39
  3c24: v_mul_legacy_f32_e32 v29, s2, v29
  3c28: v_mul_legacy_f32_e32 v30, s2, v30
  3c2c: v_mul_legacy_f32_e32 v34, v44, v41
  3c30: v_mul_legacy_f32_e32 v32, s9, v37
  3c34: v_mul_legacy_f32_e32 v45, v39, v60
  3c38: v_mul_legacy_f32_e32 v38, v29, v60
  3c3c: v_mul_legacy_f32_e32 v29, v30, v60
  3c40: v_mul_legacy_f32_e32 v41, v36, v57
  3c44: v_mul_legacy_f32_e32 v42, v43, v58
  3c48: v_fmac_f32_e64 v45, -v46, v56
  3c50: v_fmac_f32_e64 v38, -v36, v57
  3c58: v_fmac_f32_e64 v29, -v43, v58
  3c60: v_mul_legacy_f32_e32 v35, v44, v31
  3c64: v_fma_f32 v32, -s8, v34, -v32
  3c6c: v_fmac_f32_e32 v40, v59, v45
  3c70: v_fmac_f32_e32 v41, v59, v38
  3c74: v_fmac_f32_e32 v42, v59, v29
  3c78: v_max_f32_e64 v28, -s10, -s10 clamp
  3c80: v_max_f32_e64 v34, v35, v35 clamp
  3c88: v_mul_legacy_f32_e32 v30, v40, v25
  3c8c: v_mul_legacy_f32_e32 v31, v41, v25
  3c90: v_mul_legacy_f32_e32 v29, v42, v25
  3c94: v_fmac_f32_e64 v32, -s10, v35 clamp
  3c9c: s_mov_b32 s0, exec_lo
  3ca0: v_cmpx_lt_f32_e32 0, v33
  3ca4: s_cbranch_execz 33                                   ; -> L_3d2c
  3ca8: v_sub_f32_e64 v24, 1.0, s40
  3cb0: v_sub_f32_e32 v25, 1.0, v27
  3cb4: s_mov_b32 s1, exec_lo
  3cb8: v_fma_f32 v24, v33, v24, s40
  3cc0: v_rsq_f32_e32 v25, v25
  3cc4: v_mul_legacy_f32_e32 v24, v24, v24
  3cc8: v_max_f32_e32 v24, 0x3c23d70a, v24                   ; 0x3c23d70a=0.01f
  3cd0: v_rcp_f32_e32 v26, v24
  3cd4: v_mul_legacy_f32_e32 v25, v25, v26
  3cd8: v_mov_b32_e32 v26, 0
  3cdc: v_mul_legacy_f32_e32 v25, v22, v25
  3ce0: v_cmpx_gt_f32_e32 0x3fcccccd, v25                    ; 0x3fcccccd=1.6f
  3ce8: s_mov_b32 s2, 0x3f1921cd                             ; 0x3f1921cd=0.598172f
  3cf0: v_fma_f32 v26, v25, s2, 0x3f50204f                   ; 0x3f50204f=0.812993f
  3cfc: s_mov_b32 s2, 0x3e247cb7                             ; 0x3e247cb7=0.160632f
  3d04: v_fma_f32 v27, v25, s2, 0xbf00b4c0                   ; 0xbf00b4c0=-0.502758f
  3d10: v_fmaak_f32 v26, v26, v25, 0x3fbb8ca8                ; 0x3fbb8ca8=1.46523f
  3d18: v_mul_legacy_f32_e32 v26, v26, v25
  3d1c: v_fmaak_f32 v25, v27, v25, 0x3ed3a062                ; 0x3ed3a062=0.413333f
  3d24: v_rcp_f32_e32 v26, v26
  3d28: v_mul_legacy_f32_e32 v26, v25, v26
L_3d2c:
  3d2c: s_mov_b32 exec_lo, s0
  3d30: v_mul_legacy_f32_e32 v25, v24, v24
  3d34: v_mul_legacy_f32_e32 v27, v34, v34
  3d38: v_fma_f32 v33, -v28, v28, 1.0
  3d40: v_rcp_f32_e32 v24, v24
  3d44: s_mov_b32 s0, exec_lo
  3d48: v_max_f32_e32 v25, 0x38d1b717, v25                   ; 0x38d1b717=0.0001f
  3d50: v_max_f32_e32 v27, 0x38d1b717, v27                   ; 0x38d1b717=0.0001f
  3d58: v_rsq_f32_e32 v33, v33
  3d5c: v_rcp_f32_e32 v25, v25
  3d60: v_rcp_f32_e32 v27, v27
  3d64: v_mul_legacy_f32_e32 v33, v33, v24
  3d68: v_mul_legacy_f32_e32 v33, v28, v33
  3d6c: v_fma_f32 v34, v25, -v27, v25
  3d74: v_mul_legacy_f32_e32 v34, 0x3fb8aa3b, v34            ; 0x3fb8aa3b=1.442695f
  3d7c: v_exp_f32_e32 v24, v34
  3d80: v_mov_b32_e32 v34, 0
  3d84: v_cmpx_gt_f32_e32 0x3fcccccd, v33                    ; 0x3fcccccd=1.6f
  3d8c: s_mov_b32 s1, 0x3f1921cd                             ; 0x3f1921cd=0.598172f
  3d94: v_fma_f32 v34, v33, s1, 0x3f50204f                   ; 0x3f50204f=0.812993f
  3da0: s_mov_b32 s1, 0x3e247cb7                             ; 0x3e247cb7=0.160632f
  3da8: v_fma_f32 v35, v33, s1, 0xbf00b4c0                   ; 0xbf00b4c0=-0.502758f
  3db4: v_fmaak_f32 v34, v34, v33, 0x3fbb8ca8                ; 0x3fbb8ca8=1.46523f
  3dbc: v_mul_legacy_f32_e32 v34, v34, v33
  3dc0: v_fmaak_f32 v33, v35, v33, 0x3ed3a062                ; 0x3ed3a062=0.413333f
  3dc8: v_rcp_f32_e32 v34, v34
  3dcc: v_mul_legacy_f32_e32 v34, v33, v34
  3dd0: s_mov_b32 exec_lo, s0
  3dd4: v_add_f32_e32 v35, 1.0, v26
  3dd8: v_mul_legacy_f32_e32 v33, 4.0, v22
  3ddc: v_sub_f32_e32 v32, 1.0, v32
  3de0: v_mul_legacy_f32_e32 v27, v27, v27
  3de4: s_mov_b32 s0, 0x3f7ae148                             ; 0x3f7ae148=0.98f
  3dec: v_add_f32_e32 v26, v35, v34
  3df0: v_mul_legacy_f32_e32 v33, v33, v28
  3df4: v_mul_legacy_f32_e32 v28, 0x3ea2f983, v28            ; 0x3ea2f983=0.3183099f
  3dfc: v_mul_legacy_f32_e32 v34, v32, v32
  3e00: v_mul_legacy_f32_e32 v26, v33, v26
  3e04: v_mul_legacy_f32_e32 v25, v28, v25
  3e08: v_mul_legacy_f32_e32 v35, v34, v34
  3e0c: v_max_f32_e32 v26, 0x38d1b717, v26                   ; 0x38d1b717=0.0001f
  3e14: v_mul_legacy_f32_e32 v25, v27, v25
  3e18: v_mul_legacy_f32_e32 v27, v35, v32
  3e1c: v_rcp_f32_e32 v26, v26
  3e20: v_mul_legacy_f32_e32 v24, v25, v24
  3e24: v_fma_f32 v28, v27, s0, 0x3ca3d70a                   ; 0x3ca3d70a=0.02f
  3e30: v_mul_legacy_f32_e32 v27, 0x3da2f983, v30            ; 0x3da2f983=0.07957747f
  3e38: v_mul_legacy_f32_e32 v33, v28, v29
  3e3c: v_mul_legacy_f32_e32 v25, v28, v30
  3e40: v_mul_legacy_f32_e32 v35, v28, v31
  3e44: v_mul_legacy_f32_e32 v24, v24, v26
  3e48: v_mul_legacy_f32_e32 v28, 0x3da2f983, v31            ; 0x3da2f983=0.07957747f
  3e50: v_mul_legacy_f32_e32 v29, 0x3da2f983, v29            ; 0x3da2f983=0.07957747f
  3e58: v_mul_legacy_f32_e32 v26, v25, v24
  3e5c: v_mul_legacy_f32_e32 v25, v35, v24
  3e60: v_mul_legacy_f32_e32 v24, v33, v24
L_3e64:
  3e64: s_andn2_b32 exec_lo, s6, exec_lo
  3e68: v_mov_b32_e32 v24, 0
  3e6c: v_mov_b32_e32 v25, v24
  3e70: v_mov_b32_e32 v26, v24
  3e74: v_mov_b32_e32 v29, v24
  3e78: v_mov_b32_e32 v28, v24
  3e7c: v_mov_b32_e32 v27, v24
  3e80: s_mov_b32 exec_lo, s6
  3e84: v_mul_legacy_f32_e32 v31, v11, v11
  3e88: s_load_dwordx8 s[16:23], s[4:5], 0x660
  3e90: s_load_dwordx8 s[8:15], s[4:5], 0x4e0
  3e98: s_movk_i32 s24, 0x92
  3e9c: s_mov_b32 s25, 0xc00000
  3ea4: v_fmac_f32_e32 v31, v10, v10
  3ea8: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3eb0: s_mov_b32 s27, 0
  3eb4: s_mov_b32 s0, 0
  3eb8: s_mov_b32 s1, 0xc00000
  3ec0: v_fmac_f32_e64 v31, |v8|, |v8|
  3ec8: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  3ed0: s_mov_b32 s3, 0
  3ed4: s_buffer_load_dword s52, s[60:63], 0x73c
  3edc: s_buffer_load_dwordx4 s[40:43], s[60:63], 0x740
  3ee4: v_rsq_f32_e32 v30, v31
  3ee8: s_waitcnt lgkmcnt(0)
  3eec: image_sample_lz v[35:36], v[22:23], s[16:23], s[24:27] dmask:0x3 dim:SQ_RSRC_IMG_2D
  3ef4: v_fma_f32 v8, |v8|, v30, 1.0
  3efc: v_rcp_f32_e32 v8, v8
  3f00: v_mul_legacy_f32_e32 v8, v30, v8
  3f04: v_mul_legacy_f32_e32 v10, v10, v8
  3f08: v_mul_legacy_f32_e32 v8, v11, v8
  3f0c: v_fma_f32 v10, v10, 0.5, 0.5
  3f14: v_fma_f32 v11, v8, 0.5, 0.5
  3f1c: image_sample_lz v[37:39], v[10:11], s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3f24: s_buffer_load_dwordx4 s[44:47], s[60:63], 0x730
  3f2c: v_nop
  3f30: s_buffer_load_dword s1, s[64:67], 8
  3f38: v_mov_b32_e32 v23, s42
  3f3c: v_mov_b32_e32 v30, s41
  3f40: v_mov_b32_e32 v31, s40
  3f44: s_and_b32 s0, s52, 8
  3f48: s_cmp_eq_u32 s0, 0
  3f4c: s_waitcnt lgkmcnt(0)
  3f50: v_mov_b32_e32 v10, s46
  3f54: v_mov_b32_e32 v11, s45
  3f58: v_mov_b32_e32 v22, s44
  3f5c: s_waitcnt vmcnt(1)
  3f60: v_mul_legacy_f32_e32 v8, 0x3ca3d70a, v36             ; 0x3ca3d70a=0.02f
  3f68: v_fmac_f32_e32 v8, 0x3f7ae148, v35                   ; 0x3f7ae148=0.98f
  3f70: s_waitcnt vmcnt(0)
  3f74: v_fmac_f32_e32 v26, s1, v37
  3f78: v_fmac_f32_e32 v25, s1, v38
  3f7c: v_fmac_f32_e32 v24, s1, v39
  3f80: s_cbranch_scc1 0x64                                  ; -> L_4114
  3f84: s_load_dwordx4 s[0:3], s[4:5], 0xce0
  3f8c: s_movk_i32 s56, 0x92
  3f90: s_mov_b32 s57, 0xc00000
  3f98: s_mov_b32 s58, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3fa0: s_mov_b32 s59, 0
  3fa4: s_waitcnt lgkmcnt(0)
  3fa8: s_buffer_load_dwordx8 s[8:15], s[0:3], null
  3fb0: s_load_dwordx8 s[16:23], s[4:5], 0x360
  3fb8: s_load_dwordx8 s[32:39], s[4:5], 0x7e0
  3fc0: s_load_dwordx8 s[24:31], s[4:5], 0x2a0
  3fc8: s_load_dwordx8 s[0:7], s[4:5], 0xba0
  3fd0: s_waitcnt lgkmcnt(0)
  3fd4: v_rcp_f32_e32 v10, s14
  3fd8: v_subrev_f32_e32 v35, s12, v20
  3fdc: v_subrev_f32_e32 v32, s8, v20
  3fe0: v_subrev_f32_e32 v30, s13, v21
  3fe4: v_subrev_f32_e32 v33, s9, v21
  3fe8: v_rcp_f32_e32 v11, s15
  3fec: v_fmac_f32_e64 v20, s14, -0.5
  3ff4: v_fmac_f32_e64 v21, s15, -0.5
  3ffc: v_rcp_f32_e32 v22, s10
  4000: v_mul_legacy_f32_e32 v10, v35, v10
  4004: v_subrev_f32_e32 v20, s12, v20
  4008: v_subrev_f32_e32 v21, s13, v21
  400c: v_rcp_f32_e32 v23, s11
  4010: v_fma_f32 v11, -v30, v11, 1.0
  4018: v_mul_legacy_f32_e32 v22, v32, v22
  401c: v_fma_f32 v23, -v33, v23, 1.0
  4024: image_sample_lz v[30:33], v[10:11], s[32:39], s[56:59] dmask:0xf dim:SQ_RSRC_IMG_2D
  402c: image_sample_lz v[34:37], v[22:23], s[16:23], s[56:59] dmask:0xf dim:SQ_RSRC_IMG_2D
  4034: image_sample_lz v[38:41], v[10:11], s[0:7], s[56:59] dmask:0xf dim:SQ_RSRC_IMG_2D
  403c: image_sample_lz v[43:46], v[22:23], s[24:31], s[56:59] dmask:0xf dim:SQ_RSRC_IMG_2D
  4044: v_mul_legacy_f32_e64 v10, s14, 0.5
  404c: v_mul_legacy_f32_e64 v11, s15, 0.5
  4054: v_rcp_f32_e32 v10, v10
  4058: v_rcp_f32_e32 v11, v11
  405c: v_mul_legacy_f32_e64 v10, |v20|, v10 clamp
  4064: v_mul_legacy_f32_e64 v11, |v21|, v11 clamp
  406c: v_max_f32_e32 v10, v10, v11
  4070: v_add_f32_e32 v10, 0xbf4ccccd, v10                   ; 0xbf4ccccd=-0.8f
  4078: v_mul_legacy_f32_e64 v10, 0x40a00001, v10 clamp      ; 0x40a00001=5f
  4084: v_madak_f32 v11, -2.0, v10, 0x40400000               ; 0x40400000=3f
  408c: v_mul_legacy_f32_e32 v10, v10, v10
  4090: v_mul_legacy_f32_e32 v10, v10, v11
  4094: s_waitcnt vmcnt(2)
  4098: v_sub_f32_e32 v20, v35, v31
  409c: v_sub_f32_e32 v21, v36, v32
  40a0: v_sub_f32_e32 v11, v34, v30
  40a4: s_waitcnt vmcnt(0)
  40a8: v_sub_f32_e32 v23, v43, v38
  40ac: v_sub_f32_e32 v47, v37, v33
  40b0: v_sub_f32_e32 v35, v45, v40
  40b4: v_sub_f32_e32 v37, v44, v39
  40b8: v_sub_f32_e32 v36, v46, v41
  40bc: v_fma_f32 v11, v10, v11, v30
  40c4: v_fma_f32 v30, v10, v47, v33
  40cc: v_fma_f32 v21, v10, v21, v32
  40d4: v_fma_f32 v20, v10, v20, v31
  40dc: v_fma_f32 v23, v10, v23, v38
  40e4: v_fma_f32 v33, v10, v36, v41
  40ec: v_fma_f32 v32, v10, v37, v39
  40f4: v_fma_f32 v34, v10, v35, v40
  40fc: v_mul_legacy_f32_e32 v22, v11, v30
  4100: v_mul_legacy_f32_e32 v11, v20, v30
  4104: v_mul_legacy_f32_e32 v10, v21, v30
  4108: v_mul_legacy_f32_e32 v31, v23, v33
  410c: v_mul_legacy_f32_e32 v30, v32, v33
  4110: v_mul_legacy_f32_e32 v23, v34, v33
L_4114:
  4114: s_and_b32 s0, s52, 40
  4118: s_cmp_lg_u32 s0, 40
  411c: s_cbranch_scc1 6                                     ; -> L_4138
  4120: v_mul_legacy_f32_e32 v22, s44, v22
  4124: v_mul_legacy_f32_e32 v11, s45, v11
  4128: v_mul_legacy_f32_e32 v10, s46, v10
  412c: v_mul_legacy_f32_e32 v31, s40, v31
  4130: v_mul_legacy_f32_e32 v30, s41, v30
  4134: v_mul_legacy_f32_e32 v23, s42, v23
L_4138:
  4138: s_and_b32 s0, s52, 16
  413c: s_cmp_eq_u32 s0, 0
  4140: s_cbranch_scc1 15                                    ; -> L_4180
  4144: s_buffer_load_dwordx8 s[0:7], s[60:63], 0x700
  414c: s_waitcnt lgkmcnt(0)
  4150: v_sub_f32_e32 v20, s0, v22
  4154: v_sub_f32_e32 v21, s1, v11
  4158: v_sub_f32_e32 v32, s2, v10
  415c: v_sub_f32_e32 v33, s4, v31
  4160: v_sub_f32_e32 v39, s5, v30
  4164: v_sub_f32_e32 v34, s6, v23
  4168: v_fmac_f32_e32 v22, s3, v20
  416c: v_fmac_f32_e32 v11, s3, v21
  4170: v_fmac_f32_e32 v10, s3, v32
  4174: v_fmac_f32_e32 v31, s3, v33
  4178: v_fmac_f32_e32 v30, s3, v39
  417c: v_fmac_f32_e32 v23, s3, v34
L_4180:
  4180: s_buffer_load_dwordx4 s[0:3], s[68:71], 72
  4188: v_max_f32_e32 v20, v31, v22
  418c: v_max_f32_e32 v23, v23, v10
  4190: v_max_f32_e32 v30, v30, v11
  4194: s_buffer_load_dwordx2 s[4:5], s[60:63], 0xa10
  419c: v_sub_f32_e32 v35, 1.0, v8
  41a0: v_mul_legacy_f32_e32 v21, 0xc4b4563e, v20            ; 0xc4b4563e=-1442.695f
  41a8: v_mul_legacy_f32_e32 v32, 0xc4b4563e, v23            ; 0xc4b4563e=-1442.695f
  41b0: v_mul_legacy_f32_e32 v31, 0xc4b4563e, v30            ; 0xc4b4563e=-1442.695f
  41b8: v_max_f32_e32 v20, 0x358637bd, v20                   ; 0x358637bd=1e-06f
  41c0: v_max_f32_e32 v30, 0x358637bd, v30                   ; 0x358637bd=1e-06f
  41c8: v_exp_f32_e32 v21, v21
  41cc: v_max_f32_e32 v23, 0x358637bd, v23                   ; 0x358637bd=1e-06f
  41d4: v_mul_legacy_f32_e32 v39, v8, v19
  41d8: v_mul_legacy_f32_e32 v8, v35, v18
  41dc: v_exp_f32_e32 v32, v32
  41e0: s_waitcnt lgkmcnt(0)
  41e4: v_fmac_f32_e64 v29, 0x3da2f983, s2                   ; 0x3da2f983=0.07957747f
  41f0: v_exp_f32_e32 v31, v31
  41f4: v_sub_f32_e32 v21, 1.0, v21
  41f8: v_fmac_f32_e64 v28, 0x3da2f983, s1                   ; 0x3da2f983=0.07957747f
  4204: v_fmac_f32_e64 v27, 0x3da2f983, s0                   ; 0x3da2f983=0.07957747f
  4210: v_mul_legacy_f32_e32 v10, v29, v10
  4214: v_sub_f32_e32 v32, 1.0, v32
  4218: v_mul_legacy_f32_e32 v21, v21, v22
  421c: v_rcp_f32_e32 v23, v23
  4220: v_mul_legacy_f32_e32 v34, v28, v11
  4224: v_fma_f32 v9, v9, s4, s5 clamp
  422c: v_sub_f32_e32 v31, 1.0, v31
  4230: v_mul_legacy_f32_e32 v10, v10, v32
  4234: v_rcp_f32_e32 v30, v30
  4238: v_mul_legacy_f32_e32 v19, v21, v27
  423c: v_mul_legacy_f32_e32 v21, v39, v26
  4240: v_mul_legacy_f32_e32 v11, v34, v31
  4244: v_mul_legacy_f32_e32 v26, v39, v25
  4248: v_rcp_f32_e32 v20, v20
  424c: v_mul_legacy_f32_e32 v27, v39, v24
  4250: v_mul_legacy_f32_e32 v10, v10, v23
  4254: v_mov_b32_e32 v25, 0
  4258: v_max_f32_e32 v9, 0x3d4ccccd, v9                     ; 0x3d4ccccd=0.05f
  4260: v_mul_legacy_f32_e32 v11, v11, v30
  4264: v_fmac_f32_e32 v27, v8, v10
  4268: v_mov_b32_e32 v23, v25
  426c: v_mov_b32_e32 v24, v25
  4270: v_mul_legacy_f32_e32 v19, v19, v20
  4274: v_fmac_f32_e32 v26, v8, v11
  4278: v_fmac_f32_e32 v21, v8, v19
  427c: v_mul_legacy_f32_e32 v11, v26, v5
  4280: v_mul_legacy_f32_e32 v8, v27, v0
  4284: v_mul_legacy_f32_e32 v10, v21, v4
  4288: v_fma_f32 v30, v11, v9, v6
  4290: v_fma_f32 v47, v8, v9, v1
  4298: v_fma_f32 v31, v10, v9, v7
L_42a0:
  42a0: s_mov_b32 exec_lo, s90
  42a4: s_buffer_load_dword s0, s[64:67], 4
  42ac: s_buffer_load_dword s1, s[60:63], 0x96c
  42b4: s_waitcnt lgkmcnt(0)
  42b8: v_mul_legacy_f32_e32 v26, s0, v7
  42bc: v_mul_legacy_f32_e32 v27, s0, v6
  42c0: v_mul_legacy_f32_e32 v28, s0, v1
  42c4: v_mul_legacy_f32_e32 v18, s0, v31
  42c8: v_mul_legacy_f32_e32 v19, s0, v30
  42cc: v_mul_legacy_f32_e32 v20, s0, v47
  42d0: v_mul_legacy_f32_e32 v6, s0, v17
  42d4: v_mul_legacy_f32_e32 v7, s0, v16
  42d8: v_mul_legacy_f32_e32 v8, s0, v15
  42dc: s_and_b32 s0, s1, 32
  42e0: s_cmp_eq_u32 s0, 0
  42e4: s_cbranch_scc0 17                                    ; -> L_432c
  42e8: s_load_dwordx8 s[0:7], s[88:89], 0x2c0
  42f0: s_load_dwordx8 s[16:23], s[88:89], 0x240
  42f8: s_load_dwordx8 s[8:15], s[88:89], 0x280
  4300: v_mov_b32_e32 v29, 0
  4304: v_mov_b32_e32 v21, 0
  4308: v_mov_b32_e32 v9, 0
  430c: s_waitcnt lgkmcnt(0)
  4310: image_store v[26:29], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  4318: image_store v[18:21], v[2:3], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  4320: image_store v[6:9], v[2:3], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  4328: s_branch 0x6f                                        ; -> L_44e8
L_432c:
  432c: v_med3_f32 v22, v26, 0, 0x477f8000                   ; 0x477f8000=65408f
  4338: v_med3_f32 v9, v27, 0, 0x477f8000                    ; 0x477f8000=65408f
  4344: v_med3_f32 v15, v18, 0, 0x477f8000                   ; 0x477f8000=65408f
  4350: v_med3_f32 v10, v28, 0, 0x477f8000                   ; 0x477f8000=65408f
  435c: v_med3_f32 v16, v19, 0, 0x477f8000                   ; 0x477f8000=65408f
  4368: v_med3_f32 v18, v6, 0, 0x477f8000                    ; 0x477f8000=65408f
  4374: v_max3_f32 v11, 0x37800000, v22, v9                  ; 0x37800000=1.525879e-05f
  4380: v_med3_f32 v7, v7, 0, 0x477f8000                     ; 0x477f8000=65408f
  438c: v_med3_f32 v17, v20, 0, 0x477f8000                   ; 0x477f8000=65408f
  4398: v_max3_f32 v6, 0x37800000, v15, v16                  ; 0x37800000=1.525879e-05f
  43a4: v_med3_f32 v8, v8, 0, 0x477f8000                     ; 0x477f8000=65408f
  43b0: v_max_f32_e32 v11, v11, v10
  43b4: v_max3_f32 v19, 0x37800000, v18, v7                  ; 0x37800000=1.525879e-05f
  43c0: s_brev_b32 s24, 8
  43c4: v_max_f32_e32 v6, v6, v17
  43c8: s_load_dwordx8 s[0:7], s[88:89], 0x2e0
  43d0: v_add_nc_u32_e32 v11, 0x7804000, v11
  43d8: v_max_f32_e32 v19, v19, v8
  43dc: s_load_dwordx8 s[8:15], s[88:89], 0x220
  43e4: v_add_nc_u32_e32 v6, 0x7804000, v6
  43ec: s_load_dwordx8 s[16:23], s[88:89], 0x2a0
  43f4: v_and_b32_e32 v11, 0x7f800000, v11
  43fc: v_add_f32_e32 v1, v11, v22
  4400: v_and_b32_e32 v22, 0x7f800000, v6
  4408: v_add_nc_u32_e32 v6, 0x7804000, v19
  4410: v_add_f32_e32 v10, v11, v10
  4414: v_lshl_add_u32 v20, v11, 4, s24
  441c: v_add_f32_e32 v9, v11, v9
  4420: v_and_b32_e32 v1, 0x1ff, v1
  4428: v_and_b32_e32 v21, 0x7f800000, v6
  4430: v_add_f32_e32 v15, v22, v15
  4434: v_lshl_or_b32 v10, v10, 18, v20
  443c: v_lshlrev_b32_e32 v11, 9, v9
  4440: v_add_f32_e32 v17, v22, v17
  4444: v_lshl_add_u32 v19, v22, 4, s24
  444c: v_add_f32_e32 v8, v21, v8
  4450: v_add_f32_e32 v7, v21, v7
  4454: v_or3_b32 v6, v10, v11, v1
  445c: v_add_f32_e32 v1, v22, v16
  4460: v_lshl_add_u32 v10, v21, 4, s24
  4468: v_add_f32_e32 v11, v21, v18
  446c: v_lshlrev_b32_e32 v16, 9, v7
  4470: v_lshl_or_b32 v22, v17, 18, v19
  4478: v_lshlrev_b32_e32 v1, 9, v1
  447c: v_and_b32_e32 v15, 0x1ff, v15
  4484: v_lshl_or_b32 v10, v8, 18, v10
  448c: v_and_b32_e32 v11, 0x1ff, v11
  4494: v_mov_b32_e32 v7, v6
  4498: v_mov_b32_e32 v8, v6
  449c: v_or3_b32 v15, v22, v1, v15
  44a4: v_mov_b32_e32 v9, v6
  44a8: v_or3_b32 v19, v10, v16, v11
  44b0: v_mov_b32_e32 v16, v15
  44b4: v_mov_b32_e32 v17, v15
  44b8: v_mov_b32_e32 v18, v15
  44bc: v_mov_b32_e32 v20, v19
  44c0: v_mov_b32_e32 v21, v19
  44c4: v_mov_b32_e32 v22, v19
  44c8: s_waitcnt lgkmcnt(0)
  44cc: image_store v[6:9], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  44d4: image_store v[15:18], v[2:3], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  44dc: image_store v[19:22], v[2:3], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  44e4: s_nop 0
L_44e8:
  44e8: v_add_nc_u32_e32 v1, -1, v48
  44ec: s_load_dwordx8 s[16:23], s[88:89], 0x200
  44f4: s_load_dwordx8 s[0:7], s[88:89], 0x300
  44fc: s_load_dwordx8 s[8:15], s[88:89], 0x260
  4504: v_mov_b32_e32 v6, v0
  4508: v_cvt_f32_i32_e32 v1, v1
  450c: v_mov_b32_e32 v15, 0
  4510: v_mul_legacy_f32_e32 v7, 0x3eaaaaab, v1              ; 0x3eaaaaab=0.3333333f
  4518: v_mov_b32_e32 v26, v7
  451c: s_waitcnt lgkmcnt(0)
  4520: image_store v[4:7], v[2:3], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  4528: image_store v[23:26], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  4530: image_store v[12:15], v[2:3], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  4538: s_endpgm
  453c: s_endpgm

; === EMBEDDED CONSTANT POOL (432 bytes / 108 dwords) ===
;   +0000: 0x00000000 0x00000000 0x00000001 0x00000000  | f32:          0          0 1.4013e-45          0
;   +0010: 0x00000001 0x00000001 0x00000000 0x00000001  | f32: 1.4013e-45 1.4013e-45          0 1.4013e-45
;   +0020: 0xffffffff 0xfffffffe 0x00000001 0xfffffffe  | f32: NaN/Inf NaN/Inf 1.4013e-45 NaN/Inf
;   +0030: 0xfffffffe 0xffffffff 0xffffffff 0xffffffff  | f32: NaN/Inf NaN/Inf NaN/Inf NaN/Inf
;   +0040: 0x00000000 0xffffffff 0x00000001 0xffffffff  | f32:          0 NaN/Inf 1.4013e-45 NaN/Inf
;   +0050: 0x00000002 0xffffffff 0xffffffff 0x00000000  | f32: 2.8026e-45 NaN/Inf NaN/Inf          0
;   +0060: 0x00000000 0x00000000 0x00000001 0x00000000  | f32:          0          0 1.4013e-45          0
;   +0070: 0xfffffffe 0x00000001 0xffffffff 0x00000001  | f32: NaN/Inf 1.4013e-45 NaN/Inf 1.4013e-45
;   +0080: 0x00000000 0x00000001 0x00000001 0x00000001  | f32:          0 1.4013e-45 1.4013e-45 1.4013e-45
;   +0090: 0x00000002 0x00000001 0xffffffff 0x00000002  | f32: 2.8026e-45 1.4013e-45 NaN/Inf 2.8026e-45
;   +00a0: 0x00000001 0x00000002 0xfffffffe 0xfffffffe  | f32: 1.4013e-45 2.8026e-45 NaN/Inf NaN/Inf
;   +00b0: 0x00000000 0xfffffffe 0x00000002 0xfffffffe  | f32:          0 NaN/Inf 2.8026e-45 NaN/Inf
;   +00c0: 0xffffffff 0xffffffff 0x00000000 0xffffffff  | f32: NaN/Inf NaN/Inf          0 NaN/Inf
;   +00d0: 0x00000001 0xffffffff 0xfffffffe 0x00000000  | f32: 1.4013e-45 NaN/Inf NaN/Inf          0
;   +00e0: 0xffffffff 0x00000000 0x00000000 0x00000000  | f32: NaN/Inf          0          0          0
;   +00f0: 0x00000001 0x00000000 0x00000002 0x00000000  | f32: 1.4013e-45          0 2.8026e-45          0
;   +0100: 0xffffffff 0x00000001 0x00000000 0x00000001  | f32: NaN/Inf 1.4013e-45          0 1.4013e-45
;   +0110: 0x00000001 0x00000001 0xfffffffe 0x00000002  | f32: 1.4013e-45 1.4013e-45 NaN/Inf 2.8026e-45
;   +0120: 0x00000000 0x00000002 0x00000002 0x00000002  | f32:          0 2.8026e-45 2.8026e-45 2.8026e-45
;   +0130: 0xfffffffe 0xfffffffe 0x00000000 0xfffffffe  | f32: NaN/Inf NaN/Inf          0 NaN/Inf
;   +0140: 0x00000002 0xfffffffe 0xfffffffe 0x00000000  | f32: 2.8026e-45 NaN/Inf NaN/Inf          0
;   +0150: 0x00000002 0x00000000 0xfffffffe 0x00000002  | f32: 2.8026e-45          0 NaN/Inf 2.8026e-45
;   +0160: 0x00000000 0x00000002 0x00000002 0x00000002  | f32:          0 2.8026e-45 2.8026e-45 2.8026e-45
;   +0170: 0xffffffff 0xfffffffe 0x00000001 0xfffffffe  | f32: NaN/Inf NaN/Inf 1.4013e-45 NaN/Inf
;   +0180: 0xfffffffe 0xffffffff 0x00000002 0xffffffff  | f32: NaN/Inf NaN/Inf 2.8026e-45 NaN/Inf
;   +0190: 0xfffffffe 0x00000001 0x00000002 0x00000001  | f32: NaN/Inf 1.4013e-45 2.8026e-45 1.4013e-45
;   +01a0: 0xffffffff 0x00000002 0x00000001 0x00000002  | f32: NaN/Inf 2.8026e-45 1.4013e-45 2.8026e-45
