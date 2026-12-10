; ============================================================================
; SHADER: meshlet_culling:CS_BatchCullMeshlets_Prev_445ed429_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x2ae0 (10616B, header) | INSNS: 2111 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (7 entries):
;   sampler root=immediate_sampler slot=10 sgpr=s0  tbl_off=0x000 (  0) reg= 14 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 77 stride=456 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg= 78 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg=  9 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg=  8 stride=1 dw=4
;   cbv  root=constants    slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=501 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=16 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=77 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=78 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=9 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=8 tbl_off=0x020
;   slot= 1 type=constants      sgpr=s5..s6 base_reg=501 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s7..s7 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s10, s5
  0018: s_mov_b32 s5, 0
  001c: s_mov_b32 s32, s7
  0020: s_load_dwordx4 s[0:3], s[4:5], 32
  0028: s_mov_b32 s33, 0
  002c: s_lshl_b32 s6, s6, 5
  0030: s_mul_i32 s8, s8, 24
  0034: s_load_dwordx4 s[20:23], s[32:33], s6
  003c: s_mov_b32 s14, 0xffffff
  0044: s_waitcnt lgkmcnt(0)
  0048: s_buffer_load_dword s15, s[0:3], null
  0050: s_waitcnt lgkmcnt(0)
  0054: s_add_i32 s15, s15, s8
  0058: s_add_i32 s8, s15, 12
  005c: s_buffer_load_dwordx2 s[6:7], s[20:23], s15
  0064: s_buffer_load_dwordx2 s[34:35], s[20:23], s8
  006c: s_waitcnt lgkmcnt(0)
  0070: s_lshr_b32 s11, s7, 22
  0074: s_cmp_gt_i32 s35, -1
  0078: s_cselect_b64 s[8:9], exec, 0
  007c: s_add_i32 s12, s15, 8
  0080: s_and_b64 vcc, exec, s[8:9]
  0084: s_buffer_load_dword s16, s[20:23], s12
  008c: s_movk_i32 s12, 0xfc
  0090: s_waitcnt lgkmcnt(0)
  0094: s_lshl_b32 s13, s16, 4
  0098: s_cbranch_vccz 6                                     ; -> L_00b4
  009c: s_lshr_b32 s17, s16, 27
  00a0: s_lshr_b32 s15, s16, 22
  00a4: s_andn2_b32 s17, 24, s17
  00a8: s_and_b32 s16, s15, s12
  00ac: s_lshr_b32 s15, -1, s17
  00b0: s_branch 13                                          ; -> L_00e8
L_00b4:
  00b4: s_add_i32 s15, s15, 20
  00b8: s_buffer_load_dword s17, s[20:23], s15
  00c0: s_lshr_b32 s15, s16, 24
  00c4: s_waitcnt lgkmcnt(0)
  00c8: s_lshr_b32 s18, s17, 24
  00cc: s_lshl_b32 s16, s17, 4
  00d0: s_lshl_b32 s17, s18, 8
  00d4: s_and_b32 s37, s16, 0xffffff0
  00dc: s_or_b32 s38, s17, s15
  00e0: s_mov_b32 s16, 0
  00e4: s_nop 0
L_00e8:
  00e8: s_and_b32 s39, s6, s14
  00ec: s_and_b32 s14, s7, s14
  00f0: s_lshr_b32 s40, s7, 30
  00f4: s_bfe_u32 s7, s7, 0x1001e
  00fc: s_and_b32 s12, s11, s12
  0100: s_lshr_b32 s44, s6, 24
  0104: s_and_b32 s36, s13, 0xffffff0
  010c: s_lshr_b32 s11, s34, 16
  0110: s_cmp_eq_u32 s7, 0
  0114: s_cbranch_scc0 26                                    ; -> L_0180
  0118: s_buffer_load_dword s7, s[0:3], 4
  0120: s_bfe_u32 s12, s14, 0x180000
  0128: s_mul_i32 s12, s12, 48
  012c: s_waitcnt lgkmcnt(0)
  0130: s_add_u32 s30, s7, s12
  0134: s_buffer_load_dwordx8 s[12:19], s[20:23], s30
  013c: s_add_u32 s30, 32, s30
  0140: s_buffer_load_dwordx4 s[24:27], s[20:23], s30
  0148: s_waitcnt lgkmcnt(0)
  014c: v_mov_b32_e32 v3, s19
  0150: v_mov_b32_e32 v2, s15
  0154: v_mov_b32_e32 v7, s18
  0158: v_mov_b32_e32 v9, s17
  015c: v_mov_b32_e32 v11, s16
  0160: v_mov_b32_e32 v12, s14
  0164: v_mov_b32_e32 v14, s13
  0168: v_mov_b32_e32 v8, s27
  016c: v_mov_b32_e32 v6, s26
  0170: v_mov_b32_e32 v5, s25
  0174: v_mov_b32_e32 v10, s24
  0178: v_mov_b32_e32 v13, s12
  017c: s_branch 80                                          ; -> L_02c0
L_0180:
  0180: s_cmp_eq_u32 s16, 0
  0184: s_mov_b32 s7, s11
  0188: s_cbranch_scc1 6                                     ; -> L_01a4
  018c: s_mul_i32 s7, s11, s16
  0190: s_add_i32 s30, s7, s36
  0194: s_buffer_load_dword s7, s[20:23], s30
  019c: s_waitcnt lgkmcnt(0)
  01a0: s_and_b32 s7, s7, s15
L_01a4:
  01a4: s_lshl_b32 s13, s14, 4
  01a8: s_mul_i32 s41, s7, s12
  01ac: s_and_b32 s40, s40, 2
  01b0: s_add_i32 s41, s41, s13
  01b4: s_buffer_load_dwordx4 s[24:27], s[0:3], 0xcc
  01bc: s_buffer_load_dwordx8 s[12:19], s[20:23], s41
  01c4: s_add_i32 s30, s41, 32
  01c8: s_buffer_load_dwordx4 s[28:31], s[20:23], s30
  01d0: s_waitcnt lgkmcnt(0)
  01d4: s_bfe_i32 s7, s27, 0x100000
  01dc: v_sub_f32_e64 v2, s15, s24
  01e4: v_sub_f32_e64 v3, s19, s25
  01ec: s_bfe_i32 s24, s27, 0x100010
  01f4: s_cmp_eq_u32 s40, 0
  01f8: s_cbranch_scc0 21                                    ; -> L_0250
  01fc: v_mul_legacy_f32_e64 v4, 0x3d000000, s19             ; 0x3d000000=0.03125f
  0208: v_mul_legacy_f32_e64 v1, 0x3d000000, s15             ; 0x3d000000=0.03125f
  0214: v_cvt_f32_i32_e32 v5, s7
  0218: v_cvt_f32_i32_e32 v6, s24
  021c: v_trunc_f32_e32 v4, v4
  0220: v_trunc_f32_e32 v7, v1
  0224: v_sub_f32_e32 v6, v4, v6
  0228: v_fmac_f32_e32 v3, 0xc2000000, v4                    ; 0xc2000000=-32f
  0230: v_sub_f32_e32 v5, v7, v5
  0234: v_fmac_f32_e32 v2, 0xc2000000, v7                    ; 0xc2000000=-32f
  023c: v_fmac_f32_e32 v3, 0x42000000, v6                    ; 0x42000000=32f
  0244: v_fmac_f32_e32 v2, 0x42000000, v5                    ; 0x42000000=32f
  024c: s_branch 16                                          ; -> L_0290
L_0250:
  0250: s_addk_i32 s41, 0x64
  0254: s_buffer_load_dword s15, s[20:23], s41
  025c: s_waitcnt lgkmcnt(0)
  0260: s_bfe_i32 s19, s15, 0x100000
  0268: s_bfe_i32 s15, s15, 0x100010
  0270: s_sub_i32 s7, s19, s7
  0274: s_sub_i32 s15, s15, s24
  0278: s_lshl_b32 s7, s7, 5
  027c: s_lshl_b32 s15, s15, 5
  0280: v_cvt_f32_i32_e32 v1, s7
  0284: v_cvt_f32_i32_e32 v4, s15
  0288: v_add_f32_e32 v2, v2, v1
  028c: v_add_f32_e32 v3, v3, v4
L_0290:
  0290: v_mov_b32_e32 v13, s12
  0294: v_mov_b32_e32 v14, s13
  0298: v_mov_b32_e32 v12, s14
  029c: v_mov_b32_e32 v11, s16
  02a0: v_mov_b32_e32 v9, s17
  02a4: v_mov_b32_e32 v7, s18
  02a8: v_mov_b32_e32 v10, s28
  02ac: v_mov_b32_e32 v5, s29
  02b0: v_mov_b32_e32 v6, s30
  02b4: v_sub_f32_e64 v8, s31, s26
  02bc: s_nop 0
L_02c0:
  02c0: s_lshl_b32 s7, s39, 5
  02c4: s_and_b32 s16, s34, 0xffff
  02cc: s_load_dwordx4 s[12:15], s[32:33], s7
  02d4: v_add_nc_u32_e32 v0, s16, v0
  02d8: s_and_b32 s42, s35, 0xfffff
  02e0: s_bfe_u32 s43, s35, 0xa0014
  02e8: s_waitcnt lgkmcnt(0)
  02ec: s_buffer_load_dword s7, s[12:15], null
  02f4: s_waitcnt lgkmcnt(0)
  02f8: s_and_b32 s7, s7, 0x1ffff
  0300: v_cmpx_gt_u32_e32 s7, v0
  0304: s_cbranch_execz 0x99b                                ; -> L_2974
  0308: v_lshlrev_b32_e32 v4, 4, v0
  030c: v_mov_b32_e32 v15, 0
  0310: s_and_b64 vcc, exec, s[8:9]
  0314: buffer_load_dword v1, v4, s[12:15], 0 offen offset:12
  031c: v_or_b32_e32 v4, 12, v4
  0320: s_cbranch_vccnz 0x84                                 ; -> L_0534
  0324: s_buffer_load_dwordx4 s[16:19], s[12:15], null
  032c: s_waitcnt lgkmcnt(0)
  0330: s_and_b32 s7, s16, 0x20000000                        ; 0x20000000=f16(0,0.0078125)
  0338: s_cmp_lg_u32 s7, 0
  033c: s_cbranch_scc1 21                                    ; -> L_0394
  0340: s_lshl_b32 s7, s16, 4
  0344: s_lshl_b32 s9, s18, 1
  0348: s_and_b32 s7, s7, 0x1ffff0
  0350: s_lshl_b32 s8, s17, 2
  0354: s_or_b32 s7, s7, 12
  0358: s_add_i32 s7, s7, s9
  035c: s_add_i32 s7, s7, s8
  0360: v_lshl_add_u32 v15, v0, 1, s7
  0368: v_and_b32_e32 v16, -4, v15
  036c: v_lshrrev_b32_e32 v15, 1, v15
  0370: buffer_load_dword v16, v16, s[12:15], 0 offen
  0378: v_and_b32_e32 v15, 1, v15
  037c: v_cmp_eq_u32_e32 vcc, 1, v15
  0380: s_waitcnt vmcnt(0)
  0384: v_lshlrev_b32_e32 v15, 16, v16
  0388: v_cndmask_b32_e32 v15, v15, v16, vcc
  038c: v_ashrrev_i32_e32 v16, 16, v15
  0390: s_branch 3                                           ; -> L_03a0
L_0394:
  0394: s_bfe_u32 s7, s16, 0xc0011
  039c: v_mov_b32_e32 v16, s7
L_03a0:
  03a0: v_mov_b32_e32 v15, -1
  03a4: s_mov_b64 s[8:9], exec
  03a8: v_cmpx_lt_i32_e32 -1, v16
  03ac: s_cbranch_execz 96                                   ; -> L_0530
  03b0: s_cmp_eq_u32 s37, 0
  03b4: s_cselect_b64 s[16:17], exec, 0
  03b8: s_cmp_eq_u32 s37, -1
  03bc: s_cselect_b64 s[18:19], exec, 0
  03c0: s_or_b64 s[16:17], s[16:17], s[18:19]
  03c4: s_and_b64 vcc, exec, s[16:17]
  03c8: s_cbranch_vccnz 27                                   ; -> L_0438
  03cc: v_add_nc_u32_e32 v16, s38, v16
  03d0: s_mov_b64 s[16:17], exec
  03d4: v_lshrrev_b32_e32 v15, 2, v16
  03d8: v_and_b32_e32 v17, 15, v16
  03dc: v_and_b32_e32 v16, 0xfffff000, v16
  03e4: v_and_b32_e32 v15, 0x3fc, v15
  03ec: v_lshlrev_b32_e64 v17, v17, 1
  03f4: v_add_nc_u32_e32 v15, s37, v15
  03f8: buffer_load_dword v15, v15, s[20:23], 0 offen
  0400: s_waitcnt vmcnt(0)
  0404: v_and_b32_sdwa v18, v15, v17 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  040c: v_cmpx_ne_u32_e32 0, v18
  0410: v_add_nc_u32_e32 v17, -1, v17
  0414: v_and_b32_sdwa v17, v15, v17 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  041c: v_lshrrev_b32_e32 v15, 16, v15
  0420: v_bcnt_u32_b32 v17, v17, 0
  0428: v_add3_u32 v15, v15, v17, 1
  0430: v_or_b32_e32 v16, v15, v16
  0434: s_mov_b64 exec, s[16:17]
L_0438:
  0438: v_lshlrev_b32_e32 v15, 4, v16
  043c: v_lshl_add_u32 v15, v16, 5, v15
  0444: v_add_nc_u32_e32 v23, s36, v15
  0448: buffer_load_dwordx4 v[15:18], v23, s[20:23], 0 offen
  0450: buffer_load_dwordx4 v[19:22], v23, s[20:23], 0 offen offset:16
  0458: s_waitcnt vmcnt(1)
  045c: v_mul_legacy_f32_e32 v24, v15, v13
  0460: v_mul_legacy_f32_e32 v27, v16, v13
  0464: v_mul_legacy_f32_e32 v29, v17, v13
  0468: v_mul_legacy_f32_e32 v31, v18, v13
  046c: v_mul_legacy_f32_e32 v28, v16, v14
  0470: v_mul_legacy_f32_e32 v30, v17, v14
  0474: v_mul_legacy_f32_e32 v32, v18, v14
  0478: v_mul_legacy_f32_e32 v25, v15, v14
  047c: v_mul_legacy_f32_e32 v26, v15, v12
  0480: v_mul_legacy_f32_e32 v16, v16, v12
  0484: v_mul_legacy_f32_e32 v17, v17, v12
  0488: v_mul_legacy_f32_e32 v18, v18, v12
  048c: s_waitcnt vmcnt(0)
  0490: v_fmac_f32_e32 v24, v19, v11
  0494: v_fmac_f32_e32 v27, v20, v11
  0498: v_fmac_f32_e32 v29, v21, v11
  049c: v_fmac_f32_e32 v31, v22, v11
  04a0: buffer_load_dwordx4 v[11:14], v23, s[20:23], 0 offen offset:32
  04a8: v_fmac_f32_e32 v25, v19, v9
  04ac: v_fmac_f32_e32 v28, v20, v9
  04b0: v_fmac_f32_e32 v30, v21, v9
  04b4: v_fmac_f32_e32 v32, v22, v9
  04b8: v_fmac_f32_e32 v26, v19, v7
  04bc: v_fmac_f32_e32 v16, v20, v7
  04c0: v_fmac_f32_e32 v17, v21, v7
  04c4: v_fmac_f32_e32 v18, v22, v7
  04c8: v_mov_b32_e32 v15, 0
  04cc: s_waitcnt vmcnt(0)
  04d0: v_fmac_f32_e32 v28, v12, v5
  04d4: v_fmac_f32_e32 v16, v12, v6
  04d8: v_fmac_f32_e32 v31, v14, v10
  04dc: v_fmac_f32_e32 v32, v14, v5
  04e0: v_fmac_f32_e32 v18, v14, v6
  04e4: v_fmac_f32_e32 v25, v11, v5
  04e8: v_fmac_f32_e32 v30, v13, v5
  04ec: v_fmac_f32_e32 v24, v11, v10
  04f0: v_fmac_f32_e32 v26, v11, v6
  04f4: v_fmac_f32_e32 v27, v12, v10
  04f8: v_fmac_f32_e32 v29, v13, v10
  04fc: v_fmac_f32_e32 v17, v13, v6
  0500: v_add_f32_e32 v2, v31, v2
  0504: v_add_f32_e32 v3, v32, v3
  0508: v_add_f32_e32 v8, v18, v8
  050c: v_mov_b32_e32 v5, v30
  0510: v_mov_b32_e32 v6, v17
  0514: v_mov_b32_e32 v10, v29
  0518: v_mov_b32_e32 v7, v16
  051c: v_mov_b32_e32 v9, v28
  0520: v_mov_b32_e32 v11, v27
  0524: v_mov_b32_e32 v12, v26
  0528: v_mov_b32_e32 v14, v25
  052c: v_mov_b32_e32 v13, v24
