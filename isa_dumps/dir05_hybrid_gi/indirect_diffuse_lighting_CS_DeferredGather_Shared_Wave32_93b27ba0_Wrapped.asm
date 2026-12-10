; ============================================================================
; SHADER: indirect_diffuse_lighting:CS_DeferredGather_Shared_Wave32_93b27ba0_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x20f0 (8072B, header) | INSNS: 1565 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (11 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0e0 (224) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2b0 (688) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2f0 (752) reg= 60 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x3b0 (944) reg=  9 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=355 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=331 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=374 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 10 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 44 stride=4 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=  3 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=347 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=143 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=327 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=325 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=353 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=360 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=346 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=9 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=355 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=331 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=374 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=44 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=0 tbl_off=0x038
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
;   slot= 0 type=sampler_heap   sgpr=s7..s7 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s6, s5
  0008: s_mov_b32 s7, 0
  000c: v_lshl_add_u32 v2, s8, 3, v0
  0014: s_load_dwordx4 s[28:31], s[6:7], 0x100
  001c: v_lshl_add_u32 v3, s9, 2, v1
  0024: v_cvt_f32_u32_e32 v0, v2
  0028: v_cvt_f32_u32_e32 v1, v3
  002c: s_waitcnt lgkmcnt(0)
  0030: s_buffer_load_dwordx4 s[20:23], s[28:31], null
  0038: s_waitcnt lgkmcnt(0)
  003c: v_cmp_le_f32_e32 vcc_lo, s20, v0
  0040: v_cmp_le_f32_e64 s0, s21, v1
  0048: s_or_b32 s0, vcc_lo, s0
  004c: s_xor_b32 s0, s0, -1
  0050: s_and_saveexec_b32 s0, s0
  0054: s_cbranch_execz 0x7cb                                ; -> L_1f84
  0058: s_load_dwordx4 s[0:3], s[6:7], 64
  0060: s_load_dwordx8 s[8:15], s[6:7], 96
  0068: v_add_f32_e32 v4, 0.5, v1
  006c: v_add_f32_e32 v5, 0.5, v0
  0070: s_load_dwordx4 s[24:27], s[6:7], 0xc0
  0078: s_buffer_load_dword s5, s[28:31], 0x144
  0080: v_mul_f32_e32 v4, s23, v4
  0084: v_mul_f32_e32 v5, s22, v5
  0088: s_waitcnt lgkmcnt(0)
  008c: s_buffer_load_dwordx4 s[16:19], s[0:3], 40
  0094: s_buffer_load_dwordx4 s[36:39], s[0:3], 68
  009c: s_buffer_load_dwordx4 s[20:23], s[0:3], 16
  00a4: s_buffer_load_dwordx4 s[32:35], s[0:3], 28
  00ac: s_and_b32 s5, s5, 1
  00b0: s_cmp_eq_u32 s5, 0
  00b4: s_mov_b32 s5, 0
  00b8: s_waitcnt lgkmcnt(0)
  00bc: v_mul_f32_e32 v4, s37, v4
  00c0: v_mul_f32_e32 v5, s36, v5
  00c4: v_add_f32_e64 v9, s38, s38
  00cc: v_cvt_i32_f32_e32 v12, v4
  00d0: v_cvt_i32_f32_e32 v11, v5
  00d4: v_add_f32_e64 v5, s39, s39
  00dc: v_cvt_f32_u32_e32 v4, v12
  00e0: v_cvt_f32_u32_e32 v7, v11
  00e4: v_add_f32_e32 v4, 0.5, v4
  00e8: v_fma_f32 v10, -v5, v4, 1.0
  00f0: v_add_f32_e32 v4, 0.5, v7
  00f4: v_fma_f32 v5, v10, s33, s34
  00fc: v_fma_f32 v6, v9, v4, -1.0
  0104: v_fma_f32 v4, v10, s21, s22
  010c: v_fma_f32 v7, v10, s17, s18
  0114: v_fmac_f32_e32 v5, s32, v6
  0118: v_fmac_f32_e32 v4, s20, v6
  011c: v_fmac_f32_e32 v7, s16, v6
  0120: s_cbranch_scc0 6                                     ; -> L_013c
  0124: s_load_dwordx8 s[16:23], s[4:5], 0xac0
  012c: s_waitcnt lgkmcnt(0)
  0130: image_load v6, v[11:12], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0138: s_branch 9                                           ; -> L_0160
L_013c:
  013c: s_load_dwordx8 s[16:23], s[4:5], 0xbc0
  0144: s_waitcnt lgkmcnt(0)
  0148: image_load v6, v[11:12], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0150: s_waitcnt vmcnt(0)
  0154: v_and_b32_e32 v6, 0x7fffffff, v6
  015c: s_nop 0
L_0160:
  0160: image_load v8, v[2:3], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0168: v_mov_b32_e32 v11, -1
  016c: v_mov_b32_e32 v17, 0
  0170: v_mov_b32_e32 v23, 0
  0174: v_mov_b32_e32 v31, -1.0
  0178: s_mov_b32 s42, exec_lo
  017c: v_mov_b32_e32 v13, v11
  0180: v_mov_b32_e32 v18, v11
  0184: v_mov_b32_e32 v21, v17
  0188: v_mov_b32_e32 v20, v23
  018c: s_waitcnt vmcnt(0)
  0190: v_cmpx_ne_u32_e32 -1, v8
  0194: s_cbranch_execz 0x740                                ; -> L_1e98
  0198: s_buffer_load_dwordx2 s[0:1], s[0:3], 8
  01a0: v_fma_mix_f32 v10, v8, 2.0, -1.0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  01a8: v_and_b32_e32 v13, 0x7fffffff, v10
  01b0: s_waitcnt lgkmcnt(0)
  01b4: v_add_f32_e64 v9, s1, 1.0
  01bc: v_sub_f32_e32 v6, v9, v6
  01c0: v_fma_mix_f32 v9, v8, 2.0, -1.0 op_sel_hi:[1,0,0]
  01c8: v_rcp_f32_e32 v6, v6
  01cc: v_sub_f32_e64 v8, 1.0, |v9|
  01d4: v_and_b32_e32 v12, 0x7fffffff, v9
  01dc: v_sub_f32_e64 v8, v8, |v10|
  01e4: v_mul_legacy_f32_e32 v14, s0, v6
  01e8: v_sub_f32_e64 v11, 1.0, |v8|
  01f0: s_mov_b32 s0, exec_lo
  01f4: v_mul_legacy_f32_e32 v6, v14, v4
  01f8: v_mul_legacy_f32_e32 v5, v14, v5
  01fc: v_mul_legacy_f32_e32 v7, v14, v7
  0200: v_mov_b32_e32 v4, 0
  0204: v_cmpx_lg_f32_e32 0, v11
  0208: v_rcp_f32_e32 v15, v11
  020c: v_sub_f32_e32 v12, v13, v12
  0210: v_fma_f32 v4, v12, v15, 1.0
  0218: v_mul_legacy_f32_e32 v4, 0x3f490fdb, v4              ; 0x3f490fdb=0.7853982f
  0220: s_mov_b32 exec_lo, s0
  0224: s_load_dwordx8 s[8:15], s[6:7], 0x80
  022c: v_fma_f32 v13, -v11, v11, 1.0
  0234: v_cmp_gt_f32_e32 vcc_lo, 0, v9
  0238: s_waitcnt lgkmcnt(0)
  023c: image_load v12, v[2:3], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0244: v_mul_legacy_f32_e32 v2, 0.15915494, v4
  0248: s_load_dwordx4 s[8:11], s[4:5], 0x380
  0250: v_fma_f32 v3, -v11, v11, 2.0
  0258: s_mov_b32 s13, exec_lo
  025c: s_mov_b32 s15, 0
  0260: v_trunc_f32_e32 v2, v2
  0264: v_sqrt_f32_e32 v14, v3
  0268: v_fma_f32 v2, v4, 0.15915494, -v2
  0270: v_cos_f32_e32 v4, v2
  0274: v_mul_legacy_f32_e32 v3, v14, v11
  0278: v_sin_f32_e32 v2, v2
  027c: s_waitcnt lgkmcnt(0)
  0280: s_buffer_load_dwordx4 s[0:3], s[8:11], 0x4b0
  0288: s_buffer_load_dword s12, s[8:11], 0x50c
  0290: v_and_b32_e32 v11, 0x7fffffff, v4
  0298: v_cndmask_b32_e64 v4, v11, -|v4|, vcc_lo
  02a0: v_cmp_gt_f32_e32 vcc_lo, 0, v10
  02a4: v_and_b32_e32 v15, 0x7fffffff, v2
  02ac: v_and_b32_e32 v10, 0x7fffffff, v13
  02b4: v_cndmask_b32_e64 v9, v15, -|v2|, vcc_lo
  02bc: v_cmp_gt_f32_e32 vcc_lo, 0, v8
  02c0: v_mul_legacy_f32_e32 v2, v4, v3
  02c4: v_mul_legacy_f32_e32 v4, v9, v3
  02c8: v_cndmask_b32_e64 v3, v10, -|v13|, vcc_lo
  02d0: s_waitcnt vmcnt(0)
  02d4: v_fma_f32 v9, v12, v4, v5
  02dc: v_fma_f32 v8, v12, v3, v7
  02e4: v_fma_f32 v10, v12, v2, v6
  02ec: s_waitcnt lgkmcnt(0)
  02f0: v_fma_f32 v13, s3, v9, s1
  02f8: v_fma_f32 v14, s12, v8, s2
  0300: v_fma_f32 v12, s3, v10, s0
  0308: s_mov_b32 s12, exec_lo
  030c: s_branch 18                                          ; -> L_0358
L_0310:
  0310: s_and_b32 exec_lo, s0, s13
  0314: s_add_i32 s15, s15, 1
  0318: s_lshl_b32 s0, s15, 4
  031c: s_add_i32 s1, s0, 0x4b0
  0324: s_add_i32 s14, s0, 0x50c
  032c: s_buffer_load_dwordx4 s[0:3], s[8:11], s1
  0334: s_buffer_load_dword s14, s[8:11], s14
  033c: s_waitcnt lgkmcnt(0)
  0340: v_fma_f32 v12, s3, v10, s0
  0348: v_fma_f32 v13, s3, v9, s1
  0350: v_fma_f32 v14, s14, v8, s2
L_0358:
  0358: v_cmp_gt_f32_e64 s0, |v12|, 1.0
  0360: v_cmp_gt_f32_e64 s2, |v13|, 1.0
  0368: s_mov_b32 null, 0
  036c: v_cmp_gt_f32_e64 s1, |v14|, 1.0
  0374: v_mov_b32_e32 v11, s15
  0378: v_mov_b32_e32 v15, 0
  037c: s_or_b32 s0, s0, s2
  0380: s_or_b32 s0, s0, s1
  0384: s_and_saveexec_b32 s0, s0
  0388: s_cbranch_execz 9                                    ; -> L_03b0
  038c: s_nop 0
  0390: s_buffer_load_dword s1, s[8:11], 0x72c
  0398: s_waitcnt lgkmcnt(0)
  039c: s_add_i32 s1, s1, -1
  03a0: s_cmp_gt_u32 s1, s15
  03a4: s_cselect_b32 s1, -1, 0
  03a8: v_mov_b32_e32 v15, s1
  03ac: s_nop 0
L_03b0:
  03b0: s_mov_b32 exec_lo, s0
  03b4: v_cmp_eq_u32_e32 vcc_lo, -1, v15
  03b8: s_xor_b32 s0, vcc_lo, -1
  03bc: s_and_saveexec_b32 s0, s0
  03c0: s_andn2_b32 s13, s13, exec_lo
  03c4: s_cbranch_scc1 -46                                   ; -> L_0310
  03c8: s_mov_b32 exec_lo, s12
  03cc: v_fma_f32 v15, v12, 0.5, 0.5
  03d4: v_fma_f32 v12, v13, 0.5, 0.5
  03dc: v_fma_f32 v13, v14, 0.5, 0.5
  03e4: v_cmp_lt_f32_e32 vcc_lo, 1.0, v15
  03e8: v_cmp_lt_f32_e64 s0, 1.0, v12
  03f0: v_cmp_lt_f32_e64 s1, 1.0, v13
  03f8: s_or_b32 s0, vcc_lo, s0
  03fc: s_or_b32 s0, s0, s1
  0400: s_and_saveexec_b32 s2, s0
  0404: s_cbranch_execz 4                                    ; -> L_0418
  0408: s_buffer_load_dword s0, s[28:31], 0xa4
  0410: s_waitcnt lgkmcnt(0)
  0414: v_mov_b32_e32 v12, s0
L_0418:
  0418: s_andn2_b32 exec_lo, s2, exec_lo
  041c: s_cbranch_execz 33                                   ; -> L_04a4
  0420: v_cmp_gt_f32_e32 vcc_lo, 0, v15
  0424: v_cmp_gt_f32_e64 s0, 0, v12
  042c: v_cmp_gt_f32_e64 s1, 0, v13
  0434: s_or_b32 s0, vcc_lo, s0
  0438: s_or_b32 s0, s0, s1
  043c: s_and_saveexec_b32 s0, s0
  0440: s_cbranch_execz 4                                    ; -> L_0454
  0444: s_buffer_load_dword s1, s[28:31], 0xa4
  044c: s_waitcnt lgkmcnt(0)
  0450: v_mov_b32_e32 v12, s1
L_0454:
  0454: s_andn2_b32 exec_lo, s0, exec_lo
  0458: s_cbranch_execz 18                                   ; -> L_04a4
  045c: v_cvt_f32_u32_e32 v11, v11
  0460: s_buffer_load_dword s3, s[8:11], 0x408
  0468: s_buffer_load_dword s1, s[28:31], 0xa0
  0470: v_cvt_i32_f32_e32 v11, v11
  0474: v_lshlrev_b32_e32 v11, 4, v11
  0478: buffer_load_dword v11, v11, s[8:11], 0 offen offset:1052
  0480: s_waitcnt lgkmcnt(0)
  0484: v_cvt_f32_u32_e32 v12, s3
  0488: v_mul_legacy_f32_e64 v13, 0x405db3d7, s1             ; 0x405db3d7=3.464102f
  0494: v_rcp_iflag_f32_e32 v12, v12
  0498: s_waitcnt vmcnt(0)
  049c: v_mul_legacy_f32_e32 v11, v13, v11
  04a0: v_mul_legacy_f32_e32 v12, v11, v12
L_04a4:
  04a4: s_mov_b32 exec_lo, s2
  04a8: v_cmp_class_f32_e64 s1, v9, 3
  04b0: v_cmp_class_f32_e64 s2, v10, 3
  04b8: v_mov_b32_e32 v11, -1
  04bc: v_mov_b32_e32 v17, 0
  04c0: v_mov_b32_e32 v23, 0
  04c4: v_cmp_class_f32_e64 s0, v8, 3
  04cc: s_or_b32 s1, s2, s1
  04d0: v_mov_b32_e32 v18, v11
  04d4: v_mov_b32_e32 v21, v17
  04d8: v_mov_b32_e32 v20, v23
  04dc: v_mov_b32_e32 v13, v11
  04e0: v_mov_b32_e32 v31, -1.0
  04e4: s_or_b32 s0, s1, s0
  04e8: s_xor_b32 s0, s0, -1
  04ec: s_and_saveexec_b32 s43, s0
  04f0: s_cbranch_execz 0x3d2                                ; -> L_143c
  04f4: v_cmp_class_f32_e64 s1, v9, 0x204
  0500: v_cmp_class_f32_e64 s2, v10, 0x204
  050c: v_mov_b32_e32 v11, -1
  0510: v_mov_b32_e32 v17, 0
  0514: v_mov_b32_e32 v23, 0
  0518: v_cmp_class_f32_e64 s0, v8, 0x204
  0524: s_or_b32 s1, s2, s1
  0528: v_mov_b32_e32 v18, v11
  052c: v_mov_b32_e32 v21, v17
  0530: v_mov_b32_e32 v20, v23
  0534: v_mov_b32_e32 v13, v11
  0538: v_mov_b32_e32 v31, -1.0
  053c: s_or_b32 s0, s1, s0
  0540: s_xor_b32 s0, s0, -1
  0544: s_and_saveexec_b32 s44, s0
  0548: s_cbranch_execz 0x3bc                                ; -> L_143c
  054c: v_cmp_class_f32_e64 s1, v4, 3
  0554: v_cmp_class_f32_e64 s2, v2, 3
  055c: v_mov_b32_e32 v11, -1
  0560: v_mov_b32_e32 v17, 0
  0564: v_mov_b32_e32 v23, 0
  0568: v_cmp_class_f32_e64 s0, v3, 3
  0570: s_or_b32 s1, s2, s1
  0574: v_mov_b32_e32 v18, v11
  0578: v_mov_b32_e32 v21, v17
  057c: v_mov_b32_e32 v20, v23
  0580: v_mov_b32_e32 v13, v11
  0584: v_mov_b32_e32 v31, -1.0
  0588: s_or_b32 s0, s1, s0
  058c: s_xor_b32 s0, s0, -1
  0590: s_and_saveexec_b32 s45, s0
  0594: s_cbranch_execz 0x3a9                                ; -> L_143c
  0598: v_cmp_class_f32_e64 s1, v4, 0x204
  05a4: v_cmp_class_f32_e64 s2, v2, 0x204
  05b0: v_mov_b32_e32 v11, -1
  05b4: v_mov_b32_e32 v17, 0
  05b8: v_mov_b32_e32 v23, 0
  05bc: v_cmp_class_f32_e64 s0, v3, 0x204
  05c8: s_or_b32 s1, s2, s1
  05cc: v_mov_b32_e32 v18, v11
  05d0: v_mov_b32_e32 v21, v17
  05d4: v_mov_b32_e32 v20, v23
  05d8: v_mov_b32_e32 v13, v11
  05dc: v_mov_b32_e32 v31, -1.0
  05e0: s_or_b32 s0, s1, s0
  05e4: s_xor_b32 s0, s0, -1
  05e8: s_and_saveexec_b32 s46, s0
  05ec: s_cbranch_execz 0x393                                ; -> L_143c
  05f0: s_load_dwordx4 s[12:15], s[6:7], 32
  05f8: s_buffer_load_dword s47, s[28:31], 0x78
  0600: s_mov_b32 s1, 0
  0604: v_mov_b32_e32 v15, 0
  0608: v_cmp_le_f32_e32 vcc_lo, 0, v12
  060c: v_mov_b32_e32 v11, v15
  0610: v_cndmask_b32_e32 v12, 0x461c4000, v12, vcc_lo       ; 0x461c4000=10000f
  0618: v_writelane_b32 v11, 0, 12
  0620: v_writelane_b32 v11, 0, 13
  0628: s_waitcnt lgkmcnt(0)
  062c: s_and_b32 s13, s13, 0xffff
  0634: s_lshr_b64 s[14:15], s[12:13], 8
  0638: v_writelane_b32 v11, 0, 14
  0640: s_mov_b32 s0, s14
  0644: s_lshl_b64 s[0:1], s[0:1], 8
  0648: s_or_b32 s0, s0, 48
  064c: s_load_dword s51, s[0:1], null
  0654: s_waitcnt lgkmcnt(0)
  0658: s_cmp_gt_i32 s51, 0
  065c: s_cselect_b32 s0, exec_lo, 0
  0660: s_and_b32 s23, s0, exec_lo
  0664: s_cmp_eq_u32 s23, 0
  0668: s_cbranch_scc1 0x2fe                                 ; -> L_1264
  066c: v_mov_b32_e32 v25, 0
  0670: v_mov_b32_e32 v21, v10
  0674: v_mov_b32_e32 v23, v9
  0678: v_mov_b32_e32 v24, v8
  067c: v_bfi_b32 v26, 0xffffff80, 0, 0
  0688: v_rcp_f32_e32 v13, v3
  068c: v_mov_b32_e32 v16, v25
  0690: v_mov_b32_e32 v14, v25
  0694: v_mov_b32_e32 v20, v25
  0698: v_readfirstlane_b32 s49, v26
  069c: v_rcp_f32_e32 v17, v4
  06a0: v_mov_b32_e32 v22, v25
  06a4: v_mov_b32_e32 v19, v25
  06a8: v_mov_b32_e32 v15, v25
  06ac: v_fmac_f32_e32 v24, 0x38d1b717, v3                   ; 0x38d1b717=0.0001f
  06b4: v_rcp_f32_e32 v18, v2
  06b8: v_fmac_f32_e32 v23, 0x38d1b717, v4                   ; 0x38d1b717=0.0001f
  06c0: v_fmac_f32_e32 v21, 0x38d1b717, v2                   ; 0x38d1b717=0.0001f
  06c8: v_mbcnt_lo_u32_b32 v26, -1, 0
  06d0: s_mov_b32 s16, s14
  06d4: s_mov_b32 s48, s23
  06d8: s_mov_b32 s50, 0
  06dc: s_nop 0
L_06e0:
  06e0: v_lshlrev_b32_e64 v38, v26, 1
  06e8: v_mov_b32_e32 v31, -1
  06ec: s_and_b32 s15, s51, 7
  06f0: v_add_nc_u32_e32 v20, 1, v20
  06f4: s_cmp_lg_u32 s15, 6
  06f8: v_and_b32_e32 v28, s23, v38
  06fc: v_mov_b32_e32 v30, v31
  0700: v_mov_b32_e32 v29, v31
  0704: s_cselect_b32 s0, exec_lo, 0
  0708: v_cmp_ne_u32_e32 vcc_lo, 0, v28
  070c: v_mov_b32_e32 v28, v31
  0710: s_and_b32 s0, s0, vcc_lo
  0714: s_and_saveexec_b32 s17, s0
  0718: s_cbranch_execz 13                                   ; -> L_0750
  071c: s_nop 0
  0720: v_mov_b32_e32 v28, s51
  0724: s_mov_b32 s0, s16
  0728: s_brev_b32 s1, 1
  072c: s_mov_b32 s2, -1
  0730: s_mov_b32 s3, 0x890003ff                             ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  0738: image_bvh_intersect_ray v[28:31], [v28,v12,v21,v23,v24,v2,v4,v3,v18,v17,v13], s[0:3]
  074c: s_nop 0
L_0750:
  0750: s_mov_b32 exec_lo, s17
  0754: s_mov_b32 s17, 0
  0758: v_nop
  075c: s_lshr_b32 s2, s51, 3
  0760: s_mov_b32 s3, 0
  0764: s_lshl_b64 s[0:1], s[16:17], 8
  0768: s_lshl_b64 s[2:3], s[2:3], 6
  076c: v_readlane_b32 s17, v11, 14
  0774: s_add_u32 s20, s2, s0
  0778: s_addc_u32 s21, s3, s1
  077c: s_or_b32 s0, s20, 48
  0780: s_cmp_eq_u32 s15, 6
  0784: v_mov_b32_e32 v32, s0
  0788: s_cselect_b32 s15, exec_lo, 0
  078c: s_mov_b32 s1, s21
  0790: v_readlane_b32 s18, v11, 12
  0798: v_readlane_b32 s19, v11, 13
  07a0: v_cndmask_b32_e64 v32, s20, v32, s15
  07a8: v_readfirstlane_b32 s0, v32
  07ac: v_mov_b32_e32 v32, s17
  07b0: s_load_dwordx4 s[56:59], s[0:1], null
  07b8: v_max3_u32 v32, s18, s19, v32
  07c0: v_cmp_gt_u32_e32 vcc_lo, 8, v32
  07c4: s_cbranch_vccnz 78                                   ; -> L_0900
  07c8: v_mov_b32_e32 v33, s17
  07cc: v_med3_u32 v33, s18, s19, v33
  07d4: v_cmp_gt_u32_e32 vcc_lo, 8, v33
  07d8: s_cbranch_vccnz 51                                   ; -> L_08a8
  07dc: s_nop 0
  07e0: v_mov_b32_e32 v34, s17
  07e4: v_min3_u32 v34, s18, s19, v34
  07ec: v_cmp_gt_u32_e32 vcc_lo, 8, v34
  07f0: s_cbranch_vccnz 23                                   ; -> L_0850
  07f4: s_nop 0
  07f8: v_mov_b32_e32 v35, s50
  07fc: s_add_i32 s17, s50, 2
  0800: s_cmpk_gt_i32 s17, 0x100
  0804: s_cbranch_scc1 16                                    ; -> L_0848
  0808: v_and_b32_e32 v34, 7, v34
  080c: s_lshl_b32 s22, s50, 2
  0810: v_add_nc_u32_e32 v35, 1, v34
  0814: v_readfirstlane_b32 s18, v34
  0818: v_mov_b32_e32 v34, s22
  081c: v_readfirstlane_b32 s19, v35
  0820: v_readlane_b32 s18, v11, s18
  0828: v_mov_b32_e32 v35, s17
  082c: v_readlane_b32 s19, v11, s19
  0834: v_mov_b32_e32 v36, s18
  0838: v_mov_b32_e32 v37, s19
  083c: ds_write2_b32 v34, v36, v37 offset1:1
  0844: s_nop 0
L_0848:
  0848: v_readfirstlane_b32 s50, v35
  084c: s_nop 0
L_0850:
  0850: v_mov_b32_e32 v34, s50
  0854: s_add_i32 s17, s50, 2
  0858: s_cmpk_gt_i32 s17, 0x100
  085c: s_cbranch_scc1 16                                    ; -> L_08a0
  0860: v_and_b32_e32 v33, 7, v33
  0864: s_lshl_b32 s22, s50, 2
  0868: v_add_nc_u32_e32 v34, 1, v33
  086c: v_readfirstlane_b32 s18, v33
  0870: v_mov_b32_e32 v33, s22
  0874: v_readfirstlane_b32 s19, v34
  0878: v_readlane_b32 s18, v11, s18
  0880: v_mov_b32_e32 v34, s17
  0884: v_readlane_b32 s19, v11, s19
  088c: v_mov_b32_e32 v35, s18
  0890: v_mov_b32_e32 v36, s19
  0894: ds_write2_b32 v33, v35, v36 offset1:1
  089c: s_nop 0
L_08a0:
  08a0: v_readfirstlane_b32 s50, v34
  08a4: s_nop 0
L_08a8:
  08a8: v_mov_b32_e32 v33, s50
  08ac: s_add_i32 s17, s50, 2
  08b0: s_cmpk_gt_i32 s17, 0x100
  08b4: s_cbranch_scc1 16                                    ; -> L_08f8
  08b8: v_and_b32_e32 v32, 7, v32
  08bc: s_lshl_b32 s22, s50, 2
  08c0: v_add_nc_u32_e32 v33, 1, v32
  08c4: v_readfirstlane_b32 s18, v32
  08c8: v_readfirstlane_b32 s19, v33
  08cc: v_readlane_b32 s18, v11, s18
  08d4: v_mov_b32_e32 v33, s17
  08d8: v_readlane_b32 s19, v11, s19
  08e0: v_mov_b32_e32 v11, s22
  08e4: v_mov_b32_e32 v32, s18
  08e8: v_mov_b32_e32 v34, s19
  08ec: ds_write2_b32 v11, v32, v34 offset1:1
  08f4: s_nop 0
L_08f8:
  08f8: v_readfirstlane_b32 s50, v33
  08fc: s_nop 0
L_0900:
  0900: v_mov_b32_e32 v11, 0
  0904: s_andn2_b32 vcc_lo, exec_lo, s15
  0908: v_writelane_b32 v11, 0, 12
  0910: v_writelane_b32 v11, 0, 13
  0918: v_writelane_b32 v11, 0, 14
  0920: s_cbranch_vccnz 67                                   ; -> L_0a30
  0924: s_nop 0
  0928: s_brev_b32 s17, -4
  092c: s_waitcnt lgkmcnt(0)
  0930: s_cmp_lt_u32 s17, s56
  0934: s_cselect_b32 s0, exec_lo, 0
  0938: s_and_b32 s0, s0, exec_lo
  093c: s_and_b32 s15, s0, s23
  0940: s_cmp_eq_u32 s15, 0
  0944: s_cbranch_scc1 0xe6                                  ; -> L_0ce0
  0948: s_and_b32 s62, s58, s17
  094c: s_mov_b32 s16, s59
  0950: s_cmp_lg_u32 s17, s62
  0954: s_mov_b32 s17, 0
  0958: s_cselect_b32 s0, s62, -1
  095c: s_lshl_b64 s[36:37], s[16:17], 8
  0960: s_load_dwordx4 s[16:19], s[20:21], 64
  0968: s_or_b32 s38, s36, 52
  096c: s_or_b32 s40, s36, 56
  0970: s_mov_b32 s39, s37
  0974: s_mov_b32 s41, s37
  0978: s_waitcnt vmcnt(0)
  097c: v_mov_b32_e32 v28, s38
  0980: v_mov_b32_e32 v30, s40
  0984: v_mov_b32_e32 v29, s39
  0988: v_mov_b32_e32 v31, s41
  098c: s_cmp_lt_i32 s58, 0
  0990: global_load_dword v28, v[28:29], off
  0998: global_load_dword v29, v[30:31], off
  09a0: s_waitcnt vmcnt(1)
  09a4: v_lshrrev_b32_e32 v28, 6, v28
  09a8: s_waitcnt vmcnt(0)
  09ac: v_lshrrev_b32_e32 v29, 2, v29
  09b0: v_sub_nc_u32_e32 v28, v28, v29
  09b4: s_cbranch_scc1 0xce                                  ; -> L_0cf0
  09b8: s_load_dwordx4 s[32:35], s[20:21], 80
  09c0: s_load_dwordx4 s[20:23], s[20:21], 96
  09c8: s_waitcnt lgkmcnt(0)
  09cc: v_mul_legacy_f32_e32 v29, s19, v2
  09d0: v_fma_f32 v31, s19, v21, s16
  09d8: v_mul_legacy_f32_e32 v30, s35, v4
  09dc: v_mul_legacy_f32_e32 v32, s22, v4
  09e0: v_fmac_f32_e32 v29, s32, v4
  09e4: v_fma_f32 v34, s35, v23, s17
  09ec: v_fma_f32 v33, s22, v23, s18
  09f4: v_fmac_f32_e32 v30, s34, v2
  09f8: v_fmac_f32_e32 v32, s21, v2
  09fc: v_fmac_f32_e32 v31, s32, v23
  0a00: v_fmac_f32_e32 v34, s34, v21
  0a04: v_fmac_f32_e32 v33, s21, v21
  0a08: v_fmac_f32_e32 v29, s33, v3
  0a0c: v_fmac_f32_e32 v30, s20, v3
  0a10: v_fmac_f32_e32 v32, s23, v3
  0a14: v_fmac_f32_e32 v31, s33, v24
  0a18: v_fmac_f32_e32 v34, s20, v24
  0a1c: v_rcp_f32_e32 v35, v29
  0a20: v_fmac_f32_e32 v33, s23, v24
  0a24: v_rcp_f32_e32 v36, v30
  0a28: v_rcp_f32_e32 v37, v32
  0a2c: s_branch 0xba                                        ; -> L_0d18
L_0a30:
  0a30: s_waitcnt lgkmcnt(0)
  0a34: s_max_i32 s18, s56, 0
  0a38: s_max_i32 s17, s57, 0
  0a3c: s_waitcnt vmcnt(0)
  0a40: v_cmp_eq_u32_e64 s3, s18, v31
  0a48: v_cmp_eq_u32_e64 s0, s18, v28
  0a50: v_cmp_eq_u32_e64 s1, s18, v29
  0a58: v_cmp_eq_u32_e32 vcc_lo, s18, v30
  0a5c: s_max_i32 s15, s58, 0
  0a60: v_mov_b32_e32 v32, s3
  0a64: s_max_i32 s2, s59, 0
  0a68: s_or_b32 s19, s1, s0
  0a6c: v_writelane_b32 v11, s18, 6
  0a74: v_or3_b32 v32, s19, vcc_lo, v32
  0a7c: s_bcnt1_i32_b32 s19, s0
  0a80: s_bcnt1_i32_b32 s0, s1
  0a84: s_bfe_u32 s1, s19, 0x180000
  0a8c: s_mul_i32 s1, s1, 32
  0a90: s_add_u32 s1, s0, s1
  0a94: s_bcnt1_i32_b32 s0, vcc_lo
  0a98: s_bfe_u32 s1, s1, 0x180000
  0aa0: v_cmp_eq_u32_e32 vcc_lo, s17, v30
  0aa4: s_mul_i32 s1, s1, 32
  0aa8: s_add_u32 s1, s0, s1
  0aac: s_bcnt1_i32_b32 s0, s3
  0ab0: s_bfe_u32 s1, s1, 0x180000
  0ab8: v_cmp_eq_u32_e64 s3, s17, v31
  0ac0: s_mul_i32 s1, s1, 32
  0ac4: s_add_u32 s0, s0, s1
  0ac8: v_cmp_eq_u32_e64 s1, s17, v29
  0ad0: v_lshl_or_b32 v33, s0, 3, 6
  0ad8: v_cmp_eq_u32_e64 s0, s17, v28
  0ae0: v_mov_b32_e32 v34, s3
  0ae4: s_or_b32 s19, s1, s0
  0ae8: v_or3_b32 v34, s19, vcc_lo, v34
  0af0: s_bcnt1_i32_b32 s19, s0
  0af4: s_bcnt1_i32_b32 s0, s1
  0af8: s_bfe_u32 s1, s19, 0x180000
  0b00: s_mul_i32 s1, s1, 32
  0b04: s_add_u32 s1, s0, s1
  0b08: s_bcnt1_i32_b32 s0, vcc_lo
  0b0c: s_bfe_u32 s1, s1, 0x180000
  0b14: v_cmp_eq_u32_e32 vcc_lo, s15, v30
  0b18: s_mul_i32 s1, s1, 32
  0b1c: s_add_u32 s1, s0, s1
  0b20: s_bcnt1_i32_b32 s0, s3
  0b24: s_bfe_u32 s1, s1, 0x180000
  0b2c: v_cmp_eq_u32_e64 s3, s15, v31
  0b34: s_mul_i32 s1, s1, 32
  0b38: s_add_u32 s0, s0, s1
  0b3c: v_cmp_eq_u32_e64 s1, s15, v29
  0b44: v_lshl_or_b32 v35, s0, 3, 4
  0b4c: v_cmp_eq_u32_e64 s0, s15, v28
  0b54: v_mov_b32_e32 v36, s3
  0b58: s_or_b32 s19, s1, s0
  0b5c: v_or3_b32 v36, s19, vcc_lo, v36
  0b64: s_bcnt1_i32_b32 s19, s0
  0b68: s_bcnt1_i32_b32 s0, s1
  0b6c: s_bfe_u32 s1, s19, 0x180000
  0b74: s_mul_i32 s1, s1, 32
  0b78: s_add_u32 s1, s0, s1
  0b7c: s_bcnt1_i32_b32 s0, vcc_lo
  0b80: s_bfe_u32 s1, s1, 0x180000
  0b88: v_cmp_eq_u32_e32 vcc_lo, s2, v30
  0b8c: s_mul_i32 s1, s1, 32
  0b90: s_add_u32 s1, s0, s1
  0b94: s_bcnt1_i32_b32 s0, s3
  0b98: s_bfe_u32 s1, s1, 0x180000
  0ba0: v_cmp_eq_u32_e64 s3, s2, v31
  0ba8: s_mul_i32 s1, s1, 32
  0bac: s_add_u32 s0, s0, s1
  0bb0: v_cmp_eq_u32_e64 s1, s2, v29
  0bb8: v_lshl_or_b32 v37, s0, 3, 2
  0bc0: v_cmp_eq_u32_e64 s0, s2, v28
  0bc8: v_mov_b32_e32 v28, s3
  0bcc: s_or_b32 s19, s1, s0
  0bd0: v_or3_b32 v28, s19, vcc_lo, v28
  0bd8: s_bcnt1_i32_b32 s19, s0
  0bdc: s_bcnt1_i32_b32 s0, s1
  0be0: s_bfe_u32 s1, s19, 0x180000
  0be8: s_mul_i32 s1, s1, 32
  0bec: s_add_u32 s1, s0, s1
  0bf0: s_bcnt1_i32_b32 s0, vcc_lo
  0bf4: s_bfe_u32 s1, s1, 0x180000
  0bfc: s_mul_i32 s1, s1, 32
  0c00: s_add_u32 s1, s0, s1
  0c04: s_bcnt1_i32_b32 s0, s3
  0c08: s_bfe_u32 s1, s1, 0x180000
  0c10: s_mul_i32 s1, s1, 32
  0c14: s_add_u32 s0, s0, s1
  0c18: s_lshl_b32 s1, s0, 3
  0c1c: v_readfirstlane_b32 s0, v32
  0c20: v_max3_u32 v30, v35, v37, s1
  0c28: v_med3_u32 v29, v35, v37, s1
  0c30: v_writelane_b32 v11, s0, 7
  0c38: v_readfirstlane_b32 s0, v34
  0c3c: v_max_u32_e32 v31, v33, v30
  0c40: v_min_u32_e32 v30, v33, v30
  0c44: v_writelane_b32 v11, s17, 4
  0c4c: v_writelane_b32 v11, s0, 5
  0c54: v_readfirstlane_b32 s0, v36
  0c58: v_writelane_b32 v11, s15, 2
  0c60: v_writelane_b32 v11, s0, 3
  0c68: v_readfirstlane_b32 s0, v28
  0c6c: v_min3_u32 v28, v35, v37, s1
  0c74: v_readfirstlane_b32 s1, v30
  0c78: v_writelane_b32 v11, s2, 0
  0c80: v_writelane_b32 v11, s0, 1
  0c88: v_readfirstlane_b32 s0, v31
  0c8c: v_writelane_b32 v11, s1, 12
  0c94: v_readfirstlane_b32 s1, v29
  0c98: s_and_b32 s0, s0, 7
  0c9c: v_writelane_b32 v11, s1, 13
  0ca4: v_readfirstlane_b32 s1, v28
  0ca8: v_writelane_b32 v11, s1, 14
  0cb0: v_readlane_b32 s51, v11, s0
  0cb8: s_add_i32 s0, s0, 1
  0cbc: v_readlane_b32 s23, v11, s0
  0cc4: s_cmp_lg_u32 s23, 0
  0cc8: s_cbranch_scc0 0x14b                                 ; -> L_11f8
  0ccc: s_nop 0
L_0cd0:
  0cd0: s_cmp_lt_i32 s51, 1
  0cd4: s_cbranch_scc0 -382                                  ; -> L_06e0
  0cd8: s_branch 0x167                                       ; -> L_1278
  0cdc: s_nop 0
L_0ce0:
  0ce0: s_waitcnt vmcnt(0)
  0ce4: v_mov_b32_e32 v28, s16
  0ce8: s_branch 0x13f                                       ; -> L_11e8
  0cec: s_nop 0
L_0cf0:
  0cf0: v_mov_b32_e32 v35, v18
  0cf4: v_mov_b32_e32 v36, v17
  0cf8: v_mov_b32_e32 v37, v13
  0cfc: v_mov_b32_e32 v29, v2
  0d00: v_mov_b32_e32 v30, v4
  0d04: v_mov_b32_e32 v32, v3
  0d08: s_waitcnt lgkmcnt(0)
  0d0c: v_add_f32_e32 v33, s18, v24
  0d10: v_add_f32_e32 v34, s17, v23
  0d14: v_add_f32_e32 v31, s16, v21
L_0d18:
  0d18: s_lshr_b32 s2, s57, 24
  0d1c: s_lshl_b32 s1, s57, 7
  0d20: s_xor_b32 s16, s2, 1
  0d24: v_bfi_b32 v40, 2, s2, s49
  0d2c: s_bfe_i32 s16, s16, 0x20000
  0d34: s_and_b32 s1, s1, 0x7fffff80
  0d3c: s_and_b32 s17, s16, 1
  0d40: v_and_b32_e32 v38, s15, v38
  0d44: v_mul_i32_i24_e64 v39, s16, s17
  0d4c: s_cmp_gt_i32 s0, 0
  0d50: v_cmp_ne_u32_e32 vcc_lo, 0, v38
  0d54: v_mul_i32_i24_e32 v39, 1, v39
  0d58: v_mov_b32_e32 v38, 3
  0d5c: v_and_b32_e32 v39, 3, v39
  0d60: v_or_b32_e32 v39, 4, v39
  0d64: v_lshlrev_b32_e32 v39, 2, v39
  0d68: v_bfi_b32 v39, 60, v39, v40
  0d70: v_bfi_b32 v39, 0xffffff80, s1, v39
  0d7c: s_cselect_b32 s1, exec_lo, 0
  0d80: s_and_b32 s2, vcc_lo, s1
  0d84: s_movk_i32 s1, -128
  0d88: v_readfirstlane_b32 s21, v39
  0d8c: s_mov_b32 s49, s21
  0d90: s_and_saveexec_b32 s2, s2
  0d94: s_cbranch_execz 0x10e                                ; -> L_11d0
  0d98: v_mov_b32_e32 v41, -1
  0d9c: v_lshl_add_u32 v38, v26, 2, s1
  0da4: v_mov_b32_e32 v40, s0
  0da8: v_mov_b32_e32 v39, s0
  0dac: s_mov_b32 s15, exec_lo
  0db0: v_mov_b32_e32 v42, v41
  0db4: v_mov_b32_e32 v43, v41
  0db8: s_mov_b32 s20, exec_lo
  0dbc: s_branch 2                                           ; -> L_0dc8
L_0dc0:
  0dc0: s_and_b32 exec_lo, s0, s20
  0dc4: s_nop 0
L_0dc8:
  0dc8: s_mov_b32 s16, s59
  0dcc: s_brev_b32 s17, 1
  0dd0: s_mov_b32 s18, -1
  0dd4: s_mov_b32 s19, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  0ddc: v_and_b32_e32 v49, 6, v40
  0de0: image_bvh_intersect_ray v[44:47], [v40,v12,v31,v34,v33,v29,v30,v32,v35,v36,v37], s[16:19]
  0df4: v_add_nc_u32_e32 v20, 1, v20
  0df8: v_and_b32_e32 v48, 7, v40
  0dfc: s_mov_b32 s1, exec_lo
  0e00: v_cmp_eq_u32_e32 vcc_lo, 4, v49
  0e04: v_cmpx_ne_u32_e32 4, v49
  0e08: v_lshrrev_b32_e32 v49, 3, v40
  0e0c: v_mov_b32_e32 v50, 0
  0e10: v_lshlrev_b64 v[49:50], 6, v[49:50]
  0e18: v_add_co_u32 v25, s0, v49, s36
  0e20: v_add_co_ci_u32_e64 v50, s0, s37, v50, s0
  0e28: v_or_b32_e32 v49, 48, v25
  0e2c: v_mov_b32_e32 v25, v40
  0e30: global_load_dword v27, v[49:50], off
  0e38: s_mov_b32 exec_lo, s1
  0e3c: v_min3_u32 v49, v41, v42, v43
  0e44: s_mov_b32 s0, exec_lo
  0e48: v_cmpx_ne_u32_e32 -1, v49
  0e4c: s_cbranch_execz 38                                   ; -> L_0ee8
  0e50: v_med3_u32 v50, v41, v42, v43
  0e58: s_mov_b32 s1, exec_lo
  0e5c: v_cmpx_ne_u32_e32 -1, v50
  0e60: s_cbranch_execz 23                                   ; -> L_0ec0
  0e64: s_nop 0
  0e68: v_max3_u32 v41, v41, v42, v43
  0e70: s_mov_b32 s16, exec_lo
  0e74: v_cmpx_ne_u32_e32 -1, v41
  0e78: v_add_nc_u32_e32 v38, 0x80, v38
  0e80: v_bfe_u32 v41, v41, 0, 29
  0e88: v_and_b32_e32 v42, 0x3fc, v38
  0e90: ds_write_b32 v42, v41 offset:1024
  0e98: s_mov_b32 exec_lo, s16
  0e9c: v_add_nc_u32_e32 v38, 0x80, v38
  0ea4: v_bfe_u32 v41, v50, 0, 29
  0eac: v_and_b32_e32 v42, 0x3fc, v38
  0eb4: ds_write_b32 v42, v41 offset:1024
  0ebc: s_nop 0
L_0ec0:
  0ec0: s_mov_b32 exec_lo, s1
  0ec4: v_add_nc_u32_e32 v38, 0x80, v38
  0ecc: v_bfe_u32 v41, v49, 0, 29
  0ed4: v_and_b32_e32 v42, 0x3fc, v38
  0edc: ds_write_b32 v42, v41 offset:1024
  0ee4: s_nop 0
L_0ee8:
  0ee8: s_mov_b32 exec_lo, s0
  0eec: s_and_saveexec_b32 s16, vcc_lo
  0ef0: s_cbranch_execz 63                                   ; -> L_0ff0
  0ef4: s_nop 0
  0ef8: s_waitcnt vmcnt(0)
  0efc: v_and_or_b32 v41, v45, 4, 1
  0f04: v_lshlrev_b32_e32 v43, 29, v47
  0f08: v_and_or_b32 v42, v46, 4, 2
  0f10: v_lshlrev_b32_e32 v48, 29, v44
  0f14: s_mov_b32 s1, exec_lo
  0f18: v_lshl_or_b32 v41, v41, 29, v45
  0f20: v_or3_b32 v43, v47, v43, 0x60000000                  ; 0x60000000=f16(0,512)
  0f2c: v_lshl_or_b32 v45, v42, 29, v46
  0f34: v_and_or_b32 v46, v48, 0x80000000, v44               ; 0x80000000=-0f
  0f40: v_min3_u32 v47, v41, v45, v43
  0f48: v_med3_u32 v42, v41, v45, v43
  0f50: v_max3_u32 v43, v41, v45, v43
  0f58: v_min_u32_e32 v44, v46, v47
  0f5c: v_max_u32_e32 v41, v46, v47
  0f60: v_cmpx_ne_u32_e32 v39, v40
  0f64: s_cbranch_execz 28                                   ; -> L_0fd8
  0f68: v_med3_u32 v46, v41, v42, v43
  0f70: v_min3_u32 v45, v41, v42, v43
  0f78: v_max3_u32 v41, v41, v42, v43
  0f80: v_bfe_i32 v42, v44, 0, 29
  0f88: v_bfe_i32 v48, v46, 0, 29
  0f90: v_bfe_i32 v47, v45, 0, 29
  0f98: v_cmp_eq_u32_e64 s0, v48, v39
  0fa0: v_cmp_eq_u32_e32 vcc_lo, v47, v39
  0fa4: v_cndmask_b32_e64 v43, -1, v41, s0
  0fac: v_cmp_eq_u32_e64 s0, v42, v39
  0fb4: v_cndmask_b32_e32 v39, v43, v46, vcc_lo
  0fb8: s_or_b32 vcc_lo, s0, vcc_lo
  0fbc: v_cndmask_b32_e64 v42, -1, v46, s0
  0fc4: v_cndmask_b32_e32 v41, -1, v41, vcc_lo
  0fc8: v_mov_b32_e32 v43, -1
  0fcc: v_cndmask_b32_e64 v44, v39, v45, s0
  0fd4: s_nop 0
L_0fd8:
  0fd8: s_mov_b32 exec_lo, s1
  0fdc: v_bfe_i32 v45, v44, 0, 29
  0fe4: v_cmp_gt_i32_e32 vcc_lo, -1, v44
  0fe8: v_cndmask_b32_e32 v39, v40, v45, vcc_lo
  0fec: v_mov_b32_e32 v40, v45
L_0ff0:
  0ff0: s_andn2_b32 exec_lo, s16, exec_lo
  0ff4: s_cbranch_execz 48                                   ; -> L_10b8
  0ff8: v_mov_b32_e32 v41, -1
  0ffc: s_mov_b32 s17, exec_lo
  1000: v_cmpx_ne_u32_e32 7, v48
  1004: s_cbranch_execz 38                                   ; -> L_10a0
  1008: v_cmp_eq_u32_e32 vcc_lo, 0, v48
  100c: s_waitcnt vmcnt(0)
  1010: v_lshrrev_b32_e32 v43, 7, v27
  1014: v_rcp_f32_e32 v42, v45
  1018: v_bfe_i32 v48, s21, 2, 2
  1020: v_cndmask_b32_e64 v41, 0, 1, vcc_lo
  1028: v_mul_i32_i24_sdwa v45, sext(v45), v48 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  1030: v_and_b32_e32 v41, v43, v41
  1034: v_mul_legacy_f32_e32 v43, v42, v44
  1038: v_cmp_ne_u32_e32 vcc_lo, 0, v41
  103c: v_cmp_le_f32_e64 s0, 0, v43
  1044: v_cmp_lt_f32_e64 s1, v43, v12
  104c: v_cndmask_b32_e64 v41, -1, 1, vcc_lo
  1054: v_cmp_lt_i32_e32 vcc_lo, -1, v45
  1058: v_or_b32_e32 v41, v41, v40
  105c: s_and_b32 s0, s0, vcc_lo
  1060: s_and_b32 s0, s1, s0
  1064: s_and_saveexec_b32 s0, s0
  1068: v_cmp_lt_f32_e32 vcc_lo, 0, v42
  106c: v_mov_b32_e32 v12, 0xfe
  1074: v_bfe_u32 v15, s21, 1, 1
  107c: v_mul_legacy_f32_e32 v14, v42, v46
  1080: v_mul_legacy_f32_e32 v16, v42, v47
  1084: v_mov_b32_e32 v19, v25
  1088: v_cndmask_b32_e32 v12, 0xff, v12, vcc_lo
  1090: v_mov_b32_e32 v22, s51
  1094: v_xor_b32_e32 v15, v15, v12
  1098: v_mov_b32_e32 v12, v43
  109c: s_nop 0
L_10a0:
  10a0: s_mov_b32 exec_lo, s17
  10a4: v_mov_b32_e32 v40, v41
  10a8: v_mov_b32_e32 v41, -1
  10ac: v_mov_b32_e32 v43, -1
  10b0: v_mov_b32_e32 v42, -1
  10b4: s_nop 0
L_10b8:
  10b8: s_mov_b32 exec_lo, s16
  10bc: v_cmp_lt_i32_e32 vcc_lo, 0, v40
  10c0: v_cmp_gt_i32_e64 s0, 0, v38
  10c8: s_or_b32 s0, vcc_lo, s0
  10cc: s_xor_b32 s0, s0, -1
  10d0: s_and_saveexec_b32 s0, s0
  10d4: s_cbranch_execz 46                                   ; -> L_1190
  10d8: v_and_b32_e32 v40, 0x3fc, v38
  10e0: s_waitcnt vmcnt(0)
  10e4: v_mov_b32_e32 v47, -1
  10e8: s_mov_b32 s1, exec_lo
  10ec: ds_wrxchg_rtn_b32 v40, v40, v47 offset:1024
  10f4: s_waitcnt lgkmcnt(0)
  10f8: v_cmpx_lt_i32_e32 0, v40
  10fc: s_nop 0
  1100: v_bfe_i32 v46, v40, 2, 1
  1108: v_add_nc_u32_e32 v38, 0xffffff80, v38
  1110: v_bfi_b32 v39, v46, v40, v39
  1118: s_andn2_b32 exec_lo, s1, exec_lo
  111c: s_cbranch_execz 28                                   ; -> L_1190
  1120: s_mov_b32 s16, exec_lo
  1124: v_cmpx_eq_u32_e32 0, v28
  1128: s_cbranch_execz 15                                   ; -> L_1168
  112c: s_nop 0
  1130: v_mov_b32_e32 v45, s39
  1134: v_mov_b32_e32 v47, s41
  1138: v_mov_b32_e32 v44, s38
  113c: v_mov_b32_e32 v46, s40
  1140: global_load_dword v28, v[44:45], off
  1148: global_load_dword v40, v[46:47], off
  1150: s_waitcnt vmcnt(1)
  1154: v_lshrrev_b32_e32 v28, 6, v28
  1158: s_waitcnt vmcnt(0)
  115c: v_lshrrev_b32_e32 v47, 2, v40
  1160: v_sub_nc_u32_e32 v28, v28, v47
  1164: s_nop 0
L_1168:
  1168: s_mov_b32 exec_lo, s16
  116c: v_lshrrev_b32_e32 v47, 3, v39
  1170: v_sub_nc_u32_e32 v40, v47, v28
  1174: v_lshlrev_b32_e32 v40, 2, v40
  1178: v_add_co_u32 v44, s16, v40, s36
  1180: v_add_co_ci_u32_e64 v45, s16, 0, s37, s16
  1188: global_load_dword v40, v[44:45], off
L_1190:
  1190: s_mov_b32 exec_lo, s0
  1194: v_cmp_le_u32_e32 vcc_lo, s47, v20
  1198: s_waitcnt vmcnt(0)
  119c: v_cmp_gt_i32_e64 s0, 1, v40
  11a4: v_cndmask_b32_e64 v44, 0, -1, vcc_lo
  11ac: s_or_b32 s0, s0, vcc_lo
  11b0: s_and_saveexec_b32 s0, s0
  11b4: s_nop 0
  11b8: s_andn2_b32 s20, s20, exec_lo
  11bc: s_cbranch_scc1 -256                                  ; -> L_0dc0
  11c0: s_mov_b32 exec_lo, s15
  11c4: v_cmp_eq_u32_e32 vcc_lo, -1, v44
  11c8: v_cndmask_b32_e64 v38, 3, 0, vcc_lo
L_11d0:
  11d0: s_mov_b32 exec_lo, s2
  11d4: v_cmp_eq_u32_e32 vcc_lo, 0, v38
  11d8: v_mov_b32_e32 v28, s14
  11dc: s_not_b32 s15, vcc_lo
  11e0: s_and_b32 s48, s48, s15
  11e4: s_nop 0
L_11e8:
  11e8: v_readfirstlane_b32 s16, v28
  11ec: s_mov_b32 s23, 0
  11f0: s_cmp_lg_u32 s23, 0
  11f4: s_cbranch_scc1 -330                                  ; -> L_0cd0
L_11f8:
  11f8: v_mov_b32_e32 v28, s50
  11fc: s_nop 0
L_1200:
  1200: v_cmp_gt_i32_e32 vcc_lo, 1, v28
  1204: v_readfirstlane_b32 s50, v28
  1208: s_cbranch_vccnz 17                                   ; -> L_1250
  120c: s_nop 0
  1210: v_add_nc_u32_e32 v28, -2, v28
  1214: v_lshlrev_b32_e32 v29, 2, v28
  1218: ds_read2_b32 v[29:30], v29 offset1:1
  1220: s_waitcnt lgkmcnt(0)
  1224: v_and_b32_e32 v30, s48, v30
  1228: v_cmp_ne_u32_e32 vcc_lo, 0, v30
  122c: v_readfirstlane_b32 s23, v30
  1230: s_cbranch_vccz -13                                   ; -> L_1200
  1234: s_nop 0
  1238: v_readfirstlane_b32 s51, v29
  123c: v_readfirstlane_b32 s50, v28
  1240: s_cmp_lt_i32 s51, 1
  1244: s_cbranch_scc0 -730                                  ; -> L_06e0
  1248: s_branch 11                                          ; -> L_1278
  124c: s_nop 0
L_1250:
  1250: s_mov_b32 s51, -1
  1254: s_mov_b32 s23, 0
  1258: s_cmp_lt_i32 s51, 1
  125c: s_cbranch_scc0 -736                                  ; -> L_06e0
  1260: s_branch 5                                           ; -> L_1278
L_1264:
  1264: v_mov_b32_e32 v19, v15
  1268: v_mov_b32_e32 v22, v15
  126c: v_mov_b32_e32 v20, v15
  1270: v_mov_b32_e32 v14, v15
  1274: v_mov_b32_e32 v16, v15
L_1278:
  1278: v_mov_b32_e32 v11, -1
  127c: v_mov_b32_e32 v17, 0
  1280: v_mov_b32_e32 v23, 0
  1284: v_cmp_le_u32_e32 vcc_lo, s47, v20
  1288: v_cmp_ne_u32_e64 s0, 0, v19
  1290: v_mov_b32_e32 v31, -1.0
  1294: v_mov_b32_e32 v13, v11
  1298: v_mov_b32_e32 v18, v11
  129c: v_mov_b32_e32 v21, v17
  12a0: v_mov_b32_e32 v20, v23
  12a4: s_or_b32 s1, vcc_lo, s0
  12a8: s_and_saveexec_b32 s3, s1
  12ac: s_cbranch_execz 99                                   ; -> L_143c
  12b0: v_mov_b32_e32 v18, 0
  12b4: v_lshrrev_b32_e32 v17, 3, v22
  12b8: v_cmp_ne_u32_e64 s1, 0, v22
  12c0: s_and_b32 s2, s12, 0xffffff00
  12c8: v_cndmask_b32_e64 v11, 0, 0x3ff, vcc_lo
  12d4: v_lshlrev_b64 v[22:23], 6, v[17:18]
  12dc: s_and_b32 s14, s1, s0
  12e0: s_and_b32 s1, s13, 0xff
  12e8: s_xor_b32 s12, s14, -1
  12ec: v_add_co_u32 v17, s0, v22, s2
  12f4: v_add_co_ci_u32_e64 v21, s0, s1, v23, s0
  12fc: s_or_b32 s0, vcc_lo, s12
  1300: s_xor_b32 s0, s0, -1
  1304: s_and_saveexec_b32 s12, s0
  1308: s_cbranch_execz 20                                   ; -> L_135c
  130c: v_or_b32_e32 v20, 60, v17
  1310: v_mov_b32_e32 v25, 0
  1314: v_lshrrev_b32_e32 v26, 3, v19
  1318: v_mov_b32_e32 v27, 0
  131c: global_load_dword v24, v[20:21], off
  1324: v_lshlrev_b64 v[26:27], 6, v[26:27]
  132c: s_waitcnt vmcnt(0)
  1330: v_lshlrev_b64 v[24:25], 8, v[24:25]
  1338: v_add_co_u32 v11, s0, v24, v26
  1340: v_add_co_ci_u32_e64 v25, s0, v25, v27, s0
  1348: v_or_b32_e32 v24, 48, v11
  134c: global_load_dword v11, v[24:25], off
  1354: s_waitcnt vmcnt(0)
  1358: v_lshrrev_b32_e32 v11, 8, v11
L_135c:
  135c: s_mov_b32 exec_lo, s12
  1360: v_mov_b32_e32 v13, -1
  1364: v_mov_b32_e32 v31, -1.0
  1368: v_mov_b32_e32 v20, 0
  136c: s_xor_b32 s0, vcc_lo, -1
  1370: v_mov_b32_e32 v18, v13
  1374: s_and_saveexec_b32 s0, s0
  1378: s_cbranch_execz 44                                   ; -> L_142c
  137c: s_or_b32 s2, s2, 0x70
  1384: v_mov_b32_e32 v18, -1
  1388: v_add_co_u32 v22, vcc_lo, s2, v22
  1390: v_add_co_ci_u32_e32 v23, vcc_lo, s1, v23, vcc_lo
  1394: global_load_dword v13, v[22:23], off
  139c: s_waitcnt vmcnt(0)
  13a0: v_and_b32_e32 v13, 0xffff, v13
  13a8: s_and_saveexec_b32 s1, s14
  13ac: s_cbranch_execz 24                                   ; -> L_1410
  13b0: v_or_b32_e32 v20, 60, v17
  13b4: v_mov_b32_e32 v18, 0
  13b8: global_load_dword v17, v[20:21], off
  13c0: v_and_b32_e32 v21, 7, v19
  13c4: v_lshrrev_b32_e32 v19, 3, v19
  13c8: v_mov_b32_e32 v20, 0
  13cc: v_lshl_add_u32 v22, v21, 2, 52
  13d4: v_cmp_gt_u32_e32 vcc_lo, 2, v21
  13d8: v_lshlrev_b64 v[19:20], 6, v[19:20]
  13e0: v_cndmask_b32_e32 v21, 52, v22, vcc_lo
  13e4: v_add_co_u32 v19, vcc_lo, v21, v19
  13ec: v_add_co_ci_u32_e32 v20, vcc_lo, 0, v20, vcc_lo
  13f0: s_waitcnt vmcnt(0)
  13f4: v_lshlrev_b64 v[17:18], 8, v[17:18]
  13fc: v_add_co_u32 v17, vcc_lo, v19, v17
  1404: v_add_co_ci_u32_e32 v18, vcc_lo, v20, v18, vcc_lo
  1408: global_load_dword v18, v[17:18], off
L_1410:
  1410: s_mov_b32 exec_lo, s1
  1414: v_cmp_eq_u32_e32 vcc_lo, 0xfe, v15
  141c: v_add_f32_e32 v31, 0x38d1b717, v12                   ; 0x38d1b717=0.0001f
  1424: v_cndmask_b32_e64 v20, 0, 1, vcc_lo
L_142c:
  142c: s_mov_b32 exec_lo, s0
  1430: v_mov_b32_e32 v21, v14
  1434: v_mov_b32_e32 v17, v16
  1438: v_mov_b32_e32 v23, 1
L_143c:
  143c: s_mov_b32 exec_lo, s43
  1440: s_mov_b32 s14, exec_lo
  1444: v_cmpx_eq_u32_e32 0, v23
  1448: s_cbranch_execz 0x13b                                ; -> L_1938
  144c: s_buffer_load_dwordx4 s[0:3], s[8:11], 0x4b0
  1454: s_buffer_load_dword s12, s[8:11], 0x50c
  145c: s_mov_b32 s13, exec_lo
  1460: s_mov_b32 s46, 0
  1464: s_waitcnt lgkmcnt(0)
  1468: v_fma_f32 v16, s3, v6, s0
  1470: v_fma_f32 v10, s12, v7, s2
  1478: v_fma_f32 v14, s3, v5, s1
  1480: s_mov_b32 s12, exec_lo
  1484: s_branch 18                                          ; -> L_14d0
L_1488:
  1488: s_and_b32 exec_lo, s0, s13
  148c: s_add_i32 s46, s46, 1
  1490: s_lshl_b32 s0, s46, 4
  1494: s_add_i32 s1, s0, 0x4b0
  149c: s_add_i32 s15, s0, 0x50c
  14a4: s_buffer_load_dwordx4 s[0:3], s[8:11], s1
  14ac: s_buffer_load_dword s15, s[8:11], s15
  14b4: s_waitcnt lgkmcnt(0)
  14b8: v_fma_f32 v16, s3, v6, s0
  14c0: v_fma_f32 v14, s3, v5, s1
  14c8: v_fma_f32 v10, s15, v7, s2
L_14d0:
  14d0: v_cmp_gt_f32_e64 s0, |v16|, 1.0
  14d8: s_mov_b32 null, 0
  14dc: v_cmp_gt_f32_e64 s1, |v14|, 1.0
  14e4: v_mov_b32_e32 v8, s46
  14e8: v_mov_b32_e32 v12, 0
  14ec: s_or_b32 s0, s0, s1
  14f0: v_cmp_gt_f32_e64 s1, |v10|, 1.0
  14f8: s_or_b32 s0, s0, s1
  14fc: v_cndmask_b32_e64 v9, 0, -1, s0
  1504: s_and_saveexec_b32 s0, s0
  1508: s_cbranch_execz 9                                    ; -> L_1530
  150c: s_nop 0
  1510: s_buffer_load_dword s1, s[8:11], 0x72c
  1518: s_waitcnt lgkmcnt(0)
  151c: s_add_i32 s1, s1, -1
  1520: s_cmp_gt_u32 s1, s46
  1524: s_cselect_b32 s1, -1, 0
  1528: v_mov_b32_e32 v12, s1
  152c: s_nop 0
L_1530:
  1530: s_mov_b32 exec_lo, s0
  1534: v_cmp_eq_u32_e32 vcc_lo, -1, v12
  1538: s_xor_b32 s0, vcc_lo, -1
  153c: s_and_saveexec_b32 s0, s0
  1540: s_andn2_b32 s13, s13, exec_lo
  1544: s_cbranch_scc1 -48                                   ; -> L_1488
  1548: s_mov_b32 exec_lo, s12
  154c: v_cmp_eq_u32_e32 vcc_lo, -1, v9
  1550: s_xor_b32 s0, vcc_lo, -1
  1554: s_and_saveexec_b32 s15, s0
  1558: s_cbranch_execz 0xf5                                 ; -> L_1930
  155c: s_buffer_load_dwordx2 s[12:13], s[8:11], 0x408
  1564: v_fma_f32 v12, v10, 0.5, 0.5
  156c: v_fma_f32 v22, v14, 0.5, 0.5
  1574: v_mov_b32_e32 v5, -1
  1578: v_mov_b32_e32 v32, 0
  157c: s_mov_b32 s17, 0
  1580: v_mov_b32_e32 v6, v5
  1584: v_mov_b32_e32 v7, v5
  1588: s_waitcnt lgkmcnt(0)
  158c: v_cvt_f32_u32_e32 v15, s13
  1590: v_cvt_f32_u32_e32 v19, s12
  1594: v_fma_f32 v10, v15, v12, -0.5
  159c: v_mul_legacy_f32_e32 v12, v15, v12
  15a0: v_fma_f32 v14, v19, v22, -0.5
  15a8: v_mul_legacy_f32_e32 v15, v19, v22
  15ac: v_fma_f32 v22, v16, 0.5, 0.5
  15b4: v_cvt_i32_f32_e32 v10, v10
  15b8: v_cvt_i32_f32_e32 v33, v14
  15bc: v_fma_f32 v16, v19, v22, -0.5
  15c4: v_mul_legacy_f32_e32 v19, v19, v22
  15c8: v_cvt_i32_f32_e32 v16, v16
  15cc: s_nop 0
L_15d0:
  15d0: s_lshr_b32 s0, s17, 2
  15d4: v_cmp_le_u32_e64 s1, s12, v33
  15dc: v_add_nc_u32_e32 v36, s0, v16
  15e0: v_cmp_le_u32_e64 s0, s13, v10
  15e8: v_cmp_le_u32_e32 vcc_lo, s12, v36
  15ec: s_or_b32 s2, vcc_lo, s1
  15f0: s_or_b32 s1, s0, s2
  15f4: s_xor_b32 s1, s1, -1
  15f8: s_and_saveexec_b32 s3, s1
  15fc: s_cbranch_execz 38                                   ; -> L_1698
  1600: v_or3_b32 v23, v10, v36, v33
  1608: s_mov_b32 s16, exec_lo
  160c: v_cmpx_lt_i32_e32 -1, v23
  1610: s_cbranch_execz 33                                   ; -> L_1698
  1614: s_nop 0
  1618: v_cvt_f32_i32_e32 v23, v33
  161c: v_sub_f32_e32 v25, 0.5, v15
  1620: v_cvt_f32_i32_e32 v26, v36
  1624: v_sub_f32_e32 v27, 0.5, v19
  1628: v_sub_f32_e32 v28, 0.5, v12
  162c: v_add_f32_e32 v30, v25, v23
  1630: v_cvt_f32_i32_e32 v25, v10
  1634: v_add_f32_e32 v26, v27, v26
  1638: v_mul_legacy_f32_e32 v27, v30, v30
  163c: v_add_f32_e32 v25, v28, v25
  1640: v_fmac_f32_e32 v27, v26, v26
  1644: v_fmac_f32_e32 v27, v25, v25
  1648: v_rsq_f32_e32 v27, v27
  164c: v_mul_legacy_f32_e32 v23, v27, v30
  1650: v_mul_legacy_f32_e32 v9, v27, v26
  1654: v_mul_legacy_f32_e32 v25, v27, v25
  1658: v_mul_legacy_f32_e64 v23, -v4, v23
  1660: v_fmac_f32_e64 v23, -v2, v9
  1668: v_fmac_f32_e64 v23, v25, -v3 clamp
  1670: v_cmp_gt_f32_e64 s1, v23, v32
  1678: v_max_f32_e32 v32, v23, v32
  167c: v_cndmask_b32_e64 v7, v7, v36, s1
  1684: v_cndmask_b32_e64 v6, v6, v33, s1
  168c: v_cndmask_b32_e64 v5, v5, v10, s1
  1694: s_nop 0
L_1698:
  1698: s_mov_b32 exec_lo, s3
  169c: v_add_nc_u32_e32 v23, 1, v10
  16a0: v_cmp_le_u32_e64 s1, s13, v23
  16a8: s_or_b32 s2, s1, s2
  16ac: s_xor_b32 s2, s2, -1
  16b0: s_and_saveexec_b32 s3, s2
  16b4: s_cbranch_execz 38                                   ; -> L_1750
  16b8: v_or3_b32 v25, v23, v36, v33
  16c0: s_mov_b32 s16, exec_lo
  16c4: v_cmpx_lt_i32_e32 -1, v25
  16c8: s_cbranch_execz 33                                   ; -> L_1750
  16cc: s_nop 0
  16d0: v_cvt_f32_i32_e32 v25, v33
  16d4: v_sub_f32_e32 v26, 0.5, v15
  16d8: v_cvt_f32_i32_e32 v27, v36
  16dc: v_sub_f32_e32 v28, 0.5, v19
  16e0: v_sub_f32_e32 v29, 0.5, v12
  16e4: v_add_f32_e32 v25, v26, v25
  16e8: v_cvt_f32_i32_e32 v26, v23
  16ec: v_add_f32_e32 v27, v28, v27
  16f0: v_mul_legacy_f32_e32 v28, v25, v25
  16f4: v_add_f32_e32 v26, v29, v26
  16f8: v_fmac_f32_e32 v28, v27, v27
  16fc: v_fmac_f32_e32 v28, v26, v26
  1700: v_rsq_f32_e32 v28, v28
  1704: v_mul_legacy_f32_e32 v25, v28, v25
  1708: v_mul_legacy_f32_e32 v27, v28, v27
  170c: v_mul_legacy_f32_e32 v26, v28, v26
  1710: v_mul_legacy_f32_e64 v25, -v4, v25
  1718: v_fmac_f32_e64 v25, -v2, v27
  1720: v_fmac_f32_e64 v25, v26, -v3 clamp
  1728: v_cmp_gt_f32_e64 s2, v25, v32
  1730: v_max_f32_e32 v32, v25, v32
  1734: v_cndmask_b32_e64 v7, v7, v36, s2
  173c: v_cndmask_b32_e64 v6, v6, v33, s2
  1744: v_cndmask_b32_e64 v5, v5, v23, s2
  174c: s_nop 0
L_1750:
  1750: s_mov_b32 exec_lo, s3
  1754: v_add_nc_u32_e32 v25, 1, v33
  1758: s_add_i32 s3, s17, 1
  175c: v_cmp_le_u32_e64 s2, s12, v25
  1764: s_or_b32 s2, vcc_lo, s2
  1768: s_or_b32 s0, s0, s2
  176c: s_xor_b32 s0, s0, -1
  1770: s_and_saveexec_b32 s0, s0
  1774: s_cbranch_execz 34                                   ; -> L_1800
  1778: v_or3_b32 v26, v10, v36, v25
  1780: s_mov_b32 s16, exec_lo
  1784: v_cmpx_lt_i32_e32 -1, v26
  1788: s_cbranch_execz 29                                   ; -> L_1800
  178c: s_nop 0
  1790: v_cvt_f32_i32_e32 v26, v25
  1794: v_sub_f32_e32 v27, 0.5, v15
  1798: v_cvt_f32_i32_e32 v28, v36
  179c: v_sub_f32_e32 v29, 0.5, v19
  17a0: v_sub_f32_e32 v30, 0.5, v12
  17a4: v_add_f32_e32 v26, v27, v26
  17a8: v_cvt_f32_i32_e32 v27, v10
  17ac: v_add_f32_e32 v28, v29, v28
  17b0: v_mul_legacy_f32_e32 v29, v26, v26
  17b4: v_add_f32_e32 v27, v30, v27
  17b8: v_fmac_f32_e32 v29, v28, v28
  17bc: v_fmac_f32_e32 v29, v27, v27
  17c0: v_rsq_f32_e32 v29, v29
  17c4: v_mul_legacy_f32_e32 v26, v29, v26
  17c8: v_mul_legacy_f32_e32 v28, v29, v28
  17cc: v_mul_legacy_f32_e32 v9, v29, v27
  17d0: v_mul_legacy_f32_e64 v26, -v4, v26
  17d8: v_fmac_f32_e64 v26, -v2, v28
  17e0: v_fmac_f32_e64 v26, v9, -v3 clamp
  17e8: v_cmp_gt_f32_e32 vcc_lo, v26, v32
  17ec: v_max_f32_e32 v32, v26, v32
  17f0: v_cndmask_b32_e32 v7, v7, v36, vcc_lo
  17f4: v_cndmask_b32_e32 v6, v6, v25, vcc_lo
  17f8: v_cndmask_b32_e32 v5, v5, v10, vcc_lo
  17fc: s_nop 0
L_1800:
  1800: s_mov_b32 exec_lo, s0
  1804: s_or_b32 s1, s1, s2
  1808: s_add_i32 s0, s3, 1
  180c: s_xor_b32 s1, s1, -1
  1810: s_and_saveexec_b32 s1, s1
  1814: s_cbranch_execz 34                                   ; -> L_18a0
  1818: v_or3_b32 v26, v23, v36, v25
  1820: s_mov_b32 s2, exec_lo
  1824: v_cmpx_lt_i32_e32 -1, v26
  1828: s_cbranch_execz 29                                   ; -> L_18a0
  182c: s_nop 0
  1830: v_cvt_f32_i32_e32 v26, v25
  1834: v_sub_f32_e32 v27, 0.5, v15
  1838: v_cvt_f32_i32_e32 v28, v36
  183c: v_sub_f32_e32 v29, 0.5, v19
  1840: v_sub_f32_e32 v30, 0.5, v12
  1844: v_add_f32_e32 v26, v27, v26
  1848: v_cvt_f32_i32_e32 v27, v23
  184c: v_add_f32_e32 v28, v29, v28
  1850: v_mul_legacy_f32_e32 v29, v26, v26
  1854: v_add_f32_e32 v27, v30, v27
  1858: v_fmac_f32_e32 v29, v28, v28
  185c: v_fmac_f32_e32 v29, v27, v27
  1860: v_rsq_f32_e32 v29, v29
  1864: v_mul_legacy_f32_e32 v26, v29, v26
  1868: v_mul_legacy_f32_e32 v28, v29, v28
  186c: v_mul_legacy_f32_e32 v9, v29, v27
  1870: v_mul_legacy_f32_e64 v26, -v4, v26
  1878: v_fmac_f32_e64 v26, -v2, v28
  1880: v_fmac_f32_e64 v26, v9, -v3 clamp
  1888: v_cmp_gt_f32_e32 vcc_lo, v26, v32
  188c: v_max_f32_e32 v32, v26, v32
  1890: v_cndmask_b32_e32 v7, v7, v36, vcc_lo
  1894: v_cndmask_b32_e32 v6, v6, v25, vcc_lo
  1898: v_cndmask_b32_e32 v5, v5, v23, vcc_lo
  189c: s_nop 0
L_18a0:
  18a0: s_mov_b32 exec_lo, s1
  18a4: s_add_i32 s0, s0, 1
  18a8: s_add_i32 s17, s0, 1
  18ac: s_cmp_eq_u32 s17, 8
  18b0: s_cbranch_scc0 -185                                  ; -> L_15d0
  18b4: s_mov_b32 s16, exec_lo
  18b8: v_cmpx_ne_u32_e32 -1, v7
  18bc: s_cbranch_execz 28                                   ; -> L_1930
  18c0: v_cvt_f32_u32_e32 v2, v8
  18c4: s_buffer_load_dword s17, s[28:31], 0x74
  18cc: v_mul_lo_u32 v3, s13, v7
  18d4: s_load_dwordx4 s[0:3], s[4:5], 0xec0
  18dc: v_mul_lo_u32 v6, s13, v6
  18e4: v_cvt_u32_f32_e32 v2, v2
  18e8: v_mul_lo_u32 v2, s12, v2
  18f0: v_mul_lo_u32 v7, v3, s12
  18f8: v_mul_lo_u32 v2, v2, s12
  1900: s_waitcnt lgkmcnt(0)
  1904: v_mov_b32_e32 v4, s17
  1908: v_mov_b32_e32 v3, s17
  190c: v_mul_lo_u32 v2, v2, s13
  1914: v_add_nc_u32_e32 v8, v5, v2
  1918: v_mov_b32_e32 v2, s17
  191c: v_mov_b32_e32 v5, s17
  1920: v_add3_u32 v6, v8, v6, v7
  1928: buffer_store_format_xyzw v[2:5], v6, s[0:3], 0 idxen
L_1930:
  1930: s_mov_b32 exec_lo, s15
  1934: v_mov_b32_e32 v23, 0
L_1938:
  1938: s_andn2_b32 exec_lo, s14, exec_lo
  193c: s_cbranch_execz 0x156                                ; -> L_1e98
  1940: s_buffer_load_dwordx4 s[0:3], s[8:11], 0x634
  1948: s_buffer_load_dword s4, s[8:11], 0x690
  1950: v_fmac_f32_e32 v10, v31, v2
  1954: v_fmac_f32_e32 v9, v31, v4
  1958: v_fmac_f32_e32 v8, v31, v3
  195c: s_mov_b32 s13, 0
  1960: s_mov_b32 s5, exec_lo
  1964: v_mov_b32_e32 v16, v10
  1968: v_mov_b32_e32 v15, v9
  196c: v_mov_b32_e32 v14, v8
  1970: v_fmac_f32_e32 v16, 0xbe800000, v2                   ; 0xbe800000=-0.25f
  1978: v_fmac_f32_e32 v15, 0xbe800000, v4                   ; 0xbe800000=-0.25f
  1980: v_fmac_f32_e32 v14, 0xbe800000, v3                   ; 0xbe800000=-0.25f
  1988: s_waitcnt lgkmcnt(0)
  198c: v_fma_f32 v25, s3, v15, s1
  1994: v_fma_f32 v22, s4, v14, s2
  199c: v_fma_f32 v27, s3, v16, s0
  19a4: s_mov_b32 s4, exec_lo
  19a8: s_branch 19                                          ; -> L_19f8
  19ac: s_nop 0
L_19b0:
  19b0: s_and_b32 exec_lo, s0, s5
  19b4: s_add_i32 s13, s13, 1
  19b8: s_lshl_b32 s0, s13, 4
  19bc: s_add_i32 s1, s0, 0x634
  19c4: s_add_i32 s12, s0, 0x690
  19cc: s_buffer_load_dwordx4 s[0:3], s[8:11], s1
  19d4: s_buffer_load_dword s12, s[8:11], s12
  19dc: s_waitcnt lgkmcnt(0)
  19e0: v_fma_f32 v27, s3, v16, s0
  19e8: v_fma_f32 v25, s3, v15, s1
  19f0: v_fma_f32 v22, s12, v14, s2
L_19f8:
  19f8: v_cmp_ge_f32_e64 s0, |v27|, 1.0
  1a00: s_mov_b32 null, 0
  1a04: v_cmp_ge_f32_e64 s1, |v25|, 1.0
  1a0c: v_cmp_ge_f32_e64 s2, |v22|, 1.0
  1a14: v_mov_b32_e32 v12, s13
  1a18: v_and_b32_e32 v19, 0x7fffffff, v27
  1a20: v_and_b32_e32 v24, 0x7fffffff, v25
  1a28: v_and_b32_e32 v26, 0x7fffffff, v22
  1a30: v_mov_b32_e32 v28, 0
  1a34: s_or_b32 s0, s0, s1
  1a38: s_or_b32 s0, s0, s2
  1a3c: s_and_saveexec_b32 s0, s0
  1a40: s_cbranch_execz 9                                    ; -> L_1a68
  1a44: s_nop 0
  1a48: s_buffer_load_dword s1, s[8:11], 0x730
  1a50: s_waitcnt lgkmcnt(0)
  1a54: s_add_i32 s1, s1, -1
  1a58: s_cmp_gt_u32 s1, s13
  1a5c: s_cselect_b32 s1, -1, 0
  1a60: v_mov_b32_e32 v28, s1
  1a64: s_nop 0
L_1a68:
  1a68: s_mov_b32 exec_lo, s0
  1a6c: v_cmp_eq_u32_e32 vcc_lo, -1, v28
  1a70: s_xor_b32 s0, vcc_lo, -1
  1a74: s_and_saveexec_b32 s0, s0
  1a78: s_andn2_b32 s5, s5, exec_lo
  1a7c: s_cbranch_scc1 -52                                   ; -> L_19b0
  1a80: s_mov_b32 exec_lo, s4
  1a84: v_cmp_lt_f32_e32 vcc_lo, 1.0, v19
  1a88: v_cmp_lt_f32_e64 s0, 1.0, v24
  1a90: v_cmp_lt_f32_e64 s1, 1.0, v26
  1a98: s_or_b32 s0, vcc_lo, s0
  1a9c: s_or_b32 s0, s0, s1
  1aa0: s_xor_b32 s0, s0, -1
  1aa4: s_and_saveexec_b32 s12, s0
  1aa8: s_cbranch_execz 0xf3                                 ; -> L_1e78
  1aac: s_buffer_load_dwordx2 s[4:5], s[8:11], 0x58c
  1ab4: v_fma_f32 v24, v22, 0.5, 0.5
  1abc: v_fma_f32 v29, v27, 0.5, 0.5
  1ac4: v_mov_b32_e32 v39, -1
  1ac8: v_mov_b32_e32 v37, 0
  1acc: s_mov_b32 s9, 0
  1ad0: v_mov_b32_e32 v15, v39
  1ad4: v_mov_b32_e32 v16, v39
  1ad8: s_waitcnt lgkmcnt(0)
  1adc: v_cvt_f32_u32_e32 v26, s5
  1ae0: v_cvt_f32_u32_e32 v28, s4
  1ae4: v_fma_f32 v22, v26, v24, -0.5
  1aec: v_mul_legacy_f32_e32 v24, v26, v24
  1af0: v_fma_f32 v26, v25, 0.5, 0.5
  1af8: v_fma_f32 v27, v28, v29, -0.5
  1b00: v_cvt_i32_f32_e32 v44, v22
  1b04: v_fma_f32 v25, v28, v26, -0.5
  1b0c: v_mul_legacy_f32_e32 v26, v28, v26
  1b10: v_cvt_i32_f32_e32 v27, v27
  1b14: v_mul_legacy_f32_e32 v28, v28, v29
  1b18: v_cvt_i32_f32_e32 v38, v25
  1b1c: s_nop 0
L_1b20:
  1b20: s_lshr_b32 s0, s9, 2
  1b24: v_cmp_le_u32_e64 s1, s4, v38
  1b2c: v_add_nc_u32_e32 v29, s0, v27
  1b30: v_cmp_le_u32_e64 s0, s5, v44
  1b38: v_cmp_le_u32_e32 vcc_lo, s4, v29
  1b3c: s_or_b32 s2, vcc_lo, s1
  1b40: s_or_b32 s1, s0, s2
  1b44: s_xor_b32 s1, s1, -1
  1b48: s_and_saveexec_b32 s3, s1
  1b4c: s_cbranch_execz 38                                   ; -> L_1be8
  1b50: v_or3_b32 v30, v44, v29, v38
  1b58: s_mov_b32 s8, exec_lo
  1b5c: v_cmpx_lt_i32_e32 -1, v30
  1b60: s_cbranch_execz 33                                   ; -> L_1be8
  1b64: s_nop 0
  1b68: v_cvt_f32_i32_e32 v30, v38
  1b6c: v_sub_f32_e32 v31, 0.5, v26
  1b70: v_cvt_f32_i32_e32 v32, v29
  1b74: v_sub_f32_e32 v33, 0.5, v28
  1b78: v_sub_f32_e32 v34, 0.5, v24
  1b7c: v_add_f32_e32 v30, v31, v30
  1b80: v_cvt_f32_i32_e32 v31, v44
  1b84: v_add_f32_e32 v32, v33, v32
  1b88: v_mul_legacy_f32_e32 v33, v30, v30
  1b8c: v_add_f32_e32 v31, v34, v31
  1b90: v_fmac_f32_e32 v33, v32, v32
  1b94: v_fmac_f32_e32 v33, v31, v31
  1b98: v_rsq_f32_e32 v33, v33
  1b9c: v_mul_legacy_f32_e32 v30, v33, v30
  1ba0: v_mul_legacy_f32_e32 v32, v33, v32
  1ba4: v_mul_legacy_f32_e32 v25, v33, v31
  1ba8: v_mul_legacy_f32_e64 v30, -v4, v30
  1bb0: v_fmac_f32_e64 v30, -v2, v32
  1bb8: v_fmac_f32_e64 v30, v25, -v3 clamp
  1bc0: v_cmp_gt_f32_e64 s1, v30, v37
  1bc8: v_max_f32_e32 v37, v30, v37
  1bcc: v_cndmask_b32_e64 v16, v16, v29, s1
  1bd4: v_cndmask_b32_e64 v15, v15, v38, s1
  1bdc: v_cndmask_b32_e64 v39, v39, v44, s1
  1be4: s_nop 0
L_1be8:
  1be8: s_mov_b32 exec_lo, s3
  1bec: v_add_nc_u32_e32 v40, 1, v44
  1bf0: v_cmp_le_u32_e64 s1, s5, v40
  1bf8: s_or_b32 s2, s1, s2
  1bfc: s_xor_b32 s2, s2, -1
  1c00: s_and_saveexec_b32 s3, s2
  1c04: s_cbranch_execz 38                                   ; -> L_1ca0
  1c08: v_or3_b32 v31, v40, v29, v38
  1c10: s_mov_b32 s8, exec_lo
  1c14: v_cmpx_lt_i32_e32 -1, v31
  1c18: s_cbranch_execz 33                                   ; -> L_1ca0
  1c1c: s_nop 0
  1c20: v_cvt_f32_i32_e32 v31, v38
  1c24: v_sub_f32_e32 v32, 0.5, v26
  1c28: v_cvt_f32_i32_e32 v33, v29
  1c2c: v_sub_f32_e32 v34, 0.5, v28
  1c30: v_sub_f32_e32 v35, 0.5, v24
  1c34: v_add_f32_e32 v31, v32, v31
  1c38: v_cvt_f32_i32_e32 v32, v40
  1c3c: v_add_f32_e32 v33, v34, v33
  1c40: v_mul_legacy_f32_e32 v34, v31, v31
  1c44: v_add_f32_e32 v32, v35, v32
  1c48: v_fmac_f32_e32 v34, v33, v33
  1c4c: v_fmac_f32_e32 v34, v32, v32
  1c50: v_rsq_f32_e32 v34, v34
  1c54: v_mul_legacy_f32_e32 v31, v34, v31
  1c58: v_mul_legacy_f32_e32 v33, v34, v33
  1c5c: v_mul_legacy_f32_e32 v32, v34, v32
  1c60: v_mul_legacy_f32_e64 v31, -v4, v31
  1c68: v_fmac_f32_e64 v31, -v2, v33
  1c70: v_fmac_f32_e64 v31, v32, -v3 clamp
  1c78: v_cmp_gt_f32_e64 s2, v31, v37
  1c80: v_max_f32_e32 v37, v31, v37
  1c84: v_cndmask_b32_e64 v16, v16, v29, s2
  1c8c: v_cndmask_b32_e64 v15, v15, v38, s2
  1c94: v_cndmask_b32_e64 v39, v39, v40, s2
  1c9c: s_nop 0
L_1ca0:
  1ca0: s_mov_b32 exec_lo, s3
  1ca4: v_add_nc_u32_e32 v22, 1, v38
  1ca8: s_add_i32 s3, s9, 1
  1cac: v_cmp_le_u32_e64 s2, s4, v22
  1cb4: s_or_b32 s2, vcc_lo, s2
  1cb8: s_or_b32 s0, s0, s2
  1cbc: s_xor_b32 s0, s0, -1
  1cc0: s_and_saveexec_b32 s0, s0
  1cc4: s_cbranch_execz 34                                   ; -> L_1d50
  1cc8: v_or3_b32 v32, v44, v29, v22
  1cd0: s_mov_b32 s8, exec_lo
  1cd4: v_cmpx_lt_i32_e32 -1, v32
  1cd8: s_cbranch_execz 29                                   ; -> L_1d50
  1cdc: s_nop 0
  1ce0: v_cvt_f32_i32_e32 v32, v22
  1ce4: v_sub_f32_e32 v33, 0.5, v26
  1ce8: v_cvt_f32_i32_e32 v34, v29
  1cec: v_sub_f32_e32 v35, 0.5, v28
  1cf0: v_sub_f32_e32 v36, 0.5, v24
  1cf4: v_add_f32_e32 v32, v33, v32
  1cf8: v_cvt_f32_i32_e32 v33, v44
  1cfc: v_add_f32_e32 v34, v35, v34
  1d00: v_mul_legacy_f32_e32 v35, v32, v32
  1d04: v_add_f32_e32 v33, v36, v33
  1d08: v_fmac_f32_e32 v35, v34, v34
  1d0c: v_fmac_f32_e32 v35, v33, v33
  1d10: v_rsq_f32_e32 v35, v35
  1d14: v_mul_legacy_f32_e32 v31, v35, v32
  1d18: v_mul_legacy_f32_e32 v19, v35, v34
  1d1c: v_mul_legacy_f32_e32 v33, v35, v33
  1d20: v_mul_legacy_f32_e64 v32, -v4, v31
  1d28: v_fmac_f32_e64 v32, -v2, v19
  1d30: v_fmac_f32_e64 v32, v33, -v3 clamp
  1d38: v_cmp_gt_f32_e32 vcc_lo, v32, v37
  1d3c: v_max_f32_e32 v37, v32, v37
  1d40: v_cndmask_b32_e32 v16, v16, v29, vcc_lo
  1d44: v_cndmask_b32_e32 v15, v15, v22, vcc_lo
  1d48: v_cndmask_b32_e32 v39, v39, v44, vcc_lo
  1d4c: s_nop 0
L_1d50:
  1d50: s_mov_b32 exec_lo, s0
  1d54: s_or_b32 s1, s1, s2
  1d58: s_add_i32 s0, s3, 1
  1d5c: s_xor_b32 s1, s1, -1
  1d60: s_and_saveexec_b32 s1, s1
  1d64: s_cbranch_execz 34                                   ; -> L_1df0
  1d68: v_or3_b32 v32, v40, v29, v22
  1d70: s_mov_b32 s2, exec_lo
  1d74: v_cmpx_lt_i32_e32 -1, v32
  1d78: s_cbranch_execz 29                                   ; -> L_1df0
  1d7c: s_nop 0
  1d80: v_cvt_f32_i32_e32 v32, v22
  1d84: v_sub_f32_e32 v33, 0.5, v26
  1d88: v_cvt_f32_i32_e32 v34, v29
  1d8c: v_sub_f32_e32 v35, 0.5, v28
  1d90: v_sub_f32_e32 v36, 0.5, v24
  1d94: v_add_f32_e32 v32, v33, v32
  1d98: v_cvt_f32_i32_e32 v33, v40
  1d9c: v_add_f32_e32 v34, v35, v34
  1da0: v_mul_legacy_f32_e32 v35, v32, v32
  1da4: v_add_f32_e32 v33, v36, v33
  1da8: v_fmac_f32_e32 v35, v34, v34
  1dac: v_fmac_f32_e32 v35, v33, v33
  1db0: v_rsq_f32_e32 v35, v35
  1db4: v_mul_legacy_f32_e32 v31, v35, v32
  1db8: v_mul_legacy_f32_e32 v19, v35, v34
  1dbc: v_mul_legacy_f32_e32 v33, v35, v33
  1dc0: v_mul_legacy_f32_e64 v32, -v4, v31
  1dc8: v_fmac_f32_e64 v32, -v2, v19
  1dd0: v_fmac_f32_e64 v32, v33, -v3 clamp
  1dd8: v_cmp_gt_f32_e32 vcc_lo, v32, v37
  1ddc: v_max_f32_e32 v37, v32, v37
  1de0: v_cndmask_b32_e32 v16, v16, v29, vcc_lo
  1de4: v_cndmask_b32_e32 v15, v15, v22, vcc_lo
  1de8: v_cndmask_b32_e32 v39, v39, v40, vcc_lo
  1dec: s_nop 0
L_1df0:
  1df0: s_mov_b32 exec_lo, s1
  1df4: s_add_i32 s0, s0, 1
  1df8: s_add_i32 s9, s0, 1
  1dfc: s_cmp_eq_u32 s9, 8
  1e00: s_cbranch_scc0 -185                                  ; -> L_1b20
  1e04: s_mov_b32 s8, exec_lo
  1e08: v_cmpx_ne_u32_e32 -1, v16
  1e0c: s_cbranch_execz 26                                   ; -> L_1e78
  1e10: v_cvt_f32_u32_e32 v2, v12
  1e14: v_mul_lo_u32 v3, s5, v16
  1e1c: s_load_dwordx4 s[0:3], s[6:7], 0xa0
  1e24: v_mul_lo_u32 v4, s5, v15
  1e2c: v_mov_b32_e32 v24, 64
  1e30: v_cvt_u32_f32_e32 v2, v2
  1e34: v_mov_b32_e32 v25, 64
  1e38: v_mov_b32_e32 v26, 64
  1e3c: v_mov_b32_e32 v27, 64
  1e40: v_mul_lo_u32 v3, v3, s4
  1e48: v_mul_lo_u32 v2, s4, v2
  1e50: v_mul_lo_u32 v2, v2, s4
  1e58: v_mul_lo_u32 v2, v2, s5
  1e60: v_add_nc_u32_e32 v2, v39, v2
  1e64: v_add3_u32 v2, v2, v4, v3
  1e6c: s_waitcnt lgkmcnt(0)
  1e70: buffer_store_format_xyzw v[24:27], v2, s[0:3], 0 idxen
L_1e78:
  1e78: s_mov_b32 exec_lo, s12
  1e7c: v_sub_f32_e32 v2, v5, v9
  1e80: v_sub_f32_e32 v3, v6, v10
  1e84: v_sub_f32_e32 v4, v7, v8
  1e88: v_mul_legacy_f32_e32 v2, v2, v2
  1e8c: v_fmac_f32_e32 v2, v3, v3
  1e90: v_fmac_f32_e32 v2, v4, v4
  1e94: v_sqrt_f32_e32 v31, v2
L_1e98:
  1e98: s_mov_b32 exec_lo, s42
  1e9c: s_buffer_load_dword s1, s[28:31], null
  1ea4: v_cmp_ne_u32_e32 vcc_lo, 0, v20
  1ea8: v_cmp_ne_u32_e64 s0, 0, v23
  1eb0: v_mul_legacy_f32_e32 v4, 0x44ffe000, v21             ; 0x44ffe000=2047f
  1eb8: s_waitcnt vmcnt(0)
  1ebc: v_lshlrev_b32_e32 v5, 11, v18
  1ec0: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  1ec8: v_cvt_f16_f32_e32 v6, v31
  1ecc: v_cndmask_b32_e64 v3, 0, 2.0, vcc_lo
  1ed4: v_cndmask_b32_e64 v2, 0, 0x80000000, s0              ; 0x80000000=-0f
  1ee0: v_mul_legacy_f32_e32 v7, 0x44ffe000, v17             ; 0x44ffe000=2047f
  1ee8: v_and_b32_e32 v5, 0xffff800, v5
  1ef0: v_cvt_u32_f32_e32 v4, v4
  1ef4: v_or_b32_e32 v15, v2, v3
  1ef8: v_and_b32_e32 v3, 0x7fff, v6
  1f00: v_lshlrev_b32_e32 v6, 17, v13
  1f04: v_cvt_u32_f32_sdwa v2, v7 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  1f0c: v_and_or_b32 v8, v11, 0x3ff, v6
  1f18: s_waitcnt lgkmcnt(0)
  1f1c: v_fmac_f32_e32 v0, s1, v1
  1f20: v_mov_b32_e32 v10, v8
  1f24: v_mul_legacy_f32_e32 v7, 0x40400000, v0              ; 0x40400000=3f
  1f2c: v_or3_b32 v0, v15, v4, v5
  1f34: v_or3_b32 v4, v2, v3, 0xf8000000                     ; 0xf8000000=f16(0,-32768)
  1f40: v_mov_b32_e32 v9, v8
  1f44: v_mov_b32_e32 v11, v8
  1f48: v_cvt_u32_f32_e32 v12, v7
  1f4c: v_mov_b32_e32 v2, v0
  1f50: v_mov_b32_e32 v1, v0
  1f54: v_mov_b32_e32 v3, v0
  1f58: v_mov_b32_e32 v6, v4
  1f5c: v_mov_b32_e32 v5, v4
  1f60: v_mov_b32_e32 v7, v4
  1f64: v_add_nc_u32_e32 v14, 1, v12
  1f68: v_add_nc_u32_e32 v13, 2, v12
  1f6c: buffer_store_format_xyzw v[4:7], v12, s[24:27], 0 idxen
  1f74: buffer_store_format_xyzw v[8:11], v14, s[24:27], 0 idxen
  1f7c: buffer_store_format_xyzw v[0:3], v13, s[24:27], 0 idxen
L_1f84:
  1f84: s_endpgm
