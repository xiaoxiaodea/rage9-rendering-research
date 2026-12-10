; ============================================================================
; SHADER: deferred_tiled:CS_LaserLightShadowRaytracing_c3ab3042_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0xe54 (3308B, header) | INSNS: 640 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (4 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x028 ( 40) reg= 47 stride=512 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=371 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=354 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 48 stride=8 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=46 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=55 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=44 tbl_off=0x038
;   slot= 0 type=table          sgpr=s4..s4 base_reg=47 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=371 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=354 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=48 tbl_off=0x010
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s12, s5
  0008: s_mov_b32 s13, 0
  000c: v_lshl_add_u32 v0, s6, 5, v0
  0014: s_load_dwordx4 s[0:3], s[12:13], null
  001c: s_load_dwordx4 s[8:11], s[12:13], 64
  0024: s_mov_b32 s28, exec_lo
  0028: v_lshrrev_b32_e32 v1, 5, v0
  002c: v_lshlrev_b32_e64 v2, v0, 1
  0034: s_waitcnt lgkmcnt(0)
  0038: buffer_load_format_x v1, v1, s[0:3], 0 idxen
  0040: s_waitcnt vmcnt(0)
  0044: v_and_b32_e32 v2, v1, v2
  0048: v_mov_b32_e32 v1, 0x7f7fffff
  0050: v_cmpx_ne_u32_e32 0, v2
  0054: s_cbranch_execz 0x31f                                ; -> L_0cd4
  0058: s_mov_b32 s5, 0
  005c: s_load_dwordx4 s[12:15], s[12:13], 32
  0064: s_load_dwordx4 s[0:3], s[4:5], 0xa0
  006c: s_mov_b32 s5, 0
  0070: v_mov_b32_e32 v7, 0
  0074: v_mov_b32_e32 v5, v7
  0078: v_writelane_b32 v5, 0, 12
  0080: v_writelane_b32 v5, 0, 13
  0088: s_waitcnt lgkmcnt(0)
  008c: s_lshr_b64 s[20:21], s[12:13], 8
  0090: buffer_load_dwordx4 v[1:4], v0, s[0:3], 0 idxen
  0098: s_mov_b32 s4, s20
  009c: v_writelane_b32 v5, 0, 14
  00a4: s_lshl_b64 s[4:5], s[4:5], 8
  00a8: s_or_b32 s4, s4, 48
  00ac: s_load_dword s32, s[4:5], null
  00b4: s_waitcnt lgkmcnt(0)
  00b8: s_cmp_gt_i32 s32, 0
  00bc: s_cselect_b32 s4, exec_lo, 0
  00c0: s_and_b32 s29, s4, exec_lo
  00c4: s_cmp_eq_u32 s29, 0
  00c8: s_waitcnt vmcnt(0)
  00cc: v_cvt_f32_f16_sdwa v4, v4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  00d4: s_cbranch_scc1 0x2f5                                 ; -> L_0cac
  00d8: buffer_load_dwordx2 v[10:11], v0, s[0:3], 0 idxen offset:20
  00e0: v_mov_b32_e32 v16, 0
  00e4: s_mov_b32 s31, 0
  00e8: s_mov_b32 s4, s20
  00ec: s_mov_b32 s46, s29
  00f0: v_mov_b32_e32 v14, v16
  00f4: s_waitcnt vmcnt(0)
  00f8: v_fma_mix_f32 v7, v10, v10, 0 op_sel:[1,1,0] op_sel_hi:[1,1,0]
  0100: v_fma_mix_f32 v6, v10, v10, v7 op_sel_hi:[1,1,0]
  0108: v_bfi_b32 v7, 0xffffff80, 0, 0
  0114: v_fma_mix_f32 v6, v11, v11, v6 op_sel_hi:[1,1,0]
  011c: v_readfirstlane_b32 s30, v7
  0120: v_mov_b32_e32 v7, v16
  0124: v_rsq_f32_e32 v13, v6
  0128: v_fma_mix_f32 v6, v13, v10, 0 op_sel_hi:[0,1,0]
  0130: v_fma_mix_f32 v9, v13, v10, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  0138: v_fma_mix_f32 v11, v13, v11, 0 op_sel_hi:[0,1,0]
  0140: v_mbcnt_lo_u32_b32 v13, -1, 0
  0148: v_rcp_f32_e32 v8, v6
  014c: v_rcp_f32_e32 v10, v9
  0150: v_rcp_f32_e32 v12, v11
  0154: s_nop 0
L_0158:
  0158: v_lshlrev_b32_e64 v27, v13, 1
  0160: v_mov_b32_e32 v20, -1
  0164: s_and_b32 s6, s32, 7
  0168: v_add_nc_u32_e32 v14, 1, v14
  016c: s_cmp_lg_u32 s6, 6
  0170: v_and_b32_e32 v17, s46, v27
  0174: v_mov_b32_e32 v19, v20
  0178: v_mov_b32_e32 v18, v20
  017c: s_cselect_b32 s0, exec_lo, 0
  0180: v_cmp_ne_u32_e32 vcc_lo, 0, v17
  0184: v_mov_b32_e32 v17, v20
  0188: s_and_b32 s0, vcc_lo, s0
  018c: s_and_saveexec_b32 s5, s0
  0190: s_cbranch_execz 13                                   ; -> L_01c8
  0194: s_nop 0
  0198: v_mov_b32_e32 v17, s32
  019c: s_mov_b32 s0, s4
  01a0: s_brev_b32 s1, 1
  01a4: s_mov_b32 s2, -1
  01a8: s_mov_b32 s3, 0x890003ff                             ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  01b0: image_bvh_intersect_ray v[17:20], [v17,v4,v1,v2,v3,v6,v9,v11,v8,v10,v12], s[0:3]
  01c4: s_nop 0
L_01c8:
  01c8: s_mov_b32 exec_lo, s5
  01cc: s_mov_b32 s5, 0
  01d0: v_nop
  01d4: s_lshr_b32 s2, s32, 3
  01d8: s_mov_b32 s3, 0
  01dc: s_lshl_b64 s[0:1], s[4:5], 8
  01e0: s_lshl_b64 s[2:3], s[2:3], 6
  01e4: v_readlane_b32 s7, v5, 12
  01ec: s_add_u32 s12, s0, s2
  01f0: s_addc_u32 s13, s1, s3
  01f4: s_or_b32 s0, s12, 48
  01f8: s_cmp_eq_u32 s6, 6
  01fc: v_mov_b32_e32 v21, s0
  0200: s_cselect_b32 s5, exec_lo, 0
  0204: s_mov_b32 s1, s13
  0208: v_readlane_b32 s6, v5, 14
  0210: v_readlane_b32 s14, v5, 13
  0218: v_cndmask_b32_e64 v21, s12, v21, s5
  0220: v_readfirstlane_b32 s0, v21
  0224: v_mov_b32_e32 v21, s6
  0228: s_load_dwordx4 s[0:3], s[0:1], null
  0230: v_max3_u32 v21, s7, s14, v21
  0238: v_cmp_gt_u32_e32 vcc_lo, 8, v21
  023c: s_cbranch_vccnz 78                                   ; -> L_0378
  0240: v_mov_b32_e32 v22, s6
  0244: v_med3_u32 v22, s7, s14, v22
  024c: v_cmp_gt_u32_e32 vcc_lo, 8, v22
  0250: s_cbranch_vccnz 51                                   ; -> L_0320
  0254: s_nop 0
  0258: v_mov_b32_e32 v23, s6
  025c: v_min3_u32 v23, s7, s14, v23
  0264: v_cmp_gt_u32_e32 vcc_lo, 8, v23
  0268: s_cbranch_vccnz 23                                   ; -> L_02c8
  026c: s_nop 0
  0270: v_mov_b32_e32 v24, s31
  0274: s_add_i32 s6, s31, 2
  0278: s_cmpk_gt_i32 s6, 0x100
  027c: s_cbranch_scc1 16                                    ; -> L_02c0
  0280: v_and_b32_e32 v23, 7, v23
  0284: s_lshl_b32 s15, s31, 2
  0288: v_add_nc_u32_e32 v24, 1, v23
  028c: v_readfirstlane_b32 s7, v23
  0290: v_mov_b32_e32 v23, s15
  0294: v_readfirstlane_b32 s14, v24
  0298: v_readlane_b32 s7, v5, s7
  02a0: v_mov_b32_e32 v24, s6
  02a4: v_readlane_b32 s14, v5, s14
  02ac: v_mov_b32_e32 v25, s7
  02b0: v_mov_b32_e32 v26, s14
  02b4: ds_write2_b32 v23, v25, v26 offset1:1
  02bc: s_nop 0
L_02c0:
  02c0: v_readfirstlane_b32 s31, v24
  02c4: s_nop 0
L_02c8:
  02c8: v_mov_b32_e32 v23, s31
  02cc: s_add_i32 s6, s31, 2
  02d0: s_cmpk_gt_i32 s6, 0x100
  02d4: s_cbranch_scc1 16                                    ; -> L_0318
  02d8: v_and_b32_e32 v22, 7, v22
  02dc: s_lshl_b32 s15, s31, 2
  02e0: v_add_nc_u32_e32 v23, 1, v22
  02e4: v_readfirstlane_b32 s7, v22
  02e8: v_mov_b32_e32 v22, s15
  02ec: v_readfirstlane_b32 s14, v23
  02f0: v_readlane_b32 s7, v5, s7
  02f8: v_mov_b32_e32 v23, s6
  02fc: v_readlane_b32 s14, v5, s14
  0304: v_mov_b32_e32 v24, s7
  0308: v_mov_b32_e32 v25, s14
  030c: ds_write2_b32 v22, v24, v25 offset1:1
  0314: s_nop 0
L_0318:
  0318: v_readfirstlane_b32 s31, v23
  031c: s_nop 0
L_0320:
  0320: v_mov_b32_e32 v22, s31
  0324: s_add_i32 s6, s31, 2
  0328: s_cmpk_gt_i32 s6, 0x100
  032c: s_cbranch_scc1 16                                    ; -> L_0370
  0330: v_and_b32_e32 v21, 7, v21
  0334: s_lshl_b32 s15, s31, 2
  0338: v_add_nc_u32_e32 v22, 1, v21
  033c: v_readfirstlane_b32 s7, v21
  0340: v_readfirstlane_b32 s14, v22
  0344: v_readlane_b32 s7, v5, s7
  034c: v_mov_b32_e32 v22, s6
  0350: v_readlane_b32 s14, v5, s14
  0358: v_mov_b32_e32 v5, s15
  035c: v_mov_b32_e32 v26, s7
  0360: v_mov_b32_e32 v23, s14
  0364: ds_write2_b32 v5, v26, v23 offset1:1
  036c: s_nop 0
L_0370:
  0370: v_readfirstlane_b32 s31, v22
  0374: s_nop 0
L_0378:
  0378: v_mov_b32_e32 v5, 0
  037c: s_andn2_b32 vcc_lo, exec_lo, s5
  0380: v_writelane_b32 v5, 0, 12
  0388: v_writelane_b32 v5, 0, 13
  0390: v_writelane_b32 v5, 0, 14
  0398: s_cbranch_vccnz 71                                   ; -> L_04b8
  039c: s_nop 0
  03a0: s_waitcnt lgkmcnt(0)
  03a4: s_and_b32 s0, s0, 0xd5000000                         ; 0xd5000000=f16(0,-80)
  03ac: s_cmp_lg_u32 s0, 0
  03b0: s_cselect_b32 s0, exec_lo, 0
  03b4: s_and_b32 s0, s0, exec_lo
  03b8: s_and_b32 s21, s0, s46
  03bc: s_cmp_eq_u32 s21, 0
  03c0: s_cbranch_scc1 0xe9                                  ; -> L_0768
  03c4: s_nop 0
  03c8: s_brev_b32 s5, -4
  03cc: s_mov_b32 s4, s3
  03d0: s_and_b32 s0, s2, s5
  03d4: s_cmp_lg_u32 s5, s0
  03d8: s_mov_b32 s5, 0
  03dc: s_cselect_b32 s0, s0, -1
  03e0: s_lshl_b64 s[22:23], s[4:5], 8
  03e4: s_load_dwordx4 s[4:7], s[12:13], 64
  03ec: s_or_b32 s24, s22, 52
  03f0: s_or_b32 s26, s22, 56
  03f4: s_mov_b32 s25, s23
  03f8: s_mov_b32 s27, s23
  03fc: s_waitcnt vmcnt(0)
  0400: v_mov_b32_e32 v17, s24
  0404: v_mov_b32_e32 v19, s26
  0408: v_mov_b32_e32 v18, s25
  040c: v_mov_b32_e32 v20, s27
  0410: s_cmp_lt_i32 s2, 0
  0414: global_load_dword v17, v[17:18], off
  041c: global_load_dword v18, v[19:20], off
  0424: s_waitcnt vmcnt(1)
  0428: v_lshrrev_b32_e32 v17, 6, v17
  042c: s_waitcnt vmcnt(0)
  0430: v_lshrrev_b32_e32 v18, 2, v18
  0434: v_sub_nc_u32_e32 v17, v17, v18
  0438: s_cbranch_scc1 0xcf                                  ; -> L_0778
  043c: s_nop 0
  0440: s_load_dwordx4 s[16:19], s[12:13], 80
  0448: s_load_dwordx4 s[12:15], s[12:13], 96
  0450: s_waitcnt lgkmcnt(0)
  0454: v_mul_legacy_f32_e32 v18, s7, v6
  0458: v_fma_f32 v20, s7, v1, s4
  0460: v_mul_legacy_f32_e32 v19, s19, v9
  0464: v_mul_legacy_f32_e32 v21, s14, v9
  0468: v_fmac_f32_e32 v18, s16, v9
  046c: v_fma_f32 v46, s19, v2, s5
  0474: v_fma_f32 v22, s14, v2, s6
  047c: v_fmac_f32_e32 v19, s18, v6
  0480: v_fmac_f32_e32 v21, s13, v6
  0484: v_fmac_f32_e32 v20, s16, v2
  0488: v_fmac_f32_e32 v46, s18, v1
  048c: v_fmac_f32_e32 v22, s13, v1
  0490: v_fmac_f32_e32 v18, s17, v11
  0494: v_fmac_f32_e32 v19, s12, v11
  0498: v_fmac_f32_e32 v21, s15, v11
  049c: v_fmac_f32_e32 v20, s17, v3
  04a0: v_fmac_f32_e32 v46, s12, v3
  04a4: v_rcp_f32_e32 v24, v18
  04a8: v_fmac_f32_e32 v22, s15, v3
  04ac: v_rcp_f32_e32 v25, v19
  04b0: v_rcp_f32_e32 v26, v21
  04b4: s_branch 0xba                                        ; -> L_07a0
L_04b8:
  04b8: s_waitcnt lgkmcnt(0)
  04bc: s_max_i32 s7, s0, 0
  04c0: s_max_i32 s5, s2, 0
  04c4: s_max_i32 s2, s3, 0
  04c8: s_waitcnt vmcnt(0)
  04cc: v_cmp_eq_u32_e64 s3, s7, v20
  04d4: s_max_i32 s6, s1, 0
  04d8: v_cmp_eq_u32_e64 s0, s7, v17
  04e0: v_cmp_eq_u32_e64 s1, s7, v18
  04e8: v_cmp_eq_u32_e32 vcc_lo, s7, v19
  04ec: v_mov_b32_e32 v21, s3
  04f0: v_writelane_b32 v5, s7, 6
  04f8: s_or_b32 s12, s1, s0
  04fc: v_or3_b32 v21, s12, vcc_lo, v21
  0504: s_bcnt1_i32_b32 s12, s0
  0508: s_bcnt1_i32_b32 s0, s1
  050c: s_bfe_u32 s1, s12, 0x180000
  0514: s_mul_i32 s1, s1, 32
  0518: s_add_u32 s1, s0, s1
  051c: s_bcnt1_i32_b32 s0, vcc_lo
  0520: s_bfe_u32 s1, s1, 0x180000
  0528: v_cmp_eq_u32_e32 vcc_lo, s6, v19
  052c: s_mul_i32 s1, s1, 32
  0530: s_add_u32 s1, s0, s1
  0534: s_bcnt1_i32_b32 s0, s3
  0538: s_bfe_u32 s1, s1, 0x180000
  0540: v_cmp_eq_u32_e64 s3, s6, v20
  0548: s_mul_i32 s1, s1, 32
  054c: s_add_u32 s0, s0, s1
  0550: v_cmp_eq_u32_e64 s1, s6, v18
  0558: v_lshl_or_b32 v22, s0, 3, 6
  0560: v_cmp_eq_u32_e64 s0, s6, v17
  0568: v_mov_b32_e32 v23, s3
  056c: s_or_b32 s12, s1, s0
  0570: v_or3_b32 v23, s12, vcc_lo, v23
  0578: s_bcnt1_i32_b32 s12, s0
  057c: s_bcnt1_i32_b32 s0, s1
  0580: s_bfe_u32 s1, s12, 0x180000
  0588: s_mul_i32 s1, s1, 32
  058c: s_add_u32 s1, s0, s1
  0590: s_bcnt1_i32_b32 s0, vcc_lo
  0594: s_bfe_u32 s1, s1, 0x180000
  059c: v_cmp_eq_u32_e32 vcc_lo, s5, v19
  05a0: s_mul_i32 s1, s1, 32
  05a4: s_add_u32 s1, s0, s1
  05a8: s_bcnt1_i32_b32 s0, s3
  05ac: s_bfe_u32 s1, s1, 0x180000
  05b4: v_cmp_eq_u32_e64 s3, s5, v20
  05bc: s_mul_i32 s1, s1, 32
  05c0: s_add_u32 s0, s0, s1
  05c4: v_cmp_eq_u32_e64 s1, s5, v18
  05cc: v_lshl_or_b32 v24, s0, 3, 4
  05d4: v_cmp_eq_u32_e64 s0, s5, v17
  05dc: v_mov_b32_e32 v25, s3
  05e0: s_or_b32 s12, s1, s0
  05e4: v_or3_b32 v25, s12, vcc_lo, v25
  05ec: s_bcnt1_i32_b32 s12, s0
  05f0: s_bcnt1_i32_b32 s0, s1
  05f4: s_bfe_u32 s1, s12, 0x180000
  05fc: s_mul_i32 s1, s1, 32
  0600: s_add_u32 s1, s0, s1
  0604: s_bcnt1_i32_b32 s0, vcc_lo
  0608: s_bfe_u32 s1, s1, 0x180000
  0610: v_cmp_eq_u32_e32 vcc_lo, s2, v19
  0614: s_mul_i32 s1, s1, 32
  0618: s_add_u32 s1, s0, s1
  061c: s_bcnt1_i32_b32 s0, s3
  0620: s_bfe_u32 s1, s1, 0x180000
  0628: v_cmp_eq_u32_e64 s3, s2, v20
  0630: s_mul_i32 s1, s1, 32
  0634: s_add_u32 s0, s0, s1
  0638: v_cmp_eq_u32_e64 s1, s2, v18
  0640: v_lshl_or_b32 v26, s0, 3, 2
  0648: v_cmp_eq_u32_e64 s0, s2, v17
  0650: v_mov_b32_e32 v17, s3
  0654: s_or_b32 s12, s1, s0
  0658: v_or3_b32 v17, s12, vcc_lo, v17
  0660: s_bcnt1_i32_b32 s12, s0
  0664: s_bcnt1_i32_b32 s0, s1
  0668: s_bfe_u32 s1, s12, 0x180000
  0670: s_mul_i32 s1, s1, 32
  0674: s_add_u32 s1, s0, s1
  0678: s_bcnt1_i32_b32 s0, vcc_lo
  067c: s_bfe_u32 s1, s1, 0x180000
  0684: s_mul_i32 s1, s1, 32
  0688: s_add_u32 s1, s0, s1
  068c: s_bcnt1_i32_b32 s0, s3
  0690: s_bfe_u32 s1, s1, 0x180000
  0698: s_mul_i32 s1, s1, 32
  069c: s_add_u32 s0, s0, s1
  06a0: s_lshl_b32 s1, s0, 3
  06a4: v_readfirstlane_b32 s0, v21
  06a8: v_max3_u32 v19, v24, v26, s1
  06b0: v_med3_u32 v18, v24, v26, s1
  06b8: v_writelane_b32 v5, s0, 7
  06c0: v_readfirstlane_b32 s0, v23
  06c4: v_max_u32_e32 v20, v22, v19
  06c8: v_min_u32_e32 v19, v22, v19
  06cc: v_writelane_b32 v5, s6, 4
  06d4: v_writelane_b32 v5, s0, 5
  06dc: v_readfirstlane_b32 s0, v25
  06e0: v_writelane_b32 v5, s5, 2
  06e8: v_writelane_b32 v5, s0, 3
  06f0: v_readfirstlane_b32 s0, v17
  06f4: v_min3_u32 v17, v24, v26, s1
  06fc: v_readfirstlane_b32 s1, v19
  0700: v_writelane_b32 v5, s2, 0
  0708: v_writelane_b32 v5, s0, 1
  0710: v_readfirstlane_b32 s0, v20
  0714: v_writelane_b32 v5, s1, 12
  071c: v_readfirstlane_b32 s1, v18
  0720: s_and_b32 s0, s0, 7
  0724: v_writelane_b32 v5, s1, 13
  072c: v_readfirstlane_b32 s1, v17
  0730: v_writelane_b32 v5, s1, 14
  0738: v_readlane_b32 s32, v5, s0
  0740: s_add_i32 s0, s0, 1
  0744: v_readlane_b32 s46, v5, s0
  074c: s_cmp_lg_u32 s46, 0
  0750: s_cbranch_scc0 0x13b                                 ; -> L_0c40
  0754: s_nop 0
L_0758:
  0758: s_cmp_lt_i32 s32, 1
  075c: s_cbranch_scc0 -386                                  ; -> L_0158
  0760: s_branch 0x153                                       ; -> L_0cb0
  0764: s_nop 0
L_0768:
  0768: s_waitcnt vmcnt(0)
  076c: v_mov_b32_e32 v17, s4
  0770: s_branch 0x12f                                       ; -> L_0c30
  0774: s_nop 0
L_0778:
  0778: v_mov_b32_e32 v24, v8
  077c: v_mov_b32_e32 v25, v10
  0780: v_mov_b32_e32 v26, v12
  0784: v_mov_b32_e32 v18, v6
  0788: v_mov_b32_e32 v19, v9
  078c: v_mov_b32_e32 v21, v11
  0790: s_waitcnt lgkmcnt(0)
  0794: v_add_f32_e32 v22, s6, v3
  0798: v_add_f32_e32 v46, s5, v2
  079c: v_add_f32_e32 v20, s4, v1
L_07a0:
  07a0: s_lshr_b32 s2, s1, 24
  07a4: s_lshl_b32 s1, s1, 7
  07a8: s_xor_b32 s4, s2, 1
  07ac: v_bfi_b32 v29, 2, s2, s30
  07b4: s_bfe_i32 s4, s4, 0x20000
  07bc: s_and_b32 s1, s1, 0x7fffff80
  07c4: s_and_b32 s5, s4, 1
  07c8: s_cmp_gt_i32 s0, 0
  07cc: v_mul_i32_i24_e64 v28, s4, s5
  07d4: s_movk_i32 s2, -128
  07d8: v_mul_i32_i24_e32 v28, 1, v28
  07dc: v_and_b32_e32 v28, 3, v28
  07e0: v_or_b32_e32 v28, 4, v28
  07e4: v_lshlrev_b32_e32 v28, 2, v28
  07e8: v_bfi_b32 v28, 60, v28, v29
  07f0: v_and_b32_e32 v29, s21, v27
  07f4: v_bfi_b32 v27, 0xffffff80, s1, v28
  0800: v_cmp_ne_u32_e32 vcc_lo, 0, v29
  0804: v_mov_b32_e32 v28, 3
  0808: s_cselect_b32 s1, exec_lo, 0
  080c: v_readfirstlane_b32 s30, v27
  0810: s_and_b32 s1, vcc_lo, s1
  0814: s_and_saveexec_b32 s1, s1
  0818: s_cbranch_execz 0xff                                 ; -> L_0c18
  081c: s_nop 0
  0820: v_mov_b32_e32 v31, -1
  0824: v_lshl_add_u32 v28, v13, 2, s2
  082c: v_mov_b32_e32 v30, s0
  0830: v_mov_b32_e32 v29, s0
  0834: s_mov_b32 s2, exec_lo
  0838: v_mov_b32_e32 v32, v31
  083c: v_mov_b32_e32 v33, v31
  0840: s_mov_b32 s12, exec_lo
  0844: s_branch 2                                           ; -> L_0850
L_0848:
  0848: s_and_b32 exec_lo, s0, s12
  084c: s_nop 0
L_0850:
  0850: s_mov_b32 s4, s3
  0854: s_brev_b32 s5, 1
  0858: s_mov_b32 s6, -1
  085c: s_mov_b32 s7, 0x890003ff                             ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  0864: v_and_b32_e32 v39, 6, v30
  0868: image_bvh_intersect_ray v[41:44], [v30,v4,v20,v46,v22,v18,v19,v21,v24,v25,v26], s[4:7]
  087c: v_add_nc_u32_e32 v14, 1, v14
  0880: v_and_b32_e32 v38, 7, v30
  0884: s_mov_b32 s4, exec_lo
  0888: v_cmp_eq_u32_e32 vcc_lo, 4, v39
  088c: v_cmpx_ne_u32_e32 4, v39
  0890: v_lshrrev_b32_e32 v15, 3, v30
  0894: v_mov_b32_e32 v16, 0
  0898: v_lshlrev_b64 v[15:16], 6, v[15:16]
  08a0: v_add_co_u32 v15, s0, v15, s22
  08a8: v_add_co_ci_u32_e64 v16, s0, s23, v16, s0
  08b0: v_or_b32_e32 v15, 48, v15
  08b4: global_load_dword v15, v[15:16], off
  08bc: v_mov_b32_e32 v16, v30
  08c0: s_mov_b32 exec_lo, s4
  08c4: v_min3_u32 v39, v31, v32, v33
  08cc: s_mov_b32 s0, exec_lo
  08d0: v_cmpx_ne_u32_e32 -1, v39
  08d4: s_cbranch_execz 38                                   ; -> L_0970
  08d8: v_med3_u32 v40, v31, v32, v33
  08e0: s_mov_b32 s4, exec_lo
  08e4: v_cmpx_ne_u32_e32 -1, v40
  08e8: s_cbranch_execz 23                                   ; -> L_0948
  08ec: s_nop 0
  08f0: v_max3_u32 v31, v31, v32, v33
  08f8: s_mov_b32 s5, exec_lo
  08fc: v_cmpx_ne_u32_e32 -1, v31
  0900: v_add_nc_u32_e32 v28, 0x80, v28
  0908: v_bfe_u32 v31, v31, 0, 29
  0910: v_and_b32_e32 v32, 0x3fc, v28
  0918: ds_write_b32 v32, v31 offset:1024
  0920: s_mov_b32 exec_lo, s5
  0924: v_add_nc_u32_e32 v28, 0x80, v28
  092c: v_bfe_u32 v31, v40, 0, 29
  0934: v_and_b32_e32 v32, 0x3fc, v28
  093c: ds_write_b32 v32, v31 offset:1024
  0944: s_nop 0
L_0948:
  0948: s_mov_b32 exec_lo, s4
  094c: v_add_nc_u32_e32 v28, 0x80, v28
  0954: v_bfe_u32 v31, v39, 0, 29
  095c: v_and_b32_e32 v32, 0x3fc, v28
  0964: ds_write_b32 v32, v31 offset:1024
  096c: s_nop 0
L_0970:
  0970: s_mov_b32 exec_lo, s0
  0974: s_and_saveexec_b32 s4, vcc_lo
  0978: s_cbranch_execz 63                                   ; -> L_0a78
  097c: s_nop 0
  0980: s_waitcnt vmcnt(0)
  0984: v_and_or_b32 v31, v42, 4, 1
  098c: v_lshlrev_b32_e32 v33, 29, v44
  0990: v_and_or_b32 v32, v43, 4, 2
  0998: v_lshlrev_b32_e32 v38, 29, v41
  099c: s_mov_b32 s5, exec_lo
  09a0: v_lshl_or_b32 v31, v31, 29, v42
  09a8: v_or3_b32 v33, v44, v33, 0x60000000                  ; 0x60000000=f16(0,512)
  09b4: v_lshl_or_b32 v34, v32, 29, v43
  09bc: v_and_or_b32 v36, v38, 0x80000000, v41               ; 0x80000000=-0f
  09c8: v_min3_u32 v37, v31, v34, v33
  09d0: v_med3_u32 v32, v31, v34, v33
  09d8: v_max3_u32 v33, v31, v34, v33
  09e0: v_min_u32_e32 v34, v36, v37
  09e4: v_max_u32_e32 v31, v36, v37
  09e8: v_cmpx_ne_u32_e32 v29, v30
  09ec: s_cbranch_execz 28                                   ; -> L_0a60
  09f0: v_med3_u32 v36, v31, v32, v33
  09f8: v_min3_u32 v35, v31, v32, v33
  0a00: v_max3_u32 v31, v31, v32, v33
  0a08: v_bfe_i32 v32, v34, 0, 29
  0a10: v_bfe_i32 v38, v36, 0, 29
  0a18: v_bfe_i32 v39, v35, 0, 29
  0a20: v_cmp_eq_u32_e64 s0, v38, v29
  0a28: v_cmp_eq_u32_e32 vcc_lo, v39, v29
  0a2c: v_cndmask_b32_e64 v33, -1, v31, s0
  0a34: v_cmp_eq_u32_e64 s0, v32, v29
  0a3c: v_cndmask_b32_e32 v29, v33, v36, vcc_lo
  0a40: s_or_b32 vcc_lo, s0, vcc_lo
  0a44: v_cndmask_b32_e64 v32, -1, v36, s0
  0a4c: v_cndmask_b32_e32 v31, -1, v31, vcc_lo
  0a50: v_mov_b32_e32 v33, -1
  0a54: v_cndmask_b32_e64 v34, v29, v35, s0
  0a5c: s_nop 0
L_0a60:
  0a60: s_mov_b32 exec_lo, s5
  0a64: v_bfe_i32 v35, v34, 0, 29
  0a6c: v_cmp_gt_i32_e32 vcc_lo, -1, v34
  0a70: v_cndmask_b32_e32 v29, v30, v35, vcc_lo
  0a74: v_mov_b32_e32 v30, v35
L_0a78:
  0a78: s_andn2_b32 exec_lo, s4, exec_lo
  0a7c: s_cbranch_execz 34                                   ; -> L_0b08
  0a80: v_mov_b32_e32 v31, -1
  0a84: s_mov_b32 s5, exec_lo
  0a88: v_cmpx_ne_u32_e32 7, v38
  0a8c: s_cbranch_execz 24                                   ; -> L_0af0
  0a90: v_cmp_eq_u32_e32 vcc_lo, 0, v38
  0a94: s_waitcnt vmcnt(0)
  0a98: v_lshrrev_b32_e32 v31, 7, v15
  0a9c: v_cndmask_b32_e64 v32, 0, 1, vcc_lo
  0aa4: v_and_b32_e32 v31, v31, v32
  0aa8: v_bfe_i32 v32, v27, 2, 2
  0ab0: v_cmp_ne_u32_e32 vcc_lo, 0, v31
  0ab4: v_mul_i32_i24_sdwa v32, sext(v42), v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0abc: v_cndmask_b32_e64 v31, -1, 1, vcc_lo
  0ac4: v_cmp_lt_i32_e32 vcc_lo, -1, v32
  0ac8: v_or_b32_e32 v31, v31, v30
  0acc: v_rcp_f32_e32 v30, v42
  0ad0: v_mul_legacy_f32_e32 v30, v30, v41
  0ad4: v_cmp_le_f32_e64 s0, 0, v30
  0adc: s_and_b32 s0, s0, vcc_lo
  0ae0: v_cmp_lt_f32_e32 vcc_lo, v30, v4
  0ae4: s_and_b32 vcc_lo, vcc_lo, s0
  0ae8: v_cndmask_b32_e32 v7, v7, v16, vcc_lo
  0aec: v_cndmask_b32_e32 v4, v4, v30, vcc_lo
L_0af0:
  0af0: s_mov_b32 exec_lo, s5
  0af4: v_mov_b32_e32 v30, v31
  0af8: v_mov_b32_e32 v31, -1
  0afc: v_mov_b32_e32 v33, -1
  0b00: v_mov_b32_e32 v32, -1
  0b04: s_nop 0
L_0b08:
  0b08: s_mov_b32 exec_lo, s4
  0b0c: v_cmp_lt_i32_e32 vcc_lo, 0, v30
  0b10: v_cmp_gt_i32_e64 s0, 0, v28
  0b18: s_or_b32 s0, vcc_lo, s0
  0b1c: s_xor_b32 s0, s0, -1
  0b20: s_and_saveexec_b32 s0, s0
  0b24: s_cbranch_execz 44                                   ; -> L_0bd8
  0b28: v_and_b32_e32 v30, 0x3fc, v28
  0b30: v_mov_b32_e32 v35, -1
  0b34: s_mov_b32 s4, exec_lo
  0b38: ds_wrxchg_rtn_b32 v30, v30, v35 offset:1024
  0b40: s_waitcnt lgkmcnt(0)
  0b44: v_cmpx_lt_i32_e32 0, v30
  0b48: v_bfe_i32 v35, v30, 2, 1
  0b50: v_add_nc_u32_e32 v28, 0xffffff80, v28
  0b58: v_bfi_b32 v29, v35, v30, v29
  0b60: s_andn2_b32 exec_lo, s4, exec_lo
  0b64: s_cbranch_execz 28                                   ; -> L_0bd8
  0b68: s_mov_b32 s5, exec_lo
  0b6c: v_cmpx_eq_u32_e32 0, v17
  0b70: s_cbranch_execz 15                                   ; -> L_0bb0
  0b74: s_nop 0
  0b78: v_mov_b32_e32 v35, s25
  0b7c: v_mov_b32_e32 v37, s27
  0b80: v_mov_b32_e32 v34, s24
  0b84: v_mov_b32_e32 v36, s26
  0b88: global_load_dword v17, v[34:35], off
  0b90: global_load_dword v30, v[36:37], off
  0b98: s_waitcnt vmcnt(1)
  0b9c: v_lshrrev_b32_e32 v17, 6, v17
  0ba0: s_waitcnt vmcnt(0)
  0ba4: v_lshrrev_b32_e32 v30, 2, v30
  0ba8: v_sub_nc_u32_e32 v17, v17, v30
  0bac: s_nop 0
L_0bb0:
  0bb0: s_mov_b32 exec_lo, s5
  0bb4: v_lshrrev_b32_e32 v30, 3, v29
  0bb8: v_sub_nc_u32_e32 v30, v30, v17
  0bbc: v_lshlrev_b32_e32 v30, 2, v30
  0bc0: v_add_co_u32 v34, s5, v30, s22
  0bc8: v_add_co_ci_u32_e64 v35, s5, 0, s23, s5
  0bd0: global_load_dword v30, v[34:35], off
L_0bd8:
  0bd8: s_mov_b32 exec_lo, s0
  0bdc: v_cmp_lt_u32_e32 vcc_lo, 0xfffe, v14
  0be4: s_waitcnt vmcnt(0)
  0be8: v_cmp_gt_i32_e64 s0, 1, v30
  0bf0: v_cndmask_b32_e64 v34, 0, -1, vcc_lo
  0bf8: s_or_b32 s0, s0, vcc_lo
  0bfc: s_and_saveexec_b32 s0, s0
  0c00: s_andn2_b32 s12, s12, exec_lo
  0c04: s_cbranch_scc1 -240                                  ; -> L_0848
  0c08: s_mov_b32 exec_lo, s2
  0c0c: v_cmp_eq_u32_e32 vcc_lo, -1, v34
  0c10: v_cndmask_b32_e64 v28, 3, 0, vcc_lo
L_0c18:
  0c18: s_mov_b32 exec_lo, s1
  0c1c: v_cmp_eq_u32_e32 vcc_lo, 0, v28
  0c20: v_mov_b32_e32 v17, s20
  0c24: s_not_b32 s0, vcc_lo
  0c28: s_and_b32 s29, s29, s0
  0c2c: s_nop 0
L_0c30:
  0c30: v_readfirstlane_b32 s4, v17
  0c34: s_mov_b32 s46, 0
  0c38: s_cmp_lg_u32 s46, 0
  0c3c: s_cbranch_scc1 -314                                  ; -> L_0758
L_0c40:
  0c40: v_mov_b32_e32 v17, s31
  0c44: s_nop 0
L_0c48:
  0c48: v_cmp_gt_i32_e32 vcc_lo, 1, v17
  0c4c: v_readfirstlane_b32 s31, v17
  0c50: s_cbranch_vccnz 17                                   ; -> L_0c98
  0c54: s_nop 0
  0c58: v_add_nc_u32_e32 v17, -2, v17
  0c5c: v_lshlrev_b32_e32 v18, 2, v17
  0c60: ds_read2_b32 v[18:19], v18 offset1:1
  0c68: s_waitcnt lgkmcnt(0)
  0c6c: v_and_b32_e32 v19, s29, v19
  0c70: v_cmp_ne_u32_e32 vcc_lo, 0, v19
  0c74: v_readfirstlane_b32 s46, v19
  0c78: s_cbranch_vccz -13                                   ; -> L_0c48
  0c7c: s_nop 0
  0c80: v_readfirstlane_b32 s32, v18
  0c84: v_readfirstlane_b32 s31, v17
  0c88: s_cmp_lt_i32 s32, 1
  0c8c: s_cbranch_scc0 -718                                  ; -> L_0158
  0c90: s_branch 7                                           ; -> L_0cb0
  0c94: s_nop 0
L_0c98:
  0c98: s_mov_b32 s32, -1
  0c9c: s_mov_b32 s46, 0
  0ca0: s_cmp_lt_i32 s32, 1
  0ca4: s_cbranch_scc0 -724                                  ; -> L_0158
  0ca8: s_branch 1                                           ; -> L_0cb0
L_0cac:
  0cac: v_mov_b32_e32 v14, v7
L_0cb0:
  0cb0: v_cmp_ne_u32_e32 vcc_lo, 0, v7
  0cb4: v_cmp_lt_u32_e64 s0, 0xfffe, v14
  0cc0: v_add_f32_e32 v1, 0x3d23d70a, v4                     ; 0x3d23d70a=0.04f
  0cc8: s_or_b32 vcc_lo, s0, vcc_lo
  0ccc: v_cndmask_b32_e32 v1, 0x7f7fffff, v1, vcc_lo
L_0cd4:
  0cd4: s_mov_b32 exec_lo, s28
  0cd8: s_nop 0
  0cdc: s_nop 0
  0ce0: buffer_store_dword v1, v0, s[8:11], 0 idxen
  0ce8: s_endpgm
