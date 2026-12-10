; ============================================================================
; SHADER: deferred_tiled:CS_GenerateNormalConesFirstPass_f1fb957b_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xb3c (2516B, header) | INSNS: 466 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (7 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1b0 (432) reg=118 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x248 (584) reg=113 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2f0 (752) reg=115 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x368 (872) reg=120 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x490 (1168) reg=114 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x4f0 (1264) reg=117 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 33 stride=4 dw=8
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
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
;   slot= 0 type=table          sgpr=s4..s4 base_reg=112 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=320 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=158 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=372 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=344 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=33 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=0 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s40, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v8, s6, 3, v0
  0014: s_load_dwordx8 s[8:15], s[4:5], 0x1240
  001c: v_lshl_add_u32 v9, s7, 3, v1
  0024: s_load_dwordx8 s[24:31], s[4:5], 0xbc0
  002c: s_load_dwordx8 s[32:39], s[4:5], 0x920
  0034: v_lshl_add_u32 v0, v1, 3, v0
  003c: s_mov_b64 s[0:1], exec
  0040: s_waitcnt lgkmcnt(0)
  0044: image_load v[10:12], v[8:9], s[8:15] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  004c: v_nop
  0050: s_load_dwordx8 s[8:15], s[4:5], 0xda0
  0058: s_waitcnt lgkmcnt(0)
  005c: image_load v[4:7], v[8:9], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0064: s_load_dwordx8 s[16:23], s[4:5], 0x6c0
  006c: v_nop
  0070: s_load_dwordx8 s[8:15], s[4:5], 0x13c0
  0078: s_waitcnt vmcnt(1)
  007c: v_mul_legacy_f32_e32 v10, 0x437f0000, v10            ; 0x437f0000=255f
  0084: v_mul_legacy_f32_e32 v11, 0x437f0000, v11            ; 0x437f0000=255f
  008c: v_mul_legacy_f32_e32 v12, 0x437f0000, v12            ; 0x437f0000=255f
  0094: v_cvt_u32_f32_e32 v10, v10
  0098: v_cvt_u32_f32_e32 v11, v11
  009c: v_cvt_u32_f32_e32 v12, v12
  00a0: v_lshl_or_b32 v10, v11, 8, v10
  00a8: v_lshl_or_b32 v11, v12, 16, v10
  00b0: v_and_b32_e32 v10, 0xfff, v10
  00b8: v_bfe_u32 v11, v11, 12, 12
  00c0: v_cvt_f32_u32_e32 v10, v10
  00c4: v_cvt_f32_u32_e32 v11, v11
  00c8: v_fma_f32 v10, 0x3a000801, v10, -1.0                 ; 0x3a000801=0.0004884005f
  00d4: v_fma_f32 v11, 0x3a000801, v11, -1.0                 ; 0x3a000801=0.0004884005f
  00e0: v_sub_f32_e64 v12, 1.0, |v10|
  00e8: v_cmp_le_f32_e32 vcc, 0, v11
  00ec: v_sub_f32_e64 v12, v12, |v11|
  00f4: v_max_f32_e64 v13, -v12, -v12 clamp
  00fc: v_cndmask_b32_e64 v14, v13, -v13, vcc
  0104: v_cmp_le_f32_e32 vcc, 0, v10
  0108: v_add_f32_e32 v11, v14, v11
  010c: v_cndmask_b32_e64 v13, v13, -v13, vcc
  0114: s_waitcnt vmcnt(0)
  0118: v_sub_f32_e32 v14, 1.0, v7
  011c: v_add_f32_e32 v10, v13, v10
  0120: v_mul_legacy_f32_e32 v13, v11, v11
  0124: v_fmac_f32_e32 v13, v10, v10
  0128: v_fmac_f32_e32 v13, v12, v12
  012c: v_rsq_f32_e32 v13, v13
  0130: v_mul_legacy_f32_e32 v1, v10, v13
  0134: v_mul_legacy_f32_e32 v18, v11, v13
  0138: v_mul_legacy_f32_e32 v13, v13, v12
  013c: v_cmpx_lt_f32_e32 0, v14
  0140: s_cbranch_execz 16                                   ; -> L_0184
  0144: v_fma_f32 v5, v5, 2.0, -1.0
  014c: v_fma_f32 v4, v4, 2.0, -1.0
  0154: v_fma_f32 v6, v6, 2.0, -1.0
  015c: v_fmac_f32_e32 v5, v18, v7
  0160: v_fmac_f32_e32 v4, v1, v7
  0164: v_fmac_f32_e32 v6, v7, v13
  0168: v_mul_legacy_f32_e32 v1, v5, v5
  016c: v_fmac_f32_e32 v1, v4, v4
  0170: v_fmac_f32_e32 v1, v6, v6
  0174: v_rsq_f32_e32 v7, v1
  0178: v_mul_legacy_f32_e32 v1, v7, v4
  017c: v_mul_legacy_f32_e32 v18, v7, v5
  0180: v_mul_legacy_f32_e32 v13, v7, v6
L_0184:
  0184: s_mov_b64 exec, s[0:1]
  0188: s_waitcnt lgkmcnt(0)
  018c: s_nop 0
  0190: image_load v4, v[8:9], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0198: image_load v5, v[8:9], s[32:39] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  01a0: image_load v7, v[8:9], s[24:31] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  01a8: s_mov_b32 s41, 0
  01ac: s_mov_b64 s[2:3], exec
  01b0: s_waitcnt vmcnt(2)
  01b4: v_and_b32_e32 v4, 7, v4
  01b8: s_waitcnt vmcnt(1)
  01bc: v_mul_legacy_f32_e32 v5, 0x437f0000, v5              ; 0x437f0000=255f
  01c4: v_cmp_eq_u32_e32 vcc, 7, v4
  01c8: v_cvt_u32_f32_e32 v6, v5
  01cc: v_cndmask_b32_e64 v1, v1, 0, vcc
  01d4: v_and_b32_e32 v10, 31, v6
  01d8: v_cndmask_b32_e64 v5, v18, 0, vcc
  01e0: v_cndmask_b32_e64 v14, v13, 0, vcc
  01e8: v_mov_b32_e32 v6, 0
  01ec: v_cmpx_ne_u32_e32 0, v10
  01f0: s_cbranch_execz 0x84                                 ; -> L_0404
  01f4: v_mov_b32_e32 v6, 1
  01f8: s_mov_b64 s[4:5], exec
  01fc: v_cmpx_ne_u32_e32 1, v10
  0200: s_cbranch_execz 0x80                                 ; -> L_0404
  0204: v_mov_b32_e32 v6, 4
  0208: s_mov_b64 s[16:17], exec
  020c: v_cmpx_ne_u32_e32 2, v10
  0210: s_cbranch_execz 0x7c                                 ; -> L_0404
  0214: v_mov_b32_e32 v6, 2
  0218: s_mov_b64 s[18:19], exec
  021c: v_cmpx_ne_u32_e32 3, v10
  0220: s_cbranch_execz 0x78                                 ; -> L_0404
  0224: v_mov_b32_e32 v6, 64
  0228: s_mov_b64 s[20:21], exec
  022c: v_cmpx_ne_u32_e32 4, v10
  0230: s_cbranch_execz 0x74                                 ; -> L_0404
  0234: v_mov_b32_e32 v6, 16
  0238: s_mov_b64 s[22:23], exec
  023c: v_cmpx_ne_u32_e32 5, v10
  0240: s_cbranch_execz 0x70                                 ; -> L_0404
  0244: v_mov_b32_e32 v6, 0x80
  024c: s_mov_b64 s[24:25], exec
  0250: v_cmpx_ne_u32_e32 6, v10
  0254: s_cbranch_execz 0x6b                                 ; -> L_0404
  0258: v_mov_b32_e32 v6, 8
  025c: s_mov_b64 s[26:27], exec
  0260: v_cmpx_ne_u32_e32 7, v10
  0264: s_cbranch_execz 0x67                                 ; -> L_0404
  0268: v_mov_b32_e32 v6, 0x1000
  0270: s_mov_b64 s[28:29], exec
  0274: v_cmpx_ne_u32_e32 8, v10
  0278: s_cbranch_execz 98                                   ; -> L_0404
  027c: v_mov_b32_e32 v6, 0x200
  0284: s_mov_b64 s[30:31], exec
  0288: v_cmpx_ne_u32_e32 9, v10
  028c: s_cbranch_execz 93                                   ; -> L_0404
  0290: v_mov_b32_e32 v6, 0x4000
  0298: s_mov_b64 s[32:33], exec
  029c: v_cmpx_ne_u32_e32 10, v10
  02a0: s_cbranch_execz 88                                   ; -> L_0404
  02a4: v_mov_b32_e32 v6, 0x8000
  02ac: s_mov_b64 s[34:35], exec
  02b0: v_cmpx_ne_u32_e32 11, v10
  02b4: s_cbranch_execz 83                                   ; -> L_0404
  02b8: v_mov_b32_e32 v6, 0x18000
  02c0: s_mov_b64 s[36:37], exec
  02c4: v_cmpx_ne_u32_e32 12, v10
  02c8: s_cbranch_execz 78                                   ; -> L_0404
  02cc: v_mov_b32_e32 v6, 0x40000
  02d4: s_mov_b64 s[38:39], exec
  02d8: v_cmpx_ne_u32_e32 28, v10
  02dc: s_cbranch_execz 73                                   ; -> L_0404
  02e0: v_mov_b32_e32 v6, 0x2020
  02e8: s_mov_b64 s[42:43], exec
  02ec: v_cmpx_ne_u32_e32 29, v10
  02f0: s_cbranch_execz 68                                   ; -> L_0404
  02f4: v_mov_b32_e32 v6, 5
  02f8: s_mov_b64 s[44:45], exec
  02fc: v_cmpx_ne_u32_e32 13, v10
  0300: s_cbranch_execz 64                                   ; -> L_0404
  0304: v_mov_b32_e32 v6, 0x8001
  030c: s_mov_b64 s[46:47], exec
  0310: v_cmpx_ne_u32_e32 14, v10
  0314: s_cbranch_execz 59                                   ; -> L_0404
  0318: v_mov_b32_e32 v6, 0x18001
  0320: s_mov_b64 s[48:49], exec
  0324: v_cmpx_ne_u32_e32 15, v10
  0328: s_cbranch_execz 54                                   ; -> L_0404
  032c: v_mov_b32_e32 v6, 3
  0330: s_mov_b64 s[50:51], exec
  0334: v_cmpx_ne_u32_e32 16, v10
  0338: s_cbranch_execz 50                                   ; -> L_0404
  033c: v_mov_b32_e32 v6, 0x1001
  0344: s_mov_b64 s[52:53], exec
  0348: v_cmpx_ne_u32_e32 17, v10
  034c: s_cbranch_execz 45                                   ; -> L_0404
  0350: v_mov_b32_e32 v6, 12
  0354: s_mov_b64 s[54:55], exec
  0358: v_cmpx_ne_u32_e32 18, v10
  035c: s_cbranch_execz 41                                   ; -> L_0404
  0360: v_mov_b32_e32 v6, 44
  0364: s_mov_b64 s[56:57], exec
  0368: v_cmpx_ne_u32_e32 19, v10
  036c: s_cbranch_execz 37                                   ; -> L_0404
  0370: v_mov_b32_e32 v6, 10
  0374: s_mov_b64 s[58:59], exec
  0378: v_cmpx_ne_u32_e32 20, v10
  037c: s_cbranch_execz 33                                   ; -> L_0404
  0380: v_mov_b32_e32 v6, 0x422
  0388: s_mov_b64 s[60:61], exec
  038c: v_cmpx_ne_u32_e32 21, v10
  0390: s_cbranch_execz 28                                   ; -> L_0404
  0394: v_mov_b32_e32 v6, 0x622
  039c: s_mov_b64 s[62:63], exec
  03a0: v_cmpx_ne_u32_e32 22, v10
  03a4: s_cbranch_execz 23                                   ; -> L_0404
  03a8: v_mov_b32_e32 v6, 0x240
  03b0: s_mov_b64 s[64:65], exec
  03b4: v_cmpx_ne_u32_e32 23, v10
  03b8: s_cbranch_execz 18                                   ; -> L_0404
  03bc: v_mov_b32_e32 v6, 0x8040
  03c4: s_mov_b64 s[66:67], exec
  03c8: v_cmpx_ne_u32_e32 24, v10
  03cc: v_mov_b32_e32 v6, 0x8200
  03d4: s_mov_b64 s[68:69], exec
  03d8: v_cmpx_ne_u32_e32 25, v10
  03dc: v_cmp_eq_u32_e64 s[0:1], 27, v10
  03e4: v_cndmask_b32_e64 v6, 0, 0x21010, s[0:1]
  03f0: v_cmp_ne_u32_e64 s[0:1], 26, v10
  03f8: v_cndmask_b32_e64 v6, 0x21000, v6, s[0:1]
L_0404:
  0404: s_mov_b64 exec, s[2:3]
  0408: v_and_b32_e32 v11, 0x80, v6
  0410: s_mov_b64 s[16:17], exec
  0414: v_cmpx_eq_u32_e32 0, v11
  0418: s_cbranch_execz 0xbd                                 ; -> L_0710
  041c: v_and_b32_e32 v11, 0x2400, v6
  0424: s_mov_b64 s[18:19], exec
  0428: v_cmpx_eq_u32_e32 0, v11
  042c: s_cbranch_execz 0x86                                 ; -> L_0648
  0430: v_and_b32_e32 v9, 5, v6
  0434: v_mov_b32_e32 v8, 0
  0438: s_mov_b64 s[20:21], exec
  043c: v_cmpx_ne_u32_e32 5, v9
  0440: s_cbranch_execz 0x80                                 ; -> L_0644
  0444: v_and_b32_e32 v8, 0x8001, v6
  044c: v_and_b32_e32 v9, 3, v6
  0450: v_and_b32_e32 v11, 0x1001, v6
  0458: v_cmp_eq_u32_e64 s[4:5], 0x8001, v8
  0464: v_cmp_eq_u32_e64 s[0:1], 3, v9
  046c: v_cmp_eq_u32_e64 s[2:3], 0x1001, v11
  0478: v_mov_b32_e32 v8, 0
  047c: s_or_b64 s[0:1], s[4:5], s[0:1]
  0480: s_or_b64 s[0:1], s[2:3], s[0:1]
  0484: s_xor_b64 s[0:1], s[0:1], -1
  0488: s_and_saveexec_b64 s[4:5], s[0:1]
  048c: s_cbranch_execz 0x6d                                 ; -> L_0644
  0490: v_and_b32_e32 v8, 12, v6
  0494: s_mov_b64 s[22:23], exec
  0498: v_cmpx_eq_u32_e32 12, v8
  049c: s_cbranch_execz 6                                    ; -> L_04b8
  04a0: v_or_b32_e32 v8, 16, v6
  04a4: s_waitcnt vmcnt(0)
  04a8: v_cmp_lt_f32_e64 s[0:1], 0, v7
  04b0: v_cndmask_b32_e64 v9, v6, v8, s[0:1]
L_04b8:
  04b8: s_andn2_b64 exec, s[22:23], exec
  04bc: s_cbranch_execz 93                                   ; -> L_0634
  04c0: v_and_b32_e32 v8, 10, v6
  04c4: s_mov_b64 s[24:25], exec
  04c8: v_cmpx_eq_u32_e32 10, v8
  04cc: s_cbranch_execz 6                                    ; -> L_04e8
  04d0: v_or_b32_e32 v8, 16, v6
  04d4: s_waitcnt vmcnt(0)
  04d8: v_cmp_lt_f32_e64 s[0:1], 0, v7
  04e0: v_cndmask_b32_e64 v9, v6, v8, s[0:1]
L_04e8:
  04e8: s_andn2_b64 exec, s[24:25], exec
  04ec: s_cbranch_execz 81                                   ; -> L_0634
  04f0: v_and_b32_e32 v9, 0x8040, v6
  04f8: v_mov_b32_e32 v8, 0
  04fc: s_mov_b64 s[26:27], exec
  0500: v_cmpx_ne_u32_e32 0x8040, v9
  0508: s_cbranch_execz 70                                   ; -> L_0624
  050c: v_and_b32_e32 v8, 0x1000, v6
  0514: s_mov_b64 s[28:29], exec
  0518: v_cmpx_eq_u32_e32 0, v8
  051c: s_cbranch_execz 43                                   ; -> L_05cc
  0520: v_and_b32_e32 v8, 16, v6
  0524: s_mov_b64 s[30:31], exec
  0528: v_cmpx_eq_u32_e32 0, v8
  052c: s_cbranch_execz 19                                   ; -> L_057c
  0530: v_and_b32_e32 v10, 0x4201, v6
  0538: v_mov_b32_e32 v8, 0
  053c: v_mov_b32_e32 v9, v6
  0540: s_mov_b64 s[32:33], exec
  0544: v_cmpx_eq_u32_e32 0, v10
  0548: s_cbranch_execz 11                                   ; -> L_0578
  054c: v_cmp_ne_u32_e64 s[0:1], 0, v6
  0554: s_waitcnt vmcnt(0)
  0558: v_cmp_lt_f32_e64 s[2:3], 0, v7
  0560: v_or_b32_e32 v9, 16, v6
  0564: s_and_b64 s[0:1], s[2:3], s[0:1]
  0568: v_cndmask_b32_e64 v8, 0, v7, s[0:1]
  0570: v_cndmask_b32_e64 v9, v6, v9, s[0:1]
L_0578:
  0578: s_mov_b64 exec, s[32:33]
L_057c:
  057c: s_andn2_b64 exec, s[30:31], exec
  0580: s_cbranch_execz 16                                   ; -> L_05c4
  0584: s_mov_b64 s[0:1], exec
  0588: v_cmpx_eq_u32_e32 27, v10
  058c: s_cbranch_execz 9                                    ; -> L_05b4
  0590: s_waitcnt vmcnt(0)
  0594: v_mul_legacy_f32_e32 v7, 0x437f0000, v7              ; 0x437f0000=255f
  059c: v_cvt_u32_f32_e32 v7, v7
  05a0: v_bfe_u32 v7, v7, 4, 4
  05a8: v_cvt_f32_ubyte0_e32 v7, v7
  05ac: v_mul_legacy_f32_e32 v7, 0x3d888889, v7              ; 0x3d888889=0.06666667f
L_05b4:
  05b4: s_mov_b64 exec, s[0:1]
  05b8: v_mov_b32_e32 v9, v6
  05bc: s_waitcnt vmcnt(0)
  05c0: v_mov_b32_e32 v8, v7
L_05c4:
  05c4: s_mov_b64 exec, s[30:31]
  05c8: s_waitcnt vmcnt(0)
L_05cc:
  05cc: s_andn2_b64 exec, s[28:29], exec
  05d0: s_cbranch_execz 18                                   ; -> L_061c
  05d4: v_and_b32_e32 v9, 0x20010, v6
  05dc: v_mov_b32_e32 v8, 0
  05e0: s_mov_b64 s[0:1], exec
  05e4: v_cmpx_eq_u32_e32 0x20010, v9
  05ec: s_cbranch_execz 9                                    ; -> L_0614
  05f0: s_waitcnt vmcnt(0)
  05f4: v_mul_legacy_f32_e32 v7, 0x437f0000, v7              ; 0x437f0000=255f
  05fc: v_cvt_u32_f32_e32 v7, v7
  0600: v_bfe_u32 v7, v7, 4, 4
  0608: v_cvt_f32_ubyte0_e32 v7, v7
  060c: v_mul_legacy_f32_e32 v8, 0x3d888889, v7              ; 0x3d888889=0.06666667f
L_0614:
  0614: s_mov_b64 exec, s[0:1]
  0618: v_mov_b32_e32 v9, v6
L_061c:
  061c: s_mov_b64 exec, s[28:29]
  0620: v_mov_b32_e32 v6, v9
L_0624:
  0624: s_mov_b64 exec, s[26:27]
  0628: v_mov_b32_e32 v9, v6
  062c: s_waitcnt vmcnt(0)
  0630: v_mov_b32_e32 v7, v8
L_0634:
  0634: s_mov_b64 exec, s[22:23]
  0638: v_mov_b32_e32 v6, v9
  063c: s_waitcnt vmcnt(0)
  0640: v_mov_b32_e32 v8, v7
L_0644:
  0644: s_mov_b64 exec, s[20:21]
L_0648:
  0648: s_andn2_b64 exec, s[18:19], exec
  064c: s_cbranch_execz 45                                   ; -> L_0704
  0650: image_load v[7:10], v[8:9], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0658: v_and_b32_e32 v11, 0x2000, v6
  0660: s_mov_b64 s[4:5], exec
  0664: v_cmpx_eq_u32_e32 0, v11
  0668: s_cbranch_execz 34                                   ; -> L_06f4
  066c: s_waitcnt vmcnt(0)
  0670: v_lshrrev_b32_e32 v10, 10, v6
  0674: s_mov_b64 s[8:9], exec
  0678: v_and_b32_e32 v10, 1, v10
  067c: v_cmpx_eq_u32_e32 1, v10
  0680: s_cbranch_execz 26                                   ; -> L_06ec
  0684: v_mul_legacy_f32_e32 v8, 0x437f0000, v8              ; 0x437f0000=255f
  068c: v_mul_legacy_f32_e32 v7, 0x437f0000, v7              ; 0x437f0000=255f
  0694: v_cvt_u32_f32_e32 v8, v8
  0698: v_cvt_u32_f32_e32 v7, v7
  069c: v_and_b32_e32 v10, 8, v8
  06a0: v_lshlrev_b32_e32 v8, 8, v8
  06a4: v_cmp_eq_u32_e64 s[0:1], 0, v10
  06ac: v_and_or_b32 v7, v8, 0x700, v7
  06b8: v_cndmask_b32_e64 v9, 0, v9, s[0:1]
  06c0: v_cmp_ne_u32_e64 s[2:3], 0x7ff, v7
  06cc: v_cmp_lt_f32_e64 s[0:1], 0x3ca0a0a1, v9              ; 0x3ca0a0a1=0.01960784f
  06d8: s_and_b64 s[0:1], s[0:1], s[2:3]
  06dc: v_cndmask_b32_e64 v7, 1, 0x805, s[0:1]
  06e8: v_or_b32_e32 v6, v6, v7
L_06ec:
  06ec: s_mov_b64 exec, s[8:9]
  06f0: v_mov_b32_e32 v8, 0
L_06f4:
  06f4: s_andn2_b64 exec, s[4:5], exec
  06f8: s_waitcnt vmcnt(0)
  06fc: v_mov_b32_e32 v8, v10
  0700: v_or_b32_e32 v6, 16, v6
L_0704:
  0704: s_mov_b64 exec, s[18:19]
  0708: s_waitcnt vmcnt(0)
  070c: v_mov_b32_e32 v7, v8
L_0710:
  0710: s_mov_b64 exec, s[16:17]
  0714: v_lshrrev_b32_e32 v6, 10, v6
  0718: s_waitcnt vmcnt(0)
  071c: v_cmp_lt_f32_e64 s[0:1], 0, v7
  0724: v_and_b32_e32 v6, 1, v6
  0728: v_cmp_eq_u32_e64 s[2:3], 1, v6
  0730: s_or_b64 s[0:1], s[0:1], s[2:3]
  0734: s_or_saveexec_b64 s[2:3], -1
  0738: v_cndmask_b32_e64 v2, 0, v1, s[2:3]
  0740: v_add_f32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  0748: v_add_f32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  0750: v_add_f32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  0758: v_add_f32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  0760: v_permlanex16_b32 v3, v2, 0, 0
  0768: v_add_f32_e32 v2, v3, v2
  076c: v_readlane_b32 s4, v2, 32
  0774: v_add_f32_e32 v2, s4, v2
  0778: v_readlane_b32 s10, v2, 0
  0780: s_mov_b64 exec, s[2:3]
  0784: s_or_saveexec_b64 s[2:3], -1
  0788: v_cndmask_b32_e64 v2, 0, v5, s[2:3]
  0790: v_add_f32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  0798: v_add_f32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  07a0: v_add_f32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  07a8: v_add_f32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  07b0: v_permlanex16_b32 v3, v2, 0, 0
  07b8: v_add_f32_e32 v2, v3, v2
  07bc: v_readlane_b32 s4, v2, 32
  07c4: v_add_f32_e32 v2, s4, v2
  07c8: v_readlane_b32 s11, v2, 0
  07d0: s_mov_b64 exec, s[2:3]
  07d4: s_or_saveexec_b64 s[2:3], -1
  07d8: v_cndmask_b32_e64 v2, 0, v14, s[2:3]
  07e0: v_add_f32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  07e8: v_add_f32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  07f0: v_add_f32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  07f8: v_add_f32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  0800: v_permlanex16_b32 v3, v2, 0, 0
  0808: v_add_f32_e32 v2, v3, v2
  080c: v_readlane_b32 s4, v2, 32
  0814: v_add_f32_e32 v2, s4, v2
  0818: v_readlane_b32 s12, v2, 0
  0820: s_mov_b64 exec, s[2:3]
  0824: v_mul_legacy_f32_e64 v6, s11, s11
  082c: v_cmp_eq_f32_e64 s[2:3], s10, 0
  0834: v_cmp_eq_f32_e64 s[8:9], s11, 0
  083c: v_cmp_eq_f32_e64 s[4:5], s12, 0
  0844: v_mov_b32_e32 v11, 1.0
  0848: v_fmac_f32_e64 v6, s10, s10
  0850: s_and_b64 s[2:3], s[2:3], s[8:9]
  0854: s_xor_b64 s[8:9], vcc, -1
  0858: s_and_b64 s[2:3], s[2:3], s[4:5]
  085c: v_fmac_f32_e64 v6, s12, s12
  0864: v_rsq_f32_e32 v8, v6
  0868: v_mul_legacy_f32_e32 v6, s10, v8
  086c: v_mul_legacy_f32_e32 v7, s11, v8
  0870: v_mul_legacy_f32_e32 v8, s12, v8
  0874: s_and_saveexec_b64 s[4:5], s[8:9]
  0878: v_mul_legacy_f32_e32 v11, v5, v7
  087c: v_fmac_f32_e32 v11, v1, v6
  0880: v_fmac_f32_e32 v11, v14, v8
  0884: s_mov_b64 exec, s[4:5]
  0888: s_or_saveexec_b64 s[4:5], -1
  088c: v_mov_b32_e32 v2, 0x7f800000
  0894: v_cndmask_b32_e64 v2, v2, v11, s[4:5]
  089c: v_min_f32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  08a4: v_min_f32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  08ac: v_min_f32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  08b4: v_min_f32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  08bc: v_permlanex16_b32 v3, v2, 0, 0
  08c4: v_min_f32_e32 v2, v3, v2
  08c8: v_readlane_b32 s8, v2, 32
  08d0: v_min_f32_e32 v2, s8, v2
  08d4: v_readlane_b32 s8, v2, 0
  08dc: s_mov_b64 exec, s[4:5]
  08e0: s_and_b64 s[4:5], vcc, exec
  08e4: s_xor_b64 s[4:5], s[4:5], exec
  08e8: s_bcnt1_i32_b64 s4, s[4:5]
  08ec: s_cselect_b32 s4, 0, 1
  08f0: s_and_b64 s[0:1], s[0:1], exec
  08f4: s_bcnt1_i32_b64 s0, s[0:1]
  08f8: s_cselect_b32 s0, 1, 0
  08fc: v_cmpx_eq_u32_e32 0, v0
  0900: s_cbranch_execz 1                                    ; -> L_0908
  0904: s_branch 2                                           ; -> L_0910
L_0908:
  0908: s_endpgm
  090c: s_nop 0
L_0910:
  0910: v_cmp_ne_u32_e64 s[4:5], s4, 0
  0918: v_cmp_ne_u32_e64 s[0:1], s0, 0
  0920: s_or_b64 s[4:5], s[2:3], s[4:5]
  0924: s_or_b64 s[0:1], s[2:3], s[0:1]
  0928: v_cndmask_b32_e64 v4, v6, 0, s[4:5]
  0930: v_cndmask_b32_e64 v5, v7, 0, s[4:5]
  0938: v_cndmask_b32_e64 v6, v8, 0, s[4:5]
  0940: v_mov_b32_e32 v7, 1.0
  0944: s_and_b64 vcc, exec, s[0:1]
  0948: s_cbranch_vccnz 26                                   ; -> L_09b4
  094c: v_mov_b32_e32 v0, s8
  0950: s_mov_b32 s0, 0xbc996e30                             ; 0xbc996e30=-0.0187293f
  0958: v_sub_f32_e64 v1, 1.0, |s8|
  0960: v_cmp_nge_f32_e64 vcc, s8, 0
  0968: v_fma_f32 v0, |v0|, s0, 0x3d981627                   ; 0x3d981627=0.074261f
  0974: v_sqrt_f32_e32 v1, v1
  0978: v_fma_f32 v0, |s8|, v0, 0xbe593484                   ; 0xbe593484=-0.2121144f
  0984: v_fma_f32 v0, |s8|, v0, 0x3fc90da4                   ; 0x3fc90da4=1.570729f
  0990: v_mul_f32_e32 v7, v1, v0
  0994: v_fma_f32 v0, -v1, v0, 0x40490fdb                    ; 0x40490fdb=3.141593f
  09a0: v_cndmask_b32_e32 v0, v7, v0, vcc
  09a4: v_mul_f32_e32 v0, 0x3ea2f983, v0                     ; 0x3ea2f983=0.3183099f
  09ac: v_mad_f32 v7, v0, 2.0, -1.0
L_09b4:
  09b4: s_load_dwordx8 s[8:15], s[40:41], 32
  09bc: v_mov_b32_e32 v0, s6
  09c0: v_mov_b32_e32 v1, s7
  09c4: s_waitcnt lgkmcnt(0)
  09c8: image_store v[4:7], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  09d0: s_endpgm
