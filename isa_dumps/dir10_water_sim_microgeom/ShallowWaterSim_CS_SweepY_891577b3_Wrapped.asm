; ============================================================================
; SHADER: ShallowWaterSim:CS_SweepY_891577b3_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x760 (1528B, header) | INSNS: 309 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 92 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 83 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg= 81 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg= 12 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x028 ( 40) reg=  9 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=92 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=83 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=81 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=18 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=9 tbl_off=0x028
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: s_lshl_b32 s36, s2, 4
  0010: s_load_dwordx8 s[8:15], s[4:5], null
  0018: s_load_dwordx8 s[24:31], s[4:5], 32
  0020: s_mul_i32 s37, s6, 15
  0024: v_add_nc_u32_e32 v2, s36, v0
  0028: v_add_nc_u32_e32 v3, s37, v1
  002c: s_load_dwordx8 s[16:23], s[4:5], 64
  0034: s_load_dwordx4 s[32:35], s[4:5], 0xa0
  003c: v_lshl_add_u32 v10, v1, 4, v0
  0044: v_cmp_eq_u32_e64 s[2:3], 0, v2
  004c: s_waitcnt lgkmcnt(0)
  0050: image_load v8, v[2:3], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0058: s_buffer_load_dwordx2 s[0:1], s[32:35], 16
  0060: s_waitcnt lgkmcnt(0)
  0064: s_add_i32 s6, s0, -1
  0068: v_nop
  006c: s_add_i32 s24, s1, -1
  0070: v_cmp_eq_u32_e64 s[0:1], 0, v3
  0078: v_cmp_eq_u32_e64 s[6:7], s6, v2
  0080: v_cmp_eq_u32_e32 vcc, s24, v3
  0084: s_or_b64 s[2:3], s[2:3], s[0:1]
  0088: s_or_b64 s[2:3], s[2:3], s[6:7]
  008c: s_or_b64 s[6:7], vcc, s[2:3]
  0090: s_and_saveexec_b64 s[2:3], s[6:7]
  0094: s_cbranch_execz 9                                    ; -> L_00bc
  0098: s_and_saveexec_b64 s[0:1], s[0:1]
  009c: s_cbranch_execz 2                                    ; -> L_00a8
  00a0: s_waitcnt vmcnt(0)
  00a4: v_or_b32_e32 v8, 16, v8
L_00a8:
  00a8: s_andn2_b64 exec, s[0:1], exec
  00ac: s_cbranch_execz 3                                    ; -> L_00bc
  00b0: s_waitcnt vmcnt(0)
  00b4: v_or_b32_e32 v7, 8, v8
  00b8: v_cndmask_b32_e32 v8, v8, v7, vcc
L_00bc:
  00bc: s_mov_b64 exec, s[2:3]
  00c0: image_load v[4:7], v[2:3], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00c8: v_lshl_add_u32 v0, v0, 4, v0
  00d0: s_mov_b64 s[0:1], exec
  00d4: v_add_nc_u32_e32 v9, v0, v1
  00d8: v_add_nc_u32_e32 v0, 1, v9
  00dc: v_lshlrev_b32_e32 v11, 4, v9
  00e0: v_lshlrev_b32_e32 v13, 4, v0
  00e4: s_waitcnt vmcnt(0)
  00e8: ds_write2_b32 v13, v6, v7 offset0:2 offset1:3
  00f0: ds_write2_b32 v11, v4, v5 offset0:4 offset1:5
  00f8: v_cmpx_gt_u32_e32 17, v10
  00fc: s_cbranch_execz 13                                   ; -> L_0134
  0100: s_add_i32 s2, s37, -1
  0104: v_add_nc_u32_e32 v11, s36, v10
  0108: v_mov_b32_e32 v12, s2
  010c: v_lshlrev_b32_e32 v15, 4, v10
  0110: image_load v[11:14], v[11:12], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0118: v_lshl_add_u32 v10, v10, 8, v15
  0120: s_waitcnt vmcnt(0)
  0124: ds_write2_b32 v10, v13, v14 offset0:2 offset1:3
  012c: ds_write2_b32 v10, v11, v12 offset1:1
