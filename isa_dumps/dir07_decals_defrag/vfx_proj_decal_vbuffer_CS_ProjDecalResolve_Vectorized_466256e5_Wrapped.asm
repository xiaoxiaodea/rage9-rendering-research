; ============================================================================
; SHADER: vfx_proj_decal_vbuffer:CS_ProjDecalResolve_Vectorized_466256e5_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x34c8 (13152B, header) | INSNS: 2540 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (23 entries):
;   sampler root=immediate_sampler slot= 8 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=  8 stride=416 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x060 ( 96) reg=138 stride=60 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x088 (136) reg=256 stride=420 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b8 (184) reg= 15 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c0 (192) reg=254 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f0 (240) reg=  9 stride=8 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x140 (320) reg=252 stride=1472 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x158 (344) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1d8 (472) reg=249 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x250 (592) reg= 70 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x360 (864) reg= 10 stride=12 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 18 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=145 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 29 stride=16 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 26 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 24 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 22 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 23 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 25 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg= 21 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg= 20 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg= 31 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=26 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=25 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=24 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=33 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=8 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=277 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=251 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=75 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=59 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=169 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=29 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=26 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=24 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=22 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=11 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=18 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=145 tbl_off=0x018
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
;   slot= 0 type=sampler_heap   sgpr=s7..s7 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b64 s[58:59], exec
  0008: s_wqm_b64 exec, exec
  000c: s_mov_b32 s56, s5
  0010: s_mov_b32 s57, 0
  0014: s_not_b32 s5, s8
  0018: s_load_dwordx4 s[12:15], s[56:57], 0xa0
  0020: s_load_dwordx4 s[20:23], s[56:57], 0x1a0
  0028: s_waitcnt lgkmcnt(0)
  002c: s_buffer_load_dwordx4 s[0:3], s[20:23], null
  0034: s_waitcnt lgkmcnt(0)
  0038: s_mul_i32 s2, s3, s2
  003c: s_add_i32 s5, s2, s5
  0040: v_mov_b32_e32 v1, s5
  0044: buffer_load_dword v1, v1, s[12:15], 0 idxen
  004c: s_waitcnt vmcnt(0)
  0050: v_readfirstlane_b32 s3, v1
  0054: s_cmp_eq_u32 s3, -1
  0058: s_cbranch_scc1 0xcbd                                 ; -> L_3350
  005c: v_lshrrev_b32_e32 v2, 1, v0
  0060: v_and_b32_e32 v1, 1, v0
  0064: v_bfe_u32 v3, v0, 1, 1
  006c: v_lshrrev_b32_e32 v0, 3, v0
  0070: s_bfe_u32 s2, s3, 0x100010
  0078: v_and_b32_e32 v2, 6, v2
  007c: s_lshl_b32 s3, s3, 3
  0080: v_and_or_b32 v3, v0, 0x1ffffffe, v3
  008c: s_and_b32 s3, s3, 0x7fff8
  0094: v_or3_b32 v0, v2, v1, s3
  009c: v_lshl_add_u32 v1, s2, 3, v3
  00a4: v_cmp_le_u32_e32 vcc, s0, v0
  00a8: v_cmp_le_u32_e64 s[0:1], s1, v1
  00b0: s_or_b64 s[0:1], vcc, s[0:1]
  00b4: s_xor_b64 s[0:1], s[0:1], -1
  00b8: s_and_saveexec_b64 s[0:1], s[0:1]
  00bc: s_cbranch_execz 0xca4                                ; -> L_3350
  00c0: s_load_dwordx4 s[16:19], s[56:57], 0x80
  00c8: s_load_dwordx4 s[0:3], s[56:57], 64
  00d0: s_load_dwordx8 s[8:15], s[56:57], 96
  00d8: v_cvt_f32_u32_e32 v3, v0
  00dc: v_cvt_f32_u32_e32 v2, v1
  00e0: v_mov_b32_e32 v4, s5
  00e4: v_add_f32_e32 v8, 0.5, v3
  00e8: v_add_f32_e32 v9, 0.5, v2
  00ec: v_add_f32_e32 v14, v3, v3
  00f0: v_add_f32_e32 v2, v2, v2
  00f4: v_cvt_u32_f32_e32 v0, v8
  00f8: v_cvt_u32_f32_e32 v1, v9
  00fc: s_waitcnt lgkmcnt(0)
  0100: buffer_load_dword v113, v4, s[16:19], 0 idxen
  0108: buffer_load_dword v114, v4, s[16:19], 0 idxen offset:4
  0110: buffer_load_dword v115, v4, s[16:19], 0 idxen offset:8
  0118: buffer_load_dword v116, v4, s[16:19], 0 idxen offset:12
  0120: image_load v[4:7], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0128: s_buffer_load_dwordx2 s[32:33], s[0:3], 76
  0130: v_nop
  0134: s_and_b64 s[8:9], s[58:59], exec
  0138: s_and_b64 s[28:29], exec, s[8:9]
  013c: s_waitcnt lgkmcnt(0)
  0140: v_fma_f32 v3, -v2, s33, 1.0
  0148: v_fma_f32 v16, v14, s32, -1.0
  0150: s_waitcnt vmcnt(0)
  0154: v_cmpx_ne_u32_e32 0, v5
  0158: s_cbranch_execz 0xc7d                                ; -> L_3350
  015c: s_mov_b32 s5, 0
  0160: s_mov_b32 s7, -1
  0164: s_load_dwordx4 s[24:27], s[4:5], 0x3c0
  016c: s_load_dwordx4 s[16:19], s[4:5], 0xd80
  0174: s_load_dwordx4 s[8:11], s[4:5], 0x560
  017c: v_add_nc_u32_sdwa v15, s7, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  0184: v_lshrrev_b32_e32 v5, 16, v5
  0188: s_buffer_load_dwordx2 s[30:31], s[20:23], 16
  0190: s_buffer_load_dwordx4 s[20:23], s[0:3], 40
  0198: v_mul_f32_e32 v9, s33, v9
  019c: v_mul_f32_e32 v8, s32, v8
  01a0: v_cvt_f32_ubyte3_e32 v10, v6
  01a4: v_cvt_f32_ubyte3_e32 v12, v7
  01a8: v_and_b32_e32 v6, 0xffffff, v6
  01b0: v_and_b32_e32 v7, 0xffffff, v7
  01b8: s_mov_b32 s7, 0x33800001                             ; 0x33800001=f16(5.9605e-08,0.23438)
  01c0: v_fma_f32 v10, 0x3c008081, v10, -1.0                 ; 0x3c008081=0.007843138f
  01cc: v_fma_f32 v12, 0x3c008081, v12, -1.0                 ; 0x3c008081=0.007843138f
  01d8: v_cvt_f32_u32_e32 v6, v6
  01dc: v_cvt_f32_u32_e32 v7, v7
  01e0: v_sub_f32_e64 v13, 1.0, |v10|
  01e8: v_cmp_le_f32_e32 vcc, 0, v12
  01ec: s_waitcnt lgkmcnt(0)
  01f0: buffer_load_dword v17, v5, s[8:11], 0 idxen offset:28
  01f8: buffer_load_dword v11, v15, s[16:19], 0 idxen offset:8
  0200: buffer_load_dword v5, v5, s[8:11], 0 idxen offset:32
  0208: s_buffer_load_dwordx2 s[34:35], s[0:3], 68
  0210: v_nop
  0214: s_load_dwordx8 s[8:15], s[4:5], 0x940
  021c: v_sub_f32_e64 v18, v13, |v12|
  0224: v_fma_f32 v21, v3, s21, s22
  022c: v_max_f32_e64 v13, -v18, -v18 clamp
  0234: v_fmac_f32_e32 v21, s20, v16
  0238: v_cndmask_b32_e64 v14, v13, -v13, vcc
  0240: v_cmp_le_f32_e32 vcc, 0, v10
  0244: v_add_f32_e32 v19, v14, v12
  0248: v_cndmask_b32_e64 v13, v13, -v13, vcc
  0250: v_mul_legacy_f32_e64 v14, 0x33800001, v6 clamp       ; 0x33800001=f16(5.9605e-08,0.23438)
  025c: s_waitcnt lgkmcnt(0)
  0260: v_mul_f32_e32 v8, s34, v8
  0264: v_mul_f32_e32 v9, s35, v9
  0268: v_add_f32_e32 v20, v13, v10
  026c: v_mul_legacy_f32_e32 v13, v19, v19
  0270: v_cvt_u32_f32_e32 v8, v8
  0274: v_cvt_u32_f32_e32 v9, v9
  0278: v_fmac_f32_e32 v13, v20, v20
  027c: image_load v8, v[8:9], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0284: v_nop
  0288: s_buffer_load_dwordx8 s[8:15], s[0:3], 8
  0290: s_ff1_i32_b32 s0, s30
  0294: v_fmac_f32_e32 v13, v18, v18
  0298: s_and_b32 s0, s0, 31
  029c: s_waitcnt lgkmcnt(0)
  02a0: v_add_f32_e64 v23, s9, 1.0
  02a8: v_fma_f32 v22, s14, v3, s15
  02b0: v_fmac_f32_e32 v22, s13, v16
  02b4: s_waitcnt vmcnt(2)
  02b8: v_and_b32_e32 v12, s30, v11
  02bc: s_waitcnt vmcnt(1)
  02c0: v_and_b32_e32 v9, 0xffff, v5
  02c8: v_lshrrev_b32_e32 v10, s0, v12
  02cc: buffer_load_dword v5, v9, s[24:27], 0 idxen
  02d4: v_cmp_eq_u32_e64 s[0:1], 0, v9
  02dc: v_mad_legacy_f32 v9, -v6, s7, 1.0 clamp
  02e4: v_mul_legacy_f32_e64 v12, 0x33800001, v7 clamp       ; 0x33800001=f16(5.9605e-08,0.23438)
  02f0: v_and_b32_e32 v7, s31, v11
  02f4: s_ff1_i32_b32 s7, s31
  02f8: v_cmp_lt_u32_e32 vcc, 63, v10
  02fc: s_and_b32 s7, s7, 31
  0300: v_lshrrev_b32_e32 v6, 16, v17
  0304: v_lshrrev_b32_e32 v11, s7, v7
  0308: s_waitcnt vmcnt(1)
  030c: v_sub_f32_e32 v8, v23, v8
  0310: v_fma_f32 v23, s11, v3, s12
  0318: v_rsq_f32_e32 v3, v13
  031c: v_sub_f32_e32 v13, v9, v12
  0320: v_fmac_f32_e32 v23, s10, v16
  0324: v_rcp_f32_e32 v8, v8
  0328: v_and_b32_e32 v16, 0x7ffff, v4
  0330: v_mul_legacy_f32_e32 v2, v3, v18
  0334: v_mul_legacy_f32_e32 v4, v19, v3
  0338: v_mul_legacy_f32_e32 v3, v20, v3
  033c: v_mul_legacy_f32_e32 v24, s8, v8
  0340: v_mul_legacy_f32_e32 v7, v24, v21
  0344: v_mul_legacy_f32_e32 v8, v24, v22
  0348: v_mul_legacy_f32_e32 v9, v24, v23
  034c: s_waitcnt vmcnt(0)
  0350: v_cmp_eq_u32_e64 s[2:3], -1, v5
  0358: s_or_b64 s[0:1], s[0:1], s[2:3]
  035c: s_or_b64 s[0:1], s[0:1], vcc
  0360: s_xor_b64 s[0:1], s[0:1], -1
  0364: s_and_saveexec_b64 s[0:1], s[0:1]
  0368: s_cbranch_execz 0xbf9                                ; -> L_3350
  036c: buffer_load_dword v18, v15, s[16:19], 0 idxen
  0374: buffer_load_dword v15, v15, s[16:19], 0 idxen offset:4
  037c: s_mov_b32 s7, 0
  0380: s_bcnt1_i32_b64 s80, s[28:29]
  0384: s_mov_b64 s[8:9], exec
  0388: s_waitcnt vmcnt(1)
  038c: v_lshlrev_b32_e32 v17, 5, v18
  0390: s_waitcnt vmcnt(0)
  0394: v_lshlrev_b32_e32 v15, 5, v15
  0398: v_cmpx_gt_i32_e32 0, v18
  039c: s_cbranch_execz 2                                    ; -> L_03a8
  03a0: s_branch 57                                          ; -> L_0488
  03a4: s_nop 0
L_03a8:
  03a8: s_andn2_b64 exec, s[8:9], exec
  03ac: s_cbranch_execz 0xe8                                 ; -> L_0750
  03b0: v_mul_u32_u24_e32 v18, 3, v16
  03b4: s_mov_b64 s[10:11], exec
  03b8: s_mov_b64 s[12:13], exec
  03bc: s_nop 0
L_03c0:
  03c0: v_readfirstlane_b32 s0, v17
  03c4: v_cmpx_eq_u32_e32 s0, v17
  03c8: s_load_dwordx4 s[0:3], s[6:7], s0
  03d0: s_waitcnt lgkmcnt(0)
  03d4: s_nop 0
  03d8: s_nop 0
  03dc: s_nop 0
  03e0: buffer_load_format_x v19, v18, s[0:3], 0 idxen
  03e8: s_andn2_wrexec_b64 s[12:13], s[12:13]
  03ec: s_cbranch_execnz -12                                 ; -> L_03c0
  03f0: s_mov_b64 exec, s[10:11]
  03f4: v_mad_u32_u24 v18, v16, 3, 1
  03fc: s_mov_b64 s[10:11], exec
  0400: s_mov_b64 s[12:13], exec
  0404: s_nop 0
L_0408:
  0408: v_readfirstlane_b32 s0, v17
  040c: v_cmpx_eq_u32_e32 s0, v17
  0410: s_load_dwordx4 s[0:3], s[6:7], s0
  0418: s_waitcnt lgkmcnt(0)
  041c: s_nop 0
  0420: s_nop 0
  0424: s_nop 0
  0428: buffer_load_format_x v27, v18, s[0:3], 0 idxen
  0430: s_andn2_wrexec_b64 s[12:13], s[12:13]
  0434: s_cbranch_execnz -12                                 ; -> L_0408
  0438: s_mov_b64 exec, s[10:11]
  043c: v_mad_u32_u24 v18, v16, 3, 2
  0444: s_mov_b64 s[10:11], exec
  0448: s_mov_b64 s[12:13], exec
  044c: s_nop 0
L_0450:
  0450: v_readfirstlane_b32 s0, v17
  0454: v_cmpx_eq_u32_e32 s0, v17
  0458: s_load_dwordx4 s[0:3], s[6:7], s0
  0460: s_waitcnt lgkmcnt(0)
  0464: s_nop 0
  0468: s_nop 0
  046c: s_nop 0
  0470: buffer_load_format_x v16, v18, s[0:3], 0 idxen
  0478: s_andn2_wrexec_b64 s[12:13], s[12:13]
  047c: s_cbranch_execnz -12                                 ; -> L_0450
  0480: s_mov_b64 exec, s[10:11]
  0484: s_branch 0xb2                                        ; -> L_0750
L_0488:
  0488: s_mov_b64 s[10:11], exec
  048c: s_mov_b64 s[12:13], exec
L_0490:
  0490: v_readfirstlane_b32 s0, v17
  0494: v_cmpx_eq_u32_e32 s0, v17
  0498: s_load_dwordx4 s[0:3], s[6:7], s0
  04a0: s_waitcnt lgkmcnt(0)
  04a4: s_nop 0
  04a8: s_nop 0
  04ac: s_nop 0
  04b0: buffer_load_dword v18, off, s[0:3], 0
  04b8: s_andn2_wrexec_b64 s[12:13], s[12:13]
  04bc: s_cbranch_execnz -12                                 ; -> L_0490
  04c0: s_mov_b64 exec, s[10:11]
  04c4: s_waitcnt vmcnt(0)
  04c8: v_lshlrev_b32_e32 v18, 4, v18
  04cc: s_mov_b64 s[10:11], exec
  04d0: s_mov_b64 s[12:13], exec
  04d4: v_and_or_b32 v18, v18, 0x1ffff0, 12
  04e0: v_lshl_add_u32 v18, v16, 2, v18
L_04e8:
  04e8: v_readfirstlane_b32 s0, v17
  04ec: v_cmpx_eq_u32_e32 s0, v17
  04f0: s_load_dwordx4 s[0:3], s[6:7], s0
  04f8: s_waitcnt lgkmcnt(0)
  04fc: s_nop 0
  0500: s_nop 0
  0504: s_nop 0
  0508: buffer_load_dword v16, v18, s[0:3], 0 offen
  0510: s_andn2_wrexec_b64 s[12:13], s[12:13]
  0514: s_cbranch_execnz -12                                 ; -> L_04e8
  0518: s_mov_b64 exec, s[10:11]
  051c: s_waitcnt vmcnt(0)
  0520: v_lshrrev_b32_e32 v18, 17, v16
  0524: s_mov_b64 s[10:11], exec
  0528: s_mov_b64 s[12:13], exec
  052c: v_and_b32_e32 v18, 0x7ff0, v18
  0534: s_nop 0
L_0538:
  0538: v_readfirstlane_b32 s0, v17
  053c: v_cmpx_eq_u32_e32 s0, v17
  0540: s_load_dwordx4 s[0:3], s[6:7], s0
  0548: s_waitcnt lgkmcnt(0)
  054c: s_nop 0
  0550: s_nop 0
  0554: s_nop 0
  0558: buffer_load_dwordx2 v[19:20], off, s[0:3], 0
  0560: s_andn2_wrexec_b64 s[12:13], s[12:13]
  0564: s_cbranch_execnz -12                                 ; -> L_0538
  0568: s_mov_b64 exec, s[10:11]
  056c: s_mov_b64 s[10:11], exec
  0570: s_mov_b64 s[12:13], exec
  0574: s_nop 0
L_0578:
  0578: v_readfirstlane_b32 s0, v17
  057c: v_cmpx_eq_u32_e32 s0, v17
  0580: s_load_dwordx4 s[0:3], s[6:7], s0
  0588: s_waitcnt lgkmcnt(0)
  058c: s_nop 0
  0590: s_nop 0
  0594: s_nop 0
  0598: buffer_load_dwordx2 v[21:22], v18, s[0:3], 0 offen offset:12
  05a0: s_andn2_wrexec_b64 s[12:13], s[12:13]
  05a4: s_cbranch_execnz -12                                 ; -> L_0578
  05a8: s_mov_b64 exec, s[10:11]
  05ac: s_waitcnt vmcnt(0)
  05b0: v_and_b32_e32 v18, 0xffff, v22
  05b8: v_lshlrev_b32_e32 v21, 2, v21
  05bc: v_lshlrev_b32_e32 v19, 4, v19
  05c0: v_lshlrev_b32_e32 v20, 2, v20
  05c4: s_mov_b64 s[10:11], exec
  05c8: s_mov_b64 s[12:13], exec
  05cc: v_and_or_b32 v18, v21, 0x10000, v18
  05d8: v_and_or_b32 v19, v19, 0x1ffff0, 12
  05e4: v_lshlrev_b32_e32 v21, 1, v16
  05e8: v_lshlrev_b32_e32 v18, 1, v18
  05ec: v_add3_u32 v18, v19, v20, v18
  05f4: v_and_b32_e32 v19, 0xfe, v21
  05fc: v_add_nc_u32_e32 v19, v18, v19
  0600: v_and_b32_e32 v20, 0x7ffffffc, v19
L_0608:
  0608: v_readfirstlane_b32 s0, v17
  060c: v_cmpx_eq_u32_e32 s0, v17
  0610: s_load_dwordx4 s[0:3], s[6:7], s0
  0618: s_waitcnt lgkmcnt(0)
  061c: s_nop 0
  0620: s_nop 0
  0624: s_nop 0
  0628: buffer_load_dword v21, v20, s[0:3], 0 offen
  0630: s_andn2_wrexec_b64 s[12:13], s[12:13]
  0634: s_cbranch_execnz -12                                 ; -> L_0608
  0638: s_mov_b64 exec, s[10:11]
  063c: v_lshrrev_b32_e32 v20, 6, v16
  0640: v_lshrrev_b32_e32 v19, 1, v19
  0644: s_waitcnt vmcnt(0)
  0648: v_lshrrev_b32_e32 v22, 16, v21
  064c: v_and_b32_e32 v21, 0xffff, v21
  0654: s_mov_b64 s[10:11], exec
  0658: v_and_b32_e32 v20, 0xfe, v20
  0660: v_and_b32_e32 v19, 1, v19
  0664: s_mov_b64 s[12:13], exec
  0668: v_add_nc_u32_e32 v20, v18, v20
  066c: v_cmp_eq_u32_e32 vcc, 1, v19
  0670: v_cndmask_b32_e32 v19, v21, v22, vcc
  0674: v_and_b32_e32 v21, 0x7ffffffc, v20
  067c: s_nop 0
