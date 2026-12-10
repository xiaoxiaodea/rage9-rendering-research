; ============================================================================
; SHADER: WindNew:CS_ApplyAeroWakesToWindField_c3811a3f_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x27b8 (9808B, header) | INSNS: 1846 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 71 stride=680 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=151 stride=312 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=162 stride=796 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 12 stride=4 dw=8
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=501 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=87 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=71 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=86 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=138 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=72 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=20 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=12 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=151 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=162 tbl_off=0x008
;   slot= 2 type=constants      sgpr=s6..s7 base_reg=501 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s8..s8 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s48, s5
  0018: s_mov_b32 s49, 0
  001c: v_lshl_add_u32 v0, s9, 2, v0
  0024: s_load_dwordx4 s[16:19], s[48:49], null
  002c: v_lshl_add_u32 v1, s10, 2, v1
  0034: v_lshl_add_u32 v2, s11, 2, v2
  003c: v_mov_b32_e32 v3, 0
  0040: s_mov_b32 s83, 0
  0044: s_cmp_eq_u32 s6, 0
  0048: s_cbranch_scc1 0x962                                 ; -> L_25d4
  004c: s_waitcnt lgkmcnt(0)
  0050: s_buffer_load_dwordx4 s[0:3], s[16:19], 0x78
  0058: s_waitcnt lgkmcnt(0)
  005c: s_buffer_load_dword s3, s[16:19], 0xa8
  0064: s_mov_b32 s5, 0
  0068: v_cvt_f32_u32_e32 v3, v0
  006c: s_load_dwordx4 s[20:23], s[48:49], 32
  0074: s_load_dwordx4 s[24:27], s[4:5], null
  007c: v_cvt_f32_u32_e32 v4, v1
  0080: v_cvt_f32_u32_e32 v5, v2
  0084: v_add_f32_e32 v3, 0.5, v3
  0088: s_movk_i32 s7, 0x68
  008c: s_movk_i32 s66, 0x78
  0090: v_add_f32_e32 v4, 0.5, v4
  0094: v_add_f32_e32 v7, 0.5, v5
  0098: s_movk_i32 s67, 0x88
  009c: s_movk_i32 s68, 0x8c
  00a0: s_movk_i32 s69, 0x94
  00a4: s_movk_i32 s70, 0x6c
  00a8: s_movk_i32 s71, 92
  00ac: s_movk_i32 s72, 0x7c
  00b0: s_mov_b32 s73, 0xbdae5a36                            ; 0xbdae5a36=-0.085133f
  00b8: s_waitcnt lgkmcnt(0)
  00bc: v_fma_f32 v5, s3, v3, s0
  00c4: v_mov_b32_e32 v3, 0
  00c8: v_fma_f32 v6, s3, v4, s1
  00d0: v_fma_f32 v7, s3, v7, s2
  00d8: v_mov_b32_e32 v4, 0
  00dc: v_mov_b32_e32 v8, v3
  00e0: v_mov_b32_e32 v9, v3
  00e4: s_nop 0
L_00e8:
  00e8: s_mul_i32 s75, s83, 0x31c
  00f0: s_add_i32 s0, s75, 32
  00f4: s_add_i32 s30, s75, 60
  00f8: s_buffer_load_dwordx4 s[0:3], s[20:23], s0
  0100: s_buffer_load_dwordx8 s[8:15], s[20:23], s75
  0108: s_buffer_load_dwordx4 s[28:31], s[20:23], s30
  0110: s_waitcnt lgkmcnt(0)
  0114: v_subrev_f32_e32 v16, s1, v5
  0118: v_subrev_f32_e32 v17, s2, v6
  011c: s_add_i32 s1, s75, 76
  0124: v_subrev_f32_e32 v18, s3, v7
  0128: s_buffer_load_dword s74, s[20:23], s1
  0130: v_mul_legacy_f32_e32 v19, s8, v16
  0134: v_mul_legacy_f32_e32 v15, s9, v16
  0138: v_mul_legacy_f32_e32 v16, s10, v16
  013c: v_fmac_f32_e32 v19, s11, v17
  0140: v_fmac_f32_e32 v15, s12, v17
  0144: v_fmac_f32_e32 v16, s13, v17
  0148: v_mov_b32_e32 v17, 0
  014c: v_fmac_f32_e32 v19, s14, v18
  0150: v_fmac_f32_e32 v15, s15, v18
  0154: v_fmac_f32_e32 v16, s0, v18
  0158: v_cmp_ge_f32_e32 vcc, s28, v19
  015c: v_cmp_ge_f32_e64 s[2:3], s29, v15
  0164: s_mov_b32 null, 0
  0168: v_cmp_ge_f32_e64 s[0:1], s30, v16
  0170: s_and_b64 s[2:3], vcc, s[2:3]
  0174: s_and_b64 s[0:1], s[2:3], s[0:1]
  0178: s_and_saveexec_b64 s[4:5], s[0:1]
  017c: s_cbranch_execz 14                                   ; -> L_01b8
  0180: s_add_i32 s0, s75, 48
  0184: s_buffer_load_dwordx4 s[0:3], s[20:23], s0
  018c: s_waitcnt lgkmcnt(0)
  0190: v_cmp_le_f32_e32 vcc, s0, v19
  0194: s_mov_b32 null, 0
  0198: v_cmp_le_f32_e64 s[0:1], s1, v15
  01a0: v_cmp_le_f32_e64 s[2:3], s2, v16
  01a8: s_and_b64 s[0:1], vcc, s[0:1]
  01ac: s_and_b64 s[0:1], s[0:1], s[2:3]
  01b0: v_cndmask_b32_e64 v17, 0, -1, s[0:1]
L_01b8:
  01b8: s_mov_b64 exec, s[4:5]
  01bc: v_mov_b32_e32 v14, 0
  01c0: v_mov_b32_e32 v32, 0
  01c4: s_mov_b64 s[10:11], exec
  01c8: v_mov_b32_e32 v15, v14
  01cc: v_mov_b32_e32 v16, v14
  01d0: v_cmpx_eq_u32_e32 -1, v17
  01d4: s_cbranch_execz 0x8e8                                ; -> L_2578
  01d8: s_add_i32 s0, s75, 80
  01e0: s_waitcnt lgkmcnt(0)
  01e4: s_cmp_lg_u32 s74, 4
  01e8: s_buffer_load_dwordx2 s[50:51], s[20:23], s0
  01f0: s_cbranch_scc1 59                                    ; -> L_02e0
  01f4: s_nop 0
  01f8: s_add_i32 s1, s75, s7
  01fc: s_add_i32 s0, s75, s66
  0200: s_buffer_load_dword s2, s[20:23], s1
  0208: s_add_i32 s1, s75, s67
  020c: s_buffer_load_dword s3, s[20:23], s0
  0214: s_buffer_load_dword s4, s[20:23], s1
  021c: s_waitcnt lgkmcnt(0)
  0220: s_mov_b32 null, 0
  0224: v_cmp_lt_f32_e64 s[0:1], s51, 0
  022c: s_and_b64 vcc, exec, s[0:1]
  0230: v_subrev_f32_e32 v19, s2, v5
  0234: v_subrev_f32_e32 v18, s3, v6
  0238: v_subrev_f32_e32 v17, s4, v7
  023c: s_cbranch_vccz 0xa0                                  ; -> L_04c0
  0240: s_add_i32 s0, s75, s68
  0244: v_mul_legacy_f32_e32 v23, v19, v19
  0248: s_buffer_load_dword s0, s[20:23], s0
  0250: s_add_i32 s75, s75, s69
  0254: v_mov_b32_e32 v32, -1
  0258: v_fmac_f32_e32 v23, v18, v18
  025c: v_fmac_f32_e32 v23, v17, v17
  0260: v_sqrt_f32_e32 v15, v23
  0264: v_rsq_f32_e32 v20, v23
  0268: s_waitcnt lgkmcnt(0)
  026c: v_rcp_f32_e32 v16, s0
  0270: s_buffer_load_dword s0, s[20:23], s75
  0278: v_cmp_lt_f32_e32 vcc, 0x3727c5ac, v15                ; 0x3727c5ac=1e-05f
  0280: v_mul_legacy_f32_e32 v14, v17, v20
  0284: v_mul_legacy_f32_e32 v18, v18, v20
  0288: v_mul_legacy_f32_e32 v16, v15, v16
  028c: v_mul_legacy_f32_e32 v15, v19, v20
  0290: v_cndmask_b32_e32 v17, 0, v18, vcc
  0294: v_cndmask_b32_e32 v14, 0, v14, vcc
  0298: v_mul_legacy_f32_e64 v16, v16, v16 clamp
  02a0: v_cndmask_b32_e32 v15, 0, v15, vcc
  02a4: v_fma_f32 v16, -v16, s50, 1.0
  02ac: s_waitcnt lgkmcnt(0)
  02b0: v_mul_legacy_f32_e32 v16, s0, v16
  02b4: v_mul_legacy_f32_e32 v14, v14, v16
  02b8: v_mul_legacy_f32_e32 v15, v15, v16
  02bc: v_mul_legacy_f32_e32 v17, v17, v16
  02c0: v_mul_legacy_f32_e64 v14, v14, |s51|
  02c8: v_mul_legacy_f32_e64 v16, v15, |s51|
  02d0: v_mul_legacy_f32_e64 v15, v17, |s51|
  02d8: s_branch 0x8a7                                       ; -> L_2578
  02dc: s_nop 0
L_02e0:
  02e0: s_add_i32 s0, s75, 88
  02e8: s_cmp_lg_u32 s74, 2
  02ec: s_buffer_load_dword s0, s[20:23], s0
  02f4: s_cbranch_scc1 0xa8                                  ; -> L_0598
  02f8: s_waitcnt lgkmcnt(0)
  02fc: s_lshl_b32 s62, s0, 6
  0300: s_add_i32 s0, s75, s66
  0304: s_add_i32 s2, s62, s66
  0308: s_add_i32 s1, s62, s7
  030c: s_add_i32 s2, s75, s2
  0310: s_add_i32 s1, s75, s1
  0314: s_buffer_load_dword s64, s[20:23], s2
  031c: s_buffer_load_dword s76, s[20:23], s0
  0324: s_buffer_load_dword s63, s[20:23], s1
  032c: s_add_i32 s1, s75, s7
  0330: s_add_i32 s0, s62, s67
  0334: s_buffer_load_dword s77, s[20:23], s1
  033c: s_add_i32 s0, s75, s0
  0340: s_add_i32 s1, s75, s67
  0344: s_buffer_load_dword s65, s[20:23], s0
  034c: s_buffer_load_dword s78, s[20:23], s1
  0354: v_mov_b32_e32 v32, 0
  0358: v_mov_b32_e32 v14, 0
  035c: s_waitcnt lgkmcnt(0)
  0360: v_sub_f32_e64 v17, s64, s76
  0368: v_sub_f32_e64 v16, s63, s77
  0370: v_mul_legacy_f32_e32 v19, v17, v17
  0374: v_sub_f32_e64 v15, s65, s78
  037c: v_fmac_f32_e32 v19, v16, v16
  0380: v_fmac_f32_e32 v19, v15, v15
  0384: v_cmp_gt_f32_e32 vcc, 0x3dcccccd, v19                ; 0x3dcccccd=0.1f
  038c: s_and_b64 vcc, exec, vcc
  0390: s_cbranch_vccnz 0x91                                 ; -> L_05d8
  0394: s_nop 0
  0398: v_rsq_f32_e32 v14, v19
  039c: v_add_f32_e64 v24, s64, s76
  03a4: v_add_f32_e64 v23, s63, s77
  03ac: v_add_f32_e64 v25, s65, s78
  03b4: s_add_i32 s0, s75, s70
  03b8: v_fma_f32 v20, v24, 0.5, -s76
  03c0: v_fma_f32 v21, v23, 0.5, -s77
  03c8: s_buffer_load_dwordx4 s[12:15], s[20:23], s0
  03d0: v_fma_f32 v22, v25, 0.5, -s78
  03d8: v_mul_legacy_f32_e32 v17, v14, v17
  03dc: v_mul_legacy_f32_e32 v18, v14, v16
  03e0: s_add_i32 s0, s75, s71
  03e4: s_buffer_load_dwordx4 s[32:35], s[20:23], s0
  03ec: v_mul_legacy_f32_e32 v16, v20, v17
  03f0: v_mul_legacy_f32_e32 v20, v14, v15
  03f4: v_mul_legacy_f32_e32 v14, v18, v18
  03f8: v_fmac_f32_e32 v16, v21, v18
  03fc: v_fmac_f32_e32 v14, v17, v17
  0400: v_fmac_f32_e32 v16, v22, v20
  0404: v_rsq_f32_e32 v21, v14
  0408: v_cmp_le_f32_e32 vcc, 0, v16
  040c: v_cndmask_b32_e64 v15, -1.0, 1.0, vcc
  0414: v_cmp_lt_f32_e32 vcc, 0x3a83126f, v14                ; 0x3a83126f=0.001f
  041c: s_waitcnt lgkmcnt(0)
  0420: v_mul_legacy_f32_e32 v16, s14, v15
  0424: v_mul_legacy_f32_e32 v22, s12, v15
  0428: v_mul_legacy_f32_e32 v15, s13, v15
  042c: v_mul_legacy_f32_e32 v26, v16, v18
  0430: v_mul_legacy_f32_e32 v28, v15, v20
  0434: v_fma_f32 v27, v22, v20, -v26
  043c: v_mul_legacy_f32_e32 v22, v22, v17
  0440: v_fma_f32 v30, v16, v17, -v28
  0448: v_mul_legacy_f32_e32 v26, v21, v17
  044c: v_mul_legacy_f32_e64 v21, v21, -v18
  0454: v_mul_legacy_f32_e32 v32, v27, v27
  0458: v_fma_f32 v31, v15, v18, -v22
  0460: v_mul_legacy_f32_e32 v16, 0.5, v24
  0464: v_mul_legacy_f32_e32 v15, 0.5, v25
  0468: v_cndmask_b32_e32 v22, 0, v21, vcc
  046c: v_fmac_f32_e32 v32, v30, v30
  0470: v_cndmask_b32_e32 v21, 1.0, v26, vcc
  0474: v_mul_legacy_f32_e32 v14, v22, v18
  0478: v_fmac_f32_e32 v32, v31, v31
  047c: v_mul_legacy_f32_e32 v28, v22, v20
  0480: v_mul_legacy_f32_e64 v29, v20, -v21
  0488: v_fma_f32 v26, v21, v17, -v14
  0490: v_cmp_ge_f32_e32 vcc, 0x3a83126f, v32                ; 0x3a83126f=0.001f
  0498: v_mul_legacy_f32_e32 v14, 0.5, v23
  049c: s_and_b64 vcc, exec, vcc
  04a0: s_cbranch_vccnz 0x4b7                                ; -> L_1780
  04a4: s_nop 0
  04a8: v_rsq_f32_e32 v33, v32
  04ac: v_mul_legacy_f32_e32 v32, v33, v30
  04b0: v_mul_legacy_f32_e32 v30, v33, v27
  04b4: v_mul_legacy_f32_e32 v27, v33, v31
  04b8: s_branch 0x4b5                                       ; -> L_1790
  04bc: s_nop 0