L_0530:
  0530: s_mov_b64 exec, s[8:9]
L_0534:
  0534: s_mov_b64 s[8:9], exec
  0538: v_cmpx_eq_u32_e32 -1, v15
  053c: s_cbranch_execz 21                                   ; -> L_0594
  0540: s_load_dwordx4 s[16:19], s[4:5], 96
  0548: s_load_dwordx4 s[20:23], s[4:5], 0x80
  0550: v_mov_b32_e32 v4, 1
  0554: s_and_b32 s7, s10, 0x3ffffff
  055c: v_lshl_or_b32 v0, s11, 16, v0
  0564: s_mul_i32 s30, s43, s7
  0568: v_mov_b32_e32 v2, v0
  056c: s_waitcnt vmcnt(0)
  0570: v_mov_b32_e32 v1, v0
  0574: v_mov_b32_e32 v3, v0
  0578: s_waitcnt lgkmcnt(0)
  057c: buffer_atomic_add v4, off, s[20:23], s30 glc
  0584: s_waitcnt vmcnt(0)
  0588: v_add_nc_u32_e32 v4, s42, v4
  058c: buffer_store_format_xyzw v[0:3], v4, s[16:19], 0 idxen
L_0594:
  0594: s_andn2_b64 exec, s[8:9], exec
  0598: s_cbranch_execz 0x8f6                                ; -> L_2974
  059c: v_mov_b32_e32 v15, -1
  05a0: s_bfe_u32 s7, s6, 0x30018
  05a8: s_cmp_eq_u32 s7, 0
  05ac: s_cbranch_scc1 0x8da                                 ; -> L_2918
  05b0: buffer_load_dwordx2 v[20:21], v4, s[12:15], 0 offen offset:8
  05b8: v_mov_b32_e32 v15, 0
  05bc: v_mov_b32_e32 v19, 0
  05c0: s_mov_b64 s[8:9], exec
  05c4: v_mov_b32_e32 v16, v15
  05c8: v_mov_b32_e32 v17, v15
  05cc: v_mov_b32_e32 v18, v15
  05d0: s_waitcnt vmcnt(0)
  05d4: v_lshrrev_b32_e32 v4, 14, v21
  05d8: v_cmpx_ne_u32_e32 0, v4
  05dc: s_cbranch_execz 38                                   ; -> L_0678
  05e0: v_and_b32_e32 v4, 63, v4
  05e4: v_bfe_u32 v15, v21, 20, 6
  05ec: v_cvt_f32_ubyte0_e32 v4, v4
  05f0: v_cvt_f32_ubyte0_e32 v15, v15
  05f4: v_fma_f32 v4, 0x3d020821, v4, -1.0                   ; 0x3d020821=0.03174603f
  0600: v_fma_f32 v15, 0x3d020821, v15, -1.0                 ; 0x3d020821=0.03174603f
  060c: v_sub_f32_e64 v16, 1.0, |v4|
  0614: v_cmp_le_f32_e32 vcc, 0, v15
  0618: v_sub_f32_e64 v16, v16, |v15|
  0620: v_max_f32_e64 v17, -v16, -v16 clamp
  0628: v_cndmask_b32_e64 v18, v17, -v17, vcc
  0630: v_cmp_le_f32_e32 vcc, 0, v4
  0634: v_add_f32_e32 v19, v18, v15
  0638: v_cndmask_b32_e64 v17, v17, -v17, vcc
  0640: v_mul_legacy_f32_e32 v15, v19, v19
  0644: v_add_f32_e32 v4, v17, v4
  0648: v_lshrrev_b32_e32 v17, 26, v21
  064c: v_fmac_f32_e32 v15, v4, v4
  0650: v_fmac_f32_e32 v15, v16, v16
  0654: v_rsq_f32_e32 v22, v15
  0658: v_cvt_f32_ubyte0_e32 v15, v17
  065c: v_fma_f32 v15, 0x3d020821, v15, -1.0                 ; 0x3d020821=0.03174603f
  0668: v_mul_legacy_f32_e32 v17, v19, v22
  066c: v_mul_legacy_f32_e32 v18, v4, v22
  0670: v_mul_legacy_f32_e32 v16, v22, v16
  0674: v_mov_b32_e32 v19, 1
L_0678:
  0678: s_mov_b64 exec, s[8:9]
  067c: v_lshrrev_b32_e32 v4, 28, v20
  0680: v_and_b32_e32 v22, 0xfff, v20
  0688: v_mul_legacy_f32_e32 v23, v10, v10
  068c: v_mul_legacy_f32_e32 v24, v11, v11
  0690: v_mul_legacy_f32_e32 v25, v13, v13
  0694: v_add_nc_u32_e32 v4, 7, v4
  0698: v_bfe_u32 v20, v20, 12, 12
  06a0: v_fmac_f32_e32 v23, v5, v5
  06a4: v_fmac_f32_e32 v24, v9, v9
  06a8: v_fmac_f32_e32 v25, v14, v14
  06ac: v_lshlrev_b32_e64 v4, v4, 1
  06b4: v_cvt_f32_u32_e32 v22, v22
  06b8: v_and_b32_e32 v21, 0xfff, v21
  06c0: v_fmac_f32_e32 v23, v6, v6
  06c4: v_fmac_f32_e32 v24, v7, v7
  06c8: v_cvt_f32_u32_e32 v4, v4
  06cc: v_fmac_f32_e32 v25, v12, v12
  06d0: v_cvt_f32_u32_e32 v20, v20
  06d4: v_cvt_f32_u32_e32 v21, v21
  06d8: v_sqrt_f32_e32 v23, v23
  06dc: v_mul_legacy_f32_e32 v26, 0x3a000801, v4             ; 0x3a000801=0.0004884005f
  06e4: s_bfe_u32 s6, s6, 0x10018
  06ec: s_cmp_eq_u32 s6, 0
  06f0: v_sqrt_f32_e32 v24, v24
  06f4: v_fma_f32 v22, v26, v22, -v4
  06fc: v_fma_f32 v20, v26, v20, -v4
  0704: v_fma_f32 v4, v26, v21, -v4
  070c: v_sqrt_f32_e32 v25, v25
  0710: v_mul_legacy_f32_e32 v27, v22, v13
  0714: v_mul_legacy_f32_e32 v28, v22, v14
  0718: v_mul_legacy_f32_e32 v22, v22, v12
  071c: v_fmac_f32_e32 v27, v20, v11
  0720: v_fmac_f32_e32 v28, v20, v9
  0724: v_fmac_f32_e32 v22, v20, v7
  0728: v_max3_f32 v20, v25, v24, v23
  0730: v_fmac_f32_e32 v27, v4, v10
  0734: v_fmac_f32_e32 v28, v4, v5
  0738: v_fmac_f32_e32 v22, v4, v6
  073c: v_fma_mix_f32 v1, v20, v1, 0 op_sel:[0,1,0] op_sel_hi:[0,1,0]
  0744: v_add_f32_e32 v4, v27, v2
  0748: v_add_f32_e32 v20, v28, v3
  074c: v_add_f32_e32 v2, v22, v8
  0750: s_cbranch_scc0 8                                     ; -> L_0774
  0754: s_and_b32 s6, s44, 2
  0758: s_cmp_eq_u32 s6, 0
  075c: s_cbranch_scc0 45                                    ; -> L_0814
  0760: s_and_b32 s6, s44, 4
  0764: s_cmp_eq_u32 s6, 0
  0768: s_cbranch_scc0 0x454                                 ; -> L_18bc
  076c: v_mov_b32_e32 v15, -1
  0770: s_branch 0x869                                       ; -> L_2918
L_0774:
  0774: v_mov_b32_e32 v8, -1
  0778: s_mov_b64 s[6:7], exec
  077c: v_cmpx_ne_u32_e32 0, v19
  0780: s_cbranch_execz 0x281                                ; -> L_1188
  0784: v_mul_legacy_f32_e32 v19, v18, v14
  0788: v_mul_legacy_f32_e32 v13, v18, v13
  078c: s_and_b32 s8, s44, 8
  0790: s_cmp_eq_u32 s8, 0
  0794: v_fmac_f32_e32 v19, v17, v9
  0798: v_mul_legacy_f32_e32 v9, v18, v12
  079c: v_fmac_f32_e32 v13, v17, v11
  07a0: v_fmac_f32_e32 v19, v16, v5
  07a4: v_fmac_f32_e32 v9, v17, v7
  07a8: v_fmac_f32_e32 v13, v16, v10
  07ac: v_mul_legacy_f32_e32 v7, v19, v19
  07b0: v_fmac_f32_e32 v9, v16, v6
  07b4: v_fmac_f32_e32 v7, v13, v13
  07b8: v_fmac_f32_e32 v7, v9, v9
  07bc: v_rsq_f32_e32 v6, v7
  07c0: v_mul_legacy_f32_e32 v5, v6, v13
  07c4: v_mul_legacy_f32_e32 v7, v6, v19
  07c8: v_mul_legacy_f32_e32 v6, v6, v9
  07cc: s_cbranch_scc0 0x264                                 ; -> L_1160
  07d0: s_buffer_load_dwordx4 s[12:15], s[0:3], 0xe8
  07d8: s_waitcnt lgkmcnt(0)
  07dc: v_subrev_f32_e32 v8, s12, v4
  07e0: v_subrev_f32_e32 v9, s13, v20
  07e4: v_subrev_f32_e32 v13, s14, v2
  07e8: v_mul_legacy_f32_e32 v10, v8, v8
  07ec: v_mul_legacy_f32_e32 v7, v9, v7
  07f0: v_fmac_f32_e32 v10, v9, v9
  07f4: v_fmac_f32_e32 v7, v8, v5
  07f8: v_fmac_f32_e32 v10, v13, v13
  07fc: v_fmac_f32_e32 v7, v13, v6
  0800: v_sqrt_f32_e32 v10, v10
  0804: v_fma_f32 v5, v15, -v10, v1
  080c: v_cmp_lt_f32_e32 vcc, v7, v5
  0810: s_branch 0x25b                                       ; -> L_1180
L_0814:
  0814: v_mov_b32_e32 v8, 0
  0818: s_mov_b64 s[6:7], exec
  081c: v_cmpx_lt_f32_e32 0, v1
  0820: s_cbranch_execz 0x83                                 ; -> L_0a30
  0824: s_buffer_load_dwordx2 s[8:9], s[0:3], 76
  082c: s_buffer_load_dwordx4 s[20:23], s[0:3], 88
  0834: s_buffer_load_dwordx4 s[12:15], s[0:3], 0x68
  083c: s_waitcnt lgkmcnt(0)
  0840: s_buffer_load_dword s15, s[0:3], 0x88
  0848: s_buffer_load_dwordx4 s[16:19], s[0:3], 0x78
  0850: s_buffer_load_dwordx4 s[36:39], s[0:3], 12
  0858: s_buffer_load_dwordx4 s[28:31], s[0:3], 28
  0860: s_buffer_load_dwordx4 s[24:27], s[0:3], 44
  0868: s_buffer_load_dwordx4 s[32:35], s[0:3], 60
  0870: v_add_f32_e64 v7, s20, s8
  0878: v_add_f32_e64 v6, s12, s21
  0880: s_waitcnt lgkmcnt(0)
  0884: v_add_f32_e64 v8, s15, s17
  088c: v_add_f32_e64 v15, s16, s13
  0894: v_mul_legacy_f32_e32 v3, s37, v4
  0898: v_mul_legacy_f32_e32 v5, v6, v6
  089c: v_mul_legacy_f32_e32 v11, s36, v4
  08a0: v_mul_legacy_f32_e32 v13, s38, v4
  08a4: v_fmac_f32_e32 v3, s29, v20
  08a8: v_fmac_f32_e32 v5, v7, v7
  08ac: v_fmac_f32_e32 v11, s28, v20
  08b0: v_fmac_f32_e32 v13, s30, v20
  08b4: v_fmac_f32_e32 v3, s25, v2
  08b8: v_fmac_f32_e32 v5, v8, v8
  08bc: v_fmac_f32_e32 v11, s24, v2
  08c0: v_fmac_f32_e32 v13, s26, v2
  08c4: s_mov_b64 s[24:25], exec
  08c8: v_fmac_f32_e32 v5, v15, v15
  08cc: v_rsq_f32_e32 v17, v5
  08d0: v_add_f32_e32 v5, s33, v3
  08d4: v_mul_legacy_f32_e32 v10, v17, v6
  08d8: v_add_f32_e32 v6, s32, v11
  08dc: v_mul_legacy_f32_e32 v7, v17, v7
  08e0: v_mul_legacy_f32_e32 v9, v17, v15
  08e4: v_mul_legacy_f32_e32 v10, v5, v10
  08e8: v_fmac_f32_e32 v10, v6, v7
  08ec: v_add_f32_e32 v7, s34, v13
  08f0: v_fmac_f32_e32 v10, v17, v8
  08f4: v_mov_b32_e32 v8, 0
  08f8: v_fmac_f32_e32 v10, v7, v9
  08fc: v_cmpx_ge_f32_e64 v10, -v1
  0904: s_cbranch_execz 74                                   ; -> L_0a30
  0908: v_sub_f32_e64 v8, s12, s21
  0910: v_sub_f32_e64 v9, s20, s8
  0918: v_sub_f32_e64 v11, s15, s17
  0920: v_sub_f32_e64 v12, s16, s13
  0928: s_mov_b64 s[26:27], exec
  092c: v_mul_legacy_f32_e32 v10, v8, v8
  0930: v_fmac_f32_e32 v10, v9, v9
  0934: v_fmac_f32_e32 v10, v11, v11
  0938: v_fmac_f32_e32 v10, v12, v12
  093c: v_rsq_f32_e32 v10, v10
  0940: v_mul_legacy_f32_e32 v8, v10, v8
  0944: v_mul_legacy_f32_e32 v9, v10, v9
  0948: v_mul_legacy_f32_e32 v14, v10, v12
  094c: v_mul_legacy_f32_e32 v16, v5, v8
  0950: v_mov_b32_e32 v8, 0
  0954: v_fmac_f32_e32 v16, v6, v9
  0958: v_fmac_f32_e32 v16, v10, v11
  095c: v_fmac_f32_e32 v16, v7, v14
  0960: v_cmpx_le_f32_e64 -v1, v16
  0968: s_cbranch_execz 49                                   ; -> L_0a30
  096c: v_sub_f32_e64 v8, s12, s22
  0974: v_sub_f32_e64 v9, s20, s9
  097c: v_sub_f32_e64 v11, s15, s18
  0984: v_sub_f32_e64 v12, s16, s14
  098c: s_mov_b64 s[28:29], exec
  0990: v_mul_legacy_f32_e32 v10, v8, v8
  0994: v_fmac_f32_e32 v10, v9, v9
  0998: v_fmac_f32_e32 v10, v11, v11
  099c: v_fmac_f32_e32 v10, v12, v12
  09a0: v_rsq_f32_e32 v10, v10
  09a4: v_mul_legacy_f32_e32 v8, v10, v8
  09a8: v_mul_legacy_f32_e32 v9, v10, v9
  09ac: v_mul_legacy_f32_e32 v14, v10, v12
  09b0: v_mul_legacy_f32_e32 v16, v5, v8
  09b4: v_mov_b32_e32 v8, 0
  09b8: v_fmac_f32_e32 v16, v6, v9
  09bc: v_fmac_f32_e32 v16, v10, v11
  09c0: v_fmac_f32_e32 v16, v7, v14
  09c4: v_cmpx_le_f32_e64 -v1, v16
  09cc: s_cbranch_execz 24                                   ; -> L_0a30
  09d0: v_add_f32_e64 v8, s12, s22
  09d8: v_add_f32_e64 v9, s20, s9
  09e0: v_add_f32_e64 v11, s15, s18
  09e8: v_add_f32_e64 v12, s16, s14
  09f0: v_mul_legacy_f32_e32 v10, v8, v8
  09f4: v_fmac_f32_e32 v10, v9, v9
  09f8: v_fmac_f32_e32 v10, v11, v11
  09fc: v_fmac_f32_e32 v10, v12, v12
  0a00: v_rsq_f32_e32 v10, v10
  0a04: v_mul_legacy_f32_e32 v8, v10, v8
  0a08: v_mul_legacy_f32_e32 v9, v10, v9
  0a0c: v_mul_legacy_f32_e32 v8, v5, v8
  0a10: v_fmac_f32_e32 v8, v6, v9
  0a14: v_mul_legacy_f32_e32 v6, v10, v12
  0a18: v_fmac_f32_e32 v8, v10, v11
  0a1c: v_fmac_f32_e32 v8, v7, v6
  0a20: v_cmp_le_f32_e64 vcc, -v1, v8
  0a28: v_cndmask_b32_e64 v8, 0, -1, vcc