L_0680:
  0680: v_readfirstlane_b32 s0, v17
  0684: v_cmpx_eq_u32_e32 s0, v17
  0688: s_load_dwordx4 s[0:3], s[6:7], s0
  0690: s_waitcnt lgkmcnt(0)
  0694: s_nop 0
  0698: s_nop 0
  069c: s_nop 0
  06a0: buffer_load_dword v22, v21, s[0:3], 0 offen
  06a8: s_andn2_wrexec_b64 s[12:13], s[12:13]
  06ac: s_cbranch_execnz -12                                 ; -> L_0680
  06b0: s_mov_b64 exec, s[10:11]
  06b4: v_lshrrev_b32_e32 v16, 13, v16
  06b8: v_lshrrev_b32_e32 v20, 1, v20
  06bc: s_waitcnt vmcnt(0)
  06c0: v_lshrrev_b32_e32 v21, 16, v22
  06c4: v_and_b32_e32 v22, 0xffff, v22
  06cc: s_mov_b64 s[10:11], exec
  06d0: v_and_b32_e32 v16, 0xfe, v16
  06d8: v_and_b32_e32 v20, 1, v20
  06dc: s_mov_b64 s[12:13], exec
  06e0: v_add_nc_u32_e32 v16, v18, v16
  06e4: v_cmp_eq_u32_e32 vcc, 1, v20
  06e8: v_and_b32_e32 v18, 0x7ffffffc, v16
  06f0: v_cndmask_b32_e32 v27, v22, v21, vcc
  06f4: s_nop 0
L_06f8:
  06f8: v_readfirstlane_b32 s0, v17
  06fc: v_cmpx_eq_u32_e32 s0, v17
  0700: s_load_dwordx4 s[0:3], s[6:7], s0
  0708: s_waitcnt lgkmcnt(0)
  070c: s_nop 0
  0710: s_nop 0
  0714: s_nop 0
  0718: buffer_load_dword v20, v18, s[0:3], 0 offen
  0720: s_andn2_wrexec_b64 s[12:13], s[12:13]
  0724: s_cbranch_execnz -12                                 ; -> L_06f8
  0728: s_mov_b64 exec, s[10:11]
  072c: v_lshrrev_b32_e32 v16, 1, v16
  0730: s_waitcnt vmcnt(0)
  0734: v_lshrrev_b32_e32 v17, 16, v20
  0738: v_and_b32_e32 v18, 0xffff, v20
  0740: v_and_b32_e32 v16, 1, v16
  0744: v_cmp_eq_u32_e32 vcc, 1, v16
  0748: v_cndmask_b32_e32 v16, v18, v17, vcc
  074c: s_branch 0xb02                                       ; -> L_3358
L_0750:
  0750: s_mov_b64 exec, s[8:9]
  0754: s_mov_b64 s[8:9], exec
  0758: s_mov_b64 s[10:11], exec
  075c: s_nop 0
L_0760:
  0760: v_readfirstlane_b32 s0, v15
  0764: v_cmpx_eq_u32_e32 s0, v15
  0768: s_load_dwordx4 s[0:3], s[6:7], s0
  0770: s_waitcnt lgkmcnt(0)
  0774: s_nop 0
  0778: s_nop 0
  077c: s_nop 0
  0780: buffer_load_dword v17, off, s[0:3], 0
  0788: s_andn2_wrexec_b64 s[10:11], s[10:11]
  078c: s_cbranch_execnz -12                                 ; -> L_0760
  0790: s_mov_b64 exec, s[8:9]
  0794: v_mov_b32_e32 v26, 0
  0798: s_waitcnt vmcnt(0)
  079c: v_and_b32_e32 v20, 31, v17
  07a0: v_mov_b32_e32 v25, v26
  07a4: v_cmp_eq_u32_e32 vcc, 2, v20
  07a8: v_mov_b32_e32 v24, v26
  07ac: v_mov_b32_e32 v23, v26
  07b0: v_mov_b32_e32 v30, v26
  07b4: v_mov_b32_e32 v29, v26
  07b8: v_mov_b32_e32 v28, v26
  07bc: s_and_saveexec_b64 s[8:9], vcc
  07c0: s_cbranch_execz 32                                   ; -> L_0844
  07c4: s_mov_b64 s[10:11], exec
  07c8: s_mov_b64 s[12:13], exec
  07cc: s_nop 0
L_07d0:
  07d0: v_readfirstlane_b32 s0, v15
  07d4: v_cmpx_eq_u32_e32 s0, v15
  07d8: s_load_dwordx4 s[0:3], s[6:7], s0
  07e0: s_waitcnt lgkmcnt(0)
  07e4: s_nop 0
  07e8: s_nop 0
  07ec: s_nop 0
  07f0: buffer_load_dwordx4 v[23:26], off, s[0:3], 0 offset:96
  07f8: s_andn2_wrexec_b64 s[12:13], s[12:13]
  07fc: s_cbranch_execnz -12                                 ; -> L_07d0
  0800: s_mov_b64 exec, s[10:11]
  0804: s_mov_b64 s[10:11], exec
  0808: s_mov_b64 s[12:13], exec
  080c: s_nop 0
L_0810:
  0810: v_readfirstlane_b32 s0, v15
  0814: v_cmpx_eq_u32_e32 s0, v15
  0818: s_load_dwordx4 s[0:3], s[6:7], s0
  0820: s_waitcnt lgkmcnt(0)
  0824: s_nop 0
  0828: s_nop 0
  082c: s_nop 0
  0830: buffer_load_dwordx3 v[28:30], off, s[0:3], 0 offset:112
  0838: s_andn2_wrexec_b64 s[12:13], s[12:13]
  083c: s_cbranch_execnz -12                                 ; -> L_0810
  0840: s_mov_b64 exec, s[10:11]
L_0844:
  0844: s_mov_b64 exec, s[8:9]
  0848: s_waitcnt vmcnt(1)
  084c: v_mov_b32_e32 v18, v24
  0850: v_mov_b32_e32 v24, v25
  0854: v_cmp_eq_u32_e64 s[0:1], 3, v20
  085c: s_and_saveexec_b64 s[12:13], s[0:1]
  0860: s_cbranch_execz 25                                   ; -> L_08c8
  0864: v_lshrrev_b32_e32 v18, 3, v17
  0868: v_lshrrev_b32_e32 v20, 7, v17
  086c: s_mov_b64 s[2:3], exec
  0870: s_mov_b64 s[14:15], exec
  0874: v_and_b32_e32 v18, 60, v18
  0878: v_and_b32_e32 v20, 0x1fffffc, v20
  0880: v_mul_lo_u32 v18, v18, v19
  0888: v_add_nc_u32_e32 v18, v18, v20
  088c: s_nop 0
L_0890:
  0890: v_readfirstlane_b32 s8, v15
  0894: v_cmpx_eq_u32_e32 s8, v15
  0898: s_load_dwordx4 s[8:11], s[6:7], s8
  08a0: s_waitcnt lgkmcnt(0)
  08a4: s_nop 0
  08a8: s_nop 0
  08ac: s_nop 0
  08b0: buffer_load_dwordx3 v[20:22], v18, s[8:11], 0 offen
  08b8: s_andn2_wrexec_b64 s[14:15], s[14:15]
  08bc: s_cbranch_execnz -12                                 ; -> L_0890
  08c0: s_mov_b64 exec, s[2:3]
  08c4: s_waitcnt vmcnt(1)
L_08c8:
  08c8: s_andn2_b64 exec, s[12:13], exec
  08cc: s_cbranch_execz 57                                   ; -> L_09b4
  08d0: s_waitcnt vmcnt(0)
  08d4: v_mov_b32_e32 v22, 0
  08d8: v_mov_b32_e32 v21, v22
  08dc: v_mov_b32_e32 v20, v22
  08e0: s_and_saveexec_b64 s[14:15], vcc
  08e4: s_cbranch_execz 51                                   ; -> L_09b4
  08e8: v_lshrrev_b32_e32 v20, 3, v17
  08ec: v_lshrrev_b32_e32 v21, 7, v17
  08f0: s_mov_b64 s[2:3], exec
  08f4: s_mov_b64 s[16:17], exec
  08f8: v_and_b32_e32 v20, 60, v20
  08fc: v_and_b32_e32 v21, 0x1fffffc, v21
  0904: v_mul_lo_u32 v20, v20, v19
  090c: v_add_nc_u32_e32 v20, v20, v21
L_0910:
  0910: v_readfirstlane_b32 s8, v15
  0914: v_cmpx_eq_u32_e32 s8, v15
  0918: s_load_dwordx4 s[8:11], s[6:7], s8
  0920: s_waitcnt lgkmcnt(0)
  0924: s_nop 0
  0928: s_nop 0
  092c: s_nop 0
  0930: buffer_load_dwordx2 v[21:22], v20, s[8:11], 0 offen
  0938: s_andn2_wrexec_b64 s[16:17], s[16:17]
  093c: s_cbranch_execnz -12                                 ; -> L_0910
  0940: s_mov_b64 exec, s[2:3]
  0944: s_waitcnt vmcnt(0)
  0948: v_lshlrev_b32_e32 v20, 8, v22
  094c: v_lshrrev_b32_e32 v25, 8, v21
  0950: v_cvt_f32_u32_sdwa v22, v22 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0958: s_mov_b64 s[8:9], exec
  095c: v_perm_b32 v20, v20, v21, 0xc060500
  0968: v_cvt_f32_u32_e32 v21, v25
  096c: v_fmac_f32_e32 v24, v22, v30
  0970: v_cvt_f32_u32_e32 v20, v20
  0974: v_fmac_f32_e32 v23, v21, v28
  0978: v_fmac_f32_e32 v18, v20, v29
  097c: v_cmpx_ne_u32_e32 0, v26
  0980: v_cmp_eq_u32_e64 s[2:3], 1, v26
  0988: v_cndmask_b32_e64 v20, v23, v18, s[2:3]
  0990: v_cndmask_b32_e64 v18, v18, v24, s[2:3]
  0998: v_cndmask_b32_e64 v23, v24, v23, s[2:3]
  09a0: v_mov_b32_e32 v24, v20
  09a4: s_mov_b64 exec, s[8:9]
  09a8: v_mov_b32_e32 v22, v23
  09ac: v_mov_b32_e32 v21, v18
  09b0: v_mov_b32_e32 v20, v24
L_09b4:
  09b4: s_mov_b64 exec, s[12:13]
  09b8: s_mov_b64 s[2:3], exec
  09bc: s_mov_b64 s[12:13], exec
L_09c0:
  09c0: v_readfirstlane_b32 s8, v15
  09c4: v_cmpx_eq_u32_e32 s8, v15
  09c8: s_load_dwordx4 s[8:11], s[6:7], s8
  09d0: s_waitcnt lgkmcnt(0)
  09d4: s_nop 0
  09d8: s_nop 0
  09dc: s_nop 0
  09e0: buffer_load_dword v18, off, s[8:11], 0 offset:8
  09e8: s_andn2_wrexec_b64 s[12:13], s[12:13]
  09ec: s_cbranch_execnz -12                                 ; -> L_09c0
  09f0: s_mov_b64 exec, s[2:3]
  09f4: s_waitcnt vmcnt(0)
  09f8: v_and_b32_e32 v26, 31, v18
  09fc: v_cmp_eq_u32_e64 s[2:3], 1, v26
  0a04: s_and_saveexec_b64 s[12:13], s[2:3]
  0a08: s_cbranch_execz 98                                   ; -> L_0b94
  0a0c: v_lshrrev_b32_e32 v23, 3, v18
  0a10: v_lshrrev_b32_e32 v24, 7, v18
  0a14: s_mov_b64 s[14:15], exec
  0a18: s_mov_b64 s[16:17], exec
  0a1c: v_and_b32_e32 v23, 60, v23
  0a20: v_and_b32_e32 v24, 0x1fffffc, v24
  0a28: v_mul_lo_u32 v23, v23, v19
  0a30: v_add_nc_u32_e32 v24, v23, v24
  0a34: s_nop 0
L_0a38:
  0a38: v_readfirstlane_b32 s8, v15
  0a3c: v_cmpx_eq_u32_e32 s8, v15
  0a40: s_load_dwordx4 s[8:11], s[6:7], s8
  0a48: s_waitcnt lgkmcnt(0)
  0a4c: s_nop 0
  0a50: s_nop 0
  0a54: s_nop 0
  0a58: buffer_load_dword v23, v24, s[8:11], 0 offen
  0a60: s_andn2_wrexec_b64 s[16:17], s[16:17]
  0a64: s_cbranch_execnz -12                                 ; -> L_0a38
  0a68: s_mov_b64 exec, s[14:15]
  0a6c: v_nop
  0a70: s_mov_b64 s[10:11], exec
  0a74: s_waitcnt vmcnt(0)
  0a78: v_cmpx_gt_i32_e32 0, v23
  0a7c: s_cbranch_execz 35                                   ; -> L_0b0c
  0a80: v_and_b32_e32 v24, 0x3ff, v23
  0a88: v_bfe_u32 v23, v23, 10, 10
  0a90: v_cvt_f32_u32_e32 v24, v24
  0a94: v_cvt_f32_u32_e32 v23, v23
  0a98: v_fma_f32 v24, 0x3b002008, v24, -1.0                 ; 0x3b002008=0.001955034f
  0aa4: v_fma_f32 v23, 0x3b002008, v23, -1.0                 ; 0x3b002008=0.001955034f
  0ab0: v_sub_f32_e64 v25, 1.0, |v24|
  0ab8: v_cmp_le_f32_e64 s[8:9], 0, v23
  0ac0: v_sub_f32_e64 v28, v25, |v23|
  0ac8: v_max_f32_e64 v25, -v28, -v28 clamp
  0ad0: v_cndmask_b32_e64 v29, v25, -v25, s[8:9]
  0ad8: v_cmp_le_f32_e64 s[8:9], 0, v24
  0ae0: v_add_f32_e32 v29, v29, v23
  0ae4: v_cndmask_b32_e64 v25, v25, -v25, s[8:9]
  0aec: v_add_f32_e32 v23, v25, v24
  0af0: v_mul_legacy_f32_e32 v24, v29, v29
  0af4: v_fmac_f32_e32 v24, v23, v23
  0af8: v_fmac_f32_e32 v24, v28, v28
  0afc: v_rsq_f32_e32 v24, v24
  0b00: v_mul_legacy_f32_e32 v23, v23, v24
  0b04: v_mul_legacy_f32_e32 v25, v29, v24
  0b08: v_mul_legacy_f32_e32 v24, v24, v28
L_0b0c:
  0b0c: s_andn2_b64 exec, s[10:11], exec
  0b10: s_cbranch_execz 31                                   ; -> L_0b90
  0b14: v_cvt_f32_ubyte0_e32 v24, v23
  0b18: v_cvt_f32_ubyte1_e32 v23, v23
  0b1c: v_fma_f32 v24, 0x3c008081, v24, -1.0                 ; 0x3c008081=0.007843138f
  0b28: v_fma_f32 v23, 0x3c008081, v23, -1.0                 ; 0x3c008081=0.007843138f
  0b34: v_sub_f32_e64 v25, 1.0, |v24|
  0b3c: v_cmp_le_f32_e64 s[8:9], 0, v23
  0b44: v_sub_f32_e64 v28, v25, |v23|
  0b4c: v_max_f32_e64 v25, -v28, -v28 clamp
  0b54: v_cndmask_b32_e64 v29, v25, -v25, s[8:9]
  0b5c: v_cmp_le_f32_e64 s[8:9], 0, v24
  0b64: v_add_f32_e32 v29, v29, v23
  0b68: v_cndmask_b32_e64 v25, v25, -v25, s[8:9]
  0b70: v_add_f32_e32 v23, v25, v24
  0b74: v_mul_legacy_f32_e32 v24, v29, v29
  0b78: v_fmac_f32_e32 v24, v23, v23
  0b7c: v_fmac_f32_e32 v24, v28, v28
  0b80: v_rsq_f32_e32 v24, v24
  0b84: v_mul_legacy_f32_e32 v23, v23, v24
  0b88: v_mul_legacy_f32_e32 v25, v29, v24
  0b8c: v_mul_legacy_f32_e32 v24, v24, v28
L_0b90:
  0b90: s_mov_b64 exec, s[10:11]
L_0b94:
  0b94: s_andn2_b64 exec, s[12:13], exec
  0b98: s_cbranch_execz 49                                   ; -> L_0c60
  0b9c: v_mov_b32_e32 v24, 0
  0ba0: s_mov_b64 s[14:15], exec
  0ba4: v_mov_b32_e32 v25, v24
  0ba8: v_mov_b32_e32 v23, v24
  0bac: v_cmpx_eq_u32_e32 7, v26
  0bb0: s_cbranch_execz 43                                   ; -> L_0c60
  0bb4: v_lshrrev_b32_e32 v23, 3, v18
  0bb8: v_lshrrev_b32_e32 v24, 7, v18
  0bbc: s_mov_b64 s[16:17], exec
  0bc0: s_mov_b64 s[18:19], exec
  0bc4: v_and_b32_e32 v23, 60, v23
  0bc8: v_and_b32_e32 v24, 0x1fffffc, v24
  0bd0: v_mul_lo_u32 v23, v23, v19
  0bd8: v_add_nc_u32_e32 v23, v23, v24
  0bdc: s_nop 0
L_0be0:
  0be0: v_readfirstlane_b32 s8, v15
  0be4: v_cmpx_eq_u32_e32 s8, v15
  0be8: s_load_dwordx4 s[8:11], s[6:7], s8
  0bf0: s_waitcnt lgkmcnt(0)
  0bf4: s_nop 0
  0bf8: s_nop 0
  0bfc: s_nop 0
  0c00: buffer_load_dword v24, v23, s[8:11], 0 offen
  0c08: s_andn2_wrexec_b64 s[18:19], s[18:19]
  0c0c: s_cbranch_execnz -12                                 ; -> L_0be0
  0c10: s_mov_b64 exec, s[16:17]
  0c14: s_waitcnt vmcnt(0)
  0c18: v_and_b32_e32 v23, 0x3ff, v24
  0c20: v_bfe_u32 v25, v24, 10, 10
  0c28: v_bfe_u32 v24, v24, 20, 10
  0c30: v_cvt_f32_u32_e32 v23, v23
  0c34: v_cvt_f32_u32_e32 v25, v25
  0c38: v_cvt_f32_u32_e32 v24, v24
  0c3c: v_fma_f32 v23, 0x3b002008, v23, -1.0                 ; 0x3b002008=0.001955034f
  0c48: v_fma_f32 v25, 0x3b002008, v25, -1.0                 ; 0x3b002008=0.001955034f
  0c54: v_fma_f32 v24, 0x3b002008, v24, -1.0                 ; 0x3b002008=0.001955034f
L_0c60:
  0c60: s_mov_b64 exec, s[12:13]
  0c64: v_mov_b32_e32 v34, 0
  0c68: v_mov_b32_e32 v33, v34
  0c6c: v_mov_b32_e32 v32, v34
  0c70: v_mov_b32_e32 v31, v34
  0c74: v_mov_b32_e32 v37, v34
  0c78: v_mov_b32_e32 v36, v34
  0c7c: v_mov_b32_e32 v35, v34
  0c80: s_and_saveexec_b64 s[12:13], vcc
  0c84: s_cbranch_execz 31                                   ; -> L_0d04
  0c88: s_mov_b64 s[14:15], exec
  0c8c: s_mov_b64 s[16:17], exec
L_0c90:
  0c90: v_readfirstlane_b32 s8, v15
  0c94: v_cmpx_eq_u32_e32 s8, v15
  0c98: s_load_dwordx4 s[8:11], s[6:7], s8
  0ca0: s_waitcnt lgkmcnt(0)
  0ca4: s_nop 0
  0ca8: s_nop 0
  0cac: s_nop 0
  0cb0: buffer_load_dwordx4 v[31:34], off, s[8:11], 0 offset:96
  0cb8: s_andn2_wrexec_b64 s[16:17], s[16:17]
  0cbc: s_cbranch_execnz -12                                 ; -> L_0c90
  0cc0: s_mov_b64 exec, s[14:15]
  0cc4: s_mov_b64 s[14:15], exec
  0cc8: s_mov_b64 s[16:17], exec
  0ccc: s_nop 0
L_0cd0:
  0cd0: v_readfirstlane_b32 s8, v15
  0cd4: v_cmpx_eq_u32_e32 s8, v15
  0cd8: s_load_dwordx4 s[8:11], s[6:7], s8
  0ce0: s_waitcnt lgkmcnt(0)
  0ce4: s_nop 0
  0ce8: s_nop 0
  0cec: s_nop 0
  0cf0: buffer_load_dwordx3 v[35:37], off, s[8:11], 0 offset:112
  0cf8: s_andn2_wrexec_b64 s[16:17], s[16:17]
  0cfc: s_cbranch_execnz -12                                 ; -> L_0cd0
  0d00: s_mov_b64 exec, s[14:15]
