; ============================================================================
; SHADER: lens_flares:CS_GenerateNonPowerOfTwoAlongXMips_fc908f05_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x6b8 (1360B, header) | INSNS: 242 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (7 entries):
;   sampler root=immediate_sampler slot= 8 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=191 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 33 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 34 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 32 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 31 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 22 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=67 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=192 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=193 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=104 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=72 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=73 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=22 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=191 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=33 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=34 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=32 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=31 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s12, s5
  0008: s_mov_b32 s13, 0
  000c: v_lshl_add_u32 v2, s6, 3, v0
  0014: s_load_dwordx4 s[8:11], s[12:13], 0xa0
  001c: v_lshl_add_u32 v3, s7, 3, v1
  0024: s_waitcnt lgkmcnt(0)
  0028: s_buffer_load_dwordx2 s[0:1], s[8:11], 8
  0030: s_waitcnt lgkmcnt(0)
  0034: v_cmp_le_u32_e32 vcc, s0, v2
  0038: v_cmp_le_u32_e64 s[0:1], s1, v3
  0040: s_or_b64 s[0:1], vcc, s[0:1]
  0044: s_xor_b64 s[0:1], s[0:1], -1
  0048: s_and_saveexec_b64 s[0:1], s[0:1]
  004c: s_cbranch_execz 0x13f                                ; -> L_054c
  0050: s_buffer_load_dwordx2 s[14:15], s[8:11], null
  0058: s_buffer_load_dword s16, s[8:11], 16
  0060: s_load_dwordx8 s[0:7], s[12:13], null
  0068: v_cvt_f32_u32_e32 v12, v3
  006c: v_cvt_f32_u32_e32 v13, v2
  0070: s_movk_i32 s8, 0x92
  0074: s_mov_b32 s9, 0xc00000
  007c: s_mov_b32 s10, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0084: v_add_f32_e32 v4, 1.0, v12
  0088: s_mov_b32 s11, 0
  008c: v_add_f32_e32 v16, -0.5, v13
  0090: v_add_f32_e32 v17, -0.5, v12
  0094: v_add_f32_e32 v18, 0.5, v13
  0098: s_waitcnt lgkmcnt(0)
  009c: v_mul_legacy_f32_e32 v8, s14, v13
  00a0: v_mul_legacy_f32_e32 v14, s15, v12
  00a4: v_mul_legacy_f32_e32 v15, s15, v4
  00a8: v_mul_legacy_f32_e32 v16, s14, v16
  00ac: v_mul_legacy_f32_e32 v17, s15, v17
  00b0: v_mul_legacy_f32_e32 v18, s14, v18
  00b4: image_sample_lz v[4:7], [v8,v14], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  00c0: image_sample_lz v[19:22], [v8,v15], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  00cc: s_cmp_eq_u32 s16, 1
  00d0: s_waitcnt vmcnt(0)
  00d4: v_add_f32_e32 v19, v19, v4
  00d8: v_add_f32_e32 v20, v20, v5
  00dc: v_add_f32_e32 v21, v21, v6
  00e0: v_add_f32_e32 v22, v22, v7
  00e4: image_sample_lz v[4:7], v[16:17], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  00ec: image_sample_lz v[8:11], [v18,v17], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  00f8: s_waitcnt vmcnt(0)
  00fc: v_add_f32_e32 v8, v8, v4
  0100: v_add_f32_e32 v4, 1.0, v13
  0104: v_add_f32_e32 v9, v9, v5
  0108: v_add_f32_e32 v10, v10, v6
  010c: v_add_f32_e32 v11, v11, v7
  0110: v_mul_legacy_f32_e32 v23, s14, v4
  0114: image_sample_lz v[4:7], [v23,v14], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  0120: s_waitcnt vmcnt(0)
  0124: v_add_f32_e32 v14, v19, v4
  0128: v_add_f32_e32 v4, 0x3fc00000, v13                    ; 0x3fc00000=1.5f
  0130: v_add_f32_e32 v19, v20, v5
  0134: v_add_f32_e32 v20, v21, v6
  0138: v_add_f32_e32 v21, v22, v7
  013c: v_mul_legacy_f32_e32 v13, s14, v4
  0140: image_sample_lz v[4:7], [v13,v17], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  014c: s_waitcnt vmcnt(0)
  0150: v_add_f32_e32 v22, v8, v4
  0154: v_add_f32_e32 v8, v9, v5
  0158: v_add_f32_e32 v10, v10, v6
  015c: v_add_f32_e32 v11, v11, v7
  0160: image_sample_lz v[4:7], [v23,v15], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  016c: v_add_f32_e32 v15, 0.5, v12
  0170: v_add_f32_e32 v12, 0x3fc00000, v12                   ; 0x3fc00000=1.5f
  0178: v_mul_legacy_f32_e32 v15, s15, v15
  017c: v_mul_legacy_f32_e32 v12, s15, v12
  0180: s_waitcnt vmcnt(0)
  0184: v_add_f32_e32 v17, v19, v5
  0188: v_add_f32_e32 v19, v20, v6
  018c: v_add_f32_e32 v14, v14, v4
  0190: v_add_f32_e32 v20, v21, v7
  0194: image_sample_lz v[4:7], [v16,v15], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  01a0: s_waitcnt vmcnt(0)
  01a4: v_add_f32_e32 v23, v22, v4
  01a8: v_add_f32_e32 v22, v8, v5
  01ac: v_add_f32_e32 v21, v10, v6
  01b0: v_add_f32_e32 v11, v11, v7
  01b4: image_sample_lz v[4:7], [v18,v15], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  01c0: s_waitcnt vmcnt(0)
  01c4: v_add_f32_e32 v23, v23, v4
  01c8: v_add_f32_e32 v22, v22, v5
  01cc: v_add_f32_e32 v9, v21, v6
  01d0: v_add_f32_e32 v10, v11, v7
  01d4: image_sample_lz v[4:7], [v13,v15], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  01e0: s_waitcnt vmcnt(0)
  01e4: v_add_f32_e32 v15, v23, v4
  01e8: v_add_f32_e32 v21, v22, v5
  01ec: v_add_f32_e32 v22, v9, v6
  01f0: v_add_f32_e32 v23, v10, v7
  01f4: image_sample_lz v[4:7], [v16,v12], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  0200: image_sample_lz v[8:11], [v18,v12], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  020c: s_waitcnt vmcnt(1)
  0210: v_add_f32_e32 v16, v15, v4
  0214: v_mul_legacy_f32_e32 v4, 0x3e000000, v14             ; 0x3e000000=0.125f
  021c: image_sample_lz v[12:15], [v13,v12], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  0228: v_add_f32_e32 v18, v21, v5
  022c: v_add_f32_e32 v21, v22, v6
  0230: v_add_f32_e32 v22, v23, v7
  0234: s_load_dwordx8 s[0:7], s[12:13], 0x80
  023c: v_mul_legacy_f32_e32 v6, 0x3e000000, v19             ; 0x3e000000=0.125f
  0244: s_waitcnt vmcnt(1)
  0248: v_add_f32_e32 v23, v18, v9
  024c: v_add_f32_e32 v9, v21, v10
  0250: v_add_f32_e32 v19, v16, v8
  0254: v_add_f32_e32 v10, v22, v11
  0258: v_mul_legacy_f32_e32 v5, 0x3e000000, v17             ; 0x3e000000=0.125f
  0260: v_mul_legacy_f32_e32 v7, 0x3e000000, v20             ; 0x3e000000=0.125f
  0268: s_waitcnt vmcnt(0)
  026c: v_add_f32_e32 v11, v19, v12
  0270: v_add_f32_e32 v19, v9, v14
  0274: v_add_f32_e32 v23, v23, v13
  0278: v_add_f32_e32 v14, v10, v15
  027c: v_fmac_f32_e32 v4, 0x3d638e39, v11                   ; 0x3d638e39=0.05555556f
  0284: v_fmac_f32_e32 v6, 0x3d638e39, v19                   ; 0x3d638e39=0.05555556f
  028c: v_fmac_f32_e32 v5, 0x3d638e39, v23                   ; 0x3d638e39=0.05555556f
  0294: v_fmac_f32_e32 v7, 0x3d638e39, v14                   ; 0x3d638e39=0.05555556f
  029c: s_waitcnt lgkmcnt(0)
  02a0: image_store v[4:7], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  02a8: s_cbranch_scc1 0xa8                                  ; -> L_054c
  02ac: v_lshl_add_u32 v0, v1, 3, v0
  02b4: s_mov_b64 s[8:9], exec
  02b8: v_lshlrev_b32_e32 v1, 2, v0
  02bc: v_and_b32_e32 v8, 9, v0
  02c0: ds_write2st64_b32 v1, v5, v4 offset0:2 offset1:3
  02c8: ds_write2st64_b32 v1, v7, v6 offset1:1
  02d0: s_waitcnt lgkmcnt(0)
  02d4: v_cmpx_eq_u32_e32 0, v8
  02d8: s_cbranch_execz 51                                   ; -> L_03a8
  02dc: ds_read_b32 v23, v1 offset:772
  02e4: ds_read_b32 v22, v1 offset:516
  02ec: ds_read_b32 v21, v1 offset:260
  02f4: ds_read_b32 v20, v1 offset:4
  02fc: ds_read2_b32 v[8:9], v1 offset0:200 offset1:201
  0304: ds_read2_b32 v[10:11], v1 offset0:136 offset1:137
  030c: ds_read2_b32 v[12:13], v1 offset0:72 offset1:73
  0314: ds_read2_b32 v[14:15], v1 offset0:8 offset1:9
  031c: s_load_dwordx8 s[0:7], s[12:13], 96
  0324: s_waitcnt lgkmcnt(0)
  0328: v_add_f32_e32 v23, v23, v4
  032c: v_add_f32_e32 v17, v22, v5
  0330: v_add_f32_e32 v18, v21, v6
  0334: v_add_f32_e32 v19, v20, v7
  0338: v_add_f32_e32 v8, v23, v8
  033c: v_add_f32_e32 v10, v17, v10
  0340: v_add_f32_e32 v12, v18, v12
  0344: v_add_f32_e32 v14, v19, v14
  0348: v_add_f32_e32 v8, v8, v9
  034c: v_add_f32_e32 v9, v10, v11
  0350: v_add_f32_e32 v10, v12, v13
  0354: v_add_f32_e32 v11, v14, v15
  0358: v_lshrrev_b32_e32 v12, 1, v2
  035c: v_mul_legacy_f32_e32 v8, 0x3e800000, v8              ; 0x3e800000=0.25f
  0364: v_mul_legacy_f32_e32 v9, 0x3e800000, v9              ; 0x3e800000=0.25f
  036c: v_mul_legacy_f32_e32 v10, 0x3e800000, v10            ; 0x3e800000=0.25f
  0374: v_mul_legacy_f32_e32 v11, 0x3e800000, v11            ; 0x3e800000=0.25f
  037c: v_lshrrev_b32_e32 v13, 1, v3
  0380: ds_write_b32 v1, v8 offset:768
  0388: ds_write_b32 v1, v9 offset:512
  0390: ds_write_b32 v1, v10 offset:256
  0398: ds_write_b32 v1, v11
  03a0: image_store v[8:11], v[12:13], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_03a8:
  03a8: s_mov_b64 exec, s[8:9]
  03ac: s_cmp_eq_u32 s16, 2
  03b0: s_cbranch_scc1 0x66                                  ; -> L_054c
  03b4: v_and_b32_e32 v8, 27, v0
  03b8: s_mov_b64 s[8:9], exec
  03bc: s_waitcnt lgkmcnt(0)
  03c0: v_cmpx_eq_u32_e32 0, v8
  03c4: s_cbranch_execz 51                                   ; -> L_0494
  03c8: ds_read2_b32 v[22:23], v1 offset0:194 offset1:208
  03d0: ds_read2_b32 v[10:11], v1 offset0:130 offset1:144
  03d8: ds_read2_b32 v[12:13], v1 offset0:66 offset1:80
  03e0: ds_read2_b32 v[14:15], v1 offset0:2 offset1:16
  03e8: ds_read_b32 v16, v1 offset:72
  03f0: ds_read_b32 v17, v1 offset:328
  03f8: ds_read_b32 v18, v1 offset:584
  0400: ds_read_b32 v19, v1 offset:840
  0408: s_load_dwordx8 s[0:7], s[12:13], 32
  0410: v_lshrrev_b32_e32 v20, 2, v2
  0414: v_lshrrev_b32_e32 v21, 2, v3
  0418: s_waitcnt lgkmcnt(0)
  041c: v_add_f32_e32 v8, v22, v4
  0420: v_add_f32_e32 v10, v10, v5
  0424: v_add_f32_e32 v12, v12, v6
  0428: v_add_f32_e32 v14, v14, v7
  042c: v_add_f32_e32 v8, v8, v23
  0430: v_add_f32_e32 v9, v10, v11
  0434: v_add_f32_e32 v10, v12, v13
  0438: v_add_f32_e32 v11, v14, v15
  043c: v_add_f32_e32 v8, v8, v19
  0440: v_add_f32_e32 v9, v9, v18
  0444: v_add_f32_e32 v10, v10, v17
  0448: v_add_f32_e32 v11, v11, v16
  044c: v_mul_legacy_f32_e32 v8, 0x3e800000, v8              ; 0x3e800000=0.25f
  0454: v_mul_legacy_f32_e32 v9, 0x3e800000, v9              ; 0x3e800000=0.25f
  045c: v_mul_legacy_f32_e32 v10, 0x3e800000, v10            ; 0x3e800000=0.25f
  0464: v_mul_legacy_f32_e32 v11, 0x3e800000, v11            ; 0x3e800000=0.25f
  046c: ds_write_b32 v1, v8 offset:768
  0474: ds_write_b32 v1, v9 offset:512
  047c: ds_write_b32 v1, v10 offset:256
  0484: image_store v[8:11], v[20:21], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  048c: ds_write_b32 v1, v11