L_04c0:
  04c0: s_add_i32 s0, s75, s70
  04c4: v_mov_b32_e32 v14, 0
  04c8: s_buffer_load_dwordx4 s[0:3], s[20:23], s0
  04d0: v_mov_b32_e32 v32, 0
  04d4: v_mov_b32_e32 v15, v14
  04d8: v_mov_b32_e32 v16, v14
  04dc: s_waitcnt lgkmcnt(0)
  04e0: v_mul_legacy_f32_e32 v20, s1, v18
  04e4: v_fmac_f32_e32 v20, s0, v19
  04e8: s_mov_b64 s[0:1], exec
  04ec: v_fmac_f32_e32 v20, s2, v17
  04f0: v_cmpx_le_f32_e32 0, v20
  04f4: s_cbranch_execz 38                                   ; -> L_0590
  04f8: s_add_i32 s2, s75, s68
  04fc: v_mul_legacy_f32_e32 v23, v19, v19
  0500: s_buffer_load_dword s2, s[20:23], s2
  0508: s_add_i32 s75, s75, s69
  050c: v_mov_b32_e32 v32, -1
  0510: v_fmac_f32_e32 v23, v18, v18
  0514: v_fmac_f32_e32 v23, v17, v17
  0518: v_sqrt_f32_e32 v15, v23
  051c: v_rsq_f32_e32 v20, v23
  0520: s_waitcnt lgkmcnt(0)
  0524: v_rcp_f32_e32 v16, s2
  0528: s_buffer_load_dword s2, s[20:23], s75
  0530: v_cmp_lt_f32_e32 vcc, 0x3727c5ac, v15                ; 0x3727c5ac=1e-05f
  0538: v_mul_legacy_f32_e32 v14, v17, v20
  053c: v_mul_legacy_f32_e32 v18, v18, v20
  0540: v_mul_legacy_f32_e32 v16, v15, v16
  0544: v_mul_legacy_f32_e32 v15, v19, v20
  0548: v_cndmask_b32_e32 v17, 0, v18, vcc
  054c: v_cndmask_b32_e32 v14, 0, v14, vcc
  0550: v_mul_legacy_f32_e64 v16, v16, v16 clamp
  0558: v_cndmask_b32_e32 v15, 0, v15, vcc
  055c: v_fma_f32 v16, -v16, s50, 1.0
  0564: s_waitcnt lgkmcnt(0)
  0568: v_mul_legacy_f32_e32 v16, s2, v16
  056c: v_mul_legacy_f32_e32 v14, v14, v16
  0570: v_mul_legacy_f32_e32 v15, v15, v16
  0574: v_mul_legacy_f32_e32 v17, v17, v16
  0578: v_mul_legacy_f32_e64 v14, v14, |s51|
  0580: v_mul_legacy_f32_e64 v16, v15, |s51|
  0588: v_mul_legacy_f32_e64 v15, v17, |s51|
L_0590:
  0590: s_mov_b64 exec, s[0:1]
  0594: s_branch 0x7f8                                       ; -> L_2578
L_0598:
  0598: v_mov_b32_e32 v14, 0
  059c: v_mov_b32_e32 v32, 0
  05a0: s_waitcnt lgkmcnt(0)
  05a4: s_add_i32 s84, s0, -1
  05a8: s_cmp_lt_i32 s84, 0
  05ac: s_cbranch_scc1 10                                    ; -> L_05d8
  05b0: v_mul_legacy_f32_e64 v14, 0x3f490fdb, s51            ; 0x3f490fdb=0.7853982f
  05bc: s_mov_b64 s[52:53], exec
  05c0: s_mov_b64 s[54:55], exec
  05c4: v_readfirstlane_b32 s85, v14
  05c8: v_mov_b32_e32 v14, 0
  05cc: v_mov_b32_e32 v15, v14
  05d0: v_mov_b32_e32 v16, v14
  05d4: s_branch 6                                           ; -> L_05f0
L_05d8:
  05d8: v_mov_b32_e32 v15, v14
  05dc: v_mov_b32_e32 v16, v14
  05e0: s_branch 0x7e5                                       ; -> L_2578
  05e4: s_nop 0
L_05e8:
  05e8: s_add_i32 s84, s84, -1
  05ec: s_nop 0
L_05f0:
  05f0: s_lshl_b32 s76, s84, 6
  05f4: v_mov_b32_e32 v27, 0
  05f8: s_add_i32 s2, s76, 0xb8
  0600: s_add_i32 s1, s76, s66
  0604: s_add_i32 s2, s75, s2
  0608: s_add_i32 s0, s76, 0xa8
  0610: s_buffer_load_dword s77, s[20:23], s2
  0618: s_add_i32 s2, s75, s1
  061c: s_add_i32 s0, s75, s0
  0620: s_buffer_load_dword s80, s[20:23], s2
  0628: s_add_i32 s1, s76, s7
  062c: s_buffer_load_dword s78, s[20:23], s0
  0634: s_add_i32 s1, s75, s1
  0638: s_add_i32 s0, s76, 0xc8
  0640: s_buffer_load_dword s81, s[20:23], s1
  0648: s_add_i32 s1, s76, s67
  064c: s_add_i32 s0, s75, s0
  0650: s_add_i32 s1, s75, s1
  0654: s_buffer_load_dword s79, s[20:23], s0
  065c: s_buffer_load_dword s82, s[20:23], s1
  0664: s_waitcnt lgkmcnt(0)
  0668: v_sub_f32_e64 v20, s77, s80
  0670: v_sub_f32_e64 v18, s78, s81
  0678: v_mul_legacy_f32_e32 v19, v20, v20
  067c: v_sub_f32_e64 v17, s79, s82
  0684: v_fmac_f32_e32 v19, v18, v18
  0688: v_fmac_f32_e32 v19, v17, v17
  068c: v_cmp_gt_f32_e32 vcc, 0x3dcccccd, v19                ; 0x3dcccccd=0.1f
  0694: s_and_b64 vcc, exec, vcc
  0698: s_cbranch_vccnz 0x42d                                ; -> L_1750
  069c: s_nop 0
  06a0: v_rsq_f32_e32 v23, v19
  06a4: v_add_f32_e64 v22, s77, s80
  06ac: v_add_f32_e64 v21, s78, s81
  06b4: s_add_i32 s0, s76, s70
  06b8: s_add_i32 s0, s75, s0
  06bc: v_fma_f32 v25, v22, 0.5, -s80
  06c4: s_buffer_load_dwordx4 s[12:15], s[20:23], s0
  06cc: s_add_i32 s0, s76, s71
  06d0: v_mul_legacy_f32_e32 v28, 0.5, v22
  06d4: v_mul_legacy_f32_e32 v24, v23, v20
  06d8: v_mul_legacy_f32_e32 v18, v23, v18
  06dc: v_mul_legacy_f32_e32 v17, v23, v17
  06e0: v_add_f32_e64 v20, s79, s82
  06e8: s_add_i32 s0, s75, s0
  06ec: v_readfirstlane_b32 s86, v24
  06f0: v_readfirstlane_b32 s87, v18
  06f4: v_fma_f32 v24, v21, 0.5, -s81
  06fc: v_readfirstlane_b32 s88, v17
  0700: v_fma_f32 v23, v20, 0.5, -s82
  0708: v_mul_legacy_f32_e32 v18, s86, v25
  070c: v_mul_legacy_f32_e64 v17, s87, s87
  0714: s_buffer_load_dwordx4 s[32:35], s[20:23], s0
  071c: v_fmac_f32_e32 v18, s87, v24
  0720: v_fmac_f32_e64 v17, s86, s86
  0728: v_fmac_f32_e32 v18, s88, v23
  072c: v_rsq_f32_e32 v24, v17
  0730: v_cmp_le_f32_e32 vcc, 0, v18
  0734: v_cndmask_b32_e64 v18, -1.0, 1.0, vcc
  073c: v_cmp_lt_f32_e32 vcc, 0x3a83126f, v17                ; 0x3a83126f=0.001f
  0744: s_waitcnt lgkmcnt(0)
  0748: v_mul_legacy_f32_e32 v23, s14, v18
  074c: v_mul_legacy_f32_e32 v25, s12, v18
  0750: v_mul_legacy_f32_e32 v18, s13, v18
  0754: v_mul_legacy_f32_e32 v26, s87, v23
  0758: v_mul_legacy_f32_e32 v27, s88, v18
  075c: v_fma_f32 v29, v25, s88, -v26
  0764: v_mul_legacy_f32_e32 v25, s86, v25
  0768: v_fma_f32 v30, v23, s86, -v27
  0770: v_mul_legacy_f32_e32 v26, s86, v24
  0774: v_mul_legacy_f32_e64 v24, v24, -s87
  077c: v_mul_legacy_f32_e32 v32, v29, v29
  0780: v_fma_f32 v31, v18, s87, -v25
  0788: v_mul_legacy_f32_e32 v27, 0.5, v21
  078c: v_cndmask_b32_e32 v17, 1.0, v26, vcc
  0790: v_cndmask_b32_e32 v18, 0, v24, vcc
  0794: v_fmac_f32_e32 v32, v30, v30
  0798: v_mul_legacy_f32_e32 v26, 0.5, v20
  079c: v_mul_legacy_f32_e64 v25, s88, -v17
  07a4: v_mul_legacy_f32_e32 v23, s87, v18
  07a8: v_fmac_f32_e32 v32, v31, v31
  07ac: v_mul_legacy_f32_e32 v24, s88, v18
  07b0: v_fma_f32 v23, v17, s86, -v23
  07b8: v_cmp_ge_f32_e32 vcc, 0x3a83126f, v32                ; 0x3a83126f=0.001f
  07c0: s_and_b64 vcc, exec, vcc
  07c4: s_cbranch_vccnz 6                                    ; -> L_07e0
  07c8: v_rsq_f32_e32 v33, v32
  07cc: v_mul_legacy_f32_e32 v32, v33, v30
  07d0: v_mul_legacy_f32_e32 v30, v33, v29
  07d4: v_mul_legacy_f32_e32 v29, v33, v31
  07d8: s_branch 5                                           ; -> L_07f0
  07dc: s_nop 0
L_07e0:
  07e0: v_mov_b32_e32 v29, s34
  07e4: v_mov_b32_e32 v30, s33
  07e8: v_mov_b32_e32 v32, s32
  07ec: s_nop 0
L_07f0:
  07f0: s_add_i32 s0, s76, s72
  07f4: v_mul_legacy_f32_e32 v31, s32, v32
  07f8: s_add_i32 s0, s75, s0
  07fc: s_add_i32 s40, s76, 0x9c
  0804: s_buffer_load_dwordx4 s[36:39], s[20:23], s0
  080c: v_fmac_f32_e32 v31, s33, v30
  0810: v_fmac_f32_e32 v31, s34, v29
  0814: v_rcp_f32_e32 v33, v31
  0818: v_cmp_gt_f32_e64 s[2:3], 0, v31
  0820: s_waitcnt lgkmcnt(0)
  0824: v_mul_legacy_f32_e32 v32, s36, v32
  0828: v_fmac_f32_e32 v32, s37, v30
  082c: v_fmac_f32_e32 v32, s38, v29
  0830: v_mul_legacy_f32_e32 v29, v32, v33
  0834: v_cmp_gt_f32_e64 s[4:5], 0, v32
  083c: v_rcp_f32_e64 v33, |v29|
  0844: v_and_b32_e32 v30, 0x7fffffff, v29
  084c: v_cmp_nle_f32_e64 vcc, |v29|, 1.0
  0854: s_mov_b32 null, 0
  0858: v_cmp_nle_f32_e64 s[0:1], |v29|, 1.0
  0860: v_cndmask_b32_e32 v30, v30, v33, vcc
  0864: v_cmp_nle_f32_e32 vcc, 0, v29
  0868: v_mul_f32_e32 v33, v30, v30
  086c: v_fma_f32 v34, 0x3caaae5f, v33, s73                  ; 0x3caaae5f=0.0208351f
  0878: v_fma_f32 v34, v34, v33, 0x3e3876e2                  ; 0x3e3876e2=0.180141f
  0884: v_fma_f32 v34, v34, v33, 0xbea91d04                  ; 0xbea91d04=-0.3302995f
  0890: v_fma_f32 v33, v34, v33, 0x3f7ff738                  ; 0x3f7ff738=0.999866f
  089c: v_mul_f32_e32 v34, v30, v33
  08a0: v_fma_f32 v30, -v30, v33, 0x3fc90fdb                 ; 0x3fc90fdb=1.570796f
  08ac: v_cndmask_b32_e64 v30, v34, v30, s[0:1]
  08b4: v_cmp_le_f32_e64 s[0:1], 0, v32
  08bc: v_cndmask_b32_e64 v29, v30, -v30, vcc
  08c4: s_and_b64 s[8:9], s[2:3], s[0:1]
  08c8: s_and_b64 s[2:3], s[2:3], s[4:5]
  08cc: v_cmp_eq_f32_e32 vcc, 0, v31
  08d0: v_add_f32_e32 v30, 0x40490fdb, v29                   ; 0x40490fdb=3.141593f
  08d8: v_add_f32_e32 v33, 0xc0490fdb, v29                   ; 0xc0490fdb=-3.141593f
  08e0: s_and_b64 s[0:1], vcc, s[0:1]
  08e4: v_cndmask_b32_e64 v29, v29, v30, s[8:9]
  08ec: v_cndmask_b32_e64 v29, v29, v33, s[2:3]
  08f4: s_and_b64 s[2:3], vcc, s[4:5]
  08f8: v_sub_f32_e32 v29, 0xbfc90fdb, v29                   ; 0xbfc90fdb=-1.570796f
  0900: v_cndmask_b32_e64 v29, v29, 0, s[2:3]
  0908: v_cndmask_b32_e64 v32, v29, 0xc0490fdb, s[0:1]       ; 0xc0490fdb=-3.141593f
  0914: s_add_i32 s0, s76, s68
  0918: s_add_i32 s0, s75, s0
  091c: v_mul_legacy_f32_e32 v29, 0x3da2f983, v32            ; 0x3da2f983=0.07957747f
  0924: s_buffer_load_dwordx2 s[58:59], s[20:23], s0
  092c: v_trunc_f32_e32 v29, v29
  0930: v_fma_f32 v29, 0x3da2f983, v32, -v29                 ; 0x3da2f983=0.07957747f
  093c: v_sin_f32_e32 v30, v29
  0940: v_cos_f32_e32 v29, v29
  0944: s_waitcnt lgkmcnt(0)
  0948: s_mov_b32 null, 0
  094c: v_cmp_eq_f32_e64 s[0:1], s58, s59
  0954: v_cmp_lg_f32_e64 s[60:61], s58, s59
  095c: v_mul_legacy_f32_e32 v31, s12, v30
  0960: v_mul_legacy_f32_e32 v33, s13, v30
  0964: v_mul_legacy_f32_e32 v30, s14, v30
  0968: s_and_b64 vcc, exec, s[0:1]
  096c: v_mul_legacy_f32_e32 v35, s34, v31
  0970: v_mul_legacy_f32_e32 v36, s32, v33
  0974: v_mul_legacy_f32_e32 v34, s33, v30
  0978: v_fma_f32 v35, v30, s32, -v35
  0980: v_fma_f32 v36, v31, s33, -v36
  0988: v_fma_f32 v34, v33, s34, -v34
  0990: v_fmac_f32_e32 v35, s33, v29
  0994: v_fmac_f32_e32 v36, s34, v29
  0998: v_fmac_f32_e32 v34, s32, v29
  099c: v_mul_legacy_f32_e32 v29, v35, v30
  09a0: v_fma_f32 v29, v36, v33, -v29
  09a8: v_mul_legacy_f32_e32 v33, v34, v33
  09ac: v_mul_legacy_f32_e32 v36, v36, v31
  09b0: v_fma_f32 v29, 2.0, v29, s32
  09b8: v_fma_f32 v33, v35, v31, -v33
  09c0: v_fma_f32 v30, v34, v30, -v36
  09c8: v_fma_f32 v31, 2.0, v30, s33
  09d0: v_fma_f32 v30, 2.0, v33, s34
  09d8: v_mov_b32_e32 v33, s58
  09dc: s_cbranch_vccnz 14                                   ; -> L_0a18
  09e0: v_mul_legacy_f32_e32 v33, 0.15915494, v32
  09e4: v_trunc_f32_e32 v33, v33
  09e8: v_fma_f32 v32, v32, 0.15915494, -v33
  09f0: v_cos_f32_e32 v33, v32
  09f4: v_sin_f32_e32 v32, v32
  09f8: v_mul_legacy_f32_e32 v33, s59, v33
  09fc: v_mul_legacy_f32_e32 v32, s58, v32
  0a00: v_mul_legacy_f32_e32 v33, v33, v33
  0a04: v_fmac_f32_e32 v33, v32, v32
  0a08: v_rsq_f32_e32 v32, v33
  0a0c: v_mul_legacy_f32_e64 v33, s59, s58
  0a14: v_mul_legacy_f32_e32 v33, v33, v32