L_0d04:
  0d04: s_mov_b64 exec, s[12:13]
  0d08: s_waitcnt vmcnt(1)
  0d0c: v_mov_b32_e32 v38, v32
  0d10: v_mov_b32_e32 v32, v33
  0d14: s_and_saveexec_b64 s[12:13], s[0:1]
  0d18: s_cbranch_execz 25                                   ; -> L_0d80
  0d1c: v_lshrrev_b32_e32 v28, 3, v17
  0d20: v_lshrrev_b32_e32 v29, 7, v17
  0d24: s_mov_b64 s[14:15], exec
  0d28: s_mov_b64 s[16:17], exec
  0d2c: v_and_b32_e32 v28, 60, v28
  0d30: v_and_b32_e32 v29, 0x1fffffc, v29
  0d38: v_mul_lo_u32 v28, v28, v27
  0d40: v_add_nc_u32_e32 v31, v28, v29
  0d44: s_nop 0
L_0d48:
  0d48: v_readfirstlane_b32 s8, v15
  0d4c: v_cmpx_eq_u32_e32 s8, v15
  0d50: s_load_dwordx4 s[8:11], s[6:7], s8
  0d58: s_waitcnt lgkmcnt(0)
  0d5c: s_nop 0
  0d60: s_nop 0
  0d64: s_nop 0
  0d68: buffer_load_dwordx3 v[28:30], v31, s[8:11], 0 offen
  0d70: s_andn2_wrexec_b64 s[16:17], s[16:17]
  0d74: s_cbranch_execnz -12                                 ; -> L_0d48
  0d78: s_mov_b64 exec, s[14:15]
  0d7c: s_waitcnt vmcnt(1)
L_0d80:
  0d80: s_andn2_b64 exec, s[12:13], exec
  0d84: s_cbranch_execz 57                                   ; -> L_0e6c
  0d88: s_waitcnt vmcnt(0)
  0d8c: v_mov_b32_e32 v30, 0
  0d90: v_mov_b32_e32 v29, v30
  0d94: v_mov_b32_e32 v28, v30
  0d98: s_and_saveexec_b64 s[14:15], vcc
  0d9c: s_cbranch_execz 51                                   ; -> L_0e6c
  0da0: v_lshrrev_b32_e32 v28, 3, v17
  0da4: v_lshrrev_b32_e32 v29, 7, v17
  0da8: s_mov_b64 s[16:17], exec
  0dac: s_mov_b64 s[18:19], exec
  0db0: v_and_b32_e32 v28, 60, v28
  0db4: v_and_b32_e32 v29, 0x1fffffc, v29
  0dbc: v_mul_lo_u32 v28, v28, v27
  0dc4: v_add_nc_u32_e32 v28, v28, v29
L_0dc8:
  0dc8: v_readfirstlane_b32 s8, v15
  0dcc: v_cmpx_eq_u32_e32 s8, v15
  0dd0: s_load_dwordx4 s[8:11], s[6:7], s8
  0dd8: s_waitcnt lgkmcnt(0)
  0ddc: s_nop 0
  0de0: s_nop 0
  0de4: s_nop 0
  0de8: buffer_load_dwordx2 v[29:30], v28, s[8:11], 0 offen
  0df0: s_andn2_wrexec_b64 s[18:19], s[18:19]
  0df4: s_cbranch_execnz -12                                 ; -> L_0dc8
  0df8: s_mov_b64 exec, s[16:17]
  0dfc: s_waitcnt vmcnt(0)
  0e00: v_lshlrev_b32_e32 v28, 8, v30
  0e04: v_lshrrev_b32_e32 v33, 8, v29
  0e08: v_cvt_f32_u32_sdwa v30, v30 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0e10: s_mov_b64 s[10:11], exec
  0e14: v_perm_b32 v28, v28, v29, 0xc060500
  0e20: v_cvt_f32_u32_e32 v29, v33
  0e24: v_fmac_f32_e32 v32, v30, v37
  0e28: v_cvt_f32_u32_e32 v28, v28
  0e2c: v_fmac_f32_e32 v31, v29, v35
  0e30: v_fmac_f32_e32 v38, v28, v36
  0e34: v_cmpx_ne_u32_e32 0, v34
  0e38: v_cmp_eq_u32_e64 s[8:9], 1, v34
  0e40: v_cndmask_b32_e64 v28, v31, v38, s[8:9]
  0e48: v_cndmask_b32_e64 v38, v38, v32, s[8:9]
  0e50: v_cndmask_b32_e64 v31, v32, v31, s[8:9]
  0e58: v_mov_b32_e32 v32, v28
  0e5c: s_mov_b64 exec, s[10:11]
  0e60: v_mov_b32_e32 v30, v31
  0e64: v_mov_b32_e32 v29, v38
  0e68: v_mov_b32_e32 v28, v32
L_0e6c:
  0e6c: s_mov_b64 exec, s[12:13]
  0e70: s_and_saveexec_b64 s[12:13], s[2:3]
  0e74: s_cbranch_execz 97                                   ; -> L_0ffc
  0e78: v_lshrrev_b32_e32 v31, 3, v18
  0e7c: v_lshrrev_b32_e32 v32, 7, v18
  0e80: s_mov_b64 s[14:15], exec
  0e84: s_mov_b64 s[16:17], exec
  0e88: v_and_b32_e32 v31, 60, v31
  0e8c: v_mul_lo_u32 v27, v31, v27
  0e94: v_and_b32_e32 v31, 0x1fffffc, v32
  0e9c: v_add_nc_u32_e32 v31, v27, v31
L_0ea0:
  0ea0: v_readfirstlane_b32 s8, v15
  0ea4: v_cmpx_eq_u32_e32 s8, v15
  0ea8: s_load_dwordx4 s[8:11], s[6:7], s8
  0eb0: s_waitcnt lgkmcnt(0)
  0eb4: s_nop 0
  0eb8: s_nop 0
  0ebc: s_nop 0
  0ec0: buffer_load_dword v27, v31, s[8:11], 0 offen
  0ec8: s_andn2_wrexec_b64 s[16:17], s[16:17]
  0ecc: s_cbranch_execnz -12                                 ; -> L_0ea0
  0ed0: s_mov_b64 exec, s[14:15]
  0ed4: v_nop
  0ed8: s_mov_b64 s[10:11], exec
  0edc: s_waitcnt vmcnt(0)
  0ee0: v_cmpx_gt_i32_e32 0, v27
  0ee4: s_cbranch_execz 35                                   ; -> L_0f74
  0ee8: v_and_b32_e32 v31, 0x3ff, v27
  0ef0: v_bfe_u32 v27, v27, 10, 10
  0ef8: v_cvt_f32_u32_e32 v31, v31
  0efc: v_cvt_f32_u32_e32 v27, v27
  0f00: v_fma_f32 v31, 0x3b002008, v31, -1.0                 ; 0x3b002008=0.001955034f
  0f0c: v_fma_f32 v27, 0x3b002008, v27, -1.0                 ; 0x3b002008=0.001955034f
  0f18: v_sub_f32_e64 v32, 1.0, |v31|
  0f20: v_cmp_le_f32_e64 s[8:9], 0, v27
  0f28: v_sub_f32_e64 v33, v32, |v27|
  0f30: v_max_f32_e64 v32, -v33, -v33 clamp
  0f38: v_cndmask_b32_e64 v34, v32, -v32, s[8:9]
  0f40: v_cmp_le_f32_e64 s[8:9], 0, v31
  0f48: v_add_f32_e32 v27, v34, v27
  0f4c: v_cndmask_b32_e64 v32, v32, -v32, s[8:9]
  0f54: v_add_f32_e32 v31, v32, v31
  0f58: v_mul_legacy_f32_e32 v32, v27, v27
  0f5c: v_fmac_f32_e32 v32, v31, v31
  0f60: v_fmac_f32_e32 v32, v33, v33
  0f64: v_rsq_f32_e32 v34, v32
  0f68: v_mul_legacy_f32_e32 v32, v31, v34
  0f6c: v_mul_legacy_f32_e32 v31, v27, v34
  0f70: v_mul_legacy_f32_e32 v33, v34, v33
L_0f74:
  0f74: s_andn2_b64 exec, s[10:11], exec
  0f78: s_cbranch_execz 31                                   ; -> L_0ff8
  0f7c: v_cvt_f32_ubyte0_e32 v31, v27
  0f80: v_cvt_f32_ubyte1_e32 v27, v27
  0f84: v_fma_f32 v31, 0x3c008081, v31, -1.0                 ; 0x3c008081=0.007843138f
  0f90: v_fma_f32 v27, 0x3c008081, v27, -1.0                 ; 0x3c008081=0.007843138f
  0f9c: v_sub_f32_e64 v32, 1.0, |v31|
  0fa4: v_cmp_le_f32_e64 s[8:9], 0, v27
  0fac: v_sub_f32_e64 v33, v32, |v27|
  0fb4: v_max_f32_e64 v32, -v33, -v33 clamp
  0fbc: v_cndmask_b32_e64 v34, v32, -v32, s[8:9]
  0fc4: v_cmp_le_f32_e64 s[8:9], 0, v31
  0fcc: v_add_f32_e32 v27, v34, v27
  0fd0: v_cndmask_b32_e64 v32, v32, -v32, s[8:9]
  0fd8: v_add_f32_e32 v31, v32, v31
  0fdc: v_mul_legacy_f32_e32 v32, v27, v27
  0fe0: v_fmac_f32_e32 v32, v31, v31
  0fe4: v_fmac_f32_e32 v32, v33, v33
  0fe8: v_rsq_f32_e32 v34, v32
  0fec: v_mul_legacy_f32_e32 v32, v31, v34
  0ff0: v_mul_legacy_f32_e32 v31, v27, v34
  0ff4: v_mul_legacy_f32_e32 v33, v34, v33
L_0ff8:
  0ff8: s_mov_b64 exec, s[10:11]
L_0ffc:
  0ffc: s_andn2_b64 exec, s[12:13], exec
  1000: s_cbranch_execz 49                                   ; -> L_10c8
  1004: v_mov_b32_e32 v33, 0
  1008: s_mov_b64 s[14:15], exec
  100c: v_mov_b32_e32 v31, v33
  1010: v_mov_b32_e32 v32, v33
  1014: v_cmpx_eq_u32_e32 7, v26
  1018: s_cbranch_execz 43                                   ; -> L_10c8
  101c: v_lshrrev_b32_e32 v31, 3, v18
  1020: v_lshrrev_b32_e32 v32, 7, v18
  1024: s_mov_b64 s[16:17], exec
  1028: s_mov_b64 s[18:19], exec
  102c: v_and_b32_e32 v31, 60, v31
  1030: v_mul_lo_u32 v27, v31, v27
  1038: v_and_b32_e32 v31, 0x1fffffc, v32
  1040: v_add_nc_u32_e32 v27, v27, v31
  1044: s_nop 0
L_1048:
  1048: v_readfirstlane_b32 s8, v15
  104c: v_cmpx_eq_u32_e32 s8, v15
  1050: s_load_dwordx4 s[8:11], s[6:7], s8
  1058: s_waitcnt lgkmcnt(0)
  105c: s_nop 0
  1060: s_nop 0
  1064: s_nop 0
  1068: buffer_load_dword v31, v27, s[8:11], 0 offen
  1070: s_andn2_wrexec_b64 s[18:19], s[18:19]
  1074: s_cbranch_execnz -12                                 ; -> L_1048
  1078: s_mov_b64 exec, s[16:17]
  107c: s_waitcnt vmcnt(0)
  1080: v_and_b32_e32 v27, 0x3ff, v31
  1088: v_bfe_u32 v32, v31, 10, 10
  1090: v_bfe_u32 v31, v31, 20, 10
  1098: v_cvt_f32_u32_e32 v27, v27
  109c: v_cvt_f32_u32_e32 v33, v32
  10a0: v_cvt_f32_u32_e32 v34, v31
  10a4: v_fma_f32 v32, 0x3b002008, v27, -1.0                 ; 0x3b002008=0.001955034f
  10b0: v_fma_f32 v31, 0x3b002008, v33, -1.0                 ; 0x3b002008=0.001955034f
  10bc: v_fma_f32 v33, 0x3b002008, v34, -1.0                 ; 0x3b002008=0.001955034f
L_10c8:
  10c8: s_mov_b64 exec, s[12:13]
  10cc: s_waitcnt vmcnt(0)
  10d0: v_mov_b32_e32 v37, 0
  10d4: v_mov_b32_e32 v36, v37
  10d8: v_mov_b32_e32 v35, v37
  10dc: v_mov_b32_e32 v34, v37
  10e0: v_mov_b32_e32 v40, v37
  10e4: v_mov_b32_e32 v39, v37
  10e8: v_mov_b32_e32 v38, v37
  10ec: s_and_saveexec_b64 s[12:13], vcc
  10f0: s_cbranch_execz 32                                   ; -> L_1174
  10f4: s_mov_b64 s[14:15], exec
  10f8: s_mov_b64 s[16:17], exec
  10fc: s_nop 0
L_1100:
  1100: v_readfirstlane_b32 s8, v15
  1104: v_cmpx_eq_u32_e32 s8, v15
  1108: s_load_dwordx4 s[8:11], s[6:7], s8
  1110: s_waitcnt lgkmcnt(0)
  1114: s_nop 0
  1118: s_nop 0
  111c: s_nop 0
  1120: buffer_load_dwordx4 v[34:37], off, s[8:11], 0 offset:96
  1128: s_andn2_wrexec_b64 s[16:17], s[16:17]
  112c: s_cbranch_execnz -12                                 ; -> L_1100
  1130: s_mov_b64 exec, s[14:15]
  1134: s_mov_b64 s[14:15], exec
  1138: s_mov_b64 s[16:17], exec
  113c: s_nop 0
L_1140:
  1140: v_readfirstlane_b32 s8, v15
  1144: v_cmpx_eq_u32_e32 s8, v15
  1148: s_load_dwordx4 s[8:11], s[6:7], s8
  1150: s_waitcnt lgkmcnt(0)
  1154: s_nop 0
  1158: s_nop 0
  115c: s_nop 0
  1160: buffer_load_dwordx3 v[38:40], off, s[8:11], 0 offset:112
  1168: s_andn2_wrexec_b64 s[16:17], s[16:17]
  116c: s_cbranch_execnz -12                                 ; -> L_1140
  1170: s_mov_b64 exec, s[14:15]
L_1174:
  1174: s_mov_b64 exec, s[12:13]
  1178: s_waitcnt vmcnt(1)
  117c: v_mov_b32_e32 v27, v36
  1180: s_and_saveexec_b64 s[0:1], s[0:1]
  1184: s_cbranch_execz 24                                   ; -> L_11e8
  1188: v_lshrrev_b32_e32 v27, 3, v17
  118c: v_lshrrev_b32_e32 v17, 7, v17
  1190: s_mov_b64 s[12:13], exec
  1194: s_mov_b64 s[14:15], exec
  1198: v_and_b32_e32 v27, 60, v27
  119c: v_and_b32_e32 v17, 0x1fffffc, v17
  11a4: v_mul_lo_u32 v27, v27, v16
  11ac: v_add_nc_u32_e32 v17, v27, v17
L_11b0:
  11b0: v_readfirstlane_b32 s8, v15
  11b4: v_cmpx_eq_u32_e32 s8, v15
  11b8: s_load_dwordx4 s[8:11], s[6:7], s8
  11c0: s_waitcnt lgkmcnt(0)
  11c4: s_nop 0
  11c8: s_nop 0
  11cc: s_nop 0
  11d0: buffer_load_dwordx3 v[41:43], v17, s[8:11], 0 offen
  11d8: s_andn2_wrexec_b64 s[14:15], s[14:15]
  11dc: s_cbranch_execnz -12                                 ; -> L_11b0
  11e0: s_mov_b64 exec, s[12:13]
  11e4: s_waitcnt vmcnt(1)
L_11e8:
  11e8: s_andn2_b64 exec, s[0:1], exec
  11ec: s_cbranch_execz 53                                   ; -> L_12c4
  11f0: s_waitcnt vmcnt(0)
  11f4: v_mov_b32_e32 v43, 0
  11f8: v_mov_b32_e32 v42, v43
  11fc: v_mov_b32_e32 v41, v43
  1200: s_and_saveexec_b64 s[12:13], vcc
  1204: s_cbranch_execz 47                                   ; -> L_12c4
  1208: v_lshrrev_b32_e32 v36, 3, v17
  120c: v_lshrrev_b32_e32 v17, 7, v17
  1210: s_mov_b64 s[14:15], exec
  1214: s_mov_b64 s[16:17], exec
  1218: v_and_b32_e32 v36, 60, v36
  121c: v_and_b32_e32 v17, 0x1fffffc, v17
  1224: v_mul_lo_u32 v36, v36, v16
  122c: v_add_nc_u32_e32 v17, v36, v17
L_1230:
  1230: v_readfirstlane_b32 s8, v15
  1234: v_cmpx_eq_u32_e32 s8, v15
  1238: s_load_dwordx4 s[8:11], s[6:7], s8
  1240: s_waitcnt lgkmcnt(0)
  1244: s_nop 0
  1248: s_nop 0
  124c: s_nop 0
  1250: buffer_load_dwordx2 v[41:42], v17, s[8:11], 0 offen
  1258: s_andn2_wrexec_b64 s[16:17], s[16:17]
  125c: s_cbranch_execnz -12                                 ; -> L_1230
  1260: s_mov_b64 exec, s[14:15]
  1264: s_waitcnt vmcnt(0)
  1268: v_lshlrev_b32_e32 v17, 8, v42
  126c: v_lshrrev_b32_e32 v36, 8, v41
  1270: s_mov_b64 s[8:9], exec
  1274: v_perm_b32 v17, v17, v41, 0xc060500
  1280: v_cvt_f32_u32_e32 v36, v36
  1284: v_cvt_f32_u32_sdwa v41, v42 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  128c: v_cvt_f32_u32_e32 v17, v17
  1290: v_fmac_f32_e32 v34, v36, v38
  1294: v_fmac_f32_e32 v27, v41, v40
  1298: v_fmac_f32_e32 v35, v17, v39
  129c: v_cmpx_ne_u32_e32 0, v37
  12a0: v_cmp_eq_u32_e32 vcc, 1, v37
  12a4: v_cndmask_b32_e32 v17, v34, v35, vcc
  12a8: v_cndmask_b32_e32 v35, v35, v27, vcc
  12ac: v_cndmask_b32_e32 v34, v27, v34, vcc
  12b0: v_mov_b32_e32 v27, v17
  12b4: s_mov_b64 exec, s[8:9]
  12b8: v_mov_b32_e32 v43, v34
  12bc: v_mov_b32_e32 v42, v35
  12c0: v_mov_b32_e32 v41, v27
L_12c4:
  12c4: s_mov_b64 exec, s[0:1]
  12c8: v_nop
  12cc: s_and_saveexec_b64 s[8:9], s[2:3]
  12d0: s_cbranch_execz 94                                   ; -> L_144c
  12d4: v_lshrrev_b32_e32 v17, 3, v18
  12d8: v_lshrrev_b32_e32 v18, 7, v18
  12dc: s_mov_b64 s[10:11], exec
  12e0: s_mov_b64 s[12:13], exec
  12e4: v_and_b32_e32 v17, 60, v17
  12e8: v_mul_lo_u32 v16, v17, v16
  12f0: v_and_b32_e32 v17, 0x1fffffc, v18
  12f8: v_add_nc_u32_e32 v17, v16, v17
  12fc: s_nop 0
