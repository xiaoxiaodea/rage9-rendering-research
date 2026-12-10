; ============================================================================
; SHADER: vfx_proj_decal_vbuffer:CS_ProjDecalResolve_Scalarized_466256e5_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x34a8 (13120B, header) | INSNS: 2529 | BAD: 0 | CONST_POOL: 0B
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
  0004: s_mov_b64 s[50:51], exec
  0008: s_wqm_b64 exec, exec
  000c: s_mov_b32 s48, s5
  0010: s_mov_b32 s49, 0
  0014: v_mov_b32_e32 v1, s8
  0018: s_load_dwordx4 s[0:3], s[48:49], 0xa0
  0020: s_waitcnt lgkmcnt(0)
  0024: buffer_load_dword v1, v1, s[0:3], 0 idxen
  002c: s_waitcnt vmcnt(0)
  0030: v_readfirstlane_b32 s5, v1
  0034: s_cmp_eq_u32 s5, -1
  0038: s_cbranch_scc1 0xcbd                                 ; -> L_3330
  003c: s_load_dwordx4 s[20:23], s[48:49], 0x1a0
  0044: v_lshrrev_b32_e32 v2, 1, v0
  0048: v_and_b32_e32 v1, 1, v0
  004c: v_bfe_u32 v3, v0, 1, 1
  0054: v_lshrrev_b32_e32 v0, 3, v0
  0058: v_and_b32_e32 v2, 6, v2
  005c: v_and_or_b32 v3, v0, 0x1ffffffe, v3
  0068: s_waitcnt lgkmcnt(0)
  006c: s_buffer_load_dwordx4 s[0:3], s[20:23], null
  0074: s_waitcnt lgkmcnt(0)
  0078: s_lshl_b32 s3, s5, 3
  007c: s_bfe_u32 s2, s5, 0x100010
  0084: s_and_b32 s3, s3, 0x7fff8
  008c: v_or3_b32 v0, v2, v1, s3
  0094: v_lshl_add_u32 v1, s2, 3, v3
  009c: v_cmp_le_u32_e32 vcc, s0, v0
  00a0: v_cmp_le_u32_e64 s[0:1], s1, v1
  00a8: s_or_b64 s[0:1], vcc, s[0:1]
  00ac: s_xor_b64 s[0:1], s[0:1], -1
  00b0: s_and_saveexec_b64 s[0:1], s[0:1]
  00b4: s_cbranch_execz 0xc9e                                ; -> L_3330
  00b8: s_load_dwordx4 s[24:27], s[48:49], 0x80
  00c0: s_load_dwordx4 s[0:3], s[48:49], 64
  00c8: s_load_dwordx8 s[12:19], s[48:49], 96
  00d0: v_cvt_f32_u32_e32 v7, v0
  00d4: v_cvt_f32_u32_e32 v6, v1
  00d8: v_mov_b32_e32 v2, s8
  00dc: s_and_b64 s[8:9], s[50:51], exec
  00e0: v_add_f32_e32 v8, 0.5, v7
  00e4: v_add_f32_e32 v9, 0.5, v6
  00e8: v_add_f32_e32 v14, v7, v7
  00ec: v_add_f32_e32 v6, v6, v6
  00f0: s_and_b64 s[36:37], exec, s[8:9]
  00f4: v_cvt_u32_f32_e32 v0, v8
  00f8: v_cvt_u32_f32_e32 v1, v9
  00fc: s_waitcnt lgkmcnt(0)
  0100: buffer_load_dword v10, v2, s[24:27], 0 idxen
  0108: buffer_load_dword v11, v2, s[24:27], 0 idxen offset:4
  0110: buffer_load_dword v12, v2, s[24:27], 0 idxen offset:8
  0118: buffer_load_dword v13, v2, s[24:27], 0 idxen offset:12
  0120: image_load v[2:5], v[0:1], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0128: s_buffer_load_dwordx2 s[40:41], s[0:3], 76
  0130: s_waitcnt lgkmcnt(0)
  0134: v_fma_f32 v7, -v6, s41, 1.0
  013c: v_fma_f32 v17, v14, s40, -1.0
  0144: s_waitcnt vmcnt(4)
  0148: v_readfirstlane_b32 s61, v10
  014c: s_waitcnt vmcnt(3)
  0150: v_readfirstlane_b32 s60, v11
  0154: s_waitcnt vmcnt(2)
  0158: v_readfirstlane_b32 s59, v12
  015c: s_waitcnt vmcnt(1)
  0160: v_readfirstlane_b32 s58, v13
  0164: s_waitcnt vmcnt(0)
  0168: v_cmpx_ne_u32_e32 0, v3
  016c: s_cbranch_execz 0xc70                                ; -> L_3330
  0170: s_mov_b32 s5, 0
  0174: s_buffer_load_dwordx8 s[8:15], s[0:3], 8
  017c: s_buffer_load_dwordx4 s[32:35], s[0:3], 40
  0184: s_buffer_load_dwordx2 s[42:43], s[0:3], 68
  018c: s_load_dwordx4 s[28:31], s[4:5], 0x3c0
  0194: s_load_dwordx4 s[0:3], s[4:5], 0x560
  019c: s_load_dwordx4 s[24:27], s[4:5], 0xd80
  01a4: s_mov_b32 s7, -1
  01a8: v_lshrrev_b32_e32 v10, 16, v3
  01ac: v_add_nc_u32_sdwa v15, s7, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  01b4: s_buffer_load_dwordx2 s[38:39], s[20:23], 16
  01bc: s_load_dwordx8 s[16:23], s[4:5], 0x940
  01c4: v_mul_f32_e32 v3, s41, v9
  01c8: v_cvt_f32_ubyte3_e32 v9, v4
  01cc: v_mul_f32_e32 v8, s40, v8
  01d0: v_cvt_f32_ubyte3_e32 v11, v5
  01d4: v_and_b32_e32 v4, 0xffffff, v4
  01dc: v_and_b32_e32 v5, 0xffffff, v5
  01e4: v_fma_f32 v9, 0x3c008081, v9, -1.0                   ; 0x3c008081=0.007843138f
  01f0: s_mov_b32 s7, 0x33800001                             ; 0x33800001=f16(5.9605e-08,0.23438)
  01f8: v_fma_f32 v11, 0x3c008081, v11, -1.0                 ; 0x3c008081=0.007843138f
  0204: s_waitcnt lgkmcnt(0)
  0208: v_fma_f32 v22, s14, v7, s15
  0210: v_fma_f32 v18, v7, s33, s34
  0218: v_mul_f32_e32 v8, s42, v8
  021c: v_mul_f32_e32 v3, s43, v3
  0220: v_sub_f32_e64 v12, 1.0, |v9|
  0228: buffer_load_dword v19, v15, s[24:27], 0 idxen offset:8
  0230: buffer_load_dword v20, v10, s[0:3], 0 idxen offset:28
  0238: buffer_load_dword v10, v10, s[0:3], 0 idxen offset:32
  0240: v_cvt_u32_f32_e32 v13, v8
  0244: v_cvt_u32_f32_e32 v14, v3
  0248: v_sub_f32_e64 v21, v12, |v11|
  0250: s_ff1_i32_b32 s0, s38
  0254: v_cmp_le_f32_e32 vcc, 0, v11
  0258: s_and_b32 s2, s0, 31
  025c: image_load v3, v[13:14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0264: v_max_f32_e64 v8, -v21, -v21 clamp
  026c: v_cmp_le_f32_e64 s[0:1], 0, v9
  0274: v_fma_f32 v7, s11, v7, s12
  027c: v_add_f32_e64 v16, s9, 1.0
  0284: v_cvt_f32_u32_e32 v4, v4
  0288: v_cvt_f32_u32_e32 v5, v5
  028c: v_cndmask_b32_e64 v12, v8, -v8, s[0:1]
  0294: v_cndmask_b32_e64 v8, v8, -v8, vcc
  029c: v_fmac_f32_e32 v18, s32, v17
  02a0: v_fmac_f32_e32 v22, s13, v17
  02a4: v_fmac_f32_e32 v7, s10, v17
  02a8: v_add_f32_e32 v9, v12, v9
  02ac: v_add_f32_e32 v11, v8, v11
  02b0: v_and_b32_e32 v17, 0x7ffff, v2
  02b8: v_mul_legacy_f32_e64 v12, 0x33800001, v5 clamp       ; 0x33800001=f16(5.9605e-08,0.23438)
  02c4: v_mad_legacy_f32 v5, -v4, s7, 1.0 clamp
  02cc: v_mul_legacy_f32_e64 v14, 0x33800001, v4 clamp       ; 0x33800001=f16(5.9605e-08,0.23438)
  02d8: v_mul_legacy_f32_e32 v6, v11, v11
  02dc: s_ff1_i32_b32 s0, s39
  02e0: s_and_b32 s7, s0, 31
  02e4: v_sub_f32_e32 v13, v5, v12
  02e8: v_fmac_f32_e32 v6, v9, v9
  02ec: v_fmac_f32_e32 v6, v21, v21
  02f0: v_rsq_f32_e32 v4, v6
  02f4: s_waitcnt vmcnt(3)
  02f8: v_and_b32_e32 v6, s38, v19
  02fc: s_waitcnt vmcnt(1)
  0300: v_and_b32_e32 v10, 0xffff, v10
  0308: buffer_load_dword v8, v10, s[28:31], 0 idxen
  0310: v_cmp_eq_u32_e32 vcc, 0, v10
  0314: s_waitcnt vmcnt(1)
  0318: v_sub_f32_e32 v2, v16, v3
  031c: v_mul_legacy_f32_e32 v3, v11, v4
  0320: v_lshrrev_b32_e32 v11, s2, v6
  0324: v_lshrrev_b32_e32 v10, 16, v20
  0328: v_rcp_f32_e32 v2, v2
  032c: v_cmp_lt_u32_e64 s[2:3], 63, v11
  0334: v_mul_legacy_f32_e32 v16, s8, v2
  0338: v_mul_legacy_f32_e32 v2, v9, v4
  033c: v_and_b32_e32 v9, s39, v19
  0340: v_mul_legacy_f32_e32 v4, v4, v21
  0344: v_mul_legacy_f32_e32 v5, v16, v7
  0348: v_mul_legacy_f32_e32 v6, v16, v22
  034c: v_mul_legacy_f32_e32 v7, v16, v18
  0350: v_lshrrev_b32_e32 v9, s7, v9
  0354: s_waitcnt vmcnt(0)
  0358: v_cmp_eq_u32_e64 s[0:1], -1, v8
  0360: s_or_b64 s[0:1], vcc, s[0:1]
  0364: s_or_b64 s[0:1], s[0:1], s[2:3]
  0368: s_xor_b64 s[0:1], s[0:1], -1
  036c: s_and_saveexec_b64 s[0:1], s[0:1]
  0370: s_cbranch_execz 0xbef                                ; -> L_3330
  0374: buffer_load_dword v16, v15, s[24:27], 0 idxen
  037c: buffer_load_dword v15, v15, s[24:27], 0 idxen offset:4
  0384: s_mov_b32 s7, 0
  0388: s_bcnt1_i32_b64 s62, s[36:37]
  038c: s_mov_b64 s[8:9], exec
  0390: s_waitcnt vmcnt(1)
  0394: v_lshlrev_b32_e32 v18, 5, v16
  0398: s_waitcnt vmcnt(0)
  039c: v_lshlrev_b32_e32 v15, 5, v15
  03a0: v_cmpx_gt_i32_e32 0, v16
  03a4: s_cbranch_execz 2                                    ; -> L_03b0
  03a8: s_branch 57                                          ; -> L_0490
  03ac: s_nop 0
L_03b0:
  03b0: s_andn2_b64 exec, s[8:9], exec
  03b4: s_cbranch_execz 0xe8                                 ; -> L_0758
  03b8: v_mul_u32_u24_e32 v19, 3, v17
  03bc: s_mov_b64 s[10:11], exec
  03c0: s_mov_b64 s[12:13], exec
  03c4: s_nop 0
L_03c8:
  03c8: v_readfirstlane_b32 s0, v18
  03cc: v_cmpx_eq_u32_e32 s0, v18
  03d0: s_load_dwordx4 s[0:3], s[6:7], s0
  03d8: s_waitcnt lgkmcnt(0)
  03dc: s_nop 0
  03e0: s_nop 0
  03e4: s_nop 0
  03e8: buffer_load_format_x v16, v19, s[0:3], 0 idxen
  03f0: s_andn2_wrexec_b64 s[12:13], s[12:13]
  03f4: s_cbranch_execnz -12                                 ; -> L_03c8
  03f8: s_mov_b64 exec, s[10:11]
  03fc: v_mad_u32_u24 v19, v17, 3, 1
  0404: s_mov_b64 s[10:11], exec
  0408: s_mov_b64 s[12:13], exec
  040c: s_nop 0
L_0410:
  0410: v_readfirstlane_b32 s0, v18
  0414: v_cmpx_eq_u32_e32 s0, v18
  0418: s_load_dwordx4 s[0:3], s[6:7], s0
  0420: s_waitcnt lgkmcnt(0)
  0424: s_nop 0
  0428: s_nop 0
  042c: s_nop 0
  0430: buffer_load_format_x v27, v19, s[0:3], 0 idxen
  0438: s_andn2_wrexec_b64 s[12:13], s[12:13]
  043c: s_cbranch_execnz -12                                 ; -> L_0410
  0440: s_mov_b64 exec, s[10:11]
  0444: v_mad_u32_u24 v19, v17, 3, 2
  044c: s_mov_b64 s[10:11], exec
  0450: s_mov_b64 s[12:13], exec
  0454: s_nop 0
L_0458:
  0458: v_readfirstlane_b32 s0, v18
  045c: v_cmpx_eq_u32_e32 s0, v18
  0460: s_load_dwordx4 s[0:3], s[6:7], s0
  0468: s_waitcnt lgkmcnt(0)
  046c: s_nop 0
  0470: s_nop 0
  0474: s_nop 0
  0478: buffer_load_format_x v17, v19, s[0:3], 0 idxen
  0480: s_andn2_wrexec_b64 s[12:13], s[12:13]
  0484: s_cbranch_execnz -12                                 ; -> L_0458
  0488: s_mov_b64 exec, s[10:11]
  048c: s_branch 0xb2                                        ; -> L_0758
L_0490:
  0490: s_mov_b64 s[10:11], exec
  0494: s_mov_b64 s[12:13], exec
L_0498:
  0498: v_readfirstlane_b32 s0, v18
  049c: v_cmpx_eq_u32_e32 s0, v18
  04a0: s_load_dwordx4 s[0:3], s[6:7], s0
  04a8: s_waitcnt lgkmcnt(0)
  04ac: s_nop 0
  04b0: s_nop 0
  04b4: s_nop 0
  04b8: buffer_load_dword v16, off, s[0:3], 0
  04c0: s_andn2_wrexec_b64 s[12:13], s[12:13]
  04c4: s_cbranch_execnz -12                                 ; -> L_0498
  04c8: s_mov_b64 exec, s[10:11]
  04cc: s_waitcnt vmcnt(0)
  04d0: v_lshlrev_b32_e32 v16, 4, v16
  04d4: s_mov_b64 s[10:11], exec
  04d8: s_mov_b64 s[12:13], exec
  04dc: v_and_or_b32 v16, v16, 0x1ffff0, 12
  04e8: v_lshl_add_u32 v16, v17, 2, v16
L_04f0:
  04f0: v_readfirstlane_b32 s0, v18
  04f4: v_cmpx_eq_u32_e32 s0, v18
  04f8: s_load_dwordx4 s[0:3], s[6:7], s0
  0500: s_waitcnt lgkmcnt(0)
  0504: s_nop 0
  0508: s_nop 0
  050c: s_nop 0
  0510: buffer_load_dword v17, v16, s[0:3], 0 offen
  0518: s_andn2_wrexec_b64 s[12:13], s[12:13]
  051c: s_cbranch_execnz -12                                 ; -> L_04f0
  0520: s_mov_b64 exec, s[10:11]
  0524: s_waitcnt vmcnt(0)
  0528: v_lshrrev_b32_e32 v16, 17, v17
  052c: s_mov_b64 s[10:11], exec
  0530: s_mov_b64 s[12:13], exec
  0534: v_and_b32_e32 v16, 0x7ff0, v16
  053c: s_nop 0
L_0540:
  0540: v_readfirstlane_b32 s0, v18
  0544: v_cmpx_eq_u32_e32 s0, v18
  0548: s_load_dwordx4 s[0:3], s[6:7], s0
  0550: s_waitcnt lgkmcnt(0)
  0554: s_nop 0
  0558: s_nop 0
  055c: s_nop 0
  0560: buffer_load_dwordx2 v[19:20], off, s[0:3], 0
  0568: s_andn2_wrexec_b64 s[12:13], s[12:13]
  056c: s_cbranch_execnz -12                                 ; -> L_0540
  0570: s_mov_b64 exec, s[10:11]
  0574: s_mov_b64 s[10:11], exec
  0578: s_mov_b64 s[12:13], exec
  057c: s_nop 0
L_0580:
  0580: v_readfirstlane_b32 s0, v18
  0584: v_cmpx_eq_u32_e32 s0, v18
  0588: s_load_dwordx4 s[0:3], s[6:7], s0
  0590: s_waitcnt lgkmcnt(0)
  0594: s_nop 0
  0598: s_nop 0
  059c: s_nop 0
  05a0: buffer_load_dwordx2 v[21:22], v16, s[0:3], 0 offen offset:12
  05a8: s_andn2_wrexec_b64 s[12:13], s[12:13]
  05ac: s_cbranch_execnz -12                                 ; -> L_0580
  05b0: s_mov_b64 exec, s[10:11]
  05b4: s_waitcnt vmcnt(0)
  05b8: v_and_b32_e32 v16, 0xffff, v22
  05c0: v_lshlrev_b32_e32 v21, 2, v21
  05c4: v_lshlrev_b32_e32 v19, 4, v19
  05c8: v_lshlrev_b32_e32 v22, 2, v20
  05cc: s_mov_b64 s[10:11], exec
  05d0: s_mov_b64 s[12:13], exec
  05d4: v_and_or_b32 v16, v21, 0x10000, v16
  05e0: v_and_or_b32 v19, v19, 0x1ffff0, 12
  05ec: v_lshlrev_b32_e32 v21, 1, v17
  05f0: v_lshlrev_b32_e32 v16, 1, v16
  05f4: v_add3_u32 v19, v19, v22, v16
  05fc: v_and_b32_e32 v16, 0xfe, v21
  0604: v_add_nc_u32_e32 v16, v19, v16
  0608: v_and_b32_e32 v20, 0x7ffffffc, v16
L_0610:
  0610: v_readfirstlane_b32 s0, v18
  0614: v_cmpx_eq_u32_e32 s0, v18
  0618: s_load_dwordx4 s[0:3], s[6:7], s0
  0620: s_waitcnt lgkmcnt(0)
  0624: s_nop 0
  0628: s_nop 0
  062c: s_nop 0
  0630: buffer_load_dword v21, v20, s[0:3], 0 offen
  0638: s_andn2_wrexec_b64 s[12:13], s[12:13]
  063c: s_cbranch_execnz -12                                 ; -> L_0610
  0640: s_mov_b64 exec, s[10:11]
  0644: v_lshrrev_b32_e32 v20, 6, v17
  0648: v_lshrrev_b32_e32 v16, 1, v16
  064c: s_waitcnt vmcnt(0)
  0650: v_lshrrev_b32_e32 v22, 16, v21
  0654: v_and_b32_e32 v21, 0xffff, v21
  065c: s_mov_b64 s[10:11], exec
  0660: v_and_b32_e32 v20, 0xfe, v20
  0668: v_and_b32_e32 v16, 1, v16
  066c: s_mov_b64 s[12:13], exec
  0670: v_add_nc_u32_e32 v20, v19, v20
  0674: v_cmp_eq_u32_e32 vcc, 1, v16
  0678: v_cndmask_b32_e32 v16, v21, v22, vcc
  067c: v_and_b32_e32 v21, 0x7ffffffc, v20
  0684: s_nop 0
L_0688:
  0688: v_readfirstlane_b32 s0, v18
  068c: v_cmpx_eq_u32_e32 s0, v18
  0690: s_load_dwordx4 s[0:3], s[6:7], s0
  0698: s_waitcnt lgkmcnt(0)
  069c: s_nop 0
  06a0: s_nop 0
  06a4: s_nop 0
  06a8: buffer_load_dword v22, v21, s[0:3], 0 offen
  06b0: s_andn2_wrexec_b64 s[12:13], s[12:13]
  06b4: s_cbranch_execnz -12                                 ; -> L_0688
  06b8: s_mov_b64 exec, s[10:11]
  06bc: v_lshrrev_b32_e32 v17, 13, v17
  06c0: v_lshrrev_b32_e32 v20, 1, v20
  06c4: s_waitcnt vmcnt(0)
  06c8: v_lshrrev_b32_e32 v21, 16, v22
  06cc: v_and_b32_e32 v22, 0xffff, v22
  06d4: s_mov_b64 s[10:11], exec
  06d8: v_and_b32_e32 v17, 0xfe, v17
  06e0: v_and_b32_e32 v20, 1, v20
  06e4: s_mov_b64 s[12:13], exec
  06e8: v_add_nc_u32_e32 v17, v19, v17
  06ec: v_cmp_eq_u32_e32 vcc, 1, v20
  06f0: v_and_b32_e32 v19, 0x7ffffffc, v17
  06f8: v_cndmask_b32_e32 v27, v22, v21, vcc
  06fc: s_nop 0
L_0700:
  0700: v_readfirstlane_b32 s0, v18
  0704: v_cmpx_eq_u32_e32 s0, v18
  0708: s_load_dwordx4 s[0:3], s[6:7], s0
  0710: s_waitcnt lgkmcnt(0)
  0714: s_nop 0
  0718: s_nop 0
  071c: s_nop 0
  0720: buffer_load_dword v20, v19, s[0:3], 0 offen
  0728: s_andn2_wrexec_b64 s[12:13], s[12:13]
  072c: s_cbranch_execnz -12                                 ; -> L_0700
  0730: s_mov_b64 exec, s[10:11]
  0734: v_lshrrev_b32_e32 v17, 1, v17
  0738: s_waitcnt vmcnt(0)
  073c: v_lshrrev_b32_e32 v18, 16, v20
  0740: v_and_b32_e32 v19, 0xffff, v20
  0748: v_and_b32_e32 v17, 1, v17
  074c: v_cmp_eq_u32_e32 vcc, 1, v17
  0750: v_cndmask_b32_e32 v17, v19, v18, vcc
  0754: s_branch 0xaf8                                       ; -> L_3338
L_0758:
  0758: s_mov_b64 exec, s[8:9]
  075c: s_mov_b64 s[8:9], exec
  0760: s_mov_b64 s[10:11], exec
  0764: s_nop 0
L_0768:
  0768: v_readfirstlane_b32 s0, v15
  076c: v_cmpx_eq_u32_e32 s0, v15
  0770: s_load_dwordx4 s[0:3], s[6:7], s0
  0778: s_waitcnt lgkmcnt(0)
  077c: s_nop 0
  0780: s_nop 0
  0784: s_nop 0
  0788: buffer_load_dword v21, off, s[0:3], 0
  0790: s_andn2_wrexec_b64 s[10:11], s[10:11]
  0794: s_cbranch_execnz -12                                 ; -> L_0768
  0798: s_mov_b64 exec, s[8:9]
  079c: v_mov_b32_e32 v25, 0
  07a0: s_waitcnt vmcnt(0)
  07a4: v_and_b32_e32 v18, 31, v21
  07a8: v_mov_b32_e32 v24, v25
  07ac: v_cmp_eq_u32_e32 vcc, 2, v18
  07b0: v_mov_b32_e32 v23, v25
  07b4: v_mov_b32_e32 v22, v25
  07b8: v_mov_b32_e32 v30, v25
  07bc: v_mov_b32_e32 v29, v25
  07c0: v_mov_b32_e32 v28, v25
  07c4: s_and_saveexec_b64 s[8:9], vcc
  07c8: s_cbranch_execz 32                                   ; -> L_084c
  07cc: s_mov_b64 s[10:11], exec
  07d0: s_mov_b64 s[12:13], exec
  07d4: s_nop 0
L_07d8:
  07d8: v_readfirstlane_b32 s0, v15
  07dc: v_cmpx_eq_u32_e32 s0, v15
  07e0: s_load_dwordx4 s[0:3], s[6:7], s0
  07e8: s_waitcnt lgkmcnt(0)
  07ec: s_nop 0
  07f0: s_nop 0
  07f4: s_nop 0
  07f8: buffer_load_dwordx4 v[22:25], off, s[0:3], 0 offset:96
  0800: s_andn2_wrexec_b64 s[12:13], s[12:13]
  0804: s_cbranch_execnz -12                                 ; -> L_07d8
  0808: s_mov_b64 exec, s[10:11]
  080c: s_mov_b64 s[10:11], exec
  0810: s_mov_b64 s[12:13], exec
  0814: s_nop 0
L_0818:
  0818: v_readfirstlane_b32 s0, v15
  081c: v_cmpx_eq_u32_e32 s0, v15
  0820: s_load_dwordx4 s[0:3], s[6:7], s0
  0828: s_waitcnt lgkmcnt(0)
  082c: s_nop 0
  0830: s_nop 0
  0834: s_nop 0
  0838: buffer_load_dwordx3 v[28:30], off, s[0:3], 0 offset:112
  0840: s_andn2_wrexec_b64 s[12:13], s[12:13]
  0844: s_cbranch_execnz -12                                 ; -> L_0818
  0848: s_mov_b64 exec, s[10:11]
L_084c:
  084c: s_mov_b64 exec, s[8:9]
  0850: s_waitcnt vmcnt(1)
  0854: v_mov_b32_e32 v26, v23
  0858: v_mov_b32_e32 v23, v24
  085c: v_cmp_eq_u32_e64 s[0:1], 3, v18
  0864: s_and_saveexec_b64 s[12:13], s[0:1]
  0868: s_cbranch_execz 25                                   ; -> L_08d0
  086c: v_lshrrev_b32_e32 v18, 3, v21
  0870: v_lshrrev_b32_e32 v19, 7, v21
  0874: s_mov_b64 s[2:3], exec
  0878: s_mov_b64 s[14:15], exec
  087c: v_and_b32_e32 v18, 60, v18
  0880: v_and_b32_e32 v19, 0x1fffffc, v19
  0888: v_mul_lo_u32 v18, v18, v16
  0890: v_add_nc_u32_e32 v22, v18, v19
  0894: s_nop 0
L_0898:
  0898: v_readfirstlane_b32 s8, v15
  089c: v_cmpx_eq_u32_e32 s8, v15
  08a0: s_load_dwordx4 s[8:11], s[6:7], s8
  08a8: s_waitcnt lgkmcnt(0)
  08ac: s_nop 0
  08b0: s_nop 0
  08b4: s_nop 0
  08b8: buffer_load_dwordx3 v[18:20], v22, s[8:11], 0 offen
  08c0: s_andn2_wrexec_b64 s[14:15], s[14:15]
  08c4: s_cbranch_execnz -12                                 ; -> L_0898
  08c8: s_mov_b64 exec, s[2:3]
  08cc: s_waitcnt vmcnt(1)
L_08d0:
  08d0: s_andn2_b64 exec, s[12:13], exec
  08d4: s_cbranch_execz 57                                   ; -> L_09bc
  08d8: s_waitcnt vmcnt(0)
  08dc: v_mov_b32_e32 v20, 0
  08e0: v_mov_b32_e32 v19, v20
  08e4: v_mov_b32_e32 v18, v20
  08e8: s_and_saveexec_b64 s[14:15], vcc
  08ec: s_cbranch_execz 51                                   ; -> L_09bc
  08f0: v_lshrrev_b32_e32 v18, 3, v21
  08f4: v_lshrrev_b32_e32 v19, 7, v21
  08f8: s_mov_b64 s[2:3], exec
  08fc: s_mov_b64 s[16:17], exec
  0900: v_and_b32_e32 v18, 60, v18
  0904: v_and_b32_e32 v19, 0x1fffffc, v19
  090c: v_mul_lo_u32 v18, v18, v16
  0914: v_add_nc_u32_e32 v18, v18, v19
L_0918:
  0918: v_readfirstlane_b32 s8, v15
  091c: v_cmpx_eq_u32_e32 s8, v15
  0920: s_load_dwordx4 s[8:11], s[6:7], s8
  0928: s_waitcnt lgkmcnt(0)
  092c: s_nop 0
  0930: s_nop 0
  0934: s_nop 0
  0938: buffer_load_dwordx2 v[19:20], v18, s[8:11], 0 offen
  0940: s_andn2_wrexec_b64 s[16:17], s[16:17]
  0944: s_cbranch_execnz -12                                 ; -> L_0918
  0948: s_mov_b64 exec, s[2:3]
  094c: s_waitcnt vmcnt(0)
  0950: v_lshlrev_b32_e32 v18, 8, v20
  0954: v_lshrrev_b32_e32 v24, 8, v19
  0958: v_cvt_f32_u32_sdwa v20, v20 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0960: s_mov_b64 s[8:9], exec
  0964: v_perm_b32 v18, v18, v19, 0xc060500
  0970: v_cvt_f32_u32_e32 v19, v24
  0974: v_fmac_f32_e32 v23, v20, v30
  0978: v_cvt_f32_u32_e32 v18, v18
  097c: v_fmac_f32_e32 v22, v19, v28
  0980: v_fmac_f32_e32 v26, v18, v29
  0984: v_cmpx_ne_u32_e32 0, v25
  0988: v_cmp_eq_u32_e64 s[2:3], 1, v25
  0990: v_cndmask_b32_e64 v18, v22, v26, s[2:3]
  0998: v_cndmask_b32_e64 v26, v26, v23, s[2:3]
  09a0: v_cndmask_b32_e64 v22, v23, v22, s[2:3]
  09a8: v_mov_b32_e32 v23, v18
  09ac: s_mov_b64 exec, s[8:9]
  09b0: v_mov_b32_e32 v20, v22
  09b4: v_mov_b32_e32 v19, v26
  09b8: v_mov_b32_e32 v18, v23
L_09bc:
  09bc: s_mov_b64 exec, s[12:13]
  09c0: s_mov_b64 s[2:3], exec
  09c4: s_mov_b64 s[12:13], exec
L_09c8:
  09c8: v_readfirstlane_b32 s8, v15
  09cc: v_cmpx_eq_u32_e32 s8, v15
  09d0: s_load_dwordx4 s[8:11], s[6:7], s8
  09d8: s_waitcnt lgkmcnt(0)
  09dc: s_nop 0
  09e0: s_nop 0
  09e4: s_nop 0
  09e8: buffer_load_dword v22, off, s[8:11], 0 offset:8
  09f0: s_andn2_wrexec_b64 s[12:13], s[12:13]
  09f4: s_cbranch_execnz -12                                 ; -> L_09c8
  09f8: s_mov_b64 exec, s[2:3]
  09fc: s_waitcnt vmcnt(0)
  0a00: v_and_b32_e32 v26, 31, v22
  0a04: v_cmp_eq_u32_e64 s[2:3], 1, v26
  0a0c: s_and_saveexec_b64 s[12:13], s[2:3]
  0a10: s_cbranch_execz 98                                   ; -> L_0b9c
  0a14: v_lshrrev_b32_e32 v23, 3, v22
  0a18: v_lshrrev_b32_e32 v24, 7, v22
  0a1c: s_mov_b64 s[14:15], exec
  0a20: s_mov_b64 s[16:17], exec
  0a24: v_and_b32_e32 v23, 60, v23
  0a28: v_and_b32_e32 v24, 0x1fffffc, v24
  0a30: v_mul_lo_u32 v23, v23, v16
  0a38: v_add_nc_u32_e32 v24, v23, v24
  0a3c: s_nop 0
L_0a40:
  0a40: v_readfirstlane_b32 s8, v15
  0a44: v_cmpx_eq_u32_e32 s8, v15
  0a48: s_load_dwordx4 s[8:11], s[6:7], s8
  0a50: s_waitcnt lgkmcnt(0)
  0a54: s_nop 0
  0a58: s_nop 0
  0a5c: s_nop 0
  0a60: buffer_load_dword v23, v24, s[8:11], 0 offen
  0a68: s_andn2_wrexec_b64 s[16:17], s[16:17]
  0a6c: s_cbranch_execnz -12                                 ; -> L_0a40
  0a70: s_mov_b64 exec, s[14:15]
  0a74: v_nop
  0a78: s_mov_b64 s[10:11], exec
  0a7c: s_waitcnt vmcnt(0)
  0a80: v_cmpx_gt_i32_e32 0, v23
  0a84: s_cbranch_execz 35                                   ; -> L_0b14
  0a88: v_and_b32_e32 v24, 0x3ff, v23
  0a90: v_bfe_u32 v23, v23, 10, 10
  0a98: v_cvt_f32_u32_e32 v24, v24
  0a9c: v_cvt_f32_u32_e32 v23, v23
  0aa0: v_fma_f32 v24, 0x3b002008, v24, -1.0                 ; 0x3b002008=0.001955034f
  0aac: v_fma_f32 v23, 0x3b002008, v23, -1.0                 ; 0x3b002008=0.001955034f
  0ab8: v_sub_f32_e64 v25, 1.0, |v24|
  0ac0: v_cmp_le_f32_e64 s[8:9], 0, v23
  0ac8: v_sub_f32_e64 v28, v25, |v23|
  0ad0: v_max_f32_e64 v25, -v28, -v28 clamp
  0ad8: v_cndmask_b32_e64 v29, v25, -v25, s[8:9]
  0ae0: v_cmp_le_f32_e64 s[8:9], 0, v24
  0ae8: v_add_f32_e32 v29, v29, v23
  0aec: v_cndmask_b32_e64 v25, v25, -v25, s[8:9]
  0af4: v_add_f32_e32 v23, v25, v24
  0af8: v_mul_legacy_f32_e32 v24, v29, v29
  0afc: v_fmac_f32_e32 v24, v23, v23
  0b00: v_fmac_f32_e32 v24, v28, v28
  0b04: v_rsq_f32_e32 v24, v24
  0b08: v_mul_legacy_f32_e32 v23, v23, v24
  0b0c: v_mul_legacy_f32_e32 v25, v29, v24
  0b10: v_mul_legacy_f32_e32 v24, v24, v28
L_0b14:
  0b14: s_andn2_b64 exec, s[10:11], exec
  0b18: s_cbranch_execz 31                                   ; -> L_0b98
  0b1c: v_cvt_f32_ubyte0_e32 v24, v23
  0b20: v_cvt_f32_ubyte1_e32 v23, v23
  0b24: v_fma_f32 v24, 0x3c008081, v24, -1.0                 ; 0x3c008081=0.007843138f
  0b30: v_fma_f32 v23, 0x3c008081, v23, -1.0                 ; 0x3c008081=0.007843138f
  0b3c: v_sub_f32_e64 v25, 1.0, |v24|
  0b44: v_cmp_le_f32_e64 s[8:9], 0, v23
  0b4c: v_sub_f32_e64 v28, v25, |v23|
  0b54: v_max_f32_e64 v25, -v28, -v28 clamp
  0b5c: v_cndmask_b32_e64 v29, v25, -v25, s[8:9]
  0b64: v_cmp_le_f32_e64 s[8:9], 0, v24
  0b6c: v_add_f32_e32 v29, v29, v23
  0b70: v_cndmask_b32_e64 v25, v25, -v25, s[8:9]
  0b78: v_add_f32_e32 v23, v25, v24
  0b7c: v_mul_legacy_f32_e32 v24, v29, v29
  0b80: v_fmac_f32_e32 v24, v23, v23
  0b84: v_fmac_f32_e32 v24, v28, v28
  0b88: v_rsq_f32_e32 v24, v24
  0b8c: v_mul_legacy_f32_e32 v23, v23, v24
  0b90: v_mul_legacy_f32_e32 v25, v29, v24
  0b94: v_mul_legacy_f32_e32 v24, v24, v28
L_0b98:
  0b98: s_mov_b64 exec, s[10:11]
L_0b9c:
  0b9c: s_andn2_b64 exec, s[12:13], exec
  0ba0: s_cbranch_execz 49                                   ; -> L_0c68
  0ba4: v_mov_b32_e32 v24, 0
  0ba8: s_mov_b64 s[14:15], exec
  0bac: v_mov_b32_e32 v25, v24
  0bb0: v_mov_b32_e32 v23, v24
  0bb4: v_cmpx_eq_u32_e32 7, v26
  0bb8: s_cbranch_execz 43                                   ; -> L_0c68
  0bbc: v_lshrrev_b32_e32 v23, 3, v22
  0bc0: v_lshrrev_b32_e32 v24, 7, v22
  0bc4: s_mov_b64 s[16:17], exec
  0bc8: s_mov_b64 s[18:19], exec
  0bcc: v_and_b32_e32 v23, 60, v23
  0bd0: v_and_b32_e32 v24, 0x1fffffc, v24
  0bd8: v_mul_lo_u32 v23, v23, v16
  0be0: v_add_nc_u32_e32 v23, v23, v24
  0be4: s_nop 0
L_0be8:
  0be8: v_readfirstlane_b32 s8, v15
  0bec: v_cmpx_eq_u32_e32 s8, v15
  0bf0: s_load_dwordx4 s[8:11], s[6:7], s8
  0bf8: s_waitcnt lgkmcnt(0)
  0bfc: s_nop 0
  0c00: s_nop 0
  0c04: s_nop 0
  0c08: buffer_load_dword v24, v23, s[8:11], 0 offen
  0c10: s_andn2_wrexec_b64 s[18:19], s[18:19]
  0c14: s_cbranch_execnz -12                                 ; -> L_0be8
  0c18: s_mov_b64 exec, s[16:17]
  0c1c: s_waitcnt vmcnt(0)
  0c20: v_and_b32_e32 v23, 0x3ff, v24
  0c28: v_bfe_u32 v25, v24, 10, 10
  0c30: v_bfe_u32 v24, v24, 20, 10
  0c38: v_cvt_f32_u32_e32 v23, v23
  0c3c: v_cvt_f32_u32_e32 v25, v25
  0c40: v_cvt_f32_u32_e32 v24, v24
  0c44: v_fma_f32 v23, 0x3b002008, v23, -1.0                 ; 0x3b002008=0.001955034f
  0c50: v_fma_f32 v25, 0x3b002008, v25, -1.0                 ; 0x3b002008=0.001955034f
  0c5c: v_fma_f32 v24, 0x3b002008, v24, -1.0                 ; 0x3b002008=0.001955034f
L_0c68:
  0c68: s_mov_b64 exec, s[12:13]
  0c6c: v_mov_b32_e32 v34, 0
  0c70: v_mov_b32_e32 v33, v34
  0c74: v_mov_b32_e32 v32, v34
  0c78: v_mov_b32_e32 v31, v34
  0c7c: v_mov_b32_e32 v37, v34
  0c80: v_mov_b32_e32 v36, v34
  0c84: v_mov_b32_e32 v35, v34
  0c88: s_and_saveexec_b64 s[12:13], vcc
  0c8c: s_cbranch_execz 31                                   ; -> L_0d0c
  0c90: s_mov_b64 s[14:15], exec
  0c94: s_mov_b64 s[16:17], exec
L_0c98:
  0c98: v_readfirstlane_b32 s8, v15
  0c9c: v_cmpx_eq_u32_e32 s8, v15
  0ca0: s_load_dwordx4 s[8:11], s[6:7], s8
  0ca8: s_waitcnt lgkmcnt(0)
  0cac: s_nop 0
  0cb0: s_nop 0
  0cb4: s_nop 0
  0cb8: buffer_load_dwordx4 v[31:34], off, s[8:11], 0 offset:96
  0cc0: s_andn2_wrexec_b64 s[16:17], s[16:17]
  0cc4: s_cbranch_execnz -12                                 ; -> L_0c98
  0cc8: s_mov_b64 exec, s[14:15]
  0ccc: s_mov_b64 s[14:15], exec
  0cd0: s_mov_b64 s[16:17], exec
  0cd4: s_nop 0
L_0cd8:
  0cd8: v_readfirstlane_b32 s8, v15
  0cdc: v_cmpx_eq_u32_e32 s8, v15
  0ce0: s_load_dwordx4 s[8:11], s[6:7], s8
  0ce8: s_waitcnt lgkmcnt(0)
  0cec: s_nop 0
  0cf0: s_nop 0
  0cf4: s_nop 0
  0cf8: buffer_load_dwordx3 v[35:37], off, s[8:11], 0 offset:112
  0d00: s_andn2_wrexec_b64 s[16:17], s[16:17]
  0d04: s_cbranch_execnz -12                                 ; -> L_0cd8
  0d08: s_mov_b64 exec, s[14:15]
L_0d0c:
  0d0c: s_mov_b64 exec, s[12:13]
  0d10: s_and_saveexec_b64 s[12:13], s[0:1]
  0d14: s_cbranch_execz 26                                   ; -> L_0d80
  0d18: v_lshrrev_b32_e32 v28, 3, v21
  0d1c: v_lshrrev_b32_e32 v29, 7, v21
  0d20: s_mov_b64 s[14:15], exec
  0d24: s_mov_b64 s[16:17], exec
  0d28: v_and_b32_e32 v28, 60, v28
  0d2c: v_and_b32_e32 v29, 0x1fffffc, v29
  0d34: v_mul_lo_u32 v28, v28, v27
  0d3c: s_waitcnt vmcnt(1)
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
  0da0: v_lshrrev_b32_e32 v28, 3, v21
  0da4: v_lshrrev_b32_e32 v29, 7, v21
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
  0e04: v_lshrrev_b32_e32 v38, 8, v29
  0e08: v_cvt_f32_u32_sdwa v30, v30 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0e10: s_mov_b64 s[10:11], exec
  0e14: v_perm_b32 v28, v28, v29, 0xc060500
  0e20: v_cvt_f32_u32_e32 v29, v38
  0e24: v_fmac_f32_e32 v33, v30, v37
  0e28: v_cvt_f32_u32_e32 v28, v28
  0e2c: v_fmac_f32_e32 v31, v29, v35
  0e30: v_fmac_f32_e32 v32, v28, v36
  0e34: v_cmpx_ne_u32_e32 0, v34
  0e38: v_cmp_eq_u32_e64 s[8:9], 1, v34
  0e40: v_cndmask_b32_e64 v28, v31, v32, s[8:9]
  0e48: v_cndmask_b32_e64 v32, v32, v33, s[8:9]
  0e50: v_cndmask_b32_e64 v31, v33, v31, s[8:9]
  0e58: v_mov_b32_e32 v33, v28
  0e5c: s_mov_b64 exec, s[10:11]
  0e60: v_mov_b32_e32 v30, v31
  0e64: v_mov_b32_e32 v29, v32
  0e68: v_mov_b32_e32 v28, v33
L_0e6c:
  0e6c: s_mov_b64 exec, s[12:13]
  0e70: s_and_saveexec_b64 s[12:13], s[2:3]
  0e74: s_cbranch_execz 99                                   ; -> L_1004
  0e78: s_waitcnt vmcnt(1)
  0e7c: v_lshrrev_b32_e32 v31, 3, v22
  0e80: v_lshrrev_b32_e32 v32, 7, v22
  0e84: s_mov_b64 s[14:15], exec
  0e88: s_mov_b64 s[16:17], exec
  0e8c: v_and_b32_e32 v31, 60, v31
  0e90: v_mul_lo_u32 v27, v31, v27
  0e98: v_and_b32_e32 v31, 0x1fffffc, v32
  0ea0: v_add_nc_u32_e32 v31, v27, v31
  0ea4: s_nop 0
L_0ea8:
  0ea8: v_readfirstlane_b32 s8, v15
  0eac: v_cmpx_eq_u32_e32 s8, v15
  0eb0: s_load_dwordx4 s[8:11], s[6:7], s8
  0eb8: s_waitcnt lgkmcnt(0)
  0ebc: s_nop 0
  0ec0: s_nop 0
  0ec4: s_nop 0
  0ec8: buffer_load_dword v27, v31, s[8:11], 0 offen
  0ed0: s_andn2_wrexec_b64 s[16:17], s[16:17]
  0ed4: s_cbranch_execnz -12                                 ; -> L_0ea8
  0ed8: s_mov_b64 exec, s[14:15]
  0edc: v_nop
  0ee0: s_mov_b64 s[10:11], exec
  0ee4: s_waitcnt vmcnt(0)
  0ee8: v_cmpx_gt_i32_e32 0, v27
  0eec: s_cbranch_execz 35                                   ; -> L_0f7c
  0ef0: v_and_b32_e32 v31, 0x3ff, v27
  0ef8: v_bfe_u32 v27, v27, 10, 10
  0f00: v_cvt_f32_u32_e32 v31, v31
  0f04: v_cvt_f32_u32_e32 v27, v27
  0f08: v_fma_f32 v31, 0x3b002008, v31, -1.0                 ; 0x3b002008=0.001955034f
  0f14: v_fma_f32 v27, 0x3b002008, v27, -1.0                 ; 0x3b002008=0.001955034f
  0f20: v_sub_f32_e64 v32, 1.0, |v31|
  0f28: v_cmp_le_f32_e64 s[8:9], 0, v27
  0f30: v_sub_f32_e64 v33, v32, |v27|
  0f38: v_max_f32_e64 v32, -v33, -v33 clamp
  0f40: v_cndmask_b32_e64 v34, v32, -v32, s[8:9]
  0f48: v_cmp_le_f32_e64 s[8:9], 0, v31
  0f50: v_add_f32_e32 v27, v34, v27
  0f54: v_cndmask_b32_e64 v32, v32, -v32, s[8:9]
  0f5c: v_add_f32_e32 v31, v32, v31
  0f60: v_mul_legacy_f32_e32 v32, v27, v27
  0f64: v_fmac_f32_e32 v32, v31, v31
  0f68: v_fmac_f32_e32 v32, v33, v33
  0f6c: v_rsq_f32_e32 v34, v32
  0f70: v_mul_legacy_f32_e32 v32, v31, v34
  0f74: v_mul_legacy_f32_e32 v31, v27, v34
  0f78: v_mul_legacy_f32_e32 v33, v34, v33
L_0f7c:
  0f7c: s_andn2_b64 exec, s[10:11], exec
  0f80: s_cbranch_execz 31                                   ; -> L_1000
  0f84: v_cvt_f32_ubyte0_e32 v31, v27
  0f88: v_cvt_f32_ubyte1_e32 v27, v27
  0f8c: v_fma_f32 v31, 0x3c008081, v31, -1.0                 ; 0x3c008081=0.007843138f
  0f98: v_fma_f32 v27, 0x3c008081, v27, -1.0                 ; 0x3c008081=0.007843138f
  0fa4: v_sub_f32_e64 v32, 1.0, |v31|
  0fac: v_cmp_le_f32_e64 s[8:9], 0, v27
  0fb4: v_sub_f32_e64 v33, v32, |v27|
  0fbc: v_max_f32_e64 v32, -v33, -v33 clamp
  0fc4: v_cndmask_b32_e64 v34, v32, -v32, s[8:9]
  0fcc: v_cmp_le_f32_e64 s[8:9], 0, v31
  0fd4: v_add_f32_e32 v27, v34, v27
  0fd8: v_cndmask_b32_e64 v32, v32, -v32, s[8:9]
  0fe0: v_add_f32_e32 v31, v32, v31
  0fe4: v_mul_legacy_f32_e32 v32, v27, v27
  0fe8: v_fmac_f32_e32 v32, v31, v31
  0fec: v_fmac_f32_e32 v32, v33, v33
  0ff0: v_rsq_f32_e32 v34, v32
  0ff4: v_mul_legacy_f32_e32 v32, v31, v34
  0ff8: v_mul_legacy_f32_e32 v31, v27, v34
  0ffc: v_mul_legacy_f32_e32 v33, v34, v33
L_1000:
  1000: s_mov_b64 exec, s[10:11]
L_1004:
  1004: s_andn2_b64 exec, s[12:13], exec
  1008: s_cbranch_execz 49                                   ; -> L_10d0
  100c: s_waitcnt vmcnt(1)
  1010: v_mov_b32_e32 v33, 0
  1014: s_mov_b64 s[14:15], exec
  1018: v_mov_b32_e32 v31, v33
  101c: v_mov_b32_e32 v32, v33
  1020: v_cmpx_eq_u32_e32 7, v26
  1024: s_cbranch_execz 42                                   ; -> L_10d0
  1028: v_lshrrev_b32_e32 v31, 3, v22
  102c: v_lshrrev_b32_e32 v32, 7, v22
  1030: s_mov_b64 s[16:17], exec
  1034: s_mov_b64 s[18:19], exec
  1038: v_and_b32_e32 v31, 60, v31
  103c: v_mul_lo_u32 v27, v31, v27
  1044: v_and_b32_e32 v31, 0x1fffffc, v32
  104c: v_add_nc_u32_e32 v27, v27, v31
L_1050:
  1050: v_readfirstlane_b32 s8, v15
  1054: v_cmpx_eq_u32_e32 s8, v15
  1058: s_load_dwordx4 s[8:11], s[6:7], s8
  1060: s_waitcnt lgkmcnt(0)
  1064: s_nop 0
  1068: s_nop 0
  106c: s_nop 0
  1070: buffer_load_dword v31, v27, s[8:11], 0 offen
  1078: s_andn2_wrexec_b64 s[18:19], s[18:19]
  107c: s_cbranch_execnz -12                                 ; -> L_1050
  1080: s_mov_b64 exec, s[16:17]
  1084: s_waitcnt vmcnt(0)
  1088: v_and_b32_e32 v27, 0x3ff, v31
  1090: v_bfe_u32 v32, v31, 10, 10
  1098: v_bfe_u32 v31, v31, 20, 10
  10a0: v_cvt_f32_u32_e32 v27, v27
  10a4: v_cvt_f32_u32_e32 v33, v32
  10a8: v_cvt_f32_u32_e32 v34, v31
  10ac: v_fma_f32 v32, 0x3b002008, v27, -1.0                 ; 0x3b002008=0.001955034f
  10b8: v_fma_f32 v31, 0x3b002008, v33, -1.0                 ; 0x3b002008=0.001955034f
  10c4: v_fma_f32 v33, 0x3b002008, v34, -1.0                 ; 0x3b002008=0.001955034f
L_10d0:
  10d0: s_mov_b64 exec, s[12:13]
  10d4: v_mov_b32_e32 v40, 0
  10d8: v_mov_b32_e32 v39, v40
  10dc: v_mov_b32_e32 v38, v40
  10e0: s_waitcnt vmcnt(0)
  10e4: v_mov_b32_e32 v37, v40
  10e8: v_mov_b32_e32 v43, v40
  10ec: v_mov_b32_e32 v42, v40
  10f0: v_mov_b32_e32 v41, v40
  10f4: s_and_saveexec_b64 s[12:13], vcc
  10f8: s_cbranch_execz 32                                   ; -> L_117c
  10fc: s_mov_b64 s[14:15], exec
  1100: s_mov_b64 s[16:17], exec
  1104: s_nop 0
L_1108:
  1108: v_readfirstlane_b32 s8, v15
  110c: v_cmpx_eq_u32_e32 s8, v15
  1110: s_load_dwordx4 s[8:11], s[6:7], s8
  1118: s_waitcnt lgkmcnt(0)
  111c: s_nop 0
  1120: s_nop 0
  1124: s_nop 0
  1128: buffer_load_dwordx4 v[37:40], off, s[8:11], 0 offset:96
  1130: s_andn2_wrexec_b64 s[16:17], s[16:17]
  1134: s_cbranch_execnz -12                                 ; -> L_1108
  1138: s_mov_b64 exec, s[14:15]
  113c: s_mov_b64 s[14:15], exec
  1140: s_mov_b64 s[16:17], exec
  1144: s_nop 0
L_1148:
  1148: v_readfirstlane_b32 s8, v15
  114c: v_cmpx_eq_u32_e32 s8, v15
  1150: s_load_dwordx4 s[8:11], s[6:7], s8
  1158: s_waitcnt lgkmcnt(0)
  115c: s_nop 0
  1160: s_nop 0
  1164: s_nop 0
  1168: buffer_load_dwordx3 v[41:43], off, s[8:11], 0 offset:112
  1170: s_andn2_wrexec_b64 s[16:17], s[16:17]
  1174: s_cbranch_execnz -12                                 ; -> L_1148
  1178: s_mov_b64 exec, s[14:15]
L_117c:
  117c: s_mov_b64 exec, s[12:13]
  1180: s_waitcnt vmcnt(1)
  1184: v_mov_b32_e32 v27, v38
  1188: v_mov_b32_e32 v38, v39
  118c: s_and_saveexec_b64 s[0:1], s[0:1]
  1190: s_cbranch_execz 25                                   ; -> L_11f8
  1194: v_lshrrev_b32_e32 v27, 3, v21
  1198: v_lshrrev_b32_e32 v21, 7, v21
  119c: s_mov_b64 s[12:13], exec
  11a0: s_mov_b64 s[14:15], exec
  11a4: v_and_b32_e32 v27, 60, v27
  11a8: v_and_b32_e32 v21, 0x1fffffc, v21
  11b0: v_mul_lo_u32 v27, v27, v17
  11b8: v_add_nc_u32_e32 v21, v27, v21
  11bc: s_nop 0
L_11c0:
  11c0: v_readfirstlane_b32 s8, v15
  11c4: v_cmpx_eq_u32_e32 s8, v15
  11c8: s_load_dwordx4 s[8:11], s[6:7], s8
  11d0: s_waitcnt lgkmcnt(0)
  11d4: s_nop 0
  11d8: s_nop 0
  11dc: s_nop 0
  11e0: buffer_load_dwordx3 v[34:36], v21, s[8:11], 0 offen
  11e8: s_andn2_wrexec_b64 s[14:15], s[14:15]
  11ec: s_cbranch_execnz -12                                 ; -> L_11c0
  11f0: s_mov_b64 exec, s[12:13]
  11f4: s_waitcnt vmcnt(1)
L_11f8:
  11f8: s_andn2_b64 exec, s[0:1], exec
  11fc: s_cbranch_execz 53                                   ; -> L_12d4
  1200: s_waitcnt vmcnt(0)
  1204: v_mov_b32_e32 v36, 0
  1208: v_mov_b32_e32 v35, v36
  120c: v_mov_b32_e32 v34, v36
  1210: s_and_saveexec_b64 s[12:13], vcc
  1214: s_cbranch_execz 47                                   ; -> L_12d4
  1218: v_lshrrev_b32_e32 v34, 3, v21
  121c: v_lshrrev_b32_e32 v21, 7, v21
  1220: s_mov_b64 s[14:15], exec
  1224: s_mov_b64 s[16:17], exec
  1228: v_and_b32_e32 v34, 60, v34
  122c: v_and_b32_e32 v21, 0x1fffffc, v21
  1234: v_mul_lo_u32 v34, v34, v17
  123c: v_add_nc_u32_e32 v21, v34, v21
L_1240:
  1240: v_readfirstlane_b32 s8, v15
  1244: v_cmpx_eq_u32_e32 s8, v15
  1248: s_load_dwordx4 s[8:11], s[6:7], s8
  1250: s_waitcnt lgkmcnt(0)
  1254: s_nop 0
  1258: s_nop 0
  125c: s_nop 0
  1260: buffer_load_dwordx2 v[34:35], v21, s[8:11], 0 offen
  1268: s_andn2_wrexec_b64 s[16:17], s[16:17]
  126c: s_cbranch_execnz -12                                 ; -> L_1240
  1270: s_mov_b64 exec, s[14:15]
  1274: s_waitcnt vmcnt(0)
  1278: v_lshlrev_b32_e32 v21, 8, v35
  127c: v_lshrrev_b32_e32 v36, 8, v34
  1280: v_cvt_f32_u32_sdwa v35, v35 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1288: s_mov_b64 s[8:9], exec
  128c: v_perm_b32 v21, v21, v34, 0xc060500
  1298: v_cvt_f32_u32_e32 v34, v36
  129c: v_fmac_f32_e32 v38, v35, v43
  12a0: v_cvt_f32_u32_e32 v21, v21
  12a4: v_fmac_f32_e32 v37, v34, v41
  12a8: v_fmac_f32_e32 v27, v21, v42
  12ac: v_cmpx_ne_u32_e32 0, v40
  12b0: v_cmp_eq_u32_e32 vcc, 1, v40
  12b4: v_cndmask_b32_e32 v21, v37, v27, vcc
  12b8: v_cndmask_b32_e32 v27, v27, v38, vcc
  12bc: v_cndmask_b32_e32 v37, v38, v37, vcc
  12c0: v_mov_b32_e32 v38, v21
  12c4: s_mov_b64 exec, s[8:9]
  12c8: v_mov_b32_e32 v36, v37
  12cc: v_mov_b32_e32 v35, v27
  12d0: v_mov_b32_e32 v34, v38
L_12d4:
  12d4: s_mov_b64 exec, s[0:1]
  12d8: v_nop
  12dc: s_and_saveexec_b64 s[8:9], s[2:3]
  12e0: s_cbranch_execz 94                                   ; -> L_145c
  12e4: v_lshrrev_b32_e32 v21, 3, v22
  12e8: v_lshrrev_b32_e32 v22, 7, v22
  12ec: s_mov_b64 s[10:11], exec
  12f0: s_mov_b64 s[12:13], exec
  12f4: v_and_b32_e32 v21, 60, v21
  12f8: v_and_b32_e32 v22, 0x1fffffc, v22
  1300: v_mul_lo_u32 v17, v21, v17
  1308: v_add_nc_u32_e32 v21, v17, v22
  130c: s_nop 0
L_1310:
  1310: v_readfirstlane_b32 s0, v15
  1314: v_cmpx_eq_u32_e32 s0, v15
  1318: s_load_dwordx4 s[0:3], s[6:7], s0
  1320: s_waitcnt lgkmcnt(0)
  1324: s_nop 0
  1328: s_nop 0
  132c: s_nop 0
  1330: buffer_load_dword v17, v21, s[0:3], 0 offen
  1338: s_andn2_wrexec_b64 s[12:13], s[12:13]
  133c: s_cbranch_execnz -12                                 ; -> L_1310
  1340: s_mov_b64 exec, s[10:11]
  1344: v_nop
  1348: s_mov_b64 s[0:1], exec
  134c: s_waitcnt vmcnt(0)
  1350: v_cmpx_gt_i32_e32 0, v17
  1354: s_cbranch_execz 33                                   ; -> L_13dc
  1358: v_and_b32_e32 v21, 0x3ff, v17
  1360: v_bfe_u32 v17, v17, 10, 10
  1368: v_cvt_f32_u32_e32 v21, v21
  136c: v_cvt_f32_u32_e32 v17, v17
  1370: v_fma_f32 v21, 0x3b002008, v21, -1.0                 ; 0x3b002008=0.001955034f
  137c: v_fma_f32 v17, 0x3b002008, v17, -1.0                 ; 0x3b002008=0.001955034f
  1388: v_sub_f32_e64 v22, 1.0, |v21|
  1390: v_cmp_le_f32_e32 vcc, 0, v17
  1394: v_sub_f32_e64 v22, v22, |v17|
  139c: v_max_f32_e64 v26, -v22, -v22 clamp
  13a4: v_cndmask_b32_e64 v27, v26, -v26, vcc
  13ac: v_cmp_le_f32_e32 vcc, 0, v21
  13b0: v_add_f32_e32 v17, v27, v17
  13b4: v_cndmask_b32_e64 v26, v26, -v26, vcc
  13bc: v_add_f32_e32 v21, v26, v21
  13c0: v_mul_legacy_f32_e32 v26, v17, v17
  13c4: v_fmac_f32_e32 v26, v21, v21
  13c8: v_fmac_f32_e32 v26, v22, v22
  13cc: v_rsq_f32_e32 v26, v26
  13d0: v_mul_legacy_f32_e32 v27, v21, v26
  13d4: v_mul_legacy_f32_e32 v37, v17, v26
  13d8: v_mul_legacy_f32_e32 v38, v26, v22
L_13dc:
  13dc: s_andn2_b64 exec, s[0:1], exec
  13e0: s_cbranch_execz 29                                   ; -> L_1458
  13e4: v_cvt_f32_ubyte0_e32 v21, v17
  13e8: v_cvt_f32_ubyte1_e32 v17, v17
  13ec: v_fma_f32 v21, 0x3c008081, v21, -1.0                 ; 0x3c008081=0.007843138f
  13f8: v_fma_f32 v17, 0x3c008081, v17, -1.0                 ; 0x3c008081=0.007843138f
  1404: v_sub_f32_e64 v22, 1.0, |v21|
  140c: v_cmp_le_f32_e32 vcc, 0, v17
  1410: v_sub_f32_e64 v22, v22, |v17|
  1418: v_max_f32_e64 v26, -v22, -v22 clamp
  1420: v_cndmask_b32_e64 v27, v26, -v26, vcc
  1428: v_cmp_le_f32_e32 vcc, 0, v21
  142c: v_add_f32_e32 v17, v27, v17
  1430: v_cndmask_b32_e64 v26, v26, -v26, vcc
  1438: v_add_f32_e32 v21, v26, v21
  143c: v_mul_legacy_f32_e32 v26, v17, v17
  1440: v_fmac_f32_e32 v26, v21, v21
  1444: v_fmac_f32_e32 v26, v22, v22
  1448: v_rsq_f32_e32 v26, v26
  144c: v_mul_legacy_f32_e32 v27, v21, v26
  1450: v_mul_legacy_f32_e32 v37, v17, v26
  1454: v_mul_legacy_f32_e32 v38, v26, v22
L_1458:
  1458: s_mov_b64 exec, s[0:1]
L_145c:
  145c: s_andn2_b64 exec, s[8:9], exec
  1460: s_cbranch_execz 49                                   ; -> L_1528
  1464: v_mov_b32_e32 v38, 0
  1468: s_mov_b64 s[10:11], exec
  146c: v_mov_b32_e32 v37, v38
  1470: v_mov_b32_e32 v27, v38
  1474: v_cmpx_eq_u32_e32 7, v26
  1478: s_cbranch_execz 43                                   ; -> L_1528
  147c: v_lshrrev_b32_e32 v21, 3, v22
  1480: v_lshrrev_b32_e32 v22, 7, v22
  1484: s_mov_b64 s[12:13], exec
  1488: s_mov_b64 s[14:15], exec
  148c: v_and_b32_e32 v21, 60, v21
  1490: v_and_b32_e32 v22, 0x1fffffc, v22
  1498: v_mul_lo_u32 v17, v21, v17
  14a0: v_add_nc_u32_e32 v17, v17, v22
  14a4: s_nop 0
L_14a8:
  14a8: v_readfirstlane_b32 s0, v15
  14ac: v_cmpx_eq_u32_e32 s0, v15
  14b0: s_load_dwordx4 s[0:3], s[6:7], s0
  14b8: s_waitcnt lgkmcnt(0)
  14bc: s_nop 0
  14c0: s_nop 0
  14c4: s_nop 0
  14c8: buffer_load_dword v21, v17, s[0:3], 0 offen
  14d0: s_andn2_wrexec_b64 s[14:15], s[14:15]
  14d4: s_cbranch_execnz -12                                 ; -> L_14a8
  14d8: s_mov_b64 exec, s[12:13]
  14dc: s_waitcnt vmcnt(0)
  14e0: v_and_b32_e32 v17, 0x3ff, v21
  14e8: v_bfe_u32 v22, v21, 10, 10
  14f0: v_bfe_u32 v21, v21, 20, 10
  14f8: v_cvt_f32_u32_e32 v17, v17
  14fc: v_cvt_f32_u32_e32 v22, v22
  1500: v_cvt_f32_u32_e32 v21, v21
  1504: v_fma_f32 v27, 0x3b002008, v17, -1.0                 ; 0x3b002008=0.001955034f
  1510: v_fma_f32 v37, 0x3b002008, v22, -1.0                 ; 0x3b002008=0.001955034f
  151c: v_fma_f32 v38, 0x3b002008, v21, -1.0                 ; 0x3b002008=0.001955034f
L_1528:
  1528: s_mov_b64 exec, s[8:9]
  152c: v_mul_legacy_f32_e32 v17, v18, v14
  1530: v_mul_legacy_f32_e32 v18, v19, v14
  1534: v_mul_legacy_f32_e32 v19, v20, v14
  1538: v_mul_legacy_f32_e32 v21, v23, v14
  153c: v_mul_legacy_f32_e32 v25, v25, v14
  1540: v_mul_legacy_f32_e32 v22, v24, v14
  1544: v_fmac_f32_e32 v17, v28, v12
  1548: v_fmac_f32_e32 v18, v29, v12
  154c: v_fmac_f32_e32 v19, v30, v12
  1550: v_fmac_f32_e32 v21, v32, v12
  1554: v_fmac_f32_e32 v25, v31, v12
  1558: v_fmac_f32_e32 v22, v33, v12
  155c: s_waitcnt vmcnt(0)
  1560: v_fmac_f32_e32 v17, v34, v13
  1564: v_fmac_f32_e32 v18, v35, v13
  1568: v_fmac_f32_e32 v19, v36, v13
  156c: v_fmac_f32_e32 v21, v27, v13
  1570: v_fmac_f32_e32 v25, v37, v13
  1574: v_fmac_f32_e32 v22, v38, v13
  1578: s_mov_b64 s[8:9], exec
  157c: s_mov_b64 s[10:11], exec
L_1580:
  1580: v_readfirstlane_b32 s0, v15
  1584: v_cmpx_eq_u32_e32 s0, v15
  1588: s_load_dwordx4 s[0:3], s[6:7], s0
  1590: s_waitcnt lgkmcnt(0)
  1594: s_nop 0
  1598: s_nop 0
  159c: s_nop 0
  15a0: buffer_load_dword v20, off, s[0:3], 0 offset:4
  15a8: s_andn2_wrexec_b64 s[10:11], s[10:11]
  15ac: s_cbranch_execnz -12                                 ; -> L_1580
  15b0: s_mov_b64 exec, s[8:9]
  15b4: s_waitcnt vmcnt(0)
  15b8: v_and_b32_e32 v24, 31, v20
  15bc: v_cmp_eq_u32_e32 vcc, 6, v24
  15c0: s_and_saveexec_b64 s[8:9], vcc
  15c4: s_cbranch_execz 27                                   ; -> L_1634
  15c8: v_lshrrev_b32_e32 v23, 3, v20
  15cc: v_lshrrev_b32_e32 v26, 7, v20
  15d0: s_mov_b64 s[10:11], exec
  15d4: s_mov_b64 s[12:13], exec
  15d8: v_and_b32_e32 v23, 60, v23
  15dc: v_and_b32_e32 v26, 0x1fffffc, v26
  15e4: v_mul_lo_u32 v23, v23, v16
  15ec: v_add_nc_u32_e32 v23, v23, v26
L_15f0:
  15f0: v_readfirstlane_b32 s0, v15
  15f4: v_cmpx_eq_u32_e32 s0, v15
  15f8: s_load_dwordx4 s[0:3], s[6:7], s0
  1600: s_waitcnt lgkmcnt(0)
  1604: s_nop 0
  1608: s_nop 0
  160c: s_nop 0
  1610: buffer_load_dword v26, v23, s[0:3], 0 offen
  1618: s_andn2_wrexec_b64 s[12:13], s[12:13]
  161c: s_cbranch_execnz -12                                 ; -> L_15f0
  1620: s_mov_b64 exec, s[10:11]
  1624: s_waitcnt vmcnt(0)
  1628: v_cvt_f32_ubyte3_e32 v23, v26
  162c: v_mul_legacy_f32_e32 v23, 0x3b808081, v23            ; 0x3b808081=0.003921569f
L_1634:
  1634: s_andn2_b64 exec, s[8:9], exec
  1638: s_cbranch_execz 28                                   ; -> L_16ac
  163c: v_mov_b32_e32 v23, 0
  1640: s_mov_b64 s[10:11], exec
  1644: v_cmpx_eq_u32_e32 4, v24
  1648: s_cbranch_execz 24                                   ; -> L_16ac
  164c: v_lshrrev_b32_e32 v23, 3, v20
  1650: v_lshrrev_b32_e32 v26, 7, v20
  1654: s_mov_b64 s[12:13], exec
  1658: s_mov_b64 s[14:15], exec
  165c: v_and_b32_e32 v23, 60, v23
  1660: v_and_b32_e32 v26, 0x1fffffc, v26
  1668: v_mul_lo_u32 v23, v23, v16
  1670: v_add_nc_u32_e32 v26, v23, v26
  1674: s_nop 0
L_1678:
  1678: v_readfirstlane_b32 s0, v15
  167c: v_cmpx_eq_u32_e32 s0, v15
  1680: s_load_dwordx4 s[0:3], s[6:7], s0
  1688: s_waitcnt lgkmcnt(0)
  168c: s_nop 0
  1690: s_nop 0
  1694: s_nop 0
  1698: buffer_load_dword v23, v26, s[0:3], 0 offen offset:12
  16a0: s_andn2_wrexec_b64 s[14:15], s[14:15]
  16a4: s_cbranch_execnz -12                                 ; -> L_1678
  16a8: s_mov_b64 exec, s[12:13]
L_16ac:
  16ac: s_mov_b64 exec, s[8:9]
  16b0: s_and_saveexec_b64 s[8:9], vcc
  16b4: s_cbranch_execz 27                                   ; -> L_1724
  16b8: v_lshrrev_b32_e32 v26, 3, v20
  16bc: v_lshrrev_b32_e32 v27, 7, v20
  16c0: s_mov_b64 s[10:11], exec
  16c4: s_mov_b64 s[12:13], exec
  16c8: v_and_b32_e32 v26, 60, v26
  16cc: v_and_b32_e32 v27, 0x1fffffc, v27
  16d4: v_mul_lo_u32 v26, v26, v16
  16dc: v_add_nc_u32_e32 v26, v26, v27
L_16e0:
  16e0: v_readfirstlane_b32 s0, v15
  16e4: v_cmpx_eq_u32_e32 s0, v15
  16e8: s_load_dwordx4 s[0:3], s[6:7], s0
  16f0: s_waitcnt lgkmcnt(0)
  16f4: s_nop 0
  16f8: s_nop 0
  16fc: s_nop 0
  1700: buffer_load_dword v27, v26, s[0:3], 0 offen
  1708: s_andn2_wrexec_b64 s[12:13], s[12:13]
  170c: s_cbranch_execnz -12                                 ; -> L_16e0
  1710: s_mov_b64 exec, s[10:11]
  1714: s_waitcnt vmcnt(0)
  1718: v_cvt_f32_ubyte3_e32 v26, v27
  171c: v_mul_legacy_f32_e32 v26, 0x3b808081, v26            ; 0x3b808081=0.003921569f
L_1724:
  1724: s_andn2_b64 exec, s[8:9], exec
  1728: s_cbranch_execz 28                                   ; -> L_179c
  172c: v_mov_b32_e32 v26, 0
  1730: s_mov_b64 s[10:11], exec
  1734: v_cmpx_eq_u32_e32 4, v24
  1738: s_cbranch_execz 24                                   ; -> L_179c
  173c: v_lshrrev_b32_e32 v26, 3, v20
  1740: v_lshrrev_b32_e32 v27, 7, v20
  1744: s_mov_b64 s[12:13], exec
  1748: s_mov_b64 s[14:15], exec
  174c: v_and_b32_e32 v26, 60, v26
  1750: v_and_b32_e32 v27, 0x1fffffc, v27
  1758: v_mul_lo_u32 v26, v26, v16
  1760: v_add_nc_u32_e32 v27, v26, v27
  1764: s_nop 0
L_1768:
  1768: v_readfirstlane_b32 s0, v15
  176c: v_cmpx_eq_u32_e32 s0, v15
  1770: s_load_dwordx4 s[0:3], s[6:7], s0
  1778: s_waitcnt lgkmcnt(0)
  177c: s_nop 0
  1780: s_nop 0
  1784: s_nop 0
  1788: buffer_load_dword v26, v27, s[0:3], 0 offen offset:12
  1790: s_andn2_wrexec_b64 s[14:15], s[14:15]
  1794: s_cbranch_execnz -12                                 ; -> L_1768
  1798: s_mov_b64 exec, s[12:13]
L_179c:
  179c: s_mov_b64 exec, s[8:9]
  17a0: s_and_saveexec_b64 s[8:9], vcc
  17a4: s_cbranch_execz 27                                   ; -> L_1814
  17a8: v_lshrrev_b32_e32 v24, 3, v20
  17ac: v_lshrrev_b32_e32 v20, 7, v20
  17b0: s_mov_b64 s[10:11], exec
  17b4: s_mov_b64 s[12:13], exec
  17b8: v_and_b32_e32 v24, 60, v24
  17bc: v_and_b32_e32 v20, 0x1fffffc, v20
  17c4: v_mul_lo_u32 v16, v24, v16
  17cc: v_add_nc_u32_e32 v16, v16, v20
L_17d0:
  17d0: v_readfirstlane_b32 s0, v15
  17d4: v_cmpx_eq_u32_e32 s0, v15
  17d8: s_load_dwordx4 s[0:3], s[6:7], s0
  17e0: s_waitcnt lgkmcnt(0)
  17e4: s_nop 0
  17e8: s_nop 0
  17ec: s_nop 0
  17f0: buffer_load_dword v20, v16, s[0:3], 0 offen
  17f8: s_andn2_wrexec_b64 s[12:13], s[12:13]
  17fc: s_cbranch_execnz -12                                 ; -> L_17d0
  1800: s_mov_b64 exec, s[10:11]
  1804: s_waitcnt vmcnt(0)
  1808: v_cvt_f32_ubyte3_e32 v15, v20
  180c: v_mul_legacy_f32_e32 v27, 0x3b808081, v15            ; 0x3b808081=0.003921569f
L_1814:
  1814: s_andn2_b64 exec, s[8:9], exec
  1818: s_cbranch_execz 28                                   ; -> L_188c
  181c: v_mov_b32_e32 v27, 0
  1820: s_mov_b64 s[10:11], exec
  1824: v_cmpx_eq_u32_e32 4, v24
  1828: s_cbranch_execz 24                                   ; -> L_188c
  182c: v_lshrrev_b32_e32 v24, 3, v20
  1830: v_lshrrev_b32_e32 v20, 7, v20
  1834: s_mov_b64 s[12:13], exec
  1838: s_mov_b64 s[14:15], exec
  183c: v_and_b32_e32 v24, 60, v24
  1840: v_and_b32_e32 v20, 0x1fffffc, v20
  1848: v_mul_lo_u32 v16, v24, v16
  1850: v_add_nc_u32_e32 v16, v16, v20
  1854: s_nop 0
L_1858:
  1858: v_readfirstlane_b32 s0, v15
  185c: v_cmpx_eq_u32_e32 s0, v15
  1860: s_load_dwordx4 s[0:3], s[6:7], s0
  1868: s_waitcnt lgkmcnt(0)
  186c: s_nop 0
  1870: s_nop 0
  1874: s_nop 0
  1878: buffer_load_dword v27, v16, s[0:3], 0 offen offset:12
  1880: s_andn2_wrexec_b64 s[14:15], s[14:15]
  1884: s_cbranch_execnz -12                                 ; -> L_1858
  1888: s_mov_b64 exec, s[12:13]
L_188c:
  188c: s_mov_b64 exec, s[8:9]
  1890: s_waitcnt vmcnt(0)
  1894: v_mul_legacy_f32_e32 v20, v23, v14
  1898: v_fmac_f32_e32 v20, v26, v12
  189c: v_fmac_f32_e32 v20, v27, v13
  18a0: v_cmpx_lt_f32_e32 0, v20
  18a4: s_cbranch_execz 0x6a2                                ; -> L_3330
  18a8: s_load_dwordx8 s[8:15], s[48:49], 0x160
  18b0: s_mov_b64 s[0:1], exec
  18b4: s_waitcnt lgkmcnt(0)
  18b8: image_load v[12:15], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  18c0: s_waitcnt vmcnt(0)
  18c4: v_mul_legacy_f32_e32 v16, 0x437f0000, v15            ; 0x437f0000=255f
  18cc: v_cvt_u32_f32_e32 v16, v16
  18d0: v_and_b32_e32 v23, 31, v16
  18d4: v_cmpx_lt_f32_e32 0x3d25aee6, v12                    ; 0x3d25aee6=0.04045f
  18dc: v_add_f32_e32 v12, 0x3d6147ae, v12                   ; 0x3d6147ae=0.055f
  18e4: v_mul_legacy_f32_e32 v12, 0x3f72a76f, v12            ; 0x3f72a76f=0.9478673f
  18ec: v_log_f32_e32 v12, v12
  18f0: v_mul_legacy_f32_e32 v12, 0x4019999a, v12            ; 0x4019999a=2.4f
  18f8: v_exp_f32_e32 v12, v12
  18fc: s_andn2_b64 exec, s[0:1], exec
  1900: v_mul_legacy_f32_e32 v12, 0x3d9e8391, v12            ; 0x3d9e8391=0.07739938f
  1908: s_mov_b64 exec, s[0:1]
  190c: s_mov_b64 s[0:1], exec
  1910: v_cmpx_lt_f32_e32 0x3d25aee6, v13                    ; 0x3d25aee6=0.04045f
  1918: v_add_f32_e32 v13, 0x3d6147ae, v13                   ; 0x3d6147ae=0.055f
  1920: v_mul_legacy_f32_e32 v13, 0x3f72a76f, v13            ; 0x3f72a76f=0.9478673f
  1928: v_log_f32_e32 v13, v13
  192c: v_mul_legacy_f32_e32 v13, 0x4019999a, v13            ; 0x4019999a=2.4f
  1934: v_exp_f32_e32 v13, v13
  1938: s_andn2_b64 exec, s[0:1], exec
  193c: v_mul_legacy_f32_e32 v13, 0x3d9e8391, v13            ; 0x3d9e8391=0.07739938f
  1944: s_mov_b64 exec, s[0:1]
  1948: s_mov_b64 s[0:1], exec
  194c: v_cmpx_lt_f32_e32 0x3d25aee6, v14                    ; 0x3d25aee6=0.04045f
  1954: v_add_f32_e32 v14, 0x3d6147ae, v14                   ; 0x3d6147ae=0.055f
  195c: v_mul_legacy_f32_e32 v14, 0x3f72a76f, v14            ; 0x3f72a76f=0.9478673f
  1964: v_log_f32_e32 v14, v14
  1968: v_mul_legacy_f32_e32 v14, 0x4019999a, v14            ; 0x4019999a=2.4f
  1970: v_exp_f32_e32 v14, v14
  1974: s_andn2_b64 exec, s[0:1], exec
  1978: v_mul_legacy_f32_e32 v14, 0x3d9e8391, v14            ; 0x3d9e8391=0.07739938f
  1980: s_mov_b64 exec, s[0:1]
  1984: v_and_b32_e32 v24, 28, v16
  1988: v_and_b32_e32 v16, 15, v16
  198c: v_cmp_eq_u32_e32 vcc, 0, v24
  1990: v_cmp_eq_u32_e64 s[0:1], 4, v24
  1998: v_cmp_eq_u32_e64 s[2:3], 8, v24
  19a0: v_cmp_eq_u32_e64 s[8:9], 12, v16
  19a8: v_mov_b32_e32 v16, 0
  19ac: s_or_b64 s[0:1], s[0:1], vcc
  19b0: s_or_b64 s[0:1], s[2:3], s[0:1]
  19b4: s_or_b64 s[0:1], s[8:9], s[0:1]
  19b8: s_xor_b64 s[0:1], s[0:1], -1
  19bc: s_and_saveexec_b64 s[2:3], s[0:1]
  19c0: v_mov_b32_e32 v16, 0x2000
  19c8: s_mov_b64 s[8:9], exec
  19cc: v_cmpx_ne_u32_e32 29, v23
  19d0: v_subrev_nc_u32_e32 v16, 21, v23
  19d4: v_add_nc_u32_e32 v23, -13, v23
  19d8: v_cmp_gt_u32_e32 vcc, 2, v16
  19dc: v_cmp_lt_u32_e64 s[0:1], 7, v23
  19e4: s_and_b64 s[0:1], s[0:1], vcc
  19e8: v_cndmask_b32_e64 v16, 0, 0x400, s[0:1]
  19f4: s_mov_b64 exec, s[2:3]
  19f8: s_load_dwordx4 s[20:23], s[4:5], 32
  1a00: s_load_dwordx4 s[0:3], s[4:5], 0x180
  1a08: s_load_dwordx4 s[16:19], s[4:5], 0x500
  1a10: s_load_dwordx8 s[8:15], s[48:49], 0x140
  1a18: s_and_b64 s[24:25], s[50:51], exec
  1a1c: s_and_b64 s[26:27], s[50:51], exec
  1a20: s_ff1_i32_b64 s24, s[24:25]
  1a24: s_ff1_i32_b64 s26, s[26:27]
  1a28: v_readlane_b32 s63, v8, s24
  1a30: v_mul_legacy_f32_e32 v8, v25, v25
  1a34: s_and_b64 s[24:25], s[50:51], exec
  1a38: v_readlane_b32 s27, v11, s26
  1a40: s_ff1_i32_b64 s24, s[24:25]
  1a44: s_mul_i32 s30, s63, 0x5c0
  1a4c: v_fmac_f32_e32 v8, v21, v21
  1a50: s_movk_i32 s26, 0xa0
  1a54: s_lshl_b32 s28, s27, 4
  1a58: v_mov_b32_e32 v23, 1.0
  1a5c: s_addk_i32 s28, 0x1c0
  1a60: v_fmac_f32_e32 v8, v22, v22
  1a64: s_waitcnt lgkmcnt(0)
  1a68: buffer_load_dword v24, v10, s[20:23], 0 idxen offset:356
  1a70: s_add_i32 s29, s30, s28
  1a74: s_add_i32 s28, s30, s26
  1a78: image_load v[28:30], v[0:1], s[8:15] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  1a80: v_readlane_b32 s9, v9, s24
  1a88: v_rsq_f32_e32 v35, v8
  1a8c: s_buffer_load_dwordx4 s[20:23], s[16:19], s29
  1a94: s_buffer_load_dword s64, s[16:19], s28
  1a9c: v_mov_b32_e32 v10, 0
  1aa0: s_mul_i32 s71, s9, 92
  1aa8: s_lshl_b32 s10, s27, 2
  1aac: s_movk_i32 s8, 0x90
  1ab0: s_add_i32 s66, s71, 0x94
  1ab8: s_add_i32 s65, s71, s8
  1abc: s_add_i32 s67, s71, 0x98
  1ac4: v_mul_legacy_f32_e32 v26, v35, v21
  1ac8: s_add_i32 s68, s71, s26
  1acc: s_add_i32 s69, s71, 0xb0
  1ad4: s_add_i32 s70, s71, 0xd0
  1adc: v_mov_b32_e32 v11, v10
  1ae0: v_mov_b32_e32 v21, v10
  1ae4: v_mov_b32_e32 v27, v23
  1ae8: s_addk_i32 s71, 0xdc
  1aec: s_addk_i32 s10, 0xc0
  1af0: s_mov_b32 s85, 0
  1af4: s_waitcnt lgkmcnt(0)
  1af8: s_and_b32 s86, s61, s20
  1afc: s_cmp_lg_u32 s9, 1
  1b00: s_cselect_b32 s72, 1.0, 0
  1b04: s_add_i32 s73, s30, 0x80
  1b0c: s_add_i32 s74, s30, s8
  1b10: s_add_i32 s94, s30, s10
  1b14: s_waitcnt vmcnt(1)
  1b18: buffer_load_dwordx3 v[32:34], v24, s[0:3], 0 idxen
  1b20: s_waitcnt vmcnt(1)
  1b24: v_mul_legacy_f32_e32 v8, 0x437f0000, v28             ; 0x437f0000=255f
  1b2c: v_mul_legacy_f32_e32 v9, 0x437f0000, v29             ; 0x437f0000=255f
  1b34: v_mul_legacy_f32_e32 v24, 0x437f0000, v30            ; 0x437f0000=255f
  1b3c: v_cvt_u32_f32_e32 v8, v8
  1b40: v_cvt_u32_f32_e32 v9, v9
  1b44: v_cvt_u32_f32_e32 v24, v24
  1b48: v_lshl_or_b32 v8, v9, 8, v8
  1b50: v_lshl_or_b32 v9, v24, 16, v8
  1b58: v_and_b32_e32 v8, 0xfff, v8
  1b60: v_bfe_u32 v9, v9, 12, 12
  1b68: v_cvt_f32_u32_e32 v8, v8
  1b6c: v_cvt_f32_u32_e32 v9, v9
  1b70: v_fma_f32 v8, 0x3a000801, v8, -1.0                   ; 0x3a000801=0.0004884005f
  1b7c: v_fma_f32 v9, 0x3a000801, v9, -1.0                   ; 0x3a000801=0.0004884005f
  1b88: v_sub_f32_e64 v24, 1.0, |v8|
  1b90: v_cmp_le_f32_e32 vcc, 0, v9
  1b94: v_sub_f32_e64 v24, v24, |v9|
  1b9c: v_max_f32_e64 v28, -v24, -v24 clamp
  1ba4: v_cndmask_b32_e64 v29, v28, -v28, vcc
  1bac: v_cmp_le_f32_e32 vcc, 0, v8
  1bb0: v_add_f32_e32 v36, v29, v9
  1bb4: v_cndmask_b32_e64 v28, v28, -v28, vcc
  1bbc: v_mov_b32_e32 v9, v10
  1bc0: v_mul_legacy_f32_e32 v29, v36, v36
  1bc4: v_add_f32_e32 v37, v28, v8
  1bc8: v_mov_b32_e32 v28, v23
  1bcc: v_mov_b32_e32 v8, v10
  1bd0: v_fmac_f32_e32 v29, v37, v37
  1bd4: v_fmac_f32_e32 v29, v24, v24
  1bd8: v_rsq_f32_e32 v38, v29
  1bdc: v_mul_legacy_f32_e32 v29, v35, v25
  1be0: v_mul_legacy_f32_e32 v25, v37, v38
  1be4: v_mul_legacy_f32_e32 v24, v38, v24
  1be8: s_waitcnt vmcnt(0)
  1bec: v_rcp_f32_e32 v30, v34
  1bf0: v_rcp_f32_e32 v31, v33
  1bf4: v_mul_legacy_f32_e32 v33, v35, v22
  1bf8: v_mul_legacy_f32_e32 v22, v36, v38
  1bfc: v_mov_b32_e32 v35, v23
  1c00: v_rcp_f32_e32 v32, v32
  1c04: v_sub_f32_e32 v34, v14, v30
  1c08: v_sub_f32_e32 v36, v13, v31
  1c0c: v_sub_f32_e32 v37, v12, v32
  1c10: s_branch 27                                          ; -> L_1c80
  1c14: s_nop 0
L_1c18:
  1c18: s_mov_b64 exec, s[0:1]
  1c1c: s_branch 24                                          ; -> L_1c80
L_1c20:
  1c20: v_sub_f32_e32 v38, v59, v12
  1c24: v_sub_f32_e32 v39, v58, v13
  1c28: v_sub_f32_e32 v40, v51, v14
  1c2c: v_sub_f32_e32 v41, 1.0, v52
  1c30: v_sub_f32_e32 v42, 1.0, v44
  1c34: v_fmac_f32_e32 v12, v52, v38
  1c38: v_sub_f32_e32 v38, v50, v9
  1c3c: v_fmac_f32_e32 v13, v52, v39
  1c40: v_sub_f32_e32 v39, v49, v8
  1c44: v_fmac_f32_e32 v14, v52, v40
  1c48: v_sub_f32_e32 v40, v46, v10
  1c4c: v_mul_legacy_f32_e32 v35, v41, v35
  1c50: v_fmac_f32_e32 v9, v44, v38
  1c54: v_sub_f32_e32 v38, v48, v21
  1c58: v_fmac_f32_e32 v8, v44, v39
  1c5c: v_sub_f32_e32 v39, v47, v11
  1c60: v_sub_f32_e32 v41, 1.0, v45
  1c64: v_mul_legacy_f32_e32 v28, v42, v28
  1c68: v_min_f32_e32 v27, v27, v43
  1c6c: v_fmac_f32_e32 v21, v45, v38
  1c70: v_fmac_f32_e32 v11, v45, v39
  1c74: v_fmac_f32_e32 v10, v45, v40
  1c78: v_mul_legacy_f32_e32 v23, v41, v23
  1c7c: s_branch -26                                         ; -> L_1c18
L_1c80:
  1c80: s_ff1_i32_b32 s9, s86
  1c84: s_lshl_b32 s8, s85, 5
  1c88: s_and_b64 s[0:1], s[50:51], exec
  1c8c: s_add_i32 s8, s8, s9
  1c90: s_ff1_i32_b64 s0, s[0:1]
  1c94: v_mov_b32_e32 v38, s8
  1c98: v_readlane_b32 s0, v38, s0
  1ca0: s_cmp_eq_u32 s8, s0
  1ca4: s_cselect_b64 s[0:1], exec, 0
  1ca8: s_and_b64 s[2:3], s[50:51], exec
  1cac: s_and_b64 s[0:1], s[0:1], exec
  1cb0: s_and_b64 s[0:1], s[0:1], s[2:3]
  1cb4: s_bcnt1_i32_b64 s0, s[0:1]
  1cb8: s_cmp_lg_u32 s62, s0
  1cbc: s_cselect_b64 s[54:55], exec, 0
  1cc0: s_cmp_eq_u32 s62, s0
  1cc4: s_cselect_b64 s[52:53], exec, 0
  1cc8: s_cmp_eq_u32 s9, -1
  1ccc: s_cbranch_scc1 0x118                                 ; -> L_2130
  1cd0: s_load_dwordx4 s[24:27], s[4:5], 0x220
  1cd8: s_and_b32 s2, s9, 31
  1cdc: s_add_i32 s76, s8, s64
  1ce0: s_lshl_b32 s2, 1, s2
  1ce4: s_mulk_i32 s76, 0x1a4
  1ce8: s_load_dwordx4 s[16:19], s[4:5], 0x500
  1cf0: s_xor_b32 s86, s2, s86
  1cf4: s_load_dwordx8 s[8:15], s[4:5], 0x760
  1cfc: v_mov_b32_e32 v38, s63
  1d00: s_add_i32 s77, s76, s69
  1d04: s_add_i32 s3, s76, s68
  1d08: s_add_i32 s1, s76, s70
  1d0c: s_add_i32 s0, s76, 12
  1d10: v_mov_b32_e32 v53, 0
  1d14: v_mov_b32_e32 v46, 1.0
  1d18: v_mov_b32_e32 v45, v53
  1d1c: v_mov_b32_e32 v47, v53
  1d20: s_waitcnt lgkmcnt(0)
  1d24: s_buffer_load_dword s2, s[24:27], s76
  1d2c: s_buffer_load_dwordx4 s[32:35], s[24:27], s1
  1d34: v_mov_b32_e32 v48, v53
  1d38: v_mov_b32_e32 v43, v53
  1d3c: v_mov_b32_e32 v44, v53
  1d40: v_mov_b32_e32 v49, v53
  1d44: v_mov_b32_e32 v50, v53
  1d48: v_mov_b32_e32 v52, v53
  1d4c: v_mov_b32_e32 v51, v53
  1d50: s_waitcnt lgkmcnt(0)
  1d54: v_cvt_i32_f32_e32 v39, s2
  1d58: v_cvt_f32_f16_e32 v54, s33
  1d5c: v_cvt_f32_ubyte0_e32 v57, s34
  1d60: v_cvt_f32_ubyte1_e32 v58, s34
  1d64: v_cvt_f32_ubyte2_e32 v59, s34
  1d68: image_load v39, [v39,v38], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1d74: s_buffer_load_dwordx4 s[28:31], s[24:27], s3
  1d7c: v_nop
  1d80: s_buffer_load_dwordx8 s[8:15], s[24:27], s77
  1d88: s_buffer_load_dword s35, s[24:27], s0
  1d90: s_buffer_load_dwordx4 s[0:3], s[16:19], s73
  1d98: s_buffer_load_dwordx4 s[16:19], s[16:19], s74
  1da0: v_readfirstlane_b32 s87, v54
  1da4: v_cvt_f32_ubyte3_e32 v60, s34
  1da8: s_waitcnt lgkmcnt(0)
  1dac: s_lshr_b32 s31, s33, 16
  1db0: v_cvt_f32_f16_e32 v66, s31
  1db4: v_readfirstlane_b32 s90, v66
  1db8: s_lshr_b32 s79, s28, 16
  1dbc: v_cvt_f32_f16_e32 v41, s10
  1dc0: s_lshr_b32 s83, s10, 16
  1dc4: s_lshr_b32 s3, s11, 16
  1dc8: v_fma_mix_f32 v56, s12, s35, 0 op_sel_hi:[1,0,0]
  1dd0: v_cvt_f32_f16_e32 v70, s3
  1dd4: v_mul_legacy_f32_e64 v55, 0x3a001002, s16            ; 0x3a001002=0.0004885198f
  1de0: v_cvt_f32_f16_e32 v42, s13
  1de4: v_mul_legacy_f32_e64 v61, 0x3a001002, s18            ; 0x3a001002=0.0004885198f
  1df0: v_rcp_f32_e32 v68, v56
  1df4: v_readfirstlane_b32 s93, v41
  1df8: v_cvt_f32_f16_e32 v71, s8
  1dfc: v_readfirstlane_b32 s92, v42
  1e00: s_lshr_b32 s84, s8, 16
  1e04: s_lshr_b32 s80, s9, 16
  1e08: s_lshr_b32 s9, s15, 16
  1e0c: s_lshr_b32 s8, s32, 16
  1e10: v_cvt_f32_f16_e32 v63, s9
  1e14: v_cvt_f32_f16_e32 v65, s8
  1e18: v_cvt_f32_f16_e32 v38, s15
  1e1c: s_lshr_b32 s78, s29, 16
  1e20: s_lshr_b32 s82, s30, 16
  1e24: v_readfirstlane_b32 s89, v63
  1e28: v_readfirstlane_b32 s88, v65
  1e2c: s_lshr_b32 s33, s13, 16
  1e30: s_lshr_b32 s81, s14, 16
  1e34: s_mov_b64 s[34:35], exec
  1e38: s_waitcnt vmcnt(0)
  1e3c: v_readfirstlane_b32 s10, v39
  1e40: v_mul_legacy_f32_e64 v39, 0x3a802008, s17            ; 0x3a802008=0.0009775171f
  1e4c: s_bfe_u32 s3, s10, 0xa000b
  1e54: v_cvt_f32_u32_e32 v64, s3
  1e58: s_lshr_b32 s3, s10, 21
  1e5c: v_cvt_f32_u32_e32 v67, s3
  1e60: s_and_b32 s3, s10, 0x7ff
  1e68: v_add_f32_e32 v64, 0.5, v64
  1e6c: v_cvt_f32_u32_e32 v69, s3
  1e70: v_add_f32_e32 v67, 0.5, v67
  1e74: v_fma_f32 v56, v39, v64, s1
  1e7c: v_add_f32_e32 v39, 0.5, v69
  1e80: v_fma_f32 v55, v55, v67, s0
  1e88: v_sub_f32_e32 v40, v18, v56
  1e8c: v_fma_f32 v54, v61, v39, s2
  1e94: v_mul_legacy_f32_e32 v39, 0x3b808081, v57            ; 0x3b808081=0.003921569f
  1e9c: v_sub_f32_e32 v41, v17, v55
  1ea0: v_mul_legacy_f32_e32 v42, v40, v68
  1ea4: v_sub_f32_e32 v57, v19, v54
  1ea8: v_mul_legacy_f32_e32 v40, 0x3b808081, v58            ; 0x3b808081=0.003921569f
  1eb0: v_mul_legacy_f32_e32 v58, v41, v68
  1eb4: v_mul_legacy_f32_e32 v41, 0x3b808081, v59            ; 0x3b808081=0.003921569f
  1ebc: v_mul_legacy_f32_e32 v42, v42, v42
  1ec0: v_mul_legacy_f32_e32 v59, 0x3b808081, v60            ; 0x3b808081=0.003921569f
  1ec8: v_mul_legacy_f32_e32 v57, v57, v68
  1ecc: v_fmac_f32_e32 v42, v58, v58
  1ed0: v_readfirstlane_b32 s91, v59
  1ed4: v_mov_b32_e32 v58, v53
  1ed8: v_mov_b32_e32 v59, v53
  1edc: v_fmac_f32_e32 v42, v57, v57
  1ee0: v_cmpx_gt_f32_e32 1.0, v42
  1ee4: s_cbranch_execz 0x360                                ; -> L_2c68
  1ee8: s_load_dwordx4 s[8:11], s[4:5], 0x220
  1ef0: s_add_i32 s2, s76, s65
  1ef4: s_add_i32 s0, s76, s71
  1ef8: s_add_i32 s1, s76, 32
  1efc: s_load_dwordx4 s[12:15], s[4:5], 0x300
  1f04: ds_swizzle_b32 v43, v18 offset:swizzle(QUAD_PERM,1,1,1,1)
  1f0c: ds_swizzle_b32 v45, v18 offset:swizzle(QUAD_PERM,0,0,0,0)
  1f14: ds_swizzle_b32 v44, v18 offset:swizzle(QUAD_PERM,2,2,2,2)
  1f1c: ds_swizzle_b32 v46, v17 offset:swizzle(QUAD_PERM,2,2,2,2)
  1f24: ds_swizzle_b32 v48, v17 offset:swizzle(QUAD_PERM,0,0,0,0)
  1f2c: ds_swizzle_b32 v47, v17 offset:swizzle(QUAD_PERM,1,1,1,1)
  1f34: ds_swizzle_b32 v49, v19 offset:swizzle(QUAD_PERM,1,1,1,1)
  1f3c: ds_swizzle_b32 v51, v19 offset:swizzle(QUAD_PERM,0,0,0,0)
  1f44: ds_swizzle_b32 v50, v19 offset:swizzle(QUAD_PERM,2,2,2,2)
  1f4c: s_andn2_b64 vcc, exec, s[54:55]
  1f50: s_waitcnt lgkmcnt(0)
  1f54: s_buffer_load_dword s36, s[8:11], s2
  1f5c: s_buffer_load_dwordx4 s[16:19], s[8:11], s1
  1f64: s_buffer_load_dwordx4 s[0:3], s[8:11], s0
  1f6c: s_waitcnt lgkmcnt(0)
  1f70: s_add_i32 s19, s76, 48
  1f74: s_buffer_load_dwordx4 s[44:47], s[8:11], s19
  1f7c: v_sub_f32_e32 v43, v43, v45
  1f80: v_sub_f32_e32 v44, v44, v45
  1f84: v_sub_f32_e32 v46, v46, v48
  1f88: v_sub_f32_e32 v47, v47, v48
  1f8c: v_add_f32_e32 v43, v43, v18
  1f90: v_add_f32_e32 v44, v44, v18
  1f94: v_sub_f32_e32 v50, v50, v51
  1f98: v_sub_f32_e32 v49, v49, v51
  1f9c: v_add_f32_e32 v46, v46, v17
  1fa0: v_add_f32_e32 v47, v47, v17
  1fa4: v_add_f32_e32 v50, v50, v19
  1fa8: v_add_f32_e32 v49, v49, v19
  1fac: s_lshl_b32 s19, s36, 5
  1fb0: v_fmac_f32_e64 v56, -s1, s17
  1fb8: s_or_b32 s36, s19, 16
  1fbc: s_buffer_load_dwordx4 s[40:43], s[12:15], s19
  1fc4: s_add_i32 s19, s76, s67
  1fc8: s_buffer_load_dwordx4 s[36:39], s[12:15], s36
  1fd0: s_waitcnt lgkmcnt(0)
  1fd4: v_fmac_f32_e64 v56, s0, s45
  1fdc: v_fmac_f32_e64 v55, -s1, s16
  1fe4: s_buffer_load_dword s19, s[8:11], s19
  1fec: v_fmac_f32_e64 v54, -s1, s18
  1ff4: v_sub_f32_e32 v45, v18, v56
  1ff8: v_fmac_f32_e64 v55, s0, s44
  2000: v_sub_f32_e32 v43, v43, v56
  2004: v_fmac_f32_e64 v54, s0, s46
  200c: v_sub_f32_e32 v44, v44, v56
  2010: v_mul_legacy_f32_e32 v48, s17, v45
  2014: v_sub_f32_e32 v52, v17, v55
  2018: v_mul_legacy_f32_e32 v45, s45, v45
  201c: v_sub_f32_e32 v51, v19, v54
  2020: v_mul_legacy_f32_e32 v53, s17, v43
  2024: v_sub_f32_e32 v47, v47, v55
  2028: v_fmac_f32_e32 v48, s16, v52
  202c: v_fmac_f32_e32 v45, s44, v52
  2030: s_lshl_b32 s1, s40, 5
  2034: s_and_b32 s0, s38, 31
  2038: v_mul_legacy_f32_e32 v43, s45, v43
  203c: v_mul_legacy_f32_e32 v52, s17, v44
  2040: v_sub_f32_e32 v46, v46, v55
  2044: v_mul_legacy_f32_e32 v44, s45, v44
  2048: s_load_dwordx8 s[8:15], s[6:7], s1
  2050: v_fmac_f32_e32 v48, s18, v51
  2054: v_fma_f32 v45, s46, -v51, -v45
  205c: s_waitcnt lgkmcnt(0)
  2060: s_bfe_u32 s1, s19, 0x80000
  2068: s_lshl_b32 s47, s0, 16
  206c: s_lshr_b32 s0, s1, s0
  2070: s_bfe_u32 s1, s1, s47
  2074: v_mul_legacy_f32_e64 v55, s3, v45 clamp
  207c: v_cvt_f32_u32_e32 v45, s0
  2080: v_mul_legacy_f32_e64 v56, v48, s2 clamp
  2088: v_cvt_f32_ubyte2_e32 v48, s38
  208c: v_sub_f32_e32 v50, v50, v54
  2090: v_fmac_f32_e32 v44, s44, v46
  2094: v_fmac_f32_e32 v52, s16, v46
  2098: v_cvt_f32_ubyte0_e32 v46, s1
  209c: v_sub_f32_e32 v49, v49, v54
  20a0: v_fmac_f32_e32 v43, s44, v47
  20a4: v_fmac_f32_e32 v53, s16, v47
  20a8: v_cvt_f32_ubyte3_e32 v47, s38
  20ac: v_fmac_f32_e32 v52, s18, v50
  20b0: v_fmac_f32_e32 v44, s46, v50
  20b4: v_fmac_f32_e32 v43, s46, v49
  20b8: v_fmac_f32_e32 v53, s18, v49
  20bc: v_add_f32_e32 v46, v56, v46
  20c0: v_add_f32_e32 v45, v55, v45
  20c4: v_mul_legacy_f32_e32 v48, 0x3b808081, v48            ; 0x3b808081=0.003921569f
  20cc: v_mul_legacy_f32_e32 v47, 0x3b808081, v47            ; 0x3b808081=0.003921569f
  20d4: v_fma_f32 v51, -s3, v44, -v55
  20dc: v_fma_f32 v50, -s3, v43, -v55
  20e4: v_fma_f32 v52, v52, s2, -v56
  20ec: v_fma_f32 v49, v53, s2, -v56
  20f4: v_mul_legacy_f32_e32 v43, v47, v45
  20f8: v_mul_legacy_f32_e32 v44, v48, v46
  20fc: s_cbranch_vccnz 30                                   ; -> L_2178
  2100: v_cndmask_b32_e64 v45, 0, -1.0, s[52:53]
  2108: s_movk_i32 s0, 0x92
  210c: s_mov_b32 s1, 0xc00000
  2114: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  211c: s_mov_b32 s3, 0
  2120: image_sample_l v[45:48], [v44,v43,v45], s[8:15], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  212c: s_branch 28                                          ; -> L_21a0
L_2130:
  2130: s_add_i32 s85, s85, 1
  2134: s_cmp_gt_u32 s85, 3
  2138: s_cbranch_scc1 0x2d0                                 ; -> L_2c7c
  213c: s_nop 0
  2140: s_cmp_eq_u32 s85, 1
  2144: s_cselect_b32 s0, s21, s20
  2148: s_cmp_eq_u32 s85, 2
  214c: s_cselect_b32 s0, s22, s0
  2150: s_cmp_eq_u32 s85, 3
  2154: s_cselect_b32 s0, s23, s0
  2158: s_cmp_eq_u32 s85, 1
  215c: s_cselect_b32 s1, s60, s61
  2160: s_cmp_eq_u32 s85, 2
  2164: s_cselect_b32 s1, s59, s1
  2168: s_cmp_eq_u32 s85, 3
  216c: s_cselect_b32 s1, s58, s1
  2170: s_and_b32 s86, s1, s0
  2174: s_branch -318                                        ; -> L_1c80
L_2178:
  2178: s_movk_i32 s0, 0x92
  217c: s_mov_b32 s1, 0xc00000
  2184: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  218c: s_mov_b32 s3, 0
  2190: image_sample v[45:48], [v44,v43], s[8:15], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  219c: s_nop 0
L_21a0:
  21a0: v_nop
  21a4: s_add_i32 s9, s76, s66
  21a8: s_load_dwordx4 s[0:3], s[4:5], 0x220
  21b0: s_bfe_u32 s8, s19, 0x80008
  21b8: s_bfe_u32 s16, s19, 0x80010
  21c0: s_lshr_b32 s38, s19, 24
  21c4: v_cvt_f32_ubyte2_e32 v53, s39
  21c8: v_cvt_f32_ubyte3_e32 v54, s39
  21cc: v_mul_legacy_f32_e32 v68, 0x3b808081, v53            ; 0x3b808081=0.003921569f
  21d4: v_mul_legacy_f32_e32 v67, 0x3b808081, v54            ; 0x3b808081=0.003921569f
  21dc: s_waitcnt lgkmcnt(0)
  21e0: s_buffer_load_dword s0, s[0:3], s9
  21e8: s_waitcnt lgkmcnt(0)
  21ec: s_and_b32 s0, s0, 1
  21f0: s_cmp_eq_u32 s0, 0
  21f4: s_cselect_b64 s[56:57], exec, 0
  21f8: s_and_b32 s39, s39, 31
  21fc: s_and_b64 vcc, exec, s[56:57]
  2200: s_cbranch_vccz 29                                    ; -> L_2278
  2204: s_nop 0
  2208: s_bfm_b32 s95, s39, 0
  220c: s_lshr_b32 s0, s8, s39
  2210: s_and_b32 s1, s8, s95
  2214: v_cvt_f32_u32_e32 v54, s0
  2218: v_cvt_f32_ubyte0_e32 v53, s1
  221c: s_andn2_b64 vcc, exec, s[54:55]
  2220: s_lshl_b32 s17, s36, 5
  2224: v_add_f32_e32 v54, v55, v54
  2228: v_add_f32_e32 v53, v56, v53
  222c: v_mul_legacy_f32_e32 v54, v67, v54
  2230: v_mul_legacy_f32_e32 v53, v68, v53
  2234: s_cbranch_vccnz 24                                   ; -> L_2298
  2238: s_load_dwordx8 s[8:15], s[6:7], s17
  2240: v_cndmask_b32_e64 v57, 0, -1.0, s[52:53]
  2248: s_movk_i32 s0, 0x92
  224c: s_mov_b32 s1, 0xc00000
  2254: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  225c: s_mov_b32 s3, 0
  2260: s_waitcnt lgkmcnt(0)
  2264: image_sample_l v53, [v53,v54,v57], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2270: s_branch 21                                          ; -> L_22c8
  2274: s_nop 0
L_2278:
  2278: s_lshl_b32 s0, s36, 5
  227c: s_waitcnt vmcnt(0)
  2280: v_mov_b32_e32 v53, v48
  2284: s_load_dwordx8 s[8:15], s[6:7], s0
  228c: s_bfm_b32 s95, s39, 0
  2290: s_branch 17                                          ; -> L_22d8
  2294: s_nop 0
L_2298:
  2298: s_load_dwordx8 s[8:15], s[6:7], s17
  22a0: s_movk_i32 s0, 0x92
  22a4: s_mov_b32 s1, 0xc00000
  22ac: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  22b4: s_mov_b32 s3, 0
  22b8: s_waitcnt lgkmcnt(0)
  22bc: image_sample v53, [v53,v54], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
L_22c8:
  22c8: v_nop
  22cc: s_load_dwordx8 s[8:15], s[6:7], s17
  22d4: s_nop 0
L_22d8:
  22d8: s_waitcnt lgkmcnt(0)
  22dc: v_mov_b32_e32 v64, s15
  22e0: v_mov_b32_e32 v63, s14
  22e4: v_mov_b32_e32 v62, s13
  22e8: v_mov_b32_e32 v61, s12
  22ec: v_mov_b32_e32 v60, s11
  22f0: v_mov_b32_e32 v59, s10
  22f4: v_mov_b32_e32 v58, s9
  22f8: v_mov_b32_e32 v57, s8
  22fc: s_and_b32 s1, s16, s95
  2300: s_lshr_b32 s0, s16, s39
  2304: v_cvt_f32_ubyte0_e32 v54, s1
  2308: v_cvt_f32_u32_e32 v65, s0
  230c: v_add_f32_e32 v54, v56, v54
  2310: v_add_f32_e32 v65, v55, v65
  2314: s_andn2_b64 vcc, exec, s[54:55]
  2318: v_mul_legacy_f32_e32 v54, v68, v54
  231c: v_mul_legacy_f32_e32 v65, v67, v65
  2320: s_cbranch_vccnz 39                                   ; -> L_23c0
  2324: s_nop 0
  2328: s_mov_b64 s[10:11], exec
  232c: s_mov_b32 s47, 0
  2330: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2338: s_mov_b32 s45, 0xc00000
  2340: s_movk_i32 s44, 0x92
  2344: v_cndmask_b32_e64 v69, 0, -1.0, s[52:53]
  234c: s_nop 0
L_2350:
  2350: v_readfirstlane_b32 s12, v57
  2354: v_readfirstlane_b32 s13, v58
  2358: v_readfirstlane_b32 s14, v59
  235c: v_readfirstlane_b32 s15, v60
  2360: v_readfirstlane_b32 s16, v61
  2364: v_readfirstlane_b32 s17, v62
  2368: v_readfirstlane_b32 s18, v63
  236c: v_readfirstlane_b32 s19, v64
  2370: v_cmp_eq_u64_e32 vcc, s[12:13], v[57:58]
  2374: v_cmp_eq_u64_e64 s[0:1], s[14:15], v[59:60]
  237c: v_cmp_eq_u64_e64 s[2:3], s[16:17], v[61:62]
  2384: v_cmp_eq_u64_e64 s[8:9], s[18:19], v[63:64]
  238c: s_and_b64 s[0:1], vcc, s[0:1]
  2390: s_and_b64 s[0:1], s[0:1], s[2:3]
  2394: s_and_b64 s[0:1], s[0:1], s[8:9]
  2398: s_and_saveexec_b64 s[0:1], s[0:1]
  239c: s_waitcnt vmcnt(0)
  23a0: v_mov_b32_e32 v66, v69
  23a4: image_sample_l v66, [v54,v65,v69], s[12:19], s[44:47] dmask:0x1 dim:SQ_RSRC_IMG_2D
  23b0: s_xor_b64 exec, exec, s[0:1]
  23b4: s_cbranch_execnz -26                                 ; -> L_2350
  23b8: s_mov_b64 exec, s[10:11]
  23bc: s_branch 32                                          ; -> L_2440
L_23c0:
  23c0: s_movk_i32 s16, 0x92
  23c4: s_mov_b32 s17, 0xc00000
  23cc: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  23d4: s_mov_b32 s19, 0
  23d8: s_mov_b64 s[2:3], exec
  23dc: s_nop 0
L_23e0:
  23e0: v_readfirstlane_b32 s8, v57
  23e4: v_readfirstlane_b32 s9, v58
  23e8: v_readfirstlane_b32 s10, v59
  23ec: v_readfirstlane_b32 s11, v60
  23f0: v_readfirstlane_b32 s12, v61
  23f4: v_readfirstlane_b32 s13, v62
  23f8: v_cmp_eq_u64_e32 vcc, s[8:9], v[57:58]
  23fc: v_readfirstlane_b32 s14, v63
  2400: v_cmp_eq_u64_e64 s[0:1], s[10:11], v[59:60]
  2408: v_readfirstlane_b32 s15, v64
  240c: s_and_b64 s[0:1], vcc, s[0:1]
  2410: v_cmp_eq_u64_e32 vcc, s[12:13], v[61:62]
  2414: s_and_b64 s[0:1], s[0:1], vcc
  2418: v_cmp_eq_u64_e32 vcc, s[14:15], v[63:64]
  241c: s_and_b64 s[0:1], s[0:1], vcc
  2420: s_and_saveexec_b64 s[0:1], s[0:1]
  2424: image_sample v66, [v54,v65], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2430: s_xor_b64 exec, exec, s[0:1]
  2434: s_cbranch_execnz -22                                 ; -> L_23e0
  2438: s_mov_b64 exec, s[2:3]
  243c: s_nop 0
L_2440:
  2440: s_add_u32 s0, s77, 4
  2444: v_rcp_f32_e32 v54, v71
  2448: s_buffer_load_dword s0, s[24:27], s0
  2450: v_add_f32_e32 v69, -1.0, v71
  2454: s_waitcnt vmcnt(1)
  2458: v_add_f32_e32 v53, v69, v53
  245c: v_cmp_eq_f32_e32 vcc, 0, v70
  2460: s_and_b64 vcc, exec, vcc
  2464: s_waitcnt lgkmcnt(0)
  2468: v_fma_mix_f32 v65, s0, 1.0, -s84 op_sel_hi:[1,0,1]
  2470: v_readfirstlane_b32 s0, v54
  2474: v_rcp_f32_e32 v54, v65
  2478: v_mul_legacy_f32_e64 v53, v53, s0 clamp
  2480: v_fma_mix_f32 v53, v53, 1.0, -s84 op_sel_hi:[0,0,1]
  2488: v_mul_legacy_f32_e64 v53, v53, v54 clamp
  2490: v_mov_b32_e32 v54, 1.0
  2494: s_cbranch_vccnz 18                                   ; -> L_24e0
  2498: s_add_u32 s0, s77, 12
  249c: v_add_f32_e64 v69, s93, -1.0
  24a4: s_buffer_load_dword s0, s[24:27], s0
  24ac: s_waitcnt vmcnt(0)
  24b0: v_add_f32_e32 v54, v69, v66
  24b4: v_rcp_f32_e32 v70, s93
  24b8: v_mul_legacy_f32_e64 v54, v54, v70 clamp
  24c0: v_fma_mix_f32 v54, v54, 1.0, -s83 op_sel_hi:[0,0,1]
  24c8: s_waitcnt lgkmcnt(0)
  24cc: v_fma_mix_f32 v65, s0, 1.0, -s83 op_sel_hi:[1,0,1]
  24d4: v_rcp_f32_e32 v65, v65
  24d8: v_mul_legacy_f32_e64 v54, v54, v65 clamp
L_24e0:
  24e0: v_mul_legacy_f32_e32 v53, v54, v53
  24e4: v_mov_b32_e32 v54, v48
  24e8: s_andn2_b64 vcc, exec, s[56:57]
  24ec: s_cbranch_vccnz 80                                   ; -> L_2630
  24f0: s_and_b32 s1, s38, s95
  24f4: s_lshr_b32 s0, s38, s39
  24f8: v_cvt_f32_ubyte0_e32 v54, s1
  24fc: v_cvt_f32_u32_e32 v65, s0
  2500: v_add_f32_e32 v54, v56, v54
  2504: v_add_f32_e32 v56, v55, v65
  2508: s_andn2_b64 vcc, exec, s[54:55]
  250c: v_mul_legacy_f32_e32 v55, v68, v54
  2510: v_mul_legacy_f32_e32 v56, v67, v56
  2514: s_cbranch_vccnz 36                                   ; -> L_25a8
  2518: v_cndmask_b32_e64 v65, 0, -1.0, s[52:53]
  2520: s_movk_i32 s44, 0x92
  2524: s_mov_b32 s45, 0xc00000
  252c: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2534: s_mov_b32 s47, 0
  2538: s_mov_b64 s[10:11], exec
  253c: s_nop 0
L_2540:
  2540: v_readfirstlane_b32 s12, v57
  2544: v_readfirstlane_b32 s13, v58
  2548: v_readfirstlane_b32 s14, v59
  254c: v_readfirstlane_b32 s15, v60
  2550: v_readfirstlane_b32 s16, v61
  2554: v_readfirstlane_b32 s17, v62
  2558: v_readfirstlane_b32 s18, v63
  255c: v_readfirstlane_b32 s19, v64
  2560: v_cmp_eq_u64_e32 vcc, s[12:13], v[57:58]
  2564: v_cmp_eq_u64_e64 s[0:1], s[14:15], v[59:60]
  256c: v_cmp_eq_u64_e64 s[2:3], s[16:17], v[61:62]
  2574: v_cmp_eq_u64_e64 s[8:9], s[18:19], v[63:64]
  257c: s_and_b64 s[0:1], vcc, s[0:1]
  2580: s_and_b64 s[0:1], s[0:1], s[2:3]
  2584: s_and_b64 s[0:1], s[0:1], s[8:9]
  2588: s_and_saveexec_b64 s[0:1], s[0:1]
  258c: image_sample_l v54, [v55,v56,v65], s[12:19], s[44:47] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2598: s_xor_b64 exec, exec, s[0:1]
  259c: s_cbranch_execnz -24                                 ; -> L_2540
  25a0: s_branch 33                                          ; -> L_2628
  25a4: s_nop 0
L_25a8:
  25a8: s_movk_i32 s44, 0x92
  25ac: s_mov_b32 s45, 0xc00000
  25b4: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  25bc: s_mov_b32 s47, 0
  25c0: s_mov_b64 s[10:11], exec
  25c4: s_nop 0
L_25c8:
  25c8: v_readfirstlane_b32 s12, v57
  25cc: v_readfirstlane_b32 s13, v58
  25d0: v_readfirstlane_b32 s14, v59
  25d4: v_readfirstlane_b32 s15, v60
  25d8: v_readfirstlane_b32 s16, v61
  25dc: v_readfirstlane_b32 s17, v62
  25e0: v_readfirstlane_b32 s18, v63
  25e4: v_readfirstlane_b32 s19, v64
  25e8: v_cmp_eq_u64_e32 vcc, s[12:13], v[57:58]
  25ec: v_cmp_eq_u64_e64 s[0:1], s[14:15], v[59:60]
  25f4: v_cmp_eq_u64_e64 s[2:3], s[16:17], v[61:62]
  25fc: v_cmp_eq_u64_e64 s[8:9], s[18:19], v[63:64]
  2604: s_and_b64 s[0:1], vcc, s[0:1]
  2608: s_and_b64 s[0:1], s[0:1], s[2:3]
  260c: s_and_b64 s[0:1], s[0:1], s[8:9]
  2610: s_and_saveexec_b64 s[0:1], s[0:1]
  2614: image_sample v54, [v55,v56], s[12:19], s[44:47] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2620: s_xor_b64 exec, exec, s[0:1]
  2624: s_cbranch_execnz -24                                 ; -> L_25c8
L_2628:
  2628: s_mov_b64 exec, s[10:11]
  262c: s_nop 0
L_2630:
  2630: s_add_u32 s0, s77, 20
  2634: s_mov_b32 s1, 0x3f733333                             ; 0x3f733333=0.95f
  263c: s_buffer_load_dword s0, s[24:27], s0
  2644: s_waitcnt lgkmcnt(0)
  2648: v_fma_mix_f32 v55, s1, s0, 0 op_sel_hi:[0,1,0]
  2650: v_cmp_le_f32_e32 vcc, s92, v55
  2654: v_mov_b32_e32 v55, 1.0
  2658: s_and_b64 vcc, exec, vcc
  265c: s_cbranch_vccnz 14                                   ; -> L_2698
  2660: s_add_u32 s0, s77, 20
  2664: s_mov_b32 s1, 0x3d4cccd0                             ; 0x3d4cccd0=0.05000001f
  266c: s_buffer_load_dword s0, s[24:27], s0
  2674: s_waitcnt lgkmcnt(0)
  2678: v_fma_mix_f32 v56, s1, s0, 0 op_sel_hi:[0,1,0]
  2680: s_waitcnt vmcnt(0)
  2684: v_fma_mix_f32 v55, s0, 1.0, -v54 op_sel_hi:[1,0,0]
  268c: v_rcp_f32_e32 v56, v56
  2690: v_mul_legacy_f32_e64 v55, v55, v56 clamp
L_2698:
  2698: s_load_dwordx4 s[0:3], s[4:5], 0x220
  26a0: s_add_i32 s8, s76, 16
  26a4: v_fma_f32 v55, -v55, s89, 1.0
  26ac: s_waitcnt lgkmcnt(0)
  26b0: s_buffer_load_dwordx4 s[0:3], s[0:3], s8
  26b8: s_waitcnt lgkmcnt(0)
  26bc: s_and_b32 s8, s3, 8
  26c0: s_cmp_eq_u32 s8, 0
  26c4: s_cbranch_scc1 12                                    ; -> L_26f8
  26c8: s_load_dwordx4 s[8:11], s[4:5], 0x500
  26d0: s_add_u32 s12, s77, 28
  26d4: s_waitcnt lgkmcnt(0)
  26d8: s_buffer_load_dword s8, s[8:11], s94
  26e0: s_buffer_load_dword s9, s[24:27], s12
  26e8: s_waitcnt lgkmcnt(0)
  26ec: v_fma_mix_f32 v38, s8, s9, 0 op_sel_hi:[0,1,0]
  26f4: s_nop 0
L_26f8:
  26f8: s_andn2_b64 vcc, exec, s[54:55]
  26fc: s_lshl_b32 s8, s42, 5
  2700: s_cbranch_vccnz 17                                   ; -> L_2748
  2704: s_nop 0
  2708: s_load_dwordx8 s[8:15], s[6:7], s8
  2710: v_cndmask_b32_e64 v56, 0, -1.0, s[52:53]
  2718: s_movk_i32 s16, 0x92
  271c: s_mov_b32 s17, 0xc00000
  2724: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  272c: s_mov_b32 s19, 0
  2730: s_waitcnt lgkmcnt(0)
  2734: image_sample_l v[56:57], [v44,v43,v56], s[8:15], s[16:19] dmask:0x3 dim:SQ_RSRC_IMG_2D
  2740: s_branch 13                                          ; -> L_2778
  2744: s_nop 0
L_2748:
  2748: s_load_dwordx8 s[8:15], s[6:7], s8
  2750: s_movk_i32 s16, 0x92
  2754: s_mov_b32 s17, 0xc00000
  275c: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2764: s_mov_b32 s19, 0
  2768: s_waitcnt lgkmcnt(0)
  276c: image_sample v[56:57], [v44,v43], s[8:15], s[16:19] dmask:0x3 dim:SQ_RSRC_IMG_2D
L_2778:
  2778: v_nop
  277c: s_lshl_b32 s8, s41, 5
  2780: s_waitcnt vmcnt(0)
  2784: v_fma_mix_f32 v56, s30, 1.0, v56 op_sel_hi:[1,0,0] clamp
  278c: s_load_dwordx8 s[8:15], s[6:7], s8
  2794: v_fma_mix_f32 v57, s82, 1.0, v57 op_sel_hi:[1,0,0] clamp
  279c: s_andn2_b64 vcc, exec, s[54:55]
  27a0: s_cbranch_vccnz 15                                   ; -> L_27e0
  27a4: s_nop 0
  27a8: v_cndmask_b32_e64 v58, 0, -1.0, s[52:53]
  27b0: s_movk_i32 s16, 0x92
  27b4: s_mov_b32 s17, 0xc00000
  27bc: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  27c4: s_mov_b32 s19, 0
  27c8: s_waitcnt lgkmcnt(0)
  27cc: image_sample_l v[58:59], [v44,v43,v58], s[8:15], s[16:19] dmask:0x3 dim:SQ_RSRC_IMG_2D
  27d8: s_branch 11                                          ; -> L_2808
  27dc: s_nop 0
L_27e0:
  27e0: s_movk_i32 s16, 0x92
  27e4: s_mov_b32 s17, 0xc00000
  27ec: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  27f4: s_mov_b32 s19, 0
  27f8: s_waitcnt lgkmcnt(0)
  27fc: image_sample v[58:59], [v44,v43], s[8:15], s[16:19] dmask:0x3 dim:SQ_RSRC_IMG_2D
L_2808:
  2808: ds_swizzle_b32 v60, v5 offset:swizzle(QUAD_PERM,1,1,1,1)
  2810: ds_swizzle_b32 v61, v5 offset:swizzle(QUAD_PERM,0,0,0,0)
  2818: ds_swizzle_b32 v62, v7 offset:swizzle(QUAD_PERM,1,1,1,1)
  2820: ds_swizzle_b32 v64, v7 offset:swizzle(QUAD_PERM,0,0,0,0)
  2828: ds_swizzle_b32 v63, v7 offset:swizzle(QUAD_PERM,2,2,2,2)
  2830: ds_swizzle_b32 v65, v6 offset:swizzle(QUAD_PERM,1,1,1,1)
  2838: ds_swizzle_b32 v68, v6 offset:swizzle(QUAD_PERM,0,0,0,0)
  2840: ds_swizzle_b32 v67, v6 offset:swizzle(QUAD_PERM,2,2,2,2)
  2848: ds_swizzle_b32 v66, v5 offset:swizzle(QUAD_PERM,2,2,2,2)
  2850: s_waitcnt vmcnt(0)
  2854: v_fma_f32 v59, v59, 2.0, -1.0
  285c: s_load_dwordx4 s[8:11], s[4:5], 0x220
  2864: v_add_f32_e32 v42, 0xbf266666, v42                   ; 0xbf266666=-0.65f
  286c: v_fma_mix_f32 v48, v48, s80, 0 op_sel_hi:[0,1,0]
  2874: s_andn2_b64 vcc, exec, s[54:55]
  2878: v_mad_legacy_f32 v42, 0x4036db6e, -v42, 1.0 clamp    ; 0x4036db6e=2.857143f
  2884: v_mul_legacy_f32_e32 v48, v48, v53
  2888: s_waitcnt lgkmcnt(0)
  288c: v_sub_f32_e32 v60, v60, v61
  2890: v_mul_legacy_f32_e32 v42, v48, v42
  2894: v_sub_f32_e32 v62, v62, v64
  2898: v_sub_f32_e32 v63, v63, v64
  289c: v_mul_legacy_f32_e32 v64, v60, v4
  28a0: v_sub_f32_e32 v67, v67, v68
  28a4: v_sub_f32_e32 v61, v66, v61
  28a8: v_mul_legacy_f32_e32 v66, v63, v2
  28ac: v_sub_f32_e32 v65, v65, v68
  28b0: v_fma_f32 v64, v62, v2, -v64
  28b8: v_mul_legacy_f32_e32 v62, v62, v3
  28bc: v_mul_legacy_f32_e32 v68, v67, v4
  28c0: v_fma_f32 v66, v61, v4, -v66
  28c8: v_mul_legacy_f32_e32 v61, v61, v3
  28cc: v_mul_legacy_f32_e32 v69, v64, v52
  28d0: v_mul_legacy_f32_e32 v64, v64, v51
  28d4: v_fma_f32 v62, v65, v4, -v62
  28dc: v_mul_legacy_f32_e32 v65, v65, v2
  28e0: v_fma_f32 v63, v63, v3, -v68
  28e8: v_fmac_f32_e32 v69, v66, v49
  28ec: v_fmac_f32_e32 v64, v66, v50
  28f0: v_fma_f32 v61, v67, v2, -v61
  28f8: v_fma_f32 v60, v60, v3, -v65
  2900: v_mul_legacy_f32_e32 v65, v62, v51
  2904: v_mul_legacy_f32_e32 v62, v62, v52
  2908: v_mul_legacy_f32_e32 v52, v60, v52
  290c: v_mul_legacy_f32_e32 v51, v60, v51
  2910: v_fmac_f32_e32 v62, v63, v49
  2914: v_mul_legacy_f32_e32 v60, v69, v69
  2918: v_fmac_f32_e32 v65, v63, v50
  291c: v_mul_legacy_f32_e32 v63, v64, v64
  2920: v_fmac_f32_e32 v51, v61, v50
  2924: v_fmac_f32_e32 v52, v61, v49
  2928: v_fmac_f32_e32 v60, v62, v62
  292c: v_fma_f32 v49, -v59, v59, 1.0
  2934: v_fmac_f32_e32 v63, v65, v65
  2938: v_fma_f32 v50, v58, 2.0, -1.0
  2940: v_fma_mix_f32 v59, v59, s32, 0 op_sel_hi:[0,1,0]
  2948: v_fmac_f32_e32 v60, v52, v52
  294c: v_fmac_f32_e32 v63, v51, v51
  2950: v_fmac_f32_e64 v49, -v50, v50
  2958: v_fma_mix_f32 v50, v50, s32, 0 op_sel_hi:[0,1,0]
  2960: v_max_f32_e32 v58, v60, v63
  2964: v_max_f32_e32 v49, 0x38d1b717, v49                   ; 0x38d1b717=0.0001f
  296c: v_mul_legacy_f32_e32 v60, v69, v50
  2970: v_mul_legacy_f32_e32 v61, v62, v50
  2974: v_mul_legacy_f32_e32 v50, v52, v50
  2978: v_rsq_f32_e32 v58, v58
  297c: v_sqrt_f32_e32 v49, v49
  2980: v_cmp_class_f32_e64 s[12:13], v58, 0x204
  298c: v_cndmask_b32_e64 v58, v58, 0, s[12:13]
  2994: v_mul_legacy_f32_e32 v49, v49, v53
  2998: s_add_i32 s12, s76, 0x8c
  29a0: s_buffer_load_dword s16, s[8:11], s12
  29a8: v_mul_legacy_f32_e32 v60, v60, v58
  29ac: v_mul_legacy_f32_e32 v62, v58, v64
  29b0: v_max_f32_e32 v49, 0x38d1b717, v49                   ; 0x38d1b717=0.0001f
  29b8: v_mul_legacy_f32_e32 v61, v61, v58
  29bc: v_mul_legacy_f32_e32 v52, v58, v65
  29c0: v_fmac_f32_e32 v60, v59, v62
  29c4: v_mul_legacy_f32_e32 v62, v50, v58
  29c8: v_mul_legacy_f32_e32 v50, v58, v51
  29cc: v_fmac_f32_e32 v61, v59, v52
  29d0: v_mul_legacy_f32_e32 v51, s1, v29
  29d4: v_fmac_f32_e32 v60, v49, v3
  29d8: s_lshl_b32 s1, s37, 5
  29dc: v_fmac_f32_e32 v62, v59, v50
  29e0: v_fmac_f32_e32 v61, v49, v2
  29e4: v_fmac_f32_e32 v51, s0, v26
  29e8: v_mul_legacy_f32_e32 v50, v60, v60
  29ec: s_mov_b32 s0, 0x3b808081                             ; 0x3b808081=0.003921569f
  29f4: v_fmac_f32_e32 v62, v49, v4
  29f8: v_fma_mix_f32 v49, s0, s28, 0 op_sel_hi:[0,1,0]
  2a00: v_fma_mix_f32 v52, s0, s79, 0 op_sel_hi:[0,1,0]
  2a08: v_fmac_f32_e32 v50, v61, v61
  2a0c: v_fma_mix_f32 v58, s0, s29, 0 op_sel_hi:[0,1,0]
  2a14: v_fmac_f32_e64 v51, s2, v33 clamp
  2a1c: s_load_dwordx8 s[8:15], s[6:7], s1
  2a24: v_mul_legacy_f32_e32 v46, v52, v46
  2a28: v_fmac_f32_e32 v50, v62, v62
  2a2c: v_mul_legacy_f32_e32 v45, v49, v45
  2a30: v_add_f32_e64 v48, v51, v51 clamp
  2a38: s_waitcnt lgkmcnt(0)
  2a3c: v_cvt_f32_ubyte0_e32 v52, s16
  2a40: v_cvt_f32_ubyte1_e32 v51, s16
  2a44: v_mul_legacy_f32_e32 v47, v58, v47
  2a48: v_cvt_f32_ubyte2_e32 v49, s16
  2a4c: v_rsq_f32_e32 v63, v50
  2a50: v_mul_legacy_f32_e32 v42, v42, v48
  2a54: v_fmac_f32_e64 v39, -v45, v52
  2a5c: v_mul_legacy_f32_e32 v59, v45, v52
  2a60: v_fmac_f32_e64 v40, -v46, v51
  2a68: v_mul_legacy_f32_e32 v58, v46, v51
  2a6c: v_fmac_f32_e64 v41, -v47, v49
  2a74: v_mul_legacy_f32_e32 v51, v47, v49
  2a78: v_fma_mix_f32 v49, v57, s81, 0 op_sel_hi:[0,1,0]
  2a80: v_fma_mix_f32 v50, v56, s81, 0 op_sel_hi:[0,1,0]
  2a88: v_fma_mix_f32 v52, v42, s81, 0 op_sel_hi:[0,1,0]
  2a90: v_mul_legacy_f32_e32 v45, v42, v38
  2a94: v_fmac_f32_e32 v51, s91, v41
  2a98: v_fmac_f32_e32 v58, s91, v40
  2a9c: v_fmac_f32_e32 v59, s91, v39
  2aa0: v_mul_legacy_f32_e32 v46, v63, v62
  2aa4: v_mul_legacy_f32_e32 v47, v63, v60
  2aa8: v_mul_legacy_f32_e32 v48, v63, v61
  2aac: s_cbranch_vccnz 12                                   ; -> L_2ae0
  2ab0: v_cndmask_b32_e64 v38, 0, -1.0, s[52:53]
  2ab8: s_movk_i32 s16, 0x92
  2abc: s_mov_b32 s17, 0xc00000
  2ac4: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2acc: s_mov_b32 s19, 0
  2ad0: image_sample_l v38, [v44,v43,v38], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2adc: s_branch 10                                          ; -> L_2b08
L_2ae0:
  2ae0: s_movk_i32 s16, 0x92
  2ae4: s_mov_b32 s17, 0xc00000
  2aec: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2af4: s_mov_b32 s19, 0
  2af8: image_sample v38, [v44,v43], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2b04: s_nop 0
L_2b08:
  2b08: s_add_u32 s0, s77, 24
  2b0c: s_waitcnt vmcnt(0)
  2b10: v_sub_f32_e32 v39, 1.0, v38
  2b14: s_buffer_load_dword s0, s[24:27], s0
  2b1c: s_mov_b32 s2, 0x3f733333                             ; 0x3f733333=0.95f
  2b24: s_lshr_b32 s1, s3, 4
  2b28: v_fma_mix_f32 v41, s2, s31, 0 op_sel_hi:[0,1,0]
  2b30: v_fma_mix_f32 v40, v53, s33, 0 op_sel_hi:[0,1,0]
  2b38: v_mul_legacy_f32_e32 v44, v39, v52
  2b3c: v_mov_b32_e32 v38, 1.0
  2b40: v_cmp_le_f32_e32 vcc, s90, v41
  2b44: s_waitcnt lgkmcnt(0)
  2b48: v_fma_mix_f32 v43, s0, s78, 0 op_sel_hi:[1,1,0]
  2b50: s_and_b32 s0, 1, s1
  2b54: s_cmp_eq_u32 s0, 1
  2b58: v_mul_legacy_f32_e32 v42, v43, v42
  2b5c: s_cselect_b64 s[0:1], exec, 0
  2b60: v_fma_f32 v43, -v40, v55, 1.0
  2b68: v_cndmask_b32_e64 v44, v52, v44, s[0:1]
  2b70: s_and_b64 vcc, exec, vcc
  2b74: v_mul_legacy_f32_e32 v52, v42, v39
  2b78: s_cbranch_vccnz 11                                   ; -> L_2ba8
  2b7c: s_nop 0
  2b80: s_mov_b32 s0, 0x3d4cccd0                             ; 0x3d4cccd0=0.05000001f
  2b88: v_fma_mix_f32 v38, s31, 1.0, -v54 op_sel_hi:[1,0,0]
  2b90: v_fma_mix_f32 v39, s0, s31, 0 op_sel_hi:[0,1,0]
  2b98: v_rcp_f32_e32 v39, v39
  2b9c: v_mul_legacy_f32_e64 v38, v38, v39 clamp
  2ba4: s_nop 0
L_2ba8:
  2ba8: s_load_dwordx4 s[0:3], s[4:5], 0x220
  2bb0: s_addk_i32 s76, 0x12c
  2bb4: v_fma_f32 v38, -v38, s89, 1.0
  2bbc: v_fma_f32 v38, -v38, v53, 1.0
  2bc4: v_mul_legacy_f32_e32 v39, s72, v38
  2bc8: s_waitcnt lgkmcnt(0)
  2bcc: s_buffer_load_dwordx2 s[0:1], s[0:3], s76
  2bd4: s_waitcnt lgkmcnt(0)
  2bd8: v_fma_mix_f32 v38, s88, 1.0, -s0 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  2be0: v_fma_mix_f32 v41, s87, 1.0, -s1 op_sel_hi:[0,0,1]
  2be8: v_fma_mix_f32 v40, v39, v38, s0 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  2bf0: v_fma_mix_f32 v38, v39, v41, s1 op_sel_hi:[0,0,1]
  2bf8: s_mov_b64 s[0:1], exec
  2bfc: v_cmpx_lt_f32_e32 0, v40
  2c00: s_cbranch_execz 23                                   ; -> L_2c60
  2c04: s_nop 0
  2c08: v_fma_f32 v41, v39, v36, v31
  2c10: v_fma_f32 v42, v39, v37, v32
  2c18: v_fma_f32 v39, v39, v34, v30
  2c20: v_rcp_f32_e32 v40, v40
  2c24: v_mul_legacy_f32_e32 v41, 0x3f372474, v41            ; 0x3f372474=0.7154f
  2c2c: v_fmac_f32_e32 v41, 0x3e59999a, v42                  ; 0x3e59999a=0.2125f
  2c34: v_fmac_f32_e64 v41, 0x3d93a92a, v39 clamp            ; 0x3d93a92a=0.0721f
  2c40: v_sub_f32_e32 v39, 1.0, v38
  2c44: v_mul_legacy_f32_e64 v40, v40, v41 clamp
  2c4c: v_fmac_f32_e32 v38, v40, v39
  2c50: v_mul_legacy_f32_e32 v59, v38, v59
  2c54: v_mul_legacy_f32_e32 v58, v38, v58
  2c58: v_mul_legacy_f32_e32 v51, v38, v51
  2c5c: s_nop 0
L_2c60:
  2c60: s_mov_b64 exec, s[0:1]
  2c64: v_mov_b32_e32 v53, -1
L_2c68:
  2c68: s_mov_b64 exec, s[34:35]
  2c6c: s_mov_b64 s[0:1], exec
  2c70: v_cmpx_eq_u32_e32 -1, v53
  2c74: s_cbranch_execz -1048                                ; -> L_1c18
  2c78: s_branch -1047                                       ; -> L_1c20
L_2c7c:
  2c7c: v_mul_legacy_f32_e32 v26, v11, v11
  2c80: v_sub_f32_e32 v5, 1.0, v35
  2c84: v_sub_f32_e32 v6, 1.0, v28
  2c88: v_sub_f32_e32 v19, 1.0, v23
  2c8c: v_mov_b32_e32 v18, 0
  2c90: v_fmac_f32_e32 v26, v21, v21
  2c94: v_mul_legacy_f32_e32 v7, v5, v20
  2c98: v_mul_legacy_f32_e32 v5, v6, v20
  2c9c: v_mul_legacy_f32_e32 v6, v19, v20
  2ca0: v_mul_legacy_f32_e32 v17, v27, v20
  2ca4: v_fmac_f32_e32 v26, v10, v10
  2ca8: v_mov_b32_e32 v20, v18
  2cac: v_mov_b32_e32 v19, v18
  2cb0: s_mov_b64 s[0:1], exec
  2cb4: v_cmpx_lt_f32_e32 0x3727c5ac, v26                    ; 0x3727c5ac=1e-05f
  2cbc: v_rsq_f32_e32 v18, v26
  2cc0: v_mul_legacy_f32_e32 v19, v18, v21
  2cc4: v_mul_legacy_f32_e32 v20, v18, v11
  2cc8: v_mul_legacy_f32_e32 v18, v18, v10
  2ccc: s_mov_b64 exec, s[0:1]
  2cd0: v_mul_legacy_f32_e32 v21, v3, v22
  2cd4: v_mov_b32_e32 v10, 0
  2cd8: s_mov_b64 s[0:1], exec
  2cdc: v_fmac_f32_e32 v21, v2, v25
  2ce0: v_mov_b32_e32 v11, v10
  2ce4: v_mov_b32_e32 v26, v10
  2ce8: v_mov_b32_e32 v23, v10
  2cec: v_fmac_f32_e32 v21, v4, v24
  2cf0: v_add_f32_e32 v27, -1.0, v21
  2cf4: v_cmpx_le_f32_e64 0x38d1b717, |v27|                  ; 0x38d1b717=0.0001f
  2d00: s_cbranch_execz 29                                   ; -> L_2d78
  2d04: v_add_f32_e32 v10, 1.0, v21
  2d08: s_mov_b64 s[2:3], exec
  2d0c: v_cmpx_gt_f32_e64 0x38d1b717, |v10|                  ; 0x38d1b717=0.0001f
  2d18: v_cmp_gt_f32_e64 s[6:7], |v4|, |v2|
  2d20: v_cmp_gt_f32_e64 s[8:9], |v4|, |v3|
  2d28: s_and_b64 s[6:7], s[6:7], s[8:9]
  2d2c: v_cndmask_b32_e64 v22, 0, 1.0, s[6:7]
  2d34: v_cndmask_b32_e64 v24, 1.0, 0, s[6:7]
  2d3c: s_xor_b64 s[6:7], s[6:7], -1
  2d40: s_and_saveexec_b64 s[6:7], s[6:7]
  2d44: s_mov_b64 exec, s[6:7]
  2d48: v_mov_b32_e32 v25, 0
  2d4c: s_mov_b64 exec, s[2:3]
  2d50: v_mul_legacy_f32_e32 v11, v22, v4
  2d54: v_mul_legacy_f32_e32 v21, v24, v2
  2d58: v_mul_legacy_f32_e32 v27, v25, v3
  2d5c: v_add_f32_e32 v10, -1.0, v10
  2d60: v_fma_f32 v23, v24, v3, -v11
  2d68: v_fma_f32 v26, v25, v4, -v21
  2d70: v_fma_f32 v11, v22, v2, -v27
L_2d78:
  2d78: s_mov_b64 exec, s[0:1]
  2d7c: v_mul_legacy_f32_e32 v2, v26, v17
  2d80: v_mul_legacy_f32_e32 v4, v23, v17
  2d84: v_fma_f32 v10, v10, v17, 1.0
  2d8c: v_mul_legacy_f32_e32 v22, v11, v17
  2d90: s_load_dwordx4 s[16:19], s[4:5], 0x2e0
  2d98: v_mul_legacy_f32_e32 v21, v2, v2
  2d9c: v_sub_f32_e32 v17, 1.0, v17
  2da0: v_fmac_f32_e32 v21, v4, v4
  2da4: v_fmac_f32_e32 v21, v10, v10
  2da8: v_fmac_f32_e32 v21, v22, v22
  2dac: s_waitcnt lgkmcnt(0)
  2db0: s_buffer_load_dword s4, s[16:19], 0x620
  2db8: v_rsq_f32_e32 v3, v21
  2dbc: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x6c0
  2dc4: v_mul_legacy_f32_e32 v4, v3, v4
  2dc8: v_mul_legacy_f32_e32 v2, v3, v2
  2dcc: v_mul_legacy_f32_e32 v11, v3, v22
  2dd0: v_mul_legacy_f32_e32 v3, v10, v3
  2dd4: v_mul_legacy_f32_e32 v21, v4, v18
  2dd8: v_mul_legacy_f32_e32 v22, v2, v19
  2ddc: v_mul_legacy_f32_e32 v23, v11, v20
  2de0: v_fma_f32 v21, v11, v19, -v21
  2de8: v_fma_f32 v10, v4, v20, -v22
  2df0: v_fma_f32 v22, v2, v18, -v23
  2df8: s_waitcnt lgkmcnt(0)
  2dfc: v_sub_f32_e64 v24, s3, s2
  2e04: v_fmac_f32_e32 v21, v3, v20
  2e08: v_fmac_f32_e32 v10, v3, v18
  2e0c: v_fmac_f32_e32 v22, v3, v19
  2e10: v_rcp_f32_e32 v24, v24
  2e14: v_mul_legacy_f32_e32 v23, v21, v11
  2e18: v_mul_legacy_f32_e32 v3, v10, v4
  2e1c: v_fma_f32 v10, v10, v2, -v23
  2e24: v_fma_f32 v3, v22, v11, -v3
  2e2c: v_mul_legacy_f32_e32 v2, v22, v2
  2e30: v_and_b32_e32 v25, 0x7fffffff, v24
  2e38: v_fmac_f32_e32 v19, 2.0, v10
  2e3c: v_fmac_f32_e32 v20, 2.0, v3
  2e40: v_fma_f32 v11, v21, v4, -v2
  2e48: v_add_f32_e64 v3, |v20|, |v19|
  2e50: v_fmac_f32_e32 v18, 2.0, v11
  2e54: v_add_f32_e64 v2, v3, |v18|
  2e5c: ds_swizzle_b32 v22, v18 offset:swizzle(QUAD_PERM,2,2,2,2)
  2e64: ds_swizzle_b32 v23, v18 offset:swizzle(QUAD_PERM,1,1,1,1)
  2e6c: v_rcp_f32_e32 v21, v2
  2e70: v_mul_legacy_f32_e32 v3, v19, v21
  2e74: v_mul_legacy_f32_e32 v4, v20, v21
  2e78: v_mul_legacy_f32_e64 v10, v18, -v21 clamp
  2e80: ds_swizzle_b32 v18, v18 offset:swizzle(QUAD_PERM,0,0,0,0)
  2e88: v_cmp_le_f32_e64 s[0:1], 0, v3
  2e90: v_cmp_le_f32_e32 vcc, 0, v4
  2e94: v_cndmask_b32_e64 v2, -v10, v10, s[0:1]
  2e9c: v_cndmask_b32_e64 v11, -v10, v10, vcc
  2ea4: s_mov_b32 s0, 0x44fff000                             ; 0x44fff000=2047.5f
  2eac: ds_swizzle_b32 v10, v20 offset:swizzle(QUAD_PERM,2,2,2,2)
  2eb4: v_fmac_f32_e32 v2, v19, v21
  2eb8: v_fmac_f32_e32 v11, v20, v21
  2ebc: ds_swizzle_b32 v21, v19 offset:swizzle(QUAD_PERM,2,2,2,2)
  2ec4: v_fma_f32 v2, 0x44fff000, v2, s0                     ; 0x44fff000=2047.5f
  2ed0: v_fma_f32 v3, 0x44fff000, v11, s0                    ; 0x44fff000=2047.5f
  2edc: ds_swizzle_b32 v11, v20 offset:swizzle(QUAD_PERM,1,1,1,1)
  2ee4: ds_swizzle_b32 v20, v20 offset:swizzle(QUAD_PERM,0,0,0,0)
  2eec: s_waitcnt lgkmcnt(4)
  2ef0: v_sub_f32_e32 v23, v23, v18
  2ef4: v_cvt_u32_f32_e32 v2, v2
  2ef8: v_cvt_u32_f32_e32 v3, v3
  2efc: v_sub_f32_e32 v18, v22, v18
  2f00: v_cmp_class_f32_e64 s[0:1], v24, 0x204
  2f0c: v_add_f32_e64 v22, s4, 1.0
  2f14: v_lshl_or_b32 v3, v3, 12, v2
  2f1c: v_cvt_f32_ubyte0_e32 v2, v2
  2f20: v_cvt_f32_ubyte1_e32 v4, v3
  2f24: v_cvt_f32_ubyte2_e32 v3, v3
  2f28: v_cvt_u32_f32_e32 v2, v2
  2f2c: v_cvt_u32_f32_e32 v4, v4
  2f30: v_cvt_u32_f32_e32 v3, v3
  2f34: s_waitcnt lgkmcnt(0)
  2f38: v_sub_f32_e32 v11, v11, v20
  2f3c: v_sub_f32_e32 v10, v10, v20
  2f40: v_lshl_or_b32 v2, v4, 8, v2
  2f48: ds_swizzle_b32 v4, v19 offset:swizzle(QUAD_PERM,1,1,1,1)
  2f50: ds_swizzle_b32 v19, v19 offset:swizzle(QUAD_PERM,0,0,0,0)
  2f58: v_mul_legacy_f32_e32 v10, v10, v10
  2f5c: v_mul_legacy_f32_e32 v11, v11, v11
  2f60: v_lshl_or_b32 v3, v3, 16, v2
  2f68: v_and_b32_e32 v2, 0xfff, v2
  2f70: v_bfe_u32 v3, v3, 12, 12
  2f78: v_cvt_f32_u32_e32 v2, v2
  2f7c: v_cvt_f32_u32_e32 v3, v3
  2f80: v_fma_f32 v2, 0x3a000801, v2, -1.0                   ; 0x3a000801=0.0004884005f
  2f8c: v_fma_f32 v3, 0x3a000801, v3, -1.0                   ; 0x3a000801=0.0004884005f
  2f98: v_sub_f32_e64 v20, 1.0, |v2|
  2fa0: s_waitcnt lgkmcnt(0)
  2fa4: v_sub_f32_e32 v21, v21, v19
  2fa8: v_sub_f32_e32 v4, v4, v19
  2fac: v_max3_f32 v19, v12, v13, v14
  2fb4: v_cmp_le_f32_e32 vcc, 0, v3
  2fb8: v_sub_f32_e64 v20, v20, |v3|
  2fc0: v_fmac_f32_e32 v10, v21, v21
  2fc4: v_fmac_f32_e32 v11, v4, v4
  2fc8: v_cndmask_b32_e64 v21, v24, v25, s[0:1]
  2fd0: v_subrev_f32_e32 v19, s2, v19
  2fd4: v_max_f32_e64 v4, -v20, -v20 clamp
  2fdc: v_fmac_f32_e32 v10, v18, v18
  2fe0: v_fmac_f32_e32 v11, v23, v23
  2fe4: v_sub_f32_e64 v23, 1.0, v9 clamp
  2fec: v_mul_legacy_f32_e64 v21, v21, v19 clamp
  2ff4: v_cndmask_b32_e64 v18, v4, -v4, vcc
  2ffc: v_cmp_le_f32_e32 vcc, 0, v2
  3000: v_add_f32_e32 v10, v10, v11
  3004: v_mul_legacy_f32_e32 v11, v23, v14
  3008: v_mul_legacy_f32_e32 v19, v23, v12
  300c: v_add_f32_e32 v3, v18, v3
  3010: v_cndmask_b32_e64 v4, v4, -v4, vcc
  3018: v_mul_legacy_f32_e32 v18, v23, v13
  301c: v_fmac_f32_e32 v14, 0xbd2a64c3, v21                  ; 0xbd2a64c3=-0.0416f
  3024: v_fmac_f32_e32 v12, 0xbd2a64c3, v21                  ; 0xbd2a64c3=-0.0416f
  302c: v_fma_f32 v23, 0xbd2a64c3, v21, 1.0                  ; 0xbd2a64c3=-0.0416f
  3038: v_fmac_f32_e32 v13, 0xbd2a64c3, v21                  ; 0xbd2a64c3=-0.0416f
  3040: v_add_f32_e32 v4, v4, v2
  3044: v_mul_legacy_f32_e32 v21, v3, v3
  3048: v_mul_legacy_f32_e32 v10, 0.15915494, v10
  304c: v_fma_f32 v12, v9, -v12, v23
  3054: v_fma_f32 v2, v9, -v13, v23
  305c: v_fmac_f32_e64 v23, -v14, v9
  3064: v_fmac_f32_e32 v21, v4, v4
  3068: v_mul_legacy_f32_e32 v9, v10, v22
  306c: v_sqrt_f32_e32 v12, v12
  3070: v_cmp_eq_u32_e32 vcc, 0, v16
  3074: s_mov_b64 s[0:1], exec
  3078: v_fmac_f32_e32 v21, v20, v20
  307c: v_min_f32_e32 v9, 0x3e3851ec, v9                     ; 0x3e3851ec=0.18f
  3084: v_sqrt_f32_e32 v2, v2
  3088: v_mul_legacy_f32_e32 v20, 0.5, v20
  308c: v_sqrt_f32_e32 v10, v23
  3090: v_sub_f32_e32 v12, 1.0, v12
  3094: v_rsq_f32_e32 v14, v21
  3098: v_sub_f32_e32 v2, 1.0, v2
  309c: v_sqrt_f32_e32 v13, v9
  30a0: v_sub_f32_e32 v9, 1.0, v10
  30a4: v_mul_legacy_f32_e32 v21, 0.5, v14
  30a8: v_sqrt_f32_e32 v10, v2
  30ac: v_add_f32_e32 v2, v13, v8
  30b0: v_sqrt_f32_e32 v9, v9
  30b4: v_cndmask_b32_e32 v8, 0, v17, vcc
  30b8: v_fma_f32 v3, v21, v3, 0.5
  30c0: v_fma_f32 v4, v21, v4, 0.5
  30c8: v_sub_f32_e64 v13, 1.0, v2 clamp
  30d0: v_sqrt_f32_e32 v23, v12
  30d4: v_fma_f32 v2, v20, v14, 0.5
  30dc: v_cmpx_lt_f32_e32 0x3b4d2e1c, v19                    ; 0x3b4d2e1c=0.0031308f
  30e4: s_mov_b32 s2, 0x3f870a3d                             ; 0x3f870a3d=1.055f
  30ec: v_log_f32_e32 v14, v19
  30f0: v_mul_legacy_f32_e32 v14, 0x3ed55555, v14            ; 0x3ed55555=0.4166667f
  30f8: v_exp_f32_e32 v14, v14
  30fc: v_fma_f32 v16, v14, s2, 0xbd6147ae                   ; 0xbd6147ae=-0.055f
  3108: s_andn2_b64 exec, s[0:1], exec
  310c: v_mul_legacy_f32_e32 v16, 0x414eb852, v19            ; 0x414eb852=12.92f
  3114: s_mov_b64 exec, s[0:1]
  3118: s_mov_b64 s[0:1], exec
  311c: v_cmpx_lt_f32_e32 0x3b4d2e1c, v18                    ; 0x3b4d2e1c=0.0031308f
  3124: v_log_f32_e32 v14, v18
  3128: s_mov_b32 s2, 0x3f870a3d                             ; 0x3f870a3d=1.055f
  3130: v_mul_legacy_f32_e32 v14, 0x3ed55555, v14            ; 0x3ed55555=0.4166667f
  3138: v_exp_f32_e32 v14, v14
  313c: v_fma_f32 v14, v14, s2, 0xbd6147ae                   ; 0xbd6147ae=-0.055f
  3148: s_andn2_b64 exec, s[0:1], exec
  314c: v_mul_legacy_f32_e32 v14, 0x414eb852, v18            ; 0x414eb852=12.92f
  3154: s_mov_b64 exec, s[0:1]
  3158: s_mov_b64 s[0:1], exec
  315c: v_cmpx_lt_f32_e32 0x3b4d2e1c, v11                    ; 0x3b4d2e1c=0.0031308f
  3164: v_log_f32_e32 v11, v11
  3168: s_mov_b32 s2, 0x3f870a3d                             ; 0x3f870a3d=1.055f
  3170: v_mul_legacy_f32_e32 v11, 0x3ed55555, v11            ; 0x3ed55555=0.4166667f
  3178: v_exp_f32_e32 v11, v11
  317c: v_fma_f32 v11, v11, s2, 0xbd6147ae                   ; 0xbd6147ae=-0.055f
  3188: s_andn2_b64 exec, s[0:1], exec
  318c: v_mul_legacy_f32_e32 v11, 0x414eb852, v11            ; 0x414eb852=12.92f
  3194: s_mov_b64 exec, s[0:1]
  3198: s_and_saveexec_b64 s[0:1], s[50:51]
  319c: s_cbranch_execz 0x64                                 ; -> L_3330
  31a0: s_load_dwordx8 s[8:15], s[48:49], 0x160
  31a8: s_load_dwordx8 s[0:7], s[48:49], 0x140
  31b0: v_mov_b32_e32 v17, v14
  31b4: v_mov_b32_e32 v18, v11
  31b8: v_mov_b32_e32 v19, v15
  31bc: s_waitcnt lgkmcnt(0)
  31c0: image_store v[16:19], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  31c8: image_load v[14:17], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  31d0: v_nop
  31d4: s_load_dwordx8 s[8:15], s[48:49], 0xe0
  31dc: s_waitcnt vmcnt(0)
  31e0: v_sub_f32_e32 v11, v13, v14
  31e4: v_fmac_f32_e32 v14, v11, v5
  31e8: image_store v[14:17], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  31f0: s_waitcnt lgkmcnt(0)
  31f4: image_load v[16:19], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  31fc: v_nop
  3200: s_load_dwordx8 s[0:7], s[48:49], 0x100
  3208: s_waitcnt vmcnt(0)
  320c: v_sub_f32_e32 v14, v23, v16
  3210: v_sub_f32_e32 v10, v10, v17
  3214: v_sub_f32_e32 v9, v9, v18
  3218: v_fmac_f32_e32 v16, v14, v7
  321c: v_fmac_f32_e32 v17, v10, v7
  3220: v_fmac_f32_e32 v18, v9, v7
  3224: image_store v[16:19], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  322c: s_waitcnt lgkmcnt(0)
  3230: image_load v[9:12], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3238: v_nop
  323c: s_buffer_load_dword s8, s[16:19], 0x134
  3244: s_waitcnt vmcnt(0)
  3248: v_fma_f32 v7, v9, 2.0, -1.0
  3250: v_mul_legacy_f32_e64 v9, 0x40384a12, |v7|            ; 0x40384a12=2.879521f
  325c: v_mul_legacy_f32_e32 v7, v9, v7
  3260: s_waitcnt lgkmcnt(0)
  3264: v_mul_legacy_f32_e64 v9, 0x40384a12, s8              ; 0x40384a12=2.879521f
  3270: v_mul_legacy_f32_e32 v13, s8, v7
  3274: v_rcp_f32_e32 v9, v9
  3278: v_mul_legacy_f32_e32 v8, v13, v8
  327c: v_fma_f32 v7, v7, s8, -v8
  3284: s_load_dwordx8 s[8:15], s[48:49], 0xc0
  328c: v_mul_legacy_f32_e32 v7, v7, v9
  3290: v_sqrt_f32_e64 v8, |v7|
  3298: v_bfi_b32 v7, 0x80000000, v7, v8                     ; 0x80000000=-0f
  32a4: v_fma_f32 v9, v7, 0.5, 0.5 clamp
  32ac: image_store v[9:12], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  32b4: s_waitcnt lgkmcnt(0)
  32b8: image_load v[7:10], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  32c0: v_nop
  32c4: s_load_dwordx8 s[0:7], s[48:49], 0x120
  32cc: v_sub_f32_e32 v11, 1.0, v6
  32d0: s_waitcnt vmcnt(0)
  32d4: v_sub_f32_e32 v4, v4, v7
  32d8: v_sub_f32_e32 v3, v3, v8
  32dc: v_sub_f32_e32 v15, v2, v9
  32e0: v_mul_legacy_f32_e32 v10, v10, v11
  32e4: v_fmac_f32_e32 v7, v4, v6
  32e8: v_fmac_f32_e32 v8, v3, v6
  32ec: v_fmac_f32_e32 v9, v15, v6
  32f0: image_store v[7:10], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  32f8: s_waitcnt lgkmcnt(0)
  32fc: image_load v[6:9], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  3304: v_sub_f32_e32 v10, 1.0, v5
  3308: s_waitcnt vmcnt(0)
  330c: v_fma_f32 v2, v5, -v6, v6
  3314: v_fma_f32 v3, v5, -v7, v7
  331c: v_fma_f32 v4, v5, -v8, v8
  3324: v_mul_legacy_f32_e32 v5, v9, v10
  3328: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_3330:
  3330: s_endpgm
  3334: s_nop 0
L_3338:
  3338: s_branch -3043                                       ; -> L_03b0
  333c: s_endpgm
