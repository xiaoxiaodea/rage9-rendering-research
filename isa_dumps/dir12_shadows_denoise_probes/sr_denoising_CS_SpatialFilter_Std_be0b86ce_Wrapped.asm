; ============================================================================
; SHADER: sr_denoising:CS_SpatialFilter_Std_be0b86ce_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x1630 (5320B, header) | INSNS: 1018 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (18 entries):
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 90 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2b0 (688) reg= 65 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2f0 (752) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x328 (808) reg= 60 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x408 (1032) reg= 17 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=409 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=388 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=394 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=330 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=242 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=410 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=331 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=387 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 31 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg= 32 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=23 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=23 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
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
;   slot= 1 type=table          sgpr=s5..s5 base_reg=409 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=388 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=394 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=330 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=242 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=410 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=331 tbl_off=0x038
;   slot= 2 type=constants      sgpr=s6..s9 base_reg=500 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s64, s5
  0008: s_mov_b32 s5, 0
  000c: s_mov_b32 s65, 0
  0010: s_load_dwordx4 s[40:43], s[4:5], 0x1020
  0018: s_load_dwordx4 s[0:3], s[64:65], null
  0020: s_waitcnt lgkmcnt(0)
  0024: s_buffer_load_dwordx4 s[56:59], s[40:43], null
  002c: s_buffer_load_dwordx2 s[68:69], s[40:43], 48
  0034: s_waitcnt lgkmcnt(0)
  0038: v_cmp_lt_f32_e64 s[6:7], s56, s68
  0040: v_cndmask_b32_e64 v2, 2, 1, s[6:7]
  0048: v_readfirstlane_b32 s6, v2
  004c: s_mul_i32 s7, s6, s6
  0050: v_cvt_f32_u32_e32 v2, s7
  0054: s_sub_i32 s9, 0, s7
  0058: v_rcp_iflag_f32_e32 v2, v2
  005c: v_mul_legacy_f32_e32 v2, 0x4f7ffffe, v2
  0064: v_cvt_u32_f32_e32 v2, v2
  0068: v_readfirstlane_b32 s8, v2
  006c: s_mul_i32 s9, s9, s8
  0070: s_mul_hi_u32 s9, s8, s9
  0074: s_add_i32 s8, s8, s9
  0078: s_mul_hi_u32 s9, s10, s8
  007c: s_mul_i32 s8, s9, s7
  0080: s_sub_i32 s8, s10, s8
  0084: s_add_i32 s10, s9, 1
  0088: s_cmp_le_u32 s7, s8
  008c: s_cselect_b32 s9, s10, s9
  0090: s_sub_i32 s10, s8, s7
  0094: s_cmp_le_u32 s7, s8
  0098: s_cselect_b32 s8, s10, s8
  009c: s_add_i32 s10, s9, 1
  00a0: s_cmp_le_u32 s7, s8
  00a4: s_cselect_b32 s9, s10, s9
  00a8: v_mov_b32_e32 v2, s9
  00ac: buffer_load_format_x v2, v2, s[0:3], 0 idxen
  00b4: s_waitcnt vmcnt(0)
  00b8: v_readfirstlane_b32 s0, v2
  00bc: s_and_b32 s3, s0, 0xffff
  00c4: s_lshr_b32 s2, s0, 16
  00c8: v_cmp_nlt_f32_e64 s[0:1], s56, s68
  00d0: v_cndmask_b32_e64 v3, 0, 1, s[0:1]
  00d8: s_sub_i32 s0, s8, s7
  00dc: s_cmp_le_u32 s7, s8
  00e0: s_cselect_b32 s0, s0, s8
  00e4: s_add_i32 s6, s6, -1
  00e8: v_lshrrev_b32_e64 v3, v3, s0
  00f0: s_and_b32 s1, s0, s6
  00f4: s_lshl_b32 s1, s1, 3
  00f8: v_lshlrev_b32_e32 v3, 3, v3
  00fc: s_add_i32 s1, s1, s3
  0100: v_add_nc_u32_e32 v0, s1, v0
  0104: v_add_nc_u32_e32 v3, s2, v3
  0108: v_cvt_f32_u32_e32 v2, v0
  010c: v_add_nc_u32_e32 v1, v3, v1
  0110: v_cmp_le_f32_e32 vcc, s56, v2
  0114: v_cvt_f32_u32_e32 v3, v1
  0118: v_cmp_le_f32_e64 s[0:1], s57, v3
  0120: s_or_b64 s[0:1], vcc, s[0:1]
  0124: s_xor_b64 s[0:1], s[0:1], -1
  0128: s_and_saveexec_b64 s[0:1], s[0:1]
  012c: s_cbranch_execz 85                                   ; -> L_0284
  0130: s_load_dwordx8 s[8:15], s[64:65], 0xa0
  0138: v_cmp_eq_f32_e64 s[0:1], s56, s68
  0140: v_mov_b32_e32 v35, v1
  0144: v_mov_b32_e32 v33, v0
  0148: v_mov_b32_e32 v10, v2
  014c: v_mov_b32_e32 v9, v3
  0150: s_and_b64 vcc, exec, s[0:1]
  0154: s_cbranch_vccnz 51                                   ; -> L_0224
  0158: v_mul_f32_e64 v4, s69, s59
  0160: v_mul_f32_e64 v5, s58, s68
  0168: s_mov_b32 s2, 0x19660d
  0170: s_buffer_load_dwordx2 s[0:1], s[40:43], 0x200
  0178: v_rndne_f32_e32 v4, v4
  017c: v_rndne_f32_e32 v5, v5
  0180: v_cvt_u32_f32_e32 v4, v4
  0184: v_cvt_u32_f32_e32 v5, v5
  0188: v_mul_lo_u32 v4, v4, v1
  0190: v_mul_lo_u32 v5, v5, v0
  0198: v_mul_lo_u32 v6, v4, s2
  01a0: v_add_nc_u32_e32 v6, 0x3c6ef35f, v6                  ; 0x3c6ef35f=0.01458439f
  01a8: v_add_nc_u32_e32 v7, v6, v5
  01ac: v_mul_lo_u32 v7, v7, s2
  01b4: v_add_nc_u32_e32 v7, 0x3c6ef35f, v7                  ; 0x3c6ef35f=0.01458439f
  01bc: v_mul_lo_u32 v8, v7, s2
  01c4: v_lshrrev_b32_e32 v9, 16, v7
  01c8: v_add_nc_u32_e32 v6, v8, v6
  01cc: v_xor_b32_sdwa v6, v6, v6 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  01d4: v_mul_lo_u32 v8, v6, s2
  01dc: v_xad_u32 v7, v9, v7, v8
  01e4: v_mul_lo_u32 v8, v7, s2
  01ec: v_add_nc_u32_e32 v6, v8, v6
  01f0: v_lshrrev_b32_e32 v8, 16, v7
  01f4: v_lshrrev_b32_e32 v9, 16, v6
  01f8: s_waitcnt lgkmcnt(0)
  01fc: v_xad_u32 v7, v8, v7, s0
  0204: v_xad_u32 v6, v9, v6, s1
  020c: v_and_b32_e32 v7, 1, v7
  0210: v_and_b32_e32 v6, 1, v6
  0214: v_add_nc_u32_e32 v33, v7, v5
  0218: v_add_nc_u32_e32 v35, v6, v4
  021c: v_cvt_f32_u32_e32 v10, v33
  0220: v_cvt_f32_u32_e32 v9, v35
L_0224:
  0224: v_add_f32_e32 v7, 0.5, v2
  0228: v_add_f32_e32 v8, 0.5, v3
  022c: s_movk_i32 s0, 0x92
  0230: s_mov_b32 s1, 0xc00000
  0238: s_brev_b32 s2, 40
  023c: v_mul_f32_e32 v2, s58, v7
  0240: v_mul_f32_e32 v3, s59, v8
  0244: s_mov_b32 s3, 0
  0248: s_waitcnt lgkmcnt(0)
  024c: image_gather4_lz v[2:5], v[2:3], s[8:15], s[0:3] dmask:0x2 dim:SQ_RSRC_IMG_2D
  0254: s_waitcnt vmcnt(0)
  0258: v_or_b32_e32 v6, v2, v3
  025c: v_or3_b32 v6, v6, v4, v5
  0264: v_cmpx_ne_u32_e32 0, v6
  0268: v_and_b32_e32 v6, 4, v3
  026c: v_and_b32_e32 v11, v6, v2
  0270: v_and_b32_e32 v11, v11, v4
  0274: v_and_b32_e32 v11, v11, v5
  0278: v_cmpx_eq_u32_e32 0, v11
  027c: s_cbranch_execz 1                                    ; -> L_0284
  0280: s_branch 1                                           ; -> L_0288
