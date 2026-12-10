; ============================================================================
; SHADER: smh_gen_16:CS_InterpolateStrands_94d04887_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x2bf0 (10888B, header) | INSNS: 2021 | BAD: 0 | CONST_POOL: 512B
; ----------------------------------------------------------------------------
; USED RESOURCES (6 entries):
;   sampler root=immediate_sampler slot= 4 sgpr=s0  tbl_off=0x000 (  0) reg=  5 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=  4 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x090 (144) reg= 72 stride=176 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a8 (168) reg= 71 stride=336 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x120 (288) reg=  6 stride=1 dw=4
;   cbv  root=constants    slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=79 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=75 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=76 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=77 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=78 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=80 tbl_off=0x038
;   slot= 1 type=constants      sgpr=s5..s8 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s9..s9 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: s_mul_i32 s42, s8, 0x150
  0014: s_load_dwordx4 s[24:27], s[4:5], 0x2a0
  001c: s_add_i32 s0, s42, 0x100
  0024: v_lshl_add_u32 v30, s10, 5, v0
  002c: s_mov_b32 s40, s9
  0030: s_mov_b32 s43, 0
  0034: s_waitcnt lgkmcnt(0)
  0038: s_buffer_load_dwordx2 s[38:39], s[24:27], s0
  0040: s_waitcnt lgkmcnt(0)
  0044: v_cmpx_gt_u32_e32 s39, v30
  0048: s_cbranch_execz 0xa7a                                ; -> L_2a34
  004c: s_add_i32 s0, s42, 0x120
  0054: s_mov_b32 s41, 0
  0058: s_buffer_load_dword s0, s[24:27], s0
  0060: s_load_dwordx4 s[28:31], s[4:5], 0x240
  0068: s_load_dwordx4 s[16:19], s[4:5], 0x480
  0070: s_mov_b32 s34, 0x19660d
  0078: v_rcp_f32_e32 v5, s2
  007c: v_mul_lo_u32 v2, v30, s34
  0084: v_mov_b32_e32 v37, 0
  0088: v_mov_b32_e32 v22, 0
  008c: s_mov_b32 s2, exec_lo
  0090: s_mov_b32 s35, exec_lo
  0094: s_mov_b32 s36, 2
  0098: v_add_nc_u32_e32 v4, 0xf0bbf5d4, v2                  ; 0xf0bbf5d4=f16(-23872,-9688)
  00a0: s_waitcnt lgkmcnt(0)
  00a4: s_lshl_b32 s0, s0, 5
  00a8: s_load_dwordx4 s[20:23], s[40:41], s0
  00b0: s_waitcnt lgkmcnt(0)
  00b4: s_buffer_load_dwordx2 s[6:7], s[20:23], null
  00bc: s_buffer_load_dword s1, s[20:23], 76
  00c4: s_buffer_load_dword s0, s[20:23], 88
  00cc: s_waitcnt lgkmcnt(0)
  00d0: s_and_b32 s3, s0, 0xffff
  00d8: s_add_i32 s0, s42, 88
  00e0: v_cvt_f32_u32_e32 v0, s3
  00e4: s_buffer_load_dword s0, s[24:27], s0
  00ec: v_rcp_iflag_f32_e32 v1, v0
  00f0: s_waitcnt lgkmcnt(0)
  00f4: s_mul_i32 s32, s0, 0xb0
  00fc: s_add_i32 s0, s42, 92
  0104: s_add_i32 s32, s32, 16
  0108: s_buffer_load_dword s33, s[24:27], s0
L_0110:
  0110: s_mul_i32 s0, s43, s34
  0114: s_mov_b32 s37, exec_lo
  0118: s_add_i32 s0, s0, 0x86945bed                         ; 0x86945bed=f16(253.62,-0.00010037)
  0120: s_mul_i32 s8, s0, 0x153e39ce                         ; 0x153e39ce=f16(0.72559,0.0012798)
  0128: v_add_nc_u32_e32 v2, s8, v4
  012c: v_mul_lo_u32 v3, 0x31cd17d1, v2                      ; 0x31cd17d1=f16(0.0019083,0.18127)
  0138: v_lshrrev_b32_e32 v9, 16, v2
  013c: v_add_nc_u32_e32 v3, 0x153e39ce, v3                  ; 0x153e39ce=f16(0.72559,0.0012798)
  0144: v_mul_lo_u32 v6, v3, v2
  014c: v_xor_b32_sdwa v14, v3, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0154: v_add_nc_u32_e32 v6, 0x31cd17d1, v6                  ; 0x31cd17d1=f16(0.0019083,0.18127)
  015c: v_mul_lo_u32 v7, v6, v3
  0164: v_xor_b32_sdwa v6, v6, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  016c: v_add_nc_u32_e32 v7, s0, v7
  0170: v_xor_b32_sdwa v13, v7, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0178: v_mov_b32_e32 v7, 0
  017c: v_mul_lo_u32 v8, v13, v14
  0184: v_xad_u32 v8, v9, v2, v8
  018c: v_cvt_f32_u32_sdwa v2, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0194: v_mul_legacy_f32_e32 v9, v2, v1
  0198: v_trunc_f32_e32 v9, v9
  019c: v_mac_f32_e64 v2, v0, -v9
  01a4: v_cvt_u32_f32_e32 v9, v9
  01a8: v_cmp_ge_f32_e64 vcc_lo, |v2|, v0
  01b0: v_add_co_ci_u32_e32 v2, vcc_lo, 0, v9, vcc_lo
  01b4: v_mul_lo_u32 v2, v2, s3
  01bc: v_sub_nc_u32_sdwa v26, v8, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  01c4: v_lshlrev_b32_sdwa v15, s36, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  01cc: v_add_nc_u32_e32 v2, s7, v15
  01d0: buffer_load_dword v2, v2, s[20:23], 0 offen
  01d8: s_waitcnt vmcnt(0)
  01dc: v_and_b32_e32 v9, 0xfffc, v2
  01e4: v_add_nc_u32_e32 v9, s1, v9
  01e8: buffer_load_dword v10, v9, s[20:23], 0 offen
  01f0: v_mul_lo_u32 v9, v8, v6
  01f8: v_add_nc_u32_e32 v3, v9, v14
  01fc: v_mul_lo_u32 v8, v3, v8
  0204: v_add_nc_u32_e32 v6, v8, v6
  0208: v_lshlrev_b32_e32 v8, 3, v2
  020c: v_mul_lo_u32 v3, v6, v3
  0214: v_and_b32_e32 v11, 24, v8
  0218: v_add_nc_u32_e32 v8, v3, v13
  021c: v_and_b32_e32 v3, 0xffff, v26
  0224: s_waitcnt vmcnt(0)
  0228: v_lshrrev_b32_e32 v9, v11, v10
  022c: v_bfe_u32 v10, v10, v11, 8
  0234: v_cmpx_ne_u32_e32 0, v10
  0238: s_cbranch_execz 33                                   ; -> L_02c0
  023c: s_nop 0
  0240: s_buffer_load_dwordx8 s[8:15], s[28:31], s32
  0248: v_add_nc_u32_e32 v7, -1, v10
  024c: v_add_nc_u32_e32 v9, -1, v9
  0250: v_cmp_gt_u32_e32 vcc_lo, 0x80, v7
  0258: v_bfe_u32 v7, v7, 5, 2
  0260: v_lshlrev_b32_e64 v9, v9, 1
  0268: v_cmp_eq_u32_e64 s0, 1, v7
  0270: s_waitcnt lgkmcnt(0)
  0274: v_mov_b32_e32 v10, s8
  0278: v_mov_b32_e32 v11, s9
  027c: v_mov_b32_e32 v12, s10
  0280: v_mov_b32_e32 v13, s11
  0284: v_cndmask_b32_e32 v10, s12, v10, vcc_lo
  0288: v_cndmask_b32_e32 v11, s13, v11, vcc_lo
  028c: v_cndmask_b32_e32 v12, s14, v12, vcc_lo
  0290: v_cndmask_b32_e64 v10, v10, v11, s0
  0298: v_cndmask_b32_e32 v11, s15, v13, vcc_lo
  029c: v_cmp_eq_u32_e32 vcc_lo, 2, v7
  02a0: v_cndmask_b32_e32 v10, v10, v12, vcc_lo
  02a4: v_cmp_eq_u32_e32 vcc_lo, 3, v7
  02a8: v_cndmask_b32_e32 v7, v10, v11, vcc_lo
  02ac: v_and_b32_e32 v7, v7, v9
  02b0: v_cmp_ne_u32_e32 vcc_lo, 0, v7
  02b4: v_cndmask_b32_e64 v7, 0, -1, vcc_lo
  02bc: s_nop 0
L_02c0:
  02c0: s_mov_b32 exec_lo, s37
  02c4: v_cmp_eq_u32_e32 vcc_lo, -1, v7
  02c8: s_xor_b32 s0, vcc_lo, -1
  02cc: s_and_saveexec_b32 s0, s0
  02d0: s_cbranch_execz 27                                   ; -> L_0340
  02d4: s_nop 0
  02d8: v_add_nc_u32_e32 v9, s6, v15
  02dc: v_and_b32_e32 v8, 0xffffff, v8
  02e4: v_lshrrev_b32_e32 v22, 8, v6
  02e8: s_mov_b32 s8, exec_lo
  02ec: buffer_load_dword v9, v9, s[20:23], 0 offen
  02f4: v_cvt_f32_u32_e32 v8, v8
  02f8: v_mul_legacy_f32_e32 v8, 0x33800000, v8              ; 0x33800000=f16(0,0.23438)
  0300: s_waitcnt vmcnt(0)
  0304: v_cvt_f32_ubyte0_e32 v10, v9
  0308: v_cvt_f32_ubyte1_e32 v9, v9
  030c: s_waitcnt lgkmcnt(0)
  0310: v_fma_mix_f32 v10, v10, s33, 0 op_sel_hi:[0,1,0]
  0318: v_mul_legacy_f32_e32 v37, 0x3a83126f, v9             ; 0x3a83126f=0.001f
  0320: v_mul_legacy_f32_e64 v10, v10, v5 clamp
  0328: v_cmpx_lt_f32_e32 v8, v10
  032c: s_nop 0
  0330: v_mov_b32_e32 v6, 0
  0334: s_andn2_b32 s35, s35, exec_lo
  0338: s_cbranch_scc0 6                                     ; -> L_0354
  033c: s_nop 0
L_0340:
  0340: s_and_b32 exec_lo, s0, s35
  0344: s_add_i32 s43, s43, 1
  0348: s_cmp_gt_u32 s43, 3
  034c: s_cbranch_scc0 -144                                  ; -> L_0110
  0350: v_mov_b32_e32 v6, v7
L_0354:
  0354: s_mov_b32 exec_lo, s2
  0358: s_add_i32 s0, s42, 84
  0360: s_buffer_load_dword s44, s[24:27], s0
  0368: s_add_i32 s0, s42, 0x6c
  0370: s_buffer_load_dword s0, s[24:27], s0
  0378: s_waitcnt lgkmcnt(0)
  037c: s_bfe_u32 s39, s44, 0x80010
  0384: v_mul_lo_u32 v0, v30, s39
  038c: v_lshl_add_u32 v0, v0, 4, s0
  0394: s_mov_b32 s0, exec_lo
  0398: v_cmpx_eq_u32_e32 -1, v6
  039c: s_cbranch_execz 6                                    ; -> L_03b8
  03a0: s_lshl_b32 s1, s39, 4
  03a4: v_mov_b32_e32 v1, 0
  03a8: v_add3_u32 v0, s1, v0, -4
  03b0: buffer_store_dword v1, v0, s[16:19], 0 offen
L_03b8:
  03b8: s_andn2_b32 exec_lo, s0, exec_lo
  03bc: s_cbranch_execz 0x99d                                ; -> L_2a34
  03c0: s_add_i32 s0, s42, 0x11c
  03c8: s_buffer_load_dword s43, s[24:27], s0
  03d0: s_waitcnt lgkmcnt(0)
  03d4: s_lshr_b32 s0, s43, 16
  03d8: v_cvt_f32_f16_e32 v94, s0
  03dc: v_cmp_lt_f32_e32 vcc_lo, 0x3a800000, v94             ; 0x3a800000=0.0009765625f
  03e4: s_and_b32 vcc_lo, exec_lo, vcc_lo
  03e8: s_cbranch_vccz 0x5a9                                 ; -> L_1a90
  03ec: s_buffer_load_dwordx4 s[8:11], s[20:23], 8
  03f4: s_buffer_load_dwordx2 s[36:37], s[20:23], 64
  03fc: s_mov_b32 s1, 6
  0400: s_mov_b32 s0, 3
  0404: v_mul_u32_u24_sdwa v1, s1, v2 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  040c: s_buffer_load_dword s46, s[20:23], 0x80
  0414: v_lshlrev_b32_sdwa v4, s0, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  041c: s_add_i32 s0, s42, 0x128
  0424: s_add_i32 s1, s42, 0xe0
  042c: v_and_b32_e32 v1, 0x7fffc, v1
  0434: s_buffer_load_dword s0, s[24:27], s0
  043c: s_buffer_load_dword s28, s[24:27], s1
  0444: s_add_i32 s1, s42, 0xe4
  044c: s_add_i32 s2, s42, 0xe8
  0454: s_load_dwordx4 s[12:15], s[4:5], 32
  045c: s_mov_b32 s56, 0
  0460: s_mov_b32 s57, 0xc00000
  0468: s_mov_b32 s58, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0470: s_mov_b32 s59, 0
  0474: s_mov_b32 s45, 0x3b808081                            ; 0x3b808081=0.003921569f
  047c: s_waitcnt lgkmcnt(0)
  0480: v_add_nc_u32_e32 v5, s8, v15
  0484: v_add_nc_u32_e32 v1, s36, v1
  0488: v_add_nc_u32_e32 v6, s11, v4
  048c: v_add_nc_u32_e32 v4, s10, v4
  0490: s_buffer_load_dword s10, s[24:27], s1
  0498: s_buffer_load_dword s11, s[24:27], s2
  04a0: buffer_load_dwordx2 v[8:9], v1, s[20:23], 0 offen
  04a8: buffer_load_dword v7, v5, s[20:23], 0 offen
  04b0: buffer_load_dwordx2 v[16:17], v4, s[20:23], 0 offen
  04b8: buffer_load_dwordx2 v[18:19], v6, s[20:23], 0 offen
  04c0: s_lshl_b32 s0, s0, 5
  04c4: v_and_b32_e32 v1, 1, v2
  04c8: s_load_dwordx8 s[0:7], s[40:41], s0
  04d0: s_mov_b32 s29, 29
  04d4: s_lshl_b32 s28, s28, 5
  04d8: v_mul_u32_u24_sdwa v4, s29, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  04e0: v_cmp_eq_u32_e32 vcc_lo, 1, v1
  04e4: s_load_dwordx4 s[28:31], s[40:41], s28
  04ec: v_mov_b32_e32 v1, 0
  04f0: v_fma_mix_f32 v12, v94, 1.0, -s43 op_sel_hi:[0,0,1]
  04f8: s_mul_i32 s40, s46, 0xa0c39
  0500: s_mulk_i32 s46, 0x37d9
  0504: s_and_b32 s36, s44, 0xff
  050c: v_and_b32_e32 v45, 0xffff, v2
  0514: v_mad_u32_u24 v13, v3, 37, s40
  051c: v_add3_u32 v14, v4, s46, v22
  0524: v_mul_u32_u24_sdwa v10, s36, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  052c: v_mul_u32_u24_sdwa v11, s39, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  0534: v_mov_b32_e32 v2, v1
  0538: v_mov_b32_e32 v4, v1
  053c: v_mov_b32_e32 v3, v1
  0540: v_mov_b32_e32 v5, v1
  0544: v_mov_b32_e32 v6, v1
  0548: s_waitcnt vmcnt(3)
  054c: v_lshrrev_b32_e32 v33, 16, v8
  0550: s_waitcnt vmcnt(2)
  0554: v_cvt_f32_f16_e32 v23, v7
  0558: v_cvt_f32_f16_sdwa v24, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0560: s_waitcnt vmcnt(0)
  0564: v_cvt_f32_ubyte0_e32 v21, v18
  0568: v_cvt_f32_ubyte1_e32 v20, v18
  056c: v_cvt_f32_ubyte2_e32 v27, v18
  0570: v_cvt_f32_ubyte3_e32 v18, v18
  0574: s_waitcnt lgkmcnt(0)
  0578: image_sample_lz v43, v[23:24], s[0:7], s[56:59] dmask:0x2 dim:SQ_RSRC_IMG_2D
  0580: v_cvt_f32_ubyte0_e32 v28, v19
  0584: v_add_f32_e32 v34, v20, v21
  0588: v_cvt_f32_ubyte1_e32 v29, v19
  058c: v_cvt_f32_ubyte2_e32 v31, v19
  0590: v_cvt_f32_ubyte3_e32 v38, v19
  0594: v_and_b32_e32 v24, 0xffff, v8
  059c: v_add_f32_e32 v7, v34, v27
  05a0: v_mul_legacy_f32_e32 v39, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  05a8: v_mul_legacy_f32_e32 v19, 0x3b808081, v21            ; 0x3b808081=0.003921569f
  05b0: v_mul_legacy_f32_e32 v20, 0x3b808081, v20            ; 0x3b808081=0.003921569f
  05b8: v_cndmask_b32_e32 v25, v24, v33, vcc_lo
  05bc: v_add_f32_e32 v7, v7, v18
  05c0: v_mul_legacy_f32_e32 v27, 0x3b808081, v18            ; 0x3b808081=0.003921569f
  05c8: v_mul_legacy_f32_e32 v36, 0x3b808081, v38            ; 0x3b808081=0.003921569f
  05d0: v_mov_b32_e32 v8, v1
  05d4: s_mov_b32 s3, 0
  05d8: v_add_f32_e32 v7, v7, v28
  05dc: v_mul_legacy_f32_e32 v28, 0x3b808081, v28            ; 0x3b808081=0.003921569f
  05e4: v_add_f32_e32 v34, v7, v29
  05e8: v_add_f32_e32 v7, v34, v31
  05ec: v_and_b32_e32 v34, 0xffff, v9
  05f4: v_lshrrev_b32_e32 v9, 16, v9
  05f8: v_add_f32_e32 v23, v7, v38
  05fc: v_mov_b32_e32 v7, v1
  0600: v_cndmask_b32_e32 v24, v34, v9, vcc_lo
  0604: v_mov_b32_e32 v9, v1
  0608: v_fma_f32 v35, v23, s45, 0x358637bd                  ; 0x358637bd=1e-06f
  0614: v_cndmask_b32_e32 v23, v33, v34, vcc_lo
  0618: v_mul_legacy_f32_e32 v34, 0x3b808081, v29            ; 0x3b808081=0.003921569f
  0620: v_rcp_f32_e32 v33, v35
  0624: v_mul_legacy_f32_e32 v35, 0x3b808081, v31            ; 0x3b808081=0.003921569f
  062c: v_mul_legacy_f32_e32 v29, v19, v33
  0630: v_mul_legacy_f32_e32 v18, v20, v33
  0634: v_mul_legacy_f32_e32 v20, v27, v33
  0638: v_mul_legacy_f32_e32 v31, v28, v33
  063c: v_mul_legacy_f32_e32 v19, v39, v33
  0640: v_mul_legacy_f32_e32 v21, v34, v33
  0644: v_mul_legacy_f32_e32 v27, v35, v33
  0648: v_mul_legacy_f32_e32 v28, v36, v33
  064c: s_waitcnt vmcnt(0)
  0650: v_mul_legacy_f32_e32 v12, v43, v12
  0654: s_nop 0
