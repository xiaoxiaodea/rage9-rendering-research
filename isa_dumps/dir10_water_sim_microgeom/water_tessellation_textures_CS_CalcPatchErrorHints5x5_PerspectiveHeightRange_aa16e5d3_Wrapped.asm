; ============================================================================
; SHADER: water_tessellation_textures:CS_CalcPatchErrorHints5x5_PerspectiveHeightRange_aa16e5d3_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x6d4 (1388B, header) | INSNS: 261 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x490 (1168) reg= 13 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 96 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 10 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 14 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 14 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=99 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=67 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=100 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=46 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=14 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=14 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=96 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x008
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s3, 0
  000c: v_cmp_eq_u32_e64 s0, 0, v1
  0014: s_load_dwordx8 s[8:15], s[2:3], null
  001c: s_and_saveexec_b32 s1, s0
  0020: v_lshlrev_b32_e32 v2, 2, v0
  0024: v_mov_b32_e32 v3, 0
  0028: ds_write_b32 v2, v3
  0030: s_mov_b32 exec_lo, s1
  0034: s_load_dwordx4 s[24:27], s[2:3], 96
  003c: s_mul_i32 s6, s6, 28
  0040: v_add_nc_u32_e32 v4, s6, v0
  0044: s_waitcnt lgkmcnt(0)
  0048: s_buffer_load_dwordx4 s[28:31], s[24:27], null
  0050: s_buffer_load_dwordx8 s[16:23], s[24:27], 32
  0058: s_waitcnt lgkmcnt(0)
  005c: v_cvt_f32_u32_e32 v2, s16
  0060: s_sub_i32 s5, 0, s16
  0064: v_rcp_iflag_f32_e32 v2, v2
  0068: v_mul_legacy_f32_e32 v2, 0x4f7ffffe, v2
  0070: v_cvt_u32_f32_e32 v2, v2
  0074: v_readfirstlane_b32 s1, v2
  0078: s_mul_i32 s5, s5, s1
  007c: s_mul_hi_u32 s5, s1, s5
  0080: s_add_i32 s1, s1, s5
  0084: s_mov_b32 s5, 0
  0088: v_mul_hi_u32 v2, v4, s1
  0090: v_mul_lo_u32 v3, v2, s16
  0098: v_add_nc_u32_e32 v5, 1, v2
  009c: v_sub_nc_u32_e32 v3, v4, v3
  00a0: v_cmp_le_u32_e32 vcc_lo, s16, v3
  00a4: v_subrev_nc_u32_e32 v6, s16, v3
  00a8: v_cndmask_b32_e32 v7, v2, v5, vcc_lo
  00ac: v_cndmask_b32_e32 v3, v3, v6, vcc_lo
  00b0: v_add_nc_u32_e32 v6, 1, v7
  00b4: v_cmp_le_u32_e32 vcc_lo, s16, v3
  00b8: v_subrev_nc_u32_e32 v5, s16, v3
  00bc: v_cndmask_b32_e32 v2, v7, v6, vcc_lo
  00c0: v_cndmask_b32_e32 v5, v3, v5, vcc_lo
  00c4: v_cmp_gt_u32_e32 vcc_lo, s18, v4
  00c8: v_add_nc_u32_e32 v3, s21, v2
  00cc: v_add_nc_u32_e32 v2, s20, v5
  00d0: v_sub_nc_u32_e32 v6, 0xfffffff, v3
  00d8: v_sub_nc_u32_e32 v5, 0xfffffff, v2
  00e0: v_subrev_nc_u32_e32 v7, s19, v3
  00e4: v_subrev_nc_u32_e32 v8, s19, v2
  00e8: v_add_nc_u32_e32 v6, s17, v6
  00ec: v_add_nc_u32_e32 v5, s16, v5
  00f0: v_or_b32_e32 v7, v7, v8
  00f4: v_subrev_nc_u32_e32 v6, s19, v6
  00f8: v_subrev_nc_u32_e32 v5, s19, v5
  00fc: v_or3_b32 v5, v7, v5, v6
  0104: v_mul_lo_u32 v6, s22, v2
  010c: v_mul_lo_u32 v7, s22, v3
  0114: v_and_b32_e32 v5, 0x8000000, v5
  011c: v_subrev_nc_u32_e32 v4, s30, v6
  0120: v_cmp_eq_u32_e64 s1, 0, v5
  0128: v_subrev_nc_u32_e32 v5, s31, v7
  012c: s_and_b32 s29, s1, vcc_lo
  0130: s_and_b32 s1, s0, s29
  0134: s_and_saveexec_b32 s1, s1
  0138: s_cbranch_execz 22                                   ; -> L_0194
  013c: v_add_nc_u32_e32 v6, s22, v4
  0140: v_add_nc_u32_e32 v7, s22, v5
  0144: image_load v8, v[4:5], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  014c: image_load v9, [v6,v5], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0158: image_load v10, [v4,v7], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0164: image_load v6, v[6:7], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  016c: v_lshlrev_b32_e32 v7, 4, v0
  0170: s_waitcnt vmcnt(3)
  0174: ds_write_b32 v7, v8 offset:112
  017c: s_waitcnt vmcnt(1)
  0180: ds_write2_b32 v7, v9, v10 offset0:29 offset1:30
  0188: s_waitcnt vmcnt(0)
  018c: ds_write_b32 v7, v6 offset:124