L_0284:
  0284: s_endpgm
L_0288:
  0288: s_load_dwordx4 s[0:3], s[64:65], 32
  0290: s_load_dwordx8 s[8:15], s[64:65], 0xc0
  0298: v_add_f32_e32 v9, 0.5, v9
  029c: s_buffer_load_dwordx8 s[72:79], s[40:43], 0x180
  02a4: v_add_f32_e32 v10, 0.5, v10
  02a8: s_waitcnt lgkmcnt(0)
  02ac: s_buffer_load_dwordx4 s[60:63], s[0:3], 40
  02b4: image_load v[28:31], [v33,v35], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  02c0: s_buffer_load_dwordx2 s[66:67], s[0:3], 76
  02c8: s_buffer_load_dwordx8 s[24:31], s[0:3], 8
  02d0: s_cmp_eq_u32 s74, 0
  02d4: s_waitcnt vmcnt(0)
  02d8: v_mul_legacy_f32_e32 v11, 0x437f0000, v28            ; 0x437f0000=255f
  02e0: v_mul_legacy_f32_e32 v12, 0x437f0000, v29            ; 0x437f0000=255f
  02e8: v_mul_legacy_f32_e32 v13, 0x437f0000, v30            ; 0x437f0000=255f
  02f0: v_cvt_u32_f32_e32 v11, v11
  02f4: v_cvt_u32_f32_e32 v12, v12
  02f8: v_lshl_or_b32 v11, v12, 8, v11
  0300: v_cvt_u32_f32_e32 v12, v13
  0304: v_lshl_or_b32 v12, v12, 16, v11
  030c: v_and_b32_e32 v11, 0xfff, v11
  0314: v_bfe_u32 v12, v12, 12, 12
  031c: v_cvt_f32_u32_e32 v11, v11
  0320: v_cvt_f32_u32_e32 v12, v12
  0324: v_fma_f32 v11, 0x3a000801, v11, -1.0                 ; 0x3a000801=0.0004884005f
  0330: v_fma_f32 v12, 0x3a000801, v12, -1.0                 ; 0x3a000801=0.0004884005f
  033c: v_sub_f32_e64 v13, 1.0, |v11|
  0344: v_cmp_le_f32_e32 vcc, 0, v12
  0348: v_sub_f32_e64 v18, v13, |v12|
  0350: v_max_f32_e64 v13, -v18, -v18 clamp
  0358: v_cndmask_b32_e64 v14, v13, -v13, vcc
  0360: v_cmp_le_f32_e32 vcc, 0, v11
  0364: v_add_f32_e32 v14, v14, v12
  0368: v_cndmask_b32_e64 v13, v13, -v13, vcc
  0370: v_add_f32_e32 v12, v9, v9
  0374: v_add_f32_e32 v17, v13, v11
  0378: v_mul_legacy_f32_e32 v11, v14, v14
  037c: s_waitcnt lgkmcnt(0)
  0380: v_fma_f32 v12, -v12, s67, 1.0
  0388: v_add_f32_e32 v13, v10, v10
  038c: v_fmac_f32_e32 v11, v17, v17
  0390: v_fma_f32 v22, s27, v12, s28
  0398: v_fma_f32 v21, s30, v12, s31
  03a0: v_fma_f32 v20, s61, v12, s62
  03a8: v_mul_legacy_f32_e32 v12, v31, v31
  03ac: v_fmac_f32_e32 v11, v18, v18
  03b0: v_rsq_f32_e32 v16, v11
  03b4: v_fma_f32 v11, v13, s66, -1.0
  03bc: v_fmac_f32_e32 v20, s60, v11
  03c0: v_fmac_f32_e32 v21, s29, v11
  03c4: v_fmac_f32_e32 v22, s26, v11
  03c8: v_max_f32_e32 v11, 0x3a83126f, v12                   ; 0x3a83126f=0.001f
  03d0: v_mul_legacy_f32_e32 v13, v14, v16
  03d4: v_mul_legacy_f32_e32 v12, v16, v18
  03d8: v_mul_legacy_f32_e32 v14, v17, v16
  03dc: s_cbranch_scc1 10                                    ; -> L_0408
  03e0: s_load_dwordx8 s[8:15], s[4:5], 0xca0
  03e8: s_waitcnt lgkmcnt(0)
  03ec: image_load v17, [v33,v35], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  03f8: s_waitcnt vmcnt(0)
  03fc: v_and_b32_e32 v17, 0x7fffffff, v17
  0404: s_branch 6                                           ; -> L_0420
L_0408:
  0408: s_load_dwordx8 s[8:15], s[4:5], 0xbc0
  0410: s_waitcnt lgkmcnt(0)
  0414: image_load v17, [v33,v35], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
L_0420:
  0420: v_cmp_le_f32_e32 vcc, 0, v12
  0424: s_buffer_load_dword s0, s[40:43], 0x19c
  042c: v_mov_b32_e32 v24, 0
  0430: v_mov_b32_e32 v25, 1.0
  0434: v_cndmask_b32_e64 v19, -1.0, 1.0, vcc
  043c: v_mov_b32_e32 v27, v24
  0440: v_mov_b32_e32 v26, v25
  0444: v_fma_f32 v15, v16, v18, v19
  044c: v_mul_legacy_f32_e32 v18, v21, v21
  0450: v_add_f32_e64 v16, s25, 1.0
  0458: v_rcp_f32_e32 v23, v15
  045c: v_fmac_f32_e32 v18, v22, v22
  0460: s_waitcnt vmcnt(0)
  0464: v_sub_f32_e32 v15, v16, v17
  0468: v_fmac_f32_e32 v18, v20, v20
  046c: v_rcp_f32_e32 v16, v15
  0470: v_mul_legacy_f32_e32 v15, v14, v19
  0474: s_waitcnt lgkmcnt(0)
  0478: s_and_b32 s0, s0, 1
  047c: v_mul_legacy_f32_e32 v17, v13, v23
  0480: s_cmp_eq_u32 s0, 0
  0484: v_rsq_f32_e32 v28, v18
  0488: v_mul_legacy_f32_e32 v18, v14, v23
  048c: v_mul_legacy_f32_e32 v39, s24, v16
  0490: v_mul_legacy_f32_e32 v16, v17, v14
  0494: v_fma_f32 v17, v17, v13, -v19
  049c: v_fma_f32 v18, v18, v15, -1.0
  04a4: v_mul_legacy_f32_e64 v32, v20, -v28
  04ac: v_mul_legacy_f32_e64 v36, v21, -v28
  04b4: v_mul_legacy_f32_e64 v23, v22, -v28
  04bc: v_mul_legacy_f32_e32 v19, v16, v19
  04c0: v_mul_legacy_f32_e32 v20, v39, v20
  04c4: v_mul_legacy_f32_e32 v21, v39, v21
  04c8: v_mul_legacy_f32_e32 v22, v39, v22
  04cc: s_cbranch_scc1 68                                    ; -> L_05e0
  04d0: s_load_dwordx4 s[0:3], s[64:65], 0x160
  04d8: v_add_f32_e32 v24, v22, v18
  04dc: v_add_f32_e32 v25, v22, v16
  04e0: v_add_f32_e32 v26, v21, v19
  04e4: v_add_f32_e32 v28, v21, v17
  04e8: v_add_f32_e32 v30, v20, v15
  04ec: v_add_f32_e32 v34, v20, v13
  04f0: s_waitcnt lgkmcnt(0)
  04f4: s_buffer_load_dwordx16 s[8:23], s[0:3], 0x160
  04fc: s_waitcnt lgkmcnt(0)
  0500: v_mul_legacy_f32_e32 v27, s11, v24
  0504: v_mul_legacy_f32_e32 v29, s11, v25
  0508: v_mul_legacy_f32_e32 v37, s8, v24
  050c: v_mul_legacy_f32_e32 v38, s8, v25
  0510: v_mul_legacy_f32_e32 v24, s9, v24
  0514: v_fmac_f32_e32 v27, s15, v26
  0518: v_fmac_f32_e32 v29, s15, v28
  051c: v_mul_legacy_f32_e32 v25, s9, v25
  0520: v_fmac_f32_e32 v37, s12, v26
  0524: v_fmac_f32_e32 v24, s13, v26
  0528: v_fmac_f32_e32 v27, s19, v30
  052c: v_fmac_f32_e32 v29, s19, v34
  0530: v_fmac_f32_e32 v25, s13, v28
  0534: v_fmac_f32_e32 v38, s12, v28
  0538: v_fmac_f32_e32 v24, s17, v30
  053c: v_add_f32_e32 v26, s23, v27
  0540: v_add_f32_e32 v27, s23, v29
  0544: v_fmac_f32_e32 v25, s17, v34
  0548: v_fmac_f32_e32 v37, s16, v30
  054c: v_fmac_f32_e32 v38, s16, v34
  0550: v_rcp_f32_e32 v26, v26
  0554: v_add_f32_e32 v24, s21, v24
  0558: v_add_f32_e32 v25, s21, v25
  055c: v_add_f32_e32 v28, s20, v37
  0560: v_add_f32_e32 v29, s20, v38
  0564: v_rcp_f32_e32 v27, v27
  0568: v_mul_legacy_f32_e32 v24, v24, v26
  056c: v_mul_legacy_f32_e32 v26, v28, v26
  0570: v_mul_legacy_f32_e32 v25, v25, v27
  0574: v_fma_f32 v24, v24, -0.5, 0.5
  057c: v_mul_legacy_f32_e32 v27, v29, v27
  0580: v_fma_f32 v26, v26, 0.5, 0.5
  0588: v_fma_f32 v25, v25, -0.5, 0.5
  0590: v_fma_f32 v24, v24, s69, -v9
  0598: v_fma_f32 v27, v27, 0.5, 0.5
  05a0: v_fma_f32 v9, v25, s69, -v9
  05a8: v_fma_f32 v25, s68, v26, -v10
  05b0: v_mul_legacy_f32_e32 v26, v24, v24
  05b4: v_fma_f32 v10, s68, v27, -v10
  05bc: v_mul_legacy_f32_e32 v27, v9, v9
  05c0: v_fmac_f32_e32 v26, v25, v25
  05c4: v_fmac_f32_e32 v27, v10, v10
  05c8: v_rsq_f32_e32 v28, v26
  05cc: v_rsq_f32_e32 v29, v27
  05d0: v_mul_legacy_f32_e32 v26, v28, v25
  05d4: v_mul_legacy_f32_e32 v27, v28, v24
  05d8: v_mul_legacy_f32_e32 v24, v29, v10
  05dc: v_mul_legacy_f32_e32 v25, v29, v9
