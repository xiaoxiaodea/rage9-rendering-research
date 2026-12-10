; ============================================================================
; SHADER: smh_modify:CS_ProjDecalCut_6f35e8e0_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x1744 (5596B, header) | INSNS: 1011 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (9 entries):
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg=225 stride=420 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x070 (112) reg=223 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a8 (168) reg= 71 stride=336 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 20 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b8 (184) reg=222 stride=1472 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d8 (216) reg=219 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x120 (288) reg=  6 stride=1 dw=4
;   cbv  root=constants    slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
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
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=228 tbl_off=0x038
;   slot= 0 type=table          sgpr=s4..s4 base_reg=226 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=103 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=221 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=102 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=227 tbl_off=0x030
;   slot= 1 type=constants      sgpr=s5..s8 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s9..s9 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s5, 0
  0008: s_mul_i32 s67, s8, 0x150
  0010: s_load_dwordx4 s[20:23], s[4:5], 0x2a0
  0018: s_add_i32 s0, s67, 0x100
  0020: s_add_i32 s2, s67, 0x10c
  0028: v_lshl_add_u32 v1, s10, 6, v0
  0030: s_mov_b32 s6, s9
  0034: s_waitcnt lgkmcnt(0)
  0038: s_buffer_load_dwordx2 s[0:1], s[20:23], s0
  0040: s_buffer_load_dword s2, s[20:23], s2
  0048: s_waitcnt lgkmcnt(0)
  004c: s_add_i32 s2, s2, s1
  0050: v_cmpx_gt_u32_e32 s2, v1
  0054: s_cbranch_execz 0x560                                ; -> L_15d8
  0058: s_add_i32 s1, s67, 84
  0060: s_add_i32 s2, s67, 0x6c
  0068: s_buffer_load_dword s1, s[20:23], s1
  0070: s_buffer_load_dword s3, s[20:23], s2
  0078: s_load_dwordx4 s[16:19], s[4:5], 0x480
  0080: v_mov_b32_e32 v2, -1
  0084: s_mov_b32 s7, 0
  0088: s_waitcnt lgkmcnt(0)
  008c: s_bfe_u32 s66, s1, 0x80010
  0094: v_mul_lo_u32 v0, v1, s66
  009c: s_add_i32 s2, s66, -1
  00a0: s_cmp_eq_u32 s2, 0
  00a4: v_lshl_add_u32 v0, v0, 4, s3
  00ac: s_cbranch_scc1 11                                    ; -> L_00dc
  00b0: s_lshl_b32 s2, s2, 4
  00b4: s_or_b32 s2, s2, 12
  00b8: v_add_nc_u32_e32 v2, s2, v0
  00bc: buffer_load_dword v2, v2, s[16:19], 0 offen
  00c4: s_waitcnt vmcnt(0)
  00c8: v_cvt_f32_f16_e32 v2, v2
  00cc: v_cmp_nle_f32_e32 vcc, 0x38d1b717, v2                ; 0x38d1b717=0.0001f
  00d4: v_cndmask_b32_e64 v2, 0, -1, vcc
L_00dc:
  00dc: v_cmp_eq_u32_e32 vcc, -1, v2
  00e0: s_and_b32 s54, s1, 0xff
  00e8: s_xor_b64 s[2:3], vcc, -1
  00ec: s_and_saveexec_b64 s[2:3], s[2:3]
  00f0: s_cbranch_execz 0x539                                ; -> L_15d8
  00f4: v_lshlrev_b32_e32 v2, 2, v1
  00f8: s_mov_b32 s60, 0
  00fc: v_lshl_add_u32 v1, v1, 3, v2
  0104: v_add_nc_u32_e32 v1, s0, v1
  0108: s_add_i32 s0, s67, 0x120
  0110: s_buffer_load_dword s0, s[20:23], s0
  0118: buffer_load_dwordx3 v[7:9], v1, s[16:19], 0 offen
  0120: s_waitcnt lgkmcnt(0)
  0124: s_lshl_b32 s0, s0, 5
  0128: s_load_dwordx4 s[24:27], s[6:7], s0
  0130: s_waitcnt lgkmcnt(0)
  0134: s_buffer_load_dwordx2 s[56:57], s[24:27], 64
  013c: s_mov_b32 s0, 6
  0140: s_waitcnt vmcnt(0)
  0144: v_mul_u32_u24_sdwa v1, s0, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  014c: v_and_b32_e32 v3, 1, v7
  0150: s_mov_b32 s0, 1
  0154: v_and_b32_e32 v7, 0xffffff, v8
  015c: v_and_b32_sdwa v4, s0, v8 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
  0164: v_and_b32_e32 v1, 0x7fffc, v1
  016c: v_cmp_eq_u32_e64 s[0:1], 1, v3
  0174: v_mul_lo_u32 v9, 0x2c9277b5, v9                      ; 0x2c9277b5=f16(31568,0.071411)
  0180: v_cmp_eq_u32_e32 vcc, 1, v4
  0184: s_waitcnt lgkmcnt(0)
  0188: v_add_nc_u32_e32 v1, s56, v1
  018c: buffer_load_dwordx2 v[1:2], v1, s[24:27], 0 offen
  0194: s_waitcnt vmcnt(0)
  0198: v_and_b32_e32 v3, 0xffff, v1
  01a0: v_lshrrev_b32_e32 v5, 16, v1
  01a4: v_cndmask_b32_e64 v1, v3, v5, s[0:1]
  01ac: v_cndmask_b32_e32 v1, v1, v7, vcc
  01b0: v_mul_u32_u24_e32 v1, s54, v1
  01b4: v_lshl_add_u32 v3, v1, 3, s57
  01bc: buffer_load_dwordx2 v[10:11], v3, s[24:27], 0 offen
  01c4: v_and_b32_e32 v3, 0xffff, v2
  01cc: v_lshrrev_b32_e32 v2, 16, v2
  01d0: v_cndmask_b32_e64 v4, v5, v3, s[0:1]
  01d8: v_cndmask_b32_e64 v2, v3, v2, s[0:1]
  01e0: s_add_i32 s0, s67, 0x138
  01e8: s_buffer_load_dword s1, s[20:23], s0
  01f0: v_cndmask_b32_e32 v3, v4, v7, vcc
  01f4: v_cndmask_b32_e32 v4, v2, v7, vcc
  01f8: s_load_dwordx4 s[28:31], s[4:5], 0x2e0
  0200: v_mul_u32_u24_e32 v2, s54, v3
  0204: v_mul_u32_u24_e32 v3, s54, v4
  0208: v_lshl_add_u32 v5, v2, 3, s57
  0210: v_lshl_add_u32 v4, v3, 3, s57
  0218: buffer_load_dwordx2 v[12:13], v5, s[24:27], 0 offen
  0220: buffer_load_dwordx2 v[14:15], v4, s[24:27], 0 offen
  0228: v_and_b32_e32 v4, 0xfff, v8
  0230: v_bfe_u32 v5, v8, 12, 12
  0238: s_waitcnt lgkmcnt(0)
  023c: s_bfe_u32 s0, s1, 0x100010
  0244: s_and_b32 s56, s1, 0xffff
  024c: s_lshl_b32 s0, s0, 4
  0250: v_cvt_f32_u32_e32 v4, v4
  0254: s_add_i32 s56, s56, -1
  0258: s_addk_i32 s0, 0x1c0
  025c: s_mul_i32 s55, s56, 0x5c0
  0264: v_cvt_f32_u32_e32 v5, v5
  0268: v_mul_legacy_f32_e32 v6, 0x39800801, v4              ; 0x39800801=0.0002442003f
  0270: s_add_i32 s0, s55, s0
  0274: s_buffer_load_dwordx4 s[0:3], s[28:31], s0
  027c: v_add_f32_e32 v8, v5, v4
  0280: v_cndmask_b32_e64 v4, v6, 1.0, vcc
  0288: v_mul_legacy_f32_e32 v5, 0x39800801, v5              ; 0x39800801=0.0002442003f
  0290: v_cndmask_b32_e64 v6, v5, 0, vcc
  0298: v_fma_f32 v5, 0xb9800801, v8, 1.0                    ; 0xb9800801=-0.0002442003f
  02a4: v_cndmask_b32_e64 v5, v5, 0, vcc
  02ac: s_waitcnt lgkmcnt(0)
  02b0: s_mov_b32 s61, s0
  02b4: s_waitcnt vmcnt(2)
  02b8: v_fma_mix_f32 v8, v11, v4, 0 op_sel_hi:[1,0,0]
  02c0: v_fma_mix_f32 v11, v10, v4, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  02c8: v_fma_mix_f32 v19, v10, v4, 0 op_sel_hi:[1,0,0]
  02d0: s_waitcnt vmcnt(1)
  02d4: v_fma_mix_f32 v23, v6, v12, v19 op_sel_hi:[0,1,0]
  02dc: v_fma_mix_f32 v11, v6, v12, v11 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  02e4: v_fma_mix_f32 v12, v6, v13, v8 op_sel_hi:[0,1,0]
  02ec: v_mov_b32_e32 v8, 0
  02f0: s_waitcnt vmcnt(0)
  02f4: v_fma_mix_f32 v21, v5, v14, v23 op_sel_hi:[0,1,0]
  02fc: v_fma_mix_f32 v19, v5, v14, v11 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  0304: v_fma_mix_f32 v20, v5, v15, v12 op_sel_hi:[0,1,0]
  030c: s_branch 2                                           ; -> L_0318