L_0194:
  0194: s_mov_b32 exec_lo, s1
  0198: s_waitcnt lgkmcnt(0)
  019c: s_barrier
  01a0: s_and_saveexec_b32 s30, s29
  01a4: s_cbranch_execz 0x9d                                 ; -> L_041c
  01a8: v_mul_hi_u32 v6, 0xaaaaaaab, v1                      ; 0xaaaaaaab=f16(-0.052094,-0.052063)
  01b4: v_lshl_add_u32 v10, v0, 4, 0x70
  01c0: v_cvt_f32_u32_e32 v11, s22
  01c4: s_mov_b32 s1, exec_lo
  01c8: v_lshrrev_b32_e32 v8, 2, v6
  01cc: v_lshlrev_b32_e32 v6, 1, v8
  01d0: v_add_nc_u32_e32 v5, v8, v5
  01d4: v_lshl_add_u32 v6, v8, 2, v6
  01dc: v_sub_nc_u32_e32 v9, v1, v6
  01e0: ds_read2_b32 v[6:7], v10 offset0:1 offset1:2
  01e8: v_add_nc_u32_e32 v4, v9, v4
  01ec: v_add_nc_u32_e32 v12, v8, v9
  01f0: image_load v19, v[4:5], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  01f8: v_cmpx_lt_u32_e32 s22, v12
  01fc: s_cbranch_execz 18                                   ; -> L_0248
  0200: v_sub_nc_u32_e32 v9, s22, v9
  0204: v_rcp_f32_e32 v14, v11
  0208: v_sub_nc_u32_e32 v8, s22, v8
  020c: ds_read_b32 v10, v10 offset:12
  0214: v_cvt_f32_u32_e32 v12, v9
  0218: v_cvt_f32_u32_e32 v8, v8
  021c: v_mul_legacy_f32_e32 v9, v12, v14
  0220: v_mul_legacy_f32_e32 v15, v8, v14
  0224: s_waitcnt lgkmcnt(1)
  0228: v_mul_legacy_f32_e32 v9, v7, v9
  022c: v_fma_f32 v7, -v12, v14, 1.0
  0234: v_fmac_f32_e32 v9, v6, v15
  0238: v_fmac_f32_e64 v7, -v8, v14
  0240: s_waitcnt lgkmcnt(0)
  0244: v_fmac_f32_e32 v9, v10, v7
L_0248:
  0248: s_andn2_b32 exec_lo, s1, exec_lo
  024c: s_cbranch_execz 16                                   ; -> L_0290
  0250: v_rcp_f32_e32 v11, v11
  0254: v_cvt_f32_u32_e32 v12, v9
  0258: ds_read_b32 v10, v10
  0260: v_mul_legacy_f32_e32 v9, v12, v11
  0264: s_waitcnt lgkmcnt(1)
  0268: v_mul_legacy_f32_e32 v9, v6, v9
  026c: v_cvt_f32_u32_e32 v6, v8
  0270: v_mul_legacy_f32_e32 v8, v6, v11
  0274: v_fmac_f32_e32 v9, v7, v8
  0278: v_fma_f32 v8, -v12, v11, 1.0
  0280: v_fmac_f32_e64 v8, -v6, v11
  0288: s_waitcnt lgkmcnt(0)
  028c: v_fmac_f32_e32 v9, v10, v8