L_0a18:
  0a18: v_subrev_f32_e32 v32, s77, v28
  0a1c: v_subrev_f32_e32 v34, s78, v27
  0a20: s_add_i32 s0, s76, 0xac
  0a28: v_subrev_f32_e32 v35, s79, v26
  0a2c: s_add_i32 s0, s75, s0
  0a30: v_mul_legacy_f32_e32 v32, s86, v32
  0a34: s_buffer_load_dwordx4 s[28:31], s[20:23], s0
  0a3c: v_sub_f32_e32 v38, s15, v28
  0a40: s_add_i32 s0, s75, s40
  0a44: v_sub_f32_e32 v39, s35, v27
  0a48: v_fmac_f32_e32 v32, s87, v34
  0a4c: s_buffer_load_dwordx4 s[40:43], s[20:23], s0
  0a54: v_fmac_f32_e32 v38, v33, v31
  0a58: v_fmac_f32_e32 v39, v33, v29
  0a5c: v_fmac_f32_e32 v32, s88, v35
  0a60: v_mul_legacy_f32_e32 v29, s86, v38
  0a64: v_cmp_le_f32_e32 vcc, 0, v32
  0a68: v_fmac_f32_e32 v29, s87, v39
  0a6c: v_cndmask_b32_e64 v32, -1.0, 1.0, vcc
  0a74: s_waitcnt lgkmcnt(0)
  0a78: v_mul_legacy_f32_e32 v34, s30, v32
  0a7c: v_mul_legacy_f32_e32 v35, s28, v32
  0a80: v_mul_legacy_f32_e32 v36, s29, v32
  0a84: v_mul_legacy_f32_e32 v32, s87, v34
  0a88: v_mul_legacy_f32_e32 v31, s86, v35
  0a8c: v_mul_legacy_f32_e32 v37, s88, v36
  0a90: v_fma_f32 v32, v35, s88, -v32
  0a98: v_fma_f32 v31, v36, s87, -v31
  0aa0: v_fma_f32 v34, v34, s86, -v37
  0aa8: v_sub_f32_e32 v36, s39, v26
  0aac: v_mul_legacy_f32_e32 v35, v32, v32
  0ab0: v_fmac_f32_e32 v36, v33, v30
  0ab4: v_fmac_f32_e32 v35, v34, v34
  0ab8: v_fmac_f32_e32 v29, s88, v36
  0abc: v_fmac_f32_e32 v35, v31, v31
  0ac0: v_cmp_ge_f32_e32 vcc, 0x3a83126f, v35                ; 0x3a83126f=0.001f
  0ac8: s_and_b64 vcc, exec, vcc
  0acc: s_cbranch_vccnz 6                                    ; -> L_0ae8
  0ad0: v_rsq_f32_e32 v30, v35
  0ad4: v_mul_legacy_f32_e32 v33, v30, v34
  0ad8: v_mul_legacy_f32_e32 v32, v30, v32
  0adc: v_mul_legacy_f32_e32 v30, v30, v31
  0ae0: s_branch 5                                           ; -> L_0af8
  0ae4: s_nop 0
L_0ae8:
  0ae8: v_mov_b32_e32 v30, s42
  0aec: v_mov_b32_e32 v32, s41
  0af0: v_mov_b32_e32 v33, s40
  0af4: s_nop 0
L_0af8:
  0af8: s_add_i32 s0, s76, 0xbc
  0b00: v_mul_legacy_f32_e32 v31, s40, v33
  0b04: s_add_i32 s0, s75, s0
  0b08: s_buffer_load_dwordx4 s[44:47], s[20:23], s0
  0b10: v_fmac_f32_e32 v31, s41, v32
  0b14: v_fmac_f32_e32 v31, s42, v30
  0b18: v_rcp_f32_e32 v34, v31
  0b1c: v_cmp_gt_f32_e64 s[2:3], 0, v31
  0b24: s_waitcnt lgkmcnt(0)
  0b28: v_mul_legacy_f32_e32 v33, s44, v33
  0b2c: v_fmac_f32_e32 v33, s45, v32
  0b30: v_fmac_f32_e32 v33, s46, v30
  0b34: v_mul_legacy_f32_e32 v30, v33, v34
  0b38: v_cmp_gt_f32_e64 s[4:5], 0, v33
  0b40: v_rcp_f32_e64 v34, |v30|
  0b48: v_and_b32_e32 v32, 0x7fffffff, v30
  0b50: v_cmp_nle_f32_e64 vcc, |v30|, 1.0
  0b58: s_mov_b32 null, 0
  0b5c: v_cmp_nle_f32_e64 s[0:1], |v30|, 1.0
  0b64: v_cndmask_b32_e32 v32, v32, v34, vcc
  0b68: v_cmp_nle_f32_e32 vcc, 0, v30
  0b6c: v_mul_f32_e32 v34, v32, v32
  0b70: v_fma_f32 v35, 0x3caaae5f, v34, s73                  ; 0x3caaae5f=0.0208351f
  0b7c: v_fma_f32 v35, v35, v34, 0x3e3876e2                  ; 0x3e3876e2=0.180141f
  0b88: v_fma_f32 v35, v35, v34, 0xbea91d04                  ; 0xbea91d04=-0.3302995f
  0b94: v_fma_f32 v34, v35, v34, 0x3f7ff738                  ; 0x3f7ff738=0.999866f
  0ba0: v_mul_f32_e32 v35, v32, v34
  0ba4: v_fma_f32 v32, -v32, v34, 0x3fc90fdb                 ; 0x3fc90fdb=1.570796f
  0bb0: v_cndmask_b32_e64 v32, v35, v32, s[0:1]
  0bb8: v_cmp_le_f32_e64 s[0:1], 0, v33
  0bc0: v_cndmask_b32_e64 v30, v32, -v32, vcc
  0bc8: s_and_b64 s[8:9], s[2:3], s[0:1]
  0bcc: s_and_b64 s[2:3], s[2:3], s[4:5]
  0bd0: v_cmp_eq_f32_e32 vcc, 0, v31
  0bd4: v_add_f32_e32 v32, 0x40490fdb, v30                   ; 0x40490fdb=3.141593f
  0bdc: v_add_f32_e32 v34, 0xc0490fdb, v30                   ; 0xc0490fdb=-3.141593f
  0be4: s_and_b64 s[0:1], vcc, s[0:1]
  0be8: v_cndmask_b32_e64 v30, v30, v32, s[8:9]
  0bf0: v_cndmask_b32_e64 v30, v30, v34, s[2:3]
  0bf8: s_and_b64 s[2:3], vcc, s[4:5]
  0bfc: v_sub_f32_e32 v30, 0xbfc90fdb, v30                   ; 0xbfc90fdb=-1.570796f
  0c04: v_cndmask_b32_e64 v30, v30, 0, s[2:3]
  0c0c: v_cndmask_b32_e64 v30, v30, 0xc0490fdb, s[0:1]       ; 0xc0490fdb=-3.141593f
  0c18: s_add_i32 s0, s76, 0xcc
  0c20: s_add_i32 s0, s75, s0
  0c24: v_mul_legacy_f32_e32 v31, 0x3da2f983, v30            ; 0x3da2f983=0.07957747f
  0c2c: s_buffer_load_dwordx2 s[62:63], s[20:23], s0
  0c34: v_trunc_f32_e32 v31, v31
  0c38: v_fma_f32 v31, 0x3da2f983, v30, -v31                 ; 0x3da2f983=0.07957747f
  0c44: v_sin_f32_e32 v32, v31
  0c48: v_cos_f32_e32 v31, v31
  0c4c: s_waitcnt lgkmcnt(0)
  0c50: s_mov_b32 null, 0
  0c54: v_cmp_eq_f32_e64 s[0:1], s62, s63
  0c5c: v_cmp_lg_f32_e64 s[64:65], s62, s63
  0c64: v_mul_legacy_f32_e32 v33, s28, v32
  0c68: v_mul_legacy_f32_e32 v34, s29, v32
  0c6c: v_mul_legacy_f32_e32 v32, s30, v32
  0c70: s_and_b64 vcc, exec, s[0:1]
  0c74: v_mul_legacy_f32_e32 v36, s42, v33
  0c78: v_mul_legacy_f32_e32 v37, s40, v34
  0c7c: v_mul_legacy_f32_e32 v35, s41, v32
  0c80: v_fma_f32 v36, v32, s40, -v36
  0c88: v_fma_f32 v37, v33, s41, -v37
  0c90: v_fma_f32 v35, v34, s42, -v35
  0c98: v_fmac_f32_e32 v36, s41, v31
  0c9c: v_fmac_f32_e32 v37, s42, v31
  0ca0: v_fmac_f32_e32 v35, s40, v31
  0ca4: v_mul_legacy_f32_e32 v31, v36, v32
  0ca8: v_fma_f32 v31, v37, v34, -v31
  0cb0: v_mul_legacy_f32_e32 v37, v37, v33
  0cb4: v_fma_f32 v37, v35, v32, -v37
  0cbc: v_mul_legacy_f32_e32 v32, v35, v34
  0cc0: v_fma_f32 v34, v36, v33, -v32
  0cc8: v_fma_f32 v32, 2.0, v31, s40
  0cd0: v_fma_f32 v33, 2.0, v37, s41
  0cd8: v_fma_f32 v31, 2.0, v34, s42
  0ce0: v_mov_b32_e32 v34, s62
  0ce4: s_cbranch_vccnz 14                                   ; -> L_0d20
  0ce8: v_mul_legacy_f32_e32 v34, 0.15915494, v30
  0cec: v_trunc_f32_e32 v34, v34
  0cf0: v_fma_f32 v30, v30, 0.15915494, -v34
  0cf8: v_cos_f32_e32 v34, v30
  0cfc: v_sin_f32_e32 v30, v30
  0d00: v_mul_legacy_f32_e32 v34, s63, v34
  0d04: v_mul_legacy_f32_e32 v30, s62, v30
  0d08: v_mul_legacy_f32_e32 v34, v34, v34
  0d0c: v_fmac_f32_e32 v34, v30, v30
  0d10: v_rsq_f32_e32 v30, v34
  0d14: v_mul_legacy_f32_e64 v34, s63, s62
  0d1c: v_mul_legacy_f32_e32 v34, v34, v30