L_0658:
  0658: s_lshl_b32 s0, s3, 3
  065c: s_add_i32 s2, s3, 1
  0660: v_bfe_u32 v32, v16, s0, 8
  0668: v_bfe_u32 v33, v17, s0, 8
  0670: s_cmp_eq_u32 s2, 2
  0674: s_cselect_b32 s1, exec_lo, 0
  0678: v_add_nc_u32_e32 v32, s10, v32
  067c: v_add_nc_u32_e32 v33, s10, v33
  0680: s_cmp_eq_u32 s2, 3
  0684: s_cselect_b32 s0, exec_lo, 0
  0688: buffer_load_format_x v32, v32, s[28:31], 0 idxen
  0690: buffer_load_format_x v35, v33, s[28:31], 0 idxen
  0698: s_lshl_b32 s2, s2, 3
  069c: s_add_i32 s3, s3, 2
  06a0: v_bfe_u32 v33, v16, s2, 8
  06a8: s_cmp_eq_u32 s3, 3
  06ac: v_add_nc_u32_e32 v33, s10, v33
  06b0: buffer_load_format_x v36, v33, s[28:31], 0 idxen
  06b8: v_bfe_u32 v33, v17, s2, 8
  06c0: v_add_nc_u32_e32 v38, s10, v33
  06c4: s_waitcnt vmcnt(2)
  06c8: v_and_b32_e32 v32, 0xfff, v32
  06d0: s_waitcnt vmcnt(1)
  06d4: v_and_b32_e32 v35, 0xfff, v35
  06dc: v_add_nc_u32_e32 v41, s11, v32
  06e0: v_add_nc_u32_e32 v35, s11, v35
  06e4: buffer_load_dwordx3 v[32:34], v41, s[12:15], 0 idxen
  06ec: buffer_load_format_x v44, v38, s[28:31], 0 idxen
  06f4: buffer_load_dwordx3 v[38:40], v41, s[12:15], 0 idxen offset:16
  06fc: buffer_load_dwordx3 v[41:43], v41, s[12:15], 0 idxen offset:32
  0704: buffer_load_dwordx3 v[46:48], v35, s[12:15], 0 idxen
  070c: s_waitcnt vmcnt(5)
  0710: v_and_b32_e32 v36, 0xfff, v36
  0718: buffer_load_dwordx3 v[49:51], v35, s[12:15], 0 idxen offset:16
  0720: buffer_load_dwordx3 v[52:54], v35, s[12:15], 0 idxen offset:32
  0728: v_add_nc_u32_e32 v36, s11, v36
  072c: buffer_load_dwordx3 v[55:57], v36, s[12:15], 0 idxen
  0734: s_waitcnt vmcnt(7)
  0738: v_fmac_f32_e32 v9, v32, v29
  073c: s_waitcnt vmcnt(6)
  0740: v_and_b32_e32 v35, 0xfff, v44
  0748: v_fmac_f32_e32 v8, v33, v29
  074c: v_fmac_f32_e32 v7, v34, v29
  0750: s_waitcnt vmcnt(5)
  0754: v_fmac_f32_e32 v6, v38, v29
  0758: v_fmac_f32_e32 v5, v39, v29
  075c: v_fmac_f32_e32 v3, v40, v29
  0760: v_add_nc_u32_e32 v35, s11, v35
  0764: buffer_load_dwordx3 v[32:34], v36, s[12:15], 0 idxen offset:16
  076c: buffer_load_dwordx3 v[38:40], v36, s[12:15], 0 idxen offset:32
  0774: s_waitcnt vmcnt(6)
  0778: v_fmac_f32_e32 v4, v41, v29
  077c: v_fmac_f32_e32 v2, v42, v29
  0780: v_fmac_f32_e32 v1, v43, v29
  0784: buffer_load_dwordx3 v[58:60], v35, s[12:15], 0 idxen
  078c: s_waitcnt vmcnt(6)
  0790: v_fmac_f32_e32 v9, v46, v31
  0794: buffer_load_dwordx3 v[41:43], v35, s[12:15], 0 idxen offset:16
  079c: v_fmac_f32_e32 v8, v47, v31
  07a0: v_fmac_f32_e32 v7, v48, v31
  07a4: buffer_load_dwordx3 v[46:48], v35, s[12:15], 0 idxen offset:32
  07ac: v_cndmask_b32_e64 v29, v18, v19, s1
  07b4: v_cndmask_b32_e64 v35, v21, v27, s1
  07bc: s_waitcnt vmcnt(7)
  07c0: v_fmac_f32_e32 v6, v49, v31
  07c4: v_fmac_f32_e32 v5, v50, v31
  07c8: v_fmac_f32_e32 v3, v51, v31
  07cc: v_cndmask_b32_e64 v36, v29, v20, s0
  07d4: s_waitcnt vmcnt(6)
  07d8: v_fmac_f32_e32 v4, v52, v31
  07dc: v_fmac_f32_e32 v2, v53, v31
  07e0: v_fmac_f32_e32 v1, v54, v31
  07e4: v_cndmask_b32_e64 v35, v35, v28, s0
  07ec: s_waitcnt vmcnt(5)
  07f0: v_fmac_f32_e32 v9, v55, v36
  07f4: v_fmac_f32_e32 v8, v56, v36
  07f8: v_fmac_f32_e32 v7, v57, v36
  07fc: s_cselect_b32 s1, exec_lo, 0
  0800: s_cmp_eq_u32 s3, 4
  0804: v_cndmask_b32_e64 v29, v19, v20, s1
  080c: v_cndmask_b32_e64 v31, v27, v28, s1
  0814: s_waitcnt vmcnt(4)
  0818: v_fmac_f32_e32 v6, v32, v36
  081c: v_fmac_f32_e32 v5, v33, v36
  0820: v_fmac_f32_e32 v3, v34, v36
  0824: s_waitcnt vmcnt(3)
  0828: v_fmac_f32_e32 v4, v38, v36
  082c: v_fmac_f32_e32 v2, v39, v36
  0830: v_fmac_f32_e32 v1, v40, v36
  0834: s_waitcnt vmcnt(2)
  0838: v_fmac_f32_e32 v9, v58, v35
  083c: v_fmac_f32_e32 v8, v59, v35
  0840: v_fmac_f32_e32 v7, v60, v35
  0844: s_waitcnt vmcnt(1)
  0848: v_fmac_f32_e32 v6, v41, v35
  084c: v_fmac_f32_e32 v5, v42, v35
  0850: v_fmac_f32_e32 v3, v43, v35
  0854: s_waitcnt vmcnt(0)
  0858: v_fmac_f32_e32 v4, v46, v35
  085c: v_fmac_f32_e32 v2, v47, v35
  0860: v_fmac_f32_e32 v1, v48, v35
  0864: s_cbranch_scc0 -132                                  ; -> L_0658
  0868: s_buffer_load_dword s0, s[20:23], 40
  0870: s_buffer_load_dword s1, s[20:23], 48
  0878: s_mov_b32 s4, 1
  087c: v_mul_u32_u24_e32 v16, s36, v25
  0880: v_lshlrev_b32_sdwa v17, s4, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  0888: v_cvt_f32_ubyte0_e32 v19, s39
  088c: v_mul_u32_u24_e32 v18, s36, v23
  0890: v_mul_u32_u24_e32 v28, s36, v24
  0894: v_add_nc_u32_e32 v20, s9, v15
  0898: v_and_b32_e32 v27, 0x1fffc, v17
  08a0: v_add_f32_e32 v95, -1.0, v19
  08a4: s_buffer_load_dwordx2 s[2:3], s[20:23], 80
  08ac: v_lshl_add_u32 v21, v16, 3, s37
  08b4: v_lshl_add_u32 v16, v18, 3, s37
  08bc: v_lshl_add_u32 v19, v28, 3, s37
  08c4: v_cvt_f32_ubyte0_e32 v18, s36
  08c8: s_mov_b32 s7, 0x2c9277b5                             ; 0x2c9277b5=f16(31568,0.071411)
  08d0: buffer_load_dwordx2 v[16:17], v16, s[20:23], 0 offen
  08d8: v_mul_lo_u32 v14, v14, s7
  08e0: s_waitcnt lgkmcnt(0)
  08e4: v_add_nc_u32_e32 v28, s0, v15
  08e8: v_add_nc_u32_e32 v27, s1, v27
  08ec: v_add_f32_e32 v18, -1.0, v18
  08f0: v_rcp_f32_e32 v29, v95
  08f4: v_mul_lo_u32 v13, 0xfa6dc5f9, v13                    ; 0xfa6dc5f9=f16(-5.9727,-52640)
  0900: s_mov_b32 s6, 0x108ef2d9                             ; 0x108ef2d9=f16(-14024,0.00055599)
  0908: buffer_load_dword v33, v27, s[20:23], 0 offen
  0910: buffer_load_dword v34, v20, s[20:23], 0 offen
  0918: buffer_load_dword v35, v28, s[20:23], 0 offen
  0920: buffer_load_dwordx2 v[20:21], v21, s[20:23], 0 offen
  0928: v_readfirstlane_b32 s28, v18
  092c: v_add_nc_u32_e32 v14, 0xac564b05, v14                ; 0xac564b05=f16(14.039,-0.067749)
  0934: buffer_load_dwordx2 v[18:19], v19, s[20:23], 0 offen
  093c: v_add_nc_u32_e32 v13, 0x4712a88e, v13                ; 0x4712a88e=37544.55f
  0944: v_lshl_add_u32 v27, v10, 3, s37
  094c: v_fma_f32 v29, s28, v29, 0.5
  0954: v_mul_lo_u32 v31, v14, s7
  095c: v_lshrrev_b32_e32 v32, 28, v14
  0960: s_getpc_b64 s[0:1]
  0964: s_add_u32 s0, s0, 0x2128
  096c: s_addc_u32 s1, s1, 0
  0970: buffer_load_dwordx2 v[27:28], v27, s[20:23], 0 offen
  0978: v_cvt_u32_f32_e32 v29, v29
  097c: v_mul_lo_u32 v40, v13, s7
  0984: v_add_nc_u32_e32 v32, 4, v32
  0988: v_mul_legacy_f32_e32 v36, v8, v8
  098c: v_add_nc_u32_e32 v39, 0xac564b05, v31                ; 0xac564b05=f16(14.039,-0.067749)
  0994: v_add_nc_u32_e32 v29, v29, v10
  0998: v_lshrrev_b32_e32 v31, 28, v13
  099c: v_lshrrev_b32_e32 v41, v32, v14
  09a0: v_mul_legacy_f32_e32 v38, v5, v5
  09a4: v_lshrrev_b32_e32 v32, 28, v39
  09a8: v_lshl_add_u32 v29, v29, 3, s37
  09b0: v_add_nc_u32_e32 v43, 4, v31
  09b4: v_mul_lo_u32 v42, v39, s7
  09bc: v_xor_b32_e32 v14, v41, v14
  09c0: v_add_nc_u32_e32 v44, 4, v32
  09c4: buffer_load_dwordx2 v[31:32], v29, s[20:23], 0 offen
  09cc: v_add_nc_u32_e32 v29, 0xac564b05, v40                ; 0xac564b05=f16(14.039,-0.067749)
  09d4: v_lshrrev_b32_e32 v40, v43, v13
  09d8: v_fmac_f32_e32 v36, v9, v9
  09dc: v_lshrrev_b32_e32 v43, v44, v39
  09e0: v_fmac_f32_e32 v38, v6, v6
  09e4: v_lshrrev_b32_e32 v46, 28, v29
  09e8: v_xor_b32_e32 v13, v40, v13
  09ec: v_add_nc_u32_e32 v42, 0xac564b05, v42                ; 0xac564b05=f16(14.039,-0.067749)
  09f4: v_xor_b32_e32 v39, v43, v39
  09f8: v_fmac_f32_e32 v36, v7, v7
  09fc: v_add_nc_u32_e32 v43, 4, v46
  0a00: v_mul_lo_u32 v13, v13, s6
  0a08: v_fmac_f32_e32 v38, v3, v3
  0a0c: v_mul_lo_u32 v39, v39, s6
  0a14: s_buffer_load_dwordx2 s[4:5], s[20:23], 0x64
  0a1c: v_lshrrev_b32_e32 v46, v43, v29
  0a20: v_mul_lo_u32 v14, v14, s6
  0a28: v_add_f32_e32 v36, v38, v36
  0a2c: s_mov_b32 s9, 4
  0a30: v_lshrrev_b32_e32 v43, 22, v13
  0a34: v_and_b32_e32 v13, 0xffffff, v13
  0a3c: v_lshrrev_b32_e32 v41, 22, v39
  0a40: v_xor_b32_e32 v29, v46, v29
  0a44: v_lshrrev_b32_e32 v46, 28, v42
  0a48: v_mul_legacy_f32_e32 v47, v2, v2
  0a4c: v_xor_b32_e32 v13, v43, v13
  0a50: v_xor_b32_e32 v39, v41, v39
  0a54: v_fma_mix_f32 v43, v12, 1.0, s43 op_sel_hi:[0,0,1]
  0a5c: v_add_nc_u32_e32 v38, 4, v46
  0a60: v_lshlrev_b32_sdwa v40, s9, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  0a68: v_cvt_f32_u32_e32 v13, v13
  0a6c: v_and_b32_e32 v39, 63, v39
  0a70: v_mul_lo_u32 v29, v29, s6
  0a78: v_lshrrev_b32_e32 v44, 22, v14
  0a7c: v_and_b32_e32 v14, 0xffffff, v14
  0a84: v_fmac_f32_e32 v47, v4, v4
  0a88: v_lshlrev_b32_e32 v12, 3, v39
  0a8c: v_mul_legacy_f32_e32 v39, 0x33800000, v13            ; 0x33800000=f16(0,0.23438)
  0a94: v_and_b32_e32 v40, 16, v40
  0a98: v_xor_b32_e32 v14, v44, v14
  0a9c: v_fmac_f32_e32 v47, v1, v1
  0aa0: v_add_co_u32 v12, s7, v12, s0
  0aa8: s_waitcnt lgkmcnt(0)
  0aac: v_fma_mix_f32 v41, 1.0, 1.0, -s4 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0ab4: v_add_co_ci_u32_e64 v13, s7, 0, s1, s7
  0abc: s_add_i32 s7, s42, 0x114
  0ac4: v_cvt_f32_u32_e32 v14, v14
  0ac8: v_add_f32_e32 v36, v36, v47
  0acc: v_lshrrev_b32_e32 v46, 22, v29
  0ad0: global_load_dwordx2 v[53:54], v[12:13], off
  0ad8: v_lshrrev_b32_e32 v13, v38, v42
  0adc: v_fma_mix_f32 v38, v39, v41, s4 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0ae4: v_fma_mix_f32 v41, 1.0, 1.0, -s5 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0aec: v_mul_legacy_f32_e32 v14, 0x33800000, v14            ; 0x33800000=f16(0,0.23438)
  0af4: v_and_b32_e32 v29, 0xffffff, v29
  0afc: v_xor_b32_e32 v13, v13, v42
  0b00: s_and_b32 s3, s3, 0xff
  0b08: v_mul_legacy_f32_e32 v36, 0x3eaaaaab, v36            ; 0x3eaaaaab=0.3333333f
  0b10: v_fma_mix_f32 v14, v14, v41, s5 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0b18: v_xor_b32_e32 v29, v46, v29
  0b1c: v_mul_lo_u32 v13, v13, s6
  0b24: s_buffer_load_dword s6, s[24:27], s7
  0b2c: v_sqrt_f32_e32 v36, v36
  0b30: v_cvt_f32_u32_e32 v29, v29
  0b34: v_lshrrev_b32_e32 v42, 22, v13
  0b38: v_and_b32_e32 v13, 0xffffff, v13
  0b40: v_mul_legacy_f32_e32 v12, 0x33800000, v29            ; 0x33800000=f16(0,0.23438)
  0b48: v_cvt_f32_ubyte0_e32 v29, s3
  0b4c: v_xor_b32_e32 v13, v42, v13
  0b50: v_rcp_iflag_f32_e32 v39, v29
  0b54: v_cvt_f32_u32_e32 v13, v13
  0b58: s_waitcnt lgkmcnt(0)
  0b5c: v_cvt_f32_ubyte0_e32 v41, s6
  0b60: v_cvt_f32_ubyte1_e32 v42, s6
  0b64: v_mul_legacy_f32_e32 v13, 0x33800000, v13            ; 0x33800000=f16(0,0.23438)
  0b6c: v_mul_legacy_f32_e32 v41, 0x3b808081, v41            ; 0x3b808081=0.003921569f
  0b74: v_mul_legacy_f32_e32 v42, 0x3b808081, v42            ; 0x3b808081=0.003921569f
  0b7c: v_readfirstlane_b32 s13, v41
  0b80: v_readfirstlane_b32 s14, v42
  0b84: s_waitcnt vmcnt(7)
  0b88: v_lshrrev_b32_e32 v33, v40, v33
  0b8c: s_waitcnt vmcnt(6)
  0b90: v_cvt_f32_ubyte0_e32 v42, v34
  0b94: s_waitcnt vmcnt(5)
  0b98: v_cvt_f32_ubyte0_e32 v46, v35
  0b9c: s_waitcnt vmcnt(4)
  0ba0: v_fma_mix_f32 v40, v16, 1.0, -v20 op_sel:[1,0,1] op_sel_hi:[1,0,1]
  0ba8: v_fma_mix_f32 v16, v16, 1.0, -v20 op_sel_hi:[1,0,1]
  0bb0: v_fma_mix_f32 v17, v17, 1.0, -v21 op_sel_hi:[1,0,1]
  0bb8: s_waitcnt vmcnt(3)
  0bbc: v_fma_mix_f32 v48, v18, 1.0, -v20 op_sel_hi:[1,0,1]
  0bc4: v_fma_mix_f32 v18, v18, 1.0, -v20 op_sel:[1,0,1] op_sel_hi:[1,0,1]
  0bcc: v_mul_legacy_f32_e32 v47, v40, v40
  0bd0: v_fma_mix_f32 v19, v19, 1.0, -v21 op_sel_hi:[1,0,1]
  0bd8: v_mul_legacy_f32_e32 v46, 0x3b808081, v46            ; 0x3b808081=0.003921569f
  0be0: v_cvt_f32_f16_e32 v20, v33
  0be4: v_mul_legacy_f32_e32 v21, 0x3b808081, v42            ; 0x3b808081=0.003921569f
  0bec: v_fmac_f32_e32 v47, v16, v16
  0bf0: v_cvt_f32_ubyte1_e32 v44, v34
  0bf4: v_cmp_nlt_f32_e32 vcc_lo, v12, v46
  0bf8: v_cvt_f32_ubyte2_e32 v34, v34
  0bfc: v_fmac_f32_e32 v47, v17, v17
  0c00: v_mul_legacy_f32_e32 v44, 0x3b808081, v44            ; 0x3b808081=0.003921569f
  0c08: v_rsq_f32_e32 v41, v47
  0c0c: v_cvt_f32_ubyte1_e32 v47, v35
  0c10: v_cvt_f32_ubyte2_e32 v35, v35
  0c14: v_mul_legacy_f32_e32 v42, 0x3b808081, v47            ; 0x3b808081=0.003921569f
  0c1c: v_mul_legacy_f32_e32 v35, 0x3b808081, v35            ; 0x3b808081=0.003921569f
  0c24: s_waitcnt vmcnt(1)
  0c28: v_fma_mix_f32 v28, v32, 1.0, -v28 op_sel_hi:[1,0,1]
  0c30: v_mul_legacy_f32_e32 v56, v41, v40
  0c34: v_mul_legacy_f32_e32 v57, v41, v16
  0c38: v_mul_legacy_f32_e32 v59, v41, v17
  0c3c: v_min_f32_e32 v17, v20, v43
  0c40: v_fma_mix_f32 v20, v31, 1.0, -v27 op_sel_hi:[1,0,1]
  0c48: v_mul_legacy_f32_e32 v16, v18, v56
  0c4c: v_cndmask_b32_e64 v40, 0, 1, vcc_lo
  0c54: v_cmp_nlt_f32_e32 vcc_lo, v12, v42
  0c58: v_fma_mix_f32 v27, v31, 1.0, -v27 op_sel:[1,0,1] op_sel_hi:[1,0,1]
  0c60: v_mul_legacy_f32_e32 v41, v20, v20
  0c64: v_fmac_f32_e32 v16, v48, v57
  0c68: v_fma_f32 v38, v17, v38, -v17
  0c70: v_cndmask_b32_e64 v42, 0, 1, vcc_lo
  0c78: v_cmp_nlt_f32_e32 vcc_lo, v12, v35
  0c7c: v_fmac_f32_e32 v41, v27, v27
  0c80: v_fmac_f32_e32 v16, v19, v59
  0c84: v_fma_mix_f32 v43, v38, s4, v17 op_sel_hi:[0,1,0]
  0c8c: v_mul_legacy_f32_e32 v12, 0x3b808081, v34            ; 0x3b808081=0.003921569f
  0c94: v_add_co_ci_u32_e32 v35, vcc_lo, v42, v40, vcc_lo
  0c98: v_fmac_f32_e32 v41, v28, v28
  0c9c: v_fmac_f32_e64 v18, -v16, v56
  0ca4: v_fmac_f32_e64 v48, -v16, v57
  0cac: v_fmac_f32_e64 v19, -v16, v59
  0cb4: v_cmp_nlt_f32_e32 vcc_lo, v13, v21
  0cb8: v_cvt_f32_ubyte0_e32 v38, v35
  0cbc: v_mul_legacy_f32_e32 v46, v18, v18
  0cc0: v_sqrt_f32_e32 v34, v41
  0cc4: v_mul_legacy_f32_e32 v55, v43, v36
  0cc8: v_cndmask_b32_e64 v21, 0, 1, vcc_lo
  0cd0: v_mul_legacy_f32_e32 v16, v38, v39
  0cd4: v_fmac_f32_e32 v46, v48, v48
  0cd8: v_cmp_nlt_f32_e32 vcc_lo, v13, v44
  0cdc: v_fma_f32 v14, v55, v14, -v55
  0ce4: v_cvt_f32_f16_e32 v43, v31
  0ce8: v_trunc_f32_e32 v16, v16
  0cec: v_fmac_f32_e32 v46, v19, v19
  0cf0: v_cndmask_b32_e64 v39, 0, 1, vcc_lo
  0cf8: v_cmp_nlt_f32_e32 vcc_lo, v13, v12
  0cfc: v_max_f32_e32 v47, 0x34000000, v34                   ; 0x34000000=1.192093e-07f
  0d04: v_fma_mix_f32 v12, v14, s5, v55 op_sel_hi:[0,1,0]
  0d0c: v_rsq_f32_e32 v33, v46
  0d10: v_cvt_u32_f32_e32 v14, v16
  0d14: v_add_co_ci_u32_e32 v46, vcc_lo, v39, v21, vcc_lo
  0d18: v_mad_f32 v39, -v16, v29, v38
  0d20: v_max_f32_e32 v38, 0, v12
  0d24: v_rcp_f32_e32 v13, v47
  0d28: v_cvt_f32_f16_sdwa v44, v31 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0d30: v_cvt_f32_f16_e32 v42, v32
  0d34: v_cmp_ge_f32_e64 vcc_lo, |v39|, v29
  0d3c: v_mul_legacy_f32_e32 v72, v48, v33
  0d40: v_mul_legacy_f32_e32 v73, v19, v33
  0d44: v_mul_legacy_f32_e32 v74, v18, v33
  0d48: v_add_co_ci_u32_e32 v17, vcc_lo, 0, v14, vcc_lo
  0d4c: v_mul_legacy_f32_e32 v16, v72, v59
  0d50: v_mul_legacy_f32_e32 v14, v13, v27
  0d54: v_mul_legacy_f32_e32 v21, v73, v56
  0d58: v_mul_legacy_f32_e32 v27, v74, v57
  0d5c: v_mul_legacy_f32_e32 v18, v13, v20
  0d60: v_fma_f32 v75, v73, v57, -v16
  0d68: v_mul_legacy_f32_e32 v16, v13, v28
  0d6c: v_min_f32_e32 v13, v47, v38
  0d70: v_fma_f32 v76, v74, v59, -v21
  0d78: v_mul_lo_u32 v17, v17, s3
  0d80: v_mul_legacy_f32_e32 v19, v75, v14
  0d84: v_fma_f32 v77, v72, v56, -v27
  0d8c: v_cmp_lt_f32_e32 vcc_lo, 0x3a800000, v13             ; 0x3a800000=0.0009765625f
  0d94: s_mov_b32 s3, exec_lo
  0d98: v_fmac_f32_e32 v19, v76, v18
  0d9c: v_sub_nc_u32_e32 v47, v35, v17
  0da0: v_cndmask_b32_e32 v13, 0, v13, vcc_lo
  0da4: v_fmac_f32_e32 v19, v77, v16
  0da8: v_cmpx_gt_f32_e32 0, v19
  0dac: v_sub_f32_e32 v72, 0, v72
  0db0: v_sub_f32_e32 v74, 0, v74
  0db4: v_sub_f32_e32 v73, 0, v73
  0db8: v_sub_f32_e32 v76, 0, v76
  0dbc: v_sub_f32_e32 v75, 0, v75
  0dc0: v_sub_f32_e32 v77, 0, v77
  0dc4: s_mov_b32 exec_lo, s3
  0dc8: s_add_i32 s3, s42, 0xfc
  0dd0: s_add_i32 s4, s42, 0x64
  0dd8: s_buffer_load_dword s12, s[24:27], s3
  0de0: s_lshl_b32 s3, s39, 4
  0de4: s_buffer_load_dword s9, s[24:27], s4
  0dec: s_add_i32 s4, s42, 96
  0df4: s_add_i32 s15, s42, 0x68
  0dfc: s_buffer_load_dword s10, s[24:27], s4
  0e04: s_buffer_load_dword s11, s[24:27], s15
  0e0c: s_movk_i32 s4, 0x7fff
  0e10: s_waitcnt lgkmcnt(0)
  0e14: v_mad_u32_u24 v17, s3, v23, s12
  0e1c: v_mad_u32_u24 v19, s3, v25, s12
  0e24: s_lshr_b32 s6, s9, 16
  0e28: v_cvt_f32_f16_e32 v81, s6
  0e2c: s_lshr_b32 s7, s10, 16
  0e30: buffer_load_dwordx2 v[19:20], v19, s[16:19], 0 offen
  0e38: buffer_load_dwordx2 v[27:28], v17, s[16:19], 0 offen
  0e40: v_mad_u32_u24 v17, s3, v24, s12
  0e48: s_lshr_b32 s5, s11, 16
  0e4c: v_cvt_f32_f16_e32 v79, s11
  0e50: v_cvt_f32_f16_e32 v80, s7
  0e54: v_cvt_f32_f16_e32 v82, s5
  0e58: buffer_load_dwordx2 v[31:32], v17, s[16:19], 0 offen
  0e60: v_lshl_add_u32 v17, v11, 4, s12
  0e68: v_readfirstlane_b32 s27, v79
  0e6c: v_readfirstlane_b32 s25, v81
  0e70: v_readfirstlane_b32 s24, v82
  0e74: v_readfirstlane_b32 s26, v80
  0e78: buffer_load_dwordx4 v[48:51], v17, s[16:19], 0 offen
  0e80: buffer_load_dwordx4 v[61:64], v17, s[16:19], 0 offen offset:16
  0e88: s_waitcnt vmcnt(4)
  0e8c: v_lshlrev_b32_e32 v35, 11, v20
  0e90: v_lshrrev_b32_e32 v33, 21, v19
  0e94: s_waitcnt vmcnt(3)
  0e98: v_lshlrev_b32_e32 v39, 11, v28
  0e9c: v_lshrrev_b32_e32 v21, 21, v27
  0ea0: v_and_b32_e32 v19, 0x1fffff, v19
  0ea8: v_lshrrev_b32_e32 v20, 10, v20
  0eac: v_and_or_b32 v29, v35, 0x1ff800, v33
  0eb8: v_lshrrev_b32_e32 v28, 10, v28
  0ebc: v_and_or_b32 v17, v39, 0x1ff800, v21
  0ec8: v_and_b32_e32 v21, 0x1fffff, v27
  0ed0: v_cvt_f32_u32_e32 v19, v19
  0ed4: v_cvt_f32_u32_e32 v27, v29
  0ed8: v_cvt_f32_u32_e32 v28, v28
  0edc: v_cvt_f32_u32_e32 v17, v17
  0ee0: v_cvt_f32_u32_e32 v21, v21
  0ee4: v_cvt_f32_u32_e32 v20, v20
  0ee8: s_waitcnt vmcnt(2)
  0eec: v_lshlrev_b32_e32 v35, 11, v32
  0ef0: v_lshrrev_b32_e32 v36, 21, v31
  0ef4: v_sub_f32_e32 v29, v17, v27
  0ef8: v_sub_f32_e32 v33, v21, v19
  0efc: v_sub_f32_e32 v34, v28, v20
  0f00: v_and_b32_e32 v31, 0x1fffff, v31
  0f08: v_and_or_b32 v35, v35, 0x1ff800, v36
  0f14: v_mul_legacy_f32_e32 v29, 0x35000004, v29            ; 0x35000004=4.768374e-07f
  0f1c: v_mul_legacy_f32_e32 v33, 0x35000004, v33            ; 0x35000004=4.768374e-07f
  0f24: v_mul_legacy_f32_e32 v34, 0x34800002, v34            ; 0x34800002=2.384186e-07f
  0f2c: v_lshrrev_b32_e32 v32, 10, v32
  0f30: v_cvt_f32_u32_e32 v35, v35
  0f34: v_fma_mix_f32 v29, s9, v29, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0f3c: v_fma_mix_f32 v33, s10, v33, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0f44: v_fma_mix_f32 v34, s11, v34, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0f4c: v_cvt_f32_u32_e32 v36, v31
  0f50: v_sub_f32_e32 v31, v35, v27
  0f54: v_mul_legacy_f32_e32 v39, v29, v29
  0f58: v_cvt_f32_u32_e32 v41, v32
  0f5c: v_mul_legacy_f32_e32 v78, 0x35000004, v35            ; 0x35000004=4.768374e-07f
  0f64: v_sub_f32_e32 v40, v36, v19
  0f68: v_mul_legacy_f32_e32 v31, 0x35000004, v31            ; 0x35000004=4.768374e-07f
  0f70: v_fmac_f32_e32 v39, v33, v33
  0f74: v_sub_f32_e32 v32, v41, v20
  0f78: v_mul_legacy_f32_e32 v35, 0x35000004, v36            ; 0x35000004=4.768374e-07f
  0f80: v_mul_legacy_f32_e32 v40, 0x35000004, v40            ; 0x35000004=4.768374e-07f
  0f88: v_fma_mix_f32 v52, s9, v31, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0f90: v_fmac_f32_e32 v39, v34, v34
  0f94: v_mul_legacy_f32_e32 v32, 0x34800002, v32            ; 0x34800002=2.384186e-07f
  0f9c: v_mul_legacy_f32_e32 v86, 0x35000004, v17            ; 0x35000004=4.768374e-07f
  0fa4: v_mul_legacy_f32_e32 v85, 0x35000004, v27            ; 0x35000004=4.768374e-07f
  0fac: v_mul_legacy_f32_e32 v87, 0x35000004, v19            ; 0x35000004=4.768374e-07f
  0fb4: v_rsq_f32_e32 v39, v39
  0fb8: v_mul_legacy_f32_e32 v88, 0x34800002, v20            ; 0x34800002=2.384186e-07f
  0fc0: s_waitcnt vmcnt(0)
  0fc4: v_and_b32_sdwa v84, v64, s4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0fcc: v_and_b32_sdwa v83, v51, s4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0fd4: v_mul_legacy_f32_e32 v89, 0x35000004, v21            ; 0x35000004=4.768374e-07f
  0fdc: v_mul_legacy_f32_e32 v90, 0x34800002, v28            ; 0x34800002=2.384186e-07f
  0fe4: v_fma_mix_f32 v36, v78, s9, s9 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  0fec: v_fma_mix_f32 v35, v35, s10, s10 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  0ff4: v_cvt_f32_f16_e32 v17, v64
  0ff8: v_cvt_f32_f16_e32 v20, v84
  0ffc: v_mul_legacy_f32_e32 v67, v39, v29
  1000: v_mul_legacy_f32_e32 v66, v39, v33
  1004: v_fma_mix_f32 v29, s10, v40, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  100c: v_mul_legacy_f32_e32 v58, v39, v34
  1010: v_fma_mix_f32 v33, s11, v32, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1018: v_mul_legacy_f32_e32 v52, v52, v67
  101c: v_lshrrev_b32_e32 v39, 21, v61
  1020: v_cvt_f32_f16_e64 v64, v83 clamp
  1028: v_fma_mix_f32 v79, v85, s9, s9 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  1030: v_cvt_f32_f16_sdwa v19, v63 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1038: v_fmac_f32_e32 v52, v29, v66
  103c: v_cvt_f32_f16_e32 v21, v63
  1040: v_fma_mix_f32 v82, v90, s11, s11 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  1048: v_fma_mix_f32 v83, v89, s10, s10 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  1050: v_fma_mix_f32 v80, v88, s11, s11 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  1058: v_fmac_f32_e32 v52, v33, v58
  105c: v_fma_mix_f32 v78, v87, s10, s10 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  1064: v_fma_mix_f32 v81, v86, s9, s9 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  106c: v_mov_b32_e32 v85, v35
  1070: v_mov_b32_e32 v84, v36
  1074: v_mul_legacy_f32_e32 v29, v52, v67
  1078: v_mul_legacy_f32_e32 v33, v52, v58
  107c: s_mov_b32 s4, exec_lo
  1080: v_fma_mix_f32 v29, s9, v31, -v29 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1088: v_mul_legacy_f32_e32 v31, v52, v66
  108c: v_fma_mix_f32 v32, s11, v32, -v33 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1094: v_lshlrev_b32_e32 v33, 11, v62
  1098: v_lshrrev_b32_e32 v52, 21, v48
  109c: v_mul_legacy_f32_e32 v34, v29, v29
  10a0: v_fma_mix_f32 v31, s10, v40, -v31 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  10a8: v_lshlrev_b32_e32 v40, 11, v49
  10ac: v_and_or_b32 v33, v33, 0x1ff800, v39
  10b8: v_and_b32_e32 v39, 0x1fffff, v48
  10c0: v_and_b32_e32 v48, 0x1fffff, v61
  10c8: v_fmac_f32_e32 v34, v31, v31
  10cc: v_and_or_b32 v40, v40, 0x1ff800, v52
  10d8: v_cvt_f32_u32_e32 v52, v33
  10dc: v_lshrrev_b32_e32 v33, 10, v49
  10e0: v_lshrrev_b32_e32 v49, 10, v62
  10e4: v_fmac_f32_e32 v34, v32, v32
  10e8: v_cvt_f32_u32_e32 v40, v40
  10ec: v_cvt_f32_u32_e32 v39, v39
  10f0: v_cvt_f32_u32_e32 v48, v48
  10f4: v_cvt_f32_u32_e32 v68, v33
  10f8: v_rsq_f32_e32 v34, v34
  10fc: v_sub_f32_e32 v60, v52, v40
  1100: v_cvt_f32_u32_e32 v49, v49
  1104: v_mul_legacy_f32_e32 v28, 0x35000004, v39            ; 0x35000004=4.768374e-07f
  110c: v_mul_legacy_f32_e32 v27, 0x34800002, v68            ; 0x34800002=2.384186e-07f
  1114: v_mul_legacy_f32_e32 v40, 0x35000004, v40            ; 0x35000004=4.768374e-07f
  111c: v_mul_legacy_f32_e32 v33, 0x35000004, v60            ; 0x35000004=4.768374e-07f
  1124: v_sub_f32_e32 v62, v49, v68
  1128: v_mul_legacy_f32_e32 v91, 0x35000004, v52            ; 0x35000004=4.768374e-07f
  1130: v_fma_mix_f32 v27, v27, s11, s11 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  1138: v_mul_legacy_f32_e32 v70, v31, v34
  113c: v_sub_f32_e32 v31, v48, v39
  1140: v_mul_legacy_f32_e32 v69, v32, v34
  1144: v_mul_legacy_f32_e32 v71, v29, v34
  1148: v_fma_mix_f32 v32, s9, v33, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1150: v_mul_legacy_f32_e32 v60, v70, v58
  1154: v_mul_legacy_f32_e32 v31, 0x35000004, v31            ; 0x35000004=4.768374e-07f
  115c: v_mul_legacy_f32_e32 v29, v69, v67
  1160: v_mul_legacy_f32_e32 v33, 0x34800002, v62            ; 0x34800002=2.384186e-07f
  1168: v_mul_legacy_f32_e32 v34, 0x34800002, v41            ; 0x34800002=2.384186e-07f
  1170: v_fma_f32 v61, v69, v66, -v60
  1178: v_fma_mix_f32 v31, s10, v31, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1180: v_fma_f32 v62, v71, v58, -v29
  1188: v_mul_legacy_f32_e32 v29, v71, v66
  118c: v_mul_legacy_f32_e32 v39, 0x35000004, v48            ; 0x35000004=4.768374e-07f
  1194: v_mul_legacy_f32_e32 v60, v61, v32
  1198: v_mul_legacy_f32_e32 v48, 0x34800002, v49            ; 0x34800002=2.384186e-07f
  11a0: v_cvt_f32_f16_e32 v41, s9
  11a4: v_fma_f32 v65, v70, v67, -v29
  11ac: v_cvt_f32_f16_e32 v29, s10
  11b0: v_fma_mix_f32 v34, v34, s11, s11 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  11b8: v_fma_mix_f32 v33, s11, v33, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  11c0: v_fmac_f32_e32 v60, v62, v31
  11c4: v_readfirstlane_b32 s29, v41
  11c8: v_readfirstlane_b32 s30, v29
  11cc: v_fma_mix_f32 v48, v48, s11, s11 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  11d4: v_fma_mix_f32 v52, v39, s10, s10 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  11dc: v_fmac_f32_e32 v60, v65, v33
  11e0: v_fma_mix_f32 v28, v28, s10, s10 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  11e8: v_fma_mix_f32 v49, v91, s9, s9 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  11f0: v_fma_mix_f32 v29, v40, s9, s9 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  11f8: v_mov_b32_e32 v86, v34
  11fc: v_mov_b32_e32 v87, v70
  1200: v_mov_b32_e32 v88, v71
  1204: v_mov_b32_e32 v89, v69
  1208: v_cmpx_gt_f32_e32 0, v60
  120c: s_cbranch_execz 12                                   ; -> L_1240
  1210: v_mov_b32_e32 v86, v82
  1214: v_mov_b32_e32 v84, v81
  1218: v_mov_b32_e32 v85, v83
  121c: v_mov_b32_e32 v83, v35
  1220: v_mov_b32_e32 v81, v36
  1224: v_mov_b32_e32 v82, v34
  1228: v_sub_f32_e32 v65, 0, v65
  122c: v_sub_f32_e32 v61, 0, v61
  1230: v_sub_f32_e32 v62, 0, v62
  1234: v_sub_f32_e32 v89, 0, v69
  1238: v_sub_f32_e32 v88, 0, v71
  123c: v_sub_f32_e32 v87, 0, v70
