; ============================================================================
; SHADER: alphaResolve:CS_AlphaTransmissionDenoise_2871f2e9_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x988 (2080B, header) | INSNS: 414 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (12 entries):
;   sampler root=immediate_sampler slot= 2 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=17 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x130 (304) reg= 72 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x238 (568) reg= 73 stride=16 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=244 stride=32 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=237 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=242 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=245 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=241 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 22 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 23 stride=0 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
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
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=247 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=248 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=249 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=250 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=251 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=252 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=245 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=241 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=22 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=23 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=244 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=237 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=242 tbl_off=0x010
;   slot= 2 type=constants      sgpr=s6..s6 base_reg=500 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: v_and_b32_e32 v1, 0x5555, v0
  000c: v_lshlrev_b32_e32 v0, 15, v0
  0010: s_mov_b32 s44, s5
  0014: s_mov_b32 s45, 0
  0018: s_lshl_b32 s2, s6, 5
  001c: s_load_dwordx4 s[36:39], s[44:45], null
  0024: v_and_or_b32 v0, v0, 0x55550000, v1                  ; 0x55550000=f16(0,85.312)
  0030: v_lshrrev_b32_e32 v1, 1, v0
  0034: v_or_b32_e32 v0, v1, v0
  0038: v_and_b32_e32 v0, 0x33333333, v0                     ; 0x33333333=f16(0.22498,0.22498)
  0040: s_waitcnt lgkmcnt(0)
  0044: s_buffer_load_dwordx2 s[10:11], s[36:39], s2
  004c: v_lshrrev_b32_e32 v1, 2, v0
  0050: v_or_b32_e32 v0, v1, v0
  0054: v_and_b32_e32 v0, 0xf0f0f0f, v0
  005c: v_lshrrev_b32_e32 v1, 4, v0
  0060: v_or_b32_e32 v0, v1, v0
  0064: v_and_b32_e32 v1, 0xff, v0
  006c: v_bfe_u32 v2, v0, 16, 8
  0074: v_lshl_add_u32 v0, s7, 3, v1
  007c: v_lshl_add_u32 v1, s8, 3, v2
  0084: s_waitcnt lgkmcnt(0)
  0088: v_cmp_gt_u32_e32 vcc, s10, v0
  008c: v_cmp_gt_u32_e64 s[0:1], s11, v1
  0094: s_and_b64 s[0:1], vcc, s[0:1]
  0098: s_and_saveexec_b64 s[0:1], s[0:1]
  009c: s_cbranch_execz 0x1df                                ; -> L_081c
  00a0: s_add_i32 s2, s2, 8
  00a4: s_load_dwordx8 s[12:19], s[44:45], 0xa0
  00ac: s_buffer_load_dwordx2 s[0:1], s[36:39], s2
  00b4: s_load_dwordx8 s[20:27], s[44:45], 64
  00bc: s_load_dwordx8 s[28:35], s[44:45], 32
  00c4: v_cvt_f32_u32_e32 v2, v0
  00c8: v_cvt_f32_u32_e32 v3, v1
  00cc: s_movk_i32 s40, 0x92
  00d0: s_mov_b32 s41, 0xc00000
  00d8: s_brev_b32 s42, 40
  00dc: v_add_f32_e32 v2, 0.5, v2
  00e0: v_add_f32_e32 v3, 0.5, v3
  00e4: s_mov_b32 s43, 0
  00e8: s_waitcnt lgkmcnt(0)
  00ec: v_mul_legacy_f32_e32 v2, s0, v2
  00f0: v_mul_legacy_f32_e32 v3, s1, v3
  00f4: image_sample_lz v4, v[2:3], s[28:35], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  00fc: v_nop
  0100: s_mov_b64 s[40:41], exec
  0104: s_waitcnt vmcnt(0)
  0108: v_cmpx_lg_f32_e32 0, v4
  010c: s_cbranch_execz 0x1bb                                ; -> L_07fc
  0110: s_mov_b32 s5, 0
  0114: s_load_dwordx4 s[36:39], s[44:45], 0xc0
  011c: s_load_dwordx4 s[0:3], s[4:5], 0x4c0
  0124: v_mov_b32_e32 v7, 0
  0128: v_add_nc_u32_e32 v12, -1, v1
  012c: v_add_nc_u32_e32 v15, 1, v1
  0130: v_mov_b32_e32 v8, 0
  0134: s_add_i32 s7, s10, -1
  0138: v_mov_b32_e32 v13, v7
  013c: v_mov_b32_e32 v14, v7
  0140: v_mov_b32_e32 v16, v7
  0144: v_mov_b32_e32 v4, v7
  0148: v_mov_b32_e32 v5, v7
  014c: v_mov_b32_e32 v9, v7
  0150: v_mov_b32_e32 v6, v7
  0154: v_mov_b32_e32 v10, v7
  0158: v_mov_b32_e32 v11, v7
  015c: s_mov_b32 s30, -1
  0160: s_waitcnt lgkmcnt(0)
  0164: s_buffer_load_dwordx2 s[42:43], s[0:3], null
  016c: s_add_i32 s2, s11, -1
  0170: v_cmp_lt_u32_e32 vcc, s2, v1
  0174: v_cmp_lt_u32_e64 s[0:1], s2, v12
  017c: v_cmp_lt_u32_e64 s[2:3], s2, v15
  0184: s_xor_b64 s[28:29], vcc, -1
  0188: s_waitcnt lgkmcnt(0)
  018c: v_mul_legacy_f32_e64 v23, s42, 0.5
  0194: s_branch 2                                           ; -> L_01a0