L_05e0:
  05e0: s_buffer_load_dwordx4 s[0:3], s[40:43], 0x74
  05e8: s_waitcnt lgkmcnt(0)
  05ec: s_buffer_load_dword s3, s[40:43], 0x1f8
  05f4: s_load_dwordx4 s[20:23], s[4:5], 0x2c0
  05fc: s_load_dwordx8 s[12:19], s[4:5], 0xac0
  0604: s_load_dwordx8 s[4:11], s[64:65], 0x80
  060c: v_mov_b32_e32 v34, 0
  0610: v_cvt_i32_f32_e32 v9, v7
  0614: v_cvt_i32_f32_e32 v10, v8
  0618: v_rcp_f32_e32 v37, s56
  061c: s_load_dwordx8 s[40:47], s[64:65], 0xe0
  0624: v_mul_legacy_f32_e64 v42, s58, s68
  062c: v_mul_legacy_f32_e32 v28, v18, v23
  0630: v_mul_legacy_f32_e32 v29, v16, v23
  0634: v_mul_legacy_f32_e32 v30, v14, v23
  0638: v_mov_b32_e32 v23, 0x461c4000                        ; 0x461c4000=10000f
  0640: v_fmac_f32_e32 v28, v19, v36
  0644: v_fmac_f32_e32 v29, v17, v36
  0648: v_fmac_f32_e32 v30, v13, v36
  064c: v_mov_b32_e32 v36, v34
  0650: v_sub_f32_e64 v44, s2, s1
  0658: s_waitcnt lgkmcnt(0)
  065c: v_rcp_f32_e32 v41, s3
  0660: v_fmac_f32_e32 v28, v15, v32
  0664: image_load v38, v34, s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  066c: image_load v40, v[9:10], s[4:11] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0674: s_load_dwordx8 s[48:55], s[64:65], 0x100
  067c: v_nop
  0680: s_load_dwordx8 s[12:19], s[64:65], 64
  0688: v_fmac_f32_e32 v29, v13, v32
  068c: v_fmac_f32_e32 v30, v12, v32
  0690: s_mov_b64 s[2:3], exec
  0694: v_and_b32_e32 v43, 0x7fffffff, v41
  069c: v_cmp_class_f32_e64 vcc, v41, 0x204
  06a8: v_cndmask_b32_e32 v41, v41, v43, vcc
  06ac: v_mul_legacy_f32_e32 v43, s68, v37
  06b0: v_mov_b32_e32 v37, v34
  06b4: v_mul_legacy_f32_e64 v31, v41, v31 clamp
  06bc: v_add_f32_e64 v41, s0, -2.0
  06c4: v_ceil_f32_e32 v43, v43
  06c8: v_fma_f32 v44, v44, v31, s1
  06d0: v_fma_f32 v41, v41, v31, 2.0
  06d8: v_cvt_u32_f32_e32 v43, v43
  06dc: v_mul_legacy_f32_e32 v31, v42, v44
  06e0: v_cvt_u32_f32_e32 v41, v41
  06e4: v_readfirstlane_b32 s39, v43
  06e8: v_cmp_le_f32_e32 vcc, s59, v31
  06ec: v_cndmask_b32_e32 v32, 0, v41, vcc
  06f0: s_waitcnt vmcnt(1)
  06f4: v_mul_legacy_f32_e32 v55, s76, v38
  06f8: s_waitcnt vmcnt(0)
  06fc: v_and_b32_e32 v40, 0x20000000, v40                   ; 0x20000000=f16(0,0.0078125)
  0704: v_mov_b32_e32 v38, v34
  0708: v_cmpx_eq_u32_e32 0, v40
  070c: s_cbranch_execz 0xce                                 ; -> L_0a48
  0710: s_mov_b64 s[24:25], exec
  0714: v_cmpx_eq_u32_e32 0, v32
  0718: s_cbranch_execz 10                                   ; -> L_0744
  071c: s_waitcnt lgkmcnt(0)
  0720: s_nop 0
  0724: s_nop 0
  0728: image_load v23, v[9:10], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0730: v_mov_b32_e32 v34, 1.0
  0734: s_waitcnt vmcnt(0)
  0738: v_cmp_le_f32_e32 vcc, 0, v23
  073c: v_cndmask_b32_e32 v23, 0x461c4000, v23, vcc          ; 0x461c4000=10000f