L_1240:
  1240: s_mov_b32 exec_lo, s4
  1244: v_mul_legacy_f32_e32 v34, v31, v31
  1248: v_mul_legacy_f32_e32 v93, v14, v75
  124c: v_mov_b32_e32 v90, v59
  1250: v_mov_b32_e32 v92, v56
  1254: v_mov_b32_e32 v91, v57
  1258: v_fmac_f32_e32 v34, v32, v32
  125c: v_fmac_f32_e32 v93, v18, v76
  1260: s_mov_b32 s4, exec_lo
  1264: v_fmac_f32_e32 v34, v33, v33
  1268: v_fmac_f32_e32 v93, v16, v77
  126c: v_sqrt_f32_e32 v35, v34
  1270: v_max_f32_e32 v34, 0x34000000, v34                   ; 0x34000000=1.192093e-07f
  1278: v_rsq_f32_e32 v34, v34
  127c: v_max_f32_e32 v36, 0x3a800000, v35                   ; 0x3a800000=0.0009765625f
  1284: v_mul_legacy_f32_e32 v32, v34, v32
  1288: v_mul_legacy_f32_e32 v31, v34, v31
  128c: v_mul_legacy_f32_e32 v33, v34, v33
  1290: v_mul_legacy_f32_e32 v40, v32, v36
  1294: v_mul_legacy_f32_e32 v39, v31, v36
  1298: v_mul_legacy_f32_e32 v41, v33, v36
  129c: v_fma_f32 v34, v31, v36, v28
  12a4: v_fma_f32 v35, v32, v36, v29
  12ac: v_mul_legacy_f32_e32 v60, v40, v40
  12b0: v_fma_f32 v36, v33, v36, v27
  12b8: v_fmac_f32_e32 v60, v39, v39
  12bc: v_fmac_f32_e32 v60, v41, v41
  12c0: v_sqrt_f32_e32 v60, v60
  12c4: v_max_f32_e32 v60, 0x34000000, v60                   ; 0x34000000=1.192093e-07f
  12cc: v_rcp_f32_e32 v63, v60
  12d0: v_min_f32_e32 v38, v60, v38
  12d4: v_cmp_lt_f32_e32 vcc_lo, 0x3a800000, v38             ; 0x3a800000=0.0009765625f
  12dc: v_mul_legacy_f32_e32 v39, v63, v39
  12e0: v_cndmask_b32_e32 v38, 0, v38, vcc_lo
  12e4: v_mul_legacy_f32_e32 v40, v63, v40
  12e8: v_mul_legacy_f32_e32 v41, v63, v41
  12ec: v_mul_legacy_f32_e32 v68, v39, v38
  12f0: v_mul_legacy_f32_e32 v60, v40, v38
  12f4: v_mul_legacy_f32_e32 v63, v41, v38
  12f8: v_fma_f32 v39, v39, v38, v28
  1300: v_fma_f32 v40, v40, v38, v29
  1308: v_fma_f32 v41, v41, v38, v27
  1310: v_cmpx_gt_f32_e64 0x3f7fbe77, |v93|                  ; 0x3f7fbe77=0.999f
  131c: s_cbranch_execz 18                                   ; -> L_1368
  1320: v_mul_legacy_f32_e32 v90, v77, v18
  1324: v_mul_legacy_f32_e32 v91, v75, v16
  1328: v_fma_f32 v90, v76, v16, -v90
  1330: v_mul_legacy_f32_e32 v76, v76, v14
  1334: v_fma_f32 v77, v77, v14, -v91
  133c: v_mul_legacy_f32_e32 v91, v90, v90
  1340: v_fma_f32 v75, v75, v18, -v76
  1348: v_fmac_f32_e32 v91, v77, v77
  134c: v_fmac_f32_e32 v91, v75, v75
  1350: v_max_f32_e32 v76, 0x34000000, v91                   ; 0x34000000=1.192093e-07f
  1358: v_rsq_f32_e32 v76, v76
  135c: v_mul_legacy_f32_e32 v92, v76, v90
  1360: v_mul_legacy_f32_e32 v91, v76, v77
  1364: v_mul_legacy_f32_e32 v90, v76, v75