L_0198:
  0198: s_mov_b64 exec, s[8:9]
  019c: s_add_i32 s30, s30, 1
L_01a0:
  01a0: v_add_nc_u32_e32 v17, s30, v0
  01a4: v_or_b32_e32 v18, v12, v17
  01a8: v_cmp_lt_u32_e64 s[8:9], s7, v17
  01b0: v_cmp_gt_i32_e64 s[10:11], 0, v18
  01b8: s_or_b64 s[8:9], s[8:9], s[0:1]
  01bc: s_or_b64 s[8:9], s[10:11], s[8:9]
  01c0: s_xor_b64 s[8:9], s[8:9], -1
  01c4: s_and_saveexec_b64 s[8:9], s[8:9]
  01c8: s_cbranch_execz 33                                   ; -> L_0250
  01cc: s_nop 0
  01d0: image_load v[18:20], [v17,v12], s[20:27] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  01dc: v_add_nc_u32_e32 v8, 1, v8
  01e0: v_add_f32_e32 v7, 1.0, v7
  01e4: s_waitcnt vmcnt(0)
  01e8: v_sub_f32_e32 v21, v18, v20
  01ec: v_mul_legacy_f32_e32 v19, s42, v19
  01f0: v_mul_legacy_f32_e32 v22, v23, v21
  01f4: v_fmac_f32_e32 v10, v23, v21
  01f8: v_fmac_f32_e32 v14, v23, v21
  01fc: v_mul_legacy_f32_e32 v21, s42, v18
  0200: v_add_f32_e32 v18, v20, v18
  0204: v_fmac_f32_e32 v5, v22, v22
  0208: v_mul_legacy_f32_e32 v22, 0.5, v19
  020c: v_mul_legacy_f32_e32 v21, 0x3e800000, v21            ; 0x3e800000=0.25f
  0214: v_mul_legacy_f32_e32 v18, s42, v18
  0218: v_fmac_f32_e32 v22, 0x3e800000, v18                  ; 0x3e800000=0.25f
  0220: v_fma_f32 v18, v19, 0.5, -v21
  0228: v_mul_legacy_f32_e32 v19, s42, v20
  022c: v_add_f32_e32 v11, v22, v11
  0230: v_fmac_f32_e32 v9, v22, v22
  0234: v_fmac_f32_e32 v18, 0xbe800000, v19                  ; 0xbe800000=-0.25f
  023c: v_add_f32_e32 v16, v22, v16
  0240: v_add_f32_e32 v6, v18, v6
  0244: v_fmac_f32_e32 v4, v18, v18
  0248: v_add_f32_e32 v13, v18, v13
  024c: s_nop 0
