; ============================================================================
; SHADER: firevbuffer:CS_EntityFireResolve_Scalarized_51389984_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x3c60 (15096B, header) | INSNS: 2940 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (23 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg= 78 stride=72 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x058 ( 88) reg= 77 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x080 (128) reg=  1 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x098 (152) reg=  0 stride=60 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b8 (184) reg= 17 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c8 (200) reg= 75 stride=136 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x130 (304) reg= 23 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x158 (344) reg= 11 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1a0 (416) reg=127 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1f0 (496) reg=122 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x250 (592) reg= 63 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x360 (864) reg= 10 stride=12 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 20 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=263 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=143 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 18 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 24 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 23 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 25 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 22 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 21 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg= 27 stride=0 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=32 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=27 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=31 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=30 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=26 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=264 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=8 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=78 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=240 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=3 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=52 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=157 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=263 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=143 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=18 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=24 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=23 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=25 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=20 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=22 tbl_off=0x038
;   slot= 2 type=constants      sgpr=s6..s7 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s8..s8 base_reg=0 tbl_off=0x000
;   slot= 0 type=sampler_heap   sgpr=s9..s9 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b64 s[44:45], exec
  0018: s_wqm_b64 exec, exec
  001c: s_mov_b32 s46, s5
  0020: s_mov_b32 s47, 0
  0024: v_mov_b32_e32 v1, s10
  0028: s_load_dwordx4 s[0:3], s[46:47], 96
  0030: s_mov_b32 s32, s9
  0034: s_waitcnt lgkmcnt(0)
  0038: buffer_load_dword v1, v1, s[0:3], 0 idxen
  0040: s_waitcnt vmcnt(0)
  0044: v_readfirstlane_b32 s5, v1
  0048: s_cmp_eq_u32 s5, -1
  004c: s_cbranch_scc1 0xea7                                 ; -> L_3aec
  0050: s_load_dwordx4 s[0:3], s[46:47], 0x140
  0058: v_lshrrev_b32_e32 v2, 1, v0
  005c: v_and_b32_e32 v1, 1, v0
  0060: v_bfe_u32 v3, v0, 1, 1
  0068: v_lshrrev_b32_e32 v0, 3, v0
  006c: v_and_b32_e32 v2, 6, v2
  0070: v_and_or_b32 v3, v0, 0x1ffffffe, v3
  007c: s_waitcnt lgkmcnt(0)
  0080: s_buffer_load_dwordx4 s[0:3], s[0:3], null
  0088: s_waitcnt lgkmcnt(0)
  008c: s_lshl_b32 s3, s5, 3
  0090: s_bfe_u32 s2, s5, 0x100010
  0098: s_and_b32 s3, s3, 0x7fff8
  00a0: v_or3_b32 v0, v2, v1, s3
  00a8: v_lshl_add_u32 v1, s2, 3, v3
  00b0: v_cmp_le_u32_e32 vcc, s0, v0
  00b4: v_cmp_le_u32_e64 s[0:1], s1, v1
  00bc: s_or_b64 s[0:1], vcc, s[0:1]
  00c0: s_xor_b64 s[0:1], s[0:1], -1
  00c4: s_and_saveexec_b64 s[0:1], s[0:1]
  00c8: s_cbranch_execz 0xe88                                ; -> L_3aec
  00cc: s_load_dwordx4 s[0:3], s[46:47], null
  00d4: s_load_dwordx8 s[12:19], s[46:47], 64
  00dc: v_cvt_f32_u32_e32 v3, v0
  00e0: v_cvt_f32_u32_e32 v2, v1
  00e4: v_mov_b32_e32 v13, 0
  00e8: s_mov_b64 s[48:49], exec
  00ec: v_add_f32_e32 v8, 0.5, v3
  00f0: v_add_f32_e32 v9, 0.5, v2
  00f4: v_add_f32_e32 v10, v3, v3
  00f8: v_add_f32_e32 v2, v2, v2
  00fc: v_mov_b32_e32 v24, v13
  0100: v_cvt_u32_f32_e32 v4, v8
  0104: v_cvt_u32_f32_e32 v5, v9
  0108: v_mov_b32_e32 v25, v13
  010c: v_mov_b32_e32 v26, v13
  0110: v_mov_b32_e32 v23, v13
  0114: v_mov_b32_e32 v28, v13
  0118: v_mov_b32_e32 v22, v13
  011c: v_mov_b32_e32 v21, v13
  0120: s_waitcnt lgkmcnt(0)
  0124: s_buffer_load_dwordx4 s[20:23], s[0:3], 68
  012c: image_load v[4:7], v[4:5], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0134: v_mov_b32_e32 v20, v13
  0138: v_mov_b32_e32 v19, v13
  013c: v_mov_b32_e32 v14, v13
  0140: s_waitcnt lgkmcnt(0)
  0144: v_fma_f32 v3, -v2, s23, 1.0
  014c: v_fma_f32 v2, v10, s22, -1.0
  0154: s_waitcnt vmcnt(0)
  0158: v_cmpx_ne_u32_e32 0, v5
  015c: s_cbranch_execz 0xcdf                                ; -> L_34dc
  0160: s_mov_b32 s5, 0
  0164: v_mul_f32_e32 v10, s22, v8
  0168: s_load_dwordx8 s[12:19], s[4:5], 0x940
  0170: v_mul_f32_e32 v11, s23, v9
  0174: v_lshrrev_b32_e32 v12, 16, v5
  0178: v_cvt_f32_ubyte3_e32 v13, v7
  017c: v_mul_f32_e32 v10, s20, v10
  0180: v_and_b32_e32 v27, 0x7ffff, v4
  0188: v_mul_f32_e32 v11, s21, v11
  018c: s_load_dwordx4 s[20:23], s[4:5], 0x560
  0194: v_fma_f32 v14, 0x3c008081, v13, -1.0                 ; 0x3c008081=0.007843138f
  01a0: v_cvt_u32_f32_e32 v10, v10
  01a4: s_mov_b32 s9, -1
  01a8: v_cvt_u32_f32_e32 v11, v11
  01ac: v_add_nc_u32_sdwa v15, s9, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  01b4: v_cmp_le_f32_e32 vcc, 0, v14
  01b8: v_and_b32_e32 v7, 0xffffff, v7
  01c0: v_mov_b32_e32 v13, 0
  01c4: s_mov_b64 s[50:51], exec
  01c8: v_cvt_f32_u32_e32 v7, v7
  01cc: s_waitcnt lgkmcnt(0)
  01d0: image_load v16, v[10:11], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  01d8: v_nop
  01dc: s_buffer_load_dwordx8 s[12:19], s[0:3], 8
  01e4: s_buffer_load_dwordx4 s[0:3], s[0:3], 40
  01ec: s_waitcnt lgkmcnt(0)
  01f0: s_mov_b32 s3, 0x33800001                             ; 0x33800001=f16(5.9605e-08,0.23438)
  01f8: v_mov_b32_e32 v20, v13
  01fc: v_mov_b32_e32 v21, v13
  0200: v_mov_b32_e32 v22, v13
  0204: buffer_load_dword v24, v12, s[20:23], 0 idxen offset:20
  020c: v_cvt_f32_ubyte3_e32 v12, v6
  0210: v_mov_b32_e32 v28, v13
  0214: v_mov_b32_e32 v26, v13
  0218: v_mov_b32_e32 v25, v13
  021c: v_fma_f32 v17, 0x3c008081, v12, -1.0                 ; 0x3c008081=0.007843138f
  0228: v_sub_f32_e64 v12, 1.0, |v17|
  0230: v_add_f32_e64 v18, s13, 1.0
  0238: v_fma_f32 v32, v3, s1, s2
  0240: v_sub_f32_e64 v29, v12, |v14|
  0248: v_lshrrev_b32_e32 v12, 19, v4
  024c: v_and_b32_e32 v4, 0xffffff, v6
  0254: v_fma_f32 v33, s18, v3, s19
  025c: v_fma_f32 v3, s15, v3, s16
  0264: v_max_f32_e64 v6, -v29, -v29 clamp
  026c: v_fmac_f32_e32 v32, s0, v2
  0270: v_cvt_f32_u32_e32 v4, v4
  0274: v_fmac_f32_e32 v33, s17, v2
  0278: v_fmac_f32_e32 v3, s14, v2
  027c: v_cndmask_b32_e64 v19, v6, -v6, vcc
  0284: v_cmp_le_f32_e32 vcc, 0, v17
  0288: v_cndmask_b32_e64 v23, v6, -v6, vcc
  0290: v_add_f32_e32 v6, v19, v14
  0294: v_mov_b32_e32 v14, v13
  0298: v_mov_b32_e32 v19, v13
  029c: v_add_f32_e32 v5, v23, v17
  02a0: v_mul_legacy_f32_e32 v17, v6, v6
  02a4: v_mov_b32_e32 v23, v13
  02a8: v_fmac_f32_e32 v17, v5, v5
  02ac: v_fmac_f32_e32 v17, v29, v29
  02b0: v_rsq_f32_e32 v31, v17
  02b4: v_mul_legacy_f32_e32 v5, v5, v31
  02b8: v_mul_legacy_f32_e32 v6, v6, v31
  02bc: s_waitcnt vmcnt(1)
  02c0: v_sub_f32_e32 v18, v18, v16
  02c4: v_mul_legacy_f32_e64 v16, 0x33800001, v7 clamp       ; 0x33800001=f16(5.9605e-08,0.23438)
  02d0: v_mad_legacy_f32 v7, -v4, s3, 1.0 clamp
  02d8: v_rcp_f32_e32 v30, v18
  02dc: v_mul_legacy_f32_e64 v18, 0x33800001, v4 clamp       ; 0x33800001=f16(5.9605e-08,0.23438)
  02e8: v_sub_f32_e32 v17, v7, v16
  02ec: v_mul_legacy_f32_e32 v7, v31, v29
  02f0: s_waitcnt vmcnt(0)
  02f4: v_lshrrev_b32_e32 v29, 16, v24
  02f8: v_mov_b32_e32 v24, v13
  02fc: v_mul_legacy_f32_e32 v30, s12, v30
  0300: v_mul_legacy_f32_e32 v4, v30, v3
  0304: v_mul_legacy_f32_e32 v2, v30, v33
  0308: v_mul_legacy_f32_e32 v3, v30, v32
  030c: v_cmpx_ne_u32_e32 0, v29
  0310: s_cbranch_execz 0xc72                                ; -> L_34dc
  0314: s_load_dwordx8 s[24:31], s[4:5], 0x7c0
  031c: s_load_dwordx8 s[16:23], s[4:5], 0x680
  0324: s_and_b64 s[0:1], s[44:45], exec
  0328: v_mov_b32_e32 v14, 0
  032c: s_ff1_i32_b64 s0, s[0:1]
  0330: s_mov_b32 s9, 0
  0334: v_readlane_b32 s80, v29, s0
  033c: s_mov_b64 s[0:1], exec
  0340: s_waitcnt lgkmcnt(0)
  0344: image_load v13, v[10:11], s[24:31] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  034c: s_waitcnt vmcnt(0)
  0350: v_mul_legacy_f32_e32 v13, 0x437f0000, v13            ; 0x437f0000=255f
  0358: v_cvt_u32_f32_e32 v13, v13
  035c: v_and_b32_e32 v13, 31, v13
  0360: v_cmpx_ne_u32_e32 0, v13
  0364: s_cbranch_execz 0x81                                 ; -> L_056c
  0368: v_mov_b32_e32 v14, 1
  036c: s_mov_b64 s[2:3], exec
  0370: v_cmpx_ne_u32_e32 1, v13
  0374: s_cbranch_execz 0x7d                                 ; -> L_056c
  0378: v_mov_b32_e32 v14, 4
  037c: s_mov_b64 s[10:11], exec
  0380: v_cmpx_ne_u32_e32 2, v13
  0384: s_cbranch_execz 0x79                                 ; -> L_056c
  0388: v_mov_b32_e32 v14, 2
  038c: s_mov_b64 s[12:13], exec
  0390: v_cmpx_ne_u32_e32 3, v13
  0394: s_cbranch_execz 0x75                                 ; -> L_056c
  0398: v_mov_b32_e32 v14, 64
  039c: s_mov_b64 s[14:15], exec
  03a0: v_cmpx_ne_u32_e32 4, v13
  03a4: s_cbranch_execz 0x71                                 ; -> L_056c
  03a8: v_mov_b32_e32 v14, 16
  03ac: s_mov_b64 s[24:25], exec
  03b0: v_cmpx_ne_u32_e32 5, v13
  03b4: s_cbranch_execz 0x6d                                 ; -> L_056c
  03b8: v_mov_b32_e32 v14, 0x80
  03c0: s_mov_b64 s[26:27], exec
  03c4: v_cmpx_ne_u32_e32 6, v13
  03c8: s_cbranch_execz 0x68                                 ; -> L_056c
  03cc: v_mov_b32_e32 v14, 8
  03d0: s_mov_b64 s[28:29], exec
  03d4: v_cmpx_ne_u32_e32 7, v13
  03d8: s_cbranch_execz 0x64                                 ; -> L_056c
  03dc: v_mov_b32_e32 v14, 0x1000
  03e4: s_mov_b64 s[30:31], exec
  03e8: v_cmpx_ne_u32_e32 8, v13
  03ec: s_cbranch_execz 95                                   ; -> L_056c
  03f0: v_mov_b32_e32 v14, 0x200
  03f8: s_mov_b64 s[34:35], exec
  03fc: v_cmpx_ne_u32_e32 9, v13
  0400: s_cbranch_execz 90                                   ; -> L_056c
  0404: v_mov_b32_e32 v14, 0x4000
  040c: s_mov_b64 s[36:37], exec
  0410: v_cmpx_ne_u32_e32 10, v13
  0414: s_cbranch_execz 85                                   ; -> L_056c
  0418: v_mov_b32_e32 v14, 0x8000
  0420: s_mov_b64 s[38:39], exec
  0424: v_cmpx_ne_u32_e32 11, v13
  0428: s_cbranch_execz 80                                   ; -> L_056c
  042c: v_mov_b32_e32 v14, 0x18000
  0434: s_mov_b64 s[40:41], exec
  0438: v_cmpx_ne_u32_e32 12, v13
  043c: s_cbranch_execz 75                                   ; -> L_056c
  0440: v_mov_b32_e32 v14, 0x40000
  0448: s_mov_b64 s[42:43], exec
  044c: v_cmpx_ne_u32_e32 28, v13
  0450: s_cbranch_execz 70                                   ; -> L_056c
  0454: v_mov_b32_e32 v14, 0x2020
  045c: s_mov_b64 s[52:53], exec
  0460: v_cmpx_ne_u32_e32 29, v13
  0464: s_cbranch_execz 65                                   ; -> L_056c
  0468: v_mov_b32_e32 v14, 5
  046c: s_mov_b64 s[54:55], exec
  0470: v_cmpx_ne_u32_e32 13, v13
  0474: s_cbranch_execz 61                                   ; -> L_056c
  0478: v_mov_b32_e32 v14, 0x8001
  0480: s_mov_b64 s[56:57], exec
  0484: v_cmpx_ne_u32_e32 14, v13
  0488: s_cbranch_execz 56                                   ; -> L_056c
  048c: v_mov_b32_e32 v14, 0x18001
  0494: s_mov_b64 s[58:59], exec
  0498: v_cmpx_ne_u32_e32 15, v13
  049c: s_cbranch_execz 51                                   ; -> L_056c
  04a0: v_mov_b32_e32 v14, 3
  04a4: s_mov_b64 s[60:61], exec
  04a8: v_cmpx_ne_u32_e32 16, v13
  04ac: s_cbranch_execz 47                                   ; -> L_056c
  04b0: v_mov_b32_e32 v14, 0x1001
  04b8: s_mov_b64 s[62:63], exec
  04bc: v_cmpx_ne_u32_e32 17, v13
  04c0: s_cbranch_execz 42                                   ; -> L_056c
  04c4: v_mov_b32_e32 v14, 12
  04c8: s_mov_b64 s[64:65], exec
  04cc: v_cmpx_ne_u32_e32 18, v13
  04d0: s_cbranch_execz 38                                   ; -> L_056c
  04d4: v_mov_b32_e32 v14, 44
  04d8: s_mov_b64 s[66:67], exec
  04dc: v_cmpx_ne_u32_e32 19, v13
  04e0: s_cbranch_execz 34                                   ; -> L_056c
  04e4: v_mov_b32_e32 v14, 10
  04e8: s_mov_b64 s[68:69], exec
  04ec: v_cmpx_ne_u32_e32 20, v13
  04f0: s_cbranch_execz 30                                   ; -> L_056c
  04f4: v_mov_b32_e32 v14, 0x422
  04fc: s_mov_b64 s[70:71], exec
  0500: v_cmpx_ne_u32_e32 21, v13
  0504: s_cbranch_execz 25                                   ; -> L_056c
  0508: v_mov_b32_e32 v14, 0x622
  0510: s_mov_b64 s[72:73], exec
  0514: v_cmpx_ne_u32_e32 22, v13
  0518: s_cbranch_execz 20                                   ; -> L_056c
  051c: v_mov_b32_e32 v14, 0x240
  0524: s_mov_b64 s[74:75], exec
  0528: v_cmpx_ne_u32_e32 23, v13
  052c: s_cbranch_execz 15                                   ; -> L_056c
  0530: v_mov_b32_e32 v14, 0x8040
  0538: s_mov_b64 s[76:77], exec
  053c: v_cmpx_ne_u32_e32 24, v13
  0540: v_mov_b32_e32 v14, 0x8200
  0548: s_mov_b64 s[78:79], exec
  054c: v_cmpx_ne_u32_e32 25, v13
  0550: v_cmp_eq_u32_e32 vcc, 27, v13
  0554: v_cndmask_b32_e64 v14, 0, 0x21010, vcc
  0560: v_cmp_ne_u32_e32 vcc, 26, v13
  0564: v_cndmask_b32_e32 v14, 0x21000, v14, vcc
L_056c:
  056c: s_mov_b64 exec, s[0:1]
  0570: s_load_dwordx4 s[24:27], s[4:5], 0xd80
  0578: s_mov_b32 s33, 0
  057c: s_waitcnt lgkmcnt(0)
  0580: buffer_load_dword v19, v15, s[24:27], 0 idxen
  0588: buffer_load_dword v21, v15, s[24:27], 0 idxen offset:4
  0590: s_waitcnt vmcnt(1)
  0594: v_cmp_gt_i32_e32 vcc, 0, v19
  0598: v_lshlrev_b32_e32 v20, 5, v19
  059c: s_waitcnt vmcnt(0)
  05a0: v_lshlrev_b32_e32 v19, 5, v21
  05a4: s_and_saveexec_b64 s[10:11], vcc
  05a8: s_cbranch_execz 1                                    ; -> L_05b0
  05ac: s_branch 56                                          ; -> L_0690
L_05b0:
  05b0: s_andn2_b64 exec, s[10:11], exec
  05b4: s_cbranch_execz 0xee                                 ; -> L_0970
  05b8: v_mul_u32_u24_e32 v22, 3, v27
  05bc: s_mov_b64 s[12:13], exec
  05c0: s_mov_b64 s[14:15], exec
  05c4: s_nop 0
L_05c8:
  05c8: v_readfirstlane_b32 s0, v20
  05cc: v_cmpx_eq_u32_e32 s0, v20
  05d0: s_load_dwordx4 s[0:3], s[8:9], s0
  05d8: s_waitcnt lgkmcnt(0)
  05dc: s_nop 0
  05e0: s_nop 0
  05e4: s_nop 0
  05e8: buffer_load_format_x v21, v22, s[0:3], 0 idxen
  05f0: s_andn2_wrexec_b64 s[14:15], s[14:15]
  05f4: s_cbranch_execnz -12                                 ; -> L_05c8
  05f8: s_mov_b64 exec, s[12:13]
  05fc: v_mad_u32_u24 v22, v27, 3, 1
  0604: s_mov_b64 s[12:13], exec
  0608: s_mov_b64 s[14:15], exec
  060c: s_nop 0
L_0610:
  0610: v_readfirstlane_b32 s0, v20
  0614: v_cmpx_eq_u32_e32 s0, v20
  0618: s_load_dwordx4 s[0:3], s[8:9], s0
  0620: s_waitcnt lgkmcnt(0)
  0624: s_nop 0
  0628: s_nop 0
  062c: s_nop 0
  0630: buffer_load_format_x v32, v22, s[0:3], 0 idxen
  0638: s_andn2_wrexec_b64 s[14:15], s[14:15]
  063c: s_cbranch_execnz -12                                 ; -> L_0610
  0640: s_mov_b64 exec, s[12:13]
  0644: v_mad_u32_u24 v23, v27, 3, 2
  064c: s_mov_b64 s[12:13], exec
  0650: s_mov_b64 s[14:15], exec
  0654: s_nop 0
L_0658:
  0658: v_readfirstlane_b32 s0, v20
  065c: v_cmpx_eq_u32_e32 s0, v20
  0660: s_load_dwordx4 s[0:3], s[8:9], s0
  0668: s_waitcnt lgkmcnt(0)
  066c: s_nop 0
  0670: s_nop 0
  0674: s_nop 0
  0678: buffer_load_format_x v22, v23, s[0:3], 0 idxen
  0680: s_andn2_wrexec_b64 s[14:15], s[14:15]
  0684: s_cbranch_execnz -12                                 ; -> L_0658
  0688: s_mov_b64 exec, s[12:13]
  068c: s_branch 0xb8                                        ; -> L_0970
L_0690:
  0690: s_mov_b64 s[12:13], exec
  0694: s_mov_b64 s[14:15], exec
L_0698:
  0698: v_readfirstlane_b32 s0, v20
  069c: v_cmpx_eq_u32_e32 s0, v20
  06a0: s_load_dwordx4 s[0:3], s[8:9], s0
  06a8: s_waitcnt lgkmcnt(0)
  06ac: s_nop 0
  06b0: s_nop 0
  06b4: s_nop 0
  06b8: buffer_load_dword v21, off, s[0:3], 0
  06c0: s_andn2_wrexec_b64 s[14:15], s[14:15]
  06c4: s_cbranch_execnz -12                                 ; -> L_0698
  06c8: s_mov_b64 exec, s[12:13]
  06cc: s_waitcnt vmcnt(0)
  06d0: v_lshlrev_b32_e32 v21, 4, v21
  06d4: s_mov_b64 s[12:13], exec
  06d8: s_mov_b64 s[14:15], exec
  06dc: v_and_or_b32 v21, v21, 0x1ffff0, 12
  06e8: v_lshl_add_u32 v21, v27, 2, v21
L_06f0:
  06f0: v_readfirstlane_b32 s0, v20
  06f4: v_cmpx_eq_u32_e32 s0, v20
  06f8: s_load_dwordx4 s[0:3], s[8:9], s0
  0700: s_waitcnt lgkmcnt(0)
  0704: s_nop 0
  0708: s_nop 0
  070c: s_nop 0
  0710: buffer_load_dword v22, v21, s[0:3], 0 offen
  0718: s_andn2_wrexec_b64 s[14:15], s[14:15]
  071c: s_cbranch_execnz -12                                 ; -> L_06f0
  0720: s_mov_b64 exec, s[12:13]
  0724: s_waitcnt vmcnt(0)
  0728: v_lshrrev_b32_e32 v21, 17, v22
  072c: s_mov_b64 s[12:13], exec
  0730: s_mov_b64 s[14:15], exec
  0734: v_and_b32_e32 v21, 0x7ff0, v21
  073c: s_nop 0
L_0740:
  0740: v_readfirstlane_b32 s0, v20
  0744: v_cmpx_eq_u32_e32 s0, v20
  0748: s_load_dwordx4 s[0:3], s[8:9], s0
  0750: s_waitcnt lgkmcnt(0)
  0754: s_nop 0
  0758: s_nop 0
  075c: s_nop 0
  0760: buffer_load_dwordx2 v[23:24], off, s[0:3], 0
  0768: s_andn2_wrexec_b64 s[14:15], s[14:15]
  076c: s_cbranch_execnz -12                                 ; -> L_0740
  0770: s_mov_b64 exec, s[12:13]
  0774: s_mov_b64 s[12:13], exec
  0778: s_mov_b64 s[14:15], exec
  077c: s_nop 0
L_0780:
  0780: v_readfirstlane_b32 s0, v20
  0784: v_cmpx_eq_u32_e32 s0, v20
  0788: s_load_dwordx4 s[0:3], s[8:9], s0
  0790: s_waitcnt lgkmcnt(0)
  0794: s_nop 0
  0798: s_nop 0
  079c: s_nop 0
  07a0: buffer_load_dwordx2 v[25:26], v21, s[0:3], 0 offen offset:12
  07a8: s_andn2_wrexec_b64 s[14:15], s[14:15]
  07ac: s_cbranch_execnz -12                                 ; -> L_0780
  07b0: s_mov_b64 exec, s[12:13]
  07b4: s_waitcnt vmcnt(0)
  07b8: v_and_b32_e32 v21, 0xffff, v26
  07c0: v_lshlrev_b32_e32 v25, 2, v25
  07c4: v_lshlrev_b32_e32 v23, 4, v23
  07c8: v_lshlrev_b32_e32 v24, 2, v24
  07cc: s_mov_b64 s[12:13], exec
  07d0: s_mov_b64 s[14:15], exec
  07d4: v_and_or_b32 v21, v25, 0x10000, v21
  07e0: v_and_or_b32 v23, v23, 0x1ffff0, 12
  07ec: v_lshlrev_b32_e32 v25, 1, v22
  07f0: v_lshlrev_b32_e32 v21, 1, v21
  07f4: v_add3_u32 v23, v23, v24, v21
  07fc: v_and_b32_e32 v21, 0xfe, v25
  0804: v_add_nc_u32_e32 v21, v23, v21
  0808: v_and_b32_e32 v24, 0x7ffffffc, v21
L_0810:
  0810: v_readfirstlane_b32 s0, v20
  0814: v_cmpx_eq_u32_e32 s0, v20
  0818: s_load_dwordx4 s[0:3], s[8:9], s0
  0820: s_waitcnt lgkmcnt(0)
  0824: s_nop 0
  0828: s_nop 0
  082c: s_nop 0
  0830: buffer_load_dword v25, v24, s[0:3], 0 offen
  0838: s_andn2_wrexec_b64 s[14:15], s[14:15]
  083c: s_cbranch_execnz -12                                 ; -> L_0810
  0840: s_mov_b64 exec, s[12:13]
  0844: v_lshrrev_b32_e32 v24, 6, v22
  0848: v_lshrrev_b32_e32 v21, 1, v21
  084c: s_waitcnt vmcnt(0)
  0850: v_lshrrev_b32_e32 v26, 16, v25
  0854: v_and_b32_e32 v25, 0xffff, v25
  085c: s_mov_b64 s[12:13], exec
  0860: v_and_b32_e32 v24, 0xfe, v24
  0868: v_and_b32_e32 v21, 1, v21
  086c: s_mov_b64 s[14:15], exec
  0870: v_add_nc_u32_e32 v24, v23, v24
  0874: v_cmp_eq_u32_e64 s[0:1], 1, v21
  087c: v_cndmask_b32_e64 v21, v25, v26, s[0:1]
  0884: v_and_b32_e32 v25, 0x7ffffffc, v24
  088c: s_nop 0
L_0890:
  0890: v_readfirstlane_b32 s0, v20
  0894: v_cmpx_eq_u32_e32 s0, v20
  0898: s_load_dwordx4 s[0:3], s[8:9], s0
  08a0: s_waitcnt lgkmcnt(0)
  08a4: s_nop 0
  08a8: s_nop 0
  08ac: s_nop 0
  08b0: buffer_load_dword v26, v25, s[0:3], 0 offen
  08b8: s_andn2_wrexec_b64 s[14:15], s[14:15]
  08bc: s_cbranch_execnz -12                                 ; -> L_0890
  08c0: s_mov_b64 exec, s[12:13]
  08c4: v_lshrrev_b32_e32 v22, 13, v22
  08c8: v_lshrrev_b32_e32 v24, 1, v24
  08cc: s_waitcnt vmcnt(0)
  08d0: v_lshrrev_b32_e32 v25, 16, v26
  08d4: v_and_b32_e32 v26, 0xffff, v26
  08dc: s_mov_b64 s[12:13], exec
  08e0: v_and_b32_e32 v22, 0xfe, v22
  08e8: v_and_b32_e32 v24, 1, v24
  08ec: s_mov_b64 s[14:15], exec
  08f0: v_add_nc_u32_e32 v22, v23, v22
  08f4: v_cmp_eq_u32_e64 s[0:1], 1, v24
  08fc: v_and_b32_e32 v23, 0x7ffffffc, v22
  0904: v_cndmask_b32_e64 v32, v26, v25, s[0:1]
  090c: s_nop 0
L_0910:
  0910: v_readfirstlane_b32 s0, v20
  0914: v_cmpx_eq_u32_e32 s0, v20
  0918: s_load_dwordx4 s[0:3], s[8:9], s0
  0920: s_waitcnt lgkmcnt(0)
  0924: s_nop 0
  0928: s_nop 0
  092c: s_nop 0
  0930: buffer_load_dword v24, v23, s[0:3], 0 offen
  0938: s_andn2_wrexec_b64 s[14:15], s[14:15]
  093c: s_cbranch_execnz -12                                 ; -> L_0910
  0940: s_mov_b64 exec, s[12:13]
  0944: v_lshrrev_b32_e32 v22, 1, v22
  0948: s_waitcnt vmcnt(0)
  094c: v_lshrrev_b32_e32 v23, 16, v24
  0950: v_and_b32_e32 v24, 0xffff, v24
  0958: v_and_b32_e32 v22, 1, v22
  095c: v_cmp_eq_u32_e64 s[0:1], 1, v22
  0964: v_cndmask_b32_e64 v22, v24, v23, s[0:1]
  096c: s_branch 0xc60                                       ; -> L_3af0
L_0970:
  0970: s_mov_b64 exec, s[10:11]
  0974: s_mov_b64 s[10:11], exec
  0978: s_mov_b64 s[12:13], exec
  097c: s_nop 0
L_0980:
  0980: v_readfirstlane_b32 s0, v19
  0984: v_cmpx_eq_u32_e32 s0, v19
  0988: s_load_dwordx4 s[0:3], s[8:9], s0
  0990: s_waitcnt lgkmcnt(0)
  0994: s_nop 0
  0998: s_nop 0
  099c: s_nop 0
  09a0: buffer_load_dword v26, off, s[0:3], 0
  09a8: s_andn2_wrexec_b64 s[12:13], s[12:13]
  09ac: s_cbranch_execnz -12                                 ; -> L_0980
  09b0: s_mov_b64 exec, s[10:11]
  09b4: v_mov_b32_e32 v30, 0
  09b8: s_waitcnt vmcnt(0)
  09bc: v_and_b32_e32 v23, 31, v26
  09c0: v_mov_b32_e32 v29, v30
  09c4: v_cmp_eq_u32_e64 s[0:1], 2, v23
  09cc: v_mov_b32_e32 v28, v30
  09d0: v_mov_b32_e32 v27, v30
  09d4: v_mov_b32_e32 v35, v30
  09d8: v_mov_b32_e32 v34, v30
  09dc: v_mov_b32_e32 v33, v30
  09e0: s_and_saveexec_b64 s[2:3], s[0:1]
  09e4: s_cbranch_execz 31                                   ; -> L_0a64
  09e8: s_mov_b64 s[10:11], exec
  09ec: s_mov_b64 s[28:29], exec
L_09f0:
  09f0: v_readfirstlane_b32 s12, v19
  09f4: v_cmpx_eq_u32_e32 s12, v19
  09f8: s_load_dwordx4 s[12:15], s[8:9], s12
  0a00: s_waitcnt lgkmcnt(0)
  0a04: s_nop 0
  0a08: s_nop 0
  0a0c: s_nop 0
  0a10: buffer_load_dwordx4 v[27:30], off, s[12:15], 0 offset:96
  0a18: s_andn2_wrexec_b64 s[28:29], s[28:29]
  0a1c: s_cbranch_execnz -12                                 ; -> L_09f0
  0a20: s_mov_b64 exec, s[10:11]
  0a24: s_mov_b64 s[10:11], exec
  0a28: s_mov_b64 s[28:29], exec
  0a2c: s_nop 0
L_0a30:
  0a30: v_readfirstlane_b32 s12, v19
  0a34: v_cmpx_eq_u32_e32 s12, v19
  0a38: s_load_dwordx4 s[12:15], s[8:9], s12
  0a40: s_waitcnt lgkmcnt(0)
  0a44: s_nop 0
  0a48: s_nop 0
  0a4c: s_nop 0
  0a50: buffer_load_dwordx3 v[33:35], off, s[12:15], 0 offset:112
  0a58: s_andn2_wrexec_b64 s[28:29], s[28:29]
  0a5c: s_cbranch_execnz -12                                 ; -> L_0a30
  0a60: s_mov_b64 exec, s[10:11]
L_0a64:
  0a64: s_mov_b64 exec, s[2:3]
  0a68: s_waitcnt vmcnt(1)
  0a6c: v_mov_b32_e32 v31, v28
  0a70: v_mov_b32_e32 v28, v29
  0a74: v_cmp_eq_u32_e64 s[2:3], 3, v23
  0a7c: s_and_saveexec_b64 s[28:29], s[2:3]
  0a80: s_cbranch_execz 25                                   ; -> L_0ae8
  0a84: v_lshrrev_b32_e32 v23, 3, v26
  0a88: v_lshrrev_b32_e32 v24, 7, v26
  0a8c: s_mov_b64 s[10:11], exec
  0a90: s_mov_b64 s[30:31], exec
  0a94: v_and_b32_e32 v23, 60, v23
  0a98: v_and_b32_e32 v24, 0x1fffffc, v24
  0aa0: v_mul_lo_u32 v23, v23, v21
  0aa8: v_add_nc_u32_e32 v27, v23, v24
  0aac: s_nop 0
L_0ab0:
  0ab0: v_readfirstlane_b32 s12, v19
  0ab4: v_cmpx_eq_u32_e32 s12, v19
  0ab8: s_load_dwordx4 s[12:15], s[8:9], s12
  0ac0: s_waitcnt lgkmcnt(0)
  0ac4: s_nop 0
  0ac8: s_nop 0
  0acc: s_nop 0
  0ad0: buffer_load_dwordx3 v[23:25], v27, s[12:15], 0 offen
  0ad8: s_andn2_wrexec_b64 s[30:31], s[30:31]
  0adc: s_cbranch_execnz -12                                 ; -> L_0ab0
  0ae0: s_mov_b64 exec, s[10:11]
  0ae4: s_waitcnt vmcnt(1)
L_0ae8:
  0ae8: s_andn2_b64 exec, s[28:29], exec
  0aec: s_cbranch_execz 57                                   ; -> L_0bd4
  0af0: s_waitcnt vmcnt(0)
  0af4: v_mov_b32_e32 v25, 0
  0af8: v_mov_b32_e32 v24, v25
  0afc: v_mov_b32_e32 v23, v25
  0b00: s_and_saveexec_b64 s[30:31], s[0:1]
  0b04: s_cbranch_execz 51                                   ; -> L_0bd4
  0b08: v_lshrrev_b32_e32 v23, 3, v26
  0b0c: v_lshrrev_b32_e32 v24, 7, v26
  0b10: s_mov_b64 s[10:11], exec
  0b14: s_mov_b64 s[34:35], exec
  0b18: v_and_b32_e32 v23, 60, v23
  0b1c: v_and_b32_e32 v24, 0x1fffffc, v24
  0b24: v_mul_lo_u32 v23, v23, v21
  0b2c: v_add_nc_u32_e32 v23, v23, v24
L_0b30:
  0b30: v_readfirstlane_b32 s12, v19
  0b34: v_cmpx_eq_u32_e32 s12, v19
  0b38: s_load_dwordx4 s[12:15], s[8:9], s12
  0b40: s_waitcnt lgkmcnt(0)
  0b44: s_nop 0
  0b48: s_nop 0
  0b4c: s_nop 0
  0b50: buffer_load_dwordx2 v[24:25], v23, s[12:15], 0 offen
  0b58: s_andn2_wrexec_b64 s[34:35], s[34:35]
  0b5c: s_cbranch_execnz -12                                 ; -> L_0b30
  0b60: s_mov_b64 exec, s[10:11]
  0b64: s_waitcnt vmcnt(0)
  0b68: v_lshlrev_b32_e32 v23, 8, v25
  0b6c: v_lshrrev_b32_e32 v29, 8, v24
  0b70: v_cvt_f32_u32_sdwa v25, v25 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0b78: s_mov_b64 s[12:13], exec
  0b7c: v_perm_b32 v23, v23, v24, 0xc060500
  0b88: v_cvt_f32_u32_e32 v24, v29
  0b8c: v_fmac_f32_e32 v28, v25, v35
  0b90: v_cvt_f32_u32_e32 v23, v23
  0b94: v_fmac_f32_e32 v27, v24, v33
  0b98: v_fmac_f32_e32 v31, v23, v34
  0b9c: v_cmpx_ne_u32_e32 0, v30
  0ba0: v_cmp_eq_u32_e64 s[10:11], 1, v30
  0ba8: v_cndmask_b32_e64 v23, v27, v31, s[10:11]
  0bb0: v_cndmask_b32_e64 v31, v31, v28, s[10:11]
  0bb8: v_cndmask_b32_e64 v27, v28, v27, s[10:11]
  0bc0: v_mov_b32_e32 v28, v23
  0bc4: s_mov_b64 exec, s[12:13]
  0bc8: v_mov_b32_e32 v25, v27
  0bcc: v_mov_b32_e32 v24, v31
  0bd0: v_mov_b32_e32 v23, v28
L_0bd4:
  0bd4: s_mov_b64 exec, s[28:29]
  0bd8: s_mov_b64 s[10:11], exec
  0bdc: s_mov_b64 s[28:29], exec
L_0be0:
  0be0: v_readfirstlane_b32 s12, v19
  0be4: v_cmpx_eq_u32_e32 s12, v19
  0be8: s_load_dwordx4 s[12:15], s[8:9], s12
  0bf0: s_waitcnt lgkmcnt(0)
  0bf4: s_nop 0
  0bf8: s_nop 0
  0bfc: s_nop 0
  0c00: buffer_load_dword v27, off, s[12:15], 0 offset:8
  0c08: s_andn2_wrexec_b64 s[28:29], s[28:29]
  0c0c: s_cbranch_execnz -12                                 ; -> L_0be0
  0c10: s_mov_b64 exec, s[10:11]
  0c14: s_waitcnt vmcnt(0)
  0c18: v_and_b32_e32 v31, 31, v27
  0c1c: v_cmp_eq_u32_e64 s[12:13], 1, v31
  0c24: s_and_saveexec_b64 s[14:15], s[12:13]
  0c28: s_cbranch_execz 98                                   ; -> L_0db4
  0c2c: v_lshrrev_b32_e32 v28, 3, v27
  0c30: v_lshrrev_b32_e32 v29, 7, v27
  0c34: s_mov_b64 s[10:11], exec
  0c38: s_mov_b64 s[34:35], exec
  0c3c: v_and_b32_e32 v28, 60, v28
  0c40: v_and_b32_e32 v29, 0x1fffffc, v29
  0c48: v_mul_lo_u32 v28, v28, v21
  0c50: v_add_nc_u32_e32 v29, v28, v29
  0c54: s_nop 0
L_0c58:
  0c58: v_readfirstlane_b32 s28, v19
  0c5c: v_cmpx_eq_u32_e32 s28, v19
  0c60: s_load_dwordx4 s[28:31], s[8:9], s28
  0c68: s_waitcnt lgkmcnt(0)
  0c6c: s_nop 0
  0c70: s_nop 0
  0c74: s_nop 0
  0c78: buffer_load_dword v28, v29, s[28:31], 0 offen
  0c80: s_andn2_wrexec_b64 s[34:35], s[34:35]
  0c84: s_cbranch_execnz -12                                 ; -> L_0c58
  0c88: s_mov_b64 exec, s[10:11]
  0c8c: v_nop
  0c90: s_mov_b64 s[28:29], exec
  0c94: s_waitcnt vmcnt(0)
  0c98: v_cmpx_gt_i32_e32 0, v28
  0c9c: s_cbranch_execz 35                                   ; -> L_0d2c
  0ca0: v_and_b32_e32 v29, 0x3ff, v28
  0ca8: v_bfe_u32 v28, v28, 10, 10
  0cb0: v_cvt_f32_u32_e32 v29, v29
  0cb4: v_cvt_f32_u32_e32 v28, v28
  0cb8: v_fma_f32 v29, 0x3b002008, v29, -1.0                 ; 0x3b002008=0.001955034f
  0cc4: v_fma_f32 v28, 0x3b002008, v28, -1.0                 ; 0x3b002008=0.001955034f
  0cd0: v_sub_f32_e64 v30, 1.0, |v29|
  0cd8: v_cmp_le_f32_e64 s[10:11], 0, v28
  0ce0: v_sub_f32_e64 v33, v30, |v28|
  0ce8: v_max_f32_e64 v30, -v33, -v33 clamp
  0cf0: v_cndmask_b32_e64 v34, v30, -v30, s[10:11]
  0cf8: v_cmp_le_f32_e64 s[10:11], 0, v29
  0d00: v_add_f32_e32 v34, v34, v28
  0d04: v_cndmask_b32_e64 v30, v30, -v30, s[10:11]
  0d0c: v_add_f32_e32 v28, v30, v29
  0d10: v_mul_legacy_f32_e32 v29, v34, v34
  0d14: v_fmac_f32_e32 v29, v28, v28
  0d18: v_fmac_f32_e32 v29, v33, v33
  0d1c: v_rsq_f32_e32 v29, v29
  0d20: v_mul_legacy_f32_e32 v28, v28, v29
  0d24: v_mul_legacy_f32_e32 v30, v34, v29
  0d28: v_mul_legacy_f32_e32 v29, v29, v33
L_0d2c:
  0d2c: s_andn2_b64 exec, s[28:29], exec
  0d30: s_cbranch_execz 31                                   ; -> L_0db0
  0d34: v_cvt_f32_ubyte0_e32 v29, v28
  0d38: v_cvt_f32_ubyte1_e32 v28, v28
  0d3c: v_fma_f32 v29, 0x3c008081, v29, -1.0                 ; 0x3c008081=0.007843138f
  0d48: v_fma_f32 v28, 0x3c008081, v28, -1.0                 ; 0x3c008081=0.007843138f
  0d54: v_sub_f32_e64 v30, 1.0, |v29|
  0d5c: v_cmp_le_f32_e64 s[10:11], 0, v28
  0d64: v_sub_f32_e64 v33, v30, |v28|
  0d6c: v_max_f32_e64 v30, -v33, -v33 clamp
  0d74: v_cndmask_b32_e64 v34, v30, -v30, s[10:11]
  0d7c: v_cmp_le_f32_e64 s[10:11], 0, v29
  0d84: v_add_f32_e32 v34, v34, v28
  0d88: v_cndmask_b32_e64 v30, v30, -v30, s[10:11]
  0d90: v_add_f32_e32 v28, v30, v29
  0d94: v_mul_legacy_f32_e32 v29, v34, v34
  0d98: v_fmac_f32_e32 v29, v28, v28
  0d9c: v_fmac_f32_e32 v29, v33, v33
  0da0: v_rsq_f32_e32 v29, v29
  0da4: v_mul_legacy_f32_e32 v28, v28, v29
  0da8: v_mul_legacy_f32_e32 v30, v34, v29
  0dac: v_mul_legacy_f32_e32 v29, v29, v33
L_0db0:
  0db0: s_mov_b64 exec, s[28:29]
L_0db4:
  0db4: s_andn2_b64 exec, s[14:15], exec
  0db8: s_cbranch_execz 49                                   ; -> L_0e80
  0dbc: v_mov_b32_e32 v29, 0
  0dc0: s_mov_b64 s[10:11], exec
  0dc4: v_mov_b32_e32 v30, v29
  0dc8: v_mov_b32_e32 v28, v29
  0dcc: v_cmpx_eq_u32_e32 7, v31
  0dd0: s_cbranch_execz 43                                   ; -> L_0e80
  0dd4: v_lshrrev_b32_e32 v28, 3, v27
  0dd8: v_lshrrev_b32_e32 v29, 7, v27
  0ddc: s_mov_b64 s[34:35], exec
  0de0: s_mov_b64 s[36:37], exec
  0de4: v_and_b32_e32 v28, 60, v28
  0de8: v_and_b32_e32 v29, 0x1fffffc, v29
  0df0: v_mul_lo_u32 v28, v28, v21
  0df8: v_add_nc_u32_e32 v28, v28, v29
  0dfc: s_nop 0
L_0e00:
  0e00: v_readfirstlane_b32 s28, v19
  0e04: v_cmpx_eq_u32_e32 s28, v19
  0e08: s_load_dwordx4 s[28:31], s[8:9], s28
  0e10: s_waitcnt lgkmcnt(0)
  0e14: s_nop 0
  0e18: s_nop 0
  0e1c: s_nop 0
  0e20: buffer_load_dword v29, v28, s[28:31], 0 offen
  0e28: s_andn2_wrexec_b64 s[36:37], s[36:37]
  0e2c: s_cbranch_execnz -12                                 ; -> L_0e00
  0e30: s_mov_b64 exec, s[34:35]
  0e34: s_waitcnt vmcnt(0)
  0e38: v_and_b32_e32 v28, 0x3ff, v29
  0e40: v_bfe_u32 v30, v29, 10, 10
  0e48: v_bfe_u32 v29, v29, 20, 10
  0e50: v_cvt_f32_u32_e32 v28, v28
  0e54: v_cvt_f32_u32_e32 v30, v30
  0e58: v_cvt_f32_u32_e32 v29, v29
  0e5c: v_fma_f32 v28, 0x3b002008, v28, -1.0                 ; 0x3b002008=0.001955034f
  0e68: v_fma_f32 v30, 0x3b002008, v30, -1.0                 ; 0x3b002008=0.001955034f
  0e74: v_fma_f32 v29, 0x3b002008, v29, -1.0                 ; 0x3b002008=0.001955034f
L_0e80:
  0e80: s_mov_b64 exec, s[14:15]
  0e84: v_mov_b32_e32 v39, 0
  0e88: v_mov_b32_e32 v38, v39
  0e8c: v_mov_b32_e32 v37, v39
  0e90: v_mov_b32_e32 v36, v39
  0e94: v_mov_b32_e32 v42, v39
  0e98: v_mov_b32_e32 v41, v39
  0e9c: v_mov_b32_e32 v40, v39
  0ea0: s_and_saveexec_b64 s[10:11], s[0:1]
  0ea4: s_cbranch_execz 31                                   ; -> L_0f24
  0ea8: s_mov_b64 s[14:15], exec
  0eac: s_mov_b64 s[34:35], exec
L_0eb0:
  0eb0: v_readfirstlane_b32 s28, v19
  0eb4: v_cmpx_eq_u32_e32 s28, v19
  0eb8: s_load_dwordx4 s[28:31], s[8:9], s28
  0ec0: s_waitcnt lgkmcnt(0)
  0ec4: s_nop 0
  0ec8: s_nop 0
  0ecc: s_nop 0
  0ed0: buffer_load_dwordx4 v[36:39], off, s[28:31], 0 offset:96
  0ed8: s_andn2_wrexec_b64 s[34:35], s[34:35]
  0edc: s_cbranch_execnz -12                                 ; -> L_0eb0
  0ee0: s_mov_b64 exec, s[14:15]
  0ee4: s_mov_b64 s[14:15], exec
  0ee8: s_mov_b64 s[34:35], exec
  0eec: s_nop 0
L_0ef0:
  0ef0: v_readfirstlane_b32 s28, v19
  0ef4: v_cmpx_eq_u32_e32 s28, v19
  0ef8: s_load_dwordx4 s[28:31], s[8:9], s28
  0f00: s_waitcnt lgkmcnt(0)
  0f04: s_nop 0
  0f08: s_nop 0
  0f0c: s_nop 0
  0f10: buffer_load_dwordx3 v[40:42], off, s[28:31], 0 offset:112
  0f18: s_andn2_wrexec_b64 s[34:35], s[34:35]
  0f1c: s_cbranch_execnz -12                                 ; -> L_0ef0
  0f20: s_mov_b64 exec, s[14:15]
L_0f24:
  0f24: s_mov_b64 exec, s[10:11]
  0f28: s_waitcnt vmcnt(1)
  0f2c: v_mov_b32_e32 v43, v37
  0f30: v_mov_b32_e32 v37, v38
  0f34: s_and_saveexec_b64 s[14:15], s[2:3]
  0f38: s_cbranch_execz 25                                   ; -> L_0fa0
  0f3c: v_lshrrev_b32_e32 v33, 3, v26
  0f40: v_lshrrev_b32_e32 v34, 7, v26
  0f44: s_mov_b64 s[10:11], exec
  0f48: s_mov_b64 s[34:35], exec
  0f4c: v_and_b32_e32 v33, 60, v33
  0f50: v_and_b32_e32 v34, 0x1fffffc, v34
  0f58: v_mul_lo_u32 v33, v33, v32
  0f60: v_add_nc_u32_e32 v36, v33, v34
  0f64: s_nop 0
L_0f68:
  0f68: v_readfirstlane_b32 s28, v19
  0f6c: v_cmpx_eq_u32_e32 s28, v19
  0f70: s_load_dwordx4 s[28:31], s[8:9], s28
  0f78: s_waitcnt lgkmcnt(0)
  0f7c: s_nop 0
  0f80: s_nop 0
  0f84: s_nop 0
  0f88: buffer_load_dwordx3 v[33:35], v36, s[28:31], 0 offen
  0f90: s_andn2_wrexec_b64 s[34:35], s[34:35]
  0f94: s_cbranch_execnz -12                                 ; -> L_0f68
  0f98: s_mov_b64 exec, s[10:11]
  0f9c: s_waitcnt vmcnt(1)
L_0fa0:
  0fa0: s_andn2_b64 exec, s[14:15], exec
  0fa4: s_cbranch_execz 57                                   ; -> L_108c
  0fa8: s_waitcnt vmcnt(0)
  0fac: v_mov_b32_e32 v35, 0
  0fb0: v_mov_b32_e32 v34, v35
  0fb4: v_mov_b32_e32 v33, v35
  0fb8: s_and_saveexec_b64 s[34:35], s[0:1]
  0fbc: s_cbranch_execz 51                                   ; -> L_108c
  0fc0: v_lshrrev_b32_e32 v33, 3, v26
  0fc4: v_lshrrev_b32_e32 v34, 7, v26
  0fc8: s_mov_b64 s[10:11], exec
  0fcc: s_mov_b64 s[36:37], exec
  0fd0: v_and_b32_e32 v33, 60, v33
  0fd4: v_and_b32_e32 v34, 0x1fffffc, v34
  0fdc: v_mul_lo_u32 v33, v33, v32
  0fe4: v_add_nc_u32_e32 v33, v33, v34
L_0fe8:
  0fe8: v_readfirstlane_b32 s28, v19
  0fec: v_cmpx_eq_u32_e32 s28, v19
  0ff0: s_load_dwordx4 s[28:31], s[8:9], s28
  0ff8: s_waitcnt lgkmcnt(0)
  0ffc: s_nop 0
  1000: s_nop 0
  1004: s_nop 0
  1008: buffer_load_dwordx2 v[34:35], v33, s[28:31], 0 offen
  1010: s_andn2_wrexec_b64 s[36:37], s[36:37]
  1014: s_cbranch_execnz -12                                 ; -> L_0fe8
  1018: s_mov_b64 exec, s[10:11]
  101c: s_waitcnt vmcnt(0)
  1020: v_lshlrev_b32_e32 v33, 8, v35
  1024: v_lshrrev_b32_e32 v38, 8, v34
  1028: v_cvt_f32_u32_sdwa v35, v35 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1030: s_mov_b64 s[28:29], exec
  1034: v_perm_b32 v33, v33, v34, 0xc060500
  1040: v_cvt_f32_u32_e32 v34, v38
  1044: v_fmac_f32_e32 v37, v35, v42
  1048: v_cvt_f32_u32_e32 v33, v33
  104c: v_fmac_f32_e32 v36, v34, v40
  1050: v_fmac_f32_e32 v43, v33, v41
  1054: v_cmpx_ne_u32_e32 0, v39
  1058: v_cmp_eq_u32_e64 s[10:11], 1, v39
  1060: v_cndmask_b32_e64 v33, v36, v43, s[10:11]
  1068: v_cndmask_b32_e64 v43, v43, v37, s[10:11]
  1070: v_cndmask_b32_e64 v36, v37, v36, s[10:11]
  1078: v_mov_b32_e32 v37, v33
  107c: s_mov_b64 exec, s[28:29]
  1080: v_mov_b32_e32 v35, v36
  1084: v_mov_b32_e32 v34, v43
  1088: v_mov_b32_e32 v33, v37
L_108c:
  108c: s_mov_b64 exec, s[14:15]
  1090: s_and_saveexec_b64 s[14:15], s[12:13]
  1094: s_cbranch_execz 97                                   ; -> L_121c
  1098: v_lshrrev_b32_e32 v36, 3, v27
  109c: v_lshrrev_b32_e32 v37, 7, v27
  10a0: s_mov_b64 s[10:11], exec
  10a4: s_mov_b64 s[34:35], exec
  10a8: v_and_b32_e32 v36, 60, v36
  10ac: v_mul_lo_u32 v32, v36, v32
  10b4: v_and_b32_e32 v36, 0x1fffffc, v37
  10bc: v_add_nc_u32_e32 v36, v32, v36
L_10c0:
  10c0: v_readfirstlane_b32 s28, v19
  10c4: v_cmpx_eq_u32_e32 s28, v19
  10c8: s_load_dwordx4 s[28:31], s[8:9], s28
  10d0: s_waitcnt lgkmcnt(0)
  10d4: s_nop 0
  10d8: s_nop 0
  10dc: s_nop 0
  10e0: buffer_load_dword v32, v36, s[28:31], 0 offen
  10e8: s_andn2_wrexec_b64 s[34:35], s[34:35]
  10ec: s_cbranch_execnz -12                                 ; -> L_10c0
  10f0: s_mov_b64 exec, s[10:11]
  10f4: v_nop
  10f8: s_mov_b64 s[28:29], exec
  10fc: s_waitcnt vmcnt(0)
  1100: v_cmpx_gt_i32_e32 0, v32
  1104: s_cbranch_execz 35                                   ; -> L_1194
  1108: v_and_b32_e32 v36, 0x3ff, v32
  1110: v_bfe_u32 v32, v32, 10, 10
  1118: v_cvt_f32_u32_e32 v36, v36
  111c: v_cvt_f32_u32_e32 v32, v32
  1120: v_fma_f32 v36, 0x3b002008, v36, -1.0                 ; 0x3b002008=0.001955034f
  112c: v_fma_f32 v32, 0x3b002008, v32, -1.0                 ; 0x3b002008=0.001955034f
  1138: v_sub_f32_e64 v37, 1.0, |v36|
  1140: v_cmp_le_f32_e64 s[10:11], 0, v32
  1148: v_sub_f32_e64 v38, v37, |v32|
  1150: v_max_f32_e64 v37, -v38, -v38 clamp
  1158: v_cndmask_b32_e64 v39, v37, -v37, s[10:11]
  1160: v_cmp_le_f32_e64 s[10:11], 0, v36
  1168: v_add_f32_e32 v32, v39, v32
  116c: v_cndmask_b32_e64 v37, v37, -v37, s[10:11]
  1174: v_add_f32_e32 v36, v37, v36
  1178: v_mul_legacy_f32_e32 v37, v32, v32
  117c: v_fmac_f32_e32 v37, v36, v36
  1180: v_fmac_f32_e32 v37, v38, v38
  1184: v_rsq_f32_e32 v39, v37
  1188: v_mul_legacy_f32_e32 v37, v36, v39
  118c: v_mul_legacy_f32_e32 v36, v32, v39
  1190: v_mul_legacy_f32_e32 v38, v39, v38
L_1194:
  1194: s_andn2_b64 exec, s[28:29], exec
  1198: s_cbranch_execz 31                                   ; -> L_1218
  119c: v_cvt_f32_ubyte0_e32 v36, v32
  11a0: v_cvt_f32_ubyte1_e32 v32, v32
  11a4: v_fma_f32 v36, 0x3c008081, v36, -1.0                 ; 0x3c008081=0.007843138f
  11b0: v_fma_f32 v32, 0x3c008081, v32, -1.0                 ; 0x3c008081=0.007843138f
  11bc: v_sub_f32_e64 v37, 1.0, |v36|
  11c4: v_cmp_le_f32_e64 s[10:11], 0, v32
  11cc: v_sub_f32_e64 v38, v37, |v32|
  11d4: v_max_f32_e64 v37, -v38, -v38 clamp
  11dc: v_cndmask_b32_e64 v39, v37, -v37, s[10:11]
  11e4: v_cmp_le_f32_e64 s[10:11], 0, v36
  11ec: v_add_f32_e32 v32, v39, v32
  11f0: v_cndmask_b32_e64 v37, v37, -v37, s[10:11]
  11f8: v_add_f32_e32 v36, v37, v36
  11fc: v_mul_legacy_f32_e32 v37, v32, v32
  1200: v_fmac_f32_e32 v37, v36, v36
  1204: v_fmac_f32_e32 v37, v38, v38
  1208: v_rsq_f32_e32 v39, v37
  120c: v_mul_legacy_f32_e32 v37, v36, v39
  1210: v_mul_legacy_f32_e32 v36, v32, v39
  1214: v_mul_legacy_f32_e32 v38, v39, v38
L_1218:
  1218: s_mov_b64 exec, s[28:29]
L_121c:
  121c: s_andn2_b64 exec, s[14:15], exec
  1220: s_cbranch_execz 49                                   ; -> L_12e8
  1224: v_mov_b32_e32 v38, 0
  1228: s_mov_b64 s[10:11], exec
  122c: v_mov_b32_e32 v36, v38
  1230: v_mov_b32_e32 v37, v38
  1234: v_cmpx_eq_u32_e32 7, v31
  1238: s_cbranch_execz 43                                   ; -> L_12e8
  123c: v_lshrrev_b32_e32 v36, 3, v27
  1240: v_lshrrev_b32_e32 v37, 7, v27
  1244: s_mov_b64 s[34:35], exec
  1248: s_mov_b64 s[36:37], exec
  124c: v_and_b32_e32 v36, 60, v36
  1250: v_mul_lo_u32 v32, v36, v32
  1258: v_and_b32_e32 v36, 0x1fffffc, v37
  1260: v_add_nc_u32_e32 v32, v32, v36
  1264: s_nop 0
L_1268:
  1268: v_readfirstlane_b32 s28, v19
  126c: v_cmpx_eq_u32_e32 s28, v19
  1270: s_load_dwordx4 s[28:31], s[8:9], s28
  1278: s_waitcnt lgkmcnt(0)
  127c: s_nop 0
  1280: s_nop 0
  1284: s_nop 0
  1288: buffer_load_dword v36, v32, s[28:31], 0 offen
  1290: s_andn2_wrexec_b64 s[36:37], s[36:37]
  1294: s_cbranch_execnz -12                                 ; -> L_1268
  1298: s_mov_b64 exec, s[34:35]
  129c: s_waitcnt vmcnt(0)
  12a0: v_and_b32_e32 v32, 0x3ff, v36
  12a8: v_bfe_u32 v37, v36, 10, 10
  12b0: v_bfe_u32 v36, v36, 20, 10
  12b8: v_cvt_f32_u32_e32 v32, v32
  12bc: v_cvt_f32_u32_e32 v38, v37
  12c0: v_cvt_f32_u32_e32 v39, v36
  12c4: v_fma_f32 v37, 0x3b002008, v32, -1.0                 ; 0x3b002008=0.001955034f
  12d0: v_fma_f32 v36, 0x3b002008, v38, -1.0                 ; 0x3b002008=0.001955034f
  12dc: v_fma_f32 v38, 0x3b002008, v39, -1.0                 ; 0x3b002008=0.001955034f
L_12e8:
  12e8: s_mov_b64 exec, s[14:15]
  12ec: v_mov_b32_e32 v45, 0
  12f0: v_mov_b32_e32 v44, v45
  12f4: v_mov_b32_e32 v43, v45
  12f8: s_waitcnt vmcnt(0)
  12fc: v_mov_b32_e32 v42, v45
  1300: v_mov_b32_e32 v48, v45
  1304: v_mov_b32_e32 v47, v45
  1308: v_mov_b32_e32 v46, v45
  130c: s_and_saveexec_b64 s[10:11], s[0:1]
  1310: s_cbranch_execz 32                                   ; -> L_1394
  1314: s_mov_b64 s[14:15], exec
  1318: s_mov_b64 s[34:35], exec
  131c: s_nop 0
L_1320:
  1320: v_readfirstlane_b32 s28, v19
  1324: v_cmpx_eq_u32_e32 s28, v19
  1328: s_load_dwordx4 s[28:31], s[8:9], s28
  1330: s_waitcnt lgkmcnt(0)
  1334: s_nop 0
  1338: s_nop 0
  133c: s_nop 0
  1340: buffer_load_dwordx4 v[42:45], off, s[28:31], 0 offset:96
  1348: s_andn2_wrexec_b64 s[34:35], s[34:35]
  134c: s_cbranch_execnz -12                                 ; -> L_1320
  1350: s_mov_b64 exec, s[14:15]
  1354: s_mov_b64 s[14:15], exec
  1358: s_mov_b64 s[34:35], exec
  135c: s_nop 0
L_1360:
  1360: v_readfirstlane_b32 s28, v19
  1364: v_cmpx_eq_u32_e32 s28, v19
  1368: s_load_dwordx4 s[28:31], s[8:9], s28
  1370: s_waitcnt lgkmcnt(0)
  1374: s_nop 0
  1378: s_nop 0
  137c: s_nop 0
  1380: buffer_load_dwordx3 v[46:48], off, s[28:31], 0 offset:112
  1388: s_andn2_wrexec_b64 s[34:35], s[34:35]
  138c: s_cbranch_execnz -12                                 ; -> L_1360
  1390: s_mov_b64 exec, s[14:15]
L_1394:
  1394: s_mov_b64 exec, s[10:11]
  1398: s_waitcnt vmcnt(1)
  139c: v_mov_b32_e32 v32, v44
  13a0: s_and_saveexec_b64 s[10:11], s[2:3]
  13a4: s_cbranch_execz 24                                   ; -> L_1408
  13a8: v_lshrrev_b32_e32 v32, 3, v26
  13ac: v_lshrrev_b32_e32 v26, 7, v26
  13b0: s_mov_b64 s[2:3], exec
  13b4: s_mov_b64 s[14:15], exec
  13b8: v_and_b32_e32 v32, 60, v32
  13bc: v_and_b32_e32 v26, 0x1fffffc, v26
  13c4: v_mul_lo_u32 v32, v32, v22
  13cc: v_add_nc_u32_e32 v26, v32, v26
L_13d0:
  13d0: v_readfirstlane_b32 s28, v19
  13d4: v_cmpx_eq_u32_e32 s28, v19
  13d8: s_load_dwordx4 s[28:31], s[8:9], s28
  13e0: s_waitcnt lgkmcnt(0)
  13e4: s_nop 0
  13e8: s_nop 0
  13ec: s_nop 0
  13f0: buffer_load_dwordx3 v[39:41], v26, s[28:31], 0 offen
  13f8: s_andn2_wrexec_b64 s[14:15], s[14:15]
  13fc: s_cbranch_execnz -12                                 ; -> L_13d0
  1400: s_mov_b64 exec, s[2:3]
  1404: s_waitcnt vmcnt(1)
L_1408:
  1408: s_andn2_b64 exec, s[10:11], exec
  140c: s_cbranch_execz 57                                   ; -> L_14f4
  1410: s_waitcnt vmcnt(0)
  1414: v_mov_b32_e32 v41, 0
  1418: v_mov_b32_e32 v40, v41
  141c: v_mov_b32_e32 v39, v41
  1420: s_and_saveexec_b64 s[14:15], s[0:1]
  1424: s_cbranch_execz 51                                   ; -> L_14f4
  1428: v_lshrrev_b32_e32 v39, 3, v26
  142c: v_lshrrev_b32_e32 v26, 7, v26
  1430: s_mov_b64 s[28:29], exec
  1434: s_mov_b64 s[30:31], exec
  1438: v_and_b32_e32 v39, 60, v39
  143c: v_and_b32_e32 v26, 0x1fffffc, v26
  1444: v_mul_lo_u32 v39, v39, v22
  144c: v_add_nc_u32_e32 v26, v39, v26
L_1450:
  1450: v_readfirstlane_b32 s0, v19
  1454: v_cmpx_eq_u32_e32 s0, v19
  1458: s_load_dwordx4 s[0:3], s[8:9], s0
  1460: s_waitcnt lgkmcnt(0)
  1464: s_nop 0
  1468: s_nop 0
  146c: s_nop 0
  1470: buffer_load_dwordx2 v[39:40], v26, s[0:3], 0 offen
  1478: s_andn2_wrexec_b64 s[30:31], s[30:31]
  147c: s_cbranch_execnz -12                                 ; -> L_1450
  1480: s_mov_b64 exec, s[28:29]
  1484: s_waitcnt vmcnt(0)
  1488: v_lshlrev_b32_e32 v26, 8, v40
  148c: v_lshrrev_b32_e32 v41, 8, v39
  1490: v_cvt_f32_u32_sdwa v40, v40 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1498: s_mov_b64 s[2:3], exec
  149c: v_perm_b32 v26, v26, v39, 0xc060500
  14a8: v_cvt_f32_u32_e32 v39, v41
  14ac: v_fmac_f32_e32 v32, v40, v48
  14b0: v_cvt_f32_u32_e32 v26, v26
  14b4: v_fmac_f32_e32 v42, v39, v46
  14b8: v_fmac_f32_e32 v43, v26, v47
  14bc: v_cmpx_ne_u32_e32 0, v45
  14c0: v_cmp_eq_u32_e64 s[0:1], 1, v45
  14c8: v_cndmask_b32_e64 v26, v42, v43, s[0:1]
  14d0: v_cndmask_b32_e64 v43, v43, v32, s[0:1]
  14d8: v_cndmask_b32_e64 v42, v32, v42, s[0:1]
  14e0: v_mov_b32_e32 v32, v26
  14e4: s_mov_b64 exec, s[2:3]
  14e8: v_mov_b32_e32 v41, v42
  14ec: v_mov_b32_e32 v40, v43
  14f0: v_mov_b32_e32 v39, v32
L_14f4:
  14f4: s_mov_b64 exec, s[10:11]
  14f8: s_and_saveexec_b64 s[10:11], s[12:13]
  14fc: s_cbranch_execz 97                                   ; -> L_1684
  1500: v_lshrrev_b32_e32 v26, 3, v27
  1504: v_lshrrev_b32_e32 v27, 7, v27
  1508: s_mov_b64 s[12:13], exec
  150c: s_mov_b64 s[14:15], exec
  1510: v_and_b32_e32 v26, 60, v26
  1514: v_mul_lo_u32 v22, v26, v22
  151c: v_and_b32_e32 v26, 0x1fffffc, v27
  1524: v_add_nc_u32_e32 v26, v22, v26
L_1528:
  1528: v_readfirstlane_b32 s0, v19
  152c: v_cmpx_eq_u32_e32 s0, v19
  1530: s_load_dwordx4 s[0:3], s[8:9], s0
  1538: s_waitcnt lgkmcnt(0)
  153c: s_nop 0
  1540: s_nop 0
  1544: s_nop 0
  1548: buffer_load_dword v22, v26, s[0:3], 0 offen
  1550: s_andn2_wrexec_b64 s[14:15], s[14:15]
  1554: s_cbranch_execnz -12                                 ; -> L_1528
  1558: s_mov_b64 exec, s[12:13]
  155c: v_nop
  1560: s_mov_b64 s[2:3], exec
  1564: s_waitcnt vmcnt(0)
  1568: v_cmpx_gt_i32_e32 0, v22
  156c: s_cbranch_execz 35                                   ; -> L_15fc
  1570: v_and_b32_e32 v26, 0x3ff, v22
  1578: v_bfe_u32 v22, v22, 10, 10
  1580: v_cvt_f32_u32_e32 v26, v26
  1584: v_cvt_f32_u32_e32 v22, v22
  1588: v_fma_f32 v26, 0x3b002008, v26, -1.0                 ; 0x3b002008=0.001955034f
  1594: v_fma_f32 v22, 0x3b002008, v22, -1.0                 ; 0x3b002008=0.001955034f
  15a0: v_sub_f32_e64 v27, 1.0, |v26|
  15a8: v_cmp_le_f32_e64 s[0:1], 0, v22
  15b0: v_sub_f32_e64 v27, v27, |v22|
  15b8: v_max_f32_e64 v31, -v27, -v27 clamp
  15c0: v_cndmask_b32_e64 v32, v31, -v31, s[0:1]
  15c8: v_cmp_le_f32_e64 s[0:1], 0, v26
  15d0: v_add_f32_e32 v22, v32, v22
  15d4: v_cndmask_b32_e64 v31, v31, -v31, s[0:1]
  15dc: v_add_f32_e32 v26, v31, v26
  15e0: v_mul_legacy_f32_e32 v31, v22, v22
  15e4: v_fmac_f32_e32 v31, v26, v26
  15e8: v_fmac_f32_e32 v31, v27, v27
  15ec: v_rsq_f32_e32 v31, v31
  15f0: v_mul_legacy_f32_e32 v32, v26, v31
  15f4: v_mul_legacy_f32_e32 v42, v22, v31
  15f8: v_mul_legacy_f32_e32 v43, v31, v27
L_15fc:
  15fc: s_andn2_b64 exec, s[2:3], exec
  1600: s_cbranch_execz 31                                   ; -> L_1680
  1604: v_cvt_f32_ubyte0_e32 v26, v22
  1608: v_cvt_f32_ubyte1_e32 v22, v22
  160c: v_fma_f32 v26, 0x3c008081, v26, -1.0                 ; 0x3c008081=0.007843138f
  1618: v_fma_f32 v22, 0x3c008081, v22, -1.0                 ; 0x3c008081=0.007843138f
  1624: v_sub_f32_e64 v27, 1.0, |v26|
  162c: v_cmp_le_f32_e64 s[0:1], 0, v22
  1634: v_sub_f32_e64 v27, v27, |v22|
  163c: v_max_f32_e64 v31, -v27, -v27 clamp
  1644: v_cndmask_b32_e64 v32, v31, -v31, s[0:1]
  164c: v_cmp_le_f32_e64 s[0:1], 0, v26
  1654: v_add_f32_e32 v22, v32, v22
  1658: v_cndmask_b32_e64 v31, v31, -v31, s[0:1]
  1660: v_add_f32_e32 v26, v31, v26
  1664: v_mul_legacy_f32_e32 v31, v22, v22
  1668: v_fmac_f32_e32 v31, v26, v26
  166c: v_fmac_f32_e32 v31, v27, v27
  1670: v_rsq_f32_e32 v31, v31
  1674: v_mul_legacy_f32_e32 v32, v26, v31
  1678: v_mul_legacy_f32_e32 v42, v22, v31
  167c: v_mul_legacy_f32_e32 v43, v31, v27
L_1680:
  1680: s_mov_b64 exec, s[2:3]
L_1684:
  1684: s_andn2_b64 exec, s[10:11], exec
  1688: s_cbranch_execz 49                                   ; -> L_1750
  168c: v_mov_b32_e32 v43, 0
  1690: s_mov_b64 s[12:13], exec
  1694: v_mov_b32_e32 v42, v43
  1698: v_mov_b32_e32 v32, v43
  169c: v_cmpx_eq_u32_e32 7, v31
  16a0: s_cbranch_execz 43                                   ; -> L_1750
  16a4: v_lshrrev_b32_e32 v26, 3, v27
  16a8: v_lshrrev_b32_e32 v27, 7, v27
  16ac: s_mov_b64 s[14:15], exec
  16b0: s_mov_b64 s[28:29], exec
  16b4: v_and_b32_e32 v26, 60, v26
  16b8: v_mul_lo_u32 v22, v26, v22
  16c0: v_and_b32_e32 v26, 0x1fffffc, v27
  16c8: v_add_nc_u32_e32 v22, v22, v26
  16cc: s_nop 0
L_16d0:
  16d0: v_readfirstlane_b32 s0, v19
  16d4: v_cmpx_eq_u32_e32 s0, v19
  16d8: s_load_dwordx4 s[0:3], s[8:9], s0
  16e0: s_waitcnt lgkmcnt(0)
  16e4: s_nop 0
  16e8: s_nop 0
  16ec: s_nop 0
  16f0: buffer_load_dword v26, v22, s[0:3], 0 offen
  16f8: s_andn2_wrexec_b64 s[28:29], s[28:29]
  16fc: s_cbranch_execnz -12                                 ; -> L_16d0
  1700: s_mov_b64 exec, s[14:15]
  1704: s_waitcnt vmcnt(0)
  1708: v_and_b32_e32 v22, 0x3ff, v26
  1710: v_bfe_u32 v27, v26, 10, 10
  1718: v_bfe_u32 v26, v26, 20, 10
  1720: v_cvt_f32_u32_e32 v22, v22
  1724: v_cvt_f32_u32_e32 v27, v27
  1728: v_cvt_f32_u32_e32 v26, v26
  172c: v_fma_f32 v32, 0x3b002008, v22, -1.0                 ; 0x3b002008=0.001955034f
  1738: v_fma_f32 v42, 0x3b002008, v27, -1.0                 ; 0x3b002008=0.001955034f
  1744: v_fma_f32 v43, 0x3b002008, v26, -1.0                 ; 0x3b002008=0.001955034f
L_1750:
  1750: s_mov_b64 exec, s[10:11]
  1754: v_mul_legacy_f32_e32 v22, v23, v18
  1758: v_mul_legacy_f32_e32 v23, v24, v18
  175c: v_mul_legacy_f32_e32 v24, v25, v18
  1760: v_mul_legacy_f32_e32 v25, v28, v18
  1764: v_mul_legacy_f32_e32 v26, v30, v18
  1768: v_mul_legacy_f32_e32 v18, v29, v18
  176c: v_fmac_f32_e32 v22, v33, v16
  1770: v_fmac_f32_e32 v23, v34, v16
  1774: v_fmac_f32_e32 v24, v35, v16
  1778: v_fmac_f32_e32 v25, v37, v16
  177c: v_fmac_f32_e32 v26, v36, v16
  1780: v_fmac_f32_e32 v18, v38, v16
  1784: s_waitcnt vmcnt(0)
  1788: v_fmac_f32_e32 v22, v39, v17
  178c: v_fmac_f32_e32 v23, v40, v17
  1790: v_fmac_f32_e32 v24, v41, v17
  1794: v_fmac_f32_e32 v25, v32, v17
  1798: v_fmac_f32_e32 v26, v42, v17
  179c: v_fmac_f32_e32 v18, v43, v17
  17a0: s_mov_b64 s[10:11], exec
  17a4: s_mov_b64 s[12:13], exec
L_17a8:
  17a8: v_readfirstlane_b32 s0, v19
  17ac: v_cmpx_eq_u32_e32 s0, v19
  17b0: s_load_dwordx4 s[0:3], s[8:9], s0
  17b8: s_waitcnt lgkmcnt(0)
  17bc: s_nop 0
  17c0: s_nop 0
  17c4: s_nop 0
  17c8: buffer_load_dword v17, off, s[0:3], 0 offset:32
  17d0: s_andn2_wrexec_b64 s[12:13], s[12:13]
  17d4: s_cbranch_execnz -12                                 ; -> L_17a8
  17d8: s_mov_b64 exec, s[10:11]
  17dc: s_waitcnt vmcnt(0)
  17e0: v_and_b32_e32 v28, 31, v17
  17e4: v_cmp_ne_u32_e64 s[0:1], 0, v28
  17ec: v_cndmask_b32_e64 v16, 0, 1, s[0:1]
  17f4: s_and_saveexec_b64 s[10:11], s[0:1]
  17f8: s_cbranch_execz 91                                   ; -> L_1968
  17fc: s_mov_b64 s[12:13], exec
  1800: v_cmpx_eq_u32_e32 5, v28
  1804: s_cbranch_execz 26                                   ; -> L_1870
  1808: v_lshrrev_b32_e32 v20, 3, v17
  180c: v_lshrrev_b32_e32 v27, 7, v17
  1810: s_mov_b64 s[14:15], exec
  1814: s_mov_b64 s[28:29], exec
  1818: v_and_b32_e32 v20, 60, v20
  181c: v_and_b32_e32 v27, 0x1fffffc, v27
  1824: v_mul_lo_u32 v20, v20, v21
  182c: v_add_nc_u32_e32 v20, v20, v27
L_1830:
  1830: v_readfirstlane_b32 s0, v19
  1834: v_cmpx_eq_u32_e32 s0, v19
  1838: s_load_dwordx4 s[0:3], s[8:9], s0
  1840: s_waitcnt lgkmcnt(0)
  1844: s_nop 0
  1848: s_nop 0
  184c: s_nop 0
  1850: buffer_load_dword v27, v20, s[0:3], 0 offen
  1858: s_andn2_wrexec_b64 s[28:29], s[28:29]
  185c: s_cbranch_execnz -12                                 ; -> L_1830
  1860: s_mov_b64 exec, s[14:15]
  1864: s_waitcnt vmcnt(0)
  1868: v_and_b32_e32 v27, 0xff, v27
L_1870:
  1870: s_andn2_b64 exec, s[12:13], exec
  1874: s_cbranch_execz 59                                   ; -> L_1964
  1878: s_mov_b64 s[14:15], exec
  187c: v_cmpx_eq_u32_e32 10, v28
  1880: s_cbranch_execz 27                                   ; -> L_18f0
  1884: v_lshrrev_b32_e32 v20, 3, v17
  1888: v_lshrrev_b32_e32 v27, 7, v17
  188c: s_mov_b64 s[28:29], exec
  1890: s_mov_b64 s[30:31], exec
  1894: v_and_b32_e32 v20, 60, v20
  1898: v_and_b32_e32 v27, 0x1fffffc, v27
  18a0: v_mul_lo_u32 v20, v20, v21
  18a8: v_add_nc_u32_e32 v20, v20, v27
  18ac: s_nop 0
L_18b0:
  18b0: v_readfirstlane_b32 s0, v19
  18b4: v_cmpx_eq_u32_e32 s0, v19
  18b8: s_load_dwordx4 s[0:3], s[8:9], s0
  18c0: s_waitcnt lgkmcnt(0)
  18c4: s_nop 0
  18c8: s_nop 0
  18cc: s_nop 0
  18d0: buffer_load_dword v27, v20, s[0:3], 0 offen
  18d8: s_andn2_wrexec_b64 s[30:31], s[30:31]
  18dc: s_cbranch_execnz -12                                 ; -> L_18b0
  18e0: s_mov_b64 exec, s[28:29]
  18e4: s_waitcnt vmcnt(0)
  18e8: v_and_b32_e32 v27, 0xffff, v27
L_18f0:
  18f0: s_andn2_b64 exec, s[14:15], exec
  18f4: s_cbranch_execz 27                                   ; -> L_1964
  18f8: v_mov_b32_e32 v27, 0
  18fc: s_mov_b64 s[28:29], exec
  1900: v_cmpx_eq_u32_e32 12, v28
  1904: s_cbranch_execz 23                                   ; -> L_1964
  1908: v_lshrrev_b32_e32 v20, 3, v17
  190c: v_lshrrev_b32_e32 v17, 7, v17
  1910: s_mov_b64 s[30:31], exec
  1914: s_mov_b64 s[34:35], exec
  1918: v_and_b32_e32 v20, 60, v20
  191c: v_and_b32_e32 v17, 0x1fffffc, v17
  1924: v_mul_lo_u32 v20, v20, v21
  192c: v_add_nc_u32_e32 v17, v20, v17
L_1930:
  1930: v_readfirstlane_b32 s0, v19
  1934: v_cmpx_eq_u32_e32 s0, v19
  1938: s_load_dwordx4 s[0:3], s[8:9], s0
  1940: s_waitcnt lgkmcnt(0)
  1944: s_nop 0
  1948: s_nop 0
  194c: s_nop 0
  1950: buffer_load_dword v27, v17, s[0:3], 0 offen
  1958: s_andn2_wrexec_b64 s[34:35], s[34:35]
  195c: s_cbranch_execnz -12                                 ; -> L_1930
  1960: s_mov_b64 exec, s[30:31]
L_1964:
  1964: s_mov_b64 exec, s[12:13]
L_1968:
  1968: s_andn2_b64 exec, s[10:11], exec
  196c: s_cbranch_execz 69                                   ; -> L_1a84
  1970: s_waitcnt vmcnt(0)
  1974: v_mov_b32_e32 v27, 0
  1978: s_and_saveexec_b64 s[12:13], vcc
  197c: s_cbranch_execz 65                                   ; -> L_1a84
  1980: v_readfirstlane_b32 s0, v20
  1984: s_mov_b64 s[14:15], exec
  1988: s_load_dwordx4 s[0:3], s[8:9], s0
  1990: s_waitcnt lgkmcnt(0)
  1994: s_nop 0
  1998: s_nop 0
  199c: buffer_load_dword v28, off, s[0:3], 0
  19a4: s_waitcnt vmcnt(0)
  19a8: v_lshrrev_b32_e32 v20, 30, v28
  19ac: v_bfe_i32 v30, v28, 30, 1
  19b4: v_lshrrev_b32_e32 v27, 17, v28
  19b8: v_and_b32_e32 v31, 0x60000000, v28                   ; 0x60000000=f16(0,512)
  19c0: v_and_b32_e32 v29, 1, v20
  19c4: v_bfe_u32 v20, v28, 17, 12
  19cc: v_cmp_eq_u32_e32 vcc, 1, v29
  19d0: v_and_b32_e32 v28, v30, v20
  19d4: v_cndmask_b32_e64 v29, 0, -1, vcc
  19dc: v_cmpx_eq_u32_e32 2.0, v31
  19e0: s_cbranch_execz 33                                   ; -> L_1a68
  19e4: v_lshrrev_b32_e32 v17, 7, v17
  19e8: s_mov_b64 s[28:29], exec
  19ec: s_mov_b64 s[30:31], exec
  19f0: v_and_b32_e32 v17, 0x1fffffc, v17
  19f8: v_lshl_add_u32 v17, v21, v27, v17
  1a00: v_and_b32_e32 v21, -4, v17
  1a04: s_nop 0
L_1a08:
  1a08: v_readfirstlane_b32 s0, v19
  1a0c: v_cmpx_eq_u32_e32 s0, v19
  1a10: s_load_dwordx4 s[0:3], s[8:9], s0
  1a18: s_waitcnt lgkmcnt(0)
  1a1c: s_nop 0
  1a20: s_nop 0
  1a24: s_nop 0
  1a28: buffer_load_dword v27, v21, s[0:3], 0 offen
  1a30: s_andn2_wrexec_b64 s[30:31], s[30:31]
  1a34: s_cbranch_execnz -12                                 ; -> L_1a08
  1a38: s_mov_b64 exec, s[28:29]
  1a3c: v_lshlrev_b32_e32 v17, 3, v17
  1a40: v_mov_b32_e32 v19, 0xffff
  1a48: v_cmp_ne_u32_e32 vcc, 0, v20
  1a4c: v_mov_b32_e32 v29, -1
  1a50: v_and_b32_e32 v17, 24, v17
  1a54: v_cndmask_b32_e32 v19, 0xff, v19, vcc
  1a5c: s_waitcnt vmcnt(0)
  1a60: v_lshrrev_b32_e32 v17, v17, v27
  1a64: v_and_b32_e32 v28, v17, v19
L_1a68:
  1a68: s_mov_b64 exec, s[14:15]
  1a6c: v_cmp_eq_u32_e64 s[0:1], -1, v29
  1a74: v_cndmask_b32_e64 v16, v16, 1, s[0:1]
  1a7c: v_cndmask_b32_e64 v27, 0, v28, s[0:1]
L_1a84:
  1a84: s_mov_b64 exec, s[10:11]
  1a88: buffer_load_dword v15, v15, s[24:27], 0 idxen offset:8
  1a90: v_mul_legacy_f32_e32 v19, v26, v26
  1a94: s_load_dwordx4 s[24:27], s[4:5], 0x260
  1a9c: s_load_dwordx4 s[0:3], s[4:5], 0x200
  1aa4: s_load_dwordx4 s[36:39], s[4:5], 0x4c0
  1aac: v_mov_b32_e32 v20, 0
  1ab0: v_fmac_f32_e32 v19, v25, v25
  1ab4: v_mov_b32_e32 v28, 0
  1ab8: s_mov_b64 s[10:11], exec
  1abc: v_mov_b32_e32 v21, v20
  1ac0: v_fmac_f32_e32 v19, v18, v18
  1ac4: v_rsq_f32_e32 v19, v19
  1ac8: v_mul_legacy_f32_e32 v31, v19, v25
  1acc: v_mul_legacy_f32_e32 v26, v19, v26
  1ad0: v_mul_legacy_f32_e32 v25, v19, v18
  1ad4: s_waitcnt vmcnt(0)
  1ad8: v_and_b32_e32 v17, s7, v15
  1adc: s_ff1_i32_b32 s7, s7
  1ae0: s_and_b32 s7, s7, 31
  1ae4: v_lshrrev_b32_e32 v17, s7, v17
  1ae8: v_and_b32_e32 v18, 1, v17
  1aec: v_cmpx_eq_u32_e32 1, v18
  1af0: s_cbranch_execz 39                                   ; -> L_1b90
  1af4: s_mul_i32 s7, s80, 12
  1af8: v_mov_b32_e32 v28, 0
  1afc: s_waitcnt lgkmcnt(0)
  1b00: s_buffer_load_dword s7, s[0:3], s7
  1b08: s_waitcnt lgkmcnt(0)
  1b0c: s_mul_i32 s7, s7, 60
  1b10: s_add_i32 s7, s7, 20
  1b14: s_buffer_load_dword s7, s[24:27], s7
  1b1c: s_waitcnt lgkmcnt(0)
  1b20: s_cmp_eq_u32 s7, -1
  1b24: s_cbranch_scc1 24                                    ; -> L_1b88
  1b28: v_lshlrev_b32_e32 v17, 1, v17
  1b2c: v_mov_b32_e32 v20, 0
  1b30: v_mov_b32_e32 v28, 0
  1b34: s_mov_b64 s[12:13], exec
  1b38: v_and_b32_e32 v17, -4, v17
  1b3c: v_mov_b32_e32 v21, v20
  1b40: v_add_nc_u32_e32 v17, s7, v17
  1b44: buffer_load_dword v17, v17, s[36:39], 0 offen
  1b4c: s_waitcnt vmcnt(0)
  1b50: v_cmpx_ne_u32_e32 -1, v17
  1b54: s_cbranch_execz 10                                   ; -> L_1b80
  1b58: v_lshl_add_u32 v17, v12, 3, v17
  1b60: s_nop 0
  1b64: s_nop 0
  1b68: buffer_load_dwordx2 v[20:21], v17, s[36:39], 0 offen
  1b70: s_waitcnt vmcnt(0)
  1b74: v_cmp_ne_u32_e32 vcc, -1, v21
  1b78: v_cndmask_b32_e64 v28, 0, -1, vcc
L_1b80:
  1b80: s_mov_b64 exec, s[12:13]
  1b84: s_branch 2                                           ; -> L_1b90
L_1b88:
  1b88: v_mov_b32_e32 v20, 0
  1b8c: v_mov_b32_e32 v21, v20
L_1b90:
  1b90: s_mov_b64 exec, s[10:11]
  1b94: v_mov_b32_e32 v19, v24
  1b98: v_mov_b32_e32 v18, v23
  1b9c: v_mov_b32_e32 v17, v22
  1ba0: s_mov_b64 s[10:11], exec
  1ba4: v_cmpx_eq_u32_e32 -1, v28
  1ba8: s_cbranch_execz 24                                   ; -> L_1c0c
  1bac: s_waitcnt lgkmcnt(0)
  1bb0: s_nop 0
  1bb4: s_nop 0
  1bb8: buffer_load_dwordx4 v[32:35], v21, s[36:39], 0 offen
  1bc0: buffer_load_dwordx4 v[36:39], v21, s[36:39], 0 offen offset:16
  1bc8: buffer_load_dwordx4 v[40:43], v21, s[36:39], 0 offen offset:32
  1bd0: s_waitcnt vmcnt(2)
  1bd4: v_mul_legacy_f32_e32 v17, v32, v22
  1bd8: s_waitcnt vmcnt(1)
  1bdc: v_mul_legacy_f32_e32 v18, v36, v22
  1be0: s_waitcnt vmcnt(0)
  1be4: v_mul_legacy_f32_e32 v21, v40, v22
  1be8: v_fmac_f32_e32 v17, v33, v23
  1bec: v_fmac_f32_e32 v18, v37, v23
  1bf0: v_fmac_f32_e32 v21, v41, v23
  1bf4: v_fmac_f32_e32 v17, v34, v24
  1bf8: v_fmac_f32_e32 v18, v38, v24
  1bfc: v_fmac_f32_e32 v21, v42, v24
  1c00: v_add_f32_e32 v17, v17, v35
  1c04: v_add_f32_e32 v18, v18, v39
  1c08: v_add_f32_e32 v19, v21, v43
L_1c0c:
  1c0c: s_mov_b64 exec, s[10:11]
  1c10: v_mov_b32_e32 v21, s80
  1c14: s_waitcnt lgkmcnt(0)
  1c18: buffer_load_dword v21, v21, s[0:3], 0 idxen
  1c20: s_waitcnt vmcnt(0)
  1c24: v_readfirstlane_b32 s7, v21
  1c28: v_mov_b32_e32 v21, s7
  1c2c: s_mul_i32 s54, s7, 60
  1c30: buffer_load_dword v21, v21, s[24:27], 0 idxen offset:52
  1c38: s_waitcnt vmcnt(0)
  1c3c: v_readfirstlane_b32 s12, v21
  1c40: s_and_b32 s10, s12, 2
  1c44: s_cmp_eq_u32 s10, 0
  1c48: s_cselect_b64 s[10:11], exec, 0
  1c4c: s_and_b64 vcc, exec, s[10:11]
  1c50: s_cbranch_vccnz 43                                   ; -> L_1d00
  1c54: s_add_i32 s7, s54, 16
  1c58: s_mul_i32 s13, s80, 12
  1c5c: s_buffer_load_dword s7, s[24:27], s7
  1c64: s_add_i32 s13, s13, 4
  1c68: s_buffer_load_dword s13, s[0:3], s13
  1c70: s_waitcnt lgkmcnt(0)
  1c74: s_lshl_b32 s0, s7, 5
  1c78: s_load_dwordx4 s[0:3], s[8:9], s0
  1c80: s_max_i32 s7, s13, 0
  1c84: v_add_nc_u32_e32 v21, s7, v12
  1c88: s_waitcnt lgkmcnt(0)
  1c8c: buffer_load_dwordx4 v[32:35], v21, s[0:3], 0 idxen
  1c94: buffer_load_dwordx4 v[36:39], v21, s[0:3], 0 idxen offset:16
  1c9c: buffer_load_dwordx4 v[40:43], v21, s[0:3], 0 idxen offset:32
  1ca4: v_nop
  1ca8: s_add_i32 s0, s54, 40
  1cac: s_buffer_load_dwordx4 s[0:3], s[24:27], s0
  1cb4: s_waitcnt vmcnt(2)
  1cb8: v_mul_legacy_f32_e32 v21, v32, v17
  1cbc: v_mul_legacy_f32_e32 v29, v33, v17
  1cc0: v_mul_legacy_f32_e32 v17, v34, v17
  1cc4: s_waitcnt vmcnt(1)
  1cc8: v_fmac_f32_e32 v21, v18, v36
  1ccc: v_fmac_f32_e32 v29, v18, v37
  1cd0: v_fmac_f32_e32 v17, v18, v38
  1cd4: s_waitcnt vmcnt(0)
  1cd8: v_fmac_f32_e32 v21, v19, v40
  1cdc: v_fmac_f32_e32 v29, v19, v41
  1ce0: v_fmac_f32_e32 v17, v19, v42
  1ce4: v_add_f32_e32 v18, v21, v35
  1ce8: v_add_f32_e32 v19, v29, v39
  1cec: v_add_f32_e32 v21, v17, v43
  1cf0: s_waitcnt lgkmcnt(0)
  1cf4: v_subrev_f32_e32 v17, s0, v18
  1cf8: v_subrev_f32_e32 v18, s1, v19
  1cfc: v_subrev_f32_e32 v19, s2, v21
L_1d00:
  1d00: s_add_i32 s0, s54, 12
  1d04: v_cmp_eq_u32_e32 vcc, 0, v16
  1d08: s_buffer_load_dword s7, s[24:27], s0
  1d10: s_and_b32 s0, s12, 1
  1d14: s_cmp_eq_u32 s0, 0
  1d18: s_cselect_b64 s[0:1], exec, 0
  1d1c: s_or_b64 s[0:1], vcc, s[0:1]
  1d20: s_xor_b64 s[0:1], s[0:1], -1
  1d24: s_waitcnt lgkmcnt(0)
  1d28: v_lshl_add_u32 v21, v12, 2, s7
  1d30: buffer_load_dword v21, v21, s[36:39], 0 offen
  1d38: s_and_saveexec_b64 s[12:13], s[0:1]
  1d3c: s_cbranch_execz 47                                   ; -> L_1dfc
  1d40: s_add_i32 s0, s54, 8
  1d44: s_waitcnt vmcnt(0)
  1d48: v_mov_b32_e32 v21, -1
  1d4c: s_buffer_load_dword s0, s[24:27], s0
  1d54: s_waitcnt lgkmcnt(0)
  1d58: s_cmp_lt_i32 s0, 0
  1d5c: s_cbranch_scc1 39                                    ; -> L_1dfc
  1d60: s_add_i32 s1, s54, 56
  1d64: s_mov_b64 s[14:15], exec
  1d68: s_buffer_load_dword s1, s[24:27], s1
  1d70: s_mov_b64 s[28:29], exec
  1d74: s_waitcnt lgkmcnt(0)
  1d78: s_add_i32 s1, s1, -1
  1d7c: v_min_u32_e32 v16, s1, v12
  1d80: v_cmp_gt_u32_e32 vcc, s1, v12
  1d84: v_cndmask_b32_e32 v21, s1, v16, vcc
  1d88: v_lshl_add_u32 v16, v16, 3, s0
  1d90: buffer_load_dwordx2 v[29:30], v16, s[36:39], 0 offen
  1d98: v_lshl_add_u32 v16, v21, 2, s7
  1da0: v_and_b32_e32 v21, 0xfff, v27
  1da8: buffer_load_dword v16, v16, s[36:39], 0 offen
  1db0: s_waitcnt vmcnt(1)
  1db4: v_min_u32_e32 v27, v21, v30
  1db8: v_lshlrev_b32_e32 v21, 5, v29
  1dbc: v_lshlrev_b32_e32 v27, 2, v27
L_1dc0:
  1dc0: v_readfirstlane_b32 s0, v21
  1dc4: v_cmpx_eq_u32_e32 s0, v21
  1dc8: s_load_dwordx4 s[0:3], s[8:9], s0
  1dd0: s_waitcnt lgkmcnt(0)
  1dd4: s_nop 0
  1dd8: s_nop 0
  1ddc: s_nop 0
  1de0: buffer_load_dword v29, v27, s[0:3], 0 offen
  1de8: s_andn2_wrexec_b64 s[28:29], s[28:29]
  1dec: s_cbranch_execnz -12                                 ; -> L_1dc0
  1df0: s_mov_b64 exec, s[14:15]
  1df4: s_waitcnt vmcnt(0)
  1df8: v_add_nc_u32_e32 v21, v29, v16
L_1dfc:
  1dfc: s_mov_b64 exec, s[12:13]
  1e00: s_mov_b64 s[0:1], exec
  1e04: v_cmpx_eq_u32_e32 -1, v28
  1e08: s_cbranch_execz 12                                   ; -> L_1e3c
  1e0c: s_add_i32 s2, s54, 56
  1e10: s_buffer_load_dword s2, s[24:27], s2
  1e18: s_waitcnt lgkmcnt(0)
  1e1c: s_add_i32 s2, s2, -1
  1e20: v_min_u32_e32 v12, s2, v12
  1e24: v_lshl_add_u32 v12, v12, 2, s7
  1e2c: buffer_load_dword v21, v12, s[36:39], 0 offen
  1e34: s_waitcnt vmcnt(0)
  1e38: v_add_nc_u32_e32 v21, v21, v20
L_1e3c:
  1e3c: s_mov_b64 exec, s[0:1]
  1e40: s_load_dwordx4 s[12:15], s[4:5], 0x320
  1e48: v_and_b32_e32 v12, s6, v15
  1e4c: s_ff1_i32_b32 s2, s6
  1e50: s_and_b64 s[0:1], s[44:45], exec
  1e54: s_and_b32 s2, s2, 31
  1e58: s_ff1_i32_b64 s0, s[0:1]
  1e5c: v_lshrrev_b32_e32 v12, s2, v12
  1e60: s_waitcnt vmcnt(0)
  1e64: v_readlane_b32 s55, v21, s0
  1e6c: s_mov_b64 s[2:3], exec
  1e70: s_waitcnt lgkmcnt(0)
  1e74: s_buffer_load_dword s28, s[12:15], 92
  1e7c: v_cmpx_eq_u32_e32 0, v12
  1e80: s_cbranch_execz 54                                   ; -> L_1f5c
  1e84: s_nop 0
  1e88: s_nop 0
  1e8c: s_nop 0
  1e90: image_load v10, v[10:11], s[16:23] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  1e98: s_mov_b64 s[6:7], exec
  1e9c: s_waitcnt vmcnt(0)
  1ea0: v_and_b32_e32 v10, 7, v10
  1ea4: v_cmpx_eq_u32_e32 2, v10
  1ea8: s_cbranch_execz 4                                    ; -> L_1ebc
  1eac: s_buffer_load_dword s0, s[12:15], 0x6c
  1eb4: s_waitcnt lgkmcnt(0)
  1eb8: v_mov_b32_e32 v10, s0
L_1ebc:
  1ebc: s_andn2_b64 exec, s[6:7], exec
  1ec0: s_cbranch_execz 37                                   ; -> L_1f58
  1ec4: v_and_b32_e32 v10, 0x400, v14
  1ecc: s_mov_b64 s[16:17], exec
  1ed0: v_cmpx_eq_u32_e32 0, v10
  1ed4: s_cbranch_execz 26                                   ; -> L_1f40
  1ed8: v_lshrrev_b32_e32 v10, 13, v14
  1edc: v_cmp_eq_u32_e32 vcc, 6, v13
  1ee0: v_and_b32_e32 v10, 1, v10
  1ee4: v_cmp_eq_u32_e64 s[0:1], 1, v10
  1eec: s_or_b64 s[0:1], vcc, s[0:1]
  1ef0: s_and_saveexec_b64 s[0:1], s[0:1]
  1ef4: s_cbranch_execz 4                                    ; -> L_1f08
  1ef8: s_buffer_load_dword s18, s[12:15], 0x70
  1f00: s_waitcnt lgkmcnt(0)
  1f04: v_mov_b32_e32 v10, s18
L_1f08:
  1f08: s_andn2_b64 exec, s[0:1], exec
  1f0c: s_cbranch_execz 11                                   ; -> L_1f3c
  1f10: v_lshrrev_b32_e32 v10, 3, v14
  1f14: s_mov_b64 s[18:19], exec
  1f18: v_and_b32_e32 v11, 1, v10
  1f1c: s_waitcnt lgkmcnt(0)
  1f20: v_mov_b32_e32 v10, s28
  1f24: v_cmpx_eq_u32_e32 1, v11
  1f28: s_cbranch_execz 4                                    ; -> L_1f3c
  1f2c: s_buffer_load_dword s20, s[12:15], 0x64
  1f34: s_waitcnt lgkmcnt(0)
  1f38: v_mov_b32_e32 v10, s20
L_1f3c:
  1f3c: s_mov_b64 exec, s[0:1]
L_1f40:
  1f40: s_andn2_b64 exec, s[16:17], exec
  1f44: s_cbranch_execz 4                                    ; -> L_1f58
  1f48: s_buffer_load_dword s0, s[12:15], 0x78
  1f50: s_waitcnt lgkmcnt(0)
  1f54: v_mov_b32_e32 v10, s0
L_1f58:
  1f58: s_mov_b64 exec, s[6:7]
L_1f5c:
  1f5c: s_andn2_b64 exec, s[2:3], exec
  1f60: v_add_nc_u32_e32 v10, -1, v12
  1f64: s_mov_b64 exec, s[2:3]
  1f68: v_cmp_eq_u32_e32 vcc, -1, v10
  1f6c: v_and_b32_e32 v30, 0x7fffffff, v26
  1f74: v_and_b32_e32 v29, 0x7fffffff, v25
  1f7c: v_and_b32_e32 v28, 0x7fffffff, v31
  1f84: v_sub_f32_e64 v26, 0xbe4ccccd, |v26|                 ; 0xbe4ccccd=-0.2f
  1f90: s_waitcnt lgkmcnt(0)
  1f94: v_cndmask_b32_e64 v10, v10, s28, vcc
  1f9c: v_sub_f32_e64 v25, 0xbe4ccccd, |v25|                 ; 0xbe4ccccd=-0.2f
  1fa8: s_buffer_load_dwordx4 s[40:43], s[12:15], null
  1fb0: ds_swizzle_b32 v47, v24 offset:swizzle(QUAD_PERM,2,2,2,2)
  1fb8: s_buffer_load_dwordx2 s[52:53], s[12:15], 20
  1fc0: v_cmp_eq_u32_e32 vcc, -1, v10
  1fc4: s_load_dwordx4 s[32:35], s[32:33], 0x420
  1fcc: v_cndmask_b32_e64 v16, v10, s28, vcc
  1fd4: s_load_dwordx4 s[16:19], s[4:5], 96
  1fdc: s_load_dwordx4 s[28:31], s[4:5], 0x2e0
  1fe4: s_waitcnt lgkmcnt(0)
  1fe8: buffer_load_dwordx2 v[41:42], v16, s[16:19], 0 idxen offset:8
  1ff0: s_buffer_load_dword s0, s[28:31], 0x5f0
  1ff8: buffer_load_dword v20, v16, s[16:19], 0 idxen
  2000: buffer_load_dword v21, v16, s[16:19], 0 idxen offset:16
  2008: buffer_load_dword v39, v16, s[16:19], 0 idxen offset:20
  2010: buffer_load_dword v11, v16, s[16:19], 0 idxen offset:52
  2018: buffer_load_dword v10, v16, s[16:19], 0 idxen offset:56
  2020: buffer_load_dword v12, v16, s[16:19], 0 idxen offset:60
  2028: buffer_load_dwordx2 v[14:15], v16, s[16:19], 0 idxen offset:24
  2030: buffer_load_dword v13, v16, s[16:19], 0 idxen offset:68
  2038: buffer_load_dword v33, v16, s[16:19], 0 idxen offset:4
  2040: s_waitcnt lgkmcnt(0)
  2044: s_add_i32 s0, s0, 47
  2048: s_and_b32 s0, s0, 63
  204c: v_cvt_f32_ubyte0_e32 v27, s0
  2050: v_fmac_f32_e32 v9, 0x40b2d2d8, v27                   ; 0x40b2d2d8=5.588238f
  2058: v_fmac_f32_e32 v8, 0x40b2d2d8, v27                   ; 0x40b2d2d8=5.588238f
  2060: v_max3_f32 v27, v28, v30, v29
  2068: v_mul_legacy_f32_e32 v9, 0x3bbf4590, v9              ; 0x3bbf4590=0.00583715f
  2070: v_add_f32_e32 v26, v26, v27
  2074: v_add_f32_e32 v25, v25, v27
  2078: v_fmac_f32_e32 v9, 0x3d897143, v8                    ; 0x3d897143=0.06711056f
  2080: v_mul_legacy_f32_e64 v26, 0xc0a00000, v26 clamp      ; 0xc0a00000=-5f
  208c: v_mul_legacy_f32_e64 v25, 0xc0a00000, v25 clamp      ; 0xc0a00000=-5f
  2098: v_fract_f32_e32 v8, v9
  209c: v_mul_legacy_f32_e32 v8, 0x4253ee82, v8              ; 0x4253ee82=52.98292f
  20a4: v_fract_f32_e32 v9, v8
  20a8: v_sub_f32_e64 v8, 0xbe4ccccd, |v31|                  ; 0xbe4ccccd=-0.2f
  20b4: v_mul_legacy_f32_e32 v31, v26, v26
  20b8: v_add_f32_e32 v8, v8, v27
  20bc: v_mul_legacy_f32_e64 v8, 0xc0a00000, v8 clamp        ; 0xc0a00000=-5f
  20c8: v_fmac_f32_e32 v31, v8, v8
  20cc: v_fmac_f32_e32 v31, v25, v25
  20d0: v_rsq_f32_e32 v25, v31
  20d4: v_mul_legacy_f32_e32 v31, v25, v8
  20d8: v_add_f32_e32 v8, v26, v8
  20dc: v_cmp_gt_f32_e64 s[0:1], v31, v9
  20e4: v_mul_legacy_f32_e32 v8, v25, v8
  20e8: v_cndmask_b32_e64 v31, v22, v23, s[0:1]
  20f0: v_cmp_gt_f32_e32 vcc, v8, v9
  20f4: s_or_b64 vcc, s[0:1], vcc
  20f8: v_cndmask_b32_e32 v8, v23, v24, vcc
  20fc: s_waitcnt vmcnt(9)
  2100: v_mul_legacy_f32_e32 v42, v8, v42
  2104: buffer_load_dword v8, v16, s[16:19], 0 idxen offset:32
  210c: buffer_load_dword v26, v16, s[16:19], 0 idxen offset:36
  2114: buffer_load_dword v38, v16, s[16:19], 0 idxen offset:40
  211c: buffer_load_dword v25, v16, s[16:19], 0 idxen offset:44
  2124: buffer_load_dword v16, v16, s[16:19], 0 idxen offset:48
  212c: v_mul_legacy_f32_e32 v43, v31, v41
  2130: s_waitcnt vmcnt(4)
  2134: v_mul_legacy_f32_e32 v31, v42, v8
  2138: v_mul_legacy_f32_e32 v32, 0x405db3d7, v8             ; 0x405db3d7=3.464102f
  2140: v_mul_legacy_f32_e32 v48, 4.0, v31
  2144: v_fmac_f32_e32 v31, v42, v8
  2148: v_fract_f32_e32 v34, v48
  214c: v_fma_f32 v49, v32, v43, -v31
  2154: v_fract_f32_e32 v31, v49
  2158: v_sub_f32_e32 v35, 1.0, v31
  215c: v_sub_f32_e32 v35, v35, v34
  2160: v_cmp_lt_f32_e64 s[2:3], 0x80000000, v35             ; 0x80000000=-0f
  216c: v_cndmask_b32_e64 v36, 1.0, 0, s[2:3]
  2174: s_lshl_b32 s2, s43, 5
  2178: s_load_dwordx8 s[56:63], s[8:9], s2
  2180: v_fma_f32 v37, v36, -2.0, 1.0
  2188: v_cvt_i32_f32_e32 v51, v36
  218c: v_mul_legacy_f32_e32 v35, v35, v37
  2190: v_fma_f32 v34, v37, v34, v36
  2198: v_fma_f32 v31, v37, v31, v36
  21a0: ds_swizzle_b32 v37, v24 offset:swizzle(QUAD_PERM,0,0,0,0)
  21a8: v_log_f32_e32 v40, v35
  21ac: s_waitcnt vmcnt(3)
  21b0: v_mul_legacy_f32_e32 v40, v40, v26
  21b4: v_exp_f32_e32 v40, v40
  21b8: v_mul_legacy_f32_e32 v50, v40, v35
  21bc: v_log_f32_e32 v35, v34
  21c0: v_cvt_f32_i32_e32 v40, v33
  21c4: ds_swizzle_b32 v33, v22 offset:swizzle(QUAD_PERM,0,0,0,0)
  21cc: v_mul_legacy_f32_e32 v35, v35, v26
  21d0: v_exp_f32_e32 v35, v35
  21d4: v_fma_f32 v34, v34, v35, v50
  21dc: v_log_f32_e32 v35, v31
  21e0: v_mul_legacy_f32_e32 v35, v35, v26
  21e4: v_exp_f32_e32 v35, v35
  21e8: v_fma_f32 v52, v31, v35, v34
  21f0: v_rcp_f32_e32 v31, v52
  21f4: v_mul_legacy_f32_e32 v53, v34, v31
  21f8: ds_swizzle_b32 v31, v22 offset:swizzle(QUAD_PERM,1,1,1,1)
  2200: ds_swizzle_b32 v34, v23 offset:swizzle(QUAD_PERM,0,0,0,0)
  2208: s_waitcnt lgkmcnt(0)
  220c: v_sub_f32_e32 v35, v31, v33
  2210: ds_swizzle_b32 v31, v23 offset:swizzle(QUAD_PERM,1,1,1,1)
  2218: s_waitcnt lgkmcnt(0)
  221c: v_sub_f32_e32 v31, v31, v34
  2220: v_cndmask_b32_e64 v36, v35, v31, s[0:1]
  2228: v_mul_legacy_f32_e32 v44, v36, v41
  222c: ds_swizzle_b32 v36, v22 offset:swizzle(QUAD_PERM,2,2,2,2)
  2234: s_waitcnt lgkmcnt(0)
  2238: v_sub_f32_e32 v33, v36, v33
  223c: ds_swizzle_b32 v36, v23 offset:swizzle(QUAD_PERM,2,2,2,2)
  2244: s_waitcnt lgkmcnt(0)
  2248: v_sub_f32_e32 v34, v36, v34
  224c: v_cndmask_b32_e64 v36, v33, v34, s[0:1]
  2254: s_mov_b64 s[0:1], exec
  2258: v_mul_legacy_f32_e32 v45, v36, v41
  225c: ds_swizzle_b32 v36, v24 offset:swizzle(QUAD_PERM,1,1,1,1)
  2264: s_waitcnt lgkmcnt(0)
  2268: v_sub_f32_e32 v36, v36, v37
  226c: v_sub_f32_e32 v37, v47, v37
  2270: v_cndmask_b32_e32 v46, v31, v36, vcc
  2274: v_cndmask_b32_e32 v47, v34, v37, vcc
  2278: v_mul_legacy_f32_e32 v46, v46, v41
  227c: v_mul_legacy_f32_e32 v47, v47, v41
  2280: v_cmpx_gt_f32_e32 v9, v53
  2284: v_sub_nc_u32_e32 v52, 1, v51
  2288: v_mov_b32_e32 v50, v51
  228c: v_mov_b32_e32 v51, v52
  2290: s_andn2_b64 exec, s[0:1], exec
  2294: v_rcp_f32_e32 v52, v52
  2298: v_mul_legacy_f32_e32 v50, v50, v52
  229c: v_sub_nc_u32_e32 v52, 1, v51
  22a0: v_cmp_gt_f32_e32 vcc, v9, v50
  22a4: v_cndmask_b32_e32 v50, v51, v52, vcc
  22a8: s_mov_b64 exec, s[0:1]
  22ac: v_floor_f32_e32 v49, v49
  22b0: v_cvt_f32_i32_e32 v51, v51
  22b4: v_floor_f32_e32 v48, v48
  22b8: v_cvt_f32_i32_e32 v50, v50
  22bc: v_rcp_f32_e32 v52, v8
  22c0: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  22c8: v_add_f32_e32 v49, v49, v51
  22cc: s_bfe_u32 s3, s58, 0x10000e
  22d4: v_add_f32_e32 v48, v48, v50
  22d8: s_lshl_b32 s2, s58, 2
  22dc: s_add_i32 s3, s3, 1
  22e0: v_cvt_i32_f32_e32 v49, v49
  22e4: s_bfe_u32 s6, s59, 0x4000c
  22ec: v_cvt_i32_f32_e32 v48, v48
  22f0: s_lshr_b32 s3, s3, s6
  22f4: v_cvt_f32_i32_e32 v50, v49
  22f8: v_mul_lo_u32 v54, v48, v49
  2300: v_cvt_f32_i32_e32 v51, v48
  2304: v_mul_legacy_f32_e32 v50, v50, v52
  2308: v_mul_legacy_f32_e32 v51, v51, v52
  230c: v_sub_nc_u32_e32 v55, 0, v54
  2310: v_fmac_f32_e32 v43, 0xbe93cd3a, v50                  ; 0xbe93cd3a=-0.2886751f
  2318: v_mul_legacy_f32_e32 v52, 0x3e93cd3a, v50            ; 0x3e93cd3a=0.2886751f
  2320: v_fmac_f32_e32 v42, 0xbe800000, v51                  ; 0xbe800000=-0.25f
  2328: v_mul_legacy_f32_e32 v53, 0x3e800000, v51            ; 0x3e800000=0.25f
  2330: v_max_i32_e32 v54, v54, v55
  2334: v_add_nc_u32_e32 v55, v48, v49
  2338: v_fmac_f32_e32 v43, 0xbe13cd3a, v51                  ; 0xbe13cd3a=-0.1443376f
  2340: v_fmac_f32_e32 v52, 0x3e13cd3a, v51                  ; 0x3e13cd3a=0.1443376f
  2348: v_sub_nc_u32_e32 v50, 0, v55
  234c: v_max_i32_e32 v55, v55, v50
  2350: v_add_nc_u32_e32 v54, v55, v54
  2354: v_cvt_f32_i32_e32 v54, v54
  2358: v_add_f32_e32 v54, 0x40490fdb, v54                   ; 0x40490fdb=3.141593f
  2360: v_mul_legacy_f32_e32 v55, 0.15915494, v54
  2364: v_trunc_f32_e32 v55, v55
  2368: v_fma_f32 v54, v54, 0.15915494, -v55
  2370: v_sin_f32_e32 v55, v54
  2374: v_cos_f32_e32 v54, v54
  2378: v_mul_legacy_f32_e32 v50, v55, v42
  237c: v_fma_f32 v50, v54, v43, -v50
  2384: v_mul_legacy_f32_e32 v43, v55, v43
  2388: v_fmac_f32_e32 v52, v50, v41
  238c: v_fmac_f32_e32 v43, v54, v42
  2390: v_mad_u32_u24 v42, 0xc083c5, v48, s0
  239c: v_fmac_f32_e32 v53, v43, v41
  23a0: v_mad_u32_u24 v41, 0xc083c5, v49, s0
  23ac: s_and_b32 s0, s53, 31
  23b0: s_lshl_b32 s1, 1, s0
  23b4: v_mad_u32_u24 v41, 0xc083c5, v42, v41
  23c0: v_mad_u32_u24 v42, 0xc083c5, v41, v42
  23cc: v_lshrrev_b32_e32 v43, 12, v41
  23d0: v_lshrrev_b32_e32 v48, 12, v42
  23d4: v_xor_b32_e32 v41, v43, v41
  23d8: v_xor_b32_e32 v42, v48, v42
  23dc: v_cvt_f32_i32_e32 v48, s3
  23e0: v_mad_u32_u24 v41, 0xc083c5, v42, v41
  23ec: v_lshrrev_b32_e32 v42, 12, v41
  23f0: v_and_b32_e32 v41, 0xffffff, v41
  23f8: v_xor_b32_e32 v41, v41, v42
  23fc: v_cvt_f32_u32_e32 v41, v41
  2400: v_fmac_f32_e32 v52, 0x33800000, v41                  ; 0x33800000=f16(0,0.23438)
  2408: v_fmac_f32_e32 v53, 0x33800000, v41                  ; 0x33800000=f16(0,0.23438)
  2410: v_cvt_f32_u32_e32 v41, s1
  2414: s_bfe_u32 s1, s53, 0x50008
  241c: s_lshl_b32 s1, 1, s1
  2420: v_rcp_iflag_f32_e32 v42, v41
  2424: v_cvt_f32_u32_e32 v41, s1
  2428: s_lshr_b32 s1, s57, 30
  242c: s_or_b32 s1, s1, s2
  2430: v_rcp_iflag_f32_e32 v43, v41
  2434: s_and_b32 s2, s1, 0xffff
  243c: s_bfe_u32 s1, s59, 0x40010
  2444: s_add_i32 s2, s2, 1
  2448: v_mul_legacy_f32_e32 v41, v44, v42
  244c: s_lshr_b32 s2, s2, s6
  2450: v_mul_legacy_f32_e32 v45, v45, v42
  2454: s_add_i32 s1, s1, 1
  2458: s_cmp_lt_i32 s55, 0
  245c: v_cvt_f32_ubyte0_e32 v49, s1
  2460: v_mul_legacy_f32_e32 v44, v46, v43
  2464: v_mul_legacy_f32_e32 v46, v47, v43
  2468: v_cvt_f32_i32_e32 v47, s2
  246c: v_mul_legacy_f32_e32 v44, v44, v48
  2470: v_mul_legacy_f32_e32 v46, v46, v48
  2474: v_mul_legacy_f32_e32 v45, v45, v47
  2478: v_mul_legacy_f32_e32 v41, v41, v47
  247c: v_fract_f32_e32 v48, v53
  2480: v_mul_legacy_f32_e32 v44, v44, v44
  2484: v_mul_legacy_f32_e32 v46, v46, v46
  2488: v_fmac_f32_e32 v44, v41, v41
  248c: v_fmac_f32_e32 v46, v45, v45
  2490: v_cvt_u32_f32_e32 v45, v40
  2494: v_max_f32_e32 v41, v44, v46
  2498: v_add_f32_e32 v44, -1.0, v49
  249c: v_lshrrev_b32_e32 v47, s0, v45
  24a0: s_bfm_b32 s0, s0, 0
  24a4: v_log_f32_e64 v41, v41 div:2
  24ac: v_and_b32_e32 v45, s0, v45
  24b0: v_cvt_f32_u32_e32 v47, v47
  24b4: v_cvt_f32_u32_e32 v45, v45
  24b8: v_max_f32_e32 v41, 0, v41
  24bc: v_med3_f32 v44, v41, 0, v44
  24c4: v_cvt_u32_f32_e32 v40, v44
  24c8: image_get_resinfo v[40:41], v40, s[56:63] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  24d0: s_waitcnt vmcnt(0)
  24d4: v_cvt_f32_i32_e32 v40, v40
  24d8: v_cvt_f32_i32_e32 v41, v41
  24dc: v_rcp_iflag_f32_e32 v40, v40
  24e0: v_rcp_iflag_f32_e64 v41, v41 div:2
  24e8: v_mul_legacy_f32_e32 v46, 0.5, v40
  24ec: v_fmac_f32_e32 v46, v42, v45
  24f0: v_fmac_f32_e32 v42, -0.5, v40
  24f4: v_fma_f32 v45, v43, v47, v41
  24fc: v_fmac_f32_e32 v43, -2.0, v41
  2500: v_fract_f32_e32 v47, v52
  2504: v_mov_b32_e32 v41, 0
  2508: v_fmac_f32_e32 v42, -0.5, v40
  250c: v_fmac_f32_e32 v45, v48, v43
  2510: v_fmac_f32_e32 v46, v47, v42
  2514: image_sample_l v40, [v46,v45,v44], s[56:63], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2520: s_waitcnt vmcnt(0)
  2524: v_mul_legacy_f32_e32 v39, v40, v39
  2528: s_cbranch_scc1 7                                     ; -> L_2548
  252c: s_add_i32 s0, s54, 4
  2530: s_buffer_load_dword s0, s[24:27], s0
  2538: s_waitcnt lgkmcnt(0)
  253c: s_cmp_gt_i32 s0, -1
  2540: s_cselect_b32 s0, -1, 0
  2544: v_mov_b32_e32 v41, s0
L_2548:
  2548: v_cmp_eq_u32_e32 vcc, -1, v41
  254c: s_mov_b32 s53, -1
  2550: s_andn2_b64 vcc, exec, vcc
  2554: s_cbranch_vccnz 8                                    ; -> L_2578
  2558: s_add_i32 s0, s54, 4
  255c: s_lshl_b32 s1, s55, 2
  2560: s_buffer_load_dword s0, s[24:27], s0
  2568: s_waitcnt lgkmcnt(0)
  256c: s_add_i32 s0, s0, s1
  2570: s_buffer_load_dword s53, s[36:39], s0
L_2578:
  2578: s_mov_b32 s62, 0xffff
  2580: v_mov_b32_e32 v41, 0
  2584: s_waitcnt lgkmcnt(0)
  2588: s_and_b32 s12, s53, s62
  258c: s_cmp_eq_u32 s12, s62
  2590: s_cbranch_scc1 0x74                                  ; -> L_2764
  2594: s_load_dwordx4 s[0:3], s[4:5], 0x160
  259c: s_buffer_load_dword s23, s[24:27], s54
  25a4: v_mov_b32_e32 v41, 0
  25a8: s_mov_b64 s[16:17], exec
  25ac: s_mov_b64 s[18:19], exec
  25b0: s_mov_b32 s43, 0x42c80000                            ; 0x42c80000=100f
  25b8: s_add_i32 s54, s54, 4
  25bc: s_nop 0
L_25c0:
  25c0: s_waitcnt lgkmcnt(0)
  25c4: s_add_i32 s20, s23, s12
  25c8: s_and_b64 vcc, exec, s[10:11]
  25cc: s_mul_i32 s20, s20, 48
  25d0: s_add_i32 s4, s20, 16
  25d4: s_buffer_load_dwordx4 s[12:15], s[0:3], s20
  25dc: s_buffer_load_dwordx4 s[4:7], s[0:3], s4
  25e4: s_add_i32 s20, s20, 40
  25e8: s_buffer_load_dwordx2 s[20:21], s[0:3], s20
  25f0: s_waitcnt lgkmcnt(0)
  25f4: s_lshr_b32 s7, s15, 16
  25f8: v_cvt_f32_f16_e32 v42, s4
  25fc: s_lshr_b32 s4, s4, 16
  2600: v_cvt_f32_f16_e32 v52, s7
  2604: v_cvt_f32_f16_e32 v51, s4
  2608: s_lshr_b32 s4, s5, 16
  260c: v_readfirstlane_b32 s7, v42
  2610: v_cvt_f32_f16_e32 v42, s4
  2614: v_cvt_f32_f16_e32 v54, s5
  2618: v_fma_mix_f32 v44, v17, 1.0, -s12 op_sel_hi:[0,0,1]
  2620: v_fma_mix_f32 v43, v18, 1.0, -s12 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  2628: s_lshr_b32 s4, s21, 16
  262c: v_readfirstlane_b32 s5, v42
  2630: v_fma_mix_f32 v42, v19, 1.0, -s13 op_sel_hi:[0,0,1]
  2638: v_fma_mix_f32 v55, s14, s43, 0 op_sel_hi:[1,0,0]
  2640: v_cvt_f32_f16_e32 v53, s15
  2644: v_cvt_f32_f16_e32 v48, s4
  2648: s_cbranch_vccnz 31                                   ; -> L_26c8
  264c: s_nop 0
  2650: v_fma_mix_f32 v45, v43, s20, 0 op_sel_hi:[0,1,0]
  2658: v_fma_mix_f32 v46, v42, s20, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2660: v_fma_mix_f32 v47, v44, s21, 0 op_sel_hi:[0,1,0]
  2668: v_fma_mix_f32 v45, v44, s20, -v45 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2670: v_fma_mix_f32 v46, v43, s21, -v46 op_sel_hi:[0,1,0]
  2678: v_fma_mix_f32 v47, v42, s20, -v47 op_sel_hi:[0,1,0]
  2680: v_fmac_f32_e32 v45, v48, v42
  2684: v_fmac_f32_e32 v46, v48, v44
  2688: v_fmac_f32_e32 v47, v48, v43
  268c: v_fma_mix_f32 v48, v45, s20, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2694: v_fma_mix_f32 v49, v46, s21, 0 op_sel_hi:[0,1,0]
  269c: v_fma_mix_f32 v50, v47, s20, 0 op_sel_hi:[0,1,0]
  26a4: v_fma_mix_f32 v47, v47, s21, -v48 op_sel_hi:[0,1,0]
  26ac: v_fma_mix_f32 v45, v45, s20, -v49 op_sel_hi:[0,1,0]
  26b4: v_fma_mix_f32 v46, v46, s20, -v50 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  26bc: v_fmac_f32_e32 v44, 2.0, v47
  26c0: v_fmac_f32_e32 v43, 2.0, v45
  26c4: v_fmac_f32_e32 v42, 2.0, v46
L_26c8:
  26c8: v_cmp_gt_f32_e32 vcc, 0, v44
  26cc: v_mov_b32_e32 v47, s5
  26d0: s_mov_b64 s[4:5], exec
  26d4: v_cndmask_b32_e32 v45, v53, v52, vcc
  26d8: v_cmp_gt_f32_e32 vcc, 0, v43
  26dc: v_mul_legacy_f32_e32 v44, v45, v44
  26e0: v_cndmask_b32_e32 v46, s7, v51, vcc
  26e4: v_cmp_gt_f32_e32 vcc, 0, v42
  26e8: v_mul_legacy_f32_e32 v44, v44, v44
  26ec: v_mul_legacy_f32_e32 v43, v46, v43
  26f0: v_cndmask_b32_e32 v45, v54, v47, vcc
  26f4: v_fmac_f32_e32 v44, v43, v43
  26f8: v_mul_legacy_f32_e32 v42, v45, v42
  26fc: v_fmac_f32_e32 v44, v42, v42
  2700: v_sqrt_f32_e32 v42, v44
  2704: v_add_f32_e32 v42, v42, v39
  2708: v_fma_mix_f32 v42, v42, 1.0, -s6 op_sel_hi:[0,0,1]
  2710: v_mul_legacy_f32_e32 v42, v55, v42
  2714: v_max_f32_e32 v41, v42, v41
  2718: v_cmpx_le_f32_e32 1.0, v41
  271c: s_nop 0
  2720: s_andn2_b64 s[18:19], s[18:19], exec
  2724: s_cbranch_scc0 14                                    ; -> L_2760
  2728: s_and_b64 exec, s[4:5], s[18:19]
  272c: s_buffer_load_dword s4, s[24:27], s54
  2734: s_bfe_u32 s5, s53, 0x100010
  273c: s_lshl_b32 s5, s5, 2
  2740: s_waitcnt lgkmcnt(0)
  2744: s_add_i32 s14, s4, s5
  2748: s_buffer_load_dword s53, s[36:39], s14
  2750: s_waitcnt lgkmcnt(0)
  2754: s_and_b32 s12, s53, s62
  2758: s_cmp_eq_u32 s12, s62
  275c: s_cbranch_scc0 -104                                  ; -> L_25c0
L_2760:
  2760: s_mov_b64 exec, s[16:17]
L_2764:
  2764: v_max_f32_e64 v17, v41, v41 clamp
  276c: s_mov_b64 s[0:1], exec
  2770: v_cmpx_lt_f32_e32 0, v21
  2774: v_sub_f32_e32 v18, 1.0, v40
  2778: v_mul_legacy_f32_e64 v18, v18, v21 clamp
  2780: v_mul_legacy_f32_e32 v17, v18, v17
  2784: s_mov_b64 exec, s[0:1]
  2788: v_subrev_f32_e64 v19, v30, -v38
  2790: v_rcp_f32_e64 v18, -v38
  2798: v_subrev_f32_e64 v21, v28, -v38
  27a0: v_subrev_f32_e64 v28, v29, -v38
  27a8: v_add_f32_e32 v19, v19, v27
  27ac: v_add_f32_e32 v21, v21, v27
  27b0: v_add_f32_e32 v27, v28, v27
  27b4: v_mul_legacy_f32_e64 v19, v19, v18 clamp
  27bc: v_mul_legacy_f32_e64 v21, v21, v18 clamp
  27c4: v_mul_legacy_f32_e64 v18, v27, v18 clamp
  27cc: v_mul_legacy_f32_e32 v28, v19, v19
  27d0: v_add_f32_e32 v19, v19, v21
  27d4: v_fmac_f32_e32 v28, v21, v21
  27d8: v_fmac_f32_e32 v28, v18, v18
  27dc: v_rsq_f32_e32 v18, v28
  27e0: v_mul_legacy_f32_e32 v21, v18, v21
  27e4: v_mul_legacy_f32_e32 v18, v18, v19
  27e8: v_cmp_gt_f32_e32 vcc, v21, v9
  27ec: v_cmp_gt_f32_e64 s[0:1], v18, v9
  27f4: v_cndmask_b32_e32 v29, v22, v23, vcc
  27f8: s_or_b64 s[0:1], vcc, s[0:1]
  27fc: v_cndmask_b32_e64 v28, v23, v24, s[0:1]
  2804: v_mul_legacy_f32_e32 v18, v28, v8
  2808: v_fma_f32 v19, v28, v8, v18
  2810: v_mul_legacy_f32_e32 v27, 4.0, v18
  2814: v_fma_f32 v24, v32, v29, -v19
  281c: v_fract_f32_e32 v19, v27
  2820: v_fract_f32_e32 v18, v24
  2824: v_sub_f32_e32 v21, 1.0, v18
  2828: v_sub_f32_e32 v21, v21, v19
  282c: v_cmp_lt_f32_e64 s[2:3], 0x80000000, v21             ; 0x80000000=-0f
  2838: v_cndmask_b32_e64 v30, 1.0, 0, s[2:3]
  2840: s_lshl_b32 s2, s42, 5
  2844: s_lshl_b32 s3, s40, 5
  2848: s_load_dwordx8 s[20:27], s[8:9], s2
  2850: s_lshl_b32 s2, s41, 5
  2854: v_fma_f32 v22, v30, -2.0, 1.0
  285c: s_load_dwordx8 s[56:63], s[8:9], s2
  2864: s_load_dwordx8 s[4:11], s[8:9], s3
  286c: v_mul_legacy_f32_e32 v21, v21, v22
  2870: v_fma_f32 v19, v22, v19, v30
  2878: v_fma_f32 v18, v22, v18, v30
  2880: v_cvt_i32_f32_e32 v30, v30
  2884: v_log_f32_e32 v23, v21
  2888: v_log_f32_e32 v22, v19
  288c: v_mul_legacy_f32_e32 v23, v23, v26
  2890: v_log_f32_e32 v32, v18
  2894: v_mul_legacy_f32_e32 v22, v22, v26
  2898: v_exp_f32_e32 v23, v23
  289c: v_mul_legacy_f32_e32 v26, v32, v26
  28a0: v_exp_f32_e32 v22, v22
  28a4: v_mul_legacy_f32_e32 v32, v23, v21
  28a8: v_exp_f32_e32 v26, v26
  28ac: v_mul_legacy_f32_e32 v21, v6, v6
  28b0: v_fma_f32 v39, v19, v22, v32
  28b8: v_fmac_f32_e32 v21, v5, v5
  28bc: v_cndmask_b32_e32 v19, v35, v31, vcc
  28c0: v_fma_f32 v38, v18, v26, v39
  28c8: v_fmac_f32_e32 v21, v7, v7
  28cc: v_mul_legacy_f32_e32 v22, v19, v14
  28d0: v_rcp_f32_e32 v18, v38
  28d4: v_rsq_f32_e32 v26, v21
  28d8: v_cndmask_b32_e64 v21, v31, v36, s[0:1]
  28e0: v_cndmask_b32_e32 v31, v33, v34, vcc
  28e4: v_cndmask_b32_e64 v33, v34, v37, s[0:1]
  28ec: v_mul_legacy_f32_e32 v23, v21, v15
  28f0: v_mul_legacy_f32_e32 v19, v31, v14
  28f4: v_mul_legacy_f32_e32 v31, v39, v18
  28f8: v_mul_legacy_f32_e32 v21, v33, v15
  28fc: v_mul_legacy_f32_e32 v18, v26, v6
  2900: v_mul_legacy_f32_e32 v6, v26, v7
  2904: v_mul_legacy_f32_e32 v5, v26, v5
  2908: v_cvt_f32_i32_e32 v7, v25
  290c: v_cmp_gt_f32_e32 vcc, v9, v31
  2910: s_and_saveexec_b64 s[2:3], vcc
  2914: v_sub_nc_u32_e32 v26, 1, v30
  2918: v_mov_b32_e32 v25, v30
  291c: s_andn2_b64 exec, s[2:3], exec
  2920: v_rcp_f32_e32 v25, v38
  2924: v_sub_nc_u32_e32 v26, 1, v30
  2928: v_mul_legacy_f32_e32 v25, v32, v25
  292c: v_cmp_gt_f32_e64 s[0:1], v9, v25
  2934: v_cndmask_b32_e64 v25, v30, v26, s[0:1]
  293c: v_mov_b32_e32 v26, v30
  2940: s_mov_b64 exec, s[2:3]
  2944: v_floor_f32_e32 v34, v24
  2948: v_cvt_f32_i32_e32 v24, v26
  294c: v_floor_f32_e32 v35, v27
  2950: v_cvt_f32_i32_e32 v25, v25
  2954: v_rcp_f32_e32 v31, v8
  2958: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  2960: v_add_f32_e32 v24, v34, v24
  2964: s_and_b32 s36, s52, 31
  2968: v_add_f32_e32 v25, v35, v25
  296c: s_waitcnt lgkmcnt(0)
  2970: s_bfe_u32 s2, s22, 0x10000e
  2978: s_lshl_b32 s1, s22, 2
  297c: v_cvt_i32_f32_e32 v24, v24
  2980: s_add_i32 s2, s2, 1
  2984: v_cvt_i32_f32_e32 v25, v25
  2988: s_bfe_u32 s3, s23, 0x4000c
  2990: v_cvt_u32_f32_e32 v7, v7
  2994: v_cvt_f32_i32_e32 v26, v24
  2998: s_lshr_b32 s2, s2, s3
  299c: v_cvt_f32_i32_e32 v27, v25
  29a0: s_bfm_b32 s37, s36, 0
  29a4: v_cvt_f32_i32_e32 v20, v20
  29a8: v_mul_legacy_f32_e32 v26, v26, v31
  29ac: v_mul_legacy_f32_e32 v27, v27, v31
  29b0: v_mul_lo_u32 v31, v25, v24
  29b8: v_mul_legacy_f32_e32 v41, 0x3e93cd3a, v26            ; 0x3e93cd3a=0.2886751f
  29c0: v_mul_legacy_f32_e32 v42, 0x3e800000, v27            ; 0x3e800000=0.25f
  29c8: v_fmac_f32_e32 v41, 0x3e13cd3a, v27                  ; 0x3e13cd3a=0.1443376f
  29d0: v_sub_nc_u32_e32 v33, 0, v31
  29d4: v_max_i32_e32 v31, v31, v33
  29d8: v_add_nc_u32_e32 v33, v25, v24
  29dc: v_mad_u32_u24 v24, 0xc083c5, v24, s0
  29e8: v_mad_u32_u24 v25, 0xc083c5, v25, s0
  29f4: s_lshl_b32 s0, 1, s36
  29f8: v_sub_nc_u32_e32 v36, 0, v33
  29fc: v_mad_u32_u24 v24, 0xc083c5, v25, v24
  2a08: v_max_i32_e32 v33, v33, v36
  2a0c: v_mov_b32_e32 v36, v29
  2a10: v_mad_u32_u24 v25, 0xc083c5, v24, v25
  2a1c: v_add_nc_u32_e32 v31, v33, v31
  2a20: v_fmac_f32_e32 v36, 0xbe93cd3a, v26                  ; 0xbe93cd3a=-0.2886751f
  2a28: v_mov_b32_e32 v26, v28
  2a2c: v_cvt_f32_i32_e32 v31, v31
  2a30: v_fmac_f32_e32 v36, 0xbe13cd3a, v27                  ; 0xbe13cd3a=-0.1443376f
  2a38: v_fmac_f32_e32 v26, 0xbe800000, v27                  ; 0xbe800000=-0.25f
  2a40: v_add_f32_e32 v31, 0x40490fdb, v31                   ; 0x40490fdb=3.141593f
  2a48: v_mul_legacy_f32_e32 v33, 0.15915494, v31
  2a4c: v_trunc_f32_e32 v33, v33
  2a50: v_fma_f32 v31, v31, 0.15915494, -v33
  2a58: v_sin_f32_e32 v33, v31
  2a5c: v_cos_f32_e32 v31, v31
  2a60: v_mul_legacy_f32_e32 v27, v33, v26
  2a64: v_mul_legacy_f32_e32 v33, v33, v36
  2a68: v_fma_f32 v27, v31, v36, -v27
  2a70: v_fmac_f32_e32 v33, v31, v26
  2a74: v_lshrrev_b32_e32 v26, 12, v24
  2a78: v_fmac_f32_e32 v41, v27, v14
  2a7c: v_lshrrev_b32_e32 v27, 12, v25
  2a80: v_xor_b32_e32 v24, v26, v24
  2a84: v_fmac_f32_e32 v42, v33, v15
  2a88: v_xor_b32_e32 v25, v27, v25
  2a8c: v_mad_u32_u24 v24, 0xc083c5, v25, v24
  2a98: v_lshrrev_b32_e32 v25, 12, v24
  2a9c: v_and_b32_e32 v24, 0xffffff, v24
  2aa4: v_xor_b32_e32 v24, v24, v25
  2aa8: v_cvt_f32_i32_e32 v25, s2
  2aac: v_cvt_f32_u32_e32 v24, v24
  2ab0: v_fmac_f32_e32 v41, 0x33800000, v24                  ; 0x33800000=f16(0,0.23438)
  2ab8: v_fmac_f32_e32 v42, 0x33800000, v24                  ; 0x33800000=f16(0,0.23438)
  2ac0: v_cvt_f32_u32_e32 v24, s0
  2ac4: s_bfe_u32 s0, s52, 0x50008
  2acc: s_lshl_b32 s0, 1, s0
  2ad0: v_rcp_iflag_f32_e32 v31, v24
  2ad4: v_cvt_f32_u32_e32 v24, s0
  2ad8: s_lshr_b32 s0, s21, 30
  2adc: s_or_b32 s0, s0, s1
  2ae0: v_rcp_iflag_f32_e32 v33, v24
  2ae4: s_and_b32 s1, s0, 0xffff
  2aec: s_bfe_u32 s0, s23, 0x40010
  2af4: s_add_i32 s1, s1, 1
  2af8: v_mul_legacy_f32_e32 v36, v31, v22
  2afc: s_lshr_b32 s1, s1, s3
  2b00: v_mul_legacy_f32_e32 v37, v31, v19
  2b04: v_cvt_f32_i32_e32 v24, s1
  2b08: s_add_i32 s0, s0, 1
  2b0c: v_mul_legacy_f32_e32 v40, v33, v21
  2b10: v_mul_legacy_f32_e32 v39, v33, v23
  2b14: v_mul_legacy_f32_e32 v27, v37, v24
  2b18: v_mul_legacy_f32_e32 v24, v36, v24
  2b1c: v_cvt_f32_ubyte0_e32 v26, s0
  2b20: v_mul_legacy_f32_e32 v43, v40, v25
  2b24: v_mul_legacy_f32_e32 v25, v39, v25
  2b28: v_mul_legacy_f32_e32 v43, v43, v43
  2b2c: v_mul_legacy_f32_e32 v25, v25, v25
  2b30: v_fmac_f32_e32 v43, v27, v27
  2b34: v_fmac_f32_e32 v25, v24, v24
  2b38: v_max_f32_e32 v24, v25, v43
  2b3c: v_add_f32_e32 v25, -1.0, v26
  2b40: v_lshrrev_b32_e32 v43, s36, v7
  2b44: v_and_b32_e32 v7, s37, v7
  2b48: v_log_f32_e64 v24, v24 div:2
  2b50: v_cvt_f32_u32_e32 v43, v43
  2b54: v_cvt_f32_u32_e32 v7, v7
  2b58: v_max_f32_e32 v24, 0, v24
  2b5c: v_med3_f32 v26, v24, 0, v25
  2b64: v_cvt_u32_f32_e32 v24, v26
  2b68: image_get_resinfo v[24:25], v24, s[20:27] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  2b70: s_waitcnt vmcnt(0)
  2b74: v_cvt_f32_i32_e32 v24, v24
  2b78: v_cvt_f32_i32_e32 v25, v25
  2b7c: v_rcp_iflag_f32_e32 v24, v24
  2b80: v_rcp_iflag_f32_e64 v25, v25 div:2
  2b88: v_mul_legacy_f32_e32 v27, 0.5, v24
  2b8c: v_fmac_f32_e32 v27, v31, v7
  2b90: v_fract_f32_e32 v7, v41
  2b94: v_fract_f32_e32 v41, v42
  2b98: v_fma_f32 v42, -0.5, v24, v31
  2ba0: v_fmac_f32_e32 v42, -0.5, v24
  2ba4: v_fma_f32 v24, -2.0, v25, v33
  2bac: v_fmac_f32_e32 v25, v33, v43
  2bb0: v_fmac_f32_e32 v27, v7, v42
  2bb4: v_fmac_f32_e32 v25, v41, v24
  2bb8: image_sample_l v7, [v27,v25,v26], s[20:27], s[32:35] dmask:0x2 dim:SQ_RSRC_IMG_2D
  2bc4: s_and_saveexec_b64 s[2:3], vcc
  2bc8: v_sub_nc_u32_e32 v25, 1, v30
  2bcc: v_mov_b32_e32 v24, v30
  2bd0: s_andn2_b64 exec, s[2:3], exec
  2bd4: v_rcp_f32_e32 v24, v38
  2bd8: v_sub_nc_u32_e32 v25, 1, v30
  2bdc: v_mul_legacy_f32_e32 v24, v32, v24
  2be0: v_cmp_gt_f32_e64 s[0:1], v9, v24
  2be8: v_cndmask_b32_e64 v24, v30, v25, s[0:1]
  2bf0: v_mov_b32_e32 v25, v30
  2bf4: s_mov_b64 exec, s[2:3]
  2bf8: v_cvt_f32_i32_e32 v25, v25
  2bfc: v_cvt_f32_i32_e32 v24, v24
  2c00: v_rcp_f32_e32 v41, v8
  2c04: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  2c0c: s_bfe_u32 s2, s6, 0x10000e
  2c14: v_add_f32_e32 v25, v34, v25
  2c18: v_add_f32_e32 v24, v35, v24
  2c1c: s_lshl_b32 s1, s6, 2
  2c20: s_add_i32 s2, s2, 1
  2c24: s_bfe_u32 s3, s7, 0x4000c
  2c2c: v_cvt_i32_f32_e32 v25, v25
  2c30: v_cvt_i32_f32_e32 v24, v24
  2c34: s_lshr_b32 s2, s2, s3
  2c38: v_cvt_u32_f32_e32 v20, v20
  2c3c: v_cvt_f32_i32_e32 v16, v16
  2c40: v_cvt_f32_i32_e32 v26, v25
  2c44: v_mul_lo_u32 v43, v24, v25
  2c4c: v_cvt_f32_i32_e32 v27, v24
  2c50: v_mul_legacy_f32_e32 v26, v26, v41
  2c54: v_mul_legacy_f32_e32 v27, v27, v41
  2c58: v_sub_nc_u32_e32 v44, 0, v43
  2c5c: v_mul_legacy_f32_e32 v41, 0x3e93cd3a, v26            ; 0x3e93cd3a=0.2886751f
  2c64: v_mul_legacy_f32_e32 v42, 0x3e800000, v27            ; 0x3e800000=0.25f
  2c6c: v_max_i32_e32 v43, v43, v44
  2c70: v_add_nc_u32_e32 v44, v24, v25
  2c74: v_mad_u32_u24 v25, 0xc083c5, v25, s0
  2c80: v_mad_u32_u24 v24, 0xc083c5, v24, s0
  2c8c: v_fmac_f32_e32 v41, 0x3e13cd3a, v27                  ; 0x3e13cd3a=0.1443376f
  2c94: s_lshr_b32 s0, s5, 30
  2c98: v_sub_nc_u32_e32 v45, 0, v44
  2c9c: s_or_b32 s0, s0, s1
  2ca0: v_mad_u32_u24 v25, 0xc083c5, v24, v25
  2cac: s_and_b32 s1, s0, 0xffff
  2cb4: s_bfe_u32 s0, s7, 0x40010
  2cbc: v_max_i32_e32 v44, v44, v45
  2cc0: v_mov_b32_e32 v45, v29
  2cc4: v_mad_u32_u24 v24, 0xc083c5, v25, v24
  2cd0: s_add_i32 s1, s1, 1
  2cd4: s_add_i32 s0, s0, 1
  2cd8: v_add_nc_u32_e32 v43, v44, v43
  2cdc: v_fmac_f32_e32 v45, 0xbe93cd3a, v26                  ; 0xbe93cd3a=-0.2886751f
  2ce4: v_mov_b32_e32 v26, v28
  2ce8: s_lshr_b32 s1, s1, s3
  2cec: v_cvt_f32_i32_e32 v43, v43
  2cf0: v_fmac_f32_e32 v45, 0xbe13cd3a, v27                  ; 0xbe13cd3a=-0.1443376f
  2cf8: v_fmac_f32_e32 v26, 0xbe800000, v27                  ; 0xbe800000=-0.25f
  2d00: v_add_f32_e32 v43, 0x40490fdb, v43                   ; 0x40490fdb=3.141593f
  2d08: v_mul_legacy_f32_e32 v44, 0.15915494, v43
  2d0c: v_trunc_f32_e32 v44, v44
  2d10: v_fma_f32 v43, v43, 0.15915494, -v44
  2d18: v_sin_f32_e32 v44, v43
  2d1c: v_cos_f32_e32 v43, v43
  2d20: v_mul_legacy_f32_e32 v27, v44, v26
  2d24: v_mul_legacy_f32_e32 v44, v44, v45
  2d28: v_fma_f32 v27, v43, v45, -v27
  2d30: v_fmac_f32_e32 v44, v43, v26
  2d34: v_lshrrev_b32_e32 v26, 12, v25
  2d38: v_fmac_f32_e32 v41, v27, v14
  2d3c: v_lshrrev_b32_e32 v27, 12, v24
  2d40: v_xor_b32_e32 v25, v26, v25
  2d44: v_fmac_f32_e32 v42, v44, v15
  2d48: v_cvt_f32_ubyte0_e32 v26, s0
  2d4c: v_xor_b32_e32 v24, v27, v24
  2d50: v_mad_u32_u24 v24, 0xc083c5, v24, v25
  2d5c: v_lshrrev_b32_e32 v25, 12, v24
  2d60: v_and_b32_e32 v24, 0xffffff, v24
  2d68: v_xor_b32_e32 v24, v24, v25
  2d6c: v_cvt_f32_i32_e32 v25, s2
  2d70: v_cvt_f32_u32_e32 v24, v24
  2d74: v_mul_legacy_f32_e32 v43, v40, v25
  2d78: v_mul_legacy_f32_e32 v25, v39, v25
  2d7c: v_fmac_f32_e32 v41, 0x33800000, v24                  ; 0x33800000=f16(0,0.23438)
  2d84: v_fmac_f32_e32 v42, 0x33800000, v24                  ; 0x33800000=f16(0,0.23438)
  2d8c: v_cvt_f32_i32_e32 v24, s1
  2d90: v_mul_legacy_f32_e32 v43, v43, v43
  2d94: v_mul_legacy_f32_e32 v25, v25, v25
  2d98: v_mul_legacy_f32_e32 v27, v37, v24
  2d9c: v_mul_legacy_f32_e32 v24, v36, v24
  2da0: v_fmac_f32_e32 v43, v27, v27
  2da4: v_fmac_f32_e32 v25, v24, v24
  2da8: v_max_f32_e32 v24, v25, v43
  2dac: v_add_f32_e32 v25, -1.0, v26
  2db0: v_lshrrev_b32_e32 v43, s36, v20
  2db4: v_and_b32_e32 v20, s37, v20
  2db8: v_log_f32_e64 v24, v24 div:2
  2dc0: v_cvt_f32_u32_e32 v43, v43
  2dc4: v_cvt_f32_u32_e32 v20, v20
  2dc8: v_max_f32_e32 v24, 0, v24
  2dcc: v_med3_f32 v26, v24, 0, v25
  2dd4: v_cvt_u32_f32_e32 v24, v26
  2dd8: image_get_resinfo v[24:25], v24, s[4:11] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  2de0: s_waitcnt vmcnt(0)
  2de4: v_cvt_f32_i32_e32 v24, v24
  2de8: v_cvt_f32_i32_e32 v25, v25
  2dec: v_rcp_iflag_f32_e32 v24, v24
  2df0: v_rcp_iflag_f32_e64 v25, v25 div:2
  2df8: v_mul_legacy_f32_e32 v27, 0.5, v24
  2dfc: v_fmac_f32_e32 v27, v31, v20
  2e00: v_fract_f32_e32 v20, v41
  2e04: v_fract_f32_e32 v41, v42
  2e08: v_fma_f32 v42, -0.5, v24, v31
  2e10: v_fmac_f32_e32 v42, -0.5, v24
  2e14: v_fma_f32 v24, -2.0, v25, v33
  2e1c: v_fmac_f32_e32 v25, v33, v43
  2e20: v_fmac_f32_e32 v27, v20, v42
  2e24: v_fmac_f32_e32 v25, v41, v24
  2e28: image_sample_l v[24:27], [v27,v25,v26], s[4:11], s[32:35] dmask:0xf dim:SQ_RSRC_IMG_2D
  2e34: s_and_saveexec_b64 s[0:1], vcc
  2e38: v_sub_nc_u32_e32 v20, 1, v30
  2e3c: v_mov_b32_e32 v9, v30
  2e40: v_mov_b32_e32 v30, v20
  2e44: s_andn2_b64 exec, s[0:1], exec
  2e48: v_rcp_f32_e32 v20, v38
  2e4c: v_mul_legacy_f32_e32 v20, v32, v20
  2e50: v_sub_nc_u32_e32 v32, 1, v30
  2e54: v_cmp_gt_f32_e32 vcc, v9, v20
  2e58: v_cndmask_b32_e32 v9, v30, v32, vcc
  2e5c: s_mov_b64 exec, s[0:1]
  2e60: s_bfe_u32 s0, s58, 0x10000e
  2e68: s_lshl_b32 s1, s58, 2
  2e6c: s_lshr_b32 s2, s57, 30
  2e70: s_add_i32 s3, s0, 1
  2e74: s_bfe_u32 s0, s59, 0x4000c
  2e7c: s_or_b32 s1, s2, s1
  2e80: s_lshr_b32 s2, s3, s0
  2e84: s_and_b32 s1, s1, 0xffff
  2e8c: v_cvt_f32_i32_e32 v20, s2
  2e90: s_add_i32 s1, s1, 1
  2e94: v_cvt_f32_i32_e32 v9, v9
  2e98: s_lshr_b32 s0, s1, s0
  2e9c: v_cvt_f32_i32_e32 v30, v30
  2ea0: v_cvt_f32_i32_e32 v32, s0
  2ea4: v_mul_legacy_f32_e32 v38, v39, v20
  2ea8: v_mul_legacy_f32_e32 v20, v40, v20
  2eac: s_bfe_u32 s0, s59, 0x40010
  2eb4: v_add_f32_e32 v30, v34, v30
  2eb8: v_mul_legacy_f32_e32 v37, v37, v32
  2ebc: v_mul_legacy_f32_e32 v32, v36, v32
  2ec0: v_mul_legacy_f32_e32 v20, v20, v20
  2ec4: v_mul_legacy_f32_e32 v36, v38, v38
  2ec8: s_add_i32 s0, s0, 1
  2ecc: v_add_f32_e32 v9, v35, v9
  2ed0: v_cvt_i32_f32_e32 v30, v30
  2ed4: v_fmac_f32_e32 v20, v37, v37
  2ed8: v_fmac_f32_e32 v36, v32, v32
  2edc: v_cvt_f32_ubyte0_e32 v32, s0
  2ee0: v_cvt_i32_f32_e32 v9, v9
  2ee4: s_mov_b32 s0, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  2eec: v_rcp_f32_e32 v8, v8
  2ef0: v_max_f32_e32 v20, v36, v20
  2ef4: v_add_f32_e32 v32, -1.0, v32
  2ef8: v_add_nc_u32_e32 v34, v9, v30
  2efc: v_cvt_u32_f32_e32 v16, v16
  2f00: v_cmp_lg_f32_e32 vcc, 1.0, v13
  2f04: v_log_f32_e64 v20, v20 div:2
  2f0c: s_buffer_load_dword s4, s[28:31], 0x620
  2f14: v_sub_nc_u32_e32 v35, 0, v34
  2f18: s_buffer_load_dwordx2 s[2:3], s[28:31], 0x6c0
  2f20: v_max_i32_e32 v34, v34, v35
  2f24: v_mad_u32_u24 v35, 0xc083c5, v30, s0
  2f30: v_max_f32_e32 v20, 0, v20
  2f34: v_med3_f32 v20, v20, 0, v32
  2f3c: v_cvt_u32_f32_e32 v32, v20
  2f40: image_get_resinfo v[36:37], v32, s[56:63] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  2f48: v_mul_lo_u32 v32, v9, v30
  2f50: v_cvt_f32_i32_e32 v30, v30
  2f54: v_mul_legacy_f32_e32 v30, v30, v8
  2f58: v_sub_nc_u32_e32 v38, 0, v32
  2f5c: v_fmac_f32_e32 v29, 0xbe93cd3a, v30                  ; 0xbe93cd3a=-0.2886751f
  2f64: v_mul_legacy_f32_e32 v30, 0x3e93cd3a, v30            ; 0x3e93cd3a=0.2886751f
  2f6c: v_max_i32_e32 v32, v32, v38
  2f70: v_add_nc_u32_e32 v32, v34, v32
  2f74: v_mad_u32_u24 v34, 0xc083c5, v9, s0
  2f80: v_cvt_f32_i32_e32 v9, v9
  2f84: v_cvt_f32_i32_e32 v32, v32
  2f88: v_mad_u32_u24 v35, 0xc083c5, v34, v35
  2f94: v_mul_legacy_f32_e32 v8, v9, v8
  2f98: v_add_f32_e32 v32, 0x40490fdb, v32                   ; 0x40490fdb=3.141593f
  2fa0: v_mad_u32_u24 v34, 0xc083c5, v35, v34
  2fac: v_lshrrev_b32_e32 v39, 12, v35
  2fb0: v_fmac_f32_e32 v29, 0xbe13cd3a, v8                   ; 0xbe13cd3a=-0.1443376f
  2fb8: v_fmac_f32_e32 v28, 0xbe800000, v8                   ; 0xbe800000=-0.25f
  2fc0: v_mul_legacy_f32_e32 v38, 0.15915494, v32
  2fc4: v_lshrrev_b32_e32 v40, 12, v34
  2fc8: v_xor_b32_e32 v9, v39, v35
  2fcc: v_fmac_f32_e32 v30, 0x3e13cd3a, v8                   ; 0x3e13cd3a=0.1443376f
  2fd4: v_mul_legacy_f32_e32 v8, 0x3e800000, v8              ; 0x3e800000=0.25f
  2fdc: v_trunc_f32_e32 v38, v38
  2fe0: v_xor_b32_e32 v34, v40, v34
  2fe4: v_fma_f32 v32, v32, 0.15915494, -v38
  2fec: v_mad_u32_u24 v9, 0xc083c5, v34, v9
  2ff8: v_sin_f32_e32 v35, v32
  2ffc: v_and_b32_e32 v34, 0xffffff, v9
  3004: v_lshrrev_b32_e32 v9, 12, v9
  3008: v_cos_f32_e32 v32, v32
  300c: v_xor_b32_e32 v9, v34, v9
  3010: v_mul_legacy_f32_e32 v39, v35, v29
  3014: v_mul_legacy_f32_e32 v38, v35, v28
  3018: v_cvt_f32_u32_e32 v9, v9
  301c: v_fmac_f32_e32 v39, v32, v28
  3020: v_fma_f32 v28, v32, v29, -v38
  3028: v_fmac_f32_e32 v8, v39, v15
  302c: v_fmac_f32_e32 v30, v28, v14
  3030: v_fmac_f32_e32 v8, 0x33800000, v9                    ; 0x33800000=f16(0,0.23438)
  3038: v_fmac_f32_e32 v30, 0x33800000, v9                   ; 0x33800000=f16(0,0.23438)
  3040: v_fract_f32_e32 v8, v8
  3044: s_waitcnt vmcnt(0)
  3048: v_cvt_f32_i32_e32 v34, v36
  304c: v_cvt_f32_i32_e32 v29, v37
  3050: v_lshrrev_b32_e32 v36, s36, v16
  3054: v_and_b32_e32 v16, s37, v16
  3058: v_rcp_iflag_f32_e64 v14, v34 div:2
  3060: v_rcp_iflag_f32_e64 v15, v29 div:2
  3068: v_cvt_f32_u32_e32 v28, v36
  306c: v_cvt_f32_u32_e32 v16, v16
  3070: ds_swizzle_b32 v29, v2 offset:swizzle(QUAD_PERM,0,0,0,0)
  3078: v_fma_f32 v16, v31, v16, v14
  3080: v_fma_f32 v9, v33, v28, v15
  3088: v_fmac_f32_e32 v33, -2.0, v15
  308c: v_fmac_f32_e32 v31, -2.0, v14
  3090: v_fract_f32_e32 v28, v30
  3094: ds_swizzle_b32 v14, v3 offset:swizzle(QUAD_PERM,2,2,2,2)
  309c: ds_swizzle_b32 v15, v3 offset:swizzle(QUAD_PERM,0,0,0,0)
  30a4: v_fmac_f32_e32 v9, v8, v33
  30a8: ds_swizzle_b32 v3, v3 offset:swizzle(QUAD_PERM,1,1,1,1)
  30b0: v_fmac_f32_e32 v16, v28, v31
  30b4: ds_swizzle_b32 v28, v2 offset:swizzle(QUAD_PERM,2,2,2,2)
  30bc: ds_swizzle_b32 v2, v2 offset:swizzle(QUAD_PERM,1,1,1,1)
  30c4: image_sample_l v[8:9], [v16,v9,v20], s[56:63], s[32:35] dmask:0x3 dim:SQ_RSRC_IMG_2D
  30d0: ds_swizzle_b32 v16, v4 offset:swizzle(QUAD_PERM,2,2,2,2)
  30d8: ds_swizzle_b32 v20, v4 offset:swizzle(QUAD_PERM,1,1,1,1)
  30e0: ds_swizzle_b32 v4, v4 offset:swizzle(QUAD_PERM,0,0,0,0)
  30e8: s_waitcnt lgkmcnt(0)
  30ec: v_sub_f32_e32 v14, v14, v15
  30f0: v_sub_f32_e32 v3, v3, v15
  30f4: v_sub_f32_e32 v28, v28, v29
  30f8: v_sub_f32_e32 v2, v2, v29
  30fc: v_mul_legacy_f32_e32 v30, v28, v6
  3100: v_sub_f32_e32 v20, v20, v4
  3104: v_sub_f32_e32 v4, v16, v4
  3108: v_mul_legacy_f32_e32 v16, v14, v5
  310c: v_fma_f32 v14, v14, v18, -v30
  3114: v_fma_f32 v15, v4, v6, -v16
  311c: v_mul_legacy_f32_e32 v16, v20, v6
  3120: v_mul_legacy_f32_e32 v4, v4, v18
  3124: v_mul_legacy_f32_e32 v29, v15, v22
  3128: v_fma_f32 v16, v3, v5, -v16
  3130: v_mul_legacy_f32_e32 v3, v3, v18
  3134: v_mul_legacy_f32_e32 v15, v15, v23
  3138: v_fma_f32 v4, v28, v5, -v4
  3140: v_fmac_f32_e32 v29, v16, v19
  3144: v_fma_f32 v3, v2, v6, -v3
  314c: v_mul_legacy_f32_e32 v2, v2, v5
  3150: v_fmac_f32_e32 v15, v16, v21
  3154: v_mul_legacy_f32_e32 v16, v14, v23
  3158: v_mul_legacy_f32_e32 v14, v14, v22
  315c: v_fma_f32 v2, v20, v18, -v2
  3164: v_mul_legacy_f32_e32 v20, v29, v29
  3168: v_fmac_f32_e32 v16, v3, v21
  316c: v_fmac_f32_e32 v14, v3, v19
  3170: v_mul_legacy_f32_e32 v3, v4, v22
  3174: v_mul_legacy_f32_e32 v4, v4, v23
  3178: v_mul_legacy_f32_e32 v22, v15, v15
  317c: v_fmac_f32_e32 v20, v14, v14
  3180: v_fmac_f32_e32 v3, v2, v19
  3184: v_fmac_f32_e32 v4, v2, v21
  3188: v_fmac_f32_e32 v22, v16, v16
  318c: v_fmac_f32_e32 v20, v3, v3
  3190: v_fmac_f32_e32 v22, v4, v4
  3194: v_max_f32_e32 v2, v20, v22
  3198: v_rsq_f32_e32 v2, v2
  319c: v_cmp_class_f32_e64 s[0:1], v2, 0x204
  31a8: v_cndmask_b32_e64 v2, v2, 0, s[0:1]
  31b0: v_mul_legacy_f32_e32 v15, v2, v15
  31b4: v_mul_legacy_f32_e32 v16, v2, v16
  31b8: v_mul_legacy_f32_e32 v20, v2, v29
  31bc: v_mul_legacy_f32_e32 v4, v2, v4
  31c0: v_mul_legacy_f32_e32 v14, v2, v14
  31c4: v_mul_legacy_f32_e32 v21, v35, v15
  31c8: v_mul_legacy_f32_e32 v23, v35, v16
  31cc: v_mul_legacy_f32_e32 v2, v2, v3
  31d0: v_fma_f32 v21, v20, v32, -v21
  31d8: v_mul_legacy_f32_e32 v20, v20, v35
  31dc: v_fma_f32 v3, v14, v32, -v23
  31e4: v_mul_legacy_f32_e32 v14, v14, v35
  31e8: v_fmac_f32_e32 v20, v32, v15
  31ec: v_mul_legacy_f32_e32 v15, v35, v4
  31f0: v_fmac_f32_e32 v14, v32, v16
  31f4: v_fma_f32 v15, v2, v32, -v15
  31fc: v_mul_legacy_f32_e32 v2, v2, v35
  3200: v_fmac_f32_e32 v2, v32, v4
  3204: s_waitcnt vmcnt(0)
  3208: v_fma_f32 v9, v9, 2.0, -1.0
  3210: v_fma_f32 v8, v8, 2.0, -1.0
  3218: v_fma_f32 v19, -v9, v9, 1.0
  3220: v_mul_legacy_f32_e32 v22, v8, v13
  3224: v_fmac_f32_e64 v19, -v8, v8
  322c: v_cndmask_b32_e32 v8, v8, v22, vcc
  3230: v_mul_legacy_f32_e32 v22, v9, v13
  3234: v_max_f32_e32 v19, 0x38d1b717, v19                   ; 0x38d1b717=0.0001f
  323c: v_mul_legacy_f32_e32 v3, v3, v8
  3240: v_cndmask_b32_e32 v9, v9, v22, vcc
  3244: v_mul_legacy_f32_e32 v4, v15, v8
  3248: v_sqrt_f32_e32 v13, v19
  324c: v_mul_legacy_f32_e32 v19, v21, v8
  3250: v_fmac_f32_e32 v3, v9, v14
  3254: v_fmac_f32_e32 v4, v9, v2
  3258: v_fmac_f32_e32 v19, v9, v20
  325c: v_fmac_f32_e32 v3, v13, v5
  3260: v_fmac_f32_e32 v19, v13, v18
  3264: v_fmac_f32_e32 v4, v13, v6
  3268: v_sub_f32_e64 v18, s3, s2
  3270: v_mul_legacy_f32_e32 v2, v19, v19
  3274: v_rcp_f32_e32 v18, v18
  3278: v_fmac_f32_e32 v2, v3, v3
  327c: v_fmac_f32_e32 v2, v4, v4
  3280: v_rsq_f32_e32 v2, v2
  3284: v_mul_legacy_f32_e32 v5, v2, v19
  3288: v_mul_legacy_f32_e32 v3, v2, v3
  328c: v_mul_legacy_f32_e32 v2, v2, v4
  3290: ds_swizzle_b32 v23, v5 offset:swizzle(QUAD_PERM,2,2,2,2)
  3298: v_add_f32_e64 v15, |v5|, |v3|
  32a0: ds_swizzle_b32 v19, v5 offset:swizzle(QUAD_PERM,1,1,1,1)
  32a8: ds_swizzle_b32 v14, v3 offset:swizzle(QUAD_PERM,2,2,2,2)
  32b0: ds_swizzle_b32 v16, v2 offset:swizzle(QUAD_PERM,1,1,1,1)
  32b8: v_add_f32_e64 v4, v15, |v2|
  32c0: v_rcp_f32_e32 v4, v4
  32c4: v_mul_legacy_f32_e32 v6, v3, v4
  32c8: v_mul_legacy_f32_e32 v8, v5, v4
  32cc: v_mul_legacy_f32_e64 v9, v2, -v4 clamp
  32d4: v_cmp_le_f32_e64 s[0:1], 0, v6
  32dc: v_cmp_le_f32_e32 vcc, 0, v8
  32e0: v_cndmask_b32_e64 v6, -v9, v9, s[0:1]
  32e8: v_cndmask_b32_e64 v15, -v9, v9, vcc
  32f0: s_mov_b32 s0, 0x44fff000                             ; 0x44fff000=2047.5f
  32f8: v_fmac_f32_e32 v6, v3, v4
  32fc: v_fmac_f32_e32 v15, v5, v4
  3300: ds_swizzle_b32 v5, v5 offset:swizzle(QUAD_PERM,0,0,0,0)
  3308: v_fma_f32 v4, 0x44fff000, v6, s0                     ; 0x44fff000=2047.5f
  3314: v_fma_f32 v6, 0x44fff000, v15, s0                    ; 0x44fff000=2047.5f
  3320: v_cmp_class_f32_e64 s[0:1], v18, 0x204
  332c: v_cvt_u32_f32_e32 v4, v4
  3330: v_cvt_u32_f32_e32 v6, v6
  3334: v_lshl_or_b32 v6, v6, 12, v4
  333c: v_cvt_f32_ubyte0_e32 v4, v4
  3340: v_cvt_f32_ubyte1_e32 v8, v6
  3344: v_cvt_f32_ubyte2_e32 v6, v6
  3348: v_cvt_u32_f32_e32 v4, v4
  334c: s_waitcnt lgkmcnt(0)
  3350: v_sub_f32_e32 v13, v19, v5
  3354: v_sub_f32_e32 v5, v23, v5
  3358: v_cvt_u32_f32_e32 v15, v8
  335c: v_cvt_u32_f32_e32 v6, v6
  3360: ds_swizzle_b32 v8, v3 offset:swizzle(QUAD_PERM,1,1,1,1)
  3368: ds_swizzle_b32 v3, v3 offset:swizzle(QUAD_PERM,0,0,0,0)
  3370: v_mul_legacy_f32_e32 v5, v5, v5
  3374: v_lshl_or_b32 v4, v15, 8, v4
  337c: ds_swizzle_b32 v15, v2 offset:swizzle(QUAD_PERM,2,2,2,2)
  3384: ds_swizzle_b32 v2, v2 offset:swizzle(QUAD_PERM,0,0,0,0)
  338c: v_lshl_or_b32 v6, v6, 16, v4
  3394: v_and_b32_e32 v4, 0xfff, v4
  339c: v_bfe_u32 v6, v6, 12, 12
  33a4: v_cvt_f32_u32_e32 v4, v4
  33a8: v_cvt_f32_u32_e32 v6, v6
  33ac: v_fma_f32 v4, 0x3a000801, v4, -1.0                   ; 0x3a000801=0.0004884005f
  33b8: s_waitcnt lgkmcnt(2)
  33bc: v_sub_f32_e32 v14, v14, v3
  33c0: v_sub_f32_e32 v3, v8, v3
  33c4: v_fma_f32 v6, 0x3a000801, v6, -1.0                   ; 0x3a000801=0.0004884005f
  33d0: v_sub_f32_e64 v9, 1.0, |v4|
  33d8: v_mul_legacy_f32_e32 v8, v13, v13
  33dc: s_waitcnt lgkmcnt(0)
  33e0: v_sub_f32_e32 v13, v16, v2
  33e4: v_sub_f32_e32 v2, v15, v2
  33e8: v_fmac_f32_e32 v5, v14, v14
  33ec: v_sub_f32_e64 v23, v9, |v6|
  33f4: v_fmac_f32_e32 v8, v3, v3
  33f8: v_cmp_le_f32_e32 vcc, 0, v6
  33fc: v_max3_f32 v14, v24, v25, v26
  3404: v_and_b32_e32 v15, 0x7fffffff, v18
  340c: v_max_f32_e64 v3, -v23, -v23 clamp
  3414: v_fmac_f32_e32 v8, v13, v13
  3418: v_fmac_f32_e32 v5, v2, v2
  341c: v_subrev_f32_e32 v13, s2, v14
  3420: v_cndmask_b32_e64 v14, v18, v15, s[0:1]
  3428: v_cndmask_b32_e64 v19, v3, -v3, vcc
  3430: v_cmp_le_f32_e32 vcc, 0, v4
  3434: v_add_f32_e32 v5, v5, v8
  3438: s_mov_b32 s0, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  3440: v_add_f32_e64 v8, s4, 1.0
  3448: v_add_f32_e32 v2, v19, v6
  344c: v_cndmask_b32_e64 v3, v3, -v3, vcc
  3454: v_mul_legacy_f32_e32 v5, 0.15915494, v5
  3458: v_fma_f32 v6, 0x3d23d70a, v12, s0 clamp              ; 0x3d23d70a=0.04f
  3464: v_mul_legacy_f32_e64 v12, v14, v13 clamp
  346c: v_mul_legacy_f32_e32 v13, v2, v2
  3470: v_add_f32_e32 v3, v3, v4
  3474: v_mul_legacy_f32_e32 v5, v5, v8
  3478: v_mul_legacy_f32_e32 v14, v17, v10
  347c: v_fma_f32 v4, -v12, v6, 1.0
  3484: v_fmac_f32_e32 v13, v3, v3
  3488: v_min_f32_e32 v5, 0x3e3851ec, v5                     ; 0x3e3851ec=0.18f
  3490: v_sqrt_f32_e32 v4, v4
  3494: v_fmac_f32_e32 v13, v23, v23
  3498: v_sqrt_f32_e32 v5, v5
  349c: v_rsq_f32_e32 v6, v13
  34a0: v_sub_f32_e32 v4, 1.0, v4
  34a4: v_mul_legacy_f32_e32 v13, v17, v11
  34a8: v_sqrt_f32_e32 v22, v4
  34ac: v_add_f32_e32 v4, v5, v7
  34b0: v_mul_legacy_f32_e32 v5, 0.5, v23
  34b4: v_mul_legacy_f32_e32 v23, v27, v13
  34b8: v_mul_legacy_f32_e32 v9, 0.5, v6
  34bc: v_sub_f32_e64 v28, 1.0, v4 clamp
  34c4: v_fma_f32 v19, v5, v6, 0.5
  34cc: v_fma_f32 v20, v9, v2, 0.5
  34d4: v_fma_f32 v21, v9, v3, 0.5
L_34dc:
  34dc: s_mov_b64 exec, s[48:49]
  34e0: s_load_dwordx8 s[0:7], s[46:47], 0x100
  34e8: s_mov_b64 s[8:9], exec
  34ec: s_waitcnt lgkmcnt(0)
  34f0: image_load v[4:7], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  34f8: s_waitcnt vmcnt(0)
  34fc: v_mul_legacy_f32_e32 v2, 0x437f0000, v7              ; 0x437f0000=255f
  3504: v_cvt_u32_f32_e32 v2, v2
  3508: v_and_b32_e32 v3, 31, v2
  350c: v_cmpx_lt_f32_e32 0x3d25aee6, v4                     ; 0x3d25aee6=0.04045f
  3514: v_add_f32_e32 v4, 0x3d6147ae, v4                     ; 0x3d6147ae=0.055f
  351c: v_mul_legacy_f32_e32 v4, 0x3f72a76f, v4              ; 0x3f72a76f=0.9478673f
  3524: v_log_f32_e32 v4, v4
  3528: v_mul_legacy_f32_e32 v4, 0x4019999a, v4              ; 0x4019999a=2.4f
  3530: v_exp_f32_e32 v18, v4
  3534: s_andn2_b64 exec, s[8:9], exec
  3538: v_mul_legacy_f32_e32 v18, 0x3d9e8391, v4             ; 0x3d9e8391=0.07739938f
  3540: s_mov_b64 exec, s[8:9]
  3544: s_mov_b64 s[8:9], exec
  3548: v_cmpx_lt_f32_e32 0x3d25aee6, v5                     ; 0x3d25aee6=0.04045f
  3550: v_add_f32_e32 v5, 0x3d6147ae, v5                     ; 0x3d6147ae=0.055f
  3558: v_mul_legacy_f32_e32 v5, 0x3f72a76f, v5              ; 0x3f72a76f=0.9478673f
  3560: v_log_f32_e32 v5, v5
  3564: v_mul_legacy_f32_e32 v5, 0x4019999a, v5              ; 0x4019999a=2.4f
  356c: v_exp_f32_e32 v12, v5
  3570: s_andn2_b64 exec, s[8:9], exec
  3574: v_mul_legacy_f32_e32 v12, 0x3d9e8391, v5             ; 0x3d9e8391=0.07739938f
  357c: s_mov_b64 exec, s[8:9]
  3580: s_mov_b64 s[8:9], exec
  3584: v_cmpx_lt_f32_e32 0x3d25aee6, v6                     ; 0x3d25aee6=0.04045f
  358c: v_add_f32_e32 v6, 0x3d6147ae, v6                     ; 0x3d6147ae=0.055f
  3594: v_mul_legacy_f32_e32 v6, 0x3f72a76f, v6              ; 0x3f72a76f=0.9478673f
  359c: v_log_f32_e32 v6, v6
  35a0: v_mul_legacy_f32_e32 v6, 0x4019999a, v6              ; 0x4019999a=2.4f
  35a8: v_exp_f32_e32 v17, v6
  35ac: s_andn2_b64 exec, s[8:9], exec
  35b0: v_mul_legacy_f32_e32 v17, 0x3d9e8391, v6             ; 0x3d9e8391=0.07739938f
  35b8: s_mov_b64 exec, s[8:9]
  35bc: v_sub_f32_e32 v8, v24, v18
  35c0: v_sub_f32_e32 v9, v25, v12
  35c4: v_sub_f32_e32 v10, v26, v17
  35c8: s_mov_b64 s[8:9], exec
  35cc: v_fmac_f32_e32 v18, v8, v23
  35d0: v_fmac_f32_e32 v12, v9, v23
  35d4: v_fmac_f32_e32 v17, v10, v23
  35d8: v_cmpx_lt_f32_e32 0x3b4d2e1c, v18                    ; 0x3b4d2e1c=0.0031308f
  35e0: v_log_f32_e32 v4, v18
  35e4: s_mov_b32 s10, 0x3f870a3d                            ; 0x3f870a3d=1.055f
  35ec: v_mul_legacy_f32_e32 v4, 0x3ed55555, v4              ; 0x3ed55555=0.4166667f
  35f4: v_exp_f32_e32 v4, v4
  35f8: v_fma_f32 v4, v4, s10, 0xbd6147ae                    ; 0xbd6147ae=-0.055f
  3604: s_andn2_b64 exec, s[8:9], exec
  3608: v_mul_legacy_f32_e32 v4, 0x414eb852, v18             ; 0x414eb852=12.92f
  3610: s_mov_b64 exec, s[8:9]
  3614: s_mov_b64 s[8:9], exec
  3618: v_cmpx_lt_f32_e32 0x3b4d2e1c, v12                    ; 0x3b4d2e1c=0.0031308f
  3620: v_log_f32_e32 v5, v12
  3624: s_mov_b32 s10, 0x3f870a3d                            ; 0x3f870a3d=1.055f
  362c: v_mul_legacy_f32_e32 v5, 0x3ed55555, v5              ; 0x3ed55555=0.4166667f
  3634: v_exp_f32_e32 v5, v5
  3638: v_fma_f32 v5, v5, s10, 0xbd6147ae                    ; 0xbd6147ae=-0.055f
  3644: s_andn2_b64 exec, s[8:9], exec
  3648: v_mul_legacy_f32_e32 v5, 0x414eb852, v12             ; 0x414eb852=12.92f
  3650: s_mov_b64 exec, s[8:9]
  3654: s_mov_b64 s[8:9], exec
  3658: v_cmpx_lt_f32_e32 0x3b4d2e1c, v17                    ; 0x3b4d2e1c=0.0031308f
  3660: v_log_f32_e32 v6, v17
  3664: s_mov_b32 s10, 0x3f870a3d                            ; 0x3f870a3d=1.055f
  366c: v_mul_legacy_f32_e32 v6, 0x3ed55555, v6              ; 0x3ed55555=0.4166667f
  3674: v_exp_f32_e32 v6, v6
  3678: v_fma_f32 v6, v6, s10, 0xbd6147ae                    ; 0xbd6147ae=-0.055f
  3684: s_andn2_b64 exec, s[8:9], exec
  3688: v_mul_legacy_f32_e32 v6, 0x414eb852, v17             ; 0x414eb852=12.92f
  3690: s_mov_b64 exec, s[8:9]
  3694: s_and_saveexec_b64 s[16:17], s[44:45]
  3698: s_cbranch_execz 12                                   ; -> L_36cc
  369c: s_load_dwordx8 s[8:15], s[46:47], 0xe0
  36a4: image_store v[4:7], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  36ac: s_waitcnt lgkmcnt(0)
  36b0: image_load v[9:12], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  36b8: s_waitcnt vmcnt(0)
  36bc: v_sub_f32_e32 v8, v28, v9
  36c0: v_fmac_f32_e32 v9, v8, v23
  36c4: image_store v[9:12], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_36cc:
  36cc: s_mov_b64 exec, s[16:17]
  36d0: v_mov_b32_e32 v4, 0
  36d4: s_mov_b64 s[8:9], exec
  36d8: v_cmpx_ne_u32_e32 0, v3
  36dc: s_cbranch_execz 0x81                                 ; -> L_38e4
  36e0: v_mov_b32_e32 v4, 1
  36e4: s_mov_b64 s[10:11], exec
  36e8: v_cmpx_ne_u32_e32 1, v3
  36ec: s_cbranch_execz 0x7d                                 ; -> L_38e4
  36f0: v_mov_b32_e32 v4, 4
  36f4: s_mov_b64 s[12:13], exec
  36f8: v_cmpx_ne_u32_e32 2, v3
  36fc: s_cbranch_execz 0x79                                 ; -> L_38e4
  3700: v_mov_b32_e32 v4, 2
  3704: s_mov_b64 s[14:15], exec
  3708: v_cmpx_ne_u32_e32 3, v3
  370c: s_cbranch_execz 0x75                                 ; -> L_38e4
  3710: v_mov_b32_e32 v4, 64
  3714: s_mov_b64 s[16:17], exec
  3718: v_cmpx_ne_u32_e32 4, v3
  371c: s_cbranch_execz 0x71                                 ; -> L_38e4
  3720: v_mov_b32_e32 v4, 16
  3724: s_mov_b64 s[18:19], exec
  3728: v_cmpx_ne_u32_e32 5, v3
  372c: s_cbranch_execz 0x6d                                 ; -> L_38e4
  3730: v_mov_b32_e32 v4, 0x80
  3738: s_mov_b64 s[20:21], exec
  373c: v_cmpx_ne_u32_e32 6, v3
  3740: s_cbranch_execz 0x68                                 ; -> L_38e4
  3744: v_mov_b32_e32 v4, 8
  3748: s_mov_b64 s[22:23], exec
  374c: v_cmpx_ne_u32_e32 7, v3
  3750: s_cbranch_execz 0x64                                 ; -> L_38e4
  3754: v_mov_b32_e32 v4, 0x1000
  375c: s_mov_b64 s[24:25], exec
  3760: v_cmpx_ne_u32_e32 8, v3
  3764: s_cbranch_execz 95                                   ; -> L_38e4
  3768: v_mov_b32_e32 v4, 0x200
  3770: s_mov_b64 s[26:27], exec
  3774: v_cmpx_ne_u32_e32 9, v3
  3778: s_cbranch_execz 90                                   ; -> L_38e4
  377c: v_mov_b32_e32 v4, 0x4000
  3784: s_mov_b64 s[28:29], exec
  3788: v_cmpx_ne_u32_e32 10, v3
  378c: s_cbranch_execz 85                                   ; -> L_38e4
  3790: v_mov_b32_e32 v4, 0x8000
  3798: s_mov_b64 s[30:31], exec
  379c: v_cmpx_ne_u32_e32 11, v3
  37a0: s_cbranch_execz 80                                   ; -> L_38e4
  37a4: v_mov_b32_e32 v4, 0x18000
  37ac: s_mov_b64 s[32:33], exec
  37b0: v_cmpx_ne_u32_e32 12, v3
  37b4: s_cbranch_execz 75                                   ; -> L_38e4
  37b8: v_mov_b32_e32 v4, 0x40000
  37c0: s_mov_b64 s[34:35], exec
  37c4: v_cmpx_ne_u32_e32 28, v3
  37c8: s_cbranch_execz 70                                   ; -> L_38e4
  37cc: v_mov_b32_e32 v4, 0x2020
  37d4: s_mov_b64 s[36:37], exec
  37d8: v_cmpx_ne_u32_e32 29, v3
  37dc: s_cbranch_execz 65                                   ; -> L_38e4
  37e0: v_mov_b32_e32 v4, 5
  37e4: s_mov_b64 s[38:39], exec
  37e8: v_cmpx_ne_u32_e32 13, v3
  37ec: s_cbranch_execz 61                                   ; -> L_38e4
  37f0: v_mov_b32_e32 v4, 0x8001
  37f8: s_mov_b64 s[40:41], exec
  37fc: v_cmpx_ne_u32_e32 14, v3
  3800: s_cbranch_execz 56                                   ; -> L_38e4
  3804: v_mov_b32_e32 v4, 0x18001
  380c: s_mov_b64 s[42:43], exec
  3810: v_cmpx_ne_u32_e32 15, v3
  3814: s_cbranch_execz 51                                   ; -> L_38e4
  3818: v_mov_b32_e32 v4, 3
  381c: s_mov_b64 s[48:49], exec
  3820: v_cmpx_ne_u32_e32 16, v3
  3824: s_cbranch_execz 47                                   ; -> L_38e4
  3828: v_mov_b32_e32 v4, 0x1001
  3830: s_mov_b64 s[50:51], exec
  3834: v_cmpx_ne_u32_e32 17, v3
  3838: s_cbranch_execz 42                                   ; -> L_38e4
  383c: v_mov_b32_e32 v4, 12
  3840: s_mov_b64 s[52:53], exec
  3844: v_cmpx_ne_u32_e32 18, v3
  3848: s_cbranch_execz 38                                   ; -> L_38e4
  384c: v_mov_b32_e32 v4, 44
  3850: s_mov_b64 s[54:55], exec
  3854: v_cmpx_ne_u32_e32 19, v3
  3858: s_cbranch_execz 34                                   ; -> L_38e4
  385c: v_mov_b32_e32 v4, 10
  3860: s_mov_b64 s[56:57], exec
  3864: v_cmpx_ne_u32_e32 20, v3
  3868: s_cbranch_execz 30                                   ; -> L_38e4
  386c: v_mov_b32_e32 v4, 0x422
  3874: s_mov_b64 s[58:59], exec
  3878: v_cmpx_ne_u32_e32 21, v3
  387c: s_cbranch_execz 25                                   ; -> L_38e4
  3880: v_mov_b32_e32 v4, 0x622
  3888: s_mov_b64 s[60:61], exec
  388c: v_cmpx_ne_u32_e32 22, v3
  3890: s_cbranch_execz 20                                   ; -> L_38e4
  3894: v_mov_b32_e32 v4, 0x240
  389c: s_mov_b64 s[62:63], exec
  38a0: v_cmpx_ne_u32_e32 23, v3
  38a4: s_cbranch_execz 15                                   ; -> L_38e4
  38a8: v_mov_b32_e32 v4, 0x8040
  38b0: s_mov_b64 s[64:65], exec
  38b4: v_cmpx_ne_u32_e32 24, v3
  38b8: v_mov_b32_e32 v4, 0x8200
  38c0: s_mov_b64 s[66:67], exec
  38c4: v_cmpx_ne_u32_e32 25, v3
  38c8: v_cmp_eq_u32_e32 vcc, 27, v3
  38cc: v_cndmask_b32_e64 v4, 0, 0x21010, vcc
  38d8: v_cmp_ne_u32_e32 vcc, 26, v3
  38dc: v_cndmask_b32_e32 v4, 0x21000, v4, vcc
L_38e4:
  38e4: s_mov_b64 exec, s[8:9]
  38e8: s_load_dwordx8 s[8:15], s[46:47], 0xa0
  38f0: v_and_b32_e32 v9, 0x400, v4
  38f8: s_mov_b64 s[16:17], exec
  38fc: s_waitcnt lgkmcnt(0)
  3900: image_load v[15:18], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3908: v_cmpx_eq_u32_e32 0, v9
  390c: s_cbranch_execz 33                                   ; -> L_3994
  3910: v_and_b32_e32 v4, 44, v4
  3914: s_mov_b64 s[18:19], exec
  3918: v_cmpx_eq_u32_e32 44, v4
  391c: s_cbranch_execz 16                                   ; -> L_3960
  3920: v_mov_b32_e32 v4, v22
  3924: s_waitcnt vmcnt(0)
  3928: v_fma_f32 v9, -v15, v15, 2.0
  3930: v_mul_legacy_f32_e32 v10, v15, v15
  3934: v_mov_b32_e32 v11, v17
  3938: v_fmac_f32_e64 v4, -v10, v9
  3940: v_fma_f32 v9, -v10, v9, 1.0
  3948: v_mov_b32_e32 v10, v16
  394c: v_fmac_f32_e64 v9, -v4, v23
  3954: v_sqrt_f32_e32 v4, v9
  3958: v_sub_f32_e32 v4, 1.0, v4
  395c: v_sqrt_f32_e32 v9, v4
L_3960:
  3960: s_andn2_b64 exec, s[18:19], exec
  3964: s_cbranch_execz 10                                   ; -> L_3990
  3968: s_waitcnt vmcnt(0)
  396c: v_sub_f32_e32 v10, v22, v16
  3970: v_sub_f32_e32 v4, v22, v15
  3974: v_sub_f32_e32 v6, v22, v17
  3978: v_fma_f32 v10, v10, v23, v16
  3980: v_fma_f32 v9, v4, v23, v15
  3988: v_fma_f32 v11, v6, v23, v17
L_3990:
  3990: s_mov_b64 exec, s[18:19]
L_3994:
  3994: s_andn2_b64 exec, s[16:17], exec
  3998: s_cbranch_execz 15                                   ; -> L_39d8
  399c: s_waitcnt vmcnt(0)
  39a0: v_mul_legacy_f32_e32 v4, v15, v15
  39a4: v_fma_f32 v5, -v15, v15, 2.0
  39ac: v_mov_b32_e32 v11, v17
  39b0: v_mov_b32_e32 v10, v16
  39b4: v_fmac_f32_e64 v22, -v4, v5
  39bc: v_fma_f32 v4, -v4, v5, 1.0
  39c4: v_fmac_f32_e64 v4, -v22, v23
  39cc: v_sqrt_f32_e32 v4, v4
  39d0: v_sub_f32_e32 v4, 1.0, v4
  39d4: v_sqrt_f32_e32 v9, v4
L_39d8:
  39d8: s_mov_b64 exec, s[16:17]
  39dc: s_and_saveexec_b64 s[24:25], s[44:45]
  39e0: s_cbranch_execz 37                                   ; -> L_3a78
  39e4: s_load_dwordx8 s[16:23], s[46:47], 0x80
  39ec: s_waitcnt vmcnt(0)
  39f0: v_mov_b32_e32 v12, v18
  39f4: v_sub_f32_e32 v8, 1.0, v14
  39f8: image_store v[9:12], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3a00: s_waitcnt lgkmcnt(0)
  3a04: image_load v[4:7], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3a0c: v_nop
  3a10: s_load_dwordx8 s[8:15], s[46:47], 0xc0
  3a18: s_waitcnt vmcnt(0)
  3a1c: v_sub_f32_e32 v9, v21, v4
  3a20: v_sub_f32_e32 v15, v20, v5
  3a24: v_sub_f32_e32 v11, v19, v6
  3a28: v_mul_legacy_f32_e32 v7, v7, v8
  3a2c: v_sub_f32_e32 v8, 1.0, v13
  3a30: v_fmac_f32_e32 v4, v9, v14
  3a34: v_fmac_f32_e32 v5, v15, v14
  3a38: v_fmac_f32_e32 v6, v11, v14
  3a3c: image_store v[4:7], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3a44: s_waitcnt lgkmcnt(0)
  3a48: image_load v[14:17], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3a50: s_waitcnt vmcnt(0)
  3a54: v_fma_f32 v4, v13, -v14, v14
  3a5c: v_fma_f32 v5, v13, -v15, v15
  3a64: v_fma_f32 v6, v13, -v16, v16
  3a6c: v_mul_legacy_f32_e32 v7, v17, v8
  3a70: image_store v[4:7], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_3a78:
  3a78: s_mov_b64 exec, s[24:25]
  3a7c: s_mov_b64 s[16:17], exec
  3a80: v_cmpx_eq_u32_e32 6, v3
  3a84: s_cbranch_execz 11                                   ; -> L_3ab4
  3a88: s_load_dwordx8 s[8:15], s[46:47], 32
  3a90: s_waitcnt lgkmcnt(0)
  3a94: s_nop 0
  3a98: image_load v3, v[0:1], s[8:15] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  3aa0: s_waitcnt vmcnt(0)
  3aa4: v_and_b32_e32 v3, 7, v3
  3aa8: v_cmp_eq_u32_e32 vcc, 5, v3
  3aac: v_cndmask_b32_e64 v3, 0, 6, vcc
L_3ab4:
  3ab4: s_mov_b64 exec, s[16:17]
  3ab8: s_and_saveexec_b64 s[8:9], s[44:45]
  3abc: s_cbranch_execz 11                                   ; -> L_3aec
  3ac0: image_load v[4:6], v[0:1], s[0:7] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  3ac8: v_and_or_b32 v2, v2, 0xe0, v3
  3ad4: v_cvt_f32_ubyte0_e32 v2, v2
  3ad8: v_mul_legacy_f32_e32 v7, 0x3b808081, v2              ; 0x3b808081=0.003921569f
  3ae0: s_waitcnt vmcnt(0)
  3ae4: image_store v[4:7], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_3aec:
  3aec: s_endpgm
L_3af0:
  3af0: s_branch -3409                                       ; -> L_05b0
  3af4: s_endpgm