L_1368:
  1368: s_mov_b32 exec_lo, s4
  136c: v_lshl_add_u32 v25, v25, 2, s8
  1374: v_lshl_add_u32 v23, v23, 2, s8
  137c: s_buffer_load_dwordx4 s[4:7], s[20:23], 0x90
  1384: buffer_load_dword v75, v25, s[20:23], 0 offen
  138c: buffer_load_dword v76, v23, s[20:23], 0 offen
  1394: v_lshl_add_u32 v23, v24, 2, s8
  139c: v_mul_legacy_f32_e32 v25, v92, v56
  13a0: s_buffer_load_dword s8, s[20:23], 0xa8
  13a8: buffer_load_dword v93, v23, s[20:23], 0 offen
  13b0: v_fmac_f32_e32 v25, v91, v57
  13b4: v_mul_legacy_f32_e32 v23, v92, v74
  13b8: v_fmac_f32_e32 v25, v90, v59
  13bc: v_fmac_f32_e32 v23, v91, v72
  13c0: v_mul_legacy_f32_e32 v56, v25, v58
  13c4: v_fmac_f32_e32 v23, v90, v73
  13c8: v_mul_legacy_f32_e32 v59, v25, v66
  13cc: v_mul_legacy_f32_e32 v57, v25, v67
  13d0: v_fmac_f32_e32 v56, v23, v89
  13d4: v_fmac_f32_e32 v59, v23, v87
  13d8: v_fmac_f32_e32 v57, v23, v88
  13dc: s_waitcnt lgkmcnt(0)
  13e0: v_cvt_f32_ubyte0_e32 v88, s4
  13e4: v_mul_legacy_f32_e32 v24, v56, v62
  13e8: v_mul_legacy_f32_e32 v25, v59, v61
  13ec: v_mul_legacy_f32_e32 v77, v59, v53
  13f0: v_mul_legacy_f32_e32 v87, v56, v53
  13f4: v_fma_f32 v88, 0xbb808081, v88, 1.0                  ; 0xbb808081=-0.003921569f
  1400: v_fma_f32 v23, v59, v65, -v24
  1408: v_mul_legacy_f32_e32 v24, v57, v65
  140c: v_fma_f32 v25, v57, v62, -v25
  1414: s_cmp_lg_u32 s8, 3
  1418: v_mul_legacy_f32_e32 v72, v23, v23
  141c: v_fma_f32 v24, v56, v61, -v24
  1424: v_fmac_f32_e32 v72, v24, v24
  1428: v_fmac_f32_e32 v72, v25, v25
  142c: v_max_f32_e32 v72, 0x34000000, v72                   ; 0x34000000=1.192093e-07f
  1434: v_rsq_f32_e32 v74, v72
  1438: v_mul_legacy_f32_e32 v72, v25, v74
  143c: v_mul_legacy_f32_e32 v73, v24, v74
  1440: v_mul_legacy_f32_e32 v25, v57, v53
  1444: v_mul_legacy_f32_e32 v74, v23, v74
  1448: v_fmac_f32_e32 v87, v54, v72
  144c: v_fmac_f32_e32 v77, v54, v73
  1450: v_fmac_f32_e32 v25, v54, v74
  1454: v_mul_legacy_f32_e32 v23, v87, v37
  1458: v_mul_legacy_f32_e32 v24, v77, v37
  145c: v_mul_legacy_f32_e32 v25, v25, v37
  1460: v_fma_f32 v23, v23, v88, v27
  1468: v_fma_f32 v24, v24, v88, v28
  1470: v_fma_f32 v25, v25, v88, v29
  1478: v_sub_f32_e32 v80, v80, v23
  147c: v_sub_f32_e32 v77, v83, v24
  1480: v_sub_f32_e32 v83, v86, v23
  1484: v_sub_f32_e32 v85, v85, v24
  1488: v_sub_f32_e32 v82, v82, v23
  148c: v_sub_f32_e32 v84, v84, v25
  1490: v_sub_f32_e32 v81, v81, v25
  1494: v_mul_legacy_f32_e32 v86, v77, v83
  1498: v_sub_f32_e32 v78, v78, v24
  149c: v_mul_legacy_f32_e32 v88, v85, v80
  14a0: v_mul_legacy_f32_e32 v87, v82, v84
  14a4: v_sub_f32_e32 v79, v79, v25
  14a8: v_fma_f32 v86, v82, v85, -v86
  14b0: v_mul_legacy_f32_e32 v89, v78, v82
  14b4: v_mul_legacy_f32_e32 v90, v81, v85
  14b8: v_fma_f32 v88, v83, v78, -v88
  14c0: v_fma_f32 v87, v81, v83, -v87
  14c8: v_mul_legacy_f32_e32 v83, v83, v79
  14cc: v_mul_legacy_f32_e32 v86, v86, v61
  14d0: v_fma_f32 v90, v77, v84, -v90
  14d8: v_fma_f32 v89, v80, v77, -v89
  14e0: v_mul_legacy_f32_e32 v77, v79, v77
  14e4: v_fma_f32 v83, v84, v80, -v83
  14ec: v_fmac_f32_e32 v86, v87, v62
  14f0: v_mul_legacy_f32_e32 v80, v80, v81
  14f4: v_mul_legacy_f32_e32 v84, v84, v78
  14f8: v_mul_legacy_f32_e32 v87, v88, v61
  14fc: v_fma_f32 v77, v78, v81, -v77
  1504: v_fmac_f32_e32 v86, v90, v65
  1508: v_fma_f32 v80, v79, v82, -v80
  1510: v_fma_f32 v84, v85, v79, -v84
  1518: v_fmac_f32_e32 v87, v83, v62
  151c: v_mul_legacy_f32_e32 v79, v89, v61
  1520: v_add_f32_e32 v78, 0x34000000, v86                   ; 0x34000000=1.192093e-07f
  1528: v_fmac_f32_e32 v87, v84, v65
  152c: v_fmac_f32_e32 v79, v80, v62
  1530: v_fmac_f32_e32 v79, v77, v65
  1534: v_add_f32_e32 v77, v78, v87
  1538: v_add_f32_e32 v77, v77, v79
  153c: v_rcp_f32_e32 v77, v77
  1540: v_mul_legacy_f32_e32 v78, v86, v77
  1544: v_mul_legacy_f32_e32 v80, v87, v77
  1548: v_mul_legacy_f32_e32 v82, v79, v77
  154c: v_mov_b32_e32 v77, v61
  1550: v_mov_b32_e32 v79, v65
  1554: s_waitcnt vmcnt(2)
  1558: v_fma_mix_f32 v81, v75, v78, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1560: v_fma_mix_f32 v75, v75, v78, 0 op_sel_hi:[1,0,0]
  1568: v_mov_b32_e32 v78, v62
  156c: s_waitcnt vmcnt(1)
  1570: v_fma_mix_f32 v83, v76, v80, v75 op_sel_hi:[1,0,0]
  1578: v_fma_mix_f32 v75, v76, v80, v81 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1580: s_waitcnt vmcnt(0)
  1584: v_fma_mix_f32 v76, v93, v82, v83 op_sel_hi:[1,0,0]
  158c: v_fma_mix_f32 v75, v93, v82, v75 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1594: s_cbranch_scc1 58                                    ; -> L_1680
  1598: s_buffer_load_dword s8, s[20:23], 0xbc
  15a0: v_mov_b32_e32 v80, -1.0
  15a4: v_mov_b32_e32 v77, 0
  15a8: v_mov_b32_e32 v81, v80
  15ac: v_mov_b32_e32 v82, v80
  15b0: s_waitcnt lgkmcnt(0)
  15b4: s_cmp_eq_u32 s8, 0
  15b8: s_cbranch_scc1 20                                    ; -> L_160c
  15bc: v_add_nc_u32_e32 v77, s8, v15
  15c0: buffer_load_dword v77, v77, s[20:23], 0 offen
  15c8: s_waitcnt vmcnt(0)
  15cc: v_cvt_f32_ubyte0_e32 v78, v77
  15d0: v_cvt_f32_ubyte1_e32 v79, v77
  15d4: v_cvt_f32_ubyte2_e32 v77, v77
  15d8: v_mul_legacy_f32_e32 v78, 0x3b808081, v78            ; 0x3b808081=0.003921569f
  15e0: v_mul_legacy_f32_e32 v79, 0x3b808081, v79            ; 0x3b808081=0.003921569f
  15e8: v_mul_legacy_f32_e32 v77, 0x3b808081, v77            ; 0x3b808081=0.003921569f
  15f0: v_mad_f32 v82, v78, 2.0, -1.0
  15f8: v_mad_f32 v81, v79, 2.0, -1.0
  1600: v_mad_f32 v80, v77, 2.0, -1.0
  1608: v_mov_b32_e32 v77, -1
L_160c:
  160c: v_cmp_eq_u32_e32 vcc_lo, -1, v77
  1610: v_mov_b32_e32 v83, 0
  1614: v_mov_b32_e32 v79, v65
  1618: v_mov_b32_e32 v77, v61
  161c: v_mov_b32_e32 v78, v62
  1620: s_andn2_b32 vcc_lo, exec_lo, vcc_lo
  1624: s_cbranch_vccnz 8                                    ; -> L_1648
  1628: v_mul_legacy_f32_e32 v77, v81, v81
  162c: v_mov_b32_e32 v83, -1
  1630: v_fmac_f32_e32 v77, v82, v82
  1634: v_fmac_f32_e32 v77, v80, v80
  1638: v_rsq_f32_e32 v79, v77
  163c: v_mul_legacy_f32_e32 v78, v79, v82
  1640: v_mul_legacy_f32_e32 v77, v79, v81
  1644: v_mul_legacy_f32_e32 v79, v79, v80
L_1648:
  1648: v_cmp_eq_u32_e32 vcc_lo, -1, v83
  164c: s_andn2_b32 vcc_lo, exec_lo, vcc_lo
  1650: s_cbranch_vccnz 11                                   ; -> L_1680
  1654: v_mul_legacy_f32_e32 v80, v78, v4
  1658: v_mul_legacy_f32_e32 v81, v78, v6
  165c: v_mul_legacy_f32_e32 v78, v78, v9
  1660: v_fmac_f32_e32 v80, v2, v77
  1664: v_fmac_f32_e32 v81, v5, v77
  1668: v_fmac_f32_e32 v78, v8, v77
  166c: v_fmac_f32_e32 v80, v1, v79
  1670: v_fmac_f32_e32 v81, v3, v79
  1674: v_fmac_f32_e32 v78, v7, v79
  1678: v_mov_b32_e32 v79, v80
  167c: v_mov_b32_e32 v77, v81
