; ============================================================================
; SHADER: scattering_transmittance_system:CS_ApplyDiffusionInScattering_HeatHaze_4d282595_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xe58 (3312B, header) | INSNS: 568 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (23 entries):
;   sampler root=immediate_sampler slot= 2 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot= 7 sgpr=s0  tbl_off=0x000 (  0) reg=  5 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x078 (120) reg= 37 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1e0 (480) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x238 (568) reg= 96 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x328 (808) reg= 11 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=342 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=348 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=344 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=338 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=313 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=343 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=349 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=337 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 21 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg= 22 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg= 20 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg= 29 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x070 (112) reg= 29 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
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
;   slot= 1 type=table          sgpr=s5..s5 base_reg=342 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=344 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=338 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=313 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=343 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=349 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=348 tbl_off=0x010
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b64 s[78:79], exec
  0008: s_wqm_b64 exec, exec
  000c: s_mov_b32 s76, s5
  0010: s_mov_b32 s5, 0
  0014: s_mov_b32 s77, 0
  0018: v_lshl_add_u32 v1, s7, 3, v1
  0020: s_load_dwordx8 s[12:19], s[76:77], 0x160
  0028: s_load_dwordx4 s[60:63], s[4:5], 0x120
  0030: s_load_dwordx4 s[56:59], s[4:5], 0x1e0
  0038: s_load_dwordx4 s[44:47], s[4:5], 0xca0
  0040: s_load_dwordx4 s[52:55], s[76:77], null
  0048: s_load_dwordx8 s[36:43], s[4:5], 0x780
  0050: s_load_dwordx8 s[20:27], s[4:5], 0x8e0
  0058: v_lshl_add_u32 v0, s6, 3, v0
  0060: s_load_dwordx8 s[0:7], s[76:77], 96
  0068: s_load_dwordx8 s[28:35], s[76:77], 0xe0
  0070: v_lshrrev_b32_e32 v2, 4, v1
  0074: v_cvt_f32_u32_e32 v10, v1
  0078: v_cvt_f32_u32_e32 v9, v0
  007c: v_add_f32_e32 v10, 0.5, v10
  0080: v_add_f32_e32 v9, 0.5, v9
  0084: s_waitcnt lgkmcnt(0)
  0088: s_buffer_load_dwordx2 s[8:9], s[60:63], 0x384
  0090: s_buffer_load_dwordx4 s[72:75], s[44:47], 0x1a0
  0098: s_buffer_load_dwordx4 s[48:51], s[52:55], 68
  00a0: image_load v3, v[0:1], s[36:43] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00a8: s_waitcnt lgkmcnt(0)
  00ac: s_add_i32 s8, s8, -1
  00b0: s_add_i32 s9, s9, -1
  00b4: v_min_u32_e32 v4, s8, v0
  00b8: v_min_u32_e32 v5, s9, v2
  00bc: v_add_f32_e64 v8, s75, 1.0
  00c4: image_load v7, v[4:5], s[20:27] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00cc: image_load v[4:6], v[0:1], s[12:19] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  00d4: image_load v2, v[0:1], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00dc: s_load_dwordx8 s[36:43], s[76:77], 64
  00e4: v_nop
  00e8: s_load_dwordx8 s[20:27], s[76:77], 0xa0
  00f0: s_waitcnt vmcnt(3)
  00f4: v_sub_f32_e32 v3, v8, v3
  00f8: v_and_b32_e32 v8, 15, v1
  00fc: v_rcp_f32_e32 v3, v3
  0100: v_lshlrev_b32_e64 v8, v8, 1
  0108: s_waitcnt vmcnt(2)
  010c: v_and_b32_e32 v7, v7, v8
  0110: v_mul_legacy_f32_e32 v8, s74, v3
  0114: v_mul_legacy_f32_e32 v3, s51, v10
  0118: v_cmp_ne_u32_e32 vcc, 0, v7
  011c: v_mul_legacy_f32_e32 v7, s50, v9
  0120: s_and_saveexec_b64 s[74:75], vcc
  0124: s_cbranch_execz 2                                    ; -> L_0130
  0128: v_mov_b32_e32 v9, 0
  012c: s_waitcnt vmcnt(0)
