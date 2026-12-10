; ============================================================================
; SHADER: ped_skinning_cs:CS_PedStandardSkinning_0_15f19d85_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x350c (13220B, header) | INSNS: 2430 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (7 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 71 stride=416 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=  4 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x030 ( 48) reg= 78 stride=1280 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg=  7 stride=48 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x0c0 (192) reg=  7 stride=1 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x0c8 (200) reg=  8 stride=1 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=  7 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=78 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=71 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=79 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=89 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=104 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=105 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=76 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=0 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=5 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=73 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=74 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=72 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=75 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=2 tbl_off=0x020
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
;   slot= 0 type=sampler_heap   sgpr=s7..s7 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s10, s5
  0008: s_mov_b32 s5, 0
  000c: s_mov_b32 s11, 0
  0010: s_load_dwordx4 s[0:3], s[4:5], 0x320
  0018: s_load_dwordx4 s[24:27], s[10:11], 0x100
  0020: s_mov_b32 s7, 0
  0024: v_lshl_add_u32 v0, s8, 5, v0
  002c: s_waitcnt lgkmcnt(0)
  0030: s_buffer_load_dwordx4 s[20:23], s[24:27], 48
  0038: s_buffer_load_dwordx2 s[36:37], s[24:27], 64
  0040: s_waitcnt lgkmcnt(0)
  0044: s_and_b32 s10, s21, 2.0
  0048: s_lshl_b32 s9, s36, 5
  004c: s_load_dwordx4 s[28:31], s[4:5], 0x120
  0054: s_load_dwordx4 s[16:19], s[6:7], s9
  005c: s_mul_i32 s9, s23, 48
  0060: s_and_b32 s11, s21, 0x20000000                       ; 0x20000000=f16(0,0.0078125)
  0068: s_add_i32 s9, s9, 28
  006c: s_load_dwordx4 s[12:15], s[4:5], 0x300
  0074: s_waitcnt lgkmcnt(0)
  0078: s_buffer_load_dword s23, s[28:31], s9
  0080: s_buffer_load_dwordx4 s[32:35], s[16:19], 0x70
  0088: s_buffer_load_dwordx4 s[28:31], s[16:19], 96
  0090: s_lshr_b32 s9, s21, 29
  0094: s_waitcnt lgkmcnt(0)
  0098: s_and_b32 s35, 1, s9
  009c: s_lshl_b32 s9, s21, 4
  00a0: s_cmp_eq_u32 s35, 1
  00a4: s_cselect_b32 s36, exec_lo, 0
  00a8: s_lshr_b32 s35, s21, 28
  00ac: s_and_b32 s35, 1, s35
  00b0: s_cmp_eq_u32 s35, 1
  00b4: s_cselect_b32 s35, exec_lo, 0
  00b8: s_cmp_eq_u32 s11, 0
  00bc: s_cbranch_scc1 3                                     ; -> L_00cc
  00c0: s_lshr_b32 s38, s10, 26
  00c4: s_mov_b32 s40, 12
  00c8: s_branch 9                                           ; -> L_00f0
L_00cc:
  00cc: s_andn2_b32 vcc_lo, exec_lo, s35
  00d0: s_cbranch_vccnz 3                                    ; -> L_00e0
  00d4: s_lshr_b32 s38, s10, 27
  00d8: s_mov_b32 s40, 4
  00dc: s_branch 4                                           ; -> L_00f0
L_00e0:
  00e0: s_cmp_lg_u32 s10, 0
  00e4: s_mov_b32 s40, 8
  00e8: s_cselect_b32 s38, 12, 0
  00ec: s_nop 0
L_00f0:
  00f0: s_bfe_u32 s41, s21, 0x20018
  00f8: s_and_b32 s39, s9, 0xffffff0
  0100: s_mul_i32 s21, s40, s22
  0104: s_mov_b32 s42, exec_lo
  0108: v_cmpx_eq_u32_e32 0, v0
  010c: s_cbranch_execz 30                                   ; -> L_0188
  0110: s_mov_b32 s8, s22
  0114: s_mov_b32 s9, 0xdeadbeef                             ; 0xdeadbeef=f16(-1.7334,-427.25)
  011c: s_mov_b32 s10, 0
  0120: s_mov_b32 s11, 0
  0124: v_mov_b32_e32 v1, s8
  0128: v_mov_b32_e32 v2, s9
  012c: v_mov_b32_e32 v3, s10
  0130: v_mov_b32_e32 v4, s11
  0134: s_cmp_eq_u32 s41, 0
  0138: s_cselect_b32 s43, exec_lo, 0
  013c: s_cmp_lg_u32 s41, 0
  0140: s_cbranch_scc0 3                                     ; -> L_0150
  0144: buffer_store_dwordx4 v[1:4], off, s[0:3], s39
  014c: s_branch 2                                           ; -> L_0158
L_0150:
  0150: buffer_store_dwordx4 v[1:4], off, s[12:15], s39
L_0158:
  0158: v_mov_b32_e32 v1, 0
  015c: v_mov_b32_e32 v2, 0
  0160: v_mov_b32_e32 v3, 0
  0164: v_mov_b32_e32 v4, 0
  0168: s_andn2_b32 vcc_lo, exec_lo, s43
  016c: s_add_i32 s8, s39, 16
  0170: s_cbranch_vccz 3                                     ; -> L_0180
  0174: buffer_store_dwordx4 v[1:4], off, s[0:3], s8
  017c: s_branch 2                                           ; -> L_0188
L_0180:
  0180: buffer_store_dwordx4 v[1:4], off, s[12:15], s8
L_0188:
  0188: s_mov_b32 exec_lo, s42
  018c: v_mov_b32_e32 v2, s28
  0190: v_mov_b32_e32 v3, s29
  0194: v_mov_b32_e32 v1, s30
  0198: s_lshr_b32 s23, s23, 16
  019c: s_lshl_b32 s28, s37, 5
  01a0: s_add_i32 s21, s21, 32
  01a4: v_cmpx_gt_u32_e32 s22, v0
  01a8: s_cbranch_execz 0x8b1                                ; -> L_2470
  01ac: s_load_dwordx4 s[8:11], s[4:5], null
  01b4: s_mul_i32 s22, s23, 0x1a0
  01bc: s_addk_i32 s22, 0xa0
  01c0: s_waitcnt lgkmcnt(0)
  01c4: s_buffer_load_dword s29, s[8:11], s22
  01cc: s_waitcnt lgkmcnt(0)
  01d0: s_cmp_lt_i32 s29, 0
  01d4: s_cbranch_scc1 0x8b                                  ; -> L_0404
  01d8: s_buffer_load_dword s30, s[24:27], 8
  01e0: s_waitcnt lgkmcnt(0)
  01e4: s_cmp_eq_u32 s30, 0
  01e8: s_cbranch_scc1 0x149                                 ; -> L_0710
  01ec: s_buffer_load_dwordx2 s[22:23], s[24:27], 32
  01f4: s_waitcnt lgkmcnt(0)
  01f8: s_and_b32 s8, s22, s23
  01fc: s_cmp_eq_u32 s8, -1
  0200: s_cbranch_scc1 0x392                                 ; -> L_104c
  0204: s_lshr_b32 s37, s30, 8
  0208: s_and_b32 s30, s30, 0xff
  0210: s_load_dwordx4 s[8:11], s[4:5], 0xc0
  0218: v_mul_lo_u32 v4, s30, v0
  0220: v_mov_b32_e32 v14, 0
  0224: s_cmp_lt_u32 s22, 20
  0228: s_cselect_b32 s30, exec_lo, 0
  022c: v_mov_b32_e32 v13, v14
  0230: v_mov_b32_e32 v12, v14
  0234: v_add_nc_u32_e32 v4, s37, v4
  0238: v_mov_b32_e32 v11, v14
  023c: buffer_load_dword v4, v4, s[16:19], 0 offen
  0244: s_waitcnt vmcnt(0)
  0248: v_cvt_f32_ubyte0_e32 v5, v4
  024c: v_cvt_f32_ubyte1_e32 v4, v4
  0250: v_mul_legacy_f32_e32 v5, 0x3f800041, v5              ; 0x3f800041=1.000008f
  0258: v_mul_legacy_f32_e32 v4, 0x3f800041, v4              ; 0x3f800041=1.000008f
  0260: v_cvt_u32_f32_e32 v10, v5
  0264: v_cvt_u32_f32_e32 v4, v4
  0268: v_add_nc_u32_e32 v15, -1, v10
  026c: v_ashrrev_i32_e32 v5, 7, v15
  0270: v_cmp_gt_u32_e32 vcc_lo, 2, v5
  0274: s_and_b32 s30, s30, vcc_lo
  0278: s_and_saveexec_b32 s30, s30
  027c: s_cbranch_execz 7                                    ; -> L_029c
  0280: s_lshl_b32 s22, s22, 5
  0284: v_lshl_add_u32 v6, v5, 4, s22
  028c: v_mov_b32_e32 v5, s29
  0290: s_waitcnt lgkmcnt(0)
  0294: buffer_load_dwordx4 v[11:14], v[5:6], s[8:11], 0 idxen offen
L_029c:
  029c: s_mov_b32 exec_lo, s30
  02a0: v_add_nc_u32_e32 v9, -1, v4
  02a4: v_mov_b32_e32 v8, 0
  02a8: s_cmp_lt_u32 s23, 20
  02ac: s_cselect_b32 s22, exec_lo, 0
  02b0: v_ashrrev_i32_e32 v16, 7, v9
  02b4: v_mov_b32_e32 v5, v8
  02b8: v_mov_b32_e32 v6, v8
  02bc: v_mov_b32_e32 v7, v8
  02c0: v_cmp_gt_u32_e32 vcc_lo, 2, v16
  02c4: s_and_b32 s22, s22, vcc_lo
  02c8: s_and_saveexec_b32 s22, s22
  02cc: s_cbranch_execz 7                                    ; -> L_02ec
  02d0: v_lshlrev_b32_e32 v5, 4, v16
  02d4: v_lshl_add_u32 v6, s23, 5, v5
  02dc: v_mov_b32_e32 v5, s29
  02e0: s_waitcnt lgkmcnt(0)
  02e4: buffer_load_dwordx4 v[5:8], v[5:6], s[8:11], 0 idxen offen offset:640
L_02ec:
  02ec: s_mov_b32 exec_lo, s22
  02f0: v_mov_b32_e32 v16, 0
  02f4: s_waitcnt lgkmcnt(0)
  02f8: s_mov_b32 s8, exec_lo
  02fc: v_cmpx_gt_u32_e32 0x100, v15
  0304: s_cbranch_execz 16                                   ; -> L_0348
  0308: v_add_nc_u32_e32 v10, -1, v10
  030c: v_bfe_u32 v15, v10, 5, 2
  0314: v_lshlrev_b32_e64 v10, v10, 1
  031c: v_cmp_eq_u32_e32 vcc_lo, 1, v15
  0320: s_waitcnt vmcnt(0)
  0324: v_cndmask_b32_e32 v11, v11, v12, vcc_lo
  0328: v_cmp_eq_u32_e32 vcc_lo, 2, v15
  032c: v_cndmask_b32_e32 v11, v11, v13, vcc_lo
  0330: v_cmp_eq_u32_e32 vcc_lo, 3, v15
  0334: v_cndmask_b32_e32 v11, v11, v14, vcc_lo
  0338: v_and_b32_e32 v10, v11, v10
  033c: v_cmp_ne_u32_e32 vcc_lo, 0, v10
  0340: v_cndmask_b32_e64 v16, 0, -1, vcc_lo
L_0348:
  0348: s_mov_b32 exec_lo, s8
  034c: v_cmp_eq_u32_e32 vcc_lo, -1, v16
  0350: v_mov_b32_e32 v10, -1
  0354: s_xor_b32 s8, vcc_lo, -1
  0358: s_and_saveexec_b32 s8, s8
  035c: s_cbranch_execz 21                                   ; -> L_03b4
  0360: v_mov_b32_e32 v10, 0
  0364: s_mov_b32 s9, exec_lo
  0368: v_cmpx_gt_u32_e32 0x100, v9
  0370: s_cbranch_execz 16                                   ; -> L_03b4
  0374: v_add_nc_u32_e32 v4, -1, v4
  0378: v_bfe_u32 v9, v4, 5, 2
  0380: v_lshlrev_b32_e64 v4, v4, 1
  0388: v_cmp_eq_u32_e32 vcc_lo, 1, v9
  038c: s_waitcnt vmcnt(0)
  0390: v_cndmask_b32_e32 v5, v5, v6, vcc_lo
  0394: v_cmp_eq_u32_e32 vcc_lo, 2, v9
  0398: v_cndmask_b32_e32 v5, v5, v7, vcc_lo
  039c: v_cmp_eq_u32_e32 vcc_lo, 3, v9
  03a0: v_cndmask_b32_e32 v5, v5, v8, vcc_lo
  03a4: v_and_b32_e32 v4, v5, v4
  03a8: v_cmp_ne_u32_e32 vcc_lo, 0, v4
  03ac: v_cndmask_b32_e64 v10, 0, -1, vcc_lo
L_03b4:
  03b4: s_mov_b32 exec_lo, s8
  03b8: s_mov_b32 s8, exec_lo
  03bc: v_cmpx_eq_u32_e32 -1, v10
  03c0: s_cbranch_execz 0x8dd                                ; -> L_2738
  03c4: v_mul_lo_u32 v0, s40, v0
  03cc: v_mov_b32_e32 v1, -1
  03d0: s_cmp_eq_u32 s41, 0
  03d4: s_cselect_b32 s9, exec_lo, 0
  03d8: s_andn2_b32 vcc_lo, exec_lo, s36
  03dc: v_add3_u32 v0, v0, s39, 32
  03e4: s_cbranch_vccnz 0x718                                ; -> L_2048
  03e8: v_mov_b32_e32 v2, -1
  03ec: v_mov_b32_e32 v3, -1
  03f0: s_andn2_b32 vcc_lo, exec_lo, s9
  03f4: s_cbranch_vccz 0x777                                 ; -> L_21d4
  03f8: buffer_store_dwordx3 v[1:3], v0, s[0:3], 0 offen
  0400: s_branch 0x8cd                                       ; -> L_2738
L_0404:
  0404: s_buffer_load_dwordx4 s[8:11], s[24:27], null
  040c: s_waitcnt lgkmcnt(0)
  0410: s_and_b32 s10, s8, 0xff
  0418: s_lshr_b32 s8, s8, 8
  041c: v_mul_lo_u32 v4, s10, v0
  0424: s_cmp_lg_u32 s31, 0
  0428: v_add_nc_u32_e32 v4, s8, v4
  042c: buffer_load_dwordx2 v[4:5], v4, s[16:19], 0 offen
  0434: s_waitcnt vmcnt(0)
  0438: v_lshlrev_b32_e32 v6, 8, v5
  043c: v_lshrrev_b32_e32 v7, 8, v4
  0440: v_cvt_f32_u32_sdwa v11, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0448: v_perm_b32 v4, v6, v4, 0xc060500
  0454: v_cvt_f32_u32_e32 v7, v7
  0458: v_cvt_f32_u32_e32 v4, v4
  045c: v_fmac_f32_e32 v2, s32, v7
  0460: v_fmac_f32_e32 v3, s33, v4
  0464: v_fma_f32 v4, s34, v11, v1
  046c: s_cbranch_scc0 9                                     ; -> L_0494
  0470: s_cmp_eq_u32 s31, 1
  0474: s_cselect_b32 s8, exec_lo, 0
  0478: v_cndmask_b32_e64 v1, v2, v3, s8
  0480: v_cndmask_b32_e64 v3, v3, v4, s8
  0488: v_cndmask_b32_e64 v2, v4, v2, s8
  0490: v_mov_b32_e32 v4, v1
L_0494:
  0494: s_lshr_b32 s8, s9, 8
  0498: s_and_b32 s9, s9, 0xff
  04a0: v_mul_lo_u32 v1, s9, v0
  04a8: v_add_nc_u32_e32 v1, s8, v1
  04ac: s_mov_b32 s8, exec_lo
  04b0: buffer_load_dword v1, v1, s[16:19], 0 offen
  04b8: s_waitcnt vmcnt(0)
  04bc: v_cmpx_gt_i32_e32 0, v1
  04c0: s_cbranch_execz 71                                   ; -> L_05e0
  04c4: v_and_b32_e32 v5, 0x3ff, v1
  04cc: v_bfe_u32 v6, v1, 10, 10
  04d4: v_bfe_u32 v10, v1, 20, 10
  04dc: s_mov_b32 s9, 0x3bc9422c                             ; 0x3bc9422c=0.006141922f
  04e4: v_cvt_f32_u32_e32 v5, v5
  04e8: v_cvt_f32_u32_e32 v6, v6
  04ec: v_cvt_f32_u32_e32 v10, v10
  04f0: v_fma_f32 v5, 0x3b002008, v5, -1.0                   ; 0x3b002008=0.001955034f
  04fc: v_fma_f32 v6, 0x3b002008, v6, -1.0                   ; 0x3b002008=0.001955034f
  0508: v_fma_f32 v10, v10, s9, 0xc0490fdb                   ; 0xc0490fdb=-3.141593f
  0514: v_sub_f32_e64 v7, 1.0, |v5|
  051c: v_cmp_le_f32_e32 vcc_lo, 0, v6
  0520: v_mul_legacy_f32_e32 v12, 0.15915494, v10
  0524: v_sub_f32_e64 v14, v7, |v6|
  052c: v_max_f32_e64 v8, -v14, -v14 clamp
  0534: v_cndmask_b32_e64 v9, v8, -v8, vcc_lo
  053c: v_cmp_le_f32_e32 vcc_lo, 0, v5
  0540: v_add_f32_e32 v6, v9, v6
  0544: v_cndmask_b32_e64 v8, v8, -v8, vcc_lo
  054c: v_add_f32_e32 v8, v8, v5
  0550: v_mul_legacy_f32_e32 v5, v6, v6
  0554: v_fmac_f32_e32 v5, v8, v8
  0558: v_fmac_f32_e32 v5, v14, v14
  055c: v_rsq_f32_e32 v9, v5
  0560: v_mul_legacy_f32_e32 v5, v9, v14
  0564: v_mul_legacy_f32_e32 v6, v6, v9
  0568: v_cmp_le_f32_e32 vcc_lo, 0, v5
  056c: v_cndmask_b32_e64 v11, -1.0, 1.0, vcc_lo
  0574: v_fma_f32 v7, v9, v14, v11
  057c: v_rcp_f32_e32 v13, v7
  0580: v_trunc_f32_e32 v7, v12
  0584: v_fma_f32 v10, v10, 0.15915494, -v7
  058c: v_mul_legacy_f32_e32 v7, v8, v9
  0590: v_mul_legacy_f32_e32 v8, v6, v13
  0594: v_sin_f32_e32 v9, v10
  0598: v_mul_legacy_f32_e32 v12, v11, v7
  059c: v_mul_legacy_f32_e32 v13, v13, v7
  05a0: v_mul_legacy_f32_e32 v14, v8, v7
  05a4: v_fma_f32 v8, v8, v6, -v11
  05ac: v_cos_f32_e32 v15, v10
  05b0: v_fma_f32 v10, v13, v12, -1.0
  05b8: v_mul_legacy_f32_e32 v18, v11, v14
  05bc: v_mul_legacy_f32_e32 v13, v14, v9
  05c0: v_mul_legacy_f32_e32 v8, v8, v9
  05c4: v_mul_legacy_f32_e32 v14, v6, v9
  05c8: v_fma_f32 v28, v18, v15, -v8
  05d0: v_fma_f32 v9, v10, v15, -v13
  05d8: v_fma_f32 v8, v12, v15, -v14
L_05e0:
  05e0: s_andn2_b32 exec_lo, s8, exec_lo
  05e4: s_cbranch_execz 62                                   ; -> L_06e0
  05e8: v_bfe_u32 v5, v1, 16, 7
  05f0: v_cvt_f32_ubyte0_e32 v6, v1
  05f4: v_bfe_u32 v7, v1, 23, 7
  05fc: v_cvt_f32_ubyte1_e32 v8, v1
  0600: v_cvt_f32_ubyte0_e32 v5, v5
  0604: v_fma_f32 v6, 0x3c008081, v6, -1.0                   ; 0x3c008081=0.007843138f
  0610: v_cvt_f32_ubyte0_e32 v7, v7
  0614: v_fma_f32 v8, 0x3c008081, v8, -1.0                   ; 0x3c008081=0.007843138f
  0620: v_fma_f32 v5, 0x3c810204, v5, -1.0                   ; 0x3c810204=0.01574803f
  062c: v_sub_f32_e64 v9, 1.0, |v6|
  0634: v_fma_f32 v7, 0x3c810204, v7, -1.0                   ; 0x3c810204=0.01574803f
  0640: v_cmp_le_f32_e32 vcc_lo, 0, v8
  0644: v_sub_f32_e64 v10, 1.0, |v5|
  064c: v_sub_f32_e64 v9, v9, |v8|
  0654: v_sub_f32_e64 v11, v10, |v7|
  065c: v_max_f32_e64 v10, -v9, -v9 clamp
  0664: v_max_f32_e64 v12, -v11, -v11 clamp
  066c: v_cndmask_b32_e64 v13, v10, -v10, vcc_lo
  0674: v_cmp_le_f32_e32 vcc_lo, 0, v7
  0678: v_add_f32_e32 v19, v13, v8
  067c: v_cndmask_b32_e64 v14, v12, -v12, vcc_lo
  0684: v_cmp_le_f32_e32 vcc_lo, 0, v6
  0688: v_add_f32_e32 v13, v14, v7
  068c: v_cndmask_b32_e64 v15, v10, -v10, vcc_lo
  0694: v_cmp_le_f32_e32 vcc_lo, 0, v5
  0698: v_mul_legacy_f32_e32 v7, v19, v19
  069c: v_add_f32_e32 v6, v15, v6
  06a0: v_cndmask_b32_e64 v12, v12, -v12, vcc_lo
  06a8: v_fmac_f32_e32 v7, v6, v6
  06ac: v_add_f32_e32 v15, v12, v5
  06b0: v_mul_legacy_f32_e32 v5, v13, v13
  06b4: v_fmac_f32_e32 v7, v9, v9
  06b8: v_fmac_f32_e32 v5, v15, v15
  06bc: v_rsq_f32_e32 v12, v7
  06c0: v_fmac_f32_e32 v5, v11, v11
  06c4: v_rsq_f32_e32 v14, v5
  06c8: v_mul_legacy_f32_e32 v7, v6, v12
  06cc: v_mul_legacy_f32_e32 v5, v12, v9
  06d0: v_mul_legacy_f32_e32 v6, v19, v12
  06d4: v_mul_legacy_f32_e32 v9, v15, v14
  06d8: v_mul_legacy_f32_e32 v28, v13, v14
  06dc: v_mul_legacy_f32_e32 v8, v14, v11
L_06e0:
  06e0: s_mov_b32 exec_lo, s8
  06e4: v_and_b32_e32 v1, 2.0, v1
  06e8: s_and_b32 s9, s11, 0xff
  06f0: s_lshr_b32 s8, s11, 8
  06f4: s_cmp_eq_u32 s9, 16
  06f8: s_cbranch_scc0 0xc8                                  ; -> L_0a1c
  06fc: v_lshl_add_u32 v11, v0, 4, s8
  0704: buffer_load_dwordx4 v[11:14], v11, s[16:19], 0 offen
  070c: s_branch 0xd0                                        ; -> L_0a50
L_0710:
  0710: s_buffer_load_dwordx4 s[8:11], s[24:27], null
  0718: s_waitcnt lgkmcnt(0)
  071c: s_and_b32 s10, s8, 0xff
  0724: s_lshr_b32 s8, s8, 8
  0728: v_mul_lo_u32 v4, s10, v0
  0730: s_cmp_lg_u32 s31, 0
  0734: v_add_nc_u32_e32 v4, s8, v4
  0738: buffer_load_dwordx2 v[4:5], v4, s[16:19], 0 offen
  0740: s_waitcnt vmcnt(0)
  0744: v_lshlrev_b32_e32 v6, 8, v5
  0748: v_lshrrev_b32_e32 v7, 8, v4
  074c: v_cvt_f32_u32_sdwa v11, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0754: v_perm_b32 v4, v6, v4, 0xc060500
  0760: v_cvt_f32_u32_e32 v7, v7
  0764: v_cvt_f32_u32_e32 v4, v4
  0768: v_fmac_f32_e32 v2, s32, v7
  076c: v_fmac_f32_e32 v3, s33, v4
  0770: v_fma_f32 v4, s34, v11, v1
  0778: s_cbranch_scc0 9                                     ; -> L_07a0
  077c: s_cmp_eq_u32 s31, 1
  0780: s_cselect_b32 s8, exec_lo, 0
  0784: v_cndmask_b32_e64 v1, v2, v3, s8
  078c: v_cndmask_b32_e64 v3, v3, v4, s8
  0794: v_cndmask_b32_e64 v2, v4, v2, s8
  079c: v_mov_b32_e32 v4, v1
L_07a0:
  07a0: s_lshr_b32 s8, s9, 8
  07a4: s_and_b32 s9, s9, 0xff
  07ac: v_mul_lo_u32 v1, s9, v0
  07b4: v_add_nc_u32_e32 v1, s8, v1
  07b8: s_mov_b32 s8, exec_lo
  07bc: buffer_load_dword v1, v1, s[16:19], 0 offen
  07c4: s_waitcnt vmcnt(0)
  07c8: v_cmpx_gt_i32_e32 0, v1
  07cc: s_cbranch_execz 71                                   ; -> L_08ec
  07d0: v_and_b32_e32 v5, 0x3ff, v1
  07d8: v_bfe_u32 v6, v1, 10, 10
  07e0: v_bfe_u32 v10, v1, 20, 10
  07e8: s_mov_b32 s9, 0x3bc9422c                             ; 0x3bc9422c=0.006141922f
  07f0: v_cvt_f32_u32_e32 v5, v5
  07f4: v_cvt_f32_u32_e32 v6, v6
  07f8: v_cvt_f32_u32_e32 v10, v10
  07fc: v_fma_f32 v5, 0x3b002008, v5, -1.0                   ; 0x3b002008=0.001955034f
  0808: v_fma_f32 v6, 0x3b002008, v6, -1.0                   ; 0x3b002008=0.001955034f
  0814: v_fma_f32 v10, v10, s9, 0xc0490fdb                   ; 0xc0490fdb=-3.141593f
  0820: v_sub_f32_e64 v7, 1.0, |v5|
  0828: v_cmp_le_f32_e32 vcc_lo, 0, v6
  082c: v_mul_legacy_f32_e32 v12, 0.15915494, v10
  0830: v_sub_f32_e64 v14, v7, |v6|
  0838: v_max_f32_e64 v8, -v14, -v14 clamp
  0840: v_cndmask_b32_e64 v9, v8, -v8, vcc_lo
  0848: v_cmp_le_f32_e32 vcc_lo, 0, v5
  084c: v_add_f32_e32 v6, v9, v6
  0850: v_cndmask_b32_e64 v8, v8, -v8, vcc_lo
  0858: v_add_f32_e32 v8, v8, v5
  085c: v_mul_legacy_f32_e32 v5, v6, v6
  0860: v_fmac_f32_e32 v5, v8, v8
  0864: v_fmac_f32_e32 v5, v14, v14
  0868: v_rsq_f32_e32 v9, v5
  086c: v_mul_legacy_f32_e32 v5, v9, v14
  0870: v_mul_legacy_f32_e32 v6, v6, v9
  0874: v_cmp_le_f32_e32 vcc_lo, 0, v5
  0878: v_cndmask_b32_e64 v11, -1.0, 1.0, vcc_lo
  0880: v_fma_f32 v7, v9, v14, v11
  0888: v_rcp_f32_e32 v13, v7
  088c: v_trunc_f32_e32 v7, v12
  0890: v_fma_f32 v10, v10, 0.15915494, -v7
  0898: v_mul_legacy_f32_e32 v7, v8, v9
  089c: v_mul_legacy_f32_e32 v8, v6, v13
  08a0: v_sin_f32_e32 v9, v10
  08a4: v_mul_legacy_f32_e32 v12, v11, v7
  08a8: v_mul_legacy_f32_e32 v13, v13, v7
  08ac: v_mul_legacy_f32_e32 v14, v8, v7
  08b0: v_fma_f32 v8, v8, v6, -v11
  08b8: v_cos_f32_e32 v15, v10
  08bc: v_fma_f32 v10, v13, v12, -1.0
  08c4: v_mul_legacy_f32_e32 v18, v11, v14
  08c8: v_mul_legacy_f32_e32 v13, v14, v9
  08cc: v_mul_legacy_f32_e32 v8, v8, v9
  08d0: v_mul_legacy_f32_e32 v14, v6, v9
  08d4: v_fma_f32 v28, v18, v15, -v8
  08dc: v_fma_f32 v9, v10, v15, -v13
  08e4: v_fma_f32 v8, v12, v15, -v14
L_08ec:
  08ec: s_andn2_b32 exec_lo, s8, exec_lo
  08f0: s_cbranch_execz 62                                   ; -> L_09ec
  08f4: v_bfe_u32 v5, v1, 16, 7
  08fc: v_cvt_f32_ubyte0_e32 v6, v1
  0900: v_bfe_u32 v7, v1, 23, 7
  0908: v_cvt_f32_ubyte1_e32 v8, v1
  090c: v_cvt_f32_ubyte0_e32 v5, v5
  0910: v_fma_f32 v6, 0x3c008081, v6, -1.0                   ; 0x3c008081=0.007843138f
  091c: v_cvt_f32_ubyte0_e32 v7, v7
  0920: v_fma_f32 v8, 0x3c008081, v8, -1.0                   ; 0x3c008081=0.007843138f
  092c: v_fma_f32 v5, 0x3c810204, v5, -1.0                   ; 0x3c810204=0.01574803f
  0938: v_sub_f32_e64 v9, 1.0, |v6|
  0940: v_fma_f32 v7, 0x3c810204, v7, -1.0                   ; 0x3c810204=0.01574803f
  094c: v_cmp_le_f32_e32 vcc_lo, 0, v8
  0950: v_sub_f32_e64 v10, 1.0, |v5|
  0958: v_sub_f32_e64 v9, v9, |v8|
  0960: v_sub_f32_e64 v11, v10, |v7|
  0968: v_max_f32_e64 v10, -v9, -v9 clamp
  0970: v_max_f32_e64 v12, -v11, -v11 clamp
  0978: v_cndmask_b32_e64 v13, v10, -v10, vcc_lo
  0980: v_cmp_le_f32_e32 vcc_lo, 0, v7
  0984: v_add_f32_e32 v19, v13, v8
  0988: v_cndmask_b32_e64 v14, v12, -v12, vcc_lo
  0990: v_cmp_le_f32_e32 vcc_lo, 0, v6
  0994: v_add_f32_e32 v13, v14, v7
  0998: v_cndmask_b32_e64 v15, v10, -v10, vcc_lo
  09a0: v_cmp_le_f32_e32 vcc_lo, 0, v5
  09a4: v_mul_legacy_f32_e32 v7, v19, v19
  09a8: v_add_f32_e32 v6, v15, v6
  09ac: v_cndmask_b32_e64 v12, v12, -v12, vcc_lo
  09b4: v_fmac_f32_e32 v7, v6, v6
  09b8: v_add_f32_e32 v15, v12, v5
  09bc: v_mul_legacy_f32_e32 v5, v13, v13
  09c0: v_fmac_f32_e32 v7, v9, v9
  09c4: v_fmac_f32_e32 v5, v15, v15
  09c8: v_rsq_f32_e32 v12, v7
  09cc: v_fmac_f32_e32 v5, v11, v11
  09d0: v_rsq_f32_e32 v14, v5
  09d4: v_mul_legacy_f32_e32 v7, v6, v12
  09d8: v_mul_legacy_f32_e32 v5, v12, v9
  09dc: v_mul_legacy_f32_e32 v6, v19, v12
  09e0: v_mul_legacy_f32_e32 v9, v15, v14
  09e4: v_mul_legacy_f32_e32 v28, v13, v14
  09e8: v_mul_legacy_f32_e32 v8, v14, v11
L_09ec:
  09ec: s_mov_b32 exec_lo, s8
  09f0: v_and_b32_e32 v1, 2.0, v1
  09f4: s_and_b32 s9, s11, 0xff
  09fc: s_lshr_b32 s8, s11, 8
  0a00: s_cmp_eq_u32 s9, 16
  0a04: s_cbranch_scc0 0x254                                 ; -> L_1358
  0a08: v_lshl_add_u32 v11, v0, 4, s8
  0a10: buffer_load_dwordx4 v[11:14], v11, s[16:19], 0 offen
  0a18: s_branch 0x25d                                       ; -> L_1390
L_0a1c:
  0a1c: v_mul_lo_u32 v11, s9, v0
  0a24: v_add_nc_u32_e32 v11, s8, v11
  0a28: buffer_load_dword v14, v11, s[16:19], 0 offen
  0a30: s_waitcnt vmcnt(0)
  0a34: v_bfe_u32 v11, v14, 0, 8
  0a3c: v_bfe_u32 v12, v14, 8, 8
  0a44: v_bfe_u32 v13, v14, 16, 8
  0a4c: v_lshrrev_b32_e32 v14, 24, v14
L_0a50:
  0a50: s_load_dwordx4 s[8:11], s[6:7], s28
  0a58: s_waitcnt vmcnt(0)
  0a5c: v_and_b32_e32 v11, 0xfff, v11
  0a64: v_and_b32_e32 v12, 0xfff, v12
  0a6c: s_load_dwordx4 s[4:7], s[4:5], 32
  0a74: s_buffer_load_dword s28, s[24:27], 16
  0a7c: s_buffer_load_dwordx2 s[22:23], s[24:27], 40
  0a84: v_add_nc_u32_e32 v11, s20, v11
  0a88: v_add_nc_u32_e32 v12, s20, v12
  0a8c: v_and_b32_e32 v13, 0xfff, v13
  0a94: v_and_b32_e32 v14, 0xfff, v14
  0a9c: v_add_nc_u32_e32 v13, s20, v13
  0aa0: v_add_nc_u32_e32 v14, s20, v14
  0aa4: s_waitcnt lgkmcnt(0)
  0aa8: buffer_load_format_x v16, v11, s[8:11], 0 idxen
  0ab0: buffer_load_format_x v15, v12, s[8:11], 0 idxen
  0ab8: buffer_load_format_x v13, v13, s[8:11], 0 idxen
  0ac0: buffer_load_format_x v11, v14, s[8:11], 0 idxen
  0ac8: v_nop
  0acc: s_and_b32 s8, s28, 0xff
  0ad4: v_mul_lo_u32 v12, s8, v0
  0adc: s_lshr_b32 s8, s28, 8
  0ae0: v_add_nc_u32_e32 v12, s8, v12
  0ae4: buffer_load_dword v12, v12, s[16:19], 0 offen
  0aec: s_waitcnt vmcnt(4)
  0af0: v_and_b32_e32 v27, 0xfff, v16
  0af8: v_add_nc_u32_e32 v14, s22, v27
  0afc: buffer_load_dwordx4 v[18:21], v14, s[4:7], 0 idxen
  0b04: buffer_load_dwordx4 v[31:34], v14, s[4:7], 0 idxen offset:16
  0b0c: buffer_load_dwordx4 v[35:38], v14, s[4:7], 0 idxen offset:32
  0b14: s_waitcnt vmcnt(3)
  0b18: v_cvt_f32_ubyte0_e32 v14, v12
  0b1c: v_cvt_f32_ubyte1_e32 v16, v12
  0b20: v_cvt_f32_ubyte2_e32 v17, v12
  0b24: v_cvt_f32_ubyte3_e32 v12, v12
  0b28: v_mul_legacy_f32_e32 v39, 0x3b808081, v14            ; 0x3b808081=0.003921569f
  0b30: v_add_f32_e32 v22, v16, v14
  0b34: v_mul_legacy_f32_e32 v16, 0x3b808081, v16            ; 0x3b808081=0.003921569f
  0b3c: v_mul_legacy_f32_e32 v23, 0x3b808081, v17            ; 0x3b808081=0.003921569f
  0b44: v_add_f32_e32 v22, v22, v17
  0b48: v_add_f32_e32 v22, v22, v12
  0b4c: v_mul_legacy_f32_e32 v12, 0x3b808081, v12            ; 0x3b808081=0.003921569f
  0b54: v_mul_legacy_f32_e32 v22, 0x3b808081, v22            ; 0x3b808081=0.003921569f
  0b5c: v_rcp_f32_e32 v22, v22
  0b60: v_mul_legacy_f32_e32 v17, v39, v22
  0b64: v_mul_legacy_f32_e32 v16, v16, v22
  0b68: v_mul_legacy_f32_e32 v24, v23, v22
  0b6c: v_mul_legacy_f32_e32 v12, v12, v22
  0b70: v_cmp_lg_f32_e32 vcc_lo, 0, v16
  0b74: s_waitcnt vmcnt(2)
  0b78: v_mul_legacy_f32_e32 v30, v18, v17
  0b7c: v_mul_legacy_f32_e32 v23, v19, v17
  0b80: v_mul_legacy_f32_e32 v19, v20, v17
  0b84: v_mul_legacy_f32_e32 v18, v21, v17
  0b88: s_waitcnt vmcnt(1)
  0b8c: v_mul_legacy_f32_e32 v14, v31, v17
  0b90: v_mul_legacy_f32_e32 v25, v32, v17
  0b94: v_mul_legacy_f32_e32 v21, v33, v17
  0b98: v_mul_legacy_f32_e32 v20, v34, v17
  0b9c: s_waitcnt vmcnt(0)
  0ba0: v_mul_legacy_f32_e32 v29, v35, v17
  0ba4: v_mul_legacy_f32_e32 v26, v36, v17
  0ba8: v_mul_legacy_f32_e32 v43, v37, v17
  0bac: v_mul_legacy_f32_e32 v22, v38, v17
  0bb0: s_and_saveexec_b32 s8, vcc_lo
  0bb4: s_cbranch_execz 79                                   ; -> L_0cf4
  0bb8: v_and_b32_e32 v31, 0xfff, v15
  0bc0: s_mov_b32 s9, exec_lo
  0bc4: v_add_nc_u32_e32 v39, s22, v31
  0bc8: buffer_load_dwordx4 v[44:47], v39, s[4:7], 0 idxen
  0bd0: buffer_load_dwordx4 v[33:36], v39, s[4:7], 0 idxen offset:16
  0bd8: buffer_load_dwordx4 v[39:42], v39, s[4:7], 0 idxen offset:32
  0be0: s_waitcnt vmcnt(2)
  0be4: v_fmac_f32_e32 v30, v44, v16
  0be8: v_fmac_f32_e32 v23, v45, v16
  0bec: v_fmac_f32_e32 v19, v46, v16
  0bf0: v_fmac_f32_e32 v18, v47, v16
  0bf4: s_waitcnt vmcnt(1)
  0bf8: v_fmac_f32_e32 v14, v33, v16
  0bfc: v_fmac_f32_e32 v25, v34, v16
  0c00: v_fmac_f32_e32 v21, v35, v16
  0c04: v_fmac_f32_e32 v20, v36, v16
  0c08: s_waitcnt vmcnt(0)
  0c0c: v_fmac_f32_e32 v29, v39, v16
  0c10: v_fmac_f32_e32 v26, v40, v16
  0c14: v_fmac_f32_e32 v43, v41, v16
  0c18: v_fmac_f32_e32 v22, v42, v16
  0c1c: v_cmpx_lg_f32_e32 0, v24
  0c20: s_cbranch_execz 52                                   ; -> L_0cf4
  0c24: v_and_b32_e32 v31, 0xfff, v13
  0c2c: s_mov_b32 s10, exec_lo
  0c30: v_add_nc_u32_e32 v39, s22, v31
  0c34: buffer_load_dwordx4 v[44:47], v39, s[4:7], 0 idxen
  0c3c: buffer_load_dwordx4 v[33:36], v39, s[4:7], 0 idxen offset:16
  0c44: buffer_load_dwordx4 v[39:42], v39, s[4:7], 0 idxen offset:32
  0c4c: s_waitcnt vmcnt(2)
  0c50: v_fmac_f32_e32 v30, v44, v24
  0c54: v_fmac_f32_e32 v23, v45, v24
  0c58: v_fmac_f32_e32 v19, v46, v24
  0c5c: v_fmac_f32_e32 v18, v47, v24
  0c60: s_waitcnt vmcnt(1)
  0c64: v_fmac_f32_e32 v14, v33, v24
  0c68: v_fmac_f32_e32 v25, v34, v24
  0c6c: v_fmac_f32_e32 v21, v35, v24
  0c70: v_fmac_f32_e32 v20, v36, v24
  0c74: s_waitcnt vmcnt(0)
  0c78: v_fmac_f32_e32 v29, v39, v24
  0c7c: v_fmac_f32_e32 v26, v40, v24
  0c80: v_fmac_f32_e32 v43, v41, v24
  0c84: v_fmac_f32_e32 v22, v42, v24
  0c88: v_cmpx_lg_f32_e32 0, v12
  0c8c: s_cbranch_execz 25                                   ; -> L_0cf4
  0c90: v_and_b32_e32 v31, 0xfff, v11
  0c98: v_add_nc_u32_e32 v39, s22, v31
  0c9c: s_nop 0
  0ca0: buffer_load_dwordx4 v[44:47], v39, s[4:7], 0 idxen
  0ca8: buffer_load_dwordx4 v[33:36], v39, s[4:7], 0 idxen offset:16
  0cb0: buffer_load_dwordx4 v[39:42], v39, s[4:7], 0 idxen offset:32
  0cb8: s_waitcnt vmcnt(2)
  0cbc: v_fmac_f32_e32 v30, v44, v12
  0cc0: v_fmac_f32_e32 v23, v45, v12
  0cc4: v_fmac_f32_e32 v19, v46, v12
  0cc8: v_fmac_f32_e32 v18, v47, v12
  0ccc: s_waitcnt vmcnt(1)
  0cd0: v_fmac_f32_e32 v14, v33, v12
  0cd4: v_fmac_f32_e32 v25, v34, v12
  0cd8: v_fmac_f32_e32 v21, v35, v12
  0cdc: v_fmac_f32_e32 v20, v36, v12
  0ce0: s_waitcnt vmcnt(0)
  0ce4: v_fmac_f32_e32 v29, v39, v12
  0ce8: v_fmac_f32_e32 v26, v40, v12
  0cec: v_fmac_f32_e32 v43, v41, v12
  0cf0: v_fmac_f32_e32 v22, v42, v12
L_0cf4:
  0cf4: s_mov_b32 exec_lo, s8
  0cf8: v_add_nc_u32_e32 v27, s23, v27
  0cfc: v_mul_legacy_f32_e32 v47, v14, v9
  0d00: v_mul_legacy_f32_e32 v45, v30, v4
  0d04: v_mul_legacy_f32_e32 v44, v30, v7
  0d08: v_mul_legacy_f32_e32 v30, v30, v9
  0d0c: buffer_load_dwordx4 v[31:34], v27, s[4:7], 0 idxen
  0d14: buffer_load_dwordx4 v[35:38], v27, s[4:7], 0 idxen offset:16
  0d1c: buffer_load_dwordx4 v[39:42], v27, s[4:7], 0 idxen offset:32
  0d24: v_mul_legacy_f32_e32 v27, v14, v7
  0d28: v_fmac_f32_e32 v47, v25, v28
  0d2c: v_mul_legacy_f32_e32 v7, v29, v7
  0d30: v_mul_legacy_f32_e32 v10, v29, v9
  0d34: v_fmac_f32_e32 v44, v23, v6
  0d38: v_fmac_f32_e32 v27, v25, v6
  0d3c: v_fmac_f32_e32 v30, v23, v28
  0d40: v_fmac_f32_e32 v47, v21, v8
  0d44: v_fmac_f32_e32 v7, v26, v6
  0d48: v_fmac_f32_e32 v10, v26, v28
  0d4c: v_fmac_f32_e32 v27, v21, v5
  0d50: v_fmac_f32_e32 v44, v19, v5
  0d54: v_fmac_f32_e32 v30, v19, v8
  0d58: v_mul_legacy_f32_e32 v9, v47, v47
  0d5c: v_mul_legacy_f32_e32 v46, v14, v4
  0d60: v_mul_legacy_f32_e32 v6, v27, v27
  0d64: v_fmac_f32_e32 v10, v43, v8
  0d68: v_fmac_f32_e32 v7, v43, v5
  0d6c: v_fmac_f32_e32 v9, v30, v30
  0d70: v_mul_legacy_f32_e32 v8, v29, v4
  0d74: v_fmac_f32_e32 v6, v44, v44
  0d78: v_fmac_f32_e32 v46, v25, v3
  0d7c: v_fmac_f32_e32 v45, v23, v3
  0d80: v_fmac_f32_e32 v9, v10, v10
  0d84: v_fmac_f32_e32 v8, v26, v3
  0d88: v_fmac_f32_e32 v6, v7, v7
  0d8c: v_fmac_f32_e32 v46, v21, v2
  0d90: v_fmac_f32_e32 v45, v19, v2
  0d94: v_rsq_f32_e32 v21, v9
  0d98: v_fmac_f32_e32 v8, v43, v2
  0d9c: v_add_f32_e32 v19, v46, v20
  0da0: v_add_f32_e32 v18, v45, v18
  0da4: v_rsq_f32_e32 v6, v6
  0da8: v_add_f32_e32 v20, v8, v22
  0dac: v_mul_legacy_f32_e32 v28, v21, v47
  0db0: v_mul_legacy_f32_e32 v10, v21, v10
  0db4: v_mul_legacy_f32_e32 v8, v6, v27
  0db8: v_mul_legacy_f32_e32 v5, v6, v44
  0dbc: v_mul_legacy_f32_e32 v9, v6, v7
  0dc0: v_mul_legacy_f32_e32 v6, v21, v30
  0dc4: s_waitcnt vmcnt(2)
  0dc8: v_mul_legacy_f32_e32 v47, v31, v17
  0dcc: v_mul_legacy_f32_e32 v22, v32, v17
  0dd0: v_mul_legacy_f32_e32 v23, v33, v17
  0dd4: v_mul_legacy_f32_e32 v46, v34, v17
  0dd8: s_waitcnt vmcnt(1)
  0ddc: v_mul_legacy_f32_e32 v25, v35, v17
  0de0: v_mul_legacy_f32_e32 v26, v36, v17
  0de4: v_mul_legacy_f32_e32 v27, v37, v17
  0de8: v_mul_legacy_f32_e32 v45, v38, v17
  0dec: s_waitcnt vmcnt(0)
  0df0: v_mul_legacy_f32_e32 v29, v39, v17
  0df4: v_mul_legacy_f32_e32 v30, v40, v17
  0df8: v_mul_legacy_f32_e32 v31, v41, v17
  0dfc: v_mul_legacy_f32_e32 v17, v42, v17
  0e00: s_and_saveexec_b32 s8, vcc_lo
  0e04: s_cbranch_execz 79                                   ; -> L_0f44
  0e08: v_and_b32_e32 v15, 0xfff, v15
  0e10: s_mov_b32 s9, exec_lo
  0e14: v_add_nc_u32_e32 v15, s23, v15
  0e18: buffer_load_dwordx4 v[32:35], v15, s[4:7], 0 idxen
  0e20: buffer_load_dwordx4 v[36:39], v15, s[4:7], 0 idxen offset:16
  0e28: buffer_load_dwordx4 v[40:43], v15, s[4:7], 0 idxen offset:32
  0e30: s_waitcnt vmcnt(2)
  0e34: v_fmac_f32_e32 v47, v32, v16
  0e38: v_fmac_f32_e32 v22, v33, v16
  0e3c: v_fmac_f32_e32 v23, v34, v16
  0e40: v_fmac_f32_e32 v46, v35, v16
  0e44: s_waitcnt vmcnt(1)
  0e48: v_fmac_f32_e32 v25, v36, v16
  0e4c: v_fmac_f32_e32 v26, v37, v16
  0e50: v_fmac_f32_e32 v27, v38, v16
  0e54: v_fmac_f32_e32 v45, v39, v16
  0e58: s_waitcnt vmcnt(0)
  0e5c: v_fmac_f32_e32 v29, v40, v16
  0e60: v_fmac_f32_e32 v30, v41, v16
  0e64: v_fmac_f32_e32 v31, v42, v16
  0e68: v_fmac_f32_e32 v17, v43, v16
  0e6c: v_cmpx_lg_f32_e32 0, v24
  0e70: s_cbranch_execz 52                                   ; -> L_0f44
  0e74: v_and_b32_e32 v13, 0xfff, v13
  0e7c: s_mov_b32 s10, exec_lo
  0e80: v_add_nc_u32_e32 v13, s23, v13
  0e84: buffer_load_dwordx4 v[32:35], v13, s[4:7], 0 idxen
  0e8c: buffer_load_dwordx4 v[36:39], v13, s[4:7], 0 idxen offset:16
  0e94: buffer_load_dwordx4 v[40:43], v13, s[4:7], 0 idxen offset:32
  0e9c: s_waitcnt vmcnt(2)
  0ea0: v_fmac_f32_e32 v47, v32, v24
  0ea4: v_fmac_f32_e32 v22, v33, v24
  0ea8: v_fmac_f32_e32 v23, v34, v24
  0eac: v_fmac_f32_e32 v46, v35, v24
  0eb0: s_waitcnt vmcnt(1)
  0eb4: v_fmac_f32_e32 v25, v36, v24
  0eb8: v_fmac_f32_e32 v26, v37, v24
  0ebc: v_fmac_f32_e32 v27, v38, v24
  0ec0: v_fmac_f32_e32 v45, v39, v24
  0ec4: s_waitcnt vmcnt(0)
  0ec8: v_fmac_f32_e32 v29, v40, v24
  0ecc: v_fmac_f32_e32 v30, v41, v24
  0ed0: v_fmac_f32_e32 v31, v42, v24
  0ed4: v_fmac_f32_e32 v17, v43, v24
  0ed8: v_cmpx_lg_f32_e32 0, v12
  0edc: s_cbranch_execz 25                                   ; -> L_0f44
  0ee0: v_and_b32_e32 v11, 0xfff, v11
  0ee8: v_add_nc_u32_e32 v11, s23, v11
  0eec: s_nop 0
  0ef0: buffer_load_dwordx4 v[13:16], v11, s[4:7], 0 idxen
  0ef8: buffer_load_dwordx4 v[32:35], v11, s[4:7], 0 idxen offset:16
  0f00: buffer_load_dwordx4 v[36:39], v11, s[4:7], 0 idxen offset:32
  0f08: s_waitcnt vmcnt(2)
  0f0c: v_fmac_f32_e32 v47, v13, v12
  0f10: v_fmac_f32_e32 v22, v14, v12
  0f14: v_fmac_f32_e32 v23, v15, v12
  0f18: v_fmac_f32_e32 v46, v16, v12
  0f1c: s_waitcnt vmcnt(1)
  0f20: v_fmac_f32_e32 v25, v32, v12
  0f24: v_fmac_f32_e32 v26, v33, v12
  0f28: v_fmac_f32_e32 v27, v34, v12
  0f2c: v_fmac_f32_e32 v45, v35, v12
  0f30: s_waitcnt vmcnt(0)
  0f34: v_fmac_f32_e32 v29, v36, v12
  0f38: v_fmac_f32_e32 v30, v37, v12
  0f3c: v_fmac_f32_e32 v31, v38, v12
  0f40: v_fmac_f32_e32 v17, v39, v12
L_0f44:
  0f44: s_mov_b32 exec_lo, s8
  0f48: v_mul_legacy_f32_e32 v13, v47, v4
  0f4c: v_mul_legacy_f32_e32 v12, v25, v4
  0f50: v_mul_legacy_f32_e32 v4, v29, v4
  0f54: s_cmp_eq_u32 s41, 0
  0f58: v_fmac_f32_e32 v13, v22, v3
  0f5c: v_fmac_f32_e32 v12, v26, v3
  0f60: v_fmac_f32_e32 v4, v30, v3
  0f64: s_cselect_b32 s4, exec_lo, 0
  0f68: s_and_b32 vcc_lo, exec_lo, s36
  0f6c: v_fmac_f32_e32 v13, v23, v2
  0f70: v_fmac_f32_e32 v12, v27, v2
  0f74: v_fmac_f32_e32 v4, v31, v2
  0f78: v_mul_lo_u32 v2, s40, v0
  0f80: v_add_f32_e32 v11, v13, v46
  0f84: v_add_f32_e32 v12, v12, v45
  0f88: v_add_f32_e32 v13, v4, v17
  0f8c: v_add3_u32 v17, v2, s39, 32
  0f94: s_cbranch_vccz 5                                     ; -> L_0fac
  0f98: s_and_b32 vcc_lo, exec_lo, s4
  0f9c: s_cbranch_vccnz 0x427                                ; -> L_203c
  0fa0: buffer_store_dwordx3 v[18:20], v17, s[0:3], 0 offen
  0fa8: s_branch 0x475                                       ; -> L_2180
L_0fac:
  0fac: v_add_f32_e32 v3, 0x40400000, v18                    ; 0x40400000=3f
  0fb4: v_add_f32_e32 v4, 0x40400000, v19                    ; 0x40400000=3f
  0fbc: v_add_f32_e32 v14, 0x40400000, v20                   ; 0x40400000=3f
  0fc4: s_and_b32 vcc_lo, exec_lo, s35
  0fc8: s_cbranch_vccz 0x270                                 ; -> L_198c
  0fcc: v_mul_legacy_f32_e64 v3, 0x3e2aaaab, v3 clamp        ; 0x3e2aaaab=0.1666667f
  0fd8: v_mul_legacy_f32_e64 v14, 0x3e2aaaab, v14 clamp      ; 0x3e2aaaab=0.1666667f
  0fe4: v_mul_legacy_f32_e64 v4, 0x3e2aaaab, v4 clamp        ; 0x3e2aaaab=0.1666667f
  0ff0: s_and_b32 vcc_lo, exec_lo, s4
  0ff4: v_fma_f32 v3, 0x447fc000, v3, 0.5                    ; 0x447fc000=1023f
  1000: v_fma_f32 v14, 0x447fc000, v14, 0.5                  ; 0x447fc000=1023f
  100c: v_fma_f32 v4, 0x447fc000, v4, 0.5                    ; 0x447fc000=1023f
  1018: v_cvt_u32_f32_e32 v3, v3
  101c: v_cvt_u32_f32_e32 v14, v14
  1020: v_cvt_u32_f32_e32 v4, v4
  1024: v_lshlrev_b32_e32 v14, 20, v14
  1028: v_lshl_or_b32 v3, v4, 10, v3
  1030: v_or3_b32 v3, v3, v14, 0x80000000                    ; 0x80000000=-0f
  103c: s_cbranch_vccnz 0x44a                                ; -> L_2168
  1040: buffer_store_dword v3, v17, s[0:3], 0 offen
  1048: s_branch 0x44d                                       ; -> L_2180
L_104c:
  104c: s_buffer_load_dwordx4 s[8:11], s[24:27], null
  1054: s_waitcnt lgkmcnt(0)
  1058: s_and_b32 s10, s8, 0xff
  1060: s_lshr_b32 s8, s8, 8
  1064: v_mul_lo_u32 v4, s10, v0
  106c: s_cmp_lg_u32 s31, 0
  1070: v_add_nc_u32_e32 v4, s8, v4
  1074: buffer_load_dwordx2 v[4:5], v4, s[16:19], 0 offen
  107c: s_waitcnt vmcnt(0)
  1080: v_lshlrev_b32_e32 v6, 8, v5
  1084: v_lshrrev_b32_e32 v7, 8, v4
  1088: v_cvt_f32_u32_sdwa v11, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1090: v_perm_b32 v4, v6, v4, 0xc060500
  109c: v_cvt_f32_u32_e32 v7, v7
  10a0: v_cvt_f32_u32_e32 v4, v4
  10a4: v_fmac_f32_e32 v2, s32, v7
  10a8: v_fmac_f32_e32 v3, s33, v4
  10ac: v_fma_f32 v4, s34, v11, v1
  10b4: s_cbranch_scc0 9                                     ; -> L_10dc
  10b8: s_cmp_eq_u32 s31, 1
  10bc: s_cselect_b32 s8, exec_lo, 0
  10c0: v_cndmask_b32_e64 v1, v2, v3, s8
  10c8: v_cndmask_b32_e64 v3, v3, v4, s8
  10d0: v_cndmask_b32_e64 v2, v4, v2, s8
  10d8: v_mov_b32_e32 v4, v1
L_10dc:
  10dc: s_lshr_b32 s8, s9, 8
  10e0: s_and_b32 s9, s9, 0xff
  10e8: v_mul_lo_u32 v1, s9, v0
  10f0: v_add_nc_u32_e32 v1, s8, v1
  10f4: s_mov_b32 s8, exec_lo
  10f8: buffer_load_dword v1, v1, s[16:19], 0 offen
  1100: s_waitcnt vmcnt(0)
  1104: v_cmpx_gt_i32_e32 0, v1
  1108: s_cbranch_execz 71                                   ; -> L_1228
  110c: v_and_b32_e32 v5, 0x3ff, v1
  1114: v_bfe_u32 v6, v1, 10, 10
  111c: v_bfe_u32 v10, v1, 20, 10
  1124: s_mov_b32 s9, 0x3bc9422c                             ; 0x3bc9422c=0.006141922f
  112c: v_cvt_f32_u32_e32 v5, v5
  1130: v_cvt_f32_u32_e32 v6, v6
  1134: v_cvt_f32_u32_e32 v10, v10
  1138: v_fma_f32 v5, 0x3b002008, v5, -1.0                   ; 0x3b002008=0.001955034f
  1144: v_fma_f32 v6, 0x3b002008, v6, -1.0                   ; 0x3b002008=0.001955034f
  1150: v_fma_f32 v10, v10, s9, 0xc0490fdb                   ; 0xc0490fdb=-3.141593f
  115c: v_sub_f32_e64 v7, 1.0, |v5|
  1164: v_cmp_le_f32_e32 vcc_lo, 0, v6
  1168: v_mul_legacy_f32_e32 v12, 0.15915494, v10
  116c: v_sub_f32_e64 v14, v7, |v6|
  1174: v_max_f32_e64 v8, -v14, -v14 clamp
  117c: v_cndmask_b32_e64 v9, v8, -v8, vcc_lo
  1184: v_cmp_le_f32_e32 vcc_lo, 0, v5
  1188: v_add_f32_e32 v6, v9, v6
  118c: v_cndmask_b32_e64 v8, v8, -v8, vcc_lo
  1194: v_add_f32_e32 v8, v8, v5
  1198: v_mul_legacy_f32_e32 v5, v6, v6
  119c: v_fmac_f32_e32 v5, v8, v8
  11a0: v_fmac_f32_e32 v5, v14, v14
  11a4: v_rsq_f32_e32 v9, v5
  11a8: v_mul_legacy_f32_e32 v5, v9, v14
  11ac: v_mul_legacy_f32_e32 v6, v6, v9
  11b0: v_cmp_le_f32_e32 vcc_lo, 0, v5
  11b4: v_cndmask_b32_e64 v11, -1.0, 1.0, vcc_lo
  11bc: v_fma_f32 v7, v9, v14, v11
  11c4: v_rcp_f32_e32 v13, v7
  11c8: v_trunc_f32_e32 v7, v12
  11cc: v_fma_f32 v10, v10, 0.15915494, -v7
  11d4: v_mul_legacy_f32_e32 v7, v8, v9
  11d8: v_mul_legacy_f32_e32 v8, v6, v13
  11dc: v_sin_f32_e32 v9, v10
  11e0: v_mul_legacy_f32_e32 v12, v11, v7
  11e4: v_mul_legacy_f32_e32 v13, v13, v7
  11e8: v_mul_legacy_f32_e32 v14, v8, v7
  11ec: v_fma_f32 v8, v8, v6, -v11
  11f4: v_cos_f32_e32 v15, v10
  11f8: v_fma_f32 v10, v13, v12, -1.0
  1200: v_mul_legacy_f32_e32 v18, v11, v14
  1204: v_mul_legacy_f32_e32 v13, v14, v9
  1208: v_mul_legacy_f32_e32 v8, v8, v9
  120c: v_mul_legacy_f32_e32 v14, v6, v9
  1210: v_fma_f32 v28, v18, v15, -v8
  1218: v_fma_f32 v9, v10, v15, -v13
  1220: v_fma_f32 v8, v12, v15, -v14
L_1228:
  1228: s_andn2_b32 exec_lo, s8, exec_lo
  122c: s_cbranch_execz 62                                   ; -> L_1328
  1230: v_bfe_u32 v5, v1, 16, 7
  1238: v_cvt_f32_ubyte0_e32 v6, v1
  123c: v_bfe_u32 v7, v1, 23, 7
  1244: v_cvt_f32_ubyte1_e32 v8, v1
  1248: v_cvt_f32_ubyte0_e32 v5, v5
  124c: v_fma_f32 v6, 0x3c008081, v6, -1.0                   ; 0x3c008081=0.007843138f
  1258: v_cvt_f32_ubyte0_e32 v7, v7
  125c: v_fma_f32 v8, 0x3c008081, v8, -1.0                   ; 0x3c008081=0.007843138f
  1268: v_fma_f32 v5, 0x3c810204, v5, -1.0                   ; 0x3c810204=0.01574803f
  1274: v_sub_f32_e64 v9, 1.0, |v6|
  127c: v_fma_f32 v7, 0x3c810204, v7, -1.0                   ; 0x3c810204=0.01574803f
  1288: v_cmp_le_f32_e32 vcc_lo, 0, v8
  128c: v_sub_f32_e64 v10, 1.0, |v5|
  1294: v_sub_f32_e64 v9, v9, |v8|
  129c: v_sub_f32_e64 v11, v10, |v7|
  12a4: v_max_f32_e64 v10, -v9, -v9 clamp
  12ac: v_max_f32_e64 v12, -v11, -v11 clamp
  12b4: v_cndmask_b32_e64 v13, v10, -v10, vcc_lo
  12bc: v_cmp_le_f32_e32 vcc_lo, 0, v7
  12c0: v_add_f32_e32 v19, v13, v8
  12c4: v_cndmask_b32_e64 v14, v12, -v12, vcc_lo
  12cc: v_cmp_le_f32_e32 vcc_lo, 0, v6
  12d0: v_add_f32_e32 v13, v14, v7
  12d4: v_cndmask_b32_e64 v15, v10, -v10, vcc_lo
  12dc: v_cmp_le_f32_e32 vcc_lo, 0, v5
  12e0: v_mul_legacy_f32_e32 v7, v19, v19
  12e4: v_add_f32_e32 v6, v15, v6
  12e8: v_cndmask_b32_e64 v12, v12, -v12, vcc_lo
  12f0: v_fmac_f32_e32 v7, v6, v6
  12f4: v_add_f32_e32 v15, v12, v5
  12f8: v_mul_legacy_f32_e32 v5, v13, v13
  12fc: v_fmac_f32_e32 v7, v9, v9
  1300: v_fmac_f32_e32 v5, v15, v15
  1304: v_rsq_f32_e32 v12, v7
  1308: v_fmac_f32_e32 v5, v11, v11
  130c: v_rsq_f32_e32 v14, v5
  1310: v_mul_legacy_f32_e32 v7, v6, v12
  1314: v_mul_legacy_f32_e32 v5, v12, v9
  1318: v_mul_legacy_f32_e32 v6, v19, v12
  131c: v_mul_legacy_f32_e32 v9, v15, v14
  1320: v_mul_legacy_f32_e32 v28, v13, v14
  1324: v_mul_legacy_f32_e32 v8, v14, v11
L_1328:
  1328: s_mov_b32 exec_lo, s8
  132c: v_and_b32_e32 v1, 2.0, v1
  1330: s_and_b32 s9, s11, 0xff
  1338: s_lshr_b32 s8, s11, 8
  133c: s_cmp_eq_u32 s9, 16
  1340: s_cbranch_scc0 0x1b1                                 ; -> L_1a08
  1344: v_lshl_add_u32 v11, v0, 4, s8
  134c: buffer_load_dwordx4 v[11:14], v11, s[16:19], 0 offen
  1354: s_branch 0x1ba                                       ; -> L_1a40
L_1358:
  1358: v_mul_lo_u32 v11, s9, v0
  1360: v_add_nc_u32_e32 v11, s8, v11
  1364: buffer_load_dword v14, v11, s[16:19], 0 offen
  136c: s_waitcnt vmcnt(0)
  1370: v_bfe_u32 v11, v14, 0, 8
  1378: v_bfe_u32 v12, v14, 8, 8
  1380: v_bfe_u32 v13, v14, 16, 8
  1388: v_lshrrev_b32_e32 v14, 24, v14
  138c: s_nop 0
L_1390:
  1390: s_load_dwordx4 s[8:11], s[6:7], s28
  1398: s_waitcnt vmcnt(0)
  139c: v_and_b32_e32 v11, 0xfff, v11
  13a4: v_and_b32_e32 v12, 0xfff, v12
  13ac: s_load_dwordx4 s[4:7], s[4:5], 32
  13b4: s_buffer_load_dword s28, s[24:27], 16
  13bc: s_buffer_load_dwordx2 s[22:23], s[24:27], 40
  13c4: v_add_nc_u32_e32 v11, s20, v11
  13c8: v_add_nc_u32_e32 v12, s20, v12
  13cc: v_and_b32_e32 v13, 0xfff, v13
  13d4: v_and_b32_e32 v14, 0xfff, v14
  13dc: v_add_nc_u32_e32 v13, s20, v13
  13e0: v_add_nc_u32_e32 v14, s20, v14
  13e4: s_waitcnt lgkmcnt(0)
  13e8: buffer_load_format_x v16, v11, s[8:11], 0 idxen
  13f0: buffer_load_format_x v15, v12, s[8:11], 0 idxen
  13f8: buffer_load_format_x v13, v13, s[8:11], 0 idxen
  1400: buffer_load_format_x v11, v14, s[8:11], 0 idxen
  1408: v_nop
  140c: s_and_b32 s8, s28, 0xff
  1414: v_mul_lo_u32 v12, s8, v0
  141c: s_lshr_b32 s8, s28, 8
  1420: v_add_nc_u32_e32 v12, s8, v12
  1424: buffer_load_dword v12, v12, s[16:19], 0 offen
  142c: s_waitcnt vmcnt(4)
  1430: v_and_b32_e32 v27, 0xfff, v16
  1438: v_add_nc_u32_e32 v14, s22, v27
  143c: buffer_load_dwordx4 v[18:21], v14, s[4:7], 0 idxen
  1444: buffer_load_dwordx4 v[31:34], v14, s[4:7], 0 idxen offset:16
  144c: buffer_load_dwordx4 v[35:38], v14, s[4:7], 0 idxen offset:32
  1454: s_waitcnt vmcnt(3)
  1458: v_cvt_f32_ubyte0_e32 v14, v12
  145c: v_cvt_f32_ubyte1_e32 v16, v12
  1460: v_cvt_f32_ubyte2_e32 v17, v12
  1464: v_cvt_f32_ubyte3_e32 v12, v12
  1468: v_mul_legacy_f32_e32 v39, 0x3b808081, v14            ; 0x3b808081=0.003921569f
  1470: v_add_f32_e32 v22, v16, v14
  1474: v_mul_legacy_f32_e32 v16, 0x3b808081, v16            ; 0x3b808081=0.003921569f
  147c: v_mul_legacy_f32_e32 v23, 0x3b808081, v17            ; 0x3b808081=0.003921569f
  1484: v_add_f32_e32 v22, v22, v17
  1488: v_add_f32_e32 v22, v22, v12
  148c: v_mul_legacy_f32_e32 v12, 0x3b808081, v12            ; 0x3b808081=0.003921569f
  1494: v_mul_legacy_f32_e32 v22, 0x3b808081, v22            ; 0x3b808081=0.003921569f
  149c: v_rcp_f32_e32 v22, v22
  14a0: v_mul_legacy_f32_e32 v17, v39, v22
  14a4: v_mul_legacy_f32_e32 v16, v16, v22
  14a8: v_mul_legacy_f32_e32 v24, v23, v22
  14ac: v_mul_legacy_f32_e32 v12, v12, v22
  14b0: v_cmp_lg_f32_e32 vcc_lo, 0, v16
  14b4: s_waitcnt vmcnt(2)
  14b8: v_mul_legacy_f32_e32 v30, v18, v17
  14bc: v_mul_legacy_f32_e32 v23, v19, v17
  14c0: v_mul_legacy_f32_e32 v19, v20, v17
  14c4: v_mul_legacy_f32_e32 v18, v21, v17
  14c8: s_waitcnt vmcnt(1)
  14cc: v_mul_legacy_f32_e32 v14, v31, v17
  14d0: v_mul_legacy_f32_e32 v25, v32, v17
  14d4: v_mul_legacy_f32_e32 v21, v33, v17
  14d8: v_mul_legacy_f32_e32 v20, v34, v17
  14dc: s_waitcnt vmcnt(0)
  14e0: v_mul_legacy_f32_e32 v29, v35, v17
  14e4: v_mul_legacy_f32_e32 v26, v36, v17
  14e8: v_mul_legacy_f32_e32 v43, v37, v17
  14ec: v_mul_legacy_f32_e32 v22, v38, v17
  14f0: s_and_saveexec_b32 s8, vcc_lo
  14f4: s_cbranch_execz 79                                   ; -> L_1634
  14f8: v_and_b32_e32 v31, 0xfff, v15
  1500: s_mov_b32 s9, exec_lo
  1504: v_add_nc_u32_e32 v39, s22, v31
  1508: buffer_load_dwordx4 v[44:47], v39, s[4:7], 0 idxen
  1510: buffer_load_dwordx4 v[33:36], v39, s[4:7], 0 idxen offset:16
  1518: buffer_load_dwordx4 v[39:42], v39, s[4:7], 0 idxen offset:32
  1520: s_waitcnt vmcnt(2)
  1524: v_fmac_f32_e32 v30, v44, v16
  1528: v_fmac_f32_e32 v23, v45, v16
  152c: v_fmac_f32_e32 v19, v46, v16
  1530: v_fmac_f32_e32 v18, v47, v16
  1534: s_waitcnt vmcnt(1)
  1538: v_fmac_f32_e32 v14, v33, v16
  153c: v_fmac_f32_e32 v25, v34, v16
  1540: v_fmac_f32_e32 v21, v35, v16
  1544: v_fmac_f32_e32 v20, v36, v16
  1548: s_waitcnt vmcnt(0)
  154c: v_fmac_f32_e32 v29, v39, v16
  1550: v_fmac_f32_e32 v26, v40, v16
  1554: v_fmac_f32_e32 v43, v41, v16
  1558: v_fmac_f32_e32 v22, v42, v16
  155c: v_cmpx_lg_f32_e32 0, v24
  1560: s_cbranch_execz 52                                   ; -> L_1634
  1564: v_and_b32_e32 v31, 0xfff, v13
  156c: s_mov_b32 s10, exec_lo
  1570: v_add_nc_u32_e32 v39, s22, v31
  1574: buffer_load_dwordx4 v[44:47], v39, s[4:7], 0 idxen
  157c: buffer_load_dwordx4 v[33:36], v39, s[4:7], 0 idxen offset:16
  1584: buffer_load_dwordx4 v[39:42], v39, s[4:7], 0 idxen offset:32
  158c: s_waitcnt vmcnt(2)
  1590: v_fmac_f32_e32 v30, v44, v24
  1594: v_fmac_f32_e32 v23, v45, v24
  1598: v_fmac_f32_e32 v19, v46, v24
  159c: v_fmac_f32_e32 v18, v47, v24
  15a0: s_waitcnt vmcnt(1)
  15a4: v_fmac_f32_e32 v14, v33, v24
  15a8: v_fmac_f32_e32 v25, v34, v24
  15ac: v_fmac_f32_e32 v21, v35, v24
  15b0: v_fmac_f32_e32 v20, v36, v24
  15b4: s_waitcnt vmcnt(0)
  15b8: v_fmac_f32_e32 v29, v39, v24
  15bc: v_fmac_f32_e32 v26, v40, v24
  15c0: v_fmac_f32_e32 v43, v41, v24
  15c4: v_fmac_f32_e32 v22, v42, v24
  15c8: v_cmpx_lg_f32_e32 0, v12
  15cc: s_cbranch_execz 25                                   ; -> L_1634
  15d0: v_and_b32_e32 v31, 0xfff, v11
  15d8: v_add_nc_u32_e32 v39, s22, v31
  15dc: s_nop 0
  15e0: buffer_load_dwordx4 v[44:47], v39, s[4:7], 0 idxen
  15e8: buffer_load_dwordx4 v[33:36], v39, s[4:7], 0 idxen offset:16
  15f0: buffer_load_dwordx4 v[39:42], v39, s[4:7], 0 idxen offset:32
  15f8: s_waitcnt vmcnt(2)
  15fc: v_fmac_f32_e32 v30, v44, v12
  1600: v_fmac_f32_e32 v23, v45, v12
  1604: v_fmac_f32_e32 v19, v46, v12
  1608: v_fmac_f32_e32 v18, v47, v12
  160c: s_waitcnt vmcnt(1)
  1610: v_fmac_f32_e32 v14, v33, v12
  1614: v_fmac_f32_e32 v25, v34, v12
  1618: v_fmac_f32_e32 v21, v35, v12
  161c: v_fmac_f32_e32 v20, v36, v12
  1620: s_waitcnt vmcnt(0)
  1624: v_fmac_f32_e32 v29, v39, v12
  1628: v_fmac_f32_e32 v26, v40, v12
  162c: v_fmac_f32_e32 v43, v41, v12
  1630: v_fmac_f32_e32 v22, v42, v12
L_1634:
  1634: s_mov_b32 exec_lo, s8
  1638: v_add_nc_u32_e32 v27, s23, v27
  163c: v_mul_legacy_f32_e32 v47, v14, v9
  1640: v_mul_legacy_f32_e32 v45, v30, v4
  1644: v_mul_legacy_f32_e32 v44, v30, v7
  1648: v_mul_legacy_f32_e32 v30, v30, v9
  164c: buffer_load_dwordx4 v[31:34], v27, s[4:7], 0 idxen
  1654: buffer_load_dwordx4 v[35:38], v27, s[4:7], 0 idxen offset:16
  165c: buffer_load_dwordx4 v[39:42], v27, s[4:7], 0 idxen offset:32
  1664: v_mul_legacy_f32_e32 v27, v14, v7
  1668: v_fmac_f32_e32 v47, v25, v28
  166c: v_mul_legacy_f32_e32 v7, v29, v7
  1670: v_mul_legacy_f32_e32 v10, v29, v9
  1674: v_fmac_f32_e32 v44, v23, v6
  1678: v_fmac_f32_e32 v27, v25, v6
  167c: v_fmac_f32_e32 v30, v23, v28
  1680: v_fmac_f32_e32 v47, v21, v8
  1684: v_fmac_f32_e32 v7, v26, v6
  1688: v_fmac_f32_e32 v10, v26, v28
  168c: v_fmac_f32_e32 v27, v21, v5
  1690: v_fmac_f32_e32 v44, v19, v5
  1694: v_fmac_f32_e32 v30, v19, v8
  1698: v_mul_legacy_f32_e32 v9, v47, v47
  169c: v_mul_legacy_f32_e32 v46, v14, v4
  16a0: v_mul_legacy_f32_e32 v6, v27, v27
  16a4: v_fmac_f32_e32 v10, v43, v8
  16a8: v_fmac_f32_e32 v7, v43, v5
  16ac: v_fmac_f32_e32 v9, v30, v30
  16b0: v_mul_legacy_f32_e32 v8, v29, v4
  16b4: v_fmac_f32_e32 v6, v44, v44
  16b8: v_fmac_f32_e32 v46, v25, v3
  16bc: v_fmac_f32_e32 v45, v23, v3
  16c0: v_fmac_f32_e32 v9, v10, v10
  16c4: v_fmac_f32_e32 v8, v26, v3
  16c8: v_fmac_f32_e32 v6, v7, v7
  16cc: v_fmac_f32_e32 v46, v21, v2
  16d0: v_fmac_f32_e32 v45, v19, v2
  16d4: v_rsq_f32_e32 v21, v9
  16d8: v_fmac_f32_e32 v8, v43, v2
  16dc: v_add_f32_e32 v19, v46, v20
  16e0: v_add_f32_e32 v18, v45, v18
  16e4: v_rsq_f32_e32 v6, v6
  16e8: v_add_f32_e32 v20, v8, v22
  16ec: v_mul_legacy_f32_e32 v28, v21, v47
  16f0: v_mul_legacy_f32_e32 v10, v21, v10
  16f4: v_mul_legacy_f32_e32 v8, v6, v27
  16f8: v_mul_legacy_f32_e32 v5, v6, v44
  16fc: v_mul_legacy_f32_e32 v9, v6, v7
  1700: v_mul_legacy_f32_e32 v6, v21, v30
  1704: s_waitcnt vmcnt(2)
  1708: v_mul_legacy_f32_e32 v47, v31, v17
  170c: v_mul_legacy_f32_e32 v22, v32, v17
  1710: v_mul_legacy_f32_e32 v23, v33, v17
  1714: v_mul_legacy_f32_e32 v46, v34, v17
  1718: s_waitcnt vmcnt(1)
  171c: v_mul_legacy_f32_e32 v25, v35, v17
  1720: v_mul_legacy_f32_e32 v26, v36, v17
  1724: v_mul_legacy_f32_e32 v27, v37, v17
  1728: v_mul_legacy_f32_e32 v45, v38, v17
  172c: s_waitcnt vmcnt(0)
  1730: v_mul_legacy_f32_e32 v29, v39, v17
  1734: v_mul_legacy_f32_e32 v30, v40, v17
  1738: v_mul_legacy_f32_e32 v31, v41, v17
  173c: v_mul_legacy_f32_e32 v17, v42, v17
  1740: s_and_saveexec_b32 s8, vcc_lo
  1744: s_cbranch_execz 79                                   ; -> L_1884
  1748: v_and_b32_e32 v15, 0xfff, v15
  1750: s_mov_b32 s9, exec_lo
  1754: v_add_nc_u32_e32 v15, s23, v15
  1758: buffer_load_dwordx4 v[32:35], v15, s[4:7], 0 idxen
  1760: buffer_load_dwordx4 v[36:39], v15, s[4:7], 0 idxen offset:16
  1768: buffer_load_dwordx4 v[40:43], v15, s[4:7], 0 idxen offset:32
  1770: s_waitcnt vmcnt(2)
  1774: v_fmac_f32_e32 v47, v32, v16
  1778: v_fmac_f32_e32 v22, v33, v16
  177c: v_fmac_f32_e32 v23, v34, v16
  1780: v_fmac_f32_e32 v46, v35, v16
  1784: s_waitcnt vmcnt(1)
  1788: v_fmac_f32_e32 v25, v36, v16
  178c: v_fmac_f32_e32 v26, v37, v16
  1790: v_fmac_f32_e32 v27, v38, v16
  1794: v_fmac_f32_e32 v45, v39, v16
  1798: s_waitcnt vmcnt(0)
  179c: v_fmac_f32_e32 v29, v40, v16
  17a0: v_fmac_f32_e32 v30, v41, v16
  17a4: v_fmac_f32_e32 v31, v42, v16
  17a8: v_fmac_f32_e32 v17, v43, v16
  17ac: v_cmpx_lg_f32_e32 0, v24
  17b0: s_cbranch_execz 52                                   ; -> L_1884
  17b4: v_and_b32_e32 v13, 0xfff, v13
  17bc: s_mov_b32 s10, exec_lo
  17c0: v_add_nc_u32_e32 v13, s23, v13
  17c4: buffer_load_dwordx4 v[32:35], v13, s[4:7], 0 idxen
  17cc: buffer_load_dwordx4 v[36:39], v13, s[4:7], 0 idxen offset:16
  17d4: buffer_load_dwordx4 v[40:43], v13, s[4:7], 0 idxen offset:32
  17dc: s_waitcnt vmcnt(2)
  17e0: v_fmac_f32_e32 v47, v32, v24
  17e4: v_fmac_f32_e32 v22, v33, v24
  17e8: v_fmac_f32_e32 v23, v34, v24
  17ec: v_fmac_f32_e32 v46, v35, v24
  17f0: s_waitcnt vmcnt(1)
  17f4: v_fmac_f32_e32 v25, v36, v24
  17f8: v_fmac_f32_e32 v26, v37, v24
  17fc: v_fmac_f32_e32 v27, v38, v24
  1800: v_fmac_f32_e32 v45, v39, v24
  1804: s_waitcnt vmcnt(0)
  1808: v_fmac_f32_e32 v29, v40, v24
  180c: v_fmac_f32_e32 v30, v41, v24
  1810: v_fmac_f32_e32 v31, v42, v24
  1814: v_fmac_f32_e32 v17, v43, v24
  1818: v_cmpx_lg_f32_e32 0, v12
  181c: s_cbranch_execz 25                                   ; -> L_1884
  1820: v_and_b32_e32 v11, 0xfff, v11
  1828: v_add_nc_u32_e32 v11, s23, v11
  182c: s_nop 0
  1830: buffer_load_dwordx4 v[13:16], v11, s[4:7], 0 idxen
  1838: buffer_load_dwordx4 v[32:35], v11, s[4:7], 0 idxen offset:16
  1840: buffer_load_dwordx4 v[36:39], v11, s[4:7], 0 idxen offset:32
  1848: s_waitcnt vmcnt(2)
  184c: v_fmac_f32_e32 v47, v13, v12
  1850: v_fmac_f32_e32 v22, v14, v12
  1854: v_fmac_f32_e32 v23, v15, v12
  1858: v_fmac_f32_e32 v46, v16, v12
  185c: s_waitcnt vmcnt(1)
  1860: v_fmac_f32_e32 v25, v32, v12
  1864: v_fmac_f32_e32 v26, v33, v12
  1868: v_fmac_f32_e32 v27, v34, v12
  186c: v_fmac_f32_e32 v45, v35, v12
  1870: s_waitcnt vmcnt(0)
  1874: v_fmac_f32_e32 v29, v36, v12
  1878: v_fmac_f32_e32 v30, v37, v12
  187c: v_fmac_f32_e32 v31, v38, v12
  1880: v_fmac_f32_e32 v17, v39, v12
L_1884:
  1884: s_mov_b32 exec_lo, s8
  1888: v_mul_legacy_f32_e32 v13, v47, v4
  188c: v_mul_legacy_f32_e32 v12, v25, v4
  1890: v_mul_legacy_f32_e32 v4, v29, v4
  1894: s_cmp_eq_u32 s41, 0
  1898: v_fmac_f32_e32 v13, v22, v3
  189c: v_fmac_f32_e32 v12, v26, v3
  18a0: v_fmac_f32_e32 v4, v30, v3
  18a4: s_cselect_b32 s4, exec_lo, 0
  18a8: s_and_b32 vcc_lo, exec_lo, s36
  18ac: v_fmac_f32_e32 v13, v23, v2
  18b0: v_fmac_f32_e32 v12, v27, v2
  18b4: v_fmac_f32_e32 v4, v31, v2
  18b8: v_mul_lo_u32 v2, s40, v0
  18c0: v_add_f32_e32 v11, v13, v46
  18c4: v_add_f32_e32 v12, v12, v45
  18c8: v_add_f32_e32 v13, v4, v17
  18cc: v_add3_u32 v17, v2, s39, 32
  18d4: s_cbranch_vccz 5                                     ; -> L_18ec
  18d8: s_and_b32 vcc_lo, exec_lo, s4
  18dc: s_cbranch_vccnz 0x200                                ; -> L_20e0
  18e0: buffer_store_dwordx3 v[18:20], v17, s[0:3], 0 offen
  18e8: s_branch 0x243                                       ; -> L_21f8
L_18ec:
  18ec: v_add_f32_e32 v3, 0x40400000, v18                    ; 0x40400000=3f
  18f4: v_add_f32_e32 v4, 0x40400000, v19                    ; 0x40400000=3f
  18fc: v_add_f32_e32 v14, 0x40400000, v20                   ; 0x40400000=3f
  1904: s_and_b32 vcc_lo, exec_lo, s35
  1908: s_cbranch_vccz 0x1d6                                 ; -> L_2064
  190c: v_mul_legacy_f32_e64 v3, 0x3e2aaaab, v3 clamp        ; 0x3e2aaaab=0.1666667f
  1918: v_mul_legacy_f32_e64 v14, 0x3e2aaaab, v14 clamp      ; 0x3e2aaaab=0.1666667f
  1924: v_mul_legacy_f32_e64 v4, 0x3e2aaaab, v4 clamp        ; 0x3e2aaaab=0.1666667f
  1930: s_and_b32 vcc_lo, exec_lo, s4
  1934: v_fma_f32 v3, 0x447fc000, v3, 0.5                    ; 0x447fc000=1023f
  1940: v_fma_f32 v14, 0x447fc000, v14, 0.5                  ; 0x447fc000=1023f
  194c: v_fma_f32 v4, 0x447fc000, v4, 0.5                    ; 0x447fc000=1023f
  1958: v_cvt_u32_f32_e32 v3, v3
  195c: v_cvt_u32_f32_e32 v14, v14
  1960: v_cvt_u32_f32_e32 v4, v4
  1964: v_lshlrev_b32_e32 v14, 20, v14
  1968: v_lshl_or_b32 v3, v4, 10, v3
  1970: v_or3_b32 v3, v3, v14, 0x80000000                    ; 0x80000000=-0f
  197c: s_cbranch_vccnz 0x218                                ; -> L_21e0
  1980: buffer_store_dword v3, v17, s[0:3], 0 offen
  1988: s_branch 0x21b                                       ; -> L_21f8
L_198c:
  198c: v_mul_legacy_f32_e32 v4, 0x4a2aaaaa, v4              ; 0x4a2aaaaa=2796202f
  1994: v_mul_legacy_f32_e32 v3, 0x4a2aaaaa, v3              ; 0x4a2aaaaa=2796202f
  199c: v_mul_legacy_f32_e32 v14, 0x462aaa00, v14            ; 0x462aaa00=10922.5f
  19a4: s_and_b32 vcc_lo, exec_lo, s4
  19a8: v_med3_f32 v4, v4, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  19b4: v_med3_f32 v3, v3, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  19c0: v_med3_f32 v14, v14, 0, 0x477fff00                   ; 0x477fff00=65535f
  19cc: v_cvt_u32_f32_e32 v4, v4
  19d0: v_cvt_u32_f32_e32 v3, v3
  19d4: v_cvt_u32_f32_sdwa v14, v14 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  19dc: v_lshrrev_b32_e32 v15, 8, v4
  19e0: v_perm_b32 v3, v3, v4, 0x6050400
  19ec: v_and_or_b32 v4, v15, 0xffff, v14
  19f8: s_cbranch_vccnz 0x1de                                ; -> L_2174
  19fc: buffer_store_dwordx2 v[3:4], v17, s[0:3], 0 offen
  1a04: s_branch 0x1de                                       ; -> L_2180
L_1a08:
  1a08: v_mul_lo_u32 v11, s9, v0
  1a10: v_add_nc_u32_e32 v11, s8, v11
  1a14: buffer_load_dword v14, v11, s[16:19], 0 offen
  1a1c: s_waitcnt vmcnt(0)
  1a20: v_bfe_u32 v11, v14, 0, 8
  1a28: v_bfe_u32 v12, v14, 8, 8
  1a30: v_bfe_u32 v13, v14, 16, 8
  1a38: v_lshrrev_b32_e32 v14, 24, v14
  1a3c: s_nop 0
L_1a40:
  1a40: s_load_dwordx4 s[8:11], s[6:7], s28
  1a48: s_waitcnt vmcnt(0)
  1a4c: v_and_b32_e32 v11, 0xfff, v11
  1a54: v_and_b32_e32 v12, 0xfff, v12
  1a5c: s_load_dwordx4 s[4:7], s[4:5], 32
  1a64: s_buffer_load_dword s28, s[24:27], 16
  1a6c: s_buffer_load_dwordx2 s[22:23], s[24:27], 40
  1a74: v_add_nc_u32_e32 v11, s20, v11
  1a78: v_add_nc_u32_e32 v12, s20, v12
  1a7c: v_and_b32_e32 v13, 0xfff, v13
  1a84: v_and_b32_e32 v14, 0xfff, v14
  1a8c: v_add_nc_u32_e32 v13, s20, v13
  1a90: v_add_nc_u32_e32 v14, s20, v14
  1a94: s_waitcnt lgkmcnt(0)
  1a98: buffer_load_format_x v16, v11, s[8:11], 0 idxen
  1aa0: buffer_load_format_x v15, v12, s[8:11], 0 idxen
  1aa8: buffer_load_format_x v13, v13, s[8:11], 0 idxen
  1ab0: buffer_load_format_x v11, v14, s[8:11], 0 idxen
  1ab8: v_nop
  1abc: s_and_b32 s8, s28, 0xff
  1ac4: v_mul_lo_u32 v12, s8, v0
  1acc: s_lshr_b32 s8, s28, 8
  1ad0: v_add_nc_u32_e32 v12, s8, v12
  1ad4: buffer_load_dword v12, v12, s[16:19], 0 offen
  1adc: s_waitcnt vmcnt(4)
  1ae0: v_and_b32_e32 v27, 0xfff, v16
  1ae8: v_add_nc_u32_e32 v14, s22, v27
  1aec: buffer_load_dwordx4 v[18:21], v14, s[4:7], 0 idxen
  1af4: buffer_load_dwordx4 v[31:34], v14, s[4:7], 0 idxen offset:16
  1afc: buffer_load_dwordx4 v[35:38], v14, s[4:7], 0 idxen offset:32
  1b04: s_waitcnt vmcnt(3)
  1b08: v_cvt_f32_ubyte0_e32 v14, v12
  1b0c: v_cvt_f32_ubyte1_e32 v16, v12
  1b10: v_cvt_f32_ubyte2_e32 v17, v12
  1b14: v_cvt_f32_ubyte3_e32 v12, v12
  1b18: v_mul_legacy_f32_e32 v39, 0x3b808081, v14            ; 0x3b808081=0.003921569f
  1b20: v_add_f32_e32 v22, v16, v14
  1b24: v_mul_legacy_f32_e32 v16, 0x3b808081, v16            ; 0x3b808081=0.003921569f
  1b2c: v_mul_legacy_f32_e32 v23, 0x3b808081, v17            ; 0x3b808081=0.003921569f
  1b34: v_add_f32_e32 v22, v22, v17
  1b38: v_add_f32_e32 v22, v22, v12
  1b3c: v_mul_legacy_f32_e32 v12, 0x3b808081, v12            ; 0x3b808081=0.003921569f
  1b44: v_mul_legacy_f32_e32 v22, 0x3b808081, v22            ; 0x3b808081=0.003921569f
  1b4c: v_rcp_f32_e32 v22, v22
  1b50: v_mul_legacy_f32_e32 v17, v39, v22
  1b54: v_mul_legacy_f32_e32 v16, v16, v22
  1b58: v_mul_legacy_f32_e32 v24, v23, v22
  1b5c: v_mul_legacy_f32_e32 v12, v12, v22
  1b60: v_cmp_lg_f32_e32 vcc_lo, 0, v16
  1b64: s_waitcnt vmcnt(2)
  1b68: v_mul_legacy_f32_e32 v30, v18, v17
  1b6c: v_mul_legacy_f32_e32 v23, v19, v17
  1b70: v_mul_legacy_f32_e32 v19, v20, v17
  1b74: v_mul_legacy_f32_e32 v18, v21, v17
  1b78: s_waitcnt vmcnt(1)
  1b7c: v_mul_legacy_f32_e32 v14, v31, v17
  1b80: v_mul_legacy_f32_e32 v25, v32, v17
  1b84: v_mul_legacy_f32_e32 v21, v33, v17
  1b88: v_mul_legacy_f32_e32 v20, v34, v17
  1b8c: s_waitcnt vmcnt(0)
  1b90: v_mul_legacy_f32_e32 v29, v35, v17
  1b94: v_mul_legacy_f32_e32 v26, v36, v17
  1b98: v_mul_legacy_f32_e32 v43, v37, v17
  1b9c: v_mul_legacy_f32_e32 v22, v38, v17
  1ba0: s_and_saveexec_b32 s8, vcc_lo
  1ba4: s_cbranch_execz 79                                   ; -> L_1ce4
  1ba8: v_and_b32_e32 v31, 0xfff, v15
  1bb0: s_mov_b32 s9, exec_lo
  1bb4: v_add_nc_u32_e32 v39, s22, v31
  1bb8: buffer_load_dwordx4 v[44:47], v39, s[4:7], 0 idxen
  1bc0: buffer_load_dwordx4 v[33:36], v39, s[4:7], 0 idxen offset:16
  1bc8: buffer_load_dwordx4 v[39:42], v39, s[4:7], 0 idxen offset:32
  1bd0: s_waitcnt vmcnt(2)
  1bd4: v_fmac_f32_e32 v30, v44, v16
  1bd8: v_fmac_f32_e32 v23, v45, v16
  1bdc: v_fmac_f32_e32 v19, v46, v16
  1be0: v_fmac_f32_e32 v18, v47, v16
  1be4: s_waitcnt vmcnt(1)
  1be8: v_fmac_f32_e32 v14, v33, v16
  1bec: v_fmac_f32_e32 v25, v34, v16
  1bf0: v_fmac_f32_e32 v21, v35, v16
  1bf4: v_fmac_f32_e32 v20, v36, v16
  1bf8: s_waitcnt vmcnt(0)
  1bfc: v_fmac_f32_e32 v29, v39, v16
  1c00: v_fmac_f32_e32 v26, v40, v16
  1c04: v_fmac_f32_e32 v43, v41, v16
  1c08: v_fmac_f32_e32 v22, v42, v16
  1c0c: v_cmpx_lg_f32_e32 0, v24
  1c10: s_cbranch_execz 52                                   ; -> L_1ce4
  1c14: v_and_b32_e32 v31, 0xfff, v13
  1c1c: s_mov_b32 s10, exec_lo
  1c20: v_add_nc_u32_e32 v39, s22, v31
  1c24: buffer_load_dwordx4 v[44:47], v39, s[4:7], 0 idxen
  1c2c: buffer_load_dwordx4 v[33:36], v39, s[4:7], 0 idxen offset:16
  1c34: buffer_load_dwordx4 v[39:42], v39, s[4:7], 0 idxen offset:32
  1c3c: s_waitcnt vmcnt(2)
  1c40: v_fmac_f32_e32 v30, v44, v24
  1c44: v_fmac_f32_e32 v23, v45, v24
  1c48: v_fmac_f32_e32 v19, v46, v24
  1c4c: v_fmac_f32_e32 v18, v47, v24
  1c50: s_waitcnt vmcnt(1)
  1c54: v_fmac_f32_e32 v14, v33, v24
  1c58: v_fmac_f32_e32 v25, v34, v24
  1c5c: v_fmac_f32_e32 v21, v35, v24
  1c60: v_fmac_f32_e32 v20, v36, v24
  1c64: s_waitcnt vmcnt(0)
  1c68: v_fmac_f32_e32 v29, v39, v24
  1c6c: v_fmac_f32_e32 v26, v40, v24
  1c70: v_fmac_f32_e32 v43, v41, v24
  1c74: v_fmac_f32_e32 v22, v42, v24
  1c78: v_cmpx_lg_f32_e32 0, v12
  1c7c: s_cbranch_execz 25                                   ; -> L_1ce4
  1c80: v_and_b32_e32 v31, 0xfff, v11
  1c88: v_add_nc_u32_e32 v39, s22, v31
  1c8c: s_nop 0
  1c90: buffer_load_dwordx4 v[44:47], v39, s[4:7], 0 idxen
  1c98: buffer_load_dwordx4 v[33:36], v39, s[4:7], 0 idxen offset:16
  1ca0: buffer_load_dwordx4 v[39:42], v39, s[4:7], 0 idxen offset:32
  1ca8: s_waitcnt vmcnt(2)
  1cac: v_fmac_f32_e32 v30, v44, v12
  1cb0: v_fmac_f32_e32 v23, v45, v12
  1cb4: v_fmac_f32_e32 v19, v46, v12
  1cb8: v_fmac_f32_e32 v18, v47, v12
  1cbc: s_waitcnt vmcnt(1)
  1cc0: v_fmac_f32_e32 v14, v33, v12
  1cc4: v_fmac_f32_e32 v25, v34, v12
  1cc8: v_fmac_f32_e32 v21, v35, v12
  1ccc: v_fmac_f32_e32 v20, v36, v12
  1cd0: s_waitcnt vmcnt(0)
  1cd4: v_fmac_f32_e32 v29, v39, v12
  1cd8: v_fmac_f32_e32 v26, v40, v12
  1cdc: v_fmac_f32_e32 v43, v41, v12
  1ce0: v_fmac_f32_e32 v22, v42, v12
L_1ce4:
  1ce4: s_mov_b32 exec_lo, s8
  1ce8: v_add_nc_u32_e32 v27, s23, v27
  1cec: v_mul_legacy_f32_e32 v47, v14, v9
  1cf0: v_mul_legacy_f32_e32 v45, v30, v4
  1cf4: v_mul_legacy_f32_e32 v44, v30, v7
  1cf8: v_mul_legacy_f32_e32 v30, v30, v9
  1cfc: buffer_load_dwordx4 v[31:34], v27, s[4:7], 0 idxen
  1d04: buffer_load_dwordx4 v[35:38], v27, s[4:7], 0 idxen offset:16
  1d0c: buffer_load_dwordx4 v[39:42], v27, s[4:7], 0 idxen offset:32
  1d14: v_mul_legacy_f32_e32 v27, v14, v7
  1d18: v_fmac_f32_e32 v47, v25, v28
  1d1c: v_mul_legacy_f32_e32 v7, v29, v7
  1d20: v_mul_legacy_f32_e32 v10, v29, v9
  1d24: v_fmac_f32_e32 v44, v23, v6
  1d28: v_fmac_f32_e32 v27, v25, v6
  1d2c: v_fmac_f32_e32 v30, v23, v28
  1d30: v_fmac_f32_e32 v47, v21, v8
  1d34: v_fmac_f32_e32 v7, v26, v6
  1d38: v_fmac_f32_e32 v10, v26, v28
  1d3c: v_fmac_f32_e32 v27, v21, v5
  1d40: v_fmac_f32_e32 v44, v19, v5
  1d44: v_fmac_f32_e32 v30, v19, v8
  1d48: v_mul_legacy_f32_e32 v9, v47, v47
  1d4c: v_mul_legacy_f32_e32 v46, v14, v4
  1d50: v_mul_legacy_f32_e32 v6, v27, v27
  1d54: v_fmac_f32_e32 v10, v43, v8
  1d58: v_fmac_f32_e32 v7, v43, v5
  1d5c: v_fmac_f32_e32 v9, v30, v30
  1d60: v_mul_legacy_f32_e32 v8, v29, v4
  1d64: v_fmac_f32_e32 v6, v44, v44
  1d68: v_fmac_f32_e32 v46, v25, v3
  1d6c: v_fmac_f32_e32 v45, v23, v3
  1d70: v_fmac_f32_e32 v9, v10, v10
  1d74: v_fmac_f32_e32 v8, v26, v3
  1d78: v_fmac_f32_e32 v6, v7, v7
  1d7c: v_fmac_f32_e32 v46, v21, v2
  1d80: v_fmac_f32_e32 v45, v19, v2
  1d84: v_rsq_f32_e32 v21, v9
  1d88: v_fmac_f32_e32 v8, v43, v2
  1d8c: v_add_f32_e32 v19, v46, v20
  1d90: v_add_f32_e32 v18, v45, v18
  1d94: v_rsq_f32_e32 v6, v6
  1d98: v_add_f32_e32 v20, v8, v22
  1d9c: v_mul_legacy_f32_e32 v28, v21, v47
  1da0: v_mul_legacy_f32_e32 v10, v21, v10
  1da4: v_mul_legacy_f32_e32 v8, v6, v27
  1da8: v_mul_legacy_f32_e32 v5, v6, v44
  1dac: v_mul_legacy_f32_e32 v9, v6, v7
  1db0: v_mul_legacy_f32_e32 v6, v21, v30
  1db4: s_waitcnt vmcnt(2)
  1db8: v_mul_legacy_f32_e32 v47, v31, v17
  1dbc: v_mul_legacy_f32_e32 v22, v32, v17
  1dc0: v_mul_legacy_f32_e32 v23, v33, v17
  1dc4: v_mul_legacy_f32_e32 v46, v34, v17
  1dc8: s_waitcnt vmcnt(1)
  1dcc: v_mul_legacy_f32_e32 v25, v35, v17
  1dd0: v_mul_legacy_f32_e32 v26, v36, v17
  1dd4: v_mul_legacy_f32_e32 v27, v37, v17
  1dd8: v_mul_legacy_f32_e32 v45, v38, v17
  1ddc: s_waitcnt vmcnt(0)
  1de0: v_mul_legacy_f32_e32 v29, v39, v17
  1de4: v_mul_legacy_f32_e32 v30, v40, v17
  1de8: v_mul_legacy_f32_e32 v31, v41, v17
  1dec: v_mul_legacy_f32_e32 v17, v42, v17
  1df0: s_and_saveexec_b32 s8, vcc_lo
  1df4: s_cbranch_execz 79                                   ; -> L_1f34
  1df8: v_and_b32_e32 v15, 0xfff, v15
  1e00: s_mov_b32 s9, exec_lo
  1e04: v_add_nc_u32_e32 v15, s23, v15
  1e08: buffer_load_dwordx4 v[32:35], v15, s[4:7], 0 idxen
  1e10: buffer_load_dwordx4 v[36:39], v15, s[4:7], 0 idxen offset:16
  1e18: buffer_load_dwordx4 v[40:43], v15, s[4:7], 0 idxen offset:32
  1e20: s_waitcnt vmcnt(2)
  1e24: v_fmac_f32_e32 v47, v32, v16
  1e28: v_fmac_f32_e32 v22, v33, v16
  1e2c: v_fmac_f32_e32 v23, v34, v16
  1e30: v_fmac_f32_e32 v46, v35, v16
  1e34: s_waitcnt vmcnt(1)
  1e38: v_fmac_f32_e32 v25, v36, v16
  1e3c: v_fmac_f32_e32 v26, v37, v16
  1e40: v_fmac_f32_e32 v27, v38, v16
  1e44: v_fmac_f32_e32 v45, v39, v16
  1e48: s_waitcnt vmcnt(0)
  1e4c: v_fmac_f32_e32 v29, v40, v16
  1e50: v_fmac_f32_e32 v30, v41, v16
  1e54: v_fmac_f32_e32 v31, v42, v16
  1e58: v_fmac_f32_e32 v17, v43, v16
  1e5c: v_cmpx_lg_f32_e32 0, v24
  1e60: s_cbranch_execz 52                                   ; -> L_1f34
  1e64: v_and_b32_e32 v13, 0xfff, v13
  1e6c: s_mov_b32 s10, exec_lo
  1e70: v_add_nc_u32_e32 v13, s23, v13
  1e74: buffer_load_dwordx4 v[32:35], v13, s[4:7], 0 idxen
  1e7c: buffer_load_dwordx4 v[36:39], v13, s[4:7], 0 idxen offset:16
  1e84: buffer_load_dwordx4 v[40:43], v13, s[4:7], 0 idxen offset:32
  1e8c: s_waitcnt vmcnt(2)
  1e90: v_fmac_f32_e32 v47, v32, v24
  1e94: v_fmac_f32_e32 v22, v33, v24
  1e98: v_fmac_f32_e32 v23, v34, v24
  1e9c: v_fmac_f32_e32 v46, v35, v24
  1ea0: s_waitcnt vmcnt(1)
  1ea4: v_fmac_f32_e32 v25, v36, v24
  1ea8: v_fmac_f32_e32 v26, v37, v24
  1eac: v_fmac_f32_e32 v27, v38, v24
  1eb0: v_fmac_f32_e32 v45, v39, v24
  1eb4: s_waitcnt vmcnt(0)
  1eb8: v_fmac_f32_e32 v29, v40, v24
  1ebc: v_fmac_f32_e32 v30, v41, v24
  1ec0: v_fmac_f32_e32 v31, v42, v24
  1ec4: v_fmac_f32_e32 v17, v43, v24
  1ec8: v_cmpx_lg_f32_e32 0, v12
  1ecc: s_cbranch_execz 25                                   ; -> L_1f34
  1ed0: v_and_b32_e32 v11, 0xfff, v11
  1ed8: v_add_nc_u32_e32 v11, s23, v11
  1edc: s_nop 0
  1ee0: buffer_load_dwordx4 v[13:16], v11, s[4:7], 0 idxen
  1ee8: buffer_load_dwordx4 v[32:35], v11, s[4:7], 0 idxen offset:16
  1ef0: buffer_load_dwordx4 v[36:39], v11, s[4:7], 0 idxen offset:32
  1ef8: s_waitcnt vmcnt(2)
  1efc: v_fmac_f32_e32 v47, v13, v12
  1f00: v_fmac_f32_e32 v22, v14, v12
  1f04: v_fmac_f32_e32 v23, v15, v12
  1f08: v_fmac_f32_e32 v46, v16, v12
  1f0c: s_waitcnt vmcnt(1)
  1f10: v_fmac_f32_e32 v25, v32, v12
  1f14: v_fmac_f32_e32 v26, v33, v12
  1f18: v_fmac_f32_e32 v27, v34, v12
  1f1c: v_fmac_f32_e32 v45, v35, v12
  1f20: s_waitcnt vmcnt(0)
  1f24: v_fmac_f32_e32 v29, v36, v12
  1f28: v_fmac_f32_e32 v30, v37, v12
  1f2c: v_fmac_f32_e32 v31, v38, v12
  1f30: v_fmac_f32_e32 v17, v39, v12
L_1f34:
  1f34: s_mov_b32 exec_lo, s8
  1f38: v_mul_legacy_f32_e32 v13, v47, v4
  1f3c: v_mul_legacy_f32_e32 v12, v25, v4
  1f40: v_mul_legacy_f32_e32 v4, v29, v4
  1f44: s_cmp_eq_u32 s41, 0
  1f48: v_fmac_f32_e32 v13, v22, v3
  1f4c: v_fmac_f32_e32 v12, v26, v3
  1f50: v_fmac_f32_e32 v4, v30, v3
  1f54: s_cselect_b32 s4, exec_lo, 0
  1f58: s_and_b32 vcc_lo, exec_lo, s36
  1f5c: v_fmac_f32_e32 v13, v23, v2
  1f60: v_fmac_f32_e32 v12, v27, v2
  1f64: v_fmac_f32_e32 v4, v31, v2
  1f68: v_mul_lo_u32 v2, s40, v0
  1f70: v_add_f32_e32 v11, v13, v46
  1f74: v_add_f32_e32 v12, v12, v45
  1f78: v_add_f32_e32 v13, v4, v17
  1f7c: v_add3_u32 v17, v2, s39, 32
  1f84: s_cbranch_vccz 5                                     ; -> L_1f9c
  1f88: s_and_b32 vcc_lo, exec_lo, s4
  1f8c: s_cbranch_vccnz 0x8e                                 ; -> L_21c8
  1f90: buffer_store_dwordx3 v[18:20], v17, s[0:3], 0 offen
  1f98: s_branch 0x13f                                       ; -> L_2498
L_1f9c:
  1f9c: v_add_f32_e32 v3, 0x40400000, v18                    ; 0x40400000=3f
  1fa4: v_add_f32_e32 v4, 0x40400000, v19                    ; 0x40400000=3f
  1fac: v_add_f32_e32 v14, 0x40400000, v20                   ; 0x40400000=3f
  1fb4: s_and_b32 vcc_lo, exec_lo, s35
  1fb8: s_cbranch_vccz 76                                    ; -> L_20ec
  1fbc: v_mul_legacy_f32_e64 v3, 0x3e2aaaab, v3 clamp        ; 0x3e2aaaab=0.1666667f
  1fc8: v_mul_legacy_f32_e64 v14, 0x3e2aaaab, v14 clamp      ; 0x3e2aaaab=0.1666667f
  1fd4: v_mul_legacy_f32_e64 v4, 0x3e2aaaab, v4 clamp        ; 0x3e2aaaab=0.1666667f
  1fe0: s_and_b32 vcc_lo, exec_lo, s4
  1fe4: v_fma_f32 v3, 0x447fc000, v3, 0.5                    ; 0x447fc000=1023f
  1ff0: v_fma_f32 v14, 0x447fc000, v14, 0.5                  ; 0x447fc000=1023f
  1ffc: v_fma_f32 v4, 0x447fc000, v4, 0.5                    ; 0x447fc000=1023f
  2008: v_cvt_u32_f32_e32 v3, v3
  200c: v_cvt_u32_f32_e32 v14, v14
  2010: v_cvt_u32_f32_e32 v4, v4
  2014: v_lshlrev_b32_e32 v14, 20, v14
  2018: v_lshl_or_b32 v3, v4, 10, v3
  2020: v_or3_b32 v3, v3, v14, 0x80000000                    ; 0x80000000=-0f
  202c: s_cbranch_vccnz 0x114                                ; -> L_2480
  2030: buffer_store_dword v3, v17, s[0:3], 0 offen
  2038: s_branch 0x117                                       ; -> L_2498
L_203c:
  203c: buffer_store_dwordx3 v[18:20], v17, s[12:15], 0 offen
  2044: s_branch 78                                          ; -> L_2180
L_2048:
  2048: s_andn2_b32 vcc_lo, exec_lo, s35
  204c: s_cbranch_vccnz 88                                   ; -> L_21b0
  2050: s_andn2_b32 vcc_lo, exec_lo, s9
  2054: s_cbranch_vccz 0x1b3                                 ; -> L_2724
  2058: buffer_store_dword v1, v0, s[0:3], 0 offen
  2060: s_branch 0x1b5                                       ; -> L_2738
L_2064:
  2064: v_mul_legacy_f32_e32 v4, 0x4a2aaaaa, v4              ; 0x4a2aaaaa=2796202f
  206c: v_mul_legacy_f32_e32 v3, 0x4a2aaaaa, v3              ; 0x4a2aaaaa=2796202f
  2074: v_mul_legacy_f32_e32 v14, 0x462aaa00, v14            ; 0x462aaa00=10922.5f
  207c: s_and_b32 vcc_lo, exec_lo, s4
  2080: v_med3_f32 v4, v4, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  208c: v_med3_f32 v3, v3, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  2098: v_med3_f32 v14, v14, 0, 0x477fff00                   ; 0x477fff00=65535f
  20a4: v_cvt_u32_f32_e32 v4, v4
  20a8: v_cvt_u32_f32_e32 v3, v3
  20ac: v_cvt_u32_f32_sdwa v14, v14 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  20b4: v_lshrrev_b32_e32 v15, 8, v4
  20b8: v_perm_b32 v3, v3, v4, 0x6050400
  20c4: v_and_or_b32 v4, v15, 0xffff, v14
  20d0: s_cbranch_vccnz 70                                   ; -> L_21ec
  20d4: buffer_store_dwordx2 v[3:4], v17, s[0:3], 0 offen
  20dc: s_branch 70                                          ; -> L_21f8
L_20e0:
  20e0: buffer_store_dwordx3 v[18:20], v17, s[12:15], 0 offen
  20e8: s_branch 67                                          ; -> L_21f8
L_20ec:
  20ec: v_mul_legacy_f32_e32 v4, 0x4a2aaaaa, v4              ; 0x4a2aaaaa=2796202f
  20f4: v_mul_legacy_f32_e32 v3, 0x4a2aaaaa, v3              ; 0x4a2aaaaa=2796202f
  20fc: v_mul_legacy_f32_e32 v14, 0x462aaa00, v14            ; 0x462aaa00=10922.5f
  2104: s_and_b32 vcc_lo, exec_lo, s4
  2108: v_med3_f32 v4, v4, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  2114: v_med3_f32 v3, v3, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  2120: v_med3_f32 v14, v14, 0, 0x477fff00                   ; 0x477fff00=65535f
  212c: v_cvt_u32_f32_e32 v4, v4
  2130: v_cvt_u32_f32_e32 v3, v3
  2134: v_cvt_u32_f32_sdwa v14, v14 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  213c: v_lshrrev_b32_e32 v15, 8, v4
  2140: v_perm_b32 v3, v3, v4, 0x6050400
  214c: v_and_or_b32 v4, v15, 0xffff, v14
  2158: s_cbranch_vccnz 0xcc                                 ; -> L_248c
  215c: buffer_store_dwordx2 v[3:4], v17, s[0:3], 0 offen
  2164: s_branch 0xcc                                        ; -> L_2498
L_2168:
  2168: buffer_store_dword v3, v17, s[12:15], 0 offen
  2170: s_branch 3                                           ; -> L_2180
L_2174:
  2174: buffer_store_dwordx2 v[3:4], v17, s[12:15], 0 offen
  217c: s_nop 0
L_2180:
  2180: v_mul_lo_u32 v0, s38, v0
  2188: s_add_i32 s39, s39, s21
  218c: s_and_b32 vcc_lo, exec_lo, s36
  2190: v_add3_u32 v2, s39, v0, 4
  2198: s_cbranch_vccz 35                                    ; -> L_2228
  219c: s_and_b32 vcc_lo, exec_lo, s4
  21a0: s_cbranch_vccnz 30                                   ; -> L_221c
L_21a4:
  21a4: buffer_store_dwordx3 v[11:13], v2, s[0:3], 0 offen
  21ac: s_branch 0x6a                                        ; -> L_2358
L_21b0:
  21b0: v_mov_b32_e32 v2, -1
  21b4: s_andn2_b32 vcc_lo, exec_lo, s9
  21b8: s_cbranch_vccz 0x15d                                 ; -> L_2730
  21bc: buffer_store_dwordx2 v[1:2], v0, s[0:3], 0 offen
  21c4: s_branch 0x15c                                       ; -> L_2738
L_21c8:
  21c8: buffer_store_dwordx3 v[18:20], v17, s[12:15], 0 offen
  21d0: s_branch 0xb1                                        ; -> L_2498
L_21d4:
  21d4: buffer_store_dwordx3 v[1:3], v0, s[12:15], 0 offen
  21dc: s_branch 0x156                                       ; -> L_2738
L_21e0:
  21e0: buffer_store_dword v3, v17, s[12:15], 0 offen
  21e8: s_branch 3                                           ; -> L_21f8
L_21ec:
  21ec: buffer_store_dwordx2 v[3:4], v17, s[12:15], 0 offen
  21f4: s_nop 0
L_21f8:
  21f8: v_mul_lo_u32 v0, s38, v0
  2200: s_add_i32 s39, s39, s21
  2204: s_and_b32 vcc_lo, exec_lo, s36
  2208: v_add3_u32 v2, s39, v0, 4
  2210: s_cbranch_vccz 5                                     ; -> L_2228
  2214: s_and_b32 vcc_lo, exec_lo, s4
  2218: s_cbranch_vccz -30                                   ; -> L_21a4
L_221c:
  221c: buffer_store_dwordx3 v[11:13], v2, s[12:15], 0 offen
  2224: s_branch 76                                          ; -> L_2358
L_2228:
  2228: v_add_f32_e32 v3, 0x40400000, v11                    ; 0x40400000=3f
  2230: v_add_f32_e32 v4, 0x40400000, v12                    ; 0x40400000=3f
  2238: v_add_f32_e32 v11, 0x40400000, v13                   ; 0x40400000=3f
  2240: s_and_b32 vcc_lo, exec_lo, s35
  2244: s_cbranch_vccz 32                                    ; -> L_22c8
  2248: v_mul_legacy_f32_e64 v3, 0x3e2aaaab, v3 clamp        ; 0x3e2aaaab=0.1666667f
  2254: v_mul_legacy_f32_e64 v11, 0x3e2aaaab, v11 clamp      ; 0x3e2aaaab=0.1666667f
  2260: v_mul_legacy_f32_e64 v4, 0x3e2aaaab, v4 clamp        ; 0x3e2aaaab=0.1666667f
  226c: s_and_b32 vcc_lo, exec_lo, s4
  2270: v_fma_f32 v3, 0x447fc000, v3, 0.5                    ; 0x447fc000=1023f
  227c: v_fma_f32 v11, 0x447fc000, v11, 0.5                  ; 0x447fc000=1023f
  2288: v_fma_f32 v4, 0x447fc000, v4, 0.5                    ; 0x447fc000=1023f
  2294: v_cvt_u32_f32_e32 v3, v3
  2298: v_cvt_u32_f32_e32 v11, v11
  229c: v_cvt_u32_f32_e32 v4, v4
  22a0: v_lshlrev_b32_e32 v14, 20, v11
  22a4: v_lshl_or_b32 v3, v4, 10, v3
  22ac: v_or3_b32 v3, v3, v14, 0x80000000                    ; 0x80000000=-0f
  22b8: s_cbranch_vccnz 34                                   ; -> L_2344
  22bc: buffer_store_dword v3, v2, s[0:3], 0 offen
  22c4: s_branch 36                                          ; -> L_2358
L_22c8:
  22c8: v_mul_legacy_f32_e32 v4, 0x4a2aaaaa, v4              ; 0x4a2aaaaa=2796202f
  22d0: v_mul_legacy_f32_e32 v3, 0x4a2aaaaa, v3              ; 0x4a2aaaaa=2796202f
  22d8: v_mul_legacy_f32_e32 v11, 0x462aaa00, v11            ; 0x462aaa00=10922.5f
  22e0: s_and_b32 vcc_lo, exec_lo, s4
  22e4: v_med3_f32 v4, v4, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  22f0: v_med3_f32 v3, v3, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  22fc: v_med3_f32 v11, v11, 0, 0x477fff00                   ; 0x477fff00=65535f
  2308: v_cvt_u32_f32_e32 v4, v4
  230c: v_cvt_u32_f32_e32 v3, v3
  2310: v_cvt_u32_f32_sdwa v11, v11 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  2318: v_lshrrev_b32_e32 v12, 8, v4
  231c: v_perm_b32 v3, v3, v4, 0x6050400
  2328: v_and_or_b32 v4, v12, 0xffff, v11
  2334: s_cbranch_vccnz 6                                    ; -> L_2350
  2338: buffer_store_dwordx2 v[3:4], v2, s[0:3], 0 offen
  2340: s_branch 5                                           ; -> L_2358
L_2344:
  2344: buffer_store_dword v3, v2, s[12:15], 0 offen
  234c: s_branch 2                                           ; -> L_2358
L_2350:
  2350: buffer_store_dwordx2 v[3:4], v2, s[12:15], 0 offen
L_2358:
  2358: v_add_f32_e64 v2, |v8|, |v5|
  2360: v_add_f32_e64 v3, |v28|, |v6|
  2368: v_add_nc_u32_e32 v0, s39, v0
  236c: v_add_f32_e64 v2, v2, |v9|
  2374: v_add_f32_e64 v3, v3, |v10|
  237c: v_rcp_f32_e32 v2, v2
  2380: v_rcp_f32_e32 v3, v3
  2384: v_mul_legacy_f32_e32 v11, v8, v2
  2388: v_mul_legacy_f32_e32 v4, v5, v2
  238c: v_mul_legacy_f32_e64 v9, v9, -v2 clamp
  2394: v_cmp_le_f32_e32 vcc_lo, 0, v11
  2398: v_mul_legacy_f32_e32 v13, v28, v3
  239c: v_mul_legacy_f32_e32 v12, v6, v3
  23a0: v_mul_legacy_f32_e64 v10, v10, -v3 clamp
  23a8: v_cndmask_b32_e64 v11, -v9, v9, vcc_lo
  23b0: v_cmp_le_f32_e32 vcc_lo, 0, v4
  23b4: v_fmac_f32_e32 v11, v8, v2
  23b8: v_cndmask_b32_e64 v4, -v9, v9, vcc_lo
  23c0: v_cmp_le_f32_e32 vcc_lo, 0, v13
  23c4: v_fmac_f32_e32 v4, v5, v2
  23c8: v_cndmask_b32_e64 v9, -v10, v10, vcc_lo
  23d0: v_cmp_le_f32_e32 vcc_lo, 0, v12
  23d4: v_fma_f32 v2, v11, 0.5, 0.5 clamp
  23dc: v_fmac_f32_e32 v9, v28, v3
  23e0: v_cndmask_b32_e64 v8, -v10, v10, vcc_lo
  23e8: v_fma_f32 v2, 0x437f0000, v2, 0.5                    ; 0x437f0000=255f
  23f4: s_and_b32 vcc_lo, exec_lo, s4
  23f8: v_fmac_f32_e32 v8, v6, v3
  23fc: v_fma_f32 v3, v4, 0.5, 0.5 clamp
  2404: v_fma_f32 v4, v9, 0.5, 0.5 clamp
  240c: v_cvt_u32_f32_e32 v2, v2
  2410: v_fma_f32 v5, v8, 0.5, 0.5 clamp
  2418: v_fma_f32 v3, 0x437f0000, v3, 0.5                    ; 0x437f0000=255f
  2424: v_fma_f32 v4, 0x42fe0000, v4, 0.5                    ; 0x42fe0000=127f
  2430: v_lshlrev_b32_e32 v2, 8, v2
  2434: v_fma_f32 v5, 0x42fe0000, v5, 0.5                    ; 0x42fe0000=127f
  2440: v_cvt_u32_f32_e32 v3, v3
  2444: v_cvt_u32_f32_e32 v4, v4
  2448: v_cvt_u32_f32_sdwa v5, v5 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  2450: v_or3_b32 v3, v3, v1, v2
  2458: v_lshlrev_b32_e32 v4, 23, v4
  245c: v_or3_b32 v1, v3, v5, v4
  2464: s_cbranch_vccnz 3                                    ; -> L_2474
L_2468:
  2468: buffer_store_dword v1, v0, s[0:3], 0 offen
L_2470:
  2470: s_endpgm
L_2474:
  2474: buffer_store_dword v1, v0, s[12:15], 0 offen
  247c: s_endpgm
L_2480:
  2480: buffer_store_dword v3, v17, s[12:15], 0 offen
  2488: s_branch 3                                           ; -> L_2498
L_248c:
  248c: buffer_store_dwordx2 v[3:4], v17, s[12:15], 0 offen
  2494: s_nop 0
L_2498:
  2498: v_mul_lo_u32 v0, s38, v0
  24a0: s_add_i32 s39, s39, s21
  24a4: s_and_b32 vcc_lo, exec_lo, s36
  24a8: v_add3_u32 v2, s39, v0, 4
  24b0: s_cbranch_vccz 5                                     ; -> L_24c8
  24b4: s_and_b32 vcc_lo, exec_lo, s4
  24b8: s_cbranch_vccnz 74                                   ; -> L_25e4
  24bc: buffer_store_dwordx3 v[11:13], v2, s[0:3], 0 offen
  24c4: s_branch 80                                          ; -> L_2608
L_24c8:
  24c8: v_add_f32_e32 v3, 0x40400000, v11                    ; 0x40400000=3f
  24d0: v_add_f32_e32 v4, 0x40400000, v12                    ; 0x40400000=3f
  24d8: v_add_f32_e32 v11, 0x40400000, v13                   ; 0x40400000=3f
  24e0: s_and_b32 vcc_lo, exec_lo, s35
  24e4: s_cbranch_vccz 32                                    ; -> L_2568
  24e8: v_mul_legacy_f32_e64 v3, 0x3e2aaaab, v3 clamp        ; 0x3e2aaaab=0.1666667f
  24f4: v_mul_legacy_f32_e64 v11, 0x3e2aaaab, v11 clamp      ; 0x3e2aaaab=0.1666667f
  2500: v_mul_legacy_f32_e64 v4, 0x3e2aaaab, v4 clamp        ; 0x3e2aaaab=0.1666667f
  250c: s_and_b32 vcc_lo, exec_lo, s4
  2510: v_fma_f32 v3, 0x447fc000, v3, 0.5                    ; 0x447fc000=1023f
  251c: v_fma_f32 v11, 0x447fc000, v11, 0.5                  ; 0x447fc000=1023f
  2528: v_fma_f32 v4, 0x447fc000, v4, 0.5                    ; 0x447fc000=1023f
  2534: v_cvt_u32_f32_e32 v3, v3
  2538: v_cvt_u32_f32_e32 v11, v11
  253c: v_cvt_u32_f32_e32 v4, v4
  2540: v_lshlrev_b32_e32 v14, 20, v11
  2544: v_lshl_or_b32 v3, v4, 10, v3
  254c: v_or3_b32 v3, v3, v14, 0x80000000                    ; 0x80000000=-0f
  2558: s_cbranch_vccnz 37                                   ; -> L_25f0
  255c: buffer_store_dword v3, v2, s[0:3], 0 offen
  2564: s_branch 40                                          ; -> L_2608
L_2568:
  2568: v_mul_legacy_f32_e32 v4, 0x4a2aaaaa, v4              ; 0x4a2aaaaa=2796202f
  2570: v_mul_legacy_f32_e32 v3, 0x4a2aaaaa, v3              ; 0x4a2aaaaa=2796202f
  2578: v_mul_legacy_f32_e32 v11, 0x462aaa00, v11            ; 0x462aaa00=10922.5f
  2580: s_and_b32 vcc_lo, exec_lo, s4
  2584: v_med3_f32 v4, v4, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  2590: v_med3_f32 v3, v3, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  259c: v_med3_f32 v11, v11, 0, 0x477fff00                   ; 0x477fff00=65535f
  25a8: v_cvt_u32_f32_e32 v4, v4
  25ac: v_cvt_u32_f32_e32 v3, v3
  25b0: v_cvt_u32_f32_sdwa v11, v11 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  25b8: v_lshrrev_b32_e32 v12, 8, v4
  25bc: v_perm_b32 v3, v3, v4, 0x6050400
  25c8: v_and_or_b32 v4, v12, 0xffff, v11
  25d4: s_cbranch_vccnz 9                                    ; -> L_25fc
  25d8: buffer_store_dwordx2 v[3:4], v2, s[0:3], 0 offen
  25e0: s_branch 9                                           ; -> L_2608
L_25e4:
  25e4: buffer_store_dwordx3 v[11:13], v2, s[12:15], 0 offen
  25ec: s_branch 6                                           ; -> L_2608
L_25f0:
  25f0: buffer_store_dword v3, v2, s[12:15], 0 offen
  25f8: s_branch 3                                           ; -> L_2608
L_25fc:
  25fc: buffer_store_dwordx2 v[3:4], v2, s[12:15], 0 offen
  2604: s_nop 0
L_2608:
  2608: v_add_f32_e64 v2, |v8|, |v5|
  2610: v_add_f32_e64 v3, |v28|, |v6|
  2618: v_add_nc_u32_e32 v0, s39, v0
  261c: v_add_f32_e64 v2, v2, |v9|
  2624: v_add_f32_e64 v3, v3, |v10|
  262c: v_rcp_f32_e32 v2, v2
  2630: v_rcp_f32_e32 v3, v3
  2634: v_mul_legacy_f32_e32 v11, v8, v2
  2638: v_mul_legacy_f32_e32 v4, v5, v2
  263c: v_mul_legacy_f32_e64 v9, v9, -v2 clamp
  2644: v_cmp_le_f32_e32 vcc_lo, 0, v11
  2648: v_mul_legacy_f32_e32 v13, v28, v3
  264c: v_mul_legacy_f32_e32 v12, v6, v3
  2650: v_mul_legacy_f32_e64 v10, v10, -v3 clamp
  2658: v_cndmask_b32_e64 v11, -v9, v9, vcc_lo
  2660: v_cmp_le_f32_e32 vcc_lo, 0, v4
  2664: v_fmac_f32_e32 v11, v8, v2
  2668: v_cndmask_b32_e64 v4, -v9, v9, vcc_lo
  2670: v_cmp_le_f32_e32 vcc_lo, 0, v13
  2674: v_fmac_f32_e32 v4, v5, v2
  2678: v_cndmask_b32_e64 v9, -v10, v10, vcc_lo
  2680: v_cmp_le_f32_e32 vcc_lo, 0, v12
  2684: v_fma_f32 v2, v11, 0.5, 0.5 clamp
  268c: v_fmac_f32_e32 v9, v28, v3
  2690: v_cndmask_b32_e64 v8, -v10, v10, vcc_lo
  2698: v_fma_f32 v2, 0x437f0000, v2, 0.5                    ; 0x437f0000=255f
  26a4: s_and_b32 vcc_lo, exec_lo, s4
  26a8: v_fmac_f32_e32 v8, v6, v3
  26ac: v_fma_f32 v3, v4, 0.5, 0.5 clamp
  26b4: v_fma_f32 v4, v9, 0.5, 0.5 clamp
  26bc: v_cvt_u32_f32_e32 v2, v2
  26c0: v_fma_f32 v5, v8, 0.5, 0.5 clamp
  26c8: v_fma_f32 v3, 0x437f0000, v3, 0.5                    ; 0x437f0000=255f
  26d4: v_fma_f32 v4, 0x42fe0000, v4, 0.5                    ; 0x42fe0000=127f
  26e0: v_lshlrev_b32_e32 v2, 8, v2
  26e4: v_fma_f32 v5, 0x42fe0000, v5, 0.5                    ; 0x42fe0000=127f
  26f0: v_cvt_u32_f32_e32 v3, v3
  26f4: v_cvt_u32_f32_e32 v4, v4
  26f8: v_cvt_u32_f32_sdwa v5, v5 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  2700: v_or3_b32 v3, v3, v1, v2
  2708: v_lshlrev_b32_e32 v4, 23, v4
  270c: v_or3_b32 v1, v3, v5, v4
  2714: s_cbranch_vccz -172                                  ; -> L_2468
  2718: buffer_store_dword v1, v0, s[12:15], 0 offen
  2720: s_endpgm
L_2724:
  2724: buffer_store_dword v1, v0, s[12:15], 0 offen
  272c: s_branch 2                                           ; -> L_2738
L_2730:
  2730: buffer_store_dwordx2 v[1:2], v0, s[12:15], 0 offen
L_2738:
  2738: s_andn2_b32 exec_lo, s8, exec_lo
  273c: s_cbranch_execz -180                                 ; -> L_2470
  2740: s_buffer_load_dwordx4 s[8:11], s[24:27], null
  2748: s_waitcnt lgkmcnt(0)
  274c: s_and_b32 s10, s8, 0xff
  2754: s_lshr_b32 s8, s8, 8
  2758: v_mul_lo_u32 v4, s10, v0
  2760: s_cmp_lg_u32 s31, 0
  2764: v_add_nc_u32_e32 v4, s8, v4
  2768: buffer_load_dwordx2 v[4:5], v4, s[16:19], 0 offen
  2770: s_waitcnt vmcnt(0)
  2774: v_lshlrev_b32_e32 v6, 8, v5
  2778: v_lshrrev_b32_e32 v7, 8, v4
  277c: v_cvt_f32_u32_sdwa v11, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  2784: v_perm_b32 v4, v6, v4, 0xc060500
  2790: v_cvt_f32_u32_e32 v7, v7
  2794: v_cvt_f32_u32_e32 v4, v4
  2798: v_fmac_f32_e32 v2, s32, v7
  279c: v_fmac_f32_e32 v3, s33, v4
  27a0: v_fma_f32 v4, s34, v11, v1
  27a8: s_cbranch_scc0 9                                     ; -> L_27d0
  27ac: s_cmp_eq_u32 s31, 1
  27b0: s_cselect_b32 s8, exec_lo, 0
  27b4: v_cndmask_b32_e64 v1, v2, v3, s8
  27bc: v_cndmask_b32_e64 v3, v3, v4, s8
  27c4: v_cndmask_b32_e64 v2, v4, v2, s8
  27cc: v_mov_b32_e32 v4, v1
L_27d0:
  27d0: s_lshr_b32 s8, s9, 8
  27d4: s_and_b32 s9, s9, 0xff
  27dc: v_mul_lo_u32 v1, s9, v0
  27e4: v_add_nc_u32_e32 v1, s8, v1
  27e8: s_mov_b32 s8, exec_lo
  27ec: buffer_load_dword v1, v1, s[16:19], 0 offen
  27f4: s_waitcnt vmcnt(0)
  27f8: v_cmpx_gt_i32_e32 0, v1
  27fc: s_cbranch_execz 71                                   ; -> L_291c
  2800: v_and_b32_e32 v5, 0x3ff, v1
  2808: v_bfe_u32 v6, v1, 10, 10
  2810: v_bfe_u32 v10, v1, 20, 10
  2818: s_mov_b32 s9, 0x3bc9422c                             ; 0x3bc9422c=0.006141922f
  2820: v_cvt_f32_u32_e32 v5, v5
  2824: v_cvt_f32_u32_e32 v6, v6
  2828: v_cvt_f32_u32_e32 v10, v10
  282c: v_fma_f32 v5, 0x3b002008, v5, -1.0                   ; 0x3b002008=0.001955034f
  2838: v_fma_f32 v6, 0x3b002008, v6, -1.0                   ; 0x3b002008=0.001955034f
  2844: v_fma_f32 v10, v10, s9, 0xc0490fdb                   ; 0xc0490fdb=-3.141593f
  2850: v_sub_f32_e64 v7, 1.0, |v5|
  2858: v_cmp_le_f32_e32 vcc_lo, 0, v6
  285c: v_mul_legacy_f32_e32 v12, 0.15915494, v10
  2860: v_sub_f32_e64 v14, v7, |v6|
  2868: v_max_f32_e64 v8, -v14, -v14 clamp
  2870: v_cndmask_b32_e64 v9, v8, -v8, vcc_lo
  2878: v_cmp_le_f32_e32 vcc_lo, 0, v5
  287c: v_add_f32_e32 v6, v9, v6
  2880: v_cndmask_b32_e64 v8, v8, -v8, vcc_lo
  2888: v_add_f32_e32 v8, v8, v5
  288c: v_mul_legacy_f32_e32 v5, v6, v6
  2890: v_fmac_f32_e32 v5, v8, v8
  2894: v_fmac_f32_e32 v5, v14, v14
  2898: v_rsq_f32_e32 v9, v5
  289c: v_mul_legacy_f32_e32 v5, v9, v14
  28a0: v_mul_legacy_f32_e32 v6, v6, v9
  28a4: v_cmp_le_f32_e32 vcc_lo, 0, v5
  28a8: v_cndmask_b32_e64 v11, -1.0, 1.0, vcc_lo
  28b0: v_fma_f32 v7, v9, v14, v11
  28b8: v_rcp_f32_e32 v13, v7
  28bc: v_trunc_f32_e32 v7, v12
  28c0: v_fma_f32 v10, v10, 0.15915494, -v7
  28c8: v_mul_legacy_f32_e32 v7, v8, v9
  28cc: v_mul_legacy_f32_e32 v8, v6, v13
  28d0: v_sin_f32_e32 v9, v10
  28d4: v_mul_legacy_f32_e32 v12, v11, v7
  28d8: v_mul_legacy_f32_e32 v13, v13, v7
  28dc: v_mul_legacy_f32_e32 v14, v8, v7
  28e0: v_fma_f32 v8, v8, v6, -v11
  28e8: v_cos_f32_e32 v15, v10
  28ec: v_fma_f32 v10, v13, v12, -1.0
  28f4: v_mul_legacy_f32_e32 v18, v11, v14
  28f8: v_mul_legacy_f32_e32 v13, v14, v9
  28fc: v_mul_legacy_f32_e32 v8, v8, v9
  2900: v_mul_legacy_f32_e32 v14, v6, v9
  2904: v_fma_f32 v28, v18, v15, -v8
  290c: v_fma_f32 v9, v10, v15, -v13
  2914: v_fma_f32 v8, v12, v15, -v14
L_291c:
  291c: s_andn2_b32 exec_lo, s8, exec_lo
  2920: s_cbranch_execz 62                                   ; -> L_2a1c
  2924: v_bfe_u32 v5, v1, 16, 7
  292c: v_cvt_f32_ubyte0_e32 v6, v1
  2930: v_bfe_u32 v7, v1, 23, 7
  2938: v_cvt_f32_ubyte1_e32 v8, v1
  293c: v_cvt_f32_ubyte0_e32 v5, v5
  2940: v_fma_f32 v6, 0x3c008081, v6, -1.0                   ; 0x3c008081=0.007843138f
  294c: v_cvt_f32_ubyte0_e32 v7, v7
  2950: v_fma_f32 v8, 0x3c008081, v8, -1.0                   ; 0x3c008081=0.007843138f
  295c: v_fma_f32 v5, 0x3c810204, v5, -1.0                   ; 0x3c810204=0.01574803f
  2968: v_sub_f32_e64 v9, 1.0, |v6|
  2970: v_fma_f32 v7, 0x3c810204, v7, -1.0                   ; 0x3c810204=0.01574803f
  297c: v_cmp_le_f32_e32 vcc_lo, 0, v8
  2980: v_sub_f32_e64 v10, 1.0, |v5|
  2988: v_sub_f32_e64 v9, v9, |v8|
  2990: v_sub_f32_e64 v11, v10, |v7|
  2998: v_max_f32_e64 v10, -v9, -v9 clamp
  29a0: v_max_f32_e64 v12, -v11, -v11 clamp
  29a8: v_cndmask_b32_e64 v13, v10, -v10, vcc_lo
  29b0: v_cmp_le_f32_e32 vcc_lo, 0, v7
  29b4: v_add_f32_e32 v19, v13, v8
  29b8: v_cndmask_b32_e64 v14, v12, -v12, vcc_lo
  29c0: v_cmp_le_f32_e32 vcc_lo, 0, v6
  29c4: v_add_f32_e32 v13, v14, v7
  29c8: v_cndmask_b32_e64 v15, v10, -v10, vcc_lo
  29d0: v_cmp_le_f32_e32 vcc_lo, 0, v5
  29d4: v_mul_legacy_f32_e32 v7, v19, v19
  29d8: v_add_f32_e32 v6, v15, v6
  29dc: v_cndmask_b32_e64 v12, v12, -v12, vcc_lo
  29e4: v_fmac_f32_e32 v7, v6, v6
  29e8: v_add_f32_e32 v15, v12, v5
  29ec: v_mul_legacy_f32_e32 v5, v13, v13
  29f0: v_fmac_f32_e32 v7, v9, v9
  29f4: v_fmac_f32_e32 v5, v15, v15
  29f8: v_rsq_f32_e32 v12, v7
  29fc: v_fmac_f32_e32 v5, v11, v11
  2a00: v_rsq_f32_e32 v14, v5
  2a04: v_mul_legacy_f32_e32 v7, v6, v12
  2a08: v_mul_legacy_f32_e32 v5, v12, v9
  2a0c: v_mul_legacy_f32_e32 v6, v19, v12
  2a10: v_mul_legacy_f32_e32 v9, v15, v14
  2a14: v_mul_legacy_f32_e32 v28, v13, v14
  2a18: v_mul_legacy_f32_e32 v8, v14, v11
L_2a1c:
  2a1c: s_mov_b32 exec_lo, s8
  2a20: v_and_b32_e32 v1, 2.0, v1
  2a24: s_and_b32 s9, s11, 0xff
  2a2c: s_lshr_b32 s8, s11, 8
  2a30: s_cmp_eq_u32 s9, 16
  2a34: s_cbranch_scc0 5                                     ; -> L_2a4c
  2a38: v_lshl_add_u32 v11, v0, 4, s8
  2a40: buffer_load_dwordx4 v[11:14], v11, s[16:19], 0 offen
  2a48: s_branch 13                                          ; -> L_2a80
L_2a4c:
  2a4c: v_mul_lo_u32 v11, s9, v0
  2a54: v_add_nc_u32_e32 v11, s8, v11
  2a58: buffer_load_dword v14, v11, s[16:19], 0 offen
  2a60: s_waitcnt vmcnt(0)
  2a64: v_bfe_u32 v11, v14, 0, 8
  2a6c: v_bfe_u32 v12, v14, 8, 8
  2a74: v_bfe_u32 v13, v14, 16, 8
  2a7c: v_lshrrev_b32_e32 v14, 24, v14
L_2a80:
  2a80: s_load_dwordx4 s[8:11], s[6:7], s28
  2a88: s_waitcnt vmcnt(0)
  2a8c: v_and_b32_e32 v11, 0xfff, v11
  2a94: v_and_b32_e32 v12, 0xfff, v12
  2a9c: s_load_dwordx4 s[4:7], s[4:5], 32
  2aa4: s_buffer_load_dword s28, s[24:27], 16
  2aac: s_buffer_load_dwordx2 s[22:23], s[24:27], 40
  2ab4: v_add_nc_u32_e32 v11, s20, v11
  2ab8: v_add_nc_u32_e32 v12, s20, v12
  2abc: v_and_b32_e32 v13, 0xfff, v13
  2ac4: v_and_b32_e32 v14, 0xfff, v14
  2acc: v_add_nc_u32_e32 v13, s20, v13
  2ad0: v_add_nc_u32_e32 v14, s20, v14
  2ad4: s_waitcnt lgkmcnt(0)
  2ad8: buffer_load_format_x v16, v11, s[8:11], 0 idxen
  2ae0: buffer_load_format_x v15, v12, s[8:11], 0 idxen
  2ae8: buffer_load_format_x v13, v13, s[8:11], 0 idxen
  2af0: buffer_load_format_x v11, v14, s[8:11], 0 idxen
  2af8: v_nop
  2afc: s_and_b32 s8, s28, 0xff
  2b04: v_mul_lo_u32 v12, s8, v0
  2b0c: s_lshr_b32 s8, s28, 8
  2b10: v_add_nc_u32_e32 v12, s8, v12
  2b14: buffer_load_dword v12, v12, s[16:19], 0 offen
  2b1c: s_waitcnt vmcnt(4)
  2b20: v_and_b32_e32 v27, 0xfff, v16
  2b28: v_add_nc_u32_e32 v14, s22, v27
  2b2c: buffer_load_dwordx4 v[18:21], v14, s[4:7], 0 idxen
  2b34: buffer_load_dwordx4 v[31:34], v14, s[4:7], 0 idxen offset:16
  2b3c: buffer_load_dwordx4 v[35:38], v14, s[4:7], 0 idxen offset:32
  2b44: s_waitcnt vmcnt(3)
  2b48: v_cvt_f32_ubyte0_e32 v14, v12
  2b4c: v_cvt_f32_ubyte1_e32 v16, v12
  2b50: v_cvt_f32_ubyte2_e32 v17, v12
  2b54: v_cvt_f32_ubyte3_e32 v12, v12
  2b58: v_mul_legacy_f32_e32 v39, 0x3b808081, v14            ; 0x3b808081=0.003921569f
  2b60: v_add_f32_e32 v22, v16, v14
  2b64: v_mul_legacy_f32_e32 v16, 0x3b808081, v16            ; 0x3b808081=0.003921569f
  2b6c: v_mul_legacy_f32_e32 v23, 0x3b808081, v17            ; 0x3b808081=0.003921569f
  2b74: v_add_f32_e32 v22, v22, v17
  2b78: v_add_f32_e32 v22, v22, v12
  2b7c: v_mul_legacy_f32_e32 v12, 0x3b808081, v12            ; 0x3b808081=0.003921569f
  2b84: v_mul_legacy_f32_e32 v22, 0x3b808081, v22            ; 0x3b808081=0.003921569f
  2b8c: v_rcp_f32_e32 v22, v22
  2b90: v_mul_legacy_f32_e32 v17, v39, v22
  2b94: v_mul_legacy_f32_e32 v16, v16, v22
  2b98: v_mul_legacy_f32_e32 v24, v23, v22
  2b9c: v_mul_legacy_f32_e32 v12, v12, v22
  2ba0: v_cmp_lg_f32_e32 vcc_lo, 0, v16
  2ba4: s_waitcnt vmcnt(2)
  2ba8: v_mul_legacy_f32_e32 v30, v18, v17
  2bac: v_mul_legacy_f32_e32 v23, v19, v17
  2bb0: v_mul_legacy_f32_e32 v19, v20, v17
  2bb4: v_mul_legacy_f32_e32 v18, v21, v17
  2bb8: s_waitcnt vmcnt(1)
  2bbc: v_mul_legacy_f32_e32 v14, v31, v17
  2bc0: v_mul_legacy_f32_e32 v25, v32, v17
  2bc4: v_mul_legacy_f32_e32 v21, v33, v17
  2bc8: v_mul_legacy_f32_e32 v20, v34, v17
  2bcc: s_waitcnt vmcnt(0)
  2bd0: v_mul_legacy_f32_e32 v29, v35, v17
  2bd4: v_mul_legacy_f32_e32 v26, v36, v17
  2bd8: v_mul_legacy_f32_e32 v43, v37, v17
  2bdc: v_mul_legacy_f32_e32 v22, v38, v17
  2be0: s_and_saveexec_b32 s8, vcc_lo
  2be4: s_cbranch_execz 79                                   ; -> L_2d24
  2be8: v_and_b32_e32 v31, 0xfff, v15
  2bf0: s_mov_b32 s9, exec_lo
  2bf4: v_add_nc_u32_e32 v39, s22, v31
  2bf8: buffer_load_dwordx4 v[44:47], v39, s[4:7], 0 idxen
  2c00: buffer_load_dwordx4 v[33:36], v39, s[4:7], 0 idxen offset:16
  2c08: buffer_load_dwordx4 v[39:42], v39, s[4:7], 0 idxen offset:32
  2c10: s_waitcnt vmcnt(2)
  2c14: v_fmac_f32_e32 v30, v44, v16
  2c18: v_fmac_f32_e32 v23, v45, v16
  2c1c: v_fmac_f32_e32 v19, v46, v16
  2c20: v_fmac_f32_e32 v18, v47, v16
  2c24: s_waitcnt vmcnt(1)
  2c28: v_fmac_f32_e32 v14, v33, v16
  2c2c: v_fmac_f32_e32 v25, v34, v16
  2c30: v_fmac_f32_e32 v21, v35, v16
  2c34: v_fmac_f32_e32 v20, v36, v16
  2c38: s_waitcnt vmcnt(0)
  2c3c: v_fmac_f32_e32 v29, v39, v16
  2c40: v_fmac_f32_e32 v26, v40, v16
  2c44: v_fmac_f32_e32 v43, v41, v16
  2c48: v_fmac_f32_e32 v22, v42, v16
  2c4c: v_cmpx_lg_f32_e32 0, v24
  2c50: s_cbranch_execz 52                                   ; -> L_2d24
  2c54: v_and_b32_e32 v31, 0xfff, v13
  2c5c: s_mov_b32 s10, exec_lo
  2c60: v_add_nc_u32_e32 v39, s22, v31
  2c64: buffer_load_dwordx4 v[44:47], v39, s[4:7], 0 idxen
  2c6c: buffer_load_dwordx4 v[33:36], v39, s[4:7], 0 idxen offset:16
  2c74: buffer_load_dwordx4 v[39:42], v39, s[4:7], 0 idxen offset:32
  2c7c: s_waitcnt vmcnt(2)
  2c80: v_fmac_f32_e32 v30, v44, v24
  2c84: v_fmac_f32_e32 v23, v45, v24
  2c88: v_fmac_f32_e32 v19, v46, v24
  2c8c: v_fmac_f32_e32 v18, v47, v24
  2c90: s_waitcnt vmcnt(1)
  2c94: v_fmac_f32_e32 v14, v33, v24
  2c98: v_fmac_f32_e32 v25, v34, v24
  2c9c: v_fmac_f32_e32 v21, v35, v24
  2ca0: v_fmac_f32_e32 v20, v36, v24
  2ca4: s_waitcnt vmcnt(0)
  2ca8: v_fmac_f32_e32 v29, v39, v24
  2cac: v_fmac_f32_e32 v26, v40, v24
  2cb0: v_fmac_f32_e32 v43, v41, v24
  2cb4: v_fmac_f32_e32 v22, v42, v24
  2cb8: v_cmpx_lg_f32_e32 0, v12
  2cbc: s_cbranch_execz 25                                   ; -> L_2d24
  2cc0: v_and_b32_e32 v31, 0xfff, v11
  2cc8: v_add_nc_u32_e32 v39, s22, v31
  2ccc: s_nop 0
  2cd0: buffer_load_dwordx4 v[44:47], v39, s[4:7], 0 idxen
  2cd8: buffer_load_dwordx4 v[33:36], v39, s[4:7], 0 idxen offset:16
  2ce0: buffer_load_dwordx4 v[39:42], v39, s[4:7], 0 idxen offset:32
  2ce8: s_waitcnt vmcnt(2)
  2cec: v_fmac_f32_e32 v30, v44, v12
  2cf0: v_fmac_f32_e32 v23, v45, v12
  2cf4: v_fmac_f32_e32 v19, v46, v12
  2cf8: v_fmac_f32_e32 v18, v47, v12
  2cfc: s_waitcnt vmcnt(1)
  2d00: v_fmac_f32_e32 v14, v33, v12
  2d04: v_fmac_f32_e32 v25, v34, v12
  2d08: v_fmac_f32_e32 v21, v35, v12
  2d0c: v_fmac_f32_e32 v20, v36, v12
  2d10: s_waitcnt vmcnt(0)
  2d14: v_fmac_f32_e32 v29, v39, v12
  2d18: v_fmac_f32_e32 v26, v40, v12
  2d1c: v_fmac_f32_e32 v43, v41, v12
  2d20: v_fmac_f32_e32 v22, v42, v12
L_2d24:
  2d24: s_mov_b32 exec_lo, s8
  2d28: v_add_nc_u32_e32 v27, s23, v27
  2d2c: v_mul_legacy_f32_e32 v47, v14, v9
  2d30: v_mul_legacy_f32_e32 v45, v30, v4
  2d34: v_mul_legacy_f32_e32 v44, v30, v7
  2d38: v_mul_legacy_f32_e32 v30, v30, v9
  2d3c: buffer_load_dwordx4 v[31:34], v27, s[4:7], 0 idxen
  2d44: buffer_load_dwordx4 v[35:38], v27, s[4:7], 0 idxen offset:16
  2d4c: buffer_load_dwordx4 v[39:42], v27, s[4:7], 0 idxen offset:32
  2d54: v_mul_legacy_f32_e32 v27, v14, v7
  2d58: v_fmac_f32_e32 v47, v25, v28
  2d5c: v_mul_legacy_f32_e32 v7, v29, v7
  2d60: v_mul_legacy_f32_e32 v10, v29, v9
  2d64: v_fmac_f32_e32 v44, v23, v6
  2d68: v_fmac_f32_e32 v27, v25, v6
  2d6c: v_fmac_f32_e32 v30, v23, v28
  2d70: v_fmac_f32_e32 v47, v21, v8
  2d74: v_fmac_f32_e32 v7, v26, v6
  2d78: v_fmac_f32_e32 v10, v26, v28
  2d7c: v_fmac_f32_e32 v27, v21, v5
  2d80: v_fmac_f32_e32 v44, v19, v5
  2d84: v_fmac_f32_e32 v30, v19, v8
  2d88: v_mul_legacy_f32_e32 v9, v47, v47
  2d8c: v_mul_legacy_f32_e32 v46, v14, v4
  2d90: v_mul_legacy_f32_e32 v6, v27, v27
  2d94: v_fmac_f32_e32 v10, v43, v8
  2d98: v_fmac_f32_e32 v7, v43, v5
  2d9c: v_fmac_f32_e32 v9, v30, v30
  2da0: v_mul_legacy_f32_e32 v8, v29, v4
  2da4: v_fmac_f32_e32 v6, v44, v44
  2da8: v_fmac_f32_e32 v46, v25, v3
  2dac: v_fmac_f32_e32 v45, v23, v3
  2db0: v_fmac_f32_e32 v9, v10, v10
  2db4: v_fmac_f32_e32 v8, v26, v3
  2db8: v_fmac_f32_e32 v6, v7, v7
  2dbc: v_fmac_f32_e32 v46, v21, v2
  2dc0: v_fmac_f32_e32 v45, v19, v2
  2dc4: v_rsq_f32_e32 v21, v9
  2dc8: v_fmac_f32_e32 v8, v43, v2
  2dcc: v_add_f32_e32 v19, v46, v20
  2dd0: v_add_f32_e32 v18, v45, v18
  2dd4: v_rsq_f32_e32 v6, v6
  2dd8: v_add_f32_e32 v20, v8, v22
  2ddc: v_mul_legacy_f32_e32 v28, v21, v47
  2de0: v_mul_legacy_f32_e32 v10, v21, v10
  2de4: v_mul_legacy_f32_e32 v8, v6, v27
  2de8: v_mul_legacy_f32_e32 v5, v6, v44
  2dec: v_mul_legacy_f32_e32 v9, v6, v7
  2df0: v_mul_legacy_f32_e32 v6, v21, v30
  2df4: s_waitcnt vmcnt(2)
  2df8: v_mul_legacy_f32_e32 v47, v31, v17
  2dfc: v_mul_legacy_f32_e32 v22, v32, v17
  2e00: v_mul_legacy_f32_e32 v23, v33, v17
  2e04: v_mul_legacy_f32_e32 v46, v34, v17
  2e08: s_waitcnt vmcnt(1)
  2e0c: v_mul_legacy_f32_e32 v25, v35, v17
  2e10: v_mul_legacy_f32_e32 v26, v36, v17
  2e14: v_mul_legacy_f32_e32 v27, v37, v17
  2e18: v_mul_legacy_f32_e32 v45, v38, v17
  2e1c: s_waitcnt vmcnt(0)
  2e20: v_mul_legacy_f32_e32 v29, v39, v17
  2e24: v_mul_legacy_f32_e32 v30, v40, v17
  2e28: v_mul_legacy_f32_e32 v31, v41, v17
  2e2c: v_mul_legacy_f32_e32 v17, v42, v17
  2e30: s_and_saveexec_b32 s8, vcc_lo
  2e34: s_cbranch_execz 79                                   ; -> L_2f74
  2e38: v_and_b32_e32 v15, 0xfff, v15
  2e40: s_mov_b32 s9, exec_lo
  2e44: v_add_nc_u32_e32 v15, s23, v15
  2e48: buffer_load_dwordx4 v[32:35], v15, s[4:7], 0 idxen
  2e50: buffer_load_dwordx4 v[36:39], v15, s[4:7], 0 idxen offset:16
  2e58: buffer_load_dwordx4 v[40:43], v15, s[4:7], 0 idxen offset:32
  2e60: s_waitcnt vmcnt(2)
  2e64: v_fmac_f32_e32 v47, v32, v16
  2e68: v_fmac_f32_e32 v22, v33, v16
  2e6c: v_fmac_f32_e32 v23, v34, v16
  2e70: v_fmac_f32_e32 v46, v35, v16
  2e74: s_waitcnt vmcnt(1)
  2e78: v_fmac_f32_e32 v25, v36, v16
  2e7c: v_fmac_f32_e32 v26, v37, v16
  2e80: v_fmac_f32_e32 v27, v38, v16
  2e84: v_fmac_f32_e32 v45, v39, v16
  2e88: s_waitcnt vmcnt(0)
  2e8c: v_fmac_f32_e32 v29, v40, v16
  2e90: v_fmac_f32_e32 v30, v41, v16
  2e94: v_fmac_f32_e32 v31, v42, v16
  2e98: v_fmac_f32_e32 v17, v43, v16
  2e9c: v_cmpx_lg_f32_e32 0, v24
  2ea0: s_cbranch_execz 52                                   ; -> L_2f74
  2ea4: v_and_b32_e32 v13, 0xfff, v13
  2eac: s_mov_b32 s10, exec_lo
  2eb0: v_add_nc_u32_e32 v13, s23, v13
  2eb4: buffer_load_dwordx4 v[32:35], v13, s[4:7], 0 idxen
  2ebc: buffer_load_dwordx4 v[36:39], v13, s[4:7], 0 idxen offset:16
  2ec4: buffer_load_dwordx4 v[40:43], v13, s[4:7], 0 idxen offset:32
  2ecc: s_waitcnt vmcnt(2)
  2ed0: v_fmac_f32_e32 v47, v32, v24
  2ed4: v_fmac_f32_e32 v22, v33, v24
  2ed8: v_fmac_f32_e32 v23, v34, v24
  2edc: v_fmac_f32_e32 v46, v35, v24
  2ee0: s_waitcnt vmcnt(1)
  2ee4: v_fmac_f32_e32 v25, v36, v24
  2ee8: v_fmac_f32_e32 v26, v37, v24
  2eec: v_fmac_f32_e32 v27, v38, v24
  2ef0: v_fmac_f32_e32 v45, v39, v24
  2ef4: s_waitcnt vmcnt(0)
  2ef8: v_fmac_f32_e32 v29, v40, v24
  2efc: v_fmac_f32_e32 v30, v41, v24
  2f00: v_fmac_f32_e32 v31, v42, v24
  2f04: v_fmac_f32_e32 v17, v43, v24
  2f08: v_cmpx_lg_f32_e32 0, v12
  2f0c: s_cbranch_execz 25                                   ; -> L_2f74
  2f10: v_and_b32_e32 v11, 0xfff, v11
  2f18: v_add_nc_u32_e32 v11, s23, v11
  2f1c: s_nop 0
  2f20: buffer_load_dwordx4 v[13:16], v11, s[4:7], 0 idxen
  2f28: buffer_load_dwordx4 v[32:35], v11, s[4:7], 0 idxen offset:16
  2f30: buffer_load_dwordx4 v[36:39], v11, s[4:7], 0 idxen offset:32
  2f38: s_waitcnt vmcnt(2)
  2f3c: v_fmac_f32_e32 v47, v13, v12
  2f40: v_fmac_f32_e32 v22, v14, v12
  2f44: v_fmac_f32_e32 v23, v15, v12
  2f48: v_fmac_f32_e32 v46, v16, v12
  2f4c: s_waitcnt vmcnt(1)
  2f50: v_fmac_f32_e32 v25, v32, v12
  2f54: v_fmac_f32_e32 v26, v33, v12
  2f58: v_fmac_f32_e32 v27, v34, v12
  2f5c: v_fmac_f32_e32 v45, v35, v12
  2f60: s_waitcnt vmcnt(0)
  2f64: v_fmac_f32_e32 v29, v36, v12
  2f68: v_fmac_f32_e32 v30, v37, v12
  2f6c: v_fmac_f32_e32 v31, v38, v12
  2f70: v_fmac_f32_e32 v17, v39, v12
L_2f74:
  2f74: s_mov_b32 exec_lo, s8
  2f78: v_mul_legacy_f32_e32 v13, v47, v4
  2f7c: v_mul_legacy_f32_e32 v12, v25, v4
  2f80: v_mul_legacy_f32_e32 v4, v29, v4
  2f84: s_cmp_eq_u32 s41, 0
  2f88: v_fmac_f32_e32 v13, v22, v3
  2f8c: v_fmac_f32_e32 v12, v26, v3
  2f90: v_fmac_f32_e32 v4, v30, v3
  2f94: s_cselect_b32 s4, exec_lo, 0
  2f98: s_and_b32 vcc_lo, exec_lo, s36
  2f9c: v_fmac_f32_e32 v13, v23, v2
  2fa0: v_fmac_f32_e32 v12, v27, v2
  2fa4: v_fmac_f32_e32 v4, v31, v2
  2fa8: v_mul_lo_u32 v2, s40, v0
  2fb0: v_add_f32_e32 v11, v13, v46
  2fb4: v_add_f32_e32 v12, v12, v45
  2fb8: v_add_f32_e32 v13, v4, v17
  2fbc: v_add3_u32 v17, v2, s39, 32
  2fc4: s_cbranch_vccz 5                                     ; -> L_2fdc
  2fc8: s_and_b32 vcc_lo, exec_lo, s4
  2fcc: s_cbranch_vccnz 74                                   ; -> L_30f8
  2fd0: buffer_store_dwordx3 v[18:20], v17, s[0:3], 0 offen
  2fd8: s_branch 79                                          ; -> L_3118
L_2fdc:
  2fdc: v_add_f32_e32 v3, 0x40400000, v18                    ; 0x40400000=3f
  2fe4: v_add_f32_e32 v4, 0x40400000, v19                    ; 0x40400000=3f
  2fec: v_add_f32_e32 v14, 0x40400000, v20                   ; 0x40400000=3f
  2ff4: s_and_b32 vcc_lo, exec_lo, s35
  2ff8: s_cbranch_vccz 32                                    ; -> L_307c
  2ffc: v_mul_legacy_f32_e64 v3, 0x3e2aaaab, v3 clamp        ; 0x3e2aaaab=0.1666667f
  3008: v_mul_legacy_f32_e64 v14, 0x3e2aaaab, v14 clamp      ; 0x3e2aaaab=0.1666667f
  3014: v_mul_legacy_f32_e64 v4, 0x3e2aaaab, v4 clamp        ; 0x3e2aaaab=0.1666667f
  3020: s_and_b32 vcc_lo, exec_lo, s4
  3024: v_fma_f32 v3, 0x447fc000, v3, 0.5                    ; 0x447fc000=1023f
  3030: v_fma_f32 v14, 0x447fc000, v14, 0.5                  ; 0x447fc000=1023f
  303c: v_fma_f32 v4, 0x447fc000, v4, 0.5                    ; 0x447fc000=1023f
  3048: v_cvt_u32_f32_e32 v3, v3
  304c: v_cvt_u32_f32_e32 v14, v14
  3050: v_cvt_u32_f32_e32 v4, v4
  3054: v_lshlrev_b32_e32 v14, 20, v14
  3058: v_lshl_or_b32 v3, v4, 10, v3
  3060: v_or3_b32 v3, v3, v14, 0x80000000                    ; 0x80000000=-0f
  306c: s_cbranch_vccnz 37                                   ; -> L_3104
  3070: buffer_store_dword v3, v17, s[0:3], 0 offen
  3078: s_branch 39                                          ; -> L_3118
L_307c:
  307c: v_mul_legacy_f32_e32 v4, 0x4a2aaaaa, v4              ; 0x4a2aaaaa=2796202f
  3084: v_mul_legacy_f32_e32 v3, 0x4a2aaaaa, v3              ; 0x4a2aaaaa=2796202f
  308c: v_mul_legacy_f32_e32 v14, 0x462aaa00, v14            ; 0x462aaa00=10922.5f
  3094: s_and_b32 vcc_lo, exec_lo, s4
  3098: v_med3_f32 v4, v4, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  30a4: v_med3_f32 v3, v3, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  30b0: v_med3_f32 v14, v14, 0, 0x477fff00                   ; 0x477fff00=65535f
  30bc: v_cvt_u32_f32_e32 v4, v4
  30c0: v_cvt_u32_f32_e32 v3, v3
  30c4: v_cvt_u32_f32_sdwa v14, v14 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  30cc: v_lshrrev_b32_e32 v15, 8, v4
  30d0: v_perm_b32 v3, v3, v4, 0x6050400
  30dc: v_and_or_b32 v4, v15, 0xffff, v14
  30e8: s_cbranch_vccnz 9                                    ; -> L_3110
  30ec: buffer_store_dwordx2 v[3:4], v17, s[0:3], 0 offen
  30f4: s_branch 8                                           ; -> L_3118
L_30f8:
  30f8: buffer_store_dwordx3 v[18:20], v17, s[12:15], 0 offen
  3100: s_branch 5                                           ; -> L_3118
L_3104:
  3104: buffer_store_dword v3, v17, s[12:15], 0 offen
  310c: s_branch 2                                           ; -> L_3118
L_3110:
  3110: buffer_store_dwordx2 v[3:4], v17, s[12:15], 0 offen
L_3118:
  3118: v_mul_lo_u32 v0, s38, v0
  3120: s_add_i32 s39, s39, s21
  3124: s_and_b32 vcc_lo, exec_lo, s36
  3128: v_add3_u32 v2, s39, v0, 4
  3130: s_cbranch_vccz 5                                     ; -> L_3148
  3134: s_and_b32 vcc_lo, exec_lo, s4
  3138: s_cbranch_vccnz 74                                   ; -> L_3264
  313c: buffer_store_dwordx3 v[11:13], v2, s[0:3], 0 offen
  3144: s_branch 80                                          ; -> L_3288
L_3148:
  3148: v_add_f32_e32 v3, 0x40400000, v11                    ; 0x40400000=3f
  3150: v_add_f32_e32 v4, 0x40400000, v12                    ; 0x40400000=3f
  3158: v_add_f32_e32 v11, 0x40400000, v13                   ; 0x40400000=3f
  3160: s_and_b32 vcc_lo, exec_lo, s35
  3164: s_cbranch_vccz 32                                    ; -> L_31e8
  3168: v_mul_legacy_f32_e64 v3, 0x3e2aaaab, v3 clamp        ; 0x3e2aaaab=0.1666667f
  3174: v_mul_legacy_f32_e64 v11, 0x3e2aaaab, v11 clamp      ; 0x3e2aaaab=0.1666667f
  3180: v_mul_legacy_f32_e64 v4, 0x3e2aaaab, v4 clamp        ; 0x3e2aaaab=0.1666667f
  318c: s_and_b32 vcc_lo, exec_lo, s4
  3190: v_fma_f32 v3, 0x447fc000, v3, 0.5                    ; 0x447fc000=1023f
  319c: v_fma_f32 v11, 0x447fc000, v11, 0.5                  ; 0x447fc000=1023f
  31a8: v_fma_f32 v4, 0x447fc000, v4, 0.5                    ; 0x447fc000=1023f
  31b4: v_cvt_u32_f32_e32 v3, v3
  31b8: v_cvt_u32_f32_e32 v11, v11
  31bc: v_cvt_u32_f32_e32 v4, v4
  31c0: v_lshlrev_b32_e32 v14, 20, v11
  31c4: v_lshl_or_b32 v3, v4, 10, v3
  31cc: v_or3_b32 v3, v3, v14, 0x80000000                    ; 0x80000000=-0f
  31d8: s_cbranch_vccnz 37                                   ; -> L_3270
  31dc: buffer_store_dword v3, v2, s[0:3], 0 offen
  31e4: s_branch 40                                          ; -> L_3288
L_31e8:
  31e8: v_mul_legacy_f32_e32 v4, 0x4a2aaaaa, v4              ; 0x4a2aaaaa=2796202f
  31f0: v_mul_legacy_f32_e32 v3, 0x4a2aaaaa, v3              ; 0x4a2aaaaa=2796202f
  31f8: v_mul_legacy_f32_e32 v11, 0x462aaa00, v11            ; 0x462aaa00=10922.5f
  3200: s_and_b32 vcc_lo, exec_lo, s4
  3204: v_med3_f32 v4, v4, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  3210: v_med3_f32 v3, v3, 0, 0x4b7fffff                     ; 0x4b7fffff=1.677722e+07f
  321c: v_med3_f32 v11, v11, 0, 0x477fff00                   ; 0x477fff00=65535f
  3228: v_cvt_u32_f32_e32 v4, v4
  322c: v_cvt_u32_f32_e32 v3, v3
  3230: v_cvt_u32_f32_sdwa v11, v11 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  3238: v_lshrrev_b32_e32 v12, 8, v4
  323c: v_perm_b32 v3, v3, v4, 0x6050400
  3248: v_and_or_b32 v4, v12, 0xffff, v11
  3254: s_cbranch_vccnz 9                                    ; -> L_327c
  3258: buffer_store_dwordx2 v[3:4], v2, s[0:3], 0 offen
  3260: s_branch 9                                           ; -> L_3288
L_3264:
  3264: buffer_store_dwordx3 v[11:13], v2, s[12:15], 0 offen
  326c: s_branch 6                                           ; -> L_3288
L_3270:
  3270: buffer_store_dword v3, v2, s[12:15], 0 offen
  3278: s_branch 3                                           ; -> L_3288
L_327c:
  327c: buffer_store_dwordx2 v[3:4], v2, s[12:15], 0 offen
  3284: s_nop 0
L_3288:
  3288: v_add_f32_e64 v2, |v8|, |v5|
  3290: v_add_f32_e64 v3, |v28|, |v6|
  3298: v_add_nc_u32_e32 v0, s39, v0
  329c: v_add_f32_e64 v2, v2, |v9|
  32a4: v_add_f32_e64 v3, v3, |v10|
  32ac: v_rcp_f32_e32 v2, v2
  32b0: v_rcp_f32_e32 v3, v3
  32b4: v_mul_legacy_f32_e32 v11, v8, v2
  32b8: v_mul_legacy_f32_e32 v4, v5, v2
  32bc: v_mul_legacy_f32_e64 v9, v9, -v2 clamp
  32c4: v_cmp_le_f32_e32 vcc_lo, 0, v11
  32c8: v_mul_legacy_f32_e32 v13, v28, v3
  32cc: v_mul_legacy_f32_e32 v12, v6, v3
  32d0: v_mul_legacy_f32_e64 v10, v10, -v3 clamp
  32d8: v_cndmask_b32_e64 v11, -v9, v9, vcc_lo
  32e0: v_cmp_le_f32_e32 vcc_lo, 0, v4
  32e4: v_fmac_f32_e32 v11, v8, v2
  32e8: v_cndmask_b32_e64 v4, -v9, v9, vcc_lo
  32f0: v_cmp_le_f32_e32 vcc_lo, 0, v13
  32f4: v_fmac_f32_e32 v4, v5, v2
  32f8: v_cndmask_b32_e64 v9, -v10, v10, vcc_lo
  3300: v_cmp_le_f32_e32 vcc_lo, 0, v12
  3304: v_fma_f32 v2, v11, 0.5, 0.5 clamp
  330c: v_fmac_f32_e32 v9, v28, v3
  3310: v_cndmask_b32_e64 v8, -v10, v10, vcc_lo
  3318: v_fma_f32 v2, 0x437f0000, v2, 0.5                    ; 0x437f0000=255f
  3324: s_and_b32 vcc_lo, exec_lo, s4
  3328: v_fmac_f32_e32 v8, v6, v3
  332c: v_fma_f32 v3, v4, 0.5, 0.5 clamp
  3334: v_fma_f32 v4, v9, 0.5, 0.5 clamp
  333c: v_cvt_u32_f32_e32 v2, v2
  3340: v_fma_f32 v5, v8, 0.5, 0.5 clamp
  3348: v_fma_f32 v3, 0x437f0000, v3, 0.5                    ; 0x437f0000=255f
  3354: v_fma_f32 v4, 0x42fe0000, v4, 0.5                    ; 0x42fe0000=127f
  3360: v_lshlrev_b32_e32 v2, 8, v2
  3364: v_fma_f32 v5, 0x42fe0000, v5, 0.5                    ; 0x42fe0000=127f
  3370: v_cvt_u32_f32_e32 v3, v3
  3374: v_cvt_u32_f32_e32 v4, v4
  3378: v_cvt_u32_f32_sdwa v5, v5 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  3380: v_or3_b32 v3, v3, v1, v2
  3388: v_lshlrev_b32_e32 v4, 23, v4
  338c: v_or3_b32 v1, v3, v5, v4
  3394: s_cbranch_vccz -972                                  ; -> L_2468
  3398: buffer_store_dword v1, v0, s[12:15], 0 offen
  33a0: s_endpgm