L_1680:
  1680: v_add_f32_e64 v80, |v77|, |v78|
  1688: v_mul_legacy_f32_e32 v82, v56, v31
  168c: v_mul_legacy_f32_e32 v84, v59, v32
  1690: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  1698: v_cvt_f16_f32_e32 v76, v76
  169c: v_cvt_f16_f32_sdwa v75, v75 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  16a4: v_add_f32_e64 v80, v80, |v79|
  16ac: v_fma_f32 v82, v59, v33, -v82
  16b4: v_fma_f32 v84, v57, v31, -v84
  16bc: v_lshlrev_b32_e32 v81, 2, v30
  16c0: v_mul_legacy_f32_e32 v53, s13, v53
  16c4: v_rcp_f32_e32 v83, v80
  16c8: v_mul_legacy_f32_e32 v80, v57, v33
  16cc: v_mul_legacy_f32_e32 v86, v82, v82
  16d0: v_mul_legacy_f32_e32 v73, s14, v73
  16d4: v_mul_legacy_f32_e32 v59, v53, v59
  16d8: v_mul_legacy_f32_e32 v57, v53, v57
  16dc: v_fma_f32 v85, v56, v32, -v80
  16e4: v_mul_legacy_f32_e32 v74, s14, v74
  16e8: v_mul_legacy_f32_e32 v72, s14, v72
  16ec: v_mul_legacy_f32_e32 v53, v53, v56
  16f0: v_mul_legacy_f32_e32 v80, v78, v83
  16f4: v_mul_legacy_f32_e64 v79, v79, -v83 clamp
  16fc: v_mul_legacy_f32_e32 v87, v77, v83
  1700: v_fmac_f32_e32 v86, v85, v85
  1704: v_lshl_add_u32 v30, v30, 3, v81
  170c: v_cmp_le_f32_e32 vcc_lo, 0, v80
  1710: v_or_b32_sdwa v80, v75, v76 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  1718: v_fmac_f32_e32 v59, v54, v73
  171c: v_fmac_f32_e32 v86, v84, v84
  1720: v_fmac_f32_e32 v57, v54, v74
  1724: v_cndmask_b32_e64 v88, -v79, v79, vcc_lo
  172c: v_cmp_le_f32_e32 vcc_lo, 0, v87
  1730: v_fmac_f32_e32 v53, v54, v72
  1734: v_max_f32_e32 v75, 0x34000000, v86                   ; 0x34000000=1.192093e-07f
  173c: s_mov_b32 s8, 0x1000000
  1744: v_fmac_f32_e32 v88, v78, v83
  1748: v_cndmask_b32_e64 v87, -v79, v79, vcc_lo
  1750: v_or_b32_sdwa v79, s8, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  1758: v_rsq_f32_e32 v75, v75
  175c: v_fmac_f32_e32 v28, v31, v13
  1760: v_fma_f32 v76, v88, 0.5, 0.5 clamp
  1768: v_fmac_f32_e32 v87, v77, v83
  176c: v_fmac_f32_e32 v29, v32, v13
  1770: v_fmac_f32_e32 v27, v33, v13
  1774: s_and_b32 s8, s2, 64
  1778: v_fma_f32 v56, 0x437f0000, v76, 0.5                  ; 0x437f0000=255f
  1784: v_fma_f32 v77, v87, 0.5, 0.5 clamp
  178c: s_cmp_lg_u32 s8, 0
  1790: v_mul_legacy_f32_e32 v54, v75, v84
  1794: v_mul_legacy_f32_e32 v74, v75, v85
  1798: v_mul_legacy_f32_e32 v72, v75, v82
  179c: v_fma_f32 v76, 0x437f0000, v77, 0.5                  ; 0x437f0000=255f
  17a8: v_add_nc_u32_e32 v77, s38, v30
  17ac: v_cvt_u32_f32_sdwa v30, v56 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  17b4: v_mul_legacy_f32_e32 v75, v72, v31
  17b8: v_cvt_u32_f32_sdwa v56, v76 dst_sel:BYTE_3 dst_unused:UNUSED_PAD src0_sel:DWORD
  17c0: v_or3_b32 v78, v30, v45, v56
  17c8: v_mul_legacy_f32_e32 v30, v59, v37
  17cc: v_mul_legacy_f32_e32 v59, v74, v33
  17d0: v_mul_legacy_f32_e32 v56, v54, v32
  17d4: v_mul_legacy_f32_e32 v45, v57, v37
  17d8: v_mul_legacy_f32_e32 v37, v53, v37
  17dc: v_fma_f32 v74, v74, v32, -v75
  17e4: v_fma_f32 v73, v54, v31, -v59
  17ec: v_fma_f32 v72, v72, v33, -v56
  17f4: v_mul_legacy_f32_e32 v57, v31, v13
  17f8: v_mul_legacy_f32_e32 v54, v32, v13
  17fc: v_mul_legacy_f32_e32 v56, v33, v13
  1800: buffer_store_dwordx3 v[78:80], v77, s[16:19], 0 offen
  1808: s_cbranch_scc1 6                                     ; -> L_1824
  180c: s_buffer_load_dword s8, s[20:23], 0x70
  1814: s_waitcnt lgkmcnt(0)
  1818: v_cvt_f32_f16_e32 v53, s8
  181c: v_cmp_gt_f32_e32 vcc_lo, 0, v53
  1820: v_cndmask_b32_e32 v55, v53, v94, vcc_lo
L_1824:
  1824: v_max_f32_e32 v53, 0x358637bd, v55                   ; 0x358637bd=1e-06f
  182c: v_mul_legacy_f32_e32 v55, v32, v32
  1830: v_mov_b32_e32 v79, s5
  1834: s_buffer_load_dword s13, s[20:23], 32
  183c: v_sub_f32_e64 v57, v68, v57 div:2
  1844: v_rcp_f32_e32 v53, v53
  1848: v_fmac_f32_e32 v55, v31, v31
  184c: v_sub_f32_e64 v54, v60, v54 div:2
  1854: v_fmac_f32_e32 v55, v33, v33
  1858: v_mul_legacy_f32_e64 v59, v53, v13 clamp
  1860: v_mul_legacy_f32_e32 v75, v55, v55
  1864: v_mul_legacy_f32_e32 v59, 0x41700000, v59            ; 0x41700000=15f
  186c: v_max_f32_e32 v75, 0, v75
  1870: s_waitcnt lgkmcnt(0)
  1874: s_cmp_lg_u32 s13, 0
  1878: v_cvt_u32_f32_e32 v76, v59
  187c: v_sqrt_f32_e32 v75, v75
  1880: v_fract_f32_e32 v59, v59
  1884: s_cselect_b32 s8, exec_lo, 0
  1888: s_cmp_eq_u32 s13, 0
  188c: v_add_nc_u32_e32 v77, 1, v76
  1890: v_lshrrev_b32_e32 v78, 2, v76
  1894: v_lshlrev_b32_e32 v76, 3, v76
  1898: v_mul_legacy_f32_e32 v59, 0x3b808081, v59            ; 0x3b808081=0.003921569f
  18a0: v_min_u32_e32 v77, 15, v77
  18a4: v_add_f32_e32 v55, v75, v55
  18a8: v_cmp_eq_u32_e32 vcc_lo, 1, v78
  18ac: v_and_b32_e32 v76, 24, v76
  18b0: v_lshrrev_b32_e32 v75, 2, v77
  18b4: v_mul_legacy_f32_e32 v81, v55, v55
  18b8: v_cndmask_b32_e32 v80, s4, v79, vcc_lo
  18bc: v_lshlrev_b32_e32 v77, 3, v77
  18c0: v_cmp_eq_u32_e32 vcc_lo, 1, v75
  18c4: v_sqrt_f32_e32 v81, v81
  18c8: v_and_b32_e32 v77, 24, v77
  18cc: v_cndmask_b32_e32 v79, s4, v79, vcc_lo
  18d0: v_cmp_eq_u32_e32 vcc_lo, 2, v78
  18d4: v_cndmask_b32_e64 v80, v80, s6, vcc_lo
  18dc: v_cmp_eq_u32_e32 vcc_lo, 2, v75
  18e0: v_cndmask_b32_e64 v79, v79, s6, vcc_lo
  18e8: v_cmp_eq_u32_e32 vcc_lo, 3, v78
  18ec: v_cndmask_b32_e64 v78, v80, s7, vcc_lo
  18f4: v_cmp_eq_u32_e32 vcc_lo, 3, v75
  18f8: v_lshrrev_b32_e32 v76, v76, v78
  18fc: v_cndmask_b32_e64 v75, v79, s7, vcc_lo
  1904: v_max_f32_e32 v79, 0x358637bd, v81                   ; 0x358637bd=1e-06f
  190c: v_cvt_f32_ubyte0_e32 v76, v76
  1910: v_lshrrev_b32_e32 v75, v77, v75
  1914: v_rcp_f32_e32 v77, v79
  1918: v_fma_f32 v78, 0xbb808081, v76, 1.0                  ; 0xbb808081=-0.003921569f
  1924: v_cvt_f32_ubyte0_e32 v75, v75
  1928: v_sub_f32_e32 v75, v75, v76
  192c: v_mul_legacy_f32_e32 v68, v77, v55
  1930: v_sub_f32_e64 v55, v63, v56 div:2
  1938: v_mov_b32_e32 v63, 0
  193c: v_fmac_f32_e64 v78, -v59, v75
  1944: v_mul_legacy_f32_e32 v60, v57, v68
  1948: v_mul_legacy_f32_e32 v59, v54, v68
  194c: v_mul_legacy_f32_e32 v56, v55, v68
  1950: v_fma_f32 v55, v78, v30, v28
  1958: v_fma_f32 v57, v78, v45, v29
  1960: v_fma_f32 v54, v78, v37, v27
  1968: s_cbranch_scc1 80                                    ; -> L_1aac
  196c: s_buffer_load_dword s14, s[20:23], 0x78
  1974: s_mov_b32 s13, 0x2c9277b5                            ; 0x2c9277b5=f16(31568,0.071411)
  197c: s_and_b32 s15, s2, 7
  1980: s_mov_b32 s2, 0x108ef2d9                             ; 0x108ef2d9=f16(-14024,0.00055599)
  1988: s_waitcnt lgkmcnt(0)
  198c: s_add_i32 s14, s14, 1
  1990: s_cmp_eq_u32 s15, 3
  1994: v_add_nc_u32_sdwa v26, s14, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  199c: v_mul_lo_u32 v26, v26, s13
  19a4: v_add_nc_u32_e32 v26, 0xac564b05, v26                ; 0xac564b05=f16(14.039,-0.067749)
  19ac: v_lshrrev_b32_e32 v63, 28, v26
  19b0: v_add_nc_u32_e32 v63, 4, v63
  19b4: v_lshrrev_b32_e32 v63, v63, v26
  19b8: v_xor_b32_e32 v26, v63, v26
  19bc: v_mul_lo_u32 v26, v26, s2
  19c4: v_lshrrev_b32_e32 v63, 22, v26
  19c8: v_xor_b32_e32 v26, v63, v26
  19cc: s_cbranch_scc0 61                                    ; -> L_1ac4
  19d0: v_mul_lo_u32 v22, v26, s13
L_19d8:
  19d8: v_add_nc_u32_e32 v22, 0xac564b05, v22                ; 0xac564b05=f16(14.039,-0.067749)
  19e0: v_lshrrev_b32_e32 v26, 28, v22
  19e4: v_add_nc_u32_e32 v26, 4, v26
  19e8: v_lshrrev_b32_e32 v26, v26, v22
  19ec: v_xor_b32_e32 v26, v26, v22
  19f0: v_mul_lo_u32 v22, v22, s13
  19f8: v_mul_lo_u32 v26, v26, s2
  1a00: v_add_nc_u32_e32 v22, 0xac564b05, v22                ; 0xac564b05=f16(14.039,-0.067749)
  1a08: v_lshrrev_b32_e32 v63, 22, v26
  1a0c: v_xor_b32_e32 v26, v63, v26
  1a10: v_and_b32_e32 v26, 63, v26
  1a14: v_lshlrev_b32_e32 v26, 3, v26
  1a18: v_add_co_u32 v72, s0, v26, s0
  1a20: v_lshrrev_b32_e32 v26, 28, v22
  1a24: v_add_co_ci_u32_e64 v73, s0, 0, s1, s0
  1a2c: v_add_nc_u32_e32 v26, 4, v26
  1a30: global_load_dwordx2 v[72:73], v[72:73], off
  1a38: v_lshrrev_b32_e32 v26, v26, v22
  1a3c: v_xor_b32_e32 v22, v26, v22
  1a40: v_mul_lo_u32 v22, v22, s2
  1a48: s_waitcnt vmcnt(0)
  1a4c: v_mul_legacy_f32_e32 v63, v72, v67
  1a50: v_mul_legacy_f32_e32 v66, v72, v66
  1a54: v_mul_legacy_f32_e32 v58, v72, v58
  1a58: v_fmac_f32_e32 v63, v73, v71
  1a5c: v_fmac_f32_e32 v66, v73, v70
  1a60: v_fmac_f32_e32 v58, v73, v69
  1a64: v_mul_legacy_f32_e32 v67, v63, v63
  1a68: v_fmac_f32_e32 v67, v66, v66
  1a6c: v_fmac_f32_e32 v67, v58, v58
  1a70: v_rsq_f32_e32 v26, v67
  1a74: v_lshrrev_b32_e32 v67, 22, v22
  1a78: v_xor_b32_e32 v22, v67, v22
  1a7c: v_mul_legacy_f32_e32 v72, v26, v66
  1a80: v_mul_legacy_f32_e32 v73, v26, v63
  1a84: v_mul_legacy_f32_e32 v74, v26, v58
L_1a88:
  1a88: v_and_b32_e32 v75, 1, v22
  1a8c: s_branch 38                                          ; -> L_1b28
L_1a90:
  1a90: s_lshl_b32 s0, s39, 4
  1a94: v_mov_b32_e32 v1, 0
  1a98: v_add3_u32 v0, s0, v0, -4
  1aa0: buffer_store_dword v1, v0, s[16:19], 0 offen
  1aa8: s_endpgm
L_1aac:
  1aac: v_mov_b32_e32 v75, 0
  1ab0: v_mov_b32_e32 v61, v63
  1ab4: v_mov_b32_e32 v65, v75
  1ab8: v_mov_b32_e32 v62, v63
  1abc: v_mov_b32_e32 v58, v63
  1ac0: s_branch 0x75                                        ; -> L_1c98
L_1ac4:
  1ac4: v_mov_b32_e32 v75, 0
  1ac8: s_cmp_lg_u32 s15, 1
  1acc: s_cbranch_scc0 22                                    ; -> L_1b28
  1ad0: s_cmp_lg_u32 s15, 2
  1ad4: s_cbranch_scc1 0x3d8                                 ; -> L_2a38
  1ad8: v_add_nc_u32_e32 v22, s14, v22
  1adc: s_mov_b32 s13, 0x2c9277b5                            ; 0x2c9277b5=f16(31568,0.071411)
  1ae4: s_mov_b32 s2, 0x108ef2d9                             ; 0x108ef2d9=f16(-14024,0.00055599)
  1aec: v_mul_lo_u32 v22, v22, s13
  1af4: v_add_nc_u32_e32 v22, 0xac564b05, v22                ; 0xac564b05=f16(14.039,-0.067749)
  1afc: v_lshrrev_b32_e32 v26, 28, v22
  1b00: v_add_nc_u32_e32 v26, 4, v26
  1b04: v_lshrrev_b32_e32 v26, v26, v22
  1b08: v_xor_b32_e32 v22, v26, v22
  1b0c: v_mul_lo_u32 v22, v22, s2
  1b14: v_lshrrev_b32_e32 v26, 22, v22
  1b18: v_xor_b32_e32 v22, v26, v22
  1b1c: v_mul_lo_u32 v22, v22, s13
  1b24: s_branch -84                                         ; -> L_19d8
L_1b28:
  1b28: s_buffer_load_dword s0, s[20:23], 36
  1b30: s_mov_b32 s1, 0x42800000                             ; 0x42800000=64f
  1b38: s_waitcnt lgkmcnt(0)
  1b3c: v_add_nc_u32_e32 v15, s0, v15
  1b40: s_mov_b32 s0, 0xc0490fdb                             ; 0xc0490fdb=-3.141593f
  1b48: buffer_load_dword v63, v15, s[20:23], 0 offen
  1b50: v_mul_legacy_f32_e32 v15, v73, v61
  1b54: v_fmac_f32_e32 v15, v72, v62
  1b58: v_fmac_f32_e32 v15, v74, v65
  1b5c: v_fmac_f32_e64 v73, -v15, v61
  1b64: v_fmac_f32_e64 v72, -v15, v62
  1b6c: v_fmac_f32_e64 v74, -v15, v65
  1b74: v_mul_legacy_f32_e32 v22, v73, v73
  1b78: v_fmac_f32_e32 v22, v72, v72
  1b7c: v_fmac_f32_e32 v22, v74, v74
  1b80: s_waitcnt vmcnt(0)
  1b84: v_cvt_f32_ubyte0_e32 v26, v63
  1b88: v_fma_f32 v58, 0x3cc9d9b5, v26, s0                   ; 0x3cc9d9b5=0.02463994f
  1b94: v_rsq_f32_e32 v26, v22
  1b98: v_mul_legacy_f32_e32 v15, 0.15915494, v58
  1b9c: v_trunc_f32_e32 v15, v15
  1ba0: v_mul_legacy_f32_e32 v22, v73, v26
  1ba4: v_fma_f32 v66, v58, 0.15915494, -v15
  1bac: v_mul_legacy_f32_e32 v15, v74, v26
  1bb0: v_mul_legacy_f32_e32 v26, v72, v26
  1bb4: v_mul_legacy_f32_e32 v69, v22, v65
  1bb8: v_cos_f32_e32 v67, v66
  1bbc: v_mul_legacy_f32_e32 v70, v15, v62
  1bc0: v_mul_legacy_f32_e32 v71, v26, v61
  1bc4: v_fma_f32 v61, v15, v61, -v69
  1bcc: v_sin_f32_e32 v66, v66
  1bd0: v_fma_f32 v65, v26, v65, -v70
  1bd8: v_fma_f32 v62, v22, v62, -v71
  1be0: v_mul_legacy_f32_e32 v69, v67, v26
  1be4: v_mul_legacy_f32_e32 v70, v67, v22
  1be8: v_mul_legacy_f32_e32 v67, v67, v15
  1bec: v_fmac_f32_e32 v69, v61, v66
  1bf0: v_fmac_f32_e32 v70, v65, v66
  1bf4: v_fmac_f32_e32 v67, v62, v66
  1bf8: v_add_f32_e64 v61, |v70|, |v69|
  1c00: v_add_f32_e64 v61, v61, |v67|
  1c08: v_rcp_f32_e32 v61, v61
  1c0c: v_mul_legacy_f32_e32 v62, v69, v61
  1c10: v_mul_legacy_f32_e64 v65, v67, -v61 clamp
  1c18: v_mul_legacy_f32_e32 v66, v70, v61
  1c1c: v_cmp_le_f32_e32 vcc_lo, 0, v62
  1c20: v_cndmask_b32_e64 v62, -v65, v65, vcc_lo
  1c28: v_cmp_le_f32_e32 vcc_lo, 0, v66
  1c2c: v_cvt_f32_ubyte2_e32 v66, v63
  1c30: v_fmac_f32_e32 v62, v69, v61
  1c34: v_cndmask_b32_e64 v65, -v65, v65, vcc_lo
  1c3c: v_fmac_f32_e32 v65, v70, v61
  1c40: v_fma_f32 v61, 0x427e0000, v62, s1                   ; 0x427e0000=63.5f
  1c4c: v_fma_f32 v62, 0x427e0000, v65, s1                   ; 0x427e0000=63.5f
  1c58: v_cvt_f32_ubyte1_e32 v65, v63
  1c5c: v_cvt_f32_ubyte3_e32 v63, v63
  1c60: v_cvt_u32_f32_e32 v67, v61
  1c64: v_fma_f32 v61, 0x3cc9d9b5, v66, s0                   ; 0x3cc9d9b5=0.02463994f
  1c70: v_cvt_u32_f32_e32 v69, v62
  1c74: v_fma_f32 v62, 0x3cc9d9b5, v65, s0                   ; 0x3cc9d9b5=0.02463994f
  1c80: v_fma_f32 v63, 0x3cc9d9b5, v63, s0                   ; 0x3cc9d9b5=0.02463994f
  1c8c: v_lshl_or_b32 v65, v69, 7, v67
  1c94: s_nop 0
