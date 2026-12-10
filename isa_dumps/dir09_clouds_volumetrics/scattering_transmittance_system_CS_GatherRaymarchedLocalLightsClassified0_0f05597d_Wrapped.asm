; ============================================================================
; SHADER: scattering_transmittance_system:CS_GatherRaymarchedLocalLightsClassified0_0f05597d_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x8660 (34040B, header) | INSNS: 6260 | BAD: 0 | CONST_POOL: 124B
; ----------------------------------------------------------------------------
; USED RESOURCES (41 entries):
;   sampler root=immediate_sampler slot=20 sgpr=s0  tbl_off=0x000 (  0) reg=  7 stride=0 dw=4
;   sampler root=immediate_sampler slot= 7 sgpr=s0  tbl_off=0x000 (  0) reg=  5 stride=0 dw=4
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot= 8 sgpr=s0  tbl_off=0x000 (  0) reg=  2 stride=0 dw=4
;   sampler root=immediate_sampler slot=18 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot= 4 sgpr=s0  tbl_off=0x000 (  0) reg=  8 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg= 13 stride=0 dw=4
;   sampler root=immediate_sampler slot=12 sgpr=s0  tbl_off=0x000 (  0) reg= 14 stride=0 dw=4
;   sampler root=immediate_sampler slot=21 sgpr=s0  tbl_off=0x000 (  0) reg= 19 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 22 stride=136 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg= 48 stride=8 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x028 ( 40) reg=248 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x030 ( 48) reg= 90 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x040 ( 64) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x050 ( 80) reg= 47 stride=512 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x060 ( 96) reg= 55 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c0 (192) reg=291 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c8 (200) reg=278 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x158 (344) reg=246 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1b0 (432) reg= 45 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1b8 (440) reg= 65 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1d0 (464) reg=247 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x258 (600) reg= 50 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x320 (800) reg= 12 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x328 (808) reg= 11 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=345 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=324 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=268 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=266 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=313 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=316 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=272 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 35 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 44 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg= 23 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg= 34 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg= 20 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg= 26 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x078 (120) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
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
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=46 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=29 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=248 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=90 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=18 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=316 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=272 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=324 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=268 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=345 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=313 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=266 tbl_off=0x020
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s96, s5
  0008: s_mov_b32 s97, 0
  000c: s_mov_b32 s2, s7
  0010: s_load_dwordx4 s[68:71], s[96:97], null
  0018: v_mov_b32_e32 v6, s2
  001c: s_mov_b32 s5, 0
  0020: s_load_dwordx4 s[64:67], s[96:97], 64
  0028: s_load_dwordx8 s[8:15], s[96:97], 0xc0
  0030: s_load_dwordx8 s[24:31], s[96:97], 0xa0
  0038: s_load_dwordx8 s[40:47], s[96:97], 0xe0
  0040: s_load_dwordx8 s[56:63], s[96:97], 0x80
  0048: s_load_dwordx4 s[88:91], s[4:5], 0xc0
  0050: s_load_dwordx4 s[80:83], s[4:5], 0x120
  0058: s_load_dwordx8 s[16:23], s[4:5], 0x6e0
  0060: s_load_dwordx8 s[32:39], s[4:5], 0x960
  0068: s_load_dwordx8 s[48:55], s[4:5], 0x6c0
  0070: s_load_dwordx4 s[92:95], s[4:5], 0xc80
  0078: s_load_dwordx4 s[84:87], s[4:5], 0xca0
  0080: s_getpc_b64 s[2:3]
  0084: s_add_u32 s2, s2, 0x8478
  008c: s_addc_u32 s3, s3, 0
  0090: v_mov_b32_e32 v5, 0
  0094: v_mov_b32_e32 v4, 0x322bcc77                         ; 0x322bcc77=f16(-17.859,0.19275)
  009c: s_mov_b32 s98, 0
  00a0: s_mov_b32 s7, 0
  00a4: s_waitcnt lgkmcnt(0)
  00a8: buffer_load_format_x v6, v6, s[68:71], 0 idxen
  00b0: v_mov_b32_e32 v27, v5
  00b4: s_buffer_load_dwordx4 s[76:79], s[64:67], 28
  00bc: s_buffer_load_dwordx4 s[68:71], s[64:67], 40
  00c4: s_buffer_load_dwordx4 s[72:75], s[64:67], 16
  00cc: s_buffer_load_dwordx2 s[88:89], s[88:91], null
  00d4: s_buffer_load_dwordx4 s[64:67], s[92:95], 8
  00dc: s_buffer_load_dwordx2 s[90:91], s[84:87], 0x1b0
  00e4: s_waitcnt vmcnt(0)
  00e8: v_readfirstlane_b32 s0, v6
  00ec: s_lshl_b32 s1, s0, 3
  00f0: s_waitcnt lgkmcnt(0)
  00f4: s_bfe_u32 s75, s0, 0x80008
  00fc: s_and_b32 s0, s1, 0x7f8
  0104: v_lshl_add_u32 v1, s75, 2, v1
  010c: v_add_nc_u32_e32 v0, s0, v0
  0110: v_lshlrev_b32_e32 v9, 1, v1
  0114: image_load v[6:7], v[0:1], s[56:63] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  011c: v_lshlrev_b32_e32 v8, 1, v0
  0120: s_buffer_load_dwordx2 s[56:57], s[84:87], 0x1d0
  0128: v_or_b32_e32 v11, 1, v9
  012c: v_or_b32_e32 v10, 1, v8
  0130: s_waitcnt vmcnt(0)
  0134: v_cvt_u32_f32_e32 v6, v6
  0138: v_cmp_eq_u32_e64 s0, 1, v6
  0140: v_cmp_eq_u32_e32 vcc_lo, 2, v6
  0144: v_cmp_eq_u32_e64 s1, 3, v6
  014c: s_or_b32 s0, vcc_lo, s0
  0150: s_or_b32 vcc_lo, s1, vcc_lo
  0154: v_cndmask_b32_e64 v6, v8, v10, s0
  015c: v_cndmask_b32_e32 v9, v9, v11, vcc_lo
  0160: image_load v11, v[0:1], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0168: image_load v20, v[0:1], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0170: v_cndmask_b32_e64 v10, v6, v8, s1
  0178: v_cvt_f32_u32_e32 v6, v9
  017c: v_and_b32_e32 v15, 63, v9
  0180: v_cvt_f32_u32_e32 v8, v10
  0184: v_add_f32_e32 v6, 0.5, v6
  0188: v_and_b32_e32 v10, 63, v10
  018c: v_add_f32_e32 v8, 0.5, v8
  0190: v_mul_legacy_f32_e32 v6, s91, v6
  0194: v_mul_legacy_f32_e32 v8, s90, v8
  0198: v_mul_legacy_f32_e32 v12, s65, v6
  019c: v_mul_legacy_f32_e32 v13, s64, v8
  01a0: v_cvt_u32_f32_e32 v12, v12
  01a4: v_fma_f32 v28, v8, 2.0, -1.0
  01ac: v_cvt_u32_f32_e32 v14, v13
  01b0: image_load v21, [v14,v12], s[48:55] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  01bc: image_load v22, [v10,v15,v5], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  01c8: image_load v16, v5, s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  01d0: image_load v17, v[0:1], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  01d8: v_nop
  01dc: s_buffer_load_dword s8, s[84:87], 0x4b0
  01e4: s_buffer_load_dwordx2 s[0:1], s[80:83], 0x50c
  01ec: v_fma_f32 v10, v6, -2.0, 1.0
  01f4: v_mov_b32_e32 v15, 68
  01fc: v_fma_f32 v18, v10, s77, s78
  0204: v_fma_f32 v19, v10, s73, s74
  020c: v_fma_f32 v25, s69, v10, s70
  0214: v_mov_b32_e32 v10, v5
  0218: v_fmac_f32_e32 v18, s76, v28
  021c: v_fmac_f32_e32 v19, s72, v28
  0220: v_fmac_f32_e32 v25, s68, v28
  0224: v_mul_legacy_f32_e32 v24, v18, v18
  0228: s_waitcnt lgkmcnt(0)
  022c: v_cvt_i32_f32_e32 v9, s8
  0230: v_cvt_f32_u32_e32 v13, s1
  0234: v_fmac_f32_e32 v24, v19, v19
  0238: v_readfirstlane_b32 s8, v9
  023c: v_cvt_f32_u32_e32 v9, s0
  0240: v_mul_legacy_f32_e32 v13, v13, v6
  0244: v_fmac_f32_e32 v24, v25, v25
  0248: s_ashr_i32 s9, s8, 31
  024c: v_mul_legacy_f32_e32 v9, v9, v8
  0250: s_lshl_b64 s[8:9], s[8:9], 2
  0254: v_cvt_u32_f32_e32 v26, v13
  0258: s_add_u32 s2, s8, s2
  025c: s_addc_u32 s3, s9, s3
  0260: v_cvt_u32_f32_e32 v9, v9
  0264: s_load_dword s2, s[2:3], null
  026c: v_rsq_f32_e32 v36, v24
  0270: v_mul_legacy_f32_e32 v24, s56, v8
  0274: v_mov_b32_e32 v13, v5
  0278: v_mul_lo_u32 v23, v9, s1
  0280: v_mov_b32_e32 v9, v5
  0284: v_cvt_u32_f32_e32 v24, v24
  0288: v_mul_legacy_f32_e32 v32, v36, v18
  028c: v_add_nc_u32_e32 v26, v23, v26
  0290: v_mul_legacy_f32_e32 v33, v36, v25
  0294: v_lshl_add_u32 v28, v26, 2, v26
  029c: s_waitcnt lgkmcnt(0)
  02a0: v_cvt_f32_i32_e32 v31, s2
  02a4: v_lshl_add_u32 v30, v26, 3, v28
  02ac: v_mov_b32_e32 v26, v5
  02b0: v_mov_b32_e32 v28, v5
  02b4: s_waitcnt vmcnt(5)
  02b8: v_cmp_ne_u32_e64 s0, -1, v11
  02c0: s_waitcnt vmcnt(4)
  02c4: v_mul_legacy_f32_e32 v29, s88, v20
  02c8: v_mul_legacy_f32_e32 v20, s57, v6
  02cc: v_cvt_u32_f32_e32 v23, v20
  02d0: s_waitcnt vmcnt(3)
  02d4: v_med3_f32 v21, v21, s71, s67
  02dc: s_waitcnt vmcnt(2)
  02e0: v_fmac_f32_e32 v22, 0x3e800000, v31                  ; 0x3e800000=0.25f
  02e8: v_mul_legacy_f32_e32 v31, v36, v19
  02ec: v_subrev_f32_e32 v20, s66, v21
  02f0: v_fract_f32_e32 v34, v22
  02f4: v_mov_b32_e32 v21, v5
  02f8: v_mov_b32_e32 v22, v5
  02fc: v_rcp_f32_e32 v35, v20
  0300: v_mov_b32_e32 v20, v5
  0304: s_nop 0
L_0308:
  0308: s_load_dwordx4 s[8:11], s[96:97], 32
  0310: v_add3_u32 v36, v30, s98, 1
  0318: s_waitcnt lgkmcnt(0)
  031c: buffer_load_format_x v36, v36, s[8:11], 0 idxen
  0324: s_or_saveexec_b32 s1, -1
  0328: s_waitcnt vmcnt(0)
  032c: v_cndmask_b32_e64 v2, 0, v36, s1
  0334: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  033c: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  0344: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  034c: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  0354: v_permlanex16_b32 v3, v2, 0, 0
  035c: v_or_b32_e32 v2, v3, v2
  0360: v_readlane_b32 s2, v2, 0
  0368: s_mov_b32 exec_lo, s1
  036c: s_cmp_eq_u32 s2, 0
  0370: s_cbranch_scc1 0x2019                                ; -> L_83d8
  0374: s_nop 0
  0378: v_mov_b32_e32 v36, s2
  037c: s_branch 2                                           ; -> L_0388
L_0380:
  0380: v_mov_b32_e32 v36, s69
  0384: s_nop 0
L_0388:
  0388: s_load_dwordx4 s[20:23], s[4:5], 0x140
  0390: v_readfirstlane_b32 s62, v36
  0394: s_lshl_b32 s2, s98, 5
  0398: s_load_dwordx4 s[12:15], s[4:5], 0x180
  03a0: s_ff1_i32_b32 s1, s62
  03a4: s_add_i32 s63, s1, s2
  03a8: s_and_b32 s36, s1, 31
  03ac: s_lshl_b32 s64, s63, 9
  03b0: s_or_b32 s65, s64, 16
  03b4: s_or_b32 s1, s64, 0x7c
  03bc: s_or_b32 s67, s64, 32
  03c0: s_or_b32 s3, s64, 0x1b0
  03c8: s_or_b32 s68, s64, 0x190
  03d0: s_waitcnt lgkmcnt(0)
  03d4: s_buffer_load_dwordx4 s[16:19], s[20:23], s65
  03dc: s_buffer_load_dwordx4 s[28:31], s[20:23], s64
  03e4: s_buffer_load_dword s2, s[20:23], s1
  03ec: s_buffer_load_dwordx4 s[8:11], s[20:23], s67
  03f4: s_or_b32 s1, s64, 0x84
  03fc: s_waitcnt lgkmcnt(0)
  0400: s_or_b32 s31, s64, 88
  0408: s_buffer_load_dword s1, s[20:23], s1
  0410: s_buffer_load_dwordx4 s[24:27], s[20:23], s3
  0418: s_buffer_load_dwordx2 s[60:61], s[20:23], s31
  0420: v_fma_mix_f32 v36, s17, s17, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  0428: s_and_b32 s3, s16, 0x1ff
  0430: s_lshr_b32 s73, s18, 30
  0434: s_lshl_b32 s3, s3, 4
  0438: s_lshr_b32 s72, s11, 16
  043c: v_fma_mix_f32 v36, s17, s17, v36 op_sel_hi:[1,1,0]
  0444: s_buffer_load_dwordx4 s[32:35], s[12:15], s3
  044c: v_fma_mix_f32 v39, s11, s11, 0 op_sel_hi:[1,1,0]
  0454: v_cvt_f32_f16_e32 v40, s72
  0458: v_mov_b32_e32 v44, s28
  045c: v_fma_mix_f32 v36, s18, s18, v36 op_sel_hi:[1,1,0]
  0464: v_mov_b32_e32 v45, s29
  0468: v_mov_b32_e32 v46, s30
  046c: v_cvt_f32_f16_e32 v37, s2
  0470: s_lshr_b32 s71, s2, 16
  0474: v_rsq_f32_e32 v38, v36
  0478: s_waitcnt lgkmcnt(0)
  047c: s_lshr_b32 s70, s1, 16
  0480: v_cvt_f32_f16_e32 v36, s11
  0484: v_readfirstlane_b32 s81, v40
  0488: v_readfirstlane_b32 s77, v39
  048c: s_cmp_eq_u32 s73, 1
  0490: s_cselect_b32 s31, exec_lo, 0
  0494: s_cmp_lg_u32 s73, 1
  0498: v_fma_mix_f32 v41, v38, s17, 0 op_sel_hi:[0,1,0]
  04a0: v_fma_mix_f32 v42, v38, s17, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  04a8: v_fma_mix_f32 v38, v38, s18, 0 op_sel_hi:[0,1,0]
  04b0: v_readfirstlane_b32 s79, v41
  04b4: v_readfirstlane_b32 s80, v42
  04b8: v_readfirstlane_b32 s92, v38
  04bc: s_cbranch_scc1 0x1d2                                 ; -> L_0c08
  04c0: s_load_dwordx4 s[12:15], s[4:5], 0x140
  04c8: s_add_i32 s1, s64, 68
  04d0: v_cvt_f32_f16_e32 v36, s10
  04d4: s_lshr_b32 s3, s61, 16
  04d8: v_mul_legacy_f32_e64 v39, s28, s28
  04e0: v_mov_b32_e32 v61, 0xff7fffff
  04e8: v_mov_b32_e32 v60, 0x7f7fffff
  04f0: v_rcp_f32_e32 v36, v36
  04f4: s_mov_b32 s8, exec_lo
  04f8: v_fmac_f32_e64 v39, s29, s29
  0500: v_fmac_f32_e64 v39, s30, s30
  0508: s_waitcnt vmcnt(0)
  050c: v_fma_mix_f32 v51, s10, v36, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0514: s_waitcnt lgkmcnt(0)
  0518: s_buffer_load_dword s1, s[12:15], s1
  0520: v_rcp_f32_e32 v38, v51
  0524: s_waitcnt lgkmcnt(0)
  0528: v_cvt_f32_f16_e32 v36, s1
  052c: v_rcp_f32_e32 v40, v36
  0530: v_cvt_f32_f16_e32 v36, s3
  0534: v_mul_legacy_f32_e32 v38, v40, v38
  0538: v_max_f32_e32 v36, v36, v38
  053c: v_min_f32_e32 v50, v37, v36
  0540: v_mul_legacy_f32_e32 v55, s80, v50
  0544: v_mul_legacy_f32_e32 v53, s79, v50
  0548: v_mul_legacy_f32_e32 v56, s92, v50
  054c: v_mul_legacy_f32_e32 v41, v50, v51
  0550: v_mul_legacy_f32_e32 v38, v50, v50
  0554: v_mul_legacy_f32_e32 v36, s29, v55
  0558: v_mul_legacy_f32_e32 v43, v55, v32
  055c: v_fma_f32 v47, v41, v41, v38
  0564: v_fma_f32 v36, -s28, v53, -v36
  056c: v_fmac_f32_e32 v43, v53, v31
  0570: v_rcp_f32_e32 v47, v47
  0574: v_fmac_f32_e64 v36, -s30, v56
  057c: v_fmac_f32_e32 v43, v56, v33
  0580: v_mul_legacy_f32_e32 v42, v36, v36
  0584: v_mul_legacy_f32_e32 v47, v38, v47
  0588: v_rcp_f32_e32 v48, v42
  058c: v_mul_legacy_f32_e32 v42, s29, v32
  0590: v_fma_f32 v42, -s28, v31, -v42
  0598: v_mul_legacy_f32_e32 v49, v43, v48
  059c: v_mul_legacy_f32_e32 v52, v38, v48
  05a0: v_mul_legacy_f32_e32 v48, v36, v48
  05a4: v_fmac_f32_e64 v42, -s30, v33
  05ac: v_mul_legacy_f32_e32 v49, v49, v43
  05b0: v_mul_legacy_f32_e32 v57, v52, v39
  05b4: v_mul_legacy_f32_e32 v48, v48, v43
  05b8: v_mul_legacy_f32_e32 v58, v52, v42
  05bc: v_fma_f32 v54, v47, v52, -v49
  05c4: v_fma_f32 v49, v57, v47, -1.0
  05cc: v_fma_f32 v52, v58, v47, -v48
  05d4: v_mov_b32_e32 v48, v61
  05d8: v_mul_legacy_f32_e32 v47, v49, v54
  05dc: v_fma_f32 v57, v52, v52, -v47
  05e4: v_mov_b32_e32 v47, v60
  05e8: v_add_f32_e32 v49, 0x3dcccccd, v57                   ; 0x3dcccccd=0.1f
  05f0: v_cmpx_lt_f32_e32 0, v49
  05f4: s_cbranch_execz 0x182                                ; -> L_0c00
  05f8: v_sub_f32_e64 v49, -v55, s29
  0600: v_sub_f32_e64 v48, -v53, s28
  0608: v_sub_f32_e64 v47, -v56, s30
  0610: v_mul_f32_e32 v60, v41, v43
  0614: v_fma_mix_f32 v51, v51, s2, 0 op_sel_hi:[0,1,0]
  061c: v_mul_legacy_f32_e64 v55, -v49, v55
  0624: s_mov_b32 s1, exec_lo
  0628: v_mul_f32_e32 v60, v60, v60
  062c: v_fma_f32 v55, v48, v53, -v55
  0634: v_fmac_f32_e32 v55, v47, v56
  0638: v_mul_legacy_f32_e32 v53, v55, v32
  063c: v_mul_legacy_f32_e32 v56, v55, v31
  0640: v_mul_legacy_f32_e32 v58, v55, v33
  0644: v_fma_f32 v53, v43, v49, -v53
  064c: v_fma_f32 v56, v43, v48, -v56
  0654: v_fma_f32 v61, v43, v47, -v58
  065c: v_max_f32_e32 v58, 0, v57
  0660: v_mov_b32_e32 v57, 0xff7fffff
  0668: v_mul_legacy_f32_e32 v59, v53, v53
  066c: v_cvt_f32_f16_e32 v53, s61
  0670: v_fmac_f32_e32 v59, v56, v56
  0674: v_rcp_f32_e32 v53, v53
  0678: v_mov_b32_e32 v56, 0x7f7fffff
  0680: v_fmac_f32_e32 v59, v61, v61
  0684: v_cmpx_lt_f32_e32 v59, v60
  0688: v_rcp_f32_e32 v56, v43
  068c: v_mul_legacy_f32_e64 v55, -v55, v56
  0694: v_min_f32_e32 v56, 0x7f7fffff, v55
  069c: v_max_f32_e32 v57, 0xff7fffff, v55
  06a4: s_nop 0
  06a8: s_mov_b32 exec_lo, s1
  06ac: v_sqrt_f32_e32 v55, v58
  06b0: v_rcp_f32_e32 v54, v54
  06b4: v_sub_f32_e64 v58, -v52, v55
  06bc: v_sub_f32_e32 v52, v55, v52
  06c0: v_mul_legacy_f32_e32 v58, v58, v54
  06c4: v_mul_legacy_f32_e32 v52, v52, v54
  06c8: v_fma_f32 v55, v58, v43, v36
  06d0: v_fmac_f32_e32 v36, v52, v43
  06d4: v_min_f32_e32 v43, v56, v58
  06d8: v_add_f32_e32 v54, 0x3dcccccd, v55                   ; 0x3dcccccd=0.1f
  06e0: v_cmp_le_f32_e32 vcc_lo, v55, v38
  06e4: v_add_f32_e32 v55, 0x3dcccccd, v36                   ; 0x3dcccccd=0.1f
  06ec: v_cmp_le_f32_e64 s1, 0, v54
  06f4: v_max_f32_e32 v54, v57, v58
  06f8: s_and_b32 vcc_lo, vcc_lo, s1
  06fc: v_cmp_le_f32_e64 s1, 0, v55
  0704: v_cndmask_b32_e32 v56, v56, v43, vcc_lo
  0708: v_cndmask_b32_e32 v54, v57, v54, vcc_lo
  070c: v_cmp_le_f32_e32 vcc_lo, v36, v38
  0710: v_fma_f32 v43, v42, v42, -v39
  0718: v_mov_b32_e32 v36, 0x7f7fffff
  0720: v_min_f32_e32 v38, v56, v52
  0724: v_max_f32_e32 v39, v54, v52
  0728: s_and_b32 vcc_lo, vcc_lo, s1
  072c: v_fmac_f32_e32 v43, v37, v37
  0730: v_mov_b32_e32 v37, 0xff7fffff
  0738: v_cndmask_b32_e32 v38, v56, v38, vcc_lo
  073c: v_cndmask_b32_e32 v39, v54, v39, vcc_lo
  0740: s_mov_b32 s1, exec_lo
  0744: v_cmpx_lt_f32_e32 0, v43
  0748: v_sqrt_f32_e32 v37, v43
  074c: v_sub_f32_e64 v36, -v42, v37
  0754: v_sub_f32_e32 v37, v37, v42
  0758: s_mov_b32 exec_lo, s1
  075c: v_cmp_ge_f32_e32 vcc_lo, v40, v51
  0760: v_mov_b32_e32 v51, 0xff7fffff
  0768: v_mov_b32_e32 v52, 0x7f7fffff
  0770: s_and_b32 vcc_lo, exec_lo, vcc_lo
  0774: v_mov_b32_e32 v43, v51
  0778: v_mov_b32_e32 v42, v52
  077c: s_cbranch_vccnz 0xf8                                 ; -> L_0b60
  0780: v_fma_mix_f32 v43, v53, 1.0, s3 op_sel_hi:[0,0,1]
  0788: s_mov_b32 s1, exec_lo
  078c: v_max_f32_e32 v52, v50, v43
  0790: v_sub_f32_e32 v42, v52, v50
  0794: v_fma_f32 v53, -v52, s80, -s29
  079c: v_fma_f32 v51, -v52, s79, -s28
  07a4: v_fma_f32 v50, -v52, s92, -s30
  07ac: v_mul_legacy_f32_e32 v43, s80, v42
  07b0: v_mul_legacy_f32_e32 v57, s79, v42
  07b4: v_mul_legacy_f32_e32 v42, s92, v42
  07b8: v_mul_legacy_f32_e32 v54, v49, v43
  07bc: v_mul_legacy_f32_e32 v55, v32, v43
  07c0: v_fmac_f32_e32 v54, v48, v57
  07c4: v_fmac_f32_e32 v55, v31, v57
  07c8: v_fmac_f32_e32 v54, v47, v42
  07cc: v_fmac_f32_e32 v55, v33, v42
  07d0: v_mul_legacy_f32_e32 v56, v54, v32
  07d4: v_mul_legacy_f32_e32 v58, v54, v31
  07d8: v_mul_legacy_f32_e32 v60, v54, v33
  07dc: v_fma_f32 v59, v55, v49, -v56
  07e4: v_mul_legacy_f32_e32 v56, v43, v43
  07e8: v_mul_legacy_f32_e64 v43, -v53, v43
  07f0: v_fma_f32 v58, v55, v48, -v58
  07f8: v_fma_f32 v60, v55, v47, -v60
  0800: v_mul_legacy_f32_e32 v59, v59, v59
  0804: v_fmac_f32_e32 v56, v57, v57
  0808: v_fma_f32 v57, v51, v57, -v43
  0810: v_mul_f32_e32 v43, v41, v55
  0814: v_fmac_f32_e32 v59, v58, v58
  0818: v_fmac_f32_e32 v56, v42, v42
  081c: v_fmac_f32_e32 v57, v50, v42
  0820: v_mul_f32_e32 v58, v43, v43
  0824: v_mov_b32_e32 v42, 0x7f7fffff
  082c: v_fmac_f32_e32 v59, v60, v60
  0830: v_mov_b32_e32 v43, 0xff7fffff
  0838: v_cmpx_lt_f32_e32 v59, v58
  083c: s_nop 0
  0840: v_rcp_f32_e32 v43, v55
  0844: v_mul_legacy_f32_e64 v43, -v54, v43
  084c: v_min_f32_e32 v42, 0x7f7fffff, v43
  0854: v_max_f32_e32 v43, 0xff7fffff, v43
  085c: s_nop 0
  0860: s_mov_b32 exec_lo, s1
  0864: v_mul_legacy_f32_e32 v58, v57, v32
  0868: v_mul_legacy_f32_e32 v59, v57, v31
  086c: v_mul_legacy_f32_e32 v60, v57, v33
  0870: s_mov_b32 s1, exec_lo
  0874: v_fma_f32 v58, v55, v53, -v58
  087c: v_fma_f32 v59, v55, v51, -v59
  0884: v_fma_f32 v60, v55, v50, -v60
  088c: v_mul_legacy_f32_e32 v58, v58, v58
  0890: v_fmac_f32_e32 v58, v59, v59
  0894: v_mul_f32_e32 v59, v40, v55
  0898: v_fmac_f32_e32 v58, v60, v60
  089c: v_mul_f32_e32 v59, v59, v59
  08a0: v_cmpx_lt_f32_e32 v58, v59
  08a4: s_nop 0
  08a8: v_rcp_f32_e32 v58, v55
  08ac: v_mul_legacy_f32_e64 v57, -v57, v58
  08b4: v_min_f32_e32 v42, v42, v57
  08b8: v_max_f32_e32 v43, v43, v57
  08bc: s_nop 0
  08c0: s_mov_b32 exec_lo, s1
  08c4: v_mul_legacy_f32_e32 v57, v32, v49
  08c8: v_mul_legacy_f32_e32 v49, v49, v49
  08cc: v_sub_f32_e32 v58, v41, v40
  08d0: v_mul_legacy_f32_e32 v59, v56, v41
  08d4: v_mul_legacy_f32_e32 v62, v54, v54
  08d8: v_fmac_f32_e32 v57, v31, v48
  08dc: v_fmac_f32_e32 v49, v48, v48
  08e0: v_add_f32_e32 v48, v58, v58
  08e4: v_fma_f32 v60, v58, v58, v56
  08ec: v_mul_legacy_f32_e32 v61, v56, v56
  08f0: v_fmac_f32_e32 v57, v33, v47
  08f4: v_fmac_f32_e32 v49, v47, v47
  08f8: v_fma_f32 v47, v48, v54, -v59
  0900: v_mul_legacy_f32_e32 v48, v55, v55
  0904: v_mul_legacy_f32_e32 v59, v60, v54
  0908: v_mul_legacy_f32_e32 v58, v58, v41
  090c: s_mov_b32 s3, exec_lo
  0910: v_mul_legacy_f32_e32 v63, v47, v41
  0914: v_mul_legacy_f32_e32 v47, v48, v60
  0918: v_mul_legacy_f32_e32 v48, v59, v55
  091c: v_mul_legacy_f32_e32 v59, v62, v60
  0920: v_fmac_f32_e32 v63, v49, v56
  0924: v_fma_f32 v47, v56, v56, -v47
  092c: v_fma_f32 v41, v61, v57, -v48
  0934: v_mul_legacy_f32_e32 v48, v58, v56
  0938: v_fma_f32 v49, v63, v56, -v59
  0940: v_fmac_f32_e32 v41, v48, v55
  0944: v_mul_legacy_f32_e32 v48, v49, v47
  0948: v_fma_f32 v48, v41, v41, -v48
  0950: v_cmpx_lt_f32_e32 0, v48
  0954: s_cbranch_execz 26                                   ; -> L_09c0
  0958: v_sqrt_f32_e32 v48, v48
  095c: v_rcp_f32_e32 v47, v47
  0960: v_sub_f32_e64 v49, -v41, v48
  0968: v_sub_f32_e32 v41, v48, v41
  096c: v_mul_legacy_f32_e32 v49, v49, v47
  0970: v_mul_legacy_f32_e32 v41, v41, v47
  0974: v_fma_f32 v48, v49, v55, v54
  097c: v_min_f32_e32 v47, v42, v49
  0980: v_fmac_f32_e32 v54, v41, v55
  0984: v_cmp_lt_f32_e32 vcc_lo, 0, v48
  0988: v_cmp_lt_f32_e64 s1, v48, v56
  0990: v_max_f32_e32 v48, v43, v49
  0994: s_and_b32 vcc_lo, vcc_lo, s1
  0998: v_cmp_lt_f32_e64 s1, v54, v56
  09a0: v_cndmask_b32_e32 v42, v42, v47, vcc_lo
  09a4: v_cndmask_b32_e32 v43, v43, v48, vcc_lo
  09a8: v_cmp_lt_f32_e32 vcc_lo, 0, v54
  09ac: v_min_f32_e32 v47, v42, v41
  09b0: v_max_f32_e32 v41, v43, v41
  09b4: s_and_b32 vcc_lo, vcc_lo, s1
  09b8: v_cndmask_b32_e32 v42, v42, v47, vcc_lo
  09bc: v_cndmask_b32_e32 v43, v43, v41, vcc_lo
L_09c0:
  09c0: s_mov_b32 exec_lo, s3
  09c4: v_fma_mix_f32 v41, s2, 1.0, -v52 op_sel_hi:[1,0,0]
  09cc: v_mul_legacy_f32_e32 v55, v53, v53
  09d0: v_mul_legacy_f32_e32 v40, v40, v40
  09d4: s_mov_b32 s9, exec_lo
  09d8: v_mul_legacy_f32_e32 v48, s80, v41
  09dc: v_mul_legacy_f32_e32 v52, s79, v41
  09e0: v_mul_legacy_f32_e32 v54, s92, v41
  09e4: v_fmac_f32_e32 v55, v51, v51
  09e8: v_mul_legacy_f32_e32 v47, v48, v48
  09ec: v_mul_legacy_f32_e32 v41, v48, v53
  09f0: v_mul_legacy_f32_e32 v49, v48, v32
  09f4: v_mul_legacy_f32_e32 v48, v53, v32
  09f8: v_fmac_f32_e32 v55, v50, v50
  09fc: v_fmac_f32_e32 v47, v52, v52
  0a00: v_fmac_f32_e32 v41, v52, v51
  0a04: v_fmac_f32_e32 v49, v52, v31
  0a08: v_fmac_f32_e32 v48, v51, v31
  0a0c: v_mov_b32_e32 v52, 0x7f7fffff
  0a14: v_fmac_f32_e32 v47, v54, v54
  0a18: v_fmac_f32_e32 v41, v54, v50
  0a1c: v_fmac_f32_e32 v49, v54, v33
  0a20: v_fmac_f32_e32 v48, v50, v33
  0a24: v_mul_legacy_f32_e32 v40, v40, v47
  0a28: v_mul_legacy_f32_e32 v50, v41, v49
  0a2c: v_fma_f32 v51, -v41, v41, -v40
  0a34: v_fma_f32 v40, v49, -v49, v47
  0a3c: v_fma_f32 v48, v48, v47, -v50
  0a44: v_fmac_f32_e32 v51, v55, v47
  0a48: v_mul_legacy_f32_e32 v50, v51, v40
  0a4c: v_mov_b32_e32 v51, 0xff7fffff
  0a54: v_fma_f32 v50, v48, v48, -v50
  0a5c: v_cmpx_lt_f32_e32 0, v50
  0a60: s_cbranch_execz 61                                   ; -> L_0b58
  0a64: s_nop 0
  0a68: v_sqrt_f32_e32 v50, v50
  0a6c: v_rcp_f32_e32 v51, v40
  0a70: v_sub_f32_e64 v52, -v48, v50
  0a78: v_sub_f32_e32 v53, v50, v48
  0a7c: v_rcp_f32_e32 v54, v49
  0a80: v_mul_legacy_f32_e32 v52, v52, v51
  0a84: v_mul_legacy_f32_e32 v51, v53, v51
  0a88: v_fma_f32 v53, v52, v49, v41
  0a90: v_fma_f32 v49, v51, v49, v41
  0a98: v_min_f32_e32 v55, 0x7f7fffff, v52
  0aa0: v_max_f32_e32 v52, 0xff7fffff, v52
  0aa8: v_cmp_le_f32_e32 vcc_lo, 0, v53
  0aac: v_cmp_lt_f32_e64 s2, 0, v53
  0ab4: v_cmp_lt_f32_e64 s3, v53, v47
  0abc: v_cmp_lt_f32_e64 s1, v49, v47
  0ac4: v_cndmask_b32_e32 v53, 0, v47, vcc_lo
  0ac8: v_cmp_lt_f32_e32 vcc_lo, 0, v49
  0acc: s_and_b32 s2, s2, s3
  0ad0: v_cndmask_b32_e64 v55, 0x7f7fffff, v55, s2
  0adc: v_cndmask_b32_e64 v52, 0xff7fffff, v52, s2
  0ae8: v_cmp_le_f32_e64 s2, 0, v49
  0af0: v_sub_f32_e32 v53, v53, v41
  0af4: s_and_b32 vcc_lo, vcc_lo, s1
  0af8: v_cndmask_b32_e64 v47, 0, v47, s2
  0b00: v_mul_legacy_f32_e32 v49, v53, v54
  0b04: v_min_f32_e32 v53, v55, v51
  0b08: v_max_f32_e32 v51, v52, v51
  0b0c: v_sub_f32_e32 v41, v47, v41
  0b10: v_fma_f32 v47, v49, v40, v48
  0b18: v_cndmask_b32_e32 v53, v55, v53, vcc_lo
  0b1c: v_cndmask_b32_e32 v51, v52, v51, vcc_lo
  0b20: v_mul_legacy_f32_e32 v41, v41, v54
  0b24: v_cmp_lt_f32_e64 vcc_lo, |v47|, v50
  0b2c: v_min_f32_e32 v47, v53, v49
  0b30: v_max_f32_e32 v49, v51, v49
  0b34: v_fmac_f32_e32 v48, v41, v40
  0b38: v_cndmask_b32_e32 v40, v53, v47, vcc_lo
  0b3c: v_cndmask_b32_e32 v47, v51, v49, vcc_lo
  0b40: v_cmp_lt_f32_e64 vcc_lo, |v48|, v50
  0b48: v_min_f32_e32 v48, v40, v41
  0b4c: v_max_f32_e32 v41, v47, v41
  0b50: v_cndmask_b32_e32 v52, v40, v48, vcc_lo
  0b54: v_cndmask_b32_e32 v51, v47, v41, vcc_lo
L_0b58:
  0b58: s_mov_b32 exec_lo, s9
  0b5c: s_nop 0
L_0b60:
  0b60: v_max_f32_e32 v40, v38, v42
  0b64: v_min_f32_e32 v41, v39, v43
  0b68: s_mov_b32 s1, exec_lo
  0b6c: v_sub_f32_e32 v40, v40, v41
  0b70: v_cmpx_gt_f32_e64 0x3a83126f, |v40|                  ; 0x3a83126f=0.001f
  0b7c: s_nop 0
  0b80: v_min_f32_e32 v38, v38, v42
  0b84: v_max_f32_e32 v39, v39, v43
  0b88: v_mov_b32_e32 v41, 0x7f7fffff
  0b90: v_mov_b32_e32 v40, 0xff7fffff
  0b98: s_andn2_b32 exec_lo, s1, exec_lo
  0b9c: s_nop 0
  0ba0: v_min_f32_e32 v41, 0x7f7fffff, v42
  0ba8: v_max_f32_e32 v40, 0xff7fffff, v43
  0bb0: s_mov_b32 exec_lo, s1
  0bb4: v_max_f32_e32 v42, v38, v52
  0bb8: v_min_f32_e32 v43, v39, v51
  0bbc: s_mov_b32 s1, exec_lo
  0bc0: v_sub_f32_e32 v42, v42, v43
  0bc4: v_cmpx_gt_f32_e64 0x3a83126f, |v42|                  ; 0x3a83126f=0.001f
  0bd0: v_min_f32_e32 v38, v38, v52
  0bd4: v_max_f32_e32 v39, v39, v51
  0bd8: s_andn2_b32 exec_lo, s1, exec_lo
  0bdc: s_nop 0
  0be0: v_min_f32_e32 v41, v41, v52
  0be4: v_max_f32_e32 v40, v40, v51
  0be8: s_mov_b32 exec_lo, s1
  0bec: v_max_f32_e32 v60, v38, v36
  0bf0: v_min_f32_e32 v61, v39, v37
  0bf4: v_max_f32_e32 v47, v41, v36
  0bf8: v_min_f32_e32 v48, v40, v37
  0bfc: s_nop 0
L_0c00:
  0c00: s_mov_b32 exec_lo, s8
  0c04: s_branch 0x22e                                       ; -> L_14c0
L_0c08:
  0c08: s_cmp_lg_u32 s73, 0
  0c0c: s_cbranch_scc0 0xac                                  ; -> L_0ec0
  0c10: s_cmp_lg_u32 s73, 2
  0c14: s_cbranch_scc1 0xc2                                  ; -> L_0f20
  0c18: v_mul_legacy_f32_e64 v49, s81, 0.5
  0c20: v_fma_mix_f32 v37, s80, s72, 0 op_sel_hi:[0,1,0]
  0c28: v_fma_mix_f32 v38, s79, s72, 0 op_sel_hi:[0,1,0]
  0c30: v_fma_mix_f32 v39, s92, s72, 0 op_sel_hi:[0,1,0]
  0c38: v_fma_mix_f32 v36, s72, s72, 0 op_sel_hi:[1,1,0]
  0c40: v_fma_f32 v43, s80, v49, -s29
  0c48: v_mul_legacy_f32_e32 v47, v37, v32
  0c4c: v_fma_f32 v42, s79, v49, -s28
  0c54: v_fma_f32 v40, s92, v49, -s30
  0c5c: v_mov_b32_e32 v60, 0x7f7fffff
  0c64: v_mul_legacy_f32_e64 v41, v37, -v43
  0c6c: v_fmac_f32_e32 v47, v38, v31
  0c70: v_mul_legacy_f32_e64 v48, -v42, -v42
  0c78: v_fma_mix_f32 v37, s2, s2, 0 op_sel_hi:[1,1,0]
  0c80: s_waitcnt vmcnt(0)
  0c84: v_mul_legacy_f32_e64 v50, -v43, v32
  0c8c: v_fma_f32 v38, v38, v42, -v41
  0c94: v_fmac_f32_e32 v47, v39, v33
  0c98: v_fmac_f32_e64 v48, -v43, -v43
  0ca0: v_mul_legacy_f32_e32 v41, v37, v36
  0ca4: v_fma_f32 v50, v42, v31, -v50
  0cac: v_fmac_f32_e64 v38, -v39, -v40
  0cb4: v_mul_legacy_f32_e32 v39, v47, v47
  0cb8: v_fmac_f32_e64 v48, -v40, -v40
  0cc0: v_mov_b32_e32 v61, 0xff7fffff
  0cc8: v_fmac_f32_e32 v50, v40, v33
  0ccc: v_fma_f32 v51, -v38, v38, -v41
  0cd4: v_mul_legacy_f32_e32 v41, v38, v47
  0cd8: v_fma_f32 v39, s81, s81, -v39
  0ce0: s_mov_b32 s9, exec_lo
  0ce4: v_fmac_f32_e32 v51, v48, v36
  0ce8: v_fma_f32 v41, v50, v36, -v41
  0cf0: v_mul_legacy_f32_e32 v48, s79, v49
  0cf4: v_mul_legacy_f32_e32 v50, s80, v49
  0cf8: v_mul_legacy_f32_e32 v49, s92, v49
  0cfc: v_mul_legacy_f32_e32 v51, v51, v39
  0d00: v_fma_f32 v51, v41, v41, -v51
  0d08: v_cmpx_le_f32_e32 0, v51
  0d0c: s_cbranch_execz 0x6a                                 ; -> L_0eb8
  0d10: v_sqrt_f32_e32 v51, v51
  0d14: v_sub_f32_e64 v48, -s28, v48
  0d1c: v_sub_f32_e64 v49, -s30, v49
  0d24: v_mov_b32_e32 v60, 0x7f7fffff
  0d2c: v_mov_b32_e32 v61, 0xff7fffff
  0d34: v_rcp_f32_e32 v39, v39
  0d38: v_sub_f32_e64 v52, -v41, v51
  0d40: v_sub_f32_e32 v51, v51, v41
  0d44: v_mul_legacy_f32_e32 v41, v52, v39
  0d48: v_mul_legacy_f32_e32 v39, v51, v39
  0d4c: v_fma_f32 v51, v41, v47, v38
  0d54: v_fmac_f32_e32 v38, v39, v47
  0d58: v_sub_f32_e64 v47, -s29, v50
  0d60: v_cmp_ge_f32_e64 s2, 0, v51
  0d68: v_cmp_ge_f32_e64 s1, 0, v38
  0d70: v_cmp_lt_f32_e32 vcc_lo, 0, v51
  0d74: v_cmp_lt_f32_e64 s8, v38, v36
  0d7c: v_cmp_lt_f32_e64 s3, 0, v38
  0d84: v_cndmask_b32_e64 v50, v47, v43, s2
  0d8c: v_cndmask_b32_e64 v43, v47, v43, s1
  0d94: v_cndmask_b32_e64 v47, v48, v42, s2
  0d9c: v_cndmask_b32_e64 v48, v48, v42, s1
  0da4: v_cndmask_b32_e64 v53, v49, v40, s2
  0dac: v_mul_legacy_f32_e32 v52, v50, v50
  0db0: v_mul_legacy_f32_e32 v54, v43, v43
  0db4: v_mul_legacy_f32_e32 v42, v32, v50
  0db8: v_cndmask_b32_e64 v49, v49, v40, s1
  0dc0: v_mul_legacy_f32_e32 v40, v32, v43
  0dc4: v_fmac_f32_e32 v52, v47, v47
  0dc8: v_fmac_f32_e32 v54, v48, v48
  0dcc: v_fmac_f32_e32 v42, v31, v47
  0dd0: v_cmp_lt_f32_e64 s1, v51, v36
  0dd8: v_fmac_f32_e32 v40, v31, v48
  0ddc: v_fmac_f32_e32 v52, v53, v53
  0de0: v_fmac_f32_e32 v54, v49, v49
  0de4: v_fmac_f32_e32 v42, v33, v53
  0de8: s_and_b32 s2, vcc_lo, s1
  0dec: v_fmac_f32_e32 v40, v33, v49
  0df0: v_sub_f32_e32 v43, v52, v37
  0df4: v_sub_f32_e32 v37, v54, v37
  0df8: s_and_b32 s3, s3, s8
  0dfc: s_or_b32 s8, s2, s3
  0e00: v_fma_f32 v36, v42, v42, -v43
  0e08: v_fma_f32 v37, v40, v40, -v37
  0e10: v_cmp_lt_f32_e32 vcc_lo, 0, v36
  0e14: v_cmp_lt_f32_e64 s1, 0, v37
  0e1c: s_or_b32 s8, s8, vcc_lo
  0e20: s_or_b32 s8, s8, s1
  0e24: s_and_saveexec_b32 s8, s8
  0e28: s_cbranch_execz 35                                   ; -> L_0eb8
  0e2c: s_nop 0
  0e30: v_sqrt_f32_e32 v36, v36
  0e34: v_cndmask_b32_e64 v38, 0xff7fffff, v41, s2
  0e40: v_cndmask_b32_e64 v47, 0xff7fffff, v39, s3
  0e4c: v_cndmask_b32_e64 v41, 0x7f7fffff, v41, s2
  0e58: v_cndmask_b32_e64 v39, 0x7f7fffff, v39, s3
  0e64: v_sqrt_f32_e32 v37, v37
  0e68: v_sub_f32_e64 v36, -v42, v36
  0e70: v_sub_f32_e32 v37, v37, v40
  0e74: v_cndmask_b32_e32 v40, 0xff7fffff, v36, vcc_lo
  0e7c: v_cndmask_b32_e32 v36, 0x7f7fffff, v36, vcc_lo
  0e84: v_cndmask_b32_e64 v43, 0xff7fffff, v37, s1
  0e90: v_max3_f32 v38, v38, v47, v40
  0e98: v_cndmask_b32_e64 v37, 0x7f7fffff, v37, s1
  0ea4: v_min3_f32 v36, v41, v39, v36
  0eac: v_max_f32_e32 v61, v38, v43
  0eb0: v_min_f32_e32 v60, v36, v37
  0eb4: s_nop 0
L_0eb8:
  0eb8: s_mov_b32 exec_lo, s9
  0ebc: s_branch 0x17c                                       ; -> L_14b0
L_0ec0:
  0ec0: v_mul_legacy_f32_e32 v36, s29, v32
  0ec4: v_mul_legacy_f32_e64 v38, s29, s29
  0ecc: v_fmac_f32_e32 v36, s28, v31
  0ed0: v_fmac_f32_e64 v38, s28, s28
  0ed8: v_fmac_f32_e32 v36, s30, v33
  0edc: v_fmac_f32_e64 v38, s30, s30
  0ee4: v_fma_f32 v38, v36, v36, -v38
  0eec: v_fmac_f32_e32 v38, v37, v37
  0ef0: v_sqrt_f32_e32 v37, v38
  0ef4: v_cmp_gt_f32_e32 vcc_lo, 0, v38
  0ef8: v_sub_f32_e32 v38, v36, v37
  0efc: v_add_f32_e32 v36, v37, v36
  0f00: v_cndmask_b32_e64 v60, v38, 0x7f7fffff, vcc_lo
  0f0c: v_cndmask_b32_e64 v61, v36, 0xff7fffff, vcc_lo
  0f18: s_branch 0x165                                       ; -> L_14b0
  0f1c: s_nop 0
L_0f20:
  0f20: v_mov_b32_e32 v60, 0x7f7fffff
  0f28: v_mov_b32_e32 v61, 0xff7fffff
  0f30: s_cmp_lg_u32 s73, 3
  0f34: s_cbranch_scc1 0x15e                                 ; -> L_14b0
  0f38: v_mul_legacy_f32_e32 v38, s29, v32
  0f3c: v_mul_legacy_f32_e64 v39, s29, s29
  0f44: v_mov_b32_e32 v60, 0x7f7fffff
  0f4c: v_mov_b32_e32 v61, 0xff7fffff
  0f54: s_mov_b32 s10, exec_lo
  0f58: v_fmac_f32_e32 v38, s28, v31
  0f5c: v_fmac_f32_e64 v39, s28, s28
  0f64: v_fmac_f32_e32 v38, s30, v33
  0f68: v_fmac_f32_e64 v39, s30, s30
  0f70: v_fma_f32 v39, v38, v38, -v39
  0f78: v_fmac_f32_e32 v39, v37, v37
  0f7c: v_cmpx_le_f32_e32 0, v39
  0f80: s_cbranch_execz 0x149                                ; -> L_14a8
  0f84: s_nop 0
  0f88: v_sqrt_f32_e32 v37, v39
  0f8c: v_mov_b32_e32 v60, 0x7f7fffff
  0f94: v_mov_b32_e32 v61, 0xff7fffff
  0f9c: v_sub_f32_e32 v39, v38, v37
  0fa0: v_add_f32_e32 v38, v37, v38
  0fa4: v_fma_f32 v37, v39, v32, -s29
  0fac: v_fma_f32 v40, v38, v32, -s29
  0fb4: v_fma_f32 v42, v39, v31, -s28
  0fbc: v_fma_f32 v43, v38, v31, -s28
  0fc4: v_fma_f32 v47, v38, v33, -s30
  0fcc: v_mul_legacy_f32_e32 v41, s80, v37
  0fd0: v_mul_legacy_f32_e32 v40, s80, v40
  0fd4: v_fma_f32 v37, v39, v33, -s30
  0fdc: v_fmac_f32_e32 v41, s79, v42
  0fe0: v_fmac_f32_e32 v40, s79, v43
  0fe4: v_fmac_f32_e32 v41, s92, v37
  0fe8: v_fmac_f32_e32 v40, s92, v47
  0fec: v_cmp_lt_f32_e32 vcc_lo, 0, v41
  0ff0: v_cmp_lt_f32_e64 s1, 0, v40
  0ff8: s_or_b32 s1, vcc_lo, s1
  0ffc: s_and_saveexec_b32 s11, s1
  1000: s_cbranch_execz 0x129                                ; -> L_14a8
  1004: s_nop 0
  1008: s_load_dwordx4 s[12:15], s[4:5], 0x140
  1010: v_mul_legacy_f32_e32 v37, s80, v32
  1014: s_add_i32 s1, s64, 68
  101c: v_mul_legacy_f32_e64 v42, s80, s29
  1024: v_fmac_f32_e32 v37, s79, v31
  1028: v_fmac_f32_e64 v42, s79, s28
  1030: v_fmac_f32_e32 v37, s92, v33
  1034: v_fmac_f32_e64 v42, s92, s30
  103c: v_rcp_f32_e32 v37, v37
  1040: s_waitcnt lgkmcnt(0)
  1044: s_buffer_load_dword s1, s[12:15], s1
  104c: v_mul_legacy_f32_e32 v43, v42, v37
  1050: v_max_f32_e32 v47, v39, v43
  1054: v_min_f32_e32 v43, v38, v43
  1058: s_waitcnt lgkmcnt(0)
  105c: s_lshr_b32 s2, s1, 16
  1060: v_cvt_f32_f16_e32 v42, s1
  1064: v_cvt_f32_f16_e32 v37, s2
  1068: v_cmp_gt_f32_e64 s2, 0, v41
  1070: v_cmp_le_f32_e32 vcc_lo, 0x40490fdb, v42             ; 0x40490fdb=3.141593f
  1078: v_cmp_le_f32_e64 s1, 0x40490fdb, v37                 ; 0x40490fdb=3.141593f
  1084: v_cndmask_b32_e64 v60, v39, v47, s2
  108c: s_and_b32 s1, s1, vcc_lo
  1090: v_cmp_gt_f32_e32 vcc_lo, 0, v40
  1094: v_cndmask_b32_e32 v61, v38, v43, vcc_lo
  1098: s_and_b32 vcc_lo, exec_lo, s1
  109c: s_cbranch_vccnz 0x102                                ; -> L_14a8
  10a0: v_fma_mix_f32 v38, s8, s8, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  10a8: v_mul_legacy_f32_e32 v39, 0.15915494, v42
  10ac: v_mul_legacy_f32_e64 v40, -v42, 0.15915494
  10b4: v_mul_legacy_f32_e32 v41, 0.15915494, v37
  10b8: v_fma_mix_f32 v38, s8, s8, v38 op_sel_hi:[1,1,0]
  10c0: v_trunc_f32_e32 v39, v39
  10c4: v_trunc_f32_e32 v40, v40
  10c8: v_trunc_f32_e32 v43, v41
  10cc: v_fma_mix_f32 v38, s9, s9, v38 op_sel_hi:[1,1,0]
  10d4: v_fma_f32 v39, v42, 0.15915494, -v39
  10dc: v_fma_f32 v40, 0xbe22f983, v42, -v40                 ; 0xbe22f983=-0.1591549f
  10e8: v_fma_f32 v41, v37, 0.15915494, -v43
  10f0: v_mul_legacy_f32_e64 v43, -v37, 0.15915494
  10f8: v_rsq_f32_e32 v38, v38
  10fc: v_trunc_f32_e32 v43, v43
  1100: v_cos_f32_e32 v42, v39
  1104: v_fma_f32 v37, 0xbe22f983, v37, -v43                 ; 0xbe22f983=-0.1591549f
  1110: s_waitcnt vmcnt(0)
  1114: v_fma_mix_f32 v50, v38, s9, 0 op_sel_hi:[0,1,0]
  111c: v_fma_mix_f32 v49, v38, s8, 0 op_sel_hi:[0,1,0]
  1124: v_fma_mix_f32 v38, v38, s8, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  112c: v_sin_f32_e32 v47, v40
  1130: v_mul_legacy_f32_e32 v54, s79, v50
  1134: v_mul_legacy_f32_e32 v55, s80, v49
  1138: v_mul_legacy_f32_e32 v56, s92, v38
  113c: v_cos_f32_e32 v40, v40
  1140: v_mul_legacy_f32_e32 v51, s79, v42
  1144: v_fma_f32 v54, v49, s92, -v54
  114c: v_fma_f32 v55, v38, s79, -v55
  1154: v_fma_f32 v56, v50, s80, -v56
  115c: v_sin_f32_e32 v39, v39
  1160: v_mul_legacy_f32_e32 v52, s80, v42
  1164: v_mul_legacy_f32_e32 v62, s80, v54
  1168: v_mul_legacy_f32_e32 v63, s92, v54
  116c: v_mul_legacy_f32_e32 v64, s79, v55
  1170: v_mul_legacy_f32_e32 v65, s80, v56
  1174: v_mul_legacy_f32_e32 v53, s92, v42
  1178: v_fma_f32 v62, v56, -s79, -v62
  1180: v_fma_f32 v63, v55, s80, -v63
  1188: v_fma_f32 v64, v56, s92, -v64
  1190: v_mul_legacy_f32_e32 v57, s79, v40
  1194: v_fma_f32 v65, v54, s79, -v65
  119c: v_fmac_f32_e64 v62, -v55, s92
  11a4: v_mul_legacy_f32_e32 v58, s80, v40
  11a8: v_sin_f32_e32 v48, v41
  11ac: v_sub_f32_e32 v42, 1.0, v42
  11b0: v_mul_legacy_f32_e32 v66, s80, v38
  11b4: v_fma_f32 v51, v39, v63, -v51
  11bc: v_fma_f32 v52, v39, v64, -v52
  11c4: v_fma_f32 v39, v39, v65, -v53
  11cc: v_fma_f32 v53, v47, v63, -v57
  11d4: v_mul_legacy_f32_e32 v57, v62, v56
  11d8: v_mul_legacy_f32_e32 v63, v62, v54
  11dc: v_mul_legacy_f32_e32 v62, v62, v55
  11e0: v_cos_f32_e32 v41, v41
  11e4: v_mul_legacy_f32_e32 v59, s92, v40
  11e8: v_fma_f32 v58, v47, v64, -v58
  11f0: v_sub_f32_e32 v40, 1.0, v40
  11f4: v_fmac_f32_e32 v51, v57, v42
  11f8: v_fmac_f32_e32 v52, v63, v42
  11fc: v_fmac_f32_e32 v39, v62, v42
  1200: v_fma_f32 v42, v49, -s79, -v66
  1208: v_fma_f32 v47, v47, v65, -v59
  1210: v_fmac_f32_e32 v53, v57, v40
  1214: v_mul_legacy_f32_e32 v57, s79, v41
  1218: v_mul_legacy_f32_e32 v59, s80, v41
  121c: v_fmac_f32_e32 v58, v63, v40
  1220: v_mul_legacy_f32_e32 v63, s92, v41
  1224: v_fmac_f32_e64 v42, -v50, s92
  122c: v_fmac_f32_e32 v47, v62, v40
  1230: v_mul_legacy_f32_e32 v40, v32, v52
  1234: v_fma_f32 v57, v48, v56, -v57
  123c: v_fma_f32 v43, v48, v55, -v63
  1244: v_fma_f32 v59, v48, v54, -v59
  124c: v_mul_legacy_f32_e32 v48, v42, v49
  1250: v_sub_f32_e32 v41, 1.0, v41
  1254: v_mul_legacy_f32_e32 v63, v42, v38
  1258: v_mul_legacy_f32_e32 v42, v42, v50
  125c: v_fmac_f32_e32 v40, v31, v51
  1260: v_cos_f32_e32 v64, v37
  1264: v_fmac_f32_e32 v57, v48, v41
  1268: v_fmac_f32_e32 v59, v63, v41
  126c: v_fmac_f32_e32 v43, v42, v41
  1270: v_fma_f32 v41, v38, v36, v45
  1278: v_fmac_f32_e32 v40, v33, v39
  127c: v_fma_f32 v65, v49, v36, v44
  1284: v_sin_f32_e32 v37, v37
  1288: v_fma_f32 v67, v50, v36, v46
  1290: v_mul_legacy_f32_e32 v41, v41, v52
  1294: v_mul_legacy_f32_e32 v52, s80, v64
  1298: v_fma_f32 v38, v36, -v38, v45
  12a0: v_mul_legacy_f32_e32 v62, s79, v64
  12a4: v_fma_f32 v49, v36, -v49, v44
  12ac: v_fma_f32 v41, -v65, v51, -v41
  12b4: v_mul_legacy_f32_e32 v51, v32, v58
  12b8: v_rcp_f32_e32 v65, v40
  12bc: v_mul_legacy_f32_e32 v38, v38, v58
  12c0: v_mul_legacy_f32_e32 v66, s92, v64
  12c4: v_fma_f32 v39, v67, v39, -v41
  12cc: v_fmac_f32_e32 v51, v31, v53
  12d0: v_fma_f32 v52, v37, v54, -v52
  12d8: v_sub_f32_e32 v41, 1.0, v64
  12dc: v_cmp_le_f32_e64 s1, 0, v40
  12e4: v_fma_f32 v62, v37, v56, -v62
  12ec: v_fmac_f32_e32 v51, v33, v47
  12f0: v_mul_legacy_f32_e32 v39, v39, v65
  12f4: v_fma_f32 v37, v37, v55, -v66
  12fc: v_fma_f32 v36, v36, -v50, v46
  1304: v_fma_f32 v38, -v49, v53, -v38
  130c: v_cmp_lg_f32_e32 vcc_lo, 0, v40
  1310: v_rcp_f32_e32 v49, v51
  1314: v_cndmask_b32_e64 v40, v39, 0x461c4000, s1           ; 0x461c4000=10000f
  1320: v_fmac_f32_e32 v52, v63, v41
  1324: v_fma_f32 v36, v36, v47, -v38
  132c: v_cndmask_b32_e64 v38, 0xc61c4000, v39, s1           ; 0xc61c4000=-10000f
  1338: v_fmac_f32_e32 v62, v48, v41
  133c: v_fmac_f32_e32 v37, v42, v41
  1340: v_mul_legacy_f32_e32 v42, v32, v52
  1344: v_cndmask_b32_e32 v39, 0xff7fffff, v40, vcc_lo
  134c: v_mul_legacy_f32_e32 v40, v32, v59
  1350: v_fma_f32 v47, s81, -v54, v45
  1358: v_mul_legacy_f32_e32 v36, v36, v49
  135c: v_fma_f32 v49, v54, s81, v45
  1364: v_fmac_f32_e32 v42, v31, v62
  1368: v_fmac_f32_e32 v40, v31, v57
  136c: v_fma_f32 v41, s81, -v56, v44
  1374: v_mul_legacy_f32_e32 v47, v47, v59
  1378: v_mul_legacy_f32_e32 v49, v49, v52
  137c: v_fma_f32 v50, v56, s81, v44
  1384: v_fmac_f32_e32 v40, v33, v43
  1388: v_fmac_f32_e32 v42, v33, v37
  138c: v_fma_f32 v41, -v41, v57, -v47
  1394: v_fma_f32 v48, s81, -v55, v46
  139c: v_fma_f32 v49, -v50, v62, -v49
  13a4: v_fma_f32 v52, v55, s81, v46
  13ac: v_rcp_f32_e32 v47, v40
  13b0: v_cmp_le_f32_e64 s1, 0, v51
  13b8: v_fma_f32 v41, v48, v43, -v41
  13c0: v_cndmask_b32_e32 v38, 0x7f7fffff, v38, vcc_lo
  13c8: v_fma_f32 v37, v52, v37, -v49
  13d0: v_rcp_f32_e32 v50, v42
  13d4: v_cndmask_b32_e64 v43, v36, 0x461c4000, s1           ; 0x461c4000=10000f
  13e0: v_cmp_lg_f32_e32 vcc_lo, 0, v51
  13e4: v_cndmask_b32_e64 v36, 0xc61c4000, v36, s1           ; 0xc61c4000=-10000f
  13f0: v_cmp_le_f32_e64 s2, 0, v40
  13f8: v_mul_legacy_f32_e32 v41, v41, v47
  13fc: v_cmp_le_f32_e64 s3, 0, v42
  1404: v_cmp_lg_f32_e64 s1, 0, v40
  140c: v_cndmask_b32_e32 v43, 0xff7fffff, v43, vcc_lo
  1414: v_cndmask_b32_e32 v36, 0x7f7fffff, v36, vcc_lo
  141c: v_mul_legacy_f32_e32 v37, v37, v50
  1420: v_cndmask_b32_e64 v40, 0xc61c4000, v41, s2           ; 0xc61c4000=-10000f
  142c: v_cndmask_b32_e64 v41, v41, 0x461c4000, s2           ; 0x461c4000=10000f
  1438: v_cmp_lg_f32_e64 s2, 0, v42
  1440: v_cndmask_b32_e64 v42, v37, 0x461c4000, s3           ; 0x461c4000=10000f
  144c: v_cndmask_b32_e64 v37, 0xc61c4000, v37, s3           ; 0xc61c4000=-10000f
  1458: v_cndmask_b32_e64 v41, 0xff7fffff, v41, s1
  1464: v_cndmask_b32_e64 v40, 0x7f7fffff, v40, s1
  1470: v_cndmask_b32_e64 v47, 0xff7fffff, v42, s2
  147c: v_max3_f32 v42, v60, v38, v36
  1484: v_min3_f32 v38, v61, v39, v43
  148c: v_cndmask_b32_e64 v37, 0x7f7fffff, v37, s2
  1498: v_min3_f32 v61, v38, v41, v47
  14a0: v_max3_f32 v60, v42, v40, v37
L_14a8:
  14a8: s_mov_b32 exec_lo, s10
  14ac: s_nop 0
L_14b0:
  14b0: v_mov_b32_e32 v47, 0x7f7fffff
  14b8: v_mov_b32_e32 v48, 0xff7fffff
L_14c0:
  14c0: s_and_b32 s2, s18, 0x9000000
  14c8: s_mov_b32 s1, 0x1000000
  14d0: s_lshl_b32 s61, 1, s36
  14d4: s_cmp_lg_u32 s2, s1
  14d8: s_cbranch_scc1 61                                    ; -> L_15d0
  14dc: s_nop 0
  14e0: s_load_dwordx4 s[8:11], s[4:5], 0x140
  14e8: s_add_i32 s2, s64, 60
  14ec: s_waitcnt lgkmcnt(0)
  14f0: s_buffer_load_dword s2, s[8:11], s2
  14f8: s_waitcnt lgkmcnt(0)
  14fc: s_cmp_lt_u32 s2, s1
  1500: s_cbranch_scc1 51                                    ; -> L_15d0
  1504: s_nop 0
  1508: s_mov_b32 s3, 0
  150c: s_nop 0
L_1510:
  1510: s_load_dwordx4 s[8:11], s[4:5], 0x140
  1518: s_lshl_b32 s1, s3, 5
  151c: s_add_i32 s3, s3, 1
  1520: s_add_i32 s14, s1, 0x90
  1528: s_add_i32 s1, s64, s14
  152c: s_waitcnt lgkmcnt(0)
  1530: s_buffer_load_dwordx4 s[8:11], s[8:11], s1
  1538: s_waitcnt lgkmcnt(0)
  153c: v_mul_legacy_f32_e32 v36, s9, v32
  1540: v_fma_f32 v37, s11, -s9, v45
  1548: v_fma_f32 v38, s11, -s8, v44
  1550: v_fma_f32 v39, s11, -s10, v46
  1558: v_fmac_f32_e32 v36, s8, v31
  155c: v_mul_legacy_f32_e32 v37, s9, v37
  1560: v_fmac_f32_e32 v36, s10, v33
  1564: v_fma_f32 v37, -v38, s8, -v37
  156c: v_rcp_f32_e32 v38, v36
  1570: v_fma_f32 v37, v39, s10, -v37
  1578: s_mov_b32 null, 0
  157c: v_cmp_le_f32_e64 s1, 0, v36
  1584: v_cmp_lg_f32_e32 vcc_lo, 0, v36
  1588: v_mul_legacy_f32_e32 v37, v37, v38
  158c: v_cndmask_b32_e64 v36, 0xc61c4000, v37, s1           ; 0xc61c4000=-10000f
  1598: v_cndmask_b32_e64 v37, v37, 0x461c4000, s1           ; 0x461c4000=10000f
  15a4: s_lshr_b32 s1, s2, 24
  15a8: s_cmp_ge_u32 s3, s1
  15ac: v_cndmask_b32_e32 v38, 0x7f7fffff, v36, vcc_lo
  15b4: v_cndmask_b32_e32 v39, 0xff7fffff, v37, vcc_lo
  15bc: v_max_f32_e32 v60, v60, v38
  15c0: v_min_f32_e32 v61, v61, v39
  15c4: v_max_f32_e32 v47, v47, v38
  15c8: v_min_f32_e32 v48, v48, v39
  15cc: s_cbranch_scc0 -48                                   ; -> L_1510
L_15d0:
  15d0: v_mov_b32_e32 v40, 0
  15d4: v_max_f32_e32 v59, 0, v60
  15d8: s_xor_b32 s69, s61, s62
  15dc: s_mov_b32 s74, exec_lo
  15e0: v_mov_b32_e32 v36, v40
  15e4: v_mov_b32_e32 v41, v40
  15e8: v_mov_b32_e32 v43, v40
  15ec: v_mov_b32_e32 v42, v40
  15f0: v_mov_b32_e32 v38, v40
  15f4: v_mov_b32_e32 v39, v40
  15f8: v_mov_b32_e32 v37, v40
  15fc: v_cmpx_gt_f32_e32 v61, v59
  1600: s_cbranch_execz 0xdc3                                ; -> L_4d10
  1604: s_nop 0
  1608: s_load_dwordx4 s[8:11], s[4:5], 0x100
  1610: s_load_dwordx4 s[12:15], s[96:97], 0x1e0
  1618: s_load_dwordx4 s[20:23], s[4:5], 0xca0
  1620: v_sub_f32_e32 v62, v61, v59
  1624: v_mul_legacy_f32_e32 v38, v61, v31
  1628: v_mul_legacy_f32_e32 v37, v60, v33
  162c: v_mul_legacy_f32_e32 v41, v60, v32
  1630: v_mul_legacy_f32_e32 v40, v60, v31
  1634: s_waitcnt lgkmcnt(0)
  1638: s_buffer_load_dword s1, s[20:23], 0x938
  1640: s_buffer_load_dwordx4 s[36:39], s[12:15], 0xa0
  1648: s_buffer_load_dword s12, s[8:11], 0x240
  1650: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x250
  1658: s_mov_b32 s23, 0
  165c: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1664: s_mov_b32 s21, 0xc00000
  166c: s_movk_i32 s20, 0x92
  1670: s_waitcnt lgkmcnt(0)
  1674: s_and_b32 s1, s1, 0xff
  167c: v_mul_legacy_f32_e32 v36, s37, v32
  1680: s_cmp_lg_u32 s1, 0
  1684: v_fma_f32 v42, -s36, v31, -v36
  168c: v_rcp_f32_e32 v36, s12
  1690: s_load_dwordx8 s[8:15], s[96:97], 96
  1698: v_fmac_f32_e64 v42, -s38, v33
  16a0: v_mul_legacy_f32_e32 v54, v42, v59
  16a4: v_mul_legacy_f32_e32 v43, v42, v61
  16a8: v_mul_legacy_f32_e32 v53, v42, v62
  16ac: v_mul_legacy_f32_e64 v36, v54, v36 clamp
  16b4: v_min_f32_e32 v49, v43, v7
  16b8: v_fma_f32 v36, v36, s3, 1.0
  16c0: v_log_f32_e32 v36, v36
  16c4: v_mul_legacy_f32_e32 v39, s2, v36
  16c8: v_mul_legacy_f32_e32 v36, v61, v33
  16cc: s_waitcnt lgkmcnt(0)
  16d0: image_sample_lz v[50:52], [v8,v6,v39], s[8:15], s[20:23] dmask:0x7 dim:SQ_RSRC_IMG_3D
  16dc: v_mul_legacy_f32_e32 v39, v61, v32
  16e0: s_cbranch_scc0 3                                     ; -> L_16f0
  16e4: s_nop 0
  16e8: v_cvt_f32_ubyte0_e32 v58, s1
  16ec: s_branch 0x392                                       ; -> L_2538
L_16f0:
  16f0: s_load_dwordx4 s[8:11], s[4:5], 0x140
  16f8: v_mul_legacy_f32_e64 v42, 0x3e4ccccd, v54 clamp      ; 0x3e4ccccd=0.2f
  1704: s_add_i32 s1, s64, 72
  170c: v_mul_legacy_f32_e64 v43, 0x3f372474, s33            ; 0x3f372474=0.7154f
  1718: v_mul_legacy_f32_e32 v55, 0x42c80000, v53            ; 0x42c80000=100f
  1720: s_mov_b32 s2, 0xc1a00000                             ; 0xc1a00000=-20f
  1728: v_sqrt_f32_e32 v42, v42
  172c: v_mul_legacy_f32_e32 v56, s35, v17
  1730: v_fmac_f32_e64 v43, 0x3e59999a, s32                  ; 0x3e59999a=0.2125f
  173c: v_ceil_f32_e32 v58, v55
  1740: v_mul_legacy_f32_e32 v55, v59, v31
  1744: v_mul_legacy_f32_e32 v57, v59, v32
  1748: s_andn2_b32 vcc_lo, exec_lo, s31
  174c: v_fmac_f32_e64 v43, 0x3d93a92a, s34                  ; 0x3d93a92a=0.0721f
  1758: v_fma_f32 v42, v42, s2, 0x42000000                   ; 0x42000000=32f
  1764: s_lshr_b32 s2, s16, 17
  1768: v_mul_legacy_f32_e32 v43, v56, v43
  176c: s_and_b32 s2, 0x7fe0, s2
  1774: s_waitcnt lgkmcnt(0)
  1778: s_buffer_load_dword s1, s[8:11], s1
  1780: v_min_f32_e32 v42, v58, v42
  1784: v_mul_legacy_f32_e32 v56, v59, v33
  1788: v_fma_mix_f32 v58, v43, s2, 0 op_sel_hi:[0,1,0]
  1790: v_max_f32_e32 v42, 4.0, v42
  1794: s_waitcnt lgkmcnt(0)
  1798: s_bfe_u32 s1, s1, 0x6000a
  17a0: v_cvt_f32_ubyte0_e32 v43, s1
  17a4: s_cbranch_vccnz 0x120                                ; -> L_1c28
  17a8: v_mov_b32_e32 v63, v59
  17ac: v_subrev_f32_e32 v65, s29, v57
  17b0: v_subrev_f32_e32 v64, s28, v55
  17b4: v_mov_b32_e32 v67, v59
  17b8: v_subrev_f32_e32 v66, s30, v56
  17bc: v_fmac_f32_e32 v63, 0x3de38e39, v62                  ; 0x3de38e39=0.1111111f
  17c4: v_mul_legacy_f32_e32 v65, v65, v65
  17c8: v_mov_b32_e32 v68, v59
  17cc: v_fmac_f32_e32 v67, 0x3e638e39, v62                  ; 0x3e638e39=0.2222222f
  17d4: v_mov_b32_e32 v69, v59
  17d8: v_fma_f32 v70, v63, v32, -s29
  17e0: v_fmac_f32_e32 v65, v64, v64
  17e4: v_fma_f32 v64, v63, v31, -s28
  17ec: v_fma_f32 v63, v63, v33, -s30
  17f4: v_fmac_f32_e32 v68, 0x3eaaaaab, v62                  ; 0x3eaaaaab=0.3333333f
  17fc: v_mul_legacy_f32_e32 v70, v70, v70
  1800: v_fmac_f32_e32 v65, v66, v66
  1804: v_fma_f32 v72, v67, v32, -s29
  180c: v_fma_f32 v71, v67, v31, -s28
  1814: v_fma_f32 v66, v68, v31, -s28
  181c: v_fmac_f32_e32 v70, v64, v64
  1820: v_fma_mix_f32 v73, v65, s71, 0 op_sel_hi:[0,1,0]
  1828: v_fma_f32 v64, v67, v33, -s30
  1830: v_fma_f32 v67, v68, v32, -s29
  1838: v_fma_f32 v68, v68, v33, -s30
  1840: v_fmac_f32_e32 v70, v63, v63
  1844: v_mul_legacy_f32_e32 v63, v72, v72
  1848: v_fma_f32 v73, -v73, v73, 1.0 clamp
  1850: v_add_f32_e32 v72, s77, v65
  1854: v_mul_legacy_f32_e32 v67, v67, v67
  1858: v_fma_mix_f32 v74, v70, s71, 0 op_sel_hi:[0,1,0]
  1860: v_fmac_f32_e32 v63, v71, v71
  1864: v_mul_legacy_f32_e64 v65, 0x461c4000, v65 clamp      ; 0x461c4000=10000f
  1870: v_rcp_f32_e32 v71, v72
  1874: v_mul_legacy_f32_e32 v73, v73, v73
  1878: v_add_f32_e32 v72, s77, v70
  187c: v_fma_f32 v74, -v74, v74, 1.0 clamp
  1884: v_fmac_f32_e32 v67, v66, v66
  1888: v_fmac_f32_e32 v63, v64, v64
  188c: v_mul_legacy_f32_e64 v64, 0x461c4000, v70 clamp      ; 0x461c4000=10000f
  1898: v_rcp_f32_e32 v70, v72
  189c: v_mul_legacy_f32_e32 v65, v73, v65
  18a0: v_mul_legacy_f32_e32 v72, v74, v74
  18a4: v_mul_legacy_f32_e32 v71, s77, v71
  18a8: v_fmac_f32_e32 v69, 0x3ee38e39, v62                  ; 0x3ee38e39=0.4444444f
  18b0: v_fmac_f32_e32 v67, v68, v68
  18b4: v_fma_mix_f32 v73, v63, s71, 0 op_sel_hi:[0,1,0]
  18bc: v_fmac_f32_e32 v65, v72, v64
  18c0: v_add_f32_e32 v64, s77, v63
  18c4: v_fma_f32 v66, v69, v32, -s29
  18cc: v_fma_mix_f32 v72, v67, s71, 0 op_sel_hi:[0,1,0]
  18d4: v_fmac_f32_e32 v71, s77, v70
  18d8: v_fma_f32 v70, -v73, v73, 1.0 clamp
  18e0: v_rcp_f32_e32 v64, v64
  18e4: v_fma_f32 v68, v69, v31, -s28
  18ec: v_mul_legacy_f32_e32 v66, v66, v66
  18f0: v_mul_legacy_f32_e64 v63, 0x461c4000, v63 clamp      ; 0x461c4000=10000f
  18fc: v_mul_legacy_f32_e32 v70, v70, v70
  1900: v_fma_f32 v72, -v72, v72, 1.0 clamp
  1908: v_subrev_f32_e32 v73, s28, v40
  190c: v_fmac_f32_e32 v66, v68, v68
  1910: v_add_f32_e32 v68, s77, v67
  1914: v_fmac_f32_e32 v65, v70, v63
  1918: v_fmac_f32_e32 v71, s77, v64
  191c: v_mul_legacy_f32_e32 v64, v72, v72
  1920: v_subrev_f32_e32 v72, s29, v39
  1924: v_subrev_f32_e32 v70, s29, v41
  1928: v_rcp_f32_e32 v63, v68
  192c: v_mov_b32_e32 v68, v59
  1930: v_subrev_f32_e32 v74, s28, v38
  1934: v_mul_legacy_f32_e32 v72, v72, v72
  1938: v_mul_legacy_f32_e32 v75, v70, v70
  193c: v_fma_f32 v69, v69, v33, -s30
  1944: v_fmac_f32_e32 v68, 0x3f0e38e4, v62                  ; 0x3f0e38e4=0.5555556f
  194c: v_subrev_f32_e32 v77, s30, v37
  1950: v_subrev_f32_e32 v78, s30, v36
  1954: v_fmac_f32_e32 v75, v73, v73
  1958: v_fmac_f32_e32 v72, v74, v74
  195c: v_fmac_f32_e32 v66, v69, v69
  1960: v_fma_f32 v76, v68, v32, -s29
  1968: v_mul_legacy_f32_e64 v67, 0x461c4000, v67 clamp      ; 0x461c4000=10000f
  1974: v_fmac_f32_e32 v75, v77, v77
  1978: v_fmac_f32_e32 v72, v78, v78
  197c: v_fma_mix_f32 v74, v66, s71, 0 op_sel_hi:[0,1,0]
  1984: v_fma_f32 v79, v68, v31, -s28
  198c: v_mul_legacy_f32_e32 v76, v76, v76
  1990: v_sqrt_f32_e32 v75, v75
  1994: v_add_f32_e32 v69, s77, v66
  1998: v_fmac_f32_e32 v65, v64, v67
  199c: v_mov_b32_e32 v67, v59
  19a0: v_fma_f32 v74, -v74, v74, 1.0 clamp
  19a8: v_sqrt_f32_e32 v72, v72
  19ac: v_fma_f32 v68, v68, v33, -s30
  19b4: v_fmac_f32_e32 v76, v79, v79
  19b8: v_mul_legacy_f32_e64 v66, 0x461c4000, v66 clamp      ; 0x461c4000=10000f
  19c4: v_fmac_f32_e32 v67, 0x3f2aaaab, v62                  ; 0x3f2aaaab=0.6666667f
  19cc: v_rcp_f32_e32 v64, v69
  19d0: v_fmac_f32_e32 v71, s77, v63
  19d4: v_fmac_f32_e32 v76, v68, v68
  19d8: v_mul_legacy_f32_e32 v68, v74, v74
  19dc: v_sub_f32_e32 v60, v61, v60
  19e0: v_add_f32_e32 v69, v72, v75
  19e4: v_mov_b32_e32 v61, v59
  19e8: v_fma_mix_f32 v63, v76, s71, 0 op_sel_hi:[0,1,0]
  19f0: v_fmac_f32_e32 v65, v68, v66
  19f4: v_fma_f32 v68, v67, v32, -s29
  19fc: v_add_f32_e32 v66, s77, v76
  1a00: v_rcp_f32_e32 v69, v69
  1a04: v_fmac_f32_e32 v71, s77, v64
  1a08: v_fmac_f32_e32 v61, 0x3f471c72, v62                  ; 0x3f471c72=0.7777778f
  1a10: v_mul_legacy_f32_e32 v68, v68, v68
  1a14: v_fma_f32 v63, -v63, v63, 1.0 clamp
  1a1c: v_rcp_f32_e32 v64, v66
  1a20: v_fma_f32 v66, v67, v31, -s28
  1a28: v_fma_f32 v67, v67, v33, -s30
  1a30: v_fma_f32 v74, v61, v31, -s28
  1a38: v_mul_legacy_f32_e32 v63, v63, v63
  1a3c: v_mul_legacy_f32_e64 v72, 0x461c4000, v76 clamp      ; 0x461c4000=10000f
  1a48: v_fmac_f32_e32 v68, v66, v66
  1a4c: v_mul_legacy_f32_e32 v66, v75, v69
  1a50: v_mul_legacy_f32_e32 v69, v60, v32
  1a54: v_fmac_f32_e32 v65, v63, v72
  1a58: v_fmac_f32_e32 v68, v67, v67
  1a5c: v_mul_legacy_f32_e32 v67, v60, v31
  1a60: v_fmac_f32_e32 v70, v69, v66
  1a64: v_fma_f32 v69, v61, v32, -s29
  1a6c: v_mul_legacy_f32_e32 v60, v60, v33
  1a70: v_fma_mix_f32 v75, v68, s71, 0 op_sel_hi:[0,1,0]
  1a78: v_fmac_f32_e32 v73, v67, v66
  1a7c: v_mul_legacy_f32_e32 v67, v70, v70
  1a80: v_mul_legacy_f32_e32 v69, v69, v69
  1a84: v_fmac_f32_e32 v77, v60, v66
  1a88: v_fma_f32 v61, v61, v33, -s30
  1a90: v_fma_f32 v66, -v75, v75, 1.0 clamp
  1a98: v_fmac_f32_e32 v67, v73, v73
  1a9c: v_fmac_f32_e32 v69, v74, v74
  1aa0: v_add_f32_e32 v60, s77, v68
  1aa4: v_mul_legacy_f32_e64 v63, 0x461c4000, v68 clamp      ; 0x461c4000=10000f
  1ab0: v_mov_b32_e32 v68, v59
  1ab4: v_fmac_f32_e32 v67, v77, v77
  1ab8: v_fmac_f32_e32 v69, v61, v61
  1abc: v_mul_legacy_f32_e32 v61, v66, v66
  1ac0: v_rcp_f32_e32 v60, v60
  1ac4: v_fmac_f32_e32 v71, s77, v64
  1ac8: v_fmac_f32_e32 v68, 0x3f638e39, v62                  ; 0x3f638e39=0.8888889f
  1ad0: v_add_f32_e32 v64, s77, v69
  1ad4: v_fmac_f32_e32 v65, v61, v63
  1ad8: v_rsq_f32_e32 v66, v67
  1adc: v_fma_mix_f32 v67, v69, s71, 0 op_sel_hi:[0,1,0]
  1ae4: v_add_f32_e32 v59, v62, v59
  1ae8: v_fmac_f32_e32 v71, s77, v60
  1aec: v_rcp_f32_e32 v60, v64
  1af0: v_fma_f32 v64, v68, v32, -s29
  1af8: v_fma_f32 v61, -v67, v67, 1.0 clamp
  1b00: v_fma_f32 v67, v68, v31, -s28
  1b08: v_mul_legacy_f32_e32 v63, v70, v66
  1b0c: v_mul_legacy_f32_e32 v62, v73, v66
  1b10: v_mul_legacy_f32_e32 v64, v64, v64
  1b14: v_fma_f32 v70, v59, v32, -s29
  1b1c: v_mul_legacy_f32_e32 v66, v77, v66
  1b20: v_mul_legacy_f32_e32 v63, s80, v63
  1b24: v_mul_legacy_f32_e32 v61, v61, v61
  1b28: v_fmac_f32_e32 v64, v67, v67
  1b2c: v_fma_f32 v67, v59, v31, -s28
  1b34: v_fma_f32 v59, v59, v33, -s30
  1b3c: v_fmac_f32_e32 v63, s79, v62
  1b40: v_fma_f32 v62, v68, v33, -s30
  1b48: v_mul_legacy_f32_e32 v68, v70, v70
  1b4c: v_fmac_f32_e32 v71, s77, v60
  1b50: v_fmac_f32_e64 v63, s92, v66 clamp
  1b58: v_mul_legacy_f32_e64 v66, 0x461c4000, v69 clamp      ; 0x461c4000=10000f
  1b64: v_fmac_f32_e32 v68, v67, v67
  1b68: v_fmac_f32_e32 v64, v62, v62
  1b6c: v_fma_mix_f32 v62, s19, v63, s19 op_sel:[0,0,1] op_sel_hi:[1,0,1] clamp
  1b74: v_fmac_f32_e32 v65, v61, v66
  1b78: v_fmac_f32_e32 v68, v59, v59
  1b7c: v_add_f32_e32 v61, s77, v64
  1b80: v_fma_mix_f32 v63, v64, s71, 0 op_sel_hi:[0,1,0]
  1b88: v_mul_legacy_f32_e32 v59, v62, v62
  1b8c: v_fma_f32 v67, v62, -v62, v62
  1b94: v_fma_mix_f32 v69, v68, s71, 0 op_sel_hi:[0,1,0]
  1b9c: v_rcp_f32_e32 v60, v61
  1ba0: v_fma_f32 v61, -v63, v63, 1.0 clamp
  1ba8: v_add_f32_e32 v63, s77, v68
  1bac: v_mul_legacy_f32_e32 v66, v59, v59
  1bb0: v_fmaak_f32 v59, -2.0, v59, 0x40400000               ; 0x40400000=3f
  1bb8: v_mul_legacy_f32_e64 v64, 0x461c4000, v64 clamp      ; 0x461c4000=10000f
  1bc4: v_mul_legacy_f32_e32 v61, v61, v61
  1bc8: v_rcp_f32_e32 v63, v63
  1bcc: v_fmac_f32_e32 v67, v66, v59
  1bd0: v_fmac_f32_e32 v71, s77, v60
  1bd4: v_fma_f32 v59, -v69, v69, 1.0 clamp
  1bdc: v_fmac_f32_e32 v65, v61, v64
  1be0: v_mul_legacy_f32_e64 v61, 0x3c23d70b, s60            ; 0x3c23d70b=0.01f
  1bec: v_mul_legacy_f32_e32 v60, v67, v62
  1bf0: v_mul_legacy_f32_e64 v62, 0x461c4000, v68 clamp      ; 0x461c4000=10000f
  1bfc: v_mul_legacy_f32_e32 v59, v59, v59
  1c00: v_fmac_f32_e32 v71, s77, v63
  1c04: v_mul_legacy_f32_e32 v58, v61, v58
  1c08: v_mul_f32_e32 v60, v60, v60
  1c0c: v_fmac_f32_e32 v65, v59, v62
  1c10: v_mul_legacy_f32_e32 v58, v58, v71
  1c14: v_mul_f32_e32 v59, v60, v60
  1c18: v_mul_legacy_f32_e32 v58, v58, v65
  1c1c: v_max_f32_e32 v59, 0x3a83126f, v59                   ; 0x3a83126f=0.001f
  1c24: s_branch 0x1f0                                       ; -> L_23e8
L_1c28:
  1c28: s_cmp_lg_u32 s73, 0
  1c2c: s_cbranch_scc0 0xe2                                  ; -> L_1fb8
  1c30: s_cmp_eq_u32 s73, 2
  1c34: s_cbranch_scc0 0x1c6                                 ; -> L_2350
  1c38: v_mul_legacy_f32_e64 v60, s81, 0.5
  1c40: s_mov_b32 s2, 0
  1c44: v_fma_f32 v61, v60, -s79, v44
  1c4c: v_fma_f32 v64, v60, -s80, v45
  1c54: v_fma_f32 v65, v60, -s92, v46
  1c5c: v_mov_b32_e32 v60, 0
  1c60: v_mov_b32_e32 v63, v60
  1c64: s_nop 0
L_1c68:
  1c68: v_cvt_f32_i32_e32 v66, s2
  1c6c: v_mul_legacy_f32_e32 v67, 0x3de38e39, v62            ; 0x3de38e39=0.1111111f
  1c74: v_fma_mix_f32 v69, s80, s72, 0 op_sel_hi:[0,1,0]
  1c7c: v_fma_mix_f32 v68, s79, s72, 0 op_sel_hi:[0,1,0]
  1c84: v_fma_mix_f32 v70, s92, s72, 0 op_sel_hi:[0,1,0]
  1c8c: s_add_i32 s1, s2, 1
  1c90: v_fma_f32 v66, v67, v66, v59
  1c98: v_fma_f32 v72, v66, v32, -v64
  1ca0: v_fma_f32 v71, v66, v31, -v61
  1ca8: v_fma_f32 v66, v66, v33, -v65
  1cb0: v_mul_legacy_f32_e32 v72, v72, v69
  1cb4: v_fmac_f32_e32 v72, v71, v68
  1cb8: v_fmac_f32_e32 v72, v66, v70
  1cbc: v_mul_legacy_f32_e32 v66, v69, v69
  1cc0: v_fmac_f32_e32 v66, v68, v68
  1cc4: v_fmac_f32_e32 v66, v70, v70
  1cc8: v_rcp_f32_e32 v66, v66
  1ccc: v_mul_legacy_f32_e64 v71, v72, v66 clamp
  1cd4: v_fma_f32 v73, v71, v69, v64
  1cdc: v_fma_f32 v72, v71, v68, v61
  1ce4: v_fma_f32 v71, v71, v70, v65
  1cec: v_subrev_f32_e32 v73, s29, v73
  1cf0: v_subrev_f32_e32 v72, s28, v72
  1cf4: v_subrev_f32_e32 v71, s30, v71
  1cf8: v_mul_legacy_f32_e32 v73, v73, v73
  1cfc: v_fmac_f32_e32 v73, v72, v72
  1d00: v_fmac_f32_e32 v73, v71, v71
  1d04: v_rcp_f32_e32 v71, v73
  1d08: v_fma_mix_f32 v72, v73, s71, 0 op_sel_hi:[0,1,0]
  1d10: v_mul_legacy_f32_e64 v73, 0x461c4000, v73 clamp      ; 0x461c4000=10000f
  1d1c: v_fma_f32 v72, -v72, v72, 1.0 clamp
  1d24: v_fmac_f32_e32 v60, s77, v71
  1d28: v_cvt_f32_i32_e32 v71, s1
  1d2c: v_mul_legacy_f32_e32 v72, v72, v72
  1d30: s_add_i32 s1, s2, 2
  1d34: v_fma_f32 v71, v67, v71, v59
  1d3c: v_fmac_f32_e32 v63, v72, v73
  1d40: v_fma_f32 v73, v71, v32, -v64
  1d48: v_fma_f32 v72, v71, v31, -v61
  1d50: v_fma_f32 v71, v71, v33, -v65
  1d58: v_mul_legacy_f32_e32 v73, v73, v69
  1d5c: v_fmac_f32_e32 v73, v72, v68
  1d60: v_fmac_f32_e32 v73, v71, v70
  1d64: v_mul_legacy_f32_e64 v71, v73, v66 clamp
  1d6c: v_fma_f32 v73, v71, v69, v64
  1d74: v_fma_f32 v72, v71, v68, v61
  1d7c: v_fma_f32 v71, v71, v70, v65
  1d84: v_subrev_f32_e32 v73, s29, v73
  1d88: v_subrev_f32_e32 v72, s28, v72
  1d8c: v_subrev_f32_e32 v71, s30, v71
  1d90: v_mul_legacy_f32_e32 v73, v73, v73
  1d94: v_fmac_f32_e32 v73, v72, v72
  1d98: v_fmac_f32_e32 v73, v71, v71
  1d9c: v_rcp_f32_e32 v71, v73
  1da0: v_fma_mix_f32 v72, v73, s71, 0 op_sel_hi:[0,1,0]
  1da8: v_mul_legacy_f32_e64 v73, 0x461c4000, v73 clamp      ; 0x461c4000=10000f
  1db4: v_fma_f32 v72, -v72, v72, 1.0 clamp
  1dbc: v_fmac_f32_e32 v60, s77, v71
  1dc0: v_cvt_f32_i32_e32 v71, s1
  1dc4: v_mul_legacy_f32_e32 v72, v72, v72
  1dc8: s_add_i32 s1, s2, 3
  1dcc: v_fma_f32 v71, v67, v71, v59
  1dd4: v_fmac_f32_e32 v63, v72, v73
  1dd8: v_fma_f32 v73, v71, v32, -v64
  1de0: v_fma_f32 v72, v71, v31, -v61
  1de8: v_fma_f32 v71, v71, v33, -v65
  1df0: v_mul_legacy_f32_e32 v73, v73, v69
  1df4: v_fmac_f32_e32 v73, v72, v68
  1df8: v_fmac_f32_e32 v73, v71, v70
  1dfc: v_mul_legacy_f32_e64 v71, v73, v66 clamp
  1e04: v_fma_f32 v73, v71, v69, v64
  1e0c: v_fma_f32 v72, v71, v68, v61
  1e14: v_fma_f32 v71, v71, v70, v65
  1e1c: v_subrev_f32_e32 v73, s29, v73
  1e20: v_subrev_f32_e32 v72, s28, v72
  1e24: v_subrev_f32_e32 v71, s30, v71
  1e28: v_mul_legacy_f32_e32 v73, v73, v73
  1e2c: v_fmac_f32_e32 v73, v72, v72
  1e30: v_fmac_f32_e32 v73, v71, v71
  1e34: v_rcp_f32_e32 v71, v73
  1e38: v_fma_mix_f32 v72, v73, s71, 0 op_sel_hi:[0,1,0]
  1e40: v_mul_legacy_f32_e64 v73, 0x461c4000, v73 clamp      ; 0x461c4000=10000f
  1e4c: v_fma_f32 v72, -v72, v72, 1.0 clamp
  1e54: v_fmac_f32_e32 v60, s77, v71
  1e58: v_cvt_f32_i32_e32 v71, s1
  1e5c: v_mul_legacy_f32_e32 v72, v72, v72
  1e60: s_add_i32 s1, s2, 4
  1e64: s_add_i32 s2, s2, 5
  1e68: v_fma_f32 v71, v67, v71, v59
  1e70: v_fmac_f32_e32 v63, v72, v73
  1e74: s_cmp_eq_u32 s2, 10
  1e78: v_fma_f32 v73, v71, v32, -v64
  1e80: v_fma_f32 v72, v71, v31, -v61
  1e88: v_fma_f32 v71, v71, v33, -v65
  1e90: v_mul_legacy_f32_e32 v73, v73, v69
  1e94: v_fmac_f32_e32 v73, v72, v68
  1e98: v_fmac_f32_e32 v73, v71, v70
  1e9c: v_mul_legacy_f32_e64 v71, v73, v66 clamp
  1ea4: v_fma_f32 v73, v71, v69, v64
  1eac: v_fma_f32 v72, v71, v68, v61
  1eb4: v_fma_f32 v71, v71, v70, v65
  1ebc: v_subrev_f32_e32 v73, s29, v73
  1ec0: v_subrev_f32_e32 v72, s28, v72
  1ec4: v_subrev_f32_e32 v71, s30, v71
  1ec8: v_mul_legacy_f32_e32 v73, v73, v73
  1ecc: v_fmac_f32_e32 v73, v72, v72
  1ed0: v_fmac_f32_e32 v73, v71, v71
  1ed4: v_rcp_f32_e32 v71, v73
  1ed8: v_fma_mix_f32 v72, v73, s71, 0 op_sel_hi:[0,1,0]
  1ee0: v_mul_legacy_f32_e64 v73, 0x461c4000, v73 clamp      ; 0x461c4000=10000f
  1eec: v_fma_f32 v72, -v72, v72, 1.0 clamp
  1ef4: v_fmac_f32_e32 v60, s77, v71
  1ef8: v_cvt_f32_i32_e32 v71, s1
  1efc: v_mul_legacy_f32_e32 v72, v72, v72
  1f00: v_fma_f32 v67, v67, v71, v59
  1f08: v_fmac_f32_e32 v63, v72, v73
  1f0c: v_fma_f32 v72, v67, v32, -v64
  1f14: v_fma_f32 v71, v67, v31, -v61
  1f1c: v_fma_f32 v67, v67, v33, -v65
  1f24: v_mul_legacy_f32_e32 v72, v72, v69
  1f28: v_fmac_f32_e32 v72, v71, v68
  1f2c: v_fmac_f32_e32 v72, v67, v70
  1f30: v_mul_legacy_f32_e64 v66, v72, v66 clamp
  1f38: v_fma_f32 v67, v66, v68, v61
  1f40: v_fma_f32 v68, v66, v69, v64
  1f48: v_fma_f32 v66, v66, v70, v65
  1f50: v_subrev_f32_e32 v67, s28, v67
  1f54: v_subrev_f32_e32 v68, s29, v68
  1f58: v_subrev_f32_e32 v66, s30, v66
  1f5c: v_mul_legacy_f32_e32 v68, v68, v68
  1f60: v_fmac_f32_e32 v68, v67, v67
  1f64: v_fmac_f32_e32 v68, v66, v66
  1f68: v_fma_mix_f32 v67, v68, s71, 0 op_sel_hi:[0,1,0]
  1f70: v_rcp_f32_e32 v66, v68
  1f74: v_mul_legacy_f32_e64 v68, 0x461c4000, v68 clamp      ; 0x461c4000=10000f
  1f80: v_fma_f32 v67, -v67, v67, 1.0 clamp
  1f88: v_mul_legacy_f32_e32 v67, v67, v67
  1f8c: v_fmac_f32_e32 v60, s77, v66
  1f90: v_fmac_f32_e32 v63, v67, v68
  1f94: s_cbranch_scc0 -204                                  ; -> L_1c68
  1f98: v_mul_legacy_f32_e64 v59, 0x3c23d70b, s60            ; 0x3c23d70b=0.01f
  1fa4: v_mul_legacy_f32_e32 v58, v59, v58
  1fa8: v_mul_legacy_f32_e32 v58, v58, v60
  1fac: v_mul_legacy_f32_e32 v58, v58, v63
  1fb0: s_branch 0x10f                                       ; -> L_23f0
  1fb4: s_nop 0
L_1fb8:
  1fb8: v_mov_b32_e32 v60, v59
  1fbc: v_subrev_f32_e32 v63, s29, v57
  1fc0: v_mov_b32_e32 v65, v59
  1fc4: v_subrev_f32_e32 v61, s28, v55
  1fc8: v_subrev_f32_e32 v64, s30, v56
  1fcc: v_fmac_f32_e32 v60, 0x3de38e39, v62                  ; 0x3de38e39=0.1111111f
  1fd4: v_mul_legacy_f32_e32 v63, v63, v63
  1fd8: v_fmac_f32_e32 v65, 0x3e638e39, v62                  ; 0x3e638e39=0.2222222f
  1fe0: v_mov_b32_e32 v66, v59
  1fe4: v_mov_b32_e32 v67, v59
  1fe8: v_fma_f32 v68, v60, v32, -s29
  1ff0: v_fmac_f32_e32 v63, v61, v61
  1ff4: v_fma_f32 v61, v60, v31, -s28
  1ffc: v_fma_f32 v60, v60, v33, -s30
  2004: v_fma_f32 v70, v65, v32, -s29
  200c: v_mul_legacy_f32_e32 v68, v68, v68
  2010: v_fmac_f32_e32 v63, v64, v64
  2014: v_fma_f32 v69, v65, v31, -s28
  201c: v_fmac_f32_e32 v66, 0x3eaaaaab, v62                  ; 0x3eaaaaab=0.3333333f
  2024: v_fmac_f32_e32 v67, 0x3ee38e39, v62                  ; 0x3ee38e39=0.4444444f
  202c: v_fmac_f32_e32 v68, v61, v61
  2030: v_fma_f32 v61, v65, v33, -s30
  2038: v_mul_legacy_f32_e32 v65, v70, v70
  203c: v_fma_mix_f32 v70, v63, s71, 0 op_sel_hi:[0,1,0]
  2044: v_fma_f32 v64, v66, v32, -s29
  204c: v_fmac_f32_e32 v68, v60, v60
  2050: v_rcp_f32_e32 v71, v63
  2054: v_fmac_f32_e32 v65, v69, v69
  2058: v_fma_f32 v69, -v70, v70, 1.0 clamp
  2060: v_mul_legacy_f32_e64 v63, 0x461c4000, v63 clamp      ; 0x461c4000=10000f
  206c: v_fma_mix_f32 v70, v68, s71, 0 op_sel_hi:[0,1,0]
  2074: v_fma_f32 v60, v66, v31, -s28
  207c: v_fmac_f32_e32 v65, v61, v61
  2080: v_mul_legacy_f32_e32 v61, v69, v69
  2084: v_mul_legacy_f32_e32 v64, v64, v64
  2088: v_fma_f32 v69, -v70, v70, 1.0 clamp
  2090: v_rcp_f32_e32 v70, v68
  2094: v_mul_legacy_f32_e64 v68, 0x461c4000, v68 clamp      ; 0x461c4000=10000f
  20a0: v_mul_legacy_f32_e32 v61, v61, v63
  20a4: v_fma_mix_f32 v72, v65, s71, 0 op_sel_hi:[0,1,0]
  20ac: v_mul_legacy_f32_e32 v63, v69, v69
  20b0: v_mul_legacy_f32_e32 v69, s77, v71
  20b4: v_fmac_f32_e32 v64, v60, v60
  20b8: v_fma_f32 v60, v67, v32, -s29
  20c0: v_fma_f32 v66, v66, v33, -s30
  20c8: v_fma_f32 v71, -v72, v72, 1.0 clamp
  20d0: v_fmac_f32_e32 v61, v63, v68
  20d4: v_mov_b32_e32 v68, v59
  20d8: v_fmac_f32_e32 v69, s77, v70
  20dc: v_fmac_f32_e32 v64, v66, v66
  20e0: v_mul_legacy_f32_e32 v63, v71, v71
  20e4: v_mul_legacy_f32_e64 v70, 0x461c4000, v65 clamp      ; 0x461c4000=10000f
  20f0: v_fma_f32 v66, v67, v31, -s28
  20f8: v_mul_legacy_f32_e32 v60, v60, v60
  20fc: v_fmac_f32_e32 v68, 0x3f0e38e4, v62                  ; 0x3f0e38e4=0.5555556f
  2104: v_fma_f32 v67, v67, v33, -s30
  210c: v_fmac_f32_e32 v61, v63, v70
  2110: v_rcp_f32_e32 v65, v65
  2114: v_fmac_f32_e32 v60, v66, v66
  2118: v_fma_f32 v63, v68, v32, -s29
  2120: v_fma_mix_f32 v71, v64, s71, 0 op_sel_hi:[0,1,0]
  2128: v_fma_f32 v70, v68, v31, -s28
  2130: v_mov_b32_e32 v72, v59
  2134: v_fmac_f32_e32 v60, v67, v67
  2138: v_mul_legacy_f32_e32 v63, v63, v63
  213c: v_fma_f32 v66, -v71, v71, 1.0 clamp
  2144: v_rcp_f32_e32 v67, v64
  2148: v_fma_f32 v68, v68, v33, -s30
  2150: v_fma_mix_f32 v71, v60, s71, 0 op_sel_hi:[0,1,0]
  2158: v_fmac_f32_e32 v63, v70, v70
  215c: v_fmac_f32_e32 v69, s77, v65
  2160: v_mul_legacy_f32_e32 v66, v66, v66
  2164: v_mul_legacy_f32_e64 v64, 0x461c4000, v64 clamp      ; 0x461c4000=10000f
  2170: v_fma_f32 v70, -v71, v71, 1.0 clamp
  2178: v_fmac_f32_e32 v63, v68, v68
  217c: v_fmac_f32_e32 v72, 0x3f2aaaab, v62                  ; 0x3f2aaaab=0.6666667f
  2184: v_mul_legacy_f32_e64 v65, 0x461c4000, v60 clamp      ; 0x461c4000=10000f
  2190: v_fmac_f32_e32 v61, v66, v64
  2194: v_mul_legacy_f32_e32 v64, v70, v70
  2198: v_fmac_f32_e32 v69, s77, v67
  219c: v_fma_f32 v66, v72, v32, -s29
  21a4: v_fma_mix_f32 v67, v63, s71, 0 op_sel_hi:[0,1,0]
  21ac: v_rcp_f32_e32 v60, v60
  21b0: v_fmac_f32_e32 v61, v64, v65
  21b4: v_fma_f32 v64, v72, v31, -s28
  21bc: v_mul_legacy_f32_e32 v65, v66, v66
  21c0: v_fma_f32 v66, -v67, v67, 1.0 clamp
  21c8: v_mov_b32_e32 v67, v59
  21cc: v_rcp_f32_e32 v68, v63
  21d0: v_mul_legacy_f32_e64 v63, 0x461c4000, v63 clamp      ; 0x461c4000=10000f
  21dc: v_fmac_f32_e32 v65, v64, v64
  21e0: v_mul_legacy_f32_e32 v64, v66, v66
  21e4: v_fmac_f32_e32 v67, 0x3f471c72, v62                  ; 0x3f471c72=0.7777778f
  21ec: v_fmac_f32_e32 v69, s77, v60
  21f0: v_fma_f32 v70, v72, v33, -s30
  21f8: v_fmac_f32_e32 v61, v64, v63
  21fc: v_mov_b32_e32 v63, v59
  2200: v_fma_f32 v60, v67, v32, -s29
  2208: v_fmac_f32_e32 v65, v70, v70
  220c: v_fma_f32 v66, v67, v31, -s28
  2214: v_fmac_f32_e32 v69, s77, v68
  2218: v_fmac_f32_e32 v63, 0x3f638e39, v62                  ; 0x3f638e39=0.8888889f
  2220: v_mul_legacy_f32_e32 v60, v60, v60
  2224: v_fma_mix_f32 v64, v65, s71, 0 op_sel_hi:[0,1,0]
  222c: v_add_f32_e32 v59, v62, v59
  2230: v_fma_f32 v67, v67, v33, -s30
  2238: v_fma_f32 v68, v63, v32, -s29
  2240: v_fmac_f32_e32 v60, v66, v66
  2244: v_fma_f32 v64, -v64, v64, 1.0 clamp
  224c: v_fma_f32 v62, v63, v31, -s28
  2254: v_rcp_f32_e32 v66, v65
  2258: v_mul_legacy_f32_e64 v65, 0x461c4000, v65 clamp      ; 0x461c4000=10000f
  2264: v_fmac_f32_e32 v60, v67, v67
  2268: v_mul_legacy_f32_e32 v67, v68, v68
  226c: v_fma_f32 v68, v59, v32, -s29
  2274: v_mul_legacy_f32_e32 v64, v64, v64
  2278: v_fma_f32 v63, v63, v33, -s30
  2280: v_fma_mix_f32 v70, v60, s71, 0 op_sel_hi:[0,1,0]
  2288: v_fmac_f32_e32 v67, v62, v62
  228c: v_fma_f32 v62, v59, v31, -s28
  2294: v_mul_legacy_f32_e32 v68, v68, v68
  2298: v_fmac_f32_e32 v61, v64, v65
  229c: v_fma_f32 v64, -v70, v70, 1.0 clamp
  22a4: v_fmac_f32_e32 v67, v63, v63
  22a8: v_fma_f32 v59, v59, v33, -s30
  22b0: v_fmac_f32_e32 v68, v62, v62
  22b4: v_rcp_f32_e32 v62, v60
  22b8: v_fmac_f32_e32 v69, s77, v66
  22bc: v_mul_legacy_f32_e32 v63, v64, v64
  22c0: v_fma_mix_f32 v64, v67, s71, 0 op_sel_hi:[0,1,0]
  22c8: v_mul_legacy_f32_e64 v60, 0x461c4000, v60 clamp      ; 0x461c4000=10000f
  22d4: v_fmac_f32_e32 v68, v59, v59
  22d8: v_rcp_f32_e32 v59, v67
  22dc: v_fma_f32 v64, -v64, v64, 1.0 clamp
  22e4: v_fmac_f32_e32 v61, v63, v60
  22e8: v_fmac_f32_e32 v69, s77, v62
  22ec: v_fma_mix_f32 v60, v68, s71, 0 op_sel_hi:[0,1,0]
  22f4: v_rcp_f32_e32 v62, v68
  22f8: v_mul_legacy_f32_e32 v63, v64, v64
  22fc: v_mul_legacy_f32_e64 v64, 0x461c4000, v67 clamp      ; 0x461c4000=10000f
  2308: v_fmac_f32_e32 v69, s77, v59
  230c: v_fma_f32 v60, -v60, v60, 1.0 clamp
  2314: v_mul_legacy_f32_e64 v59, 0x3c23d70b, s60            ; 0x3c23d70b=0.01f
  2320: v_fmac_f32_e32 v61, v63, v64
  2324: v_mul_legacy_f32_e64 v63, 0x461c4000, v68 clamp      ; 0x461c4000=10000f
  2330: v_mul_legacy_f32_e32 v60, v60, v60
  2334: v_fmac_f32_e32 v69, s77, v62
  2338: v_mul_legacy_f32_e32 v58, v59, v58
  233c: v_fmac_f32_e32 v61, v60, v63
  2340: v_mul_legacy_f32_e32 v58, v58, v69
  2344: v_mul_legacy_f32_e32 v58, v58, v61
  2348: s_branch 41                                          ; -> L_23f0
  234c: s_nop 0
L_2350:
  2350: v_mul_legacy_f32_e32 v59, v62, v32
  2354: v_mul_legacy_f32_e32 v60, v62, v31
  2358: v_sub_f32_e32 v63, s29, v57
  235c: v_mul_legacy_f32_e32 v62, v62, v33
  2360: v_sub_f32_e32 v64, s28, v55
  2364: v_mul_legacy_f32_e32 v61, v59, v59
  2368: v_sub_f32_e32 v65, s30, v56
  236c: v_mul_legacy_f32_e32 v63, v63, v59
  2370: v_fmac_f32_e32 v61, v60, v60
  2374: v_fmac_f32_e32 v63, v64, v60
  2378: v_fmac_f32_e32 v61, v62, v62
  237c: v_fmac_f32_e32 v63, v65, v62
  2380: v_rcp_f32_e32 v61, v61
  2384: v_mul_legacy_f32_e64 v61, v63, v61 clamp
  238c: v_fma_f32 v59, v61, v59, v57
  2394: v_fma_f32 v60, v61, v60, v55
  239c: v_fma_f32 v61, v61, v62, v56
  23a4: v_subrev_f32_e32 v59, s29, v59
  23a8: v_subrev_f32_e32 v60, s28, v60
  23ac: v_subrev_f32_e32 v61, s30, v61
  23b0: v_mul_legacy_f32_e32 v59, v59, v59
  23b4: v_fmac_f32_e32 v59, v60, v60
  23b8: v_fmac_f32_e32 v59, v61, v61
  23bc: v_fma_mix_f32 v61, v59, s71, 0 op_sel_hi:[0,1,0]
  23c4: v_rcp_f32_e32 v60, v59
  23c8: v_mul_legacy_f32_e64 v59, 0x461c4000, v59 clamp      ; 0x461c4000=10000f
  23d4: v_fma_f32 v61, -v61, v61, 1.0 clamp
  23dc: v_mul_legacy_f32_e32 v58, v60, v58
  23e0: v_mul_legacy_f32_e32 v60, v61, v61
  23e4: v_mul_legacy_f32_e32 v58, v60, v58
L_23e8:
  23e8: v_mul_legacy_f32_e32 v58, v58, v59
  23ec: s_nop 0
L_23f0:
  23f0: v_sub_f32_e32 v57, s29, v57
  23f4: v_sub_f32_e32 v59, s29, v39
  23f8: v_sub_f32_e32 v55, s28, v55
  23fc: v_sub_f32_e32 v60, s28, v38
  2400: v_sub_f32_e32 v56, s30, v56
  2404: v_mul_legacy_f32_e32 v61, v57, v57
  2408: v_mul_legacy_f32_e32 v62, v59, v59
  240c: v_sub_f32_e32 v63, s30, v36
  2410: s_mov_b32 s1, 0xbfcccccd                             ; 0xbfcccccd=-1.6f
  2418: v_fma_mix_f32 v58, v58, s70, 0 op_sel_hi:[0,1,0]
  2420: v_fmac_f32_e32 v61, v55, v55
  2424: v_fmac_f32_e32 v62, v60, v60
  2428: v_mul_legacy_f32_e32 v42, 0x3d020821, v42            ; 0x3d020821=0.03174603f
  2430: v_fmac_f32_e32 v61, v56, v56
  2434: v_fmac_f32_e32 v62, v63, v63
  2438: v_mul_legacy_f32_e32 v42, v42, v43
  243c: v_rsq_f32_e32 v61, v61
  2440: v_rsq_f32_e32 v62, v62
  2444: v_mul_legacy_f32_e32 v57, v61, v57
  2448: v_mul_legacy_f32_e32 v55, v61, v55
  244c: v_mul_legacy_f32_e32 v56, v61, v56
  2450: v_mul_legacy_f32_e32 v59, v62, v59
  2454: v_mul_legacy_f32_e32 v57, v57, v32
  2458: v_mul_legacy_f32_e32 v60, v62, v60
  245c: v_mul_legacy_f32_e32 v61, v62, v63
  2460: v_mul_legacy_f32_e32 v59, v59, v32
  2464: v_fmac_f32_e32 v57, v55, v31
  2468: v_fmac_f32_e32 v59, v60, v31
  246c: v_fmac_f32_e32 v57, v56, v33
  2470: v_sub_f32_e32 v56, v49, v54
  2474: v_fmac_f32_e32 v59, v61, v33
  2478: v_max_f32_e32 v56, 0, v56
  247c: v_max_f32_e64 v55, |v57|, |v59|
  2484: v_mul_legacy_f32_e32 v57, 0xbfb8aa3b, v17            ; 0xbfb8aa3b=-1.442695f
  248c: v_max3_f32 v59, v28, v27, v26
  2494: v_fma_f32 v55, v55, s1, 0x3fd1eb86                   ; 0x3fd1eb86=1.64f
  24a0: v_mul_legacy_f32_e32 v56, v57, v56
  24a4: v_max_f32_e32 v57, 0x358637bd, v17                   ; 0x358637bd=1e-06f
  24ac: v_log_f32_e32 v55, v55
  24b0: v_exp_f32_e32 v56, v56
  24b4: v_mul_legacy_f32_e32 v55, 0x3fc00000, v55            ; 0x3fc00000=1.5f
  24bc: v_rcp_f32_e32 v57, v57
  24c0: v_sub_f32_e32 v56, 1.0, v56
  24c4: v_exp_f32_e32 v55, v55
  24c8: v_rcp_f32_e32 v55, v55
  24cc: v_mul_legacy_f32_e32 v55, 0x3ceaaef8, v55            ; 0x3ceaaef8=0.02864788f
  24d4: v_mul_legacy_f32_e32 v55, v58, v55
  24d8: v_max_f32_e32 v58, 0x38d1b717, v29                   ; 0x38d1b717=0.0001f
  24e0: v_mul_legacy_f32_e32 v55, v56, v55
  24e4: v_add_f32_e32 v56, v59, v58
  24e8: v_mul_legacy_f32_e32 v55, v55, v57
  24ec: v_rcp_f32_e32 v56, v56
  24f0: s_waitcnt vmcnt(0)
  24f4: v_mul_legacy_f32_e32 v57, v55, v50
  24f8: v_mul_legacy_f32_e32 v58, v55, v51
  24fc: v_mul_legacy_f32_e32 v55, v55, v52
  2500: v_max3_f32 v55, v57, v58, v55
  2508: v_mul_legacy_f32_e64 v55, v55, v56 clamp
  2510: v_mul_legacy_f32_e32 v56, v55, v55
  2514: v_fmaak_f32 v55, -2.0, v55, 0x40400000               ; 0x40400000=3f
  251c: v_mul_legacy_f32_e32 v55, v56, v55
  2520: v_sqrt_f32_e32 v55, v55
  2524: v_sqrt_f32_e32 v55, v55
  2528: v_mul_legacy_f32_e32 v42, v42, v55
  252c: v_rndne_f32_e32 v42, v42
  2530: v_max_f32_e32 v58, 2.0, v42
  2534: s_nop 0
L_2538:
  2538: v_mov_b32_e32 v60, 0
  253c: s_andn2_b32 vcc_lo, exec_lo, s31
  2540: s_cbranch_vccnz 25                                   ; -> L_25a8
  2544: s_nop 0
  2548: v_subrev_f32_e32 v39, s29, v39
  254c: v_subrev_f32_e32 v41, s29, v41
  2550: v_subrev_f32_e32 v40, s28, v40
  2554: v_subrev_f32_e32 v38, s28, v38
  2558: v_subrev_f32_e32 v37, s30, v37
  255c: v_mul_legacy_f32_e32 v39, v39, v39
  2560: v_mul_legacy_f32_e32 v43, v41, v41
  2564: v_subrev_f32_e32 v36, s30, v36
  2568: s_mov_b32 s1, 0xbf4ccccd                             ; 0xbf4ccccd=-0.8f
  2570: v_fmac_f32_e32 v39, v38, v38
  2574: v_fmac_f32_e32 v43, v40, v40
  2578: v_fmac_f32_e32 v39, v36, v36
  257c: v_fmac_f32_e32 v43, v37, v37
  2580: v_sqrt_f32_e32 v37, v39
  2584: v_sqrt_f32_e32 v36, v43
  2588: v_add_f32_e32 v37, v37, v36
  258c: v_rcp_f32_e32 v37, v37
  2590: v_mul_legacy_f32_e32 v38, v36, v37
  2594: v_fmac_f32_e64 v38, v36, v37 clamp
  259c: v_fma_f32 v60, v38, s1, 0x3f4ccccd                   ; 0x3f4ccccd=0.8f
L_25a8:
  25a8: v_mov_b32_e32 v37, 0
  25ac: v_cmp_lt_f32_e32 vcc_lo, 0, v58
  25b0: v_cmp_lt_f32_e64 s1, v54, v49
  25b8: v_mov_b32_e32 v59, 0
  25bc: v_mov_b32_e32 v39, v37
  25c0: v_mov_b32_e32 v38, v37
  25c4: v_mov_b32_e32 v42, v37
  25c8: v_mov_b32_e32 v43, v37
  25cc: v_mov_b32_e32 v41, v37
  25d0: v_mov_b32_e32 v36, v37
  25d4: v_mov_b32_e32 v40, v37
  25d8: v_mov_b32_e32 v56, v37
  25dc: v_mov_b32_e32 v57, v37
  25e0: v_mov_b32_e32 v55, v37
  25e4: s_and_b32 s1, s1, vcc_lo
  25e8: s_and_saveexec_b32 s39, s1
  25ec: s_cbranch_execz 0x982                                ; -> L_4bf8
  25f0: v_mov_b32_e32 v37, 0
  25f4: v_mov_b32_e32 v59, 0
  25f8: s_mov_b32 s75, exec_lo
  25fc: s_mov_b32 s76, exec_lo
  2600: s_mov_b32 s82, 0
  2604: v_mov_b32_e32 v39, v37
  2608: v_mov_b32_e32 v38, v37
  260c: v_mov_b32_e32 v42, v37
  2610: v_mov_b32_e32 v43, v37
  2614: v_mov_b32_e32 v41, v37
  2618: v_mov_b32_e32 v36, v37
  261c: v_mov_b32_e32 v40, v37
  2620: v_mov_b32_e32 v56, v37
  2624: v_mov_b32_e32 v57, v37
  2628: v_mov_b32_e32 v55, v37
  262c: s_branch 2                                           ; -> L_2638
L_2630:
  2630: s_and_b32 exec_lo, s1, s76
  2634: v_mov_b32_e32 v54, v61
L_2638:
  2638: v_cvt_f32_i32_e32 v64, s82
  263c: v_rcp_f32_e32 v63, v58
  2640: v_sub_f32_e32 v61, v49, v54
  2644: v_cmp_lt_f32_e32 vcc_lo, 0, v60
  2648: v_add_f32_e32 v65, 1.0, v64
  264c: v_sqrt_f32_e64 v62, |v60|
  2654: v_mul_legacy_f32_e64 v63, v65, v63 clamp
  265c: s_and_saveexec_b32 s1, vcc_lo
  2660: v_sub_f32_e32 v65, 1.0, v62
  2664: v_rcp_f32_e32 v65, v65
  2668: s_andn2_b32 exec_lo, s1, exec_lo
  266c: s_nop 0
  2670: v_sub_f32_e32 v65, 1.0, v62
  2674: s_nop 0
  2678: s_mov_b32 exec_lo, s1
  267c: v_sub_f32_e32 v66, 1.0, v63
  2680: v_cmp_gt_f32_e64 s1, 1.0, v63
  2688: v_fma_f32 v65, v65, v66, v63
  2690: v_rcp_f32_e32 v66, v58
  2694: v_rcp_f32_e32 v65, v65
  2698: v_mul_legacy_f32_e64 v64, v64, v66 clamp
  26a0: v_mul_legacy_f32_e32 v65, v63, v65
  26a4: v_cndmask_b32_e64 v63, 1.0, v65, s1
  26ac: v_max_f32_e64 v63, v63, v63 clamp
  26b4: s_and_saveexec_b32 s1, vcc_lo
  26b8: v_sub_f32_e32 v62, 1.0, v62
  26bc: v_rcp_f32_e32 v62, v62
  26c0: s_andn2_b32 exec_lo, s1, exec_lo
  26c4: s_nop 0
  26c8: v_sub_f32_e32 v62, 1.0, v62
  26cc: s_nop 0
  26d0: s_mov_b32 exec_lo, s1
  26d4: v_sub_f32_e32 v65, 1.0, v64
  26d8: s_load_dwordx4 s[8:11], s[96:97], 0x1e0
  26e0: s_load_dwordx4 s[16:19], s[4:5], 0xca0
  26e8: v_cmp_gt_f32_e32 vcc_lo, 1.0, v64
  26ec: s_load_dwordx4 s[12:15], s[4:5], 0x120
  26f4: v_fma_f32 v62, v62, v65, v64
  26fc: v_mov_b32_e32 v93, 0
  2700: v_max3_f32 v90, 0, 0, 0
  2708: v_mul_legacy_f32_e32 v81, v54, v19
  270c: v_mul_legacy_f32_e32 v84, v54, v18
  2710: v_rcp_f32_e32 v62, v62
  2714: v_mul_legacy_f32_e32 v82, v54, v25
  2718: v_mov_b32_e32 v79, v93
  271c: v_mov_b32_e32 v80, v93
  2720: v_mov_b32_e32 v66, v93
  2724: v_mov_b32_e32 v67, v93
  2728: v_mov_b32_e32 v69, v93
  272c: v_mov_b32_e32 v70, v93
  2730: v_mov_b32_e32 v71, v93
  2734: v_mov_b32_e32 v72, v93
  2738: v_mul_legacy_f32_e32 v62, v64, v62
  273c: s_waitcnt lgkmcnt(0)
  2740: s_buffer_load_dwordx4 s[8:11], s[8:11], 0xc0
  2748: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x480
  2750: s_mov_b32 s1, exec_lo
  2754: s_waitcnt lgkmcnt(0)
  2758: s_buffer_load_dword s11, s[12:15], 0x6dc
  2760: v_cndmask_b32_e32 v62, 1.0, v62, vcc_lo
  2764: v_max_f32_e64 v62, v62, v62 clamp
  276c: v_sub_f32_e32 v62, v63, v62
  2770: v_mul_legacy_f32_e32 v62, v62, v53
  2774: v_mul_legacy_f32_e32 v68, s2, v90
  2778: v_min_f32_e32 v65, v62, v61
  277c: v_fma_f32 v73, v65, v34, v54
  2784: v_add_f32_e32 v61, v65, v54
  2788: v_mul_legacy_f32_e32 v63, v73, v19
  278c: v_mul_legacy_f32_e32 v86, v61, v19
  2790: v_mul_legacy_f32_e32 v88, v61, v18
  2794: v_mul_legacy_f32_e32 v87, v61, v25
  2798: v_mul_legacy_f32_e32 v64, v73, v18
  279c: v_mul_legacy_f32_e32 v62, v73, v25
  27a0: v_fma_f32 v83, v73, v19, -s8
  27a8: v_fma_f32 v85, v73, v18, -s9
  27b0: v_fma_f32 v89, v73, v25, -s10
  27b8: s_waitcnt lgkmcnt(0)
  27bc: v_cmpx_gt_f32_e32 s11, v89
  27c0: s_cbranch_execz 0x79                                 ; -> L_29a8
  27c4: s_nop 0
  27c8: s_load_dwordx4 s[8:11], s[4:5], 0xca0
  27d0: v_mov_b32_e32 v69, 0
  27d4: s_waitcnt lgkmcnt(0)
  27d8: s_buffer_load_dword s2, s[8:11], 0x7bc
  27e0: s_buffer_load_dwordx2 s[8:9], s[8:11], 0xa40
  27e8: s_waitcnt lgkmcnt(0)
  27ec: v_fma_f32 v66, v73, s8, s9 clamp
  27f4: v_mul_legacy_f32_e32 v67, s2, v66
  27f8: v_mov_b32_e32 v66, v69
  27fc: s_mov_b32 s2, exec_lo
  2800: v_cmpx_lt_f32_e32 0, v67
  2804: s_cbranch_execz 30                                   ; -> L_2880
  2808: s_load_dwordx4 s[8:11], s[4:5], 0xca0
  2810: s_mov_b32 s16, 0
  2814: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  281c: s_mov_b32 s19, 0
  2820: s_waitcnt lgkmcnt(0)
  2824: s_buffer_load_dwordx4 s[20:23], s[8:11], 0x7f0
  282c: s_buffer_load_dword s17, s[8:11], 0xa58
  2834: s_load_dwordx8 s[8:15], s[4:5], 0x300
  283c: s_waitcnt lgkmcnt(0)
  2840: v_mov_b32_e32 v66, s22
  2844: v_fma_f32 v69, s17, v83, s20
  284c: v_fma_f32 v70, s17, v85, s21
  2854: v_fmac_f32_e32 v66, s17, v89
  2858: s_mov_b32 s17, 0xc00000
  2860: image_sample_lz v[69:70], [v69,v70,v66], s[8:15], s[16:19] dmask:0x3 dim:SQ_RSRC_IMG_3D
  286c: s_waitcnt vmcnt(0)
  2870: v_add_f32_e32 v66, -0.5, v69
  2874: v_add_f32_e32 v69, -0.5, v70
  2878: v_mul_legacy_f32_e32 v66, v66, v67
  287c: v_mul_legacy_f32_e32 v69, v69, v67
L_2880:
  2880: s_mov_b32 exec_lo, s2
  2884: s_load_dwordx4 s[16:19], s[4:5], 0xca0
  288c: v_add_f32_e32 v67, v66, v83
  2890: v_add_f32_e32 v69, v69, v85
  2894: s_movk_i32 s20, 0x1b6
  2898: s_mov_b32 s21, 0xc00000
  28a0: v_sub_f32_e64 v66, -v89, v66
  28a8: v_mov_b32_e32 v93, 0
  28ac: v_mov_b32_e32 v79, v93
  28b0: v_mov_b32_e32 v80, v93
  28b4: s_waitcnt lgkmcnt(0)
  28b8: s_buffer_load_dwordx2 s[22:23], s[16:19], 0x210
  28c0: s_buffer_load_dwordx2 s[40:41], s[16:19], 0x220
  28c8: s_load_dwordx8 s[8:15], s[4:5], 0x320
  28d0: s_buffer_load_dword s2, s[16:19], 0xa7c
  28d8: s_waitcnt lgkmcnt(0)
  28dc: v_sub_f32_e64 v70, 1.0, s41
  28e4: v_fma_f32 v67, s22, v67, s40
  28ec: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  28f4: v_fmac_f32_e64 v70, -s23, v69
  28fc: s_mov_b32 s23, 0
  2900: v_mov_b32_e32 v69, v93
  2904: image_sample_lz v[70:71], [v67,v70], s[8:15], s[20:23] dmask:0x5 dim:SQ_RSRC_IMG_2D
  2910: v_add_f32_e64 v67, 0x33d6bf95, s2                    ; 0x33d6bf95=1e-07f
  291c: s_mov_b32 s2, exec_lo
  2920: v_rcp_f32_e32 v67, v67
  2924: s_waitcnt vmcnt(0)
  2928: v_add_f32_e32 v66, v66, v70
  292c: v_mov_b32_e32 v70, v93
  2930: v_mul_legacy_f32_e64 v72, v66, v67 clamp
  2938: v_mov_b32_e32 v66, v93
  293c: v_mov_b32_e32 v67, v93
  2940: v_mul_legacy_f32_e32 v74, v72, v71
  2944: v_mov_b32_e32 v71, v93
  2948: v_mov_b32_e32 v72, v93
  294c: v_cmpx_lt_f32_e32 0, v74
  2950: s_cbranch_execz 21                                   ; -> L_29a8
  2954: s_nop 0
  2958: s_load_dwordx4 s[8:11], s[4:5], 0xca0
  2960: s_waitcnt lgkmcnt(0)
  2964: s_buffer_load_dwordx2 s[16:17], s[8:11], 0x2d0
  296c: s_buffer_load_dwordx4 s[12:15], s[8:11], 0x330
  2974: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x390
  297c: s_waitcnt lgkmcnt(0)
  2980: v_mul_legacy_f32_e32 v72, s12, v74
  2984: v_mul_legacy_f32_e32 v71, s13, v74
  2988: v_mul_legacy_f32_e32 v70, s14, v74
  298c: v_mul_legacy_f32_e32 v69, s8, v74
  2990: v_mul_legacy_f32_e32 v67, s9, v74
  2994: v_mul_legacy_f32_e32 v66, s10, v74
  2998: v_max3_f32 v93, v72, v71, v70
  29a0: v_mul_legacy_f32_e32 v80, s16, v93
  29a4: v_mul_legacy_f32_e32 v79, s17, v93
L_29a8:
  29a8: s_mov_b32 exec_lo, s1
  29ac: s_load_dwordx4 s[40:43], s[4:5], 0xca0
  29b4: v_mov_b32_e32 v92, 0
  29b8: v_subrev_f32_e32 v73, s66, v73
  29bc: v_add_f32_e32 v91, v93, v90
  29c0: v_fmac_f32_e32 v68, s3, v93
  29c4: s_mov_b32 s2, exec_lo
  29c8: v_mov_b32_e32 v78, v92
  29cc: v_mul_legacy_f32_e64 v94, v73, v35 clamp
  29d4: v_mov_b32_e32 v77, v92
  29d8: v_mov_b32_e32 v76, v92
  29dc: v_mov_b32_e32 v75, v92
  29e0: v_mov_b32_e32 v74, v92
  29e4: v_mov_b32_e32 v73, v92
  29e8: s_waitcnt lgkmcnt(0)
  29ec: s_buffer_load_dwordx8 s[8:15], s[40:43], 0x1f0
  29f4: s_waitcnt lgkmcnt(0)
  29f8: v_mul_legacy_f32_e32 v90, s15, v93
  29fc: v_cmpx_gt_f32_e32 0x3f800001, v94                    ; 0x3f800001=1f
  2a04: s_cbranch_execz 0x176                                ; -> L_2fe0
  2a08: v_mul_legacy_f32_e32 v73, 0x42000000, v94            ; 0x42000000=32f
  2a10: s_load_dwordx8 s[8:15], s[4:5], 0x740
  2a18: v_cvt_u32_f32_e32 v73, v73
  2a1c: v_lshlrev_b32_e32 v74, 1, v73
  2a20: v_lshl_add_u32 v93, v73, 2, v74
  2a28: v_add_nc_u32_e32 v73, 5, v93
  2a2c: s_waitcnt lgkmcnt(0)
  2a30: image_load v73, [v14,v12,v73], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  2a3c: s_or_saveexec_b32 s1, -1
  2a40: s_waitcnt vmcnt(0)
  2a44: v_cndmask_b32_e64 v2, 0, v73, s1
  2a4c: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  2a54: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  2a5c: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  2a64: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  2a6c: v_permlanex16_b32 v3, v2, 0, 0
  2a74: v_or_b32_e32 v2, v3, v2
  2a78: v_readlane_b32 s3, v2, 0
  2a80: s_mov_b32 exec_lo, s1
  2a84: v_mov_b32_e32 v92, 0
  2a88: s_cmp_eq_u32 s3, 0
  2a8c: s_cbranch_scc1 0x14e                                 ; -> L_2fc8
  2a90: v_cmp_ne_u32_e64 s8, s3, 0
  2a98: s_flbit_i32_b32 s1, s3
  2a9c: v_mov_b32_e32 v92, 0
  2aa0: v_cndmask_b32_e64 v73, 32, s1, s8
  2aa8: s_ff1_i32_b32 s1, s3
  2aac: v_sub_nc_u32_e32 v94, 31, v73
  2ab0: v_cmp_gt_u32_e32 vcc_lo, s1, v94
  2ab4: s_cbranch_vccnz 0x144                                ; -> L_2fc8
  2ab8: v_mov_b32_e32 v92, 0
  2abc: v_mov_b32_e32 v95, s1
  2ac0: v_mov_b32_e32 v73, v92
  2ac4: v_mov_b32_e32 v74, v92
  2ac8: v_mov_b32_e32 v75, v92
  2acc: v_mov_b32_e32 v76, v92
  2ad0: v_mov_b32_e32 v77, v92
  2ad4: v_mov_b32_e32 v78, v92
  2ad8: s_branch 3                                           ; -> L_2ae8
  2adc: s_nop 0
L_2ae0:
  2ae0: v_mov_b32_e32 v95, s1
  2ae4: s_nop 0
L_2ae8:
  2ae8: s_load_dwordx8 s[8:15], s[4:5], 0x740
  2af0: v_readfirstlane_b32 s3, v95
  2af4: v_add_nc_u32_e32 v95, s3, v93
  2af8: s_waitcnt lgkmcnt(0)
  2afc: image_load v95, [v14,v12,v95], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  2b08: s_or_saveexec_b32 s1, -1
  2b0c: s_waitcnt vmcnt(0)
  2b10: v_cndmask_b32_e64 v2, 0, v95, s1
  2b18: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  2b20: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  2b28: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  2b30: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  2b38: v_permlanex16_b32 v3, v2, 0, 0
  2b40: v_or_b32_e32 v2, v3, v2
  2b44: v_readlane_b32 s8, v2, 0
  2b4c: s_mov_b32 exec_lo, s1
  2b50: s_cmp_eq_u32 s8, 0
  2b54: s_cbranch_scc1 0x118                                 ; -> L_2fb8
  2b58: v_mov_b32_e32 v95, s8
  2b5c: s_branch 2                                           ; -> L_2b68
L_2b60:
  2b60: v_mov_b32_e32 v95, s44
  2b64: s_nop 0
L_2b68:
  2b68: s_load_dwordx4 s[8:11], s[4:5], 0xa0
  2b70: v_readfirstlane_b32 s56, v95
  2b74: s_lshl_b32 s1, s3, 5
  2b78: s_load_dwordx4 s[48:51], s[4:5], 0xc80
  2b80: s_ff1_i32_b32 s58, s56
  2b84: s_add_i32 s57, s58, s1
  2b88: s_lshl_b32 s1, s57, 1
  2b8c: s_mul_i32 s57, s57, 9
  2b90: s_or_b32 s12, s1, 1
  2b94: v_mov_b32_e32 v95, s1
  2b98: v_mov_b32_e32 v96, s12
  2b9c: s_add_i32 s12, s57, 2
  2ba0: s_add_i32 s1, s57, 7
  2ba4: s_add_i32 s13, s57, 3
  2ba8: s_lshl_b32 s12, s12, 4
  2bac: s_lshl_b32 s94, s1, 4
  2bb0: s_waitcnt lgkmcnt(0)
  2bb4: buffer_load_format_xyz v[98:100], v95, s[8:11], 0 idxen
  2bbc: buffer_load_format_xyz v[95:97], v96, s[8:11], 0 idxen
  2bc4: s_lshl_b32 s44, s13, 4
  2bc8: s_buffer_load_dwordx4 s[52:55], s[48:51], s12
  2bd0: v_nop
  2bd4: s_buffer_load_dwordx16 s[8:23], s[48:51], s94
  2bdc: s_waitcnt lgkmcnt(0)
  2be0: s_or_b32 s11, s44, 4
  2be4: s_buffer_load_dwordx4 s[44:47], s[48:51], s11
  2bec: v_subrev_f32_e32 v101, s52, v63
  2bf0: v_subrev_f32_e32 v104, s53, v64
  2bf4: v_subrev_f32_e32 v105, s54, v62
  2bf8: v_mov_b32_e32 v102, s22
  2bfc: v_cmp_lg_f32_e64 vcc_lo, s22, 0
  2c04: v_mul_legacy_f32_e32 v103, s10, v101
  2c08: v_mul_legacy_f32_e32 v106, s9, v101
  2c0c: v_mul_legacy_f32_e32 v101, s8, v101
  2c10: s_and_b32 s8, s58, 31
  2c14: v_cndmask_b32_e32 v102, 0x38d1b717, v102, vcc_lo     ; 0x38d1b717=0.0001f
  2c1c: v_fmac_f32_e32 v103, s14, v104
  2c20: v_fmac_f32_e32 v106, s13, v104
  2c24: v_fmac_f32_e32 v101, s12, v104
  2c28: s_waitcnt lgkmcnt(0)
  2c2c: s_bfe_u32 s9, s46, 0x10002
  2c34: v_add_f32_e32 v107, v102, v102
  2c38: v_fmac_f32_e32 v103, s18, v105
  2c3c: v_fmac_f32_e32 v106, s17, v105
  2c40: v_fmac_f32_e32 v101, s16, v105
  2c44: s_lshl_b32 s47, 1, s8
  2c48: s_cmp_eq_u32 s9, 1
  2c4c: v_fma_f32 v108, s21, v103, 1.0
  2c54: v_mul_legacy_f32_e32 v109, 4.0, v106
  2c58: v_fmac_f32_e64 v108, -s22, v106
  2c60: v_mul_legacy_f32_e32 v106, v108, v108
  2c64: v_fmac_f32_e32 v106, v109, v102
  2c68: v_sqrt_f32_e32 v102, v106
  2c6c: v_rcp_f32_e32 v106, v107
  2c70: v_sub_f32_e32 v102, v102, v108
  2c74: v_mul_legacy_f32_e32 v102, v102, v106
  2c78: v_fma_f32 v106, v102, s22, 1.0
  2c80: v_rcp_f32_e32 v106, v106
  2c84: v_mul_legacy_f32_e32 v103, v103, v106
  2c88: v_fma_f32 v106, v102, s23, 1.0
  2c90: v_fmac_f32_e32 v106, s20, v103
  2c94: v_rcp_f32_e32 v104, v106
  2c98: v_mul_legacy_f32_e32 v104, v101, v104
  2c9c: s_cbranch_scc0 8                                     ; -> L_2cc0
  2ca0: v_and_b32_e32 v106, 0x7fffffff, v104
  2ca8: v_and_b32_e32 v105, 0x7fffffff, v102
  2cb0: v_and_b32_e32 v101, 0x7fffffff, v103
  2cb8: s_branch 7                                           ; -> L_2cd8
  2cbc: s_nop 0
L_2cc0:
  2cc0: v_mul_legacy_f32_e32 v101, v102, v102
  2cc4: v_fmac_f32_e32 v101, v103, v103
  2cc8: v_fmac_f32_e32 v101, v104, v104
  2ccc: v_sqrt_f32_e32 v101, v101
  2cd0: v_mov_b32_e32 v105, v101
  2cd4: v_mov_b32_e32 v106, v101
L_2cd8:
  2cd8: s_buffer_load_dwordx16 s[8:23], s[48:51], s94
  2ce0: s_waitcnt lgkmcnt(0)
  2ce4: s_load_dwordx4 s[20:23], s[4:5], 0xc80
  2cec: s_add_i32 s1, s57, 6
  2cf0: s_lshr_b32 s8, s44, 16
  2cf4: s_lshl_b32 s1, s1, 4
  2cf8: s_or_b32 s1, s1, 12
  2cfc: v_fma_f32 v106, s11, -v106, s11 clamp
  2d04: v_fma_f32 v105, s15, -v105, s15 clamp
  2d0c: v_fma_f32 v101, s19, -v101, s19 clamp
  2d14: s_waitcnt lgkmcnt(0)
  2d18: s_buffer_load_dword s1, s[20:23], s1
  2d20: v_log_f32_e32 v106, v106
  2d24: v_log_f32_e32 v105, v105
  2d28: v_log_f32_e32 v101, v101
  2d2c: v_fma_mix_f32 v106, v106, s55, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2d34: v_fma_mix_f32 v105, v105, s55, 0 op_sel_hi:[0,1,0]
  2d3c: v_exp_f32_e64 v106, v106 clamp
  2d44: s_waitcnt lgkmcnt(0)
  2d48: v_cvt_f32_ubyte0_e32 v108, s1
  2d4c: v_fma_mix_f32 v101, v101, s46, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2d54: v_exp_f32_e64 v105, v105 clamp
  2d5c: v_mul_legacy_f32_e32 v106, 0x3b808081, v106          ; 0x3b808081=0.003921569f
  2d64: v_exp_f32_e64 v101, v101 clamp
  2d6c: v_mul_legacy_f32_e32 v107, v106, v105
  2d70: v_cvt_f32_f16_e32 v105, s44
  2d74: v_cvt_f32_f16_e32 v106, s8
  2d78: s_xor_b32 s44, s47, s56
  2d7c: v_mul_legacy_f32_e32 v101, v107, v101
  2d80: v_cmp_le_f32_e32 vcc_lo, 0x461c4000, v106            ; 0x461c4000=10000f
  2d88: v_cmp_eq_f32_e64 s1, 0, v105
  2d90: v_mul_legacy_f32_e32 v101, v101, v108
  2d94: s_or_b32 s8, vcc_lo, s1
  2d98: s_add_i32 s1, s57, 4
  2d9c: s_and_b32 vcc_lo, exec_lo, s8
  2da0: v_mov_b32_e32 v107, v101
  2da4: s_lshl_b32 s1, s1, 4
  2da8: s_cbranch_vccnz 39                                   ; -> L_2e48
  2dac: s_nop 0
  2db0: s_load_dwordx4 s[8:11], s[4:5], 0xc80
  2db8: s_mov_b32 s16, 0
  2dbc: s_mov_b32 s17, 0xc00000
  2dc4: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2dcc: s_mov_b32 s19, 0
  2dd0: s_waitcnt lgkmcnt(0)
  2dd4: s_buffer_load_dwordx4 s[20:23], s[8:11], s1
  2ddc: s_load_dwordx8 s[8:15], s[4:5], 0x560
  2de4: s_waitcnt lgkmcnt(0)
  2de8: v_fma_mix_f32 v104, s20, v104, s20 op_sel:[1,0,0] op_sel_hi:[1,0,1]
  2df0: v_fma_mix_f32 v102, s23, v102, s21 op_sel:[1,0,1] op_sel_hi:[1,0,1]
  2df8: v_fma_mix_f32 v103, s23, v103, s21 op_sel_hi:[1,0,1]
  2e00: image_sample_lz v102, [v104,v102,v103], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_3D
  2e0c: v_add_f32_e32 v104, -1.0, v101
  2e10: s_waitcnt vmcnt(0)
  2e14: v_fmac_f32_e64 v105, v102, v106 clamp
  2e1c: v_rcp_f32_e32 v102, v105
  2e20: v_and_b32_e32 v103, 0x7fffffff, v102
  2e28: v_cmp_class_f32_e64 vcc_lo, v102, 0x204
  2e34: v_cndmask_b32_e32 v102, v102, v103, vcc_lo
  2e38: v_add_f32_e32 v103, v104, v105
  2e3c: v_mul_legacy_f32_e64 v107, v102, v103 clamp
  2e44: s_nop 0
L_2e48:
  2e48: s_load_dwordx4 s[8:11], s[4:5], 0xc80
  2e50: s_add_i32 s57, s57, 5
  2e54: s_add_i32 s1, s1, 8
  2e58: s_lshl_b32 s12, s57, 4
  2e5c: s_waitcnt vmcnt(1)
  2e60: v_mul_legacy_f32_e32 v102, v107, v98
  2e64: s_or_b32 s12, s12, 12
  2e68: v_mul_legacy_f32_e32 v99, v107, v99
  2e6c: v_mul_legacy_f32_e32 v100, v107, v100
  2e70: s_waitcnt vmcnt(0)
  2e74: v_mul_legacy_f32_e32 v98, v107, v96
  2e78: v_mul_legacy_f32_e32 v95, v107, v95
  2e7c: v_mul_legacy_f32_e32 v97, v107, v97
  2e80: v_max3_f32 v96, v102, v99, v100
  2e88: s_waitcnt lgkmcnt(0)
  2e8c: s_buffer_load_dword s12, s[8:11], s12
  2e94: s_buffer_load_dword s1, s[8:11], s1
  2e9c: s_bfe_u32 s8, s46, 0x50003
  2ea4: s_bfe_u32 s9, s46, 0x50008
  2eac: v_cvt_f32_ubyte0_e32 v103, s8
  2eb0: v_cvt_f32_ubyte0_e32 v104, s9
  2eb4: s_bfe_u32 s8, s46, 0x20000
  2ebc: s_cmp_eq_u32 s8, 0
  2ec0: v_mul_legacy_f32_e32 v108, 0x3d042108, v103          ; 0x3d042108=0.03225806f
  2ec8: v_mul_legacy_f32_e32 v109, 0x3d042108, v104          ; 0x3d042108=0.03225806f
  2ed0: v_fma_mix_f32 v103, v96, s45, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2ed8: s_waitcnt lgkmcnt(0)
  2edc: v_fma_mix_f32 v104, v96, s12, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  2ee4: v_fma_mix_f32 v106, v96, s12, 0 op_sel_hi:[0,1,0]
  2eec: v_fma_mix_f32 v105, v96, s1, 0 op_sel_hi:[0,1,0]
  2ef4: s_cbranch_scc1 30                                    ; -> L_2f70
  2ef8: v_sub_f32_e32 v107, 1.0, v101
  2efc: v_sub_f32_e32 v102, v102, v72
  2f00: v_sub_f32_e32 v99, v99, v71
  2f04: v_sub_f32_e32 v100, v100, v70
  2f08: v_sub_f32_e32 v95, v95, v69
  2f0c: v_sub_f32_e32 v98, v98, v67
  2f10: v_sub_f32_e32 v97, v97, v66
  2f14: v_sub_f32_e32 v103, v103, v68
  2f18: v_sub_f32_e32 v104, v104, v80
  2f1c: v_sub_f32_e32 v106, v106, v79
  2f20: v_sub_f32_e32 v105, v105, v90
  2f24: v_sub_f32_e32 v96, v96, v91
  2f28: v_mul_legacy_f32_e32 v102, v102, v101
  2f2c: v_mul_legacy_f32_e32 v99, v99, v101
  2f30: v_mul_legacy_f32_e32 v100, v100, v101
  2f34: v_mul_legacy_f32_e32 v77, v107, v77
  2f38: v_mul_legacy_f32_e32 v75, v107, v75
  2f3c: v_mul_legacy_f32_e32 v73, v107, v73
  2f40: v_mul_legacy_f32_e32 v78, v107, v78
  2f44: v_mul_legacy_f32_e32 v76, v107, v76
  2f48: v_mul_legacy_f32_e32 v74, v107, v74
  2f4c: v_mul_legacy_f32_e32 v95, v95, v101
  2f50: v_mul_legacy_f32_e32 v98, v98, v101
  2f54: v_mul_legacy_f32_e32 v97, v97, v101
  2f58: v_mul_legacy_f32_e32 v103, v103, v101
  2f5c: v_mul_legacy_f32_e32 v104, v104, v101
  2f60: v_mul_legacy_f32_e32 v106, v106, v101
  2f64: v_mul_legacy_f32_e32 v105, v105, v101
  2f68: v_mul_legacy_f32_e32 v96, v96, v101
  2f6c: s_nop 0
L_2f70:
  2f70: v_add_f32_e32 v70, v70, v100
  2f74: v_add_f32_e32 v71, v71, v99
  2f78: v_sub_f32_e32 v99, v92, v108
  2f7c: v_sub_f32_e32 v100, v108, v92
  2f80: v_add_f32_e32 v72, v72, v102
  2f84: v_add_f32_e32 v79, v79, v106
  2f88: v_add_f32_e32 v80, v80, v104
  2f8c: v_add_f32_e32 v90, v90, v105
  2f90: v_fmac_f32_e32 v100, v109, v99
  2f94: v_add_f32_e32 v68, v68, v103
  2f98: v_add_f32_e32 v66, v66, v97
  2f9c: v_add_f32_e32 v67, v67, v98
  2fa0: v_add_f32_e32 v69, v69, v95
  2fa4: v_add_f32_e32 v91, v96, v91
  2fa8: v_fmac_f32_e32 v92, v100, v101
  2fac: s_cmp_eq_u32 s56, s47
  2fb0: s_cbranch_scc0 -277                                  ; -> L_2b60
  2fb4: s_nop 0
L_2fb8:
  2fb8: s_add_i32 s1, s3, 1
  2fbc: v_cmp_gt_u32_e32 vcc_lo, s1, v94
  2fc0: s_cbranch_vccz -313                                  ; -> L_2ae0
  2fc4: s_branch 6                                           ; -> L_2fe0
L_2fc8:
  2fc8: v_mov_b32_e32 v73, v92
  2fcc: v_mov_b32_e32 v74, v92
  2fd0: v_mov_b32_e32 v75, v92
  2fd4: v_mov_b32_e32 v76, v92
  2fd8: v_mov_b32_e32 v77, v92
  2fdc: v_mov_b32_e32 v78, v92
L_2fe0:
  2fe0: s_mov_b32 exec_lo, s2
  2fe4: s_mov_b32 s1, exec_lo
  2fe8: v_cmpx_lt_f32_e32 0, v91
  2fec: s_nop 0
  2ff0: v_rcp_f32_e32 v91, v91
  2ff4: v_mul_legacy_f32_e32 v68, v91, v68
  2ff8: v_mul_legacy_f32_e32 v90, v91, v90
  2ffc: v_mul_legacy_f32_e32 v80, v91, v80
  3000: v_mul_legacy_f32_e32 v79, v91, v79
  3004: s_nop 0
  3008: s_mov_b32 exec_lo, s1
  300c: s_buffer_load_dwordx2 s[2:3], s[40:43], 0x1f0
  3014: s_mov_b32 s44, exec_lo
  3018: s_waitcnt lgkmcnt(0)
  301c: v_fma_f32 v91, v54, s2, s3 clamp
  3024: v_cmpx_gt_f32_e32 1.0, v91
  3028: s_cbranch_execz 0x83                                 ; -> L_3238
  302c: s_nop 0
  3030: v_cmp_lg_f32_e32 vcc_lo, 0, v80
  3034: v_cmp_lg_f32_e64 s1, 0, v79
  303c: s_and_b32 s1, vcc_lo, s1
  3040: s_and_saveexec_b32 s1, s1
  3044: s_cbranch_execz 0x7c                                 ; -> L_3238
  3048: s_load_dwordx4 s[8:11], s[4:5], 0xca0
  3050: s_mov_b32 s20, 0
  3054: s_mov_b32 s21, 0xc00000
  305c: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3064: s_mov_b32 s23, 0
  3068: v_rcp_f32_e32 v79, v79
  306c: s_waitcnt lgkmcnt(0)
  3070: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x1e8
  3078: s_buffer_load_dwordx8 s[8:15], s[40:43], 0x1f0
  3080: s_waitcnt lgkmcnt(0)
  3084: v_mul_legacy_f32_e32 v83, s2, v83
  3088: s_mul_i32 s8, s10, 3
  308c: v_mul_legacy_f32_e32 v93, s12, v90
  3090: s_ashr_i32 s9, s8, 31
  3094: v_mul_legacy_f32_e32 v94, s13, v90
  3098: s_lshl_b64 s[12:13], s[8:9], 2
  309c: v_mul_legacy_f32_e32 v85, s2, v85
  30a0: v_mul_legacy_f32_e32 v89, s3, v89
  30a4: s_getpc_b64 s[2:3]
  30a8: s_add_u32 s2, s2, 0x5464
  30b0: s_addc_u32 s3, s3, 0
  30b4: s_add_u32 s12, s12, s2
  30b8: s_addc_u32 s13, s13, s3
  30bc: v_mul_legacy_f32_e32 v95, s14, v90
  30c0: s_load_dword s10, s[12:13], null
  30c8: s_add_i32 s12, s8, 1
  30cc: v_add_f32_e64 v96, s11, -1.0
  30d4: s_ashr_i32 s13, s12, 31
  30d8: s_lshl_b64 s[12:13], s[12:13], 2
  30dc: s_add_u32 s12, s12, s2
  30e0: s_addc_u32 s13, s13, s3
  30e4: v_mul_legacy_f32_e32 v97, v96, v93
  30e8: s_load_dword s40, s[12:13], null
  30f0: s_add_i32 s12, s8, 2
  30f4: v_mul_legacy_f32_e32 v98, v96, v94
  30f8: s_ashr_i32 s13, s12, 31
  30fc: v_fma_f32 v97, v83, 4.0, -v97
  3104: s_lshl_b64 s[12:13], s[12:13], 2
  3108: v_mul_legacy_f32_e32 v96, v96, v95
  310c: s_add_u32 s12, s12, s2
  3110: s_addc_u32 s13, s13, s3
  3114: v_fma_f32 v98, v85, 4.0, -v98
  311c: s_load_dword s41, s[12:13], null
  3124: s_add_i32 s12, s8, 3
  3128: v_mul_legacy_f32_e32 v93, s11, v93
  312c: s_ashr_i32 s13, s12, 31
  3130: v_mul_legacy_f32_e32 v94, s11, v94
  3134: s_lshl_b64 s[12:13], s[12:13], 2
  3138: v_mul_legacy_f32_e32 v95, s11, v95
  313c: s_add_u32 s12, s12, s2
  3140: s_addc_u32 s13, s13, s3
  3144: v_fma_f32 v83, v83, 4.0, -v93
  314c: s_load_dword s14, s[12:13], null
  3154: s_add_i32 s12, s8, 4
  3158: v_fma_f32 v85, v85, 4.0, -v94
  3160: s_ashr_i32 s13, s12, 31
  3164: v_fma_f32 v96, v89, 4.0, -v96
  316c: s_lshl_b64 s[12:13], s[12:13], 2
  3170: v_fma_f32 v89, v89, 4.0, -v95
  3178: s_add_u32 s12, s12, s2
  317c: s_addc_u32 s13, s13, s3
  3180: s_add_i32 s8, s8, 5
  3184: s_load_dword s12, s[12:13], null
  318c: s_ashr_i32 s9, s8, 31
  3190: s_waitcnt lgkmcnt(0)
  3194: v_fmac_f32_e32 v83, s10, v90
  3198: s_lshl_b64 s[8:9], s[8:9], 2
  319c: v_fmac_f32_e32 v85, s40, v90
  31a0: s_add_u32 s2, s8, s2
  31a4: s_addc_u32 s3, s9, s3
  31a8: v_fmac_f32_e32 v89, s41, v90
  31ac: s_load_dword s2, s[2:3], null
  31b4: v_fmac_f32_e32 v97, s14, v90
  31b8: v_fmac_f32_e32 v98, s12, v90
  31bc: s_load_dwordx8 s[12:19], s[4:5], 0x560
  31c4: s_waitcnt lgkmcnt(0)
  31c8: v_fmac_f32_e32 v96, s2, v90
  31cc: image_sample_lz v83, [v83,v85,v89], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_3D
  31d8: image_sample_lz v96, [v97,v98,v96], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_3D
  31e4: s_waitcnt vmcnt(1)
  31e8: v_sub_f32_e32 v80, v83, v80
  31ec: s_waitcnt vmcnt(0)
  31f0: v_sub_f32_e32 v85, v96, v83
  31f4: v_fmac_f32_e32 v80, s11, v85
  31f8: v_mul_legacy_f32_e64 v79, v80, v79 clamp
  3200: v_mul_legacy_f32_e32 v80, v79, v79
  3204: v_madak_f32 v79, -2.0, v79, 0x40400000               ; 0x40400000=3f
  320c: v_mul_legacy_f32_e32 v83, v80, v79
  3210: v_fma_f32 v79, -v80, v79, 1.0
  3218: v_fmac_f32_e32 v83, v79, v91
  321c: v_mul_legacy_f32_e32 v72, v83, v72
  3220: v_mul_legacy_f32_e32 v71, v83, v71
  3224: v_mul_legacy_f32_e32 v70, v83, v70
  3228: v_mul_legacy_f32_e32 v69, v83, v69
  322c: v_mul_legacy_f32_e32 v67, v83, v67
  3230: v_mul_legacy_f32_e32 v66, v83, v66
  3234: s_nop 0
L_3238:
  3238: s_mov_b32 exec_lo, s44
  323c: s_load_dwordx4 s[8:11], s[4:5], 0x140
  3244: s_waitcnt lgkmcnt(0)
  3248: s_buffer_load_dwordx4 s[44:47], s[8:11], s67
  3250: s_buffer_load_dwordx4 s[40:43], s[8:11], s65
  3258: s_buffer_load_dwordx4 s[52:55], s[8:11], s64
  3260: s_waitcnt lgkmcnt(0)
  3264: v_fma_mix_f32 v80, s44, s44, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  326c: v_fma_mix_f32 v79, s41, s41, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  3274: v_sub_f32_e32 v91, s53, v64
  3278: v_sub_f32_e32 v90, s52, v63
  327c: v_sub_f32_e32 v89, s54, v62
  3280: v_fma_mix_f32 v80, s44, s44, v80 op_sel_hi:[1,1,0]
  3288: v_fma_mix_f32 v79, s41, s41, v79 op_sel_hi:[1,1,0]
  3290: v_cvt_f32_f16_e32 v94, s47
  3294: s_and_b32 s1, s42, 0x20000
  329c: v_fma_mix_f32 v80, s45, s45, v80 op_sel_hi:[1,1,0]
  32a4: v_fma_mix_f32 v79, s42, s42, v79 op_sel_hi:[1,1,0]
  32ac: v_readfirstlane_b32 s55, v94
  32b0: v_rsq_f32_e32 v80, v80
  32b4: v_rsq_f32_e32 v83, v79
  32b8: v_mul_legacy_f32_e32 v79, v91, v91
  32bc: v_fma_mix_f32 v93, v80, s44, 0 op_sel_hi:[0,1,0]
  32c4: v_fmac_f32_e32 v79, v90, v90
  32c8: v_fma_mix_f32 v95, v80, s45, 0 op_sel_hi:[0,1,0]
  32d0: v_fma_mix_f32 v80, v80, s44, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  32d8: s_lshr_b32 s44, s47, 16
  32dc: v_fma_mix_f32 v105, v83, s41, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  32e4: v_fmac_f32_e32 v79, v89, v89
  32e8: v_fma_mix_f32 v106, v83, s41, 0 op_sel_hi:[0,1,0]
  32f0: v_fma_mix_f32 v108, v83, s42, 0 op_sel_hi:[0,1,0]
  32f8: v_readfirstlane_b32 s84, v80
  32fc: v_readfirstlane_b32 s83, v95
  3300: v_readfirstlane_b32 s85, v93
  3304: v_rsq_f32_e32 v83, v79
  3308: v_mul_legacy_f32_e32 v80, s85, v105
  330c: v_mul_legacy_f32_e32 v85, s83, v106
  3310: v_mul_legacy_f32_e32 v93, s84, v108
  3314: s_cmp_lg_u32 s1, 0
  3318: v_cvt_f32_f16_e32 v107, s44
  331c: v_fma_f32 v111, s84, v106, -v80
  3324: v_fma_f32 v109, s85, v108, -v85
  332c: v_fma_f32 v110, s83, v105, -v93
  3334: v_mov_b32_e32 v93, 0
  3338: v_mul_legacy_f32_e32 v80, v83, v89
  333c: v_mul_legacy_f32_e32 v85, v83, v91
  3340: v_mul_legacy_f32_e32 v83, v83, v90
  3344: s_cbranch_scc1 72                                    ; -> L_3468
  3348: s_lshr_b32 s1, s42, 20
  334c: v_sub_f32_e32 v93, 1.0, v92
  3350: s_and_b32 s1, 1, s1
  3354: s_cmp_eq_u32 s1, 1
  3358: s_cselect_b32 s1, exec_lo, 0
  335c: s_lshr_b32 s2, s42, 21
  3360: v_cndmask_b32_e64 v92, 1.0, v92, s1
  3368: s_and_b32 s2, 1, s2
  336c: s_cmp_eq_u32 s2, 1
  3370: v_mul_legacy_f32_e32 v93, v92, v93
  3374: s_cselect_b32 s1, exec_lo, 0
  3378: v_cndmask_b32_e64 v92, v92, v93, s1
  3380: s_mov_b32 s1, 0x1000000
  3388: s_and_b32 s1, s42, s1
  338c: s_cmp_eq_u32 s1, 0
  3390: s_cbranch_scc1 47                                    ; -> L_3450
  3394: s_nop 0
  3398: s_load_dwordx4 s[8:11], s[4:5], 0x140
  33a0: s_add_i32 s1, s64, 60
  33a4: v_mov_b32_e32 v93, 1.0
  33a8: s_mov_b32 s2, 0x1000000
  33b0: s_waitcnt lgkmcnt(0)
  33b4: s_buffer_load_dword s1, s[8:11], s1
  33bc: s_waitcnt lgkmcnt(0)
  33c0: s_cmp_lt_u32 s1, s2
  33c4: s_cbranch_scc1 26                                    ; -> L_3430
  33c8: v_mov_b32_e32 v93, 1.0
  33cc: s_mov_b32 s3, 0
L_33d0:
  33d0: s_load_dwordx4 s[8:11], s[4:5], 0x140
  33d8: s_lshl_b32 s2, s3, 5
  33dc: s_add_i32 s3, s3, 1
  33e0: s_or_b32 s2, s2, 16
  33e4: s_addk_i32 s2, 0x90
  33e8: s_add_i32 s2, s64, s2
  33ec: s_waitcnt lgkmcnt(0)
  33f0: s_buffer_load_dwordx4 s[8:11], s[8:11], s2
  33f8: s_lshr_b32 s2, s1, 24
  33fc: s_cmp_ge_u32 s3, s2
  3400: s_waitcnt lgkmcnt(0)
  3404: v_mul_legacy_f32_e64 v94, -v91, s9
  340c: v_fmac_f32_e64 v94, -v90, s8
  3414: v_fmac_f32_e64 v94, -v89, s10
  341c: v_add_f32_e64 v94, v94, s11 clamp
  3424: v_mul_legacy_f32_e32 v94, v94, v94
  3428: v_mul_legacy_f32_e32 v93, v94, v93
  342c: s_cbranch_scc0 -24                                   ; -> L_33d0
L_3430:
  3430: s_lshr_b32 s1, s42, 27
  3434: v_sub_f32_e32 v94, 1.0, v93
  3438: s_and_b32 s1, 1, s1
  343c: s_cmp_eq_u32 s1, 1
  3440: s_cselect_b32 s1, exec_lo, 0
  3444: v_cndmask_b32_e64 v93, v93, v94, s1
  344c: v_mul_legacy_f32_e32 v92, v93, v92
L_3450:
  3450: s_lshr_b32 s1, s40, 17
  3454: s_and_b32 s1, 0x7fe0, s1
  345c: v_fma_mix_f32 v93, s1, v92, 0 op_sel_hi:[1,0,0]
  3464: s_nop 0
L_3468:
  3468: v_mov_b32_e32 v98, 0
  346c: s_lshr_b32 s45, s42, 30
  3470: s_mov_b32 s1, exec_lo
  3474: v_mov_b32_e32 v97, v98
  3478: v_mov_b32_e32 v92, v98
  347c: v_mov_b32_e32 v95, v98
  3480: v_mov_b32_e32 v94, v98
  3484: v_mov_b32_e32 v99, v98
  3488: v_cmpx_lg_f32_e32 0, v93
  348c: s_cbranch_execz 0x4fc                                ; -> L_4880
  3490: s_bfe_u32 s3, s40, 0x90009
  3498: s_cmpk_lg_i32 s3, 0x1ff
  349c: s_cbranch_scc1 4                                     ; -> L_34b0
  34a0: s_add_i32 s3, s64, 96
  34a8: v_mov_b32_e32 v92, 1.0
  34ac: s_branch 0xb6                                        ; -> L_3788
L_34b0:
  34b0: s_load_dwordx4 s[8:11], s[4:5], null
  34b8: s_mulk_i32 s3, 0x88
  34bc: s_waitcnt lgkmcnt(0)
  34c0: s_buffer_load_dword s2, s[8:11], s3
  34c8: s_waitcnt lgkmcnt(0)
  34cc: s_bfe_u32 s8, s2, 0x20000
  34d4: s_cmp_lg_u32 s8, 3
  34d8: s_cbranch_scc1 69                                    ; -> L_35f0
  34dc: s_nop 0
  34e0: s_load_dwordx4 s[16:19], s[4:5], null
  34e8: s_load_dwordx4 s[8:11], s[4:5], 0x100
  34f0: s_add_i32 s13, s3, 48
  34f4: s_add_i32 s12, s3, 16
  34f8: s_add_i32 s41, s3, 4
  34fc: s_add_i32 s95, s3, 92
  3504: s_add_i32 s94, s3, 0x64
  350c: s_movk_i32 s48, 0x3092
  3510: s_mov_b32 s49, 0xc00000
  3518: s_mov_b32 s50, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3520: s_mov_b32 s51, 0
  3524: s_waitcnt lgkmcnt(0)
  3528: s_buffer_load_dwordx4 s[20:23], s[16:19], s13
  3530: s_buffer_load_dwordx4 s[56:59], s[8:11], 0xdc
  3538: s_buffer_load_dwordx8 s[8:15], s[16:19], s12
  3540: s_buffer_load_dword s41, s[16:19], s41
  3548: s_buffer_load_dword s2, s[16:19], s95
  3550: s_buffer_load_dword s3, s[16:19], s94
  3558: s_waitcnt lgkmcnt(0)
  355c: v_add_f32_e32 v92, s22, v64
  3560: v_add_f32_e32 v94, s21, v63
  3564: v_add_f32_e32 v95, s23, v62
  3568: v_add_f32_e32 v92, s57, v92
  356c: v_add_f32_e32 v94, s56, v94
  3570: v_add_f32_e32 v95, s58, v95
  3574: v_mul_legacy_f32_e32 v96, s15, v92
  3578: v_mul_legacy_f32_e32 v97, v92, v92
  357c: v_mul_legacy_f32_e32 v98, s9, v92
  3580: v_mul_legacy_f32_e32 v92, s12, v92
  3584: v_fmac_f32_e32 v96, s14, v94
  3588: v_fmac_f32_e32 v97, v94, v94
  358c: s_lshl_b32 s14, s41, 5
  3590: v_fmac_f32_e32 v98, s8, v94
  3594: v_fmac_f32_e32 v92, s11, v94
  3598: v_fmac_f32_e32 v96, s20, v95
  359c: v_fmac_f32_e32 v97, v95, v95
  35a0: s_load_dwordx8 s[16:23], s[6:7], s14
  35a8: v_fmac_f32_e32 v98, s10, v95
  35ac: v_fmac_f32_e32 v92, s13, v95
  35b0: v_rcp_f32_e32 v96, v96
  35b4: v_sqrt_f32_e32 v94, v97
  35b8: v_mul_legacy_f32_e32 v95, v98, v96
  35bc: v_mul_legacy_f32_e32 v92, v92, v96
  35c0: v_fma_f32 v94, s2, v94, -s3
  35c8: v_fma_f32 v95, v95, -0.5, 0.5
  35d0: v_fma_f32 v92, v92, 0.5, 0.5
  35d8: s_waitcnt lgkmcnt(0)
  35dc: image_sample_c_lz v92, [v94,v95,v92], s[16:23], s[48:51] dmask:0x1 dim:SQ_RSRC_IMG_2D
  35e8: s_branch 87                                          ; -> L_3748
  35ec: s_nop 0
L_35f0:
  35f0: s_load_dwordx4 s[16:19], s[4:5], null
  35f8: s_load_dwordx4 s[8:11], s[4:5], 0x100
  3600: s_add_i32 s12, s3, 48
  3604: s_bfe_u32 s2, s2, 0x10006
  360c: s_waitcnt lgkmcnt(0)
  3610: s_buffer_load_dwordx4 s[20:23], s[16:19], s12
  3618: s_buffer_load_dwordx4 s[48:51], s[8:11], 0xdc
  3620: s_add_i32 s8, s3, 16
  3624: s_buffer_load_dwordx8 s[8:15], s[16:19], s8
  362c: s_waitcnt lgkmcnt(0)
  3630: v_add_f32_e32 v92, s22, v64
  3634: v_add_f32_e32 v94, s21, v63
  3638: v_add_f32_e32 v95, s23, v62
  363c: v_add_f32_e32 v92, s49, v92
  3640: v_add_f32_e32 v94, s48, v94
  3644: v_add_f32_e32 v95, s50, v95
  3648: v_mul_legacy_f32_e32 v96, s9, v92
  364c: v_mul_legacy_f32_e32 v97, s12, v92
  3650: v_mul_legacy_f32_e32 v92, s15, v92
  3654: s_add_i32 s9, s3, 0x64
  365c: v_fmac_f32_e32 v96, s8, v94
  3660: v_fmac_f32_e32 v97, s11, v94
  3664: v_fmac_f32_e32 v92, s14, v94
  3668: s_add_i32 s8, s3, 4
  366c: s_add_i32 s14, s3, 92
  3674: v_fmac_f32_e32 v96, s10, v95
  3678: v_fmac_f32_e32 v97, s13, v95
  367c: v_fmac_f32_e32 v92, s20, v95
  3680: s_buffer_load_dword s8, s[16:19], s8
  3688: s_buffer_load_dword s3, s[16:19], s14
  3690: v_mul_legacy_f32_e32 v94, v96, v96
  3694: s_buffer_load_dword s16, s[16:19], s9
  369c: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  36a4: s_mov_b32 s17, 0xc00000
  36ac: s_mov_b32 s19, 0
  36b0: v_fmac_f32_e32 v94, v97, v97
  36b4: v_fmac_f32_e32 v94, v92, v92
  36b8: v_rsq_f32_e32 v95, v94
  36bc: s_waitcnt lgkmcnt(0)
  36c0: s_lshl_b32 s8, s8, 5
  36c4: s_load_dwordx8 s[8:15], s[6:7], s8
  36cc: v_sqrt_f32_e32 v94, v94
  36d0: v_mul_legacy_f32_e64 v92, -v92, v95
  36d8: v_mul_legacy_f32_e64 v97, -v97, v95
  36e0: v_mul_legacy_f32_e64 v95, -v96, v95
  36e8: v_fma_f32 v94, s3, v94, -s16
  36f0: v_cubeid_f32 v96, v95, v97, v92
  36f8: v_cubema_f32 v98, v95, v97, v92
  3700: v_cubesc_f32 v99, v95, v97, v92
  3708: v_cubetc_f32 v92, v95, v97, v92
  3710: s_movk_i32 s16, 0x3092
  3714: v_cvt_u32_f32_e32 v96, v96
  3718: v_rcp_f32_e64 v98, |v98|
  3720: v_lshrrev_b32_e32 v95, s2, v96
  3724: v_cvt_f32_u32_e32 v95, v95
  3728: v_fma_f32 v92, v98, v92, 0.5
  3730: v_fma_f32 v96, v98, v99, 0.5
  3738: s_waitcnt lgkmcnt(0)
  373c: image_sample_c_lz v92, [v94,v96,v92,v95], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
L_3748:
  3748: v_nop
  374c: s_load_dwordx4 s[8:11], s[4:5], 0x140
  3754: s_add_i32 s3, s64, 96
  375c: s_waitcnt vmcnt(0)
  3760: v_add_f32_e32 v92, -1.0, v92
  3764: v_mul_legacy_f32_e32 v92, 0x3b808081, v92            ; 0x3b808081=0.003921569f
  376c: s_waitcnt lgkmcnt(0)
  3770: s_buffer_load_dword s2, s[8:11], s3
  3778: s_waitcnt lgkmcnt(0)
  377c: v_cvt_f32_ubyte3_e32 v94, s2
  3780: v_fma_f32 v92, v92, v94, 1.0
L_3788:
  3788: s_load_dwordx4 s[8:11], s[4:5], 0x140
  3790: v_add_f32_e32 v92, -1.0, v92
  3794: v_mov_b32_e32 v98, 0
  3798: v_mul_legacy_f32_e32 v92, 0x3b808081, v92            ; 0x3b808081=0.003921569f
  37a0: v_mov_b32_e32 v99, v98
  37a4: v_mov_b32_e32 v95, v98
  37a8: v_mov_b32_e32 v97, v98
  37ac: s_waitcnt lgkmcnt(0)
  37b0: s_buffer_load_dwordx2 s[2:3], s[8:11], s3
  37b8: s_waitcnt lgkmcnt(0)
  37bc: v_cvt_f32_ubyte3_e32 v94, s2
  37c0: s_mov_b32 s2, exec_lo
  37c4: v_fma_f32 v92, v92, v94, 1.0
  37cc: v_mov_b32_e32 v94, v98
  37d0: v_mul_legacy_f32_e32 v96, v92, v93
  37d4: v_mov_b32_e32 v92, v98
  37d8: v_cmpx_lg_f32_e32 0, v96
  37dc: s_cbranch_execz 0x428                                ; -> L_4880
  37e0: s_load_dwordx4 s[8:11], s[4:5], 0x140
  37e8: s_add_i32 s12, s64, 48
  37ec: s_mov_b32 s14, 0xffffff
  37f4: s_add_i32 s13, s64, 80
  37fc: v_mul_legacy_f32_e32 v95, v91, v105
  3800: v_fma_mix_f32 v94, s47, s47, 0 op_sel_hi:[1,1,0]
  3808: v_fmac_f32_e32 v95, v90, v106
  380c: v_fmac_f32_e32 v95, v89, v108
  3810: s_waitcnt lgkmcnt(0)
  3814: s_buffer_load_dwordx4 s[16:19], s[8:11], s12
  381c: s_waitcnt lgkmcnt(0)
  3820: s_and_b32 s12, s16, s14
  3824: v_cvt_f32_f16_e32 v100, s19
  3828: s_cmp_lg_u32 s12, 0
  382c: s_cselect_b32 s42, exec_lo, 0
  3830: s_add_i32 s15, s64, 76
  3838: s_buffer_load_dword s15, s[8:11], s15
  3840: s_waitcnt lgkmcnt(0)
  3844: s_and_b32 s58, s15, s14
  3848: s_add_i32 s14, s64, 64
  384c: s_cmp_lg_u32 s58, 0
  3850: s_cselect_b32 s41, exec_lo, 0
  3854: s_add_i32 s15, s64, 0x70
  385c: s_buffer_load_dwordx4 s[48:51], s[8:11], s15
  3864: s_buffer_load_dwordx4 s[20:23], s[8:11], s13
  386c: s_buffer_load_dwordx2 s[56:57], s[8:11], s14
  3874: s_bfe_u32 s8, s40, 0x40012
  387c: v_cvt_f32_ubyte0_e32 v93, s8
  3880: v_readfirstlane_b32 s59, v93
  3884: s_waitcnt lgkmcnt(0)
  3888: s_lshr_b32 s8, s50, 16
  388c: v_cvt_f32_f16_e32 v92, s50
  3890: v_cvt_f32_f16_e32 v93, s8
  3894: s_lshr_b32 s13, s51, 16
  3898: s_lshr_b32 s19, s49, 16
  389c: s_cmp_eq_u32 s45, 1
  38a0: s_cbranch_scc0 0x14b                                 ; -> L_3dd0
  38a4: s_nop 0
  38a8: s_load_dwordx4 s[8:11], s[4:5], 64
  38b0: s_lshl_b32 s14, s63, 3
  38b4: v_cvt_f32_ubyte3_e32 v107, s56
  38b8: v_fma_f32 v98, v79, v100, s18 clamp
  38c0: v_fma_f32 v100, v105, v95, -v91
  38c8: v_mul_legacy_f32_e32 v85, v105, v85
  38cc: v_fma_mix_f32 v103, -v95, 1.0, -s23 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  38d4: v_mul_legacy_f32_e32 v102, 0x3b808081, v107          ; 0x3b808081=0.003921569f
  38dc: v_fma_mix_f32 v97, s13, v79, 0 op_sel_hi:[1,0,0]
  38e4: v_fma_f32 v83, v106, -v83, -v85
  38ec: v_fma_f32 v99, v106, v95, -v90
  38f4: v_mul_legacy_f32_e32 v100, v100, v100
  38f8: v_max_f32_e32 v85, 0, v103
  38fc: v_fma_f32 v101, v108, v95, -v89
  3904: v_fmac_f32_e64 v83, -v108, v80 clamp
  390c: v_fma_f32 v97, -v97, v97, 1.0 clamp
  3914: v_fmac_f32_e32 v100, v99, v99
  3918: v_fma_mix_f32 v80, v85, s23, 0 op_sel_hi:[0,1,0] clamp
  3920: v_mul_legacy_f32_e32 v96, s22, v96
  3924: s_waitcnt lgkmcnt(0)
  3928: s_buffer_load_dword s8, s[8:11], s14
  3930: s_mov_b32 null, 0
  3934: v_readfirstlane_b32 s10, v102
  3938: v_mul_legacy_f32_e32 v85, v97, v97
  393c: v_fmac_f32_e32 v100, v101, v101
  3940: v_fma_f32 v97, v80, -2.0, 0x40400000                 ; 0x40400000=3f
  394c: v_mul_legacy_f32_e32 v80, v80, v80
  3950: v_fmac_f32_e32 v91, s10, v105
  3954: v_fmac_f32_e32 v90, s10, v106
  3958: v_fma_mix_f32 v104, s57, 1.0, -s57 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  3960: v_mul_legacy_f32_e32 v80, v80, v104
  3964: v_mul_legacy_f32_e32 v101, v91, v91
  3968: v_fma_mix_f32 v83, v83, s43, s43 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  3970: v_sqrt_f32_e32 v99, v100
  3974: v_fmac_f32_e32 v89, s10, v108
  3978: v_fma_mix_f32 v80, v80, v97, s57 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  3980: v_fmac_f32_e32 v101, v90, v90
  3984: v_fma_f32 v103, -v83, v83, 0x40400000                ; 0x40400000=3f
  3990: v_mul_legacy_f32_e32 v100, v83, v83
  3994: s_andn2_b32 vcc_lo, exec_lo, s42
  3998: s_waitcnt lgkmcnt(0)
  399c: v_cmp_ge_f32_e64 s8, s8, -v95
  39a4: v_fmac_f32_e32 v101, v89, v89
  39a8: v_fmac_f32_e64 v103, -v83, v83
  39b0: v_mul_legacy_f32_e32 v97, v100, v100
  39b4: v_mul_legacy_f32_e64 v80, v80, v99 clamp
  39bc: v_cndmask_b32_e64 v102, 0, 1.0, s8
  39c4: v_rsq_f32_e32 v100, v101
  39c8: v_mov_b32_e32 v99, 1.0
  39cc: v_fma_f32 v95, 0xbb808081, v107, -v95                ; 0xbb808081=-0.003921569f
  39d8: v_mul_legacy_f32_e32 v96, v96, v102
  39dc: v_fma_f32 v102, v83, -v83, v83
  39e4: v_mul_legacy_f32_e32 v85, v85, v96
  39e8: v_add_f32_e32 v96, v101, v94
  39ec: v_fmac_f32_e32 v102, v97, v103
  39f0: v_mul_legacy_f32_e32 v97, v80, v80
  39f4: v_fma_f32 v80, v80, -2.0, 0x40400000                 ; 0x40400000=3f
  3a00: v_mul_legacy_f32_e32 v85, v85, v98
  3a04: v_rcp_f32_e32 v96, v96
  3a08: v_mov_b32_e32 v98, v99
  3a0c: v_fma_f32 v80, -v97, v80, 1.0
  3a14: v_mul_legacy_f32_e32 v83, v85, v83
  3a18: v_mul_legacy_f32_e32 v85, v91, v100
  3a1c: v_mov_b32_e32 v97, v99
  3a20: v_mul_legacy_f32_e32 v83, v83, v102
  3a24: v_mul_legacy_f32_e32 v94, v94, v96
  3a28: v_mul_legacy_f32_e32 v96, v83, v80
  3a2c: v_mul_legacy_f32_e32 v83, v90, v100
  3a30: v_mul_legacy_f32_e32 v80, v89, v100
  3a34: v_mul_legacy_f32_e32 v94, v96, v94
  3a38: s_cbranch_vccnz 0xbb                                 ; -> L_3d28
  3a3c: s_nop 0
  3a40: v_sub_f32_e32 v84, s53, v84
  3a44: v_sub_f32_e32 v88, s53, v88
  3a48: v_sub_f32_e32 v81, s52, v81
  3a4c: v_sub_f32_e32 v86, s52, v86
  3a50: v_sub_f32_e32 v82, s54, v82
  3a54: v_mul_legacy_f32_e32 v96, s84, v84
  3a58: v_mul_legacy_f32_e32 v97, s84, v88
  3a5c: v_mul_legacy_f32_e32 v98, v109, v84
  3a60: v_mul_legacy_f32_e32 v99, v109, v88
  3a64: v_sub_f32_e32 v87, s54, v87
  3a68: v_fmac_f32_e32 v96, s85, v81
  3a6c: v_fmac_f32_e32 v97, s85, v86
  3a70: v_mul_legacy_f32_e32 v84, v105, v84
  3a74: v_fmac_f32_e32 v98, v110, v81
  3a78: v_fmac_f32_e32 v99, v110, v86
  3a7c: v_mul_legacy_f32_e32 v88, v105, v88
  3a80: v_fmac_f32_e32 v96, s83, v82
  3a84: v_fmac_f32_e32 v97, s83, v87
  3a88: v_fmac_f32_e32 v84, v106, v81
  3a8c: v_fmac_f32_e32 v98, v111, v82
  3a90: v_fmac_f32_e32 v88, v106, v86
  3a94: v_fmac_f32_e32 v99, v111, v87
  3a98: v_sub_f32_e32 v81, v96, v97
  3a9c: v_mul_legacy_f32_e32 v86, 0x3e800000, v34            ; 0x3e800000=0.25f
  3aa4: v_fmac_f32_e32 v84, v108, v82
  3aa8: v_fmac_f32_e32 v88, v108, v87
  3aac: v_sub_f32_e32 v82, v99, v98
  3ab0: v_add_f32_e32 v101, 1.0, v34
  3ab4: v_fma_f32 v87, v86, v81, -v96
  3abc: v_add_f32_e32 v103, 2.0, v34
  3ac0: v_sub_f32_e32 v88, v88, v84
  3ac4: v_fma_f32 v97, v86, v82, v98
  3acc: v_mul_legacy_f32_e32 v101, 0x3e800000, v101          ; 0x3e800000=0.25f
  3ad4: v_mul_legacy_f32_e32 v99, v87, v87
  3ad8: v_fma_mix_f32 v100, s48, 0.5, 0 op_sel_hi:[1,0,0]
  3ae0: v_fma_f32 v86, v86, v88, v84
  3ae8: v_add_f32_e32 v104, 0x40400000, v34                  ; 0x40400000=3f
  3af0: v_fma_f32 v105, v101, v81, -v96
  3af8: v_fmac_f32_e32 v99, v97, v97
  3afc: v_readfirstlane_b32 s16, v100
  3b00: v_fma_f32 v100, v101, v82, v98
  3b08: v_mul_legacy_f32_e32 v103, 0x3e800000, v103          ; 0x3e800000=0.25f
  3b10: v_mul_legacy_f32_e32 v106, v105, v105
  3b14: v_fmac_f32_e32 v99, v86, v86
  3b18: v_mul_legacy_f32_e32 v102, 0x3e800000, v104          ; 0x3e800000=0.25f
  3b20: v_fma_f32 v101, v101, v88, v84
  3b28: v_fma_f32 v107, v103, v81, -v96
  3b30: v_fmac_f32_e32 v106, v100, v100
  3b34: v_rsq_f32_e32 v99, v99
  3b38: v_fma_f32 v104, v103, v82, v98
  3b40: v_fmac_f32_e32 v98, v102, v82
  3b44: v_fma_f32 v81, v102, v81, -v96
  3b4c: v_fmac_f32_e32 v106, v101, v101
  3b50: v_fma_f32 v103, v103, v88, v84
  3b58: s_lshl_b32 s8, s12, 5
  3b5c: v_fmac_f32_e32 v84, v102, v88
  3b60: s_load_dwordx8 s[8:15], s[6:7], s8
  3b68: v_rsq_f32_e32 v96, v106
  3b6c: v_mul_legacy_f32_e32 v86, v86, v99
  3b70: v_mul_legacy_f32_e32 v87, v87, v99
  3b74: v_mul_legacy_f32_e32 v97, v97, v99
  3b78: v_mul_legacy_f32_e32 v99, v81, v81
  3b7c: v_fma_mix_f32 v108, s48, 0.5, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  3b84: v_fma_mix_f32 v82, v86, s46, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  3b8c: v_mul_legacy_f32_e32 v86, v107, v107
  3b90: v_fma_mix_f32 v88, v97, s46, 0 op_sel_hi:[0,1,0]
  3b98: v_fmac_f32_e32 v99, v98, v98
  3b9c: v_fma_mix_f32 v87, v87, s46, 0 op_sel_hi:[0,1,0]
  3ba4: v_rcp_f32_e32 v82, v82
  3ba8: v_fmac_f32_e32 v86, v104, v104
  3bac: v_mul_legacy_f32_e32 v97, v101, v96
  3bb0: v_fmac_f32_e32 v99, v84, v84
  3bb4: s_movk_i32 s52, 0x1b6
  3bb8: v_fmac_f32_e32 v86, v103, v103
  3bbc: s_mov_b32 s53, 0xc00000
  3bc4: v_rsq_f32_e32 v99, v99
  3bc8: s_mov_b32 s54, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3bd0: v_mul_legacy_f32_e32 v88, v88, v82
  3bd4: v_mul_legacy_f32_e32 v82, v87, v82
  3bd8: s_mov_b32 s55, 0
  3bdc: v_rsq_f32_e32 v101, v86
  3be0: v_fma_mix_f32 v86, v97, s46, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  3be8: v_fma_f32 v87, s16, v88, 0.5
  3bf0: v_mul_legacy_f32_e32 v88, v100, v96
  3bf4: v_fma_f32 v82, v108, v82, 0.5
  3bfc: v_mul_legacy_f32_e32 v96, v105, v96
  3c00: v_rcp_f32_e32 v97, v86
  3c04: v_mul_legacy_f32_e32 v84, v84, v99
  3c08: v_fma_mix_f32 v102, v88, s46, 0 op_sel_hi:[0,1,0]
  3c10: s_waitcnt lgkmcnt(0)
  3c14: image_sample_lz v[86:88], [v87,v82], s[8:15], s[52:55] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3c20: v_mul_legacy_f32_e32 v100, v103, v101
  3c24: v_fma_mix_f32 v82, v96, s46, 0 op_sel_hi:[0,1,0]
  3c2c: v_fma_mix_f32 v84, v84, s46, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  3c34: v_mul_legacy_f32_e32 v81, v81, v99
  3c38: v_mul_legacy_f32_e32 v98, v98, v99
  3c3c: v_fma_mix_f32 v96, v100, s46, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  3c44: v_mul_legacy_f32_e32 v100, v102, v97
  3c48: v_mul_legacy_f32_e32 v102, v104, v101
  3c4c: v_mul_legacy_f32_e32 v101, v107, v101
  3c50: v_mul_legacy_f32_e32 v82, v82, v97
  3c54: v_rcp_f32_e32 v96, v96
  3c58: v_fma_f32 v97, s16, v100, 0.5
  3c60: v_fma_mix_f32 v100, v102, s46, 0 op_sel_hi:[0,1,0]
  3c68: v_fma_mix_f32 v101, v101, s46, 0 op_sel_hi:[0,1,0]
  3c70: v_fma_f32 v82, v108, v82, 0.5
  3c78: v_rcp_f32_e32 v84, v84
  3c7c: v_fma_mix_f32 v81, v81, s46, 0 op_sel_hi:[0,1,0]
  3c84: v_mul_legacy_f32_e32 v99, v100, v96
  3c88: v_mul_legacy_f32_e32 v100, v101, v96
  3c8c: v_fma_mix_f32 v101, v98, s46, 0 op_sel_hi:[0,1,0]
  3c94: image_sample_lz v[96:98], [v97,v82], s[8:15], s[52:55] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3ca0: v_mul_legacy_f32_e32 v81, v81, v84
  3ca4: v_fma_f32 v82, s16, v99, 0.5
  3cac: v_mul_legacy_f32_e32 v102, v101, v84
  3cb0: v_fma_f32 v99, v108, v100, 0.5
  3cb8: v_fma_f32 v81, v108, v81, 0.5
  3cc0: image_sample_lz v[99:101], [v82,v99], s[8:15], s[52:55] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3ccc: v_fma_f32 v82, s16, v102, 0.5
  3cd4: image_sample_lz v[102:104], [v82,v81], s[8:15], s[52:55] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3ce0: s_waitcnt vmcnt(2)
  3ce4: v_add_f32_e32 v81, v96, v86
  3ce8: v_add_f32_e32 v82, v97, v87
  3cec: v_add_f32_e32 v84, v98, v88
  3cf0: s_waitcnt vmcnt(1)
  3cf4: v_add_f32_e32 v81, v99, v81
  3cf8: v_add_f32_e32 v82, v100, v82
  3cfc: v_add_f32_e32 v84, v101, v84
  3d00: s_waitcnt vmcnt(0)
  3d04: v_add_f32_e32 v81, v102, v81
  3d08: v_add_f32_e32 v82, v103, v82
  3d0c: v_add_f32_e32 v84, v104, v84
  3d10: v_mul_legacy_f32_e32 v97, 0x3e800000, v81            ; 0x3e800000=0.25f
  3d18: v_mul_legacy_f32_e32 v98, 0x3e800000, v82            ; 0x3e800000=0.25f
  3d20: v_mul_legacy_f32_e32 v99, 0x3e800000, v84            ; 0x3e800000=0.25f
L_3d28:
  3d28: v_mov_b32_e32 v88, 1.0
  3d2c: s_andn2_b32 vcc_lo, exec_lo, s41
  3d30: v_mov_b32_e32 v87, v88
  3d34: v_mov_b32_e32 v86, v88
  3d38: s_cbranch_vccnz 0x279                                ; -> L_4720
  3d3c: s_nop 0
  3d40: v_mul_legacy_f32_e32 v81, v91, v109
  3d44: v_mul_legacy_f32_e32 v82, s84, v91
  3d48: s_lshl_b32 s8, s58, 5
  3d4c: v_add_f32_e32 v84, 1.0, v95
  3d50: s_load_dwordx8 s[8:15], s[6:7], s8
  3d58: v_fma_f32 v81, -v90, v110, -v81
  3d60: v_fma_f32 v82, -v90, s85, -v82
  3d68: v_fma_mix_f32 v86, s20, v95, 0 op_sel_hi:[1,0,0] clamp
  3d70: v_rcp_f32_e32 v84, v84
  3d74: s_mov_b32 s46, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3d7c: v_fmac_f32_e64 v81, -v89, v111
  3d84: v_fmac_f32_e64 v82, -v89, s83
  3d8c: v_mul_legacy_f32_e32 v86, s59, v86
  3d90: s_mov_b32 s45, 0xc00000
  3d98: s_movk_i32 s44, 0x92
  3d9c: v_fma_mix_f32 v81, v81, s49, 0 op_sel_hi:[0,1,0]
  3da4: v_fma_mix_f32 v82, v82, s19, 0 op_sel_hi:[0,1,0]
  3dac: s_mov_b32 s47, 0
  3db0: v_fmac_f32_e32 v92, v81, v84
  3db4: v_fmac_f32_e64 v93, -v82, v84
  3dbc: s_waitcnt lgkmcnt(0)
  3dc0: image_sample_l v[86:88], [v92,v93,v86], s[8:15], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3dcc: s_branch 0x254                                       ; -> L_4720
L_3dd0:
  3dd0: s_cmp_eq_u32 s45, 0
  3dd4: s_cbranch_scc1 74                                    ; -> L_3f00
  3dd8: s_cmp_eq_u32 s45, 2
  3ddc: s_cbranch_scc0 0xa8                                  ; -> L_4080
  3de0: v_mul_legacy_f32_e32 v79, 0.5, v107
  3de4: v_fma_mix_f32 v80, s44, v105, 0 op_sel_hi:[1,0,0]
  3dec: v_fma_mix_f32 v83, s44, v108, 0 op_sel_hi:[1,0,0]
  3df4: v_mul_legacy_f32_e32 v92, s22, v96
  3df8: v_fma_f32 v82, v105, -v79, s53
  3e00: v_fma_f32 v81, v106, -v79, s52
  3e08: v_fma_f32 v84, v108, -v79, s54
  3e10: v_fma_mix_f32 v79, s44, v106, 0 op_sel_hi:[1,0,0]
  3e18: v_sub_f32_e32 v86, v64, v82
  3e1c: v_sub_f32_e32 v85, v63, v81
  3e20: v_sub_f32_e32 v87, v62, v84
  3e24: v_mul_legacy_f32_e32 v86, v86, v80
  3e28: v_fmac_f32_e32 v86, v85, v79
  3e2c: v_mul_legacy_f32_e32 v85, v80, v80
  3e30: v_fmac_f32_e32 v86, v87, v83
  3e34: v_fmac_f32_e32 v85, v79, v79
  3e38: v_fmac_f32_e32 v85, v83, v83
  3e3c: v_rcp_f32_e32 v85, v85
  3e40: v_mul_legacy_f32_e64 v85, v86, v85 clamp
  3e48: v_fmac_f32_e32 v82, v85, v80
  3e4c: v_fmac_f32_e32 v81, v85, v79
  3e50: v_fmac_f32_e32 v84, v85, v83
  3e54: v_sub_f32_e32 v87, v82, v64
  3e58: v_sub_f32_e32 v86, v81, v63
  3e5c: v_sub_f32_e32 v88, v84, v62
  3e60: v_sub_f32_e32 v82, s53, v82
  3e64: v_sub_f32_e32 v81, s52, v81
  3e68: v_mul_legacy_f32_e32 v79, v87, v87
  3e6c: v_sub_f32_e32 v84, s54, v84
  3e70: v_fmac_f32_e32 v79, v86, v86
  3e74: v_fmac_f32_e32 v79, v88, v88
  3e78: v_fma_mix_f32 v90, v79, s13, 0 op_sel_hi:[0,1,0]
  3e80: v_rcp_f32_e32 v89, v79
  3e84: v_fma_f32 v91, v100, v79, s18 clamp
  3e8c: v_fma_f32 v90, -v90, v90, 1.0 clamp
  3e94: v_rsq_f32_e32 v80, v79
  3e98: v_mul_legacy_f32_e32 v90, v90, v90
  3e9c: v_mul_legacy_f32_e32 v89, v94, v89
  3ea0: v_mul_legacy_f32_e32 v90, v90, v92
  3ea4: v_mul_legacy_f32_e32 v85, v87, v80
  3ea8: v_mul_legacy_f32_e32 v83, v86, v80
  3eac: v_mul_legacy_f32_e32 v80, v88, v80
  3eb0: v_mul_legacy_f32_e32 v90, v90, v91
  3eb4: v_mul_legacy_f32_e32 v94, v90, v89
  3eb8: v_cvt_f32_ubyte3_e32 v89, s16
  3ebc: v_mul_legacy_f32_e32 v89, 0x3b808081, v89            ; 0x3b808081=0.003921569f
  3ec4: v_fmac_f32_e32 v87, v89, v82
  3ec8: v_fmac_f32_e32 v86, v89, v81
  3ecc: v_fmac_f32_e32 v88, v89, v84
  3ed0: v_mul_legacy_f32_e32 v81, v109, v87
  3ed4: v_mul_legacy_f32_e32 v82, s84, v87
  3ed8: v_mul_legacy_f32_e32 v84, v105, v87
  3edc: v_fmac_f32_e32 v81, v110, v86
  3ee0: v_fmac_f32_e32 v82, s85, v86
  3ee4: v_fmac_f32_e32 v84, v106, v86
  3ee8: v_fmac_f32_e32 v81, v111, v88
  3eec: v_fma_f32 v82, -s83, v88, -v82
  3ef4: v_fmac_f32_e32 v84, v108, v88
  3ef8: s_branch 25                                          ; -> L_3f60
  3efc: s_nop 0
L_3f00:
  3f00: v_fma_mix_f32 v81, s13, v79, 0 op_sel_hi:[1,0,0]
  3f08: v_mul_legacy_f32_e32 v86, v96, v94
  3f0c: v_rcp_f32_e32 v82, v79
  3f10: v_fma_f32 v84, v79, v100, s18 clamp
  3f18: v_fma_f32 v81, -v81, v81, 1.0 clamp
  3f20: v_mul_legacy_f32_e32 v86, s22, v86
  3f24: v_mul_legacy_f32_e32 v81, v81, v81
  3f28: v_mul_legacy_f32_e32 v81, v81, v86
  3f2c: v_mul_legacy_f32_e32 v81, v81, v84
  3f30: v_mul_legacy_f32_e32 v84, v105, v85
  3f34: v_mul_legacy_f32_e32 v94, v81, v82
  3f38: v_mul_legacy_f32_e32 v81, v109, v85
  3f3c: v_mul_legacy_f32_e32 v82, s84, v85
  3f40: v_fmac_f32_e32 v84, v106, v83
  3f44: v_fmac_f32_e32 v81, v110, v83
  3f48: v_fmac_f32_e32 v82, s85, v83
  3f4c: v_fmac_f32_e32 v84, v108, v80
  3f50: v_fmac_f32_e32 v81, v111, v80
  3f54: v_fma_f32 v82, -s83, v80, -v82
  3f5c: s_nop 0
L_3f60:
  3f60: v_mov_b32_e32 v99, 1.0
  3f64: s_andn2_b32 vcc_lo, exec_lo, s42
  3f68: v_mov_b32_e32 v98, v99
  3f6c: v_mov_b32_e32 v97, v99
  3f70: s_cbranch_vccnz 29                                   ; -> L_3fe8
  3f74: s_nop 0
  3f78: s_lshl_b32 s8, s12, 5
  3f7c: v_cubema_f32 v86, v81, v82, v84
  3f84: s_load_dwordx8 s[8:15], s[6:7], s8
  3f8c: v_cubesc_f32 v87, v81, v82, v84
  3f94: v_mov_b32_e32 v88, 0x3fc00000                        ; 0x3fc00000=1.5f
  3f9c: v_cubetc_f32 v89, v81, v82, v84
  3fa4: v_rcp_f32_e64 v86, |v86|
  3fac: v_cubeid_f32 v90, v81, v82, v84
  3fb4: s_movk_i32 s44, 0x92
  3fb8: s_mov_b32 s45, 0xc00000
  3fc0: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3fc8: s_mov_b32 s47, 0
  3fcc: v_mad_f32 v87, v87, v86, v88
  3fd4: v_mac_f32_e32 v88, v89, v86
  3fd8: s_waitcnt lgkmcnt(0)
  3fdc: image_sample_lz v[97:99], [v87,v88,v90], s[8:15], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_3fe8:
  3fe8: v_mov_b32_e32 v88, 1.0
  3fec: s_andn2_b32 vcc_lo, exec_lo, s41
  3ff0: v_mov_b32_e32 v87, v88
  3ff4: v_mov_b32_e32 v86, v88
  3ff8: s_cbranch_vccnz 0x1c9                                ; -> L_4720
  3ffc: s_nop 0
  4000: s_lshl_b32 s8, s58, 5
  4004: v_cubema_f32 v86, v81, v82, v84
  400c: s_load_dwordx8 s[8:15], s[6:7], s8
  4014: v_cubesc_f32 v87, v81, v82, v84
  401c: v_cubetc_f32 v89, v81, v82, v84
  4024: v_mov_b32_e32 v88, 0x3fc00000                        ; 0x3fc00000=1.5f
  402c: v_rcp_f32_e64 v86, |v86|
  4034: v_cubeid_f32 v81, v81, v82, v84
  403c: v_mul_legacy_f32_e64 v90, 0x42200000, s55            ; 0x42200000=40f
  4048: s_mov_b32 s44, 0
  404c: s_mov_b32 s45, 0xc00000
  4054: s_mov_b32 s46, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  405c: s_mov_b32 s47, 0
  4060: v_mad_f32 v82, v87, v86, v88
  4068: v_mac_f32_e32 v88, v89, v86
  406c: s_waitcnt lgkmcnt(0)
  4070: image_sample_l v[86:88], [v82,v88,v81,v90], s[8:15], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  407c: s_branch 0x1a8                                       ; -> L_4720
L_4080:
  4080: v_mov_b32_e32 v88, 1.0
  4084: v_mov_b32_e32 v94, 0
  4088: s_mov_b32 s16, exec_lo
  408c: v_mov_b32_e32 v87, v88
  4090: v_mov_b32_e32 v86, v88
  4094: v_mov_b32_e32 v99, v88
  4098: v_mov_b32_e32 v98, v88
  409c: v_mov_b32_e32 v97, v88
  40a0: v_cmpx_gt_f32_e32 0x80000000, v95                    ; 0x80000000=-0f
  40a8: s_cbranch_execz 0x19b                                ; -> L_4718
  40ac: s_nop 0
  40b0: v_fma_mix_f32 v81, s13, v79, 0 op_sel_hi:[1,0,0]
  40b8: v_mul_legacy_f32_e32 v82, v91, v109
  40bc: v_fma_f32 v102, s55, -s84, v91
  40c4: v_fma_f32 v101, s55, -s85, v90
  40cc: v_fma_f32 v103, s55, -s83, v89
  40d4: v_fma_f32 v84, -v81, v81, 1.0 clamp
  40dc: v_mul_legacy_f32_e32 v81, s84, v91
  40e0: v_fma_f32 v82, -v90, v110, -v82
  40e8: v_fma_f32 v104, s85, s55, v90
  40f0: v_fma_f32 v105, s84, s55, v91
  40f8: v_fma_f32 v106, s83, s55, v89
  4100: v_fma_f32 v81, -v90, s85, -v81
  4108: v_fmac_f32_e64 v82, -v89, v111
  4110: v_fmac_f32_e64 v102, -v109, v107
  4118: v_fmac_f32_e64 v101, -v110, v107
  4120: v_fmac_f32_e64 v103, -v111, v107
  4128: v_fmac_f32_e64 v81, -v89, s83
  4130: v_fma_f32 v94, -v82, v109, -v91
  4138: v_fma_f32 v88, -v82, v110, -v90
  4140: v_fma_f32 v97, -v82, v111, -v89
  4148: v_fmac_f32_e32 v104, v110, v107
  414c: v_cmp_le_f32_e32 vcc_lo, 0, v81
  4150: v_fma_f32 v98, -v81, s84, -v91
  4158: v_fma_f32 v99, -v81, s83, -v89
  4160: v_fmac_f32_e32 v105, v109, v107
  4164: v_fmac_f32_e32 v106, v111, v107
  4168: v_cndmask_b32_e64 v87, -s55, s55, vcc_lo
  4170: v_fma_f32 v86, v79, v100, s18 clamp
  4178: v_fma_mix_f32 v100, v111, s44, 0 op_sel_hi:[0,1,0]
  4180: s_lshr_b32 s23, s20, 16
  4184: v_fmac_f32_e64 v94, -v87, s84
  418c: v_fmac_f32_e64 v88, -v87, s85
  4194: v_fmac_f32_e64 v97, -v87, s83
  419c: v_fma_f32 v108, s83, s55, -v100
  41a4: v_mul_legacy_f32_e32 v87, v94, v94
  41a8: v_add_f32_e32 v100, v108, v89
  41ac: v_sub_f32_e32 v89, v89, v108
  41b0: v_fmac_f32_e32 v87, v88, v88
  41b4: v_fmac_f32_e32 v87, v97, v97
  41b8: v_rsq_f32_e32 v87, v87
  41bc: v_mul_legacy_f32_e32 v94, v87, v94
  41c0: v_mul_legacy_f32_e32 v88, v87, v88
  41c4: v_mul_legacy_f32_e32 v87, v87, v97
  41c8: v_fma_f32 v97, -v81, s85, -v90
  41d0: v_mul_legacy_f32_e32 v94, s84, v94
  41d4: v_fmac_f32_e32 v94, s85, v88
  41d8: v_mov_b32_e32 v88, 0x40400000                        ; 0x40400000=3f
  41e0: v_fmac_f32_e32 v94, s83, v87
  41e4: v_cndmask_b32_e64 v87, v94, -v94, vcc_lo
  41ec: v_cmp_le_f32_e32 vcc_lo, 0, v82
  41f0: v_fma_mix_f32 v87, v87, s43, s43 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  41f8: v_cndmask_b32_e64 v94, -v107, v107, vcc_lo
  4200: v_mul_legacy_f32_e32 v107, v102, v102
  4204: v_mac_f32_e32 v88, -2.0, v87
  4208: v_fmac_f32_e64 v98, -v94, v109
  4210: v_fmac_f32_e64 v97, -v94, v110
  4218: v_fmac_f32_e64 v99, -v94, v111
  4220: v_fmac_f32_e32 v107, v101, v101
  4224: v_mul_f32_e32 v84, v84, v87
  4228: v_mul_legacy_f32_e32 v94, v98, v98
  422c: v_mul_legacy_f32_e32 v87, s22, v96
  4230: v_fmac_f32_e32 v107, v103, v103
  4234: v_fmac_f32_e32 v94, v97, v97
  4238: v_mul_legacy_f32_e32 v86, v87, v86
  423c: v_rsq_f32_e32 v107, v107
  4240: v_fmac_f32_e32 v94, v99, v99
  4244: v_mul_legacy_f32_e32 v86, v86, v88
  4248: v_rsq_f32_e32 v94, v94
  424c: v_mul_legacy_f32_e32 v101, v107, v101
  4250: v_mul_legacy_f32_e32 v102, v107, v102
  4254: v_mul_legacy_f32_e32 v103, v107, v103
  4258: v_mul_legacy_f32_e32 v98, v94, v98
  425c: v_mul_legacy_f32_e32 v97, v94, v97
  4260: v_mul_legacy_f32_e32 v94, v94, v99
  4264: v_fma_mix_f32 v99, v109, s44, 0 op_sel_hi:[0,1,0]
  426c: v_mul_legacy_f32_e32 v98, v98, v109
  4270: v_fmac_f32_e32 v98, v97, v110
  4274: v_fmac_f32_e32 v98, v94, v111
  4278: v_cndmask_b32_e64 v94, v98, -v98, vcc_lo
  4280: v_fma_mix_f32 v98, v110, s44, 0 op_sel_hi:[0,1,0]
  4288: v_fma_mix_f32 v94, v94, s46, s46 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  4290: v_fma_f32 v98, s85, s55, -v98
  4298: v_mul_f32_e32 v84, v84, v94
  429c: v_readfirstlane_b32 s8, v98
  42a0: v_fma_f32 v98, s84, s55, -v99
  42a8: v_fma_f32 v97, v94, -2.0, 0x40400000                 ; 0x40400000=3f
  42b4: v_mul_f32_e32 v84, v84, v84
  42b8: v_readfirstlane_b32 s9, v98
  42bc: v_add_f32_e32 v98, s8, v90
  42c0: v_subrev_f32_e32 v90, s8, v90
  42c4: s_mov_b32 s8, 0x3c9f7a3d                             ; 0x3c9f7a3d=0.01946747f
  42cc: v_mul_legacy_f32_e32 v86, v86, v97
  42d0: v_add_f32_e32 v99, s9, v91
  42d4: v_subrev_f32_e32 v91, s9, v91
  42d8: v_mul_legacy_f32_e32 v84, v86, v84
  42dc: v_mul_legacy_f32_e32 v107, v99, v99
  42e0: v_fmac_f32_e32 v107, v98, v98
  42e4: v_fmac_f32_e32 v107, v100, v100
  42e8: v_rsq_f32_e32 v107, v107
  42ec: v_mul_legacy_f32_e32 v98, v107, v98
  42f0: v_mul_legacy_f32_e32 v100, v107, v100
  42f4: v_mul_legacy_f32_e32 v99, v107, v99
  42f8: v_mul_legacy_f32_e32 v107, v105, v105
  42fc: v_mul_legacy_f32_e32 v109, v98, v102
  4300: v_mul_legacy_f32_e32 v108, v100, v101
  4304: v_fmac_f32_e32 v107, v104, v104
  4308: v_fma_f32 v109, v99, v101, -v109
  4310: v_fma_f32 v108, v98, v103, -v108
  4318: v_fmac_f32_e32 v107, v106, v106
  431c: v_mul_legacy_f32_e32 v110, v108, v108
  4320: v_rsq_f32_e32 v107, v107
  4324: v_mul_legacy_f32_e32 v106, v107, v106
  4328: v_mul_legacy_f32_e32 v104, v107, v104
  432c: v_mul_legacy_f32_e32 v105, v107, v105
  4330: v_mul_legacy_f32_e32 v107, v91, v91
  4334: v_mul_legacy_f32_e32 v111, v106, v98
  4338: v_fmac_f32_e32 v107, v90, v90
  433c: v_fmac_f32_e32 v107, v89, v89
  4340: v_rsq_f32_e32 v107, v107
  4344: v_mul_legacy_f32_e32 v90, v107, v90
  4348: v_mul_legacy_f32_e32 v91, v107, v91
  434c: v_mul_legacy_f32_e32 v89, v107, v89
  4350: v_mul_legacy_f32_e32 v107, v99, v103
  4354: v_fma_f32 v107, v100, v102, -v107
  435c: v_fmac_f32_e32 v110, v107, v107
  4360: v_fmac_f32_e32 v110, v109, v109
  4364: v_rsq_f32_e32 v110, v110
  4368: v_mul_legacy_f32_e32 v107, v110, v107
  436c: v_mul_legacy_f32_e32 v108, v110, v108
  4370: v_mul_legacy_f32_e32 v109, v110, v109
  4374: v_mul_legacy_f32_e32 v110, v105, v100
  4378: v_fma_f32 v100, v104, v100, -v111
  4380: v_mul_legacy_f32_e32 v111, v89, v104
  4384: v_fma_f32 v110, v106, v99, -v110
  438c: v_mul_legacy_f32_e32 v99, v104, v99
  4390: v_fma_f32 v98, v105, v98, -v99
  4398: v_mul_legacy_f32_e32 v99, v100, v100
  439c: v_fmac_f32_e32 v99, v110, v110
  43a0: v_fmac_f32_e32 v99, v98, v98
  43a4: v_rsq_f32_e32 v99, v99
  43a8: v_mul_legacy_f32_e32 v110, v99, v110
  43ac: v_mul_legacy_f32_e32 v100, v99, v100
  43b0: v_mul_legacy_f32_e32 v98, v99, v98
  43b4: v_mul_legacy_f32_e32 v99, v91, v106
  43b8: v_fma_f32 v106, v90, v106, -v111
  43c0: v_fma_f32 v99, v89, v105, -v99
  43c8: v_mul_legacy_f32_e32 v105, v90, v105
  43cc: v_fma_f32 v104, v91, v104, -v105
  43d4: v_mul_legacy_f32_e32 v105, v106, v106
  43d8: v_fmac_f32_e32 v105, v99, v99
  43dc: v_fmac_f32_e32 v105, v104, v104
  43e0: v_rsq_f32_e32 v105, v105
  43e4: v_mul_legacy_f32_e32 v99, v105, v99
  43e8: v_mul_legacy_f32_e32 v106, v105, v106
  43ec: v_mul_legacy_f32_e32 v104, v105, v104
  43f0: v_mul_legacy_f32_e32 v105, v89, v102
  43f4: v_fma_f32 v105, v91, v103, -v105
  43fc: v_mul_legacy_f32_e32 v103, v90, v103
  4400: v_mul_legacy_f32_e32 v91, v91, v101
  4404: v_fma_f32 v89, v89, v101, -v103
  440c: v_fma_f32 v90, v90, v102, -v91
  4414: v_mul_legacy_f32_e32 v91, v89, v89
  4418: v_fmac_f32_e32 v91, v105, v105
  441c: v_fmac_f32_e32 v91, v90, v90
  4420: v_rsq_f32_e32 v91, v91
  4424: v_mul_legacy_f32_e32 v101, v91, v105
  4428: v_mul_legacy_f32_e32 v89, v91, v89
  442c: v_mul_legacy_f32_e32 v90, v91, v90
  4430: v_mul_legacy_f32_e32 v91, v108, v100
  4434: v_mul_legacy_f32_e32 v100, v100, v106
  4438: v_fmac_f32_e32 v91, v107, v110
  443c: v_fmac_f32_e32 v100, v110, v99
  4440: v_fmac_f32_e32 v91, v109, v98
  4444: v_fmac_f32_e32 v100, v98, v104
  4448: v_fma_f32 v103, 0xbb8edf71, |v91|, s8                ; 0xbb8edf71=-0.004360132f
  4454: v_sub_f32_e64 v102, 1.0, |v91|
  445c: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v91             ; 0x80000000=-0f
  4464: v_sub_f32_e64 v98, 1.0, |v100|
  446c: v_fma_f32 v103, v103, |v91|, 0xbd38da84              ; 0xbd38da84=-0.04513027f
  4478: v_sqrt_f32_e32 v102, v102
  447c: v_fma_f32 v103, v103, |v91|, 0x3db42b3c              ; 0x3db42b3c=0.08797309f
  4488: v_sqrt_f32_e32 v98, v98
  448c: v_fma_f32 v103, v103, |v91|, 0xbe5bae85              ; 0xbe5bae85=-0.2145329f
  4498: v_fma_f32 v103, v103, |v91|, 0x3fc90fdb              ; 0x3fc90fdb=1.570796f
  44a4: v_mul_legacy_f32_e32 v105, v103, v102
  44a8: v_fma_f32 v91, -v103, v102, 0x40490fdb               ; 0x40490fdb=3.141593f
  44b4: v_fma_f32 v102, 0xbb8edf71, |v100|, s8               ; 0xbb8edf71=-0.004360132f
  44c0: v_cndmask_b32_e32 v91, v91, v105, vcc_lo
  44c4: v_fma_f32 v102, v102, |v100|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  44d0: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v100            ; 0x80000000=-0f
  44d8: v_fma_f32 v102, v102, |v100|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  44e4: v_fma_f32 v102, v102, |v100|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  44f0: v_fma_f32 v102, v102, |v100|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  44fc: v_mul_legacy_f32_e32 v100, v106, v89
  4500: v_mul_legacy_f32_e32 v89, v89, v108
  4504: v_mul_legacy_f32_e32 v103, v102, v98
  4508: v_fmac_f32_e32 v100, v99, v101
  450c: v_fma_f32 v98, -v102, v98, 0x40490fdb                ; 0x40490fdb=3.141593f
  4518: v_fmac_f32_e32 v89, v101, v107
  451c: v_fmac_f32_e32 v100, v104, v90
  4520: v_cndmask_b32_e32 v98, v98, v103, vcc_lo
  4524: v_fmac_f32_e32 v89, v90, v109
  4528: v_fma_f32 v102, 0xbb8edf71, |v100|, s8               ; 0xbb8edf71=-0.004360132f
  4534: v_sub_f32_e64 v99, 1.0, |v100|
  453c: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v100            ; 0x80000000=-0f
  4544: v_sub_f32_e64 v90, 1.0, |v89|
  454c: v_fma_f32 v102, v102, |v100|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  4558: v_sqrt_f32_e32 v99, v99
  455c: v_fma_f32 v102, v102, |v100|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  4568: v_sqrt_f32_e32 v90, v90
  456c: v_fma_f32 v102, v102, |v100|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  4578: v_fma_f32 v102, v102, |v100|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  4584: v_fma_f32 v100, 0xbb8edf71, |v89|, s8                ; 0xbb8edf71=-0.004360132f
  4590: v_mul_legacy_f32_e32 v103, v102, v99
  4594: v_fma_f32 v100, v100, |v89|, 0xbd38da84              ; 0xbd38da84=-0.04513027f
  45a0: v_fma_f32 v99, -v102, v99, 0x40490fdb                ; 0x40490fdb=3.141593f
  45ac: v_fma_f32 v100, v100, |v89|, 0x3db42b3c              ; 0x3db42b3c=0.08797309f
  45b8: v_cndmask_b32_e32 v99, v99, v103, vcc_lo
  45bc: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v89             ; 0x80000000=-0f
  45c4: v_fma_f32 v100, v100, |v89|, 0xbe5bae85              ; 0xbe5bae85=-0.2145329f
  45d0: v_fma_f32 v100, v100, |v89|, 0x3fc90fdb              ; 0x3fc90fdb=1.570796f
  45dc: v_mul_legacy_f32_e32 v101, v100, v90
  45e0: v_fma_f32 v89, -v100, v90, 0x40490fdb                ; 0x40490fdb=3.141593f
  45ec: v_add_f32_e32 v90, 0xc0c90fdb, v91                   ; 0xc0c90fdb=-6.283185f
  45f4: v_cndmask_b32_e32 v89, v89, v101, vcc_lo
  45f8: v_add_f32_e32 v90, v90, v98
  45fc: s_andn2_b32 vcc_lo, exec_lo, s42
  4600: v_add_f32_e32 v90, v90, v99
  4604: v_mov_b32_e32 v99, 1.0
  4608: v_add_f32_e32 v89, v90, v89
  460c: v_mov_b32_e32 v98, v99
  4610: v_mov_b32_e32 v97, v99
  4614: v_max_f32_e32 v89, 0, v89
  4618: v_mul_legacy_f32_e32 v94, v84, v89
  461c: s_cbranch_vccnz 28                                   ; -> L_4690
  4620: s_lshl_b32 s8, s12, 5
  4624: v_sub_f32_e32 v87, 1.0, v95
  4628: s_load_dwordx8 s[8:15], s[6:7], s8
  4630: v_fma_mix_f32 v84, v82, s23, 0 op_sel_hi:[0,1,0]
  4638: v_fma_mix_f32 v86, v81, s20, 0 op_sel_hi:[0,1,0]
  4640: s_movk_i32 s44, 0x92
  4644: v_rcp_f32_e64 v87, v87 div:2
  464c: s_mov_b32 s45, 0xc00000
  4654: v_fma_mix_f32 v84, v84, s48, 0 op_sel_hi:[0,1,0]
  465c: v_fma_mix_f32 v86, v86, s48, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  4664: s_mov_b32 s46, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  466c: s_mov_b32 s47, 0
  4670: v_fma_f32 v84, v84, v87, 0.5
  4678: v_fma_f32 v86, -v86, v87, 0.5
  4680: s_waitcnt lgkmcnt(0)
  4684: image_sample_lz v[97:99], [v84,v86], s[8:15], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_4690:
  4690: v_mov_b32_e32 v88, 1.0
  4694: s_andn2_b32 vcc_lo, exec_lo, s41
  4698: v_mov_b32_e32 v87, v88
  469c: v_mov_b32_e32 v86, v88
  46a0: s_cbranch_vccnz 29                                   ; -> L_4718
  46a4: s_nop 0
  46a8: s_lshl_b32 s8, s58, 5
  46ac: v_sub_f32_e32 v84, 1.0, v95
  46b0: s_load_dwordx8 s[8:15], s[6:7], s8
  46b8: v_fma_mix_f32 v86, s23, 1.0, s20 op_sel_hi:[1,0,1]
  46c0: v_mul_legacy_f32_e32 v87, -0.5, v95
  46c4: v_fma_mix_f32 v82, v82, s49, 0 op_sel_hi:[0,1,0]
  46cc: v_rcp_f32_e32 v84, v84
  46d0: v_fma_mix_f32 v81, v81, s19, 0 op_sel_hi:[0,1,0]
  46d8: s_movk_i32 s44, 0x92
  46dc: v_mul_legacy_f32_e64 v86, v87, v86 clamp
  46e4: s_mov_b32 s45, 0xc00000
  46ec: s_mov_b32 s46, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  46f4: s_mov_b32 s47, 0
  46f8: v_fmac_f32_e64 v93, -v81, v84
  4700: v_fmac_f32_e32 v92, v82, v84
  4704: v_mul_legacy_f32_e32 v81, s59, v86
  4708: s_waitcnt lgkmcnt(0)
  470c: image_sample_l v[86:88], [v92,v93,v81], s[8:15], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_4718:
  4718: s_mov_b32 exec_lo, s16
  471c: s_nop 0
L_4720:
  4720: v_nop
  4724: s_load_dwordx4 s[8:11], s[4:5], 0x180
  472c: s_and_b32 s12, s40, 0x1ff
  4734: s_waitcnt vmcnt(0)
  4738: v_add_f32_e32 v82, -1.0, v86
  473c: s_lshl_b32 s12, s12, 4
  4740: v_add_f32_e32 v84, -1.0, v87
  4744: v_add_f32_e32 v86, -1.0, v88
  4748: s_andn2_b32 vcc_lo, exec_lo, s42
  474c: s_waitcnt lgkmcnt(0)
  4750: s_buffer_load_dwordx4 s[8:11], s[8:11], s12
  4758: s_lshr_b32 s12, s21, 9
  475c: v_cvt_f32_ubyte0_e32 v81, s12
  4760: v_mul_legacy_f32_e32 v81, 0x3b808081, v81            ; 0x3b808081=0.003921569f
  4768: v_fma_f32 v87, v81, v82, 1.0
  4770: v_fma_f32 v88, v81, v84, 1.0
  4778: v_fma_f32 v82, v81, v86, 1.0
  4780: s_waitcnt lgkmcnt(0)
  4784: v_mul_legacy_f32_e64 v86, s8, s11
  478c: v_mul_legacy_f32_e64 v84, s9, s11
  4794: v_mul_legacy_f32_e64 v81, s10, s11
  479c: s_cbranch_vccnz 36                                   ; -> L_4830
  47a0: s_and_b32 s8, s56, 0xffffff
  47a8: s_cmp_eq_u32 s8, 0
  47ac: s_cbranch_scc1 20                                    ; -> L_4800
  47b0: v_sub_f32_e32 v89, 1.0, v98
  47b4: v_cvt_f32_ubyte0_e32 v90, s8
  47b8: v_cvt_f32_ubyte1_e32 v92, s8
  47bc: v_cvt_f32_ubyte2_e32 v95, s8
  47c0: v_mov_b32_e32 v91, v89
  47c4: v_mov_b32_e32 v93, v89
  47c8: v_fmac_f32_e64 v89, 0x3b808081, v95 clamp            ; 0x3b808081=0.003921569f
  47d4: v_fmac_f32_e64 v91, 0x3b808081, v90 clamp            ; 0x3b808081=0.003921569f
  47e0: v_fmac_f32_e64 v93, 0x3b808081, v92 clamp            ; 0x3b808081=0.003921569f
  47ec: v_mul_legacy_f32_e32 v99, v89, v97
  47f0: v_mul_legacy_f32_e32 v90, v91, v97
  47f4: v_mul_legacy_f32_e32 v98, v93, v97
  47f8: v_mov_b32_e32 v97, v90
  47fc: s_nop 0
L_4800:
  4800: v_fma_mix_f32 v79, s17, v79, s3 op_sel_hi:[1,0,0] clamp
  4808: v_sub_f32_e32 v89, 1.0, v97
  480c: v_sub_f32_e32 v90, 1.0, v98
  4810: v_sub_f32_e32 v91, 1.0, v99
  4814: v_fmac_f32_e32 v97, v79, v89
  4818: v_fmac_f32_e32 v98, v79, v90
  481c: v_fmac_f32_e32 v99, v79, v91
  4820: v_mul_legacy_f32_e32 v86, v97, v86
  4824: v_mul_legacy_f32_e32 v84, v98, v84
  4828: v_mul_legacy_f32_e32 v81, v99, v81
  482c: s_nop 0
L_4830:
  4830: v_mul_legacy_f32_e64 v79, -v32, v85
  4838: s_lshr_b32 s3, s17, 25
  483c: v_mul_legacy_f32_e32 v85, v86, v87
  4840: v_mul_legacy_f32_e32 v87, v84, v88
  4844: v_cvt_f32_ubyte0_e32 v88, s3
  4848: v_fmac_f32_e64 v79, -v31, v83
  4850: v_mul_legacy_f32_e32 v82, v81, v82
  4854: v_cndmask_b32_e64 v95, v86, v85, s41
  485c: v_cndmask_b32_e64 v92, v84, v87, s41
  4864: v_mul_legacy_f32_e32 v98, 0x3c010204, v88            ; 0x3c010204=0.007874016f
  486c: v_fma_f32 v99, -v80, -v33, -v79
  4874: v_cndmask_b32_e64 v97, v81, v82, s41
  487c: s_nop 0
L_4880:
  4880: s_mov_b32 exec_lo, s1
  4884: v_mov_b32_e32 v79, 0
  4888: s_mov_b32 s1, exec_lo
  488c: v_mov_b32_e32 v80, v79
  4890: v_mov_b32_e32 v81, v79
  4894: v_cmpx_lt_f32_e32 0, v94
  4898: s_cbranch_execz 23                                   ; -> L_48f8
  489c: s_nop 0
  48a0: v_fmac_f32_e64 v68, -v98, v68
  48a8: v_mul_legacy_f32_e32 v79, -2.0, v99
  48ac: v_mul_legacy_f32_e32 v82, v97, v94
  48b0: v_fma_f32 v80, v68, v68, 1.0
  48b8: v_fmac_f32_e32 v80, v79, v68
  48bc: v_fma_f32 v68, -v68, v68, 1.0
  48c4: v_log_f32_e32 v79, v80
  48c8: v_mul_legacy_f32_e32 v80, v92, v94
  48cc: v_mul_legacy_f32_e32 v79, 0x3fc00000, v79            ; 0x3fc00000=1.5f
  48d4: v_exp_f32_e32 v79, v79
  48d8: v_rcp_f32_e32 v79, v79
  48dc: v_mul_legacy_f32_e32 v68, v68, v79
  48e0: v_mul_legacy_f32_e32 v79, v95, v94
  48e4: v_mul_legacy_f32_e32 v68, 0x3da2f983, v68            ; 0x3da2f983=0.07957747f
  48ec: v_mul_legacy_f32_e32 v81, v79, v68
  48f0: v_mul_legacy_f32_e32 v80, v80, v68
  48f4: v_mul_legacy_f32_e32 v79, v82, v68
L_48f8:
  48f8: s_mov_b32 exec_lo, s1
  48fc: v_add_f32_e32 v68, v77, v78
  4900: v_add_f32_e32 v75, v75, v76
  4904: v_add_f32_e32 v73, v73, v74
  4908: v_cmp_lt_f32_e32 vcc_lo, v54, v11
  490c: v_cmp_lt_f32_e64 s1, v11, v61
  4914: v_add_f32_e32 v68, v68, v72
  4918: v_add_f32_e32 v71, v75, v71
  491c: v_add_f32_e32 v72, v73, v70
  4920: v_max_f32_e32 v73, 0x358637bd, v67                   ; 0x358637bd=1e-06f
  4928: v_max_f32_e32 v74, 0x358637bd, v66                   ; 0x358637bd=1e-06f
  4930: v_mul_legacy_f32_e32 v68, v81, v68
  4934: v_mul_legacy_f32_e32 v70, v80, v71
  4938: v_mul_legacy_f32_e32 v71, v79, v72
  493c: v_max_f32_e32 v72, 0x358637bd, v69                   ; 0x358637bd=1e-06f
  4944: s_and_b32 s1, vcc_lo, s1
  4948: s_and_saveexec_b32 s1, s1
  494c: s_cbranch_execz 30                                   ; -> L_49c8
  4950: v_sub_f32_e32 v59, v11, v54
  4954: v_rcp_f32_e32 v77, v72
  4958: v_add_f32_e32 v22, v56, v22
  495c: v_add_f32_e32 v21, v57, v21
  4960: v_add_f32_e32 v20, v55, v20
  4964: v_mul_legacy_f32_e32 v59, 0xbfb8aa3b, v59            ; 0xbfb8aa3b=-1.442695f
  496c: v_rcp_f32_e32 v78, v73
  4970: v_mul_legacy_f32_e32 v75, v59, v69
  4974: v_mul_legacy_f32_e32 v76, v59, v67
  4978: v_mul_legacy_f32_e32 v59, v59, v66
  497c: v_rcp_f32_e32 v79, v74
  4980: v_exp_f32_e32 v75, v75
  4984: v_exp_f32_e32 v76, v76
  4988: v_exp_f32_e32 v59, v59
  498c: v_sub_f32_e32 v75, 1.0, v75
  4990: v_sub_f32_e32 v76, 1.0, v76
  4994: v_mul_legacy_f32_e32 v75, v75, v68
  4998: v_sub_f32_e32 v59, 1.0, v59
  499c: v_mul_legacy_f32_e32 v76, v76, v70
  49a0: v_mul_legacy_f32_e32 v75, v75, v77
  49a4: v_mul_legacy_f32_e32 v59, v59, v71
  49a8: v_mul_legacy_f32_e32 v76, v76, v78
  49ac: s_waitcnt vmcnt(0)
  49b0: v_fmac_f32_e32 v22, v75, v50
  49b4: v_mul_legacy_f32_e32 v59, v59, v79
  49b8: v_fmac_f32_e32 v21, v76, v51
  49bc: v_fmac_f32_e32 v20, v59, v52
  49c0: v_mov_b32_e32 v59, 1
  49c4: s_nop 0
L_49c8:
  49c8: s_mov_b32 exec_lo, s1
  49cc: s_load_dwordx4 s[8:11], s[4:5], 0x140
  49d4: v_mul_legacy_f32_e32 v65, 0xbfb8aa3b, v65            ; 0xbfb8aa3b=-1.442695f
  49dc: v_mul_hi_u32 v75, 0xaaaaaaab, v0                     ; 0xaaaaaaab=f16(-0.052094,-0.052063)
  49e8: v_add_f32_e32 v40, 1.0, v40
  49ec: s_mov_b32 s20, exec_lo
  49f0: v_mul_legacy_f32_e32 v69, v65, v69
  49f4: v_mul_legacy_f32_e32 v67, v65, v67
  49f8: v_mul_legacy_f32_e32 v65, v65, v66
  49fc: v_mul_hi_u32 v66, 0xaaaaaaab, v1                     ; 0xaaaaaaab=f16(-0.052094,-0.052063)
  4a08: v_exp_f32_e32 v69, v69
  4a0c: v_exp_f32_e32 v77, v65
  4a10: v_lshrrev_b32_e32 v66, 1, v66
  4a14: s_waitcnt lgkmcnt(0)
  4a18: s_buffer_load_dwordx8 s[8:15], s[8:11], s68
  4a20: v_exp_f32_e32 v76, v67
  4a24: v_lshl_add_u32 v66, v66, 1, v66
  4a2c: v_rcp_f32_e32 v67, v73
  4a30: v_lshrrev_b32_e32 v73, 1, v75
  4a34: v_sub_f32_e32 v78, 1.0, v77
  4a38: v_sub_nc_u32_e32 v66, v1, v66
  4a3c: v_rcp_f32_e32 v65, v72
  4a40: v_lshl_add_u32 v73, v73, 1, v73
  4a48: v_sub_f32_e32 v75, 1.0, v76
  4a4c: v_mul_legacy_f32_e32 v71, v78, v71
  4a50: v_rcp_f32_e32 v72, v74
  4a54: v_sub_f32_e32 v74, 1.0, v69
  4a58: v_sub_nc_u32_e32 v73, v0, v73
  4a5c: v_mul_legacy_f32_e32 v70, v75, v70
  4a60: s_waitcnt lgkmcnt(0)
  4a64: v_mul_legacy_f32_e32 v75, s10, v63
  4a68: v_mul_legacy_f32_e32 v68, v74, v68
  4a6c: v_mul_legacy_f32_e32 v74, s9, v63
  4a70: v_mul_legacy_f32_e32 v70, v70, v67
  4a74: v_fmac_f32_e32 v75, s14, v64
  4a78: v_mul_legacy_f32_e32 v71, v71, v72
  4a7c: v_or_b32_e32 v72, v66, v73
  4a80: v_mul_legacy_f32_e32 v73, s8, v63
  4a84: v_mul_legacy_f32_e32 v68, v68, v65
  4a88: v_fmac_f32_e32 v74, s13, v64
  4a8c: v_fmac_f32_e32 v75, s26, v62
  4a90: s_waitcnt vmcnt(0)
  4a94: v_mul_legacy_f32_e32 v66, v70, v51
  4a98: v_fmac_f32_e32 v73, s12, v64
  4a9c: v_mul_legacy_f32_e32 v65, v68, v50
  4aa0: v_fmac_f32_e32 v56, v68, v50
  4aa4: v_max3_f32 v68, v68, v70, v71
  4aac: v_fmac_f32_e32 v74, s25, v62
  4ab0: v_fmac_f32_e32 v73, s24, v62
  4ab4: v_mul_legacy_f32_e32 v50, v69, v50
  4ab8: v_add_f32_e32 v69, s27, v75
  4abc: v_fmac_f32_e32 v37, v68, v63
  4ac0: v_fmac_f32_e32 v39, v68, v64
  4ac4: v_add_f32_e32 v63, s11, v73
  4ac8: v_add_f32_e32 v64, s15, v74
  4acc: v_fmac_f32_e32 v57, v70, v51
  4ad0: v_mul_legacy_f32_e32 v67, v71, v52
  4ad4: v_fmac_f32_e32 v55, v71, v52
  4ad8: v_mul_legacy_f32_e32 v51, v76, v51
  4adc: v_mul_legacy_f32_e32 v52, v77, v52
  4ae0: v_fmac_f32_e32 v38, v68, v62
  4ae4: v_add_f32_e32 v36, v68, v36
  4ae8: v_fmac_f32_e32 v42, v63, v68
  4aec: v_fmac_f32_e32 v43, v64, v68
  4af0: v_fmac_f32_e32 v41, v69, v68
  4af4: v_cmpx_eq_u32_e32 0, v72
  4af8: s_cbranch_execz 51                                   ; -> L_4bc8
  4afc: s_nop 0
  4b00: v_mul_legacy_f32_e32 v62, v65, v16
  4b04: v_mul_legacy_f32_e32 v63, v66, v16
  4b08: v_mul_legacy_f32_e32 v64, v67, v16
  4b0c: v_cmp_lt_f32_e32 vcc_lo, 0x38d1b717, v62             ; 0x38d1b717=0.0001f
  4b14: v_cmp_lt_f32_e64 s1, 0x38d1b717, v63                 ; 0x38d1b717=0.0001f
  4b20: v_cmp_lt_f32_e64 s2, 0x38d1b717, v64                 ; 0x38d1b717=0.0001f
  4b2c: s_or_b32 s1, vcc_lo, s1
  4b30: s_or_b32 s1, s1, s2
  4b34: s_and_saveexec_b32 s1, s1
  4b38: s_cbranch_execz 35                                   ; -> L_4bc8
  4b3c: s_nop 0
  4b40: s_load_dwordx4 s[16:19], s[4:5], 0x100
  4b48: s_load_dwordx8 s[8:15], s[96:97], 0x120
  4b50: s_waitcnt lgkmcnt(0)
  4b54: s_buffer_load_dword s21, s[16:19], 0x240
  4b5c: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x250
  4b64: s_waitcnt lgkmcnt(0)
  4b68: v_rcp_f32_e32 v62, s21
  4b6c: v_mul_legacy_f32_e64 v54, v54, v62 clamp
  4b74: v_mul_legacy_f32_e64 v62, 0x42880000, s2             ; 0x42880000=68f
  4b80: v_fma_f32 v54, v54, s3, 1.0
  4b88: v_log_f32_e32 v54, v54
  4b8c: v_mul_legacy_f32_e32 v54, v62, v54
  4b90: v_cvt_i32_f32_e32 v54, v54
  4b94: image_load v[68:71], [v24,v23,v54], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  4ba0: v_max_u32_e32 v5, v5, v54
  4ba4: v_min_u32_e32 v15, v15, v54
  4ba8: s_waitcnt vmcnt(0)
  4bac: v_add_f32_e32 v70, v70, v67
  4bb0: v_add_f32_e32 v69, v69, v66
  4bb4: v_add_f32_e32 v68, v68, v65
  4bb8: image_store v[68:71], [v24,v23,v54], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  4bc4: s_nop 0
L_4bc8:
  4bc8: s_mov_b32 exec_lo, s20
  4bcc: s_add_i32 s82, s82, 1
  4bd0: v_cmp_ge_f32_e64 s1, v61, v49
  4bd8: v_cvt_f32_i32_e32 v54, s82
  4bdc: v_cmp_ge_f32_e32 vcc_lo, v54, v58
  4be0: s_or_b32 s1, s1, vcc_lo
  4be4: s_and_saveexec_b32 s1, s1
  4be8: s_andn2_b32 s76, s76, exec_lo
  4bec: s_cbranch_scc1 -2416                                 ; -> L_2630
  4bf0: s_mov_b32 exec_lo, s75
  4bf4: s_nop 0
L_4bf8:
  4bf8: s_mov_b32 exec_lo, s39
  4bfc: v_cmp_lt_f32_e32 vcc_lo, 0, v40
  4c00: v_cmp_lt_f32_e64 s1, 0, v36
  4c08: s_and_b32 s1, s1, vcc_lo
  4c0c: s_and_saveexec_b32 s1, s1
  4c10: s_cbranch_execz 47                                   ; -> L_4cd0
  4c14: s_nop 0
  4c18: s_load_dwordx4 s[8:11], s[96:97], 0x1e0
  4c20: s_waitcnt vmcnt(0)
  4c24: v_rcp_f32_e32 v50, v36
  4c28: v_sub_f32_e32 v62, 0.5, v6
  4c2c: v_mul_legacy_f32_e32 v51, v42, v50
  4c30: v_mul_legacy_f32_e32 v52, v43, v50
  4c34: v_mul_legacy_f32_e32 v54, v41, v50
  4c38: v_mul_legacy_f32_e32 v60, v39, v50
  4c3c: v_mul_legacy_f32_e32 v61, v37, v50
  4c40: v_mul_legacy_f32_e32 v50, v38, v50
  4c44: v_mul_legacy_f32_e64 v60, -s37, v60
  4c4c: s_waitcnt lgkmcnt(0)
  4c50: s_buffer_load_dwordx16 s[8:23], s[8:11], 0x1a0
  4c58: v_fmac_f32_e64 v60, -s36, v61
  4c60: v_fmac_f32_e64 v60, -s38, v50
  4c68: s_waitcnt lgkmcnt(0)
  4c6c: v_mul_legacy_f32_e32 v53, s11, v51
  4c70: v_mul_legacy_f32_e32 v58, s8, v51
  4c74: v_mul_legacy_f32_e32 v51, s9, v51
  4c78: v_fmac_f32_e32 v53, s15, v52
  4c7c: v_fmac_f32_e32 v58, s12, v52
  4c80: v_fmac_f32_e32 v51, s13, v52
  4c84: v_rcp_f32_e32 v52, v40
  4c88: v_fmac_f32_e32 v53, s19, v54
  4c8c: v_fmac_f32_e32 v58, s16, v54
  4c90: v_fmac_f32_e32 v51, s17, v54
  4c94: v_sub_f32_e32 v54, 0.5, v8
  4c98: v_add_f32_e32 v53, s23, v53
  4c9c: v_add_f32_e32 v58, s20, v58
  4ca0: v_add_f32_e32 v51, s21, v51
  4ca4: v_fmac_f32_e32 v4, v36, v52
  4ca8: v_rcp_f32_e32 v53, v53
  4cac: v_mul_legacy_f32_e32 v58, v58, v53
  4cb0: v_mul_legacy_f32_e32 v51, v51, v53
  4cb4: v_mul_legacy_f32_e32 v53, v36, v52
  4cb8: v_fmac_f32_e32 v54, 0.5, v58
  4cbc: v_fmac_f32_e32 v62, -0.5, v51
  4cc0: v_fmac_f32_e32 v10, v60, v53
  4cc4: v_fmac_f32_e32 v9, v54, v53
  4cc8: v_fmac_f32_e32 v13, v62, v53
  4ccc: s_nop 0
L_4cd0:
  4cd0: s_mov_b32 exec_lo, s1
  4cd4: v_cmp_eq_u32_e32 vcc_lo, 0, v59
  4cd8: v_cmp_le_f32_e64 s1, v49, v11
  4ce0: v_add_f32_e32 v49, v56, v22
  4ce4: s_waitcnt vmcnt(0)
  4ce8: v_add_f32_e32 v50, v57, v21
  4cec: v_add_f32_e32 v51, v55, v20
  4cf0: s_and_b32 s2, s0, vcc_lo
  4cf4: v_add_f32_e32 v28, v56, v28
  4cf8: s_and_b32 vcc_lo, s1, s2
  4cfc: v_add_f32_e32 v27, v57, v27
  4d00: v_add_f32_e32 v26, v55, v26
  4d04: v_cndmask_b32_e32 v22, v22, v49, vcc_lo
  4d08: v_cndmask_b32_e32 v21, v21, v50, vcc_lo
  4d0c: v_cndmask_b32_e32 v20, v20, v51, vcc_lo
L_4d10:
  4d10: s_mov_b32 exec_lo, s74
  4d14: v_max_f32_e32 v67, 0, v47
  4d18: s_mov_b32 s52, exec_lo
  4d1c: v_cmpx_gt_f32_e32 v48, v67
  4d20: s_cbranch_execz 0xda9                                ; -> L_83c8
  4d24: s_nop 0
  4d28: s_load_dwordx4 s[8:11], s[4:5], 0x100
  4d30: s_load_dwordx4 s[12:15], s[96:97], 0x1e0
  4d38: s_load_dwordx4 s[16:19], s[4:5], 0xca0
  4d40: v_sub_f32_e32 v68, v48, v67
  4d44: v_mul_legacy_f32_e32 v56, v48, v33
  4d48: v_mul_legacy_f32_e32 v59, v48, v32
  4d4c: v_mul_legacy_f32_e32 v58, v48, v31
  4d50: v_mul_legacy_f32_e32 v57, v47, v33
  4d54: v_mul_legacy_f32_e32 v61, v47, v32
  4d58: v_mul_legacy_f32_e32 v60, v47, v31
  4d5c: s_waitcnt lgkmcnt(0)
  4d60: s_buffer_load_dword s1, s[16:19], 0x938
  4d68: s_buffer_load_dwordx4 s[36:39], s[12:15], 0xa0
  4d70: s_buffer_load_dword s12, s[8:11], 0x240
  4d78: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x250
  4d80: s_mov_b32 s19, 0
  4d84: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  4d8c: s_mov_b32 s17, 0xc00000
  4d94: s_movk_i32 s16, 0x92
  4d98: s_waitcnt lgkmcnt(0)
  4d9c: s_and_b32 s1, s1, 0xff
  4da4: v_mul_legacy_f32_e32 v49, s37, v32
  4da8: s_waitcnt vmcnt(0)
  4dac: v_rcp_f32_e32 v50, s12
  4db0: s_load_dwordx8 s[8:15], s[96:97], 96
  4db8: s_cmp_lg_u32 s1, 0
  4dbc: v_fma_f32 v49, -s36, v31, -v49
  4dc4: v_fmac_f32_e64 v49, -s38, v33
  4dcc: v_mul_legacy_f32_e32 v54, v49, v67
  4dd0: v_mul_legacy_f32_e32 v55, v49, v48
  4dd4: v_mul_legacy_f32_e32 v53, v49, v68
  4dd8: v_mul_legacy_f32_e64 v50, v54, v50 clamp
  4de0: v_min_f32_e32 v49, v55, v7
  4de4: v_fma_f32 v50, v50, s3, 1.0
  4dec: v_log_f32_e32 v50, v50
  4df0: v_mul_legacy_f32_e32 v50, s2, v50
  4df4: s_waitcnt lgkmcnt(0)
  4df8: image_sample_lz v[50:52], [v8,v6,v50], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_3D
  4e04: s_cbranch_scc0 2                                     ; -> L_4e10
  4e08: v_cvt_f32_ubyte0_e32 v47, s1
  4e0c: s_branch 0x39a                                       ; -> L_5c78
L_4e10:
  4e10: v_nop
  4e14: s_load_dwordx4 s[8:11], s[4:5], 0x140
  4e1c: v_mul_legacy_f32_e64 v55, 0x3e4ccccd, v54 clamp      ; 0x3e4ccccd=0.2f
  4e28: s_add_i32 s1, s64, 72
  4e30: v_mul_legacy_f32_e64 v66, 0x3f372474, s33            ; 0x3f372474=0.7154f
  4e3c: v_mul_legacy_f32_e32 v62, 0x42c80000, v53            ; 0x42c80000=100f
  4e44: s_mov_b32 s3, 0xc1a00000                             ; 0xc1a00000=-20f
  4e4c: v_sqrt_f32_e32 v55, v55
  4e50: v_mul_legacy_f32_e32 v69, s35, v17
  4e54: v_fmac_f32_e64 v66, 0x3e59999a, s32                  ; 0x3e59999a=0.2125f
  4e60: v_ceil_f32_e32 v62, v62
  4e64: v_mul_legacy_f32_e32 v64, v67, v31
  4e68: v_mul_legacy_f32_e32 v65, v67, v32
  4e6c: v_mul_legacy_f32_e32 v63, v67, v33
  4e70: v_fmac_f32_e64 v66, 0x3d93a92a, s34                  ; 0x3d93a92a=0.0721f
  4e7c: s_andn2_b32 vcc_lo, exec_lo, s31
  4e80: v_fma_f32 v55, v55, s3, 0x42000000                   ; 0x42000000=32f
  4e8c: v_mul_legacy_f32_e32 v66, v69, v66
  4e90: s_waitcnt lgkmcnt(0)
  4e94: s_buffer_load_dword s2, s[8:11], s65
  4e9c: s_buffer_load_dword s1, s[8:11], s1
  4ea4: v_min_f32_e32 v55, v62, v55
  4ea8: v_max_f32_e32 v55, 4.0, v55
  4eac: s_waitcnt lgkmcnt(0)
  4eb0: s_lshr_b32 s2, s2, 17
  4eb4: s_bfe_u32 s1, s1, 0x6000a
  4ebc: s_and_b32 s2, 0x7fe0, s2
  4ec4: v_cvt_f32_ubyte0_e32 v62, s1
  4ec8: v_fma_mix_f32 v66, v66, s2, 0 op_sel_hi:[0,1,0]
  4ed0: s_cbranch_vccnz 0x127                                ; -> L_5370
  4ed4: s_nop 0
  4ed8: v_mov_b32_e32 v44, v67
  4edc: v_subrev_f32_e32 v45, s29, v65
  4ee0: v_subrev_f32_e32 v46, s28, v64
  4ee4: v_mov_b32_e32 v70, v67
  4ee8: v_subrev_f32_e32 v69, s30, v63
  4eec: v_fmac_f32_e32 v44, 0x3de38e39, v68                  ; 0x3de38e39=0.1111111f
  4ef4: v_mul_legacy_f32_e32 v45, v45, v45
  4ef8: v_mov_b32_e32 v71, v67
  4efc: v_fmac_f32_e32 v70, 0x3e638e39, v68                  ; 0x3e638e39=0.2222222f
  4f04: v_mov_b32_e32 v73, v67
  4f08: v_fma_f32 v72, v44, v32, -s29
  4f10: v_fmac_f32_e32 v45, v46, v46
  4f14: v_fma_f32 v46, v44, v31, -s28
  4f1c: v_fma_f32 v44, v44, v33, -s30
  4f24: v_fmac_f32_e32 v71, 0x3eaaaaab, v68                  ; 0x3eaaaaab=0.3333333f
  4f2c: v_mul_legacy_f32_e32 v72, v72, v72
  4f30: v_fmac_f32_e32 v45, v69, v69
  4f34: v_fma_f32 v74, v70, v31, -s28
  4f3c: v_fma_f32 v69, v70, v33, -s30
  4f44: v_fmac_f32_e32 v73, 0x3ee38e39, v68                  ; 0x3ee38e39=0.4444444f
  4f4c: v_fmac_f32_e32 v72, v46, v46
  4f50: v_fma_f32 v46, v70, v32, -s29
  4f58: v_fma_mix_f32 v75, v45, s71, 0 op_sel_hi:[0,1,0]
  4f60: v_add_f32_e32 v76, s77, v45
  4f64: v_fma_f32 v70, v71, v31, -s28
  4f6c: v_fmac_f32_e32 v72, v44, v44
  4f70: v_fma_f32 v44, v71, v32, -s29
  4f78: v_mul_legacy_f32_e32 v46, v46, v46
  4f7c: v_fma_f32 v75, -v75, v75, 1.0 clamp
  4f84: v_mul_legacy_f32_e64 v45, 0x461c4000, v45 clamp      ; 0x461c4000=10000f
  4f90: v_fma_mix_f32 v77, v72, s71, 0 op_sel_hi:[0,1,0]
  4f98: v_mul_legacy_f32_e32 v44, v44, v44
  4f9c: v_fmac_f32_e32 v46, v74, v74
  4fa0: v_rcp_f32_e32 v74, v76
  4fa4: v_mul_legacy_f32_e32 v75, v75, v75
  4fa8: v_fma_f32 v76, -v77, v77, 1.0 clamp
  4fb0: v_add_f32_e32 v77, s77, v72
  4fb4: v_fmac_f32_e32 v46, v69, v69
  4fb8: v_mul_legacy_f32_e64 v69, 0x461c4000, v72 clamp      ; 0x461c4000=10000f
  4fc4: v_mul_legacy_f32_e32 v45, v75, v45
  4fc8: v_mul_legacy_f32_e32 v72, v76, v76
  4fcc: v_rcp_f32_e32 v75, v77
  4fd0: v_fmac_f32_e32 v44, v70, v70
  4fd4: v_fma_f32 v71, v71, v33, -s30
  4fdc: v_mul_legacy_f32_e32 v74, s77, v74
  4fe0: v_fmac_f32_e32 v45, v72, v69
  4fe4: v_fma_mix_f32 v69, v46, s71, 0 op_sel_hi:[0,1,0]
  4fec: v_fma_f32 v72, v73, v32, -s29
  4ff4: v_fmac_f32_e32 v44, v71, v71
  4ff8: v_add_f32_e32 v70, s77, v46
  4ffc: v_fma_f32 v71, v73, v31, -s28
  5004: v_fma_f32 v69, -v69, v69, 1.0 clamp
  500c: v_mul_legacy_f32_e32 v72, v72, v72
  5010: v_fmac_f32_e32 v74, s77, v75
  5014: v_fma_mix_f32 v75, v44, s71, 0 op_sel_hi:[0,1,0]
  501c: v_rcp_f32_e32 v70, v70
  5020: v_mul_legacy_f32_e32 v69, v69, v69
  5024: v_mul_legacy_f32_e64 v46, 0x461c4000, v46 clamp      ; 0x461c4000=10000f
  5030: v_fmac_f32_e32 v72, v71, v71
  5034: v_fma_f32 v73, v73, v33, -s30
  503c: v_fma_f32 v75, -v75, v75, 1.0 clamp
  5044: v_subrev_f32_e32 v76, s28, v60
  5048: v_fmac_f32_e32 v45, v69, v46
  504c: v_subrev_f32_e32 v77, s28, v58
  5050: v_fmac_f32_e32 v72, v73, v73
  5054: v_mul_legacy_f32_e32 v69, v75, v75
  5058: v_subrev_f32_e32 v75, s29, v59
  505c: v_subrev_f32_e32 v73, s29, v61
  5060: v_fmac_f32_e32 v74, s77, v70
  5064: v_mov_b32_e32 v70, v67
  5068: v_subrev_f32_e32 v80, s30, v57
  506c: v_mul_legacy_f32_e32 v75, v75, v75
  5070: v_mul_legacy_f32_e32 v78, v73, v73
  5074: v_subrev_f32_e32 v81, s30, v56
  5078: v_fmac_f32_e32 v70, 0x3f0e38e4, v68                  ; 0x3f0e38e4=0.5555556f
  5080: v_add_f32_e32 v71, s77, v44
  5084: v_fmac_f32_e32 v75, v77, v77
  5088: v_fmac_f32_e32 v78, v76, v76
  508c: v_fma_mix_f32 v77, v72, s71, 0 op_sel_hi:[0,1,0]
  5094: v_fma_f32 v79, v70, v32, -s29
  509c: v_mul_legacy_f32_e64 v44, 0x461c4000, v44 clamp      ; 0x461c4000=10000f
  50a8: v_fmac_f32_e32 v75, v81, v81
  50ac: v_fmac_f32_e32 v78, v80, v80
  50b0: v_fma_f32 v82, v70, v31, -s28
  50b8: v_mul_legacy_f32_e32 v79, v79, v79
  50bc: v_rcp_f32_e32 v46, v71
  50c0: v_fmac_f32_e32 v45, v69, v44
  50c4: v_mov_b32_e32 v69, v67
  50c8: v_add_f32_e32 v71, s77, v72
  50cc: v_fma_f32 v77, -v77, v77, 1.0 clamp
  50d4: v_sqrt_f32_e32 v78, v78
  50d8: v_fma_f32 v70, v70, v33, -s30
  50e0: v_fmac_f32_e32 v79, v82, v82
  50e4: v_fmac_f32_e32 v69, 0x3f2aaaab, v68                  ; 0x3f2aaaab=0.6666667f
  50ec: v_sub_f32_e32 v47, v48, v47
  50f0: v_sqrt_f32_e32 v75, v75
  50f4: v_fmac_f32_e32 v74, s77, v46
  50f8: v_fmac_f32_e32 v79, v70, v70
  50fc: v_mul_legacy_f32_e32 v70, v77, v77
  5100: v_mov_b32_e32 v48, v67
  5104: v_rcp_f32_e32 v44, v71
  5108: v_mul_legacy_f32_e64 v71, 0x461c4000, v72 clamp      ; 0x461c4000=10000f
  5114: v_fma_mix_f32 v46, v79, s71, 0 op_sel_hi:[0,1,0]
  511c: s_load_dwordx4 s[8:11], s[4:5], 0x140
  5124: v_fmac_f32_e32 v48, 0x3f471c72, v68                  ; 0x3f471c72=0.7777778f
  512c: v_add_f32_e32 v72, v75, v78
  5130: v_fmac_f32_e32 v45, v70, v71
  5134: v_fma_f32 v71, v69, v32, -s29
  513c: v_add_f32_e32 v70, s77, v79
  5140: v_fma_f32 v46, -v46, v46, 1.0 clamp
  5148: v_rcp_f32_e32 v72, v72
  514c: v_fmac_f32_e32 v74, s77, v44
  5150: v_mul_legacy_f32_e32 v71, v71, v71
  5154: v_mul_legacy_f32_e64 v75, 0x461c4000, v79 clamp      ; 0x461c4000=10000f
  5160: v_mul_legacy_f32_e32 v46, v46, v46
  5164: v_rcp_f32_e32 v44, v70
  5168: v_fma_f32 v70, v69, v31, -s28
  5170: v_fma_f32 v69, v69, v33, -s30
  5178: v_fma_f32 v77, v48, v31, -s28
  5180: v_fmac_f32_e32 v45, v46, v75
  5184: s_add_i32 s1, s64, 28
  5188: v_fmac_f32_e32 v71, v70, v70
  518c: v_mul_legacy_f32_e32 v70, v78, v72
  5190: v_mul_legacy_f32_e32 v72, v47, v32
  5194: s_waitcnt lgkmcnt(0)
  5198: s_buffer_load_dword s1, s[8:11], s1
  51a0: v_fmac_f32_e32 v74, s77, v44
  51a4: v_fmac_f32_e32 v71, v69, v69
  51a8: v_mul_legacy_f32_e32 v69, v47, v31
  51ac: v_fmac_f32_e32 v73, v72, v70
  51b0: v_mul_legacy_f32_e32 v47, v47, v33
  51b4: v_fma_f32 v72, v48, v32, -s29
  51bc: v_fma_mix_f32 v78, v71, s71, 0 op_sel_hi:[0,1,0]
  51c4: v_fmac_f32_e32 v76, v69, v70
  51c8: v_mul_legacy_f32_e32 v69, v73, v73
  51cc: v_fmac_f32_e32 v80, v47, v70
  51d0: v_mul_legacy_f32_e32 v72, v72, v72
  51d4: v_add_f32_e32 v47, s77, v71
  51d8: v_fma_f32 v48, v48, v33, -s30
  51e0: v_fmac_f32_e32 v69, v76, v76
  51e4: v_fma_f32 v70, -v78, v78, 1.0 clamp
  51ec: v_fmac_f32_e32 v72, v77, v77
  51f0: v_rcp_f32_e32 v46, v47
  51f4: v_fmac_f32_e32 v69, v80, v80
  51f8: v_mul_legacy_f32_e32 v47, v70, v70
  51fc: v_fmac_f32_e32 v72, v48, v48
  5200: v_mul_legacy_f32_e64 v48, 0x461c4000, v71 clamp      ; 0x461c4000=10000f
  520c: v_mov_b32_e32 v71, v67
  5210: v_rsq_f32_e32 v69, v69
  5214: v_add_f32_e32 v67, v68, v67
  5218: v_fma_mix_f32 v70, v72, s71, 0 op_sel_hi:[0,1,0]
  5220: v_fmac_f32_e32 v74, s77, v46
  5224: v_fmac_f32_e32 v71, 0x3f638e39, v68                  ; 0x3f638e39=0.8888889f
  522c: v_fmac_f32_e32 v45, v47, v48
  5230: v_add_f32_e32 v44, s77, v72
  5234: v_fma_f32 v47, -v70, v70, 1.0 clamp
  523c: v_fma_f32 v48, v71, v32, -s29
  5244: v_mul_legacy_f32_e32 v46, v73, v69
  5248: v_mul_legacy_f32_e32 v68, v76, v69
  524c: v_fma_f32 v70, v71, v31, -s28
  5254: v_fma_f32 v73, v67, v32, -s29
  525c: v_mul_legacy_f32_e32 v48, v48, v48
  5260: v_mul_legacy_f32_e32 v46, s80, v46
  5264: v_mul_legacy_f32_e32 v69, v80, v69
  5268: v_rcp_f32_e32 v44, v44
  526c: v_mul_legacy_f32_e32 v47, v47, v47
  5270: v_fmac_f32_e32 v48, v70, v70
  5274: v_fmac_f32_e32 v46, s79, v68
  5278: v_fma_f32 v68, v71, v33, -s30
  5280: v_fma_f32 v70, v67, v31, -s28
  5288: v_mul_legacy_f32_e32 v71, v73, v73
  528c: v_fma_f32 v67, v67, v33, -s30
  5294: v_fmac_f32_e64 v46, s92, v69 clamp
  529c: v_fmac_f32_e32 v48, v68, v68
  52a0: v_mul_legacy_f32_e64 v69, 0x461c4000, v72 clamp      ; 0x461c4000=10000f
  52ac: v_fmac_f32_e32 v71, v70, v70
  52b0: v_fmac_f32_e32 v74, s77, v44
  52b4: s_waitcnt lgkmcnt(0)
  52b8: v_fma_mix_f32 v46, s1, v46, s1 op_sel:[0,0,1] op_sel_hi:[1,0,1] clamp
  52c0: v_fma_mix_f32 v68, v48, s71, 0 op_sel_hi:[0,1,0]
  52c8: v_fmac_f32_e32 v45, v47, v69
  52cc: v_add_f32_e32 v47, s77, v48
  52d0: v_fmac_f32_e32 v71, v67, v67
  52d4: v_mul_legacy_f32_e32 v67, v46, v46
  52d8: v_fma_f32 v70, v46, -v46, v46
  52e0: v_mul_legacy_f32_e64 v48, 0x461c4000, v48 clamp      ; 0x461c4000=10000f
  52ec: v_rcp_f32_e32 v44, v47
  52f0: v_fma_f32 v47, -v68, v68, 1.0 clamp
  52f8: v_mul_legacy_f32_e32 v69, v67, v67
  52fc: v_fmaak_f32 v67, -2.0, v67, 0x40400000               ; 0x40400000=3f
  5304: v_add_f32_e32 v68, s77, v71
  5308: v_fma_mix_f32 v72, v71, s71, 0 op_sel_hi:[0,1,0]
  5310: v_mul_legacy_f32_e32 v47, v47, v47
  5314: v_fmac_f32_e32 v70, v69, v67
  5318: v_rcp_f32_e32 v68, v68
  531c: v_fmac_f32_e32 v74, s77, v44
  5320: v_fma_f32 v67, -v72, v72, 1.0 clamp
  5328: v_fmac_f32_e32 v45, v47, v48
  532c: v_mul_legacy_f32_e32 v44, v70, v46
  5330: v_mul_legacy_f32_e64 v46, 0x3c23d70b, s60            ; 0x3c23d70b=0.01f
  533c: v_mul_legacy_f32_e64 v48, 0x461c4000, v71 clamp      ; 0x461c4000=10000f
  5348: v_mul_legacy_f32_e32 v47, v67, v67
  534c: v_mul_f32_e32 v44, v44, v44
  5350: v_fmac_f32_e32 v74, s77, v68
  5354: v_mul_legacy_f32_e32 v46, v46, v66
  5358: v_fmac_f32_e32 v45, v47, v48
  535c: v_mul_f32_e32 v44, v44, v44
  5360: v_mul_legacy_f32_e32 v46, v46, v74
  5364: v_max_f32_e32 v44, 0x3a83126f, v44                   ; 0x3a83126f=0.001f
  536c: s_branch 0x1ee                                       ; -> L_5b28
L_5370:
  5370: s_cmp_lg_u32 s73, 0
  5374: s_cbranch_scc0 0xe0                                  ; -> L_56f8
  5378: s_cmp_eq_u32 s73, 2
  537c: s_cbranch_scc0 0x1c4                                 ; -> L_5a90
  5380: v_mul_legacy_f32_e64 v69, s81, 0.5
  5388: s_mov_b32 s2, 0
  538c: v_fma_f32 v47, v69, -s79, v44
  5394: v_mov_b32_e32 v44, 0
  5398: v_fma_f32 v48, v69, -s80, v45
  53a0: v_fmac_f32_e64 v46, -s92, v69
  53a8: v_mov_b32_e32 v45, v44
  53ac: s_nop 0
L_53b0:
  53b0: v_cvt_f32_i32_e32 v69, s2
  53b4: v_mul_legacy_f32_e32 v70, 0x3de38e39, v68            ; 0x3de38e39=0.1111111f
  53bc: v_fma_mix_f32 v72, s80, s72, 0 op_sel_hi:[0,1,0]
  53c4: v_fma_mix_f32 v71, s79, s72, 0 op_sel_hi:[0,1,0]
  53cc: v_fma_mix_f32 v73, s92, s72, 0 op_sel_hi:[0,1,0]
  53d4: s_add_i32 s1, s2, 1
  53d8: v_fma_f32 v69, v70, v69, v67
  53e0: v_fma_f32 v75, v69, v32, -v48
  53e8: v_fma_f32 v74, v69, v31, -v47
  53f0: v_fma_f32 v69, v69, v33, -v46
  53f8: v_mul_legacy_f32_e32 v75, v75, v72
  53fc: v_fmac_f32_e32 v75, v74, v71
  5400: v_fmac_f32_e32 v75, v69, v73
  5404: v_mul_legacy_f32_e32 v69, v72, v72
  5408: v_fmac_f32_e32 v69, v71, v71
  540c: v_fmac_f32_e32 v69, v73, v73
  5410: v_rcp_f32_e32 v69, v69
  5414: v_mul_legacy_f32_e64 v74, v75, v69 clamp
  541c: v_fma_f32 v76, v74, v72, v48
  5424: v_fma_f32 v75, v74, v71, v47
  542c: v_fma_f32 v74, v74, v73, v46
  5434: v_subrev_f32_e32 v76, s29, v76
  5438: v_subrev_f32_e32 v75, s28, v75
  543c: v_subrev_f32_e32 v74, s30, v74
  5440: v_mul_legacy_f32_e32 v76, v76, v76
  5444: v_fmac_f32_e32 v76, v75, v75
  5448: v_fmac_f32_e32 v76, v74, v74
  544c: v_rcp_f32_e32 v74, v76
  5450: v_fma_mix_f32 v75, v76, s71, 0 op_sel_hi:[0,1,0]
  5458: v_mul_legacy_f32_e64 v76, 0x461c4000, v76 clamp      ; 0x461c4000=10000f
  5464: v_fma_f32 v75, -v75, v75, 1.0 clamp
  546c: v_fmac_f32_e32 v44, s77, v74
  5470: v_cvt_f32_i32_e32 v74, s1
  5474: v_mul_legacy_f32_e32 v75, v75, v75
  5478: s_add_i32 s1, s2, 2
  547c: v_fma_f32 v74, v70, v74, v67
  5484: v_fmac_f32_e32 v45, v75, v76
  5488: v_fma_f32 v76, v74, v32, -v48
  5490: v_fma_f32 v75, v74, v31, -v47
  5498: v_fma_f32 v74, v74, v33, -v46
  54a0: v_mul_legacy_f32_e32 v76, v76, v72
  54a4: v_fmac_f32_e32 v76, v75, v71
  54a8: v_fmac_f32_e32 v76, v74, v73
  54ac: v_mul_legacy_f32_e64 v74, v76, v69 clamp
  54b4: v_fma_f32 v76, v74, v72, v48
  54bc: v_fma_f32 v75, v74, v71, v47
  54c4: v_fma_f32 v74, v74, v73, v46
  54cc: v_subrev_f32_e32 v76, s29, v76
  54d0: v_subrev_f32_e32 v75, s28, v75
  54d4: v_subrev_f32_e32 v74, s30, v74
  54d8: v_mul_legacy_f32_e32 v76, v76, v76
  54dc: v_fmac_f32_e32 v76, v75, v75
  54e0: v_fmac_f32_e32 v76, v74, v74
  54e4: v_rcp_f32_e32 v74, v76
  54e8: v_fma_mix_f32 v75, v76, s71, 0 op_sel_hi:[0,1,0]
  54f0: v_mul_legacy_f32_e64 v76, 0x461c4000, v76 clamp      ; 0x461c4000=10000f
  54fc: v_fma_f32 v75, -v75, v75, 1.0 clamp
  5504: v_fmac_f32_e32 v44, s77, v74
  5508: v_cvt_f32_i32_e32 v74, s1
  550c: v_mul_legacy_f32_e32 v75, v75, v75
  5510: s_add_i32 s1, s2, 3
  5514: v_fma_f32 v74, v70, v74, v67
  551c: v_fmac_f32_e32 v45, v75, v76
  5520: v_fma_f32 v76, v74, v32, -v48
  5528: v_fma_f32 v75, v74, v31, -v47
  5530: v_fma_f32 v74, v74, v33, -v46
  5538: v_mul_legacy_f32_e32 v76, v76, v72
  553c: v_fmac_f32_e32 v76, v75, v71
  5540: v_fmac_f32_e32 v76, v74, v73
  5544: v_mul_legacy_f32_e64 v74, v76, v69 clamp
  554c: v_fma_f32 v76, v74, v72, v48
  5554: v_fma_f32 v75, v74, v71, v47
  555c: v_fma_f32 v74, v74, v73, v46
  5564: v_subrev_f32_e32 v76, s29, v76
  5568: v_subrev_f32_e32 v75, s28, v75
  556c: v_subrev_f32_e32 v74, s30, v74
  5570: v_mul_legacy_f32_e32 v76, v76, v76
  5574: v_fmac_f32_e32 v76, v75, v75
  5578: v_fmac_f32_e32 v76, v74, v74
  557c: v_rcp_f32_e32 v74, v76
  5580: v_fma_mix_f32 v75, v76, s71, 0 op_sel_hi:[0,1,0]
  5588: v_mul_legacy_f32_e64 v76, 0x461c4000, v76 clamp      ; 0x461c4000=10000f
  5594: v_fma_f32 v75, -v75, v75, 1.0 clamp
  559c: v_fmac_f32_e32 v44, s77, v74
  55a0: v_cvt_f32_i32_e32 v74, s1
  55a4: v_mul_legacy_f32_e32 v75, v75, v75
  55a8: s_add_i32 s1, s2, 4
  55ac: s_add_i32 s2, s2, 5
  55b0: v_fma_f32 v74, v70, v74, v67
  55b8: v_fmac_f32_e32 v45, v75, v76
  55bc: s_cmp_eq_u32 s2, 10
  55c0: v_fma_f32 v76, v74, v32, -v48
  55c8: v_fma_f32 v75, v74, v31, -v47
  55d0: v_fma_f32 v74, v74, v33, -v46
  55d8: v_mul_legacy_f32_e32 v76, v76, v72
  55dc: v_fmac_f32_e32 v76, v75, v71
  55e0: v_fmac_f32_e32 v76, v74, v73
  55e4: v_mul_legacy_f32_e64 v74, v76, v69 clamp
  55ec: v_fma_f32 v76, v74, v72, v48
  55f4: v_fma_f32 v75, v74, v71, v47
  55fc: v_fma_f32 v74, v74, v73, v46
  5604: v_subrev_f32_e32 v76, s29, v76
  5608: v_subrev_f32_e32 v75, s28, v75
  560c: v_subrev_f32_e32 v74, s30, v74
  5610: v_mul_legacy_f32_e32 v76, v76, v76
  5614: v_fmac_f32_e32 v76, v75, v75
  5618: v_fmac_f32_e32 v76, v74, v74
  561c: v_rcp_f32_e32 v74, v76
  5620: v_fma_mix_f32 v75, v76, s71, 0 op_sel_hi:[0,1,0]
  5628: v_mul_legacy_f32_e64 v76, 0x461c4000, v76 clamp      ; 0x461c4000=10000f
  5634: v_fma_f32 v75, -v75, v75, 1.0 clamp
  563c: v_fmac_f32_e32 v44, s77, v74
  5640: v_cvt_f32_i32_e32 v74, s1
  5644: v_mul_legacy_f32_e32 v75, v75, v75
  5648: v_fma_f32 v70, v70, v74, v67
  5650: v_fmac_f32_e32 v45, v75, v76
  5654: v_fma_f32 v75, v70, v32, -v48
  565c: v_fma_f32 v74, v70, v31, -v47
  5664: v_fma_f32 v70, v70, v33, -v46
  566c: v_mul_legacy_f32_e32 v75, v75, v72
  5670: v_fmac_f32_e32 v75, v74, v71
  5674: v_fmac_f32_e32 v75, v70, v73
  5678: v_mul_legacy_f32_e64 v69, v75, v69 clamp
  5680: v_fma_f32 v70, v69, v71, v47
  5688: v_fma_f32 v71, v69, v72, v48
  5690: v_fma_f32 v69, v69, v73, v46
  5698: v_subrev_f32_e32 v70, s28, v70
  569c: v_subrev_f32_e32 v71, s29, v71
  56a0: v_subrev_f32_e32 v69, s30, v69
  56a4: v_mul_legacy_f32_e32 v71, v71, v71
  56a8: v_fmac_f32_e32 v71, v70, v70
  56ac: v_fmac_f32_e32 v71, v69, v69
  56b0: v_fma_mix_f32 v70, v71, s71, 0 op_sel_hi:[0,1,0]
  56b8: v_rcp_f32_e32 v69, v71
  56bc: v_mul_legacy_f32_e64 v71, 0x461c4000, v71 clamp      ; 0x461c4000=10000f
  56c8: v_fma_f32 v70, -v70, v70, 1.0 clamp
  56d0: v_mul_legacy_f32_e32 v70, v70, v70
  56d4: v_fmac_f32_e32 v44, s77, v69
  56d8: v_fmac_f32_e32 v45, v70, v71
  56dc: s_cbranch_scc0 -204                                  ; -> L_53b0
  56e0: v_mul_legacy_f32_e64 v47, 0x3c23d70b, s60            ; 0x3c23d70b=0.01f
  56ec: v_mul_legacy_f32_e32 v46, v47, v66
  56f0: v_mul_legacy_f32_e32 v44, v46, v44
  56f4: s_branch 0xe4                                        ; -> L_5a88
L_56f8:
  56f8: v_mov_b32_e32 v44, v67
  56fc: v_subrev_f32_e32 v46, s29, v65
  5700: v_mov_b32_e32 v48, v67
  5704: v_subrev_f32_e32 v45, s28, v64
  5708: v_subrev_f32_e32 v47, s30, v63
  570c: v_fmac_f32_e32 v44, 0x3de38e39, v68                  ; 0x3de38e39=0.1111111f
  5714: v_mul_legacy_f32_e32 v46, v46, v46
  5718: v_fmac_f32_e32 v48, 0x3e638e39, v68                  ; 0x3e638e39=0.2222222f
  5720: v_mov_b32_e32 v69, v67
  5724: v_mov_b32_e32 v70, v67
  5728: v_fma_f32 v71, v44, v32, -s29
  5730: v_fmac_f32_e32 v46, v45, v45
  5734: v_fma_f32 v45, v44, v31, -s28
  573c: v_fma_f32 v44, v44, v33, -s30
  5744: v_fma_f32 v73, v48, v32, -s29
  574c: v_mul_legacy_f32_e32 v71, v71, v71
  5750: v_fmac_f32_e32 v46, v47, v47
  5754: v_fma_f32 v72, v48, v31, -s28
  575c: v_fmac_f32_e32 v69, 0x3eaaaaab, v68                  ; 0x3eaaaaab=0.3333333f
  5764: v_fmac_f32_e32 v70, 0x3ee38e39, v68                  ; 0x3ee38e39=0.4444444f
  576c: v_fmac_f32_e32 v71, v45, v45
  5770: v_fma_f32 v45, v48, v33, -s30
  5778: v_mul_legacy_f32_e32 v48, v73, v73
  577c: v_fma_mix_f32 v73, v46, s71, 0 op_sel_hi:[0,1,0]
  5784: v_fma_f32 v47, v69, v32, -s29
  578c: v_fmac_f32_e32 v71, v44, v44
  5790: v_rcp_f32_e32 v74, v46
  5794: v_fmac_f32_e32 v48, v72, v72
  5798: v_fma_f32 v72, -v73, v73, 1.0 clamp
  57a0: v_mul_legacy_f32_e64 v46, 0x461c4000, v46 clamp      ; 0x461c4000=10000f
  57ac: v_fma_mix_f32 v73, v71, s71, 0 op_sel_hi:[0,1,0]
  57b4: v_fma_f32 v44, v69, v31, -s28
  57bc: v_fmac_f32_e32 v48, v45, v45
  57c0: v_mul_legacy_f32_e32 v45, v72, v72
  57c4: v_mul_legacy_f32_e32 v47, v47, v47
  57c8: v_fma_f32 v72, -v73, v73, 1.0 clamp
  57d0: v_rcp_f32_e32 v73, v71
  57d4: v_mul_legacy_f32_e64 v71, 0x461c4000, v71 clamp      ; 0x461c4000=10000f
  57e0: v_mul_legacy_f32_e32 v45, v45, v46
  57e4: v_fma_mix_f32 v75, v48, s71, 0 op_sel_hi:[0,1,0]
  57ec: v_mul_legacy_f32_e32 v46, v72, v72
  57f0: v_mul_legacy_f32_e32 v72, s77, v74
  57f4: v_fmac_f32_e32 v47, v44, v44
  57f8: v_fma_f32 v44, v70, v32, -s29
  5800: v_fma_f32 v69, v69, v33, -s30
  5808: v_fma_f32 v74, -v75, v75, 1.0 clamp
  5810: v_fmac_f32_e32 v45, v46, v71
  5814: v_mov_b32_e32 v71, v67
  5818: v_fmac_f32_e32 v72, s77, v73
  581c: v_fmac_f32_e32 v47, v69, v69
  5820: v_mul_legacy_f32_e32 v46, v74, v74
  5824: v_mul_legacy_f32_e64 v73, 0x461c4000, v48 clamp      ; 0x461c4000=10000f
  5830: v_fma_f32 v69, v70, v31, -s28
  5838: v_mul_legacy_f32_e32 v44, v44, v44
  583c: v_fmac_f32_e32 v71, 0x3f0e38e4, v68                  ; 0x3f0e38e4=0.5555556f
  5844: v_fma_f32 v70, v70, v33, -s30
  584c: v_fmac_f32_e32 v45, v46, v73
  5850: v_rcp_f32_e32 v48, v48
  5854: v_fmac_f32_e32 v44, v69, v69
  5858: v_fma_f32 v46, v71, v32, -s29
  5860: v_fma_mix_f32 v74, v47, s71, 0 op_sel_hi:[0,1,0]
  5868: v_fma_f32 v73, v71, v31, -s28
  5870: v_mov_b32_e32 v75, v67
  5874: v_fmac_f32_e32 v44, v70, v70
  5878: v_mul_legacy_f32_e32 v46, v46, v46
  587c: v_fma_f32 v69, -v74, v74, 1.0 clamp
  5884: v_rcp_f32_e32 v70, v47
  5888: v_fma_f32 v71, v71, v33, -s30
  5890: v_fma_mix_f32 v74, v44, s71, 0 op_sel_hi:[0,1,0]
  5898: v_fmac_f32_e32 v46, v73, v73
  589c: v_fmac_f32_e32 v72, s77, v48
  58a0: v_mul_legacy_f32_e32 v69, v69, v69
  58a4: v_mul_legacy_f32_e64 v47, 0x461c4000, v47 clamp      ; 0x461c4000=10000f
  58b0: v_fma_f32 v73, -v74, v74, 1.0 clamp
  58b8: v_fmac_f32_e32 v46, v71, v71
  58bc: v_fmac_f32_e32 v75, 0x3f2aaaab, v68                  ; 0x3f2aaaab=0.6666667f
  58c4: v_mul_legacy_f32_e64 v48, 0x461c4000, v44 clamp      ; 0x461c4000=10000f
  58d0: v_fmac_f32_e32 v45, v69, v47
  58d4: v_mul_legacy_f32_e32 v47, v73, v73
  58d8: v_fmac_f32_e32 v72, s77, v70
  58dc: v_fma_f32 v69, v75, v32, -s29
  58e4: v_fma_mix_f32 v70, v46, s71, 0 op_sel_hi:[0,1,0]
  58ec: v_rcp_f32_e32 v44, v44
  58f0: v_fmac_f32_e32 v45, v47, v48
  58f4: v_fma_f32 v47, v75, v31, -s28
  58fc: v_mul_legacy_f32_e32 v48, v69, v69
  5900: v_fma_f32 v69, -v70, v70, 1.0 clamp
  5908: v_mov_b32_e32 v70, v67
  590c: v_rcp_f32_e32 v71, v46
  5910: v_mul_legacy_f32_e64 v46, 0x461c4000, v46 clamp      ; 0x461c4000=10000f
  591c: v_fmac_f32_e32 v48, v47, v47
  5920: v_mul_legacy_f32_e32 v47, v69, v69
  5924: v_fmac_f32_e32 v70, 0x3f471c72, v68                  ; 0x3f471c72=0.7777778f
  592c: v_fmac_f32_e32 v72, s77, v44
  5930: v_fma_f32 v73, v75, v33, -s30
  5938: v_fmac_f32_e32 v45, v47, v46
  593c: v_mov_b32_e32 v46, v67
  5940: v_fma_f32 v44, v70, v32, -s29
  5948: v_fmac_f32_e32 v48, v73, v73
  594c: v_fma_f32 v69, v70, v31, -s28
  5954: v_fmac_f32_e32 v72, s77, v71
  5958: v_fmac_f32_e32 v46, 0x3f638e39, v68                  ; 0x3f638e39=0.8888889f
  5960: v_mul_legacy_f32_e32 v44, v44, v44
  5964: v_fma_mix_f32 v47, v48, s71, 0 op_sel_hi:[0,1,0]
  596c: v_add_f32_e32 v67, v68, v67
  5970: v_fma_f32 v70, v70, v33, -s30
  5978: v_fma_f32 v71, v46, v32, -s29
  5980: v_fmac_f32_e32 v44, v69, v69
  5984: v_fma_f32 v47, -v47, v47, 1.0 clamp
  598c: v_fma_f32 v68, v46, v31, -s28
  5994: v_rcp_f32_e32 v69, v48
  5998: v_mul_legacy_f32_e64 v48, 0x461c4000, v48 clamp      ; 0x461c4000=10000f
  59a4: v_fmac_f32_e32 v44, v70, v70
  59a8: v_mul_legacy_f32_e32 v70, v71, v71
  59ac: v_fma_f32 v71, v67, v32, -s29
  59b4: v_mul_legacy_f32_e32 v47, v47, v47
  59b8: v_fma_f32 v46, v46, v33, -s30
  59c0: v_fma_mix_f32 v73, v44, s71, 0 op_sel_hi:[0,1,0]
  59c8: v_fmac_f32_e32 v70, v68, v68
  59cc: v_fma_f32 v68, v67, v31, -s28
  59d4: v_mul_legacy_f32_e32 v71, v71, v71
  59d8: v_fmac_f32_e32 v45, v47, v48
  59dc: v_fma_f32 v47, -v73, v73, 1.0 clamp
  59e4: v_fmac_f32_e32 v70, v46, v46
  59e8: v_fma_f32 v46, v67, v33, -s30
  59f0: v_fmac_f32_e32 v71, v68, v68
  59f4: v_rcp_f32_e32 v48, v44
  59f8: v_fmac_f32_e32 v72, s77, v69
  59fc: v_fma_mix_f32 v67, v70, s71, 0 op_sel_hi:[0,1,0]
  5a04: v_mul_legacy_f32_e32 v47, v47, v47
  5a08: v_mul_legacy_f32_e64 v44, 0x461c4000, v44 clamp      ; 0x461c4000=10000f
  5a14: v_fmac_f32_e32 v71, v46, v46
  5a18: v_rcp_f32_e32 v46, v70
  5a1c: v_fma_f32 v67, -v67, v67, 1.0 clamp
  5a24: v_fmac_f32_e32 v45, v47, v44
  5a28: v_fmac_f32_e32 v72, s77, v48
  5a2c: v_fma_mix_f32 v44, v71, s71, 0 op_sel_hi:[0,1,0]
  5a34: v_rcp_f32_e32 v47, v71
  5a38: v_mul_legacy_f32_e32 v48, v67, v67
  5a3c: v_mul_legacy_f32_e64 v67, 0x461c4000, v70 clamp      ; 0x461c4000=10000f
  5a48: v_fmac_f32_e32 v72, s77, v46
  5a4c: v_fma_f32 v44, -v44, v44, 1.0 clamp
  5a54: v_mul_legacy_f32_e64 v46, 0x3c23d70b, s60            ; 0x3c23d70b=0.01f
  5a60: v_fmac_f32_e32 v45, v48, v67
  5a64: v_mul_legacy_f32_e64 v48, 0x461c4000, v71 clamp      ; 0x461c4000=10000f
  5a70: v_mul_legacy_f32_e32 v44, v44, v44
  5a74: v_fmac_f32_e32 v72, s77, v47
  5a78: v_mul_legacy_f32_e32 v46, v46, v66
  5a7c: v_fmac_f32_e32 v45, v44, v48
  5a80: v_mul_legacy_f32_e32 v44, v46, v72
  5a84: s_nop 0
L_5a88:
  5a88: v_mul_legacy_f32_e32 v44, v44, v45
  5a8c: s_branch 40                                          ; -> L_5b30
L_5a90:
  5a90: v_mul_legacy_f32_e32 v44, v68, v32
  5a94: v_mul_legacy_f32_e32 v45, v68, v31
  5a98: v_sub_f32_e32 v48, s29, v65
  5a9c: v_mul_legacy_f32_e32 v47, v68, v33
  5aa0: v_sub_f32_e32 v67, s28, v64
  5aa4: v_mul_legacy_f32_e32 v46, v44, v44
  5aa8: v_sub_f32_e32 v68, s30, v63
  5aac: v_mul_legacy_f32_e32 v48, v48, v44
  5ab0: v_fmac_f32_e32 v46, v45, v45
  5ab4: v_fmac_f32_e32 v48, v67, v45
  5ab8: v_fmac_f32_e32 v46, v47, v47
  5abc: v_fmac_f32_e32 v48, v68, v47
  5ac0: v_rcp_f32_e32 v46, v46
  5ac4: v_mul_legacy_f32_e64 v46, v48, v46 clamp
  5acc: v_fma_f32 v44, v46, v44, v65
  5ad4: v_fma_f32 v45, v46, v45, v64
  5adc: v_fma_f32 v46, v46, v47, v63
  5ae4: v_subrev_f32_e32 v44, s29, v44
  5ae8: v_subrev_f32_e32 v45, s28, v45
  5aec: v_subrev_f32_e32 v46, s30, v46
  5af0: v_mul_legacy_f32_e32 v44, v44, v44
  5af4: v_fmac_f32_e32 v44, v45, v45
  5af8: v_fmac_f32_e32 v44, v46, v46
  5afc: v_rcp_f32_e32 v45, v44
  5b00: v_fma_mix_f32 v46, v44, s71, 0 op_sel_hi:[0,1,0]
  5b08: v_mul_legacy_f32_e64 v44, 0x461c4000, v44 clamp      ; 0x461c4000=10000f
  5b14: v_fma_f32 v46, -v46, v46, 1.0 clamp
  5b1c: v_mul_legacy_f32_e32 v45, v45, v66
  5b20: v_mul_legacy_f32_e32 v46, v46, v46
  5b24: s_nop 0
L_5b28:
  5b28: v_mul_legacy_f32_e32 v45, v46, v45
  5b2c: v_mul_legacy_f32_e32 v44, v45, v44
L_5b30:
  5b30: v_sub_f32_e32 v45, s29, v65
  5b34: v_sub_f32_e32 v46, s29, v59
  5b38: v_sub_f32_e32 v47, s28, v64
  5b3c: v_sub_f32_e32 v48, s28, v58
  5b40: v_sub_f32_e32 v63, s30, v63
  5b44: v_mul_legacy_f32_e32 v64, v45, v45
  5b48: v_mul_legacy_f32_e32 v65, v46, v46
  5b4c: v_sub_f32_e32 v66, s30, v56
  5b50: s_mov_b32 s1, 0xbfcccccd                             ; 0xbfcccccd=-1.6f
  5b58: v_fma_mix_f32 v44, v44, s70, 0 op_sel_hi:[0,1,0]
  5b60: v_fmac_f32_e32 v64, v47, v47
  5b64: v_fmac_f32_e32 v65, v48, v48
  5b68: v_fmac_f32_e32 v64, v63, v63
  5b6c: v_fmac_f32_e32 v65, v66, v66
  5b70: v_rsq_f32_e32 v64, v64
  5b74: v_rsq_f32_e32 v65, v65
  5b78: v_mul_legacy_f32_e32 v45, v64, v45
  5b7c: v_mul_legacy_f32_e32 v47, v64, v47
  5b80: v_mul_legacy_f32_e32 v63, v64, v63
  5b84: v_mul_legacy_f32_e32 v46, v65, v46
  5b88: v_mul_legacy_f32_e32 v45, v45, v32
  5b8c: v_mul_legacy_f32_e32 v48, v65, v48
  5b90: v_mul_legacy_f32_e32 v64, v65, v66
  5b94: v_mul_legacy_f32_e32 v46, v46, v32
  5b98: v_fmac_f32_e32 v45, v47, v31
  5b9c: v_mul_legacy_f32_e32 v47, 0xbfb8aa3b, v17            ; 0xbfb8aa3b=-1.442695f
  5ba4: v_fmac_f32_e32 v46, v48, v31
  5ba8: v_fmac_f32_e32 v45, v63, v33
  5bac: v_max3_f32 v48, v28, v27, v26
  5bb4: v_fmac_f32_e32 v46, v64, v33
  5bb8: v_max_f32_e64 v45, |v45|, |v46|
  5bc0: v_sub_f32_e32 v46, v49, v54
  5bc4: v_fma_f32 v45, v45, s1, 0x3fd1eb86                   ; 0x3fd1eb86=1.64f
  5bd0: v_max_f32_e32 v46, 0, v46
  5bd4: v_log_f32_e32 v45, v45
  5bd8: v_mul_legacy_f32_e32 v46, v47, v46
  5bdc: v_max_f32_e32 v47, 0x358637bd, v17                   ; 0x358637bd=1e-06f
  5be4: v_exp_f32_e32 v46, v46
  5be8: v_mul_legacy_f32_e32 v45, 0x3fc00000, v45            ; 0x3fc00000=1.5f
  5bf0: v_rcp_f32_e32 v47, v47
  5bf4: v_exp_f32_e32 v45, v45
  5bf8: v_sub_f32_e32 v46, 1.0, v46
  5bfc: v_rcp_f32_e32 v45, v45
  5c00: v_mul_legacy_f32_e32 v45, 0x3ceaaef8, v45            ; 0x3ceaaef8=0.02864788f
  5c08: v_mul_legacy_f32_e32 v44, v44, v45
  5c0c: v_max_f32_e32 v45, 0x38d1b717, v29                   ; 0x38d1b717=0.0001f
  5c14: v_mul_legacy_f32_e32 v44, v46, v44
  5c18: v_add_f32_e32 v45, v48, v45
  5c1c: v_mul_legacy_f32_e32 v44, v44, v47
  5c20: v_rcp_f32_e32 v45, v45
  5c24: s_waitcnt vmcnt(0)
  5c28: v_mul_legacy_f32_e32 v46, v44, v50
  5c2c: v_mul_legacy_f32_e32 v47, v44, v51
  5c30: v_mul_legacy_f32_e32 v44, v44, v52
  5c34: v_max3_f32 v44, v46, v47, v44
  5c3c: v_mul_legacy_f32_e64 v44, v44, v45 clamp
  5c44: v_mul_legacy_f32_e32 v45, v44, v44
  5c48: v_fmaak_f32 v44, -2.0, v44, 0x40400000               ; 0x40400000=3f
  5c50: v_mul_legacy_f32_e32 v44, v45, v44
  5c54: v_mul_legacy_f32_e32 v45, 0x3d020821, v55            ; 0x3d020821=0.03174603f
  5c5c: v_sqrt_f32_e32 v44, v44
  5c60: v_mul_legacy_f32_e32 v45, v45, v62
  5c64: v_sqrt_f32_e32 v44, v44
  5c68: v_mul_legacy_f32_e32 v44, v45, v44
  5c6c: v_rndne_f32_e32 v44, v44
  5c70: v_max_f32_e32 v47, 2.0, v44
  5c74: s_nop 0
L_5c78:
  5c78: v_mov_b32_e32 v55, 0
  5c7c: s_andn2_b32 vcc_lo, exec_lo, s31
  5c80: s_cbranch_vccnz 25                                   ; -> L_5ce8
  5c84: s_nop 0
  5c88: v_subrev_f32_e32 v44, s29, v61
  5c8c: v_subrev_f32_e32 v45, s29, v59
  5c90: v_subrev_f32_e32 v46, s28, v60
  5c94: v_subrev_f32_e32 v48, s28, v58
  5c98: v_subrev_f32_e32 v55, s30, v57
  5c9c: v_mul_legacy_f32_e32 v44, v44, v44
  5ca0: v_mul_legacy_f32_e32 v45, v45, v45
  5ca4: v_subrev_f32_e32 v56, s30, v56
  5ca8: s_mov_b32 s1, 0xbf4ccccd                             ; 0xbf4ccccd=-0.8f
  5cb0: v_fmac_f32_e32 v44, v46, v46
  5cb4: v_fmac_f32_e32 v45, v48, v48
  5cb8: v_fmac_f32_e32 v44, v55, v55
  5cbc: v_fmac_f32_e32 v45, v56, v56
  5cc0: v_sqrt_f32_e32 v44, v44
  5cc4: v_sqrt_f32_e32 v45, v45
  5cc8: v_add_f32_e32 v45, v45, v44
  5ccc: v_rcp_f32_e32 v45, v45
  5cd0: v_mul_legacy_f32_e32 v46, v44, v45
  5cd4: v_fmac_f32_e64 v46, v44, v45 clamp
  5cdc: v_fma_f32 v55, v46, s1, 0x3f4ccccd                   ; 0x3f4ccccd=0.8f
L_5ce8:
  5ce8: v_mov_b32_e32 v44, 0
  5cec: v_cmp_lt_f32_e32 vcc_lo, 0, v47
  5cf0: v_cmp_lt_f32_e64 s1, v54, v49
  5cf8: v_mov_b32_e32 v48, 0
  5cfc: v_mov_b32_e32 v46, v44
  5d00: v_mov_b32_e32 v45, v44
  5d04: s_and_b32 s1, s1, vcc_lo
  5d08: s_and_saveexec_b32 s39, s1
  5d0c: s_cbranch_execz 0x96a                                ; -> L_82b8
  5d10: v_mov_b32_e32 v44, 0
  5d14: v_mov_b32_e32 v48, 0
  5d18: s_mov_b32 s53, exec_lo
  5d1c: s_mov_b32 s54, exec_lo
  5d20: s_mov_b32 s55, 0
  5d24: v_mov_b32_e32 v46, v44
  5d28: v_mov_b32_e32 v45, v44
  5d2c: s_branch 2                                           ; -> L_5d38
L_5d30:
  5d30: s_and_b32 exec_lo, s1, s54
  5d34: v_mov_b32_e32 v54, v56
L_5d38:
  5d38: v_cvt_f32_i32_e32 v59, s55
  5d3c: v_rcp_f32_e32 v58, v47
  5d40: v_sub_f32_e32 v56, v49, v54
  5d44: v_cmp_lt_f32_e32 vcc_lo, 0, v55
  5d48: v_add_f32_e32 v60, 1.0, v59
  5d4c: v_sqrt_f32_e64 v57, |v55|
  5d54: v_mul_legacy_f32_e64 v58, v60, v58 clamp
  5d5c: s_and_saveexec_b32 s1, vcc_lo
  5d60: v_sub_f32_e32 v60, 1.0, v57
  5d64: v_rcp_f32_e32 v60, v60
  5d68: s_andn2_b32 exec_lo, s1, exec_lo
  5d6c: s_nop 0
  5d70: v_sub_f32_e32 v60, 1.0, v57
  5d74: s_nop 0
  5d78: s_mov_b32 exec_lo, s1
  5d7c: v_sub_f32_e32 v61, 1.0, v58
  5d80: v_cmp_gt_f32_e64 s1, 1.0, v58
  5d88: v_fma_f32 v60, v60, v61, v58
  5d90: v_rcp_f32_e32 v61, v47
  5d94: v_rcp_f32_e32 v60, v60
  5d98: v_mul_legacy_f32_e64 v59, v59, v61 clamp
  5da0: v_mul_legacy_f32_e32 v60, v58, v60
  5da4: v_cndmask_b32_e64 v58, 1.0, v60, s1
  5dac: v_max_f32_e64 v58, v58, v58 clamp
  5db4: s_and_saveexec_b32 s1, vcc_lo
  5db8: v_sub_f32_e32 v57, 1.0, v57
  5dbc: v_rcp_f32_e32 v57, v57
  5dc0: s_andn2_b32 exec_lo, s1, exec_lo
  5dc4: s_nop 0
  5dc8: v_sub_f32_e32 v57, 1.0, v57
  5dcc: s_nop 0
  5dd0: s_mov_b32 exec_lo, s1
  5dd4: v_sub_f32_e32 v60, 1.0, v59
  5dd8: s_load_dwordx4 s[8:11], s[96:97], 0x1e0
  5de0: s_load_dwordx4 s[16:19], s[4:5], 0xca0
  5de8: v_cmp_gt_f32_e32 vcc_lo, 1.0, v59
  5dec: s_load_dwordx4 s[12:15], s[4:5], 0x120
  5df4: v_fma_f32 v57, v57, v60, v59
  5dfc: v_mov_b32_e32 v87, 0
  5e00: v_max3_f32 v85, 0, 0, 0
  5e08: v_mul_legacy_f32_e32 v77, v54, v19
  5e0c: v_mul_legacy_f32_e32 v79, v54, v18
  5e10: v_rcp_f32_e32 v57, v57
  5e14: v_mul_legacy_f32_e32 v78, v54, v25
  5e18: v_mov_b32_e32 v74, v87
  5e1c: v_mov_b32_e32 v75, v87
  5e20: v_mov_b32_e32 v61, v87
  5e24: v_mov_b32_e32 v62, v87
  5e28: v_mov_b32_e32 v64, v87
  5e2c: v_mov_b32_e32 v65, v87
  5e30: v_mov_b32_e32 v66, v87
  5e34: v_mov_b32_e32 v67, v87
  5e38: v_mul_legacy_f32_e32 v57, v59, v57
  5e3c: s_waitcnt lgkmcnt(0)
  5e40: s_buffer_load_dwordx4 s[8:11], s[8:11], 0xc0
  5e48: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x480
  5e50: s_mov_b32 s1, exec_lo
  5e54: s_waitcnt lgkmcnt(0)
  5e58: s_buffer_load_dword s11, s[12:15], 0x6dc
  5e60: v_cndmask_b32_e32 v57, 1.0, v57, vcc_lo
  5e64: v_max_f32_e64 v57, v57, v57 clamp
  5e6c: v_sub_f32_e32 v57, v58, v57
  5e70: v_mul_legacy_f32_e32 v57, v57, v53
  5e74: v_mul_legacy_f32_e32 v63, s2, v85
  5e78: v_min_f32_e32 v60, v57, v56
  5e7c: v_fma_f32 v68, v60, v34, v54
  5e84: v_add_f32_e32 v56, v60, v54
  5e88: v_mul_legacy_f32_e32 v58, v68, v19
  5e8c: v_mul_legacy_f32_e32 v81, v56, v19
  5e90: v_mul_legacy_f32_e32 v83, v56, v18
  5e94: v_mul_legacy_f32_e32 v82, v56, v25
  5e98: v_mul_legacy_f32_e32 v59, v68, v18
  5e9c: v_mul_legacy_f32_e32 v57, v68, v25
  5ea0: v_fma_f32 v76, v68, v19, -s8
  5ea8: v_fma_f32 v80, v68, v18, -s9
  5eb0: v_fma_f32 v84, v68, v25, -s10
  5eb8: s_waitcnt lgkmcnt(0)
  5ebc: v_cmpx_gt_f32_e32 s11, v84
  5ec0: s_cbranch_execz 0x79                                 ; -> L_60a8
  5ec4: s_nop 0
  5ec8: s_load_dwordx4 s[8:11], s[4:5], 0xca0
  5ed0: v_mov_b32_e32 v64, 0
  5ed4: s_waitcnt lgkmcnt(0)
  5ed8: s_buffer_load_dword s2, s[8:11], 0x7bc
  5ee0: s_buffer_load_dwordx2 s[8:9], s[8:11], 0xa40
  5ee8: s_waitcnt lgkmcnt(0)
  5eec: v_fma_f32 v61, v68, s8, s9 clamp
  5ef4: v_mul_legacy_f32_e32 v62, s2, v61
  5ef8: v_mov_b32_e32 v61, v64
  5efc: s_mov_b32 s2, exec_lo
  5f00: v_cmpx_lt_f32_e32 0, v62
  5f04: s_cbranch_execz 30                                   ; -> L_5f80
  5f08: s_load_dwordx4 s[8:11], s[4:5], 0xca0
  5f10: s_mov_b32 s16, 0
  5f14: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  5f1c: s_mov_b32 s19, 0
  5f20: s_waitcnt lgkmcnt(0)
  5f24: s_buffer_load_dwordx4 s[20:23], s[8:11], 0x7f0
  5f2c: s_buffer_load_dword s17, s[8:11], 0xa58
  5f34: s_load_dwordx8 s[8:15], s[4:5], 0x300
  5f3c: s_waitcnt lgkmcnt(0)
  5f40: v_mov_b32_e32 v61, s22
  5f44: v_fma_f32 v64, s17, v76, s20
  5f4c: v_fma_f32 v65, s17, v80, s21
  5f54: v_fmac_f32_e32 v61, s17, v84
  5f58: s_mov_b32 s17, 0xc00000
  5f60: image_sample_lz v[64:65], [v64,v65,v61], s[8:15], s[16:19] dmask:0x3 dim:SQ_RSRC_IMG_3D
  5f6c: s_waitcnt vmcnt(0)
  5f70: v_add_f32_e32 v61, -0.5, v64
  5f74: v_add_f32_e32 v64, -0.5, v65
  5f78: v_mul_legacy_f32_e32 v61, v61, v62
  5f7c: v_mul_legacy_f32_e32 v64, v64, v62
L_5f80:
  5f80: s_mov_b32 exec_lo, s2
  5f84: s_load_dwordx4 s[16:19], s[4:5], 0xca0
  5f8c: v_add_f32_e32 v62, v61, v76
  5f90: v_add_f32_e32 v64, v64, v80
  5f94: s_movk_i32 s20, 0x1b6
  5f98: s_mov_b32 s21, 0xc00000
  5fa0: v_sub_f32_e64 v61, -v84, v61
  5fa8: v_mov_b32_e32 v87, 0
  5fac: v_mov_b32_e32 v74, v87
  5fb0: v_mov_b32_e32 v75, v87
  5fb4: s_waitcnt lgkmcnt(0)
  5fb8: s_buffer_load_dwordx2 s[22:23], s[16:19], 0x210
  5fc0: s_buffer_load_dwordx2 s[28:29], s[16:19], 0x220
  5fc8: s_load_dwordx8 s[8:15], s[4:5], 0x320
  5fd0: s_buffer_load_dword s2, s[16:19], 0xa7c
  5fd8: s_waitcnt lgkmcnt(0)
  5fdc: v_sub_f32_e64 v65, 1.0, s29
  5fe4: v_fma_f32 v62, s22, v62, s28
  5fec: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  5ff4: v_fmac_f32_e64 v65, -s23, v64
  5ffc: s_mov_b32 s23, 0
  6000: v_mov_b32_e32 v64, v87
  6004: image_sample_lz v[65:66], [v62,v65], s[8:15], s[20:23] dmask:0x5 dim:SQ_RSRC_IMG_2D
  6010: v_add_f32_e64 v62, 0x33d6bf95, s2                    ; 0x33d6bf95=1e-07f
  601c: s_mov_b32 s2, exec_lo
  6020: v_rcp_f32_e32 v62, v62
  6024: s_waitcnt vmcnt(0)
  6028: v_add_f32_e32 v61, v61, v65
  602c: v_mov_b32_e32 v65, v87
  6030: v_mul_legacy_f32_e64 v67, v61, v62 clamp
  6038: v_mov_b32_e32 v61, v87
  603c: v_mov_b32_e32 v62, v87
  6040: v_mul_legacy_f32_e32 v69, v67, v66
  6044: v_mov_b32_e32 v66, v87
  6048: v_mov_b32_e32 v67, v87
  604c: v_cmpx_lt_f32_e32 0, v69
  6050: s_cbranch_execz 21                                   ; -> L_60a8
  6054: s_nop 0
  6058: s_load_dwordx4 s[8:11], s[4:5], 0xca0
  6060: s_waitcnt lgkmcnt(0)
  6064: s_buffer_load_dwordx2 s[16:17], s[8:11], 0x2d0
  606c: s_buffer_load_dwordx4 s[12:15], s[8:11], 0x330
  6074: s_buffer_load_dwordx4 s[8:11], s[8:11], 0x390
  607c: s_waitcnt lgkmcnt(0)
  6080: v_mul_legacy_f32_e32 v67, s12, v69
  6084: v_mul_legacy_f32_e32 v66, s13, v69
  6088: v_mul_legacy_f32_e32 v65, s14, v69
  608c: v_mul_legacy_f32_e32 v64, s8, v69
  6090: v_mul_legacy_f32_e32 v62, s9, v69
  6094: v_mul_legacy_f32_e32 v61, s10, v69
  6098: v_max3_f32 v87, v67, v66, v65
  60a0: v_mul_legacy_f32_e32 v75, s16, v87
  60a4: v_mul_legacy_f32_e32 v74, s17, v87
L_60a8:
  60a8: s_mov_b32 exec_lo, s1
  60ac: s_load_dwordx4 s[28:31], s[4:5], 0xca0
  60b4: v_mov_b32_e32 v93, 0
  60b8: v_subrev_f32_e32 v68, s66, v68
  60bc: v_add_f32_e32 v86, v87, v85
  60c0: v_fmac_f32_e32 v63, s3, v87
  60c4: s_mov_b32 s2, exec_lo
  60c8: v_mov_b32_e32 v73, v93
  60cc: v_mul_legacy_f32_e64 v88, v68, v35 clamp
  60d4: v_mov_b32_e32 v72, v93
  60d8: v_mov_b32_e32 v71, v93
  60dc: v_mov_b32_e32 v70, v93
  60e0: v_mov_b32_e32 v69, v93
  60e4: v_mov_b32_e32 v68, v93
  60e8: s_waitcnt lgkmcnt(0)
  60ec: s_buffer_load_dwordx8 s[8:15], s[28:31], 0x1f0
  60f4: s_waitcnt lgkmcnt(0)
  60f8: v_mul_legacy_f32_e32 v85, s15, v87
  60fc: v_cmpx_gt_f32_e32 0x3f800001, v88                    ; 0x3f800001=1f
  6104: s_cbranch_execz 0x172                                ; -> L_66d0
  6108: v_mul_legacy_f32_e32 v68, 0x42000000, v88            ; 0x42000000=32f
  6110: s_load_dwordx8 s[8:15], s[4:5], 0x740
  6118: v_cvt_u32_f32_e32 v68, v68
  611c: v_lshlrev_b32_e32 v69, 1, v68
  6120: v_lshl_add_u32 v87, v68, 2, v69
  6128: v_add_nc_u32_e32 v68, 5, v87
  612c: s_waitcnt lgkmcnt(0)
  6130: image_load v68, [v14,v12,v68], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  613c: s_or_saveexec_b32 s1, -1
  6140: s_waitcnt vmcnt(0)
  6144: v_cndmask_b32_e64 v2, 0, v68, s1
  614c: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  6154: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  615c: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  6164: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  616c: v_permlanex16_b32 v3, v2, 0, 0
  6174: v_or_b32_e32 v2, v3, v2
  6178: v_readlane_b32 s3, v2, 0
  6180: s_mov_b32 exec_lo, s1
  6184: v_mov_b32_e32 v93, 0
  6188: s_cmp_eq_u32 s3, 0
  618c: s_cbranch_scc1 0x14a                                 ; -> L_66b8
  6190: v_cmp_ne_u32_e64 s8, s3, 0
  6198: s_flbit_i32_b32 s1, s3
  619c: v_mov_b32_e32 v93, 0
  61a0: v_cndmask_b32_e64 v68, 32, s1, s8
  61a8: s_ff1_i32_b32 s1, s3
  61ac: v_sub_nc_u32_e32 v88, 31, v68
  61b0: v_cmp_gt_u32_e32 vcc_lo, s1, v88
  61b4: s_cbranch_vccnz 0x140                                ; -> L_66b8
  61b8: v_mov_b32_e32 v93, 0
  61bc: v_mov_b32_e32 v89, s1
  61c0: v_mov_b32_e32 v68, v93
  61c4: v_mov_b32_e32 v69, v93
  61c8: v_mov_b32_e32 v70, v93
  61cc: v_mov_b32_e32 v71, v93
  61d0: v_mov_b32_e32 v72, v93
  61d4: v_mov_b32_e32 v73, v93
  61d8: s_branch 3                                           ; -> L_61e8
  61dc: s_nop 0
L_61e0:
  61e0: v_mov_b32_e32 v89, s1
  61e4: s_nop 0
L_61e8:
  61e8: s_load_dwordx8 s[8:15], s[4:5], 0x740
  61f0: v_readfirstlane_b32 s3, v89
  61f4: v_add_nc_u32_e32 v89, s3, v87
  61f8: s_waitcnt lgkmcnt(0)
  61fc: image_load v89, [v14,v12,v89], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  6208: s_or_saveexec_b32 s1, -1
  620c: s_waitcnt vmcnt(0)
  6210: v_cndmask_b32_e64 v2, 0, v89, s1
  6218: v_or_b32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  6220: v_or_b32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  6228: v_or_b32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  6230: v_or_b32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  6238: v_permlanex16_b32 v3, v2, 0, 0
  6240: v_or_b32_e32 v2, v3, v2
  6244: v_readlane_b32 s8, v2, 0
  624c: s_mov_b32 exec_lo, s1
  6250: s_cmp_eq_u32 s8, 0
  6254: s_cbranch_scc1 0x114                                 ; -> L_66a8
  6258: v_mov_b32_e32 v89, s8
  625c: s_branch 2                                           ; -> L_6268
L_6260:
  6260: v_mov_b32_e32 v89, s32
  6264: s_nop 0
L_6268:
  6268: s_load_dwordx4 s[8:11], s[4:5], 0xa0
  6270: v_readfirstlane_b32 s44, v89
  6274: s_lshl_b32 s12, s3, 5
  6278: s_load_dwordx4 s[32:35], s[4:5], 0xc80
  6280: s_ff1_i32_b32 s1, s44
  6284: s_add_i32 s45, s1, s12
  6288: s_and_b32 s1, s1, 31
  628c: s_lshl_b32 s12, s45, 1
  6290: s_mul_i32 s45, s45, 9
  6294: s_or_b32 s13, s12, 1
  6298: v_mov_b32_e32 v89, s12
  629c: v_mov_b32_e32 v90, s13
  62a0: s_add_i32 s13, s45, 2
  62a4: s_add_i32 s12, s45, 7
  62a8: s_add_i32 s14, s45, 3
  62ac: s_lshl_b32 s13, s13, 4
  62b0: s_lshl_b32 s46, s14, 4
  62b4: s_waitcnt lgkmcnt(0)
  62b8: buffer_load_format_xyz v[94:96], v89, s[8:11], 0 idxen
  62c0: buffer_load_format_xyz v[89:91], v90, s[8:11], 0 idxen
  62c8: s_lshl_b32 s12, s12, 4
  62cc: s_buffer_load_dwordx4 s[40:43], s[32:35], s13
  62d4: v_nop
  62d8: s_buffer_load_dwordx16 s[8:23], s[32:35], s12
  62e0: s_or_b32 s46, s46, 4
  62e4: s_buffer_load_dwordx4 s[32:35], s[32:35], s46
  62ec: s_waitcnt lgkmcnt(0)
  62f0: s_lshl_b32 s35, 1, s1
  62f4: v_subrev_f32_e32 v92, s40, v58
  62f8: v_subrev_f32_e32 v99, s41, v59
  62fc: v_subrev_f32_e32 v100, s42, v57
  6300: v_mov_b32_e32 v97, s22
  6304: v_cmp_lg_f32_e64 vcc_lo, s22, 0
  630c: v_mul_legacy_f32_e32 v98, s10, v92
  6310: v_mul_legacy_f32_e32 v101, s9, v92
  6314: v_mul_legacy_f32_e32 v92, s8, v92
  6318: s_bfe_u32 s8, s34, 0x10002
  6320: v_cndmask_b32_e32 v97, 0x38d1b717, v97, vcc_lo       ; 0x38d1b717=0.0001f
  6328: v_fmac_f32_e32 v98, s14, v99
  632c: v_fmac_f32_e32 v101, s13, v99
  6330: v_fmac_f32_e32 v92, s12, v99
  6334: s_cmp_eq_u32 s8, 1
  6338: v_add_f32_e32 v102, v97, v97
  633c: v_fmac_f32_e32 v98, s18, v100
  6340: v_fmac_f32_e32 v101, s17, v100
  6344: v_fmac_f32_e32 v92, s16, v100
  6348: v_fma_f32 v103, s21, v98, 1.0
  6350: v_mul_legacy_f32_e32 v104, 4.0, v101
  6354: v_fmac_f32_e64 v103, -s22, v101
  635c: v_mul_legacy_f32_e32 v101, v103, v103
  6360: v_fmac_f32_e32 v101, v104, v97
  6364: v_sqrt_f32_e32 v97, v101
  6368: v_rcp_f32_e32 v101, v102
  636c: v_sub_f32_e32 v97, v97, v103
  6370: v_mul_legacy_f32_e32 v97, v97, v101
  6374: v_fma_f32 v101, v97, s22, 1.0
  637c: v_rcp_f32_e32 v101, v101
  6380: v_mul_legacy_f32_e32 v98, v98, v101
  6384: v_fma_f32 v101, v97, s23, 1.0
  638c: v_fmac_f32_e32 v101, s20, v98
  6390: v_rcp_f32_e32 v99, v101
  6394: v_mul_legacy_f32_e32 v99, v92, v99
  6398: s_cbranch_scc0 9                                     ; -> L_63c0
  639c: s_nop 0
  63a0: v_and_b32_e32 v101, 0x7fffffff, v99
  63a8: v_and_b32_e32 v100, 0x7fffffff, v97
  63b0: v_and_b32_e32 v92, 0x7fffffff, v98
  63b8: s_branch 7                                           ; -> L_63d8
  63bc: s_nop 0
L_63c0:
  63c0: v_mul_legacy_f32_e32 v92, v97, v97
  63c4: v_fmac_f32_e32 v92, v98, v98
  63c8: v_fmac_f32_e32 v92, v99, v99
  63cc: v_sqrt_f32_e32 v92, v92
  63d0: v_mov_b32_e32 v100, v92
  63d4: v_mov_b32_e32 v101, v92
L_63d8:
  63d8: v_fma_f32 v101, s11, -v101, s11 clamp
  63e0: s_load_dwordx4 s[8:11], s[4:5], 0xc80
  63e8: v_fma_f32 v100, s15, -v100, s15 clamp
  63f0: v_fma_f32 v92, s19, -v92, s19 clamp
  63f8: s_add_i32 s1, s45, 6
  63fc: v_log_f32_e32 v101, v101
  6400: s_lshl_b32 s1, s1, 4
  6404: s_or_b32 s1, s1, 12
  6408: v_log_f32_e32 v100, v100
  640c: v_log_f32_e32 v92, v92
  6410: v_fma_mix_f32 v101, v101, s43, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  6418: v_fma_mix_f32 v100, v100, s43, 0 op_sel_hi:[0,1,0]
  6420: s_waitcnt lgkmcnt(0)
  6424: s_buffer_load_dword s1, s[8:11], s1
  642c: v_exp_f32_e64 v101, v101 clamp
  6434: s_lshr_b32 s8, s32, 16
  6438: v_fma_mix_f32 v92, v92, s34, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  6440: v_exp_f32_e64 v100, v100 clamp
  6448: v_mul_legacy_f32_e32 v101, 0x3b808081, v101          ; 0x3b808081=0.003921569f
  6450: v_exp_f32_e64 v92, v92 clamp
  6458: v_mul_legacy_f32_e32 v102, v101, v100
  645c: v_cvt_f32_f16_e32 v101, s8
  6460: v_cvt_f32_f16_e32 v100, s32
  6464: s_xor_b32 s32, s35, s44
  6468: s_waitcnt lgkmcnt(0)
  646c: v_cvt_f32_ubyte0_e32 v103, s1
  6470: v_mul_legacy_f32_e32 v92, v102, v92
  6474: v_cmp_le_f32_e32 vcc_lo, 0x461c4000, v101            ; 0x461c4000=10000f
  647c: v_cmp_eq_f32_e64 s1, 0, v100
  6484: v_mul_legacy_f32_e32 v92, v92, v103
  6488: s_or_b32 s8, vcc_lo, s1
  648c: s_add_i32 s1, s45, 4
  6490: s_and_b32 vcc_lo, exec_lo, s8
  6494: v_mov_b32_e32 v102, v92
  6498: s_lshl_b32 s1, s1, 4
  649c: s_cbranch_vccnz 38                                   ; -> L_6538
  64a0: s_load_dwordx4 s[8:11], s[4:5], 0xc80
  64a8: s_mov_b32 s16, 0
  64ac: s_mov_b32 s17, 0xc00000
  64b4: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  64bc: s_mov_b32 s19, 0
  64c0: s_waitcnt lgkmcnt(0)
  64c4: s_buffer_load_dwordx4 s[20:23], s[8:11], s1
  64cc: s_load_dwordx8 s[8:15], s[4:5], 0x560
  64d4: s_waitcnt lgkmcnt(0)
  64d8: v_fma_mix_f32 v99, s20, v99, s20 op_sel:[1,0,0] op_sel_hi:[1,0,1]
  64e0: v_fma_mix_f32 v97, s23, v97, s21 op_sel:[1,0,1] op_sel_hi:[1,0,1]
  64e8: v_fma_mix_f32 v98, s23, v98, s21 op_sel_hi:[1,0,1]
  64f0: image_sample_lz v97, [v99,v97,v98], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_3D
  64fc: v_add_f32_e32 v99, -1.0, v92
  6500: s_waitcnt vmcnt(0)
  6504: v_fmac_f32_e64 v100, v97, v101 clamp
  650c: v_rcp_f32_e32 v97, v100
  6510: v_and_b32_e32 v98, 0x7fffffff, v97
  6518: v_cmp_class_f32_e64 vcc_lo, v97, 0x204
  6524: v_cndmask_b32_e32 v97, v97, v98, vcc_lo
  6528: v_add_f32_e32 v98, v99, v100
  652c: v_mul_legacy_f32_e64 v102, v97, v98 clamp
  6534: s_nop 0
L_6538:
  6538: s_load_dwordx4 s[8:11], s[4:5], 0xc80
  6540: s_add_i32 s45, s45, 5
  6544: s_waitcnt vmcnt(1)
  6548: v_mul_legacy_f32_e32 v97, v102, v95
  654c: s_lshl_b32 s12, s45, 4
  6550: v_mul_legacy_f32_e32 v96, v102, v96
  6554: s_or_b32 s13, s12, 12
  6558: s_add_i32 s12, s1, 8
  655c: v_mul_legacy_f32_e32 v98, v102, v94
  6560: s_waitcnt vmcnt(0)
  6564: v_mul_legacy_f32_e32 v91, v102, v91
  6568: v_mul_legacy_f32_e32 v90, v102, v90
  656c: v_mul_legacy_f32_e32 v95, v102, v89
  6570: v_max3_f32 v94, v98, v97, v96
  6578: s_waitcnt lgkmcnt(0)
  657c: s_buffer_load_dword s1, s[8:11], s13
  6584: s_buffer_load_dword s8, s[8:11], s12
  658c: s_bfe_u32 s9, s34, 0x50008
  6594: s_bfe_u32 s10, s34, 0x50003
  659c: v_cvt_f32_ubyte0_e32 v100, s9
  65a0: v_cvt_f32_ubyte0_e32 v99, s10
  65a4: s_bfe_u32 s9, s34, 0x20000
  65ac: s_cmp_eq_u32 s9, 0
  65b0: v_mul_legacy_f32_e32 v89, 0x3d042108, v100           ; 0x3d042108=0.03225806f
  65b8: v_mul_legacy_f32_e32 v99, 0x3d042108, v99            ; 0x3d042108=0.03225806f
  65c0: v_fma_mix_f32 v100, v94, s33, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  65c8: s_waitcnt lgkmcnt(0)
  65cc: v_fma_mix_f32 v102, v94, s1, 0 op_sel_hi:[0,1,0]
  65d4: v_fma_mix_f32 v101, v94, s8, 0 op_sel_hi:[0,1,0]
  65dc: v_fma_mix_f32 v103, v94, s1, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  65e4: s_cbranch_scc1 30                                    ; -> L_6660
  65e8: v_sub_f32_e32 v104, 1.0, v92
  65ec: v_sub_f32_e32 v98, v98, v67
  65f0: v_sub_f32_e32 v97, v97, v66
  65f4: v_sub_f32_e32 v96, v96, v65
  65f8: v_sub_f32_e32 v95, v95, v64
  65fc: v_sub_f32_e32 v90, v90, v62
  6600: v_sub_f32_e32 v91, v91, v61
  6604: v_sub_f32_e32 v100, v100, v63
  6608: v_sub_f32_e32 v103, v103, v75
  660c: v_sub_f32_e32 v102, v102, v74
  6610: v_sub_f32_e32 v101, v101, v85
  6614: v_sub_f32_e32 v94, v94, v86
  6618: v_mul_legacy_f32_e32 v98, v98, v92
  661c: v_mul_legacy_f32_e32 v97, v97, v92
  6620: v_mul_legacy_f32_e32 v96, v96, v92
  6624: v_mul_legacy_f32_e32 v72, v104, v72
  6628: v_mul_legacy_f32_e32 v70, v104, v70
  662c: v_mul_legacy_f32_e32 v68, v104, v68
  6630: v_mul_legacy_f32_e32 v73, v104, v73
  6634: v_mul_legacy_f32_e32 v71, v104, v71
  6638: v_mul_legacy_f32_e32 v69, v104, v69
  663c: v_mul_legacy_f32_e32 v95, v95, v92
  6640: v_mul_legacy_f32_e32 v90, v90, v92
  6644: v_mul_legacy_f32_e32 v91, v91, v92
  6648: v_mul_legacy_f32_e32 v100, v100, v92
  664c: v_mul_legacy_f32_e32 v103, v103, v92
  6650: v_mul_legacy_f32_e32 v102, v102, v92
  6654: v_mul_legacy_f32_e32 v101, v101, v92
  6658: v_mul_legacy_f32_e32 v94, v94, v92
  665c: s_nop 0
L_6660:
  6660: v_add_f32_e32 v65, v65, v96
  6664: v_add_f32_e32 v66, v66, v97
  6668: v_sub_f32_e32 v96, v93, v99
  666c: v_sub_f32_e32 v97, v99, v93
  6670: v_add_f32_e32 v67, v67, v98
  6674: v_add_f32_e32 v74, v74, v102
  6678: v_add_f32_e32 v75, v75, v103
  667c: v_add_f32_e32 v85, v85, v101
  6680: v_fmac_f32_e32 v97, v89, v96
  6684: v_add_f32_e32 v63, v63, v100
  6688: v_add_f32_e32 v61, v61, v91
  668c: v_add_f32_e32 v62, v62, v90
  6690: v_add_f32_e32 v64, v64, v95
  6694: v_add_f32_e32 v86, v94, v86
  6698: v_fmac_f32_e32 v93, v97, v92
  669c: s_cmp_eq_u32 s44, s35
  66a0: s_cbranch_scc0 -273                                  ; -> L_6260
  66a4: s_nop 0
L_66a8:
  66a8: s_add_i32 s1, s3, 1
  66ac: v_cmp_gt_u32_e32 vcc_lo, s1, v88
  66b0: s_cbranch_vccz -309                                  ; -> L_61e0
  66b4: s_branch 6                                           ; -> L_66d0
L_66b8:
  66b8: v_mov_b32_e32 v68, v93
  66bc: v_mov_b32_e32 v69, v93
  66c0: v_mov_b32_e32 v70, v93
  66c4: v_mov_b32_e32 v71, v93
  66c8: v_mov_b32_e32 v72, v93
  66cc: v_mov_b32_e32 v73, v93
L_66d0:
  66d0: s_mov_b32 exec_lo, s2
  66d4: s_mov_b32 s1, exec_lo
  66d8: v_cmpx_lt_f32_e32 0, v86
  66dc: s_nop 0
  66e0: v_rcp_f32_e32 v86, v86
  66e4: v_mul_legacy_f32_e32 v63, v86, v63
  66e8: v_mul_legacy_f32_e32 v85, v86, v85
  66ec: v_mul_legacy_f32_e32 v75, v86, v75
  66f0: v_mul_legacy_f32_e32 v74, v86, v74
  66f4: s_nop 0
  66f8: s_mov_b32 exec_lo, s1
  66fc: s_buffer_load_dwordx2 s[2:3], s[28:31], 0x1f0
  6704: s_mov_b32 s32, exec_lo
  6708: s_waitcnt lgkmcnt(0)
  670c: v_fma_f32 v86, v54, s2, s3 clamp
  6714: v_cmpx_gt_f32_e32 1.0, v86
  6718: s_cbranch_execz 0x83                                 ; -> L_6928
  671c: s_nop 0
  6720: v_cmp_lg_f32_e32 vcc_lo, 0, v75
  6724: v_cmp_lg_f32_e64 s1, 0, v74
  672c: s_and_b32 s1, vcc_lo, s1
  6730: s_and_saveexec_b32 s1, s1
  6734: s_cbranch_execz 0x7c                                 ; -> L_6928
  6738: s_load_dwordx4 s[8:11], s[4:5], 0xca0
  6740: s_mov_b32 s20, 0
  6744: s_mov_b32 s21, 0xc00000
  674c: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  6754: s_mov_b32 s23, 0
  6758: v_rcp_f32_e32 v74, v74
  675c: s_waitcnt lgkmcnt(0)
  6760: s_buffer_load_dwordx2 s[2:3], s[8:11], 0x1e8
  6768: s_buffer_load_dwordx8 s[8:15], s[28:31], 0x1f0
  6770: s_waitcnt lgkmcnt(0)
  6774: v_mul_legacy_f32_e32 v76, s2, v76
  6778: s_mul_i32 s8, s10, 3
  677c: v_mul_legacy_f32_e32 v87, s12, v85
  6780: s_ashr_i32 s9, s8, 31
  6784: v_mul_legacy_f32_e32 v88, s13, v85
  6788: s_lshl_b64 s[12:13], s[8:9], 2
  678c: v_mul_legacy_f32_e32 v80, s2, v80
  6790: v_mul_legacy_f32_e32 v84, s3, v84
  6794: s_getpc_b64 s[2:3]
  6798: s_add_u32 s2, s2, 0x1d74
  67a0: s_addc_u32 s3, s3, 0
  67a4: s_add_u32 s12, s12, s2
  67a8: s_addc_u32 s13, s13, s3
  67ac: v_mul_legacy_f32_e32 v89, s14, v85
  67b0: s_load_dword s10, s[12:13], null
  67b8: s_add_i32 s12, s8, 1
  67bc: v_add_f32_e64 v90, s11, -1.0
  67c4: s_ashr_i32 s13, s12, 31
  67c8: s_lshl_b64 s[12:13], s[12:13], 2
  67cc: s_add_u32 s12, s12, s2
  67d0: s_addc_u32 s13, s13, s3
  67d4: v_mul_legacy_f32_e32 v91, v90, v87
  67d8: s_load_dword s28, s[12:13], null
  67e0: s_add_i32 s12, s8, 2
  67e4: v_mul_legacy_f32_e32 v92, v90, v88
  67e8: s_ashr_i32 s13, s12, 31
  67ec: v_fma_f32 v91, v76, 4.0, -v91
  67f4: s_lshl_b64 s[12:13], s[12:13], 2
  67f8: v_mul_legacy_f32_e32 v90, v90, v89
  67fc: s_add_u32 s12, s12, s2
  6800: s_addc_u32 s13, s13, s3
  6804: v_fma_f32 v92, v80, 4.0, -v92
  680c: s_load_dword s29, s[12:13], null
  6814: s_add_i32 s12, s8, 3
  6818: v_mul_legacy_f32_e32 v87, s11, v87
  681c: s_ashr_i32 s13, s12, 31
  6820: v_mul_legacy_f32_e32 v88, s11, v88
  6824: s_lshl_b64 s[12:13], s[12:13], 2
  6828: v_mul_legacy_f32_e32 v89, s11, v89
  682c: s_add_u32 s12, s12, s2
  6830: s_addc_u32 s13, s13, s3
  6834: v_fma_f32 v76, v76, 4.0, -v87
  683c: s_load_dword s14, s[12:13], null
  6844: s_add_i32 s12, s8, 4
  6848: v_fma_f32 v80, v80, 4.0, -v88
  6850: s_ashr_i32 s13, s12, 31
  6854: v_fma_f32 v90, v84, 4.0, -v90
  685c: s_lshl_b64 s[12:13], s[12:13], 2
  6860: v_fma_f32 v84, v84, 4.0, -v89
  6868: s_add_u32 s12, s12, s2
  686c: s_addc_u32 s13, s13, s3
  6870: s_add_i32 s8, s8, 5
  6874: s_load_dword s12, s[12:13], null
  687c: s_ashr_i32 s9, s8, 31
  6880: s_waitcnt lgkmcnt(0)
  6884: v_fmac_f32_e32 v76, s10, v85
  6888: s_lshl_b64 s[8:9], s[8:9], 2
  688c: v_fmac_f32_e32 v80, s28, v85
  6890: s_add_u32 s2, s8, s2
  6894: s_addc_u32 s3, s9, s3
  6898: v_fmac_f32_e32 v84, s29, v85
  689c: s_load_dword s2, s[2:3], null
  68a4: v_fmac_f32_e32 v91, s14, v85
  68a8: v_fmac_f32_e32 v92, s12, v85
  68ac: s_load_dwordx8 s[12:19], s[4:5], 0x560
  68b4: s_waitcnt lgkmcnt(0)
  68b8: v_fmac_f32_e32 v90, s2, v85
  68bc: image_sample_lz v76, [v76,v80,v84], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_3D
  68c8: image_sample_lz v90, [v91,v92,v90], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_3D
  68d4: s_waitcnt vmcnt(1)
  68d8: v_sub_f32_e32 v75, v76, v75
  68dc: s_waitcnt vmcnt(0)
  68e0: v_sub_f32_e32 v80, v90, v76
  68e4: v_fmac_f32_e32 v75, s11, v80
  68e8: v_mul_legacy_f32_e64 v74, v75, v74 clamp
  68f0: v_mul_legacy_f32_e32 v75, v74, v74
  68f4: v_madak_f32 v74, -2.0, v74, 0x40400000               ; 0x40400000=3f
  68fc: v_mul_legacy_f32_e32 v76, v75, v74
  6900: v_fma_f32 v74, -v75, v74, 1.0
  6908: v_fmac_f32_e32 v76, v74, v86
  690c: v_mul_legacy_f32_e32 v67, v76, v67
  6910: v_mul_legacy_f32_e32 v66, v76, v66
  6914: v_mul_legacy_f32_e32 v65, v76, v65
  6918: v_mul_legacy_f32_e32 v64, v76, v64
  691c: v_mul_legacy_f32_e32 v62, v76, v62
  6920: v_mul_legacy_f32_e32 v61, v76, v61
  6924: s_nop 0
L_6928:
  6928: s_mov_b32 exec_lo, s32
  692c: s_load_dwordx4 s[8:11], s[4:5], 0x140
  6934: v_mov_b32_e32 v94, 0
  6938: s_waitcnt lgkmcnt(0)
  693c: s_buffer_load_dwordx4 s[28:31], s[8:11], s65
  6944: s_buffer_load_dwordx4 s[32:35], s[8:11], s67
  694c: s_buffer_load_dwordx4 s[44:47], s[8:11], s64
  6954: s_waitcnt lgkmcnt(0)
  6958: v_fma_mix_f32 v75, s29, s29, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  6960: v_fma_mix_f32 v74, s32, s32, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  6968: v_sub_f32_e32 v92, s45, v59
  696c: v_sub_f32_e32 v91, s44, v58
  6970: v_sub_f32_e32 v90, s46, v57
  6974: v_fma_mix_f32 v75, s29, s29, v75 op_sel_hi:[1,1,0]
  697c: v_fma_mix_f32 v74, s32, s32, v74 op_sel_hi:[1,1,0]
  6984: v_cvt_f32_f16_e32 v96, s35
  6988: s_and_b32 s1, s30, 0x20000
  6990: v_fma_mix_f32 v75, s30, s30, v75 op_sel_hi:[1,1,0]
  6998: v_fma_mix_f32 v76, s33, s33, v74 op_sel_hi:[1,1,0]
  69a0: v_mul_legacy_f32_e32 v74, v92, v92
  69a4: v_rsq_f32_e32 v75, v75
  69a8: v_fmac_f32_e32 v74, v91, v91
  69ac: v_rsq_f32_e32 v76, v76
  69b0: v_fmac_f32_e32 v74, v90, v90
  69b4: v_fma_mix_f32 v100, v75, s29, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  69bc: v_fma_mix_f32 v99, v75, s29, 0 op_sel_hi:[0,1,0]
  69c4: v_rsq_f32_e32 v95, v74
  69c8: v_fma_mix_f32 v98, v75, s30, 0 op_sel_hi:[0,1,0]
  69d0: v_fma_mix_f32 v85, v76, s32, 0 op_sel_hi:[0,1,0]
  69d8: v_fma_mix_f32 v86, v76, s32, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  69e0: v_fma_mix_f32 v84, v76, s33, 0 op_sel_hi:[0,1,0]
  69e8: s_lshr_b32 s32, s35, 16
  69ec: s_cmp_lg_u32 s1, 0
  69f0: v_mul_legacy_f32_e32 v80, v85, v100
  69f4: v_mul_legacy_f32_e32 v75, v86, v98
  69f8: v_mul_legacy_f32_e32 v76, v84, v99
  69fc: v_cvt_f32_f16_e32 v101, s32
  6a00: v_fma_f32 v87, v86, v99, -v80
  6a08: v_fma_f32 v88, v84, v100, -v75
  6a10: v_fma_f32 v89, v85, v98, -v76
  6a18: v_mul_legacy_f32_e32 v75, v95, v90
  6a1c: v_mul_legacy_f32_e32 v80, v95, v92
  6a20: v_mul_legacy_f32_e32 v76, v95, v91
  6a24: s_cbranch_scc1 70                                    ; -> L_6b40
  6a28: s_lshr_b32 s1, s30, 20
  6a2c: v_sub_f32_e32 v94, 1.0, v93
  6a30: s_and_b32 s1, 1, s1
  6a34: s_cmp_eq_u32 s1, 1
  6a38: s_cselect_b32 s1, exec_lo, 0
  6a3c: s_lshr_b32 s2, s30, 21
  6a40: v_cndmask_b32_e64 v93, 1.0, v93, s1
  6a48: s_and_b32 s2, 1, s2
  6a4c: s_cmp_eq_u32 s2, 1
  6a50: s_mov_b32 s2, 0x1000000
  6a58: v_mul_legacy_f32_e32 v94, v93, v94
  6a5c: s_cselect_b32 s1, exec_lo, 0
  6a60: v_cndmask_b32_e64 v93, v93, v94, s1
  6a68: s_and_b32 s1, s30, s2
  6a6c: s_cmp_eq_u32 s1, 0
  6a70: s_cbranch_scc1 45                                    ; -> L_6b28
  6a74: s_nop 0
  6a78: s_load_dwordx4 s[8:11], s[4:5], 0x140
  6a80: s_add_i32 s1, s64, 60
  6a84: v_mov_b32_e32 v94, 1.0
  6a88: s_waitcnt lgkmcnt(0)
  6a8c: s_buffer_load_dword s1, s[8:11], s1
  6a94: s_waitcnt lgkmcnt(0)
  6a98: s_cmp_lt_u32 s1, s2
  6a9c: s_cbranch_scc1 26                                    ; -> L_6b08
  6aa0: v_mov_b32_e32 v94, 1.0
  6aa4: s_mov_b32 s3, 0
L_6aa8:
  6aa8: s_load_dwordx4 s[8:11], s[4:5], 0x140
  6ab0: s_lshl_b32 s2, s3, 5
  6ab4: s_add_i32 s3, s3, 1
  6ab8: s_or_b32 s2, s2, 16
  6abc: s_addk_i32 s2, 0x90
  6ac0: s_add_i32 s2, s64, s2
  6ac4: s_waitcnt lgkmcnt(0)
  6ac8: s_buffer_load_dwordx4 s[8:11], s[8:11], s2
  6ad0: s_lshr_b32 s2, s1, 24
  6ad4: s_cmp_ge_u32 s3, s2
  6ad8: s_waitcnt lgkmcnt(0)
  6adc: v_mul_legacy_f32_e64 v95, -v92, s9
  6ae4: v_fmac_f32_e64 v95, -v91, s8
  6aec: v_fmac_f32_e64 v95, -v90, s10
  6af4: v_add_f32_e64 v95, v95, s11 clamp
  6afc: v_mul_legacy_f32_e32 v95, v95, v95
  6b00: v_mul_legacy_f32_e32 v94, v95, v94
  6b04: s_cbranch_scc0 -24                                   ; -> L_6aa8
L_6b08:
  6b08: s_lshr_b32 s1, s30, 27
  6b0c: v_sub_f32_e32 v95, 1.0, v94
  6b10: s_and_b32 s1, 1, s1
  6b14: s_cmp_eq_u32 s1, 1
  6b18: s_cselect_b32 s1, exec_lo, 0
  6b1c: v_cndmask_b32_e64 v94, v94, v95, s1
  6b24: v_mul_legacy_f32_e32 v93, v94, v93
L_6b28:
  6b28: s_lshr_b32 s1, s28, 17
  6b2c: s_and_b32 s1, 0x7fe0, s1
  6b34: v_fma_mix_f32 v94, s1, v93, 0 op_sel_hi:[1,0,0]
  6b3c: s_nop 0
L_6b40:
  6b40: v_mov_b32_e32 v104, 0
  6b44: s_lshr_b32 s33, s30, 30
  6b48: s_mov_b32 s1, exec_lo
  6b4c: v_mov_b32_e32 v102, v104
  6b50: v_mov_b32_e32 v93, v104
  6b54: v_mov_b32_e32 v95, v104
  6b58: v_mov_b32_e32 v97, v104
  6b5c: v_mov_b32_e32 v105, v104
  6b60: v_cmpx_lg_f32_e32 0, v94
  6b64: s_cbranch_execz 0x4f6                                ; -> L_7f40
  6b68: s_bfe_u32 s3, s28, 0x90009
  6b70: s_cmpk_lg_i32 s3, 0x1ff
  6b74: s_cbranch_scc1 4                                     ; -> L_6b88
  6b78: s_add_i32 s3, s64, 96
  6b80: v_mov_b32_e32 v93, 1.0
  6b84: s_branch 0xb6                                        ; -> L_6e60
L_6b88:
  6b88: s_load_dwordx4 s[8:11], s[4:5], null
  6b90: s_mulk_i32 s3, 0x88
  6b94: s_waitcnt lgkmcnt(0)
  6b98: s_buffer_load_dword s2, s[8:11], s3
  6ba0: s_waitcnt lgkmcnt(0)
  6ba4: s_bfe_u32 s8, s2, 0x20000
  6bac: s_cmp_lg_u32 s8, 3
  6bb0: s_cbranch_scc1 69                                    ; -> L_6cc8
  6bb4: s_nop 0
  6bb8: s_load_dwordx4 s[16:19], s[4:5], null
  6bc0: s_load_dwordx4 s[8:11], s[4:5], 0x100
  6bc8: s_add_i32 s13, s3, 48
  6bcc: s_add_i32 s12, s3, 16
  6bd0: s_add_i32 s29, s3, 4
  6bd4: s_add_i32 s47, s3, 92
  6bdc: s_add_i32 s30, s3, 0x64
  6be4: s_movk_i32 s40, 0x3092
  6be8: s_mov_b32 s41, 0xc00000
  6bf0: s_mov_b32 s42, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  6bf8: s_mov_b32 s43, 0
  6bfc: s_waitcnt lgkmcnt(0)
  6c00: s_buffer_load_dwordx4 s[20:23], s[16:19], s13
  6c08: s_buffer_load_dwordx4 s[48:51], s[8:11], 0xdc
  6c10: s_buffer_load_dwordx8 s[8:15], s[16:19], s12
  6c18: s_buffer_load_dword s29, s[16:19], s29
  6c20: s_buffer_load_dword s2, s[16:19], s47
  6c28: s_buffer_load_dword s3, s[16:19], s30
  6c30: s_waitcnt lgkmcnt(0)
  6c34: v_add_f32_e32 v93, s22, v59
  6c38: v_add_f32_e32 v95, s21, v58
  6c3c: v_add_f32_e32 v97, s23, v57
  6c40: v_add_f32_e32 v93, s49, v93
  6c44: v_add_f32_e32 v95, s48, v95
  6c48: v_add_f32_e32 v97, s50, v97
  6c4c: v_mul_legacy_f32_e32 v102, s15, v93
  6c50: v_mul_legacy_f32_e32 v103, v93, v93
  6c54: v_mul_legacy_f32_e32 v104, s9, v93
  6c58: v_mul_legacy_f32_e32 v93, s12, v93
  6c5c: v_fmac_f32_e32 v102, s14, v95
  6c60: v_fmac_f32_e32 v103, v95, v95
  6c64: s_lshl_b32 s14, s29, 5
  6c68: v_fmac_f32_e32 v104, s8, v95
  6c6c: v_fmac_f32_e32 v93, s11, v95
  6c70: v_fmac_f32_e32 v102, s20, v97
  6c74: v_fmac_f32_e32 v103, v97, v97
  6c78: s_load_dwordx8 s[16:23], s[6:7], s14
  6c80: v_fmac_f32_e32 v104, s10, v97
  6c84: v_fmac_f32_e32 v93, s13, v97
  6c88: v_rcp_f32_e32 v102, v102
  6c8c: v_sqrt_f32_e32 v95, v103
  6c90: v_mul_legacy_f32_e32 v97, v104, v102
  6c94: v_mul_legacy_f32_e32 v93, v93, v102
  6c98: v_fma_f32 v95, s2, v95, -s3
  6ca0: v_fma_f32 v97, v97, -0.5, 0.5
  6ca8: v_fma_f32 v93, v93, 0.5, 0.5
  6cb0: s_waitcnt lgkmcnt(0)
  6cb4: image_sample_c_lz v93, [v95,v97,v93], s[16:23], s[40:43] dmask:0x1 dim:SQ_RSRC_IMG_2D
  6cc0: s_branch 87                                          ; -> L_6e20
  6cc4: s_nop 0
L_6cc8:
  6cc8: s_load_dwordx4 s[16:19], s[4:5], null
  6cd0: s_load_dwordx4 s[8:11], s[4:5], 0x100
  6cd8: s_add_i32 s12, s3, 48
  6cdc: s_bfe_u32 s2, s2, 0x10006
  6ce4: s_waitcnt lgkmcnt(0)
  6ce8: s_buffer_load_dwordx4 s[20:23], s[16:19], s12
  6cf0: s_buffer_load_dwordx4 s[40:43], s[8:11], 0xdc
  6cf8: s_add_i32 s8, s3, 16
  6cfc: s_buffer_load_dwordx8 s[8:15], s[16:19], s8
  6d04: s_waitcnt lgkmcnt(0)
  6d08: v_add_f32_e32 v93, s22, v59
  6d0c: v_add_f32_e32 v95, s21, v58
  6d10: v_add_f32_e32 v97, s23, v57
  6d14: v_add_f32_e32 v93, s41, v93
  6d18: v_add_f32_e32 v95, s40, v95
  6d1c: v_add_f32_e32 v97, s42, v97
  6d20: v_mul_legacy_f32_e32 v102, s9, v93
  6d24: v_mul_legacy_f32_e32 v103, s12, v93
  6d28: v_mul_legacy_f32_e32 v93, s15, v93
  6d2c: s_add_i32 s9, s3, 0x64
  6d34: v_fmac_f32_e32 v102, s8, v95
  6d38: v_fmac_f32_e32 v103, s11, v95
  6d3c: v_fmac_f32_e32 v93, s14, v95
  6d40: s_add_i32 s8, s3, 4
  6d44: s_add_i32 s14, s3, 92
  6d4c: v_fmac_f32_e32 v102, s10, v97
  6d50: v_fmac_f32_e32 v103, s13, v97
  6d54: v_fmac_f32_e32 v93, s20, v97
  6d58: s_buffer_load_dword s8, s[16:19], s8
  6d60: s_buffer_load_dword s3, s[16:19], s14
  6d68: v_mul_legacy_f32_e32 v95, v102, v102
  6d6c: s_buffer_load_dword s16, s[16:19], s9
  6d74: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  6d7c: s_mov_b32 s17, 0xc00000
  6d84: s_mov_b32 s19, 0
  6d88: v_fmac_f32_e32 v95, v103, v103
  6d8c: v_fmac_f32_e32 v95, v93, v93
  6d90: v_rsq_f32_e32 v97, v95
  6d94: s_waitcnt lgkmcnt(0)
  6d98: s_lshl_b32 s8, s8, 5
  6d9c: s_load_dwordx8 s[8:15], s[6:7], s8
  6da4: v_sqrt_f32_e32 v95, v95
  6da8: v_mul_legacy_f32_e64 v93, -v93, v97
  6db0: v_mul_legacy_f32_e64 v103, -v103, v97
  6db8: v_mul_legacy_f32_e64 v97, -v102, v97
  6dc0: v_fma_f32 v95, s3, v95, -s16
  6dc8: v_cubeid_f32 v102, v97, v103, v93
  6dd0: v_cubema_f32 v104, v97, v103, v93
  6dd8: v_cubesc_f32 v105, v97, v103, v93
  6de0: v_cubetc_f32 v93, v97, v103, v93
  6de8: s_movk_i32 s16, 0x3092
  6dec: v_cvt_u32_f32_e32 v102, v102
  6df0: v_rcp_f32_e64 v104, |v104|
  6df8: v_lshrrev_b32_e32 v97, s2, v102
  6dfc: v_cvt_f32_u32_e32 v97, v97
  6e00: v_fma_f32 v93, v104, v93, 0.5
  6e08: v_fma_f32 v102, v104, v105, 0.5
  6e10: s_waitcnt lgkmcnt(0)
  6e14: image_sample_c_lz v93, [v95,v102,v93,v97], s[8:15], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY
L_6e20:
  6e20: v_nop
  6e24: s_load_dwordx4 s[8:11], s[4:5], 0x140
  6e2c: s_add_i32 s3, s64, 96
  6e34: s_waitcnt vmcnt(0)
  6e38: v_add_f32_e32 v93, -1.0, v93
  6e3c: v_mul_legacy_f32_e32 v93, 0x3b808081, v93            ; 0x3b808081=0.003921569f
  6e44: s_waitcnt lgkmcnt(0)
  6e48: s_buffer_load_dword s2, s[8:11], s3
  6e50: s_waitcnt lgkmcnt(0)
  6e54: v_cvt_f32_ubyte3_e32 v95, s2
  6e58: v_fma_f32 v93, v93, v95, 1.0
L_6e60:
  6e60: s_load_dwordx4 s[8:11], s[4:5], 0x140
  6e68: v_add_f32_e32 v93, -1.0, v93
  6e6c: v_mov_b32_e32 v104, 0
  6e70: v_mul_legacy_f32_e32 v93, 0x3b808081, v93            ; 0x3b808081=0.003921569f
  6e78: v_mov_b32_e32 v105, v104
  6e7c: v_mov_b32_e32 v97, v104
  6e80: v_mov_b32_e32 v102, v104
  6e84: s_waitcnt lgkmcnt(0)
  6e88: s_buffer_load_dwordx2 s[2:3], s[8:11], s3
  6e90: s_waitcnt lgkmcnt(0)
  6e94: v_cvt_f32_ubyte3_e32 v95, s2
  6e98: s_mov_b32 s2, exec_lo
  6e9c: v_fma_f32 v93, v93, v95, 1.0
  6ea4: v_mov_b32_e32 v95, v104
  6ea8: v_mul_legacy_f32_e32 v103, v93, v94
  6eac: v_mov_b32_e32 v93, v104
  6eb0: v_cmpx_lg_f32_e32 0, v103
  6eb4: s_cbranch_execz 0x422                                ; -> L_7f40
  6eb8: s_load_dwordx4 s[8:11], s[4:5], 0x140
  6ec0: s_add_i32 s12, s64, 48
  6ec4: s_mov_b32 s14, 0xffffff
  6ecc: s_add_i32 s13, s64, 80
  6ed4: v_mul_legacy_f32_e32 v102, v92, v100
  6ed8: v_fma_mix_f32 v97, s35, s35, 0 op_sel_hi:[1,1,0]
  6ee0: v_fmac_f32_e32 v102, v91, v99
  6ee4: v_fmac_f32_e32 v102, v90, v98
  6ee8: s_waitcnt lgkmcnt(0)
  6eec: s_buffer_load_dwordx4 s[16:19], s[8:11], s12
  6ef4: s_waitcnt lgkmcnt(0)
  6ef8: s_and_b32 s12, s16, s14
  6efc: v_cvt_f32_f16_e32 v107, s19
  6f00: s_cmp_lg_u32 s12, 0
  6f04: s_cselect_b32 s30, exec_lo, 0
  6f08: s_add_i32 s15, s64, 76
  6f10: s_buffer_load_dword s15, s[8:11], s15
  6f18: s_waitcnt lgkmcnt(0)
  6f1c: s_and_b32 s50, s15, s14
  6f20: s_add_i32 s14, s64, 64
  6f24: s_cmp_lg_u32 s50, 0
  6f28: s_buffer_load_dwordx4 s[20:23], s[8:11], s13
  6f30: s_cselect_b32 s29, exec_lo, 0
  6f34: s_add_i32 s15, s64, 0x70
  6f3c: s_buffer_load_dwordx2 s[48:49], s[8:11], s14
  6f44: s_buffer_load_dwordx4 s[40:43], s[8:11], s15
  6f4c: s_bfe_u32 s8, s28, 0x40012
  6f54: v_cvt_f32_ubyte0_e32 v95, s8
  6f58: s_waitcnt lgkmcnt(0)
  6f5c: s_lshr_b32 s8, s42, 16
  6f60: v_cvt_f32_f16_e32 v93, s42
  6f64: v_cvt_f32_f16_e32 v94, s8
  6f68: s_lshr_b32 s51, s41, 16
  6f6c: s_lshr_b32 s13, s43, 16
  6f70: s_cmp_eq_u32 s33, 1
  6f74: s_cbranch_scc0 0x148                                 ; -> L_7498
  6f78: s_load_dwordx4 s[8:11], s[4:5], 64
  6f80: s_lshl_b32 s14, s63, 3
  6f84: v_fma_f32 v105, v100, v102, -v92
  6f8c: v_fma_f32 v101, v74, v107, s18 clamp
  6f94: v_mul_legacy_f32_e32 v80, v100, v80
  6f98: v_fma_mix_f32 v107, -v102, 1.0, -s23 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  6fa0: v_cvt_f32_ubyte3_e32 v109, s48
  6fa4: v_fma_mix_f32 v96, s13, v74, 0 op_sel_hi:[1,0,0]
  6fac: v_fma_f32 v104, v99, v102, -v91
  6fb4: v_fma_f32 v76, v99, -v76, -v80
  6fbc: v_mul_legacy_f32_e32 v105, v105, v105
  6fc0: v_max_f32_e32 v80, 0, v107
  6fc4: v_mul_legacy_f32_e32 v107, 0x3b808081, v109          ; 0x3b808081=0.003921569f
  6fcc: v_fma_f32 v106, v98, v102, -v90
  6fd4: v_fmac_f32_e64 v76, -v98, v75 clamp
  6fdc: v_fmac_f32_e32 v105, v104, v104
  6fe0: v_fma_f32 v96, -v96, v96, 1.0 clamp
  6fe8: v_fma_mix_f32 v75, v80, s23, 0 op_sel_hi:[0,1,0] clamp
  6ff0: v_fmac_f32_e32 v92, v107, v100
  6ff4: v_fma_mix_f32 v108, s49, 1.0, -s49 op_sel:[0,0,1] op_sel_hi:[1,0,1]
  6ffc: s_waitcnt lgkmcnt(0)
  7000: s_buffer_load_dword s8, s[8:11], s14
  7008: v_fmac_f32_e32 v105, v106, v106
  700c: v_mul_legacy_f32_e32 v80, v96, v96
  7010: v_fma_f32 v96, v75, -2.0, 0x40400000                 ; 0x40400000=3f
  701c: v_mul_legacy_f32_e32 v75, v75, v75
  7020: v_mul_legacy_f32_e32 v103, s22, v103
  7024: v_fmac_f32_e32 v91, v107, v99
  7028: v_mul_legacy_f32_e32 v104, v92, v92
  702c: v_fmac_f32_e32 v90, v107, v98
  7030: v_mul_legacy_f32_e32 v75, v75, v108
  7034: v_fma_mix_f32 v76, v76, s31, s31 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  703c: v_sqrt_f32_e32 v105, v105
  7040: v_fmac_f32_e32 v104, v91, v91
  7044: s_andn2_b32 vcc_lo, exec_lo, s30
  7048: v_fma_mix_f32 v75, v75, v96, s49 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  7050: v_fma_f32 v108, -v76, v76, 0x40400000                ; 0x40400000=3f
  705c: v_mul_legacy_f32_e32 v107, v76, v76
  7060: v_fmac_f32_e32 v104, v90, v90
  7064: s_waitcnt lgkmcnt(0)
  7068: v_cmp_ge_f32_e64 s8, s8, -v102
  7070: v_mul_legacy_f32_e32 v96, v107, v107
  7074: v_fmac_f32_e64 v108, -v76, v76
  707c: v_mul_legacy_f32_e64 v75, v75, v105 clamp
  7084: v_cndmask_b32_e64 v106, 0, 1.0, s8
  708c: v_mul_legacy_f32_e32 v103, v103, v106
  7090: v_fma_f32 v106, v76, -v76, v76
  7098: v_mul_legacy_f32_e32 v80, v80, v103
  709c: v_add_f32_e32 v103, v104, v97
  70a0: v_fmac_f32_e32 v106, v96, v108
  70a4: v_mul_legacy_f32_e32 v96, v75, v75
  70a8: v_fma_f32 v75, v75, -2.0, 0x40400000                 ; 0x40400000=3f
  70b4: v_mul_legacy_f32_e32 v80, v80, v101
  70b8: v_rcp_f32_e32 v101, v103
  70bc: v_fma_f32 v75, -v96, v75, 1.0
  70c4: v_mul_legacy_f32_e32 v76, v80, v76
  70c8: v_rsq_f32_e32 v103, v104
  70cc: v_fma_f32 v96, 0xbb808081, v109, -v102               ; 0xbb808081=-0.003921569f
  70d8: v_mul_legacy_f32_e32 v76, v76, v106
  70dc: v_mov_b32_e32 v106, 1.0
  70e0: v_mul_legacy_f32_e32 v97, v97, v101
  70e4: v_mul_legacy_f32_e32 v101, v76, v75
  70e8: v_mov_b32_e32 v105, v106
  70ec: v_mul_legacy_f32_e32 v76, v91, v103
  70f0: v_mul_legacy_f32_e32 v80, v92, v103
  70f4: v_mul_legacy_f32_e32 v75, v90, v103
  70f8: v_mul_legacy_f32_e32 v97, v101, v97
  70fc: v_mov_b32_e32 v104, v106
  7100: s_cbranch_vccnz 0xbb                                 ; -> L_73f0
  7104: s_nop 0
  7108: v_sub_f32_e32 v79, s45, v79
  710c: v_sub_f32_e32 v83, s45, v83
  7110: v_sub_f32_e32 v77, s44, v77
  7114: v_sub_f32_e32 v81, s44, v81
  7118: v_sub_f32_e32 v78, s46, v78
  711c: v_mul_legacy_f32_e32 v102, v86, v79
  7120: v_mul_legacy_f32_e32 v103, v86, v83
  7124: v_mul_legacy_f32_e32 v101, v89, v79
  7128: v_mul_legacy_f32_e32 v104, v89, v83
  712c: v_sub_f32_e32 v82, s46, v82
  7130: v_fmac_f32_e32 v102, v85, v77
  7134: v_fmac_f32_e32 v103, v85, v81
  7138: v_mul_legacy_f32_e32 v105, v100, v79
  713c: v_fmac_f32_e32 v101, v88, v77
  7140: v_fmac_f32_e32 v104, v88, v81
  7144: v_mul_legacy_f32_e32 v79, v100, v83
  7148: v_fmac_f32_e32 v102, v84, v78
  714c: v_fmac_f32_e32 v103, v84, v82
  7150: v_fmac_f32_e32 v105, v99, v77
  7154: v_fmac_f32_e32 v101, v87, v78
  7158: v_fmac_f32_e32 v79, v99, v81
  715c: v_fmac_f32_e32 v104, v87, v82
  7160: v_sub_f32_e32 v81, v102, v103
  7164: v_mul_legacy_f32_e32 v77, 0x3e800000, v34            ; 0x3e800000=0.25f
  716c: v_fmac_f32_e32 v105, v98, v78
  7170: v_fmac_f32_e32 v79, v98, v82
  7174: v_sub_f32_e32 v78, v104, v101
  7178: v_add_f32_e32 v99, 1.0, v34
  717c: v_fma_f32 v82, v77, v81, -v102
  7184: v_add_f32_e32 v106, 2.0, v34
  7188: v_sub_f32_e32 v79, v79, v105
  718c: v_fma_f32 v83, v77, v78, v101
  7194: v_mul_legacy_f32_e32 v99, 0x3e800000, v99            ; 0x3e800000=0.25f
  719c: v_mul_legacy_f32_e32 v98, v82, v82
  71a0: v_add_f32_e32 v107, 0x40400000, v34                  ; 0x40400000=3f
  71a8: v_fma_f32 v77, v77, v79, v105
  71b0: v_mul_legacy_f32_e32 v106, 0x3e800000, v106          ; 0x3e800000=0.25f
  71b8: v_fma_f32 v100, v99, v81, -v102
  71c0: v_fmac_f32_e32 v98, v83, v83
  71c4: v_fma_f32 v108, v99, v78, v101
  71cc: v_mul_legacy_f32_e32 v107, 0x3e800000, v107          ; 0x3e800000=0.25f
  71d4: v_fma_f32 v111, v106, v81, -v102
  71dc: v_mul_legacy_f32_e32 v109, v100, v100
  71e0: v_fmac_f32_e32 v98, v77, v77
  71e4: v_fma_f32 v99, v99, v79, v105
  71ec: v_fma_f32 v110, v106, v78, v101
  71f4: v_fmac_f32_e32 v101, v107, v78
  71f8: v_fmac_f32_e32 v109, v108, v108
  71fc: v_rsq_f32_e32 v98, v98
  7200: v_mul_legacy_f32_e32 v78, v111, v111
  7204: v_fma_f32 v81, v107, v81, -v102
  720c: v_fma_f32 v106, v106, v79, v105
  7214: v_fmac_f32_e32 v109, v99, v99
  7218: v_fmac_f32_e32 v105, v107, v79
  721c: v_fmac_f32_e32 v78, v110, v110
  7220: v_mul_legacy_f32_e32 v79, v81, v81
  7224: s_lshl_b32 s8, s12, 5
  7228: v_rsq_f32_e32 v102, v109
  722c: v_mul_legacy_f32_e32 v77, v77, v98
  7230: v_mul_legacy_f32_e32 v83, v83, v98
  7234: v_mul_legacy_f32_e32 v82, v82, v98
  7238: v_fmac_f32_e32 v79, v101, v101
  723c: s_load_dwordx8 s[8:15], s[6:7], s8
  7244: v_fma_mix_f32 v77, v77, s34, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  724c: v_fma_mix_f32 v83, v83, s34, 0 op_sel_hi:[0,1,0]
  7254: v_fma_mix_f32 v82, v82, s34, 0 op_sel_hi:[0,1,0]
  725c: v_fmac_f32_e32 v78, v106, v106
  7260: v_fmac_f32_e32 v79, v105, v105
  7264: v_rcp_f32_e32 v77, v77
  7268: v_mul_legacy_f32_e32 v98, v99, v102
  726c: v_fma_mix_f32 v103, s40, 0.5, 0 op_sel_hi:[1,0,0]
  7274: v_fma_mix_f32 v104, s40, 0.5, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  727c: v_mul_legacy_f32_e32 v100, v100, v102
  7280: v_rsq_f32_e32 v107, v79
  7284: s_movk_i32 s44, 0x1b6
  7288: s_mov_b32 s45, 0xc00000
  7290: s_mov_b32 s46, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  7298: s_mov_b32 s47, 0
  729c: v_mul_legacy_f32_e32 v83, v83, v77
  72a0: v_mul_legacy_f32_e32 v77, v82, v77
  72a4: v_rsq_f32_e32 v82, v78
  72a8: v_fma_mix_f32 v78, v98, s34, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  72b0: v_mul_legacy_f32_e32 v98, v108, v102
  72b4: v_fma_f32 v83, v103, v83, 0.5
  72bc: v_fma_f32 v77, v104, v77, 0.5
  72c4: v_mul_legacy_f32_e32 v101, v101, v107
  72c8: v_rcp_f32_e32 v99, v78
  72cc: v_fma_mix_f32 v98, v98, s34, 0 op_sel_hi:[0,1,0]
  72d4: v_mul_legacy_f32_e32 v81, v81, v107
  72d8: s_waitcnt lgkmcnt(0)
  72dc: image_sample_lz v[77:79], [v83,v77], s[8:15], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
  72e8: v_mul_legacy_f32_e32 v102, v106, v82
  72ec: v_fma_mix_f32 v83, v100, s34, 0 op_sel_hi:[0,1,0]
  72f4: v_fma_mix_f32 v101, v101, s34, 0 op_sel_hi:[0,1,0]
  72fc: v_fma_mix_f32 v100, v102, s34, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  7304: v_mul_legacy_f32_e32 v102, v105, v107
  7308: v_mul_legacy_f32_e32 v98, v98, v99
  730c: v_mul_legacy_f32_e32 v83, v83, v99
  7310: v_mul_legacy_f32_e32 v105, v110, v82
  7314: v_mul_legacy_f32_e32 v82, v111, v82
  7318: v_fma_mix_f32 v99, v102, s34, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  7320: v_rcp_f32_e32 v100, v100
  7324: v_fma_f32 v98, v103, v98, 0.5
  732c: v_fma_mix_f32 v102, v105, s34, 0 op_sel_hi:[0,1,0]
  7334: v_fma_mix_f32 v82, v82, s34, 0 op_sel_hi:[0,1,0]
  733c: v_fma_f32 v83, v104, v83, 0.5
  7344: v_rcp_f32_e32 v99, v99
  7348: v_fma_mix_f32 v105, v81, s34, 0 op_sel_hi:[0,1,0]
  7350: v_mul_legacy_f32_e32 v102, v102, v100
  7354: v_mul_legacy_f32_e32 v100, v82, v100
  7358: image_sample_lz v[81:83], [v98,v83], s[8:15], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
  7364: v_mul_legacy_f32_e32 v101, v101, v99
  7368: v_fma_f32 v98, v103, v102, 0.5
  7370: v_mul_legacy_f32_e32 v102, v105, v99
  7374: v_fma_f32 v100, v104, v100, 0.5
  737c: v_fma_f32 v101, v103, v101, 0.5
  7384: v_fma_f32 v102, v104, v102, 0.5
  738c: image_sample_lz v[98:100], [v98,v100], s[8:15], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
  7398: image_sample_lz v[101:103], [v101,v102], s[8:15], s[44:47] dmask:0x7 dim:SQ_RSRC_IMG_2D
  73a4: s_waitcnt vmcnt(2)
  73a8: v_add_f32_e32 v77, v81, v77
  73ac: v_add_f32_e32 v78, v82, v78
  73b0: v_add_f32_e32 v79, v83, v79
  73b4: s_waitcnt vmcnt(1)
  73b8: v_add_f32_e32 v77, v98, v77
  73bc: v_add_f32_e32 v78, v99, v78
  73c0: v_add_f32_e32 v79, v100, v79
  73c4: s_waitcnt vmcnt(0)
  73c8: v_add_f32_e32 v77, v101, v77
  73cc: v_add_f32_e32 v78, v102, v78
  73d0: v_add_f32_e32 v79, v103, v79
  73d4: v_mul_legacy_f32_e32 v104, 0x3e800000, v77           ; 0x3e800000=0.25f
  73dc: v_mul_legacy_f32_e32 v105, 0x3e800000, v78           ; 0x3e800000=0.25f
  73e4: v_mul_legacy_f32_e32 v106, 0x3e800000, v79           ; 0x3e800000=0.25f
  73ec: s_nop 0
L_73f0:
  73f0: v_mov_b32_e32 v83, 1.0
  73f4: s_andn2_b32 vcc_lo, exec_lo, s29
  73f8: v_mov_b32_e32 v82, v83
  73fc: v_mov_b32_e32 v81, v83
  7400: s_cbranch_vccnz 0x277                                ; -> L_7de0
  7404: s_nop 0
  7408: v_mul_legacy_f32_e32 v77, v92, v89
  740c: v_mul_legacy_f32_e32 v78, v92, v86
  7410: s_lshl_b32 s8, s50, 5
  7414: v_add_f32_e32 v79, 1.0, v96
  7418: s_load_dwordx8 s[8:15], s[6:7], s8
  7420: v_fma_f32 v77, -v91, v88, -v77
  7428: v_fma_f32 v78, -v91, v85, -v78
  7430: v_fma_mix_f32 v81, s20, v96, 0 op_sel_hi:[1,0,0] clamp
  7438: v_rcp_f32_e32 v79, v79
  743c: s_mov_b32 s34, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  7444: v_fmac_f32_e64 v77, -v90, v87
  744c: v_fmac_f32_e64 v78, -v90, v84
  7454: v_mul_legacy_f32_e32 v81, v81, v95
  7458: s_mov_b32 s33, 0xc00000
  7460: s_movk_i32 s32, 0x92
  7464: v_fma_mix_f32 v77, v77, s41, 0 op_sel_hi:[0,1,0]
  746c: v_fma_mix_f32 v78, v78, s51, 0 op_sel_hi:[0,1,0]
  7474: s_mov_b32 s35, 0
  7478: v_fmac_f32_e32 v93, v77, v79
  747c: v_fmac_f32_e64 v94, -v78, v79
  7484: s_waitcnt lgkmcnt(0)
  7488: image_sample_l v[81:83], [v93,v94,v81], s[8:15], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D
  7494: s_branch 0x252                                       ; -> L_7de0
L_7498:
  7498: s_cmp_eq_u32 s33, 0
  749c: s_cbranch_scc1 74                                    ; -> L_75c8
  74a0: s_cmp_eq_u32 s33, 2
  74a4: s_cbranch_scc0 0xa8                                  ; -> L_7748
  74a8: v_mul_legacy_f32_e32 v74, 0.5, v101
  74ac: v_fma_mix_f32 v75, s32, v100, 0 op_sel_hi:[1,0,0]
  74b4: v_fma_mix_f32 v76, s32, v98, 0 op_sel_hi:[1,0,0]
  74bc: v_mul_legacy_f32_e32 v93, s22, v103
  74c0: v_fma_f32 v78, v100, -v74, s45
  74c8: v_fma_f32 v77, v99, -v74, s44
  74d0: v_fma_f32 v79, v98, -v74, s46
  74d8: v_fma_mix_f32 v74, s32, v99, 0 op_sel_hi:[1,0,0]
  74e0: v_sub_f32_e32 v81, v59, v78
  74e4: v_sub_f32_e32 v80, v58, v77
  74e8: v_sub_f32_e32 v82, v57, v79
  74ec: v_mul_legacy_f32_e32 v81, v81, v75
  74f0: v_fmac_f32_e32 v81, v80, v74
  74f4: v_mul_legacy_f32_e32 v80, v75, v75
  74f8: v_fmac_f32_e32 v81, v82, v76
  74fc: v_fmac_f32_e32 v80, v74, v74
  7500: v_fmac_f32_e32 v80, v76, v76
  7504: v_rcp_f32_e32 v80, v80
  7508: v_mul_legacy_f32_e64 v80, v81, v80 clamp
  7510: v_fmac_f32_e32 v78, v80, v75
  7514: v_fmac_f32_e32 v77, v80, v74
  7518: v_fmac_f32_e32 v79, v80, v76
  751c: v_sub_f32_e32 v82, v78, v59
  7520: v_sub_f32_e32 v81, v77, v58
  7524: v_sub_f32_e32 v83, v79, v57
  7528: v_sub_f32_e32 v78, s45, v78
  752c: v_sub_f32_e32 v77, s44, v77
  7530: v_mul_legacy_f32_e32 v74, v82, v82
  7534: v_sub_f32_e32 v79, s46, v79
  7538: v_fmac_f32_e32 v74, v81, v81
  753c: v_fmac_f32_e32 v74, v83, v83
  7540: v_fma_mix_f32 v91, v74, s13, 0 op_sel_hi:[0,1,0]
  7548: v_rcp_f32_e32 v90, v74
  754c: v_fma_f32 v92, v107, v74, s18 clamp
  7554: v_fma_f32 v91, -v91, v91, 1.0 clamp
  755c: v_rsq_f32_e32 v75, v74
  7560: v_mul_legacy_f32_e32 v91, v91, v91
  7564: v_mul_legacy_f32_e32 v90, v97, v90
  7568: v_mul_legacy_f32_e32 v91, v91, v93
  756c: v_mul_legacy_f32_e32 v80, v82, v75
  7570: v_mul_legacy_f32_e32 v76, v81, v75
  7574: v_mul_legacy_f32_e32 v75, v83, v75
  7578: v_mul_legacy_f32_e32 v91, v91, v92
  757c: v_mul_legacy_f32_e32 v97, v91, v90
  7580: v_cvt_f32_ubyte3_e32 v90, s16
  7584: v_mul_legacy_f32_e32 v90, 0x3b808081, v90            ; 0x3b808081=0.003921569f
  758c: v_fmac_f32_e32 v82, v90, v78
  7590: v_fmac_f32_e32 v81, v90, v77
  7594: v_fmac_f32_e32 v83, v90, v79
  7598: v_mul_legacy_f32_e32 v77, v89, v82
  759c: v_mul_legacy_f32_e32 v78, v86, v82
  75a0: v_mul_legacy_f32_e32 v79, v100, v82
  75a4: v_fmac_f32_e32 v77, v88, v81
  75a8: v_fmac_f32_e32 v78, v85, v81
  75ac: v_fmac_f32_e32 v79, v99, v81
  75b0: v_fmac_f32_e32 v77, v87, v83
  75b4: v_fma_f32 v78, -v84, v83, -v78
  75bc: v_fmac_f32_e32 v79, v98, v83
  75c0: s_branch 25                                          ; -> L_7628
  75c4: s_nop 0
L_75c8:
  75c8: v_fma_mix_f32 v77, s13, v74, 0 op_sel_hi:[1,0,0]
  75d0: v_mul_legacy_f32_e32 v81, v103, v97
  75d4: v_rcp_f32_e32 v78, v74
  75d8: v_fma_f32 v79, v74, v107, s18 clamp
  75e0: v_fma_f32 v77, -v77, v77, 1.0 clamp
  75e8: v_mul_legacy_f32_e32 v81, s22, v81
  75ec: v_mul_legacy_f32_e32 v77, v77, v77
  75f0: v_mul_legacy_f32_e32 v77, v77, v81
  75f4: v_mul_legacy_f32_e32 v77, v77, v79
  75f8: v_mul_legacy_f32_e32 v79, v100, v80
  75fc: v_mul_legacy_f32_e32 v97, v77, v78
  7600: v_mul_legacy_f32_e32 v77, v89, v80
  7604: v_mul_legacy_f32_e32 v78, v86, v80
  7608: v_fmac_f32_e32 v79, v99, v76
  760c: v_fmac_f32_e32 v77, v88, v76
  7610: v_fmac_f32_e32 v78, v85, v76
  7614: v_fmac_f32_e32 v79, v98, v75
  7618: v_fmac_f32_e32 v77, v87, v75
  761c: v_fma_f32 v78, -v84, v75, -v78
  7624: s_nop 0
L_7628:
  7628: v_mov_b32_e32 v106, 1.0
  762c: s_andn2_b32 vcc_lo, exec_lo, s30
  7630: v_mov_b32_e32 v105, v106
  7634: v_mov_b32_e32 v104, v106
  7638: s_cbranch_vccnz 29                                   ; -> L_76b0
  763c: s_nop 0
  7640: s_lshl_b32 s8, s12, 5
  7644: v_cubema_f32 v81, v77, v78, v79
  764c: s_load_dwordx8 s[8:15], s[6:7], s8
  7654: v_cubesc_f32 v82, v77, v78, v79
  765c: v_mov_b32_e32 v83, 0x3fc00000                        ; 0x3fc00000=1.5f
  7664: v_cubetc_f32 v84, v77, v78, v79
  766c: v_rcp_f32_e64 v81, |v81|
  7674: v_cubeid_f32 v85, v77, v78, v79
  767c: s_movk_i32 s32, 0x92
  7680: s_mov_b32 s33, 0xc00000
  7688: s_mov_b32 s34, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  7690: s_mov_b32 s35, 0
  7694: v_mad_f32 v82, v82, v81, v83
  769c: v_mac_f32_e32 v83, v84, v81
  76a0: s_waitcnt lgkmcnt(0)
  76a4: image_sample_lz v[104:106], [v82,v83,v85], s[8:15], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_76b0:
  76b0: v_mov_b32_e32 v83, 1.0
  76b4: s_andn2_b32 vcc_lo, exec_lo, s29
  76b8: v_mov_b32_e32 v82, v83
  76bc: v_mov_b32_e32 v81, v83
  76c0: s_cbranch_vccnz 0x1c7                                ; -> L_7de0
  76c4: s_nop 0
  76c8: s_lshl_b32 s8, s50, 5
  76cc: v_cubema_f32 v81, v77, v78, v79
  76d4: s_load_dwordx8 s[8:15], s[6:7], s8
  76dc: v_cubesc_f32 v82, v77, v78, v79
  76e4: v_cubetc_f32 v84, v77, v78, v79
  76ec: v_mov_b32_e32 v83, 0x3fc00000                        ; 0x3fc00000=1.5f
  76f4: v_rcp_f32_e64 v81, |v81|
  76fc: v_cubeid_f32 v77, v77, v78, v79
  7704: v_mul_legacy_f32_e32 v85, 0x42200000, v96            ; 0x42200000=40f
  770c: s_mov_b32 s32, 0
  7710: s_mov_b32 s33, 0xc00000
  7718: s_mov_b32 s34, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  7720: s_mov_b32 s35, 0
  7724: v_mad_f32 v78, v82, v81, v83
  772c: v_mac_f32_e32 v83, v84, v81
  7730: s_waitcnt lgkmcnt(0)
  7734: image_sample_l v[81:83], [v78,v83,v77,v85], s[8:15], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  7740: s_branch 0x1a7                                       ; -> L_7de0
  7744: s_nop 0
L_7748:
  7748: v_mov_b32_e32 v83, 1.0
  774c: v_mov_b32_e32 v97, 0
  7750: s_mov_b32 s16, exec_lo
  7754: v_mov_b32_e32 v82, v83
  7758: v_mov_b32_e32 v81, v83
  775c: v_mov_b32_e32 v106, v83
  7760: v_mov_b32_e32 v105, v83
  7764: v_mov_b32_e32 v104, v83
  7768: v_cmpx_gt_f32_e32 0x80000000, v102                   ; 0x80000000=-0f
  7770: s_cbranch_execz 0x199                                ; -> L_7dd8
  7774: s_nop 0
  7778: v_fma_mix_f32 v77, s13, v74, 0 op_sel_hi:[1,0,0]
  7780: v_mul_legacy_f32_e32 v78, v92, v89
  7784: v_fma_mix_f32 v104, v87, s32, 0 op_sel_hi:[0,1,0]
  778c: v_fma_f32 v106, v96, -v86, v92
  7794: v_fma_f32 v105, v96, -v85, v91
  779c: v_fma_f32 v79, -v77, v77, 1.0 clamp
  77a4: v_mul_legacy_f32_e32 v77, v92, v86
  77a8: v_fma_f32 v78, -v91, v88, -v78
  77b0: v_fma_f32 v81, v74, v107, s18 clamp
  77b8: v_fma_f32 v107, v96, -v84, v90
  77c0: v_fma_f32 v104, v84, v96, -v104
  77c8: v_fma_f32 v77, -v91, v85, -v77
  77d0: v_fmac_f32_e64 v78, -v90, v87
  77d8: v_fmac_f32_e64 v105, -v88, v101
  77e0: v_fmac_f32_e64 v106, -v89, v101
  77e8: v_fmac_f32_e64 v107, -v87, v101
  77f0: v_fmac_f32_e64 v77, -v90, v84
  77f8: v_fma_f32 v97, -v78, v89, -v92
  7800: v_fma_f32 v83, -v78, v88, -v91
  7808: v_fma_f32 v98, -v78, v87, -v90
  7810: v_add_f32_e32 v110, v104, v90
  7814: v_cmp_le_f32_e32 vcc_lo, 0, v77
  7818: v_fma_f32 v99, -v77, v86, -v92
  7820: v_fma_f32 v100, -v77, v84, -v90
  7828: s_mov_b32 s8, 0x3c9f7a3d                             ; 0x3c9f7a3d=0.01946747f
  7830: s_lshr_b32 s19, s20, 16
  7834: v_cndmask_b32_e64 v82, -v96, v96, vcc_lo
  783c: v_fmac_f32_e64 v97, -v82, v86
  7844: v_fmac_f32_e64 v83, -v82, v85
  784c: v_fmac_f32_e64 v98, -v82, v84
  7854: v_mul_legacy_f32_e32 v82, v97, v97
  7858: v_fmac_f32_e32 v82, v83, v83
  785c: v_fmac_f32_e32 v82, v98, v98
  7860: v_rsq_f32_e32 v82, v82
  7864: v_mul_legacy_f32_e32 v97, v82, v97
  7868: v_mul_legacy_f32_e32 v83, v82, v83
  786c: v_mul_legacy_f32_e32 v82, v82, v98
  7870: v_fma_f32 v98, -v77, v85, -v91
  7878: v_mul_legacy_f32_e32 v97, v97, v86
  787c: v_fmac_f32_e32 v97, v83, v85
  7880: v_mov_b32_e32 v83, 0x40400000                        ; 0x40400000=3f
  7888: v_fmac_f32_e32 v97, v82, v84
  788c: v_fma_f32 v84, v84, v96, v90
  7894: v_cndmask_b32_e64 v82, v97, -v97, vcc_lo
  789c: v_cmp_le_f32_e32 vcc_lo, 0, v78
  78a0: v_fmac_f32_e32 v84, v87, v101
  78a4: v_fma_mix_f32 v82, v82, s31, s31 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  78ac: v_cndmask_b32_e64 v97, -v101, v101, vcc_lo
  78b4: v_mac_f32_e32 v83, -2.0, v82
  78b8: v_fmac_f32_e64 v99, -v97, v89
  78c0: v_fmac_f32_e64 v98, -v97, v88
  78c8: v_fmac_f32_e64 v100, -v97, v87
  78d0: v_mul_f32_e32 v79, v79, v82
  78d4: v_mul_legacy_f32_e32 v82, s22, v103
  78d8: v_mul_legacy_f32_e32 v97, v99, v99
  78dc: v_mul_legacy_f32_e32 v81, v82, v81
  78e0: v_fmac_f32_e32 v97, v98, v98
  78e4: v_mul_legacy_f32_e32 v81, v81, v83
  78e8: v_fmac_f32_e32 v97, v100, v100
  78ec: v_rsq_f32_e32 v97, v97
  78f0: v_mul_legacy_f32_e32 v99, v97, v99
  78f4: v_mul_legacy_f32_e32 v98, v97, v98
  78f8: v_mul_legacy_f32_e32 v97, v97, v100
  78fc: v_fma_mix_f32 v100, v89, s32, 0 op_sel_hi:[0,1,0]
  7904: v_mul_legacy_f32_e32 v99, v99, v89
  7908: v_fma_f32 v100, v86, v96, -v100
  7910: v_fma_f32 v86, v86, v96, v92
  7918: v_fmac_f32_e32 v99, v98, v88
  791c: v_add_f32_e32 v109, v100, v92
  7920: v_fmac_f32_e32 v86, v89, v101
  7924: v_fmac_f32_e32 v99, v97, v87
  7928: v_sub_f32_e32 v89, v90, v104
  792c: v_mul_legacy_f32_e32 v90, v106, v106
  7930: v_cndmask_b32_e64 v97, v99, -v99, vcc_lo
  7938: v_fma_mix_f32 v99, v88, s32, 0 op_sel_hi:[0,1,0]
  7940: v_fmac_f32_e32 v90, v105, v105
  7944: v_fma_mix_f32 v97, v97, s34, s34 op_sel:[0,0,1] op_sel_hi:[0,1,1] clamp
  794c: v_fma_f32 v99, v85, v96, -v99
  7954: v_fma_f32 v85, v85, v96, v91
  795c: v_mul_legacy_f32_e32 v96, v109, v109
  7960: v_fmac_f32_e32 v90, v107, v107
  7964: v_mul_f32_e32 v79, v79, v97
  7968: v_add_f32_e32 v108, v99, v91
  796c: v_fmac_f32_e32 v85, v88, v101
  7970: v_mul_legacy_f32_e32 v101, v86, v86
  7974: v_sub_f32_e32 v88, v92, v100
  7978: v_sub_f32_e32 v87, v91, v99
  797c: v_fmac_f32_e32 v96, v108, v108
  7980: v_rsq_f32_e32 v90, v90
  7984: v_fmac_f32_e32 v101, v85, v85
  7988: v_fma_f32 v98, v97, -2.0, 0x40400000                 ; 0x40400000=3f
  7994: v_mul_f32_e32 v79, v79, v79
  7998: v_fmac_f32_e32 v96, v110, v110
  799c: v_fmac_f32_e32 v101, v84, v84
  79a0: v_mul_legacy_f32_e32 v81, v81, v98
  79a4: v_rsq_f32_e32 v96, v96
  79a8: v_mul_legacy_f32_e32 v91, v90, v105
  79ac: v_mul_legacy_f32_e32 v92, v90, v106
  79b0: v_mul_legacy_f32_e32 v90, v90, v107
  79b4: v_mul_legacy_f32_e32 v79, v81, v79
  79b8: v_rsq_f32_e32 v101, v101
  79bc: v_mul_legacy_f32_e32 v99, v96, v108
  79c0: v_mul_legacy_f32_e32 v100, v96, v109
  79c4: v_mul_legacy_f32_e32 v96, v96, v110
  79c8: v_mul_legacy_f32_e32 v84, v101, v84
  79cc: v_mul_legacy_f32_e32 v85, v101, v85
  79d0: v_mul_legacy_f32_e32 v86, v101, v86
  79d4: v_mul_legacy_f32_e32 v101, v88, v88
  79d8: v_mul_legacy_f32_e32 v104, v96, v91
  79dc: v_mul_legacy_f32_e32 v105, v99, v92
  79e0: v_mul_legacy_f32_e32 v107, v84, v99
  79e4: v_fmac_f32_e32 v101, v87, v87
  79e8: v_fma_f32 v104, v99, v90, -v104
  79f0: v_fma_f32 v105, v100, v91, -v105
  79f8: v_fmac_f32_e32 v101, v89, v89
  79fc: v_mul_legacy_f32_e32 v106, v104, v104
  7a00: v_rsq_f32_e32 v101, v101
  7a04: v_mul_legacy_f32_e32 v87, v101, v87
  7a08: v_mul_legacy_f32_e32 v88, v101, v88
  7a0c: v_mul_legacy_f32_e32 v89, v101, v89
  7a10: v_mul_legacy_f32_e32 v101, v100, v90
  7a14: v_fma_f32 v101, v96, v92, -v101
  7a1c: v_fmac_f32_e32 v106, v101, v101
  7a20: v_fmac_f32_e32 v106, v105, v105
  7a24: v_rsq_f32_e32 v106, v106
  7a28: v_mul_legacy_f32_e32 v101, v106, v101
  7a2c: v_mul_legacy_f32_e32 v104, v106, v104
  7a30: v_mul_legacy_f32_e32 v105, v106, v105
  7a34: v_mul_legacy_f32_e32 v106, v86, v96
  7a38: v_fma_f32 v96, v85, v96, -v107
  7a40: v_mul_legacy_f32_e32 v107, v89, v85
  7a44: v_fma_f32 v106, v84, v100, -v106
  7a4c: v_mul_legacy_f32_e32 v100, v85, v100
  7a50: v_fma_f32 v99, v86, v99, -v100
  7a58: v_mul_legacy_f32_e32 v100, v96, v96
  7a5c: v_fmac_f32_e32 v100, v106, v106
  7a60: v_fmac_f32_e32 v100, v99, v99
  7a64: v_rsq_f32_e32 v100, v100
  7a68: v_mul_legacy_f32_e32 v106, v100, v106
  7a6c: v_mul_legacy_f32_e32 v96, v100, v96
  7a70: v_mul_legacy_f32_e32 v99, v100, v99
  7a74: v_mul_legacy_f32_e32 v100, v88, v84
  7a78: v_fma_f32 v84, v87, v84, -v107
  7a80: v_fma_f32 v100, v89, v86, -v100
  7a88: v_mul_legacy_f32_e32 v86, v87, v86
  7a8c: v_fma_f32 v85, v88, v85, -v86
  7a94: v_mul_legacy_f32_e32 v86, v84, v84
  7a98: v_fmac_f32_e32 v86, v100, v100
  7a9c: v_fmac_f32_e32 v86, v85, v85
  7aa0: v_rsq_f32_e32 v86, v86
  7aa4: v_mul_legacy_f32_e32 v100, v86, v100
  7aa8: v_mul_legacy_f32_e32 v84, v86, v84
  7aac: v_mul_legacy_f32_e32 v85, v86, v85
  7ab0: v_mul_legacy_f32_e32 v86, v89, v92
  7ab4: v_fma_f32 v86, v88, v90, -v86
  7abc: v_mul_legacy_f32_e32 v90, v87, v90
  7ac0: v_mul_legacy_f32_e32 v88, v88, v91
  7ac4: v_fma_f32 v89, v89, v91, -v90
  7acc: v_fma_f32 v87, v87, v92, -v88
  7ad4: v_mul_legacy_f32_e32 v88, v89, v89
  7ad8: v_fmac_f32_e32 v88, v86, v86
  7adc: v_fmac_f32_e32 v88, v87, v87
  7ae0: v_rsq_f32_e32 v88, v88
  7ae4: v_mul_legacy_f32_e32 v86, v88, v86
  7ae8: v_mul_legacy_f32_e32 v89, v88, v89
  7aec: v_mul_legacy_f32_e32 v87, v88, v87
  7af0: v_mul_legacy_f32_e32 v88, v104, v96
  7af4: v_fmac_f32_e32 v88, v101, v106
  7af8: v_fmac_f32_e32 v88, v105, v99
  7afc: v_fma_f32 v91, 0xbb8edf71, |v88|, s8                 ; 0xbb8edf71=-0.004360132f
  7b08: v_sub_f32_e64 v90, 1.0, |v88|
  7b10: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v88             ; 0x80000000=-0f
  7b18: v_fma_f32 v91, v91, |v88|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  7b24: v_sqrt_f32_e32 v90, v90
  7b28: v_fma_f32 v91, v91, |v88|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  7b34: v_fma_f32 v91, v91, |v88|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  7b40: v_fma_f32 v91, v91, |v88|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  7b4c: v_mul_legacy_f32_e32 v92, v91, v90
  7b50: v_fma_f32 v88, -v91, v90, 0x40490fdb                 ; 0x40490fdb=3.141593f
  7b5c: v_mul_legacy_f32_e32 v90, v96, v84
  7b60: v_mul_legacy_f32_e32 v84, v84, v89
  7b64: v_cndmask_b32_e32 v88, v88, v92, vcc_lo
  7b68: v_fmac_f32_e32 v90, v106, v100
  7b6c: v_fmac_f32_e32 v84, v100, v86
  7b70: v_mov_b32_e32 v106, 1.0
  7b74: v_fmac_f32_e32 v90, v99, v85
  7b78: v_fmac_f32_e32 v84, v85, v87
  7b7c: v_fma_f32 v92, 0xbb8edf71, |v90|, s8                 ; 0xbb8edf71=-0.004360132f
  7b88: v_sub_f32_e64 v91, 1.0, |v90|
  7b90: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v90             ; 0x80000000=-0f
  7b98: v_sub_f32_e64 v85, 1.0, |v84|
  7ba0: v_fma_f32 v92, v92, |v90|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  7bac: v_sqrt_f32_e32 v91, v91
  7bb0: v_fma_f32 v92, v92, |v90|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  7bbc: v_sqrt_f32_e32 v85, v85
  7bc0: v_fma_f32 v92, v92, |v90|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  7bcc: v_fma_f32 v92, v92, |v90|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  7bd8: v_mul_legacy_f32_e32 v96, v92, v91
  7bdc: v_fma_f32 v90, -v92, v91, 0x40490fdb                 ; 0x40490fdb=3.141593f
  7be8: v_fma_f32 v91, 0xbb8edf71, |v84|, s8                 ; 0xbb8edf71=-0.004360132f
  7bf4: v_cndmask_b32_e32 v90, v90, v96, vcc_lo
  7bf8: v_fma_f32 v91, v91, |v84|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  7c04: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v84             ; 0x80000000=-0f
  7c0c: v_fma_f32 v91, v91, |v84|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  7c18: v_fma_f32 v91, v91, |v84|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  7c24: v_fma_f32 v91, v91, |v84|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  7c30: v_mul_legacy_f32_e32 v92, v91, v85
  7c34: v_fma_f32 v84, -v91, v85, 0x40490fdb                 ; 0x40490fdb=3.141593f
  7c40: v_mul_legacy_f32_e32 v85, v89, v104
  7c44: v_mov_b32_e32 v104, v106
  7c48: v_cndmask_b32_e32 v84, v84, v92, vcc_lo
  7c4c: v_fmac_f32_e32 v85, v86, v101
  7c50: v_fmac_f32_e32 v85, v87, v105
  7c54: v_mov_b32_e32 v105, v106
  7c58: v_fma_f32 v87, 0xbb8edf71, |v85|, s8                 ; 0xbb8edf71=-0.004360132f
  7c64: v_sub_f32_e64 v86, 1.0, |v85|
  7c6c: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v85             ; 0x80000000=-0f
  7c74: v_fma_f32 v87, v87, |v85|, 0xbd38da84                ; 0xbd38da84=-0.04513027f
  7c80: v_sqrt_f32_e32 v86, v86
  7c84: v_fma_f32 v87, v87, |v85|, 0x3db42b3c                ; 0x3db42b3c=0.08797309f
  7c90: v_fma_f32 v87, v87, |v85|, 0xbe5bae85                ; 0xbe5bae85=-0.2145329f
  7c9c: v_fma_f32 v87, v87, |v85|, 0x3fc90fdb                ; 0x3fc90fdb=1.570796f
  7ca8: v_mul_legacy_f32_e32 v89, v87, v86
  7cac: v_fma_f32 v85, -v87, v86, 0x40490fdb                 ; 0x40490fdb=3.141593f
  7cb8: v_add_f32_e32 v86, 0xc0c90fdb, v88                   ; 0xc0c90fdb=-6.283185f
  7cc0: v_cndmask_b32_e32 v85, v85, v89, vcc_lo
  7cc4: v_add_f32_e32 v86, v86, v90
  7cc8: s_andn2_b32 vcc_lo, exec_lo, s30
  7ccc: v_add_f32_e32 v84, v86, v84
  7cd0: v_add_f32_e32 v84, v84, v85
  7cd4: v_max_f32_e32 v84, 0, v84
  7cd8: v_mul_legacy_f32_e32 v97, v79, v84
  7cdc: s_cbranch_vccnz 28                                   ; -> L_7d50
  7ce0: s_lshl_b32 s8, s12, 5
  7ce4: v_sub_f32_e32 v82, 1.0, v102
  7ce8: s_load_dwordx8 s[8:15], s[6:7], s8
  7cf0: v_fma_mix_f32 v79, v78, s19, 0 op_sel_hi:[0,1,0]
  7cf8: v_fma_mix_f32 v81, v77, s20, 0 op_sel_hi:[0,1,0]
  7d00: s_movk_i32 s32, 0x92
  7d04: v_rcp_f32_e64 v82, v82 div:2
  7d0c: s_mov_b32 s33, 0xc00000
  7d14: v_fma_mix_f32 v79, v79, s40, 0 op_sel_hi:[0,1,0]
  7d1c: v_fma_mix_f32 v81, v81, s40, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  7d24: s_mov_b32 s34, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  7d2c: s_mov_b32 s35, 0
  7d30: v_fma_f32 v79, v79, v82, 0.5
  7d38: v_fma_f32 v81, -v81, v82, 0.5
  7d40: s_waitcnt lgkmcnt(0)
  7d44: image_sample_lz v[104:106], [v79,v81], s[8:15], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_7d50:
  7d50: v_mov_b32_e32 v83, 1.0
  7d54: s_andn2_b32 vcc_lo, exec_lo, s29
  7d58: v_mov_b32_e32 v82, v83
  7d5c: v_mov_b32_e32 v81, v83
  7d60: s_cbranch_vccnz 29                                   ; -> L_7dd8
  7d64: s_nop 0
  7d68: s_lshl_b32 s8, s50, 5
  7d6c: v_sub_f32_e32 v79, 1.0, v102
  7d70: s_load_dwordx8 s[8:15], s[6:7], s8
  7d78: v_fma_mix_f32 v81, s19, 1.0, s20 op_sel_hi:[1,0,1]
  7d80: v_mul_legacy_f32_e32 v82, -0.5, v102
  7d84: v_fma_mix_f32 v78, v78, s41, 0 op_sel_hi:[0,1,0]
  7d8c: v_rcp_f32_e32 v79, v79
  7d90: v_fma_mix_f32 v77, v77, s51, 0 op_sel_hi:[0,1,0]
  7d98: s_movk_i32 s32, 0x92
  7d9c: v_mul_legacy_f32_e64 v81, v82, v81 clamp
  7da4: s_mov_b32 s33, 0xc00000
  7dac: s_mov_b32 s34, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  7db4: s_mov_b32 s35, 0
  7db8: v_fmac_f32_e64 v94, -v77, v79
  7dc0: v_fmac_f32_e32 v93, v78, v79
  7dc4: v_mul_legacy_f32_e32 v77, v81, v95
  7dc8: s_waitcnt lgkmcnt(0)
  7dcc: image_sample_l v[81:83], [v93,v94,v77], s[8:15], s[32:35] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_7dd8:
  7dd8: s_mov_b32 exec_lo, s16
  7ddc: s_nop 0
L_7de0:
  7de0: v_nop
  7de4: s_load_dwordx4 s[8:11], s[4:5], 0x180
  7dec: s_and_b32 s12, s28, 0x1ff
  7df4: s_waitcnt vmcnt(0)
  7df8: v_add_f32_e32 v78, -1.0, v81
  7dfc: s_lshl_b32 s12, s12, 4
  7e00: v_add_f32_e32 v79, -1.0, v82
  7e04: v_add_f32_e32 v81, -1.0, v83
  7e08: s_andn2_b32 vcc_lo, exec_lo, s30
  7e0c: s_waitcnt lgkmcnt(0)
  7e10: s_buffer_load_dwordx4 s[8:11], s[8:11], s12
  7e18: s_lshr_b32 s12, s21, 9
  7e1c: v_cvt_f32_ubyte0_e32 v77, s12
  7e20: v_mul_legacy_f32_e32 v77, 0x3b808081, v77            ; 0x3b808081=0.003921569f
  7e28: v_fma_f32 v82, v77, v78, 1.0
  7e30: v_fma_f32 v83, v77, v79, 1.0
  7e38: v_fma_f32 v78, v77, v81, 1.0
  7e40: s_waitcnt lgkmcnt(0)
  7e44: v_mul_legacy_f32_e64 v81, s8, s11
  7e4c: v_mul_legacy_f32_e64 v79, s9, s11
  7e54: v_mul_legacy_f32_e64 v77, s10, s11
  7e5c: s_cbranch_vccnz 36                                   ; -> L_7ef0
  7e60: s_and_b32 s8, s48, 0xffffff
  7e68: s_cmp_eq_u32 s8, 0
  7e6c: s_cbranch_scc1 20                                    ; -> L_7ec0
  7e70: v_sub_f32_e32 v84, 1.0, v105
  7e74: v_cvt_f32_ubyte0_e32 v85, s8
  7e78: v_cvt_f32_ubyte1_e32 v87, s8
  7e7c: v_cvt_f32_ubyte2_e32 v89, s8
  7e80: v_mov_b32_e32 v86, v84
  7e84: v_mov_b32_e32 v88, v84
  7e88: v_fmac_f32_e64 v84, 0x3b808081, v89 clamp            ; 0x3b808081=0.003921569f
  7e94: v_fmac_f32_e64 v86, 0x3b808081, v85 clamp            ; 0x3b808081=0.003921569f
  7ea0: v_fmac_f32_e64 v88, 0x3b808081, v87 clamp            ; 0x3b808081=0.003921569f
  7eac: v_mul_legacy_f32_e32 v106, v84, v104
  7eb0: v_mul_legacy_f32_e32 v85, v86, v104
  7eb4: v_mul_legacy_f32_e32 v105, v88, v104
  7eb8: v_mov_b32_e32 v104, v85
  7ebc: s_nop 0
L_7ec0:
  7ec0: v_fma_mix_f32 v74, s17, v74, s3 op_sel_hi:[1,0,0] clamp
  7ec8: v_sub_f32_e32 v84, 1.0, v104
  7ecc: v_sub_f32_e32 v85, 1.0, v105
  7ed0: v_sub_f32_e32 v86, 1.0, v106
  7ed4: v_fmac_f32_e32 v104, v74, v84
  7ed8: v_fmac_f32_e32 v105, v74, v85
  7edc: v_fmac_f32_e32 v106, v74, v86
  7ee0: v_mul_legacy_f32_e32 v81, v104, v81
  7ee4: v_mul_legacy_f32_e32 v79, v105, v79
  7ee8: v_mul_legacy_f32_e32 v77, v106, v77
  7eec: s_nop 0
L_7ef0:
  7ef0: v_mul_legacy_f32_e64 v74, -v32, v80
  7ef8: s_lshr_b32 s3, s17, 25
  7efc: v_mul_legacy_f32_e32 v80, v81, v82
  7f00: v_mul_legacy_f32_e32 v82, v79, v83
  7f04: v_cvt_f32_ubyte0_e32 v83, s3
  7f08: v_fmac_f32_e64 v74, -v31, v76
  7f10: v_mul_legacy_f32_e32 v76, v77, v78
  7f14: v_cndmask_b32_e64 v95, v81, v80, s29
  7f1c: v_cndmask_b32_e64 v93, v79, v82, s29
  7f24: v_mul_legacy_f32_e32 v104, 0x3c010204, v83           ; 0x3c010204=0.007874016f
  7f2c: v_fma_f32 v105, -v75, -v33, -v74
  7f34: v_cndmask_b32_e64 v102, v77, v76, s29
  7f3c: s_nop 0
L_7f40:
  7f40: s_mov_b32 exec_lo, s1
  7f44: v_mov_b32_e32 v74, 0
  7f48: s_mov_b32 s1, exec_lo
  7f4c: v_mov_b32_e32 v75, v74
  7f50: v_mov_b32_e32 v76, v74
  7f54: v_cmpx_lt_f32_e32 0, v97
  7f58: s_cbranch_execz 23                                   ; -> L_7fb8
  7f5c: s_nop 0
  7f60: v_fmac_f32_e64 v63, -v104, v63
  7f68: v_mul_legacy_f32_e32 v74, -2.0, v105
  7f6c: v_mul_legacy_f32_e32 v77, v102, v97
  7f70: v_fma_f32 v75, v63, v63, 1.0
  7f78: v_fmac_f32_e32 v75, v74, v63
  7f7c: v_fma_f32 v63, -v63, v63, 1.0
  7f84: v_log_f32_e32 v74, v75
  7f88: v_mul_legacy_f32_e32 v75, v93, v97
  7f8c: v_mul_legacy_f32_e32 v74, 0x3fc00000, v74            ; 0x3fc00000=1.5f
  7f94: v_exp_f32_e32 v74, v74
  7f98: v_rcp_f32_e32 v74, v74
  7f9c: v_mul_legacy_f32_e32 v63, v63, v74
  7fa0: v_mul_legacy_f32_e32 v74, v95, v97
  7fa4: v_mul_legacy_f32_e32 v63, 0x3da2f983, v63            ; 0x3da2f983=0.07957747f
  7fac: v_mul_legacy_f32_e32 v76, v74, v63
  7fb0: v_mul_legacy_f32_e32 v75, v75, v63
  7fb4: v_mul_legacy_f32_e32 v74, v77, v63
L_7fb8:
  7fb8: s_mov_b32 exec_lo, s1
  7fbc: v_add_f32_e32 v63, v72, v73
  7fc0: v_add_f32_e32 v70, v70, v71
  7fc4: v_add_f32_e32 v68, v68, v69
  7fc8: v_cmp_lt_f32_e32 vcc_lo, v54, v11
  7fcc: v_cmp_lt_f32_e64 s1, v11, v56
  7fd4: v_add_f32_e32 v63, v63, v67
  7fd8: v_add_f32_e32 v66, v70, v66
  7fdc: v_add_f32_e32 v67, v68, v65
  7fe0: v_max_f32_e32 v68, 0x358637bd, v62                   ; 0x358637bd=1e-06f
  7fe8: v_max_f32_e32 v69, 0x358637bd, v61                   ; 0x358637bd=1e-06f
  7ff0: v_mul_legacy_f32_e32 v63, v76, v63
  7ff4: v_mul_legacy_f32_e32 v65, v75, v66
  7ff8: v_mul_legacy_f32_e32 v66, v74, v67
  7ffc: v_max_f32_e32 v67, 0x358637bd, v64                   ; 0x358637bd=1e-06f
  8004: s_and_b32 s1, vcc_lo, s1
  8008: s_and_saveexec_b32 s1, s1
  800c: s_cbranch_execz 30                                   ; -> L_8088
  8010: v_sub_f32_e32 v48, v11, v54
  8014: v_rcp_f32_e32 v72, v67
  8018: v_add_f32_e32 v22, v44, v22
  801c: v_add_f32_e32 v21, v46, v21
  8020: v_add_f32_e32 v20, v45, v20
  8024: v_mul_legacy_f32_e32 v48, 0xbfb8aa3b, v48            ; 0xbfb8aa3b=-1.442695f
  802c: v_rcp_f32_e32 v73, v68
  8030: v_mul_legacy_f32_e32 v70, v48, v64
  8034: v_mul_legacy_f32_e32 v71, v48, v62
  8038: v_mul_legacy_f32_e32 v48, v48, v61
  803c: v_rcp_f32_e32 v74, v69
  8040: v_exp_f32_e32 v70, v70
  8044: v_exp_f32_e32 v71, v71
  8048: v_exp_f32_e32 v48, v48
  804c: v_sub_f32_e32 v70, 1.0, v70
  8050: v_sub_f32_e32 v71, 1.0, v71
  8054: v_mul_legacy_f32_e32 v70, v70, v63
  8058: v_sub_f32_e32 v48, 1.0, v48
  805c: v_mul_legacy_f32_e32 v71, v71, v65
  8060: v_mul_legacy_f32_e32 v70, v70, v72
  8064: v_mul_legacy_f32_e32 v48, v48, v66
  8068: v_mul_legacy_f32_e32 v71, v71, v73
  806c: s_waitcnt vmcnt(0)
  8070: v_fmac_f32_e32 v22, v70, v50
  8074: v_mul_legacy_f32_e32 v48, v48, v74
  8078: v_fmac_f32_e32 v21, v71, v51
  807c: v_fmac_f32_e32 v20, v48, v52
  8080: v_mov_b32_e32 v48, 1
  8084: s_nop 0
L_8088:
  8088: s_mov_b32 exec_lo, s1
  808c: s_load_dwordx4 s[8:11], s[4:5], 0x140
  8094: v_mul_legacy_f32_e32 v60, 0xbfb8aa3b, v60            ; 0xbfb8aa3b=-1.442695f
  809c: v_mul_hi_u32 v70, 0xaaaaaaab, v0                     ; 0xaaaaaaab=f16(-0.052094,-0.052063)
  80a8: v_add_f32_e32 v40, 1.0, v40
  80ac: s_mov_b32 s20, exec_lo
  80b0: v_mul_legacy_f32_e32 v64, v60, v64
  80b4: v_mul_legacy_f32_e32 v62, v60, v62
  80b8: v_mul_legacy_f32_e32 v60, v60, v61
  80bc: v_mul_hi_u32 v61, 0xaaaaaaab, v1                     ; 0xaaaaaaab=f16(-0.052094,-0.052063)
  80c8: v_exp_f32_e32 v64, v64
  80cc: v_exp_f32_e32 v72, v60
  80d0: v_lshrrev_b32_e32 v61, 1, v61
  80d4: s_waitcnt lgkmcnt(0)
  80d8: s_buffer_load_dwordx8 s[8:15], s[8:11], s68
  80e0: v_exp_f32_e32 v71, v62
  80e4: v_lshl_add_u32 v61, v61, 1, v61
  80ec: v_rcp_f32_e32 v62, v68
  80f0: v_lshrrev_b32_e32 v68, 1, v70
  80f4: v_sub_f32_e32 v73, 1.0, v72
  80f8: v_sub_nc_u32_e32 v61, v1, v61
  80fc: v_rcp_f32_e32 v60, v67
  8100: v_lshl_add_u32 v68, v68, 1, v68
  8108: v_sub_f32_e32 v70, 1.0, v71
  810c: v_mul_legacy_f32_e32 v66, v73, v66
  8110: v_rcp_f32_e32 v67, v69
  8114: v_sub_f32_e32 v69, 1.0, v64
  8118: v_sub_nc_u32_e32 v68, v0, v68
  811c: v_mul_legacy_f32_e32 v65, v70, v65
  8120: s_waitcnt lgkmcnt(0)
  8124: v_mul_legacy_f32_e32 v70, s10, v58
  8128: v_mul_legacy_f32_e32 v63, v69, v63
  812c: v_mul_legacy_f32_e32 v69, s9, v58
  8130: v_mul_legacy_f32_e32 v65, v65, v62
  8134: v_fmac_f32_e32 v70, s14, v59
  8138: v_mul_legacy_f32_e32 v66, v66, v67
  813c: v_or_b32_e32 v67, v61, v68
  8140: v_mul_legacy_f32_e32 v68, s8, v58
  8144: v_mul_legacy_f32_e32 v63, v63, v60
  8148: v_fmac_f32_e32 v69, s13, v59
  814c: v_fmac_f32_e32 v70, s26, v57
  8150: s_waitcnt vmcnt(0)
  8154: v_mul_legacy_f32_e32 v61, v65, v51
  8158: v_fmac_f32_e32 v68, s12, v59
  815c: v_mul_legacy_f32_e32 v60, v63, v50
  8160: v_fmac_f32_e32 v44, v63, v50
  8164: v_max3_f32 v63, v63, v65, v66
  816c: v_fmac_f32_e32 v69, s25, v57
  8170: v_fmac_f32_e32 v68, s24, v57
  8174: v_mul_legacy_f32_e32 v50, v64, v50
  8178: v_add_f32_e32 v64, s27, v70
  817c: v_fmac_f32_e32 v37, v63, v58
  8180: v_fmac_f32_e32 v39, v63, v59
  8184: v_add_f32_e32 v58, s11, v68
  8188: v_add_f32_e32 v59, s15, v69
  818c: v_fmac_f32_e32 v46, v65, v51
  8190: v_mul_legacy_f32_e32 v62, v66, v52
  8194: v_fmac_f32_e32 v45, v66, v52
  8198: v_mul_legacy_f32_e32 v51, v71, v51
  819c: v_mul_legacy_f32_e32 v52, v72, v52
  81a0: v_fmac_f32_e32 v38, v63, v57
  81a4: v_add_f32_e32 v36, v63, v36
  81a8: v_fmac_f32_e32 v42, v58, v63
  81ac: v_fmac_f32_e32 v43, v59, v63
  81b0: v_fmac_f32_e32 v41, v64, v63
  81b4: v_cmpx_eq_u32_e32 0, v67
  81b8: s_cbranch_execz 51                                   ; -> L_8288
  81bc: s_nop 0
  81c0: v_mul_legacy_f32_e32 v57, v60, v16
  81c4: v_mul_legacy_f32_e32 v58, v61, v16
  81c8: v_mul_legacy_f32_e32 v59, v62, v16
  81cc: v_cmp_lt_f32_e32 vcc_lo, 0x38d1b717, v57             ; 0x38d1b717=0.0001f
  81d4: v_cmp_lt_f32_e64 s1, 0x38d1b717, v58                 ; 0x38d1b717=0.0001f
  81e0: v_cmp_lt_f32_e64 s2, 0x38d1b717, v59                 ; 0x38d1b717=0.0001f
  81ec: s_or_b32 s1, vcc_lo, s1
  81f0: s_or_b32 s1, s1, s2
  81f4: s_and_saveexec_b32 s1, s1
  81f8: s_cbranch_execz 35                                   ; -> L_8288
  81fc: s_nop 0
  8200: s_load_dwordx4 s[16:19], s[4:5], 0x100
  8208: s_load_dwordx8 s[8:15], s[96:97], 0x120
  8210: s_waitcnt lgkmcnt(0)
  8214: s_buffer_load_dword s21, s[16:19], 0x240
  821c: s_buffer_load_dwordx2 s[2:3], s[16:19], 0x250
  8224: s_waitcnt lgkmcnt(0)
  8228: v_rcp_f32_e32 v57, s21
  822c: v_mul_legacy_f32_e64 v54, v54, v57 clamp
  8234: v_mul_legacy_f32_e64 v57, 0x42880000, s2             ; 0x42880000=68f
  8240: v_fma_f32 v54, v54, s3, 1.0
  8248: v_log_f32_e32 v54, v54
  824c: v_mul_legacy_f32_e32 v54, v57, v54
  8250: v_cvt_i32_f32_e32 v54, v54
  8254: image_load v[63:66], [v24,v23,v54], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  8260: v_max_u32_e32 v5, v5, v54
  8264: v_min_u32_e32 v15, v15, v54
  8268: s_waitcnt vmcnt(0)
  826c: v_add_f32_e32 v65, v65, v62
  8270: v_add_f32_e32 v64, v64, v61
  8274: v_add_f32_e32 v63, v63, v60
  8278: image_store v[63:66], [v24,v23,v54], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  8284: s_nop 0
L_8288:
  8288: s_mov_b32 exec_lo, s20
  828c: s_add_i32 s55, s55, 1
  8290: v_cmp_ge_f32_e64 s1, v56, v49
  8298: v_cvt_f32_i32_e32 v54, s55
  829c: v_cmp_ge_f32_e32 vcc_lo, v54, v47
  82a0: s_or_b32 s1, s1, vcc_lo
  82a4: s_and_saveexec_b32 s1, s1
  82a8: s_andn2_b32 s54, s54, exec_lo
  82ac: s_cbranch_scc1 -2400                                 ; -> L_5d30
  82b0: s_mov_b32 exec_lo, s53
  82b4: s_nop 0
L_82b8:
  82b8: s_mov_b32 exec_lo, s39
  82bc: v_cmp_lt_f32_e32 vcc_lo, 0, v40
  82c0: v_cmp_lt_f32_e64 s1, 0, v36
  82c8: s_and_b32 s1, s1, vcc_lo
  82cc: s_and_saveexec_b32 s1, s1
  82d0: s_cbranch_execz 45                                   ; -> L_8388
  82d4: s_nop 0
  82d8: s_load_dwordx4 s[8:11], s[96:97], 0x1e0
  82e0: v_rcp_f32_e32 v47, v36
  82e4: v_rcp_f32_e32 v40, v40
  82e8: v_mul_legacy_f32_e32 v42, v42, v47
  82ec: v_mul_legacy_f32_e32 v43, v43, v47
  82f0: v_mul_legacy_f32_e32 v41, v41, v47
  82f4: v_mul_legacy_f32_e32 v39, v39, v47
  82f8: v_mul_legacy_f32_e32 v37, v37, v47
  82fc: v_mul_legacy_f32_e32 v38, v38, v47
  8300: v_fmac_f32_e32 v4, v36, v40
  8304: v_mul_legacy_f32_e64 v39, -s37, v39
  830c: s_waitcnt lgkmcnt(0)
  8310: s_buffer_load_dwordx16 s[8:23], s[8:11], 0x1a0
  8318: v_fmac_f32_e64 v39, -s36, v37
  8320: v_fmac_f32_e64 v39, -s38, v38
  8328: s_waitcnt vmcnt(0), lgkmcnt(0)
  832c: v_mul_legacy_f32_e32 v50, s11, v42
  8330: v_mul_legacy_f32_e32 v51, s8, v42
  8334: v_mul_legacy_f32_e32 v42, s9, v42
  8338: v_fmac_f32_e32 v50, s15, v43
  833c: v_fmac_f32_e32 v51, s12, v43
  8340: v_fmac_f32_e32 v42, s13, v43
  8344: v_fmac_f32_e32 v50, s19, v41
  8348: v_fmac_f32_e32 v51, s16, v41
  834c: v_fmac_f32_e32 v42, s17, v41
  8350: v_sub_f32_e32 v41, 0.5, v8
  8354: v_add_f32_e32 v50, s23, v50
  8358: v_add_f32_e32 v42, s21, v42
  835c: v_rcp_f32_e32 v43, v50
  8360: v_add_f32_e32 v50, s20, v51
  8364: v_sub_f32_e32 v51, 0.5, v6
  8368: v_mul_legacy_f32_e32 v47, v50, v43
  836c: v_mul_legacy_f32_e32 v42, v42, v43
  8370: v_mul_legacy_f32_e32 v43, v36, v40
  8374: v_fmac_f32_e32 v41, 0.5, v47
  8378: v_fmac_f32_e32 v51, -0.5, v42
  837c: v_fmac_f32_e32 v10, v39, v43
  8380: v_fmac_f32_e32 v9, v41, v43
  8384: v_fmac_f32_e32 v13, v51, v43
L_8388:
  8388: s_mov_b32 exec_lo, s1
  838c: v_cmp_eq_u32_e32 vcc_lo, 0, v48
  8390: v_cmp_le_f32_e64 s1, v49, v11
  8398: v_add_f32_e32 v36, v44, v22
  839c: v_add_f32_e32 v39, v46, v21
  83a0: v_add_f32_e32 v38, v45, v20
  83a4: s_and_b32 s2, s0, vcc_lo
  83a8: v_add_f32_e32 v28, v44, v28
  83ac: s_and_b32 vcc_lo, s1, s2
  83b0: v_add_f32_e32 v27, v46, v27
  83b4: v_add_f32_e32 v26, v45, v26
  83b8: v_cndmask_b32_e32 v22, v22, v36, vcc_lo
  83bc: v_cndmask_b32_e32 v21, v21, v39, vcc_lo
  83c0: v_cndmask_b32_e32 v20, v20, v38, vcc_lo
  83c4: s_nop 0
L_83c8:
  83c8: s_mov_b32 exec_lo, s52
  83cc: s_cmp_eq_u32 s62, s61
  83d0: s_cbranch_scc0 -8213                                 ; -> L_0380
  83d4: s_nop 0
L_83d8:
  83d8: s_add_i32 s98, s98, 1
  83dc: s_cmp_eq_u32 s98, 12
  83e0: s_cbranch_scc0 -8247                                 ; -> L_0308
  83e4: v_mul_hi_u32 v6, 0xaaaaaaab, v0                      ; 0xaaaaaaab=f16(-0.052094,-0.052063)
  83f0: v_mul_hi_u32 v7, 0xaaaaaaab, v1                      ; 0xaaaaaaab=f16(-0.052094,-0.052063)
  83fc: s_mov_b32 s16, exec_lo
  8400: v_lshrrev_b32_e32 v6, 1, v6
  8404: v_lshrrev_b32_e32 v7, 1, v7
  8408: v_lshl_add_u32 v6, v6, 1, v6
  8410: v_lshl_add_u32 v7, v7, 1, v7
  8418: v_sub_nc_u32_e32 v6, v0, v6
  841c: v_sub_nc_u32_e32 v7, v1, v7
  8420: v_or_b32_e32 v6, v7, v6
  8424: v_cmpx_eq_u32_e32 0, v6
  8428: s_cbranch_execz 17                                   ; -> L_8470
  842c: s_load_dwordx8 s[0:7], s[96:97], 0x160
  8434: s_load_dwordx8 s[8:15], s[96:97], 0x100
  843c: v_mov_b32_e32 v16, v15
  8440: v_mov_b32_e32 v17, v15
  8444: v_mov_b32_e32 v18, v15
  8448: v_mov_b32_e32 v6, v5
  844c: v_mov_b32_e32 v7, v5
  8450: v_mov_b32_e32 v8, v5
  8454: s_waitcnt lgkmcnt(0)
  8458: image_store v[15:18], [v24,v23], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  8464: image_store v[5:8], [v24,v23], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_8470:
  8470: s_mov_b32 exec_lo, s16
  8474: v_nop
  8478: s_load_dwordx8 s[8:15], s[96:97], 0x180
  8480: s_load_dwordx8 s[0:7], s[96:97], 0x140
  8488: v_mov_b32_e32 v11, v10
  848c: v_mov_b32_e32 v12, v4
  8490: v_mov_b32_e32 v10, v13
  8494: s_waitcnt lgkmcnt(0)
  8498: image_load v[5:8], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  84a0: s_waitcnt vmcnt(0)
  84a4: v_fmac_f32_e32 v7, s89, v26
  84a8: v_fmac_f32_e32 v6, s89, v27
  84ac: v_fmac_f32_e32 v5, s89, v28
  84b0: image_store v[5:8], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  84b8: image_load v[5:8], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  84c0: v_nop
  84c4: s_load_dwordx8 s[8:15], s[96:97], 0x1a0
  84cc: s_waitcnt vmcnt(0)
  84d0: v_fmac_f32_e32 v7, s89, v20
  84d4: v_fmac_f32_e32 v6, s89, v21
  84d8: v_fmac_f32_e32 v5, s89, v22
  84dc: image_store v[5:8], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  84e4: s_waitcnt lgkmcnt(0)
  84e8: image_store v[9:12], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  84f0: s_endpgm
  84f4: s_endpgm

; === EMBEDDED CONSTANT POOL (124 bytes / 31 dwords) ===
;   +0000: 0x00000000 0x00000002 0x00000001 0x00000003  | f32:          0 2.8026e-45 1.4013e-45 4.2039e-45
;   +0010: 0x00000000 0x00000000 0x00000000 0x3f000000  | f32:          0          0          0        0.5
;   +0020: 0x00000000 0x00000000 0x00000000 0x3f000000  | f32:          0          0          0        0.5
;   +0030: 0x00000000 0x00000000 0x00000000 0x3f000000  | f32:          0          0          0        0.5
;   +0040: 0x3f000000 0x3f000000 0x00000000 0x3f000000  | f32:        0.5        0.5          0        0.5
;   +0050: 0x00000000 0x3f000000 0x00000000 0x3f000000  | f32:          0        0.5          0        0.5
;   +0060: 0x3f000000 0x3f000000 0x3f000000 0x3f000000  | f32:        0.5        0.5        0.5        0.5
;   +0070: 0x00000000 0x00000000 0x00000000             | f32:          0          0          0