L_1300:
  1300: v_readfirstlane_b32 s0, v15
  1304: v_cmpx_eq_u32_e32 s0, v15
  1308: s_load_dwordx4 s[0:3], s[6:7], s0
  1310: s_waitcnt lgkmcnt(0)
  1314: s_nop 0
  1318: s_nop 0
  131c: s_nop 0
  1320: buffer_load_dword v16, v17, s[0:3], 0 offen
  1328: s_andn2_wrexec_b64 s[12:13], s[12:13]
  132c: s_cbranch_execnz -12                                 ; -> L_1300
  1330: s_mov_b64 exec, s[10:11]
  1334: v_nop
  1338: s_mov_b64 s[0:1], exec
  133c: s_waitcnt vmcnt(0)
  1340: v_cmpx_gt_i32_e32 0, v16
  1344: s_cbranch_execz 33                                   ; -> L_13cc
  1348: v_and_b32_e32 v17, 0x3ff, v16
  1350: v_bfe_u32 v16, v16, 10, 10
  1358: v_cvt_f32_u32_e32 v17, v17
  135c: v_cvt_f32_u32_e32 v16, v16
  1360: v_fma_f32 v17, 0x3b002008, v17, -1.0                 ; 0x3b002008=0.001955034f
  136c: v_fma_f32 v16, 0x3b002008, v16, -1.0                 ; 0x3b002008=0.001955034f
  1378: v_sub_f32_e64 v18, 1.0, |v17|
  1380: v_cmp_le_f32_e32 vcc, 0, v16
  1384: v_sub_f32_e64 v18, v18, |v16|
  138c: v_max_f32_e64 v26, -v18, -v18 clamp
  1394: v_cndmask_b32_e64 v27, v26, -v26, vcc
  139c: v_cmp_le_f32_e32 vcc, 0, v17
  13a0: v_add_f32_e32 v16, v27, v16
  13a4: v_cndmask_b32_e64 v26, v26, -v26, vcc
  13ac: v_add_f32_e32 v17, v26, v17
  13b0: v_mul_legacy_f32_e32 v26, v16, v16
  13b4: v_fmac_f32_e32 v26, v17, v17
  13b8: v_fmac_f32_e32 v26, v18, v18
  13bc: v_rsq_f32_e32 v26, v26
  13c0: v_mul_legacy_f32_e32 v27, v17, v26
  13c4: v_mul_legacy_f32_e32 v34, v16, v26
  13c8: v_mul_legacy_f32_e32 v35, v26, v18
L_13cc:
  13cc: s_andn2_b64 exec, s[0:1], exec
  13d0: s_cbranch_execz 29                                   ; -> L_1448
  13d4: v_cvt_f32_ubyte0_e32 v17, v16
  13d8: v_cvt_f32_ubyte1_e32 v16, v16
  13dc: v_fma_f32 v17, 0x3c008081, v17, -1.0                 ; 0x3c008081=0.007843138f
  13e8: v_fma_f32 v16, 0x3c008081, v16, -1.0                 ; 0x3c008081=0.007843138f
  13f4: v_sub_f32_e64 v18, 1.0, |v17|
  13fc: v_cmp_le_f32_e32 vcc, 0, v16
  1400: v_sub_f32_e64 v18, v18, |v16|
  1408: v_max_f32_e64 v26, -v18, -v18 clamp
  1410: v_cndmask_b32_e64 v27, v26, -v26, vcc
  1418: v_cmp_le_f32_e32 vcc, 0, v17
  141c: v_add_f32_e32 v16, v27, v16
  1420: v_cndmask_b32_e64 v26, v26, -v26, vcc
  1428: v_add_f32_e32 v17, v26, v17
  142c: v_mul_legacy_f32_e32 v26, v16, v16
  1430: v_fmac_f32_e32 v26, v17, v17
  1434: v_fmac_f32_e32 v26, v18, v18
  1438: v_rsq_f32_e32 v26, v26
  143c: v_mul_legacy_f32_e32 v27, v17, v26
  1440: v_mul_legacy_f32_e32 v34, v16, v26
  1444: v_mul_legacy_f32_e32 v35, v26, v18
L_1448:
  1448: s_mov_b64 exec, s[0:1]
L_144c:
  144c: s_andn2_b64 exec, s[8:9], exec
  1450: s_cbranch_execz 49                                   ; -> L_1518
  1454: v_mov_b32_e32 v35, 0
  1458: s_mov_b64 s[10:11], exec
  145c: v_mov_b32_e32 v34, v35
  1460: v_mov_b32_e32 v27, v35
  1464: v_cmpx_eq_u32_e32 7, v26
  1468: s_cbranch_execz 43                                   ; -> L_1518
  146c: v_lshrrev_b32_e32 v17, 3, v18
  1470: v_lshrrev_b32_e32 v18, 7, v18
  1474: s_mov_b64 s[12:13], exec
  1478: s_mov_b64 s[14:15], exec
  147c: v_and_b32_e32 v17, 60, v17
  1480: v_mul_lo_u32 v16, v17, v16
  1488: v_and_b32_e32 v17, 0x1fffffc, v18
  1490: v_add_nc_u32_e32 v16, v16, v17
  1494: s_nop 0
L_1498:
  1498: v_readfirstlane_b32 s0, v15
  149c: v_cmpx_eq_u32_e32 s0, v15
  14a0: s_load_dwordx4 s[0:3], s[6:7], s0
  14a8: s_waitcnt lgkmcnt(0)
  14ac: s_nop 0
  14b0: s_nop 0
  14b4: s_nop 0
  14b8: buffer_load_dword v17, v16, s[0:3], 0 offen
  14c0: s_andn2_wrexec_b64 s[14:15], s[14:15]
  14c4: s_cbranch_execnz -12                                 ; -> L_1498
  14c8: s_mov_b64 exec, s[12:13]
  14cc: s_waitcnt vmcnt(0)
  14d0: v_and_b32_e32 v16, 0x3ff, v17
  14d8: v_bfe_u32 v18, v17, 10, 10
  14e0: v_bfe_u32 v17, v17, 20, 10
  14e8: v_cvt_f32_u32_e32 v16, v16
  14ec: v_cvt_f32_u32_e32 v18, v18
  14f0: v_cvt_f32_u32_e32 v17, v17
  14f4: v_fma_f32 v27, 0x3b002008, v16, -1.0                 ; 0x3b002008=0.001955034f
  1500: v_fma_f32 v34, 0x3b002008, v18, -1.0                 ; 0x3b002008=0.001955034f
  150c: v_fma_f32 v35, 0x3b002008, v17, -1.0                 ; 0x3b002008=0.001955034f
L_1518:
  1518: s_mov_b64 exec, s[8:9]
  151c: v_mul_legacy_f32_e32 v16, v20, v14
  1520: v_mul_legacy_f32_e32 v17, v21, v14
  1524: v_mul_legacy_f32_e32 v18, v22, v14
  1528: v_mul_legacy_f32_e32 v36, v23, v14
  152c: s_waitcnt vmcnt(0)
  1530: v_mul_legacy_f32_e32 v38, v25, v14
  1534: v_mul_legacy_f32_e32 v40, v24, v14
  1538: v_fmac_f32_e32 v16, v28, v12
  153c: v_fmac_f32_e32 v17, v29, v12
  1540: v_fmac_f32_e32 v18, v30, v12
  1544: v_fmac_f32_e32 v36, v32, v12
  1548: v_fmac_f32_e32 v38, v31, v12
  154c: v_fmac_f32_e32 v40, v33, v12
  1550: v_fmac_f32_e32 v16, v41, v13
  1554: v_fmac_f32_e32 v17, v42, v13
  1558: v_fmac_f32_e32 v18, v43, v13
  155c: v_fmac_f32_e32 v36, v27, v13
  1560: v_fmac_f32_e32 v38, v34, v13
  1564: v_fmac_f32_e32 v40, v35, v13
  1568: s_mov_b64 s[8:9], exec
  156c: s_mov_b64 s[10:11], exec
L_1570:
  1570: v_readfirstlane_b32 s0, v15
  1574: v_cmpx_eq_u32_e32 s0, v15
  1578: s_load_dwordx4 s[0:3], s[6:7], s0
  1580: s_waitcnt lgkmcnt(0)
  1584: s_nop 0
  1588: s_nop 0
  158c: s_nop 0
  1590: buffer_load_dword v20, off, s[0:3], 0 offset:4
  1598: s_andn2_wrexec_b64 s[10:11], s[10:11]
  159c: s_cbranch_execnz -12                                 ; -> L_1570
  15a0: s_mov_b64 exec, s[8:9]
  15a4: s_waitcnt vmcnt(0)
  15a8: v_and_b32_e32 v22, 31, v20
  15ac: v_cmp_eq_u32_e32 vcc, 6, v22
  15b0: s_and_saveexec_b64 s[8:9], vcc
  15b4: s_cbranch_execz 27                                   ; -> L_1624
  15b8: v_lshrrev_b32_e32 v21, 3, v20
  15bc: v_lshrrev_b32_e32 v23, 7, v20
  15c0: s_mov_b64 s[10:11], exec
  15c4: s_mov_b64 s[12:13], exec
  15c8: v_and_b32_e32 v21, 60, v21
  15cc: v_and_b32_e32 v23, 0x1fffffc, v23
  15d4: v_mul_lo_u32 v21, v21, v19
  15dc: v_add_nc_u32_e32 v21, v21, v23
L_15e0:
  15e0: v_readfirstlane_b32 s0, v15
  15e4: v_cmpx_eq_u32_e32 s0, v15
  15e8: s_load_dwordx4 s[0:3], s[6:7], s0
  15f0: s_waitcnt lgkmcnt(0)
  15f4: s_nop 0
  15f8: s_nop 0
  15fc: s_nop 0
  1600: buffer_load_dword v23, v21, s[0:3], 0 offen
  1608: s_andn2_wrexec_b64 s[12:13], s[12:13]
  160c: s_cbranch_execnz -12                                 ; -> L_15e0
  1610: s_mov_b64 exec, s[10:11]
  1614: s_waitcnt vmcnt(0)
  1618: v_cvt_f32_ubyte3_e32 v21, v23
  161c: v_mul_legacy_f32_e32 v21, 0x3b808081, v21            ; 0x3b808081=0.003921569f
L_1624:
  1624: s_andn2_b64 exec, s[8:9], exec
  1628: s_cbranch_execz 28                                   ; -> L_169c
  162c: v_mov_b32_e32 v21, 0
  1630: s_mov_b64 s[10:11], exec
  1634: v_cmpx_eq_u32_e32 4, v22
  1638: s_cbranch_execz 24                                   ; -> L_169c
  163c: v_lshrrev_b32_e32 v21, 3, v20
  1640: v_lshrrev_b32_e32 v23, 7, v20
  1644: s_mov_b64 s[12:13], exec
  1648: s_mov_b64 s[14:15], exec
  164c: v_and_b32_e32 v21, 60, v21
  1650: v_and_b32_e32 v23, 0x1fffffc, v23
  1658: v_mul_lo_u32 v21, v21, v19
  1660: v_add_nc_u32_e32 v23, v21, v23
  1664: s_nop 0
L_1668:
  1668: v_readfirstlane_b32 s0, v15
  166c: v_cmpx_eq_u32_e32 s0, v15
  1670: s_load_dwordx4 s[0:3], s[6:7], s0
  1678: s_waitcnt lgkmcnt(0)
  167c: s_nop 0
  1680: s_nop 0
  1684: s_nop 0
  1688: buffer_load_dword v21, v23, s[0:3], 0 offen offset:12
  1690: s_andn2_wrexec_b64 s[14:15], s[14:15]
  1694: s_cbranch_execnz -12                                 ; -> L_1668
  1698: s_mov_b64 exec, s[12:13]
L_169c:
  169c: s_mov_b64 exec, s[8:9]
  16a0: s_and_saveexec_b64 s[8:9], vcc
  16a4: s_cbranch_execz 27                                   ; -> L_1714
  16a8: v_lshrrev_b32_e32 v23, 3, v20
  16ac: v_lshrrev_b32_e32 v24, 7, v20
  16b0: s_mov_b64 s[10:11], exec
  16b4: s_mov_b64 s[12:13], exec
  16b8: v_and_b32_e32 v23, 60, v23
  16bc: v_and_b32_e32 v24, 0x1fffffc, v24
  16c4: v_mul_lo_u32 v23, v23, v19
  16cc: v_add_nc_u32_e32 v23, v23, v24
L_16d0:
  16d0: v_readfirstlane_b32 s0, v15
  16d4: v_cmpx_eq_u32_e32 s0, v15
  16d8: s_load_dwordx4 s[0:3], s[6:7], s0
  16e0: s_waitcnt lgkmcnt(0)
  16e4: s_nop 0
  16e8: s_nop 0
  16ec: s_nop 0
  16f0: buffer_load_dword v24, v23, s[0:3], 0 offen
  16f8: s_andn2_wrexec_b64 s[12:13], s[12:13]
  16fc: s_cbranch_execnz -12                                 ; -> L_16d0
  1700: s_mov_b64 exec, s[10:11]
  1704: s_waitcnt vmcnt(0)
  1708: v_cvt_f32_ubyte3_e32 v23, v24
  170c: v_mul_legacy_f32_e32 v23, 0x3b808081, v23            ; 0x3b808081=0.003921569f
L_1714:
  1714: s_andn2_b64 exec, s[8:9], exec
  1718: s_cbranch_execz 28                                   ; -> L_178c
  171c: v_mov_b32_e32 v23, 0
  1720: s_mov_b64 s[10:11], exec
  1724: v_cmpx_eq_u32_e32 4, v22
  1728: s_cbranch_execz 24                                   ; -> L_178c
  172c: v_lshrrev_b32_e32 v23, 3, v20
  1730: v_lshrrev_b32_e32 v24, 7, v20
  1734: s_mov_b64 s[12:13], exec
  1738: s_mov_b64 s[14:15], exec
  173c: v_and_b32_e32 v23, 60, v23
  1740: v_and_b32_e32 v24, 0x1fffffc, v24
  1748: v_mul_lo_u32 v23, v23, v19
  1750: v_add_nc_u32_e32 v24, v23, v24
  1754: s_nop 0
L_1758:
  1758: v_readfirstlane_b32 s0, v15
  175c: v_cmpx_eq_u32_e32 s0, v15
  1760: s_load_dwordx4 s[0:3], s[6:7], s0
  1768: s_waitcnt lgkmcnt(0)
  176c: s_nop 0
  1770: s_nop 0
  1774: s_nop 0
  1778: buffer_load_dword v23, v24, s[0:3], 0 offen offset:12
  1780: s_andn2_wrexec_b64 s[14:15], s[14:15]
  1784: s_cbranch_execnz -12                                 ; -> L_1758
  1788: s_mov_b64 exec, s[12:13]
L_178c:
  178c: s_mov_b64 exec, s[8:9]
  1790: s_and_saveexec_b64 s[8:9], vcc
  1794: s_cbranch_execz 27                                   ; -> L_1804
  1798: v_lshrrev_b32_e32 v22, 3, v20
  179c: v_lshrrev_b32_e32 v20, 7, v20
  17a0: s_mov_b64 s[10:11], exec
  17a4: s_mov_b64 s[12:13], exec
  17a8: v_and_b32_e32 v22, 60, v22
  17ac: v_and_b32_e32 v20, 0x1fffffc, v20
  17b4: v_mul_lo_u32 v19, v22, v19
  17bc: v_add_nc_u32_e32 v19, v19, v20
L_17c0:
  17c0: v_readfirstlane_b32 s0, v15
  17c4: v_cmpx_eq_u32_e32 s0, v15
  17c8: s_load_dwordx4 s[0:3], s[6:7], s0
  17d0: s_waitcnt lgkmcnt(0)
  17d4: s_nop 0
  17d8: s_nop 0
  17dc: s_nop 0
  17e0: buffer_load_dword v20, v19, s[0:3], 0 offen
  17e8: s_andn2_wrexec_b64 s[12:13], s[12:13]
  17ec: s_cbranch_execnz -12                                 ; -> L_17c0
  17f0: s_mov_b64 exec, s[10:11]
  17f4: s_waitcnt vmcnt(0)
  17f8: v_cvt_f32_ubyte3_e32 v15, v20
  17fc: v_mul_legacy_f32_e32 v24, 0x3b808081, v15            ; 0x3b808081=0.003921569f
L_1804:
  1804: s_andn2_b64 exec, s[8:9], exec
  1808: s_cbranch_execz 28                                   ; -> L_187c
  180c: v_mov_b32_e32 v24, 0
  1810: s_mov_b64 s[10:11], exec
  1814: v_cmpx_eq_u32_e32 4, v22
  1818: s_cbranch_execz 24                                   ; -> L_187c
  181c: v_lshrrev_b32_e32 v22, 3, v20
  1820: v_lshrrev_b32_e32 v20, 7, v20
  1824: s_mov_b64 s[12:13], exec
  1828: s_mov_b64 s[14:15], exec
  182c: v_and_b32_e32 v22, 60, v22
  1830: v_and_b32_e32 v20, 0x1fffffc, v20
  1838: v_mul_lo_u32 v19, v22, v19
  1840: v_add_nc_u32_e32 v19, v19, v20
  1844: s_nop 0
L_1848:
  1848: v_readfirstlane_b32 s0, v15
  184c: v_cmpx_eq_u32_e32 s0, v15
  1850: s_load_dwordx4 s[0:3], s[6:7], s0
  1858: s_waitcnt lgkmcnt(0)
  185c: s_nop 0
  1860: s_nop 0
  1864: s_nop 0
  1868: buffer_load_dword v24, v19, s[0:3], 0 offen offset:12
  1870: s_andn2_wrexec_b64 s[14:15], s[14:15]
  1874: s_cbranch_execnz -12                                 ; -> L_1848
  1878: s_mov_b64 exec, s[12:13]