L_0130:
  0130: s_andn2_b64 exec, s[74:75], exec
  0134: s_cbranch_execz 0x15e                                ; -> L_06b0
  0138: s_load_dwordx4 s[64:67], s[76:77], 0x1c0
  0140: s_load_dwordx8 s[0:7], s[76:77], 32
  0148: s_movk_i32 s8, 0x92
  014c: s_mov_b32 s9, 0xc00000
  0154: s_mov_b32 s10, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  015c: s_mov_b32 s11, 0
  0160: s_waitcnt lgkmcnt(0)
  0164: image_sample v[9:12], [v7,v3], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  0170: v_nop
  0174: s_buffer_load_dwordx8 s[4:11], s[64:67], null
  017c: s_waitcnt lgkmcnt(0)
  0180: v_cmp_lt_f32_e64 s[0:1], s4, v8
  0188: v_cndmask_b32_e64 v19, 0, 1.0, s[0:1]
  0190: v_cmp_lt_f32_e64 s[0:1], s5, v8
  0198: v_cndmask_b32_e64 v23, 0, 1.0, s[0:1]
  01a0: v_cmp_lt_f32_e64 s[0:1], s6, v8
  01a8: v_cndmask_b32_e64 v14, 0, 1.0, s[0:1]
  01b0: v_cmp_lt_f32_e64 s[0:1], s7, v8
  01b8: v_cndmask_b32_e64 v15, 0, 1.0, s[0:1]
  01c0: s_buffer_load_dwordx4 s[4:7], s[64:67], 64
  01c8: s_buffer_load_dwordx4 s[0:3], s[64:67], 0x70
  01d0: s_buffer_load_dwordx2 s[68:69], s[64:67], 0xa0
  01d8: s_waitcnt lgkmcnt(0)
  01dc: v_sub_f32_e64 v16, s69, s68
  01e4: s_waitcnt vmcnt(0)
  01e8: v_mul_legacy_f32_e32 v13, v23, v10
  01ec: v_mul_legacy_f32_e32 v18, v14, v11
  01f0: v_mul_legacy_f32_e32 v14, v15, v12
  01f4: v_mul_legacy_f32_e32 v9, v19, v9
  01f8: v_sub_f32_e64 v10, s9, s8
  0200: v_sub_f32_e64 v12, s5, s4
  0208: v_sub_f32_e64 v15, s1, s0
  0210: v_fma_f32 v10, v9, v10, s8
  0218: v_fma_f32 v9, v14, v16, s68
  0220: s_buffer_load_dwordx4 s[68:71], s[64:67], 0xc0
  0228: v_fma_f32 v11, v18, v15, s0
  0230: v_fma_f32 v12, v13, v12, s4
  0238: s_waitcnt lgkmcnt(0)
  023c: v_sub_f32_e32 v19, s68, v10
  0240: v_sub_f32_e32 v14, s69, v12
  0244: v_sub_f32_e32 v18, s70, v11
  0248: s_mov_b64 s[68:69], exec
  024c: v_fmac_f32_e32 v10, v9, v19
  0250: v_fmac_f32_e32 v12, v9, v14
  0254: v_fmac_f32_e32 v11, v9, v18
  0258: v_mul_legacy_f32_e32 v9, s10, v10
  025c: v_mul_legacy_f32_e32 v14, s6, v12
  0260: v_mul_legacy_f32_e32 v16, s2, v11
  0264: v_mul_legacy_f32_e32 v17, s3, v11
  0268: v_mul_legacy_f32_e32 v13, s11, v10
  026c: v_mul_legacy_f32_e32 v15, s7, v12
  0270: v_and_b32_e32 v18, 0x7fffffff, v9
  0278: v_and_b32_e32 v19, 0x7fffffff, v14
  0280: v_and_b32_e32 v20, 0x7fffffff, v16
  0288: v_and_b32_e32 v21, 0x7fffffff, v17
  0290: v_max3_f32 v18, v18, v19, v20
  0298: v_and_b32_e32 v19, 0x7fffffff, v13
  02a0: v_and_b32_e32 v20, 0x7fffffff, v15
  02a8: v_max3_f32 v19, v19, v20, v21
  02b0: v_max_f32_e32 v18, v18, v19
  02b4: v_mov_b32_e32 v19, 0
  02b8: v_mov_b32_e32 v20, v19
  02bc: v_cmpx_lt_f32_e32 0x3727c5ac, v18                    ; 0x3727c5ac=1e-05f
  02c4: s_cbranch_execz 0xc3                                 ; -> L_05d4
  02c8: s_load_dwordx4 s[8:11], s[76:77], 0x1a0
  02d0: v_fma_f32 v19, v7, 2.0, -1.0
  02d8: v_fma_f32 v20, v3, -2.0, 1.0
  02e0: v_mul_legacy_f32_e32 v19, s72, v19
  02e4: v_mul_legacy_f32_e32 v20, s73, v20
  02e8: s_waitcnt lgkmcnt(0)
  02ec: s_buffer_load_dwordx8 s[0:7], s[8:11], 0x80
  02f4: s_buffer_load_dwordx4 s[8:11], s[8:11], 0xa0
  02fc: s_waitcnt lgkmcnt(0)
  0300: s_mov_b32 s11, 0
  0304: v_mul_legacy_f32_e32 v22, s1, v19
  0308: v_mul_legacy_f32_e32 v21, s0, v19
  030c: v_mul_legacy_f32_e32 v19, s2, v19
  0310: s_mov_b32 s2, 0x3caaae5f                             ; 0x3caaae5f=0.0208351f
  0318: v_fmac_f32_e32 v22, s5, v20
  031c: v_fmac_f32_e32 v21, s4, v20
  0320: v_fmac_f32_e32 v19, s6, v20
  0324: v_subrev_f32_e32 v22, s9, v22
  0328: v_subrev_f32_e32 v21, s8, v21
  032c: v_subrev_f32_e32 v19, s10, v19
  0330: s_mov_b32 s10, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0338: v_mul_legacy_f32_e32 v20, v22, v22
  033c: v_fmac_f32_e32 v20, v21, v21
  0340: v_fmac_f32_e32 v20, v19, v19
  0344: v_rsq_f32_e32 v20, v20
  0348: v_mul_legacy_f32_e32 v21, v20, v21
  034c: v_mul_legacy_f32_e32 v22, v20, v22
  0350: v_mul_legacy_f32_e32 v19, v20, v19
  0354: v_rcp_f32_e32 v23, v21
  0358: v_cmp_gt_f32_e64 s[4:5], 0, v21
  0360: v_cmp_gt_f32_e64 s[6:7], 0, v22
  0368: v_mul_legacy_f32_e32 v20, v22, v23
  036c: v_rcp_f32_e64 v24, |v20|
  0374: v_and_b32_e32 v23, 0x7fffffff, v20
  037c: v_cmp_nle_f32_e64 s[0:1], |v20|, 1.0
  0384: v_cndmask_b32_e64 v23, v23, v24, s[0:1]
  038c: v_mul_f32_e32 v24, v23, v23
  0390: v_fma_f32 v25, v24, s2, 0xbdae5a36                   ; 0xbdae5a36=-0.085133f
  039c: v_cmp_le_f32_e64 s[2:3], 0, v22
  03a4: v_fmaak_f32 v25, v25, v24, 0x3e3876e2                ; 0x3e3876e2=0.180141f
  03ac: s_and_b64 s[8:9], s[4:5], s[2:3]
  03b0: s_and_b64 s[4:5], s[4:5], s[6:7]
  03b4: v_fmaak_f32 v25, v25, v24, 0xbea91d04                ; 0xbea91d04=-0.3302995f
  03bc: v_fmaak_f32 v24, v25, v24, 0x3f7ff738                ; 0x3f7ff738=0.999866f
  03c4: v_mul_f32_e32 v25, v23, v24
  03c8: v_fma_f32 v23, -v23, v24, 0x3fc90fdb                 ; 0x3fc90fdb=1.570796f
  03d4: v_cndmask_b32_e64 v23, v25, v23, s[0:1]
  03dc: v_cmp_nle_f32_e64 s[0:1], 0, v20
  03e4: v_cndmask_b32_e64 v20, v23, -v23, s[0:1]
  03ec: v_cmp_eq_f32_e64 s[0:1], 0, v21
  03f4: v_sub_f32_e64 v21, 1.0, |v19|
  03fc: v_add_f32_e32 v23, 0x40490fdb, v20                   ; 0x40490fdb=3.141593f
  0404: v_add_f32_e32 v24, 0xc0490fdb, v20                   ; 0xc0490fdb=-3.141593f
  040c: s_and_b64 s[2:3], s[0:1], s[2:3]
  0410: v_sqrt_f32_e32 v21, v21
  0414: v_cndmask_b32_e64 v23, v20, v23, s[8:9]
  041c: s_mov_b32 s8, 0
  0420: s_mov_b32 s9, 0xc00000
  0428: v_cndmask_b32_e64 v20, v23, v24, s[4:5]
  0430: s_and_b64 s[4:5], s[0:1], s[6:7]
  0434: s_mov_b32 s0, 0xbc996e30                             ; 0xbc996e30=-0.0187293f
  043c: v_fma_f32 v22, |v19|, s0, 0x3d981627                 ; 0x3d981627=0.074261f
  0448: v_mul_legacy_f32_e32 v20, 0.15915494, v20
  044c: v_cmp_nle_f32_e64 s[0:1], 0, v19
  0454: v_fma_f32 v22, |v19|, v22, 0xbe593484                ; 0xbe593484=-0.2121144f
  0460: v_cndmask_b32_e64 v20, v20, 0xbe800000, s[4:5]       ; 0xbe800000=-0.25f
  046c: v_fma_f32 v22, |v19|, v22, 0x3fc90da4                ; 0x3fc90da4=1.570729f
  0478: v_cndmask_b32_e64 v20, v20, 0x3e800000, s[2:3]       ; 0x3e800000=0.25f
  0484: v_mul_f32_e32 v23, v21, v22
  0488: v_fma_f32 v21, -v21, v22, 0x40490fdb                 ; 0x40490fdb=3.141593f
  0494: v_cndmask_b32_e64 v19, v23, v21, s[0:1]
  049c: s_buffer_load_dwordx8 s[0:7], s[64:67], 32
  04a4: v_mul_legacy_f32_e32 v19, 0.15915494, v19
  04a8: s_waitcnt lgkmcnt(0)
  04ac: v_fma_f32 v21, s0, v20, s2
  04b4: v_fma_f32 v22, s1, v19, s3
  04bc: v_fma_f32 v23, s4, v20, s6
  04c4: v_fma_f32 v24, s5, v19, s7
  04cc: s_buffer_load_dwordx8 s[0:7], s[64:67], 80
  04d4: s_waitcnt lgkmcnt(0)
  04d8: v_fma_f32 v25, s0, v20, s2
  04e0: v_fma_f32 v26, s1, v19, s3
  04e8: v_fma_f32 v27, s4, v20, s6
  04f0: v_fma_f32 v28, s5, v19, s7
  04f8: s_buffer_load_dwordx8 s[0:7], s[64:67], 0x80
  0500: s_waitcnt lgkmcnt(0)
  0504: v_fma_f32 v29, s0, v20, s2
  050c: v_fma_f32 v30, s1, v19, s3
  0514: v_fma_f32 v31, s4, v20, s6
  051c: v_fma_f32 v32, s5, v19, s7
  0524: s_load_dwordx8 s[0:7], s[76:77], 0xc0
  052c: s_waitcnt lgkmcnt(0)
  0530: image_sample v[19:20], v[21:22], s[0:7], s[8:11] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0538: image_sample v[21:22], [v23,v24], s[0:7], s[8:11] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0544: s_waitcnt vmcnt(1)
  0548: v_add_f32_e32 v19, -1.0, v19
  054c: s_waitcnt vmcnt(0)
  0550: v_add_f32_e32 v23, v19, v21
  0554: v_add_f32_e32 v19, -1.0, v20
  0558: v_add_f32_e32 v24, v19, v22
  055c: image_sample v[19:20], [v25,v26], s[0:7], s[8:11] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0568: image_sample v[21:22], [v27,v28], s[0:7], s[8:11] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0574: s_waitcnt vmcnt(1)
  0578: v_add_f32_e32 v19, -1.0, v19
  057c: s_waitcnt vmcnt(0)
  0580: v_add_f32_e32 v25, v19, v21
  0584: v_add_f32_e32 v19, -1.0, v20
  0588: v_add_f32_e32 v26, v19, v22
  058c: image_sample v[19:20], [v29,v30], s[0:7], s[8:11] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0598: image_sample v[21:22], [v31,v32], s[0:7], s[8:11] dmask:0x3 dim:SQ_RSRC_IMG_2D
  05a4: s_waitcnt vmcnt(1)
  05a8: v_add_f32_e32 v19, -1.0, v19
  05ac: s_waitcnt vmcnt(0)
  05b0: v_add_f32_e32 v21, v19, v21
  05b4: v_add_f32_e32 v19, -1.0, v20
  05b8: v_mul_legacy_f32_e32 v20, v23, v9
  05bc: v_add_f32_e32 v22, v19, v22
  05c0: v_mul_legacy_f32_e32 v19, v24, v13
  05c4: v_fmac_f32_e32 v20, v25, v14
  05c8: v_fmac_f32_e32 v19, v26, v15
  05cc: v_fmac_f32_e32 v20, v21, v16
  05d0: v_fmac_f32_e32 v19, v22, v17