L_0d20:
  0d20: v_sub_f32_e32 v28, s31, v28
  0d24: v_sub_f32_e32 v27, s43, v27
  0d28: v_sub_f32_e32 v26, s47, v26
  0d2c: s_mov_b64 s[56:57], exec
  0d30: v_fmac_f32_e32 v28, v34, v33
  0d34: v_fmac_f32_e32 v27, v34, v32
  0d38: v_fmac_f32_e32 v26, v34, v31
  0d3c: v_mul_legacy_f32_e32 v28, s86, v28
  0d40: v_fmac_f32_e32 v28, s87, v27
  0d44: v_fmac_f32_e32 v28, s88, v26
  0d48: v_sub_f32_e32 v26, v29, v28
  0d4c: v_add_f32_e32 v28, v28, v29
  0d50: v_mul_legacy_f32_e32 v29, s87, v5
  0d54: v_mul_legacy_f32_e32 v27, s86, v26
  0d58: v_mul_legacy_f32_e32 v30, s87, v26
  0d5c: v_mul_legacy_f32_e32 v26, s88, v26
  0d60: v_fmac_f32_e64 v22, v28, s86 div:2
  0d68: v_fmac_f32_e64 v21, v28, s87 div:2
  0d70: v_mul_legacy_f32_e32 v27, v27, v27
  0d74: v_fmac_f32_e32 v29, s86, v6
  0d78: v_fmac_f32_e64 v20, v28, s88 div:2
  0d80: v_fmac_f32_e32 v27, v30, v30
  0d84: v_fmac_f32_e32 v29, s88, v7
  0d88: v_fmac_f32_e32 v27, v26, v26
  0d8c: v_sqrt_f32_e32 v38, v27
  0d90: v_mul_legacy_f32_e32 v27, s86, v22
  0d94: v_mul_legacy_f32_e32 v39, 0.5, v38
  0d98: v_fmac_f32_e32 v27, s87, v21
  0d9c: v_fmac_f32_e32 v27, s88, v20
  0da0: v_sub_f32_e32 v26, v29, v27
  0da4: v_mov_b32_e32 v27, 0
  0da8: v_cmpx_le_f32_e64 |v26|, v39
  0db0: s_cbranch_execz 0x265                                ; -> L_1748
  0db4: s_nop 0
  0db8: v_sub_f32_e32 v27, v6, v22
  0dbc: v_mul_legacy_f32_e32 v31, v18, v22
  0dc0: v_mul_legacy_f32_e32 v32, v25, v22
  0dc4: v_mul_legacy_f32_e32 v33, v24, v5
  0dc8: v_sub_f32_e32 v28, v5, v21
  0dcc: v_fmac_f32_e64 v27, -v26, s86
  0dd4: v_sub_f32_e32 v29, v7, v20
  0dd8: v_fmac_f32_e32 v32, v24, v21
  0ddc: v_fmac_f32_e32 v33, v25, v6
  0de0: v_fmac_f32_e32 v31, v17, v21
  0de4: v_fmac_f32_e64 v28, -v26, s87
  0dec: v_mul_legacy_f32_e32 v30, v27, v27
  0df0: v_fmac_f32_e32 v32, v23, v20
  0df4: v_fmac_f32_e32 v33, v23, v7
  0df8: v_fma_f32 v24, v17, v5, -v31
  0e00: v_fmac_f32_e64 v29, -v26, s88
  0e08: v_fmac_f32_e32 v30, v28, v28
  0e0c: v_mov_b32_e32 v23, 0
  0e10: v_sub_f32_e32 v25, v33, v32
  0e14: v_fmac_f32_e32 v24, v18, v6
  0e18: s_mov_b64 s[0:1], exec
  0e1c: v_fmac_f32_e32 v30, v29, v29
  0e20: v_cmpx_lt_f32_e32 0x3a83126f, v30                    ; 0x3a83126f=0.001f
  0e28: v_rsq_f32_e32 v23, v30
  0e2c: v_mul_legacy_f32_e32 v17, v23, v28
  0e30: v_mul_legacy_f32_e32 v18, v23, v27
  0e34: v_mul_legacy_f32_e32 v23, v23, v29
  0e38: s_mov_b64 exec, s[0:1]
  0e3c: v_mul_legacy_f32_e32 v27, s32, v17
  0e40: v_mul_legacy_f32_e32 v29, s36, v17
  0e44: v_fmac_f32_e32 v27, s33, v18
  0e48: v_fmac_f32_e32 v29, s37, v18
  0e4c: v_fmac_f32_e32 v27, s34, v23
  0e50: v_fmac_f32_e32 v29, s38, v23
  0e54: v_rcp_f32_e32 v28, v27
  0e58: v_cmp_gt_f32_e64 s[0:1], 0, v27
  0e60: v_mul_legacy_f32_e32 v28, v29, v28
  0e64: v_rcp_f32_e64 v31, |v28|
  0e6c: v_and_b32_e32 v30, 0x7fffffff, v28
  0e74: v_cmp_nle_f32_e64 vcc, |v28|, 1.0
  0e7c: v_cndmask_b32_e32 v30, v30, v31, vcc
  0e80: v_mul_f32_e32 v31, v30, v30
  0e84: v_fma_f32 v32, 0x3caaae5f, v31, s73                  ; 0x3caaae5f=0.0208351f
  0e90: v_fma_f32 v32, v32, v31, 0x3e3876e2                  ; 0x3e3876e2=0.180141f
  0e9c: v_fma_f32 v32, v32, v31, 0xbea91d04                  ; 0xbea91d04=-0.3302995f
  0ea8: v_fma_f32 v31, v32, v31, 0x3f7ff738                  ; 0x3f7ff738=0.999866f
  0eb4: v_mul_f32_e32 v32, v30, v31
  0eb8: v_fma_f32 v30, -v30, v31, 0x3fc90fdb                 ; 0x3fc90fdb=1.570796f
  0ec4: v_cndmask_b32_e32 v30, v32, v30, vcc
  0ec8: v_cmp_nle_f32_e32 vcc, 0, v28
  0ecc: v_cndmask_b32_e64 v28, v30, -v30, vcc
  0ed4: v_cmp_le_f32_e32 vcc, 0, v29
  0ed8: v_add_f32_e32 v30, 0x40490fdb, v28                   ; 0x40490fdb=3.141593f
  0ee0: s_and_b64 s[2:3], s[0:1], vcc
  0ee4: v_cndmask_b32_e64 v30, v28, v30, s[2:3]
  0eec: v_cmp_gt_f32_e64 s[2:3], 0, v29
  0ef4: v_add_f32_e32 v28, 0xc0490fdb, v28                   ; 0xc0490fdb=-3.141593f
  0efc: s_and_b64 s[0:1], s[0:1], s[2:3]
  0f00: v_cndmask_b32_e64 v28, v30, v28, s[0:1]
  0f08: v_cmp_eq_f32_e64 s[0:1], 0, v27
  0f10: s_and_b64 s[2:3], s[0:1], s[2:3]
  0f14: s_and_b64 s[0:1], s[0:1], vcc
  0f18: v_cndmask_b32_e64 v27, v28, 0xbfc90fdb, s[2:3]       ; 0xbfc90fdb=-1.570796f
  0f24: s_andn2_b64 vcc, exec, s[60:61]
  0f28: v_cndmask_b32_e64 v27, v27, 0x3fc90fdb, s[0:1]       ; 0x3fc90fdb=1.570796f
  0f34: v_mul_legacy_f32_e64 v28, 0x3da2f983, -v27           ; 0x3da2f983=0.07957747f
  0f40: v_trunc_f32_e32 v28, v28
  0f44: v_fma_f32 v28, 0xbda2f983, v27, -v28                 ; 0xbda2f983=-0.07957747f
  0f50: v_sin_f32_e32 v29, v28
  0f54: v_cos_f32_e32 v35, v28
  0f58: v_mul_legacy_f32_e32 v30, s12, v29
  0f5c: v_mul_legacy_f32_e32 v32, s14, v29
  0f60: v_mul_legacy_f32_e32 v29, s13, v29
  0f64: v_mul_legacy_f32_e32 v31, s34, v30
  0f68: v_mul_legacy_f32_e32 v33, s33, v32
  0f6c: v_mul_legacy_f32_e32 v34, s32, v29
  0f70: v_fma_f32 v31, v32, s32, -v31
  0f78: v_fma_f32 v33, v29, s34, -v33
  0f80: v_fma_f32 v34, v30, s33, -v34
  0f88: v_fmac_f32_e32 v31, s33, v35
  0f8c: v_fmac_f32_e32 v33, s32, v35
  0f90: v_fmac_f32_e32 v34, s34, v35
  0f94: v_mul_legacy_f32_e32 v28, v34, v30
  0f98: v_fma_f32 v28, v33, v32, -v28
  0fa0: v_mul_legacy_f32_e32 v33, v33, v29
  0fa4: v_mul_legacy_f32_e32 v32, v31, v32
  0fa8: v_fma_f32 v28, 2.0, v28, s33
  0fb0: v_fma_f32 v30, v31, v30, -v33
  0fb8: v_fma_f32 v29, v34, v29, -v32
  0fc0: v_mov_b32_e32 v31, s58
  0fc4: v_fma_f32 v30, 2.0, v30, s34
  0fcc: v_fma_f32 v29, 2.0, v29, s32
  0fd4: s_cbranch_vccnz 16                                   ; -> L_1018
  0fd8: v_mul_legacy_f32_e64 v31, -v27, 0.15915494
  0fe0: v_trunc_f32_e32 v31, v31
  0fe4: v_fma_f32 v27, -v27, 0.15915494, -v31
  0fec: v_cos_f32_e32 v31, v27
  0ff0: v_sin_f32_e32 v27, v27
  0ff4: v_mul_legacy_f32_e32 v31, s59, v31
  0ff8: v_mul_legacy_f32_e32 v27, s58, v27
  0ffc: v_mul_legacy_f32_e32 v31, v31, v31
  1000: v_fmac_f32_e32 v31, v27, v27
  1004: v_rsq_f32_e32 v27, v31
  1008: v_mul_legacy_f32_e64 v31, s59, s58
  1010: v_mul_legacy_f32_e32 v31, v31, v27
  1014: s_nop 0
L_1018:
  1018: v_mul_legacy_f32_e32 v27, v31, v28
  101c: v_mul_legacy_f32_e32 v28, v31, v30
  1020: v_mul_legacy_f32_e32 v30, s40, v17
  1024: v_mul_legacy_f32_e32 v32, s44, v17
  1028: v_mul_legacy_f32_e32 v29, v31, v29
  102c: v_fmac_f32_e32 v30, s41, v18
  1030: v_fmac_f32_e32 v32, s45, v18
  1034: v_fmac_f32_e32 v30, s42, v23
  1038: v_fmac_f32_e32 v32, s46, v23
  103c: v_rcp_f32_e32 v31, v30
  1040: v_cmp_gt_f32_e64 s[2:3], 0, v30
  1048: v_cmp_le_f32_e64 s[0:1], 0, v32
  1050: v_cmp_gt_f32_e64 s[4:5], 0, v32
  1058: s_and_b64 s[8:9], s[2:3], s[0:1]
  105c: s_and_b64 s[2:3], s[2:3], s[4:5]
  1060: v_mul_legacy_f32_e32 v31, v32, v31
  1064: v_rcp_f32_e64 v34, |v31|
  106c: v_and_b32_e32 v33, 0x7fffffff, v31
  1074: v_cmp_nle_f32_e64 vcc, |v31|, 1.0
  107c: v_cndmask_b32_e32 v33, v33, v34, vcc
  1080: v_mul_f32_e32 v34, v33, v33
  1084: v_fma_f32 v35, 0x3caaae5f, v34, s73                  ; 0x3caaae5f=0.0208351f
  1090: v_fma_f32 v35, v35, v34, 0x3e3876e2                  ; 0x3e3876e2=0.180141f
  109c: v_fma_f32 v35, v35, v34, 0xbea91d04                  ; 0xbea91d04=-0.3302995f
  10a8: v_fma_f32 v34, v35, v34, 0x3f7ff738                  ; 0x3f7ff738=0.999866f
  10b4: v_mul_f32_e32 v35, v33, v34
  10b8: v_fma_f32 v33, -v33, v34, 0x3fc90fdb                 ; 0x3fc90fdb=1.570796f
  10c4: v_cndmask_b32_e32 v33, v35, v33, vcc
  10c8: v_cmp_nle_f32_e32 vcc, 0, v31
  10cc: v_cndmask_b32_e64 v31, v33, -v33, vcc
  10d4: v_cmp_eq_f32_e32 vcc, 0, v30
  10d8: v_add_f32_e32 v33, 0x40490fdb, v31                   ; 0x40490fdb=3.141593f
  10e0: v_add_f32_e32 v34, 0xc0490fdb, v31                   ; 0xc0490fdb=-3.141593f
  10e8: s_and_b64 s[0:1], vcc, s[0:1]
  10ec: v_cndmask_b32_e64 v30, v31, v33, s[8:9]
  10f4: v_cndmask_b32_e64 v30, v30, v34, s[2:3]
  10fc: s_and_b64 s[2:3], vcc, s[4:5]
  1100: s_andn2_b64 vcc, exec, s[64:65]
  1104: v_cndmask_b32_e64 v30, v30, 0xbfc90fdb, s[2:3]       ; 0xbfc90fdb=-1.570796f
  1110: v_cndmask_b32_e64 v30, v30, 0x3fc90fdb, s[0:1]       ; 0x3fc90fdb=1.570796f
  111c: v_mul_legacy_f32_e64 v31, 0x3da2f983, -v30           ; 0x3da2f983=0.07957747f
  1128: v_trunc_f32_e32 v31, v31
  112c: v_fma_f32 v31, 0xbda2f983, v30, -v31                 ; 0xbda2f983=-0.07957747f
  1138: v_sin_f32_e32 v32, v31
  113c: v_cos_f32_e32 v31, v31
  1140: v_mul_legacy_f32_e32 v33, s28, v32
  1144: v_mul_legacy_f32_e32 v34, s29, v32
  1148: v_mul_legacy_f32_e32 v32, s30, v32
  114c: v_mul_legacy_f32_e32 v36, s42, v33
  1150: v_mul_legacy_f32_e32 v37, s40, v34
  1154: v_mul_legacy_f32_e32 v35, s41, v32
  1158: v_fma_f32 v36, v32, s40, -v36
  1160: v_fma_f32 v37, v33, s41, -v37
  1168: v_fma_f32 v35, v34, s42, -v35
  1170: v_fmac_f32_e32 v36, s41, v31
  1174: v_fmac_f32_e32 v37, s42, v31
  1178: v_fmac_f32_e32 v35, s40, v31
  117c: v_mul_legacy_f32_e32 v31, v36, v32
  1180: v_fma_f32 v31, v37, v34, -v31
  1188: v_mul_legacy_f32_e32 v34, v35, v34
  118c: v_mul_legacy_f32_e32 v37, v37, v33
  1190: v_fma_f32 v34, v36, v33, -v34
  1198: v_fma_f32 v32, v35, v32, -v37
  11a0: v_fma_f32 v33, 2.0, v31, s40
  11a8: v_fma_f32 v31, 2.0, v34, s42
  11b0: v_fma_f32 v32, 2.0, v32, s41
  11b8: v_mov_b32_e32 v34, s62
  11bc: s_cbranch_vccnz 16                                   ; -> L_1200
  11c0: v_mul_legacy_f32_e64 v34, -v30, 0.15915494
  11c8: v_trunc_f32_e32 v34, v34
  11cc: v_fma_f32 v30, -v30, 0.15915494, -v34
  11d4: v_cos_f32_e32 v34, v30
  11d8: v_sin_f32_e32 v30, v30
  11dc: v_mul_legacy_f32_e32 v34, s63, v34
  11e0: v_mul_legacy_f32_e32 v30, s62, v30
  11e4: v_mul_legacy_f32_e32 v34, v34, v34
  11e8: v_fmac_f32_e32 v34, v30, v30
  11ec: v_rsq_f32_e32 v30, v34
  11f0: v_mul_legacy_f32_e64 v34, s63, s62
  11f8: v_mul_legacy_f32_e32 v34, v34, v30
  11fc: s_nop 0
L_1200:
  1200: v_sub_f32_e64 v29, -s35, v29
  1208: v_fma_f32 v30, -v34, v33, -s43
  1210: v_sub_f32_e64 v27, -s15, v27
  1218: v_fma_f32 v32, -v34, v32, -s31
  1220: v_sub_f32_e64 v28, -s39, v28
  1228: v_add_f32_e32 v29, s81, v29
  122c: v_add_f32_e32 v30, s78, v30
  1230: v_fma_f32 v31, -v34, v31, -s47
  1238: v_add_f32_e32 v27, s80, v27
  123c: v_add_f32_e32 v32, s77, v32
  1240: v_mul_legacy_f32_e32 v29, v29, v29
  1244: v_mul_legacy_f32_e32 v30, v30, v30
  1248: v_add_f32_e32 v28, s82, v28
  124c: v_add_f32_e32 v31, s79, v31
  1250: v_mul_legacy_f32_e32 v24, v24, v24
  1254: v_fmac_f32_e32 v29, v27, v27
  1258: v_fmac_f32_e32 v30, v32, v32
  125c: v_rcp_f32_e32 v27, v38
  1260: v_cmp_lt_f32_e32 vcc, 0, v38
  1264: v_fmac_f32_e32 v24, v25, v25
  1268: v_fmac_f32_e32 v29, v28, v28
  126c: v_fmac_f32_e32 v30, v31, v31
  1270: v_add_f32_e32 v28, v26, v39
  1274: s_mov_b64 s[0:1], exec
  1278: v_sqrt_f32_e32 v24, v24
  127c: v_mul_legacy_f32_e32 v27, v28, v27
  1280: v_sqrt_f32_e32 v26, v29
  1284: v_cndmask_b32_e32 v25, 0, v27, vcc
  1288: v_sqrt_f32_e32 v29, v30
  128c: v_sub_f32_e32 v27, v29, v26
  1290: v_fmac_f32_e32 v26, v25, v27
  1294: v_mov_b32_e32 v27, 0
  1298: v_cmpx_le_f32_e32 v24, v26
  129c: s_cbranch_execz 0x12a                                ; -> L_1748
  12a0: v_subrev_f32_e32 v25, s80, v22
  12a4: v_subrev_f32_e32 v27, s80, v6
  12a8: v_subrev_f32_e32 v29, s81, v21
  12ac: v_subrev_f32_e32 v28, s81, v5
  12b0: s_mov_b64 s[2:3], exec
  12b4: v_mul_legacy_f32_e32 v30, s86, v25
  12b8: v_mul_legacy_f32_e32 v31, s86, v27
  12bc: v_subrev_f32_e32 v25, s82, v20
  12c0: v_fmac_f32_e32 v30, s87, v29
  12c4: v_subrev_f32_e32 v29, s82, v7
  12c8: v_fmac_f32_e32 v31, s87, v28
  12cc: v_fmac_f32_e32 v30, s88, v25
  12d0: v_fmac_f32_e32 v31, s88, v29
  12d4: v_sub_f32_e64 v32, v39, |v30|
  12dc: v_and_b32_e32 v25, 0x7fffffff, v31
  12e4: v_cmpx_lt_f32_e64 |v31|, v32
  12ec: s_cbranch_execz 16                                   ; -> L_1330
  12f0: v_cmp_le_f32_e32 vcc, 0, v30
  12f4: s_mov_b64 s[4:5], exec
  12f8: v_cndmask_b32_e64 v11, -1.0, 1.0, vcc
  1300: v_mul_legacy_f32_e32 v30, s13, v11
  1304: v_mul_legacy_f32_e32 v31, s12, v11
  1308: v_mul_legacy_f32_e32 v11, s14, v11
  130c: v_mul_legacy_f32_e32 v30, v27, v30
  1310: v_mov_b32_e32 v27, 0
  1314: v_fmac_f32_e32 v30, v28, v31
  1318: v_fmac_f32_e32 v30, v29, v11
  131c: v_cmpx_le_f32_e32 0, v30
  1320: v_mov_b32_e32 v27, 1
  1324: s_nop 0
  1328: s_mov_b64 exec, s[4:5]
  132c: v_mov_b32_e32 v11, -1