L_0250:
  0250: s_mov_b64 exec, s[8:9]
  0254: v_or_b32_e32 v18, v1, v17
  0258: v_cmp_ge_u32_e64 s[8:9], s7, v17
  0260: v_cmp_lt_i32_e64 s[10:11], -1, v18
  0268: s_and_b64 s[8:9], s[8:9], s[28:29]
  026c: s_and_b64 s[8:9], s[10:11], s[8:9]
  0270: s_and_saveexec_b64 s[8:9], s[8:9]
  0274: s_cbranch_execz 32                                   ; -> L_02f8
  0278: image_load v[18:20], [v17,v1], s[20:27] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0284: v_add_nc_u32_e32 v8, 1, v8
  0288: v_add_f32_e32 v7, 1.0, v7
  028c: s_waitcnt vmcnt(0)
  0290: v_sub_f32_e32 v21, v18, v20
  0294: v_mul_legacy_f32_e32 v19, s42, v19
  0298: v_mul_legacy_f32_e32 v22, v23, v21
  029c: v_fmac_f32_e32 v10, v23, v21
  02a0: v_fmac_f32_e32 v14, v23, v21
  02a4: v_mul_legacy_f32_e32 v21, s42, v18
  02a8: v_add_f32_e32 v18, v20, v18
  02ac: v_fmac_f32_e32 v5, v22, v22
  02b0: v_mul_legacy_f32_e32 v22, 0.5, v19
  02b4: v_mul_legacy_f32_e32 v21, 0x3e800000, v21            ; 0x3e800000=0.25f
  02bc: v_mul_legacy_f32_e32 v18, s42, v18
  02c0: v_fmac_f32_e32 v22, 0x3e800000, v18                  ; 0x3e800000=0.25f
  02c8: v_fma_f32 v18, v19, 0.5, -v21
  02d0: v_mul_legacy_f32_e32 v19, s42, v20
  02d4: v_add_f32_e32 v11, v22, v11
  02d8: v_fmac_f32_e32 v9, v22, v22
  02dc: v_fmac_f32_e32 v18, 0xbe800000, v19                  ; 0xbe800000=-0.25f
  02e4: v_add_f32_e32 v16, v22, v16
  02e8: v_add_f32_e32 v6, v18, v6
  02ec: v_fmac_f32_e32 v4, v18, v18
  02f0: v_add_f32_e32 v13, v18, v13
  02f4: s_nop 0
L_02f8:
  02f8: s_mov_b64 exec, s[8:9]
  02fc: v_or_b32_e32 v18, v15, v17
  0300: v_cmp_lt_u32_e64 s[8:9], s7, v17
  0308: v_cmp_gt_i32_e64 s[10:11], 0, v18
  0310: s_or_b64 s[8:9], s[8:9], s[2:3]
  0314: s_or_b64 s[8:9], s[10:11], s[8:9]
  0318: s_xor_b64 s[8:9], s[8:9], -1
  031c: s_and_saveexec_b64 s[8:9], s[8:9]
  0320: s_cbranch_execz 33                                   ; -> L_03a8
  0324: s_nop 0
  0328: image_load v[17:19], [v17,v15], s[20:27] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0334: v_add_nc_u32_e32 v8, 1, v8
  0338: v_add_f32_e32 v7, 1.0, v7
  033c: s_waitcnt vmcnt(0)
  0340: v_mul_legacy_f32_e32 v20, s42, v17
  0344: v_add_f32_e32 v21, v19, v17
  0348: v_mul_legacy_f32_e32 v18, s42, v18
  034c: v_sub_f32_e32 v17, v17, v19
  0350: v_mul_legacy_f32_e32 v19, s42, v19
  0354: v_mul_legacy_f32_e32 v20, 0x3e800000, v20            ; 0x3e800000=0.25f
  035c: v_mul_legacy_f32_e32 v21, s42, v21
  0360: v_mul_legacy_f32_e32 v22, 0.5, v18
  0364: v_fmac_f32_e32 v10, v23, v17
  0368: v_fmac_f32_e32 v14, v23, v17
  036c: v_fma_f32 v18, v18, 0.5, -v20
  0374: v_mul_legacy_f32_e32 v20, v23, v17
  0378: v_fmac_f32_e32 v22, 0x3e800000, v21                  ; 0x3e800000=0.25f
  0380: v_fmac_f32_e32 v18, 0xbe800000, v19                  ; 0xbe800000=-0.25f
  0388: v_fmac_f32_e32 v5, v20, v20
  038c: v_add_f32_e32 v11, v22, v11
  0390: v_fmac_f32_e32 v9, v22, v22
  0394: v_add_f32_e32 v16, v22, v16
  0398: v_add_f32_e32 v6, v18, v6
  039c: v_fmac_f32_e32 v4, v18, v18
  03a0: v_add_f32_e32 v13, v18, v13
  03a4: s_nop 0