L_05d4:
  05d4: s_mov_b64 exec, s[68:69]
  05d8: s_buffer_load_dwordx2 s[2:3], s[44:47], 0xb60
  05e0: s_mov_b64 s[8:9], exec
  05e4: s_waitcnt lgkmcnt(0)
  05e8: v_sub_f32_e64 v9, s3, s2
  05f0: v_rcp_f32_e32 v15, v9
  05f4: v_and_b32_e32 v13, 0x7fffffff, v15
  05fc: v_cmp_class_f32_e64 s[0:1], v15, 0x204
  0608: v_cndmask_b32_e64 v15, v15, v13, s[0:1]
  0610: v_subrev_f32_e32 v13, s2, v18
  0614: v_mul_legacy_f32_e64 v9, v15, v13 clamp
  061c: v_cmpx_lt_f32_e32 0, v9
  0620: s_cbranch_execz 35                                   ; -> L_06b0
  0624: s_and_saveexec_b64 s[10:11], s[78:79]
  0628: s_cbranch_execz 33                                   ; -> L_06b0
  062c: s_load_dwordx8 s[0:7], s[76:77], 0x140
  0634: s_buffer_load_dword s68, s[60:63], 0x614
  063c: v_mul_legacy_f32_e32 v13, s71, v9
  0640: v_add_f32_e32 v3, v19, v3
  0644: v_add_f32_e32 v7, v20, v7
  0648: s_waitcnt lgkmcnt(0)
  064c: v_mul_legacy_f32_e32 v17, s68, v13
  0650: image_load v[13:16], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0658: s_waitcnt vmcnt(0)
  065c: v_fma_f32 v18, s50, v13, -v20
  0664: v_fma_f32 v19, s51, v14, -v19
  066c: v_fma_f32 v18, s48, v18, -v13
  0674: v_fma_f32 v19, s49, v19, -v14
  067c: v_fmac_f32_e32 v13, v17, v18
  0680: v_fmac_f32_e32 v14, v17, v19
  0684: image_store v[13:16], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  068c: v_nop
  0690: s_buffer_load_dwordx4 s[0:3], s[64:67], 0xb0
  0698: s_waitcnt lgkmcnt(0)
  069c: v_mul_legacy_f32_e32 v12, s1, v12
  06a0: v_fmac_f32_e32 v12, s0, v10
  06a4: v_fmac_f32_e64 v12, v11, s2 clamp
  06ac: v_max_f32_e32 v2, v2, v12