L_0744:
  0744: s_andn2_b64 exec, s[24:25], exec
  0748: s_cbranch_execz 0xa7                                 ; -> L_09e8
  074c: v_cvt_u32_f32_e32 v38, v7
  0750: v_cvt_u32_f32_e32 v41, v8
  0754: v_mov_b32_e32 v36, 0
  0758: image_load v34, [v38,v41], s[4:11] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0764: v_mov_b32_e32 v40, v36
  0768: v_mov_b32_e32 v37, v36
  076c: s_waitcnt vmcnt(0)
  0770: v_and_b32_e32 v23, 0x20000000, v34                   ; 0x20000000=f16(0,0.0078125)
  0778: v_cmp_ne_u32_e64 s[0:1], -1, v34
  0780: v_cmp_eq_u32_e32 vcc, 0, v23
  0784: v_mov_b32_e32 v23, v36
  0788: s_and_b64 s[0:1], s[0:1], vcc
  078c: s_and_saveexec_b64 s[0:1], s[0:1]
  0790: s_cbranch_execz 0x66                                 ; -> L_092c
  0794: s_waitcnt lgkmcnt(0)
  0798: image_load v23, [v38,v41], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  07a4: image_load v36, [v38,v41], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  07b0: v_and_b32_e32 v40, 0xfff, v34
  07b8: v_mul_lo_u32 v37, s39, v41
  07c0: v_bfe_u32 v41, v34, 25, 1
  07c8: v_bfe_u32 v42, v34, 12, 12
  07d0: v_mul_lo_u32 v38, s39, v38
  07d8: v_cvt_f32_u32_e32 v40, v40
  07dc: v_bfe_u32 v34, v34, 24, 1
  07e4: v_add_nc_u32_e32 v37, v41, v37
  07e8: v_cvt_f32_u32_e32 v41, v42
  07ec: v_fma_f32 v40, 0x3a000801, v40, -1.0                 ; 0x3a000801=0.0004884005f
  07f8: v_add_nc_u32_e32 v34, v34, v38
  07fc: v_cvt_f32_u32_e32 v37, v37
  0800: v_fma_f32 v38, 0x3a000801, v41, -1.0                 ; 0x3a000801=0.0004884005f
  080c: v_sub_f32_e64 v41, 1.0, |v40|
  0814: v_cvt_f32_u32_e32 v34, v34
  0818: v_add_f32_e64 v37, v37, 0.5 mul:2
  0820: v_cmp_le_f32_e32 vcc, 0, v38
  0824: v_sub_f32_e64 v41, v41, |v38|
  082c: v_add_f32_e64 v34, v34, 0.5 mul:2
  0834: v_fma_f32 v37, -v37, s67, 1.0
  083c: v_max_f32_e64 v42, -v41, -v41 clamp
  0844: v_fma_f32 v34, v34, s66, -1.0
  084c: v_fma_f32 v43, s30, v37, s31
  0854: v_fma_f32 v45, s27, v37, s28
  085c: v_cndmask_b32_e64 v44, v42, -v42, vcc
  0864: v_cmp_le_f32_e32 vcc, 0, v40
  0868: v_fmac_f32_e32 v43, s29, v34
  086c: v_fmac_f32_e32 v45, s26, v34
  0870: v_add_f32_e32 v38, v44, v38
  0874: v_cndmask_b32_e64 v42, v42, -v42, vcc
  087c: v_fma_f32 v44, s61, v37, s62
  0884: v_add_f32_e32 v37, v42, v40
  0888: v_mul_legacy_f32_e32 v40, v43, v43
  088c: v_mul_legacy_f32_e32 v42, v38, v38
  0890: v_fmac_f32_e32 v44, s60, v34
  0894: v_fmac_f32_e32 v40, v45, v45
  0898: v_fmac_f32_e32 v42, v37, v37
  089c: v_fmac_f32_e32 v40, v44, v44
  08a0: v_fmac_f32_e32 v42, v41, v41
  08a4: v_rsq_f32_e32 v34, v40
  08a8: v_rsq_f32_e32 v40, v42
  08ac: v_mul_legacy_f32_e32 v42, v34, v43
  08b0: v_mul_legacy_f32_e32 v46, v34, v45
  08b4: v_mul_legacy_f32_e32 v47, v34, v44
  08b8: v_mul_legacy_f32_e32 v38, v38, v40
  08bc: v_mul_legacy_f32_e32 v37, v37, v40
  08c0: v_mul_legacy_f32_e32 v40, v40, v41
  08c4: v_mul_legacy_f32_e32 v42, v42, v38
  08c8: v_fmac_f32_e32 v42, v46, v37
  08cc: v_fmac_f32_e64 v42, v47, v40 mul:2
  08d4: v_mul_legacy_f32_e32 v38, v42, v38
  08d8: v_mul_legacy_f32_e32 v40, v42, v40
  08dc: v_mul_legacy_f32_e32 v37, v42, v37
  08e0: v_fma_f32 v38, v34, v43, -v38
  08e8: v_fma_f32 v41, v34, v44, -v40
  08f0: v_fma_f32 v34, v34, v45, -v37
  08f8: s_waitcnt vmcnt(1)
  08fc: v_cmp_le_f32_e32 vcc, 0, v23
  0900: s_waitcnt vmcnt(0)
  0904: v_mul_legacy_f32_e32 v37, v36, v45
  0908: v_mul_legacy_f32_e32 v40, v36, v43
  090c: v_mul_legacy_f32_e32 v36, v36, v44
  0910: v_cndmask_b32_e32 v23, 0x461c4000, v23, vcc          ; 0x461c4000=10000f
  0918: v_min_f32_e32 v23, 0x461c4000, v23                   ; 0x461c4000=10000f
  0920: v_fmac_f32_e32 v37, v23, v34
  0924: v_fmac_f32_e32 v40, v23, v38
  0928: v_fmac_f32_e32 v36, v23, v41
L_092c:
  092c: s_mov_b64 exec, s[0:1]
  0930: v_mov_b32_e32 v34, 1.0
  0934: s_mov_b64 s[0:1], exec
  0938: v_cmpx_lt_f32_e32 0, v23
  093c: s_cbranch_execz 42                                   ; -> L_09e8
  0940: v_sub_f32_e32 v34, v40, v21
  0944: v_sub_f32_e32 v37, v37, v22
  0948: v_sub_f32_e32 v36, v36, v20
  094c: v_mul_legacy_f32_e32 v38, v34, v34
  0950: v_fmac_f32_e32 v38, v37, v37
  0954: v_mul_legacy_f32_e32 v37, v37, v14
  0958: v_fmac_f32_e32 v38, v36, v36
  095c: v_rsq_f32_e32 v38, v38
  0960: v_mul_legacy_f32_e32 v34, v38, v34
  0964: v_mul_legacy_f32_e32 v37, v37, v38
  0968: v_mul_legacy_f32_e32 v36, v38, v36
  096c: v_mul_legacy_f32_e32 v38, v11, v11
  0970: v_fmac_f32_e32 v37, v13, v34
  0974: v_max_f32_e32 v34, 0x38d1b717, v30                   ; 0x38d1b717=0.0001f
  097c: v_fmac_f32_e32 v37, v12, v36
  0980: v_mul_legacy_f32_e32 v36, v34, v34
  0984: v_fma_f32 v34, -v34, v34, 1.0
  098c: v_max_f32_e32 v37, 0x38d1b717, v37                   ; 0x38d1b717=0.0001f
  0994: v_rcp_f32_e32 v36, v36
  0998: v_mul_legacy_f32_e32 v34, v38, v34
  099c: v_mul_legacy_f32_e32 v40, v37, v37
  09a0: v_fma_f32 v37, -v37, v37, 1.0
  09a8: v_rcp_f32_e32 v40, v40
  09ac: v_fma_f32 v34, v34, v36, 1.0
  09b4: v_mul_legacy_f32_e32 v36, v38, v37
  09b8: v_sqrt_f32_e32 v34, v34
  09bc: v_fma_f32 v36, v36, v40, 1.0
  09c4: v_sqrt_f32_e32 v36, v36
  09c8: v_add_f32_e32 v34, -1.0, v34
  09cc: v_fma_f32 v34, v34, 0.5, 1.0
  09d4: v_add_f32_e32 v36, -1.0, v36
  09d8: v_fma_f32 v36, 0.5, v36, v34
  09e0: v_rcp_f32_e32 v36, v36
  09e4: v_mul_legacy_f32_e32 v34, v34, v36
L_09e8:
  09e8: s_mov_b64 exec, s[24:25]
  09ec: s_waitcnt lgkmcnt(0)
  09f0: s_nop 0
  09f4: image_load v[36:38], v[9:10], s[48:55] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  09fc: s_buffer_load_dword s0, s[20:23], null
  0a04: s_waitcnt vmcnt(0), lgkmcnt(0)
  0a08: v_mul_legacy_f32_e32 v37, s0, v37
  0a0c: v_mul_legacy_f32_e32 v36, s0, v36
  0a10: v_mul_legacy_f32_e32 v41, s0, v38
  0a14: v_mul_legacy_f32_e32 v40, 0x3f372474, v37            ; 0x3f372474=0.7154f
  0a1c: v_fmac_f32_e32 v40, 0x3e59999a, v36                  ; 0x3e59999a=0.2125f
  0a24: v_fmac_f32_e32 v40, 0x3d93a92a, v41                  ; 0x3d93a92a=0.0721f
  0a2c: v_fma_f32 v38, v40, v55, 1.0
  0a34: v_rcp_f32_e32 v38, v38
  0a38: v_mul_legacy_f32_e32 v40, v38, v34
  0a3c: v_mul_legacy_f32_e32 v38, v40, v36
  0a40: v_mul_legacy_f32_e32 v37, v40, v37
  0a44: v_mul_legacy_f32_e32 v36, v40, v41