L_03a8:
  03a8: s_mov_b64 exec, s[8:9]
  03ac: s_add_i32 s30, s30, 1
  03b0: s_cmp_eq_u32 s30, 2
  03b4: s_cbranch_scc1 0x84                                  ; -> L_05c8
  03b8: v_add_nc_u32_e32 v17, s30, v0
  03bc: v_or_b32_e32 v18, v12, v17
  03c0: v_cmp_lt_u32_e64 s[8:9], s7, v17
  03c8: v_cmp_gt_i32_e64 s[10:11], 0, v18
  03d0: s_or_b64 s[8:9], s[8:9], s[0:1]
  03d4: s_or_b64 s[8:9], s[10:11], s[8:9]
  03d8: s_xor_b64 s[8:9], s[8:9], -1
  03dc: s_and_saveexec_b64 s[8:9], s[8:9]
  03e0: s_cbranch_execz 33                                   ; -> L_0468
  03e4: s_nop 0
  03e8: image_load v[18:20], [v17,v12], s[20:27] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  03f4: v_add_nc_u32_e32 v8, 1, v8
  03f8: v_add_f32_e32 v7, 1.0, v7
  03fc: s_waitcnt vmcnt(0)
  0400: v_sub_f32_e32 v21, v18, v20
  0404: v_mul_legacy_f32_e32 v19, s42, v19
  0408: v_mul_legacy_f32_e32 v22, v23, v21
  040c: v_fmac_f32_e32 v10, v23, v21
  0410: v_fmac_f32_e32 v14, v23, v21
  0414: v_mul_legacy_f32_e32 v21, s42, v18
  0418: v_add_f32_e32 v18, v20, v18
  041c: v_fmac_f32_e32 v5, v22, v22
  0420: v_mul_legacy_f32_e32 v22, 0.5, v19
  0424: v_mul_legacy_f32_e32 v21, 0x3e800000, v21            ; 0x3e800000=0.25f
  042c: v_mul_legacy_f32_e32 v18, s42, v18
  0430: v_fmac_f32_e32 v22, 0x3e800000, v18                  ; 0x3e800000=0.25f
  0438: v_fma_f32 v18, v19, 0.5, -v21
  0440: v_mul_legacy_f32_e32 v19, s42, v20
  0444: v_add_f32_e32 v11, v22, v11
  0448: v_fmac_f32_e32 v9, v22, v22
  044c: v_fmac_f32_e32 v18, 0xbe800000, v19                  ; 0xbe800000=-0.25f
  0454: v_add_f32_e32 v16, v22, v16
  0458: v_add_f32_e32 v6, v18, v6
  045c: v_fmac_f32_e32 v4, v18, v18
  0460: v_add_f32_e32 v13, v18, v13
  0464: s_nop 0