L_0310:
  0310: s_mov_b64 exec, s[52:53]
  0314: v_add_f32_e32 v8, v14, v8
L_0318:
  0318: s_add_i32 s8, s55, 0xa0
  0320: s_ff1_i32_b32 s12, s61
  0324: s_waitcnt lgkmcnt(0)
  0328: s_buffer_load_dword s70, s[28:31], s8
  0330: s_load_dwordx4 s[32:35], s[4:5], 0x120
  0338: s_add_i32 s68, s55, 0x80
  0340: s_add_i32 s69, s55, 0x90
  0348: s_add_i32 s78, s67, 0x9c
  0350: s_cmp_eq_u32 s12, -1
  0354: s_cbranch_scc1 0x16a                                 ; -> L_0900
  0358: s_buffer_load_dword s14, s[20:23], s78
  0360: s_load_dwordx4 s[8:11], s[4:5], 0x2c0
  0368: s_lshl_b32 s13, s60, 5
  036c: s_add_i32 s13, s13, s12
  0370: s_lshr_b32 s15, s13, 3
  0374: s_and_b32 s15, s15, 0x1ffffffc
  037c: s_waitcnt lgkmcnt(0)
  0380: s_add_i32 s14, s14, s15
  0384: s_buffer_load_dword s8, s[8:11], s14
  038c: s_and_b32 s10, s13, 31
  0390: s_and_b32 s9, s12, 31
  0394: s_lshl_b32 s10, 1, s10
  0398: s_lshl_b32 s9, 1, s9
  039c: s_xor_b32 s61, s9, s61
  03a0: s_waitcnt lgkmcnt(0)
  03a4: s_and_b32 s8, s8, s10
  03a8: s_cmp_eq_u32 s8, 0
  03ac: s_cbranch_scc1 -38                                   ; -> L_0318
  03b0: s_add_i32 s58, s13, s70
  03b4: v_mov_b32_e32 v11, s56
  03b8: s_mulk_i32 s58, 0x1a4
  03bc: s_mov_b64 s[52:53], exec
  03c0: s_buffer_load_dword s36, s[32:35], s58
  03c8: s_load_dwordx8 s[8:15], s[4:5], 0x360
  03d0: s_waitcnt lgkmcnt(0)
  03d4: v_cvt_i32_f32_e32 v10, s36
  03d8: image_load v10, v[10:11], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  03e0: v_nop
  03e4: s_buffer_load_dwordx4 s[8:11], s[28:31], s69
  03ec: s_waitcnt lgkmcnt(0)
  03f0: s_add_i32 s11, s58, 12
  03f4: s_add_i32 s12, s58, 0x178
  03fc: s_buffer_load_dword s11, s[32:35], s11
  0404: s_buffer_load_dwordx4 s[36:39], s[32:35], s12
  040c: s_buffer_load_dwordx4 s[12:15], s[28:31], s68
  0414: v_mul_legacy_f32_e64 v11, 0x3a802008, s9             ; 0x3a802008=0.0009775171f
  0420: v_mul_legacy_f32_e64 v14, 0x3a001002, s8             ; 0x3a001002=0.0004885198f
  042c: s_waitcnt lgkmcnt(0)
  0430: v_fma_mix_f32 v13, s36, s11, 0 op_sel_hi:[1,0,0]
  0438: v_rcp_f32_e32 v17, v13
  043c: v_mul_legacy_f32_e64 v13, 0x3a001002, s10            ; 0x3a001002=0.0004885198f
  0448: s_waitcnt vmcnt(0)
  044c: v_readfirstlane_b32 s15, v10
  0450: s_bfe_u32 s40, s15, 0xa000b
  0458: s_lshr_b32 s9, s15, 21
  045c: v_cvt_f32_u32_e32 v10, s40
  0460: v_cvt_f32_u32_e32 v12, s9
  0464: s_and_b32 s9, s15, 0x7ff
  046c: v_cvt_f32_u32_e32 v15, s9
  0470: v_add_f32_e32 v10, 0.5, v10
  0474: v_add_f32_e32 v16, 0.5, v12
  0478: v_fma_f32 v12, v11, v10, s13
  0480: v_add_f32_e32 v10, 0.5, v15
  0484: v_fma_f32 v11, v14, v16, s12
  048c: v_sub_f32_e32 v14, v19, v12
  0490: v_fma_f32 v13, v13, v10, s14
  0498: v_sub_f32_e32 v10, v21, v11
  049c: v_mul_legacy_f32_e32 v14, v14, v17
  04a0: v_sub_f32_e32 v15, v20, v13
  04a4: v_mul_legacy_f32_e32 v16, v10, v17
  04a8: v_mul_legacy_f32_e32 v10, v14, v14
  04ac: v_mul_legacy_f32_e32 v15, v15, v17
  04b0: v_mov_b32_e32 v14, 0
  04b4: v_fmac_f32_e32 v10, v16, v16
  04b8: v_fmac_f32_e32 v10, v15, v15
  04bc: v_cmpx_gt_f32_e32 1.0, v10
  04c0: s_cbranch_execz -109                                 ; -> L_0310
  04c4: s_nop 0
  04c8: s_add_i32 s8, s58, 32
  04cc: s_add_i32 s9, s58, 0x194
  04d4: s_add_i32 s10, s58, 0x148
  04dc: v_cvt_f32_f16_e32 v17, s37
  04e0: s_buffer_load_dwordx4 s[40:43], s[32:35], s10
  04e8: s_buffer_load_dwordx4 s[48:51], s[32:35], s9
  04f0: s_buffer_load_dwordx4 s[8:11], s[32:35], s8
  04f8: s_load_dwordx4 s[44:47], s[4:5], 0x1c0
  0500: s_waitcnt lgkmcnt(0)
  0504: s_add_i32 s11, s58, 48
  0508: s_buffer_load_dwordx4 s[12:15], s[32:35], s11
  0510: s_lshl_b32 s11, s40, 5
  0514: s_bfe_u32 s40, s42, 0x80000
  051c: v_fmac_f32_e64 v12, -s49, s9
  0524: s_or_b32 s59, s11, 16
  0528: s_buffer_load_dword s11, s[44:47], s11
  0530: s_buffer_load_dwordx4 s[44:47], s[44:47], s59
  0538: v_fmac_f32_e64 v11, -s49, s8
  0540: s_waitcnt lgkmcnt(0)
  0544: v_fmac_f32_e64 v12, s48, s13
  054c: v_fmac_f32_e64 v13, -s49, s10
  0554: s_mov_b32 s49, 0xc00000
  055c: v_fmac_f32_e64 v11, s48, s12
  0564: v_sub_f32_e32 v12, v19, v12
  0568: v_fmac_f32_e64 v13, s48, s14
  0570: v_sub_f32_e32 v11, v21, v11
  0574: v_mul_legacy_f32_e32 v14, s13, v12
  0578: v_mul_legacy_f32_e32 v12, s9, v12
  057c: v_sub_f32_e32 v13, v20, v13
  0580: v_fmac_f32_e32 v14, s12, v11
  0584: v_fmac_f32_e32 v12, s8, v11
  0588: s_lshl_b32 s8, s11, 5
  058c: s_and_b32 s36, s46, 31
  0590: v_cvt_f32_ubyte2_e32 v22, s47
  0594: v_fma_f32 v11, s14, -v13, -v14
  059c: v_fmac_f32_e32 v12, s10, v13
  05a0: s_load_dwordx8 s[8:15], s[6:7], s8
  05a8: s_lshl_b32 s48, s36, 16
  05ac: s_lshr_b32 s36, s40, s36
  05b0: s_bfe_u32 s40, s40, s48
  05b4: v_mul_legacy_f32_e64 v15, v12, s50 clamp
  05bc: v_mul_legacy_f32_e64 v16, s51, v11 clamp
  05c4: v_cvt_f32_u32_e32 v13, s36
  05c8: v_cvt_f32_ubyte2_e32 v11, s46
  05cc: v_cvt_f32_ubyte3_e32 v12, s46
  05d0: v_cvt_f32_ubyte0_e32 v14, s40
  05d4: s_mov_b32 s50, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  05dc: v_add_f32_e32 v13, v16, v13
  05e0: v_mul_legacy_f32_e32 v11, 0x3b808081, v11            ; 0x3b808081=0.003921569f
  05e8: v_mul_legacy_f32_e32 v12, 0x3b808081, v12            ; 0x3b808081=0.003921569f
  05f0: v_add_f32_e32 v14, v15, v14
  05f4: s_movk_i32 s48, 0x92
  05f8: s_mov_b32 s51, 0
  05fc: v_cvt_f32_ubyte3_e32 v18, s47
  0600: v_mul_legacy_f32_e32 v12, v12, v13
  0604: v_mul_legacy_f32_e32 v11, v11, v14
  0608: s_lshr_b32 s36, s37, 16
  060c: v_mul_legacy_f32_e32 v22, 0x3b808081, v22            ; 0x3b808081=0.003921569f
  0614: v_mul_legacy_f32_e32 v18, 0x3b808081, v18            ; 0x3b808081=0.003921569f
  061c: s_waitcnt lgkmcnt(0)
  0620: image_sample_lz v13, v[11:12], s[8:15], s[48:51] dmask:0x8 dim:SQ_RSRC_IMG_2D
  0628: v_nop
  062c: s_add_i32 s8, s58, 0x168
  0634: s_addk_i32 s58, 0x15c
  0638: s_lshr_b32 s10, s39, 16
  063c: s_buffer_load_dword s9, s[32:35], s58
  0644: s_buffer_load_dwordx4 s[32:35], s[32:35], s8
  064c: s_and_b32 s8, s41, 1
  0650: v_cvt_f32_f16_e32 v14, s10
  0654: s_waitcnt lgkmcnt(0)
  0658: s_lshr_b32 s46, s9, 16
  065c: s_lshr_b32 s11, s35, 16
  0660: s_lshr_b32 s58, s34, 16
  0664: s_lshr_b32 s39, s33, 16
  0668: s_lshr_b32 s59, s32, 16
  066c: s_cmp_eq_u32 s8, 0
  0670: v_cvt_f32_f16_e32 v25, s34
  0674: s_cselect_b64 s[40:41], exec, 0
  0678: s_cmp_eq_u32 s8, 1
  067c: v_cvt_f32_f16_e32 v24, s32
  0680: v_cvt_f32_f16_e32 v23, s11
  0684: s_cselect_b64 s[8:9], exec, 0
  0688: s_and_b64 vcc, exec, s[8:9]
  068c: s_waitcnt vmcnt(0)
  0690: v_mov_b32_e32 v26, v13
  0694: s_cbranch_vccnz 20                                   ; -> L_06e8
  0698: s_lshl_b32 s8, s44, 5
  069c: s_and_b32 s34, s47, 31
  06a0: s_load_dwordx8 s[8:15], s[6:7], s8
  06a8: s_bfe_u32 s32, s42, 0x80008
  06b0: s_lshl_b32 s62, s34, 16
  06b4: s_bfe_u32 s62, s32, s62
  06b8: s_lshr_b32 s32, s32, s34
  06bc: v_cvt_f32_ubyte0_e32 v26, s62
  06c0: v_cvt_f32_u32_e32 v27, s32
  06c4: v_add_f32_e32 v26, v15, v26
  06c8: v_add_f32_e32 v27, v16, v27
  06cc: v_mul_legacy_f32_e32 v26, v22, v26
  06d0: v_mul_legacy_f32_e32 v27, v18, v27
  06d4: s_waitcnt lgkmcnt(0)
  06d8: image_sample_lz v26, [v26,v27], s[8:15], s[48:51] dmask:0x1 dim:SQ_RSRC_IMG_2D
  06e4: s_nop 0