L_0134:
  0134: s_mov_b64 exec, s[0:1]
  0138: s_waitcnt lgkmcnt(0)
  013c: s_barrier
  0140: v_lshlrev_b32_e32 v16, 4, v9
  0144: v_and_b32_e32 v14, 24, v8
  0148: v_lshlrev_b32_e32 v13, 2, v9
  014c: s_mov_b64 s[0:1], exec
  0150: ds_read2_b32 v[10:11], v16 offset1:1
  0158: ds_read_b32 v12, v16 offset:8
  0160: v_cmpx_ne_u32_e32 0, v14
  0164: s_cbranch_execz 43                                   ; -> L_0214
  0168: ds_read2_b32 v[14:15], v16 offset0:3 offset1:11
  0170: ds_read2_b32 v[16:17], v16 offset0:9 offset1:10
  0178: v_and_b32_e32 v19, 16, v8
  017c: v_mov_b32_e32 v18, 1.0
  0180: s_mov_b64 s[2:3], exec
  0184: v_cmpx_eq_u32_e32 0, v19
  0188: s_cbranch_execz 11                                   ; -> L_01b8
  018c: s_waitcnt lgkmcnt(0)
  0190: v_lshrrev_b32_e32 v16, 3, v8
  0194: v_and_b32_e32 v16, 1, v16
  0198: v_cmp_eq_u32_e32 vcc, 1, v16
  019c: v_cndmask_b32_e32 v19, 0, v14, vcc
  01a0: v_cndmask_b32_e32 v14, 0, v15, vcc
  01a4: v_cndmask_b32_e32 v16, 0, v11, vcc
  01a8: v_cndmask_b32_e32 v17, 0, v12, vcc
  01ac: v_cndmask_b32_e64 v18, 0, -1.0, vcc
  01b4: v_mov_b32_e32 v15, v19
L_01b8:
  01b8: s_mov_b64 exec, s[2:3]
  01bc: s_waitcnt lgkmcnt(1)
  01c0: v_cmp_nlt_f32_e32 vcc, 0xc47a0000, v14               ; 0xc47a0000=-1000f
  01c8: s_or_b64 s[2:3], s[6:7], vcc
  01cc: s_and_saveexec_b64 s[2:3], s[2:3]
  01d0: s_cbranch_execz 16                                   ; -> L_0214
  01d4: s_buffer_load_dword s18, s[32:35], 52
  01dc: s_buffer_load_dword s16, s[32:35], 0x68
  01e4: s_waitcnt lgkmcnt(0)
  01e8: v_mul_legacy_f32_e32 v4, v17, v18
  01ec: v_mul_legacy_f32_e32 v5, v16, v18
  01f0: v_mov_b32_e32 v7, v15
  01f4: v_min_f32_e32 v4, 0, v4
  01f8: v_mul_legacy_f32_e32 v5, v5, v18
  01fc: v_mul_legacy_f32_e32 v6, v4, v18
  0200: v_sub_f32_e32 v4, s18, v15
  0204: s_cmp_eq_u32 s16, 0
  0208: s_cselect_b64 s[16:17], exec, 0
  020c: v_cndmask_b32_e64 v4, v4, s18, s[16:17]