L_0494:
  0494: s_mov_b64 exec, s[8:9]
  0498: s_cmp_eq_u32 s16, 3
  049c: s_cbranch_scc1 43                                    ; -> L_054c
  04a0: s_waitcnt lgkmcnt(0)
  04a4: v_cmpx_eq_u32_e32 0, v0
  04a8: s_cbranch_execz 40                                   ; -> L_054c
  04ac: v_mov_b32_e32 v16, 0
  04b0: s_load_dwordx8 s[0:7], s[12:13], 64
  04b8: ds_read2_b32 v[0:1], v16 offset0:132 offset1:196
  04c0: ds_read2_b32 v[8:9], v16 offset0:4 offset1:68
  04c8: ds_read2_b32 v[10:11], v16 offset0:160 offset1:224
  04d0: ds_read2_b32 v[12:13], v16 offset0:32 offset1:96
  04d8: ds_read2_b32 v[14:15], v16 offset0:164 offset1:228
  04e0: ds_read2_b32 v[16:17], v16 offset0:36 offset1:100
  04e8: s_waitcnt lgkmcnt(0)
  04ec: v_add_f32_e32 v1, v1, v4
  04f0: v_add_f32_e32 v0, v0, v5
  04f4: v_add_f32_e32 v4, v9, v6
  04f8: v_add_f32_e32 v5, v8, v7
  04fc: v_add_f32_e32 v1, v1, v11
  0500: v_add_f32_e32 v0, v0, v10
  0504: v_add_f32_e32 v4, v4, v13
  0508: v_add_f32_e32 v5, v5, v12
  050c: v_add_f32_e32 v1, v1, v15
  0510: v_add_f32_e32 v0, v0, v14
  0514: v_add_f32_e32 v6, v4, v17
  0518: v_add_f32_e32 v7, v5, v16
  051c: v_mul_legacy_f32_e32 v4, 0x3e800000, v1              ; 0x3e800000=0.25f
  0524: v_mul_legacy_f32_e32 v5, 0x3e800000, v0              ; 0x3e800000=0.25f
  052c: v_mul_legacy_f32_e32 v6, 0x3e800000, v6              ; 0x3e800000=0.25f
  0534: v_mul_legacy_f32_e32 v7, 0x3e800000, v7              ; 0x3e800000=0.25f
  053c: v_lshrrev_b32_e32 v0, 3, v2
  0540: v_lshrrev_b32_e32 v1, 3, v3
  0544: image_store v[4:7], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_054c:
  054c: s_endpgm