L_0a30:
  0a30: s_mov_b64 exec, s[6:7]
  0a34: v_mov_b32_e32 v15, 0
  0a38: s_mov_b64 s[28:29], exec
  0a3c: v_cmpx_eq_u32_e32 -1, v8
  0a40: s_cbranch_execz 0x1c5                                ; -> L_1158
  0a44: s_and_b32 s6, s44, 4
  0a48: s_cmp_eq_u32 s6, 0
  0a4c: s_cbranch_scc1 0x1c1                                 ; -> L_1154
  0a50: s_buffer_load_dwordx16 s[12:27], s[0:3], 0x8c
  0a58: v_sub_f32_e32 v9, v4, v1
  0a5c: v_add_f32_e32 v6, v1, v4
  0a60: v_sub_f32_e32 v3, v20, v1
  0a64: v_add_f32_e32 v4, v1, v2
  0a68: v_add_f32_e32 v5, v1, v20
  0a6c: v_sub_f32_e32 v2, v2, v1
  0a70: s_waitcnt lgkmcnt(0)
  0a74: v_mul_legacy_f32_e32 v11, s15, v9
  0a78: v_mul_legacy_f32_e32 v18, s15, v6
  0a7c: v_mul_legacy_f32_e32 v16, s14, v9
  0a80: v_mul_legacy_f32_e32 v17, s14, v6
  0a84: v_fma_f32 v7, s19, v3, v11
  0a8c: v_fma_f32 v19, s19, v3, v18
  0a94: v_fmac_f32_e32 v11, s19, v5
  0a98: v_fma_f32 v1, s18, v3, v16
  0aa0: v_fmac_f32_e32 v18, s19, v5
  0aa4: v_fma_f32 v10, s23, v2, v7
  0aac: v_fma_f32 v12, s23, v2, v19
  0ab4: v_fma_f32 v22, s23, v2, v11
  0abc: v_fma_f32 v13, s18, v3, v17
  0ac4: v_fma_f32 v8, s22, v2, v1
  0acc: v_add_f32_e32 v15, s27, v10
  0ad0: v_fma_f32 v24, s23, v2, v18
  0ad8: v_add_f32_e32 v14, s27, v12
  0adc: v_add_f32_e32 v12, s27, v22
  0ae0: v_fmac_f32_e32 v16, s18, v5
  0ae4: v_rcp_f32_e32 v22, v15
  0ae8: v_add_f32_e32 v25, s26, v8
  0aec: v_add_f32_e32 v10, s27, v24
  0af0: v_fma_f32 v20, s22, v2, v13
  0af8: v_fmac_f32_e32 v7, s23, v4
  0afc: v_fmac_f32_e32 v19, s23, v4
  0b00: v_rcp_f32_e32 v24, v14
  0b04: v_fmac_f32_e32 v17, s18, v5
  0b08: v_fma_f32 v21, s22, v2, v16
  0b10: v_add_f32_e32 v8, s27, v7
  0b14: v_add_f32_e32 v7, s27, v19
  0b18: v_add_f32_e32 v19, s26, v20
  0b1c: v_rcp_f32_e32 v26, v12
  0b20: v_mul_legacy_f32_e32 v22, v25, v22
  0b24: v_cmp_le_f32_e32 vcc, v25, v15
  0b28: v_fma_f32 v23, s22, v2, v17
  0b30: v_add_f32_e32 v20, s26, v21
  0b34: v_rcp_f32_e32 v27, v10
  0b38: v_mul_legacy_f32_e32 v24, v19, v24
  0b3c: v_cndmask_b32_e32 v22, 1.0, v22, vcc
  0b40: v_cmp_le_f32_e32 vcc, v19, v14
  0b44: v_add_f32_e32 v21, s26, v23
  0b48: v_mul_legacy_f32_e32 v26, v20, v26
  0b4c: v_fmac_f32_e32 v1, s22, v4
  0b50: v_fmac_f32_e32 v13, s22, v4
  0b54: v_cndmask_b32_e32 v19, 1.0, v24, vcc
  0b58: v_cmp_le_f32_e32 vcc, v20, v12
  0b5c: v_fmac_f32_e32 v11, s23, v4
  0b60: v_rcp_f32_e32 v23, v8
  0b64: v_mul_legacy_f32_e32 v27, v21, v27
  0b68: v_max3_f32 v19, v22, -1.0, v19
  0b70: v_cndmask_b32_e32 v20, 1.0, v26, vcc
  0b74: v_cmp_le_f32_e32 vcc, v21, v10
  0b78: v_add_f32_e32 v22, s26, v13
  0b7c: v_rcp_f32_e32 v28, v7
  0b80: v_add_f32_e32 v1, s26, v1
  0b84: v_fmac_f32_e32 v18, s23, v4
  0b88: v_cndmask_b32_e32 v21, 1.0, v27, vcc
  0b8c: v_add_f32_e32 v13, s27, v11
  0b90: v_fmac_f32_e32 v16, s22, v4
  0b94: v_cmp_le_f32_e32 vcc, v1, v8
  0b98: v_add_f32_e32 v11, s27, v18
  0b9c: v_max3_f32 v19, v19, v20, v21
  0ba4: v_mul_legacy_f32_e32 v20, v1, v23
  0ba8: v_rcp_f32_e32 v21, v13
  0bac: v_fmac_f32_e32 v17, s22, v4
  0bb0: v_mul_legacy_f32_e32 v18, v22, v28
  0bb4: v_add_f32_e32 v16, s26, v16
  0bb8: v_cndmask_b32_e32 v1, 1.0, v20, vcc
  0bbc: v_cmp_le_f32_e32 vcc, v22, v7
  0bc0: v_rcp_f32_e32 v23, v11
  0bc4: v_add_f32_e32 v17, s26, v17
  0bc8: s_mov_b64 s[26:27], exec
  0bcc: v_cndmask_b32_e32 v18, 1.0, v18, vcc
  0bd0: v_mul_legacy_f32_e32 v20, v16, v21
  0bd4: v_cmp_le_f32_e32 vcc, v16, v13
  0bd8: v_max3_f32 v1, v19, v1, v18
  0be0: v_mul_legacy_f32_e32 v21, v17, v23
  0be4: v_cndmask_b32_e32 v16, 1.0, v20, vcc
  0be8: v_cmp_le_f32_e32 vcc, v17, v11
  0bec: v_cndmask_b32_e32 v19, 1.0, v21, vcc
  0bf0: v_max3_f32 v1, v1, v16, v19
  0bf8: v_mov_b32_e32 v16, -1
  0bfc: v_cmpx_gt_f32_e32 1.0, v1
  0c00: s_cbranch_execz 0x150                                ; -> L_1144
  0c04: v_mul_legacy_f32_e32 v16, s12, v9
  0c08: v_mul_legacy_f32_e32 v9, s13, v9
  0c0c: v_rcp_f32_e32 v15, v15
  0c10: v_mul_legacy_f32_e32 v21, s12, v6
  0c14: v_mul_legacy_f32_e32 v6, s13, v6
  0c18: v_fma_f32 v17, s16, v3, v16
  0c20: v_fma_f32 v18, s17, v3, v9
  0c28: v_rcp_f32_e32 v14, v14
  0c2c: s_load_dwordx4 s[0:3], s[4:5], null
  0c34: v_fmac_f32_e32 v16, s16, v5
  0c38: v_fma_f32 v19, s20, v2, v17
  0c40: v_fma_f32 v20, s21, v2, v18
  0c48: v_fmac_f32_e32 v9, s17, v5
  0c4c: v_rcp_f32_e32 v12, v12
  0c50: v_fmac_f32_e32 v17, s20, v4
  0c54: v_add_f32_e32 v22, s24, v19
  0c58: v_add_f32_e32 v20, s25, v20
  0c5c: v_fmac_f32_e32 v18, s21, v4
  0c60: v_rcp_f32_e32 v10, v10
  0c64: v_mul_legacy_f32_e32 v19, v22, v15
  0c68: v_mul_legacy_f32_e32 v15, v20, v15
  0c6c: v_fma_f32 v20, s16, v3, v21
  0c74: v_fma_f32 v3, s17, v3, v6
  0c7c: v_fmac_f32_e32 v21, s16, v5
  0c80: v_fmac_f32_e32 v6, s17, v5
  0c84: v_fma_f32 v5, s20, v2, v16
  0c8c: v_fma_f32 v22, s20, v2, v20
  0c94: v_fma_f32 v23, s21, v2, v3
  0c9c: v_rcp_f32_e32 v8, v8
  0ca0: s_waitcnt lgkmcnt(0)
  0ca4: s_buffer_load_dwordx2 s[0:1], s[0:3], 68
  0cac: v_add_f32_e32 v5, s24, v5
  0cb0: v_add_f32_e32 v22, s24, v22
  0cb4: v_add_f32_e32 v23, s25, v23
  0cb8: v_fmac_f32_e32 v16, s20, v4
  0cbc: v_fmac_f32_e32 v20, s20, v4
  0cc0: v_mul_legacy_f32_e32 v5, v5, v12
  0cc4: v_mul_legacy_f32_e32 v22, v22, v14
  0cc8: v_mul_legacy_f32_e32 v14, v23, v14
  0ccc: v_fma_f32 v23, s21, v2, v9
  0cd4: v_fmac_f32_e32 v3, s21, v4
  0cd8: v_rcp_f32_e32 v7, v7
  0cdc: v_fmac_f32_e32 v9, s21, v4
  0ce0: v_add_f32_e32 v16, s24, v16
  0ce4: v_add_f32_e32 v23, s25, v23
  0ce8: v_rcp_f32_e32 v13, v13
  0cec: v_mul_legacy_f32_e32 v12, v23, v12
  0cf0: v_fma_f32 v23, s20, v2, v21
  0cf8: v_fma_f32 v2, s21, v2, v6
  0d00: v_fmac_f32_e32 v6, s21, v4
  0d04: v_fmac_f32_e32 v21, s20, v4
  0d08: v_rcp_f32_e32 v11, v11
  0d0c: v_add_f32_e32 v23, s24, v23
  0d10: v_add_f32_e32 v2, s25, v2
  0d14: v_add_f32_e32 v4, s25, v6
  0d18: v_mul_legacy_f32_e32 v23, v23, v10
  0d1c: v_mul_legacy_f32_e32 v2, v2, v10
  0d20: v_add_f32_e32 v10, s24, v17
  0d24: v_add_f32_e32 v17, s25, v18
  0d28: v_add_f32_e32 v18, s25, v3
  0d2c: v_mul_legacy_f32_e32 v4, v4, v11
  0d30: v_mul_legacy_f32_e32 v10, v10, v8
  0d34: v_mul_legacy_f32_e32 v8, v17, v8
  0d38: v_add_f32_e32 v17, s24, v20
  0d3c: v_mul_legacy_f32_e32 v3, v18, v7
  0d40: s_waitcnt lgkmcnt(0)
  0d44: v_mul_legacy_f32_e64 v18, s0, 0.5
  0d4c: v_add_f32_e32 v20, s24, v21
  0d50: v_min3_f32 v21, v15, 1.0, v14
  0d58: v_mul_legacy_f32_e32 v17, v17, v7
  0d5c: v_add_f32_e32 v7, s25, v9
  0d60: v_mul_legacy_f32_e32 v9, v16, v13
  0d64: v_max3_f32 v16, v15, -1.0, v14
  0d6c: v_log_f32_e32 v18, v18
  0d70: v_mul_legacy_f32_e32 v11, v20, v11
  0d74: v_mul_legacy_f32_e32 v7, v7, v13
  0d78: v_max3_f32 v13, v19, -1.0, v22
  0d80: v_max3_f32 v6, v16, v12, v2
  0d88: v_min3_f32 v16, v19, 1.0, v22
  0d90: v_mul_legacy_f32_e64 v19, s1, 0.5
  0d98: v_min3_f32 v2, v21, v12, v2
  0da0: v_max3_f32 v6, v6, v8, v3
  0da8: v_min3_f32 v15, v16, v5, v23
  0db0: v_log_f32_e32 v19, v19
  0db4: v_max3_f32 v23, v13, v5, v23
  0dbc: v_min3_f32 v2, v2, v8, v3
  0dc4: v_max3_f32 v16, v6, v7, v4
  0dcc: v_min3_f32 v6, v15, v10, v17
  0dd4: v_floor_f32_e32 v12, v18
  0dd8: v_max3_f32 v10, v23, v10, v17
  0de0: v_min3_f32 v2, v2, v7, v4
  0de8: v_fma_f32 v4, v16, -0.5, 0.5
  0df0: v_min3_f32 v3, v6, v9, v11
  0df8: v_floor_f32_e32 v13, v19
  0dfc: v_max3_f32 v8, v10, v9, v11
  0e04: v_exp_f32_e32 v5, v12
  0e08: v_fma_f32 v2, v2, -0.5, 0.5
  0e10: v_fma_f32 v3, v3, 0.5, 0.5
  0e18: v_fma_f32 v7, v8, 0.5, 0.5
  0e20: v_exp_f32_e32 v21, v13
  0e24: v_mul_legacy_f32_e32 v3, v5, v3
  0e28: v_mul_legacy_f32_e32 v7, v5, v7
  0e2c: v_mul_legacy_f32_e32 v4, v21, v4
  0e30: v_mul_legacy_f32_e32 v2, v21, v2
  0e34: v_floor_f32_e32 v9, v3
  0e38: v_ceil_f32_e32 v6, v7
  0e3c: v_floor_f32_e32 v10, v4
  0e40: v_ceil_f32_e32 v12, v2
  0e44: v_sub_f32_e32 v2, v6, v9
  0e48: v_sub_f32_e32 v3, v12, v10
  0e4c: v_max_f32_e32 v2, v2, v3
  0e50: v_log_f32_e32 v2, v2
  0e54: v_ceil_f32_e32 v2, v2
  0e58: v_add_f32_e32 v2, -1.0, v2
  0e5c: v_max_f32_e32 v8, 0, v2
  0e60: v_add_f32_e32 v2, -1.0, v8
  0e64: v_max_f32_e32 v17, 0, v2
  0e68: v_exp_f32_e64 v7, -v17
  0e70: v_mul_legacy_f32_e32 v3, v7, v9
  0e74: v_mul_legacy_f32_e32 v4, v7, v10
  0e78: v_mul_legacy_f32_e32 v13, v7, v6
  0e7c: v_mul_legacy_f32_e32 v14, v7, v12
  0e80: v_floor_f32_e32 v3, v3
  0e84: v_floor_f32_e32 v4, v4
  0e88: v_ceil_f32_e32 v15, v13
  0e8c: v_ceil_f32_e32 v16, v14
  0e90: v_cvt_i32_f32_e32 v13, v3
  0e94: v_cvt_i32_f32_e32 v14, v4
  0e98: v_cvt_i32_f32_e32 v3, v15
  0e9c: v_cvt_i32_f32_e32 v4, v16
  0ea0: v_sub_nc_u32_e32 v3, v3, v13
  0ea4: v_sub_nc_u32_e32 v4, v4, v14
  0ea8: v_cmp_lt_i32_e32 vcc, 4, v3
  0eac: s_mov_b32 null, 0
  0eb0: v_cmp_lt_i32_e64 s[0:1], 4, v4
  0eb8: s_or_b64 s[0:1], vcc, s[0:1]
  0ebc: s_and_saveexec_b64 s[0:1], s[0:1]
  0ec0: s_cbranch_execz 17                                   ; -> L_0f08
  0ec4: v_exp_f32_e64 v7, -v8
  0ecc: v_mov_b32_e32 v17, v8
  0ed0: v_mul_legacy_f32_e32 v2, v7, v9
  0ed4: v_mul_legacy_f32_e32 v3, v7, v10
  0ed8: v_mul_legacy_f32_e32 v4, v7, v6
  0edc: v_mul_legacy_f32_e32 v9, v7, v12
  0ee0: v_floor_f32_e32 v2, v2
  0ee4: v_floor_f32_e32 v3, v3
  0ee8: v_ceil_f32_e32 v4, v4
  0eec: v_ceil_f32_e32 v9, v9
  0ef0: v_cvt_i32_f32_e32 v13, v2
  0ef4: v_cvt_i32_f32_e32 v14, v3
  0ef8: v_cvt_i32_f32_e32 v2, v4
  0efc: v_cvt_i32_f32_e32 v4, v9
  0f00: v_sub_nc_u32_e32 v3, v2, v13
  0f04: v_sub_nc_u32_e32 v4, v4, v14