L_187c:
  187c: s_mov_b64 exec, s[8:9]
  1880: s_waitcnt vmcnt(0)
  1884: v_mul_legacy_f32_e32 v21, v21, v14
  1888: v_fmac_f32_e32 v21, v23, v12
  188c: v_fmac_f32_e32 v21, v24, v13
  1890: v_cmpx_lt_f32_e32 0, v21
  1894: s_cbranch_execz 0x6ae                                ; -> L_3350
  1898: s_load_dwordx8 s[12:19], s[56:57], 0x160
  18a0: s_mov_b64 s[0:1], exec
  18a4: s_waitcnt lgkmcnt(0)
  18a8: image_load v[12:15], v[0:1], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  18b0: s_waitcnt vmcnt(0)
  18b4: v_mul_legacy_f32_e32 v19, 0x437f0000, v15            ; 0x437f0000=255f
  18bc: v_cvt_u32_f32_e32 v19, v19
  18c0: v_and_b32_e32 v20, 31, v19
  18c4: v_cmpx_lt_f32_e32 0x3d25aee6, v12                    ; 0x3d25aee6=0.04045f
  18cc: v_add_f32_e32 v12, 0x3d6147ae, v12                   ; 0x3d6147ae=0.055f
  18d4: v_mul_legacy_f32_e32 v12, 0x3f72a76f, v12            ; 0x3f72a76f=0.9478673f
  18dc: v_log_f32_e32 v12, v12
  18e0: v_mul_legacy_f32_e32 v12, 0x4019999a, v12            ; 0x4019999a=2.4f
  18e8: v_exp_f32_e32 v12, v12
  18ec: s_andn2_b64 exec, s[0:1], exec
  18f0: v_mul_legacy_f32_e32 v12, 0x3d9e8391, v12            ; 0x3d9e8391=0.07739938f
  18f8: s_mov_b64 exec, s[0:1]
  18fc: s_mov_b64 s[0:1], exec
  1900: v_cmpx_lt_f32_e32 0x3d25aee6, v13                    ; 0x3d25aee6=0.04045f
  1908: v_add_f32_e32 v13, 0x3d6147ae, v13                   ; 0x3d6147ae=0.055f
  1910: v_mul_legacy_f32_e32 v13, 0x3f72a76f, v13            ; 0x3f72a76f=0.9478673f
  1918: v_log_f32_e32 v13, v13
  191c: v_mul_legacy_f32_e32 v13, 0x4019999a, v13            ; 0x4019999a=2.4f
  1924: v_exp_f32_e32 v13, v13
  1928: s_andn2_b64 exec, s[0:1], exec
  192c: v_mul_legacy_f32_e32 v13, 0x3d9e8391, v13            ; 0x3d9e8391=0.07739938f
  1934: s_mov_b64 exec, s[0:1]
  1938: s_mov_b64 s[0:1], exec
  193c: v_cmpx_lt_f32_e32 0x3d25aee6, v14                    ; 0x3d25aee6=0.04045f
  1944: v_add_f32_e32 v14, 0x3d6147ae, v14                   ; 0x3d6147ae=0.055f
  194c: v_mul_legacy_f32_e32 v14, 0x3f72a76f, v14            ; 0x3f72a76f=0.9478673f
  1954: v_log_f32_e32 v14, v14
  1958: v_mul_legacy_f32_e32 v14, 0x4019999a, v14            ; 0x4019999a=2.4f
  1960: v_exp_f32_e32 v14, v14
  1964: s_andn2_b64 exec, s[0:1], exec
  1968: v_mul_legacy_f32_e32 v14, 0x3d9e8391, v14            ; 0x3d9e8391=0.07739938f
  1970: s_mov_b64 exec, s[0:1]
  1974: v_and_b32_e32 v22, 28, v19
  1978: v_and_b32_e32 v19, 15, v19
  197c: v_cmp_eq_u32_e32 vcc, 0, v22
  1980: v_cmp_eq_u32_e64 s[0:1], 4, v22
  1988: v_cmp_eq_u32_e64 s[2:3], 8, v22
  1990: v_cmp_eq_u32_e64 s[8:9], 12, v19
  1998: v_mov_b32_e32 v19, 0
  199c: s_or_b64 s[0:1], s[0:1], vcc
  19a0: s_or_b64 s[0:1], s[2:3], s[0:1]
  19a4: s_or_b64 s[0:1], s[8:9], s[0:1]
  19a8: s_xor_b64 s[0:1], s[0:1], -1
  19ac: s_and_saveexec_b64 s[2:3], s[0:1]
  19b0: v_mov_b32_e32 v19, 0x2000
  19b8: s_mov_b64 s[8:9], exec
  19bc: v_cmpx_ne_u32_e32 29, v20
  19c0: v_subrev_nc_u32_e32 v19, 21, v20
  19c4: v_add_nc_u32_e32 v20, -13, v20
  19c8: v_cmp_gt_u32_e32 vcc, 2, v19
  19cc: v_cmp_lt_u32_e64 s[0:1], 7, v20
  19d4: s_and_b64 s[0:1], s[0:1], vcc
  19d8: v_cndmask_b32_e64 v19, 0, 0x400, s[0:1]
  19e4: s_mov_b64 exec, s[2:3]
  19e8: s_load_dwordx4 s[20:23], s[4:5], 32
  19f0: s_load_dwordx4 s[0:3], s[4:5], 0x180
  19f8: s_load_dwordx4 s[8:11], s[4:5], 0x500
  1a00: s_load_dwordx8 s[28:35], s[4:5], 0x760
  1a08: s_load_dwordx4 s[44:47], s[4:5], 0x220
  1a10: s_load_dwordx4 s[48:51], s[4:5], 0x300
  1a18: v_cmp_ne_u32_e32 vcc, 1, v11
  1a1c: v_mul_lo_u32 v45, 92, v11
  1a28: v_mul_legacy_f32_e32 v43, v38, v38
  1a2c: v_mov_b32_e32 v30, 1.0
  1a30: v_mov_b32_e32 v34, 0
  1a34: v_cndmask_b32_e64 v31, 0, 1.0, vcc
  1a3c: s_mov_b64 s[60:61], exec
  1a40: v_fmac_f32_e32 v43, v36, v36
  1a44: v_mov_b32_e32 v42, v30
  1a48: v_add_nc_u32_e32 v37, 0x90, v45
  1a50: v_add_nc_u32_e32 v39, 0x94, v45
  1a58: v_add_nc_u32_e32 v41, 0x98, v45
  1a60: v_fmac_f32_e32 v43, v40, v40
  1a64: v_add_nc_u32_e32 v44, 0xa0, v45
  1a6c: s_waitcnt lgkmcnt(0)
  1a70: buffer_load_dword v6, v6, s[20:23], 0 idxen offset:356
  1a78: v_nop
  1a7c: s_load_dwordx8 s[20:27], s[56:57], 0x140
  1a84: v_add_nc_u32_e32 v46, 0xb0, v45
  1a8c: v_rsq_f32_e32 v43, v43
  1a90: v_add_nc_u32_e32 v48, 0xb8, v45
  1a98: v_add_nc_u32_e32 v51, 0xc0, v45
  1aa0: v_add_nc_u32_e32 v53, 0xd0, v45
  1aa8: v_add_nc_u32_e32 v55, 0xd8, v45
  1ab0: v_mov_b32_e32 v67, v30
  1ab4: s_mov_b64 s[62:63], exec
  1ab8: s_mov_b32 s81, 0x3b808081                            ; 0x3b808081=0.003921569f
  1ac0: s_mov_b32 s82, 0x3f733333                            ; 0x3f733333=0.95f
  1ac8: s_mov_b32 s83, 0x3d4cccd0                            ; 0x3d4cccd0=0.05000001f
  1ad0: v_mul_legacy_f32_e32 v61, v43, v36
  1ad4: v_mul_legacy_f32_e32 v62, v43, v38
  1ad8: v_mul_legacy_f32_e32 v63, v43, v40
  1adc: s_waitcnt lgkmcnt(0)
  1ae0: image_load v[27:29], v[0:1], s[20:27] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  1ae8: s_waitcnt vmcnt(1)
  1aec: buffer_load_dwordx3 v[58:60], v6, s[0:3], 0 idxen
  1af4: v_lshlrev_b32_e32 v6, 4, v10
  1af8: buffer_load_dwordx4 v[22:25], v[5:6], s[8:11], 0 idxen offen offset:448
  1b00: buffer_load_dword v26, v5, s[8:11], 0 idxen offset:160
  1b08: s_waitcnt vmcnt(3)
  1b0c: v_mul_legacy_f32_e32 v6, 0x437f0000, v27             ; 0x437f0000=255f
  1b14: v_mul_legacy_f32_e32 v20, 0x437f0000, v28            ; 0x437f0000=255f
  1b1c: v_mul_legacy_f32_e32 v27, 0x437f0000, v29            ; 0x437f0000=255f
  1b24: v_cvt_u32_f32_e32 v6, v6
  1b28: v_cvt_u32_f32_e32 v20, v20
  1b2c: v_cvt_u32_f32_e32 v27, v27
  1b30: v_lshl_or_b32 v6, v20, 8, v6
  1b38: v_lshl_or_b32 v20, v27, 16, v6
  1b40: v_and_b32_e32 v6, 0xfff, v6
  1b48: v_bfe_u32 v20, v20, 12, 12
  1b50: v_cvt_f32_u32_e32 v6, v6
  1b54: v_cvt_f32_u32_e32 v20, v20
  1b58: v_fma_f32 v6, 0x3a000801, v6, -1.0                   ; 0x3a000801=0.0004884005f
  1b64: v_fma_f32 v20, 0x3a000801, v20, -1.0                 ; 0x3a000801=0.0004884005f
  1b70: v_sub_f32_e64 v27, 1.0, |v6|
  1b78: v_cmp_le_f32_e32 vcc, 0, v20
  1b7c: v_sub_f32_e64 v29, v27, |v20|
  1b84: v_mov_b32_e32 v27, 0
  1b88: v_max_f32_e64 v11, -v29, -v29 clamp
  1b90: v_mov_b32_e32 v32, v27
  1b94: v_mov_b32_e32 v28, v27
  1b98: v_cndmask_b32_e64 v33, v11, -v11, vcc
  1ba0: v_cmp_le_f32_e32 vcc, 0, v6
  1ba4: v_add_f32_e32 v47, v33, v20
  1ba8: v_cndmask_b32_e64 v35, v11, -v11, vcc
  1bb0: v_mov_b32_e32 v33, v30
  1bb4: v_mov_b32_e32 v11, v27
  1bb8: v_mov_b32_e32 v20, v27
  1bbc: v_add_f32_e32 v35, v35, v6
  1bc0: v_mul_legacy_f32_e32 v6, v47, v47
  1bc4: v_fmac_f32_e32 v6, v35, v35
  1bc8: v_fmac_f32_e32 v6, v29, v29
  1bcc: v_rsq_f32_e32 v49, v6
  1bd0: v_lshl_add_u32 v6, v10, 2, 0xc0
  1bdc: v_mul_legacy_f32_e32 v10, v47, v49
  1be0: s_waitcnt vmcnt(2)
  1be4: v_rcp_f32_e32 v56, v60
  1be8: v_add_nc_u32_e32 v60, 0xdc, v45
  1bf0: v_rcp_f32_e32 v57, v59
  1bf4: s_waitcnt vmcnt(1)
  1bf8: v_and_b32_e32 v68, v113, v22
  1bfc: v_rcp_f32_e32 v58, v58
  1c00: v_sub_f32_e32 v64, v14, v56
  1c04: v_sub_f32_e32 v65, v13, v57
  1c08: v_sub_f32_e32 v66, v12, v58
  1c0c: s_branch 2                                           ; -> L_1c18
L_1c10:
  1c10: s_and_b64 exec, s[64:65], s[62:63]
  1c14: s_nop 0
L_1c18:
  1c18: v_ffbl_b32_e32 v38, v68
  1c1c: s_and_b64 s[0:1], s[58:59], exec
  1c20: s_mov_b64 s[64:65], exec
  1c24: s_ff1_i32_b64 s0, s[0:1]
  1c28: v_lshlrev_b32_e64 v36, v38, 1
  1c30: v_xor_b32_e32 v68, v36, v68
  1c34: v_lshl_add_u32 v36, v34, 5, v38
  1c3c: v_readlane_b32 s0, v36, s0
  1c44: v_cmp_eq_u32_e32 vcc, s0, v36
  1c48: s_and_b64 s[0:1], s[58:59], exec
  1c4c: s_and_b64 s[0:1], vcc, s[0:1]
  1c50: s_bcnt1_i32_b64 s78, s[0:1]
  1c54: s_cmp_lg_u32 s80, s78
  1c58: s_cselect_b64 s[70:71], exec, 0
  1c5c: s_cmp_eq_u32 s80, s78
  1c60: s_cselect_b64 s[66:67], exec, 0
  1c64: v_cmpx_eq_u32_e32 -1, v38
  1c68: s_cbranch_execz 1                                    ; -> L_1c70
  1c6c: s_branch 0x10e                                       ; -> L_20a8
L_1c70:
  1c70: s_andn2_b64 exec, s[64:65], exec
  1c74: s_and_b64 exec, exec, s[62:63]
  1c78: s_cbranch_execz -27                                  ; -> L_1c10
  1c7c: s_nop 0
  1c80: s_waitcnt vmcnt(0)
  1c84: v_add_nc_u32_e32 v36, v36, v26
  1c88: buffer_load_dwordx3 v[99:101], v5, s[8:11], 0 idxen offset:128
  1c90: buffer_load_dwordx3 v[96:98], v5, s[8:11], 0 idxen offset:144
  1c98: v_mov_b32_e32 v85, 0
  1c9c: v_mov_b32_e32 v84, 1.0
  1ca0: buffer_load_dword v78, v36, s[44:47], 0 idxen
  1ca8: v_mov_b32_e32 v40, v36
  1cac: v_mov_b32_e32 v43, v36
  1cb0: v_mov_b32_e32 v45, v36
  1cb4: v_mov_b32_e32 v47, v36
  1cb8: v_mov_b32_e32 v50, v36
  1cbc: buffer_load_dword v82, v[36:37], s[44:47], 0 idxen offen
  1cc4: buffer_load_dword v93, v[40:41], s[44:47], 0 idxen offen
  1ccc: buffer_load_dwordx3 v[71:73], v[43:44], s[44:47], 0 idxen offen
  1cd4: buffer_load_dwordx2 v[80:81], v[45:46], s[44:47], 0 idxen offen
  1cdc: buffer_load_dwordx2 v[94:95], v[47:48], s[44:47], 0 idxen offen
  1ce4: buffer_load_dwordx4 v[74:77], v[50:51], s[44:47], 0 idxen offen
  1cec: buffer_load_dword v83, v36, s[44:47], 0 idxen offset:12
  1cf4: v_mov_b32_e32 v52, v36
  1cf8: v_mov_b32_e32 v54, v36
  1cfc: v_mov_b32_e32 v38, 0
  1d00: v_mov_b32_e32 v86, v85
  1d04: v_mov_b32_e32 v87, v85
  1d08: buffer_load_dwordx2 v[69:70], v[52:53], s[44:47], 0 idxen offen
  1d10: buffer_load_dword v45, v[54:55], s[44:47], 0 idxen offen
  1d18: v_mov_b32_e32 v59, v85
  1d1c: v_mov_b32_e32 v79, v85
  1d20: v_mov_b32_e32 v88, v85
  1d24: v_mov_b32_e32 v91, v85
  1d28: v_mov_b32_e32 v102, v85
  1d2c: v_mov_b32_e32 v89, v85
  1d30: v_mov_b32_e32 v90, v85
  1d34: s_mov_b64 s[68:69], exec
  1d38: s_waitcnt vmcnt(10)
  1d3c: v_mul_legacy_f32_e32 v105, 0x3a802008, v97           ; 0x3a802008=0.0009775171f
  1d44: v_mul_legacy_f32_e32 v104, 0x3a001002, v96           ; 0x3a001002=0.0004885198f
  1d4c: v_mul_legacy_f32_e32 v106, 0x3a001002, v98           ; 0x3a001002=0.0004885198f
  1d54: s_waitcnt vmcnt(9)
  1d58: v_cvt_i32_f32_e32 v40, v78
  1d5c: image_load v107, [v40,v5], s[28:35] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1d68: s_waitcnt vmcnt(8)
  1d6c: v_bfe_u32 v103, v93, 0, 8
  1d74: s_waitcnt vmcnt(6)
  1d78: v_cvt_f32_f16_e32 v98, v80
  1d7c: s_waitcnt vmcnt(5)
  1d80: v_cvt_f32_f16_e32 v96, v94
  1d84: v_cvt_f32_f16_sdwa v97, v95 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1d8c: s_waitcnt vmcnt(3)
  1d90: v_fma_mix_f32 v40, v74, v83, 0 op_sel_hi:[1,0,0]
  1d98: v_cvt_f32_f16_e32 v92, v75
  1d9c: v_cvt_f32_f16_e32 v50, v77
  1da0: v_cvt_f32_f16_sdwa v43, v77 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1da8: v_rcp_f32_e32 v108, v40
  1dac: s_waitcnt vmcnt(2)
  1db0: v_cvt_f32_f16_sdwa v40, v69 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1db8: s_waitcnt vmcnt(1)
  1dbc: v_cvt_f32_ubyte1_e32 v54, v45
  1dc0: v_cvt_f32_ubyte2_e32 v74, v45
  1dc4: v_cvt_f32_ubyte3_e32 v78, v45
  1dc8: v_cvt_f32_ubyte0_e32 v47, v45
  1dcc: v_cvt_f32_f16_e32 v45, v70
  1dd0: v_mul_legacy_f32_e32 v54, 0x3b808081, v54            ; 0x3b808081=0.003921569f
  1dd8: v_mul_legacy_f32_e32 v74, 0x3b808081, v74            ; 0x3b808081=0.003921569f
  1de0: v_mul_legacy_f32_e32 v78, 0x3b808081, v78            ; 0x3b808081=0.003921569f
  1de8: v_mul_legacy_f32_e32 v52, 0x3b808081, v47            ; 0x3b808081=0.003921569f
  1df0: v_cvt_f32_f16_sdwa v47, v70 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1df8: s_waitcnt vmcnt(0)
  1dfc: v_bfe_u32 v83, v107, 11, 10
  1e04: v_lshrrev_b32_e32 v109, 21, v107
  1e08: v_and_b32_e32 v107, 0x7ff, v107
  1e10: v_cvt_f32_u32_e32 v83, v83
  1e14: v_cvt_f32_u32_e32 v109, v109
  1e18: v_cvt_f32_u32_e32 v107, v107
  1e1c: v_add_f32_e32 v83, 0.5, v83
  1e20: v_add_f32_e32 v109, 0.5, v109
  1e24: v_fmac_f32_e32 v100, v105, v83
  1e28: v_add_f32_e32 v83, 0.5, v107
  1e2c: v_fma_f32 v104, v104, v109, v99
  1e34: v_sub_f32_e32 v99, v17, v100
  1e38: v_fmac_f32_e32 v101, v106, v83
  1e3c: v_sub_f32_e32 v83, v16, v104
  1e40: v_mul_legacy_f32_e32 v99, v99, v108
  1e44: v_sub_f32_e32 v105, v18, v101
  1e48: v_mul_legacy_f32_e32 v106, v83, v108
  1e4c: v_mul_legacy_f32_e32 v83, v99, v99
  1e50: v_mul_legacy_f32_e32 v99, v105, v108
  1e54: v_fmac_f32_e32 v83, v106, v106
  1e58: v_fmac_f32_e32 v83, v99, v99
  1e5c: v_mov_b32_e32 v99, v85
  1e60: v_cmpx_gt_f32_e32 1.0, v83
  1e64: s_cbranch_execz 0x374                                ; -> L_2c38
  1e68: v_mov_b32_e32 v59, v36
  1e6c: s_nop 0
  1e70: s_nop 0
  1e74: buffer_load_dwordx3 v[89:91], v36, s[44:47], 0 idxen offset:32
  1e7c: buffer_load_dwordx3 v[105:107], v36, s[44:47], 0 idxen offset:48
  1e84: buffer_load_dword v38, v82, s[48:51], 0 idxen offset:24
  1e8c: buffer_load_dword v79, v82, s[48:51], 0 idxen
  1e94: buffer_load_dwordx4 v[85:88], v[59:60], s[44:47], 0 idxen offen
  1e9c: ds_swizzle_b32 v59, v16 offset:swizzle(QUAD_PERM,0,0,0,0)
  1ea4: ds_swizzle_b32 v84, v16 offset:swizzle(QUAD_PERM,1,1,1,1)
  1eac: ds_swizzle_b32 v99, v17 offset:swizzle(QUAD_PERM,0,0,0,0)
  1eb4: ds_swizzle_b32 v102, v17 offset:swizzle(QUAD_PERM,1,1,1,1)
  1ebc: ds_swizzle_b32 v108, v18 offset:swizzle(QUAD_PERM,0,0,0,0)
  1ec4: ds_swizzle_b32 v109, v18 offset:swizzle(QUAD_PERM,1,1,1,1)
  1ecc: ds_swizzle_b32 v110, v16 offset:swizzle(QUAD_PERM,2,2,2,2)
  1ed4: ds_swizzle_b32 v111, v17 offset:swizzle(QUAD_PERM,2,2,2,2)
  1edc: ds_swizzle_b32 v112, v18 offset:swizzle(QUAD_PERM,2,2,2,2)
  1ee4: s_andn2_b64 vcc, exec, s[70:71]
  1ee8: s_waitcnt lgkmcnt(7)
  1eec: v_sub_f32_e32 v84, v84, v59
  1ef0: s_waitcnt lgkmcnt(5)
  1ef4: v_sub_f32_e32 v102, v102, v99
  1ef8: s_waitcnt lgkmcnt(3)
  1efc: v_sub_f32_e32 v109, v109, v108
  1f00: s_waitcnt lgkmcnt(2)
  1f04: v_sub_f32_e32 v59, v110, v59
  1f08: s_waitcnt lgkmcnt(1)
  1f0c: v_sub_f32_e32 v99, v111, v99
  1f10: s_waitcnt lgkmcnt(0)
  1f14: v_sub_f32_e32 v108, v112, v108
  1f18: v_add_f32_e32 v84, v84, v16
  1f1c: v_add_f32_e32 v102, v102, v17
  1f20: v_add_f32_e32 v59, v59, v16
  1f24: v_add_f32_e32 v99, v99, v17
  1f28: v_add_f32_e32 v109, v109, v18
  1f2c: v_add_f32_e32 v108, v108, v18
  1f30: s_waitcnt vmcnt(2)
  1f34: v_cvt_f32_ubyte2_e32 v110, v38
  1f38: v_cvt_f32_ubyte3_e32 v111, v38
  1f3c: s_waitcnt vmcnt(0)
  1f40: v_fmac_f32_e64 v100, -v86, v90
  1f48: v_fmac_f32_e64 v104, -v86, v89
  1f50: v_and_b32_e32 v112, 31, v38
  1f54: v_fmac_f32_e64 v101, -v86, v91
  1f5c: v_lshlrev_b32_e32 v38, 5, v79
  1f60: v_fmac_f32_e32 v100, v85, v106
  1f64: v_fmac_f32_e32 v104, v85, v105
  1f68: v_mul_legacy_f32_e32 v79, 0x3b808081, v110           ; 0x3b808081=0.003921569f
  1f70: v_mul_legacy_f32_e32 v110, 0x3b808081, v111          ; 0x3b808081=0.003921569f
  1f78: v_bfe_u32 v86, v103, 0, v112
  1f80: v_lshrrev_b32_sdwa v103, v112, v93 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  1f88: v_sub_f32_e32 v111, v17, v100
  1f8c: v_fmac_f32_e32 v101, v85, v107
  1f90: v_sub_f32_e32 v84, v84, v104
  1f94: v_cvt_f32_ubyte0_e32 v85, v86
  1f98: v_cvt_f32_u32_e32 v86, v103
  1f9c: v_sub_f32_e32 v103, v16, v104
  1fa0: v_sub_f32_e32 v59, v59, v104
  1fa4: v_mul_legacy_f32_e32 v104, v106, v111
  1fa8: v_sub_f32_e32 v102, v102, v100
  1fac: v_sub_f32_e32 v99, v99, v100
  1fb0: v_mul_legacy_f32_e32 v100, v90, v111
  1fb4: v_sub_f32_e32 v112, v18, v101
  1fb8: v_sub_f32_e32 v109, v109, v101
  1fbc: v_sub_f32_e32 v101, v108, v101
  1fc0: v_mul_legacy_f32_e32 v108, v90, v102
  1fc4: v_mul_legacy_f32_e32 v102, v106, v102
  1fc8: v_fmac_f32_e32 v100, v89, v103
  1fcc: v_fmac_f32_e32 v104, v105, v103
  1fd0: v_mul_legacy_f32_e32 v90, v90, v99
  1fd4: v_mul_legacy_f32_e32 v106, v106, v99
  1fd8: v_fmac_f32_e32 v108, v89, v84
  1fdc: v_fmac_f32_e32 v102, v105, v84
  1fe0: v_fmac_f32_e32 v100, v91, v112
  1fe4: v_fma_f32 v84, v107, -v112, -v104
  1fec: v_fmac_f32_e32 v90, v89, v59
  1ff0: v_fmac_f32_e32 v106, v105, v59
  1ff4: v_fmac_f32_e32 v108, v91, v109
  1ff8: v_mul_legacy_f32_e64 v99, v100, v87 clamp
  2000: v_mul_legacy_f32_e64 v100, v88, v84 clamp
  2008: v_fmac_f32_e32 v102, v107, v109
  200c: v_fmac_f32_e32 v90, v91, v101
  2010: v_fmac_f32_e32 v106, v107, v101
  2014: v_add_f32_e32 v59, v99, v85
  2018: v_add_f32_e32 v89, v100, v86
  201c: v_fma_f32 v84, v108, v87, -v99
  2024: v_fma_f32 v85, -v88, v102, -v100
  202c: v_fma_f32 v87, v90, v87, -v99
  2034: v_mul_legacy_f32_e32 v59, v79, v59
  2038: v_fma_f32 v86, -v88, v106, -v100
  2040: v_mul_legacy_f32_e32 v79, v110, v89
  2044: s_cbranch_vccnz 48                                   ; -> L_2108
  2048: s_movk_i32 s0, 0x92
  204c: s_mov_b32 s1, 0xc00000
  2054: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  205c: s_mov_b32 s3, 0
  2060: s_mov_b64 s[52:53], exec
  2064: s_mov_b64 s[54:55], exec
  2068: v_cndmask_b32_e64 v101, 0, -1.0, s[66:67]