L_0468:
  0468: s_mov_b64 exec, s[8:9]
  046c: v_or_b32_e32 v18, v1, v17
  0470: v_cmp_lt_u32_e64 s[8:9], s7, v17
  0478: v_cmp_gt_i32_e64 s[10:11], 0, v18
  0480: s_or_b64 s[8:9], s[8:9], vcc
  0484: s_or_b64 s[8:9], s[10:11], s[8:9]
  0488: s_xor_b64 s[8:9], s[8:9], -1
  048c: s_and_saveexec_b64 s[8:9], s[8:9]
  0490: s_cbranch_execz 33                                   ; -> L_0518
  0494: s_nop 0
  0498: image_load v[18:20], [v17,v1], s[20:27] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  04a4: v_add_nc_u32_e32 v8, 1, v8
  04a8: v_add_f32_e32 v7, 1.0, v7
  04ac: s_waitcnt vmcnt(0)
  04b0: v_sub_f32_e32 v21, v18, v20
  04b4: v_mul_legacy_f32_e32 v19, s42, v19
  04b8: v_mul_legacy_f32_e32 v22, v23, v21
  04bc: v_fmac_f32_e32 v10, v23, v21
  04c0: v_fmac_f32_e32 v14, v23, v21
  04c4: v_mul_legacy_f32_e32 v21, s42, v18
  04c8: v_add_f32_e32 v18, v20, v18
  04cc: v_fmac_f32_e32 v5, v22, v22
  04d0: v_mul_legacy_f32_e32 v22, 0.5, v19
  04d4: v_mul_legacy_f32_e32 v21, 0x3e800000, v21            ; 0x3e800000=0.25f
  04dc: v_mul_legacy_f32_e32 v18, s42, v18
  04e0: v_fmac_f32_e32 v22, 0x3e800000, v18                  ; 0x3e800000=0.25f
  04e8: v_fma_f32 v18, v19, 0.5, -v21
  04f0: v_mul_legacy_f32_e32 v19, s42, v20
  04f4: v_add_f32_e32 v11, v22, v11
  04f8: v_fmac_f32_e32 v9, v22, v22
  04fc: v_fmac_f32_e32 v18, 0xbe800000, v19                  ; 0xbe800000=-0.25f
  0504: v_add_f32_e32 v16, v22, v16
  0508: v_add_f32_e32 v6, v18, v6
  050c: v_fmac_f32_e32 v4, v18, v18
  0510: v_add_f32_e32 v13, v18, v13
  0514: s_nop 0
L_0518:
  0518: s_mov_b64 exec, s[8:9]
  051c: v_or_b32_e32 v18, v15, v17
  0520: v_cmp_lt_u32_e64 s[8:9], s7, v17
  0528: v_cmp_gt_i32_e64 s[10:11], 0, v18
  0530: s_or_b64 s[8:9], s[8:9], s[2:3]
  0534: s_or_b64 s[8:9], s[10:11], s[8:9]
  0538: s_xor_b64 s[8:9], s[8:9], -1
  053c: s_and_saveexec_b64 s[8:9], s[8:9]
  0540: s_cbranch_execz -235                                 ; -> L_0198
  0544: s_nop 0
  0548: image_load v[17:19], [v17,v15], s[20:27] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0554: v_add_nc_u32_e32 v8, 1, v8
  0558: v_add_f32_e32 v7, 1.0, v7
  055c: s_waitcnt vmcnt(0)
  0560: v_mul_legacy_f32_e32 v20, s42, v17
  0564: v_add_f32_e32 v21, v19, v17
  0568: v_mul_legacy_f32_e32 v18, s42, v18
  056c: v_sub_f32_e32 v17, v17, v19
  0570: v_mul_legacy_f32_e32 v19, s42, v19
  0574: v_mul_legacy_f32_e32 v20, 0x3e800000, v20            ; 0x3e800000=0.25f
  057c: v_mul_legacy_f32_e32 v21, s42, v21
  0580: v_mul_legacy_f32_e32 v22, 0.5, v18
  0584: v_fmac_f32_e32 v10, v23, v17
  0588: v_fmac_f32_e32 v14, v23, v17
  058c: v_fma_f32 v18, v18, 0.5, -v20
  0594: v_mul_legacy_f32_e32 v20, v23, v17
  0598: v_fmac_f32_e32 v22, 0x3e800000, v21                  ; 0x3e800000=0.25f
  05a0: v_fmac_f32_e32 v18, 0xbe800000, v19                  ; 0xbe800000=-0.25f
  05a8: v_fmac_f32_e32 v5, v20, v20
  05ac: v_add_f32_e32 v11, v22, v11
  05b0: v_fmac_f32_e32 v9, v22, v22
  05b4: v_add_f32_e32 v16, v22, v16
  05b8: v_add_f32_e32 v6, v18, v6
  05bc: v_fmac_f32_e32 v4, v18, v18
  05c0: v_add_f32_e32 v13, v18, v13
  05c4: s_branch -268                                        ; -> L_0198