L_1330:
  1330: s_andn2_b64 exec, s[2:3], exec
  1334: s_nop 0
  1338: v_mov_b32_e32 v27, 1
  133c: s_nop 0
  1340: s_mov_b64 exec, s[2:3]
  1344: s_mov_b64 s[2:3], exec
  1348: v_cmpx_ne_u32_e32 0, v27
  134c: s_nop 0
  1350: v_mov_b32_e32 v11, 0
  1354: s_nop 0
  1358: s_mov_b64 exec, s[2:3]
  135c: v_cmp_eq_u32_e32 vcc, -1, v11
  1360: v_mov_b32_e32 v27, 0
  1364: s_xor_b64 s[2:3], vcc, -1
  1368: s_and_saveexec_b64 s[2:3], s[2:3]
  136c: s_cbranch_execz 0xf6                                 ; -> L_1748
  1370: v_subrev_f32_e32 v22, s77, v22
  1374: v_subrev_f32_e32 v28, s78, v21
  1378: v_subrev_f32_e32 v21, s77, v6
  137c: v_subrev_f32_e32 v29, s79, v20
  1380: v_subrev_f32_e32 v20, s78, v5
  1384: v_mul_legacy_f32_e32 v27, s86, v22
  1388: v_subrev_f32_e32 v22, s79, v7
  138c: s_mov_b64 s[4:5], exec
  1390: v_fmac_f32_e32 v27, s87, v28
  1394: v_mul_legacy_f32_e32 v28, s86, v21
  1398: v_fmac_f32_e32 v27, s88, v29
  139c: v_fmac_f32_e32 v28, s87, v20
  13a0: v_sub_f32_e64 v29, v39, |v27|
  13a8: v_fmac_f32_e32 v28, s88, v22
  13ac: v_cmpx_lt_f32_e64 |v28|, v29
  13b4: s_cbranch_execz 16                                   ; -> L_13f8
  13b8: v_cmp_le_f32_e32 vcc, 0, v27
  13bc: s_mov_b64 s[8:9], exec
  13c0: v_cndmask_b32_e64 v10, -1.0, 1.0, vcc
  13c8: v_mul_legacy_f32_e32 v27, s29, v10
  13cc: v_mul_legacy_f32_e32 v28, s28, v10
  13d0: v_mul_legacy_f32_e32 v10, s30, v10
  13d4: v_mul_legacy_f32_e32 v21, v21, v27
  13d8: v_fmac_f32_e32 v21, v20, v28
  13dc: v_mov_b32_e32 v20, 0
  13e0: v_fmac_f32_e32 v21, v22, v10
  13e4: v_cmpx_le_f32_e32 0, v21
  13e8: v_mov_b32_e32 v20, 1
  13ec: s_nop 0
  13f0: s_mov_b64 exec, s[8:9]
  13f4: v_mov_b32_e32 v10, -1
L_13f8:
  13f8: s_andn2_b64 exec, s[4:5], exec
  13fc: s_nop 0
  1400: v_mov_b32_e32 v20, 1
  1404: s_nop 0
  1408: s_mov_b64 exec, s[4:5]
  140c: s_mov_b64 s[4:5], exec
  1410: v_cmpx_ne_u32_e32 0, v20
  1414: s_nop 0
  1418: v_mov_b32_e32 v10, 0
  141c: s_nop 0
  1420: s_mov_b64 exec, s[4:5]
  1424: v_cmp_eq_u32_e32 vcc, -1, v10
  1428: v_mov_b32_e32 v27, 0
  142c: s_xor_b64 s[4:5], vcc, -1
  1430: s_and_saveexec_b64 s[4:5], s[4:5]
  1434: s_cbranch_execz 0xc4                                 ; -> L_1748
  1438: v_rsq_f32_e32 v14, v19
  143c: s_cmp_lg_u32 s74, 0
  1440: v_sqrt_f32_e32 v16, v19
  1444: v_rcp_f32_e32 v15, v26
  1448: v_mul_legacy_f32_e32 v14, v25, v14
  144c: v_cmp_lt_f32_e32 vcc, 0, v16
  1450: v_cndmask_b32_e32 v14, 0, v14, vcc
  1454: v_mul_legacy_f32_e64 v15, v24, v15 clamp
  145c: v_cmp_lt_f32_e32 vcc, 0, v26
  1460: v_max_f32_e64 v14, v14, v14 clamp
  1468: v_cndmask_b32_e32 v16, 1.0, v15, vcc
  146c: v_sub_f32_e32 v15, 1.0, v16
  1470: s_cbranch_scc0 59                                    ; -> L_1560
  1474: s_nop 0
  1478: s_cmp_lg_u32 s74, 1
  147c: s_cbranch_scc1 72                                    ; -> L_15a0
  1480: v_mul_legacy_f32_e32 v19, 0x3e000000, v16            ; 0x3e000000=0.125f
  1488: v_mul_legacy_f32_e32 v22, s86, v23
  148c: v_mul_legacy_f32_e32 v25, s88, v17
  1490: v_mul_legacy_f32_e32 v26, s87, v18
  1494: v_sub_f32_e64 v27, s30, s14
  149c: v_trunc_f32_e32 v19, v19
  14a0: v_fma_f32 v18, v18, s88, -v22
  14a8: v_fma_f32 v22, v23, s87, -v25
  14b0: v_sub_f32_e64 v21, s29, s13
  14b8: v_fma_f32 v17, v17, s86, -v26
  14c0: v_fma_f32 v16, 0x3e000000, v16, -v19                 ; 0x3e000000=0.125f
  14cc: v_sub_f32_e64 v19, s28, s12
  14d4: v_fma_f32 v21, v21, v14, s13
  14dc: v_sin_f32_e32 v24, v16
  14e0: v_fma_f32 v20, v19, v14, s12
  14e8: v_fma_f32 v19, v27, v14, s14
  14f0: v_cos_f32_e32 v16, v16
  14f4: v_mul_legacy_f32_e32 v18, v24, v18
  14f8: v_mul_legacy_f32_e32 v22, v24, v22
  14fc: v_mul_legacy_f32_e32 v17, v24, v17
  1500: v_mul_legacy_f32_e32 v23, v19, v18
  1504: v_mul_legacy_f32_e32 v24, v22, v20
  1508: v_mul_legacy_f32_e32 v25, v21, v17
  150c: v_fma_f32 v23, v17, v20, -v23
  1514: v_fma_f32 v24, v21, v18, -v24
  151c: v_fma_f32 v25, v19, v22, -v25
  1524: v_fmac_f32_e32 v23, v21, v16
  1528: v_fmac_f32_e32 v24, v19, v16
  152c: v_fmac_f32_e32 v25, v16, v20
  1530: v_mul_legacy_f32_e32 v16, v23, v17
  1534: v_mul_legacy_f32_e32 v26, v24, v18
  1538: v_mul_legacy_f32_e32 v27, v25, v22
  153c: v_fma_f32 v16, v24, v22, -v16
  1544: v_fma_f32 v22, v25, v17, -v26
  154c: v_fma_f32 v18, v23, v18, -v27
  1554: v_fmac_f32_e32 v20, 2.0, v16
  1558: v_fmac_f32_e32 v21, 2.0, v22
  155c: s_branch 0x66                                        ; -> L_16f8
L_1560:
  1560: v_mul_legacy_f32_e32 v22, s88, v17
  1564: v_mul_legacy_f32_e32 v20, s87, v18
  1568: v_mul_legacy_f32_e32 v15, s86, v23
  156c: v_mul_legacy_f32_e32 v21, v16, v16
  1570: v_fma_f32 v19, v23, s87, -v22
  1578: v_fma_f32 v17, v17, s86, -v20
  1580: v_fma_f32 v18, v18, s88, -v15
  1588: v_fma_f32 v15, -v21, v16, 1.0
  1590: v_mul_legacy_f32_e32 v21, s51, v19
  1594: v_mul_legacy_f32_e32 v19, s51, v17
  1598: v_mul_legacy_f32_e32 v20, s51, v18
  159c: s_branch 88                                          ; -> L_1700
L_15a0:
  15a0: s_cmp_lg_u32 s74, 2
  15a4: v_mov_b32_e32 v19, 0
  15a8: s_cselect_b64 s[8:9], exec, 0
  15ac: s_cmp_lg_u32 s74, 3
  15b0: s_cselect_b64 s[32:33], exec, 0
  15b4: v_mov_b32_e32 v21, v19
  15b8: s_and_b64 s[8:9], s[8:9], s[32:33]
  15bc: s_cmp_lg_u32 s74, 5
  15c0: v_mov_b32_e32 v20, v19
  15c4: s_cselect_b64 s[32:33], exec, 0
  15c8: s_and_b64 s[8:9], s[8:9], s[32:33]
  15cc: s_and_b64 vcc, exec, s[8:9]
  15d0: s_cbranch_vccnz 75                                   ; -> L_1700
  15d4: s_nop 0
  15d8: s_add_i32 s8, s76, 0xd8
  15e0: s_add_i32 s9, s76, 0x98
  15e8: s_add_i32 s8, s75, s8
  15ec: s_add_i32 s15, s75, s9
  15f0: s_buffer_load_dword s9, s[20:23], s8
  15f8: s_buffer_load_dword s8, s[20:23], s15
  1600: v_mul_legacy_f32_e32 v19, s85, v16
  1604: v_mul_legacy_f32_e32 v25, s88, v17
  1608: v_mul_legacy_f32_e32 v26, s87, v18
  160c: v_sub_f32_e64 v27, s30, s14
  1614: v_sub_f32_e64 v21, s29, s13
  161c: v_fma_f32 v17, v17, s86, -v26
  1624: v_fma_f32 v21, v21, v14, s13
  162c: s_waitcnt lgkmcnt(0)
  1630: v_sub_f32_e64 v15, s9, s8
  1638: v_fma_f32 v22, v15, v14, s8
  1640: v_mul_legacy_f32_e32 v15, v19, v22
  1644: v_mul_legacy_f32_e32 v19, 0.15915494, v15
  1648: v_trunc_f32_e32 v22, v19
  164c: v_sub_f32_e64 v19, s28, s12
  1654: v_fma_f32 v15, v15, 0.15915494, -v22
  165c: v_mul_legacy_f32_e32 v22, s86, v23
  1660: v_fma_f32 v20, v19, v14, s12
  1668: v_fma_f32 v19, v27, v14, s14
  1670: v_sin_f32_e32 v24, v15
  1674: v_fma_f32 v18, v18, s88, -v22
  167c: v_fma_f32 v22, v23, s87, -v25
  1684: v_cos_f32_e32 v15, v15
  1688: v_mul_legacy_f32_e32 v18, v24, v18
  168c: v_mul_legacy_f32_e32 v22, v24, v22
  1690: v_mul_legacy_f32_e32 v17, v24, v17
  1694: v_mul_legacy_f32_e32 v23, v18, v19
  1698: v_mul_legacy_f32_e32 v24, v22, v20
  169c: v_mul_legacy_f32_e32 v25, v17, v21
  16a0: v_fma_f32 v23, v17, v20, -v23
  16a8: v_fma_f32 v24, v18, v21, -v24
  16b0: v_fma_f32 v25, v22, v19, -v25
  16b8: v_fmac_f32_e32 v23, v15, v21
  16bc: v_fmac_f32_e32 v24, v15, v19
  16c0: v_fmac_f32_e32 v25, v15, v20
  16c4: v_mul_legacy_f32_e32 v15, v23, v17
  16c8: v_mul_legacy_f32_e32 v26, v24, v18
  16cc: v_mul_legacy_f32_e32 v27, v25, v22
  16d0: v_fma_f32 v22, v24, v22, -v15
  16d8: v_fma_f32 v17, v25, v17, -v26
  16e0: v_fma_f32 v18, v23, v18, -v27
  16e8: v_fma_f32 v15, -v16, s50, 1.0
  16f0: v_fmac_f32_e32 v20, 2.0, v22
  16f4: v_fmac_f32_e32 v21, 2.0, v17
L_16f8:
  16f8: v_fmac_f32_e32 v19, 2.0, v18
  16fc: s_nop 0
L_1700:
  1700: s_add_i32 s8, s76, s69
  1704: s_addk_i32 s76, 0xd4
  1708: s_add_i32 s8, s75, s8
  170c: s_add_i32 s9, s75, s76
  1710: s_buffer_load_dword s8, s[20:23], s8
  1718: s_buffer_load_dword s9, s[20:23], s9
  1720: v_mov_b32_e32 v27, -1
  1724: s_waitcnt lgkmcnt(0)
  1728: v_sub_f32_e64 v16, s9, s8
  1730: v_fma_f32 v14, v16, v14, s8
  1738: v_mul_legacy_f32_e32 v14, v14, v15
  173c: v_mul_legacy_f32_e32 v16, v14, v20
  1740: v_mul_legacy_f32_e32 v15, v14, v21
  1744: v_mul_legacy_f32_e32 v14, v14, v19
L_1748:
  1748: s_mov_b64 exec, s[56:57]
  174c: s_nop 0
L_1750:
  1750: s_mov_b64 s[0:1], exec
  1754: v_cmpx_eq_u32_e32 -1, v27
  1758: v_mov_b32_e32 v32, -1
  175c: s_andn2_b64 s[54:55], s[54:55], exec
  1760: s_cbranch_scc0 0x383                                 ; -> L_2570
  1764: s_nop 0
  1768: s_and_b64 exec, s[0:1], s[54:55]
  176c: s_cmp_lt_i32 s84, 1
  1770: s_cbranch_scc0 -1123                                 ; -> L_05e8
  1774: s_nop 0
  1778: v_mov_b32_e32 v32, 0
  177c: s_branch 0x37c                                       ; -> L_2570
L_1780:
  1780: v_mov_b32_e32 v27, s34
  1784: v_mov_b32_e32 v30, s33
  1788: v_mov_b32_e32 v32, s32
  178c: s_nop 0