L_2070:
  2070: v_readfirstlane_b32 s36, v38
  2074: v_cmpx_eq_u32_e32 s36, v38
  2078: s_load_dwordx8 s[36:43], s[6:7], s36
  2080: s_waitcnt vmcnt(0)
  2084: v_mov_b32_e32 v88, v101
  2088: s_waitcnt lgkmcnt(0)
  208c: s_nop 0
  2090: image_sample_l v[88:91], [v59,v79,v101], s[36:43], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  209c: s_andn2_wrexec_b64 s[54:55], s[54:55]
  20a0: s_cbranch_execnz -13                                 ; -> L_2070
  20a4: s_branch 46                                          ; -> L_2160
L_20a8:
  20a8: v_add_nc_u32_e32 v34, 1, v34
  20ac: s_mov_b64 s[0:1], exec
  20b0: v_cmpx_lt_u32_e32 3, v34
  20b4: s_nop 0
  20b8: s_andn2_b64 s[62:63], s[62:63], exec
  20bc: s_cbranch_scc0 0x2fa                                 ; -> L_2ca8
  20c0: s_and_b64 exec, s[0:1], s[62:63]
  20c4: v_cmp_eq_u32_e32 vcc, 1, v34
  20c8: v_mov_b32_e32 v36, v114
  20cc: v_cmp_eq_u32_e64 s[0:1], 2, v34
  20d4: v_cndmask_b32_e32 v38, v22, v23, vcc
  20d8: v_cndmask_b32_e32 v36, v113, v36, vcc
  20dc: v_cmp_eq_u32_e32 vcc, 3, v34
  20e0: v_cndmask_b32_e64 v38, v38, v24, s[0:1]
  20e8: v_cndmask_b32_e64 v36, v36, v115, s[0:1]
  20f0: v_cndmask_b32_e32 v38, v38, v25, vcc
  20f4: v_cndmask_b32_e32 v36, v36, v116, vcc
  20f8: v_and_b32_e32 v68, v36, v38
  20fc: s_nop 0
  2100: s_branch -293                                        ; -> L_1c70
  2104: s_nop 0
L_2108:
  2108: s_movk_i32 s0, 0x92
  210c: s_mov_b32 s1, 0xc00000
  2114: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  211c: s_mov_b32 s3, 0
  2120: s_mov_b64 s[52:53], exec
  2124: s_mov_b64 s[54:55], exec
L_2128:
  2128: v_readfirstlane_b32 s36, v38
  212c: v_cmpx_eq_u32_e32 s36, v38
  2130: s_load_dwordx8 s[36:43], s[6:7], s36
  2138: s_waitcnt lgkmcnt(0)
  213c: s_nop 0
  2140: s_nop 0
  2144: s_nop 0
  2148: image_sample v[88:91], [v59,v79], s[36:43], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  2154: s_andn2_wrexec_b64 s[54:55], s[54:55]
  2158: s_cbranch_execnz -13                                 ; -> L_2128
  215c: s_nop 0
L_2160:
  2160: s_mov_b64 exec, s[52:53]
  2164: v_mov_b32_e32 v38, v36
  2168: buffer_load_dword v101, v82, s[48:51], 0 idxen offset:16
  2170: buffer_load_dword v102, v82, s[48:51], 0 idxen offset:28
  2178: buffer_load_dword v38, v[38:39], s[44:47], 0 idxen offen
  2180: s_waitcnt vmcnt(2)
  2184: v_lshlrev_b32_e32 v101, 5, v101
  2188: s_waitcnt vmcnt(1)
  218c: v_cvt_f32_ubyte2_e32 v103, v102
  2190: v_cvt_f32_ubyte3_e32 v105, v102
  2194: v_and_b32_e32 v104, 31, v102
  2198: s_waitcnt vmcnt(0)
  219c: v_and_b32_e32 v38, 1, v38
  21a0: v_mul_legacy_f32_e32 v102, 0x3b808081, v103          ; 0x3b808081=0.003921569f
  21a8: v_mul_legacy_f32_e32 v103, 0x3b808081, v105          ; 0x3b808081=0.003921569f
  21b0: v_bfm_b32 v105, v104, 0
  21b8: v_cmp_eq_u32_e64 s[0:1], 0, v38
  21c0: v_mov_b32_e32 v38, v91
  21c4: s_and_saveexec_b64 s[2:3], s[0:1]
  21c8: s_cbranch_execz 61                                   ; -> L_22c0
  21cc: s_nop 0
  21d0: v_and_b32_sdwa v38, v93, v105 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_1 src1_sel:DWORD
  21d8: v_lshrrev_b32_sdwa v106, v104, v93 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_1
  21e0: s_andn2_b64 vcc, exec, s[70:71]
  21e4: v_cvt_f32_ubyte0_e32 v38, v38
  21e8: v_cvt_f32_u32_e32 v106, v106
  21ec: v_add_f32_e32 v38, v99, v38
  21f0: v_add_f32_e32 v107, v100, v106
  21f4: v_mul_legacy_f32_e32 v106, v102, v38
  21f8: v_mul_legacy_f32_e32 v107, v103, v107
  21fc: s_cbranch_vccnz 24                                   ; -> L_2260
  2200: s_movk_i32 s76, 0x92
  2204: s_mov_b32 s77, 0xc00000
  220c: s_mov_b32 s78, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2214: s_mov_b32 s79, 0
  2218: s_mov_b64 s[72:73], exec
  221c: s_mov_b64 s[74:75], exec
  2220: v_cndmask_b32_e64 v108, 0, -1.0, s[66:67]
L_2228:
  2228: v_readfirstlane_b32 s36, v101
  222c: v_cmpx_eq_u32_e32 s36, v101
  2230: s_load_dwordx8 s[36:43], s[6:7], s36
  2238: s_waitcnt vmcnt(0)
  223c: v_mov_b32_e32 v38, v108
  2240: s_waitcnt lgkmcnt(0)
  2244: s_nop 0
  2248: image_sample_l v38, [v106,v107,v108], s[36:43], s[76:79] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2254: s_andn2_wrexec_b64 s[74:75], s[74:75]
  2258: s_cbranch_execnz -13                                 ; -> L_2228
  225c: s_branch 22                                          ; -> L_22b8
L_2260:
  2260: s_movk_i32 s76, 0x92
  2264: s_mov_b32 s77, 0xc00000
  226c: s_mov_b32 s78, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2274: s_mov_b32 s79, 0
  2278: s_mov_b64 s[72:73], exec
  227c: s_mov_b64 s[74:75], exec
L_2280:
  2280: v_readfirstlane_b32 s36, v101
  2284: v_cmpx_eq_u32_e32 s36, v101
  2288: s_load_dwordx8 s[36:43], s[6:7], s36
  2290: s_waitcnt lgkmcnt(0)
  2294: s_nop 0
  2298: s_nop 0
  229c: s_nop 0
  22a0: image_sample v38, [v106,v107], s[36:43], s[76:79] dmask:0x1 dim:SQ_RSRC_IMG_2D
  22ac: s_andn2_wrexec_b64 s[74:75], s[74:75]
  22b0: s_cbranch_execnz -13                                 ; -> L_2280
  22b4: s_nop 0
L_22b8:
  22b8: s_mov_b64 exec, s[72:73]
  22bc: s_nop 0
L_22c0:
  22c0: s_mov_b64 exec, s[2:3]
  22c4: v_and_b32_sdwa v106, v93, v105 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_2 src1_sel:DWORD
  22cc: v_lshrrev_b32_sdwa v107, v104, v93 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_2
  22d4: s_andn2_b64 vcc, exec, s[70:71]
  22d8: v_cvt_f32_ubyte0_e32 v106, v106
  22dc: v_cvt_f32_u32_e32 v107, v107
  22e0: v_add_f32_e32 v106, v99, v106
  22e4: v_add_f32_e32 v107, v100, v107
  22e8: v_mul_legacy_f32_e32 v106, v102, v106
  22ec: v_mul_legacy_f32_e32 v107, v103, v107
  22f0: s_cbranch_vccnz 25                                   ; -> L_2358
  22f4: s_nop 0
  22f8: s_movk_i32 s76, 0x92
  22fc: s_mov_b32 s77, 0xc00000
  2304: s_mov_b32 s78, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  230c: s_mov_b32 s79, 0
  2310: s_mov_b64 s[2:3], exec
  2314: s_mov_b64 s[72:73], exec
  2318: v_cndmask_b32_e64 v109, 0, -1.0, s[66:67]
L_2320:
  2320: v_readfirstlane_b32 s36, v101
  2324: v_cmpx_eq_u32_e32 s36, v101
  2328: s_load_dwordx8 s[36:43], s[6:7], s36
  2330: s_waitcnt vmcnt(0)
  2334: v_mov_b32_e32 v108, v109
  2338: s_waitcnt lgkmcnt(0)
  233c: s_nop 0
  2340: image_sample_l v108, [v106,v107,v109], s[36:43], s[76:79] dmask:0x1 dim:SQ_RSRC_IMG_2D
  234c: s_andn2_wrexec_b64 s[72:73], s[72:73]
  2350: s_cbranch_execnz -13                                 ; -> L_2320
  2354: s_branch 22                                          ; -> L_23b0
L_2358:
  2358: s_movk_i32 s76, 0x92
  235c: s_mov_b32 s77, 0xc00000
  2364: s_mov_b32 s78, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  236c: s_mov_b32 s79, 0
  2370: s_mov_b64 s[2:3], exec
  2374: s_mov_b64 s[72:73], exec
L_2378:
  2378: v_readfirstlane_b32 s36, v101
  237c: v_cmpx_eq_u32_e32 s36, v101
  2380: s_load_dwordx8 s[36:43], s[6:7], s36
  2388: s_waitcnt lgkmcnt(0)
  238c: s_nop 0
  2390: s_nop 0
  2394: s_nop 0
  2398: image_sample v108, [v106,v107], s[36:43], s[76:79] dmask:0x1 dim:SQ_RSRC_IMG_2D
  23a4: s_andn2_wrexec_b64 s[72:73], s[72:73]
  23a8: s_cbranch_execnz -13                                 ; -> L_2378
  23ac: s_nop 0
L_23b0:
  23b0: s_mov_b64 exec, s[2:3]
  23b4: v_add_f32_e32 v106, -1.0, v98
  23b8: v_rcp_f32_e32 v98, v98
  23bc: v_fma_mix_f32 v107, v81, 1.0, -v80 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  23c4: s_mov_b64 s[2:3], exec
  23c8: s_waitcnt vmcnt(1)
  23cc: v_add_f32_e32 v38, v106, v38
  23d0: v_rcp_f32_e32 v106, v107
  23d4: v_mul_legacy_f32_e64 v38, v38, v98 clamp
  23dc: v_fma_mix_f32 v38, v38, 1.0, -v80 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  23e4: v_mov_b32_e32 v80, 1.0
  23e8: v_mul_legacy_f32_e64 v38, v38, v106 clamp
  23f0: v_cmpx_lg_f32_e32 0, v97
  23f4: s_cbranch_execz 14                                   ; -> L_2430
  23f8: v_add_f32_e32 v80, -1.0, v96
  23fc: v_rcp_f32_e32 v96, v96
  2400: v_fma_mix_f32 v95, v95, 1.0, -v94 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  2408: s_waitcnt vmcnt(0)
  240c: v_add_f32_e32 v80, v80, v108
  2410: v_rcp_f32_e32 v95, v95
  2414: v_mul_legacy_f32_e64 v80, v80, v96 clamp
  241c: v_fma_mix_f32 v80, v80, 1.0, -v94 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  2424: v_mul_legacy_f32_e64 v80, v80, v95 clamp
  242c: s_nop 0
L_2430:
  2430: s_mov_b64 exec, s[2:3]
  2434: v_mul_legacy_f32_e32 v38, v80, v38
  2438: v_mov_b32_e32 v80, v91
  243c: s_and_saveexec_b64 s[52:53], s[0:1]
  2440: s_cbranch_execz 61                                   ; -> L_2538
  2444: s_nop 0
  2448: v_and_b32_sdwa v80, v93, v105 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_3 src1_sel:DWORD
  2450: v_lshrrev_b32_sdwa v93, v104, v93 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
  2458: s_andn2_b64 vcc, exec, s[70:71]
  245c: v_cvt_f32_ubyte0_e32 v80, v80
  2460: v_cvt_f32_u32_e32 v93, v93
  2464: v_add_f32_e32 v80, v99, v80
  2468: v_add_f32_e32 v94, v100, v93
  246c: v_mul_legacy_f32_e32 v93, v102, v80
  2470: v_mul_legacy_f32_e32 v94, v103, v94
  2474: s_cbranch_vccnz 24                                   ; -> L_24d8
  2478: v_cndmask_b32_e64 v95, 0, -1.0, s[66:67]
  2480: s_movk_i32 s0, 0x92
  2484: s_mov_b32 s1, 0xc00000
  248c: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  2494: s_mov_b32 s3, 0
  2498: s_mov_b64 s[54:55], exec
  249c: s_mov_b64 s[72:73], exec
L_24a0:
  24a0: v_readfirstlane_b32 s36, v101
  24a4: v_cmpx_eq_u32_e32 s36, v101
  24a8: s_load_dwordx8 s[36:43], s[6:7], s36
  24b0: s_waitcnt vmcnt(0), lgkmcnt(0)
  24b4: s_nop 0
  24b8: s_nop 0
  24bc: s_nop 0
  24c0: image_sample_l v80, [v93,v94,v95], s[36:43], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  24cc: s_andn2_wrexec_b64 s[72:73], s[72:73]
  24d0: s_cbranch_execnz -13                                 ; -> L_24a0
  24d4: s_branch 22                                          ; -> L_2530
L_24d8:
  24d8: s_movk_i32 s0, 0x92
  24dc: s_mov_b32 s1, 0xc00000
  24e4: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  24ec: s_mov_b32 s3, 0
  24f0: s_mov_b64 s[54:55], exec
  24f4: s_mov_b64 s[72:73], exec
L_24f8:
  24f8: v_readfirstlane_b32 s36, v101
  24fc: v_cmpx_eq_u32_e32 s36, v101
  2500: s_load_dwordx8 s[36:43], s[6:7], s36
  2508: s_waitcnt vmcnt(0), lgkmcnt(0)
  250c: s_nop 0
  2510: s_nop 0
  2514: s_nop 0
  2518: image_sample v80, [v93,v94], s[36:43], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2524: s_andn2_wrexec_b64 s[72:73], s[72:73]
  2528: s_cbranch_execnz -13                                 ; -> L_24f8
  252c: s_nop 0
L_2530:
  2530: s_mov_b64 exec, s[54:55]
  2534: s_nop 0
L_2538:
  2538: s_mov_b64 exec, s[52:53]
  253c: v_fma_mix_f32 v93, s82, v75, 0 op_sel_hi:[0,1,0]
  2544: v_mov_b32_e32 v94, 1.0
  2548: s_mov_b64 s[0:1], exec
  254c: v_cmpx_gt_f32_e32 v92, v93
  2550: s_cbranch_execz 9                                    ; -> L_2578
  2554: s_nop 0
  2558: v_fma_mix_f32 v92, s83, v75, 0 op_sel_hi:[0,1,0]
  2560: s_waitcnt vmcnt(0)
  2564: v_fma_mix_f32 v93, v75, 1.0, -v80 op_sel_hi:[1,0,0]
  256c: v_rcp_f32_e32 v92, v92
  2570: v_mul_legacy_f32_e64 v94, v93, v92 clamp
L_2578:
  2578: s_mov_b64 exec, s[0:1]
  257c: s_nop 0
  2580: s_nop 0
  2584: buffer_load_dword v93, v36, s[44:47], 0 idxen offset:28
  258c: v_fma_f32 v92, -v94, v43, 1.0
  2594: s_mov_b64 s[0:1], exec
  2598: s_waitcnt vmcnt(0)
  259c: v_lshrrev_b32_e32 v94, 3, v93
  25a0: v_and_b32_e32 v94, 1, v94
  25a4: v_cmpx_eq_u32_e32 1, v94
  25a8: s_cbranch_execz 9                                    ; -> L_25d0
  25ac: s_nop 0
  25b0: s_nop 0
  25b4: s_nop 0
  25b8: s_nop 0
  25bc: buffer_load_dword v50, v[5:6], s[8:11], 0 idxen offen
  25c4: s_waitcnt vmcnt(0)
  25c8: v_fma_mix_f32 v50, v50, v77, 0 op_sel_hi:[0,1,0]
L_25d0:
  25d0: s_mov_b64 exec, s[0:1]
  25d4: s_nop 0
  25d8: s_nop 0
  25dc: buffer_load_dword v77, v82, s[48:51], 0 idxen offset:8
  25e4: s_andn2_b64 vcc, exec, s[70:71]
  25e8: s_waitcnt vmcnt(0)
  25ec: v_lshlrev_b32_e32 v77, 5, v77
  25f0: s_cbranch_vccnz 25                                   ; -> L_2658
  25f4: s_nop 0
  25f8: v_cndmask_b32_e64 v96, 0, -1.0, s[66:67]
  2600: s_movk_i32 s0, 0x92
  2604: s_mov_b32 s1, 0xc00000
  260c: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  2614: s_mov_b32 s3, 0
  2618: s_mov_b64 s[52:53], exec
  261c: s_mov_b64 s[54:55], exec
L_2620:
  2620: v_readfirstlane_b32 s36, v77
  2624: v_cmpx_eq_u32_e32 s36, v77
  2628: s_load_dwordx8 s[36:43], s[6:7], s36
  2630: s_waitcnt lgkmcnt(0)
  2634: s_nop 0
  2638: s_nop 0
  263c: s_nop 0
  2640: image_sample_l v[94:95], [v59,v79,v96], s[36:43], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  264c: s_andn2_wrexec_b64 s[54:55], s[54:55]
  2650: s_cbranch_execnz -13                                 ; -> L_2620
  2654: s_branch 22                                          ; -> L_26b0
L_2658:
  2658: s_movk_i32 s0, 0x92
  265c: s_mov_b32 s1, 0xc00000
  2664: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  266c: s_mov_b32 s3, 0
  2670: s_mov_b64 s[52:53], exec
  2674: s_mov_b64 s[54:55], exec