L_0214:
  0214: s_mov_b64 exec, s[0:1]
  0218: s_waitcnt lgkmcnt(0)
  021c: s_barrier
  0220: v_rcp_f32_e32 v14, v10
  0224: v_max_f32_e32 v23, 0, v4
  0228: v_cmp_le_f32_e32 vcc, 0, v10
  022c: v_max_f32_e32 v24, 0, v10
  0230: v_mul_legacy_f32_e32 v20, v6, v6
  0234: v_rcp_f32_e32 v16, v4
  0238: v_mul_legacy_f32_e32 v21, v23, v23
  023c: v_cmp_lt_f32_e64 s[0:1], 0, v24
  0244: v_mul_legacy_f32_e32 v15, v12, v14
  0248: v_mul_legacy_f32_e32 v14, v11, v14
  024c: v_rcp_f32_e32 v27, v23
  0250: v_mul_legacy_f32_e32 v17, v6, v16
  0254: v_cndmask_b32_e32 v18, 0, v14, vcc
  0258: v_cndmask_b32_e32 v14, 0, v15, vcc
  025c: v_cmp_le_f32_e32 vcc, 0, v4
  0260: v_mul_legacy_f32_e32 v16, v5, v16
  0264: v_sqrt_f32_e32 v25, v24
  0268: v_cndmask_b32_e32 v22, 0, v17, vcc
  026c: v_cndmask_b32_e32 v19, 0, v16, vcc
  0270: v_mul_legacy_f32_e32 v16, v20, v27
  0274: v_mul_legacy_f32_e32 v20, v14, v24
  0278: v_rcp_f32_e32 v15, v24
  027c: v_mul_legacy_f32_e32 v17, v12, v12
  0280: v_cmp_gt_f32_e32 vcc, 0, v23
  0284: v_mul_legacy_f32_e32 v26, 0x40485a09, v25            ; 0x40485a09=3.130495f
  028c: v_mul_legacy_f32_e32 v18, v20, v18
  0290: v_mul_legacy_f32_e32 v20, v22, v23
  0294: s_and_b64 s[0:1], s[0:1], vcc
  0298: v_mul_legacy_f32_e32 v15, v17, v15
  029c: v_mul_legacy_f32_e32 v17, v24, v24
  02a0: v_mul_legacy_f32_e32 v20, v20, v19
  02a4: s_and_saveexec_b64 s[16:17], s[0:1]
  02a8: v_sub_f32_e32 v19, v14, v26
  02ac: v_fmac_f32_e32 v14, 0x40c85a09, v25                  ; 0x40c85a09=6.260991f
  02b4: s_andn2_b64 exec, s[16:17], exec
  02b8: s_cbranch_execz 46                                   ; -> L_0374
  02bc: v_sqrt_f32_e32 v28, v23
  02c0: v_cmp_gt_f32_e64 s[0:1], 0, v24
  02c8: v_cmp_lt_f32_e64 s[2:3], 0, v23
  02d0: s_and_b64 s[2:3], s[0:1], s[2:3]
  02d4: v_mul_legacy_f32_e32 v27, 0x40485a09, v28            ; 0x40485a09=3.130495f
  02dc: s_and_saveexec_b64 s[2:3], s[2:3]
  02e0: v_mov_b32_e32 v19, v22
  02e4: v_add_f32_e32 v14, v27, v22
  02e8: v_fmac_f32_e32 v19, 0xc0c85a09, v28                  ; 0xc0c85a09=-6.260991f
  02f0: s_andn2_b64 exec, s[2:3], exec
  02f4: s_cbranch_execz 31                                   ; -> L_0374
  02f8: v_bfrev_b32_e32 v19, 1
  02fc: v_mov_b32_e32 v29, 0
  0300: s_and_b64 s[0:1], s[0:1], vcc
  0304: s_xor_b64 s[0:1], s[0:1], -1
  0308: s_and_saveexec_b64 s[0:1], s[0:1]
  030c: s_cbranch_execz 23                                   ; -> L_036c
  0310: v_add_f32_e32 v19, v28, v25
  0314: v_mul_legacy_f32_e32 v25, v25, v14
  0318: v_add_f32_e64 v23, v23, v24 div:2
  0320: v_rcp_f32_e32 v19, v19
  0324: v_fmac_f32_e32 v25, v28, v22
  0328: v_add_f32_e32 v28, v27, v22
  032c: v_sub_f32_e32 v22, v22, v27
  0330: v_sqrt_f32_e32 v23, v23
  0334: v_mul_legacy_f32_e32 v24, v25, v19
  0338: v_add_f32_e32 v25, v26, v14
  033c: v_sub_f32_e32 v14, v14, v26
  0340: v_mov_b32_e32 v19, v24
  0344: v_fmac_f32_e32 v24, 0xc0485a09, v23                  ; 0xc0485a09=-3.130495f
  034c: v_fmac_f32_e32 v19, 0x40485a09, v23                  ; 0x40485a09=3.130495f
  0354: v_min_f32_e32 v23, v25, v19
  0358: v_max_f32_e32 v25, v28, v19
  035c: v_min3_f32 v19, v14, v24, v23
  0364: v_max3_f32 v29, v22, v24, v25
L_036c:
  036c: s_mov_b64 exec, s[0:1]
  0370: v_mov_b32_e32 v14, v29