L_0a48:
  0a48: s_mov_b64 exec, s[2:3]
  0a4c: s_mov_b64 s[24:25], exec
  0a50: v_cmpx_ne_u32_e32 0, v32
  0a54: s_cbranch_execz 0x178                                ; -> L_1038
  0a58: s_mov_b32 s0, 0x915f77f5                             ; 0x915f77f5=f16(32592,-0.00065565)
  0a60: v_mul_legacy_f32_e32 v40, v21, v13
  0a64: v_mul_lo_u32 v35, v35, s0
  0a6c: s_mul_i32 s1, s72, s0
  0a70: v_mul_lo_u32 v33, v33, s0
  0a78: s_add_i32 s1, s1, 0x3c6ef35f                         ; 0x3c6ef35f=0.01458439f
  0a80: v_fmac_f32_e32 v40, v22, v14
  0a84: v_rcp_f32_e32 v39, v39
  0a88: s_mov_b64 s[32:33], exec
  0a8c: s_mov_b64 s[34:35], exec
  0a90: v_add_nc_u32_e32 v35, 0x3c6ef35f, v35                ; 0x3c6ef35f=0.01458439f
  0a98: v_fmac_f32_e32 v40, v20, v12
  0a9c: s_mov_b32 s74, 0
  0aa0: s_mov_b32 s72, 0xbf490fdb                            ; 0xbf490fdb=-0.7853982f
  0aa8: v_mul_lo_u32 v41, v35, s1
  0ab0: v_add3_u32 v33, v41, v33, 0x3c6ef35f                 ; 0x3c6ef35f=0.01458439f
  0abc: v_mul_lo_u32 v41, v33, s1
  0ac4: v_lshrrev_b32_e32 v43, 16, v33
  0ac8: v_add_nc_u32_e32 v35, v41, v35
  0acc: v_mul_lo_u32 v41, v33, v35
  0ad4: v_xor_b32_sdwa v35, v35, v35 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0adc: v_add_nc_u32_e32 v41, s1, v41
  0ae0: v_xor_b32_sdwa v41, v41, v41 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0ae8: v_mul_lo_u32 v42, v35, v41
  0af0: v_xad_u32 v42, v43, v33, v42
  0af8: v_mul_lo_u32 v33, v42, v41
  0b00: v_cvt_i32_f32_e32 v41, s56
  0b04: v_readfirstlane_b32 s56, v41
  0b08: v_cvt_i32_f32_e32 v41, s57
  0b0c: v_add_nc_u32_e32 v33, v33, v35
  0b10: v_cvt_f32_u32_sdwa v35, v42 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  0b18: v_readfirstlane_b32 s63, v41
  0b1c: v_mul_legacy_f32_e32 v35, 0x37800000, v35            ; 0x37800000=1.525879e-05f
  0b24: s_branch 2                                           ; -> L_0b30
L_0b28:
  0b28: s_and_b64 exec, s[0:1], s[34:35]
  0b2c: s_nop 0
L_0b30:
  0b30: v_cvt_f32_u32_e32 v41, v32
  0b34: v_cvt_f32_u32_e32 v42, s74
  0b38: s_brev_b32 s0, s74
  0b3c: v_rcp_iflag_f32_e32 v41, v41
  0b40: v_add_f32_e32 v42, 0.5, v42
  0b44: v_fma_f32 v41, v42, v41, v35
  0b4c: v_xor_b32_e32 v42, s0, v33
  0b50: s_mov_b64 s[0:1], exec
  0b54: v_fract_f32_e32 v41, v41
  0b58: v_cvt_f32_u32_e32 v42, v42
  0b5c: v_fma_f32 v41, v41, 2.0, -1.0
  0b64: v_fma_f32 v42, 0x30000000, v42, -1.0                 ; 0x30000000=f16(0,0.125)
  0b70: v_cmpx_gt_f32_e64 |v41|, |v42|
  0b78: v_rcp_f32_e32 v43, v41
  0b7c: v_mul_legacy_f32_e32 v42, v42, v43
  0b80: v_mul_legacy_f32_e32 v42, 0x3f490fdb, v42            ; 0x3f490fdb=0.7853982f
  0b88: s_andn2_b64 exec, s[0:1], exec
  0b8c: s_nop 0
  0b90: v_rcp_f32_e32 v43, v42
  0b94: v_mul_legacy_f32_e32 v43, v41, v43
  0b98: v_mov_b32_e32 v41, v42
  0b9c: v_fma_f32 v42, v43, s72, 0x3fc90fdb                  ; 0x3fc90fdb=1.570796f
  0ba8: s_mov_b64 exec, s[0:1]
  0bac: v_mul_legacy_f32_e32 v43, 0.15915494, v42
  0bb0: v_mul_legacy_f32_e32 v44, 0.5, v31
  0bb4: s_mov_b64 s[36:37], exec
  0bb8: v_trunc_f32_e32 v43, v43
  0bbc: v_mul_legacy_f32_e32 v44, s57, v44
  0bc0: v_fma_f32 v42, v42, 0.15915494, -v43
  0bc8: v_cos_f32_e32 v43, v42
  0bcc: v_sin_f32_e32 v42, v42
  0bd0: v_mul_legacy_f32_e32 v43, v43, v41
  0bd4: v_mul_legacy_f32_e32 v41, v42, v41
  0bd8: v_mul_legacy_f32_e32 v42, v43, v26
  0bdc: v_mul_legacy_f32_e32 v43, v43, v27
  0be0: v_fmac_f32_e32 v42, v41, v24
  0be4: v_fmac_f32_e32 v43, v41, v25
  0be8: v_fma_f32 v41, v42, v44, v7
  0bf0: v_fma_f32 v42, v43, v44, v8
  0bf8: v_cvt_i32_f32_e32 v41, v41
  0bfc: v_cvt_i32_f32_e32 v42, v42
  0c00: v_or_b32_e32 v43, v41, v42
  0c04: v_cmpx_lt_i32_e32 -1, v43
  0c08: s_cbranch_execz 0x105                                ; -> L_1020
  0c0c: s_nop 0
  0c10: v_cmp_le_i32_e32 vcc, s56, v41
  0c14: v_cmp_le_i32_e64 s[0:1], s63, v42
  0c1c: s_or_b64 s[0:1], vcc, s[0:1]
  0c20: s_xor_b64 s[0:1], s[0:1], -1
  0c24: s_and_saveexec_b64 s[58:59], s[0:1]
  0c28: s_cbranch_execz 0xfd                                 ; -> L_1020
  0c2c: s_nop 0
  0c30: image_load v47, [v41,v42], s[4:11] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0c3c: v_mov_b32_e32 v48, 0
  0c40: v_mov_b32_e32 v51, 0
  0c44: v_mov_b32_e32 v44, 1.0
  0c48: v_mov_b32_e32 v49, v48
  0c4c: v_mov_b32_e32 v50, v48
  0c50: v_mov_b32_e32 v46, v48
  0c54: v_mov_b32_e32 v45, v48
  0c58: s_waitcnt vmcnt(0)
  0c5c: v_and_b32_e32 v43, 0x20000000, v47                   ; 0x20000000=f16(0,0.0078125)
  0c64: v_cmp_ne_u32_e32 vcc, -1, v47
  0c68: v_cmp_eq_u32_e64 s[0:1], 0, v43
  0c70: v_mov_b32_e32 v43, v48
  0c74: s_and_b64 s[0:1], vcc, s[0:1]
  0c78: s_and_saveexec_b64 s[2:3], s[0:1]
  0c7c: s_cbranch_execz 0x72                                 ; -> L_0e48
  0c80: v_mul_lo_u32 v45, v41, s39
  0c88: v_bfe_u32 v43, v47, 24, 1
  0c90: v_and_b32_e32 v51, 0xfff, v47
  0c98: v_bfe_u32 v44, v47, 25, 1
  0ca0: v_bfe_u32 v47, v47, 12, 12
  0ca8: v_cvt_f32_u32_e32 v51, v51
  0cac: v_add_nc_u32_e32 v43, v43, v45
  0cb0: v_mul_lo_u32 v45, v42, s39
  0cb8: v_cvt_f32_u32_e32 v47, v47
  0cbc: v_fma_f32 v51, 0x3a000801, v51, -1.0                 ; 0x3a000801=0.0004884005f
  0cc8: v_cvt_f32_u32_e32 v43, v43
  0ccc: v_fma_f32 v47, 0x3a000801, v47, -1.0                 ; 0x3a000801=0.0004884005f
  0cd8: v_add_nc_u32_e32 v44, v44, v45
  0cdc: v_sub_f32_e64 v52, 1.0, |v51|
  0ce4: v_add_f32_e64 v43, v43, 0.5 mul:2
  0cec: v_cmp_le_f32_e32 vcc, 0, v51
  0cf0: v_cmp_le_f32_e64 s[0:1], 0, v47
  0cf8: v_cvt_f32_u32_e32 v44, v44
  0cfc: v_sub_f32_e64 v52, v52, |v47|
  0d04: v_fma_f32 v43, v43, s66, -1.0
  0d0c: v_add_f32_e64 v44, v44, 0.5 mul:2
  0d14: v_max_f32_e64 v52, -v52, -v52 clamp
  0d1c: v_fma_f32 v44, -v44, s67, 1.0
  0d24: v_cndmask_b32_e64 v53, v52, -v52, vcc
  0d2c: v_cndmask_b32_e64 v52, v52, -v52, s[0:1]
  0d34: v_fma_f32 v46, s30, v44, s31
  0d3c: v_fma_f32 v45, s27, v44, s28
  0d44: v_fma_f32 v44, s61, v44, s62
  0d4c: v_add_f32_e32 v52, v52, v47
  0d50: v_add_f32_e32 v53, v53, v51
  0d54: v_fmac_f32_e32 v46, s29, v43
  0d58: v_sub_f32_e64 v51, 1.0, |v51|
  0d60: v_fmac_f32_e32 v45, s26, v43
  0d64: v_mul_legacy_f32_e32 v54, v52, v52
  0d68: v_fmac_f32_e32 v44, s60, v43
  0d6c: v_mul_legacy_f32_e32 v43, v46, v46
  0d70: v_sub_f32_e64 v47, v51, |v47|
  0d78: v_fmac_f32_e32 v54, v53, v53
  0d7c: v_fmac_f32_e32 v43, v45, v45
  0d80: v_fmac_f32_e32 v54, v47, v47
  0d84: v_fmac_f32_e32 v43, v44, v44
  0d88: v_rsq_f32_e32 v51, v54
  0d8c: v_rsq_f32_e32 v43, v43
  0d90: v_mul_legacy_f32_e32 v52, v52, v51
  0d94: v_mul_legacy_f32_e32 v53, v53, v51
  0d98: v_mul_legacy_f32_e32 v47, v51, v47
  0d9c: v_mul_legacy_f32_e32 v49, v43, v46
  0da0: v_mul_legacy_f32_e32 v48, v43, v45
  0da4: v_mul_legacy_f32_e32 v50, v43, v44
  0da8: v_mul_legacy_f32_e32 v49, v49, v52
  0dac: v_fmac_f32_e32 v49, v48, v53
  0db0: v_fmac_f32_e64 v49, v50, v47 mul:2
  0db8: s_waitcnt lgkmcnt(0)
  0dbc: image_load v[50:51], [v41,v42], s[12:19] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  0dc8: v_mul_legacy_f32_e32 v47, v49, v47
  0dcc: v_mul_legacy_f32_e32 v48, v49, v52
  0dd0: v_mul_legacy_f32_e32 v49, v49, v53
  0dd4: v_fma_f32 v47, v43, v44, -v47
  0ddc: v_fma_f32 v48, v43, v46, -v48
  0de4: v_fma_f32 v49, v43, v45, -v49
  0dec: image_load v43, [v41,v42], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0df8: s_waitcnt vmcnt(1)
  0dfc: v_cmp_le_f32_e32 vcc, 0, v50
  0e00: v_cndmask_b32_e32 v50, 0x461c4000, v50, vcc          ; 0x461c4000=10000f
  0e08: v_cmp_lg_f32_e32 vcc, 0, v51
  0e0c: v_min_f32_e32 v52, v50, v23
  0e10: s_waitcnt vmcnt(0)
  0e14: v_mul_legacy_f32_e32 v45, v43, v45
  0e18: v_mul_legacy_f32_e32 v46, v43, v46
  0e1c: v_mul_legacy_f32_e32 v43, v43, v44
  0e20: v_rcp_f32_e32 v44, v51
  0e24: v_mov_b32_e32 v51, -1
  0e28: v_fma_f32 v50, v52, v49, v45
  0e30: v_fma_f32 v49, v52, v48, v46
  0e38: v_fma_f32 v48, v52, v47, v43
  0e40: v_cndmask_b32_e32 v44, 0, v44, vcc
  0e44: s_nop 0