L_05c8:
  05c8: s_buffer_load_dword s0, s[36:39], 60
  05d0: v_max_f32_e32 v7, 0x358637bd, v7                     ; 0x358637bd=1e-06f
  05d8: v_rcp_f32_e32 v15, v7
  05dc: v_mul_legacy_f32_e32 v7, v16, v15
  05e0: v_mul_legacy_f32_e32 v14, v14, v15
  05e4: v_mul_legacy_f32_e32 v12, v13, v15
  05e8: s_waitcnt lgkmcnt(0)
  05ec: s_and_b32 s0, 1, s0
  05f0: s_cmp_eq_u32 s0, 1
  05f4: s_cselect_b64 s[0:1], exec, 0
  05f8: s_and_b64 vcc, exec, s[0:1]
  05fc: s_cbranch_vccnz 0x74                                 ; -> L_07d0
  0600: v_cvt_f32_u32_e32 v8, v8
  0604: s_load_dwordx8 s[28:35], s[44:45], 96
  060c: s_cmp_lg_u32 s6, 0
  0610: v_rcp_iflag_f32_e32 v16, v8
  0614: v_mul_legacy_f32_e32 v8, v16, v11
  0618: v_mul_legacy_f32_e32 v11, v8, v8
  061c: v_fma_f32 v9, v16, v9, -v11
  0624: v_sqrt_f32_e64 v11, |v9|
  062c: v_mul_legacy_f32_e32 v9, v16, v10
  0630: v_mul_legacy_f32_e32 v10, v9, v9
  0634: v_fma_f32 v5, v16, v5, -v10
  063c: v_sqrt_f32_e64 v10, |v5|
  0644: v_mul_legacy_f32_e32 v5, v16, v6
  0648: v_mul_legacy_f32_e32 v6, v5, v5
  064c: v_fma_f32 v4, v16, v4, -v6
  0654: v_sqrt_f32_e64 v4, |v4|
  065c: s_cbranch_scc0 10                                    ; -> L_0688
  0660: s_movk_i32 s8, 0x92
  0664: s_mov_b32 s9, 0xc00000
  066c: s_mov_b32 s10, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0674: s_mov_b32 s11, 0
  0678: s_waitcnt lgkmcnt(0)
  067c: image_sample_lz v[16:17], v[2:3], s[28:35], s[8:11] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0684: s_branch 4                                           ; -> L_0698
L_0688:
  0688: s_waitcnt lgkmcnt(0)
  068c: image_load v[16:17], v[0:1], s[28:35] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  0694: s_nop 0