L_0374:
  0374: s_mov_b64 exec, s[16:17]
  0378: v_cmp_le_f32_e32 vcc, 0, v19
  037c: v_cmp_lt_f32_e64 s[0:1], 0, v19
  0384: v_cmp_gt_f32_e64 s[2:3], 0, v14
  038c: v_cndmask_b32_e32 v22, 0, v10, vcc
  0390: v_cndmask_b32_e32 v23, 0, v12, vcc
  0394: v_cndmask_b32_e32 v24, 0, v11, vcc
  0398: s_or_b64 s[0:1], s[2:3], s[0:1]
  039c: s_xor_b64 s[0:1], s[0:1], -1
  03a0: s_and_saveexec_b64 s[0:1], s[0:1]
  03a4: s_cbranch_execz 20                                   ; -> L_03f8
  03a8: v_sub_f32_e32 v17, v17, v21
  03ac: v_sub_f32_e32 v21, v12, v6
  03b0: v_fmac_f32_e32 v15, 0x409ccccd, v17                  ; 0x409ccccd=4.9f
  03b8: v_sub_f32_e32 v17, v14, v19
  03bc: v_fmac_f32_e32 v21, v14, v4
  03c0: v_sub_f32_e32 v15, v15, v16
  03c4: v_sub_f32_e32 v16, v18, v20
  03c8: v_rcp_f32_e32 v18, v17
  03cc: v_fmac_f32_e64 v21, -v19, v10
  03d4: v_fmac_f32_e32 v15, v14, v6
  03d8: v_fmac_f32_e32 v16, v14, v5
  03dc: v_fmac_f32_e64 v15, -v19, v12
  03e4: v_fmac_f32_e64 v16, -v19, v11
  03ec: v_mul_legacy_f32_e32 v22, v21, v18
  03f0: v_mul_legacy_f32_e32 v23, v15, v18
  03f4: v_mul_legacy_f32_e32 v24, v16, v18
L_03f8:
  03f8: s_mov_b64 exec, s[0:1]
  03fc: v_cmp_ge_f32_e32 vcc, 0, v14
  0400: v_min_f32_e32 v26, 0, v19
  0404: v_sub_nc_u32_e32 v9, v13, v9
  0408: v_min_f32_e32 v27, 0, v14
  040c: v_cndmask_b32_e32 v20, v24, v5, vcc
  0410: v_cndmask_b32_e32 v17, v22, v4, vcc
  0414: v_cndmask_b32_e32 v23, v23, v6, vcc
  0418: v_lshlrev_b32_e32 v22, 2, v9
  041c: v_sub_f32_e32 v24, v20, v11
  0420: v_sub_f32_e32 v13, v17, v10
  0424: v_sub_f32_e32 v12, v23, v12
  0428: v_sub_f32_e32 v10, v4, v17
  042c: v_sub_f32_e32 v21, v5, v20
  0430: v_mul_legacy_f32_e32 v18, v24, v26
  0434: v_mul_legacy_f32_e32 v17, v26, v13
  0438: v_sub_f32_e32 v9, v6, v23
  043c: v_mul_legacy_f32_e32 v16, v26, v12
  0440: v_add_nc_u32_e32 v20, 0x1100, v22
  0448: v_fmac_f32_e32 v18, v27, v21
  044c: v_fmac_f32_e32 v17, v27, v10
  0450: v_fmac_f32_e32 v16, v27, v9
  0454: ds_write2_b32 v20, v17, v18 offset1:1
  045c: ds_write_b32 v22, v16 offset:4360
  0464: s_waitcnt lgkmcnt(0)
  0468: s_barrier
  046c: v_cmpx_gt_u32_e32 15, v1
  0470: s_cbranch_execz 96                                   ; -> L_05f4
  0474: v_and_b32_e32 v1, 1, v8
  0478: v_cmp_eq_u32_e32 vcc, 0, v1
  047c: s_or_b64 s[0:1], s[6:7], vcc
  0480: s_xor_b64 s[0:1], s[0:1], -1
  0484: s_and_saveexec_b64 s[0:1], s[0:1]
  0488: s_cbranch_execz 83                                   ; -> L_05d8
  048c: v_mov_b32_e32 v1, 0
  0490: s_mov_b64 s[2:3], exec
  0494: v_mov_b32_e32 v25, v1
  0498: v_mov_b32_e32 v22, v1
  049c: v_cmpx_le_f32_e32 0, v4
  04a0: s_cbranch_execz 36                                   ; -> L_0534
  04a4: v_mov_b32_e32 v1, 0
  04a8: s_buffer_load_dword s6, s[32:35], 24
  04b0: v_max_f32_e32 v23, 0, v19
  04b4: v_max_f32_e32 v27, 0, v14
  04b8: v_mov_b32_e32 v22, v4
  04bc: image_load v17, v1, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  04c4: v_lshlrev_b32_e32 v1, 2, v0
  04c8: v_mov_b32_e32 v25, v5
  04cc: v_lshl_add_u32 v8, v0, 3, v1
  04d4: v_add_nc_u32_e32 v0, 0x1100, v8
  04dc: ds_read2_b32 v[0:1], v0 offset1:1
  04e4: ds_read_b32 v18, v8 offset:4360
  04ec: s_waitcnt lgkmcnt(0)
  04f0: v_rcp_f32_e32 v19, s6
  04f4: v_fmac_f32_e32 v0, v23, v13
  04f8: v_fmac_f32_e32 v18, v23, v12
  04fc: v_fma_f32 v12, v23, v24, v1
  0504: v_mov_b32_e32 v1, v6
  0508: v_fmac_f32_e32 v0, v27, v10
  050c: v_fmac_f32_e32 v18, v27, v9
  0510: v_fmac_f32_e32 v12, v27, v21
  0514: s_waitcnt vmcnt(0)
  0518: v_mul_legacy_f32_e32 v11, v17, v19
  051c: v_fmac_f32_e64 v1, -v18, v11
  0524: v_fmac_f32_e64 v25, -v12, v11
  052c: v_fmac_f32_e64 v22, -v0, v11