L_06e8:
  06e8: v_rcp_f32_e32 v27, v24
  06ec: v_add_f32_e32 v24, -1.0, v24
  06f0: v_cmp_eq_f32_e32 vcc, 0, v23
  06f4: s_lshr_b32 s32, s42, 24
  06f8: s_waitcnt vmcnt(0)
  06fc: v_add_f32_e32 v24, v24, v26
  0700: v_fma_mix_f32 v26, s33, 1.0, -s59 op_sel_hi:[1,0,1]
  0708: s_and_b64 vcc, exec, vcc
  070c: s_bfe_u32 s33, s42, 0x80010
  0714: v_mul_legacy_f32_e64 v24, v24, v27 clamp
  071c: v_rcp_f32_e32 v26, v26
  0720: v_fma_mix_f32 v23, v24, 1.0, -s59 op_sel_hi:[0,0,1]
  0728: v_mov_b32_e32 v24, 1.0
  072c: v_mul_legacy_f32_e64 v23, v23, v26 clamp
  0734: s_cbranch_vccnz 36                                   ; -> L_07c8
  0738: s_lshl_b32 s8, s44, 5
  073c: s_and_b32 s34, s47, 31
  0740: s_load_dwordx8 s[8:15], s[6:7], s8
  0748: s_lshl_b32 s42, s34, 16
  074c: s_lshr_b32 s34, s33, s34
  0750: s_bfe_u32 s33, s33, s42
  0754: v_cvt_f32_u32_e32 v24, s34
  0758: v_cvt_f32_ubyte0_e32 v26, s33
  075c: s_mov_b32 s50, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0764: s_mov_b32 s49, 0xc00000
  076c: s_movk_i32 s48, 0x92
  0770: v_add_f32_e32 v24, v16, v24
  0774: v_add_f32_e32 v26, v15, v26
  0778: s_mov_b32 s51, 0
  077c: v_fma_mix_f32 v27, s35, 1.0, -s58 op_sel_hi:[1,0,1]
  0784: v_mul_legacy_f32_e32 v24, v18, v24
  0788: v_mul_legacy_f32_e32 v26, v22, v26
  078c: s_waitcnt lgkmcnt(0)
  0790: image_sample_lz v24, [v26,v24], s[8:15], s[48:51] dmask:0x1 dim:SQ_RSRC_IMG_2D
  079c: v_rcp_f32_e32 v26, v25
  07a0: v_add_f32_e32 v25, -1.0, v25
  07a4: s_waitcnt vmcnt(0)
  07a8: v_add_f32_e32 v24, v25, v24
  07ac: v_rcp_f32_e32 v25, v27
  07b0: v_mul_legacy_f32_e64 v24, v24, v26 clamp
  07b8: v_fma_mix_f32 v24, v24, 1.0, -s58 op_sel_hi:[0,0,1]
  07c0: v_mul_legacy_f32_e64 v24, v24, v25 clamp
L_07c8:
  07c8: v_mov_b32_e32 v25, v13
  07cc: s_andn2_b64 vcc, exec, s[40:41]
  07d0: s_cbranch_vccnz 23                                   ; -> L_0830
  07d4: s_nop 0
  07d8: s_lshl_b32 s8, s44, 5
  07dc: s_and_b32 s33, s47, 31
  07e0: s_load_dwordx8 s[8:15], s[6:7], s8
  07e8: s_lshl_b32 s34, s33, 16
  07ec: s_mov_b32 s35, 0
  07f0: s_bfe_u32 s34, s32, s34
  07f4: s_lshr_b32 s32, s32, s33
  07f8: v_cvt_f32_ubyte0_e32 v25, s34
  07fc: v_cvt_f32_u32_e32 v26, s32
  0800: s_movk_i32 s32, 0x92
  0804: s_mov_b32 s33, 0xc00000
  080c: s_mov_b32 s34, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0814: v_add_f32_e32 v15, v15, v25
  0818: v_add_f32_e32 v16, v16, v26
  081c: v_mul_legacy_f32_e32 v15, v22, v15
  0820: v_mul_legacy_f32_e32 v16, v18, v16
  0824: s_waitcnt lgkmcnt(0)
  0828: image_sample_lz v25, v[15:16], s[8:15], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
L_0830:
  0830: v_mul_legacy_f32_e32 v15, 0x3f733333, v17            ; 0x3f733333=0.95f
  0838: v_cmp_le_f32_e32 vcc, v17, v15
  083c: v_mov_b32_e32 v15, 1.0
  0840: s_and_b64 vcc, exec, vcc
  0844: s_cbranch_vccnz 8                                    ; -> L_0868
  0848: v_mul_legacy_f32_e32 v15, 0x3d4cccd0, v17            ; 0x3d4cccd0=0.05000001f
  0850: s_waitcnt vmcnt(0)
  0854: v_fma_mix_f32 v16, s37, 1.0, -v25 op_sel_hi:[1,0,0]
  085c: v_rcp_f32_e32 v15, v15
  0860: v_mul_legacy_f32_e64 v15, v16, v15 clamp