L_0f08:
  0f08: s_mov_b64 exec, s[0:1]
  0f0c: v_mul_legacy_f32_e32 v5, v7, v5
  0f10: v_mul_legacy_f32_e32 v6, v7, v21
  0f14: s_load_dwordx8 s[12:19], s[4:5], 64
  0f1c: v_cvt_f32_i32_e32 v7, v13
  0f20: v_cvt_f32_i32_e32 v8, v14
  0f24: v_floor_f32_e32 v5, v5
  0f28: v_floor_f32_e32 v6, v6
  0f2c: v_cmp_lt_i32_e32 vcc, 0, v3
  0f30: v_add_f32_e32 v7, 0.5, v7
  0f34: v_add_f32_e32 v8, 0.5, v8
  0f38: v_rcp_f32_e32 v5, v5
  0f3c: v_cmp_lt_i32_e64 s[2:3], 0, v4
  0f44: v_rcp_f32_e32 v6, v6
  0f48: s_and_b64 s[0:1], vcc, s[2:3]
  0f4c: v_mul_legacy_f32_e32 v15, v7, v5
  0f50: v_mov_b32_e32 v7, 1.0
  0f54: v_mul_legacy_f32_e32 v16, v8, v6
  0f58: s_and_saveexec_b64 s[24:25], s[0:1]
  0f5c: s_cbranch_execz 25                                   ; -> L_0fc4
  0f60: s_mov_b32 s23, 0
  0f64: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0f6c: s_mov_b32 s21, 0xc00000
  0f74: s_movk_i32 s20, 0x1b6
  0f78: v_cmp_lt_i32_e64 s[6:7], 1, v3
  0f80: s_waitcnt lgkmcnt(0)
  0f84: image_gather4_l v[7:10], v[15:17], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0f8c: v_cmp_lt_i32_e64 s[0:1], 1, v4
  0f94: s_and_b64 s[8:9], s[6:7], s[0:1]
  0f98: s_waitcnt vmcnt(0)
  0f9c: v_cndmask_b32_e64 v9, 1.0, v9, s[6:7]
  0fa4: v_cndmask_b32_e64 v8, 1.0, v8, s[8:9]
  0fac: v_cndmask_b32_e64 v7, 1.0, v7, s[0:1]
  0fb4: v_min_f32_e32 v7, v7, v8
  0fb8: v_min_f32_e32 v8, v9, v10
  0fbc: v_min3_f32 v7, v7, v8, 1.0
L_0fc4:
  0fc4: s_mov_b64 exec, s[24:25]
  0fc8: v_cmp_lt_i32_e64 s[0:1], 2, v3
  0fd0: s_and_b64 s[2:3], s[0:1], s[2:3]
  0fd4: s_and_saveexec_b64 s[24:25], s[2:3]
  0fd8: s_cbranch_execz 26                                   ; -> L_1044
  0fdc: v_mov_b32_e32 v14, 2
  0fe0: s_mov_b32 s23, 0
  0fe4: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  0fec: s_mov_b32 s21, 0xc00000
  0ff4: s_movk_i32 s20, 0x1b6
  0ff8: v_cmp_lt_i32_e64 s[6:7], 3, v3
  1000: s_waitcnt lgkmcnt(0)
  1004: image_gather4_l_o v[8:11], v[14:17], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  100c: v_cmp_lt_i32_e64 s[2:3], 1, v4
  1014: s_and_b64 s[8:9], s[6:7], s[2:3]
  1018: s_waitcnt vmcnt(0)
  101c: v_cndmask_b32_e64 v10, v7, v10, s[6:7]
  1024: v_cndmask_b32_e64 v9, v7, v9, s[8:9]
  102c: v_cndmask_b32_e64 v8, v7, v8, s[2:3]
  1034: v_min_f32_e32 v8, v8, v9
  1038: v_min_f32_e32 v9, v10, v11
  103c: v_min3_f32 v7, v7, v8, v9
L_1044:
  1044: s_mov_b64 exec, s[24:25]
  1048: v_cmp_lt_i32_e64 s[2:3], 2, v4
  1050: s_and_b64 s[6:7], vcc, s[2:3]
  1054: s_and_saveexec_b64 s[24:25], s[6:7]
  1058: s_cbranch_execz 25                                   ; -> L_10c0
  105c: v_mov_b32_e32 v14, 0x200
  1064: s_mov_b32 s23, 0
  1068: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1070: s_mov_b32 s21, 0xc00000
  1078: s_movk_i32 s20, 0x1b6
  107c: v_cmp_lt_i32_e64 s[6:7], 1, v3
  1084: s_waitcnt lgkmcnt(0)
  1088: image_gather4_l_o v[8:11], v[14:17], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1090: v_cmp_lt_i32_e32 vcc, 3, v4
  1094: s_and_b64 s[8:9], s[6:7], vcc
  1098: s_waitcnt vmcnt(0)
  109c: v_cndmask_b32_e64 v10, v7, v10, s[6:7]
  10a4: v_cndmask_b32_e64 v9, v7, v9, s[8:9]
  10ac: v_cndmask_b32_e32 v8, v7, v8, vcc
  10b0: v_min_f32_e32 v8, v8, v9
  10b4: v_min_f32_e32 v9, v10, v11
  10b8: v_min3_f32 v7, v7, v8, v9
L_10c0:
  10c0: s_mov_b64 exec, s[24:25]
  10c4: s_and_b64 s[0:1], s[0:1], s[2:3]
  10c8: s_and_saveexec_b64 s[6:7], s[0:1]
  10cc: s_cbranch_execz 25                                   ; -> L_1134
  10d0: v_mov_b32_e32 v14, 0x202
  10d8: s_mov_b32 s59, 0
  10dc: s_mov_b32 s58, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  10e4: s_mov_b32 s57, 0xc00000
  10ec: s_movk_i32 s56, 0x1b6
  10f0: v_cmp_lt_i32_e64 s[0:1], 3, v3
  10f8: s_waitcnt lgkmcnt(0)
  10fc: image_gather4_l_o v[8:11], v[14:17], s[12:19], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1104: v_cmp_lt_i32_e32 vcc, 3, v4
  1108: s_and_b64 s[2:3], s[0:1], vcc
  110c: s_waitcnt vmcnt(0)
  1110: v_cndmask_b32_e64 v2, v7, v10, s[0:1]
  1118: v_cndmask_b32_e64 v3, v7, v9, s[2:3]
  1120: v_cndmask_b32_e32 v4, v7, v8, vcc
  1124: v_min_f32_e32 v2, v2, v11
  1128: v_min_f32_e32 v5, v4, v3
  112c: v_min3_f32 v7, v7, v5, v2
L_1134:
  1134: s_mov_b64 exec, s[6:7]
  1138: v_cmp_ge_f32_e32 vcc, v1, v7
  113c: v_cndmask_b32_e64 v16, 0, -1, vcc
L_1144:
  1144: s_mov_b64 exec, s[26:27]
  1148: v_mov_b32_e32 v15, 0
  114c: s_mov_b64 s[0:1], exec
  1150: v_cmpx_eq_u32_e32 -1, v16
L_1154:
  1154: v_mov_b32_e32 v15, -1
L_1158:
  1158: s_mov_b64 exec, s[28:29]
  115c: s_branch 0x5ee                                       ; -> L_2918
L_1160:
  1160: s_buffer_load_dwordx4 s[12:15], s[0:3], 0xdc
  1168: s_waitcnt lgkmcnt(0)
  116c: v_mul_legacy_f32_e32 v8, s13, v7
  1170: v_fmac_f32_e32 v8, s12, v5
  1174: v_fmac_f32_e32 v8, s14, v6
  1178: v_cmp_gt_f32_e32 vcc, v8, v15
  117c: s_nop 0
L_1180:
  1180: v_cndmask_b32_e64 v8, 0, -1, vcc
L_1188:
  1188: s_mov_b64 exec, s[6:7]
  118c: v_mov_b32_e32 v15, 0
  1190: s_mov_b64 s[40:41], exec
  1194: v_cmpx_eq_u32_e32 -1, v8
  1198: s_cbranch_execz 0x5de                                ; -> L_2914
  119c: s_and_b32 s6, s44, 2
  11a0: s_cmp_eq_u32 s6, 0
  11a4: s_cbranch_scc0 0x389                                 ; -> L_1fcc
  11a8: s_and_b32 s6, s44, 4
  11ac: s_cmp_eq_u32 s6, 0
  11b0: s_cbranch_scc1 0x5d7                                 ; -> L_2910
  11b4: s_buffer_load_dwordx16 s[12:27], s[0:3], 0x8c
  11bc: v_sub_f32_e32 v9, v4, v1
  11c0: v_add_f32_e32 v6, v1, v4
  11c4: v_sub_f32_e32 v3, v20, v1
  11c8: v_add_f32_e32 v4, v1, v2
  11cc: v_add_f32_e32 v5, v1, v20
  11d0: v_sub_f32_e32 v2, v2, v1
  11d4: s_waitcnt lgkmcnt(0)
  11d8: v_mul_legacy_f32_e32 v11, s15, v9
  11dc: v_mul_legacy_f32_e32 v18, s15, v6
  11e0: v_mul_legacy_f32_e32 v16, s14, v9
  11e4: v_mul_legacy_f32_e32 v17, s14, v6
  11e8: v_fma_f32 v7, s19, v3, v11
  11f0: v_fma_f32 v19, s19, v3, v18
  11f8: v_fmac_f32_e32 v11, s19, v5
  11fc: v_fma_f32 v1, s18, v3, v16
  1204: v_fmac_f32_e32 v18, s19, v5
  1208: v_fma_f32 v10, s23, v2, v7
  1210: v_fma_f32 v12, s23, v2, v19
  1218: v_fma_f32 v22, s23, v2, v11
  1220: v_fma_f32 v13, s18, v3, v17
  1228: v_fma_f32 v8, s22, v2, v1
  1230: v_add_f32_e32 v15, s27, v10
  1234: v_fma_f32 v24, s23, v2, v18
  123c: v_add_f32_e32 v14, s27, v12
  1240: v_add_f32_e32 v12, s27, v22
  1244: v_fmac_f32_e32 v16, s18, v5
  1248: v_rcp_f32_e32 v22, v15
  124c: v_add_f32_e32 v25, s26, v8
  1250: v_add_f32_e32 v10, s27, v24
  1254: v_fma_f32 v20, s22, v2, v13
  125c: v_fmac_f32_e32 v7, s23, v4
  1260: v_fmac_f32_e32 v19, s23, v4
  1264: v_rcp_f32_e32 v24, v14
  1268: v_fmac_f32_e32 v17, s18, v5
  126c: v_fma_f32 v21, s22, v2, v16
  1274: v_add_f32_e32 v8, s27, v7
  1278: v_add_f32_e32 v7, s27, v19
  127c: v_add_f32_e32 v19, s26, v20
  1280: v_rcp_f32_e32 v26, v12
  1284: v_mul_legacy_f32_e32 v22, v25, v22
  1288: v_cmp_le_f32_e32 vcc, v25, v15
  128c: v_fma_f32 v23, s22, v2, v17
  1294: v_add_f32_e32 v20, s26, v21
  1298: v_rcp_f32_e32 v27, v10
  129c: v_mul_legacy_f32_e32 v24, v19, v24
  12a0: v_cndmask_b32_e32 v22, 1.0, v22, vcc
  12a4: v_cmp_le_f32_e32 vcc, v19, v14
  12a8: v_add_f32_e32 v21, s26, v23
  12ac: v_mul_legacy_f32_e32 v26, v20, v26
  12b0: v_fmac_f32_e32 v1, s22, v4
  12b4: v_fmac_f32_e32 v13, s22, v4
  12b8: v_cndmask_b32_e32 v19, 1.0, v24, vcc
  12bc: v_cmp_le_f32_e32 vcc, v20, v12
  12c0: v_fmac_f32_e32 v11, s23, v4
  12c4: v_rcp_f32_e32 v23, v8
  12c8: v_mul_legacy_f32_e32 v27, v21, v27
  12cc: v_max3_f32 v19, v22, -1.0, v19
  12d4: v_cndmask_b32_e32 v20, 1.0, v26, vcc
  12d8: v_cmp_le_f32_e32 vcc, v21, v10
  12dc: v_add_f32_e32 v22, s26, v13
  12e0: v_rcp_f32_e32 v28, v7
  12e4: v_add_f32_e32 v1, s26, v1
  12e8: v_fmac_f32_e32 v18, s23, v4
  12ec: v_cndmask_b32_e32 v21, 1.0, v27, vcc
  12f0: v_add_f32_e32 v13, s27, v11
  12f4: v_fmac_f32_e32 v16, s22, v4
  12f8: v_cmp_le_f32_e32 vcc, v1, v8
  12fc: v_add_f32_e32 v11, s27, v18
  1300: v_max3_f32 v19, v19, v20, v21
  1308: v_mul_legacy_f32_e32 v20, v1, v23
  130c: v_rcp_f32_e32 v21, v13
  1310: v_fmac_f32_e32 v17, s22, v4
  1314: v_mul_legacy_f32_e32 v18, v22, v28
  1318: v_add_f32_e32 v16, s26, v16
  131c: v_cndmask_b32_e32 v1, 1.0, v20, vcc
  1320: v_cmp_le_f32_e32 vcc, v22, v7
  1324: v_rcp_f32_e32 v23, v11
  1328: v_add_f32_e32 v17, s26, v17
  132c: s_mov_b64 s[26:27], exec
  1330: v_cndmask_b32_e32 v18, 1.0, v18, vcc
  1334: v_mul_legacy_f32_e32 v20, v16, v21
  1338: v_cmp_le_f32_e32 vcc, v16, v13
  133c: v_max3_f32 v1, v19, v1, v18
  1344: v_mul_legacy_f32_e32 v21, v17, v23
  1348: v_cndmask_b32_e32 v16, 1.0, v20, vcc
  134c: v_cmp_le_f32_e32 vcc, v17, v11
  1350: v_cndmask_b32_e32 v19, 1.0, v21, vcc
  1354: v_max3_f32 v1, v1, v16, v19
  135c: v_mov_b32_e32 v16, -1
  1360: v_cmpx_gt_f32_e32 1.0, v1
  1364: s_cbranch_execz 0x150                                ; -> L_18a8
  1368: v_mul_legacy_f32_e32 v16, s12, v9
  136c: v_mul_legacy_f32_e32 v9, s13, v9
  1370: v_rcp_f32_e32 v15, v15
  1374: v_mul_legacy_f32_e32 v21, s12, v6
  1378: v_mul_legacy_f32_e32 v6, s13, v6
  137c: v_fma_f32 v17, s16, v3, v16
  1384: v_fma_f32 v18, s17, v3, v9
  138c: v_rcp_f32_e32 v14, v14
  1390: s_load_dwordx4 s[0:3], s[4:5], null
  1398: v_fmac_f32_e32 v16, s16, v5
  139c: v_fma_f32 v19, s20, v2, v17
  13a4: v_fma_f32 v20, s21, v2, v18
  13ac: v_fmac_f32_e32 v9, s17, v5
  13b0: v_rcp_f32_e32 v12, v12
  13b4: v_fmac_f32_e32 v17, s20, v4
  13b8: v_add_f32_e32 v22, s24, v19
  13bc: v_add_f32_e32 v20, s25, v20
  13c0: v_fmac_f32_e32 v18, s21, v4
  13c4: v_rcp_f32_e32 v10, v10
  13c8: v_mul_legacy_f32_e32 v19, v22, v15
  13cc: v_mul_legacy_f32_e32 v15, v20, v15
  13d0: v_fma_f32 v20, s16, v3, v21
  13d8: v_fma_f32 v3, s17, v3, v6
  13e0: v_fmac_f32_e32 v21, s16, v5
  13e4: v_fmac_f32_e32 v6, s17, v5
  13e8: v_fma_f32 v5, s20, v2, v16
  13f0: v_fma_f32 v22, s20, v2, v20
  13f8: v_fma_f32 v23, s21, v2, v3
  1400: v_rcp_f32_e32 v8, v8
  1404: s_waitcnt lgkmcnt(0)
  1408: s_buffer_load_dwordx2 s[0:1], s[0:3], 68
  1410: v_add_f32_e32 v5, s24, v5
  1414: v_add_f32_e32 v22, s24, v22
  1418: v_add_f32_e32 v23, s25, v23
  141c: v_fmac_f32_e32 v16, s20, v4
  1420: v_fmac_f32_e32 v20, s20, v4
  1424: v_mul_legacy_f32_e32 v5, v5, v12
  1428: v_mul_legacy_f32_e32 v22, v22, v14
  142c: v_mul_legacy_f32_e32 v14, v23, v14
  1430: v_fma_f32 v23, s21, v2, v9
  1438: v_fmac_f32_e32 v3, s21, v4
  143c: v_rcp_f32_e32 v7, v7
  1440: v_fmac_f32_e32 v9, s21, v4
  1444: v_add_f32_e32 v16, s24, v16
  1448: v_add_f32_e32 v23, s25, v23
  144c: v_rcp_f32_e32 v13, v13
  1450: v_mul_legacy_f32_e32 v12, v23, v12
  1454: v_fma_f32 v23, s20, v2, v21
  145c: v_fma_f32 v2, s21, v2, v6
  1464: v_fmac_f32_e32 v6, s21, v4
  1468: v_fmac_f32_e32 v21, s20, v4
  146c: v_rcp_f32_e32 v11, v11
  1470: v_add_f32_e32 v23, s24, v23
  1474: v_add_f32_e32 v2, s25, v2
  1478: v_add_f32_e32 v4, s25, v6
  147c: v_mul_legacy_f32_e32 v23, v23, v10
  1480: v_mul_legacy_f32_e32 v2, v2, v10
  1484: v_add_f32_e32 v10, s24, v17
  1488: v_add_f32_e32 v17, s25, v18
  148c: v_add_f32_e32 v18, s25, v3
  1490: v_mul_legacy_f32_e32 v4, v4, v11
  1494: v_mul_legacy_f32_e32 v10, v10, v8
  1498: v_mul_legacy_f32_e32 v8, v17, v8
  149c: v_add_f32_e32 v17, s24, v20
  14a0: v_mul_legacy_f32_e32 v3, v18, v7
  14a4: s_waitcnt lgkmcnt(0)
  14a8: v_mul_legacy_f32_e64 v18, s0, 0.5
  14b0: v_add_f32_e32 v20, s24, v21
  14b4: v_min3_f32 v21, v15, 1.0, v14
  14bc: v_mul_legacy_f32_e32 v17, v17, v7
  14c0: v_add_f32_e32 v7, s25, v9
  14c4: v_mul_legacy_f32_e32 v9, v16, v13
  14c8: v_max3_f32 v16, v15, -1.0, v14
  14d0: v_log_f32_e32 v18, v18
  14d4: v_mul_legacy_f32_e32 v11, v20, v11
  14d8: v_mul_legacy_f32_e32 v7, v7, v13
  14dc: v_max3_f32 v13, v19, -1.0, v22
  14e4: v_max3_f32 v6, v16, v12, v2
  14ec: v_min3_f32 v16, v19, 1.0, v22
  14f4: v_mul_legacy_f32_e64 v19, s1, 0.5
  14fc: v_min3_f32 v2, v21, v12, v2
  1504: v_max3_f32 v6, v6, v8, v3
  150c: v_min3_f32 v15, v16, v5, v23
  1514: v_log_f32_e32 v19, v19
  1518: v_max3_f32 v23, v13, v5, v23
  1520: v_min3_f32 v2, v2, v8, v3
  1528: v_max3_f32 v16, v6, v7, v4
  1530: v_min3_f32 v6, v15, v10, v17
  1538: v_floor_f32_e32 v12, v18
  153c: v_max3_f32 v10, v23, v10, v17
  1544: v_min3_f32 v2, v2, v7, v4
  154c: v_fma_f32 v4, v16, -0.5, 0.5
  1554: v_min3_f32 v3, v6, v9, v11
  155c: v_floor_f32_e32 v13, v19
  1560: v_max3_f32 v8, v10, v9, v11
  1568: v_exp_f32_e32 v5, v12
  156c: v_fma_f32 v2, v2, -0.5, 0.5
  1574: v_fma_f32 v3, v3, 0.5, 0.5
  157c: v_fma_f32 v7, v8, 0.5, 0.5
  1584: v_exp_f32_e32 v21, v13
  1588: v_mul_legacy_f32_e32 v3, v5, v3
  158c: v_mul_legacy_f32_e32 v7, v5, v7
  1590: v_mul_legacy_f32_e32 v4, v21, v4
  1594: v_mul_legacy_f32_e32 v2, v21, v2
  1598: v_floor_f32_e32 v9, v3
  159c: v_ceil_f32_e32 v6, v7
  15a0: v_floor_f32_e32 v10, v4
  15a4: v_ceil_f32_e32 v12, v2
  15a8: v_sub_f32_e32 v2, v6, v9
  15ac: v_sub_f32_e32 v3, v12, v10
  15b0: v_max_f32_e32 v2, v2, v3
  15b4: v_log_f32_e32 v2, v2
  15b8: v_ceil_f32_e32 v2, v2
  15bc: v_add_f32_e32 v2, -1.0, v2
  15c0: v_max_f32_e32 v8, 0, v2
  15c4: v_add_f32_e32 v2, -1.0, v8
  15c8: v_max_f32_e32 v17, 0, v2
  15cc: v_exp_f32_e64 v7, -v17
  15d4: v_mul_legacy_f32_e32 v3, v7, v9
  15d8: v_mul_legacy_f32_e32 v4, v7, v10
  15dc: v_mul_legacy_f32_e32 v13, v7, v6
  15e0: v_mul_legacy_f32_e32 v14, v7, v12
  15e4: v_floor_f32_e32 v3, v3
  15e8: v_floor_f32_e32 v4, v4
  15ec: v_ceil_f32_e32 v15, v13
  15f0: v_ceil_f32_e32 v16, v14
  15f4: v_cvt_i32_f32_e32 v13, v3
  15f8: v_cvt_i32_f32_e32 v14, v4
  15fc: v_cvt_i32_f32_e32 v3, v15
  1600: v_cvt_i32_f32_e32 v4, v16
  1604: v_sub_nc_u32_e32 v3, v3, v13
  1608: v_sub_nc_u32_e32 v4, v4, v14
  160c: v_cmp_lt_i32_e32 vcc, 4, v3
  1610: s_mov_b32 null, 0
  1614: v_cmp_lt_i32_e64 s[0:1], 4, v4
  161c: s_or_b64 s[0:1], vcc, s[0:1]
  1620: s_and_saveexec_b64 s[0:1], s[0:1]
  1624: s_cbranch_execz 17                                   ; -> L_166c
  1628: v_exp_f32_e64 v7, -v8
  1630: v_mov_b32_e32 v17, v8
  1634: v_mul_legacy_f32_e32 v2, v7, v9
  1638: v_mul_legacy_f32_e32 v3, v7, v10
  163c: v_mul_legacy_f32_e32 v4, v7, v6
  1640: v_mul_legacy_f32_e32 v9, v7, v12
  1644: v_floor_f32_e32 v2, v2
  1648: v_floor_f32_e32 v3, v3
  164c: v_ceil_f32_e32 v4, v4
  1650: v_ceil_f32_e32 v9, v9
  1654: v_cvt_i32_f32_e32 v13, v2
  1658: v_cvt_i32_f32_e32 v14, v3
  165c: v_cvt_i32_f32_e32 v2, v4
  1660: v_cvt_i32_f32_e32 v4, v9
  1664: v_sub_nc_u32_e32 v3, v2, v13
  1668: v_sub_nc_u32_e32 v4, v4, v14