L_1c98:
  1c98: v_rcp_f32_e32 v67, s26
  1c9c: v_fma_mix_f32 v66, v24, 1.0, -s10 op_sel_hi:[0,0,1]
  1ca4: s_mov_b32 s13, 2
  1ca8: v_fma_f32 v64, 0x40400000, v64, 0.5                  ; 0x40400000=3f
  1cb4: v_lshlrev_b32_sdwa v47, s13, v47 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  1cbc: v_rcp_f32_e32 v69, s25
  1cc0: v_lshlrev_b32_e32 v51, 16, v51
  1cc4: v_cmp_ne_u32_e32 vcc_lo, 0, v75
  1cc8: v_cvt_u32_f32_e32 v64, v64
  1ccc: v_and_b32_e32 v47, 12, v47
  1cd0: v_mul_legacy_f32_e64 v66, v66, v67 clamp
  1cd8: v_fma_mix_f32 v67, v25, 1.0, -s9 op_sel_hi:[0,0,1]
  1ce0: v_rcp_f32_e32 v70, s24
  1ce4: v_lshlrev_b32_e32 v64, 30, v64
  1ce8: v_mov_b32_e32 v73, 0
  1cec: v_cmp_le_f32_e64 s0, 0.5, v66
  1cf4: v_mul_legacy_f32_e64 v67, v67, v69 clamp
  1cfc: v_fma_mix_f32 v69, v23, 1.0, -s11 op_sel_hi:[0,0,1]
  1d04: s_cmp_lt_u32 s39, 3
  1d08: v_cmp_le_f32_e64 s1, 0.5, v67
  1d10: v_mul_legacy_f32_e64 v69, v69, v70 clamp
  1d18: v_cndmask_b32_e64 v70, 0, 0.5, s0
  1d20: s_mov_b32 s0, 16
  1d24: v_cndmask_b32_e64 v71, 0, 0.5, s1
  1d2c: v_cmp_le_f32_e64 s2, 0.5, v69
  1d34: v_fmac_f32_e32 v70, 0x477fff00, v66                  ; 0x477fff00=65535f
  1d3c: v_fmac_f32_e32 v71, 0x477fff00, v67                  ; 0x477fff00=65535f
  1d44: v_cndmask_b32_e64 v72, 0, 0.5, s2
  1d4c: v_cvt_u32_f32_e32 v66, v70
  1d50: v_cvt_u32_f32_e32 v67, v71
  1d54: v_fmac_f32_e32 v72, 0x477fff00, v69                  ; 0x477fff00=65535f
  1d5c: v_lshlrev_b32_e32 v69, 16, v50
  1d60: v_lshlrev_b32_sdwa v50, s0, v50 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  1d68: v_cvt_u32_f32_e32 v71, v72
  1d6c: v_or_b32_e32 v69, v69, v66
  1d70: v_or_b32_e32 v70, v50, v67
  1d74: v_cndmask_b32_e64 v50, 0, 16, vcc_lo
  1d7c: v_or_b32_e32 v71, v71, v51
  1d80: v_lshlrev_b32_e32 v51, 16, v65
  1d84: v_or3_b32 v47, v47, v46, v51
  1d8c: v_or3_b32 v72, v47, v50, v64
  1d94: buffer_store_dwordx4 v[69:72], v0, s[16:19], 0 offen
  1d9c: v_bfrev_b32_e32 v70, 1
  1da0: s_cbranch_scc1 0x23c                                 ; -> L_2694
  1da4: v_rcp_f32_e32 v46, v95
  1da8: v_mov_b32_e32 v70, 0
  1dac: v_add_nc_u32_e32 v50, -16, v0
  1db0: v_bfrev_b32_e32 v51, 1
  1db4: v_mov_b32_e32 v74, v33
  1db8: v_rcp_f32_e32 v47, v12
  1dbc: v_mov_b32_e32 v71, v70
  1dc0: v_mov_b32_e32 v72, v70
  1dc4: v_mov_b32_e32 v73, v32
  1dc8: v_mov_b32_e32 v75, v31
  1dcc: v_readfirstlane_b32 s14, v46
  1dd0: v_mov_b32_e32 v46, v70
  1dd4: s_mov_b32 s0, 0x42800000                             ; 0x42800000=64f
  1ddc: s_movk_i32 s1, 0x7fff
  1de0: s_branch 21                                          ; -> L_1e38
  1de4: s_nop 0
L_1de8:
  1de8: v_mov_b32_e32 v51, v70
  1dec: v_mov_b32_e32 v56, v59
  1df0: v_mov_b32_e32 v59, v60
  1df4: v_mov_b32_e32 v60, v68
  1df8: v_mov_b32_e32 v68, v48
  1dfc: v_mov_b32_e32 v70, v73
  1e00: v_mov_b32_e32 v71, v43
  1e04: v_mov_b32_e32 v72, v42
  1e08: v_mov_b32_e32 v57, v74
  1e0c: v_mov_b32_e32 v55, v44
  1e10: v_mov_b32_e32 v48, v49
  1e14: v_mov_b32_e32 v49, v52
  1e18: v_mov_b32_e32 v52, v64
  1e1c: v_mov_b32_e32 v74, v69
  1e20: v_mov_b32_e32 v73, v66
  1e24: v_mov_b32_e32 v75, v67
  1e28: v_mov_b32_e32 v42, v78
  1e2c: v_mov_b32_e32 v44, v77
  1e30: v_mov_b32_e32 v43, v76
  1e34: s_nop 0
L_1e38:
  1e38: v_cvt_f32_u32_e32 v64, s13
  1e3c: s_andn2_b32 vcc_lo, exec_lo, s8
  1e40: v_mul_legacy_f32_e32 v64, s28, v64
  1e44: v_fma_f32 v64, v64, s14, 0.5
  1e4c: v_cvt_u32_f32_e32 v78, v64
  1e50: s_cbranch_vccnz 99                                   ; -> L_1fe0
  1e54: s_nop 0
  1e58: v_mul_legacy_f32_e64 v64, v13, v47 clamp
  1e60: v_mul_legacy_f32_e32 v66, v18, v6
  1e64: v_mul_legacy_f32_e32 v67, v18, v9
  1e68: v_mul_legacy_f32_e32 v18, v18, v4
  1e6c: v_mul_legacy_f32_e32 v65, 0x40400000, v64            ; 0x40400000=3f
  1e74: v_fmac_f32_e32 v66, v5, v14
  1e78: v_fmac_f32_e32 v67, v8, v14
  1e7c: v_fmac_f32_e32 v18, v2, v14
  1e80: v_trunc_f32_e32 v65, v65
  1e84: v_fmac_f32_e32 v66, v3, v16
  1e88: v_fmac_f32_e32 v67, v7, v16
  1e8c: v_fmac_f32_e32 v18, v1, v16
  1e90: v_cvt_u32_f32_e32 v69, v65
  1e94: v_mul_legacy_f32_e32 v14, v22, v66
  1e98: v_fma_f32 v64, 0x40400000, v64, -v65                 ; 0x40400000=3f
  1ea4: v_add_nc_u32_e32 v76, 1, v69
  1ea8: v_cmp_eq_u32_e32 vcc_lo, 1, v69
  1eac: v_fmac_f32_e32 v14, v26, v67
  1eb0: v_min_u32_e32 v76, 3, v76
  1eb4: v_cndmask_b32_e32 v16, v58, v62, vcc_lo
  1eb8: v_fmac_f32_e32 v14, v15, v18
  1ebc: v_cmp_eq_u32_e32 vcc_lo, 1, v76
  1ec0: v_fmac_f32_e64 v22, -v14, v66
  1ec8: v_fmac_f32_e64 v26, -v14, v67
  1ed0: v_fmac_f32_e64 v15, -v14, v18
  1ed8: v_cndmask_b32_e32 v77, v58, v62, vcc_lo
  1edc: v_cmp_eq_u32_e32 vcc_lo, 2, v69
  1ee0: v_cndmask_b32_e32 v16, v16, v61, vcc_lo
  1ee4: v_cmp_eq_u32_e32 vcc_lo, 2, v76
  1ee8: v_cndmask_b32_e32 v77, v77, v61, vcc_lo
  1eec: v_cmp_eq_u32_e32 vcc_lo, 3, v69
  1ef0: v_cndmask_b32_e32 v16, v16, v63, vcc_lo
  1ef4: v_cmp_eq_u32_e32 vcc_lo, 3, v76
  1ef8: v_mul_legacy_f32_e32 v76, v22, v22
  1efc: v_cndmask_b32_e32 v69, v77, v63, vcc_lo
  1f00: v_fmac_f32_e32 v76, v26, v26
  1f04: v_sub_f32_e32 v65, v69, v16
  1f08: v_fmac_f32_e32 v76, v15, v15
  1f0c: v_fmac_f32_e32 v16, v65, v64
  1f10: v_rsq_f32_e32 v64, v76
  1f14: v_mul_legacy_f32_e32 v14, 0.15915494, v16
  1f18: v_trunc_f32_e32 v14, v14
  1f1c: v_mul_legacy_f32_e32 v15, v15, v64
  1f20: v_mul_legacy_f32_e32 v22, v22, v64
  1f24: v_mul_legacy_f32_e32 v26, v26, v64
  1f28: v_fma_f32 v14, v16, 0.15915494, -v14
  1f30: v_mul_legacy_f32_e32 v65, v15, v67
  1f34: v_mul_legacy_f32_e32 v64, v22, v18
  1f38: v_mul_legacy_f32_e32 v69, v26, v66
  1f3c: v_cos_f32_e32 v16, v14
  1f40: v_fma_f32 v18, v26, v18, -v65
  1f48: v_fma_f32 v64, v15, v66, -v64
  1f50: v_fma_f32 v67, v22, v67, -v69
  1f58: v_sin_f32_e32 v14, v14
  1f5c: v_mul_legacy_f32_e32 v65, v16, v26
  1f60: v_mul_legacy_f32_e32 v66, v16, v22
  1f64: v_mul_legacy_f32_e32 v16, v16, v15
  1f68: v_fmac_f32_e32 v65, v64, v14
  1f6c: v_fmac_f32_e32 v66, v18, v14
  1f70: v_fmac_f32_e32 v16, v67, v14
  1f74: v_add_f32_e64 v14, |v66|, |v65|
  1f7c: v_add_f32_e64 v14, v14, |v16|
  1f84: v_rcp_f32_e32 v14, v14
  1f88: v_mul_legacy_f32_e32 v18, v65, v14
  1f8c: v_mul_legacy_f32_e64 v16, v16, -v14 clamp
  1f94: v_mul_legacy_f32_e32 v64, v66, v14
  1f98: v_cmp_le_f32_e32 vcc_lo, 0, v18
  1f9c: v_cndmask_b32_e64 v18, -v16, v16, vcc_lo
  1fa4: v_cmp_le_f32_e32 vcc_lo, 0, v64
  1fa8: v_fmac_f32_e32 v18, v65, v14
  1fac: v_cndmask_b32_e64 v16, -v16, v16, vcc_lo
  1fb4: v_fmac_f32_e32 v16, v66, v14
  1fb8: v_fma_f32 v14, 0x427e0000, v18, s0                   ; 0x427e0000=63.5f
  1fc4: v_fma_f32 v16, 0x427e0000, v16, s0                   ; 0x427e0000=63.5f
  1fd0: v_cvt_u32_f32_e32 v14, v14
  1fd4: v_cvt_u32_f32_e32 v16, v16
  1fd8: v_lshl_or_b32 v65, v16, 7, v14