L_0290:
  0290: s_mov_b32 exec_lo, s1
  0294: s_load_dwordx4 s[12:15], s[4:5], 0x1240
  029c: s_lshl_b32 s4, s28, 3
  02a0: v_cvt_f32_u32_e32 v4, v4
  02a4: s_or_b32 s1, s4, 3
  02a8: s_or_b32 s4, s4, 1
  02ac: s_lshl_b32 s1, s1, 4
  02b0: s_lshl_b32 s4, s4, 4
  02b4: v_cvt_f32_u32_e32 v5, v5
  02b8: s_waitcnt vmcnt(0)
  02bc: v_sub_f32_e32 v9, v9, v19
  02c0: v_and_b32_e32 v1, 0x7fffffff, v9
  02c8: s_waitcnt lgkmcnt(0)
  02cc: s_buffer_load_dwordx4 s[4:7], s[12:15], s4
  02d4: s_buffer_load_dword s1, s[12:15], s1
  02dc: s_buffer_load_dwordx4 s[16:19], s[12:15], 0x348
  02e4: s_waitcnt lgkmcnt(0)
  02e8: v_mov_b32_e32 v6, s6
  02ec: v_fma_f32 v4, s1, v4, s4
  02f4: s_buffer_load_dwordx4 s[20:23], s[12:15], 0x300
  02fc: s_buffer_load_dwordx8 s[4:11], s[12:15], 0x320
  0304: v_fmac_f32_e32 v6, s1, v5
  0308: s_mov_b32 s1, exec_lo
  030c: s_waitcnt lgkmcnt(0)
  0310: v_mul_legacy_f32_e32 v6, s21, v6
  0314: v_mov_b32_e32 v5, s23
  0318: v_mul_legacy_f32_e64 v8, |v9|, s9
  0320: v_fmac_f32_e32 v6, s20, v4
  0324: v_fma_f32 v4, s22, s17, v5
  032c: v_add_f32_e32 v10, v6, v4
  0330: v_fma_f32 v4, s22, s18, v5
  0338: v_fma_f32 v11, s10, v10, s11
  0340: v_add_f32_e32 v6, v6, v4
  0344: v_fma_f32 v4, s6, v10, s7
  034c: v_fmac_f32_e64 v11, |v9|, s9
  0354: v_fma_f32 v7, s6, v6, s7
  035c: v_fmac_f32_e64 v4, |v9|, s5
  0364: v_fmac_f32_e64 v7, |v9|, s5
  036c: v_mov_b32_e32 v9, 0
  0370: v_cmpx_gt_f32_e32 0, v7
  0374: v_fma_f32 v6, s10, v6, s11
  037c: v_add_f32_e32 v6, v8, v6
  0380: v_cmp_gt_f32_e64 s4, |v7|, |v6|
  0388: v_cndmask_b32_e64 v9, 0, -1, s4
  0390: s_mov_b32 exec_lo, s1
  0394: v_cmp_eq_u32_e64 s1, -1, v9
  039c: v_mov_b32_e32 v6, 0
  03a0: s_xor_b32 s1, s1, -1
  03a4: s_and_saveexec_b32 s8, s1
  03a8: s_cbranch_execz 24                                   ; -> L_040c
  03ac: v_cmp_lt_f32_e64 s1, 0, v4
  03b4: v_cmp_gt_f32_e64 s10, |v4|, |v11|
  03bc: v_mov_b32_e32 v6, 0
  03c0: s_and_b32 s1, s1, s10
  03c4: s_xor_b32 s1, s1, -1
  03c8: s_and_saveexec_b32 s9, s1
  03cc: s_cbranch_execz 15                                   ; -> L_040c
  03d0: s_buffer_load_dwordx4 s[4:7], s[12:15], 0x310
  03d8: v_cmp_gt_f32_e64 s1, 0, v4
  03e0: s_and_b32 s1, s1, s10
  03e4: v_cndmask_b32_e64 v4, v11, s19, s1
  03ec: v_rcp_f32_e32 v5, v4
  03f0: s_waitcnt lgkmcnt(0)
  03f4: v_fma_f32 v4, s6, -v4, s7
  03fc: v_fmac_f32_e32 v4, s5, v1
  0400: v_mul_legacy_f32_e64 v1, v4, v5 div:2
  0408: v_mul_legacy_f32_e32 v6, s16, v1