L_0698:
  0698: s_buffer_load_dwordx2 s[0:1], s[36:39], 24
  06a0: v_mov_b32_e32 v6, 0
  06a4: v_mov_b32_e32 v18, v6
  06a8: v_mov_b32_e32 v13, v6
  06ac: s_waitcnt vmcnt(0), lgkmcnt(0)
  06b0: v_fmac_f32_e32 v2, s0, v16
  06b4: v_fmac_f32_e32 v3, s1, v17
  06b8: v_cmp_le_f32_e32 vcc, 0, v2
  06bc: v_cmp_le_f32_e64 s[0:1], 0, v3
  06c4: s_and_b64 s[0:1], vcc, s[0:1]
  06c8: s_and_saveexec_b64 s[6:7], s[0:1]
  06cc: s_cbranch_execz 42                                   ; -> L_0778
  06d0: v_mov_b32_e32 v6, 0
  06d4: v_cmp_ge_f32_e32 vcc, 1.0, v2
  06d8: v_cmp_ge_f32_e64 s[0:1], 1.0, v3
  06e0: v_mov_b32_e32 v18, v6
  06e4: v_mov_b32_e32 v13, v6
  06e8: s_and_b64 s[0:1], vcc, s[0:1]
  06ec: s_and_saveexec_b64 s[8:9], s[0:1]
  06f0: s_cbranch_execz 33                                   ; -> L_0778
  06f4: s_load_dwordx8 s[28:35], s[44:45], 0x80
  06fc: s_movk_i32 s56, 0x92
  0700: s_mov_b32 s57, 0xc00000
  0708: s_mov_b32 s58, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0710: s_mov_b32 s59, 0
  0714: s_load_dwordx4 s[0:3], s[4:5], 0x8e0
  071c: s_waitcnt lgkmcnt(0)
  0720: image_sample_lz v[15:17], v[2:3], s[28:35], s[56:59] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0728: s_buffer_load_dword s0, s[0:3], null
  0730: s_waitcnt vmcnt(0), lgkmcnt(0)
  0734: v_mul_legacy_f32_e32 v2, s0, v15
  0738: v_mul_legacy_f32_e32 v3, s0, v16
  073c: v_add_f32_e32 v6, v17, v15
  0740: v_mul_legacy_f32_e32 v16, s0, v17
  0744: v_sub_f32_e64 v15, v15, v17 div:2
  074c: v_mul_legacy_f32_e32 v2, 0x3e800000, v2              ; 0x3e800000=0.25f
  0754: v_mul_legacy_f32_e32 v13, 0.5, v3
  0758: v_mul_legacy_f32_e32 v18, s0, v6
  075c: v_fma_f32 v6, v3, 0.5, -v2
  0764: v_fmac_f32_e32 v13, 0x3e800000, v18                  ; 0x3e800000=0.25f
  076c: v_mul_legacy_f32_e32 v18, s0, v15
  0770: v_fmac_f32_e32 v6, 0xbe800000, v16                   ; 0xbe800000=-0.25f
L_0778:
  0778: s_mov_b64 exec, s[6:7]
  077c: s_buffer_load_dword s0, s[36:39], 64
  0784: v_sub_f32_e32 v2, v8, v11
  0788: v_sub_f32_e32 v3, v9, v10
  078c: v_sub_f32_e32 v15, v5, v4
  0790: v_add_f32_e32 v8, v11, v8
  0794: v_add_f32_e32 v9, v10, v9
  0798: v_add_f32_e32 v4, v4, v5
  079c: v_med3_f32 v2, v13, v2, v8
  07a4: v_med3_f32 v3, v18, v3, v9
  07ac: v_med3_f32 v11, v6, v15, v4
  07b4: v_sub_f32_e32 v2, v2, v7
  07b8: v_sub_f32_e32 v3, v3, v14
  07bc: v_sub_f32_e32 v11, v11, v12
  07c0: s_waitcnt lgkmcnt(0)
  07c4: v_fmac_f32_e32 v7, s0, v2
  07c8: v_fmac_f32_e32 v14, s0, v3
  07cc: v_fmac_f32_e32 v12, s0, v11
L_07d0:
  07d0: v_add_f32_e32 v2, v14, v7
  07d4: v_sub_f32_e32 v3, v7, v14
  07d8: v_add_f32_e32 v4, v12, v7
  07dc: v_sub_f32_e32 v2, v2, v12
  07e0: v_sub_f32_e32 v5, v3, v12
  07e4: v_mul_legacy_f32_e32 v3, s43, v4
  07e8: v_mul_legacy_f32_e32 v2, s43, v2
  07ec: v_mul_legacy_f32_e32 v4, s43, v5
  07f0: v_mov_b32_e32 v5, 1.0
  07f4: image_store v[2:5], v[0:1], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_07fc:
  07fc: s_andn2_b64 exec, s[40:41], exec
  0800: s_cbranch_execz 6                                    ; -> L_081c
  0804: image_load v[2:4], v[0:1], s[20:27] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  080c: v_mov_b32_e32 v5, 1.0
  0810: s_waitcnt vmcnt(0)
  0814: image_store v[2:5], v[0:1], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_081c:
  081c: s_endpgm