L_0868:
  0868: s_lshl_b32 s8, s45, 5
  086c: s_mov_b32 s34, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0874: s_load_dwordx8 s[8:15], s[6:7], s8
  087c: s_mov_b32 s33, 0xc00000
  0884: s_movk_i32 s32, 0x92
  0888: s_mov_b32 s35, 0
  088c: s_waitcnt lgkmcnt(0)
  0890: image_sample_lz v11, v[11:12], s[8:15], s[32:35] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0898: v_fma_mix_f32 v12, s39, s46, 0 op_sel_hi:[1,1,0]
  08a0: v_fma_mix_f32 v12, v12, s36, 0 op_sel_hi:[0,1,0]
  08a8: v_fma_mix_f32 v12, v12, s38, 0 op_sel_hi:[0,1,0]
  08b0: v_mul_legacy_f32_e32 v12, v12, v13
  08b4: v_fma_f32 v13, -v15, v14, 1.0
  08bc: v_add_f32_e32 v14, 0xbf266666, v10                   ; 0xbf266666=-0.65f
  08c4: v_fma_f32 v10, v10, s43, 1.0
  08cc: v_mul_legacy_f32_e32 v23, v12, v23
  08d0: v_mad_legacy_f32 v14, 0x4036db6e, -v14, 1.0 clamp    ; 0x4036db6e=2.857143f
  08dc: v_rcp_f32_e32 v10, v10
  08e0: v_mul_legacy_f32_e32 v12, v23, v24
  08e4: v_mul_legacy_f32_e32 v12, v12, v13
  08e8: v_mul_legacy_f32_e32 v12, v12, v14
  08ec: v_mul_legacy_f32_e32 v10, v12, v10
  08f0: s_waitcnt vmcnt(0)
  08f4: v_sub_f32_e32 v11, 1.0, v11
  08f8: v_mul_legacy_f32_e32 v14, v10, v11
  08fc: s_branch -380                                        ; -> L_0310
L_0900:
  0900: s_add_i32 s60, s60, 1
  0904: s_cmp_gt_u32 s60, 3
  0908: s_cbranch_scc1 8                                     ; -> L_092c
  090c: s_nop 0
  0910: s_cmp_eq_u32 s60, 1
  0914: s_cselect_b32 s8, s1, s0
  0918: s_cmp_eq_u32 s60, 2
  091c: s_cselect_b32 s8, s2, s8
  0920: s_cmp_eq_u32 s60, 3
  0924: s_cselect_b32 s61, s3, s8
  0928: s_branch -389                                        ; -> L_0318
L_092c:
  092c: v_add_nc_u32_e32 v10, v9, v7
  0930: s_mov_b32 s0, 0xc083c5
  0938: v_add_nc_u32_e32 v7, 0xe86395a6, v10                 ; 0xe86395a6=f16(-0.001379,-2246)
  0940: v_mad_u32_u24 v7, v7, s0, 0x3c6ef35f                 ; 0x3c6ef35f=0.01458439f
  094c: v_lshrrev_b32_e32 v9, 12, v7
  0950: v_xor_b32_e32 v7, v9, v7
  0954: v_mad_u32_u24 v7, v7, s0, 0x4cdf5a75                 ; 0x4cdf5a75=1.171015e+08f
  0960: v_lshrrev_b32_e32 v9, 12, v7
  0964: v_xor_b32_e32 v7, v9, v7
  0968: v_mad_u32_u24 v7, v7, s0, 0x61c88639                 ; 0x61c88639=f16(-9.495e-05,740)
  0974: s_mov_b64 s[0:1], exec
  0978: v_lshrrev_b32_e32 v9, 12, v7
  097c: v_and_b32_e32 v7, 0xffffff, v7
  0984: v_xor_b32_e32 v7, v7, v9
  0988: v_cvt_f32_u32_e32 v7, v7
  098c: v_mul_legacy_f32_e32 v7, 0x33800000, v7              ; 0x33800000=f16(0,0.23438)
  0994: v_cmpx_gt_f32_e32 v8, v7
  0998: s_cbranch_execz 6                                    ; -> L_09b4
  099c: s_lshl_b32 s2, s66, 4
  09a0: v_mov_b32_e32 v1, 0
  09a4: v_add3_u32 v0, s2, v0, -4
  09ac: buffer_store_dword v1, v0, s[16:19], 0 offen
L_09b4:
  09b4: s_andn2_b64 exec, s[0:1], exec
  09b8: s_cbranch_execz 0x307                                ; -> L_15d8
  09bc: v_mov_b32_e32 v22, 0
  09c0: v_mov_b32_e32 v9, 1
  09c4: s_cmp_lt_u32 s66, 2
  09c8: s_cbranch_scc1 0x2a5                                 ; -> L_1460
  09cc: v_cvt_f32_ubyte0_e32 v8, s66
  09d0: s_addk_i32 s55, 0xa4
  09d4: v_cvt_f32_ubyte0_e32 v9, s54
  09d8: s_buffer_load_dword s72, s[28:31], s55
  09e0: s_mov_b32 s73, 0xc083c5
  09e8: v_add_f32_e32 v8, -1.0, v8
  09ec: v_mad_u32_u24 v10, v10, s73, 0x3c6ef35f              ; 0x3c6ef35f=0.01458439f
  09f8: v_add_f32_e32 v9, -1.0, v9
  09fc: s_mov_b32 s76, 1
  0a00: s_mov_b64 s[60:61], exec
  0a04: v_rcp_f32_e32 v11, v8
  0a08: v_mov_b32_e32 v8, 0
  0a0c: s_mov_b64 s[58:59], exec
  0a10: v_mov_b32_e32 v12, v8
  0a14: v_mov_b32_e32 v13, v8
  0a18: v_mov_b32_e32 v14, v8
  0a1c: v_mul_legacy_f32_e32 v9, v9, v11
  0a20: v_mov_b32_e32 v11, v8
  0a24: s_waitcnt lgkmcnt(0)
  0a28: s_cmp_lg_u32 s72, 0
  0a2c: v_readfirstlane_b32 s75, v9
  0a30: s_cselect_b64 s[62:63], exec, 0
  0a34: s_branch 4                                           ; -> L_0a48
L_0a38:
  0a38: v_mov_b32_e32 v20, v17
  0a3c: v_mov_b32_e32 v19, v16
  0a40: v_mov_b32_e32 v21, v15
  0a44: s_nop 0