L_166c:
  166c: s_mov_b64 exec, s[0:1]
  1670: v_mul_legacy_f32_e32 v5, v7, v5
  1674: v_mul_legacy_f32_e32 v6, v7, v21
  1678: s_load_dwordx8 s[12:19], s[4:5], 64
  1680: v_cvt_f32_i32_e32 v7, v13
  1684: v_cvt_f32_i32_e32 v8, v14
  1688: v_floor_f32_e32 v5, v5
  168c: v_floor_f32_e32 v6, v6
  1690: v_cmp_lt_i32_e32 vcc, 0, v3
  1694: v_add_f32_e32 v7, 0.5, v7
  1698: v_add_f32_e32 v8, 0.5, v8
  169c: v_rcp_f32_e32 v5, v5
  16a0: v_cmp_lt_i32_e64 s[2:3], 0, v4
  16a8: v_rcp_f32_e32 v6, v6
  16ac: s_and_b64 s[0:1], vcc, s[2:3]
  16b0: v_mul_legacy_f32_e32 v15, v7, v5
  16b4: v_mov_b32_e32 v7, 1.0
  16b8: v_mul_legacy_f32_e32 v16, v8, v6
  16bc: s_and_saveexec_b64 s[24:25], s[0:1]
  16c0: s_cbranch_execz 25                                   ; -> L_1728
  16c4: s_mov_b32 s23, 0
  16c8: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  16d0: s_mov_b32 s21, 0xc00000
  16d8: s_movk_i32 s20, 0x1b6
  16dc: v_cmp_lt_i32_e64 s[6:7], 1, v3
  16e4: s_waitcnt lgkmcnt(0)
  16e8: image_gather4_l v[7:10], v[15:17], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  16f0: v_cmp_lt_i32_e64 s[0:1], 1, v4
  16f8: s_and_b64 s[8:9], s[6:7], s[0:1]
  16fc: s_waitcnt vmcnt(0)
  1700: v_cndmask_b32_e64 v9, 1.0, v9, s[6:7]
  1708: v_cndmask_b32_e64 v8, 1.0, v8, s[8:9]
  1710: v_cndmask_b32_e64 v7, 1.0, v7, s[0:1]
  1718: v_min_f32_e32 v7, v7, v8
  171c: v_min_f32_e32 v8, v9, v10
  1720: v_min3_f32 v7, v7, v8, 1.0
L_1728:
  1728: s_mov_b64 exec, s[24:25]
  172c: v_cmp_lt_i32_e64 s[0:1], 2, v3
  1734: s_and_b64 s[2:3], s[0:1], s[2:3]
  1738: s_and_saveexec_b64 s[24:25], s[2:3]
  173c: s_cbranch_execz 26                                   ; -> L_17a8
  1740: v_mov_b32_e32 v14, 2
  1744: s_mov_b32 s23, 0
  1748: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1750: s_mov_b32 s21, 0xc00000
  1758: s_movk_i32 s20, 0x1b6
  175c: v_cmp_lt_i32_e64 s[6:7], 3, v3
  1764: s_waitcnt lgkmcnt(0)
  1768: image_gather4_l_o v[8:11], v[14:17], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1770: v_cmp_lt_i32_e64 s[2:3], 1, v4
  1778: s_and_b64 s[8:9], s[6:7], s[2:3]
  177c: s_waitcnt vmcnt(0)
  1780: v_cndmask_b32_e64 v10, v7, v10, s[6:7]
  1788: v_cndmask_b32_e64 v9, v7, v9, s[8:9]
  1790: v_cndmask_b32_e64 v8, v7, v8, s[2:3]
  1798: v_min_f32_e32 v8, v8, v9
  179c: v_min_f32_e32 v9, v10, v11
  17a0: v_min3_f32 v7, v7, v8, v9
L_17a8:
  17a8: s_mov_b64 exec, s[24:25]
  17ac: v_cmp_lt_i32_e64 s[2:3], 2, v4
  17b4: s_and_b64 s[6:7], vcc, s[2:3]
  17b8: s_and_saveexec_b64 s[24:25], s[6:7]
  17bc: s_cbranch_execz 25                                   ; -> L_1824
  17c0: v_mov_b32_e32 v14, 0x200
  17c8: s_mov_b32 s23, 0
  17cc: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  17d4: s_mov_b32 s21, 0xc00000
  17dc: s_movk_i32 s20, 0x1b6
  17e0: v_cmp_lt_i32_e64 s[6:7], 1, v3
  17e8: s_waitcnt lgkmcnt(0)
  17ec: image_gather4_l_o v[8:11], v[14:17], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  17f4: v_cmp_lt_i32_e32 vcc, 3, v4
  17f8: s_and_b64 s[8:9], s[6:7], vcc
  17fc: s_waitcnt vmcnt(0)
  1800: v_cndmask_b32_e64 v10, v7, v10, s[6:7]
  1808: v_cndmask_b32_e64 v9, v7, v9, s[8:9]
  1810: v_cndmask_b32_e32 v8, v7, v8, vcc
  1814: v_min_f32_e32 v8, v8, v9
  1818: v_min_f32_e32 v9, v10, v11
  181c: v_min3_f32 v7, v7, v8, v9
L_1824:
  1824: s_mov_b64 exec, s[24:25]
  1828: s_and_b64 s[0:1], s[0:1], s[2:3]
  182c: s_and_saveexec_b64 s[6:7], s[0:1]
  1830: s_cbranch_execz 25                                   ; -> L_1898
  1834: v_mov_b32_e32 v14, 0x202
  183c: s_mov_b32 s59, 0
  1840: s_mov_b32 s58, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1848: s_mov_b32 s57, 0xc00000
  1850: s_movk_i32 s56, 0x1b6
  1854: v_cmp_lt_i32_e64 s[0:1], 3, v3
  185c: s_waitcnt lgkmcnt(0)
  1860: image_gather4_l_o v[8:11], v[14:17], s[12:19], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1868: v_cmp_lt_i32_e32 vcc, 3, v4
  186c: s_and_b64 s[2:3], s[0:1], vcc
  1870: s_waitcnt vmcnt(0)
  1874: v_cndmask_b32_e64 v2, v7, v10, s[0:1]
  187c: v_cndmask_b32_e64 v3, v7, v9, s[2:3]
  1884: v_cndmask_b32_e32 v4, v7, v8, vcc
  1888: v_min_f32_e32 v2, v2, v11
  188c: v_min_f32_e32 v5, v4, v3
  1890: v_min3_f32 v7, v7, v5, v2
L_1898:
  1898: s_mov_b64 exec, s[6:7]
  189c: v_cmp_ge_f32_e32 vcc, v1, v7
  18a0: v_cndmask_b32_e64 v16, 0, -1, vcc
L_18a8:
  18a8: s_mov_b64 exec, s[26:27]
  18ac: v_mov_b32_e32 v15, 0
  18b0: s_mov_b64 s[0:1], exec
  18b4: v_cmpx_eq_u32_e32 -1, v16
  18b8: s_branch 0x415                                       ; -> L_2910
