; ============================================================================
; SHADER: shadowmask:CS_DenoiseShadowMaskPoissonDiscPacked_e4fc30f2_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x258c (9252B, header) | INSNS: 1759 | BAD: 0 | CONST_POOL: 64B
; ----------------------------------------------------------------------------
; USED RESOURCES (15 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c0 (192) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x370 (880) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x490 (1168) reg=116 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x590 (1424) reg=  5 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=371 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=365 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=377 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=369 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=366 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=370 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=378 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 48 stride=12 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 44 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=114 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=319 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=158 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=382 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=343 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=371 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=365 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=377 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=369 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=366 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=378 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=370 tbl_off=0x030
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s92, s5
  0008: s_mov_b32 s93, 0
  000c: v_lshrrev_b32_e32 v3, 2, v0
  0010: s_load_dwordx4 s[0:3], s[92:93], 0x100
  0018: s_mov_b32 s5, 0
  001c: s_load_dwordx8 s[8:15], s[92:93], 0x120
  0024: s_load_dwordx8 s[16:23], s[92:93], 0xe0
  002c: v_lshl_add_u32 v3, s7, 1, v3
  0034: s_load_dwordx8 s[24:31], s[92:93], 96
  003c: s_load_dwordx8 s[56:63], s[92:93], 32
  0044: s_load_dwordx8 s[64:71], s[92:93], 0xc0
  004c: s_load_dwordx8 s[48:55], s[92:93], 0x80
  0054: s_load_dwordx8 s[72:79], s[92:93], 0xa0
  005c: s_load_dwordx8 s[32:39], s[92:93], 64
  0064: s_load_dwordx8 s[40:47], s[4:5], 0xdc0
  006c: s_load_dwordx4 s[80:83], s[92:93], null
  0074: s_load_dwordx4 s[84:87], s[4:5], 0x300
  007c: s_load_dwordx4 s[88:91], s[4:5], 0x1640
  0084: v_and_b32_e32 v2, 3, v0
  0088: s_waitcnt lgkmcnt(0)
  008c: buffer_load_dwordx2 v[3:4], v3, s[0:3], 0 idxen
  0094: v_lshlrev_b32_e32 v5, 1, v2
  0098: s_buffer_load_dword s94, s[88:91], 80
  00a0: s_buffer_load_dword s97, s[88:91], 0x88
  00a8: s_waitcnt vmcnt(0)
  00ac: v_bfe_u32 v9, v3, 0, 14
  00b4: v_bfe_u32 v10, v3, 14, 10
  00bc: v_bfe_u32 v3, v4, 16, 16
  00c4: v_lshlrev_b32_e32 v4, 3, v4
  00c8: image_load v15, v[9:10], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00d0: image_load v8, v[9:10], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00d8: v_and_or_b32 v6, v4, 0x7fff8, v5
  00e4: v_lshl_add_u32 v5, v3, 3, v1
  00ec: image_load v12, v[9:10], s[64:71] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00f4: image_load v3, v[9:10], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00fc: image_load v11, v[9:10], s[72:79] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0104: s_waitcnt lgkmcnt(0)
  0108: v_cvt_f32_u32_e32 v4, s94
  010c: v_rcp_iflag_f32_e32 v4, v4
  0110: v_mul_legacy_f32_e32 v4, 0x4f7ffffe, v4
  0118: v_cvt_u32_f32_e32 v4, v4
  011c: v_readfirstlane_b32 s76, v4
  0120: s_waitcnt vmcnt(4)
  0124: v_cmp_gt_u32_e64 s[0:1], 0x100, v15
  0130: s_waitcnt vmcnt(1)
  0134: v_lshrrev_b32_e32 v3, 2, v3
  0138: v_and_b32_e32 v3, 1, v3
  013c: v_cmp_eq_u32_e32 vcc, 1, v3
  0140: v_add_nc_u32_e32 v3, 0xffffff00, v12
  0148: s_and_b64 s[2:3], vcc, s[0:1]
  014c: s_lshl_b32 s0, s97, 2
  0150: s_andn2_b32 s95, 4, s0
  0154: s_sub_i32 s0, 0, s94
  0158: s_add_i32 s95, s95, 4
  015c: s_mul_i32 s78, s0, s76
  0160: s_mov_b64 s[0:1], exec
  0164: s_mul_hi_u32 s78, s76, s78
  0168: s_add_i32 s96, s76, s78
  016c: v_mul_hi_u32 v4, v3, s96
  0174: v_mul_lo_u32 v14, v4, s94
  017c: v_add_nc_u32_e32 v13, 1, v4
  0180: v_sub_nc_u32_e32 v7, v3, v14
  0184: v_cmp_le_u32_e32 vcc, s94, v7
  0188: v_cndmask_b32_e32 v4, v4, v13, vcc
  018c: v_subrev_nc_u32_e32 v13, s94, v7
  0190: v_cndmask_b32_e32 v7, v7, v13, vcc
  0194: v_mov_b32_e32 v13, 0
  0198: v_cmp_le_u32_e32 vcc, s94, v7
  019c: v_add_nc_u32_e32 v7, 1, v4
  01a0: v_cndmask_b32_e32 v7, v4, v7, vcc
  01a4: v_mul_lo_u32 v4, v7, s94
  01ac: v_sub_nc_u32_e32 v3, v3, v4
  01b0: v_mul_lo_u32 v4, s95, v3
  01b8: v_lshlrev_b32_e32 v3, 3, v7
  01bc: v_mov_b32_e32 v7, v13
  01c0: v_cmpx_ne_u32_e32 -1, v12
  01c4: s_cbranch_execz 34                                   ; -> L_0250
  01c8: s_nop 0
  01cc: s_nop 0
  01d0: s_nop 0
  01d4: image_load v13, v[9:10], s[56:63] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  01dc: s_and_b32 s6, 1, s97
  01e0: v_cvt_f32_u32_e32 v14, v12
  01e4: s_cmp_eq_u32 s6, 1
  01e8: s_mov_b32 s6, 0x41700000                             ; 0x41700000=15f
  01f0: s_cselect_b32 s6, s6, 0x437f0000                     ; 0x437f0000=255f
  01f8: v_rcp_f32_e32 v7, s6
  01fc: s_mov_b64 s[6:7], exec
  0200: v_mul_legacy_f32_e32 v7, v14, v7
  0204: s_waitcnt vmcnt(0)
  0208: v_cvt_f32_u32_e32 v13, v13
  020c: v_cmpx_lt_u32_e32 0xff, v12
  0214: s_cbranch_execz 14                                   ; -> L_0250
  0218: v_or_b32_e32 v12, v4, v2
  021c: v_add_nc_u32_e32 v13, v3, v1
  0220: s_nop 0
  0224: image_load v7, v[12:13], s[48:55] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  022c: s_waitcnt vmcnt(0)
  0230: v_and_b32_e32 v12, 63, v7
  0234: v_bfe_u32 v7, v7, 6, 2
  023c: v_cvt_f32_ubyte0_e32 v12, v12
  0240: v_cvt_f32_ubyte0_e32 v13, v7
  0244: v_mul_legacy_f32_e32 v12, 0x3c820821, v12            ; 0x3c820821=0.01587302f
  024c: v_mul_legacy_f32_e32 v7, v12, v12
L_0250:
  0250: s_mov_b64 exec, s[0:1]
  0254: s_load_dwordx4 s[88:91], s[92:93], 0x140
  025c: s_and_saveexec_b64 s[0:1], s[2:3]
  0260: s_and_b32 s6, 1, s97
  0264: v_cvt_f32_u32_e32 v12, v15
  0268: s_cmp_eq_u32 s6, 1
  026c: s_mov_b32 s6, 0x41700000                             ; 0x41700000=15f
  0274: s_cselect_b32 s6, s6, 0x437f0000                     ; 0x437f0000=255f
  027c: v_rcp_f32_e32 v7, s6
  0280: v_mul_legacy_f32_e32 v7, v12, v7
  0284: s_mov_b64 exec, s[0:1]
  0288: s_buffer_load_dwordx2 s[0:1], s[84:87], 0x5fc
  0290: v_cvt_f32_u32_e32 v8, v8
  0294: v_cndmask_b32_e64 v8, v13, v8, s[2:3]
  029c: v_cvt_u32_f32_e32 v13, v8
  02a0: s_waitcnt lgkmcnt(0)
  02a4: v_add_nc_u32_e32 v12, s0, v6
  02a8: v_cvt_f32_u32_e32 v12, v12
  02ac: v_mul_legacy_f32_e32 v12, 0x3eaaaaab, v12            ; 0x3eaaaaab=0.3333333f
  02b4: v_fract_f32_e32 v14, v12
  02b8: v_cmp_ge_f32_e64 vcc, v12, -v12
  02c0: v_cndmask_b32_e64 v12, -v14, v14, vcc
  02c8: v_add_nc_u32_e32 v14, s1, v5
  02cc: s_mov_b64 s[0:1], exec
  02d0: v_mul_legacy_f32_e32 v12, 0x40400000, v12            ; 0x40400000=3f
  02d8: v_cvt_f32_u32_e32 v14, v14
  02dc: v_mul_legacy_f32_e32 v14, 0x3eaaaaab, v14            ; 0x3eaaaaab=0.3333333f
  02e4: v_fract_f32_e32 v16, v14
  02e8: v_cmp_ge_f32_e64 vcc, v14, -v14
  02f0: v_cndmask_b32_e64 v14, -v16, v16, vcc
  02f8: v_fmac_f32_e32 v12, 0x41100000, v14                  ; 0x41100000=9f
  0300: v_cvt_i32_f32_e32 v14, v12
  0304: v_mov_b32_e32 v12, 0x3f666666                        ; 0x3f666666=0.9f
  030c: v_cmpx_ne_u32_e32 0, v14
  0310: v_lshl_add_u32 v12, v14, 2, 28
  0318: v_and_b32_e32 v12, 28, v12
  031c: v_bfe_u32 v12, 0x18476352, v12, 4                    ; 0x18476352=f16(937,0.0020885)
  0328: v_cvt_f32_ubyte0_e32 v12, v12
  032c: v_mul_legacy_f32_e32 v12, 0x3dcccccd, v12            ; 0x3dcccccd=0.1f
  0334: s_mov_b64 exec, s[0:1]
  0338: s_load_dwordx8 s[72:79], s[4:5], 0x1240
  0340: s_mov_b32 s1, 0x3fc90da4                             ; 0x3fc90da4=1.570729f
  0348: s_waitcnt vmcnt(0)
  034c: v_cvt_f32_i32_e32 v11, v11
  0350: s_mov_b32 s0, 0x3f8e38e4                             ; 0x3f8e38e4=1.111111f
  0358: v_cmp_lt_u32_e64 s[4:5], 1, v13
  0360: v_fma_f32 v12, v12, s0, 0x3d638e39                   ; 0x3d638e39=0.05555556f
  036c: s_waitcnt lgkmcnt(0)
  0370: image_load v[16:18], [v6,v5], s[72:79] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  037c: v_nop
  0380: s_buffer_load_dwordx8 s[72:79], s[88:91], 0x80
  0388: s_waitcnt vmcnt(0)
  038c: v_mul_legacy_f32_e32 v14, 0x437f0000, v16            ; 0x437f0000=255f
  0394: v_mul_legacy_f32_e32 v16, 0x437f0000, v17            ; 0x437f0000=255f
  039c: v_mul_legacy_f32_e32 v17, 0x437f0000, v18            ; 0x437f0000=255f
  03a4: v_cvt_u32_f32_e32 v14, v14
  03a8: v_cvt_u32_f32_e32 v16, v16
  03ac: v_cvt_u32_f32_e32 v17, v17
  03b0: v_lshl_or_b32 v14, v16, 8, v14
  03b8: v_lshl_or_b32 v16, v17, 16, v14
  03c0: v_and_b32_e32 v14, 0xfff, v14
  03c8: v_bfe_u32 v16, v16, 12, 12
  03d0: v_cvt_f32_u32_e32 v14, v14
  03d4: v_cvt_f32_u32_e32 v16, v16
  03d8: v_fma_f32 v14, 0x3a000801, v14, -1.0                 ; 0x3a000801=0.0004884005f
  03e4: v_fma_f32 v16, 0x3a000801, v16, -1.0                 ; 0x3a000801=0.0004884005f
  03f0: v_sub_f32_e64 v17, 1.0, |v14|
  03f8: v_cmp_le_f32_e32 vcc, 0, v16
  03fc: v_sub_f32_e64 v17, v17, |v16|
  0404: v_max_f32_e64 v18, -v17, -v17 clamp
  040c: v_cndmask_b32_e64 v19, v18, -v18, vcc
  0414: v_cmp_le_f32_e32 vcc, 0, v14
  0418: v_add_f32_e32 v16, v19, v16
  041c: v_cndmask_b32_e64 v23, v18, -v18, vcc
  0424: v_cmp_eq_u32_e32 vcc, 0, v13
  0428: v_mul_legacy_f32_e32 v19, v16, v16
  042c: v_add_f32_e32 v21, v23, v14
  0430: v_mul_legacy_f32_e32 v23, 0x3f22f983, v11            ; 0x3f22f983=0.6366197f
  0438: v_fmac_f32_e32 v19, v21, v21
  043c: v_fmac_f32_e32 v19, v17, v17
  0440: v_rsq_f32_e32 v18, v19
  0444: v_mul_legacy_f32_e32 v16, v16, v18
  0448: v_mul_legacy_f32_e32 v14, v21, v18
  044c: v_mul_legacy_f32_e32 v17, v18, v17
  0450: s_waitcnt lgkmcnt(0)
  0454: v_mul_legacy_f32_e32 v19, s73, v16
  0458: v_mul_legacy_f32_e32 v16, s77, v16
  045c: v_fmac_f32_e32 v19, s72, v14
  0460: v_fmac_f32_e32 v16, s76, v14
  0464: v_fmac_f32_e32 v19, s74, v17
  0468: v_fmac_f32_e32 v16, s78, v17
  046c: v_sub_f32_e64 v18, 1.0, |v19|
  0474: v_sub_f32_e64 v20, 1.0, |v16|
  047c: v_mul_legacy_f32_e64 v14, |v19|, |v19|
  0484: v_fma_f32 v17, 0xbe593484, |v19|, s1                 ; 0xbe593484=-0.2121144f
  0490: v_mul_legacy_f32_e64 v21, |v16|, |v16|
  0498: v_fma_f32 v22, 0xbe593484, |v16|, s1                 ; 0xbe593484=-0.2121144f
  04a4: v_sqrt_f32_e32 v18, v18
  04a8: v_mul_legacy_f32_e64 v19, 0x3c996e30, |v19|          ; 0x3c996e30=0.0187293f
  04b4: v_fmac_f32_e32 v17, 0x3d981627, v14                  ; 0x3d981627=0.074261f
  04bc: v_mul_legacy_f32_e64 v16, 0x3c996e30, |v16|          ; 0x3c996e30=0.0187293f
  04c8: v_fmac_f32_e32 v22, 0x3d981627, v21                  ; 0x3d981627=0.074261f
  04d0: v_sqrt_f32_e32 v20, v20
  04d4: v_fmac_f32_e64 v17, -v19, v14
  04dc: v_fmac_f32_e64 v22, -v16, v21
  04e4: v_mul_legacy_f32_e32 v14, v23, v18
  04e8: v_mul_legacy_f32_e32 v18, 0.15915494, v12
  04ec: v_mul_legacy_f32_e32 v16, v23, v20
  04f0: v_mul_legacy_f32_e32 v20, v14, v17
  04f4: v_fma_f32 v14, v17, -v14, v11
  04fc: v_trunc_f32_e32 v17, v18
  0500: v_mul_legacy_f32_e32 v19, v16, v22
  0504: v_fma_f32 v16, v22, -v16, v11
  050c: v_fmac_f32_e32 v20, 0x3e800000, v14                  ; 0x3e800000=0.25f
  0514: v_fma_f32 v12, v12, 0.15915494, -v17
  051c: v_mov_b32_e32 v14, 1.0
  0520: v_fmac_f32_e32 v19, 0x3e800000, v16                  ; 0x3e800000=0.25f
  0528: v_cos_f32_e32 v21, v12
  052c: v_max_f32_e32 v18, v20, v19
  0530: v_sin_f32_e32 v22, v12
  0534: v_cvt_f32_u32_e32 v12, v13
  0538: v_cmp_lt_f32_e64 s[0:1], 0x40400000, v18             ; 0x40400000=3f
  0544: s_or_b64 s[72:73], vcc, s[0:1]
  0548: s_xor_b64 s[6:7], s[72:73], -1
  054c: s_or_b64 s[0:1], s[4:5], s[6:7]
  0550: s_and_saveexec_b64 s[4:5], s[6:7]
  0554: v_mul_legacy_f32_e32 v13, v20, v20
  0558: v_mul_legacy_f32_e32 v14, v19, v19
  055c: v_mul_legacy_f32_e32 v13, 0xbf8a7fac, v13            ; 0xbf8a7fac=-1.082021f
  0564: v_mul_legacy_f32_e32 v14, 0xbf8a7fac, v14            ; 0xbf8a7fac=-1.082021f
  056c: v_exp_f32_e32 v13, v13
  0570: v_exp_f32_e32 v14, v14
  0574: v_sub_f32_e32 v13, 1.0, v13
  0578: v_sub_f32_e32 v14, 1.0, v14
  057c: v_max_f32_e32 v13, 0, v13
  0580: v_max_f32_e32 v14, 0, v14
  0584: v_mul_legacy_f32_e32 v14, v14, v13
  0588: s_mov_b64 exec, s[4:5]
  058c: image_load v23, [v6,v5], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0598: s_buffer_load_dwordx2 s[6:7], s[80:83], 8
  05a0: v_cvt_u32_f32_e32 v16, v11
  05a4: s_mov_b64 s[4:5], exec
  05a8: s_waitcnt lgkmcnt(0)
  05ac: v_add_f32_e64 v17, s7, 1.0
  05b4: s_waitcnt vmcnt(0)
  05b8: v_sub_f32_e32 v13, v17, v23
  05bc: v_rcp_f32_e32 v13, v13
  05c0: v_mul_legacy_f32_e64 v13, |s6|, |v13|
  05c8: v_cmpx_eq_u32_e32 0, v16
  05cc: s_cbranch_execz 37                                   ; -> L_0664
  05d0: s_and_saveexec_b64 s[2:3], s[2:3]
  05d4: s_and_b32 s7, 1, s97
  05d8: v_cvt_f32_u32_e32 v6, v15
  05dc: s_cmp_eq_u32 s7, 1
  05e0: s_mov_b32 s7, 0x41700000                             ; 0x41700000=15f
  05e8: s_cselect_b32 s7, s7, 0x437f0000                     ; 0x437f0000=255f
  05f0: v_rcp_f32_e32 v5, s7
  05f4: v_mul_legacy_f32_e32 v7, v6, v5
  05f8: s_mov_b64 exec, s[2:3]
  05fc: v_sqrt_f32_e32 v5, v7
  0600: v_add_f32_e32 v6, 0.5, v8
  0604: v_lshlrev_b32_e32 v8, 3, v0
  0608: v_cvt_f16_f32_e32 v7, v7
  060c: v_cvt_f16_f32_sdwa v7, v13 dst_sel:WORD_1 dst_unused:UNUSED_PRESERVE src0_sel:DWORD
  0614: v_add_nc_u32_e32 v9, v3, v1
  0618: v_cvt_u32_f32_e32 v6, v6
  061c: v_fma_f32 v5, 0x427c0000, v5, 0.5                    ; 0x427c0000=63f
  0628: v_min_u32_e32 v6, 3, v6
  062c: v_cvt_u32_f32_e32 v5, v5
  0630: v_lshl_or_b32 v0, v6, 6, v5
  0638: v_add_lshl_u32 v5, v1, v8, 2
  0640: v_or_b32_e32 v8, v4, v2
  0644: v_mov_b32_e32 v3, v0
  0648: v_mov_b32_e32 v2, v0
  064c: v_mov_b32_e32 v1, v0
  0650: ds_write_b32 v5, v7
  0658: image_store v[0:3], v[8:9], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0660: s_waitcnt lgkmcnt(0)
L_0664:
  0664: s_andn2_b64 exec, s[4:5], exec
  0668: s_cbranch_execz 0x76c                                ; -> L_241c
  066c: v_mul_legacy_f32_e32 v16, v14, v7
  0670: v_mul_legacy_f32_e32 v15, v14, v8
  0674: v_mul_legacy_f32_e32 v18, 0x3a23d70a, v18            ; 0x3a23d70a=0.000625f
  067c: s_and_saveexec_b64 s[2:3], s[72:73]
  0680: s_cbranch_execz 17                                   ; -> L_06c8
  0684: v_mul_legacy_f32_e32 v23, 0x3ea05016, v21            ; 0x3ea05016=0.313111f
  068c: v_mul_legacy_f32_e32 v24, 0x3dcf8dae, v21            ; 0x3dcf8dae=0.1013445f
  0694: v_fmac_f32_e32 v23, 0x3dcf8dae, v22                  ; 0x3dcf8dae=0.1013445f
  069c: v_fma_f32 v24, 0x3ea05016, v22, -v24                 ; 0x3ea05016=0.313111f
  06a8: v_mul_legacy_f32_e32 v25, v20, v23
  06ac: v_mul_legacy_f32_e32 v24, v19, v24
  06b0: v_mov_b32_e32 v23, 0x3f455977                        ; 0x3f455977=0.7708964f
  06b8: v_cvt_i32_f32_e32 v25, v25
  06bc: v_cvt_i32_f32_e32 v26, v24
  06c0: v_mov_b32_e32 v24, 0x3ea88046                        ; 0x3ea88046=0.3291036f
L_06c8:
  06c8: s_andn2_b64 exec, s[2:3], exec
  06cc: s_cbranch_execz 17                                   ; -> L_0714
  06d0: v_mul_legacy_f32_e32 v23, v20, v20
  06d4: v_mul_legacy_f32_e32 v24, v19, v19
  06d8: v_mov_b32_e32 v25, -2
  06dc: v_mul_legacy_f32_e32 v23, 0xbf8a7fac, v23            ; 0xbf8a7fac=-1.082021f
  06e4: v_mul_legacy_f32_e32 v24, 0xbf8a7fac, v24            ; 0xbf8a7fac=-1.082021f
  06ec: v_exp_f32_e32 v23, v23
  06f0: v_exp_f32_e32 v24, v24
  06f4: v_sub_f32_e32 v23, 0x3d4bed88, v23                   ; 0x3d4bed88=0.04978707f
  06fc: v_sub_f32_e32 v24, 1.0, v24
  0700: v_max_f32_e32 v23, 0, v23
  0704: v_max_f32_e32 v26, 0, v24
  0708: v_mov_b32_e32 v24, 1.0
  070c: v_mul_legacy_f32_e32 v23, v26, v23
  0710: v_mov_b32_e32 v26, 0
L_0714:
  0714: s_mov_b64 exec, s[2:3]
  0718: v_add_nc_u32_e32 v27, v25, v2
  071c: v_add_nc_u32_e32 v28, v26, v1
  0720: s_mov_b64 s[2:3], exec
  0724: v_cmpx_lt_i32_e32 7, v27
  0728: v_ashrrev_i32_e32 v29, 31, v27
  072c: v_lshrrev_b32_e32 v29, 29, v29
  0730: v_add_nc_u32_e32 v29, v27, v29
  0734: v_and_b32_e32 v30, -8, v29
  0738: v_ashrrev_i32_e32 v29, 3, v29
  073c: v_sub_nc_u32_e32 v27, v27, v30
  0740: s_andn2_b64 exec, s[2:3], exec
  0744: s_cbranch_execz 12                                   ; -> L_0778
  0748: v_mov_b32_e32 v29, 0
  074c: s_mov_b64 s[4:5], exec
  0750: v_cmpx_gt_i32_e32 0, v27
  0754: v_add_nc_u32_e32 v27, 1, v27
  0758: v_ashrrev_i32_e32 v29, 31, v27
  075c: v_lshrrev_b32_e32 v29, 29, v29
  0760: v_add_nc_u32_e32 v29, v27, v29
  0764: v_and_b32_e32 v30, -8, v29
  0768: v_ashrrev_i32_e32 v29, 3, v29
  076c: v_sub_nc_u32_e32 v27, v27, v30
  0770: v_add_nc_u32_e32 v29, -1, v29
  0774: v_add_nc_u32_e32 v27, 7, v27
L_0778:
  0778: s_mov_b64 exec, s[2:3]
  077c: s_mov_b64 s[2:3], exec
  0780: v_cmpx_lt_i32_e32 7, v28
  0784: v_ashrrev_i32_e32 v30, 31, v28
  0788: v_lshrrev_b32_e32 v30, 29, v30
  078c: v_add_nc_u32_e32 v30, v28, v30
  0790: v_and_b32_e32 v31, -8, v30
  0794: v_ashrrev_i32_e32 v30, 3, v30
  0798: v_sub_nc_u32_e32 v28, v28, v31
  079c: s_andn2_b64 exec, s[2:3], exec
  07a0: s_cbranch_execz 12                                   ; -> L_07d4
  07a4: v_mov_b32_e32 v30, 0
  07a8: s_mov_b64 s[4:5], exec
  07ac: v_cmpx_gt_i32_e32 0, v28
  07b0: v_add_nc_u32_e32 v28, 1, v28
  07b4: v_ashrrev_i32_e32 v30, 31, v28
  07b8: v_lshrrev_b32_e32 v30, 29, v30
  07bc: v_add_nc_u32_e32 v30, v28, v30
  07c0: v_and_b32_e32 v31, -8, v30
  07c4: v_ashrrev_i32_e32 v30, 3, v30
  07c8: v_sub_nc_u32_e32 v28, v28, v31
  07cc: v_add_nc_u32_e32 v30, -1, v30
  07d0: v_add_nc_u32_e32 v28, 7, v28
L_07d4:
  07d4: s_mov_b64 exec, s[2:3]
  07d8: v_add_nc_u32_e32 v29, v29, v9
  07dc: v_add_nc_u32_e32 v30, v30, v10
  07e0: v_mov_b32_e32 v31, 0
  07e4: v_mov_b32_e32 v32, v7
  07e8: s_mov_b64 s[4:5], exec
  07ec: image_load v33, [v29,v30], s[64:71] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  07f8: s_waitcnt vmcnt(0)
  07fc: v_cmpx_ne_u32_e32 -1, v33
  0800: s_cbranch_execz 62                                   ; -> L_08fc
  0804: s_nop 0
  0808: s_nop 0
  080c: s_nop 0
  0810: image_load v31, [v29,v30], s[56:63] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  081c: s_and_b32 s2, 1, s97
  0820: s_mov_b64 s[74:75], exec
  0824: s_cmp_eq_u32 s2, 1
  0828: s_mov_b32 s2, 0x41700000                             ; 0x41700000=15f
  0830: s_cselect_b32 s2, s2, 0x437f0000                     ; 0x437f0000=255f
  0838: v_rcp_f32_e32 v32, s2
  083c: v_readfirstlane_b32 s2, v32
  0840: v_cvt_f32_u32_e32 v32, v33
  0844: v_mul_legacy_f32_e32 v32, s2, v32
  0848: s_waitcnt vmcnt(0)
  084c: v_cvt_f32_u32_e32 v31, v31
  0850: v_cmpx_lt_u32_e32 0xff, v33
  0858: s_cbranch_execz 40                                   ; -> L_08fc
  085c: v_add_nc_u32_e32 v31, 0xffffff00, v33
  0864: v_mul_hi_u32 v32, v31, s96
  086c: v_mul_lo_u32 v33, v32, s94
  0874: v_add_nc_u32_e32 v34, 1, v32
  0878: v_sub_nc_u32_e32 v33, v31, v33
  087c: v_cmp_le_u32_e64 s[2:3], s94, v33
  0884: v_cndmask_b32_e64 v32, v32, v34, s[2:3]
  088c: v_subrev_nc_u32_e32 v34, s94, v33
  0890: v_cndmask_b32_e64 v33, v33, v34, s[2:3]
  0898: v_cmp_le_u32_e64 s[2:3], s94, v33
  08a0: v_add_nc_u32_e32 v33, 1, v32
  08a4: v_cndmask_b32_e64 v32, v32, v33, s[2:3]
  08ac: v_mul_lo_u32 v33, v32, s94
  08b4: v_lshl_add_u32 v28, v32, 3, v28
  08bc: v_sub_nc_u32_e32 v31, v31, v33
  08c0: v_mul_lo_u32 v31, s95, v31
  08c8: v_add_nc_u32_e32 v27, v31, v27
  08cc: image_load v27, [v27,v28], s[48:55] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  08d8: s_waitcnt vmcnt(0)
  08dc: v_and_b32_e32 v28, 63, v27
  08e0: v_bfe_u32 v27, v27, 6, 2
  08e8: v_cvt_f32_ubyte0_e32 v28, v28
  08ec: v_cvt_f32_ubyte0_e32 v31, v27
  08f0: v_mul_legacy_f32_e32 v28, 0x3c820821, v28            ; 0x3c820821=0.01587302f
  08f8: v_mul_legacy_f32_e32 v32, v28, v28
L_08fc:
  08fc: s_mov_b64 exec, s[4:5]
  0900: v_add_nc_u32_e32 v25, v25, v6
  0904: v_add_nc_u32_e32 v26, v26, v5
  0908: v_mul_legacy_f32_e32 v24, v24, v18
  090c: s_mov_b64 s[74:75], exec
  0910: image_load v25, [v25,v26], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  091c: s_waitcnt vmcnt(0)
  0920: v_sub_f32_e32 v25, v17, v25
  0924: v_rcp_f32_e32 v25, v25
  0928: v_mul_legacy_f32_e64 v25, |s6|, |v25|
  0930: v_rcp_f32_e32 v25, v25
  0934: v_fma_f32 v25, -v13, v25, 1.0
  093c: v_cmpx_lt_f32_e64 |v25|, v24
  0944: s_cbranch_execz 37                                   ; -> L_09dc
  0948: s_nop 0
  094c: s_nop 0
  0950: s_nop 0
  0954: image_load v24, [v29,v30], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0960: image_load v25, [v29,v30], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  096c: image_load v26, [v29,v30], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0978: v_cndmask_b32_e64 v23, 1.0, v23, s[0:1]
  0980: v_add_f32_e32 v14, v23, v14
  0984: s_waitcnt vmcnt(2)
  0988: v_lshrrev_b32_e32 v24, 2, v24
  098c: s_waitcnt vmcnt(1)
  0990: v_cvt_f32_u32_e32 v27, v25
  0994: v_cmp_gt_u32_e64 s[2:3], 0x100, v25
  09a0: s_waitcnt vmcnt(0)
  09a4: v_cvt_f32_u32_e32 v25, v26
  09a8: v_and_b32_e32 v24, 1, v24
  09ac: v_cmp_eq_u32_e64 s[4:5], 1, v24
  09b4: v_mul_legacy_f32_e32 v24, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  09bc: s_and_b64 s[2:3], s[4:5], s[2:3]
  09c0: v_cndmask_b32_e64 v25, v31, v25, s[2:3]
  09c8: v_cndmask_b32_e64 v24, v32, v24, s[2:3]
  09d0: v_fmac_f32_e32 v15, v25, v23
  09d4: v_fmac_f32_e32 v16, v24, v23
  09d8: v_min_f32_e32 v12, v25, v12
L_09dc:
  09dc: s_mov_b64 exec, s[74:75]
  09e0: s_and_saveexec_b64 s[2:3], s[72:73]
  09e4: s_cbranch_execz 17                                   ; -> L_0a2c
  09e8: v_mul_legacy_f32_e32 v23, 0x3d4c4512, v22            ; 0x3d4c4512=0.04987056f
  09f0: v_mul_legacy_f32_e32 v24, 0xbf1a9c06, v22            ; 0xbf1a9c06=-0.6039432f
  09f8: v_fma_f32 v23, 0xbf1a9c06, v21, -v23                 ; 0xbf1a9c06=-0.6039432f
  0a04: v_fmac_f32_e32 v24, 0x3d4c4512, v21                  ; 0x3d4c4512=0.04987056f
  0a0c: v_mul_legacy_f32_e32 v25, v20, v23
  0a10: v_mul_legacy_f32_e32 v24, v19, v24
  0a14: v_mov_b32_e32 v23, 0x3efcedbc                        ; 0x3efcedbc=0.4940013f
  0a1c: v_cvt_i32_f32_e32 v25, v25
  0a20: v_cvt_i32_f32_e32 v26, v24
  0a24: v_mov_b32_e32 v24, 0x3f1b22bc                        ; 0x3f1b22bc=0.6059988f
L_0a2c:
  0a2c: s_andn2_b64 exec, s[2:3], exec
  0a30: s_cbranch_execz 17                                   ; -> L_0a78
  0a34: v_mul_legacy_f32_e32 v23, v20, v20
  0a38: v_mul_legacy_f32_e32 v24, v19, v19
  0a3c: v_mov_b32_e32 v25, 2
  0a40: v_mul_legacy_f32_e32 v23, 0xbf8a7fac, v23            ; 0xbf8a7fac=-1.082021f
  0a48: v_mul_legacy_f32_e32 v24, 0xbf8a7fac, v24            ; 0xbf8a7fac=-1.082021f
  0a50: v_exp_f32_e32 v23, v23
  0a54: v_exp_f32_e32 v24, v24
  0a58: v_sub_f32_e32 v23, 0x3d4bed88, v23                   ; 0x3d4bed88=0.04978707f
  0a60: v_sub_f32_e32 v24, 1.0, v24
  0a64: v_max_f32_e32 v23, 0, v23
  0a68: v_max_f32_e32 v26, 0, v24
  0a6c: v_mov_b32_e32 v24, 1.0
  0a70: v_mul_legacy_f32_e32 v23, v26, v23
  0a74: v_mov_b32_e32 v26, 0
L_0a78:
  0a78: s_mov_b64 exec, s[2:3]
  0a7c: v_add_nc_u32_e32 v27, v25, v2
  0a80: v_add_nc_u32_e32 v28, v26, v1
  0a84: s_mov_b64 s[2:3], exec
  0a88: v_cmpx_lt_i32_e32 7, v27
  0a8c: v_ashrrev_i32_e32 v29, 31, v27
  0a90: v_lshrrev_b32_e32 v29, 29, v29
  0a94: v_add_nc_u32_e32 v29, v27, v29
  0a98: v_and_b32_e32 v30, -8, v29
  0a9c: v_ashrrev_i32_e32 v29, 3, v29
  0aa0: v_sub_nc_u32_e32 v27, v27, v30
  0aa4: s_andn2_b64 exec, s[2:3], exec
  0aa8: s_cbranch_execz 12                                   ; -> L_0adc
  0aac: v_mov_b32_e32 v29, 0
  0ab0: s_mov_b64 s[4:5], exec
  0ab4: v_cmpx_gt_i32_e32 0, v27
  0ab8: v_add_nc_u32_e32 v27, 1, v27
  0abc: v_ashrrev_i32_e32 v29, 31, v27
  0ac0: v_lshrrev_b32_e32 v29, 29, v29
  0ac4: v_add_nc_u32_e32 v29, v27, v29
  0ac8: v_and_b32_e32 v30, -8, v29
  0acc: v_ashrrev_i32_e32 v29, 3, v29
  0ad0: v_sub_nc_u32_e32 v27, v27, v30
  0ad4: v_add_nc_u32_e32 v29, -1, v29
  0ad8: v_add_nc_u32_e32 v27, 7, v27
L_0adc:
  0adc: s_mov_b64 exec, s[2:3]
  0ae0: s_mov_b64 s[2:3], exec
  0ae4: v_cmpx_lt_i32_e32 7, v28
  0ae8: v_ashrrev_i32_e32 v30, 31, v28
  0aec: v_lshrrev_b32_e32 v30, 29, v30
  0af0: v_add_nc_u32_e32 v30, v28, v30
  0af4: v_and_b32_e32 v31, -8, v30
  0af8: v_ashrrev_i32_e32 v30, 3, v30
  0afc: v_sub_nc_u32_e32 v28, v28, v31
  0b00: s_andn2_b64 exec, s[2:3], exec
  0b04: s_cbranch_execz 12                                   ; -> L_0b38
  0b08: v_mov_b32_e32 v30, 0
  0b0c: s_mov_b64 s[4:5], exec
  0b10: v_cmpx_gt_i32_e32 0, v28
  0b14: v_add_nc_u32_e32 v28, 1, v28
  0b18: v_ashrrev_i32_e32 v30, 31, v28
  0b1c: v_lshrrev_b32_e32 v30, 29, v30
  0b20: v_add_nc_u32_e32 v30, v28, v30
  0b24: v_and_b32_e32 v31, -8, v30
  0b28: v_ashrrev_i32_e32 v30, 3, v30
  0b2c: v_sub_nc_u32_e32 v28, v28, v31
  0b30: v_add_nc_u32_e32 v30, -1, v30
  0b34: v_add_nc_u32_e32 v28, 7, v28
L_0b38:
  0b38: s_mov_b64 exec, s[2:3]
  0b3c: v_add_nc_u32_e32 v29, v29, v9
  0b40: v_add_nc_u32_e32 v30, v30, v10
  0b44: v_mov_b32_e32 v31, 0
  0b48: v_mov_b32_e32 v32, v7
  0b4c: s_mov_b64 s[4:5], exec
  0b50: image_load v33, [v29,v30], s[64:71] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0b5c: s_waitcnt vmcnt(0)
  0b60: v_cmpx_ne_u32_e32 -1, v33
  0b64: s_cbranch_execz 62                                   ; -> L_0c60
  0b68: s_nop 0
  0b6c: s_nop 0
  0b70: s_nop 0
  0b74: image_load v31, [v29,v30], s[56:63] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0b80: s_and_b32 s2, 1, s97
  0b84: s_mov_b64 s[74:75], exec
  0b88: s_cmp_eq_u32 s2, 1
  0b8c: s_mov_b32 s2, 0x41700000                             ; 0x41700000=15f
  0b94: s_cselect_b32 s2, s2, 0x437f0000                     ; 0x437f0000=255f
  0b9c: v_rcp_f32_e32 v32, s2
  0ba0: v_readfirstlane_b32 s2, v32
  0ba4: v_cvt_f32_u32_e32 v32, v33
  0ba8: v_mul_legacy_f32_e32 v32, s2, v32
  0bac: s_waitcnt vmcnt(0)
  0bb0: v_cvt_f32_u32_e32 v31, v31
  0bb4: v_cmpx_lt_u32_e32 0xff, v33
  0bbc: s_cbranch_execz 40                                   ; -> L_0c60
  0bc0: v_add_nc_u32_e32 v31, 0xffffff00, v33
  0bc8: v_mul_hi_u32 v32, v31, s96
  0bd0: v_mul_lo_u32 v33, v32, s94
  0bd8: v_add_nc_u32_e32 v34, 1, v32
  0bdc: v_sub_nc_u32_e32 v33, v31, v33
  0be0: v_cmp_le_u32_e64 s[2:3], s94, v33
  0be8: v_cndmask_b32_e64 v32, v32, v34, s[2:3]
  0bf0: v_subrev_nc_u32_e32 v34, s94, v33
  0bf4: v_cndmask_b32_e64 v33, v33, v34, s[2:3]
  0bfc: v_cmp_le_u32_e64 s[2:3], s94, v33
  0c04: v_add_nc_u32_e32 v33, 1, v32
  0c08: v_cndmask_b32_e64 v32, v32, v33, s[2:3]
  0c10: v_mul_lo_u32 v33, v32, s94
  0c18: v_lshl_add_u32 v28, v32, 3, v28
  0c20: v_sub_nc_u32_e32 v31, v31, v33
  0c24: v_mul_lo_u32 v31, s95, v31
  0c2c: v_add_nc_u32_e32 v27, v31, v27
  0c30: image_load v27, [v27,v28], s[48:55] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0c3c: s_waitcnt vmcnt(0)
  0c40: v_and_b32_e32 v28, 63, v27
  0c44: v_bfe_u32 v27, v27, 6, 2
  0c4c: v_cvt_f32_ubyte0_e32 v28, v28
  0c50: v_cvt_f32_ubyte0_e32 v31, v27
  0c54: v_mul_legacy_f32_e32 v28, 0x3c820821, v28            ; 0x3c820821=0.01587302f
  0c5c: v_mul_legacy_f32_e32 v32, v28, v28
L_0c60:
  0c60: s_mov_b64 exec, s[4:5]
  0c64: v_add_nc_u32_e32 v25, v25, v6
  0c68: v_add_nc_u32_e32 v26, v26, v5
  0c6c: v_mul_legacy_f32_e32 v24, v24, v18
  0c70: s_mov_b64 s[74:75], exec
  0c74: image_load v25, [v25,v26], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0c80: s_waitcnt vmcnt(0)
  0c84: v_sub_f32_e32 v25, v17, v25
  0c88: v_rcp_f32_e32 v25, v25
  0c8c: v_mul_legacy_f32_e64 v25, |s6|, |v25|
  0c94: v_rcp_f32_e32 v25, v25
  0c98: v_fma_f32 v25, -v13, v25, 1.0
  0ca0: v_cmpx_lt_f32_e64 |v25|, v24
  0ca8: s_cbranch_execz 37                                   ; -> L_0d40
  0cac: s_nop 0
  0cb0: s_nop 0
  0cb4: s_nop 0
  0cb8: image_load v24, [v29,v30], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0cc4: image_load v25, [v29,v30], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0cd0: image_load v26, [v29,v30], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0cdc: v_cndmask_b32_e64 v23, 1.0, v23, s[0:1]
  0ce4: v_add_f32_e32 v14, v23, v14
  0ce8: s_waitcnt vmcnt(2)
  0cec: v_lshrrev_b32_e32 v24, 2, v24
  0cf0: s_waitcnt vmcnt(1)
  0cf4: v_cvt_f32_u32_e32 v27, v25
  0cf8: v_cmp_gt_u32_e64 s[2:3], 0x100, v25
  0d04: s_waitcnt vmcnt(0)
  0d08: v_cvt_f32_u32_e32 v25, v26
  0d0c: v_and_b32_e32 v24, 1, v24
  0d10: v_cmp_eq_u32_e64 s[4:5], 1, v24
  0d18: v_mul_legacy_f32_e32 v24, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  0d20: s_and_b64 s[2:3], s[4:5], s[2:3]
  0d24: v_cndmask_b32_e64 v25, v31, v25, s[2:3]
  0d2c: v_cndmask_b32_e64 v24, v32, v24, s[2:3]
  0d34: v_fmac_f32_e32 v15, v25, v23
  0d38: v_fmac_f32_e32 v16, v24, v23
  0d3c: v_min_f32_e32 v12, v25, v12
L_0d40:
  0d40: s_mov_b64 exec, s[74:75]
  0d44: s_and_saveexec_b64 s[2:3], s[72:73]
  0d48: s_cbranch_execz 17                                   ; -> L_0d90
  0d4c: v_mul_legacy_f32_e32 v23, 0x3f06c316, v22            ; 0x3f06c316=0.5264143f
  0d54: v_mul_legacy_f32_e32 v24, 0x3f06c316, v21            ; 0x3f06c316=0.5264143f
  0d5c: v_fma_f32 v23, 0x3f56f294, v21, -v23                 ; 0x3f56f294=0.8396389f
  0d68: v_fmac_f32_e32 v24, 0x3f56f294, v22                  ; 0x3f56f294=0.8396389f
  0d70: v_mul_legacy_f32_e32 v25, v20, v23
  0d74: v_mul_legacy_f32_e32 v24, v19, v24
  0d78: v_mov_b32_e32 v23, 0x3ddf34f0                        ; 0x3ddf34f0=0.1089877f
  0d80: v_cvt_i32_f32_e32 v25, v25
  0d84: v_cvt_i32_f32_e32 v26, v24
  0d88: v_mov_b32_e32 v24, 0x3f7db2fc                        ; 0x3f7db2fc=0.9910123f
L_0d90:
  0d90: s_andn2_b64 exec, s[2:3], exec
  0d94: s_cbranch_execz 17                                   ; -> L_0ddc
  0d98: v_mul_legacy_f32_e32 v23, v20, v20
  0d9c: v_mul_legacy_f32_e32 v24, v19, v19
  0da0: v_mov_b32_e32 v25, 0
  0da4: v_mul_legacy_f32_e32 v23, 0xbf8a7fac, v23            ; 0xbf8a7fac=-1.082021f
  0dac: v_mul_legacy_f32_e32 v24, 0xbf8a7fac, v24            ; 0xbf8a7fac=-1.082021f
  0db4: v_exp_f32_e32 v23, v23
  0db8: v_exp_f32_e32 v24, v24
  0dbc: v_sub_f32_e32 v23, 1.0, v23
  0dc0: v_sub_f32_e32 v24, 0x3d4bed88, v24                   ; 0x3d4bed88=0.04978707f
  0dc8: v_max_f32_e32 v23, 0, v23
  0dcc: v_max_f32_e32 v26, 0, v24
  0dd0: v_mov_b32_e32 v24, 1.0
  0dd4: v_mul_legacy_f32_e32 v23, v26, v23
  0dd8: v_mov_b32_e32 v26, -2
L_0ddc:
  0ddc: s_mov_b64 exec, s[2:3]
  0de0: v_add_nc_u32_e32 v27, v25, v2
  0de4: v_add_nc_u32_e32 v28, v26, v1
  0de8: s_mov_b64 s[2:3], exec
  0dec: v_cmpx_lt_i32_e32 7, v27
  0df0: v_ashrrev_i32_e32 v29, 31, v27
  0df4: v_lshrrev_b32_e32 v29, 29, v29
  0df8: v_add_nc_u32_e32 v29, v27, v29
  0dfc: v_and_b32_e32 v30, -8, v29
  0e00: v_ashrrev_i32_e32 v29, 3, v29
  0e04: v_sub_nc_u32_e32 v27, v27, v30
  0e08: s_andn2_b64 exec, s[2:3], exec
  0e0c: s_cbranch_execz 12                                   ; -> L_0e40
  0e10: v_mov_b32_e32 v29, 0
  0e14: s_mov_b64 s[4:5], exec
  0e18: v_cmpx_gt_i32_e32 0, v27
  0e1c: v_add_nc_u32_e32 v27, 1, v27
  0e20: v_ashrrev_i32_e32 v29, 31, v27
  0e24: v_lshrrev_b32_e32 v29, 29, v29
  0e28: v_add_nc_u32_e32 v29, v27, v29
  0e2c: v_and_b32_e32 v30, -8, v29
  0e30: v_ashrrev_i32_e32 v29, 3, v29
  0e34: v_sub_nc_u32_e32 v27, v27, v30
  0e38: v_add_nc_u32_e32 v29, -1, v29
  0e3c: v_add_nc_u32_e32 v27, 7, v27
L_0e40:
  0e40: s_mov_b64 exec, s[2:3]
  0e44: s_mov_b64 s[2:3], exec
  0e48: v_cmpx_lt_i32_e32 7, v28
  0e4c: v_ashrrev_i32_e32 v30, 31, v28
  0e50: v_lshrrev_b32_e32 v30, 29, v30
  0e54: v_add_nc_u32_e32 v30, v28, v30
  0e58: v_and_b32_e32 v31, -8, v30
  0e5c: v_ashrrev_i32_e32 v30, 3, v30
  0e60: v_sub_nc_u32_e32 v28, v28, v31
  0e64: s_andn2_b64 exec, s[2:3], exec
  0e68: s_cbranch_execz 12                                   ; -> L_0e9c
  0e6c: v_mov_b32_e32 v30, 0
  0e70: s_mov_b64 s[4:5], exec
  0e74: v_cmpx_gt_i32_e32 0, v28
  0e78: v_add_nc_u32_e32 v28, 1, v28
  0e7c: v_ashrrev_i32_e32 v30, 31, v28
  0e80: v_lshrrev_b32_e32 v30, 29, v30
  0e84: v_add_nc_u32_e32 v30, v28, v30
  0e88: v_and_b32_e32 v31, -8, v30
  0e8c: v_ashrrev_i32_e32 v30, 3, v30
  0e90: v_sub_nc_u32_e32 v28, v28, v31
  0e94: v_add_nc_u32_e32 v30, -1, v30
  0e98: v_add_nc_u32_e32 v28, 7, v28
L_0e9c:
  0e9c: s_mov_b64 exec, s[2:3]
  0ea0: v_add_nc_u32_e32 v29, v29, v9
  0ea4: v_add_nc_u32_e32 v30, v30, v10
  0ea8: v_mov_b32_e32 v31, 0
  0eac: v_mov_b32_e32 v32, v7
  0eb0: s_mov_b64 s[4:5], exec
  0eb4: image_load v33, [v29,v30], s[64:71] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0ec0: s_waitcnt vmcnt(0)
  0ec4: v_cmpx_ne_u32_e32 -1, v33
  0ec8: s_cbranch_execz 62                                   ; -> L_0fc4
  0ecc: s_nop 0
  0ed0: s_nop 0
  0ed4: s_nop 0
  0ed8: image_load v31, [v29,v30], s[56:63] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0ee4: s_and_b32 s2, 1, s97
  0ee8: s_mov_b64 s[74:75], exec
  0eec: s_cmp_eq_u32 s2, 1
  0ef0: s_mov_b32 s2, 0x41700000                             ; 0x41700000=15f
  0ef8: s_cselect_b32 s2, s2, 0x437f0000                     ; 0x437f0000=255f
  0f00: v_rcp_f32_e32 v32, s2
  0f04: v_readfirstlane_b32 s2, v32
  0f08: v_cvt_f32_u32_e32 v32, v33
  0f0c: v_mul_legacy_f32_e32 v32, s2, v32
  0f10: s_waitcnt vmcnt(0)
  0f14: v_cvt_f32_u32_e32 v31, v31
  0f18: v_cmpx_lt_u32_e32 0xff, v33
  0f20: s_cbranch_execz 40                                   ; -> L_0fc4
  0f24: v_add_nc_u32_e32 v31, 0xffffff00, v33
  0f2c: v_mul_hi_u32 v32, v31, s96
  0f34: v_mul_lo_u32 v33, v32, s94
  0f3c: v_add_nc_u32_e32 v34, 1, v32
  0f40: v_sub_nc_u32_e32 v33, v31, v33
  0f44: v_cmp_le_u32_e64 s[2:3], s94, v33
  0f4c: v_cndmask_b32_e64 v32, v32, v34, s[2:3]
  0f54: v_subrev_nc_u32_e32 v34, s94, v33
  0f58: v_cndmask_b32_e64 v33, v33, v34, s[2:3]
  0f60: v_cmp_le_u32_e64 s[2:3], s94, v33
  0f68: v_add_nc_u32_e32 v33, 1, v32
  0f6c: v_cndmask_b32_e64 v32, v32, v33, s[2:3]
  0f74: v_mul_lo_u32 v33, v32, s94
  0f7c: v_lshl_add_u32 v28, v32, 3, v28
  0f84: v_sub_nc_u32_e32 v31, v31, v33
  0f88: v_mul_lo_u32 v31, s95, v31
  0f90: v_add_nc_u32_e32 v27, v31, v27
  0f94: image_load v27, [v27,v28], s[48:55] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0fa0: s_waitcnt vmcnt(0)
  0fa4: v_and_b32_e32 v28, 63, v27
  0fa8: v_bfe_u32 v27, v27, 6, 2
  0fb0: v_cvt_f32_ubyte0_e32 v28, v28
  0fb4: v_cvt_f32_ubyte0_e32 v31, v27
  0fb8: v_mul_legacy_f32_e32 v28, 0x3c820821, v28            ; 0x3c820821=0.01587302f
  0fc0: v_mul_legacy_f32_e32 v32, v28, v28
L_0fc4:
  0fc4: s_mov_b64 exec, s[4:5]
  0fc8: v_add_nc_u32_e32 v25, v25, v6
  0fcc: v_add_nc_u32_e32 v26, v26, v5
  0fd0: v_mul_legacy_f32_e32 v24, v24, v18
  0fd4: s_mov_b64 s[74:75], exec
  0fd8: image_load v25, [v25,v26], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0fe4: s_waitcnt vmcnt(0)
  0fe8: v_sub_f32_e32 v25, v17, v25
  0fec: v_rcp_f32_e32 v25, v25
  0ff0: v_mul_legacy_f32_e64 v25, |s6|, |v25|
  0ff8: v_rcp_f32_e32 v25, v25
  0ffc: v_fma_f32 v25, -v13, v25, 1.0
  1004: v_cmpx_lt_f32_e64 |v25|, v24
  100c: s_cbranch_execz 37                                   ; -> L_10a4
  1010: s_nop 0
  1014: s_nop 0
  1018: s_nop 0
  101c: image_load v24, [v29,v30], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1028: image_load v25, [v29,v30], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1034: image_load v26, [v29,v30], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1040: v_cndmask_b32_e64 v23, 1.0, v23, s[0:1]
  1048: v_add_f32_e32 v14, v23, v14
  104c: s_waitcnt vmcnt(2)
  1050: v_lshrrev_b32_e32 v24, 2, v24
  1054: s_waitcnt vmcnt(1)
  1058: v_cvt_f32_u32_e32 v27, v25
  105c: v_cmp_gt_u32_e64 s[2:3], 0x100, v25
  1068: s_waitcnt vmcnt(0)
  106c: v_cvt_f32_u32_e32 v25, v26
  1070: v_and_b32_e32 v24, 1, v24
  1074: v_cmp_eq_u32_e64 s[4:5], 1, v24
  107c: v_mul_legacy_f32_e32 v24, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  1084: s_and_b64 s[2:3], s[4:5], s[2:3]
  1088: v_cndmask_b32_e64 v25, v31, v25, s[2:3]
  1090: v_cndmask_b32_e64 v24, v32, v24, s[2:3]
  1098: v_fmac_f32_e32 v15, v25, v23
  109c: v_fmac_f32_e32 v16, v24, v23
  10a0: v_min_f32_e32 v12, v25, v12
L_10a4:
  10a4: s_mov_b64 exec, s[74:75]
  10a8: s_and_saveexec_b64 s[2:3], s[72:73]
  10ac: s_cbranch_execz 17                                   ; -> L_10f4
  10b0: v_mul_legacy_f32_e32 v23, 0x3ee4eda5, v21            ; 0x3ee4eda5=0.4471256f
  10b8: v_mul_legacy_f32_e32 v24, 0x3f602bbb, v21            ; 0x3f602bbb=0.8756673f
  10c0: v_fmac_f32_e32 v23, 0x3f602bbb, v22                  ; 0x3f602bbb=0.8756673f
  10c8: v_fma_f32 v24, 0x3ee4eda5, v22, -v24                 ; 0x3ee4eda5=0.4471256f
  10d4: v_mul_legacy_f32_e32 v25, v20, v23
  10d8: v_mul_legacy_f32_e32 v24, v19, v24
  10dc: v_mov_b32_e32 v23, 0x3def2c40                        ; 0x3def2c40=0.1167836f
  10e4: v_cvt_i32_f32_e32 v25, v25
  10e8: v_cvt_i32_f32_e32 v26, v24
  10ec: v_mov_b32_e32 v24, 0x3f7bb412                        ; 0x3f7bb412=0.9832164f
L_10f4:
  10f4: s_andn2_b64 exec, s[2:3], exec
  10f8: s_cbranch_execz 17                                   ; -> L_1140
  10fc: v_mul_legacy_f32_e32 v23, v20, v20
  1100: v_mul_legacy_f32_e32 v24, v19, v19
  1104: v_mov_b32_e32 v25, 0
  1108: v_mul_legacy_f32_e32 v23, 0xbf8a7fac, v23            ; 0xbf8a7fac=-1.082021f
  1110: v_mul_legacy_f32_e32 v24, 0xbf8a7fac, v24            ; 0xbf8a7fac=-1.082021f
  1118: v_exp_f32_e32 v23, v23
  111c: v_exp_f32_e32 v24, v24
  1120: v_sub_f32_e32 v23, 1.0, v23
  1124: v_sub_f32_e32 v24, 0x3d4bed88, v24                   ; 0x3d4bed88=0.04978707f
  112c: v_max_f32_e32 v23, 0, v23
  1130: v_max_f32_e32 v26, 0, v24
  1134: v_mov_b32_e32 v24, 1.0
  1138: v_mul_legacy_f32_e32 v23, v26, v23
  113c: v_mov_b32_e32 v26, 2
L_1140:
  1140: s_mov_b64 exec, s[2:3]
  1144: v_add_nc_u32_e32 v27, v25, v2
  1148: v_add_nc_u32_e32 v28, v26, v1
  114c: s_mov_b64 s[2:3], exec
  1150: v_cmpx_lt_i32_e32 7, v27
  1154: v_ashrrev_i32_e32 v29, 31, v27
  1158: v_lshrrev_b32_e32 v29, 29, v29
  115c: v_add_nc_u32_e32 v29, v27, v29
  1160: v_and_b32_e32 v30, -8, v29
  1164: v_ashrrev_i32_e32 v29, 3, v29
  1168: v_sub_nc_u32_e32 v27, v27, v30
  116c: s_andn2_b64 exec, s[2:3], exec
  1170: s_cbranch_execz 12                                   ; -> L_11a4
  1174: v_mov_b32_e32 v29, 0
  1178: s_mov_b64 s[4:5], exec
  117c: v_cmpx_gt_i32_e32 0, v27
  1180: v_add_nc_u32_e32 v27, 1, v27
  1184: v_ashrrev_i32_e32 v29, 31, v27
  1188: v_lshrrev_b32_e32 v29, 29, v29
  118c: v_add_nc_u32_e32 v29, v27, v29
  1190: v_and_b32_e32 v30, -8, v29
  1194: v_ashrrev_i32_e32 v29, 3, v29
  1198: v_sub_nc_u32_e32 v27, v27, v30
  119c: v_add_nc_u32_e32 v29, -1, v29
  11a0: v_add_nc_u32_e32 v27, 7, v27
L_11a4:
  11a4: s_mov_b64 exec, s[2:3]
  11a8: s_mov_b64 s[2:3], exec
  11ac: v_cmpx_lt_i32_e32 7, v28
  11b0: v_ashrrev_i32_e32 v30, 31, v28
  11b4: v_lshrrev_b32_e32 v30, 29, v30
  11b8: v_add_nc_u32_e32 v30, v28, v30
  11bc: v_and_b32_e32 v31, -8, v30
  11c0: v_ashrrev_i32_e32 v30, 3, v30
  11c4: v_sub_nc_u32_e32 v28, v28, v31
  11c8: s_andn2_b64 exec, s[2:3], exec
  11cc: s_cbranch_execz 12                                   ; -> L_1200
  11d0: v_mov_b32_e32 v30, 0
  11d4: s_mov_b64 s[4:5], exec
  11d8: v_cmpx_gt_i32_e32 0, v28
  11dc: v_add_nc_u32_e32 v28, 1, v28
  11e0: v_ashrrev_i32_e32 v30, 31, v28
  11e4: v_lshrrev_b32_e32 v30, 29, v30
  11e8: v_add_nc_u32_e32 v30, v28, v30
  11ec: v_and_b32_e32 v31, -8, v30
  11f0: v_ashrrev_i32_e32 v30, 3, v30
  11f4: v_sub_nc_u32_e32 v28, v28, v31
  11f8: v_add_nc_u32_e32 v30, -1, v30
  11fc: v_add_nc_u32_e32 v28, 7, v28
L_1200:
  1200: s_mov_b64 exec, s[2:3]
  1204: v_add_nc_u32_e32 v29, v29, v9
  1208: v_add_nc_u32_e32 v30, v30, v10
  120c: v_mov_b32_e32 v31, 0
  1210: v_mov_b32_e32 v32, v7
  1214: s_mov_b64 s[4:5], exec
  1218: image_load v33, [v29,v30], s[64:71] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1224: s_waitcnt vmcnt(0)
  1228: v_cmpx_ne_u32_e32 -1, v33
  122c: s_cbranch_execz 62                                   ; -> L_1328
  1230: s_nop 0
  1234: s_nop 0
  1238: s_nop 0
  123c: image_load v31, [v29,v30], s[56:63] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1248: s_and_b32 s2, 1, s97
  124c: s_mov_b64 s[74:75], exec
  1250: s_cmp_eq_u32 s2, 1
  1254: s_mov_b32 s2, 0x41700000                             ; 0x41700000=15f
  125c: s_cselect_b32 s2, s2, 0x437f0000                     ; 0x437f0000=255f
  1264: v_rcp_f32_e32 v32, s2
  1268: v_readfirstlane_b32 s2, v32
  126c: v_cvt_f32_u32_e32 v32, v33
  1270: v_mul_legacy_f32_e32 v32, s2, v32
  1274: s_waitcnt vmcnt(0)
  1278: v_cvt_f32_u32_e32 v31, v31
  127c: v_cmpx_lt_u32_e32 0xff, v33
  1284: s_cbranch_execz 40                                   ; -> L_1328
  1288: v_add_nc_u32_e32 v31, 0xffffff00, v33
  1290: v_mul_hi_u32 v32, v31, s96
  1298: v_mul_lo_u32 v33, v32, s94
  12a0: v_add_nc_u32_e32 v34, 1, v32
  12a4: v_sub_nc_u32_e32 v33, v31, v33
  12a8: v_cmp_le_u32_e64 s[2:3], s94, v33
  12b0: v_cndmask_b32_e64 v32, v32, v34, s[2:3]
  12b8: v_subrev_nc_u32_e32 v34, s94, v33
  12bc: v_cndmask_b32_e64 v33, v33, v34, s[2:3]
  12c4: v_cmp_le_u32_e64 s[2:3], s94, v33
  12cc: v_add_nc_u32_e32 v33, 1, v32
  12d0: v_cndmask_b32_e64 v32, v32, v33, s[2:3]
  12d8: v_mul_lo_u32 v33, v32, s94
  12e0: v_lshl_add_u32 v28, v32, 3, v28
  12e8: v_sub_nc_u32_e32 v31, v31, v33
  12ec: v_mul_lo_u32 v31, s95, v31
  12f4: v_add_nc_u32_e32 v27, v31, v27
  12f8: image_load v27, [v27,v28], s[48:55] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1304: s_waitcnt vmcnt(0)
  1308: v_and_b32_e32 v28, 63, v27
  130c: v_bfe_u32 v27, v27, 6, 2
  1314: v_cvt_f32_ubyte0_e32 v28, v28
  1318: v_cvt_f32_ubyte0_e32 v31, v27
  131c: v_mul_legacy_f32_e32 v28, 0x3c820821, v28            ; 0x3c820821=0.01587302f
  1324: v_mul_legacy_f32_e32 v32, v28, v28
L_1328:
  1328: s_mov_b64 exec, s[4:5]
  132c: v_add_nc_u32_e32 v25, v25, v6
  1330: v_add_nc_u32_e32 v26, v26, v5
  1334: v_mul_legacy_f32_e32 v24, v24, v18
  1338: s_mov_b64 s[74:75], exec
  133c: image_load v25, [v25,v26], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1348: s_waitcnt vmcnt(0)
  134c: v_sub_f32_e32 v25, v17, v25
  1350: v_rcp_f32_e32 v25, v25
  1354: v_mul_legacy_f32_e64 v25, |s6|, |v25|
  135c: v_rcp_f32_e32 v25, v25
  1360: v_fma_f32 v25, -v13, v25, 1.0
  1368: v_cmpx_lt_f32_e64 |v25|, v24
  1370: s_cbranch_execz 37                                   ; -> L_1408
  1374: s_nop 0
  1378: s_nop 0
  137c: s_nop 0
  1380: image_load v24, [v29,v30], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  138c: image_load v25, [v29,v30], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1398: image_load v26, [v29,v30], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  13a4: v_cndmask_b32_e64 v23, 1.0, v23, s[0:1]
  13ac: v_add_f32_e32 v14, v23, v14
  13b0: s_waitcnt vmcnt(2)
  13b4: v_lshrrev_b32_e32 v24, 2, v24
  13b8: s_waitcnt vmcnt(1)
  13bc: v_cvt_f32_u32_e32 v27, v25
  13c0: v_cmp_gt_u32_e64 s[2:3], 0x100, v25
  13cc: s_waitcnt vmcnt(0)
  13d0: v_cvt_f32_u32_e32 v25, v26
  13d4: v_and_b32_e32 v24, 1, v24
  13d8: v_cmp_eq_u32_e64 s[4:5], 1, v24
  13e0: v_mul_legacy_f32_e32 v24, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  13e8: s_and_b64 s[2:3], s[4:5], s[2:3]
  13ec: v_cndmask_b32_e64 v25, v31, v25, s[2:3]
  13f4: v_cndmask_b32_e64 v24, v32, v24, s[2:3]
  13fc: v_fmac_f32_e32 v15, v25, v23
  1400: v_fmac_f32_e32 v16, v24, v23
  1404: v_min_f32_e32 v12, v25, v12
L_1408:
  1408: s_mov_b64 exec, s[74:75]
  140c: s_and_saveexec_b64 s[2:3], s[72:73]
  1410: s_cbranch_execz 17                                   ; -> L_1458
  1414: v_mul_legacy_f32_e32 v23, 0x3f4be34e, v22            ; 0x3f4be34e=0.7964371f
  141c: v_mul_legacy_f32_e32 v24, 0xbce24809, v22            ; 0xbce24809=-0.02762224f
  1424: v_fma_f32 v23, 0xbce24809, v21, -v23                 ; 0xbce24809=-0.02762224f
  1430: v_fmac_f32_e32 v24, 0x3f4be34e, v21                  ; 0x3f4be34e=0.7964371f
  1438: v_mul_legacy_f32_e32 v25, v20, v23
  143c: v_mul_legacy_f32_e32 v24, v19, v24
  1440: v_mov_b32_e32 v23, 0x3e9b2dd4                        ; 0x3e9b2dd4=0.303084f
  1448: v_cvt_i32_f32_e32 v26, v25
  144c: v_cvt_i32_f32_e32 v25, v24
  1450: v_mov_b32_e32 v24, 0x3f4c02b0                        ; 0x3f4c02b0=0.796916f
L_1458:
  1458: s_andn2_b64 exec, s[2:3], exec
  145c: s_cbranch_execz 18                                   ; -> L_14a8
  1460: v_mul_legacy_f32_e32 v23, v20, v20
  1464: v_mul_legacy_f32_e32 v24, v19, v19
  1468: v_mov_b32_e32 v25, -1
  146c: v_mul_legacy_f32_e32 v23, 0xbf8a7fac, v23            ; 0xbf8a7fac=-1.082021f
  1474: v_mul_legacy_f32_e32 v24, 0xbf8a7fac, v24            ; 0xbf8a7fac=-1.082021f
  147c: v_exp_f32_e32 v23, v23
  1480: v_exp_f32_e32 v24, v24
  1484: v_sub_f32_e32 v23, 0x3ef1da08, v23                   ; 0x3ef1da08=0.4723666f
  148c: v_sub_f32_e32 v24, 0x3ef1da08, v24                   ; 0x3ef1da08=0.4723666f
  1494: v_max_f32_e32 v23, 0, v23
  1498: v_max_f32_e32 v26, 0, v24
  149c: v_mov_b32_e32 v24, 1.0
  14a0: v_mul_legacy_f32_e32 v23, v26, v23
  14a4: v_mov_b32_e32 v26, v25
L_14a8:
  14a8: s_mov_b64 exec, s[2:3]
  14ac: v_add_nc_u32_e32 v27, v26, v2
  14b0: v_add_nc_u32_e32 v28, v25, v1
  14b4: s_mov_b64 s[2:3], exec
  14b8: v_cmpx_lt_i32_e32 7, v27
  14bc: v_ashrrev_i32_e32 v29, 31, v27
  14c0: v_lshrrev_b32_e32 v29, 29, v29
  14c4: v_add_nc_u32_e32 v29, v27, v29
  14c8: v_and_b32_e32 v30, -8, v29
  14cc: v_ashrrev_i32_e32 v29, 3, v29
  14d0: v_sub_nc_u32_e32 v27, v27, v30
  14d4: s_andn2_b64 exec, s[2:3], exec
  14d8: s_cbranch_execz 12                                   ; -> L_150c
  14dc: v_mov_b32_e32 v29, 0
  14e0: s_mov_b64 s[4:5], exec
  14e4: v_cmpx_gt_i32_e32 0, v27
  14e8: v_add_nc_u32_e32 v27, 1, v27
  14ec: v_ashrrev_i32_e32 v29, 31, v27
  14f0: v_lshrrev_b32_e32 v29, 29, v29
  14f4: v_add_nc_u32_e32 v29, v27, v29
  14f8: v_and_b32_e32 v30, -8, v29
  14fc: v_ashrrev_i32_e32 v29, 3, v29
  1500: v_sub_nc_u32_e32 v27, v27, v30
  1504: v_add_nc_u32_e32 v29, -1, v29
  1508: v_add_nc_u32_e32 v27, 7, v27
L_150c:
  150c: s_mov_b64 exec, s[2:3]
  1510: s_mov_b64 s[2:3], exec
  1514: v_cmpx_lt_i32_e32 7, v28
  1518: v_ashrrev_i32_e32 v30, 31, v28
  151c: v_lshrrev_b32_e32 v30, 29, v30
  1520: v_add_nc_u32_e32 v30, v28, v30
  1524: v_and_b32_e32 v31, -8, v30
  1528: v_ashrrev_i32_e32 v30, 3, v30
  152c: v_sub_nc_u32_e32 v28, v28, v31
  1530: s_andn2_b64 exec, s[2:3], exec
  1534: s_cbranch_execz 12                                   ; -> L_1568
  1538: v_mov_b32_e32 v30, 0
  153c: s_mov_b64 s[4:5], exec
  1540: v_cmpx_gt_i32_e32 0, v28
  1544: v_add_nc_u32_e32 v28, 1, v28
  1548: v_ashrrev_i32_e32 v30, 31, v28
  154c: v_lshrrev_b32_e32 v30, 29, v30
  1550: v_add_nc_u32_e32 v30, v28, v30
  1554: v_and_b32_e32 v31, -8, v30
  1558: v_ashrrev_i32_e32 v30, 3, v30
  155c: v_sub_nc_u32_e32 v28, v28, v31
  1560: v_add_nc_u32_e32 v30, -1, v30
  1564: v_add_nc_u32_e32 v28, 7, v28
L_1568:
  1568: s_mov_b64 exec, s[2:3]
  156c: v_add_nc_u32_e32 v29, v29, v9
  1570: v_add_nc_u32_e32 v30, v30, v10
  1574: v_mov_b32_e32 v31, 0
  1578: v_mov_b32_e32 v32, v7
  157c: s_mov_b64 s[4:5], exec
  1580: image_load v33, [v29,v30], s[64:71] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  158c: s_waitcnt vmcnt(0)
  1590: v_cmpx_ne_u32_e32 -1, v33
  1594: s_cbranch_execz 62                                   ; -> L_1690
  1598: s_nop 0
  159c: s_nop 0
  15a0: s_nop 0
  15a4: image_load v31, [v29,v30], s[56:63] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  15b0: s_and_b32 s2, 1, s97
  15b4: s_mov_b64 s[74:75], exec
  15b8: s_cmp_eq_u32 s2, 1
  15bc: s_mov_b32 s2, 0x41700000                             ; 0x41700000=15f
  15c4: s_cselect_b32 s2, s2, 0x437f0000                     ; 0x437f0000=255f
  15cc: v_rcp_f32_e32 v32, s2
  15d0: v_readfirstlane_b32 s2, v32
  15d4: v_cvt_f32_u32_e32 v32, v33
  15d8: v_mul_legacy_f32_e32 v32, s2, v32
  15dc: s_waitcnt vmcnt(0)
  15e0: v_cvt_f32_u32_e32 v31, v31
  15e4: v_cmpx_lt_u32_e32 0xff, v33
  15ec: s_cbranch_execz 40                                   ; -> L_1690
  15f0: v_add_nc_u32_e32 v31, 0xffffff00, v33
  15f8: v_mul_hi_u32 v32, v31, s96
  1600: v_mul_lo_u32 v33, v32, s94
  1608: v_add_nc_u32_e32 v34, 1, v32
  160c: v_sub_nc_u32_e32 v33, v31, v33
  1610: v_cmp_le_u32_e64 s[2:3], s94, v33
  1618: v_cndmask_b32_e64 v32, v32, v34, s[2:3]
  1620: v_subrev_nc_u32_e32 v34, s94, v33
  1624: v_cndmask_b32_e64 v33, v33, v34, s[2:3]
  162c: v_cmp_le_u32_e64 s[2:3], s94, v33
  1634: v_add_nc_u32_e32 v33, 1, v32
  1638: v_cndmask_b32_e64 v32, v32, v33, s[2:3]
  1640: v_mul_lo_u32 v33, v32, s94
  1648: v_lshl_add_u32 v28, v32, 3, v28
  1650: v_sub_nc_u32_e32 v31, v31, v33
  1654: v_mul_lo_u32 v31, s95, v31
  165c: v_add_nc_u32_e32 v27, v31, v27
  1660: image_load v27, [v27,v28], s[48:55] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  166c: s_waitcnt vmcnt(0)
  1670: v_and_b32_e32 v28, 63, v27
  1674: v_bfe_u32 v27, v27, 6, 2
  167c: v_cvt_f32_ubyte0_e32 v28, v28
  1680: v_cvt_f32_ubyte0_e32 v31, v27
  1684: v_mul_legacy_f32_e32 v28, 0x3c820821, v28            ; 0x3c820821=0.01587302f
  168c: v_mul_legacy_f32_e32 v32, v28, v28
L_1690:
  1690: s_mov_b64 exec, s[4:5]
  1694: v_add_nc_u32_e32 v26, v26, v6
  1698: v_add_nc_u32_e32 v25, v25, v5
  169c: v_mul_legacy_f32_e32 v24, v24, v18
  16a0: s_mov_b64 s[74:75], exec
  16a4: image_load v25, [v26,v25], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  16b0: s_waitcnt vmcnt(0)
  16b4: v_sub_f32_e32 v25, v17, v25
  16b8: v_rcp_f32_e32 v25, v25
  16bc: v_mul_legacy_f32_e64 v25, |s6|, |v25|
  16c4: v_rcp_f32_e32 v25, v25
  16c8: v_fma_f32 v25, -v13, v25, 1.0
  16d0: v_cmpx_lt_f32_e64 |v25|, v24
  16d8: s_cbranch_execz 37                                   ; -> L_1770
  16dc: s_nop 0
  16e0: s_nop 0
  16e4: s_nop 0
  16e8: image_load v24, [v29,v30], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  16f4: image_load v25, [v29,v30], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1700: image_load v26, [v29,v30], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  170c: v_cndmask_b32_e64 v23, 1.0, v23, s[0:1]
  1714: v_add_f32_e32 v14, v23, v14
  1718: s_waitcnt vmcnt(2)
  171c: v_lshrrev_b32_e32 v24, 2, v24
  1720: s_waitcnt vmcnt(1)
  1724: v_cvt_f32_u32_e32 v27, v25
  1728: v_cmp_gt_u32_e64 s[2:3], 0x100, v25
  1734: s_waitcnt vmcnt(0)
  1738: v_cvt_f32_u32_e32 v25, v26
  173c: v_and_b32_e32 v24, 1, v24
  1740: v_cmp_eq_u32_e64 s[4:5], 1, v24
  1748: v_mul_legacy_f32_e32 v24, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  1750: s_and_b64 s[2:3], s[4:5], s[2:3]
  1754: v_cndmask_b32_e64 v25, v31, v25, s[2:3]
  175c: v_cndmask_b32_e64 v24, v32, v24, s[2:3]
  1764: v_fmac_f32_e32 v15, v25, v23
  1768: v_fmac_f32_e32 v16, v24, v23
  176c: v_min_f32_e32 v12, v25, v12
L_1770:
  1770: s_mov_b64 exec, s[74:75]
  1774: s_and_saveexec_b64 s[2:3], s[72:73]
  1778: s_cbranch_execz 18                                   ; -> L_17c4
  177c: v_mul_legacy_f32_e32 v23, 0x3eefae8a, v21            ; 0x3eefae8a=0.4681285f
  1784: v_mul_legacy_f32_e32 v24, 0x3eefae8a, v22            ; 0x3eefae8a=0.4681285f
  178c: v_fma_f32 v23, 0x3f11aa7e, v22, -v23                 ; 0x3f11aa7e=0.5690078f
  1798: v_fma_f32 v24, 0xbf11aa7e, v21, -v24                 ; 0xbf11aa7e=-0.5690078f
  17a4: v_mul_legacy_f32_e32 v25, v20, v23
  17a8: v_mul_legacy_f32_e32 v24, v19, v24
  17ac: v_mov_b32_e32 v23, 0x3eb9f1ce                        ; 0x3eb9f1ce=0.3631729f
  17b4: v_cvt_i32_f32_e32 v26, v25
  17b8: v_cvt_i32_f32_e32 v25, v24
  17bc: v_mov_b32_e32 v24, 0x3f3ca0b3                        ; 0x3f3ca0b3=0.7368271f
L_17c4:
  17c4: s_andn2_b64 exec, s[2:3], exec
  17c8: s_cbranch_execz 18                                   ; -> L_1814
  17cc: v_mul_legacy_f32_e32 v23, v20, v20
  17d0: v_mul_legacy_f32_e32 v24, v19, v19
  17d4: v_mov_b32_e32 v25, 1
  17d8: v_mul_legacy_f32_e32 v23, 0xbf8a7fac, v23            ; 0xbf8a7fac=-1.082021f
  17e0: v_mul_legacy_f32_e32 v24, 0xbf8a7fac, v24            ; 0xbf8a7fac=-1.082021f
  17e8: v_exp_f32_e32 v23, v23
  17ec: v_exp_f32_e32 v24, v24
  17f0: v_sub_f32_e32 v23, 0x3ef1da08, v23                   ; 0x3ef1da08=0.4723666f
  17f8: v_sub_f32_e32 v24, 0x3ef1da08, v24                   ; 0x3ef1da08=0.4723666f
  1800: v_max_f32_e32 v23, 0, v23
  1804: v_max_f32_e32 v26, 0, v24
  1808: v_mov_b32_e32 v24, 1.0
  180c: v_mul_legacy_f32_e32 v23, v26, v23
  1810: v_mov_b32_e32 v26, v25
L_1814:
  1814: s_mov_b64 exec, s[2:3]
  1818: v_add_nc_u32_e32 v27, v26, v2
  181c: v_add_nc_u32_e32 v28, v25, v1
  1820: s_mov_b64 s[2:3], exec
  1824: v_cmpx_lt_i32_e32 7, v27
  1828: v_ashrrev_i32_e32 v29, 31, v27
  182c: v_lshrrev_b32_e32 v29, 29, v29
  1830: v_add_nc_u32_e32 v29, v27, v29
  1834: v_and_b32_e32 v30, -8, v29
  1838: v_ashrrev_i32_e32 v29, 3, v29
  183c: v_sub_nc_u32_e32 v27, v27, v30
  1840: s_andn2_b64 exec, s[2:3], exec
  1844: s_cbranch_execz 12                                   ; -> L_1878
  1848: v_mov_b32_e32 v29, 0
  184c: s_mov_b64 s[4:5], exec
  1850: v_cmpx_gt_i32_e32 0, v27
  1854: v_add_nc_u32_e32 v27, 1, v27
  1858: v_ashrrev_i32_e32 v29, 31, v27
  185c: v_lshrrev_b32_e32 v29, 29, v29
  1860: v_add_nc_u32_e32 v29, v27, v29
  1864: v_and_b32_e32 v30, -8, v29
  1868: v_ashrrev_i32_e32 v29, 3, v29
  186c: v_sub_nc_u32_e32 v27, v27, v30
  1870: v_add_nc_u32_e32 v29, -1, v29
  1874: v_add_nc_u32_e32 v27, 7, v27
L_1878:
  1878: s_mov_b64 exec, s[2:3]
  187c: s_mov_b64 s[2:3], exec
  1880: v_cmpx_lt_i32_e32 7, v28
  1884: v_ashrrev_i32_e32 v30, 31, v28
  1888: v_lshrrev_b32_e32 v30, 29, v30
  188c: v_add_nc_u32_e32 v30, v28, v30
  1890: v_and_b32_e32 v31, -8, v30
  1894: v_ashrrev_i32_e32 v30, 3, v30
  1898: v_sub_nc_u32_e32 v28, v28, v31
  189c: s_andn2_b64 exec, s[2:3], exec
  18a0: s_cbranch_execz 12                                   ; -> L_18d4
  18a4: v_mov_b32_e32 v30, 0
  18a8: s_mov_b64 s[4:5], exec
  18ac: v_cmpx_gt_i32_e32 0, v28
  18b0: v_add_nc_u32_e32 v28, 1, v28
  18b4: v_ashrrev_i32_e32 v30, 31, v28
  18b8: v_lshrrev_b32_e32 v30, 29, v30
  18bc: v_add_nc_u32_e32 v30, v28, v30
  18c0: v_and_b32_e32 v31, -8, v30
  18c4: v_ashrrev_i32_e32 v30, 3, v30
  18c8: v_sub_nc_u32_e32 v28, v28, v31
  18cc: v_add_nc_u32_e32 v30, -1, v30
  18d0: v_add_nc_u32_e32 v28, 7, v28
L_18d4:
  18d4: s_mov_b64 exec, s[2:3]
  18d8: v_add_nc_u32_e32 v29, v29, v9
  18dc: v_add_nc_u32_e32 v30, v30, v10
  18e0: v_mov_b32_e32 v31, 0
  18e4: v_mov_b32_e32 v32, v7
  18e8: s_mov_b64 s[4:5], exec
  18ec: image_load v33, [v29,v30], s[64:71] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  18f8: s_waitcnt vmcnt(0)
  18fc: v_cmpx_ne_u32_e32 -1, v33
  1900: s_cbranch_execz 62                                   ; -> L_19fc
  1904: s_nop 0
  1908: s_nop 0
  190c: s_nop 0
  1910: image_load v31, [v29,v30], s[56:63] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  191c: s_and_b32 s2, 1, s97
  1920: s_mov_b64 s[74:75], exec
  1924: s_cmp_eq_u32 s2, 1
  1928: s_mov_b32 s2, 0x41700000                             ; 0x41700000=15f
  1930: s_cselect_b32 s2, s2, 0x437f0000                     ; 0x437f0000=255f
  1938: v_rcp_f32_e32 v32, s2
  193c: v_readfirstlane_b32 s2, v32
  1940: v_cvt_f32_u32_e32 v32, v33
  1944: v_mul_legacy_f32_e32 v32, s2, v32
  1948: s_waitcnt vmcnt(0)
  194c: v_cvt_f32_u32_e32 v31, v31
  1950: v_cmpx_lt_u32_e32 0xff, v33
  1958: s_cbranch_execz 40                                   ; -> L_19fc
  195c: v_add_nc_u32_e32 v31, 0xffffff00, v33
  1964: v_mul_hi_u32 v32, v31, s96
  196c: v_mul_lo_u32 v33, v32, s94
  1974: v_add_nc_u32_e32 v34, 1, v32
  1978: v_sub_nc_u32_e32 v33, v31, v33
  197c: v_cmp_le_u32_e64 s[2:3], s94, v33
  1984: v_cndmask_b32_e64 v32, v32, v34, s[2:3]
  198c: v_subrev_nc_u32_e32 v34, s94, v33
  1990: v_cndmask_b32_e64 v33, v33, v34, s[2:3]
  1998: v_cmp_le_u32_e64 s[2:3], s94, v33
  19a0: v_add_nc_u32_e32 v33, 1, v32
  19a4: v_cndmask_b32_e64 v32, v32, v33, s[2:3]
  19ac: v_mul_lo_u32 v33, v32, s94
  19b4: v_lshl_add_u32 v28, v32, 3, v28
  19bc: v_sub_nc_u32_e32 v31, v31, v33
  19c0: v_mul_lo_u32 v31, s95, v31
  19c8: v_add_nc_u32_e32 v27, v31, v27
  19cc: image_load v27, [v27,v28], s[48:55] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  19d8: s_waitcnt vmcnt(0)
  19dc: v_and_b32_e32 v28, 63, v27
  19e0: v_bfe_u32 v27, v27, 6, 2
  19e8: v_cvt_f32_ubyte0_e32 v28, v28
  19ec: v_cvt_f32_ubyte0_e32 v31, v27
  19f0: v_mul_legacy_f32_e32 v28, 0x3c820821, v28            ; 0x3c820821=0.01587302f
  19f8: v_mul_legacy_f32_e32 v32, v28, v28
L_19fc:
  19fc: s_mov_b64 exec, s[4:5]
  1a00: v_add_nc_u32_e32 v26, v26, v6
  1a04: v_add_nc_u32_e32 v25, v25, v5
  1a08: v_mul_legacy_f32_e32 v24, v24, v18
  1a0c: s_mov_b64 s[74:75], exec
  1a10: image_load v25, [v26,v25], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1a1c: s_waitcnt vmcnt(0)
  1a20: v_sub_f32_e32 v25, v17, v25
  1a24: v_rcp_f32_e32 v25, v25
  1a28: v_mul_legacy_f32_e64 v25, |s6|, |v25|
  1a30: v_rcp_f32_e32 v25, v25
  1a34: v_fma_f32 v25, -v13, v25, 1.0
  1a3c: v_cmpx_lt_f32_e64 |v25|, v24
  1a44: s_cbranch_execz 37                                   ; -> L_1adc
  1a48: s_nop 0
  1a4c: s_nop 0
  1a50: s_nop 0
  1a54: image_load v24, [v29,v30], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1a60: image_load v25, [v29,v30], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1a6c: image_load v26, [v29,v30], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1a78: v_cndmask_b32_e64 v23, 1.0, v23, s[0:1]
  1a80: v_add_f32_e32 v14, v23, v14
  1a84: s_waitcnt vmcnt(2)
  1a88: v_lshrrev_b32_e32 v24, 2, v24
  1a8c: s_waitcnt vmcnt(1)
  1a90: v_cvt_f32_u32_e32 v27, v25
  1a94: v_cmp_gt_u32_e64 s[2:3], 0x100, v25
  1aa0: s_waitcnt vmcnt(0)
  1aa4: v_cvt_f32_u32_e32 v25, v26
  1aa8: v_and_b32_e32 v24, 1, v24
  1aac: v_cmp_eq_u32_e64 s[4:5], 1, v24
  1ab4: v_mul_legacy_f32_e32 v24, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  1abc: s_and_b64 s[2:3], s[4:5], s[2:3]
  1ac0: v_cndmask_b32_e64 v25, v31, v25, s[2:3]
  1ac8: v_cndmask_b32_e64 v24, v32, v24, s[2:3]
  1ad0: v_fmac_f32_e32 v15, v25, v23
  1ad4: v_fmac_f32_e32 v16, v24, v23
  1ad8: v_min_f32_e32 v12, v25, v12
L_1adc:
  1adc: s_mov_b64 exec, s[74:75]
  1ae0: s_and_saveexec_b64 s[2:3], s[72:73]
  1ae4: s_cbranch_execz 17                                   ; -> L_1b2c
  1ae8: v_mul_legacy_f32_e32 v23, 0x3f4db36c, v22            ; 0x3f4db36c=0.803519f
  1af0: v_mul_legacy_f32_e32 v24, 0xbf0c2db5, v22            ; 0xbf0c2db5=-0.5475724f
  1af8: v_fma_f32 v23, 0xbf0c2db5, v21, -v23                 ; 0xbf0c2db5=-0.5475724f
  1b04: v_fmac_f32_e32 v24, 0x3f4db36c, v21                  ; 0x3f4db36c=0.803519f
  1b0c: v_mul_legacy_f32_e32 v25, v20, v23
  1b10: v_mul_legacy_f32_e32 v24, v19, v24
  1b14: v_mov_b32_e32 v23, 0x3e02b4d0                        ; 0x3e02b4d0=0.1276429f
  1b1c: v_cvt_i32_f32_e32 v25, v25
  1b20: v_cvt_i32_f32_e32 v26, v24
  1b24: v_mov_b32_e32 v24, 0x3f78ec66                        ; 0x3f78ec66=0.9723572f
L_1b2c:
  1b2c: s_andn2_b64 exec, s[2:3], exec
  1b30: s_cbranch_execz 18                                   ; -> L_1b7c
  1b34: v_mul_legacy_f32_e32 v23, v20, v20
  1b38: v_mul_legacy_f32_e32 v24, v19, v19
  1b3c: v_mov_b32_e32 v25, 1
  1b40: v_mul_legacy_f32_e32 v23, 0xbf8a7fac, v23            ; 0xbf8a7fac=-1.082021f
  1b48: v_mul_legacy_f32_e32 v24, 0xbf8a7fac, v24            ; 0xbf8a7fac=-1.082021f
  1b50: v_exp_f32_e32 v23, v23
  1b54: v_exp_f32_e32 v24, v24
  1b58: v_sub_f32_e32 v23, 0x3ef1da08, v23                   ; 0x3ef1da08=0.4723666f
  1b60: v_sub_f32_e32 v24, 0x3ef1da08, v24                   ; 0x3ef1da08=0.4723666f
  1b68: v_max_f32_e32 v23, 0, v23
  1b6c: v_max_f32_e32 v26, 0, v24
  1b70: v_mov_b32_e32 v24, 1.0
  1b74: v_mul_legacy_f32_e32 v23, v26, v23
  1b78: v_mov_b32_e32 v26, -1
L_1b7c:
  1b7c: s_mov_b64 exec, s[2:3]
  1b80: v_add_nc_u32_e32 v27, v25, v2
  1b84: v_add_nc_u32_e32 v28, v26, v1
  1b88: s_mov_b64 s[2:3], exec
  1b8c: v_cmpx_lt_i32_e32 7, v27
  1b90: v_ashrrev_i32_e32 v29, 31, v27
  1b94: v_lshrrev_b32_e32 v29, 29, v29
  1b98: v_add_nc_u32_e32 v29, v27, v29
  1b9c: v_and_b32_e32 v30, -8, v29
  1ba0: v_ashrrev_i32_e32 v29, 3, v29
  1ba4: v_sub_nc_u32_e32 v27, v27, v30
  1ba8: s_andn2_b64 exec, s[2:3], exec
  1bac: s_cbranch_execz 12                                   ; -> L_1be0
  1bb0: v_mov_b32_e32 v29, 0
  1bb4: s_mov_b64 s[4:5], exec
  1bb8: v_cmpx_gt_i32_e32 0, v27
  1bbc: v_add_nc_u32_e32 v27, 1, v27
  1bc0: v_ashrrev_i32_e32 v29, 31, v27
  1bc4: v_lshrrev_b32_e32 v29, 29, v29
  1bc8: v_add_nc_u32_e32 v29, v27, v29
  1bcc: v_and_b32_e32 v30, -8, v29
  1bd0: v_ashrrev_i32_e32 v29, 3, v29
  1bd4: v_sub_nc_u32_e32 v27, v27, v30
  1bd8: v_add_nc_u32_e32 v29, -1, v29
  1bdc: v_add_nc_u32_e32 v27, 7, v27
L_1be0:
  1be0: s_mov_b64 exec, s[2:3]
  1be4: s_mov_b64 s[2:3], exec
  1be8: v_cmpx_lt_i32_e32 7, v28
  1bec: v_ashrrev_i32_e32 v30, 31, v28
  1bf0: v_lshrrev_b32_e32 v30, 29, v30
  1bf4: v_add_nc_u32_e32 v30, v28, v30
  1bf8: v_and_b32_e32 v31, -8, v30
  1bfc: v_ashrrev_i32_e32 v30, 3, v30
  1c00: v_sub_nc_u32_e32 v28, v28, v31
  1c04: s_andn2_b64 exec, s[2:3], exec
  1c08: s_cbranch_execz 12                                   ; -> L_1c3c
  1c0c: v_mov_b32_e32 v30, 0
  1c10: s_mov_b64 s[4:5], exec
  1c14: v_cmpx_gt_i32_e32 0, v28
  1c18: v_add_nc_u32_e32 v28, 1, v28
  1c1c: v_ashrrev_i32_e32 v30, 31, v28
  1c20: v_lshrrev_b32_e32 v30, 29, v30
  1c24: v_add_nc_u32_e32 v30, v28, v30
  1c28: v_and_b32_e32 v31, -8, v30
  1c2c: v_ashrrev_i32_e32 v30, 3, v30
  1c30: v_sub_nc_u32_e32 v28, v28, v31
  1c34: v_add_nc_u32_e32 v30, -1, v30
  1c38: v_add_nc_u32_e32 v28, 7, v28
L_1c3c:
  1c3c: s_mov_b64 exec, s[2:3]
  1c40: v_add_nc_u32_e32 v29, v29, v9
  1c44: v_add_nc_u32_e32 v30, v30, v10
  1c48: v_mov_b32_e32 v31, 0
  1c4c: v_mov_b32_e32 v32, v7
  1c50: s_mov_b64 s[4:5], exec
  1c54: image_load v33, [v29,v30], s[64:71] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1c60: s_waitcnt vmcnt(0)
  1c64: v_cmpx_ne_u32_e32 -1, v33
  1c68: s_cbranch_execz 62                                   ; -> L_1d64
  1c6c: s_nop 0
  1c70: s_nop 0
  1c74: s_nop 0
  1c78: image_load v31, [v29,v30], s[56:63] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1c84: s_and_b32 s2, 1, s97
  1c88: s_mov_b64 s[74:75], exec
  1c8c: s_cmp_eq_u32 s2, 1
  1c90: s_mov_b32 s2, 0x41700000                             ; 0x41700000=15f
  1c98: s_cselect_b32 s2, s2, 0x437f0000                     ; 0x437f0000=255f
  1ca0: v_rcp_f32_e32 v32, s2
  1ca4: v_readfirstlane_b32 s2, v32
  1ca8: v_cvt_f32_u32_e32 v32, v33
  1cac: v_mul_legacy_f32_e32 v32, s2, v32
  1cb0: s_waitcnt vmcnt(0)
  1cb4: v_cvt_f32_u32_e32 v31, v31
  1cb8: v_cmpx_lt_u32_e32 0xff, v33
  1cc0: s_cbranch_execz 40                                   ; -> L_1d64
  1cc4: v_add_nc_u32_e32 v31, 0xffffff00, v33
  1ccc: v_mul_hi_u32 v32, v31, s96
  1cd4: v_mul_lo_u32 v33, v32, s94
  1cdc: v_add_nc_u32_e32 v34, 1, v32
  1ce0: v_sub_nc_u32_e32 v33, v31, v33
  1ce4: v_cmp_le_u32_e64 s[2:3], s94, v33
  1cec: v_cndmask_b32_e64 v32, v32, v34, s[2:3]
  1cf4: v_subrev_nc_u32_e32 v34, s94, v33
  1cf8: v_cndmask_b32_e64 v33, v33, v34, s[2:3]
  1d00: v_cmp_le_u32_e64 s[2:3], s94, v33
  1d08: v_add_nc_u32_e32 v33, 1, v32
  1d0c: v_cndmask_b32_e64 v32, v32, v33, s[2:3]
  1d14: v_mul_lo_u32 v33, v32, s94
  1d1c: v_lshl_add_u32 v28, v32, 3, v28
  1d24: v_sub_nc_u32_e32 v31, v31, v33
  1d28: v_mul_lo_u32 v31, s95, v31
  1d30: v_add_nc_u32_e32 v27, v31, v27
  1d34: image_load v27, [v27,v28], s[48:55] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1d40: s_waitcnt vmcnt(0)
  1d44: v_and_b32_e32 v28, 63, v27
  1d48: v_bfe_u32 v27, v27, 6, 2
  1d50: v_cvt_f32_ubyte0_e32 v28, v28
  1d54: v_cvt_f32_ubyte0_e32 v31, v27
  1d58: v_mul_legacy_f32_e32 v28, 0x3c820821, v28            ; 0x3c820821=0.01587302f
  1d60: v_mul_legacy_f32_e32 v32, v28, v28
L_1d64:
  1d64: s_mov_b64 exec, s[4:5]
  1d68: v_add_nc_u32_e32 v25, v25, v6
  1d6c: v_add_nc_u32_e32 v26, v26, v5
  1d70: v_mul_legacy_f32_e32 v24, v24, v18
  1d74: s_mov_b64 s[74:75], exec
  1d78: image_load v25, [v25,v26], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1d84: s_waitcnt vmcnt(0)
  1d88: v_sub_f32_e32 v25, v17, v25
  1d8c: v_rcp_f32_e32 v25, v25
  1d90: v_mul_legacy_f32_e64 v25, |s6|, |v25|
  1d98: v_rcp_f32_e32 v25, v25
  1d9c: v_fma_f32 v25, -v13, v25, 1.0
  1da4: v_cmpx_lt_f32_e64 |v25|, v24
  1dac: s_cbranch_execz 37                                   ; -> L_1e44
  1db0: s_nop 0
  1db4: s_nop 0
  1db8: s_nop 0
  1dbc: image_load v24, [v29,v30], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1dc8: image_load v25, [v29,v30], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1dd4: image_load v26, [v29,v30], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1de0: v_cndmask_b32_e64 v23, 1.0, v23, s[0:1]
  1de8: v_add_f32_e32 v14, v23, v14
  1dec: s_waitcnt vmcnt(2)
  1df0: v_lshrrev_b32_e32 v24, 2, v24
  1df4: s_waitcnt vmcnt(1)
  1df8: v_cvt_f32_u32_e32 v27, v25
  1dfc: v_cmp_gt_u32_e64 s[2:3], 0x100, v25
  1e08: s_waitcnt vmcnt(0)
  1e0c: v_cvt_f32_u32_e32 v25, v26
  1e10: v_and_b32_e32 v24, 1, v24
  1e14: v_cmp_eq_u32_e64 s[4:5], 1, v24
  1e1c: v_mul_legacy_f32_e32 v24, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  1e24: s_and_b64 s[2:3], s[4:5], s[2:3]
  1e28: v_cndmask_b32_e64 v25, v31, v25, s[2:3]
  1e30: v_cndmask_b32_e64 v24, v32, v24, s[2:3]
  1e38: v_fmac_f32_e32 v15, v25, v23
  1e3c: v_fmac_f32_e32 v16, v24, v23
  1e40: v_min_f32_e32 v12, v25, v12
L_1e44:
  1e44: s_mov_b64 exec, s[74:75]
  1e48: s_and_saveexec_b64 s[2:3], s[72:73]
  1e4c: s_cbranch_execz 17                                   ; -> L_1e94
  1e50: v_mul_legacy_f32_e32 v23, 0x3d4d2e40, v21            ; 0x3d4d2e40=0.05009294f
  1e58: v_mul_legacy_f32_e32 v21, 0x3f099081, v21            ; 0x3f099081=0.5373612f
  1e60: v_fmac_f32_e32 v23, 0x3f099081, v22                  ; 0x3f099081=0.5373612f
  1e68: v_fma_f32 v21, 0x3d4d2e40, v22, -v21                 ; 0x3d4d2e40=0.05009294f
  1e74: v_mul_legacy_f32_e32 v20, v20, v23
  1e78: v_mul_legacy_f32_e32 v22, v19, v21
  1e7c: v_mov_b32_e32 v19, 0x3f0f706a                        ; 0x3f0f706a=0.5603091f
  1e84: v_cvt_i32_f32_e32 v21, v20
  1e88: v_cvt_i32_f32_e32 v22, v22
  1e8c: v_mov_b32_e32 v20, 0x3f0a2930                        ; 0x3f0a2930=0.539691f
L_1e94:
  1e94: s_andn2_b64 exec, s[2:3], exec
  1e98: s_cbranch_execz 18                                   ; -> L_1ee4
  1e9c: v_mul_legacy_f32_e32 v20, v20, v20
  1ea0: v_mul_legacy_f32_e32 v19, v19, v19
  1ea4: v_mov_b32_e32 v21, -1
  1ea8: v_mul_legacy_f32_e32 v20, 0xbf8a7fac, v20            ; 0xbf8a7fac=-1.082021f
  1eb0: v_mul_legacy_f32_e32 v19, 0xbf8a7fac, v19            ; 0xbf8a7fac=-1.082021f
  1eb8: v_exp_f32_e32 v20, v20
  1ebc: v_exp_f32_e32 v19, v19
  1ec0: v_sub_f32_e32 v20, 0x3ef1da08, v20                   ; 0x3ef1da08=0.4723666f
  1ec8: v_sub_f32_e32 v19, 0x3ef1da08, v19                   ; 0x3ef1da08=0.4723666f
  1ed0: v_max_f32_e32 v22, 0, v20
  1ed4: v_mov_b32_e32 v20, 1.0
  1ed8: v_max_f32_e32 v19, 0, v19
  1edc: v_mul_legacy_f32_e32 v19, v19, v22
  1ee0: v_mov_b32_e32 v22, 1
L_1ee4:
  1ee4: s_mov_b64 exec, s[2:3]
  1ee8: v_add_nc_u32_e32 v23, v21, v2
  1eec: v_add_nc_u32_e32 v24, v22, v1
  1ef0: s_mov_b64 s[2:3], exec
  1ef4: v_cmpx_lt_i32_e32 7, v23
  1ef8: v_ashrrev_i32_e32 v25, 31, v23
  1efc: v_lshrrev_b32_e32 v25, 29, v25
  1f00: v_add_nc_u32_e32 v25, v23, v25
  1f04: v_and_b32_e32 v26, -8, v25
  1f08: v_ashrrev_i32_e32 v25, 3, v25
  1f0c: v_sub_nc_u32_e32 v23, v23, v26
  1f10: s_andn2_b64 exec, s[2:3], exec
  1f14: s_cbranch_execz 12                                   ; -> L_1f48
  1f18: v_mov_b32_e32 v25, 0
  1f1c: s_mov_b64 s[4:5], exec
  1f20: v_cmpx_gt_i32_e32 0, v23
  1f24: v_add_nc_u32_e32 v23, 1, v23
  1f28: v_ashrrev_i32_e32 v25, 31, v23
  1f2c: v_lshrrev_b32_e32 v25, 29, v25
  1f30: v_add_nc_u32_e32 v25, v23, v25
  1f34: v_and_b32_e32 v26, -8, v25
  1f38: v_ashrrev_i32_e32 v25, 3, v25
  1f3c: v_sub_nc_u32_e32 v23, v23, v26
  1f40: v_add_nc_u32_e32 v25, -1, v25
  1f44: v_add_nc_u32_e32 v23, 7, v23
L_1f48:
  1f48: s_mov_b64 exec, s[2:3]
  1f4c: s_mov_b64 s[2:3], exec
  1f50: v_cmpx_lt_i32_e32 7, v24
  1f54: v_ashrrev_i32_e32 v26, 31, v24
  1f58: v_lshrrev_b32_e32 v26, 29, v26
  1f5c: v_add_nc_u32_e32 v26, v24, v26
  1f60: v_and_b32_e32 v27, -8, v26
  1f64: v_ashrrev_i32_e32 v26, 3, v26
  1f68: v_sub_nc_u32_e32 v24, v24, v27
  1f6c: s_andn2_b64 exec, s[2:3], exec
  1f70: s_cbranch_execz 12                                   ; -> L_1fa4
  1f74: v_mov_b32_e32 v26, 0
  1f78: s_mov_b64 s[4:5], exec
  1f7c: v_cmpx_gt_i32_e32 0, v24
  1f80: v_add_nc_u32_e32 v24, 1, v24
  1f84: v_ashrrev_i32_e32 v26, 31, v24
  1f88: v_lshrrev_b32_e32 v26, 29, v26
  1f8c: v_add_nc_u32_e32 v26, v24, v26
  1f90: v_and_b32_e32 v27, -8, v26
  1f94: v_ashrrev_i32_e32 v26, 3, v26
  1f98: v_sub_nc_u32_e32 v24, v24, v27
  1f9c: v_add_nc_u32_e32 v26, -1, v26
  1fa0: v_add_nc_u32_e32 v24, 7, v24
L_1fa4:
  1fa4: s_mov_b64 exec, s[2:3]
  1fa8: v_add_nc_u32_e32 v9, v25, v9
  1fac: v_add_nc_u32_e32 v10, v26, v10
  1fb0: v_mov_b32_e32 v25, 0
  1fb4: v_mov_b32_e32 v26, v7
  1fb8: s_mov_b64 s[4:5], exec
  1fbc: image_load v27, v[9:10], s[64:71] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1fc4: s_waitcnt vmcnt(0)
  1fc8: v_cmpx_ne_u32_e32 -1, v27
  1fcc: s_cbranch_execz 60                                   ; -> L_20c0
  1fd0: s_nop 0
  1fd4: s_nop 0
  1fd8: s_nop 0
  1fdc: image_load v25, v[9:10], s[56:63] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1fe4: s_and_b32 s2, 1, s97
  1fe8: v_cvt_f32_u32_e32 v28, v27
  1fec: s_cmp_eq_u32 s2, 1
  1ff0: s_mov_b32 s2, 0x41700000                             ; 0x41700000=15f
  1ff8: s_mov_b64 s[56:57], exec
  1ffc: s_cselect_b32 s2, s2, 0x437f0000                     ; 0x437f0000=255f
  2004: v_rcp_f32_e32 v26, s2
  2008: v_mul_legacy_f32_e32 v26, v28, v26
  200c: s_waitcnt vmcnt(0)
  2010: v_cvt_f32_u32_e32 v25, v25
  2014: v_cmpx_lt_u32_e32 0xff, v27
  201c: s_cbranch_execz 40                                   ; -> L_20c0
  2020: v_add_nc_u32_e32 v25, 0xffffff00, v27
  2028: v_mul_hi_u32 v26, v25, s96
  2030: v_mul_lo_u32 v27, v26, s94
  2038: v_add_nc_u32_e32 v28, 1, v26
  203c: v_sub_nc_u32_e32 v27, v25, v27
  2040: v_cmp_le_u32_e64 s[2:3], s94, v27
  2048: v_subrev_nc_u32_e32 v29, s94, v27
  204c: v_cndmask_b32_e64 v26, v26, v28, s[2:3]
  2054: v_cndmask_b32_e64 v27, v27, v29, s[2:3]
  205c: v_add_nc_u32_e32 v28, 1, v26
  2060: v_cmp_le_u32_e64 s[2:3], s94, v27
  2068: v_cndmask_b32_e64 v26, v26, v28, s[2:3]
  2070: v_mul_lo_u32 v27, v26, s94
  2078: v_lshl_add_u32 v24, v26, 3, v24
  2080: v_sub_nc_u32_e32 v25, v25, v27
  2084: v_mul_lo_u32 v25, s95, v25
  208c: v_add_nc_u32_e32 v23, v25, v23
  2090: image_load v23, [v23,v24], s[48:55] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  209c: s_waitcnt vmcnt(0)
  20a0: v_and_b32_e32 v24, 63, v23
  20a4: v_bfe_u32 v23, v23, 6, 2
  20ac: v_cvt_f32_ubyte0_e32 v24, v24
  20b0: v_cvt_f32_ubyte0_e32 v25, v23
  20b4: v_mul_legacy_f32_e32 v24, 0x3c820821, v24            ; 0x3c820821=0.01587302f
  20bc: v_mul_legacy_f32_e32 v26, v24, v24
L_20c0:
  20c0: s_mov_b64 exec, s[4:5]
  20c4: v_add_nc_u32_e32 v21, v21, v6
  20c8: v_add_nc_u32_e32 v22, v22, v5
  20cc: v_mul_legacy_f32_e32 v6, v20, v18
  20d0: image_load v23, v[21:22], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  20d8: s_waitcnt vmcnt(0)
  20dc: v_sub_f32_e32 v5, v17, v23
  20e0: v_rcp_f32_e32 v5, v5
  20e4: v_mul_legacy_f32_e64 v5, |s6|, |v5|
  20ec: s_mov_b64 s[6:7], exec
  20f0: v_rcp_f32_e32 v23, v5
  20f4: v_fma_f32 v5, -v13, v23, 1.0
  20fc: v_cmpx_lt_f32_e64 |v5|, v6
  2104: s_cbranch_execz 34                                   ; -> L_2190
  2108: s_nop 0
  210c: s_nop 0
  2110: s_nop 0
  2114: image_load v5, v[9:10], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  211c: image_load v6, v[9:10], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2124: image_load v9, v[9:10], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  212c: s_waitcnt vmcnt(2)
  2130: v_lshrrev_b32_e32 v5, 2, v5
  2134: s_waitcnt vmcnt(1)
  2138: v_cvt_f32_u32_e32 v10, v6
  213c: v_cmp_gt_u32_e64 s[2:3], 0x100, v6
  2148: s_waitcnt vmcnt(0)
  214c: v_cvt_f32_u32_e32 v6, v9
  2150: v_cndmask_b32_e64 v9, 1.0, v19, s[0:1]
  2158: v_and_b32_e32 v5, 1, v5
  215c: v_add_f32_e32 v14, v9, v14
  2160: v_cmp_eq_u32_e64 s[4:5], 1, v5
  2168: v_mul_legacy_f32_e32 v5, 0x3b808081, v10             ; 0x3b808081=0.003921569f
  2170: s_and_b64 s[2:3], s[4:5], s[2:3]
  2174: v_cndmask_b32_e64 v6, v25, v6, s[2:3]
  217c: v_cndmask_b32_e64 v19, v26, v5, s[2:3]
  2184: v_fmac_f32_e32 v15, v6, v9
  2188: v_fmac_f32_e32 v16, v19, v9
  218c: v_min_f32_e32 v12, v6, v12
L_2190:
  2190: s_mov_b64 exec, s[6:7]
  2194: v_rcp_f32_e32 v6, v14
  2198: v_cmp_eq_f32_e64 s[2:3], 0, v14
  21a0: v_cmp_lt_f32_e64 s[4:5], 0x41200000, v11             ; 0x41200000=10f
  21ac: v_cmp_eq_f32_e64 s[0:1], 0, v12
  21b4: v_mul_legacy_f32_e32 v5, v6, v16
  21b8: v_mul_legacy_f32_e32 v6, v6, v15
  21bc: v_cndmask_b32_e64 v5, v5, v7, s[2:3]
  21c4: v_lshlrev_b32_e32 v7, 3, v0
  21c8: v_cndmask_b32_e64 v6, v6, v8, s[2:3]
  21d0: s_and_b64 s[2:3], s[4:5], vcc
  21d4: v_cvt_f16_f32_e32 v9, v5
  21d8: v_add_lshl_u32 v7, v1, v7, 2
  21e0: v_cvt_f16_f32_sdwa v9, v13 dst_sel:WORD_1 dst_unused:UNUSED_PRESERVE src0_sel:DWORD
  21e8: ds_write_b32 v7, v9
  21f0: s_waitcnt lgkmcnt(0)
  21f4: s_and_saveexec_b64 s[2:3], s[2:3]
  21f8: s_cbranch_execz 0x74                                 ; -> L_23cc
  21fc: v_add_nc_u32_e32 v7, -2, v0
  2200: v_med3_i32 v8, v1, 0, 7
  2208: s_mov_b64 s[4:5], exec
  220c: s_mov_b64 s[6:7], exec
  2210: v_med3_i32 v7, v7, 0, 7
  2218: v_lshlrev_b32_e32 v10, 3, v8
  221c: v_add_nc_u32_e32 v8, v10, v7
L_2220:
  2220: v_readfirstlane_b32 s16, v8
  2224: v_cmpx_eq_u32_e32 s16, v8
  2228: v_readlane_b32 s16, v5, s16
  2230: v_mov_b32_e32 v11, s16
  2234: s_andn2_wrexec_b64 s[6:7], s[6:7]
  2238: s_cbranch_execnz -7                                  ; -> L_2220
  223c: s_mov_b64 exec, s[4:5]
  2240: v_add_nc_u32_e32 v8, 2, v0
  2244: v_add_f32_e32 v9, v11, v5
  2248: s_mov_b64 s[4:5], exec
  224c: s_mov_b64 s[6:7], exec
  2250: v_med3_i32 v8, v8, 0, 7
  2258: v_add_nc_u32_e32 v10, v10, v8
  225c: s_nop 0
L_2260:
  2260: v_readfirstlane_b32 s16, v10
  2264: v_cmpx_eq_u32_e32 s16, v10
  2268: v_readlane_b32 s16, v5, s16
  2270: v_mov_b32_e32 v11, s16
  2274: s_andn2_wrexec_b64 s[6:7], s[6:7]
  2278: s_cbranch_execnz -7                                  ; -> L_2260
  227c: s_mov_b64 exec, s[4:5]
  2280: v_add_nc_u32_e32 v10, 2, v1
  2284: v_add_f32_e32 v11, v11, v9
  2288: s_mov_b64 s[4:5], exec
  228c: s_mov_b64 s[6:7], exec
  2290: v_med3_i32 v12, v10, 0, 7
  2298: v_med3_i32 v10, v0, 0, 7
  22a0: v_lshlrev_b32_e32 v13, 3, v12
  22a4: v_add_nc_u32_e32 v9, v13, v10
L_22a8:
  22a8: v_readfirstlane_b32 s16, v9
  22ac: v_cmpx_eq_u32_e32 s16, v9
  22b0: v_readlane_b32 s16, v5, s16
  22b8: v_mov_b32_e32 v12, s16
  22bc: s_andn2_wrexec_b64 s[6:7], s[6:7]
  22c0: s_cbranch_execnz -7                                  ; -> L_22a8
  22c4: s_mov_b64 exec, s[4:5]
  22c8: v_add_nc_u32_e32 v9, -2, v1
  22cc: v_add_f32_e32 v11, v12, v11
  22d0: s_mov_b64 s[4:5], exec
  22d4: s_mov_b64 s[6:7], exec
  22d8: v_med3_i32 v9, v9, 0, 7
  22e0: v_lshlrev_b32_e32 v9, 3, v9
  22e4: v_add_nc_u32_e32 v10, v9, v10
L_22e8:
  22e8: v_readfirstlane_b32 s16, v10
  22ec: v_cmpx_eq_u32_e32 s16, v10
  22f0: v_readlane_b32 s16, v5, s16
  22f8: v_mov_b32_e32 v12, s16
  22fc: s_andn2_wrexec_b64 s[6:7], s[6:7]
  2300: s_cbranch_execnz -7                                  ; -> L_22e8
  2304: s_mov_b64 exec, s[4:5]
  2308: v_add_f32_e32 v10, v12, v11
  230c: v_add_nc_u32_e32 v11, v9, v7
  2310: s_mov_b64 s[4:5], exec
  2314: s_mov_b64 s[6:7], exec
L_2318:
  2318: v_readfirstlane_b32 s16, v11
  231c: v_cmpx_eq_u32_e32 s16, v11
  2320: v_readlane_b32 s16, v5, s16
  2328: v_mov_b32_e32 v12, s16
  232c: s_andn2_wrexec_b64 s[6:7], s[6:7]
  2330: s_cbranch_execnz -7                                  ; -> L_2318
  2334: s_mov_b64 exec, s[4:5]
  2338: v_add_f32_e32 v10, v12, v10
  233c: v_add_nc_u32_e32 v11, v13, v8
  2340: s_mov_b64 s[4:5], exec
  2344: s_mov_b64 s[6:7], exec
L_2348:
  2348: v_readfirstlane_b32 s16, v11
  234c: v_cmpx_eq_u32_e32 s16, v11
  2350: v_readlane_b32 s16, v5, s16
  2358: v_mov_b32_e32 v12, s16
  235c: s_andn2_wrexec_b64 s[6:7], s[6:7]
  2360: s_cbranch_execnz -7                                  ; -> L_2348
  2364: s_mov_b64 exec, s[4:5]
  2368: v_add_f32_e32 v10, v12, v10
  236c: v_add_nc_u32_e32 v0, v13, v7
  2370: s_mov_b64 s[4:5], exec
  2374: s_mov_b64 s[6:7], exec
L_2378:
  2378: v_readfirstlane_b32 s16, v0
  237c: v_cmpx_eq_u32_e32 s16, v0
  2380: v_readlane_b32 s16, v5, s16
  2388: v_mov_b32_e32 v7, s16
  238c: s_andn2_wrexec_b64 s[6:7], s[6:7]
  2390: s_cbranch_execnz -7                                  ; -> L_2378
  2394: s_mov_b64 exec, s[4:5]
  2398: v_add_f32_e32 v0, v7, v10
  239c: v_add_nc_u32_e32 v7, v9, v8
  23a0: s_mov_b64 s[4:5], exec
  23a4: s_mov_b64 s[6:7], exec
L_23a8:
  23a8: v_readfirstlane_b32 s16, v7
  23ac: v_cmpx_eq_u32_e32 s16, v7
  23b0: v_readlane_b32 s16, v5, s16
  23b8: v_mov_b32_e32 v11, s16
  23bc: s_andn2_wrexec_b64 s[6:7], s[6:7]
  23c0: s_cbranch_execnz -7                                  ; -> L_23a8
  23c4: s_mov_b64 exec, s[4:5]
  23c8: v_add_f32_e32 v5, v11, v0
L_23cc:
  23cc: s_mov_b64 exec, s[2:3]
  23d0: v_sqrt_f32_e32 v0, v5
  23d4: v_add_f32_e32 v5, 0.5, v6
  23d8: v_or_b32_e32 v4, v4, v2
  23dc: v_cvt_u32_f32_e32 v5, v5
  23e0: v_fma_f32 v0, 0x427c0000, v0, 0.5                    ; 0x427c0000=63f
  23ec: v_cndmask_b32_e64 v5, v5, 0, s[0:1]
  23f4: v_cvt_u32_f32_e32 v0, v0
  23f8: v_min_u32_e32 v5, 3, v5
  23fc: v_lshl_or_b32 v0, v5, 6, v0
  2404: v_add_nc_u32_e32 v5, v3, v1
  2408: v_mov_b32_e32 v1, v0
  240c: v_mov_b32_e32 v2, v0
  2410: v_mov_b32_e32 v3, v0
  2414: image_store v[0:3], v[4:5], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_241c:
  241c: s_endpgm
  2420: s_endpgm

; === EMBEDDED CONSTANT POOL (64 bytes / 16 dwords) ===
;   +0000: 0xfffffffe 0x00000002 0x00000000 0x00000000  | f32: NaN/Inf 2.8026e-45          0          0
;   +0010: 0xfffffffe 0x00000002 0xfffffffe 0x00000002  | f32: NaN/Inf 2.8026e-45 NaN/Inf 2.8026e-45
;   +0020: 0x00000000 0x00000000 0x00000002 0xfffffffe  | f32:          0          0 2.8026e-45 NaN/Inf
;   +0030: 0xfffffffe 0x00000002 0x00000002 0xfffffffe  | f32: NaN/Inf 2.8026e-45 2.8026e-45 NaN/Inf