L_0a48:
  0a48: v_cvt_f32_u32_e32 v9, s76
  0a4c: s_andn2_b64 vcc, exec, s[62:63]
  0a50: v_fma_f32 v9, v9, s75, 0.5
  0a58: v_cvt_u32_f32_e32 v16, v9
  0a5c: v_add_nc_u32_e32 v15, v16, v1
  0a60: v_add_nc_u32_e32 v17, v16, v2
  0a64: v_add_nc_u32_e32 v9, v16, v3
  0a68: v_lshl_add_u32 v15, v15, 3, s57
  0a70: v_lshl_add_u32 v17, v17, 3, s57
  0a78: v_lshl_add_u32 v9, v9, 3, s57
  0a80: buffer_load_dwordx2 v[15:16], v15, s[24:27], 0 offen
  0a88: buffer_load_dwordx2 v[17:18], v17, s[24:27], 0 offen
  0a90: buffer_load_dwordx2 v[22:23], v9, s[24:27], 0 offen
  0a98: s_waitcnt vmcnt(2)
  0a9c: v_fma_mix_f32 v9, v15, v4, 0 op_sel_hi:[1,0,0]
  0aa4: v_fma_mix_f32 v15, v15, v4, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0aac: v_fma_mix_f32 v16, v16, v4, 0 op_sel_hi:[1,0,0]
  0ab4: s_waitcnt vmcnt(1)
  0ab8: v_fma_mix_f32 v9, v6, v17, v9 op_sel_hi:[0,1,0]
  0ac0: v_fma_mix_f32 v17, v6, v17, v15 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  0ac8: s_waitcnt vmcnt(0)
  0acc: v_fma_mix_f32 v15, v5, v22, v9 op_sel_hi:[0,1,0]
  0ad4: v_fma_mix_f32 v9, v6, v18, v16 op_sel_hi:[0,1,0]
  0adc: v_fma_mix_f32 v16, v5, v22, v17 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  0ae4: v_sub_f32_e32 v18, v15, v21
  0ae8: v_fma_mix_f32 v17, v5, v23, v9 op_sel_hi:[0,1,0]
  0af0: v_sub_f32_e32 v9, v16, v19
  0af4: v_mul_legacy_f32_e32 v23, v18, v18
  0af8: v_sub_f32_e32 v22, v17, v20
  0afc: v_fmac_f32_e32 v23, v9, v9
  0b00: v_fmac_f32_e32 v23, v22, v22
  0b04: v_sqrt_f32_e32 v9, v23
  0b08: v_max_f32_e32 v9, 0x358637bd, v9                     ; 0x358637bd=1e-06f
  0b10: v_mul_legacy_f32_e32 v9, 0xc166d4ca, v9              ; 0xc166d4ca=-14.42695f
  0b18: v_exp_f32_e32 v18, v9
  0b1c: v_mov_b32_e32 v9, s76
  0b20: s_cbranch_vccnz 0x1b9                                ; -> L_1208
  0b24: s_nop 0
  0b28: s_add_i32 s0, s76, 0x34b412c6                        ; 0x34b412c6=3.354127e-07f
  0b30: s_bfe_u32 s1, s73, 0x180000
  0b38: s_bfe_u32 s0, s0, 0x180000
  0b40: v_add_f32_e64 v21, v15, v21 div:2
  0b48: s_mul_i32 s0, s0, s1
  0b4c: v_add_f32_e64 v19, v16, v19 div:2
  0b54: s_add_u32 s0, 0x3c6ef35f, s0                         ; 0x3c6ef35f=0.01458439f
  0b5c: v_add_f32_e64 v20, v17, v20 div:2
  0b64: v_mad_u32_u24 v22, 0xc083c5, s0, v10
  0b70: s_mov_b32 s77, 0
  0b74: v_mad_u32_u24 v23, 0xc083c5, v22, s0
  0b80: v_lshrrev_b32_e32 v24, 12, v22
  0b84: v_lshrrev_b32_e32 v25, 12, v23
  0b88: v_xor_b32_e32 v22, v24, v22
  0b8c: v_xor_b32_e32 v23, v25, v23
  0b90: v_mad_u32_u24 v22, 0xc083c5, v23, v22
  0b9c: v_mad_u32_u24 v23, 0xc083c5, v22, v23
  0ba8: v_lshrrev_b32_e32 v24, 12, v23
  0bac: v_and_b32_e32 v23, 0xffffff, v23
  0bb4: v_xor_b32_e32 v23, v23, v24
  0bb8: v_cvt_f32_u32_e32 v23, v23
  0bbc: v_fma_f32 v23, 0x34000000, v23, -1.0                 ; 0x34000000=1.192093e-07f
L_0bc8:
  0bc8: s_buffer_load_dword s0, s[20:23], s78
  0bd0: s_lshr_b32 s1, s77, 3
  0bd4: s_and_b32 s1, s1, 0x1ffffffc
  0bdc: s_waitcnt lgkmcnt(0)
  0be0: s_add_i32 s8, s0, s1
  0be4: s_load_dwordx4 s[0:3], s[4:5], 0x2c0
  0bec: s_waitcnt lgkmcnt(0)
  0bf0: s_buffer_load_dword s0, s[0:3], s8
  0bf8: s_and_b32 s1, s77, 31
  0bfc: s_lshl_b32 s1, 1, s1
  0c00: s_waitcnt lgkmcnt(0)
  0c04: s_and_b32 s0, s0, s1
  0c08: s_cmp_eq_u32 s0, 0
  0c0c: s_cbranch_scc1 0x17a                                 ; -> L_11f8
  0c10: s_add_i32 s74, s77, s70
  0c14: v_mov_b32_e32 v25, s56
  0c18: s_mulk_i32 s74, 0x1a4
  0c1c: s_mov_b64 s[64:65], exec
  0c20: s_buffer_load_dword s0, s[32:35], s74
  0c28: s_load_dwordx8 s[8:15], s[4:5], 0x360
  0c30: s_waitcnt lgkmcnt(0)
  0c34: v_cvt_i32_f32_e32 v24, s0
  0c38: image_load v24, [v24,v25], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0c44: v_nop
  0c48: s_add_i32 s8, s74, 12
  0c4c: s_add_i32 s14, s74, 0x178
  0c54: s_buffer_load_dwordx4 s[0:3], s[32:35], s14
  0c5c: s_buffer_load_dword s36, s[32:35], s8
  0c64: s_buffer_load_dwordx4 s[12:15], s[28:31], s69
  0c6c: s_buffer_load_dwordx4 s[8:11], s[28:31], s68
  0c74: s_waitcnt lgkmcnt(0)
  0c78: v_fma_mix_f32 v35, s0, s36, 0 op_sel_hi:[1,0,0]
  0c80: v_mul_legacy_f32_e64 v26, 0x3a802008, s13            ; 0x3a802008=0.0009775171f
  0c8c: v_mul_legacy_f32_e64 v27, 0x3a001002, s12            ; 0x3a001002=0.0004885198f
  0c98: v_rcp_f32_e32 v28, v35
  0c9c: s_waitcnt vmcnt(0)
  0ca0: v_readfirstlane_b32 s11, v24
  0ca4: s_bfe_u32 s15, s11, 0xa000b
  0cac: s_lshr_b32 s0, s11, 21
  0cb0: v_cvt_f32_u32_e32 v25, s15
  0cb4: v_cvt_f32_u32_e32 v24, s0
  0cb8: s_and_b32 s0, s11, 0x7ff
  0cc0: v_cvt_f32_u32_e32 v29, s0
  0cc4: v_add_f32_e32 v25, 0.5, v25
  0cc8: v_add_f32_e32 v24, 0.5, v24
  0ccc: v_fma_f32 v25, v26, v25, s9
  0cd4: v_fma_f32 v27, v27, v24, s8
  0cdc: v_add_f32_e32 v24, 0.5, v29
  0ce0: v_mul_legacy_f32_e64 v26, 0x3a001002, s14            ; 0x3a001002=0.0004885198f
  0cec: v_sub_f32_e32 v29, v19, v25
  0cf0: v_fma_f32 v26, v26, v24, s10
  0cf8: v_mul_legacy_f32_e32 v24, v29, v28
  0cfc: v_sub_f32_e32 v29, v21, v27
  0d00: v_sub_f32_e32 v30, v20, v26
  0d04: v_mul_legacy_f32_e32 v24, v24, v24
  0d08: v_mul_legacy_f32_e32 v29, v29, v28
  0d0c: v_mul_legacy_f32_e32 v28, v30, v28
  0d10: v_fmac_f32_e32 v24, v29, v29
  0d14: v_fmac_f32_e32 v24, v28, v28
  0d18: v_mov_b32_e32 v28, 0
  0d1c: v_cmpx_gt_f32_e32 1.0, v24
  0d20: s_cbranch_execz 0x119                                ; -> L_1188
  0d24: s_nop 0
  0d28: s_add_i32 s8, s74, 32
  0d2c: s_add_i32 s14, s74, 0x148
  0d34: s_buffer_load_dwordx4 s[48:51], s[32:35], s8
  0d3c: s_add_i32 s8, s74, 0x194
  0d44: s_buffer_load_dwordx4 s[36:39], s[32:35], s14
  0d4c: s_buffer_load_dwordx4 s[44:47], s[32:35], s8
  0d54: s_load_dwordx4 s[8:11], s[4:5], 0x1c0
  0d5c: s_add_i32 s14, s74, 48
  0d60: s_waitcnt lgkmcnt(0)
  0d64: s_mov_b32 s51, 0
  0d68: s_buffer_load_dwordx4 s[52:55], s[32:35], s14
  0d70: s_lshl_b32 s0, s36, 5
  0d74: v_fmac_f32_e64 v25, -s45, s49
  0d7c: s_or_b32 s12, s0, 16
  0d80: s_buffer_load_dword s0, s[8:11], s0
  0d88: s_buffer_load_dwordx4 s[40:43], s[8:11], s12
  0d90: v_fmac_f32_e64 v27, -s45, s48
  0d98: s_waitcnt lgkmcnt(0)
  0d9c: v_fmac_f32_e64 v25, s44, s53
  0da4: v_fmac_f32_e64 v26, -s45, s50
  0dac: s_bfe_u32 s36, s38, 0x80000
  0db4: v_fmac_f32_e64 v27, s44, s52
  0dbc: v_sub_f32_e32 v25, v19, v25
  0dc0: v_fmac_f32_e64 v26, s44, s54
  0dc8: v_sub_f32_e32 v27, v21, v27
  0dcc: v_mul_legacy_f32_e32 v28, s49, v25
  0dd0: v_mul_legacy_f32_e32 v25, s53, v25
  0dd4: v_sub_f32_e32 v26, v20, v26
  0dd8: s_mov_b32 s49, 0xc00000
  0de0: v_fmac_f32_e32 v28, s48, v27
  0de4: v_fmac_f32_e32 v25, s52, v27
  0de8: s_lshl_b32 s8, s0, 5
  0dec: s_and_b32 s0, s42, 31
  0df0: s_load_dwordx8 s[8:15], s[6:7], s8
  0df8: v_fmac_f32_e32 v28, s50, v26
  0dfc: v_fma_f32 v25, s54, -v26, -v25
  0e04: v_cvt_f32_ubyte2_e32 v27, s42
  0e08: v_cvt_f32_ubyte3_e32 v30, s42
  0e0c: s_lshl_b32 s42, s0, 16
  0e10: s_lshr_b32 s0, s36, s0
  0e14: s_bfe_u32 s36, s36, s42
  0e18: v_mul_legacy_f32_e64 v29, s47, v25 clamp
  0e20: v_cvt_f32_u32_e32 v26, s0
  0e24: v_mul_legacy_f32_e64 v28, v28, s46 clamp
  0e2c: v_cvt_f32_ubyte0_e32 v31, s36
  0e30: v_mul_legacy_f32_e32 v25, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  0e38: v_mul_legacy_f32_e32 v27, 0x3b808081, v30            ; 0x3b808081=0.003921569f
  0e40: s_movk_i32 s48, 0x92
  0e44: s_mov_b32 s50, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0e4c: v_add_f32_e32 v30, v28, v31
  0e50: v_add_f32_e32 v31, v29, v26
  0e54: v_cvt_f32_ubyte3_e32 v32, s43
  0e58: v_mul_legacy_f32_e32 v26, v25, v30
  0e5c: v_mul_legacy_f32_e32 v27, v27, v31
  0e60: v_mul_legacy_f32_e32 v31, 0x3b808081, v32            ; 0x3b808081=0.003921569f
  0e68: s_waitcnt lgkmcnt(0)
  0e6c: image_sample_lz v25, [v26,v27], s[8:15], s[48:51] dmask:0x8 dim:SQ_RSRC_IMG_2D
  0e78: v_nop
  0e7c: s_add_i32 s14, s74, 0x168
  0e84: s_addk_i32 s74, 0x15c
  0e88: s_buffer_load_dwordx4 s[44:47], s[32:35], s14
  0e90: s_buffer_load_dword s0, s[32:35], s74
  0e98: v_readfirstlane_b32 s54, v31
  0e9c: s_waitcnt lgkmcnt(0)
  0ea0: v_cvt_f32_f16_e32 v30, s46
  0ea4: s_lshr_b32 s8, s47, 16
  0ea8: v_cvt_f32_f16_e32 v33, s44
  0eac: v_cvt_f32_f16_e32 v34, s8
  0eb0: s_and_b32 s8, s37, 1
  0eb4: v_readfirstlane_b32 s55, v30
  0eb8: v_cvt_f32_ubyte2_e32 v30, s43
  0ebc: s_lshr_b32 s0, s0, 16
  0ec0: s_lshr_b32 s44, s44, 16
  0ec4: s_lshr_b32 s52, s45, 16
  0ec8: s_lshr_b32 s42, s46, 16
  0ecc: v_mul_legacy_f32_e32 v30, 0x3b808081, v30            ; 0x3b808081=0.003921569f
  0ed4: s_cmp_eq_u32 s8, 0
  0ed8: s_cselect_b64 s[36:37], exec, 0
  0edc: s_cmp_eq_u32 s8, 1
  0ee0: v_readfirstlane_b32 s53, v30
  0ee4: s_cselect_b64 s[8:9], exec, 0
  0ee8: s_and_b64 vcc, exec, s[8:9]
  0eec: s_waitcnt vmcnt(0)
  0ef0: v_mov_b32_e32 v30, v25
  0ef4: s_cbranch_vccnz 20                                   ; -> L_0f48
  0ef8: s_and_b32 s8, s43, 31
  0efc: s_bfe_u32 s9, s38, 0x80008
  0f04: s_lshl_b32 s11, s8, 16
  0f08: s_lshl_b32 s10, s40, 5
  0f0c: s_bfe_u32 s11, s9, s11
  0f10: s_lshr_b32 s46, s9, s8
  0f14: v_cvt_f32_ubyte0_e32 v30, s11
  0f18: s_load_dwordx8 s[8:15], s[6:7], s10
  0f20: v_cvt_f32_u32_e32 v31, s46
  0f24: v_add_f32_e32 v30, v28, v30
  0f28: v_add_f32_e32 v31, v29, v31
  0f2c: v_mul_legacy_f32_e32 v30, s53, v30
  0f30: v_mul_legacy_f32_e32 v31, s54, v31
  0f34: s_waitcnt lgkmcnt(0)
  0f38: image_sample_lz v30, [v30,v31], s[8:15], s[48:51] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0f44: s_nop 0
