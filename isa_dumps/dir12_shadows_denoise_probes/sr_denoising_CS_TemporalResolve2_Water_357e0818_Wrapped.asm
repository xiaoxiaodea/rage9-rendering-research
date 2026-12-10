; ============================================================================
; SHADER: sr_denoising:CS_TemporalResolve2_Water_357e0818_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x1332c (78276B, header) | INSNS: 16774 | BAD: 0 | CONST_POOL: 64B
; ----------------------------------------------------------------------------
; USED RESOURCES (17 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 90 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x110 (272) reg= 91 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2b0 (688) reg= 65 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x408 (1032) reg= 17 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=409 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=388 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=392 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=395 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=330 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=393 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg=411 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg=399 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg=387 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x080 (128) reg= 31 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x090 (144) reg= 36 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x098 (152) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=23 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=23 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=22 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=22 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=346 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=320 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=141 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=326 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=324 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=352 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=359 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=395 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=402 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=330 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=242 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=388 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=392 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=409 tbl_off=0x000
;   slot= 2 type=constants      sgpr=s6..s9 base_reg=500 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s72, s5
  0008: s_mov_b32 s5, 0
  000c: s_mov_b32 s73, 0
  0010: s_load_dwordx4 s[0:3], s[4:5], 0x1020
  0018: s_load_dwordx4 s[12:15], s[72:73], null
  0020: v_mov_b32_e32 v3, 0
  0024: s_load_dwordx4 s[56:59], s[72:73], 32
  002c: s_mov_b32 s74, 0
  0030: s_waitcnt lgkmcnt(0)
  0034: s_buffer_load_dwordx4 s[52:55], s[0:3], 80
  003c: s_buffer_load_dwordx4 s[92:95], s[0:3], 32
  0044: s_waitcnt lgkmcnt(0)
  0048: v_add_f32_e64 v55, s55, s55
  0050: v_cmp_lt_f32_e64 s[6:7], s92, s52
  0058: v_add_f32_e64 v56, s54, s54
  0060: v_cndmask_b32_e64 v2, 2, 1, s[6:7]
  0068: v_readfirstlane_b32 s75, v2
  006c: s_mul_i32 s16, s75, s75
  0070: v_cvt_f32_u32_e32 v2, s16
  0074: s_sub_i32 s7, 0, s16
  0078: v_rcp_iflag_f32_e32 v2, v2
  007c: v_mul_legacy_f32_e32 v2, 0x4f7ffffe, v2
  0084: v_cvt_u32_f32_e32 v2, v2
  0088: v_readfirstlane_b32 s6, v2
  008c: s_mul_i32 s7, s7, s6
  0090: s_mul_hi_u32 s7, s6, s7
  0094: s_add_i32 s6, s6, s7
  0098: s_mul_hi_u32 s7, s10, s6
  009c: s_mul_i32 s6, s7, s16
  00a0: s_add_i32 s8, s7, 1
  00a4: s_sub_i32 s6, s10, s6
  00a8: s_cmp_le_u32 s16, s6
  00ac: s_cselect_b32 s7, s8, s7
  00b0: s_sub_i32 s8, s6, s16
  00b4: s_cmp_le_u32 s16, s6
  00b8: s_cselect_b32 s17, s8, s6
  00bc: s_add_i32 s6, s7, 1
  00c0: s_cmp_le_u32 s16, s17
  00c4: s_cselect_b32 s6, s6, s7
  00c8: v_mov_b32_e32 v2, s6
  00cc: v_cmp_ge_f32_e64 s[6:7], s92, s52
  00d4: buffer_load_format_x v2, v2, s[12:15], 0 idxen
  00dc: s_load_dwordx4 s[48:51], s[4:5], 0x2c0
  00e4: v_nop
  00e8: s_load_dwordx8 s[8:15], s[4:5], 0xac0
  00f0: s_waitcnt lgkmcnt(0)
  00f4: image_load v52, v3, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  00fc: v_nop
  0100: s_sub_i32 s9, s17, s16
  0104: v_rcp_f32_e32 v3, s92
  0108: v_mul_legacy_f32_e32 v3, s52, v3
  010c: v_ceil_f32_e32 v54, v3
  0110: s_waitcnt vmcnt(1)
  0114: v_readfirstlane_b32 s8, v2
  0118: v_cndmask_b32_e64 v2, 0, 1, s[6:7]
  0120: s_and_b32 s6, s8, 0xffff
  0128: s_lshr_b32 s7, s8, 16
  012c: s_cmp_le_u32 s16, s17
  0130: s_cselect_b32 s76, s9, s17
  0134: s_load_dwordx8 s[16:23], s[72:73], 0x80
  013c: v_lshrrev_b32_e64 v2, v2, s76
  0144: s_buffer_load_dwordx8 s[40:47], s[56:59], 8
  014c: s_load_dwordx8 s[8:15], s[72:73], 0xc0
  0154: s_load_dwordx8 s[24:31], s[72:73], 0x1a0
  015c: s_load_dwordx8 s[32:39], s[72:73], 0x180
  0164: s_buffer_load_dwordx4 s[60:63], s[0:3], 0x220
  016c: s_buffer_load_dwordx4 s[64:67], s[56:59], 40
  0174: v_lshlrev_b32_e32 v2, 3, v2
  0178: s_waitcnt lgkmcnt(0)
  017c: s_buffer_load_dword s67, s[0:3], 0x90
  0184: s_add_i32 s75, s75, -1
  0188: s_and_b32 s0, s76, s75
  018c: v_add_nc_u32_e32 v2, s7, v2
  0190: s_lshl_b32 s0, s0, 3
  0194: s_mov_b32 s75, 0x19660d
  019c: s_add_i32 s0, s0, s6
  01a0: v_cmp_eq_f32_e64 s[6:7], s52, s92
  01a8: v_add_nc_u32_e32 v11, v2, v1
  01ac: v_add_nc_u32_e32 v10, s0, v0
  01b0: v_add_f32_e64 v53, s41, 1.0
  01b8: v_lshlrev_b32_e32 v1, 1, v11
  01bc: v_lshlrev_b32_e32 v0, 1, v10
L_01c0:
  01c0: s_lshl_b32 s2, s74, 1
  01c4: s_getpc_b64 s[0:1]
  01c8: s_add_u32 s0, s0, 0x13000
  01d0: s_addc_u32 s1, s1, 0
  01d4: s_ashr_i32 s3, s2, 31
  01d8: s_buffer_load_dwordx8 s[40:47], s[56:59], 8
  01e0: s_lshl_b64 s[2:3], s[2:3], 2
  01e4: s_add_u32 s0, s2, s0
  01e8: s_addc_u32 s1, s3, s1
  01ec: s_load_dwordx2 s[0:1], s[0:1], null
  01f4: s_waitcnt lgkmcnt(0)
  01f8: v_add_nc_u32_e32 v60, s0, v0
  01fc: v_add_nc_u32_e32 v61, s1, v1
  0200: v_cvt_f32_u32_e32 v65, v60
  0204: image_load v[57:59], [v60,v61], s[32:39] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0210: image_load v62, [v60,v61], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  021c: v_and_b32_e32 v64, -2, v61
  0220: v_cvt_f32_u32_e32 v63, v61
  0224: v_add_f32_e32 v65, 0.5, v65
  0228: v_and_b32_e32 v66, -2, v60
  022c: v_mul_lo_u32 v67, v64, s75
  0234: v_add_f32_e32 v63, 0.5, v63
  0238: v_fma_f32 v65, v56, v65, -1.0
  0240: v_fma_f32 v63, -v55, v63, 1.0
  0248: v_add_nc_u32_e32 v67, 0x3c6ef35f, v67                ; 0x3c6ef35f=0.01458439f
  0250: v_fma_f32 v68, s46, v63, s47
  0258: v_fma_f32 v69, s43, v63, s44
  0260: v_fma_f32 v63, s65, v63, s66
  0268: v_add_nc_u32_e32 v70, v67, v66
  026c: v_fmac_f32_e32 v68, s45, v65
  0270: v_fmac_f32_e32 v69, s42, v65
  0274: v_fmac_f32_e32 v63, s64, v65
  0278: v_mul_lo_u32 v65, v70, s75
  0280: v_mul_legacy_f32_e32 v70, v68, v68
  0284: v_fmac_f32_e32 v70, v69, v69
  0288: v_add_nc_u32_e32 v65, 0x3c6ef35f, v65                ; 0x3c6ef35f=0.01458439f
  0290: v_fmac_f32_e32 v70, v63, v63
  0294: v_mul_lo_u32 v71, v65, s75
  029c: v_lshrrev_b32_e32 v72, 16, v65
  02a0: v_rsq_f32_e32 v70, v70
  02a4: v_add_nc_u32_e32 v67, v71, v67
  02a8: v_xor_b32_sdwa v67, v67, v67 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  02b0: v_mul_legacy_f32_e64 v71, v69, -v70
  02b8: v_mul_legacy_f32_e64 v73, v68, -v70
  02c0: v_mul_legacy_f32_e64 v70, v63, -v70
  02c8: v_mul_lo_u32 v74, v67, s75
  02d0: v_xad_u32 v65, v72, v65, v74
  02d8: v_mul_lo_u32 v72, v65, s75
  02e0: v_lshrrev_b32_e32 v74, 16, v65
  02e4: v_xad_u32 v65, v74, v65, s60
  02ec: v_add_nc_u32_e32 v67, v72, v67
  02f0: v_and_or_b32 v65, v65, 1, v66
  02f8: v_lshrrev_b32_e32 v66, 16, v67
  02fc: v_cmp_eq_u32_e32 vcc, v60, v65
  0300: v_xad_u32 v60, v66, v67, s61
  0308: v_and_or_b32 v60, v60, 1, v64
  0310: s_mov_b32 null, 0
  0314: v_cmp_eq_u32_e64 s[0:1], v61, v60
  031c: s_and_b64 s[0:1], vcc, s[0:1]
  0320: s_or_b64 s[0:1], s[0:1], s[6:7]
  0324: s_cmp_eq_u32 s74, 0
  0328: v_cndmask_b32_e64 v60, 0, 1, s[0:1]
  0330: s_cselect_b64 s[2:3], exec, 0
  0334: s_cmp_eq_u32 s74, 1
  0338: v_cndmask_b32_e64 v38, v38, v69, s[2:3]
  0340: s_cselect_b64 s[42:43], exec, 0
  0344: s_cmp_eq_u32 s74, 2
  0348: v_cndmask_b32_e64 v6, v6, v60, s[2:3]
  0350: s_cselect_b64 s[44:45], exec, 0
  0354: s_cmp_eq_u32 s74, 3
  0358: v_cndmask_b32_e64 v7, v7, v60, s[42:43]
  0360: s_cselect_b64 s[46:47], exec, 0
  0364: v_cndmask_b32_e64 v8, v8, v60, s[44:45]
  036c: v_cndmask_b32_e64 v9, v9, v60, s[46:47]
  0374: v_cndmask_b32_e64 v42, v42, v68, s[2:3]
  037c: v_cndmask_b32_e64 v36, v36, v63, s[2:3]
  0384: v_cndmask_b32_e64 v12, v12, v71, s[2:3]
  038c: v_cndmask_b32_e64 v16, v16, v73, s[2:3]
  0394: v_cndmask_b32_e64 v20, v20, v70, s[2:3]
  039c: v_cndmask_b32_e64 v40, v40, v69, s[42:43]
  03a4: v_cndmask_b32_e64 v43, v43, v68, s[42:43]
  03ac: v_cndmask_b32_e64 v37, v37, v63, s[42:43]
  03b4: v_cndmask_b32_e64 v13, v13, v71, s[42:43]
  03bc: v_cndmask_b32_e64 v17, v17, v73, s[42:43]
  03c4: v_cndmask_b32_e64 v21, v21, v70, s[42:43]
  03cc: v_cndmask_b32_e64 v46, v46, v69, s[44:45]
  03d4: v_cndmask_b32_e64 v44, v44, v68, s[44:45]
  03dc: v_cndmask_b32_e64 v39, v39, v63, s[44:45]
  03e4: v_cndmask_b32_e64 v14, v14, v71, s[44:45]
  03ec: v_cndmask_b32_e64 v18, v18, v73, s[44:45]
  03f4: v_cndmask_b32_e64 v22, v22, v70, s[44:45]
  03fc: v_cndmask_b32_e64 v47, v47, v69, s[46:47]
  0404: v_cndmask_b32_e64 v45, v45, v68, s[46:47]
  040c: v_cndmask_b32_e64 v41, v41, v63, s[46:47]
  0414: v_cndmask_b32_e64 v15, v15, v71, s[46:47]
  041c: v_cndmask_b32_e64 v19, v19, v73, s[46:47]
  0424: v_cndmask_b32_e64 v23, v23, v70, s[46:47]
  042c: s_add_i32 s74, s74, 1
  0430: s_cmp_eq_u32 s74, 4
  0434: s_waitcnt vmcnt(1)
  0438: v_mul_legacy_f32_e32 v57, 0x437f0000, v57            ; 0x437f0000=255f
  0440: v_mul_legacy_f32_e32 v58, 0x437f0000, v58            ; 0x437f0000=255f
  0448: v_mul_legacy_f32_e32 v59, 0x437f0000, v59            ; 0x437f0000=255f
  0450: s_waitcnt vmcnt(0)
  0454: v_sub_f32_e32 v60, v53, v62
  0458: v_cmp_lg_f32_e32 vcc, 0, v62
  045c: v_cvt_u32_f32_e32 v57, v57
  0460: v_cvt_u32_f32_e32 v58, v58
  0464: v_cvt_u32_f32_e32 v59, v59
  0468: v_rcp_f32_e32 v60, v60
  046c: v_cndmask_b32_e64 v61, 0, 1, vcc
  0474: v_lshl_or_b32 v57, v58, 8, v57
  047c: v_cndmask_b32_e64 v5, v5, v61, s[2:3]
  0484: v_cndmask_b32_e64 v4, v4, v61, s[42:43]
  048c: v_lshl_or_b32 v58, v59, 16, v57
  0494: v_and_b32_e32 v57, 0xfff, v57
  049c: v_mul_legacy_f32_e32 v59, s40, v60
  04a0: v_cndmask_b32_e64 v3, v3, v61, s[44:45]
  04a8: v_cndmask_b32_e64 v2, v2, v61, s[46:47]
  04b0: v_bfe_u32 v58, v58, 12, 12
  04b8: v_cvt_f32_u32_e32 v57, v57
  04bc: v_cndmask_b32_e64 v48, v48, v59, s[2:3]
  04c4: v_cndmask_b32_e64 v49, v49, v59, s[42:43]
  04cc: v_cndmask_b32_e64 v50, v50, v59, s[44:45]
  04d4: v_cvt_f32_u32_e32 v58, v58
  04d8: v_fma_f32 v57, 0x3a000801, v57, -1.0                 ; 0x3a000801=0.0004884005f
  04e4: v_cndmask_b32_e64 v51, v51, v59, s[46:47]
  04ec: v_fma_f32 v58, 0x3a000801, v58, -1.0                 ; 0x3a000801=0.0004884005f
  04f8: v_sub_f32_e64 v59, 1.0, |v57|
  0500: v_cmp_le_f32_e32 vcc, 0, v57
  0504: v_cmp_le_f32_e64 s[0:1], 0, v58
  050c: v_sub_f32_e64 v59, v59, |v58|
  0514: v_max_f32_e64 v60, -v59, -v59 clamp
  051c: v_cndmask_b32_e64 v61, v60, -v60, s[0:1]
  0524: v_cndmask_b32_e64 v60, v60, -v60, vcc
  052c: v_add_f32_e32 v58, v61, v58
  0530: v_add_f32_e32 v57, v60, v57
  0534: v_mul_legacy_f32_e32 v60, v58, v58
  0538: v_fmac_f32_e32 v60, v57, v57
  053c: v_fmac_f32_e32 v60, v59, v59
  0540: v_rsq_f32_e32 v60, v60
  0544: v_mul_legacy_f32_e32 v57, v57, v60
  0548: v_mul_legacy_f32_e32 v58, v58, v60
  054c: v_mul_legacy_f32_e32 v59, v60, v59
  0550: v_cndmask_b32_e64 v24, v24, v57, s[2:3]
  0558: v_cndmask_b32_e64 v25, v25, v57, s[42:43]
  0560: v_cndmask_b32_e64 v26, v26, v57, s[44:45]
  0568: v_cndmask_b32_e64 v27, v27, v57, s[46:47]
  0570: v_cndmask_b32_e64 v28, v28, v58, s[2:3]
  0578: v_cndmask_b32_e64 v29, v29, v58, s[42:43]
  0580: v_cndmask_b32_e64 v30, v30, v58, s[44:45]
  0588: v_cndmask_b32_e64 v31, v31, v58, s[46:47]
  0590: v_cndmask_b32_e64 v32, v32, v59, s[2:3]
  0598: v_cndmask_b32_e64 v33, v33, v59, s[42:43]
  05a0: v_cndmask_b32_e64 v34, v34, v59, s[44:45]
  05a8: v_cndmask_b32_e64 v35, v35, v59, s[46:47]
  05b0: s_cbranch_scc0 -253                                  ; -> L_01c0
  05b4: image_load v55, v[10:11], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  05bc: v_cvt_u32_f32_e32 v54, v54
  05c0: v_mov_b32_e32 v53, 0
  05c4: v_mul_legacy_f32_e32 v96, s67, v52
  05c8: v_mov_b32_e32 v56, 0
  05cc: s_mov_b64 s[2:3], exec
  05d0: v_readfirstlane_b32 s67, v54
  05d4: v_mov_b32_e32 v54, v53
  05d8: v_mov_b32_e32 v52, v53
  05dc: s_waitcnt vmcnt(0)
  05e0: v_and_b32_e32 v57, 0x20000000, v55                   ; 0x20000000=f16(0,0.0078125)
  05e8: v_mov_b32_e32 v55, v53
  05ec: v_cmpx_eq_u32_e32 0, v57
  05f0: s_cbranch_execz 50                                   ; -> L_06bc
  05f4: s_nop 0
  05f8: s_nop 0
  05fc: s_nop 0
  0600: image_load v[57:59], v[10:11], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0608: v_mov_b32_e32 v53, 0
  060c: v_mov_b32_e32 v56, 0
  0610: v_mov_b32_e32 v54, v53
  0614: v_mov_b32_e32 v55, v53
  0618: v_mov_b32_e32 v52, v53
  061c: s_waitcnt vmcnt(0)
  0620: v_cmp_lg_f32_e32 vcc, 0, v57
  0624: v_cmp_lg_f32_e64 s[0:1], 0, v58
  062c: s_or_b64 s[0:1], vcc, s[0:1]
  0630: v_cmp_lg_f32_e32 vcc, 0, v59
  0634: s_or_b64 s[0:1], vcc, s[0:1]
  0638: s_and_saveexec_b64 s[0:1], s[0:1]
  063c: s_cbranch_execz 31                                   ; -> L_06bc
  0640: s_load_dwordx8 s[16:23], s[72:73], 64
  0648: s_waitcnt lgkmcnt(0)
  064c: image_load v52, v[10:11], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0654: v_nop
  0658: s_buffer_load_dword s16, s[48:51], null
  0660: s_waitcnt lgkmcnt(0)
  0664: v_mul_legacy_f32_e32 v53, s16, v58
  0668: v_mul_legacy_f32_e32 v54, s16, v57
  066c: v_mul_legacy_f32_e32 v56, s16, v59
  0670: v_mul_legacy_f32_e32 v55, 0x3f372474, v53            ; 0x3f372474=0.7154f
  0678: v_fmac_f32_e32 v55, 0x3e59999a, v54                  ; 0x3e59999a=0.2125f
  0680: v_fmac_f32_e32 v55, 0x3d93a92a, v56                  ; 0x3d93a92a=0.0721f
  0688: v_fma_f32 v55, v96, v55, 1.0
  0690: v_rcp_f32_e32 v57, v55
  0694: v_mul_legacy_f32_e32 v55, v54, v57
  0698: v_mul_legacy_f32_e32 v54, v53, v57
  069c: v_mul_legacy_f32_e32 v53, v56, v57
  06a0: v_mov_b32_e32 v56, -1
  06a4: s_waitcnt vmcnt(0)
  06a8: v_min_f32_e32 v58, 0x461c4000, v52                   ; 0x461c4000=10000f
  06b0: v_cmp_le_f32_e32 vcc, 0, v52
  06b4: v_cndmask_b32_e32 v52, 0x461c4000, v58, vcc          ; 0x461c4000=10000f
L_06bc:
  06bc: s_mov_b64 exec, s[2:3]
  06c0: v_add_nc_u32_e32 v57, -1, v10
  06c4: s_mov_b64 s[32:33], exec
  06c8: v_or_b32_e32 v58, v11, v57
  06cc: v_cmpx_gt_i32_e32 0, v58
  06d0: s_cbranch_execz 0x10c8                               ; -> L_49f4
  06d4: v_add_nc_u32_e32 v75, 1, v10
  06d8: v_add_nc_u32_e32 v74, 1, v11
  06dc: s_mov_b64 s[34:35], exec
  06e0: v_or_b32_e32 v58, v74, v75
  06e4: v_cmpx_gt_i32_e32 0, v58
  06e8: s_cbranch_execz 0x40b                                ; -> L_1718
  06ec: v_or_b32_e32 v58, v74, v57
  06f0: s_mov_b64 s[36:37], exec
  06f4: v_cmpx_gt_i32_e32 0, v58
  06f8: s_cbranch_execz 0xda                                 ; -> L_0a64
  06fc: v_add_nc_u32_e32 v75, -1, v11
  0700: v_mov_b32_e32 v73, v52
  0704: v_mov_b32_e32 v58, v55
  0708: v_mov_b32_e32 v59, v54
  070c: v_mov_b32_e32 v61, v53
  0710: v_or_b32_e32 v76, v75, v10
  0714: v_mov_b32_e32 v66, v53
  0718: v_mov_b32_e32 v63, v53
  071c: v_mov_b32_e32 v60, v53
  0720: v_mov_b32_e32 v68, v53
  0724: v_mov_b32_e32 v69, v54
  0728: v_mov_b32_e32 v65, v54
  072c: v_mov_b32_e32 v62, v54
  0730: v_mov_b32_e32 v70, v54
  0734: v_mov_b32_e32 v71, v55
  0738: v_mov_b32_e32 v67, v55
  073c: v_mov_b32_e32 v64, v55
  0740: v_mov_b32_e32 v72, v55
  0744: s_mov_b64 s[38:39], exec
  0748: v_cmpx_lt_i32_e32 -1, v76
  074c: s_cbranch_execz 0xc4                                 ; -> L_0a60
  0750: v_cvt_f32_i32_e32 v58, v10
  0754: v_cvt_f32_i32_e32 v59, v75
  0758: v_mov_b32_e32 v73, v52
  075c: v_mov_b32_e32 v61, v53
  0760: v_mov_b32_e32 v66, v53
  0764: v_cmp_gt_f32_e32 vcc, s92, v58
  0768: v_cmp_gt_f32_e64 s[0:1], s93, v59
  0770: v_mov_b32_e32 v58, v55
  0774: v_mov_b32_e32 v59, v54
  0778: v_mov_b32_e32 v63, v53
  077c: v_mov_b32_e32 v60, v53
  0780: v_mov_b32_e32 v68, v53
  0784: v_mov_b32_e32 v69, v54
  0788: v_mov_b32_e32 v65, v54
  078c: v_mov_b32_e32 v62, v54
  0790: v_mov_b32_e32 v70, v54
  0794: v_mov_b32_e32 v71, v55
  0798: v_mov_b32_e32 v67, v55
  079c: v_mov_b32_e32 v64, v55
  07a0: v_mov_b32_e32 v72, v55
  07a4: s_and_b64 s[0:1], vcc, s[0:1]
  07a8: s_and_saveexec_b64 s[40:41], s[0:1]
  07ac: s_cbranch_execz 0xac                                 ; -> L_0a60
  07b0: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  07bc: v_mov_b32_e32 v73, v52
  07c0: v_mov_b32_e32 v58, v55
  07c4: v_mov_b32_e32 v59, v54
  07c8: v_mov_b32_e32 v61, v53
  07cc: v_mov_b32_e32 v66, v53
  07d0: v_mov_b32_e32 v63, v53
  07d4: v_mov_b32_e32 v60, v53
  07d8: v_mov_b32_e32 v68, v53
  07dc: v_mov_b32_e32 v69, v54
  07e0: v_mov_b32_e32 v65, v54
  07e4: v_mov_b32_e32 v62, v54
  07e8: v_mov_b32_e32 v70, v54
  07ec: v_mov_b32_e32 v71, v55
  07f0: v_mov_b32_e32 v67, v55
  07f4: v_mov_b32_e32 v72, v55
  07f8: s_mov_b64 s[42:43], exec
  07fc: s_waitcnt vmcnt(0)
  0800: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  0808: v_mov_b32_e32 v64, v55
  080c: v_cmpx_eq_u32_e32 0, v76
  0810: s_cbranch_execz 0x93                                 ; -> L_0a60
  0814: s_nop 0
  0818: s_nop 0
  081c: s_nop 0
  0820: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  082c: v_mov_b32_e32 v73, v52
  0830: v_mov_b32_e32 v58, v55
  0834: v_mov_b32_e32 v59, v54
  0838: v_mov_b32_e32 v61, v53
  083c: v_mov_b32_e32 v66, v53
  0840: v_mov_b32_e32 v63, v53
  0844: v_mov_b32_e32 v60, v53
  0848: v_mov_b32_e32 v69, v54
  084c: v_mov_b32_e32 v65, v54
  0850: v_mov_b32_e32 v62, v54
  0854: v_mov_b32_e32 v71, v55
  0858: v_mov_b32_e32 v67, v55
  085c: v_mov_b32_e32 v64, v55
  0860: s_waitcnt vmcnt(0)
  0864: v_cmp_lg_f32_e32 vcc, 0, v76
  0868: v_cmp_lg_f32_e64 s[0:1], 0, v77
  0870: v_cmp_lg_f32_e64 s[2:3], 0, v78
  0878: s_or_b64 s[0:1], vcc, s[0:1]
  087c: s_or_b64 s[0:1], s[2:3], s[0:1]
  0880: s_and_saveexec_b64 s[2:3], s[0:1]
  0884: s_cbranch_execz 0x72                                 ; -> L_0a50
  0888: s_buffer_load_dword s16, s[48:51], null
  0890: v_cmp_eq_u32_e32 vcc, -1, v56
  0894: s_xor_b64 s[0:1], vcc, -1
  0898: v_cmp_eq_u32_e32 vcc, 0, v6
  089c: s_or_b64 s[0:1], s[0:1], vcc
  08a0: s_waitcnt lgkmcnt(0)
  08a4: v_mul_legacy_f32_e32 v58, s16, v77
  08a8: v_mul_legacy_f32_e32 v60, s16, v76
  08ac: v_mul_legacy_f32_e32 v61, s16, v78
  08b0: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  08b8: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  08c0: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  08c8: v_fma_f32 v59, v59, v96, 1.0
  08d0: v_rcp_f32_e32 v59, v59
  08d4: v_mul_legacy_f32_e32 v70, v58, v59
  08d8: v_mul_legacy_f32_e32 v72, v61, v59
  08dc: v_mul_legacy_f32_e32 v68, v60, v59
  08e0: v_mov_b32_e32 v58, v55
  08e4: v_mov_b32_e32 v59, v54
  08e8: v_mov_b32_e32 v61, v53
  08ec: s_and_saveexec_b64 s[0:1], s[0:1]
  08f0: v_cmp_eq_u32_e32 vcc, -1, v56
  08f4: v_add_f32_e32 v59, v70, v54
  08f8: v_add_f32_e32 v61, v72, v53
  08fc: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  0904: v_rcp_f32_e32 v60, v58
  0908: v_add_f32_e32 v58, v68, v55
  090c: v_mul_legacy_f32_e32 v58, v58, v60
  0910: v_mul_legacy_f32_e32 v59, v59, v60
  0914: v_mul_legacy_f32_e32 v61, v61, v60
  0918: s_mov_b64 exec, s[0:1]
  091c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  0924: v_cmp_eq_u32_e32 vcc, 0, v7
  0928: v_mov_b32_e32 v64, v55
  092c: v_mov_b32_e32 v62, v54
  0930: v_mov_b32_e32 v60, v53
  0934: s_xor_b64 s[0:1], s[0:1], -1
  0938: s_or_b64 s[0:1], s[0:1], vcc
  093c: s_and_saveexec_b64 s[0:1], s[0:1]
  0940: v_cmp_eq_u32_e32 vcc, -1, v56
  0944: v_add_f32_e32 v62, v68, v55
  0948: v_add_f32_e32 v63, v70, v54
  094c: v_add_f32_e32 v65, v72, v53
  0950: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  0958: v_rcp_f32_e32 v60, v60
  095c: v_mul_legacy_f32_e32 v64, v62, v60
  0960: v_mul_legacy_f32_e32 v62, v63, v60
  0964: v_mul_legacy_f32_e32 v60, v65, v60
  0968: s_mov_b64 exec, s[0:1]
  096c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  0974: v_cmp_eq_u32_e32 vcc, 0, v8
  0978: v_mov_b32_e32 v67, v55
  097c: v_mov_b32_e32 v65, v54
  0980: v_mov_b32_e32 v63, v53
  0984: s_xor_b64 s[0:1], s[0:1], -1
  0988: s_or_b64 s[0:1], s[0:1], vcc
  098c: s_and_saveexec_b64 s[0:1], s[0:1]
  0990: v_cmp_eq_u32_e32 vcc, -1, v56
  0994: v_add_f32_e32 v65, v68, v55
  0998: v_add_f32_e32 v66, v70, v54
  099c: v_add_f32_e32 v69, v72, v53
  09a0: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  09a8: v_rcp_f32_e32 v63, v63
  09ac: v_mul_legacy_f32_e32 v67, v65, v63
  09b0: v_mul_legacy_f32_e32 v65, v66, v63
  09b4: v_mul_legacy_f32_e32 v63, v69, v63
  09b8: s_mov_b64 exec, s[0:1]
  09bc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  09c4: v_cmp_eq_u32_e32 vcc, 0, v9
  09c8: v_mov_b32_e32 v71, v55
  09cc: v_mov_b32_e32 v69, v54
  09d0: v_mov_b32_e32 v66, v53
  09d4: s_xor_b64 s[0:1], s[0:1], -1
  09d8: s_or_b64 s[0:1], s[0:1], vcc
  09dc: s_and_saveexec_b64 s[0:1], s[0:1]
  09e0: v_cmp_eq_u32_e32 vcc, -1, v56
  09e4: v_add_f32_e32 v69, v70, v54
  09e8: v_add_f32_e32 v68, v68, v55
  09ec: v_add_f32_e32 v70, v72, v53
  09f0: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  09f8: v_rcp_f32_e32 v66, v66
  09fc: v_mul_legacy_f32_e32 v71, v68, v66
  0a00: v_mul_legacy_f32_e32 v69, v69, v66
  0a04: v_mul_legacy_f32_e32 v66, v70, v66
  0a08: s_mov_b64 exec, s[0:1]
  0a0c: v_cmp_eq_u32_e32 vcc, -1, v56
  0a10: v_mov_b32_e32 v73, v52
  0a14: s_xor_b64 s[0:1], vcc, -1
  0a18: s_and_saveexec_b64 s[0:1], s[0:1]
  0a1c: s_cbranch_execz 12                                   ; -> L_0a50
  0a20: s_load_dwordx8 s[16:23], s[72:73], 64
  0a28: s_waitcnt lgkmcnt(0)
  0a2c: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0a38: s_waitcnt vmcnt(0)
  0a3c: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  0a44: v_cmp_le_f32_e32 vcc, 0, v68
  0a48: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_0a50:
  0a50: s_mov_b64 exec, s[2:3]
  0a54: v_mov_b32_e32 v68, v61
  0a58: v_mov_b32_e32 v70, v59
  0a5c: v_mov_b32_e32 v72, v58
L_0a60:
  0a60: s_mov_b64 exec, s[38:39]
L_0a64:
  0a64: s_andn2_b64 exec, s[36:37], exec
  0a68: s_cbranch_execz 0x32a                                ; -> L_1714
  0a6c: v_cvt_f32_i32_e32 v58, v57
  0a70: v_cvt_f32_i32_e32 v59, v74
  0a74: v_cmp_le_f32_e32 vcc, s92, v58
  0a78: v_cmp_le_f32_e64 s[0:1], s93, v59
  0a80: s_or_b64 s[0:1], vcc, s[0:1]
  0a84: s_and_saveexec_b64 s[38:39], s[0:1]
  0a88: s_cbranch_execz 0xda                                 ; -> L_0df4
  0a8c: v_add_nc_u32_e32 v75, -1, v11
  0a90: v_mov_b32_e32 v73, v52
  0a94: v_mov_b32_e32 v58, v55
  0a98: v_mov_b32_e32 v59, v54
  0a9c: v_mov_b32_e32 v61, v53
  0aa0: v_or_b32_e32 v76, v75, v10
  0aa4: v_mov_b32_e32 v66, v53
  0aa8: v_mov_b32_e32 v63, v53
  0aac: v_mov_b32_e32 v60, v53
  0ab0: v_mov_b32_e32 v68, v53
  0ab4: v_mov_b32_e32 v69, v54
  0ab8: v_mov_b32_e32 v65, v54
  0abc: v_mov_b32_e32 v62, v54
  0ac0: v_mov_b32_e32 v70, v54
  0ac4: v_mov_b32_e32 v71, v55
  0ac8: v_mov_b32_e32 v67, v55
  0acc: v_mov_b32_e32 v64, v55
  0ad0: v_mov_b32_e32 v72, v55
  0ad4: s_mov_b64 s[40:41], exec
  0ad8: v_cmpx_lt_i32_e32 -1, v76
  0adc: s_cbranch_execz 0xc4                                 ; -> L_0df0
  0ae0: v_cvt_f32_i32_e32 v58, v10
  0ae4: v_cvt_f32_i32_e32 v59, v75
  0ae8: v_mov_b32_e32 v73, v52
  0aec: v_mov_b32_e32 v61, v53
  0af0: v_mov_b32_e32 v66, v53
  0af4: v_cmp_gt_f32_e32 vcc, s92, v58
  0af8: v_cmp_gt_f32_e64 s[0:1], s93, v59
  0b00: v_mov_b32_e32 v58, v55
  0b04: v_mov_b32_e32 v59, v54
  0b08: v_mov_b32_e32 v63, v53
  0b0c: v_mov_b32_e32 v60, v53
  0b10: v_mov_b32_e32 v68, v53
  0b14: v_mov_b32_e32 v69, v54
  0b18: v_mov_b32_e32 v65, v54
  0b1c: v_mov_b32_e32 v62, v54
  0b20: v_mov_b32_e32 v70, v54
  0b24: v_mov_b32_e32 v71, v55
  0b28: v_mov_b32_e32 v67, v55
  0b2c: v_mov_b32_e32 v64, v55
  0b30: v_mov_b32_e32 v72, v55
  0b34: s_and_b64 s[0:1], vcc, s[0:1]
  0b38: s_and_saveexec_b64 s[42:43], s[0:1]
  0b3c: s_cbranch_execz 0xac                                 ; -> L_0df0
  0b40: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0b4c: v_mov_b32_e32 v73, v52
  0b50: v_mov_b32_e32 v58, v55
  0b54: v_mov_b32_e32 v59, v54
  0b58: v_mov_b32_e32 v61, v53
  0b5c: v_mov_b32_e32 v66, v53
  0b60: v_mov_b32_e32 v63, v53
  0b64: v_mov_b32_e32 v60, v53
  0b68: v_mov_b32_e32 v68, v53
  0b6c: v_mov_b32_e32 v69, v54
  0b70: v_mov_b32_e32 v65, v54
  0b74: v_mov_b32_e32 v62, v54
  0b78: v_mov_b32_e32 v70, v54
  0b7c: v_mov_b32_e32 v71, v55
  0b80: v_mov_b32_e32 v67, v55
  0b84: v_mov_b32_e32 v72, v55
  0b88: s_mov_b64 s[44:45], exec
  0b8c: s_waitcnt vmcnt(0)
  0b90: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  0b98: v_mov_b32_e32 v64, v55
  0b9c: v_cmpx_eq_u32_e32 0, v76
  0ba0: s_cbranch_execz 0x93                                 ; -> L_0df0
  0ba4: s_nop 0
  0ba8: s_nop 0
  0bac: s_nop 0
  0bb0: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0bbc: v_mov_b32_e32 v73, v52
  0bc0: v_mov_b32_e32 v58, v55
  0bc4: v_mov_b32_e32 v59, v54
  0bc8: v_mov_b32_e32 v61, v53
  0bcc: v_mov_b32_e32 v66, v53
  0bd0: v_mov_b32_e32 v63, v53
  0bd4: v_mov_b32_e32 v60, v53
  0bd8: v_mov_b32_e32 v69, v54
  0bdc: v_mov_b32_e32 v65, v54
  0be0: v_mov_b32_e32 v62, v54
  0be4: v_mov_b32_e32 v71, v55
  0be8: v_mov_b32_e32 v67, v55
  0bec: v_mov_b32_e32 v64, v55
  0bf0: s_waitcnt vmcnt(0)
  0bf4: v_cmp_lg_f32_e32 vcc, 0, v76
  0bf8: v_cmp_lg_f32_e64 s[0:1], 0, v77
  0c00: v_cmp_lg_f32_e64 s[2:3], 0, v78
  0c08: s_or_b64 s[0:1], vcc, s[0:1]
  0c0c: s_or_b64 s[0:1], s[2:3], s[0:1]
  0c10: s_and_saveexec_b64 s[2:3], s[0:1]
  0c14: s_cbranch_execz 0x72                                 ; -> L_0de0
  0c18: s_buffer_load_dword s16, s[48:51], null
  0c20: v_cmp_eq_u32_e32 vcc, -1, v56
  0c24: s_xor_b64 s[0:1], vcc, -1
  0c28: v_cmp_eq_u32_e32 vcc, 0, v6
  0c2c: s_or_b64 s[0:1], s[0:1], vcc
  0c30: s_waitcnt lgkmcnt(0)
  0c34: v_mul_legacy_f32_e32 v58, s16, v77
  0c38: v_mul_legacy_f32_e32 v60, s16, v76
  0c3c: v_mul_legacy_f32_e32 v61, s16, v78
  0c40: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  0c48: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  0c50: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  0c58: v_fma_f32 v59, v59, v96, 1.0
  0c60: v_rcp_f32_e32 v59, v59
  0c64: v_mul_legacy_f32_e32 v70, v58, v59
  0c68: v_mul_legacy_f32_e32 v72, v61, v59
  0c6c: v_mul_legacy_f32_e32 v68, v60, v59
  0c70: v_mov_b32_e32 v58, v55
  0c74: v_mov_b32_e32 v59, v54
  0c78: v_mov_b32_e32 v61, v53
  0c7c: s_and_saveexec_b64 s[0:1], s[0:1]
  0c80: v_cmp_eq_u32_e32 vcc, -1, v56
  0c84: v_add_f32_e32 v59, v70, v54
  0c88: v_add_f32_e32 v61, v72, v53
  0c8c: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  0c94: v_rcp_f32_e32 v60, v58
  0c98: v_add_f32_e32 v58, v68, v55
  0c9c: v_mul_legacy_f32_e32 v58, v58, v60
  0ca0: v_mul_legacy_f32_e32 v59, v59, v60
  0ca4: v_mul_legacy_f32_e32 v61, v61, v60
  0ca8: s_mov_b64 exec, s[0:1]
  0cac: v_cmp_eq_u32_e64 s[0:1], -1, v56
  0cb4: v_cmp_eq_u32_e32 vcc, 0, v7
  0cb8: v_mov_b32_e32 v64, v55
  0cbc: v_mov_b32_e32 v62, v54
  0cc0: v_mov_b32_e32 v60, v53
  0cc4: s_xor_b64 s[0:1], s[0:1], -1
  0cc8: s_or_b64 s[0:1], s[0:1], vcc
  0ccc: s_and_saveexec_b64 s[0:1], s[0:1]
  0cd0: v_cmp_eq_u32_e32 vcc, -1, v56
  0cd4: v_add_f32_e32 v62, v68, v55
  0cd8: v_add_f32_e32 v63, v70, v54
  0cdc: v_add_f32_e32 v65, v72, v53
  0ce0: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  0ce8: v_rcp_f32_e32 v60, v60
  0cec: v_mul_legacy_f32_e32 v64, v62, v60
  0cf0: v_mul_legacy_f32_e32 v62, v63, v60
  0cf4: v_mul_legacy_f32_e32 v60, v65, v60
  0cf8: s_mov_b64 exec, s[0:1]
  0cfc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  0d04: v_cmp_eq_u32_e32 vcc, 0, v8
  0d08: v_mov_b32_e32 v67, v55
  0d0c: v_mov_b32_e32 v65, v54
  0d10: v_mov_b32_e32 v63, v53
  0d14: s_xor_b64 s[0:1], s[0:1], -1
  0d18: s_or_b64 s[0:1], s[0:1], vcc
  0d1c: s_and_saveexec_b64 s[0:1], s[0:1]
  0d20: v_cmp_eq_u32_e32 vcc, -1, v56
  0d24: v_add_f32_e32 v65, v68, v55
  0d28: v_add_f32_e32 v66, v70, v54
  0d2c: v_add_f32_e32 v69, v72, v53
  0d30: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  0d38: v_rcp_f32_e32 v63, v63
  0d3c: v_mul_legacy_f32_e32 v67, v65, v63
  0d40: v_mul_legacy_f32_e32 v65, v66, v63
  0d44: v_mul_legacy_f32_e32 v63, v69, v63
  0d48: s_mov_b64 exec, s[0:1]
  0d4c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  0d54: v_cmp_eq_u32_e32 vcc, 0, v9
  0d58: v_mov_b32_e32 v71, v55
  0d5c: v_mov_b32_e32 v69, v54
  0d60: v_mov_b32_e32 v66, v53
  0d64: s_xor_b64 s[0:1], s[0:1], -1
  0d68: s_or_b64 s[0:1], s[0:1], vcc
  0d6c: s_and_saveexec_b64 s[0:1], s[0:1]
  0d70: v_cmp_eq_u32_e32 vcc, -1, v56
  0d74: v_add_f32_e32 v69, v70, v54
  0d78: v_add_f32_e32 v68, v68, v55
  0d7c: v_add_f32_e32 v70, v72, v53
  0d80: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  0d88: v_rcp_f32_e32 v66, v66
  0d8c: v_mul_legacy_f32_e32 v71, v68, v66
  0d90: v_mul_legacy_f32_e32 v69, v69, v66
  0d94: v_mul_legacy_f32_e32 v66, v70, v66
  0d98: s_mov_b64 exec, s[0:1]
  0d9c: v_cmp_eq_u32_e32 vcc, -1, v56
  0da0: v_mov_b32_e32 v73, v52
  0da4: s_xor_b64 s[0:1], vcc, -1
  0da8: s_and_saveexec_b64 s[0:1], s[0:1]
  0dac: s_cbranch_execz 12                                   ; -> L_0de0
  0db0: s_load_dwordx8 s[16:23], s[72:73], 64
  0db8: s_waitcnt lgkmcnt(0)
  0dbc: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0dc8: s_waitcnt vmcnt(0)
  0dcc: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  0dd4: v_cmp_le_f32_e32 vcc, 0, v68
  0dd8: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_0de0:
  0de0: s_mov_b64 exec, s[2:3]
  0de4: v_mov_b32_e32 v68, v61
  0de8: v_mov_b32_e32 v70, v59
  0dec: v_mov_b32_e32 v72, v58
L_0df0:
  0df0: s_mov_b64 exec, s[40:41]
L_0df4:
  0df4: s_andn2_b64 exec, s[38:39], exec
  0df8: s_cbranch_execz 0x246                                ; -> L_1714
  0dfc: image_load v58, [v57,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0e08: s_mov_b64 s[40:41], exec
  0e0c: s_waitcnt vmcnt(0)
  0e10: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  0e18: v_cmpx_eq_u32_e32 0, v58
  0e1c: s_cbranch_execz 0x162                                ; -> L_13a8
  0e20: s_nop 0
  0e24: s_nop 0
  0e28: s_nop 0
  0e2c: image_load v[58:60], [v57,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0e38: s_waitcnt vmcnt(0)
  0e3c: v_cmp_lg_f32_e32 vcc, 0, v58
  0e40: v_cmp_lg_f32_e64 s[0:1], 0, v59
  0e48: v_cmp_lg_f32_e64 s[2:3], 0, v60
  0e50: s_or_b64 s[0:1], vcc, s[0:1]
  0e54: s_or_b64 s[0:1], s[2:3], s[0:1]
  0e58: s_and_saveexec_b64 s[42:43], s[0:1]
  0e5c: s_cbranch_execz 0x76                                 ; -> L_1038
  0e60: s_buffer_load_dword s2, s[48:51], null
  0e68: v_cmp_eq_u32_e32 vcc, -1, v56
  0e6c: v_mov_b32_e32 v72, v55
  0e70: v_mov_b32_e32 v70, v54
  0e74: v_mov_b32_e32 v68, v53
  0e78: s_xor_b64 s[0:1], vcc, -1
  0e7c: v_cmp_eq_u32_e32 vcc, 0, v6
  0e80: s_or_b64 s[0:1], s[0:1], vcc
  0e84: s_waitcnt lgkmcnt(0)
  0e88: v_mul_legacy_f32_e32 v59, s2, v59
  0e8c: v_mul_legacy_f32_e32 v58, s2, v58
  0e90: v_mul_legacy_f32_e32 v60, s2, v60
  0e94: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  0e9c: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  0ea4: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  0eac: v_fma_f32 v61, v61, v96, 1.0
  0eb4: v_rcp_f32_e32 v61, v61
  0eb8: v_mul_legacy_f32_e32 v73, v58, v61
  0ebc: v_mul_legacy_f32_e32 v75, v59, v61
  0ec0: v_mul_legacy_f32_e32 v76, v60, v61
  0ec4: s_and_saveexec_b64 s[0:1], s[0:1]
  0ec8: v_cmp_eq_u32_e32 vcc, -1, v56
  0ecc: v_add_f32_e32 v59, v73, v55
  0ed0: v_add_f32_e32 v60, v75, v54
  0ed4: v_add_f32_e32 v61, v76, v53
  0ed8: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  0ee0: v_rcp_f32_e32 v58, v58
  0ee4: v_mul_legacy_f32_e32 v72, v59, v58
  0ee8: v_mul_legacy_f32_e32 v70, v60, v58
  0eec: v_mul_legacy_f32_e32 v68, v61, v58
  0ef0: s_mov_b64 exec, s[0:1]
  0ef4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  0efc: v_cmp_eq_u32_e32 vcc, 0, v7
  0f00: v_mov_b32_e32 v61, v68
  0f04: v_mov_b32_e32 v59, v70
  0f08: v_mov_b32_e32 v58, v72
  0f0c: v_mov_b32_e32 v64, v55
  0f10: v_mov_b32_e32 v62, v54
  0f14: v_mov_b32_e32 v60, v53
  0f18: s_xor_b64 s[0:1], s[0:1], -1
  0f1c: s_or_b64 s[0:1], s[0:1], vcc
  0f20: s_and_saveexec_b64 s[0:1], s[0:1]
  0f24: v_cmp_eq_u32_e32 vcc, -1, v56
  0f28: v_add_f32_e32 v62, v73, v55
  0f2c: v_add_f32_e32 v63, v75, v54
  0f30: v_add_f32_e32 v65, v76, v53
  0f34: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  0f3c: v_rcp_f32_e32 v60, v60
  0f40: v_mul_legacy_f32_e32 v64, v62, v60
  0f44: v_mul_legacy_f32_e32 v62, v63, v60
  0f48: v_mul_legacy_f32_e32 v60, v65, v60
  0f4c: s_mov_b64 exec, s[0:1]
  0f50: v_cmp_eq_u32_e64 s[0:1], -1, v56
  0f58: v_cmp_eq_u32_e32 vcc, 0, v8
  0f5c: v_mov_b32_e32 v67, v55
  0f60: v_mov_b32_e32 v65, v54
  0f64: v_mov_b32_e32 v63, v53
  0f68: s_xor_b64 s[0:1], s[0:1], -1
  0f6c: s_or_b64 s[0:1], s[0:1], vcc
  0f70: s_and_saveexec_b64 s[0:1], s[0:1]
  0f74: v_cmp_eq_u32_e32 vcc, -1, v56
  0f78: v_add_f32_e32 v65, v73, v55
  0f7c: v_add_f32_e32 v66, v75, v54
  0f80: v_add_f32_e32 v69, v76, v53
  0f84: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  0f8c: v_rcp_f32_e32 v63, v63
  0f90: v_mul_legacy_f32_e32 v67, v65, v63
  0f94: v_mul_legacy_f32_e32 v65, v66, v63
  0f98: v_mul_legacy_f32_e32 v63, v69, v63
  0f9c: s_mov_b64 exec, s[0:1]
  0fa0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  0fa8: v_cmp_eq_u32_e32 vcc, 0, v9
  0fac: v_mov_b32_e32 v71, v55
  0fb0: v_mov_b32_e32 v69, v54
  0fb4: v_mov_b32_e32 v66, v53
  0fb8: s_xor_b64 s[0:1], s[0:1], -1
  0fbc: s_or_b64 s[0:1], s[0:1], vcc
  0fc0: s_and_saveexec_b64 s[0:1], s[0:1]
  0fc4: v_cmp_eq_u32_e32 vcc, -1, v56
  0fc8: v_add_f32_e32 v69, v73, v55
  0fcc: v_add_f32_e32 v73, v75, v54
  0fd0: v_add_f32_e32 v75, v76, v53
  0fd4: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  0fdc: v_rcp_f32_e32 v66, v66
  0fe0: v_mul_legacy_f32_e32 v71, v69, v66
  0fe4: v_mul_legacy_f32_e32 v69, v73, v66
  0fe8: v_mul_legacy_f32_e32 v66, v75, v66
  0fec: s_mov_b64 exec, s[0:1]
  0ff0: v_cmp_eq_u32_e32 vcc, -1, v56
  0ff4: v_mov_b32_e32 v73, v52
  0ff8: s_xor_b64 s[0:1], vcc, -1
  0ffc: s_and_saveexec_b64 s[0:1], s[0:1]
  1000: s_cbranch_execz 12                                   ; -> L_1034
  1004: s_load_dwordx8 s[16:23], s[72:73], 64
  100c: s_waitcnt lgkmcnt(0)
  1010: image_load v73, [v57,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  101c: s_waitcnt vmcnt(0)
  1020: v_min_f32_e32 v74, 0x461c4000, v73                   ; 0x461c4000=10000f
  1028: v_cmp_le_f32_e32 vcc, 0, v73
  102c: v_cndmask_b32_e32 v73, 0x461c4000, v74, vcc          ; 0x461c4000=10000f
L_1034:
  1034: s_mov_b64 exec, s[0:1]
L_1038:
  1038: s_andn2_b64 exec, s[42:43], exec
  103c: s_cbranch_execz 0xd9                                 ; -> L_13a4
  1040: v_add_nc_u32_e32 v74, -1, v11
  1044: v_mov_b32_e32 v73, v52
  1048: v_mov_b32_e32 v58, v55
  104c: v_mov_b32_e32 v59, v54
  1050: v_mov_b32_e32 v61, v53
  1054: v_or_b32_e32 v75, v74, v10
  1058: v_mov_b32_e32 v66, v53
  105c: v_mov_b32_e32 v63, v53
  1060: v_mov_b32_e32 v60, v53
  1064: v_mov_b32_e32 v68, v53
  1068: v_mov_b32_e32 v69, v54
  106c: v_mov_b32_e32 v65, v54
  1070: v_mov_b32_e32 v62, v54
  1074: v_mov_b32_e32 v70, v54
  1078: v_mov_b32_e32 v71, v55
  107c: v_mov_b32_e32 v67, v55
  1080: v_mov_b32_e32 v64, v55
  1084: v_mov_b32_e32 v72, v55
  1088: s_mov_b64 s[44:45], exec
  108c: v_cmpx_lt_i32_e32 -1, v75
  1090: s_cbranch_execz 0xc4                                 ; -> L_13a4
  1094: v_cvt_f32_i32_e32 v58, v10
  1098: v_cvt_f32_i32_e32 v59, v74
  109c: v_mov_b32_e32 v73, v52
  10a0: v_mov_b32_e32 v61, v53
  10a4: v_mov_b32_e32 v66, v53
  10a8: v_cmp_gt_f32_e32 vcc, s92, v58
  10ac: v_cmp_gt_f32_e64 s[0:1], s93, v59
  10b4: v_mov_b32_e32 v58, v55
  10b8: v_mov_b32_e32 v59, v54
  10bc: v_mov_b32_e32 v63, v53
  10c0: v_mov_b32_e32 v60, v53
  10c4: v_mov_b32_e32 v68, v53
  10c8: v_mov_b32_e32 v69, v54
  10cc: v_mov_b32_e32 v65, v54
  10d0: v_mov_b32_e32 v62, v54
  10d4: v_mov_b32_e32 v70, v54
  10d8: v_mov_b32_e32 v71, v55
  10dc: v_mov_b32_e32 v67, v55
  10e0: v_mov_b32_e32 v64, v55
  10e4: v_mov_b32_e32 v72, v55
  10e8: s_and_b64 s[0:1], vcc, s[0:1]
  10ec: s_and_saveexec_b64 s[46:47], s[0:1]
  10f0: s_cbranch_execz 0xac                                 ; -> L_13a4
  10f4: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1100: v_mov_b32_e32 v73, v52
  1104: v_mov_b32_e32 v58, v55
  1108: v_mov_b32_e32 v59, v54
  110c: v_mov_b32_e32 v61, v53
  1110: v_mov_b32_e32 v66, v53
  1114: v_mov_b32_e32 v63, v53
  1118: v_mov_b32_e32 v60, v53
  111c: v_mov_b32_e32 v68, v53
  1120: v_mov_b32_e32 v69, v54
  1124: v_mov_b32_e32 v65, v54
  1128: v_mov_b32_e32 v62, v54
  112c: v_mov_b32_e32 v70, v54
  1130: v_mov_b32_e32 v71, v55
  1134: v_mov_b32_e32 v67, v55
  1138: v_mov_b32_e32 v72, v55
  113c: s_mov_b64 s[60:61], exec
  1140: s_waitcnt vmcnt(0)
  1144: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  114c: v_mov_b32_e32 v64, v55
  1150: v_cmpx_eq_u32_e32 0, v75
  1154: s_cbranch_execz 0x93                                 ; -> L_13a4
  1158: s_nop 0
  115c: s_nop 0
  1160: s_nop 0
  1164: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1170: v_mov_b32_e32 v73, v52
  1174: v_mov_b32_e32 v58, v55
  1178: v_mov_b32_e32 v59, v54
  117c: v_mov_b32_e32 v61, v53
  1180: v_mov_b32_e32 v66, v53
  1184: v_mov_b32_e32 v63, v53
  1188: v_mov_b32_e32 v60, v53
  118c: v_mov_b32_e32 v69, v54
  1190: v_mov_b32_e32 v65, v54
  1194: v_mov_b32_e32 v62, v54
  1198: v_mov_b32_e32 v71, v55
  119c: v_mov_b32_e32 v67, v55
  11a0: v_mov_b32_e32 v64, v55
  11a4: s_waitcnt vmcnt(0)
  11a8: v_cmp_lg_f32_e32 vcc, 0, v75
  11ac: v_cmp_lg_f32_e64 s[0:1], 0, v76
  11b4: v_cmp_lg_f32_e64 s[2:3], 0, v77
  11bc: s_or_b64 s[0:1], vcc, s[0:1]
  11c0: s_or_b64 s[0:1], s[2:3], s[0:1]
  11c4: s_and_saveexec_b64 s[2:3], s[0:1]
  11c8: s_cbranch_execz 0x72                                 ; -> L_1394
  11cc: s_buffer_load_dword s16, s[48:51], null
  11d4: v_cmp_eq_u32_e32 vcc, -1, v56
  11d8: s_xor_b64 s[0:1], vcc, -1
  11dc: v_cmp_eq_u32_e32 vcc, 0, v6
  11e0: s_or_b64 s[0:1], s[0:1], vcc
  11e4: s_waitcnt lgkmcnt(0)
  11e8: v_mul_legacy_f32_e32 v58, s16, v76
  11ec: v_mul_legacy_f32_e32 v60, s16, v75
  11f0: v_mul_legacy_f32_e32 v61, s16, v77
  11f4: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  11fc: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  1204: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  120c: v_fma_f32 v59, v59, v96, 1.0
  1214: v_rcp_f32_e32 v59, v59
  1218: v_mul_legacy_f32_e32 v70, v58, v59
  121c: v_mul_legacy_f32_e32 v72, v61, v59
  1220: v_mul_legacy_f32_e32 v68, v60, v59
  1224: v_mov_b32_e32 v58, v55
  1228: v_mov_b32_e32 v59, v54
  122c: v_mov_b32_e32 v61, v53
  1230: s_and_saveexec_b64 s[0:1], s[0:1]
  1234: v_cmp_eq_u32_e32 vcc, -1, v56
  1238: v_add_f32_e32 v59, v70, v54
  123c: v_add_f32_e32 v61, v72, v53
  1240: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  1248: v_rcp_f32_e32 v60, v58
  124c: v_add_f32_e32 v58, v68, v55
  1250: v_mul_legacy_f32_e32 v58, v58, v60
  1254: v_mul_legacy_f32_e32 v59, v59, v60
  1258: v_mul_legacy_f32_e32 v61, v61, v60
  125c: s_mov_b64 exec, s[0:1]
  1260: v_cmp_eq_u32_e64 s[0:1], -1, v56
  1268: v_cmp_eq_u32_e32 vcc, 0, v7
  126c: v_mov_b32_e32 v64, v55
  1270: v_mov_b32_e32 v62, v54
  1274: v_mov_b32_e32 v60, v53
  1278: s_xor_b64 s[0:1], s[0:1], -1
  127c: s_or_b64 s[0:1], s[0:1], vcc
  1280: s_and_saveexec_b64 s[0:1], s[0:1]
  1284: v_cmp_eq_u32_e32 vcc, -1, v56
  1288: v_add_f32_e32 v62, v68, v55
  128c: v_add_f32_e32 v63, v70, v54
  1290: v_add_f32_e32 v65, v72, v53
  1294: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  129c: v_rcp_f32_e32 v60, v60
  12a0: v_mul_legacy_f32_e32 v64, v62, v60
  12a4: v_mul_legacy_f32_e32 v62, v63, v60
  12a8: v_mul_legacy_f32_e32 v60, v65, v60
  12ac: s_mov_b64 exec, s[0:1]
  12b0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  12b8: v_cmp_eq_u32_e32 vcc, 0, v8
  12bc: v_mov_b32_e32 v67, v55
  12c0: v_mov_b32_e32 v65, v54
  12c4: v_mov_b32_e32 v63, v53
  12c8: s_xor_b64 s[0:1], s[0:1], -1
  12cc: s_or_b64 s[0:1], s[0:1], vcc
  12d0: s_and_saveexec_b64 s[0:1], s[0:1]
  12d4: v_cmp_eq_u32_e32 vcc, -1, v56
  12d8: v_add_f32_e32 v65, v68, v55
  12dc: v_add_f32_e32 v66, v70, v54
  12e0: v_add_f32_e32 v69, v72, v53
  12e4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  12ec: v_rcp_f32_e32 v63, v63
  12f0: v_mul_legacy_f32_e32 v67, v65, v63
  12f4: v_mul_legacy_f32_e32 v65, v66, v63
  12f8: v_mul_legacy_f32_e32 v63, v69, v63
  12fc: s_mov_b64 exec, s[0:1]
  1300: v_cmp_eq_u32_e64 s[0:1], -1, v56
  1308: v_cmp_eq_u32_e32 vcc, 0, v9
  130c: v_mov_b32_e32 v71, v55
  1310: v_mov_b32_e32 v69, v54
  1314: v_mov_b32_e32 v66, v53
  1318: s_xor_b64 s[0:1], s[0:1], -1
  131c: s_or_b64 s[0:1], s[0:1], vcc
  1320: s_and_saveexec_b64 s[0:1], s[0:1]
  1324: v_cmp_eq_u32_e32 vcc, -1, v56
  1328: v_add_f32_e32 v69, v70, v54
  132c: v_add_f32_e32 v68, v68, v55
  1330: v_add_f32_e32 v70, v72, v53
  1334: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  133c: v_rcp_f32_e32 v66, v66
  1340: v_mul_legacy_f32_e32 v71, v68, v66
  1344: v_mul_legacy_f32_e32 v69, v69, v66
  1348: v_mul_legacy_f32_e32 v66, v70, v66
  134c: s_mov_b64 exec, s[0:1]
  1350: v_cmp_eq_u32_e32 vcc, -1, v56
  1354: v_mov_b32_e32 v73, v52
  1358: s_xor_b64 s[0:1], vcc, -1
  135c: s_and_saveexec_b64 s[0:1], s[0:1]
  1360: s_cbranch_execz 12                                   ; -> L_1394
  1364: s_load_dwordx8 s[16:23], s[72:73], 64
  136c: s_waitcnt lgkmcnt(0)
  1370: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  137c: s_waitcnt vmcnt(0)
  1380: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  1388: v_cmp_le_f32_e32 vcc, 0, v68
  138c: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_1394:
  1394: s_mov_b64 exec, s[2:3]
  1398: v_mov_b32_e32 v68, v61
  139c: v_mov_b32_e32 v70, v59
  13a0: v_mov_b32_e32 v72, v58
L_13a4:
  13a4: s_mov_b64 exec, s[42:43]
L_13a8:
  13a8: s_andn2_b64 exec, s[40:41], exec
  13ac: s_cbranch_execz 0xd9                                 ; -> L_1714
  13b0: v_add_nc_u32_e32 v74, -1, v11
  13b4: v_mov_b32_e32 v73, v52
  13b8: v_mov_b32_e32 v58, v55
  13bc: v_mov_b32_e32 v59, v54
  13c0: v_mov_b32_e32 v61, v53
  13c4: v_or_b32_e32 v75, v74, v10
  13c8: v_mov_b32_e32 v66, v53
  13cc: v_mov_b32_e32 v63, v53
  13d0: v_mov_b32_e32 v60, v53
  13d4: v_mov_b32_e32 v68, v53
  13d8: v_mov_b32_e32 v69, v54
  13dc: v_mov_b32_e32 v65, v54
  13e0: v_mov_b32_e32 v62, v54
  13e4: v_mov_b32_e32 v70, v54
  13e8: v_mov_b32_e32 v71, v55
  13ec: v_mov_b32_e32 v67, v55
  13f0: v_mov_b32_e32 v64, v55
  13f4: v_mov_b32_e32 v72, v55
  13f8: s_mov_b64 s[42:43], exec
  13fc: v_cmpx_lt_i32_e32 -1, v75
  1400: s_cbranch_execz 0xc4                                 ; -> L_1714
  1404: v_cvt_f32_i32_e32 v58, v10
  1408: v_cvt_f32_i32_e32 v59, v74
  140c: v_mov_b32_e32 v73, v52
  1410: v_mov_b32_e32 v61, v53
  1414: v_mov_b32_e32 v66, v53
  1418: v_cmp_gt_f32_e32 vcc, s92, v58
  141c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  1424: v_mov_b32_e32 v58, v55
  1428: v_mov_b32_e32 v59, v54
  142c: v_mov_b32_e32 v63, v53
  1430: v_mov_b32_e32 v60, v53
  1434: v_mov_b32_e32 v68, v53
  1438: v_mov_b32_e32 v69, v54
  143c: v_mov_b32_e32 v65, v54
  1440: v_mov_b32_e32 v62, v54
  1444: v_mov_b32_e32 v70, v54
  1448: v_mov_b32_e32 v71, v55
  144c: v_mov_b32_e32 v67, v55
  1450: v_mov_b32_e32 v64, v55
  1454: v_mov_b32_e32 v72, v55
  1458: s_and_b64 s[0:1], vcc, s[0:1]
  145c: s_and_saveexec_b64 s[44:45], s[0:1]
  1460: s_cbranch_execz 0xac                                 ; -> L_1714
  1464: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1470: v_mov_b32_e32 v73, v52
  1474: v_mov_b32_e32 v58, v55
  1478: v_mov_b32_e32 v59, v54
  147c: v_mov_b32_e32 v61, v53
  1480: v_mov_b32_e32 v66, v53
  1484: v_mov_b32_e32 v63, v53
  1488: v_mov_b32_e32 v60, v53
  148c: v_mov_b32_e32 v68, v53
  1490: v_mov_b32_e32 v69, v54
  1494: v_mov_b32_e32 v65, v54
  1498: v_mov_b32_e32 v62, v54
  149c: v_mov_b32_e32 v70, v54
  14a0: v_mov_b32_e32 v71, v55
  14a4: v_mov_b32_e32 v67, v55
  14a8: v_mov_b32_e32 v72, v55
  14ac: s_mov_b64 s[46:47], exec
  14b0: s_waitcnt vmcnt(0)
  14b4: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  14bc: v_mov_b32_e32 v64, v55
  14c0: v_cmpx_eq_u32_e32 0, v75
  14c4: s_cbranch_execz 0x93                                 ; -> L_1714
  14c8: s_nop 0
  14cc: s_nop 0
  14d0: s_nop 0
  14d4: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  14e0: v_mov_b32_e32 v73, v52
  14e4: v_mov_b32_e32 v58, v55
  14e8: v_mov_b32_e32 v59, v54
  14ec: v_mov_b32_e32 v61, v53
  14f0: v_mov_b32_e32 v66, v53
  14f4: v_mov_b32_e32 v63, v53
  14f8: v_mov_b32_e32 v60, v53
  14fc: v_mov_b32_e32 v69, v54
  1500: v_mov_b32_e32 v65, v54
  1504: v_mov_b32_e32 v62, v54
  1508: v_mov_b32_e32 v71, v55
  150c: v_mov_b32_e32 v67, v55
  1510: v_mov_b32_e32 v64, v55
  1514: s_waitcnt vmcnt(0)
  1518: v_cmp_lg_f32_e32 vcc, 0, v75
  151c: v_cmp_lg_f32_e64 s[0:1], 0, v76
  1524: v_cmp_lg_f32_e64 s[2:3], 0, v77
  152c: s_or_b64 s[0:1], vcc, s[0:1]
  1530: s_or_b64 s[0:1], s[2:3], s[0:1]
  1534: s_and_saveexec_b64 s[2:3], s[0:1]
  1538: s_cbranch_execz 0x72                                 ; -> L_1704
  153c: s_buffer_load_dword s16, s[48:51], null
  1544: v_cmp_eq_u32_e32 vcc, -1, v56
  1548: s_xor_b64 s[0:1], vcc, -1
  154c: v_cmp_eq_u32_e32 vcc, 0, v6
  1550: s_or_b64 s[0:1], s[0:1], vcc
  1554: s_waitcnt lgkmcnt(0)
  1558: v_mul_legacy_f32_e32 v58, s16, v76
  155c: v_mul_legacy_f32_e32 v60, s16, v75
  1560: v_mul_legacy_f32_e32 v61, s16, v77
  1564: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  156c: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  1574: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  157c: v_fma_f32 v59, v59, v96, 1.0
  1584: v_rcp_f32_e32 v59, v59
  1588: v_mul_legacy_f32_e32 v70, v58, v59
  158c: v_mul_legacy_f32_e32 v72, v61, v59
  1590: v_mul_legacy_f32_e32 v68, v60, v59
  1594: v_mov_b32_e32 v58, v55
  1598: v_mov_b32_e32 v59, v54
  159c: v_mov_b32_e32 v61, v53
  15a0: s_and_saveexec_b64 s[0:1], s[0:1]
  15a4: v_cmp_eq_u32_e32 vcc, -1, v56
  15a8: v_add_f32_e32 v59, v70, v54
  15ac: v_add_f32_e32 v61, v72, v53
  15b0: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  15b8: v_rcp_f32_e32 v60, v58
  15bc: v_add_f32_e32 v58, v68, v55
  15c0: v_mul_legacy_f32_e32 v58, v58, v60
  15c4: v_mul_legacy_f32_e32 v59, v59, v60
  15c8: v_mul_legacy_f32_e32 v61, v61, v60
  15cc: s_mov_b64 exec, s[0:1]
  15d0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  15d8: v_cmp_eq_u32_e32 vcc, 0, v7
  15dc: v_mov_b32_e32 v64, v55
  15e0: v_mov_b32_e32 v62, v54
  15e4: v_mov_b32_e32 v60, v53
  15e8: s_xor_b64 s[0:1], s[0:1], -1
  15ec: s_or_b64 s[0:1], s[0:1], vcc
  15f0: s_and_saveexec_b64 s[0:1], s[0:1]
  15f4: v_cmp_eq_u32_e32 vcc, -1, v56
  15f8: v_add_f32_e32 v62, v68, v55
  15fc: v_add_f32_e32 v63, v70, v54
  1600: v_add_f32_e32 v65, v72, v53
  1604: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  160c: v_rcp_f32_e32 v60, v60
  1610: v_mul_legacy_f32_e32 v64, v62, v60
  1614: v_mul_legacy_f32_e32 v62, v63, v60
  1618: v_mul_legacy_f32_e32 v60, v65, v60
  161c: s_mov_b64 exec, s[0:1]
  1620: v_cmp_eq_u32_e64 s[0:1], -1, v56
  1628: v_cmp_eq_u32_e32 vcc, 0, v8
  162c: v_mov_b32_e32 v67, v55
  1630: v_mov_b32_e32 v65, v54
  1634: v_mov_b32_e32 v63, v53
  1638: s_xor_b64 s[0:1], s[0:1], -1
  163c: s_or_b64 s[0:1], s[0:1], vcc
  1640: s_and_saveexec_b64 s[0:1], s[0:1]
  1644: v_cmp_eq_u32_e32 vcc, -1, v56
  1648: v_add_f32_e32 v65, v68, v55
  164c: v_add_f32_e32 v66, v70, v54
  1650: v_add_f32_e32 v69, v72, v53
  1654: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  165c: v_rcp_f32_e32 v63, v63
  1660: v_mul_legacy_f32_e32 v67, v65, v63
  1664: v_mul_legacy_f32_e32 v65, v66, v63
  1668: v_mul_legacy_f32_e32 v63, v69, v63
  166c: s_mov_b64 exec, s[0:1]
  1670: v_cmp_eq_u32_e64 s[0:1], -1, v56
  1678: v_cmp_eq_u32_e32 vcc, 0, v9
  167c: v_mov_b32_e32 v71, v55
  1680: v_mov_b32_e32 v69, v54
  1684: v_mov_b32_e32 v66, v53
  1688: s_xor_b64 s[0:1], s[0:1], -1
  168c: s_or_b64 s[0:1], s[0:1], vcc
  1690: s_and_saveexec_b64 s[0:1], s[0:1]
  1694: v_cmp_eq_u32_e32 vcc, -1, v56
  1698: v_add_f32_e32 v69, v70, v54
  169c: v_add_f32_e32 v68, v68, v55
  16a0: v_add_f32_e32 v70, v72, v53
  16a4: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  16ac: v_rcp_f32_e32 v66, v66
  16b0: v_mul_legacy_f32_e32 v71, v68, v66
  16b4: v_mul_legacy_f32_e32 v69, v69, v66
  16b8: v_mul_legacy_f32_e32 v66, v70, v66
  16bc: s_mov_b64 exec, s[0:1]
  16c0: v_cmp_eq_u32_e32 vcc, -1, v56
  16c4: v_mov_b32_e32 v73, v52
  16c8: s_xor_b64 s[0:1], vcc, -1
  16cc: s_and_saveexec_b64 s[0:1], s[0:1]
  16d0: s_cbranch_execz 12                                   ; -> L_1704
  16d4: s_load_dwordx8 s[16:23], s[72:73], 64
  16dc: s_waitcnt lgkmcnt(0)
  16e0: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  16ec: s_waitcnt vmcnt(0)
  16f0: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  16f8: v_cmp_le_f32_e32 vcc, 0, v68
  16fc: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_1704:
  1704: s_mov_b64 exec, s[2:3]
  1708: v_mov_b32_e32 v68, v61
  170c: v_mov_b32_e32 v70, v59
  1710: v_mov_b32_e32 v72, v58
L_1714:
  1714: s_mov_b64 exec, s[36:37]
L_1718:
  1718: s_andn2_b64 exec, s[34:35], exec
  171c: s_cbranch_execz 0xcb4                                ; -> L_49f0
  1720: v_cvt_f32_i32_e32 v58, v75
  1724: v_cvt_f32_i32_e32 v59, v74
  1728: v_cmp_le_f32_e32 vcc, s92, v58
  172c: v_cmp_le_f32_e64 s[0:1], s93, v59
  1734: s_or_b64 s[0:1], vcc, s[0:1]
  1738: s_and_saveexec_b64 s[36:37], s[0:1]
  173c: s_cbranch_execz 0x40b                                ; -> L_276c
  1740: v_or_b32_e32 v58, v74, v57
  1744: s_mov_b64 s[38:39], exec
  1748: v_cmpx_gt_i32_e32 0, v58
  174c: s_cbranch_execz 0xda                                 ; -> L_1ab8
  1750: v_add_nc_u32_e32 v75, -1, v11
  1754: v_mov_b32_e32 v73, v52
  1758: v_mov_b32_e32 v58, v55
  175c: v_mov_b32_e32 v59, v54
  1760: v_mov_b32_e32 v61, v53
  1764: v_or_b32_e32 v76, v75, v10
  1768: v_mov_b32_e32 v66, v53
  176c: v_mov_b32_e32 v63, v53
  1770: v_mov_b32_e32 v60, v53
  1774: v_mov_b32_e32 v68, v53
  1778: v_mov_b32_e32 v69, v54
  177c: v_mov_b32_e32 v65, v54
  1780: v_mov_b32_e32 v62, v54
  1784: v_mov_b32_e32 v70, v54
  1788: v_mov_b32_e32 v71, v55
  178c: v_mov_b32_e32 v67, v55
  1790: v_mov_b32_e32 v64, v55
  1794: v_mov_b32_e32 v72, v55
  1798: s_mov_b64 s[40:41], exec
  179c: v_cmpx_lt_i32_e32 -1, v76
  17a0: s_cbranch_execz 0xc4                                 ; -> L_1ab4
  17a4: v_cvt_f32_i32_e32 v58, v10
  17a8: v_cvt_f32_i32_e32 v59, v75
  17ac: v_mov_b32_e32 v73, v52
  17b0: v_mov_b32_e32 v61, v53
  17b4: v_mov_b32_e32 v66, v53
  17b8: v_cmp_gt_f32_e32 vcc, s92, v58
  17bc: v_cmp_gt_f32_e64 s[0:1], s93, v59
  17c4: v_mov_b32_e32 v58, v55
  17c8: v_mov_b32_e32 v59, v54
  17cc: v_mov_b32_e32 v63, v53
  17d0: v_mov_b32_e32 v60, v53
  17d4: v_mov_b32_e32 v68, v53
  17d8: v_mov_b32_e32 v69, v54
  17dc: v_mov_b32_e32 v65, v54
  17e0: v_mov_b32_e32 v62, v54
  17e4: v_mov_b32_e32 v70, v54
  17e8: v_mov_b32_e32 v71, v55
  17ec: v_mov_b32_e32 v67, v55
  17f0: v_mov_b32_e32 v64, v55
  17f4: v_mov_b32_e32 v72, v55
  17f8: s_and_b64 s[0:1], vcc, s[0:1]
  17fc: s_and_saveexec_b64 s[42:43], s[0:1]
  1800: s_cbranch_execz 0xac                                 ; -> L_1ab4
  1804: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1810: v_mov_b32_e32 v73, v52
  1814: v_mov_b32_e32 v58, v55
  1818: v_mov_b32_e32 v59, v54
  181c: v_mov_b32_e32 v61, v53
  1820: v_mov_b32_e32 v66, v53
  1824: v_mov_b32_e32 v63, v53
  1828: v_mov_b32_e32 v60, v53
  182c: v_mov_b32_e32 v68, v53
  1830: v_mov_b32_e32 v69, v54
  1834: v_mov_b32_e32 v65, v54
  1838: v_mov_b32_e32 v62, v54
  183c: v_mov_b32_e32 v70, v54
  1840: v_mov_b32_e32 v71, v55
  1844: v_mov_b32_e32 v67, v55
  1848: v_mov_b32_e32 v72, v55
  184c: s_mov_b64 s[44:45], exec
  1850: s_waitcnt vmcnt(0)
  1854: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  185c: v_mov_b32_e32 v64, v55
  1860: v_cmpx_eq_u32_e32 0, v76
  1864: s_cbranch_execz 0x93                                 ; -> L_1ab4
  1868: s_nop 0
  186c: s_nop 0
  1870: s_nop 0
  1874: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1880: v_mov_b32_e32 v73, v52
  1884: v_mov_b32_e32 v58, v55
  1888: v_mov_b32_e32 v59, v54
  188c: v_mov_b32_e32 v61, v53
  1890: v_mov_b32_e32 v66, v53
  1894: v_mov_b32_e32 v63, v53
  1898: v_mov_b32_e32 v60, v53
  189c: v_mov_b32_e32 v69, v54
  18a0: v_mov_b32_e32 v65, v54
  18a4: v_mov_b32_e32 v62, v54
  18a8: v_mov_b32_e32 v71, v55
  18ac: v_mov_b32_e32 v67, v55
  18b0: v_mov_b32_e32 v64, v55
  18b4: s_waitcnt vmcnt(0)
  18b8: v_cmp_lg_f32_e32 vcc, 0, v76
  18bc: v_cmp_lg_f32_e64 s[0:1], 0, v77
  18c4: v_cmp_lg_f32_e64 s[2:3], 0, v78
  18cc: s_or_b64 s[0:1], vcc, s[0:1]
  18d0: s_or_b64 s[0:1], s[2:3], s[0:1]
  18d4: s_and_saveexec_b64 s[2:3], s[0:1]
  18d8: s_cbranch_execz 0x72                                 ; -> L_1aa4
  18dc: s_buffer_load_dword s16, s[48:51], null
  18e4: v_cmp_eq_u32_e32 vcc, -1, v56
  18e8: s_xor_b64 s[0:1], vcc, -1
  18ec: v_cmp_eq_u32_e32 vcc, 0, v6
  18f0: s_or_b64 s[0:1], s[0:1], vcc
  18f4: s_waitcnt lgkmcnt(0)
  18f8: v_mul_legacy_f32_e32 v58, s16, v77
  18fc: v_mul_legacy_f32_e32 v60, s16, v76
  1900: v_mul_legacy_f32_e32 v61, s16, v78
  1904: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  190c: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  1914: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  191c: v_fma_f32 v59, v59, v96, 1.0
  1924: v_rcp_f32_e32 v59, v59
  1928: v_mul_legacy_f32_e32 v70, v58, v59
  192c: v_mul_legacy_f32_e32 v72, v61, v59
  1930: v_mul_legacy_f32_e32 v68, v60, v59
  1934: v_mov_b32_e32 v58, v55
  1938: v_mov_b32_e32 v59, v54
  193c: v_mov_b32_e32 v61, v53
  1940: s_and_saveexec_b64 s[0:1], s[0:1]
  1944: v_cmp_eq_u32_e32 vcc, -1, v56
  1948: v_add_f32_e32 v59, v70, v54
  194c: v_add_f32_e32 v61, v72, v53
  1950: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  1958: v_rcp_f32_e32 v60, v58
  195c: v_add_f32_e32 v58, v68, v55
  1960: v_mul_legacy_f32_e32 v58, v58, v60
  1964: v_mul_legacy_f32_e32 v59, v59, v60
  1968: v_mul_legacy_f32_e32 v61, v61, v60
  196c: s_mov_b64 exec, s[0:1]
  1970: v_cmp_eq_u32_e64 s[0:1], -1, v56
  1978: v_cmp_eq_u32_e32 vcc, 0, v7
  197c: v_mov_b32_e32 v64, v55
  1980: v_mov_b32_e32 v62, v54
  1984: v_mov_b32_e32 v60, v53
  1988: s_xor_b64 s[0:1], s[0:1], -1
  198c: s_or_b64 s[0:1], s[0:1], vcc
  1990: s_and_saveexec_b64 s[0:1], s[0:1]
  1994: v_cmp_eq_u32_e32 vcc, -1, v56
  1998: v_add_f32_e32 v62, v68, v55
  199c: v_add_f32_e32 v63, v70, v54
  19a0: v_add_f32_e32 v65, v72, v53
  19a4: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  19ac: v_rcp_f32_e32 v60, v60
  19b0: v_mul_legacy_f32_e32 v64, v62, v60
  19b4: v_mul_legacy_f32_e32 v62, v63, v60
  19b8: v_mul_legacy_f32_e32 v60, v65, v60
  19bc: s_mov_b64 exec, s[0:1]
  19c0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  19c8: v_cmp_eq_u32_e32 vcc, 0, v8
  19cc: v_mov_b32_e32 v67, v55
  19d0: v_mov_b32_e32 v65, v54
  19d4: v_mov_b32_e32 v63, v53
  19d8: s_xor_b64 s[0:1], s[0:1], -1
  19dc: s_or_b64 s[0:1], s[0:1], vcc
  19e0: s_and_saveexec_b64 s[0:1], s[0:1]
  19e4: v_cmp_eq_u32_e32 vcc, -1, v56
  19e8: v_add_f32_e32 v65, v68, v55
  19ec: v_add_f32_e32 v66, v70, v54
  19f0: v_add_f32_e32 v69, v72, v53
  19f4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  19fc: v_rcp_f32_e32 v63, v63
  1a00: v_mul_legacy_f32_e32 v67, v65, v63
  1a04: v_mul_legacy_f32_e32 v65, v66, v63
  1a08: v_mul_legacy_f32_e32 v63, v69, v63
  1a0c: s_mov_b64 exec, s[0:1]
  1a10: v_cmp_eq_u32_e64 s[0:1], -1, v56
  1a18: v_cmp_eq_u32_e32 vcc, 0, v9
  1a1c: v_mov_b32_e32 v71, v55
  1a20: v_mov_b32_e32 v69, v54
  1a24: v_mov_b32_e32 v66, v53
  1a28: s_xor_b64 s[0:1], s[0:1], -1
  1a2c: s_or_b64 s[0:1], s[0:1], vcc
  1a30: s_and_saveexec_b64 s[0:1], s[0:1]
  1a34: v_cmp_eq_u32_e32 vcc, -1, v56
  1a38: v_add_f32_e32 v69, v70, v54
  1a3c: v_add_f32_e32 v68, v68, v55
  1a40: v_add_f32_e32 v70, v72, v53
  1a44: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  1a4c: v_rcp_f32_e32 v66, v66
  1a50: v_mul_legacy_f32_e32 v71, v68, v66
  1a54: v_mul_legacy_f32_e32 v69, v69, v66
  1a58: v_mul_legacy_f32_e32 v66, v70, v66
  1a5c: s_mov_b64 exec, s[0:1]
  1a60: v_cmp_eq_u32_e32 vcc, -1, v56
  1a64: v_mov_b32_e32 v73, v52
  1a68: s_xor_b64 s[0:1], vcc, -1
  1a6c: s_and_saveexec_b64 s[0:1], s[0:1]
  1a70: s_cbranch_execz 12                                   ; -> L_1aa4
  1a74: s_load_dwordx8 s[16:23], s[72:73], 64
  1a7c: s_waitcnt lgkmcnt(0)
  1a80: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1a8c: s_waitcnt vmcnt(0)
  1a90: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  1a98: v_cmp_le_f32_e32 vcc, 0, v68
  1a9c: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_1aa4:
  1aa4: s_mov_b64 exec, s[2:3]
  1aa8: v_mov_b32_e32 v68, v61
  1aac: v_mov_b32_e32 v70, v59
  1ab0: v_mov_b32_e32 v72, v58
L_1ab4:
  1ab4: s_mov_b64 exec, s[40:41]
L_1ab8:
  1ab8: s_andn2_b64 exec, s[38:39], exec
  1abc: s_cbranch_execz 0x32a                                ; -> L_2768
  1ac0: v_cvt_f32_i32_e32 v58, v57
  1ac4: v_cvt_f32_i32_e32 v59, v74
  1ac8: v_cmp_le_f32_e32 vcc, s92, v58
  1acc: v_cmp_le_f32_e64 s[0:1], s93, v59
  1ad4: s_or_b64 s[0:1], vcc, s[0:1]
  1ad8: s_and_saveexec_b64 s[40:41], s[0:1]
  1adc: s_cbranch_execz 0xda                                 ; -> L_1e48
  1ae0: v_add_nc_u32_e32 v75, -1, v11
  1ae4: v_mov_b32_e32 v73, v52
  1ae8: v_mov_b32_e32 v58, v55
  1aec: v_mov_b32_e32 v59, v54
  1af0: v_mov_b32_e32 v61, v53
  1af4: v_or_b32_e32 v76, v75, v10
  1af8: v_mov_b32_e32 v66, v53
  1afc: v_mov_b32_e32 v63, v53
  1b00: v_mov_b32_e32 v60, v53
  1b04: v_mov_b32_e32 v68, v53
  1b08: v_mov_b32_e32 v69, v54
  1b0c: v_mov_b32_e32 v65, v54
  1b10: v_mov_b32_e32 v62, v54
  1b14: v_mov_b32_e32 v70, v54
  1b18: v_mov_b32_e32 v71, v55
  1b1c: v_mov_b32_e32 v67, v55
  1b20: v_mov_b32_e32 v64, v55
  1b24: v_mov_b32_e32 v72, v55
  1b28: s_mov_b64 s[42:43], exec
  1b2c: v_cmpx_lt_i32_e32 -1, v76
  1b30: s_cbranch_execz 0xc4                                 ; -> L_1e44
  1b34: v_cvt_f32_i32_e32 v58, v10
  1b38: v_cvt_f32_i32_e32 v59, v75
  1b3c: v_mov_b32_e32 v73, v52
  1b40: v_mov_b32_e32 v61, v53
  1b44: v_mov_b32_e32 v66, v53
  1b48: v_cmp_gt_f32_e32 vcc, s92, v58
  1b4c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  1b54: v_mov_b32_e32 v58, v55
  1b58: v_mov_b32_e32 v59, v54
  1b5c: v_mov_b32_e32 v63, v53
  1b60: v_mov_b32_e32 v60, v53
  1b64: v_mov_b32_e32 v68, v53
  1b68: v_mov_b32_e32 v69, v54
  1b6c: v_mov_b32_e32 v65, v54
  1b70: v_mov_b32_e32 v62, v54
  1b74: v_mov_b32_e32 v70, v54
  1b78: v_mov_b32_e32 v71, v55
  1b7c: v_mov_b32_e32 v67, v55
  1b80: v_mov_b32_e32 v64, v55
  1b84: v_mov_b32_e32 v72, v55
  1b88: s_and_b64 s[0:1], vcc, s[0:1]
  1b8c: s_and_saveexec_b64 s[44:45], s[0:1]
  1b90: s_cbranch_execz 0xac                                 ; -> L_1e44
  1b94: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1ba0: v_mov_b32_e32 v73, v52
  1ba4: v_mov_b32_e32 v58, v55
  1ba8: v_mov_b32_e32 v59, v54
  1bac: v_mov_b32_e32 v61, v53
  1bb0: v_mov_b32_e32 v66, v53
  1bb4: v_mov_b32_e32 v63, v53
  1bb8: v_mov_b32_e32 v60, v53
  1bbc: v_mov_b32_e32 v68, v53
  1bc0: v_mov_b32_e32 v69, v54
  1bc4: v_mov_b32_e32 v65, v54
  1bc8: v_mov_b32_e32 v62, v54
  1bcc: v_mov_b32_e32 v70, v54
  1bd0: v_mov_b32_e32 v71, v55
  1bd4: v_mov_b32_e32 v67, v55
  1bd8: v_mov_b32_e32 v72, v55
  1bdc: s_mov_b64 s[46:47], exec
  1be0: s_waitcnt vmcnt(0)
  1be4: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  1bec: v_mov_b32_e32 v64, v55
  1bf0: v_cmpx_eq_u32_e32 0, v76
  1bf4: s_cbranch_execz 0x93                                 ; -> L_1e44
  1bf8: s_nop 0
  1bfc: s_nop 0
  1c00: s_nop 0
  1c04: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1c10: v_mov_b32_e32 v73, v52
  1c14: v_mov_b32_e32 v58, v55
  1c18: v_mov_b32_e32 v59, v54
  1c1c: v_mov_b32_e32 v61, v53
  1c20: v_mov_b32_e32 v66, v53
  1c24: v_mov_b32_e32 v63, v53
  1c28: v_mov_b32_e32 v60, v53
  1c2c: v_mov_b32_e32 v69, v54
  1c30: v_mov_b32_e32 v65, v54
  1c34: v_mov_b32_e32 v62, v54
  1c38: v_mov_b32_e32 v71, v55
  1c3c: v_mov_b32_e32 v67, v55
  1c40: v_mov_b32_e32 v64, v55
  1c44: s_waitcnt vmcnt(0)
  1c48: v_cmp_lg_f32_e32 vcc, 0, v76
  1c4c: v_cmp_lg_f32_e64 s[0:1], 0, v77
  1c54: v_cmp_lg_f32_e64 s[2:3], 0, v78
  1c5c: s_or_b64 s[0:1], vcc, s[0:1]
  1c60: s_or_b64 s[0:1], s[2:3], s[0:1]
  1c64: s_and_saveexec_b64 s[2:3], s[0:1]
  1c68: s_cbranch_execz 0x72                                 ; -> L_1e34
  1c6c: s_buffer_load_dword s16, s[48:51], null
  1c74: v_cmp_eq_u32_e32 vcc, -1, v56
  1c78: s_xor_b64 s[0:1], vcc, -1
  1c7c: v_cmp_eq_u32_e32 vcc, 0, v6
  1c80: s_or_b64 s[0:1], s[0:1], vcc
  1c84: s_waitcnt lgkmcnt(0)
  1c88: v_mul_legacy_f32_e32 v58, s16, v77
  1c8c: v_mul_legacy_f32_e32 v60, s16, v76
  1c90: v_mul_legacy_f32_e32 v61, s16, v78
  1c94: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  1c9c: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  1ca4: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  1cac: v_fma_f32 v59, v59, v96, 1.0
  1cb4: v_rcp_f32_e32 v59, v59
  1cb8: v_mul_legacy_f32_e32 v70, v58, v59
  1cbc: v_mul_legacy_f32_e32 v72, v61, v59
  1cc0: v_mul_legacy_f32_e32 v68, v60, v59
  1cc4: v_mov_b32_e32 v58, v55
  1cc8: v_mov_b32_e32 v59, v54
  1ccc: v_mov_b32_e32 v61, v53
  1cd0: s_and_saveexec_b64 s[0:1], s[0:1]
  1cd4: v_cmp_eq_u32_e32 vcc, -1, v56
  1cd8: v_add_f32_e32 v59, v70, v54
  1cdc: v_add_f32_e32 v61, v72, v53
  1ce0: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  1ce8: v_rcp_f32_e32 v60, v58
  1cec: v_add_f32_e32 v58, v68, v55
  1cf0: v_mul_legacy_f32_e32 v58, v58, v60
  1cf4: v_mul_legacy_f32_e32 v59, v59, v60
  1cf8: v_mul_legacy_f32_e32 v61, v61, v60
  1cfc: s_mov_b64 exec, s[0:1]
  1d00: v_cmp_eq_u32_e64 s[0:1], -1, v56
  1d08: v_cmp_eq_u32_e32 vcc, 0, v7
  1d0c: v_mov_b32_e32 v64, v55
  1d10: v_mov_b32_e32 v62, v54
  1d14: v_mov_b32_e32 v60, v53
  1d18: s_xor_b64 s[0:1], s[0:1], -1
  1d1c: s_or_b64 s[0:1], s[0:1], vcc
  1d20: s_and_saveexec_b64 s[0:1], s[0:1]
  1d24: v_cmp_eq_u32_e32 vcc, -1, v56
  1d28: v_add_f32_e32 v62, v68, v55
  1d2c: v_add_f32_e32 v63, v70, v54
  1d30: v_add_f32_e32 v65, v72, v53
  1d34: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  1d3c: v_rcp_f32_e32 v60, v60
  1d40: v_mul_legacy_f32_e32 v64, v62, v60
  1d44: v_mul_legacy_f32_e32 v62, v63, v60
  1d48: v_mul_legacy_f32_e32 v60, v65, v60
  1d4c: s_mov_b64 exec, s[0:1]
  1d50: v_cmp_eq_u32_e64 s[0:1], -1, v56
  1d58: v_cmp_eq_u32_e32 vcc, 0, v8
  1d5c: v_mov_b32_e32 v67, v55
  1d60: v_mov_b32_e32 v65, v54
  1d64: v_mov_b32_e32 v63, v53
  1d68: s_xor_b64 s[0:1], s[0:1], -1
  1d6c: s_or_b64 s[0:1], s[0:1], vcc
  1d70: s_and_saveexec_b64 s[0:1], s[0:1]
  1d74: v_cmp_eq_u32_e32 vcc, -1, v56
  1d78: v_add_f32_e32 v65, v68, v55
  1d7c: v_add_f32_e32 v66, v70, v54
  1d80: v_add_f32_e32 v69, v72, v53
  1d84: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  1d8c: v_rcp_f32_e32 v63, v63
  1d90: v_mul_legacy_f32_e32 v67, v65, v63
  1d94: v_mul_legacy_f32_e32 v65, v66, v63
  1d98: v_mul_legacy_f32_e32 v63, v69, v63
  1d9c: s_mov_b64 exec, s[0:1]
  1da0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  1da8: v_cmp_eq_u32_e32 vcc, 0, v9
  1dac: v_mov_b32_e32 v71, v55
  1db0: v_mov_b32_e32 v69, v54
  1db4: v_mov_b32_e32 v66, v53
  1db8: s_xor_b64 s[0:1], s[0:1], -1
  1dbc: s_or_b64 s[0:1], s[0:1], vcc
  1dc0: s_and_saveexec_b64 s[0:1], s[0:1]
  1dc4: v_cmp_eq_u32_e32 vcc, -1, v56
  1dc8: v_add_f32_e32 v69, v70, v54
  1dcc: v_add_f32_e32 v68, v68, v55
  1dd0: v_add_f32_e32 v70, v72, v53
  1dd4: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  1ddc: v_rcp_f32_e32 v66, v66
  1de0: v_mul_legacy_f32_e32 v71, v68, v66
  1de4: v_mul_legacy_f32_e32 v69, v69, v66
  1de8: v_mul_legacy_f32_e32 v66, v70, v66
  1dec: s_mov_b64 exec, s[0:1]
  1df0: v_cmp_eq_u32_e32 vcc, -1, v56
  1df4: v_mov_b32_e32 v73, v52
  1df8: s_xor_b64 s[0:1], vcc, -1
  1dfc: s_and_saveexec_b64 s[0:1], s[0:1]
  1e00: s_cbranch_execz 12                                   ; -> L_1e34
  1e04: s_load_dwordx8 s[16:23], s[72:73], 64
  1e0c: s_waitcnt lgkmcnt(0)
  1e10: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1e1c: s_waitcnt vmcnt(0)
  1e20: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  1e28: v_cmp_le_f32_e32 vcc, 0, v68
  1e2c: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_1e34:
  1e34: s_mov_b64 exec, s[2:3]
  1e38: v_mov_b32_e32 v68, v61
  1e3c: v_mov_b32_e32 v70, v59
  1e40: v_mov_b32_e32 v72, v58
L_1e44:
  1e44: s_mov_b64 exec, s[42:43]
L_1e48:
  1e48: s_andn2_b64 exec, s[40:41], exec
  1e4c: s_cbranch_execz 0x246                                ; -> L_2768
  1e50: image_load v58, [v57,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1e5c: s_mov_b64 s[42:43], exec
  1e60: s_waitcnt vmcnt(0)
  1e64: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  1e6c: v_cmpx_eq_u32_e32 0, v58
  1e70: s_cbranch_execz 0x162                                ; -> L_23fc
  1e74: s_nop 0
  1e78: s_nop 0
  1e7c: s_nop 0
  1e80: image_load v[58:60], [v57,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1e8c: s_waitcnt vmcnt(0)
  1e90: v_cmp_lg_f32_e32 vcc, 0, v58
  1e94: v_cmp_lg_f32_e64 s[0:1], 0, v59
  1e9c: v_cmp_lg_f32_e64 s[2:3], 0, v60
  1ea4: s_or_b64 s[0:1], vcc, s[0:1]
  1ea8: s_or_b64 s[0:1], s[2:3], s[0:1]
  1eac: s_and_saveexec_b64 s[44:45], s[0:1]
  1eb0: s_cbranch_execz 0x76                                 ; -> L_208c
  1eb4: s_buffer_load_dword s2, s[48:51], null
  1ebc: v_cmp_eq_u32_e32 vcc, -1, v56
  1ec0: v_mov_b32_e32 v72, v55
  1ec4: v_mov_b32_e32 v70, v54
  1ec8: v_mov_b32_e32 v68, v53
  1ecc: s_xor_b64 s[0:1], vcc, -1
  1ed0: v_cmp_eq_u32_e32 vcc, 0, v6
  1ed4: s_or_b64 s[0:1], s[0:1], vcc
  1ed8: s_waitcnt lgkmcnt(0)
  1edc: v_mul_legacy_f32_e32 v59, s2, v59
  1ee0: v_mul_legacy_f32_e32 v58, s2, v58
  1ee4: v_mul_legacy_f32_e32 v60, s2, v60
  1ee8: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  1ef0: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  1ef8: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  1f00: v_fma_f32 v61, v61, v96, 1.0
  1f08: v_rcp_f32_e32 v61, v61
  1f0c: v_mul_legacy_f32_e32 v73, v58, v61
  1f10: v_mul_legacy_f32_e32 v75, v59, v61
  1f14: v_mul_legacy_f32_e32 v76, v60, v61
  1f18: s_and_saveexec_b64 s[0:1], s[0:1]
  1f1c: v_cmp_eq_u32_e32 vcc, -1, v56
  1f20: v_add_f32_e32 v59, v73, v55
  1f24: v_add_f32_e32 v60, v75, v54
  1f28: v_add_f32_e32 v61, v76, v53
  1f2c: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  1f34: v_rcp_f32_e32 v58, v58
  1f38: v_mul_legacy_f32_e32 v72, v59, v58
  1f3c: v_mul_legacy_f32_e32 v70, v60, v58
  1f40: v_mul_legacy_f32_e32 v68, v61, v58
  1f44: s_mov_b64 exec, s[0:1]
  1f48: v_cmp_eq_u32_e64 s[0:1], -1, v56
  1f50: v_cmp_eq_u32_e32 vcc, 0, v7
  1f54: v_mov_b32_e32 v61, v68
  1f58: v_mov_b32_e32 v59, v70
  1f5c: v_mov_b32_e32 v58, v72
  1f60: v_mov_b32_e32 v64, v55
  1f64: v_mov_b32_e32 v62, v54
  1f68: v_mov_b32_e32 v60, v53
  1f6c: s_xor_b64 s[0:1], s[0:1], -1
  1f70: s_or_b64 s[0:1], s[0:1], vcc
  1f74: s_and_saveexec_b64 s[0:1], s[0:1]
  1f78: v_cmp_eq_u32_e32 vcc, -1, v56
  1f7c: v_add_f32_e32 v62, v73, v55
  1f80: v_add_f32_e32 v63, v75, v54
  1f84: v_add_f32_e32 v65, v76, v53
  1f88: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  1f90: v_rcp_f32_e32 v60, v60
  1f94: v_mul_legacy_f32_e32 v64, v62, v60
  1f98: v_mul_legacy_f32_e32 v62, v63, v60
  1f9c: v_mul_legacy_f32_e32 v60, v65, v60
  1fa0: s_mov_b64 exec, s[0:1]
  1fa4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  1fac: v_cmp_eq_u32_e32 vcc, 0, v8
  1fb0: v_mov_b32_e32 v67, v55
  1fb4: v_mov_b32_e32 v65, v54
  1fb8: v_mov_b32_e32 v63, v53
  1fbc: s_xor_b64 s[0:1], s[0:1], -1
  1fc0: s_or_b64 s[0:1], s[0:1], vcc
  1fc4: s_and_saveexec_b64 s[0:1], s[0:1]
  1fc8: v_cmp_eq_u32_e32 vcc, -1, v56
  1fcc: v_add_f32_e32 v65, v73, v55
  1fd0: v_add_f32_e32 v66, v75, v54
  1fd4: v_add_f32_e32 v69, v76, v53
  1fd8: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  1fe0: v_rcp_f32_e32 v63, v63
  1fe4: v_mul_legacy_f32_e32 v67, v65, v63
  1fe8: v_mul_legacy_f32_e32 v65, v66, v63
  1fec: v_mul_legacy_f32_e32 v63, v69, v63
  1ff0: s_mov_b64 exec, s[0:1]
  1ff4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  1ffc: v_cmp_eq_u32_e32 vcc, 0, v9
  2000: v_mov_b32_e32 v71, v55
  2004: v_mov_b32_e32 v69, v54
  2008: v_mov_b32_e32 v66, v53
  200c: s_xor_b64 s[0:1], s[0:1], -1
  2010: s_or_b64 s[0:1], s[0:1], vcc
  2014: s_and_saveexec_b64 s[0:1], s[0:1]
  2018: v_cmp_eq_u32_e32 vcc, -1, v56
  201c: v_add_f32_e32 v69, v73, v55
  2020: v_add_f32_e32 v73, v75, v54
  2024: v_add_f32_e32 v75, v76, v53
  2028: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  2030: v_rcp_f32_e32 v66, v66
  2034: v_mul_legacy_f32_e32 v71, v69, v66
  2038: v_mul_legacy_f32_e32 v69, v73, v66
  203c: v_mul_legacy_f32_e32 v66, v75, v66
  2040: s_mov_b64 exec, s[0:1]
  2044: v_cmp_eq_u32_e32 vcc, -1, v56
  2048: v_mov_b32_e32 v73, v52
  204c: s_xor_b64 s[0:1], vcc, -1
  2050: s_and_saveexec_b64 s[0:1], s[0:1]
  2054: s_cbranch_execz 12                                   ; -> L_2088
  2058: s_load_dwordx8 s[16:23], s[72:73], 64
  2060: s_waitcnt lgkmcnt(0)
  2064: image_load v73, [v57,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2070: s_waitcnt vmcnt(0)
  2074: v_min_f32_e32 v74, 0x461c4000, v73                   ; 0x461c4000=10000f
  207c: v_cmp_le_f32_e32 vcc, 0, v73
  2080: v_cndmask_b32_e32 v73, 0x461c4000, v74, vcc          ; 0x461c4000=10000f
L_2088:
  2088: s_mov_b64 exec, s[0:1]
L_208c:
  208c: s_andn2_b64 exec, s[44:45], exec
  2090: s_cbranch_execz 0xd9                                 ; -> L_23f8
  2094: v_add_nc_u32_e32 v74, -1, v11
  2098: v_mov_b32_e32 v73, v52
  209c: v_mov_b32_e32 v58, v55
  20a0: v_mov_b32_e32 v59, v54
  20a4: v_mov_b32_e32 v61, v53
  20a8: v_or_b32_e32 v75, v74, v10
  20ac: v_mov_b32_e32 v66, v53
  20b0: v_mov_b32_e32 v63, v53
  20b4: v_mov_b32_e32 v60, v53
  20b8: v_mov_b32_e32 v68, v53
  20bc: v_mov_b32_e32 v69, v54
  20c0: v_mov_b32_e32 v65, v54
  20c4: v_mov_b32_e32 v62, v54
  20c8: v_mov_b32_e32 v70, v54
  20cc: v_mov_b32_e32 v71, v55
  20d0: v_mov_b32_e32 v67, v55
  20d4: v_mov_b32_e32 v64, v55
  20d8: v_mov_b32_e32 v72, v55
  20dc: s_mov_b64 s[46:47], exec
  20e0: v_cmpx_lt_i32_e32 -1, v75
  20e4: s_cbranch_execz 0xc4                                 ; -> L_23f8
  20e8: v_cvt_f32_i32_e32 v58, v10
  20ec: v_cvt_f32_i32_e32 v59, v74
  20f0: v_mov_b32_e32 v73, v52
  20f4: v_mov_b32_e32 v61, v53
  20f8: v_mov_b32_e32 v66, v53
  20fc: v_cmp_gt_f32_e32 vcc, s92, v58
  2100: v_cmp_gt_f32_e64 s[0:1], s93, v59
  2108: v_mov_b32_e32 v58, v55
  210c: v_mov_b32_e32 v59, v54
  2110: v_mov_b32_e32 v63, v53
  2114: v_mov_b32_e32 v60, v53
  2118: v_mov_b32_e32 v68, v53
  211c: v_mov_b32_e32 v69, v54
  2120: v_mov_b32_e32 v65, v54
  2124: v_mov_b32_e32 v62, v54
  2128: v_mov_b32_e32 v70, v54
  212c: v_mov_b32_e32 v71, v55
  2130: v_mov_b32_e32 v67, v55
  2134: v_mov_b32_e32 v64, v55
  2138: v_mov_b32_e32 v72, v55
  213c: s_and_b64 s[0:1], vcc, s[0:1]
  2140: s_and_saveexec_b64 s[60:61], s[0:1]
  2144: s_cbranch_execz 0xac                                 ; -> L_23f8
  2148: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2154: v_mov_b32_e32 v73, v52
  2158: v_mov_b32_e32 v58, v55
  215c: v_mov_b32_e32 v59, v54
  2160: v_mov_b32_e32 v61, v53
  2164: v_mov_b32_e32 v66, v53
  2168: v_mov_b32_e32 v63, v53
  216c: v_mov_b32_e32 v60, v53
  2170: v_mov_b32_e32 v68, v53
  2174: v_mov_b32_e32 v69, v54
  2178: v_mov_b32_e32 v65, v54
  217c: v_mov_b32_e32 v62, v54
  2180: v_mov_b32_e32 v70, v54
  2184: v_mov_b32_e32 v71, v55
  2188: v_mov_b32_e32 v67, v55
  218c: v_mov_b32_e32 v72, v55
  2190: s_mov_b64 s[74:75], exec
  2194: s_waitcnt vmcnt(0)
  2198: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  21a0: v_mov_b32_e32 v64, v55
  21a4: v_cmpx_eq_u32_e32 0, v75
  21a8: s_cbranch_execz 0x93                                 ; -> L_23f8
  21ac: s_nop 0
  21b0: s_nop 0
  21b4: s_nop 0
  21b8: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  21c4: v_mov_b32_e32 v73, v52
  21c8: v_mov_b32_e32 v58, v55
  21cc: v_mov_b32_e32 v59, v54
  21d0: v_mov_b32_e32 v61, v53
  21d4: v_mov_b32_e32 v66, v53
  21d8: v_mov_b32_e32 v63, v53
  21dc: v_mov_b32_e32 v60, v53
  21e0: v_mov_b32_e32 v69, v54
  21e4: v_mov_b32_e32 v65, v54
  21e8: v_mov_b32_e32 v62, v54
  21ec: v_mov_b32_e32 v71, v55
  21f0: v_mov_b32_e32 v67, v55
  21f4: v_mov_b32_e32 v64, v55
  21f8: s_waitcnt vmcnt(0)
  21fc: v_cmp_lg_f32_e32 vcc, 0, v75
  2200: v_cmp_lg_f32_e64 s[0:1], 0, v76
  2208: v_cmp_lg_f32_e64 s[2:3], 0, v77
  2210: s_or_b64 s[0:1], vcc, s[0:1]
  2214: s_or_b64 s[0:1], s[2:3], s[0:1]
  2218: s_and_saveexec_b64 s[2:3], s[0:1]
  221c: s_cbranch_execz 0x72                                 ; -> L_23e8
  2220: s_buffer_load_dword s16, s[48:51], null
  2228: v_cmp_eq_u32_e32 vcc, -1, v56
  222c: s_xor_b64 s[0:1], vcc, -1
  2230: v_cmp_eq_u32_e32 vcc, 0, v6
  2234: s_or_b64 s[0:1], s[0:1], vcc
  2238: s_waitcnt lgkmcnt(0)
  223c: v_mul_legacy_f32_e32 v58, s16, v76
  2240: v_mul_legacy_f32_e32 v60, s16, v75
  2244: v_mul_legacy_f32_e32 v61, s16, v77
  2248: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  2250: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  2258: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  2260: v_fma_f32 v59, v59, v96, 1.0
  2268: v_rcp_f32_e32 v59, v59
  226c: v_mul_legacy_f32_e32 v70, v58, v59
  2270: v_mul_legacy_f32_e32 v72, v61, v59
  2274: v_mul_legacy_f32_e32 v68, v60, v59
  2278: v_mov_b32_e32 v58, v55
  227c: v_mov_b32_e32 v59, v54
  2280: v_mov_b32_e32 v61, v53
  2284: s_and_saveexec_b64 s[0:1], s[0:1]
  2288: v_cmp_eq_u32_e32 vcc, -1, v56
  228c: v_add_f32_e32 v59, v70, v54
  2290: v_add_f32_e32 v61, v72, v53
  2294: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  229c: v_rcp_f32_e32 v60, v58
  22a0: v_add_f32_e32 v58, v68, v55
  22a4: v_mul_legacy_f32_e32 v58, v58, v60
  22a8: v_mul_legacy_f32_e32 v59, v59, v60
  22ac: v_mul_legacy_f32_e32 v61, v61, v60
  22b0: s_mov_b64 exec, s[0:1]
  22b4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  22bc: v_cmp_eq_u32_e32 vcc, 0, v7
  22c0: v_mov_b32_e32 v64, v55
  22c4: v_mov_b32_e32 v62, v54
  22c8: v_mov_b32_e32 v60, v53
  22cc: s_xor_b64 s[0:1], s[0:1], -1
  22d0: s_or_b64 s[0:1], s[0:1], vcc
  22d4: s_and_saveexec_b64 s[0:1], s[0:1]
  22d8: v_cmp_eq_u32_e32 vcc, -1, v56
  22dc: v_add_f32_e32 v62, v68, v55
  22e0: v_add_f32_e32 v63, v70, v54
  22e4: v_add_f32_e32 v65, v72, v53
  22e8: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  22f0: v_rcp_f32_e32 v60, v60
  22f4: v_mul_legacy_f32_e32 v64, v62, v60
  22f8: v_mul_legacy_f32_e32 v62, v63, v60
  22fc: v_mul_legacy_f32_e32 v60, v65, v60
  2300: s_mov_b64 exec, s[0:1]
  2304: v_cmp_eq_u32_e64 s[0:1], -1, v56
  230c: v_cmp_eq_u32_e32 vcc, 0, v8
  2310: v_mov_b32_e32 v67, v55
  2314: v_mov_b32_e32 v65, v54
  2318: v_mov_b32_e32 v63, v53
  231c: s_xor_b64 s[0:1], s[0:1], -1
  2320: s_or_b64 s[0:1], s[0:1], vcc
  2324: s_and_saveexec_b64 s[0:1], s[0:1]
  2328: v_cmp_eq_u32_e32 vcc, -1, v56
  232c: v_add_f32_e32 v65, v68, v55
  2330: v_add_f32_e32 v66, v70, v54
  2334: v_add_f32_e32 v69, v72, v53
  2338: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  2340: v_rcp_f32_e32 v63, v63
  2344: v_mul_legacy_f32_e32 v67, v65, v63
  2348: v_mul_legacy_f32_e32 v65, v66, v63
  234c: v_mul_legacy_f32_e32 v63, v69, v63
  2350: s_mov_b64 exec, s[0:1]
  2354: v_cmp_eq_u32_e64 s[0:1], -1, v56
  235c: v_cmp_eq_u32_e32 vcc, 0, v9
  2360: v_mov_b32_e32 v71, v55
  2364: v_mov_b32_e32 v69, v54
  2368: v_mov_b32_e32 v66, v53
  236c: s_xor_b64 s[0:1], s[0:1], -1
  2370: s_or_b64 s[0:1], s[0:1], vcc
  2374: s_and_saveexec_b64 s[0:1], s[0:1]
  2378: v_cmp_eq_u32_e32 vcc, -1, v56
  237c: v_add_f32_e32 v69, v70, v54
  2380: v_add_f32_e32 v68, v68, v55
  2384: v_add_f32_e32 v70, v72, v53
  2388: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  2390: v_rcp_f32_e32 v66, v66
  2394: v_mul_legacy_f32_e32 v71, v68, v66
  2398: v_mul_legacy_f32_e32 v69, v69, v66
  239c: v_mul_legacy_f32_e32 v66, v70, v66
  23a0: s_mov_b64 exec, s[0:1]
  23a4: v_cmp_eq_u32_e32 vcc, -1, v56
  23a8: v_mov_b32_e32 v73, v52
  23ac: s_xor_b64 s[0:1], vcc, -1
  23b0: s_and_saveexec_b64 s[0:1], s[0:1]
  23b4: s_cbranch_execz 12                                   ; -> L_23e8
  23b8: s_load_dwordx8 s[16:23], s[72:73], 64
  23c0: s_waitcnt lgkmcnt(0)
  23c4: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  23d0: s_waitcnt vmcnt(0)
  23d4: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  23dc: v_cmp_le_f32_e32 vcc, 0, v68
  23e0: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_23e8:
  23e8: s_mov_b64 exec, s[2:3]
  23ec: v_mov_b32_e32 v68, v61
  23f0: v_mov_b32_e32 v70, v59
  23f4: v_mov_b32_e32 v72, v58
L_23f8:
  23f8: s_mov_b64 exec, s[44:45]
L_23fc:
  23fc: s_andn2_b64 exec, s[42:43], exec
  2400: s_cbranch_execz 0xd9                                 ; -> L_2768
  2404: v_add_nc_u32_e32 v74, -1, v11
  2408: v_mov_b32_e32 v73, v52
  240c: v_mov_b32_e32 v58, v55
  2410: v_mov_b32_e32 v59, v54
  2414: v_mov_b32_e32 v61, v53
  2418: v_or_b32_e32 v75, v74, v10
  241c: v_mov_b32_e32 v66, v53
  2420: v_mov_b32_e32 v63, v53
  2424: v_mov_b32_e32 v60, v53
  2428: v_mov_b32_e32 v68, v53
  242c: v_mov_b32_e32 v69, v54
  2430: v_mov_b32_e32 v65, v54
  2434: v_mov_b32_e32 v62, v54
  2438: v_mov_b32_e32 v70, v54
  243c: v_mov_b32_e32 v71, v55
  2440: v_mov_b32_e32 v67, v55
  2444: v_mov_b32_e32 v64, v55
  2448: v_mov_b32_e32 v72, v55
  244c: s_mov_b64 s[44:45], exec
  2450: v_cmpx_lt_i32_e32 -1, v75
  2454: s_cbranch_execz 0xc4                                 ; -> L_2768
  2458: v_cvt_f32_i32_e32 v58, v10
  245c: v_cvt_f32_i32_e32 v59, v74
  2460: v_mov_b32_e32 v73, v52
  2464: v_mov_b32_e32 v61, v53
  2468: v_mov_b32_e32 v66, v53
  246c: v_cmp_gt_f32_e32 vcc, s92, v58
  2470: v_cmp_gt_f32_e64 s[0:1], s93, v59
  2478: v_mov_b32_e32 v58, v55
  247c: v_mov_b32_e32 v59, v54
  2480: v_mov_b32_e32 v63, v53
  2484: v_mov_b32_e32 v60, v53
  2488: v_mov_b32_e32 v68, v53
  248c: v_mov_b32_e32 v69, v54
  2490: v_mov_b32_e32 v65, v54
  2494: v_mov_b32_e32 v62, v54
  2498: v_mov_b32_e32 v70, v54
  249c: v_mov_b32_e32 v71, v55
  24a0: v_mov_b32_e32 v67, v55
  24a4: v_mov_b32_e32 v64, v55
  24a8: v_mov_b32_e32 v72, v55
  24ac: s_and_b64 s[0:1], vcc, s[0:1]
  24b0: s_and_saveexec_b64 s[46:47], s[0:1]
  24b4: s_cbranch_execz 0xac                                 ; -> L_2768
  24b8: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  24c4: v_mov_b32_e32 v73, v52
  24c8: v_mov_b32_e32 v58, v55
  24cc: v_mov_b32_e32 v59, v54
  24d0: v_mov_b32_e32 v61, v53
  24d4: v_mov_b32_e32 v66, v53
  24d8: v_mov_b32_e32 v63, v53
  24dc: v_mov_b32_e32 v60, v53
  24e0: v_mov_b32_e32 v68, v53
  24e4: v_mov_b32_e32 v69, v54
  24e8: v_mov_b32_e32 v65, v54
  24ec: v_mov_b32_e32 v62, v54
  24f0: v_mov_b32_e32 v70, v54
  24f4: v_mov_b32_e32 v71, v55
  24f8: v_mov_b32_e32 v67, v55
  24fc: v_mov_b32_e32 v72, v55
  2500: s_mov_b64 s[60:61], exec
  2504: s_waitcnt vmcnt(0)
  2508: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  2510: v_mov_b32_e32 v64, v55
  2514: v_cmpx_eq_u32_e32 0, v75
  2518: s_cbranch_execz 0x93                                 ; -> L_2768
  251c: s_nop 0
  2520: s_nop 0
  2524: s_nop 0
  2528: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  2534: v_mov_b32_e32 v73, v52
  2538: v_mov_b32_e32 v58, v55
  253c: v_mov_b32_e32 v59, v54
  2540: v_mov_b32_e32 v61, v53
  2544: v_mov_b32_e32 v66, v53
  2548: v_mov_b32_e32 v63, v53
  254c: v_mov_b32_e32 v60, v53
  2550: v_mov_b32_e32 v69, v54
  2554: v_mov_b32_e32 v65, v54
  2558: v_mov_b32_e32 v62, v54
  255c: v_mov_b32_e32 v71, v55
  2560: v_mov_b32_e32 v67, v55
  2564: v_mov_b32_e32 v64, v55
  2568: s_waitcnt vmcnt(0)
  256c: v_cmp_lg_f32_e32 vcc, 0, v75
  2570: v_cmp_lg_f32_e64 s[0:1], 0, v76
  2578: v_cmp_lg_f32_e64 s[2:3], 0, v77
  2580: s_or_b64 s[0:1], vcc, s[0:1]
  2584: s_or_b64 s[0:1], s[2:3], s[0:1]
  2588: s_and_saveexec_b64 s[2:3], s[0:1]
  258c: s_cbranch_execz 0x72                                 ; -> L_2758
  2590: s_buffer_load_dword s16, s[48:51], null
  2598: v_cmp_eq_u32_e32 vcc, -1, v56
  259c: s_xor_b64 s[0:1], vcc, -1
  25a0: v_cmp_eq_u32_e32 vcc, 0, v6
  25a4: s_or_b64 s[0:1], s[0:1], vcc
  25a8: s_waitcnt lgkmcnt(0)
  25ac: v_mul_legacy_f32_e32 v58, s16, v76
  25b0: v_mul_legacy_f32_e32 v60, s16, v75
  25b4: v_mul_legacy_f32_e32 v61, s16, v77
  25b8: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  25c0: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  25c8: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  25d0: v_fma_f32 v59, v59, v96, 1.0
  25d8: v_rcp_f32_e32 v59, v59
  25dc: v_mul_legacy_f32_e32 v70, v58, v59
  25e0: v_mul_legacy_f32_e32 v72, v61, v59
  25e4: v_mul_legacy_f32_e32 v68, v60, v59
  25e8: v_mov_b32_e32 v58, v55
  25ec: v_mov_b32_e32 v59, v54
  25f0: v_mov_b32_e32 v61, v53
  25f4: s_and_saveexec_b64 s[0:1], s[0:1]
  25f8: v_cmp_eq_u32_e32 vcc, -1, v56
  25fc: v_add_f32_e32 v59, v70, v54
  2600: v_add_f32_e32 v61, v72, v53
  2604: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  260c: v_rcp_f32_e32 v60, v58
  2610: v_add_f32_e32 v58, v68, v55
  2614: v_mul_legacy_f32_e32 v58, v58, v60
  2618: v_mul_legacy_f32_e32 v59, v59, v60
  261c: v_mul_legacy_f32_e32 v61, v61, v60
  2620: s_mov_b64 exec, s[0:1]
  2624: v_cmp_eq_u32_e64 s[0:1], -1, v56
  262c: v_cmp_eq_u32_e32 vcc, 0, v7
  2630: v_mov_b32_e32 v64, v55
  2634: v_mov_b32_e32 v62, v54
  2638: v_mov_b32_e32 v60, v53
  263c: s_xor_b64 s[0:1], s[0:1], -1
  2640: s_or_b64 s[0:1], s[0:1], vcc
  2644: s_and_saveexec_b64 s[0:1], s[0:1]
  2648: v_cmp_eq_u32_e32 vcc, -1, v56
  264c: v_add_f32_e32 v62, v68, v55
  2650: v_add_f32_e32 v63, v70, v54
  2654: v_add_f32_e32 v65, v72, v53
  2658: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  2660: v_rcp_f32_e32 v60, v60
  2664: v_mul_legacy_f32_e32 v64, v62, v60
  2668: v_mul_legacy_f32_e32 v62, v63, v60
  266c: v_mul_legacy_f32_e32 v60, v65, v60
  2670: s_mov_b64 exec, s[0:1]
  2674: v_cmp_eq_u32_e64 s[0:1], -1, v56
  267c: v_cmp_eq_u32_e32 vcc, 0, v8
  2680: v_mov_b32_e32 v67, v55
  2684: v_mov_b32_e32 v65, v54
  2688: v_mov_b32_e32 v63, v53
  268c: s_xor_b64 s[0:1], s[0:1], -1
  2690: s_or_b64 s[0:1], s[0:1], vcc
  2694: s_and_saveexec_b64 s[0:1], s[0:1]
  2698: v_cmp_eq_u32_e32 vcc, -1, v56
  269c: v_add_f32_e32 v65, v68, v55
  26a0: v_add_f32_e32 v66, v70, v54
  26a4: v_add_f32_e32 v69, v72, v53
  26a8: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  26b0: v_rcp_f32_e32 v63, v63
  26b4: v_mul_legacy_f32_e32 v67, v65, v63
  26b8: v_mul_legacy_f32_e32 v65, v66, v63
  26bc: v_mul_legacy_f32_e32 v63, v69, v63
  26c0: s_mov_b64 exec, s[0:1]
  26c4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  26cc: v_cmp_eq_u32_e32 vcc, 0, v9
  26d0: v_mov_b32_e32 v71, v55
  26d4: v_mov_b32_e32 v69, v54
  26d8: v_mov_b32_e32 v66, v53
  26dc: s_xor_b64 s[0:1], s[0:1], -1
  26e0: s_or_b64 s[0:1], s[0:1], vcc
  26e4: s_and_saveexec_b64 s[0:1], s[0:1]
  26e8: v_cmp_eq_u32_e32 vcc, -1, v56
  26ec: v_add_f32_e32 v69, v70, v54
  26f0: v_add_f32_e32 v68, v68, v55
  26f4: v_add_f32_e32 v70, v72, v53
  26f8: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  2700: v_rcp_f32_e32 v66, v66
  2704: v_mul_legacy_f32_e32 v71, v68, v66
  2708: v_mul_legacy_f32_e32 v69, v69, v66
  270c: v_mul_legacy_f32_e32 v66, v70, v66
  2710: s_mov_b64 exec, s[0:1]
  2714: v_cmp_eq_u32_e32 vcc, -1, v56
  2718: v_mov_b32_e32 v73, v52
  271c: s_xor_b64 s[0:1], vcc, -1
  2720: s_and_saveexec_b64 s[0:1], s[0:1]
  2724: s_cbranch_execz 12                                   ; -> L_2758
  2728: s_load_dwordx8 s[16:23], s[72:73], 64
  2730: s_waitcnt lgkmcnt(0)
  2734: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2740: s_waitcnt vmcnt(0)
  2744: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  274c: v_cmp_le_f32_e32 vcc, 0, v68
  2750: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_2758:
  2758: s_mov_b64 exec, s[2:3]
  275c: v_mov_b32_e32 v68, v61
  2760: v_mov_b32_e32 v70, v59
  2764: v_mov_b32_e32 v72, v58
L_2768:
  2768: s_mov_b64 exec, s[38:39]
L_276c:
  276c: s_andn2_b64 exec, s[36:37], exec
  2770: s_cbranch_execz 0x89f                                ; -> L_49f0
  2774: image_load v58, [v75,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2780: s_mov_b64 s[38:39], exec
  2784: s_waitcnt vmcnt(0)
  2788: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  2790: v_cmpx_eq_u32_e32 0, v58
  2794: s_cbranch_execz 0x493                                ; -> L_39e4
  2798: s_nop 0
  279c: s_nop 0
  27a0: s_nop 0
  27a4: image_load v[58:60], [v75,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  27b0: s_waitcnt vmcnt(0)
  27b4: v_cmp_lg_f32_e32 vcc, 0, v58
  27b8: v_cmp_lg_f32_e64 s[0:1], 0, v59
  27c0: v_cmp_lg_f32_e64 s[2:3], 0, v60
  27c8: s_or_b64 s[0:1], vcc, s[0:1]
  27cc: s_or_b64 s[0:1], s[2:3], s[0:1]
  27d0: s_and_saveexec_b64 s[40:41], s[0:1]
  27d4: s_cbranch_execz 0x76                                 ; -> L_29b0
  27d8: s_buffer_load_dword s2, s[48:51], null
  27e0: v_cmp_eq_u32_e32 vcc, -1, v56
  27e4: v_mov_b32_e32 v72, v55
  27e8: v_mov_b32_e32 v70, v54
  27ec: v_mov_b32_e32 v68, v53
  27f0: s_xor_b64 s[0:1], vcc, -1
  27f4: v_cmp_eq_u32_e32 vcc, 0, v6
  27f8: s_or_b64 s[0:1], s[0:1], vcc
  27fc: s_waitcnt lgkmcnt(0)
  2800: v_mul_legacy_f32_e32 v59, s2, v59
  2804: v_mul_legacy_f32_e32 v58, s2, v58
  2808: v_mul_legacy_f32_e32 v60, s2, v60
  280c: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  2814: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  281c: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  2824: v_fma_f32 v61, v61, v96, 1.0
  282c: v_rcp_f32_e32 v61, v61
  2830: v_mul_legacy_f32_e32 v73, v58, v61
  2834: v_mul_legacy_f32_e32 v76, v59, v61
  2838: v_mul_legacy_f32_e32 v77, v60, v61
  283c: s_and_saveexec_b64 s[0:1], s[0:1]
  2840: v_cmp_eq_u32_e32 vcc, -1, v56
  2844: v_add_f32_e32 v59, v73, v55
  2848: v_add_f32_e32 v60, v76, v54
  284c: v_add_f32_e32 v61, v77, v53
  2850: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  2858: v_rcp_f32_e32 v58, v58
  285c: v_mul_legacy_f32_e32 v72, v59, v58
  2860: v_mul_legacy_f32_e32 v70, v60, v58
  2864: v_mul_legacy_f32_e32 v68, v61, v58
  2868: s_mov_b64 exec, s[0:1]
  286c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  2874: v_cmp_eq_u32_e32 vcc, 0, v7
  2878: v_mov_b32_e32 v61, v68
  287c: v_mov_b32_e32 v59, v70
  2880: v_mov_b32_e32 v58, v72
  2884: v_mov_b32_e32 v64, v55
  2888: v_mov_b32_e32 v62, v54
  288c: v_mov_b32_e32 v60, v53
  2890: s_xor_b64 s[0:1], s[0:1], -1
  2894: s_or_b64 s[0:1], s[0:1], vcc
  2898: s_and_saveexec_b64 s[0:1], s[0:1]
  289c: v_cmp_eq_u32_e32 vcc, -1, v56
  28a0: v_add_f32_e32 v62, v73, v55
  28a4: v_add_f32_e32 v63, v76, v54
  28a8: v_add_f32_e32 v65, v77, v53
  28ac: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  28b4: v_rcp_f32_e32 v60, v60
  28b8: v_mul_legacy_f32_e32 v64, v62, v60
  28bc: v_mul_legacy_f32_e32 v62, v63, v60
  28c0: v_mul_legacy_f32_e32 v60, v65, v60
  28c4: s_mov_b64 exec, s[0:1]
  28c8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  28d0: v_cmp_eq_u32_e32 vcc, 0, v8
  28d4: v_mov_b32_e32 v67, v55
  28d8: v_mov_b32_e32 v65, v54
  28dc: v_mov_b32_e32 v63, v53
  28e0: s_xor_b64 s[0:1], s[0:1], -1
  28e4: s_or_b64 s[0:1], s[0:1], vcc
  28e8: s_and_saveexec_b64 s[0:1], s[0:1]
  28ec: v_cmp_eq_u32_e32 vcc, -1, v56
  28f0: v_add_f32_e32 v65, v73, v55
  28f4: v_add_f32_e32 v66, v76, v54
  28f8: v_add_f32_e32 v69, v77, v53
  28fc: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  2904: v_rcp_f32_e32 v63, v63
  2908: v_mul_legacy_f32_e32 v67, v65, v63
  290c: v_mul_legacy_f32_e32 v65, v66, v63
  2910: v_mul_legacy_f32_e32 v63, v69, v63
  2914: s_mov_b64 exec, s[0:1]
  2918: v_cmp_eq_u32_e64 s[0:1], -1, v56
  2920: v_cmp_eq_u32_e32 vcc, 0, v9
  2924: v_mov_b32_e32 v71, v55
  2928: v_mov_b32_e32 v69, v54
  292c: v_mov_b32_e32 v66, v53
  2930: s_xor_b64 s[0:1], s[0:1], -1
  2934: s_or_b64 s[0:1], s[0:1], vcc
  2938: s_and_saveexec_b64 s[0:1], s[0:1]
  293c: v_cmp_eq_u32_e32 vcc, -1, v56
  2940: v_add_f32_e32 v69, v73, v55
  2944: v_add_f32_e32 v73, v76, v54
  2948: v_add_f32_e32 v76, v77, v53
  294c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  2954: v_rcp_f32_e32 v66, v66
  2958: v_mul_legacy_f32_e32 v71, v69, v66
  295c: v_mul_legacy_f32_e32 v69, v73, v66
  2960: v_mul_legacy_f32_e32 v66, v76, v66
  2964: s_mov_b64 exec, s[0:1]
  2968: v_cmp_eq_u32_e32 vcc, -1, v56
  296c: v_mov_b32_e32 v73, v52
  2970: s_xor_b64 s[0:1], vcc, -1
  2974: s_and_saveexec_b64 s[0:1], s[0:1]
  2978: s_cbranch_execz 12                                   ; -> L_29ac
  297c: s_load_dwordx8 s[16:23], s[72:73], 64
  2984: s_waitcnt lgkmcnt(0)
  2988: image_load v73, [v75,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2994: s_waitcnt vmcnt(0)
  2998: v_min_f32_e32 v75, 0x461c4000, v73                   ; 0x461c4000=10000f
  29a0: v_cmp_le_f32_e32 vcc, 0, v73
  29a4: v_cndmask_b32_e32 v73, 0x461c4000, v75, vcc          ; 0x461c4000=10000f
L_29ac:
  29ac: s_mov_b64 exec, s[0:1]
L_29b0:
  29b0: s_andn2_b64 exec, s[40:41], exec
  29b4: s_cbranch_execz 0x40a                                ; -> L_39e0
  29b8: v_or_b32_e32 v58, v74, v57
  29bc: s_mov_b64 s[42:43], exec
  29c0: v_cmpx_gt_i32_e32 0, v58
  29c4: s_cbranch_execz 0xda                                 ; -> L_2d30
  29c8: v_add_nc_u32_e32 v75, -1, v11
  29cc: v_mov_b32_e32 v73, v52
  29d0: v_mov_b32_e32 v58, v55
  29d4: v_mov_b32_e32 v59, v54
  29d8: v_mov_b32_e32 v61, v53
  29dc: v_or_b32_e32 v76, v75, v10
  29e0: v_mov_b32_e32 v66, v53
  29e4: v_mov_b32_e32 v63, v53
  29e8: v_mov_b32_e32 v60, v53
  29ec: v_mov_b32_e32 v68, v53
  29f0: v_mov_b32_e32 v69, v54
  29f4: v_mov_b32_e32 v65, v54
  29f8: v_mov_b32_e32 v62, v54
  29fc: v_mov_b32_e32 v70, v54
  2a00: v_mov_b32_e32 v71, v55
  2a04: v_mov_b32_e32 v67, v55
  2a08: v_mov_b32_e32 v64, v55
  2a0c: v_mov_b32_e32 v72, v55
  2a10: s_mov_b64 s[44:45], exec
  2a14: v_cmpx_lt_i32_e32 -1, v76
  2a18: s_cbranch_execz 0xc4                                 ; -> L_2d2c
  2a1c: v_cvt_f32_i32_e32 v58, v10
  2a20: v_cvt_f32_i32_e32 v59, v75
  2a24: v_mov_b32_e32 v73, v52
  2a28: v_mov_b32_e32 v61, v53
  2a2c: v_mov_b32_e32 v66, v53
  2a30: v_cmp_gt_f32_e32 vcc, s92, v58
  2a34: v_cmp_gt_f32_e64 s[0:1], s93, v59
  2a3c: v_mov_b32_e32 v58, v55
  2a40: v_mov_b32_e32 v59, v54
  2a44: v_mov_b32_e32 v63, v53
  2a48: v_mov_b32_e32 v60, v53
  2a4c: v_mov_b32_e32 v68, v53
  2a50: v_mov_b32_e32 v69, v54
  2a54: v_mov_b32_e32 v65, v54
  2a58: v_mov_b32_e32 v62, v54
  2a5c: v_mov_b32_e32 v70, v54
  2a60: v_mov_b32_e32 v71, v55
  2a64: v_mov_b32_e32 v67, v55
  2a68: v_mov_b32_e32 v64, v55
  2a6c: v_mov_b32_e32 v72, v55
  2a70: s_and_b64 s[0:1], vcc, s[0:1]
  2a74: s_and_saveexec_b64 s[46:47], s[0:1]
  2a78: s_cbranch_execz 0xac                                 ; -> L_2d2c
  2a7c: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2a88: v_mov_b32_e32 v73, v52
  2a8c: v_mov_b32_e32 v58, v55
  2a90: v_mov_b32_e32 v59, v54
  2a94: v_mov_b32_e32 v61, v53
  2a98: v_mov_b32_e32 v66, v53
  2a9c: v_mov_b32_e32 v63, v53
  2aa0: v_mov_b32_e32 v60, v53
  2aa4: v_mov_b32_e32 v68, v53
  2aa8: v_mov_b32_e32 v69, v54
  2aac: v_mov_b32_e32 v65, v54
  2ab0: v_mov_b32_e32 v62, v54
  2ab4: v_mov_b32_e32 v70, v54
  2ab8: v_mov_b32_e32 v71, v55
  2abc: v_mov_b32_e32 v67, v55
  2ac0: v_mov_b32_e32 v72, v55
  2ac4: s_mov_b64 s[60:61], exec
  2ac8: s_waitcnt vmcnt(0)
  2acc: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  2ad4: v_mov_b32_e32 v64, v55
  2ad8: v_cmpx_eq_u32_e32 0, v76
  2adc: s_cbranch_execz 0x93                                 ; -> L_2d2c
  2ae0: s_nop 0
  2ae4: s_nop 0
  2ae8: s_nop 0
  2aec: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  2af8: v_mov_b32_e32 v73, v52
  2afc: v_mov_b32_e32 v58, v55
  2b00: v_mov_b32_e32 v59, v54
  2b04: v_mov_b32_e32 v61, v53
  2b08: v_mov_b32_e32 v66, v53
  2b0c: v_mov_b32_e32 v63, v53
  2b10: v_mov_b32_e32 v60, v53
  2b14: v_mov_b32_e32 v69, v54
  2b18: v_mov_b32_e32 v65, v54
  2b1c: v_mov_b32_e32 v62, v54
  2b20: v_mov_b32_e32 v71, v55
  2b24: v_mov_b32_e32 v67, v55
  2b28: v_mov_b32_e32 v64, v55
  2b2c: s_waitcnt vmcnt(0)
  2b30: v_cmp_lg_f32_e32 vcc, 0, v76
  2b34: v_cmp_lg_f32_e64 s[0:1], 0, v77
  2b3c: v_cmp_lg_f32_e64 s[2:3], 0, v78
  2b44: s_or_b64 s[0:1], vcc, s[0:1]
  2b48: s_or_b64 s[0:1], s[2:3], s[0:1]
  2b4c: s_and_saveexec_b64 s[2:3], s[0:1]
  2b50: s_cbranch_execz 0x72                                 ; -> L_2d1c
  2b54: s_buffer_load_dword s16, s[48:51], null
  2b5c: v_cmp_eq_u32_e32 vcc, -1, v56
  2b60: s_xor_b64 s[0:1], vcc, -1
  2b64: v_cmp_eq_u32_e32 vcc, 0, v6
  2b68: s_or_b64 s[0:1], s[0:1], vcc
  2b6c: s_waitcnt lgkmcnt(0)
  2b70: v_mul_legacy_f32_e32 v58, s16, v77
  2b74: v_mul_legacy_f32_e32 v60, s16, v76
  2b78: v_mul_legacy_f32_e32 v61, s16, v78
  2b7c: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  2b84: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  2b8c: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  2b94: v_fma_f32 v59, v59, v96, 1.0
  2b9c: v_rcp_f32_e32 v59, v59
  2ba0: v_mul_legacy_f32_e32 v70, v58, v59
  2ba4: v_mul_legacy_f32_e32 v72, v61, v59
  2ba8: v_mul_legacy_f32_e32 v68, v60, v59
  2bac: v_mov_b32_e32 v58, v55
  2bb0: v_mov_b32_e32 v59, v54
  2bb4: v_mov_b32_e32 v61, v53
  2bb8: s_and_saveexec_b64 s[0:1], s[0:1]
  2bbc: v_cmp_eq_u32_e32 vcc, -1, v56
  2bc0: v_add_f32_e32 v59, v70, v54
  2bc4: v_add_f32_e32 v61, v72, v53
  2bc8: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  2bd0: v_rcp_f32_e32 v60, v58
  2bd4: v_add_f32_e32 v58, v68, v55
  2bd8: v_mul_legacy_f32_e32 v58, v58, v60
  2bdc: v_mul_legacy_f32_e32 v59, v59, v60
  2be0: v_mul_legacy_f32_e32 v61, v61, v60
  2be4: s_mov_b64 exec, s[0:1]
  2be8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  2bf0: v_cmp_eq_u32_e32 vcc, 0, v7
  2bf4: v_mov_b32_e32 v64, v55
  2bf8: v_mov_b32_e32 v62, v54
  2bfc: v_mov_b32_e32 v60, v53
  2c00: s_xor_b64 s[0:1], s[0:1], -1
  2c04: s_or_b64 s[0:1], s[0:1], vcc
  2c08: s_and_saveexec_b64 s[0:1], s[0:1]
  2c0c: v_cmp_eq_u32_e32 vcc, -1, v56
  2c10: v_add_f32_e32 v62, v68, v55
  2c14: v_add_f32_e32 v63, v70, v54
  2c18: v_add_f32_e32 v65, v72, v53
  2c1c: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  2c24: v_rcp_f32_e32 v60, v60
  2c28: v_mul_legacy_f32_e32 v64, v62, v60
  2c2c: v_mul_legacy_f32_e32 v62, v63, v60
  2c30: v_mul_legacy_f32_e32 v60, v65, v60
  2c34: s_mov_b64 exec, s[0:1]
  2c38: v_cmp_eq_u32_e64 s[0:1], -1, v56
  2c40: v_cmp_eq_u32_e32 vcc, 0, v8
  2c44: v_mov_b32_e32 v67, v55
  2c48: v_mov_b32_e32 v65, v54
  2c4c: v_mov_b32_e32 v63, v53
  2c50: s_xor_b64 s[0:1], s[0:1], -1
  2c54: s_or_b64 s[0:1], s[0:1], vcc
  2c58: s_and_saveexec_b64 s[0:1], s[0:1]
  2c5c: v_cmp_eq_u32_e32 vcc, -1, v56
  2c60: v_add_f32_e32 v65, v68, v55
  2c64: v_add_f32_e32 v66, v70, v54
  2c68: v_add_f32_e32 v69, v72, v53
  2c6c: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  2c74: v_rcp_f32_e32 v63, v63
  2c78: v_mul_legacy_f32_e32 v67, v65, v63
  2c7c: v_mul_legacy_f32_e32 v65, v66, v63
  2c80: v_mul_legacy_f32_e32 v63, v69, v63
  2c84: s_mov_b64 exec, s[0:1]
  2c88: v_cmp_eq_u32_e64 s[0:1], -1, v56
  2c90: v_cmp_eq_u32_e32 vcc, 0, v9
  2c94: v_mov_b32_e32 v71, v55
  2c98: v_mov_b32_e32 v69, v54
  2c9c: v_mov_b32_e32 v66, v53
  2ca0: s_xor_b64 s[0:1], s[0:1], -1
  2ca4: s_or_b64 s[0:1], s[0:1], vcc
  2ca8: s_and_saveexec_b64 s[0:1], s[0:1]
  2cac: v_cmp_eq_u32_e32 vcc, -1, v56
  2cb0: v_add_f32_e32 v69, v70, v54
  2cb4: v_add_f32_e32 v68, v68, v55
  2cb8: v_add_f32_e32 v70, v72, v53
  2cbc: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  2cc4: v_rcp_f32_e32 v66, v66
  2cc8: v_mul_legacy_f32_e32 v71, v68, v66
  2ccc: v_mul_legacy_f32_e32 v69, v69, v66
  2cd0: v_mul_legacy_f32_e32 v66, v70, v66
  2cd4: s_mov_b64 exec, s[0:1]
  2cd8: v_cmp_eq_u32_e32 vcc, -1, v56
  2cdc: v_mov_b32_e32 v73, v52
  2ce0: s_xor_b64 s[0:1], vcc, -1
  2ce4: s_and_saveexec_b64 s[0:1], s[0:1]
  2ce8: s_cbranch_execz 12                                   ; -> L_2d1c
  2cec: s_load_dwordx8 s[16:23], s[72:73], 64
  2cf4: s_waitcnt lgkmcnt(0)
  2cf8: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2d04: s_waitcnt vmcnt(0)
  2d08: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  2d10: v_cmp_le_f32_e32 vcc, 0, v68
  2d14: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_2d1c:
  2d1c: s_mov_b64 exec, s[2:3]
  2d20: v_mov_b32_e32 v68, v61
  2d24: v_mov_b32_e32 v70, v59
  2d28: v_mov_b32_e32 v72, v58
L_2d2c:
  2d2c: s_mov_b64 exec, s[44:45]
L_2d30:
  2d30: s_andn2_b64 exec, s[42:43], exec
  2d34: s_cbranch_execz 0x32a                                ; -> L_39e0
  2d38: v_cvt_f32_i32_e32 v58, v57
  2d3c: v_cvt_f32_i32_e32 v59, v74
  2d40: v_cmp_le_f32_e32 vcc, s92, v58
  2d44: v_cmp_le_f32_e64 s[0:1], s93, v59
  2d4c: s_or_b64 s[0:1], vcc, s[0:1]
  2d50: s_and_saveexec_b64 s[44:45], s[0:1]
  2d54: s_cbranch_execz 0xda                                 ; -> L_30c0
  2d58: v_add_nc_u32_e32 v75, -1, v11
  2d5c: v_mov_b32_e32 v73, v52
  2d60: v_mov_b32_e32 v58, v55
  2d64: v_mov_b32_e32 v59, v54
  2d68: v_mov_b32_e32 v61, v53
  2d6c: v_or_b32_e32 v76, v75, v10
  2d70: v_mov_b32_e32 v66, v53
  2d74: v_mov_b32_e32 v63, v53
  2d78: v_mov_b32_e32 v60, v53
  2d7c: v_mov_b32_e32 v68, v53
  2d80: v_mov_b32_e32 v69, v54
  2d84: v_mov_b32_e32 v65, v54
  2d88: v_mov_b32_e32 v62, v54
  2d8c: v_mov_b32_e32 v70, v54
  2d90: v_mov_b32_e32 v71, v55
  2d94: v_mov_b32_e32 v67, v55
  2d98: v_mov_b32_e32 v64, v55
  2d9c: v_mov_b32_e32 v72, v55
  2da0: s_mov_b64 s[46:47], exec
  2da4: v_cmpx_lt_i32_e32 -1, v76
  2da8: s_cbranch_execz 0xc4                                 ; -> L_30bc
  2dac: v_cvt_f32_i32_e32 v58, v10
  2db0: v_cvt_f32_i32_e32 v59, v75
  2db4: v_mov_b32_e32 v73, v52
  2db8: v_mov_b32_e32 v61, v53
  2dbc: v_mov_b32_e32 v66, v53
  2dc0: v_cmp_gt_f32_e32 vcc, s92, v58
  2dc4: v_cmp_gt_f32_e64 s[0:1], s93, v59
  2dcc: v_mov_b32_e32 v58, v55
  2dd0: v_mov_b32_e32 v59, v54
  2dd4: v_mov_b32_e32 v63, v53
  2dd8: v_mov_b32_e32 v60, v53
  2ddc: v_mov_b32_e32 v68, v53
  2de0: v_mov_b32_e32 v69, v54
  2de4: v_mov_b32_e32 v65, v54
  2de8: v_mov_b32_e32 v62, v54
  2dec: v_mov_b32_e32 v70, v54
  2df0: v_mov_b32_e32 v71, v55
  2df4: v_mov_b32_e32 v67, v55
  2df8: v_mov_b32_e32 v64, v55
  2dfc: v_mov_b32_e32 v72, v55
  2e00: s_and_b64 s[0:1], vcc, s[0:1]
  2e04: s_and_saveexec_b64 s[60:61], s[0:1]
  2e08: s_cbranch_execz 0xac                                 ; -> L_30bc
  2e0c: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  2e18: v_mov_b32_e32 v73, v52
  2e1c: v_mov_b32_e32 v58, v55
  2e20: v_mov_b32_e32 v59, v54
  2e24: v_mov_b32_e32 v61, v53
  2e28: v_mov_b32_e32 v66, v53
  2e2c: v_mov_b32_e32 v63, v53
  2e30: v_mov_b32_e32 v60, v53
  2e34: v_mov_b32_e32 v68, v53
  2e38: v_mov_b32_e32 v69, v54
  2e3c: v_mov_b32_e32 v65, v54
  2e40: v_mov_b32_e32 v62, v54
  2e44: v_mov_b32_e32 v70, v54
  2e48: v_mov_b32_e32 v71, v55
  2e4c: v_mov_b32_e32 v67, v55
  2e50: v_mov_b32_e32 v72, v55
  2e54: s_mov_b64 s[74:75], exec
  2e58: s_waitcnt vmcnt(0)
  2e5c: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  2e64: v_mov_b32_e32 v64, v55
  2e68: v_cmpx_eq_u32_e32 0, v76
  2e6c: s_cbranch_execz 0x93                                 ; -> L_30bc
  2e70: s_nop 0
  2e74: s_nop 0
  2e78: s_nop 0
  2e7c: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  2e88: v_mov_b32_e32 v73, v52
  2e8c: v_mov_b32_e32 v58, v55
  2e90: v_mov_b32_e32 v59, v54
  2e94: v_mov_b32_e32 v61, v53
  2e98: v_mov_b32_e32 v66, v53
  2e9c: v_mov_b32_e32 v63, v53
  2ea0: v_mov_b32_e32 v60, v53
  2ea4: v_mov_b32_e32 v69, v54
  2ea8: v_mov_b32_e32 v65, v54
  2eac: v_mov_b32_e32 v62, v54
  2eb0: v_mov_b32_e32 v71, v55
  2eb4: v_mov_b32_e32 v67, v55
  2eb8: v_mov_b32_e32 v64, v55
  2ebc: s_waitcnt vmcnt(0)
  2ec0: v_cmp_lg_f32_e32 vcc, 0, v76
  2ec4: v_cmp_lg_f32_e64 s[0:1], 0, v77
  2ecc: v_cmp_lg_f32_e64 s[2:3], 0, v78
  2ed4: s_or_b64 s[0:1], vcc, s[0:1]
  2ed8: s_or_b64 s[0:1], s[2:3], s[0:1]
  2edc: s_and_saveexec_b64 s[2:3], s[0:1]
  2ee0: s_cbranch_execz 0x72                                 ; -> L_30ac
  2ee4: s_buffer_load_dword s16, s[48:51], null
  2eec: v_cmp_eq_u32_e32 vcc, -1, v56
  2ef0: s_xor_b64 s[0:1], vcc, -1
  2ef4: v_cmp_eq_u32_e32 vcc, 0, v6
  2ef8: s_or_b64 s[0:1], s[0:1], vcc
  2efc: s_waitcnt lgkmcnt(0)
  2f00: v_mul_legacy_f32_e32 v58, s16, v77
  2f04: v_mul_legacy_f32_e32 v60, s16, v76
  2f08: v_mul_legacy_f32_e32 v61, s16, v78
  2f0c: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  2f14: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  2f1c: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  2f24: v_fma_f32 v59, v59, v96, 1.0
  2f2c: v_rcp_f32_e32 v59, v59
  2f30: v_mul_legacy_f32_e32 v70, v58, v59
  2f34: v_mul_legacy_f32_e32 v72, v61, v59
  2f38: v_mul_legacy_f32_e32 v68, v60, v59
  2f3c: v_mov_b32_e32 v58, v55
  2f40: v_mov_b32_e32 v59, v54
  2f44: v_mov_b32_e32 v61, v53
  2f48: s_and_saveexec_b64 s[0:1], s[0:1]
  2f4c: v_cmp_eq_u32_e32 vcc, -1, v56
  2f50: v_add_f32_e32 v59, v70, v54
  2f54: v_add_f32_e32 v61, v72, v53
  2f58: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  2f60: v_rcp_f32_e32 v60, v58
  2f64: v_add_f32_e32 v58, v68, v55
  2f68: v_mul_legacy_f32_e32 v58, v58, v60
  2f6c: v_mul_legacy_f32_e32 v59, v59, v60
  2f70: v_mul_legacy_f32_e32 v61, v61, v60
  2f74: s_mov_b64 exec, s[0:1]
  2f78: v_cmp_eq_u32_e64 s[0:1], -1, v56
  2f80: v_cmp_eq_u32_e32 vcc, 0, v7
  2f84: v_mov_b32_e32 v64, v55
  2f88: v_mov_b32_e32 v62, v54
  2f8c: v_mov_b32_e32 v60, v53
  2f90: s_xor_b64 s[0:1], s[0:1], -1
  2f94: s_or_b64 s[0:1], s[0:1], vcc
  2f98: s_and_saveexec_b64 s[0:1], s[0:1]
  2f9c: v_cmp_eq_u32_e32 vcc, -1, v56
  2fa0: v_add_f32_e32 v62, v68, v55
  2fa4: v_add_f32_e32 v63, v70, v54
  2fa8: v_add_f32_e32 v65, v72, v53
  2fac: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  2fb4: v_rcp_f32_e32 v60, v60
  2fb8: v_mul_legacy_f32_e32 v64, v62, v60
  2fbc: v_mul_legacy_f32_e32 v62, v63, v60
  2fc0: v_mul_legacy_f32_e32 v60, v65, v60
  2fc4: s_mov_b64 exec, s[0:1]
  2fc8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  2fd0: v_cmp_eq_u32_e32 vcc, 0, v8
  2fd4: v_mov_b32_e32 v67, v55
  2fd8: v_mov_b32_e32 v65, v54
  2fdc: v_mov_b32_e32 v63, v53
  2fe0: s_xor_b64 s[0:1], s[0:1], -1
  2fe4: s_or_b64 s[0:1], s[0:1], vcc
  2fe8: s_and_saveexec_b64 s[0:1], s[0:1]
  2fec: v_cmp_eq_u32_e32 vcc, -1, v56
  2ff0: v_add_f32_e32 v65, v68, v55
  2ff4: v_add_f32_e32 v66, v70, v54
  2ff8: v_add_f32_e32 v69, v72, v53
  2ffc: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  3004: v_rcp_f32_e32 v63, v63
  3008: v_mul_legacy_f32_e32 v67, v65, v63
  300c: v_mul_legacy_f32_e32 v65, v66, v63
  3010: v_mul_legacy_f32_e32 v63, v69, v63
  3014: s_mov_b64 exec, s[0:1]
  3018: v_cmp_eq_u32_e64 s[0:1], -1, v56
  3020: v_cmp_eq_u32_e32 vcc, 0, v9
  3024: v_mov_b32_e32 v71, v55
  3028: v_mov_b32_e32 v69, v54
  302c: v_mov_b32_e32 v66, v53
  3030: s_xor_b64 s[0:1], s[0:1], -1
  3034: s_or_b64 s[0:1], s[0:1], vcc
  3038: s_and_saveexec_b64 s[0:1], s[0:1]
  303c: v_cmp_eq_u32_e32 vcc, -1, v56
  3040: v_add_f32_e32 v69, v70, v54
  3044: v_add_f32_e32 v68, v68, v55
  3048: v_add_f32_e32 v70, v72, v53
  304c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  3054: v_rcp_f32_e32 v66, v66
  3058: v_mul_legacy_f32_e32 v71, v68, v66
  305c: v_mul_legacy_f32_e32 v69, v69, v66
  3060: v_mul_legacy_f32_e32 v66, v70, v66
  3064: s_mov_b64 exec, s[0:1]
  3068: v_cmp_eq_u32_e32 vcc, -1, v56
  306c: v_mov_b32_e32 v73, v52
  3070: s_xor_b64 s[0:1], vcc, -1
  3074: s_and_saveexec_b64 s[0:1], s[0:1]
  3078: s_cbranch_execz 12                                   ; -> L_30ac
  307c: s_load_dwordx8 s[16:23], s[72:73], 64
  3084: s_waitcnt lgkmcnt(0)
  3088: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  3094: s_waitcnt vmcnt(0)
  3098: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  30a0: v_cmp_le_f32_e32 vcc, 0, v68
  30a4: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_30ac:
  30ac: s_mov_b64 exec, s[2:3]
  30b0: v_mov_b32_e32 v68, v61
  30b4: v_mov_b32_e32 v70, v59
  30b8: v_mov_b32_e32 v72, v58
L_30bc:
  30bc: s_mov_b64 exec, s[46:47]
L_30c0:
  30c0: s_andn2_b64 exec, s[44:45], exec
  30c4: s_cbranch_execz 0x246                                ; -> L_39e0
  30c8: image_load v58, [v57,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  30d4: s_mov_b64 s[46:47], exec
  30d8: s_waitcnt vmcnt(0)
  30dc: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  30e4: v_cmpx_eq_u32_e32 0, v58
  30e8: s_cbranch_execz 0x162                                ; -> L_3674
  30ec: s_nop 0
  30f0: s_nop 0
  30f4: s_nop 0
  30f8: image_load v[58:60], [v57,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  3104: s_waitcnt vmcnt(0)
  3108: v_cmp_lg_f32_e32 vcc, 0, v58
  310c: v_cmp_lg_f32_e64 s[0:1], 0, v59
  3114: v_cmp_lg_f32_e64 s[2:3], 0, v60
  311c: s_or_b64 s[0:1], vcc, s[0:1]
  3120: s_or_b64 s[0:1], s[2:3], s[0:1]
  3124: s_and_saveexec_b64 s[60:61], s[0:1]
  3128: s_cbranch_execz 0x76                                 ; -> L_3304
  312c: s_buffer_load_dword s2, s[48:51], null
  3134: v_cmp_eq_u32_e32 vcc, -1, v56
  3138: v_mov_b32_e32 v72, v55
  313c: v_mov_b32_e32 v70, v54
  3140: v_mov_b32_e32 v68, v53
  3144: s_xor_b64 s[0:1], vcc, -1
  3148: v_cmp_eq_u32_e32 vcc, 0, v6
  314c: s_or_b64 s[0:1], s[0:1], vcc
  3150: s_waitcnt lgkmcnt(0)
  3154: v_mul_legacy_f32_e32 v59, s2, v59
  3158: v_mul_legacy_f32_e32 v58, s2, v58
  315c: v_mul_legacy_f32_e32 v60, s2, v60
  3160: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  3168: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  3170: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  3178: v_fma_f32 v61, v61, v96, 1.0
  3180: v_rcp_f32_e32 v61, v61
  3184: v_mul_legacy_f32_e32 v73, v58, v61
  3188: v_mul_legacy_f32_e32 v75, v59, v61
  318c: v_mul_legacy_f32_e32 v76, v60, v61
  3190: s_and_saveexec_b64 s[0:1], s[0:1]
  3194: v_cmp_eq_u32_e32 vcc, -1, v56
  3198: v_add_f32_e32 v59, v73, v55
  319c: v_add_f32_e32 v60, v75, v54
  31a0: v_add_f32_e32 v61, v76, v53
  31a4: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  31ac: v_rcp_f32_e32 v58, v58
  31b0: v_mul_legacy_f32_e32 v72, v59, v58
  31b4: v_mul_legacy_f32_e32 v70, v60, v58
  31b8: v_mul_legacy_f32_e32 v68, v61, v58
  31bc: s_mov_b64 exec, s[0:1]
  31c0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  31c8: v_cmp_eq_u32_e32 vcc, 0, v7
  31cc: v_mov_b32_e32 v61, v68
  31d0: v_mov_b32_e32 v59, v70
  31d4: v_mov_b32_e32 v58, v72
  31d8: v_mov_b32_e32 v64, v55
  31dc: v_mov_b32_e32 v62, v54
  31e0: v_mov_b32_e32 v60, v53
  31e4: s_xor_b64 s[0:1], s[0:1], -1
  31e8: s_or_b64 s[0:1], s[0:1], vcc
  31ec: s_and_saveexec_b64 s[0:1], s[0:1]
  31f0: v_cmp_eq_u32_e32 vcc, -1, v56
  31f4: v_add_f32_e32 v62, v73, v55
  31f8: v_add_f32_e32 v63, v75, v54
  31fc: v_add_f32_e32 v65, v76, v53
  3200: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  3208: v_rcp_f32_e32 v60, v60
  320c: v_mul_legacy_f32_e32 v64, v62, v60
  3210: v_mul_legacy_f32_e32 v62, v63, v60
  3214: v_mul_legacy_f32_e32 v60, v65, v60
  3218: s_mov_b64 exec, s[0:1]
  321c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  3224: v_cmp_eq_u32_e32 vcc, 0, v8
  3228: v_mov_b32_e32 v67, v55
  322c: v_mov_b32_e32 v65, v54
  3230: v_mov_b32_e32 v63, v53
  3234: s_xor_b64 s[0:1], s[0:1], -1
  3238: s_or_b64 s[0:1], s[0:1], vcc
  323c: s_and_saveexec_b64 s[0:1], s[0:1]
  3240: v_cmp_eq_u32_e32 vcc, -1, v56
  3244: v_add_f32_e32 v65, v73, v55
  3248: v_add_f32_e32 v66, v75, v54
  324c: v_add_f32_e32 v69, v76, v53
  3250: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  3258: v_rcp_f32_e32 v63, v63
  325c: v_mul_legacy_f32_e32 v67, v65, v63
  3260: v_mul_legacy_f32_e32 v65, v66, v63
  3264: v_mul_legacy_f32_e32 v63, v69, v63
  3268: s_mov_b64 exec, s[0:1]
  326c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  3274: v_cmp_eq_u32_e32 vcc, 0, v9
  3278: v_mov_b32_e32 v71, v55
  327c: v_mov_b32_e32 v69, v54
  3280: v_mov_b32_e32 v66, v53
  3284: s_xor_b64 s[0:1], s[0:1], -1
  3288: s_or_b64 s[0:1], s[0:1], vcc
  328c: s_and_saveexec_b64 s[0:1], s[0:1]
  3290: v_cmp_eq_u32_e32 vcc, -1, v56
  3294: v_add_f32_e32 v69, v73, v55
  3298: v_add_f32_e32 v73, v75, v54
  329c: v_add_f32_e32 v75, v76, v53
  32a0: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  32a8: v_rcp_f32_e32 v66, v66
  32ac: v_mul_legacy_f32_e32 v71, v69, v66
  32b0: v_mul_legacy_f32_e32 v69, v73, v66
  32b4: v_mul_legacy_f32_e32 v66, v75, v66
  32b8: s_mov_b64 exec, s[0:1]
  32bc: v_cmp_eq_u32_e32 vcc, -1, v56
  32c0: v_mov_b32_e32 v73, v52
  32c4: s_xor_b64 s[0:1], vcc, -1
  32c8: s_and_saveexec_b64 s[0:1], s[0:1]
  32cc: s_cbranch_execz 12                                   ; -> L_3300
  32d0: s_load_dwordx8 s[16:23], s[72:73], 64
  32d8: s_waitcnt lgkmcnt(0)
  32dc: image_load v73, [v57,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  32e8: s_waitcnt vmcnt(0)
  32ec: v_min_f32_e32 v74, 0x461c4000, v73                   ; 0x461c4000=10000f
  32f4: v_cmp_le_f32_e32 vcc, 0, v73
  32f8: v_cndmask_b32_e32 v73, 0x461c4000, v74, vcc          ; 0x461c4000=10000f
L_3300:
  3300: s_mov_b64 exec, s[0:1]
L_3304:
  3304: s_andn2_b64 exec, s[60:61], exec
  3308: s_cbranch_execz 0xd9                                 ; -> L_3670
  330c: v_add_nc_u32_e32 v74, -1, v11
  3310: v_mov_b32_e32 v73, v52
  3314: v_mov_b32_e32 v58, v55
  3318: v_mov_b32_e32 v59, v54
  331c: v_mov_b32_e32 v61, v53
  3320: v_or_b32_e32 v75, v74, v10
  3324: v_mov_b32_e32 v66, v53
  3328: v_mov_b32_e32 v63, v53
  332c: v_mov_b32_e32 v60, v53
  3330: v_mov_b32_e32 v68, v53
  3334: v_mov_b32_e32 v69, v54
  3338: v_mov_b32_e32 v65, v54
  333c: v_mov_b32_e32 v62, v54
  3340: v_mov_b32_e32 v70, v54
  3344: v_mov_b32_e32 v71, v55
  3348: v_mov_b32_e32 v67, v55
  334c: v_mov_b32_e32 v64, v55
  3350: v_mov_b32_e32 v72, v55
  3354: s_mov_b64 s[74:75], exec
  3358: v_cmpx_lt_i32_e32 -1, v75
  335c: s_cbranch_execz 0xc4                                 ; -> L_3670
  3360: v_cvt_f32_i32_e32 v58, v10
  3364: v_cvt_f32_i32_e32 v59, v74
  3368: v_mov_b32_e32 v73, v52
  336c: v_mov_b32_e32 v61, v53
  3370: v_mov_b32_e32 v66, v53
  3374: v_cmp_gt_f32_e32 vcc, s92, v58
  3378: v_cmp_gt_f32_e64 s[0:1], s93, v59
  3380: v_mov_b32_e32 v58, v55
  3384: v_mov_b32_e32 v59, v54
  3388: v_mov_b32_e32 v63, v53
  338c: v_mov_b32_e32 v60, v53
  3390: v_mov_b32_e32 v68, v53
  3394: v_mov_b32_e32 v69, v54
  3398: v_mov_b32_e32 v65, v54
  339c: v_mov_b32_e32 v62, v54
  33a0: v_mov_b32_e32 v70, v54
  33a4: v_mov_b32_e32 v71, v55
  33a8: v_mov_b32_e32 v67, v55
  33ac: v_mov_b32_e32 v64, v55
  33b0: v_mov_b32_e32 v72, v55
  33b4: s_and_b64 s[0:1], vcc, s[0:1]
  33b8: s_and_saveexec_b64 s[76:77], s[0:1]
  33bc: s_cbranch_execz 0xac                                 ; -> L_3670
  33c0: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  33cc: v_mov_b32_e32 v73, v52
  33d0: v_mov_b32_e32 v58, v55
  33d4: v_mov_b32_e32 v59, v54
  33d8: v_mov_b32_e32 v61, v53
  33dc: v_mov_b32_e32 v66, v53
  33e0: v_mov_b32_e32 v63, v53
  33e4: v_mov_b32_e32 v60, v53
  33e8: v_mov_b32_e32 v68, v53
  33ec: v_mov_b32_e32 v69, v54
  33f0: v_mov_b32_e32 v65, v54
  33f4: v_mov_b32_e32 v62, v54
  33f8: v_mov_b32_e32 v70, v54
  33fc: v_mov_b32_e32 v71, v55
  3400: v_mov_b32_e32 v67, v55
  3404: v_mov_b32_e32 v72, v55
  3408: s_mov_b64 s[78:79], exec
  340c: s_waitcnt vmcnt(0)
  3410: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  3418: v_mov_b32_e32 v64, v55
  341c: v_cmpx_eq_u32_e32 0, v75
  3420: s_cbranch_execz 0x93                                 ; -> L_3670
  3424: s_nop 0
  3428: s_nop 0
  342c: s_nop 0
  3430: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  343c: v_mov_b32_e32 v73, v52
  3440: v_mov_b32_e32 v58, v55
  3444: v_mov_b32_e32 v59, v54
  3448: v_mov_b32_e32 v61, v53
  344c: v_mov_b32_e32 v66, v53
  3450: v_mov_b32_e32 v63, v53
  3454: v_mov_b32_e32 v60, v53
  3458: v_mov_b32_e32 v69, v54
  345c: v_mov_b32_e32 v65, v54
  3460: v_mov_b32_e32 v62, v54
  3464: v_mov_b32_e32 v71, v55
  3468: v_mov_b32_e32 v67, v55
  346c: v_mov_b32_e32 v64, v55
  3470: s_waitcnt vmcnt(0)
  3474: v_cmp_lg_f32_e32 vcc, 0, v75
  3478: v_cmp_lg_f32_e64 s[0:1], 0, v76
  3480: v_cmp_lg_f32_e64 s[2:3], 0, v77
  3488: s_or_b64 s[0:1], vcc, s[0:1]
  348c: s_or_b64 s[0:1], s[2:3], s[0:1]
  3490: s_and_saveexec_b64 s[2:3], s[0:1]
  3494: s_cbranch_execz 0x72                                 ; -> L_3660
  3498: s_buffer_load_dword s16, s[48:51], null
  34a0: v_cmp_eq_u32_e32 vcc, -1, v56
  34a4: s_xor_b64 s[0:1], vcc, -1
  34a8: v_cmp_eq_u32_e32 vcc, 0, v6
  34ac: s_or_b64 s[0:1], s[0:1], vcc
  34b0: s_waitcnt lgkmcnt(0)
  34b4: v_mul_legacy_f32_e32 v58, s16, v76
  34b8: v_mul_legacy_f32_e32 v60, s16, v75
  34bc: v_mul_legacy_f32_e32 v61, s16, v77
  34c0: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  34c8: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  34d0: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  34d8: v_fma_f32 v59, v59, v96, 1.0
  34e0: v_rcp_f32_e32 v59, v59
  34e4: v_mul_legacy_f32_e32 v70, v58, v59
  34e8: v_mul_legacy_f32_e32 v72, v61, v59
  34ec: v_mul_legacy_f32_e32 v68, v60, v59
  34f0: v_mov_b32_e32 v58, v55
  34f4: v_mov_b32_e32 v59, v54
  34f8: v_mov_b32_e32 v61, v53
  34fc: s_and_saveexec_b64 s[0:1], s[0:1]
  3500: v_cmp_eq_u32_e32 vcc, -1, v56
  3504: v_add_f32_e32 v59, v70, v54
  3508: v_add_f32_e32 v61, v72, v53
  350c: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  3514: v_rcp_f32_e32 v60, v58
  3518: v_add_f32_e32 v58, v68, v55
  351c: v_mul_legacy_f32_e32 v58, v58, v60
  3520: v_mul_legacy_f32_e32 v59, v59, v60
  3524: v_mul_legacy_f32_e32 v61, v61, v60
  3528: s_mov_b64 exec, s[0:1]
  352c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  3534: v_cmp_eq_u32_e32 vcc, 0, v7
  3538: v_mov_b32_e32 v64, v55
  353c: v_mov_b32_e32 v62, v54
  3540: v_mov_b32_e32 v60, v53
  3544: s_xor_b64 s[0:1], s[0:1], -1
  3548: s_or_b64 s[0:1], s[0:1], vcc
  354c: s_and_saveexec_b64 s[0:1], s[0:1]
  3550: v_cmp_eq_u32_e32 vcc, -1, v56
  3554: v_add_f32_e32 v62, v68, v55
  3558: v_add_f32_e32 v63, v70, v54
  355c: v_add_f32_e32 v65, v72, v53
  3560: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  3568: v_rcp_f32_e32 v60, v60
  356c: v_mul_legacy_f32_e32 v64, v62, v60
  3570: v_mul_legacy_f32_e32 v62, v63, v60
  3574: v_mul_legacy_f32_e32 v60, v65, v60
  3578: s_mov_b64 exec, s[0:1]
  357c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  3584: v_cmp_eq_u32_e32 vcc, 0, v8
  3588: v_mov_b32_e32 v67, v55
  358c: v_mov_b32_e32 v65, v54
  3590: v_mov_b32_e32 v63, v53
  3594: s_xor_b64 s[0:1], s[0:1], -1
  3598: s_or_b64 s[0:1], s[0:1], vcc
  359c: s_and_saveexec_b64 s[0:1], s[0:1]
  35a0: v_cmp_eq_u32_e32 vcc, -1, v56
  35a4: v_add_f32_e32 v65, v68, v55
  35a8: v_add_f32_e32 v66, v70, v54
  35ac: v_add_f32_e32 v69, v72, v53
  35b0: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  35b8: v_rcp_f32_e32 v63, v63
  35bc: v_mul_legacy_f32_e32 v67, v65, v63
  35c0: v_mul_legacy_f32_e32 v65, v66, v63
  35c4: v_mul_legacy_f32_e32 v63, v69, v63
  35c8: s_mov_b64 exec, s[0:1]
  35cc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  35d4: v_cmp_eq_u32_e32 vcc, 0, v9
  35d8: v_mov_b32_e32 v71, v55
  35dc: v_mov_b32_e32 v69, v54
  35e0: v_mov_b32_e32 v66, v53
  35e4: s_xor_b64 s[0:1], s[0:1], -1
  35e8: s_or_b64 s[0:1], s[0:1], vcc
  35ec: s_and_saveexec_b64 s[0:1], s[0:1]
  35f0: v_cmp_eq_u32_e32 vcc, -1, v56
  35f4: v_add_f32_e32 v69, v70, v54
  35f8: v_add_f32_e32 v68, v68, v55
  35fc: v_add_f32_e32 v70, v72, v53
  3600: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  3608: v_rcp_f32_e32 v66, v66
  360c: v_mul_legacy_f32_e32 v71, v68, v66
  3610: v_mul_legacy_f32_e32 v69, v69, v66
  3614: v_mul_legacy_f32_e32 v66, v70, v66
  3618: s_mov_b64 exec, s[0:1]
  361c: v_cmp_eq_u32_e32 vcc, -1, v56
  3620: v_mov_b32_e32 v73, v52
  3624: s_xor_b64 s[0:1], vcc, -1
  3628: s_and_saveexec_b64 s[0:1], s[0:1]
  362c: s_cbranch_execz 12                                   ; -> L_3660
  3630: s_load_dwordx8 s[16:23], s[72:73], 64
  3638: s_waitcnt lgkmcnt(0)
  363c: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  3648: s_waitcnt vmcnt(0)
  364c: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  3654: v_cmp_le_f32_e32 vcc, 0, v68
  3658: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_3660:
  3660: s_mov_b64 exec, s[2:3]
  3664: v_mov_b32_e32 v68, v61
  3668: v_mov_b32_e32 v70, v59
  366c: v_mov_b32_e32 v72, v58
L_3670:
  3670: s_mov_b64 exec, s[60:61]
L_3674:
  3674: s_andn2_b64 exec, s[46:47], exec
  3678: s_cbranch_execz 0xd9                                 ; -> L_39e0
  367c: v_add_nc_u32_e32 v74, -1, v11
  3680: v_mov_b32_e32 v73, v52
  3684: v_mov_b32_e32 v58, v55
  3688: v_mov_b32_e32 v59, v54
  368c: v_mov_b32_e32 v61, v53
  3690: v_or_b32_e32 v75, v74, v10
  3694: v_mov_b32_e32 v66, v53
  3698: v_mov_b32_e32 v63, v53
  369c: v_mov_b32_e32 v60, v53
  36a0: v_mov_b32_e32 v68, v53
  36a4: v_mov_b32_e32 v69, v54
  36a8: v_mov_b32_e32 v65, v54
  36ac: v_mov_b32_e32 v62, v54
  36b0: v_mov_b32_e32 v70, v54
  36b4: v_mov_b32_e32 v71, v55
  36b8: v_mov_b32_e32 v67, v55
  36bc: v_mov_b32_e32 v64, v55
  36c0: v_mov_b32_e32 v72, v55
  36c4: s_mov_b64 s[60:61], exec
  36c8: v_cmpx_lt_i32_e32 -1, v75
  36cc: s_cbranch_execz 0xc4                                 ; -> L_39e0
  36d0: v_cvt_f32_i32_e32 v58, v10
  36d4: v_cvt_f32_i32_e32 v59, v74
  36d8: v_mov_b32_e32 v73, v52
  36dc: v_mov_b32_e32 v61, v53
  36e0: v_mov_b32_e32 v66, v53
  36e4: v_cmp_gt_f32_e32 vcc, s92, v58
  36e8: v_cmp_gt_f32_e64 s[0:1], s93, v59
  36f0: v_mov_b32_e32 v58, v55
  36f4: v_mov_b32_e32 v59, v54
  36f8: v_mov_b32_e32 v63, v53
  36fc: v_mov_b32_e32 v60, v53
  3700: v_mov_b32_e32 v68, v53
  3704: v_mov_b32_e32 v69, v54
  3708: v_mov_b32_e32 v65, v54
  370c: v_mov_b32_e32 v62, v54
  3710: v_mov_b32_e32 v70, v54
  3714: v_mov_b32_e32 v71, v55
  3718: v_mov_b32_e32 v67, v55
  371c: v_mov_b32_e32 v64, v55
  3720: v_mov_b32_e32 v72, v55
  3724: s_and_b64 s[0:1], vcc, s[0:1]
  3728: s_and_saveexec_b64 s[74:75], s[0:1]
  372c: s_cbranch_execz 0xac                                 ; -> L_39e0
  3730: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  373c: v_mov_b32_e32 v73, v52
  3740: v_mov_b32_e32 v58, v55
  3744: v_mov_b32_e32 v59, v54
  3748: v_mov_b32_e32 v61, v53
  374c: v_mov_b32_e32 v66, v53
  3750: v_mov_b32_e32 v63, v53
  3754: v_mov_b32_e32 v60, v53
  3758: v_mov_b32_e32 v68, v53
  375c: v_mov_b32_e32 v69, v54
  3760: v_mov_b32_e32 v65, v54
  3764: v_mov_b32_e32 v62, v54
  3768: v_mov_b32_e32 v70, v54
  376c: v_mov_b32_e32 v71, v55
  3770: v_mov_b32_e32 v67, v55
  3774: v_mov_b32_e32 v72, v55
  3778: s_mov_b64 s[76:77], exec
  377c: s_waitcnt vmcnt(0)
  3780: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  3788: v_mov_b32_e32 v64, v55
  378c: v_cmpx_eq_u32_e32 0, v75
  3790: s_cbranch_execz 0x93                                 ; -> L_39e0
  3794: s_nop 0
  3798: s_nop 0
  379c: s_nop 0
  37a0: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  37ac: v_mov_b32_e32 v73, v52
  37b0: v_mov_b32_e32 v58, v55
  37b4: v_mov_b32_e32 v59, v54
  37b8: v_mov_b32_e32 v61, v53
  37bc: v_mov_b32_e32 v66, v53
  37c0: v_mov_b32_e32 v63, v53
  37c4: v_mov_b32_e32 v60, v53
  37c8: v_mov_b32_e32 v69, v54
  37cc: v_mov_b32_e32 v65, v54
  37d0: v_mov_b32_e32 v62, v54
  37d4: v_mov_b32_e32 v71, v55
  37d8: v_mov_b32_e32 v67, v55
  37dc: v_mov_b32_e32 v64, v55
  37e0: s_waitcnt vmcnt(0)
  37e4: v_cmp_lg_f32_e32 vcc, 0, v75
  37e8: v_cmp_lg_f32_e64 s[0:1], 0, v76
  37f0: v_cmp_lg_f32_e64 s[2:3], 0, v77
  37f8: s_or_b64 s[0:1], vcc, s[0:1]
  37fc: s_or_b64 s[0:1], s[2:3], s[0:1]
  3800: s_and_saveexec_b64 s[2:3], s[0:1]
  3804: s_cbranch_execz 0x72                                 ; -> L_39d0
  3808: s_buffer_load_dword s16, s[48:51], null
  3810: v_cmp_eq_u32_e32 vcc, -1, v56
  3814: s_xor_b64 s[0:1], vcc, -1
  3818: v_cmp_eq_u32_e32 vcc, 0, v6
  381c: s_or_b64 s[0:1], s[0:1], vcc
  3820: s_waitcnt lgkmcnt(0)
  3824: v_mul_legacy_f32_e32 v58, s16, v76
  3828: v_mul_legacy_f32_e32 v60, s16, v75
  382c: v_mul_legacy_f32_e32 v61, s16, v77
  3830: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  3838: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  3840: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  3848: v_fma_f32 v59, v59, v96, 1.0
  3850: v_rcp_f32_e32 v59, v59
  3854: v_mul_legacy_f32_e32 v70, v58, v59
  3858: v_mul_legacy_f32_e32 v72, v61, v59
  385c: v_mul_legacy_f32_e32 v68, v60, v59
  3860: v_mov_b32_e32 v58, v55
  3864: v_mov_b32_e32 v59, v54
  3868: v_mov_b32_e32 v61, v53
  386c: s_and_saveexec_b64 s[0:1], s[0:1]
  3870: v_cmp_eq_u32_e32 vcc, -1, v56
  3874: v_add_f32_e32 v59, v70, v54
  3878: v_add_f32_e32 v61, v72, v53
  387c: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  3884: v_rcp_f32_e32 v60, v58
  3888: v_add_f32_e32 v58, v68, v55
  388c: v_mul_legacy_f32_e32 v58, v58, v60
  3890: v_mul_legacy_f32_e32 v59, v59, v60
  3894: v_mul_legacy_f32_e32 v61, v61, v60
  3898: s_mov_b64 exec, s[0:1]
  389c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  38a4: v_cmp_eq_u32_e32 vcc, 0, v7
  38a8: v_mov_b32_e32 v64, v55
  38ac: v_mov_b32_e32 v62, v54
  38b0: v_mov_b32_e32 v60, v53
  38b4: s_xor_b64 s[0:1], s[0:1], -1
  38b8: s_or_b64 s[0:1], s[0:1], vcc
  38bc: s_and_saveexec_b64 s[0:1], s[0:1]
  38c0: v_cmp_eq_u32_e32 vcc, -1, v56
  38c4: v_add_f32_e32 v62, v68, v55
  38c8: v_add_f32_e32 v63, v70, v54
  38cc: v_add_f32_e32 v65, v72, v53
  38d0: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  38d8: v_rcp_f32_e32 v60, v60
  38dc: v_mul_legacy_f32_e32 v64, v62, v60
  38e0: v_mul_legacy_f32_e32 v62, v63, v60
  38e4: v_mul_legacy_f32_e32 v60, v65, v60
  38e8: s_mov_b64 exec, s[0:1]
  38ec: v_cmp_eq_u32_e64 s[0:1], -1, v56
  38f4: v_cmp_eq_u32_e32 vcc, 0, v8
  38f8: v_mov_b32_e32 v67, v55
  38fc: v_mov_b32_e32 v65, v54
  3900: v_mov_b32_e32 v63, v53
  3904: s_xor_b64 s[0:1], s[0:1], -1
  3908: s_or_b64 s[0:1], s[0:1], vcc
  390c: s_and_saveexec_b64 s[0:1], s[0:1]
  3910: v_cmp_eq_u32_e32 vcc, -1, v56
  3914: v_add_f32_e32 v65, v68, v55
  3918: v_add_f32_e32 v66, v70, v54
  391c: v_add_f32_e32 v69, v72, v53
  3920: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  3928: v_rcp_f32_e32 v63, v63
  392c: v_mul_legacy_f32_e32 v67, v65, v63
  3930: v_mul_legacy_f32_e32 v65, v66, v63
  3934: v_mul_legacy_f32_e32 v63, v69, v63
  3938: s_mov_b64 exec, s[0:1]
  393c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  3944: v_cmp_eq_u32_e32 vcc, 0, v9
  3948: v_mov_b32_e32 v71, v55
  394c: v_mov_b32_e32 v69, v54
  3950: v_mov_b32_e32 v66, v53
  3954: s_xor_b64 s[0:1], s[0:1], -1
  3958: s_or_b64 s[0:1], s[0:1], vcc
  395c: s_and_saveexec_b64 s[0:1], s[0:1]
  3960: v_cmp_eq_u32_e32 vcc, -1, v56
  3964: v_add_f32_e32 v69, v70, v54
  3968: v_add_f32_e32 v68, v68, v55
  396c: v_add_f32_e32 v70, v72, v53
  3970: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  3978: v_rcp_f32_e32 v66, v66
  397c: v_mul_legacy_f32_e32 v71, v68, v66
  3980: v_mul_legacy_f32_e32 v69, v69, v66
  3984: v_mul_legacy_f32_e32 v66, v70, v66
  3988: s_mov_b64 exec, s[0:1]
  398c: v_cmp_eq_u32_e32 vcc, -1, v56
  3990: v_mov_b32_e32 v73, v52
  3994: s_xor_b64 s[0:1], vcc, -1
  3998: s_and_saveexec_b64 s[0:1], s[0:1]
  399c: s_cbranch_execz 12                                   ; -> L_39d0
  39a0: s_load_dwordx8 s[16:23], s[72:73], 64
  39a8: s_waitcnt lgkmcnt(0)
  39ac: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  39b8: s_waitcnt vmcnt(0)
  39bc: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  39c4: v_cmp_le_f32_e32 vcc, 0, v68
  39c8: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_39d0:
  39d0: s_mov_b64 exec, s[2:3]
  39d4: v_mov_b32_e32 v68, v61
  39d8: v_mov_b32_e32 v70, v59
  39dc: v_mov_b32_e32 v72, v58
L_39e0:
  39e0: s_mov_b64 exec, s[40:41]
L_39e4:
  39e4: s_andn2_b64 exec, s[38:39], exec
  39e8: s_cbranch_execz 0x401                                ; -> L_49f0
  39ec: v_or_b32_e32 v58, v74, v57
  39f0: s_mov_b64 s[40:41], exec
  39f4: v_cmpx_gt_i32_e32 0, v58
  39f8: s_cbranch_execz 0xda                                 ; -> L_3d64
  39fc: v_add_nc_u32_e32 v74, -1, v11
  3a00: v_mov_b32_e32 v73, v52
  3a04: v_mov_b32_e32 v58, v55
  3a08: v_mov_b32_e32 v59, v54
  3a0c: v_mov_b32_e32 v61, v53
  3a10: v_or_b32_e32 v75, v74, v10
  3a14: v_mov_b32_e32 v66, v53
  3a18: v_mov_b32_e32 v63, v53
  3a1c: v_mov_b32_e32 v60, v53
  3a20: v_mov_b32_e32 v68, v53
  3a24: v_mov_b32_e32 v69, v54
  3a28: v_mov_b32_e32 v65, v54
  3a2c: v_mov_b32_e32 v62, v54
  3a30: v_mov_b32_e32 v70, v54
  3a34: v_mov_b32_e32 v71, v55
  3a38: v_mov_b32_e32 v67, v55
  3a3c: v_mov_b32_e32 v64, v55
  3a40: v_mov_b32_e32 v72, v55
  3a44: s_mov_b64 s[42:43], exec
  3a48: v_cmpx_lt_i32_e32 -1, v75
  3a4c: s_cbranch_execz 0xc4                                 ; -> L_3d60
  3a50: v_cvt_f32_i32_e32 v58, v10
  3a54: v_cvt_f32_i32_e32 v59, v74
  3a58: v_mov_b32_e32 v73, v52
  3a5c: v_mov_b32_e32 v61, v53
  3a60: v_mov_b32_e32 v66, v53
  3a64: v_cmp_gt_f32_e32 vcc, s92, v58
  3a68: v_cmp_gt_f32_e64 s[0:1], s93, v59
  3a70: v_mov_b32_e32 v58, v55
  3a74: v_mov_b32_e32 v59, v54
  3a78: v_mov_b32_e32 v63, v53
  3a7c: v_mov_b32_e32 v60, v53
  3a80: v_mov_b32_e32 v68, v53
  3a84: v_mov_b32_e32 v69, v54
  3a88: v_mov_b32_e32 v65, v54
  3a8c: v_mov_b32_e32 v62, v54
  3a90: v_mov_b32_e32 v70, v54
  3a94: v_mov_b32_e32 v71, v55
  3a98: v_mov_b32_e32 v67, v55
  3a9c: v_mov_b32_e32 v64, v55
  3aa0: v_mov_b32_e32 v72, v55
  3aa4: s_and_b64 s[0:1], vcc, s[0:1]
  3aa8: s_and_saveexec_b64 s[44:45], s[0:1]
  3aac: s_cbranch_execz 0xac                                 ; -> L_3d60
  3ab0: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  3abc: v_mov_b32_e32 v73, v52
  3ac0: v_mov_b32_e32 v58, v55
  3ac4: v_mov_b32_e32 v59, v54
  3ac8: v_mov_b32_e32 v61, v53
  3acc: v_mov_b32_e32 v66, v53
  3ad0: v_mov_b32_e32 v63, v53
  3ad4: v_mov_b32_e32 v60, v53
  3ad8: v_mov_b32_e32 v68, v53
  3adc: v_mov_b32_e32 v69, v54
  3ae0: v_mov_b32_e32 v65, v54
  3ae4: v_mov_b32_e32 v62, v54
  3ae8: v_mov_b32_e32 v70, v54
  3aec: v_mov_b32_e32 v71, v55
  3af0: v_mov_b32_e32 v67, v55
  3af4: v_mov_b32_e32 v72, v55
  3af8: s_mov_b64 s[46:47], exec
  3afc: s_waitcnt vmcnt(0)
  3b00: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  3b08: v_mov_b32_e32 v64, v55
  3b0c: v_cmpx_eq_u32_e32 0, v75
  3b10: s_cbranch_execz 0x93                                 ; -> L_3d60
  3b14: s_nop 0
  3b18: s_nop 0
  3b1c: s_nop 0
  3b20: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  3b2c: v_mov_b32_e32 v73, v52
  3b30: v_mov_b32_e32 v58, v55
  3b34: v_mov_b32_e32 v59, v54
  3b38: v_mov_b32_e32 v61, v53
  3b3c: v_mov_b32_e32 v66, v53
  3b40: v_mov_b32_e32 v63, v53
  3b44: v_mov_b32_e32 v60, v53
  3b48: v_mov_b32_e32 v69, v54
  3b4c: v_mov_b32_e32 v65, v54
  3b50: v_mov_b32_e32 v62, v54
  3b54: v_mov_b32_e32 v71, v55
  3b58: v_mov_b32_e32 v67, v55
  3b5c: v_mov_b32_e32 v64, v55
  3b60: s_waitcnt vmcnt(0)
  3b64: v_cmp_lg_f32_e32 vcc, 0, v75
  3b68: v_cmp_lg_f32_e64 s[0:1], 0, v76
  3b70: v_cmp_lg_f32_e64 s[2:3], 0, v77
  3b78: s_or_b64 s[0:1], vcc, s[0:1]
  3b7c: s_or_b64 s[0:1], s[2:3], s[0:1]
  3b80: s_and_saveexec_b64 s[2:3], s[0:1]
  3b84: s_cbranch_execz 0x72                                 ; -> L_3d50
  3b88: s_buffer_load_dword s16, s[48:51], null
  3b90: v_cmp_eq_u32_e32 vcc, -1, v56
  3b94: s_xor_b64 s[0:1], vcc, -1
  3b98: v_cmp_eq_u32_e32 vcc, 0, v6
  3b9c: s_or_b64 s[0:1], s[0:1], vcc
  3ba0: s_waitcnt lgkmcnt(0)
  3ba4: v_mul_legacy_f32_e32 v58, s16, v76
  3ba8: v_mul_legacy_f32_e32 v60, s16, v75
  3bac: v_mul_legacy_f32_e32 v61, s16, v77
  3bb0: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  3bb8: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  3bc0: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  3bc8: v_fma_f32 v59, v59, v96, 1.0
  3bd0: v_rcp_f32_e32 v59, v59
  3bd4: v_mul_legacy_f32_e32 v70, v58, v59
  3bd8: v_mul_legacy_f32_e32 v72, v61, v59
  3bdc: v_mul_legacy_f32_e32 v68, v60, v59
  3be0: v_mov_b32_e32 v58, v55
  3be4: v_mov_b32_e32 v59, v54
  3be8: v_mov_b32_e32 v61, v53
  3bec: s_and_saveexec_b64 s[0:1], s[0:1]
  3bf0: v_cmp_eq_u32_e32 vcc, -1, v56
  3bf4: v_add_f32_e32 v59, v70, v54
  3bf8: v_add_f32_e32 v61, v72, v53
  3bfc: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  3c04: v_rcp_f32_e32 v60, v58
  3c08: v_add_f32_e32 v58, v68, v55
  3c0c: v_mul_legacy_f32_e32 v58, v58, v60
  3c10: v_mul_legacy_f32_e32 v59, v59, v60
  3c14: v_mul_legacy_f32_e32 v61, v61, v60
  3c18: s_mov_b64 exec, s[0:1]
  3c1c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  3c24: v_cmp_eq_u32_e32 vcc, 0, v7
  3c28: v_mov_b32_e32 v64, v55
  3c2c: v_mov_b32_e32 v62, v54
  3c30: v_mov_b32_e32 v60, v53
  3c34: s_xor_b64 s[0:1], s[0:1], -1
  3c38: s_or_b64 s[0:1], s[0:1], vcc
  3c3c: s_and_saveexec_b64 s[0:1], s[0:1]
  3c40: v_cmp_eq_u32_e32 vcc, -1, v56
  3c44: v_add_f32_e32 v62, v68, v55
  3c48: v_add_f32_e32 v63, v70, v54
  3c4c: v_add_f32_e32 v65, v72, v53
  3c50: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  3c58: v_rcp_f32_e32 v60, v60
  3c5c: v_mul_legacy_f32_e32 v64, v62, v60
  3c60: v_mul_legacy_f32_e32 v62, v63, v60
  3c64: v_mul_legacy_f32_e32 v60, v65, v60
  3c68: s_mov_b64 exec, s[0:1]
  3c6c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  3c74: v_cmp_eq_u32_e32 vcc, 0, v8
  3c78: v_mov_b32_e32 v67, v55
  3c7c: v_mov_b32_e32 v65, v54
  3c80: v_mov_b32_e32 v63, v53
  3c84: s_xor_b64 s[0:1], s[0:1], -1
  3c88: s_or_b64 s[0:1], s[0:1], vcc
  3c8c: s_and_saveexec_b64 s[0:1], s[0:1]
  3c90: v_cmp_eq_u32_e32 vcc, -1, v56
  3c94: v_add_f32_e32 v65, v68, v55
  3c98: v_add_f32_e32 v66, v70, v54
  3c9c: v_add_f32_e32 v69, v72, v53
  3ca0: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  3ca8: v_rcp_f32_e32 v63, v63
  3cac: v_mul_legacy_f32_e32 v67, v65, v63
  3cb0: v_mul_legacy_f32_e32 v65, v66, v63
  3cb4: v_mul_legacy_f32_e32 v63, v69, v63
  3cb8: s_mov_b64 exec, s[0:1]
  3cbc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  3cc4: v_cmp_eq_u32_e32 vcc, 0, v9
  3cc8: v_mov_b32_e32 v71, v55
  3ccc: v_mov_b32_e32 v69, v54
  3cd0: v_mov_b32_e32 v66, v53
  3cd4: s_xor_b64 s[0:1], s[0:1], -1
  3cd8: s_or_b64 s[0:1], s[0:1], vcc
  3cdc: s_and_saveexec_b64 s[0:1], s[0:1]
  3ce0: v_cmp_eq_u32_e32 vcc, -1, v56
  3ce4: v_add_f32_e32 v69, v70, v54
  3ce8: v_add_f32_e32 v68, v68, v55
  3cec: v_add_f32_e32 v70, v72, v53
  3cf0: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  3cf8: v_rcp_f32_e32 v66, v66
  3cfc: v_mul_legacy_f32_e32 v71, v68, v66
  3d00: v_mul_legacy_f32_e32 v69, v69, v66
  3d04: v_mul_legacy_f32_e32 v66, v70, v66
  3d08: s_mov_b64 exec, s[0:1]
  3d0c: v_cmp_eq_u32_e32 vcc, -1, v56
  3d10: v_mov_b32_e32 v73, v52
  3d14: s_xor_b64 s[0:1], vcc, -1
  3d18: s_and_saveexec_b64 s[0:1], s[0:1]
  3d1c: s_cbranch_execz 12                                   ; -> L_3d50
  3d20: s_load_dwordx8 s[16:23], s[72:73], 64
  3d28: s_waitcnt lgkmcnt(0)
  3d2c: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  3d38: s_waitcnt vmcnt(0)
  3d3c: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  3d44: v_cmp_le_f32_e32 vcc, 0, v68
  3d48: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_3d50:
  3d50: s_mov_b64 exec, s[2:3]
  3d54: v_mov_b32_e32 v68, v61
  3d58: v_mov_b32_e32 v70, v59
  3d5c: v_mov_b32_e32 v72, v58
L_3d60:
  3d60: s_mov_b64 exec, s[42:43]
L_3d64:
  3d64: s_andn2_b64 exec, s[40:41], exec
  3d68: s_cbranch_execz 0x321                                ; -> L_49f0
  3d6c: v_cvt_f32_i32_e32 v58, v57
  3d70: v_cvt_f32_i32_e32 v59, v74
  3d74: v_cmp_le_f32_e32 vcc, s92, v58
  3d78: v_cmp_le_f32_e64 s[0:1], s93, v59
  3d80: s_or_b64 s[0:1], vcc, s[0:1]
  3d84: s_and_saveexec_b64 s[42:43], s[0:1]
  3d88: s_cbranch_execz 0xda                                 ; -> L_40f4
  3d8c: v_add_nc_u32_e32 v74, -1, v11
  3d90: v_mov_b32_e32 v73, v52
  3d94: v_mov_b32_e32 v58, v55
  3d98: v_mov_b32_e32 v59, v54
  3d9c: v_mov_b32_e32 v61, v53
  3da0: v_or_b32_e32 v75, v74, v10
  3da4: v_mov_b32_e32 v66, v53
  3da8: v_mov_b32_e32 v63, v53
  3dac: v_mov_b32_e32 v60, v53
  3db0: v_mov_b32_e32 v68, v53
  3db4: v_mov_b32_e32 v69, v54
  3db8: v_mov_b32_e32 v65, v54
  3dbc: v_mov_b32_e32 v62, v54
  3dc0: v_mov_b32_e32 v70, v54
  3dc4: v_mov_b32_e32 v71, v55
  3dc8: v_mov_b32_e32 v67, v55
  3dcc: v_mov_b32_e32 v64, v55
  3dd0: v_mov_b32_e32 v72, v55
  3dd4: s_mov_b64 s[44:45], exec
  3dd8: v_cmpx_lt_i32_e32 -1, v75
  3ddc: s_cbranch_execz 0xc4                                 ; -> L_40f0
  3de0: v_cvt_f32_i32_e32 v58, v10
  3de4: v_cvt_f32_i32_e32 v59, v74
  3de8: v_mov_b32_e32 v73, v52
  3dec: v_mov_b32_e32 v61, v53
  3df0: v_mov_b32_e32 v66, v53
  3df4: v_cmp_gt_f32_e32 vcc, s92, v58
  3df8: v_cmp_gt_f32_e64 s[0:1], s93, v59
  3e00: v_mov_b32_e32 v58, v55
  3e04: v_mov_b32_e32 v59, v54
  3e08: v_mov_b32_e32 v63, v53
  3e0c: v_mov_b32_e32 v60, v53
  3e10: v_mov_b32_e32 v68, v53
  3e14: v_mov_b32_e32 v69, v54
  3e18: v_mov_b32_e32 v65, v54
  3e1c: v_mov_b32_e32 v62, v54
  3e20: v_mov_b32_e32 v70, v54
  3e24: v_mov_b32_e32 v71, v55
  3e28: v_mov_b32_e32 v67, v55
  3e2c: v_mov_b32_e32 v64, v55
  3e30: v_mov_b32_e32 v72, v55
  3e34: s_and_b64 s[0:1], vcc, s[0:1]
  3e38: s_and_saveexec_b64 s[46:47], s[0:1]
  3e3c: s_cbranch_execz 0xac                                 ; -> L_40f0
  3e40: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  3e4c: v_mov_b32_e32 v73, v52
  3e50: v_mov_b32_e32 v58, v55
  3e54: v_mov_b32_e32 v59, v54
  3e58: v_mov_b32_e32 v61, v53
  3e5c: v_mov_b32_e32 v66, v53
  3e60: v_mov_b32_e32 v63, v53
  3e64: v_mov_b32_e32 v60, v53
  3e68: v_mov_b32_e32 v68, v53
  3e6c: v_mov_b32_e32 v69, v54
  3e70: v_mov_b32_e32 v65, v54
  3e74: v_mov_b32_e32 v62, v54
  3e78: v_mov_b32_e32 v70, v54
  3e7c: v_mov_b32_e32 v71, v55
  3e80: v_mov_b32_e32 v67, v55
  3e84: v_mov_b32_e32 v72, v55
  3e88: s_mov_b64 s[60:61], exec
  3e8c: s_waitcnt vmcnt(0)
  3e90: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  3e98: v_mov_b32_e32 v64, v55
  3e9c: v_cmpx_eq_u32_e32 0, v75
  3ea0: s_cbranch_execz 0x93                                 ; -> L_40f0
  3ea4: s_nop 0
  3ea8: s_nop 0
  3eac: s_nop 0
  3eb0: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  3ebc: v_mov_b32_e32 v73, v52
  3ec0: v_mov_b32_e32 v58, v55
  3ec4: v_mov_b32_e32 v59, v54
  3ec8: v_mov_b32_e32 v61, v53
  3ecc: v_mov_b32_e32 v66, v53
  3ed0: v_mov_b32_e32 v63, v53
  3ed4: v_mov_b32_e32 v60, v53
  3ed8: v_mov_b32_e32 v69, v54
  3edc: v_mov_b32_e32 v65, v54
  3ee0: v_mov_b32_e32 v62, v54
  3ee4: v_mov_b32_e32 v71, v55
  3ee8: v_mov_b32_e32 v67, v55
  3eec: v_mov_b32_e32 v64, v55
  3ef0: s_waitcnt vmcnt(0)
  3ef4: v_cmp_lg_f32_e32 vcc, 0, v75
  3ef8: v_cmp_lg_f32_e64 s[0:1], 0, v76
  3f00: v_cmp_lg_f32_e64 s[2:3], 0, v77
  3f08: s_or_b64 s[0:1], vcc, s[0:1]
  3f0c: s_or_b64 s[0:1], s[2:3], s[0:1]
  3f10: s_and_saveexec_b64 s[2:3], s[0:1]
  3f14: s_cbranch_execz 0x72                                 ; -> L_40e0
  3f18: s_buffer_load_dword s16, s[48:51], null
  3f20: v_cmp_eq_u32_e32 vcc, -1, v56
  3f24: s_xor_b64 s[0:1], vcc, -1
  3f28: v_cmp_eq_u32_e32 vcc, 0, v6
  3f2c: s_or_b64 s[0:1], s[0:1], vcc
  3f30: s_waitcnt lgkmcnt(0)
  3f34: v_mul_legacy_f32_e32 v58, s16, v76
  3f38: v_mul_legacy_f32_e32 v60, s16, v75
  3f3c: v_mul_legacy_f32_e32 v61, s16, v77
  3f40: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  3f48: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  3f50: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  3f58: v_fma_f32 v59, v59, v96, 1.0
  3f60: v_rcp_f32_e32 v59, v59
  3f64: v_mul_legacy_f32_e32 v70, v58, v59
  3f68: v_mul_legacy_f32_e32 v72, v61, v59
  3f6c: v_mul_legacy_f32_e32 v68, v60, v59
  3f70: v_mov_b32_e32 v58, v55
  3f74: v_mov_b32_e32 v59, v54
  3f78: v_mov_b32_e32 v61, v53
  3f7c: s_and_saveexec_b64 s[0:1], s[0:1]
  3f80: v_cmp_eq_u32_e32 vcc, -1, v56
  3f84: v_add_f32_e32 v59, v70, v54
  3f88: v_add_f32_e32 v61, v72, v53
  3f8c: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  3f94: v_rcp_f32_e32 v60, v58
  3f98: v_add_f32_e32 v58, v68, v55
  3f9c: v_mul_legacy_f32_e32 v58, v58, v60
  3fa0: v_mul_legacy_f32_e32 v59, v59, v60
  3fa4: v_mul_legacy_f32_e32 v61, v61, v60
  3fa8: s_mov_b64 exec, s[0:1]
  3fac: v_cmp_eq_u32_e64 s[0:1], -1, v56
  3fb4: v_cmp_eq_u32_e32 vcc, 0, v7
  3fb8: v_mov_b32_e32 v64, v55
  3fbc: v_mov_b32_e32 v62, v54
  3fc0: v_mov_b32_e32 v60, v53
  3fc4: s_xor_b64 s[0:1], s[0:1], -1
  3fc8: s_or_b64 s[0:1], s[0:1], vcc
  3fcc: s_and_saveexec_b64 s[0:1], s[0:1]
  3fd0: v_cmp_eq_u32_e32 vcc, -1, v56
  3fd4: v_add_f32_e32 v62, v68, v55
  3fd8: v_add_f32_e32 v63, v70, v54
  3fdc: v_add_f32_e32 v65, v72, v53
  3fe0: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  3fe8: v_rcp_f32_e32 v60, v60
  3fec: v_mul_legacy_f32_e32 v64, v62, v60
  3ff0: v_mul_legacy_f32_e32 v62, v63, v60
  3ff4: v_mul_legacy_f32_e32 v60, v65, v60
  3ff8: s_mov_b64 exec, s[0:1]
  3ffc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  4004: v_cmp_eq_u32_e32 vcc, 0, v8
  4008: v_mov_b32_e32 v67, v55
  400c: v_mov_b32_e32 v65, v54
  4010: v_mov_b32_e32 v63, v53
  4014: s_xor_b64 s[0:1], s[0:1], -1
  4018: s_or_b64 s[0:1], s[0:1], vcc
  401c: s_and_saveexec_b64 s[0:1], s[0:1]
  4020: v_cmp_eq_u32_e32 vcc, -1, v56
  4024: v_add_f32_e32 v65, v68, v55
  4028: v_add_f32_e32 v66, v70, v54
  402c: v_add_f32_e32 v69, v72, v53
  4030: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  4038: v_rcp_f32_e32 v63, v63
  403c: v_mul_legacy_f32_e32 v67, v65, v63
  4040: v_mul_legacy_f32_e32 v65, v66, v63
  4044: v_mul_legacy_f32_e32 v63, v69, v63
  4048: s_mov_b64 exec, s[0:1]
  404c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  4054: v_cmp_eq_u32_e32 vcc, 0, v9
  4058: v_mov_b32_e32 v71, v55
  405c: v_mov_b32_e32 v69, v54
  4060: v_mov_b32_e32 v66, v53
  4064: s_xor_b64 s[0:1], s[0:1], -1
  4068: s_or_b64 s[0:1], s[0:1], vcc
  406c: s_and_saveexec_b64 s[0:1], s[0:1]
  4070: v_cmp_eq_u32_e32 vcc, -1, v56
  4074: v_add_f32_e32 v69, v70, v54
  4078: v_add_f32_e32 v68, v68, v55
  407c: v_add_f32_e32 v70, v72, v53
  4080: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  4088: v_rcp_f32_e32 v66, v66
  408c: v_mul_legacy_f32_e32 v71, v68, v66
  4090: v_mul_legacy_f32_e32 v69, v69, v66
  4094: v_mul_legacy_f32_e32 v66, v70, v66
  4098: s_mov_b64 exec, s[0:1]
  409c: v_cmp_eq_u32_e32 vcc, -1, v56
  40a0: v_mov_b32_e32 v73, v52
  40a4: s_xor_b64 s[0:1], vcc, -1
  40a8: s_and_saveexec_b64 s[0:1], s[0:1]
  40ac: s_cbranch_execz 12                                   ; -> L_40e0
  40b0: s_load_dwordx8 s[16:23], s[72:73], 64
  40b8: s_waitcnt lgkmcnt(0)
  40bc: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  40c8: s_waitcnt vmcnt(0)
  40cc: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  40d4: v_cmp_le_f32_e32 vcc, 0, v68
  40d8: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_40e0:
  40e0: s_mov_b64 exec, s[2:3]
  40e4: v_mov_b32_e32 v68, v61
  40e8: v_mov_b32_e32 v70, v59
  40ec: v_mov_b32_e32 v72, v58
L_40f0:
  40f0: s_mov_b64 exec, s[44:45]
L_40f4:
  40f4: s_andn2_b64 exec, s[42:43], exec
  40f8: s_cbranch_execz 0x23d                                ; -> L_49f0
  40fc: image_load v58, [v57,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  4108: s_mov_b64 s[44:45], exec
  410c: s_waitcnt vmcnt(0)
  4110: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  4118: v_cmpx_eq_u32_e32 0, v58
  411c: s_cbranch_execz 0x162                                ; -> L_46a8
  4120: s_nop 0
  4124: s_nop 0
  4128: s_nop 0
  412c: image_load v[58:60], [v57,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  4138: s_waitcnt vmcnt(0)
  413c: v_cmp_lg_f32_e32 vcc, 0, v58
  4140: v_cmp_lg_f32_e64 s[0:1], 0, v59
  4148: v_cmp_lg_f32_e64 s[2:3], 0, v60
  4150: s_or_b64 s[0:1], vcc, s[0:1]
  4154: s_or_b64 s[0:1], s[2:3], s[0:1]
  4158: s_and_saveexec_b64 s[46:47], s[0:1]
  415c: s_cbranch_execz 0x76                                 ; -> L_4338
  4160: s_buffer_load_dword s2, s[48:51], null
  4168: v_cmp_eq_u32_e32 vcc, -1, v56
  416c: v_mov_b32_e32 v72, v55
  4170: v_mov_b32_e32 v70, v54
  4174: v_mov_b32_e32 v68, v53
  4178: s_xor_b64 s[0:1], vcc, -1
  417c: v_cmp_eq_u32_e32 vcc, 0, v6
  4180: s_or_b64 s[0:1], s[0:1], vcc
  4184: s_waitcnt lgkmcnt(0)
  4188: v_mul_legacy_f32_e32 v59, s2, v59
  418c: v_mul_legacy_f32_e32 v58, s2, v58
  4190: v_mul_legacy_f32_e32 v60, s2, v60
  4194: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  419c: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  41a4: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  41ac: v_fma_f32 v61, v61, v96, 1.0
  41b4: v_rcp_f32_e32 v61, v61
  41b8: v_mul_legacy_f32_e32 v73, v58, v61
  41bc: v_mul_legacy_f32_e32 v75, v59, v61
  41c0: v_mul_legacy_f32_e32 v76, v60, v61
  41c4: s_and_saveexec_b64 s[0:1], s[0:1]
  41c8: v_cmp_eq_u32_e32 vcc, -1, v56
  41cc: v_add_f32_e32 v59, v73, v55
  41d0: v_add_f32_e32 v60, v75, v54
  41d4: v_add_f32_e32 v61, v76, v53
  41d8: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  41e0: v_rcp_f32_e32 v58, v58
  41e4: v_mul_legacy_f32_e32 v72, v59, v58
  41e8: v_mul_legacy_f32_e32 v70, v60, v58
  41ec: v_mul_legacy_f32_e32 v68, v61, v58
  41f0: s_mov_b64 exec, s[0:1]
  41f4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  41fc: v_cmp_eq_u32_e32 vcc, 0, v7
  4200: v_mov_b32_e32 v61, v68
  4204: v_mov_b32_e32 v59, v70
  4208: v_mov_b32_e32 v58, v72
  420c: v_mov_b32_e32 v64, v55
  4210: v_mov_b32_e32 v62, v54
  4214: v_mov_b32_e32 v60, v53
  4218: s_xor_b64 s[0:1], s[0:1], -1
  421c: s_or_b64 s[0:1], s[0:1], vcc
  4220: s_and_saveexec_b64 s[0:1], s[0:1]
  4224: v_cmp_eq_u32_e32 vcc, -1, v56
  4228: v_add_f32_e32 v62, v73, v55
  422c: v_add_f32_e32 v63, v75, v54
  4230: v_add_f32_e32 v65, v76, v53
  4234: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  423c: v_rcp_f32_e32 v60, v60
  4240: v_mul_legacy_f32_e32 v64, v62, v60
  4244: v_mul_legacy_f32_e32 v62, v63, v60
  4248: v_mul_legacy_f32_e32 v60, v65, v60
  424c: s_mov_b64 exec, s[0:1]
  4250: v_cmp_eq_u32_e64 s[0:1], -1, v56
  4258: v_cmp_eq_u32_e32 vcc, 0, v8
  425c: v_mov_b32_e32 v67, v55
  4260: v_mov_b32_e32 v65, v54
  4264: v_mov_b32_e32 v63, v53
  4268: s_xor_b64 s[0:1], s[0:1], -1
  426c: s_or_b64 s[0:1], s[0:1], vcc
  4270: s_and_saveexec_b64 s[0:1], s[0:1]
  4274: v_cmp_eq_u32_e32 vcc, -1, v56
  4278: v_add_f32_e32 v65, v73, v55
  427c: v_add_f32_e32 v66, v75, v54
  4280: v_add_f32_e32 v69, v76, v53
  4284: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  428c: v_rcp_f32_e32 v63, v63
  4290: v_mul_legacy_f32_e32 v67, v65, v63
  4294: v_mul_legacy_f32_e32 v65, v66, v63
  4298: v_mul_legacy_f32_e32 v63, v69, v63
  429c: s_mov_b64 exec, s[0:1]
  42a0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  42a8: v_cmp_eq_u32_e32 vcc, 0, v9
  42ac: v_mov_b32_e32 v71, v55
  42b0: v_mov_b32_e32 v69, v54
  42b4: v_mov_b32_e32 v66, v53
  42b8: s_xor_b64 s[0:1], s[0:1], -1
  42bc: s_or_b64 s[0:1], s[0:1], vcc
  42c0: s_and_saveexec_b64 s[0:1], s[0:1]
  42c4: v_cmp_eq_u32_e32 vcc, -1, v56
  42c8: v_add_f32_e32 v69, v73, v55
  42cc: v_add_f32_e32 v73, v75, v54
  42d0: v_add_f32_e32 v75, v76, v53
  42d4: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  42dc: v_rcp_f32_e32 v66, v66
  42e0: v_mul_legacy_f32_e32 v71, v69, v66
  42e4: v_mul_legacy_f32_e32 v69, v73, v66
  42e8: v_mul_legacy_f32_e32 v66, v75, v66
  42ec: s_mov_b64 exec, s[0:1]
  42f0: v_cmp_eq_u32_e32 vcc, -1, v56
  42f4: v_mov_b32_e32 v73, v52
  42f8: s_xor_b64 s[0:1], vcc, -1
  42fc: s_and_saveexec_b64 s[0:1], s[0:1]
  4300: s_cbranch_execz 12                                   ; -> L_4334
  4304: s_load_dwordx8 s[16:23], s[72:73], 64
  430c: s_waitcnt lgkmcnt(0)
  4310: image_load v57, [v57,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  431c: s_waitcnt vmcnt(0)
  4320: v_min_f32_e32 v73, 0x461c4000, v57                   ; 0x461c4000=10000f
  4328: v_cmp_le_f32_e32 vcc, 0, v57
  432c: v_cndmask_b32_e32 v73, 0x461c4000, v73, vcc          ; 0x461c4000=10000f
L_4334:
  4334: s_mov_b64 exec, s[0:1]
L_4338:
  4338: s_andn2_b64 exec, s[46:47], exec
  433c: s_cbranch_execz 0xd9                                 ; -> L_46a4
  4340: v_add_nc_u32_e32 v57, -1, v11
  4344: v_mov_b32_e32 v73, v52
  4348: v_mov_b32_e32 v58, v55
  434c: v_mov_b32_e32 v59, v54
  4350: v_mov_b32_e32 v61, v53
  4354: v_or_b32_e32 v74, v57, v10
  4358: v_mov_b32_e32 v66, v53
  435c: v_mov_b32_e32 v63, v53
  4360: v_mov_b32_e32 v60, v53
  4364: v_mov_b32_e32 v68, v53
  4368: v_mov_b32_e32 v69, v54
  436c: v_mov_b32_e32 v65, v54
  4370: v_mov_b32_e32 v62, v54
  4374: v_mov_b32_e32 v70, v54
  4378: v_mov_b32_e32 v71, v55
  437c: v_mov_b32_e32 v67, v55
  4380: v_mov_b32_e32 v64, v55
  4384: v_mov_b32_e32 v72, v55
  4388: s_mov_b64 s[60:61], exec
  438c: v_cmpx_lt_i32_e32 -1, v74
  4390: s_cbranch_execz 0xc4                                 ; -> L_46a4
  4394: v_cvt_f32_i32_e32 v58, v10
  4398: v_cvt_f32_i32_e32 v59, v57
  439c: v_mov_b32_e32 v73, v52
  43a0: v_mov_b32_e32 v61, v53
  43a4: v_mov_b32_e32 v66, v53
  43a8: v_cmp_gt_f32_e32 vcc, s92, v58
  43ac: v_cmp_gt_f32_e64 s[0:1], s93, v59
  43b4: v_mov_b32_e32 v58, v55
  43b8: v_mov_b32_e32 v59, v54
  43bc: v_mov_b32_e32 v63, v53
  43c0: v_mov_b32_e32 v60, v53
  43c4: v_mov_b32_e32 v68, v53
  43c8: v_mov_b32_e32 v69, v54
  43cc: v_mov_b32_e32 v65, v54
  43d0: v_mov_b32_e32 v62, v54
  43d4: v_mov_b32_e32 v70, v54
  43d8: v_mov_b32_e32 v71, v55
  43dc: v_mov_b32_e32 v67, v55
  43e0: v_mov_b32_e32 v64, v55
  43e4: v_mov_b32_e32 v72, v55
  43e8: s_and_b64 s[0:1], vcc, s[0:1]
  43ec: s_and_saveexec_b64 s[74:75], s[0:1]
  43f0: s_cbranch_execz 0xac                                 ; -> L_46a4
  43f4: image_load v64, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  4400: v_mov_b32_e32 v73, v52
  4404: v_mov_b32_e32 v58, v55
  4408: v_mov_b32_e32 v59, v54
  440c: v_mov_b32_e32 v61, v53
  4410: v_mov_b32_e32 v66, v53
  4414: v_mov_b32_e32 v63, v53
  4418: v_mov_b32_e32 v60, v53
  441c: v_mov_b32_e32 v68, v53
  4420: v_mov_b32_e32 v69, v54
  4424: v_mov_b32_e32 v65, v54
  4428: v_mov_b32_e32 v62, v54
  442c: v_mov_b32_e32 v70, v54
  4430: v_mov_b32_e32 v71, v55
  4434: v_mov_b32_e32 v67, v55
  4438: v_mov_b32_e32 v72, v55
  443c: s_mov_b64 s[76:77], exec
  4440: s_waitcnt vmcnt(0)
  4444: v_and_b32_e32 v74, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  444c: v_mov_b32_e32 v64, v55
  4450: v_cmpx_eq_u32_e32 0, v74
  4454: s_cbranch_execz 0x93                                 ; -> L_46a4
  4458: s_nop 0
  445c: s_nop 0
  4460: s_nop 0
  4464: image_load v[74:76], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  4470: v_mov_b32_e32 v73, v52
  4474: v_mov_b32_e32 v58, v55
  4478: v_mov_b32_e32 v59, v54
  447c: v_mov_b32_e32 v61, v53
  4480: v_mov_b32_e32 v66, v53
  4484: v_mov_b32_e32 v63, v53
  4488: v_mov_b32_e32 v60, v53
  448c: v_mov_b32_e32 v69, v54
  4490: v_mov_b32_e32 v65, v54
  4494: v_mov_b32_e32 v62, v54
  4498: v_mov_b32_e32 v71, v55
  449c: v_mov_b32_e32 v67, v55
  44a0: v_mov_b32_e32 v64, v55
  44a4: s_waitcnt vmcnt(0)
  44a8: v_cmp_lg_f32_e32 vcc, 0, v74
  44ac: v_cmp_lg_f32_e64 s[0:1], 0, v75
  44b4: v_cmp_lg_f32_e64 s[2:3], 0, v76
  44bc: s_or_b64 s[0:1], vcc, s[0:1]
  44c0: s_or_b64 s[0:1], s[2:3], s[0:1]
  44c4: s_and_saveexec_b64 s[2:3], s[0:1]
  44c8: s_cbranch_execz 0x72                                 ; -> L_4694
  44cc: s_buffer_load_dword s16, s[48:51], null
  44d4: v_cmp_eq_u32_e32 vcc, -1, v56
  44d8: s_xor_b64 s[0:1], vcc, -1
  44dc: v_cmp_eq_u32_e32 vcc, 0, v6
  44e0: s_or_b64 s[0:1], s[0:1], vcc
  44e4: s_waitcnt lgkmcnt(0)
  44e8: v_mul_legacy_f32_e32 v58, s16, v75
  44ec: v_mul_legacy_f32_e32 v60, s16, v74
  44f0: v_mul_legacy_f32_e32 v61, s16, v76
  44f4: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  44fc: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  4504: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  450c: v_fma_f32 v59, v59, v96, 1.0
  4514: v_rcp_f32_e32 v59, v59
  4518: v_mul_legacy_f32_e32 v70, v58, v59
  451c: v_mul_legacy_f32_e32 v72, v61, v59
  4520: v_mul_legacy_f32_e32 v68, v60, v59
  4524: v_mov_b32_e32 v58, v55
  4528: v_mov_b32_e32 v59, v54
  452c: v_mov_b32_e32 v61, v53
  4530: s_and_saveexec_b64 s[0:1], s[0:1]
  4534: v_cmp_eq_u32_e32 vcc, -1, v56
  4538: v_add_f32_e32 v59, v70, v54
  453c: v_add_f32_e32 v61, v72, v53
  4540: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  4548: v_rcp_f32_e32 v60, v58
  454c: v_add_f32_e32 v58, v68, v55
  4550: v_mul_legacy_f32_e32 v58, v58, v60
  4554: v_mul_legacy_f32_e32 v59, v59, v60
  4558: v_mul_legacy_f32_e32 v61, v61, v60
  455c: s_mov_b64 exec, s[0:1]
  4560: v_cmp_eq_u32_e64 s[0:1], -1, v56
  4568: v_cmp_eq_u32_e32 vcc, 0, v7
  456c: v_mov_b32_e32 v64, v55
  4570: v_mov_b32_e32 v62, v54
  4574: v_mov_b32_e32 v60, v53
  4578: s_xor_b64 s[0:1], s[0:1], -1
  457c: s_or_b64 s[0:1], s[0:1], vcc
  4580: s_and_saveexec_b64 s[0:1], s[0:1]
  4584: v_cmp_eq_u32_e32 vcc, -1, v56
  4588: v_add_f32_e32 v62, v68, v55
  458c: v_add_f32_e32 v63, v70, v54
  4590: v_add_f32_e32 v65, v72, v53
  4594: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  459c: v_rcp_f32_e32 v60, v60
  45a0: v_mul_legacy_f32_e32 v64, v62, v60
  45a4: v_mul_legacy_f32_e32 v62, v63, v60
  45a8: v_mul_legacy_f32_e32 v60, v65, v60
  45ac: s_mov_b64 exec, s[0:1]
  45b0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  45b8: v_cmp_eq_u32_e32 vcc, 0, v8
  45bc: v_mov_b32_e32 v67, v55
  45c0: v_mov_b32_e32 v65, v54
  45c4: v_mov_b32_e32 v63, v53
  45c8: s_xor_b64 s[0:1], s[0:1], -1
  45cc: s_or_b64 s[0:1], s[0:1], vcc
  45d0: s_and_saveexec_b64 s[0:1], s[0:1]
  45d4: v_cmp_eq_u32_e32 vcc, -1, v56
  45d8: v_add_f32_e32 v65, v68, v55
  45dc: v_add_f32_e32 v66, v70, v54
  45e0: v_add_f32_e32 v69, v72, v53
  45e4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  45ec: v_rcp_f32_e32 v63, v63
  45f0: v_mul_legacy_f32_e32 v67, v65, v63
  45f4: v_mul_legacy_f32_e32 v65, v66, v63
  45f8: v_mul_legacy_f32_e32 v63, v69, v63
  45fc: s_mov_b64 exec, s[0:1]
  4600: v_cmp_eq_u32_e64 s[0:1], -1, v56
  4608: v_cmp_eq_u32_e32 vcc, 0, v9
  460c: v_mov_b32_e32 v71, v55
  4610: v_mov_b32_e32 v69, v54
  4614: v_mov_b32_e32 v66, v53
  4618: s_xor_b64 s[0:1], s[0:1], -1
  461c: s_or_b64 s[0:1], s[0:1], vcc
  4620: s_and_saveexec_b64 s[0:1], s[0:1]
  4624: v_cmp_eq_u32_e32 vcc, -1, v56
  4628: v_add_f32_e32 v69, v70, v54
  462c: v_add_f32_e32 v68, v68, v55
  4630: v_add_f32_e32 v70, v72, v53
  4634: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  463c: v_rcp_f32_e32 v66, v66
  4640: v_mul_legacy_f32_e32 v71, v68, v66
  4644: v_mul_legacy_f32_e32 v69, v69, v66
  4648: v_mul_legacy_f32_e32 v66, v70, v66
  464c: s_mov_b64 exec, s[0:1]
  4650: v_cmp_eq_u32_e32 vcc, -1, v56
  4654: v_mov_b32_e32 v73, v52
  4658: s_xor_b64 s[0:1], vcc, -1
  465c: s_and_saveexec_b64 s[0:1], s[0:1]
  4660: s_cbranch_execz 12                                   ; -> L_4694
  4664: s_load_dwordx8 s[16:23], s[72:73], 64
  466c: s_waitcnt lgkmcnt(0)
  4670: image_load v57, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  467c: s_waitcnt vmcnt(0)
  4680: v_min_f32_e32 v68, 0x461c4000, v57                   ; 0x461c4000=10000f
  4688: v_cmp_le_f32_e32 vcc, 0, v57
  468c: v_cndmask_b32_e32 v73, 0x461c4000, v68, vcc          ; 0x461c4000=10000f
L_4694:
  4694: s_mov_b64 exec, s[2:3]
  4698: v_mov_b32_e32 v68, v61
  469c: v_mov_b32_e32 v70, v59
  46a0: v_mov_b32_e32 v72, v58
L_46a4:
  46a4: s_mov_b64 exec, s[46:47]
L_46a8:
  46a8: s_andn2_b64 exec, s[44:45], exec
  46ac: s_cbranch_execz 0xd0                                 ; -> L_49f0
  46b0: v_add_nc_u32_e32 v57, -1, v11
  46b4: v_mov_b32_e32 v66, v53
  46b8: v_mov_b32_e32 v63, v53
  46bc: v_mov_b32_e32 v60, v53
  46c0: v_mov_b32_e32 v68, v53
  46c4: v_or_b32_e32 v58, v57, v10
  46c8: v_mov_b32_e32 v69, v54
  46cc: v_mov_b32_e32 v65, v54
  46d0: v_mov_b32_e32 v62, v54
  46d4: v_mov_b32_e32 v70, v54
  46d8: v_mov_b32_e32 v71, v55
  46dc: v_mov_b32_e32 v67, v55
  46e0: v_mov_b32_e32 v64, v55
  46e4: v_mov_b32_e32 v72, v55
  46e8: s_mov_b64 s[46:47], exec
  46ec: v_cmpx_lt_i32_e32 -1, v58
  46f0: s_cbranch_execz 0xba                                 ; -> L_49dc
  46f4: v_cvt_f32_i32_e32 v58, v10
  46f8: v_cvt_f32_i32_e32 v59, v57
  46fc: v_mov_b32_e32 v66, v53
  4700: v_mov_b32_e32 v63, v53
  4704: v_mov_b32_e32 v60, v53
  4708: v_cmp_gt_f32_e32 vcc, s92, v58
  470c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  4714: v_mov_b32_e32 v68, v53
  4718: v_mov_b32_e32 v69, v54
  471c: v_mov_b32_e32 v65, v54
  4720: v_mov_b32_e32 v62, v54
  4724: v_mov_b32_e32 v70, v54
  4728: v_mov_b32_e32 v71, v55
  472c: v_mov_b32_e32 v67, v55
  4730: v_mov_b32_e32 v64, v55
  4734: v_mov_b32_e32 v72, v55
  4738: s_and_b64 s[0:1], vcc, s[0:1]
  473c: s_and_saveexec_b64 s[60:61], s[0:1]
  4740: s_cbranch_execz 0xa6                                 ; -> L_49dc
  4744: image_load v58, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  4750: v_mov_b32_e32 v66, v53
  4754: v_mov_b32_e32 v63, v53
  4758: v_mov_b32_e32 v60, v53
  475c: v_mov_b32_e32 v68, v53
  4760: v_mov_b32_e32 v69, v54
  4764: v_mov_b32_e32 v65, v54
  4768: v_mov_b32_e32 v62, v54
  476c: v_mov_b32_e32 v70, v54
  4770: v_mov_b32_e32 v71, v55
  4774: v_mov_b32_e32 v67, v55
  4778: v_mov_b32_e32 v64, v55
  477c: v_mov_b32_e32 v72, v55
  4780: s_mov_b64 s[74:75], exec
  4784: s_waitcnt vmcnt(0)
  4788: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  4790: v_cmpx_eq_u32_e32 0, v58
  4794: s_cbranch_execz 0x91                                 ; -> L_49dc
  4798: s_nop 0
  479c: s_nop 0
  47a0: s_nop 0
  47a4: image_load v[73:75], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  47b0: v_mov_b32_e32 v72, v55
  47b4: v_mov_b32_e32 v70, v54
  47b8: v_mov_b32_e32 v68, v53
  47bc: v_mov_b32_e32 v66, v53
  47c0: v_mov_b32_e32 v63, v53
  47c4: v_mov_b32_e32 v60, v53
  47c8: v_mov_b32_e32 v69, v54
  47cc: v_mov_b32_e32 v65, v54
  47d0: v_mov_b32_e32 v62, v54
  47d4: v_mov_b32_e32 v71, v55
  47d8: v_mov_b32_e32 v67, v55
  47dc: v_mov_b32_e32 v64, v55
  47e0: s_waitcnt vmcnt(0)
  47e4: v_cmp_lg_f32_e32 vcc, 0, v73
  47e8: v_cmp_lg_f32_e64 s[0:1], 0, v74
  47f0: v_cmp_lg_f32_e64 s[2:3], 0, v75
  47f8: s_or_b64 s[0:1], vcc, s[0:1]
  47fc: s_or_b64 s[0:1], s[2:3], s[0:1]
  4800: s_and_saveexec_b64 s[2:3], s[0:1]
  4804: s_cbranch_execz 0x71                                 ; -> L_49cc
  4808: s_buffer_load_dword s16, s[48:51], null
  4810: v_cmp_eq_u32_e32 vcc, -1, v56
  4814: v_mov_b32_e32 v72, v55
  4818: v_mov_b32_e32 v70, v54
  481c: v_mov_b32_e32 v68, v53
  4820: s_xor_b64 s[0:1], vcc, -1
  4824: v_cmp_eq_u32_e32 vcc, 0, v6
  4828: s_or_b64 s[0:1], s[0:1], vcc
  482c: s_waitcnt lgkmcnt(0)
  4830: v_mul_legacy_f32_e32 v59, s16, v74
  4834: v_mul_legacy_f32_e32 v60, s16, v73
  4838: v_mul_legacy_f32_e32 v61, s16, v75
  483c: v_mul_legacy_f32_e32 v58, 0x3f372474, v59            ; 0x3f372474=0.7154f
  4844: v_fmac_f32_e32 v58, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  484c: v_fmac_f32_e32 v58, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  4854: v_fma_f32 v58, v58, v96, 1.0
  485c: v_rcp_f32_e32 v62, v58
  4860: v_mul_legacy_f32_e32 v58, v60, v62
  4864: v_mul_legacy_f32_e32 v59, v59, v62
  4868: v_mul_legacy_f32_e32 v61, v61, v62
  486c: s_and_saveexec_b64 s[0:1], s[0:1]
  4870: v_cmp_eq_u32_e32 vcc, -1, v56
  4874: v_add_f32_e32 v62, v58, v55
  4878: v_add_f32_e32 v63, v59, v54
  487c: v_add_f32_e32 v64, v61, v53
  4880: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  4888: v_rcp_f32_e32 v60, v60
  488c: v_mul_legacy_f32_e32 v72, v62, v60
  4890: v_mul_legacy_f32_e32 v70, v63, v60
  4894: v_mul_legacy_f32_e32 v68, v64, v60
  4898: s_mov_b64 exec, s[0:1]
  489c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  48a4: v_cmp_eq_u32_e32 vcc, 0, v7
  48a8: v_mov_b32_e32 v64, v55
  48ac: v_mov_b32_e32 v62, v54
  48b0: v_mov_b32_e32 v60, v53
  48b4: s_xor_b64 s[0:1], s[0:1], -1
  48b8: s_or_b64 s[0:1], s[0:1], vcc
  48bc: s_and_saveexec_b64 s[0:1], s[0:1]
  48c0: v_cmp_eq_u32_e32 vcc, -1, v56
  48c4: v_add_f32_e32 v62, v58, v55
  48c8: v_add_f32_e32 v63, v59, v54
  48cc: v_add_f32_e32 v65, v61, v53
  48d0: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  48d8: v_rcp_f32_e32 v60, v60
  48dc: v_mul_legacy_f32_e32 v64, v62, v60
  48e0: v_mul_legacy_f32_e32 v62, v63, v60
  48e4: v_mul_legacy_f32_e32 v60, v65, v60
  48e8: s_mov_b64 exec, s[0:1]
  48ec: v_cmp_eq_u32_e64 s[0:1], -1, v56
  48f4: v_cmp_eq_u32_e32 vcc, 0, v8
  48f8: v_mov_b32_e32 v67, v55
  48fc: v_mov_b32_e32 v65, v54
  4900: v_mov_b32_e32 v63, v53
  4904: s_xor_b64 s[0:1], s[0:1], -1
  4908: s_or_b64 s[0:1], s[0:1], vcc
  490c: s_and_saveexec_b64 s[0:1], s[0:1]
  4910: v_cmp_eq_u32_e32 vcc, -1, v56
  4914: v_add_f32_e32 v65, v58, v55
  4918: v_add_f32_e32 v66, v59, v54
  491c: v_add_f32_e32 v69, v61, v53
  4920: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  4928: v_rcp_f32_e32 v63, v63
  492c: v_mul_legacy_f32_e32 v67, v65, v63
  4930: v_mul_legacy_f32_e32 v65, v66, v63
  4934: v_mul_legacy_f32_e32 v63, v69, v63
  4938: s_mov_b64 exec, s[0:1]
  493c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  4944: v_cmp_eq_u32_e32 vcc, 0, v9
  4948: s_xor_b64 s[0:1], s[0:1], -1
  494c: s_or_b64 s[0:1], s[0:1], vcc
  4950: s_and_saveexec_b64 s[0:1], s[0:1]
  4954: v_cmp_eq_u32_e32 vcc, -1, v56
  4958: v_add_f32_e32 v53, v61, v53
  495c: v_add_f32_e32 v54, v59, v54
  4960: v_add_f32_e32 v55, v58, v55
  4964: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  496c: v_rcp_f32_e32 v66, v66
  4970: v_mul_legacy_f32_e32 v53, v53, v66
  4974: v_mul_legacy_f32_e32 v54, v54, v66
  4978: v_mul_legacy_f32_e32 v55, v55, v66
  497c: s_mov_b64 exec, s[0:1]
  4980: v_cmp_eq_u32_e32 vcc, -1, v56
  4984: v_mov_b32_e32 v71, v55
  4988: v_mov_b32_e32 v69, v54
  498c: v_mov_b32_e32 v66, v53
  4990: s_xor_b64 s[0:1], vcc, -1
  4994: s_and_saveexec_b64 s[0:1], s[0:1]
  4998: s_cbranch_execz 12                                   ; -> L_49cc
  499c: s_load_dwordx8 s[16:23], s[72:73], 64
  49a4: s_waitcnt lgkmcnt(0)
  49a8: image_load v52, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  49b4: s_waitcnt vmcnt(0)
  49b8: v_min_f32_e32 v53, 0x461c4000, v52                   ; 0x461c4000=10000f
  49c0: v_cmp_le_f32_e32 vcc, 0, v52
  49c4: v_cndmask_b32_e32 v52, 0x461c4000, v53, vcc          ; 0x461c4000=10000f
L_49cc:
  49cc: s_mov_b64 exec, s[2:3]
  49d0: v_mov_b32_e32 v55, v72
  49d4: v_mov_b32_e32 v54, v70
  49d8: v_mov_b32_e32 v53, v68
L_49dc:
  49dc: s_mov_b64 exec, s[46:47]
  49e0: v_mov_b32_e32 v61, v53
  49e4: v_mov_b32_e32 v59, v54
  49e8: v_mov_b32_e32 v58, v55
  49ec: v_mov_b32_e32 v73, v52
L_49f0:
  49f0: s_mov_b64 exec, s[34:35]
L_49f4:
  49f4: s_andn2_b64 exec, s[32:33], exec
  49f8: s_cbranch_execz 0x32c4                               ; -> L_1150c
  49fc: v_cvt_f32_i32_e32 v58, v57
  4a00: v_cvt_f32_i32_e32 v59, v11
  4a04: v_cmp_le_f32_e32 vcc, s92, v58
  4a08: v_cmp_le_f32_e64 s[0:1], s93, v59
  4a10: s_or_b64 s[0:1], vcc, s[0:1]
  4a14: s_and_saveexec_b64 s[34:35], s[0:1]
  4a18: s_cbranch_execz 0x10c4                               ; -> L_8d2c
  4a1c: v_add_nc_u32_e32 v75, 1, v10
  4a20: v_add_nc_u32_e32 v74, 1, v11
  4a24: s_mov_b64 s[36:37], exec
  4a28: v_or_b32_e32 v58, v74, v75
  4a2c: v_cmpx_gt_i32_e32 0, v58
  4a30: s_cbranch_execz 0x40b                                ; -> L_5a60
  4a34: v_or_b32_e32 v58, v74, v57
  4a38: s_mov_b64 s[38:39], exec
  4a3c: v_cmpx_gt_i32_e32 0, v58
  4a40: s_cbranch_execz 0xda                                 ; -> L_4dac
  4a44: v_add_nc_u32_e32 v75, -1, v11
  4a48: v_mov_b32_e32 v73, v52
  4a4c: v_mov_b32_e32 v58, v55
  4a50: v_mov_b32_e32 v59, v54
  4a54: v_mov_b32_e32 v61, v53
  4a58: v_or_b32_e32 v76, v75, v10
  4a5c: v_mov_b32_e32 v66, v53
  4a60: v_mov_b32_e32 v63, v53
  4a64: v_mov_b32_e32 v60, v53
  4a68: v_mov_b32_e32 v68, v53
  4a6c: v_mov_b32_e32 v69, v54
  4a70: v_mov_b32_e32 v65, v54
  4a74: v_mov_b32_e32 v62, v54
  4a78: v_mov_b32_e32 v70, v54
  4a7c: v_mov_b32_e32 v71, v55
  4a80: v_mov_b32_e32 v67, v55
  4a84: v_mov_b32_e32 v64, v55
  4a88: v_mov_b32_e32 v72, v55
  4a8c: s_mov_b64 s[40:41], exec
  4a90: v_cmpx_lt_i32_e32 -1, v76
  4a94: s_cbranch_execz 0xc4                                 ; -> L_4da8
  4a98: v_cvt_f32_i32_e32 v58, v10
  4a9c: v_cvt_f32_i32_e32 v59, v75
  4aa0: v_mov_b32_e32 v73, v52
  4aa4: v_mov_b32_e32 v61, v53
  4aa8: v_mov_b32_e32 v66, v53
  4aac: v_cmp_gt_f32_e32 vcc, s92, v58
  4ab0: v_cmp_gt_f32_e64 s[0:1], s93, v59
  4ab8: v_mov_b32_e32 v58, v55
  4abc: v_mov_b32_e32 v59, v54
  4ac0: v_mov_b32_e32 v63, v53
  4ac4: v_mov_b32_e32 v60, v53
  4ac8: v_mov_b32_e32 v68, v53
  4acc: v_mov_b32_e32 v69, v54
  4ad0: v_mov_b32_e32 v65, v54
  4ad4: v_mov_b32_e32 v62, v54
  4ad8: v_mov_b32_e32 v70, v54
  4adc: v_mov_b32_e32 v71, v55
  4ae0: v_mov_b32_e32 v67, v55
  4ae4: v_mov_b32_e32 v64, v55
  4ae8: v_mov_b32_e32 v72, v55
  4aec: s_and_b64 s[0:1], vcc, s[0:1]
  4af0: s_and_saveexec_b64 s[42:43], s[0:1]
  4af4: s_cbranch_execz 0xac                                 ; -> L_4da8
  4af8: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  4b04: v_mov_b32_e32 v73, v52
  4b08: v_mov_b32_e32 v58, v55
  4b0c: v_mov_b32_e32 v59, v54
  4b10: v_mov_b32_e32 v61, v53
  4b14: v_mov_b32_e32 v66, v53
  4b18: v_mov_b32_e32 v63, v53
  4b1c: v_mov_b32_e32 v60, v53
  4b20: v_mov_b32_e32 v68, v53
  4b24: v_mov_b32_e32 v69, v54
  4b28: v_mov_b32_e32 v65, v54
  4b2c: v_mov_b32_e32 v62, v54
  4b30: v_mov_b32_e32 v70, v54
  4b34: v_mov_b32_e32 v71, v55
  4b38: v_mov_b32_e32 v67, v55
  4b3c: v_mov_b32_e32 v72, v55
  4b40: s_mov_b64 s[44:45], exec
  4b44: s_waitcnt vmcnt(0)
  4b48: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  4b50: v_mov_b32_e32 v64, v55
  4b54: v_cmpx_eq_u32_e32 0, v76
  4b58: s_cbranch_execz 0x93                                 ; -> L_4da8
  4b5c: s_nop 0
  4b60: s_nop 0
  4b64: s_nop 0
  4b68: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  4b74: v_mov_b32_e32 v73, v52
  4b78: v_mov_b32_e32 v58, v55
  4b7c: v_mov_b32_e32 v59, v54
  4b80: v_mov_b32_e32 v61, v53
  4b84: v_mov_b32_e32 v66, v53
  4b88: v_mov_b32_e32 v63, v53
  4b8c: v_mov_b32_e32 v60, v53
  4b90: v_mov_b32_e32 v69, v54
  4b94: v_mov_b32_e32 v65, v54
  4b98: v_mov_b32_e32 v62, v54
  4b9c: v_mov_b32_e32 v71, v55
  4ba0: v_mov_b32_e32 v67, v55
  4ba4: v_mov_b32_e32 v64, v55
  4ba8: s_waitcnt vmcnt(0)
  4bac: v_cmp_lg_f32_e32 vcc, 0, v76
  4bb0: v_cmp_lg_f32_e64 s[0:1], 0, v77
  4bb8: v_cmp_lg_f32_e64 s[2:3], 0, v78
  4bc0: s_or_b64 s[0:1], vcc, s[0:1]
  4bc4: s_or_b64 s[0:1], s[2:3], s[0:1]
  4bc8: s_and_saveexec_b64 s[2:3], s[0:1]
  4bcc: s_cbranch_execz 0x72                                 ; -> L_4d98
  4bd0: s_buffer_load_dword s16, s[48:51], null
  4bd8: v_cmp_eq_u32_e32 vcc, -1, v56
  4bdc: s_xor_b64 s[0:1], vcc, -1
  4be0: v_cmp_eq_u32_e32 vcc, 0, v6
  4be4: s_or_b64 s[0:1], s[0:1], vcc
  4be8: s_waitcnt lgkmcnt(0)
  4bec: v_mul_legacy_f32_e32 v58, s16, v77
  4bf0: v_mul_legacy_f32_e32 v60, s16, v76
  4bf4: v_mul_legacy_f32_e32 v61, s16, v78
  4bf8: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  4c00: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  4c08: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  4c10: v_fma_f32 v59, v59, v96, 1.0
  4c18: v_rcp_f32_e32 v59, v59
  4c1c: v_mul_legacy_f32_e32 v70, v58, v59
  4c20: v_mul_legacy_f32_e32 v72, v61, v59
  4c24: v_mul_legacy_f32_e32 v68, v60, v59
  4c28: v_mov_b32_e32 v58, v55
  4c2c: v_mov_b32_e32 v59, v54
  4c30: v_mov_b32_e32 v61, v53
  4c34: s_and_saveexec_b64 s[0:1], s[0:1]
  4c38: v_cmp_eq_u32_e32 vcc, -1, v56
  4c3c: v_add_f32_e32 v59, v70, v54
  4c40: v_add_f32_e32 v61, v72, v53
  4c44: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  4c4c: v_rcp_f32_e32 v60, v58
  4c50: v_add_f32_e32 v58, v68, v55
  4c54: v_mul_legacy_f32_e32 v58, v58, v60
  4c58: v_mul_legacy_f32_e32 v59, v59, v60
  4c5c: v_mul_legacy_f32_e32 v61, v61, v60
  4c60: s_mov_b64 exec, s[0:1]
  4c64: v_cmp_eq_u32_e64 s[0:1], -1, v56
  4c6c: v_cmp_eq_u32_e32 vcc, 0, v7
  4c70: v_mov_b32_e32 v64, v55
  4c74: v_mov_b32_e32 v62, v54
  4c78: v_mov_b32_e32 v60, v53
  4c7c: s_xor_b64 s[0:1], s[0:1], -1
  4c80: s_or_b64 s[0:1], s[0:1], vcc
  4c84: s_and_saveexec_b64 s[0:1], s[0:1]
  4c88: v_cmp_eq_u32_e32 vcc, -1, v56
  4c8c: v_add_f32_e32 v62, v68, v55
  4c90: v_add_f32_e32 v63, v70, v54
  4c94: v_add_f32_e32 v65, v72, v53
  4c98: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  4ca0: v_rcp_f32_e32 v60, v60
  4ca4: v_mul_legacy_f32_e32 v64, v62, v60
  4ca8: v_mul_legacy_f32_e32 v62, v63, v60
  4cac: v_mul_legacy_f32_e32 v60, v65, v60
  4cb0: s_mov_b64 exec, s[0:1]
  4cb4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  4cbc: v_cmp_eq_u32_e32 vcc, 0, v8
  4cc0: v_mov_b32_e32 v67, v55
  4cc4: v_mov_b32_e32 v65, v54
  4cc8: v_mov_b32_e32 v63, v53
  4ccc: s_xor_b64 s[0:1], s[0:1], -1
  4cd0: s_or_b64 s[0:1], s[0:1], vcc
  4cd4: s_and_saveexec_b64 s[0:1], s[0:1]
  4cd8: v_cmp_eq_u32_e32 vcc, -1, v56
  4cdc: v_add_f32_e32 v65, v68, v55
  4ce0: v_add_f32_e32 v66, v70, v54
  4ce4: v_add_f32_e32 v69, v72, v53
  4ce8: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  4cf0: v_rcp_f32_e32 v63, v63
  4cf4: v_mul_legacy_f32_e32 v67, v65, v63
  4cf8: v_mul_legacy_f32_e32 v65, v66, v63
  4cfc: v_mul_legacy_f32_e32 v63, v69, v63
  4d00: s_mov_b64 exec, s[0:1]
  4d04: v_cmp_eq_u32_e64 s[0:1], -1, v56
  4d0c: v_cmp_eq_u32_e32 vcc, 0, v9
  4d10: v_mov_b32_e32 v71, v55
  4d14: v_mov_b32_e32 v69, v54
  4d18: v_mov_b32_e32 v66, v53
  4d1c: s_xor_b64 s[0:1], s[0:1], -1
  4d20: s_or_b64 s[0:1], s[0:1], vcc
  4d24: s_and_saveexec_b64 s[0:1], s[0:1]
  4d28: v_cmp_eq_u32_e32 vcc, -1, v56
  4d2c: v_add_f32_e32 v69, v70, v54
  4d30: v_add_f32_e32 v68, v68, v55
  4d34: v_add_f32_e32 v70, v72, v53
  4d38: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  4d40: v_rcp_f32_e32 v66, v66
  4d44: v_mul_legacy_f32_e32 v71, v68, v66
  4d48: v_mul_legacy_f32_e32 v69, v69, v66
  4d4c: v_mul_legacy_f32_e32 v66, v70, v66
  4d50: s_mov_b64 exec, s[0:1]
  4d54: v_cmp_eq_u32_e32 vcc, -1, v56
  4d58: v_mov_b32_e32 v73, v52
  4d5c: s_xor_b64 s[0:1], vcc, -1
  4d60: s_and_saveexec_b64 s[0:1], s[0:1]
  4d64: s_cbranch_execz 12                                   ; -> L_4d98
  4d68: s_load_dwordx8 s[16:23], s[72:73], 64
  4d70: s_waitcnt lgkmcnt(0)
  4d74: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  4d80: s_waitcnt vmcnt(0)
  4d84: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  4d8c: v_cmp_le_f32_e32 vcc, 0, v68
  4d90: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_4d98:
  4d98: s_mov_b64 exec, s[2:3]
  4d9c: v_mov_b32_e32 v68, v61
  4da0: v_mov_b32_e32 v70, v59
  4da4: v_mov_b32_e32 v72, v58
L_4da8:
  4da8: s_mov_b64 exec, s[40:41]
L_4dac:
  4dac: s_andn2_b64 exec, s[38:39], exec
  4db0: s_cbranch_execz 0x32a                                ; -> L_5a5c
  4db4: v_cvt_f32_i32_e32 v58, v57
  4db8: v_cvt_f32_i32_e32 v59, v74
  4dbc: v_cmp_le_f32_e32 vcc, s92, v58
  4dc0: v_cmp_le_f32_e64 s[0:1], s93, v59
  4dc8: s_or_b64 s[0:1], vcc, s[0:1]
  4dcc: s_and_saveexec_b64 s[40:41], s[0:1]
  4dd0: s_cbranch_execz 0xda                                 ; -> L_513c
  4dd4: v_add_nc_u32_e32 v75, -1, v11
  4dd8: v_mov_b32_e32 v73, v52
  4ddc: v_mov_b32_e32 v58, v55
  4de0: v_mov_b32_e32 v59, v54
  4de4: v_mov_b32_e32 v61, v53
  4de8: v_or_b32_e32 v76, v75, v10
  4dec: v_mov_b32_e32 v66, v53
  4df0: v_mov_b32_e32 v63, v53
  4df4: v_mov_b32_e32 v60, v53
  4df8: v_mov_b32_e32 v68, v53
  4dfc: v_mov_b32_e32 v69, v54
  4e00: v_mov_b32_e32 v65, v54
  4e04: v_mov_b32_e32 v62, v54
  4e08: v_mov_b32_e32 v70, v54
  4e0c: v_mov_b32_e32 v71, v55
  4e10: v_mov_b32_e32 v67, v55
  4e14: v_mov_b32_e32 v64, v55
  4e18: v_mov_b32_e32 v72, v55
  4e1c: s_mov_b64 s[42:43], exec
  4e20: v_cmpx_lt_i32_e32 -1, v76
  4e24: s_cbranch_execz 0xc4                                 ; -> L_5138
  4e28: v_cvt_f32_i32_e32 v58, v10
  4e2c: v_cvt_f32_i32_e32 v59, v75
  4e30: v_mov_b32_e32 v73, v52
  4e34: v_mov_b32_e32 v61, v53
  4e38: v_mov_b32_e32 v66, v53
  4e3c: v_cmp_gt_f32_e32 vcc, s92, v58
  4e40: v_cmp_gt_f32_e64 s[0:1], s93, v59
  4e48: v_mov_b32_e32 v58, v55
  4e4c: v_mov_b32_e32 v59, v54
  4e50: v_mov_b32_e32 v63, v53
  4e54: v_mov_b32_e32 v60, v53
  4e58: v_mov_b32_e32 v68, v53
  4e5c: v_mov_b32_e32 v69, v54
  4e60: v_mov_b32_e32 v65, v54
  4e64: v_mov_b32_e32 v62, v54
  4e68: v_mov_b32_e32 v70, v54
  4e6c: v_mov_b32_e32 v71, v55
  4e70: v_mov_b32_e32 v67, v55
  4e74: v_mov_b32_e32 v64, v55
  4e78: v_mov_b32_e32 v72, v55
  4e7c: s_and_b64 s[0:1], vcc, s[0:1]
  4e80: s_and_saveexec_b64 s[44:45], s[0:1]
  4e84: s_cbranch_execz 0xac                                 ; -> L_5138
  4e88: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  4e94: v_mov_b32_e32 v73, v52
  4e98: v_mov_b32_e32 v58, v55
  4e9c: v_mov_b32_e32 v59, v54
  4ea0: v_mov_b32_e32 v61, v53
  4ea4: v_mov_b32_e32 v66, v53
  4ea8: v_mov_b32_e32 v63, v53
  4eac: v_mov_b32_e32 v60, v53
  4eb0: v_mov_b32_e32 v68, v53
  4eb4: v_mov_b32_e32 v69, v54
  4eb8: v_mov_b32_e32 v65, v54
  4ebc: v_mov_b32_e32 v62, v54
  4ec0: v_mov_b32_e32 v70, v54
  4ec4: v_mov_b32_e32 v71, v55
  4ec8: v_mov_b32_e32 v67, v55
  4ecc: v_mov_b32_e32 v72, v55
  4ed0: s_mov_b64 s[46:47], exec
  4ed4: s_waitcnt vmcnt(0)
  4ed8: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  4ee0: v_mov_b32_e32 v64, v55
  4ee4: v_cmpx_eq_u32_e32 0, v76
  4ee8: s_cbranch_execz 0x93                                 ; -> L_5138
  4eec: s_nop 0
  4ef0: s_nop 0
  4ef4: s_nop 0
  4ef8: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  4f04: v_mov_b32_e32 v73, v52
  4f08: v_mov_b32_e32 v58, v55
  4f0c: v_mov_b32_e32 v59, v54
  4f10: v_mov_b32_e32 v61, v53
  4f14: v_mov_b32_e32 v66, v53
  4f18: v_mov_b32_e32 v63, v53
  4f1c: v_mov_b32_e32 v60, v53
  4f20: v_mov_b32_e32 v69, v54
  4f24: v_mov_b32_e32 v65, v54
  4f28: v_mov_b32_e32 v62, v54
  4f2c: v_mov_b32_e32 v71, v55
  4f30: v_mov_b32_e32 v67, v55
  4f34: v_mov_b32_e32 v64, v55
  4f38: s_waitcnt vmcnt(0)
  4f3c: v_cmp_lg_f32_e32 vcc, 0, v76
  4f40: v_cmp_lg_f32_e64 s[0:1], 0, v77
  4f48: v_cmp_lg_f32_e64 s[2:3], 0, v78
  4f50: s_or_b64 s[0:1], vcc, s[0:1]
  4f54: s_or_b64 s[0:1], s[2:3], s[0:1]
  4f58: s_and_saveexec_b64 s[2:3], s[0:1]
  4f5c: s_cbranch_execz 0x72                                 ; -> L_5128
  4f60: s_buffer_load_dword s16, s[48:51], null
  4f68: v_cmp_eq_u32_e32 vcc, -1, v56
  4f6c: s_xor_b64 s[0:1], vcc, -1
  4f70: v_cmp_eq_u32_e32 vcc, 0, v6
  4f74: s_or_b64 s[0:1], s[0:1], vcc
  4f78: s_waitcnt lgkmcnt(0)
  4f7c: v_mul_legacy_f32_e32 v58, s16, v77
  4f80: v_mul_legacy_f32_e32 v60, s16, v76
  4f84: v_mul_legacy_f32_e32 v61, s16, v78
  4f88: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  4f90: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  4f98: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  4fa0: v_fma_f32 v59, v59, v96, 1.0
  4fa8: v_rcp_f32_e32 v59, v59
  4fac: v_mul_legacy_f32_e32 v70, v58, v59
  4fb0: v_mul_legacy_f32_e32 v72, v61, v59
  4fb4: v_mul_legacy_f32_e32 v68, v60, v59
  4fb8: v_mov_b32_e32 v58, v55
  4fbc: v_mov_b32_e32 v59, v54
  4fc0: v_mov_b32_e32 v61, v53
  4fc4: s_and_saveexec_b64 s[0:1], s[0:1]
  4fc8: v_cmp_eq_u32_e32 vcc, -1, v56
  4fcc: v_add_f32_e32 v59, v70, v54
  4fd0: v_add_f32_e32 v61, v72, v53
  4fd4: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  4fdc: v_rcp_f32_e32 v60, v58
  4fe0: v_add_f32_e32 v58, v68, v55
  4fe4: v_mul_legacy_f32_e32 v58, v58, v60
  4fe8: v_mul_legacy_f32_e32 v59, v59, v60
  4fec: v_mul_legacy_f32_e32 v61, v61, v60
  4ff0: s_mov_b64 exec, s[0:1]
  4ff4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  4ffc: v_cmp_eq_u32_e32 vcc, 0, v7
  5000: v_mov_b32_e32 v64, v55
  5004: v_mov_b32_e32 v62, v54
  5008: v_mov_b32_e32 v60, v53
  500c: s_xor_b64 s[0:1], s[0:1], -1
  5010: s_or_b64 s[0:1], s[0:1], vcc
  5014: s_and_saveexec_b64 s[0:1], s[0:1]
  5018: v_cmp_eq_u32_e32 vcc, -1, v56
  501c: v_add_f32_e32 v62, v68, v55
  5020: v_add_f32_e32 v63, v70, v54
  5024: v_add_f32_e32 v65, v72, v53
  5028: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  5030: v_rcp_f32_e32 v60, v60
  5034: v_mul_legacy_f32_e32 v64, v62, v60
  5038: v_mul_legacy_f32_e32 v62, v63, v60
  503c: v_mul_legacy_f32_e32 v60, v65, v60
  5040: s_mov_b64 exec, s[0:1]
  5044: v_cmp_eq_u32_e64 s[0:1], -1, v56
  504c: v_cmp_eq_u32_e32 vcc, 0, v8
  5050: v_mov_b32_e32 v67, v55
  5054: v_mov_b32_e32 v65, v54
  5058: v_mov_b32_e32 v63, v53
  505c: s_xor_b64 s[0:1], s[0:1], -1
  5060: s_or_b64 s[0:1], s[0:1], vcc
  5064: s_and_saveexec_b64 s[0:1], s[0:1]
  5068: v_cmp_eq_u32_e32 vcc, -1, v56
  506c: v_add_f32_e32 v65, v68, v55
  5070: v_add_f32_e32 v66, v70, v54
  5074: v_add_f32_e32 v69, v72, v53
  5078: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  5080: v_rcp_f32_e32 v63, v63
  5084: v_mul_legacy_f32_e32 v67, v65, v63
  5088: v_mul_legacy_f32_e32 v65, v66, v63
  508c: v_mul_legacy_f32_e32 v63, v69, v63
  5090: s_mov_b64 exec, s[0:1]
  5094: v_cmp_eq_u32_e64 s[0:1], -1, v56
  509c: v_cmp_eq_u32_e32 vcc, 0, v9
  50a0: v_mov_b32_e32 v71, v55
  50a4: v_mov_b32_e32 v69, v54
  50a8: v_mov_b32_e32 v66, v53
  50ac: s_xor_b64 s[0:1], s[0:1], -1
  50b0: s_or_b64 s[0:1], s[0:1], vcc
  50b4: s_and_saveexec_b64 s[0:1], s[0:1]
  50b8: v_cmp_eq_u32_e32 vcc, -1, v56
  50bc: v_add_f32_e32 v69, v70, v54
  50c0: v_add_f32_e32 v68, v68, v55
  50c4: v_add_f32_e32 v70, v72, v53
  50c8: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  50d0: v_rcp_f32_e32 v66, v66
  50d4: v_mul_legacy_f32_e32 v71, v68, v66
  50d8: v_mul_legacy_f32_e32 v69, v69, v66
  50dc: v_mul_legacy_f32_e32 v66, v70, v66
  50e0: s_mov_b64 exec, s[0:1]
  50e4: v_cmp_eq_u32_e32 vcc, -1, v56
  50e8: v_mov_b32_e32 v73, v52
  50ec: s_xor_b64 s[0:1], vcc, -1
  50f0: s_and_saveexec_b64 s[0:1], s[0:1]
  50f4: s_cbranch_execz 12                                   ; -> L_5128
  50f8: s_load_dwordx8 s[16:23], s[72:73], 64
  5100: s_waitcnt lgkmcnt(0)
  5104: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5110: s_waitcnt vmcnt(0)
  5114: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  511c: v_cmp_le_f32_e32 vcc, 0, v68
  5120: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_5128:
  5128: s_mov_b64 exec, s[2:3]
  512c: v_mov_b32_e32 v68, v61
  5130: v_mov_b32_e32 v70, v59
  5134: v_mov_b32_e32 v72, v58
L_5138:
  5138: s_mov_b64 exec, s[42:43]
L_513c:
  513c: s_andn2_b64 exec, s[40:41], exec
  5140: s_cbranch_execz 0x246                                ; -> L_5a5c
  5144: image_load v58, [v57,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5150: s_mov_b64 s[42:43], exec
  5154: s_waitcnt vmcnt(0)
  5158: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  5160: v_cmpx_eq_u32_e32 0, v58
  5164: s_cbranch_execz 0x162                                ; -> L_56f0
  5168: s_nop 0
  516c: s_nop 0
  5170: s_nop 0
  5174: image_load v[58:60], [v57,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  5180: s_waitcnt vmcnt(0)
  5184: v_cmp_lg_f32_e32 vcc, 0, v58
  5188: v_cmp_lg_f32_e64 s[0:1], 0, v59
  5190: v_cmp_lg_f32_e64 s[2:3], 0, v60
  5198: s_or_b64 s[0:1], vcc, s[0:1]
  519c: s_or_b64 s[0:1], s[2:3], s[0:1]
  51a0: s_and_saveexec_b64 s[44:45], s[0:1]
  51a4: s_cbranch_execz 0x76                                 ; -> L_5380
  51a8: s_buffer_load_dword s2, s[48:51], null
  51b0: v_cmp_eq_u32_e32 vcc, -1, v56
  51b4: v_mov_b32_e32 v72, v55
  51b8: v_mov_b32_e32 v70, v54
  51bc: v_mov_b32_e32 v68, v53
  51c0: s_xor_b64 s[0:1], vcc, -1
  51c4: v_cmp_eq_u32_e32 vcc, 0, v6
  51c8: s_or_b64 s[0:1], s[0:1], vcc
  51cc: s_waitcnt lgkmcnt(0)
  51d0: v_mul_legacy_f32_e32 v59, s2, v59
  51d4: v_mul_legacy_f32_e32 v58, s2, v58
  51d8: v_mul_legacy_f32_e32 v60, s2, v60
  51dc: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  51e4: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  51ec: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  51f4: v_fma_f32 v61, v61, v96, 1.0
  51fc: v_rcp_f32_e32 v61, v61
  5200: v_mul_legacy_f32_e32 v73, v58, v61
  5204: v_mul_legacy_f32_e32 v75, v59, v61
  5208: v_mul_legacy_f32_e32 v76, v60, v61
  520c: s_and_saveexec_b64 s[0:1], s[0:1]
  5210: v_cmp_eq_u32_e32 vcc, -1, v56
  5214: v_add_f32_e32 v59, v73, v55
  5218: v_add_f32_e32 v60, v75, v54
  521c: v_add_f32_e32 v61, v76, v53
  5220: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  5228: v_rcp_f32_e32 v58, v58
  522c: v_mul_legacy_f32_e32 v72, v59, v58
  5230: v_mul_legacy_f32_e32 v70, v60, v58
  5234: v_mul_legacy_f32_e32 v68, v61, v58
  5238: s_mov_b64 exec, s[0:1]
  523c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  5244: v_cmp_eq_u32_e32 vcc, 0, v7
  5248: v_mov_b32_e32 v61, v68
  524c: v_mov_b32_e32 v59, v70
  5250: v_mov_b32_e32 v58, v72
  5254: v_mov_b32_e32 v64, v55
  5258: v_mov_b32_e32 v62, v54
  525c: v_mov_b32_e32 v60, v53
  5260: s_xor_b64 s[0:1], s[0:1], -1
  5264: s_or_b64 s[0:1], s[0:1], vcc
  5268: s_and_saveexec_b64 s[0:1], s[0:1]
  526c: v_cmp_eq_u32_e32 vcc, -1, v56
  5270: v_add_f32_e32 v62, v73, v55
  5274: v_add_f32_e32 v63, v75, v54
  5278: v_add_f32_e32 v65, v76, v53
  527c: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  5284: v_rcp_f32_e32 v60, v60
  5288: v_mul_legacy_f32_e32 v64, v62, v60
  528c: v_mul_legacy_f32_e32 v62, v63, v60
  5290: v_mul_legacy_f32_e32 v60, v65, v60
  5294: s_mov_b64 exec, s[0:1]
  5298: v_cmp_eq_u32_e64 s[0:1], -1, v56
  52a0: v_cmp_eq_u32_e32 vcc, 0, v8
  52a4: v_mov_b32_e32 v67, v55
  52a8: v_mov_b32_e32 v65, v54
  52ac: v_mov_b32_e32 v63, v53
  52b0: s_xor_b64 s[0:1], s[0:1], -1
  52b4: s_or_b64 s[0:1], s[0:1], vcc
  52b8: s_and_saveexec_b64 s[0:1], s[0:1]
  52bc: v_cmp_eq_u32_e32 vcc, -1, v56
  52c0: v_add_f32_e32 v65, v73, v55
  52c4: v_add_f32_e32 v66, v75, v54
  52c8: v_add_f32_e32 v69, v76, v53
  52cc: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  52d4: v_rcp_f32_e32 v63, v63
  52d8: v_mul_legacy_f32_e32 v67, v65, v63
  52dc: v_mul_legacy_f32_e32 v65, v66, v63
  52e0: v_mul_legacy_f32_e32 v63, v69, v63
  52e4: s_mov_b64 exec, s[0:1]
  52e8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  52f0: v_cmp_eq_u32_e32 vcc, 0, v9
  52f4: v_mov_b32_e32 v71, v55
  52f8: v_mov_b32_e32 v69, v54
  52fc: v_mov_b32_e32 v66, v53
  5300: s_xor_b64 s[0:1], s[0:1], -1
  5304: s_or_b64 s[0:1], s[0:1], vcc
  5308: s_and_saveexec_b64 s[0:1], s[0:1]
  530c: v_cmp_eq_u32_e32 vcc, -1, v56
  5310: v_add_f32_e32 v69, v73, v55
  5314: v_add_f32_e32 v73, v75, v54
  5318: v_add_f32_e32 v75, v76, v53
  531c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  5324: v_rcp_f32_e32 v66, v66
  5328: v_mul_legacy_f32_e32 v71, v69, v66
  532c: v_mul_legacy_f32_e32 v69, v73, v66
  5330: v_mul_legacy_f32_e32 v66, v75, v66
  5334: s_mov_b64 exec, s[0:1]
  5338: v_cmp_eq_u32_e32 vcc, -1, v56
  533c: v_mov_b32_e32 v73, v52
  5340: s_xor_b64 s[0:1], vcc, -1
  5344: s_and_saveexec_b64 s[0:1], s[0:1]
  5348: s_cbranch_execz 12                                   ; -> L_537c
  534c: s_load_dwordx8 s[16:23], s[72:73], 64
  5354: s_waitcnt lgkmcnt(0)
  5358: image_load v73, [v57,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5364: s_waitcnt vmcnt(0)
  5368: v_min_f32_e32 v74, 0x461c4000, v73                   ; 0x461c4000=10000f
  5370: v_cmp_le_f32_e32 vcc, 0, v73
  5374: v_cndmask_b32_e32 v73, 0x461c4000, v74, vcc          ; 0x461c4000=10000f
L_537c:
  537c: s_mov_b64 exec, s[0:1]
L_5380:
  5380: s_andn2_b64 exec, s[44:45], exec
  5384: s_cbranch_execz 0xd9                                 ; -> L_56ec
  5388: v_add_nc_u32_e32 v74, -1, v11
  538c: v_mov_b32_e32 v73, v52
  5390: v_mov_b32_e32 v58, v55
  5394: v_mov_b32_e32 v59, v54
  5398: v_mov_b32_e32 v61, v53
  539c: v_or_b32_e32 v75, v74, v10
  53a0: v_mov_b32_e32 v66, v53
  53a4: v_mov_b32_e32 v63, v53
  53a8: v_mov_b32_e32 v60, v53
  53ac: v_mov_b32_e32 v68, v53
  53b0: v_mov_b32_e32 v69, v54
  53b4: v_mov_b32_e32 v65, v54
  53b8: v_mov_b32_e32 v62, v54
  53bc: v_mov_b32_e32 v70, v54
  53c0: v_mov_b32_e32 v71, v55
  53c4: v_mov_b32_e32 v67, v55
  53c8: v_mov_b32_e32 v64, v55
  53cc: v_mov_b32_e32 v72, v55
  53d0: s_mov_b64 s[46:47], exec
  53d4: v_cmpx_lt_i32_e32 -1, v75
  53d8: s_cbranch_execz 0xc4                                 ; -> L_56ec
  53dc: v_cvt_f32_i32_e32 v58, v10
  53e0: v_cvt_f32_i32_e32 v59, v74
  53e4: v_mov_b32_e32 v73, v52
  53e8: v_mov_b32_e32 v61, v53
  53ec: v_mov_b32_e32 v66, v53
  53f0: v_cmp_gt_f32_e32 vcc, s92, v58
  53f4: v_cmp_gt_f32_e64 s[0:1], s93, v59
  53fc: v_mov_b32_e32 v58, v55
  5400: v_mov_b32_e32 v59, v54
  5404: v_mov_b32_e32 v63, v53
  5408: v_mov_b32_e32 v60, v53
  540c: v_mov_b32_e32 v68, v53
  5410: v_mov_b32_e32 v69, v54
  5414: v_mov_b32_e32 v65, v54
  5418: v_mov_b32_e32 v62, v54
  541c: v_mov_b32_e32 v70, v54
  5420: v_mov_b32_e32 v71, v55
  5424: v_mov_b32_e32 v67, v55
  5428: v_mov_b32_e32 v64, v55
  542c: v_mov_b32_e32 v72, v55
  5430: s_and_b64 s[0:1], vcc, s[0:1]
  5434: s_and_saveexec_b64 s[60:61], s[0:1]
  5438: s_cbranch_execz 0xac                                 ; -> L_56ec
  543c: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5448: v_mov_b32_e32 v73, v52
  544c: v_mov_b32_e32 v58, v55
  5450: v_mov_b32_e32 v59, v54
  5454: v_mov_b32_e32 v61, v53
  5458: v_mov_b32_e32 v66, v53
  545c: v_mov_b32_e32 v63, v53
  5460: v_mov_b32_e32 v60, v53
  5464: v_mov_b32_e32 v68, v53
  5468: v_mov_b32_e32 v69, v54
  546c: v_mov_b32_e32 v65, v54
  5470: v_mov_b32_e32 v62, v54
  5474: v_mov_b32_e32 v70, v54
  5478: v_mov_b32_e32 v71, v55
  547c: v_mov_b32_e32 v67, v55
  5480: v_mov_b32_e32 v72, v55
  5484: s_mov_b64 s[74:75], exec
  5488: s_waitcnt vmcnt(0)
  548c: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  5494: v_mov_b32_e32 v64, v55
  5498: v_cmpx_eq_u32_e32 0, v75
  549c: s_cbranch_execz 0x93                                 ; -> L_56ec
  54a0: s_nop 0
  54a4: s_nop 0
  54a8: s_nop 0
  54ac: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  54b8: v_mov_b32_e32 v73, v52
  54bc: v_mov_b32_e32 v58, v55
  54c0: v_mov_b32_e32 v59, v54
  54c4: v_mov_b32_e32 v61, v53
  54c8: v_mov_b32_e32 v66, v53
  54cc: v_mov_b32_e32 v63, v53
  54d0: v_mov_b32_e32 v60, v53
  54d4: v_mov_b32_e32 v69, v54
  54d8: v_mov_b32_e32 v65, v54
  54dc: v_mov_b32_e32 v62, v54
  54e0: v_mov_b32_e32 v71, v55
  54e4: v_mov_b32_e32 v67, v55
  54e8: v_mov_b32_e32 v64, v55
  54ec: s_waitcnt vmcnt(0)
  54f0: v_cmp_lg_f32_e32 vcc, 0, v75
  54f4: v_cmp_lg_f32_e64 s[0:1], 0, v76
  54fc: v_cmp_lg_f32_e64 s[2:3], 0, v77
  5504: s_or_b64 s[0:1], vcc, s[0:1]
  5508: s_or_b64 s[0:1], s[2:3], s[0:1]
  550c: s_and_saveexec_b64 s[2:3], s[0:1]
  5510: s_cbranch_execz 0x72                                 ; -> L_56dc
  5514: s_buffer_load_dword s16, s[48:51], null
  551c: v_cmp_eq_u32_e32 vcc, -1, v56
  5520: s_xor_b64 s[0:1], vcc, -1
  5524: v_cmp_eq_u32_e32 vcc, 0, v6
  5528: s_or_b64 s[0:1], s[0:1], vcc
  552c: s_waitcnt lgkmcnt(0)
  5530: v_mul_legacy_f32_e32 v58, s16, v76
  5534: v_mul_legacy_f32_e32 v60, s16, v75
  5538: v_mul_legacy_f32_e32 v61, s16, v77
  553c: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  5544: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  554c: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  5554: v_fma_f32 v59, v59, v96, 1.0
  555c: v_rcp_f32_e32 v59, v59
  5560: v_mul_legacy_f32_e32 v70, v58, v59
  5564: v_mul_legacy_f32_e32 v72, v61, v59
  5568: v_mul_legacy_f32_e32 v68, v60, v59
  556c: v_mov_b32_e32 v58, v55
  5570: v_mov_b32_e32 v59, v54
  5574: v_mov_b32_e32 v61, v53
  5578: s_and_saveexec_b64 s[0:1], s[0:1]
  557c: v_cmp_eq_u32_e32 vcc, -1, v56
  5580: v_add_f32_e32 v59, v70, v54
  5584: v_add_f32_e32 v61, v72, v53
  5588: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  5590: v_rcp_f32_e32 v60, v58
  5594: v_add_f32_e32 v58, v68, v55
  5598: v_mul_legacy_f32_e32 v58, v58, v60
  559c: v_mul_legacy_f32_e32 v59, v59, v60
  55a0: v_mul_legacy_f32_e32 v61, v61, v60
  55a4: s_mov_b64 exec, s[0:1]
  55a8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  55b0: v_cmp_eq_u32_e32 vcc, 0, v7
  55b4: v_mov_b32_e32 v64, v55
  55b8: v_mov_b32_e32 v62, v54
  55bc: v_mov_b32_e32 v60, v53
  55c0: s_xor_b64 s[0:1], s[0:1], -1
  55c4: s_or_b64 s[0:1], s[0:1], vcc
  55c8: s_and_saveexec_b64 s[0:1], s[0:1]
  55cc: v_cmp_eq_u32_e32 vcc, -1, v56
  55d0: v_add_f32_e32 v62, v68, v55
  55d4: v_add_f32_e32 v63, v70, v54
  55d8: v_add_f32_e32 v65, v72, v53
  55dc: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  55e4: v_rcp_f32_e32 v60, v60
  55e8: v_mul_legacy_f32_e32 v64, v62, v60
  55ec: v_mul_legacy_f32_e32 v62, v63, v60
  55f0: v_mul_legacy_f32_e32 v60, v65, v60
  55f4: s_mov_b64 exec, s[0:1]
  55f8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  5600: v_cmp_eq_u32_e32 vcc, 0, v8
  5604: v_mov_b32_e32 v67, v55
  5608: v_mov_b32_e32 v65, v54
  560c: v_mov_b32_e32 v63, v53
  5610: s_xor_b64 s[0:1], s[0:1], -1
  5614: s_or_b64 s[0:1], s[0:1], vcc
  5618: s_and_saveexec_b64 s[0:1], s[0:1]
  561c: v_cmp_eq_u32_e32 vcc, -1, v56
  5620: v_add_f32_e32 v65, v68, v55
  5624: v_add_f32_e32 v66, v70, v54
  5628: v_add_f32_e32 v69, v72, v53
  562c: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  5634: v_rcp_f32_e32 v63, v63
  5638: v_mul_legacy_f32_e32 v67, v65, v63
  563c: v_mul_legacy_f32_e32 v65, v66, v63
  5640: v_mul_legacy_f32_e32 v63, v69, v63
  5644: s_mov_b64 exec, s[0:1]
  5648: v_cmp_eq_u32_e64 s[0:1], -1, v56
  5650: v_cmp_eq_u32_e32 vcc, 0, v9
  5654: v_mov_b32_e32 v71, v55
  5658: v_mov_b32_e32 v69, v54
  565c: v_mov_b32_e32 v66, v53
  5660: s_xor_b64 s[0:1], s[0:1], -1
  5664: s_or_b64 s[0:1], s[0:1], vcc
  5668: s_and_saveexec_b64 s[0:1], s[0:1]
  566c: v_cmp_eq_u32_e32 vcc, -1, v56
  5670: v_add_f32_e32 v69, v70, v54
  5674: v_add_f32_e32 v68, v68, v55
  5678: v_add_f32_e32 v70, v72, v53
  567c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  5684: v_rcp_f32_e32 v66, v66
  5688: v_mul_legacy_f32_e32 v71, v68, v66
  568c: v_mul_legacy_f32_e32 v69, v69, v66
  5690: v_mul_legacy_f32_e32 v66, v70, v66
  5694: s_mov_b64 exec, s[0:1]
  5698: v_cmp_eq_u32_e32 vcc, -1, v56
  569c: v_mov_b32_e32 v73, v52
  56a0: s_xor_b64 s[0:1], vcc, -1
  56a4: s_and_saveexec_b64 s[0:1], s[0:1]
  56a8: s_cbranch_execz 12                                   ; -> L_56dc
  56ac: s_load_dwordx8 s[16:23], s[72:73], 64
  56b4: s_waitcnt lgkmcnt(0)
  56b8: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  56c4: s_waitcnt vmcnt(0)
  56c8: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  56d0: v_cmp_le_f32_e32 vcc, 0, v68
  56d4: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_56dc:
  56dc: s_mov_b64 exec, s[2:3]
  56e0: v_mov_b32_e32 v68, v61
  56e4: v_mov_b32_e32 v70, v59
  56e8: v_mov_b32_e32 v72, v58
L_56ec:
  56ec: s_mov_b64 exec, s[44:45]
L_56f0:
  56f0: s_andn2_b64 exec, s[42:43], exec
  56f4: s_cbranch_execz 0xd9                                 ; -> L_5a5c
  56f8: v_add_nc_u32_e32 v74, -1, v11
  56fc: v_mov_b32_e32 v73, v52
  5700: v_mov_b32_e32 v58, v55
  5704: v_mov_b32_e32 v59, v54
  5708: v_mov_b32_e32 v61, v53
  570c: v_or_b32_e32 v75, v74, v10
  5710: v_mov_b32_e32 v66, v53
  5714: v_mov_b32_e32 v63, v53
  5718: v_mov_b32_e32 v60, v53
  571c: v_mov_b32_e32 v68, v53
  5720: v_mov_b32_e32 v69, v54
  5724: v_mov_b32_e32 v65, v54
  5728: v_mov_b32_e32 v62, v54
  572c: v_mov_b32_e32 v70, v54
  5730: v_mov_b32_e32 v71, v55
  5734: v_mov_b32_e32 v67, v55
  5738: v_mov_b32_e32 v64, v55
  573c: v_mov_b32_e32 v72, v55
  5740: s_mov_b64 s[44:45], exec
  5744: v_cmpx_lt_i32_e32 -1, v75
  5748: s_cbranch_execz 0xc4                                 ; -> L_5a5c
  574c: v_cvt_f32_i32_e32 v58, v10
  5750: v_cvt_f32_i32_e32 v59, v74
  5754: v_mov_b32_e32 v73, v52
  5758: v_mov_b32_e32 v61, v53
  575c: v_mov_b32_e32 v66, v53
  5760: v_cmp_gt_f32_e32 vcc, s92, v58
  5764: v_cmp_gt_f32_e64 s[0:1], s93, v59
  576c: v_mov_b32_e32 v58, v55
  5770: v_mov_b32_e32 v59, v54
  5774: v_mov_b32_e32 v63, v53
  5778: v_mov_b32_e32 v60, v53
  577c: v_mov_b32_e32 v68, v53
  5780: v_mov_b32_e32 v69, v54
  5784: v_mov_b32_e32 v65, v54
  5788: v_mov_b32_e32 v62, v54
  578c: v_mov_b32_e32 v70, v54
  5790: v_mov_b32_e32 v71, v55
  5794: v_mov_b32_e32 v67, v55
  5798: v_mov_b32_e32 v64, v55
  579c: v_mov_b32_e32 v72, v55
  57a0: s_and_b64 s[0:1], vcc, s[0:1]
  57a4: s_and_saveexec_b64 s[46:47], s[0:1]
  57a8: s_cbranch_execz 0xac                                 ; -> L_5a5c
  57ac: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  57b8: v_mov_b32_e32 v73, v52
  57bc: v_mov_b32_e32 v58, v55
  57c0: v_mov_b32_e32 v59, v54
  57c4: v_mov_b32_e32 v61, v53
  57c8: v_mov_b32_e32 v66, v53
  57cc: v_mov_b32_e32 v63, v53
  57d0: v_mov_b32_e32 v60, v53
  57d4: v_mov_b32_e32 v68, v53
  57d8: v_mov_b32_e32 v69, v54
  57dc: v_mov_b32_e32 v65, v54
  57e0: v_mov_b32_e32 v62, v54
  57e4: v_mov_b32_e32 v70, v54
  57e8: v_mov_b32_e32 v71, v55
  57ec: v_mov_b32_e32 v67, v55
  57f0: v_mov_b32_e32 v72, v55
  57f4: s_mov_b64 s[60:61], exec
  57f8: s_waitcnt vmcnt(0)
  57fc: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  5804: v_mov_b32_e32 v64, v55
  5808: v_cmpx_eq_u32_e32 0, v75
  580c: s_cbranch_execz 0x93                                 ; -> L_5a5c
  5810: s_nop 0
  5814: s_nop 0
  5818: s_nop 0
  581c: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  5828: v_mov_b32_e32 v73, v52
  582c: v_mov_b32_e32 v58, v55
  5830: v_mov_b32_e32 v59, v54
  5834: v_mov_b32_e32 v61, v53
  5838: v_mov_b32_e32 v66, v53
  583c: v_mov_b32_e32 v63, v53
  5840: v_mov_b32_e32 v60, v53
  5844: v_mov_b32_e32 v69, v54
  5848: v_mov_b32_e32 v65, v54
  584c: v_mov_b32_e32 v62, v54
  5850: v_mov_b32_e32 v71, v55
  5854: v_mov_b32_e32 v67, v55
  5858: v_mov_b32_e32 v64, v55
  585c: s_waitcnt vmcnt(0)
  5860: v_cmp_lg_f32_e32 vcc, 0, v75
  5864: v_cmp_lg_f32_e64 s[0:1], 0, v76
  586c: v_cmp_lg_f32_e64 s[2:3], 0, v77
  5874: s_or_b64 s[0:1], vcc, s[0:1]
  5878: s_or_b64 s[0:1], s[2:3], s[0:1]
  587c: s_and_saveexec_b64 s[2:3], s[0:1]
  5880: s_cbranch_execz 0x72                                 ; -> L_5a4c
  5884: s_buffer_load_dword s16, s[48:51], null
  588c: v_cmp_eq_u32_e32 vcc, -1, v56
  5890: s_xor_b64 s[0:1], vcc, -1
  5894: v_cmp_eq_u32_e32 vcc, 0, v6
  5898: s_or_b64 s[0:1], s[0:1], vcc
  589c: s_waitcnt lgkmcnt(0)
  58a0: v_mul_legacy_f32_e32 v58, s16, v76
  58a4: v_mul_legacy_f32_e32 v60, s16, v75
  58a8: v_mul_legacy_f32_e32 v61, s16, v77
  58ac: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  58b4: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  58bc: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  58c4: v_fma_f32 v59, v59, v96, 1.0
  58cc: v_rcp_f32_e32 v59, v59
  58d0: v_mul_legacy_f32_e32 v70, v58, v59
  58d4: v_mul_legacy_f32_e32 v72, v61, v59
  58d8: v_mul_legacy_f32_e32 v68, v60, v59
  58dc: v_mov_b32_e32 v58, v55
  58e0: v_mov_b32_e32 v59, v54
  58e4: v_mov_b32_e32 v61, v53
  58e8: s_and_saveexec_b64 s[0:1], s[0:1]
  58ec: v_cmp_eq_u32_e32 vcc, -1, v56
  58f0: v_add_f32_e32 v59, v70, v54
  58f4: v_add_f32_e32 v61, v72, v53
  58f8: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  5900: v_rcp_f32_e32 v60, v58
  5904: v_add_f32_e32 v58, v68, v55
  5908: v_mul_legacy_f32_e32 v58, v58, v60
  590c: v_mul_legacy_f32_e32 v59, v59, v60
  5910: v_mul_legacy_f32_e32 v61, v61, v60
  5914: s_mov_b64 exec, s[0:1]
  5918: v_cmp_eq_u32_e64 s[0:1], -1, v56
  5920: v_cmp_eq_u32_e32 vcc, 0, v7
  5924: v_mov_b32_e32 v64, v55
  5928: v_mov_b32_e32 v62, v54
  592c: v_mov_b32_e32 v60, v53
  5930: s_xor_b64 s[0:1], s[0:1], -1
  5934: s_or_b64 s[0:1], s[0:1], vcc
  5938: s_and_saveexec_b64 s[0:1], s[0:1]
  593c: v_cmp_eq_u32_e32 vcc, -1, v56
  5940: v_add_f32_e32 v62, v68, v55
  5944: v_add_f32_e32 v63, v70, v54
  5948: v_add_f32_e32 v65, v72, v53
  594c: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  5954: v_rcp_f32_e32 v60, v60
  5958: v_mul_legacy_f32_e32 v64, v62, v60
  595c: v_mul_legacy_f32_e32 v62, v63, v60
  5960: v_mul_legacy_f32_e32 v60, v65, v60
  5964: s_mov_b64 exec, s[0:1]
  5968: v_cmp_eq_u32_e64 s[0:1], -1, v56
  5970: v_cmp_eq_u32_e32 vcc, 0, v8
  5974: v_mov_b32_e32 v67, v55
  5978: v_mov_b32_e32 v65, v54
  597c: v_mov_b32_e32 v63, v53
  5980: s_xor_b64 s[0:1], s[0:1], -1
  5984: s_or_b64 s[0:1], s[0:1], vcc
  5988: s_and_saveexec_b64 s[0:1], s[0:1]
  598c: v_cmp_eq_u32_e32 vcc, -1, v56
  5990: v_add_f32_e32 v65, v68, v55
  5994: v_add_f32_e32 v66, v70, v54
  5998: v_add_f32_e32 v69, v72, v53
  599c: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  59a4: v_rcp_f32_e32 v63, v63
  59a8: v_mul_legacy_f32_e32 v67, v65, v63
  59ac: v_mul_legacy_f32_e32 v65, v66, v63
  59b0: v_mul_legacy_f32_e32 v63, v69, v63
  59b4: s_mov_b64 exec, s[0:1]
  59b8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  59c0: v_cmp_eq_u32_e32 vcc, 0, v9
  59c4: v_mov_b32_e32 v71, v55
  59c8: v_mov_b32_e32 v69, v54
  59cc: v_mov_b32_e32 v66, v53
  59d0: s_xor_b64 s[0:1], s[0:1], -1
  59d4: s_or_b64 s[0:1], s[0:1], vcc
  59d8: s_and_saveexec_b64 s[0:1], s[0:1]
  59dc: v_cmp_eq_u32_e32 vcc, -1, v56
  59e0: v_add_f32_e32 v69, v70, v54
  59e4: v_add_f32_e32 v68, v68, v55
  59e8: v_add_f32_e32 v70, v72, v53
  59ec: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  59f4: v_rcp_f32_e32 v66, v66
  59f8: v_mul_legacy_f32_e32 v71, v68, v66
  59fc: v_mul_legacy_f32_e32 v69, v69, v66
  5a00: v_mul_legacy_f32_e32 v66, v70, v66
  5a04: s_mov_b64 exec, s[0:1]
  5a08: v_cmp_eq_u32_e32 vcc, -1, v56
  5a0c: v_mov_b32_e32 v73, v52
  5a10: s_xor_b64 s[0:1], vcc, -1
  5a14: s_and_saveexec_b64 s[0:1], s[0:1]
  5a18: s_cbranch_execz 12                                   ; -> L_5a4c
  5a1c: s_load_dwordx8 s[16:23], s[72:73], 64
  5a24: s_waitcnt lgkmcnt(0)
  5a28: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5a34: s_waitcnt vmcnt(0)
  5a38: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  5a40: v_cmp_le_f32_e32 vcc, 0, v68
  5a44: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_5a4c:
  5a4c: s_mov_b64 exec, s[2:3]
  5a50: v_mov_b32_e32 v68, v61
  5a54: v_mov_b32_e32 v70, v59
  5a58: v_mov_b32_e32 v72, v58
L_5a5c:
  5a5c: s_mov_b64 exec, s[38:39]
L_5a60:
  5a60: s_andn2_b64 exec, s[36:37], exec
  5a64: s_cbranch_execz 0xcb0                                ; -> L_8d28
  5a68: v_cvt_f32_i32_e32 v58, v75
  5a6c: v_cvt_f32_i32_e32 v59, v74
  5a70: v_cmp_le_f32_e32 vcc, s92, v58
  5a74: v_cmp_le_f32_e64 s[0:1], s93, v59
  5a7c: s_or_b64 s[0:1], vcc, s[0:1]
  5a80: s_and_saveexec_b64 s[38:39], s[0:1]
  5a84: s_cbranch_execz 0x40b                                ; -> L_6ab4
  5a88: v_or_b32_e32 v58, v74, v57
  5a8c: s_mov_b64 s[40:41], exec
  5a90: v_cmpx_gt_i32_e32 0, v58
  5a94: s_cbranch_execz 0xda                                 ; -> L_5e00
  5a98: v_add_nc_u32_e32 v75, -1, v11
  5a9c: v_mov_b32_e32 v73, v52
  5aa0: v_mov_b32_e32 v58, v55
  5aa4: v_mov_b32_e32 v59, v54
  5aa8: v_mov_b32_e32 v61, v53
  5aac: v_or_b32_e32 v76, v75, v10
  5ab0: v_mov_b32_e32 v66, v53
  5ab4: v_mov_b32_e32 v63, v53
  5ab8: v_mov_b32_e32 v60, v53
  5abc: v_mov_b32_e32 v68, v53
  5ac0: v_mov_b32_e32 v69, v54
  5ac4: v_mov_b32_e32 v65, v54
  5ac8: v_mov_b32_e32 v62, v54
  5acc: v_mov_b32_e32 v70, v54
  5ad0: v_mov_b32_e32 v71, v55
  5ad4: v_mov_b32_e32 v67, v55
  5ad8: v_mov_b32_e32 v64, v55
  5adc: v_mov_b32_e32 v72, v55
  5ae0: s_mov_b64 s[42:43], exec
  5ae4: v_cmpx_lt_i32_e32 -1, v76
  5ae8: s_cbranch_execz 0xc4                                 ; -> L_5dfc
  5aec: v_cvt_f32_i32_e32 v58, v10
  5af0: v_cvt_f32_i32_e32 v59, v75
  5af4: v_mov_b32_e32 v73, v52
  5af8: v_mov_b32_e32 v61, v53
  5afc: v_mov_b32_e32 v66, v53
  5b00: v_cmp_gt_f32_e32 vcc, s92, v58
  5b04: v_cmp_gt_f32_e64 s[0:1], s93, v59
  5b0c: v_mov_b32_e32 v58, v55
  5b10: v_mov_b32_e32 v59, v54
  5b14: v_mov_b32_e32 v63, v53
  5b18: v_mov_b32_e32 v60, v53
  5b1c: v_mov_b32_e32 v68, v53
  5b20: v_mov_b32_e32 v69, v54
  5b24: v_mov_b32_e32 v65, v54
  5b28: v_mov_b32_e32 v62, v54
  5b2c: v_mov_b32_e32 v70, v54
  5b30: v_mov_b32_e32 v71, v55
  5b34: v_mov_b32_e32 v67, v55
  5b38: v_mov_b32_e32 v64, v55
  5b3c: v_mov_b32_e32 v72, v55
  5b40: s_and_b64 s[0:1], vcc, s[0:1]
  5b44: s_and_saveexec_b64 s[44:45], s[0:1]
  5b48: s_cbranch_execz 0xac                                 ; -> L_5dfc
  5b4c: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5b58: v_mov_b32_e32 v73, v52
  5b5c: v_mov_b32_e32 v58, v55
  5b60: v_mov_b32_e32 v59, v54
  5b64: v_mov_b32_e32 v61, v53
  5b68: v_mov_b32_e32 v66, v53
  5b6c: v_mov_b32_e32 v63, v53
  5b70: v_mov_b32_e32 v60, v53
  5b74: v_mov_b32_e32 v68, v53
  5b78: v_mov_b32_e32 v69, v54
  5b7c: v_mov_b32_e32 v65, v54
  5b80: v_mov_b32_e32 v62, v54
  5b84: v_mov_b32_e32 v70, v54
  5b88: v_mov_b32_e32 v71, v55
  5b8c: v_mov_b32_e32 v67, v55
  5b90: v_mov_b32_e32 v72, v55
  5b94: s_mov_b64 s[46:47], exec
  5b98: s_waitcnt vmcnt(0)
  5b9c: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  5ba4: v_mov_b32_e32 v64, v55
  5ba8: v_cmpx_eq_u32_e32 0, v76
  5bac: s_cbranch_execz 0x93                                 ; -> L_5dfc
  5bb0: s_nop 0
  5bb4: s_nop 0
  5bb8: s_nop 0
  5bbc: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  5bc8: v_mov_b32_e32 v73, v52
  5bcc: v_mov_b32_e32 v58, v55
  5bd0: v_mov_b32_e32 v59, v54
  5bd4: v_mov_b32_e32 v61, v53
  5bd8: v_mov_b32_e32 v66, v53
  5bdc: v_mov_b32_e32 v63, v53
  5be0: v_mov_b32_e32 v60, v53
  5be4: v_mov_b32_e32 v69, v54
  5be8: v_mov_b32_e32 v65, v54
  5bec: v_mov_b32_e32 v62, v54
  5bf0: v_mov_b32_e32 v71, v55
  5bf4: v_mov_b32_e32 v67, v55
  5bf8: v_mov_b32_e32 v64, v55
  5bfc: s_waitcnt vmcnt(0)
  5c00: v_cmp_lg_f32_e32 vcc, 0, v76
  5c04: v_cmp_lg_f32_e64 s[0:1], 0, v77
  5c0c: v_cmp_lg_f32_e64 s[2:3], 0, v78
  5c14: s_or_b64 s[0:1], vcc, s[0:1]
  5c18: s_or_b64 s[0:1], s[2:3], s[0:1]
  5c1c: s_and_saveexec_b64 s[2:3], s[0:1]
  5c20: s_cbranch_execz 0x72                                 ; -> L_5dec
  5c24: s_buffer_load_dword s16, s[48:51], null
  5c2c: v_cmp_eq_u32_e32 vcc, -1, v56
  5c30: s_xor_b64 s[0:1], vcc, -1
  5c34: v_cmp_eq_u32_e32 vcc, 0, v6
  5c38: s_or_b64 s[0:1], s[0:1], vcc
  5c3c: s_waitcnt lgkmcnt(0)
  5c40: v_mul_legacy_f32_e32 v58, s16, v77
  5c44: v_mul_legacy_f32_e32 v60, s16, v76
  5c48: v_mul_legacy_f32_e32 v61, s16, v78
  5c4c: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  5c54: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  5c5c: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  5c64: v_fma_f32 v59, v59, v96, 1.0
  5c6c: v_rcp_f32_e32 v59, v59
  5c70: v_mul_legacy_f32_e32 v70, v58, v59
  5c74: v_mul_legacy_f32_e32 v72, v61, v59
  5c78: v_mul_legacy_f32_e32 v68, v60, v59
  5c7c: v_mov_b32_e32 v58, v55
  5c80: v_mov_b32_e32 v59, v54
  5c84: v_mov_b32_e32 v61, v53
  5c88: s_and_saveexec_b64 s[0:1], s[0:1]
  5c8c: v_cmp_eq_u32_e32 vcc, -1, v56
  5c90: v_add_f32_e32 v59, v70, v54
  5c94: v_add_f32_e32 v61, v72, v53
  5c98: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  5ca0: v_rcp_f32_e32 v60, v58
  5ca4: v_add_f32_e32 v58, v68, v55
  5ca8: v_mul_legacy_f32_e32 v58, v58, v60
  5cac: v_mul_legacy_f32_e32 v59, v59, v60
  5cb0: v_mul_legacy_f32_e32 v61, v61, v60
  5cb4: s_mov_b64 exec, s[0:1]
  5cb8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  5cc0: v_cmp_eq_u32_e32 vcc, 0, v7
  5cc4: v_mov_b32_e32 v64, v55
  5cc8: v_mov_b32_e32 v62, v54
  5ccc: v_mov_b32_e32 v60, v53
  5cd0: s_xor_b64 s[0:1], s[0:1], -1
  5cd4: s_or_b64 s[0:1], s[0:1], vcc
  5cd8: s_and_saveexec_b64 s[0:1], s[0:1]
  5cdc: v_cmp_eq_u32_e32 vcc, -1, v56
  5ce0: v_add_f32_e32 v62, v68, v55
  5ce4: v_add_f32_e32 v63, v70, v54
  5ce8: v_add_f32_e32 v65, v72, v53
  5cec: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  5cf4: v_rcp_f32_e32 v60, v60
  5cf8: v_mul_legacy_f32_e32 v64, v62, v60
  5cfc: v_mul_legacy_f32_e32 v62, v63, v60
  5d00: v_mul_legacy_f32_e32 v60, v65, v60
  5d04: s_mov_b64 exec, s[0:1]
  5d08: v_cmp_eq_u32_e64 s[0:1], -1, v56
  5d10: v_cmp_eq_u32_e32 vcc, 0, v8
  5d14: v_mov_b32_e32 v67, v55
  5d18: v_mov_b32_e32 v65, v54
  5d1c: v_mov_b32_e32 v63, v53
  5d20: s_xor_b64 s[0:1], s[0:1], -1
  5d24: s_or_b64 s[0:1], s[0:1], vcc
  5d28: s_and_saveexec_b64 s[0:1], s[0:1]
  5d2c: v_cmp_eq_u32_e32 vcc, -1, v56
  5d30: v_add_f32_e32 v65, v68, v55
  5d34: v_add_f32_e32 v66, v70, v54
  5d38: v_add_f32_e32 v69, v72, v53
  5d3c: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  5d44: v_rcp_f32_e32 v63, v63
  5d48: v_mul_legacy_f32_e32 v67, v65, v63
  5d4c: v_mul_legacy_f32_e32 v65, v66, v63
  5d50: v_mul_legacy_f32_e32 v63, v69, v63
  5d54: s_mov_b64 exec, s[0:1]
  5d58: v_cmp_eq_u32_e64 s[0:1], -1, v56
  5d60: v_cmp_eq_u32_e32 vcc, 0, v9
  5d64: v_mov_b32_e32 v71, v55
  5d68: v_mov_b32_e32 v69, v54
  5d6c: v_mov_b32_e32 v66, v53
  5d70: s_xor_b64 s[0:1], s[0:1], -1
  5d74: s_or_b64 s[0:1], s[0:1], vcc
  5d78: s_and_saveexec_b64 s[0:1], s[0:1]
  5d7c: v_cmp_eq_u32_e32 vcc, -1, v56
  5d80: v_add_f32_e32 v69, v70, v54
  5d84: v_add_f32_e32 v68, v68, v55
  5d88: v_add_f32_e32 v70, v72, v53
  5d8c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  5d94: v_rcp_f32_e32 v66, v66
  5d98: v_mul_legacy_f32_e32 v71, v68, v66
  5d9c: v_mul_legacy_f32_e32 v69, v69, v66
  5da0: v_mul_legacy_f32_e32 v66, v70, v66
  5da4: s_mov_b64 exec, s[0:1]
  5da8: v_cmp_eq_u32_e32 vcc, -1, v56
  5dac: v_mov_b32_e32 v73, v52
  5db0: s_xor_b64 s[0:1], vcc, -1
  5db4: s_and_saveexec_b64 s[0:1], s[0:1]
  5db8: s_cbranch_execz 12                                   ; -> L_5dec
  5dbc: s_load_dwordx8 s[16:23], s[72:73], 64
  5dc4: s_waitcnt lgkmcnt(0)
  5dc8: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5dd4: s_waitcnt vmcnt(0)
  5dd8: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  5de0: v_cmp_le_f32_e32 vcc, 0, v68
  5de4: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_5dec:
  5dec: s_mov_b64 exec, s[2:3]
  5df0: v_mov_b32_e32 v68, v61
  5df4: v_mov_b32_e32 v70, v59
  5df8: v_mov_b32_e32 v72, v58
L_5dfc:
  5dfc: s_mov_b64 exec, s[42:43]
L_5e00:
  5e00: s_andn2_b64 exec, s[40:41], exec
  5e04: s_cbranch_execz 0x32a                                ; -> L_6ab0
  5e08: v_cvt_f32_i32_e32 v58, v57
  5e0c: v_cvt_f32_i32_e32 v59, v74
  5e10: v_cmp_le_f32_e32 vcc, s92, v58
  5e14: v_cmp_le_f32_e64 s[0:1], s93, v59
  5e1c: s_or_b64 s[0:1], vcc, s[0:1]
  5e20: s_and_saveexec_b64 s[42:43], s[0:1]
  5e24: s_cbranch_execz 0xda                                 ; -> L_6190
  5e28: v_add_nc_u32_e32 v75, -1, v11
  5e2c: v_mov_b32_e32 v73, v52
  5e30: v_mov_b32_e32 v58, v55
  5e34: v_mov_b32_e32 v59, v54
  5e38: v_mov_b32_e32 v61, v53
  5e3c: v_or_b32_e32 v76, v75, v10
  5e40: v_mov_b32_e32 v66, v53
  5e44: v_mov_b32_e32 v63, v53
  5e48: v_mov_b32_e32 v60, v53
  5e4c: v_mov_b32_e32 v68, v53
  5e50: v_mov_b32_e32 v69, v54
  5e54: v_mov_b32_e32 v65, v54
  5e58: v_mov_b32_e32 v62, v54
  5e5c: v_mov_b32_e32 v70, v54
  5e60: v_mov_b32_e32 v71, v55
  5e64: v_mov_b32_e32 v67, v55
  5e68: v_mov_b32_e32 v64, v55
  5e6c: v_mov_b32_e32 v72, v55
  5e70: s_mov_b64 s[44:45], exec
  5e74: v_cmpx_lt_i32_e32 -1, v76
  5e78: s_cbranch_execz 0xc4                                 ; -> L_618c
  5e7c: v_cvt_f32_i32_e32 v58, v10
  5e80: v_cvt_f32_i32_e32 v59, v75
  5e84: v_mov_b32_e32 v73, v52
  5e88: v_mov_b32_e32 v61, v53
  5e8c: v_mov_b32_e32 v66, v53
  5e90: v_cmp_gt_f32_e32 vcc, s92, v58
  5e94: v_cmp_gt_f32_e64 s[0:1], s93, v59
  5e9c: v_mov_b32_e32 v58, v55
  5ea0: v_mov_b32_e32 v59, v54
  5ea4: v_mov_b32_e32 v63, v53
  5ea8: v_mov_b32_e32 v60, v53
  5eac: v_mov_b32_e32 v68, v53
  5eb0: v_mov_b32_e32 v69, v54
  5eb4: v_mov_b32_e32 v65, v54
  5eb8: v_mov_b32_e32 v62, v54
  5ebc: v_mov_b32_e32 v70, v54
  5ec0: v_mov_b32_e32 v71, v55
  5ec4: v_mov_b32_e32 v67, v55
  5ec8: v_mov_b32_e32 v64, v55
  5ecc: v_mov_b32_e32 v72, v55
  5ed0: s_and_b64 s[0:1], vcc, s[0:1]
  5ed4: s_and_saveexec_b64 s[46:47], s[0:1]
  5ed8: s_cbranch_execz 0xac                                 ; -> L_618c
  5edc: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5ee8: v_mov_b32_e32 v73, v52
  5eec: v_mov_b32_e32 v58, v55
  5ef0: v_mov_b32_e32 v59, v54
  5ef4: v_mov_b32_e32 v61, v53
  5ef8: v_mov_b32_e32 v66, v53
  5efc: v_mov_b32_e32 v63, v53
  5f00: v_mov_b32_e32 v60, v53
  5f04: v_mov_b32_e32 v68, v53
  5f08: v_mov_b32_e32 v69, v54
  5f0c: v_mov_b32_e32 v65, v54
  5f10: v_mov_b32_e32 v62, v54
  5f14: v_mov_b32_e32 v70, v54
  5f18: v_mov_b32_e32 v71, v55
  5f1c: v_mov_b32_e32 v67, v55
  5f20: v_mov_b32_e32 v72, v55
  5f24: s_mov_b64 s[60:61], exec
  5f28: s_waitcnt vmcnt(0)
  5f2c: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  5f34: v_mov_b32_e32 v64, v55
  5f38: v_cmpx_eq_u32_e32 0, v76
  5f3c: s_cbranch_execz 0x93                                 ; -> L_618c
  5f40: s_nop 0
  5f44: s_nop 0
  5f48: s_nop 0
  5f4c: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  5f58: v_mov_b32_e32 v73, v52
  5f5c: v_mov_b32_e32 v58, v55
  5f60: v_mov_b32_e32 v59, v54
  5f64: v_mov_b32_e32 v61, v53
  5f68: v_mov_b32_e32 v66, v53
  5f6c: v_mov_b32_e32 v63, v53
  5f70: v_mov_b32_e32 v60, v53
  5f74: v_mov_b32_e32 v69, v54
  5f78: v_mov_b32_e32 v65, v54
  5f7c: v_mov_b32_e32 v62, v54
  5f80: v_mov_b32_e32 v71, v55
  5f84: v_mov_b32_e32 v67, v55
  5f88: v_mov_b32_e32 v64, v55
  5f8c: s_waitcnt vmcnt(0)
  5f90: v_cmp_lg_f32_e32 vcc, 0, v76
  5f94: v_cmp_lg_f32_e64 s[0:1], 0, v77
  5f9c: v_cmp_lg_f32_e64 s[2:3], 0, v78
  5fa4: s_or_b64 s[0:1], vcc, s[0:1]
  5fa8: s_or_b64 s[0:1], s[2:3], s[0:1]
  5fac: s_and_saveexec_b64 s[2:3], s[0:1]
  5fb0: s_cbranch_execz 0x72                                 ; -> L_617c
  5fb4: s_buffer_load_dword s16, s[48:51], null
  5fbc: v_cmp_eq_u32_e32 vcc, -1, v56
  5fc0: s_xor_b64 s[0:1], vcc, -1
  5fc4: v_cmp_eq_u32_e32 vcc, 0, v6
  5fc8: s_or_b64 s[0:1], s[0:1], vcc
  5fcc: s_waitcnt lgkmcnt(0)
  5fd0: v_mul_legacy_f32_e32 v58, s16, v77
  5fd4: v_mul_legacy_f32_e32 v60, s16, v76
  5fd8: v_mul_legacy_f32_e32 v61, s16, v78
  5fdc: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  5fe4: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  5fec: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  5ff4: v_fma_f32 v59, v59, v96, 1.0
  5ffc: v_rcp_f32_e32 v59, v59
  6000: v_mul_legacy_f32_e32 v70, v58, v59
  6004: v_mul_legacy_f32_e32 v72, v61, v59
  6008: v_mul_legacy_f32_e32 v68, v60, v59
  600c: v_mov_b32_e32 v58, v55
  6010: v_mov_b32_e32 v59, v54
  6014: v_mov_b32_e32 v61, v53
  6018: s_and_saveexec_b64 s[0:1], s[0:1]
  601c: v_cmp_eq_u32_e32 vcc, -1, v56
  6020: v_add_f32_e32 v59, v70, v54
  6024: v_add_f32_e32 v61, v72, v53
  6028: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  6030: v_rcp_f32_e32 v60, v58
  6034: v_add_f32_e32 v58, v68, v55
  6038: v_mul_legacy_f32_e32 v58, v58, v60
  603c: v_mul_legacy_f32_e32 v59, v59, v60
  6040: v_mul_legacy_f32_e32 v61, v61, v60
  6044: s_mov_b64 exec, s[0:1]
  6048: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6050: v_cmp_eq_u32_e32 vcc, 0, v7
  6054: v_mov_b32_e32 v64, v55
  6058: v_mov_b32_e32 v62, v54
  605c: v_mov_b32_e32 v60, v53
  6060: s_xor_b64 s[0:1], s[0:1], -1
  6064: s_or_b64 s[0:1], s[0:1], vcc
  6068: s_and_saveexec_b64 s[0:1], s[0:1]
  606c: v_cmp_eq_u32_e32 vcc, -1, v56
  6070: v_add_f32_e32 v62, v68, v55
  6074: v_add_f32_e32 v63, v70, v54
  6078: v_add_f32_e32 v65, v72, v53
  607c: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  6084: v_rcp_f32_e32 v60, v60
  6088: v_mul_legacy_f32_e32 v64, v62, v60
  608c: v_mul_legacy_f32_e32 v62, v63, v60
  6090: v_mul_legacy_f32_e32 v60, v65, v60
  6094: s_mov_b64 exec, s[0:1]
  6098: v_cmp_eq_u32_e64 s[0:1], -1, v56
  60a0: v_cmp_eq_u32_e32 vcc, 0, v8
  60a4: v_mov_b32_e32 v67, v55
  60a8: v_mov_b32_e32 v65, v54
  60ac: v_mov_b32_e32 v63, v53
  60b0: s_xor_b64 s[0:1], s[0:1], -1
  60b4: s_or_b64 s[0:1], s[0:1], vcc
  60b8: s_and_saveexec_b64 s[0:1], s[0:1]
  60bc: v_cmp_eq_u32_e32 vcc, -1, v56
  60c0: v_add_f32_e32 v65, v68, v55
  60c4: v_add_f32_e32 v66, v70, v54
  60c8: v_add_f32_e32 v69, v72, v53
  60cc: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  60d4: v_rcp_f32_e32 v63, v63
  60d8: v_mul_legacy_f32_e32 v67, v65, v63
  60dc: v_mul_legacy_f32_e32 v65, v66, v63
  60e0: v_mul_legacy_f32_e32 v63, v69, v63
  60e4: s_mov_b64 exec, s[0:1]
  60e8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  60f0: v_cmp_eq_u32_e32 vcc, 0, v9
  60f4: v_mov_b32_e32 v71, v55
  60f8: v_mov_b32_e32 v69, v54
  60fc: v_mov_b32_e32 v66, v53
  6100: s_xor_b64 s[0:1], s[0:1], -1
  6104: s_or_b64 s[0:1], s[0:1], vcc
  6108: s_and_saveexec_b64 s[0:1], s[0:1]
  610c: v_cmp_eq_u32_e32 vcc, -1, v56
  6110: v_add_f32_e32 v69, v70, v54
  6114: v_add_f32_e32 v68, v68, v55
  6118: v_add_f32_e32 v70, v72, v53
  611c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  6124: v_rcp_f32_e32 v66, v66
  6128: v_mul_legacy_f32_e32 v71, v68, v66
  612c: v_mul_legacy_f32_e32 v69, v69, v66
  6130: v_mul_legacy_f32_e32 v66, v70, v66
  6134: s_mov_b64 exec, s[0:1]
  6138: v_cmp_eq_u32_e32 vcc, -1, v56
  613c: v_mov_b32_e32 v73, v52
  6140: s_xor_b64 s[0:1], vcc, -1
  6144: s_and_saveexec_b64 s[0:1], s[0:1]
  6148: s_cbranch_execz 12                                   ; -> L_617c
  614c: s_load_dwordx8 s[16:23], s[72:73], 64
  6154: s_waitcnt lgkmcnt(0)
  6158: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  6164: s_waitcnt vmcnt(0)
  6168: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  6170: v_cmp_le_f32_e32 vcc, 0, v68
  6174: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_617c:
  617c: s_mov_b64 exec, s[2:3]
  6180: v_mov_b32_e32 v68, v61
  6184: v_mov_b32_e32 v70, v59
  6188: v_mov_b32_e32 v72, v58
L_618c:
  618c: s_mov_b64 exec, s[44:45]
L_6190:
  6190: s_andn2_b64 exec, s[42:43], exec
  6194: s_cbranch_execz 0x246                                ; -> L_6ab0
  6198: image_load v58, [v57,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  61a4: s_mov_b64 s[44:45], exec
  61a8: s_waitcnt vmcnt(0)
  61ac: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  61b4: v_cmpx_eq_u32_e32 0, v58
  61b8: s_cbranch_execz 0x162                                ; -> L_6744
  61bc: s_nop 0
  61c0: s_nop 0
  61c4: s_nop 0
  61c8: image_load v[58:60], [v57,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  61d4: s_waitcnt vmcnt(0)
  61d8: v_cmp_lg_f32_e32 vcc, 0, v58
  61dc: v_cmp_lg_f32_e64 s[0:1], 0, v59
  61e4: v_cmp_lg_f32_e64 s[2:3], 0, v60
  61ec: s_or_b64 s[0:1], vcc, s[0:1]
  61f0: s_or_b64 s[0:1], s[2:3], s[0:1]
  61f4: s_and_saveexec_b64 s[46:47], s[0:1]
  61f8: s_cbranch_execz 0x76                                 ; -> L_63d4
  61fc: s_buffer_load_dword s2, s[48:51], null
  6204: v_cmp_eq_u32_e32 vcc, -1, v56
  6208: v_mov_b32_e32 v72, v55
  620c: v_mov_b32_e32 v70, v54
  6210: v_mov_b32_e32 v68, v53
  6214: s_xor_b64 s[0:1], vcc, -1
  6218: v_cmp_eq_u32_e32 vcc, 0, v6
  621c: s_or_b64 s[0:1], s[0:1], vcc
  6220: s_waitcnt lgkmcnt(0)
  6224: v_mul_legacy_f32_e32 v59, s2, v59
  6228: v_mul_legacy_f32_e32 v58, s2, v58
  622c: v_mul_legacy_f32_e32 v60, s2, v60
  6230: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  6238: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  6240: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  6248: v_fma_f32 v61, v61, v96, 1.0
  6250: v_rcp_f32_e32 v61, v61
  6254: v_mul_legacy_f32_e32 v73, v58, v61
  6258: v_mul_legacy_f32_e32 v75, v59, v61
  625c: v_mul_legacy_f32_e32 v76, v60, v61
  6260: s_and_saveexec_b64 s[0:1], s[0:1]
  6264: v_cmp_eq_u32_e32 vcc, -1, v56
  6268: v_add_f32_e32 v59, v73, v55
  626c: v_add_f32_e32 v60, v75, v54
  6270: v_add_f32_e32 v61, v76, v53
  6274: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  627c: v_rcp_f32_e32 v58, v58
  6280: v_mul_legacy_f32_e32 v72, v59, v58
  6284: v_mul_legacy_f32_e32 v70, v60, v58
  6288: v_mul_legacy_f32_e32 v68, v61, v58
  628c: s_mov_b64 exec, s[0:1]
  6290: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6298: v_cmp_eq_u32_e32 vcc, 0, v7
  629c: v_mov_b32_e32 v61, v68
  62a0: v_mov_b32_e32 v59, v70
  62a4: v_mov_b32_e32 v58, v72
  62a8: v_mov_b32_e32 v64, v55
  62ac: v_mov_b32_e32 v62, v54
  62b0: v_mov_b32_e32 v60, v53
  62b4: s_xor_b64 s[0:1], s[0:1], -1
  62b8: s_or_b64 s[0:1], s[0:1], vcc
  62bc: s_and_saveexec_b64 s[0:1], s[0:1]
  62c0: v_cmp_eq_u32_e32 vcc, -1, v56
  62c4: v_add_f32_e32 v62, v73, v55
  62c8: v_add_f32_e32 v63, v75, v54
  62cc: v_add_f32_e32 v65, v76, v53
  62d0: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  62d8: v_rcp_f32_e32 v60, v60
  62dc: v_mul_legacy_f32_e32 v64, v62, v60
  62e0: v_mul_legacy_f32_e32 v62, v63, v60
  62e4: v_mul_legacy_f32_e32 v60, v65, v60
  62e8: s_mov_b64 exec, s[0:1]
  62ec: v_cmp_eq_u32_e64 s[0:1], -1, v56
  62f4: v_cmp_eq_u32_e32 vcc, 0, v8
  62f8: v_mov_b32_e32 v67, v55
  62fc: v_mov_b32_e32 v65, v54
  6300: v_mov_b32_e32 v63, v53
  6304: s_xor_b64 s[0:1], s[0:1], -1
  6308: s_or_b64 s[0:1], s[0:1], vcc
  630c: s_and_saveexec_b64 s[0:1], s[0:1]
  6310: v_cmp_eq_u32_e32 vcc, -1, v56
  6314: v_add_f32_e32 v65, v73, v55
  6318: v_add_f32_e32 v66, v75, v54
  631c: v_add_f32_e32 v69, v76, v53
  6320: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  6328: v_rcp_f32_e32 v63, v63
  632c: v_mul_legacy_f32_e32 v67, v65, v63
  6330: v_mul_legacy_f32_e32 v65, v66, v63
  6334: v_mul_legacy_f32_e32 v63, v69, v63
  6338: s_mov_b64 exec, s[0:1]
  633c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6344: v_cmp_eq_u32_e32 vcc, 0, v9
  6348: v_mov_b32_e32 v71, v55
  634c: v_mov_b32_e32 v69, v54
  6350: v_mov_b32_e32 v66, v53
  6354: s_xor_b64 s[0:1], s[0:1], -1
  6358: s_or_b64 s[0:1], s[0:1], vcc
  635c: s_and_saveexec_b64 s[0:1], s[0:1]
  6360: v_cmp_eq_u32_e32 vcc, -1, v56
  6364: v_add_f32_e32 v69, v73, v55
  6368: v_add_f32_e32 v73, v75, v54
  636c: v_add_f32_e32 v75, v76, v53
  6370: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  6378: v_rcp_f32_e32 v66, v66
  637c: v_mul_legacy_f32_e32 v71, v69, v66
  6380: v_mul_legacy_f32_e32 v69, v73, v66
  6384: v_mul_legacy_f32_e32 v66, v75, v66
  6388: s_mov_b64 exec, s[0:1]
  638c: v_cmp_eq_u32_e32 vcc, -1, v56
  6390: v_mov_b32_e32 v73, v52
  6394: s_xor_b64 s[0:1], vcc, -1
  6398: s_and_saveexec_b64 s[0:1], s[0:1]
  639c: s_cbranch_execz 12                                   ; -> L_63d0
  63a0: s_load_dwordx8 s[16:23], s[72:73], 64
  63a8: s_waitcnt lgkmcnt(0)
  63ac: image_load v73, [v57,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  63b8: s_waitcnt vmcnt(0)
  63bc: v_min_f32_e32 v74, 0x461c4000, v73                   ; 0x461c4000=10000f
  63c4: v_cmp_le_f32_e32 vcc, 0, v73
  63c8: v_cndmask_b32_e32 v73, 0x461c4000, v74, vcc          ; 0x461c4000=10000f
L_63d0:
  63d0: s_mov_b64 exec, s[0:1]
L_63d4:
  63d4: s_andn2_b64 exec, s[46:47], exec
  63d8: s_cbranch_execz 0xd9                                 ; -> L_6740
  63dc: v_add_nc_u32_e32 v74, -1, v11
  63e0: v_mov_b32_e32 v73, v52
  63e4: v_mov_b32_e32 v58, v55
  63e8: v_mov_b32_e32 v59, v54
  63ec: v_mov_b32_e32 v61, v53
  63f0: v_or_b32_e32 v75, v74, v10
  63f4: v_mov_b32_e32 v66, v53
  63f8: v_mov_b32_e32 v63, v53
  63fc: v_mov_b32_e32 v60, v53
  6400: v_mov_b32_e32 v68, v53
  6404: v_mov_b32_e32 v69, v54
  6408: v_mov_b32_e32 v65, v54
  640c: v_mov_b32_e32 v62, v54
  6410: v_mov_b32_e32 v70, v54
  6414: v_mov_b32_e32 v71, v55
  6418: v_mov_b32_e32 v67, v55
  641c: v_mov_b32_e32 v64, v55
  6420: v_mov_b32_e32 v72, v55
  6424: s_mov_b64 s[60:61], exec
  6428: v_cmpx_lt_i32_e32 -1, v75
  642c: s_cbranch_execz 0xc4                                 ; -> L_6740
  6430: v_cvt_f32_i32_e32 v58, v10
  6434: v_cvt_f32_i32_e32 v59, v74
  6438: v_mov_b32_e32 v73, v52
  643c: v_mov_b32_e32 v61, v53
  6440: v_mov_b32_e32 v66, v53
  6444: v_cmp_gt_f32_e32 vcc, s92, v58
  6448: v_cmp_gt_f32_e64 s[0:1], s93, v59
  6450: v_mov_b32_e32 v58, v55
  6454: v_mov_b32_e32 v59, v54
  6458: v_mov_b32_e32 v63, v53
  645c: v_mov_b32_e32 v60, v53
  6460: v_mov_b32_e32 v68, v53
  6464: v_mov_b32_e32 v69, v54
  6468: v_mov_b32_e32 v65, v54
  646c: v_mov_b32_e32 v62, v54
  6470: v_mov_b32_e32 v70, v54
  6474: v_mov_b32_e32 v71, v55
  6478: v_mov_b32_e32 v67, v55
  647c: v_mov_b32_e32 v64, v55
  6480: v_mov_b32_e32 v72, v55
  6484: s_and_b64 s[0:1], vcc, s[0:1]
  6488: s_and_saveexec_b64 s[74:75], s[0:1]
  648c: s_cbranch_execz 0xac                                 ; -> L_6740
  6490: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  649c: v_mov_b32_e32 v73, v52
  64a0: v_mov_b32_e32 v58, v55
  64a4: v_mov_b32_e32 v59, v54
  64a8: v_mov_b32_e32 v61, v53
  64ac: v_mov_b32_e32 v66, v53
  64b0: v_mov_b32_e32 v63, v53
  64b4: v_mov_b32_e32 v60, v53
  64b8: v_mov_b32_e32 v68, v53
  64bc: v_mov_b32_e32 v69, v54
  64c0: v_mov_b32_e32 v65, v54
  64c4: v_mov_b32_e32 v62, v54
  64c8: v_mov_b32_e32 v70, v54
  64cc: v_mov_b32_e32 v71, v55
  64d0: v_mov_b32_e32 v67, v55
  64d4: v_mov_b32_e32 v72, v55
  64d8: s_mov_b64 s[76:77], exec
  64dc: s_waitcnt vmcnt(0)
  64e0: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  64e8: v_mov_b32_e32 v64, v55
  64ec: v_cmpx_eq_u32_e32 0, v75
  64f0: s_cbranch_execz 0x93                                 ; -> L_6740
  64f4: s_nop 0
  64f8: s_nop 0
  64fc: s_nop 0
  6500: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  650c: v_mov_b32_e32 v73, v52
  6510: v_mov_b32_e32 v58, v55
  6514: v_mov_b32_e32 v59, v54
  6518: v_mov_b32_e32 v61, v53
  651c: v_mov_b32_e32 v66, v53
  6520: v_mov_b32_e32 v63, v53
  6524: v_mov_b32_e32 v60, v53
  6528: v_mov_b32_e32 v69, v54
  652c: v_mov_b32_e32 v65, v54
  6530: v_mov_b32_e32 v62, v54
  6534: v_mov_b32_e32 v71, v55
  6538: v_mov_b32_e32 v67, v55
  653c: v_mov_b32_e32 v64, v55
  6540: s_waitcnt vmcnt(0)
  6544: v_cmp_lg_f32_e32 vcc, 0, v75
  6548: v_cmp_lg_f32_e64 s[0:1], 0, v76
  6550: v_cmp_lg_f32_e64 s[2:3], 0, v77
  6558: s_or_b64 s[0:1], vcc, s[0:1]
  655c: s_or_b64 s[0:1], s[2:3], s[0:1]
  6560: s_and_saveexec_b64 s[2:3], s[0:1]
  6564: s_cbranch_execz 0x72                                 ; -> L_6730
  6568: s_buffer_load_dword s16, s[48:51], null
  6570: v_cmp_eq_u32_e32 vcc, -1, v56
  6574: s_xor_b64 s[0:1], vcc, -1
  6578: v_cmp_eq_u32_e32 vcc, 0, v6
  657c: s_or_b64 s[0:1], s[0:1], vcc
  6580: s_waitcnt lgkmcnt(0)
  6584: v_mul_legacy_f32_e32 v58, s16, v76
  6588: v_mul_legacy_f32_e32 v60, s16, v75
  658c: v_mul_legacy_f32_e32 v61, s16, v77
  6590: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  6598: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  65a0: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  65a8: v_fma_f32 v59, v59, v96, 1.0
  65b0: v_rcp_f32_e32 v59, v59
  65b4: v_mul_legacy_f32_e32 v70, v58, v59
  65b8: v_mul_legacy_f32_e32 v72, v61, v59
  65bc: v_mul_legacy_f32_e32 v68, v60, v59
  65c0: v_mov_b32_e32 v58, v55
  65c4: v_mov_b32_e32 v59, v54
  65c8: v_mov_b32_e32 v61, v53
  65cc: s_and_saveexec_b64 s[0:1], s[0:1]
  65d0: v_cmp_eq_u32_e32 vcc, -1, v56
  65d4: v_add_f32_e32 v59, v70, v54
  65d8: v_add_f32_e32 v61, v72, v53
  65dc: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  65e4: v_rcp_f32_e32 v60, v58
  65e8: v_add_f32_e32 v58, v68, v55
  65ec: v_mul_legacy_f32_e32 v58, v58, v60
  65f0: v_mul_legacy_f32_e32 v59, v59, v60
  65f4: v_mul_legacy_f32_e32 v61, v61, v60
  65f8: s_mov_b64 exec, s[0:1]
  65fc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6604: v_cmp_eq_u32_e32 vcc, 0, v7
  6608: v_mov_b32_e32 v64, v55
  660c: v_mov_b32_e32 v62, v54
  6610: v_mov_b32_e32 v60, v53
  6614: s_xor_b64 s[0:1], s[0:1], -1
  6618: s_or_b64 s[0:1], s[0:1], vcc
  661c: s_and_saveexec_b64 s[0:1], s[0:1]
  6620: v_cmp_eq_u32_e32 vcc, -1, v56
  6624: v_add_f32_e32 v62, v68, v55
  6628: v_add_f32_e32 v63, v70, v54
  662c: v_add_f32_e32 v65, v72, v53
  6630: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  6638: v_rcp_f32_e32 v60, v60
  663c: v_mul_legacy_f32_e32 v64, v62, v60
  6640: v_mul_legacy_f32_e32 v62, v63, v60
  6644: v_mul_legacy_f32_e32 v60, v65, v60
  6648: s_mov_b64 exec, s[0:1]
  664c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6654: v_cmp_eq_u32_e32 vcc, 0, v8
  6658: v_mov_b32_e32 v67, v55
  665c: v_mov_b32_e32 v65, v54
  6660: v_mov_b32_e32 v63, v53
  6664: s_xor_b64 s[0:1], s[0:1], -1
  6668: s_or_b64 s[0:1], s[0:1], vcc
  666c: s_and_saveexec_b64 s[0:1], s[0:1]
  6670: v_cmp_eq_u32_e32 vcc, -1, v56
  6674: v_add_f32_e32 v65, v68, v55
  6678: v_add_f32_e32 v66, v70, v54
  667c: v_add_f32_e32 v69, v72, v53
  6680: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  6688: v_rcp_f32_e32 v63, v63
  668c: v_mul_legacy_f32_e32 v67, v65, v63
  6690: v_mul_legacy_f32_e32 v65, v66, v63
  6694: v_mul_legacy_f32_e32 v63, v69, v63
  6698: s_mov_b64 exec, s[0:1]
  669c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  66a4: v_cmp_eq_u32_e32 vcc, 0, v9
  66a8: v_mov_b32_e32 v71, v55
  66ac: v_mov_b32_e32 v69, v54
  66b0: v_mov_b32_e32 v66, v53
  66b4: s_xor_b64 s[0:1], s[0:1], -1
  66b8: s_or_b64 s[0:1], s[0:1], vcc
  66bc: s_and_saveexec_b64 s[0:1], s[0:1]
  66c0: v_cmp_eq_u32_e32 vcc, -1, v56
  66c4: v_add_f32_e32 v69, v70, v54
  66c8: v_add_f32_e32 v68, v68, v55
  66cc: v_add_f32_e32 v70, v72, v53
  66d0: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  66d8: v_rcp_f32_e32 v66, v66
  66dc: v_mul_legacy_f32_e32 v71, v68, v66
  66e0: v_mul_legacy_f32_e32 v69, v69, v66
  66e4: v_mul_legacy_f32_e32 v66, v70, v66
  66e8: s_mov_b64 exec, s[0:1]
  66ec: v_cmp_eq_u32_e32 vcc, -1, v56
  66f0: v_mov_b32_e32 v73, v52
  66f4: s_xor_b64 s[0:1], vcc, -1
  66f8: s_and_saveexec_b64 s[0:1], s[0:1]
  66fc: s_cbranch_execz 12                                   ; -> L_6730
  6700: s_load_dwordx8 s[16:23], s[72:73], 64
  6708: s_waitcnt lgkmcnt(0)
  670c: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  6718: s_waitcnt vmcnt(0)
  671c: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  6724: v_cmp_le_f32_e32 vcc, 0, v68
  6728: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_6730:
  6730: s_mov_b64 exec, s[2:3]
  6734: v_mov_b32_e32 v68, v61
  6738: v_mov_b32_e32 v70, v59
  673c: v_mov_b32_e32 v72, v58
L_6740:
  6740: s_mov_b64 exec, s[46:47]
L_6744:
  6744: s_andn2_b64 exec, s[44:45], exec
  6748: s_cbranch_execz 0xd9                                 ; -> L_6ab0
  674c: v_add_nc_u32_e32 v74, -1, v11
  6750: v_mov_b32_e32 v73, v52
  6754: v_mov_b32_e32 v58, v55
  6758: v_mov_b32_e32 v59, v54
  675c: v_mov_b32_e32 v61, v53
  6760: v_or_b32_e32 v75, v74, v10
  6764: v_mov_b32_e32 v66, v53
  6768: v_mov_b32_e32 v63, v53
  676c: v_mov_b32_e32 v60, v53
  6770: v_mov_b32_e32 v68, v53
  6774: v_mov_b32_e32 v69, v54
  6778: v_mov_b32_e32 v65, v54
  677c: v_mov_b32_e32 v62, v54
  6780: v_mov_b32_e32 v70, v54
  6784: v_mov_b32_e32 v71, v55
  6788: v_mov_b32_e32 v67, v55
  678c: v_mov_b32_e32 v64, v55
  6790: v_mov_b32_e32 v72, v55
  6794: s_mov_b64 s[46:47], exec
  6798: v_cmpx_lt_i32_e32 -1, v75
  679c: s_cbranch_execz 0xc4                                 ; -> L_6ab0
  67a0: v_cvt_f32_i32_e32 v58, v10
  67a4: v_cvt_f32_i32_e32 v59, v74
  67a8: v_mov_b32_e32 v73, v52
  67ac: v_mov_b32_e32 v61, v53
  67b0: v_mov_b32_e32 v66, v53
  67b4: v_cmp_gt_f32_e32 vcc, s92, v58
  67b8: v_cmp_gt_f32_e64 s[0:1], s93, v59
  67c0: v_mov_b32_e32 v58, v55
  67c4: v_mov_b32_e32 v59, v54
  67c8: v_mov_b32_e32 v63, v53
  67cc: v_mov_b32_e32 v60, v53
  67d0: v_mov_b32_e32 v68, v53
  67d4: v_mov_b32_e32 v69, v54
  67d8: v_mov_b32_e32 v65, v54
  67dc: v_mov_b32_e32 v62, v54
  67e0: v_mov_b32_e32 v70, v54
  67e4: v_mov_b32_e32 v71, v55
  67e8: v_mov_b32_e32 v67, v55
  67ec: v_mov_b32_e32 v64, v55
  67f0: v_mov_b32_e32 v72, v55
  67f4: s_and_b64 s[0:1], vcc, s[0:1]
  67f8: s_and_saveexec_b64 s[60:61], s[0:1]
  67fc: s_cbranch_execz 0xac                                 ; -> L_6ab0
  6800: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  680c: v_mov_b32_e32 v73, v52
  6810: v_mov_b32_e32 v58, v55
  6814: v_mov_b32_e32 v59, v54
  6818: v_mov_b32_e32 v61, v53
  681c: v_mov_b32_e32 v66, v53
  6820: v_mov_b32_e32 v63, v53
  6824: v_mov_b32_e32 v60, v53
  6828: v_mov_b32_e32 v68, v53
  682c: v_mov_b32_e32 v69, v54
  6830: v_mov_b32_e32 v65, v54
  6834: v_mov_b32_e32 v62, v54
  6838: v_mov_b32_e32 v70, v54
  683c: v_mov_b32_e32 v71, v55
  6840: v_mov_b32_e32 v67, v55
  6844: v_mov_b32_e32 v72, v55
  6848: s_mov_b64 s[74:75], exec
  684c: s_waitcnt vmcnt(0)
  6850: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  6858: v_mov_b32_e32 v64, v55
  685c: v_cmpx_eq_u32_e32 0, v75
  6860: s_cbranch_execz 0x93                                 ; -> L_6ab0
  6864: s_nop 0
  6868: s_nop 0
  686c: s_nop 0
  6870: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  687c: v_mov_b32_e32 v73, v52
  6880: v_mov_b32_e32 v58, v55
  6884: v_mov_b32_e32 v59, v54
  6888: v_mov_b32_e32 v61, v53
  688c: v_mov_b32_e32 v66, v53
  6890: v_mov_b32_e32 v63, v53
  6894: v_mov_b32_e32 v60, v53
  6898: v_mov_b32_e32 v69, v54
  689c: v_mov_b32_e32 v65, v54
  68a0: v_mov_b32_e32 v62, v54
  68a4: v_mov_b32_e32 v71, v55
  68a8: v_mov_b32_e32 v67, v55
  68ac: v_mov_b32_e32 v64, v55
  68b0: s_waitcnt vmcnt(0)
  68b4: v_cmp_lg_f32_e32 vcc, 0, v75
  68b8: v_cmp_lg_f32_e64 s[0:1], 0, v76
  68c0: v_cmp_lg_f32_e64 s[2:3], 0, v77
  68c8: s_or_b64 s[0:1], vcc, s[0:1]
  68cc: s_or_b64 s[0:1], s[2:3], s[0:1]
  68d0: s_and_saveexec_b64 s[2:3], s[0:1]
  68d4: s_cbranch_execz 0x72                                 ; -> L_6aa0
  68d8: s_buffer_load_dword s16, s[48:51], null
  68e0: v_cmp_eq_u32_e32 vcc, -1, v56
  68e4: s_xor_b64 s[0:1], vcc, -1
  68e8: v_cmp_eq_u32_e32 vcc, 0, v6
  68ec: s_or_b64 s[0:1], s[0:1], vcc
  68f0: s_waitcnt lgkmcnt(0)
  68f4: v_mul_legacy_f32_e32 v58, s16, v76
  68f8: v_mul_legacy_f32_e32 v60, s16, v75
  68fc: v_mul_legacy_f32_e32 v61, s16, v77
  6900: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  6908: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  6910: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  6918: v_fma_f32 v59, v59, v96, 1.0
  6920: v_rcp_f32_e32 v59, v59
  6924: v_mul_legacy_f32_e32 v70, v58, v59
  6928: v_mul_legacy_f32_e32 v72, v61, v59
  692c: v_mul_legacy_f32_e32 v68, v60, v59
  6930: v_mov_b32_e32 v58, v55
  6934: v_mov_b32_e32 v59, v54
  6938: v_mov_b32_e32 v61, v53
  693c: s_and_saveexec_b64 s[0:1], s[0:1]
  6940: v_cmp_eq_u32_e32 vcc, -1, v56
  6944: v_add_f32_e32 v59, v70, v54
  6948: v_add_f32_e32 v61, v72, v53
  694c: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  6954: v_rcp_f32_e32 v60, v58
  6958: v_add_f32_e32 v58, v68, v55
  695c: v_mul_legacy_f32_e32 v58, v58, v60
  6960: v_mul_legacy_f32_e32 v59, v59, v60
  6964: v_mul_legacy_f32_e32 v61, v61, v60
  6968: s_mov_b64 exec, s[0:1]
  696c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6974: v_cmp_eq_u32_e32 vcc, 0, v7
  6978: v_mov_b32_e32 v64, v55
  697c: v_mov_b32_e32 v62, v54
  6980: v_mov_b32_e32 v60, v53
  6984: s_xor_b64 s[0:1], s[0:1], -1
  6988: s_or_b64 s[0:1], s[0:1], vcc
  698c: s_and_saveexec_b64 s[0:1], s[0:1]
  6990: v_cmp_eq_u32_e32 vcc, -1, v56
  6994: v_add_f32_e32 v62, v68, v55
  6998: v_add_f32_e32 v63, v70, v54
  699c: v_add_f32_e32 v65, v72, v53
  69a0: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  69a8: v_rcp_f32_e32 v60, v60
  69ac: v_mul_legacy_f32_e32 v64, v62, v60
  69b0: v_mul_legacy_f32_e32 v62, v63, v60
  69b4: v_mul_legacy_f32_e32 v60, v65, v60
  69b8: s_mov_b64 exec, s[0:1]
  69bc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  69c4: v_cmp_eq_u32_e32 vcc, 0, v8
  69c8: v_mov_b32_e32 v67, v55
  69cc: v_mov_b32_e32 v65, v54
  69d0: v_mov_b32_e32 v63, v53
  69d4: s_xor_b64 s[0:1], s[0:1], -1
  69d8: s_or_b64 s[0:1], s[0:1], vcc
  69dc: s_and_saveexec_b64 s[0:1], s[0:1]
  69e0: v_cmp_eq_u32_e32 vcc, -1, v56
  69e4: v_add_f32_e32 v65, v68, v55
  69e8: v_add_f32_e32 v66, v70, v54
  69ec: v_add_f32_e32 v69, v72, v53
  69f0: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  69f8: v_rcp_f32_e32 v63, v63
  69fc: v_mul_legacy_f32_e32 v67, v65, v63
  6a00: v_mul_legacy_f32_e32 v65, v66, v63
  6a04: v_mul_legacy_f32_e32 v63, v69, v63
  6a08: s_mov_b64 exec, s[0:1]
  6a0c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6a14: v_cmp_eq_u32_e32 vcc, 0, v9
  6a18: v_mov_b32_e32 v71, v55
  6a1c: v_mov_b32_e32 v69, v54
  6a20: v_mov_b32_e32 v66, v53
  6a24: s_xor_b64 s[0:1], s[0:1], -1
  6a28: s_or_b64 s[0:1], s[0:1], vcc
  6a2c: s_and_saveexec_b64 s[0:1], s[0:1]
  6a30: v_cmp_eq_u32_e32 vcc, -1, v56
  6a34: v_add_f32_e32 v69, v70, v54
  6a38: v_add_f32_e32 v68, v68, v55
  6a3c: v_add_f32_e32 v70, v72, v53
  6a40: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  6a48: v_rcp_f32_e32 v66, v66
  6a4c: v_mul_legacy_f32_e32 v71, v68, v66
  6a50: v_mul_legacy_f32_e32 v69, v69, v66
  6a54: v_mul_legacy_f32_e32 v66, v70, v66
  6a58: s_mov_b64 exec, s[0:1]
  6a5c: v_cmp_eq_u32_e32 vcc, -1, v56
  6a60: v_mov_b32_e32 v73, v52
  6a64: s_xor_b64 s[0:1], vcc, -1
  6a68: s_and_saveexec_b64 s[0:1], s[0:1]
  6a6c: s_cbranch_execz 12                                   ; -> L_6aa0
  6a70: s_load_dwordx8 s[16:23], s[72:73], 64
  6a78: s_waitcnt lgkmcnt(0)
  6a7c: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  6a88: s_waitcnt vmcnt(0)
  6a8c: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  6a94: v_cmp_le_f32_e32 vcc, 0, v68
  6a98: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_6aa0:
  6aa0: s_mov_b64 exec, s[2:3]
  6aa4: v_mov_b32_e32 v68, v61
  6aa8: v_mov_b32_e32 v70, v59
  6aac: v_mov_b32_e32 v72, v58
L_6ab0:
  6ab0: s_mov_b64 exec, s[40:41]
L_6ab4:
  6ab4: s_andn2_b64 exec, s[38:39], exec
  6ab8: s_cbranch_execz 0x89b                                ; -> L_8d28
  6abc: image_load v58, [v75,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  6ac8: s_mov_b64 s[40:41], exec
  6acc: s_waitcnt vmcnt(0)
  6ad0: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  6ad8: v_cmpx_eq_u32_e32 0, v58
  6adc: s_cbranch_execz 0x48f                                ; -> L_7d1c
  6ae0: s_nop 0
  6ae4: s_nop 0
  6ae8: s_nop 0
  6aec: image_load v[58:60], [v75,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  6af8: s_waitcnt vmcnt(0)
  6afc: v_cmp_lg_f32_e32 vcc, 0, v58
  6b00: v_cmp_lg_f32_e64 s[0:1], 0, v59
  6b08: v_cmp_lg_f32_e64 s[2:3], 0, v60
  6b10: s_or_b64 s[0:1], vcc, s[0:1]
  6b14: s_or_b64 s[0:1], s[2:3], s[0:1]
  6b18: s_and_saveexec_b64 s[42:43], s[0:1]
  6b1c: s_cbranch_execz 0x76                                 ; -> L_6cf8
  6b20: s_buffer_load_dword s2, s[48:51], null
  6b28: v_cmp_eq_u32_e32 vcc, -1, v56
  6b2c: v_mov_b32_e32 v72, v55
  6b30: v_mov_b32_e32 v70, v54
  6b34: v_mov_b32_e32 v68, v53
  6b38: s_xor_b64 s[0:1], vcc, -1
  6b3c: v_cmp_eq_u32_e32 vcc, 0, v6
  6b40: s_or_b64 s[0:1], s[0:1], vcc
  6b44: s_waitcnt lgkmcnt(0)
  6b48: v_mul_legacy_f32_e32 v59, s2, v59
  6b4c: v_mul_legacy_f32_e32 v58, s2, v58
  6b50: v_mul_legacy_f32_e32 v60, s2, v60
  6b54: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  6b5c: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  6b64: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  6b6c: v_fma_f32 v61, v61, v96, 1.0
  6b74: v_rcp_f32_e32 v61, v61
  6b78: v_mul_legacy_f32_e32 v73, v58, v61
  6b7c: v_mul_legacy_f32_e32 v76, v59, v61
  6b80: v_mul_legacy_f32_e32 v77, v60, v61
  6b84: s_and_saveexec_b64 s[0:1], s[0:1]
  6b88: v_cmp_eq_u32_e32 vcc, -1, v56
  6b8c: v_add_f32_e32 v59, v73, v55
  6b90: v_add_f32_e32 v60, v76, v54
  6b94: v_add_f32_e32 v61, v77, v53
  6b98: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  6ba0: v_rcp_f32_e32 v58, v58
  6ba4: v_mul_legacy_f32_e32 v72, v59, v58
  6ba8: v_mul_legacy_f32_e32 v70, v60, v58
  6bac: v_mul_legacy_f32_e32 v68, v61, v58
  6bb0: s_mov_b64 exec, s[0:1]
  6bb4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6bbc: v_cmp_eq_u32_e32 vcc, 0, v7
  6bc0: v_mov_b32_e32 v61, v68
  6bc4: v_mov_b32_e32 v59, v70
  6bc8: v_mov_b32_e32 v58, v72
  6bcc: v_mov_b32_e32 v64, v55
  6bd0: v_mov_b32_e32 v62, v54
  6bd4: v_mov_b32_e32 v60, v53
  6bd8: s_xor_b64 s[0:1], s[0:1], -1
  6bdc: s_or_b64 s[0:1], s[0:1], vcc
  6be0: s_and_saveexec_b64 s[0:1], s[0:1]
  6be4: v_cmp_eq_u32_e32 vcc, -1, v56
  6be8: v_add_f32_e32 v62, v73, v55
  6bec: v_add_f32_e32 v63, v76, v54
  6bf0: v_add_f32_e32 v65, v77, v53
  6bf4: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  6bfc: v_rcp_f32_e32 v60, v60
  6c00: v_mul_legacy_f32_e32 v64, v62, v60
  6c04: v_mul_legacy_f32_e32 v62, v63, v60
  6c08: v_mul_legacy_f32_e32 v60, v65, v60
  6c0c: s_mov_b64 exec, s[0:1]
  6c10: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6c18: v_cmp_eq_u32_e32 vcc, 0, v8
  6c1c: v_mov_b32_e32 v67, v55
  6c20: v_mov_b32_e32 v65, v54
  6c24: v_mov_b32_e32 v63, v53
  6c28: s_xor_b64 s[0:1], s[0:1], -1
  6c2c: s_or_b64 s[0:1], s[0:1], vcc
  6c30: s_and_saveexec_b64 s[0:1], s[0:1]
  6c34: v_cmp_eq_u32_e32 vcc, -1, v56
  6c38: v_add_f32_e32 v65, v73, v55
  6c3c: v_add_f32_e32 v66, v76, v54
  6c40: v_add_f32_e32 v69, v77, v53
  6c44: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  6c4c: v_rcp_f32_e32 v63, v63
  6c50: v_mul_legacy_f32_e32 v67, v65, v63
  6c54: v_mul_legacy_f32_e32 v65, v66, v63
  6c58: v_mul_legacy_f32_e32 v63, v69, v63
  6c5c: s_mov_b64 exec, s[0:1]
  6c60: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6c68: v_cmp_eq_u32_e32 vcc, 0, v9
  6c6c: v_mov_b32_e32 v71, v55
  6c70: v_mov_b32_e32 v69, v54
  6c74: v_mov_b32_e32 v66, v53
  6c78: s_xor_b64 s[0:1], s[0:1], -1
  6c7c: s_or_b64 s[0:1], s[0:1], vcc
  6c80: s_and_saveexec_b64 s[0:1], s[0:1]
  6c84: v_cmp_eq_u32_e32 vcc, -1, v56
  6c88: v_add_f32_e32 v69, v73, v55
  6c8c: v_add_f32_e32 v73, v76, v54
  6c90: v_add_f32_e32 v76, v77, v53
  6c94: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  6c9c: v_rcp_f32_e32 v66, v66
  6ca0: v_mul_legacy_f32_e32 v71, v69, v66
  6ca4: v_mul_legacy_f32_e32 v69, v73, v66
  6ca8: v_mul_legacy_f32_e32 v66, v76, v66
  6cac: s_mov_b64 exec, s[0:1]
  6cb0: v_cmp_eq_u32_e32 vcc, -1, v56
  6cb4: v_mov_b32_e32 v73, v52
  6cb8: s_xor_b64 s[0:1], vcc, -1
  6cbc: s_and_saveexec_b64 s[0:1], s[0:1]
  6cc0: s_cbranch_execz 12                                   ; -> L_6cf4
  6cc4: s_load_dwordx8 s[16:23], s[72:73], 64
  6ccc: s_waitcnt lgkmcnt(0)
  6cd0: image_load v73, [v75,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  6cdc: s_waitcnt vmcnt(0)
  6ce0: v_min_f32_e32 v75, 0x461c4000, v73                   ; 0x461c4000=10000f
  6ce8: v_cmp_le_f32_e32 vcc, 0, v73
  6cec: v_cndmask_b32_e32 v73, 0x461c4000, v75, vcc          ; 0x461c4000=10000f
L_6cf4:
  6cf4: s_mov_b64 exec, s[0:1]
L_6cf8:
  6cf8: s_andn2_b64 exec, s[42:43], exec
  6cfc: s_cbranch_execz 0x406                                ; -> L_7d18
  6d00: v_or_b32_e32 v58, v74, v57
  6d04: s_mov_b64 s[44:45], exec
  6d08: v_cmpx_gt_i32_e32 0, v58
  6d0c: s_cbranch_execz 0xda                                 ; -> L_7078
  6d10: v_add_nc_u32_e32 v75, -1, v11
  6d14: v_mov_b32_e32 v73, v52
  6d18: v_mov_b32_e32 v58, v55
  6d1c: v_mov_b32_e32 v59, v54
  6d20: v_mov_b32_e32 v61, v53
  6d24: v_or_b32_e32 v76, v75, v10
  6d28: v_mov_b32_e32 v66, v53
  6d2c: v_mov_b32_e32 v63, v53
  6d30: v_mov_b32_e32 v60, v53
  6d34: v_mov_b32_e32 v68, v53
  6d38: v_mov_b32_e32 v69, v54
  6d3c: v_mov_b32_e32 v65, v54
  6d40: v_mov_b32_e32 v62, v54
  6d44: v_mov_b32_e32 v70, v54
  6d48: v_mov_b32_e32 v71, v55
  6d4c: v_mov_b32_e32 v67, v55
  6d50: v_mov_b32_e32 v64, v55
  6d54: v_mov_b32_e32 v72, v55
  6d58: s_mov_b64 s[46:47], exec
  6d5c: v_cmpx_lt_i32_e32 -1, v76
  6d60: s_cbranch_execz 0xc4                                 ; -> L_7074
  6d64: v_cvt_f32_i32_e32 v58, v10
  6d68: v_cvt_f32_i32_e32 v59, v75
  6d6c: v_mov_b32_e32 v73, v52
  6d70: v_mov_b32_e32 v61, v53
  6d74: v_mov_b32_e32 v66, v53
  6d78: v_cmp_gt_f32_e32 vcc, s92, v58
  6d7c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  6d84: v_mov_b32_e32 v58, v55
  6d88: v_mov_b32_e32 v59, v54
  6d8c: v_mov_b32_e32 v63, v53
  6d90: v_mov_b32_e32 v60, v53
  6d94: v_mov_b32_e32 v68, v53
  6d98: v_mov_b32_e32 v69, v54
  6d9c: v_mov_b32_e32 v65, v54
  6da0: v_mov_b32_e32 v62, v54
  6da4: v_mov_b32_e32 v70, v54
  6da8: v_mov_b32_e32 v71, v55
  6dac: v_mov_b32_e32 v67, v55
  6db0: v_mov_b32_e32 v64, v55
  6db4: v_mov_b32_e32 v72, v55
  6db8: s_and_b64 s[0:1], vcc, s[0:1]
  6dbc: s_and_saveexec_b64 s[60:61], s[0:1]
  6dc0: s_cbranch_execz 0xac                                 ; -> L_7074
  6dc4: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  6dd0: v_mov_b32_e32 v73, v52
  6dd4: v_mov_b32_e32 v58, v55
  6dd8: v_mov_b32_e32 v59, v54
  6ddc: v_mov_b32_e32 v61, v53
  6de0: v_mov_b32_e32 v66, v53
  6de4: v_mov_b32_e32 v63, v53
  6de8: v_mov_b32_e32 v60, v53
  6dec: v_mov_b32_e32 v68, v53
  6df0: v_mov_b32_e32 v69, v54
  6df4: v_mov_b32_e32 v65, v54
  6df8: v_mov_b32_e32 v62, v54
  6dfc: v_mov_b32_e32 v70, v54
  6e00: v_mov_b32_e32 v71, v55
  6e04: v_mov_b32_e32 v67, v55
  6e08: v_mov_b32_e32 v72, v55
  6e0c: s_mov_b64 s[74:75], exec
  6e10: s_waitcnt vmcnt(0)
  6e14: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  6e1c: v_mov_b32_e32 v64, v55
  6e20: v_cmpx_eq_u32_e32 0, v76
  6e24: s_cbranch_execz 0x93                                 ; -> L_7074
  6e28: s_nop 0
  6e2c: s_nop 0
  6e30: s_nop 0
  6e34: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  6e40: v_mov_b32_e32 v73, v52
  6e44: v_mov_b32_e32 v58, v55
  6e48: v_mov_b32_e32 v59, v54
  6e4c: v_mov_b32_e32 v61, v53
  6e50: v_mov_b32_e32 v66, v53
  6e54: v_mov_b32_e32 v63, v53
  6e58: v_mov_b32_e32 v60, v53
  6e5c: v_mov_b32_e32 v69, v54
  6e60: v_mov_b32_e32 v65, v54
  6e64: v_mov_b32_e32 v62, v54
  6e68: v_mov_b32_e32 v71, v55
  6e6c: v_mov_b32_e32 v67, v55
  6e70: v_mov_b32_e32 v64, v55
  6e74: s_waitcnt vmcnt(0)
  6e78: v_cmp_lg_f32_e32 vcc, 0, v76
  6e7c: v_cmp_lg_f32_e64 s[0:1], 0, v77
  6e84: v_cmp_lg_f32_e64 s[2:3], 0, v78
  6e8c: s_or_b64 s[0:1], vcc, s[0:1]
  6e90: s_or_b64 s[0:1], s[2:3], s[0:1]
  6e94: s_and_saveexec_b64 s[2:3], s[0:1]
  6e98: s_cbranch_execz 0x72                                 ; -> L_7064
  6e9c: s_buffer_load_dword s16, s[48:51], null
  6ea4: v_cmp_eq_u32_e32 vcc, -1, v56
  6ea8: s_xor_b64 s[0:1], vcc, -1
  6eac: v_cmp_eq_u32_e32 vcc, 0, v6
  6eb0: s_or_b64 s[0:1], s[0:1], vcc
  6eb4: s_waitcnt lgkmcnt(0)
  6eb8: v_mul_legacy_f32_e32 v58, s16, v77
  6ebc: v_mul_legacy_f32_e32 v60, s16, v76
  6ec0: v_mul_legacy_f32_e32 v61, s16, v78
  6ec4: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  6ecc: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  6ed4: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  6edc: v_fma_f32 v59, v59, v96, 1.0
  6ee4: v_rcp_f32_e32 v59, v59
  6ee8: v_mul_legacy_f32_e32 v70, v58, v59
  6eec: v_mul_legacy_f32_e32 v72, v61, v59
  6ef0: v_mul_legacy_f32_e32 v68, v60, v59
  6ef4: v_mov_b32_e32 v58, v55
  6ef8: v_mov_b32_e32 v59, v54
  6efc: v_mov_b32_e32 v61, v53
  6f00: s_and_saveexec_b64 s[0:1], s[0:1]
  6f04: v_cmp_eq_u32_e32 vcc, -1, v56
  6f08: v_add_f32_e32 v59, v70, v54
  6f0c: v_add_f32_e32 v61, v72, v53
  6f10: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  6f18: v_rcp_f32_e32 v60, v58
  6f1c: v_add_f32_e32 v58, v68, v55
  6f20: v_mul_legacy_f32_e32 v58, v58, v60
  6f24: v_mul_legacy_f32_e32 v59, v59, v60
  6f28: v_mul_legacy_f32_e32 v61, v61, v60
  6f2c: s_mov_b64 exec, s[0:1]
  6f30: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6f38: v_cmp_eq_u32_e32 vcc, 0, v7
  6f3c: v_mov_b32_e32 v64, v55
  6f40: v_mov_b32_e32 v62, v54
  6f44: v_mov_b32_e32 v60, v53
  6f48: s_xor_b64 s[0:1], s[0:1], -1
  6f4c: s_or_b64 s[0:1], s[0:1], vcc
  6f50: s_and_saveexec_b64 s[0:1], s[0:1]
  6f54: v_cmp_eq_u32_e32 vcc, -1, v56
  6f58: v_add_f32_e32 v62, v68, v55
  6f5c: v_add_f32_e32 v63, v70, v54
  6f60: v_add_f32_e32 v65, v72, v53
  6f64: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  6f6c: v_rcp_f32_e32 v60, v60
  6f70: v_mul_legacy_f32_e32 v64, v62, v60
  6f74: v_mul_legacy_f32_e32 v62, v63, v60
  6f78: v_mul_legacy_f32_e32 v60, v65, v60
  6f7c: s_mov_b64 exec, s[0:1]
  6f80: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6f88: v_cmp_eq_u32_e32 vcc, 0, v8
  6f8c: v_mov_b32_e32 v67, v55
  6f90: v_mov_b32_e32 v65, v54
  6f94: v_mov_b32_e32 v63, v53
  6f98: s_xor_b64 s[0:1], s[0:1], -1
  6f9c: s_or_b64 s[0:1], s[0:1], vcc
  6fa0: s_and_saveexec_b64 s[0:1], s[0:1]
  6fa4: v_cmp_eq_u32_e32 vcc, -1, v56
  6fa8: v_add_f32_e32 v65, v68, v55
  6fac: v_add_f32_e32 v66, v70, v54
  6fb0: v_add_f32_e32 v69, v72, v53
  6fb4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  6fbc: v_rcp_f32_e32 v63, v63
  6fc0: v_mul_legacy_f32_e32 v67, v65, v63
  6fc4: v_mul_legacy_f32_e32 v65, v66, v63
  6fc8: v_mul_legacy_f32_e32 v63, v69, v63
  6fcc: s_mov_b64 exec, s[0:1]
  6fd0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  6fd8: v_cmp_eq_u32_e32 vcc, 0, v9
  6fdc: v_mov_b32_e32 v71, v55
  6fe0: v_mov_b32_e32 v69, v54
  6fe4: v_mov_b32_e32 v66, v53
  6fe8: s_xor_b64 s[0:1], s[0:1], -1
  6fec: s_or_b64 s[0:1], s[0:1], vcc
  6ff0: s_and_saveexec_b64 s[0:1], s[0:1]
  6ff4: v_cmp_eq_u32_e32 vcc, -1, v56
  6ff8: v_add_f32_e32 v69, v70, v54
  6ffc: v_add_f32_e32 v68, v68, v55
  7000: v_add_f32_e32 v70, v72, v53
  7004: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  700c: v_rcp_f32_e32 v66, v66
  7010: v_mul_legacy_f32_e32 v71, v68, v66
  7014: v_mul_legacy_f32_e32 v69, v69, v66
  7018: v_mul_legacy_f32_e32 v66, v70, v66
  701c: s_mov_b64 exec, s[0:1]
  7020: v_cmp_eq_u32_e32 vcc, -1, v56
  7024: v_mov_b32_e32 v73, v52
  7028: s_xor_b64 s[0:1], vcc, -1
  702c: s_and_saveexec_b64 s[0:1], s[0:1]
  7030: s_cbranch_execz 12                                   ; -> L_7064
  7034: s_load_dwordx8 s[16:23], s[72:73], 64
  703c: s_waitcnt lgkmcnt(0)
  7040: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  704c: s_waitcnt vmcnt(0)
  7050: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  7058: v_cmp_le_f32_e32 vcc, 0, v68
  705c: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_7064:
  7064: s_mov_b64 exec, s[2:3]
  7068: v_mov_b32_e32 v68, v61
  706c: v_mov_b32_e32 v70, v59
  7070: v_mov_b32_e32 v72, v58
L_7074:
  7074: s_mov_b64 exec, s[46:47]
L_7078:
  7078: s_andn2_b64 exec, s[44:45], exec
  707c: s_cbranch_execz 0x326                                ; -> L_7d18
  7080: v_cvt_f32_i32_e32 v58, v57
  7084: v_cvt_f32_i32_e32 v59, v74
  7088: v_cmp_le_f32_e32 vcc, s92, v58
  708c: v_cmp_le_f32_e64 s[0:1], s93, v59
  7094: s_or_b64 s[0:1], vcc, s[0:1]
  7098: s_and_saveexec_b64 s[46:47], s[0:1]
  709c: s_cbranch_execz 0xda                                 ; -> L_7408
  70a0: v_add_nc_u32_e32 v75, -1, v11
  70a4: v_mov_b32_e32 v73, v52
  70a8: v_mov_b32_e32 v58, v55
  70ac: v_mov_b32_e32 v59, v54
  70b0: v_mov_b32_e32 v61, v53
  70b4: v_or_b32_e32 v76, v75, v10
  70b8: v_mov_b32_e32 v66, v53
  70bc: v_mov_b32_e32 v63, v53
  70c0: v_mov_b32_e32 v60, v53
  70c4: v_mov_b32_e32 v68, v53
  70c8: v_mov_b32_e32 v69, v54
  70cc: v_mov_b32_e32 v65, v54
  70d0: v_mov_b32_e32 v62, v54
  70d4: v_mov_b32_e32 v70, v54
  70d8: v_mov_b32_e32 v71, v55
  70dc: v_mov_b32_e32 v67, v55
  70e0: v_mov_b32_e32 v64, v55
  70e4: v_mov_b32_e32 v72, v55
  70e8: s_mov_b64 s[60:61], exec
  70ec: v_cmpx_lt_i32_e32 -1, v76
  70f0: s_cbranch_execz 0xc4                                 ; -> L_7404
  70f4: v_cvt_f32_i32_e32 v58, v10
  70f8: v_cvt_f32_i32_e32 v59, v75
  70fc: v_mov_b32_e32 v73, v52
  7100: v_mov_b32_e32 v61, v53
  7104: v_mov_b32_e32 v66, v53
  7108: v_cmp_gt_f32_e32 vcc, s92, v58
  710c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  7114: v_mov_b32_e32 v58, v55
  7118: v_mov_b32_e32 v59, v54
  711c: v_mov_b32_e32 v63, v53
  7120: v_mov_b32_e32 v60, v53
  7124: v_mov_b32_e32 v68, v53
  7128: v_mov_b32_e32 v69, v54
  712c: v_mov_b32_e32 v65, v54
  7130: v_mov_b32_e32 v62, v54
  7134: v_mov_b32_e32 v70, v54
  7138: v_mov_b32_e32 v71, v55
  713c: v_mov_b32_e32 v67, v55
  7140: v_mov_b32_e32 v64, v55
  7144: v_mov_b32_e32 v72, v55
  7148: s_and_b64 s[0:1], vcc, s[0:1]
  714c: s_and_saveexec_b64 s[74:75], s[0:1]
  7150: s_cbranch_execz 0xac                                 ; -> L_7404
  7154: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  7160: v_mov_b32_e32 v73, v52
  7164: v_mov_b32_e32 v58, v55
  7168: v_mov_b32_e32 v59, v54
  716c: v_mov_b32_e32 v61, v53
  7170: v_mov_b32_e32 v66, v53
  7174: v_mov_b32_e32 v63, v53
  7178: v_mov_b32_e32 v60, v53
  717c: v_mov_b32_e32 v68, v53
  7180: v_mov_b32_e32 v69, v54
  7184: v_mov_b32_e32 v65, v54
  7188: v_mov_b32_e32 v62, v54
  718c: v_mov_b32_e32 v70, v54
  7190: v_mov_b32_e32 v71, v55
  7194: v_mov_b32_e32 v67, v55
  7198: v_mov_b32_e32 v72, v55
  719c: s_mov_b64 s[76:77], exec
  71a0: s_waitcnt vmcnt(0)
  71a4: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  71ac: v_mov_b32_e32 v64, v55
  71b0: v_cmpx_eq_u32_e32 0, v76
  71b4: s_cbranch_execz 0x93                                 ; -> L_7404
  71b8: s_nop 0
  71bc: s_nop 0
  71c0: s_nop 0
  71c4: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  71d0: v_mov_b32_e32 v73, v52
  71d4: v_mov_b32_e32 v58, v55
  71d8: v_mov_b32_e32 v59, v54
  71dc: v_mov_b32_e32 v61, v53
  71e0: v_mov_b32_e32 v66, v53
  71e4: v_mov_b32_e32 v63, v53
  71e8: v_mov_b32_e32 v60, v53
  71ec: v_mov_b32_e32 v69, v54
  71f0: v_mov_b32_e32 v65, v54
  71f4: v_mov_b32_e32 v62, v54
  71f8: v_mov_b32_e32 v71, v55
  71fc: v_mov_b32_e32 v67, v55
  7200: v_mov_b32_e32 v64, v55
  7204: s_waitcnt vmcnt(0)
  7208: v_cmp_lg_f32_e32 vcc, 0, v76
  720c: v_cmp_lg_f32_e64 s[0:1], 0, v77
  7214: v_cmp_lg_f32_e64 s[2:3], 0, v78
  721c: s_or_b64 s[0:1], vcc, s[0:1]
  7220: s_or_b64 s[0:1], s[2:3], s[0:1]
  7224: s_and_saveexec_b64 s[2:3], s[0:1]
  7228: s_cbranch_execz 0x72                                 ; -> L_73f4
  722c: s_buffer_load_dword s16, s[48:51], null
  7234: v_cmp_eq_u32_e32 vcc, -1, v56
  7238: s_xor_b64 s[0:1], vcc, -1
  723c: v_cmp_eq_u32_e32 vcc, 0, v6
  7240: s_or_b64 s[0:1], s[0:1], vcc
  7244: s_waitcnt lgkmcnt(0)
  7248: v_mul_legacy_f32_e32 v58, s16, v77
  724c: v_mul_legacy_f32_e32 v60, s16, v76
  7250: v_mul_legacy_f32_e32 v61, s16, v78
  7254: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  725c: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  7264: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  726c: v_fma_f32 v59, v59, v96, 1.0
  7274: v_rcp_f32_e32 v59, v59
  7278: v_mul_legacy_f32_e32 v70, v58, v59
  727c: v_mul_legacy_f32_e32 v72, v61, v59
  7280: v_mul_legacy_f32_e32 v68, v60, v59
  7284: v_mov_b32_e32 v58, v55
  7288: v_mov_b32_e32 v59, v54
  728c: v_mov_b32_e32 v61, v53
  7290: s_and_saveexec_b64 s[0:1], s[0:1]
  7294: v_cmp_eq_u32_e32 vcc, -1, v56
  7298: v_add_f32_e32 v59, v70, v54
  729c: v_add_f32_e32 v61, v72, v53
  72a0: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  72a8: v_rcp_f32_e32 v60, v58
  72ac: v_add_f32_e32 v58, v68, v55
  72b0: v_mul_legacy_f32_e32 v58, v58, v60
  72b4: v_mul_legacy_f32_e32 v59, v59, v60
  72b8: v_mul_legacy_f32_e32 v61, v61, v60
  72bc: s_mov_b64 exec, s[0:1]
  72c0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  72c8: v_cmp_eq_u32_e32 vcc, 0, v7
  72cc: v_mov_b32_e32 v64, v55
  72d0: v_mov_b32_e32 v62, v54
  72d4: v_mov_b32_e32 v60, v53
  72d8: s_xor_b64 s[0:1], s[0:1], -1
  72dc: s_or_b64 s[0:1], s[0:1], vcc
  72e0: s_and_saveexec_b64 s[0:1], s[0:1]
  72e4: v_cmp_eq_u32_e32 vcc, -1, v56
  72e8: v_add_f32_e32 v62, v68, v55
  72ec: v_add_f32_e32 v63, v70, v54
  72f0: v_add_f32_e32 v65, v72, v53
  72f4: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  72fc: v_rcp_f32_e32 v60, v60
  7300: v_mul_legacy_f32_e32 v64, v62, v60
  7304: v_mul_legacy_f32_e32 v62, v63, v60
  7308: v_mul_legacy_f32_e32 v60, v65, v60
  730c: s_mov_b64 exec, s[0:1]
  7310: v_cmp_eq_u32_e64 s[0:1], -1, v56
  7318: v_cmp_eq_u32_e32 vcc, 0, v8
  731c: v_mov_b32_e32 v67, v55
  7320: v_mov_b32_e32 v65, v54
  7324: v_mov_b32_e32 v63, v53
  7328: s_xor_b64 s[0:1], s[0:1], -1
  732c: s_or_b64 s[0:1], s[0:1], vcc
  7330: s_and_saveexec_b64 s[0:1], s[0:1]
  7334: v_cmp_eq_u32_e32 vcc, -1, v56
  7338: v_add_f32_e32 v65, v68, v55
  733c: v_add_f32_e32 v66, v70, v54
  7340: v_add_f32_e32 v69, v72, v53
  7344: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  734c: v_rcp_f32_e32 v63, v63
  7350: v_mul_legacy_f32_e32 v67, v65, v63
  7354: v_mul_legacy_f32_e32 v65, v66, v63
  7358: v_mul_legacy_f32_e32 v63, v69, v63
  735c: s_mov_b64 exec, s[0:1]
  7360: v_cmp_eq_u32_e64 s[0:1], -1, v56
  7368: v_cmp_eq_u32_e32 vcc, 0, v9
  736c: v_mov_b32_e32 v71, v55
  7370: v_mov_b32_e32 v69, v54
  7374: v_mov_b32_e32 v66, v53
  7378: s_xor_b64 s[0:1], s[0:1], -1
  737c: s_or_b64 s[0:1], s[0:1], vcc
  7380: s_and_saveexec_b64 s[0:1], s[0:1]
  7384: v_cmp_eq_u32_e32 vcc, -1, v56
  7388: v_add_f32_e32 v69, v70, v54
  738c: v_add_f32_e32 v68, v68, v55
  7390: v_add_f32_e32 v70, v72, v53
  7394: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  739c: v_rcp_f32_e32 v66, v66
  73a0: v_mul_legacy_f32_e32 v71, v68, v66
  73a4: v_mul_legacy_f32_e32 v69, v69, v66
  73a8: v_mul_legacy_f32_e32 v66, v70, v66
  73ac: s_mov_b64 exec, s[0:1]
  73b0: v_cmp_eq_u32_e32 vcc, -1, v56
  73b4: v_mov_b32_e32 v73, v52
  73b8: s_xor_b64 s[0:1], vcc, -1
  73bc: s_and_saveexec_b64 s[0:1], s[0:1]
  73c0: s_cbranch_execz 12                                   ; -> L_73f4
  73c4: s_load_dwordx8 s[16:23], s[72:73], 64
  73cc: s_waitcnt lgkmcnt(0)
  73d0: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  73dc: s_waitcnt vmcnt(0)
  73e0: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  73e8: v_cmp_le_f32_e32 vcc, 0, v68
  73ec: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_73f4:
  73f4: s_mov_b64 exec, s[2:3]
  73f8: v_mov_b32_e32 v68, v61
  73fc: v_mov_b32_e32 v70, v59
  7400: v_mov_b32_e32 v72, v58
L_7404:
  7404: s_mov_b64 exec, s[60:61]
L_7408:
  7408: s_andn2_b64 exec, s[46:47], exec
  740c: s_cbranch_execz 0x242                                ; -> L_7d18
  7410: image_load v58, [v57,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  741c: s_mov_b64 s[60:61], exec
  7420: s_waitcnt vmcnt(0)
  7424: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  742c: v_cmpx_eq_u32_e32 0, v58
  7430: s_cbranch_execz 0x162                                ; -> L_79bc
  7434: s_nop 0
  7438: s_nop 0
  743c: s_nop 0
  7440: image_load v[58:60], [v57,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  744c: s_waitcnt vmcnt(0)
  7450: v_cmp_lg_f32_e32 vcc, 0, v58
  7454: v_cmp_lg_f32_e64 s[0:1], 0, v59
  745c: v_cmp_lg_f32_e64 s[2:3], 0, v60
  7464: s_or_b64 s[0:1], vcc, s[0:1]
  7468: s_or_b64 s[0:1], s[2:3], s[0:1]
  746c: s_and_saveexec_b64 s[74:75], s[0:1]
  7470: s_cbranch_execz 0x76                                 ; -> L_764c
  7474: s_buffer_load_dword s2, s[48:51], null
  747c: v_cmp_eq_u32_e32 vcc, -1, v56
  7480: v_mov_b32_e32 v72, v55
  7484: v_mov_b32_e32 v70, v54
  7488: v_mov_b32_e32 v68, v53
  748c: s_xor_b64 s[0:1], vcc, -1
  7490: v_cmp_eq_u32_e32 vcc, 0, v6
  7494: s_or_b64 s[0:1], s[0:1], vcc
  7498: s_waitcnt lgkmcnt(0)
  749c: v_mul_legacy_f32_e32 v59, s2, v59
  74a0: v_mul_legacy_f32_e32 v58, s2, v58
  74a4: v_mul_legacy_f32_e32 v60, s2, v60
  74a8: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  74b0: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  74b8: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  74c0: v_fma_f32 v61, v61, v96, 1.0
  74c8: v_rcp_f32_e32 v61, v61
  74cc: v_mul_legacy_f32_e32 v73, v58, v61
  74d0: v_mul_legacy_f32_e32 v75, v59, v61
  74d4: v_mul_legacy_f32_e32 v76, v60, v61
  74d8: s_and_saveexec_b64 s[0:1], s[0:1]
  74dc: v_cmp_eq_u32_e32 vcc, -1, v56
  74e0: v_add_f32_e32 v59, v73, v55
  74e4: v_add_f32_e32 v60, v75, v54
  74e8: v_add_f32_e32 v61, v76, v53
  74ec: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  74f4: v_rcp_f32_e32 v58, v58
  74f8: v_mul_legacy_f32_e32 v72, v59, v58
  74fc: v_mul_legacy_f32_e32 v70, v60, v58
  7500: v_mul_legacy_f32_e32 v68, v61, v58
  7504: s_mov_b64 exec, s[0:1]
  7508: v_cmp_eq_u32_e64 s[0:1], -1, v56
  7510: v_cmp_eq_u32_e32 vcc, 0, v7
  7514: v_mov_b32_e32 v61, v68
  7518: v_mov_b32_e32 v59, v70
  751c: v_mov_b32_e32 v58, v72
  7520: v_mov_b32_e32 v64, v55
  7524: v_mov_b32_e32 v62, v54
  7528: v_mov_b32_e32 v60, v53
  752c: s_xor_b64 s[0:1], s[0:1], -1
  7530: s_or_b64 s[0:1], s[0:1], vcc
  7534: s_and_saveexec_b64 s[0:1], s[0:1]
  7538: v_cmp_eq_u32_e32 vcc, -1, v56
  753c: v_add_f32_e32 v62, v73, v55
  7540: v_add_f32_e32 v63, v75, v54
  7544: v_add_f32_e32 v65, v76, v53
  7548: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  7550: v_rcp_f32_e32 v60, v60
  7554: v_mul_legacy_f32_e32 v64, v62, v60
  7558: v_mul_legacy_f32_e32 v62, v63, v60
  755c: v_mul_legacy_f32_e32 v60, v65, v60
  7560: s_mov_b64 exec, s[0:1]
  7564: v_cmp_eq_u32_e64 s[0:1], -1, v56
  756c: v_cmp_eq_u32_e32 vcc, 0, v8
  7570: v_mov_b32_e32 v67, v55
  7574: v_mov_b32_e32 v65, v54
  7578: v_mov_b32_e32 v63, v53
  757c: s_xor_b64 s[0:1], s[0:1], -1
  7580: s_or_b64 s[0:1], s[0:1], vcc
  7584: s_and_saveexec_b64 s[0:1], s[0:1]
  7588: v_cmp_eq_u32_e32 vcc, -1, v56
  758c: v_add_f32_e32 v65, v73, v55
  7590: v_add_f32_e32 v66, v75, v54
  7594: v_add_f32_e32 v69, v76, v53
  7598: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  75a0: v_rcp_f32_e32 v63, v63
  75a4: v_mul_legacy_f32_e32 v67, v65, v63
  75a8: v_mul_legacy_f32_e32 v65, v66, v63
  75ac: v_mul_legacy_f32_e32 v63, v69, v63
  75b0: s_mov_b64 exec, s[0:1]
  75b4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  75bc: v_cmp_eq_u32_e32 vcc, 0, v9
  75c0: v_mov_b32_e32 v71, v55
  75c4: v_mov_b32_e32 v69, v54
  75c8: v_mov_b32_e32 v66, v53
  75cc: s_xor_b64 s[0:1], s[0:1], -1
  75d0: s_or_b64 s[0:1], s[0:1], vcc
  75d4: s_and_saveexec_b64 s[0:1], s[0:1]
  75d8: v_cmp_eq_u32_e32 vcc, -1, v56
  75dc: v_add_f32_e32 v69, v73, v55
  75e0: v_add_f32_e32 v73, v75, v54
  75e4: v_add_f32_e32 v75, v76, v53
  75e8: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  75f0: v_rcp_f32_e32 v66, v66
  75f4: v_mul_legacy_f32_e32 v71, v69, v66
  75f8: v_mul_legacy_f32_e32 v69, v73, v66
  75fc: v_mul_legacy_f32_e32 v66, v75, v66
  7600: s_mov_b64 exec, s[0:1]
  7604: v_cmp_eq_u32_e32 vcc, -1, v56
  7608: v_mov_b32_e32 v73, v52
  760c: s_xor_b64 s[0:1], vcc, -1
  7610: s_and_saveexec_b64 s[0:1], s[0:1]
  7614: s_cbranch_execz 12                                   ; -> L_7648
  7618: s_load_dwordx8 s[16:23], s[72:73], 64
  7620: s_waitcnt lgkmcnt(0)
  7624: image_load v73, [v57,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  7630: s_waitcnt vmcnt(0)
  7634: v_min_f32_e32 v74, 0x461c4000, v73                   ; 0x461c4000=10000f
  763c: v_cmp_le_f32_e32 vcc, 0, v73
  7640: v_cndmask_b32_e32 v73, 0x461c4000, v74, vcc          ; 0x461c4000=10000f
L_7648:
  7648: s_mov_b64 exec, s[0:1]
L_764c:
  764c: s_andn2_b64 exec, s[74:75], exec
  7650: s_cbranch_execz 0xd9                                 ; -> L_79b8
  7654: v_add_nc_u32_e32 v74, -1, v11
  7658: v_mov_b32_e32 v73, v52
  765c: v_mov_b32_e32 v58, v55
  7660: v_mov_b32_e32 v59, v54
  7664: v_mov_b32_e32 v61, v53
  7668: v_or_b32_e32 v75, v74, v10
  766c: v_mov_b32_e32 v66, v53
  7670: v_mov_b32_e32 v63, v53
  7674: v_mov_b32_e32 v60, v53
  7678: v_mov_b32_e32 v68, v53
  767c: v_mov_b32_e32 v69, v54
  7680: v_mov_b32_e32 v65, v54
  7684: v_mov_b32_e32 v62, v54
  7688: v_mov_b32_e32 v70, v54
  768c: v_mov_b32_e32 v71, v55
  7690: v_mov_b32_e32 v67, v55
  7694: v_mov_b32_e32 v64, v55
  7698: v_mov_b32_e32 v72, v55
  769c: s_mov_b64 s[76:77], exec
  76a0: v_cmpx_lt_i32_e32 -1, v75
  76a4: s_cbranch_execz 0xc4                                 ; -> L_79b8
  76a8: v_cvt_f32_i32_e32 v58, v10
  76ac: v_cvt_f32_i32_e32 v59, v74
  76b0: v_mov_b32_e32 v73, v52
  76b4: v_mov_b32_e32 v61, v53
  76b8: v_mov_b32_e32 v66, v53
  76bc: v_cmp_gt_f32_e32 vcc, s92, v58
  76c0: v_cmp_gt_f32_e64 s[0:1], s93, v59
  76c8: v_mov_b32_e32 v58, v55
  76cc: v_mov_b32_e32 v59, v54
  76d0: v_mov_b32_e32 v63, v53
  76d4: v_mov_b32_e32 v60, v53
  76d8: v_mov_b32_e32 v68, v53
  76dc: v_mov_b32_e32 v69, v54
  76e0: v_mov_b32_e32 v65, v54
  76e4: v_mov_b32_e32 v62, v54
  76e8: v_mov_b32_e32 v70, v54
  76ec: v_mov_b32_e32 v71, v55
  76f0: v_mov_b32_e32 v67, v55
  76f4: v_mov_b32_e32 v64, v55
  76f8: v_mov_b32_e32 v72, v55
  76fc: s_and_b64 s[0:1], vcc, s[0:1]
  7700: s_and_saveexec_b64 s[78:79], s[0:1]
  7704: s_cbranch_execz 0xac                                 ; -> L_79b8
  7708: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  7714: v_mov_b32_e32 v73, v52
  7718: v_mov_b32_e32 v58, v55
  771c: v_mov_b32_e32 v59, v54
  7720: v_mov_b32_e32 v61, v53
  7724: v_mov_b32_e32 v66, v53
  7728: v_mov_b32_e32 v63, v53
  772c: v_mov_b32_e32 v60, v53
  7730: v_mov_b32_e32 v68, v53
  7734: v_mov_b32_e32 v69, v54
  7738: v_mov_b32_e32 v65, v54
  773c: v_mov_b32_e32 v62, v54
  7740: v_mov_b32_e32 v70, v54
  7744: v_mov_b32_e32 v71, v55
  7748: v_mov_b32_e32 v67, v55
  774c: v_mov_b32_e32 v72, v55
  7750: s_mov_b64 s[80:81], exec
  7754: s_waitcnt vmcnt(0)
  7758: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  7760: v_mov_b32_e32 v64, v55
  7764: v_cmpx_eq_u32_e32 0, v75
  7768: s_cbranch_execz 0x93                                 ; -> L_79b8
  776c: s_nop 0
  7770: s_nop 0
  7774: s_nop 0
  7778: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  7784: v_mov_b32_e32 v73, v52
  7788: v_mov_b32_e32 v58, v55
  778c: v_mov_b32_e32 v59, v54
  7790: v_mov_b32_e32 v61, v53
  7794: v_mov_b32_e32 v66, v53
  7798: v_mov_b32_e32 v63, v53
  779c: v_mov_b32_e32 v60, v53
  77a0: v_mov_b32_e32 v69, v54
  77a4: v_mov_b32_e32 v65, v54
  77a8: v_mov_b32_e32 v62, v54
  77ac: v_mov_b32_e32 v71, v55
  77b0: v_mov_b32_e32 v67, v55
  77b4: v_mov_b32_e32 v64, v55
  77b8: s_waitcnt vmcnt(0)
  77bc: v_cmp_lg_f32_e32 vcc, 0, v75
  77c0: v_cmp_lg_f32_e64 s[0:1], 0, v76
  77c8: v_cmp_lg_f32_e64 s[2:3], 0, v77
  77d0: s_or_b64 s[0:1], vcc, s[0:1]
  77d4: s_or_b64 s[0:1], s[2:3], s[0:1]
  77d8: s_and_saveexec_b64 s[2:3], s[0:1]
  77dc: s_cbranch_execz 0x72                                 ; -> L_79a8
  77e0: s_buffer_load_dword s16, s[48:51], null
  77e8: v_cmp_eq_u32_e32 vcc, -1, v56
  77ec: s_xor_b64 s[0:1], vcc, -1
  77f0: v_cmp_eq_u32_e32 vcc, 0, v6
  77f4: s_or_b64 s[0:1], s[0:1], vcc
  77f8: s_waitcnt lgkmcnt(0)
  77fc: v_mul_legacy_f32_e32 v58, s16, v76
  7800: v_mul_legacy_f32_e32 v60, s16, v75
  7804: v_mul_legacy_f32_e32 v61, s16, v77
  7808: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  7810: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  7818: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  7820: v_fma_f32 v59, v59, v96, 1.0
  7828: v_rcp_f32_e32 v59, v59
  782c: v_mul_legacy_f32_e32 v70, v58, v59
  7830: v_mul_legacy_f32_e32 v72, v61, v59
  7834: v_mul_legacy_f32_e32 v68, v60, v59
  7838: v_mov_b32_e32 v58, v55
  783c: v_mov_b32_e32 v59, v54
  7840: v_mov_b32_e32 v61, v53
  7844: s_and_saveexec_b64 s[0:1], s[0:1]
  7848: v_cmp_eq_u32_e32 vcc, -1, v56
  784c: v_add_f32_e32 v59, v70, v54
  7850: v_add_f32_e32 v61, v72, v53
  7854: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  785c: v_rcp_f32_e32 v60, v58
  7860: v_add_f32_e32 v58, v68, v55
  7864: v_mul_legacy_f32_e32 v58, v58, v60
  7868: v_mul_legacy_f32_e32 v59, v59, v60
  786c: v_mul_legacy_f32_e32 v61, v61, v60
  7870: s_mov_b64 exec, s[0:1]
  7874: v_cmp_eq_u32_e64 s[0:1], -1, v56
  787c: v_cmp_eq_u32_e32 vcc, 0, v7
  7880: v_mov_b32_e32 v64, v55
  7884: v_mov_b32_e32 v62, v54
  7888: v_mov_b32_e32 v60, v53
  788c: s_xor_b64 s[0:1], s[0:1], -1
  7890: s_or_b64 s[0:1], s[0:1], vcc
  7894: s_and_saveexec_b64 s[0:1], s[0:1]
  7898: v_cmp_eq_u32_e32 vcc, -1, v56
  789c: v_add_f32_e32 v62, v68, v55
  78a0: v_add_f32_e32 v63, v70, v54
  78a4: v_add_f32_e32 v65, v72, v53
  78a8: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  78b0: v_rcp_f32_e32 v60, v60
  78b4: v_mul_legacy_f32_e32 v64, v62, v60
  78b8: v_mul_legacy_f32_e32 v62, v63, v60
  78bc: v_mul_legacy_f32_e32 v60, v65, v60
  78c0: s_mov_b64 exec, s[0:1]
  78c4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  78cc: v_cmp_eq_u32_e32 vcc, 0, v8
  78d0: v_mov_b32_e32 v67, v55
  78d4: v_mov_b32_e32 v65, v54
  78d8: v_mov_b32_e32 v63, v53
  78dc: s_xor_b64 s[0:1], s[0:1], -1
  78e0: s_or_b64 s[0:1], s[0:1], vcc
  78e4: s_and_saveexec_b64 s[0:1], s[0:1]
  78e8: v_cmp_eq_u32_e32 vcc, -1, v56
  78ec: v_add_f32_e32 v65, v68, v55
  78f0: v_add_f32_e32 v66, v70, v54
  78f4: v_add_f32_e32 v69, v72, v53
  78f8: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  7900: v_rcp_f32_e32 v63, v63
  7904: v_mul_legacy_f32_e32 v67, v65, v63
  7908: v_mul_legacy_f32_e32 v65, v66, v63
  790c: v_mul_legacy_f32_e32 v63, v69, v63
  7910: s_mov_b64 exec, s[0:1]
  7914: v_cmp_eq_u32_e64 s[0:1], -1, v56
  791c: v_cmp_eq_u32_e32 vcc, 0, v9
  7920: v_mov_b32_e32 v71, v55
  7924: v_mov_b32_e32 v69, v54
  7928: v_mov_b32_e32 v66, v53
  792c: s_xor_b64 s[0:1], s[0:1], -1
  7930: s_or_b64 s[0:1], s[0:1], vcc
  7934: s_and_saveexec_b64 s[0:1], s[0:1]
  7938: v_cmp_eq_u32_e32 vcc, -1, v56
  793c: v_add_f32_e32 v69, v70, v54
  7940: v_add_f32_e32 v68, v68, v55
  7944: v_add_f32_e32 v70, v72, v53
  7948: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  7950: v_rcp_f32_e32 v66, v66
  7954: v_mul_legacy_f32_e32 v71, v68, v66
  7958: v_mul_legacy_f32_e32 v69, v69, v66
  795c: v_mul_legacy_f32_e32 v66, v70, v66
  7960: s_mov_b64 exec, s[0:1]
  7964: v_cmp_eq_u32_e32 vcc, -1, v56
  7968: v_mov_b32_e32 v73, v52
  796c: s_xor_b64 s[0:1], vcc, -1
  7970: s_and_saveexec_b64 s[0:1], s[0:1]
  7974: s_cbranch_execz 12                                   ; -> L_79a8
  7978: s_load_dwordx8 s[16:23], s[72:73], 64
  7980: s_waitcnt lgkmcnt(0)
  7984: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  7990: s_waitcnt vmcnt(0)
  7994: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  799c: v_cmp_le_f32_e32 vcc, 0, v68
  79a0: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_79a8:
  79a8: s_mov_b64 exec, s[2:3]
  79ac: v_mov_b32_e32 v68, v61
  79b0: v_mov_b32_e32 v70, v59
  79b4: v_mov_b32_e32 v72, v58
L_79b8:
  79b8: s_mov_b64 exec, s[74:75]
L_79bc:
  79bc: s_andn2_b64 exec, s[60:61], exec
  79c0: s_cbranch_execz 0xd5                                 ; -> L_7d18
  79c4: v_add_nc_u32_e32 v73, -1, v11
  79c8: v_mov_b32_e32 v74, v52
  79cc: v_mov_b32_e32 v58, v55
  79d0: v_mov_b32_e32 v59, v54
  79d4: v_mov_b32_e32 v61, v53
  79d8: v_or_b32_e32 v75, v73, v10
  79dc: v_mov_b32_e32 v66, v53
  79e0: v_mov_b32_e32 v63, v53
  79e4: v_mov_b32_e32 v60, v53
  79e8: v_mov_b32_e32 v68, v53
  79ec: v_mov_b32_e32 v69, v54
  79f0: v_mov_b32_e32 v65, v54
  79f4: v_mov_b32_e32 v62, v54
  79f8: v_mov_b32_e32 v70, v54
  79fc: v_mov_b32_e32 v71, v55
  7a00: v_mov_b32_e32 v67, v55
  7a04: v_mov_b32_e32 v64, v55
  7a08: v_mov_b32_e32 v72, v55
  7a0c: s_mov_b64 s[74:75], exec
  7a10: v_cmpx_lt_i32_e32 -1, v75
  7a14: s_cbranch_execz 0xbe                                 ; -> L_7d10
  7a18: v_cvt_f32_i32_e32 v58, v10
  7a1c: v_cvt_f32_i32_e32 v59, v73
  7a20: v_mov_b32_e32 v74, v52
  7a24: v_mov_b32_e32 v72, v55
  7a28: v_mov_b32_e32 v70, v54
  7a2c: v_cmp_gt_f32_e32 vcc, s92, v58
  7a30: v_cmp_gt_f32_e64 s[0:1], s93, v59
  7a38: v_mov_b32_e32 v68, v53
  7a3c: v_mov_b32_e32 v66, v53
  7a40: v_mov_b32_e32 v63, v53
  7a44: v_mov_b32_e32 v60, v53
  7a48: v_mov_b32_e32 v69, v54
  7a4c: v_mov_b32_e32 v65, v54
  7a50: v_mov_b32_e32 v62, v54
  7a54: v_mov_b32_e32 v71, v55
  7a58: v_mov_b32_e32 v67, v55
  7a5c: v_mov_b32_e32 v64, v55
  7a60: s_and_b64 s[0:1], vcc, s[0:1]
  7a64: s_and_saveexec_b64 s[76:77], s[0:1]
  7a68: s_cbranch_execz 0xa5                                 ; -> L_7d00
  7a6c: image_load v58, [v10,v73], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  7a78: v_mov_b32_e32 v74, v52
  7a7c: v_mov_b32_e32 v72, v55
  7a80: v_mov_b32_e32 v70, v54
  7a84: v_mov_b32_e32 v68, v53
  7a88: v_mov_b32_e32 v66, v53
  7a8c: v_mov_b32_e32 v63, v53
  7a90: v_mov_b32_e32 v60, v53
  7a94: v_mov_b32_e32 v69, v54
  7a98: v_mov_b32_e32 v65, v54
  7a9c: v_mov_b32_e32 v62, v54
  7aa0: v_mov_b32_e32 v71, v55
  7aa4: v_mov_b32_e32 v67, v55
  7aa8: v_mov_b32_e32 v64, v55
  7aac: s_mov_b64 s[78:79], exec
  7ab0: s_waitcnt vmcnt(0)
  7ab4: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  7abc: v_cmpx_eq_u32_e32 0, v58
  7ac0: s_cbranch_execz 0x8f                                 ; -> L_7d00
  7ac4: s_nop 0
  7ac8: s_nop 0
  7acc: s_nop 0
  7ad0: image_load v[75:77], [v10,v73], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  7adc: v_mov_b32_e32 v74, v52
  7ae0: v_mov_b32_e32 v72, v55
  7ae4: v_mov_b32_e32 v70, v54
  7ae8: v_mov_b32_e32 v68, v53
  7aec: v_mov_b32_e32 v66, v53
  7af0: v_mov_b32_e32 v63, v53
  7af4: v_mov_b32_e32 v60, v53
  7af8: v_mov_b32_e32 v69, v54
  7afc: v_mov_b32_e32 v65, v54
  7b00: v_mov_b32_e32 v62, v54
  7b04: v_mov_b32_e32 v71, v55
  7b08: v_mov_b32_e32 v67, v55
  7b0c: v_mov_b32_e32 v64, v55
  7b10: s_waitcnt vmcnt(0)
  7b14: v_cmp_lg_f32_e32 vcc, 0, v75
  7b18: v_cmp_lg_f32_e64 s[0:1], 0, v76
  7b20: v_cmp_lg_f32_e64 s[2:3], 0, v77
  7b28: s_or_b64 s[0:1], vcc, s[0:1]
  7b2c: s_or_b64 s[0:1], s[2:3], s[0:1]
  7b30: s_and_saveexec_b64 s[2:3], s[0:1]
  7b34: s_cbranch_execz 0x72                                 ; -> L_7d00
  7b38: s_buffer_load_dword s16, s[48:51], null
  7b40: v_cmp_eq_u32_e32 vcc, -1, v56
  7b44: v_mov_b32_e32 v72, v55
  7b48: v_mov_b32_e32 v70, v54
  7b4c: v_mov_b32_e32 v68, v53
  7b50: s_xor_b64 s[0:1], vcc, -1
  7b54: v_cmp_eq_u32_e32 vcc, 0, v6
  7b58: s_or_b64 s[0:1], s[0:1], vcc
  7b5c: s_waitcnt lgkmcnt(0)
  7b60: v_mul_legacy_f32_e32 v59, s16, v76
  7b64: v_mul_legacy_f32_e32 v60, s16, v75
  7b68: v_mul_legacy_f32_e32 v61, s16, v77
  7b6c: v_mul_legacy_f32_e32 v58, 0x3f372474, v59            ; 0x3f372474=0.7154f
  7b74: v_fmac_f32_e32 v58, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  7b7c: v_fmac_f32_e32 v58, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  7b84: v_fma_f32 v58, v58, v96, 1.0
  7b8c: v_rcp_f32_e32 v62, v58
  7b90: v_mul_legacy_f32_e32 v58, v60, v62
  7b94: v_mul_legacy_f32_e32 v59, v59, v62
  7b98: v_mul_legacy_f32_e32 v61, v61, v62
  7b9c: s_and_saveexec_b64 s[0:1], s[0:1]
  7ba0: v_cmp_eq_u32_e32 vcc, -1, v56
  7ba4: v_add_f32_e32 v62, v58, v55
  7ba8: v_add_f32_e32 v63, v59, v54
  7bac: v_add_f32_e32 v64, v61, v53
  7bb0: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  7bb8: v_rcp_f32_e32 v60, v60
  7bbc: v_mul_legacy_f32_e32 v72, v62, v60
  7bc0: v_mul_legacy_f32_e32 v70, v63, v60
  7bc4: v_mul_legacy_f32_e32 v68, v64, v60
  7bc8: s_mov_b64 exec, s[0:1]
  7bcc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  7bd4: v_cmp_eq_u32_e32 vcc, 0, v7
  7bd8: v_mov_b32_e32 v64, v55
  7bdc: v_mov_b32_e32 v62, v54
  7be0: v_mov_b32_e32 v60, v53
  7be4: s_xor_b64 s[0:1], s[0:1], -1
  7be8: s_or_b64 s[0:1], s[0:1], vcc
  7bec: s_and_saveexec_b64 s[0:1], s[0:1]
  7bf0: v_cmp_eq_u32_e32 vcc, -1, v56
  7bf4: v_add_f32_e32 v62, v58, v55
  7bf8: v_add_f32_e32 v63, v59, v54
  7bfc: v_add_f32_e32 v65, v61, v53
  7c00: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  7c08: v_rcp_f32_e32 v60, v60
  7c0c: v_mul_legacy_f32_e32 v64, v62, v60
  7c10: v_mul_legacy_f32_e32 v62, v63, v60
  7c14: v_mul_legacy_f32_e32 v60, v65, v60
  7c18: s_mov_b64 exec, s[0:1]
  7c1c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  7c24: v_cmp_eq_u32_e32 vcc, 0, v8
  7c28: v_mov_b32_e32 v67, v55
  7c2c: v_mov_b32_e32 v65, v54
  7c30: v_mov_b32_e32 v63, v53
  7c34: s_xor_b64 s[0:1], s[0:1], -1
  7c38: s_or_b64 s[0:1], s[0:1], vcc
  7c3c: s_and_saveexec_b64 s[0:1], s[0:1]
  7c40: v_cmp_eq_u32_e32 vcc, -1, v56
  7c44: v_add_f32_e32 v65, v58, v55
  7c48: v_add_f32_e32 v66, v59, v54
  7c4c: v_add_f32_e32 v69, v61, v53
  7c50: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  7c58: v_rcp_f32_e32 v63, v63
  7c5c: v_mul_legacy_f32_e32 v67, v65, v63
  7c60: v_mul_legacy_f32_e32 v65, v66, v63
  7c64: v_mul_legacy_f32_e32 v63, v69, v63
  7c68: s_mov_b64 exec, s[0:1]
  7c6c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  7c74: v_cmp_eq_u32_e32 vcc, 0, v9
  7c78: v_mov_b32_e32 v71, v55
  7c7c: v_mov_b32_e32 v69, v54
  7c80: v_mov_b32_e32 v66, v53
  7c84: s_xor_b64 s[0:1], s[0:1], -1
  7c88: s_or_b64 s[0:1], s[0:1], vcc
  7c8c: s_and_saveexec_b64 s[0:1], s[0:1]
  7c90: v_cmp_eq_u32_e32 vcc, -1, v56
  7c94: v_add_f32_e32 v58, v58, v55
  7c98: v_add_f32_e32 v59, v59, v54
  7c9c: v_add_f32_e32 v61, v61, v53
  7ca0: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  7ca8: v_rcp_f32_e32 v66, v66
  7cac: v_mul_legacy_f32_e32 v71, v58, v66
  7cb0: v_mul_legacy_f32_e32 v69, v59, v66
  7cb4: v_mul_legacy_f32_e32 v66, v61, v66
  7cb8: s_mov_b64 exec, s[0:1]
  7cbc: v_cmp_eq_u32_e32 vcc, -1, v56
  7cc0: v_mov_b32_e32 v74, v52
  7cc4: s_xor_b64 s[0:1], vcc, -1
  7cc8: s_and_saveexec_b64 s[0:1], s[0:1]
  7ccc: s_cbranch_execz 12                                   ; -> L_7d00
  7cd0: s_load_dwordx8 s[16:23], s[72:73], 64
  7cd8: s_waitcnt lgkmcnt(0)
  7cdc: image_load v58, [v10,v73], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  7ce8: s_waitcnt vmcnt(0)
  7cec: v_min_f32_e32 v59, 0x461c4000, v58                   ; 0x461c4000=10000f
  7cf4: v_cmp_le_f32_e32 vcc, 0, v58
  7cf8: v_cndmask_b32_e32 v74, 0x461c4000, v59, vcc          ; 0x461c4000=10000f
L_7d00:
  7d00: s_mov_b64 exec, s[76:77]
  7d04: v_mov_b32_e32 v58, v72
  7d08: v_mov_b32_e32 v59, v70
  7d0c: v_mov_b32_e32 v61, v68
L_7d10:
  7d10: s_mov_b64 exec, s[74:75]
  7d14: v_mov_b32_e32 v73, v74
L_7d18:
  7d18: s_mov_b64 exec, s[42:43]
L_7d1c:
  7d1c: s_andn2_b64 exec, s[40:41], exec
  7d20: s_cbranch_execz 0x401                                ; -> L_8d28
  7d24: v_or_b32_e32 v58, v74, v57
  7d28: s_mov_b64 s[42:43], exec
  7d2c: v_cmpx_gt_i32_e32 0, v58
  7d30: s_cbranch_execz 0xda                                 ; -> L_809c
  7d34: v_add_nc_u32_e32 v74, -1, v11
  7d38: v_mov_b32_e32 v73, v52
  7d3c: v_mov_b32_e32 v58, v55
  7d40: v_mov_b32_e32 v59, v54
  7d44: v_mov_b32_e32 v61, v53
  7d48: v_or_b32_e32 v75, v74, v10
  7d4c: v_mov_b32_e32 v66, v53
  7d50: v_mov_b32_e32 v63, v53
  7d54: v_mov_b32_e32 v60, v53
  7d58: v_mov_b32_e32 v68, v53
  7d5c: v_mov_b32_e32 v69, v54
  7d60: v_mov_b32_e32 v65, v54
  7d64: v_mov_b32_e32 v62, v54
  7d68: v_mov_b32_e32 v70, v54
  7d6c: v_mov_b32_e32 v71, v55
  7d70: v_mov_b32_e32 v67, v55
  7d74: v_mov_b32_e32 v64, v55
  7d78: v_mov_b32_e32 v72, v55
  7d7c: s_mov_b64 s[44:45], exec
  7d80: v_cmpx_lt_i32_e32 -1, v75
  7d84: s_cbranch_execz 0xc4                                 ; -> L_8098
  7d88: v_cvt_f32_i32_e32 v58, v10
  7d8c: v_cvt_f32_i32_e32 v59, v74
  7d90: v_mov_b32_e32 v73, v52
  7d94: v_mov_b32_e32 v61, v53
  7d98: v_mov_b32_e32 v66, v53
  7d9c: v_cmp_gt_f32_e32 vcc, s92, v58
  7da0: v_cmp_gt_f32_e64 s[0:1], s93, v59
  7da8: v_mov_b32_e32 v58, v55
  7dac: v_mov_b32_e32 v59, v54
  7db0: v_mov_b32_e32 v63, v53
  7db4: v_mov_b32_e32 v60, v53
  7db8: v_mov_b32_e32 v68, v53
  7dbc: v_mov_b32_e32 v69, v54
  7dc0: v_mov_b32_e32 v65, v54
  7dc4: v_mov_b32_e32 v62, v54
  7dc8: v_mov_b32_e32 v70, v54
  7dcc: v_mov_b32_e32 v71, v55
  7dd0: v_mov_b32_e32 v67, v55
  7dd4: v_mov_b32_e32 v64, v55
  7dd8: v_mov_b32_e32 v72, v55
  7ddc: s_and_b64 s[0:1], vcc, s[0:1]
  7de0: s_and_saveexec_b64 s[46:47], s[0:1]
  7de4: s_cbranch_execz 0xac                                 ; -> L_8098
  7de8: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  7df4: v_mov_b32_e32 v73, v52
  7df8: v_mov_b32_e32 v58, v55
  7dfc: v_mov_b32_e32 v59, v54
  7e00: v_mov_b32_e32 v61, v53
  7e04: v_mov_b32_e32 v66, v53
  7e08: v_mov_b32_e32 v63, v53
  7e0c: v_mov_b32_e32 v60, v53
  7e10: v_mov_b32_e32 v68, v53
  7e14: v_mov_b32_e32 v69, v54
  7e18: v_mov_b32_e32 v65, v54
  7e1c: v_mov_b32_e32 v62, v54
  7e20: v_mov_b32_e32 v70, v54
  7e24: v_mov_b32_e32 v71, v55
  7e28: v_mov_b32_e32 v67, v55
  7e2c: v_mov_b32_e32 v72, v55
  7e30: s_mov_b64 s[60:61], exec
  7e34: s_waitcnt vmcnt(0)
  7e38: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  7e40: v_mov_b32_e32 v64, v55
  7e44: v_cmpx_eq_u32_e32 0, v75
  7e48: s_cbranch_execz 0x93                                 ; -> L_8098
  7e4c: s_nop 0
  7e50: s_nop 0
  7e54: s_nop 0
  7e58: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  7e64: v_mov_b32_e32 v73, v52
  7e68: v_mov_b32_e32 v58, v55
  7e6c: v_mov_b32_e32 v59, v54
  7e70: v_mov_b32_e32 v61, v53
  7e74: v_mov_b32_e32 v66, v53
  7e78: v_mov_b32_e32 v63, v53
  7e7c: v_mov_b32_e32 v60, v53
  7e80: v_mov_b32_e32 v69, v54
  7e84: v_mov_b32_e32 v65, v54
  7e88: v_mov_b32_e32 v62, v54
  7e8c: v_mov_b32_e32 v71, v55
  7e90: v_mov_b32_e32 v67, v55
  7e94: v_mov_b32_e32 v64, v55
  7e98: s_waitcnt vmcnt(0)
  7e9c: v_cmp_lg_f32_e32 vcc, 0, v75
  7ea0: v_cmp_lg_f32_e64 s[0:1], 0, v76
  7ea8: v_cmp_lg_f32_e64 s[2:3], 0, v77
  7eb0: s_or_b64 s[0:1], vcc, s[0:1]
  7eb4: s_or_b64 s[0:1], s[2:3], s[0:1]
  7eb8: s_and_saveexec_b64 s[2:3], s[0:1]
  7ebc: s_cbranch_execz 0x72                                 ; -> L_8088
  7ec0: s_buffer_load_dword s16, s[48:51], null
  7ec8: v_cmp_eq_u32_e32 vcc, -1, v56
  7ecc: s_xor_b64 s[0:1], vcc, -1
  7ed0: v_cmp_eq_u32_e32 vcc, 0, v6
  7ed4: s_or_b64 s[0:1], s[0:1], vcc
  7ed8: s_waitcnt lgkmcnt(0)
  7edc: v_mul_legacy_f32_e32 v58, s16, v76
  7ee0: v_mul_legacy_f32_e32 v60, s16, v75
  7ee4: v_mul_legacy_f32_e32 v61, s16, v77
  7ee8: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  7ef0: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  7ef8: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  7f00: v_fma_f32 v59, v59, v96, 1.0
  7f08: v_rcp_f32_e32 v59, v59
  7f0c: v_mul_legacy_f32_e32 v70, v58, v59
  7f10: v_mul_legacy_f32_e32 v72, v61, v59
  7f14: v_mul_legacy_f32_e32 v68, v60, v59
  7f18: v_mov_b32_e32 v58, v55
  7f1c: v_mov_b32_e32 v59, v54
  7f20: v_mov_b32_e32 v61, v53
  7f24: s_and_saveexec_b64 s[0:1], s[0:1]
  7f28: v_cmp_eq_u32_e32 vcc, -1, v56
  7f2c: v_add_f32_e32 v59, v70, v54
  7f30: v_add_f32_e32 v61, v72, v53
  7f34: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  7f3c: v_rcp_f32_e32 v60, v58
  7f40: v_add_f32_e32 v58, v68, v55
  7f44: v_mul_legacy_f32_e32 v58, v58, v60
  7f48: v_mul_legacy_f32_e32 v59, v59, v60
  7f4c: v_mul_legacy_f32_e32 v61, v61, v60
  7f50: s_mov_b64 exec, s[0:1]
  7f54: v_cmp_eq_u32_e64 s[0:1], -1, v56
  7f5c: v_cmp_eq_u32_e32 vcc, 0, v7
  7f60: v_mov_b32_e32 v64, v55
  7f64: v_mov_b32_e32 v62, v54
  7f68: v_mov_b32_e32 v60, v53
  7f6c: s_xor_b64 s[0:1], s[0:1], -1
  7f70: s_or_b64 s[0:1], s[0:1], vcc
  7f74: s_and_saveexec_b64 s[0:1], s[0:1]
  7f78: v_cmp_eq_u32_e32 vcc, -1, v56
  7f7c: v_add_f32_e32 v62, v68, v55
  7f80: v_add_f32_e32 v63, v70, v54
  7f84: v_add_f32_e32 v65, v72, v53
  7f88: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  7f90: v_rcp_f32_e32 v60, v60
  7f94: v_mul_legacy_f32_e32 v64, v62, v60
  7f98: v_mul_legacy_f32_e32 v62, v63, v60
  7f9c: v_mul_legacy_f32_e32 v60, v65, v60
  7fa0: s_mov_b64 exec, s[0:1]
  7fa4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  7fac: v_cmp_eq_u32_e32 vcc, 0, v8
  7fb0: v_mov_b32_e32 v67, v55
  7fb4: v_mov_b32_e32 v65, v54
  7fb8: v_mov_b32_e32 v63, v53
  7fbc: s_xor_b64 s[0:1], s[0:1], -1
  7fc0: s_or_b64 s[0:1], s[0:1], vcc
  7fc4: s_and_saveexec_b64 s[0:1], s[0:1]
  7fc8: v_cmp_eq_u32_e32 vcc, -1, v56
  7fcc: v_add_f32_e32 v65, v68, v55
  7fd0: v_add_f32_e32 v66, v70, v54
  7fd4: v_add_f32_e32 v69, v72, v53
  7fd8: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  7fe0: v_rcp_f32_e32 v63, v63
  7fe4: v_mul_legacy_f32_e32 v67, v65, v63
  7fe8: v_mul_legacy_f32_e32 v65, v66, v63
  7fec: v_mul_legacy_f32_e32 v63, v69, v63
  7ff0: s_mov_b64 exec, s[0:1]
  7ff4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  7ffc: v_cmp_eq_u32_e32 vcc, 0, v9
  8000: v_mov_b32_e32 v71, v55
  8004: v_mov_b32_e32 v69, v54
  8008: v_mov_b32_e32 v66, v53
  800c: s_xor_b64 s[0:1], s[0:1], -1
  8010: s_or_b64 s[0:1], s[0:1], vcc
  8014: s_and_saveexec_b64 s[0:1], s[0:1]
  8018: v_cmp_eq_u32_e32 vcc, -1, v56
  801c: v_add_f32_e32 v69, v70, v54
  8020: v_add_f32_e32 v68, v68, v55
  8024: v_add_f32_e32 v70, v72, v53
  8028: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  8030: v_rcp_f32_e32 v66, v66
  8034: v_mul_legacy_f32_e32 v71, v68, v66
  8038: v_mul_legacy_f32_e32 v69, v69, v66
  803c: v_mul_legacy_f32_e32 v66, v70, v66
  8040: s_mov_b64 exec, s[0:1]
  8044: v_cmp_eq_u32_e32 vcc, -1, v56
  8048: v_mov_b32_e32 v73, v52
  804c: s_xor_b64 s[0:1], vcc, -1
  8050: s_and_saveexec_b64 s[0:1], s[0:1]
  8054: s_cbranch_execz 12                                   ; -> L_8088
  8058: s_load_dwordx8 s[16:23], s[72:73], 64
  8060: s_waitcnt lgkmcnt(0)
  8064: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  8070: s_waitcnt vmcnt(0)
  8074: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  807c: v_cmp_le_f32_e32 vcc, 0, v68
  8080: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_8088:
  8088: s_mov_b64 exec, s[2:3]
  808c: v_mov_b32_e32 v68, v61
  8090: v_mov_b32_e32 v70, v59
  8094: v_mov_b32_e32 v72, v58
L_8098:
  8098: s_mov_b64 exec, s[44:45]
L_809c:
  809c: s_andn2_b64 exec, s[42:43], exec
  80a0: s_cbranch_execz 0x321                                ; -> L_8d28
  80a4: v_cvt_f32_i32_e32 v58, v57
  80a8: v_cvt_f32_i32_e32 v59, v74
  80ac: v_cmp_le_f32_e32 vcc, s92, v58
  80b0: v_cmp_le_f32_e64 s[0:1], s93, v59
  80b8: s_or_b64 s[0:1], vcc, s[0:1]
  80bc: s_and_saveexec_b64 s[44:45], s[0:1]
  80c0: s_cbranch_execz 0xda                                 ; -> L_842c
  80c4: v_add_nc_u32_e32 v74, -1, v11
  80c8: v_mov_b32_e32 v73, v52
  80cc: v_mov_b32_e32 v58, v55
  80d0: v_mov_b32_e32 v59, v54
  80d4: v_mov_b32_e32 v61, v53
  80d8: v_or_b32_e32 v75, v74, v10
  80dc: v_mov_b32_e32 v66, v53
  80e0: v_mov_b32_e32 v63, v53
  80e4: v_mov_b32_e32 v60, v53
  80e8: v_mov_b32_e32 v68, v53
  80ec: v_mov_b32_e32 v69, v54
  80f0: v_mov_b32_e32 v65, v54
  80f4: v_mov_b32_e32 v62, v54
  80f8: v_mov_b32_e32 v70, v54
  80fc: v_mov_b32_e32 v71, v55
  8100: v_mov_b32_e32 v67, v55
  8104: v_mov_b32_e32 v64, v55
  8108: v_mov_b32_e32 v72, v55
  810c: s_mov_b64 s[46:47], exec
  8110: v_cmpx_lt_i32_e32 -1, v75
  8114: s_cbranch_execz 0xc4                                 ; -> L_8428
  8118: v_cvt_f32_i32_e32 v58, v10
  811c: v_cvt_f32_i32_e32 v59, v74
  8120: v_mov_b32_e32 v73, v52
  8124: v_mov_b32_e32 v61, v53
  8128: v_mov_b32_e32 v66, v53
  812c: v_cmp_gt_f32_e32 vcc, s92, v58
  8130: v_cmp_gt_f32_e64 s[0:1], s93, v59
  8138: v_mov_b32_e32 v58, v55
  813c: v_mov_b32_e32 v59, v54
  8140: v_mov_b32_e32 v63, v53
  8144: v_mov_b32_e32 v60, v53
  8148: v_mov_b32_e32 v68, v53
  814c: v_mov_b32_e32 v69, v54
  8150: v_mov_b32_e32 v65, v54
  8154: v_mov_b32_e32 v62, v54
  8158: v_mov_b32_e32 v70, v54
  815c: v_mov_b32_e32 v71, v55
  8160: v_mov_b32_e32 v67, v55
  8164: v_mov_b32_e32 v64, v55
  8168: v_mov_b32_e32 v72, v55
  816c: s_and_b64 s[0:1], vcc, s[0:1]
  8170: s_and_saveexec_b64 s[60:61], s[0:1]
  8174: s_cbranch_execz 0xac                                 ; -> L_8428
  8178: image_load v64, [v10,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  8184: v_mov_b32_e32 v73, v52
  8188: v_mov_b32_e32 v58, v55
  818c: v_mov_b32_e32 v59, v54
  8190: v_mov_b32_e32 v61, v53
  8194: v_mov_b32_e32 v66, v53
  8198: v_mov_b32_e32 v63, v53
  819c: v_mov_b32_e32 v60, v53
  81a0: v_mov_b32_e32 v68, v53
  81a4: v_mov_b32_e32 v69, v54
  81a8: v_mov_b32_e32 v65, v54
  81ac: v_mov_b32_e32 v62, v54
  81b0: v_mov_b32_e32 v70, v54
  81b4: v_mov_b32_e32 v71, v55
  81b8: v_mov_b32_e32 v67, v55
  81bc: v_mov_b32_e32 v72, v55
  81c0: s_mov_b64 s[74:75], exec
  81c4: s_waitcnt vmcnt(0)
  81c8: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  81d0: v_mov_b32_e32 v64, v55
  81d4: v_cmpx_eq_u32_e32 0, v75
  81d8: s_cbranch_execz 0x93                                 ; -> L_8428
  81dc: s_nop 0
  81e0: s_nop 0
  81e4: s_nop 0
  81e8: image_load v[75:77], [v10,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  81f4: v_mov_b32_e32 v73, v52
  81f8: v_mov_b32_e32 v58, v55
  81fc: v_mov_b32_e32 v59, v54
  8200: v_mov_b32_e32 v61, v53
  8204: v_mov_b32_e32 v66, v53
  8208: v_mov_b32_e32 v63, v53
  820c: v_mov_b32_e32 v60, v53
  8210: v_mov_b32_e32 v69, v54
  8214: v_mov_b32_e32 v65, v54
  8218: v_mov_b32_e32 v62, v54
  821c: v_mov_b32_e32 v71, v55
  8220: v_mov_b32_e32 v67, v55
  8224: v_mov_b32_e32 v64, v55
  8228: s_waitcnt vmcnt(0)
  822c: v_cmp_lg_f32_e32 vcc, 0, v75
  8230: v_cmp_lg_f32_e64 s[0:1], 0, v76
  8238: v_cmp_lg_f32_e64 s[2:3], 0, v77
  8240: s_or_b64 s[0:1], vcc, s[0:1]
  8244: s_or_b64 s[0:1], s[2:3], s[0:1]
  8248: s_and_saveexec_b64 s[2:3], s[0:1]
  824c: s_cbranch_execz 0x72                                 ; -> L_8418
  8250: s_buffer_load_dword s16, s[48:51], null
  8258: v_cmp_eq_u32_e32 vcc, -1, v56
  825c: s_xor_b64 s[0:1], vcc, -1
  8260: v_cmp_eq_u32_e32 vcc, 0, v6
  8264: s_or_b64 s[0:1], s[0:1], vcc
  8268: s_waitcnt lgkmcnt(0)
  826c: v_mul_legacy_f32_e32 v58, s16, v76
  8270: v_mul_legacy_f32_e32 v60, s16, v75
  8274: v_mul_legacy_f32_e32 v61, s16, v77
  8278: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  8280: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  8288: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  8290: v_fma_f32 v59, v59, v96, 1.0
  8298: v_rcp_f32_e32 v59, v59
  829c: v_mul_legacy_f32_e32 v70, v58, v59
  82a0: v_mul_legacy_f32_e32 v72, v61, v59
  82a4: v_mul_legacy_f32_e32 v68, v60, v59
  82a8: v_mov_b32_e32 v58, v55
  82ac: v_mov_b32_e32 v59, v54
  82b0: v_mov_b32_e32 v61, v53
  82b4: s_and_saveexec_b64 s[0:1], s[0:1]
  82b8: v_cmp_eq_u32_e32 vcc, -1, v56
  82bc: v_add_f32_e32 v59, v70, v54
  82c0: v_add_f32_e32 v61, v72, v53
  82c4: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  82cc: v_rcp_f32_e32 v60, v58
  82d0: v_add_f32_e32 v58, v68, v55
  82d4: v_mul_legacy_f32_e32 v58, v58, v60
  82d8: v_mul_legacy_f32_e32 v59, v59, v60
  82dc: v_mul_legacy_f32_e32 v61, v61, v60
  82e0: s_mov_b64 exec, s[0:1]
  82e4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  82ec: v_cmp_eq_u32_e32 vcc, 0, v7
  82f0: v_mov_b32_e32 v64, v55
  82f4: v_mov_b32_e32 v62, v54
  82f8: v_mov_b32_e32 v60, v53
  82fc: s_xor_b64 s[0:1], s[0:1], -1
  8300: s_or_b64 s[0:1], s[0:1], vcc
  8304: s_and_saveexec_b64 s[0:1], s[0:1]
  8308: v_cmp_eq_u32_e32 vcc, -1, v56
  830c: v_add_f32_e32 v62, v68, v55
  8310: v_add_f32_e32 v63, v70, v54
  8314: v_add_f32_e32 v65, v72, v53
  8318: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  8320: v_rcp_f32_e32 v60, v60
  8324: v_mul_legacy_f32_e32 v64, v62, v60
  8328: v_mul_legacy_f32_e32 v62, v63, v60
  832c: v_mul_legacy_f32_e32 v60, v65, v60
  8330: s_mov_b64 exec, s[0:1]
  8334: v_cmp_eq_u32_e64 s[0:1], -1, v56
  833c: v_cmp_eq_u32_e32 vcc, 0, v8
  8340: v_mov_b32_e32 v67, v55
  8344: v_mov_b32_e32 v65, v54
  8348: v_mov_b32_e32 v63, v53
  834c: s_xor_b64 s[0:1], s[0:1], -1
  8350: s_or_b64 s[0:1], s[0:1], vcc
  8354: s_and_saveexec_b64 s[0:1], s[0:1]
  8358: v_cmp_eq_u32_e32 vcc, -1, v56
  835c: v_add_f32_e32 v65, v68, v55
  8360: v_add_f32_e32 v66, v70, v54
  8364: v_add_f32_e32 v69, v72, v53
  8368: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  8370: v_rcp_f32_e32 v63, v63
  8374: v_mul_legacy_f32_e32 v67, v65, v63
  8378: v_mul_legacy_f32_e32 v65, v66, v63
  837c: v_mul_legacy_f32_e32 v63, v69, v63
  8380: s_mov_b64 exec, s[0:1]
  8384: v_cmp_eq_u32_e64 s[0:1], -1, v56
  838c: v_cmp_eq_u32_e32 vcc, 0, v9
  8390: v_mov_b32_e32 v71, v55
  8394: v_mov_b32_e32 v69, v54
  8398: v_mov_b32_e32 v66, v53
  839c: s_xor_b64 s[0:1], s[0:1], -1
  83a0: s_or_b64 s[0:1], s[0:1], vcc
  83a4: s_and_saveexec_b64 s[0:1], s[0:1]
  83a8: v_cmp_eq_u32_e32 vcc, -1, v56
  83ac: v_add_f32_e32 v69, v70, v54
  83b0: v_add_f32_e32 v68, v68, v55
  83b4: v_add_f32_e32 v70, v72, v53
  83b8: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  83c0: v_rcp_f32_e32 v66, v66
  83c4: v_mul_legacy_f32_e32 v71, v68, v66
  83c8: v_mul_legacy_f32_e32 v69, v69, v66
  83cc: v_mul_legacy_f32_e32 v66, v70, v66
  83d0: s_mov_b64 exec, s[0:1]
  83d4: v_cmp_eq_u32_e32 vcc, -1, v56
  83d8: v_mov_b32_e32 v73, v52
  83dc: s_xor_b64 s[0:1], vcc, -1
  83e0: s_and_saveexec_b64 s[0:1], s[0:1]
  83e4: s_cbranch_execz 12                                   ; -> L_8418
  83e8: s_load_dwordx8 s[16:23], s[72:73], 64
  83f0: s_waitcnt lgkmcnt(0)
  83f4: image_load v68, [v10,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  8400: s_waitcnt vmcnt(0)
  8404: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  840c: v_cmp_le_f32_e32 vcc, 0, v68
  8410: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_8418:
  8418: s_mov_b64 exec, s[2:3]
  841c: v_mov_b32_e32 v68, v61
  8420: v_mov_b32_e32 v70, v59
  8424: v_mov_b32_e32 v72, v58
L_8428:
  8428: s_mov_b64 exec, s[46:47]
L_842c:
  842c: s_andn2_b64 exec, s[44:45], exec
  8430: s_cbranch_execz 0x23d                                ; -> L_8d28
  8434: image_load v58, [v57,v74], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  8440: s_mov_b64 s[46:47], exec
  8444: s_waitcnt vmcnt(0)
  8448: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  8450: v_cmpx_eq_u32_e32 0, v58
  8454: s_cbranch_execz 0x162                                ; -> L_89e0
  8458: s_nop 0
  845c: s_nop 0
  8460: s_nop 0
  8464: image_load v[58:60], [v57,v74], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  8470: s_waitcnt vmcnt(0)
  8474: v_cmp_lg_f32_e32 vcc, 0, v58
  8478: v_cmp_lg_f32_e64 s[0:1], 0, v59
  8480: v_cmp_lg_f32_e64 s[2:3], 0, v60
  8488: s_or_b64 s[0:1], vcc, s[0:1]
  848c: s_or_b64 s[0:1], s[2:3], s[0:1]
  8490: s_and_saveexec_b64 s[60:61], s[0:1]
  8494: s_cbranch_execz 0x76                                 ; -> L_8670
  8498: s_buffer_load_dword s2, s[48:51], null
  84a0: v_cmp_eq_u32_e32 vcc, -1, v56
  84a4: v_mov_b32_e32 v72, v55
  84a8: v_mov_b32_e32 v70, v54
  84ac: v_mov_b32_e32 v68, v53
  84b0: s_xor_b64 s[0:1], vcc, -1
  84b4: v_cmp_eq_u32_e32 vcc, 0, v6
  84b8: s_or_b64 s[0:1], s[0:1], vcc
  84bc: s_waitcnt lgkmcnt(0)
  84c0: v_mul_legacy_f32_e32 v59, s2, v59
  84c4: v_mul_legacy_f32_e32 v58, s2, v58
  84c8: v_mul_legacy_f32_e32 v60, s2, v60
  84cc: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  84d4: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  84dc: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  84e4: v_fma_f32 v61, v61, v96, 1.0
  84ec: v_rcp_f32_e32 v61, v61
  84f0: v_mul_legacy_f32_e32 v73, v58, v61
  84f4: v_mul_legacy_f32_e32 v75, v59, v61
  84f8: v_mul_legacy_f32_e32 v76, v60, v61
  84fc: s_and_saveexec_b64 s[0:1], s[0:1]
  8500: v_cmp_eq_u32_e32 vcc, -1, v56
  8504: v_add_f32_e32 v59, v73, v55
  8508: v_add_f32_e32 v60, v75, v54
  850c: v_add_f32_e32 v61, v76, v53
  8510: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  8518: v_rcp_f32_e32 v58, v58
  851c: v_mul_legacy_f32_e32 v72, v59, v58
  8520: v_mul_legacy_f32_e32 v70, v60, v58
  8524: v_mul_legacy_f32_e32 v68, v61, v58
  8528: s_mov_b64 exec, s[0:1]
  852c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  8534: v_cmp_eq_u32_e32 vcc, 0, v7
  8538: v_mov_b32_e32 v61, v68
  853c: v_mov_b32_e32 v59, v70
  8540: v_mov_b32_e32 v58, v72
  8544: v_mov_b32_e32 v64, v55
  8548: v_mov_b32_e32 v62, v54
  854c: v_mov_b32_e32 v60, v53
  8550: s_xor_b64 s[0:1], s[0:1], -1
  8554: s_or_b64 s[0:1], s[0:1], vcc
  8558: s_and_saveexec_b64 s[0:1], s[0:1]
  855c: v_cmp_eq_u32_e32 vcc, -1, v56
  8560: v_add_f32_e32 v62, v73, v55
  8564: v_add_f32_e32 v63, v75, v54
  8568: v_add_f32_e32 v65, v76, v53
  856c: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  8574: v_rcp_f32_e32 v60, v60
  8578: v_mul_legacy_f32_e32 v64, v62, v60
  857c: v_mul_legacy_f32_e32 v62, v63, v60
  8580: v_mul_legacy_f32_e32 v60, v65, v60
  8584: s_mov_b64 exec, s[0:1]
  8588: v_cmp_eq_u32_e64 s[0:1], -1, v56
  8590: v_cmp_eq_u32_e32 vcc, 0, v8
  8594: v_mov_b32_e32 v67, v55
  8598: v_mov_b32_e32 v65, v54
  859c: v_mov_b32_e32 v63, v53
  85a0: s_xor_b64 s[0:1], s[0:1], -1
  85a4: s_or_b64 s[0:1], s[0:1], vcc
  85a8: s_and_saveexec_b64 s[0:1], s[0:1]
  85ac: v_cmp_eq_u32_e32 vcc, -1, v56
  85b0: v_add_f32_e32 v65, v73, v55
  85b4: v_add_f32_e32 v66, v75, v54
  85b8: v_add_f32_e32 v69, v76, v53
  85bc: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  85c4: v_rcp_f32_e32 v63, v63
  85c8: v_mul_legacy_f32_e32 v67, v65, v63
  85cc: v_mul_legacy_f32_e32 v65, v66, v63
  85d0: v_mul_legacy_f32_e32 v63, v69, v63
  85d4: s_mov_b64 exec, s[0:1]
  85d8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  85e0: v_cmp_eq_u32_e32 vcc, 0, v9
  85e4: v_mov_b32_e32 v71, v55
  85e8: v_mov_b32_e32 v69, v54
  85ec: v_mov_b32_e32 v66, v53
  85f0: s_xor_b64 s[0:1], s[0:1], -1
  85f4: s_or_b64 s[0:1], s[0:1], vcc
  85f8: s_and_saveexec_b64 s[0:1], s[0:1]
  85fc: v_cmp_eq_u32_e32 vcc, -1, v56
  8600: v_add_f32_e32 v69, v73, v55
  8604: v_add_f32_e32 v73, v75, v54
  8608: v_add_f32_e32 v75, v76, v53
  860c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  8614: v_rcp_f32_e32 v66, v66
  8618: v_mul_legacy_f32_e32 v71, v69, v66
  861c: v_mul_legacy_f32_e32 v69, v73, v66
  8620: v_mul_legacy_f32_e32 v66, v75, v66
  8624: s_mov_b64 exec, s[0:1]
  8628: v_cmp_eq_u32_e32 vcc, -1, v56
  862c: v_mov_b32_e32 v73, v52
  8630: s_xor_b64 s[0:1], vcc, -1
  8634: s_and_saveexec_b64 s[0:1], s[0:1]
  8638: s_cbranch_execz 12                                   ; -> L_866c
  863c: s_load_dwordx8 s[16:23], s[72:73], 64
  8644: s_waitcnt lgkmcnt(0)
  8648: image_load v57, [v57,v74], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  8654: s_waitcnt vmcnt(0)
  8658: v_min_f32_e32 v73, 0x461c4000, v57                   ; 0x461c4000=10000f
  8660: v_cmp_le_f32_e32 vcc, 0, v57
  8664: v_cndmask_b32_e32 v73, 0x461c4000, v73, vcc          ; 0x461c4000=10000f
L_866c:
  866c: s_mov_b64 exec, s[0:1]
L_8670:
  8670: s_andn2_b64 exec, s[60:61], exec
  8674: s_cbranch_execz 0xd9                                 ; -> L_89dc
  8678: v_add_nc_u32_e32 v57, -1, v11
  867c: v_mov_b32_e32 v73, v52
  8680: v_mov_b32_e32 v58, v55
  8684: v_mov_b32_e32 v59, v54
  8688: v_mov_b32_e32 v61, v53
  868c: v_or_b32_e32 v74, v57, v10
  8690: v_mov_b32_e32 v66, v53
  8694: v_mov_b32_e32 v63, v53
  8698: v_mov_b32_e32 v60, v53
  869c: v_mov_b32_e32 v68, v53
  86a0: v_mov_b32_e32 v69, v54
  86a4: v_mov_b32_e32 v65, v54
  86a8: v_mov_b32_e32 v62, v54
  86ac: v_mov_b32_e32 v70, v54
  86b0: v_mov_b32_e32 v71, v55
  86b4: v_mov_b32_e32 v67, v55
  86b8: v_mov_b32_e32 v64, v55
  86bc: v_mov_b32_e32 v72, v55
  86c0: s_mov_b64 s[74:75], exec
  86c4: v_cmpx_lt_i32_e32 -1, v74
  86c8: s_cbranch_execz 0xc4                                 ; -> L_89dc
  86cc: v_cvt_f32_i32_e32 v58, v10
  86d0: v_cvt_f32_i32_e32 v59, v57
  86d4: v_mov_b32_e32 v73, v52
  86d8: v_mov_b32_e32 v61, v53
  86dc: v_mov_b32_e32 v66, v53
  86e0: v_cmp_gt_f32_e32 vcc, s92, v58
  86e4: v_cmp_gt_f32_e64 s[0:1], s93, v59
  86ec: v_mov_b32_e32 v58, v55
  86f0: v_mov_b32_e32 v59, v54
  86f4: v_mov_b32_e32 v63, v53
  86f8: v_mov_b32_e32 v60, v53
  86fc: v_mov_b32_e32 v68, v53
  8700: v_mov_b32_e32 v69, v54
  8704: v_mov_b32_e32 v65, v54
  8708: v_mov_b32_e32 v62, v54
  870c: v_mov_b32_e32 v70, v54
  8710: v_mov_b32_e32 v71, v55
  8714: v_mov_b32_e32 v67, v55
  8718: v_mov_b32_e32 v64, v55
  871c: v_mov_b32_e32 v72, v55
  8720: s_and_b64 s[0:1], vcc, s[0:1]
  8724: s_and_saveexec_b64 s[76:77], s[0:1]
  8728: s_cbranch_execz 0xac                                 ; -> L_89dc
  872c: image_load v64, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  8738: v_mov_b32_e32 v73, v52
  873c: v_mov_b32_e32 v58, v55
  8740: v_mov_b32_e32 v59, v54
  8744: v_mov_b32_e32 v61, v53
  8748: v_mov_b32_e32 v66, v53
  874c: v_mov_b32_e32 v63, v53
  8750: v_mov_b32_e32 v60, v53
  8754: v_mov_b32_e32 v68, v53
  8758: v_mov_b32_e32 v69, v54
  875c: v_mov_b32_e32 v65, v54
  8760: v_mov_b32_e32 v62, v54
  8764: v_mov_b32_e32 v70, v54
  8768: v_mov_b32_e32 v71, v55
  876c: v_mov_b32_e32 v67, v55
  8770: v_mov_b32_e32 v72, v55
  8774: s_mov_b64 s[78:79], exec
  8778: s_waitcnt vmcnt(0)
  877c: v_and_b32_e32 v74, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  8784: v_mov_b32_e32 v64, v55
  8788: v_cmpx_eq_u32_e32 0, v74
  878c: s_cbranch_execz 0x93                                 ; -> L_89dc
  8790: s_nop 0
  8794: s_nop 0
  8798: s_nop 0
  879c: image_load v[74:76], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  87a8: v_mov_b32_e32 v73, v52
  87ac: v_mov_b32_e32 v58, v55
  87b0: v_mov_b32_e32 v59, v54
  87b4: v_mov_b32_e32 v61, v53
  87b8: v_mov_b32_e32 v66, v53
  87bc: v_mov_b32_e32 v63, v53
  87c0: v_mov_b32_e32 v60, v53
  87c4: v_mov_b32_e32 v69, v54
  87c8: v_mov_b32_e32 v65, v54
  87cc: v_mov_b32_e32 v62, v54
  87d0: v_mov_b32_e32 v71, v55
  87d4: v_mov_b32_e32 v67, v55
  87d8: v_mov_b32_e32 v64, v55
  87dc: s_waitcnt vmcnt(0)
  87e0: v_cmp_lg_f32_e32 vcc, 0, v74
  87e4: v_cmp_lg_f32_e64 s[0:1], 0, v75
  87ec: v_cmp_lg_f32_e64 s[2:3], 0, v76
  87f4: s_or_b64 s[0:1], vcc, s[0:1]
  87f8: s_or_b64 s[0:1], s[2:3], s[0:1]
  87fc: s_and_saveexec_b64 s[2:3], s[0:1]
  8800: s_cbranch_execz 0x72                                 ; -> L_89cc
  8804: s_buffer_load_dword s16, s[48:51], null
  880c: v_cmp_eq_u32_e32 vcc, -1, v56
  8810: s_xor_b64 s[0:1], vcc, -1
  8814: v_cmp_eq_u32_e32 vcc, 0, v6
  8818: s_or_b64 s[0:1], s[0:1], vcc
  881c: s_waitcnt lgkmcnt(0)
  8820: v_mul_legacy_f32_e32 v58, s16, v75
  8824: v_mul_legacy_f32_e32 v60, s16, v74
  8828: v_mul_legacy_f32_e32 v61, s16, v76
  882c: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  8834: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  883c: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  8844: v_fma_f32 v59, v59, v96, 1.0
  884c: v_rcp_f32_e32 v59, v59
  8850: v_mul_legacy_f32_e32 v70, v58, v59
  8854: v_mul_legacy_f32_e32 v72, v61, v59
  8858: v_mul_legacy_f32_e32 v68, v60, v59
  885c: v_mov_b32_e32 v58, v55
  8860: v_mov_b32_e32 v59, v54
  8864: v_mov_b32_e32 v61, v53
  8868: s_and_saveexec_b64 s[0:1], s[0:1]
  886c: v_cmp_eq_u32_e32 vcc, -1, v56
  8870: v_add_f32_e32 v59, v70, v54
  8874: v_add_f32_e32 v61, v72, v53
  8878: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  8880: v_rcp_f32_e32 v60, v58
  8884: v_add_f32_e32 v58, v68, v55
  8888: v_mul_legacy_f32_e32 v58, v58, v60
  888c: v_mul_legacy_f32_e32 v59, v59, v60
  8890: v_mul_legacy_f32_e32 v61, v61, v60
  8894: s_mov_b64 exec, s[0:1]
  8898: v_cmp_eq_u32_e64 s[0:1], -1, v56
  88a0: v_cmp_eq_u32_e32 vcc, 0, v7
  88a4: v_mov_b32_e32 v64, v55
  88a8: v_mov_b32_e32 v62, v54
  88ac: v_mov_b32_e32 v60, v53
  88b0: s_xor_b64 s[0:1], s[0:1], -1
  88b4: s_or_b64 s[0:1], s[0:1], vcc
  88b8: s_and_saveexec_b64 s[0:1], s[0:1]
  88bc: v_cmp_eq_u32_e32 vcc, -1, v56
  88c0: v_add_f32_e32 v62, v68, v55
  88c4: v_add_f32_e32 v63, v70, v54
  88c8: v_add_f32_e32 v65, v72, v53
  88cc: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  88d4: v_rcp_f32_e32 v60, v60
  88d8: v_mul_legacy_f32_e32 v64, v62, v60
  88dc: v_mul_legacy_f32_e32 v62, v63, v60
  88e0: v_mul_legacy_f32_e32 v60, v65, v60
  88e4: s_mov_b64 exec, s[0:1]
  88e8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  88f0: v_cmp_eq_u32_e32 vcc, 0, v8
  88f4: v_mov_b32_e32 v67, v55
  88f8: v_mov_b32_e32 v65, v54
  88fc: v_mov_b32_e32 v63, v53
  8900: s_xor_b64 s[0:1], s[0:1], -1
  8904: s_or_b64 s[0:1], s[0:1], vcc
  8908: s_and_saveexec_b64 s[0:1], s[0:1]
  890c: v_cmp_eq_u32_e32 vcc, -1, v56
  8910: v_add_f32_e32 v65, v68, v55
  8914: v_add_f32_e32 v66, v70, v54
  8918: v_add_f32_e32 v69, v72, v53
  891c: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  8924: v_rcp_f32_e32 v63, v63
  8928: v_mul_legacy_f32_e32 v67, v65, v63
  892c: v_mul_legacy_f32_e32 v65, v66, v63
  8930: v_mul_legacy_f32_e32 v63, v69, v63
  8934: s_mov_b64 exec, s[0:1]
  8938: v_cmp_eq_u32_e64 s[0:1], -1, v56
  8940: v_cmp_eq_u32_e32 vcc, 0, v9
  8944: v_mov_b32_e32 v71, v55
  8948: v_mov_b32_e32 v69, v54
  894c: v_mov_b32_e32 v66, v53
  8950: s_xor_b64 s[0:1], s[0:1], -1
  8954: s_or_b64 s[0:1], s[0:1], vcc
  8958: s_and_saveexec_b64 s[0:1], s[0:1]
  895c: v_cmp_eq_u32_e32 vcc, -1, v56
  8960: v_add_f32_e32 v69, v70, v54
  8964: v_add_f32_e32 v68, v68, v55
  8968: v_add_f32_e32 v70, v72, v53
  896c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  8974: v_rcp_f32_e32 v66, v66
  8978: v_mul_legacy_f32_e32 v71, v68, v66
  897c: v_mul_legacy_f32_e32 v69, v69, v66
  8980: v_mul_legacy_f32_e32 v66, v70, v66
  8984: s_mov_b64 exec, s[0:1]
  8988: v_cmp_eq_u32_e32 vcc, -1, v56
  898c: v_mov_b32_e32 v73, v52
  8990: s_xor_b64 s[0:1], vcc, -1
  8994: s_and_saveexec_b64 s[0:1], s[0:1]
  8998: s_cbranch_execz 12                                   ; -> L_89cc
  899c: s_load_dwordx8 s[16:23], s[72:73], 64
  89a4: s_waitcnt lgkmcnt(0)
  89a8: image_load v57, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  89b4: s_waitcnt vmcnt(0)
  89b8: v_min_f32_e32 v68, 0x461c4000, v57                   ; 0x461c4000=10000f
  89c0: v_cmp_le_f32_e32 vcc, 0, v57
  89c4: v_cndmask_b32_e32 v73, 0x461c4000, v68, vcc          ; 0x461c4000=10000f
L_89cc:
  89cc: s_mov_b64 exec, s[2:3]
  89d0: v_mov_b32_e32 v68, v61
  89d4: v_mov_b32_e32 v70, v59
  89d8: v_mov_b32_e32 v72, v58
L_89dc:
  89dc: s_mov_b64 exec, s[60:61]
L_89e0:
  89e0: s_andn2_b64 exec, s[46:47], exec
  89e4: s_cbranch_execz 0xd0                                 ; -> L_8d28
  89e8: v_add_nc_u32_e32 v57, -1, v11
  89ec: v_mov_b32_e32 v66, v53
  89f0: v_mov_b32_e32 v63, v53
  89f4: v_mov_b32_e32 v60, v53
  89f8: v_mov_b32_e32 v68, v53
  89fc: v_or_b32_e32 v58, v57, v10
  8a00: v_mov_b32_e32 v69, v54
  8a04: v_mov_b32_e32 v65, v54
  8a08: v_mov_b32_e32 v62, v54
  8a0c: v_mov_b32_e32 v70, v54
  8a10: v_mov_b32_e32 v71, v55
  8a14: v_mov_b32_e32 v67, v55
  8a18: v_mov_b32_e32 v64, v55
  8a1c: v_mov_b32_e32 v72, v55
  8a20: s_mov_b64 s[60:61], exec
  8a24: v_cmpx_lt_i32_e32 -1, v58
  8a28: s_cbranch_execz 0xba                                 ; -> L_8d14
  8a2c: v_cvt_f32_i32_e32 v58, v10
  8a30: v_cvt_f32_i32_e32 v59, v57
  8a34: v_mov_b32_e32 v66, v53
  8a38: v_mov_b32_e32 v63, v53
  8a3c: v_mov_b32_e32 v60, v53
  8a40: v_cmp_gt_f32_e32 vcc, s92, v58
  8a44: v_cmp_gt_f32_e64 s[0:1], s93, v59
  8a4c: v_mov_b32_e32 v68, v53
  8a50: v_mov_b32_e32 v69, v54
  8a54: v_mov_b32_e32 v65, v54
  8a58: v_mov_b32_e32 v62, v54
  8a5c: v_mov_b32_e32 v70, v54
  8a60: v_mov_b32_e32 v71, v55
  8a64: v_mov_b32_e32 v67, v55
  8a68: v_mov_b32_e32 v64, v55
  8a6c: v_mov_b32_e32 v72, v55
  8a70: s_and_b64 s[0:1], vcc, s[0:1]
  8a74: s_and_saveexec_b64 s[74:75], s[0:1]
  8a78: s_cbranch_execz 0xa6                                 ; -> L_8d14
  8a7c: image_load v58, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  8a88: v_mov_b32_e32 v66, v53
  8a8c: v_mov_b32_e32 v63, v53
  8a90: v_mov_b32_e32 v60, v53
  8a94: v_mov_b32_e32 v68, v53
  8a98: v_mov_b32_e32 v69, v54
  8a9c: v_mov_b32_e32 v65, v54
  8aa0: v_mov_b32_e32 v62, v54
  8aa4: v_mov_b32_e32 v70, v54
  8aa8: v_mov_b32_e32 v71, v55
  8aac: v_mov_b32_e32 v67, v55
  8ab0: v_mov_b32_e32 v64, v55
  8ab4: v_mov_b32_e32 v72, v55
  8ab8: s_mov_b64 s[76:77], exec
  8abc: s_waitcnt vmcnt(0)
  8ac0: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  8ac8: v_cmpx_eq_u32_e32 0, v58
  8acc: s_cbranch_execz 0x91                                 ; -> L_8d14
  8ad0: s_nop 0
  8ad4: s_nop 0
  8ad8: s_nop 0
  8adc: image_load v[73:75], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  8ae8: v_mov_b32_e32 v72, v55
  8aec: v_mov_b32_e32 v70, v54
  8af0: v_mov_b32_e32 v68, v53
  8af4: v_mov_b32_e32 v66, v53
  8af8: v_mov_b32_e32 v63, v53
  8afc: v_mov_b32_e32 v60, v53
  8b00: v_mov_b32_e32 v69, v54
  8b04: v_mov_b32_e32 v65, v54
  8b08: v_mov_b32_e32 v62, v54
  8b0c: v_mov_b32_e32 v71, v55
  8b10: v_mov_b32_e32 v67, v55
  8b14: v_mov_b32_e32 v64, v55
  8b18: s_waitcnt vmcnt(0)
  8b1c: v_cmp_lg_f32_e32 vcc, 0, v73
  8b20: v_cmp_lg_f32_e64 s[0:1], 0, v74
  8b28: v_cmp_lg_f32_e64 s[2:3], 0, v75
  8b30: s_or_b64 s[0:1], vcc, s[0:1]
  8b34: s_or_b64 s[0:1], s[2:3], s[0:1]
  8b38: s_and_saveexec_b64 s[2:3], s[0:1]
  8b3c: s_cbranch_execz 0x71                                 ; -> L_8d04
  8b40: s_buffer_load_dword s16, s[48:51], null
  8b48: v_cmp_eq_u32_e32 vcc, -1, v56
  8b4c: v_mov_b32_e32 v72, v55
  8b50: v_mov_b32_e32 v70, v54
  8b54: v_mov_b32_e32 v68, v53
  8b58: s_xor_b64 s[0:1], vcc, -1
  8b5c: v_cmp_eq_u32_e32 vcc, 0, v6
  8b60: s_or_b64 s[0:1], s[0:1], vcc
  8b64: s_waitcnt lgkmcnt(0)
  8b68: v_mul_legacy_f32_e32 v59, s16, v74
  8b6c: v_mul_legacy_f32_e32 v60, s16, v73
  8b70: v_mul_legacy_f32_e32 v61, s16, v75
  8b74: v_mul_legacy_f32_e32 v58, 0x3f372474, v59            ; 0x3f372474=0.7154f
  8b7c: v_fmac_f32_e32 v58, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  8b84: v_fmac_f32_e32 v58, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  8b8c: v_fma_f32 v58, v58, v96, 1.0
  8b94: v_rcp_f32_e32 v62, v58
  8b98: v_mul_legacy_f32_e32 v58, v60, v62
  8b9c: v_mul_legacy_f32_e32 v59, v59, v62
  8ba0: v_mul_legacy_f32_e32 v61, v61, v62
  8ba4: s_and_saveexec_b64 s[0:1], s[0:1]
  8ba8: v_cmp_eq_u32_e32 vcc, -1, v56
  8bac: v_add_f32_e32 v62, v58, v55
  8bb0: v_add_f32_e32 v63, v59, v54
  8bb4: v_add_f32_e32 v64, v61, v53
  8bb8: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  8bc0: v_rcp_f32_e32 v60, v60
  8bc4: v_mul_legacy_f32_e32 v72, v62, v60
  8bc8: v_mul_legacy_f32_e32 v70, v63, v60
  8bcc: v_mul_legacy_f32_e32 v68, v64, v60
  8bd0: s_mov_b64 exec, s[0:1]
  8bd4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  8bdc: v_cmp_eq_u32_e32 vcc, 0, v7
  8be0: v_mov_b32_e32 v64, v55
  8be4: v_mov_b32_e32 v62, v54
  8be8: v_mov_b32_e32 v60, v53
  8bec: s_xor_b64 s[0:1], s[0:1], -1
  8bf0: s_or_b64 s[0:1], s[0:1], vcc
  8bf4: s_and_saveexec_b64 s[0:1], s[0:1]
  8bf8: v_cmp_eq_u32_e32 vcc, -1, v56
  8bfc: v_add_f32_e32 v62, v58, v55
  8c00: v_add_f32_e32 v63, v59, v54
  8c04: v_add_f32_e32 v65, v61, v53
  8c08: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  8c10: v_rcp_f32_e32 v60, v60
  8c14: v_mul_legacy_f32_e32 v64, v62, v60
  8c18: v_mul_legacy_f32_e32 v62, v63, v60
  8c1c: v_mul_legacy_f32_e32 v60, v65, v60
  8c20: s_mov_b64 exec, s[0:1]
  8c24: v_cmp_eq_u32_e64 s[0:1], -1, v56
  8c2c: v_cmp_eq_u32_e32 vcc, 0, v8
  8c30: v_mov_b32_e32 v67, v55
  8c34: v_mov_b32_e32 v65, v54
  8c38: v_mov_b32_e32 v63, v53
  8c3c: s_xor_b64 s[0:1], s[0:1], -1
  8c40: s_or_b64 s[0:1], s[0:1], vcc
  8c44: s_and_saveexec_b64 s[0:1], s[0:1]
  8c48: v_cmp_eq_u32_e32 vcc, -1, v56
  8c4c: v_add_f32_e32 v65, v58, v55
  8c50: v_add_f32_e32 v66, v59, v54
  8c54: v_add_f32_e32 v69, v61, v53
  8c58: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  8c60: v_rcp_f32_e32 v63, v63
  8c64: v_mul_legacy_f32_e32 v67, v65, v63
  8c68: v_mul_legacy_f32_e32 v65, v66, v63
  8c6c: v_mul_legacy_f32_e32 v63, v69, v63
  8c70: s_mov_b64 exec, s[0:1]
  8c74: v_cmp_eq_u32_e64 s[0:1], -1, v56
  8c7c: v_cmp_eq_u32_e32 vcc, 0, v9
  8c80: s_xor_b64 s[0:1], s[0:1], -1
  8c84: s_or_b64 s[0:1], s[0:1], vcc
  8c88: s_and_saveexec_b64 s[0:1], s[0:1]
  8c8c: v_cmp_eq_u32_e32 vcc, -1, v56
  8c90: v_add_f32_e32 v53, v61, v53
  8c94: v_add_f32_e32 v54, v59, v54
  8c98: v_add_f32_e32 v55, v58, v55
  8c9c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  8ca4: v_rcp_f32_e32 v66, v66
  8ca8: v_mul_legacy_f32_e32 v53, v53, v66
  8cac: v_mul_legacy_f32_e32 v54, v54, v66
  8cb0: v_mul_legacy_f32_e32 v55, v55, v66
  8cb4: s_mov_b64 exec, s[0:1]
  8cb8: v_cmp_eq_u32_e32 vcc, -1, v56
  8cbc: v_mov_b32_e32 v71, v55
  8cc0: v_mov_b32_e32 v69, v54
  8cc4: v_mov_b32_e32 v66, v53
  8cc8: s_xor_b64 s[0:1], vcc, -1
  8ccc: s_and_saveexec_b64 s[0:1], s[0:1]
  8cd0: s_cbranch_execz 12                                   ; -> L_8d04
  8cd4: s_load_dwordx8 s[16:23], s[72:73], 64
  8cdc: s_waitcnt lgkmcnt(0)
  8ce0: image_load v52, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  8cec: s_waitcnt vmcnt(0)
  8cf0: v_min_f32_e32 v53, 0x461c4000, v52                   ; 0x461c4000=10000f
  8cf8: v_cmp_le_f32_e32 vcc, 0, v52
  8cfc: v_cndmask_b32_e32 v52, 0x461c4000, v53, vcc          ; 0x461c4000=10000f
L_8d04:
  8d04: s_mov_b64 exec, s[2:3]
  8d08: v_mov_b32_e32 v55, v72
  8d0c: v_mov_b32_e32 v54, v70
  8d10: v_mov_b32_e32 v53, v68
L_8d14:
  8d14: s_mov_b64 exec, s[60:61]
  8d18: v_mov_b32_e32 v61, v53
  8d1c: v_mov_b32_e32 v59, v54
  8d20: v_mov_b32_e32 v58, v55
  8d24: v_mov_b32_e32 v73, v52
L_8d28:
  8d28: s_mov_b64 exec, s[36:37]
L_8d2c:
  8d2c: s_andn2_b64 exec, s[34:35], exec
  8d30: s_cbranch_execz 0x21f6                               ; -> L_1150c
  8d34: image_load v58, [v57,v11], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  8d40: s_mov_b64 s[36:37], exec
  8d44: s_waitcnt vmcnt(0)
  8d48: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  8d50: v_cmpx_eq_u32_e32 0, v58
  8d54: s_cbranch_execz 0x1151                               ; -> L_d29c
  8d58: s_nop 0
  8d5c: s_nop 0
  8d60: s_nop 0
  8d64: image_load v[58:60], [v57,v11], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  8d70: s_waitcnt vmcnt(0)
  8d74: v_cmp_lg_f32_e32 vcc, 0, v58
  8d78: v_cmp_lg_f32_e64 s[0:1], 0, v59
  8d80: v_cmp_lg_f32_e64 s[2:3], 0, v60
  8d88: s_or_b64 s[0:1], vcc, s[0:1]
  8d8c: s_or_b64 s[0:1], s[2:3], s[0:1]
  8d90: s_and_saveexec_b64 s[38:39], s[0:1]
  8d94: s_cbranch_execz 0x76                                 ; -> L_8f70
  8d98: s_buffer_load_dword s2, s[48:51], null
  8da0: v_cmp_eq_u32_e32 vcc, -1, v56
  8da4: v_mov_b32_e32 v74, v55
  8da8: v_mov_b32_e32 v70, v54
  8dac: v_mov_b32_e32 v68, v53
  8db0: s_xor_b64 s[0:1], vcc, -1
  8db4: v_cmp_eq_u32_e32 vcc, 0, v6
  8db8: s_or_b64 s[0:1], s[0:1], vcc
  8dbc: s_waitcnt lgkmcnt(0)
  8dc0: v_mul_legacy_f32_e32 v59, s2, v59
  8dc4: v_mul_legacy_f32_e32 v58, s2, v58
  8dc8: v_mul_legacy_f32_e32 v60, s2, v60
  8dcc: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  8dd4: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  8ddc: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  8de4: v_fma_f32 v61, v61, v96, 1.0
  8dec: v_rcp_f32_e32 v61, v61
  8df0: v_mul_legacy_f32_e32 v72, v58, v61
  8df4: v_mul_legacy_f32_e32 v73, v59, v61
  8df8: v_mul_legacy_f32_e32 v75, v60, v61
  8dfc: s_and_saveexec_b64 s[0:1], s[0:1]
  8e00: v_cmp_eq_u32_e32 vcc, -1, v56
  8e04: v_add_f32_e32 v59, v72, v55
  8e08: v_add_f32_e32 v60, v73, v54
  8e0c: v_add_f32_e32 v61, v75, v53
  8e10: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  8e18: v_rcp_f32_e32 v58, v58
  8e1c: v_mul_legacy_f32_e32 v74, v59, v58
  8e20: v_mul_legacy_f32_e32 v70, v60, v58
  8e24: v_mul_legacy_f32_e32 v68, v61, v58
  8e28: s_mov_b64 exec, s[0:1]
  8e2c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  8e34: v_cmp_eq_u32_e32 vcc, 0, v7
  8e38: v_mov_b32_e32 v61, v68
  8e3c: v_mov_b32_e32 v59, v70
  8e40: v_mov_b32_e32 v58, v74
  8e44: v_mov_b32_e32 v64, v55
  8e48: v_mov_b32_e32 v62, v54
  8e4c: v_mov_b32_e32 v60, v53
  8e50: s_xor_b64 s[0:1], s[0:1], -1
  8e54: s_or_b64 s[0:1], s[0:1], vcc
  8e58: s_and_saveexec_b64 s[0:1], s[0:1]
  8e5c: v_cmp_eq_u32_e32 vcc, -1, v56
  8e60: v_add_f32_e32 v62, v72, v55
  8e64: v_add_f32_e32 v63, v73, v54
  8e68: v_add_f32_e32 v65, v75, v53
  8e6c: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  8e74: v_rcp_f32_e32 v60, v60
  8e78: v_mul_legacy_f32_e32 v64, v62, v60
  8e7c: v_mul_legacy_f32_e32 v62, v63, v60
  8e80: v_mul_legacy_f32_e32 v60, v65, v60
  8e84: s_mov_b64 exec, s[0:1]
  8e88: v_cmp_eq_u32_e64 s[0:1], -1, v56
  8e90: v_cmp_eq_u32_e32 vcc, 0, v8
  8e94: v_mov_b32_e32 v67, v55
  8e98: v_mov_b32_e32 v65, v54
  8e9c: v_mov_b32_e32 v63, v53
  8ea0: s_xor_b64 s[0:1], s[0:1], -1
  8ea4: s_or_b64 s[0:1], s[0:1], vcc
  8ea8: s_and_saveexec_b64 s[0:1], s[0:1]
  8eac: v_cmp_eq_u32_e32 vcc, -1, v56
  8eb0: v_add_f32_e32 v65, v72, v55
  8eb4: v_add_f32_e32 v66, v73, v54
  8eb8: v_add_f32_e32 v69, v75, v53
  8ebc: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  8ec4: v_rcp_f32_e32 v63, v63
  8ec8: v_mul_legacy_f32_e32 v67, v65, v63
  8ecc: v_mul_legacy_f32_e32 v65, v66, v63
  8ed0: v_mul_legacy_f32_e32 v63, v69, v63
  8ed4: s_mov_b64 exec, s[0:1]
  8ed8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  8ee0: v_cmp_eq_u32_e32 vcc, 0, v9
  8ee4: v_mov_b32_e32 v71, v55
  8ee8: v_mov_b32_e32 v69, v54
  8eec: v_mov_b32_e32 v66, v53
  8ef0: s_xor_b64 s[0:1], s[0:1], -1
  8ef4: s_or_b64 s[0:1], s[0:1], vcc
  8ef8: s_and_saveexec_b64 s[0:1], s[0:1]
  8efc: v_cmp_eq_u32_e32 vcc, -1, v56
  8f00: v_add_f32_e32 v69, v72, v55
  8f04: v_add_f32_e32 v72, v73, v54
  8f08: v_add_f32_e32 v73, v75, v53
  8f0c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  8f14: v_rcp_f32_e32 v66, v66
  8f18: v_mul_legacy_f32_e32 v71, v69, v66
  8f1c: v_mul_legacy_f32_e32 v69, v72, v66
  8f20: v_mul_legacy_f32_e32 v66, v73, v66
  8f24: s_mov_b64 exec, s[0:1]
  8f28: v_cmp_eq_u32_e32 vcc, -1, v56
  8f2c: v_mov_b32_e32 v73, v52
  8f30: s_xor_b64 s[0:1], vcc, -1
  8f34: s_and_saveexec_b64 s[0:1], s[0:1]
  8f38: s_cbranch_execz 12                                   ; -> L_8f6c
  8f3c: s_load_dwordx8 s[16:23], s[72:73], 64
  8f44: s_waitcnt lgkmcnt(0)
  8f48: image_load v72, [v57,v11], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  8f54: s_waitcnt vmcnt(0)
  8f58: v_min_f32_e32 v73, 0x461c4000, v72                   ; 0x461c4000=10000f
  8f60: v_cmp_le_f32_e32 vcc, 0, v72
  8f64: v_cndmask_b32_e32 v73, 0x461c4000, v73, vcc          ; 0x461c4000=10000f
L_8f6c:
  8f6c: s_mov_b64 exec, s[0:1]
L_8f70:
  8f70: s_andn2_b64 exec, s[38:39], exec
  8f74: s_cbranch_execz 0x10c8                               ; -> L_d298
  8f78: v_add_nc_u32_e32 v75, 1, v10
  8f7c: v_add_nc_u32_e32 v72, 1, v11
  8f80: s_mov_b64 s[40:41], exec
  8f84: v_or_b32_e32 v58, v72, v75
  8f88: v_cmpx_gt_i32_e32 0, v58
  8f8c: s_cbranch_execz 0x40b                                ; -> L_9fbc
  8f90: v_or_b32_e32 v58, v72, v57
  8f94: s_mov_b64 s[42:43], exec
  8f98: v_cmpx_gt_i32_e32 0, v58
  8f9c: s_cbranch_execz 0xda                                 ; -> L_9308
  8fa0: v_add_nc_u32_e32 v75, -1, v11
  8fa4: v_mov_b32_e32 v73, v52
  8fa8: v_mov_b32_e32 v58, v55
  8fac: v_mov_b32_e32 v59, v54
  8fb0: v_mov_b32_e32 v61, v53
  8fb4: v_or_b32_e32 v76, v75, v10
  8fb8: v_mov_b32_e32 v66, v53
  8fbc: v_mov_b32_e32 v63, v53
  8fc0: v_mov_b32_e32 v60, v53
  8fc4: v_mov_b32_e32 v68, v53
  8fc8: v_mov_b32_e32 v69, v54
  8fcc: v_mov_b32_e32 v65, v54
  8fd0: v_mov_b32_e32 v62, v54
  8fd4: v_mov_b32_e32 v70, v54
  8fd8: v_mov_b32_e32 v71, v55
  8fdc: v_mov_b32_e32 v67, v55
  8fe0: v_mov_b32_e32 v64, v55
  8fe4: v_mov_b32_e32 v74, v55
  8fe8: s_mov_b64 s[44:45], exec
  8fec: v_cmpx_lt_i32_e32 -1, v76
  8ff0: s_cbranch_execz 0xc4                                 ; -> L_9304
  8ff4: v_cvt_f32_i32_e32 v58, v10
  8ff8: v_cvt_f32_i32_e32 v59, v75
  8ffc: v_mov_b32_e32 v73, v52
  9000: v_mov_b32_e32 v61, v53
  9004: v_mov_b32_e32 v66, v53
  9008: v_cmp_gt_f32_e32 vcc, s92, v58
  900c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  9014: v_mov_b32_e32 v58, v55
  9018: v_mov_b32_e32 v59, v54
  901c: v_mov_b32_e32 v63, v53
  9020: v_mov_b32_e32 v60, v53
  9024: v_mov_b32_e32 v68, v53
  9028: v_mov_b32_e32 v69, v54
  902c: v_mov_b32_e32 v65, v54
  9030: v_mov_b32_e32 v62, v54
  9034: v_mov_b32_e32 v70, v54
  9038: v_mov_b32_e32 v71, v55
  903c: v_mov_b32_e32 v67, v55
  9040: v_mov_b32_e32 v64, v55
  9044: v_mov_b32_e32 v74, v55
  9048: s_and_b64 s[0:1], vcc, s[0:1]
  904c: s_and_saveexec_b64 s[46:47], s[0:1]
  9050: s_cbranch_execz 0xac                                 ; -> L_9304
  9054: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  9060: v_mov_b32_e32 v73, v52
  9064: v_mov_b32_e32 v58, v55
  9068: v_mov_b32_e32 v59, v54
  906c: v_mov_b32_e32 v61, v53
  9070: v_mov_b32_e32 v66, v53
  9074: v_mov_b32_e32 v63, v53
  9078: v_mov_b32_e32 v60, v53
  907c: v_mov_b32_e32 v68, v53
  9080: v_mov_b32_e32 v69, v54
  9084: v_mov_b32_e32 v65, v54
  9088: v_mov_b32_e32 v62, v54
  908c: v_mov_b32_e32 v70, v54
  9090: v_mov_b32_e32 v71, v55
  9094: v_mov_b32_e32 v67, v55
  9098: v_mov_b32_e32 v74, v55
  909c: s_mov_b64 s[60:61], exec
  90a0: s_waitcnt vmcnt(0)
  90a4: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  90ac: v_mov_b32_e32 v64, v55
  90b0: v_cmpx_eq_u32_e32 0, v76
  90b4: s_cbranch_execz 0x93                                 ; -> L_9304
  90b8: s_nop 0
  90bc: s_nop 0
  90c0: s_nop 0
  90c4: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  90d0: v_mov_b32_e32 v73, v52
  90d4: v_mov_b32_e32 v58, v55
  90d8: v_mov_b32_e32 v59, v54
  90dc: v_mov_b32_e32 v61, v53
  90e0: v_mov_b32_e32 v66, v53
  90e4: v_mov_b32_e32 v63, v53
  90e8: v_mov_b32_e32 v60, v53
  90ec: v_mov_b32_e32 v69, v54
  90f0: v_mov_b32_e32 v65, v54
  90f4: v_mov_b32_e32 v62, v54
  90f8: v_mov_b32_e32 v71, v55
  90fc: v_mov_b32_e32 v67, v55
  9100: v_mov_b32_e32 v64, v55
  9104: s_waitcnt vmcnt(0)
  9108: v_cmp_lg_f32_e32 vcc, 0, v76
  910c: v_cmp_lg_f32_e64 s[0:1], 0, v77
  9114: v_cmp_lg_f32_e64 s[2:3], 0, v78
  911c: s_or_b64 s[0:1], vcc, s[0:1]
  9120: s_or_b64 s[0:1], s[2:3], s[0:1]
  9124: s_and_saveexec_b64 s[2:3], s[0:1]
  9128: s_cbranch_execz 0x72                                 ; -> L_92f4
  912c: s_buffer_load_dword s16, s[48:51], null
  9134: v_cmp_eq_u32_e32 vcc, -1, v56
  9138: s_xor_b64 s[0:1], vcc, -1
  913c: v_cmp_eq_u32_e32 vcc, 0, v6
  9140: s_or_b64 s[0:1], s[0:1], vcc
  9144: s_waitcnt lgkmcnt(0)
  9148: v_mul_legacy_f32_e32 v58, s16, v77
  914c: v_mul_legacy_f32_e32 v60, s16, v76
  9150: v_mul_legacy_f32_e32 v61, s16, v78
  9154: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  915c: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  9164: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  916c: v_fma_f32 v59, v59, v96, 1.0
  9174: v_rcp_f32_e32 v59, v59
  9178: v_mul_legacy_f32_e32 v70, v58, v59
  917c: v_mul_legacy_f32_e32 v73, v61, v59
  9180: v_mul_legacy_f32_e32 v68, v60, v59
  9184: v_mov_b32_e32 v58, v55
  9188: v_mov_b32_e32 v59, v54
  918c: v_mov_b32_e32 v61, v53
  9190: s_and_saveexec_b64 s[0:1], s[0:1]
  9194: v_cmp_eq_u32_e32 vcc, -1, v56
  9198: v_add_f32_e32 v59, v70, v54
  919c: v_add_f32_e32 v61, v73, v53
  91a0: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  91a8: v_rcp_f32_e32 v60, v58
  91ac: v_add_f32_e32 v58, v68, v55
  91b0: v_mul_legacy_f32_e32 v58, v58, v60
  91b4: v_mul_legacy_f32_e32 v59, v59, v60
  91b8: v_mul_legacy_f32_e32 v61, v61, v60
  91bc: s_mov_b64 exec, s[0:1]
  91c0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  91c8: v_cmp_eq_u32_e32 vcc, 0, v7
  91cc: v_mov_b32_e32 v64, v55
  91d0: v_mov_b32_e32 v62, v54
  91d4: v_mov_b32_e32 v60, v53
  91d8: s_xor_b64 s[0:1], s[0:1], -1
  91dc: s_or_b64 s[0:1], s[0:1], vcc
  91e0: s_and_saveexec_b64 s[0:1], s[0:1]
  91e4: v_cmp_eq_u32_e32 vcc, -1, v56
  91e8: v_add_f32_e32 v62, v68, v55
  91ec: v_add_f32_e32 v63, v70, v54
  91f0: v_add_f32_e32 v65, v73, v53
  91f4: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  91fc: v_rcp_f32_e32 v60, v60
  9200: v_mul_legacy_f32_e32 v64, v62, v60
  9204: v_mul_legacy_f32_e32 v62, v63, v60
  9208: v_mul_legacy_f32_e32 v60, v65, v60
  920c: s_mov_b64 exec, s[0:1]
  9210: v_cmp_eq_u32_e64 s[0:1], -1, v56
  9218: v_cmp_eq_u32_e32 vcc, 0, v8
  921c: v_mov_b32_e32 v67, v55
  9220: v_mov_b32_e32 v65, v54
  9224: v_mov_b32_e32 v63, v53
  9228: s_xor_b64 s[0:1], s[0:1], -1
  922c: s_or_b64 s[0:1], s[0:1], vcc
  9230: s_and_saveexec_b64 s[0:1], s[0:1]
  9234: v_cmp_eq_u32_e32 vcc, -1, v56
  9238: v_add_f32_e32 v65, v68, v55
  923c: v_add_f32_e32 v66, v70, v54
  9240: v_add_f32_e32 v69, v73, v53
  9244: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  924c: v_rcp_f32_e32 v63, v63
  9250: v_mul_legacy_f32_e32 v67, v65, v63
  9254: v_mul_legacy_f32_e32 v65, v66, v63
  9258: v_mul_legacy_f32_e32 v63, v69, v63
  925c: s_mov_b64 exec, s[0:1]
  9260: v_cmp_eq_u32_e64 s[0:1], -1, v56
  9268: v_cmp_eq_u32_e32 vcc, 0, v9
  926c: v_mov_b32_e32 v71, v55
  9270: v_mov_b32_e32 v69, v54
  9274: v_mov_b32_e32 v66, v53
  9278: s_xor_b64 s[0:1], s[0:1], -1
  927c: s_or_b64 s[0:1], s[0:1], vcc
  9280: s_and_saveexec_b64 s[0:1], s[0:1]
  9284: v_cmp_eq_u32_e32 vcc, -1, v56
  9288: v_add_f32_e32 v69, v70, v54
  928c: v_add_f32_e32 v68, v68, v55
  9290: v_add_f32_e32 v70, v73, v53
  9294: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  929c: v_rcp_f32_e32 v66, v66
  92a0: v_mul_legacy_f32_e32 v71, v68, v66
  92a4: v_mul_legacy_f32_e32 v69, v69, v66
  92a8: v_mul_legacy_f32_e32 v66, v70, v66
  92ac: s_mov_b64 exec, s[0:1]
  92b0: v_cmp_eq_u32_e32 vcc, -1, v56
  92b4: v_mov_b32_e32 v73, v52
  92b8: s_xor_b64 s[0:1], vcc, -1
  92bc: s_and_saveexec_b64 s[0:1], s[0:1]
  92c0: s_cbranch_execz 12                                   ; -> L_92f4
  92c4: s_load_dwordx8 s[16:23], s[72:73], 64
  92cc: s_waitcnt lgkmcnt(0)
  92d0: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  92dc: s_waitcnt vmcnt(0)
  92e0: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  92e8: v_cmp_le_f32_e32 vcc, 0, v68
  92ec: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_92f4:
  92f4: s_mov_b64 exec, s[2:3]
  92f8: v_mov_b32_e32 v68, v61
  92fc: v_mov_b32_e32 v70, v59
  9300: v_mov_b32_e32 v74, v58
L_9304:
  9304: s_mov_b64 exec, s[44:45]
L_9308:
  9308: s_andn2_b64 exec, s[42:43], exec
  930c: s_cbranch_execz 0x32a                                ; -> L_9fb8
  9310: v_cvt_f32_i32_e32 v58, v57
  9314: v_cvt_f32_i32_e32 v59, v72
  9318: v_cmp_le_f32_e32 vcc, s92, v58
  931c: v_cmp_le_f32_e64 s[0:1], s93, v59
  9324: s_or_b64 s[0:1], vcc, s[0:1]
  9328: s_and_saveexec_b64 s[44:45], s[0:1]
  932c: s_cbranch_execz 0xda                                 ; -> L_9698
  9330: v_add_nc_u32_e32 v75, -1, v11
  9334: v_mov_b32_e32 v73, v52
  9338: v_mov_b32_e32 v58, v55
  933c: v_mov_b32_e32 v59, v54
  9340: v_mov_b32_e32 v61, v53
  9344: v_or_b32_e32 v76, v75, v10
  9348: v_mov_b32_e32 v66, v53
  934c: v_mov_b32_e32 v63, v53
  9350: v_mov_b32_e32 v60, v53
  9354: v_mov_b32_e32 v68, v53
  9358: v_mov_b32_e32 v69, v54
  935c: v_mov_b32_e32 v65, v54
  9360: v_mov_b32_e32 v62, v54
  9364: v_mov_b32_e32 v70, v54
  9368: v_mov_b32_e32 v71, v55
  936c: v_mov_b32_e32 v67, v55
  9370: v_mov_b32_e32 v64, v55
  9374: v_mov_b32_e32 v74, v55
  9378: s_mov_b64 s[46:47], exec
  937c: v_cmpx_lt_i32_e32 -1, v76
  9380: s_cbranch_execz 0xc4                                 ; -> L_9694
  9384: v_cvt_f32_i32_e32 v58, v10
  9388: v_cvt_f32_i32_e32 v59, v75
  938c: v_mov_b32_e32 v73, v52
  9390: v_mov_b32_e32 v61, v53
  9394: v_mov_b32_e32 v66, v53
  9398: v_cmp_gt_f32_e32 vcc, s92, v58
  939c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  93a4: v_mov_b32_e32 v58, v55
  93a8: v_mov_b32_e32 v59, v54
  93ac: v_mov_b32_e32 v63, v53
  93b0: v_mov_b32_e32 v60, v53
  93b4: v_mov_b32_e32 v68, v53
  93b8: v_mov_b32_e32 v69, v54
  93bc: v_mov_b32_e32 v65, v54
  93c0: v_mov_b32_e32 v62, v54
  93c4: v_mov_b32_e32 v70, v54
  93c8: v_mov_b32_e32 v71, v55
  93cc: v_mov_b32_e32 v67, v55
  93d0: v_mov_b32_e32 v64, v55
  93d4: v_mov_b32_e32 v74, v55
  93d8: s_and_b64 s[0:1], vcc, s[0:1]
  93dc: s_and_saveexec_b64 s[60:61], s[0:1]
  93e0: s_cbranch_execz 0xac                                 ; -> L_9694
  93e4: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  93f0: v_mov_b32_e32 v73, v52
  93f4: v_mov_b32_e32 v58, v55
  93f8: v_mov_b32_e32 v59, v54
  93fc: v_mov_b32_e32 v61, v53
  9400: v_mov_b32_e32 v66, v53
  9404: v_mov_b32_e32 v63, v53
  9408: v_mov_b32_e32 v60, v53
  940c: v_mov_b32_e32 v68, v53
  9410: v_mov_b32_e32 v69, v54
  9414: v_mov_b32_e32 v65, v54
  9418: v_mov_b32_e32 v62, v54
  941c: v_mov_b32_e32 v70, v54
  9420: v_mov_b32_e32 v71, v55
  9424: v_mov_b32_e32 v67, v55
  9428: v_mov_b32_e32 v74, v55
  942c: s_mov_b64 s[74:75], exec
  9430: s_waitcnt vmcnt(0)
  9434: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  943c: v_mov_b32_e32 v64, v55
  9440: v_cmpx_eq_u32_e32 0, v76
  9444: s_cbranch_execz 0x93                                 ; -> L_9694
  9448: s_nop 0
  944c: s_nop 0
  9450: s_nop 0
  9454: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  9460: v_mov_b32_e32 v73, v52
  9464: v_mov_b32_e32 v58, v55
  9468: v_mov_b32_e32 v59, v54
  946c: v_mov_b32_e32 v61, v53
  9470: v_mov_b32_e32 v66, v53
  9474: v_mov_b32_e32 v63, v53
  9478: v_mov_b32_e32 v60, v53
  947c: v_mov_b32_e32 v69, v54
  9480: v_mov_b32_e32 v65, v54
  9484: v_mov_b32_e32 v62, v54
  9488: v_mov_b32_e32 v71, v55
  948c: v_mov_b32_e32 v67, v55
  9490: v_mov_b32_e32 v64, v55
  9494: s_waitcnt vmcnt(0)
  9498: v_cmp_lg_f32_e32 vcc, 0, v76
  949c: v_cmp_lg_f32_e64 s[0:1], 0, v77
  94a4: v_cmp_lg_f32_e64 s[2:3], 0, v78
  94ac: s_or_b64 s[0:1], vcc, s[0:1]
  94b0: s_or_b64 s[0:1], s[2:3], s[0:1]
  94b4: s_and_saveexec_b64 s[2:3], s[0:1]
  94b8: s_cbranch_execz 0x72                                 ; -> L_9684
  94bc: s_buffer_load_dword s16, s[48:51], null
  94c4: v_cmp_eq_u32_e32 vcc, -1, v56
  94c8: s_xor_b64 s[0:1], vcc, -1
  94cc: v_cmp_eq_u32_e32 vcc, 0, v6
  94d0: s_or_b64 s[0:1], s[0:1], vcc
  94d4: s_waitcnt lgkmcnt(0)
  94d8: v_mul_legacy_f32_e32 v58, s16, v77
  94dc: v_mul_legacy_f32_e32 v60, s16, v76
  94e0: v_mul_legacy_f32_e32 v61, s16, v78
  94e4: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  94ec: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  94f4: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  94fc: v_fma_f32 v59, v59, v96, 1.0
  9504: v_rcp_f32_e32 v59, v59
  9508: v_mul_legacy_f32_e32 v70, v58, v59
  950c: v_mul_legacy_f32_e32 v73, v61, v59
  9510: v_mul_legacy_f32_e32 v68, v60, v59
  9514: v_mov_b32_e32 v58, v55
  9518: v_mov_b32_e32 v59, v54
  951c: v_mov_b32_e32 v61, v53
  9520: s_and_saveexec_b64 s[0:1], s[0:1]
  9524: v_cmp_eq_u32_e32 vcc, -1, v56
  9528: v_add_f32_e32 v59, v70, v54
  952c: v_add_f32_e32 v61, v73, v53
  9530: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  9538: v_rcp_f32_e32 v60, v58
  953c: v_add_f32_e32 v58, v68, v55
  9540: v_mul_legacy_f32_e32 v58, v58, v60
  9544: v_mul_legacy_f32_e32 v59, v59, v60
  9548: v_mul_legacy_f32_e32 v61, v61, v60
  954c: s_mov_b64 exec, s[0:1]
  9550: v_cmp_eq_u32_e64 s[0:1], -1, v56
  9558: v_cmp_eq_u32_e32 vcc, 0, v7
  955c: v_mov_b32_e32 v64, v55
  9560: v_mov_b32_e32 v62, v54
  9564: v_mov_b32_e32 v60, v53
  9568: s_xor_b64 s[0:1], s[0:1], -1
  956c: s_or_b64 s[0:1], s[0:1], vcc
  9570: s_and_saveexec_b64 s[0:1], s[0:1]
  9574: v_cmp_eq_u32_e32 vcc, -1, v56
  9578: v_add_f32_e32 v62, v68, v55
  957c: v_add_f32_e32 v63, v70, v54
  9580: v_add_f32_e32 v65, v73, v53
  9584: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  958c: v_rcp_f32_e32 v60, v60
  9590: v_mul_legacy_f32_e32 v64, v62, v60
  9594: v_mul_legacy_f32_e32 v62, v63, v60
  9598: v_mul_legacy_f32_e32 v60, v65, v60
  959c: s_mov_b64 exec, s[0:1]
  95a0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  95a8: v_cmp_eq_u32_e32 vcc, 0, v8
  95ac: v_mov_b32_e32 v67, v55
  95b0: v_mov_b32_e32 v65, v54
  95b4: v_mov_b32_e32 v63, v53
  95b8: s_xor_b64 s[0:1], s[0:1], -1
  95bc: s_or_b64 s[0:1], s[0:1], vcc
  95c0: s_and_saveexec_b64 s[0:1], s[0:1]
  95c4: v_cmp_eq_u32_e32 vcc, -1, v56
  95c8: v_add_f32_e32 v65, v68, v55
  95cc: v_add_f32_e32 v66, v70, v54
  95d0: v_add_f32_e32 v69, v73, v53
  95d4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  95dc: v_rcp_f32_e32 v63, v63
  95e0: v_mul_legacy_f32_e32 v67, v65, v63
  95e4: v_mul_legacy_f32_e32 v65, v66, v63
  95e8: v_mul_legacy_f32_e32 v63, v69, v63
  95ec: s_mov_b64 exec, s[0:1]
  95f0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  95f8: v_cmp_eq_u32_e32 vcc, 0, v9
  95fc: v_mov_b32_e32 v71, v55
  9600: v_mov_b32_e32 v69, v54
  9604: v_mov_b32_e32 v66, v53
  9608: s_xor_b64 s[0:1], s[0:1], -1
  960c: s_or_b64 s[0:1], s[0:1], vcc
  9610: s_and_saveexec_b64 s[0:1], s[0:1]
  9614: v_cmp_eq_u32_e32 vcc, -1, v56
  9618: v_add_f32_e32 v69, v70, v54
  961c: v_add_f32_e32 v68, v68, v55
  9620: v_add_f32_e32 v70, v73, v53
  9624: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  962c: v_rcp_f32_e32 v66, v66
  9630: v_mul_legacy_f32_e32 v71, v68, v66
  9634: v_mul_legacy_f32_e32 v69, v69, v66
  9638: v_mul_legacy_f32_e32 v66, v70, v66
  963c: s_mov_b64 exec, s[0:1]
  9640: v_cmp_eq_u32_e32 vcc, -1, v56
  9644: v_mov_b32_e32 v73, v52
  9648: s_xor_b64 s[0:1], vcc, -1
  964c: s_and_saveexec_b64 s[0:1], s[0:1]
  9650: s_cbranch_execz 12                                   ; -> L_9684
  9654: s_load_dwordx8 s[16:23], s[72:73], 64
  965c: s_waitcnt lgkmcnt(0)
  9660: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  966c: s_waitcnt vmcnt(0)
  9670: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  9678: v_cmp_le_f32_e32 vcc, 0, v68
  967c: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_9684:
  9684: s_mov_b64 exec, s[2:3]
  9688: v_mov_b32_e32 v68, v61
  968c: v_mov_b32_e32 v70, v59
  9690: v_mov_b32_e32 v74, v58
L_9694:
  9694: s_mov_b64 exec, s[46:47]
L_9698:
  9698: s_andn2_b64 exec, s[44:45], exec
  969c: s_cbranch_execz 0x246                                ; -> L_9fb8
  96a0: image_load v58, [v57,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  96ac: s_mov_b64 s[46:47], exec
  96b0: s_waitcnt vmcnt(0)
  96b4: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  96bc: v_cmpx_eq_u32_e32 0, v58
  96c0: s_cbranch_execz 0x162                                ; -> L_9c4c
  96c4: s_nop 0
  96c8: s_nop 0
  96cc: s_nop 0
  96d0: image_load v[58:60], [v57,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  96dc: s_waitcnt vmcnt(0)
  96e0: v_cmp_lg_f32_e32 vcc, 0, v58
  96e4: v_cmp_lg_f32_e64 s[0:1], 0, v59
  96ec: v_cmp_lg_f32_e64 s[2:3], 0, v60
  96f4: s_or_b64 s[0:1], vcc, s[0:1]
  96f8: s_or_b64 s[0:1], s[2:3], s[0:1]
  96fc: s_and_saveexec_b64 s[60:61], s[0:1]
  9700: s_cbranch_execz 0x76                                 ; -> L_98dc
  9704: s_buffer_load_dword s2, s[48:51], null
  970c: v_cmp_eq_u32_e32 vcc, -1, v56
  9710: v_mov_b32_e32 v74, v55
  9714: v_mov_b32_e32 v70, v54
  9718: v_mov_b32_e32 v68, v53
  971c: s_xor_b64 s[0:1], vcc, -1
  9720: v_cmp_eq_u32_e32 vcc, 0, v6
  9724: s_or_b64 s[0:1], s[0:1], vcc
  9728: s_waitcnt lgkmcnt(0)
  972c: v_mul_legacy_f32_e32 v59, s2, v59
  9730: v_mul_legacy_f32_e32 v58, s2, v58
  9734: v_mul_legacy_f32_e32 v60, s2, v60
  9738: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  9740: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  9748: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  9750: v_fma_f32 v61, v61, v96, 1.0
  9758: v_rcp_f32_e32 v61, v61
  975c: v_mul_legacy_f32_e32 v73, v58, v61
  9760: v_mul_legacy_f32_e32 v75, v59, v61
  9764: v_mul_legacy_f32_e32 v76, v60, v61
  9768: s_and_saveexec_b64 s[0:1], s[0:1]
  976c: v_cmp_eq_u32_e32 vcc, -1, v56
  9770: v_add_f32_e32 v59, v73, v55
  9774: v_add_f32_e32 v60, v75, v54
  9778: v_add_f32_e32 v61, v76, v53
  977c: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  9784: v_rcp_f32_e32 v58, v58
  9788: v_mul_legacy_f32_e32 v74, v59, v58
  978c: v_mul_legacy_f32_e32 v70, v60, v58
  9790: v_mul_legacy_f32_e32 v68, v61, v58
  9794: s_mov_b64 exec, s[0:1]
  9798: v_cmp_eq_u32_e64 s[0:1], -1, v56
  97a0: v_cmp_eq_u32_e32 vcc, 0, v7
  97a4: v_mov_b32_e32 v61, v68
  97a8: v_mov_b32_e32 v59, v70
  97ac: v_mov_b32_e32 v58, v74
  97b0: v_mov_b32_e32 v64, v55
  97b4: v_mov_b32_e32 v62, v54
  97b8: v_mov_b32_e32 v60, v53
  97bc: s_xor_b64 s[0:1], s[0:1], -1
  97c0: s_or_b64 s[0:1], s[0:1], vcc
  97c4: s_and_saveexec_b64 s[0:1], s[0:1]
  97c8: v_cmp_eq_u32_e32 vcc, -1, v56
  97cc: v_add_f32_e32 v62, v73, v55
  97d0: v_add_f32_e32 v63, v75, v54
  97d4: v_add_f32_e32 v65, v76, v53
  97d8: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  97e0: v_rcp_f32_e32 v60, v60
  97e4: v_mul_legacy_f32_e32 v64, v62, v60
  97e8: v_mul_legacy_f32_e32 v62, v63, v60
  97ec: v_mul_legacy_f32_e32 v60, v65, v60
  97f0: s_mov_b64 exec, s[0:1]
  97f4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  97fc: v_cmp_eq_u32_e32 vcc, 0, v8
  9800: v_mov_b32_e32 v67, v55
  9804: v_mov_b32_e32 v65, v54
  9808: v_mov_b32_e32 v63, v53
  980c: s_xor_b64 s[0:1], s[0:1], -1
  9810: s_or_b64 s[0:1], s[0:1], vcc
  9814: s_and_saveexec_b64 s[0:1], s[0:1]
  9818: v_cmp_eq_u32_e32 vcc, -1, v56
  981c: v_add_f32_e32 v65, v73, v55
  9820: v_add_f32_e32 v66, v75, v54
  9824: v_add_f32_e32 v69, v76, v53
  9828: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  9830: v_rcp_f32_e32 v63, v63
  9834: v_mul_legacy_f32_e32 v67, v65, v63
  9838: v_mul_legacy_f32_e32 v65, v66, v63
  983c: v_mul_legacy_f32_e32 v63, v69, v63
  9840: s_mov_b64 exec, s[0:1]
  9844: v_cmp_eq_u32_e64 s[0:1], -1, v56
  984c: v_cmp_eq_u32_e32 vcc, 0, v9
  9850: v_mov_b32_e32 v71, v55
  9854: v_mov_b32_e32 v69, v54
  9858: v_mov_b32_e32 v66, v53
  985c: s_xor_b64 s[0:1], s[0:1], -1
  9860: s_or_b64 s[0:1], s[0:1], vcc
  9864: s_and_saveexec_b64 s[0:1], s[0:1]
  9868: v_cmp_eq_u32_e32 vcc, -1, v56
  986c: v_add_f32_e32 v69, v73, v55
  9870: v_add_f32_e32 v73, v75, v54
  9874: v_add_f32_e32 v75, v76, v53
  9878: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  9880: v_rcp_f32_e32 v66, v66
  9884: v_mul_legacy_f32_e32 v71, v69, v66
  9888: v_mul_legacy_f32_e32 v69, v73, v66
  988c: v_mul_legacy_f32_e32 v66, v75, v66
  9890: s_mov_b64 exec, s[0:1]
  9894: v_cmp_eq_u32_e32 vcc, -1, v56
  9898: v_mov_b32_e32 v73, v52
  989c: s_xor_b64 s[0:1], vcc, -1
  98a0: s_and_saveexec_b64 s[0:1], s[0:1]
  98a4: s_cbranch_execz 12                                   ; -> L_98d8
  98a8: s_load_dwordx8 s[16:23], s[72:73], 64
  98b0: s_waitcnt lgkmcnt(0)
  98b4: image_load v72, [v57,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  98c0: s_waitcnt vmcnt(0)
  98c4: v_min_f32_e32 v73, 0x461c4000, v72                   ; 0x461c4000=10000f
  98cc: v_cmp_le_f32_e32 vcc, 0, v72
  98d0: v_cndmask_b32_e32 v73, 0x461c4000, v73, vcc          ; 0x461c4000=10000f
L_98d8:
  98d8: s_mov_b64 exec, s[0:1]
L_98dc:
  98dc: s_andn2_b64 exec, s[60:61], exec
  98e0: s_cbranch_execz 0xd9                                 ; -> L_9c48
  98e4: v_add_nc_u32_e32 v72, -1, v11
  98e8: v_mov_b32_e32 v73, v52
  98ec: v_mov_b32_e32 v58, v55
  98f0: v_mov_b32_e32 v59, v54
  98f4: v_mov_b32_e32 v61, v53
  98f8: v_or_b32_e32 v75, v72, v10
  98fc: v_mov_b32_e32 v66, v53
  9900: v_mov_b32_e32 v63, v53
  9904: v_mov_b32_e32 v60, v53
  9908: v_mov_b32_e32 v68, v53
  990c: v_mov_b32_e32 v69, v54
  9910: v_mov_b32_e32 v65, v54
  9914: v_mov_b32_e32 v62, v54
  9918: v_mov_b32_e32 v70, v54
  991c: v_mov_b32_e32 v71, v55
  9920: v_mov_b32_e32 v67, v55
  9924: v_mov_b32_e32 v64, v55
  9928: v_mov_b32_e32 v74, v55
  992c: s_mov_b64 s[74:75], exec
  9930: v_cmpx_lt_i32_e32 -1, v75
  9934: s_cbranch_execz 0xc4                                 ; -> L_9c48
  9938: v_cvt_f32_i32_e32 v58, v10
  993c: v_cvt_f32_i32_e32 v59, v72
  9940: v_mov_b32_e32 v73, v52
  9944: v_mov_b32_e32 v61, v53
  9948: v_mov_b32_e32 v66, v53
  994c: v_cmp_gt_f32_e32 vcc, s92, v58
  9950: v_cmp_gt_f32_e64 s[0:1], s93, v59
  9958: v_mov_b32_e32 v58, v55
  995c: v_mov_b32_e32 v59, v54
  9960: v_mov_b32_e32 v63, v53
  9964: v_mov_b32_e32 v60, v53
  9968: v_mov_b32_e32 v68, v53
  996c: v_mov_b32_e32 v69, v54
  9970: v_mov_b32_e32 v65, v54
  9974: v_mov_b32_e32 v62, v54
  9978: v_mov_b32_e32 v70, v54
  997c: v_mov_b32_e32 v71, v55
  9980: v_mov_b32_e32 v67, v55
  9984: v_mov_b32_e32 v64, v55
  9988: v_mov_b32_e32 v74, v55
  998c: s_and_b64 s[0:1], vcc, s[0:1]
  9990: s_and_saveexec_b64 s[76:77], s[0:1]
  9994: s_cbranch_execz 0xac                                 ; -> L_9c48
  9998: image_load v64, [v10,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  99a4: v_mov_b32_e32 v73, v52
  99a8: v_mov_b32_e32 v58, v55
  99ac: v_mov_b32_e32 v59, v54
  99b0: v_mov_b32_e32 v61, v53
  99b4: v_mov_b32_e32 v66, v53
  99b8: v_mov_b32_e32 v63, v53
  99bc: v_mov_b32_e32 v60, v53
  99c0: v_mov_b32_e32 v68, v53
  99c4: v_mov_b32_e32 v69, v54
  99c8: v_mov_b32_e32 v65, v54
  99cc: v_mov_b32_e32 v62, v54
  99d0: v_mov_b32_e32 v70, v54
  99d4: v_mov_b32_e32 v71, v55
  99d8: v_mov_b32_e32 v67, v55
  99dc: v_mov_b32_e32 v74, v55
  99e0: s_mov_b64 s[78:79], exec
  99e4: s_waitcnt vmcnt(0)
  99e8: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  99f0: v_mov_b32_e32 v64, v55
  99f4: v_cmpx_eq_u32_e32 0, v75
  99f8: s_cbranch_execz 0x93                                 ; -> L_9c48
  99fc: s_nop 0
  9a00: s_nop 0
  9a04: s_nop 0
  9a08: image_load v[74:76], [v10,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  9a14: v_mov_b32_e32 v73, v52
  9a18: v_mov_b32_e32 v58, v55
  9a1c: v_mov_b32_e32 v59, v54
  9a20: v_mov_b32_e32 v61, v53
  9a24: v_mov_b32_e32 v66, v53
  9a28: v_mov_b32_e32 v63, v53
  9a2c: v_mov_b32_e32 v60, v53
  9a30: v_mov_b32_e32 v69, v54
  9a34: v_mov_b32_e32 v65, v54
  9a38: v_mov_b32_e32 v62, v54
  9a3c: v_mov_b32_e32 v71, v55
  9a40: v_mov_b32_e32 v67, v55
  9a44: v_mov_b32_e32 v64, v55
  9a48: s_waitcnt vmcnt(0)
  9a4c: v_cmp_lg_f32_e32 vcc, 0, v74
  9a50: v_cmp_lg_f32_e64 s[0:1], 0, v75
  9a58: v_cmp_lg_f32_e64 s[2:3], 0, v76
  9a60: s_or_b64 s[0:1], vcc, s[0:1]
  9a64: s_or_b64 s[0:1], s[2:3], s[0:1]
  9a68: s_and_saveexec_b64 s[2:3], s[0:1]
  9a6c: s_cbranch_execz 0x72                                 ; -> L_9c38
  9a70: s_buffer_load_dword s16, s[48:51], null
  9a78: v_cmp_eq_u32_e32 vcc, -1, v56
  9a7c: s_xor_b64 s[0:1], vcc, -1
  9a80: v_cmp_eq_u32_e32 vcc, 0, v6
  9a84: s_or_b64 s[0:1], s[0:1], vcc
  9a88: s_waitcnt lgkmcnt(0)
  9a8c: v_mul_legacy_f32_e32 v58, s16, v75
  9a90: v_mul_legacy_f32_e32 v60, s16, v74
  9a94: v_mul_legacy_f32_e32 v61, s16, v76
  9a98: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  9aa0: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  9aa8: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  9ab0: v_fma_f32 v59, v59, v96, 1.0
  9ab8: v_rcp_f32_e32 v59, v59
  9abc: v_mul_legacy_f32_e32 v70, v58, v59
  9ac0: v_mul_legacy_f32_e32 v73, v61, v59
  9ac4: v_mul_legacy_f32_e32 v68, v60, v59
  9ac8: v_mov_b32_e32 v58, v55
  9acc: v_mov_b32_e32 v59, v54
  9ad0: v_mov_b32_e32 v61, v53
  9ad4: s_and_saveexec_b64 s[0:1], s[0:1]
  9ad8: v_cmp_eq_u32_e32 vcc, -1, v56
  9adc: v_add_f32_e32 v59, v70, v54
  9ae0: v_add_f32_e32 v61, v73, v53
  9ae4: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  9aec: v_rcp_f32_e32 v60, v58
  9af0: v_add_f32_e32 v58, v68, v55
  9af4: v_mul_legacy_f32_e32 v58, v58, v60
  9af8: v_mul_legacy_f32_e32 v59, v59, v60
  9afc: v_mul_legacy_f32_e32 v61, v61, v60
  9b00: s_mov_b64 exec, s[0:1]
  9b04: v_cmp_eq_u32_e64 s[0:1], -1, v56
  9b0c: v_cmp_eq_u32_e32 vcc, 0, v7
  9b10: v_mov_b32_e32 v64, v55
  9b14: v_mov_b32_e32 v62, v54
  9b18: v_mov_b32_e32 v60, v53
  9b1c: s_xor_b64 s[0:1], s[0:1], -1
  9b20: s_or_b64 s[0:1], s[0:1], vcc
  9b24: s_and_saveexec_b64 s[0:1], s[0:1]
  9b28: v_cmp_eq_u32_e32 vcc, -1, v56
  9b2c: v_add_f32_e32 v62, v68, v55
  9b30: v_add_f32_e32 v63, v70, v54
  9b34: v_add_f32_e32 v65, v73, v53
  9b38: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  9b40: v_rcp_f32_e32 v60, v60
  9b44: v_mul_legacy_f32_e32 v64, v62, v60
  9b48: v_mul_legacy_f32_e32 v62, v63, v60
  9b4c: v_mul_legacy_f32_e32 v60, v65, v60
  9b50: s_mov_b64 exec, s[0:1]
  9b54: v_cmp_eq_u32_e64 s[0:1], -1, v56
  9b5c: v_cmp_eq_u32_e32 vcc, 0, v8
  9b60: v_mov_b32_e32 v67, v55
  9b64: v_mov_b32_e32 v65, v54
  9b68: v_mov_b32_e32 v63, v53
  9b6c: s_xor_b64 s[0:1], s[0:1], -1
  9b70: s_or_b64 s[0:1], s[0:1], vcc
  9b74: s_and_saveexec_b64 s[0:1], s[0:1]
  9b78: v_cmp_eq_u32_e32 vcc, -1, v56
  9b7c: v_add_f32_e32 v65, v68, v55
  9b80: v_add_f32_e32 v66, v70, v54
  9b84: v_add_f32_e32 v69, v73, v53
  9b88: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  9b90: v_rcp_f32_e32 v63, v63
  9b94: v_mul_legacy_f32_e32 v67, v65, v63
  9b98: v_mul_legacy_f32_e32 v65, v66, v63
  9b9c: v_mul_legacy_f32_e32 v63, v69, v63
  9ba0: s_mov_b64 exec, s[0:1]
  9ba4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  9bac: v_cmp_eq_u32_e32 vcc, 0, v9
  9bb0: v_mov_b32_e32 v71, v55
  9bb4: v_mov_b32_e32 v69, v54
  9bb8: v_mov_b32_e32 v66, v53
  9bbc: s_xor_b64 s[0:1], s[0:1], -1
  9bc0: s_or_b64 s[0:1], s[0:1], vcc
  9bc4: s_and_saveexec_b64 s[0:1], s[0:1]
  9bc8: v_cmp_eq_u32_e32 vcc, -1, v56
  9bcc: v_add_f32_e32 v69, v70, v54
  9bd0: v_add_f32_e32 v68, v68, v55
  9bd4: v_add_f32_e32 v70, v73, v53
  9bd8: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  9be0: v_rcp_f32_e32 v66, v66
  9be4: v_mul_legacy_f32_e32 v71, v68, v66
  9be8: v_mul_legacy_f32_e32 v69, v69, v66
  9bec: v_mul_legacy_f32_e32 v66, v70, v66
  9bf0: s_mov_b64 exec, s[0:1]
  9bf4: v_cmp_eq_u32_e32 vcc, -1, v56
  9bf8: v_mov_b32_e32 v73, v52
  9bfc: s_xor_b64 s[0:1], vcc, -1
  9c00: s_and_saveexec_b64 s[0:1], s[0:1]
  9c04: s_cbranch_execz 12                                   ; -> L_9c38
  9c08: s_load_dwordx8 s[16:23], s[72:73], 64
  9c10: s_waitcnt lgkmcnt(0)
  9c14: image_load v68, [v10,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  9c20: s_waitcnt vmcnt(0)
  9c24: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  9c2c: v_cmp_le_f32_e32 vcc, 0, v68
  9c30: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_9c38:
  9c38: s_mov_b64 exec, s[2:3]
  9c3c: v_mov_b32_e32 v68, v61
  9c40: v_mov_b32_e32 v70, v59
  9c44: v_mov_b32_e32 v74, v58
L_9c48:
  9c48: s_mov_b64 exec, s[60:61]
L_9c4c:
  9c4c: s_andn2_b64 exec, s[46:47], exec
  9c50: s_cbranch_execz 0xd9                                 ; -> L_9fb8
  9c54: v_add_nc_u32_e32 v72, -1, v11
  9c58: v_mov_b32_e32 v73, v52
  9c5c: v_mov_b32_e32 v58, v55
  9c60: v_mov_b32_e32 v59, v54
  9c64: v_mov_b32_e32 v61, v53
  9c68: v_or_b32_e32 v75, v72, v10
  9c6c: v_mov_b32_e32 v66, v53
  9c70: v_mov_b32_e32 v63, v53
  9c74: v_mov_b32_e32 v60, v53
  9c78: v_mov_b32_e32 v68, v53
  9c7c: v_mov_b32_e32 v69, v54
  9c80: v_mov_b32_e32 v65, v54
  9c84: v_mov_b32_e32 v62, v54
  9c88: v_mov_b32_e32 v70, v54
  9c8c: v_mov_b32_e32 v71, v55
  9c90: v_mov_b32_e32 v67, v55
  9c94: v_mov_b32_e32 v64, v55
  9c98: v_mov_b32_e32 v74, v55
  9c9c: s_mov_b64 s[60:61], exec
  9ca0: v_cmpx_lt_i32_e32 -1, v75
  9ca4: s_cbranch_execz 0xc4                                 ; -> L_9fb8
  9ca8: v_cvt_f32_i32_e32 v58, v10
  9cac: v_cvt_f32_i32_e32 v59, v72
  9cb0: v_mov_b32_e32 v73, v52
  9cb4: v_mov_b32_e32 v61, v53
  9cb8: v_mov_b32_e32 v66, v53
  9cbc: v_cmp_gt_f32_e32 vcc, s92, v58
  9cc0: v_cmp_gt_f32_e64 s[0:1], s93, v59
  9cc8: v_mov_b32_e32 v58, v55
  9ccc: v_mov_b32_e32 v59, v54
  9cd0: v_mov_b32_e32 v63, v53
  9cd4: v_mov_b32_e32 v60, v53
  9cd8: v_mov_b32_e32 v68, v53
  9cdc: v_mov_b32_e32 v69, v54
  9ce0: v_mov_b32_e32 v65, v54
  9ce4: v_mov_b32_e32 v62, v54
  9ce8: v_mov_b32_e32 v70, v54
  9cec: v_mov_b32_e32 v71, v55
  9cf0: v_mov_b32_e32 v67, v55
  9cf4: v_mov_b32_e32 v64, v55
  9cf8: v_mov_b32_e32 v74, v55
  9cfc: s_and_b64 s[0:1], vcc, s[0:1]
  9d00: s_and_saveexec_b64 s[74:75], s[0:1]
  9d04: s_cbranch_execz 0xac                                 ; -> L_9fb8
  9d08: image_load v64, [v10,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  9d14: v_mov_b32_e32 v73, v52
  9d18: v_mov_b32_e32 v58, v55
  9d1c: v_mov_b32_e32 v59, v54
  9d20: v_mov_b32_e32 v61, v53
  9d24: v_mov_b32_e32 v66, v53
  9d28: v_mov_b32_e32 v63, v53
  9d2c: v_mov_b32_e32 v60, v53
  9d30: v_mov_b32_e32 v68, v53
  9d34: v_mov_b32_e32 v69, v54
  9d38: v_mov_b32_e32 v65, v54
  9d3c: v_mov_b32_e32 v62, v54
  9d40: v_mov_b32_e32 v70, v54
  9d44: v_mov_b32_e32 v71, v55
  9d48: v_mov_b32_e32 v67, v55
  9d4c: v_mov_b32_e32 v74, v55
  9d50: s_mov_b64 s[76:77], exec
  9d54: s_waitcnt vmcnt(0)
  9d58: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  9d60: v_mov_b32_e32 v64, v55
  9d64: v_cmpx_eq_u32_e32 0, v75
  9d68: s_cbranch_execz 0x93                                 ; -> L_9fb8
  9d6c: s_nop 0
  9d70: s_nop 0
  9d74: s_nop 0
  9d78: image_load v[74:76], [v10,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  9d84: v_mov_b32_e32 v73, v52
  9d88: v_mov_b32_e32 v58, v55
  9d8c: v_mov_b32_e32 v59, v54
  9d90: v_mov_b32_e32 v61, v53
  9d94: v_mov_b32_e32 v66, v53
  9d98: v_mov_b32_e32 v63, v53
  9d9c: v_mov_b32_e32 v60, v53
  9da0: v_mov_b32_e32 v69, v54
  9da4: v_mov_b32_e32 v65, v54
  9da8: v_mov_b32_e32 v62, v54
  9dac: v_mov_b32_e32 v71, v55
  9db0: v_mov_b32_e32 v67, v55
  9db4: v_mov_b32_e32 v64, v55
  9db8: s_waitcnt vmcnt(0)
  9dbc: v_cmp_lg_f32_e32 vcc, 0, v74
  9dc0: v_cmp_lg_f32_e64 s[0:1], 0, v75
  9dc8: v_cmp_lg_f32_e64 s[2:3], 0, v76
  9dd0: s_or_b64 s[0:1], vcc, s[0:1]
  9dd4: s_or_b64 s[0:1], s[2:3], s[0:1]
  9dd8: s_and_saveexec_b64 s[2:3], s[0:1]
  9ddc: s_cbranch_execz 0x72                                 ; -> L_9fa8
  9de0: s_buffer_load_dword s16, s[48:51], null
  9de8: v_cmp_eq_u32_e32 vcc, -1, v56
  9dec: s_xor_b64 s[0:1], vcc, -1
  9df0: v_cmp_eq_u32_e32 vcc, 0, v6
  9df4: s_or_b64 s[0:1], s[0:1], vcc
  9df8: s_waitcnt lgkmcnt(0)
  9dfc: v_mul_legacy_f32_e32 v58, s16, v75
  9e00: v_mul_legacy_f32_e32 v60, s16, v74
  9e04: v_mul_legacy_f32_e32 v61, s16, v76
  9e08: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  9e10: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  9e18: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  9e20: v_fma_f32 v59, v59, v96, 1.0
  9e28: v_rcp_f32_e32 v59, v59
  9e2c: v_mul_legacy_f32_e32 v70, v58, v59
  9e30: v_mul_legacy_f32_e32 v73, v61, v59
  9e34: v_mul_legacy_f32_e32 v68, v60, v59
  9e38: v_mov_b32_e32 v58, v55
  9e3c: v_mov_b32_e32 v59, v54
  9e40: v_mov_b32_e32 v61, v53
  9e44: s_and_saveexec_b64 s[0:1], s[0:1]
  9e48: v_cmp_eq_u32_e32 vcc, -1, v56
  9e4c: v_add_f32_e32 v59, v70, v54
  9e50: v_add_f32_e32 v61, v73, v53
  9e54: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  9e5c: v_rcp_f32_e32 v60, v58
  9e60: v_add_f32_e32 v58, v68, v55
  9e64: v_mul_legacy_f32_e32 v58, v58, v60
  9e68: v_mul_legacy_f32_e32 v59, v59, v60
  9e6c: v_mul_legacy_f32_e32 v61, v61, v60
  9e70: s_mov_b64 exec, s[0:1]
  9e74: v_cmp_eq_u32_e64 s[0:1], -1, v56
  9e7c: v_cmp_eq_u32_e32 vcc, 0, v7
  9e80: v_mov_b32_e32 v64, v55
  9e84: v_mov_b32_e32 v62, v54
  9e88: v_mov_b32_e32 v60, v53
  9e8c: s_xor_b64 s[0:1], s[0:1], -1
  9e90: s_or_b64 s[0:1], s[0:1], vcc
  9e94: s_and_saveexec_b64 s[0:1], s[0:1]
  9e98: v_cmp_eq_u32_e32 vcc, -1, v56
  9e9c: v_add_f32_e32 v62, v68, v55
  9ea0: v_add_f32_e32 v63, v70, v54
  9ea4: v_add_f32_e32 v65, v73, v53
  9ea8: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  9eb0: v_rcp_f32_e32 v60, v60
  9eb4: v_mul_legacy_f32_e32 v64, v62, v60
  9eb8: v_mul_legacy_f32_e32 v62, v63, v60
  9ebc: v_mul_legacy_f32_e32 v60, v65, v60
  9ec0: s_mov_b64 exec, s[0:1]
  9ec4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  9ecc: v_cmp_eq_u32_e32 vcc, 0, v8
  9ed0: v_mov_b32_e32 v67, v55
  9ed4: v_mov_b32_e32 v65, v54
  9ed8: v_mov_b32_e32 v63, v53
  9edc: s_xor_b64 s[0:1], s[0:1], -1
  9ee0: s_or_b64 s[0:1], s[0:1], vcc
  9ee4: s_and_saveexec_b64 s[0:1], s[0:1]
  9ee8: v_cmp_eq_u32_e32 vcc, -1, v56
  9eec: v_add_f32_e32 v65, v68, v55
  9ef0: v_add_f32_e32 v66, v70, v54
  9ef4: v_add_f32_e32 v69, v73, v53
  9ef8: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  9f00: v_rcp_f32_e32 v63, v63
  9f04: v_mul_legacy_f32_e32 v67, v65, v63
  9f08: v_mul_legacy_f32_e32 v65, v66, v63
  9f0c: v_mul_legacy_f32_e32 v63, v69, v63
  9f10: s_mov_b64 exec, s[0:1]
  9f14: v_cmp_eq_u32_e64 s[0:1], -1, v56
  9f1c: v_cmp_eq_u32_e32 vcc, 0, v9
  9f20: v_mov_b32_e32 v71, v55
  9f24: v_mov_b32_e32 v69, v54
  9f28: v_mov_b32_e32 v66, v53
  9f2c: s_xor_b64 s[0:1], s[0:1], -1
  9f30: s_or_b64 s[0:1], s[0:1], vcc
  9f34: s_and_saveexec_b64 s[0:1], s[0:1]
  9f38: v_cmp_eq_u32_e32 vcc, -1, v56
  9f3c: v_add_f32_e32 v69, v70, v54
  9f40: v_add_f32_e32 v68, v68, v55
  9f44: v_add_f32_e32 v70, v73, v53
  9f48: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  9f50: v_rcp_f32_e32 v66, v66
  9f54: v_mul_legacy_f32_e32 v71, v68, v66
  9f58: v_mul_legacy_f32_e32 v69, v69, v66
  9f5c: v_mul_legacy_f32_e32 v66, v70, v66
  9f60: s_mov_b64 exec, s[0:1]
  9f64: v_cmp_eq_u32_e32 vcc, -1, v56
  9f68: v_mov_b32_e32 v73, v52
  9f6c: s_xor_b64 s[0:1], vcc, -1
  9f70: s_and_saveexec_b64 s[0:1], s[0:1]
  9f74: s_cbranch_execz 12                                   ; -> L_9fa8
  9f78: s_load_dwordx8 s[16:23], s[72:73], 64
  9f80: s_waitcnt lgkmcnt(0)
  9f84: image_load v68, [v10,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  9f90: s_waitcnt vmcnt(0)
  9f94: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  9f9c: v_cmp_le_f32_e32 vcc, 0, v68
  9fa0: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_9fa8:
  9fa8: s_mov_b64 exec, s[2:3]
  9fac: v_mov_b32_e32 v68, v61
  9fb0: v_mov_b32_e32 v70, v59
  9fb4: v_mov_b32_e32 v74, v58
L_9fb8:
  9fb8: s_mov_b64 exec, s[42:43]
L_9fbc:
  9fbc: s_andn2_b64 exec, s[40:41], exec
  9fc0: s_cbranch_execz 0xcb5                                ; -> L_d298
  9fc4: v_cvt_f32_i32_e32 v58, v75
  9fc8: v_cvt_f32_i32_e32 v59, v72
  9fcc: v_cmp_le_f32_e32 vcc, s92, v58
  9fd0: v_cmp_le_f32_e64 s[0:1], s93, v59
  9fd8: s_or_b64 s[0:1], vcc, s[0:1]
  9fdc: s_and_saveexec_b64 s[42:43], s[0:1]
  9fe0: s_cbranch_execz 0x40b                                ; -> L_b010
  9fe4: v_or_b32_e32 v58, v72, v57
  9fe8: s_mov_b64 s[44:45], exec
  9fec: v_cmpx_gt_i32_e32 0, v58
  9ff0: s_cbranch_execz 0xda                                 ; -> L_a35c
  9ff4: v_add_nc_u32_e32 v75, -1, v11
  9ff8: v_mov_b32_e32 v73, v52
  9ffc: v_mov_b32_e32 v58, v55
  a000: v_mov_b32_e32 v59, v54
  a004: v_mov_b32_e32 v61, v53
  a008: v_or_b32_e32 v76, v75, v10
  a00c: v_mov_b32_e32 v66, v53
  a010: v_mov_b32_e32 v63, v53
  a014: v_mov_b32_e32 v60, v53
  a018: v_mov_b32_e32 v68, v53
  a01c: v_mov_b32_e32 v69, v54
  a020: v_mov_b32_e32 v65, v54
  a024: v_mov_b32_e32 v62, v54
  a028: v_mov_b32_e32 v70, v54
  a02c: v_mov_b32_e32 v71, v55
  a030: v_mov_b32_e32 v67, v55
  a034: v_mov_b32_e32 v64, v55
  a038: v_mov_b32_e32 v74, v55
  a03c: s_mov_b64 s[46:47], exec
  a040: v_cmpx_lt_i32_e32 -1, v76
  a044: s_cbranch_execz 0xc4                                 ; -> L_a358
  a048: v_cvt_f32_i32_e32 v58, v10
  a04c: v_cvt_f32_i32_e32 v59, v75
  a050: v_mov_b32_e32 v73, v52
  a054: v_mov_b32_e32 v61, v53
  a058: v_mov_b32_e32 v66, v53
  a05c: v_cmp_gt_f32_e32 vcc, s92, v58
  a060: v_cmp_gt_f32_e64 s[0:1], s93, v59
  a068: v_mov_b32_e32 v58, v55
  a06c: v_mov_b32_e32 v59, v54
  a070: v_mov_b32_e32 v63, v53
  a074: v_mov_b32_e32 v60, v53
  a078: v_mov_b32_e32 v68, v53
  a07c: v_mov_b32_e32 v69, v54
  a080: v_mov_b32_e32 v65, v54
  a084: v_mov_b32_e32 v62, v54
  a088: v_mov_b32_e32 v70, v54
  a08c: v_mov_b32_e32 v71, v55
  a090: v_mov_b32_e32 v67, v55
  a094: v_mov_b32_e32 v64, v55
  a098: v_mov_b32_e32 v74, v55
  a09c: s_and_b64 s[0:1], vcc, s[0:1]
  a0a0: s_and_saveexec_b64 s[60:61], s[0:1]
  a0a4: s_cbranch_execz 0xac                                 ; -> L_a358
  a0a8: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  a0b4: v_mov_b32_e32 v73, v52
  a0b8: v_mov_b32_e32 v58, v55
  a0bc: v_mov_b32_e32 v59, v54
  a0c0: v_mov_b32_e32 v61, v53
  a0c4: v_mov_b32_e32 v66, v53
  a0c8: v_mov_b32_e32 v63, v53
  a0cc: v_mov_b32_e32 v60, v53
  a0d0: v_mov_b32_e32 v68, v53
  a0d4: v_mov_b32_e32 v69, v54
  a0d8: v_mov_b32_e32 v65, v54
  a0dc: v_mov_b32_e32 v62, v54
  a0e0: v_mov_b32_e32 v70, v54
  a0e4: v_mov_b32_e32 v71, v55
  a0e8: v_mov_b32_e32 v67, v55
  a0ec: v_mov_b32_e32 v74, v55
  a0f0: s_mov_b64 s[74:75], exec
  a0f4: s_waitcnt vmcnt(0)
  a0f8: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  a100: v_mov_b32_e32 v64, v55
  a104: v_cmpx_eq_u32_e32 0, v76
  a108: s_cbranch_execz 0x93                                 ; -> L_a358
  a10c: s_nop 0
  a110: s_nop 0
  a114: s_nop 0
  a118: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  a124: v_mov_b32_e32 v73, v52
  a128: v_mov_b32_e32 v58, v55
  a12c: v_mov_b32_e32 v59, v54
  a130: v_mov_b32_e32 v61, v53
  a134: v_mov_b32_e32 v66, v53
  a138: v_mov_b32_e32 v63, v53
  a13c: v_mov_b32_e32 v60, v53
  a140: v_mov_b32_e32 v69, v54
  a144: v_mov_b32_e32 v65, v54
  a148: v_mov_b32_e32 v62, v54
  a14c: v_mov_b32_e32 v71, v55
  a150: v_mov_b32_e32 v67, v55
  a154: v_mov_b32_e32 v64, v55
  a158: s_waitcnt vmcnt(0)
  a15c: v_cmp_lg_f32_e32 vcc, 0, v76
  a160: v_cmp_lg_f32_e64 s[0:1], 0, v77
  a168: v_cmp_lg_f32_e64 s[2:3], 0, v78
  a170: s_or_b64 s[0:1], vcc, s[0:1]
  a174: s_or_b64 s[0:1], s[2:3], s[0:1]
  a178: s_and_saveexec_b64 s[2:3], s[0:1]
  a17c: s_cbranch_execz 0x72                                 ; -> L_a348
  a180: s_buffer_load_dword s16, s[48:51], null
  a188: v_cmp_eq_u32_e32 vcc, -1, v56
  a18c: s_xor_b64 s[0:1], vcc, -1
  a190: v_cmp_eq_u32_e32 vcc, 0, v6
  a194: s_or_b64 s[0:1], s[0:1], vcc
  a198: s_waitcnt lgkmcnt(0)
  a19c: v_mul_legacy_f32_e32 v58, s16, v77
  a1a0: v_mul_legacy_f32_e32 v60, s16, v76
  a1a4: v_mul_legacy_f32_e32 v61, s16, v78
  a1a8: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  a1b0: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  a1b8: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  a1c0: v_fma_f32 v59, v59, v96, 1.0
  a1c8: v_rcp_f32_e32 v59, v59
  a1cc: v_mul_legacy_f32_e32 v70, v58, v59
  a1d0: v_mul_legacy_f32_e32 v73, v61, v59
  a1d4: v_mul_legacy_f32_e32 v68, v60, v59
  a1d8: v_mov_b32_e32 v58, v55
  a1dc: v_mov_b32_e32 v59, v54
  a1e0: v_mov_b32_e32 v61, v53
  a1e4: s_and_saveexec_b64 s[0:1], s[0:1]
  a1e8: v_cmp_eq_u32_e32 vcc, -1, v56
  a1ec: v_add_f32_e32 v59, v70, v54
  a1f0: v_add_f32_e32 v61, v73, v53
  a1f4: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  a1fc: v_rcp_f32_e32 v60, v58
  a200: v_add_f32_e32 v58, v68, v55
  a204: v_mul_legacy_f32_e32 v58, v58, v60
  a208: v_mul_legacy_f32_e32 v59, v59, v60
  a20c: v_mul_legacy_f32_e32 v61, v61, v60
  a210: s_mov_b64 exec, s[0:1]
  a214: v_cmp_eq_u32_e64 s[0:1], -1, v56
  a21c: v_cmp_eq_u32_e32 vcc, 0, v7
  a220: v_mov_b32_e32 v64, v55
  a224: v_mov_b32_e32 v62, v54
  a228: v_mov_b32_e32 v60, v53
  a22c: s_xor_b64 s[0:1], s[0:1], -1
  a230: s_or_b64 s[0:1], s[0:1], vcc
  a234: s_and_saveexec_b64 s[0:1], s[0:1]
  a238: v_cmp_eq_u32_e32 vcc, -1, v56
  a23c: v_add_f32_e32 v62, v68, v55
  a240: v_add_f32_e32 v63, v70, v54
  a244: v_add_f32_e32 v65, v73, v53
  a248: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  a250: v_rcp_f32_e32 v60, v60
  a254: v_mul_legacy_f32_e32 v64, v62, v60
  a258: v_mul_legacy_f32_e32 v62, v63, v60
  a25c: v_mul_legacy_f32_e32 v60, v65, v60
  a260: s_mov_b64 exec, s[0:1]
  a264: v_cmp_eq_u32_e64 s[0:1], -1, v56
  a26c: v_cmp_eq_u32_e32 vcc, 0, v8
  a270: v_mov_b32_e32 v67, v55
  a274: v_mov_b32_e32 v65, v54
  a278: v_mov_b32_e32 v63, v53
  a27c: s_xor_b64 s[0:1], s[0:1], -1
  a280: s_or_b64 s[0:1], s[0:1], vcc
  a284: s_and_saveexec_b64 s[0:1], s[0:1]
  a288: v_cmp_eq_u32_e32 vcc, -1, v56
  a28c: v_add_f32_e32 v65, v68, v55
  a290: v_add_f32_e32 v66, v70, v54
  a294: v_add_f32_e32 v69, v73, v53
  a298: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  a2a0: v_rcp_f32_e32 v63, v63
  a2a4: v_mul_legacy_f32_e32 v67, v65, v63
  a2a8: v_mul_legacy_f32_e32 v65, v66, v63
  a2ac: v_mul_legacy_f32_e32 v63, v69, v63
  a2b0: s_mov_b64 exec, s[0:1]
  a2b4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  a2bc: v_cmp_eq_u32_e32 vcc, 0, v9
  a2c0: v_mov_b32_e32 v71, v55
  a2c4: v_mov_b32_e32 v69, v54
  a2c8: v_mov_b32_e32 v66, v53
  a2cc: s_xor_b64 s[0:1], s[0:1], -1
  a2d0: s_or_b64 s[0:1], s[0:1], vcc
  a2d4: s_and_saveexec_b64 s[0:1], s[0:1]
  a2d8: v_cmp_eq_u32_e32 vcc, -1, v56
  a2dc: v_add_f32_e32 v69, v70, v54
  a2e0: v_add_f32_e32 v68, v68, v55
  a2e4: v_add_f32_e32 v70, v73, v53
  a2e8: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  a2f0: v_rcp_f32_e32 v66, v66
  a2f4: v_mul_legacy_f32_e32 v71, v68, v66
  a2f8: v_mul_legacy_f32_e32 v69, v69, v66
  a2fc: v_mul_legacy_f32_e32 v66, v70, v66
  a300: s_mov_b64 exec, s[0:1]
  a304: v_cmp_eq_u32_e32 vcc, -1, v56
  a308: v_mov_b32_e32 v73, v52
  a30c: s_xor_b64 s[0:1], vcc, -1
  a310: s_and_saveexec_b64 s[0:1], s[0:1]
  a314: s_cbranch_execz 12                                   ; -> L_a348
  a318: s_load_dwordx8 s[16:23], s[72:73], 64
  a320: s_waitcnt lgkmcnt(0)
  a324: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  a330: s_waitcnt vmcnt(0)
  a334: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  a33c: v_cmp_le_f32_e32 vcc, 0, v68
  a340: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_a348:
  a348: s_mov_b64 exec, s[2:3]
  a34c: v_mov_b32_e32 v68, v61
  a350: v_mov_b32_e32 v70, v59
  a354: v_mov_b32_e32 v74, v58
L_a358:
  a358: s_mov_b64 exec, s[46:47]
L_a35c:
  a35c: s_andn2_b64 exec, s[44:45], exec
  a360: s_cbranch_execz 0x32a                                ; -> L_b00c
  a364: v_cvt_f32_i32_e32 v58, v57
  a368: v_cvt_f32_i32_e32 v59, v72
  a36c: v_cmp_le_f32_e32 vcc, s92, v58
  a370: v_cmp_le_f32_e64 s[0:1], s93, v59
  a378: s_or_b64 s[0:1], vcc, s[0:1]
  a37c: s_and_saveexec_b64 s[46:47], s[0:1]
  a380: s_cbranch_execz 0xda                                 ; -> L_a6ec
  a384: v_add_nc_u32_e32 v75, -1, v11
  a388: v_mov_b32_e32 v73, v52
  a38c: v_mov_b32_e32 v58, v55
  a390: v_mov_b32_e32 v59, v54
  a394: v_mov_b32_e32 v61, v53
  a398: v_or_b32_e32 v76, v75, v10
  a39c: v_mov_b32_e32 v66, v53
  a3a0: v_mov_b32_e32 v63, v53
  a3a4: v_mov_b32_e32 v60, v53
  a3a8: v_mov_b32_e32 v68, v53
  a3ac: v_mov_b32_e32 v69, v54
  a3b0: v_mov_b32_e32 v65, v54
  a3b4: v_mov_b32_e32 v62, v54
  a3b8: v_mov_b32_e32 v70, v54
  a3bc: v_mov_b32_e32 v71, v55
  a3c0: v_mov_b32_e32 v67, v55
  a3c4: v_mov_b32_e32 v64, v55
  a3c8: v_mov_b32_e32 v74, v55
  a3cc: s_mov_b64 s[60:61], exec
  a3d0: v_cmpx_lt_i32_e32 -1, v76
  a3d4: s_cbranch_execz 0xc4                                 ; -> L_a6e8
  a3d8: v_cvt_f32_i32_e32 v58, v10
  a3dc: v_cvt_f32_i32_e32 v59, v75
  a3e0: v_mov_b32_e32 v73, v52
  a3e4: v_mov_b32_e32 v61, v53
  a3e8: v_mov_b32_e32 v66, v53
  a3ec: v_cmp_gt_f32_e32 vcc, s92, v58
  a3f0: v_cmp_gt_f32_e64 s[0:1], s93, v59
  a3f8: v_mov_b32_e32 v58, v55
  a3fc: v_mov_b32_e32 v59, v54
  a400: v_mov_b32_e32 v63, v53
  a404: v_mov_b32_e32 v60, v53
  a408: v_mov_b32_e32 v68, v53
  a40c: v_mov_b32_e32 v69, v54
  a410: v_mov_b32_e32 v65, v54
  a414: v_mov_b32_e32 v62, v54
  a418: v_mov_b32_e32 v70, v54
  a41c: v_mov_b32_e32 v71, v55
  a420: v_mov_b32_e32 v67, v55
  a424: v_mov_b32_e32 v64, v55
  a428: v_mov_b32_e32 v74, v55
  a42c: s_and_b64 s[0:1], vcc, s[0:1]
  a430: s_and_saveexec_b64 s[74:75], s[0:1]
  a434: s_cbranch_execz 0xac                                 ; -> L_a6e8
  a438: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  a444: v_mov_b32_e32 v73, v52
  a448: v_mov_b32_e32 v58, v55
  a44c: v_mov_b32_e32 v59, v54
  a450: v_mov_b32_e32 v61, v53
  a454: v_mov_b32_e32 v66, v53
  a458: v_mov_b32_e32 v63, v53
  a45c: v_mov_b32_e32 v60, v53
  a460: v_mov_b32_e32 v68, v53
  a464: v_mov_b32_e32 v69, v54
  a468: v_mov_b32_e32 v65, v54
  a46c: v_mov_b32_e32 v62, v54
  a470: v_mov_b32_e32 v70, v54
  a474: v_mov_b32_e32 v71, v55
  a478: v_mov_b32_e32 v67, v55
  a47c: v_mov_b32_e32 v74, v55
  a480: s_mov_b64 s[76:77], exec
  a484: s_waitcnt vmcnt(0)
  a488: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  a490: v_mov_b32_e32 v64, v55
  a494: v_cmpx_eq_u32_e32 0, v76
  a498: s_cbranch_execz 0x93                                 ; -> L_a6e8
  a49c: s_nop 0
  a4a0: s_nop 0
  a4a4: s_nop 0
  a4a8: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  a4b4: v_mov_b32_e32 v73, v52
  a4b8: v_mov_b32_e32 v58, v55
  a4bc: v_mov_b32_e32 v59, v54
  a4c0: v_mov_b32_e32 v61, v53
  a4c4: v_mov_b32_e32 v66, v53
  a4c8: v_mov_b32_e32 v63, v53
  a4cc: v_mov_b32_e32 v60, v53
  a4d0: v_mov_b32_e32 v69, v54
  a4d4: v_mov_b32_e32 v65, v54
  a4d8: v_mov_b32_e32 v62, v54
  a4dc: v_mov_b32_e32 v71, v55
  a4e0: v_mov_b32_e32 v67, v55
  a4e4: v_mov_b32_e32 v64, v55
  a4e8: s_waitcnt vmcnt(0)
  a4ec: v_cmp_lg_f32_e32 vcc, 0, v76
  a4f0: v_cmp_lg_f32_e64 s[0:1], 0, v77
  a4f8: v_cmp_lg_f32_e64 s[2:3], 0, v78
  a500: s_or_b64 s[0:1], vcc, s[0:1]
  a504: s_or_b64 s[0:1], s[2:3], s[0:1]
  a508: s_and_saveexec_b64 s[2:3], s[0:1]
  a50c: s_cbranch_execz 0x72                                 ; -> L_a6d8
  a510: s_buffer_load_dword s16, s[48:51], null
  a518: v_cmp_eq_u32_e32 vcc, -1, v56
  a51c: s_xor_b64 s[0:1], vcc, -1
  a520: v_cmp_eq_u32_e32 vcc, 0, v6
  a524: s_or_b64 s[0:1], s[0:1], vcc
  a528: s_waitcnt lgkmcnt(0)
  a52c: v_mul_legacy_f32_e32 v58, s16, v77
  a530: v_mul_legacy_f32_e32 v60, s16, v76
  a534: v_mul_legacy_f32_e32 v61, s16, v78
  a538: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  a540: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  a548: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  a550: v_fma_f32 v59, v59, v96, 1.0
  a558: v_rcp_f32_e32 v59, v59
  a55c: v_mul_legacy_f32_e32 v70, v58, v59
  a560: v_mul_legacy_f32_e32 v73, v61, v59
  a564: v_mul_legacy_f32_e32 v68, v60, v59
  a568: v_mov_b32_e32 v58, v55
  a56c: v_mov_b32_e32 v59, v54
  a570: v_mov_b32_e32 v61, v53
  a574: s_and_saveexec_b64 s[0:1], s[0:1]
  a578: v_cmp_eq_u32_e32 vcc, -1, v56
  a57c: v_add_f32_e32 v59, v70, v54
  a580: v_add_f32_e32 v61, v73, v53
  a584: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  a58c: v_rcp_f32_e32 v60, v58
  a590: v_add_f32_e32 v58, v68, v55
  a594: v_mul_legacy_f32_e32 v58, v58, v60
  a598: v_mul_legacy_f32_e32 v59, v59, v60
  a59c: v_mul_legacy_f32_e32 v61, v61, v60
  a5a0: s_mov_b64 exec, s[0:1]
  a5a4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  a5ac: v_cmp_eq_u32_e32 vcc, 0, v7
  a5b0: v_mov_b32_e32 v64, v55
  a5b4: v_mov_b32_e32 v62, v54
  a5b8: v_mov_b32_e32 v60, v53
  a5bc: s_xor_b64 s[0:1], s[0:1], -1
  a5c0: s_or_b64 s[0:1], s[0:1], vcc
  a5c4: s_and_saveexec_b64 s[0:1], s[0:1]
  a5c8: v_cmp_eq_u32_e32 vcc, -1, v56
  a5cc: v_add_f32_e32 v62, v68, v55
  a5d0: v_add_f32_e32 v63, v70, v54
  a5d4: v_add_f32_e32 v65, v73, v53
  a5d8: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  a5e0: v_rcp_f32_e32 v60, v60
  a5e4: v_mul_legacy_f32_e32 v64, v62, v60
  a5e8: v_mul_legacy_f32_e32 v62, v63, v60
  a5ec: v_mul_legacy_f32_e32 v60, v65, v60
  a5f0: s_mov_b64 exec, s[0:1]
  a5f4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  a5fc: v_cmp_eq_u32_e32 vcc, 0, v8
  a600: v_mov_b32_e32 v67, v55
  a604: v_mov_b32_e32 v65, v54
  a608: v_mov_b32_e32 v63, v53
  a60c: s_xor_b64 s[0:1], s[0:1], -1
  a610: s_or_b64 s[0:1], s[0:1], vcc
  a614: s_and_saveexec_b64 s[0:1], s[0:1]
  a618: v_cmp_eq_u32_e32 vcc, -1, v56
  a61c: v_add_f32_e32 v65, v68, v55
  a620: v_add_f32_e32 v66, v70, v54
  a624: v_add_f32_e32 v69, v73, v53
  a628: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  a630: v_rcp_f32_e32 v63, v63
  a634: v_mul_legacy_f32_e32 v67, v65, v63
  a638: v_mul_legacy_f32_e32 v65, v66, v63
  a63c: v_mul_legacy_f32_e32 v63, v69, v63
  a640: s_mov_b64 exec, s[0:1]
  a644: v_cmp_eq_u32_e64 s[0:1], -1, v56
  a64c: v_cmp_eq_u32_e32 vcc, 0, v9
  a650: v_mov_b32_e32 v71, v55
  a654: v_mov_b32_e32 v69, v54
  a658: v_mov_b32_e32 v66, v53
  a65c: s_xor_b64 s[0:1], s[0:1], -1
  a660: s_or_b64 s[0:1], s[0:1], vcc
  a664: s_and_saveexec_b64 s[0:1], s[0:1]
  a668: v_cmp_eq_u32_e32 vcc, -1, v56
  a66c: v_add_f32_e32 v69, v70, v54
  a670: v_add_f32_e32 v68, v68, v55
  a674: v_add_f32_e32 v70, v73, v53
  a678: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  a680: v_rcp_f32_e32 v66, v66
  a684: v_mul_legacy_f32_e32 v71, v68, v66
  a688: v_mul_legacy_f32_e32 v69, v69, v66
  a68c: v_mul_legacy_f32_e32 v66, v70, v66
  a690: s_mov_b64 exec, s[0:1]
  a694: v_cmp_eq_u32_e32 vcc, -1, v56
  a698: v_mov_b32_e32 v73, v52
  a69c: s_xor_b64 s[0:1], vcc, -1
  a6a0: s_and_saveexec_b64 s[0:1], s[0:1]
  a6a4: s_cbranch_execz 12                                   ; -> L_a6d8
  a6a8: s_load_dwordx8 s[16:23], s[72:73], 64
  a6b0: s_waitcnt lgkmcnt(0)
  a6b4: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  a6c0: s_waitcnt vmcnt(0)
  a6c4: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  a6cc: v_cmp_le_f32_e32 vcc, 0, v68
  a6d0: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_a6d8:
  a6d8: s_mov_b64 exec, s[2:3]
  a6dc: v_mov_b32_e32 v68, v61
  a6e0: v_mov_b32_e32 v70, v59
  a6e4: v_mov_b32_e32 v74, v58
L_a6e8:
  a6e8: s_mov_b64 exec, s[60:61]
L_a6ec:
  a6ec: s_andn2_b64 exec, s[46:47], exec
  a6f0: s_cbranch_execz 0x246                                ; -> L_b00c
  a6f4: image_load v58, [v57,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  a700: s_mov_b64 s[60:61], exec
  a704: s_waitcnt vmcnt(0)
  a708: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  a710: v_cmpx_eq_u32_e32 0, v58
  a714: s_cbranch_execz 0x162                                ; -> L_aca0
  a718: s_nop 0
  a71c: s_nop 0
  a720: s_nop 0
  a724: image_load v[58:60], [v57,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  a730: s_waitcnt vmcnt(0)
  a734: v_cmp_lg_f32_e32 vcc, 0, v58
  a738: v_cmp_lg_f32_e64 s[0:1], 0, v59
  a740: v_cmp_lg_f32_e64 s[2:3], 0, v60
  a748: s_or_b64 s[0:1], vcc, s[0:1]
  a74c: s_or_b64 s[0:1], s[2:3], s[0:1]
  a750: s_and_saveexec_b64 s[74:75], s[0:1]
  a754: s_cbranch_execz 0x76                                 ; -> L_a930
  a758: s_buffer_load_dword s2, s[48:51], null
  a760: v_cmp_eq_u32_e32 vcc, -1, v56
  a764: v_mov_b32_e32 v74, v55
  a768: v_mov_b32_e32 v70, v54
  a76c: v_mov_b32_e32 v68, v53
  a770: s_xor_b64 s[0:1], vcc, -1
  a774: v_cmp_eq_u32_e32 vcc, 0, v6
  a778: s_or_b64 s[0:1], s[0:1], vcc
  a77c: s_waitcnt lgkmcnt(0)
  a780: v_mul_legacy_f32_e32 v59, s2, v59
  a784: v_mul_legacy_f32_e32 v58, s2, v58
  a788: v_mul_legacy_f32_e32 v60, s2, v60
  a78c: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  a794: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  a79c: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  a7a4: v_fma_f32 v61, v61, v96, 1.0
  a7ac: v_rcp_f32_e32 v61, v61
  a7b0: v_mul_legacy_f32_e32 v73, v58, v61
  a7b4: v_mul_legacy_f32_e32 v75, v59, v61
  a7b8: v_mul_legacy_f32_e32 v76, v60, v61
  a7bc: s_and_saveexec_b64 s[0:1], s[0:1]
  a7c0: v_cmp_eq_u32_e32 vcc, -1, v56
  a7c4: v_add_f32_e32 v59, v73, v55
  a7c8: v_add_f32_e32 v60, v75, v54
  a7cc: v_add_f32_e32 v61, v76, v53
  a7d0: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  a7d8: v_rcp_f32_e32 v58, v58
  a7dc: v_mul_legacy_f32_e32 v74, v59, v58
  a7e0: v_mul_legacy_f32_e32 v70, v60, v58
  a7e4: v_mul_legacy_f32_e32 v68, v61, v58
  a7e8: s_mov_b64 exec, s[0:1]
  a7ec: v_cmp_eq_u32_e64 s[0:1], -1, v56
  a7f4: v_cmp_eq_u32_e32 vcc, 0, v7
  a7f8: v_mov_b32_e32 v61, v68
  a7fc: v_mov_b32_e32 v59, v70
  a800: v_mov_b32_e32 v58, v74
  a804: v_mov_b32_e32 v64, v55
  a808: v_mov_b32_e32 v62, v54
  a80c: v_mov_b32_e32 v60, v53
  a810: s_xor_b64 s[0:1], s[0:1], -1
  a814: s_or_b64 s[0:1], s[0:1], vcc
  a818: s_and_saveexec_b64 s[0:1], s[0:1]
  a81c: v_cmp_eq_u32_e32 vcc, -1, v56
  a820: v_add_f32_e32 v62, v73, v55
  a824: v_add_f32_e32 v63, v75, v54
  a828: v_add_f32_e32 v65, v76, v53
  a82c: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  a834: v_rcp_f32_e32 v60, v60
  a838: v_mul_legacy_f32_e32 v64, v62, v60
  a83c: v_mul_legacy_f32_e32 v62, v63, v60
  a840: v_mul_legacy_f32_e32 v60, v65, v60
  a844: s_mov_b64 exec, s[0:1]
  a848: v_cmp_eq_u32_e64 s[0:1], -1, v56
  a850: v_cmp_eq_u32_e32 vcc, 0, v8
  a854: v_mov_b32_e32 v67, v55
  a858: v_mov_b32_e32 v65, v54
  a85c: v_mov_b32_e32 v63, v53
  a860: s_xor_b64 s[0:1], s[0:1], -1
  a864: s_or_b64 s[0:1], s[0:1], vcc
  a868: s_and_saveexec_b64 s[0:1], s[0:1]
  a86c: v_cmp_eq_u32_e32 vcc, -1, v56
  a870: v_add_f32_e32 v65, v73, v55
  a874: v_add_f32_e32 v66, v75, v54
  a878: v_add_f32_e32 v69, v76, v53
  a87c: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  a884: v_rcp_f32_e32 v63, v63
  a888: v_mul_legacy_f32_e32 v67, v65, v63
  a88c: v_mul_legacy_f32_e32 v65, v66, v63
  a890: v_mul_legacy_f32_e32 v63, v69, v63
  a894: s_mov_b64 exec, s[0:1]
  a898: v_cmp_eq_u32_e64 s[0:1], -1, v56
  a8a0: v_cmp_eq_u32_e32 vcc, 0, v9
  a8a4: v_mov_b32_e32 v71, v55
  a8a8: v_mov_b32_e32 v69, v54
  a8ac: v_mov_b32_e32 v66, v53
  a8b0: s_xor_b64 s[0:1], s[0:1], -1
  a8b4: s_or_b64 s[0:1], s[0:1], vcc
  a8b8: s_and_saveexec_b64 s[0:1], s[0:1]
  a8bc: v_cmp_eq_u32_e32 vcc, -1, v56
  a8c0: v_add_f32_e32 v69, v73, v55
  a8c4: v_add_f32_e32 v73, v75, v54
  a8c8: v_add_f32_e32 v75, v76, v53
  a8cc: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  a8d4: v_rcp_f32_e32 v66, v66
  a8d8: v_mul_legacy_f32_e32 v71, v69, v66
  a8dc: v_mul_legacy_f32_e32 v69, v73, v66
  a8e0: v_mul_legacy_f32_e32 v66, v75, v66
  a8e4: s_mov_b64 exec, s[0:1]
  a8e8: v_cmp_eq_u32_e32 vcc, -1, v56
  a8ec: v_mov_b32_e32 v73, v52
  a8f0: s_xor_b64 s[0:1], vcc, -1
  a8f4: s_and_saveexec_b64 s[0:1], s[0:1]
  a8f8: s_cbranch_execz 12                                   ; -> L_a92c
  a8fc: s_load_dwordx8 s[16:23], s[72:73], 64
  a904: s_waitcnt lgkmcnt(0)
  a908: image_load v72, [v57,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  a914: s_waitcnt vmcnt(0)
  a918: v_min_f32_e32 v73, 0x461c4000, v72                   ; 0x461c4000=10000f
  a920: v_cmp_le_f32_e32 vcc, 0, v72
  a924: v_cndmask_b32_e32 v73, 0x461c4000, v73, vcc          ; 0x461c4000=10000f
L_a92c:
  a92c: s_mov_b64 exec, s[0:1]
L_a930:
  a930: s_andn2_b64 exec, s[74:75], exec
  a934: s_cbranch_execz 0xd9                                 ; -> L_ac9c
  a938: v_add_nc_u32_e32 v72, -1, v11
  a93c: v_mov_b32_e32 v73, v52
  a940: v_mov_b32_e32 v58, v55
  a944: v_mov_b32_e32 v59, v54
  a948: v_mov_b32_e32 v61, v53
  a94c: v_or_b32_e32 v75, v72, v10
  a950: v_mov_b32_e32 v66, v53
  a954: v_mov_b32_e32 v63, v53
  a958: v_mov_b32_e32 v60, v53
  a95c: v_mov_b32_e32 v68, v53
  a960: v_mov_b32_e32 v69, v54
  a964: v_mov_b32_e32 v65, v54
  a968: v_mov_b32_e32 v62, v54
  a96c: v_mov_b32_e32 v70, v54
  a970: v_mov_b32_e32 v71, v55
  a974: v_mov_b32_e32 v67, v55
  a978: v_mov_b32_e32 v64, v55
  a97c: v_mov_b32_e32 v74, v55
  a980: s_mov_b64 s[76:77], exec
  a984: v_cmpx_lt_i32_e32 -1, v75
  a988: s_cbranch_execz 0xc4                                 ; -> L_ac9c
  a98c: v_cvt_f32_i32_e32 v58, v10
  a990: v_cvt_f32_i32_e32 v59, v72
  a994: v_mov_b32_e32 v73, v52
  a998: v_mov_b32_e32 v61, v53
  a99c: v_mov_b32_e32 v66, v53
  a9a0: v_cmp_gt_f32_e32 vcc, s92, v58
  a9a4: v_cmp_gt_f32_e64 s[0:1], s93, v59
  a9ac: v_mov_b32_e32 v58, v55
  a9b0: v_mov_b32_e32 v59, v54
  a9b4: v_mov_b32_e32 v63, v53
  a9b8: v_mov_b32_e32 v60, v53
  a9bc: v_mov_b32_e32 v68, v53
  a9c0: v_mov_b32_e32 v69, v54
  a9c4: v_mov_b32_e32 v65, v54
  a9c8: v_mov_b32_e32 v62, v54
  a9cc: v_mov_b32_e32 v70, v54
  a9d0: v_mov_b32_e32 v71, v55
  a9d4: v_mov_b32_e32 v67, v55
  a9d8: v_mov_b32_e32 v64, v55
  a9dc: v_mov_b32_e32 v74, v55
  a9e0: s_and_b64 s[0:1], vcc, s[0:1]
  a9e4: s_and_saveexec_b64 s[78:79], s[0:1]
  a9e8: s_cbranch_execz 0xac                                 ; -> L_ac9c
  a9ec: image_load v64, [v10,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  a9f8: v_mov_b32_e32 v73, v52
  a9fc: v_mov_b32_e32 v58, v55
  aa00: v_mov_b32_e32 v59, v54
  aa04: v_mov_b32_e32 v61, v53
  aa08: v_mov_b32_e32 v66, v53
  aa0c: v_mov_b32_e32 v63, v53
  aa10: v_mov_b32_e32 v60, v53
  aa14: v_mov_b32_e32 v68, v53
  aa18: v_mov_b32_e32 v69, v54
  aa1c: v_mov_b32_e32 v65, v54
  aa20: v_mov_b32_e32 v62, v54
  aa24: v_mov_b32_e32 v70, v54
  aa28: v_mov_b32_e32 v71, v55
  aa2c: v_mov_b32_e32 v67, v55
  aa30: v_mov_b32_e32 v74, v55
  aa34: s_mov_b64 s[80:81], exec
  aa38: s_waitcnt vmcnt(0)
  aa3c: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  aa44: v_mov_b32_e32 v64, v55
  aa48: v_cmpx_eq_u32_e32 0, v75
  aa4c: s_cbranch_execz 0x93                                 ; -> L_ac9c
  aa50: s_nop 0
  aa54: s_nop 0
  aa58: s_nop 0
  aa5c: image_load v[74:76], [v10,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  aa68: v_mov_b32_e32 v73, v52
  aa6c: v_mov_b32_e32 v58, v55
  aa70: v_mov_b32_e32 v59, v54
  aa74: v_mov_b32_e32 v61, v53
  aa78: v_mov_b32_e32 v66, v53
  aa7c: v_mov_b32_e32 v63, v53
  aa80: v_mov_b32_e32 v60, v53
  aa84: v_mov_b32_e32 v69, v54
  aa88: v_mov_b32_e32 v65, v54
  aa8c: v_mov_b32_e32 v62, v54
  aa90: v_mov_b32_e32 v71, v55
  aa94: v_mov_b32_e32 v67, v55
  aa98: v_mov_b32_e32 v64, v55
  aa9c: s_waitcnt vmcnt(0)
  aaa0: v_cmp_lg_f32_e32 vcc, 0, v74
  aaa4: v_cmp_lg_f32_e64 s[0:1], 0, v75
  aaac: v_cmp_lg_f32_e64 s[2:3], 0, v76
  aab4: s_or_b64 s[0:1], vcc, s[0:1]
  aab8: s_or_b64 s[0:1], s[2:3], s[0:1]
  aabc: s_and_saveexec_b64 s[2:3], s[0:1]
  aac0: s_cbranch_execz 0x72                                 ; -> L_ac8c
  aac4: s_buffer_load_dword s16, s[48:51], null
  aacc: v_cmp_eq_u32_e32 vcc, -1, v56
  aad0: s_xor_b64 s[0:1], vcc, -1
  aad4: v_cmp_eq_u32_e32 vcc, 0, v6
  aad8: s_or_b64 s[0:1], s[0:1], vcc
  aadc: s_waitcnt lgkmcnt(0)
  aae0: v_mul_legacy_f32_e32 v58, s16, v75
  aae4: v_mul_legacy_f32_e32 v60, s16, v74
  aae8: v_mul_legacy_f32_e32 v61, s16, v76
  aaec: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  aaf4: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  aafc: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  ab04: v_fma_f32 v59, v59, v96, 1.0
  ab0c: v_rcp_f32_e32 v59, v59
  ab10: v_mul_legacy_f32_e32 v70, v58, v59
  ab14: v_mul_legacy_f32_e32 v73, v61, v59
  ab18: v_mul_legacy_f32_e32 v68, v60, v59
  ab1c: v_mov_b32_e32 v58, v55
  ab20: v_mov_b32_e32 v59, v54
  ab24: v_mov_b32_e32 v61, v53
  ab28: s_and_saveexec_b64 s[0:1], s[0:1]
  ab2c: v_cmp_eq_u32_e32 vcc, -1, v56
  ab30: v_add_f32_e32 v59, v70, v54
  ab34: v_add_f32_e32 v61, v73, v53
  ab38: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  ab40: v_rcp_f32_e32 v60, v58
  ab44: v_add_f32_e32 v58, v68, v55
  ab48: v_mul_legacy_f32_e32 v58, v58, v60
  ab4c: v_mul_legacy_f32_e32 v59, v59, v60
  ab50: v_mul_legacy_f32_e32 v61, v61, v60
  ab54: s_mov_b64 exec, s[0:1]
  ab58: v_cmp_eq_u32_e64 s[0:1], -1, v56
  ab60: v_cmp_eq_u32_e32 vcc, 0, v7
  ab64: v_mov_b32_e32 v64, v55
  ab68: v_mov_b32_e32 v62, v54
  ab6c: v_mov_b32_e32 v60, v53
  ab70: s_xor_b64 s[0:1], s[0:1], -1
  ab74: s_or_b64 s[0:1], s[0:1], vcc
  ab78: s_and_saveexec_b64 s[0:1], s[0:1]
  ab7c: v_cmp_eq_u32_e32 vcc, -1, v56
  ab80: v_add_f32_e32 v62, v68, v55
  ab84: v_add_f32_e32 v63, v70, v54
  ab88: v_add_f32_e32 v65, v73, v53
  ab8c: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  ab94: v_rcp_f32_e32 v60, v60
  ab98: v_mul_legacy_f32_e32 v64, v62, v60
  ab9c: v_mul_legacy_f32_e32 v62, v63, v60
  aba0: v_mul_legacy_f32_e32 v60, v65, v60
  aba4: s_mov_b64 exec, s[0:1]
  aba8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  abb0: v_cmp_eq_u32_e32 vcc, 0, v8
  abb4: v_mov_b32_e32 v67, v55
  abb8: v_mov_b32_e32 v65, v54
  abbc: v_mov_b32_e32 v63, v53
  abc0: s_xor_b64 s[0:1], s[0:1], -1
  abc4: s_or_b64 s[0:1], s[0:1], vcc
  abc8: s_and_saveexec_b64 s[0:1], s[0:1]
  abcc: v_cmp_eq_u32_e32 vcc, -1, v56
  abd0: v_add_f32_e32 v65, v68, v55
  abd4: v_add_f32_e32 v66, v70, v54
  abd8: v_add_f32_e32 v69, v73, v53
  abdc: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  abe4: v_rcp_f32_e32 v63, v63
  abe8: v_mul_legacy_f32_e32 v67, v65, v63
  abec: v_mul_legacy_f32_e32 v65, v66, v63
  abf0: v_mul_legacy_f32_e32 v63, v69, v63
  abf4: s_mov_b64 exec, s[0:1]
  abf8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  ac00: v_cmp_eq_u32_e32 vcc, 0, v9
  ac04: v_mov_b32_e32 v71, v55
  ac08: v_mov_b32_e32 v69, v54
  ac0c: v_mov_b32_e32 v66, v53
  ac10: s_xor_b64 s[0:1], s[0:1], -1
  ac14: s_or_b64 s[0:1], s[0:1], vcc
  ac18: s_and_saveexec_b64 s[0:1], s[0:1]
  ac1c: v_cmp_eq_u32_e32 vcc, -1, v56
  ac20: v_add_f32_e32 v69, v70, v54
  ac24: v_add_f32_e32 v68, v68, v55
  ac28: v_add_f32_e32 v70, v73, v53
  ac2c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  ac34: v_rcp_f32_e32 v66, v66
  ac38: v_mul_legacy_f32_e32 v71, v68, v66
  ac3c: v_mul_legacy_f32_e32 v69, v69, v66
  ac40: v_mul_legacy_f32_e32 v66, v70, v66
  ac44: s_mov_b64 exec, s[0:1]
  ac48: v_cmp_eq_u32_e32 vcc, -1, v56
  ac4c: v_mov_b32_e32 v73, v52
  ac50: s_xor_b64 s[0:1], vcc, -1
  ac54: s_and_saveexec_b64 s[0:1], s[0:1]
  ac58: s_cbranch_execz 12                                   ; -> L_ac8c
  ac5c: s_load_dwordx8 s[16:23], s[72:73], 64
  ac64: s_waitcnt lgkmcnt(0)
  ac68: image_load v68, [v10,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  ac74: s_waitcnt vmcnt(0)
  ac78: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  ac80: v_cmp_le_f32_e32 vcc, 0, v68
  ac84: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_ac8c:
  ac8c: s_mov_b64 exec, s[2:3]
  ac90: v_mov_b32_e32 v68, v61
  ac94: v_mov_b32_e32 v70, v59
  ac98: v_mov_b32_e32 v74, v58
L_ac9c:
  ac9c: s_mov_b64 exec, s[74:75]
L_aca0:
  aca0: s_andn2_b64 exec, s[60:61], exec
  aca4: s_cbranch_execz 0xd9                                 ; -> L_b00c
  aca8: v_add_nc_u32_e32 v72, -1, v11
  acac: v_mov_b32_e32 v73, v52
  acb0: v_mov_b32_e32 v58, v55
  acb4: v_mov_b32_e32 v59, v54
  acb8: v_mov_b32_e32 v61, v53
  acbc: v_or_b32_e32 v75, v72, v10
  acc0: v_mov_b32_e32 v66, v53
  acc4: v_mov_b32_e32 v63, v53
  acc8: v_mov_b32_e32 v60, v53
  accc: v_mov_b32_e32 v68, v53
  acd0: v_mov_b32_e32 v69, v54
  acd4: v_mov_b32_e32 v65, v54
  acd8: v_mov_b32_e32 v62, v54
  acdc: v_mov_b32_e32 v70, v54
  ace0: v_mov_b32_e32 v71, v55
  ace4: v_mov_b32_e32 v67, v55
  ace8: v_mov_b32_e32 v64, v55
  acec: v_mov_b32_e32 v74, v55
  acf0: s_mov_b64 s[74:75], exec
  acf4: v_cmpx_lt_i32_e32 -1, v75
  acf8: s_cbranch_execz 0xc4                                 ; -> L_b00c
  acfc: v_cvt_f32_i32_e32 v58, v10
  ad00: v_cvt_f32_i32_e32 v59, v72
  ad04: v_mov_b32_e32 v73, v52
  ad08: v_mov_b32_e32 v61, v53
  ad0c: v_mov_b32_e32 v66, v53
  ad10: v_cmp_gt_f32_e32 vcc, s92, v58
  ad14: v_cmp_gt_f32_e64 s[0:1], s93, v59
  ad1c: v_mov_b32_e32 v58, v55
  ad20: v_mov_b32_e32 v59, v54
  ad24: v_mov_b32_e32 v63, v53
  ad28: v_mov_b32_e32 v60, v53
  ad2c: v_mov_b32_e32 v68, v53
  ad30: v_mov_b32_e32 v69, v54
  ad34: v_mov_b32_e32 v65, v54
  ad38: v_mov_b32_e32 v62, v54
  ad3c: v_mov_b32_e32 v70, v54
  ad40: v_mov_b32_e32 v71, v55
  ad44: v_mov_b32_e32 v67, v55
  ad48: v_mov_b32_e32 v64, v55
  ad4c: v_mov_b32_e32 v74, v55
  ad50: s_and_b64 s[0:1], vcc, s[0:1]
  ad54: s_and_saveexec_b64 s[76:77], s[0:1]
  ad58: s_cbranch_execz 0xac                                 ; -> L_b00c
  ad5c: image_load v64, [v10,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  ad68: v_mov_b32_e32 v73, v52
  ad6c: v_mov_b32_e32 v58, v55
  ad70: v_mov_b32_e32 v59, v54
  ad74: v_mov_b32_e32 v61, v53
  ad78: v_mov_b32_e32 v66, v53
  ad7c: v_mov_b32_e32 v63, v53
  ad80: v_mov_b32_e32 v60, v53
  ad84: v_mov_b32_e32 v68, v53
  ad88: v_mov_b32_e32 v69, v54
  ad8c: v_mov_b32_e32 v65, v54
  ad90: v_mov_b32_e32 v62, v54
  ad94: v_mov_b32_e32 v70, v54
  ad98: v_mov_b32_e32 v71, v55
  ad9c: v_mov_b32_e32 v67, v55
  ada0: v_mov_b32_e32 v74, v55
  ada4: s_mov_b64 s[78:79], exec
  ada8: s_waitcnt vmcnt(0)
  adac: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  adb4: v_mov_b32_e32 v64, v55
  adb8: v_cmpx_eq_u32_e32 0, v75
  adbc: s_cbranch_execz 0x93                                 ; -> L_b00c
  adc0: s_nop 0
  adc4: s_nop 0
  adc8: s_nop 0
  adcc: image_load v[74:76], [v10,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  add8: v_mov_b32_e32 v73, v52
  addc: v_mov_b32_e32 v58, v55
  ade0: v_mov_b32_e32 v59, v54
  ade4: v_mov_b32_e32 v61, v53
  ade8: v_mov_b32_e32 v66, v53
  adec: v_mov_b32_e32 v63, v53
  adf0: v_mov_b32_e32 v60, v53
  adf4: v_mov_b32_e32 v69, v54
  adf8: v_mov_b32_e32 v65, v54
  adfc: v_mov_b32_e32 v62, v54
  ae00: v_mov_b32_e32 v71, v55
  ae04: v_mov_b32_e32 v67, v55
  ae08: v_mov_b32_e32 v64, v55
  ae0c: s_waitcnt vmcnt(0)
  ae10: v_cmp_lg_f32_e32 vcc, 0, v74
  ae14: v_cmp_lg_f32_e64 s[0:1], 0, v75
  ae1c: v_cmp_lg_f32_e64 s[2:3], 0, v76
  ae24: s_or_b64 s[0:1], vcc, s[0:1]
  ae28: s_or_b64 s[0:1], s[2:3], s[0:1]
  ae2c: s_and_saveexec_b64 s[2:3], s[0:1]
  ae30: s_cbranch_execz 0x72                                 ; -> L_affc
  ae34: s_buffer_load_dword s16, s[48:51], null
  ae3c: v_cmp_eq_u32_e32 vcc, -1, v56
  ae40: s_xor_b64 s[0:1], vcc, -1
  ae44: v_cmp_eq_u32_e32 vcc, 0, v6
  ae48: s_or_b64 s[0:1], s[0:1], vcc
  ae4c: s_waitcnt lgkmcnt(0)
  ae50: v_mul_legacy_f32_e32 v58, s16, v75
  ae54: v_mul_legacy_f32_e32 v60, s16, v74
  ae58: v_mul_legacy_f32_e32 v61, s16, v76
  ae5c: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  ae64: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  ae6c: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  ae74: v_fma_f32 v59, v59, v96, 1.0
  ae7c: v_rcp_f32_e32 v59, v59
  ae80: v_mul_legacy_f32_e32 v70, v58, v59
  ae84: v_mul_legacy_f32_e32 v73, v61, v59
  ae88: v_mul_legacy_f32_e32 v68, v60, v59
  ae8c: v_mov_b32_e32 v58, v55
  ae90: v_mov_b32_e32 v59, v54
  ae94: v_mov_b32_e32 v61, v53
  ae98: s_and_saveexec_b64 s[0:1], s[0:1]
  ae9c: v_cmp_eq_u32_e32 vcc, -1, v56
  aea0: v_add_f32_e32 v59, v70, v54
  aea4: v_add_f32_e32 v61, v73, v53
  aea8: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  aeb0: v_rcp_f32_e32 v60, v58
  aeb4: v_add_f32_e32 v58, v68, v55
  aeb8: v_mul_legacy_f32_e32 v58, v58, v60
  aebc: v_mul_legacy_f32_e32 v59, v59, v60
  aec0: v_mul_legacy_f32_e32 v61, v61, v60
  aec4: s_mov_b64 exec, s[0:1]
  aec8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  aed0: v_cmp_eq_u32_e32 vcc, 0, v7
  aed4: v_mov_b32_e32 v64, v55
  aed8: v_mov_b32_e32 v62, v54
  aedc: v_mov_b32_e32 v60, v53
  aee0: s_xor_b64 s[0:1], s[0:1], -1
  aee4: s_or_b64 s[0:1], s[0:1], vcc
  aee8: s_and_saveexec_b64 s[0:1], s[0:1]
  aeec: v_cmp_eq_u32_e32 vcc, -1, v56
  aef0: v_add_f32_e32 v62, v68, v55
  aef4: v_add_f32_e32 v63, v70, v54
  aef8: v_add_f32_e32 v65, v73, v53
  aefc: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  af04: v_rcp_f32_e32 v60, v60
  af08: v_mul_legacy_f32_e32 v64, v62, v60
  af0c: v_mul_legacy_f32_e32 v62, v63, v60
  af10: v_mul_legacy_f32_e32 v60, v65, v60
  af14: s_mov_b64 exec, s[0:1]
  af18: v_cmp_eq_u32_e64 s[0:1], -1, v56
  af20: v_cmp_eq_u32_e32 vcc, 0, v8
  af24: v_mov_b32_e32 v67, v55
  af28: v_mov_b32_e32 v65, v54
  af2c: v_mov_b32_e32 v63, v53
  af30: s_xor_b64 s[0:1], s[0:1], -1
  af34: s_or_b64 s[0:1], s[0:1], vcc
  af38: s_and_saveexec_b64 s[0:1], s[0:1]
  af3c: v_cmp_eq_u32_e32 vcc, -1, v56
  af40: v_add_f32_e32 v65, v68, v55
  af44: v_add_f32_e32 v66, v70, v54
  af48: v_add_f32_e32 v69, v73, v53
  af4c: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  af54: v_rcp_f32_e32 v63, v63
  af58: v_mul_legacy_f32_e32 v67, v65, v63
  af5c: v_mul_legacy_f32_e32 v65, v66, v63
  af60: v_mul_legacy_f32_e32 v63, v69, v63
  af64: s_mov_b64 exec, s[0:1]
  af68: v_cmp_eq_u32_e64 s[0:1], -1, v56
  af70: v_cmp_eq_u32_e32 vcc, 0, v9
  af74: v_mov_b32_e32 v71, v55
  af78: v_mov_b32_e32 v69, v54
  af7c: v_mov_b32_e32 v66, v53
  af80: s_xor_b64 s[0:1], s[0:1], -1
  af84: s_or_b64 s[0:1], s[0:1], vcc
  af88: s_and_saveexec_b64 s[0:1], s[0:1]
  af8c: v_cmp_eq_u32_e32 vcc, -1, v56
  af90: v_add_f32_e32 v69, v70, v54
  af94: v_add_f32_e32 v68, v68, v55
  af98: v_add_f32_e32 v70, v73, v53
  af9c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  afa4: v_rcp_f32_e32 v66, v66
  afa8: v_mul_legacy_f32_e32 v71, v68, v66
  afac: v_mul_legacy_f32_e32 v69, v69, v66
  afb0: v_mul_legacy_f32_e32 v66, v70, v66
  afb4: s_mov_b64 exec, s[0:1]
  afb8: v_cmp_eq_u32_e32 vcc, -1, v56
  afbc: v_mov_b32_e32 v73, v52
  afc0: s_xor_b64 s[0:1], vcc, -1
  afc4: s_and_saveexec_b64 s[0:1], s[0:1]
  afc8: s_cbranch_execz 12                                   ; -> L_affc
  afcc: s_load_dwordx8 s[16:23], s[72:73], 64
  afd4: s_waitcnt lgkmcnt(0)
  afd8: image_load v68, [v10,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  afe4: s_waitcnt vmcnt(0)
  afe8: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  aff0: v_cmp_le_f32_e32 vcc, 0, v68
  aff4: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_affc:
  affc: s_mov_b64 exec, s[2:3]
  b000: v_mov_b32_e32 v68, v61
  b004: v_mov_b32_e32 v70, v59
  b008: v_mov_b32_e32 v74, v58
L_b00c:
  b00c: s_mov_b64 exec, s[44:45]
L_b010:
  b010: s_andn2_b64 exec, s[42:43], exec
  b014: s_cbranch_execz 0x8a0                                ; -> L_d298
  b018: image_load v58, [v75,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  b024: s_mov_b64 s[44:45], exec
  b028: s_waitcnt vmcnt(0)
  b02c: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  b034: v_cmpx_eq_u32_e32 0, v58
  b038: s_cbranch_execz 0x493                                ; -> L_c288
  b03c: s_nop 0
  b040: s_nop 0
  b044: s_nop 0
  b048: image_load v[58:60], [v75,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  b054: s_waitcnt vmcnt(0)
  b058: v_cmp_lg_f32_e32 vcc, 0, v58
  b05c: v_cmp_lg_f32_e64 s[0:1], 0, v59
  b064: v_cmp_lg_f32_e64 s[2:3], 0, v60
  b06c: s_or_b64 s[0:1], vcc, s[0:1]
  b070: s_or_b64 s[0:1], s[2:3], s[0:1]
  b074: s_and_saveexec_b64 s[46:47], s[0:1]
  b078: s_cbranch_execz 0x76                                 ; -> L_b254
  b07c: s_buffer_load_dword s2, s[48:51], null
  b084: v_cmp_eq_u32_e32 vcc, -1, v56
  b088: v_mov_b32_e32 v74, v55
  b08c: v_mov_b32_e32 v70, v54
  b090: v_mov_b32_e32 v68, v53
  b094: s_xor_b64 s[0:1], vcc, -1
  b098: v_cmp_eq_u32_e32 vcc, 0, v6
  b09c: s_or_b64 s[0:1], s[0:1], vcc
  b0a0: s_waitcnt lgkmcnt(0)
  b0a4: v_mul_legacy_f32_e32 v59, s2, v59
  b0a8: v_mul_legacy_f32_e32 v58, s2, v58
  b0ac: v_mul_legacy_f32_e32 v60, s2, v60
  b0b0: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  b0b8: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  b0c0: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  b0c8: v_fma_f32 v61, v61, v96, 1.0
  b0d0: v_rcp_f32_e32 v61, v61
  b0d4: v_mul_legacy_f32_e32 v73, v58, v61
  b0d8: v_mul_legacy_f32_e32 v76, v59, v61
  b0dc: v_mul_legacy_f32_e32 v77, v60, v61
  b0e0: s_and_saveexec_b64 s[0:1], s[0:1]
  b0e4: v_cmp_eq_u32_e32 vcc, -1, v56
  b0e8: v_add_f32_e32 v59, v73, v55
  b0ec: v_add_f32_e32 v60, v76, v54
  b0f0: v_add_f32_e32 v61, v77, v53
  b0f4: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  b0fc: v_rcp_f32_e32 v58, v58
  b100: v_mul_legacy_f32_e32 v74, v59, v58
  b104: v_mul_legacy_f32_e32 v70, v60, v58
  b108: v_mul_legacy_f32_e32 v68, v61, v58
  b10c: s_mov_b64 exec, s[0:1]
  b110: v_cmp_eq_u32_e64 s[0:1], -1, v56
  b118: v_cmp_eq_u32_e32 vcc, 0, v7
  b11c: v_mov_b32_e32 v61, v68
  b120: v_mov_b32_e32 v59, v70
  b124: v_mov_b32_e32 v58, v74
  b128: v_mov_b32_e32 v64, v55
  b12c: v_mov_b32_e32 v62, v54
  b130: v_mov_b32_e32 v60, v53
  b134: s_xor_b64 s[0:1], s[0:1], -1
  b138: s_or_b64 s[0:1], s[0:1], vcc
  b13c: s_and_saveexec_b64 s[0:1], s[0:1]
  b140: v_cmp_eq_u32_e32 vcc, -1, v56
  b144: v_add_f32_e32 v62, v73, v55
  b148: v_add_f32_e32 v63, v76, v54
  b14c: v_add_f32_e32 v65, v77, v53
  b150: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  b158: v_rcp_f32_e32 v60, v60
  b15c: v_mul_legacy_f32_e32 v64, v62, v60
  b160: v_mul_legacy_f32_e32 v62, v63, v60
  b164: v_mul_legacy_f32_e32 v60, v65, v60
  b168: s_mov_b64 exec, s[0:1]
  b16c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  b174: v_cmp_eq_u32_e32 vcc, 0, v8
  b178: v_mov_b32_e32 v67, v55
  b17c: v_mov_b32_e32 v65, v54
  b180: v_mov_b32_e32 v63, v53
  b184: s_xor_b64 s[0:1], s[0:1], -1
  b188: s_or_b64 s[0:1], s[0:1], vcc
  b18c: s_and_saveexec_b64 s[0:1], s[0:1]
  b190: v_cmp_eq_u32_e32 vcc, -1, v56
  b194: v_add_f32_e32 v65, v73, v55
  b198: v_add_f32_e32 v66, v76, v54
  b19c: v_add_f32_e32 v69, v77, v53
  b1a0: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  b1a8: v_rcp_f32_e32 v63, v63
  b1ac: v_mul_legacy_f32_e32 v67, v65, v63
  b1b0: v_mul_legacy_f32_e32 v65, v66, v63
  b1b4: v_mul_legacy_f32_e32 v63, v69, v63
  b1b8: s_mov_b64 exec, s[0:1]
  b1bc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  b1c4: v_cmp_eq_u32_e32 vcc, 0, v9
  b1c8: v_mov_b32_e32 v71, v55
  b1cc: v_mov_b32_e32 v69, v54
  b1d0: v_mov_b32_e32 v66, v53
  b1d4: s_xor_b64 s[0:1], s[0:1], -1
  b1d8: s_or_b64 s[0:1], s[0:1], vcc
  b1dc: s_and_saveexec_b64 s[0:1], s[0:1]
  b1e0: v_cmp_eq_u32_e32 vcc, -1, v56
  b1e4: v_add_f32_e32 v69, v73, v55
  b1e8: v_add_f32_e32 v73, v76, v54
  b1ec: v_add_f32_e32 v76, v77, v53
  b1f0: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  b1f8: v_rcp_f32_e32 v66, v66
  b1fc: v_mul_legacy_f32_e32 v71, v69, v66
  b200: v_mul_legacy_f32_e32 v69, v73, v66
  b204: v_mul_legacy_f32_e32 v66, v76, v66
  b208: s_mov_b64 exec, s[0:1]
  b20c: v_cmp_eq_u32_e32 vcc, -1, v56
  b210: v_mov_b32_e32 v73, v52
  b214: s_xor_b64 s[0:1], vcc, -1
  b218: s_and_saveexec_b64 s[0:1], s[0:1]
  b21c: s_cbranch_execz 12                                   ; -> L_b250
  b220: s_load_dwordx8 s[16:23], s[72:73], 64
  b228: s_waitcnt lgkmcnt(0)
  b22c: image_load v73, [v75,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  b238: s_waitcnt vmcnt(0)
  b23c: v_min_f32_e32 v75, 0x461c4000, v73                   ; 0x461c4000=10000f
  b244: v_cmp_le_f32_e32 vcc, 0, v73
  b248: v_cndmask_b32_e32 v73, 0x461c4000, v75, vcc          ; 0x461c4000=10000f
L_b250:
  b250: s_mov_b64 exec, s[0:1]
L_b254:
  b254: s_andn2_b64 exec, s[46:47], exec
  b258: s_cbranch_execz 0x40a                                ; -> L_c284
  b25c: v_or_b32_e32 v58, v72, v57
  b260: s_mov_b64 s[60:61], exec
  b264: v_cmpx_gt_i32_e32 0, v58
  b268: s_cbranch_execz 0xda                                 ; -> L_b5d4
  b26c: v_add_nc_u32_e32 v75, -1, v11
  b270: v_mov_b32_e32 v73, v52
  b274: v_mov_b32_e32 v58, v55
  b278: v_mov_b32_e32 v59, v54
  b27c: v_mov_b32_e32 v61, v53
  b280: v_or_b32_e32 v76, v75, v10
  b284: v_mov_b32_e32 v66, v53
  b288: v_mov_b32_e32 v63, v53
  b28c: v_mov_b32_e32 v60, v53
  b290: v_mov_b32_e32 v68, v53
  b294: v_mov_b32_e32 v69, v54
  b298: v_mov_b32_e32 v65, v54
  b29c: v_mov_b32_e32 v62, v54
  b2a0: v_mov_b32_e32 v70, v54
  b2a4: v_mov_b32_e32 v71, v55
  b2a8: v_mov_b32_e32 v67, v55
  b2ac: v_mov_b32_e32 v64, v55
  b2b0: v_mov_b32_e32 v74, v55
  b2b4: s_mov_b64 s[74:75], exec
  b2b8: v_cmpx_lt_i32_e32 -1, v76
  b2bc: s_cbranch_execz 0xc4                                 ; -> L_b5d0
  b2c0: v_cvt_f32_i32_e32 v58, v10
  b2c4: v_cvt_f32_i32_e32 v59, v75
  b2c8: v_mov_b32_e32 v73, v52
  b2cc: v_mov_b32_e32 v61, v53
  b2d0: v_mov_b32_e32 v66, v53
  b2d4: v_cmp_gt_f32_e32 vcc, s92, v58
  b2d8: v_cmp_gt_f32_e64 s[0:1], s93, v59
  b2e0: v_mov_b32_e32 v58, v55
  b2e4: v_mov_b32_e32 v59, v54
  b2e8: v_mov_b32_e32 v63, v53
  b2ec: v_mov_b32_e32 v60, v53
  b2f0: v_mov_b32_e32 v68, v53
  b2f4: v_mov_b32_e32 v69, v54
  b2f8: v_mov_b32_e32 v65, v54
  b2fc: v_mov_b32_e32 v62, v54
  b300: v_mov_b32_e32 v70, v54
  b304: v_mov_b32_e32 v71, v55
  b308: v_mov_b32_e32 v67, v55
  b30c: v_mov_b32_e32 v64, v55
  b310: v_mov_b32_e32 v74, v55
  b314: s_and_b64 s[0:1], vcc, s[0:1]
  b318: s_and_saveexec_b64 s[76:77], s[0:1]
  b31c: s_cbranch_execz 0xac                                 ; -> L_b5d0
  b320: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  b32c: v_mov_b32_e32 v73, v52
  b330: v_mov_b32_e32 v58, v55
  b334: v_mov_b32_e32 v59, v54
  b338: v_mov_b32_e32 v61, v53
  b33c: v_mov_b32_e32 v66, v53
  b340: v_mov_b32_e32 v63, v53
  b344: v_mov_b32_e32 v60, v53
  b348: v_mov_b32_e32 v68, v53
  b34c: v_mov_b32_e32 v69, v54
  b350: v_mov_b32_e32 v65, v54
  b354: v_mov_b32_e32 v62, v54
  b358: v_mov_b32_e32 v70, v54
  b35c: v_mov_b32_e32 v71, v55
  b360: v_mov_b32_e32 v67, v55
  b364: v_mov_b32_e32 v74, v55
  b368: s_mov_b64 s[78:79], exec
  b36c: s_waitcnt vmcnt(0)
  b370: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  b378: v_mov_b32_e32 v64, v55
  b37c: v_cmpx_eq_u32_e32 0, v76
  b380: s_cbranch_execz 0x93                                 ; -> L_b5d0
  b384: s_nop 0
  b388: s_nop 0
  b38c: s_nop 0
  b390: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  b39c: v_mov_b32_e32 v73, v52
  b3a0: v_mov_b32_e32 v58, v55
  b3a4: v_mov_b32_e32 v59, v54
  b3a8: v_mov_b32_e32 v61, v53
  b3ac: v_mov_b32_e32 v66, v53
  b3b0: v_mov_b32_e32 v63, v53
  b3b4: v_mov_b32_e32 v60, v53
  b3b8: v_mov_b32_e32 v69, v54
  b3bc: v_mov_b32_e32 v65, v54
  b3c0: v_mov_b32_e32 v62, v54
  b3c4: v_mov_b32_e32 v71, v55
  b3c8: v_mov_b32_e32 v67, v55
  b3cc: v_mov_b32_e32 v64, v55
  b3d0: s_waitcnt vmcnt(0)
  b3d4: v_cmp_lg_f32_e32 vcc, 0, v76
  b3d8: v_cmp_lg_f32_e64 s[0:1], 0, v77
  b3e0: v_cmp_lg_f32_e64 s[2:3], 0, v78
  b3e8: s_or_b64 s[0:1], vcc, s[0:1]
  b3ec: s_or_b64 s[0:1], s[2:3], s[0:1]
  b3f0: s_and_saveexec_b64 s[2:3], s[0:1]
  b3f4: s_cbranch_execz 0x72                                 ; -> L_b5c0
  b3f8: s_buffer_load_dword s16, s[48:51], null
  b400: v_cmp_eq_u32_e32 vcc, -1, v56
  b404: s_xor_b64 s[0:1], vcc, -1
  b408: v_cmp_eq_u32_e32 vcc, 0, v6
  b40c: s_or_b64 s[0:1], s[0:1], vcc
  b410: s_waitcnt lgkmcnt(0)
  b414: v_mul_legacy_f32_e32 v58, s16, v77
  b418: v_mul_legacy_f32_e32 v60, s16, v76
  b41c: v_mul_legacy_f32_e32 v61, s16, v78
  b420: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  b428: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  b430: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  b438: v_fma_f32 v59, v59, v96, 1.0
  b440: v_rcp_f32_e32 v59, v59
  b444: v_mul_legacy_f32_e32 v70, v58, v59
  b448: v_mul_legacy_f32_e32 v73, v61, v59
  b44c: v_mul_legacy_f32_e32 v68, v60, v59
  b450: v_mov_b32_e32 v58, v55
  b454: v_mov_b32_e32 v59, v54
  b458: v_mov_b32_e32 v61, v53
  b45c: s_and_saveexec_b64 s[0:1], s[0:1]
  b460: v_cmp_eq_u32_e32 vcc, -1, v56
  b464: v_add_f32_e32 v59, v70, v54
  b468: v_add_f32_e32 v61, v73, v53
  b46c: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  b474: v_rcp_f32_e32 v60, v58
  b478: v_add_f32_e32 v58, v68, v55
  b47c: v_mul_legacy_f32_e32 v58, v58, v60
  b480: v_mul_legacy_f32_e32 v59, v59, v60
  b484: v_mul_legacy_f32_e32 v61, v61, v60
  b488: s_mov_b64 exec, s[0:1]
  b48c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  b494: v_cmp_eq_u32_e32 vcc, 0, v7
  b498: v_mov_b32_e32 v64, v55
  b49c: v_mov_b32_e32 v62, v54
  b4a0: v_mov_b32_e32 v60, v53
  b4a4: s_xor_b64 s[0:1], s[0:1], -1
  b4a8: s_or_b64 s[0:1], s[0:1], vcc
  b4ac: s_and_saveexec_b64 s[0:1], s[0:1]
  b4b0: v_cmp_eq_u32_e32 vcc, -1, v56
  b4b4: v_add_f32_e32 v62, v68, v55
  b4b8: v_add_f32_e32 v63, v70, v54
  b4bc: v_add_f32_e32 v65, v73, v53
  b4c0: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  b4c8: v_rcp_f32_e32 v60, v60
  b4cc: v_mul_legacy_f32_e32 v64, v62, v60
  b4d0: v_mul_legacy_f32_e32 v62, v63, v60
  b4d4: v_mul_legacy_f32_e32 v60, v65, v60
  b4d8: s_mov_b64 exec, s[0:1]
  b4dc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  b4e4: v_cmp_eq_u32_e32 vcc, 0, v8
  b4e8: v_mov_b32_e32 v67, v55
  b4ec: v_mov_b32_e32 v65, v54
  b4f0: v_mov_b32_e32 v63, v53
  b4f4: s_xor_b64 s[0:1], s[0:1], -1
  b4f8: s_or_b64 s[0:1], s[0:1], vcc
  b4fc: s_and_saveexec_b64 s[0:1], s[0:1]
  b500: v_cmp_eq_u32_e32 vcc, -1, v56
  b504: v_add_f32_e32 v65, v68, v55
  b508: v_add_f32_e32 v66, v70, v54
  b50c: v_add_f32_e32 v69, v73, v53
  b510: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  b518: v_rcp_f32_e32 v63, v63
  b51c: v_mul_legacy_f32_e32 v67, v65, v63
  b520: v_mul_legacy_f32_e32 v65, v66, v63
  b524: v_mul_legacy_f32_e32 v63, v69, v63
  b528: s_mov_b64 exec, s[0:1]
  b52c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  b534: v_cmp_eq_u32_e32 vcc, 0, v9
  b538: v_mov_b32_e32 v71, v55
  b53c: v_mov_b32_e32 v69, v54
  b540: v_mov_b32_e32 v66, v53
  b544: s_xor_b64 s[0:1], s[0:1], -1
  b548: s_or_b64 s[0:1], s[0:1], vcc
  b54c: s_and_saveexec_b64 s[0:1], s[0:1]
  b550: v_cmp_eq_u32_e32 vcc, -1, v56
  b554: v_add_f32_e32 v69, v70, v54
  b558: v_add_f32_e32 v68, v68, v55
  b55c: v_add_f32_e32 v70, v73, v53
  b560: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  b568: v_rcp_f32_e32 v66, v66
  b56c: v_mul_legacy_f32_e32 v71, v68, v66
  b570: v_mul_legacy_f32_e32 v69, v69, v66
  b574: v_mul_legacy_f32_e32 v66, v70, v66
  b578: s_mov_b64 exec, s[0:1]
  b57c: v_cmp_eq_u32_e32 vcc, -1, v56
  b580: v_mov_b32_e32 v73, v52
  b584: s_xor_b64 s[0:1], vcc, -1
  b588: s_and_saveexec_b64 s[0:1], s[0:1]
  b58c: s_cbranch_execz 12                                   ; -> L_b5c0
  b590: s_load_dwordx8 s[16:23], s[72:73], 64
  b598: s_waitcnt lgkmcnt(0)
  b59c: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  b5a8: s_waitcnt vmcnt(0)
  b5ac: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  b5b4: v_cmp_le_f32_e32 vcc, 0, v68
  b5b8: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_b5c0:
  b5c0: s_mov_b64 exec, s[2:3]
  b5c4: v_mov_b32_e32 v68, v61
  b5c8: v_mov_b32_e32 v70, v59
  b5cc: v_mov_b32_e32 v74, v58
L_b5d0:
  b5d0: s_mov_b64 exec, s[74:75]
L_b5d4:
  b5d4: s_andn2_b64 exec, s[60:61], exec
  b5d8: s_cbranch_execz 0x32a                                ; -> L_c284
  b5dc: v_cvt_f32_i32_e32 v58, v57
  b5e0: v_cvt_f32_i32_e32 v59, v72
  b5e4: v_cmp_le_f32_e32 vcc, s92, v58
  b5e8: v_cmp_le_f32_e64 s[0:1], s93, v59
  b5f0: s_or_b64 s[0:1], vcc, s[0:1]
  b5f4: s_and_saveexec_b64 s[74:75], s[0:1]
  b5f8: s_cbranch_execz 0xda                                 ; -> L_b964
  b5fc: v_add_nc_u32_e32 v75, -1, v11
  b600: v_mov_b32_e32 v73, v52
  b604: v_mov_b32_e32 v58, v55
  b608: v_mov_b32_e32 v59, v54
  b60c: v_mov_b32_e32 v61, v53
  b610: v_or_b32_e32 v76, v75, v10
  b614: v_mov_b32_e32 v66, v53
  b618: v_mov_b32_e32 v63, v53
  b61c: v_mov_b32_e32 v60, v53
  b620: v_mov_b32_e32 v68, v53
  b624: v_mov_b32_e32 v69, v54
  b628: v_mov_b32_e32 v65, v54
  b62c: v_mov_b32_e32 v62, v54
  b630: v_mov_b32_e32 v70, v54
  b634: v_mov_b32_e32 v71, v55
  b638: v_mov_b32_e32 v67, v55
  b63c: v_mov_b32_e32 v64, v55
  b640: v_mov_b32_e32 v74, v55
  b644: s_mov_b64 s[76:77], exec
  b648: v_cmpx_lt_i32_e32 -1, v76
  b64c: s_cbranch_execz 0xc4                                 ; -> L_b960
  b650: v_cvt_f32_i32_e32 v58, v10
  b654: v_cvt_f32_i32_e32 v59, v75
  b658: v_mov_b32_e32 v73, v52
  b65c: v_mov_b32_e32 v61, v53
  b660: v_mov_b32_e32 v66, v53
  b664: v_cmp_gt_f32_e32 vcc, s92, v58
  b668: v_cmp_gt_f32_e64 s[0:1], s93, v59
  b670: v_mov_b32_e32 v58, v55
  b674: v_mov_b32_e32 v59, v54
  b678: v_mov_b32_e32 v63, v53
  b67c: v_mov_b32_e32 v60, v53
  b680: v_mov_b32_e32 v68, v53
  b684: v_mov_b32_e32 v69, v54
  b688: v_mov_b32_e32 v65, v54
  b68c: v_mov_b32_e32 v62, v54
  b690: v_mov_b32_e32 v70, v54
  b694: v_mov_b32_e32 v71, v55
  b698: v_mov_b32_e32 v67, v55
  b69c: v_mov_b32_e32 v64, v55
  b6a0: v_mov_b32_e32 v74, v55
  b6a4: s_and_b64 s[0:1], vcc, s[0:1]
  b6a8: s_and_saveexec_b64 s[78:79], s[0:1]
  b6ac: s_cbranch_execz 0xac                                 ; -> L_b960
  b6b0: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  b6bc: v_mov_b32_e32 v73, v52
  b6c0: v_mov_b32_e32 v58, v55
  b6c4: v_mov_b32_e32 v59, v54
  b6c8: v_mov_b32_e32 v61, v53
  b6cc: v_mov_b32_e32 v66, v53
  b6d0: v_mov_b32_e32 v63, v53
  b6d4: v_mov_b32_e32 v60, v53
  b6d8: v_mov_b32_e32 v68, v53
  b6dc: v_mov_b32_e32 v69, v54
  b6e0: v_mov_b32_e32 v65, v54
  b6e4: v_mov_b32_e32 v62, v54
  b6e8: v_mov_b32_e32 v70, v54
  b6ec: v_mov_b32_e32 v71, v55
  b6f0: v_mov_b32_e32 v67, v55
  b6f4: v_mov_b32_e32 v74, v55
  b6f8: s_mov_b64 s[80:81], exec
  b6fc: s_waitcnt vmcnt(0)
  b700: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  b708: v_mov_b32_e32 v64, v55
  b70c: v_cmpx_eq_u32_e32 0, v76
  b710: s_cbranch_execz 0x93                                 ; -> L_b960
  b714: s_nop 0
  b718: s_nop 0
  b71c: s_nop 0
  b720: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  b72c: v_mov_b32_e32 v73, v52
  b730: v_mov_b32_e32 v58, v55
  b734: v_mov_b32_e32 v59, v54
  b738: v_mov_b32_e32 v61, v53
  b73c: v_mov_b32_e32 v66, v53
  b740: v_mov_b32_e32 v63, v53
  b744: v_mov_b32_e32 v60, v53
  b748: v_mov_b32_e32 v69, v54
  b74c: v_mov_b32_e32 v65, v54
  b750: v_mov_b32_e32 v62, v54
  b754: v_mov_b32_e32 v71, v55
  b758: v_mov_b32_e32 v67, v55
  b75c: v_mov_b32_e32 v64, v55
  b760: s_waitcnt vmcnt(0)
  b764: v_cmp_lg_f32_e32 vcc, 0, v76
  b768: v_cmp_lg_f32_e64 s[0:1], 0, v77
  b770: v_cmp_lg_f32_e64 s[2:3], 0, v78
  b778: s_or_b64 s[0:1], vcc, s[0:1]
  b77c: s_or_b64 s[0:1], s[2:3], s[0:1]
  b780: s_and_saveexec_b64 s[2:3], s[0:1]
  b784: s_cbranch_execz 0x72                                 ; -> L_b950
  b788: s_buffer_load_dword s16, s[48:51], null
  b790: v_cmp_eq_u32_e32 vcc, -1, v56
  b794: s_xor_b64 s[0:1], vcc, -1
  b798: v_cmp_eq_u32_e32 vcc, 0, v6
  b79c: s_or_b64 s[0:1], s[0:1], vcc
  b7a0: s_waitcnt lgkmcnt(0)
  b7a4: v_mul_legacy_f32_e32 v58, s16, v77
  b7a8: v_mul_legacy_f32_e32 v60, s16, v76
  b7ac: v_mul_legacy_f32_e32 v61, s16, v78
  b7b0: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  b7b8: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  b7c0: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  b7c8: v_fma_f32 v59, v59, v96, 1.0
  b7d0: v_rcp_f32_e32 v59, v59
  b7d4: v_mul_legacy_f32_e32 v70, v58, v59
  b7d8: v_mul_legacy_f32_e32 v73, v61, v59
  b7dc: v_mul_legacy_f32_e32 v68, v60, v59
  b7e0: v_mov_b32_e32 v58, v55
  b7e4: v_mov_b32_e32 v59, v54
  b7e8: v_mov_b32_e32 v61, v53
  b7ec: s_and_saveexec_b64 s[0:1], s[0:1]
  b7f0: v_cmp_eq_u32_e32 vcc, -1, v56
  b7f4: v_add_f32_e32 v59, v70, v54
  b7f8: v_add_f32_e32 v61, v73, v53
  b7fc: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  b804: v_rcp_f32_e32 v60, v58
  b808: v_add_f32_e32 v58, v68, v55
  b80c: v_mul_legacy_f32_e32 v58, v58, v60
  b810: v_mul_legacy_f32_e32 v59, v59, v60
  b814: v_mul_legacy_f32_e32 v61, v61, v60
  b818: s_mov_b64 exec, s[0:1]
  b81c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  b824: v_cmp_eq_u32_e32 vcc, 0, v7
  b828: v_mov_b32_e32 v64, v55
  b82c: v_mov_b32_e32 v62, v54
  b830: v_mov_b32_e32 v60, v53
  b834: s_xor_b64 s[0:1], s[0:1], -1
  b838: s_or_b64 s[0:1], s[0:1], vcc
  b83c: s_and_saveexec_b64 s[0:1], s[0:1]
  b840: v_cmp_eq_u32_e32 vcc, -1, v56
  b844: v_add_f32_e32 v62, v68, v55
  b848: v_add_f32_e32 v63, v70, v54
  b84c: v_add_f32_e32 v65, v73, v53
  b850: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  b858: v_rcp_f32_e32 v60, v60
  b85c: v_mul_legacy_f32_e32 v64, v62, v60
  b860: v_mul_legacy_f32_e32 v62, v63, v60
  b864: v_mul_legacy_f32_e32 v60, v65, v60
  b868: s_mov_b64 exec, s[0:1]
  b86c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  b874: v_cmp_eq_u32_e32 vcc, 0, v8
  b878: v_mov_b32_e32 v67, v55
  b87c: v_mov_b32_e32 v65, v54
  b880: v_mov_b32_e32 v63, v53
  b884: s_xor_b64 s[0:1], s[0:1], -1
  b888: s_or_b64 s[0:1], s[0:1], vcc
  b88c: s_and_saveexec_b64 s[0:1], s[0:1]
  b890: v_cmp_eq_u32_e32 vcc, -1, v56
  b894: v_add_f32_e32 v65, v68, v55
  b898: v_add_f32_e32 v66, v70, v54
  b89c: v_add_f32_e32 v69, v73, v53
  b8a0: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  b8a8: v_rcp_f32_e32 v63, v63
  b8ac: v_mul_legacy_f32_e32 v67, v65, v63
  b8b0: v_mul_legacy_f32_e32 v65, v66, v63
  b8b4: v_mul_legacy_f32_e32 v63, v69, v63
  b8b8: s_mov_b64 exec, s[0:1]
  b8bc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  b8c4: v_cmp_eq_u32_e32 vcc, 0, v9
  b8c8: v_mov_b32_e32 v71, v55
  b8cc: v_mov_b32_e32 v69, v54
  b8d0: v_mov_b32_e32 v66, v53
  b8d4: s_xor_b64 s[0:1], s[0:1], -1
  b8d8: s_or_b64 s[0:1], s[0:1], vcc
  b8dc: s_and_saveexec_b64 s[0:1], s[0:1]
  b8e0: v_cmp_eq_u32_e32 vcc, -1, v56
  b8e4: v_add_f32_e32 v69, v70, v54
  b8e8: v_add_f32_e32 v68, v68, v55
  b8ec: v_add_f32_e32 v70, v73, v53
  b8f0: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  b8f8: v_rcp_f32_e32 v66, v66
  b8fc: v_mul_legacy_f32_e32 v71, v68, v66
  b900: v_mul_legacy_f32_e32 v69, v69, v66
  b904: v_mul_legacy_f32_e32 v66, v70, v66
  b908: s_mov_b64 exec, s[0:1]
  b90c: v_cmp_eq_u32_e32 vcc, -1, v56
  b910: v_mov_b32_e32 v73, v52
  b914: s_xor_b64 s[0:1], vcc, -1
  b918: s_and_saveexec_b64 s[0:1], s[0:1]
  b91c: s_cbranch_execz 12                                   ; -> L_b950
  b920: s_load_dwordx8 s[16:23], s[72:73], 64
  b928: s_waitcnt lgkmcnt(0)
  b92c: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  b938: s_waitcnt vmcnt(0)
  b93c: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  b944: v_cmp_le_f32_e32 vcc, 0, v68
  b948: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_b950:
  b950: s_mov_b64 exec, s[2:3]
  b954: v_mov_b32_e32 v68, v61
  b958: v_mov_b32_e32 v70, v59
  b95c: v_mov_b32_e32 v74, v58
L_b960:
  b960: s_mov_b64 exec, s[76:77]
L_b964:
  b964: s_andn2_b64 exec, s[74:75], exec
  b968: s_cbranch_execz 0x246                                ; -> L_c284
  b96c: image_load v58, [v57,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  b978: s_mov_b64 s[76:77], exec
  b97c: s_waitcnt vmcnt(0)
  b980: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  b988: v_cmpx_eq_u32_e32 0, v58
  b98c: s_cbranch_execz 0x162                                ; -> L_bf18
  b990: s_nop 0
  b994: s_nop 0
  b998: s_nop 0
  b99c: image_load v[58:60], [v57,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  b9a8: s_waitcnt vmcnt(0)
  b9ac: v_cmp_lg_f32_e32 vcc, 0, v58
  b9b0: v_cmp_lg_f32_e64 s[0:1], 0, v59
  b9b8: v_cmp_lg_f32_e64 s[2:3], 0, v60
  b9c0: s_or_b64 s[0:1], vcc, s[0:1]
  b9c4: s_or_b64 s[0:1], s[2:3], s[0:1]
  b9c8: s_and_saveexec_b64 s[78:79], s[0:1]
  b9cc: s_cbranch_execz 0x76                                 ; -> L_bba8
  b9d0: s_buffer_load_dword s2, s[48:51], null
  b9d8: v_cmp_eq_u32_e32 vcc, -1, v56
  b9dc: v_mov_b32_e32 v74, v55
  b9e0: v_mov_b32_e32 v70, v54
  b9e4: v_mov_b32_e32 v68, v53
  b9e8: s_xor_b64 s[0:1], vcc, -1
  b9ec: v_cmp_eq_u32_e32 vcc, 0, v6
  b9f0: s_or_b64 s[0:1], s[0:1], vcc
  b9f4: s_waitcnt lgkmcnt(0)
  b9f8: v_mul_legacy_f32_e32 v59, s2, v59
  b9fc: v_mul_legacy_f32_e32 v58, s2, v58
  ba00: v_mul_legacy_f32_e32 v60, s2, v60
  ba04: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  ba0c: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  ba14: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  ba1c: v_fma_f32 v61, v61, v96, 1.0
  ba24: v_rcp_f32_e32 v61, v61
  ba28: v_mul_legacy_f32_e32 v73, v58, v61
  ba2c: v_mul_legacy_f32_e32 v75, v59, v61
  ba30: v_mul_legacy_f32_e32 v76, v60, v61
  ba34: s_and_saveexec_b64 s[0:1], s[0:1]
  ba38: v_cmp_eq_u32_e32 vcc, -1, v56
  ba3c: v_add_f32_e32 v59, v73, v55
  ba40: v_add_f32_e32 v60, v75, v54
  ba44: v_add_f32_e32 v61, v76, v53
  ba48: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  ba50: v_rcp_f32_e32 v58, v58
  ba54: v_mul_legacy_f32_e32 v74, v59, v58
  ba58: v_mul_legacy_f32_e32 v70, v60, v58
  ba5c: v_mul_legacy_f32_e32 v68, v61, v58
  ba60: s_mov_b64 exec, s[0:1]
  ba64: v_cmp_eq_u32_e64 s[0:1], -1, v56
  ba6c: v_cmp_eq_u32_e32 vcc, 0, v7
  ba70: v_mov_b32_e32 v61, v68
  ba74: v_mov_b32_e32 v59, v70
  ba78: v_mov_b32_e32 v58, v74
  ba7c: v_mov_b32_e32 v64, v55
  ba80: v_mov_b32_e32 v62, v54
  ba84: v_mov_b32_e32 v60, v53
  ba88: s_xor_b64 s[0:1], s[0:1], -1
  ba8c: s_or_b64 s[0:1], s[0:1], vcc
  ba90: s_and_saveexec_b64 s[0:1], s[0:1]
  ba94: v_cmp_eq_u32_e32 vcc, -1, v56
  ba98: v_add_f32_e32 v62, v73, v55
  ba9c: v_add_f32_e32 v63, v75, v54
  baa0: v_add_f32_e32 v65, v76, v53
  baa4: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  baac: v_rcp_f32_e32 v60, v60
  bab0: v_mul_legacy_f32_e32 v64, v62, v60
  bab4: v_mul_legacy_f32_e32 v62, v63, v60
  bab8: v_mul_legacy_f32_e32 v60, v65, v60
  babc: s_mov_b64 exec, s[0:1]
  bac0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  bac8: v_cmp_eq_u32_e32 vcc, 0, v8
  bacc: v_mov_b32_e32 v67, v55
  bad0: v_mov_b32_e32 v65, v54
  bad4: v_mov_b32_e32 v63, v53
  bad8: s_xor_b64 s[0:1], s[0:1], -1
  badc: s_or_b64 s[0:1], s[0:1], vcc
  bae0: s_and_saveexec_b64 s[0:1], s[0:1]
  bae4: v_cmp_eq_u32_e32 vcc, -1, v56
  bae8: v_add_f32_e32 v65, v73, v55
  baec: v_add_f32_e32 v66, v75, v54
  baf0: v_add_f32_e32 v69, v76, v53
  baf4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  bafc: v_rcp_f32_e32 v63, v63
  bb00: v_mul_legacy_f32_e32 v67, v65, v63
  bb04: v_mul_legacy_f32_e32 v65, v66, v63
  bb08: v_mul_legacy_f32_e32 v63, v69, v63
  bb0c: s_mov_b64 exec, s[0:1]
  bb10: v_cmp_eq_u32_e64 s[0:1], -1, v56
  bb18: v_cmp_eq_u32_e32 vcc, 0, v9
  bb1c: v_mov_b32_e32 v71, v55
  bb20: v_mov_b32_e32 v69, v54
  bb24: v_mov_b32_e32 v66, v53
  bb28: s_xor_b64 s[0:1], s[0:1], -1
  bb2c: s_or_b64 s[0:1], s[0:1], vcc
  bb30: s_and_saveexec_b64 s[0:1], s[0:1]
  bb34: v_cmp_eq_u32_e32 vcc, -1, v56
  bb38: v_add_f32_e32 v69, v73, v55
  bb3c: v_add_f32_e32 v73, v75, v54
  bb40: v_add_f32_e32 v75, v76, v53
  bb44: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  bb4c: v_rcp_f32_e32 v66, v66
  bb50: v_mul_legacy_f32_e32 v71, v69, v66
  bb54: v_mul_legacy_f32_e32 v69, v73, v66
  bb58: v_mul_legacy_f32_e32 v66, v75, v66
  bb5c: s_mov_b64 exec, s[0:1]
  bb60: v_cmp_eq_u32_e32 vcc, -1, v56
  bb64: v_mov_b32_e32 v73, v52
  bb68: s_xor_b64 s[0:1], vcc, -1
  bb6c: s_and_saveexec_b64 s[0:1], s[0:1]
  bb70: s_cbranch_execz 12                                   ; -> L_bba4
  bb74: s_load_dwordx8 s[16:23], s[72:73], 64
  bb7c: s_waitcnt lgkmcnt(0)
  bb80: image_load v72, [v57,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  bb8c: s_waitcnt vmcnt(0)
  bb90: v_min_f32_e32 v73, 0x461c4000, v72                   ; 0x461c4000=10000f
  bb98: v_cmp_le_f32_e32 vcc, 0, v72
  bb9c: v_cndmask_b32_e32 v73, 0x461c4000, v73, vcc          ; 0x461c4000=10000f
L_bba4:
  bba4: s_mov_b64 exec, s[0:1]
L_bba8:
  bba8: s_andn2_b64 exec, s[78:79], exec
  bbac: s_cbranch_execz 0xd9                                 ; -> L_bf14
  bbb0: v_add_nc_u32_e32 v72, -1, v11
  bbb4: v_mov_b32_e32 v73, v52
  bbb8: v_mov_b32_e32 v58, v55
  bbbc: v_mov_b32_e32 v59, v54
  bbc0: v_mov_b32_e32 v61, v53
  bbc4: v_or_b32_e32 v75, v72, v10
  bbc8: v_mov_b32_e32 v66, v53
  bbcc: v_mov_b32_e32 v63, v53
  bbd0: v_mov_b32_e32 v60, v53
  bbd4: v_mov_b32_e32 v68, v53
  bbd8: v_mov_b32_e32 v69, v54
  bbdc: v_mov_b32_e32 v65, v54
  bbe0: v_mov_b32_e32 v62, v54
  bbe4: v_mov_b32_e32 v70, v54
  bbe8: v_mov_b32_e32 v71, v55
  bbec: v_mov_b32_e32 v67, v55
  bbf0: v_mov_b32_e32 v64, v55
  bbf4: v_mov_b32_e32 v74, v55
  bbf8: s_mov_b64 s[80:81], exec
  bbfc: v_cmpx_lt_i32_e32 -1, v75
  bc00: s_cbranch_execz 0xc4                                 ; -> L_bf14
  bc04: v_cvt_f32_i32_e32 v58, v10
  bc08: v_cvt_f32_i32_e32 v59, v72
  bc0c: v_mov_b32_e32 v73, v52
  bc10: v_mov_b32_e32 v61, v53
  bc14: v_mov_b32_e32 v66, v53
  bc18: v_cmp_gt_f32_e32 vcc, s92, v58
  bc1c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  bc24: v_mov_b32_e32 v58, v55
  bc28: v_mov_b32_e32 v59, v54
  bc2c: v_mov_b32_e32 v63, v53
  bc30: v_mov_b32_e32 v60, v53
  bc34: v_mov_b32_e32 v68, v53
  bc38: v_mov_b32_e32 v69, v54
  bc3c: v_mov_b32_e32 v65, v54
  bc40: v_mov_b32_e32 v62, v54
  bc44: v_mov_b32_e32 v70, v54
  bc48: v_mov_b32_e32 v71, v55
  bc4c: v_mov_b32_e32 v67, v55
  bc50: v_mov_b32_e32 v64, v55
  bc54: v_mov_b32_e32 v74, v55
  bc58: s_and_b64 s[0:1], vcc, s[0:1]
  bc5c: s_and_saveexec_b64 s[82:83], s[0:1]
  bc60: s_cbranch_execz 0xac                                 ; -> L_bf14
  bc64: image_load v64, [v10,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  bc70: v_mov_b32_e32 v73, v52
  bc74: v_mov_b32_e32 v58, v55
  bc78: v_mov_b32_e32 v59, v54
  bc7c: v_mov_b32_e32 v61, v53
  bc80: v_mov_b32_e32 v66, v53
  bc84: v_mov_b32_e32 v63, v53
  bc88: v_mov_b32_e32 v60, v53
  bc8c: v_mov_b32_e32 v68, v53
  bc90: v_mov_b32_e32 v69, v54
  bc94: v_mov_b32_e32 v65, v54
  bc98: v_mov_b32_e32 v62, v54
  bc9c: v_mov_b32_e32 v70, v54
  bca0: v_mov_b32_e32 v71, v55
  bca4: v_mov_b32_e32 v67, v55
  bca8: v_mov_b32_e32 v74, v55
  bcac: s_mov_b64 s[84:85], exec
  bcb0: s_waitcnt vmcnt(0)
  bcb4: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  bcbc: v_mov_b32_e32 v64, v55
  bcc0: v_cmpx_eq_u32_e32 0, v75
  bcc4: s_cbranch_execz 0x93                                 ; -> L_bf14
  bcc8: s_nop 0
  bccc: s_nop 0
  bcd0: s_nop 0
  bcd4: image_load v[74:76], [v10,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  bce0: v_mov_b32_e32 v73, v52
  bce4: v_mov_b32_e32 v58, v55
  bce8: v_mov_b32_e32 v59, v54
  bcec: v_mov_b32_e32 v61, v53
  bcf0: v_mov_b32_e32 v66, v53
  bcf4: v_mov_b32_e32 v63, v53
  bcf8: v_mov_b32_e32 v60, v53
  bcfc: v_mov_b32_e32 v69, v54
  bd00: v_mov_b32_e32 v65, v54
  bd04: v_mov_b32_e32 v62, v54
  bd08: v_mov_b32_e32 v71, v55
  bd0c: v_mov_b32_e32 v67, v55
  bd10: v_mov_b32_e32 v64, v55
  bd14: s_waitcnt vmcnt(0)
  bd18: v_cmp_lg_f32_e32 vcc, 0, v74
  bd1c: v_cmp_lg_f32_e64 s[0:1], 0, v75
  bd24: v_cmp_lg_f32_e64 s[2:3], 0, v76
  bd2c: s_or_b64 s[0:1], vcc, s[0:1]
  bd30: s_or_b64 s[0:1], s[2:3], s[0:1]
  bd34: s_and_saveexec_b64 s[2:3], s[0:1]
  bd38: s_cbranch_execz 0x72                                 ; -> L_bf04
  bd3c: s_buffer_load_dword s16, s[48:51], null
  bd44: v_cmp_eq_u32_e32 vcc, -1, v56
  bd48: s_xor_b64 s[0:1], vcc, -1
  bd4c: v_cmp_eq_u32_e32 vcc, 0, v6
  bd50: s_or_b64 s[0:1], s[0:1], vcc
  bd54: s_waitcnt lgkmcnt(0)
  bd58: v_mul_legacy_f32_e32 v58, s16, v75
  bd5c: v_mul_legacy_f32_e32 v60, s16, v74
  bd60: v_mul_legacy_f32_e32 v61, s16, v76
  bd64: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  bd6c: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  bd74: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  bd7c: v_fma_f32 v59, v59, v96, 1.0
  bd84: v_rcp_f32_e32 v59, v59
  bd88: v_mul_legacy_f32_e32 v70, v58, v59
  bd8c: v_mul_legacy_f32_e32 v73, v61, v59
  bd90: v_mul_legacy_f32_e32 v68, v60, v59
  bd94: v_mov_b32_e32 v58, v55
  bd98: v_mov_b32_e32 v59, v54
  bd9c: v_mov_b32_e32 v61, v53
  bda0: s_and_saveexec_b64 s[0:1], s[0:1]
  bda4: v_cmp_eq_u32_e32 vcc, -1, v56
  bda8: v_add_f32_e32 v59, v70, v54
  bdac: v_add_f32_e32 v61, v73, v53
  bdb0: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  bdb8: v_rcp_f32_e32 v60, v58
  bdbc: v_add_f32_e32 v58, v68, v55
  bdc0: v_mul_legacy_f32_e32 v58, v58, v60
  bdc4: v_mul_legacy_f32_e32 v59, v59, v60
  bdc8: v_mul_legacy_f32_e32 v61, v61, v60
  bdcc: s_mov_b64 exec, s[0:1]
  bdd0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  bdd8: v_cmp_eq_u32_e32 vcc, 0, v7
  bddc: v_mov_b32_e32 v64, v55
  bde0: v_mov_b32_e32 v62, v54
  bde4: v_mov_b32_e32 v60, v53
  bde8: s_xor_b64 s[0:1], s[0:1], -1
  bdec: s_or_b64 s[0:1], s[0:1], vcc
  bdf0: s_and_saveexec_b64 s[0:1], s[0:1]
  bdf4: v_cmp_eq_u32_e32 vcc, -1, v56
  bdf8: v_add_f32_e32 v62, v68, v55
  bdfc: v_add_f32_e32 v63, v70, v54
  be00: v_add_f32_e32 v65, v73, v53
  be04: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  be0c: v_rcp_f32_e32 v60, v60
  be10: v_mul_legacy_f32_e32 v64, v62, v60
  be14: v_mul_legacy_f32_e32 v62, v63, v60
  be18: v_mul_legacy_f32_e32 v60, v65, v60
  be1c: s_mov_b64 exec, s[0:1]
  be20: v_cmp_eq_u32_e64 s[0:1], -1, v56
  be28: v_cmp_eq_u32_e32 vcc, 0, v8
  be2c: v_mov_b32_e32 v67, v55
  be30: v_mov_b32_e32 v65, v54
  be34: v_mov_b32_e32 v63, v53
  be38: s_xor_b64 s[0:1], s[0:1], -1
  be3c: s_or_b64 s[0:1], s[0:1], vcc
  be40: s_and_saveexec_b64 s[0:1], s[0:1]
  be44: v_cmp_eq_u32_e32 vcc, -1, v56
  be48: v_add_f32_e32 v65, v68, v55
  be4c: v_add_f32_e32 v66, v70, v54
  be50: v_add_f32_e32 v69, v73, v53
  be54: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  be5c: v_rcp_f32_e32 v63, v63
  be60: v_mul_legacy_f32_e32 v67, v65, v63
  be64: v_mul_legacy_f32_e32 v65, v66, v63
  be68: v_mul_legacy_f32_e32 v63, v69, v63
  be6c: s_mov_b64 exec, s[0:1]
  be70: v_cmp_eq_u32_e64 s[0:1], -1, v56
  be78: v_cmp_eq_u32_e32 vcc, 0, v9
  be7c: v_mov_b32_e32 v71, v55
  be80: v_mov_b32_e32 v69, v54
  be84: v_mov_b32_e32 v66, v53
  be88: s_xor_b64 s[0:1], s[0:1], -1
  be8c: s_or_b64 s[0:1], s[0:1], vcc
  be90: s_and_saveexec_b64 s[0:1], s[0:1]
  be94: v_cmp_eq_u32_e32 vcc, -1, v56
  be98: v_add_f32_e32 v69, v70, v54
  be9c: v_add_f32_e32 v68, v68, v55
  bea0: v_add_f32_e32 v70, v73, v53
  bea4: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  beac: v_rcp_f32_e32 v66, v66
  beb0: v_mul_legacy_f32_e32 v71, v68, v66
  beb4: v_mul_legacy_f32_e32 v69, v69, v66
  beb8: v_mul_legacy_f32_e32 v66, v70, v66
  bebc: s_mov_b64 exec, s[0:1]
  bec0: v_cmp_eq_u32_e32 vcc, -1, v56
  bec4: v_mov_b32_e32 v73, v52
  bec8: s_xor_b64 s[0:1], vcc, -1
  becc: s_and_saveexec_b64 s[0:1], s[0:1]
  bed0: s_cbranch_execz 12                                   ; -> L_bf04
  bed4: s_load_dwordx8 s[16:23], s[72:73], 64
  bedc: s_waitcnt lgkmcnt(0)
  bee0: image_load v68, [v10,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  beec: s_waitcnt vmcnt(0)
  bef0: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  bef8: v_cmp_le_f32_e32 vcc, 0, v68
  befc: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_bf04:
  bf04: s_mov_b64 exec, s[2:3]
  bf08: v_mov_b32_e32 v68, v61
  bf0c: v_mov_b32_e32 v70, v59
  bf10: v_mov_b32_e32 v74, v58
L_bf14:
  bf14: s_mov_b64 exec, s[78:79]
L_bf18:
  bf18: s_andn2_b64 exec, s[76:77], exec
  bf1c: s_cbranch_execz 0xd9                                 ; -> L_c284
  bf20: v_add_nc_u32_e32 v72, -1, v11
  bf24: v_mov_b32_e32 v73, v52
  bf28: v_mov_b32_e32 v58, v55
  bf2c: v_mov_b32_e32 v59, v54
  bf30: v_mov_b32_e32 v61, v53
  bf34: v_or_b32_e32 v75, v72, v10
  bf38: v_mov_b32_e32 v66, v53
  bf3c: v_mov_b32_e32 v63, v53
  bf40: v_mov_b32_e32 v60, v53
  bf44: v_mov_b32_e32 v68, v53
  bf48: v_mov_b32_e32 v69, v54
  bf4c: v_mov_b32_e32 v65, v54
  bf50: v_mov_b32_e32 v62, v54
  bf54: v_mov_b32_e32 v70, v54
  bf58: v_mov_b32_e32 v71, v55
  bf5c: v_mov_b32_e32 v67, v55
  bf60: v_mov_b32_e32 v64, v55
  bf64: v_mov_b32_e32 v74, v55
  bf68: s_mov_b64 s[78:79], exec
  bf6c: v_cmpx_lt_i32_e32 -1, v75
  bf70: s_cbranch_execz 0xc4                                 ; -> L_c284
  bf74: v_cvt_f32_i32_e32 v58, v10
  bf78: v_cvt_f32_i32_e32 v59, v72
  bf7c: v_mov_b32_e32 v73, v52
  bf80: v_mov_b32_e32 v61, v53
  bf84: v_mov_b32_e32 v66, v53
  bf88: v_cmp_gt_f32_e32 vcc, s92, v58
  bf8c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  bf94: v_mov_b32_e32 v58, v55
  bf98: v_mov_b32_e32 v59, v54
  bf9c: v_mov_b32_e32 v63, v53
  bfa0: v_mov_b32_e32 v60, v53
  bfa4: v_mov_b32_e32 v68, v53
  bfa8: v_mov_b32_e32 v69, v54
  bfac: v_mov_b32_e32 v65, v54
  bfb0: v_mov_b32_e32 v62, v54
  bfb4: v_mov_b32_e32 v70, v54
  bfb8: v_mov_b32_e32 v71, v55
  bfbc: v_mov_b32_e32 v67, v55
  bfc0: v_mov_b32_e32 v64, v55
  bfc4: v_mov_b32_e32 v74, v55
  bfc8: s_and_b64 s[0:1], vcc, s[0:1]
  bfcc: s_and_saveexec_b64 s[80:81], s[0:1]
  bfd0: s_cbranch_execz 0xac                                 ; -> L_c284
  bfd4: image_load v64, [v10,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  bfe0: v_mov_b32_e32 v73, v52
  bfe4: v_mov_b32_e32 v58, v55
  bfe8: v_mov_b32_e32 v59, v54
  bfec: v_mov_b32_e32 v61, v53
  bff0: v_mov_b32_e32 v66, v53
  bff4: v_mov_b32_e32 v63, v53
  bff8: v_mov_b32_e32 v60, v53
  bffc: v_mov_b32_e32 v68, v53
  c000: v_mov_b32_e32 v69, v54
  c004: v_mov_b32_e32 v65, v54
  c008: v_mov_b32_e32 v62, v54
  c00c: v_mov_b32_e32 v70, v54
  c010: v_mov_b32_e32 v71, v55
  c014: v_mov_b32_e32 v67, v55
  c018: v_mov_b32_e32 v74, v55
  c01c: s_mov_b64 s[82:83], exec
  c020: s_waitcnt vmcnt(0)
  c024: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  c02c: v_mov_b32_e32 v64, v55
  c030: v_cmpx_eq_u32_e32 0, v75
  c034: s_cbranch_execz 0x93                                 ; -> L_c284
  c038: s_nop 0
  c03c: s_nop 0
  c040: s_nop 0
  c044: image_load v[74:76], [v10,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  c050: v_mov_b32_e32 v73, v52
  c054: v_mov_b32_e32 v58, v55
  c058: v_mov_b32_e32 v59, v54
  c05c: v_mov_b32_e32 v61, v53
  c060: v_mov_b32_e32 v66, v53
  c064: v_mov_b32_e32 v63, v53
  c068: v_mov_b32_e32 v60, v53
  c06c: v_mov_b32_e32 v69, v54
  c070: v_mov_b32_e32 v65, v54
  c074: v_mov_b32_e32 v62, v54
  c078: v_mov_b32_e32 v71, v55
  c07c: v_mov_b32_e32 v67, v55
  c080: v_mov_b32_e32 v64, v55
  c084: s_waitcnt vmcnt(0)
  c088: v_cmp_lg_f32_e32 vcc, 0, v74
  c08c: v_cmp_lg_f32_e64 s[0:1], 0, v75
  c094: v_cmp_lg_f32_e64 s[2:3], 0, v76
  c09c: s_or_b64 s[0:1], vcc, s[0:1]
  c0a0: s_or_b64 s[0:1], s[2:3], s[0:1]
  c0a4: s_and_saveexec_b64 s[2:3], s[0:1]
  c0a8: s_cbranch_execz 0x72                                 ; -> L_c274
  c0ac: s_buffer_load_dword s16, s[48:51], null
  c0b4: v_cmp_eq_u32_e32 vcc, -1, v56
  c0b8: s_xor_b64 s[0:1], vcc, -1
  c0bc: v_cmp_eq_u32_e32 vcc, 0, v6
  c0c0: s_or_b64 s[0:1], s[0:1], vcc
  c0c4: s_waitcnt lgkmcnt(0)
  c0c8: v_mul_legacy_f32_e32 v58, s16, v75
  c0cc: v_mul_legacy_f32_e32 v60, s16, v74
  c0d0: v_mul_legacy_f32_e32 v61, s16, v76
  c0d4: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  c0dc: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  c0e4: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  c0ec: v_fma_f32 v59, v59, v96, 1.0
  c0f4: v_rcp_f32_e32 v59, v59
  c0f8: v_mul_legacy_f32_e32 v70, v58, v59
  c0fc: v_mul_legacy_f32_e32 v73, v61, v59
  c100: v_mul_legacy_f32_e32 v68, v60, v59
  c104: v_mov_b32_e32 v58, v55
  c108: v_mov_b32_e32 v59, v54
  c10c: v_mov_b32_e32 v61, v53
  c110: s_and_saveexec_b64 s[0:1], s[0:1]
  c114: v_cmp_eq_u32_e32 vcc, -1, v56
  c118: v_add_f32_e32 v59, v70, v54
  c11c: v_add_f32_e32 v61, v73, v53
  c120: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  c128: v_rcp_f32_e32 v60, v58
  c12c: v_add_f32_e32 v58, v68, v55
  c130: v_mul_legacy_f32_e32 v58, v58, v60
  c134: v_mul_legacy_f32_e32 v59, v59, v60
  c138: v_mul_legacy_f32_e32 v61, v61, v60
  c13c: s_mov_b64 exec, s[0:1]
  c140: v_cmp_eq_u32_e64 s[0:1], -1, v56
  c148: v_cmp_eq_u32_e32 vcc, 0, v7
  c14c: v_mov_b32_e32 v64, v55
  c150: v_mov_b32_e32 v62, v54
  c154: v_mov_b32_e32 v60, v53
  c158: s_xor_b64 s[0:1], s[0:1], -1
  c15c: s_or_b64 s[0:1], s[0:1], vcc
  c160: s_and_saveexec_b64 s[0:1], s[0:1]
  c164: v_cmp_eq_u32_e32 vcc, -1, v56
  c168: v_add_f32_e32 v62, v68, v55
  c16c: v_add_f32_e32 v63, v70, v54
  c170: v_add_f32_e32 v65, v73, v53
  c174: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  c17c: v_rcp_f32_e32 v60, v60
  c180: v_mul_legacy_f32_e32 v64, v62, v60
  c184: v_mul_legacy_f32_e32 v62, v63, v60
  c188: v_mul_legacy_f32_e32 v60, v65, v60
  c18c: s_mov_b64 exec, s[0:1]
  c190: v_cmp_eq_u32_e64 s[0:1], -1, v56
  c198: v_cmp_eq_u32_e32 vcc, 0, v8
  c19c: v_mov_b32_e32 v67, v55
  c1a0: v_mov_b32_e32 v65, v54
  c1a4: v_mov_b32_e32 v63, v53
  c1a8: s_xor_b64 s[0:1], s[0:1], -1
  c1ac: s_or_b64 s[0:1], s[0:1], vcc
  c1b0: s_and_saveexec_b64 s[0:1], s[0:1]
  c1b4: v_cmp_eq_u32_e32 vcc, -1, v56
  c1b8: v_add_f32_e32 v65, v68, v55
  c1bc: v_add_f32_e32 v66, v70, v54
  c1c0: v_add_f32_e32 v69, v73, v53
  c1c4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  c1cc: v_rcp_f32_e32 v63, v63
  c1d0: v_mul_legacy_f32_e32 v67, v65, v63
  c1d4: v_mul_legacy_f32_e32 v65, v66, v63
  c1d8: v_mul_legacy_f32_e32 v63, v69, v63
  c1dc: s_mov_b64 exec, s[0:1]
  c1e0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  c1e8: v_cmp_eq_u32_e32 vcc, 0, v9
  c1ec: v_mov_b32_e32 v71, v55
  c1f0: v_mov_b32_e32 v69, v54
  c1f4: v_mov_b32_e32 v66, v53
  c1f8: s_xor_b64 s[0:1], s[0:1], -1
  c1fc: s_or_b64 s[0:1], s[0:1], vcc
  c200: s_and_saveexec_b64 s[0:1], s[0:1]
  c204: v_cmp_eq_u32_e32 vcc, -1, v56
  c208: v_add_f32_e32 v69, v70, v54
  c20c: v_add_f32_e32 v68, v68, v55
  c210: v_add_f32_e32 v70, v73, v53
  c214: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  c21c: v_rcp_f32_e32 v66, v66
  c220: v_mul_legacy_f32_e32 v71, v68, v66
  c224: v_mul_legacy_f32_e32 v69, v69, v66
  c228: v_mul_legacy_f32_e32 v66, v70, v66
  c22c: s_mov_b64 exec, s[0:1]
  c230: v_cmp_eq_u32_e32 vcc, -1, v56
  c234: v_mov_b32_e32 v73, v52
  c238: s_xor_b64 s[0:1], vcc, -1
  c23c: s_and_saveexec_b64 s[0:1], s[0:1]
  c240: s_cbranch_execz 12                                   ; -> L_c274
  c244: s_load_dwordx8 s[16:23], s[72:73], 64
  c24c: s_waitcnt lgkmcnt(0)
  c250: image_load v68, [v10,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  c25c: s_waitcnt vmcnt(0)
  c260: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  c268: v_cmp_le_f32_e32 vcc, 0, v68
  c26c: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_c274:
  c274: s_mov_b64 exec, s[2:3]
  c278: v_mov_b32_e32 v68, v61
  c27c: v_mov_b32_e32 v70, v59
  c280: v_mov_b32_e32 v74, v58
L_c284:
  c284: s_mov_b64 exec, s[46:47]
L_c288:
  c288: s_andn2_b64 exec, s[44:45], exec
  c28c: s_cbranch_execz 0x402                                ; -> L_d298
  c290: v_or_b32_e32 v58, v72, v57
  c294: s_mov_b64 s[46:47], exec
  c298: v_cmpx_gt_i32_e32 0, v58
  c29c: s_cbranch_execz 0xda                                 ; -> L_c608
  c2a0: v_add_nc_u32_e32 v72, -1, v11
  c2a4: v_mov_b32_e32 v73, v52
  c2a8: v_mov_b32_e32 v58, v55
  c2ac: v_mov_b32_e32 v59, v54
  c2b0: v_mov_b32_e32 v61, v53
  c2b4: v_or_b32_e32 v75, v72, v10
  c2b8: v_mov_b32_e32 v66, v53
  c2bc: v_mov_b32_e32 v63, v53
  c2c0: v_mov_b32_e32 v60, v53
  c2c4: v_mov_b32_e32 v68, v53
  c2c8: v_mov_b32_e32 v69, v54
  c2cc: v_mov_b32_e32 v65, v54
  c2d0: v_mov_b32_e32 v62, v54
  c2d4: v_mov_b32_e32 v70, v54
  c2d8: v_mov_b32_e32 v71, v55
  c2dc: v_mov_b32_e32 v67, v55
  c2e0: v_mov_b32_e32 v64, v55
  c2e4: v_mov_b32_e32 v74, v55
  c2e8: s_mov_b64 s[60:61], exec
  c2ec: v_cmpx_lt_i32_e32 -1, v75
  c2f0: s_cbranch_execz 0xc4                                 ; -> L_c604
  c2f4: v_cvt_f32_i32_e32 v58, v10
  c2f8: v_cvt_f32_i32_e32 v59, v72
  c2fc: v_mov_b32_e32 v73, v52
  c300: v_mov_b32_e32 v61, v53
  c304: v_mov_b32_e32 v66, v53
  c308: v_cmp_gt_f32_e32 vcc, s92, v58
  c30c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  c314: v_mov_b32_e32 v58, v55
  c318: v_mov_b32_e32 v59, v54
  c31c: v_mov_b32_e32 v63, v53
  c320: v_mov_b32_e32 v60, v53
  c324: v_mov_b32_e32 v68, v53
  c328: v_mov_b32_e32 v69, v54
  c32c: v_mov_b32_e32 v65, v54
  c330: v_mov_b32_e32 v62, v54
  c334: v_mov_b32_e32 v70, v54
  c338: v_mov_b32_e32 v71, v55
  c33c: v_mov_b32_e32 v67, v55
  c340: v_mov_b32_e32 v64, v55
  c344: v_mov_b32_e32 v74, v55
  c348: s_and_b64 s[0:1], vcc, s[0:1]
  c34c: s_and_saveexec_b64 s[74:75], s[0:1]
  c350: s_cbranch_execz 0xac                                 ; -> L_c604
  c354: image_load v64, [v10,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  c360: v_mov_b32_e32 v73, v52
  c364: v_mov_b32_e32 v58, v55
  c368: v_mov_b32_e32 v59, v54
  c36c: v_mov_b32_e32 v61, v53
  c370: v_mov_b32_e32 v66, v53
  c374: v_mov_b32_e32 v63, v53
  c378: v_mov_b32_e32 v60, v53
  c37c: v_mov_b32_e32 v68, v53
  c380: v_mov_b32_e32 v69, v54
  c384: v_mov_b32_e32 v65, v54
  c388: v_mov_b32_e32 v62, v54
  c38c: v_mov_b32_e32 v70, v54
  c390: v_mov_b32_e32 v71, v55
  c394: v_mov_b32_e32 v67, v55
  c398: v_mov_b32_e32 v74, v55
  c39c: s_mov_b64 s[76:77], exec
  c3a0: s_waitcnt vmcnt(0)
  c3a4: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  c3ac: v_mov_b32_e32 v64, v55
  c3b0: v_cmpx_eq_u32_e32 0, v75
  c3b4: s_cbranch_execz 0x93                                 ; -> L_c604
  c3b8: s_nop 0
  c3bc: s_nop 0
  c3c0: s_nop 0
  c3c4: image_load v[74:76], [v10,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  c3d0: v_mov_b32_e32 v73, v52
  c3d4: v_mov_b32_e32 v58, v55
  c3d8: v_mov_b32_e32 v59, v54
  c3dc: v_mov_b32_e32 v61, v53
  c3e0: v_mov_b32_e32 v66, v53
  c3e4: v_mov_b32_e32 v63, v53
  c3e8: v_mov_b32_e32 v60, v53
  c3ec: v_mov_b32_e32 v69, v54
  c3f0: v_mov_b32_e32 v65, v54
  c3f4: v_mov_b32_e32 v62, v54
  c3f8: v_mov_b32_e32 v71, v55
  c3fc: v_mov_b32_e32 v67, v55
  c400: v_mov_b32_e32 v64, v55
  c404: s_waitcnt vmcnt(0)
  c408: v_cmp_lg_f32_e32 vcc, 0, v74
  c40c: v_cmp_lg_f32_e64 s[0:1], 0, v75
  c414: v_cmp_lg_f32_e64 s[2:3], 0, v76
  c41c: s_or_b64 s[0:1], vcc, s[0:1]
  c420: s_or_b64 s[0:1], s[2:3], s[0:1]
  c424: s_and_saveexec_b64 s[2:3], s[0:1]
  c428: s_cbranch_execz 0x72                                 ; -> L_c5f4
  c42c: s_buffer_load_dword s16, s[48:51], null
  c434: v_cmp_eq_u32_e32 vcc, -1, v56
  c438: s_xor_b64 s[0:1], vcc, -1
  c43c: v_cmp_eq_u32_e32 vcc, 0, v6
  c440: s_or_b64 s[0:1], s[0:1], vcc
  c444: s_waitcnt lgkmcnt(0)
  c448: v_mul_legacy_f32_e32 v58, s16, v75
  c44c: v_mul_legacy_f32_e32 v60, s16, v74
  c450: v_mul_legacy_f32_e32 v61, s16, v76
  c454: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  c45c: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  c464: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  c46c: v_fma_f32 v59, v59, v96, 1.0
  c474: v_rcp_f32_e32 v59, v59
  c478: v_mul_legacy_f32_e32 v70, v58, v59
  c47c: v_mul_legacy_f32_e32 v73, v61, v59
  c480: v_mul_legacy_f32_e32 v68, v60, v59
  c484: v_mov_b32_e32 v58, v55
  c488: v_mov_b32_e32 v59, v54
  c48c: v_mov_b32_e32 v61, v53
  c490: s_and_saveexec_b64 s[0:1], s[0:1]
  c494: v_cmp_eq_u32_e32 vcc, -1, v56
  c498: v_add_f32_e32 v59, v70, v54
  c49c: v_add_f32_e32 v61, v73, v53
  c4a0: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  c4a8: v_rcp_f32_e32 v60, v58
  c4ac: v_add_f32_e32 v58, v68, v55
  c4b0: v_mul_legacy_f32_e32 v58, v58, v60
  c4b4: v_mul_legacy_f32_e32 v59, v59, v60
  c4b8: v_mul_legacy_f32_e32 v61, v61, v60
  c4bc: s_mov_b64 exec, s[0:1]
  c4c0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  c4c8: v_cmp_eq_u32_e32 vcc, 0, v7
  c4cc: v_mov_b32_e32 v64, v55
  c4d0: v_mov_b32_e32 v62, v54
  c4d4: v_mov_b32_e32 v60, v53
  c4d8: s_xor_b64 s[0:1], s[0:1], -1
  c4dc: s_or_b64 s[0:1], s[0:1], vcc
  c4e0: s_and_saveexec_b64 s[0:1], s[0:1]
  c4e4: v_cmp_eq_u32_e32 vcc, -1, v56
  c4e8: v_add_f32_e32 v62, v68, v55
  c4ec: v_add_f32_e32 v63, v70, v54
  c4f0: v_add_f32_e32 v65, v73, v53
  c4f4: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  c4fc: v_rcp_f32_e32 v60, v60
  c500: v_mul_legacy_f32_e32 v64, v62, v60
  c504: v_mul_legacy_f32_e32 v62, v63, v60
  c508: v_mul_legacy_f32_e32 v60, v65, v60
  c50c: s_mov_b64 exec, s[0:1]
  c510: v_cmp_eq_u32_e64 s[0:1], -1, v56
  c518: v_cmp_eq_u32_e32 vcc, 0, v8
  c51c: v_mov_b32_e32 v67, v55
  c520: v_mov_b32_e32 v65, v54
  c524: v_mov_b32_e32 v63, v53
  c528: s_xor_b64 s[0:1], s[0:1], -1
  c52c: s_or_b64 s[0:1], s[0:1], vcc
  c530: s_and_saveexec_b64 s[0:1], s[0:1]
  c534: v_cmp_eq_u32_e32 vcc, -1, v56
  c538: v_add_f32_e32 v65, v68, v55
  c53c: v_add_f32_e32 v66, v70, v54
  c540: v_add_f32_e32 v69, v73, v53
  c544: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  c54c: v_rcp_f32_e32 v63, v63
  c550: v_mul_legacy_f32_e32 v67, v65, v63
  c554: v_mul_legacy_f32_e32 v65, v66, v63
  c558: v_mul_legacy_f32_e32 v63, v69, v63
  c55c: s_mov_b64 exec, s[0:1]
  c560: v_cmp_eq_u32_e64 s[0:1], -1, v56
  c568: v_cmp_eq_u32_e32 vcc, 0, v9
  c56c: v_mov_b32_e32 v71, v55
  c570: v_mov_b32_e32 v69, v54
  c574: v_mov_b32_e32 v66, v53
  c578: s_xor_b64 s[0:1], s[0:1], -1
  c57c: s_or_b64 s[0:1], s[0:1], vcc
  c580: s_and_saveexec_b64 s[0:1], s[0:1]
  c584: v_cmp_eq_u32_e32 vcc, -1, v56
  c588: v_add_f32_e32 v69, v70, v54
  c58c: v_add_f32_e32 v68, v68, v55
  c590: v_add_f32_e32 v70, v73, v53
  c594: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  c59c: v_rcp_f32_e32 v66, v66
  c5a0: v_mul_legacy_f32_e32 v71, v68, v66
  c5a4: v_mul_legacy_f32_e32 v69, v69, v66
  c5a8: v_mul_legacy_f32_e32 v66, v70, v66
  c5ac: s_mov_b64 exec, s[0:1]
  c5b0: v_cmp_eq_u32_e32 vcc, -1, v56
  c5b4: v_mov_b32_e32 v73, v52
  c5b8: s_xor_b64 s[0:1], vcc, -1
  c5bc: s_and_saveexec_b64 s[0:1], s[0:1]
  c5c0: s_cbranch_execz 12                                   ; -> L_c5f4
  c5c4: s_load_dwordx8 s[16:23], s[72:73], 64
  c5cc: s_waitcnt lgkmcnt(0)
  c5d0: image_load v68, [v10,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  c5dc: s_waitcnt vmcnt(0)
  c5e0: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  c5e8: v_cmp_le_f32_e32 vcc, 0, v68
  c5ec: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_c5f4:
  c5f4: s_mov_b64 exec, s[2:3]
  c5f8: v_mov_b32_e32 v68, v61
  c5fc: v_mov_b32_e32 v70, v59
  c600: v_mov_b32_e32 v74, v58
L_c604:
  c604: s_mov_b64 exec, s[60:61]
L_c608:
  c608: s_andn2_b64 exec, s[46:47], exec
  c60c: s_cbranch_execz 0x322                                ; -> L_d298
  c610: v_cvt_f32_i32_e32 v58, v57
  c614: v_cvt_f32_i32_e32 v59, v72
  c618: v_cmp_le_f32_e32 vcc, s92, v58
  c61c: v_cmp_le_f32_e64 s[0:1], s93, v59
  c624: s_or_b64 s[0:1], vcc, s[0:1]
  c628: s_and_saveexec_b64 s[60:61], s[0:1]
  c62c: s_cbranch_execz 0xda                                 ; -> L_c998
  c630: v_add_nc_u32_e32 v72, -1, v11
  c634: v_mov_b32_e32 v73, v52
  c638: v_mov_b32_e32 v58, v55
  c63c: v_mov_b32_e32 v59, v54
  c640: v_mov_b32_e32 v61, v53
  c644: v_or_b32_e32 v75, v72, v10
  c648: v_mov_b32_e32 v66, v53
  c64c: v_mov_b32_e32 v63, v53
  c650: v_mov_b32_e32 v60, v53
  c654: v_mov_b32_e32 v68, v53
  c658: v_mov_b32_e32 v69, v54
  c65c: v_mov_b32_e32 v65, v54
  c660: v_mov_b32_e32 v62, v54
  c664: v_mov_b32_e32 v70, v54
  c668: v_mov_b32_e32 v71, v55
  c66c: v_mov_b32_e32 v67, v55
  c670: v_mov_b32_e32 v64, v55
  c674: v_mov_b32_e32 v74, v55
  c678: s_mov_b64 s[74:75], exec
  c67c: v_cmpx_lt_i32_e32 -1, v75
  c680: s_cbranch_execz 0xc4                                 ; -> L_c994
  c684: v_cvt_f32_i32_e32 v58, v10
  c688: v_cvt_f32_i32_e32 v59, v72
  c68c: v_mov_b32_e32 v73, v52
  c690: v_mov_b32_e32 v61, v53
  c694: v_mov_b32_e32 v66, v53
  c698: v_cmp_gt_f32_e32 vcc, s92, v58
  c69c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  c6a4: v_mov_b32_e32 v58, v55
  c6a8: v_mov_b32_e32 v59, v54
  c6ac: v_mov_b32_e32 v63, v53
  c6b0: v_mov_b32_e32 v60, v53
  c6b4: v_mov_b32_e32 v68, v53
  c6b8: v_mov_b32_e32 v69, v54
  c6bc: v_mov_b32_e32 v65, v54
  c6c0: v_mov_b32_e32 v62, v54
  c6c4: v_mov_b32_e32 v70, v54
  c6c8: v_mov_b32_e32 v71, v55
  c6cc: v_mov_b32_e32 v67, v55
  c6d0: v_mov_b32_e32 v64, v55
  c6d4: v_mov_b32_e32 v74, v55
  c6d8: s_and_b64 s[0:1], vcc, s[0:1]
  c6dc: s_and_saveexec_b64 s[76:77], s[0:1]
  c6e0: s_cbranch_execz 0xac                                 ; -> L_c994
  c6e4: image_load v64, [v10,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  c6f0: v_mov_b32_e32 v73, v52
  c6f4: v_mov_b32_e32 v58, v55
  c6f8: v_mov_b32_e32 v59, v54
  c6fc: v_mov_b32_e32 v61, v53
  c700: v_mov_b32_e32 v66, v53
  c704: v_mov_b32_e32 v63, v53
  c708: v_mov_b32_e32 v60, v53
  c70c: v_mov_b32_e32 v68, v53
  c710: v_mov_b32_e32 v69, v54
  c714: v_mov_b32_e32 v65, v54
  c718: v_mov_b32_e32 v62, v54
  c71c: v_mov_b32_e32 v70, v54
  c720: v_mov_b32_e32 v71, v55
  c724: v_mov_b32_e32 v67, v55
  c728: v_mov_b32_e32 v74, v55
  c72c: s_mov_b64 s[78:79], exec
  c730: s_waitcnt vmcnt(0)
  c734: v_and_b32_e32 v75, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  c73c: v_mov_b32_e32 v64, v55
  c740: v_cmpx_eq_u32_e32 0, v75
  c744: s_cbranch_execz 0x93                                 ; -> L_c994
  c748: s_nop 0
  c74c: s_nop 0
  c750: s_nop 0
  c754: image_load v[74:76], [v10,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  c760: v_mov_b32_e32 v73, v52
  c764: v_mov_b32_e32 v58, v55
  c768: v_mov_b32_e32 v59, v54
  c76c: v_mov_b32_e32 v61, v53
  c770: v_mov_b32_e32 v66, v53
  c774: v_mov_b32_e32 v63, v53
  c778: v_mov_b32_e32 v60, v53
  c77c: v_mov_b32_e32 v69, v54
  c780: v_mov_b32_e32 v65, v54
  c784: v_mov_b32_e32 v62, v54
  c788: v_mov_b32_e32 v71, v55
  c78c: v_mov_b32_e32 v67, v55
  c790: v_mov_b32_e32 v64, v55
  c794: s_waitcnt vmcnt(0)
  c798: v_cmp_lg_f32_e32 vcc, 0, v74
  c79c: v_cmp_lg_f32_e64 s[0:1], 0, v75
  c7a4: v_cmp_lg_f32_e64 s[2:3], 0, v76
  c7ac: s_or_b64 s[0:1], vcc, s[0:1]
  c7b0: s_or_b64 s[0:1], s[2:3], s[0:1]
  c7b4: s_and_saveexec_b64 s[2:3], s[0:1]
  c7b8: s_cbranch_execz 0x72                                 ; -> L_c984
  c7bc: s_buffer_load_dword s16, s[48:51], null
  c7c4: v_cmp_eq_u32_e32 vcc, -1, v56
  c7c8: s_xor_b64 s[0:1], vcc, -1
  c7cc: v_cmp_eq_u32_e32 vcc, 0, v6
  c7d0: s_or_b64 s[0:1], s[0:1], vcc
  c7d4: s_waitcnt lgkmcnt(0)
  c7d8: v_mul_legacy_f32_e32 v58, s16, v75
  c7dc: v_mul_legacy_f32_e32 v60, s16, v74
  c7e0: v_mul_legacy_f32_e32 v61, s16, v76
  c7e4: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  c7ec: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  c7f4: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  c7fc: v_fma_f32 v59, v59, v96, 1.0
  c804: v_rcp_f32_e32 v59, v59
  c808: v_mul_legacy_f32_e32 v70, v58, v59
  c80c: v_mul_legacy_f32_e32 v73, v61, v59
  c810: v_mul_legacy_f32_e32 v68, v60, v59
  c814: v_mov_b32_e32 v58, v55
  c818: v_mov_b32_e32 v59, v54
  c81c: v_mov_b32_e32 v61, v53
  c820: s_and_saveexec_b64 s[0:1], s[0:1]
  c824: v_cmp_eq_u32_e32 vcc, -1, v56
  c828: v_add_f32_e32 v59, v70, v54
  c82c: v_add_f32_e32 v61, v73, v53
  c830: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  c838: v_rcp_f32_e32 v60, v58
  c83c: v_add_f32_e32 v58, v68, v55
  c840: v_mul_legacy_f32_e32 v58, v58, v60
  c844: v_mul_legacy_f32_e32 v59, v59, v60
  c848: v_mul_legacy_f32_e32 v61, v61, v60
  c84c: s_mov_b64 exec, s[0:1]
  c850: v_cmp_eq_u32_e64 s[0:1], -1, v56
  c858: v_cmp_eq_u32_e32 vcc, 0, v7
  c85c: v_mov_b32_e32 v64, v55
  c860: v_mov_b32_e32 v62, v54
  c864: v_mov_b32_e32 v60, v53
  c868: s_xor_b64 s[0:1], s[0:1], -1
  c86c: s_or_b64 s[0:1], s[0:1], vcc
  c870: s_and_saveexec_b64 s[0:1], s[0:1]
  c874: v_cmp_eq_u32_e32 vcc, -1, v56
  c878: v_add_f32_e32 v62, v68, v55
  c87c: v_add_f32_e32 v63, v70, v54
  c880: v_add_f32_e32 v65, v73, v53
  c884: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  c88c: v_rcp_f32_e32 v60, v60
  c890: v_mul_legacy_f32_e32 v64, v62, v60
  c894: v_mul_legacy_f32_e32 v62, v63, v60
  c898: v_mul_legacy_f32_e32 v60, v65, v60
  c89c: s_mov_b64 exec, s[0:1]
  c8a0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  c8a8: v_cmp_eq_u32_e32 vcc, 0, v8
  c8ac: v_mov_b32_e32 v67, v55
  c8b0: v_mov_b32_e32 v65, v54
  c8b4: v_mov_b32_e32 v63, v53
  c8b8: s_xor_b64 s[0:1], s[0:1], -1
  c8bc: s_or_b64 s[0:1], s[0:1], vcc
  c8c0: s_and_saveexec_b64 s[0:1], s[0:1]
  c8c4: v_cmp_eq_u32_e32 vcc, -1, v56
  c8c8: v_add_f32_e32 v65, v68, v55
  c8cc: v_add_f32_e32 v66, v70, v54
  c8d0: v_add_f32_e32 v69, v73, v53
  c8d4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  c8dc: v_rcp_f32_e32 v63, v63
  c8e0: v_mul_legacy_f32_e32 v67, v65, v63
  c8e4: v_mul_legacy_f32_e32 v65, v66, v63
  c8e8: v_mul_legacy_f32_e32 v63, v69, v63
  c8ec: s_mov_b64 exec, s[0:1]
  c8f0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  c8f8: v_cmp_eq_u32_e32 vcc, 0, v9
  c8fc: v_mov_b32_e32 v71, v55
  c900: v_mov_b32_e32 v69, v54
  c904: v_mov_b32_e32 v66, v53
  c908: s_xor_b64 s[0:1], s[0:1], -1
  c90c: s_or_b64 s[0:1], s[0:1], vcc
  c910: s_and_saveexec_b64 s[0:1], s[0:1]
  c914: v_cmp_eq_u32_e32 vcc, -1, v56
  c918: v_add_f32_e32 v69, v70, v54
  c91c: v_add_f32_e32 v68, v68, v55
  c920: v_add_f32_e32 v70, v73, v53
  c924: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  c92c: v_rcp_f32_e32 v66, v66
  c930: v_mul_legacy_f32_e32 v71, v68, v66
  c934: v_mul_legacy_f32_e32 v69, v69, v66
  c938: v_mul_legacy_f32_e32 v66, v70, v66
  c93c: s_mov_b64 exec, s[0:1]
  c940: v_cmp_eq_u32_e32 vcc, -1, v56
  c944: v_mov_b32_e32 v73, v52
  c948: s_xor_b64 s[0:1], vcc, -1
  c94c: s_and_saveexec_b64 s[0:1], s[0:1]
  c950: s_cbranch_execz 12                                   ; -> L_c984
  c954: s_load_dwordx8 s[16:23], s[72:73], 64
  c95c: s_waitcnt lgkmcnt(0)
  c960: image_load v68, [v10,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  c96c: s_waitcnt vmcnt(0)
  c970: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  c978: v_cmp_le_f32_e32 vcc, 0, v68
  c97c: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_c984:
  c984: s_mov_b64 exec, s[2:3]
  c988: v_mov_b32_e32 v68, v61
  c98c: v_mov_b32_e32 v70, v59
  c990: v_mov_b32_e32 v74, v58
L_c994:
  c994: s_mov_b64 exec, s[74:75]
L_c998:
  c998: s_andn2_b64 exec, s[60:61], exec
  c99c: s_cbranch_execz 0x23e                                ; -> L_d298
  c9a0: image_load v58, [v57,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  c9ac: s_mov_b64 s[74:75], exec
  c9b0: s_waitcnt vmcnt(0)
  c9b4: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  c9bc: v_cmpx_eq_u32_e32 0, v58
  c9c0: s_cbranch_execz 0x162                                ; -> L_cf4c
  c9c4: s_nop 0
  c9c8: s_nop 0
  c9cc: s_nop 0
  c9d0: image_load v[58:60], [v57,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  c9dc: s_waitcnt vmcnt(0)
  c9e0: v_cmp_lg_f32_e32 vcc, 0, v58
  c9e4: v_cmp_lg_f32_e64 s[0:1], 0, v59
  c9ec: v_cmp_lg_f32_e64 s[2:3], 0, v60
  c9f4: s_or_b64 s[0:1], vcc, s[0:1]
  c9f8: s_or_b64 s[0:1], s[2:3], s[0:1]
  c9fc: s_and_saveexec_b64 s[76:77], s[0:1]
  ca00: s_cbranch_execz 0x76                                 ; -> L_cbdc
  ca04: s_buffer_load_dword s2, s[48:51], null
  ca0c: v_cmp_eq_u32_e32 vcc, -1, v56
  ca10: v_mov_b32_e32 v74, v55
  ca14: v_mov_b32_e32 v70, v54
  ca18: v_mov_b32_e32 v68, v53
  ca1c: s_xor_b64 s[0:1], vcc, -1
  ca20: v_cmp_eq_u32_e32 vcc, 0, v6
  ca24: s_or_b64 s[0:1], s[0:1], vcc
  ca28: s_waitcnt lgkmcnt(0)
  ca2c: v_mul_legacy_f32_e32 v59, s2, v59
  ca30: v_mul_legacy_f32_e32 v58, s2, v58
  ca34: v_mul_legacy_f32_e32 v60, s2, v60
  ca38: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  ca40: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  ca48: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  ca50: v_fma_f32 v61, v61, v96, 1.0
  ca58: v_rcp_f32_e32 v61, v61
  ca5c: v_mul_legacy_f32_e32 v73, v58, v61
  ca60: v_mul_legacy_f32_e32 v75, v59, v61
  ca64: v_mul_legacy_f32_e32 v76, v60, v61
  ca68: s_and_saveexec_b64 s[0:1], s[0:1]
  ca6c: v_cmp_eq_u32_e32 vcc, -1, v56
  ca70: v_add_f32_e32 v59, v73, v55
  ca74: v_add_f32_e32 v60, v75, v54
  ca78: v_add_f32_e32 v61, v76, v53
  ca7c: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  ca84: v_rcp_f32_e32 v58, v58
  ca88: v_mul_legacy_f32_e32 v74, v59, v58
  ca8c: v_mul_legacy_f32_e32 v70, v60, v58
  ca90: v_mul_legacy_f32_e32 v68, v61, v58
  ca94: s_mov_b64 exec, s[0:1]
  ca98: v_cmp_eq_u32_e64 s[0:1], -1, v56
  caa0: v_cmp_eq_u32_e32 vcc, 0, v7
  caa4: v_mov_b32_e32 v61, v68
  caa8: v_mov_b32_e32 v59, v70
  caac: v_mov_b32_e32 v58, v74
  cab0: v_mov_b32_e32 v64, v55
  cab4: v_mov_b32_e32 v62, v54
  cab8: v_mov_b32_e32 v60, v53
  cabc: s_xor_b64 s[0:1], s[0:1], -1
  cac0: s_or_b64 s[0:1], s[0:1], vcc
  cac4: s_and_saveexec_b64 s[0:1], s[0:1]
  cac8: v_cmp_eq_u32_e32 vcc, -1, v56
  cacc: v_add_f32_e32 v62, v73, v55
  cad0: v_add_f32_e32 v63, v75, v54
  cad4: v_add_f32_e32 v65, v76, v53
  cad8: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  cae0: v_rcp_f32_e32 v60, v60
  cae4: v_mul_legacy_f32_e32 v64, v62, v60
  cae8: v_mul_legacy_f32_e32 v62, v63, v60
  caec: v_mul_legacy_f32_e32 v60, v65, v60
  caf0: s_mov_b64 exec, s[0:1]
  caf4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  cafc: v_cmp_eq_u32_e32 vcc, 0, v8
  cb00: v_mov_b32_e32 v67, v55
  cb04: v_mov_b32_e32 v65, v54
  cb08: v_mov_b32_e32 v63, v53
  cb0c: s_xor_b64 s[0:1], s[0:1], -1
  cb10: s_or_b64 s[0:1], s[0:1], vcc
  cb14: s_and_saveexec_b64 s[0:1], s[0:1]
  cb18: v_cmp_eq_u32_e32 vcc, -1, v56
  cb1c: v_add_f32_e32 v65, v73, v55
  cb20: v_add_f32_e32 v66, v75, v54
  cb24: v_add_f32_e32 v69, v76, v53
  cb28: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  cb30: v_rcp_f32_e32 v63, v63
  cb34: v_mul_legacy_f32_e32 v67, v65, v63
  cb38: v_mul_legacy_f32_e32 v65, v66, v63
  cb3c: v_mul_legacy_f32_e32 v63, v69, v63
  cb40: s_mov_b64 exec, s[0:1]
  cb44: v_cmp_eq_u32_e64 s[0:1], -1, v56
  cb4c: v_cmp_eq_u32_e32 vcc, 0, v9
  cb50: v_mov_b32_e32 v71, v55
  cb54: v_mov_b32_e32 v69, v54
  cb58: v_mov_b32_e32 v66, v53
  cb5c: s_xor_b64 s[0:1], s[0:1], -1
  cb60: s_or_b64 s[0:1], s[0:1], vcc
  cb64: s_and_saveexec_b64 s[0:1], s[0:1]
  cb68: v_cmp_eq_u32_e32 vcc, -1, v56
  cb6c: v_add_f32_e32 v69, v73, v55
  cb70: v_add_f32_e32 v73, v75, v54
  cb74: v_add_f32_e32 v75, v76, v53
  cb78: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  cb80: v_rcp_f32_e32 v66, v66
  cb84: v_mul_legacy_f32_e32 v71, v69, v66
  cb88: v_mul_legacy_f32_e32 v69, v73, v66
  cb8c: v_mul_legacy_f32_e32 v66, v75, v66
  cb90: s_mov_b64 exec, s[0:1]
  cb94: v_cmp_eq_u32_e32 vcc, -1, v56
  cb98: v_mov_b32_e32 v73, v52
  cb9c: s_xor_b64 s[0:1], vcc, -1
  cba0: s_and_saveexec_b64 s[0:1], s[0:1]
  cba4: s_cbranch_execz 12                                   ; -> L_cbd8
  cba8: s_load_dwordx8 s[16:23], s[72:73], 64
  cbb0: s_waitcnt lgkmcnt(0)
  cbb4: image_load v57, [v57,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  cbc0: s_waitcnt vmcnt(0)
  cbc4: v_min_f32_e32 v72, 0x461c4000, v57                   ; 0x461c4000=10000f
  cbcc: v_cmp_le_f32_e32 vcc, 0, v57
  cbd0: v_cndmask_b32_e32 v73, 0x461c4000, v72, vcc          ; 0x461c4000=10000f
L_cbd8:
  cbd8: s_mov_b64 exec, s[0:1]
L_cbdc:
  cbdc: s_andn2_b64 exec, s[76:77], exec
  cbe0: s_cbranch_execz 0xd9                                 ; -> L_cf48
  cbe4: v_add_nc_u32_e32 v57, -1, v11
  cbe8: v_mov_b32_e32 v73, v52
  cbec: v_mov_b32_e32 v58, v55
  cbf0: v_mov_b32_e32 v59, v54
  cbf4: v_mov_b32_e32 v61, v53
  cbf8: v_or_b32_e32 v72, v57, v10
  cbfc: v_mov_b32_e32 v66, v53
  cc00: v_mov_b32_e32 v63, v53
  cc04: v_mov_b32_e32 v60, v53
  cc08: v_mov_b32_e32 v68, v53
  cc0c: v_mov_b32_e32 v69, v54
  cc10: v_mov_b32_e32 v65, v54
  cc14: v_mov_b32_e32 v62, v54
  cc18: v_mov_b32_e32 v70, v54
  cc1c: v_mov_b32_e32 v71, v55
  cc20: v_mov_b32_e32 v67, v55
  cc24: v_mov_b32_e32 v64, v55
  cc28: v_mov_b32_e32 v74, v55
  cc2c: s_mov_b64 s[78:79], exec
  cc30: v_cmpx_lt_i32_e32 -1, v72
  cc34: s_cbranch_execz 0xc4                                 ; -> L_cf48
  cc38: v_cvt_f32_i32_e32 v58, v10
  cc3c: v_cvt_f32_i32_e32 v59, v57
  cc40: v_mov_b32_e32 v73, v52
  cc44: v_mov_b32_e32 v61, v53
  cc48: v_mov_b32_e32 v66, v53
  cc4c: v_cmp_gt_f32_e32 vcc, s92, v58
  cc50: v_cmp_gt_f32_e64 s[0:1], s93, v59
  cc58: v_mov_b32_e32 v58, v55
  cc5c: v_mov_b32_e32 v59, v54
  cc60: v_mov_b32_e32 v63, v53
  cc64: v_mov_b32_e32 v60, v53
  cc68: v_mov_b32_e32 v68, v53
  cc6c: v_mov_b32_e32 v69, v54
  cc70: v_mov_b32_e32 v65, v54
  cc74: v_mov_b32_e32 v62, v54
  cc78: v_mov_b32_e32 v70, v54
  cc7c: v_mov_b32_e32 v71, v55
  cc80: v_mov_b32_e32 v67, v55
  cc84: v_mov_b32_e32 v64, v55
  cc88: v_mov_b32_e32 v74, v55
  cc8c: s_and_b64 s[0:1], vcc, s[0:1]
  cc90: s_and_saveexec_b64 s[80:81], s[0:1]
  cc94: s_cbranch_execz 0xac                                 ; -> L_cf48
  cc98: image_load v64, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  cca4: v_mov_b32_e32 v73, v52
  cca8: v_mov_b32_e32 v58, v55
  ccac: v_mov_b32_e32 v59, v54
  ccb0: v_mov_b32_e32 v61, v53
  ccb4: v_mov_b32_e32 v66, v53
  ccb8: v_mov_b32_e32 v63, v53
  ccbc: v_mov_b32_e32 v60, v53
  ccc0: v_mov_b32_e32 v68, v53
  ccc4: v_mov_b32_e32 v69, v54
  ccc8: v_mov_b32_e32 v65, v54
  cccc: v_mov_b32_e32 v62, v54
  ccd0: v_mov_b32_e32 v70, v54
  ccd4: v_mov_b32_e32 v71, v55
  ccd8: v_mov_b32_e32 v67, v55
  ccdc: v_mov_b32_e32 v74, v55
  cce0: s_mov_b64 s[82:83], exec
  cce4: s_waitcnt vmcnt(0)
  cce8: v_and_b32_e32 v72, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  ccf0: v_mov_b32_e32 v64, v55
  ccf4: v_cmpx_eq_u32_e32 0, v72
  ccf8: s_cbranch_execz 0x93                                 ; -> L_cf48
  ccfc: s_nop 0
  cd00: s_nop 0
  cd04: s_nop 0
  cd08: image_load v[74:76], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  cd14: v_mov_b32_e32 v73, v52
  cd18: v_mov_b32_e32 v58, v55
  cd1c: v_mov_b32_e32 v59, v54
  cd20: v_mov_b32_e32 v61, v53
  cd24: v_mov_b32_e32 v66, v53
  cd28: v_mov_b32_e32 v63, v53
  cd2c: v_mov_b32_e32 v60, v53
  cd30: v_mov_b32_e32 v69, v54
  cd34: v_mov_b32_e32 v65, v54
  cd38: v_mov_b32_e32 v62, v54
  cd3c: v_mov_b32_e32 v71, v55
  cd40: v_mov_b32_e32 v67, v55
  cd44: v_mov_b32_e32 v64, v55
  cd48: s_waitcnt vmcnt(0)
  cd4c: v_cmp_lg_f32_e32 vcc, 0, v74
  cd50: v_cmp_lg_f32_e64 s[0:1], 0, v75
  cd58: v_cmp_lg_f32_e64 s[2:3], 0, v76
  cd60: s_or_b64 s[0:1], vcc, s[0:1]
  cd64: s_or_b64 s[0:1], s[2:3], s[0:1]
  cd68: s_and_saveexec_b64 s[2:3], s[0:1]
  cd6c: s_cbranch_execz 0x72                                 ; -> L_cf38
  cd70: s_buffer_load_dword s16, s[48:51], null
  cd78: v_cmp_eq_u32_e32 vcc, -1, v56
  cd7c: s_xor_b64 s[0:1], vcc, -1
  cd80: v_cmp_eq_u32_e32 vcc, 0, v6
  cd84: s_or_b64 s[0:1], s[0:1], vcc
  cd88: s_waitcnt lgkmcnt(0)
  cd8c: v_mul_legacy_f32_e32 v58, s16, v75
  cd90: v_mul_legacy_f32_e32 v60, s16, v74
  cd94: v_mul_legacy_f32_e32 v61, s16, v76
  cd98: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  cda0: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  cda8: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  cdb0: v_fma_f32 v59, v59, v96, 1.0
  cdb8: v_rcp_f32_e32 v59, v59
  cdbc: v_mul_legacy_f32_e32 v70, v58, v59
  cdc0: v_mul_legacy_f32_e32 v72, v61, v59
  cdc4: v_mul_legacy_f32_e32 v68, v60, v59
  cdc8: v_mov_b32_e32 v58, v55
  cdcc: v_mov_b32_e32 v59, v54
  cdd0: v_mov_b32_e32 v61, v53
  cdd4: s_and_saveexec_b64 s[0:1], s[0:1]
  cdd8: v_cmp_eq_u32_e32 vcc, -1, v56
  cddc: v_add_f32_e32 v59, v70, v54
  cde0: v_add_f32_e32 v61, v72, v53
  cde4: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  cdec: v_rcp_f32_e32 v60, v58
  cdf0: v_add_f32_e32 v58, v68, v55
  cdf4: v_mul_legacy_f32_e32 v58, v58, v60
  cdf8: v_mul_legacy_f32_e32 v59, v59, v60
  cdfc: v_mul_legacy_f32_e32 v61, v61, v60
  ce00: s_mov_b64 exec, s[0:1]
  ce04: v_cmp_eq_u32_e64 s[0:1], -1, v56
  ce0c: v_cmp_eq_u32_e32 vcc, 0, v7
  ce10: v_mov_b32_e32 v64, v55
  ce14: v_mov_b32_e32 v62, v54
  ce18: v_mov_b32_e32 v60, v53
  ce1c: s_xor_b64 s[0:1], s[0:1], -1
  ce20: s_or_b64 s[0:1], s[0:1], vcc
  ce24: s_and_saveexec_b64 s[0:1], s[0:1]
  ce28: v_cmp_eq_u32_e32 vcc, -1, v56
  ce2c: v_add_f32_e32 v62, v68, v55
  ce30: v_add_f32_e32 v63, v70, v54
  ce34: v_add_f32_e32 v65, v72, v53
  ce38: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  ce40: v_rcp_f32_e32 v60, v60
  ce44: v_mul_legacy_f32_e32 v64, v62, v60
  ce48: v_mul_legacy_f32_e32 v62, v63, v60
  ce4c: v_mul_legacy_f32_e32 v60, v65, v60
  ce50: s_mov_b64 exec, s[0:1]
  ce54: v_cmp_eq_u32_e64 s[0:1], -1, v56
  ce5c: v_cmp_eq_u32_e32 vcc, 0, v8
  ce60: v_mov_b32_e32 v67, v55
  ce64: v_mov_b32_e32 v65, v54
  ce68: v_mov_b32_e32 v63, v53
  ce6c: s_xor_b64 s[0:1], s[0:1], -1
  ce70: s_or_b64 s[0:1], s[0:1], vcc
  ce74: s_and_saveexec_b64 s[0:1], s[0:1]
  ce78: v_cmp_eq_u32_e32 vcc, -1, v56
  ce7c: v_add_f32_e32 v65, v68, v55
  ce80: v_add_f32_e32 v66, v70, v54
  ce84: v_add_f32_e32 v69, v72, v53
  ce88: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  ce90: v_rcp_f32_e32 v63, v63
  ce94: v_mul_legacy_f32_e32 v67, v65, v63
  ce98: v_mul_legacy_f32_e32 v65, v66, v63
  ce9c: v_mul_legacy_f32_e32 v63, v69, v63
  cea0: s_mov_b64 exec, s[0:1]
  cea4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  ceac: v_cmp_eq_u32_e32 vcc, 0, v9
  ceb0: v_mov_b32_e32 v71, v55
  ceb4: v_mov_b32_e32 v69, v54
  ceb8: v_mov_b32_e32 v66, v53
  cebc: s_xor_b64 s[0:1], s[0:1], -1
  cec0: s_or_b64 s[0:1], s[0:1], vcc
  cec4: s_and_saveexec_b64 s[0:1], s[0:1]
  cec8: v_cmp_eq_u32_e32 vcc, -1, v56
  cecc: v_add_f32_e32 v69, v70, v54
  ced0: v_add_f32_e32 v68, v68, v55
  ced4: v_add_f32_e32 v70, v72, v53
  ced8: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  cee0: v_rcp_f32_e32 v66, v66
  cee4: v_mul_legacy_f32_e32 v71, v68, v66
  cee8: v_mul_legacy_f32_e32 v69, v69, v66
  ceec: v_mul_legacy_f32_e32 v66, v70, v66
  cef0: s_mov_b64 exec, s[0:1]
  cef4: v_cmp_eq_u32_e32 vcc, -1, v56
  cef8: v_mov_b32_e32 v73, v52
  cefc: s_xor_b64 s[0:1], vcc, -1
  cf00: s_and_saveexec_b64 s[0:1], s[0:1]
  cf04: s_cbranch_execz 12                                   ; -> L_cf38
  cf08: s_load_dwordx8 s[16:23], s[72:73], 64
  cf10: s_waitcnt lgkmcnt(0)
  cf14: image_load v57, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  cf20: s_waitcnt vmcnt(0)
  cf24: v_min_f32_e32 v68, 0x461c4000, v57                   ; 0x461c4000=10000f
  cf2c: v_cmp_le_f32_e32 vcc, 0, v57
  cf30: v_cndmask_b32_e32 v73, 0x461c4000, v68, vcc          ; 0x461c4000=10000f
L_cf38:
  cf38: s_mov_b64 exec, s[2:3]
  cf3c: v_mov_b32_e32 v68, v61
  cf40: v_mov_b32_e32 v70, v59
  cf44: v_mov_b32_e32 v74, v58
L_cf48:
  cf48: s_mov_b64 exec, s[76:77]
L_cf4c:
  cf4c: s_andn2_b64 exec, s[74:75], exec
  cf50: s_cbranch_execz 0xd1                                 ; -> L_d298
  cf54: v_add_nc_u32_e32 v57, -1, v11
  cf58: v_mov_b32_e32 v66, v53
  cf5c: v_mov_b32_e32 v63, v53
  cf60: v_mov_b32_e32 v60, v53
  cf64: v_mov_b32_e32 v68, v53
  cf68: v_or_b32_e32 v58, v57, v10
  cf6c: v_mov_b32_e32 v69, v54
  cf70: v_mov_b32_e32 v65, v54
  cf74: v_mov_b32_e32 v62, v54
  cf78: v_mov_b32_e32 v70, v54
  cf7c: v_mov_b32_e32 v71, v55
  cf80: v_mov_b32_e32 v67, v55
  cf84: v_mov_b32_e32 v64, v55
  cf88: v_mov_b32_e32 v74, v55
  cf8c: s_mov_b64 s[76:77], exec
  cf90: v_cmpx_lt_i32_e32 -1, v58
  cf94: s_cbranch_execz 0xbb                                 ; -> L_d284
  cf98: v_cvt_f32_i32_e32 v58, v10
  cf9c: v_cvt_f32_i32_e32 v59, v57
  cfa0: v_mov_b32_e32 v66, v53
  cfa4: v_mov_b32_e32 v63, v53
  cfa8: v_mov_b32_e32 v60, v53
  cfac: v_cmp_gt_f32_e32 vcc, s92, v58
  cfb0: v_cmp_gt_f32_e64 s[0:1], s93, v59
  cfb8: v_mov_b32_e32 v68, v53
  cfbc: v_mov_b32_e32 v69, v54
  cfc0: v_mov_b32_e32 v65, v54
  cfc4: v_mov_b32_e32 v62, v54
  cfc8: v_mov_b32_e32 v70, v54
  cfcc: v_mov_b32_e32 v71, v55
  cfd0: v_mov_b32_e32 v67, v55
  cfd4: v_mov_b32_e32 v64, v55
  cfd8: v_mov_b32_e32 v74, v55
  cfdc: s_and_b64 s[0:1], vcc, s[0:1]
  cfe0: s_and_saveexec_b64 s[78:79], s[0:1]
  cfe4: s_cbranch_execz 0xa7                                 ; -> L_d284
  cfe8: image_load v58, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  cff4: v_mov_b32_e32 v66, v53
  cff8: v_mov_b32_e32 v63, v53
  cffc: v_mov_b32_e32 v60, v53
  d000: v_mov_b32_e32 v68, v53
  d004: v_mov_b32_e32 v69, v54
  d008: v_mov_b32_e32 v65, v54
  d00c: v_mov_b32_e32 v62, v54
  d010: v_mov_b32_e32 v70, v54
  d014: v_mov_b32_e32 v71, v55
  d018: v_mov_b32_e32 v67, v55
  d01c: v_mov_b32_e32 v64, v55
  d020: v_mov_b32_e32 v74, v55
  d024: s_mov_b64 s[80:81], exec
  d028: s_waitcnt vmcnt(0)
  d02c: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  d034: v_cmpx_eq_u32_e32 0, v58
  d038: s_cbranch_execz 0x92                                 ; -> L_d284
  d03c: s_nop 0
  d040: s_nop 0
  d044: s_nop 0
  d048: image_load v[72:74], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  d054: v_mov_b32_e32 v66, v53
  d058: v_mov_b32_e32 v63, v53
  d05c: v_mov_b32_e32 v60, v53
  d060: v_mov_b32_e32 v69, v54
  d064: v_mov_b32_e32 v65, v54
  d068: v_mov_b32_e32 v62, v54
  d06c: v_mov_b32_e32 v71, v55
  d070: v_mov_b32_e32 v67, v55
  d074: v_mov_b32_e32 v64, v55
  d078: s_waitcnt vmcnt(0)
  d07c: v_cmp_lg_f32_e32 vcc, 0, v72
  d080: v_cmp_lg_f32_e64 s[0:1], 0, v73
  d088: v_cmp_lg_f32_e64 s[2:3], 0, v74
  d090: s_or_b64 s[0:1], vcc, s[0:1]
  d094: s_or_b64 s[0:1], s[2:3], s[0:1]
  d098: s_and_saveexec_b64 s[2:3], s[0:1]
  d09c: s_cbranch_execz 0x75                                 ; -> L_d274
  d0a0: s_buffer_load_dword s16, s[48:51], null
  d0a8: v_cmp_eq_u32_e32 vcc, -1, v56
  d0ac: s_xor_b64 s[0:1], vcc, -1
  d0b0: v_cmp_eq_u32_e32 vcc, 0, v6
  d0b4: s_or_b64 s[0:1], s[0:1], vcc
  d0b8: s_waitcnt lgkmcnt(0)
  d0bc: v_mul_legacy_f32_e32 v58, s16, v73
  d0c0: v_mul_legacy_f32_e32 v60, s16, v72
  d0c4: v_mul_legacy_f32_e32 v61, s16, v74
  d0c8: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  d0d0: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  d0d8: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  d0e0: v_fma_f32 v59, v59, v96, 1.0
  d0e8: v_rcp_f32_e32 v59, v59
  d0ec: v_mul_legacy_f32_e32 v68, v58, v59
  d0f0: v_mul_legacy_f32_e32 v69, v61, v59
  d0f4: v_mul_legacy_f32_e32 v66, v60, v59
  d0f8: v_mov_b32_e32 v58, v55
  d0fc: v_mov_b32_e32 v59, v54
  d100: v_mov_b32_e32 v61, v53
  d104: s_and_saveexec_b64 s[0:1], s[0:1]
  d108: v_cmp_eq_u32_e32 vcc, -1, v56
  d10c: v_add_f32_e32 v59, v68, v54
  d110: v_add_f32_e32 v61, v69, v53
  d114: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  d11c: v_rcp_f32_e32 v60, v58
  d120: v_add_f32_e32 v58, v66, v55
  d124: v_mul_legacy_f32_e32 v58, v58, v60
  d128: v_mul_legacy_f32_e32 v59, v59, v60
  d12c: v_mul_legacy_f32_e32 v61, v61, v60
  d130: s_mov_b64 exec, s[0:1]
  d134: v_cmp_eq_u32_e64 s[0:1], -1, v56
  d13c: v_cmp_eq_u32_e32 vcc, 0, v7
  d140: v_mov_b32_e32 v64, v55
  d144: v_mov_b32_e32 v62, v54
  d148: v_mov_b32_e32 v60, v53
  d14c: s_xor_b64 s[0:1], s[0:1], -1
  d150: s_or_b64 s[0:1], s[0:1], vcc
  d154: s_and_saveexec_b64 s[0:1], s[0:1]
  d158: v_cmp_eq_u32_e32 vcc, -1, v56
  d15c: v_add_f32_e32 v62, v66, v55
  d160: v_add_f32_e32 v63, v68, v54
  d164: v_add_f32_e32 v65, v69, v53
  d168: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  d170: v_rcp_f32_e32 v60, v60
  d174: v_mul_legacy_f32_e32 v64, v62, v60
  d178: v_mul_legacy_f32_e32 v62, v63, v60
  d17c: v_mul_legacy_f32_e32 v60, v65, v60
  d180: s_mov_b64 exec, s[0:1]
  d184: v_cmp_eq_u32_e64 s[0:1], -1, v56
  d18c: v_cmp_eq_u32_e32 vcc, 0, v8
  d190: v_mov_b32_e32 v67, v55
  d194: v_mov_b32_e32 v65, v54
  d198: v_mov_b32_e32 v63, v53
  d19c: s_xor_b64 s[0:1], s[0:1], -1
  d1a0: s_or_b64 s[0:1], s[0:1], vcc
  d1a4: s_and_saveexec_b64 s[0:1], s[0:1]
  d1a8: v_cmp_eq_u32_e32 vcc, -1, v56
  d1ac: v_add_f32_e32 v65, v66, v55
  d1b0: v_add_f32_e32 v70, v68, v54
  d1b4: v_add_f32_e32 v71, v69, v53
  d1b8: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  d1c0: v_rcp_f32_e32 v63, v63
  d1c4: v_mul_legacy_f32_e32 v67, v65, v63
  d1c8: v_mul_legacy_f32_e32 v65, v70, v63
  d1cc: v_mul_legacy_f32_e32 v63, v71, v63
  d1d0: s_mov_b64 exec, s[0:1]
  d1d4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  d1dc: v_cmp_eq_u32_e32 vcc, 0, v9
  d1e0: s_xor_b64 s[0:1], s[0:1], -1
  d1e4: s_or_b64 s[0:1], s[0:1], vcc
  d1e8: s_and_saveexec_b64 s[0:1], s[0:1]
  d1ec: v_cmp_eq_u32_e32 vcc, -1, v56
  d1f0: v_add_f32_e32 v53, v69, v53
  d1f4: v_add_f32_e32 v54, v68, v54
  d1f8: v_add_f32_e32 v55, v66, v55
  d1fc: v_cndmask_b32_e64 v70, 1.0, 2.0, vcc
  d204: v_rcp_f32_e32 v70, v70
  d208: v_mul_legacy_f32_e32 v53, v53, v70
  d20c: v_mul_legacy_f32_e32 v54, v54, v70
  d210: v_mul_legacy_f32_e32 v55, v55, v70
  d214: s_mov_b64 exec, s[0:1]
  d218: v_cmp_eq_u32_e32 vcc, -1, v56
  d21c: v_mov_b32_e32 v71, v55
  d220: v_mov_b32_e32 v69, v54
  d224: v_mov_b32_e32 v66, v53
  d228: s_xor_b64 s[0:1], vcc, -1
  d22c: s_and_saveexec_b64 s[0:1], s[0:1]
  d230: s_cbranch_execz 12                                   ; -> L_d264
  d234: s_load_dwordx8 s[16:23], s[72:73], 64
  d23c: s_waitcnt lgkmcnt(0)
  d240: image_load v52, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  d24c: s_waitcnt vmcnt(0)
  d250: v_min_f32_e32 v53, 0x461c4000, v52                   ; 0x461c4000=10000f
  d258: v_cmp_le_f32_e32 vcc, 0, v52
  d25c: v_cndmask_b32_e32 v52, 0x461c4000, v53, vcc          ; 0x461c4000=10000f
L_d264:
  d264: s_mov_b64 exec, s[0:1]
  d268: v_mov_b32_e32 v55, v58
  d26c: v_mov_b32_e32 v54, v59
  d270: v_mov_b32_e32 v53, v61
L_d274:
  d274: s_mov_b64 exec, s[2:3]
  d278: v_mov_b32_e32 v74, v55
  d27c: v_mov_b32_e32 v70, v54
  d280: v_mov_b32_e32 v68, v53
L_d284:
  d284: s_mov_b64 exec, s[76:77]
  d288: v_mov_b32_e32 v61, v53
  d28c: v_mov_b32_e32 v59, v54
  d290: v_mov_b32_e32 v58, v55
  d294: v_mov_b32_e32 v73, v52
L_d298:
  d298: s_mov_b64 exec, s[38:39]
L_d29c:
  d29c: s_andn2_b64 exec, s[36:37], exec
  d2a0: s_cbranch_execz 0x1098                               ; -> L_11504
  d2a4: v_add_nc_u32_e32 v75, 1, v10
  d2a8: v_add_nc_u32_e32 v72, 1, v11
  d2ac: s_mov_b64 s[38:39], exec
  d2b0: v_or_b32_e32 v58, v72, v75
  d2b4: v_cmpx_gt_i32_e32 0, v58
  d2b8: s_cbranch_execz 0x403                                ; -> L_e2c8
  d2bc: v_or_b32_e32 v58, v72, v57
  d2c0: s_mov_b64 s[40:41], exec
  d2c4: v_cmpx_gt_i32_e32 0, v58
  d2c8: s_cbranch_execz 0xda                                 ; -> L_d634
  d2cc: v_add_nc_u32_e32 v75, -1, v11
  d2d0: v_mov_b32_e32 v73, v52
  d2d4: v_mov_b32_e32 v58, v55
  d2d8: v_mov_b32_e32 v59, v54
  d2dc: v_mov_b32_e32 v61, v53
  d2e0: v_or_b32_e32 v76, v75, v10
  d2e4: v_mov_b32_e32 v66, v53
  d2e8: v_mov_b32_e32 v63, v53
  d2ec: v_mov_b32_e32 v60, v53
  d2f0: v_mov_b32_e32 v68, v53
  d2f4: v_mov_b32_e32 v69, v54
  d2f8: v_mov_b32_e32 v65, v54
  d2fc: v_mov_b32_e32 v62, v54
  d300: v_mov_b32_e32 v70, v54
  d304: v_mov_b32_e32 v71, v55
  d308: v_mov_b32_e32 v67, v55
  d30c: v_mov_b32_e32 v64, v55
  d310: v_mov_b32_e32 v74, v55
  d314: s_mov_b64 s[42:43], exec
  d318: v_cmpx_lt_i32_e32 -1, v76
  d31c: s_cbranch_execz 0xc4                                 ; -> L_d630
  d320: v_cvt_f32_i32_e32 v58, v10
  d324: v_cvt_f32_i32_e32 v59, v75
  d328: v_mov_b32_e32 v73, v52
  d32c: v_mov_b32_e32 v61, v53
  d330: v_mov_b32_e32 v66, v53
  d334: v_cmp_gt_f32_e32 vcc, s92, v58
  d338: v_cmp_gt_f32_e64 s[0:1], s93, v59
  d340: v_mov_b32_e32 v58, v55
  d344: v_mov_b32_e32 v59, v54
  d348: v_mov_b32_e32 v63, v53
  d34c: v_mov_b32_e32 v60, v53
  d350: v_mov_b32_e32 v68, v53
  d354: v_mov_b32_e32 v69, v54
  d358: v_mov_b32_e32 v65, v54
  d35c: v_mov_b32_e32 v62, v54
  d360: v_mov_b32_e32 v70, v54
  d364: v_mov_b32_e32 v71, v55
  d368: v_mov_b32_e32 v67, v55
  d36c: v_mov_b32_e32 v64, v55
  d370: v_mov_b32_e32 v74, v55
  d374: s_and_b64 s[0:1], vcc, s[0:1]
  d378: s_and_saveexec_b64 s[44:45], s[0:1]
  d37c: s_cbranch_execz 0xac                                 ; -> L_d630
  d380: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  d38c: v_mov_b32_e32 v73, v52
  d390: v_mov_b32_e32 v58, v55
  d394: v_mov_b32_e32 v59, v54
  d398: v_mov_b32_e32 v61, v53
  d39c: v_mov_b32_e32 v66, v53
  d3a0: v_mov_b32_e32 v63, v53
  d3a4: v_mov_b32_e32 v60, v53
  d3a8: v_mov_b32_e32 v68, v53
  d3ac: v_mov_b32_e32 v69, v54
  d3b0: v_mov_b32_e32 v65, v54
  d3b4: v_mov_b32_e32 v62, v54
  d3b8: v_mov_b32_e32 v70, v54
  d3bc: v_mov_b32_e32 v71, v55
  d3c0: v_mov_b32_e32 v67, v55
  d3c4: v_mov_b32_e32 v74, v55
  d3c8: s_mov_b64 s[46:47], exec
  d3cc: s_waitcnt vmcnt(0)
  d3d0: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  d3d8: v_mov_b32_e32 v64, v55
  d3dc: v_cmpx_eq_u32_e32 0, v76
  d3e0: s_cbranch_execz 0x93                                 ; -> L_d630
  d3e4: s_nop 0
  d3e8: s_nop 0
  d3ec: s_nop 0
  d3f0: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  d3fc: v_mov_b32_e32 v73, v52
  d400: v_mov_b32_e32 v58, v55
  d404: v_mov_b32_e32 v59, v54
  d408: v_mov_b32_e32 v61, v53
  d40c: v_mov_b32_e32 v66, v53
  d410: v_mov_b32_e32 v63, v53
  d414: v_mov_b32_e32 v60, v53
  d418: v_mov_b32_e32 v69, v54
  d41c: v_mov_b32_e32 v65, v54
  d420: v_mov_b32_e32 v62, v54
  d424: v_mov_b32_e32 v71, v55
  d428: v_mov_b32_e32 v67, v55
  d42c: v_mov_b32_e32 v64, v55
  d430: s_waitcnt vmcnt(0)
  d434: v_cmp_lg_f32_e32 vcc, 0, v76
  d438: v_cmp_lg_f32_e64 s[0:1], 0, v77
  d440: v_cmp_lg_f32_e64 s[2:3], 0, v78
  d448: s_or_b64 s[0:1], vcc, s[0:1]
  d44c: s_or_b64 s[0:1], s[2:3], s[0:1]
  d450: s_and_saveexec_b64 s[2:3], s[0:1]
  d454: s_cbranch_execz 0x72                                 ; -> L_d620
  d458: s_buffer_load_dword s16, s[48:51], null
  d460: v_cmp_eq_u32_e32 vcc, -1, v56
  d464: s_xor_b64 s[0:1], vcc, -1
  d468: v_cmp_eq_u32_e32 vcc, 0, v6
  d46c: s_or_b64 s[0:1], s[0:1], vcc
  d470: s_waitcnt lgkmcnt(0)
  d474: v_mul_legacy_f32_e32 v58, s16, v77
  d478: v_mul_legacy_f32_e32 v60, s16, v76
  d47c: v_mul_legacy_f32_e32 v61, s16, v78
  d480: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  d488: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  d490: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  d498: v_fma_f32 v59, v59, v96, 1.0
  d4a0: v_rcp_f32_e32 v59, v59
  d4a4: v_mul_legacy_f32_e32 v70, v58, v59
  d4a8: v_mul_legacy_f32_e32 v73, v61, v59
  d4ac: v_mul_legacy_f32_e32 v68, v60, v59
  d4b0: v_mov_b32_e32 v58, v55
  d4b4: v_mov_b32_e32 v59, v54
  d4b8: v_mov_b32_e32 v61, v53
  d4bc: s_and_saveexec_b64 s[0:1], s[0:1]
  d4c0: v_cmp_eq_u32_e32 vcc, -1, v56
  d4c4: v_add_f32_e32 v59, v70, v54
  d4c8: v_add_f32_e32 v61, v73, v53
  d4cc: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  d4d4: v_rcp_f32_e32 v60, v58
  d4d8: v_add_f32_e32 v58, v68, v55
  d4dc: v_mul_legacy_f32_e32 v58, v58, v60
  d4e0: v_mul_legacy_f32_e32 v59, v59, v60
  d4e4: v_mul_legacy_f32_e32 v61, v61, v60
  d4e8: s_mov_b64 exec, s[0:1]
  d4ec: v_cmp_eq_u32_e64 s[0:1], -1, v56
  d4f4: v_cmp_eq_u32_e32 vcc, 0, v7
  d4f8: v_mov_b32_e32 v64, v55
  d4fc: v_mov_b32_e32 v62, v54
  d500: v_mov_b32_e32 v60, v53
  d504: s_xor_b64 s[0:1], s[0:1], -1
  d508: s_or_b64 s[0:1], s[0:1], vcc
  d50c: s_and_saveexec_b64 s[0:1], s[0:1]
  d510: v_cmp_eq_u32_e32 vcc, -1, v56
  d514: v_add_f32_e32 v62, v68, v55
  d518: v_add_f32_e32 v63, v70, v54
  d51c: v_add_f32_e32 v65, v73, v53
  d520: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  d528: v_rcp_f32_e32 v60, v60
  d52c: v_mul_legacy_f32_e32 v64, v62, v60
  d530: v_mul_legacy_f32_e32 v62, v63, v60
  d534: v_mul_legacy_f32_e32 v60, v65, v60
  d538: s_mov_b64 exec, s[0:1]
  d53c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  d544: v_cmp_eq_u32_e32 vcc, 0, v8
  d548: v_mov_b32_e32 v67, v55
  d54c: v_mov_b32_e32 v65, v54
  d550: v_mov_b32_e32 v63, v53
  d554: s_xor_b64 s[0:1], s[0:1], -1
  d558: s_or_b64 s[0:1], s[0:1], vcc
  d55c: s_and_saveexec_b64 s[0:1], s[0:1]
  d560: v_cmp_eq_u32_e32 vcc, -1, v56
  d564: v_add_f32_e32 v65, v68, v55
  d568: v_add_f32_e32 v66, v70, v54
  d56c: v_add_f32_e32 v69, v73, v53
  d570: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  d578: v_rcp_f32_e32 v63, v63
  d57c: v_mul_legacy_f32_e32 v67, v65, v63
  d580: v_mul_legacy_f32_e32 v65, v66, v63
  d584: v_mul_legacy_f32_e32 v63, v69, v63
  d588: s_mov_b64 exec, s[0:1]
  d58c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  d594: v_cmp_eq_u32_e32 vcc, 0, v9
  d598: v_mov_b32_e32 v71, v55
  d59c: v_mov_b32_e32 v69, v54
  d5a0: v_mov_b32_e32 v66, v53
  d5a4: s_xor_b64 s[0:1], s[0:1], -1
  d5a8: s_or_b64 s[0:1], s[0:1], vcc
  d5ac: s_and_saveexec_b64 s[0:1], s[0:1]
  d5b0: v_cmp_eq_u32_e32 vcc, -1, v56
  d5b4: v_add_f32_e32 v69, v70, v54
  d5b8: v_add_f32_e32 v68, v68, v55
  d5bc: v_add_f32_e32 v70, v73, v53
  d5c0: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  d5c8: v_rcp_f32_e32 v66, v66
  d5cc: v_mul_legacy_f32_e32 v71, v68, v66
  d5d0: v_mul_legacy_f32_e32 v69, v69, v66
  d5d4: v_mul_legacy_f32_e32 v66, v70, v66
  d5d8: s_mov_b64 exec, s[0:1]
  d5dc: v_cmp_eq_u32_e32 vcc, -1, v56
  d5e0: v_mov_b32_e32 v73, v52
  d5e4: s_xor_b64 s[0:1], vcc, -1
  d5e8: s_and_saveexec_b64 s[0:1], s[0:1]
  d5ec: s_cbranch_execz 12                                   ; -> L_d620
  d5f0: s_load_dwordx8 s[16:23], s[72:73], 64
  d5f8: s_waitcnt lgkmcnt(0)
  d5fc: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  d608: s_waitcnt vmcnt(0)
  d60c: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  d614: v_cmp_le_f32_e32 vcc, 0, v68
  d618: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_d620:
  d620: s_mov_b64 exec, s[2:3]
  d624: v_mov_b32_e32 v68, v61
  d628: v_mov_b32_e32 v70, v59
  d62c: v_mov_b32_e32 v74, v58
L_d630:
  d630: s_mov_b64 exec, s[42:43]
L_d634:
  d634: s_andn2_b64 exec, s[40:41], exec
  d638: s_cbranch_execz 0x322                                ; -> L_e2c4
  d63c: v_cvt_f32_i32_e32 v58, v57
  d640: v_cvt_f32_i32_e32 v59, v72
  d644: v_cmp_le_f32_e32 vcc, s92, v58
  d648: v_cmp_le_f32_e64 s[0:1], s93, v59
  d650: s_or_b64 s[0:1], vcc, s[0:1]
  d654: s_and_saveexec_b64 s[42:43], s[0:1]
  d658: s_cbranch_execz 0xda                                 ; -> L_d9c4
  d65c: v_add_nc_u32_e32 v75, -1, v11
  d660: v_mov_b32_e32 v73, v52
  d664: v_mov_b32_e32 v58, v55
  d668: v_mov_b32_e32 v59, v54
  d66c: v_mov_b32_e32 v61, v53
  d670: v_or_b32_e32 v76, v75, v10
  d674: v_mov_b32_e32 v66, v53
  d678: v_mov_b32_e32 v63, v53
  d67c: v_mov_b32_e32 v60, v53
  d680: v_mov_b32_e32 v68, v53
  d684: v_mov_b32_e32 v69, v54
  d688: v_mov_b32_e32 v65, v54
  d68c: v_mov_b32_e32 v62, v54
  d690: v_mov_b32_e32 v70, v54
  d694: v_mov_b32_e32 v71, v55
  d698: v_mov_b32_e32 v67, v55
  d69c: v_mov_b32_e32 v64, v55
  d6a0: v_mov_b32_e32 v74, v55
  d6a4: s_mov_b64 s[44:45], exec
  d6a8: v_cmpx_lt_i32_e32 -1, v76
  d6ac: s_cbranch_execz 0xc4                                 ; -> L_d9c0
  d6b0: v_cvt_f32_i32_e32 v58, v10
  d6b4: v_cvt_f32_i32_e32 v59, v75
  d6b8: v_mov_b32_e32 v73, v52
  d6bc: v_mov_b32_e32 v61, v53
  d6c0: v_mov_b32_e32 v66, v53
  d6c4: v_cmp_gt_f32_e32 vcc, s92, v58
  d6c8: v_cmp_gt_f32_e64 s[0:1], s93, v59
  d6d0: v_mov_b32_e32 v58, v55
  d6d4: v_mov_b32_e32 v59, v54
  d6d8: v_mov_b32_e32 v63, v53
  d6dc: v_mov_b32_e32 v60, v53
  d6e0: v_mov_b32_e32 v68, v53
  d6e4: v_mov_b32_e32 v69, v54
  d6e8: v_mov_b32_e32 v65, v54
  d6ec: v_mov_b32_e32 v62, v54
  d6f0: v_mov_b32_e32 v70, v54
  d6f4: v_mov_b32_e32 v71, v55
  d6f8: v_mov_b32_e32 v67, v55
  d6fc: v_mov_b32_e32 v64, v55
  d700: v_mov_b32_e32 v74, v55
  d704: s_and_b64 s[0:1], vcc, s[0:1]
  d708: s_and_saveexec_b64 s[46:47], s[0:1]
  d70c: s_cbranch_execz 0xac                                 ; -> L_d9c0
  d710: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  d71c: v_mov_b32_e32 v73, v52
  d720: v_mov_b32_e32 v58, v55
  d724: v_mov_b32_e32 v59, v54
  d728: v_mov_b32_e32 v61, v53
  d72c: v_mov_b32_e32 v66, v53
  d730: v_mov_b32_e32 v63, v53
  d734: v_mov_b32_e32 v60, v53
  d738: v_mov_b32_e32 v68, v53
  d73c: v_mov_b32_e32 v69, v54
  d740: v_mov_b32_e32 v65, v54
  d744: v_mov_b32_e32 v62, v54
  d748: v_mov_b32_e32 v70, v54
  d74c: v_mov_b32_e32 v71, v55
  d750: v_mov_b32_e32 v67, v55
  d754: v_mov_b32_e32 v74, v55
  d758: s_mov_b64 s[60:61], exec
  d75c: s_waitcnt vmcnt(0)
  d760: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  d768: v_mov_b32_e32 v64, v55
  d76c: v_cmpx_eq_u32_e32 0, v76
  d770: s_cbranch_execz 0x93                                 ; -> L_d9c0
  d774: s_nop 0
  d778: s_nop 0
  d77c: s_nop 0
  d780: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  d78c: v_mov_b32_e32 v73, v52
  d790: v_mov_b32_e32 v58, v55
  d794: v_mov_b32_e32 v59, v54
  d798: v_mov_b32_e32 v61, v53
  d79c: v_mov_b32_e32 v66, v53
  d7a0: v_mov_b32_e32 v63, v53
  d7a4: v_mov_b32_e32 v60, v53
  d7a8: v_mov_b32_e32 v69, v54
  d7ac: v_mov_b32_e32 v65, v54
  d7b0: v_mov_b32_e32 v62, v54
  d7b4: v_mov_b32_e32 v71, v55
  d7b8: v_mov_b32_e32 v67, v55
  d7bc: v_mov_b32_e32 v64, v55
  d7c0: s_waitcnt vmcnt(0)
  d7c4: v_cmp_lg_f32_e32 vcc, 0, v76
  d7c8: v_cmp_lg_f32_e64 s[0:1], 0, v77
  d7d0: v_cmp_lg_f32_e64 s[2:3], 0, v78
  d7d8: s_or_b64 s[0:1], vcc, s[0:1]
  d7dc: s_or_b64 s[0:1], s[2:3], s[0:1]
  d7e0: s_and_saveexec_b64 s[2:3], s[0:1]
  d7e4: s_cbranch_execz 0x72                                 ; -> L_d9b0
  d7e8: s_buffer_load_dword s16, s[48:51], null
  d7f0: v_cmp_eq_u32_e32 vcc, -1, v56
  d7f4: s_xor_b64 s[0:1], vcc, -1
  d7f8: v_cmp_eq_u32_e32 vcc, 0, v6
  d7fc: s_or_b64 s[0:1], s[0:1], vcc
  d800: s_waitcnt lgkmcnt(0)
  d804: v_mul_legacy_f32_e32 v58, s16, v77
  d808: v_mul_legacy_f32_e32 v60, s16, v76
  d80c: v_mul_legacy_f32_e32 v61, s16, v78
  d810: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  d818: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  d820: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  d828: v_fma_f32 v59, v59, v96, 1.0
  d830: v_rcp_f32_e32 v59, v59
  d834: v_mul_legacy_f32_e32 v70, v58, v59
  d838: v_mul_legacy_f32_e32 v73, v61, v59
  d83c: v_mul_legacy_f32_e32 v68, v60, v59
  d840: v_mov_b32_e32 v58, v55
  d844: v_mov_b32_e32 v59, v54
  d848: v_mov_b32_e32 v61, v53
  d84c: s_and_saveexec_b64 s[0:1], s[0:1]
  d850: v_cmp_eq_u32_e32 vcc, -1, v56
  d854: v_add_f32_e32 v59, v70, v54
  d858: v_add_f32_e32 v61, v73, v53
  d85c: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  d864: v_rcp_f32_e32 v60, v58
  d868: v_add_f32_e32 v58, v68, v55
  d86c: v_mul_legacy_f32_e32 v58, v58, v60
  d870: v_mul_legacy_f32_e32 v59, v59, v60
  d874: v_mul_legacy_f32_e32 v61, v61, v60
  d878: s_mov_b64 exec, s[0:1]
  d87c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  d884: v_cmp_eq_u32_e32 vcc, 0, v7
  d888: v_mov_b32_e32 v64, v55
  d88c: v_mov_b32_e32 v62, v54
  d890: v_mov_b32_e32 v60, v53
  d894: s_xor_b64 s[0:1], s[0:1], -1
  d898: s_or_b64 s[0:1], s[0:1], vcc
  d89c: s_and_saveexec_b64 s[0:1], s[0:1]
  d8a0: v_cmp_eq_u32_e32 vcc, -1, v56
  d8a4: v_add_f32_e32 v62, v68, v55
  d8a8: v_add_f32_e32 v63, v70, v54
  d8ac: v_add_f32_e32 v65, v73, v53
  d8b0: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  d8b8: v_rcp_f32_e32 v60, v60
  d8bc: v_mul_legacy_f32_e32 v64, v62, v60
  d8c0: v_mul_legacy_f32_e32 v62, v63, v60
  d8c4: v_mul_legacy_f32_e32 v60, v65, v60
  d8c8: s_mov_b64 exec, s[0:1]
  d8cc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  d8d4: v_cmp_eq_u32_e32 vcc, 0, v8
  d8d8: v_mov_b32_e32 v67, v55
  d8dc: v_mov_b32_e32 v65, v54
  d8e0: v_mov_b32_e32 v63, v53
  d8e4: s_xor_b64 s[0:1], s[0:1], -1
  d8e8: s_or_b64 s[0:1], s[0:1], vcc
  d8ec: s_and_saveexec_b64 s[0:1], s[0:1]
  d8f0: v_cmp_eq_u32_e32 vcc, -1, v56
  d8f4: v_add_f32_e32 v65, v68, v55
  d8f8: v_add_f32_e32 v66, v70, v54
  d8fc: v_add_f32_e32 v69, v73, v53
  d900: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  d908: v_rcp_f32_e32 v63, v63
  d90c: v_mul_legacy_f32_e32 v67, v65, v63
  d910: v_mul_legacy_f32_e32 v65, v66, v63
  d914: v_mul_legacy_f32_e32 v63, v69, v63
  d918: s_mov_b64 exec, s[0:1]
  d91c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  d924: v_cmp_eq_u32_e32 vcc, 0, v9
  d928: v_mov_b32_e32 v71, v55
  d92c: v_mov_b32_e32 v69, v54
  d930: v_mov_b32_e32 v66, v53
  d934: s_xor_b64 s[0:1], s[0:1], -1
  d938: s_or_b64 s[0:1], s[0:1], vcc
  d93c: s_and_saveexec_b64 s[0:1], s[0:1]
  d940: v_cmp_eq_u32_e32 vcc, -1, v56
  d944: v_add_f32_e32 v69, v70, v54
  d948: v_add_f32_e32 v68, v68, v55
  d94c: v_add_f32_e32 v70, v73, v53
  d950: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  d958: v_rcp_f32_e32 v66, v66
  d95c: v_mul_legacy_f32_e32 v71, v68, v66
  d960: v_mul_legacy_f32_e32 v69, v69, v66
  d964: v_mul_legacy_f32_e32 v66, v70, v66
  d968: s_mov_b64 exec, s[0:1]
  d96c: v_cmp_eq_u32_e32 vcc, -1, v56
  d970: v_mov_b32_e32 v73, v52
  d974: s_xor_b64 s[0:1], vcc, -1
  d978: s_and_saveexec_b64 s[0:1], s[0:1]
  d97c: s_cbranch_execz 12                                   ; -> L_d9b0
  d980: s_load_dwordx8 s[16:23], s[72:73], 64
  d988: s_waitcnt lgkmcnt(0)
  d98c: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  d998: s_waitcnt vmcnt(0)
  d99c: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  d9a4: v_cmp_le_f32_e32 vcc, 0, v68
  d9a8: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_d9b0:
  d9b0: s_mov_b64 exec, s[2:3]
  d9b4: v_mov_b32_e32 v68, v61
  d9b8: v_mov_b32_e32 v70, v59
  d9bc: v_mov_b32_e32 v74, v58
L_d9c0:
  d9c0: s_mov_b64 exec, s[44:45]
L_d9c4:
  d9c4: s_andn2_b64 exec, s[42:43], exec
  d9c8: s_cbranch_execz 0x23e                                ; -> L_e2c4
  d9cc: image_load v58, [v57,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  d9d8: s_mov_b64 s[44:45], exec
  d9dc: s_waitcnt vmcnt(0)
  d9e0: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  d9e8: v_cmpx_eq_u32_e32 0, v58
  d9ec: s_cbranch_execz 0x162                                ; -> L_df78
  d9f0: s_nop 0
  d9f4: s_nop 0
  d9f8: s_nop 0
  d9fc: image_load v[58:60], [v57,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  da08: s_waitcnt vmcnt(0)
  da0c: v_cmp_lg_f32_e32 vcc, 0, v58
  da10: v_cmp_lg_f32_e64 s[0:1], 0, v59
  da18: v_cmp_lg_f32_e64 s[2:3], 0, v60
  da20: s_or_b64 s[0:1], vcc, s[0:1]
  da24: s_or_b64 s[0:1], s[2:3], s[0:1]
  da28: s_and_saveexec_b64 s[46:47], s[0:1]
  da2c: s_cbranch_execz 0x76                                 ; -> L_dc08
  da30: s_buffer_load_dword s2, s[48:51], null
  da38: v_cmp_eq_u32_e32 vcc, -1, v56
  da3c: v_mov_b32_e32 v74, v55
  da40: v_mov_b32_e32 v70, v54
  da44: v_mov_b32_e32 v68, v53
  da48: s_xor_b64 s[0:1], vcc, -1
  da4c: v_cmp_eq_u32_e32 vcc, 0, v6
  da50: s_or_b64 s[0:1], s[0:1], vcc
  da54: s_waitcnt lgkmcnt(0)
  da58: v_mul_legacy_f32_e32 v59, s2, v59
  da5c: v_mul_legacy_f32_e32 v58, s2, v58
  da60: v_mul_legacy_f32_e32 v60, s2, v60
  da64: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  da6c: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  da74: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  da7c: v_fma_f32 v61, v61, v96, 1.0
  da84: v_rcp_f32_e32 v61, v61
  da88: v_mul_legacy_f32_e32 v73, v58, v61
  da8c: v_mul_legacy_f32_e32 v75, v59, v61
  da90: v_mul_legacy_f32_e32 v76, v60, v61
  da94: s_and_saveexec_b64 s[0:1], s[0:1]
  da98: v_cmp_eq_u32_e32 vcc, -1, v56
  da9c: v_add_f32_e32 v59, v73, v55
  daa0: v_add_f32_e32 v60, v75, v54
  daa4: v_add_f32_e32 v61, v76, v53
  daa8: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  dab0: v_rcp_f32_e32 v58, v58
  dab4: v_mul_legacy_f32_e32 v74, v59, v58
  dab8: v_mul_legacy_f32_e32 v70, v60, v58
  dabc: v_mul_legacy_f32_e32 v68, v61, v58
  dac0: s_mov_b64 exec, s[0:1]
  dac4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  dacc: v_cmp_eq_u32_e32 vcc, 0, v7
  dad0: v_mov_b32_e32 v61, v68
  dad4: v_mov_b32_e32 v59, v70
  dad8: v_mov_b32_e32 v58, v74
  dadc: v_mov_b32_e32 v64, v55
  dae0: v_mov_b32_e32 v62, v54
  dae4: v_mov_b32_e32 v60, v53
  dae8: s_xor_b64 s[0:1], s[0:1], -1
  daec: s_or_b64 s[0:1], s[0:1], vcc
  daf0: s_and_saveexec_b64 s[0:1], s[0:1]
  daf4: v_cmp_eq_u32_e32 vcc, -1, v56
  daf8: v_add_f32_e32 v62, v73, v55
  dafc: v_add_f32_e32 v63, v75, v54
  db00: v_add_f32_e32 v65, v76, v53
  db04: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  db0c: v_rcp_f32_e32 v60, v60
  db10: v_mul_legacy_f32_e32 v64, v62, v60
  db14: v_mul_legacy_f32_e32 v62, v63, v60
  db18: v_mul_legacy_f32_e32 v60, v65, v60
  db1c: s_mov_b64 exec, s[0:1]
  db20: v_cmp_eq_u32_e64 s[0:1], -1, v56
  db28: v_cmp_eq_u32_e32 vcc, 0, v8
  db2c: v_mov_b32_e32 v67, v55
  db30: v_mov_b32_e32 v65, v54
  db34: v_mov_b32_e32 v63, v53
  db38: s_xor_b64 s[0:1], s[0:1], -1
  db3c: s_or_b64 s[0:1], s[0:1], vcc
  db40: s_and_saveexec_b64 s[0:1], s[0:1]
  db44: v_cmp_eq_u32_e32 vcc, -1, v56
  db48: v_add_f32_e32 v65, v73, v55
  db4c: v_add_f32_e32 v66, v75, v54
  db50: v_add_f32_e32 v69, v76, v53
  db54: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  db5c: v_rcp_f32_e32 v63, v63
  db60: v_mul_legacy_f32_e32 v67, v65, v63
  db64: v_mul_legacy_f32_e32 v65, v66, v63
  db68: v_mul_legacy_f32_e32 v63, v69, v63
  db6c: s_mov_b64 exec, s[0:1]
  db70: v_cmp_eq_u32_e64 s[0:1], -1, v56
  db78: v_cmp_eq_u32_e32 vcc, 0, v9
  db7c: v_mov_b32_e32 v71, v55
  db80: v_mov_b32_e32 v69, v54
  db84: v_mov_b32_e32 v66, v53
  db88: s_xor_b64 s[0:1], s[0:1], -1
  db8c: s_or_b64 s[0:1], s[0:1], vcc
  db90: s_and_saveexec_b64 s[0:1], s[0:1]
  db94: v_cmp_eq_u32_e32 vcc, -1, v56
  db98: v_add_f32_e32 v69, v73, v55
  db9c: v_add_f32_e32 v73, v75, v54
  dba0: v_add_f32_e32 v75, v76, v53
  dba4: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  dbac: v_rcp_f32_e32 v66, v66
  dbb0: v_mul_legacy_f32_e32 v71, v69, v66
  dbb4: v_mul_legacy_f32_e32 v69, v73, v66
  dbb8: v_mul_legacy_f32_e32 v66, v75, v66
  dbbc: s_mov_b64 exec, s[0:1]
  dbc0: v_cmp_eq_u32_e32 vcc, -1, v56
  dbc4: v_mov_b32_e32 v73, v52
  dbc8: s_xor_b64 s[0:1], vcc, -1
  dbcc: s_and_saveexec_b64 s[0:1], s[0:1]
  dbd0: s_cbranch_execz 12                                   ; -> L_dc04
  dbd4: s_load_dwordx8 s[16:23], s[72:73], 64
  dbdc: s_waitcnt lgkmcnt(0)
  dbe0: image_load v57, [v57,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  dbec: s_waitcnt vmcnt(0)
  dbf0: v_min_f32_e32 v72, 0x461c4000, v57                   ; 0x461c4000=10000f
  dbf8: v_cmp_le_f32_e32 vcc, 0, v57
  dbfc: v_cndmask_b32_e32 v73, 0x461c4000, v72, vcc          ; 0x461c4000=10000f
L_dc04:
  dc04: s_mov_b64 exec, s[0:1]
L_dc08:
  dc08: s_andn2_b64 exec, s[46:47], exec
  dc0c: s_cbranch_execz 0xd9                                 ; -> L_df74
  dc10: v_add_nc_u32_e32 v57, -1, v11
  dc14: v_mov_b32_e32 v73, v52
  dc18: v_mov_b32_e32 v58, v55
  dc1c: v_mov_b32_e32 v59, v54
  dc20: v_mov_b32_e32 v61, v53
  dc24: v_or_b32_e32 v72, v57, v10
  dc28: v_mov_b32_e32 v66, v53
  dc2c: v_mov_b32_e32 v63, v53
  dc30: v_mov_b32_e32 v60, v53
  dc34: v_mov_b32_e32 v68, v53
  dc38: v_mov_b32_e32 v69, v54
  dc3c: v_mov_b32_e32 v65, v54
  dc40: v_mov_b32_e32 v62, v54
  dc44: v_mov_b32_e32 v70, v54
  dc48: v_mov_b32_e32 v71, v55
  dc4c: v_mov_b32_e32 v67, v55
  dc50: v_mov_b32_e32 v64, v55
  dc54: v_mov_b32_e32 v74, v55
  dc58: s_mov_b64 s[60:61], exec
  dc5c: v_cmpx_lt_i32_e32 -1, v72
  dc60: s_cbranch_execz 0xc4                                 ; -> L_df74
  dc64: v_cvt_f32_i32_e32 v58, v10
  dc68: v_cvt_f32_i32_e32 v59, v57
  dc6c: v_mov_b32_e32 v73, v52
  dc70: v_mov_b32_e32 v61, v53
  dc74: v_mov_b32_e32 v66, v53
  dc78: v_cmp_gt_f32_e32 vcc, s92, v58
  dc7c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  dc84: v_mov_b32_e32 v58, v55
  dc88: v_mov_b32_e32 v59, v54
  dc8c: v_mov_b32_e32 v63, v53
  dc90: v_mov_b32_e32 v60, v53
  dc94: v_mov_b32_e32 v68, v53
  dc98: v_mov_b32_e32 v69, v54
  dc9c: v_mov_b32_e32 v65, v54
  dca0: v_mov_b32_e32 v62, v54
  dca4: v_mov_b32_e32 v70, v54
  dca8: v_mov_b32_e32 v71, v55
  dcac: v_mov_b32_e32 v67, v55
  dcb0: v_mov_b32_e32 v64, v55
  dcb4: v_mov_b32_e32 v74, v55
  dcb8: s_and_b64 s[0:1], vcc, s[0:1]
  dcbc: s_and_saveexec_b64 s[74:75], s[0:1]
  dcc0: s_cbranch_execz 0xac                                 ; -> L_df74
  dcc4: image_load v64, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  dcd0: v_mov_b32_e32 v73, v52
  dcd4: v_mov_b32_e32 v58, v55
  dcd8: v_mov_b32_e32 v59, v54
  dcdc: v_mov_b32_e32 v61, v53
  dce0: v_mov_b32_e32 v66, v53
  dce4: v_mov_b32_e32 v63, v53
  dce8: v_mov_b32_e32 v60, v53
  dcec: v_mov_b32_e32 v68, v53
  dcf0: v_mov_b32_e32 v69, v54
  dcf4: v_mov_b32_e32 v65, v54
  dcf8: v_mov_b32_e32 v62, v54
  dcfc: v_mov_b32_e32 v70, v54
  dd00: v_mov_b32_e32 v71, v55
  dd04: v_mov_b32_e32 v67, v55
  dd08: v_mov_b32_e32 v74, v55
  dd0c: s_mov_b64 s[76:77], exec
  dd10: s_waitcnt vmcnt(0)
  dd14: v_and_b32_e32 v72, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  dd1c: v_mov_b32_e32 v64, v55
  dd20: v_cmpx_eq_u32_e32 0, v72
  dd24: s_cbranch_execz 0x93                                 ; -> L_df74
  dd28: s_nop 0
  dd2c: s_nop 0
  dd30: s_nop 0
  dd34: image_load v[74:76], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  dd40: v_mov_b32_e32 v73, v52
  dd44: v_mov_b32_e32 v58, v55
  dd48: v_mov_b32_e32 v59, v54
  dd4c: v_mov_b32_e32 v61, v53
  dd50: v_mov_b32_e32 v66, v53
  dd54: v_mov_b32_e32 v63, v53
  dd58: v_mov_b32_e32 v60, v53
  dd5c: v_mov_b32_e32 v69, v54
  dd60: v_mov_b32_e32 v65, v54
  dd64: v_mov_b32_e32 v62, v54
  dd68: v_mov_b32_e32 v71, v55
  dd6c: v_mov_b32_e32 v67, v55
  dd70: v_mov_b32_e32 v64, v55
  dd74: s_waitcnt vmcnt(0)
  dd78: v_cmp_lg_f32_e32 vcc, 0, v74
  dd7c: v_cmp_lg_f32_e64 s[0:1], 0, v75
  dd84: v_cmp_lg_f32_e64 s[2:3], 0, v76
  dd8c: s_or_b64 s[0:1], vcc, s[0:1]
  dd90: s_or_b64 s[0:1], s[2:3], s[0:1]
  dd94: s_and_saveexec_b64 s[2:3], s[0:1]
  dd98: s_cbranch_execz 0x72                                 ; -> L_df64
  dd9c: s_buffer_load_dword s16, s[48:51], null
  dda4: v_cmp_eq_u32_e32 vcc, -1, v56
  dda8: s_xor_b64 s[0:1], vcc, -1
  ddac: v_cmp_eq_u32_e32 vcc, 0, v6
  ddb0: s_or_b64 s[0:1], s[0:1], vcc
  ddb4: s_waitcnt lgkmcnt(0)
  ddb8: v_mul_legacy_f32_e32 v58, s16, v75
  ddbc: v_mul_legacy_f32_e32 v60, s16, v74
  ddc0: v_mul_legacy_f32_e32 v61, s16, v76
  ddc4: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  ddcc: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  ddd4: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  dddc: v_fma_f32 v59, v59, v96, 1.0
  dde4: v_rcp_f32_e32 v59, v59
  dde8: v_mul_legacy_f32_e32 v70, v58, v59
  ddec: v_mul_legacy_f32_e32 v72, v61, v59
  ddf0: v_mul_legacy_f32_e32 v68, v60, v59
  ddf4: v_mov_b32_e32 v58, v55
  ddf8: v_mov_b32_e32 v59, v54
  ddfc: v_mov_b32_e32 v61, v53
  de00: s_and_saveexec_b64 s[0:1], s[0:1]
  de04: v_cmp_eq_u32_e32 vcc, -1, v56
  de08: v_add_f32_e32 v59, v70, v54
  de0c: v_add_f32_e32 v61, v72, v53
  de10: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  de18: v_rcp_f32_e32 v60, v58
  de1c: v_add_f32_e32 v58, v68, v55
  de20: v_mul_legacy_f32_e32 v58, v58, v60
  de24: v_mul_legacy_f32_e32 v59, v59, v60
  de28: v_mul_legacy_f32_e32 v61, v61, v60
  de2c: s_mov_b64 exec, s[0:1]
  de30: v_cmp_eq_u32_e64 s[0:1], -1, v56
  de38: v_cmp_eq_u32_e32 vcc, 0, v7
  de3c: v_mov_b32_e32 v64, v55
  de40: v_mov_b32_e32 v62, v54
  de44: v_mov_b32_e32 v60, v53
  de48: s_xor_b64 s[0:1], s[0:1], -1
  de4c: s_or_b64 s[0:1], s[0:1], vcc
  de50: s_and_saveexec_b64 s[0:1], s[0:1]
  de54: v_cmp_eq_u32_e32 vcc, -1, v56
  de58: v_add_f32_e32 v62, v68, v55
  de5c: v_add_f32_e32 v63, v70, v54
  de60: v_add_f32_e32 v65, v72, v53
  de64: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  de6c: v_rcp_f32_e32 v60, v60
  de70: v_mul_legacy_f32_e32 v64, v62, v60
  de74: v_mul_legacy_f32_e32 v62, v63, v60
  de78: v_mul_legacy_f32_e32 v60, v65, v60
  de7c: s_mov_b64 exec, s[0:1]
  de80: v_cmp_eq_u32_e64 s[0:1], -1, v56
  de88: v_cmp_eq_u32_e32 vcc, 0, v8
  de8c: v_mov_b32_e32 v67, v55
  de90: v_mov_b32_e32 v65, v54
  de94: v_mov_b32_e32 v63, v53
  de98: s_xor_b64 s[0:1], s[0:1], -1
  de9c: s_or_b64 s[0:1], s[0:1], vcc
  dea0: s_and_saveexec_b64 s[0:1], s[0:1]
  dea4: v_cmp_eq_u32_e32 vcc, -1, v56
  dea8: v_add_f32_e32 v65, v68, v55
  deac: v_add_f32_e32 v66, v70, v54
  deb0: v_add_f32_e32 v69, v72, v53
  deb4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  debc: v_rcp_f32_e32 v63, v63
  dec0: v_mul_legacy_f32_e32 v67, v65, v63
  dec4: v_mul_legacy_f32_e32 v65, v66, v63
  dec8: v_mul_legacy_f32_e32 v63, v69, v63
  decc: s_mov_b64 exec, s[0:1]
  ded0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  ded8: v_cmp_eq_u32_e32 vcc, 0, v9
  dedc: v_mov_b32_e32 v71, v55
  dee0: v_mov_b32_e32 v69, v54
  dee4: v_mov_b32_e32 v66, v53
  dee8: s_xor_b64 s[0:1], s[0:1], -1
  deec: s_or_b64 s[0:1], s[0:1], vcc
  def0: s_and_saveexec_b64 s[0:1], s[0:1]
  def4: v_cmp_eq_u32_e32 vcc, -1, v56
  def8: v_add_f32_e32 v69, v70, v54
  defc: v_add_f32_e32 v68, v68, v55
  df00: v_add_f32_e32 v70, v72, v53
  df04: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  df0c: v_rcp_f32_e32 v66, v66
  df10: v_mul_legacy_f32_e32 v71, v68, v66
  df14: v_mul_legacy_f32_e32 v69, v69, v66
  df18: v_mul_legacy_f32_e32 v66, v70, v66
  df1c: s_mov_b64 exec, s[0:1]
  df20: v_cmp_eq_u32_e32 vcc, -1, v56
  df24: v_mov_b32_e32 v73, v52
  df28: s_xor_b64 s[0:1], vcc, -1
  df2c: s_and_saveexec_b64 s[0:1], s[0:1]
  df30: s_cbranch_execz 12                                   ; -> L_df64
  df34: s_load_dwordx8 s[16:23], s[72:73], 64
  df3c: s_waitcnt lgkmcnt(0)
  df40: image_load v57, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  df4c: s_waitcnt vmcnt(0)
  df50: v_min_f32_e32 v68, 0x461c4000, v57                   ; 0x461c4000=10000f
  df58: v_cmp_le_f32_e32 vcc, 0, v57
  df5c: v_cndmask_b32_e32 v73, 0x461c4000, v68, vcc          ; 0x461c4000=10000f
L_df64:
  df64: s_mov_b64 exec, s[2:3]
  df68: v_mov_b32_e32 v68, v61
  df6c: v_mov_b32_e32 v70, v59
  df70: v_mov_b32_e32 v74, v58
L_df74:
  df74: s_mov_b64 exec, s[46:47]
L_df78:
  df78: s_andn2_b64 exec, s[44:45], exec
  df7c: s_cbranch_execz 0xd1                                 ; -> L_e2c4
  df80: v_add_nc_u32_e32 v57, -1, v11
  df84: v_mov_b32_e32 v66, v53
  df88: v_mov_b32_e32 v63, v53
  df8c: v_mov_b32_e32 v60, v53
  df90: v_mov_b32_e32 v68, v53
  df94: v_or_b32_e32 v58, v57, v10
  df98: v_mov_b32_e32 v69, v54
  df9c: v_mov_b32_e32 v65, v54
  dfa0: v_mov_b32_e32 v62, v54
  dfa4: v_mov_b32_e32 v70, v54
  dfa8: v_mov_b32_e32 v71, v55
  dfac: v_mov_b32_e32 v67, v55
  dfb0: v_mov_b32_e32 v64, v55
  dfb4: v_mov_b32_e32 v74, v55
  dfb8: s_mov_b64 s[46:47], exec
  dfbc: v_cmpx_lt_i32_e32 -1, v58
  dfc0: s_cbranch_execz 0xbb                                 ; -> L_e2b0
  dfc4: v_cvt_f32_i32_e32 v58, v10
  dfc8: v_cvt_f32_i32_e32 v59, v57
  dfcc: v_mov_b32_e32 v66, v53
  dfd0: v_mov_b32_e32 v63, v53
  dfd4: v_mov_b32_e32 v60, v53
  dfd8: v_cmp_gt_f32_e32 vcc, s92, v58
  dfdc: v_cmp_gt_f32_e64 s[0:1], s93, v59
  dfe4: v_mov_b32_e32 v68, v53
  dfe8: v_mov_b32_e32 v69, v54
  dfec: v_mov_b32_e32 v65, v54
  dff0: v_mov_b32_e32 v62, v54
  dff4: v_mov_b32_e32 v70, v54
  dff8: v_mov_b32_e32 v71, v55
  dffc: v_mov_b32_e32 v67, v55
  e000: v_mov_b32_e32 v64, v55
  e004: v_mov_b32_e32 v74, v55
  e008: s_and_b64 s[0:1], vcc, s[0:1]
  e00c: s_and_saveexec_b64 s[60:61], s[0:1]
  e010: s_cbranch_execz 0xa7                                 ; -> L_e2b0
  e014: image_load v58, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  e020: v_mov_b32_e32 v66, v53
  e024: v_mov_b32_e32 v63, v53
  e028: v_mov_b32_e32 v60, v53
  e02c: v_mov_b32_e32 v68, v53
  e030: v_mov_b32_e32 v69, v54
  e034: v_mov_b32_e32 v65, v54
  e038: v_mov_b32_e32 v62, v54
  e03c: v_mov_b32_e32 v70, v54
  e040: v_mov_b32_e32 v71, v55
  e044: v_mov_b32_e32 v67, v55
  e048: v_mov_b32_e32 v64, v55
  e04c: v_mov_b32_e32 v74, v55
  e050: s_mov_b64 s[74:75], exec
  e054: s_waitcnt vmcnt(0)
  e058: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  e060: v_cmpx_eq_u32_e32 0, v58
  e064: s_cbranch_execz 0x92                                 ; -> L_e2b0
  e068: s_nop 0
  e06c: s_nop 0
  e070: s_nop 0
  e074: image_load v[72:74], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  e080: v_mov_b32_e32 v66, v53
  e084: v_mov_b32_e32 v63, v53
  e088: v_mov_b32_e32 v60, v53
  e08c: v_mov_b32_e32 v69, v54
  e090: v_mov_b32_e32 v65, v54
  e094: v_mov_b32_e32 v62, v54
  e098: v_mov_b32_e32 v71, v55
  e09c: v_mov_b32_e32 v67, v55
  e0a0: v_mov_b32_e32 v64, v55
  e0a4: s_waitcnt vmcnt(0)
  e0a8: v_cmp_lg_f32_e32 vcc, 0, v72
  e0ac: v_cmp_lg_f32_e64 s[0:1], 0, v73
  e0b4: v_cmp_lg_f32_e64 s[2:3], 0, v74
  e0bc: s_or_b64 s[0:1], vcc, s[0:1]
  e0c0: s_or_b64 s[0:1], s[2:3], s[0:1]
  e0c4: s_and_saveexec_b64 s[2:3], s[0:1]
  e0c8: s_cbranch_execz 0x75                                 ; -> L_e2a0
  e0cc: s_buffer_load_dword s16, s[48:51], null
  e0d4: v_cmp_eq_u32_e32 vcc, -1, v56
  e0d8: s_xor_b64 s[0:1], vcc, -1
  e0dc: v_cmp_eq_u32_e32 vcc, 0, v6
  e0e0: s_or_b64 s[0:1], s[0:1], vcc
  e0e4: s_waitcnt lgkmcnt(0)
  e0e8: v_mul_legacy_f32_e32 v58, s16, v73
  e0ec: v_mul_legacy_f32_e32 v60, s16, v72
  e0f0: v_mul_legacy_f32_e32 v61, s16, v74
  e0f4: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  e0fc: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  e104: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  e10c: v_fma_f32 v59, v59, v96, 1.0
  e114: v_rcp_f32_e32 v59, v59
  e118: v_mul_legacy_f32_e32 v68, v58, v59
  e11c: v_mul_legacy_f32_e32 v69, v61, v59
  e120: v_mul_legacy_f32_e32 v66, v60, v59
  e124: v_mov_b32_e32 v58, v55
  e128: v_mov_b32_e32 v59, v54
  e12c: v_mov_b32_e32 v61, v53
  e130: s_and_saveexec_b64 s[0:1], s[0:1]
  e134: v_cmp_eq_u32_e32 vcc, -1, v56
  e138: v_add_f32_e32 v59, v68, v54
  e13c: v_add_f32_e32 v61, v69, v53
  e140: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  e148: v_rcp_f32_e32 v60, v58
  e14c: v_add_f32_e32 v58, v66, v55
  e150: v_mul_legacy_f32_e32 v58, v58, v60
  e154: v_mul_legacy_f32_e32 v59, v59, v60
  e158: v_mul_legacy_f32_e32 v61, v61, v60
  e15c: s_mov_b64 exec, s[0:1]
  e160: v_cmp_eq_u32_e64 s[0:1], -1, v56
  e168: v_cmp_eq_u32_e32 vcc, 0, v7
  e16c: v_mov_b32_e32 v64, v55
  e170: v_mov_b32_e32 v62, v54
  e174: v_mov_b32_e32 v60, v53
  e178: s_xor_b64 s[0:1], s[0:1], -1
  e17c: s_or_b64 s[0:1], s[0:1], vcc
  e180: s_and_saveexec_b64 s[0:1], s[0:1]
  e184: v_cmp_eq_u32_e32 vcc, -1, v56
  e188: v_add_f32_e32 v62, v66, v55
  e18c: v_add_f32_e32 v63, v68, v54
  e190: v_add_f32_e32 v65, v69, v53
  e194: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  e19c: v_rcp_f32_e32 v60, v60
  e1a0: v_mul_legacy_f32_e32 v64, v62, v60
  e1a4: v_mul_legacy_f32_e32 v62, v63, v60
  e1a8: v_mul_legacy_f32_e32 v60, v65, v60
  e1ac: s_mov_b64 exec, s[0:1]
  e1b0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  e1b8: v_cmp_eq_u32_e32 vcc, 0, v8
  e1bc: v_mov_b32_e32 v67, v55
  e1c0: v_mov_b32_e32 v65, v54
  e1c4: v_mov_b32_e32 v63, v53
  e1c8: s_xor_b64 s[0:1], s[0:1], -1
  e1cc: s_or_b64 s[0:1], s[0:1], vcc
  e1d0: s_and_saveexec_b64 s[0:1], s[0:1]
  e1d4: v_cmp_eq_u32_e32 vcc, -1, v56
  e1d8: v_add_f32_e32 v65, v66, v55
  e1dc: v_add_f32_e32 v70, v68, v54
  e1e0: v_add_f32_e32 v71, v69, v53
  e1e4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  e1ec: v_rcp_f32_e32 v63, v63
  e1f0: v_mul_legacy_f32_e32 v67, v65, v63
  e1f4: v_mul_legacy_f32_e32 v65, v70, v63
  e1f8: v_mul_legacy_f32_e32 v63, v71, v63
  e1fc: s_mov_b64 exec, s[0:1]
  e200: v_cmp_eq_u32_e64 s[0:1], -1, v56
  e208: v_cmp_eq_u32_e32 vcc, 0, v9
  e20c: s_xor_b64 s[0:1], s[0:1], -1
  e210: s_or_b64 s[0:1], s[0:1], vcc
  e214: s_and_saveexec_b64 s[0:1], s[0:1]
  e218: v_cmp_eq_u32_e32 vcc, -1, v56
  e21c: v_add_f32_e32 v53, v69, v53
  e220: v_add_f32_e32 v54, v68, v54
  e224: v_add_f32_e32 v55, v66, v55
  e228: v_cndmask_b32_e64 v70, 1.0, 2.0, vcc
  e230: v_rcp_f32_e32 v70, v70
  e234: v_mul_legacy_f32_e32 v53, v53, v70
  e238: v_mul_legacy_f32_e32 v54, v54, v70
  e23c: v_mul_legacy_f32_e32 v55, v55, v70
  e240: s_mov_b64 exec, s[0:1]
  e244: v_cmp_eq_u32_e32 vcc, -1, v56
  e248: v_mov_b32_e32 v71, v55
  e24c: v_mov_b32_e32 v69, v54
  e250: v_mov_b32_e32 v66, v53
  e254: s_xor_b64 s[0:1], vcc, -1
  e258: s_and_saveexec_b64 s[0:1], s[0:1]
  e25c: s_cbranch_execz 12                                   ; -> L_e290
  e260: s_load_dwordx8 s[16:23], s[72:73], 64
  e268: s_waitcnt lgkmcnt(0)
  e26c: image_load v52, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  e278: s_waitcnt vmcnt(0)
  e27c: v_min_f32_e32 v53, 0x461c4000, v52                   ; 0x461c4000=10000f
  e284: v_cmp_le_f32_e32 vcc, 0, v52
  e288: v_cndmask_b32_e32 v52, 0x461c4000, v53, vcc          ; 0x461c4000=10000f
L_e290:
  e290: s_mov_b64 exec, s[0:1]
  e294: v_mov_b32_e32 v55, v58
  e298: v_mov_b32_e32 v54, v59
  e29c: v_mov_b32_e32 v53, v61
L_e2a0:
  e2a0: s_mov_b64 exec, s[2:3]
  e2a4: v_mov_b32_e32 v74, v55
  e2a8: v_mov_b32_e32 v70, v54
  e2ac: v_mov_b32_e32 v68, v53
L_e2b0:
  e2b0: s_mov_b64 exec, s[46:47]
  e2b4: v_mov_b32_e32 v61, v53
  e2b8: v_mov_b32_e32 v59, v54
  e2bc: v_mov_b32_e32 v58, v55
  e2c0: v_mov_b32_e32 v73, v52
L_e2c4:
  e2c4: s_mov_b64 exec, s[40:41]
L_e2c8:
  e2c8: s_andn2_b64 exec, s[38:39], exec
  e2cc: s_cbranch_execz 0xc8d                                ; -> L_11504
  e2d0: v_cvt_f32_i32_e32 v58, v75
  e2d4: v_cvt_f32_i32_e32 v59, v72
  e2d8: v_cmp_le_f32_e32 vcc, s92, v58
  e2dc: v_cmp_le_f32_e64 s[0:1], s93, v59
  e2e4: s_or_b64 s[0:1], vcc, s[0:1]
  e2e8: s_and_saveexec_b64 s[40:41], s[0:1]
  e2ec: s_cbranch_execz 0x403                                ; -> L_f2fc
  e2f0: v_or_b32_e32 v58, v72, v57
  e2f4: s_mov_b64 s[42:43], exec
  e2f8: v_cmpx_gt_i32_e32 0, v58
  e2fc: s_cbranch_execz 0xda                                 ; -> L_e668
  e300: v_add_nc_u32_e32 v75, -1, v11
  e304: v_mov_b32_e32 v73, v52
  e308: v_mov_b32_e32 v58, v55
  e30c: v_mov_b32_e32 v59, v54
  e310: v_mov_b32_e32 v61, v53
  e314: v_or_b32_e32 v76, v75, v10
  e318: v_mov_b32_e32 v66, v53
  e31c: v_mov_b32_e32 v63, v53
  e320: v_mov_b32_e32 v60, v53
  e324: v_mov_b32_e32 v68, v53
  e328: v_mov_b32_e32 v69, v54
  e32c: v_mov_b32_e32 v65, v54
  e330: v_mov_b32_e32 v62, v54
  e334: v_mov_b32_e32 v70, v54
  e338: v_mov_b32_e32 v71, v55
  e33c: v_mov_b32_e32 v67, v55
  e340: v_mov_b32_e32 v64, v55
  e344: v_mov_b32_e32 v74, v55
  e348: s_mov_b64 s[44:45], exec
  e34c: v_cmpx_lt_i32_e32 -1, v76
  e350: s_cbranch_execz 0xc4                                 ; -> L_e664
  e354: v_cvt_f32_i32_e32 v58, v10
  e358: v_cvt_f32_i32_e32 v59, v75
  e35c: v_mov_b32_e32 v73, v52
  e360: v_mov_b32_e32 v61, v53
  e364: v_mov_b32_e32 v66, v53
  e368: v_cmp_gt_f32_e32 vcc, s92, v58
  e36c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  e374: v_mov_b32_e32 v58, v55
  e378: v_mov_b32_e32 v59, v54
  e37c: v_mov_b32_e32 v63, v53
  e380: v_mov_b32_e32 v60, v53
  e384: v_mov_b32_e32 v68, v53
  e388: v_mov_b32_e32 v69, v54
  e38c: v_mov_b32_e32 v65, v54
  e390: v_mov_b32_e32 v62, v54
  e394: v_mov_b32_e32 v70, v54
  e398: v_mov_b32_e32 v71, v55
  e39c: v_mov_b32_e32 v67, v55
  e3a0: v_mov_b32_e32 v64, v55
  e3a4: v_mov_b32_e32 v74, v55
  e3a8: s_and_b64 s[0:1], vcc, s[0:1]
  e3ac: s_and_saveexec_b64 s[46:47], s[0:1]
  e3b0: s_cbranch_execz 0xac                                 ; -> L_e664
  e3b4: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  e3c0: v_mov_b32_e32 v73, v52
  e3c4: v_mov_b32_e32 v58, v55
  e3c8: v_mov_b32_e32 v59, v54
  e3cc: v_mov_b32_e32 v61, v53
  e3d0: v_mov_b32_e32 v66, v53
  e3d4: v_mov_b32_e32 v63, v53
  e3d8: v_mov_b32_e32 v60, v53
  e3dc: v_mov_b32_e32 v68, v53
  e3e0: v_mov_b32_e32 v69, v54
  e3e4: v_mov_b32_e32 v65, v54
  e3e8: v_mov_b32_e32 v62, v54
  e3ec: v_mov_b32_e32 v70, v54
  e3f0: v_mov_b32_e32 v71, v55
  e3f4: v_mov_b32_e32 v67, v55
  e3f8: v_mov_b32_e32 v74, v55
  e3fc: s_mov_b64 s[60:61], exec
  e400: s_waitcnt vmcnt(0)
  e404: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  e40c: v_mov_b32_e32 v64, v55
  e410: v_cmpx_eq_u32_e32 0, v76
  e414: s_cbranch_execz 0x93                                 ; -> L_e664
  e418: s_nop 0
  e41c: s_nop 0
  e420: s_nop 0
  e424: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  e430: v_mov_b32_e32 v73, v52
  e434: v_mov_b32_e32 v58, v55
  e438: v_mov_b32_e32 v59, v54
  e43c: v_mov_b32_e32 v61, v53
  e440: v_mov_b32_e32 v66, v53
  e444: v_mov_b32_e32 v63, v53
  e448: v_mov_b32_e32 v60, v53
  e44c: v_mov_b32_e32 v69, v54
  e450: v_mov_b32_e32 v65, v54
  e454: v_mov_b32_e32 v62, v54
  e458: v_mov_b32_e32 v71, v55
  e45c: v_mov_b32_e32 v67, v55
  e460: v_mov_b32_e32 v64, v55
  e464: s_waitcnt vmcnt(0)
  e468: v_cmp_lg_f32_e32 vcc, 0, v76
  e46c: v_cmp_lg_f32_e64 s[0:1], 0, v77
  e474: v_cmp_lg_f32_e64 s[2:3], 0, v78
  e47c: s_or_b64 s[0:1], vcc, s[0:1]
  e480: s_or_b64 s[0:1], s[2:3], s[0:1]
  e484: s_and_saveexec_b64 s[2:3], s[0:1]
  e488: s_cbranch_execz 0x72                                 ; -> L_e654
  e48c: s_buffer_load_dword s16, s[48:51], null
  e494: v_cmp_eq_u32_e32 vcc, -1, v56
  e498: s_xor_b64 s[0:1], vcc, -1
  e49c: v_cmp_eq_u32_e32 vcc, 0, v6
  e4a0: s_or_b64 s[0:1], s[0:1], vcc
  e4a4: s_waitcnt lgkmcnt(0)
  e4a8: v_mul_legacy_f32_e32 v58, s16, v77
  e4ac: v_mul_legacy_f32_e32 v60, s16, v76
  e4b0: v_mul_legacy_f32_e32 v61, s16, v78
  e4b4: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  e4bc: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  e4c4: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  e4cc: v_fma_f32 v59, v59, v96, 1.0
  e4d4: v_rcp_f32_e32 v59, v59
  e4d8: v_mul_legacy_f32_e32 v70, v58, v59
  e4dc: v_mul_legacy_f32_e32 v73, v61, v59
  e4e0: v_mul_legacy_f32_e32 v68, v60, v59
  e4e4: v_mov_b32_e32 v58, v55
  e4e8: v_mov_b32_e32 v59, v54
  e4ec: v_mov_b32_e32 v61, v53
  e4f0: s_and_saveexec_b64 s[0:1], s[0:1]
  e4f4: v_cmp_eq_u32_e32 vcc, -1, v56
  e4f8: v_add_f32_e32 v59, v70, v54
  e4fc: v_add_f32_e32 v61, v73, v53
  e500: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  e508: v_rcp_f32_e32 v60, v58
  e50c: v_add_f32_e32 v58, v68, v55
  e510: v_mul_legacy_f32_e32 v58, v58, v60
  e514: v_mul_legacy_f32_e32 v59, v59, v60
  e518: v_mul_legacy_f32_e32 v61, v61, v60
  e51c: s_mov_b64 exec, s[0:1]
  e520: v_cmp_eq_u32_e64 s[0:1], -1, v56
  e528: v_cmp_eq_u32_e32 vcc, 0, v7
  e52c: v_mov_b32_e32 v64, v55
  e530: v_mov_b32_e32 v62, v54
  e534: v_mov_b32_e32 v60, v53
  e538: s_xor_b64 s[0:1], s[0:1], -1
  e53c: s_or_b64 s[0:1], s[0:1], vcc
  e540: s_and_saveexec_b64 s[0:1], s[0:1]
  e544: v_cmp_eq_u32_e32 vcc, -1, v56
  e548: v_add_f32_e32 v62, v68, v55
  e54c: v_add_f32_e32 v63, v70, v54
  e550: v_add_f32_e32 v65, v73, v53
  e554: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  e55c: v_rcp_f32_e32 v60, v60
  e560: v_mul_legacy_f32_e32 v64, v62, v60
  e564: v_mul_legacy_f32_e32 v62, v63, v60
  e568: v_mul_legacy_f32_e32 v60, v65, v60
  e56c: s_mov_b64 exec, s[0:1]
  e570: v_cmp_eq_u32_e64 s[0:1], -1, v56
  e578: v_cmp_eq_u32_e32 vcc, 0, v8
  e57c: v_mov_b32_e32 v67, v55
  e580: v_mov_b32_e32 v65, v54
  e584: v_mov_b32_e32 v63, v53
  e588: s_xor_b64 s[0:1], s[0:1], -1
  e58c: s_or_b64 s[0:1], s[0:1], vcc
  e590: s_and_saveexec_b64 s[0:1], s[0:1]
  e594: v_cmp_eq_u32_e32 vcc, -1, v56
  e598: v_add_f32_e32 v65, v68, v55
  e59c: v_add_f32_e32 v66, v70, v54
  e5a0: v_add_f32_e32 v69, v73, v53
  e5a4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  e5ac: v_rcp_f32_e32 v63, v63
  e5b0: v_mul_legacy_f32_e32 v67, v65, v63
  e5b4: v_mul_legacy_f32_e32 v65, v66, v63
  e5b8: v_mul_legacy_f32_e32 v63, v69, v63
  e5bc: s_mov_b64 exec, s[0:1]
  e5c0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  e5c8: v_cmp_eq_u32_e32 vcc, 0, v9
  e5cc: v_mov_b32_e32 v71, v55
  e5d0: v_mov_b32_e32 v69, v54
  e5d4: v_mov_b32_e32 v66, v53
  e5d8: s_xor_b64 s[0:1], s[0:1], -1
  e5dc: s_or_b64 s[0:1], s[0:1], vcc
  e5e0: s_and_saveexec_b64 s[0:1], s[0:1]
  e5e4: v_cmp_eq_u32_e32 vcc, -1, v56
  e5e8: v_add_f32_e32 v69, v70, v54
  e5ec: v_add_f32_e32 v68, v68, v55
  e5f0: v_add_f32_e32 v70, v73, v53
  e5f4: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  e5fc: v_rcp_f32_e32 v66, v66
  e600: v_mul_legacy_f32_e32 v71, v68, v66
  e604: v_mul_legacy_f32_e32 v69, v69, v66
  e608: v_mul_legacy_f32_e32 v66, v70, v66
  e60c: s_mov_b64 exec, s[0:1]
  e610: v_cmp_eq_u32_e32 vcc, -1, v56
  e614: v_mov_b32_e32 v73, v52
  e618: s_xor_b64 s[0:1], vcc, -1
  e61c: s_and_saveexec_b64 s[0:1], s[0:1]
  e620: s_cbranch_execz 12                                   ; -> L_e654
  e624: s_load_dwordx8 s[16:23], s[72:73], 64
  e62c: s_waitcnt lgkmcnt(0)
  e630: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  e63c: s_waitcnt vmcnt(0)
  e640: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  e648: v_cmp_le_f32_e32 vcc, 0, v68
  e64c: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_e654:
  e654: s_mov_b64 exec, s[2:3]
  e658: v_mov_b32_e32 v68, v61
  e65c: v_mov_b32_e32 v70, v59
  e660: v_mov_b32_e32 v74, v58
L_e664:
  e664: s_mov_b64 exec, s[44:45]
L_e668:
  e668: s_andn2_b64 exec, s[42:43], exec
  e66c: s_cbranch_execz 0x322                                ; -> L_f2f8
  e670: v_cvt_f32_i32_e32 v58, v57
  e674: v_cvt_f32_i32_e32 v59, v72
  e678: v_cmp_le_f32_e32 vcc, s92, v58
  e67c: v_cmp_le_f32_e64 s[0:1], s93, v59
  e684: s_or_b64 s[0:1], vcc, s[0:1]
  e688: s_and_saveexec_b64 s[44:45], s[0:1]
  e68c: s_cbranch_execz 0xda                                 ; -> L_e9f8
  e690: v_add_nc_u32_e32 v75, -1, v11
  e694: v_mov_b32_e32 v73, v52
  e698: v_mov_b32_e32 v58, v55
  e69c: v_mov_b32_e32 v59, v54
  e6a0: v_mov_b32_e32 v61, v53
  e6a4: v_or_b32_e32 v76, v75, v10
  e6a8: v_mov_b32_e32 v66, v53
  e6ac: v_mov_b32_e32 v63, v53
  e6b0: v_mov_b32_e32 v60, v53
  e6b4: v_mov_b32_e32 v68, v53
  e6b8: v_mov_b32_e32 v69, v54
  e6bc: v_mov_b32_e32 v65, v54
  e6c0: v_mov_b32_e32 v62, v54
  e6c4: v_mov_b32_e32 v70, v54
  e6c8: v_mov_b32_e32 v71, v55
  e6cc: v_mov_b32_e32 v67, v55
  e6d0: v_mov_b32_e32 v64, v55
  e6d4: v_mov_b32_e32 v74, v55
  e6d8: s_mov_b64 s[46:47], exec
  e6dc: v_cmpx_lt_i32_e32 -1, v76
  e6e0: s_cbranch_execz 0xc4                                 ; -> L_e9f4
  e6e4: v_cvt_f32_i32_e32 v58, v10
  e6e8: v_cvt_f32_i32_e32 v59, v75
  e6ec: v_mov_b32_e32 v73, v52
  e6f0: v_mov_b32_e32 v61, v53
  e6f4: v_mov_b32_e32 v66, v53
  e6f8: v_cmp_gt_f32_e32 vcc, s92, v58
  e6fc: v_cmp_gt_f32_e64 s[0:1], s93, v59
  e704: v_mov_b32_e32 v58, v55
  e708: v_mov_b32_e32 v59, v54
  e70c: v_mov_b32_e32 v63, v53
  e710: v_mov_b32_e32 v60, v53
  e714: v_mov_b32_e32 v68, v53
  e718: v_mov_b32_e32 v69, v54
  e71c: v_mov_b32_e32 v65, v54
  e720: v_mov_b32_e32 v62, v54
  e724: v_mov_b32_e32 v70, v54
  e728: v_mov_b32_e32 v71, v55
  e72c: v_mov_b32_e32 v67, v55
  e730: v_mov_b32_e32 v64, v55
  e734: v_mov_b32_e32 v74, v55
  e738: s_and_b64 s[0:1], vcc, s[0:1]
  e73c: s_and_saveexec_b64 s[60:61], s[0:1]
  e740: s_cbranch_execz 0xac                                 ; -> L_e9f4
  e744: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  e750: v_mov_b32_e32 v73, v52
  e754: v_mov_b32_e32 v58, v55
  e758: v_mov_b32_e32 v59, v54
  e75c: v_mov_b32_e32 v61, v53
  e760: v_mov_b32_e32 v66, v53
  e764: v_mov_b32_e32 v63, v53
  e768: v_mov_b32_e32 v60, v53
  e76c: v_mov_b32_e32 v68, v53
  e770: v_mov_b32_e32 v69, v54
  e774: v_mov_b32_e32 v65, v54
  e778: v_mov_b32_e32 v62, v54
  e77c: v_mov_b32_e32 v70, v54
  e780: v_mov_b32_e32 v71, v55
  e784: v_mov_b32_e32 v67, v55
  e788: v_mov_b32_e32 v74, v55
  e78c: s_mov_b64 s[74:75], exec
  e790: s_waitcnt vmcnt(0)
  e794: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  e79c: v_mov_b32_e32 v64, v55
  e7a0: v_cmpx_eq_u32_e32 0, v76
  e7a4: s_cbranch_execz 0x93                                 ; -> L_e9f4
  e7a8: s_nop 0
  e7ac: s_nop 0
  e7b0: s_nop 0
  e7b4: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  e7c0: v_mov_b32_e32 v73, v52
  e7c4: v_mov_b32_e32 v58, v55
  e7c8: v_mov_b32_e32 v59, v54
  e7cc: v_mov_b32_e32 v61, v53
  e7d0: v_mov_b32_e32 v66, v53
  e7d4: v_mov_b32_e32 v63, v53
  e7d8: v_mov_b32_e32 v60, v53
  e7dc: v_mov_b32_e32 v69, v54
  e7e0: v_mov_b32_e32 v65, v54
  e7e4: v_mov_b32_e32 v62, v54
  e7e8: v_mov_b32_e32 v71, v55
  e7ec: v_mov_b32_e32 v67, v55
  e7f0: v_mov_b32_e32 v64, v55
  e7f4: s_waitcnt vmcnt(0)
  e7f8: v_cmp_lg_f32_e32 vcc, 0, v76
  e7fc: v_cmp_lg_f32_e64 s[0:1], 0, v77
  e804: v_cmp_lg_f32_e64 s[2:3], 0, v78
  e80c: s_or_b64 s[0:1], vcc, s[0:1]
  e810: s_or_b64 s[0:1], s[2:3], s[0:1]
  e814: s_and_saveexec_b64 s[2:3], s[0:1]
  e818: s_cbranch_execz 0x72                                 ; -> L_e9e4
  e81c: s_buffer_load_dword s16, s[48:51], null
  e824: v_cmp_eq_u32_e32 vcc, -1, v56
  e828: s_xor_b64 s[0:1], vcc, -1
  e82c: v_cmp_eq_u32_e32 vcc, 0, v6
  e830: s_or_b64 s[0:1], s[0:1], vcc
  e834: s_waitcnt lgkmcnt(0)
  e838: v_mul_legacy_f32_e32 v58, s16, v77
  e83c: v_mul_legacy_f32_e32 v60, s16, v76
  e840: v_mul_legacy_f32_e32 v61, s16, v78
  e844: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  e84c: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  e854: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  e85c: v_fma_f32 v59, v59, v96, 1.0
  e864: v_rcp_f32_e32 v59, v59
  e868: v_mul_legacy_f32_e32 v70, v58, v59
  e86c: v_mul_legacy_f32_e32 v73, v61, v59
  e870: v_mul_legacy_f32_e32 v68, v60, v59
  e874: v_mov_b32_e32 v58, v55
  e878: v_mov_b32_e32 v59, v54
  e87c: v_mov_b32_e32 v61, v53
  e880: s_and_saveexec_b64 s[0:1], s[0:1]
  e884: v_cmp_eq_u32_e32 vcc, -1, v56
  e888: v_add_f32_e32 v59, v70, v54
  e88c: v_add_f32_e32 v61, v73, v53
  e890: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  e898: v_rcp_f32_e32 v60, v58
  e89c: v_add_f32_e32 v58, v68, v55
  e8a0: v_mul_legacy_f32_e32 v58, v58, v60
  e8a4: v_mul_legacy_f32_e32 v59, v59, v60
  e8a8: v_mul_legacy_f32_e32 v61, v61, v60
  e8ac: s_mov_b64 exec, s[0:1]
  e8b0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  e8b8: v_cmp_eq_u32_e32 vcc, 0, v7
  e8bc: v_mov_b32_e32 v64, v55
  e8c0: v_mov_b32_e32 v62, v54
  e8c4: v_mov_b32_e32 v60, v53
  e8c8: s_xor_b64 s[0:1], s[0:1], -1
  e8cc: s_or_b64 s[0:1], s[0:1], vcc
  e8d0: s_and_saveexec_b64 s[0:1], s[0:1]
  e8d4: v_cmp_eq_u32_e32 vcc, -1, v56
  e8d8: v_add_f32_e32 v62, v68, v55
  e8dc: v_add_f32_e32 v63, v70, v54
  e8e0: v_add_f32_e32 v65, v73, v53
  e8e4: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  e8ec: v_rcp_f32_e32 v60, v60
  e8f0: v_mul_legacy_f32_e32 v64, v62, v60
  e8f4: v_mul_legacy_f32_e32 v62, v63, v60
  e8f8: v_mul_legacy_f32_e32 v60, v65, v60
  e8fc: s_mov_b64 exec, s[0:1]
  e900: v_cmp_eq_u32_e64 s[0:1], -1, v56
  e908: v_cmp_eq_u32_e32 vcc, 0, v8
  e90c: v_mov_b32_e32 v67, v55
  e910: v_mov_b32_e32 v65, v54
  e914: v_mov_b32_e32 v63, v53
  e918: s_xor_b64 s[0:1], s[0:1], -1
  e91c: s_or_b64 s[0:1], s[0:1], vcc
  e920: s_and_saveexec_b64 s[0:1], s[0:1]
  e924: v_cmp_eq_u32_e32 vcc, -1, v56
  e928: v_add_f32_e32 v65, v68, v55
  e92c: v_add_f32_e32 v66, v70, v54
  e930: v_add_f32_e32 v69, v73, v53
  e934: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  e93c: v_rcp_f32_e32 v63, v63
  e940: v_mul_legacy_f32_e32 v67, v65, v63
  e944: v_mul_legacy_f32_e32 v65, v66, v63
  e948: v_mul_legacy_f32_e32 v63, v69, v63
  e94c: s_mov_b64 exec, s[0:1]
  e950: v_cmp_eq_u32_e64 s[0:1], -1, v56
  e958: v_cmp_eq_u32_e32 vcc, 0, v9
  e95c: v_mov_b32_e32 v71, v55
  e960: v_mov_b32_e32 v69, v54
  e964: v_mov_b32_e32 v66, v53
  e968: s_xor_b64 s[0:1], s[0:1], -1
  e96c: s_or_b64 s[0:1], s[0:1], vcc
  e970: s_and_saveexec_b64 s[0:1], s[0:1]
  e974: v_cmp_eq_u32_e32 vcc, -1, v56
  e978: v_add_f32_e32 v69, v70, v54
  e97c: v_add_f32_e32 v68, v68, v55
  e980: v_add_f32_e32 v70, v73, v53
  e984: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  e98c: v_rcp_f32_e32 v66, v66
  e990: v_mul_legacy_f32_e32 v71, v68, v66
  e994: v_mul_legacy_f32_e32 v69, v69, v66
  e998: v_mul_legacy_f32_e32 v66, v70, v66
  e99c: s_mov_b64 exec, s[0:1]
  e9a0: v_cmp_eq_u32_e32 vcc, -1, v56
  e9a4: v_mov_b32_e32 v73, v52
  e9a8: s_xor_b64 s[0:1], vcc, -1
  e9ac: s_and_saveexec_b64 s[0:1], s[0:1]
  e9b0: s_cbranch_execz 12                                   ; -> L_e9e4
  e9b4: s_load_dwordx8 s[16:23], s[72:73], 64
  e9bc: s_waitcnt lgkmcnt(0)
  e9c0: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  e9cc: s_waitcnt vmcnt(0)
  e9d0: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  e9d8: v_cmp_le_f32_e32 vcc, 0, v68
  e9dc: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_e9e4:
  e9e4: s_mov_b64 exec, s[2:3]
  e9e8: v_mov_b32_e32 v68, v61
  e9ec: v_mov_b32_e32 v70, v59
  e9f0: v_mov_b32_e32 v74, v58
L_e9f4:
  e9f4: s_mov_b64 exec, s[46:47]
L_e9f8:
  e9f8: s_andn2_b64 exec, s[44:45], exec
  e9fc: s_cbranch_execz 0x23e                                ; -> L_f2f8
  ea00: image_load v58, [v57,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  ea0c: s_mov_b64 s[46:47], exec
  ea10: s_waitcnt vmcnt(0)
  ea14: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  ea1c: v_cmpx_eq_u32_e32 0, v58
  ea20: s_cbranch_execz 0x162                                ; -> L_efac
  ea24: s_nop 0
  ea28: s_nop 0
  ea2c: s_nop 0
  ea30: image_load v[58:60], [v57,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  ea3c: s_waitcnt vmcnt(0)
  ea40: v_cmp_lg_f32_e32 vcc, 0, v58
  ea44: v_cmp_lg_f32_e64 s[0:1], 0, v59
  ea4c: v_cmp_lg_f32_e64 s[2:3], 0, v60
  ea54: s_or_b64 s[0:1], vcc, s[0:1]
  ea58: s_or_b64 s[0:1], s[2:3], s[0:1]
  ea5c: s_and_saveexec_b64 s[60:61], s[0:1]
  ea60: s_cbranch_execz 0x76                                 ; -> L_ec3c
  ea64: s_buffer_load_dword s2, s[48:51], null
  ea6c: v_cmp_eq_u32_e32 vcc, -1, v56
  ea70: v_mov_b32_e32 v74, v55
  ea74: v_mov_b32_e32 v70, v54
  ea78: v_mov_b32_e32 v68, v53
  ea7c: s_xor_b64 s[0:1], vcc, -1
  ea80: v_cmp_eq_u32_e32 vcc, 0, v6
  ea84: s_or_b64 s[0:1], s[0:1], vcc
  ea88: s_waitcnt lgkmcnt(0)
  ea8c: v_mul_legacy_f32_e32 v59, s2, v59
  ea90: v_mul_legacy_f32_e32 v58, s2, v58
  ea94: v_mul_legacy_f32_e32 v60, s2, v60
  ea98: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  eaa0: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  eaa8: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  eab0: v_fma_f32 v61, v61, v96, 1.0
  eab8: v_rcp_f32_e32 v61, v61
  eabc: v_mul_legacy_f32_e32 v73, v58, v61
  eac0: v_mul_legacy_f32_e32 v75, v59, v61
  eac4: v_mul_legacy_f32_e32 v76, v60, v61
  eac8: s_and_saveexec_b64 s[0:1], s[0:1]
  eacc: v_cmp_eq_u32_e32 vcc, -1, v56
  ead0: v_add_f32_e32 v59, v73, v55
  ead4: v_add_f32_e32 v60, v75, v54
  ead8: v_add_f32_e32 v61, v76, v53
  eadc: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  eae4: v_rcp_f32_e32 v58, v58
  eae8: v_mul_legacy_f32_e32 v74, v59, v58
  eaec: v_mul_legacy_f32_e32 v70, v60, v58
  eaf0: v_mul_legacy_f32_e32 v68, v61, v58
  eaf4: s_mov_b64 exec, s[0:1]
  eaf8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  eb00: v_cmp_eq_u32_e32 vcc, 0, v7
  eb04: v_mov_b32_e32 v61, v68
  eb08: v_mov_b32_e32 v59, v70
  eb0c: v_mov_b32_e32 v58, v74
  eb10: v_mov_b32_e32 v64, v55
  eb14: v_mov_b32_e32 v62, v54
  eb18: v_mov_b32_e32 v60, v53
  eb1c: s_xor_b64 s[0:1], s[0:1], -1
  eb20: s_or_b64 s[0:1], s[0:1], vcc
  eb24: s_and_saveexec_b64 s[0:1], s[0:1]
  eb28: v_cmp_eq_u32_e32 vcc, -1, v56
  eb2c: v_add_f32_e32 v62, v73, v55
  eb30: v_add_f32_e32 v63, v75, v54
  eb34: v_add_f32_e32 v65, v76, v53
  eb38: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  eb40: v_rcp_f32_e32 v60, v60
  eb44: v_mul_legacy_f32_e32 v64, v62, v60
  eb48: v_mul_legacy_f32_e32 v62, v63, v60
  eb4c: v_mul_legacy_f32_e32 v60, v65, v60
  eb50: s_mov_b64 exec, s[0:1]
  eb54: v_cmp_eq_u32_e64 s[0:1], -1, v56
  eb5c: v_cmp_eq_u32_e32 vcc, 0, v8
  eb60: v_mov_b32_e32 v67, v55
  eb64: v_mov_b32_e32 v65, v54
  eb68: v_mov_b32_e32 v63, v53
  eb6c: s_xor_b64 s[0:1], s[0:1], -1
  eb70: s_or_b64 s[0:1], s[0:1], vcc
  eb74: s_and_saveexec_b64 s[0:1], s[0:1]
  eb78: v_cmp_eq_u32_e32 vcc, -1, v56
  eb7c: v_add_f32_e32 v65, v73, v55
  eb80: v_add_f32_e32 v66, v75, v54
  eb84: v_add_f32_e32 v69, v76, v53
  eb88: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  eb90: v_rcp_f32_e32 v63, v63
  eb94: v_mul_legacy_f32_e32 v67, v65, v63
  eb98: v_mul_legacy_f32_e32 v65, v66, v63
  eb9c: v_mul_legacy_f32_e32 v63, v69, v63
  eba0: s_mov_b64 exec, s[0:1]
  eba4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  ebac: v_cmp_eq_u32_e32 vcc, 0, v9
  ebb0: v_mov_b32_e32 v71, v55
  ebb4: v_mov_b32_e32 v69, v54
  ebb8: v_mov_b32_e32 v66, v53
  ebbc: s_xor_b64 s[0:1], s[0:1], -1
  ebc0: s_or_b64 s[0:1], s[0:1], vcc
  ebc4: s_and_saveexec_b64 s[0:1], s[0:1]
  ebc8: v_cmp_eq_u32_e32 vcc, -1, v56
  ebcc: v_add_f32_e32 v69, v73, v55
  ebd0: v_add_f32_e32 v73, v75, v54
  ebd4: v_add_f32_e32 v75, v76, v53
  ebd8: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  ebe0: v_rcp_f32_e32 v66, v66
  ebe4: v_mul_legacy_f32_e32 v71, v69, v66
  ebe8: v_mul_legacy_f32_e32 v69, v73, v66
  ebec: v_mul_legacy_f32_e32 v66, v75, v66
  ebf0: s_mov_b64 exec, s[0:1]
  ebf4: v_cmp_eq_u32_e32 vcc, -1, v56
  ebf8: v_mov_b32_e32 v73, v52
  ebfc: s_xor_b64 s[0:1], vcc, -1
  ec00: s_and_saveexec_b64 s[0:1], s[0:1]
  ec04: s_cbranch_execz 12                                   ; -> L_ec38
  ec08: s_load_dwordx8 s[16:23], s[72:73], 64
  ec10: s_waitcnt lgkmcnt(0)
  ec14: image_load v57, [v57,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  ec20: s_waitcnt vmcnt(0)
  ec24: v_min_f32_e32 v72, 0x461c4000, v57                   ; 0x461c4000=10000f
  ec2c: v_cmp_le_f32_e32 vcc, 0, v57
  ec30: v_cndmask_b32_e32 v73, 0x461c4000, v72, vcc          ; 0x461c4000=10000f
L_ec38:
  ec38: s_mov_b64 exec, s[0:1]
L_ec3c:
  ec3c: s_andn2_b64 exec, s[60:61], exec
  ec40: s_cbranch_execz 0xd9                                 ; -> L_efa8
  ec44: v_add_nc_u32_e32 v57, -1, v11
  ec48: v_mov_b32_e32 v73, v52
  ec4c: v_mov_b32_e32 v58, v55
  ec50: v_mov_b32_e32 v59, v54
  ec54: v_mov_b32_e32 v61, v53
  ec58: v_or_b32_e32 v72, v57, v10
  ec5c: v_mov_b32_e32 v66, v53
  ec60: v_mov_b32_e32 v63, v53
  ec64: v_mov_b32_e32 v60, v53
  ec68: v_mov_b32_e32 v68, v53
  ec6c: v_mov_b32_e32 v69, v54
  ec70: v_mov_b32_e32 v65, v54
  ec74: v_mov_b32_e32 v62, v54
  ec78: v_mov_b32_e32 v70, v54
  ec7c: v_mov_b32_e32 v71, v55
  ec80: v_mov_b32_e32 v67, v55
  ec84: v_mov_b32_e32 v64, v55
  ec88: v_mov_b32_e32 v74, v55
  ec8c: s_mov_b64 s[74:75], exec
  ec90: v_cmpx_lt_i32_e32 -1, v72
  ec94: s_cbranch_execz 0xc4                                 ; -> L_efa8
  ec98: v_cvt_f32_i32_e32 v58, v10
  ec9c: v_cvt_f32_i32_e32 v59, v57
  eca0: v_mov_b32_e32 v73, v52
  eca4: v_mov_b32_e32 v61, v53
  eca8: v_mov_b32_e32 v66, v53
  ecac: v_cmp_gt_f32_e32 vcc, s92, v58
  ecb0: v_cmp_gt_f32_e64 s[0:1], s93, v59
  ecb8: v_mov_b32_e32 v58, v55
  ecbc: v_mov_b32_e32 v59, v54
  ecc0: v_mov_b32_e32 v63, v53
  ecc4: v_mov_b32_e32 v60, v53
  ecc8: v_mov_b32_e32 v68, v53
  eccc: v_mov_b32_e32 v69, v54
  ecd0: v_mov_b32_e32 v65, v54
  ecd4: v_mov_b32_e32 v62, v54
  ecd8: v_mov_b32_e32 v70, v54
  ecdc: v_mov_b32_e32 v71, v55
  ece0: v_mov_b32_e32 v67, v55
  ece4: v_mov_b32_e32 v64, v55
  ece8: v_mov_b32_e32 v74, v55
  ecec: s_and_b64 s[0:1], vcc, s[0:1]
  ecf0: s_and_saveexec_b64 s[76:77], s[0:1]
  ecf4: s_cbranch_execz 0xac                                 ; -> L_efa8
  ecf8: image_load v64, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  ed04: v_mov_b32_e32 v73, v52
  ed08: v_mov_b32_e32 v58, v55
  ed0c: v_mov_b32_e32 v59, v54
  ed10: v_mov_b32_e32 v61, v53
  ed14: v_mov_b32_e32 v66, v53
  ed18: v_mov_b32_e32 v63, v53
  ed1c: v_mov_b32_e32 v60, v53
  ed20: v_mov_b32_e32 v68, v53
  ed24: v_mov_b32_e32 v69, v54
  ed28: v_mov_b32_e32 v65, v54
  ed2c: v_mov_b32_e32 v62, v54
  ed30: v_mov_b32_e32 v70, v54
  ed34: v_mov_b32_e32 v71, v55
  ed38: v_mov_b32_e32 v67, v55
  ed3c: v_mov_b32_e32 v74, v55
  ed40: s_mov_b64 s[78:79], exec
  ed44: s_waitcnt vmcnt(0)
  ed48: v_and_b32_e32 v72, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  ed50: v_mov_b32_e32 v64, v55
  ed54: v_cmpx_eq_u32_e32 0, v72
  ed58: s_cbranch_execz 0x93                                 ; -> L_efa8
  ed5c: s_nop 0
  ed60: s_nop 0
  ed64: s_nop 0
  ed68: image_load v[74:76], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  ed74: v_mov_b32_e32 v73, v52
  ed78: v_mov_b32_e32 v58, v55
  ed7c: v_mov_b32_e32 v59, v54
  ed80: v_mov_b32_e32 v61, v53
  ed84: v_mov_b32_e32 v66, v53
  ed88: v_mov_b32_e32 v63, v53
  ed8c: v_mov_b32_e32 v60, v53
  ed90: v_mov_b32_e32 v69, v54
  ed94: v_mov_b32_e32 v65, v54
  ed98: v_mov_b32_e32 v62, v54
  ed9c: v_mov_b32_e32 v71, v55
  eda0: v_mov_b32_e32 v67, v55
  eda4: v_mov_b32_e32 v64, v55
  eda8: s_waitcnt vmcnt(0)
  edac: v_cmp_lg_f32_e32 vcc, 0, v74
  edb0: v_cmp_lg_f32_e64 s[0:1], 0, v75
  edb8: v_cmp_lg_f32_e64 s[2:3], 0, v76
  edc0: s_or_b64 s[0:1], vcc, s[0:1]
  edc4: s_or_b64 s[0:1], s[2:3], s[0:1]
  edc8: s_and_saveexec_b64 s[2:3], s[0:1]
  edcc: s_cbranch_execz 0x72                                 ; -> L_ef98
  edd0: s_buffer_load_dword s16, s[48:51], null
  edd8: v_cmp_eq_u32_e32 vcc, -1, v56
  eddc: s_xor_b64 s[0:1], vcc, -1
  ede0: v_cmp_eq_u32_e32 vcc, 0, v6
  ede4: s_or_b64 s[0:1], s[0:1], vcc
  ede8: s_waitcnt lgkmcnt(0)
  edec: v_mul_legacy_f32_e32 v58, s16, v75
  edf0: v_mul_legacy_f32_e32 v60, s16, v74
  edf4: v_mul_legacy_f32_e32 v61, s16, v76
  edf8: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  ee00: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  ee08: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  ee10: v_fma_f32 v59, v59, v96, 1.0
  ee18: v_rcp_f32_e32 v59, v59
  ee1c: v_mul_legacy_f32_e32 v70, v58, v59
  ee20: v_mul_legacy_f32_e32 v72, v61, v59
  ee24: v_mul_legacy_f32_e32 v68, v60, v59
  ee28: v_mov_b32_e32 v58, v55
  ee2c: v_mov_b32_e32 v59, v54
  ee30: v_mov_b32_e32 v61, v53
  ee34: s_and_saveexec_b64 s[0:1], s[0:1]
  ee38: v_cmp_eq_u32_e32 vcc, -1, v56
  ee3c: v_add_f32_e32 v59, v70, v54
  ee40: v_add_f32_e32 v61, v72, v53
  ee44: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  ee4c: v_rcp_f32_e32 v60, v58
  ee50: v_add_f32_e32 v58, v68, v55
  ee54: v_mul_legacy_f32_e32 v58, v58, v60
  ee58: v_mul_legacy_f32_e32 v59, v59, v60
  ee5c: v_mul_legacy_f32_e32 v61, v61, v60
  ee60: s_mov_b64 exec, s[0:1]
  ee64: v_cmp_eq_u32_e64 s[0:1], -1, v56
  ee6c: v_cmp_eq_u32_e32 vcc, 0, v7
  ee70: v_mov_b32_e32 v64, v55
  ee74: v_mov_b32_e32 v62, v54
  ee78: v_mov_b32_e32 v60, v53
  ee7c: s_xor_b64 s[0:1], s[0:1], -1
  ee80: s_or_b64 s[0:1], s[0:1], vcc
  ee84: s_and_saveexec_b64 s[0:1], s[0:1]
  ee88: v_cmp_eq_u32_e32 vcc, -1, v56
  ee8c: v_add_f32_e32 v62, v68, v55
  ee90: v_add_f32_e32 v63, v70, v54
  ee94: v_add_f32_e32 v65, v72, v53
  ee98: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  eea0: v_rcp_f32_e32 v60, v60
  eea4: v_mul_legacy_f32_e32 v64, v62, v60
  eea8: v_mul_legacy_f32_e32 v62, v63, v60
  eeac: v_mul_legacy_f32_e32 v60, v65, v60
  eeb0: s_mov_b64 exec, s[0:1]
  eeb4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  eebc: v_cmp_eq_u32_e32 vcc, 0, v8
  eec0: v_mov_b32_e32 v67, v55
  eec4: v_mov_b32_e32 v65, v54
  eec8: v_mov_b32_e32 v63, v53
  eecc: s_xor_b64 s[0:1], s[0:1], -1
  eed0: s_or_b64 s[0:1], s[0:1], vcc
  eed4: s_and_saveexec_b64 s[0:1], s[0:1]
  eed8: v_cmp_eq_u32_e32 vcc, -1, v56
  eedc: v_add_f32_e32 v65, v68, v55
  eee0: v_add_f32_e32 v66, v70, v54
  eee4: v_add_f32_e32 v69, v72, v53
  eee8: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  eef0: v_rcp_f32_e32 v63, v63
  eef4: v_mul_legacy_f32_e32 v67, v65, v63
  eef8: v_mul_legacy_f32_e32 v65, v66, v63
  eefc: v_mul_legacy_f32_e32 v63, v69, v63
  ef00: s_mov_b64 exec, s[0:1]
  ef04: v_cmp_eq_u32_e64 s[0:1], -1, v56
  ef0c: v_cmp_eq_u32_e32 vcc, 0, v9
  ef10: v_mov_b32_e32 v71, v55
  ef14: v_mov_b32_e32 v69, v54
  ef18: v_mov_b32_e32 v66, v53
  ef1c: s_xor_b64 s[0:1], s[0:1], -1
  ef20: s_or_b64 s[0:1], s[0:1], vcc
  ef24: s_and_saveexec_b64 s[0:1], s[0:1]
  ef28: v_cmp_eq_u32_e32 vcc, -1, v56
  ef2c: v_add_f32_e32 v69, v70, v54
  ef30: v_add_f32_e32 v68, v68, v55
  ef34: v_add_f32_e32 v70, v72, v53
  ef38: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  ef40: v_rcp_f32_e32 v66, v66
  ef44: v_mul_legacy_f32_e32 v71, v68, v66
  ef48: v_mul_legacy_f32_e32 v69, v69, v66
  ef4c: v_mul_legacy_f32_e32 v66, v70, v66
  ef50: s_mov_b64 exec, s[0:1]
  ef54: v_cmp_eq_u32_e32 vcc, -1, v56
  ef58: v_mov_b32_e32 v73, v52
  ef5c: s_xor_b64 s[0:1], vcc, -1
  ef60: s_and_saveexec_b64 s[0:1], s[0:1]
  ef64: s_cbranch_execz 12                                   ; -> L_ef98
  ef68: s_load_dwordx8 s[16:23], s[72:73], 64
  ef70: s_waitcnt lgkmcnt(0)
  ef74: image_load v57, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  ef80: s_waitcnt vmcnt(0)
  ef84: v_min_f32_e32 v68, 0x461c4000, v57                   ; 0x461c4000=10000f
  ef8c: v_cmp_le_f32_e32 vcc, 0, v57
  ef90: v_cndmask_b32_e32 v73, 0x461c4000, v68, vcc          ; 0x461c4000=10000f
L_ef98:
  ef98: s_mov_b64 exec, s[2:3]
  ef9c: v_mov_b32_e32 v68, v61
  efa0: v_mov_b32_e32 v70, v59
  efa4: v_mov_b32_e32 v74, v58
L_efa8:
  efa8: s_mov_b64 exec, s[60:61]
L_efac:
  efac: s_andn2_b64 exec, s[46:47], exec
  efb0: s_cbranch_execz 0xd1                                 ; -> L_f2f8
  efb4: v_add_nc_u32_e32 v57, -1, v11
  efb8: v_mov_b32_e32 v66, v53
  efbc: v_mov_b32_e32 v63, v53
  efc0: v_mov_b32_e32 v60, v53
  efc4: v_mov_b32_e32 v68, v53
  efc8: v_or_b32_e32 v58, v57, v10
  efcc: v_mov_b32_e32 v69, v54
  efd0: v_mov_b32_e32 v65, v54
  efd4: v_mov_b32_e32 v62, v54
  efd8: v_mov_b32_e32 v70, v54
  efdc: v_mov_b32_e32 v71, v55
  efe0: v_mov_b32_e32 v67, v55
  efe4: v_mov_b32_e32 v64, v55
  efe8: v_mov_b32_e32 v74, v55
  efec: s_mov_b64 s[60:61], exec
  eff0: v_cmpx_lt_i32_e32 -1, v58
  eff4: s_cbranch_execz 0xbb                                 ; -> L_f2e4
  eff8: v_cvt_f32_i32_e32 v58, v10
  effc: v_cvt_f32_i32_e32 v59, v57
  f000: v_mov_b32_e32 v66, v53
  f004: v_mov_b32_e32 v63, v53
  f008: v_mov_b32_e32 v60, v53
  f00c: v_cmp_gt_f32_e32 vcc, s92, v58
  f010: v_cmp_gt_f32_e64 s[0:1], s93, v59
  f018: v_mov_b32_e32 v68, v53
  f01c: v_mov_b32_e32 v69, v54
  f020: v_mov_b32_e32 v65, v54
  f024: v_mov_b32_e32 v62, v54
  f028: v_mov_b32_e32 v70, v54
  f02c: v_mov_b32_e32 v71, v55
  f030: v_mov_b32_e32 v67, v55
  f034: v_mov_b32_e32 v64, v55
  f038: v_mov_b32_e32 v74, v55
  f03c: s_and_b64 s[0:1], vcc, s[0:1]
  f040: s_and_saveexec_b64 s[74:75], s[0:1]
  f044: s_cbranch_execz 0xa7                                 ; -> L_f2e4
  f048: image_load v58, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  f054: v_mov_b32_e32 v66, v53
  f058: v_mov_b32_e32 v63, v53
  f05c: v_mov_b32_e32 v60, v53
  f060: v_mov_b32_e32 v68, v53
  f064: v_mov_b32_e32 v69, v54
  f068: v_mov_b32_e32 v65, v54
  f06c: v_mov_b32_e32 v62, v54
  f070: v_mov_b32_e32 v70, v54
  f074: v_mov_b32_e32 v71, v55
  f078: v_mov_b32_e32 v67, v55
  f07c: v_mov_b32_e32 v64, v55
  f080: v_mov_b32_e32 v74, v55
  f084: s_mov_b64 s[76:77], exec
  f088: s_waitcnt vmcnt(0)
  f08c: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  f094: v_cmpx_eq_u32_e32 0, v58
  f098: s_cbranch_execz 0x92                                 ; -> L_f2e4
  f09c: s_nop 0
  f0a0: s_nop 0
  f0a4: s_nop 0
  f0a8: image_load v[72:74], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  f0b4: v_mov_b32_e32 v66, v53
  f0b8: v_mov_b32_e32 v63, v53
  f0bc: v_mov_b32_e32 v60, v53
  f0c0: v_mov_b32_e32 v69, v54
  f0c4: v_mov_b32_e32 v65, v54
  f0c8: v_mov_b32_e32 v62, v54
  f0cc: v_mov_b32_e32 v71, v55
  f0d0: v_mov_b32_e32 v67, v55
  f0d4: v_mov_b32_e32 v64, v55
  f0d8: s_waitcnt vmcnt(0)
  f0dc: v_cmp_lg_f32_e32 vcc, 0, v72
  f0e0: v_cmp_lg_f32_e64 s[0:1], 0, v73
  f0e8: v_cmp_lg_f32_e64 s[2:3], 0, v74
  f0f0: s_or_b64 s[0:1], vcc, s[0:1]
  f0f4: s_or_b64 s[0:1], s[2:3], s[0:1]
  f0f8: s_and_saveexec_b64 s[2:3], s[0:1]
  f0fc: s_cbranch_execz 0x75                                 ; -> L_f2d4
  f100: s_buffer_load_dword s16, s[48:51], null
  f108: v_cmp_eq_u32_e32 vcc, -1, v56
  f10c: s_xor_b64 s[0:1], vcc, -1
  f110: v_cmp_eq_u32_e32 vcc, 0, v6
  f114: s_or_b64 s[0:1], s[0:1], vcc
  f118: s_waitcnt lgkmcnt(0)
  f11c: v_mul_legacy_f32_e32 v58, s16, v73
  f120: v_mul_legacy_f32_e32 v60, s16, v72
  f124: v_mul_legacy_f32_e32 v61, s16, v74
  f128: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  f130: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  f138: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  f140: v_fma_f32 v59, v59, v96, 1.0
  f148: v_rcp_f32_e32 v59, v59
  f14c: v_mul_legacy_f32_e32 v68, v58, v59
  f150: v_mul_legacy_f32_e32 v69, v61, v59
  f154: v_mul_legacy_f32_e32 v66, v60, v59
  f158: v_mov_b32_e32 v58, v55
  f15c: v_mov_b32_e32 v59, v54
  f160: v_mov_b32_e32 v61, v53
  f164: s_and_saveexec_b64 s[0:1], s[0:1]
  f168: v_cmp_eq_u32_e32 vcc, -1, v56
  f16c: v_add_f32_e32 v59, v68, v54
  f170: v_add_f32_e32 v61, v69, v53
  f174: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  f17c: v_rcp_f32_e32 v60, v58
  f180: v_add_f32_e32 v58, v66, v55
  f184: v_mul_legacy_f32_e32 v58, v58, v60
  f188: v_mul_legacy_f32_e32 v59, v59, v60
  f18c: v_mul_legacy_f32_e32 v61, v61, v60
  f190: s_mov_b64 exec, s[0:1]
  f194: v_cmp_eq_u32_e64 s[0:1], -1, v56
  f19c: v_cmp_eq_u32_e32 vcc, 0, v7
  f1a0: v_mov_b32_e32 v64, v55
  f1a4: v_mov_b32_e32 v62, v54
  f1a8: v_mov_b32_e32 v60, v53
  f1ac: s_xor_b64 s[0:1], s[0:1], -1
  f1b0: s_or_b64 s[0:1], s[0:1], vcc
  f1b4: s_and_saveexec_b64 s[0:1], s[0:1]
  f1b8: v_cmp_eq_u32_e32 vcc, -1, v56
  f1bc: v_add_f32_e32 v62, v66, v55
  f1c0: v_add_f32_e32 v63, v68, v54
  f1c4: v_add_f32_e32 v65, v69, v53
  f1c8: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  f1d0: v_rcp_f32_e32 v60, v60
  f1d4: v_mul_legacy_f32_e32 v64, v62, v60
  f1d8: v_mul_legacy_f32_e32 v62, v63, v60
  f1dc: v_mul_legacy_f32_e32 v60, v65, v60
  f1e0: s_mov_b64 exec, s[0:1]
  f1e4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  f1ec: v_cmp_eq_u32_e32 vcc, 0, v8
  f1f0: v_mov_b32_e32 v67, v55
  f1f4: v_mov_b32_e32 v65, v54
  f1f8: v_mov_b32_e32 v63, v53
  f1fc: s_xor_b64 s[0:1], s[0:1], -1
  f200: s_or_b64 s[0:1], s[0:1], vcc
  f204: s_and_saveexec_b64 s[0:1], s[0:1]
  f208: v_cmp_eq_u32_e32 vcc, -1, v56
  f20c: v_add_f32_e32 v65, v66, v55
  f210: v_add_f32_e32 v70, v68, v54
  f214: v_add_f32_e32 v71, v69, v53
  f218: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  f220: v_rcp_f32_e32 v63, v63
  f224: v_mul_legacy_f32_e32 v67, v65, v63
  f228: v_mul_legacy_f32_e32 v65, v70, v63
  f22c: v_mul_legacy_f32_e32 v63, v71, v63
  f230: s_mov_b64 exec, s[0:1]
  f234: v_cmp_eq_u32_e64 s[0:1], -1, v56
  f23c: v_cmp_eq_u32_e32 vcc, 0, v9
  f240: s_xor_b64 s[0:1], s[0:1], -1
  f244: s_or_b64 s[0:1], s[0:1], vcc
  f248: s_and_saveexec_b64 s[0:1], s[0:1]
  f24c: v_cmp_eq_u32_e32 vcc, -1, v56
  f250: v_add_f32_e32 v53, v69, v53
  f254: v_add_f32_e32 v54, v68, v54
  f258: v_add_f32_e32 v55, v66, v55
  f25c: v_cndmask_b32_e64 v70, 1.0, 2.0, vcc
  f264: v_rcp_f32_e32 v70, v70
  f268: v_mul_legacy_f32_e32 v53, v53, v70
  f26c: v_mul_legacy_f32_e32 v54, v54, v70
  f270: v_mul_legacy_f32_e32 v55, v55, v70
  f274: s_mov_b64 exec, s[0:1]
  f278: v_cmp_eq_u32_e32 vcc, -1, v56
  f27c: v_mov_b32_e32 v71, v55
  f280: v_mov_b32_e32 v69, v54
  f284: v_mov_b32_e32 v66, v53
  f288: s_xor_b64 s[0:1], vcc, -1
  f28c: s_and_saveexec_b64 s[0:1], s[0:1]
  f290: s_cbranch_execz 12                                   ; -> L_f2c4
  f294: s_load_dwordx8 s[16:23], s[72:73], 64
  f29c: s_waitcnt lgkmcnt(0)
  f2a0: image_load v52, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  f2ac: s_waitcnt vmcnt(0)
  f2b0: v_min_f32_e32 v53, 0x461c4000, v52                   ; 0x461c4000=10000f
  f2b8: v_cmp_le_f32_e32 vcc, 0, v52
  f2bc: v_cndmask_b32_e32 v52, 0x461c4000, v53, vcc          ; 0x461c4000=10000f
L_f2c4:
  f2c4: s_mov_b64 exec, s[0:1]
  f2c8: v_mov_b32_e32 v55, v58
  f2cc: v_mov_b32_e32 v54, v59
  f2d0: v_mov_b32_e32 v53, v61
L_f2d4:
  f2d4: s_mov_b64 exec, s[2:3]
  f2d8: v_mov_b32_e32 v74, v55
  f2dc: v_mov_b32_e32 v70, v54
  f2e0: v_mov_b32_e32 v68, v53
L_f2e4:
  f2e4: s_mov_b64 exec, s[60:61]
  f2e8: v_mov_b32_e32 v61, v53
  f2ec: v_mov_b32_e32 v59, v54
  f2f0: v_mov_b32_e32 v58, v55
  f2f4: v_mov_b32_e32 v73, v52
L_f2f8:
  f2f8: s_mov_b64 exec, s[42:43]
L_f2fc:
  f2fc: s_andn2_b64 exec, s[40:41], exec
  f300: s_cbranch_execz 0x880                                ; -> L_11504
  f304: image_load v58, [v75,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  f310: s_mov_b64 s[42:43], exec
  f314: s_waitcnt vmcnt(0)
  f318: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  f320: v_cmpx_eq_u32_e32 0, v58
  f324: s_cbranch_execz 0x48b                                ; -> L_10554
  f328: s_nop 0
  f32c: s_nop 0
  f330: s_nop 0
  f334: image_load v[58:60], [v75,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  f340: s_waitcnt vmcnt(0)
  f344: v_cmp_lg_f32_e32 vcc, 0, v58
  f348: v_cmp_lg_f32_e64 s[0:1], 0, v59
  f350: v_cmp_lg_f32_e64 s[2:3], 0, v60
  f358: s_or_b64 s[0:1], vcc, s[0:1]
  f35c: s_or_b64 s[0:1], s[2:3], s[0:1]
  f360: s_and_saveexec_b64 s[44:45], s[0:1]
  f364: s_cbranch_execz 0x76                                 ; -> L_f540
  f368: s_buffer_load_dword s2, s[48:51], null
  f370: v_cmp_eq_u32_e32 vcc, -1, v56
  f374: v_mov_b32_e32 v74, v55
  f378: v_mov_b32_e32 v70, v54
  f37c: v_mov_b32_e32 v68, v53
  f380: s_xor_b64 s[0:1], vcc, -1
  f384: v_cmp_eq_u32_e32 vcc, 0, v6
  f388: s_or_b64 s[0:1], s[0:1], vcc
  f38c: s_waitcnt lgkmcnt(0)
  f390: v_mul_legacy_f32_e32 v59, s2, v59
  f394: v_mul_legacy_f32_e32 v58, s2, v58
  f398: v_mul_legacy_f32_e32 v60, s2, v60
  f39c: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  f3a4: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  f3ac: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  f3b4: v_fma_f32 v61, v61, v96, 1.0
  f3bc: v_rcp_f32_e32 v61, v61
  f3c0: v_mul_legacy_f32_e32 v73, v58, v61
  f3c4: v_mul_legacy_f32_e32 v76, v59, v61
  f3c8: v_mul_legacy_f32_e32 v77, v60, v61
  f3cc: s_and_saveexec_b64 s[0:1], s[0:1]
  f3d0: v_cmp_eq_u32_e32 vcc, -1, v56
  f3d4: v_add_f32_e32 v59, v73, v55
  f3d8: v_add_f32_e32 v60, v76, v54
  f3dc: v_add_f32_e32 v61, v77, v53
  f3e0: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  f3e8: v_rcp_f32_e32 v58, v58
  f3ec: v_mul_legacy_f32_e32 v74, v59, v58
  f3f0: v_mul_legacy_f32_e32 v70, v60, v58
  f3f4: v_mul_legacy_f32_e32 v68, v61, v58
  f3f8: s_mov_b64 exec, s[0:1]
  f3fc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  f404: v_cmp_eq_u32_e32 vcc, 0, v7
  f408: v_mov_b32_e32 v61, v68
  f40c: v_mov_b32_e32 v59, v70
  f410: v_mov_b32_e32 v58, v74
  f414: v_mov_b32_e32 v64, v55
  f418: v_mov_b32_e32 v62, v54
  f41c: v_mov_b32_e32 v60, v53
  f420: s_xor_b64 s[0:1], s[0:1], -1
  f424: s_or_b64 s[0:1], s[0:1], vcc
  f428: s_and_saveexec_b64 s[0:1], s[0:1]
  f42c: v_cmp_eq_u32_e32 vcc, -1, v56
  f430: v_add_f32_e32 v62, v73, v55
  f434: v_add_f32_e32 v63, v76, v54
  f438: v_add_f32_e32 v65, v77, v53
  f43c: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  f444: v_rcp_f32_e32 v60, v60
  f448: v_mul_legacy_f32_e32 v64, v62, v60
  f44c: v_mul_legacy_f32_e32 v62, v63, v60
  f450: v_mul_legacy_f32_e32 v60, v65, v60
  f454: s_mov_b64 exec, s[0:1]
  f458: v_cmp_eq_u32_e64 s[0:1], -1, v56
  f460: v_cmp_eq_u32_e32 vcc, 0, v8
  f464: v_mov_b32_e32 v67, v55
  f468: v_mov_b32_e32 v65, v54
  f46c: v_mov_b32_e32 v63, v53
  f470: s_xor_b64 s[0:1], s[0:1], -1
  f474: s_or_b64 s[0:1], s[0:1], vcc
  f478: s_and_saveexec_b64 s[0:1], s[0:1]
  f47c: v_cmp_eq_u32_e32 vcc, -1, v56
  f480: v_add_f32_e32 v65, v73, v55
  f484: v_add_f32_e32 v66, v76, v54
  f488: v_add_f32_e32 v69, v77, v53
  f48c: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  f494: v_rcp_f32_e32 v63, v63
  f498: v_mul_legacy_f32_e32 v67, v65, v63
  f49c: v_mul_legacy_f32_e32 v65, v66, v63
  f4a0: v_mul_legacy_f32_e32 v63, v69, v63
  f4a4: s_mov_b64 exec, s[0:1]
  f4a8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  f4b0: v_cmp_eq_u32_e32 vcc, 0, v9
  f4b4: v_mov_b32_e32 v71, v55
  f4b8: v_mov_b32_e32 v69, v54
  f4bc: v_mov_b32_e32 v66, v53
  f4c0: s_xor_b64 s[0:1], s[0:1], -1
  f4c4: s_or_b64 s[0:1], s[0:1], vcc
  f4c8: s_and_saveexec_b64 s[0:1], s[0:1]
  f4cc: v_cmp_eq_u32_e32 vcc, -1, v56
  f4d0: v_add_f32_e32 v69, v73, v55
  f4d4: v_add_f32_e32 v73, v76, v54
  f4d8: v_add_f32_e32 v76, v77, v53
  f4dc: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  f4e4: v_rcp_f32_e32 v66, v66
  f4e8: v_mul_legacy_f32_e32 v71, v69, v66
  f4ec: v_mul_legacy_f32_e32 v69, v73, v66
  f4f0: v_mul_legacy_f32_e32 v66, v76, v66
  f4f4: s_mov_b64 exec, s[0:1]
  f4f8: v_cmp_eq_u32_e32 vcc, -1, v56
  f4fc: v_mov_b32_e32 v73, v52
  f500: s_xor_b64 s[0:1], vcc, -1
  f504: s_and_saveexec_b64 s[0:1], s[0:1]
  f508: s_cbranch_execz 12                                   ; -> L_f53c
  f50c: s_load_dwordx8 s[16:23], s[72:73], 64
  f514: s_waitcnt lgkmcnt(0)
  f518: image_load v73, [v75,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  f524: s_waitcnt vmcnt(0)
  f528: v_min_f32_e32 v75, 0x461c4000, v73                   ; 0x461c4000=10000f
  f530: v_cmp_le_f32_e32 vcc, 0, v73
  f534: v_cndmask_b32_e32 v73, 0x461c4000, v75, vcc          ; 0x461c4000=10000f
L_f53c:
  f53c: s_mov_b64 exec, s[0:1]
L_f540:
  f540: s_andn2_b64 exec, s[44:45], exec
  f544: s_cbranch_execz 0x402                                ; -> L_10550
  f548: v_or_b32_e32 v58, v72, v57
  f54c: s_mov_b64 s[46:47], exec
  f550: v_cmpx_gt_i32_e32 0, v58
  f554: s_cbranch_execz 0xda                                 ; -> L_f8c0
  f558: v_add_nc_u32_e32 v75, -1, v11
  f55c: v_mov_b32_e32 v73, v52
  f560: v_mov_b32_e32 v58, v55
  f564: v_mov_b32_e32 v59, v54
  f568: v_mov_b32_e32 v61, v53
  f56c: v_or_b32_e32 v76, v75, v10
  f570: v_mov_b32_e32 v66, v53
  f574: v_mov_b32_e32 v63, v53
  f578: v_mov_b32_e32 v60, v53
  f57c: v_mov_b32_e32 v68, v53
  f580: v_mov_b32_e32 v69, v54
  f584: v_mov_b32_e32 v65, v54
  f588: v_mov_b32_e32 v62, v54
  f58c: v_mov_b32_e32 v70, v54
  f590: v_mov_b32_e32 v71, v55
  f594: v_mov_b32_e32 v67, v55
  f598: v_mov_b32_e32 v64, v55
  f59c: v_mov_b32_e32 v74, v55
  f5a0: s_mov_b64 s[60:61], exec
  f5a4: v_cmpx_lt_i32_e32 -1, v76
  f5a8: s_cbranch_execz 0xc4                                 ; -> L_f8bc
  f5ac: v_cvt_f32_i32_e32 v58, v10
  f5b0: v_cvt_f32_i32_e32 v59, v75
  f5b4: v_mov_b32_e32 v73, v52
  f5b8: v_mov_b32_e32 v61, v53
  f5bc: v_mov_b32_e32 v66, v53
  f5c0: v_cmp_gt_f32_e32 vcc, s92, v58
  f5c4: v_cmp_gt_f32_e64 s[0:1], s93, v59
  f5cc: v_mov_b32_e32 v58, v55
  f5d0: v_mov_b32_e32 v59, v54
  f5d4: v_mov_b32_e32 v63, v53
  f5d8: v_mov_b32_e32 v60, v53
  f5dc: v_mov_b32_e32 v68, v53
  f5e0: v_mov_b32_e32 v69, v54
  f5e4: v_mov_b32_e32 v65, v54
  f5e8: v_mov_b32_e32 v62, v54
  f5ec: v_mov_b32_e32 v70, v54
  f5f0: v_mov_b32_e32 v71, v55
  f5f4: v_mov_b32_e32 v67, v55
  f5f8: v_mov_b32_e32 v64, v55
  f5fc: v_mov_b32_e32 v74, v55
  f600: s_and_b64 s[0:1], vcc, s[0:1]
  f604: s_and_saveexec_b64 s[74:75], s[0:1]
  f608: s_cbranch_execz 0xac                                 ; -> L_f8bc
  f60c: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  f618: v_mov_b32_e32 v73, v52
  f61c: v_mov_b32_e32 v58, v55
  f620: v_mov_b32_e32 v59, v54
  f624: v_mov_b32_e32 v61, v53
  f628: v_mov_b32_e32 v66, v53
  f62c: v_mov_b32_e32 v63, v53
  f630: v_mov_b32_e32 v60, v53
  f634: v_mov_b32_e32 v68, v53
  f638: v_mov_b32_e32 v69, v54
  f63c: v_mov_b32_e32 v65, v54
  f640: v_mov_b32_e32 v62, v54
  f644: v_mov_b32_e32 v70, v54
  f648: v_mov_b32_e32 v71, v55
  f64c: v_mov_b32_e32 v67, v55
  f650: v_mov_b32_e32 v74, v55
  f654: s_mov_b64 s[76:77], exec
  f658: s_waitcnt vmcnt(0)
  f65c: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  f664: v_mov_b32_e32 v64, v55
  f668: v_cmpx_eq_u32_e32 0, v76
  f66c: s_cbranch_execz 0x93                                 ; -> L_f8bc
  f670: s_nop 0
  f674: s_nop 0
  f678: s_nop 0
  f67c: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  f688: v_mov_b32_e32 v73, v52
  f68c: v_mov_b32_e32 v58, v55
  f690: v_mov_b32_e32 v59, v54
  f694: v_mov_b32_e32 v61, v53
  f698: v_mov_b32_e32 v66, v53
  f69c: v_mov_b32_e32 v63, v53
  f6a0: v_mov_b32_e32 v60, v53
  f6a4: v_mov_b32_e32 v69, v54
  f6a8: v_mov_b32_e32 v65, v54
  f6ac: v_mov_b32_e32 v62, v54
  f6b0: v_mov_b32_e32 v71, v55
  f6b4: v_mov_b32_e32 v67, v55
  f6b8: v_mov_b32_e32 v64, v55
  f6bc: s_waitcnt vmcnt(0)
  f6c0: v_cmp_lg_f32_e32 vcc, 0, v76
  f6c4: v_cmp_lg_f32_e64 s[0:1], 0, v77
  f6cc: v_cmp_lg_f32_e64 s[2:3], 0, v78
  f6d4: s_or_b64 s[0:1], vcc, s[0:1]
  f6d8: s_or_b64 s[0:1], s[2:3], s[0:1]
  f6dc: s_and_saveexec_b64 s[2:3], s[0:1]
  f6e0: s_cbranch_execz 0x72                                 ; -> L_f8ac
  f6e4: s_buffer_load_dword s16, s[48:51], null
  f6ec: v_cmp_eq_u32_e32 vcc, -1, v56
  f6f0: s_xor_b64 s[0:1], vcc, -1
  f6f4: v_cmp_eq_u32_e32 vcc, 0, v6
  f6f8: s_or_b64 s[0:1], s[0:1], vcc
  f6fc: s_waitcnt lgkmcnt(0)
  f700: v_mul_legacy_f32_e32 v58, s16, v77
  f704: v_mul_legacy_f32_e32 v60, s16, v76
  f708: v_mul_legacy_f32_e32 v61, s16, v78
  f70c: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  f714: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  f71c: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  f724: v_fma_f32 v59, v59, v96, 1.0
  f72c: v_rcp_f32_e32 v59, v59
  f730: v_mul_legacy_f32_e32 v70, v58, v59
  f734: v_mul_legacy_f32_e32 v73, v61, v59
  f738: v_mul_legacy_f32_e32 v68, v60, v59
  f73c: v_mov_b32_e32 v58, v55
  f740: v_mov_b32_e32 v59, v54
  f744: v_mov_b32_e32 v61, v53
  f748: s_and_saveexec_b64 s[0:1], s[0:1]
  f74c: v_cmp_eq_u32_e32 vcc, -1, v56
  f750: v_add_f32_e32 v59, v70, v54
  f754: v_add_f32_e32 v61, v73, v53
  f758: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  f760: v_rcp_f32_e32 v60, v58
  f764: v_add_f32_e32 v58, v68, v55
  f768: v_mul_legacy_f32_e32 v58, v58, v60
  f76c: v_mul_legacy_f32_e32 v59, v59, v60
  f770: v_mul_legacy_f32_e32 v61, v61, v60
  f774: s_mov_b64 exec, s[0:1]
  f778: v_cmp_eq_u32_e64 s[0:1], -1, v56
  f780: v_cmp_eq_u32_e32 vcc, 0, v7
  f784: v_mov_b32_e32 v64, v55
  f788: v_mov_b32_e32 v62, v54
  f78c: v_mov_b32_e32 v60, v53
  f790: s_xor_b64 s[0:1], s[0:1], -1
  f794: s_or_b64 s[0:1], s[0:1], vcc
  f798: s_and_saveexec_b64 s[0:1], s[0:1]
  f79c: v_cmp_eq_u32_e32 vcc, -1, v56
  f7a0: v_add_f32_e32 v62, v68, v55
  f7a4: v_add_f32_e32 v63, v70, v54
  f7a8: v_add_f32_e32 v65, v73, v53
  f7ac: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  f7b4: v_rcp_f32_e32 v60, v60
  f7b8: v_mul_legacy_f32_e32 v64, v62, v60
  f7bc: v_mul_legacy_f32_e32 v62, v63, v60
  f7c0: v_mul_legacy_f32_e32 v60, v65, v60
  f7c4: s_mov_b64 exec, s[0:1]
  f7c8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  f7d0: v_cmp_eq_u32_e32 vcc, 0, v8
  f7d4: v_mov_b32_e32 v67, v55
  f7d8: v_mov_b32_e32 v65, v54
  f7dc: v_mov_b32_e32 v63, v53
  f7e0: s_xor_b64 s[0:1], s[0:1], -1
  f7e4: s_or_b64 s[0:1], s[0:1], vcc
  f7e8: s_and_saveexec_b64 s[0:1], s[0:1]
  f7ec: v_cmp_eq_u32_e32 vcc, -1, v56
  f7f0: v_add_f32_e32 v65, v68, v55
  f7f4: v_add_f32_e32 v66, v70, v54
  f7f8: v_add_f32_e32 v69, v73, v53
  f7fc: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  f804: v_rcp_f32_e32 v63, v63
  f808: v_mul_legacy_f32_e32 v67, v65, v63
  f80c: v_mul_legacy_f32_e32 v65, v66, v63
  f810: v_mul_legacy_f32_e32 v63, v69, v63
  f814: s_mov_b64 exec, s[0:1]
  f818: v_cmp_eq_u32_e64 s[0:1], -1, v56
  f820: v_cmp_eq_u32_e32 vcc, 0, v9
  f824: v_mov_b32_e32 v71, v55
  f828: v_mov_b32_e32 v69, v54
  f82c: v_mov_b32_e32 v66, v53
  f830: s_xor_b64 s[0:1], s[0:1], -1
  f834: s_or_b64 s[0:1], s[0:1], vcc
  f838: s_and_saveexec_b64 s[0:1], s[0:1]
  f83c: v_cmp_eq_u32_e32 vcc, -1, v56
  f840: v_add_f32_e32 v69, v70, v54
  f844: v_add_f32_e32 v68, v68, v55
  f848: v_add_f32_e32 v70, v73, v53
  f84c: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  f854: v_rcp_f32_e32 v66, v66
  f858: v_mul_legacy_f32_e32 v71, v68, v66
  f85c: v_mul_legacy_f32_e32 v69, v69, v66
  f860: v_mul_legacy_f32_e32 v66, v70, v66
  f864: s_mov_b64 exec, s[0:1]
  f868: v_cmp_eq_u32_e32 vcc, -1, v56
  f86c: v_mov_b32_e32 v73, v52
  f870: s_xor_b64 s[0:1], vcc, -1
  f874: s_and_saveexec_b64 s[0:1], s[0:1]
  f878: s_cbranch_execz 12                                   ; -> L_f8ac
  f87c: s_load_dwordx8 s[16:23], s[72:73], 64
  f884: s_waitcnt lgkmcnt(0)
  f888: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  f894: s_waitcnt vmcnt(0)
  f898: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  f8a0: v_cmp_le_f32_e32 vcc, 0, v68
  f8a4: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_f8ac:
  f8ac: s_mov_b64 exec, s[2:3]
  f8b0: v_mov_b32_e32 v68, v61
  f8b4: v_mov_b32_e32 v70, v59
  f8b8: v_mov_b32_e32 v74, v58
L_f8bc:
  f8bc: s_mov_b64 exec, s[60:61]
L_f8c0:
  f8c0: s_andn2_b64 exec, s[46:47], exec
  f8c4: s_cbranch_execz 0x322                                ; -> L_10550
  f8c8: v_cvt_f32_i32_e32 v58, v57
  f8cc: v_cvt_f32_i32_e32 v59, v72
  f8d0: v_cmp_le_f32_e32 vcc, s92, v58
  f8d4: v_cmp_le_f32_e64 s[0:1], s93, v59
  f8dc: s_or_b64 s[0:1], vcc, s[0:1]
  f8e0: s_and_saveexec_b64 s[60:61], s[0:1]
  f8e4: s_cbranch_execz 0xda                                 ; -> L_fc50
  f8e8: v_add_nc_u32_e32 v75, -1, v11
  f8ec: v_mov_b32_e32 v73, v52
  f8f0: v_mov_b32_e32 v58, v55
  f8f4: v_mov_b32_e32 v59, v54
  f8f8: v_mov_b32_e32 v61, v53
  f8fc: v_or_b32_e32 v76, v75, v10
  f900: v_mov_b32_e32 v66, v53
  f904: v_mov_b32_e32 v63, v53
  f908: v_mov_b32_e32 v60, v53
  f90c: v_mov_b32_e32 v68, v53
  f910: v_mov_b32_e32 v69, v54
  f914: v_mov_b32_e32 v65, v54
  f918: v_mov_b32_e32 v62, v54
  f91c: v_mov_b32_e32 v70, v54
  f920: v_mov_b32_e32 v71, v55
  f924: v_mov_b32_e32 v67, v55
  f928: v_mov_b32_e32 v64, v55
  f92c: v_mov_b32_e32 v74, v55
  f930: s_mov_b64 s[74:75], exec
  f934: v_cmpx_lt_i32_e32 -1, v76
  f938: s_cbranch_execz 0xc4                                 ; -> L_fc4c
  f93c: v_cvt_f32_i32_e32 v58, v10
  f940: v_cvt_f32_i32_e32 v59, v75
  f944: v_mov_b32_e32 v73, v52
  f948: v_mov_b32_e32 v61, v53
  f94c: v_mov_b32_e32 v66, v53
  f950: v_cmp_gt_f32_e32 vcc, s92, v58
  f954: v_cmp_gt_f32_e64 s[0:1], s93, v59
  f95c: v_mov_b32_e32 v58, v55
  f960: v_mov_b32_e32 v59, v54
  f964: v_mov_b32_e32 v63, v53
  f968: v_mov_b32_e32 v60, v53
  f96c: v_mov_b32_e32 v68, v53
  f970: v_mov_b32_e32 v69, v54
  f974: v_mov_b32_e32 v65, v54
  f978: v_mov_b32_e32 v62, v54
  f97c: v_mov_b32_e32 v70, v54
  f980: v_mov_b32_e32 v71, v55
  f984: v_mov_b32_e32 v67, v55
  f988: v_mov_b32_e32 v64, v55
  f98c: v_mov_b32_e32 v74, v55
  f990: s_and_b64 s[0:1], vcc, s[0:1]
  f994: s_and_saveexec_b64 s[76:77], s[0:1]
  f998: s_cbranch_execz 0xac                                 ; -> L_fc4c
  f99c: image_load v64, [v10,v75], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  f9a8: v_mov_b32_e32 v73, v52
  f9ac: v_mov_b32_e32 v58, v55
  f9b0: v_mov_b32_e32 v59, v54
  f9b4: v_mov_b32_e32 v61, v53
  f9b8: v_mov_b32_e32 v66, v53
  f9bc: v_mov_b32_e32 v63, v53
  f9c0: v_mov_b32_e32 v60, v53
  f9c4: v_mov_b32_e32 v68, v53
  f9c8: v_mov_b32_e32 v69, v54
  f9cc: v_mov_b32_e32 v65, v54
  f9d0: v_mov_b32_e32 v62, v54
  f9d4: v_mov_b32_e32 v70, v54
  f9d8: v_mov_b32_e32 v71, v55
  f9dc: v_mov_b32_e32 v67, v55
  f9e0: v_mov_b32_e32 v74, v55
  f9e4: s_mov_b64 s[78:79], exec
  f9e8: s_waitcnt vmcnt(0)
  f9ec: v_and_b32_e32 v76, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  f9f4: v_mov_b32_e32 v64, v55
  f9f8: v_cmpx_eq_u32_e32 0, v76
  f9fc: s_cbranch_execz 0x93                                 ; -> L_fc4c
  fa00: s_nop 0
  fa04: s_nop 0
  fa08: s_nop 0
  fa0c: image_load v[76:78], [v10,v75], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  fa18: v_mov_b32_e32 v73, v52
  fa1c: v_mov_b32_e32 v58, v55
  fa20: v_mov_b32_e32 v59, v54
  fa24: v_mov_b32_e32 v61, v53
  fa28: v_mov_b32_e32 v66, v53
  fa2c: v_mov_b32_e32 v63, v53
  fa30: v_mov_b32_e32 v60, v53
  fa34: v_mov_b32_e32 v69, v54
  fa38: v_mov_b32_e32 v65, v54
  fa3c: v_mov_b32_e32 v62, v54
  fa40: v_mov_b32_e32 v71, v55
  fa44: v_mov_b32_e32 v67, v55
  fa48: v_mov_b32_e32 v64, v55
  fa4c: s_waitcnt vmcnt(0)
  fa50: v_cmp_lg_f32_e32 vcc, 0, v76
  fa54: v_cmp_lg_f32_e64 s[0:1], 0, v77
  fa5c: v_cmp_lg_f32_e64 s[2:3], 0, v78
  fa64: s_or_b64 s[0:1], vcc, s[0:1]
  fa68: s_or_b64 s[0:1], s[2:3], s[0:1]
  fa6c: s_and_saveexec_b64 s[2:3], s[0:1]
  fa70: s_cbranch_execz 0x72                                 ; -> L_fc3c
  fa74: s_buffer_load_dword s16, s[48:51], null
  fa7c: v_cmp_eq_u32_e32 vcc, -1, v56
  fa80: s_xor_b64 s[0:1], vcc, -1
  fa84: v_cmp_eq_u32_e32 vcc, 0, v6
  fa88: s_or_b64 s[0:1], s[0:1], vcc
  fa8c: s_waitcnt lgkmcnt(0)
  fa90: v_mul_legacy_f32_e32 v58, s16, v77
  fa94: v_mul_legacy_f32_e32 v60, s16, v76
  fa98: v_mul_legacy_f32_e32 v61, s16, v78
  fa9c: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  faa4: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  faac: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  fab4: v_fma_f32 v59, v59, v96, 1.0
  fabc: v_rcp_f32_e32 v59, v59
  fac0: v_mul_legacy_f32_e32 v70, v58, v59
  fac4: v_mul_legacy_f32_e32 v73, v61, v59
  fac8: v_mul_legacy_f32_e32 v68, v60, v59
  facc: v_mov_b32_e32 v58, v55
  fad0: v_mov_b32_e32 v59, v54
  fad4: v_mov_b32_e32 v61, v53
  fad8: s_and_saveexec_b64 s[0:1], s[0:1]
  fadc: v_cmp_eq_u32_e32 vcc, -1, v56
  fae0: v_add_f32_e32 v59, v70, v54
  fae4: v_add_f32_e32 v61, v73, v53
  fae8: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  faf0: v_rcp_f32_e32 v60, v58
  faf4: v_add_f32_e32 v58, v68, v55
  faf8: v_mul_legacy_f32_e32 v58, v58, v60
  fafc: v_mul_legacy_f32_e32 v59, v59, v60
  fb00: v_mul_legacy_f32_e32 v61, v61, v60
  fb04: s_mov_b64 exec, s[0:1]
  fb08: v_cmp_eq_u32_e64 s[0:1], -1, v56
  fb10: v_cmp_eq_u32_e32 vcc, 0, v7
  fb14: v_mov_b32_e32 v64, v55
  fb18: v_mov_b32_e32 v62, v54
  fb1c: v_mov_b32_e32 v60, v53
  fb20: s_xor_b64 s[0:1], s[0:1], -1
  fb24: s_or_b64 s[0:1], s[0:1], vcc
  fb28: s_and_saveexec_b64 s[0:1], s[0:1]
  fb2c: v_cmp_eq_u32_e32 vcc, -1, v56
  fb30: v_add_f32_e32 v62, v68, v55
  fb34: v_add_f32_e32 v63, v70, v54
  fb38: v_add_f32_e32 v65, v73, v53
  fb3c: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  fb44: v_rcp_f32_e32 v60, v60
  fb48: v_mul_legacy_f32_e32 v64, v62, v60
  fb4c: v_mul_legacy_f32_e32 v62, v63, v60
  fb50: v_mul_legacy_f32_e32 v60, v65, v60
  fb54: s_mov_b64 exec, s[0:1]
  fb58: v_cmp_eq_u32_e64 s[0:1], -1, v56
  fb60: v_cmp_eq_u32_e32 vcc, 0, v8
  fb64: v_mov_b32_e32 v67, v55
  fb68: v_mov_b32_e32 v65, v54
  fb6c: v_mov_b32_e32 v63, v53
  fb70: s_xor_b64 s[0:1], s[0:1], -1
  fb74: s_or_b64 s[0:1], s[0:1], vcc
  fb78: s_and_saveexec_b64 s[0:1], s[0:1]
  fb7c: v_cmp_eq_u32_e32 vcc, -1, v56
  fb80: v_add_f32_e32 v65, v68, v55
  fb84: v_add_f32_e32 v66, v70, v54
  fb88: v_add_f32_e32 v69, v73, v53
  fb8c: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  fb94: v_rcp_f32_e32 v63, v63
  fb98: v_mul_legacy_f32_e32 v67, v65, v63
  fb9c: v_mul_legacy_f32_e32 v65, v66, v63
  fba0: v_mul_legacy_f32_e32 v63, v69, v63
  fba4: s_mov_b64 exec, s[0:1]
  fba8: v_cmp_eq_u32_e64 s[0:1], -1, v56
  fbb0: v_cmp_eq_u32_e32 vcc, 0, v9
  fbb4: v_mov_b32_e32 v71, v55
  fbb8: v_mov_b32_e32 v69, v54
  fbbc: v_mov_b32_e32 v66, v53
  fbc0: s_xor_b64 s[0:1], s[0:1], -1
  fbc4: s_or_b64 s[0:1], s[0:1], vcc
  fbc8: s_and_saveexec_b64 s[0:1], s[0:1]
  fbcc: v_cmp_eq_u32_e32 vcc, -1, v56
  fbd0: v_add_f32_e32 v69, v70, v54
  fbd4: v_add_f32_e32 v68, v68, v55
  fbd8: v_add_f32_e32 v70, v73, v53
  fbdc: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  fbe4: v_rcp_f32_e32 v66, v66
  fbe8: v_mul_legacy_f32_e32 v71, v68, v66
  fbec: v_mul_legacy_f32_e32 v69, v69, v66
  fbf0: v_mul_legacy_f32_e32 v66, v70, v66
  fbf4: s_mov_b64 exec, s[0:1]
  fbf8: v_cmp_eq_u32_e32 vcc, -1, v56
  fbfc: v_mov_b32_e32 v73, v52
  fc00: s_xor_b64 s[0:1], vcc, -1
  fc04: s_and_saveexec_b64 s[0:1], s[0:1]
  fc08: s_cbranch_execz 12                                   ; -> L_fc3c
  fc0c: s_load_dwordx8 s[16:23], s[72:73], 64
  fc14: s_waitcnt lgkmcnt(0)
  fc18: image_load v68, [v10,v75], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  fc24: s_waitcnt vmcnt(0)
  fc28: v_min_f32_e32 v70, 0x461c4000, v68                   ; 0x461c4000=10000f
  fc30: v_cmp_le_f32_e32 vcc, 0, v68
  fc34: v_cndmask_b32_e32 v73, 0x461c4000, v70, vcc          ; 0x461c4000=10000f
L_fc3c:
  fc3c: s_mov_b64 exec, s[2:3]
  fc40: v_mov_b32_e32 v68, v61
  fc44: v_mov_b32_e32 v70, v59
  fc48: v_mov_b32_e32 v74, v58
L_fc4c:
  fc4c: s_mov_b64 exec, s[74:75]
L_fc50:
  fc50: s_andn2_b64 exec, s[60:61], exec
  fc54: s_cbranch_execz 0x23e                                ; -> L_10550
  fc58: image_load v58, [v57,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  fc64: s_mov_b64 s[74:75], exec
  fc68: s_waitcnt vmcnt(0)
  fc6c: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  fc74: v_cmpx_eq_u32_e32 0, v58
  fc78: s_cbranch_execz 0x162                                ; -> L_10204
  fc7c: s_nop 0
  fc80: s_nop 0
  fc84: s_nop 0
  fc88: image_load v[58:60], [v57,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  fc94: s_waitcnt vmcnt(0)
  fc98: v_cmp_lg_f32_e32 vcc, 0, v58
  fc9c: v_cmp_lg_f32_e64 s[0:1], 0, v59
  fca4: v_cmp_lg_f32_e64 s[2:3], 0, v60
  fcac: s_or_b64 s[0:1], vcc, s[0:1]
  fcb0: s_or_b64 s[0:1], s[2:3], s[0:1]
  fcb4: s_and_saveexec_b64 s[76:77], s[0:1]
  fcb8: s_cbranch_execz 0x76                                 ; -> L_fe94
  fcbc: s_buffer_load_dword s2, s[48:51], null
  fcc4: v_cmp_eq_u32_e32 vcc, -1, v56
  fcc8: v_mov_b32_e32 v74, v55
  fccc: v_mov_b32_e32 v70, v54
  fcd0: v_mov_b32_e32 v68, v53
  fcd4: s_xor_b64 s[0:1], vcc, -1
  fcd8: v_cmp_eq_u32_e32 vcc, 0, v6
  fcdc: s_or_b64 s[0:1], s[0:1], vcc
  fce0: s_waitcnt lgkmcnt(0)
  fce4: v_mul_legacy_f32_e32 v59, s2, v59
  fce8: v_mul_legacy_f32_e32 v58, s2, v58
  fcec: v_mul_legacy_f32_e32 v60, s2, v60
  fcf0: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  fcf8: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  fd00: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  fd08: v_fma_f32 v61, v61, v96, 1.0
  fd10: v_rcp_f32_e32 v61, v61
  fd14: v_mul_legacy_f32_e32 v73, v58, v61
  fd18: v_mul_legacy_f32_e32 v75, v59, v61
  fd1c: v_mul_legacy_f32_e32 v76, v60, v61
  fd20: s_and_saveexec_b64 s[0:1], s[0:1]
  fd24: v_cmp_eq_u32_e32 vcc, -1, v56
  fd28: v_add_f32_e32 v59, v73, v55
  fd2c: v_add_f32_e32 v60, v75, v54
  fd30: v_add_f32_e32 v61, v76, v53
  fd34: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  fd3c: v_rcp_f32_e32 v58, v58
  fd40: v_mul_legacy_f32_e32 v74, v59, v58
  fd44: v_mul_legacy_f32_e32 v70, v60, v58
  fd48: v_mul_legacy_f32_e32 v68, v61, v58
  fd4c: s_mov_b64 exec, s[0:1]
  fd50: v_cmp_eq_u32_e64 s[0:1], -1, v56
  fd58: v_cmp_eq_u32_e32 vcc, 0, v7
  fd5c: v_mov_b32_e32 v61, v68
  fd60: v_mov_b32_e32 v59, v70
  fd64: v_mov_b32_e32 v58, v74
  fd68: v_mov_b32_e32 v64, v55
  fd6c: v_mov_b32_e32 v62, v54
  fd70: v_mov_b32_e32 v60, v53
  fd74: s_xor_b64 s[0:1], s[0:1], -1
  fd78: s_or_b64 s[0:1], s[0:1], vcc
  fd7c: s_and_saveexec_b64 s[0:1], s[0:1]
  fd80: v_cmp_eq_u32_e32 vcc, -1, v56
  fd84: v_add_f32_e32 v62, v73, v55
  fd88: v_add_f32_e32 v63, v75, v54
  fd8c: v_add_f32_e32 v65, v76, v53
  fd90: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  fd98: v_rcp_f32_e32 v60, v60
  fd9c: v_mul_legacy_f32_e32 v64, v62, v60
  fda0: v_mul_legacy_f32_e32 v62, v63, v60
  fda4: v_mul_legacy_f32_e32 v60, v65, v60
  fda8: s_mov_b64 exec, s[0:1]
  fdac: v_cmp_eq_u32_e64 s[0:1], -1, v56
  fdb4: v_cmp_eq_u32_e32 vcc, 0, v8
  fdb8: v_mov_b32_e32 v67, v55
  fdbc: v_mov_b32_e32 v65, v54
  fdc0: v_mov_b32_e32 v63, v53
  fdc4: s_xor_b64 s[0:1], s[0:1], -1
  fdc8: s_or_b64 s[0:1], s[0:1], vcc
  fdcc: s_and_saveexec_b64 s[0:1], s[0:1]
  fdd0: v_cmp_eq_u32_e32 vcc, -1, v56
  fdd4: v_add_f32_e32 v65, v73, v55
  fdd8: v_add_f32_e32 v66, v75, v54
  fddc: v_add_f32_e32 v69, v76, v53
  fde0: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  fde8: v_rcp_f32_e32 v63, v63
  fdec: v_mul_legacy_f32_e32 v67, v65, v63
  fdf0: v_mul_legacy_f32_e32 v65, v66, v63
  fdf4: v_mul_legacy_f32_e32 v63, v69, v63
  fdf8: s_mov_b64 exec, s[0:1]
  fdfc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  fe04: v_cmp_eq_u32_e32 vcc, 0, v9
  fe08: v_mov_b32_e32 v71, v55
  fe0c: v_mov_b32_e32 v69, v54
  fe10: v_mov_b32_e32 v66, v53
  fe14: s_xor_b64 s[0:1], s[0:1], -1
  fe18: s_or_b64 s[0:1], s[0:1], vcc
  fe1c: s_and_saveexec_b64 s[0:1], s[0:1]
  fe20: v_cmp_eq_u32_e32 vcc, -1, v56
  fe24: v_add_f32_e32 v69, v73, v55
  fe28: v_add_f32_e32 v73, v75, v54
  fe2c: v_add_f32_e32 v75, v76, v53
  fe30: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  fe38: v_rcp_f32_e32 v66, v66
  fe3c: v_mul_legacy_f32_e32 v71, v69, v66
  fe40: v_mul_legacy_f32_e32 v69, v73, v66
  fe44: v_mul_legacy_f32_e32 v66, v75, v66
  fe48: s_mov_b64 exec, s[0:1]
  fe4c: v_cmp_eq_u32_e32 vcc, -1, v56
  fe50: v_mov_b32_e32 v73, v52
  fe54: s_xor_b64 s[0:1], vcc, -1
  fe58: s_and_saveexec_b64 s[0:1], s[0:1]
  fe5c: s_cbranch_execz 12                                   ; -> L_fe90
  fe60: s_load_dwordx8 s[16:23], s[72:73], 64
  fe68: s_waitcnt lgkmcnt(0)
  fe6c: image_load v57, [v57,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  fe78: s_waitcnt vmcnt(0)
  fe7c: v_min_f32_e32 v72, 0x461c4000, v57                   ; 0x461c4000=10000f
  fe84: v_cmp_le_f32_e32 vcc, 0, v57
  fe88: v_cndmask_b32_e32 v73, 0x461c4000, v72, vcc          ; 0x461c4000=10000f
L_fe90:
  fe90: s_mov_b64 exec, s[0:1]
L_fe94:
  fe94: s_andn2_b64 exec, s[76:77], exec
  fe98: s_cbranch_execz 0xd9                                 ; -> L_10200
  fe9c: v_add_nc_u32_e32 v57, -1, v11
  fea0: v_mov_b32_e32 v73, v52
  fea4: v_mov_b32_e32 v58, v55
  fea8: v_mov_b32_e32 v59, v54
  feac: v_mov_b32_e32 v61, v53
  feb0: v_or_b32_e32 v72, v57, v10
  feb4: v_mov_b32_e32 v66, v53
  feb8: v_mov_b32_e32 v63, v53
  febc: v_mov_b32_e32 v60, v53
  fec0: v_mov_b32_e32 v68, v53
  fec4: v_mov_b32_e32 v69, v54
  fec8: v_mov_b32_e32 v65, v54
  fecc: v_mov_b32_e32 v62, v54
  fed0: v_mov_b32_e32 v70, v54
  fed4: v_mov_b32_e32 v71, v55
  fed8: v_mov_b32_e32 v67, v55
  fedc: v_mov_b32_e32 v64, v55
  fee0: v_mov_b32_e32 v74, v55
  fee4: s_mov_b64 s[78:79], exec
  fee8: v_cmpx_lt_i32_e32 -1, v72
  feec: s_cbranch_execz 0xc4                                 ; -> L_10200
  fef0: v_cvt_f32_i32_e32 v58, v10
  fef4: v_cvt_f32_i32_e32 v59, v57
  fef8: v_mov_b32_e32 v73, v52
  fefc: v_mov_b32_e32 v61, v53
  ff00: v_mov_b32_e32 v66, v53
  ff04: v_cmp_gt_f32_e32 vcc, s92, v58
  ff08: v_cmp_gt_f32_e64 s[0:1], s93, v59
  ff10: v_mov_b32_e32 v58, v55
  ff14: v_mov_b32_e32 v59, v54
  ff18: v_mov_b32_e32 v63, v53
  ff1c: v_mov_b32_e32 v60, v53
  ff20: v_mov_b32_e32 v68, v53
  ff24: v_mov_b32_e32 v69, v54
  ff28: v_mov_b32_e32 v65, v54
  ff2c: v_mov_b32_e32 v62, v54
  ff30: v_mov_b32_e32 v70, v54
  ff34: v_mov_b32_e32 v71, v55
  ff38: v_mov_b32_e32 v67, v55
  ff3c: v_mov_b32_e32 v64, v55
  ff40: v_mov_b32_e32 v74, v55
  ff44: s_and_b64 s[0:1], vcc, s[0:1]
  ff48: s_and_saveexec_b64 s[80:81], s[0:1]
  ff4c: s_cbranch_execz 0xac                                 ; -> L_10200
  ff50: image_load v64, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  ff5c: v_mov_b32_e32 v73, v52
  ff60: v_mov_b32_e32 v58, v55
  ff64: v_mov_b32_e32 v59, v54
  ff68: v_mov_b32_e32 v61, v53
  ff6c: v_mov_b32_e32 v66, v53
  ff70: v_mov_b32_e32 v63, v53
  ff74: v_mov_b32_e32 v60, v53
  ff78: v_mov_b32_e32 v68, v53
  ff7c: v_mov_b32_e32 v69, v54
  ff80: v_mov_b32_e32 v65, v54
  ff84: v_mov_b32_e32 v62, v54
  ff88: v_mov_b32_e32 v70, v54
  ff8c: v_mov_b32_e32 v71, v55
  ff90: v_mov_b32_e32 v67, v55
  ff94: v_mov_b32_e32 v74, v55
  ff98: s_mov_b64 s[82:83], exec
  ff9c: s_waitcnt vmcnt(0)
  ffa0: v_and_b32_e32 v72, 0x20000000, v64                   ; 0x20000000=f16(0,0.0078125)
  ffa8: v_mov_b32_e32 v64, v55
  ffac: v_cmpx_eq_u32_e32 0, v72
  ffb0: s_cbranch_execz 0x93                                 ; -> L_10200
  ffb4: s_nop 0
  ffb8: s_nop 0
  ffbc: s_nop 0
  ffc0: image_load v[74:76], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  ffcc: v_mov_b32_e32 v73, v52
  ffd0: v_mov_b32_e32 v58, v55
  ffd4: v_mov_b32_e32 v59, v54
  ffd8: v_mov_b32_e32 v61, v53
  ffdc: v_mov_b32_e32 v66, v53
  ffe0: v_mov_b32_e32 v63, v53
  ffe4: v_mov_b32_e32 v60, v53
  ffe8: v_mov_b32_e32 v69, v54
  ffec: v_mov_b32_e32 v65, v54
  fff0: v_mov_b32_e32 v62, v54
  fff4: v_mov_b32_e32 v71, v55
  fff8: v_mov_b32_e32 v67, v55
  fffc: v_mov_b32_e32 v64, v55
  10000: s_waitcnt vmcnt(0)
  10004: v_cmp_lg_f32_e32 vcc, 0, v74
  10008: v_cmp_lg_f32_e64 s[0:1], 0, v75
  10010: v_cmp_lg_f32_e64 s[2:3], 0, v76
  10018: s_or_b64 s[0:1], vcc, s[0:1]
  1001c: s_or_b64 s[0:1], s[2:3], s[0:1]
  10020: s_and_saveexec_b64 s[2:3], s[0:1]
  10024: s_cbranch_execz 0x72                                 ; -> L_101f0
  10028: s_buffer_load_dword s16, s[48:51], null
  10030: v_cmp_eq_u32_e32 vcc, -1, v56
  10034: s_xor_b64 s[0:1], vcc, -1
  10038: v_cmp_eq_u32_e32 vcc, 0, v6
  1003c: s_or_b64 s[0:1], s[0:1], vcc
  10040: s_waitcnt lgkmcnt(0)
  10044: v_mul_legacy_f32_e32 v58, s16, v75
  10048: v_mul_legacy_f32_e32 v60, s16, v74
  1004c: v_mul_legacy_f32_e32 v61, s16, v76
  10050: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  10058: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  10060: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  10068: v_fma_f32 v59, v59, v96, 1.0
  10070: v_rcp_f32_e32 v59, v59
  10074: v_mul_legacy_f32_e32 v70, v58, v59
  10078: v_mul_legacy_f32_e32 v72, v61, v59
  1007c: v_mul_legacy_f32_e32 v68, v60, v59
  10080: v_mov_b32_e32 v58, v55
  10084: v_mov_b32_e32 v59, v54
  10088: v_mov_b32_e32 v61, v53
  1008c: s_and_saveexec_b64 s[0:1], s[0:1]
  10090: v_cmp_eq_u32_e32 vcc, -1, v56
  10094: v_add_f32_e32 v59, v70, v54
  10098: v_add_f32_e32 v61, v72, v53
  1009c: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  100a4: v_rcp_f32_e32 v60, v58
  100a8: v_add_f32_e32 v58, v68, v55
  100ac: v_mul_legacy_f32_e32 v58, v58, v60
  100b0: v_mul_legacy_f32_e32 v59, v59, v60
  100b4: v_mul_legacy_f32_e32 v61, v61, v60
  100b8: s_mov_b64 exec, s[0:1]
  100bc: v_cmp_eq_u32_e64 s[0:1], -1, v56
  100c4: v_cmp_eq_u32_e32 vcc, 0, v7
  100c8: v_mov_b32_e32 v64, v55
  100cc: v_mov_b32_e32 v62, v54
  100d0: v_mov_b32_e32 v60, v53
  100d4: s_xor_b64 s[0:1], s[0:1], -1
  100d8: s_or_b64 s[0:1], s[0:1], vcc
  100dc: s_and_saveexec_b64 s[0:1], s[0:1]
  100e0: v_cmp_eq_u32_e32 vcc, -1, v56
  100e4: v_add_f32_e32 v62, v68, v55
  100e8: v_add_f32_e32 v63, v70, v54
  100ec: v_add_f32_e32 v65, v72, v53
  100f0: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  100f8: v_rcp_f32_e32 v60, v60
  100fc: v_mul_legacy_f32_e32 v64, v62, v60
  10100: v_mul_legacy_f32_e32 v62, v63, v60
  10104: v_mul_legacy_f32_e32 v60, v65, v60
  10108: s_mov_b64 exec, s[0:1]
  1010c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  10114: v_cmp_eq_u32_e32 vcc, 0, v8
  10118: v_mov_b32_e32 v67, v55
  1011c: v_mov_b32_e32 v65, v54
  10120: v_mov_b32_e32 v63, v53
  10124: s_xor_b64 s[0:1], s[0:1], -1
  10128: s_or_b64 s[0:1], s[0:1], vcc
  1012c: s_and_saveexec_b64 s[0:1], s[0:1]
  10130: v_cmp_eq_u32_e32 vcc, -1, v56
  10134: v_add_f32_e32 v65, v68, v55
  10138: v_add_f32_e32 v66, v70, v54
  1013c: v_add_f32_e32 v69, v72, v53
  10140: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  10148: v_rcp_f32_e32 v63, v63
  1014c: v_mul_legacy_f32_e32 v67, v65, v63
  10150: v_mul_legacy_f32_e32 v65, v66, v63
  10154: v_mul_legacy_f32_e32 v63, v69, v63
  10158: s_mov_b64 exec, s[0:1]
  1015c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  10164: v_cmp_eq_u32_e32 vcc, 0, v9
  10168: v_mov_b32_e32 v71, v55
  1016c: v_mov_b32_e32 v69, v54
  10170: v_mov_b32_e32 v66, v53
  10174: s_xor_b64 s[0:1], s[0:1], -1
  10178: s_or_b64 s[0:1], s[0:1], vcc
  1017c: s_and_saveexec_b64 s[0:1], s[0:1]
  10180: v_cmp_eq_u32_e32 vcc, -1, v56
  10184: v_add_f32_e32 v69, v70, v54
  10188: v_add_f32_e32 v68, v68, v55
  1018c: v_add_f32_e32 v70, v72, v53
  10190: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  10198: v_rcp_f32_e32 v66, v66
  1019c: v_mul_legacy_f32_e32 v71, v68, v66
  101a0: v_mul_legacy_f32_e32 v69, v69, v66
  101a4: v_mul_legacy_f32_e32 v66, v70, v66
  101a8: s_mov_b64 exec, s[0:1]
  101ac: v_cmp_eq_u32_e32 vcc, -1, v56
  101b0: v_mov_b32_e32 v73, v52
  101b4: s_xor_b64 s[0:1], vcc, -1
  101b8: s_and_saveexec_b64 s[0:1], s[0:1]
  101bc: s_cbranch_execz 12                                   ; -> L_101f0
  101c0: s_load_dwordx8 s[16:23], s[72:73], 64
  101c8: s_waitcnt lgkmcnt(0)
  101cc: image_load v57, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  101d8: s_waitcnt vmcnt(0)
  101dc: v_min_f32_e32 v68, 0x461c4000, v57                   ; 0x461c4000=10000f
  101e4: v_cmp_le_f32_e32 vcc, 0, v57
  101e8: v_cndmask_b32_e32 v73, 0x461c4000, v68, vcc          ; 0x461c4000=10000f
L_101f0:
  101f0: s_mov_b64 exec, s[2:3]
  101f4: v_mov_b32_e32 v68, v61
  101f8: v_mov_b32_e32 v70, v59
  101fc: v_mov_b32_e32 v74, v58
L_10200:
  10200: s_mov_b64 exec, s[76:77]
L_10204:
  10204: s_andn2_b64 exec, s[74:75], exec
  10208: s_cbranch_execz 0xd1                                 ; -> L_10550
  1020c: v_add_nc_u32_e32 v57, -1, v11
  10210: v_mov_b32_e32 v66, v53
  10214: v_mov_b32_e32 v63, v53
  10218: v_mov_b32_e32 v60, v53
  1021c: v_mov_b32_e32 v68, v53
  10220: v_or_b32_e32 v58, v57, v10
  10224: v_mov_b32_e32 v69, v54
  10228: v_mov_b32_e32 v65, v54
  1022c: v_mov_b32_e32 v62, v54
  10230: v_mov_b32_e32 v70, v54
  10234: v_mov_b32_e32 v71, v55
  10238: v_mov_b32_e32 v67, v55
  1023c: v_mov_b32_e32 v64, v55
  10240: v_mov_b32_e32 v74, v55
  10244: s_mov_b64 s[76:77], exec
  10248: v_cmpx_lt_i32_e32 -1, v58
  1024c: s_cbranch_execz 0xbb                                 ; -> L_1053c
  10250: v_cvt_f32_i32_e32 v58, v10
  10254: v_cvt_f32_i32_e32 v59, v57
  10258: v_mov_b32_e32 v66, v53
  1025c: v_mov_b32_e32 v63, v53
  10260: v_mov_b32_e32 v60, v53
  10264: v_cmp_gt_f32_e32 vcc, s92, v58
  10268: v_cmp_gt_f32_e64 s[0:1], s93, v59
  10270: v_mov_b32_e32 v68, v53
  10274: v_mov_b32_e32 v69, v54
  10278: v_mov_b32_e32 v65, v54
  1027c: v_mov_b32_e32 v62, v54
  10280: v_mov_b32_e32 v70, v54
  10284: v_mov_b32_e32 v71, v55
  10288: v_mov_b32_e32 v67, v55
  1028c: v_mov_b32_e32 v64, v55
  10290: v_mov_b32_e32 v74, v55
  10294: s_and_b64 s[0:1], vcc, s[0:1]
  10298: s_and_saveexec_b64 s[78:79], s[0:1]
  1029c: s_cbranch_execz 0xa7                                 ; -> L_1053c
  102a0: image_load v58, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  102ac: v_mov_b32_e32 v66, v53
  102b0: v_mov_b32_e32 v63, v53
  102b4: v_mov_b32_e32 v60, v53
  102b8: v_mov_b32_e32 v68, v53
  102bc: v_mov_b32_e32 v69, v54
  102c0: v_mov_b32_e32 v65, v54
  102c4: v_mov_b32_e32 v62, v54
  102c8: v_mov_b32_e32 v70, v54
  102cc: v_mov_b32_e32 v71, v55
  102d0: v_mov_b32_e32 v67, v55
  102d4: v_mov_b32_e32 v64, v55
  102d8: v_mov_b32_e32 v74, v55
  102dc: s_mov_b64 s[80:81], exec
  102e0: s_waitcnt vmcnt(0)
  102e4: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  102ec: v_cmpx_eq_u32_e32 0, v58
  102f0: s_cbranch_execz 0x92                                 ; -> L_1053c
  102f4: s_nop 0
  102f8: s_nop 0
  102fc: s_nop 0
  10300: image_load v[72:74], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1030c: v_mov_b32_e32 v66, v53
  10310: v_mov_b32_e32 v63, v53
  10314: v_mov_b32_e32 v60, v53
  10318: v_mov_b32_e32 v69, v54
  1031c: v_mov_b32_e32 v65, v54
  10320: v_mov_b32_e32 v62, v54
  10324: v_mov_b32_e32 v71, v55
  10328: v_mov_b32_e32 v67, v55
  1032c: v_mov_b32_e32 v64, v55
  10330: s_waitcnt vmcnt(0)
  10334: v_cmp_lg_f32_e32 vcc, 0, v72
  10338: v_cmp_lg_f32_e64 s[0:1], 0, v73
  10340: v_cmp_lg_f32_e64 s[2:3], 0, v74
  10348: s_or_b64 s[0:1], vcc, s[0:1]
  1034c: s_or_b64 s[0:1], s[2:3], s[0:1]
  10350: s_and_saveexec_b64 s[2:3], s[0:1]
  10354: s_cbranch_execz 0x75                                 ; -> L_1052c
  10358: s_buffer_load_dword s16, s[48:51], null
  10360: v_cmp_eq_u32_e32 vcc, -1, v56
  10364: s_xor_b64 s[0:1], vcc, -1
  10368: v_cmp_eq_u32_e32 vcc, 0, v6
  1036c: s_or_b64 s[0:1], s[0:1], vcc
  10370: s_waitcnt lgkmcnt(0)
  10374: v_mul_legacy_f32_e32 v58, s16, v73
  10378: v_mul_legacy_f32_e32 v60, s16, v72
  1037c: v_mul_legacy_f32_e32 v61, s16, v74
  10380: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  10388: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  10390: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  10398: v_fma_f32 v59, v59, v96, 1.0
  103a0: v_rcp_f32_e32 v59, v59
  103a4: v_mul_legacy_f32_e32 v68, v58, v59
  103a8: v_mul_legacy_f32_e32 v69, v61, v59
  103ac: v_mul_legacy_f32_e32 v66, v60, v59
  103b0: v_mov_b32_e32 v58, v55
  103b4: v_mov_b32_e32 v59, v54
  103b8: v_mov_b32_e32 v61, v53
  103bc: s_and_saveexec_b64 s[0:1], s[0:1]
  103c0: v_cmp_eq_u32_e32 vcc, -1, v56
  103c4: v_add_f32_e32 v59, v68, v54
  103c8: v_add_f32_e32 v61, v69, v53
  103cc: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  103d4: v_rcp_f32_e32 v60, v58
  103d8: v_add_f32_e32 v58, v66, v55
  103dc: v_mul_legacy_f32_e32 v58, v58, v60
  103e0: v_mul_legacy_f32_e32 v59, v59, v60
  103e4: v_mul_legacy_f32_e32 v61, v61, v60
  103e8: s_mov_b64 exec, s[0:1]
  103ec: v_cmp_eq_u32_e64 s[0:1], -1, v56
  103f4: v_cmp_eq_u32_e32 vcc, 0, v7
  103f8: v_mov_b32_e32 v64, v55
  103fc: v_mov_b32_e32 v62, v54
  10400: v_mov_b32_e32 v60, v53
  10404: s_xor_b64 s[0:1], s[0:1], -1
  10408: s_or_b64 s[0:1], s[0:1], vcc
  1040c: s_and_saveexec_b64 s[0:1], s[0:1]
  10410: v_cmp_eq_u32_e32 vcc, -1, v56
  10414: v_add_f32_e32 v62, v66, v55
  10418: v_add_f32_e32 v63, v68, v54
  1041c: v_add_f32_e32 v65, v69, v53
  10420: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  10428: v_rcp_f32_e32 v60, v60
  1042c: v_mul_legacy_f32_e32 v64, v62, v60
  10430: v_mul_legacy_f32_e32 v62, v63, v60
  10434: v_mul_legacy_f32_e32 v60, v65, v60
  10438: s_mov_b64 exec, s[0:1]
  1043c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  10444: v_cmp_eq_u32_e32 vcc, 0, v8
  10448: v_mov_b32_e32 v67, v55
  1044c: v_mov_b32_e32 v65, v54
  10450: v_mov_b32_e32 v63, v53
  10454: s_xor_b64 s[0:1], s[0:1], -1
  10458: s_or_b64 s[0:1], s[0:1], vcc
  1045c: s_and_saveexec_b64 s[0:1], s[0:1]
  10460: v_cmp_eq_u32_e32 vcc, -1, v56
  10464: v_add_f32_e32 v65, v66, v55
  10468: v_add_f32_e32 v70, v68, v54
  1046c: v_add_f32_e32 v71, v69, v53
  10470: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  10478: v_rcp_f32_e32 v63, v63
  1047c: v_mul_legacy_f32_e32 v67, v65, v63
  10480: v_mul_legacy_f32_e32 v65, v70, v63
  10484: v_mul_legacy_f32_e32 v63, v71, v63
  10488: s_mov_b64 exec, s[0:1]
  1048c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  10494: v_cmp_eq_u32_e32 vcc, 0, v9
  10498: s_xor_b64 s[0:1], s[0:1], -1
  1049c: s_or_b64 s[0:1], s[0:1], vcc
  104a0: s_and_saveexec_b64 s[0:1], s[0:1]
  104a4: v_cmp_eq_u32_e32 vcc, -1, v56
  104a8: v_add_f32_e32 v53, v69, v53
  104ac: v_add_f32_e32 v54, v68, v54
  104b0: v_add_f32_e32 v55, v66, v55
  104b4: v_cndmask_b32_e64 v70, 1.0, 2.0, vcc
  104bc: v_rcp_f32_e32 v70, v70
  104c0: v_mul_legacy_f32_e32 v53, v53, v70
  104c4: v_mul_legacy_f32_e32 v54, v54, v70
  104c8: v_mul_legacy_f32_e32 v55, v55, v70
  104cc: s_mov_b64 exec, s[0:1]
  104d0: v_cmp_eq_u32_e32 vcc, -1, v56
  104d4: v_mov_b32_e32 v71, v55
  104d8: v_mov_b32_e32 v69, v54
  104dc: v_mov_b32_e32 v66, v53
  104e0: s_xor_b64 s[0:1], vcc, -1
  104e4: s_and_saveexec_b64 s[0:1], s[0:1]
  104e8: s_cbranch_execz 12                                   ; -> L_1051c
  104ec: s_load_dwordx8 s[16:23], s[72:73], 64
  104f4: s_waitcnt lgkmcnt(0)
  104f8: image_load v52, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  10504: s_waitcnt vmcnt(0)
  10508: v_min_f32_e32 v53, 0x461c4000, v52                   ; 0x461c4000=10000f
  10510: v_cmp_le_f32_e32 vcc, 0, v52
  10514: v_cndmask_b32_e32 v52, 0x461c4000, v53, vcc          ; 0x461c4000=10000f
L_1051c:
  1051c: s_mov_b64 exec, s[0:1]
  10520: v_mov_b32_e32 v55, v58
  10524: v_mov_b32_e32 v54, v59
  10528: v_mov_b32_e32 v53, v61
L_1052c:
  1052c: s_mov_b64 exec, s[2:3]
  10530: v_mov_b32_e32 v74, v55
  10534: v_mov_b32_e32 v70, v54
  10538: v_mov_b32_e32 v68, v53
L_1053c:
  1053c: s_mov_b64 exec, s[76:77]
  10540: v_mov_b32_e32 v61, v53
  10544: v_mov_b32_e32 v59, v54
  10548: v_mov_b32_e32 v58, v55
  1054c: v_mov_b32_e32 v73, v52
L_10550:
  10550: s_mov_b64 exec, s[44:45]
L_10554:
  10554: s_andn2_b64 exec, s[42:43], exec
  10558: s_cbranch_execz 0x3ea                                ; -> L_11504
  1055c: v_or_b32_e32 v58, v72, v57
  10560: s_mov_b64 s[44:45], exec
  10564: v_cmpx_gt_i32_e32 0, v58
  10568: s_cbranch_execz 0xd0                                 ; -> L_108ac
  1056c: v_add_nc_u32_e32 v57, -1, v11
  10570: v_mov_b32_e32 v66, v53
  10574: v_mov_b32_e32 v63, v53
  10578: v_mov_b32_e32 v60, v53
  1057c: v_mov_b32_e32 v68, v53
  10580: v_or_b32_e32 v58, v57, v10
  10584: v_mov_b32_e32 v69, v54
  10588: v_mov_b32_e32 v65, v54
  1058c: v_mov_b32_e32 v62, v54
  10590: v_mov_b32_e32 v70, v54
  10594: v_mov_b32_e32 v71, v55
  10598: v_mov_b32_e32 v67, v55
  1059c: v_mov_b32_e32 v64, v55
  105a0: v_mov_b32_e32 v74, v55
  105a4: s_mov_b64 s[46:47], exec
  105a8: v_cmpx_lt_i32_e32 -1, v58
  105ac: s_cbranch_execz 0xbb                                 ; -> L_1089c
  105b0: v_cvt_f32_i32_e32 v58, v10
  105b4: v_cvt_f32_i32_e32 v59, v57
  105b8: v_mov_b32_e32 v66, v53
  105bc: v_mov_b32_e32 v63, v53
  105c0: v_mov_b32_e32 v60, v53
  105c4: v_cmp_gt_f32_e32 vcc, s92, v58
  105c8: v_cmp_gt_f32_e64 s[0:1], s93, v59
  105d0: v_mov_b32_e32 v68, v53
  105d4: v_mov_b32_e32 v69, v54
  105d8: v_mov_b32_e32 v65, v54
  105dc: v_mov_b32_e32 v62, v54
  105e0: v_mov_b32_e32 v70, v54
  105e4: v_mov_b32_e32 v71, v55
  105e8: v_mov_b32_e32 v67, v55
  105ec: v_mov_b32_e32 v64, v55
  105f0: v_mov_b32_e32 v74, v55
  105f4: s_and_b64 s[0:1], vcc, s[0:1]
  105f8: s_and_saveexec_b64 s[60:61], s[0:1]
  105fc: s_cbranch_execz 0xa7                                 ; -> L_1089c
  10600: image_load v58, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1060c: v_mov_b32_e32 v66, v53
  10610: v_mov_b32_e32 v63, v53
  10614: v_mov_b32_e32 v60, v53
  10618: v_mov_b32_e32 v68, v53
  1061c: v_mov_b32_e32 v69, v54
  10620: v_mov_b32_e32 v65, v54
  10624: v_mov_b32_e32 v62, v54
  10628: v_mov_b32_e32 v70, v54
  1062c: v_mov_b32_e32 v71, v55
  10630: v_mov_b32_e32 v67, v55
  10634: v_mov_b32_e32 v64, v55
  10638: v_mov_b32_e32 v74, v55
  1063c: s_mov_b64 s[74:75], exec
  10640: s_waitcnt vmcnt(0)
  10644: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  1064c: v_cmpx_eq_u32_e32 0, v58
  10650: s_cbranch_execz 0x92                                 ; -> L_1089c
  10654: s_nop 0
  10658: s_nop 0
  1065c: s_nop 0
  10660: image_load v[72:74], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1066c: v_mov_b32_e32 v66, v53
  10670: v_mov_b32_e32 v63, v53
  10674: v_mov_b32_e32 v60, v53
  10678: v_mov_b32_e32 v69, v54
  1067c: v_mov_b32_e32 v65, v54
  10680: v_mov_b32_e32 v62, v54
  10684: v_mov_b32_e32 v71, v55
  10688: v_mov_b32_e32 v67, v55
  1068c: v_mov_b32_e32 v64, v55
  10690: s_waitcnt vmcnt(0)
  10694: v_cmp_lg_f32_e32 vcc, 0, v72
  10698: v_cmp_lg_f32_e64 s[0:1], 0, v73
  106a0: v_cmp_lg_f32_e64 s[2:3], 0, v74
  106a8: s_or_b64 s[0:1], vcc, s[0:1]
  106ac: s_or_b64 s[0:1], s[2:3], s[0:1]
  106b0: s_and_saveexec_b64 s[2:3], s[0:1]
  106b4: s_cbranch_execz 0x75                                 ; -> L_1088c
  106b8: s_buffer_load_dword s16, s[48:51], null
  106c0: v_cmp_eq_u32_e32 vcc, -1, v56
  106c4: s_xor_b64 s[0:1], vcc, -1
  106c8: v_cmp_eq_u32_e32 vcc, 0, v6
  106cc: s_or_b64 s[0:1], s[0:1], vcc
  106d0: s_waitcnt lgkmcnt(0)
  106d4: v_mul_legacy_f32_e32 v58, s16, v73
  106d8: v_mul_legacy_f32_e32 v60, s16, v72
  106dc: v_mul_legacy_f32_e32 v61, s16, v74
  106e0: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  106e8: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  106f0: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  106f8: v_fma_f32 v59, v59, v96, 1.0
  10700: v_rcp_f32_e32 v59, v59
  10704: v_mul_legacy_f32_e32 v68, v58, v59
  10708: v_mul_legacy_f32_e32 v69, v61, v59
  1070c: v_mul_legacy_f32_e32 v66, v60, v59
  10710: v_mov_b32_e32 v58, v55
  10714: v_mov_b32_e32 v59, v54
  10718: v_mov_b32_e32 v61, v53
  1071c: s_and_saveexec_b64 s[0:1], s[0:1]
  10720: v_cmp_eq_u32_e32 vcc, -1, v56
  10724: v_add_f32_e32 v59, v68, v54
  10728: v_add_f32_e32 v61, v69, v53
  1072c: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  10734: v_rcp_f32_e32 v60, v58
  10738: v_add_f32_e32 v58, v66, v55
  1073c: v_mul_legacy_f32_e32 v58, v58, v60
  10740: v_mul_legacy_f32_e32 v59, v59, v60
  10744: v_mul_legacy_f32_e32 v61, v61, v60
  10748: s_mov_b64 exec, s[0:1]
  1074c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  10754: v_cmp_eq_u32_e32 vcc, 0, v7
  10758: v_mov_b32_e32 v64, v55
  1075c: v_mov_b32_e32 v62, v54
  10760: v_mov_b32_e32 v60, v53
  10764: s_xor_b64 s[0:1], s[0:1], -1
  10768: s_or_b64 s[0:1], s[0:1], vcc
  1076c: s_and_saveexec_b64 s[0:1], s[0:1]
  10770: v_cmp_eq_u32_e32 vcc, -1, v56
  10774: v_add_f32_e32 v62, v66, v55
  10778: v_add_f32_e32 v63, v68, v54
  1077c: v_add_f32_e32 v65, v69, v53
  10780: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  10788: v_rcp_f32_e32 v60, v60
  1078c: v_mul_legacy_f32_e32 v64, v62, v60
  10790: v_mul_legacy_f32_e32 v62, v63, v60
  10794: v_mul_legacy_f32_e32 v60, v65, v60
  10798: s_mov_b64 exec, s[0:1]
  1079c: v_cmp_eq_u32_e64 s[0:1], -1, v56
  107a4: v_cmp_eq_u32_e32 vcc, 0, v8
  107a8: v_mov_b32_e32 v67, v55
  107ac: v_mov_b32_e32 v65, v54
  107b0: v_mov_b32_e32 v63, v53
  107b4: s_xor_b64 s[0:1], s[0:1], -1
  107b8: s_or_b64 s[0:1], s[0:1], vcc
  107bc: s_and_saveexec_b64 s[0:1], s[0:1]
  107c0: v_cmp_eq_u32_e32 vcc, -1, v56
  107c4: v_add_f32_e32 v65, v66, v55
  107c8: v_add_f32_e32 v70, v68, v54
  107cc: v_add_f32_e32 v71, v69, v53
  107d0: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  107d8: v_rcp_f32_e32 v63, v63
  107dc: v_mul_legacy_f32_e32 v67, v65, v63
  107e0: v_mul_legacy_f32_e32 v65, v70, v63
  107e4: v_mul_legacy_f32_e32 v63, v71, v63
  107e8: s_mov_b64 exec, s[0:1]
  107ec: v_cmp_eq_u32_e64 s[0:1], -1, v56
  107f4: v_cmp_eq_u32_e32 vcc, 0, v9
  107f8: s_xor_b64 s[0:1], s[0:1], -1
  107fc: s_or_b64 s[0:1], s[0:1], vcc
  10800: s_and_saveexec_b64 s[0:1], s[0:1]
  10804: v_cmp_eq_u32_e32 vcc, -1, v56
  10808: v_add_f32_e32 v53, v69, v53
  1080c: v_add_f32_e32 v54, v68, v54
  10810: v_add_f32_e32 v55, v66, v55
  10814: v_cndmask_b32_e64 v70, 1.0, 2.0, vcc
  1081c: v_rcp_f32_e32 v70, v70
  10820: v_mul_legacy_f32_e32 v53, v53, v70
  10824: v_mul_legacy_f32_e32 v54, v54, v70
  10828: v_mul_legacy_f32_e32 v55, v55, v70
  1082c: s_mov_b64 exec, s[0:1]
  10830: v_cmp_eq_u32_e32 vcc, -1, v56
  10834: v_mov_b32_e32 v71, v55
  10838: v_mov_b32_e32 v69, v54
  1083c: v_mov_b32_e32 v66, v53
  10840: s_xor_b64 s[0:1], vcc, -1
  10844: s_and_saveexec_b64 s[0:1], s[0:1]
  10848: s_cbranch_execz 12                                   ; -> L_1087c
  1084c: s_load_dwordx8 s[16:23], s[72:73], 64
  10854: s_waitcnt lgkmcnt(0)
  10858: image_load v52, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  10864: s_waitcnt vmcnt(0)
  10868: v_min_f32_e32 v53, 0x461c4000, v52                   ; 0x461c4000=10000f
  10870: v_cmp_le_f32_e32 vcc, 0, v52
  10874: v_cndmask_b32_e32 v52, 0x461c4000, v53, vcc          ; 0x461c4000=10000f
L_1087c:
  1087c: s_mov_b64 exec, s[0:1]
  10880: v_mov_b32_e32 v55, v58
  10884: v_mov_b32_e32 v54, v59
  10888: v_mov_b32_e32 v53, v61
L_1088c:
  1088c: s_mov_b64 exec, s[2:3]
  10890: v_mov_b32_e32 v74, v55
  10894: v_mov_b32_e32 v70, v54
  10898: v_mov_b32_e32 v68, v53
L_1089c:
  1089c: s_mov_b64 exec, s[46:47]
  108a0: v_mov_b32_e32 v61, v53
  108a4: v_mov_b32_e32 v59, v54
  108a8: v_mov_b32_e32 v58, v55
L_108ac:
  108ac: s_andn2_b64 exec, s[44:45], exec
  108b0: s_cbranch_execz 0x312                                ; -> L_114fc
  108b4: v_cvt_f32_i32_e32 v58, v57
  108b8: v_cvt_f32_i32_e32 v59, v72
  108bc: v_cmp_le_f32_e32 vcc, s92, v58
  108c0: v_cmp_le_f32_e64 s[0:1], s93, v59
  108c8: s_or_b64 s[0:1], vcc, s[0:1]
  108cc: s_and_saveexec_b64 s[46:47], s[0:1]
  108d0: s_cbranch_execz 0xd0                                 ; -> L_10c14
  108d4: v_add_nc_u32_e32 v57, -1, v11
  108d8: v_mov_b32_e32 v66, v53
  108dc: v_mov_b32_e32 v63, v53
  108e0: v_mov_b32_e32 v60, v53
  108e4: v_mov_b32_e32 v68, v53
  108e8: v_or_b32_e32 v58, v57, v10
  108ec: v_mov_b32_e32 v69, v54
  108f0: v_mov_b32_e32 v65, v54
  108f4: v_mov_b32_e32 v62, v54
  108f8: v_mov_b32_e32 v70, v54
  108fc: v_mov_b32_e32 v71, v55
  10900: v_mov_b32_e32 v67, v55
  10904: v_mov_b32_e32 v64, v55
  10908: v_mov_b32_e32 v74, v55
  1090c: s_mov_b64 s[60:61], exec
  10910: v_cmpx_lt_i32_e32 -1, v58
  10914: s_cbranch_execz 0xbb                                 ; -> L_10c04
  10918: v_cvt_f32_i32_e32 v58, v10
  1091c: v_cvt_f32_i32_e32 v59, v57
  10920: v_mov_b32_e32 v66, v53
  10924: v_mov_b32_e32 v63, v53
  10928: v_mov_b32_e32 v60, v53
  1092c: v_cmp_gt_f32_e32 vcc, s92, v58
  10930: v_cmp_gt_f32_e64 s[0:1], s93, v59
  10938: v_mov_b32_e32 v68, v53
  1093c: v_mov_b32_e32 v69, v54
  10940: v_mov_b32_e32 v65, v54
  10944: v_mov_b32_e32 v62, v54
  10948: v_mov_b32_e32 v70, v54
  1094c: v_mov_b32_e32 v71, v55
  10950: v_mov_b32_e32 v67, v55
  10954: v_mov_b32_e32 v64, v55
  10958: v_mov_b32_e32 v74, v55
  1095c: s_and_b64 s[0:1], vcc, s[0:1]
  10960: s_and_saveexec_b64 s[74:75], s[0:1]
  10964: s_cbranch_execz 0xa7                                 ; -> L_10c04
  10968: image_load v58, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  10974: v_mov_b32_e32 v66, v53
  10978: v_mov_b32_e32 v63, v53
  1097c: v_mov_b32_e32 v60, v53
  10980: v_mov_b32_e32 v68, v53
  10984: v_mov_b32_e32 v69, v54
  10988: v_mov_b32_e32 v65, v54
  1098c: v_mov_b32_e32 v62, v54
  10990: v_mov_b32_e32 v70, v54
  10994: v_mov_b32_e32 v71, v55
  10998: v_mov_b32_e32 v67, v55
  1099c: v_mov_b32_e32 v64, v55
  109a0: v_mov_b32_e32 v74, v55
  109a4: s_mov_b64 s[76:77], exec
  109a8: s_waitcnt vmcnt(0)
  109ac: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  109b4: v_cmpx_eq_u32_e32 0, v58
  109b8: s_cbranch_execz 0x92                                 ; -> L_10c04
  109bc: s_nop 0
  109c0: s_nop 0
  109c4: s_nop 0
  109c8: image_load v[72:74], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  109d4: v_mov_b32_e32 v66, v53
  109d8: v_mov_b32_e32 v63, v53
  109dc: v_mov_b32_e32 v60, v53
  109e0: v_mov_b32_e32 v69, v54
  109e4: v_mov_b32_e32 v65, v54
  109e8: v_mov_b32_e32 v62, v54
  109ec: v_mov_b32_e32 v71, v55
  109f0: v_mov_b32_e32 v67, v55
  109f4: v_mov_b32_e32 v64, v55
  109f8: s_waitcnt vmcnt(0)
  109fc: v_cmp_lg_f32_e32 vcc, 0, v72
  10a00: v_cmp_lg_f32_e64 s[0:1], 0, v73
  10a08: v_cmp_lg_f32_e64 s[2:3], 0, v74
  10a10: s_or_b64 s[0:1], vcc, s[0:1]
  10a14: s_or_b64 s[0:1], s[2:3], s[0:1]
  10a18: s_and_saveexec_b64 s[2:3], s[0:1]
  10a1c: s_cbranch_execz 0x75                                 ; -> L_10bf4
  10a20: s_buffer_load_dword s16, s[48:51], null
  10a28: v_cmp_eq_u32_e32 vcc, -1, v56
  10a2c: s_xor_b64 s[0:1], vcc, -1
  10a30: v_cmp_eq_u32_e32 vcc, 0, v6
  10a34: s_or_b64 s[0:1], s[0:1], vcc
  10a38: s_waitcnt lgkmcnt(0)
  10a3c: v_mul_legacy_f32_e32 v58, s16, v73
  10a40: v_mul_legacy_f32_e32 v60, s16, v72
  10a44: v_mul_legacy_f32_e32 v61, s16, v74
  10a48: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  10a50: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  10a58: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  10a60: v_fma_f32 v59, v59, v96, 1.0
  10a68: v_rcp_f32_e32 v59, v59
  10a6c: v_mul_legacy_f32_e32 v68, v58, v59
  10a70: v_mul_legacy_f32_e32 v69, v61, v59
  10a74: v_mul_legacy_f32_e32 v66, v60, v59
  10a78: v_mov_b32_e32 v58, v55
  10a7c: v_mov_b32_e32 v59, v54
  10a80: v_mov_b32_e32 v61, v53
  10a84: s_and_saveexec_b64 s[0:1], s[0:1]
  10a88: v_cmp_eq_u32_e32 vcc, -1, v56
  10a8c: v_add_f32_e32 v59, v68, v54
  10a90: v_add_f32_e32 v61, v69, v53
  10a94: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  10a9c: v_rcp_f32_e32 v60, v58
  10aa0: v_add_f32_e32 v58, v66, v55
  10aa4: v_mul_legacy_f32_e32 v58, v58, v60
  10aa8: v_mul_legacy_f32_e32 v59, v59, v60
  10aac: v_mul_legacy_f32_e32 v61, v61, v60
  10ab0: s_mov_b64 exec, s[0:1]
  10ab4: v_cmp_eq_u32_e64 s[0:1], -1, v56
  10abc: v_cmp_eq_u32_e32 vcc, 0, v7
  10ac0: v_mov_b32_e32 v64, v55
  10ac4: v_mov_b32_e32 v62, v54
  10ac8: v_mov_b32_e32 v60, v53
  10acc: s_xor_b64 s[0:1], s[0:1], -1
  10ad0: s_or_b64 s[0:1], s[0:1], vcc
  10ad4: s_and_saveexec_b64 s[0:1], s[0:1]
  10ad8: v_cmp_eq_u32_e32 vcc, -1, v56
  10adc: v_add_f32_e32 v62, v66, v55
  10ae0: v_add_f32_e32 v63, v68, v54
  10ae4: v_add_f32_e32 v65, v69, v53
  10ae8: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  10af0: v_rcp_f32_e32 v60, v60
  10af4: v_mul_legacy_f32_e32 v64, v62, v60
  10af8: v_mul_legacy_f32_e32 v62, v63, v60
  10afc: v_mul_legacy_f32_e32 v60, v65, v60
  10b00: s_mov_b64 exec, s[0:1]
  10b04: v_cmp_eq_u32_e64 s[0:1], -1, v56
  10b0c: v_cmp_eq_u32_e32 vcc, 0, v8
  10b10: v_mov_b32_e32 v67, v55
  10b14: v_mov_b32_e32 v65, v54
  10b18: v_mov_b32_e32 v63, v53
  10b1c: s_xor_b64 s[0:1], s[0:1], -1
  10b20: s_or_b64 s[0:1], s[0:1], vcc
  10b24: s_and_saveexec_b64 s[0:1], s[0:1]
  10b28: v_cmp_eq_u32_e32 vcc, -1, v56
  10b2c: v_add_f32_e32 v65, v66, v55
  10b30: v_add_f32_e32 v70, v68, v54
  10b34: v_add_f32_e32 v71, v69, v53
  10b38: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  10b40: v_rcp_f32_e32 v63, v63
  10b44: v_mul_legacy_f32_e32 v67, v65, v63
  10b48: v_mul_legacy_f32_e32 v65, v70, v63
  10b4c: v_mul_legacy_f32_e32 v63, v71, v63
  10b50: s_mov_b64 exec, s[0:1]
  10b54: v_cmp_eq_u32_e64 s[0:1], -1, v56
  10b5c: v_cmp_eq_u32_e32 vcc, 0, v9
  10b60: s_xor_b64 s[0:1], s[0:1], -1
  10b64: s_or_b64 s[0:1], s[0:1], vcc
  10b68: s_and_saveexec_b64 s[0:1], s[0:1]
  10b6c: v_cmp_eq_u32_e32 vcc, -1, v56
  10b70: v_add_f32_e32 v53, v69, v53
  10b74: v_add_f32_e32 v54, v68, v54
  10b78: v_add_f32_e32 v55, v66, v55
  10b7c: v_cndmask_b32_e64 v70, 1.0, 2.0, vcc
  10b84: v_rcp_f32_e32 v70, v70
  10b88: v_mul_legacy_f32_e32 v53, v53, v70
  10b8c: v_mul_legacy_f32_e32 v54, v54, v70
  10b90: v_mul_legacy_f32_e32 v55, v55, v70
  10b94: s_mov_b64 exec, s[0:1]
  10b98: v_cmp_eq_u32_e32 vcc, -1, v56
  10b9c: v_mov_b32_e32 v71, v55
  10ba0: v_mov_b32_e32 v69, v54
  10ba4: v_mov_b32_e32 v66, v53
  10ba8: s_xor_b64 s[0:1], vcc, -1
  10bac: s_and_saveexec_b64 s[0:1], s[0:1]
  10bb0: s_cbranch_execz 12                                   ; -> L_10be4
  10bb4: s_load_dwordx8 s[16:23], s[72:73], 64
  10bbc: s_waitcnt lgkmcnt(0)
  10bc0: image_load v52, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  10bcc: s_waitcnt vmcnt(0)
  10bd0: v_min_f32_e32 v53, 0x461c4000, v52                   ; 0x461c4000=10000f
  10bd8: v_cmp_le_f32_e32 vcc, 0, v52
  10bdc: v_cndmask_b32_e32 v52, 0x461c4000, v53, vcc          ; 0x461c4000=10000f
L_10be4:
  10be4: s_mov_b64 exec, s[0:1]
  10be8: v_mov_b32_e32 v55, v58
  10bec: v_mov_b32_e32 v54, v59
  10bf0: v_mov_b32_e32 v53, v61
L_10bf4:
  10bf4: s_mov_b64 exec, s[2:3]
  10bf8: v_mov_b32_e32 v74, v55
  10bfc: v_mov_b32_e32 v70, v54
  10c00: v_mov_b32_e32 v68, v53
L_10c04:
  10c04: s_mov_b64 exec, s[60:61]
  10c08: v_mov_b32_e32 v61, v53
  10c0c: v_mov_b32_e32 v59, v54
  10c10: v_mov_b32_e32 v58, v55
L_10c14:
  10c14: s_andn2_b64 exec, s[46:47], exec
  10c18: s_cbranch_execz 0x238                                ; -> L_114fc
  10c1c: image_load v58, [v57,v72], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  10c28: s_mov_b64 s[60:61], exec
  10c2c: s_waitcnt vmcnt(0)
  10c30: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  10c38: v_cmpx_eq_u32_e32 0, v58
  10c3c: s_cbranch_execz 0x15a                                ; -> L_111a8
  10c40: s_nop 0
  10c44: s_nop 0
  10c48: s_nop 0
  10c4c: image_load v[58:60], [v57,v72], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  10c58: s_waitcnt vmcnt(0)
  10c5c: v_cmp_lg_f32_e32 vcc, 0, v58
  10c60: v_cmp_lg_f32_e64 s[0:1], 0, v59
  10c68: v_cmp_lg_f32_e64 s[2:3], 0, v60
  10c70: s_or_b64 s[0:1], vcc, s[0:1]
  10c74: s_or_b64 s[0:1], s[2:3], s[0:1]
  10c78: s_and_saveexec_b64 s[74:75], s[0:1]
  10c7c: s_cbranch_execz 0x76                                 ; -> L_10e58
  10c80: s_buffer_load_dword s2, s[48:51], null
  10c88: v_cmp_eq_u32_e32 vcc, -1, v56
  10c8c: v_mov_b32_e32 v74, v55
  10c90: v_mov_b32_e32 v70, v54
  10c94: v_mov_b32_e32 v68, v53
  10c98: s_xor_b64 s[0:1], vcc, -1
  10c9c: v_cmp_eq_u32_e32 vcc, 0, v6
  10ca0: s_or_b64 s[0:1], s[0:1], vcc
  10ca4: s_waitcnt lgkmcnt(0)
  10ca8: v_mul_legacy_f32_e32 v59, s2, v59
  10cac: v_mul_legacy_f32_e32 v58, s2, v58
  10cb0: v_mul_legacy_f32_e32 v60, s2, v60
  10cb4: v_mul_legacy_f32_e32 v61, 0x3f372474, v59            ; 0x3f372474=0.7154f
  10cbc: v_fmac_f32_e32 v61, 0x3e59999a, v58                  ; 0x3e59999a=0.2125f
  10cc4: v_fmac_f32_e32 v61, 0x3d93a92a, v60                  ; 0x3d93a92a=0.0721f
  10ccc: v_fma_f32 v61, v61, v96, 1.0
  10cd4: v_rcp_f32_e32 v61, v61
  10cd8: v_mul_legacy_f32_e32 v73, v58, v61
  10cdc: v_mul_legacy_f32_e32 v75, v59, v61
  10ce0: v_mul_legacy_f32_e32 v76, v60, v61
  10ce4: s_and_saveexec_b64 s[0:1], s[0:1]
  10ce8: v_cmp_eq_u32_e32 vcc, -1, v56
  10cec: v_add_f32_e32 v59, v73, v55
  10cf0: v_add_f32_e32 v60, v75, v54
  10cf4: v_add_f32_e32 v61, v76, v53
  10cf8: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  10d00: v_rcp_f32_e32 v58, v58
  10d04: v_mul_legacy_f32_e32 v74, v59, v58
  10d08: v_mul_legacy_f32_e32 v70, v60, v58
  10d0c: v_mul_legacy_f32_e32 v68, v61, v58
  10d10: s_mov_b64 exec, s[0:1]
  10d14: v_cmp_eq_u32_e64 s[0:1], -1, v56
  10d1c: v_cmp_eq_u32_e32 vcc, 0, v7
  10d20: v_mov_b32_e32 v61, v68
  10d24: v_mov_b32_e32 v59, v70
  10d28: v_mov_b32_e32 v58, v74
  10d2c: v_mov_b32_e32 v64, v55
  10d30: v_mov_b32_e32 v62, v54
  10d34: v_mov_b32_e32 v60, v53
  10d38: s_xor_b64 s[0:1], s[0:1], -1
  10d3c: s_or_b64 s[0:1], s[0:1], vcc
  10d40: s_and_saveexec_b64 s[0:1], s[0:1]
  10d44: v_cmp_eq_u32_e32 vcc, -1, v56
  10d48: v_add_f32_e32 v62, v73, v55
  10d4c: v_add_f32_e32 v63, v75, v54
  10d50: v_add_f32_e32 v65, v76, v53
  10d54: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  10d5c: v_rcp_f32_e32 v60, v60
  10d60: v_mul_legacy_f32_e32 v64, v62, v60
  10d64: v_mul_legacy_f32_e32 v62, v63, v60
  10d68: v_mul_legacy_f32_e32 v60, v65, v60
  10d6c: s_mov_b64 exec, s[0:1]
  10d70: v_cmp_eq_u32_e64 s[0:1], -1, v56
  10d78: v_cmp_eq_u32_e32 vcc, 0, v8
  10d7c: v_mov_b32_e32 v67, v55
  10d80: v_mov_b32_e32 v65, v54
  10d84: v_mov_b32_e32 v63, v53
  10d88: s_xor_b64 s[0:1], s[0:1], -1
  10d8c: s_or_b64 s[0:1], s[0:1], vcc
  10d90: s_and_saveexec_b64 s[0:1], s[0:1]
  10d94: v_cmp_eq_u32_e32 vcc, -1, v56
  10d98: v_add_f32_e32 v65, v73, v55
  10d9c: v_add_f32_e32 v66, v75, v54
  10da0: v_add_f32_e32 v69, v76, v53
  10da4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  10dac: v_rcp_f32_e32 v63, v63
  10db0: v_mul_legacy_f32_e32 v67, v65, v63
  10db4: v_mul_legacy_f32_e32 v65, v66, v63
  10db8: v_mul_legacy_f32_e32 v63, v69, v63
  10dbc: s_mov_b64 exec, s[0:1]
  10dc0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  10dc8: v_cmp_eq_u32_e32 vcc, 0, v9
  10dcc: v_mov_b32_e32 v71, v55
  10dd0: v_mov_b32_e32 v69, v54
  10dd4: v_mov_b32_e32 v66, v53
  10dd8: s_xor_b64 s[0:1], s[0:1], -1
  10ddc: s_or_b64 s[0:1], s[0:1], vcc
  10de0: s_and_saveexec_b64 s[0:1], s[0:1]
  10de4: v_cmp_eq_u32_e32 vcc, -1, v56
  10de8: v_add_f32_e32 v69, v73, v55
  10dec: v_add_f32_e32 v73, v75, v54
  10df0: v_add_f32_e32 v75, v76, v53
  10df4: v_cndmask_b32_e64 v66, 1.0, 2.0, vcc
  10dfc: v_rcp_f32_e32 v66, v66
  10e00: v_mul_legacy_f32_e32 v71, v69, v66
  10e04: v_mul_legacy_f32_e32 v69, v73, v66
  10e08: v_mul_legacy_f32_e32 v66, v75, v66
  10e0c: s_mov_b64 exec, s[0:1]
  10e10: v_cmp_eq_u32_e32 vcc, -1, v56
  10e14: v_mov_b32_e32 v73, v52
  10e18: s_xor_b64 s[0:1], vcc, -1
  10e1c: s_and_saveexec_b64 s[0:1], s[0:1]
  10e20: s_cbranch_execz 12                                   ; -> L_10e54
  10e24: s_load_dwordx8 s[16:23], s[72:73], 64
  10e2c: s_waitcnt lgkmcnt(0)
  10e30: image_load v57, [v57,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  10e3c: s_waitcnt vmcnt(0)
  10e40: v_min_f32_e32 v72, 0x461c4000, v57                   ; 0x461c4000=10000f
  10e48: v_cmp_le_f32_e32 vcc, 0, v57
  10e4c: v_cndmask_b32_e32 v73, 0x461c4000, v72, vcc          ; 0x461c4000=10000f
L_10e54:
  10e54: s_mov_b64 exec, s[0:1]
L_10e58:
  10e58: s_andn2_b64 exec, s[74:75], exec
  10e5c: s_cbranch_execz 0xd1                                 ; -> L_111a4
  10e60: v_add_nc_u32_e32 v57, -1, v11
  10e64: v_mov_b32_e32 v66, v53
  10e68: v_mov_b32_e32 v63, v53
  10e6c: v_mov_b32_e32 v60, v53
  10e70: v_mov_b32_e32 v68, v53
  10e74: v_or_b32_e32 v58, v57, v10
  10e78: v_mov_b32_e32 v69, v54
  10e7c: v_mov_b32_e32 v65, v54
  10e80: v_mov_b32_e32 v62, v54
  10e84: v_mov_b32_e32 v70, v54
  10e88: v_mov_b32_e32 v71, v55
  10e8c: v_mov_b32_e32 v67, v55
  10e90: v_mov_b32_e32 v64, v55
  10e94: v_mov_b32_e32 v74, v55
  10e98: s_mov_b64 s[76:77], exec
  10e9c: v_cmpx_lt_i32_e32 -1, v58
  10ea0: s_cbranch_execz 0xbb                                 ; -> L_11190
  10ea4: v_cvt_f32_i32_e32 v58, v10
  10ea8: v_cvt_f32_i32_e32 v59, v57
  10eac: v_mov_b32_e32 v66, v53
  10eb0: v_mov_b32_e32 v63, v53
  10eb4: v_mov_b32_e32 v60, v53
  10eb8: v_cmp_gt_f32_e32 vcc, s92, v58
  10ebc: v_cmp_gt_f32_e64 s[0:1], s93, v59
  10ec4: v_mov_b32_e32 v68, v53
  10ec8: v_mov_b32_e32 v69, v54
  10ecc: v_mov_b32_e32 v65, v54
  10ed0: v_mov_b32_e32 v62, v54
  10ed4: v_mov_b32_e32 v70, v54
  10ed8: v_mov_b32_e32 v71, v55
  10edc: v_mov_b32_e32 v67, v55
  10ee0: v_mov_b32_e32 v64, v55
  10ee4: v_mov_b32_e32 v74, v55
  10ee8: s_and_b64 s[0:1], vcc, s[0:1]
  10eec: s_and_saveexec_b64 s[78:79], s[0:1]
  10ef0: s_cbranch_execz 0xa7                                 ; -> L_11190
  10ef4: image_load v58, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  10f00: v_mov_b32_e32 v66, v53
  10f04: v_mov_b32_e32 v63, v53
  10f08: v_mov_b32_e32 v60, v53
  10f0c: v_mov_b32_e32 v68, v53
  10f10: v_mov_b32_e32 v69, v54
  10f14: v_mov_b32_e32 v65, v54
  10f18: v_mov_b32_e32 v62, v54
  10f1c: v_mov_b32_e32 v70, v54
  10f20: v_mov_b32_e32 v71, v55
  10f24: v_mov_b32_e32 v67, v55
  10f28: v_mov_b32_e32 v64, v55
  10f2c: v_mov_b32_e32 v74, v55
  10f30: s_mov_b64 s[80:81], exec
  10f34: s_waitcnt vmcnt(0)
  10f38: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  10f40: v_cmpx_eq_u32_e32 0, v58
  10f44: s_cbranch_execz 0x92                                 ; -> L_11190
  10f48: s_nop 0
  10f4c: s_nop 0
  10f50: s_nop 0
  10f54: image_load v[72:74], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  10f60: v_mov_b32_e32 v66, v53
  10f64: v_mov_b32_e32 v63, v53
  10f68: v_mov_b32_e32 v60, v53
  10f6c: v_mov_b32_e32 v69, v54
  10f70: v_mov_b32_e32 v65, v54
  10f74: v_mov_b32_e32 v62, v54
  10f78: v_mov_b32_e32 v71, v55
  10f7c: v_mov_b32_e32 v67, v55
  10f80: v_mov_b32_e32 v64, v55
  10f84: s_waitcnt vmcnt(0)
  10f88: v_cmp_lg_f32_e32 vcc, 0, v72
  10f8c: v_cmp_lg_f32_e64 s[0:1], 0, v73
  10f94: v_cmp_lg_f32_e64 s[2:3], 0, v74
  10f9c: s_or_b64 s[0:1], vcc, s[0:1]
  10fa0: s_or_b64 s[0:1], s[2:3], s[0:1]
  10fa4: s_and_saveexec_b64 s[2:3], s[0:1]
  10fa8: s_cbranch_execz 0x75                                 ; -> L_11180
  10fac: s_buffer_load_dword s16, s[48:51], null
  10fb4: v_cmp_eq_u32_e32 vcc, -1, v56
  10fb8: s_xor_b64 s[0:1], vcc, -1
  10fbc: v_cmp_eq_u32_e32 vcc, 0, v6
  10fc0: s_or_b64 s[0:1], s[0:1], vcc
  10fc4: s_waitcnt lgkmcnt(0)
  10fc8: v_mul_legacy_f32_e32 v58, s16, v73
  10fcc: v_mul_legacy_f32_e32 v60, s16, v72
  10fd0: v_mul_legacy_f32_e32 v61, s16, v74
  10fd4: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  10fdc: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  10fe4: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  10fec: v_fma_f32 v59, v59, v96, 1.0
  10ff4: v_rcp_f32_e32 v59, v59
  10ff8: v_mul_legacy_f32_e32 v68, v58, v59
  10ffc: v_mul_legacy_f32_e32 v69, v61, v59
  11000: v_mul_legacy_f32_e32 v66, v60, v59
  11004: v_mov_b32_e32 v58, v55
  11008: v_mov_b32_e32 v59, v54
  1100c: v_mov_b32_e32 v61, v53
  11010: s_and_saveexec_b64 s[0:1], s[0:1]
  11014: v_cmp_eq_u32_e32 vcc, -1, v56
  11018: v_add_f32_e32 v59, v68, v54
  1101c: v_add_f32_e32 v61, v69, v53
  11020: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  11028: v_rcp_f32_e32 v60, v58
  1102c: v_add_f32_e32 v58, v66, v55
  11030: v_mul_legacy_f32_e32 v58, v58, v60
  11034: v_mul_legacy_f32_e32 v59, v59, v60
  11038: v_mul_legacy_f32_e32 v61, v61, v60
  1103c: s_mov_b64 exec, s[0:1]
  11040: v_cmp_eq_u32_e64 s[0:1], -1, v56
  11048: v_cmp_eq_u32_e32 vcc, 0, v7
  1104c: v_mov_b32_e32 v64, v55
  11050: v_mov_b32_e32 v62, v54
  11054: v_mov_b32_e32 v60, v53
  11058: s_xor_b64 s[0:1], s[0:1], -1
  1105c: s_or_b64 s[0:1], s[0:1], vcc
  11060: s_and_saveexec_b64 s[0:1], s[0:1]
  11064: v_cmp_eq_u32_e32 vcc, -1, v56
  11068: v_add_f32_e32 v62, v66, v55
  1106c: v_add_f32_e32 v63, v68, v54
  11070: v_add_f32_e32 v65, v69, v53
  11074: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  1107c: v_rcp_f32_e32 v60, v60
  11080: v_mul_legacy_f32_e32 v64, v62, v60
  11084: v_mul_legacy_f32_e32 v62, v63, v60
  11088: v_mul_legacy_f32_e32 v60, v65, v60
  1108c: s_mov_b64 exec, s[0:1]
  11090: v_cmp_eq_u32_e64 s[0:1], -1, v56
  11098: v_cmp_eq_u32_e32 vcc, 0, v8
  1109c: v_mov_b32_e32 v67, v55
  110a0: v_mov_b32_e32 v65, v54
  110a4: v_mov_b32_e32 v63, v53
  110a8: s_xor_b64 s[0:1], s[0:1], -1
  110ac: s_or_b64 s[0:1], s[0:1], vcc
  110b0: s_and_saveexec_b64 s[0:1], s[0:1]
  110b4: v_cmp_eq_u32_e32 vcc, -1, v56
  110b8: v_add_f32_e32 v65, v66, v55
  110bc: v_add_f32_e32 v70, v68, v54
  110c0: v_add_f32_e32 v71, v69, v53
  110c4: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  110cc: v_rcp_f32_e32 v63, v63
  110d0: v_mul_legacy_f32_e32 v67, v65, v63
  110d4: v_mul_legacy_f32_e32 v65, v70, v63
  110d8: v_mul_legacy_f32_e32 v63, v71, v63
  110dc: s_mov_b64 exec, s[0:1]
  110e0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  110e8: v_cmp_eq_u32_e32 vcc, 0, v9
  110ec: s_xor_b64 s[0:1], s[0:1], -1
  110f0: s_or_b64 s[0:1], s[0:1], vcc
  110f4: s_and_saveexec_b64 s[0:1], s[0:1]
  110f8: v_cmp_eq_u32_e32 vcc, -1, v56
  110fc: v_add_f32_e32 v53, v69, v53
  11100: v_add_f32_e32 v54, v68, v54
  11104: v_add_f32_e32 v55, v66, v55
  11108: v_cndmask_b32_e64 v70, 1.0, 2.0, vcc
  11110: v_rcp_f32_e32 v70, v70
  11114: v_mul_legacy_f32_e32 v53, v53, v70
  11118: v_mul_legacy_f32_e32 v54, v54, v70
  1111c: v_mul_legacy_f32_e32 v55, v55, v70
  11120: s_mov_b64 exec, s[0:1]
  11124: v_cmp_eq_u32_e32 vcc, -1, v56
  11128: v_mov_b32_e32 v71, v55
  1112c: v_mov_b32_e32 v69, v54
  11130: v_mov_b32_e32 v66, v53
  11134: s_xor_b64 s[0:1], vcc, -1
  11138: s_and_saveexec_b64 s[0:1], s[0:1]
  1113c: s_cbranch_execz 12                                   ; -> L_11170
  11140: s_load_dwordx8 s[16:23], s[72:73], 64
  11148: s_waitcnt lgkmcnt(0)
  1114c: image_load v52, [v10,v57], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  11158: s_waitcnt vmcnt(0)
  1115c: v_min_f32_e32 v53, 0x461c4000, v52                   ; 0x461c4000=10000f
  11164: v_cmp_le_f32_e32 vcc, 0, v52
  11168: v_cndmask_b32_e32 v52, 0x461c4000, v53, vcc          ; 0x461c4000=10000f
L_11170:
  11170: s_mov_b64 exec, s[0:1]
  11174: v_mov_b32_e32 v55, v58
  11178: v_mov_b32_e32 v54, v59
  1117c: v_mov_b32_e32 v53, v61
L_11180:
  11180: s_mov_b64 exec, s[2:3]
  11184: v_mov_b32_e32 v74, v55
  11188: v_mov_b32_e32 v70, v54
  1118c: v_mov_b32_e32 v68, v53
L_11190:
  11190: s_mov_b64 exec, s[76:77]
  11194: v_mov_b32_e32 v61, v53
  11198: v_mov_b32_e32 v59, v54
  1119c: v_mov_b32_e32 v58, v55
  111a0: v_mov_b32_e32 v73, v52
L_111a4:
  111a4: s_mov_b64 exec, s[74:75]
L_111a8:
  111a8: s_andn2_b64 exec, s[60:61], exec
  111ac: s_cbranch_execz 0xd1                                 ; -> L_114f4
  111b0: v_add_nc_u32_e32 v57, -1, v11
  111b4: v_mov_b32_e32 v66, v53
  111b8: v_mov_b32_e32 v63, v53
  111bc: v_mov_b32_e32 v60, v53
  111c0: v_mov_b32_e32 v68, v53
  111c4: v_or_b32_e32 v58, v57, v10
  111c8: v_mov_b32_e32 v69, v54
  111cc: v_mov_b32_e32 v65, v54
  111d0: v_mov_b32_e32 v62, v54
  111d4: v_mov_b32_e32 v70, v54
  111d8: v_mov_b32_e32 v71, v55
  111dc: v_mov_b32_e32 v67, v55
  111e0: v_mov_b32_e32 v64, v55
  111e4: v_mov_b32_e32 v74, v55
  111e8: s_mov_b64 s[16:17], exec
  111ec: v_cmpx_lt_i32_e32 -1, v58
  111f0: s_cbranch_execz 0xbb                                 ; -> L_114e0
  111f4: v_cvt_f32_i32_e32 v58, v10
  111f8: v_cvt_f32_i32_e32 v59, v57
  111fc: v_mov_b32_e32 v66, v53
  11200: v_mov_b32_e32 v63, v53
  11204: v_mov_b32_e32 v60, v53
  11208: v_cmp_gt_f32_e32 vcc, s92, v58
  1120c: v_cmp_gt_f32_e64 s[0:1], s93, v59
  11214: v_mov_b32_e32 v68, v53
  11218: v_mov_b32_e32 v69, v54
  1121c: v_mov_b32_e32 v65, v54
  11220: v_mov_b32_e32 v62, v54
  11224: v_mov_b32_e32 v70, v54
  11228: v_mov_b32_e32 v71, v55
  1122c: v_mov_b32_e32 v67, v55
  11230: v_mov_b32_e32 v64, v55
  11234: v_mov_b32_e32 v74, v55
  11238: s_and_b64 s[0:1], vcc, s[0:1]
  1123c: s_and_saveexec_b64 s[18:19], s[0:1]
  11240: s_cbranch_execz 0xa7                                 ; -> L_114e0
  11244: image_load v58, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  11250: v_mov_b32_e32 v66, v53
  11254: v_mov_b32_e32 v63, v53
  11258: v_mov_b32_e32 v60, v53
  1125c: v_mov_b32_e32 v68, v53
  11260: v_mov_b32_e32 v69, v54
  11264: v_mov_b32_e32 v65, v54
  11268: v_mov_b32_e32 v62, v54
  1126c: v_mov_b32_e32 v70, v54
  11270: v_mov_b32_e32 v71, v55
  11274: v_mov_b32_e32 v67, v55
  11278: v_mov_b32_e32 v64, v55
  1127c: v_mov_b32_e32 v74, v55
  11280: s_mov_b64 s[20:21], exec
  11284: s_waitcnt vmcnt(0)
  11288: v_and_b32_e32 v58, 0x20000000, v58                   ; 0x20000000=f16(0,0.0078125)
  11290: v_cmpx_eq_u32_e32 0, v58
  11294: s_cbranch_execz 0x92                                 ; -> L_114e0
  11298: s_nop 0
  1129c: s_nop 0
  112a0: s_nop 0
  112a4: image_load v[72:74], [v10,v57], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  112b0: v_mov_b32_e32 v66, v53
  112b4: v_mov_b32_e32 v63, v53
  112b8: v_mov_b32_e32 v60, v53
  112bc: v_mov_b32_e32 v69, v54
  112c0: v_mov_b32_e32 v65, v54
  112c4: v_mov_b32_e32 v62, v54
  112c8: v_mov_b32_e32 v71, v55
  112cc: v_mov_b32_e32 v67, v55
  112d0: v_mov_b32_e32 v64, v55
  112d4: s_waitcnt vmcnt(0)
  112d8: v_cmp_lg_f32_e32 vcc, 0, v72
  112dc: v_cmp_lg_f32_e64 s[0:1], 0, v73
  112e4: v_cmp_lg_f32_e64 s[2:3], 0, v74
  112ec: s_or_b64 s[0:1], vcc, s[0:1]
  112f0: s_or_b64 s[0:1], s[2:3], s[0:1]
  112f4: s_and_saveexec_b64 s[2:3], s[0:1]
  112f8: s_cbranch_execz 0x75                                 ; -> L_114d0
  112fc: s_buffer_load_dword s8, s[48:51], null
  11304: v_cmp_eq_u32_e32 vcc, -1, v56
  11308: s_xor_b64 s[0:1], vcc, -1
  1130c: v_cmp_eq_u32_e32 vcc, 0, v6
  11310: s_or_b64 s[0:1], s[0:1], vcc
  11314: s_waitcnt lgkmcnt(0)
  11318: v_mul_legacy_f32_e32 v58, s8, v73
  1131c: v_mul_legacy_f32_e32 v60, s8, v72
  11320: v_mul_legacy_f32_e32 v61, s8, v74
  11324: v_mul_legacy_f32_e32 v59, 0x3f372474, v58            ; 0x3f372474=0.7154f
  1132c: v_fmac_f32_e32 v59, 0x3e59999a, v60                  ; 0x3e59999a=0.2125f
  11334: v_fmac_f32_e32 v59, 0x3d93a92a, v61                  ; 0x3d93a92a=0.0721f
  1133c: v_fma_f32 v59, v59, v96, 1.0
  11344: v_rcp_f32_e32 v59, v59
  11348: v_mul_legacy_f32_e32 v68, v58, v59
  1134c: v_mul_legacy_f32_e32 v69, v61, v59
  11350: v_mul_legacy_f32_e32 v66, v60, v59
  11354: v_mov_b32_e32 v58, v55
  11358: v_mov_b32_e32 v59, v54
  1135c: v_mov_b32_e32 v61, v53
  11360: s_and_saveexec_b64 s[0:1], s[0:1]
  11364: v_cmp_eq_u32_e32 vcc, -1, v56
  11368: v_add_f32_e32 v59, v68, v54
  1136c: v_add_f32_e32 v61, v69, v53
  11370: v_cndmask_b32_e64 v58, 1.0, 2.0, vcc
  11378: v_rcp_f32_e32 v60, v58
  1137c: v_add_f32_e32 v58, v66, v55
  11380: v_mul_legacy_f32_e32 v58, v58, v60
  11384: v_mul_legacy_f32_e32 v59, v59, v60
  11388: v_mul_legacy_f32_e32 v61, v61, v60
  1138c: s_mov_b64 exec, s[0:1]
  11390: v_cmp_eq_u32_e64 s[0:1], -1, v56
  11398: v_cmp_eq_u32_e32 vcc, 0, v7
  1139c: v_mov_b32_e32 v64, v55
  113a0: v_mov_b32_e32 v62, v54
  113a4: v_mov_b32_e32 v60, v53
  113a8: s_xor_b64 s[0:1], s[0:1], -1
  113ac: s_or_b64 s[0:1], s[0:1], vcc
  113b0: s_and_saveexec_b64 s[0:1], s[0:1]
  113b4: v_cmp_eq_u32_e32 vcc, -1, v56
  113b8: v_add_f32_e32 v62, v66, v55
  113bc: v_add_f32_e32 v63, v68, v54
  113c0: v_add_f32_e32 v65, v69, v53
  113c4: v_cndmask_b32_e64 v60, 1.0, 2.0, vcc
  113cc: v_rcp_f32_e32 v60, v60
  113d0: v_mul_legacy_f32_e32 v64, v62, v60
  113d4: v_mul_legacy_f32_e32 v62, v63, v60
  113d8: v_mul_legacy_f32_e32 v60, v65, v60
  113dc: s_mov_b64 exec, s[0:1]
  113e0: v_cmp_eq_u32_e64 s[0:1], -1, v56
  113e8: v_cmp_eq_u32_e32 vcc, 0, v8
  113ec: v_mov_b32_e32 v67, v55
  113f0: v_mov_b32_e32 v65, v54
  113f4: v_mov_b32_e32 v63, v53
  113f8: s_xor_b64 s[0:1], s[0:1], -1
  113fc: s_or_b64 s[0:1], s[0:1], vcc
  11400: s_and_saveexec_b64 s[0:1], s[0:1]
  11404: v_cmp_eq_u32_e32 vcc, -1, v56
  11408: v_add_f32_e32 v65, v66, v55
  1140c: v_add_f32_e32 v70, v68, v54
  11410: v_add_f32_e32 v71, v69, v53
  11414: v_cndmask_b32_e64 v63, 1.0, 2.0, vcc
  1141c: v_rcp_f32_e32 v63, v63
  11420: v_mul_legacy_f32_e32 v67, v65, v63
  11424: v_mul_legacy_f32_e32 v65, v70, v63
  11428: v_mul_legacy_f32_e32 v63, v71, v63
  1142c: s_mov_b64 exec, s[0:1]
  11430: v_cmp_eq_u32_e64 s[0:1], -1, v56
  11438: v_cmp_eq_u32_e32 vcc, 0, v9
  1143c: s_xor_b64 s[0:1], s[0:1], -1
  11440: s_or_b64 s[0:1], s[0:1], vcc
  11444: s_and_saveexec_b64 s[0:1], s[0:1]
  11448: v_cmp_eq_u32_e32 vcc, -1, v56
  1144c: v_add_f32_e32 v53, v69, v53
  11450: v_add_f32_e32 v54, v68, v54
  11454: v_add_f32_e32 v55, v66, v55
  11458: v_cndmask_b32_e64 v70, 1.0, 2.0, vcc
  11460: v_rcp_f32_e32 v70, v70
  11464: v_mul_legacy_f32_e32 v53, v53, v70
  11468: v_mul_legacy_f32_e32 v54, v54, v70
  1146c: v_mul_legacy_f32_e32 v55, v55, v70
  11470: s_mov_b64 exec, s[0:1]
  11474: v_cmp_eq_u32_e32 vcc, -1, v56
  11478: v_mov_b32_e32 v71, v55
  1147c: v_mov_b32_e32 v69, v54
  11480: v_mov_b32_e32 v66, v53
  11484: s_xor_b64 s[0:1], vcc, -1
  11488: s_and_saveexec_b64 s[0:1], s[0:1]
  1148c: s_cbranch_execz 12                                   ; -> L_114c0
  11490: s_load_dwordx8 s[8:15], s[72:73], 64
  11498: s_waitcnt lgkmcnt(0)
  1149c: image_load v52, [v10,v57], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  114a8: s_waitcnt vmcnt(0)
  114ac: v_min_f32_e32 v53, 0x461c4000, v52                   ; 0x461c4000=10000f
  114b4: v_cmp_le_f32_e32 vcc, 0, v52
  114b8: v_cndmask_b32_e32 v52, 0x461c4000, v53, vcc          ; 0x461c4000=10000f
L_114c0:
  114c0: s_mov_b64 exec, s[0:1]
  114c4: v_mov_b32_e32 v55, v58
  114c8: v_mov_b32_e32 v54, v59
  114cc: v_mov_b32_e32 v53, v61
L_114d0:
  114d0: s_mov_b64 exec, s[2:3]
  114d4: v_mov_b32_e32 v74, v55
  114d8: v_mov_b32_e32 v70, v54
  114dc: v_mov_b32_e32 v68, v53
L_114e0:
  114e0: s_mov_b64 exec, s[16:17]
  114e4: v_mov_b32_e32 v61, v53
  114e8: v_mov_b32_e32 v59, v54
  114ec: v_mov_b32_e32 v58, v55
  114f0: v_mov_b32_e32 v73, v52
L_114f4:
  114f4: s_mov_b64 exec, s[60:61]
  114f8: v_mov_b32_e32 v52, v73
L_114fc:
  114fc: s_mov_b64 exec, s[44:45]
  11500: v_mov_b32_e32 v73, v52
L_11504:
  11504: s_mov_b64 exec, s[36:37]
  11508: v_mov_b32_e32 v72, v74
L_1150c:
  1150c: s_mov_b64 exec, s[32:33]
  11510: s_load_dwordx4 s[0:3], s[4:5], 0x1020
  11518: s_waitcnt lgkmcnt(0)
  1151c: s_buffer_load_dword s0, s[0:3], 0x274
  11524: s_waitcnt lgkmcnt(0)
  11528: s_cmp_eq_u32 s0, 0
  1152c: s_cbranch_scc1 0x604                                 ; -> L_12d40
  11530: s_load_dwordx4 s[0:3], s[72:73], 0x260
  11538: v_add_f32_e32 v48, v48, v73
  1153c: v_add_f32_e32 v49, v49, v73
  11540: v_add_f32_e32 v50, v50, v73
  11544: v_add_f32_e32 v51, v51, v73
  11548: s_mov_b32 s38, 0
  1154c: v_mul_legacy_f32_e32 v38, v48, v38
  11550: v_mul_legacy_f32_e32 v40, v49, v40
  11554: v_mul_legacy_f32_e32 v46, v50, v46
  11558: v_mul_legacy_f32_e32 v47, v51, v47
  1155c: v_mul_legacy_f32_e32 v42, v48, v42
  11560: v_mul_legacy_f32_e32 v43, v49, v43
  11564: v_mul_legacy_f32_e32 v44, v50, v44
  11568: v_mul_legacy_f32_e32 v45, v51, v45
  1156c: v_mul_legacy_f32_e32 v41, v51, v41
  11570: v_mul_legacy_f32_e32 v39, v50, v39
  11574: v_mul_legacy_f32_e32 v37, v49, v37
  11578: v_mul_legacy_f32_e32 v36, v48, v36
  1157c: s_waitcnt lgkmcnt(0)
  11580: s_buffer_load_dwordx16 s[8:23], s[0:3], 0x1a0
  11588: s_waitcnt lgkmcnt(0)
  1158c: v_mul_legacy_f32_e32 v52, s11, v38
  11590: v_mul_legacy_f32_e32 v53, s11, v40
  11594: v_mul_legacy_f32_e32 v54, s11, v46
  11598: v_mul_legacy_f32_e32 v55, s11, v47
  1159c: v_mul_legacy_f32_e32 v48, s9, v47
  115a0: v_fmac_f32_e32 v52, s15, v42
  115a4: v_fmac_f32_e32 v53, s15, v43
  115a8: v_fmac_f32_e32 v54, s15, v44
  115ac: v_fmac_f32_e32 v55, s15, v45
  115b0: v_mul_legacy_f32_e32 v49, s9, v46
  115b4: v_mul_legacy_f32_e32 v50, s9, v40
  115b8: v_mul_legacy_f32_e32 v51, s9, v38
  115bc: v_mul_legacy_f32_e32 v47, s8, v47
  115c0: v_mul_legacy_f32_e32 v46, s8, v46
  115c4: v_mul_legacy_f32_e32 v40, s8, v40
  115c8: v_mul_legacy_f32_e32 v38, s8, v38
  115cc: v_fmac_f32_e32 v52, s19, v36
  115d0: v_fmac_f32_e32 v53, s19, v37
  115d4: v_fmac_f32_e32 v54, s19, v39
  115d8: v_fmac_f32_e32 v55, s19, v41
  115dc: v_fmac_f32_e32 v38, s12, v42
  115e0: v_fmac_f32_e32 v51, s13, v42
  115e4: v_fmac_f32_e32 v40, s12, v43
  115e8: v_fmac_f32_e32 v50, s13, v43
  115ec: v_fmac_f32_e32 v46, s12, v44
  115f0: v_fmac_f32_e32 v49, s13, v44
  115f4: v_fmac_f32_e32 v47, s12, v45
  115f8: v_fmac_f32_e32 v48, s13, v45
  115fc: v_add_f32_e32 v42, s23, v55
  11600: v_add_f32_e32 v43, s23, v54
  11604: v_add_f32_e32 v44, s23, v53
  11608: v_add_f32_e32 v45, s23, v52
  1160c: v_fmac_f32_e32 v40, s16, v37
  11610: v_fmac_f32_e32 v38, s16, v36
  11614: v_fmac_f32_e32 v50, s17, v37
  11618: v_fmac_f32_e32 v51, s17, v36
  1161c: v_fmac_f32_e32 v48, s17, v41
  11620: v_fmac_f32_e32 v47, s16, v41
  11624: v_rcp_f32_e32 v41, v42
  11628: v_fmac_f32_e32 v49, s17, v39
  1162c: v_fmac_f32_e32 v46, s16, v39
  11630: v_add_f32_e32 v38, s20, v38
  11634: v_add_f32_e32 v42, s21, v51
  11638: v_rcp_f32_e32 v36, v45
  1163c: v_add_f32_e32 v40, s20, v40
  11640: v_add_f32_e32 v45, s21, v49
  11644: v_rcp_f32_e32 v39, v43
  11648: v_add_f32_e32 v43, s21, v50
  1164c: v_rcp_f32_e32 v37, v44
  11650: v_add_f32_e32 v44, s20, v46
  11654: v_add_f32_e32 v46, s20, v47
  11658: v_add_f32_e32 v47, s21, v48
  1165c: s_load_dwordx8 s[8:15], s[72:73], 0x140
  11664: v_mul_legacy_f32_e32 v45, v45, v39
  11668: v_mul_legacy_f32_e32 v39, v44, v39
  1166c: s_load_dwordx8 s[16:23], s[72:73], 96
  11674: v_mul_legacy_f32_e32 v47, v47, v41
  11678: v_mul_legacy_f32_e32 v41, v46, v41
  1167c: v_mul_legacy_f32_e32 v43, v43, v37
  11680: v_mul_legacy_f32_e32 v37, v40, v37
  11684: v_mul_legacy_f32_e32 v40, v42, v36
  11688: v_mul_legacy_f32_e32 v36, v38, v36
  1168c: v_fma_f32 v42, v45, -0.5, 0.5
  11694: v_fma_f32 v39, v39, 0.5, 0.5
  1169c: v_fma_f32 v37, v37, 0.5, 0.5
  116a4: v_fma_f32 v38, v40, -0.5, 0.5
  116ac: v_fma_f32 v40, v43, -0.5, 0.5
  116b4: v_fma_f32 v43, v47, -0.5, 0.5
  116bc: v_fma_f32 v36, v36, 0.5, 0.5
  116c4: v_fma_f32 v41, v41, 0.5, 0.5
  116cc: v_fma_f32 v42, v42, s53, -0.5
  116d4: v_fma_f32 v39, s52, v39, -0.5
  116dc: v_fma_f32 v43, v43, s53, -0.5
  116e4: v_fma_f32 v40, v40, s53, -0.5
  116ec: v_fma_f32 v41, s52, v41, -0.5
  116f4: v_fma_f32 v37, s52, v37, -0.5
  116fc: v_fma_f32 v38, v38, s53, -0.5
  11704: v_fma_f32 v36, s52, v36, -0.5
  1170c: v_rndne_f32_e32 v40, v40
  11710: v_rndne_f32_e32 v39, v39
  11714: v_rndne_f32_e32 v37, v37
  11718: v_rndne_f32_e32 v38, v38
  1171c: v_rndne_f32_e32 v36, v36
  11720: v_rndne_f32_e32 v42, v42
  11724: v_rndne_f32_e32 v41, v41
  11728: v_rndne_f32_e32 v43, v43
  1172c: v_cvt_i32_f32_e32 v51, v39
  11730: v_cvt_i32_f32_e32 v52, v40
  11734: v_cvt_i32_f32_e32 v50, v42
  11738: v_cvt_i32_f32_e32 v49, v41
  1173c: v_cvt_i32_f32_e32 v48, v43
  11740: v_cvt_i32_f32_e32 v53, v37
  11744: v_cvt_i32_f32_e32 v54, v38
  11748: v_cvt_i32_f32_e32 v55, v36
  1174c: s_nop 0
L_11750:
  11750: s_cmp_eq_u32 s38, 0
  11754: s_cselect_b64 s[2:3], exec, 0
  11758: s_cmp_eq_u32 s38, 2
  1175c: v_cndmask_b32_e64 v40, v40, -1.0, s[2:3]
  11764: s_cselect_b64 s[32:33], exec, 0
  11768: s_cmp_eq_u32 s38, 3
  1176c: v_cndmask_b32_e64 v83, v54, v50, s[32:33]
  11774: v_cndmask_b32_e64 v84, v55, v51, s[32:33]
  1177c: s_cselect_b64 s[34:35], exec, 0
  11780: v_cndmask_b32_e64 v89, v16, v18, s[32:33]
  11788: v_cndmask_b32_e64 v90, v24, v26, s[32:33]
  11790: v_cndmask_b32_e64 v87, v83, v48, s[34:35]
  11798: v_cndmask_b32_e64 v86, v84, v49, s[34:35]
  117a0: v_cndmask_b32_e64 v91, v12, v14, s[32:33]
  117a8: v_cndmask_b32_e64 v89, v89, v19, s[34:35]
  117b0: v_cndmask_b32_e64 v93, v20, v22, s[32:33]
  117b8: v_ashrrev_i32_e32 v83, 31, v87
  117bc: v_ashrrev_i32_e32 v84, 31, v86
  117c0: v_cndmask_b32_e64 v91, v91, v15, s[34:35]
  117c8: v_cndmask_b32_e64 v90, v90, v27, s[34:35]
  117d0: v_cndmask_b32_e64 v92, v32, v34, s[32:33]
  117d8: v_lshrrev_b32_e32 v83, 28, v83
  117dc: v_lshrrev_b32_e32 v84, 28, v84
  117e0: v_cndmask_b32_e64 v93, v93, v23, s[34:35]
  117e8: v_cndmask_b32_e64 v46, v46, -1.0, s[32:33]
  117f0: v_cndmask_b32_e64 v47, v47, -1.0, s[34:35]
  117f8: v_add_nc_u32_e32 v83, v87, v83
  117fc: v_add_nc_u32_e32 v84, v86, v84
  11800: v_cndmask_b32_e64 v42, v42, v87, s[34:35]
  11808: v_cndmask_b32_e64 v43, v43, v87, s[32:33]
  11810: v_cndmask_b32_e64 v37, v37, v87, s[2:3]
  11818: v_ashrrev_i32_e32 v83, 4, v83
  1181c: v_ashrrev_i32_e32 v84, 4, v84
  11820: v_cndmask_b32_e64 v44, v44, v86, s[34:35]
  11828: v_cndmask_b32_e64 v45, v45, v86, s[32:33]
  11830: v_cndmask_b32_e64 v39, v39, v86, s[2:3]
  11838: v_lshrrev_b32_e32 v85, 2, v83
  1183c: v_lshrrev_b32_e32 v88, 3, v84
  11840: v_lshlrev_b32_e32 v83, 3, v83
  11844: v_and_b32_e32 v84, 7, v84
  11848: s_waitcnt lgkmcnt(0)
  1184c: image_load v85, [v88,v85], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  11858: v_cndmask_b32_e64 v88, v28, v30, s[32:33]
  11860: v_and_or_b32 v83, v83, 24, v84
  11868: v_cndmask_b32_e64 v84, v92, v35, s[34:35]
  11870: v_cndmask_b32_e64 v88, v88, v31, s[34:35]
  11878: v_lshlrev_b32_e64 v83, v83, 1
  11880: v_mul_legacy_f32_e32 v94, v89, v88
  11884: v_fma_f32 v92, -v91, v90, -v94
  1188c: v_or_b32_e32 v94, v87, v86
  11890: v_fmac_f32_e64 v92, -v93, v84 mul:2
  11898: v_cmp_lt_i32_e32 vcc, -1, v94
  1189c: v_fma_f32 v84, -v92, v84, -v93
  118a4: v_cndmask_b32_e64 v82, v82, v84, s[34:35]
  118ac: v_cndmask_b32_e64 v81, v81, v84, s[32:33]
  118b4: v_cndmask_b32_e64 v75, v75, v84, s[2:3]
  118bc: s_waitcnt vmcnt(0)
  118c0: v_and_b32_e32 v95, v85, v83
  118c4: v_fma_f32 v83, -v92, v90, -v91
  118cc: v_fma_f32 v85, -v92, v88, -v89
  118d4: v_sub_f32_e32 v90, 0, v89
  118d8: v_sub_f32_e32 v88, 0, v93
  118dc: v_cmp_ne_u32_e64 s[0:1], 0, v95
  118e4: v_sub_f32_e32 v89, 0, v91
  118e8: v_cndmask_b32_e64 v80, v80, v85, s[34:35]
  118f0: v_cndmask_b32_e64 v79, v79, v85, s[32:33]
  118f8: v_cndmask_b32_e64 v73, v73, v85, s[2:3]
  11900: v_cndmask_b32_e64 v78, v78, v83, s[34:35]
  11908: v_cndmask_b32_e64 v77, v77, v83, s[32:33]
  11910: v_cndmask_b32_e64 v56, v56, v83, s[2:3]
  11918: s_and_b64 s[0:1], s[0:1], vcc
  1191c: s_and_saveexec_b64 s[36:37], s[0:1]
  11920: s_cbranch_execz 79                                   ; -> L_11a60
  11924: s_nop 0
  11928: v_cvt_f32_i32_e32 v91, v86
  1192c: v_cvt_f32_i32_e32 v92, v87
  11930: v_cmp_gt_f32_e32 vcc, s52, v91
  11934: v_cmp_gt_f32_e64 s[0:1], s53, v92
  1193c: s_and_b64 s[0:1], vcc, s[0:1]
  11940: s_and_saveexec_b64 s[0:1], s[0:1]
  11944: s_cbranch_execz 70                                   ; -> L_11a60
  11948: image_load v[91:93], [v86,v87], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  11954: s_waitcnt vmcnt(0)
  11958: v_mul_legacy_f32_e32 v86, 0x437f0000, v91            ; 0x437f0000=255f
  11960: v_mul_legacy_f32_e32 v87, 0x437f0000, v92            ; 0x437f0000=255f
  11968: v_mul_legacy_f32_e32 v91, 0x437f0000, v93            ; 0x437f0000=255f
  11970: v_cvt_u32_f32_e32 v86, v86
  11974: v_cvt_u32_f32_e32 v87, v87
  11978: v_cvt_u32_f32_e32 v91, v91
  1197c: v_lshl_or_b32 v86, v87, 8, v86
  11984: v_lshl_or_b32 v87, v91, 16, v86
  1198c: v_and_b32_e32 v86, 0xfff, v86
  11994: v_bfe_u32 v87, v87, 12, 12
  1199c: v_cvt_f32_u32_e32 v86, v86
  119a0: v_cvt_f32_u32_e32 v87, v87
  119a4: v_fma_f32 v86, 0x3a000801, v86, -1.0                 ; 0x3a000801=0.0004884005f
  119b0: v_fma_f32 v87, 0x3a000801, v87, -1.0                 ; 0x3a000801=0.0004884005f
  119bc: v_sub_f32_e64 v91, 1.0, |v86|
  119c4: v_cmp_le_f32_e32 vcc, 0, v87
  119c8: v_sub_f32_e64 v91, v91, |v87|
  119d0: v_max_f32_e64 v92, -v91, -v91 clamp
  119d8: v_cndmask_b32_e64 v93, v92, -v92, vcc
  119e0: v_cmp_le_f32_e32 vcc, 0, v86
  119e4: v_add_f32_e32 v87, v93, v87
  119e8: v_cndmask_b32_e64 v92, v92, -v92, vcc
  119f0: v_add_f32_e32 v86, v92, v86
  119f4: v_mul_legacy_f32_e32 v92, v87, v87
  119f8: v_fmac_f32_e32 v92, v86, v86
  119fc: v_fmac_f32_e32 v92, v91, v91
  11a00: v_rsq_f32_e32 v92, v92
  11a04: v_mul_legacy_f32_e32 v87, v87, v92
  11a08: v_mul_legacy_f32_e32 v86, v86, v92
  11a0c: v_mul_legacy_f32_e32 v91, v92, v91
  11a10: v_mul_legacy_f32_e32 v93, v90, v87
  11a14: v_fmac_f32_e32 v93, v89, v86
  11a18: v_fmac_f32_e64 v93, v88, v91 mul:2
  11a20: v_fmac_f32_e64 v90, -v87, v93
  11a28: v_fmac_f32_e64 v89, -v86, v93
  11a30: v_fmac_f32_e64 v88, -v93, v91
  11a38: v_mul_legacy_f32_e32 v85, v85, v90
  11a3c: v_fmac_f32_e32 v85, v83, v89
  11a40: v_fmac_f32_e32 v85, v84, v88
  11a44: v_cndmask_b32_e64 v40, v40, v85, s[2:3]
  11a4c: v_cndmask_b32_e64 v46, v46, v85, s[32:33]
  11a54: v_cndmask_b32_e64 v47, v47, v85, s[34:35]
  11a5c: s_nop 0
L_11a60:
  11a60: s_mov_b64 exec, s[36:37]
  11a64: s_add_i32 s38, s38, 1
  11a68: s_cmp_eq_u32 s38, 1
  11a6c: s_cselect_b64 s[2:3], exec, 0
  11a70: s_cmp_eq_u32 s38, 2
  11a74: v_cndmask_b32_e64 v41, v41, -1.0, s[2:3]
  11a7c: s_cselect_b64 s[32:33], exec, 0
  11a80: s_cmp_eq_u32 s38, 3
  11a84: v_cndmask_b32_e64 v83, v52, v50, s[32:33]
  11a8c: v_cndmask_b32_e64 v84, v53, v51, s[32:33]
  11a94: s_cselect_b64 s[34:35], exec, 0
  11a98: v_cndmask_b32_e64 v89, v17, v18, s[32:33]
  11aa0: v_cndmask_b32_e64 v90, v25, v26, s[32:33]
  11aa8: v_cndmask_b32_e64 v87, v83, v48, s[34:35]
  11ab0: v_cndmask_b32_e64 v86, v84, v49, s[34:35]
  11ab8: v_cndmask_b32_e64 v91, v13, v14, s[32:33]
  11ac0: v_cndmask_b32_e64 v89, v89, v19, s[34:35]
  11ac8: v_cndmask_b32_e64 v93, v21, v22, s[32:33]
  11ad0: v_ashrrev_i32_e32 v83, 31, v87
  11ad4: v_ashrrev_i32_e32 v84, 31, v86
  11ad8: v_cndmask_b32_e64 v91, v91, v15, s[34:35]
  11ae0: v_cndmask_b32_e64 v90, v90, v27, s[34:35]
  11ae8: v_cndmask_b32_e64 v92, v33, v34, s[32:33]
  11af0: v_lshrrev_b32_e32 v83, 28, v83
  11af4: v_lshrrev_b32_e32 v84, 28, v84
  11af8: v_cndmask_b32_e64 v93, v93, v23, s[34:35]
  11b00: v_cndmask_b32_e64 v46, v46, -1.0, s[32:33]
  11b08: v_cndmask_b32_e64 v47, v47, -1.0, s[34:35]
  11b10: v_add_nc_u32_e32 v83, v87, v83
  11b14: v_add_nc_u32_e32 v84, v86, v84
  11b18: v_cndmask_b32_e64 v42, v42, v87, s[34:35]
  11b20: v_cndmask_b32_e64 v43, v43, v87, s[32:33]
  11b28: v_cndmask_b32_e64 v36, v36, v87, s[2:3]
  11b30: v_ashrrev_i32_e32 v83, 4, v83
  11b34: v_ashrrev_i32_e32 v84, 4, v84
  11b38: v_cndmask_b32_e64 v44, v44, v86, s[34:35]
  11b40: v_cndmask_b32_e64 v45, v45, v86, s[32:33]
  11b48: v_cndmask_b32_e64 v38, v38, v86, s[2:3]
  11b50: v_lshrrev_b32_e32 v85, 2, v83
  11b54: v_lshrrev_b32_e32 v88, 3, v84
  11b58: v_lshlrev_b32_e32 v83, 3, v83
  11b5c: v_and_b32_e32 v84, 7, v84
  11b60: image_load v85, [v88,v85], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  11b6c: v_cndmask_b32_e64 v88, v29, v30, s[32:33]
  11b74: v_and_or_b32 v83, v83, 24, v84
  11b7c: v_cndmask_b32_e64 v84, v92, v35, s[34:35]
  11b84: v_cndmask_b32_e64 v88, v88, v31, s[34:35]
  11b8c: v_lshlrev_b32_e64 v83, v83, 1
  11b94: v_mul_legacy_f32_e32 v94, v89, v88
  11b98: v_fma_f32 v92, -v91, v90, -v94
  11ba0: v_or_b32_e32 v94, v87, v86
  11ba4: v_fmac_f32_e64 v92, -v93, v84 mul:2
  11bac: v_cmp_lt_i32_e32 vcc, -1, v94
  11bb0: v_fma_f32 v84, -v92, v84, -v93
  11bb8: v_cndmask_b32_e64 v82, v82, v84, s[34:35]
  11bc0: v_cndmask_b32_e64 v81, v81, v84, s[32:33]
  11bc8: v_cndmask_b32_e64 v76, v76, v84, s[2:3]
  11bd0: s_waitcnt vmcnt(0)
  11bd4: v_and_b32_e32 v95, v85, v83
  11bd8: v_fma_f32 v83, -v92, v90, -v91
  11be0: v_fma_f32 v85, -v92, v88, -v89
  11be8: v_sub_f32_e32 v90, 0, v89
  11bec: v_sub_f32_e32 v88, 0, v93
  11bf0: v_cmp_ne_u32_e64 s[0:1], 0, v95
  11bf8: v_sub_f32_e32 v89, 0, v91
  11bfc: v_cndmask_b32_e64 v80, v80, v85, s[34:35]
  11c04: v_cndmask_b32_e64 v79, v79, v85, s[32:33]
  11c0c: v_cndmask_b32_e64 v74, v74, v85, s[2:3]
  11c14: v_cndmask_b32_e64 v78, v78, v83, s[34:35]
  11c1c: v_cndmask_b32_e64 v77, v77, v83, s[32:33]
  11c24: v_cndmask_b32_e64 v57, v57, v83, s[2:3]
  11c2c: s_and_b64 s[0:1], s[0:1], vcc
  11c30: s_and_saveexec_b64 s[36:37], s[0:1]
  11c34: s_cbranch_execz 78                                   ; -> L_11d70
  11c38: v_cvt_f32_i32_e32 v91, v86
  11c3c: v_cvt_f32_i32_e32 v92, v87
  11c40: v_cmp_gt_f32_e32 vcc, s52, v91
  11c44: v_cmp_gt_f32_e64 s[0:1], s53, v92
  11c4c: s_and_b64 s[0:1], vcc, s[0:1]
  11c50: s_and_saveexec_b64 s[0:1], s[0:1]
  11c54: s_cbranch_execz 70                                   ; -> L_11d70
  11c58: image_load v[91:93], [v86,v87], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  11c64: s_waitcnt vmcnt(0)
  11c68: v_mul_legacy_f32_e32 v86, 0x437f0000, v91            ; 0x437f0000=255f
  11c70: v_mul_legacy_f32_e32 v87, 0x437f0000, v92            ; 0x437f0000=255f
  11c78: v_mul_legacy_f32_e32 v91, 0x437f0000, v93            ; 0x437f0000=255f
  11c80: v_cvt_u32_f32_e32 v86, v86
  11c84: v_cvt_u32_f32_e32 v87, v87
  11c88: v_cvt_u32_f32_e32 v91, v91
  11c8c: v_lshl_or_b32 v86, v87, 8, v86
  11c94: v_lshl_or_b32 v87, v91, 16, v86
  11c9c: v_and_b32_e32 v86, 0xfff, v86
  11ca4: v_bfe_u32 v87, v87, 12, 12
  11cac: v_cvt_f32_u32_e32 v86, v86
  11cb0: v_cvt_f32_u32_e32 v87, v87
  11cb4: v_fma_f32 v86, 0x3a000801, v86, -1.0                 ; 0x3a000801=0.0004884005f
  11cc0: v_fma_f32 v87, 0x3a000801, v87, -1.0                 ; 0x3a000801=0.0004884005f
  11ccc: v_sub_f32_e64 v91, 1.0, |v86|
  11cd4: v_cmp_le_f32_e32 vcc, 0, v87
  11cd8: v_sub_f32_e64 v91, v91, |v87|
  11ce0: v_max_f32_e64 v92, -v91, -v91 clamp
  11ce8: v_cndmask_b32_e64 v93, v92, -v92, vcc
  11cf0: v_cmp_le_f32_e32 vcc, 0, v86
  11cf4: v_add_f32_e32 v87, v93, v87
  11cf8: v_cndmask_b32_e64 v92, v92, -v92, vcc
  11d00: v_add_f32_e32 v86, v92, v86
  11d04: v_mul_legacy_f32_e32 v92, v87, v87
  11d08: v_fmac_f32_e32 v92, v86, v86
  11d0c: v_fmac_f32_e32 v92, v91, v91
  11d10: v_rsq_f32_e32 v92, v92
  11d14: v_mul_legacy_f32_e32 v87, v87, v92
  11d18: v_mul_legacy_f32_e32 v86, v86, v92
  11d1c: v_mul_legacy_f32_e32 v91, v92, v91
  11d20: v_mul_legacy_f32_e32 v93, v90, v87
  11d24: v_fmac_f32_e32 v93, v89, v86
  11d28: v_fmac_f32_e64 v93, v88, v91 mul:2
  11d30: v_fmac_f32_e64 v90, -v87, v93
  11d38: v_fmac_f32_e64 v89, -v86, v93
  11d40: v_fmac_f32_e64 v88, -v93, v91
  11d48: v_mul_legacy_f32_e32 v85, v85, v90
  11d4c: v_fmac_f32_e32 v85, v83, v89
  11d50: v_fmac_f32_e32 v85, v84, v88
  11d54: v_cndmask_b32_e64 v41, v41, v85, s[2:3]
  11d5c: v_cndmask_b32_e64 v46, v46, v85, s[32:33]
  11d64: v_cndmask_b32_e64 v47, v47, v85, s[34:35]
  11d6c: s_nop 0
L_11d70:
  11d70: s_mov_b64 exec, s[36:37]
  11d74: s_add_i32 s38, s38, 1
  11d78: s_cmp_eq_u32 s38, 4
  11d7c: s_cbranch_scc0 -396                                  ; -> L_11750
  11d80: v_mul_legacy_f32_e64 v12, s52, s94
  11d88: v_mul_legacy_f32_e64 v13, s53, s95
  11d90: s_mov_b32 s47, -1
  11d94: s_mov_b32 s44, 0x19660d
  11d9c: s_nop 0
L_11da0:
  11da0: s_mul_i32 s78, s47, 3
  11da4: s_mul_i32 s46, s47, s67
  11da8: s_mov_b32 s60, -1
  11dac: s_nop 0
L_11db0:
  11db0: s_add_i32 s0, s60, s78
  11db4: s_mul_i32 s0, s0, 0x2c9277b5                         ; 0x2c9277b5=f16(31568,0.071411)
  11dbc: s_add_i32 s0, s0, 0x5ea029d9                         ; 0x5ea029d9=f16(0.045685,424)
  11dc4: s_lshr_b32 s1, s0, 28
  11dc8: s_add_i32 s1, s1, 4
  11dcc: s_lshr_b32 s1, s0, s1
  11dd0: s_xor_b32 s0, s1, s0
  11dd4: s_mul_i32 s0, s0, 0x108ef2d9                         ; 0x108ef2d9=f16(-14024,0.00055599)
  11ddc: s_lshr_b32 s1, s0, 22
  11de0: s_xor_b32 s0, s1, s0
  11de4: s_and_b32 s32, s0, 3
  11de8: s_cmp_eq_u32 s32, 1
  11dec: s_cselect_b64 s[0:1], exec, 0
  11df0: s_cmp_eq_u32 s32, 2
  11df4: v_cndmask_b32_e64 v14, v55, v53, s[0:1]
  11dfc: v_cndmask_b32_e64 v15, v54, v52, s[0:1]
  11e04: s_cselect_b64 s[2:3], exec, 0
  11e08: s_cmp_eq_u32 s32, 3
  11e0c: s_mul_i32 s0, s60, s67
  11e10: v_cndmask_b32_e64 v14, v14, v51, s[2:3]
  11e18: v_cndmask_b32_e64 v15, v15, v50, s[2:3]
  11e20: s_cselect_b64 s[32:33], exec, 0
  11e24: s_mov_b64 s[2:3], exec
  11e28: v_cndmask_b32_e64 v14, v14, v49, s[32:33]
  11e30: v_cndmask_b32_e64 v15, v15, v48, s[32:33]
  11e38: v_add_nc_u32_e32 v14, s46, v14
  11e3c: v_add_nc_u32_e32 v15, s0, v15
  11e40: v_or_b32_e32 v16, v15, v14
  11e44: v_cmpx_lt_i32_e32 -1, v16
  11e48: s_cbranch_execz 0xd3                                 ; -> L_12198
  11e4c: s_nop 0
  11e50: v_cvt_f32_i32_e32 v14, v14
  11e54: v_cvt_f32_i32_e32 v15, v15
  11e58: v_cmp_le_f32_e32 vcc, s52, v14
  11e5c: v_cmp_le_f32_e64 s[0:1], s53, v15
  11e64: s_or_b64 s[0:1], vcc, s[0:1]
  11e68: s_xor_b64 s[0:1], s[0:1], -1
  11e6c: s_and_saveexec_b64 s[40:41], s[0:1]
  11e70: s_cbranch_execz 0xc9                                 ; -> L_12198
  11e74: s_nop 0
  11e78: v_mul_legacy_f32_e32 v14, 0.5, v14
  11e7c: v_mul_legacy_f32_e32 v15, 0.5, v15
  11e80: s_and_b64 vcc, exec, s[6:7]
  11e84: v_cvt_u32_f32_e32 v14, v14
  11e88: v_cvt_u32_f32_e32 v15, v15
  11e8c: s_cbranch_vccnz 40                                   ; -> L_11f30
  11e90: v_rndne_f32_e32 v16, v13
  11e94: v_rndne_f32_e32 v17, v12
  11e98: v_cvt_u32_f32_e32 v16, v16
  11e9c: v_mul_lo_u32 v15, v16, v15
  11ea4: v_cvt_u32_f32_e32 v16, v17
  11ea8: v_mul_lo_u32 v14, v16, v14
  11eb0: v_mul_lo_u32 v17, v15, s44
  11eb8: v_add_nc_u32_e32 v16, 0x3c6ef35f, v17                ; 0x3c6ef35f=0.01458439f
  11ec0: v_add_nc_u32_e32 v17, v16, v14
  11ec4: v_mul_lo_u32 v17, v17, s44
  11ecc: v_add_nc_u32_e32 v17, 0x3c6ef35f, v17                ; 0x3c6ef35f=0.01458439f
  11ed4: v_mul_lo_u32 v18, v17, s44
  11edc: v_lshrrev_b32_e32 v19, 16, v17
  11ee0: v_add_nc_u32_e32 v16, v18, v16
  11ee4: v_xor_b32_sdwa v16, v16, v16 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  11eec: v_mul_lo_u32 v18, v16, s44
  11ef4: v_xad_u32 v17, v19, v17, v18
  11efc: v_mul_lo_u32 v18, v17, s44
  11f04: v_add_nc_u32_e32 v16, v18, v16
  11f08: v_lshrrev_b32_e32 v18, 16, v17
  11f0c: v_lshrrev_b32_e32 v19, 16, v16
  11f10: v_xad_u32 v17, v18, v17, s62
  11f18: v_xad_u32 v16, v19, v16, s63
  11f20: v_and_b32_e32 v17, 1, v17
  11f24: v_and_b32_e32 v16, 1, v16
  11f28: v_add_nc_u32_e32 v14, v17, v14
  11f2c: v_add_nc_u32_e32 v15, v16, v15
L_11f30:
  11f30: v_ashrrev_i32_e32 v16, 31, v15
  11f34: v_ashrrev_i32_e32 v17, 31, v14
  11f38: v_lshrrev_b32_e32 v16, 28, v16
  11f3c: v_lshrrev_b32_e32 v17, 28, v17
  11f40: v_add_nc_u32_e32 v16, v15, v16
  11f44: v_add_nc_u32_e32 v17, v14, v17
  11f48: v_ashrrev_i32_e32 v16, 4, v16
  11f4c: v_ashrrev_i32_e32 v17, 4, v17
  11f50: v_lshrrev_b32_e32 v19, 2, v16
  11f54: v_lshrrev_b32_e32 v18, 3, v17
  11f58: v_lshlrev_b32_e32 v16, 3, v16
  11f5c: v_and_b32_e32 v17, 7, v17
  11f60: image_load v18, v[18:19], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  11f68: v_and_or_b32 v16, v16, 24, v17
  11f70: v_or_b32_e32 v17, v15, v14
  11f74: v_lshlrev_b32_e64 v16, v16, 1
  11f7c: v_cmp_lt_i32_e32 vcc, -1, v17
  11f80: s_waitcnt vmcnt(0)
  11f84: v_and_b32_e32 v16, v18, v16
  11f88: v_cmp_ne_u32_e64 s[0:1], 0, v16
  11f90: s_and_b64 s[0:1], vcc, s[0:1]
  11f94: s_and_saveexec_b64 s[42:43], s[0:1]
  11f98: s_cbranch_execz 0x7f                                 ; -> L_12198
  11f9c: s_nop 0
  11fa0: v_cvt_f32_i32_e32 v17, v14
  11fa4: v_cvt_f32_i32_e32 v16, v15
  11fa8: v_cmp_gt_f32_e32 vcc, s52, v17
  11fac: v_cmp_gt_f32_e64 s[0:1], s53, v16
  11fb4: s_and_b64 s[0:1], vcc, s[0:1]
  11fb8: s_and_saveexec_b64 s[0:1], s[0:1]
  11fbc: s_cbranch_execz 0x76                                 ; -> L_12198
  11fc0: image_load v[18:20], v[14:15], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  11fc8: s_buffer_load_dwordx8 s[32:39], s[56:59], 8
  11fd0: v_add_f32_e64 v16, v16, 0.5 mul:2
  11fd8: v_add_f32_e64 v17, v17, 0.5 mul:2
  11fe0: v_fma_f32 v16, -v16, s55, 1.0
  11fe8: v_fma_f32 v17, v17, s54, -1.0
  11ff0: v_fma_f32 v21, s65, v16, s66
  11ff8: v_fmac_f32_e32 v21, s64, v17
  11ffc: s_waitcnt vmcnt(0)
  12000: v_mul_legacy_f32_e32 v18, 0x437f0000, v18            ; 0x437f0000=255f
  12008: v_mul_legacy_f32_e32 v19, 0x437f0000, v19            ; 0x437f0000=255f
  12010: v_mul_legacy_f32_e32 v20, 0x437f0000, v20            ; 0x437f0000=255f
  12018: v_cvt_u32_f32_e32 v18, v18
  1201c: v_cvt_u32_f32_e32 v19, v19
  12020: v_cvt_u32_f32_e32 v20, v20
  12024: v_lshl_or_b32 v18, v19, 8, v18
  1202c: v_and_b32_e32 v19, 0xfff, v18
  12034: v_lshl_or_b32 v18, v20, 16, v18
  1203c: v_cvt_f32_u32_e32 v19, v19
  12040: v_bfe_u32 v18, v18, 12, 12
  12048: v_fma_f32 v19, 0x3a000801, v19, -1.0                 ; 0x3a000801=0.0004884005f
  12054: v_cvt_f32_u32_e32 v18, v18
  12058: v_sub_f32_e64 v23, 1.0, |v19|
  12060: v_fma_f32 v18, 0x3a000801, v18, -1.0                 ; 0x3a000801=0.0004884005f
  1206c: v_cmp_le_f32_e32 vcc, 0, v19
  12070: v_sub_f32_e64 v20, v23, |v18|
  12078: v_max_f32_e64 v22, -v20, -v20 clamp
  12080: v_cndmask_b32_e64 v23, v22, -v22, vcc
  12088: v_cmp_le_f32_e32 vcc, 0, v18
  1208c: v_add_f32_e32 v19, v23, v19
  12090: v_cndmask_b32_e64 v23, v22, -v22, vcc
  12098: v_add_f32_e32 v18, v23, v18
  1209c: s_waitcnt lgkmcnt(0)
  120a0: v_fma_f32 v23, s35, v16, s36
  120a8: v_fma_f32 v16, s38, v16, s39
  120b0: v_mul_legacy_f32_e32 v22, v18, v18
  120b4: v_fmac_f32_e32 v23, s34, v17
  120b8: v_fmac_f32_e32 v16, s37, v17
  120bc: v_fmac_f32_e32 v22, v19, v19
  120c0: v_mul_legacy_f32_e32 v17, v16, v16
  120c4: v_fmac_f32_e32 v22, v20, v20
  120c8: v_fmac_f32_e32 v17, v23, v23
  120cc: v_rsq_f32_e32 v22, v22
  120d0: v_fmac_f32_e32 v17, v21, v21
  120d4: v_rsq_f32_e32 v17, v17
  120d8: v_mul_legacy_f32_e32 v18, v18, v22
  120dc: v_mul_legacy_f32_e32 v19, v19, v22
  120e0: v_mul_legacy_f32_e32 v20, v22, v20
  120e4: v_mul_legacy_f32_e32 v25, v17, v16
  120e8: v_mul_legacy_f32_e32 v24, v17, v23
  120ec: v_mul_legacy_f32_e32 v25, v25, v18
  120f0: v_fmac_f32_e32 v25, v24, v19
  120f4: v_mul_legacy_f32_e32 v24, v17, v21
  120f8: v_fmac_f32_e64 v25, v24, v20 mul:2
  12100: v_mul_legacy_f32_e32 v18, v18, v25
  12104: v_mul_legacy_f32_e32 v22, v19, v25
  12108: v_mul_legacy_f32_e32 v20, v25, v20
  1210c: v_fma_f32 v16, v17, v16, -v18
  12114: v_fma_f32 v19, v17, v23, -v22
  1211c: v_fma_f32 v17, v17, v21, -v20
  12124: v_mul_legacy_f32_e32 v18, v73, v16
  12128: v_mul_legacy_f32_e32 v20, v79, v16
  1212c: v_fmac_f32_e32 v18, v56, v19
  12130: v_fmac_f32_e32 v20, v77, v19
  12134: v_fmac_f32_e32 v18, v75, v17
  12138: v_fmac_f32_e32 v20, v81, v17
  1213c: v_cmp_gt_f32_e32 vcc, v18, v40
  12140: v_max_f32_e32 v40, v18, v40
  12144: v_mul_legacy_f32_e32 v18, v74, v16
  12148: v_mul_legacy_f32_e32 v16, v80, v16
  1214c: v_cndmask_b32_e32 v37, v37, v15, vcc
  12150: v_cndmask_b32_e32 v39, v39, v14, vcc
  12154: v_fmac_f32_e32 v18, v57, v19
  12158: v_fmac_f32_e32 v16, v78, v19
  1215c: v_fmac_f32_e32 v18, v76, v17
  12160: v_fmac_f32_e32 v16, v82, v17
  12164: v_cmp_gt_f32_e32 vcc, v18, v41
  12168: v_max_f32_e32 v41, v18, v41
  1216c: v_cndmask_b32_e32 v36, v36, v15, vcc
  12170: v_cndmask_b32_e32 v38, v38, v14, vcc
  12174: v_cmp_gt_f32_e32 vcc, v20, v46
  12178: v_max_f32_e32 v46, v20, v46
  1217c: v_cndmask_b32_e32 v43, v43, v15, vcc
  12180: v_cndmask_b32_e32 v45, v45, v14, vcc
  12184: v_cmp_gt_f32_e32 vcc, v16, v47
  12188: v_max_f32_e32 v47, v16, v47
  1218c: v_cndmask_b32_e32 v42, v42, v15, vcc
  12190: v_cndmask_b32_e32 v44, v44, v14, vcc
  12194: s_nop 0
L_12198:
  12198: s_mov_b64 exec, s[2:3]
  1219c: s_add_i32 s60, s60, 1
  121a0: s_cmp_eq_u32 s60, 2
  121a4: s_cbranch_scc0 -254                                  ; -> L_11db0
  121a8: s_add_i32 s47, s47, 1
  121ac: s_cmp_eq_u32 s47, 2
  121b0: s_cbranch_scc0 -261                                  ; -> L_11da0
  121b4: v_mul_legacy_f32_e32 v12, 0x3e800000, v58            ; 0x3e800000=0.25f
  121bc: v_mul_legacy_f32_e32 v18, 0.5, v59
  121c0: v_add_f32_e32 v13, v61, v58
  121c4: v_sub_f32_e64 v17, v58, v61 div:2
  121cc: s_mov_b32 s9, -1
  121d0: v_fma_f32 v16, v59, 0.5, -v12
  121d8: v_mov_b32_e32 v12, 1
  121dc: v_fmac_f32_e32 v18, 0x3e800000, v13                  ; 0x3e800000=0.25f
  121e4: v_mul_legacy_f32_e32 v13, v17, v17
  121e8: v_fmac_f32_e32 v16, 0xbe800000, v61                  ; 0xbe800000=-0.25f
  121f0: v_mul_legacy_f32_e32 v15, v18, v18
  121f4: v_mul_legacy_f32_e32 v14, v16, v16
L_121f8:
  121f8: v_add_nc_u32_e32 v19, s9, v10
  121fc: s_abs_i32 s0, s9
  12200: s_mov_b32 s8, -1
  12204: s_cmp_gt_i32 s0, 0
  12208: v_add_nc_u32_e32 v20, s9, v19
  1220c: s_cselect_b64 s[6:7], exec, 0
  12210: s_branch 3                                           ; -> L_12220
  12214: s_nop 0
L_12218:
  12218: s_mov_b64 exec, s[0:1]
  1221c: s_add_i32 s8, s8, 1
L_12220:
  12220: v_add_nc_u32_e32 v24, s8, v11
  12224: s_abs_i32 s0, s8
  12228: s_cmp_gt_i32 s0, 0
  1222c: image_load v[21:23], [v19,v24], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  12238: s_cselect_b64 s[0:1], exec, 0
  1223c: s_and_b64 s[2:3], s[6:7], s[0:1]
  12240: s_andn2_b64 vcc, exec, s[2:3]
  12244: s_cbranch_vccnz 50                                   ; -> L_12310
  12248: s_waitcnt vmcnt(0)
  1224c: v_cmp_lg_f32_e32 vcc, 0, v21
  12250: v_cmp_lg_f32_e64 s[0:1], 0, v22
  12258: v_cmp_lg_f32_e64 s[2:3], 0, v23
  12260: s_or_b64 s[0:1], vcc, s[0:1]
  12264: s_or_b64 s[0:1], s[2:3], s[0:1]
  12268: s_xor_b64 s[0:1], s[0:1], -1
  1226c: s_and_saveexec_b64 s[0:1], s[0:1]
  12270: s_cbranch_execz 5                                    ; -> L_12288
  12274: s_nop 0
  12278: v_add_nc_u32_e32 v21, s8, v24
  1227c: image_load v[21:23], v[20:21], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  12284: s_nop 0
L_12288:
  12288: s_mov_b64 exec, s[0:1]
  1228c: s_waitcnt vmcnt(0)
  12290: v_cmp_lg_f32_e32 vcc, 0, v21
  12294: v_cmp_lg_f32_e64 s[0:1], 0, v22
  1229c: v_cmp_lg_f32_e64 s[2:3], 0, v23
  122a4: s_or_b64 s[0:1], vcc, s[0:1]
  122a8: s_or_b64 s[0:1], s[0:1], s[2:3]
  122ac: s_xor_b64 s[0:1], s[0:1], -1
  122b0: s_and_saveexec_b64 s[0:1], s[0:1]
  122b4: s_cbranch_execz 4                                    ; -> L_122c8
  122b8: image_load v[21:23], [v20,v24], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  122c4: s_nop 0
L_122c8:
  122c8: s_mov_b64 exec, s[0:1]
  122cc: s_waitcnt vmcnt(0)
  122d0: v_cmp_lg_f32_e32 vcc, 0, v21
  122d4: v_cmp_lg_f32_e64 s[0:1], 0, v22
  122dc: v_cmp_lg_f32_e64 s[2:3], 0, v23
  122e4: s_or_b64 s[0:1], vcc, s[0:1]
  122e8: s_or_b64 s[0:1], s[0:1], s[2:3]
  122ec: s_xor_b64 s[0:1], s[0:1], -1
  122f0: s_and_saveexec_b64 s[0:1], s[0:1]
  122f4: s_cbranch_execz 26                                   ; -> L_12360
  122f8: v_add_nc_u32_e32 v21, s8, v24
  122fc: image_load v[21:23], [v19,v21], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  12308: s_branch 21                                          ; -> L_12360
  1230c: s_nop 0
L_12310:
  12310: s_or_b64 s[0:1], s[6:7], s[0:1]
  12314: s_andn2_b64 vcc, exec, s[0:1]
  12318: s_cbranch_vccnz 19                                   ; -> L_12368
  1231c: s_nop 0
  12320: s_waitcnt vmcnt(0)
  12324: v_cmp_lg_f32_e32 vcc, 0, v21
  12328: v_cmp_lg_f32_e64 s[0:1], 0, v22
  12330: v_cmp_lg_f32_e64 s[2:3], 0, v23
  12338: s_or_b64 s[0:1], vcc, s[0:1]
  1233c: s_or_b64 s[0:1], s[2:3], s[0:1]
  12340: s_xor_b64 s[0:1], s[0:1], -1
  12344: s_and_saveexec_b64 s[0:1], s[0:1]
  12348: s_cbranch_execz 5                                    ; -> L_12360
  1234c: s_nop 0
  12350: v_add_nc_u32_e32 v21, s8, v24
  12354: image_load v[21:23], v[20:21], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  1235c: s_nop 0
L_12360:
  12360: s_mov_b64 exec, s[0:1]
  12364: s_nop 0
L_12368:
  12368: s_waitcnt vmcnt(0)
  1236c: v_cmp_lg_f32_e32 vcc, 0, v21
  12370: v_cmp_lg_f32_e64 s[0:1], 0, v22
  12378: v_cmp_lg_f32_e64 s[2:3], 0, v23
  12380: s_or_b64 s[0:1], vcc, s[0:1]
  12384: s_or_b64 s[0:1], s[0:1], s[2:3]
  12388: s_and_saveexec_b64 s[0:1], s[0:1]
  1238c: s_cbranch_execz 42                                   ; -> L_12438
  12390: s_buffer_load_dword s2, s[48:51], null
  12398: v_add_f32_e32 v27, v23, v21
  1239c: v_add_nc_u32_e32 v12, 1, v12
  123a0: s_waitcnt lgkmcnt(0)
  123a4: v_mul_legacy_f32_e32 v22, s2, v22
  123a8: v_mul_legacy_f32_e32 v24, s2, v21
  123ac: v_mul_legacy_f32_e32 v26, s2, v23
  123b0: v_sub_f32_e64 v21, v21, v23 div:2
  123b8: v_mul_legacy_f32_e32 v23, s2, v27
  123bc: v_mul_legacy_f32_e32 v25, 0x3f372474, v22            ; 0x3f372474=0.7154f
  123c4: v_mul_legacy_f32_e32 v21, s2, v21
  123c8: v_fmac_f32_e32 v25, 0x3e59999a, v24                  ; 0x3e59999a=0.2125f
  123d0: v_fmac_f32_e32 v25, 0x3d93a92a, v26                  ; 0x3d93a92a=0.0721f
  123d8: v_fma_f32 v25, v25, v96, 1.0
  123e0: v_rcp_f32_e32 v25, v25
  123e4: v_mul_legacy_f32_e32 v24, v24, v25
  123e8: v_mul_legacy_f32_e32 v22, v22, v25
  123ec: v_mul_legacy_f32_e32 v23, v25, v23
  123f0: v_mul_legacy_f32_e32 v26, v26, v25
  123f4: v_fmac_f32_e32 v17, v21, v25
  123f8: v_mul_legacy_f32_e32 v24, 0x3e800000, v24            ; 0x3e800000=0.25f
  12400: v_mul_legacy_f32_e32 v27, 0.5, v22
  12404: v_fma_f32 v22, v22, 0.5, -v24
  1240c: v_fmac_f32_e32 v27, 0x3e800000, v23                  ; 0x3e800000=0.25f
  12414: v_mul_legacy_f32_e32 v24, v21, v25
  12418: v_fmac_f32_e32 v22, 0xbe800000, v26                  ; 0xbe800000=-0.25f
  12420: v_add_f32_e32 v18, v27, v18
  12424: v_fmac_f32_e32 v13, v24, v24
  12428: v_fmac_f32_e32 v15, v27, v27
  1242c: v_add_f32_e32 v16, v22, v16
  12430: v_fmac_f32_e32 v14, v22, v22
  12434: s_nop 0
L_12438:
  12438: s_mov_b64 exec, s[0:1]
  1243c: s_add_i32 s8, s8, 1
  12440: s_cmp_eq_u32 s8, 2
  12444: s_cbranch_scc1 0x86                                  ; -> L_12660
  12448: v_add_nc_u32_e32 v24, s8, v11
  1244c: s_abs_i32 s0, s8
  12450: s_cmp_gt_i32 s0, 0
  12454: image_load v[21:23], [v19,v24], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  12460: s_cselect_b64 s[0:1], exec, 0
  12464: s_and_b64 s[2:3], s[6:7], s[0:1]
  12468: s_and_b64 vcc, exec, s[2:3]
  1246c: s_cbranch_vccz 50                                    ; -> L_12538
  12470: s_waitcnt vmcnt(0)
  12474: v_cmp_lg_f32_e32 vcc, 0, v21
  12478: v_cmp_lg_f32_e64 s[0:1], 0, v22
  12480: v_cmp_lg_f32_e64 s[2:3], 0, v23
  12488: s_or_b64 s[0:1], vcc, s[0:1]
  1248c: s_or_b64 s[0:1], s[2:3], s[0:1]
  12490: s_xor_b64 s[0:1], s[0:1], -1
  12494: s_and_saveexec_b64 s[0:1], s[0:1]
  12498: s_cbranch_execz 5                                    ; -> L_124b0
  1249c: s_nop 0
  124a0: v_add_nc_u32_e32 v21, s8, v24
  124a4: image_load v[21:23], v[20:21], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  124ac: s_nop 0
L_124b0:
  124b0: s_mov_b64 exec, s[0:1]
  124b4: s_waitcnt vmcnt(0)
  124b8: v_cmp_lg_f32_e32 vcc, 0, v21
  124bc: v_cmp_lg_f32_e64 s[0:1], 0, v22
  124c4: v_cmp_lg_f32_e64 s[2:3], 0, v23
  124cc: s_or_b64 s[0:1], vcc, s[0:1]
  124d0: s_or_b64 s[0:1], s[0:1], s[2:3]
  124d4: s_xor_b64 s[0:1], s[0:1], -1
  124d8: s_and_saveexec_b64 s[0:1], s[0:1]
  124dc: s_cbranch_execz 4                                    ; -> L_124f0
  124e0: image_load v[21:23], [v20,v24], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  124ec: s_nop 0
L_124f0:
  124f0: s_mov_b64 exec, s[0:1]
  124f4: s_waitcnt vmcnt(0)
  124f8: v_cmp_lg_f32_e32 vcc, 0, v21
  124fc: v_cmp_lg_f32_e64 s[0:1], 0, v22
  12504: v_cmp_lg_f32_e64 s[2:3], 0, v23
  1250c: s_or_b64 s[0:1], vcc, s[0:1]
  12510: s_or_b64 s[0:1], s[0:1], s[2:3]
  12514: s_xor_b64 s[0:1], s[0:1], -1
  12518: s_and_saveexec_b64 s[0:1], s[0:1]
  1251c: s_cbranch_execz 26                                   ; -> L_12588
  12520: v_add_nc_u32_e32 v21, s8, v24
  12524: image_load v[21:23], [v19,v21], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  12530: s_branch 21                                          ; -> L_12588
  12534: s_nop 0
L_12538:
  12538: s_or_b64 s[0:1], s[6:7], s[0:1]
  1253c: s_andn2_b64 vcc, exec, s[0:1]
  12540: s_cbranch_vccnz 19                                   ; -> L_12590
  12544: s_nop 0
  12548: s_waitcnt vmcnt(0)
  1254c: v_cmp_lg_f32_e32 vcc, 0, v21
  12550: v_cmp_lg_f32_e64 s[0:1], 0, v22
  12558: v_cmp_lg_f32_e64 s[2:3], 0, v23
  12560: s_or_b64 s[0:1], vcc, s[0:1]
  12564: s_or_b64 s[0:1], s[2:3], s[0:1]
  12568: s_xor_b64 s[0:1], s[0:1], -1
  1256c: s_and_saveexec_b64 s[0:1], s[0:1]
  12570: s_cbranch_execz 5                                    ; -> L_12588
  12574: s_nop 0
  12578: v_add_nc_u32_e32 v21, s8, v24
  1257c: image_load v[21:23], v[20:21], s[24:31] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  12584: s_nop 0
L_12588:
  12588: s_mov_b64 exec, s[0:1]
  1258c: s_nop 0
L_12590:
  12590: s_waitcnt vmcnt(0)
  12594: v_cmp_lg_f32_e32 vcc, 0, v21
  12598: v_cmp_lg_f32_e64 s[0:1], 0, v22
  125a0: v_cmp_lg_f32_e64 s[2:3], 0, v23
  125a8: s_or_b64 s[0:1], vcc, s[0:1]
  125ac: s_or_b64 s[0:1], s[0:1], s[2:3]
  125b0: s_and_saveexec_b64 s[0:1], s[0:1]
  125b4: s_cbranch_execz -232                                 ; -> L_12218
  125b8: s_buffer_load_dword s2, s[48:51], null
  125c0: v_add_f32_e32 v27, v23, v21
  125c4: v_add_nc_u32_e32 v12, 1, v12
  125c8: s_waitcnt lgkmcnt(0)
  125cc: v_mul_legacy_f32_e32 v22, s2, v22
  125d0: v_mul_legacy_f32_e32 v24, s2, v21
  125d4: v_mul_legacy_f32_e32 v26, s2, v23
  125d8: v_sub_f32_e64 v21, v21, v23 div:2
  125e0: v_mul_legacy_f32_e32 v23, s2, v27
  125e4: v_mul_legacy_f32_e32 v25, 0x3f372474, v22            ; 0x3f372474=0.7154f
  125ec: v_mul_legacy_f32_e32 v21, s2, v21
  125f0: v_fmac_f32_e32 v25, 0x3e59999a, v24                  ; 0x3e59999a=0.2125f
  125f8: v_fmac_f32_e32 v25, 0x3d93a92a, v26                  ; 0x3d93a92a=0.0721f
  12600: v_fma_f32 v25, v25, v96, 1.0
  12608: v_rcp_f32_e32 v25, v25
  1260c: v_mul_legacy_f32_e32 v24, v24, v25
  12610: v_mul_legacy_f32_e32 v22, v22, v25
  12614: v_mul_legacy_f32_e32 v23, v25, v23
  12618: v_mul_legacy_f32_e32 v26, v26, v25
  1261c: v_fmac_f32_e32 v17, v21, v25
  12620: v_mul_legacy_f32_e32 v24, 0x3e800000, v24            ; 0x3e800000=0.25f
  12628: v_mul_legacy_f32_e32 v27, 0.5, v22
  1262c: v_fma_f32 v22, v22, 0.5, -v24
  12634: v_fmac_f32_e32 v27, 0x3e800000, v23                  ; 0x3e800000=0.25f
  1263c: v_mul_legacy_f32_e32 v24, v21, v25
  12640: v_fmac_f32_e32 v22, 0xbe800000, v26                  ; 0xbe800000=-0.25f
  12648: v_add_f32_e32 v18, v27, v18
  1264c: v_fmac_f32_e32 v13, v24, v24
  12650: v_fmac_f32_e32 v15, v27, v27
  12654: v_add_f32_e32 v16, v22, v16
  12658: v_fmac_f32_e32 v14, v22, v22
  1265c: s_branch -274                                        ; -> L_12218
L_12660:
  12660: s_add_i32 s9, s9, 1
  12664: s_cmp_eq_u32 s9, 2
  12668: s_cbranch_scc0 -285                                  ; -> L_121f8
  1266c: s_load_dwordx4 s[16:19], s[4:5], 0x440
  12674: s_load_dwordx4 s[0:3], s[4:5], 0x1020
  1267c: v_cvt_f32_i32_e32 v10, v12
  12680: s_mov_b32 s28, 0
  12684: v_rcp_iflag_f32_e32 v19, v10
  12688: v_mul_legacy_f32_e32 v10, v19, v18
  1268c: v_mul_legacy_f32_e32 v11, v19, v17
  12690: v_mul_legacy_f32_e32 v12, v19, v16
  12694: s_waitcnt lgkmcnt(0)
  12698: s_buffer_load_dword s6, s[0:3], 0x8c
  126a0: v_mul_legacy_f32_e32 v22, v10, v10
  126a4: v_mul_legacy_f32_e32 v21, v11, v11
  126a8: v_mul_legacy_f32_e32 v20, v12, v12
  126ac: s_buffer_load_dword s0, s[0:3], 0xa0
  126b4: s_load_dwordx8 s[8:15], s[72:73], 0x100
  126bc: v_fma_f32 v15, v19, v15, -v22
  126c4: v_fma_f32 v13, v19, v13, -v21
  126cc: v_fma_f32 v14, v19, v14, -v20
  126d4: v_sqrt_f32_e64 v22, |v15|
  126dc: v_sqrt_f32_e64 v20, |v14|
  126e4: v_add_f32_e32 v14, v17, v18
  126e8: v_sqrt_f32_e64 v21, |v13|
  126f0: v_sub_f32_e32 v13, v18, v17
  126f4: v_sub_f32_e32 v15, v14, v16
  126f8: v_add_f32_e32 v14, v16, v18
  126fc: s_waitcnt lgkmcnt(0)
  12700: v_mul_legacy_f32_e32 v23, s6, v22
  12704: v_mul_legacy_f32_e32 v25, s6, v20
  12708: v_sub_f32_e32 v13, v13, v16
  1270c: v_mul_legacy_f32_e32 v15, v19, v15
  12710: v_mul_legacy_f32_e32 v14, v19, v14
  12714: v_fmac_f32_e32 v12, s6, v20
  12718: v_mul_legacy_f32_e32 v24, s6, v21
  1271c: v_mul_legacy_f32_e32 v13, v19, v13
  12720: v_fmac_f32_e32 v11, s6, v21
  12724: v_fmac_f32_e32 v10, s6, v22
  12728: v_fma_f32 v16, v19, v16, -v25
  12730: v_fma_f32 v17, v19, v17, -v24
  12738: v_fma_f32 v18, v19, v18, -v23
  12740: s_cmp_eq_u32 s0, 0
  12744: s_cselect_b64 s[6:7], exec, 0
L_12748:
  12748: s_cmp_eq_u32 s28, 0
  1274c: v_mov_b32_e32 v19, -1
  12750: s_cselect_b64 s[20:21], exec, 0
  12754: s_cmp_eq_u32 s28, 2
  12758: s_mov_b64 s[26:27], exec
  1275c: s_cselect_b64 s[22:23], exec, 0
  12760: s_cmp_eq_u32 s28, 3
  12764: v_cndmask_b32_e64 v22, v40, v46, s[22:23]
  1276c: s_cselect_b64 s[24:25], exec, 0
  12770: v_cndmask_b32_e64 v20, v22, v47, s[24:25]
  12778: v_cmpx_lt_f32_e32 -1.0, v20
  1277c: s_cbranch_execz 0x86                                 ; -> L_12998
  12780: v_cndmask_b32_e64 v19, v39, v45, s[22:23]
  12788: v_cndmask_b32_e64 v20, v37, v43, s[22:23]
  12790: v_cndmask_b32_e64 v19, v19, v44, s[24:25]
  12798: v_cndmask_b32_e64 v20, v20, v42, s[24:25]
  127a0: image_load v[22:24], v[19:20], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  127a8: v_mov_b32_e32 v19, -1
  127ac: s_waitcnt vmcnt(0)
  127b0: v_cmp_lg_f32_e32 vcc, 0, v23
  127b4: v_cmp_lg_f32_e64 s[0:1], 0, v22
  127bc: v_cmp_lg_f32_e64 s[2:3], 0, v24
  127c4: s_or_b64 s[0:1], s[0:1], vcc
  127c8: s_or_b64 s[0:1], s[2:3], s[0:1]
  127cc: s_and_saveexec_b64 s[0:1], s[0:1]
  127d0: s_cbranch_execz 0x71                                 ; -> L_12998
  127d4: s_nop 0
  127d8: s_buffer_load_dword s2, s[16:19], null
  127e0: s_and_b64 vcc, exec, s[6:7]
  127e4: s_waitcnt lgkmcnt(0)
  127e8: v_mul_legacy_f32_e32 v19, s2, v23
  127ec: v_mul_legacy_f32_e32 v21, s2, v22
  127f0: v_mul_legacy_f32_e32 v25, s2, v24
  127f4: v_mul_legacy_f32_e32 v23, 0x3f372474, v19            ; 0x3f372474=0.7154f
  127fc: v_fmac_f32_e32 v23, 0x3e59999a, v21                  ; 0x3e59999a=0.2125f
  12804: v_fmac_f32_e32 v23, 0x3d93a92a, v25                  ; 0x3d93a92a=0.0721f
  1280c: v_fma_f32 v20, v23, v96, 1.0
  12814: v_rcp_f32_e32 v23, v20
  12818: v_mul_legacy_f32_e32 v20, v19, v23
  1281c: v_mul_legacy_f32_e32 v21, v21, v23
  12820: v_mul_legacy_f32_e32 v19, v25, v23
  12824: s_cbranch_vccnz 28                                   ; -> L_12898
  12828: v_add_f32_e32 v25, v24, v22
  1282c: v_sub_f32_e64 v22, v22, v24 div:2
  12834: v_mul_legacy_f32_e32 v21, 0x3e800000, v21            ; 0x3e800000=0.25f
  1283c: v_mul_legacy_f32_e32 v24, s2, v25
  12840: v_mul_legacy_f32_e32 v22, s2, v22
  12844: v_mul_legacy_f32_e32 v25, 0.5, v20
  12848: v_fma_f32 v20, v20, 0.5, -v21
  12850: v_mul_legacy_f32_e32 v24, v23, v24
  12854: v_mul_legacy_f32_e32 v22, v22, v23
  12858: v_fmac_f32_e32 v20, 0xbe800000, v19                  ; 0xbe800000=-0.25f
  12860: v_fmac_f32_e32 v25, 0x3e800000, v24                  ; 0x3e800000=0.25f
  12868: v_med3_f32 v19, v22, v17, v11
  12870: v_med3_f32 v22, v20, v16, v12
  12878: v_med3_f32 v21, v25, v18, v10
  12880: v_add_f32_e32 v23, v19, v21
  12884: v_sub_f32_e32 v19, v21, v19
  12888: v_add_f32_e32 v20, v22, v21
  1288c: v_sub_f32_e32 v21, v23, v22
  12890: v_sub_f32_e32 v19, v19, v22
  12894: s_nop 0
L_12898:
  12898: v_cndmask_b32_e64 v22, v6, v8, s[22:23]
  128a0: s_mov_b64 s[2:3], exec
  128a4: v_cndmask_b32_e64 v22, v22, v9, s[24:25]
  128ac: v_cmpx_eq_u32_e32 0, v22
  128b0: v_cndmask_b32_e64 v72, v72, v21, s[20:21]
  128b8: v_cndmask_b32_e64 v67, v67, v21, s[22:23]
  128c0: v_cndmask_b32_e64 v71, v71, v21, s[24:25]
  128c8: v_cndmask_b32_e64 v70, v70, v20, s[20:21]
  128d0: v_cndmask_b32_e64 v65, v65, v20, s[22:23]
  128d8: v_cndmask_b32_e64 v69, v69, v20, s[24:25]
  128e0: v_cndmask_b32_e64 v68, v68, v19, s[20:21]
  128e8: v_cndmask_b32_e64 v63, v63, v19, s[22:23]
  128f0: v_cndmask_b32_e64 v66, v66, v19, s[24:25]
  128f8: s_andn2_b64 exec, s[2:3], exec
  128fc: s_cbranch_execz 36                                   ; -> L_12990
  12900: v_cndmask_b32_e64 v22, v72, v67, s[22:23]
  12908: v_cndmask_b32_e64 v23, v70, v65, s[22:23]
  12910: v_cndmask_b32_e64 v24, v68, v63, s[22:23]
  12918: v_cndmask_b32_e64 v22, v22, v71, s[24:25]
  12920: v_cndmask_b32_e64 v23, v23, v69, s[24:25]
  12928: v_cndmask_b32_e64 v24, v24, v66, s[24:25]
  12930: v_sub_f32_e32 v21, v21, v22
  12934: v_sub_f32_e32 v20, v20, v23
  12938: v_sub_f32_e32 v19, v19, v24
  1293c: v_fmac_f32_e32 v22, 0.5, v21
  12940: v_fmac_f32_e32 v23, 0.5, v20
  12944: v_fmac_f32_e32 v24, 0.5, v19
  12948: v_cndmask_b32_e64 v72, v72, v22, s[20:21]
  12950: v_cndmask_b32_e64 v67, v67, v22, s[22:23]
  12958: v_cndmask_b32_e64 v71, v71, v22, s[24:25]
  12960: v_cndmask_b32_e64 v70, v70, v23, s[20:21]
  12968: v_cndmask_b32_e64 v65, v65, v23, s[22:23]
  12970: v_cndmask_b32_e64 v69, v69, v23, s[24:25]
  12978: v_cndmask_b32_e64 v68, v68, v24, s[20:21]
  12980: v_cndmask_b32_e64 v63, v63, v24, s[22:23]
  12988: v_cndmask_b32_e64 v66, v66, v24, s[24:25]
L_12990:
  12990: s_mov_b64 exec, s[2:3]
  12994: v_mov_b32_e32 v19, 0
L_12998:
  12998: s_mov_b64 exec, s[26:27]
  1299c: s_mov_b64 s[0:1], exec
  129a0: v_cmpx_eq_u32_e32 -1, v19
  129a4: s_cbranch_execz 36                                   ; -> L_12a38
  129a8: v_cndmask_b32_e64 v20, v70, v65, s[22:23]
  129b0: v_cndmask_b32_e64 v21, v68, v63, s[22:23]
  129b8: v_cndmask_b32_e64 v22, v72, v67, s[22:23]
  129c0: v_cndmask_b32_e64 v20, v20, v69, s[24:25]
  129c8: v_cndmask_b32_e64 v21, v21, v66, s[24:25]
  129d0: v_cndmask_b32_e64 v19, v22, v71, s[24:25]
  129d8: v_sub_f32_e32 v23, v14, v20
  129dc: v_sub_f32_e32 v24, v13, v21
  129e0: v_sub_f32_e32 v22, v15, v19
  129e4: v_fmac_f32_e32 v20, 0.5, v23
  129e8: v_fmac_f32_e32 v21, 0.5, v24
  129ec: v_fmac_f32_e32 v19, 0.5, v22
  129f0: v_cndmask_b32_e64 v70, v70, v20, s[20:21]
  129f8: v_cndmask_b32_e64 v65, v65, v20, s[22:23]
  12a00: v_cndmask_b32_e64 v72, v72, v19, s[20:21]
  12a08: v_cndmask_b32_e64 v67, v67, v19, s[22:23]
  12a10: v_cndmask_b32_e64 v71, v71, v19, s[24:25]
  12a18: v_cndmask_b32_e64 v69, v69, v20, s[24:25]
  12a20: v_cndmask_b32_e64 v68, v68, v21, s[20:21]
  12a28: v_cndmask_b32_e64 v63, v63, v21, s[22:23]
  12a30: v_cndmask_b32_e64 v66, v66, v21, s[24:25]
L_12a38:
  12a38: s_mov_b64 exec, s[0:1]
  12a3c: s_add_i32 s28, s28, 1
  12a40: v_mov_b32_e32 v19, -1
  12a44: s_cmp_eq_u32 s28, 1
  12a48: s_mov_b64 s[26:27], exec
  12a4c: s_cselect_b64 s[20:21], exec, 0
  12a50: s_cmp_eq_u32 s28, 2
  12a54: s_cselect_b64 s[22:23], exec, 0
  12a58: s_cmp_eq_u32 s28, 3
  12a5c: v_cndmask_b32_e64 v20, v41, v46, s[22:23]
  12a64: s_cselect_b64 s[24:25], exec, 0
  12a68: v_cndmask_b32_e64 v20, v20, v47, s[24:25]
  12a70: v_cmpx_lt_f32_e32 -1.0, v20
  12a74: s_cbranch_execz 0x86                                 ; -> L_12c90
  12a78: v_cndmask_b32_e64 v19, v38, v45, s[22:23]
  12a80: v_cndmask_b32_e64 v20, v36, v43, s[22:23]
  12a88: v_cndmask_b32_e64 v19, v19, v44, s[24:25]
  12a90: v_cndmask_b32_e64 v20, v20, v42, s[24:25]
  12a98: image_load v[22:24], v[19:20], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  12aa0: v_mov_b32_e32 v19, -1
  12aa4: s_waitcnt vmcnt(0)
  12aa8: v_cmp_lg_f32_e32 vcc, 0, v23
  12aac: v_cmp_lg_f32_e64 s[0:1], 0, v22
  12ab4: v_cmp_lg_f32_e64 s[2:3], 0, v24
  12abc: s_or_b64 s[0:1], s[0:1], vcc
  12ac0: s_or_b64 s[0:1], s[2:3], s[0:1]
  12ac4: s_and_saveexec_b64 s[0:1], s[0:1]
  12ac8: s_cbranch_execz 0x71                                 ; -> L_12c90
  12acc: s_nop 0
  12ad0: s_buffer_load_dword s2, s[16:19], null
  12ad8: s_and_b64 vcc, exec, s[6:7]
  12adc: s_waitcnt lgkmcnt(0)
  12ae0: v_mul_legacy_f32_e32 v19, s2, v23
  12ae4: v_mul_legacy_f32_e32 v21, s2, v22
  12ae8: v_mul_legacy_f32_e32 v25, s2, v24
  12aec: v_mul_legacy_f32_e32 v23, 0x3f372474, v19            ; 0x3f372474=0.7154f
  12af4: v_fmac_f32_e32 v23, 0x3e59999a, v21                  ; 0x3e59999a=0.2125f
  12afc: v_fmac_f32_e32 v23, 0x3d93a92a, v25                  ; 0x3d93a92a=0.0721f
  12b04: v_fma_f32 v20, v23, v96, 1.0
  12b0c: v_rcp_f32_e32 v23, v20
  12b10: v_mul_legacy_f32_e32 v20, v19, v23
  12b14: v_mul_legacy_f32_e32 v21, v21, v23
  12b18: v_mul_legacy_f32_e32 v19, v25, v23
  12b1c: s_cbranch_vccnz 28                                   ; -> L_12b90
  12b20: v_add_f32_e32 v25, v24, v22
  12b24: v_sub_f32_e64 v22, v22, v24 div:2
  12b2c: v_mul_legacy_f32_e32 v21, 0x3e800000, v21            ; 0x3e800000=0.25f
  12b34: v_mul_legacy_f32_e32 v24, s2, v25
  12b38: v_mul_legacy_f32_e32 v22, s2, v22
  12b3c: v_mul_legacy_f32_e32 v25, 0.5, v20
  12b40: v_fma_f32 v20, v20, 0.5, -v21
  12b48: v_mul_legacy_f32_e32 v24, v23, v24
  12b4c: v_mul_legacy_f32_e32 v22, v22, v23
  12b50: v_fmac_f32_e32 v20, 0xbe800000, v19                  ; 0xbe800000=-0.25f
  12b58: v_fmac_f32_e32 v25, 0x3e800000, v24                  ; 0x3e800000=0.25f
  12b60: v_med3_f32 v19, v22, v17, v11
  12b68: v_med3_f32 v22, v20, v16, v12
  12b70: v_med3_f32 v21, v25, v18, v10
  12b78: v_add_f32_e32 v23, v19, v21
  12b7c: v_sub_f32_e32 v19, v21, v19
  12b80: v_add_f32_e32 v20, v22, v21
  12b84: v_sub_f32_e32 v21, v23, v22
  12b88: v_sub_f32_e32 v19, v19, v22
  12b8c: s_nop 0
L_12b90:
  12b90: v_cndmask_b32_e64 v22, v7, v8, s[22:23]
  12b98: s_mov_b64 s[2:3], exec
  12b9c: v_cndmask_b32_e64 v22, v22, v9, s[24:25]
  12ba4: v_cmpx_eq_u32_e32 0, v22
  12ba8: v_cndmask_b32_e64 v64, v64, v21, s[20:21]
  12bb0: v_cndmask_b32_e64 v67, v67, v21, s[22:23]
  12bb8: v_cndmask_b32_e64 v71, v71, v21, s[24:25]
  12bc0: v_cndmask_b32_e64 v62, v62, v20, s[20:21]
  12bc8: v_cndmask_b32_e64 v65, v65, v20, s[22:23]
  12bd0: v_cndmask_b32_e64 v69, v69, v20, s[24:25]
  12bd8: v_cndmask_b32_e64 v60, v60, v19, s[20:21]
  12be0: v_cndmask_b32_e64 v63, v63, v19, s[22:23]
  12be8: v_cndmask_b32_e64 v66, v66, v19, s[24:25]
  12bf0: s_andn2_b64 exec, s[2:3], exec
  12bf4: s_cbranch_execz 36                                   ; -> L_12c88
  12bf8: v_cndmask_b32_e64 v22, v64, v67, s[22:23]
  12c00: v_cndmask_b32_e64 v23, v62, v65, s[22:23]
  12c08: v_cndmask_b32_e64 v24, v60, v63, s[22:23]
  12c10: v_cndmask_b32_e64 v22, v22, v71, s[24:25]
  12c18: v_cndmask_b32_e64 v23, v23, v69, s[24:25]
  12c20: v_cndmask_b32_e64 v24, v24, v66, s[24:25]
  12c28: v_sub_f32_e32 v21, v21, v22
  12c2c: v_sub_f32_e32 v20, v20, v23
  12c30: v_sub_f32_e32 v19, v19, v24
  12c34: v_fmac_f32_e32 v22, 0.5, v21
  12c38: v_fmac_f32_e32 v23, 0.5, v20
  12c3c: v_fmac_f32_e32 v24, 0.5, v19
  12c40: v_cndmask_b32_e64 v64, v64, v22, s[20:21]
  12c48: v_cndmask_b32_e64 v67, v67, v22, s[22:23]
  12c50: v_cndmask_b32_e64 v71, v71, v22, s[24:25]
  12c58: v_cndmask_b32_e64 v62, v62, v23, s[20:21]
  12c60: v_cndmask_b32_e64 v65, v65, v23, s[22:23]
  12c68: v_cndmask_b32_e64 v69, v69, v23, s[24:25]
  12c70: v_cndmask_b32_e64 v60, v60, v24, s[20:21]
  12c78: v_cndmask_b32_e64 v63, v63, v24, s[22:23]
  12c80: v_cndmask_b32_e64 v66, v66, v24, s[24:25]
L_12c88:
  12c88: s_mov_b64 exec, s[2:3]
  12c8c: v_mov_b32_e32 v19, 0
L_12c90:
  12c90: s_mov_b64 exec, s[26:27]
  12c94: s_mov_b64 s[0:1], exec
  12c98: v_cmpx_eq_u32_e32 -1, v19
  12c9c: s_cbranch_execz 36                                   ; -> L_12d30
  12ca0: v_cndmask_b32_e64 v20, v62, v65, s[22:23]
  12ca8: v_cndmask_b32_e64 v21, v60, v63, s[22:23]
  12cb0: v_cndmask_b32_e64 v22, v64, v67, s[22:23]
  12cb8: v_cndmask_b32_e64 v20, v20, v69, s[24:25]
  12cc0: v_cndmask_b32_e64 v21, v21, v66, s[24:25]
  12cc8: v_cndmask_b32_e64 v19, v22, v71, s[24:25]
  12cd0: v_sub_f32_e32 v23, v14, v20
  12cd4: v_sub_f32_e32 v24, v13, v21
  12cd8: v_sub_f32_e32 v22, v15, v19
  12cdc: v_fmac_f32_e32 v20, 0.5, v23
  12ce0: v_fmac_f32_e32 v21, 0.5, v24
  12ce4: v_fmac_f32_e32 v19, 0.5, v22
  12ce8: v_cndmask_b32_e64 v62, v62, v20, s[20:21]
  12cf0: v_cndmask_b32_e64 v65, v65, v20, s[22:23]
  12cf8: v_cndmask_b32_e64 v64, v64, v19, s[20:21]
  12d00: v_cndmask_b32_e64 v67, v67, v19, s[22:23]
  12d08: v_cndmask_b32_e64 v71, v71, v19, s[24:25]
  12d10: v_cndmask_b32_e64 v69, v69, v20, s[24:25]
  12d18: v_cndmask_b32_e64 v60, v60, v21, s[20:21]
  12d20: v_cndmask_b32_e64 v63, v63, v21, s[22:23]
  12d28: v_cndmask_b32_e64 v66, v66, v21, s[24:25]
L_12d30:
  12d30: s_mov_b64 exec, s[0:1]
  12d34: s_add_i32 s28, s28, 1
  12d38: s_cmp_eq_u32 s28, 4
  12d3c: s_cbranch_scc0 -382                                  ; -> L_12748
L_12d40:
  12d40: v_mul_legacy_f32_e32 v6, 0x3f372474, v70             ; 0x3f372474=0.7154f
  12d48: v_mul_legacy_f32_e32 v7, 0x3f372474, v62             ; 0x3f372474=0.7154f
  12d50: v_mul_legacy_f32_e32 v10, 0x3f372474, v65            ; 0x3f372474=0.7154f
  12d58: s_load_dwordx4 s[4:7], s[4:5], 0x1020
  12d60: v_mul_legacy_f32_e32 v9, 0x3f372474, v69             ; 0x3f372474=0.7154f
  12d68: v_fmac_f32_e32 v6, 0x3e59999a, v72                   ; 0x3e59999a=0.2125f
  12d70: v_fmac_f32_e32 v7, 0x3e59999a, v64                   ; 0x3e59999a=0.2125f
  12d78: v_fmac_f32_e32 v10, 0x3e59999a, v67                  ; 0x3e59999a=0.2125f
  12d80: s_buffer_load_dword s2, s[48:51], 4
  12d88: v_fmac_f32_e32 v9, 0x3e59999a, v71                   ; 0x3e59999a=0.2125f
  12d90: v_fmac_f32_e32 v6, 0x3d93a92a, v68                   ; 0x3d93a92a=0.0721f
  12d98: v_fmac_f32_e32 v7, 0x3d93a92a, v60                   ; 0x3d93a92a=0.0721f
  12da0: v_fmac_f32_e32 v10, 0x3d93a92a, v63                  ; 0x3d93a92a=0.0721f
  12da8: v_cmp_eq_u32_e64 s[0:1], 0, v5
  12db0: v_fmac_f32_e32 v9, 0x3d93a92a, v66                   ; 0x3d93a92a=0.0721f
  12db8: v_fma_f32 v6, -v6, v96, 1.0
  12dc0: v_fma_f32 v7, -v7, v96, 1.0
  12dc8: v_fma_f32 v8, -v10, v96, 1.0
  12dd0: v_cmp_eq_u32_e32 vcc, 0, v4
  12dd4: v_fma_f32 v9, -v9, v96, 1.0
  12ddc: v_rcp_f32_e32 v11, v6
  12de0: s_waitcnt lgkmcnt(0)
  12de4: s_buffer_load_dword s3, s[4:7], 0x2a0
  12dec: v_rcp_f32_e32 v18, v8
  12df0: v_mul_legacy_f32_e32 v6, v11, v68
  12df4: v_rcp_f32_e32 v7, v7
  12df8: v_mul_legacy_f32_e32 v8, v11, v72
  12dfc: v_mul_legacy_f32_e32 v6, s2, v6
  12e00: v_rcp_f32_e32 v4, v9
  12e04: v_mul_legacy_f32_e32 v9, v11, v70
  12e08: v_mul_legacy_f32_e32 v8, s2, v8
  12e0c: v_mul_legacy_f32_e32 v12, v18, v67
  12e10: v_cndmask_b32_e64 v15, v6, 0, s[0:1]
  12e18: v_mul_legacy_f32_e32 v10, v7, v64
  12e1c: v_mul_legacy_f32_e32 v11, v7, v62
  12e20: v_mul_legacy_f32_e32 v7, v7, v60
  12e24: v_mul_legacy_f32_e32 v9, s2, v9
  12e28: v_mul_legacy_f32_e32 v6, v18, v65
  12e2c: v_mul_legacy_f32_e32 v10, s2, v10
  12e30: v_mul_legacy_f32_e32 v11, s2, v11
  12e34: v_mul_legacy_f32_e32 v5, v18, v63
  12e38: v_cndmask_b32_e64 v13, v8, 0, s[0:1]
  12e40: v_cndmask_b32_e64 v14, v9, 0, s[0:1]
  12e48: v_cmp_eq_u32_e64 s[0:1], 0, v3
  12e50: v_mul_legacy_f32_e32 v3, s2, v6
  12e54: v_mul_legacy_f32_e32 v6, v4, v71
  12e58: v_mul_legacy_f32_e32 v9, v4, v69
  12e5c: v_mul_legacy_f32_e32 v4, v4, v66
  12e60: v_mul_legacy_f32_e32 v7, s2, v7
  12e64: v_mul_legacy_f32_e32 v8, s2, v12
  12e68: v_cndmask_b32_e64 v10, v10, 0, vcc
  12e70: v_cndmask_b32_e64 v11, v11, 0, vcc
  12e78: v_mul_legacy_f32_e32 v5, s2, v5
  12e7c: v_cndmask_b32_e64 v12, v7, 0, vcc
  12e84: v_cndmask_b32_e64 v7, v8, 0, s[0:1]
  12e8c: v_cndmask_b32_e64 v8, v3, 0, s[0:1]
  12e94: v_mul_legacy_f32_e32 v3, s2, v9
  12e98: v_cmp_eq_u32_e32 vcc, 0, v2
  12e9c: v_mul_legacy_f32_e32 v4, s2, v4
  12ea0: v_mul_legacy_f32_e32 v6, s2, v6
  12ea4: s_waitcnt lgkmcnt(0)
  12ea8: s_cmp_eq_u32 s3, 0
  12eac: v_cndmask_b32_e64 v9, v5, 0, s[0:1]
  12eb4: v_cndmask_b32_e64 v3, v3, 0, vcc
  12ebc: v_cndmask_b32_e64 v4, v4, 0, vcc
  12ec4: v_cndmask_b32_e64 v2, v6, 0, vcc
  12ecc: s_cselect_b64 s[8:9], exec, 0
  12ed0: s_and_b64 vcc, exec, s[8:9]
  12ed4: s_cbranch_vccnz 36                                   ; -> L_12f68
  12ed8: v_med3_f32 v5, v13, 0, 0x477f8000                    ; 0x477f8000=65408f
  12ee4: v_med3_f32 v6, v14, 0, 0x477f8000                    ; 0x477f8000=65408f
  12ef0: v_med3_f32 v13, v15, 0, 0x477f8000                   ; 0x477f8000=65408f
  12efc: s_load_dwordx8 s[0:7], s[72:73], 0x240
  12f04: v_max3_f32 v14, 0x37800000, v5, v6                   ; 0x37800000=1.525879e-05f
  12f10: v_max_f32_e32 v14, v14, v13
  12f14: v_add_nc_u32_e32 v14, 0x7804000, v14
  12f1c: v_and_b32_e32 v19, 0x7f800000, v14
  12f24: v_add_f32_e32 v6, v19, v6
  12f28: v_add_f32_e32 v13, v19, v13
  12f2c: v_lshl_add_u32 v15, v19, 4, 0x10000000               ; 0x10000000=f16(0,0.00048828)
  12f38: v_add_f32_e32 v5, v19, v5
  12f3c: v_lshlrev_b32_e32 v6, 9, v6
  12f40: v_lshl_or_b32 v13, v13, 18, v15
  12f48: v_and_b32_e32 v15, 0x1ff, v5
  12f50: v_or3_b32 v13, v13, v6, v15
  12f58: v_mov_b32_e32 v14, v13
  12f5c: v_mov_b32_e32 v15, v13
  12f60: v_mov_b32_e32 v16, v13
  12f64: s_branch 4                                           ; -> L_12f78
L_12f68:
  12f68: s_load_dwordx8 s[0:7], s[72:73], 0x200
  12f70: v_mov_b32_e32 v16, 0
  12f74: s_nop 0
L_12f78:
  12f78: v_add_nc_u32_e32 v6, 1, v0
  12f7c: s_and_b64 vcc, exec, s[8:9]
  12f80: s_waitcnt lgkmcnt(0)
  12f84: image_store v[13:16], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  12f8c: s_cbranch_vccnz 36                                   ; -> L_13020
  12f90: v_med3_f32 v5, v10, 0, 0x477f8000                    ; 0x477f8000=65408f
  12f9c: v_med3_f32 v10, v11, 0, 0x477f8000                   ; 0x477f8000=65408f
  12fa8: v_med3_f32 v11, v12, 0, 0x477f8000                   ; 0x477f8000=65408f
  12fb4: s_load_dwordx8 s[0:7], s[72:73], 0x240
  12fbc: v_max3_f32 v12, 0x37800000, v5, v10                  ; 0x37800000=1.525879e-05f
  12fc8: v_max_f32_e32 v12, v12, v11
  12fcc: v_add_nc_u32_e32 v12, 0x7804000, v12
  12fd4: v_and_b32_e32 v12, 0x7f800000, v12
  12fdc: v_add_f32_e32 v10, v12, v10
  12fe0: v_add_f32_e32 v5, v12, v5
  12fe4: v_add_f32_e32 v11, v12, v11
  12fe8: v_lshl_add_u32 v13, v12, 4, 0x10000000               ; 0x10000000=f16(0,0.00048828)
  12ff4: v_lshlrev_b32_e32 v10, 9, v10
  12ff8: v_and_b32_e32 v5, 0x1ff, v5
  13000: v_lshl_or_b32 v11, v11, 18, v13
  13008: v_or3_b32 v10, v11, v10, v5
  13010: v_mov_b32_e32 v11, v10
  13014: v_mov_b32_e32 v12, v10
  13018: v_mov_b32_e32 v13, v10
  1301c: s_branch 4                                           ; -> L_13030
L_13020:
  13020: v_nop
  13024: s_load_dwordx8 s[0:7], s[72:73], 0x200
  1302c: v_mov_b32_e32 v13, 0
L_13030:
  13030: s_waitcnt lgkmcnt(0)
  13034: image_store v[10:13], [v6,v1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  13040: v_add_nc_u32_e32 v1, 1, v1
  13044: s_and_b64 vcc, exec, s[8:9]
  13048: s_cbranch_vccnz 36                                   ; -> L_130dc
  1304c: v_med3_f32 v5, v7, 0, 0x477f8000                     ; 0x477f8000=65408f
  13058: v_med3_f32 v7, v8, 0, 0x477f8000                     ; 0x477f8000=65408f
  13064: v_med3_f32 v8, v9, 0, 0x477f8000                     ; 0x477f8000=65408f
  13070: s_load_dwordx8 s[0:7], s[72:73], 0x240
  13078: v_max3_f32 v9, 0x37800000, v5, v7                    ; 0x37800000=1.525879e-05f
  13084: v_max_f32_e32 v9, v9, v8
  13088: v_add_nc_u32_e32 v9, 0x7804000, v9
  13090: v_and_b32_e32 v14, 0x7f800000, v9
  13098: v_add_f32_e32 v7, v14, v7
  1309c: v_add_f32_e32 v5, v14, v5
  130a0: v_add_f32_e32 v8, v14, v8
  130a4: v_lshl_add_u32 v10, v14, 4, 0x10000000               ; 0x10000000=f16(0,0.00048828)
  130b0: v_lshlrev_b32_e32 v7, 9, v7
  130b4: v_and_b32_e32 v5, 0x1ff, v5
  130bc: v_lshl_or_b32 v8, v8, 18, v10
  130c4: v_or3_b32 v7, v8, v7, v5
  130cc: v_mov_b32_e32 v8, v7
  130d0: v_mov_b32_e32 v9, v7
  130d4: v_mov_b32_e32 v10, v7
  130d8: s_branch 3                                           ; -> L_130e8
L_130dc:
  130dc: s_load_dwordx8 s[0:7], s[72:73], 0x200
  130e4: v_mov_b32_e32 v10, 0
L_130e8:
  130e8: s_and_b64 vcc, exec, s[8:9]
  130ec: s_waitcnt lgkmcnt(0)
  130f0: image_store v[7:10], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  130f8: s_cbranch_vccnz 40                                   ; -> L_1319c
  130fc: v_med3_f32 v0, v2, 0, 0x477f8000                     ; 0x477f8000=65408f
  13108: v_med3_f32 v2, v3, 0, 0x477f8000                     ; 0x477f8000=65408f
  13114: v_med3_f32 v3, v4, 0, 0x477f8000                     ; 0x477f8000=65408f
  13120: s_load_dwordx8 s[0:7], s[72:73], 0x240
  13128: v_max3_f32 v4, 0x37800000, v0, v2                    ; 0x37800000=1.525879e-05f
  13134: v_max_f32_e32 v4, v4, v3
  13138: v_add_nc_u32_e32 v4, 0x7804000, v4
  13140: v_and_b32_e32 v9, 0x7f800000, v4
  13148: v_add_f32_e32 v2, v9, v2
  1314c: v_add_f32_e32 v0, v9, v0
  13150: v_add_f32_e32 v3, v9, v3
  13154: v_lshl_add_u32 v5, v9, 4, 0x10000000                 ; 0x10000000=f16(0,0.00048828)
  13160: v_lshlrev_b32_e32 v2, 9, v2
  13164: v_and_b32_e32 v0, 0x1ff, v0
  1316c: v_lshl_or_b32 v3, v3, 18, v5
  13174: v_or3_b32 v2, v3, v2, v0
  1317c: v_mov_b32_e32 v3, v2
  13180: v_mov_b32_e32 v4, v2
  13184: v_mov_b32_e32 v5, v2
  13188: s_waitcnt lgkmcnt(0)
  1318c: image_store v[2:5], [v6,v1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  13198: s_endpgm
L_1319c:
  1319c: v_nop
  131a0: s_load_dwordx8 s[0:7], s[72:73], 0x200
  131a8: v_mov_b32_e32 v5, 0
  131ac: s_waitcnt lgkmcnt(0)
  131b0: image_store v[2:5], [v6,v1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  131bc: s_endpgm
  131c0: s_endpgm

; === EMBEDDED CONSTANT POOL (64 bytes / 16 dwords) ===
;   +0000: 0x00000000 0x00000000 0x00000001 0x00000000  | f32:          0          0 1.4013e-45          0
;   +0010: 0x00000000 0x00000001 0x00000001 0x00000001  | f32:          0 1.4013e-45 1.4013e-45 1.4013e-45
;   +0020: 0xffffffff 0x00000000 0x00000001 0x00000001  | f32: NaN/Inf          0 1.4013e-45 1.4013e-45
;   +0030: 0xffffffff 0x00000001 0x00000000 0xffffffff  | f32: NaN/Inf 1.4013e-45          0 NaN/Inf