L_1fe0:
  1fe0: v_add_nc_u32_e32 v14, v78, v10
  1fe4: v_mov_b32_e32 v85, s5
  1fe8: v_mul_legacy_f32_e32 v51, 0.5, v51
  1fec: v_mul_legacy_f32_e32 v56, 0.5, v56
  1ff0: v_cvt_f16_f32_sdwa v21, v21 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  1ff8: v_lshl_add_u32 v14, v14, 3, s37
  2000: v_cvt_f16_f32_sdwa v19, v19 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  2008: v_cvt_f16_f32_sdwa v17, v17 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  2010: buffer_load_dwordx2 v[81:82], v14, s[20:23], 0 offen
  2018: v_add_nc_u32_e32 v14, s13, v11
  201c: v_lshl_add_u32 v14, v14, 4, s12
  2024: buffer_load_dwordx4 v[77:80], v14, s[16:19], 0 offen
  202c: s_waitcnt vmcnt(1)
  2030: v_fma_mix_f32 v42, v82, 1.0, -v42 op_sel_hi:[1,0,0]
  2038: s_waitcnt vmcnt(0)
  203c: v_and_b32_e32 v14, 0x1fffff, v77
  2044: v_lshrrev_b32_e32 v18, 21, v77
  2048: v_cvt_f32_u32_e32 v14, v14
  204c: v_mul_legacy_f32_e32 v14, 0x35000004, v14            ; 0x35000004=4.768374e-07f
  2054: v_fma_f32 v64, v14, s26, s30
  205c: v_sub_f32_e32 v14, v64, v52
  2060: v_lshlrev_b32_e32 v52, 11, v78
  2064: v_mul_legacy_f32_e32 v16, v14, v14
  2068: v_and_or_b32 v18, v52, 0x1ff800, v18
  2074: v_cvt_f32_u32_e32 v18, v18
  2078: v_mul_legacy_f32_e32 v18, 0x35000004, v18            ; 0x35000004=4.768374e-07f
  2080: v_fma_f32 v52, v18, s25, s29
  2088: v_sub_f32_e32 v18, v52, v49
  208c: v_lshrrev_b32_e32 v49, 10, v78
  2090: v_fmac_f32_e32 v16, v18, v18
  2094: v_cvt_f32_u32_e32 v49, v49
  2098: v_mul_legacy_f32_e32 v49, 0x34800002, v49            ; 0x34800002=2.384186e-07f
  20a0: v_fma_f32 v49, v49, s24, s27
  20a8: v_sub_f32_e32 v48, v49, v48
  20ac: v_fmac_f32_e32 v16, v48, v48
  20b0: v_sqrt_f32_e32 v66, v16
  20b4: v_max_f32_e32 v16, 0x34000000, v16                   ; 0x34000000=1.192093e-07f
  20bc: v_rsq_f32_e32 v16, v16
  20c0: v_max_f32_e32 v76, 0x3a800000, v66                   ; 0x3a800000=0.0009765625f
  20c8: v_mul_legacy_f32_e32 v66, v16, v18
  20cc: v_mul_legacy_f32_e32 v67, v16, v14
  20d0: v_mul_legacy_f32_e32 v69, v16, v48
  20d4: v_fmac_f32_e32 v35, v66, v76
  20d8: v_fmac_f32_e32 v34, v67, v76
  20dc: v_fmac_f32_e32 v36, v69, v76
  20e0: v_sub_f32_e32 v77, v35, v40
  20e4: v_sub_f32_e32 v14, v34, v39
  20e8: v_sub_f32_e32 v76, v36, v41
  20ec: v_mul_legacy_f32_e32 v18, v77, v77
  20f0: v_fmac_f32_e32 v18, v14, v14
  20f4: v_fmac_f32_e32 v18, v76, v76
  20f8: v_sqrt_f32_e32 v16, v18
  20fc: v_sub_f32_e32 v18, v12, v38
  2100: v_max_f32_e32 v18, 0, v18
  2104: v_max_f32_e32 v16, 0x34000000, v16                   ; 0x34000000=1.192093e-07f
  210c: v_rcp_f32_e32 v78, v16
  2110: v_min_f32_e32 v16, v16, v18
  2114: v_cmp_lt_f32_e32 vcc_lo, 0x3a800000, v16             ; 0x3a800000=0.0009765625f
  211c: v_mul_legacy_f32_e32 v14, v14, v78
  2120: v_cndmask_b32_e32 v83, 0, v16, vcc_lo
  2124: v_mul_legacy_f32_e32 v76, v76, v78
  2128: v_fmac_f32_e32 v39, v14, v83
  212c: v_fma_mix_f32 v14, v81, 1.0, -v43 op_sel_hi:[1,0,0]
  2134: v_fma_mix_f32 v43, v81, 1.0, -v44 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  213c: v_fmac_f32_e32 v41, v76, v83
  2140: v_add_f32_e32 v38, v83, v38
  2144: v_mul_legacy_f32_e32 v16, v14, v14
  2148: v_fmac_f32_e32 v16, v43, v43
  214c: v_fmac_f32_e32 v16, v42, v42
  2150: v_sqrt_f32_e32 v16, v16
  2154: v_max_f32_e32 v44, 0x34000000, v16                   ; 0x34000000=1.192093e-07f
  215c: v_rcp_f32_e32 v16, v44
  2160: v_mul_legacy_f32_e32 v18, v16, v14
  2164: v_mul_legacy_f32_e32 v14, v16, v43
  2168: v_mul_legacy_f32_e32 v16, v16, v42
  216c: v_sub_f32_e32 v42, v12, v13
  2170: v_max_f32_e32 v42, 0, v42
  2174: v_min_f32_e32 v42, v44, v42
  2178: v_cmp_lt_f32_e32 vcc_lo, 0x3a800000, v42             ; 0x3a800000=0.0009765625f
  2180: v_cndmask_b32_e32 v84, 0, v42, vcc_lo
  2184: v_add_f32_e32 v13, v84, v13
  2188: v_fmac_f32_e32 v27, v84, v33
  218c: v_fmac_f32_e32 v29, v84, v32
  2190: v_fmac_f32_e32 v28, v84, v31
  2194: v_mul_legacy_f32_e64 v42, v13, v53 clamp
  219c: v_sub_f32_e32 v76, v41, v27
  21a0: v_mul_legacy_f32_e32 v42, 0x41700000, v42            ; 0x41700000=15f
  21a8: v_cvt_u32_f32_e32 v43, v42
  21ac: v_fract_f32_e32 v42, v42
  21b0: v_add_nc_u32_e32 v44, 1, v43
  21b4: v_mul_legacy_f32_e32 v42, 0x3b808081, v42            ; 0x3b808081=0.003921569f
  21bc: v_min_u32_e32 v44, 15, v44
  21c0: v_lshlrev_b32_e32 v48, 3, v44
  21c4: v_lshrrev_b32_e32 v44, 2, v44
  21c8: v_and_b32_e32 v48, 24, v48
  21cc: v_cmp_eq_u32_e32 vcc_lo, 1, v44
  21d0: v_cndmask_b32_e32 v86, s4, v85, vcc_lo
  21d4: v_cmp_eq_u32_e32 vcc_lo, 2, v44
  21d8: v_cndmask_b32_e64 v86, v86, s6, vcc_lo
  21e0: v_cmp_eq_u32_e32 vcc_lo, 3, v44
  21e4: v_cndmask_b32_e64 v44, v86, s7, vcc_lo
  21ec: v_sub_f32_e32 v86, v39, v28
  21f0: v_lshrrev_b32_e32 v44, v48, v44
  21f4: v_lshlrev_b32_e32 v48, 3, v43
  21f8: v_lshrrev_b32_e32 v43, 2, v43
  21fc: v_cvt_f32_ubyte0_e32 v44, v44
  2200: v_and_b32_e32 v48, 24, v48
  2204: v_cmp_eq_u32_e32 vcc_lo, 1, v43
  2208: v_cndmask_b32_e32 v85, s4, v85, vcc_lo
  220c: v_cmp_eq_u32_e32 vcc_lo, 2, v43
  2210: v_cndmask_b32_e64 v85, v85, s6, vcc_lo
  2218: v_cmp_eq_u32_e32 vcc_lo, 3, v43
  221c: v_cndmask_b32_e64 v43, v85, s7, vcc_lo
  2224: v_lshrrev_b32_e32 v43, v48, v43
  2228: v_mul_legacy_f32_e32 v48, v69, v75
  222c: v_cvt_f32_ubyte0_e32 v43, v43
  2230: v_fma_f32 v48, v67, v74, -v48
  2238: v_sub_f32_e32 v44, v44, v43
  223c: v_fma_f32 v85, 0xbb808081, v43, 1.0                  ; 0xbb808081=-0.003921569f
  2248: v_mul_legacy_f32_e32 v43, v66, v74
  224c: v_fmac_f32_e64 v85, -v42, v44
  2254: v_mul_legacy_f32_e32 v42, v73, v66
  2258: v_fma_f32 v43, v69, v73, -v43
  2260: v_mul_legacy_f32_e32 v73, v67, v73
  2264: v_fma_f32 v44, v85, v30, v28
  226c: v_fmac_f32_e32 v42, v75, v67
  2270: v_fma_f32 v73, v66, v75, -v73
  2278: v_fmac_f32_e32 v42, v74, v69
  227c: v_mul_legacy_f32_e32 v74, v48, v48
  2280: v_mul_legacy_f32_e32 v75, v73, v73
  2284: v_fmac_f32_e32 v74, v43, v43
  2288: v_fma_f32 v87, v42, v42, v75
  2290: v_add_f32_e32 v87, v74, v87
  2294: v_max_f32_e32 v87, 0, v87
  2298: v_sqrt_f32_e32 v87, v87
  229c: v_add_f32_e32 v87, v87, v42
  22a0: v_fmac_f32_e32 v75, v87, v87
  22a4: v_add_f32_e32 v42, v74, v75
  22a8: v_sqrt_f32_e32 v42, v42
  22ac: v_max_f32_e32 v42, 0x358637bd, v42                   ; 0x358637bd=1e-06f
  22b4: v_rcp_f32_e32 v74, v42
  22b8: v_mul_legacy_f32_e32 v88, v74, v43
  22bc: v_mul_legacy_f32_e32 v89, v74, v73
  22c0: v_mul_legacy_f32_e32 v48, v74, v48
  22c4: v_mul_legacy_f32_e32 v74, v74, v87
  22c8: v_mul_legacy_f32_e32 v43, v88, v70
  22cc: v_mul_legacy_f32_e32 v42, v89, v71
  22d0: v_mul_legacy_f32_e32 v75, v48, v72
  22d4: v_fma_f32 v43, v89, v72, -v43
  22dc: v_fma_f32 v42, v48, v70, -v42
  22e4: v_fma_f32 v73, v88, v71, -v75
  22ec: v_fmac_f32_e32 v43, v74, v71
  22f0: v_fmac_f32_e32 v42, v74, v72
  22f4: v_fmac_f32_e32 v73, v74, v70
  22f8: v_fmac_f32_e32 v43, v48, v68
  22fc: v_mul_legacy_f32_e32 v48, v48, v71
  2300: v_fmac_f32_e32 v42, v88, v68
  2304: v_fmac_f32_e32 v73, v89, v68
  2308: v_mul_legacy_f32_e32 v87, v71, v43
  230c: v_fmac_f32_e32 v48, v88, v72
  2310: v_mul_legacy_f32_e32 v71, 0.5, v71
  2314: v_mul_legacy_f32_e32 v93, v43, v28
  2318: v_fmac_f32_e32 v87, v72, v42
  231c: v_fmac_f32_e32 v48, v89, v70
  2320: v_mul_legacy_f32_e32 v72, 0.5, v72
  2324: v_fma_f32 v93, v42, v29, -v93
  232c: v_fma_f32 v48, v74, v68, -v48
  2334: v_fmac_f32_e32 v87, v68, v48
  2338: v_mul_legacy_f32_e32 v68, 0.5, v68
  233c: v_fmac_f32_e32 v93, v48, v27
  2340: v_fmac_f32_e32 v87, v70, v73
  2344: v_mul_legacy_f32_e32 v70, 0.5, v70
  2348: v_cmp_gt_f32_e32 vcc_lo, 0, v87
  234c: v_cndmask_b32_e64 v75, 0.5, -0.5, vcc_lo
  2354: v_fmac_f32_e32 v71, v75, v43
  2358: v_fmac_f32_e32 v72, v75, v42
  235c: v_fmac_f32_e32 v68, v75, v48
  2360: v_fmac_f32_e32 v70, v75, v73
  2364: v_mul_legacy_f32_e32 v74, v71, v71
  2368: v_fmac_f32_e32 v74, v72, v72
  236c: v_fmac_f32_e32 v74, v68, v68
  2370: v_fmac_f32_e32 v74, v70, v70
  2374: v_sqrt_f32_e32 v74, v74
  2378: v_max_f32_e32 v74, 0x358637bd, v74                   ; 0x358637bd=1e-06f
  2380: v_rcp_f32_e32 v87, v74
  2384: v_fma_f32 v74, v85, v45, v29
  238c: v_mul_legacy_f32_e32 v92, v68, v87
  2390: v_mul_legacy_f32_e32 v68, v77, v78
  2394: v_mul_legacy_f32_e32 v77, v42, v27
  2398: v_mul_legacy_f32_e32 v71, v71, v87
  239c: v_mul_legacy_f32_e32 v89, v70, v87
  23a0: v_mul_legacy_f32_e32 v72, v72, v87
  23a4: v_fmac_f32_e32 v40, v68, v83
  23a8: v_mul_legacy_f32_e32 v68, v73, v29
  23ac: v_fma_f32 v77, v73, v28, -v77
  23b4: v_mul_legacy_f32_e32 v70, v71, v55
  23b8: v_mul_legacy_f32_e32 v78, 0.5, v60
  23bc: v_mul_legacy_f32_e32 v90, v89, v57
  23c0: v_fma_f32 v68, v43, v27, -v68
  23c8: v_fmac_f32_e32 v77, v48, v29
  23cc: v_fma_f32 v91, v72, v57, -v70
  23d4: v_mul_legacy_f32_e32 v88, v72, v54
  23d8: v_fmac_f32_e32 v68, v48, v28
  23dc: v_mul_legacy_f32_e32 v84, v77, v73
  23e0: v_fmac_f32_e32 v91, v92, v54
  23e4: v_mul_legacy_f32_e32 v70, v68, v43
  23e8: v_fma_f32 v84, v93, v43, -v84
  23f0: v_fma_f32 v70, v77, v42, -v70
  23f8: v_mul_legacy_f32_e32 v77, v93, v42
  23fc: v_fmac_f32_e32 v86, -2.0, v84
  2400: v_fmac_f32_e32 v76, -2.0, v70
  2404: v_fma_f32 v68, v68, v73, -v77
  240c: v_sub_f32_e32 v77, v40, v29
  2410: v_mul_legacy_f32_e32 v84, v86, v73
  2414: v_mul_legacy_f32_e32 v70, v76, v43
  2418: v_fmac_f32_e32 v77, -2.0, v68
  241c: v_fma_f32 v60, v76, v42, -v84
  2424: v_mul_legacy_f32_e32 v84, 0.5, v59
  2428: v_mul_legacy_f32_e32 v59, v77, v43
  242c: v_fma_f32 v68, v77, v73, -v70
  2434: v_fmac_f32_e64 v60, v77, v48 div:2
  243c: v_fmac_f32_e32 v59, v86, v42
  2440: v_fmac_f32_e64 v68, v86, v48 div:2
  2448: v_fmac_f32_e32 v84, v60, v75
  244c: v_fmac_f32_e32 v59, v76, v73
  2450: v_fmac_f32_e32 v78, v68, v75
  2454: v_mul_legacy_f32_e32 v94, v84, v87
  2458: v_mul_legacy_f32_e32 v70, -0.5, v59
  245c: v_mul_legacy_f32_e32 v93, v78, v87
  2460: v_fmac_f32_e32 v51, v75, v70
  2464: v_mul_legacy_f32_e32 v51, v51, v87
  2468: v_mul_legacy_f32_e32 v59, v51, v71
  246c: v_fma_f32 v95, -v91, v72, -v59
  2474: v_mul_legacy_f32_e32 v59, v77, v42
  2478: v_fma_f32 v59, v86, v43, -v59
  2480: v_fma_f32 v86, v89, v55, -v88
  2488: v_fmac_f32_e64 v59, v76, v48 div:2
  2490: v_fma_f32 v76, v71, v54, -v90
  2498: v_fmac_f32_e32 v86, v92, v57
  249c: v_fmac_f32_e32 v56, v59, v75
  24a0: v_fmac_f32_e32 v76, v92, v55
  24a4: v_sub_f32_e32 v55, v55, v24
  24a8: v_mul_legacy_f32_e32 v75, v56, v87
  24ac: v_fma_f32 v77, v78, v87, v76
  24b4: v_fma_f32 v56, v56, v87, v91
  24bc: v_fmac_f32_e64 v95, -v75, v72
  24c4: v_fmac_f32_e32 v95, v94, v92
  24c8: v_fmac_f32_e32 v95, v77, v89
  24cc: v_sub_f32_e32 v77, v57, v25
  24d0: v_mul_legacy_f32_e32 v57, v51, v72
  24d4: v_mul_legacy_f32_e32 v51, v51, v89
  24d8: v_fmac_f32_e32 v77, 2.0, v95
  24dc: v_fma_f32 v57, -v86, v89, -v57
  24e4: v_fma_f32 v51, -v76, v71, -v51
  24ec: v_fmac_f32_e32 v86, v84, v87
  24f0: v_cvt_f32_f16_e32 v76, v81
  24f4: v_mul_legacy_f32_e32 v78, v77, v77
  24f8: v_fmac_f32_e64 v57, -v94, v89
  2500: v_fmac_f32_e64 v51, -v93, v71
  2508: v_fmac_f32_e32 v57, v93, v92
  250c: v_fmac_f32_e32 v51, v75, v92
  2510: v_fmac_f32_e32 v57, v56, v71
  2514: v_fmac_f32_e32 v51, v86, v72
  2518: v_sub_f32_e32 v56, v54, v23
  251c: v_fmac_f32_e32 v55, 2.0, v57
  2520: v_sub_f32_e32 v57, v12, v46
  2524: v_fmac_f32_e32 v56, 2.0, v51
  2528: v_fmac_f32_e32 v78, v55, v55
  252c: v_max_f32_e32 v57, 0, v57
  2530: v_fmac_f32_e32 v78, v56, v56
  2534: v_sqrt_f32_e32 v51, v78
  2538: v_cvt_f32_f16_e32 v78, v82
  253c: v_max_f32_e32 v51, 0x34000000, v51                   ; 0x34000000=1.192093e-07f
  2544: v_rcp_f32_e32 v54, v51
  2548: v_min_f32_e32 v51, v51, v57
  254c: v_cmp_lt_f32_e32 vcc_lo, 0x3a800000, v51             ; 0x3a800000=0.0009765625f
  2554: v_cndmask_b32_e32 v51, 0, v51, vcc_lo
  2558: v_mul_legacy_f32_e32 v57, v51, v54
  255c: v_add_f32_e32 v46, v51, v46
  2560: v_fmac_f32_e32 v24, v57, v55
  2564: v_rcp_f32_e32 v55, s26
  2568: v_fmac_f32_e32 v25, v57, v77
  256c: v_fmac_f32_e32 v23, v57, v56
  2570: v_cvt_f32_f16_sdwa v77, v81 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  2578: v_fma_mix_f32 v54, v24, 1.0, -s10 op_sel_hi:[0,0,1]
  2580: v_mul_legacy_f32_e64 v54, v54, v55 clamp
  2588: v_cmp_le_f32_e32 vcc_lo, 0.5, v54
  258c: v_cndmask_b32_e64 v55, 0, 0.5, vcc_lo
  2594: v_fmac_f32_e32 v55, 0x477fff00, v54                  ; 0x477fff00=65535f
  259c: v_cvt_u32_f32_e32 v54, v55
  25a0: v_rcp_f32_e32 v55, s25
  25a4: v_or_b32_e32 v54, v21, v54
  25a8: v_fma_mix_f32 v21, v25, 1.0, -s9 op_sel_hi:[0,0,1]
  25b0: v_mul_legacy_f32_e64 v21, v21, v55 clamp
  25b8: v_cmp_le_f32_e32 vcc_lo, 0.5, v21
  25bc: v_cndmask_b32_e64 v55, 0, 0.5, vcc_lo
  25c4: v_fmac_f32_e32 v55, 0x477fff00, v21                  ; 0x477fff00=65535f
  25cc: v_cvt_u32_f32_e32 v21, v55
  25d0: v_or_b32_e32 v55, v19, v21
  25d4: v_rcp_f32_e32 v21, s24
  25d8: v_fma_mix_f32 v19, v23, 1.0, -s11 op_sel_hi:[0,0,1]
  25e0: v_mul_legacy_f32_e64 v19, v19, v21 clamp
  25e8: v_cmp_le_f32_e32 vcc_lo, 0.5, v19
  25ec: v_cndmask_b32_e64 v21, 0, 0.5, vcc_lo
  25f4: v_fmac_f32_e32 v21, 0x477fff00, v19                  ; 0x477fff00=65535f
  25fc: v_cvt_u32_f32_e32 v19, v21
  2600: v_cvt_f32_f16_e32 v21, v79
  2604: v_or_b32_e32 v56, v19, v17
  2608: v_max_f32_e64 v19, v20, v20 clamp
  2610: v_cvt_f16_f32_e32 v17, v46
  2614: v_lshlrev_b32_e32 v20, 16, v65
  2618: v_fma_f32 v19, 0x40400000, v19, 0.5                  ; 0x40400000=3f
  2624: v_and_b32_e32 v17, 0xffff, v17
  262c: v_cvt_u32_f32_e32 v19, v19
  2630: v_lshlrev_b32_e32 v19, 30, v19
  2634: v_or3_b32 v57, v19, v20, v17
  263c: v_lshl_add_u32 v17, s13, 4, v50
  2644: v_cvt_f32_f16_sdwa v19, v79 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  264c: s_add_i32 s13, s13, 1
  2650: s_cmp_eq_u32 s13, s39
  2654: buffer_store_dwordx4 v[54:57], v17, s[16:19], 0 offen
  265c: v_and_b32_sdwa v17, v80, s1 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  2664: v_fma_f32 v54, v85, v37, v27
  266c: v_cvt_f32_f16_e32 v20, v17
  2670: v_cvt_f32_f16_e32 v17, v80
  2674: s_cbranch_scc0 -548                                  ; -> L_1de8
  2678: v_mov_b32_e32 v56, v59
  267c: v_mov_b32_e32 v59, v60
  2680: v_mov_b32_e32 v60, v68
  2684: v_mov_b32_e32 v68, v48
  2688: v_mov_b32_e32 v57, v74
  268c: v_mov_b32_e32 v55, v44
  2690: s_branch 3                                           ; -> L_26a0
L_2694:
  2694: v_mov_b32_e32 v43, v73
  2698: v_mov_b32_e32 v42, v73
  269c: v_mov_b32_e32 v46, v73