L_2678:
  2678: v_readfirstlane_b32 s36, v77
  267c: v_cmpx_eq_u32_e32 s36, v77
  2680: s_load_dwordx8 s[36:43], s[6:7], s36
  2688: s_waitcnt lgkmcnt(0)
  268c: s_nop 0
  2690: s_nop 0
  2694: s_nop 0
  2698: image_sample v[94:95], [v59,v79], s[36:43], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  26a4: s_andn2_wrexec_b64 s[54:55], s[54:55]
  26a8: s_cbranch_execnz -13                                 ; -> L_2678
  26ac: s_nop 0
L_26b0:
  26b0: s_mov_b64 exec, s[52:53]
  26b4: buffer_load_dword v96, v82, s[48:51], 0 idxen offset:4
  26bc: s_waitcnt vmcnt(1)
  26c0: v_fma_mix_f32 v77, v73, 1.0, v94 op_sel_hi:[1,0,0] clamp
  26c8: v_fma_mix_f32 v73, v73, 1.0, v95 op_sel:[1,0,0] op_sel_hi:[1,0,0] clamp
  26d0: s_andn2_b64 vcc, exec, s[70:71]
  26d4: s_waitcnt vmcnt(0)
  26d8: v_lshlrev_b32_e32 v94, 5, v96
  26dc: s_cbranch_vccnz 24                                   ; -> L_2740
  26e0: v_cndmask_b32_e64 v97, 0, -1.0, s[66:67]
  26e8: s_movk_i32 s0, 0x92
  26ec: s_mov_b32 s1, 0xc00000
  26f4: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  26fc: s_mov_b32 s3, 0
  2700: s_mov_b64 s[52:53], exec
  2704: s_mov_b64 s[54:55], exec
L_2708:
  2708: v_readfirstlane_b32 s36, v94
  270c: v_cmpx_eq_u32_e32 s36, v94
  2710: s_load_dwordx8 s[36:43], s[6:7], s36
  2718: s_waitcnt lgkmcnt(0)
  271c: s_nop 0
  2720: s_nop 0
  2724: s_nop 0
  2728: image_sample_l v[95:96], [v59,v79,v97], s[36:43], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  2734: s_andn2_wrexec_b64 s[54:55], s[54:55]
  2738: s_cbranch_execnz -13                                 ; -> L_2708
  273c: s_branch 22                                          ; -> L_2798
L_2740:
  2740: s_movk_i32 s0, 0x92
  2744: s_mov_b32 s1, 0xc00000
  274c: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  2754: s_mov_b32 s3, 0
  2758: s_mov_b64 s[52:53], exec
  275c: s_mov_b64 s[54:55], exec
L_2760:
  2760: v_readfirstlane_b32 s36, v94
  2764: v_cmpx_eq_u32_e32 s36, v94
  2768: s_load_dwordx8 s[36:43], s[6:7], s36
  2770: s_waitcnt lgkmcnt(0)
  2774: s_nop 0
  2778: s_nop 0
  277c: s_nop 0
  2780: image_sample v[95:96], [v59,v79], s[36:43], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_2D
  278c: s_andn2_wrexec_b64 s[54:55], s[54:55]
  2790: s_cbranch_execnz -13                                 ; -> L_2760
  2794: s_nop 0
L_2798:
  2798: s_mov_b64 exec, s[52:53]
  279c: s_waitcnt vmcnt(0)
  27a0: v_fma_f32 v94, v95, 2.0, -1.0
  27a8: buffer_load_dwordx3 v[97:99], v36, s[44:47], 0 idxen offset:16
  27b0: buffer_load_dword v95, v36, s[44:47], 0 idxen offset:140
  27b8: buffer_load_dword v82, v82, s[48:51], 0 idxen offset:20
  27c0: ds_swizzle_b32 v100, v9 offset:swizzle(QUAD_PERM,0,0,0,0)
  27c8: ds_swizzle_b32 v101, v9 offset:swizzle(QUAD_PERM,1,1,1,1)
  27d0: ds_swizzle_b32 v102, v7 offset:swizzle(QUAD_PERM,0,0,0,0)
  27d8: ds_swizzle_b32 v103, v7 offset:swizzle(QUAD_PERM,1,1,1,1)
  27e0: ds_swizzle_b32 v104, v7 offset:swizzle(QUAD_PERM,2,2,2,2)
  27e8: ds_swizzle_b32 v105, v8 offset:swizzle(QUAD_PERM,0,0,0,0)
  27f0: ds_swizzle_b32 v106, v8 offset:swizzle(QUAD_PERM,1,1,1,1)
  27f8: ds_swizzle_b32 v107, v9 offset:swizzle(QUAD_PERM,2,2,2,2)
  2800: ds_swizzle_b32 v108, v8 offset:swizzle(QUAD_PERM,2,2,2,2)
  2808: v_fma_mix_f32 v81, v91, v81, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2810: v_add_f32_e32 v83, 0xbf266666, v83                   ; 0xbf266666=-0.65f
  2818: v_fma_f32 v96, v96, 2.0, -1.0
  2820: v_fma_mix_f32 v109, v94, v69, 0 op_sel_hi:[0,1,0]
  2828: v_fma_mix_f32 v91, s81, v71, 0 op_sel_hi:[0,1,0]
  2830: v_mul_legacy_f32_e32 v81, v81, v38
  2834: v_mad_legacy_f32 v83, 0x4036db6e, -v83, 1.0 clamp    ; 0x4036db6e=2.857143f
  2840: v_fma_f32 v110, -v96, v96, 1.0
  2848: v_fma_mix_f32 v69, v96, v69, 0 op_sel_hi:[0,1,0]
  2850: v_fma_mix_f32 v71, s81, v71, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2858: s_andn2_b64 vcc, exec, s[70:71]
  285c: v_mul_legacy_f32_e32 v81, v81, v83
  2860: s_waitcnt lgkmcnt(7)
  2864: v_sub_f32_e32 v96, v101, v100
  2868: v_fmac_f32_e64 v110, -v94, v94
  2870: s_waitcnt lgkmcnt(5)
  2874: v_sub_f32_e32 v83, v103, v102
  2878: s_waitcnt lgkmcnt(4)
  287c: v_sub_f32_e32 v101, v104, v102
  2880: v_fma_mix_f32 v94, s81, v72, 0 op_sel_hi:[0,1,0]
  2888: v_mul_legacy_f32_e32 v103, v96, v2
  288c: s_waitcnt lgkmcnt(2)
  2890: v_sub_f32_e32 v104, v106, v105
  2894: s_waitcnt lgkmcnt(0)
  2898: v_sub_f32_e32 v105, v108, v105
  289c: v_sub_f32_e32 v100, v107, v100
  28a0: v_mul_legacy_f32_e32 v106, v101, v3
  28a4: v_mul_legacy_f32_e32 v107, v83, v4
  28a8: v_fma_f32 v83, v83, v3, -v103
  28b0: v_mul_legacy_f32_e32 v103, v104, v3
  28b4: v_mul_legacy_f32_e32 v108, v105, v2
  28b8: v_fma_f32 v106, v100, v2, -v106
  28c0: v_fma_f32 v104, v104, v2, -v107
  28c8: v_mul_legacy_f32_e32 v107, v83, v87
  28cc: v_mul_legacy_f32_e32 v83, v83, v86
  28d0: v_mul_legacy_f32_e32 v100, v100, v4
  28d4: v_fma_f32 v96, v96, v4, -v103
  28dc: v_mul_legacy_f32_e32 v103, v104, v87
  28e0: v_fma_f32 v101, v101, v4, -v108
  28e8: v_mul_legacy_f32_e32 v104, v104, v86
  28ec: v_fmac_f32_e32 v107, v106, v84
  28f0: v_fmac_f32_e32 v83, v106, v85
  28f4: v_fma_f32 v100, v105, v3, -v100
  28fc: v_mul_legacy_f32_e32 v87, v96, v87
  2900: v_mul_legacy_f32_e32 v86, v96, v86
  2904: v_fmac_f32_e32 v103, v101, v84
  2908: v_fmac_f32_e32 v104, v101, v85
  290c: v_mul_legacy_f32_e32 v96, v83, v83
  2910: v_mul_legacy_f32_e32 v101, v107, v107
  2914: v_fmac_f32_e32 v86, v100, v85
  2918: v_fmac_f32_e32 v87, v100, v84
  291c: v_max_f32_e32 v102, 0x38d1b717, v110                 ; 0x38d1b717=0.0001f
  2924: v_fmac_f32_e32 v96, v104, v104
  2928: v_fmac_f32_e32 v101, v103, v103
  292c: v_mul_legacy_f32_e32 v85, v107, v109
  2930: v_mul_legacy_f32_e32 v100, v103, v109
  2934: v_sqrt_f32_e32 v84, v102
  2938: v_fmac_f32_e32 v96, v86, v86
  293c: v_fmac_f32_e32 v101, v87, v87
  2940: v_mul_legacy_f32_e32 v102, v87, v109
  2944: v_mul_legacy_f32_e32 v103, v91, v88
  2948: v_fma_mix_f32 v91, v77, v76, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2950: v_mul_legacy_f32_e32 v71, v71, v89
  2954: v_max_f32_e32 v87, v101, v96
  2958: v_mul_legacy_f32_e32 v84, v84, v38
  295c: v_rsq_f32_e32 v87, v87
  2960: v_max_f32_e32 v84, 0x38d1b717, v84                   ; 0x38d1b717=0.0001f
  2968: v_cmp_class_f32_e64 s[0:1], v87, 0x204
  2974: v_cndmask_b32_e64 v87, v87, 0, s[0:1]
  297c: v_mul_legacy_f32_e32 v83, v87, v83
  2980: v_mul_legacy_f32_e32 v85, v85, v87
  2984: v_mul_legacy_f32_e32 v96, v100, v87
  2988: v_mul_legacy_f32_e32 v88, v87, v104
  298c: v_mul_legacy_f32_e32 v100, v102, v87
  2990: v_fmac_f32_e32 v85, v69, v83
  2994: v_mul_legacy_f32_e32 v83, v87, v86
  2998: v_fmac_f32_e32 v96, v69, v88
  299c: v_fma_mix_f32 v88, v73, v76, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  29a4: v_mul_legacy_f32_e32 v73, v94, v90
  29a8: v_fmac_f32_e32 v85, v84, v4
  29ac: v_fmac_f32_e32 v100, v69, v83
  29b0: v_fmac_f32_e32 v96, v84, v3
  29b4: v_mul_legacy_f32_e32 v69, v85, v85
  29b8: v_fmac_f32_e32 v100, v84, v2
  29bc: v_fmac_f32_e32 v69, v96, v96
  29c0: v_fmac_f32_e32 v69, v100, v100
  29c4: v_rsq_f32_e32 v69, v69
  29c8: v_mul_legacy_f32_e32 v86, v69, v85
  29cc: v_mul_legacy_f32_e32 v87, v69, v96
  29d0: v_mul_legacy_f32_e32 v84, v69, v100
  29d4: s_waitcnt vmcnt(2)
  29d8: v_mul_legacy_f32_e32 v77, v98, v62
  29dc: s_waitcnt vmcnt(1)
  29e0: v_cvt_f32_ubyte1_e32 v85, v95
  29e4: v_cvt_f32_ubyte2_e32 v94, v95
  29e8: v_cvt_f32_ubyte0_e32 v83, v95
  29ec: v_fmac_f32_e32 v77, v97, v61
  29f0: v_mul_legacy_f32_e32 v90, v71, v85
  29f4: v_fmac_f32_e64 v54, -v71, v85
  29fc: v_mul_legacy_f32_e32 v89, v73, v94
  2a00: v_fmac_f32_e64 v74, -v73, v94
  2a08: v_fmac_f32_e64 v77, v99, v63 clamp
  2a10: v_mul_legacy_f32_e32 v99, v103, v83
  2a14: v_fmac_f32_e64 v52, -v103, v83
  2a1c: s_waitcnt vmcnt(0)
  2a20: v_lshlrev_b32_e32 v71, 5, v82
  2a24: v_fmac_f32_e32 v90, v54, v78
  2a28: v_add_f32_e64 v69, v77, v77 clamp
  2a30: v_fmac_f32_e32 v89, v74, v78
  2a34: v_fmac_f32_e32 v99, v52, v78
  2a38: v_mul_legacy_f32_e32 v69, v81, v69
  2a3c: v_mul_legacy_f32_e32 v85, v69, v50
  2a40: v_fma_mix_f32 v50, v69, v76, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2a48: s_cbranch_vccnz 25                                   ; -> L_2ab0
  2a4c: s_nop 0
  2a50: v_cndmask_b32_e64 v54, 0, -1.0, s[66:67]
  2a58: s_movk_i32 s0, 0x92
  2a5c: s_mov_b32 s1, 0xc00000
  2a64: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  2a6c: s_mov_b32 s3, 0
  2a70: s_mov_b64 s[52:53], exec
  2a74: s_mov_b64 s[54:55], exec
L_2a78:
  2a78: v_readfirstlane_b32 s36, v71
  2a7c: v_cmpx_eq_u32_e32 s36, v71
  2a80: s_load_dwordx8 s[36:43], s[6:7], s36
  2a88: s_waitcnt lgkmcnt(0)
  2a8c: s_nop 0
  2a90: s_nop 0
  2a94: s_nop 0
  2a98: image_sample_l v52, [v59,v79,v54], s[36:43], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2aa4: s_andn2_wrexec_b64 s[54:55], s[54:55]
  2aa8: s_cbranch_execnz -13                                 ; -> L_2a78
  2aac: s_branch 22                                          ; -> L_2b08
L_2ab0:
  2ab0: s_movk_i32 s0, 0x92
  2ab4: s_mov_b32 s1, 0xc00000
  2abc: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  2ac4: s_mov_b32 s3, 0
  2ac8: s_mov_b64 s[52:53], exec
  2acc: s_mov_b64 s[54:55], exec
L_2ad0:
  2ad0: v_readfirstlane_b32 s36, v71
  2ad4: v_cmpx_eq_u32_e32 s36, v71
  2ad8: s_load_dwordx8 s[36:43], s[6:7], s36
  2ae0: s_waitcnt lgkmcnt(0)
  2ae4: s_nop 0
  2ae8: s_nop 0
  2aec: s_nop 0
  2af0: image_sample v52, [v59,v79], s[36:43], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2afc: s_andn2_wrexec_b64 s[54:55], s[54:55]
  2b00: s_cbranch_execnz -13                                 ; -> L_2ad0
  2b04: s_nop 0
L_2b08:
  2b08: s_mov_b64 exec, s[52:53]
  2b0c: v_fma_mix_f32 v54, v76, v72, 0 op_sel:[0,1,0] op_sel_hi:[1,1,0]
  2b14: v_lshrrev_b32_e32 v59, 4, v93
  2b18: s_waitcnt vmcnt(0)
  2b1c: v_sub_f32_e32 v52, 1.0, v52
  2b20: v_fma_mix_f32 v71, v38, v75, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2b28: s_mov_b64 s[0:1], exec
  2b2c: v_mul_legacy_f32_e32 v54, v54, v69
  2b30: v_and_b32_e32 v69, 1, v59
  2b34: v_mul_legacy_f32_e32 v72, v52, v50
  2b38: v_fma_f32 v59, -v71, v92, 1.0
  2b40: v_mul_legacy_f32_e32 v102, v54, v52
  2b44: v_cmp_eq_u32_e32 vcc, 1, v69
  2b48: v_fma_mix_f32 v52, s82, v70, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2b50: v_cndmask_b32_e32 v79, v50, v72, vcc
  2b54: v_mov_b32_e32 v50, 1.0
  2b58: v_cmpx_gt_f32_e32 v47, v52
  2b5c: s_nop 0
  2b60: v_fma_mix_f32 v47, s83, v70, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2b68: v_fma_mix_f32 v50, v70, 1.0, -v80 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  2b70: v_rcp_f32_e32 v47, v47
  2b74: v_mul_legacy_f32_e64 v50, v50, v47 clamp
  2b7c: s_nop 0
  2b80: s_mov_b64 exec, s[0:1]
  2b84: s_nop 0
  2b88: s_nop 0
  2b8c: buffer_load_dwordx2 v[69:70], v36, s[44:47], 0 idxen offset:300
  2b94: v_fma_f32 v36, -v50, v43, 1.0
  2b9c: s_mov_b64 s[0:1], exec
  2ba0: v_fma_f32 v36, -v36, v38, 1.0
  2ba8: v_mul_legacy_f32_e32 v38, v36, v31
  2bac: s_waitcnt vmcnt(0)
  2bb0: v_fma_mix_f32 v36, v40, 1.0, -v69 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  2bb8: v_fma_mix_f32 v43, v45, 1.0, -v70 op_sel_hi:[0,0,1]
  2bc0: v_fma_mix_f32 v40, v38, v36, v69 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  2bc8: v_fma_mix_f32 v36, v38, v43, v70 op_sel_hi:[0,0,1]
  2bd0: v_cmpx_lt_f32_e32 0, v40
  2bd4: s_cbranch_execz 22                                   ; -> L_2c30
  2bd8: v_fma_f32 v43, v38, v65, v57
  2be0: v_fma_f32 v45, v38, v66, v58
  2be8: v_fma_f32 v38, v38, v64, v56
  2bf0: v_rcp_f32_e32 v40, v40
  2bf4: v_mul_legacy_f32_e32 v43, 0x3f372474, v43            ; 0x3f372474=0.7154f
  2bfc: v_fmac_f32_e32 v43, 0x3e59999a, v45                  ; 0x3e59999a=0.2125f
  2c04: v_fmac_f32_e64 v43, 0x3d93a92a, v38 clamp            ; 0x3d93a92a=0.0721f
  2c10: v_sub_f32_e32 v38, 1.0, v36
  2c14: v_mul_legacy_f32_e64 v40, v40, v43 clamp
  2c1c: v_fmac_f32_e32 v36, v40, v38
  2c20: v_mul_legacy_f32_e32 v99, v36, v99
  2c24: v_mul_legacy_f32_e32 v90, v36, v90
  2c28: v_mul_legacy_f32_e32 v89, v36, v89
  2c2c: s_nop 0
L_2c30:
  2c30: s_mov_b64 exec, s[0:1]
  2c34: v_mov_b32_e32 v38, -1
L_2c38:
  2c38: s_mov_b64 exec, s[68:69]
  2c3c: s_mov_b64 s[0:1], exec
  2c40: v_cmpx_eq_u32_e32 -1, v38
  2c44: s_cbranch_execz -1038                                ; -> L_1c10
  2c48: v_sub_f32_e32 v36, v99, v12
  2c4c: v_sub_f32_e32 v38, v90, v13
  2c50: v_sub_f32_e32 v40, v89, v14
  2c54: v_sub_f32_e32 v43, 1.0, v102
  2c58: v_sub_f32_e32 v45, 1.0, v79
  2c5c: v_fmac_f32_e32 v12, v102, v36
  2c60: v_sub_f32_e32 v36, v91, v20
  2c64: v_fmac_f32_e32 v13, v102, v38
  2c68: v_sub_f32_e32 v38, v88, v11
  2c6c: v_fmac_f32_e32 v14, v102, v40
  2c70: v_sub_f32_e32 v40, v84, v27
  2c74: v_mul_legacy_f32_e32 v67, v43, v67
  2c78: v_fmac_f32_e32 v20, v79, v36
  2c7c: v_sub_f32_e32 v36, v87, v28
  2c80: v_fmac_f32_e32 v11, v79, v38
  2c84: v_sub_f32_e32 v38, v86, v32
  2c88: v_sub_f32_e32 v43, 1.0, v85
  2c8c: v_mul_legacy_f32_e32 v42, v45, v42
  2c90: v_min_f32_e32 v33, v33, v59
  2c94: v_fmac_f32_e32 v28, v85, v36
  2c98: v_fmac_f32_e32 v32, v85, v38
  2c9c: v_fmac_f32_e32 v27, v85, v40
  2ca0: v_mul_legacy_f32_e32 v30, v43, v30
  2ca4: s_branch -1062                                       ; -> L_1c10