L_1790:
  1790: s_add_i32 s0, s75, s72
  1794: v_mul_legacy_f32_e32 v31, s32, v32
  1798: s_buffer_load_dwordx4 s[36:39], s[20:23], s0
  17a0: s_add_i32 s40, s62, s71
  17a4: v_fmac_f32_e32 v31, s33, v30
  17a8: v_fmac_f32_e32 v31, s34, v27
  17ac: v_rcp_f32_e32 v33, v31
  17b0: v_cmp_gt_f32_e64 s[2:3], 0, v31
  17b8: s_waitcnt lgkmcnt(0)
  17bc: v_mul_legacy_f32_e32 v32, s36, v32
  17c0: v_fmac_f32_e32 v32, s37, v30
  17c4: v_fmac_f32_e32 v32, s38, v27
  17c8: v_mul_legacy_f32_e32 v27, v32, v33
  17cc: v_cmp_gt_f32_e64 s[4:5], 0, v32
  17d4: v_rcp_f32_e64 v33, |v27|
  17dc: v_and_b32_e32 v30, 0x7fffffff, v27
  17e4: v_cmp_nle_f32_e64 vcc, |v27|, 1.0
  17ec: v_cmp_nle_f32_e64 s[0:1], |v27|, 1.0
  17f4: v_cndmask_b32_e32 v30, v30, v33, vcc
  17f8: v_cmp_nle_f32_e32 vcc, 0, v27
  17fc: v_mul_f32_e32 v33, v30, v30
  1800: v_fma_f32 v34, 0x3caaae5f, v33, s73                  ; 0x3caaae5f=0.0208351f
  180c: v_fma_f32 v34, v34, v33, 0x3e3876e2                  ; 0x3e3876e2=0.180141f
  1818: v_fma_f32 v34, v34, v33, 0xbea91d04                  ; 0xbea91d04=-0.3302995f
  1824: v_fma_f32 v33, v34, v33, 0x3f7ff738                  ; 0x3f7ff738=0.999866f
  1830: v_mul_f32_e32 v34, v30, v33
  1834: v_fma_f32 v30, -v30, v33, 0x3fc90fdb                 ; 0x3fc90fdb=1.570796f
  1840: v_cndmask_b32_e64 v30, v34, v30, s[0:1]
  1848: v_cmp_le_f32_e64 s[0:1], 0, v32
  1850: v_cndmask_b32_e64 v27, v30, -v30, vcc
  1858: s_and_b64 s[8:9], s[2:3], s[0:1]
  185c: s_and_b64 s[2:3], s[2:3], s[4:5]
  1860: v_cmp_eq_f32_e32 vcc, 0, v31
  1864: v_add_f32_e32 v30, 0x40490fdb, v27                   ; 0x40490fdb=3.141593f
  186c: v_add_f32_e32 v33, 0xc0490fdb, v27                   ; 0xc0490fdb=-3.141593f
  1874: s_and_b64 s[0:1], vcc, s[0:1]
  1878: v_cndmask_b32_e64 v27, v27, v30, s[8:9]
  1880: v_cndmask_b32_e64 v27, v27, v33, s[2:3]
  1888: s_and_b64 s[2:3], vcc, s[4:5]
  188c: v_sub_f32_e32 v27, 0xbfc90fdb, v27                   ; 0xbfc90fdb=-1.570796f
  1894: v_cndmask_b32_e64 v27, v27, 0, s[2:3]
  189c: v_cndmask_b32_e64 v32, v27, 0xc0490fdb, s[0:1]       ; 0xc0490fdb=-3.141593f
  18a8: s_add_i32 s0, s75, s68
  18ac: s_buffer_load_dwordx2 s[54:55], s[20:23], s0
  18b4: v_mul_legacy_f32_e32 v27, 0x3da2f983, v32            ; 0x3da2f983=0.07957747f
  18bc: v_trunc_f32_e32 v27, v27
  18c0: v_fma_f32 v27, 0x3da2f983, v32, -v27                 ; 0x3da2f983=0.07957747f
  18cc: v_sin_f32_e32 v30, v27
  18d0: s_waitcnt lgkmcnt(0)
  18d4: s_mov_b32 null, 0
  18d8: v_cmp_eq_f32_e64 s[0:1], s54, s55
  18e0: v_cmp_lg_f32_e64 s[56:57], s54, s55
  18e8: v_cos_f32_e32 v27, v27
  18ec: s_and_b64 vcc, exec, s[0:1]
  18f0: v_mul_legacy_f32_e32 v31, s12, v30
  18f4: v_mul_legacy_f32_e32 v33, s13, v30
  18f8: v_mul_legacy_f32_e32 v30, s14, v30
  18fc: v_mul_legacy_f32_e32 v35, s34, v31
  1900: v_mul_legacy_f32_e32 v36, s32, v33
  1904: v_mul_legacy_f32_e32 v34, s33, v30
  1908: v_fma_f32 v35, v30, s32, -v35
  1910: v_fma_f32 v36, v31, s33, -v36
  1918: v_fma_f32 v34, v33, s34, -v34
  1920: v_fmac_f32_e32 v35, s33, v27
  1924: v_fmac_f32_e32 v36, s34, v27
  1928: v_fmac_f32_e32 v34, s32, v27
  192c: v_mul_legacy_f32_e32 v27, v35, v30
  1930: v_fma_f32 v27, v36, v33, -v27
  1938: v_mul_legacy_f32_e32 v33, v34, v33
  193c: v_mul_legacy_f32_e32 v36, v36, v31
  1940: v_fma_f32 v27, 2.0, v27, s32
  1948: v_fma_f32 v33, v35, v31, -v33
  1950: v_fma_f32 v30, v34, v30, -v36
  1958: v_fma_f32 v31, 2.0, v30, s33
  1960: v_fma_f32 v30, 2.0, v33, s34
  1968: v_mov_b32_e32 v33, s54
  196c: s_cbranch_vccnz 14                                   ; -> L_19a8
  1970: v_mul_legacy_f32_e32 v33, 0.15915494, v32
  1974: v_trunc_f32_e32 v33, v33
  1978: v_fma_f32 v32, v32, 0.15915494, -v33
  1980: v_cos_f32_e32 v33, v32
  1984: v_sin_f32_e32 v32, v32
  1988: v_mul_legacy_f32_e32 v33, s55, v33
  198c: v_mul_legacy_f32_e32 v32, s54, v32
  1990: v_mul_legacy_f32_e32 v33, v33, v33
  1994: v_fmac_f32_e32 v33, v32, v32
  1998: v_rsq_f32_e32 v32, v33
  199c: v_mul_legacy_f32_e64 v33, s55, s54
  19a4: v_mul_legacy_f32_e32 v33, v33, v32
L_19a8:
  19a8: v_subrev_f32_e32 v32, s64, v16
  19ac: v_subrev_f32_e32 v34, s63, v14
  19b0: s_add_i32 s0, s62, s70
  19b4: v_subrev_f32_e32 v35, s65, v15
  19b8: s_add_i32 s0, s75, s0
  19bc: v_mul_legacy_f32_e32 v32, v32, v17
  19c0: s_buffer_load_dwordx4 s[28:31], s[20:23], s0
  19c8: v_sub_f32_e32 v38, s15, v16
  19cc: s_add_i32 s0, s75, s40
  19d0: v_sub_f32_e32 v39, s35, v14
  19d4: v_fmac_f32_e32 v32, v34, v18
  19d8: s_buffer_load_dwordx4 s[40:43], s[20:23], s0
  19e0: v_fmac_f32_e32 v38, v33, v31
  19e4: v_fmac_f32_e32 v39, v33, v27
  19e8: v_fmac_f32_e32 v32, v35, v20
  19ec: v_mul_legacy_f32_e32 v27, v38, v17
  19f0: v_cmp_le_f32_e32 vcc, 0, v32
  19f4: v_fmac_f32_e32 v27, v39, v18
  19f8: v_cndmask_b32_e64 v32, -1.0, 1.0, vcc
  1a00: s_waitcnt lgkmcnt(0)
  1a04: v_mul_legacy_f32_e32 v34, s30, v32
  1a08: v_mul_legacy_f32_e32 v35, s28, v32
  1a0c: v_mul_legacy_f32_e32 v36, s29, v32
  1a10: v_mul_legacy_f32_e32 v32, v34, v18
  1a14: v_mul_legacy_f32_e32 v31, v35, v17
  1a18: v_mul_legacy_f32_e32 v37, v36, v20
  1a1c: v_fma_f32 v32, v35, v20, -v32
  1a24: v_fma_f32 v31, v36, v18, -v31
  1a2c: v_fma_f32 v34, v34, v17, -v37
  1a34: v_sub_f32_e32 v36, s39, v15
  1a38: v_mul_legacy_f32_e32 v35, v32, v32
  1a3c: v_fmac_f32_e32 v36, v33, v30
  1a40: v_fmac_f32_e32 v35, v34, v34
  1a44: v_fmac_f32_e32 v27, v36, v20
  1a48: v_fmac_f32_e32 v35, v31, v31
  1a4c: v_cmp_ge_f32_e32 vcc, 0x3a83126f, v35                ; 0x3a83126f=0.001f
  1a54: s_and_b64 vcc, exec, vcc
  1a58: s_cbranch_vccnz 7                                    ; -> L_1a78
  1a5c: s_nop 0
  1a60: v_rsq_f32_e32 v30, v35
  1a64: v_mul_legacy_f32_e32 v33, v30, v34
  1a68: v_mul_legacy_f32_e32 v32, v30, v32
  1a6c: v_mul_legacy_f32_e32 v30, v30, v31
  1a70: s_branch 5                                           ; -> L_1a88
  1a74: s_nop 0
L_1a78:
  1a78: v_mov_b32_e32 v30, s42
  1a7c: v_mov_b32_e32 v32, s41
  1a80: v_mov_b32_e32 v33, s40
  1a84: s_nop 0
L_1a88:
  1a88: s_add_i32 s0, s62, s72
  1a8c: v_mul_legacy_f32_e32 v31, s40, v33
  1a90: s_add_i32 s0, s75, s0
  1a94: s_buffer_load_dwordx4 s[44:47], s[20:23], s0
  1a9c: v_fmac_f32_e32 v31, s41, v32
  1aa0: v_fmac_f32_e32 v31, s42, v30
  1aa4: v_rcp_f32_e32 v34, v31
  1aa8: v_cmp_gt_f32_e64 s[2:3], 0, v31
  1ab0: s_waitcnt lgkmcnt(0)
  1ab4: v_mul_legacy_f32_e32 v33, s44, v33
  1ab8: v_fmac_f32_e32 v33, s45, v32
  1abc: v_fmac_f32_e32 v33, s46, v30
  1ac0: v_mul_legacy_f32_e32 v30, v33, v34
  1ac4: v_cmp_gt_f32_e64 s[4:5], 0, v33
  1acc: v_rcp_f32_e64 v34, |v30|
  1ad4: v_and_b32_e32 v32, 0x7fffffff, v30
  1adc: v_cmp_nle_f32_e64 vcc, |v30|, 1.0
  1ae4: s_mov_b32 null, 0
  1ae8: v_cmp_nle_f32_e64 s[0:1], |v30|, 1.0
  1af0: v_cndmask_b32_e32 v32, v32, v34, vcc
  1af4: v_cmp_nle_f32_e32 vcc, 0, v30
  1af8: v_mul_f32_e32 v34, v32, v32
  1afc: v_fma_f32 v35, 0x3caaae5f, v34, s73                  ; 0x3caaae5f=0.0208351f
  1b08: v_fma_f32 v35, v35, v34, 0x3e3876e2                  ; 0x3e3876e2=0.180141f
  1b14: v_fma_f32 v35, v35, v34, 0xbea91d04                  ; 0xbea91d04=-0.3302995f
  1b20: v_fma_f32 v34, v35, v34, 0x3f7ff738                  ; 0x3f7ff738=0.999866f
  1b2c: v_mul_f32_e32 v35, v32, v34
  1b30: v_fma_f32 v32, -v32, v34, 0x3fc90fdb                 ; 0x3fc90fdb=1.570796f
  1b3c: v_cndmask_b32_e64 v32, v35, v32, s[0:1]
  1b44: v_cmp_le_f32_e64 s[0:1], 0, v33
  1b4c: v_cndmask_b32_e64 v30, v32, -v32, vcc
  1b54: s_and_b64 s[8:9], s[2:3], s[0:1]
  1b58: s_and_b64 s[2:3], s[2:3], s[4:5]
  1b5c: v_cmp_eq_f32_e32 vcc, 0, v31
  1b60: v_add_f32_e32 v32, 0x40490fdb, v30                   ; 0x40490fdb=3.141593f
  1b68: v_add_f32_e32 v34, 0xc0490fdb, v30                   ; 0xc0490fdb=-3.141593f
  1b70: s_and_b64 s[0:1], vcc, s[0:1]
  1b74: v_cndmask_b32_e64 v30, v30, v32, s[8:9]
  1b7c: v_cndmask_b32_e64 v30, v30, v34, s[2:3]
  1b84: s_and_b64 s[2:3], vcc, s[4:5]
  1b88: v_sub_f32_e32 v30, 0xbfc90fdb, v30                   ; 0xbfc90fdb=-1.570796f
  1b90: v_cndmask_b32_e64 v30, v30, 0, s[2:3]
  1b98: v_cndmask_b32_e64 v30, v30, 0xc0490fdb, s[0:1]       ; 0xc0490fdb=-3.141593f
  1ba4: s_add_i32 s0, s62, s68
  1ba8: s_add_i32 s0, s75, s0
  1bac: v_mul_legacy_f32_e32 v31, 0x3da2f983, v30            ; 0x3da2f983=0.07957747f
  1bb4: s_buffer_load_dwordx2 s[58:59], s[20:23], s0
  1bbc: v_trunc_f32_e32 v31, v31
  1bc0: v_fma_f32 v31, 0x3da2f983, v30, -v31                 ; 0x3da2f983=0.07957747f
  1bcc: v_sin_f32_e32 v32, v31
  1bd0: v_cos_f32_e32 v31, v31
  1bd4: s_waitcnt lgkmcnt(0)
  1bd8: s_mov_b32 null, 0
  1bdc: v_cmp_eq_f32_e64 s[0:1], s58, s59
  1be4: v_cmp_lg_f32_e64 s[60:61], s58, s59
  1bec: v_mul_legacy_f32_e32 v33, s28, v32
  1bf0: v_mul_legacy_f32_e32 v34, s29, v32
  1bf4: v_mul_legacy_f32_e32 v32, s30, v32
  1bf8: s_and_b64 vcc, exec, s[0:1]
  1bfc: v_mul_legacy_f32_e32 v36, s42, v33
  1c00: v_mul_legacy_f32_e32 v37, s40, v34
  1c04: v_mul_legacy_f32_e32 v35, s41, v32
  1c08: v_fma_f32 v36, v32, s40, -v36
  1c10: v_fma_f32 v37, v33, s41, -v37
  1c18: v_fma_f32 v35, v34, s42, -v35
  1c20: v_fmac_f32_e32 v36, s41, v31
  1c24: v_fmac_f32_e32 v37, s42, v31
  1c28: v_fmac_f32_e32 v35, s40, v31
  1c2c: v_mul_legacy_f32_e32 v31, v36, v32
  1c30: v_fma_f32 v31, v37, v34, -v31
  1c38: v_mul_legacy_f32_e32 v34, v35, v34
  1c3c: v_mul_legacy_f32_e32 v37, v37, v33
  1c40: v_fma_f32 v31, 2.0, v31, s40
  1c48: v_fma_f32 v34, v36, v33, -v34
  1c50: v_fma_f32 v32, v35, v32, -v37
  1c58: v_fma_f32 v33, 2.0, v32, s41
  1c60: v_fma_f32 v32, 2.0, v34, s42
  1c68: v_mov_b32_e32 v34, s58
  1c6c: s_cbranch_vccnz 14                                   ; -> L_1ca8
  1c70: v_mul_legacy_f32_e32 v34, 0.15915494, v30
  1c74: v_trunc_f32_e32 v34, v34
  1c78: v_fma_f32 v30, v30, 0.15915494, -v34
  1c80: v_cos_f32_e32 v34, v30
  1c84: v_sin_f32_e32 v30, v30
  1c88: v_mul_legacy_f32_e32 v34, s59, v34
  1c8c: v_mul_legacy_f32_e32 v30, s58, v30
  1c90: v_mul_legacy_f32_e32 v34, v34, v34
  1c94: v_fmac_f32_e32 v34, v30, v30
  1c98: v_rsq_f32_e32 v30, v34
  1c9c: v_mul_legacy_f32_e64 v34, s59, s58
  1ca4: v_mul_legacy_f32_e32 v34, v34, v30