L_0e48:
  0e48: s_mov_b64 exec, s[2:3]
  0e4c: s_mov_b64 s[68:69], exec
  0e50: v_cmpx_eq_u32_e32 -1, v51
  0e54: s_cbranch_execz 0x72                                 ; -> L_1020
  0e58: v_sub_f32_e32 v47, v50, v22
  0e5c: v_sub_f32_e32 v49, v49, v21
  0e60: v_sub_f32_e32 v48, v48, v20
  0e64: v_mul_legacy_f32_e32 v46, v46, v13
  0e68: s_mov_b64 s[70:71], exec
  0e6c: v_mul_legacy_f32_e32 v50, v47, v47
  0e70: v_fmac_f32_e32 v46, v45, v14
  0e74: v_fmac_f32_e32 v50, v49, v49
  0e78: v_sub_f32_e32 v46, v46, v40
  0e7c: v_fmac_f32_e32 v50, v48, v48
  0e80: v_fmac_f32_e32 v46, v43, v12
  0e84: v_mul_legacy_f32_e32 v43, 0x3ea2f983, v44            ; 0x3ea2f983=0.3183099f
  0e8c: v_rsq_f32_e32 v50, v50
  0e90: v_mul_legacy_f32_e64 v46, |v46|, v39
  0e98: v_mul_legacy_f32_e32 v47, v50, v47
  0e9c: v_mul_legacy_f32_e32 v49, v50, v49
  0ea0: v_mul_legacy_f32_e32 v48, v50, v48
  0ea4: v_mul_legacy_f32_e32 v51, v47, v16
  0ea8: v_mul_legacy_f32_e32 v50, v47, v18
  0eac: v_mul_legacy_f32_e32 v47, v47, v14
  0eb0: v_fmac_f32_e32 v51, v17, v49
  0eb4: v_fmac_f32_e32 v50, v19, v49
  0eb8: v_fmac_f32_e32 v47, v13, v49
  0ebc: v_fmac_f32_e32 v51, v13, v48
  0ec0: v_fmac_f32_e32 v50, v15, v48
  0ec4: v_fmac_f32_e32 v47, v12, v48
  0ec8: v_add_f32_e32 v49, v51, v29
  0ecc: v_add_f32_e32 v48, v50, v28
  0ed0: v_add_f32_e32 v50, v47, v30
  0ed4: v_max_f32_e32 v47, 0x38d1b717, v47                   ; 0x38d1b717=0.0001f
  0edc: v_fma_f32 v51, -v11, v11, 1.0
  0ee4: v_mul_legacy_f32_e32 v49, v49, v49
  0ee8: v_mul_legacy_f32_e32 v53, v47, v47
  0eec: v_fmac_f32_e32 v49, v48, v48
  0ef0: v_fmac_f32_e32 v49, v50, v50
  0ef4: v_rsq_f32_e32 v48, v49
  0ef8: v_max_f32_e32 v49, 0x38d1b717, v30                   ; 0x38d1b717=0.0001f
  0f00: v_mul_legacy_f32_e32 v52, v49, v49
  0f04: v_mul_legacy_f32_e32 v48, v48, v50
  0f08: v_mul_legacy_f32_e32 v50, v11, v11
  0f0c: v_max_f32_e32 v48, 0x38d1b717, v48                   ; 0x38d1b717=0.0001f
  0f14: v_fma_f32 v52, v52, v51, v50
  0f1c: v_fmac_f32_e32 v50, v53, v51
  0f20: v_mul_legacy_f32_e32 v54, v48, v11
  0f24: v_fma_f32 v48, -v48, v48, 1.0
  0f2c: v_sqrt_f32_e32 v52, v52
  0f30: v_fmac_f32_e32 v48, v54, v54
  0f34: v_sqrt_f32_e32 v50, v50
  0f38: v_rcp_f32_e32 v48, v48
  0f3c: v_mul_legacy_f32_e32 v45, v52, v47
  0f40: v_fmac_f32_e32 v45, v50, v49
  0f44: v_mul_legacy_f32_e32 v48, v11, v48
  0f48: v_rcp_f32_e64 v44, v45 div:2
  0f50: v_mul_legacy_f32_e32 v45, v48, v48
  0f54: v_mul_legacy_f32_e32 v43, v45, v43
  0f58: v_mul_legacy_f32_e32 v45, v46, v46
  0f5c: v_max_f32_e64 v46, v47, v47 clamp
  0f64: v_mul_legacy_f32_e32 v43, v43, v44
  0f68: v_mul_legacy_f32_e64 v44, v45, -s78
  0f70: v_mul_legacy_f32_e32 v43, v43, v46
  0f74: v_exp_f32_e32 v44, v44
  0f78: v_max_f32_e32 v43, 0, v43
  0f7c: v_mul_legacy_f32_e32 v43, v44, v43
  0f80: v_cmpx_lt_f32_e32 0, v43
  0f84: s_cbranch_execz 38                                   ; -> L_1020
  0f88: s_waitcnt lgkmcnt(0)
  0f8c: s_nop 0
  0f90: s_nop 0
  0f94: image_load v[44:46], [v41,v42], s[48:55] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0fa0: s_buffer_load_dword s0, s[20:23], null
  0fa8: s_waitcnt vmcnt(0), lgkmcnt(0)
  0fac: v_mul_legacy_f32_e32 v41, s0, v44
  0fb0: v_mul_legacy_f32_e32 v42, s0, v45
  0fb4: v_mul_legacy_f32_e32 v44, s0, v46
  0fb8: v_cmp_lg_f32_e32 vcc, 0, v41
  0fbc: v_cmp_lg_f32_e64 s[0:1], 0, v42
  0fc4: v_cmp_lg_f32_e64 s[2:3], 0, v44
  0fcc: s_or_b64 s[0:1], vcc, s[0:1]
  0fd0: s_or_b64 s[0:1], s[2:3], s[0:1]
  0fd4: s_and_saveexec_b64 s[0:1], s[0:1]
  0fd8: s_cbranch_execz 17                                   ; -> L_1020
  0fdc: s_nop 0
  0fe0: v_mul_legacy_f32_e32 v45, 0x3f372474, v42            ; 0x3f372474=0.7154f
  0fe8: v_add_f32_e32 v34, v43, v34
  0fec: v_fmac_f32_e32 v45, 0x3e59999a, v41                  ; 0x3e59999a=0.2125f
  0ff4: v_fmac_f32_e32 v45, 0x3d93a92a, v44                  ; 0x3d93a92a=0.0721f
  0ffc: v_fma_f32 v45, v45, v55, 1.0
  1004: v_rcp_f32_e32 v45, v45
  1008: v_mul_legacy_f32_e32 v41, v45, v41
  100c: v_mul_legacy_f32_e32 v42, v45, v42
  1010: v_mul_legacy_f32_e32 v44, v45, v44
  1014: v_fmac_f32_e32 v38, v41, v43
  1018: v_fmac_f32_e32 v37, v42, v43
  101c: v_fmac_f32_e32 v36, v44, v43