L_06b0:
  06b0: s_mov_b64 exec, s[74:75]
  06b4: s_and_b64 exec, exec, s[78:79]
  06b8: s_buffer_load_dword s0, s[60:63], 0x5f0
  06c0: v_lshlrev_b32_e32 v10, 7, v1
  06c4: v_and_b32_e32 v11, 0x7f, v0
  06cc: s_mov_b32 s10, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  06d4: s_mov_b32 s9, 0xc00000
  06dc: s_movk_i32 s8, 0x92
  06e0: v_and_b32_e32 v10, 0x3f80, v10
  06e8: s_mov_b32 s11, 0
  06ec: s_waitcnt lgkmcnt(0)
  06f0: s_lshl_b32 s0, s0, 14
  06f4: s_and_b32 s0, s0, 0x1c000
  06fc: v_or3_b32 v10, v10, v11, s0
  0704: s_buffer_load_dword s0, s[44:47], 0x9cc
  070c: buffer_load_format_x v10, v10, s[56:59], 0 idxen
  0714: s_waitcnt vmcnt(0)
  0718: v_cvt_f32_ubyte0_e32 v11, v10
  071c: v_cvt_f32_ubyte1_e32 v10, v10
  0720: v_add_f32_e32 v11, 0.5, v11
  0724: v_add_f32_e32 v10, 0.5, v10
  0728: v_fma_f32 v11, 0x3b800000, v11, -0.5                 ; 0x3b800000=0.00390625f
  0734: v_fma_f32 v10, 0x3b800000, v10, -0.5                 ; 0x3b800000=0.00390625f
  0740: v_mul_legacy_f32_e32 v14, s50, v11
  0744: v_mul_legacy_f32_e32 v10, s51, v10
  0748: s_waitcnt lgkmcnt(0)
  074c: v_fma_f32 v16, s0, v14, v7
  0754: v_fma_f32 v17, s0, v10, v3
  075c: image_sample_lz v[10:12], v[16:17], s[28:35], s[8:11] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0764: image_sample_lz v[13:15], v[16:17], s[36:43], s[8:11] dmask:0x7 dim:SQ_RSRC_IMG_2D
  076c: v_nop
  0770: s_xor_b64 s[32:33], vcc, -1
  0774: s_and_saveexec_b64 s[34:35], s[32:33]
  0778: s_cbranch_execz 68                                   ; -> L_088c
  077c: s_load_dwordx8 s[0:7], s[76:77], 0x100
  0784: v_subrev_f32_e32 v24, s50, v16
  0788: v_subrev_f32_e32 v28, s51, v17
  078c: s_movk_i32 s28, 0x92
  0790: s_mov_b32 s29, 0xc00000
  0798: s_brev_b32 s30, 40
  079c: s_mov_b32 s31, 0
  07a0: v_fma_f32 v29, 4.0, s50, v24
  07a8: s_waitcnt lgkmcnt(0)
  07ac: image_gather4_lz v[16:19], [v24,v28], s[0:7], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  07b8: image_gather4_lz v[20:23], [v29,v28], s[0:7], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  07c4: v_fmac_f32_e64 v28, s51, 4.0
  07cc: image_gather4_lz v[24:27], [v24,v28], s[0:7], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  07d8: s_waitcnt vmcnt(2)
  07dc: v_max3_f32 v16, v16, v17, v18
  07e4: s_waitcnt vmcnt(1)
  07e8: v_max3_f32 v20, v20, v21, v22
  07f0: v_max_f32_e32 v30, v16, v19
  07f4: image_gather4_lz v[16:19], [v29,v28], s[0:7], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0800: v_nop
  0804: s_load_dwordx8 s[0:7], s[76:77], 0x80
  080c: v_max_f32_e32 v20, v20, v23
  0810: s_waitcnt vmcnt(1)
  0814: v_max3_f32 v21, v24, v25, v26
  081c: s_waitcnt lgkmcnt(0)
  0820: image_sample_lz v28, [v7,v3], s[0:7], s[8:11] dmask:0x1 dim:SQ_RSRC_IMG_2D
  082c: v_nop
  0830: s_buffer_load_dwordx2 s[0:1], s[52:55], 8
  0838: s_waitcnt vmcnt(1)
  083c: v_max3_f32 v16, v16, v17, v18
  0844: v_max3_f32 v17, v30, 0, v20
  084c: v_max_f32_e32 v18, v21, v27
  0850: v_max_f32_e32 v16, v16, v19
  0854: v_max3_f32 v16, v17, v18, v16
  085c: s_waitcnt lgkmcnt(0)
  0860: v_add_f32_e64 v17, s1, 1.0
  0868: v_sub_f32_e32 v16, v17, v16
  086c: v_rcp_f32_e32 v23, v16
  0870: s_waitcnt vmcnt(0)
  0874: v_sub_f32_e32 v19, v8, v28
  0878: v_fma_f32 v16, s0, v23, -v28
  0880: v_min_f32_e64 v8, v19, v16 clamp div:2
  0888: v_mul_legacy_f32_e32 v2, v8, v2