L_0534:
  0534: s_mov_b64 exec, s[2:3]
  0538: s_buffer_load_dword s2, s[32:35], 64
  0540: v_bfi_b32 v4, 0x7fffffff, 1.0, v25
  054c: v_cmp_lg_f32_e32 vcc, 0, v25
  0550: v_mul_legacy_f32_e32 v6, v25, v25
  0554: v_mul_legacy_f32_e32 v9, v1, v1
  0558: v_bfi_b32 v5, 0x7fffffff, 1.0, v1
  0564: v_max_f32_e32 v0, 0, v22
  0568: v_cndmask_b32_e32 v4, 0, v4, vcc
  056c: v_cmp_lg_f32_e32 vcc, 0, v1
  0570: v_cndmask_b32_e32 v11, 0, v5, vcc
  0574: s_waitcnt lgkmcnt(0)
  0578: v_mul_legacy_f32_e32 v6, s2, v6
  057c: v_mul_legacy_f32_e32 v10, s2, v9
  0580: v_cmp_class_f32_e64 s[2:3], v0, 3
  0588: v_fmac_f32_e64 v25, -v6, v4
  0590: v_fmac_f32_e64 v1, -v10, v11
  0598: s_and_saveexec_b64 s[2:3], s[2:3]
  059c: s_cbranch_execz 4                                    ; -> L_05b0
  05a0: s_buffer_load_dword s6, s[32:35], 52
  05a8: s_waitcnt lgkmcnt(0)
  05ac: v_mov_b32_e32 v0, s6
L_05b0:
  05b0: s_mov_b64 exec, s[2:3]
  05b4: v_cmp_class_f32_e64 s[2:3], v25, 3
  05bc: v_mov_b32_e32 v4, v0
  05c0: v_cndmask_b32_e64 v5, v25, 0, s[2:3]
  05c8: v_cmp_class_f32_e64 s[2:3], v1, 3
  05d0: v_cndmask_b32_e64 v6, v1, 0, s[2:3]
L_05d8:
  05d8: s_mov_b64 exec, s[0:1]
  05dc: s_load_dwordx8 s[0:7], s[4:5], 96
  05e4: s_waitcnt lgkmcnt(0)
  05e8: s_nop 0
  05ec: image_store v[4:7], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_05f4:
  05f4: s_endpgm