L_040c:
  040c: s_mov_b32 exec_lo, s8
  0410: v_lshlrev_b32_e32 v1, 2, v0
  0414: ds_max_u32 v1, v6
L_041c:
  041c: s_mov_b32 exec_lo, s30
  0420: s_waitcnt lgkmcnt(0)
  0424: s_barrier
  0428: s_and_saveexec_b32 s0, s0
  042c: s_cbranch_execz 1                                    ; -> L_0434
  0430: s_branch 1                                           ; -> L_0438
L_0434:
  0434: s_endpgm
L_0438:
  0438: s_load_dwordx8 s[4:11], s[2:3], 32
  0440: s_load_dwordx8 s[12:19], s[2:3], 64
  0448: s_and_saveexec_b32 s20, s29
  044c: s_cbranch_execz 43                                   ; -> L_04fc
  0450: v_lshlrev_b32_e32 v0, 2, v0
  0454: s_buffer_load_dwordx4 s[0:3], s[24:27], 16
  045c: s_buffer_load_dword s21, s[24:27], 60
  0464: v_mov_b32_e32 v4, 0x80
  046c: ds_read_b32 v0, v0
  0474: s_waitcnt lgkmcnt(0)
  0478: v_add_nc_u32_e32 v9, s0, v2
  047c: v_add_nc_u32_e32 v10, s1, v3
  0480: v_cmp_lt_f32_e64 s0, s21, v0
  0488: v_subrev_f32_e32 v0, s21, v0
  048c: v_cndmask_b32_e64 v5, 0, 1, s0
  0494: s_mov_b32 s0, exec_lo
  0498: v_mov_b32_e32 v6, v5
  049c: v_mov_b32_e32 v7, v5
  04a0: v_mov_b32_e32 v8, v5
  04a4: image_store v[5:8], v[9:10], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  04ac: v_cmpx_le_f32_e32 0, v0
  04b0: s_cbranch_execz 10                                   ; -> L_04dc
  04b4: s_buffer_load_dword s1, s[24:27], 80
  04bc: s_waitcnt lgkmcnt(0)
  04c0: v_rcp_f32_e32 v1, s1
  04c4: v_mul_legacy_f32_e32 v0, v0, v1
  04c8: v_min_f32_e32 v0, 1.0, v0
  04cc: v_sub_f32_e32 v0, 1.0, v0
  04d0: v_mul_legacy_f32_e32 v0, 0x42fe0000, v0              ; 0x42fe0000=127f
  04d8: v_cvt_u32_f32_e32 v4, v0
L_04dc:
  04dc: s_mov_b32 exec_lo, s0
  04e0: v_mov_b32_e32 v7, v4
  04e4: v_mov_b32_e32 v6, v4
  04e8: v_mov_b32_e32 v5, v4
  04ec: v_add_nc_u32_e32 v1, s3, v3
  04f0: v_add_nc_u32_e32 v0, s2, v2
  04f4: image_store v[4:7], v[0:1], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_04fc:
  04fc: s_andn2_b32 exec_lo, s20, exec_lo
  0500: s_cbranch_execz -52                                  ; -> L_0434
  0504: s_and_saveexec_b32 s0, vcc_lo
  0508: s_cbranch_execz -54                                  ; -> L_0434
  050c: s_buffer_load_dwordx4 s[0:3], s[24:27], 16
  0514: v_mov_b32_e32 v4, 0
  0518: v_mov_b32_e32 v5, 0
  051c: v_mov_b32_e32 v6, 0
  0520: v_mov_b32_e32 v7, 0
  0524: v_mov_b32_e32 v8, 0x80
  052c: v_mov_b32_e32 v9, 0x80
  0534: v_mov_b32_e32 v10, 0x80
  053c: v_mov_b32_e32 v11, 0x80
  0544: s_waitcnt lgkmcnt(0)
  0548: v_add_nc_u32_e32 v0, s0, v2
  054c: v_add_nc_u32_e32 v1, s1, v3
  0550: v_add_nc_u32_e32 v2, s2, v2
  0554: v_add_nc_u32_e32 v3, s3, v3
  0558: image_store v[4:7], v[0:1], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0560: image_store v[8:11], v[2:3], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0568: s_endpgm