L_088c:
  088c: s_mov_b64 exec, s[34:35]
  0890: s_buffer_load_dword s0, s[44:47], 0xb28
  0898: v_mov_b32_e32 v17, 0
  089c: v_mov_b32_e32 v18, v17
  08a0: v_mov_b32_e32 v19, v17
  08a4: s_waitcnt lgkmcnt(0)
  08a8: v_sub_f32_e64 v8, 1.0, s0
  08b0: v_rcp_f32_e32 v23, v8
  08b4: v_and_b32_e32 v16, 0x7fffffff, v23
  08bc: v_cmp_class_f32_e64 vcc, v23, 0x204
  08c8: v_cndmask_b32_e32 v23, v23, v16, vcc
  08cc: v_subrev_f32_e32 v16, s0, v2
  08d0: v_mul_legacy_f32_e64 v8, v23, v16 clamp
  08d8: v_rcp_f32_e32 v16, s0
  08dc: s_waitcnt vmcnt(0)
  08e0: v_sub_f32_e32 v23, v13, v4
  08e4: v_and_b32_e32 v21, 0x7fffffff, v16
  08ec: v_cmp_class_f32_e64 vcc, v16, 0x204
  08f8: v_cndmask_b32_e32 v16, v16, v21, vcc
  08fc: v_cmp_lt_f32_e32 vcc, 0, v9
  0900: v_mul_legacy_f32_e64 v16, v16, v2 clamp
  0908: s_and_b64 s[4:5], vcc, s[32:33]
  090c: v_fmac_f32_e32 v4, v16, v23
  0910: v_sub_f32_e32 v23, v10, v4
  0914: v_fmac_f32_e32 v4, v8, v23
  0918: v_sub_f32_e32 v23, v14, v5
  091c: v_fmac_f32_e32 v5, v16, v23
  0920: v_sub_f32_e32 v23, v11, v5
  0924: v_fmac_f32_e32 v5, v8, v23
  0928: v_sub_f32_e32 v23, v15, v6
  092c: v_fmac_f32_e32 v6, v16, v23
  0930: v_sub_f32_e32 v23, v12, v6
  0934: v_fmac_f32_e32 v6, v8, v23
  0938: s_and_saveexec_b64 s[6:7], s[4:5]
  093c: s_cbranch_execz 0x91                                 ; -> L_0b84
  0940: v_mul_legacy_f32_e64 v17, s48, 0.5
  0948: s_movk_i32 s0, 0x92
  094c: s_mov_b32 s1, 0xc00000
  0954: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  095c: s_mov_b32 s3, 0
  0960: v_fma_f32 v18, v17, v7, -0.5
  0968: v_floor_f32_e32 v20, v18
  096c: v_add_f32_e32 v18, 0.5, v20
  0970: v_fma_f32 v7, v17, v7, -v18
  0978: v_rcp_f32_e32 v17, v17
  097c: v_mul_legacy_f32_e32 v19, v7, v7
  0980: v_fma_f32 v21, v7, v7, -v7
  0988: v_mul_legacy_f32_e32 v22, 0.5, v7
  098c: v_fma_f32 v23, v7, v19, v7 div:2
  0994: v_mul_legacy_f32_e32 v24, v19, v7
  0998: v_mul_legacy_f32_e32 v19, 0x40200000, v19            ; 0x40200000=2.5f
  09a0: v_fma_f32 v25, -v22, v21, 1.0
  09a8: v_readfirstlane_b32 s8, v17
  09ac: v_fma_f32 v7, v7, v7, -v23
  09b4: v_mul_legacy_f32_e64 v23, s49, 0.5
  09bc: v_fma_f32 v19, 0x3fc00000, v24, -v19                 ; 0x3fc00000=1.5f
  09c8: v_sub_f32_e32 v24, v25, v7
  09cc: v_fma_f32 v26, v23, v3, -0.5
  09d4: v_add_f32_e32 v19, 1.0, v19
  09d8: v_rcp_f32_e32 v25, v23
  09dc: v_floor_f32_e32 v26, v26
  09e0: v_sub_f32_e32 v19, v24, v19
  09e4: v_rcp_f32_e32 v27, v24
  09e8: v_add_f32_e32 v17, -0.5, v26
  09ec: v_readfirstlane_b32 s9, v25
  09f0: v_fmac_f32_e32 v18, v19, v27
  09f4: v_mul_legacy_f32_e32 v19, s9, v17
  09f8: v_add_f32_e32 v27, 0.5, v26
  09fc: v_mul_legacy_f32_e32 v25, s8, v18
  0a00: v_fma_f32 v3, v23, v3, -v27
  0a08: image_sample_lz v[17:19], [v25,v19], s[20:27], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0a14: v_mul_legacy_f32_e32 v23, v3, v3
  0a18: v_fma_f32 v28, v3, v23, v3 div:2
  0a20: v_fma_f32 v28, v3, v3, -v28
  0a28: v_mul_legacy_f32_e32 v29, v24, v28
  0a2c: s_waitcnt vmcnt(0)
  0a30: v_mul_legacy_f32_e32 v30, v17, v29
  0a34: v_mul_legacy_f32_e32 v31, v18, v29
  0a38: v_mul_legacy_f32_e32 v17, v23, v3
  0a3c: v_mul_legacy_f32_e32 v18, 0x40200000, v23            ; 0x40200000=2.5f
  0a44: v_fma_f32 v23, v3, v3, -v3
  0a4c: v_mul_legacy_f32_e32 v3, 0.5, v3
  0a50: v_mul_legacy_f32_e32 v29, v19, v29
  0a54: v_fma_f32 v17, 0x3fc00000, v17, -v18                 ; 0x3fc00000=1.5f
  0a60: v_fma_f32 v18, -v3, v23, 1.0
  0a68: v_mul_legacy_f32_e32 v3, v3, v23
  0a6c: v_add_f32_e32 v17, 1.0, v17
  0a70: v_sub_f32_e32 v32, v18, v28
  0a74: v_rcp_f32_e32 v18, v32
  0a78: v_sub_f32_e32 v17, v32, v17
  0a7c: v_mul_legacy_f32_e32 v7, v32, v7
  0a80: v_mul_legacy_f32_e32 v33, v24, v32
  0a84: v_fmac_f32_e32 v27, v17, v18
  0a88: v_add_f32_e32 v17, -0.5, v20
  0a8c: v_mul_legacy_f32_e32 v27, s9, v27
  0a90: v_mul_legacy_f32_e32 v17, s8, v17
  0a94: image_sample_lz v[17:19], [v17,v27], s[20:27], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0aa0: s_waitcnt vmcnt(0)
  0aa4: v_fmac_f32_e32 v30, v17, v7
  0aa8: v_fmac_f32_e32 v31, v18, v7
  0aac: v_fmac_f32_e32 v29, v19, v7
  0ab0: image_sample_lz v[17:19], [v25,v27], s[20:27], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0abc: v_fmac_f32_e32 v7, v24, v28
  0ac0: v_fmac_f32_e32 v7, v24, v32
  0ac4: s_waitcnt vmcnt(0)
  0ac8: v_fmac_f32_e32 v30, v17, v33
  0acc: v_add_f32_e32 v17, 0x40200000, v20                   ; 0x40200000=2.5f
  0ad4: v_fmac_f32_e32 v31, v18, v33
  0ad8: v_add_f32_e32 v18, 0x40200000, v26                   ; 0x40200000=2.5f
  0ae0: v_fmac_f32_e32 v29, v19, v33
  0ae4: v_mul_legacy_f32_e32 v33, v22, v21
  0ae8: v_mul_legacy_f32_e32 v17, s8, v17
  0aec: v_mul_legacy_f32_e32 v20, s9, v18
  0af0: v_fmac_f32_e32 v7, v32, v33
  0af4: image_sample_lz v[17:19], [v17,v27], s[20:27], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0b00: v_mul_legacy_f32_e32 v23, v32, v33
  0b04: image_sample_lz v[20:22], [v25,v20], s[20:27], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0b10: v_fmac_f32_e32 v7, v24, v3
  0b14: v_mul_legacy_f32_e32 v3, v24, v3
  0b18: v_rcp_f32_e32 v7, v7
  0b1c: s_waitcnt vmcnt(1)
  0b20: v_fmac_f32_e32 v30, v17, v23
  0b24: v_fmac_f32_e32 v31, v18, v23
  0b28: v_fmac_f32_e32 v29, v19, v23
  0b2c: s_waitcnt vmcnt(0)
  0b30: v_fmac_f32_e32 v30, v20, v3
  0b34: v_fmac_f32_e32 v31, v21, v3
  0b38: v_fmac_f32_e32 v29, v22, v3
  0b3c: v_mul_legacy_f32_e32 v3, v30, v7
  0b40: v_mul_legacy_f32_e32 v17, v31, v7
  0b44: v_mul_legacy_f32_e32 v7, v29, v7
  0b48: v_max_f32_e32 v19, 0, v3
  0b4c: v_max_f32_e32 v18, 0, v17
  0b50: v_max_f32_e32 v17, 0, v7
  0b54: v_sub_f32_e32 v3, v4, v19
  0b58: v_sub_f32_e32 v21, v19, v4
  0b5c: v_sub_f32_e32 v7, v5, v18
  0b60: v_sub_f32_e32 v22, v18, v5
  0b64: v_sub_f32_e32 v20, v6, v17
  0b68: v_sub_f32_e32 v23, v17, v6
  0b6c: v_fmac_f32_e32 v21, v3, v2
  0b70: v_fmac_f32_e32 v22, v7, v2
  0b74: v_fmac_f32_e32 v23, v20, v2
  0b78: v_fmac_f32_e32 v4, v21, v9
  0b7c: v_fmac_f32_e32 v5, v22, v9
  0b80: v_fmac_f32_e32 v6, v23, v9