L_1ca8:
  1ca8: v_sub_f32_e32 v16, s31, v16
  1cac: v_sub_f32_e32 v14, s43, v14
  1cb0: v_sub_f32_e32 v15, s47, v15
  1cb4: s_mov_b64 s[52:53], exec
  1cb8: v_fmac_f32_e32 v16, v34, v33
  1cbc: v_fmac_f32_e32 v14, v34, v31
  1cc0: v_fmac_f32_e32 v15, v34, v32
  1cc4: v_mov_b32_e32 v32, 0
  1cc8: v_mul_legacy_f32_e32 v16, v16, v17
  1ccc: v_fmac_f32_e32 v16, v14, v18
  1cd0: v_fmac_f32_e32 v16, v15, v20
  1cd4: v_sub_f32_e32 v14, v27, v16
  1cd8: v_add_f32_e32 v16, v16, v27
  1cdc: v_mul_legacy_f32_e32 v15, v14, v17
  1ce0: v_mul_legacy_f32_e32 v27, v14, v18
  1ce4: v_fmac_f32_e64 v24, v16, v17 div:2
  1cec: v_mul_legacy_f32_e32 v14, v14, v20
  1cf0: v_fmac_f32_e64 v23, v16, v18 div:2
  1cf8: v_mul_legacy_f32_e32 v15, v15, v15
  1cfc: v_fmac_f32_e64 v25, v16, v20 div:2
  1d04: v_mul_legacy_f32_e32 v31, v17, v24
  1d08: v_fmac_f32_e32 v15, v27, v27
  1d0c: v_mul_legacy_f32_e32 v27, v18, v5
  1d10: v_fmac_f32_e32 v31, v18, v23
  1d14: v_fmac_f32_e32 v15, v14, v14
  1d18: v_fmac_f32_e32 v27, v17, v6
  1d1c: v_mov_b32_e32 v14, 0
  1d20: v_fmac_f32_e32 v31, v20, v25
  1d24: v_sqrt_f32_e32 v30, v15
  1d28: v_fmac_f32_e32 v27, v20, v7
  1d2c: v_mov_b32_e32 v15, v14
  1d30: v_mov_b32_e32 v16, v14
  1d34: v_sub_f32_e32 v31, v27, v31
  1d38: v_mul_legacy_f32_e32 v27, 0.5, v30
  1d3c: v_cmpx_le_f32_e64 |v31|, v27
  1d44: s_cbranch_execz 0x20a                                ; -> L_2570
  1d48: v_sub_f32_e32 v16, v6, v24
  1d4c: v_mul_legacy_f32_e32 v14, v22, v24
  1d50: v_mul_legacy_f32_e32 v15, v29, v24
  1d54: v_mul_legacy_f32_e32 v33, v28, v5
  1d58: v_sub_f32_e32 v32, v5, v23
  1d5c: v_fmac_f32_e64 v16, -v31, v17
  1d64: v_fmac_f32_e32 v14, v21, v23
  1d68: v_fmac_f32_e32 v15, v28, v23
  1d6c: v_fmac_f32_e32 v33, v29, v6
  1d70: v_sub_f32_e32 v28, v7, v25
  1d74: v_fmac_f32_e64 v32, -v31, v18
  1d7c: v_mul_legacy_f32_e32 v29, v16, v16
  1d80: v_fma_f32 v14, v21, v5, -v14
  1d88: v_fmac_f32_e32 v15, v26, v25
  1d8c: v_fmac_f32_e32 v33, v26, v7
  1d90: v_fmac_f32_e64 v28, -v31, v20
  1d98: v_fmac_f32_e32 v29, v32, v32
  1d9c: v_fmac_f32_e32 v14, v22, v6
  1da0: v_mov_b32_e32 v26, 0
  1da4: v_sub_f32_e32 v15, v33, v15
  1da8: s_mov_b64 s[0:1], exec
  1dac: v_fmac_f32_e32 v29, v28, v28
  1db0: v_cmpx_lt_f32_e32 0x3a83126f, v29                    ; 0x3a83126f=0.001f
  1db8: v_rsq_f32_e32 v26, v29
  1dbc: v_mul_legacy_f32_e32 v21, v26, v32
  1dc0: v_mul_legacy_f32_e32 v22, v26, v16
  1dc4: v_mul_legacy_f32_e32 v26, v26, v28
  1dc8: s_mov_b64 exec, s[0:1]
  1dcc: v_mul_legacy_f32_e32 v16, s32, v21
  1dd0: v_mul_legacy_f32_e32 v29, s36, v21
  1dd4: v_fmac_f32_e32 v16, s33, v22
  1dd8: v_fmac_f32_e32 v29, s37, v22
  1ddc: v_fmac_f32_e32 v16, s34, v26
  1de0: v_fmac_f32_e32 v29, s38, v26
  1de4: v_rcp_f32_e32 v28, v16
  1de8: v_cmp_gt_f32_e64 s[0:1], 0, v16
  1df0: v_mul_legacy_f32_e32 v28, v29, v28
  1df4: v_rcp_f32_e64 v33, |v28|
  1dfc: v_and_b32_e32 v32, 0x7fffffff, v28
  1e04: v_cmp_nle_f32_e64 vcc, |v28|, 1.0
  1e0c: v_cndmask_b32_e32 v32, v32, v33, vcc
  1e10: v_mul_f32_e32 v33, v32, v32
  1e14: v_fma_f32 v34, 0x3caaae5f, v33, s73                  ; 0x3caaae5f=0.0208351f
  1e20: v_fma_f32 v34, v34, v33, 0x3e3876e2                  ; 0x3e3876e2=0.180141f
  1e2c: v_fma_f32 v34, v34, v33, 0xbea91d04                  ; 0xbea91d04=-0.3302995f
  1e38: v_fma_f32 v33, v34, v33, 0x3f7ff738                  ; 0x3f7ff738=0.999866f
  1e44: v_mul_f32_e32 v34, v32, v33
  1e48: v_fma_f32 v32, -v32, v33, 0x3fc90fdb                 ; 0x3fc90fdb=1.570796f
  1e54: v_cndmask_b32_e32 v32, v34, v32, vcc
  1e58: v_cmp_nle_f32_e32 vcc, 0, v28
  1e5c: v_cndmask_b32_e64 v28, v32, -v32, vcc
  1e64: v_cmp_le_f32_e32 vcc, 0, v29
  1e68: v_add_f32_e32 v32, 0x40490fdb, v28                   ; 0x40490fdb=3.141593f
  1e70: s_and_b64 s[2:3], s[0:1], vcc
  1e74: v_cndmask_b32_e64 v32, v28, v32, s[2:3]
  1e7c: v_cmp_gt_f32_e64 s[2:3], 0, v29
  1e84: v_add_f32_e32 v28, 0xc0490fdb, v28                   ; 0xc0490fdb=-3.141593f
  1e8c: s_and_b64 s[0:1], s[0:1], s[2:3]
  1e90: v_cndmask_b32_e64 v28, v32, v28, s[0:1]
  1e98: v_cmp_eq_f32_e64 s[0:1], 0, v16
  1ea0: s_and_b64 s[2:3], s[0:1], s[2:3]
  1ea4: s_and_b64 s[0:1], s[0:1], vcc
  1ea8: v_cndmask_b32_e64 v16, v28, 0xbfc90fdb, s[2:3]       ; 0xbfc90fdb=-1.570796f
  1eb4: s_andn2_b64 vcc, exec, s[56:57]
  1eb8: v_cndmask_b32_e64 v16, v16, 0x3fc90fdb, s[0:1]       ; 0x3fc90fdb=1.570796f
  1ec4: v_mul_legacy_f32_e64 v28, 0x3da2f983, -v16           ; 0x3da2f983=0.07957747f
  1ed0: v_trunc_f32_e32 v28, v28
  1ed4: v_fma_f32 v28, 0xbda2f983, v16, -v28                 ; 0xbda2f983=-0.07957747f
  1ee0: v_sin_f32_e32 v29, v28
  1ee4: v_cos_f32_e32 v37, v28
  1ee8: v_mul_legacy_f32_e32 v32, s12, v29
  1eec: v_mul_legacy_f32_e32 v34, s14, v29
  1ef0: v_mul_legacy_f32_e32 v29, s13, v29
  1ef4: v_mul_legacy_f32_e32 v33, s34, v32
  1ef8: v_mul_legacy_f32_e32 v35, s33, v34
  1efc: v_mul_legacy_f32_e32 v36, s32, v29
  1f00: v_fma_f32 v33, v34, s32, -v33
  1f08: v_fma_f32 v35, v29, s34, -v35
  1f10: v_fma_f32 v36, v32, s33, -v36
  1f18: v_fmac_f32_e32 v33, s33, v37
  1f1c: v_fmac_f32_e32 v35, s32, v37
  1f20: v_fmac_f32_e32 v36, s34, v37
  1f24: v_mul_legacy_f32_e32 v28, v36, v32
  1f28: v_fma_f32 v28, v35, v34, -v28
  1f30: v_mul_legacy_f32_e32 v35, v35, v29
  1f34: v_mul_legacy_f32_e32 v34, v33, v34
  1f38: v_fma_f32 v28, 2.0, v28, s33
  1f40: v_fma_f32 v32, v33, v32, -v35
  1f48: v_fma_f32 v29, v36, v29, -v34
  1f50: v_mov_b32_e32 v33, s54
  1f54: v_fma_f32 v32, 2.0, v32, s34
  1f5c: v_fma_f32 v29, 2.0, v29, s32
  1f64: s_cbranch_vccnz 16                                   ; -> L_1fa8
  1f68: v_mul_legacy_f32_e64 v33, -v16, 0.15915494
  1f70: v_trunc_f32_e32 v33, v33
  1f74: v_fma_f32 v16, -v16, 0.15915494, -v33
  1f7c: v_cos_f32_e32 v33, v16
  1f80: v_sin_f32_e32 v16, v16
  1f84: v_mul_legacy_f32_e32 v33, s55, v33
  1f88: v_mul_legacy_f32_e32 v16, s54, v16
  1f8c: v_mul_legacy_f32_e32 v33, v33, v33
  1f90: v_fmac_f32_e32 v33, v16, v16
  1f94: v_rsq_f32_e32 v16, v33
  1f98: v_mul_legacy_f32_e64 v33, s55, s54
  1fa0: v_mul_legacy_f32_e32 v33, v33, v16
  1fa4: s_nop 0
L_1fa8:
  1fa8: v_mul_legacy_f32_e32 v16, v33, v28
  1fac: v_mul_legacy_f32_e32 v28, v33, v32
  1fb0: v_mul_legacy_f32_e32 v32, s40, v21
  1fb4: v_mul_legacy_f32_e32 v34, s44, v21
  1fb8: v_mul_legacy_f32_e32 v29, v33, v29
  1fbc: v_fmac_f32_e32 v32, s41, v22
  1fc0: v_fmac_f32_e32 v34, s45, v22
  1fc4: v_fmac_f32_e32 v32, s42, v26
  1fc8: v_fmac_f32_e32 v34, s46, v26
  1fcc: v_rcp_f32_e32 v33, v32
  1fd0: v_cmp_gt_f32_e64 s[2:3], 0, v32
  1fd8: v_cmp_le_f32_e64 s[0:1], 0, v34
  1fe0: v_cmp_gt_f32_e64 s[4:5], 0, v34
  1fe8: s_and_b64 s[8:9], s[2:3], s[0:1]
  1fec: s_and_b64 s[2:3], s[2:3], s[4:5]
  1ff0: v_mul_legacy_f32_e32 v33, v34, v33
  1ff4: v_rcp_f32_e64 v36, |v33|
  1ffc: v_and_b32_e32 v35, 0x7fffffff, v33
  2004: v_cmp_nle_f32_e64 vcc, |v33|, 1.0
  200c: v_cndmask_b32_e32 v35, v35, v36, vcc
  2010: v_mul_f32_e32 v36, v35, v35
  2014: v_fma_f32 v37, 0x3caaae5f, v36, s73                  ; 0x3caaae5f=0.0208351f
  2020: v_fma_f32 v37, v37, v36, 0x3e3876e2                  ; 0x3e3876e2=0.180141f
  202c: v_fma_f32 v37, v37, v36, 0xbea91d04                  ; 0xbea91d04=-0.3302995f
  2038: v_fma_f32 v36, v37, v36, 0x3f7ff738                  ; 0x3f7ff738=0.999866f
  2044: v_mul_f32_e32 v37, v35, v36
  2048: v_fma_f32 v35, -v35, v36, 0x3fc90fdb                 ; 0x3fc90fdb=1.570796f
  2054: v_cndmask_b32_e32 v35, v37, v35, vcc
  2058: v_cmp_nle_f32_e32 vcc, 0, v33
  205c: v_cndmask_b32_e64 v33, v35, -v35, vcc
  2064: v_cmp_eq_f32_e32 vcc, 0, v32
  2068: v_add_f32_e32 v35, 0x40490fdb, v33                   ; 0x40490fdb=3.141593f
  2070: v_add_f32_e32 v36, 0xc0490fdb, v33                   ; 0xc0490fdb=-3.141593f
  2078: s_and_b64 s[0:1], vcc, s[0:1]
  207c: v_cndmask_b32_e64 v32, v33, v35, s[8:9]
  2084: v_cndmask_b32_e64 v32, v32, v36, s[2:3]
  208c: s_and_b64 s[2:3], vcc, s[4:5]
  2090: s_andn2_b64 vcc, exec, s[60:61]
  2094: v_cndmask_b32_e64 v32, v32, 0xbfc90fdb, s[2:3]       ; 0xbfc90fdb=-1.570796f
  20a0: v_cndmask_b32_e64 v32, v32, 0x3fc90fdb, s[0:1]       ; 0x3fc90fdb=1.570796f
  20ac: v_mul_legacy_f32_e64 v33, 0x3da2f983, -v32           ; 0x3da2f983=0.07957747f
  20b8: v_trunc_f32_e32 v33, v33
  20bc: v_fma_f32 v33, 0xbda2f983, v32, -v33                 ; 0xbda2f983=-0.07957747f
  20c8: v_sin_f32_e32 v34, v33
  20cc: v_cos_f32_e32 v33, v33
  20d0: v_mul_legacy_f32_e32 v35, s28, v34
  20d4: v_mul_legacy_f32_e32 v36, s29, v34
  20d8: v_mul_legacy_f32_e32 v34, s30, v34
  20dc: v_mul_legacy_f32_e32 v38, s42, v35
  20e0: v_mul_legacy_f32_e32 v39, s40, v36
  20e4: v_mul_legacy_f32_e32 v37, s41, v34
  20e8: v_fma_f32 v38, v34, s40, -v38
  20f0: v_fma_f32 v39, v35, s41, -v39
  20f8: v_fma_f32 v37, v36, s42, -v37
  2100: v_fmac_f32_e32 v38, s41, v33
  2104: v_fmac_f32_e32 v39, s42, v33
  2108: v_fmac_f32_e32 v37, s40, v33
  210c: v_mul_legacy_f32_e32 v33, v38, v34
  2110: v_fma_f32 v33, v39, v36, -v33
  2118: v_mul_legacy_f32_e32 v36, v37, v36
  211c: v_mul_legacy_f32_e32 v39, v39, v35
  2120: v_fma_f32 v36, v38, v35, -v36
  2128: v_fma_f32 v34, v37, v34, -v39
  2130: v_fma_f32 v35, 2.0, v33, s40
  2138: v_fma_f32 v33, 2.0, v36, s42
  2140: v_fma_f32 v34, 2.0, v34, s41
  2148: v_mov_b32_e32 v36, s58
  214c: s_cbranch_vccnz 16                                   ; -> L_2190
  2150: v_mul_legacy_f32_e64 v36, -v32, 0.15915494
  2158: v_trunc_f32_e32 v36, v36
  215c: v_fma_f32 v32, -v32, 0.15915494, -v36
  2164: v_cos_f32_e32 v36, v32
  2168: v_sin_f32_e32 v32, v32
  216c: v_mul_legacy_f32_e32 v36, s59, v36
  2170: v_mul_legacy_f32_e32 v32, s58, v32
  2174: v_mul_legacy_f32_e32 v36, v36, v36
  2178: v_fmac_f32_e32 v36, v32, v32
  217c: v_rsq_f32_e32 v32, v36
  2180: v_mul_legacy_f32_e64 v36, s59, s58
  2188: v_mul_legacy_f32_e32 v36, v36, v32
  218c: s_nop 0