L_0f48:
  0f48: v_add_f32_e32 v32, -1.0, v33
  0f4c: v_rcp_f32_e32 v31, v33
  0f50: v_fma_mix_f32 v33, s45, 1.0, -s44 op_sel_hi:[1,0,1]
  0f58: v_cmp_eq_f32_e32 vcc, 0, v34
  0f5c: v_readfirstlane_b32 s8, v32
  0f60: v_rcp_f32_e32 v32, v33
  0f64: s_waitcnt vmcnt(0)
  0f68: v_add_f32_e32 v30, s8, v30
  0f6c: s_and_b64 vcc, exec, vcc
  0f70: s_bfe_u32 s8, s38, 0x80010
  0f78: v_mul_legacy_f32_e64 v30, v30, v31 clamp
  0f80: v_mov_b32_e32 v31, 1.0
  0f84: v_fma_mix_f32 v30, v30, 1.0, -s44 op_sel_hi:[0,0,1]
  0f8c: v_mul_legacy_f32_e64 v30, v30, v32 clamp
  0f94: s_cbranch_vccnz 38                                   ; -> L_1030
  0f98: s_and_b32 s9, s43, 31
  0f9c: s_mov_b32 s50, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0fa4: s_lshl_b32 s10, s9, 16
  0fa8: s_lshr_b32 s44, s8, s9
  0fac: s_bfe_u32 s45, s8, s10
  0fb0: s_lshl_b32 s8, s40, 5
  0fb4: v_cvt_f32_u32_e32 v31, s44
  0fb8: s_load_dwordx8 s[8:15], s[6:7], s8
  0fc0: v_cvt_f32_ubyte0_e32 v32, s45
  0fc4: v_add_f32_e32 v31, v29, v31
  0fc8: v_add_f32_e32 v32, v28, v32
  0fcc: s_mov_b32 s49, 0xc00000
  0fd4: s_movk_i32 s48, 0x92
  0fd8: s_mov_b32 s51, 0
  0fdc: v_mul_legacy_f32_e32 v31, s54, v31
  0fe0: v_mul_legacy_f32_e32 v32, s53, v32
  0fe4: v_add_f32_e64 v34, s55, -1.0
  0fec: v_fma_mix_f32 v33, s47, 1.0, -s42 op_sel_hi:[1,0,1]
  0ff4: v_rcp_f32_e32 v33, v33
  0ff8: s_waitcnt lgkmcnt(0)
  0ffc: image_sample_lz v31, [v32,v31], s[8:15], s[48:51] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1008: v_rcp_f32_e32 v32, s55
  100c: s_waitcnt vmcnt(0)
  1010: v_add_f32_e32 v31, v34, v31
  1014: v_mul_legacy_f32_e64 v31, v31, v32 clamp
  101c: v_fma_mix_f32 v31, v31, 1.0, -s42 op_sel_hi:[0,0,1]
  1024: v_mul_legacy_f32_e64 v31, v31, v33 clamp
  102c: s_nop 0
L_1030:
  1030: v_mov_b32_e32 v32, v25
  1034: s_andn2_b64 vcc, exec, s[36:37]
  1038: s_cbranch_vccnz 25                                   ; -> L_10a0
  103c: s_nop 0
  1040: s_and_b32 s8, s43, 31
  1044: s_lshr_b32 s9, s38, 24
  1048: s_lshl_b32 s10, s8, 16
  104c: s_lshr_b32 s8, s9, s8
  1050: s_bfe_u32 s10, s9, s10
  1054: s_lshl_b32 s9, s40, 5
  1058: v_cvt_f32_u32_e32 v32, s8
  105c: v_cvt_f32_ubyte0_e32 v33, s10
  1060: s_load_dwordx8 s[8:15], s[6:7], s9
  1068: v_add_f32_e32 v29, v29, v32
  106c: v_add_f32_e32 v28, v28, v33
  1070: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  1078: s_mov_b32 s45, 0xc00000
  1080: v_mul_legacy_f32_e32 v29, s54, v29
  1084: s_movk_i32 s44, 0x92
  1088: v_mul_legacy_f32_e32 v28, s53, v28
  108c: s_mov_b32 s47, 0
  1090: s_waitcnt lgkmcnt(0)
  1094: image_sample_lz v32, [v28,v29], s[8:15], s[44:47] dmask:0x1 dim:SQ_RSRC_IMG_2D