L_2ca8:
  2ca8: s_mov_b64 exec, s[60:61]
  2cac: v_mul_legacy_f32_e32 v23, v32, v32
  2cb0: v_sub_f32_e32 v7, 1.0, v67
  2cb4: v_sub_f32_e32 v6, 1.0, v42
  2cb8: v_mov_b32_e32 v9, 0
  2cbc: v_sub_f32_e32 v16, 1.0, v30
  2cc0: v_fmac_f32_e32 v23, v28, v28
  2cc4: v_mul_legacy_f32_e32 v22, v35, v49
  2cc8: v_mul_legacy_f32_e32 v5, v6, v21
  2ccc: v_mul_legacy_f32_e32 v18, v49, v29
  2cd0: v_mul_legacy_f32_e32 v6, v16, v21
  2cd4: v_mul_legacy_f32_e32 v7, v7, v21
  2cd8: v_mul_legacy_f32_e32 v8, v33, v21
  2cdc: v_fmac_f32_e32 v23, v27, v27
  2ce0: v_mov_b32_e32 v17, v9
  2ce4: v_mov_b32_e32 v16, v9
  2ce8: s_mov_b64 s[0:1], exec
  2cec: v_cmpx_lt_f32_e32 0x3727c5ac, v23                    ; 0x3727c5ac=1e-05f
  2cf4: v_rsq_f32_e32 v9, v23
  2cf8: v_mul_legacy_f32_e32 v16, v9, v28
  2cfc: v_mul_legacy_f32_e32 v17, v9, v32
  2d00: v_mul_legacy_f32_e32 v9, v9, v27
  2d04: s_mov_b64 exec, s[0:1]
  2d08: v_mul_legacy_f32_e32 v24, v4, v10
  2d0c: v_mov_b32_e32 v21, 0
  2d10: s_mov_b64 s[0:1], exec
  2d14: v_fmac_f32_e32 v24, v3, v22
  2d18: v_mov_b32_e32 v23, v21
  2d1c: s_waitcnt vmcnt(0)
  2d20: v_mov_b32_e32 v26, v21
  2d24: v_mov_b32_e32 v25, v21
  2d28: v_fmac_f32_e32 v24, v2, v18
  2d2c: v_add_f32_e32 v27, -1.0, v24
  2d30: v_cmpx_le_f32_e64 0x38d1b717, |v27|                  ; 0x38d1b717=0.0001f
  2d3c: s_cbranch_execz 29                                   ; -> L_2db4
  2d40: v_add_f32_e32 v21, 1.0, v24
  2d44: s_mov_b64 s[2:3], exec
  2d48: v_cmpx_gt_f32_e64 0x38d1b717, |v21|                  ; 0x38d1b717=0.0001f
  2d54: v_cmp_gt_f32_e64 s[6:7], |v2|, |v3|
  2d5c: v_cmp_gt_f32_e64 s[8:9], |v2|, |v4|
  2d64: s_and_b64 s[6:7], s[6:7], s[8:9]
  2d68: v_cndmask_b32_e64 v10, 0, 1.0, s[6:7]
  2d70: v_cndmask_b32_e64 v18, 1.0, 0, s[6:7]
  2d78: s_xor_b64 s[6:7], s[6:7], -1
  2d7c: s_and_saveexec_b64 s[6:7], s[6:7]
  2d80: s_mov_b64 exec, s[6:7]
  2d84: v_mov_b32_e32 v22, 0
  2d88: s_mov_b64 exec, s[2:3]
  2d8c: v_mul_legacy_f32_e32 v23, v10, v2
  2d90: v_mul_legacy_f32_e32 v24, v18, v3
  2d94: v_mul_legacy_f32_e32 v27, v22, v4
  2d98: v_add_f32_e32 v21, -1.0, v21
  2d9c: v_fma_f32 v25, v18, v4, -v23
  2da4: v_fma_f32 v26, v22, v2, -v24
  2dac: v_fma_f32 v23, v10, v3, -v27
L_2db4:
  2db4: s_mov_b64 exec, s[0:1]
  2db8: v_mul_legacy_f32_e32 v2, v26, v8
  2dbc: v_mul_legacy_f32_e32 v4, v25, v8
  2dc0: v_fma_f32 v10, v21, v8, 1.0
  2dc8: v_mul_legacy_f32_e32 v18, v23, v8
  2dcc: s_load_dwordx4 s[28:31], s[4:5], 0x2e0
  2dd4: v_mul_legacy_f32_e32 v3, v2, v2
  2dd8: v_sub_f32_e32 v8, 1.0, v8
  2ddc: v_fmac_f32_e32 v3, v4, v4
  2de0: v_fmac_f32_e32 v3, v10, v10
  2de4: v_fmac_f32_e32 v3, v18, v18
  2de8: s_waitcnt lgkmcnt(0)
  2dec: s_buffer_load_dword s4, s[28:31], 0x620
  2df4: v_rsq_f32_e32 v3, v3
  2df8: s_buffer_load_dwordx2 s[2:3], s[28:31], 0x6c0
  2e00: v_mul_legacy_f32_e32 v2, v3, v2
  2e04: v_mul_legacy_f32_e32 v4, v3, v4
  2e08: v_mul_legacy_f32_e32 v18, v3, v18
  2e0c: v_mul_legacy_f32_e32 v3, v10, v3
  2e10: v_mul_legacy_f32_e32 v22, v2, v16
  2e14: v_mul_legacy_f32_e32 v21, v4, v9
  2e18: v_mul_legacy_f32_e32 v23, v18, v17
  2e1c: v_fma_f32 v10, v4, v17, -v22
  2e24: v_fma_f32 v21, v18, v16, -v21
  2e2c: v_fma_f32 v22, v2, v9, -v23
  2e34: s_waitcnt lgkmcnt(0)
  2e38: v_sub_f32_e64 v24, s3, s2
  2e40: v_fmac_f32_e32 v10, v3, v9
  2e44: v_fmac_f32_e32 v21, v3, v17
  2e48: v_fmac_f32_e32 v22, v3, v16
  2e4c: v_rcp_f32_e32 v24, v24
  2e50: v_mul_legacy_f32_e32 v3, v10, v4
  2e54: v_mul_legacy_f32_e32 v23, v21, v18
  2e58: v_fma_f32 v3, v22, v18, -v3
  2e60: v_fma_f32 v10, v10, v2, -v23
  2e68: v_mul_legacy_f32_e32 v2, v22, v2
  2e6c: v_and_b32_e32 v25, 0x7fffffff, v24
  2e74: v_fmac_f32_e32 v17, 2.0, v3
  2e78: v_fmac_f32_e32 v16, 2.0, v10
  2e7c: v_fma_f32 v2, v21, v4, -v2
  2e84: ds_swizzle_b32 v18, v17 offset:swizzle(QUAD_PERM,1,1,1,1)
  2e8c: v_add_f32_e64 v3, |v17|, |v16|
  2e94: v_fmac_f32_e32 v9, 2.0, v2
  2e98: ds_swizzle_b32 v21, v16 offset:swizzle(QUAD_PERM,2,2,2,2)
  2ea0: v_add_f32_e64 v2, v3, |v9|
  2ea8: ds_swizzle_b32 v22, v9 offset:swizzle(QUAD_PERM,2,2,2,2)
  2eb0: ds_swizzle_b32 v23, v9 offset:swizzle(QUAD_PERM,1,1,1,1)
  2eb8: v_rcp_f32_e32 v2, v2
  2ebc: v_mul_legacy_f32_e32 v3, v16, v2
  2ec0: v_mul_legacy_f32_e32 v4, v17, v2
  2ec4: v_mul_legacy_f32_e64 v10, v9, -v2 clamp
  2ecc: ds_swizzle_b32 v9, v9 offset:swizzle(QUAD_PERM,0,0,0,0)
  2ed4: v_cmp_le_f32_e64 s[0:1], 0, v3
  2edc: v_cmp_le_f32_e32 vcc, 0, v4
  2ee0: v_cndmask_b32_e64 v3, -v10, v10, s[0:1]
  2ee8: v_cndmask_b32_e64 v4, -v10, v10, vcc
  2ef0: s_mov_b32 s0, 0x44fff000                             ; 0x44fff000=2047.5f
  2ef8: ds_swizzle_b32 v10, v17 offset:swizzle(QUAD_PERM,2,2,2,2)
  2f00: v_fmac_f32_e32 v3, v16, v2
  2f04: v_fmac_f32_e32 v4, v17, v2
  2f08: ds_swizzle_b32 v17, v17 offset:swizzle(QUAD_PERM,0,0,0,0)
  2f10: v_fma_f32 v2, 0x44fff000, v3, s0                     ; 0x44fff000=2047.5f
  2f1c: v_fma_f32 v3, 0x44fff000, v4, s0                     ; 0x44fff000=2047.5f
  2f28: v_cmp_class_f32_e64 s[0:1], v24, 0x204
  2f34: s_waitcnt lgkmcnt(2)
  2f38: v_sub_f32_e32 v23, v23, v9
  2f3c: v_sub_f32_e32 v9, v22, v9
  2f40: v_cvt_u32_f32_e32 v2, v2
  2f44: v_cvt_u32_f32_e32 v3, v3
  2f48: v_sub_f32_e64 v22, 1.0, v20 clamp
  2f50: v_lshl_or_b32 v3, v3, 12, v2
  2f58: v_cvt_f32_ubyte0_e32 v2, v2
  2f5c: v_cvt_f32_ubyte1_e32 v4, v3
  2f60: v_cvt_f32_ubyte2_e32 v3, v3
  2f64: v_cvt_u32_f32_e32 v2, v2
  2f68: s_waitcnt lgkmcnt(0)
  2f6c: v_sub_f32_e32 v10, v10, v17
  2f70: v_sub_f32_e32 v18, v18, v17
  2f74: v_cvt_u32_f32_e32 v4, v4
  2f78: v_cvt_u32_f32_e32 v3, v3
  2f7c: v_mul_legacy_f32_e32 v10, v10, v10
  2f80: v_lshl_or_b32 v2, v4, 8, v2
  2f88: ds_swizzle_b32 v4, v16 offset:swizzle(QUAD_PERM,1,1,1,1)
  2f90: ds_swizzle_b32 v16, v16 offset:swizzle(QUAD_PERM,0,0,0,0)
  2f98: v_lshl_or_b32 v3, v3, 16, v2
  2fa0: v_and_b32_e32 v2, 0xfff, v2
  2fa8: v_bfe_u32 v3, v3, 12, 12
  2fb0: v_cvt_f32_u32_e32 v2, v2
  2fb4: v_cvt_f32_u32_e32 v3, v3
  2fb8: v_fma_f32 v2, 0x3a000801, v2, -1.0                   ; 0x3a000801=0.0004884005f
  2fc4: v_fma_f32 v3, 0x3a000801, v3, -1.0                   ; 0x3a000801=0.0004884005f
  2fd0: v_sub_f32_e64 v17, 1.0, |v2|
  2fd8: s_waitcnt lgkmcnt(0)
  2fdc: v_sub_f32_e32 v21, v21, v16
  2fe0: v_sub_f32_e32 v4, v4, v16
  2fe4: v_mul_legacy_f32_e32 v16, v18, v18
  2fe8: v_cmp_le_f32_e32 vcc, 0, v3
  2fec: v_sub_f32_e64 v18, v17, |v3|
  2ff4: v_fmac_f32_e32 v10, v21, v21
  2ff8: v_max3_f32 v17, v12, v13, v14
  3000: v_fmac_f32_e32 v16, v4, v4
  3004: v_cndmask_b32_e64 v21, v24, v25, s[0:1]
  300c: v_max_f32_e64 v4, -v18, -v18 clamp
  3014: v_fmac_f32_e32 v10, v9, v9
  3018: v_subrev_f32_e32 v17, s2, v17
  301c: v_fmac_f32_e32 v16, v23, v23
  3020: s_mov_b64 s[0:1], exec
  3024: v_cndmask_b32_e64 v9, v4, -v4, vcc
  302c: v_cmp_le_f32_e32 vcc, 0, v2
  3030: v_mul_legacy_f32_e64 v21, v21, v17 clamp
  3038: v_add_f32_e32 v23, v10, v16
  303c: v_mul_legacy_f32_e32 v16, v22, v13
  3040: v_add_f32_e32 v3, v9, v3
  3044: v_cndmask_b32_e64 v4, v4, -v4, vcc
  304c: v_mul_legacy_f32_e32 v10, v22, v14
  3050: v_mul_legacy_f32_e32 v17, v22, v12
  3054: v_add_f32_e64 v9, s4, 1.0
  305c: v_fmac_f32_e32 v14, 0xbd2a64c3, v21                  ; 0xbd2a64c3=-0.0416f
  3064: v_fmac_f32_e32 v12, 0xbd2a64c3, v21                  ; 0xbd2a64c3=-0.0416f
  306c: v_fma_f32 v22, 0xbd2a64c3, v21, 1.0                  ; 0xbd2a64c3=-0.0416f
  3078: v_fmac_f32_e32 v13, 0xbd2a64c3, v21                  ; 0xbd2a64c3=-0.0416f
  3080: v_mul_legacy_f32_e32 v21, 0.15915494, v23
  3084: v_add_f32_e32 v4, v4, v2
  3088: v_mul_legacy_f32_e32 v23, v3, v3
  308c: v_fma_f32 v12, v20, -v12, v22
  3094: v_fma_f32 v2, v20, -v13, v22
  309c: v_mul_legacy_f32_e32 v9, v21, v9
  30a0: v_fmac_f32_e64 v22, -v14, v20
  30a8: v_fmac_f32_e32 v23, v4, v4
  30ac: v_sqrt_f32_e32 v12, v12
  30b0: v_cmp_eq_u32_e32 vcc, 0, v19
  30b4: v_min_f32_e32 v9, 0x3e3851ec, v9                     ; 0x3e3851ec=0.18f
  30bc: v_fmac_f32_e32 v23, v18, v18
  30c0: v_sqrt_f32_e32 v2, v2
  30c4: v_cndmask_b32_e32 v8, 0, v8, vcc
  30c8: v_sqrt_f32_e32 v13, v22
  30cc: v_sub_f32_e32 v21, 1.0, v12
  30d0: v_sqrt_f32_e32 v14, v9
  30d4: v_sub_f32_e32 v2, 1.0, v2
  30d8: v_rsq_f32_e32 v20, v23
  30dc: v_sub_f32_e32 v9, 1.0, v13
  30e0: v_sqrt_f32_e32 v12, v2
  30e4: v_add_f32_e32 v2, v14, v11
  30e8: v_mul_legacy_f32_e32 v14, 0.5, v18
  30ec: v_mul_legacy_f32_e32 v18, 0.5, v20
  30f0: v_sqrt_f32_e32 v9, v9
  30f4: v_sub_f32_e64 v11, 1.0, v2 clamp
  30fc: v_fma_f32 v2, v14, v20, 0.5
  3104: v_fma_f32 v3, v18, v3, 0.5
  310c: v_sqrt_f32_e32 v13, v21
  3110: v_fma_f32 v4, v18, v4, 0.5
  3118: v_cmpx_lt_f32_e32 0x3b4d2e1c, v17                    ; 0x3b4d2e1c=0.0031308f
  3120: s_mov_b32 s2, 0x3f870a3d                             ; 0x3f870a3d=1.055f
  3128: v_log_f32_e32 v14, v17
  312c: v_mul_legacy_f32_e32 v14, 0x3ed55555, v14            ; 0x3ed55555=0.4166667f
  3134: v_exp_f32_e32 v14, v14
  3138: v_fma_f32 v17, v14, s2, 0xbd6147ae                   ; 0xbd6147ae=-0.055f
  3144: s_andn2_b64 exec, s[0:1], exec
  3148: v_mul_legacy_f32_e32 v17, 0x414eb852, v17            ; 0x414eb852=12.92f
  3150: s_mov_b64 exec, s[0:1]
  3154: s_mov_b64 s[0:1], exec
  3158: v_cmpx_lt_f32_e32 0x3b4d2e1c, v16                    ; 0x3b4d2e1c=0.0031308f
  3160: v_log_f32_e32 v14, v16
  3164: s_mov_b32 s2, 0x3f870a3d                             ; 0x3f870a3d=1.055f
  316c: v_mul_legacy_f32_e32 v14, 0x3ed55555, v14            ; 0x3ed55555=0.4166667f
  3174: v_exp_f32_e32 v14, v14
  3178: v_fma_f32 v14, v14, s2, 0xbd6147ae                   ; 0xbd6147ae=-0.055f
  3184: s_andn2_b64 exec, s[0:1], exec
  3188: v_mul_legacy_f32_e32 v14, 0x414eb852, v16            ; 0x414eb852=12.92f
  3190: s_mov_b64 exec, s[0:1]
  3194: s_mov_b64 s[0:1], exec
  3198: v_cmpx_lt_f32_e32 0x3b4d2e1c, v10                    ; 0x3b4d2e1c=0.0031308f
  31a0: v_log_f32_e32 v10, v10
  31a4: s_mov_b32 s2, 0x3f870a3d                             ; 0x3f870a3d=1.055f
  31ac: v_mul_legacy_f32_e32 v10, 0x3ed55555, v10            ; 0x3ed55555=0.4166667f
  31b4: v_exp_f32_e32 v10, v10
  31b8: v_fma_f32 v10, v10, s2, 0xbd6147ae                   ; 0xbd6147ae=-0.055f
  31c4: s_andn2_b64 exec, s[0:1], exec
  31c8: v_mul_legacy_f32_e32 v10, 0x414eb852, v10            ; 0x414eb852=12.92f
  31d0: s_mov_b64 exec, s[0:1]
  31d4: s_and_saveexec_b64 s[0:1], s[58:59]
  31d8: s_cbranch_execz 93                                   ; -> L_3350
  31dc: v_mov_b32_e32 v18, v14
  31e0: v_mov_b32_e32 v19, v10
  31e4: v_mov_b32_e32 v20, v15
  31e8: s_load_dwordx8 s[0:7], s[56:57], 0x100
  31f0: image_store v[17:20], v[0:1], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  31f8: image_load v[16:19], v[0:1], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3200: v_nop
  3204: s_load_dwordx8 s[8:15], s[56:57], 0xe0
  320c: s_waitcnt vmcnt(0)
  3210: v_sub_f32_e32 v10, v11, v16
  3214: v_fmac_f32_e32 v16, v10, v5
  3218: image_store v[16:19], v[0:1], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3220: s_waitcnt lgkmcnt(0)
  3224: image_load v[16:19], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  322c: s_waitcnt vmcnt(0)
  3230: v_sub_f32_e32 v10, v13, v16
  3234: v_sub_f32_e32 v14, v12, v17
  3238: v_sub_f32_e32 v9, v9, v18
  323c: v_fmac_f32_e32 v16, v10, v7
  3240: v_fmac_f32_e32 v17, v14, v7
  3244: v_fmac_f32_e32 v18, v9, v7
  3248: image_store v[16:19], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3250: image_load v[9:12], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3258: v_nop
  325c: s_buffer_load_dword s8, s[28:31], 0x134
  3264: s_waitcnt vmcnt(0)
  3268: v_fma_f32 v7, v9, 2.0, -1.0
  3270: v_mul_legacy_f32_e64 v9, 0x40384a12, |v7|            ; 0x40384a12=2.879521f
  327c: v_mul_legacy_f32_e32 v7, v9, v7
  3280: s_waitcnt lgkmcnt(0)
  3284: v_mul_legacy_f32_e64 v9, 0x40384a12, s8              ; 0x40384a12=2.879521f
  3290: v_mul_legacy_f32_e32 v13, s8, v7
  3294: v_rcp_f32_e32 v9, v9
  3298: v_mul_legacy_f32_e32 v8, v13, v8
  329c: v_fma_f32 v7, v7, s8, -v8
  32a4: s_load_dwordx8 s[8:15], s[56:57], 0xc0
  32ac: v_mul_legacy_f32_e32 v7, v7, v9
  32b0: v_sqrt_f32_e64 v8, |v7|
  32b8: v_bfi_b32 v7, 0x80000000, v7, v8                     ; 0x80000000=-0f
  32c4: v_fma_f32 v9, v7, 0.5, 0.5 clamp
  32cc: image_store v[9:12], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  32d4: s_waitcnt lgkmcnt(0)
  32d8: image_load v[7:10], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  32e0: v_nop
  32e4: s_load_dwordx8 s[0:7], s[56:57], 0x120
  32ec: v_sub_f32_e32 v11, 1.0, v6
  32f0: s_waitcnt vmcnt(0)
  32f4: v_sub_f32_e32 v4, v4, v7
  32f8: v_sub_f32_e32 v3, v3, v8
  32fc: v_sub_f32_e32 v15, v2, v9
  3300: v_mul_legacy_f32_e32 v10, v10, v11
  3304: v_fmac_f32_e32 v7, v4, v6
  3308: v_fmac_f32_e32 v8, v3, v6
  330c: v_fmac_f32_e32 v9, v15, v6
  3310: image_store v[7:10], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3318: s_waitcnt lgkmcnt(0)
  331c: image_load v[6:9], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3324: v_sub_f32_e32 v10, 1.0, v5
  3328: s_waitcnt vmcnt(0)
  332c: v_fma_f32 v2, v5, -v6, v6
  3334: v_fma_f32 v3, v5, -v7, v7
  333c: v_fma_f32 v4, v5, -v8, v8
  3344: v_mul_legacy_f32_e32 v5, v9, v10
  3348: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_3350:
  3350: s_endpgm
  3354: s_nop 0
L_3358:
  3358: s_branch -3053                                       ; -> L_03a8
  335c: s_endpgm