L_2190:
  2190: v_sub_f32_e64 v29, -s35, v29
  2198: v_fma_f32 v32, -v36, v35, -s43
  21a0: v_sub_f32_e64 v16, -s15, v16
  21a8: v_fma_f32 v34, -v36, v34, -s31
  21b0: v_sub_f32_e64 v28, -s39, v28
  21b8: v_add_f32_e32 v29, s77, v29
  21bc: v_add_f32_e32 v32, s63, v32
  21c0: v_fma_f32 v33, -v36, v33, -s47
  21c8: v_add_f32_e32 v16, s76, v16
  21cc: v_add_f32_e32 v34, s64, v34
  21d0: v_mul_legacy_f32_e32 v29, v29, v29
  21d4: v_mul_legacy_f32_e32 v32, v32, v32
  21d8: v_add_f32_e32 v28, s78, v28
  21dc: v_add_f32_e32 v33, s65, v33
  21e0: v_mul_legacy_f32_e32 v14, v14, v14
  21e4: v_fmac_f32_e32 v29, v16, v16
  21e8: v_fmac_f32_e32 v32, v34, v34
  21ec: v_rcp_f32_e32 v16, v30
  21f0: v_add_f32_e32 v31, v31, v27
  21f4: v_fmac_f32_e32 v14, v15, v15
  21f8: v_fmac_f32_e32 v29, v28, v28
  21fc: v_fmac_f32_e32 v32, v33, v33
  2200: v_cmp_lt_f32_e32 vcc, 0, v30
  2204: s_mov_b64 s[0:1], exec
  2208: v_sqrt_f32_e32 v28, v29
  220c: v_mul_legacy_f32_e32 v15, v31, v16
  2210: v_sqrt_f32_e32 v32, v32
  2214: v_cndmask_b32_e32 v15, 0, v15, vcc
  2218: v_sqrt_f32_e32 v29, v14
  221c: v_mov_b32_e32 v14, 0
  2220: v_sub_f32_e32 v16, v32, v28
  2224: v_mov_b32_e32 v32, 0
  2228: v_fmac_f32_e32 v28, v15, v16
  222c: v_mov_b32_e32 v15, v14
  2230: v_mov_b32_e32 v16, v14
  2234: v_cmpx_le_f32_e32 v29, v28
  2238: s_cbranch_execz 0xcd                                 ; -> L_2570
  223c: s_nop 0
  2240: v_subrev_f32_e32 v15, s76, v24
  2244: v_subrev_f32_e32 v14, s76, v6
  2248: v_subrev_f32_e32 v16, s77, v23
  224c: v_subrev_f32_e32 v30, s78, v25
  2250: s_mov_b64 s[2:3], exec
  2254: v_mul_legacy_f32_e32 v31, v15, v17
  2258: v_subrev_f32_e32 v15, s77, v5
  225c: v_mul_legacy_f32_e32 v32, v14, v17
  2260: v_fmac_f32_e32 v31, v16, v18
  2264: v_subrev_f32_e32 v16, s78, v7
  2268: v_fmac_f32_e32 v32, v15, v18
  226c: v_fmac_f32_e32 v31, v30, v20
  2270: v_fmac_f32_e32 v32, v16, v20
  2274: v_sub_f32_e64 v33, v27, |v31|
  227c: v_and_b32_e32 v30, 0x7fffffff, v32
  2284: v_cmpx_lt_f32_e64 |v32|, v33
  228c: s_cbranch_execz 16                                   ; -> L_22d0
  2290: v_cmp_le_f32_e32 vcc, 0, v31
  2294: s_mov_b64 s[4:5], exec
  2298: v_cndmask_b32_e64 v13, -1.0, 1.0, vcc
  22a0: v_mul_legacy_f32_e32 v31, s13, v13
  22a4: v_mul_legacy_f32_e32 v32, s12, v13
  22a8: v_mul_legacy_f32_e32 v13, s14, v13
  22ac: v_mul_legacy_f32_e32 v31, v14, v31
  22b0: v_mov_b32_e32 v14, 0
  22b4: v_fmac_f32_e32 v31, v15, v32
  22b8: v_fmac_f32_e32 v31, v16, v13
  22bc: v_cmpx_le_f32_e32 0, v31
  22c0: v_mov_b32_e32 v14, 1
  22c4: s_nop 0
  22c8: s_mov_b64 exec, s[4:5]
  22cc: v_mov_b32_e32 v13, -1
L_22d0:
  22d0: s_andn2_b64 exec, s[2:3], exec
  22d4: s_nop 0
  22d8: v_mov_b32_e32 v14, 1
  22dc: s_nop 0
  22e0: s_mov_b64 exec, s[2:3]
  22e4: s_mov_b64 s[2:3], exec
  22e8: v_cmpx_ne_u32_e32 0, v14
  22ec: s_nop 0
  22f0: v_mov_b32_e32 v13, 0
  22f4: s_nop 0
  22f8: s_mov_b64 exec, s[2:3]
  22fc: v_mov_b32_e32 v14, 0
  2300: v_cmp_eq_u32_e32 vcc, -1, v13
  2304: v_mov_b32_e32 v32, 0
  2308: v_mov_b32_e32 v15, v14
  230c: v_mov_b32_e32 v16, v14
  2310: s_xor_b64 s[2:3], vcc, -1
  2314: s_and_saveexec_b64 s[2:3], s[2:3]
  2318: s_cbranch_execz 0x95                                 ; -> L_2570
  231c: s_nop 0
  2320: v_subrev_f32_e32 v14, s64, v24
  2324: v_subrev_f32_e32 v16, s63, v23
  2328: v_subrev_f32_e32 v24, s65, v25
  232c: v_subrev_f32_e32 v15, s63, v5
  2330: s_mov_b64 s[4:5], exec
  2334: v_mul_legacy_f32_e32 v23, v14, v17
  2338: v_subrev_f32_e32 v14, s64, v6
  233c: v_fmac_f32_e32 v23, v16, v18
  2340: v_mul_legacy_f32_e32 v25, v14, v17
  2344: v_subrev_f32_e32 v16, s65, v7
  2348: v_fmac_f32_e32 v23, v24, v20
  234c: v_fmac_f32_e32 v25, v15, v18
  2350: v_sub_f32_e64 v24, v27, |v23|
  2358: v_fmac_f32_e32 v25, v16, v20
  235c: v_cmpx_lt_f32_e64 |v25|, v24
  2364: s_cbranch_execz 16                                   ; -> L_23a8
  2368: v_cmp_le_f32_e32 vcc, 0, v23
  236c: s_mov_b64 s[8:9], exec
  2370: v_cndmask_b32_e64 v12, -1.0, 1.0, vcc
  2378: v_mul_legacy_f32_e32 v23, s29, v12
  237c: v_mul_legacy_f32_e32 v24, s28, v12
  2380: v_mul_legacy_f32_e32 v12, s30, v12
  2384: v_mul_legacy_f32_e32 v23, v14, v23
  2388: v_mov_b32_e32 v14, 0
  238c: v_fmac_f32_e32 v23, v15, v24
  2390: v_fmac_f32_e32 v23, v16, v12
  2394: v_cmpx_le_f32_e32 0, v23
  2398: v_mov_b32_e32 v14, 1
  239c: s_nop 0
  23a0: s_mov_b64 exec, s[8:9]
  23a4: v_mov_b32_e32 v12, -1
L_23a8:
  23a8: s_andn2_b64 exec, s[4:5], exec
  23ac: s_nop 0
  23b0: v_mov_b32_e32 v14, 1
  23b4: s_nop 0
  23b8: s_mov_b64 exec, s[4:5]
  23bc: s_mov_b64 s[4:5], exec
  23c0: v_cmpx_ne_u32_e32 0, v14
  23c4: s_nop 0
  23c8: v_mov_b32_e32 v12, 0
  23cc: s_nop 0
  23d0: s_mov_b64 exec, s[4:5]
  23d4: v_mov_b32_e32 v14, 0
  23d8: v_cmp_eq_u32_e32 vcc, -1, v12
  23dc: v_mov_b32_e32 v32, 0
  23e0: v_mov_b32_e32 v15, v14
  23e4: v_mov_b32_e32 v16, v14
  23e8: s_xor_b64 s[4:5], vcc, -1
  23ec: s_and_saveexec_b64 s[4:5], s[4:5]
  23f0: s_cbranch_execz 95                                   ; -> L_2570
  23f4: s_nop 0
  23f8: s_add_i32 s62, s62, s69
  23fc: s_add_i32 s8, s75, s69
  2400: s_add_i32 s75, s75, s62
  2404: v_rsq_f32_e32 v23, v19
  2408: s_buffer_load_dwordx2 s[8:9], s[20:23], s8
  2410: s_buffer_load_dwordx2 s[32:33], s[20:23], s75
  2418: v_mul_legacy_f32_e32 v24, v21, v20
  241c: v_mul_legacy_f32_e32 v27, v22, v18
  2420: v_sqrt_f32_e32 v16, v19
  2424: v_mov_b32_e32 v32, -1
  2428: v_fma_f32 v18, v26, v18, -v24
  2430: v_rcp_f32_e32 v15, v28
  2434: v_mul_legacy_f32_e32 v14, v30, v23
  2438: v_mul_legacy_f32_e32 v23, v26, v17
  243c: v_cmp_lt_f32_e32 vcc, 0, v16
  2440: v_mul_legacy_f32_e64 v16, 0x3f490fdb, s51            ; 0x3f490fdb=0.7853982f
  244c: v_fma_f32 v20, v22, v20, -v23
  2454: v_fma_f32 v23, v21, v17, -v27
  245c: v_cndmask_b32_e32 v14, 0, v14, vcc
  2460: v_mul_legacy_f32_e64 v15, v29, v15 clamp
  2468: v_cmp_lt_f32_e32 vcc, 0, v28
  246c: s_waitcnt lgkmcnt(0)
  2470: v_sub_f32_e64 v19, s33, s9
  2478: v_sub_f32_e64 v28, s29, s13
  2480: v_max_f32_e64 v14, v14, v14 clamp
  2488: v_sub_f32_e64 v29, s30, s14
  2490: v_cndmask_b32_e32 v15, 1.0, v15, vcc
  2494: v_fma_f32 v19, v19, v14, s9
  249c: v_fma_f32 v21, v28, v14, s13
  24a4: v_mul_legacy_f32_e32 v16, v16, v15
  24a8: v_fma_f32 v22, v29, v14, s14
  24b0: v_fma_f32 v15, -v15, s50, 1.0
  24b8: v_mul_legacy_f32_e32 v16, v16, v19
  24bc: v_mul_legacy_f32_e32 v19, 0.15915494, v16
  24c0: v_trunc_f32_e32 v19, v19
  24c4: v_fma_f32 v16, v16, 0.15915494, -v19
  24cc: v_sub_f32_e64 v19, s28, s12
  24d4: v_sin_f32_e32 v25, v16
  24d8: v_fma_f32 v19, v19, v14, s12
  24e0: v_cos_f32_e32 v16, v16
  24e4: v_mul_legacy_f32_e32 v18, v25, v18
  24e8: v_mul_legacy_f32_e32 v20, v25, v20
  24ec: v_mul_legacy_f32_e32 v17, v25, v23
  24f0: v_mul_legacy_f32_e32 v24, v18, v19
  24f4: v_mul_legacy_f32_e32 v23, v20, v22
  24f8: v_mul_legacy_f32_e32 v25, v17, v21
  24fc: v_fma_f32 v24, v20, v21, -v24
  2504: v_fma_f32 v23, v17, v19, -v23
  250c: v_fma_f32 v25, v18, v22, -v25
  2514: v_fmac_f32_e32 v24, v16, v22
  2518: v_fmac_f32_e32 v23, v16, v21
  251c: v_fmac_f32_e32 v25, v16, v19
  2520: v_sub_f32_e64 v16, s32, s8
  2528: v_mul_legacy_f32_e32 v27, v24, v20
  252c: v_mul_legacy_f32_e32 v26, v23, v17
  2530: v_mul_legacy_f32_e32 v28, v25, v18
  2534: v_fma_f32 v14, v16, v14, s8
  253c: v_fma_f32 v16, v24, v18, -v26
  2544: v_fma_f32 v23, v23, v20, -v28
  254c: v_fma_f32 v18, v25, v17, -v27
  2554: v_mul_legacy_f32_e32 v20, v14, v15
  2558: v_fmac_f32_e32 v19, 2.0, v16
  255c: v_fmac_f32_e32 v22, 2.0, v23
  2560: v_fmac_f32_e32 v21, 2.0, v18
  2564: v_mul_legacy_f32_e32 v16, v20, v19
  2568: v_mul_legacy_f32_e32 v14, v20, v22
  256c: v_mul_legacy_f32_e32 v15, v20, v21
L_2570:
  2570: s_mov_b64 exec, s[52:53]
  2574: s_nop 0
L_2578:
  2578: s_mov_b64 exec, s[10:11]
  257c: s_mov_b64 s[0:1], exec
  2580: v_cmpx_eq_u32_e32 -1, v32
  2584: s_cbranch_execz 14                                   ; -> L_25c0
  2588: v_add_nc_u32_e32 v4, 1, v4
  258c: s_waitcnt lgkmcnt(0)
  2590: s_cmp_lg_u32 s74, 2
  2594: s_cbranch_scc1 6                                     ; -> L_25b0
  2598: s_buffer_load_dword s2, s[24:27], 0x90
  25a0: s_waitcnt lgkmcnt(0)
  25a4: v_mul_legacy_f32_e32 v16, s2, v16
  25a8: v_mul_legacy_f32_e32 v15, s2, v15
  25ac: v_mul_legacy_f32_e32 v14, s2, v14
L_25b0:
  25b0: v_add_f32_e32 v9, v16, v9
  25b4: v_add_f32_e32 v8, v15, v8
  25b8: v_add_f32_e32 v3, v14, v3
  25bc: s_nop 0
L_25c0:
  25c0: s_mov_b64 exec, s[0:1]
  25c4: s_add_i32 s83, s83, 1
  25c8: s_cmp_eq_u32 s83, s6
  25cc: s_cbranch_scc0 -2362                                 ; -> L_00e8
  25d0: s_branch 3                                           ; -> L_25e0
L_25d4:
  25d4: v_mov_b32_e32 v9, v3
  25d8: v_mov_b32_e32 v8, v3
  25dc: v_mov_b32_e32 v4, 0
L_25e0:
  25e0: v_cmpx_ne_u32_e32 0, v4
  25e4: s_cbranch_execz 25                                   ; -> L_264c
  25e8: s_load_dwordx8 s[0:7], s[48:49], 64
  25f0: v_cvt_f32_u32_e32 v4, v4
  25f4: s_waitcnt lgkmcnt(0)
  25f8: s_buffer_load_dword s8, s[16:19], 0xc4
  2600: v_rcp_iflag_f32_e32 v10, v4
  2604: image_load v[11:13], v[0:2], s[0:7] dmask:0x7 dim:SQ_RSRC_IMG_3D unorm
  260c: s_waitcnt vmcnt(0)
  2610: v_fma_f32 v6, v8, v10, v12
  2618: v_fma_f32 v7, v3, v10, v13
  2620: v_fmac_f32_e32 v11, v9, v10
  2624: s_waitcnt lgkmcnt(0)
  2628: v_med3_f32 v4, v6, -s8, s8
  2630: v_med3_f32 v5, v7, -s8, s8
  2638: v_med3_f32 v3, v11, -s8, s8
  2640: v_mov_b32_e32 v6, 1.0
  2644: image_store v[3:6], v[0:2], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
L_264c:
  264c: s_endpgm