L_18bc:
  18bc: s_buffer_load_dwordx16 s[12:27], s[0:3], 0x8c
  18c4: v_sub_f32_e32 v9, v4, v1
  18c8: v_add_f32_e32 v6, v1, v4
  18cc: v_sub_f32_e32 v3, v20, v1
  18d0: v_add_f32_e32 v4, v1, v2
  18d4: v_add_f32_e32 v5, v1, v20
  18d8: v_sub_f32_e32 v2, v2, v1
  18dc: s_waitcnt lgkmcnt(0)
  18e0: v_mul_legacy_f32_e32 v11, s15, v9
  18e4: v_mul_legacy_f32_e32 v18, s15, v6
  18e8: v_mul_legacy_f32_e32 v16, s14, v9
  18ec: v_mul_legacy_f32_e32 v17, s14, v6
  18f0: v_fma_f32 v7, s19, v3, v11
  18f8: v_fma_f32 v19, s19, v3, v18
  1900: v_fmac_f32_e32 v11, s19, v5
  1904: v_fma_f32 v1, s18, v3, v16
  190c: v_fmac_f32_e32 v18, s19, v5
  1910: v_fma_f32 v10, s23, v2, v7
  1918: v_fma_f32 v12, s23, v2, v19
  1920: v_fma_f32 v22, s23, v2, v11
  1928: v_fma_f32 v13, s18, v3, v17
  1930: v_fma_f32 v8, s22, v2, v1
  1938: v_add_f32_e32 v15, s27, v10
  193c: v_fma_f32 v24, s23, v2, v18
  1944: v_add_f32_e32 v14, s27, v12
  1948: v_add_f32_e32 v12, s27, v22
  194c: v_fmac_f32_e32 v16, s18, v5
  1950: v_rcp_f32_e32 v22, v15
  1954: v_add_f32_e32 v25, s26, v8
  1958: v_add_f32_e32 v10, s27, v24
  195c: v_fma_f32 v20, s22, v2, v13
  1964: v_fmac_f32_e32 v7, s23, v4
  1968: v_fmac_f32_e32 v19, s23, v4
  196c: v_rcp_f32_e32 v24, v14
  1970: v_fmac_f32_e32 v17, s18, v5
  1974: v_fma_f32 v21, s22, v2, v16
  197c: v_add_f32_e32 v8, s27, v7
  1980: v_add_f32_e32 v7, s27, v19
  1984: v_add_f32_e32 v19, s26, v20
  1988: v_rcp_f32_e32 v26, v12
  198c: v_mul_legacy_f32_e32 v22, v25, v22
  1990: v_cmp_le_f32_e32 vcc, v25, v15
  1994: v_fma_f32 v23, s22, v2, v17
  199c: v_add_f32_e32 v20, s26, v21
  19a0: v_rcp_f32_e32 v27, v10
  19a4: v_mul_legacy_f32_e32 v24, v19, v24
  19a8: v_cndmask_b32_e32 v22, 1.0, v22, vcc
  19ac: v_cmp_le_f32_e32 vcc, v19, v14
  19b0: v_add_f32_e32 v21, s26, v23
  19b4: v_mul_legacy_f32_e32 v26, v20, v26
  19b8: v_fmac_f32_e32 v1, s22, v4
  19bc: v_fmac_f32_e32 v13, s22, v4
  19c0: v_cndmask_b32_e32 v19, 1.0, v24, vcc
  19c4: v_cmp_le_f32_e32 vcc, v20, v12
  19c8: v_fmac_f32_e32 v11, s23, v4
  19cc: v_rcp_f32_e32 v23, v8
  19d0: v_mul_legacy_f32_e32 v27, v21, v27
  19d4: v_max3_f32 v19, v22, -1.0, v19
  19dc: v_cndmask_b32_e32 v20, 1.0, v26, vcc
  19e0: v_cmp_le_f32_e32 vcc, v21, v10
  19e4: v_add_f32_e32 v22, s26, v13
  19e8: v_rcp_f32_e32 v28, v7
  19ec: v_add_f32_e32 v1, s26, v1
  19f0: v_fmac_f32_e32 v18, s23, v4
  19f4: v_cndmask_b32_e32 v21, 1.0, v27, vcc
  19f8: v_add_f32_e32 v13, s27, v11
  19fc: v_fmac_f32_e32 v16, s22, v4
  1a00: v_cmp_le_f32_e32 vcc, v1, v8
  1a04: v_add_f32_e32 v11, s27, v18
  1a08: v_max3_f32 v19, v19, v20, v21
  1a10: v_mul_legacy_f32_e32 v20, v1, v23
  1a14: v_rcp_f32_e32 v21, v13
  1a18: v_fmac_f32_e32 v17, s22, v4
  1a1c: v_mul_legacy_f32_e32 v18, v22, v28
  1a20: v_add_f32_e32 v16, s26, v16
  1a24: v_cndmask_b32_e32 v1, 1.0, v20, vcc
  1a28: v_cmp_le_f32_e32 vcc, v22, v7
  1a2c: v_rcp_f32_e32 v23, v11
  1a30: v_add_f32_e32 v17, s26, v17
  1a34: s_mov_b64 s[26:27], exec
  1a38: v_cndmask_b32_e32 v18, 1.0, v18, vcc
  1a3c: v_mul_legacy_f32_e32 v20, v16, v21
  1a40: v_cmp_le_f32_e32 vcc, v16, v13
  1a44: v_max3_f32 v1, v19, v1, v18
  1a4c: v_mul_legacy_f32_e32 v21, v17, v23
  1a50: v_cndmask_b32_e32 v16, 1.0, v20, vcc
  1a54: v_cmp_le_f32_e32 vcc, v17, v11
  1a58: v_cndmask_b32_e32 v19, 1.0, v21, vcc
  1a5c: v_max3_f32 v1, v1, v16, v19
  1a64: v_mov_b32_e32 v16, -1
  1a68: v_cmpx_gt_f32_e32 1.0, v1
  1a6c: s_cbranch_execz 0x150                                ; -> L_1fb0
  1a70: v_mul_legacy_f32_e32 v16, s12, v9
  1a74: v_mul_legacy_f32_e32 v9, s13, v9
  1a78: v_rcp_f32_e32 v15, v15
  1a7c: v_mul_legacy_f32_e32 v21, s12, v6
  1a80: v_mul_legacy_f32_e32 v6, s13, v6
  1a84: v_fma_f32 v17, s16, v3, v16
  1a8c: v_fma_f32 v18, s17, v3, v9
  1a94: v_rcp_f32_e32 v14, v14
  1a98: s_load_dwordx4 s[0:3], s[4:5], null
  1aa0: v_fmac_f32_e32 v16, s16, v5
  1aa4: v_fma_f32 v19, s20, v2, v17
  1aac: v_fma_f32 v20, s21, v2, v18
  1ab4: v_fmac_f32_e32 v9, s17, v5
  1ab8: v_rcp_f32_e32 v12, v12
  1abc: v_fmac_f32_e32 v17, s20, v4
  1ac0: v_add_f32_e32 v22, s24, v19
  1ac4: v_add_f32_e32 v20, s25, v20
  1ac8: v_fmac_f32_e32 v18, s21, v4
  1acc: v_rcp_f32_e32 v10, v10
  1ad0: v_mul_legacy_f32_e32 v19, v22, v15
  1ad4: v_mul_legacy_f32_e32 v15, v20, v15
  1ad8: v_fma_f32 v20, s16, v3, v21
  1ae0: v_fma_f32 v3, s17, v3, v6
  1ae8: v_fmac_f32_e32 v21, s16, v5
  1aec: v_fmac_f32_e32 v6, s17, v5
  1af0: v_fma_f32 v5, s20, v2, v16
  1af8: v_fma_f32 v22, s20, v2, v20
  1b00: v_fma_f32 v23, s21, v2, v3
  1b08: v_rcp_f32_e32 v8, v8
  1b0c: s_waitcnt lgkmcnt(0)
  1b10: s_buffer_load_dwordx2 s[0:1], s[0:3], 68
  1b18: v_add_f32_e32 v5, s24, v5
  1b1c: v_add_f32_e32 v22, s24, v22
  1b20: v_add_f32_e32 v23, s25, v23
  1b24: v_fmac_f32_e32 v16, s20, v4
  1b28: v_fmac_f32_e32 v20, s20, v4
  1b2c: v_mul_legacy_f32_e32 v5, v5, v12
  1b30: v_mul_legacy_f32_e32 v22, v22, v14
  1b34: v_mul_legacy_f32_e32 v14, v23, v14
  1b38: v_fma_f32 v23, s21, v2, v9
  1b40: v_fmac_f32_e32 v3, s21, v4
  1b44: v_rcp_f32_e32 v7, v7
  1b48: v_fmac_f32_e32 v9, s21, v4
  1b4c: v_add_f32_e32 v16, s24, v16
  1b50: v_add_f32_e32 v23, s25, v23
  1b54: v_rcp_f32_e32 v13, v13
  1b58: v_mul_legacy_f32_e32 v12, v23, v12
  1b5c: v_fma_f32 v23, s20, v2, v21
  1b64: v_fma_f32 v2, s21, v2, v6
  1b6c: v_fmac_f32_e32 v6, s21, v4
  1b70: v_fmac_f32_e32 v21, s20, v4
  1b74: v_rcp_f32_e32 v11, v11
  1b78: v_add_f32_e32 v23, s24, v23
  1b7c: v_add_f32_e32 v2, s25, v2
  1b80: v_add_f32_e32 v4, s25, v6
  1b84: v_mul_legacy_f32_e32 v23, v23, v10
  1b88: v_mul_legacy_f32_e32 v2, v2, v10
  1b8c: v_add_f32_e32 v10, s24, v17
  1b90: v_add_f32_e32 v17, s25, v18
  1b94: v_add_f32_e32 v18, s25, v3
  1b98: v_mul_legacy_f32_e32 v4, v4, v11
  1b9c: v_mul_legacy_f32_e32 v10, v10, v8
  1ba0: v_mul_legacy_f32_e32 v8, v17, v8
  1ba4: v_add_f32_e32 v17, s24, v20
  1ba8: v_mul_legacy_f32_e32 v3, v18, v7
  1bac: s_waitcnt lgkmcnt(0)
  1bb0: v_mul_legacy_f32_e64 v18, s0, 0.5
  1bb8: v_add_f32_e32 v20, s24, v21
  1bbc: v_min3_f32 v21, v15, 1.0, v14
  1bc4: v_mul_legacy_f32_e32 v17, v17, v7
  1bc8: v_add_f32_e32 v7, s25, v9
  1bcc: v_mul_legacy_f32_e32 v9, v16, v13
  1bd0: v_max3_f32 v16, v15, -1.0, v14
  1bd8: v_log_f32_e32 v18, v18
  1bdc: v_mul_legacy_f32_e32 v11, v20, v11
  1be0: v_mul_legacy_f32_e32 v7, v7, v13
  1be4: v_max3_f32 v13, v19, -1.0, v22
  1bec: v_max3_f32 v6, v16, v12, v2
  1bf4: v_min3_f32 v16, v19, 1.0, v22
  1bfc: v_mul_legacy_f32_e64 v19, s1, 0.5
  1c04: v_min3_f32 v2, v21, v12, v2
  1c0c: v_max3_f32 v6, v6, v8, v3
  1c14: v_min3_f32 v15, v16, v5, v23
  1c1c: v_log_f32_e32 v19, v19
  1c20: v_max3_f32 v23, v13, v5, v23
  1c28: v_min3_f32 v2, v2, v8, v3
  1c30: v_max3_f32 v16, v6, v7, v4
  1c38: v_min3_f32 v6, v15, v10, v17
  1c40: v_floor_f32_e32 v12, v18
  1c44: v_max3_f32 v10, v23, v10, v17
  1c4c: v_min3_f32 v2, v2, v7, v4
  1c54: v_fma_f32 v4, v16, -0.5, 0.5
  1c5c: v_min3_f32 v3, v6, v9, v11
  1c64: v_floor_f32_e32 v13, v19
  1c68: v_max3_f32 v8, v10, v9, v11
  1c70: v_exp_f32_e32 v5, v12
  1c74: v_fma_f32 v2, v2, -0.5, 0.5
  1c7c: v_fma_f32 v3, v3, 0.5, 0.5
  1c84: v_fma_f32 v7, v8, 0.5, 0.5
  1c8c: v_exp_f32_e32 v21, v13
  1c90: v_mul_legacy_f32_e32 v3, v5, v3
  1c94: v_mul_legacy_f32_e32 v7, v5, v7
  1c98: v_mul_legacy_f32_e32 v4, v21, v4
  1c9c: v_mul_legacy_f32_e32 v2, v21, v2
  1ca0: v_floor_f32_e32 v9, v3
  1ca4: v_ceil_f32_e32 v6, v7
  1ca8: v_floor_f32_e32 v10, v4
  1cac: v_ceil_f32_e32 v12, v2
  1cb0: v_sub_f32_e32 v2, v6, v9
  1cb4: v_sub_f32_e32 v3, v12, v10
  1cb8: v_max_f32_e32 v2, v2, v3
  1cbc: v_log_f32_e32 v2, v2
  1cc0: v_ceil_f32_e32 v2, v2
  1cc4: v_add_f32_e32 v2, -1.0, v2
  1cc8: v_max_f32_e32 v8, 0, v2
  1ccc: v_add_f32_e32 v2, -1.0, v8
  1cd0: v_max_f32_e32 v17, 0, v2
  1cd4: v_exp_f32_e64 v7, -v17
  1cdc: v_mul_legacy_f32_e32 v3, v7, v9
  1ce0: v_mul_legacy_f32_e32 v4, v7, v10
  1ce4: v_mul_legacy_f32_e32 v13, v7, v6
  1ce8: v_mul_legacy_f32_e32 v14, v7, v12
  1cec: v_floor_f32_e32 v3, v3
  1cf0: v_floor_f32_e32 v4, v4
  1cf4: v_ceil_f32_e32 v15, v13
  1cf8: v_ceil_f32_e32 v16, v14
  1cfc: v_cvt_i32_f32_e32 v13, v3
  1d00: v_cvt_i32_f32_e32 v14, v4
  1d04: v_cvt_i32_f32_e32 v3, v15
  1d08: v_cvt_i32_f32_e32 v4, v16
  1d0c: v_sub_nc_u32_e32 v3, v3, v13
  1d10: v_sub_nc_u32_e32 v4, v4, v14
  1d14: v_cmp_lt_i32_e32 vcc, 4, v3
  1d18: s_mov_b32 null, 0
  1d1c: v_cmp_lt_i32_e64 s[0:1], 4, v4
  1d24: s_or_b64 s[0:1], vcc, s[0:1]
  1d28: s_and_saveexec_b64 s[0:1], s[0:1]
  1d2c: s_cbranch_execz 17                                   ; -> L_1d74
  1d30: v_exp_f32_e64 v7, -v8
  1d38: v_mov_b32_e32 v17, v8
  1d3c: v_mul_legacy_f32_e32 v2, v7, v9
  1d40: v_mul_legacy_f32_e32 v3, v7, v10
  1d44: v_mul_legacy_f32_e32 v4, v7, v6
  1d48: v_mul_legacy_f32_e32 v9, v7, v12
  1d4c: v_floor_f32_e32 v2, v2
  1d50: v_floor_f32_e32 v3, v3
  1d54: v_ceil_f32_e32 v4, v4
  1d58: v_ceil_f32_e32 v9, v9
  1d5c: v_cvt_i32_f32_e32 v13, v2
  1d60: v_cvt_i32_f32_e32 v14, v3
  1d64: v_cvt_i32_f32_e32 v2, v4
  1d68: v_cvt_i32_f32_e32 v4, v9
  1d6c: v_sub_nc_u32_e32 v3, v2, v13
  1d70: v_sub_nc_u32_e32 v4, v4, v14
L_1d74:
  1d74: s_mov_b64 exec, s[0:1]
  1d78: v_mul_legacy_f32_e32 v5, v7, v5
  1d7c: v_mul_legacy_f32_e32 v6, v7, v21
  1d80: s_load_dwordx8 s[12:19], s[4:5], 64
  1d88: v_cvt_f32_i32_e32 v7, v13
  1d8c: v_cvt_f32_i32_e32 v8, v14
  1d90: v_floor_f32_e32 v5, v5
  1d94: v_floor_f32_e32 v6, v6
  1d98: v_cmp_lt_i32_e32 vcc, 0, v3
  1d9c: v_add_f32_e32 v7, 0.5, v7
  1da0: v_add_f32_e32 v8, 0.5, v8
  1da4: v_rcp_f32_e32 v5, v5
  1da8: v_cmp_lt_i32_e64 s[2:3], 0, v4
  1db0: v_rcp_f32_e32 v6, v6
  1db4: s_and_b64 s[0:1], vcc, s[2:3]
  1db8: v_mul_legacy_f32_e32 v15, v7, v5
  1dbc: v_mov_b32_e32 v7, 1.0
  1dc0: v_mul_legacy_f32_e32 v16, v8, v6
  1dc4: s_and_saveexec_b64 s[24:25], s[0:1]
  1dc8: s_cbranch_execz 25                                   ; -> L_1e30
  1dcc: s_mov_b32 s23, 0
  1dd0: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1dd8: s_mov_b32 s21, 0xc00000
  1de0: s_movk_i32 s20, 0x1b6
  1de4: v_cmp_lt_i32_e64 s[6:7], 1, v3
  1dec: s_waitcnt lgkmcnt(0)
  1df0: image_gather4_l v[7:10], v[15:17], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1df8: v_cmp_lt_i32_e64 s[0:1], 1, v4
  1e00: s_and_b64 s[8:9], s[6:7], s[0:1]
  1e04: s_waitcnt vmcnt(0)
  1e08: v_cndmask_b32_e64 v9, 1.0, v9, s[6:7]
  1e10: v_cndmask_b32_e64 v8, 1.0, v8, s[8:9]
  1e18: v_cndmask_b32_e64 v7, 1.0, v7, s[0:1]
  1e20: v_min_f32_e32 v7, v7, v8
  1e24: v_min_f32_e32 v8, v9, v10
  1e28: v_min3_f32 v7, v7, v8, 1.0
L_1e30:
  1e30: s_mov_b64 exec, s[24:25]
  1e34: v_cmp_lt_i32_e64 s[0:1], 2, v3
  1e3c: s_and_b64 s[2:3], s[0:1], s[2:3]
  1e40: s_and_saveexec_b64 s[24:25], s[2:3]
  1e44: s_cbranch_execz 26                                   ; -> L_1eb0
  1e48: v_mov_b32_e32 v14, 2
  1e4c: s_mov_b32 s23, 0
  1e50: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1e58: s_mov_b32 s21, 0xc00000
  1e60: s_movk_i32 s20, 0x1b6
  1e64: v_cmp_lt_i32_e64 s[6:7], 3, v3
  1e6c: s_waitcnt lgkmcnt(0)
  1e70: image_gather4_l_o v[8:11], v[14:17], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1e78: v_cmp_lt_i32_e64 s[2:3], 1, v4
  1e80: s_and_b64 s[8:9], s[6:7], s[2:3]
  1e84: s_waitcnt vmcnt(0)
  1e88: v_cndmask_b32_e64 v10, v7, v10, s[6:7]
  1e90: v_cndmask_b32_e64 v9, v7, v9, s[8:9]
  1e98: v_cndmask_b32_e64 v8, v7, v8, s[2:3]
  1ea0: v_min_f32_e32 v8, v8, v9
  1ea4: v_min_f32_e32 v9, v10, v11
  1ea8: v_min3_f32 v7, v7, v8, v9