L_10a0:
  10a0: v_cvt_f32_f16_e32 v29, s1
  10a4: v_mul_legacy_f32_e32 v28, 0x3f733333, v29            ; 0x3f733333=0.95f
  10ac: v_cmp_le_f32_e32 vcc, v29, v28
  10b0: v_mov_b32_e32 v28, 1.0
  10b4: s_and_b64 vcc, exec, vcc
  10b8: s_cbranch_vccnz 9                                    ; -> L_10e0
  10bc: s_nop 0
  10c0: v_mul_legacy_f32_e32 v28, 0x3d4cccd0, v29            ; 0x3d4cccd0=0.05000001f
  10c8: s_waitcnt vmcnt(0)
  10cc: v_fma_mix_f32 v29, s1, 1.0, -v32 op_sel_hi:[1,0,0]
  10d4: v_rcp_f32_e32 v28, v28
  10d8: v_mul_legacy_f32_e64 v28, v29, v28 clamp
L_10e0:
  10e0: s_lshl_b32 s8, s41, 5
  10e4: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  10ec: s_load_dwordx8 s[8:15], s[6:7], s8
  10f4: s_mov_b32 s41, 0xc00000
  10fc: s_movk_i32 s40, 0x92
  1100: s_mov_b32 s43, 0
  1104: s_waitcnt lgkmcnt(0)
  1108: image_sample_lz v26, [v26,v27], s[8:15], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1114: v_fma_mix_f32 v27, s52, s0, 0 op_sel_hi:[1,1,0]
  111c: s_lshr_b32 s0, s1, 16
  1120: v_fma_mix_f32 v27, v27, s0, 0 op_sel_hi:[0,1,0]
  1128: s_lshr_b32 s0, s3, 16
  112c: v_cvt_f32_f16_e32 v29, s0
  1130: v_fma_mix_f32 v27, v27, s2, 0 op_sel_hi:[0,1,0]
  1138: v_fma_f32 v28, -v28, v29, 1.0
  1140: v_mul_legacy_f32_e32 v25, v27, v25
  1144: v_add_f32_e32 v27, 0xbf266666, v24                   ; 0xbf266666=-0.65f
  114c: v_fma_f32 v24, v24, s39, 1.0
  1154: v_mul_legacy_f32_e32 v25, v25, v30
  1158: v_mad_legacy_f32 v27, 0x4036db6e, -v27, 1.0 clamp    ; 0x4036db6e=2.857143f
  1164: v_rcp_f32_e32 v24, v24
  1168: v_mul_legacy_f32_e32 v25, v25, v31
  116c: v_mul_legacy_f32_e32 v25, v25, v28
  1170: v_mul_legacy_f32_e32 v25, v25, v27
  1174: v_mul_legacy_f32_e32 v24, v25, v24
  1178: s_waitcnt vmcnt(0)
  117c: v_sub_f32_e32 v25, 1.0, v26
  1180: v_mul_legacy_f32_e32 v28, v24, v25
  1184: s_nop 0
L_1188:
  1188: s_mov_b64 exec, s[64:65]
  118c: v_lshrrev_b32_e32 v24, 12, v22
  1190: v_and_b32_e32 v25, 0xffffff, v22
  1198: v_fma_f32 v26, -v23, v23, 1.0
  11a0: v_xor_b32_e32 v24, v25, v24
  11a4: v_max_f32_e32 v26, 0, v26
  11a8: v_cvt_f32_u32_e32 v24, v24
  11ac: v_sqrt_f32_e32 v26, v26
  11b0: v_mul_legacy_f32_e32 v25, 0x33800000, v24            ; 0x33800000=f16(0,0.23438)
  11b8: v_trunc_f32_e32 v25, v25
  11bc: v_fma_f32 v24, 0x33800000, v24, -v25                 ; 0x33800000=f16(0,0.23438)
  11c8: v_sub_f32_e32 v25, 1.0, v18
  11cc: v_cos_f32_e32 v27, v24
  11d0: v_mul_legacy_f32_e32 v25, v35, v25
  11d4: v_sin_f32_e32 v24, v24
  11d8: v_mul_legacy_f32_e32 v29, v25, v28
  11dc: v_fmac_f32_e32 v14, v25, v28
  11e0: v_mul_legacy_f32_e32 v27, v27, v26
  11e4: v_fmac_f32_e32 v13, v29, v23
  11e8: v_mul_legacy_f32_e32 v24, v24, v26
  11ec: v_fmac_f32_e32 v11, v27, v29
  11f0: v_fmac_f32_e32 v12, v24, v29
  11f4: s_nop 0
L_11f8:
  11f8: s_add_i32 s77, s77, 1
  11fc: s_cmp_eq_u32 s77, s72
  1200: s_cbranch_scc0 -399                                  ; -> L_0bc8
  1204: s_nop 0
L_1208:
  1208: v_add_f32_e32 v8, v14, v8
  120c: s_mov_b64 s[2:3], exec
  1210: v_cmpx_lt_f32_e32 0x3a83126f, v14                    ; 0x3a83126f=0.001f
  1218: s_cbranch_execz 0x7d                                 ; -> L_1410
  121c: s_nop 0
  1220: v_lshl_add_u32 v21, s76, 4, v0
  1228: s_add_i32 s0, s67, 96
  1230: s_add_i32 s1, s67, 0x64
  1238: s_add_i32 s10, s67, 0x68
  1240: s_buffer_load_dword s8, s[20:23], s0
  1248: buffer_load_dwordx4 v[24:27], v21, s[16:19], 0 offen
  1250: s_buffer_load_dword s9, s[20:23], s1
  1258: s_buffer_load_dword s10, s[20:23], s10
  1260: s_waitcnt lgkmcnt(0)
  1264: s_lshr_b32 s0, s8, 16
  1268: s_lshr_b32 s1, s9, 16
  126c: s_lshr_b32 s11, s10, 16
  1270: v_cvt_f32_f16_e32 v31, s0
  1274: v_cvt_f32_f16_e32 v32, s1
  1278: v_cvt_f32_f16_e32 v33, s11
  127c: s_waitcnt vmcnt(0)
  1280: v_cvt_f32_u32_sdwa v19, v24 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  1288: v_cvt_f32_u32_sdwa v20, v25 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  1290: v_cvt_f32_u32_sdwa v34, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  1298: v_fma_mix_f32 v30, v27, v7, 0 op_sel_hi:[1,0,0]
  12a0: v_cvt_f32_f16_sdwa v29, v24 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  12a8: v_mul_legacy_f32_e32 v19, 0x37800080, v19            ; 0x37800080=1.525902e-05f
  12b0: v_mul_legacy_f32_e32 v35, 0x37800080, v20            ; 0x37800080=1.525902e-05f
  12b8: v_mul_legacy_f32_e32 v37, 0x37800080, v34            ; 0x37800080=1.525902e-05f
  12c0: v_cvt_f32_f16_sdwa v28, v25 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  12c8: v_cvt_f32_f16_sdwa v23, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  12d0: v_fma_mix_f32 v34, v19, s8, s8 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  12d8: v_cvt_f32_f16_e32 v22, v27
  12dc: v_bfe_u32 v20, v27, 16, 14
  12e4: v_cmp_gt_f32_e32 vcc, v14, v30
  12e8: v_fma_mix_f32 v36, v35, s9, s9 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  12f0: v_fma_mix_f32 v37, v37, s10, s10 op_sel:[0,1,0] op_sel_hi:[0,1,1]
  12f8: v_lshrrev_b32_e32 v19, 30, v27
  12fc: s_and_saveexec_b64 s[0:1], vcc
  1300: v_rcp_f32_e32 v35, v14
  1304: v_mul_legacy_f32_e32 v35, v30, v35
  1308: v_mul_legacy_f32_e32 v11, v35, v11
  130c: v_mul_legacy_f32_e32 v12, v35, v12
  1310: v_mul_legacy_f32_e32 v13, v35, v13
  1314: s_nop 0
  1318: s_mov_b64 exec, s[0:1]
  131c: v_cmp_gt_f32_e64 s[0:1], v8, v30
  1324: v_add_f32_e32 v35, v34, v11
  1328: v_add_f32_e32 v34, v36, v12
  132c: v_add_f32_e32 v30, v37, v13
  1330: s_or_b64 s[0:1], vcc, s[0:1]
  1334: s_and_saveexec_b64 s[0:1], s[0:1]
  1338: s_andn2_b64 s[60:61], s[60:61], exec
  133c: s_cbranch_scc0 70                                    ; -> L_1458
  1340: s_and_b64 exec, s[0:1], s[60:61]
  1344: v_rcp_f32_e32 v9, v31
  1348: v_fma_mix_f32 v28, v35, 1.0, -s8 op_sel_hi:[0,0,1]
  1350: v_fma_mix_f32 v29, v34, 1.0, -s9 op_sel_hi:[0,0,1]
  1358: v_fma_mix_f32 v30, v30, 1.0, -s10 op_sel_hi:[0,0,1]
  1360: s_mov_b32 s0, 16
  1364: v_rcp_f32_e32 v22, v32
  1368: v_and_b32_e32 v27, 0xffff, v27
  1370: v_lshlrev_b32_e32 v20, 16, v20
  1374: v_lshlrev_b32_sdwa v24, s0, v24 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  137c: v_lshlrev_b32_e32 v19, 30, v19
  1380: v_rcp_f32_e32 v23, v33
  1384: v_mul_legacy_f32_e64 v9, v28, v9 clamp
  138c: v_mul_legacy_f32_e64 v22, v29, v22 clamp
  1394: v_cmp_le_f32_e32 vcc, 0.5, v9
  1398: v_mul_legacy_f32_e64 v23, v30, v23 clamp
  13a0: v_cndmask_b32_e64 v28, 0, 0.5, vcc
  13a8: v_cmp_le_f32_e32 vcc, 0.5, v22
  13ac: v_fmac_f32_e32 v28, 0x477fff00, v9                   ; 0x477fff00=65535f
  13b4: v_cndmask_b32_e64 v29, 0, 0.5, vcc
  13bc: v_cmp_le_f32_e32 vcc, 0.5, v23
  13c0: v_lshlrev_b32_sdwa v9, s0, v25 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  13c8: v_lshlrev_b32_sdwa v25, s0, v26 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  13d0: v_fmac_f32_e32 v29, 0x477fff00, v22                  ; 0x477fff00=65535f
  13d8: v_cndmask_b32_e64 v30, 0, 0.5, vcc
  13e0: v_cvt_u32_f32_e32 v22, v28
  13e4: v_fmac_f32_e32 v30, 0x477fff00, v23                  ; 0x477fff00=65535f
  13ec: v_cvt_u32_f32_e32 v23, v29
  13f0: v_or_b32_e32 v22, v24, v22
  13f4: v_cvt_u32_f32_e32 v26, v30
  13f8: v_or_b32_e32 v23, v9, v23
  13fc: v_or_b32_e32 v24, v26, v25
  1400: v_or3_b32 v25, v20, v19, v27
  1408: buffer_store_dwordx4 v[22:25], v21, s[16:19], 0 offen