L_1020:
  1020: s_mov_b64 exec, s[36:37]
  1024: s_add_i32 s74, s74, 1
  1028: s_mov_b64 s[0:1], exec
  102c: v_cmpx_eq_u32_e32 s74, v32
  1030: s_andn2_b64 s[34:35], s[34:35], exec
  1034: s_cbranch_scc1 -324                                  ; -> L_0b28
L_1038:
  1038: s_mov_b64 exec, s[24:25]
  103c: v_mov_b32_e32 v13, 0
  1040: v_mov_b32_e32 v7, 0
  1044: s_mov_b64 s[24:25], exec
  1048: v_mov_b32_e32 v12, v13
  104c: v_mov_b32_e32 v11, v13
  1050: v_cmpx_lt_f32_e32 0, v34
  1054: s_cbranch_execz 36                                   ; -> L_10e8
  1058: v_rcp_f32_e32 v7, v34
  105c: s_buffer_load_dword s0, s[20:23], 4
  1064: v_mul_legacy_f32_e32 v8, v37, v7
  1068: v_mul_legacy_f32_e32 v11, v38, v7
  106c: v_mul_legacy_f32_e32 v7, v36, v7
  1070: v_mul_legacy_f32_e32 v12, 0x3f372474, v8             ; 0x3f372474=0.7154f
  1078: v_fmac_f32_e32 v12, 0x3e59999a, v11                  ; 0x3e59999a=0.2125f
  1080: v_fmac_f32_e32 v12, 0x3d93a92a, v7                   ; 0x3d93a92a=0.0721f
  1088: v_fma_f32 v12, -v12, v55, 1.0
  1090: v_rcp_f32_e32 v14, v12
  1094: v_mul_legacy_f32_e32 v11, v14, v11
  1098: v_mul_legacy_f32_e32 v8, v14, v8
  109c: v_mul_legacy_f32_e32 v7, v14, v7
  10a0: s_waitcnt lgkmcnt(0)
  10a4: v_mul_legacy_f32_e32 v11, s0, v11
  10a8: v_mul_legacy_f32_e32 v8, s0, v8
  10ac: v_mul_legacy_f32_e32 v7, s0, v7
  10b0: v_cmp_lg_f32_e32 vcc, 0, v11
  10b4: v_cmp_lg_f32_e64 s[0:1], 0, v8
  10bc: v_cmp_lg_f32_e64 s[2:3], 0, v7
  10c4: s_or_b64 s[0:1], vcc, s[0:1]
  10c8: s_or_b64 vcc, s[2:3], s[0:1]
  10cc: v_cndmask_b32_e32 v13, 0x3727c5ac, v7, vcc           ; 0x3727c5ac=1e-05f
  10d4: v_cndmask_b32_e32 v11, 0x3727c5ac, v11, vcc          ; 0x3727c5ac=1e-05f
  10dc: v_cndmask_b32_e32 v12, 0x3727c5ac, v8, vcc           ; 0x3727c5ac=1e-05f
  10e4: v_mov_b32_e32 v7, 1
L_10e8:
  10e8: s_mov_b64 exec, s[24:25]
  10ec: s_load_dwordx8 s[20:27], s[64:65], 96
  10f4: s_mov_b64 s[2:3], exec
  10f8: v_cmpx_eq_f32_e32 0x461c4000, v23                    ; 0x461c4000=10000f
  1100: s_cbranch_execz 0x7a                                 ; -> L_12ec
  1104: v_mov_b32_e32 v16, 0
  1108: s_mov_b64 s[28:29], exec
  110c: s_mov_b64 s[30:31], exec
  1110: s_mov_b32 s40, -1
  1114: v_mov_b32_e32 v17, v16
  1118: v_mov_b32_e32 v18, v16
  111c: s_branch 2                                           ; -> L_1128
L_1120:
  1120: s_and_b64 exec, s[0:1], s[30:31]
  1124: s_nop 0
L_1128:
  1128: v_add_nc_u32_e32 v8, s40, v9
  112c: s_mov_b64 s[32:33], exec
  1130: s_mov_b64 s[34:35], exec
  1134: s_mov_b32 s41, -1
  1138: s_branch 3                                           ; -> L_1148
  113c: s_nop 0
L_1140:
  1140: s_and_b64 exec, s[0:1], s[34:35]
  1144: s_nop 0
L_1148:
  1148: v_mov_b32_e32 v23, 0x461c4000                        ; 0x461c4000=10000f
  1150: s_or_b32 s0, s41, s40
  1154: s_cmp_eq_u32 s0, 0
  1158: s_cbranch_scc1 75                                    ; -> L_1288
  115c: s_nop 0
  1160: v_add_nc_u32_e32 v15, s41, v10
  1164: v_mov_b32_e32 v23, 0x461c4000                        ; 0x461c4000=10000f
  116c: s_mov_b64 s[0:1], exec
  1170: image_load v14, [v8,v15], s[4:11] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  117c: s_waitcnt vmcnt(0)
  1180: v_and_b32_e32 v14, 0x20000000, v14                   ; 0x20000000=f16(0,0.0078125)
  1188: v_cmpx_eq_u32_e32 0, v14
  118c: s_cbranch_execz 60                                   ; -> L_1280
  1190: s_waitcnt lgkmcnt(0)
  1194: s_nop 0
  1198: s_nop 0
  119c: image_load v14, [v8,v15], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  11a8: v_mov_b32_e32 v23, 0x461c4000                        ; 0x461c4000=10000f
  11b0: s_mov_b64 s[36:37], exec
  11b4: s_waitcnt vmcnt(0)
  11b8: v_cmpx_le_f32_e32 0, v14
  11bc: s_cbranch_execz 48                                   ; -> L_1280
  11c0: s_mov_b64 s[38:39], exec
  11c4: v_cmpx_gt_f32_e32 0x461c4000, v14                    ; 0x461c4000=10000f
  11cc: s_cbranch_execz 40                                   ; -> L_1270
  11d0: s_nop 0
  11d4: s_nop 0
  11d8: s_nop 0
  11dc: image_load v15, [v8,v15], s[20:27] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  11e8: s_waitcnt vmcnt(0)
  11ec: v_lshrrev_b32_e32 v16, 27, v15
  11f0: v_and_b32_e32 v19, 0x1fe, v15
  11f8: v_lshrrev_b32_e32 v17, 9, v15
  11fc: v_lshrrev_b32_e32 v18, 18, v15
  1200: v_and_b32_e32 v15, 1, v15
  1204: v_subrev_nc_u32_e32 v16, 24, v16
  1208: v_cvt_f32_u32_e32 v19, v19
  120c: v_and_b32_e32 v20, 0x1fe, v17
  1214: v_and_b32_e32 v17, 1, v17
  1218: v_cmp_eq_u32_e32 vcc, 1, v15
  121c: v_cvt_f32_i32_e32 v16, v16
  1220: v_and_b32_e32 v21, 0x1fe, v18
  1228: v_and_b32_e32 v18, 1, v18
  122c: v_cvt_f32_u32_e32 v15, v20
  1230: v_cndmask_b32_e64 v22, 1.0, -1.0, vcc
  1238: v_exp_f32_e32 v16, v16
  123c: v_cmp_eq_u32_e32 vcc, 1, v17
  1240: v_cvt_f32_u32_e32 v21, v21
  1244: v_cndmask_b32_e64 v17, 1.0, -1.0, vcc
  124c: v_cmp_eq_u32_e32 vcc, 1, v18
  1250: v_mul_legacy_f32_e32 v20, v15, v16
  1254: v_mul_legacy_f32_e32 v19, v19, v16
  1258: v_mul_legacy_f32_e32 v21, v21, v16
  125c: v_cndmask_b32_e64 v18, 1.0, -1.0, vcc
  1264: v_mul_legacy_f32_e32 v17, v20, v17
  1268: v_mul_legacy_f32_e32 v16, v19, v22
  126c: v_mul_legacy_f32_e32 v18, v21, v18