L_1eb0:
  1eb0: s_mov_b64 exec, s[24:25]
  1eb4: v_cmp_lt_i32_e64 s[2:3], 2, v4
  1ebc: s_and_b64 s[6:7], vcc, s[2:3]
  1ec0: s_and_saveexec_b64 s[24:25], s[6:7]
  1ec4: s_cbranch_execz 25                                   ; -> L_1f2c
  1ec8: v_mov_b32_e32 v14, 0x200
  1ed0: s_mov_b32 s23, 0
  1ed4: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1edc: s_mov_b32 s21, 0xc00000
  1ee4: s_movk_i32 s20, 0x1b6
  1ee8: v_cmp_lt_i32_e64 s[6:7], 1, v3
  1ef0: s_waitcnt lgkmcnt(0)
  1ef4: image_gather4_l_o v[8:11], v[14:17], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1efc: v_cmp_lt_i32_e32 vcc, 3, v4
  1f00: s_and_b64 s[8:9], s[6:7], vcc
  1f04: s_waitcnt vmcnt(0)
  1f08: v_cndmask_b32_e64 v10, v7, v10, s[6:7]
  1f10: v_cndmask_b32_e64 v9, v7, v9, s[8:9]
  1f18: v_cndmask_b32_e32 v8, v7, v8, vcc
  1f1c: v_min_f32_e32 v8, v8, v9
  1f20: v_min_f32_e32 v9, v10, v11
  1f24: v_min3_f32 v7, v7, v8, v9
L_1f2c:
  1f2c: s_mov_b64 exec, s[24:25]
  1f30: s_and_b64 s[0:1], s[0:1], s[2:3]
  1f34: s_and_saveexec_b64 s[6:7], s[0:1]
  1f38: s_cbranch_execz 25                                   ; -> L_1fa0
  1f3c: v_mov_b32_e32 v14, 0x202
  1f44: s_mov_b32 s59, 0
  1f48: s_mov_b32 s58, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1f50: s_mov_b32 s57, 0xc00000
  1f58: s_movk_i32 s56, 0x1b6
  1f5c: v_cmp_lt_i32_e64 s[0:1], 3, v3
  1f64: s_waitcnt lgkmcnt(0)
  1f68: image_gather4_l_o v[8:11], v[14:17], s[12:19], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1f70: v_cmp_lt_i32_e32 vcc, 3, v4
  1f74: s_and_b64 s[2:3], s[0:1], vcc
  1f78: s_waitcnt vmcnt(0)
  1f7c: v_cndmask_b32_e64 v2, v7, v10, s[0:1]
  1f84: v_cndmask_b32_e64 v3, v7, v9, s[2:3]
  1f8c: v_cndmask_b32_e32 v4, v7, v8, vcc
  1f90: v_min_f32_e32 v2, v2, v11
  1f94: v_min_f32_e32 v5, v4, v3
  1f98: v_min3_f32 v7, v7, v5, v2
L_1fa0:
  1fa0: s_mov_b64 exec, s[6:7]
  1fa4: v_cmp_ge_f32_e32 vcc, v1, v7
  1fa8: v_cndmask_b32_e64 v16, 0, -1, vcc
L_1fb0:
  1fb0: s_mov_b64 exec, s[26:27]
  1fb4: v_mov_b32_e32 v15, 0
  1fb8: s_mov_b64 s[0:1], exec
  1fbc: v_cmpx_eq_u32_e32 -1, v16
  1fc0: v_mov_b32_e32 v15, -1
  1fc4: s_mov_b64 exec, s[0:1]
  1fc8: s_branch 0x253                                       ; -> L_2918
L_1fcc:
  1fcc: v_mov_b32_e32 v8, 0
  1fd0: s_mov_b64 s[6:7], exec
  1fd4: v_cmpx_lt_f32_e32 0, v1
  1fd8: s_cbranch_execz 0x83                                 ; -> L_21e8
  1fdc: s_buffer_load_dwordx2 s[8:9], s[0:3], 76
  1fe4: s_buffer_load_dwordx4 s[20:23], s[0:3], 88
  1fec: s_buffer_load_dwordx4 s[12:15], s[0:3], 0x68
  1ff4: s_waitcnt lgkmcnt(0)
  1ff8: s_buffer_load_dword s15, s[0:3], 0x88
  2000: s_buffer_load_dwordx4 s[16:19], s[0:3], 0x78
  2008: s_buffer_load_dwordx4 s[36:39], s[0:3], 12
  2010: s_buffer_load_dwordx4 s[28:31], s[0:3], 28
  2018: s_buffer_load_dwordx4 s[24:27], s[0:3], 44
  2020: s_buffer_load_dwordx4 s[32:35], s[0:3], 60
  2028: v_add_f32_e64 v7, s20, s8
  2030: v_add_f32_e64 v6, s12, s21
  2038: s_waitcnt lgkmcnt(0)
  203c: v_add_f32_e64 v8, s15, s17
  2044: v_add_f32_e64 v3, s16, s13
  204c: v_mul_legacy_f32_e32 v15, s37, v4
  2050: v_mul_legacy_f32_e32 v5, v6, v6
  2054: v_mul_legacy_f32_e32 v11, s36, v4
  2058: v_mul_legacy_f32_e32 v13, s38, v4
  205c: v_fmac_f32_e32 v15, s29, v20
  2060: v_fmac_f32_e32 v5, v7, v7
  2064: v_fmac_f32_e32 v11, s28, v20
  2068: v_fmac_f32_e32 v13, s30, v20
  206c: v_fmac_f32_e32 v15, s25, v2
  2070: v_fmac_f32_e32 v5, v8, v8
  2074: v_fmac_f32_e32 v11, s24, v2
  2078: v_fmac_f32_e32 v13, s26, v2
  207c: s_mov_b64 s[24:25], exec
  2080: v_fmac_f32_e32 v5, v3, v3
  2084: v_rsq_f32_e32 v17, v5
  2088: v_add_f32_e32 v5, s33, v15
  208c: v_mul_legacy_f32_e32 v10, v17, v6
  2090: v_add_f32_e32 v6, s32, v11
  2094: v_mul_legacy_f32_e32 v7, v17, v7
  2098: v_mul_legacy_f32_e32 v9, v17, v3
  209c: v_mul_legacy_f32_e32 v10, v5, v10
  20a0: v_fmac_f32_e32 v10, v6, v7
  20a4: v_add_f32_e32 v7, s34, v13
  20a8: v_fmac_f32_e32 v10, v17, v8
  20ac: v_mov_b32_e32 v8, 0
  20b0: v_fmac_f32_e32 v10, v7, v9
  20b4: v_cmpx_ge_f32_e64 v10, -v1
  20bc: s_cbranch_execz 74                                   ; -> L_21e8
  20c0: v_sub_f32_e64 v8, s12, s21
  20c8: v_sub_f32_e64 v9, s20, s8
  20d0: v_sub_f32_e64 v11, s15, s17
  20d8: v_sub_f32_e64 v12, s16, s13
  20e0: s_mov_b64 s[26:27], exec
  20e4: v_mul_legacy_f32_e32 v10, v8, v8
  20e8: v_fmac_f32_e32 v10, v9, v9
  20ec: v_fmac_f32_e32 v10, v11, v11
  20f0: v_fmac_f32_e32 v10, v12, v12
  20f4: v_rsq_f32_e32 v10, v10
  20f8: v_mul_legacy_f32_e32 v8, v10, v8
  20fc: v_mul_legacy_f32_e32 v9, v10, v9
  2100: v_mul_legacy_f32_e32 v14, v10, v12
  2104: v_mul_legacy_f32_e32 v16, v5, v8
  2108: v_mov_b32_e32 v8, 0
  210c: v_fmac_f32_e32 v16, v6, v9
  2110: v_fmac_f32_e32 v16, v10, v11
  2114: v_fmac_f32_e32 v16, v7, v14
  2118: v_cmpx_le_f32_e64 -v1, v16
  2120: s_cbranch_execz 49                                   ; -> L_21e8
  2124: v_sub_f32_e64 v8, s12, s22
  212c: v_sub_f32_e64 v9, s20, s9
  2134: v_sub_f32_e64 v11, s15, s18
  213c: v_sub_f32_e64 v12, s16, s14
  2144: s_mov_b64 s[28:29], exec
  2148: v_mul_legacy_f32_e32 v10, v8, v8
  214c: v_fmac_f32_e32 v10, v9, v9
  2150: v_fmac_f32_e32 v10, v11, v11
  2154: v_fmac_f32_e32 v10, v12, v12
  2158: v_rsq_f32_e32 v10, v10
  215c: v_mul_legacy_f32_e32 v8, v10, v8
  2160: v_mul_legacy_f32_e32 v9, v10, v9
  2164: v_mul_legacy_f32_e32 v14, v10, v12
  2168: v_mul_legacy_f32_e32 v16, v5, v8
  216c: v_mov_b32_e32 v8, 0
  2170: v_fmac_f32_e32 v16, v6, v9
  2174: v_fmac_f32_e32 v16, v10, v11
  2178: v_fmac_f32_e32 v16, v7, v14
  217c: v_cmpx_le_f32_e64 -v1, v16
  2184: s_cbranch_execz 24                                   ; -> L_21e8
  2188: v_add_f32_e64 v8, s12, s22
  2190: v_add_f32_e64 v9, s20, s9
  2198: v_add_f32_e64 v11, s15, s18
  21a0: v_add_f32_e64 v12, s16, s14
  21a8: v_mul_legacy_f32_e32 v10, v8, v8
  21ac: v_fmac_f32_e32 v10, v9, v9
  21b0: v_fmac_f32_e32 v10, v11, v11
  21b4: v_fmac_f32_e32 v10, v12, v12
  21b8: v_rsq_f32_e32 v10, v10
  21bc: v_mul_legacy_f32_e32 v8, v10, v8
  21c0: v_mul_legacy_f32_e32 v9, v10, v9
  21c4: v_mul_legacy_f32_e32 v8, v5, v8
  21c8: v_fmac_f32_e32 v8, v6, v9
  21cc: v_mul_legacy_f32_e32 v6, v10, v12
  21d0: v_fmac_f32_e32 v8, v10, v11
  21d4: v_fmac_f32_e32 v8, v7, v6
  21d8: v_cmp_le_f32_e64 vcc, -v1, v8
  21e0: v_cndmask_b32_e64 v8, 0, -1, vcc