L_0b84:
  0b84: s_mov_b64 exec, s[6:7]
  0b88: image_load v7, v[0:1], s[12:19] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  0b90: v_or_b32_e32 v2, v1, v0
  0b94: v_and_b32_e32 v2, 1, v2
  0b98: s_waitcnt vmcnt(0)
  0b9c: image_store v[4:7], v[0:1], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0ba4: v_cmpx_eq_u32_e32 0, v2
  0ba8: s_cbranch_execz 41                                   ; -> L_0c50
  0bac: v_lshrrev_b32_e32 v0, 1, v0
  0bb0: v_lshrrev_b32_e32 v1, 1, v1
  0bb4: s_nop 0
  0bb8: image_load v[2:4], v[0:1], s[20:27] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0bc0: s_waitcnt vmcnt(0)
  0bc4: v_sub_f32_e32 v5, v13, v2
  0bc8: v_sub_f32_e32 v6, v14, v3
  0bcc: v_sub_f32_e32 v7, v15, v4
  0bd0: v_fma_f32 v20, v16, v5, v2
  0bd8: v_fma_f32 v21, v16, v6, v3
  0be0: v_fma_f32 v22, v16, v7, v4
  0be8: v_sub_f32_e32 v5, v10, v20
  0bec: v_sub_f32_e32 v6, v11, v21
  0bf0: v_sub_f32_e32 v7, v12, v22
  0bf4: v_fmac_f32_e32 v20, v8, v5
  0bf8: v_fmac_f32_e32 v21, v8, v6
  0bfc: v_fmac_f32_e32 v22, v8, v7
  0c00: s_and_saveexec_b64 s[0:1], s[4:5]
  0c04: v_sub_f32_e32 v3, v19, v20
  0c08: v_sub_f32_e32 v6, v18, v21
  0c0c: v_sub_f32_e32 v7, v17, v22
  0c10: v_fmac_f32_e32 v20, v3, v9
  0c14: v_fmac_f32_e32 v21, v6, v9
  0c18: v_fmac_f32_e32 v22, v7, v9
  0c1c: s_mov_b64 exec, s[0:1]
  0c20: s_buffer_load_dword s0, s[44:47], 0x96c
  0c28: s_waitcnt lgkmcnt(0)
  0c2c: s_and_b32 s0, s0, 32
  0c30: s_cmp_eq_u32 s0, 0
  0c34: s_cbranch_scc0 7                                     ; -> L_0c54
  0c38: s_load_dwordx8 s[0:7], s[76:77], 0x120
  0c40: v_mov_b32_e32 v23, 0
  0c44: s_waitcnt lgkmcnt(0)
  0c48: image_store v[20:23], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0c50:
  0c50: s_endpgm