L_1270:
  1270: s_mov_b64 exec, s[38:39]
  1274: v_min_f32_e32 v23, 0x461c4000, v14                   ; 0x461c4000=10000f
  127c: s_nop 0
L_1280:
  1280: s_mov_b64 exec, s[0:1]
  1284: s_nop 0
L_1288:
  1288: v_cmp_eq_f32_e32 vcc, 0x461c4000, v23                ; 0x461c4000=10000f
  1290: s_add_i32 s41, s41, 1
  1294: v_cmp_lg_f32_e64 s[0:1], 0x461c4000, v23             ; 0x461c4000=10000f
  12a0: s_cmp_gt_i32 s41, 1
  12a4: v_cndmask_b32_e64 v14, 0, -1, vcc
  12ac: s_cselect_b64 s[36:37], exec, 0
  12b0: s_or_b64 s[0:1], s[0:1], s[36:37]
  12b4: s_and_saveexec_b64 s[0:1], s[0:1]
  12b8: s_andn2_b64 s[34:35], s[34:35], exec
  12bc: s_cbranch_scc1 -96                                   ; -> L_1140
  12c0: s_mov_b64 exec, s[32:33]
  12c4: v_cmp_eq_u32_e32 vcc, -1, v14
  12c8: s_add_i32 s40, s40, 1
  12cc: s_cmp_gt_i32 s40, 1
  12d0: s_cselect_b64 s[44:45], exec, 0
  12d4: s_xor_b64 s[32:33], vcc, -1
  12d8: s_or_b64 s[0:1], s[32:33], s[44:45]
  12dc: s_and_saveexec_b64 s[0:1], s[0:1]
  12e0: s_andn2_b64 s[30:31], s[30:31], exec
  12e4: s_cbranch_scc1 -114                                  ; -> L_1120
  12e8: s_mov_b64 exec, s[28:29]
L_12ec:
  12ec: s_andn2_b64 exec, s[2:3], exec
  12f0: s_cbranch_execz 37                                   ; -> L_1388
  12f4: s_waitcnt lgkmcnt(0)
  12f8: image_load v8, v[9:10], s[20:27] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1300: s_waitcnt vmcnt(0)
  1304: v_lshrrev_b32_e32 v9, 27, v8
  1308: v_and_b32_e32 v15, 0x1fe, v8
  1310: v_lshrrev_b32_e32 v10, 9, v8
  1314: v_lshrrev_b32_e32 v14, 18, v8
  1318: v_and_b32_e32 v8, 1, v8
  131c: v_subrev_nc_u32_e32 v9, 24, v9
  1320: v_cvt_f32_u32_e32 v15, v15
  1324: v_and_b32_e32 v16, 0x1fe, v10
  132c: v_and_b32_e32 v10, 1, v10
  1330: v_cmp_eq_u32_e32 vcc, 1, v8
  1334: v_cvt_f32_i32_e32 v9, v9
  1338: v_and_b32_e32 v17, 0x1fe, v14
  1340: v_and_b32_e32 v14, 1, v14
  1344: v_cvt_f32_u32_e32 v16, v16
  1348: v_cndmask_b32_e64 v8, 1.0, -1.0, vcc
  1350: v_cmp_eq_u32_e32 vcc, 1, v10
  1354: v_exp_f32_e32 v9, v9
  1358: v_cvt_f32_u32_e32 v19, v17
  135c: v_cndmask_b32_e64 v10, 1.0, -1.0, vcc
  1364: v_cmp_eq_u32_e32 vcc, 1, v14
  1368: v_mul_legacy_f32_e32 v17, v16, v9
  136c: v_mul_legacy_f32_e32 v15, v15, v9
  1370: v_cndmask_b32_e64 v14, 1.0, -1.0, vcc
  1378: v_mul_legacy_f32_e32 v9, v19, v9
  137c: v_mul_legacy_f32_e32 v17, v17, v10
  1380: v_mul_legacy_f32_e32 v16, v15, v8
  1384: v_mul_legacy_f32_e32 v18, v9, v14
L_1388:
  1388: s_mov_b64 exec, s[2:3]
  138c: s_load_dwordx8 s[4:11], s[64:65], 0x120
  1394: v_cmp_ne_u32_e32 vcc, 0, v7
  1398: v_and_b32_e32 v8, 4, v2
  139c: v_cndmask_b32_e64 v10, 1.0, -1.0, vcc
  13a4: v_cmp_ne_u32_e32 vcc, 0, v2
  13a8: v_cmp_eq_u32_e64 s[0:1], 0, v8
  13b0: v_mul_legacy_f32_e32 v15, v23, v10
  13b4: s_and_b64 s[0:1], vcc, s[0:1]
  13b8: s_and_saveexec_b64 s[0:1], s[0:1]
  13bc: s_cbranch_execz 7                                    ; -> L_13dc
  13c0: v_mov_b32_e32 v14, 0
  13c4: v_lshl_or_b32 v8, v1, 1, 1
  13cc: v_lshlrev_b32_e32 v7, 1, v0
  13d0: s_waitcnt lgkmcnt(0)
  13d4: image_store v[11:14], v[7:8], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_13dc:
  13dc: s_mov_b64 exec, s[0:1]
  13e0: v_cmp_ne_u32_e32 vcc, 0, v3
  13e4: v_cmp_eq_u32_e64 s[0:1], 0, v6
  13ec: s_and_b64 s[0:1], vcc, s[0:1]
  13f0: s_and_saveexec_b64 s[0:1], s[0:1]
  13f4: s_cbranch_execz 11                                   ; -> L_1424
  13f8: v_lshl_or_b32 v3, v1, 1, 1
  1400: v_lshl_or_b32 v2, v0, 1, 1
  1408: v_mov_b32_e32 v6, v11
  140c: v_mov_b32_e32 v7, v12
  1410: v_mov_b32_e32 v8, v13
  1414: v_mov_b32_e32 v9, 0
  1418: s_waitcnt lgkmcnt(0)
  141c: image_store v[6:9], v[2:3], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1424:
  1424: s_mov_b64 exec, s[0:1]
  1428: v_and_b32_e32 v2, 4, v4
  142c: v_cmp_ne_u32_e32 vcc, 0, v4
  1430: v_cmp_eq_u32_e64 s[0:1], 0, v2
  1438: s_and_b64 s[0:1], vcc, s[0:1]
  143c: s_and_saveexec_b64 s[0:1], s[0:1]
  1440: s_cbranch_execz 10                                   ; -> L_146c
  1444: v_lshlrev_b32_e32 v3, 1, v1
  1448: v_lshl_or_b32 v2, v0, 1, 1
  1450: v_mov_b32_e32 v6, v11
  1454: v_mov_b32_e32 v7, v12
  1458: v_mov_b32_e32 v8, v13
  145c: v_mov_b32_e32 v9, 0
  1460: s_waitcnt lgkmcnt(0)
  1464: image_store v[6:9], v[2:3], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_146c:
  146c: s_mov_b64 exec, s[0:1]
  1470: v_and_b32_e32 v2, 4, v5
  1474: v_cmp_ne_u32_e32 vcc, 0, v5
  1478: v_cmp_eq_u32_e64 s[0:1], 0, v2
  1480: s_and_b64 s[0:1], vcc, s[0:1]
  1484: s_and_saveexec_b64 s[0:1], s[0:1]
  1488: s_cbranch_execz 6                                    ; -> L_14a4
  148c: v_lshlrev_b32_e32 v3, 1, v1
  1490: v_lshlrev_b32_e32 v2, 1, v0
  1494: v_mov_b32_e32 v14, 0
  1498: s_waitcnt lgkmcnt(0)
  149c: image_store v[11:14], v[2:3], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_14a4:
  14a4: s_mov_b64 exec, s[0:1]
  14a8: s_waitcnt lgkmcnt(0)
  14ac: v_nop
  14b0: s_load_dwordx8 s[0:7], s[64:65], 0x140
  14b8: s_waitcnt lgkmcnt(0)
  14bc: image_store v[15:18], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  14c4: s_endpgm