L_1410:
  1410: s_and_b64 exec, s[2:3], s[60:61]
  1414: s_add_i32 s76, s76, 1
  1418: v_mul_legacy_f32_e32 v14, v14, v18
  141c: v_mul_legacy_f32_e32 v11, v11, v18
  1420: v_mul_legacy_f32_e32 v12, v12, v18
  1424: v_mul_legacy_f32_e32 v13, v13, v18
  1428: v_mov_b32_e32 v9, s76
  142c: s_cmp_ge_u32 s76, s66
  1430: s_cbranch_scc0 -639                                  ; -> L_0a38
  1434: v_mov_b32_e32 v22, 0
  1438: v_mov_b32_e32 v20, 0
  143c: v_mov_b32_e32 v19, 0
  1440: v_mov_b32_e32 v23, v22
  1444: v_mov_b32_e32 v28, v22
  1448: v_mov_b32_e32 v29, v22
  144c: v_mov_b32_e32 v30, v22
  1450: v_mov_b32_e32 v34, v22
  1454: v_mov_b32_e32 v35, v22
L_1458:
  1458: s_mov_b64 exec, s[58:59]
  145c: s_branch 8                                           ; -> L_1480
L_1460:
  1460: v_mov_b32_e32 v19, 0
  1464: v_mov_b32_e32 v23, v22
  1468: v_mov_b32_e32 v28, v22
  146c: v_mov_b32_e32 v29, v22
  1470: v_mov_b32_e32 v30, v22
  1474: v_mov_b32_e32 v20, v19
  1478: v_mov_b32_e32 v34, v22
  147c: v_mov_b32_e32 v35, v22
L_1480:
  1480: v_cmpx_gt_u32_e32 s66, v9
  1484: s_cbranch_execz 84                                   ; -> L_15d8
  1488: s_add_i32 s0, s67, 96
  1490: s_add_i32 s1, s67, 0x64
  1498: s_buffer_load_dword s0, s[20:23], s0
  14a0: s_addk_i32 s67, 0x68
  14a4: s_buffer_load_dword s1, s[20:23], s1
  14ac: s_buffer_load_dword s2, s[20:23], s67
  14b4: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  14bc: v_cvt_f16_f32_e32 v11, v22
  14c0: v_cvt_f16_f32_sdwa v10, v23 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  14c8: v_lshlrev_b32_e32 v12, 16, v20
  14cc: v_lshlrev_b32_e32 v13, 30, v19
  14d0: s_waitcnt lgkmcnt(0)
  14d4: s_lshr_b32 s4, s0, 16
  14d8: v_fma_mix_f32 v4, v35, 1.0, -s0 op_sel_hi:[0,0,1]
  14e0: v_cvt_f32_f16_e32 v1, s4
  14e4: s_lshr_b32 s3, s1, 16
  14e8: s_lshr_b32 s4, s2, 16
  14ec: v_cvt_f32_f16_e32 v2, s3
  14f0: v_cvt_f32_f16_e32 v3, s4
  14f4: v_rcp_f32_e32 v1, v1
  14f8: v_fma_mix_f32 v5, v34, 1.0, -s1 op_sel_hi:[0,0,1]
  1500: v_fma_mix_f32 v6, v30, 1.0, -s2 op_sel_hi:[0,0,1]
  1508: s_mov_b64 s[0:1], exec
  150c: v_rcp_f32_e32 v2, v2
  1510: v_rcp_f32_e32 v3, v3
  1514: v_mul_legacy_f32_e64 v1, v4, v1 clamp
  151c: v_cvt_f16_f32_sdwa v4, v29 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  1524: v_mul_legacy_f32_e64 v2, v5, v2 clamp
  152c: v_cmp_le_f32_e32 vcc, 0.5, v1
  1530: v_cvt_f16_f32_sdwa v5, v28 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  1538: v_mul_legacy_f32_e64 v3, v6, v3 clamp
  1540: v_cndmask_b32_e64 v6, 0, 0.5, vcc
  1548: v_cmp_le_f32_e32 vcc, 0.5, v2
  154c: v_fmac_f32_e32 v6, 0x477fff00, v1                    ; 0x477fff00=65535f
  1554: v_cndmask_b32_e64 v7, 0, 0.5, vcc
  155c: v_cmp_le_f32_e32 vcc, 0.5, v3
  1560: v_cvt_u32_f32_e32 v1, v6
  1564: v_fmac_f32_e32 v7, 0x477fff00, v2                    ; 0x477fff00=65535f
  156c: v_cndmask_b32_e64 v8, 0, 0.5, vcc
  1574: v_and_b32_e32 v6, 0xffff, v11
  157c: v_or_b32_e32 v1, v4, v1
  1580: v_cvt_u32_f32_e32 v2, v7
  1584: v_fmac_f32_e32 v8, 0x477fff00, v3                    ; 0x477fff00=65535f
  158c: v_or3_b32 v4, v13, v12, v6
  1594: v_or_b32_e32 v2, v5, v2
  1598: v_cvt_u32_f32_e32 v3, v8
  159c: v_or_b32_e32 v3, v3, v10
  15a0: s_branch 3                                           ; -> L_15b0
  15a4: s_nop 0
L_15a8:
  15a8: s_and_b64 exec, s[2:3], s[0:1]
  15ac: s_nop 0
L_15b0:
  15b0: v_lshl_add_u32 v5, v9, 4, v0
  15b8: v_add_nc_u32_e32 v9, 1, v9
  15bc: s_mov_b64 s[2:3], exec
  15c0: buffer_store_dwordx4 v[1:4], v5, s[16:19], 0 offen
  15c8: v_cmpx_eq_u32_e32 s66, v9
  15cc: s_nop 0
  15d0: s_andn2_b64 s[0:1], s[0:1], exec
  15d4: s_cbranch_scc1 -12                                   ; -> L_15a8
L_15d8:
  15d8: s_endpgm
