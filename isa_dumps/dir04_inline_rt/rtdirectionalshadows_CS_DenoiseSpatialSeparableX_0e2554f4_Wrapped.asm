; ============================================================================
; SHADER: rtdirectionalshadows:CS_DenoiseSpatialSeparableX_0e2554f4_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x690 (1320B, header) | INSNS: 238 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (8 entries):
;   sampler root=immediate_sampler slot=19 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1a0 (416) reg=205 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=385 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=366 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=364 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 44 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=22 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=22 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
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
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=0 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=385 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=366 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=364 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=368 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=44 tbl_off=0x028
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b64 s[32:33], exec
  0008: s_wqm_b64 exec, exec
  000c: s_mov_b32 s16, s5
  0010: s_mov_b32 s17, 0
  0014: v_lshl_add_u32 v18, s6, 3, v0
  001c: s_load_dwordx4 s[24:27], s[16:17], null
  0024: v_lshl_add_u32 v1, s7, 3, v1
  002c: v_cvt_f32_u32_e32 v2, v18
  0030: v_cvt_f32_u32_e32 v3, v1
  0034: v_add_f32_e32 v2, 0.5, v2
  0038: v_add_f32_e32 v3, 0.5, v3
  003c: s_waitcnt lgkmcnt(0)
  0040: s_buffer_load_dwordx2 s[0:1], s[24:27], 76
  0048: s_waitcnt lgkmcnt(0)
  004c: v_mul_f32_e32 v2, s0, v2
  0050: v_mul_f32_e32 v3, s1, v3
  0054: v_cmp_gt_f32_e32 vcc, 0, v2
  0058: v_cmp_le_f32_e64 s[2:3], 1.0, v2
  0060: v_cmp_gt_f32_e64 s[0:1], 0, v3
  0068: v_cmp_le_f32_e64 s[6:7], 1.0, v3
  0070: s_or_b64 s[2:3], s[2:3], vcc
  0074: s_or_b64 s[0:1], s[6:7], s[0:1]
  0078: s_or_b64 s[0:1], s[2:3], s[0:1]
  007c: s_xor_b64 s[0:1], s[0:1], -1
  0080: s_and_saveexec_b64 s[0:1], s[0:1]
  0084: s_cbranch_execz 0x127                                ; -> L_0524
  0088: s_mov_b32 s5, 0
  008c: s_movk_i32 s8, 0x92
  0090: s_load_dwordx8 s[0:7], s[4:5], 0x680
  0098: s_mov_b32 s9, 0xc00000
  00a0: s_mov_b32 s10, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  00a8: s_mov_b32 s11, 0
  00ac: s_load_dwordx4 s[28:31], s[16:17], 0xc0
  00b4: s_mov_b64 s[18:19], exec
  00b8: s_waitcnt lgkmcnt(0)
  00bc: image_load v[4:6], [v18,v1], s[0:7] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  00c8: v_nop
  00cc: s_load_dwordx8 s[0:7], s[16:17], 32
  00d4: s_waitcnt lgkmcnt(0)
  00d8: image_sample v7, v[2:3], s[0:7], s[8:11] dmask:0x1 dim:SQ_RSRC_IMG_2D
  00e0: v_nop
  00e4: s_load_dwordx8 s[0:7], s[16:17], 64
  00ec: s_buffer_load_dwordx4 s[8:11], s[28:31], 0x80
  00f4: s_waitcnt lgkmcnt(0)
  00f8: image_load v2, [v18,v1], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0104: s_waitcnt vmcnt(2)
  0108: v_mul_f32_e32 v3, 0x437f0000, v4                     ; 0x437f0000=255f
  0110: v_mul_f32_e32 v4, 0x437f0000, v5                     ; 0x437f0000=255f
  0118: v_mul_f32_e32 v5, 0x437f0000, v6                     ; 0x437f0000=255f
  0120: v_cvt_u32_f32_e32 v3, v3
  0124: v_cvt_u32_f32_e32 v4, v4
  0128: v_cvt_u32_f32_e32 v5, v5
  012c: v_lshl_or_b32 v3, v4, 8, v3
  0134: v_lshl_or_b32 v4, v5, 16, v3
  013c: v_and_b32_e32 v3, 0xfff, v3
  0144: v_bfe_u32 v4, v4, 12, 12
  014c: v_cvt_f32_u32_e32 v3, v3
  0150: v_cvt_f32_u32_e32 v4, v4
  0154: v_mul_f32_e32 v3, 0x39800801, v3                     ; 0x39800801=0.0002442003f
  015c: v_mul_f32_e32 v4, 0x39800801, v4                     ; 0x39800801=0.0002442003f
  0164: v_mad_f32 v3, v3, 2.0, -1.0
  016c: v_mad_f32 v11, v4, 2.0, -1.0
  0174: v_sub_f32_e64 v5, 1.0, |v3|
  017c: v_cmp_le_f32_e32 vcc, 0, v11
  0180: v_sub_f32_e64 v5, v5, |v11|
  0188: v_max_f32_e64 v6, -v5, -v5 clamp
  0190: v_cndmask_b32_e64 v8, v6, -v6, vcc
  0198: v_cmp_le_f32_e32 vcc, 0, v3
  019c: v_add_f32_e32 v4, v11, v8
  01a0: v_cndmask_b32_e64 v6, v6, -v6, vcc
  01a8: v_add_f32_e32 v3, v3, v6
  01ac: v_mul_f32_e32 v6, v4, v4
  01b0: v_mac_f32_e32 v6, v3, v3
  01b4: v_mac_f32_e32 v6, v5, v5
  01b8: v_rsq_f32_e32 v10, v6
  01bc: v_mul_f32_e32 v4, v4, v10
  01c0: v_mul_f32_e32 v6, v3, v10
  01c4: v_mul_f32_e32 v5, v5, v10
  01c8: v_mul_f32_e32 v3, s9, v4
  01cc: v_mac_f32_e32 v3, s8, v6
  01d0: s_mov_b32 s8, 0xbe593484                             ; 0xbe593484=-0.2121144f
  01d8: v_mac_f32_e32 v3, s10, v5
  01dc: v_mad_f32 v9, |v3|, s8, 0x3fc90da4                   ; 0x3fc90da4=1.570729f
  01e8: v_mul_f32_e64 v8, |v3|, |v3|
  01f0: v_sub_f32_e64 v10, 1.0, |v3|
  01f8: s_load_dwordx8 s[8:15], s[16:17], 0xa0
  0200: v_mul_f32_e64 v3, |v3|, v8
  0208: v_mac_f32_e32 v9, 0x3d981627, v8                     ; 0x3d981627=0.074261f
  0210: v_sqrt_f32_e32 v8, v10
  0214: v_mac_f32_e32 v9, 0xbc996e30, v3                     ; 0xbc996e30=-0.0187293f
  021c: v_mul_f32_e32 v3, v8, v9
  0220: s_waitcnt vmcnt(1)
  0224: v_mul_f32_e32 v8, 0x42400000, v7                     ; 0x42400000=48f
  022c: v_mul_f32_e32 v3, 0x3f22f983, v3                     ; 0x3f22f983=0.6366197f
  0234: v_mul_f32_e32 v10, v8, v3
  0238: v_mad_f32 v7, 0x42400000, v7, -v10                   ; 0x42400000=48f
  0244: v_mac_f32_e32 v10, 0x3e800000, v7                    ; 0x3e800000=0.25f
  024c: v_cmpx_gt_f32_e32 0.5, v10
  0250: s_cbranch_execz 12                                   ; -> L_0284
  0254: s_and_saveexec_b64 s[20:21], s[32:33]
  0258: s_cbranch_execz 8                                    ; -> L_027c
  025c: s_waitcnt vmcnt(0)
  0260: v_mov_b32_e32 v3, v2
  0264: v_mov_b32_e32 v4, v2
  0268: v_mov_b32_e32 v5, v2
  026c: s_waitcnt lgkmcnt(0)
  0270: image_store v[2:5], [v18,v1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_027c:
  027c: s_mov_b64 exec, s[20:21]
  0280: s_waitcnt vmcnt(0)
L_0284:
  0284: s_andn2_b64 exec, s[18:19], exec
  0288: s_cbranch_execz 0xa6                                 ; -> L_0524
  028c: s_load_dwordx8 s[16:23], s[16:17], 96
  0294: s_buffer_load_dwordx4 s[28:31], s[28:31], 0xa0
  029c: s_buffer_load_dwordx2 s[24:25], s[24:27], 8
  02a4: v_min_f32_e32 v3, 0x42400000, v10                    ; 0x42400000=48f
  02ac: s_waitcnt vmcnt(0)
  02b0: v_cvt_f32_ubyte0_e32 v9, v2
  02b4: v_bfe_u32 v2, v2, 8, 4
  02bc: s_mov_b64 s[26:27], exec
  02c0: v_cmp_gt_f32_e32 vcc, 0x41800000, v3                 ; 0x41800000=16f
  02c8: v_mul_legacy_f32_e32 v9, 0x3b808081, v9              ; 0x3b808081=0.003921569f
  02d0: v_ceil_f32_e32 v10, v3
  02d4: v_cvt_f32_ubyte0_e32 v20, v2
  02d8: s_waitcnt lgkmcnt(0)
  02dc: image_load v7, [v18,v1], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  02e8: v_mul_f32_e32 v8, s29, v4
  02ec: v_add_f32_e64 v4, s25, 1.0
  02f4: s_mov_b32 s25, 0x3b8f5c29                            ; 0x3b8f5c29=0.004375f
  02fc: v_mac_f32_e32 v8, s28, v6
  0300: v_mac_f32_e32 v8, s30, v5
  0304: v_max_f32_e64 v5, v3, v3 clamp
  030c: v_sub_f32_e64 v12, 1.0, |v8|
  0314: v_mul_legacy_f32_e32 v21, v20, v5
  0318: s_waitcnt vmcnt(0)
  031c: v_sub_f32_e32 v6, v4, v7
  0320: v_cndmask_b32_e64 v7, 3, 2, vcc
  0328: v_cmp_ngt_f32_e32 vcc, 4.0, v3
  032c: v_rcp_f32_e32 v11, v6
  0330: v_mul_legacy_f32_e32 v6, v9, v9
  0334: v_cvt_i32_f32_e32 v9, v10
  0338: v_cndmask_b32_e32 v23, 1, v7, vcc
  033c: v_fma_f32 v10, v12, s25, 0x3a23d70a                  ; 0x3a23d70a=0.000625f
  0348: v_mul_legacy_f32_e32 v6, v6, v5
  034c: v_mul_legacy_f32_e64 v11, |s24|, |v11|
  0354: v_cmpx_lt_i32_e32 v23, v9
  0358: s_cbranch_execz 87                                   ; -> L_04b8
  035c: v_mov_b32_e32 v12, v23
  0360: s_mov_b64 s[28:29], exec
  0364: s_mov_b64 s[30:31], exec
  0368: s_branch 3                                           ; -> L_0378
  036c: s_nop 0
L_0370:
  0370: s_and_b64 exec, s[34:35], s[30:31]
  0374: s_nop 0
L_0378:
  0378: v_sub_nc_u32_e32 v15, v18, v12
  037c: v_cvt_f32_i32_e32 v16, v12
  0380: s_mov_b64 s[34:35], exec
  0384: image_load v13, [v15,v1], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0390: v_mul_legacy_f32_e32 v14, v16, v10
  0394: v_sub_f32_e64 v8, v3, v16 clamp
  039c: s_waitcnt vmcnt(0)
  03a0: v_sub_f32_e32 v13, v4, v13
  03a4: v_rcp_f32_e32 v13, v13
  03a8: v_mul_legacy_f32_e64 v13, |s24|, |v13|
  03b0: v_rcp_f32_e32 v13, v13
  03b4: v_fma_f32 v17, -v11, v13, 1.0
  03bc: v_cmpx_lt_f32_e64 |v17|, v14
  03c4: s_cbranch_execz 18                                   ; -> L_0410
  03c8: s_nop 0
  03cc: s_nop 0
  03d0: s_nop 0
  03d4: image_load v15, [v15,v1], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  03e0: v_add_f32_e32 v5, v8, v5
  03e4: s_waitcnt vmcnt(0)
  03e8: v_cvt_f32_ubyte0_e32 v16, v15
  03ec: v_bfe_u32 v15, v15, 8, 4
  03f4: v_mul_legacy_f32_e32 v16, 0x3b808081, v16            ; 0x3b808081=0.003921569f
  03fc: v_cvt_f32_ubyte0_e32 v15, v15
  0400: v_mul_legacy_f32_e32 v19, v16, v16
  0404: v_fmac_f32_e32 v21, v15, v8
  0408: v_min_f32_e32 v20, v15, v20
  040c: v_fmac_f32_e32 v6, v19, v8
L_0410:
  0410: s_mov_b64 exec, s[34:35]
  0414: v_add_nc_u32_e32 v15, v12, v18
  0418: s_mov_b64 s[34:35], exec
  041c: image_load v19, [v15,v1], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0428: s_waitcnt vmcnt(0)
  042c: v_sub_f32_e32 v16, v4, v19
  0430: v_rcp_f32_e32 v16, v16
  0434: v_mul_legacy_f32_e64 v16, |s24|, |v16|
  043c: v_rcp_f32_e32 v16, v16
  0440: v_fma_f32 v16, -v11, v16, 1.0
  0448: v_cmpx_lt_f32_e64 |v16|, v14
  0450: s_cbranch_execz 19                                   ; -> L_04a0
  0454: s_nop 0
  0458: s_nop 0
  045c: s_nop 0
  0460: s_nop 0
  0464: image_load v14, [v15,v1], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0470: v_add_f32_e32 v5, v5, v8
  0474: s_waitcnt vmcnt(0)
  0478: v_cvt_f32_ubyte0_e32 v15, v14
  047c: v_bfe_u32 v14, v14, 8, 4
  0484: v_mul_legacy_f32_e32 v15, 0x3b808081, v15            ; 0x3b808081=0.003921569f
  048c: v_cvt_f32_ubyte0_e32 v14, v14
  0490: v_mul_legacy_f32_e32 v15, v15, v15
  0494: v_fmac_f32_e32 v21, v14, v8
  0498: v_min_f32_e32 v20, v14, v20
  049c: v_fmac_f32_e32 v6, v15, v8
L_04a0:
  04a0: s_mov_b64 exec, s[34:35]
  04a4: v_add_nc_u32_e32 v12, v12, v23
  04a8: s_mov_b64 s[34:35], exec
  04ac: v_cmpx_ge_i32_e32 v12, v9
  04b0: s_andn2_b64 s[30:31], s[30:31], exec
  04b4: s_cbranch_scc1 -82                                   ; -> L_0370
L_04b8:
  04b8: s_mov_b64 exec, s[26:27]
  04bc: s_and_saveexec_b64 s[0:1], s[32:33]
  04c0: s_cbranch_execz 24                                   ; -> L_0524
  04c4: v_rcp_f32_e32 v3, v5
  04c8: v_cmp_lt_f32_e32 vcc, 0, v5
  04cc: v_mul_legacy_f32_e32 v4, v3, v6
  04d0: v_mul_legacy_f32_e32 v3, v3, v21
  04d4: v_cndmask_b32_e32 v4, v6, v4, vcc
  04d8: v_cndmask_b32_e32 v3, v21, v3, vcc
  04dc: v_cmp_lg_f32_e32 vcc, 0, v20
  04e0: v_sqrt_f32_e32 v4, v4
  04e4: v_add_f32_e32 v3, 0.5, v3
  04e8: v_cvt_u32_f32_e32 v3, v3
  04ec: v_fma_f32 v4, 0x437f0000, v4, 0.5                    ; 0x437f0000=255f
  04f8: v_cndmask_b32_e32 v2, 0, v3, vcc
  04fc: v_cvt_u32_f32_e32 v3, v4
  0500: v_min_u32_e32 v2, 15, v2
  0504: v_lshl_or_b32 v2, v2, 8, v3
  050c: v_mov_b32_e32 v3, v2
  0510: v_mov_b32_e32 v4, v2
  0514: v_mov_b32_e32 v5, v2
  0518: image_store v[2:5], [v18,v1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_0524:
  0524: s_endpgm