L_21e8:
  21e8: s_mov_b64 exec, s[6:7]
  21ec: v_mov_b32_e32 v15, 0
  21f0: s_mov_b64 s[28:29], exec
  21f4: v_cmpx_eq_u32_e32 -1, v8
  21f8: s_cbranch_execz 0x1c6                                ; -> L_2914
  21fc: s_and_b32 s6, s44, 4
  2200: s_cmp_eq_u32 s6, 0
  2204: s_cbranch_scc1 0x1c2                                 ; -> L_2910
  2208: s_buffer_load_dwordx16 s[12:27], s[0:3], 0x8c
  2210: v_sub_f32_e32 v9, v4, v1
  2214: v_add_f32_e32 v6, v1, v4
  2218: v_sub_f32_e32 v3, v20, v1
  221c: v_add_f32_e32 v4, v1, v2
  2220: v_add_f32_e32 v5, v1, v20
  2224: v_sub_f32_e32 v2, v2, v1
  2228: s_waitcnt lgkmcnt(0)
  222c: v_mul_legacy_f32_e32 v11, s15, v9
  2230: v_mul_legacy_f32_e32 v18, s15, v6
  2234: v_mul_legacy_f32_e32 v16, s14, v9
  2238: v_mul_legacy_f32_e32 v17, s14, v6
  223c: v_fma_f32 v7, s19, v3, v11
  2244: v_fma_f32 v19, s19, v3, v18
  224c: v_fmac_f32_e32 v11, s19, v5
  2250: v_fma_f32 v1, s18, v3, v16
  2258: v_fmac_f32_e32 v18, s19, v5
  225c: v_fma_f32 v10, s23, v2, v7
  2264: v_fma_f32 v12, s23, v2, v19
  226c: v_fma_f32 v22, s23, v2, v11
  2274: v_fma_f32 v13, s18, v3, v17
  227c: v_fma_f32 v8, s22, v2, v1
  2284: v_add_f32_e32 v15, s27, v10
  2288: v_fma_f32 v24, s23, v2, v18
  2290: v_add_f32_e32 v14, s27, v12
  2294: v_add_f32_e32 v12, s27, v22
  2298: v_fmac_f32_e32 v16, s18, v5
  229c: v_rcp_f32_e32 v22, v15
  22a0: v_add_f32_e32 v25, s26, v8
  22a4: v_add_f32_e32 v10, s27, v24
  22a8: v_fma_f32 v20, s22, v2, v13
  22b0: v_fmac_f32_e32 v7, s23, v4
  22b4: v_fmac_f32_e32 v19, s23, v4
  22b8: v_rcp_f32_e32 v24, v14
  22bc: v_fmac_f32_e32 v17, s18, v5
  22c0: v_fma_f32 v21, s22, v2, v16
  22c8: v_add_f32_e32 v8, s27, v7
  22cc: v_add_f32_e32 v7, s27, v19
  22d0: v_add_f32_e32 v19, s26, v20
  22d4: v_rcp_f32_e32 v26, v12
  22d8: v_mul_legacy_f32_e32 v22, v25, v22
  22dc: v_cmp_le_f32_e32 vcc, v25, v15
  22e0: v_fma_f32 v23, s22, v2, v17
  22e8: v_add_f32_e32 v20, s26, v21
  22ec: v_rcp_f32_e32 v27, v10
  22f0: v_mul_legacy_f32_e32 v24, v19, v24
  22f4: v_cndmask_b32_e32 v22, 1.0, v22, vcc
  22f8: v_cmp_le_f32_e32 vcc, v19, v14
  22fc: v_add_f32_e32 v21, s26, v23
  2300: v_mul_legacy_f32_e32 v26, v20, v26
  2304: v_fmac_f32_e32 v1, s22, v4
  2308: v_fmac_f32_e32 v13, s22, v4
  230c: v_cndmask_b32_e32 v19, 1.0, v24, vcc
  2310: v_cmp_le_f32_e32 vcc, v20, v12
  2314: v_fmac_f32_e32 v11, s23, v4
  2318: v_rcp_f32_e32 v23, v8
  231c: v_mul_legacy_f32_e32 v27, v21, v27
  2320: v_max3_f32 v19, v22, -1.0, v19
  2328: v_cndmask_b32_e32 v20, 1.0, v26, vcc
  232c: v_cmp_le_f32_e32 vcc, v21, v10
  2330: v_add_f32_e32 v22, s26, v13
  2334: v_rcp_f32_e32 v28, v7
  2338: v_add_f32_e32 v1, s26, v1
  233c: v_fmac_f32_e32 v18, s23, v4
  2340: v_cndmask_b32_e32 v21, 1.0, v27, vcc
  2344: v_add_f32_e32 v13, s27, v11
  2348: v_fmac_f32_e32 v16, s22, v4
  234c: v_cmp_le_f32_e32 vcc, v1, v8
  2350: v_add_f32_e32 v11, s27, v18
  2354: v_max3_f32 v19, v19, v20, v21
  235c: v_mul_legacy_f32_e32 v20, v1, v23
  2360: v_rcp_f32_e32 v21, v13
  2364: v_fmac_f32_e32 v17, s22, v4
  2368: v_mul_legacy_f32_e32 v18, v22, v28
  236c: v_add_f32_e32 v16, s26, v16
  2370: v_cndmask_b32_e32 v1, 1.0, v20, vcc
  2374: v_cmp_le_f32_e32 vcc, v22, v7
  2378: v_rcp_f32_e32 v23, v11
  237c: v_add_f32_e32 v17, s26, v17
  2380: s_mov_b64 s[26:27], exec
  2384: v_cndmask_b32_e32 v18, 1.0, v18, vcc
  2388: v_mul_legacy_f32_e32 v20, v16, v21
  238c: v_cmp_le_f32_e32 vcc, v16, v13
  2390: v_max3_f32 v1, v19, v1, v18
  2398: v_mul_legacy_f32_e32 v21, v17, v23
  239c: v_cndmask_b32_e32 v16, 1.0, v20, vcc
  23a0: v_cmp_le_f32_e32 vcc, v17, v11
  23a4: v_cndmask_b32_e32 v19, 1.0, v21, vcc
  23a8: v_max3_f32 v1, v1, v16, v19
  23b0: v_mov_b32_e32 v16, -1
  23b4: v_cmpx_gt_f32_e32 1.0, v1
  23b8: s_cbranch_execz 0x150                                ; -> L_28fc
  23bc: v_mul_legacy_f32_e32 v16, s12, v9
  23c0: v_mul_legacy_f32_e32 v9, s13, v9
  23c4: v_rcp_f32_e32 v15, v15
  23c8: v_mul_legacy_f32_e32 v21, s12, v6
  23cc: v_mul_legacy_f32_e32 v6, s13, v6
  23d0: v_fma_f32 v17, s16, v3, v16
  23d8: v_fma_f32 v18, s17, v3, v9
  23e0: v_rcp_f32_e32 v14, v14
  23e4: s_load_dwordx4 s[0:3], s[4:5], null
  23ec: v_fmac_f32_e32 v16, s16, v5
  23f0: v_fma_f32 v19, s20, v2, v17
  23f8: v_fma_f32 v20, s21, v2, v18
  2400: v_fmac_f32_e32 v9, s17, v5
  2404: v_rcp_f32_e32 v12, v12
  2408: v_fmac_f32_e32 v17, s20, v4
  240c: v_add_f32_e32 v22, s24, v19
  2410: v_add_f32_e32 v20, s25, v20
  2414: v_fmac_f32_e32 v18, s21, v4
  2418: v_rcp_f32_e32 v10, v10
  241c: v_mul_legacy_f32_e32 v19, v22, v15
  2420: v_mul_legacy_f32_e32 v15, v20, v15
  2424: v_fma_f32 v20, s16, v3, v21
  242c: v_fma_f32 v3, s17, v3, v6
  2434: v_fmac_f32_e32 v21, s16, v5
  2438: v_fmac_f32_e32 v6, s17, v5
  243c: v_fma_f32 v5, s20, v2, v16
  2444: v_fma_f32 v22, s20, v2, v20
  244c: v_fma_f32 v23, s21, v2, v3
  2454: v_rcp_f32_e32 v8, v8
  2458: s_waitcnt lgkmcnt(0)
  245c: s_buffer_load_dwordx2 s[0:1], s[0:3], 68
  2464: v_add_f32_e32 v5, s24, v5
  2468: v_add_f32_e32 v22, s24, v22
  246c: v_add_f32_e32 v23, s25, v23
  2470: v_fmac_f32_e32 v16, s20, v4
  2474: v_fmac_f32_e32 v20, s20, v4
  2478: v_mul_legacy_f32_e32 v5, v5, v12
  247c: v_mul_legacy_f32_e32 v22, v22, v14
  2480: v_mul_legacy_f32_e32 v14, v23, v14
  2484: v_fma_f32 v23, s21, v2, v9
  248c: v_fmac_f32_e32 v3, s21, v4
  2490: v_rcp_f32_e32 v7, v7
  2494: v_fmac_f32_e32 v9, s21, v4
  2498: v_add_f32_e32 v16, s24, v16
  249c: v_add_f32_e32 v23, s25, v23
  24a0: v_rcp_f32_e32 v13, v13
  24a4: v_mul_legacy_f32_e32 v12, v23, v12
  24a8: v_fma_f32 v23, s20, v2, v21
  24b0: v_fma_f32 v2, s21, v2, v6
  24b8: v_fmac_f32_e32 v6, s21, v4
  24bc: v_fmac_f32_e32 v21, s20, v4
  24c0: v_rcp_f32_e32 v11, v11
  24c4: v_add_f32_e32 v23, s24, v23
  24c8: v_add_f32_e32 v2, s25, v2
  24cc: v_add_f32_e32 v4, s25, v6
  24d0: v_mul_legacy_f32_e32 v23, v23, v10
  24d4: v_mul_legacy_f32_e32 v2, v2, v10
  24d8: v_add_f32_e32 v10, s24, v17
  24dc: v_add_f32_e32 v17, s25, v18
  24e0: v_add_f32_e32 v18, s25, v3
  24e4: v_mul_legacy_f32_e32 v4, v4, v11
  24e8: v_mul_legacy_f32_e32 v10, v10, v8
  24ec: v_mul_legacy_f32_e32 v8, v17, v8
  24f0: v_add_f32_e32 v17, s24, v20
  24f4: v_mul_legacy_f32_e32 v3, v18, v7
  24f8: s_waitcnt lgkmcnt(0)
  24fc: v_mul_legacy_f32_e64 v18, s0, 0.5
  2504: v_add_f32_e32 v20, s24, v21
  2508: v_min3_f32 v21, v15, 1.0, v14
  2510: v_mul_legacy_f32_e32 v17, v17, v7
  2514: v_add_f32_e32 v7, s25, v9
  2518: v_mul_legacy_f32_e32 v9, v16, v13
  251c: v_max3_f32 v16, v15, -1.0, v14
  2524: v_log_f32_e32 v18, v18
  2528: v_mul_legacy_f32_e32 v11, v20, v11
  252c: v_mul_legacy_f32_e32 v7, v7, v13
  2530: v_max3_f32 v13, v19, -1.0, v22
  2538: v_max3_f32 v6, v16, v12, v2
  2540: v_min3_f32 v16, v19, 1.0, v22
  2548: v_mul_legacy_f32_e64 v19, s1, 0.5
  2550: v_min3_f32 v2, v21, v12, v2
  2558: v_max3_f32 v6, v6, v8, v3
  2560: v_min3_f32 v15, v16, v5, v23
  2568: v_log_f32_e32 v19, v19
  256c: v_max3_f32 v23, v13, v5, v23
  2574: v_min3_f32 v2, v2, v8, v3
  257c: v_max3_f32 v16, v6, v7, v4
  2584: v_min3_f32 v6, v15, v10, v17
  258c: v_floor_f32_e32 v12, v18
  2590: v_max3_f32 v10, v23, v10, v17
  2598: v_min3_f32 v2, v2, v7, v4
  25a0: v_fma_f32 v4, v16, -0.5, 0.5
  25a8: v_min3_f32 v3, v6, v9, v11
  25b0: v_floor_f32_e32 v13, v19
  25b4: v_max3_f32 v8, v10, v9, v11
  25bc: v_exp_f32_e32 v5, v12
  25c0: v_fma_f32 v2, v2, -0.5, 0.5
  25c8: v_fma_f32 v3, v3, 0.5, 0.5
  25d0: v_fma_f32 v7, v8, 0.5, 0.5
  25d8: v_exp_f32_e32 v21, v13
  25dc: v_mul_legacy_f32_e32 v3, v5, v3
  25e0: v_mul_legacy_f32_e32 v7, v5, v7
  25e4: v_mul_legacy_f32_e32 v4, v21, v4
  25e8: v_mul_legacy_f32_e32 v2, v21, v2
  25ec: v_floor_f32_e32 v9, v3
  25f0: v_ceil_f32_e32 v6, v7
  25f4: v_floor_f32_e32 v10, v4
  25f8: v_ceil_f32_e32 v12, v2
  25fc: v_sub_f32_e32 v2, v6, v9
  2600: v_sub_f32_e32 v3, v12, v10
  2604: v_max_f32_e32 v2, v2, v3
  2608: v_log_f32_e32 v2, v2
  260c: v_ceil_f32_e32 v2, v2
  2610: v_add_f32_e32 v2, -1.0, v2
  2614: v_max_f32_e32 v8, 0, v2
  2618: v_add_f32_e32 v2, -1.0, v8
  261c: v_max_f32_e32 v17, 0, v2
  2620: v_exp_f32_e64 v7, -v17
  2628: v_mul_legacy_f32_e32 v3, v7, v9
  262c: v_mul_legacy_f32_e32 v4, v7, v10
  2630: v_mul_legacy_f32_e32 v13, v7, v6
  2634: v_mul_legacy_f32_e32 v14, v7, v12
  2638: v_floor_f32_e32 v3, v3
  263c: v_floor_f32_e32 v4, v4
  2640: v_ceil_f32_e32 v15, v13
  2644: v_ceil_f32_e32 v16, v14
  2648: v_cvt_i32_f32_e32 v13, v3
  264c: v_cvt_i32_f32_e32 v14, v4
  2650: v_cvt_i32_f32_e32 v3, v15
  2654: v_cvt_i32_f32_e32 v4, v16
  2658: v_sub_nc_u32_e32 v3, v3, v13
  265c: v_sub_nc_u32_e32 v4, v4, v14
  2660: v_cmp_lt_i32_e32 vcc, 4, v3
  2664: s_mov_b32 null, 0
  2668: v_cmp_lt_i32_e64 s[0:1], 4, v4
  2670: s_or_b64 s[0:1], vcc, s[0:1]
  2674: s_and_saveexec_b64 s[0:1], s[0:1]
  2678: s_cbranch_execz 17                                   ; -> L_26c0
  267c: v_exp_f32_e64 v7, -v8
  2684: v_mov_b32_e32 v17, v8
  2688: v_mul_legacy_f32_e32 v2, v7, v9
  268c: v_mul_legacy_f32_e32 v3, v7, v10
  2690: v_mul_legacy_f32_e32 v4, v7, v6
  2694: v_mul_legacy_f32_e32 v9, v7, v12
  2698: v_floor_f32_e32 v2, v2
  269c: v_floor_f32_e32 v3, v3
  26a0: v_ceil_f32_e32 v4, v4
  26a4: v_ceil_f32_e32 v9, v9
  26a8: v_cvt_i32_f32_e32 v13, v2
  26ac: v_cvt_i32_f32_e32 v14, v3
  26b0: v_cvt_i32_f32_e32 v2, v4
  26b4: v_cvt_i32_f32_e32 v4, v9
  26b8: v_sub_nc_u32_e32 v3, v2, v13
  26bc: v_sub_nc_u32_e32 v4, v4, v14
L_26c0:
  26c0: s_mov_b64 exec, s[0:1]
  26c4: v_mul_legacy_f32_e32 v5, v7, v5
  26c8: v_mul_legacy_f32_e32 v6, v7, v21
  26cc: s_load_dwordx8 s[12:19], s[4:5], 64
  26d4: v_cvt_f32_i32_e32 v7, v13
  26d8: v_cvt_f32_i32_e32 v8, v14
  26dc: v_floor_f32_e32 v5, v5
  26e0: v_floor_f32_e32 v6, v6
  26e4: v_cmp_lt_i32_e32 vcc, 0, v3
  26e8: v_add_f32_e32 v7, 0.5, v7
  26ec: v_add_f32_e32 v8, 0.5, v8
  26f0: v_rcp_f32_e32 v5, v5
  26f4: v_cmp_lt_i32_e64 s[2:3], 0, v4
  26fc: v_rcp_f32_e32 v6, v6
  2700: s_and_b64 s[0:1], vcc, s[2:3]
  2704: v_mul_legacy_f32_e32 v15, v7, v5
  2708: v_mov_b32_e32 v7, 1.0
  270c: v_mul_legacy_f32_e32 v16, v8, v6
  2710: s_and_saveexec_b64 s[24:25], s[0:1]
  2714: s_cbranch_execz 25                                   ; -> L_277c
  2718: s_mov_b32 s23, 0
  271c: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2724: s_mov_b32 s21, 0xc00000
  272c: s_movk_i32 s20, 0x1b6
  2730: v_cmp_lt_i32_e64 s[6:7], 1, v3
  2738: s_waitcnt lgkmcnt(0)
  273c: image_gather4_l v[7:10], v[15:17], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2744: v_cmp_lt_i32_e64 s[0:1], 1, v4
  274c: s_and_b64 s[8:9], s[6:7], s[0:1]
  2750: s_waitcnt vmcnt(0)
  2754: v_cndmask_b32_e64 v9, 1.0, v9, s[6:7]
  275c: v_cndmask_b32_e64 v8, 1.0, v8, s[8:9]
  2764: v_cndmask_b32_e64 v7, 1.0, v7, s[0:1]
  276c: v_min_f32_e32 v7, v7, v8
  2770: v_min_f32_e32 v8, v9, v10
  2774: v_min3_f32 v7, v7, v8, 1.0
L_277c:
  277c: s_mov_b64 exec, s[24:25]
  2780: v_cmp_lt_i32_e64 s[0:1], 2, v3
  2788: s_and_b64 s[2:3], s[0:1], s[2:3]
  278c: s_and_saveexec_b64 s[24:25], s[2:3]
  2790: s_cbranch_execz 26                                   ; -> L_27fc
  2794: v_mov_b32_e32 v14, 2
  2798: s_mov_b32 s23, 0
  279c: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  27a4: s_mov_b32 s21, 0xc00000
  27ac: s_movk_i32 s20, 0x1b6
  27b0: v_cmp_lt_i32_e64 s[6:7], 3, v3
  27b8: s_waitcnt lgkmcnt(0)
  27bc: image_gather4_l_o v[8:11], v[14:17], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  27c4: v_cmp_lt_i32_e64 s[2:3], 1, v4
  27cc: s_and_b64 s[8:9], s[6:7], s[2:3]
  27d0: s_waitcnt vmcnt(0)
  27d4: v_cndmask_b32_e64 v10, v7, v10, s[6:7]
  27dc: v_cndmask_b32_e64 v9, v7, v9, s[8:9]
  27e4: v_cndmask_b32_e64 v8, v7, v8, s[2:3]
  27ec: v_min_f32_e32 v8, v8, v9
  27f0: v_min_f32_e32 v9, v10, v11
  27f4: v_min3_f32 v7, v7, v8, v9
L_27fc:
  27fc: s_mov_b64 exec, s[24:25]
  2800: v_cmp_lt_i32_e64 s[2:3], 2, v4
  2808: s_and_b64 s[6:7], vcc, s[2:3]
  280c: s_and_saveexec_b64 s[24:25], s[6:7]
  2810: s_cbranch_execz 25                                   ; -> L_2878
  2814: v_mov_b32_e32 v14, 0x200
  281c: s_mov_b32 s23, 0
  2820: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2828: s_mov_b32 s21, 0xc00000
  2830: s_movk_i32 s20, 0x1b6
  2834: v_cmp_lt_i32_e64 s[6:7], 1, v3
  283c: s_waitcnt lgkmcnt(0)
  2840: image_gather4_l_o v[8:11], v[14:17], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2848: v_cmp_lt_i32_e32 vcc, 3, v4
  284c: s_and_b64 s[8:9], s[6:7], vcc
  2850: s_waitcnt vmcnt(0)
  2854: v_cndmask_b32_e64 v10, v7, v10, s[6:7]
  285c: v_cndmask_b32_e64 v9, v7, v9, s[8:9]
  2864: v_cndmask_b32_e32 v8, v7, v8, vcc
  2868: v_min_f32_e32 v8, v8, v9
  286c: v_min_f32_e32 v9, v10, v11
  2870: v_min3_f32 v7, v7, v8, v9
L_2878:
  2878: s_mov_b64 exec, s[24:25]
  287c: s_and_b64 s[0:1], s[0:1], s[2:3]
  2880: s_and_saveexec_b64 s[6:7], s[0:1]
  2884: s_cbranch_execz 25                                   ; -> L_28ec
  2888: v_mov_b32_e32 v14, 0x202
  2890: s_mov_b32 s59, 0
  2894: s_mov_b32 s58, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  289c: s_mov_b32 s57, 0xc00000
  28a4: s_movk_i32 s56, 0x1b6
  28a8: v_cmp_lt_i32_e64 s[0:1], 3, v3
  28b0: s_waitcnt lgkmcnt(0)
  28b4: image_gather4_l_o v[8:11], v[14:17], s[12:19], s[56:59] dmask:0x1 dim:SQ_RSRC_IMG_2D
  28bc: v_cmp_lt_i32_e32 vcc, 3, v4
  28c0: s_and_b64 s[2:3], s[0:1], vcc
  28c4: s_waitcnt vmcnt(0)
  28c8: v_cndmask_b32_e64 v2, v7, v10, s[0:1]
  28d0: v_cndmask_b32_e64 v3, v7, v9, s[2:3]
  28d8: v_cndmask_b32_e32 v4, v7, v8, vcc
  28dc: v_min_f32_e32 v2, v2, v11
  28e0: v_min_f32_e32 v5, v4, v3
  28e4: v_min3_f32 v7, v7, v5, v2
L_28ec:
  28ec: s_mov_b64 exec, s[6:7]
  28f0: v_cmp_ge_f32_e32 vcc, v1, v7
  28f4: v_cndmask_b32_e64 v16, 0, -1, vcc
L_28fc:
  28fc: s_mov_b64 exec, s[26:27]
  2900: v_mov_b32_e32 v15, 0
  2904: s_mov_b64 s[0:1], exec
  2908: v_cmpx_eq_u32_e32 -1, v16
  290c: s_nop 0
L_2910:
  2910: v_mov_b32_e32 v15, -1
L_2914:
  2914: s_mov_b64 exec, s[40:41]
L_2918:
  2918: v_cmpx_eq_u32_e32 -1, v15
  291c: s_cbranch_execz 21                                   ; -> L_2974
  2920: s_load_dwordx4 s[0:3], s[4:5], 96
  2928: s_load_dwordx4 s[4:7], s[4:5], 0x80
  2930: v_mov_b32_e32 v4, 1
  2934: s_and_b32 s8, s10, 0x3ffffff
  293c: v_lshl_or_b32 v0, s11, 16, v0
  2944: s_mul_i32 s43, s43, s8
  2948: v_mov_b32_e32 v2, v0
  294c: s_waitcnt vmcnt(0)
  2950: v_mov_b32_e32 v1, v0
  2954: v_mov_b32_e32 v3, v0
  2958: s_waitcnt lgkmcnt(0)
  295c: buffer_atomic_add v4, off, s[4:7], s43 glc
  2964: s_waitcnt vmcnt(0)
  2968: v_add_nc_u32_e32 v4, s42, v4
  296c: buffer_store_format_xyzw v[0:3], v4, s[0:3], 0 idxen
L_2974:
  2974: s_endpgm