L_0c54:
  0c54: v_med3_f32 v2, v20, 0, 0x477f8000                    ; 0x477f8000=65408f
  0c60: v_med3_f32 v3, v21, 0, 0x477f8000                    ; 0x477f8000=65408f
  0c6c: v_med3_f32 v4, v22, 0, 0x477f8000                    ; 0x477f8000=65408f
  0c78: s_load_dwordx8 s[0:7], s[76:77], 0x180
  0c80: v_max3_f32 v5, 0x37800000, v2, v3                    ; 0x37800000=1.525879e-05f
  0c8c: v_max_f32_e32 v5, v5, v4
  0c90: v_add_nc_u32_e32 v5, 0x7804000, v5
  0c98: v_and_b32_e32 v5, 0x7f800000, v5
  0ca0: v_add_f32_e32 v2, v5, v2
  0ca4: v_add_f32_e32 v3, v5, v3
  0ca8: v_add_f32_e32 v4, v5, v4
  0cac: v_lshl_add_u32 v6, v5, 4, 0x10000000                 ; 0x10000000=f16(0,0.00048828)
  0cb8: v_and_b32_e32 v2, 0x1ff, v2
  0cc0: v_lshlrev_b32_e32 v7, 9, v3
  0cc4: v_mov_b32_e32 v3, 0
  0cc8: v_lshl_or_b32 v5, v4, 18, v6
  0cd0: v_mov_b32_e32 v4, 0
  0cd4: v_or3_b32 v2, v5, v7, v2
  0cdc: v_mov_b32_e32 v5, 0
  0ce0: s_waitcnt lgkmcnt(0)
  0ce4: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0cec: s_endpgm