L_26a0:
  26a0: v_mul_legacy_f32_e32 v27, v43, v55
  26a4: v_mul_legacy_f32_e32 v29, v73, v57
  26a8: v_mul_legacy_f32_e32 v30, v42, v54
  26ac: v_mul_legacy_f32_e32 v28, v60, v43
  26b0: v_sub_f32_e32 v32, v54, v23
  26b4: v_fma_f32 v35, v42, v57, -v27
  26bc: v_fma_f32 v10, v43, v54, -v29
  26c4: v_fma_f32 v27, v73, v55, -v30
  26cc: v_mul_legacy_f32_e32 v30, v59, v73
  26d0: v_fmac_f32_e32 v35, v68, v54
  26d4: v_fmac_f32_e32 v10, v68, v55
  26d8: v_fmac_f32_e32 v27, v68, v57
  26dc: v_mul_legacy_f32_e32 v29, v35, v42
  26e0: v_fma_f32 v39, -v10, v43, -v28
  26e8: v_fma_f32 v28, v60, v68, -v30
  26f0: v_add_f32_e32 v33, v27, v59
  26f4: v_add_f32_e32 v11, v10, v60
  26f8: v_fma_f32 v29, v59, v68, -v29
  2700: v_fmac_f32_e32 v39, v56, v68
  2704: v_fmac_f32_e64 v28, -v27, v73
  270c: v_sub_f32_e32 v27, v57, v25
  2710: v_add_f32_e32 v10, v56, v35
  2714: v_fmac_f32_e64 v29, -v56, v42
  271c: v_fmac_f32_e64 v39, -v70, v73
  2724: v_fmac_f32_e64 v28, -v70, v42
  272c: v_fmac_f32_e64 v29, -v70, v43
  2734: v_fmac_f32_e32 v39, v33, v42
  2738: v_fmac_f32_e32 v28, v10, v43
  273c: v_fmac_f32_e32 v29, v11, v73
  2740: v_fmac_f32_e32 v32, 2.0, v39
  2744: v_sub_f32_e32 v11, v55, v24
  2748: v_fmac_f32_e32 v27, 2.0, v29
  274c: v_mul_legacy_f32_e32 v10, v32, v32
  2750: v_fmac_f32_e32 v11, 2.0, v28
  2754: v_sub_f32_e32 v28, v12, v46
  2758: v_fmac_f32_e32 v10, v27, v27
  275c: v_max_f32_e32 v28, 0, v28
  2760: v_fmac_f32_e32 v10, v11, v11
  2764: v_sqrt_f32_e32 v10, v10
  2768: v_max_f32_e32 v10, 0x34000000, v10                   ; 0x34000000=1.192093e-07f
  2770: v_rcp_f32_e32 v29, v10
  2774: v_min_f32_e32 v10, v10, v28
  2778: v_cmp_lt_f32_e32 vcc_lo, 0x3a800000, v10             ; 0x3a800000=0.0009765625f
  2780: v_mul_legacy_f32_e32 v11, v29, v11
  2784: v_cndmask_b32_e32 v28, 0, v10, vcc_lo
  2788: v_mul_legacy_f32_e32 v27, v29, v27
  278c: v_mul_legacy_f32_e32 v29, v29, v32
  2790: s_andn2_b32 vcc_lo, exec_lo, s8
  2794: v_add_f32_e32 v10, v28, v46
  2798: v_fmac_f32_e32 v24, v11, v28
  279c: v_fmac_f32_e32 v25, v27, v28
  27a0: v_fmac_f32_e32 v23, v29, v28
  27a4: s_cbranch_vccnz 0x65                                 ; -> L_293c
  27a8: v_rcp_f32_e32 v11, v12
  27ac: v_mul_legacy_f32_e32 v29, v18, v6
  27b0: v_mul_legacy_f32_e32 v4, v18, v4
  27b4: v_mul_legacy_f32_e32 v9, v18, v9
  27b8: s_mov_b32 s0, 0x42800000                             ; 0x42800000=64f
  27c0: v_fmac_f32_e32 v29, v5, v14
  27c4: v_fmac_f32_e32 v4, v2, v14
  27c8: v_fmac_f32_e32 v9, v8, v14
  27cc: v_mul_legacy_f32_e64 v11, v13, v11 clamp
  27d4: v_fmac_f32_e32 v29, v3, v16
  27d8: v_fmac_f32_e32 v4, v1, v16
  27dc: v_fmac_f32_e32 v9, v7, v16
  27e0: v_mul_legacy_f32_e32 v13, 0x40400000, v11            ; 0x40400000=3f
  27e8: v_mul_legacy_f32_e32 v3, v22, v29
  27ec: v_trunc_f32_e32 v13, v13
  27f0: v_fmac_f32_e32 v3, v26, v9
  27f4: v_cvt_u32_f32_e32 v5, v13
  27f8: v_fmac_f32_e32 v3, v15, v4
  27fc: v_add_nc_u32_e32 v2, 1, v5
  2800: v_cmp_eq_u32_e32 vcc_lo, 1, v5
  2804: v_fmac_f32_e64 v22, -v3, v29
  280c: v_fmac_f32_e64 v26, -v3, v9
  2814: v_fmac_f32_e64 v15, -v3, v4
  281c: v_min_u32_e32 v2, 3, v2
  2820: v_cndmask_b32_e32 v27, v58, v62, vcc_lo
  2824: v_cmp_eq_u32_e32 vcc_lo, 1, v2
  2828: v_cndmask_b32_e32 v7, v58, v62, vcc_lo
  282c: v_cmp_eq_u32_e32 vcc_lo, 2, v5
  2830: v_cndmask_b32_e32 v1, v27, v61, vcc_lo
  2834: v_cmp_eq_u32_e32 vcc_lo, 2, v2
  2838: v_cndmask_b32_e32 v6, v7, v61, vcc_lo
  283c: v_cmp_eq_u32_e32 vcc_lo, 3, v5
  2840: v_mul_legacy_f32_e32 v5, v22, v22
  2844: v_fma_f32 v7, 0x40400000, v11, -v13                  ; 0x40400000=3f
  2850: v_cndmask_b32_e32 v1, v1, v63, vcc_lo
  2854: v_cmp_eq_u32_e32 vcc_lo, 3, v2
  2858: v_fmac_f32_e32 v5, v26, v26
  285c: v_cndmask_b32_e32 v2, v6, v63, vcc_lo
  2860: v_fmac_f32_e32 v5, v15, v15
  2864: v_sub_f32_e32 v2, v2, v1
  2868: v_rsq_f32_e32 v13, v5
  286c: v_fmac_f32_e32 v1, v2, v7
  2870: v_mul_legacy_f32_e32 v2, 0.15915494, v1
  2874: v_mul_legacy_f32_e32 v14, v15, v13
  2878: v_mul_legacy_f32_e32 v18, v26, v13
  287c: v_trunc_f32_e32 v2, v2
  2880: v_mul_legacy_f32_e32 v11, v14, v9
  2884: v_mul_legacy_f32_e32 v15, v18, v29
  2888: v_fma_f32 v1, v1, 0.15915494, -v2
  2890: v_mul_legacy_f32_e32 v2, v22, v13
  2894: v_fma_f32 v11, v18, v4, -v11
  289c: v_cos_f32_e32 v7, v1
  28a0: v_mul_legacy_f32_e32 v8, v2, v4
  28a4: v_sin_f32_e32 v1, v1
  28a8: v_fma_f32 v6, v14, v29, -v8
  28b0: v_mul_legacy_f32_e32 v3, v7, v18
  28b4: v_mul_legacy_f32_e32 v18, v7, v2
  28b8: v_fma_f32 v2, v2, v9, -v15
  28c0: v_mul_legacy_f32_e32 v4, v7, v14
  28c4: v_fmac_f32_e32 v3, v6, v1
  28c8: v_fmac_f32_e32 v18, v11, v1
  28cc: v_fmac_f32_e32 v4, v2, v1
  28d0: v_add_f32_e64 v7, |v18|, |v3|
  28d8: v_add_f32_e64 v1, v7, |v4|
  28e0: v_rcp_f32_e32 v1, v1
  28e4: v_mul_legacy_f32_e32 v2, v3, v1
  28e8: v_mul_legacy_f32_e64 v4, v4, -v1 clamp
  28f0: v_mul_legacy_f32_e32 v5, v18, v1
  28f4: v_cmp_le_f32_e32 vcc_lo, 0, v2
  28f8: v_cndmask_b32_e64 v2, -v4, v4, vcc_lo
  2900: v_cmp_le_f32_e32 vcc_lo, 0, v5
  2904: v_fmac_f32_e32 v2, v3, v1
  2908: v_cndmask_b32_e64 v4, -v4, v4, vcc_lo
  2910: v_fmac_f32_e32 v4, v18, v1
  2914: v_fma_f32 v1, 0x427e0000, v2, s0                     ; 0x427e0000=63.5f
  2920: v_fma_f32 v2, 0x427e0000, v4, s0                     ; 0x427e0000=63.5f
  292c: v_cvt_u32_f32_e32 v1, v1
  2930: v_cvt_u32_f32_e32 v2, v2
  2934: v_lshl_or_b32 v65, v2, 7, v1
L_293c:
  293c: v_rcp_f32_e32 v1, s26
  2940: v_fma_mix_f32 v4, v24, 1.0, -s10 op_sel_hi:[0,0,1]
  2948: v_fma_mix_f32 v5, v25, 1.0, -s9 op_sel_hi:[0,0,1]
  2950: v_fma_mix_f32 v6, v23, 1.0, -s11 op_sel_hi:[0,0,1]
  2958: v_add3_u32 v0, s3, v0, -16
  2960: v_rcp_f32_e32 v2, s25
  2964: v_mul_legacy_f32_e64 v11, v4, v1 clamp
  296c: v_rcp_f32_e32 v3, s24
  2970: v_max_f32_e64 v4, v20, v20 clamp
  2978: v_mul_legacy_f32_e64 v15, v5, v2 clamp
  2980: v_cmp_le_f32_e32 vcc_lo, 0.5, v11
  2984: v_fma_f32 v4, 0x40400000, v4, 0.5                    ; 0x40400000=3f
  2990: v_cndmask_b32_e64 v5, 0, 0.5, vcc_lo
  2998: v_mul_legacy_f32_e64 v2, v6, v3 clamp
  29a0: v_cmp_le_f32_e32 vcc_lo, 0.5, v15
  29a4: v_fmac_f32_e32 v5, 0x477fff00, v11                   ; 0x477fff00=65535f
  29ac: v_cndmask_b32_e64 v6, 0, 0.5, vcc_lo
  29b4: v_cmp_le_f32_e32 vcc_lo, 0.5, v2
  29b8: v_cvt_u32_f32_e32 v3, v5
  29bc: v_fmac_f32_e32 v6, 0x477fff00, v15                   ; 0x477fff00=65535f
  29c4: v_cndmask_b32_e64 v7, 0, 0.5, vcc_lo
  29cc: v_cmp_le_f32_e32 vcc_lo, 0x3a800000, v12             ; 0x3a800000=0.0009765625f
  29d4: v_fmac_f32_e32 v7, 0x477fff00, v2                    ; 0x477fff00=65535f
  29dc: v_cndmask_b32_e32 v8, 0, v10, vcc_lo
  29e0: v_cvt_u32_f32_e32 v2, v4
  29e4: v_cvt_u32_f32_e32 v4, v6
  29e8: v_cvt_f16_f32_sdwa v6, v21 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  29f0: v_cvt_u32_f32_e32 v5, v7
  29f4: v_cvt_f16_f32_e32 v1, v8
  29f8: v_cvt_f16_f32_sdwa v7, v19 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  2a00: v_lshlrev_b32_e32 v11, 30, v2
  2a04: v_cvt_f16_f32_sdwa v8, v17 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  2a0c: v_lshlrev_b32_e32 v10, 16, v65
  2a10: v_and_b32_e32 v9, 0xffff, v1
  2a18: v_or_b32_e32 v1, v6, v3
  2a1c: v_or_b32_e32 v2, v7, v4
  2a20: v_or_b32_e32 v3, v5, v8
  2a24: v_or3_b32 v4, v11, v10, v9
  2a2c: buffer_store_dwordx4 v[1:4], v0, s[16:19], 0 offen
L_2a34:
  2a34: s_endpgm
L_2a38:
  2a38: v_mul_lo_u32 v22, 0x2c9277b5, v26                    ; 0x2c9277b5=f16(31568,0.071411)
  2a44: v_mov_b32_e32 v74, v58
  2a48: v_mov_b32_e32 v73, v67
  2a4c: v_mov_b32_e32 v72, v66
  2a50: v_add_nc_u32_e32 v22, 0xac564b05, v22                ; 0xac564b05=f16(14.039,-0.067749)
  2a58: v_lshrrev_b32_e32 v26, 28, v22
  2a5c: v_add_nc_u32_e32 v26, 4, v26
  2a60: v_lshrrev_b32_e32 v26, v26, v22
  2a64: v_xor_b32_e32 v22, v26, v22
  2a68: v_mul_lo_u32 v22, 0x108ef2d9, v22                    ; 0x108ef2d9=f16(-14024,0.00055599)
  2a74: v_lshrrev_b32_e32 v26, 22, v22
  2a78: v_xor_b32_e32 v22, v26, v22
  2a7c: s_branch -1022                                       ; -> L_1a88
  2a80: s_endpgm
  2a84: s_endpgm

; === EMBEDDED CONSTANT POOL (512 bytes / 128 dwords) ===
;   +0000: 0xbf1c5b29 0x3ee5e5b0 0xbeafcd68 0xbf70ebe1  | f32:  -0.610766   0.449018  -0.343364  -0.941099
;   +0010: 0x3f65b7d0 0xbf6c6bd9 0xbd9410f9 0x3ec5e56d  | f32:   0.897336  -0.923521  -0.072298   0.386516
;   +0020: 0x3e8abd1b 0xbe0d594f 0x3e88cd21 0xbf5ff3bf  | f32:   0.270974  -0.138036    0.26719  -0.874813
;   +0030: 0xbf41f384 0xbefbf5d8 0xbf7ecbfd 0x3dc63172  | f32:  -0.757622   -0.49211    -0.9953   0.096774
;   +0040: 0xbdf8b264 0xbee68db9 0xbedbc59c 0xbcacc0be  | f32:  -0.121434    -0.4503  -0.429242  -0.021088
;   +0050: 0xbf6f1fde 0x3f6defe9 0xbf7f7fff 0xbf75f3ec  | f32:   -0.93408   0.929442  -0.998047  -0.960753
;   +0060: 0xbf0a3f25 0xbe8c5d20 0xbf2d7753 0xbf5c23b8  | f32:  -0.540026  -0.274148  -0.677602   -0.85992
;   +0070: 0x3eb37d63 0x3e37f951 0xbf3c2b73 0x3e499956  | f32:   0.350566   0.179662  -0.735038   0.196874
;   +0080: 0xbf28d34a 0x3f3b176a 0x3f007af2 0xbf419b91  | f32:  -0.659474   0.730826   0.501876   -0.75628
;   +0090: 0xbbc8ffb9 0xbf7903f1 0x3f34536d 0xbe68198f  | f32:  -0.006134  -0.972716   0.704398   -0.22666
;   +00a0: 0xbe95a533 0x3f0e132b 0xbd072086 0x3e07392a  | f32:  -0.292276    0.55498   -0.03299   0.132054
;   +00b0: 0x3dcb71b9 0xbf226741 0xbedbf5d8 0xbf2c8366  | f32:   0.099338  -0.634388   -0.42961   -0.67388
;   +00c0: 0x3e21f96a 0x3f186339 0xbf5157a2 0xbe6389f8  | f32:   0.158178   0.595264  -0.817743  -0.222206
;   +00d0: 0xbf79e7f4 0x3f02f70a 0xbf7063e0 0xbf349774  | f32:  -0.976196   0.511582  -0.939024  -0.705436
;   +00e0: 0xbe3ea9a4 0xbe28198f 0x3f129718 0xbf03bf0e  | f32:  -0.186194   -0.16416   0.572618  -0.514634
;   +00f0: 0xbebc3d68 0x3e876d11 0xbca0407d 0xbf3de376  | f32:  -0.367656   0.264504  -0.019562  -0.741752
;   +0100: 0x3e5fb9bf 0xbbe703b0 0xbe928d43 0xbf259b3d  | f32:   0.218482   -0.00705  -0.286234    -0.6469
;   +0110: 0x3f50ebab 0xbf2cdf6a 0xbf042b0f 0x3f33ab65  | f32:   0.816096  -0.675284  -0.516282   0.701834
;   +0120: 0x3e5649d4 0x3e8774ef 0x3f335f5f 0xbf756feb  | f32:   0.209266   0.264564   0.700674  -0.958739
;   +0130: 0xbf055f14 0x3f5ec7c9 0x3f310364 0xbf397764  | f32:  -0.520982   0.870236   0.691458  -0.724478
;   +0140: 0x3eed9dbb 0x3b460cbf 0xbd9ab192 0xbea6fd65  | f32:   0.464094   0.003022  -0.075534  -0.326152
;   +0150: 0x3ee565c3 0xbee3bde0 0xbd1461b7 0x3f1dd745  | f32:   0.448042  -0.444808  -0.036226   0.616566
;   +0160: 0xbf6fabe1 0x3eba2d73 0xbf63d3c7 0x3e5de9c0  | f32:  -0.936216   0.363628   -0.88995   0.216712
;   +0170: 0xbf0dc316 0x3d172043 0xbf4923a3 0x3f55d7aa  | f32:  -0.553758   0.036896    -0.7857   0.835322
;   +0180: 0xbf153b2a 0xbf0bd70a 0x3f39a36e 0xbf03f317  | f32:  -0.582934   -0.54625    0.72515  -0.515428
;   +0190: 0x3ec46d83 0xbe8b252d 0xbd90d174 0xbc864021  | f32:   0.383648  -0.271768  -0.070712  -0.016388
;   +01a0: 0x3e2ad927 0xbe7029ae 0x3edb7dc8 0x3ea49d39  | f32:   0.166844  -0.234534   0.428694   0.321512
;   +01b0: 0x3e6a2a0b 0xbeba8d65 0xbf7827f0 0xbec45d85  | f32:   0.228676   -0.36436  -0.969359  -0.383526
;   +01c0: 0x3f795fee 0xbf42c387 0xbea13554 0xbe5c99af  | f32:    0.97412  -0.760796   -0.31486   -0.21543
;   +01d0: 0x3d8110a1 0xbec4c597 0xbf485b9f 0x3f085b18  | f32:    0.06302   -0.38432  -0.782648    0.53264
;   +01e0: 0x3f00a30e 0xbf6f07de 0xbf1baf32 0x3e61f9f0  | f32:   0.502488  -0.933714  -0.608142    0.22068
;   +01f0: 0x3f11e322 0xbdcb5137 0x3e0368f1 0x3e075925  | f32:   0.569872  -0.099276    0.12833   0.132176
