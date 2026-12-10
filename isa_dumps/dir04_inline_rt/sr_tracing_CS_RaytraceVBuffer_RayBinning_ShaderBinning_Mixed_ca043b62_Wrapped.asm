; ============================================================================
; SHADER: sr_tracing:CS_RaytraceVBuffer_RayBinning_ShaderBinning_Mixed_ca043b62_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x65bc (25684B, header) | INSNS: 5016 | BAD: 0 | CONST_POOL: 4608B
; ----------------------------------------------------------------------------
; USED RESOURCES (34 entries):
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=22 sgpr=s0  tbl_off=0x000 (  0) reg=  7 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=346 stride=68 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x090 (144) reg=339 stride=116 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a0 (160) reg=347 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c8 (200) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0e0 (224) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x210 (528) reg=212 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x260 (608) reg=102 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2f0 (752) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x3e8 (1000) reg=101 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x408 (1032) reg= 17 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x420 (1056) reg= 12 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=405 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=408 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=354 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=340 stride=64 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=356 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=396 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg=410 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg=331 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg= 42 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg= 10 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg= 50 stride=8 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x070 (112) reg= 43 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x078 (120) reg= 40 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x080 (128) reg= 41 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x088 (136) reg= 38 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x090 (144) reg= 32 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x098 (152) reg= 36 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0a0 (160) reg= 37 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x0a8 (168) reg=  0 stride=0 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=23 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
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
;   slot= 0 type=table          sgpr=s4..s4 base_reg=204 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=141 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=326 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=324 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=352 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=359 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=355 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=341 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=408 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=354 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=340 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=356 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=405 tbl_off=0x010
;   slot= 2 type=constants      sgpr=s6..s9 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s10..s10 base_reg=0 tbl_off=0x000
;   slot= 0 type=sampler_heap   sgpr=s11..s11 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s56, s5
  0018: s_mov_b32 s57, 0
  001c: v_mov_b32_e32 v5, s12
  0020: s_load_dwordx4 s[0:3], s[56:57], 64
  0028: v_mov_b32_e32 v6, 0
  002c: s_mov_b32 s11, 0
  0030: s_waitcnt lgkmcnt(0)
  0034: buffer_load_format_x v5, v5, s[0:3], 0 idxen
  003c: s_waitcnt vmcnt(0)
  0040: v_readfirstlane_b32 s5, v5
  0044: v_mov_b32_e32 v5, v6
  0048: s_lshr_b32 s0, s5, 27
  004c: s_add_i32 s0, s0, -1
  0050: v_cmp_ge_u32_e32 vcc_lo, s0, v0
  0054: s_and_saveexec_b32 s7, vcc_lo
  0058: s_cbranch_execz 12                                   ; -> L_008c
  005c: s_load_dwordx4 s[0:3], s[56:57], 96
  0064: s_and_b32 s5, s5, 0x7ffffff
  006c: v_add_nc_u32_e32 v0, s5, v0
  0070: s_waitcnt lgkmcnt(0)
  0074: buffer_load_format_x v0, v0, s[0:3], 0 idxen
  007c: s_waitcnt vmcnt(0)
  0080: v_and_b32_e32 v5, 0xffff, v0
  0088: v_lshrrev_b32_e32 v6, 16, v0
L_008c:
  008c: s_mov_b32 exec_lo, s7
  0090: v_mov_b32_e32 v14, 0xffff
  0098: s_mov_b32 s5, 0
  009c: v_mov_b32_e32 v15, v14
  00a0: s_and_saveexec_b32 s58, vcc_lo
  00a4: s_cbranch_execz 0x1834                               ; -> L_6178
  00a8: s_load_dwordx8 s[12:19], s[56:57], 0x280
  00b0: s_load_dwordx4 s[28:31], s[4:5], 0x1020
  00b8: s_cmp_eq_u32 s6, 0
  00bc: s_cselect_b32 s61, exec_lo, 0
  00c0: s_cmp_lg_u32 s6, 0
  00c4: s_waitcnt lgkmcnt(0)
  00c8: image_load v0, v[5:6], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00d0: s_cbranch_scc0 5                                     ; -> L_00e8
  00d4: s_cmp_lg_u32 s6, 1
  00d8: s_cbranch_scc1 6                                     ; -> L_00f4
  00dc: s_buffer_load_dword s0, s[28:31], 16
  00e4: s_branch 6                                           ; -> L_0100
L_00e8:
  00e8: s_buffer_load_dword s0, s[28:31], null
  00f0: s_branch 3                                           ; -> L_0100
L_00f4:
  00f4: s_buffer_load_dword s0, s[28:31], 32
  00fc: s_nop 0
L_0100:
  0100: s_waitcnt lgkmcnt(0)
  0104: v_mov_b32_e32 v7, s0
  0108: s_andn2_b32 vcc_lo, exec_lo, s61
  010c: s_cbranch_vccz 5                                     ; -> L_0124
  0110: s_cmp_lg_u32 s6, 1
  0114: s_cbranch_scc1 6                                     ; -> L_0130
  0118: s_buffer_load_dword s0, s[28:31], 64
  0120: s_branch 5                                           ; -> L_0138
L_0124:
  0124: s_buffer_load_dword s0, s[28:31], 48
  012c: s_branch 2                                           ; -> L_0138
L_0130:
  0130: s_buffer_load_dword s0, s[28:31], 80
L_0138:
  0138: s_waitcnt lgkmcnt(0)
  013c: v_mov_b32_e32 v8, s0
  0140: v_mov_b32_e32 v17, v6
  0144: v_mov_b32_e32 v18, v5
  0148: v_cmp_eq_f32_e32 vcc_lo, v7, v8
  014c: s_and_b32 vcc_lo, exec_lo, vcc_lo
  0150: s_cbranch_vccnz 60                                   ; -> L_0244
  0154: s_lshl_b32 s0, s6, 4
  0158: s_add_i32 s1, s6, 3
  015c: s_or_b32 s0, s0, 8
  0160: s_lshl_b32 s2, s1, 4
  0164: s_buffer_load_dwordx2 s[0:1], s[28:31], s0
  016c: s_buffer_load_dwordx2 s[2:3], s[28:31], s2
  0174: s_waitcnt lgkmcnt(0)
  0178: v_mul_f32_e64 v7, s1, s3
  0180: v_mul_f32_e64 v8, s0, s2
  0188: s_mov_b32 s2, 0x19660d
  0190: s_add_i32 s0, s6, 32
  0194: v_rndne_f32_e32 v7, v7
  0198: v_rndne_f32_e32 v8, v8
  019c: s_lshl_b32 s0, s0, 4
  01a0: s_buffer_load_dwordx2 s[0:1], s[28:31], s0
  01a8: v_cvt_u32_f32_e32 v7, v7
  01ac: v_cvt_u32_f32_e32 v8, v8
  01b0: v_mul_lo_u32 v7, v7, v6
  01b8: v_mul_lo_u32 v8, v8, v5
  01c0: v_mul_lo_u32 v9, v7, s2
  01c8: v_add_nc_u32_e32 v9, 0x3c6ef35f, v9                  ; 0x3c6ef35f=0.01458439f
  01d0: v_add_nc_u32_e32 v10, v9, v8
  01d4: v_mul_lo_u32 v10, v10, s2
  01dc: v_add_nc_u32_e32 v10, 0x3c6ef35f, v10                ; 0x3c6ef35f=0.01458439f
  01e4: v_mul_lo_u32 v11, v10, s2
  01ec: v_lshrrev_b32_e32 v12, 16, v10
  01f0: v_add_nc_u32_e32 v9, v11, v9
  01f4: v_xor_b32_sdwa v9, v9, v9 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  01fc: v_mul_lo_u32 v11, v9, s2
  0204: v_xad_u32 v10, v12, v10, v11
  020c: v_mul_lo_u32 v11, v10, s2
  0214: v_add_nc_u32_e32 v9, v11, v9
  0218: v_lshrrev_b32_e32 v11, 16, v10
  021c: v_lshrrev_b32_e32 v12, 16, v9
  0220: s_waitcnt lgkmcnt(0)
  0224: v_xad_u32 v10, v11, v10, s0
  022c: v_xad_u32 v9, v12, v9, s1
  0234: v_and_b32_e32 v10, 1, v10
  0238: v_and_b32_e32 v9, 1, v9
  023c: v_add_nc_u32_e32 v18, v10, v8
  0240: v_add_nc_u32_e32 v17, v9, v7
L_0244:
  0244: v_mov_b32_e32 v14, 0xffff
  024c: s_mov_b32 s59, exec_lo
  0250: v_mov_b32_e32 v15, v14
  0254: s_waitcnt vmcnt(0)
  0258: v_cmpx_ne_u32_e32 -1, v0
  025c: s_cbranch_execz 0x17c6                               ; -> L_6178
  0260: v_lshrrev_b32_e32 v8, 29, v0
  0264: v_lshrrev_b32_e32 v7, 30, v0
  0268: v_mov_b32_e32 v14, 0xffff
  0270: v_and_b32_e32 v8, 1, v8
  0274: v_and_b32_e32 v9, 2, v7
  0278: v_mov_b32_e32 v15, v14
  027c: v_cmp_eq_u32_e32 vcc_lo, 1, v8
  0280: v_cmp_eq_u32_e64 s0, 0, v9
  0288: s_or_b32 s0, vcc_lo, s0
  028c: s_xor_b32 s0, s0, -1
  0290: s_and_saveexec_b32 s60, s0
  0294: s_cbranch_execz 0x17b8                               ; -> L_6178
  0298: s_load_dwordx4 s[32:35], s[56:57], 0xc0
  02a0: s_load_dwordx8 s[12:19], s[56:57], 0x140
  02a8: v_and_b32_e32 v8, 0xfff, v0
  02b0: v_bfe_u32 v9, v0, 12, 12
  02b8: s_buffer_load_dwordx4 s[24:27], s[28:31], 0x2c4
  02c0: v_cvt_f32_u32_e32 v10, v17
  02c4: s_cmp_eq_u32 s6, 2
  02c8: v_cvt_f32_u32_e32 v8, v8
  02cc: v_cvt_f32_u32_e32 v9, v9
  02d0: v_cvt_f32_u32_e32 v11, v18
  02d4: v_add_f32_e32 v10, 0.5, v10
  02d8: v_lshrrev_b32_e32 v14, 26, v0
  02dc: v_mul_f32_e32 v8, 0x39800801, v8                     ; 0x39800801=0.0002442003f
  02e4: v_mul_f32_e32 v9, 0x39800801, v9                     ; 0x39800801=0.0002442003f
  02ec: s_cselect_b32 s7, exec_lo, 0
  02f0: s_cmp_eq_u32 s6, 1
  02f4: v_cmp_eq_u32_e64 s2, 3, v7
  02fc: v_mad_f32 v8, v8, 2.0, -1.0
  0304: v_mad_f32 v9, v9, 2.0, -1.0
  030c: s_cselect_b32 s62, exec_lo, 0
  0310: s_waitcnt lgkmcnt(0)
  0314: s_buffer_load_dwordx4 s[20:23], s[32:35], 40
  031c: image_load v12, v[5:6], s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0324: s_buffer_load_dwordx2 s[36:37], s[32:35], 76
  032c: v_sub_f32_e64 v15, 1.0, |v8|
  0334: s_buffer_load_dwordx4 s[12:15], s[32:35], 16
  033c: s_buffer_load_dwordx4 s[16:19], s[32:35], 28
  0344: v_mov_b32_e32 v16, s25
  0348: v_add_f32_e32 v11, 0.5, v11
  034c: v_sub_f32_e64 v15, v15, |v9|
  0354: v_and_b32_e32 v7, 1, v14
  0358: v_lshrrev_b32_e32 v19, 27, v0
  035c: v_cndmask_b32_e64 v16, s24, v16, s62
  0364: v_cmp_le_f32_e32 vcc_lo, 0, v9
  0368: v_max_f32_e64 v14, -v15, -v15 clamp
  0370: v_cmp_le_f32_e64 s0, 0, v8
  0378: v_mov_b32_e32 v20, 0xc5
  0380: v_readfirstlane_b32 s1, v16
  0384: v_and_b32_e32 v16, 1, v19
  0388: s_cmp_eq_u32 s6, 2
  038c: v_cndmask_b32_e64 v19, v14, -v14, s0
  0394: v_cndmask_b32_e64 v14, v14, -v14, vcc_lo
  039c: s_waitcnt lgkmcnt(0)
  03a0: s_cselect_b32 s15, s26, s1
  03a4: v_mul_f32_e32 v10, s37, v10
  03a8: v_mul_f32_e32 v11, s36, v11
  03ac: v_add_f32_e32 v23, v8, v19
  03b0: v_add_f32_e32 v9, v9, v14
  03b4: v_and_b32_e32 v13, 0x8000000, v0
  03bc: v_mad_f32 v10, v10, -2.0, 1.0
  03c4: v_mad_f32 v25, v11, 2.0, -1.0
  03cc: v_and_b32_e32 v0, 0x10000000, v0                     ; 0x10000000=f16(0,0.00048828)
  03d4: v_mul_f32_e32 v21, v9, v9
  03d8: s_and_b32 s19, s15, 0xff
  03e0: v_mul_f32_e32 v14, s17, v10
  03e4: v_mul_f32_e32 v19, s13, v10
  03e8: v_mul_f32_e32 v10, s21, v10
  03ec: v_mac_f32_e32 v21, v23, v23
  03f0: s_bfe_u32 s23, s15, 0x80008
  03f8: v_mac_f32_e32 v14, s16, v25
  03fc: v_mac_f32_e32 v19, s12, v25
  0400: v_mac_f32_e32 v10, s20, v25
  0404: v_mac_f32_e32 v21, v15, v15
  0408: s_cmp_lg_u32 s6, 0
  040c: v_add_f32_e32 v11, s18, v14
  0410: v_add_f32_e32 v27, s14, v19
  0414: v_add_f32_e32 v31, s22, v10
  0418: v_cndmask_b32_e64 v19, 0xd5, v20, s7
  0424: v_rsq_f32_e32 v20, v21
  0428: v_mul_f32_e32 v14, v11, v11
  042c: s_cselect_b32 s0, exec_lo, 0
  0430: v_cmp_eq_u32_e64 s1, 0, v0
  0438: s_or_b32 s12, s0, s2
  043c: v_cmp_eq_u32_e64 s0, 1, v7
  0444: v_mac_f32_e32 v14, v27, v27
  0448: v_cmp_eq_u32_e32 vcc_lo, 1, v16
  044c: v_cmp_eq_u32_e64 s3, 0, v13
  0454: v_readfirstlane_b32 s40, v19
  0458: v_mul_f32_e32 v26, v9, v20
  045c: v_mac_f32_e32 v14, v31, v31
  0460: v_mul_f32_e32 v9, v15, v20
  0464: v_mul_f32_e32 v0, v23, v20
  0468: v_mov_b32_e32 v19, s23
  046c: v_mov_b32_e32 v20, s19
  0470: v_rsq_f32_e32 v8, v14
  0474: s_or_b32 s3, s12, s3
  0478: s_xor_b32 s3, s3, -1
  047c: v_mul_f32_e64 v15, v11, -v8
  0484: v_mul_f32_e64 v14, v27, -v8
  048c: v_mul_f32_e64 v16, v31, -v8
  0494: v_mul_f32_e32 v7, v15, v26
  0498: v_mad_f32 v7, -v14, v0, -v7
  04a0: v_mad_f32 v8, -v16, v9, v7
  04a8: v_add_f32_e32 v23, v8, v8
  04ac: v_mad_f32 v7, -v26, v23, -v15
  04b4: v_mad_f32 v9, -v9, v23, -v16
  04bc: v_mad_f32 v0, -v0, v23, -v14
  04c4: v_mul_f32_e32 v32, 0, v7
  04c8: v_mul_f32_e32 v33, 0, v9
  04cc: s_waitcnt vmcnt(0)
  04d0: v_mul_f32_e32 v26, v31, v12
  04d4: v_mul_f32_e32 v27, v27, v12
  04d8: v_mul_f32_e32 v25, v11, v12
  04dc: v_mul_f32_e32 v31, 0, v0
  04e0: v_mad_f32 v23, 0, v9, v26
  04e8: v_mad_f32 v10, 0, v0, v27
  04f0: v_mad_f32 v22, 0, v7, v25
  04f8: v_mad_f32 v11, 0x3a03126f, -v26, v23                 ; 0x3a03126f=0.0005f
  0504: v_mad_f32 v8, 0x3a03126f, -v27, v10                  ; 0x3a03126f=0.0005f
  0510: v_mad_f32 v10, 0x3a03126f, -v25, v22                 ; 0x3a03126f=0.0005f
  051c: s_and_saveexec_b32 s3, s3
  0520: s_min_u32 s13, s23, 1
  0524: s_min_u32 s12, s19, 1
  0528: v_mov_b32_e32 v19, s13
  052c: v_mov_b32_e32 v20, s12
  0530: s_mov_b32 exec_lo, s3
  0534: s_lshr_b32 s3, s15, 16
  0538: v_cvt_f32_u32_e32 v20, v20
  053c: v_cvt_f32_f16_e32 v21, s3
  0540: v_cvt_f32_u32_e32 v19, v19
  0544: v_mov_b32_e32 v41, 0
  0548: v_rcp_f32_e32 v21, v21
  054c: v_sub_f32_e32 v20, v20, v19
  0550: v_mul_f32_e64 v21, v12, v21 clamp
  0558: v_mac_f32_e32 v19, v20, v21
  055c: v_ceil_f32_e32 v19, v19
  0560: v_cvt_u32_f32_e32 v22, v19
  0564: v_cmp_ne_u32_e64 s3, 0, v22
  056c: s_and_b32 s3, vcc_lo, s3
  0570: s_and_saveexec_b32 s3, s3
  0574: s_cbranch_execz 10                                   ; -> L_05a0
  0578: s_buffer_load_dword s12, s[28:31], 0x268
  0580: s_and_b32 s13, s6, 31
  0584: s_lshl_b32 s13, 1, s13
  0588: s_waitcnt lgkmcnt(0)
  058c: s_and_b32 s12, s13, s12
  0590: s_bitset0_b32 s12, 31
  0594: s_cmp_lg_u32 s12, 0
  0598: s_cselect_b32 s12, -1, 0
  059c: v_mov_b32_e32 v41, s12
L_05a0:
  05a0: s_mov_b32 exec_lo, s3
  05a4: s_andn2_b32 vcc_lo, exec_lo, s61
  05a8: s_cbranch_vccz 5                                     ; -> L_05c0
  05ac: s_andn2_b32 vcc_lo, exec_lo, s62
  05b0: s_cbranch_vccnz 6                                    ; -> L_05cc
  05b4: s_buffer_load_dword s3, s[28:31], 0x170
  05bc: s_branch 6                                           ; -> L_05d8
L_05c0:
  05c0: s_buffer_load_dword s3, s[28:31], 0xac
  05c8: s_branch 3                                           ; -> L_05d8
L_05cc:
  05cc: s_buffer_load_dword s3, s[28:31], 0x278
  05d4: s_nop 0
L_05d8:
  05d8: s_buffer_load_dword s63, s[28:31], 0x1ac
  05e0: s_load_dwordx4 s[36:39], s[4:5], 0x240
  05e8: s_load_dwordx4 s[12:15], s[56:57], 0x80
  05f0: v_add_f32_e32 v38, 0, v10
  05f4: v_add_f32_e32 v37, 0, v8
  05f8: v_add_f32_e32 v39, 0, v11
  05fc: s_waitcnt lgkmcnt(0)
  0600: v_mov_b32_e32 v23, s3
  0604: v_mov_b32_e32 v27, 0
  0608: v_cmp_class_f32_e64 s15, v38, 3
  0610: v_cmp_class_f32_e64 s3, v37, 3
  0618: v_mov_b32_e32 v24, 0
  061c: v_mov_b32_e32 v26, -1
  0620: v_cmp_class_f32_e64 s14, v39, 3
  0628: v_mov_b32_e32 v30, -1.0
  062c: s_or_b32 s3, s3, s15
  0630: v_mov_b32_e32 v20, 31
  0634: v_mov_b32_e32 v21, v26
  0638: v_mov_b32_e32 v25, v26
  063c: v_mov_b32_e32 v28, v26
  0640: v_mov_b32_e32 v35, v27
  0644: v_mov_b32_e32 v45, v27
  0648: v_mov_b32_e32 v46, v27
  064c: v_mov_b32_e32 v44, v27
  0650: v_mov_b32_e32 v34, v24
  0654: v_mov_b32_e32 v36, v24
  0658: v_mov_b32_e32 v29, v24
  065c: v_mov_b32_e32 v19, v24
  0660: s_or_b32 s3, s3, s14
  0664: s_andn2_b32 vcc_lo, exec_lo, s7
  0668: s_xor_b32 s3, s3, -1
  066c: s_cbranch_vccnz 0x93                                 ; -> L_08bc
  0670: s_and_saveexec_b32 s41, s3
  0674: s_cbranch_execz 0xcea                                ; -> L_3a20
  0678: v_cmp_class_f32_e64 s7, v38, 0x204
  0684: v_cmp_class_f32_e64 s14, v37, 0x204
  0690: v_mov_b32_e32 v27, 0
  0694: v_mov_b32_e32 v24, 0
  0698: v_mov_b32_e32 v26, -1
  069c: v_cmp_class_f32_e64 s3, v39, 0x204
  06a8: s_or_b32 s7, s14, s7
  06ac: v_mov_b32_e32 v44, v27
  06b0: v_mov_b32_e32 v19, v24
  06b4: v_mov_b32_e32 v29, v24
  06b8: v_mov_b32_e32 v36, v24
  06bc: v_mov_b32_e32 v34, v24
  06c0: v_mov_b32_e32 v46, v27
  06c4: v_mov_b32_e32 v45, v27
  06c8: v_mov_b32_e32 v35, v27
  06cc: v_mov_b32_e32 v28, v26
  06d0: v_mov_b32_e32 v25, v26
  06d4: v_mov_b32_e32 v21, v26
  06d8: v_mov_b32_e32 v20, 31
  06dc: v_mov_b32_e32 v30, -1.0
  06e0: s_or_b32 s3, s7, s3
  06e4: s_xor_b32 s3, s3, -1
  06e8: s_and_saveexec_b32 s42, s3
  06ec: s_cbranch_execz 0xccc                                ; -> L_3a20
  06f0: v_cmp_class_f32_e64 s7, v7, 3
  06f8: v_cmp_class_f32_e64 s14, v0, 3
  0700: v_mov_b32_e32 v27, 0
  0704: v_mov_b32_e32 v24, 0
  0708: v_mov_b32_e32 v26, -1
  070c: v_cmp_class_f32_e64 s3, v9, 3
  0714: s_or_b32 s7, s14, s7
  0718: v_mov_b32_e32 v44, v27
  071c: v_mov_b32_e32 v19, v24
  0720: v_mov_b32_e32 v29, v24
  0724: v_mov_b32_e32 v36, v24
  0728: v_mov_b32_e32 v34, v24
  072c: v_mov_b32_e32 v46, v27
  0730: v_mov_b32_e32 v45, v27
  0734: v_mov_b32_e32 v35, v27
  0738: v_mov_b32_e32 v28, v26
  073c: v_mov_b32_e32 v25, v26
  0740: v_mov_b32_e32 v21, v26
  0744: v_mov_b32_e32 v20, 31
  0748: v_mov_b32_e32 v30, -1.0
  074c: s_or_b32 s3, s7, s3
  0750: s_xor_b32 s3, s3, -1
  0754: s_and_saveexec_b32 s43, s3
  0758: s_cbranch_execz 0xcb1                                ; -> L_3a20
  075c: v_cmp_class_f32_e64 s7, v7, 0x204
  0768: v_cmp_class_f32_e64 s14, v0, 0x204
  0774: v_mov_b32_e32 v27, 0
  0778: v_mov_b32_e32 v24, 0
  077c: v_mov_b32_e32 v26, -1
  0780: v_cmp_class_f32_e64 s3, v9, 0x204
  078c: s_or_b32 s7, s14, s7
  0790: v_mov_b32_e32 v44, v27
  0794: v_mov_b32_e32 v19, v24
  0798: v_mov_b32_e32 v29, v24
  079c: v_mov_b32_e32 v36, v24
  07a0: v_mov_b32_e32 v34, v24
  07a4: v_mov_b32_e32 v46, v27
  07a8: v_mov_b32_e32 v45, v27
  07ac: v_mov_b32_e32 v35, v27
  07b0: v_mov_b32_e32 v28, v26
  07b4: v_mov_b32_e32 v25, v26
  07b8: v_mov_b32_e32 v21, v26
  07bc: v_mov_b32_e32 v20, 31
  07c0: v_mov_b32_e32 v30, -1.0
  07c4: s_or_b32 s3, s7, s3
  07c8: s_xor_b32 s3, s3, -1
  07cc: s_and_saveexec_b32 s44, s3
  07d0: s_cbranch_execz 0xc93                                ; -> L_3a20
  07d4: s_and_b32 s24, s12, 0xffffff00
  07dc: s_and_b32 s25, s13, 0xff
  07e4: s_or_b32 s3, s24, 48
  07e8: v_mov_b32_e32 v20, s25
  07ec: v_mov_b32_e32 v19, s3
  07f0: v_mov_b32_e32 v24, 0
  07f4: v_add_f32_e32 v21, v31, v37
  07f8: v_mov_b32_e32 v64, -1
  07fc: v_mov_b32_e32 v31, 0x461c4000                        ; 0x461c4000=10000f
  0804: global_load_dword v54, v[19:20], off
  080c: v_add_f32_e32 v19, v33, v39
  0810: v_add_f32_e32 v20, v32, v38
  0814: v_mbcnt_lo_u32_b32 v25, -1, 0
  081c: s_and_b32 s13, s13, 0xffff
  0824: v_mov_b32_e32 v33, v24
  0828: s_lshr_b64 s[26:27], s[12:13], 8
  082c: v_mov_b32_e32 v32, v24
  0830: v_lshlrev_b32_e32 v29, 2, v25
  0834: v_mov_b32_e32 v55, s26
  0838: v_mov_b32_e32 v27, v24
  083c: v_mov_b32_e32 v28, v31
  0840: v_mov_b32_e32 v26, v24
  0844: v_mov_b32_e32 v37, v24
  0848: v_mov_b32_e32 v38, v31
  084c: v_mov_b32_e32 v25, v31
  0850: v_mov_b32_e32 v30, v31
  0854: v_mov_b32_e32 v57, v24
  0858: v_mov_b32_e32 v66, v64
  085c: v_mov_b32_e32 v65, v64
  0860: v_mov_b32_e32 v35, v21
  0864: v_mov_b32_e32 v36, v20
  0868: v_mov_b32_e32 v44, v19
  086c: v_mov_b32_e32 v43, v24
  0870: v_mov_b32_e32 v40, v24
  0874: v_mov_b32_e32 v39, v24
  0878: v_mov_b32_e32 v34, v24
  087c: v_mov_b32_e32 v45, v0
  0880: v_mov_b32_e32 v47, v7
  0884: v_mov_b32_e32 v53, v9
  0888: v_mov_b32_e32 v46, 31
  088c: v_bfi_b32 v52, 0xffffff80, 0, 0
  0898: s_mov_b32 s53, 0
  089c: s_mov_b32 s45, exec_lo
  08a0: s_mov_b32 s27, exec_lo
  08a4: s_mov_b32 s23, 0
  08a8: ds_write_b32 v29, v64
  08b0: s_waitcnt vmcnt(0)
  08b4: v_mov_b32_e32 v58, v54
  08b8: s_branch 0x97                                        ; -> L_0b18
L_08bc:
  08bc: s_and_saveexec_b32 s41, s3
  08c0: s_cbranch_execz 0xc57                                ; -> L_3a20
  08c4: v_cmp_class_f32_e64 s7, v38, 0x204
  08d0: v_cmp_class_f32_e64 s14, v37, 0x204
  08dc: v_mov_b32_e32 v27, 0
  08e0: v_mov_b32_e32 v24, 0
  08e4: v_mov_b32_e32 v26, -1
  08e8: v_cmp_class_f32_e64 s3, v39, 0x204
  08f4: s_or_b32 s7, s14, s7
  08f8: v_mov_b32_e32 v44, v27
  08fc: v_mov_b32_e32 v19, v24
  0900: v_mov_b32_e32 v29, v24
  0904: v_mov_b32_e32 v36, v24
  0908: v_mov_b32_e32 v34, v24
  090c: v_mov_b32_e32 v46, v27
  0910: v_mov_b32_e32 v45, v27
  0914: v_mov_b32_e32 v35, v27
  0918: v_mov_b32_e32 v28, v26
  091c: v_mov_b32_e32 v25, v26
  0920: v_mov_b32_e32 v21, v26
  0924: v_mov_b32_e32 v20, 31
  0928: v_mov_b32_e32 v30, -1.0
  092c: s_or_b32 s3, s7, s3
  0930: s_xor_b32 s3, s3, -1
  0934: s_and_saveexec_b32 s42, s3
  0938: s_cbranch_execz 0xc39                                ; -> L_3a20
  093c: v_cmp_class_f32_e64 s7, v7, 3
  0944: v_cmp_class_f32_e64 s14, v0, 3
  094c: v_mov_b32_e32 v27, 0
  0950: v_mov_b32_e32 v24, 0
  0954: v_mov_b32_e32 v26, -1
  0958: v_cmp_class_f32_e64 s3, v9, 3
  0960: s_or_b32 s7, s14, s7
  0964: v_mov_b32_e32 v44, v27
  0968: v_mov_b32_e32 v19, v24
  096c: v_mov_b32_e32 v29, v24
  0970: v_mov_b32_e32 v36, v24
  0974: v_mov_b32_e32 v34, v24
  0978: v_mov_b32_e32 v46, v27
  097c: v_mov_b32_e32 v45, v27
  0980: v_mov_b32_e32 v35, v27
  0984: v_mov_b32_e32 v28, v26
  0988: v_mov_b32_e32 v25, v26
  098c: v_mov_b32_e32 v21, v26
  0990: v_mov_b32_e32 v20, 31
  0994: v_mov_b32_e32 v30, -1.0
  0998: s_or_b32 s3, s7, s3
  099c: s_xor_b32 s3, s3, -1
  09a0: s_and_saveexec_b32 s43, s3
  09a4: s_cbranch_execz 0xc1e                                ; -> L_3a20
  09a8: v_cmp_class_f32_e64 s7, v7, 0x204
  09b4: v_cmp_class_f32_e64 s14, v0, 0x204
  09c0: v_mov_b32_e32 v27, 0
  09c4: v_mov_b32_e32 v24, 0
  09c8: v_mov_b32_e32 v26, -1
  09cc: v_cmp_class_f32_e64 s3, v9, 0x204
  09d8: s_or_b32 s7, s14, s7
  09dc: v_mov_b32_e32 v44, v27
  09e0: v_mov_b32_e32 v19, v24
  09e4: v_mov_b32_e32 v29, v24
  09e8: v_mov_b32_e32 v36, v24
  09ec: v_mov_b32_e32 v34, v24
  09f0: v_mov_b32_e32 v46, v27
  09f4: v_mov_b32_e32 v45, v27
  09f8: v_mov_b32_e32 v35, v27
  09fc: v_mov_b32_e32 v28, v26
  0a00: v_mov_b32_e32 v25, v26
  0a04: v_mov_b32_e32 v21, v26
  0a08: v_mov_b32_e32 v20, 31
  0a0c: v_mov_b32_e32 v30, -1.0
  0a10: s_or_b32 s3, s7, s3
  0a14: s_xor_b32 s3, s3, -1
  0a18: s_and_saveexec_b32 s44, s3
  0a1c: s_cbranch_execz 0xc00                                ; -> L_3a20
  0a20: s_and_b32 s24, s12, 0xffffff00
  0a28: s_and_b32 s25, s13, 0xff
  0a30: s_or_b32 s3, s24, 48
  0a34: v_mov_b32_e32 v20, s25
  0a38: v_mov_b32_e32 v19, s3
  0a3c: v_mov_b32_e32 v24, 0
  0a40: v_add_f32_e32 v21, v31, v37
  0a44: v_mov_b32_e32 v62, -1
  0a48: v_mbcnt_lo_u32_b32 v25, -1, 0
  0a50: global_load_dword v46, v[19:20], off
  0a58: v_add_f32_e32 v19, v33, v39
  0a5c: v_add_f32_e32 v20, v32, v38
  0a60: v_mov_b32_e32 v31, 0x461c4000                        ; 0x461c4000=10000f
  0a68: s_and_b32 s13, s13, 0xffff
  0a70: v_cmp_eq_u32_e32 vcc_lo, -1, v41
  0a74: s_lshr_b64 s[26:27], s[12:13], 8
  0a78: v_lshlrev_b32_e32 v27, 2, v25
  0a7c: v_mov_b32_e32 v53, s26
  0a80: v_mov_b32_e32 v33, v24
  0a84: v_mov_b32_e32 v32, v24
  0a88: v_mov_b32_e32 v26, v24
  0a8c: v_mov_b32_e32 v25, v31
  0a90: v_mov_b32_e32 v30, v24
  0a94: v_mov_b32_e32 v37, v24
  0a98: v_mov_b32_e32 v38, v31
  0a9c: v_mov_b32_e32 v28, v31
  0aa0: v_mov_b32_e32 v55, v24
  0aa4: v_mov_b32_e32 v64, v62
  0aa8: v_mov_b32_e32 v63, v62
  0aac: v_mov_b32_e32 v34, v21
  0ab0: v_mov_b32_e32 v35, v20
  0ab4: v_mov_b32_e32 v43, v19
  0ab8: v_mov_b32_e32 v42, v24
  0abc: v_mov_b32_e32 v40, v24
  0ac0: v_mov_b32_e32 v39, v24
  0ac4: v_mov_b32_e32 v29, v24
  0ac8: v_mov_b32_e32 v44, v0
  0acc: v_mov_b32_e32 v45, v7
  0ad0: v_mov_b32_e32 v52, v9
  0ad4: v_mov_b32_e32 v36, 31
  0ad8: v_bfi_b32 v47, 0xffffff80, 0, 0
  0ae4: s_xor_b32 s78, vcc_lo, -1
  0ae8: s_mov_b32 s64, 0
  0aec: s_mov_b32 s46, exec_lo
  0af0: s_mov_b32 s45, exec_lo
  0af4: s_mov_b32 s23, 0
  0af8: ds_write_b32 v27, v62
  0b00: s_waitcnt vmcnt(0)
  0b04: v_mov_b32_e32 v56, v46
  0b08: s_branch 0x5f3                                       ; -> L_22d8
  0b0c: s_nop 0
L_0b10:
  0b10: s_and_b32 exec_lo, s3, s45
  0b14: s_nop 0
L_0b18:
  0b18: v_mov_b32_e32 v56, 3
  0b1c: s_mov_b32 s3, exec_lo
  0b20: s_waitcnt vmcnt(0)
  0b24: v_cmpx_gt_i32_e32 1, v58
  0b28: s_cbranch_execz 0x69                                 ; -> L_0cd0
  0b2c: s_nop 0
  0b30: v_and_b32_e32 v42, 0x7fc, v29
  0b38: v_mov_b32_e32 v56, -1
  0b3c: s_mov_b32 s7, exec_lo
  0b40: ds_wrxchg_rtn_b32 v58, v42, v56
  0b48: v_bfe_u32 v42, v29, 7, 12
  0b50: s_waitcnt lgkmcnt(0)
  0b54: v_cmpx_lt_i32_e32 0, v58
  0b58: v_lshrrev_b32_e32 v56, 20, v29
  0b5c: v_add_nc_u32_e32 v29, 0xffffff80, v29
  0b64: v_bfe_i32 v59, v58, 2, 1
  0b6c: v_cmp_eq_u32_e32 vcc_lo, v42, v56
  0b70: v_bfe_u32 v42, v29, 0, 19
  0b78: v_bfi_b32 v54, v59, v58, v54
  0b80: v_cndmask_b32_e64 v56, 3, 4, vcc_lo
  0b88: v_cndmask_b32_e32 v29, v29, v42, vcc_lo
  0b8c: s_nop 0
  0b90: s_andn2_b32 exec_lo, s7, exec_lo
  0b94: s_cbranch_execz 78                                   ; -> L_0cd0
  0b98: v_mov_b32_e32 v56, 0
  0b9c: s_mov_b32 s12, exec_lo
  0ba0: v_cmpx_ne_u32_e32 0, v42
  0ba4: s_cbranch_execz 74                                   ; -> L_0cd0
  0ba8: v_mov_b32_e32 v58, v55
  0bac: v_mov_b32_e32 v59, 0
  0bb0: v_and_b32_e32 v29, 0x7fc, v29
  0bb8: s_mov_b32 s13, exec_lo
  0bbc: v_lshlrev_b64 v[58:59], 8, v[58:59]
  0bc4: v_or_b32_e32 v29, 0x40000, v29
  0bcc: v_cmpx_eq_u32_e32 0, v57
  0bd0: s_cbranch_execz 15                                   ; -> L_0c10
  0bd4: s_nop 0
  0bd8: v_or_b32_e32 v56, 52, v58
  0bdc: v_mov_b32_e32 v57, v59
  0be0: v_or_b32_e32 v60, 56, v58
  0be4: v_mov_b32_e32 v61, v59
  0be8: global_load_dword v42, v[56:57], off
  0bf0: global_load_dword v56, v[60:61], off
  0bf8: s_waitcnt vmcnt(1)
  0bfc: v_lshrrev_b32_e32 v42, 6, v42
  0c00: s_waitcnt vmcnt(0)
  0c04: v_lshrrev_b32_e32 v56, 2, v56
  0c08: v_sub_nc_u32_e32 v57, v42, v56
  0c0c: s_nop 0
L_0c10:
  0c10: s_mov_b32 exec_lo, s13
  0c14: v_lshrrev_b32_e32 v42, 3, v54
  0c18: v_mov_b32_e32 v56, 3
  0c1c: s_mov_b32 s13, exec_lo
  0c20: v_sub_nc_u32_e32 v42, v42, v57
  0c24: v_lshlrev_b32_e32 v42, 2, v42
  0c28: v_add_co_u32 v58, vcc_lo, v42, v58
  0c30: v_add_co_ci_u32_e32 v59, vcc_lo, 0, v59, vcc_lo
  0c34: global_load_dword v58, v[58:59], off
  0c3c: s_waitcnt vmcnt(0)
  0c40: v_cmpx_gt_i32_e32 1, v58
  0c44: s_cbranch_execz 34                                   ; -> L_0cd0
  0c48: v_mov_b32_e32 v56, 0
  0c4c: s_mov_b32 s14, exec_lo
  0c50: v_cmpx_lt_i32_e32 0, v34
  0c54: s_cbranch_execz 28                                   ; -> L_0cc8
  0c58: s_or_b32 s15, s24, 52
  0c5c: v_mov_b32_e32 v58, s25
  0c60: v_mov_b32_e32 v57, s15
  0c64: s_or_b32 s16, s24, 56
  0c68: s_or_b32 s15, s24, 0x74
  0c70: v_mov_b32_e32 v56, s16
  0c74: global_load_dword v42, v[57:58], off
  0c7c: v_mov_b32_e32 v57, s25
  0c80: global_load_dword v54, v[56:57], off
  0c88: v_lshrrev_b32_e32 v56, 3, v34
  0c8c: v_mov_b32_e32 v57, 0
  0c90: v_lshlrev_b64 v[56:57], 6, v[56:57]
  0c98: v_add_co_u32 v56, vcc_lo, s15, v56
  0ca0: v_add_co_ci_u32_e32 v57, vcc_lo, s25, v57, vcc_lo
  0ca4: global_load_dword v58, v[56:57], off
  0cac: v_mov_b32_e32 v56, 4
  0cb0: s_waitcnt vmcnt(2)
  0cb4: v_lshrrev_b32_e32 v42, 6, v42
  0cb8: s_waitcnt vmcnt(1)
  0cbc: v_lshrrev_b32_e32 v54, 2, v54
  0cc0: v_sub_nc_u32_e32 v57, v42, v54
  0cc4: s_nop 0
L_0cc8:
  0cc8: s_mov_b32 exec_lo, s14
  0ccc: v_mov_b32_e32 v54, v34
L_0cd0:
  0cd0: s_mov_b32 exec_lo, s3
  0cd4: s_add_i32 s53, s53, 1
  0cd8: s_mov_b32 s46, exec_lo
  0cdc: s_cmp_le_u32 s63, s53
  0ce0: s_cselect_b32 s7, 1, 0
  0ce4: s_cselect_b32 s3, exec_lo, 0
  0ce8: v_and_b32_e64 v42, s7, 1
  0cf0: v_cndmask_b32_e64 v56, v56, 0, s3
  0cf8: v_cmp_eq_u32_e32 vcc_lo, 1, v42
  0cfc: v_cndmask_b32_e64 v42, 0, -1, vcc_lo
  0d04: v_cmp_eq_u32_e32 vcc_lo, 4, v56
  0d08: v_cndmask_b32_e64 v55, v55, s26, vcc_lo
  0d10: v_cndmask_b32_e32 v45, v45, v0, vcc_lo
  0d14: v_cndmask_b32_e32 v47, v47, v7, vcc_lo
  0d18: v_cndmask_b32_e32 v53, v53, v9, vcc_lo
  0d1c: v_cndmask_b32_e32 v35, v35, v21, vcc_lo
  0d20: v_cndmask_b32_e32 v36, v36, v20, vcc_lo
  0d24: v_cndmask_b32_e32 v44, v44, v19, vcc_lo
  0d28: v_cndmask_b32_e64 v56, v56, 3, vcc_lo
  0d30: v_cndmask_b32_e64 v34, v34, 0, vcc_lo
  0d38: v_cmpx_eq_u32_e32 3, v56
  0d3c: s_cbranch_execz 0x3e8                                ; -> L_1ce0
  0d40: v_mov_b32_e32 v56, 0
  0d44: v_rcp_f32_e32 v61, v45
  0d48: s_mov_b32 s12, 0
  0d4c: s_brev_b32 s13, 1
  0d50: s_mov_b32 s14, -1
  0d54: v_lshlrev_b64 v[59:60], 5, v[55:56]
  0d5c: v_rcp_f32_e32 v62, v47
  0d60: s_mov_b32 s15, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  0d68: s_waitcnt vmcnt(0)
  0d6c: v_and_b32_e32 v67, 6, v58
  0d70: s_mov_b32 s3, exec_lo
  0d74: v_rcp_f32_e32 v63, v53
  0d78: v_add_co_u32 v59, vcc_lo, v59, v58
  0d80: v_add_co_ci_u32_e32 v60, vcc_lo, 0, v60, vcc_lo
  0d84: image_bvh64_intersect_ray v[59:62], [v59,v60,v31,v35,v36,v44,v45,v47,v53,v61,v62,v63], s[12:15]
  0d98: v_and_b32_e32 v63, 7, v58
  0d9c: v_cmpx_ne_u32_e32 4, v67
  0da0: s_cbranch_execz 23                                   ; -> L_0e00
  0da4: s_nop 0
  0da8: v_lshrrev_b32_e32 v48, 3, v58
  0dac: v_mov_b32_e32 v49, 0
  0db0: v_lshlrev_b64 v[50:51], 8, v[55:56]
  0db8: v_lshlrev_b64 v[48:49], 6, v[48:49]
  0dc0: v_add_co_u32 v48, vcc_lo, v50, v48
  0dc8: v_add_co_ci_u32_e32 v49, vcc_lo, v51, v49, vcc_lo
  0dcc: v_cmp_eq_u32_e32 vcc_lo, 6, v63
  0dd0: v_or_b32_e32 v48, 48, v48
  0dd4: v_cndmask_b32_e32 v45, v45, v0, vcc_lo
  0dd8: v_cndmask_b32_e32 v47, v47, v7, vcc_lo
  0ddc: global_load_dwordx4 v[48:51], v[48:49], off
  0de4: v_cndmask_b32_e32 v53, v53, v9, vcc_lo
  0de8: v_cndmask_b32_e32 v35, v35, v21, vcc_lo
  0dec: v_cndmask_b32_e32 v36, v36, v20, vcc_lo
  0df0: v_cndmask_b32_e32 v44, v44, v19, vcc_lo
  0df4: v_cndmask_b32_e32 v34, v34, v58, vcc_lo
  0df8: v_cndmask_b32_e32 v24, v58, v24, vcc_lo
  0dfc: s_nop 0
L_0e00:
  0e00: s_mov_b32 exec_lo, s3
  0e04: v_min3_u32 v56, v66, v65, v64
  0e0c: s_mov_b32 s3, exec_lo
  0e10: v_cmpx_ne_u32_e32 -1, v56
  0e14: s_cbranch_execz 38                                   ; -> L_0eb0
  0e18: v_med3_u32 v68, v66, v65, v64
  0e20: s_mov_b32 s7, exec_lo
  0e24: v_cmpx_ne_u32_e32 -1, v68
  0e28: s_cbranch_execz 23                                   ; -> L_0e88
  0e2c: s_nop 0
  0e30: v_max3_u32 v64, v66, v65, v64
  0e38: s_mov_b32 s12, exec_lo
  0e3c: v_cmpx_ne_u32_e32 -1, v64
  0e40: v_add_nc_u32_e32 v29, 0x80, v29
  0e48: v_bfe_u32 v64, v64, 0, 29
  0e50: v_and_b32_e32 v65, 0x7fc, v29
  0e58: ds_write_b32 v65, v64
  0e60: s_mov_b32 exec_lo, s12
  0e64: v_add_nc_u32_e32 v29, 0x80, v29
  0e6c: v_bfe_u32 v64, v68, 0, 29
  0e74: v_and_b32_e32 v65, 0x7fc, v29
  0e7c: ds_write_b32 v65, v64
  0e84: s_nop 0
L_0e88:
  0e88: s_mov_b32 exec_lo, s7
  0e8c: v_add_nc_u32_e32 v29, 0x80, v29
  0e94: v_bfe_u32 v56, v56, 0, 29
  0e9c: v_and_b32_e32 v64, 0x7fc, v29
  0ea4: ds_write_b32 v64, v56
  0eac: s_nop 0
L_0eb0:
  0eb0: s_mov_b32 exec_lo, s3
  0eb4: s_mov_b32 s7, exec_lo
  0eb8: v_cmpx_eq_u32_e32 6, v67
  0ebc: s_cbranch_execz 0x70                                 ; -> L_1080
  0ec0: s_lshl_b32 s3, s40, 24
  0ec4: v_mov_b32_e32 v64, -1
  0ec8: s_waitcnt vmcnt(0)
  0ecc: v_and_b32_e32 v56, s3, v48
  0ed0: v_cmp_ne_u32_e64 s3, 7, v63
  0ed8: v_cmp_ne_u32_e32 vcc_lo, 0, v56
  0edc: v_mov_b32_e32 v56, 8
  0ee0: s_and_b32 s3, s3, vcc_lo
  0ee4: s_and_saveexec_b32 s3, s3
  0ee8: s_cbranch_execz 97                                   ; -> L_1070
  0eec: s_nop 0
  0ef0: v_lshrrev_b32_e32 v54, 3, v58
  0ef4: v_mov_b32_e32 v55, 0
  0ef8: s_mov_b32 s12, exec_lo
  0efc: v_lshlrev_b64 v[54:55], 6, v[54:55]
  0f04: v_add_co_u32 v64, vcc_lo, v54, s24
  0f0c: v_and_b32_e32 v54, 0x3fffffff, v50                   ; 0x3fffffff=2f
  0f14: v_add_co_ci_u32_e32 v65, vcc_lo, s25, v55, vcc_lo
  0f18: v_lshlrev_b32_e32 v55, 13, v29
  0f1c: v_cmp_ne_u32_e32 vcc_lo, 0x3fffffff, v54             ; 0x3fffffff=2f
  0f24: v_and_or_b32 v29, v55, 0xfff00000, v29
  0f30: global_load_dwordx3 v[55:57], v[64:65], off offset:64
  0f38: v_cndmask_b32_e32 v54, -1, v54, vcc_lo
  0f3c: v_cmpx_lt_i32_e32 -1, v50
  0f40: s_cbranch_execz 41                                   ; -> L_0fe8
  0f44: s_nop 0
  0f48: s_nop 0
  0f4c: s_nop 0
  0f50: s_nop 0
  0f54: global_load_dword v58, v[64:65], off offset:76
  0f5c: global_load_dword v45, v[64:65], off offset:80
  0f64: global_load_dwordx2 v[66:67], v[64:65], off offset:84
  0f6c: global_load_dword v44, v[64:65], off offset:92
  0f74: global_load_dwordx2 v[68:69], v[64:65], off offset:96
  0f7c: global_load_dword v53, v[64:65], off offset:104
  0f84: global_load_dword v64, v[64:65], off offset:108
  0f8c: s_waitcnt vmcnt(5)
  0f90: v_mul_f32_e32 v35, v20, v45
  0f94: v_mul_f32_e32 v45, v7, v45
  0f98: s_waitcnt vmcnt(3)
  0f9c: v_mul_f32_e32 v36, v20, v44
  0fa0: v_mul_f32_e32 v47, v7, v44
  0fa4: s_waitcnt vmcnt(1)
  0fa8: v_mul_f32_e32 v44, v20, v53
  0fac: v_mul_f32_e32 v53, v7, v53
  0fb0: v_mac_f32_e32 v35, v21, v58
  0fb4: v_mac_f32_e32 v36, v21, v67
  0fb8: v_mac_f32_e32 v45, v0, v58
  0fbc: v_mac_f32_e32 v47, v0, v67
  0fc0: v_mac_f32_e32 v44, v21, v69
  0fc4: v_mac_f32_e32 v53, v0, v69
  0fc8: v_mac_f32_e32 v35, v19, v66
  0fcc: v_mac_f32_e32 v36, v19, v68
  0fd0: v_mac_f32_e32 v45, v9, v66
  0fd4: s_waitcnt vmcnt(0)
  0fd8: v_mac_f32_e32 v44, v19, v64
  0fdc: v_mac_f32_e32 v47, v9, v68
  0fe0: v_mac_f32_e32 v53, v9, v64
  0fe4: s_nop 0
L_0fe8:
  0fe8: s_mov_b32 exec_lo, s12
  0fec: s_waitcnt vmcnt(0)
  0ff0: v_add_f32_e32 v35, v55, v35
  0ff4: v_lshrrev_b32_e32 v55, 24, v49
  0ff8: v_add_f32_e32 v36, v56, v36
  0ffc: s_mov_b32 s12, 12
  1000: v_add_f32_e32 v44, v57, v44
  1004: v_mov_b32_e32 v57, 0
  1008: v_bfi_b32 v52, 2, v55, v52
  1010: v_mov_b32_e32 v55, 1
  1014: v_mov_b32_e32 v64, v54
  1018: v_xor_b32_sdwa v55, v49, v55 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_3 src1_sel:DWORD
  1020: v_bfe_i32 v55, v55, 0, 2
  1028: v_and_b32_e32 v56, 1, v55
  102c: v_mul_i32_i24_e32 v55, v55, v56
  1030: v_and_b32_sdwa v56, s12, v49 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
  1038: v_mul_i32_i24_e32 v55, 1, v55
  103c: v_and_or_b32 v55, v55, 3, v56
  1044: v_mov_b32_e32 v56, v63
  1048: v_lshlrev_b32_e32 v55, 2, v55
  104c: v_bfi_b32 v52, 60, v55, v52
  1054: v_lshlrev_b32_e32 v55, 7, v49
  1058: v_and_b32_e32 v55, 0x7fffff80, v55
  1060: v_bfi_b32 v52, 0xffffff80, v55, v52
  106c: v_mov_b32_e32 v55, v51
L_1070:
  1070: s_mov_b32 exec_lo, s3
  1074: v_mov_b32_e32 v63, v56
  1078: v_mov_b32_e32 v58, v64
  107c: s_nop 0
L_1080:
  1080: s_mov_b32 exec_lo, s7
  1084: s_mov_b32 s47, exec_lo
  1088: v_cmpx_gt_u32_e32 4, v63
  108c: s_cbranch_execz 0x2cc                                ; -> L_1bc0
  1090: v_cmp_eq_u32_e32 vcc_lo, 0, v63
  1094: s_waitcnt vmcnt(0)
  1098: v_rcp_f32_e32 v66, v60
  109c: v_lshrrev_b32_e32 v64, 7, v48
  10a0: v_bfe_i32 v56, v52, 2, 2
  10a8: v_cndmask_b32_e64 v65, 0, 1, vcc_lo
  10b0: v_mul_i32_i24_sdwa v67, sext(v60), v56 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  10b8: v_and_b32_e32 v64, v65, v64
  10bc: v_mul_f32_e32 v56, v59, v66
  10c0: v_cmp_gt_i32_e32 vcc_lo, 0, v67
  10c4: v_cmp_ne_u32_e64 s7, 0, v64
  10cc: v_cmp_gt_f32_e64 s3, 0, v56
  10d4: v_cndmask_b32_e64 v64, -1, 1, s7
  10dc: v_cmp_ge_f32_e64 s7, v56, v31
  10e4: s_or_b32 s3, s3, vcc_lo
  10e8: v_or_b32_e32 v58, v64, v58
  10ec: s_or_b32 s3, s7, s3
  10f0: s_xor_b32 s3, s3, -1
  10f4: s_and_saveexec_b32 s7, s3
  10f8: s_cbranch_execz 0x2b1                                ; -> L_1bc0
  10fc: s_nop 0
  1100: v_bfe_u32 v64, v52, 4, 2
  1108: v_mul_f32_e32 v65, v62, v66
  110c: v_cmp_lt_f32_e32 vcc_lo, 0, v66
  1110: v_bfe_u32 v67, v52, 1, 1
  1118: v_mov_b32_e32 v68, v24
  111c: v_and_or_b32 v69, v48, 1, v64
  1124: v_mul_f32_e32 v64, v61, v66
  1128: v_mov_b32_e32 v66, 0xfe
  1130: s_mov_b32 s48, exec_lo
  1134: v_cndmask_b32_e32 v66, 0xff, v66, vcc_lo
  113c: v_xor_b32_e32 v66, v67, v66
  1140: v_mov_b32_e32 v67, v34
  1144: v_cmpx_ne_u32_e32 1, v69
  1148: s_cbranch_execz 0x295                                ; -> L_1ba0
  114c: s_nop 0
  1150: v_lshrrev_b32_e32 v67, 3, v34
  1154: v_mov_b32_e32 v68, 0
  1158: v_cmp_ne_u32_e64 s3, 0, v24
  1160: v_mov_b32_e32 v69, 0
  1164: v_lshlrev_b64 v[67:68], 6, v[67:68]
  116c: v_add_co_u32 v73, vcc_lo, v67, s24
  1174: v_add_co_ci_u32_e32 v75, vcc_lo, s25, v68, vcc_lo
  1178: v_cmp_ne_u32_e32 vcc_lo, 0, v34
  117c: v_or_b32_e32 v74, 52, v73
  1180: s_and_b32 s12, vcc_lo, s3
  1184: global_load_dword v67, v[74:75], off
  118c: s_waitcnt vmcnt(0)
  1190: v_and_b32_e32 v68, 0xffffff, v67
  1198: s_and_saveexec_b32 s3, s12
  119c: s_cbranch_execz 20                                   ; -> L_11f0
  11a0: v_or_b32_e32 v69, 60, v73
  11a4: v_mov_b32_e32 v70, v75
  11a8: v_lshrrev_b32_e32 v71, 3, v24
  11ac: v_mov_b32_e32 v72, 0
  11b0: global_load_dword v69, v[69:70], off
  11b8: v_mov_b32_e32 v70, 0
  11bc: v_lshlrev_b64 v[71:72], 6, v[71:72]
  11c4: s_waitcnt vmcnt(0)
  11c8: v_lshlrev_b64 v[69:70], 8, v[69:70]
  11d0: v_add_co_u32 v69, vcc_lo, v69, v71
  11d8: v_add_co_ci_u32_e32 v70, vcc_lo, v70, v72, vcc_lo
  11dc: v_or_b32_e32 v69, 48, v69
  11e0: global_load_dword v69, v[69:70], off
  11e8: s_waitcnt vmcnt(0)
  11ec: v_lshrrev_b32_e32 v69, 8, v69
L_11f0:
  11f0: s_mov_b32 exec_lo, s3
  11f4: v_add_nc_u32_e32 v69, v69, v68
  11f8: s_mov_b32 s13, exec_lo
  11fc: buffer_load_dword v68, v69, s[36:39], 0 idxen
  1204: s_waitcnt vmcnt(0)
  1208: v_and_b32_e32 v70, 0x1000, v68
  1210: v_cmpx_eq_u32_e32 0, v70
  1214: s_cbranch_execz 0x80                                 ; -> L_1418
  1218: v_and_b32_e32 v70, 0x800, v68
  1220: s_mov_b32 s14, exec_lo
  1224: v_cmpx_eq_u32_e32 0, v70
  1228: s_cbranch_execz 95                                   ; -> L_13a8
  122c: s_nop 0
  1230: v_and_b32_e32 v70, 0x3c000, v68
  1238: s_mov_b32 s15, exec_lo
  123c: v_cmpx_eq_u32_e32 0, v70
  1240: s_cbranch_execz 25                                   ; -> L_12a8
  1244: s_nop 0
  1248: v_lshrrev_b32_e32 v68, 9, v68
  124c: v_cmp_lt_f32_e64 s3, v56, v30
  1254: v_mov_b32_e32 v72, v30
  1258: v_mov_b32_e32 v71, v46
  125c: v_and_b32_e32 v68, 1, v68
  1260: v_cmp_eq_u32_e32 vcc_lo, 1, v68
  1264: s_and_b32 s3, s3, vcc_lo
  1268: s_and_saveexec_b32 s3, s3
  126c: s_cbranch_execz 8                                    ; -> L_1290
  1270: v_or_b32_e32 v68, 48, v73
  1274: v_mov_b32_e32 v69, v75
  1278: v_mov_b32_e32 v72, v56
  127c: global_load_dword v68, v[68:69], off
  1284: s_waitcnt vmcnt(0)
  1288: v_and_b32_e32 v71, 0x3ff, v68
L_1290:
  1290: s_mov_b32 exec_lo, s3
  1294: s_xor_b32 s3, vcc_lo, -1
  1298: v_mov_b32_e32 v70, v28
  129c: v_cndmask_b32_e64 v69, 0, -1, s3
  12a4: v_mov_b32_e32 v68, v27
L_12a8:
  12a8: s_andn2_b32 exec_lo, s15, exec_lo
  12ac: s_cbranch_execz 60                                   ; -> L_13a0
  12b0: v_and_b32_e32 v71, 0x20000, v68
  12b8: v_mov_b32_e32 v70, v28
  12bc: s_mov_b32 s3, exec_lo
  12c0: v_lshl_or_b32 v68, v71, 14, v27
  12c8: v_cmpx_lt_f32_e32 v56, v28
  12cc: s_cbranch_execz 48                                   ; -> L_1390
  12d0: s_mov_b32 s16, exec_lo
  12d4: v_cmpx_eq_u32_e32 0, v71
  12d8: s_cbranch_execz 43                                   ; -> L_1388
  12dc: s_nop 0
  12e0: v_mov_b32_e32 v70, -1
  12e4: s_and_saveexec_b32 s17, s12
  12e8: s_cbranch_execz 27                                   ; -> L_1358
  12ec: s_nop 0
  12f0: v_or_b32_e32 v70, 60, v73
  12f4: v_mov_b32_e32 v71, v75
  12f8: v_and_b32_e32 v72, 7, v24
  12fc: v_lshrrev_b32_e32 v76, 3, v24
  1300: v_mov_b32_e32 v77, 0
  1304: global_load_dword v70, v[70:71], off
  130c: v_lshl_add_u32 v74, v72, 2, 52
  1314: v_cmp_gt_u32_e32 vcc_lo, 2, v72
  1318: v_mov_b32_e32 v71, 0
  131c: v_lshlrev_b64 v[76:77], 6, v[76:77]
  1324: v_cndmask_b32_e32 v72, 52, v74, vcc_lo
  1328: v_add_co_u32 v72, vcc_lo, v72, v76
  1330: v_add_co_ci_u32_e32 v74, vcc_lo, 0, v77, vcc_lo
  1334: s_waitcnt vmcnt(0)
  1338: v_lshlrev_b64 v[70:71], 8, v[70:71]
  1340: v_add_co_u32 v70, vcc_lo, v72, v70
  1348: v_add_co_ci_u32_e32 v71, vcc_lo, v74, v71, vcc_lo
  134c: global_load_dword v70, v[70:71], off
  1354: s_nop 0
L_1358:
  1358: s_mov_b32 exec_lo, s17
  135c: s_waitcnt vmcnt(0)
  1360: v_lshlrev_b32_e32 v70, 15, v70
  1364: v_and_or_b32 v68, v68, 0x80000000, v69               ; 0x80000000=-0f
  1370: v_and_b32_e32 v70, 0x7fff8000, v70
  1378: v_or3_b32 v68, v68, v70, 0x4000
  1384: s_nop 0
L_1388:
  1388: s_mov_b32 exec_lo, s16
  138c: v_mov_b32_e32 v70, v56
L_1390:
  1390: s_mov_b32 exec_lo, s3
  1394: v_mov_b32_e32 v71, v46
  1398: v_mov_b32_e32 v72, v30
  139c: v_mov_b32_e32 v69, 0
L_13a0:
  13a0: s_mov_b32 exec_lo, s15
  13a4: s_nop 0
L_13a8:
  13a8: s_andn2_b32 exec_lo, s14, exec_lo
  13ac: s_cbranch_execz 20                                   ; -> L_1400
  13b0: s_mov_b32 s3, exec_lo
  13b4: v_cmpx_lt_f32_e32 v56, v38
  13b8: s_cbranch_execz 11                                   ; -> L_13e8
  13bc: s_nop 0
  13c0: v_or_b32_e32 v37, 48, v73
  13c4: v_mov_b32_e32 v38, v75
  13c8: s_nop 0
  13cc: global_load_dword v37, v[37:38], off
  13d4: v_mov_b32_e32 v38, v56
  13d8: s_waitcnt vmcnt(0)
  13dc: v_and_b32_e32 v37, 0x3ff, v37
  13e4: v_add_nc_u32_e32 v37, 1, v37
L_13e8:
  13e8: s_mov_b32 exec_lo, s3
  13ec: v_mov_b32_e32 v68, v27
  13f0: v_mov_b32_e32 v70, v28
  13f4: v_mov_b32_e32 v71, v46
  13f8: v_mov_b32_e32 v72, v30
  13fc: v_mov_b32_e32 v69, 0
L_1400:
  1400: s_mov_b32 exec_lo, s14
  1404: v_mov_b32_e32 v30, v72
  1408: v_mov_b32_e32 v46, v71
  140c: v_mov_b32_e32 v28, v70
  1410: v_mov_b32_e32 v27, v68
  1414: s_nop 0
L_1418:
  1418: s_andn2_b32 exec_lo, s13, exec_lo
  141c: s_nop 0
  1420: v_min_f32_e32 v25, v25, v56
  1424: v_mov_b32_e32 v69, 0
  1428: s_mov_b32 exec_lo, s13
  142c: v_cmp_eq_u32_e32 vcc_lo, -1, v41
  1430: v_cmp_eq_u32_e64 s3, -1, v69
  1438: s_and_b32 s3, vcc_lo, s3
  143c: s_and_saveexec_b32 s3, s3
  1440: s_cbranch_execz 0x1cf                                ; -> L_1b80
  1444: s_nop 0
  1448: v_mov_b32_e32 v68, -1
  144c: s_mov_b32 s49, exec_lo
  1450: v_cmpx_lt_u32_e32 v26, v22
  1454: s_cbranch_execz 0x1c8                                ; -> L_1b78
  1458: v_or_b32_e32 v70, 48, v73
  145c: v_mov_b32_e32 v71, v75
  1460: v_cmp_eq_u32_e32 vcc_lo, -1, v69
  1464: s_mov_b32 s50, exec_lo
  1468: global_load_dword v68, v[70:71], off
  1470: s_waitcnt vmcnt(0)
  1474: v_lshrrev_b32_e32 v68, 23, v68
  1478: v_and_b32_e32 v70, 1, v68
  147c: v_cndmask_b32_e64 v68, 0, 1, vcc_lo
  1484: v_cmpx_eq_u32_e32 1, v70
  1488: s_cbranch_execz 0x1b7                                ; -> L_1b68
  148c: s_nop 0
  1490: v_and_b32_e32 v67, 0x3fff, v67
  1498: v_mov_b32_e32 v68, 0
  149c: s_and_saveexec_b32 s13, s12
  14a0: s_cbranch_execz 21                                   ; -> L_14f8
  14a4: s_nop 0
  14a8: v_or_b32_e32 v68, 60, v73
  14ac: v_mov_b32_e32 v69, v75
  14b0: v_lshrrev_b32_e32 v70, 3, v24
  14b4: v_mov_b32_e32 v71, 0
  14b8: global_load_dword v68, v[68:69], off
  14c0: v_mov_b32_e32 v69, 0
  14c4: v_lshlrev_b64 v[70:71], 6, v[70:71]
  14cc: s_waitcnt vmcnt(0)
  14d0: v_lshlrev_b64 v[68:69], 8, v[68:69]
  14d8: v_add_co_u32 v68, vcc_lo, v68, v70
  14e0: v_add_co_ci_u32_e32 v69, vcc_lo, v69, v71, vcc_lo
  14e4: v_or_b32_e32 v68, 48, v68
  14e8: global_load_dword v68, v[68:69], off
  14f0: s_waitcnt vmcnt(0)
  14f4: v_lshrrev_b32_e32 v68, 8, v68
L_14f8:
  14f8: s_mov_b32 exec_lo, s13
  14fc: v_add_nc_u32_e32 v72, v68, v67
  1500: v_mov_b32_e32 v80, -1
  1504: buffer_load_dword v67, v72, s[36:39], 0 idxen
  150c: buffer_load_dword v76, v72, s[36:39], 0 idxen offset:4
  1514: buffer_load_dword v78, v72, s[36:39], 0 idxen offset:12
  151c: buffer_load_dword v77, v72, s[36:39], 0 idxen offset:16
  1524: buffer_load_dwordx4 v[68:71], v72, s[36:39], 0 idxen offset:68
  152c: s_and_saveexec_b32 s12, s12
  1530: s_cbranch_execz 25                                   ; -> L_1598
  1534: s_nop 0
  1538: v_or_b32_e32 v74, 60, v73
  153c: v_lshrrev_b32_e32 v79, 3, v24
  1540: v_mov_b32_e32 v80, 0
  1544: global_load_dword v73, v[74:75], off
  154c: v_and_b32_e32 v75, 7, v24
  1550: v_mov_b32_e32 v74, 0
  1554: v_lshlrev_b64 v[79:80], 6, v[79:80]
  155c: v_cmp_gt_u32_e32 vcc_lo, 2, v75
  1560: v_lshl_add_u32 v1, v75, 2, 52
  1568: v_cndmask_b32_e32 v75, 52, v1, vcc_lo
  156c: v_add_co_u32 v75, vcc_lo, v75, v79
  1574: v_add_co_ci_u32_e32 v79, vcc_lo, 0, v80, vcc_lo
  1578: s_waitcnt vmcnt(0)
  157c: v_lshlrev_b64 v[73:74], 8, v[73:74]
  1584: v_add_co_u32 v73, vcc_lo, v75, v73
  158c: v_add_co_ci_u32_e32 v74, vcc_lo, v79, v74, vcc_lo
  1590: global_load_dword v80, v[73:74], off
L_1598:
  1598: s_mov_b32 exec_lo, s12
  159c: v_sub_f32_e32 v73, 1.0, v64
  15a0: s_waitcnt vmcnt(2)
  15a4: v_lshlrev_b32_e32 v74, 5, v78
  15a8: s_mov_b32 s16, exec_lo
  15ac: s_mov_b32 s17, exec_lo
  15b0: v_sub_f32_e32 v73, v73, v65
  15b4: s_nop 0
L_15b8:
  15b8: v_readfirstlane_b32 s12, v74
  15bc: v_cmpx_eq_u32_e32 s12, v74
  15c0: s_load_dwordx4 s[12:15], s[10:11], s12
  15c8: s_waitcnt lgkmcnt(0)
  15cc: s_nop 0
  15d0: s_nop 0
  15d4: s_nop 0
  15d8: buffer_load_dwordx2 v[78:79], off, s[12:15], 0
  15e0: s_andn2_wrexec_b32 s17, s17
  15e4: s_cbranch_execnz -12                                 ; -> L_15b8
  15e8: s_mov_b32 exec_lo, s16
  15ec: s_waitcnt vmcnt(0)
  15f0: v_lshlrev_b32_e32 v75, 4, v78
  15f4: v_and_or_b32 v75, v75, 0x1ffff0, 12
  1600: s_mov_b32 s16, exec_lo
  1604: s_mov_b32 s17, exec_lo
  1608: v_readfirstlane_b32 s18, v75
  160c: v_lshl_add_u32 v78, v80, 2, s18
  1614: s_nop 0
L_1618:
  1618: v_readfirstlane_b32 s12, v74
  161c: v_cmpx_eq_u32_e32 s12, v74
  1620: s_load_dwordx4 s[12:15], s[10:11], s12
  1628: s_waitcnt lgkmcnt(0)
  162c: s_nop 0
  1630: s_nop 0
  1634: s_nop 0
  1638: buffer_load_dword v75, v78, s[12:15], 0 offen
  1640: s_andn2_wrexec_b32 s17, s17
  1644: s_cbranch_execnz -12                                 ; -> L_1618
  1648: s_mov_b32 exec_lo, s16
  164c: s_waitcnt vmcnt(0)
  1650: v_lshrrev_b32_e32 v78, 17, v75
  1654: s_mov_b32 s16, exec_lo
  1658: s_mov_b32 s17, exec_lo
  165c: v_and_b32_e32 v78, 0x7ff0, v78
  1664: s_nop 0
L_1668:
  1668: v_readfirstlane_b32 s12, v74
  166c: v_cmpx_eq_u32_e32 s12, v74
  1670: s_load_dwordx4 s[12:15], s[10:11], s12
  1678: s_waitcnt lgkmcnt(0)
  167c: s_nop 0
  1680: s_nop 0
  1684: s_nop 0
  1688: buffer_load_dwordx2 v[80:81], v78, s[12:15], 0 offen offset:12
  1690: s_andn2_wrexec_b32 s17, s17
  1694: s_cbranch_execnz -12                                 ; -> L_1668
  1698: s_mov_b32 exec_lo, s16
  169c: s_waitcnt vmcnt(0)
  16a0: v_and_b32_e32 v78, 0xffff, v81
  16a8: v_lshlrev_b32_e32 v1, 2, v80
  16ac: v_lshlrev_b32_e32 v79, 2, v79
  16b0: s_mov_b32 s16, exec_lo
  16b4: s_mov_b32 s17, exec_lo
  16b8: v_and_or_b32 v78, v1, 0x10000, v78
  16c4: v_lshlrev_b32_e32 v78, 1, v78
  16c8: v_add3_u32 v79, s18, v79, v78
  16d0: v_lshlrev_b32_e32 v78, 1, v75
  16d4: v_and_b32_e32 v78, 0xfe, v78
  16dc: v_add_nc_u32_e32 v78, v79, v78
  16e0: v_and_b32_e32 v80, 0x7ffffffc, v78
L_16e8:
  16e8: v_readfirstlane_b32 s12, v74
  16ec: v_cmpx_eq_u32_e32 s12, v74
  16f0: s_load_dwordx4 s[12:15], s[10:11], s12
  16f8: s_waitcnt lgkmcnt(0)
  16fc: s_nop 0
  1700: s_nop 0
  1704: s_nop 0
  1708: buffer_load_dword v81, v80, s[12:15], 0 offen
  1710: s_andn2_wrexec_b32 s17, s17
  1714: s_cbranch_execnz -12                                 ; -> L_16e8
  1718: s_mov_b32 exec_lo, s16
  171c: v_lshrrev_b32_e32 v78, 1, v78
  1720: v_lshrrev_b32_e32 v1, 6, v75
  1724: s_waitcnt vmcnt(0)
  1728: v_lshrrev_b32_e32 v3, 16, v81
  172c: v_and_b32_e32 v2, 0xffff, v81
  1734: s_mov_b32 s16, exec_lo
  1738: v_and_b32_e32 v78, 1, v78
  173c: v_and_b32_e32 v1, 0xfe, v1
  1744: s_mov_b32 s17, exec_lo
  1748: v_cmp_eq_u32_e32 vcc_lo, 1, v78
  174c: v_add_nc_u32_e32 v80, v79, v1
  1750: v_cndmask_b32_e32 v78, v2, v3, vcc_lo
  1754: v_and_b32_e32 v81, 0x7ffffffc, v80
  175c: s_nop 0
L_1760:
  1760: v_readfirstlane_b32 s12, v74
  1764: v_cmpx_eq_u32_e32 s12, v74
  1768: s_load_dwordx4 s[12:15], s[10:11], s12
  1770: s_waitcnt lgkmcnt(0)
  1774: s_nop 0
  1778: s_nop 0
  177c: s_nop 0
  1780: buffer_load_dword v82, v81, s[12:15], 0 offen
  1788: s_andn2_wrexec_b32 s17, s17
  178c: s_cbranch_execnz -12                                 ; -> L_1760
  1790: s_mov_b32 exec_lo, s16
  1794: v_lshrrev_b32_e32 v75, 13, v75
  1798: v_lshrrev_b32_e32 v1, 1, v80
  179c: s_waitcnt vmcnt(0)
  17a0: v_lshrrev_b32_e32 v2, 16, v82
  17a4: v_and_b32_e32 v3, 0xffff, v82
  17ac: s_mov_b32 s16, exec_lo
  17b0: v_and_b32_e32 v75, 0xfe, v75
  17b8: v_and_b32_e32 v1, 1, v1
  17bc: s_mov_b32 s17, exec_lo
  17c0: v_add_nc_u32_e32 v79, v79, v75
  17c4: v_cmp_eq_u32_e32 vcc_lo, 1, v1
  17c8: v_and_b32_e32 v81, 0x7ffffffc, v79
  17d0: v_cndmask_b32_e32 v75, v3, v2, vcc_lo
  17d4: s_nop 0
L_17d8:
  17d8: v_readfirstlane_b32 s12, v74
  17dc: v_cmpx_eq_u32_e32 s12, v74
  17e0: s_load_dwordx4 s[12:15], s[10:11], s12
  17e8: s_waitcnt lgkmcnt(0)
  17ec: s_nop 0
  17f0: s_nop 0
  17f4: s_nop 0
  17f8: buffer_load_dword v80, v81, s[12:15], 0 offen
  1800: s_andn2_wrexec_b32 s17, s17
  1804: s_cbranch_execnz -12                                 ; -> L_17d8
  1808: s_mov_b32 exec_lo, s16
  180c: v_lshlrev_b32_e32 v74, 5, v77
  1810: v_lshrrev_b32_e32 v79, 1, v79
  1814: v_lshrrev_b32_e32 v76, 6, v76
  1818: s_waitcnt vmcnt(0)
  181c: v_lshrrev_b32_e32 v3, 16, v80
  1820: v_readfirstlane_b32 s12, v74
  1824: v_and_b32_e32 v76, 1, v76
  1828: s_load_dwordx4 s[12:15], s[10:11], s12
  1830: s_waitcnt lgkmcnt(0)
  1834: s_nop 0
  1838: s_nop 0
  183c: buffer_load_dword v74, off, s[12:15], 0 offset:12
  1844: s_waitcnt vmcnt(0)
  1848: v_lshrrev_b32_e32 v77, 3, v74
  184c: v_lshrrev_b32_e32 v2, 7, v74
  1850: v_and_b32_e32 v74, 15, v74
  1854: v_readfirstlane_b32 s16, v77
  1858: v_readfirstlane_b32 s17, v2
  185c: v_and_b32_e32 v77, 1, v79
  1860: v_and_b32_e32 v79, 0xffff, v80
  1868: v_mov_b32_e32 v1, s16
  186c: v_mov_b32_e32 v2, s17
  1870: v_cmp_eq_u32_e32 vcc_lo, 1, v77
  1874: v_readfirstlane_b32 s16, v74
  1878: v_cndmask_b32_e32 v77, v79, v3, vcc_lo
  187c: v_cmp_eq_u32_e32 vcc_lo, 1, v76
  1880: v_and_b32_e32 v76, 60, v1
  1884: v_and_b32_e32 v79, 0x1fffffc, v2
  188c: v_cndmask_b32_e32 v1, v78, v77, vcc_lo
  1890: v_readfirstlane_b32 s17, v76
  1894: v_readfirstlane_b32 s18, v79
  1898: v_cndmask_b32_e32 v74, v77, v78, vcc_lo
  189c: v_cmp_eq_u32_e64 vcc_lo, s16, 2
  18a4: v_mad_u32_u24 v76, v1, s17, s18
  18ac: s_and_saveexec_b32 s16, vcc_lo
  18b0: s_cbranch_execz 5                                    ; -> L_18c8
  18b4: s_nop 0
  18b8: buffer_load_dwordx2 v[76:77], v76, s[12:15], 0 offen
  18c0: s_waitcnt vmcnt(0)
  18c4: s_nop 0
L_18c8:
  18c8: s_andn2_b32 exec_lo, s16, exec_lo
  18cc: s_cbranch_execz 8                                    ; -> L_18f0
  18d0: tbuffer_load_format_xy v[76:77], v76, s[12:15], 0 format:[BUF_FMT_16_16_SNORM] offen
  18d8: buffer_load_dword v78, off, s[12:15], 0 offset:124
  18e0: s_waitcnt vmcnt(0)
  18e4: v_mul_f32_e32 v76, v78, v76
  18e8: v_mul_f32_e32 v77, v78, v77
  18ec: s_nop 0
L_18f0:
  18f0: s_mov_b32 exec_lo, s16
  18f4: v_mad_u32_u24 v75, s17, v75, s18
  18fc: s_and_saveexec_b32 s16, vcc_lo
  1900: s_cbranch_execz 3                                    ; -> L_1910
  1904: s_nop 0
  1908: buffer_load_dwordx2 v[78:79], v75, s[12:15], 0 offen
L_1910:
  1910: s_andn2_b32 exec_lo, s16, exec_lo
  1914: s_cbranch_execz 8                                    ; -> L_1938
  1918: tbuffer_load_format_xy v[78:79], v75, s[12:15], 0 format:[BUF_FMT_16_16_SNORM] offen
  1920: buffer_load_dword v75, off, s[12:15], 0 offset:124
  1928: s_waitcnt vmcnt(0)
  192c: v_mul_f32_e32 v78, v75, v78
  1930: v_mul_f32_e32 v79, v75, v79
  1934: s_nop 0
L_1938:
  1938: s_mov_b32 exec_lo, s16
  193c: v_mad_u32_u24 v74, s17, v74, s18
  1944: s_and_saveexec_b32 s16, vcc_lo
  1948: s_cbranch_execz 5                                    ; -> L_1960
  194c: s_nop 0
  1950: buffer_load_dwordx2 v[74:75], v74, s[12:15], 0 offen
  1958: s_waitcnt vmcnt(0)
  195c: s_nop 0
L_1960:
  1960: s_andn2_b32 exec_lo, s16, exec_lo
  1964: s_cbranch_execz 8                                    ; -> L_1988
  1968: tbuffer_load_format_xy v[74:75], v74, s[12:15], 0 format:[BUF_FMT_16_16_SNORM] offen
  1970: buffer_load_dword v1, off, s[12:15], 0 offset:124
  1978: s_waitcnt vmcnt(0)
  197c: v_mul_f32_e32 v74, v1, v74
  1980: v_mul_f32_e32 v75, v1, v75
  1984: s_nop 0
L_1988:
  1988: s_mov_b32 exec_lo, s16
  198c: buffer_load_dword v1, v72, s[36:39], 0 idxen offset:52
  1994: v_mul_f32_e32 v72, v20, v20
  1998: s_waitcnt vmcnt(1)
  199c: v_mul_f32_e32 v78, v64, v78
  19a0: v_mul_f32_e32 v79, v64, v79
  19a4: s_mov_b32 s20, exec_lo
  19a8: s_mov_b32 s21, exec_lo
  19ac: v_mac_f32_e32 v72, v21, v21
  19b0: v_mac_f32_e32 v78, v73, v76
  19b4: v_mac_f32_e32 v79, v73, v77
  19b8: v_add_f32_e32 v73, 0, v23
  19bc: v_mac_f32_e32 v72, v19, v19
  19c0: v_mac_f32_e32 v78, v65, v74
  19c4: v_mac_f32_e32 v79, v65, v75
  19c8: v_sqrt_f32_e32 v72, v72
  19cc: v_mad_f32 v68, v68, v78, v70
  19d4: v_mad_f32 v69, v69, v79, v71
  19dc: v_mad_f32 v72, v72, 0, 0
  19e4: v_mac_f32_e32 v72, v73, v56
  19e8: s_waitcnt vmcnt(0)
  19ec: v_lshlrev_b32_e32 v70, 5, v1
L_19f0:
  19f0: v_readfirstlane_b32 s12, v70
  19f4: v_cmpx_eq_u32_e32 s12, v70
  19f8: s_load_dwordx8 s[12:19], s[10:11], s12
  1a00: s_waitcnt lgkmcnt(0)
  1a04: v_alignbit_b32 v71, s14, s13, 30
  1a0c: s_andn2_wrexec_b32 s21, s21
  1a10: s_cbranch_execnz -9                                  ; -> L_19f0
  1a14: s_nop 0
  1a18: s_mov_b32 exec_lo, s20
  1a1c: v_mov_b32_e32 v73, 1
  1a20: s_mov_b32 s20, exec_lo
  1a24: s_mov_b32 s21, exec_lo
  1a28: v_add_nc_u32_sdwa v71, v71, v73 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
L_1a30:
  1a30: v_readfirstlane_b32 s12, v70
  1a34: v_cmpx_eq_u32_e32 s12, v70
  1a38: s_load_dwordx8 s[12:19], s[10:11], s12
  1a40: s_waitcnt lgkmcnt(0)
  1a44: s_bfe_u32 s12, s14, 0x10000e
  1a4c: s_andn2_wrexec_b32 s21, s21
  1a50: s_cbranch_execnz -9                                  ; -> L_1a30
  1a54: s_nop 0
  1a58: s_mov_b32 exec_lo, s20
  1a5c: s_add_u32 s22, s12, 1
  1a60: s_mov_b32 s20, exec_lo
  1a64: s_mov_b32 s21, exec_lo
L_1a68:
  1a68: v_readfirstlane_b32 s12, v70
  1a6c: v_cmpx_eq_u32_e32 s12, v70
  1a70: s_load_dwordx8 s[12:19], s[10:11], s12
  1a78: s_waitcnt lgkmcnt(0)
  1a7c: s_bfe_u32 s12, s15, 0x4000c
  1a84: s_andn2_wrexec_b32 s21, s21
  1a88: s_cbranch_execnz -9                                  ; -> L_1a68
  1a8c: s_nop 0
  1a90: s_mov_b32 exec_lo, s20
  1a94: v_lshrrev_b32_e64 v73, s12, s22
  1a9c: v_lshrrev_b32_e32 v71, s12, v71
  1aa0: v_add_f32_e32 v72, v72, v72
  1aa4: v_and_b32_e32 v67, 7, v67
  1aa8: s_mov_b32 s20, 0
  1aac: v_cvt_f32_i32_e32 v73, v73
  1ab0: v_cvt_f32_i32_e32 v71, v71
  1ab4: v_log_f32_e32 v72, v72
  1ab8: v_cmp_eq_u32_e32 vcc_lo, 3, v67
  1abc: s_mov_b32 s21, 0xc00000
  1ac4: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1acc: v_min_f32_e32 v71, v71, v73
  1ad0: s_mov_b32 s51, exec_lo
  1ad4: s_mov_b32 s52, exec_lo
  1ad8: v_log_f32_e32 v71, v71
  1adc: v_add_f32_e32 v72, 0x40e00000, v72                   ; 0x40e00000=7f
  1ae4: v_max_f32_e32 v72, 0, v72
  1ae8: v_add_f32_e32 v71, -1.0, v71
  1aec: v_add_f32_e32 v71, 0xc0a00000, v71                   ; 0xc0a00000=-5f
  1af4: v_max_f32_e32 v71, 0, v71
  1af8: v_min_f32_e32 v71, v72, v71
  1afc: v_cndmask_b32_e64 v67, v71, 0x40400000, vcc_lo       ; 0x40400000=3f
L_1b08:
  1b08: v_readfirstlane_b32 s12, v70
  1b0c: v_cmpx_eq_u32_e32 s12, v70
  1b10: s_load_dwordx8 s[12:19], s[10:11], s12
  1b18: s_waitcnt lgkmcnt(0)
  1b1c: s_nop 0
  1b20: s_nop 0
  1b24: s_nop 0
  1b28: image_sample_l v71, [v68,v69,v67], s[12:19], s[20:23] dmask:0x8 dim:SQ_RSRC_IMG_2D
  1b34: s_andn2_wrexec_b32 s52, s52
  1b38: s_cbranch_execnz -13                                 ; -> L_1b08
  1b3c: s_nop 0
  1b40: s_mov_b32 exec_lo, s51
  1b44: v_cndmask_b32_e32 v67, 1, v22, vcc_lo
  1b48: s_waitcnt vmcnt(0)
  1b4c: v_cmp_le_f32_e32 vcc_lo, 0x3dcccccd, v71             ; 0x3dcccccd=0.1f
  1b54: v_add_nc_u32_e32 v67, v67, v26
  1b58: v_cndmask_b32_e64 v68, 0, 1, vcc_lo
  1b60: v_cndmask_b32_e32 v26, v67, v26, vcc_lo
  1b64: s_nop 0
L_1b68:
  1b68: s_mov_b32 exec_lo, s50
  1b6c: v_cmp_ne_u32_e32 vcc_lo, 0, v68
  1b70: v_cndmask_b32_e64 v68, 0, -1, vcc_lo
L_1b78:
  1b78: s_mov_b32 exec_lo, s49
  1b7c: v_mov_b32_e32 v69, v68
L_1b80:
  1b80: s_mov_b32 exec_lo, s3
  1b84: v_cmp_eq_u32_e32 vcc_lo, -1, v69
  1b88: v_cndmask_b32_e32 v65, v33, v65, vcc_lo
  1b8c: v_cndmask_b32_e32 v64, v32, v64, vcc_lo
  1b90: v_cndmask_b32_e32 v67, v43, v34, vcc_lo
  1b94: v_cndmask_b32_e32 v68, v40, v24, vcc_lo
  1b98: v_cndmask_b32_e32 v66, v39, v66, vcc_lo
  1b9c: v_cndmask_b32_e32 v56, v31, v56, vcc_lo
L_1ba0:
  1ba0: s_mov_b32 exec_lo, s48
  1ba4: v_mov_b32_e32 v31, v56
  1ba8: v_mov_b32_e32 v39, v66
  1bac: v_mov_b32_e32 v40, v68
  1bb0: v_mov_b32_e32 v43, v67
  1bb4: v_mov_b32_e32 v32, v64
  1bb8: v_mov_b32_e32 v33, v65
  1bbc: s_nop 0
L_1bc0:
  1bc0: s_mov_b32 exec_lo, s47
  1bc4: v_mov_b32_e32 v64, -1
  1bc8: v_and_b32_e32 v56, 14, v63
  1bcc: s_mov_b32 s7, exec_lo
  1bd0: v_mov_b32_e32 v65, v64
  1bd4: v_mov_b32_e32 v66, v64
  1bd8: v_cmpx_eq_u32_e32 4, v56
  1bdc: s_cbranch_execz 62                                   ; -> L_1cd8
  1be0: s_waitcnt vmcnt(0)
  1be4: v_and_or_b32 v56, v60, 4, 1
  1bec: v_and_or_b32 v63, v61, 4, 2
  1bf4: v_lshlrev_b32_e32 v64, 29, v62
  1bf8: v_lshlrev_b32_e32 v65, 29, v59
  1bfc: s_mov_b32 s12, exec_lo
  1c00: v_lshl_or_b32 v56, v56, 29, v60
  1c08: v_lshl_or_b32 v60, v63, 29, v61
  1c10: v_or3_b32 v61, v62, v64, 0x60000000                  ; 0x60000000=f16(0,512)
  1c1c: v_and_or_b32 v59, v65, 0x80000000, v59               ; 0x80000000=-0f
  1c28: v_min3_u32 v62, v56, v60, v61
  1c30: v_med3_u32 v65, v56, v60, v61
  1c38: v_max3_u32 v64, v56, v60, v61
  1c40: v_min_u32_e32 v56, v59, v62
  1c44: v_max_u32_e32 v66, v59, v62
  1c48: v_cmpx_ne_u32_e32 v54, v58
  1c4c: s_cbranch_execz 28                                   ; -> L_1cc0
  1c50: v_med3_u32 v60, v66, v65, v64
  1c58: v_min3_u32 v59, v66, v65, v64
  1c60: v_max3_u32 v63, v66, v65, v64
  1c68: v_bfe_i32 v56, v56, 0, 29
  1c70: v_mov_b32_e32 v64, -1
  1c74: v_bfe_i32 v62, v60, 0, 29
  1c7c: v_bfe_i32 v61, v59, 0, 29
  1c84: v_cmp_eq_u32_e64 s3, v62, v54
  1c8c: v_cmp_eq_u32_e32 vcc_lo, v61, v54
  1c90: v_cndmask_b32_e64 v61, -1, v63, s3
  1c98: v_cmp_eq_u32_e64 s3, v56, v54
  1ca0: v_cndmask_b32_e32 v54, v61, v60, vcc_lo
  1ca4: s_or_b32 vcc_lo, s3, vcc_lo
  1ca8: v_cndmask_b32_e64 v65, -1, v60, s3
  1cb0: v_cndmask_b32_e32 v66, -1, v63, vcc_lo
  1cb4: v_cndmask_b32_e64 v56, v54, v59, s3
  1cbc: s_nop 0
L_1cc0:
  1cc0: s_mov_b32 exec_lo, s12
  1cc4: v_bfe_i32 v59, v56, 0, 29
  1ccc: v_cmp_gt_i32_e32 vcc_lo, -1, v56
  1cd0: v_cndmask_b32_e32 v54, v58, v59, vcc_lo
  1cd4: v_mov_b32_e32 v58, v59
L_1cd8:
  1cd8: s_mov_b32 exec_lo, s7
  1cdc: v_mov_b32_e32 v56, 3
L_1ce0:
  1ce0: s_mov_b32 exec_lo, s46
  1ce4: s_mov_b32 s3, exec_lo
  1ce8: v_cmpx_ne_u32_e32 3, v56
  1cec: s_nop 0
  1cf0: s_andn2_b32 s45, s45, exec_lo
  1cf4: s_cbranch_scc1 -1146                                 ; -> L_0b10
  1cf8: s_mov_b32 exec_lo, s27
  1cfc: v_cmp_le_f32_e32 vcc_lo, v30, v31
  1d00: v_and_b32_e32 v19, 4, v40
  1d04: v_mov_b32_e32 v24, 0
  1d08: v_mov_b32_e32 v26, -1
  1d0c: v_mov_b32_e32 v30, -1.0
  1d10: v_cndmask_b32_e32 v20, 31, v46, vcc_lo
  1d14: v_cmp_gt_u32_e32 vcc_lo, 4, v19
  1d18: v_mov_b32_e32 v34, v24
  1d1c: v_mov_b32_e32 v29, v24
  1d20: v_cndmask_b32_e64 v21, 2, 1, vcc_lo
  1d28: v_cmp_le_f32_e32 vcc_lo, v25, v31
  1d2c: v_mov_b32_e32 v25, v26
  1d30: v_cndmask_b32_e64 v36, 0, 1, vcc_lo
  1d38: v_cmp_lt_f32_e32 vcc_lo, v28, v31
  1d3c: v_mov_b32_e32 v28, v26
  1d40: v_cndmask_b32_e32 v19, 0, v27, vcc_lo
  1d44: v_cmp_ne_u32_e32 vcc_lo, 0, v40
  1d48: v_mov_b32_e32 v27, 0
  1d4c: v_cndmask_b32_e32 v21, 0, v21, vcc_lo
  1d50: v_cmp_eq_u32_e32 vcc_lo, -1, v42
  1d54: v_mov_b32_e32 v35, v27
  1d58: v_mov_b32_e32 v45, v27
  1d5c: v_mov_b32_e32 v46, v27
  1d60: v_cmp_ne_u32_e64 s3, 0, v21
  1d68: v_mov_b32_e32 v21, v26
  1d6c: v_mov_b32_e32 v44, v27
  1d70: s_or_b32 s3, vcc_lo, s3
  1d74: s_and_saveexec_b32 s7, s3
  1d78: s_cbranch_execz 0x729                                ; -> L_3a20
  1d7c: v_lshrrev_b32_e32 v21, 3, v43
  1d80: v_mov_b32_e32 v22, 0
  1d84: v_cmp_ne_u32_e64 s3, 0, v40
  1d8c: v_lshlrev_b64 v[34:35], 6, v[21:22]
  1d94: v_add_co_u32 v22, vcc_lo, v34, s24
  1d9c: v_add_co_ci_u32_e32 v23, vcc_lo, s25, v35, vcc_lo
  1da0: v_cmp_ne_u32_e32 vcc_lo, 0, v43
  1da4: v_or_b32_e32 v24, 52, v22
  1da8: v_mov_b32_e32 v25, v23
  1dac: s_and_b32 s3, vcc_lo, s3
  1db0: global_load_dword v21, v[24:25], off
  1db8: v_mov_b32_e32 v24, 0
  1dbc: s_waitcnt vmcnt(0)
  1dc0: v_and_b32_e32 v21, 0xffffff, v21
  1dc8: s_and_saveexec_b32 s12, s3
  1dcc: s_cbranch_execz 20                                   ; -> L_1e20
  1dd0: v_or_b32_e32 v24, 60, v22
  1dd4: v_mov_b32_e32 v25, v23
  1dd8: v_lshrrev_b32_e32 v26, 3, v40
  1ddc: v_mov_b32_e32 v27, 0
  1de0: global_load_dword v24, v[24:25], off
  1de8: v_mov_b32_e32 v25, 0
  1dec: v_lshlrev_b64 v[26:27], 6, v[26:27]
  1df4: s_waitcnt vmcnt(0)
  1df8: v_lshlrev_b64 v[24:25], 8, v[24:25]
  1e00: v_add_co_u32 v24, vcc_lo, v24, v26
  1e08: v_add_co_ci_u32_e32 v25, vcc_lo, v25, v27, vcc_lo
  1e0c: v_or_b32_e32 v24, 48, v24
  1e10: global_load_dword v24, v[24:25], off
  1e18: s_waitcnt vmcnt(0)
  1e1c: v_lshrrev_b32_e32 v24, 8, v24
L_1e20:
  1e20: s_mov_b32 exec_lo, s12
  1e24: v_cmp_eq_u32_e32 vcc_lo, -1, v42
  1e28: s_xor_b32 s12, s3, -1
  1e2c: v_add_nc_u32_e32 v26, v24, v21
  1e30: v_cndmask_b32_e64 v21, 0, 0x3ff, vcc_lo
  1e3c: s_or_b32 s12, vcc_lo, s12
  1e40: s_xor_b32 s12, s12, -1
  1e44: s_and_saveexec_b32 s12, s12
  1e48: s_cbranch_execz 20                                   ; -> L_1e9c
  1e4c: v_or_b32_e32 v24, 60, v22
  1e50: v_mov_b32_e32 v25, v23
  1e54: v_lshrrev_b32_e32 v27, 3, v40
  1e58: v_mov_b32_e32 v28, 0
  1e5c: global_load_dword v24, v[24:25], off
  1e64: v_mov_b32_e32 v25, 0
  1e68: v_lshlrev_b64 v[27:28], 6, v[27:28]
  1e70: s_waitcnt vmcnt(0)
  1e74: v_lshlrev_b64 v[24:25], 8, v[24:25]
  1e7c: v_add_co_u32 v21, vcc_lo, v24, v27
  1e84: v_add_co_ci_u32_e32 v25, vcc_lo, v25, v28, vcc_lo
  1e88: v_or_b32_e32 v24, 48, v21
  1e8c: global_load_dword v21, v[24:25], off
  1e94: s_waitcnt vmcnt(0)
  1e98: v_lshrrev_b32_e32 v21, 8, v21
L_1e9c:
  1e9c: s_mov_b32 exec_lo, s12
  1ea0: v_mov_b32_e32 v25, 0
  1ea4: s_and_saveexec_b32 s14, s3
  1ea8: s_cbranch_execz 0xcd                                 ; -> L_21e0
  1eac: v_and_b32_e32 v29, 7, v40
  1eb0: v_mov_b32_e32 v25, 0
  1eb4: s_mov_b32 s15, exec_lo
  1eb8: v_cmpx_gt_u32_e32 4, v29
  1ebc: s_cbranch_execz 0xc8                                 ; -> L_21e0
  1ec0: v_or_b32_e32 v24, 60, v22
  1ec4: v_mov_b32_e32 v25, v23
  1ec8: v_lshrrev_b32_e32 v27, 3, v40
  1ecc: v_mov_b32_e32 v28, 0
  1ed0: v_lshlrev_b32_e32 v30, 3, v29
  1ed4: v_lshlrev_b32_e32 v29, 2, v29
  1ed8: global_load_dword v24, v[24:25], off
  1ee0: v_mov_b32_e32 v25, 0
  1ee4: v_lshlrev_b64 v[27:28], 6, v[27:28]
  1eec: v_and_b32_e32 v30, 24, v30
  1ef0: v_add_nc_u32_e32 v43, 16, v29
  1ef4: s_mov_b32 s12, 0x43312210                            ; 0x43312210=177.1331f
  1efc: s_waitcnt vmcnt(0)
  1f00: v_lshlrev_b64 v[24:25], 8, v[24:25]
  1f08: v_add_co_u32 v41, vcc_lo, v24, v27
  1f10: v_or_b32_e32 v24, 60, v24
  1f14: v_add_co_ci_u32_e32 v28, vcc_lo, v25, v28, vcc_lo
  1f18: v_or_b32_e32 v27, 60, v41
  1f1c: global_load_dword v25, v[24:25], off
  1f24: global_load_dword v27, v[27:28], off
  1f2c: s_waitcnt vmcnt(0)
  1f30: v_lshrrev_b32_e32 v27, v30, v27
  1f34: v_and_b32_e32 v30, 28, v43
  1f38: v_lshrrev_b32_e64 v43, v29, 0x422
  1f44: v_bfe_u32 v29, 0x43312210, v29, 3                    ; 0x43312210=177.1331f
  1f50: v_lshlrev_b32_e32 v44, 1, v27
  1f54: v_lshrrev_b32_e64 v30, v30, s12
  1f5c: v_lshlrev_b32_e32 v43, 8, v43
  1f60: v_lshlrev_b32_e32 v45, 2, v27
  1f64: v_and_b32_e32 v27, 12, v27
  1f68: v_and_b32_e32 v44, 30, v44
  1f6c: v_lshlrev_b32_e32 v30, 4, v30
  1f70: v_and_b32_e32 v43, 0x700, v43
  1f78: v_lshrrev_b32_e64 v44, v44, 0x10218
  1f84: v_and_b32_e32 v30, 0x70, v30
  1f8c: v_lshlrev_b32_e32 v44, 2, v44
  1f90: v_or3_b32 v29, v43, v29, v30
  1f98: v_and_b32_e32 v30, 12, v45
  1f9c: v_and_b32_e32 v43, 12, v44
  1fa0: v_bfe_u32 v27, v29, v27, 3
  1fa8: v_bfe_u32 v30, v29, v30, 3
  1fb0: v_bfe_u32 v29, v29, v43, 3
  1fb8: v_mul_u32_u24_e32 v24, 12, v27
  1fbc: v_mul_u32_u24_e32 v30, 12, v30
  1fc0: v_mul_u32_u24_e32 v27, 12, v29
  1fc4: v_add_co_u32 v29, vcc_lo, v30, v41
  1fcc: v_add_co_ci_u32_e32 v30, vcc_lo, 0, v28, vcc_lo
  1fd0: v_add_co_u32 v46, vcc_lo, v27, v41
  1fd8: v_add_co_ci_u32_e32 v47, vcc_lo, 0, v28, vcc_lo
  1fdc: v_add_co_u32 v48, vcc_lo, v24, v41
  1fe4: v_add_co_ci_u32_e32 v49, vcc_lo, 0, v28, vcc_lo
  1fe8: global_load_dwordx3 v[43:45], v[29:30], off
  1ff0: global_load_dwordx3 v[27:29], v[46:47], off
  1ff8: v_cmp_lt_u32_e32 vcc_lo, 0xffffff, v25
  2000: global_load_dwordx3 v[46:48], v[48:49], off
  2008: s_and_saveexec_b32 s12, vcc_lo
  200c: s_cbranch_execz 30                                   ; -> L_2088
  2010: v_mov_b32_e32 v24, 1.0
  2014: s_mov_b32 s13, exec_lo
  2018: v_mov_b32_e32 v30, v24
  201c: v_mov_b32_e32 v41, v24
  2020: v_cmpx_gt_i32_e32 0, v25
  2024: v_and_b32_e32 v24, 0xffffff, v25
  202c: v_sub_nc_u32_e32 v24, 0xfefefe, v24
  2034: v_lshlrev_b32_e32 v30, 23, v24
  2038: v_lshlrev_b32_e32 v49, 15, v24
  203c: v_lshlrev_b32_e32 v24, 7, v24
  2040: v_and_b32_e32 v41, 0x7f800000, v30
  2048: v_and_b32_e32 v30, 0x7f800000, v49
  2050: v_and_b32_e32 v24, 0x7f800000, v24
  2058: s_mov_b32 exec_lo, s13
  205c: s_waitcnt vmcnt(1)
  2060: v_mul_f32_e32 v27, v27, v41
  2064: v_mul_f32_e32 v28, v28, v30
  2068: v_mul_f32_e32 v29, v29, v24
  206c: v_mul_f32_e32 v43, v43, v41
  2070: v_mul_f32_e32 v44, v44, v30
  2074: v_mul_f32_e32 v45, v45, v24
  2078: s_waitcnt vmcnt(0)
  207c: v_mul_f32_e32 v46, v46, v41
  2080: v_mul_f32_e32 v47, v47, v30
  2084: v_mul_f32_e32 v48, v48, v24
L_2088:
  2088: s_mov_b32 exec_lo, s12
  208c: s_waitcnt vmcnt(1)
  2090: v_sub_f32_e32 v24, v44, v28
  2094: s_waitcnt vmcnt(0)
  2098: v_sub_f32_e32 v28, v47, v28
  209c: v_sub_f32_e32 v30, v43, v27
  20a0: v_sub_f32_e32 v46, v46, v27
  20a4: v_sub_f32_e32 v44, v45, v29
  20a8: v_mul_f32_e32 v41, v24, v24
  20ac: v_mul_f32_e32 v43, v28, v28
  20b0: v_sub_f32_e32 v29, v48, v29
  20b4: v_mac_f32_e32 v41, v30, v30
  20b8: v_mac_f32_e32 v43, v46, v46
  20bc: v_mac_f32_e32 v41, v44, v44
  20c0: v_mac_f32_e32 v43, v29, v29
  20c4: v_rsq_f32_e32 v41, v41
  20c8: v_rsq_f32_e32 v43, v43
  20cc: v_mul_f32_e32 v30, v30, v41
  20d0: v_mul_f32_e32 v45, v44, v41
  20d4: v_mul_f32_e32 v24, v24, v41
  20d8: v_mul_f32_e32 v47, v29, v43
  20dc: v_mul_f32_e32 v46, v46, v43
  20e0: v_mul_f32_e32 v28, v28, v43
  20e4: v_mul_f32_e32 v43, v30, v47
  20e8: v_mul_f32_e32 v27, v24, v46
  20ec: v_mul_f32_e32 v41, v45, v28
  20f0: v_mad_f32 v43, v45, v46, -v43
  20f8: v_mad_f32 v30, v30, v28, -v27
  2100: v_mad_f32 v24, v24, v47, -v41
  2108: v_mul_f32_e32 v29, v43, v43
  210c: v_mac_f32_e32 v29, v24, v24
  2110: v_mac_f32_e32 v29, v30, v30
  2114: v_rsq_f32_e32 v29, v29
  2118: v_mul_f32_e32 v28, v29, v24
  211c: v_mul_f32_e32 v27, v29, v43
  2120: v_mul_f32_e32 v24, v29, v30
  2124: s_and_saveexec_b32 s16, vcc_lo
  2128: s_cbranch_execz 43                                   ; -> L_21d8
  212c: v_bfe_u32 v25, v25, 24, 6
  2134: s_mov_b32 s17, exec_lo
  2138: v_cmpx_ne_u32_e32 0, v25
  213c: s_cbranch_execz 38                                   ; -> L_21d8
  2140: v_mul_u32_u24_e32 v25, 9, v25
  2144: s_getpc_b64 s[12:13]
  2148: s_add_u32 s12, s12, 0x4c10
  2150: s_addc_u32 s13, s13, 0
  2154: v_lshlrev_b32_e32 v25, 2, v25
  2158: v_add_co_u32 v29, s12, v25, s12
  2160: v_add_co_ci_u32_e64 v30, s12, 0, s13, s12
  2168: s_getpc_b64 s[12:13]
  216c: s_add_u32 s12, s12, 0x4c0c
  2174: s_addc_u32 s13, s13, 0
  2178: v_add_co_u32 v51, s12, v25, s12
  2180: v_add_co_ci_u32_e64 v52, s12, 0, s13, s12
  2188: global_load_dwordx4 v[43:46], v[29:30], off
  2190: global_load_dwordx4 v[47:50], v[29:30], off offset:16
  2198: global_load_dword v25, v[51:52], off
  21a0: s_waitcnt vmcnt(2)
  21a4: v_mul_f32_e32 v29, v28, v45
  21a8: v_mul_f32_e32 v41, v28, v44
  21ac: v_mul_f32_e32 v28, v28, v43
  21b0: s_waitcnt vmcnt(1)
  21b4: v_mac_f32_e32 v29, v48, v27
  21b8: v_mac_f32_e32 v41, v47, v27
  21bc: v_mac_f32_e32 v28, v46, v27
  21c0: s_waitcnt vmcnt(0)
  21c4: v_mac_f32_e32 v29, v25, v24
  21c8: v_mac_f32_e32 v41, v50, v24
  21cc: v_mac_f32_e32 v28, v49, v24
  21d0: v_mov_b32_e32 v24, v29
  21d4: v_mov_b32_e32 v27, v41
L_21d8:
  21d8: s_mov_b32 exec_lo, s16
  21dc: v_mov_b32_e32 v25, -1
L_21e0:
  21e0: s_mov_b32 exec_lo, s14
  21e4: v_mov_b32_e32 v45, 0
  21e8: s_mov_b32 s12, exec_lo
  21ec: v_mov_b32_e32 v46, v45
  21f0: v_mov_b32_e32 v44, v45
  21f4: v_cmpx_eq_u32_e32 -1, v25
  21f8: s_cbranch_execz 29                                   ; -> L_2270
  21fc: v_or_b32_e32 v29, 16, v22
  2200: v_mov_b32_e32 v30, v23
  2204: v_or_b32_e32 v50, 32, v22
  2208: v_mov_b32_e32 v51, v23
  220c: global_load_dwordx4 v[43:46], v[22:23], off
  2214: v_cmp_eq_u32_e32 vcc_lo, 0xfe, v39
  221c: s_waitcnt vmcnt(0)
  2220: global_load_dwordx4 v[46:49], v[29:30], off
  2228: s_waitcnt vmcnt(0)
  222c: global_load_dwordx4 v[49:52], v[50:51], off
  2234: v_mul_f32_e32 v30, v28, v43
  2238: v_mul_f32_e32 v29, v28, v46
  223c: s_waitcnt vmcnt(0)
  2240: v_mul_f32_e32 v25, v28, v49
  2244: v_mac_f32_e32 v30, v44, v27
  2248: v_mac_f32_e32 v29, v47, v27
  224c: v_mac_f32_e32 v25, v50, v27
  2250: v_cndmask_b32_e64 v27, -1.0, 1.0, vcc_lo
  2258: v_mac_f32_e32 v30, v45, v24
  225c: v_mac_f32_e32 v29, v48, v24
  2260: v_mac_f32_e32 v25, v51, v24
  2264: v_mul_f32_e32 v44, v27, v30
  2268: v_mul_f32_e32 v46, v27, v29
  226c: v_mul_f32_e32 v45, v27, v25
L_2270:
  2270: s_mov_b32 exec_lo, s12
  2274: v_mov_b32_e32 v25, -1
  2278: v_mov_b32_e32 v24, 0
  227c: v_cmp_eq_u32_e32 vcc_lo, -1, v42
  2280: v_mov_b32_e32 v30, -1.0
  2284: v_mov_b32_e32 v28, v25
  2288: v_mov_b32_e32 v29, v24
  228c: s_xor_b32 s12, vcc_lo, -1
  2290: s_and_saveexec_b32 s12, s12
  2294: s_cbranch_execz 0x5de                                ; -> L_3a10
  2298: s_or_b32 s13, s24, 0x70
  22a0: v_mov_b32_e32 v28, -1
  22a4: v_add_co_u32 v24, vcc_lo, s13, v34
  22ac: v_add_co_ci_u32_e32 v25, vcc_lo, s25, v35, vcc_lo
  22b0: global_load_dword v24, v[24:25], off
  22b8: s_waitcnt vmcnt(0)
  22bc: v_and_b32_e32 v25, 0xffff, v24
  22c4: s_and_saveexec_b32 s3, s3
  22c8: s_cbranch_execz 0x5c9                                ; -> L_39f0
  22cc: s_branch 0x5b0                                       ; -> L_3990
L_22d0:
  22d0: s_and_b32 exec_lo, s3, s46
  22d4: s_nop 0
L_22d8:
  22d8: v_mov_b32_e32 v54, 3
  22dc: s_mov_b32 s3, exec_lo
  22e0: s_waitcnt vmcnt(0)
  22e4: v_cmpx_gt_i32_e32 1, v56
  22e8: s_cbranch_execz 0x69                                 ; -> L_2490
  22ec: s_nop 0
  22f0: v_and_b32_e32 v41, 0x7fc, v27
  22f8: v_mov_b32_e32 v54, -1
  22fc: s_mov_b32 s7, exec_lo
  2300: ds_wrxchg_rtn_b32 v56, v41, v54
  2308: v_bfe_u32 v41, v27, 7, 12
  2310: s_waitcnt lgkmcnt(0)
  2314: v_cmpx_lt_i32_e32 0, v56
  2318: v_lshrrev_b32_e32 v54, 20, v27
  231c: v_add_nc_u32_e32 v27, 0xffffff80, v27
  2324: v_bfe_i32 v57, v56, 2, 1
  232c: v_cmp_eq_u32_e32 vcc_lo, v41, v54
  2330: v_bfe_u32 v41, v27, 0, 19
  2338: v_bfi_b32 v46, v57, v56, v46
  2340: v_cndmask_b32_e64 v54, 3, 4, vcc_lo
  2348: v_cndmask_b32_e32 v27, v27, v41, vcc_lo
  234c: s_nop 0
  2350: s_andn2_b32 exec_lo, s7, exec_lo
  2354: s_cbranch_execz 78                                   ; -> L_2490
  2358: v_mov_b32_e32 v54, 0
  235c: s_mov_b32 s12, exec_lo
  2360: v_cmpx_ne_u32_e32 0, v41
  2364: s_cbranch_execz 74                                   ; -> L_2490
  2368: v_mov_b32_e32 v56, v53
  236c: v_mov_b32_e32 v57, 0
  2370: v_and_b32_e32 v27, 0x7fc, v27
  2378: s_mov_b32 s13, exec_lo
  237c: v_lshlrev_b64 v[56:57], 8, v[56:57]
  2384: v_or_b32_e32 v27, 0x40000, v27
  238c: v_cmpx_eq_u32_e32 0, v55
  2390: s_cbranch_execz 15                                   ; -> L_23d0
  2394: s_nop 0
  2398: v_or_b32_e32 v54, 52, v56
  239c: v_mov_b32_e32 v55, v57
  23a0: v_or_b32_e32 v58, 56, v56
  23a4: v_mov_b32_e32 v59, v57
  23a8: global_load_dword v41, v[54:55], off
  23b0: global_load_dword v54, v[58:59], off
  23b8: s_waitcnt vmcnt(1)
  23bc: v_lshrrev_b32_e32 v41, 6, v41
  23c0: s_waitcnt vmcnt(0)
  23c4: v_lshrrev_b32_e32 v54, 2, v54
  23c8: v_sub_nc_u32_e32 v55, v41, v54
  23cc: s_nop 0
L_23d0:
  23d0: s_mov_b32 exec_lo, s13
  23d4: v_lshrrev_b32_e32 v41, 3, v46
  23d8: v_mov_b32_e32 v54, 3
  23dc: s_mov_b32 s13, exec_lo
  23e0: v_sub_nc_u32_e32 v41, v41, v55
  23e4: v_lshlrev_b32_e32 v41, 2, v41
  23e8: v_add_co_u32 v56, vcc_lo, v41, v56
  23f0: v_add_co_ci_u32_e32 v57, vcc_lo, 0, v57, vcc_lo
  23f4: global_load_dword v56, v[56:57], off
  23fc: s_waitcnt vmcnt(0)
  2400: v_cmpx_gt_i32_e32 1, v56
  2404: s_cbranch_execz 34                                   ; -> L_2490
  2408: v_mov_b32_e32 v54, 0
  240c: s_mov_b32 s14, exec_lo
  2410: v_cmpx_lt_i32_e32 0, v29
  2414: s_cbranch_execz 28                                   ; -> L_2488
  2418: s_or_b32 s15, s24, 52
  241c: v_mov_b32_e32 v56, s25
  2420: v_mov_b32_e32 v55, s15
  2424: s_or_b32 s16, s24, 56
  2428: s_or_b32 s15, s24, 0x74
  2430: v_mov_b32_e32 v54, s16
  2434: global_load_dword v41, v[55:56], off
  243c: v_mov_b32_e32 v55, s25
  2440: global_load_dword v46, v[54:55], off
  2448: v_lshrrev_b32_e32 v54, 3, v29
  244c: v_mov_b32_e32 v55, 0
  2450: v_lshlrev_b64 v[54:55], 6, v[54:55]
  2458: v_add_co_u32 v54, vcc_lo, s15, v54
  2460: v_add_co_ci_u32_e32 v55, vcc_lo, s25, v55, vcc_lo
  2464: global_load_dword v56, v[54:55], off
  246c: v_mov_b32_e32 v54, 4
  2470: s_waitcnt vmcnt(2)
  2474: v_lshrrev_b32_e32 v41, 6, v41
  2478: s_waitcnt vmcnt(1)
  247c: v_lshrrev_b32_e32 v46, 2, v46
  2480: v_sub_nc_u32_e32 v55, v41, v46
  2484: s_nop 0
L_2488:
  2488: s_mov_b32 exec_lo, s14
  248c: v_mov_b32_e32 v46, v29
L_2490:
  2490: s_mov_b32 exec_lo, s3
  2494: s_add_i32 s64, s64, 1
  2498: s_mov_b32 s47, exec_lo
  249c: s_cmp_le_u32 s63, s64
  24a0: s_cselect_b32 s7, 1, 0
  24a4: s_cselect_b32 s3, exec_lo, 0
  24a8: v_and_b32_e64 v41, s7, 1
  24b0: v_cndmask_b32_e64 v54, v54, 0, s3
  24b8: v_cmp_eq_u32_e32 vcc_lo, 1, v41
  24bc: v_cndmask_b32_e64 v41, 0, -1, vcc_lo
  24c4: v_cmp_eq_u32_e32 vcc_lo, 4, v54
  24c8: v_cndmask_b32_e64 v53, v53, s26, vcc_lo
  24d0: v_cndmask_b32_e64 v54, v54, 3, vcc_lo
  24d8: v_cndmask_b32_e32 v44, v44, v0, vcc_lo
  24dc: v_cndmask_b32_e32 v45, v45, v7, vcc_lo
  24e0: v_cndmask_b32_e32 v52, v52, v9, vcc_lo
  24e4: v_cndmask_b32_e32 v34, v34, v21, vcc_lo
  24e8: v_cndmask_b32_e32 v35, v35, v20, vcc_lo
  24ec: v_cndmask_b32_e32 v43, v43, v19, vcc_lo
  24f0: v_cndmask_b32_e64 v29, v29, 0, vcc_lo
  24f8: v_cmpx_eq_u32_e32 3, v54
  24fc: s_cbranch_execz 0x3a6                                ; -> L_3398
  2500: v_mov_b32_e32 v54, 0
  2504: v_rcp_f32_e32 v59, v44
  2508: s_mov_b32 s12, 0
  250c: s_brev_b32 s13, 1
  2510: s_mov_b32 s14, -1
  2514: v_lshlrev_b64 v[57:58], 5, v[53:54]
  251c: v_rcp_f32_e32 v60, v45
  2520: s_mov_b32 s15, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  2528: s_waitcnt vmcnt(0)
  252c: v_and_b32_e32 v65, 6, v56
  2530: s_mov_b32 s3, exec_lo
  2534: v_rcp_f32_e32 v61, v52
  2538: v_add_co_u32 v57, vcc_lo, v57, v56
  2540: v_add_co_ci_u32_e32 v58, vcc_lo, 0, v58, vcc_lo
  2544: image_bvh64_intersect_ray v[57:60], [v57,v58,v31,v34,v35,v43,v44,v45,v52,v59,v60,v61], s[12:15]
  2558: v_and_b32_e32 v61, 7, v56
  255c: v_cmpx_ne_u32_e32 4, v65
  2560: s_cbranch_execz 23                                   ; -> L_25c0
  2564: s_nop 0
  2568: v_lshrrev_b32_e32 v48, 3, v56
  256c: v_mov_b32_e32 v49, 0
  2570: v_lshlrev_b64 v[50:51], 8, v[53:54]
  2578: v_lshlrev_b64 v[48:49], 6, v[48:49]
  2580: v_add_co_u32 v48, vcc_lo, v50, v48
  2588: v_add_co_ci_u32_e32 v49, vcc_lo, v51, v49, vcc_lo
  258c: v_cmp_eq_u32_e32 vcc_lo, 6, v61
  2590: v_or_b32_e32 v48, 48, v48
  2594: v_cndmask_b32_e32 v44, v44, v0, vcc_lo
  2598: v_cndmask_b32_e32 v45, v45, v7, vcc_lo
  259c: global_load_dwordx4 v[48:51], v[48:49], off
  25a4: v_cndmask_b32_e32 v52, v52, v9, vcc_lo
  25a8: v_cndmask_b32_e32 v34, v34, v21, vcc_lo
  25ac: v_cndmask_b32_e32 v35, v35, v20, vcc_lo
  25b0: v_cndmask_b32_e32 v43, v43, v19, vcc_lo
  25b4: v_cndmask_b32_e32 v29, v29, v56, vcc_lo
  25b8: v_cndmask_b32_e32 v24, v56, v24, vcc_lo
  25bc: s_nop 0
L_25c0:
  25c0: s_mov_b32 exec_lo, s3
  25c4: v_min3_u32 v54, v64, v63, v62
  25cc: s_mov_b32 s3, exec_lo
  25d0: v_cmpx_ne_u32_e32 -1, v54
  25d4: s_cbranch_execz 38                                   ; -> L_2670
  25d8: v_med3_u32 v66, v64, v63, v62
  25e0: s_mov_b32 s7, exec_lo
  25e4: v_cmpx_ne_u32_e32 -1, v66
  25e8: s_cbranch_execz 23                                   ; -> L_2648
  25ec: s_nop 0
  25f0: v_max3_u32 v62, v64, v63, v62
  25f8: s_mov_b32 s12, exec_lo
  25fc: v_cmpx_ne_u32_e32 -1, v62
  2600: v_add_nc_u32_e32 v27, 0x80, v27
  2608: v_bfe_u32 v62, v62, 0, 29
  2610: v_and_b32_e32 v63, 0x7fc, v27
  2618: ds_write_b32 v63, v62
  2620: s_mov_b32 exec_lo, s12
  2624: v_add_nc_u32_e32 v27, 0x80, v27
  262c: v_bfe_u32 v62, v66, 0, 29
  2634: v_and_b32_e32 v63, 0x7fc, v27
  263c: ds_write_b32 v63, v62
  2644: s_nop 0
L_2648:
  2648: s_mov_b32 exec_lo, s7
  264c: v_add_nc_u32_e32 v27, 0x80, v27
  2654: v_bfe_u32 v54, v54, 0, 29
  265c: v_and_b32_e32 v62, 0x7fc, v27
  2664: ds_write_b32 v62, v54
  266c: s_nop 0
L_2670:
  2670: s_mov_b32 exec_lo, s3
  2674: s_mov_b32 s7, exec_lo
  2678: v_cmpx_eq_u32_e32 6, v65
  267c: s_cbranch_execz 0x70                                 ; -> L_2840
  2680: s_lshl_b32 s3, s40, 24
  2684: v_mov_b32_e32 v62, -1
  2688: s_waitcnt vmcnt(0)
  268c: v_and_b32_e32 v54, s3, v48
  2690: v_cmp_ne_u32_e64 s3, 7, v61
  2698: v_cmp_ne_u32_e32 vcc_lo, 0, v54
  269c: v_mov_b32_e32 v54, 8
  26a0: s_and_b32 s3, s3, vcc_lo
  26a4: s_and_saveexec_b32 s3, s3
  26a8: s_cbranch_execz 97                                   ; -> L_2830
  26ac: s_nop 0
  26b0: v_lshrrev_b32_e32 v53, 3, v56
  26b4: v_mov_b32_e32 v54, 0
  26b8: v_and_b32_e32 v46, 0x3fffffff, v50                   ; 0x3fffffff=2f
  26c0: s_mov_b32 s12, exec_lo
  26c4: v_lshlrev_b64 v[53:54], 6, v[53:54]
  26cc: v_add_co_u32 v62, vcc_lo, v53, s24
  26d4: v_lshlrev_b32_e32 v53, 13, v27
  26d8: v_add_co_ci_u32_e32 v63, vcc_lo, s25, v54, vcc_lo
  26dc: v_cmp_ne_u32_e32 vcc_lo, 0x3fffffff, v46             ; 0x3fffffff=2f
  26e4: v_and_or_b32 v27, v53, 0xfff00000, v27
  26f0: global_load_dwordx3 v[53:55], v[62:63], off offset:64
  26f8: v_cndmask_b32_e32 v46, -1, v46, vcc_lo
  26fc: v_cmpx_lt_i32_e32 -1, v50
  2700: s_cbranch_execz 41                                   ; -> L_27a8
  2704: s_nop 0
  2708: s_nop 0
  270c: s_nop 0
  2710: s_nop 0
  2714: global_load_dword v56, v[62:63], off offset:76
  271c: global_load_dword v35, v[62:63], off offset:80
  2724: global_load_dwordx2 v[64:65], v[62:63], off offset:84
  272c: global_load_dword v45, v[62:63], off offset:92
  2734: global_load_dwordx2 v[66:67], v[62:63], off offset:96
  273c: global_load_dword v52, v[62:63], off offset:104
  2744: global_load_dword v62, v[62:63], off offset:108
  274c: s_waitcnt vmcnt(5)
  2750: v_mul_f32_e32 v34, v20, v35
  2754: v_mul_f32_e32 v44, v7, v35
  2758: s_waitcnt vmcnt(3)
  275c: v_mul_f32_e32 v35, v20, v45
  2760: v_mul_f32_e32 v45, v7, v45
  2764: s_waitcnt vmcnt(1)
  2768: v_mul_f32_e32 v43, v20, v52
  276c: v_mul_f32_e32 v52, v7, v52
  2770: v_mac_f32_e32 v34, v21, v56
  2774: v_mac_f32_e32 v35, v21, v65
  2778: v_mac_f32_e32 v44, v0, v56
  277c: v_mac_f32_e32 v45, v0, v65
  2780: v_mac_f32_e32 v43, v21, v67
  2784: v_mac_f32_e32 v52, v0, v67
  2788: v_mac_f32_e32 v34, v19, v64
  278c: v_mac_f32_e32 v35, v19, v66
  2790: v_mac_f32_e32 v44, v9, v64
  2794: s_waitcnt vmcnt(0)
  2798: v_mac_f32_e32 v43, v19, v62
  279c: v_mac_f32_e32 v45, v9, v66
  27a0: v_mac_f32_e32 v52, v9, v62
  27a4: s_nop 0
L_27a8:
  27a8: s_mov_b32 exec_lo, s12
  27ac: s_waitcnt vmcnt(0)
  27b0: v_add_f32_e32 v34, v53, v34
  27b4: v_lshrrev_b32_e32 v53, 24, v49
  27b8: v_add_f32_e32 v35, v54, v35
  27bc: s_mov_b32 s12, 12
  27c0: v_add_f32_e32 v43, v55, v43
  27c4: v_mov_b32_e32 v55, 0
  27c8: v_bfi_b32 v47, 2, v53, v47
  27d0: v_mov_b32_e32 v53, 1
  27d4: v_mov_b32_e32 v62, v46
  27d8: v_xor_b32_sdwa v53, v49, v53 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_3 src1_sel:DWORD
  27e0: v_bfe_i32 v53, v53, 0, 2
  27e8: v_and_b32_e32 v54, 1, v53
  27ec: v_mul_i32_i24_e32 v53, v53, v54
  27f0: v_and_b32_sdwa v54, s12, v49 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_3
  27f8: v_mul_i32_i24_e32 v53, 1, v53
  27fc: v_and_or_b32 v53, v53, 3, v54
  2804: v_mov_b32_e32 v54, v61
  2808: v_lshlrev_b32_e32 v53, 2, v53
  280c: v_bfi_b32 v47, 60, v53, v47
  2814: v_lshlrev_b32_e32 v53, 7, v49
  2818: v_and_b32_e32 v53, 0x7fffff80, v53
  2820: v_bfi_b32 v47, 0xffffff80, v53, v47
  282c: v_mov_b32_e32 v53, v51
L_2830:
  2830: s_mov_b32 exec_lo, s3
  2834: v_mov_b32_e32 v61, v54
  2838: v_mov_b32_e32 v56, v62
  283c: s_nop 0
L_2840:
  2840: s_mov_b32 exec_lo, s7
  2844: s_mov_b32 s48, exec_lo
  2848: v_cmpx_gt_u32_e32 4, v61
  284c: s_cbranch_execz 0x28a                                ; -> L_3278
  2850: v_cmp_eq_u32_e32 vcc_lo, 0, v61
  2854: s_waitcnt vmcnt(0)
  2858: v_rcp_f32_e32 v64, v58
  285c: v_lshrrev_b32_e32 v62, 7, v48
  2860: v_bfe_i32 v54, v47, 2, 2
  2868: v_cndmask_b32_e64 v63, 0, 1, vcc_lo
  2870: v_mul_i32_i24_sdwa v65, sext(v58), v54 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  2878: v_and_b32_e32 v62, v63, v62
  287c: v_mul_f32_e32 v54, v57, v64
  2880: v_cmp_gt_i32_e32 vcc_lo, 0, v65
  2884: v_cmp_ne_u32_e64 s7, 0, v62
  288c: v_cmp_gt_f32_e64 s3, 0, v54
  2894: v_cndmask_b32_e64 v62, -1, 1, s7
  289c: v_cmp_ge_f32_e64 s7, v54, v31
  28a4: s_or_b32 s3, s3, vcc_lo
  28a8: v_or_b32_e32 v56, v62, v56
  28ac: s_or_b32 s3, s7, s3
  28b0: s_xor_b32 s3, s3, -1
  28b4: s_and_saveexec_b32 s7, s3
  28b8: s_cbranch_execz 0x26f                                ; -> L_3278
  28bc: s_nop 0
  28c0: v_bfe_u32 v62, v47, 4, 2
  28c8: v_mul_f32_e32 v63, v60, v64
  28cc: v_cmp_lt_f32_e32 vcc_lo, 0, v64
  28d0: v_bfe_u32 v65, v47, 1, 1
  28d8: v_mov_b32_e32 v66, v24
  28dc: v_and_or_b32 v67, v48, 1, v62
  28e4: v_mul_f32_e32 v62, v59, v64
  28e8: v_mov_b32_e32 v64, 0xfe
  28f0: s_mov_b32 s49, exec_lo
  28f4: v_cndmask_b32_e32 v64, 0xff, v64, vcc_lo
  28fc: v_xor_b32_e32 v64, v65, v64
  2900: v_mov_b32_e32 v65, v29
  2904: v_cmpx_ne_u32_e32 1, v67
  2908: s_cbranch_execz 0x253                                ; -> L_3258
  290c: s_nop 0
  2910: v_lshrrev_b32_e32 v65, 3, v29
  2914: v_mov_b32_e32 v66, 0
  2918: v_cmp_ne_u32_e64 s3, 0, v24
  2920: v_mov_b32_e32 v68, 0
  2924: v_lshlrev_b64 v[65:66], 6, v[65:66]
  292c: v_add_co_u32 v67, vcc_lo, v65, s24
  2934: v_add_co_ci_u32_e32 v66, vcc_lo, s25, v66, vcc_lo
  2938: v_cmp_ne_u32_e32 vcc_lo, 0, v29
  293c: v_or_b32_e32 v65, 52, v67
  2940: s_and_b32 s52, vcc_lo, s3
  2944: global_load_dword v65, v[65:66], off
  294c: s_waitcnt vmcnt(0)
  2950: v_and_b32_e32 v65, 0x3fff, v65
  2958: s_and_saveexec_b32 s3, s52
  295c: s_cbranch_execz 20                                   ; -> L_29b0
  2960: v_or_b32_e32 v68, 60, v67
  2964: v_mov_b32_e32 v69, v66
  2968: v_lshrrev_b32_e32 v70, 3, v24
  296c: v_mov_b32_e32 v71, 0
  2970: global_load_dword v68, v[68:69], off
  2978: v_mov_b32_e32 v69, 0
  297c: v_lshlrev_b64 v[70:71], 6, v[70:71]
  2984: s_waitcnt vmcnt(0)
  2988: v_lshlrev_b64 v[68:69], 8, v[68:69]
  2990: v_add_co_u32 v68, vcc_lo, v68, v70
  2998: v_add_co_ci_u32_e32 v69, vcc_lo, v69, v71, vcc_lo
  299c: v_or_b32_e32 v68, 48, v68
  29a0: global_load_dword v68, v[68:69], off
  29a8: s_waitcnt vmcnt(0)
  29ac: v_lshrrev_b32_e32 v68, 8, v68
L_29b0:
  29b0: s_mov_b32 exec_lo, s3
  29b4: v_add_nc_u32_e32 v68, v68, v65
  29b8: s_mov_b32 s3, exec_lo
  29bc: buffer_load_dword v65, v68, s[36:39], 0 idxen
  29c4: s_waitcnt vmcnt(0)
  29c8: v_and_b32_e32 v69, 0x200, v65
  29d0: v_cmpx_eq_u32_e32 0, v69
  29d4: s_cbranch_execz 0x208                                ; -> L_31f8
  29d8: v_and_b32_e32 v69, 0x800, v65
  29e0: s_mov_b32 s50, exec_lo
  29e4: v_cmpx_eq_u32_e32 0, v69
  29e8: s_cbranch_execz 0x1e9                                ; -> L_3190
  29ec: s_nop 0
  29f0: v_and_b32_e32 v69, 0x3c000, v65
  29f8: s_mov_b32 s51, exec_lo
  29fc: v_cmpx_eq_u32_e32 0, v69
  2a00: s_cbranch_execz 0x1a3                                ; -> L_3090
  2a04: s_nop 0
  2a08: v_cmp_ge_u32_e32 vcc_lo, v30, v22
  2a0c: v_mov_b32_e32 v69, -1
  2a10: v_mov_b32_e32 v71, v30
  2a14: s_or_b32 s12, vcc_lo, s78
  2a18: s_xor_b32 s12, s12, -1
  2a1c: s_and_saveexec_b32 s53, s12
  2a20: s_cbranch_execz 0x197                                ; -> L_3080
  2a24: s_nop 0
  2a28: buffer_load_dword v74, v68, s[36:39], 0 idxen offset:4
  2a30: buffer_load_dword v73, v68, s[36:39], 0 idxen offset:12
  2a38: buffer_load_dword v75, v68, s[36:39], 0 idxen offset:16
  2a40: buffer_load_dwordx4 v[69:72], v68, s[36:39], 0 idxen offset:68
  2a48: buffer_load_dword v65, v68, s[36:39], 0 idxen offset:84
  2a50: v_mov_b32_e32 v79, -1
  2a54: s_and_saveexec_b32 s12, s52
  2a58: s_cbranch_execz 27                                   ; -> L_2ac8
  2a5c: s_nop 0
  2a60: v_or_b32_e32 v76, 60, v67
  2a64: v_mov_b32_e32 v77, v66
  2a68: v_and_b32_e32 v1, 7, v24
  2a6c: v_lshrrev_b32_e32 v78, 3, v24
  2a70: v_mov_b32_e32 v79, 0
  2a74: global_load_dword v76, v[76:77], off
  2a7c: v_cmp_gt_u32_e32 vcc_lo, 2, v1
  2a80: v_lshl_add_u32 v2, v1, 2, 52
  2a88: v_mov_b32_e32 v77, 0
  2a8c: v_lshlrev_b64 v[78:79], 6, v[78:79]
  2a94: v_cndmask_b32_e32 v1, 52, v2, vcc_lo
  2a98: v_add_co_u32 v78, vcc_lo, v1, v78
  2aa0: v_add_co_ci_u32_e32 v79, vcc_lo, 0, v79, vcc_lo
  2aa4: s_waitcnt vmcnt(0)
  2aa8: v_lshlrev_b64 v[76:77], 8, v[76:77]
  2ab0: v_add_co_u32 v76, vcc_lo, v78, v76
  2ab8: v_add_co_ci_u32_e32 v77, vcc_lo, v79, v77, vcc_lo
  2abc: global_load_dword v79, v[76:77], off
  2ac4: s_nop 0
L_2ac8:
  2ac8: s_mov_b32 exec_lo, s12
  2acc: v_sub_f32_e32 v77, 1.0, v62
  2ad0: s_waitcnt vmcnt(3)
  2ad4: v_lshlrev_b32_e32 v76, 5, v73
  2ad8: s_mov_b32 s16, exec_lo
  2adc: s_mov_b32 s17, exec_lo
  2ae0: v_sub_f32_e32 v73, v77, v63
  2ae4: s_nop 0
L_2ae8:
  2ae8: v_readfirstlane_b32 s12, v76
  2aec: v_cmpx_eq_u32_e32 s12, v76
  2af0: s_load_dwordx4 s[12:15], s[10:11], s12
  2af8: s_waitcnt lgkmcnt(0)
  2afc: s_nop 0
  2b00: s_nop 0
  2b04: s_nop 0
  2b08: buffer_load_dwordx2 v[77:78], off, s[12:15], 0
  2b10: s_andn2_wrexec_b32 s17, s17
  2b14: s_cbranch_execnz -12                                 ; -> L_2ae8
  2b18: s_mov_b32 exec_lo, s16
  2b1c: s_waitcnt vmcnt(0)
  2b20: v_lshlrev_b32_e32 v77, 4, v77
  2b24: v_and_or_b32 v77, v77, 0x1ffff0, 12
  2b30: s_mov_b32 s16, exec_lo
  2b34: s_mov_b32 s17, exec_lo
  2b38: v_readfirstlane_b32 s18, v77
  2b3c: v_lshl_add_u32 v79, v79, 2, s18
  2b44: s_nop 0
L_2b48:
  2b48: v_readfirstlane_b32 s12, v76
  2b4c: v_cmpx_eq_u32_e32 s12, v76
  2b50: s_load_dwordx4 s[12:15], s[10:11], s12
  2b58: s_waitcnt lgkmcnt(0)
  2b5c: s_nop 0
  2b60: s_nop 0
  2b64: s_nop 0
  2b68: buffer_load_dword v77, v79, s[12:15], 0 offen
  2b70: s_andn2_wrexec_b32 s17, s17
  2b74: s_cbranch_execnz -12                                 ; -> L_2b48
  2b78: s_mov_b32 exec_lo, s16
  2b7c: s_waitcnt vmcnt(0)
  2b80: v_lshrrev_b32_e32 v79, 17, v77
  2b84: s_mov_b32 s16, exec_lo
  2b88: s_mov_b32 s17, exec_lo
  2b8c: v_and_b32_e32 v79, 0x7ff0, v79
  2b94: s_nop 0
L_2b98:
  2b98: v_readfirstlane_b32 s12, v76
  2b9c: v_cmpx_eq_u32_e32 s12, v76
  2ba0: s_load_dwordx4 s[12:15], s[10:11], s12
  2ba8: s_waitcnt lgkmcnt(0)
  2bac: s_nop 0
  2bb0: s_nop 0
  2bb4: s_nop 0
  2bb8: buffer_load_dwordx2 v[80:81], v79, s[12:15], 0 offen offset:12
  2bc0: s_andn2_wrexec_b32 s17, s17
  2bc4: s_cbranch_execnz -12                                 ; -> L_2b98
  2bc8: s_mov_b32 exec_lo, s16
  2bcc: s_waitcnt vmcnt(0)
  2bd0: v_and_b32_e32 v79, 0xffff, v81
  2bd8: v_lshlrev_b32_e32 v1, 2, v80
  2bdc: v_lshlrev_b32_e32 v78, 2, v78
  2be0: s_mov_b32 s16, exec_lo
  2be4: s_mov_b32 s17, exec_lo
  2be8: v_and_or_b32 v79, v1, 0x10000, v79
  2bf4: v_readfirstlane_b32 s12, v78
  2bf8: v_lshlrev_b32_e32 v78, 1, v79
  2bfc: v_add3_u32 v79, s18, s12, v78
  2c04: v_lshlrev_b32_e32 v78, 1, v77
  2c08: v_and_b32_e32 v78, 0xfe, v78
  2c10: v_add_nc_u32_e32 v78, v79, v78
  2c14: v_and_b32_e32 v80, 0x7ffffffc, v78
  2c1c: s_nop 0
L_2c20:
  2c20: v_readfirstlane_b32 s12, v76
  2c24: v_cmpx_eq_u32_e32 s12, v76
  2c28: s_load_dwordx4 s[12:15], s[10:11], s12
  2c30: s_waitcnt lgkmcnt(0)
  2c34: s_nop 0
  2c38: s_nop 0
  2c3c: s_nop 0
  2c40: buffer_load_dword v81, v80, s[12:15], 0 offen
  2c48: s_andn2_wrexec_b32 s17, s17
  2c4c: s_cbranch_execnz -12                                 ; -> L_2c20
  2c50: s_mov_b32 exec_lo, s16
  2c54: v_lshrrev_b32_e32 v78, 1, v78
  2c58: v_lshrrev_b32_e32 v1, 6, v77
  2c5c: s_waitcnt vmcnt(0)
  2c60: v_lshrrev_b32_e32 v3, 16, v81
  2c64: v_and_b32_e32 v2, 0xffff, v81
  2c6c: s_mov_b32 s16, exec_lo
  2c70: v_and_b32_e32 v78, 1, v78
  2c74: v_and_b32_e32 v1, 0xfe, v1
  2c7c: s_mov_b32 s17, exec_lo
  2c80: v_cmp_eq_u32_e32 vcc_lo, 1, v78
  2c84: v_add_nc_u32_e32 v80, v79, v1
  2c88: v_cndmask_b32_e32 v78, v2, v3, vcc_lo
  2c8c: v_and_b32_e32 v81, 0x7ffffffc, v80
  2c94: s_nop 0
L_2c98:
  2c98: v_readfirstlane_b32 s12, v76
  2c9c: v_cmpx_eq_u32_e32 s12, v76
  2ca0: s_load_dwordx4 s[12:15], s[10:11], s12
  2ca8: s_waitcnt lgkmcnt(0)
  2cac: s_nop 0
  2cb0: s_nop 0
  2cb4: s_nop 0
  2cb8: buffer_load_dword v82, v81, s[12:15], 0 offen
  2cc0: s_andn2_wrexec_b32 s17, s17
  2cc4: s_cbranch_execnz -12                                 ; -> L_2c98
  2cc8: s_mov_b32 exec_lo, s16
  2ccc: v_lshrrev_b32_e32 v77, 13, v77
  2cd0: v_lshrrev_b32_e32 v1, 1, v80
  2cd4: s_waitcnt vmcnt(0)
  2cd8: v_lshrrev_b32_e32 v2, 16, v82
  2cdc: v_and_b32_e32 v3, 0xffff, v82
  2ce4: s_mov_b32 s16, exec_lo
  2ce8: v_and_b32_e32 v77, 0xfe, v77
  2cf0: v_and_b32_e32 v1, 1, v1
  2cf4: s_mov_b32 s17, exec_lo
  2cf8: v_add_nc_u32_e32 v79, v79, v77
  2cfc: v_cmp_eq_u32_e32 vcc_lo, 1, v1
  2d00: v_and_b32_e32 v81, 0x7ffffffc, v79
  2d08: v_cndmask_b32_e32 v77, v3, v2, vcc_lo
  2d0c: s_nop 0
L_2d10:
  2d10: v_readfirstlane_b32 s12, v76
  2d14: v_cmpx_eq_u32_e32 s12, v76
  2d18: s_load_dwordx4 s[12:15], s[10:11], s12
  2d20: s_waitcnt lgkmcnt(0)
  2d24: s_nop 0
  2d28: s_nop 0
  2d2c: s_nop 0
  2d30: buffer_load_dword v80, v81, s[12:15], 0 offen
  2d38: s_andn2_wrexec_b32 s17, s17
  2d3c: s_cbranch_execnz -12                                 ; -> L_2d10
  2d40: s_mov_b32 exec_lo, s16
  2d44: v_lshlrev_b32_e32 v75, 5, v75
  2d48: v_lshrrev_b32_e32 v79, 1, v79
  2d4c: v_lshrrev_b32_e32 v74, 6, v74
  2d50: s_waitcnt vmcnt(0)
  2d54: v_lshrrev_b32_e32 v3, 16, v80
  2d58: v_readfirstlane_b32 s12, v75
  2d5c: v_and_b32_e32 v74, 1, v74
  2d60: s_load_dwordx4 s[12:15], s[10:11], s12
  2d68: s_waitcnt lgkmcnt(0)
  2d6c: s_nop 0
  2d70: s_nop 0
  2d74: buffer_load_dword v75, off, s[12:15], 0 offset:12
  2d7c: s_waitcnt vmcnt(0)
  2d80: v_lshrrev_b32_e32 v76, 3, v75
  2d84: v_lshrrev_b32_e32 v2, 7, v75
  2d88: v_readfirstlane_b32 s16, v76
  2d8c: v_readfirstlane_b32 s17, v2
  2d90: v_and_b32_e32 v76, 1, v79
  2d94: v_and_b32_e32 v79, 0xffff, v80
  2d9c: v_mov_b32_e32 v1, s16
  2da0: v_mov_b32_e32 v2, s17
  2da4: v_cmp_eq_u32_e32 vcc_lo, 1, v76
  2da8: v_cndmask_b32_e32 v76, v79, v3, vcc_lo
  2dac: v_cmp_eq_u32_e32 vcc_lo, 1, v74
  2db0: v_and_b32_e32 v74, 15, v75
  2db4: v_and_b32_e32 v75, 60, v1
  2db8: v_and_b32_e32 v79, 0x1fffffc, v2
  2dc0: v_cndmask_b32_e32 v1, v78, v76, vcc_lo
  2dc4: v_cndmask_b32_e32 v76, v76, v78, vcc_lo
  2dc8: v_readfirstlane_b32 s17, v75
  2dcc: v_readfirstlane_b32 s18, v79
  2dd0: v_cmp_eq_u32_e32 vcc_lo, 2, v74
  2dd4: v_mad_u32_u24 v74, v1, s17, s18
  2ddc: s_and_saveexec_b32 s16, vcc_lo
  2de0: s_cbranch_execz 5                                    ; -> L_2df8
  2de4: s_nop 0
  2de8: buffer_load_dwordx2 v[74:75], v74, s[12:15], 0 offen
  2df0: s_waitcnt vmcnt(0)
  2df4: s_nop 0
L_2df8:
  2df8: s_andn2_b32 exec_lo, s16, exec_lo
  2dfc: s_cbranch_execz 8                                    ; -> L_2e20
  2e00: tbuffer_load_format_xy v[74:75], v74, s[12:15], 0 format:[BUF_FMT_16_16_SNORM] offen
  2e08: buffer_load_dword v78, off, s[12:15], 0 offset:124
  2e10: s_waitcnt vmcnt(0)
  2e14: v_mul_f32_e32 v74, v78, v74
  2e18: v_mul_f32_e32 v75, v78, v75
  2e1c: s_nop 0
L_2e20:
  2e20: s_mov_b32 exec_lo, s16
  2e24: v_mad_u32_u24 v77, s17, v77, s18
  2e2c: s_and_saveexec_b32 s16, vcc_lo
  2e30: s_cbranch_execz 5                                    ; -> L_2e48
  2e34: s_nop 0
  2e38: buffer_load_dwordx2 v[77:78], v77, s[12:15], 0 offen
  2e40: s_waitcnt vmcnt(0)
  2e44: s_nop 0
L_2e48:
  2e48: s_andn2_b32 exec_lo, s16, exec_lo
  2e4c: s_cbranch_execz 8                                    ; -> L_2e70
  2e50: tbuffer_load_format_xy v[77:78], v77, s[12:15], 0 format:[BUF_FMT_16_16_SNORM] offen
  2e58: buffer_load_dword v79, off, s[12:15], 0 offset:124
  2e60: s_waitcnt vmcnt(0)
  2e64: v_mul_f32_e32 v77, v79, v77
  2e68: v_mul_f32_e32 v78, v79, v78
  2e6c: s_nop 0
L_2e70:
  2e70: s_mov_b32 exec_lo, s16
  2e74: v_mad_u32_u24 v76, s17, v76, s18
  2e7c: s_and_saveexec_b32 s16, vcc_lo
  2e80: s_cbranch_execz 3                                    ; -> L_2e90
  2e84: s_nop 0
  2e88: buffer_load_dwordx2 v[79:80], v76, s[12:15], 0 offen
L_2e90:
  2e90: s_andn2_b32 exec_lo, s16, exec_lo
  2e94: s_cbranch_execz 8                                    ; -> L_2eb8
  2e98: tbuffer_load_format_xy v[79:80], v76, s[12:15], 0 format:[BUF_FMT_16_16_SNORM] offen
  2ea0: buffer_load_dword v1, off, s[12:15], 0 offset:124
  2ea8: s_waitcnt vmcnt(0)
  2eac: v_mul_f32_e32 v79, v1, v79
  2eb0: v_mul_f32_e32 v80, v1, v80
  2eb4: s_nop 0
L_2eb8:
  2eb8: s_mov_b32 exec_lo, s16
  2ebc: buffer_load_dword v76, v68, s[36:39], 0 idxen offset:52
  2ec4: v_mul_f32_e32 v68, v20, v20
  2ec8: s_waitcnt vmcnt(1)
  2ecc: v_mul_f32_e32 v77, v62, v77
  2ed0: v_mul_f32_e32 v78, v62, v78
  2ed4: s_mov_b32 s20, exec_lo
  2ed8: s_mov_b32 s21, exec_lo
  2edc: v_mac_f32_e32 v68, v21, v21
  2ee0: v_mac_f32_e32 v77, v73, v74
  2ee4: v_mac_f32_e32 v78, v73, v75
  2ee8: v_add_f32_e32 v74, 0, v23
  2eec: v_mac_f32_e32 v68, v19, v19
  2ef0: v_mac_f32_e32 v77, v63, v79
  2ef4: v_mac_f32_e32 v78, v63, v80
  2ef8: v_sqrt_f32_e32 v68, v68
  2efc: v_mad_f32 v73, v68, 0, 0
  2f04: v_mad_f32 v68, v69, v77, v71
  2f0c: v_mad_f32 v69, v70, v78, v72
  2f14: v_mac_f32_e32 v73, v74, v54
  2f18: s_waitcnt vmcnt(0)
  2f1c: v_lshlrev_b32_e32 v70, 5, v76
L_2f20:
  2f20: v_readfirstlane_b32 s12, v70
  2f24: v_cmpx_eq_u32_e32 s12, v70
  2f28: s_load_dwordx8 s[12:19], s[10:11], s12
  2f30: s_waitcnt lgkmcnt(0)
  2f34: v_alignbit_b32 v71, s14, s13, 30
  2f3c: s_andn2_wrexec_b32 s21, s21
  2f40: s_cbranch_execnz -9                                  ; -> L_2f20
  2f44: s_nop 0
  2f48: s_mov_b32 exec_lo, s20
  2f4c: v_mov_b32_e32 v72, 1
  2f50: s_mov_b32 s20, exec_lo
  2f54: s_mov_b32 s21, exec_lo
  2f58: v_add_nc_u32_sdwa v71, v71, v72 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
L_2f60:
  2f60: v_readfirstlane_b32 s12, v70
  2f64: v_cmpx_eq_u32_e32 s12, v70
  2f68: s_load_dwordx8 s[12:19], s[10:11], s12
  2f70: s_waitcnt lgkmcnt(0)
  2f74: s_bfe_u32 s12, s14, 0x10000e
  2f7c: s_andn2_wrexec_b32 s21, s21
  2f80: s_cbranch_execnz -9                                  ; -> L_2f60
  2f84: s_nop 0
  2f88: s_mov_b32 exec_lo, s20
  2f8c: s_add_u32 s22, s12, 1
  2f90: s_mov_b32 s20, exec_lo
  2f94: s_mov_b32 s21, exec_lo
L_2f98:
  2f98: v_readfirstlane_b32 s12, v70
  2f9c: v_cmpx_eq_u32_e32 s12, v70
  2fa0: s_load_dwordx8 s[12:19], s[10:11], s12
  2fa8: s_waitcnt lgkmcnt(0)
  2fac: s_bfe_u32 s12, s15, 0x4000c
  2fb4: s_andn2_wrexec_b32 s21, s21
  2fb8: s_cbranch_execnz -9                                  ; -> L_2f98
  2fbc: s_nop 0
  2fc0: s_mov_b32 exec_lo, s20
  2fc4: v_lshrrev_b32_e64 v72, s12, s22
  2fcc: v_lshrrev_b32_e32 v71, s12, v71
  2fd0: s_mov_b32 s20, 0
  2fd4: s_mov_b32 s21, 0xc00000
  2fdc: s_mov_b32 s22, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2fe4: v_cvt_f32_i32_e32 v72, v72
  2fe8: v_cvt_f32_i32_e32 v71, v71
  2fec: s_mov_b32 s54, exec_lo
  2ff0: s_mov_b32 s55, exec_lo
  2ff4: v_min_f32_e32 v71, v71, v72
  2ff8: v_add_f32_e32 v72, v73, v73
  2ffc: v_log_f32_e32 v71, v71
  3000: v_log_f32_e32 v72, v72
  3004: v_add_f32_e32 v71, -1.0, v71
  3008: v_add_f32_e32 v71, 0xc0a00000, v71                   ; 0xc0a00000=-5f
  3010: v_add_f32_e32 v72, 0x40e00000, v72                   ; 0x40e00000=7f
  3018: v_max_f32_e32 v71, 0, v71
  301c: v_max_f32_e32 v72, 0, v72
  3020: v_min_f32_e32 v71, v72, v71
  3024: s_nop 0
L_3028:
  3028: v_readfirstlane_b32 s12, v70
  302c: v_cmpx_eq_u32_e32 s12, v70
  3030: s_load_dwordx8 s[12:19], s[10:11], s12
  3038: s_waitcnt lgkmcnt(0)
  303c: s_nop 0
  3040: s_nop 0
  3044: s_nop 0
  3048: image_sample_l v72, [v68,v69,v71], s[12:19], s[20:23] dmask:0x8 dim:SQ_RSRC_IMG_2D
  3054: s_andn2_wrexec_b32 s55, s55
  3058: s_cbranch_execnz -13                                 ; -> L_3028
  305c: s_nop 0
  3060: s_mov_b32 exec_lo, s54
  3064: s_waitcnt vmcnt(0)
  3068: v_cmp_ge_f32_e32 vcc_lo, v72, v65
  306c: v_cndmask_b32_e64 v69, 0, -1, vcc_lo
  3074: v_cmp_nge_f32_e32 vcc_lo, v72, v65
  3078: v_add_co_ci_u32_e32 v71, vcc_lo, 0, v30, vcc_lo
  307c: s_nop 0
L_3080:
  3080: s_mov_b32 exec_lo, s53
  3084: v_mov_b32_e32 v70, v25
  3088: v_mov_b32_e32 v65, v26
  308c: s_nop 0
L_3090:
  3090: s_andn2_b32 exec_lo, s51, exec_lo
  3094: s_cbranch_execz 60                                   ; -> L_3188
  3098: v_and_b32_e32 v69, 0x20000, v65
  30a0: v_mov_b32_e32 v70, v25
  30a4: s_mov_b32 s12, exec_lo
  30a8: v_lshl_or_b32 v65, v69, 14, v26
  30b0: v_cmpx_lt_f32_e32 v54, v25
  30b4: s_cbranch_execz 48                                   ; -> L_3178
  30b8: s_mov_b32 s13, exec_lo
  30bc: v_cmpx_eq_u32_e32 0, v69
  30c0: s_cbranch_execz 43                                   ; -> L_3170
  30c4: s_nop 0
  30c8: v_mov_b32_e32 v69, -1
  30cc: s_and_saveexec_b32 s14, s52
  30d0: s_cbranch_execz 27                                   ; -> L_3140
  30d4: s_nop 0
  30d8: v_or_b32_e32 v69, 60, v67
  30dc: v_mov_b32_e32 v70, v66
  30e0: v_and_b32_e32 v73, 7, v24
  30e4: v_lshrrev_b32_e32 v71, 3, v24
  30e8: v_mov_b32_e32 v72, 0
  30ec: global_load_dword v69, v[69:70], off
  30f4: v_lshl_add_u32 v74, v73, 2, 52
  30fc: v_cmp_gt_u32_e32 vcc_lo, 2, v73
  3100: v_mov_b32_e32 v70, 0
  3104: v_lshlrev_b64 v[71:72], 6, v[71:72]
  310c: v_cndmask_b32_e32 v73, 52, v74, vcc_lo
  3110: v_add_co_u32 v71, vcc_lo, v73, v71
  3118: v_add_co_ci_u32_e32 v72, vcc_lo, 0, v72, vcc_lo
  311c: s_waitcnt vmcnt(0)
  3120: v_lshlrev_b64 v[69:70], 8, v[69:70]
  3128: v_add_co_u32 v69, vcc_lo, v71, v69
  3130: v_add_co_ci_u32_e32 v70, vcc_lo, v72, v70, vcc_lo
  3134: global_load_dword v69, v[69:70], off
  313c: s_nop 0
L_3140:
  3140: s_mov_b32 exec_lo, s14
  3144: s_waitcnt vmcnt(0)
  3148: v_lshlrev_b32_e32 v69, 15, v69
  314c: v_and_or_b32 v65, v65, 0x80000000, v68               ; 0x80000000=-0f
  3158: v_and_b32_e32 v69, 0x7fff8000, v69
  3160: v_or3_b32 v65, v65, v69, 0x4000
  316c: s_nop 0
L_3170:
  3170: s_mov_b32 exec_lo, s13
  3174: v_mov_b32_e32 v70, v54
L_3178:
  3178: s_mov_b32 exec_lo, s12
  317c: v_mov_b32_e32 v69, 0
  3180: v_mov_b32_e32 v71, v30
  3184: s_nop 0
L_3188:
  3188: s_mov_b32 exec_lo, s51
  318c: s_nop 0
L_3190:
  3190: s_andn2_b32 exec_lo, s50, exec_lo
  3194: s_cbranch_execz 20                                   ; -> L_31e8
  3198: s_mov_b32 s12, exec_lo
  319c: v_cmpx_lt_f32_e32 v54, v38
  31a0: s_cbranch_execz 11                                   ; -> L_31d0
  31a4: s_nop 0
  31a8: v_or_b32_e32 v65, 48, v67
  31ac: v_mov_b32_e32 v38, v54
  31b0: s_nop 0
  31b4: global_load_dword v37, v[65:66], off
  31bc: s_waitcnt vmcnt(0)
  31c0: v_and_b32_e32 v37, 0x3ff, v37
  31c8: v_add_nc_u32_e32 v37, 1, v37
  31cc: s_nop 0
L_31d0:
  31d0: s_mov_b32 exec_lo, s12
  31d4: v_mov_b32_e32 v65, v26
  31d8: v_mov_b32_e32 v70, v25
  31dc: v_mov_b32_e32 v71, v30
  31e0: v_mov_b32_e32 v69, 0
  31e4: s_nop 0
L_31e8:
  31e8: s_mov_b32 exec_lo, s50
  31ec: v_mov_b32_e32 v30, v71
  31f0: v_mov_b32_e32 v25, v70
  31f4: v_mov_b32_e32 v26, v65
L_31f8:
  31f8: s_andn2_b32 exec_lo, s3, exec_lo
  31fc: s_cbranch_execz 14                                   ; -> L_3238
  3200: s_mov_b32 s12, exec_lo
  3204: v_cmpx_lt_f32_e32 v54, v28
  3208: s_cbranch_execz 9                                    ; -> L_3230
  320c: s_nop 0
  3210: v_or_b32_e32 v65, 48, v67
  3214: v_mov_b32_e32 v28, v54
  3218: s_nop 0
  321c: global_load_dword v36, v[65:66], off
  3224: s_waitcnt vmcnt(0)
  3228: v_and_b32_e32 v36, 0x3ff, v36
L_3230:
  3230: s_mov_b32 exec_lo, s12
  3234: v_mov_b32_e32 v69, 0
L_3238:
  3238: s_mov_b32 exec_lo, s3
  323c: v_cmp_eq_u32_e32 vcc_lo, -1, v69
  3240: v_cndmask_b32_e32 v63, v33, v63, vcc_lo
  3244: v_cndmask_b32_e32 v62, v32, v62, vcc_lo
  3248: v_cndmask_b32_e32 v65, v42, v29, vcc_lo
  324c: v_cndmask_b32_e32 v66, v40, v24, vcc_lo
  3250: v_cndmask_b32_e32 v64, v39, v64, vcc_lo
  3254: v_cndmask_b32_e32 v54, v31, v54, vcc_lo
L_3258:
  3258: s_mov_b32 exec_lo, s49
  325c: v_mov_b32_e32 v31, v54
  3260: v_mov_b32_e32 v39, v64
  3264: v_mov_b32_e32 v40, v66
  3268: v_mov_b32_e32 v42, v65
  326c: v_mov_b32_e32 v32, v62
  3270: v_mov_b32_e32 v33, v63
  3274: s_nop 0
L_3278:
  3278: s_mov_b32 exec_lo, s48
  327c: v_mov_b32_e32 v62, -1
  3280: v_and_b32_e32 v54, 14, v61
  3284: s_mov_b32 s7, exec_lo
  3288: v_mov_b32_e32 v63, v62
  328c: v_mov_b32_e32 v64, v62
  3290: v_cmpx_eq_u32_e32 4, v54
  3294: s_cbranch_execz 62                                   ; -> L_3390
  3298: s_waitcnt vmcnt(0)
  329c: v_and_or_b32 v54, v58, 4, 1
  32a4: v_and_or_b32 v61, v59, 4, 2
  32ac: v_lshlrev_b32_e32 v62, 29, v60
  32b0: v_lshlrev_b32_e32 v63, 29, v57
  32b4: s_mov_b32 s12, exec_lo
  32b8: v_lshl_or_b32 v54, v54, 29, v58
  32c0: v_lshl_or_b32 v58, v61, 29, v59
  32c8: v_or3_b32 v59, v60, v62, 0x60000000                  ; 0x60000000=f16(0,512)
  32d4: v_and_or_b32 v57, v63, 0x80000000, v57               ; 0x80000000=-0f
  32e0: v_min3_u32 v60, v54, v58, v59
  32e8: v_med3_u32 v63, v54, v58, v59
  32f0: v_max3_u32 v62, v54, v58, v59
  32f8: v_min_u32_e32 v54, v57, v60
  32fc: v_max_u32_e32 v64, v57, v60
  3300: v_cmpx_ne_u32_e32 v46, v56
  3304: s_cbranch_execz 28                                   ; -> L_3378
  3308: v_med3_u32 v58, v64, v63, v62
  3310: v_min3_u32 v57, v64, v63, v62
  3318: v_max3_u32 v61, v64, v63, v62
  3320: v_bfe_i32 v54, v54, 0, 29
  3328: v_mov_b32_e32 v62, -1
  332c: v_bfe_i32 v60, v58, 0, 29
  3334: v_bfe_i32 v59, v57, 0, 29
  333c: v_cmp_eq_u32_e64 s3, v60, v46
  3344: v_cmp_eq_u32_e32 vcc_lo, v59, v46
  3348: v_cndmask_b32_e64 v59, -1, v61, s3
  3350: v_cmp_eq_u32_e64 s3, v54, v46
  3358: v_cndmask_b32_e32 v46, v59, v58, vcc_lo
  335c: s_or_b32 vcc_lo, s3, vcc_lo
  3360: v_cndmask_b32_e64 v63, -1, v58, s3
  3368: v_cndmask_b32_e32 v64, -1, v61, vcc_lo
  336c: v_cndmask_b32_e64 v54, v46, v57, s3
  3374: s_nop 0
L_3378:
  3378: s_mov_b32 exec_lo, s12
  337c: v_bfe_i32 v57, v54, 0, 29
  3384: v_cmp_gt_i32_e32 vcc_lo, -1, v54
  3388: v_cndmask_b32_e32 v46, v56, v57, vcc_lo
  338c: v_mov_b32_e32 v56, v57
L_3390:
  3390: s_mov_b32 exec_lo, s7
  3394: v_mov_b32_e32 v54, 3
L_3398:
  3398: s_mov_b32 exec_lo, s47
  339c: s_mov_b32 s3, exec_lo
  33a0: v_cmpx_ne_u32_e32 3, v54
  33a4: s_nop 0
  33a8: s_andn2_b32 s46, s46, exec_lo
  33ac: s_cbranch_scc1 -1080                                 ; -> L_22d0
  33b0: s_mov_b32 exec_lo, s45
  33b4: v_cmp_le_f32_e32 vcc_lo, v28, v31
  33b8: v_and_b32_e32 v19, 4, v40
  33bc: v_mov_b32_e32 v27, 0
  33c0: v_mov_b32_e32 v24, 0
  33c4: v_mov_b32_e32 v30, -1.0
  33c8: v_cndmask_b32_e32 v20, 31, v36, vcc_lo
  33cc: v_cmp_gt_u32_e32 vcc_lo, 4, v19
  33d0: v_mov_b32_e32 v35, v27
  33d4: v_mov_b32_e32 v45, v27
  33d8: v_mov_b32_e32 v46, v27
  33dc: v_mov_b32_e32 v44, v27
  33e0: v_cndmask_b32_e64 v21, 2, 1, vcc_lo
  33e8: v_cmp_le_f32_e32 vcc_lo, 0x461c4000, v31             ; 0x461c4000=10000f
  33f0: v_mov_b32_e32 v34, v24
  33f4: v_mov_b32_e32 v29, v24
  33f8: v_cndmask_b32_e64 v36, 0, 1, vcc_lo
  3400: v_cmp_lt_f32_e32 vcc_lo, v25, v31
  3404: v_cndmask_b32_e32 v19, 0, v26, vcc_lo
  3408: v_cmp_ne_u32_e32 vcc_lo, 0, v40
  340c: v_mov_b32_e32 v26, -1
  3410: v_cndmask_b32_e32 v21, 0, v21, vcc_lo
  3414: v_cmp_eq_u32_e32 vcc_lo, -1, v41
  3418: v_mov_b32_e32 v25, v26
  341c: v_mov_b32_e32 v28, v26
  3420: v_cmp_ne_u32_e64 s3, 0, v21
  3428: v_mov_b32_e32 v21, v26
  342c: s_or_b32 s3, vcc_lo, s3
  3430: s_and_saveexec_b32 s7, s3
  3434: s_cbranch_execz 0x17a                                ; -> L_3a20
  3438: v_lshrrev_b32_e32 v21, 3, v42
  343c: v_mov_b32_e32 v22, 0
  3440: v_cmp_ne_u32_e64 s3, 0, v40
  3448: v_lshlrev_b64 v[34:35], 6, v[21:22]
  3450: v_add_co_u32 v22, vcc_lo, v34, s24
  3458: v_add_co_ci_u32_e32 v23, vcc_lo, s25, v35, vcc_lo
  345c: v_cmp_ne_u32_e32 vcc_lo, 0, v42
  3460: v_or_b32_e32 v24, 52, v22
  3464: v_mov_b32_e32 v25, v23
  3468: s_and_b32 s3, vcc_lo, s3
  346c: global_load_dword v21, v[24:25], off
  3474: v_mov_b32_e32 v24, 0
  3478: s_waitcnt vmcnt(0)
  347c: v_and_b32_e32 v21, 0xffffff, v21
  3484: s_and_saveexec_b32 s12, s3
  3488: s_cbranch_execz 20                                   ; -> L_34dc
  348c: v_or_b32_e32 v24, 60, v22
  3490: v_mov_b32_e32 v25, v23
  3494: v_lshrrev_b32_e32 v26, 3, v40
  3498: v_mov_b32_e32 v27, 0
  349c: global_load_dword v24, v[24:25], off
  34a4: v_mov_b32_e32 v25, 0
  34a8: v_lshlrev_b64 v[26:27], 6, v[26:27]
  34b0: s_waitcnt vmcnt(0)
  34b4: v_lshlrev_b64 v[24:25], 8, v[24:25]
  34bc: v_add_co_u32 v24, vcc_lo, v24, v26
  34c4: v_add_co_ci_u32_e32 v25, vcc_lo, v25, v27, vcc_lo
  34c8: v_or_b32_e32 v24, 48, v24
  34cc: global_load_dword v24, v[24:25], off
  34d4: s_waitcnt vmcnt(0)
  34d8: v_lshrrev_b32_e32 v24, 8, v24
L_34dc:
  34dc: s_mov_b32 exec_lo, s12
  34e0: v_cmp_eq_u32_e32 vcc_lo, -1, v41
  34e4: s_xor_b32 s12, s3, -1
  34e8: v_add_nc_u32_e32 v26, v24, v21
  34ec: v_cndmask_b32_e64 v21, 0, 0x3ff, vcc_lo
  34f8: s_or_b32 s12, vcc_lo, s12
  34fc: s_xor_b32 s12, s12, -1
  3500: s_and_saveexec_b32 s12, s12
  3504: s_cbranch_execz 20                                   ; -> L_3558
  3508: v_or_b32_e32 v24, 60, v22
  350c: v_mov_b32_e32 v25, v23
  3510: v_lshrrev_b32_e32 v27, 3, v40
  3514: v_mov_b32_e32 v28, 0
  3518: global_load_dword v24, v[24:25], off
  3520: v_mov_b32_e32 v25, 0
  3524: v_lshlrev_b64 v[27:28], 6, v[27:28]
  352c: s_waitcnt vmcnt(0)
  3530: v_lshlrev_b64 v[24:25], 8, v[24:25]
  3538: v_add_co_u32 v21, vcc_lo, v24, v27
  3540: v_add_co_ci_u32_e32 v25, vcc_lo, v25, v28, vcc_lo
  3544: v_or_b32_e32 v24, 48, v21
  3548: global_load_dword v21, v[24:25], off
  3550: s_waitcnt vmcnt(0)
  3554: v_lshrrev_b32_e32 v21, 8, v21
L_3558:
  3558: s_mov_b32 exec_lo, s12
  355c: v_mov_b32_e32 v25, 0
  3560: s_and_saveexec_b32 s14, s3
  3564: s_cbranch_execz 0xce                                 ; -> L_38a0
  3568: v_and_b32_e32 v29, 7, v40
  356c: v_mov_b32_e32 v25, 0
  3570: s_mov_b32 s15, exec_lo
  3574: v_cmpx_gt_u32_e32 4, v29
  3578: s_cbranch_execz 0xc9                                 ; -> L_38a0
  357c: v_or_b32_e32 v24, 60, v22
  3580: v_mov_b32_e32 v25, v23
  3584: v_lshrrev_b32_e32 v27, 3, v40
  3588: v_mov_b32_e32 v28, 0
  358c: v_lshlrev_b32_e32 v30, 3, v29
  3590: v_lshlrev_b32_e32 v29, 2, v29
  3594: global_load_dword v24, v[24:25], off
  359c: v_mov_b32_e32 v25, 0
  35a0: v_lshlrev_b64 v[27:28], 6, v[27:28]
  35a8: v_and_b32_e32 v30, 24, v30
  35ac: v_add_nc_u32_e32 v43, 16, v29
  35b0: s_mov_b32 s12, 0x43312210                            ; 0x43312210=177.1331f
  35b8: s_waitcnt vmcnt(0)
  35bc: v_lshlrev_b64 v[24:25], 8, v[24:25]
  35c4: v_add_co_u32 v42, vcc_lo, v24, v27
  35cc: v_or_b32_e32 v24, 60, v24
  35d0: v_add_co_ci_u32_e32 v28, vcc_lo, v25, v28, vcc_lo
  35d4: v_or_b32_e32 v27, 60, v42
  35d8: global_load_dword v25, v[24:25], off
  35e0: global_load_dword v27, v[27:28], off
  35e8: s_waitcnt vmcnt(0)
  35ec: v_lshrrev_b32_e32 v27, v30, v27
  35f0: v_and_b32_e32 v30, 28, v43
  35f4: v_lshrrev_b32_e64 v43, v29, 0x422
  3600: v_bfe_u32 v29, 0x43312210, v29, 3                    ; 0x43312210=177.1331f
  360c: v_lshlrev_b32_e32 v44, 1, v27
  3610: v_lshrrev_b32_e64 v30, v30, s12
  3618: v_lshlrev_b32_e32 v43, 8, v43
  361c: v_lshlrev_b32_e32 v45, 2, v27
  3620: v_and_b32_e32 v27, 12, v27
  3624: v_and_b32_e32 v44, 30, v44
  3628: v_lshlrev_b32_e32 v30, 4, v30
  362c: v_and_b32_e32 v43, 0x700, v43
  3634: v_lshrrev_b32_e64 v44, v44, 0x10218
  3640: v_and_b32_e32 v30, 0x70, v30
  3648: v_lshlrev_b32_e32 v44, 2, v44
  364c: v_or3_b32 v29, v43, v29, v30
  3654: v_and_b32_e32 v30, 12, v45
  3658: v_and_b32_e32 v43, 12, v44
  365c: v_bfe_u32 v27, v29, v27, 3
  3664: v_bfe_u32 v30, v29, v30, 3
  366c: v_bfe_u32 v29, v29, v43, 3
  3674: v_mul_u32_u24_e32 v24, 12, v27
  3678: v_mul_u32_u24_e32 v43, 12, v30
  367c: v_mul_u32_u24_e32 v27, 12, v29
  3680: v_add_co_u32 v29, vcc_lo, v43, v42
  3688: v_add_co_ci_u32_e32 v30, vcc_lo, 0, v28, vcc_lo
  368c: v_add_co_u32 v45, vcc_lo, v27, v42
  3694: v_add_co_ci_u32_e32 v46, vcc_lo, 0, v28, vcc_lo
  3698: v_add_co_u32 v47, vcc_lo, v24, v42
  36a0: v_add_co_ci_u32_e32 v48, vcc_lo, 0, v28, vcc_lo
  36a4: global_load_dwordx3 v[42:44], v[29:30], off
  36ac: global_load_dwordx3 v[27:29], v[45:46], off
  36b4: v_cmp_lt_u32_e32 vcc_lo, 0xffffff, v25
  36bc: global_load_dwordx3 v[45:47], v[47:48], off
  36c4: s_and_saveexec_b32 s12, vcc_lo
  36c8: s_cbranch_execz 30                                   ; -> L_3744
  36cc: v_mov_b32_e32 v24, 1.0
  36d0: s_mov_b32 s13, exec_lo
  36d4: v_mov_b32_e32 v30, v24
  36d8: v_mov_b32_e32 v48, v24
  36dc: v_cmpx_gt_i32_e32 0, v25
  36e0: v_and_b32_e32 v24, 0xffffff, v25
  36e8: v_sub_nc_u32_e32 v24, 0xfefefe, v24
  36f0: v_lshlrev_b32_e32 v30, 23, v24
  36f4: v_lshlrev_b32_e32 v49, 15, v24
  36f8: v_lshlrev_b32_e32 v24, 7, v24
  36fc: v_and_b32_e32 v48, 0x7f800000, v30
  3704: v_and_b32_e32 v30, 0x7f800000, v49
  370c: v_and_b32_e32 v24, 0x7f800000, v24
  3714: s_mov_b32 exec_lo, s13
  3718: s_waitcnt vmcnt(1)
  371c: v_mul_f32_e32 v27, v27, v48
  3720: v_mul_f32_e32 v28, v28, v30
  3724: v_mul_f32_e32 v29, v29, v24
  3728: v_mul_f32_e32 v42, v42, v48
  372c: v_mul_f32_e32 v43, v43, v30
  3730: v_mul_f32_e32 v44, v44, v24
  3734: s_waitcnt vmcnt(0)
  3738: v_mul_f32_e32 v45, v45, v48
  373c: v_mul_f32_e32 v46, v46, v30
  3740: v_mul_f32_e32 v47, v47, v24
L_3744:
  3744: s_mov_b32 exec_lo, s12
  3748: s_waitcnt vmcnt(1)
  374c: v_sub_f32_e32 v24, v43, v28
  3750: s_waitcnt vmcnt(0)
  3754: v_sub_f32_e32 v28, v46, v28
  3758: v_sub_f32_e32 v46, v45, v27
  375c: v_sub_f32_e32 v30, v42, v27
  3760: v_sub_f32_e32 v44, v44, v29
  3764: v_mul_f32_e32 v45, v24, v24
  3768: v_mul_f32_e32 v43, v28, v28
  376c: v_sub_f32_e32 v29, v47, v29
  3770: v_mac_f32_e32 v45, v30, v30
  3774: v_mac_f32_e32 v43, v46, v46
  3778: v_mac_f32_e32 v45, v44, v44
  377c: v_mac_f32_e32 v43, v29, v29
  3780: v_rsq_f32_e32 v47, v45
  3784: v_rsq_f32_e32 v43, v43
  3788: v_mul_f32_e32 v30, v30, v47
  378c: v_mul_f32_e32 v45, v44, v47
  3790: v_mul_f32_e32 v24, v24, v47
  3794: v_mul_f32_e32 v29, v29, v43
  3798: v_mul_f32_e32 v46, v46, v43
  379c: v_mul_f32_e32 v28, v28, v43
  37a0: v_mul_f32_e32 v43, v30, v29
  37a4: v_mul_f32_e32 v27, v24, v46
  37a8: v_mul_f32_e32 v42, v45, v28
  37ac: v_mad_f32 v43, v45, v46, -v43
  37b4: v_mad_f32 v30, v30, v28, -v27
  37bc: v_mad_f32 v24, v24, v29, -v42
  37c4: v_mul_f32_e32 v29, v43, v43
  37c8: v_mac_f32_e32 v29, v24, v24
  37cc: v_mac_f32_e32 v29, v30, v30
  37d0: v_rsq_f32_e32 v29, v29
  37d4: v_mul_f32_e32 v28, v29, v24
  37d8: v_mul_f32_e32 v27, v29, v43
  37dc: v_mul_f32_e32 v24, v29, v30
  37e0: s_and_saveexec_b32 s16, vcc_lo
  37e4: s_cbranch_execz 44                                   ; -> L_3898
  37e8: v_bfe_u32 v25, v25, 24, 6
  37f0: s_mov_b32 s17, exec_lo
  37f4: v_cmpx_ne_u32_e32 0, v25
  37f8: s_cbranch_execz 39                                   ; -> L_3898
  37fc: v_mul_u32_u24_e32 v25, 9, v25
  3800: s_getpc_b64 s[12:13]
  3804: s_add_u32 s12, s12, 0x2c54
  380c: s_addc_u32 s13, s13, 0
  3810: v_lshlrev_b32_e32 v25, 2, v25
  3814: v_add_co_u32 v29, s12, v25, s12
  381c: v_add_co_ci_u32_e64 v30, s12, 0, s13, s12
  3824: s_getpc_b64 s[12:13]
  3828: s_add_u32 s12, s12, 0x2c50
  3830: s_addc_u32 s13, s13, 0
  3834: v_add_co_u32 v50, s12, v25, s12
  383c: v_add_co_ci_u32_e64 v51, s12, 0, s13, s12
  3844: global_load_dwordx4 v[42:45], v[29:30], off
  384c: global_load_dwordx4 v[46:49], v[29:30], off offset:16
  3854: global_load_dword v25, v[50:51], off
  385c: s_waitcnt vmcnt(2)
  3860: v_mul_f32_e32 v29, v28, v44
  3864: v_mul_f32_e32 v30, v28, v43
  3868: v_mul_f32_e32 v42, v28, v42
  386c: s_waitcnt vmcnt(1)
  3870: v_mac_f32_e32 v29, v47, v27
  3874: v_mac_f32_e32 v30, v46, v27
  3878: v_mac_f32_e32 v42, v45, v27
  387c: s_waitcnt vmcnt(0)
  3880: v_mac_f32_e32 v29, v25, v24
  3884: v_mac_f32_e32 v30, v49, v24
  3888: v_mac_f32_e32 v42, v48, v24
  388c: v_mov_b32_e32 v24, v29
  3890: v_mov_b32_e32 v27, v30
  3894: v_mov_b32_e32 v28, v42
L_3898:
  3898: s_mov_b32 exec_lo, s16
  389c: v_mov_b32_e32 v25, -1
L_38a0:
  38a0: s_mov_b32 exec_lo, s14
  38a4: v_mov_b32_e32 v45, 0
  38a8: s_mov_b32 s12, exec_lo
  38ac: v_mov_b32_e32 v46, v45
  38b0: v_mov_b32_e32 v44, v45
  38b4: v_cmpx_eq_u32_e32 -1, v25
  38b8: s_cbranch_execz 29                                   ; -> L_3930
  38bc: v_or_b32_e32 v29, 16, v22
  38c0: v_mov_b32_e32 v30, v23
  38c4: v_or_b32_e32 v49, 32, v22
  38c8: v_mov_b32_e32 v50, v23
  38cc: global_load_dwordx4 v[42:45], v[22:23], off
  38d4: v_cmp_eq_u32_e32 vcc_lo, 0xfe, v39
  38dc: s_waitcnt vmcnt(0)
  38e0: global_load_dwordx4 v[45:48], v[29:30], off
  38e8: s_waitcnt vmcnt(0)
  38ec: global_load_dwordx4 v[48:51], v[49:50], off
  38f4: v_mul_f32_e32 v25, v28, v42
  38f8: v_mul_f32_e32 v29, v28, v45
  38fc: s_waitcnt vmcnt(0)
  3900: v_mul_f32_e32 v28, v28, v48
  3904: v_mac_f32_e32 v25, v43, v27
  3908: v_mac_f32_e32 v29, v46, v27
  390c: v_mac_f32_e32 v28, v49, v27
  3910: v_cndmask_b32_e64 v27, -1.0, 1.0, vcc_lo
  3918: v_mac_f32_e32 v25, v44, v24
  391c: v_mac_f32_e32 v29, v47, v24
  3920: v_mac_f32_e32 v28, v50, v24
  3924: v_mul_f32_e32 v44, v27, v25
  3928: v_mul_f32_e32 v46, v27, v29
  392c: v_mul_f32_e32 v45, v27, v28
L_3930:
  3930: s_mov_b32 exec_lo, s12
  3934: v_mov_b32_e32 v25, -1
  3938: v_mov_b32_e32 v24, 0
  393c: v_cmp_eq_u32_e32 vcc_lo, -1, v41
  3940: v_mov_b32_e32 v30, -1.0
  3944: v_mov_b32_e32 v28, v25
  3948: v_mov_b32_e32 v29, v24
  394c: s_xor_b32 s12, vcc_lo, -1
  3950: s_and_saveexec_b32 s12, s12
  3954: s_cbranch_execz 46                                   ; -> L_3a10
  3958: s_or_b32 s13, s24, 0x70
  3960: v_mov_b32_e32 v28, -1
  3964: v_add_co_u32 v24, vcc_lo, s13, v34
  396c: v_add_co_ci_u32_e32 v25, vcc_lo, s25, v35, vcc_lo
  3970: global_load_dword v24, v[24:25], off
  3978: s_waitcnt vmcnt(0)
  397c: v_and_b32_e32 v25, 0xffff, v24
  3984: s_and_saveexec_b32 s3, s3
  3988: s_cbranch_execz 25                                   ; -> L_39f0
  398c: s_nop 0
L_3990:
  3990: v_or_b32_e32 v22, 60, v22
  3994: v_and_b32_e32 v24, 7, v40
  3998: v_lshrrev_b32_e32 v27, 3, v40
  399c: v_mov_b32_e32 v28, 0
  39a0: global_load_dword v22, v[22:23], off
  39a8: v_lshl_add_u32 v29, v24, 2, 52
  39b0: v_cmp_gt_u32_e32 vcc_lo, 2, v24
  39b4: v_mov_b32_e32 v23, 0
  39b8: v_lshlrev_b64 v[27:28], 6, v[27:28]
  39c0: v_cndmask_b32_e32 v24, 52, v29, vcc_lo
  39c4: v_add_co_u32 v24, vcc_lo, v24, v27
  39cc: v_add_co_ci_u32_e32 v30, vcc_lo, 0, v28, vcc_lo
  39d0: s_waitcnt vmcnt(0)
  39d4: v_lshlrev_b64 v[22:23], 8, v[22:23]
  39dc: v_add_co_u32 v22, vcc_lo, v24, v22
  39e4: v_add_co_ci_u32_e32 v23, vcc_lo, v30, v23, vcc_lo
  39e8: global_load_dword v28, v[22:23], off
L_39f0:
  39f0: s_mov_b32 exec_lo, s3
  39f4: v_cmp_le_f32_e32 vcc_lo, v38, v31
  39f8: v_add_f32_e32 v30, 0, v31
  39fc: v_cndmask_b32_e32 v24, 0, v37, vcc_lo
  3a00: v_cmp_eq_u32_e32 vcc_lo, 0xfe, v39
  3a08: v_cndmask_b32_e64 v29, 0, 1, vcc_lo
L_3a10:
  3a10: s_mov_b32 exec_lo, s12
  3a14: v_mov_b32_e32 v35, v32
  3a18: v_mov_b32_e32 v27, v33
  3a1c: v_mov_b32_e32 v34, 1
L_3a20:
  3a20: s_mov_b32 exec_lo, s41
  3a24: s_load_dwordx4 s[40:43], s[4:5], 0x280
  3a2c: s_load_dwordx4 s[52:55], s[4:5], 0x320
  3a34: s_load_dwordx4 s[48:51], s[56:57], 0x180
  3a3c: s_load_dwordx4 s[44:47], s[56:57], 0x2a0
  3a44: v_cmp_ne_u32_e32 vcc_lo, 31, v20
  3a48: s_cmp_lg_u32 s6, 2
  3a4c: s_cselect_b32 s65, exec_lo, 0
  3a50: s_and_b32 s3, s65, vcc_lo
  3a54: s_and_saveexec_b32 s16, s3
  3a58: s_cbranch_execz 0x134                                ; -> L_3f2c
  3a5c: s_waitcnt lgkmcnt(0)
  3a60: buffer_load_dword v22, v20, s[40:43], 0 idxen
  3a68: s_buffer_load_dword s3, s[44:47], 0xc8
  3a70: v_rcp_f32_e32 v23, v9
  3a74: v_cmp_lg_f32_e32 vcc_lo, 0, v9
  3a78: s_mov_b32 s7, exec_lo
  3a7c: s_mov_b32 s18, 0
  3a80: v_cndmask_b32_e32 v23, 0, v23, vcc_lo
  3a84: s_waitcnt vmcnt(0)
  3a88: v_fma_mix_f32 v22, v22, 1.0, -v11 op_sel_hi:[1,0,0]
  3a90: s_waitcnt lgkmcnt(0)
  3a94: v_add_f32_e32 v22, s3, v22
  3a98: s_buffer_load_dwordx4 s[12:15], s[52:55], 0x634
  3aa0: s_buffer_load_dword s3, s[52:55], 0x690
  3aa8: v_mul_legacy_f32_e32 v22, v22, v23
  3aac: v_max_f32_e32 v22, 0x38d1b717, v22                   ; 0x38d1b717=0.0001f
  3ab4: v_fma_f32 v23, v22, v0, v8
  3abc: v_fma_f32 v31, v22, v7, v10
  3ac4: v_fma_f32 v32, v22, v9, v11
  3acc: s_waitcnt lgkmcnt(0)
  3ad0: v_fma_f32 v41, s15, v23, s12
  3ad8: v_fma_f32 v37, s3, v32, s14
  3ae0: v_fma_f32 v39, s15, v31, s13
  3ae8: s_mov_b32 s3, exec_lo
  3aec: s_branch 18                                          ; -> L_3b38
L_3af0:
  3af0: s_and_b32 exec_lo, s12, s7
  3af4: s_add_i32 s18, s18, 1
  3af8: s_lshl_b32 s12, s18, 4
  3afc: s_add_i32 s13, s12, 0x634
  3b04: s_add_i32 s17, s12, 0x690
  3b0c: s_buffer_load_dwordx4 s[12:15], s[52:55], s13
  3b14: s_buffer_load_dword s17, s[52:55], s17
  3b1c: s_waitcnt lgkmcnt(0)
  3b20: v_fma_f32 v41, s15, v23, s12
  3b28: v_fma_f32 v39, s15, v31, s13
  3b30: v_fma_f32 v37, s17, v32, s14
L_3b38:
  3b38: v_cmp_ge_f32_e64 s12, |v41|, 1.0
  3b40: s_mov_b32 null, 0
  3b44: v_cmp_ge_f32_e64 s13, |v39|, 1.0
  3b4c: v_cmp_ge_f32_e64 s14, |v37|, 1.0
  3b54: v_mov_b32_e32 v22, s18
  3b58: v_and_b32_e32 v33, 0x7fffffff, v41
  3b60: v_and_b32_e32 v38, 0x7fffffff, v39
  3b68: v_and_b32_e32 v40, 0x7fffffff, v37
  3b70: v_mov_b32_e32 v42, 0
  3b74: s_or_b32 s12, s12, s13
  3b78: s_or_b32 s12, s12, s14
  3b7c: s_and_saveexec_b32 s12, s12
  3b80: s_cbranch_execz 9                                    ; -> L_3ba8
  3b84: s_nop 0
  3b88: s_buffer_load_dword s13, s[52:55], 0x730
  3b90: s_waitcnt lgkmcnt(0)
  3b94: s_add_i32 s13, s13, -1
  3b98: s_cmp_gt_u32 s13, s18
  3b9c: s_cselect_b32 s13, -1, 0
  3ba0: v_mov_b32_e32 v42, s13
  3ba4: s_nop 0
L_3ba8:
  3ba8: s_mov_b32 exec_lo, s12
  3bac: v_cmp_eq_u32_e32 vcc_lo, -1, v42
  3bb0: s_xor_b32 s12, vcc_lo, -1
  3bb4: s_and_saveexec_b32 s12, s12
  3bb8: s_andn2_b32 s7, s7, exec_lo
  3bbc: s_cbranch_scc1 -52                                   ; -> L_3af0
  3bc0: s_mov_b32 exec_lo, s3
  3bc4: v_cmp_lt_f32_e32 vcc_lo, 1.0, v33
  3bc8: v_cmp_lt_f32_e64 s3, 1.0, v38
  3bd0: v_cmp_lt_f32_e64 s7, 1.0, v40
  3bd8: s_or_b32 s3, vcc_lo, s3
  3bdc: s_or_b32 s3, s3, s7
  3be0: s_xor_b32 s3, s3, -1
  3be4: s_and_saveexec_b32 s13, s3
  3be8: s_cbranch_execz 0xd0                                 ; -> L_3f2c
  3bec: s_buffer_load_dwordx2 s[14:15], s[52:55], 0x58c
  3bf4: v_fma_f32 v38, v37, 0.5, 0.5
  3bfc: v_fma_f32 v43, v41, 0.5, 0.5
  3c04: v_mov_b32_e32 v23, -1
  3c08: v_mov_b32_e32 v33, 0
  3c0c: s_mov_b32 s19, 0
  3c10: v_mov_b32_e32 v31, v23
  3c14: v_mov_b32_e32 v32, v23
  3c18: s_waitcnt lgkmcnt(0)
  3c1c: v_cvt_f32_u32_e32 v40, s15
  3c20: v_cvt_f32_u32_e32 v42, s14
  3c24: v_fma_f32 v37, v40, v38, -0.5
  3c2c: v_mul_legacy_f32_e32 v38, v40, v38
  3c30: v_fma_f32 v40, v39, 0.5, 0.5
  3c38: v_fma_f32 v41, v42, v43, -0.5
  3c40: v_cvt_i32_f32_e32 v37, v37
  3c44: v_fma_f32 v39, v42, v40, -0.5
  3c4c: v_mul_legacy_f32_e32 v40, v42, v40
  3c50: v_cvt_i32_f32_e32 v41, v41
  3c54: v_mul_legacy_f32_e32 v42, v42, v43
  3c58: v_cvt_i32_f32_e32 v39, v39
  3c5c: s_nop 0
L_3c60:
  3c60: s_lshr_b32 s3, s19, 2
  3c64: v_cmp_le_u32_e64 s7, s14, v39
  3c6c: v_add_nc_u32_e32 v43, s3, v41
  3c70: v_cmp_le_u32_e64 s3, s15, v37
  3c78: v_cmp_le_u32_e32 vcc_lo, s14, v43
  3c7c: s_or_b32 s17, vcc_lo, s7
  3c80: s_or_b32 s7, s3, s17
  3c84: s_xor_b32 s7, s7, -1
  3c88: s_and_saveexec_b32 s12, s7
  3c8c: s_cbranch_execz 30                                   ; -> L_3d08
  3c90: v_or3_b32 v47, v37, v43, v39
  3c98: s_mov_b32 s18, exec_lo
  3c9c: v_cmpx_lt_i32_e32 -1, v47
  3ca0: s_cbranch_execz 25                                   ; -> L_3d08
  3ca4: s_nop 0
  3ca8: v_cvt_f32_i32_e32 v47, v39
  3cac: v_sub_f32_e32 v48, 0.5, v40
  3cb0: v_cvt_f32_i32_e32 v49, v43
  3cb4: v_sub_f32_e32 v50, 0.5, v42
  3cb8: v_sub_f32_e32 v51, 0.5, v38
  3cbc: v_add_f32_e32 v47, v48, v47
  3cc0: v_cvt_f32_i32_e32 v48, v37
  3cc4: v_add_f32_e32 v49, v50, v49
  3cc8: v_mul_legacy_f32_e32 v47, v47, v47
  3ccc: v_add_f32_e32 v48, v51, v48
  3cd0: v_fmac_f32_e32 v47, v49, v49
  3cd4: v_fmac_f32_e32 v47, v48, v48
  3cd8: v_rsq_f32_e32 v47, v47
  3cdc: v_mul_legacy_f32_e64 v47, v47, v48 clamp
  3ce4: v_cmp_gt_f32_e64 s7, v47, v33
  3cec: v_max_f32_e32 v33, v47, v33
  3cf0: v_cndmask_b32_e64 v32, v32, v43, s7
  3cf8: v_cndmask_b32_e64 v31, v31, v39, s7
  3d00: v_cndmask_b32_e64 v23, v23, v37, s7
L_3d08:
  3d08: s_mov_b32 exec_lo, s12
  3d0c: v_add_nc_u32_e32 v47, 1, v37
  3d10: v_cmp_le_u32_e64 s12, s15, v47
  3d18: s_or_b32 s7, s12, s17
  3d1c: s_xor_b32 s7, s7, -1
  3d20: s_and_saveexec_b32 s17, s7
  3d24: s_cbranch_execz 30                                   ; -> L_3da0
  3d28: v_or3_b32 v48, v47, v43, v39
  3d30: s_mov_b32 s18, exec_lo
  3d34: v_cmpx_lt_i32_e32 -1, v48
  3d38: s_cbranch_execz 25                                   ; -> L_3da0
  3d3c: s_nop 0
  3d40: v_cvt_f32_i32_e32 v48, v39
  3d44: v_sub_f32_e32 v49, 0.5, v40
  3d48: v_cvt_f32_i32_e32 v50, v43
  3d4c: v_sub_f32_e32 v51, 0.5, v42
  3d50: v_sub_f32_e32 v52, 0.5, v38
  3d54: v_add_f32_e32 v48, v49, v48
  3d58: v_cvt_f32_i32_e32 v49, v47
  3d5c: v_add_f32_e32 v50, v51, v50
  3d60: v_mul_legacy_f32_e32 v48, v48, v48
  3d64: v_add_f32_e32 v49, v52, v49
  3d68: v_fmac_f32_e32 v48, v50, v50
  3d6c: v_fmac_f32_e32 v48, v49, v49
  3d70: v_rsq_f32_e32 v48, v48
  3d74: v_mul_legacy_f32_e64 v48, v48, v49 clamp
  3d7c: v_cmp_gt_f32_e64 s7, v48, v33
  3d84: v_max_f32_e32 v33, v48, v33
  3d88: v_cndmask_b32_e64 v32, v32, v43, s7
  3d90: v_cndmask_b32_e64 v31, v31, v39, s7
  3d98: v_cndmask_b32_e64 v23, v23, v47, s7
L_3da0:
  3da0: s_mov_b32 exec_lo, s17
  3da4: v_add_nc_u32_e32 v48, 1, v39
  3da8: s_add_i32 s17, s19, 1
  3dac: v_cmp_le_u32_e64 s7, s14, v48
  3db4: s_or_b32 s7, vcc_lo, s7
  3db8: s_or_b32 s3, s3, s7
  3dbc: s_xor_b32 s3, s3, -1
  3dc0: s_and_saveexec_b32 s3, s3
  3dc4: s_cbranch_execz 26                                   ; -> L_3e30
  3dc8: v_or3_b32 v49, v37, v43, v48
  3dd0: s_mov_b32 s18, exec_lo
  3dd4: v_cmpx_lt_i32_e32 -1, v49
  3dd8: s_cbranch_execz 21                                   ; -> L_3e30
  3ddc: s_nop 0
  3de0: v_cvt_f32_i32_e32 v49, v48
  3de4: v_sub_f32_e32 v50, 0.5, v40
  3de8: v_cvt_f32_i32_e32 v51, v43
  3dec: v_sub_f32_e32 v52, 0.5, v42
  3df0: v_sub_f32_e32 v53, 0.5, v38
  3df4: v_add_f32_e32 v49, v50, v49
  3df8: v_cvt_f32_i32_e32 v50, v37
  3dfc: v_add_f32_e32 v51, v52, v51
  3e00: v_mul_legacy_f32_e32 v49, v49, v49
  3e04: v_add_f32_e32 v50, v53, v50
  3e08: v_fmac_f32_e32 v49, v51, v51
  3e0c: v_fmac_f32_e32 v49, v50, v50
  3e10: v_rsq_f32_e32 v49, v49
  3e14: v_mul_legacy_f32_e64 v49, v49, v50 clamp
  3e1c: v_cmp_gt_f32_e32 vcc_lo, v49, v33
  3e20: v_max_f32_e32 v33, v49, v33
  3e24: v_cndmask_b32_e32 v32, v32, v43, vcc_lo
  3e28: v_cndmask_b32_e32 v31, v31, v48, vcc_lo
  3e2c: v_cndmask_b32_e32 v23, v23, v37, vcc_lo
L_3e30:
  3e30: s_mov_b32 exec_lo, s3
  3e34: s_or_b32 s7, s12, s7
  3e38: s_add_i32 s3, s17, 1
  3e3c: s_xor_b32 s7, s7, -1
  3e40: s_and_saveexec_b32 s7, s7
  3e44: s_cbranch_execz 26                                   ; -> L_3eb0
  3e48: v_or3_b32 v49, v47, v43, v48
  3e50: s_mov_b32 s12, exec_lo
  3e54: v_cmpx_lt_i32_e32 -1, v49
  3e58: s_cbranch_execz 21                                   ; -> L_3eb0
  3e5c: s_nop 0
  3e60: v_cvt_f32_i32_e32 v49, v48
  3e64: v_sub_f32_e32 v50, 0.5, v40
  3e68: v_cvt_f32_i32_e32 v51, v43
  3e6c: v_sub_f32_e32 v52, 0.5, v42
  3e70: v_sub_f32_e32 v53, 0.5, v38
  3e74: v_add_f32_e32 v49, v50, v49
  3e78: v_cvt_f32_i32_e32 v50, v47
  3e7c: v_add_f32_e32 v51, v52, v51
  3e80: v_mul_legacy_f32_e32 v49, v49, v49
  3e84: v_add_f32_e32 v50, v53, v50
  3e88: v_fmac_f32_e32 v49, v51, v51
  3e8c: v_fmac_f32_e32 v49, v50, v50
  3e90: v_rsq_f32_e32 v49, v49
  3e94: v_mul_legacy_f32_e64 v49, v49, v50 clamp
  3e9c: v_cmp_gt_f32_e32 vcc_lo, v49, v33
  3ea0: v_max_f32_e32 v33, v49, v33
  3ea4: v_cndmask_b32_e32 v32, v32, v43, vcc_lo
  3ea8: v_cndmask_b32_e32 v31, v31, v48, vcc_lo
  3eac: v_cndmask_b32_e32 v23, v23, v47, vcc_lo
L_3eb0:
  3eb0: s_mov_b32 exec_lo, s7
  3eb4: s_add_i32 s3, s3, 1
  3eb8: s_add_i32 s19, s3, 1
  3ebc: s_cmp_eq_u32 s19, 8
  3ec0: s_cbranch_scc0 -153                                  ; -> L_3c60
  3ec4: s_mov_b32 s3, exec_lo
  3ec8: v_cmpx_ne_u32_e32 -1, v32
  3ecc: s_cbranch_execz 23                                   ; -> L_3f2c
  3ed0: v_cvt_f32_u32_e32 v22, v22
  3ed4: v_mul_lo_u32 v32, s15, v32
  3edc: v_mul_lo_u32 v31, s15, v31
  3ee4: v_mov_b32_e32 v37, 64
  3ee8: v_mov_b32_e32 v38, 64
  3eec: v_cvt_u32_f32_e32 v22, v22
  3ef0: v_mov_b32_e32 v39, 64
  3ef4: v_mov_b32_e32 v40, 64
  3ef8: v_mul_lo_u32 v32, v32, s14
  3f00: v_mul_lo_u32 v22, s14, v22
  3f08: v_mul_lo_u32 v22, v22, s14
  3f10: v_mul_lo_u32 v22, v22, s15
  3f18: v_add_nc_u32_e32 v22, v23, v22
  3f1c: v_add3_u32 v22, v22, v31, v32
  3f24: buffer_store_format_xyzw v[37:40], v22, s[48:51], 0 idxen
L_3f2c:
  3f2c: s_mov_b32 exec_lo, s16
  3f30: v_cmp_eq_u32_e32 vcc_lo, 0, v34
  3f34: v_cmp_eq_u32_e64 s3, 0x3ff, v21
  3f40: s_or_b32 s3, vcc_lo, s3
  3f44: s_and_saveexec_b32 s64, s3
  3f48: s_cbranch_execz 12                                   ; -> L_3f7c
  3f4c: s_buffer_load_dword s3, s[28:31], 0x270
  3f54: v_mov_b32_e32 v18, -1.0
  3f58: v_mov_b32_e32 v22, 0
  3f5c: v_mov_b32_e32 v15, 0xffff
  3f64: v_mov_b32_e32 v16, 0
  3f68: v_mov_b32_e32 v17, v18
  3f6c: v_mov_b32_e32 v30, v18
  3f70: s_waitcnt lgkmcnt(0)
  3f74: v_mov_b32_e32 v14, s3
  3f78: s_waitcnt vmcnt(0)
L_3f7c:
  3f7c: s_andn2_b32 exec_lo, s64, exec_lo
  3f80: s_cbranch_execz 0x772                                ; -> L_5d4c
  3f84: s_buffer_load_dword s66, s[28:31], 0x180
  3f8c: s_waitcnt lgkmcnt(0)
  3f90: s_buffer_load_dwordx16 s[12:27], s[44:47], 0x160
  3f98: v_mov_b32_e32 v23, 0x3c6ef35f                        ; 0x3c6ef35f=0.01458439f
  3fa0: s_mov_b32 s7, 0xc083c5
  3fa8: v_mad_f32 v31, v0, v30, v8
  3fb0: s_bfe_u32 s7, s7, 0x180000
  3fb8: v_mad_f32 v32, v9, v30, v11
  3fc0: v_mad_u32_u24 v40, 0xc083c5, v18, v23
  3fcc: v_mad_u32_u24 v39, 0xc083c5, v17, v23
  3fd8: v_mad_f32 v23, v7, v30, v10
  3fe0: s_andn2_b32 vcc_lo, exec_lo, s61
  3fe4: s_and_b32 s3, s66, 8
  3fe8: s_waitcnt lgkmcnt(0)
  3fec: v_mul_f32_e32 v18, s15, v31
  3ff0: s_bfe_u32 s3, s3, 0x180000
  3ff8: v_mul_f32_e32 v37, s12, v31
  3ffc: s_mul_i32 s3, s3, s7
  4000: v_mul_f32_e32 v38, s13, v31
  4004: s_add_u32 s3, 0x3c6ef35f, s3                         ; 0x3c6ef35f=0.01458439f
  400c: v_mac_f32_e32 v18, s19, v23
  4010: v_mad_u32_u24 v17, v39, s3, v40
  4018: v_mac_f32_e32 v37, s16, v23
  401c: v_mac_f32_e32 v38, s17, v23
  4020: v_mul_f32_e32 v47, s14, v31
  4024: v_mac_f32_e32 v18, s23, v32
  4028: v_mad_u32_u24 v22, v17, s3, v39
  4030: v_lshrrev_b32_e32 v42, 12, v17
  4034: v_mac_f32_e32 v37, s20, v32
  4038: v_mac_f32_e32 v47, s18, v23
  403c: v_mac_f32_e32 v38, s21, v32
  4040: v_mad_u32_u24 v33, v17, v22, s3
  4048: v_lshrrev_b32_e32 v41, 12, v22
  404c: v_xor_b32_e32 v17, v42, v17
  4050: v_add_f32_e32 v42, s27, v18
  4054: v_mac_f32_e32 v47, s22, v32
  4058: v_lshrrev_b32_e32 v43, 12, v33
  405c: v_xor_b32_e32 v18, v41, v22
  4060: v_mov_b32_e32 v41, -1
  4064: v_add_f32_e32 v47, s26, v47
  4068: v_xor_b32_e32 v22, v43, v33
  406c: v_rcp_f32_e32 v43, v42
  4070: v_mul_legacy_f32_e32 v33, 0x3e800000, v9             ; 0x3e800000=0.25f
  4078: v_mad_u32_u24 v17, v18, v22, v17
  4080: v_add_f32_e32 v18, s25, v38
  4084: v_add_f32_e32 v22, s24, v37
  4088: v_mul_legacy_f32_e32 v37, 0x3e800000, v7             ; 0x3e800000=0.25f
  4090: v_mul_legacy_f32_e32 v38, 0x3e800000, v0             ; 0x3e800000=0.25f
  4098: v_and_b32_e32 v17, 0xffffff, v17
  40a0: v_mul_f32_e32 v18, v18, v43
  40a4: s_waitcnt vmcnt(0)
  40a8: v_mul_f32_e32 v48, v22, v43
  40ac: v_mul_f32_e32 v22, v47, v43
  40b0: v_cvt_f32_u32_e32 v49, v17
  40b4: v_mad_f32 v18, -v18, 0.5, 0.5
  40bc: v_mad_f32 v17, v48, 0.5, 0.5
  40c4: v_mul_f32_e32 v43, 0x33800000, v49                   ; 0x33800000=f16(0,0.23438)
  40cc: s_cbranch_vccnz 6                                    ; -> L_40e8
  40d0: s_buffer_load_dword s3, s[28:31], 0x2fc
  40d8: s_waitcnt lgkmcnt(0)
  40dc: v_cmp_gt_f32_e32 vcc_lo, s3, v43
  40e0: v_cndmask_b32_e64 v41, 0, -1, vcc_lo
L_40e8:
  40e8: v_cmp_eq_u32_e32 vcc_lo, -1, v41
  40ec: v_mov_b32_e32 v41, 0
  40f0: s_cmp_eq_u32 s9, 0
  40f4: v_cndmask_b32_e64 v47, 0, 1.0, vcc_lo
  40fc: s_cbranch_scc1 15                                    ; -> L_413c
  4100: v_max_f32_e64 v41, v17, v17 clamp
  4108: v_max_f32_e64 v48, v18, v18 clamp
  4110: v_cmp_lt_f32_e64 s7, 0, v22
  4118: v_cmp_eq_f32_e64 s3, v41, v17
  4120: v_cmp_eq_f32_e64 s9, v48, v18
  4128: s_and_b32 s3, s3, s9
  412c: s_and_b32 s3, s7, s3
  4130: s_and_b32 s3, vcc_lo, s3
  4134: v_cndmask_b32_e64 v41, 0, -1, s3
L_413c:
  413c: v_mov_b32_e32 v22, 0
  4140: s_mov_b32 s7, exec_lo
  4144: v_cmpx_eq_u32_e32 -1, v41
  4148: s_cbranch_execz 0x111                                ; -> L_4590
  414c: s_load_dwordx8 s[12:19], s[4:5], 0xbc0
  4154: s_movk_i32 s20, 0x92
  4158: s_mov_b32 s21, 0xc00000
  4160: s_brev_b32 s22, 40
  4164: s_mov_b32 s23, 0
  4168: s_waitcnt lgkmcnt(0)
  416c: image_gather4_lz v[48:51], v[17:18], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4174: v_nop
  4178: s_buffer_load_dwordx2 s[12:13], s[32:35], 8
  4180: s_waitcnt lgkmcnt(0)
  4184: v_add_f32_e64 v41, s13, 1.0
  418c: s_waitcnt vmcnt(0)
  4190: v_min3_f32 v22, v48, v49, v50
  4198: v_mul_f32_e32 v48, v7, v15
  419c: v_min_f32_e32 v22, v22, v51
  41a0: v_mac_f32_e32 v48, v0, v14
  41a4: v_sub_f32_e32 v22, v41, v22
  41a8: v_mac_f32_e32 v48, v9, v16
  41ac: v_rcp_f32_e32 v22, v22
  41b0: v_mul_f32_e32 v41, s12, v22
  41b4: v_mad_f32 v22, -s12, v22, v42
  41bc: v_mul_f32_e32 v42, 0x3dcccccd, v41                   ; 0x3dcccccd=0.1f
  41c4: v_cmp_lt_f32_e64 s3, |v22|, v42
  41cc: v_mul_f32_e32 v42, 0x3c23d70a, v43                   ; 0x3c23d70a=0.01f
  41d4: v_cndmask_b32_e64 v22, 0, 1.0, s3
  41dc: s_mov_b32 s3, exec_lo
  41e0: v_mul_f32_e32 v22, v47, v22
  41e4: v_cmpx_gt_f32_e32 v48, v42
  41e8: s_cbranch_execz 69                                   ; -> L_4300
  41ec: s_buffer_load_dwordx2 s[20:21], s[32:35], 68
  41f4: s_load_dwordx8 s[12:19], s[56:57], 0x120
  41fc: s_waitcnt lgkmcnt(0)
  4200: v_mul_f32_e32 v42, s20, v17
  4204: v_mul_f32_e32 v43, s21, v18
  4208: v_cvt_i32_f32_e32 v42, v42
  420c: v_cvt_i32_f32_e32 v43, v43
  4210: image_load v[47:49], v[42:43], s[12:19] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  4218: s_waitcnt vmcnt(0)
  421c: v_mul_f32_e32 v42, 0x437f0000, v47                   ; 0x437f0000=255f
  4224: v_mul_f32_e32 v43, 0x437f0000, v48                   ; 0x437f0000=255f
  422c: v_mul_f32_e32 v47, 0x437f0000, v49                   ; 0x437f0000=255f
  4234: v_cvt_u32_f32_e32 v42, v42
  4238: v_cvt_u32_f32_e32 v43, v43
  423c: v_cvt_u32_f32_e32 v47, v47
  4240: v_lshl_or_b32 v42, v43, 8, v42
  4248: v_lshl_or_b32 v43, v47, 16, v42
  4250: v_and_b32_e32 v42, 0xfff, v42
  4258: v_bfe_u32 v43, v43, 12, 12
  4260: v_cvt_f32_u32_e32 v42, v42
  4264: v_cvt_f32_u32_e32 v43, v43
  4268: v_mul_f32_e32 v42, 0x39800801, v42                   ; 0x39800801=0.0002442003f
  4270: v_mul_f32_e32 v43, 0x39800801, v43                   ; 0x39800801=0.0002442003f
  4278: v_mad_f32 v42, v42, 2.0, -1.0
  4280: v_mad_f32 v43, v43, 2.0, -1.0
  4288: v_sub_f32_e64 v47, 1.0, |v42|
  4290: v_cmp_le_f32_e32 vcc_lo, 0, v43
  4294: v_sub_f32_e64 v47, v47, |v43|
  429c: v_max_f32_e64 v48, -v47, -v47 clamp
  42a4: v_cndmask_b32_e64 v49, v48, -v48, vcc_lo
  42ac: v_cmp_le_f32_e32 vcc_lo, 0, v42
  42b0: v_add_f32_e32 v43, v43, v49
  42b4: v_cndmask_b32_e64 v48, v48, -v48, vcc_lo
  42bc: v_add_f32_e32 v42, v42, v48
  42c0: v_mul_f32_e32 v48, v43, v43
  42c4: v_mac_f32_e32 v48, v42, v42
  42c8: v_mac_f32_e32 v48, v47, v47
  42cc: v_rsq_f32_e32 v48, v48
  42d0: v_mul_f32_e32 v43, v43, v48
  42d4: v_mul_f32_e32 v42, v42, v48
  42d8: v_mul_f32_e32 v47, v47, v48
  42dc: v_mul_f32_e32 v43, v43, v7
  42e0: v_mad_f32 v42, v42, -v0, -v43
  42e8: v_mac_f32_e64 v42, v9, -v47
  42f0: v_cmp_lt_f32_e32 vcc_lo, 0, v42
  42f4: v_cndmask_b32_e64 v43, 0, 1.0, vcc_lo
  42fc: v_mul_f32_e32 v22, v22, v43
L_4300:
  4300: s_mov_b32 exec_lo, s3
  4304: s_and_b32 s3, s66, 7
  4308: s_mov_b32 s9, exec_lo
  430c: s_bfe_u32 s3, s3, 0x180000
  4314: s_mul_i32 s3, s3, 0xc083c5
  431c: s_add_u32 s3, 0x3c6ef35f, s3                         ; 0x3c6ef35f=0.01458439f
  4324: v_mad_u32_u24 v40, v39, s3, v40
  432c: v_mad_u32_u24 v39, v40, s3, v39
  4334: v_lshrrev_b32_e32 v47, 12, v40
  4338: v_mad_u32_u24 v42, v40, v39, s3
  4340: s_add_i32 s3, s6, 3
  4344: v_lshrrev_b32_e32 v43, 12, v39
  4348: s_lshl_b32 s3, s3, 4
  434c: v_xor_b32_e32 v40, v47, v40
  4350: v_lshrrev_b32_e32 v48, 12, v42
  4354: s_or_b32 s3, s3, 8
  4358: v_xor_b32_e32 v39, v43, v39
  435c: s_buffer_load_dword s3, s[28:31], s3
  4364: v_xor_b32_e32 v42, v48, v42
  4368: v_mad_u32_u24 v39, v39, v42, v40
  4370: v_mad_f32 v40, v17, 2.0, -1.0
  4378: v_mad_f32 v42, v18, 2.0, -1.0
  4380: v_and_b32_e32 v39, 0xffffff, v39
  4388: v_max_f32_e64 v40, |v40|, |v42|
  4390: v_cvt_f32_u32_e32 v39, v39
  4394: s_waitcnt lgkmcnt(0)
  4398: v_mad_f32 v43, s3, -2.0, 1.0
  43a0: v_mul_f32_e32 v39, 0xb3800000, v39                   ; 0xb3800000=f16(0,-0.23438)
  43a8: v_mac_f32_e32 v43, 0x3dcccccd, v39                   ; 0x3dcccccd=0.1f
  43b0: v_cmp_lt_f32_e32 vcc_lo, v40, v43
  43b4: v_cndmask_b32_e64 v39, 0, 1.0, vcc_lo
  43bc: v_mul_f32_e32 v39, v22, v39
  43c0: v_mov_b32_e32 v22, 0
  43c4: v_cmpx_lt_f32_e32 0, v39
  43c8: s_cbranch_execz 0x71                                 ; -> L_4590
  43cc: v_mov_b32_e32 v22, 1
  43d0: s_andn2_b32 vcc_lo, exec_lo, s61
  43d4: s_cbranch_vccnz 96                                   ; -> L_4558
  43d8: s_buffer_load_dword s3, s[28:31], 0x2a8
  43e0: v_mov_b32_e32 v22, 1
  43e4: s_waitcnt lgkmcnt(0)
  43e8: s_cmp_lg_u32 s3, 0
  43ec: s_cbranch_scc1 90                                    ; -> L_4558
  43f0: s_load_dwordx8 s[12:19], s[4:5], 0x840
  43f8: s_movk_i32 s20, 0x92
  43fc: s_mov_b32 s21, 0xc00000
  4404: s_brev_b32 s22, 40
  4408: s_mov_b32 s23, 0
  440c: s_waitcnt lgkmcnt(0)
  4410: image_sample_lz v[39:40], v[17:18], s[12:19], s[20:23] dmask:0x3 dim:SQ_RSRC_IMG_2D
  4418: v_nop
  441c: s_buffer_load_dwordx2 s[12:13], s[32:35], 76
  4424: s_waitcnt vmcnt(0), lgkmcnt(0)
  4428: v_mad_f32 v22, s12, v39, v17
  4430: v_mad_f32 v39, s13, v40, v18
  4438: v_max_f32_e64 v40, v22, v22 clamp
  4440: v_max_f32_e64 v42, v39, v39 clamp
  4448: v_cmp_eq_f32_e32 vcc_lo, v40, v22
  444c: v_cmp_eq_f32_e64 s3, v42, v39
  4454: v_mov_b32_e32 v40, 0
  4458: s_and_b32 s3, vcc_lo, s3
  445c: s_and_saveexec_b32 s3, s3
  4460: s_cbranch_execz 57                                   ; -> L_4548
  4464: s_load_dwordx8 s[12:19], s[56:57], 0x100
  446c: s_movk_i32 s20, 0x92
  4470: s_mov_b32 s21, 0xc00000
  4478: s_brev_b32 s22, 40
  447c: s_mov_b32 s23, 0
  4480: s_waitcnt lgkmcnt(0)
  4484: image_gather4_lz v[47:50], [v22,v39], s[12:19], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  4490: v_nop
  4494: s_buffer_load_dword s12, s[28:31], 0x304
  449c: s_waitcnt vmcnt(0), lgkmcnt(0)
  44a0: v_add_f32_e64 v22, |v47|, s12
  44a8: v_add_f32_e64 v39, |v48|, s12
  44b0: v_add_f32_e64 v40, |v49|, s12
  44b8: v_add_f32_e64 v42, |v50|, s12
  44c0: v_max_f32_e32 v43, 0x3727c5ac, v22                   ; 0x3727c5ac=1e-05f
  44c8: v_max_f32_e32 v47, 0x3727c5ac, v39                   ; 0x3727c5ac=1e-05f
  44d0: v_max_f32_e32 v48, 0x3727c5ac, v40                   ; 0x3727c5ac=1e-05f
  44d8: v_max_f32_e32 v49, 0x3727c5ac, v42                   ; 0x3727c5ac=1e-05f
  44e0: v_sub_f32_e32 v22, v22, v41
  44e4: v_rcp_f32_e32 v43, v43
  44e8: v_sub_f32_e32 v39, v39, v41
  44ec: v_sub_f32_e32 v40, v40, v41
  44f0: v_sub_f32_e32 v42, v42, v41
  44f4: v_rcp_f32_e32 v47, v47
  44f8: v_rcp_f32_e32 v48, v48
  44fc: v_mul_f32_e64 v22, |v22|, v43
  4504: v_rcp_f32_e32 v49, v49
  4508: v_mul_f32_e64 v39, |v39|, v47
  4510: v_mul_f32_e64 v40, |v40|, v48
  4518: v_mul_f32_e64 v41, |v42|, v49
  4520: v_min3_f32 v22, v22, v39, v40
  4528: v_min_f32_e32 v22, v22, v41
  452c: v_cmp_lt_f32_e32 vcc_lo, 0x3e000000, v22             ; 0x3e000000=0.125f
  4534: v_cndmask_b32_e64 v22, 0, 1.0, vcc_lo
  453c: v_cmp_gt_f32_e32 vcc_lo, 0.5, v22
  4540: v_cndmask_b32_e64 v40, 0, -1, vcc_lo
L_4548:
  4548: s_mov_b32 exec_lo, s3
  454c: v_cmp_eq_u32_e32 vcc_lo, -1, v40
  4550: v_cndmask_b32_e64 v22, 0, 1, vcc_lo
L_4558:
  4558: v_mov_b32_e32 v39, 0
  455c: s_mov_b32 s3, exec_lo
  4560: v_cmpx_ne_u32_e32 0, v22
  4564: v_mul_f32_e32 v15, v46, v15
  4568: v_mac_f32_e32 v15, v44, v14
  456c: v_mac_f32_e32 v15, v45, v16
  4570: v_cmp_le_f32_e32 vcc_lo, 0x3dcccccd, v15             ; 0x3dcccccd=0.1f
  4578: v_cndmask_b32_e64 v39, 0, -1, vcc_lo
  4580: s_mov_b32 exec_lo, s3
  4584: v_cmp_eq_u32_e32 vcc_lo, -1, v39
  4588: v_cndmask_b32_e64 v22, 0, 1, vcc_lo
L_4590:
  4590: s_mov_b32 exec_lo, s7
  4594: v_mov_b32_e32 v14, 0xffff
  459c: v_mov_b32_e32 v16, 0
  45a0: s_mov_b32 s7, exec_lo
  45a4: v_mov_b32_e32 v15, v14
  45a8: v_cmpx_eq_u32_e32 0, v22
  45ac: s_cbranch_execz 0x3dd                                ; -> L_5524
  45b0: v_and_b32_e32 v16, 0x3fff, v26
  45b8: v_mov_b32_e32 v15, 0xffff
  45c0: v_mov_b32_e32 v14, 0xffff
  45c8: s_mov_b32 s3, exec_lo
  45cc: buffer_load_dword v36, v16, s[36:39], 0 idxen
  45d4: s_waitcnt vmcnt(0)
  45d8: v_cmpx_gt_u32_e32 0xffc00000, v36
  45e0: s_cbranch_execz 78                                   ; -> L_471c
  45e4: s_nop 0
  45e8: s_nop 0
  45ec: s_nop 0
  45f0: buffer_load_dword v14, v16, s[36:39], 0 idxen offset:4
  45f8: v_mov_b32_e32 v15, 0xffff
  4600: s_cmp_eq_u32 s8, 0
  4604: s_cbranch_scc1 24                                    ; -> L_4668
  4608: s_and_saveexec_b32 s2, s2
  460c: s_cbranch_execz 16                                   ; -> L_4650
  4610: s_buffer_load_dword s8, s[28:31], 0x2c0
  4618: s_and_b32 s6, s6, 31
  461c: v_mov_b32_e32 v15, 0xffff
  4624: s_lshl_b32 s6, 1, s6
  4628: s_waitcnt lgkmcnt(0)
  462c: s_and_b32 s6, s8, s6
  4630: s_cmp_lg_u32 s6, 0
  4634: s_cbranch_scc0 3                                     ; -> L_4644
  4638: v_mov_b32_e32 v39, v16
  463c: v_mov_b32_e32 v16, v15
  4640: s_branch 3                                           ; -> L_4650
L_4644:
  4644: v_mov_b32_e32 v39, 0xffff
  464c: s_nop 0
L_4650:
  4650: s_andn2_b32 exec_lo, s2, exec_lo
  4654: v_mov_b32_e32 v39, 0xffff
  465c: s_mov_b32 exec_lo, s2
  4660: v_mov_b32_e32 v15, v16
  4664: v_mov_b32_e32 v16, v39
L_4668:
  4668: s_waitcnt vmcnt(0)
  466c: v_and_or_b32 v13, v14, 0x200, v13
  4678: v_and_b32_e32 v14, 0x110, v14
  4680: v_cmp_ne_u32_e32 vcc_lo, 0, v13
  4684: v_cmp_eq_u32_e64 s2, 0, v14
  468c: s_and_b32 s2, s2, vcc_lo
  4690: s_and_saveexec_b32 s2, s2
  4694: s_cbranch_execz 31                                   ; -> L_4714
  4698: s_load_dwordx4 s[12:15], s[56:57], 0xa0
  46a0: v_and_b32_e32 v13, 0x7fff, v25
  46a8: v_and_b32_e32 v14, 1, v36
  46ac: s_mov_b32 s6, exec_lo
  46b0: s_waitcnt lgkmcnt(0)
  46b4: buffer_load_dword v13, v13, s[12:15], 0 idxen offset:48
  46bc: s_waitcnt vmcnt(0)
  46c0: v_and_or_b32 v14, v13, 2.0, v14
  46c8: v_cmpx_ne_u32_e32 0, v14
  46cc: s_cbranch_execz 17                                   ; -> L_4714
  46d0: s_load_dwordx4 s[16:19], s[4:5], 32
  46d8: v_bfe_u32 v13, v13, 10, 13
  46e0: s_buffer_load_dword s8, s[28:31], 0x308
  46e8: s_load_dwordx4 s[12:15], s[56:57], 0x1a0
  46f0: s_waitcnt lgkmcnt(0)
  46f4: buffer_load_dword v14, v13, s[16:19], 0 idxen offset:24
  46fc: v_mov_b32_e32 v36, s8
  4700: s_waitcnt vmcnt(0)
  4704: buffer_store_dword v14, v13, s[12:15], 0 idxen
  470c: buffer_store_dword v36, v13, s[12:15], 0 idxen offset:4
L_4714:
  4714: s_mov_b32 exec_lo, s2
  4718: v_mov_b32_e32 v14, v16
L_471c:
  471c: s_mov_b32 exec_lo, s3
  4720: s_buffer_load_dwordx4 s[12:15], s[52:55], 0x634
  4728: s_buffer_load_dword s2, s[52:55], 0x690
  4730: v_sub_f32_e32 v16, v31, v38
  4734: v_sub_f32_e32 v23, v23, v37
  4738: v_sub_f32_e32 v31, v32, v33
  473c: s_mov_b32 s3, exec_lo
  4740: s_mov_b32 s16, 0
  4744: s_waitcnt lgkmcnt(0)
  4748: v_fma_f32 v39, s15, v16, s12
  4750: v_fma_f32 v33, s2, v31, s14
  4758: v_fma_f32 v37, s15, v23, s13
  4760: s_mov_b32 s2, exec_lo
  4764: s_branch 18                                          ; -> L_47b0
L_4768:
  4768: s_and_b32 exec_lo, s6, s3
  476c: s_add_i32 s16, s16, 1
  4770: s_lshl_b32 s6, s16, 4
  4774: s_add_i32 s8, s6, 0x634
  477c: s_add_i32 s78, s6, 0x690
  4784: s_buffer_load_dwordx4 s[12:15], s[52:55], s8
  478c: s_buffer_load_dword s6, s[52:55], s78
  4794: s_waitcnt lgkmcnt(0)
  4798: v_fma_f32 v39, s15, v16, s12
  47a0: v_fma_f32 v37, s15, v23, s13
  47a8: v_fma_f32 v33, s6, v31, s14
L_47b0:
  47b0: v_cmp_ge_f32_e64 s6, |v39|, 1.0
  47b8: s_mov_b32 null, 0
  47bc: v_cmp_ge_f32_e64 s8, |v37|, 1.0
  47c4: v_cmp_ge_f32_e64 s9, |v33|, 1.0
  47cc: v_mov_b32_e32 v13, s16
  47d0: v_and_b32_e32 v32, 0x7fffffff, v39
  47d8: v_and_b32_e32 v36, 0x7fffffff, v37
  47e0: v_and_b32_e32 v38, 0x7fffffff, v33
  47e8: v_mov_b32_e32 v40, 0
  47ec: s_or_b32 s6, s6, s8
  47f0: s_or_b32 s6, s6, s9
  47f4: s_and_saveexec_b32 s6, s6
  47f8: s_cbranch_execz 9                                    ; -> L_4820
  47fc: s_nop 0
  4800: s_buffer_load_dword s8, s[52:55], 0x730
  4808: s_waitcnt lgkmcnt(0)
  480c: s_add_i32 s8, s8, -1
  4810: s_cmp_gt_u32 s8, s16
  4814: s_cselect_b32 s8, -1, 0
  4818: v_mov_b32_e32 v40, s8
  481c: s_nop 0
L_4820:
  4820: s_mov_b32 exec_lo, s6
  4824: v_cmp_eq_u32_e32 vcc_lo, -1, v40
  4828: s_xor_b32 s6, vcc_lo, -1
  482c: s_and_saveexec_b32 s6, s6
  4830: s_andn2_b32 s3, s3, exec_lo
  4834: s_cbranch_scc1 -52                                   ; -> L_4768
  4838: s_mov_b32 exec_lo, s2
  483c: v_cmp_lt_f32_e32 vcc_lo, 1.0, v32
  4840: v_cmp_lt_f32_e64 s2, 1.0, v36
  4848: v_cmp_lt_f32_e64 s3, 1.0, v38
  4850: s_or_b32 s2, vcc_lo, s2
  4854: s_or_b32 s2, s2, s3
  4858: s_xor_b32 s2, s2, -1
  485c: s_and_saveexec_b32 s12, s2
  4860: s_cbranch_execz 0xf0                                 ; -> L_4c24
  4864: s_buffer_load_dwordx2 s[8:9], s[52:55], 0x58c
  486c: v_fma_f32 v36, v33, 0.5, 0.5
  4874: v_fma_f32 v41, v39, 0.5, 0.5
  487c: v_mov_b32_e32 v16, -1
  4880: v_mov_b32_e32 v32, 0
  4884: s_mov_b32 s15, 0
  4888: v_mov_b32_e32 v23, v16
  488c: v_mov_b32_e32 v31, v16
  4890: s_waitcnt lgkmcnt(0)
  4894: v_cvt_f32_u32_e32 v38, s9
  4898: v_cvt_f32_u32_e32 v40, s8
  489c: v_fma_f32 v33, v38, v36, -0.5
  48a4: v_mul_legacy_f32_e32 v36, v38, v36
  48a8: v_fma_f32 v38, v37, 0.5, 0.5
  48b0: v_fma_f32 v39, v40, v41, -0.5
  48b8: v_cvt_i32_f32_e32 v33, v33
  48bc: v_fma_f32 v37, v40, v38, -0.5
  48c4: v_mul_legacy_f32_e32 v38, v40, v38
  48c8: v_cvt_i32_f32_e32 v39, v39
  48cc: v_mul_legacy_f32_e32 v40, v40, v41
  48d0: v_cvt_i32_f32_e32 v37, v37
  48d4: s_nop 0
L_48d8:
  48d8: s_lshr_b32 s2, s15, 2
  48dc: v_cmp_le_u32_e64 s3, s8, v37
  48e4: v_add_nc_u32_e32 v41, s2, v39
  48e8: v_cmp_le_u32_e64 s2, s9, v33
  48f0: v_cmp_le_u32_e32 vcc_lo, s8, v41
  48f4: s_or_b32 s6, vcc_lo, s3
  48f8: s_or_b32 s3, s2, s6
  48fc: s_xor_b32 s3, s3, -1
  4900: s_and_saveexec_b32 s13, s3
  4904: s_cbranch_execz 38                                   ; -> L_49a0
  4908: v_or3_b32 v42, v33, v41, v37
  4910: s_mov_b32 s14, exec_lo
  4914: v_cmpx_lt_i32_e32 -1, v42
  4918: s_cbranch_execz 33                                   ; -> L_49a0
  491c: s_nop 0
  4920: v_cvt_f32_i32_e32 v42, v37
  4924: v_sub_f32_e32 v43, 0.5, v38
  4928: v_cvt_f32_i32_e32 v44, v41
  492c: v_sub_f32_e32 v45, 0.5, v40
  4930: v_sub_f32_e32 v46, 0.5, v36
  4934: v_add_f32_e32 v42, v43, v42
  4938: v_cvt_f32_i32_e32 v43, v33
  493c: v_add_f32_e32 v44, v45, v44
  4940: v_mul_legacy_f32_e32 v45, v42, v42
  4944: v_add_f32_e32 v43, v46, v43
  4948: v_fmac_f32_e32 v45, v44, v44
  494c: v_fmac_f32_e32 v45, v43, v43
  4950: v_rsq_f32_e32 v45, v45
  4954: v_mul_legacy_f32_e32 v42, v45, v42
  4958: v_mul_legacy_f32_e32 v47, v45, v44
  495c: v_mul_legacy_f32_e32 v43, v45, v43
  4960: v_mul_legacy_f32_e64 v42, -v7, v42
  4968: v_fmac_f32_e64 v42, -v0, v47
  4970: v_fmac_f32_e64 v42, v43, -v9 clamp
  4978: v_cmp_gt_f32_e64 s3, v42, v32
  4980: v_max_f32_e32 v32, v42, v32
  4984: v_cndmask_b32_e64 v31, v31, v41, s3
  498c: v_cndmask_b32_e64 v23, v23, v37, s3
  4994: v_cndmask_b32_e64 v16, v16, v33, s3
  499c: s_nop 0
L_49a0:
  49a0: s_mov_b32 exec_lo, s13
  49a4: v_add_nc_u32_e32 v42, 1, v33
  49a8: v_cmp_le_u32_e64 s3, s9, v42
  49b0: s_or_b32 s6, s3, s6
  49b4: s_xor_b32 s6, s6, -1
  49b8: s_and_saveexec_b32 s13, s6
  49bc: s_cbranch_execz 38                                   ; -> L_4a58
  49c0: v_or3_b32 v43, v42, v41, v37
  49c8: s_mov_b32 s14, exec_lo
  49cc: v_cmpx_lt_i32_e32 -1, v43
  49d0: s_cbranch_execz 33                                   ; -> L_4a58
  49d4: s_nop 0
  49d8: v_cvt_f32_i32_e32 v43, v37
  49dc: v_sub_f32_e32 v44, 0.5, v38
  49e0: v_cvt_f32_i32_e32 v45, v41
  49e4: v_sub_f32_e32 v46, 0.5, v40
  49e8: v_sub_f32_e32 v47, 0.5, v36
  49ec: v_add_f32_e32 v43, v44, v43
  49f0: v_cvt_f32_i32_e32 v44, v42
  49f4: v_add_f32_e32 v45, v46, v45
  49f8: v_mul_legacy_f32_e32 v46, v43, v43
  49fc: v_add_f32_e32 v44, v47, v44
  4a00: v_fmac_f32_e32 v46, v45, v45
  4a04: v_fmac_f32_e32 v46, v44, v44
  4a08: v_rsq_f32_e32 v46, v46
  4a0c: v_mul_legacy_f32_e32 v43, v46, v43
  4a10: v_mul_legacy_f32_e32 v45, v46, v45
  4a14: v_mul_legacy_f32_e32 v44, v46, v44
  4a18: v_mul_legacy_f32_e64 v43, -v7, v43
  4a20: v_fmac_f32_e64 v43, -v0, v45
  4a28: v_fmac_f32_e64 v43, v44, -v9 clamp
  4a30: v_cmp_gt_f32_e64 s6, v43, v32
  4a38: v_max_f32_e32 v32, v43, v32
  4a3c: v_cndmask_b32_e64 v31, v31, v41, s6
  4a44: v_cndmask_b32_e64 v23, v23, v37, s6
  4a4c: v_cndmask_b32_e64 v16, v16, v42, s6
  4a54: s_nop 0
L_4a58:
  4a58: s_mov_b32 exec_lo, s13
  4a5c: v_add_nc_u32_e32 v43, 1, v37
  4a60: s_add_i32 s13, s15, 1
  4a64: v_cmp_le_u32_e64 s6, s8, v43
  4a6c: s_or_b32 s6, vcc_lo, s6
  4a70: s_or_b32 s2, s2, s6
  4a74: s_xor_b32 s2, s2, -1
  4a78: s_and_saveexec_b32 s2, s2
  4a7c: s_cbranch_execz 34                                   ; -> L_4b08
  4a80: v_or3_b32 v44, v33, v41, v43
  4a88: s_mov_b32 s14, exec_lo
  4a8c: v_cmpx_lt_i32_e32 -1, v44
  4a90: s_cbranch_execz 29                                   ; -> L_4b08
  4a94: s_nop 0
  4a98: v_cvt_f32_i32_e32 v44, v43
  4a9c: v_sub_f32_e32 v45, 0.5, v38
  4aa0: v_cvt_f32_i32_e32 v46, v41
  4aa4: v_sub_f32_e32 v47, 0.5, v40
  4aa8: v_sub_f32_e32 v48, 0.5, v36
  4aac: v_add_f32_e32 v44, v45, v44
  4ab0: v_cvt_f32_i32_e32 v45, v33
  4ab4: v_add_f32_e32 v46, v47, v46
  4ab8: v_mul_legacy_f32_e32 v47, v44, v44
  4abc: v_add_f32_e32 v45, v48, v45
  4ac0: v_fmac_f32_e32 v47, v46, v46
  4ac4: v_fmac_f32_e32 v47, v45, v45
  4ac8: v_rsq_f32_e32 v47, v47
  4acc: v_mul_legacy_f32_e32 v44, v47, v44
  4ad0: v_mul_legacy_f32_e32 v46, v47, v46
  4ad4: v_mul_legacy_f32_e32 v47, v47, v45
  4ad8: v_mul_legacy_f32_e64 v44, -v7, v44
  4ae0: v_fmac_f32_e64 v44, -v0, v46
  4ae8: v_fmac_f32_e64 v44, v47, -v9 clamp
  4af0: v_cmp_gt_f32_e32 vcc_lo, v44, v32
  4af4: v_max_f32_e32 v32, v44, v32
  4af8: v_cndmask_b32_e32 v31, v31, v41, vcc_lo
  4afc: v_cndmask_b32_e32 v23, v23, v43, vcc_lo
  4b00: v_cndmask_b32_e32 v16, v16, v33, vcc_lo
  4b04: s_nop 0
L_4b08:
  4b08: s_mov_b32 exec_lo, s2
  4b0c: s_or_b32 s3, s3, s6
  4b10: s_add_i32 s2, s13, 1
  4b14: s_xor_b32 s3, s3, -1
  4b18: s_and_saveexec_b32 s3, s3
  4b1c: s_cbranch_execz 34                                   ; -> L_4ba8
  4b20: v_or3_b32 v44, v42, v41, v43
  4b28: s_mov_b32 s6, exec_lo
  4b2c: v_cmpx_lt_i32_e32 -1, v44
  4b30: s_cbranch_execz 29                                   ; -> L_4ba8
  4b34: s_nop 0
  4b38: v_cvt_f32_i32_e32 v44, v43
  4b3c: v_sub_f32_e32 v45, 0.5, v38
  4b40: v_cvt_f32_i32_e32 v46, v41
  4b44: v_sub_f32_e32 v47, 0.5, v40
  4b48: v_sub_f32_e32 v48, 0.5, v36
  4b4c: v_add_f32_e32 v44, v45, v44
  4b50: v_cvt_f32_i32_e32 v45, v42
  4b54: v_add_f32_e32 v46, v47, v46
  4b58: v_mul_legacy_f32_e32 v47, v44, v44
  4b5c: v_add_f32_e32 v45, v48, v45
  4b60: v_fmac_f32_e32 v47, v46, v46
  4b64: v_fmac_f32_e32 v47, v45, v45
  4b68: v_rsq_f32_e32 v47, v47
  4b6c: v_mul_legacy_f32_e32 v44, v47, v44
  4b70: v_mul_legacy_f32_e32 v46, v47, v46
  4b74: v_mul_legacy_f32_e32 v47, v47, v45
  4b78: v_mul_legacy_f32_e64 v44, -v7, v44
  4b80: v_fmac_f32_e64 v44, -v0, v46
  4b88: v_fmac_f32_e64 v44, v47, -v9 clamp
  4b90: v_cmp_gt_f32_e32 vcc_lo, v44, v32
  4b94: v_max_f32_e32 v32, v44, v32
  4b98: v_cndmask_b32_e32 v31, v31, v41, vcc_lo
  4b9c: v_cndmask_b32_e32 v23, v23, v43, vcc_lo
  4ba0: v_cndmask_b32_e32 v16, v16, v42, vcc_lo
  4ba4: s_nop 0
L_4ba8:
  4ba8: s_mov_b32 exec_lo, s3
  4bac: s_add_i32 s2, s2, 1
  4bb0: s_add_i32 s15, s2, 1
  4bb4: s_cmp_eq_u32 s15, 8
  4bb8: s_cbranch_scc0 -185                                  ; -> L_48d8
  4bbc: s_mov_b32 s2, exec_lo
  4bc0: v_cmpx_ne_u32_e32 -1, v31
  4bc4: s_cbranch_execz 23                                   ; -> L_4c24
  4bc8: v_cvt_f32_u32_e32 v13, v13
  4bcc: v_mul_lo_u32 v31, s9, v31
  4bd4: v_mul_lo_u32 v42, s9, v23
  4bdc: v_mov_b32_e32 v36, 64
  4be0: v_mov_b32_e32 v37, 64
  4be4: v_cvt_u32_f32_e32 v13, v13
  4be8: v_mov_b32_e32 v38, 64
  4bec: v_mov_b32_e32 v39, 64
  4bf0: v_mul_lo_u32 v31, v31, s8
  4bf8: v_mul_lo_u32 v13, s8, v13
  4c00: v_mul_lo_u32 v13, v13, s8
  4c08: v_mul_lo_u32 v13, v13, s9
  4c10: v_add_nc_u32_e32 v13, v16, v13
  4c14: v_add3_u32 v13, v13, v42, v31
  4c1c: buffer_store_format_xyzw v[36:39], v13, s[48:51], 0 idxen
L_4c24:
  4c24: s_mov_b32 exec_lo, s12
  4c28: v_cmp_gt_f32_e32 vcc_lo, 0x43fa0000, v12             ; 0x43fa0000=500f
  4c30: v_mov_b32_e32 v16, 0
  4c34: s_or_b32 s2, s65, vcc_lo
  4c38: s_and_b32 s1, s1, s2
  4c3c: s_and_saveexec_b32 s16, s1
  4c40: s_cbranch_execz 0x236                                ; -> L_551c
  4c44: s_load_dwordx4 s[12:15], s[56:57], 0xe0
  4c4c: v_mov_b32_e32 v16, 0
  4c50: v_mov_b32_e32 v52, -1
  4c54: v_mov_b32_e32 v33, v0
  4c58: v_mov_b32_e32 v37, v7
  4c5c: v_mov_b32_e32 v40, v9
  4c60: v_mov_b32_e32 v49, v16
  4c64: v_mov_b32_e32 v54, v52
  4c68: v_mov_b32_e32 v53, v52
  4c6c: v_mov_b32_e32 v23, v16
  4c70: v_mov_b32_e32 v31, v16
  4c74: v_mov_b32_e32 v36, v8
  4c78: v_mov_b32_e32 v38, v10
  4c7c: v_mov_b32_e32 v45, v11
  4c80: v_bfi_b32 v39, 0xffffff80, 0, 0
  4c8c: s_mov_b32 s19, 0
  4c90: s_mov_b32 s78, exec_lo
  4c94: s_waitcnt lgkmcnt(0)
  4c98: s_and_b32 s6, s12, 0xffffff00
  4ca0: s_and_b32 s3, s13, 0xff
  4ca8: s_or_b32 s1, s6, 48
  4cac: v_mov_b32_e32 v13, s3
  4cb0: v_mov_b32_e32 v12, s1
  4cb4: s_mov_b32 s8, s12
  4cb8: s_and_b32 s9, s13, 0xffff
  4cc0: s_lshr_b64 s[8:9], s[8:9], 8
  4cc4: global_load_dword v46, v[12:13], off
  4ccc: v_mbcnt_lo_u32_b32 v13, -1, 0
  4cd4: v_mov_b32_e32 v12, 0x461c4000                        ; 0x461c4000=10000f
  4cdc: v_mov_b32_e32 v47, s8
  4ce0: s_mov_b32 s9, exec_lo
  4ce4: v_lshlrev_b32_e32 v32, 2, v13
  4ce8: v_mov_b32_e32 v13, v12
  4cec: ds_write_b32 v32, v52
  4cf4: s_waitcnt vmcnt(0)
  4cf8: v_mov_b32_e32 v50, v46
  4cfc: s_branch 2                                           ; -> L_4d08
L_4d00:
  4d00: s_and_b32 exec_lo, s1, s78
  4d04: s_nop 0
L_4d08:
  4d08: v_mov_b32_e32 v48, 3
  4d0c: s_mov_b32 s1, exec_lo
  4d10: s_waitcnt vmcnt(0)
  4d14: v_cmpx_gt_i32_e32 1, v50
  4d18: s_cbranch_execz 0x69                                 ; -> L_4ec0
  4d1c: s_nop 0
  4d20: v_and_b32_e32 v48, 0x7fc, v32
  4d28: v_mov_b32_e32 v50, -1
  4d2c: v_bfe_u32 v51, v32, 7, 12
  4d34: s_mov_b32 s2, exec_lo
  4d38: ds_wrxchg_rtn_b32 v50, v48, v50
  4d40: s_waitcnt lgkmcnt(0)
  4d44: v_cmpx_lt_i32_e32 0, v50
  4d48: v_lshrrev_b32_e32 v48, 20, v32
  4d4c: v_add_nc_u32_e32 v32, 0xffffff80, v32
  4d54: v_bfe_i32 v55, v50, 2, 1
  4d5c: v_cmp_eq_u32_e32 vcc_lo, v51, v48
  4d60: v_bfe_u32 v51, v32, 0, 19
  4d68: v_bfi_b32 v46, v55, v50, v46
  4d70: v_cndmask_b32_e64 v48, 3, 4, vcc_lo
  4d78: v_cndmask_b32_e32 v32, v32, v51, vcc_lo
  4d7c: s_nop 0
  4d80: s_andn2_b32 exec_lo, s2, exec_lo
  4d84: s_cbranch_execz 78                                   ; -> L_4ec0
  4d88: v_mov_b32_e32 v48, 0
  4d8c: s_mov_b32 s12, exec_lo
  4d90: v_cmpx_ne_u32_e32 0, v51
  4d94: s_cbranch_execz 74                                   ; -> L_4ec0
  4d98: v_mov_b32_e32 v50, v47
  4d9c: v_mov_b32_e32 v51, 0
  4da0: v_and_b32_e32 v32, 0x7fc, v32
  4da8: s_mov_b32 s13, exec_lo
  4dac: v_lshlrev_b64 v[50:51], 8, v[50:51]
  4db4: v_or_b32_e32 v32, 0x40000, v32
  4dbc: v_cmpx_eq_u32_e32 0, v49
  4dc0: s_cbranch_execz 15                                   ; -> L_4e00
  4dc4: s_nop 0
  4dc8: v_or_b32_e32 v48, 52, v50
  4dcc: v_mov_b32_e32 v49, v51
  4dd0: v_or_b32_e32 v55, 56, v50
  4dd4: v_mov_b32_e32 v56, v51
  4dd8: global_load_dword v48, v[48:49], off
  4de0: global_load_dword v49, v[55:56], off
  4de8: s_waitcnt vmcnt(1)
  4dec: v_lshrrev_b32_e32 v48, 6, v48
  4df0: s_waitcnt vmcnt(0)
  4df4: v_lshrrev_b32_e32 v49, 2, v49
  4df8: v_sub_nc_u32_e32 v49, v48, v49
  4dfc: s_nop 0
L_4e00:
  4e00: s_mov_b32 exec_lo, s13
  4e04: v_lshrrev_b32_e32 v48, 3, v46
  4e08: s_mov_b32 s13, exec_lo
  4e0c: v_sub_nc_u32_e32 v48, v48, v49
  4e10: v_lshlrev_b32_e32 v48, 2, v48
  4e14: v_add_co_u32 v50, vcc_lo, v48, v50
  4e1c: v_mov_b32_e32 v48, 3
  4e20: v_add_co_ci_u32_e32 v51, vcc_lo, 0, v51, vcc_lo
  4e24: global_load_dword v50, v[50:51], off
  4e2c: s_waitcnt vmcnt(0)
  4e30: v_cmpx_gt_i32_e32 1, v50
  4e34: s_cbranch_execz 34                                   ; -> L_4ec0
  4e38: v_mov_b32_e32 v48, 0
  4e3c: s_mov_b32 s14, exec_lo
  4e40: v_cmpx_lt_i32_e32 0, v31
  4e44: s_cbranch_execz 28                                   ; -> L_4eb8
  4e48: s_or_b32 s15, s6, 52
  4e4c: v_mov_b32_e32 v50, s3
  4e50: v_mov_b32_e32 v49, s15
  4e54: s_or_b32 s18, s6, 56
  4e58: s_or_b32 s15, s6, 0x74
  4e60: v_mov_b32_e32 v48, s18
  4e64: global_load_dword v46, v[49:50], off
  4e6c: v_mov_b32_e32 v49, s3
  4e70: global_load_dword v51, v[48:49], off
  4e78: v_lshrrev_b32_e32 v48, 3, v31
  4e7c: v_mov_b32_e32 v49, 0
  4e80: v_lshlrev_b64 v[48:49], 6, v[48:49]
  4e88: v_add_co_u32 v48, vcc_lo, s15, v48
  4e90: v_add_co_ci_u32_e32 v49, vcc_lo, s3, v49, vcc_lo
  4e94: global_load_dword v50, v[48:49], off
  4e9c: s_waitcnt vmcnt(2)
  4ea0: v_lshrrev_b32_e32 v46, 6, v46
  4ea4: s_waitcnt vmcnt(1)
  4ea8: v_lshrrev_b32_e32 v48, 2, v51
  4eac: v_sub_nc_u32_e32 v49, v46, v48
  4eb0: v_mov_b32_e32 v48, 4
  4eb4: s_nop 0
L_4eb8:
  4eb8: s_mov_b32 exec_lo, s14
  4ebc: v_mov_b32_e32 v46, v31
L_4ec0:
  4ec0: s_mov_b32 exec_lo, s1
  4ec4: s_add_i32 s19, s19, 1
  4ec8: s_mov_b32 s18, exec_lo
  4ecc: s_cmp_le_u32 s63, s19
  4ed0: s_cselect_b32 s2, 1, 0
  4ed4: s_cselect_b32 s1, exec_lo, 0
  4ed8: v_and_b32_e64 v51, s2, 1
  4ee0: v_cndmask_b32_e64 v48, v48, 0, s1
  4ee8: v_cmp_eq_u32_e32 vcc_lo, 1, v51
  4eec: v_cndmask_b32_e64 v51, 0, -1, vcc_lo
  4ef4: v_cmp_eq_u32_e32 vcc_lo, 4, v48
  4ef8: v_cndmask_b32_e64 v48, v48, 3, vcc_lo
  4f00: v_cndmask_b32_e64 v47, v47, s8, vcc_lo
  4f08: v_cndmask_b32_e32 v33, v33, v0, vcc_lo
  4f0c: v_cndmask_b32_e32 v37, v37, v7, vcc_lo
  4f10: v_cndmask_b32_e32 v40, v40, v9, vcc_lo
  4f14: v_cndmask_b32_e32 v36, v36, v8, vcc_lo
  4f18: v_cndmask_b32_e32 v38, v38, v10, vcc_lo
  4f1c: v_cndmask_b32_e32 v45, v45, v11, vcc_lo
  4f20: v_cndmask_b32_e64 v31, v31, 0, vcc_lo
  4f28: v_cmpx_eq_u32_e32 3, v48
  4f2c: s_cbranch_execz 0x150                                ; -> L_5470
  4f30: v_mov_b32_e32 v48, 0
  4f34: v_rcp_f32_e32 v57, v33
  4f38: s_mov_b32 s12, 0
  4f3c: s_brev_b32 s13, 1
  4f40: s_mov_b32 s14, -1
  4f44: v_lshlrev_b64 v[55:56], 5, v[47:48]
  4f4c: v_rcp_f32_e32 v58, v37
  4f50: s_mov_b32 s15, 0x890003ff                            ; 0x890003ff=f16(6.0976e-05,-0.00015259)
  4f58: s_waitcnt vmcnt(0)
  4f5c: v_and_b32_e32 v60, 6, v50
  4f60: s_mov_b32 s1, exec_lo
  4f64: v_rcp_f32_e32 v59, v40
  4f68: v_add_co_u32 v55, vcc_lo, v55, v50
  4f70: v_add_co_ci_u32_e32 v56, vcc_lo, 0, v56, vcc_lo
  4f74: image_bvh64_intersect_ray v[55:58], [v55,v56,v12,v36,v38,v45,v33,v37,v40,v57,v58,v59], s[12:15]
  4f88: v_and_b32_e32 v59, 7, v50
  4f8c: v_cmpx_ne_u32_e32 4, v60
  4f90: s_cbranch_execz 23                                   ; -> L_4ff0
  4f94: s_nop 0
  4f98: v_lshrrev_b32_e32 v41, 3, v50
  4f9c: v_mov_b32_e32 v42, 0
  4fa0: v_lshlrev_b64 v[43:44], 8, v[47:48]
  4fa8: v_lshlrev_b64 v[41:42], 6, v[41:42]
  4fb0: v_add_co_u32 v41, vcc_lo, v43, v41
  4fb8: v_add_co_ci_u32_e32 v42, vcc_lo, v44, v42, vcc_lo
  4fbc: v_cmp_eq_u32_e32 vcc_lo, 6, v59
  4fc0: v_or_b32_e32 v41, 48, v41
  4fc4: v_cndmask_b32_e32 v33, v33, v0, vcc_lo
  4fc8: v_cndmask_b32_e32 v37, v37, v7, vcc_lo
  4fcc: global_load_dwordx4 v[41:44], v[41:42], off
  4fd4: v_cndmask_b32_e32 v40, v40, v9, vcc_lo
  4fd8: v_cndmask_b32_e32 v36, v36, v8, vcc_lo
  4fdc: v_cndmask_b32_e32 v38, v38, v10, vcc_lo
  4fe0: v_cndmask_b32_e32 v45, v45, v11, vcc_lo
  4fe4: v_cndmask_b32_e32 v31, v31, v50, vcc_lo
  4fe8: v_cndmask_b32_e32 v16, v50, v16, vcc_lo
  4fec: s_nop 0
L_4ff0:
  4ff0: s_mov_b32 exec_lo, s1
  4ff4: v_min3_u32 v48, v54, v53, v52
  4ffc: s_mov_b32 s1, exec_lo
  5000: v_cmpx_ne_u32_e32 -1, v48
  5004: s_cbranch_execz 38                                   ; -> L_50a0
  5008: v_med3_u32 v61, v54, v53, v52
  5010: s_mov_b32 s2, exec_lo
  5014: v_cmpx_ne_u32_e32 -1, v61
  5018: s_cbranch_execz 23                                   ; -> L_5078
  501c: s_nop 0
  5020: v_max3_u32 v52, v54, v53, v52
  5028: s_mov_b32 s12, exec_lo
  502c: v_cmpx_ne_u32_e32 -1, v52
  5030: v_add_nc_u32_e32 v32, 0x80, v32
  5038: v_bfe_u32 v52, v52, 0, 29
  5040: v_and_b32_e32 v53, 0x7fc, v32
  5048: ds_write_b32 v53, v52
  5050: s_mov_b32 exec_lo, s12
  5054: v_add_nc_u32_e32 v32, 0x80, v32
  505c: v_bfe_u32 v52, v61, 0, 29
  5064: v_and_b32_e32 v53, 0x7fc, v32
  506c: ds_write_b32 v53, v52
  5074: s_nop 0
L_5078:
  5078: s_mov_b32 exec_lo, s2
  507c: v_add_nc_u32_e32 v32, 0x80, v32
  5084: v_bfe_u32 v48, v48, 0, 29
  508c: v_and_b32_e32 v52, 0x7fc, v32
  5094: ds_write_b32 v52, v48
  509c: s_nop 0
L_50a0:
  50a0: s_mov_b32 exec_lo, s1
  50a4: s_mov_b32 s2, exec_lo
  50a8: v_cmpx_eq_u32_e32 6, v60
  50ac: s_cbranch_execz 0x6e                                 ; -> L_5268
  50b0: s_waitcnt vmcnt(0)
  50b4: v_cmp_lt_u32_e32 vcc_lo, 0xffffff, v41
  50bc: v_cmp_ne_u32_e64 s1, 7, v59
  50c4: v_mov_b32_e32 v48, 8
  50c8: v_mov_b32_e32 v52, -1
  50cc: s_and_b32 s1, s1, vcc_lo
  50d0: s_and_saveexec_b32 s1, s1
  50d4: s_cbranch_execz 96                                   ; -> L_5258
  50d8: v_lshrrev_b32_e32 v46, 3, v50
  50dc: v_mov_b32_e32 v47, 0
  50e0: s_mov_b32 s12, exec_lo
  50e4: v_lshlrev_b64 v[46:47], 6, v[46:47]
  50ec: v_add_co_u32 v52, vcc_lo, v46, s6
  50f4: v_and_b32_e32 v46, 0x3fffffff, v43                   ; 0x3fffffff=2f
  50fc: v_add_co_ci_u32_e32 v53, vcc_lo, s3, v47, vcc_lo
  5100: v_lshlrev_b32_e32 v47, 13, v32
  5104: v_cmp_ne_u32_e32 vcc_lo, 0x3fffffff, v46             ; 0x3fffffff=2f
  510c: v_and_or_b32 v32, v47, 0xfff00000, v32
  5118: global_load_dwordx3 v[47:49], v[52:53], off offset:64
  5120: v_cndmask_b32_e32 v46, -1, v46, vcc_lo
  5124: v_cmpx_lt_i32_e32 -1, v43
  5128: s_cbranch_execz 43                                   ; -> L_51d8
  512c: s_nop 0
  5130: s_nop 0
  5134: s_nop 0
  5138: s_nop 0
  513c: global_load_dword v50, v[52:53], off offset:76
  5144: global_load_dword v33, v[52:53], off offset:80
  514c: global_load_dword v54, v[52:53], off offset:84
  5154: global_load_dword v60, v[52:53], off offset:88
  515c: global_load_dword v37, v[52:53], off offset:92
  5164: global_load_dwordx2 v[61:62], v[52:53], off offset:96
  516c: global_load_dword v40, v[52:53], off offset:104
  5174: global_load_dword v52, v[52:53], off offset:108
  517c: s_waitcnt vmcnt(6)
  5180: v_mul_f32_e32 v36, v10, v33
  5184: v_mul_f32_e32 v33, v7, v33
  5188: s_waitcnt vmcnt(3)
  518c: v_mul_f32_e32 v38, v10, v37
  5190: v_mul_f32_e32 v37, v7, v37
  5194: s_waitcnt vmcnt(1)
  5198: v_mul_f32_e32 v45, v10, v40
  519c: v_mul_f32_e32 v40, v7, v40
  51a0: v_mac_f32_e32 v36, v8, v50
  51a4: v_mac_f32_e32 v38, v8, v60
  51a8: v_mac_f32_e32 v33, v0, v50
  51ac: v_mac_f32_e32 v37, v0, v60
  51b0: v_mac_f32_e32 v45, v8, v62
  51b4: v_mac_f32_e32 v40, v0, v62
  51b8: v_mac_f32_e32 v36, v11, v54
  51bc: v_mac_f32_e32 v38, v11, v61
  51c0: v_mac_f32_e32 v33, v9, v54
  51c4: s_waitcnt vmcnt(0)
  51c8: v_mac_f32_e32 v45, v11, v52
  51cc: v_mac_f32_e32 v37, v9, v61
  51d0: v_mac_f32_e32 v40, v9, v52
  51d4: s_nop 0
L_51d8:
  51d8: s_mov_b32 exec_lo, s12
  51dc: s_waitcnt vmcnt(0)
  51e0: v_add_f32_e32 v36, v47, v36
  51e4: v_lshrrev_b32_e32 v47, 24, v42
  51e8: v_add_f32_e32 v38, v48, v38
  51ec: v_add_f32_e32 v45, v49, v45
  51f0: v_mov_b32_e32 v49, 0
  51f4: v_mov_b32_e32 v52, v46
  51f8: v_bfi_b32 v39, 2, v47, v39
  5200: v_mov_b32_e32 v47, 1
  5204: v_xor_b32_sdwa v47, v42, v47 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:BYTE_3 src1_sel:DWORD
  520c: v_bfe_i32 v47, v47, 0, 2
  5214: v_and_b32_e32 v48, 1, v47
  5218: v_mul_i32_i24_e32 v47, v47, v48
  521c: v_mov_b32_e32 v48, v59
  5220: v_mul_i32_i24_e32 v47, 0, v47
  5224: v_and_or_b32 v47, v47, 3, 8
  522c: v_lshlrev_b32_e32 v47, 2, v47
  5230: v_bfi_b32 v39, 60, v47, v39
  5238: v_lshlrev_b32_e32 v47, 7, v42
  523c: v_and_b32_e32 v47, 0x7fffff80, v47
  5244: v_bfi_b32 v39, 0xffffff80, v47, v39
  5250: v_mov_b32_e32 v47, v44
  5254: s_nop 0
L_5258:
  5258: s_mov_b32 exec_lo, s1
  525c: v_mov_b32_e32 v50, v52
  5260: v_mov_b32_e32 v59, v48
  5264: s_nop 0
L_5268:
  5268: s_mov_b32 exec_lo, s2
  526c: s_mov_b32 s12, exec_lo
  5270: v_cmpx_gt_u32_e32 4, v59
  5274: s_cbranch_execz 54                                   ; -> L_5350
  5278: v_cmp_eq_u32_e32 vcc_lo, 0, v59
  527c: s_waitcnt vmcnt(0)
  5280: v_rcp_f32_e32 v52, v56
  5284: v_lshrrev_b32_e32 v53, 7, v41
  5288: v_bfe_i32 v48, v39, 2, 2
  5290: v_cndmask_b32_e64 v54, 0, 1, vcc_lo
  5298: v_mul_i32_i24_sdwa v60, sext(v56), v48 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  52a0: v_and_b32_e32 v53, v54, v53
  52a4: v_mul_f32_e32 v48, v55, v52
  52a8: v_cmp_gt_i32_e32 vcc_lo, 0, v60
  52ac: v_cmp_ne_u32_e64 s2, 0, v53
  52b4: v_cmp_gt_f32_e64 s1, 0, v48
  52bc: v_cndmask_b32_e64 v53, -1, 1, s2
  52c4: v_cmp_ge_f32_e64 s2, v48, v12
  52cc: s_or_b32 s1, s1, vcc_lo
  52d0: v_or_b32_e32 v50, v53, v50
  52d4: s_or_b32 s1, s2, s1
  52d8: s_xor_b32 s1, s1, -1
  52dc: s_and_saveexec_b32 s1, s1
  52e0: s_cbranch_execz 27                                   ; -> L_5350
  52e4: s_nop 0
  52e8: v_bfe_u32 v53, v39, 4, 2
  52f0: s_mov_b32 s2, exec_lo
  52f4: v_and_or_b32 v54, v41, 1, v53
  52fc: v_mov_b32_e32 v53, v16
  5300: v_cmpx_ne_u32_e32 1, v54
  5304: s_nop 0
  5308: v_mov_b32_e32 v53, 0xfe
  5310: v_cmp_lt_f32_e32 vcc_lo, 0, v52
  5314: v_bfe_u32 v54, v39, 1, 1
  531c: v_cndmask_b32_e32 v52, 0xff, v53, vcc_lo
  5324: v_min_f32_e32 v53, v13, v48
  5328: v_xor_b32_e32 v52, v54, v52
  532c: v_cmp_eq_u32_e32 vcc_lo, 0xfe, v52
  5334: v_cndmask_b32_e32 v13, v13, v53, vcc_lo
  5338: v_cndmask_b32_e32 v53, v16, v23, vcc_lo
  533c: v_cndmask_b32_e32 v48, v48, v12, vcc_lo
  5340: s_mov_b32 exec_lo, s2
  5344: v_mov_b32_e32 v12, v48
  5348: v_mov_b32_e32 v23, v53
  534c: s_nop 0
L_5350:
  5350: s_mov_b32 exec_lo, s12
  5354: v_mov_b32_e32 v52, -1
  5358: v_and_b32_e32 v48, 14, v59
  535c: s_mov_b32 s2, exec_lo
  5360: v_mov_b32_e32 v53, v52
  5364: v_mov_b32_e32 v54, v52
  5368: v_cmpx_eq_u32_e32 4, v48
  536c: s_cbranch_execz 62                                   ; -> L_5468
  5370: s_waitcnt vmcnt(0)
  5374: v_and_or_b32 v48, v56, 4, 1
  537c: v_and_or_b32 v52, v57, 4, 2
  5384: v_lshlrev_b32_e32 v53, 29, v58
  5388: v_lshlrev_b32_e32 v54, 29, v55
  538c: s_mov_b32 s12, exec_lo
  5390: v_lshl_or_b32 v48, v48, 29, v56
  5398: v_lshl_or_b32 v52, v52, 29, v57
  53a0: v_or3_b32 v56, v58, v53, 0x60000000                  ; 0x60000000=f16(0,512)
  53ac: v_and_or_b32 v54, v54, 0x80000000, v55               ; 0x80000000=-0f
  53b8: v_min3_u32 v55, v48, v52, v56
  53c0: v_med3_u32 v53, v48, v52, v56
  53c8: v_max3_u32 v52, v48, v52, v56
  53d0: v_min_u32_e32 v48, v54, v55
  53d4: v_max_u32_e32 v54, v54, v55
  53d8: v_cmpx_ne_u32_e32 v46, v50
  53dc: s_cbranch_execz 28                                   ; -> L_5450
  53e0: v_med3_u32 v56, v54, v53, v52
  53e8: v_min3_u32 v55, v54, v53, v52
  53f0: v_max3_u32 v52, v54, v53, v52
  53f8: v_bfe_i32 v48, v48, 0, 29
  5400: v_bfe_i32 v58, v56, 0, 29
  5408: v_bfe_i32 v57, v55, 0, 29
  5410: v_cmp_eq_u32_e64 s1, v58, v46
  5418: v_cmp_eq_u32_e32 vcc_lo, v57, v46
  541c: v_cndmask_b32_e64 v53, -1, v52, s1
  5424: v_cmp_eq_u32_e64 s1, v48, v46
  542c: v_cndmask_b32_e32 v46, v53, v56, vcc_lo
  5430: s_or_b32 vcc_lo, s1, vcc_lo
  5434: v_cndmask_b32_e64 v53, -1, v56, s1
  543c: v_cndmask_b32_e32 v54, -1, v52, vcc_lo
  5440: v_mov_b32_e32 v52, -1
  5444: v_cndmask_b32_e64 v48, v46, v55, s1
  544c: s_nop 0
L_5450:
  5450: s_mov_b32 exec_lo, s12
  5454: v_bfe_i32 v55, v48, 0, 29
  545c: v_cmp_gt_i32_e32 vcc_lo, -1, v48
  5460: v_cndmask_b32_e32 v46, v50, v55, vcc_lo
  5464: v_mov_b32_e32 v50, v55
L_5468:
  5468: s_mov_b32 exec_lo, s2
  546c: v_mov_b32_e32 v48, 3
L_5470:
  5470: s_mov_b32 exec_lo, s18
  5474: s_mov_b32 s1, exec_lo
  5478: v_cmpx_ne_u32_e32 3, v48
  547c: s_nop 0
  5480: s_andn2_b32 s78, s78, exec_lo
  5484: s_cbranch_scc1 -482                                  ; -> L_4d00
  5488: s_mov_b32 exec_lo, s9
  548c: v_and_b32_e32 v0, 4, v23
  5490: v_cmp_eq_u32_e64 s1, -1, v51
  5498: v_cmp_gt_u32_e32 vcc_lo, 4, v0
  549c: v_cndmask_b32_e64 v0, 2, 1, vcc_lo
  54a4: v_cmp_ne_u32_e32 vcc_lo, 0, v23
  54a8: v_cndmask_b32_e32 v0, 0, v0, vcc_lo
  54ac: v_cmp_ne_u32_e32 vcc_lo, 0, v0
  54b0: v_mov_b32_e32 v0, 0
  54b4: s_or_b32 s1, s1, vcc_lo
  54b8: s_and_saveexec_b32 s6, s1
  54bc: s_cbranch_execz 19                                   ; -> L_550c
  54c0: s_buffer_load_dwordx2 s[2:3], s[28:31], 0x2d0
  54c8: s_waitcnt lgkmcnt(0)
  54cc: v_add_f32_e32 v0, s2, v30
  54d0: v_subrev_f32_e32 v7, s2, v30
  54d4: v_cmp_gt_f32_e64 s1, v0, v13
  54dc: v_cmp_lt_f32_e32 vcc_lo, v7, v12
  54e0: v_mov_b32_e32 v0, -1
  54e4: s_and_b32 s1, s1, vcc_lo
  54e8: s_xor_b32 s1, s1, -1
  54ec: s_and_saveexec_b32 s2, s1
  54f0: v_subrev_f32_e32 v7, s3, v30
  54f4: v_cmp_lt_f32_e32 vcc_lo, v12, v13
  54f8: v_cmp_ge_f32_e64 s1, v12, v7
  5500: s_and_b32 s1, vcc_lo, s1
  5504: v_cndmask_b32_e64 v0, 0, -1, s1
L_550c:
  550c: s_mov_b32 exec_lo, s6
  5510: v_cmp_eq_u32_e32 vcc_lo, -1, v0
  5514: v_cndmask_b32_e64 v16, 0, 1, vcc_lo
L_551c:
  551c: s_mov_b32 exec_lo, s16
  5520: v_mov_b32_e32 v36, 0
L_5524:
  5524: s_mov_b32 exec_lo, s7
  5528: s_andn2_b32 vcc_lo, exec_lo, s61
  552c: s_cbranch_vccnz 0x207                                ; -> L_5d4c
  5530: v_and_b32_e32 v7, 0x3fff, v26
  5538: v_mov_b32_e32 v0, 0
  553c: s_mov_b32 s2, exec_lo
  5540: buffer_load_dword v8, v7, s[36:39], 0 idxen offset:4
  5548: v_mov_b32_e32 v10, v0
  554c: v_mov_b32_e32 v11, v0
  5550: s_waitcnt vmcnt(0)
  5554: v_and_b32_e32 v9, 0x130, v8
  555c: v_cmpx_eq_u32_e32 0, v9
  5560: s_cbranch_execz 0x1bd                                ; -> L_5c58
  5564: s_nop 0
  5568: s_nop 0
  556c: s_nop 0
  5570: buffer_load_dword v9, v7, s[36:39], 0 idxen offset:20
  5578: buffer_load_dword v0, v7, s[36:39], 0 idxen offset:88
  5580: v_and_b32_e32 v8, 8, v8
  5584: s_waitcnt vmcnt(1)
  5588: v_cmp_ne_u32_e64 s1, 0, v9
  5590: s_waitcnt vmcnt(0)
  5594: v_and_b32_e32 v12, 0x1fe, v0
  559c: v_lshrrev_b32_e32 v13, 27, v0
  55a0: v_lshrrev_b32_e32 v10, 9, v0
  55a4: v_lshrrev_b32_e32 v11, 18, v0
  55a8: v_and_b32_e32 v0, 1, v0
  55ac: v_cvt_f32_u32_e32 v12, v12
  55b0: v_subrev_nc_u32_e32 v13, 24, v13
  55b4: v_and_b32_e32 v23, 0x1fe, v10
  55bc: v_and_b32_e32 v10, 1, v10
  55c0: v_cmp_eq_u32_e32 vcc_lo, 1, v0
  55c4: v_and_b32_e32 v26, 0x1fe, v11
  55cc: v_and_b32_e32 v11, 1, v11
  55d0: v_cvt_f32_i32_e32 v13, v13
  55d4: v_cvt_f32_u32_e32 v23, v23
  55d8: v_cndmask_b32_e64 v31, 1.0, -1.0, vcc_lo
  55e0: v_cmp_eq_u32_e32 vcc_lo, 1, v10
  55e4: v_cvt_f32_u32_e32 v26, v26
  55e8: v_exp_f32_e32 v13, v13
  55ec: v_mul_legacy_f32_e32 v0, v31, v12
  55f0: v_cndmask_b32_e64 v10, 1.0, -1.0, vcc_lo
  55f8: v_cmp_eq_u32_e32 vcc_lo, 1, v11
  55fc: v_mul_legacy_f32_e32 v10, v10, v23
  5600: v_cndmask_b32_e64 v11, 1.0, -1.0, vcc_lo
  5608: v_cmp_eq_u32_e32 vcc_lo, 0, v8
  560c: v_mul_legacy_f32_e32 v10, v10, v13
  5610: v_mul_legacy_f32_e32 v12, v11, v26
  5614: v_mul_legacy_f32_e32 v11, v0, v13
  5618: s_and_b32 s1, vcc_lo, s1
  561c: v_mul_legacy_f32_e32 v0, v12, v13
  5620: s_and_saveexec_b32 s1, s1
  5624: s_cbranch_execz 0x18c                                ; -> L_5c58
  5628: buffer_load_dword v10, v7, s[36:39], 0 idxen offset:12
  5630: buffer_load_dword v11, v7, s[36:39], 0 idxen offset:24
  5638: buffer_load_dwordx2 v[7:8], v7, s[36:39], 0 idxen offset:28
  5640: v_sub_f32_e32 v0, 1.0, v35
  5644: s_mov_b32 s3, exec_lo
  5648: v_sub_f32_e32 v0, v0, v27
  564c: s_waitcnt vmcnt(2)
  5650: v_lshlrev_b32_e32 v10, 5, v10
  5654: s_waitcnt vmcnt(1)
  5658: v_cmpx_gt_i32_e32 0, v11
  565c: s_cbranch_execz 2                                    ; -> L_5668
  5660: s_branch 57                                          ; -> L_5748
  5664: s_nop 0
L_5668:
  5668: s_andn2_b32 exec_lo, s3, exec_lo
  566c: s_cbranch_execz 0xd4                                 ; -> L_59c0
  5670: v_and_b32_e32 v11, 0x7fffffff, v11
  5678: v_lshl_add_u32 v12, v28, 1, v28
  5680: s_mov_b32 s6, exec_lo
  5684: s_mov_b32 s7, exec_lo
  5688: v_add_nc_u32_e32 v12, v11, v12
  568c: s_nop 0
L_5690:
  5690: v_readfirstlane_b32 s8, v10
  5694: v_cmpx_eq_u32_e32 s8, v10
  5698: s_load_dwordx4 s[12:15], s[10:11], s8
  56a0: s_waitcnt lgkmcnt(0)
  56a4: s_nop 0
  56a8: s_nop 0
  56ac: s_nop 0
  56b0: buffer_load_format_x v38, v12, s[12:15], 0 idxen
  56b8: s_andn2_wrexec_b32 s7, s7
  56bc: s_cbranch_execnz -12                                 ; -> L_5690
  56c0: s_mov_b32 exec_lo, s6
  56c4: v_add_nc_u32_e32 v23, 1, v12
  56c8: s_mov_b32 s6, exec_lo
  56cc: s_mov_b32 s7, exec_lo
L_56d0:
  56d0: v_readfirstlane_b32 s8, v10
  56d4: v_cmpx_eq_u32_e32 s8, v10
  56d8: s_load_dwordx4 s[12:15], s[10:11], s8
  56e0: s_waitcnt lgkmcnt(0)
  56e4: s_nop 0
  56e8: s_nop 0
  56ec: s_nop 0
  56f0: buffer_load_format_x v13, v23, s[12:15], 0 idxen
  56f8: s_andn2_wrexec_b32 s7, s7
  56fc: s_cbranch_execnz -12                                 ; -> L_56d0
  5700: s_mov_b32 exec_lo, s6
  5704: v_add_nc_u32_e32 v23, 2, v12
  5708: s_mov_b32 s6, exec_lo
  570c: s_mov_b32 s7, exec_lo
L_5710:
  5710: v_readfirstlane_b32 s8, v10
  5714: v_cmpx_eq_u32_e32 s8, v10
  5718: s_load_dwordx4 s[12:15], s[10:11], s8
  5720: s_waitcnt lgkmcnt(0)
  5724: s_nop 0
  5728: s_nop 0
  572c: s_nop 0
  5730: buffer_load_format_x v12, v23, s[12:15], 0 idxen
  5738: s_andn2_wrexec_b32 s7, s7
  573c: s_cbranch_execnz -12                                 ; -> L_5710
  5740: s_mov_b32 exec_lo, s6
  5744: s_branch 0x9e                                        ; -> L_59c0
L_5748:
  5748: s_mov_b32 s6, exec_lo
  574c: s_mov_b32 s7, exec_lo
L_5750:
  5750: v_readfirstlane_b32 s8, v10
  5754: v_cmpx_eq_u32_e32 s8, v10
  5758: s_load_dwordx4 s[12:15], s[10:11], s8
  5760: s_waitcnt lgkmcnt(0)
  5764: s_nop 0
  5768: s_nop 0
  576c: s_nop 0
  5770: buffer_load_dwordx2 v[12:13], off, s[12:15], 0
  5778: s_andn2_wrexec_b32 s7, s7
  577c: s_cbranch_execnz -12                                 ; -> L_5750
  5780: s_mov_b32 exec_lo, s6
  5784: s_waitcnt vmcnt(0)
  5788: v_lshlrev_b32_e32 v11, 4, v12
  578c: s_mov_b32 s6, exec_lo
  5790: s_mov_b32 s7, exec_lo
  5794: v_and_or_b32 v38, v11, 0x1ffff0, 12
  57a0: v_lshl_add_u32 v23, v28, 2, v38
L_57a8:
  57a8: v_readfirstlane_b32 s8, v10
  57ac: v_cmpx_eq_u32_e32 s8, v10
  57b0: s_load_dwordx4 s[12:15], s[10:11], s8
  57b8: s_waitcnt lgkmcnt(0)
  57bc: s_nop 0
  57c0: s_nop 0
  57c4: s_nop 0
  57c8: buffer_load_dword v12, v23, s[12:15], 0 offen
  57d0: s_andn2_wrexec_b32 s7, s7
  57d4: s_cbranch_execnz -12                                 ; -> L_57a8
  57d8: s_mov_b32 exec_lo, s6
  57dc: s_waitcnt vmcnt(0)
  57e0: v_lshrrev_b32_e32 v23, 17, v12
  57e4: s_mov_b32 s6, exec_lo
  57e8: s_mov_b32 s7, exec_lo
  57ec: v_and_b32_e32 v23, 0x7ff0, v23
  57f4: s_nop 0
L_57f8:
  57f8: v_readfirstlane_b32 s8, v10
  57fc: v_cmpx_eq_u32_e32 s8, v10
  5800: s_load_dwordx4 s[12:15], s[10:11], s8
  5808: s_waitcnt lgkmcnt(0)
  580c: s_nop 0
  5810: s_nop 0
  5814: s_nop 0
  5818: buffer_load_dwordx2 v[31:32], v23, s[12:15], 0 offen offset:12
  5820: s_andn2_wrexec_b32 s7, s7
  5824: s_cbranch_execnz -12                                 ; -> L_57f8
  5828: s_mov_b32 exec_lo, s6
  582c: s_waitcnt vmcnt(0)
  5830: v_and_b32_e32 v23, 0xffff, v32
  5838: v_lshlrev_b32_e32 v26, 2, v31
  583c: v_lshlrev_b32_e32 v13, 2, v13
  5840: s_mov_b32 s6, exec_lo
  5844: s_mov_b32 s7, exec_lo
  5848: v_and_or_b32 v23, v26, 0x10000, v23
  5854: v_lshlrev_b32_e32 v26, 1, v12
  5858: v_lshlrev_b32_e32 v23, 1, v23
  585c: v_and_b32_e32 v11, 0xfe, v26
  5864: v_add3_u32 v13, v38, v13, v23
  586c: v_add_nc_u32_e32 v11, v13, v11
  5870: v_and_b32_e32 v23, 0x7ffffffc, v11
L_5878:
  5878: v_readfirstlane_b32 s8, v10
  587c: v_cmpx_eq_u32_e32 s8, v10
  5880: s_load_dwordx4 s[12:15], s[10:11], s8
  5888: s_waitcnt lgkmcnt(0)
  588c: s_nop 0
  5890: s_nop 0
  5894: s_nop 0
  5898: buffer_load_dword v26, v23, s[12:15], 0 offen
  58a0: s_andn2_wrexec_b32 s7, s7
  58a4: s_cbranch_execnz -12                                 ; -> L_5878
  58a8: s_mov_b32 exec_lo, s6
  58ac: v_lshrrev_b32_e32 v23, 6, v12
  58b0: v_lshrrev_b32_e32 v11, 1, v11
  58b4: s_waitcnt vmcnt(0)
  58b8: v_lshrrev_b32_e32 v31, 16, v26
  58bc: v_and_b32_e32 v26, 0xffff, v26
  58c4: s_mov_b32 s6, exec_lo
  58c8: v_and_b32_e32 v23, 0xfe, v23
  58d0: v_and_b32_e32 v11, 1, v11
  58d4: s_mov_b32 s7, exec_lo
  58d8: v_add_nc_u32_e32 v23, v13, v23
  58dc: v_cmp_eq_u32_e32 vcc_lo, 1, v11
  58e0: v_cndmask_b32_e32 v38, v26, v31, vcc_lo
  58e4: v_and_b32_e32 v26, 0x7ffffffc, v23
  58ec: s_nop 0
L_58f0:
  58f0: v_readfirstlane_b32 s8, v10
  58f4: v_cmpx_eq_u32_e32 s8, v10
  58f8: s_load_dwordx4 s[12:15], s[10:11], s8
  5900: s_waitcnt lgkmcnt(0)
  5904: s_nop 0
  5908: s_nop 0
  590c: s_nop 0
  5910: buffer_load_dword v31, v26, s[12:15], 0 offen
  5918: s_andn2_wrexec_b32 s7, s7
  591c: s_cbranch_execnz -12                                 ; -> L_58f0
  5920: s_mov_b32 exec_lo, s6
  5924: v_lshrrev_b32_e32 v12, 13, v12
  5928: v_lshrrev_b32_e32 v23, 1, v23
  592c: s_waitcnt vmcnt(0)
  5930: v_lshrrev_b32_e32 v26, 16, v31
  5934: v_and_b32_e32 v31, 0xffff, v31
  593c: s_mov_b32 s6, exec_lo
  5940: v_and_b32_e32 v12, 0xfe, v12
  5948: v_and_b32_e32 v23, 1, v23
  594c: s_mov_b32 s7, exec_lo
  5950: v_add_nc_u32_e32 v12, v13, v12
  5954: v_cmp_eq_u32_e32 vcc_lo, 1, v23
  5958: v_and_b32_e32 v23, 0x7ffffffc, v12
  5960: v_cndmask_b32_e32 v13, v31, v26, vcc_lo
  5964: s_nop 0
L_5968:
  5968: v_readfirstlane_b32 s8, v10
  596c: v_cmpx_eq_u32_e32 s8, v10
  5970: s_load_dwordx4 s[12:15], s[10:11], s8
  5978: s_waitcnt lgkmcnt(0)
  597c: s_nop 0
  5980: s_nop 0
  5984: s_nop 0
  5988: buffer_load_dword v26, v23, s[12:15], 0 offen
  5990: s_andn2_wrexec_b32 s7, s7
  5994: s_cbranch_execnz -12                                 ; -> L_5968
  5998: s_mov_b32 exec_lo, s6
  599c: v_lshrrev_b32_e32 v10, 1, v12
  59a0: s_waitcnt vmcnt(0)
  59a4: v_lshrrev_b32_e32 v12, 16, v26
  59a8: v_and_b32_e32 v23, 0xffff, v26
  59b0: v_and_b32_e32 v10, 1, v10
  59b4: v_cmp_eq_u32_e32 vcc_lo, 1, v10
  59b8: v_cndmask_b32_e32 v12, v23, v12, vcc_lo
  59bc: s_branch 0x2a2                                       ; -> L_6448
L_59c0:
  59c0: s_mov_b32 exec_lo, s3
  59c4: s_waitcnt vmcnt(0)
  59c8: v_add_nc_u32_e32 v10, v38, v7
  59cc: v_lshlrev_b32_e32 v9, 5, v9
  59d0: s_mov_b32 s3, exec_lo
  59d4: s_mov_b32 s6, exec_lo
  59d8: v_mul_lo_u32 v10, v10, v8
  59e0: v_add_nc_u32_e32 v10, 1, v10
  59e4: s_nop 0
L_59e8:
  59e8: v_readfirstlane_b32 s7, v9
  59ec: v_cmpx_eq_u32_e32 s7, v9
  59f0: s_load_dwordx4 s[12:15], s[10:11], s7
  59f8: s_waitcnt lgkmcnt(0)
  59fc: s_nop 0
  5a00: s_nop 0
  5a04: s_nop 0
  5a08: buffer_load_format_x v11, v10, s[12:15], 0 idxen
  5a10: s_andn2_wrexec_b32 s6, s6
  5a14: s_cbranch_execnz -12                                 ; -> L_59e8
  5a18: s_mov_b32 exec_lo, s3
  5a1c: s_waitcnt vmcnt(0)
  5a20: v_lshrrev_b32_e32 v10, 27, v11
  5a24: v_and_b32_e32 v31, 0x1fe, v11
  5a2c: v_lshrrev_b32_e32 v23, 9, v11
  5a30: v_lshrrev_b32_e32 v26, 18, v11
  5a34: v_and_b32_e32 v11, 1, v11
  5a38: v_subrev_nc_u32_e32 v10, 24, v10
  5a3c: v_add_nc_u32_e32 v13, v13, v7
  5a40: v_and_b32_e32 v32, 0x1fe, v23
  5a48: v_and_b32_e32 v23, 1, v23
  5a4c: v_cmp_eq_u32_e32 vcc_lo, 1, v11
  5a50: v_cvt_f32_i32_e32 v10, v10
  5a54: v_and_b32_e32 v33, 0x1fe, v26
  5a5c: v_and_b32_e32 v26, 1, v26
  5a60: v_cvt_f32_u32_e32 v31, v31
  5a64: v_cndmask_b32_e64 v11, 1.0, -1.0, vcc_lo
  5a6c: v_exp_f32_e32 v10, v10
  5a70: v_cmp_eq_u32_e32 vcc_lo, 1, v23
  5a74: v_cvt_f32_u32_e32 v32, v32
  5a78: v_cvt_f32_u32_e32 v33, v33
  5a7c: v_mul_lo_u32 v13, v13, v8
  5a84: s_mov_b32 s3, exec_lo
  5a88: s_mov_b32 s6, exec_lo
  5a8c: v_mul_legacy_f32_e32 v38, v10, v0
  5a90: v_cndmask_b32_e64 v10, 1.0, -1.0, vcc_lo
  5a98: v_cmp_eq_u32_e32 vcc_lo, 1, v26
  5a9c: v_add_nc_u32_e32 v13, 1, v13
  5aa0: v_mul_legacy_f32_e32 v26, v38, v31
  5aa4: v_mul_legacy_f32_e32 v31, v38, v32
  5aa8: v_cndmask_b32_e64 v23, 1.0, -1.0, vcc_lo
  5ab0: v_mul_legacy_f32_e32 v0, v38, v33
  5ab4: v_mul_legacy_f32_e32 v11, v26, v11
  5ab8: v_mul_legacy_f32_e32 v10, v31, v10
  5abc: v_mul_legacy_f32_e32 v0, v0, v23
L_5ac0:
  5ac0: v_readfirstlane_b32 s7, v9
  5ac4: v_cmpx_eq_u32_e32 s7, v9
  5ac8: s_load_dwordx4 s[12:15], s[10:11], s7
  5ad0: s_waitcnt lgkmcnt(0)
  5ad4: s_nop 0
  5ad8: s_nop 0
  5adc: s_nop 0
  5ae0: buffer_load_format_x v23, v13, s[12:15], 0 idxen
  5ae8: s_andn2_wrexec_b32 s6, s6
  5aec: s_cbranch_execnz -12                                 ; -> L_5ac0
  5af0: s_mov_b32 exec_lo, s3
  5af4: s_waitcnt vmcnt(0)
  5af8: v_lshrrev_b32_e32 v13, 27, v23
  5afc: v_and_b32_e32 v32, 0x1fe, v23
  5b04: v_lshrrev_b32_e32 v31, 18, v23
  5b08: v_lshrrev_b32_e32 v26, 9, v23
  5b0c: v_and_b32_e32 v23, 1, v23
  5b10: v_subrev_nc_u32_e32 v13, 24, v13
  5b14: v_add_nc_u32_e32 v7, v12, v7
  5b18: v_and_b32_e32 v33, 0x1fe, v31
  5b20: v_and_b32_e32 v12, 0x1fe, v26
  5b28: v_cmp_eq_u32_e32 vcc_lo, 1, v23
  5b2c: v_cvt_f32_i32_e32 v13, v13
  5b30: v_and_b32_e32 v26, 1, v26
  5b34: v_and_b32_e32 v31, 1, v31
  5b38: v_mul_lo_u32 v7, v7, v8
  5b40: v_cndmask_b32_e64 v38, 1.0, -1.0, vcc_lo
  5b48: v_exp_f32_e32 v13, v13
  5b4c: v_cmp_eq_u32_e32 vcc_lo, 1, v26
  5b50: v_cvt_f32_u32_e32 v8, v12
  5b54: v_cvt_f32_u32_e32 v32, v32
  5b58: v_cvt_f32_u32_e32 v12, v33
  5b5c: s_mov_b32 s3, exec_lo
  5b60: v_cndmask_b32_e64 v23, 1.0, -1.0, vcc_lo
  5b68: v_cmp_eq_u32_e32 vcc_lo, 1, v31
  5b6c: v_add_nc_u32_e32 v7, 1, v7
  5b70: s_mov_b32 s6, exec_lo
  5b74: v_mul_legacy_f32_e32 v13, v13, v35
  5b78: v_cndmask_b32_e64 v31, 1.0, -1.0, vcc_lo
  5b80: v_mul_legacy_f32_e32 v32, v13, v32
  5b84: v_mul_legacy_f32_e32 v8, v13, v8
  5b88: v_mul_legacy_f32_e32 v26, v13, v12
  5b8c: v_fmac_f32_e32 v11, v32, v38
  5b90: v_fmac_f32_e32 v10, v8, v23
  5b94: v_fmac_f32_e32 v0, v26, v31
L_5b98:
  5b98: v_readfirstlane_b32 s7, v9
  5b9c: v_cmpx_eq_u32_e32 s7, v9
  5ba0: s_load_dwordx4 s[12:15], s[10:11], s7
  5ba8: s_waitcnt lgkmcnt(0)
  5bac: s_nop 0
  5bb0: s_nop 0
  5bb4: s_nop 0
  5bb8: buffer_load_format_x v8, v7, s[12:15], 0 idxen
  5bc0: s_andn2_wrexec_b32 s6, s6
  5bc4: s_cbranch_execnz -12                                 ; -> L_5b98
  5bc8: s_mov_b32 exec_lo, s3
  5bcc: s_waitcnt vmcnt(0)
  5bd0: v_lshrrev_b32_e32 v7, 27, v8
  5bd4: v_and_b32_e32 v13, 0x1fe, v8
  5bdc: v_lshrrev_b32_e32 v9, 9, v8
  5be0: v_lshrrev_b32_e32 v12, 18, v8
  5be4: v_and_b32_e32 v8, 1, v8
  5be8: v_subrev_nc_u32_e32 v7, 24, v7
  5bec: v_cvt_f32_u32_e32 v13, v13
  5bf0: v_and_b32_e32 v23, 0x1fe, v9
  5bf8: v_and_b32_e32 v9, 1, v9
  5bfc: v_cmp_eq_u32_e32 vcc_lo, 1, v8
  5c00: v_cvt_f32_i32_e32 v7, v7
  5c04: v_and_b32_e32 v26, 0x1fe, v12
  5c0c: v_and_b32_e32 v12, 1, v12
  5c10: v_cvt_f32_u32_e32 v23, v23
  5c14: v_cndmask_b32_e64 v8, 1.0, -1.0, vcc_lo
  5c1c: v_exp_f32_e32 v38, v7
  5c20: v_cmp_eq_u32_e32 vcc_lo, 1, v9
  5c24: v_cvt_f32_u32_e32 v26, v26
  5c28: v_cndmask_b32_e64 v9, 1.0, -1.0, vcc_lo
  5c30: v_cmp_eq_u32_e32 vcc_lo, 1, v12
  5c34: v_mul_legacy_f32_e32 v32, v38, v27
  5c38: v_cndmask_b32_e64 v38, 1.0, -1.0, vcc_lo
  5c40: v_mul_legacy_f32_e32 v13, v32, v13
  5c44: v_mul_legacy_f32_e32 v23, v32, v23
  5c48: v_mul_legacy_f32_e32 v7, v32, v26
  5c4c: v_fmac_f32_e32 v11, v13, v8
  5c50: v_fmac_f32_e32 v10, v23, v9
  5c54: v_fmac_f32_e32 v0, v7, v38
L_5c58:
  5c58: s_mov_b32 exec_lo, s2
  5c5c: v_and_b32_e32 v7, 0x7fffffff, v11
  5c64: v_and_b32_e32 v8, 0x7fffffff, v10
  5c6c: v_and_b32_e32 v9, 0x7fffffff, v0
  5c74: v_cmp_nle_f32_e32 vcc_lo, 0, v11
  5c78: s_load_dwordx8 s[8:15], s[56:57], 0x220
  5c80: v_med3_f32 v7, v7, 0, 0x477f8000                     ; 0x477f8000=65408f
  5c8c: v_med3_f32 v8, v8, 0, 0x477f8000                     ; 0x477f8000=65408f
  5c98: v_med3_f32 v9, v9, 0, 0x477f8000                     ; 0x477f8000=65408f
  5ca4: v_cndmask_b32_e64 v11, 0, 1, vcc_lo
  5cac: v_cmp_le_f32_e32 vcc_lo, 0, v10
  5cb0: v_max3_f32 v12, 0x37800000, v7, v8                   ; 0x37800000=1.525879e-05f
  5cbc: v_cndmask_b32_e64 v10, 0x200, 0, vcc_lo
  5cc8: v_cmp_le_f32_e32 vcc_lo, 0, v0
  5ccc: v_max_f32_e32 v12, v12, v9
  5cd0: v_cndmask_b32_e64 v0, 0x40000, 0, vcc_lo
  5cdc: v_add_nc_u32_e32 v12, 0x7804000, v12
  5ce4: v_or3_b32 v0, v10, v11, v0
  5cec: v_and_b32_e32 v26, 0x7f800000, v12
  5cf4: v_add_f32_e32 v8, v26, v8
  5cf8: v_add_f32_e32 v9, v26, v9
  5cfc: v_lshl_add_u32 v13, v26, 4, 0x10000000               ; 0x10000000=f16(0,0.00048828)
  5d08: v_add_f32_e32 v7, v26, v7
  5d0c: v_lshlrev_b32_e32 v8, 9, v8
  5d10: v_lshlrev_b32_e32 v23, 18, v9
  5d14: v_and_b32_e32 v7, 0x1fe, v7
  5d1c: v_or3_b32 v8, v23, v13, v8
  5d24: v_and_b32_e32 v10, 0xfffbfc00, v8
  5d2c: v_or3_b32 v7, v0, v7, v10
  5d34: v_mov_b32_e32 v8, v7
  5d38: v_mov_b32_e32 v9, v7
  5d3c: v_mov_b32_e32 v10, v7
  5d40: s_waitcnt lgkmcnt(0)
  5d44: image_store v[7:10], v[5:6], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_5d4c:
  5d4c: s_mov_b32 exec_lo, s64
  5d50: v_nop
  5d54: s_load_dwordx8 s[8:15], s[56:57], 0x240
  5d5c: s_andn2_b32 vcc_lo, exec_lo, s61
  5d60: s_waitcnt lgkmcnt(0)
  5d64: image_load v[31:33], v[5:6], s[8:15] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  5d6c: s_waitcnt vmcnt(0)
  5d70: image_store v[30:33], v[5:6], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  5d78: s_cbranch_vccz 5                                     ; -> L_5d90
  5d7c: s_andn2_b32 vcc_lo, exec_lo, s62
  5d80: s_cbranch_vccnz 6                                    ; -> L_5d9c
  5d84: s_buffer_load_dword s1, s[28:31], 16
  5d8c: s_branch 6                                           ; -> L_5da8
L_5d90:
  5d90: s_buffer_load_dword s1, s[28:31], null
  5d98: s_branch 3                                           ; -> L_5da8
L_5d9c:
  5d9c: s_buffer_load_dword s1, s[28:31], 32
  5da4: s_nop 0
L_5da8:
  5da8: s_waitcnt lgkmcnt(0)
  5dac: v_mov_b32_e32 v0, s1
  5db0: s_load_dwordx4 s[24:27], s[56:57], 0x200
  5db8: v_cvt_f32_u32_e32 v7, v5
  5dbc: v_cvt_f32_u32_e32 v10, v6
  5dc0: s_mov_b32 s36, exec_lo
  5dc4: v_fmac_f32_e32 v7, v0, v10
  5dc8: v_mul_legacy_f32_e32 v0, 0x40400000, v7              ; 0x40400000=3f
  5dd0: v_cvt_u32_f32_e32 v0, v0
  5dd4: v_cmpx_eq_u32_e32 0, v22
  5dd8: s_cbranch_execz 74                                   ; -> L_5f04
  5ddc: v_mul_legacy_f32_e32 v8, 0x44ffe000, v35             ; 0x44ffe000=2047f
  5de4: v_mul_legacy_f32_e32 v9, 0x44ffe000, v27             ; 0x44ffe000=2047f
  5dec: v_cmp_ne_u32_e32 vcc_lo, 0, v34
  5df0: v_cmp_ne_u32_e64 s1, 0, v29
  5df8: v_lshlrev_b32_e32 v18, 11, v28
  5dfc: v_lshlrev_b32_e32 v17, 10, v24
  5e00: v_cvt_u32_f32_e32 v23, v9
  5e04: v_cndmask_b32_e64 v11, 0, 0x80000000, vcc_lo         ; 0x80000000=-0f
  5e10: v_cndmask_b32_e64 v10, 0, 2.0, s1
  5e18: v_cvt_u32_f32_e32 v8, v8
  5e1c: v_lshlrev_b32_e32 v13, 27, v20
  5e20: v_cmp_ne_u32_e32 vcc_lo, 0, v16
  5e24: v_cmp_ne_u32_e64 s1, 0, v36
  5e2c: s_load_dwordx4 s[8:11], s[56:57], 0x1c0
  5e34: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  5e3c: v_cvt_f16_f32_e32 v12, v30
  5e40: v_or3_b32 v31, v11, v10, v8
  5e48: v_lshl_or_b32 v9, v23, 16, v13
  5e50: v_cndmask_b32_e64 v16, 0, 0x8000, s1
  5e5c: v_cndmask_b32_e64 v20, 0, 0x10000000, vcc_lo         ; 0x10000000=f16(0,0.00048828)
  5e68: v_and_b32_e32 v18, 0xffff800, v18
  5e70: v_and_b32_e32 v11, 0x7fff, v12
  5e78: v_and_b32_e32 v27, 0x1fc00, v17
  5e80: v_lshlrev_b32_e32 v22, 17, v25
  5e84: v_and_b32_e32 v21, 0x3ff, v21
  5e8c: v_or3_b32 v23, v31, v18, v20
  5e94: v_mov_b32_e32 v20, v19
  5e98: v_cvt_u32_f32_e32 v7, v7
  5e9c: v_add_nc_u32_e32 v12, 2, v0
  5ea0: v_or3_b32 v8, v27, v22, v21
  5ea8: v_or3_b32 v27, v9, v16, v11
  5eb0: v_mov_b32_e32 v22, v19
  5eb4: v_mov_b32_e32 v21, v19
  5eb8: v_add_nc_u32_e32 v13, 1, v0
  5ebc: v_mov_b32_e32 v11, v8
  5ec0: v_mov_b32_e32 v10, v8
  5ec4: v_mov_b32_e32 v9, v8
  5ec8: v_mov_b32_e32 v26, v23
  5ecc: v_mov_b32_e32 v25, v23
  5ed0: v_mov_b32_e32 v24, v23
  5ed4: v_mov_b32_e32 v30, v27
  5ed8: v_mov_b32_e32 v29, v27
  5edc: v_mov_b32_e32 v28, v27
  5ee0: s_waitcnt lgkmcnt(0)
  5ee4: buffer_store_format_xyzw v[27:30], v0, s[24:27], 0 idxen
  5eec: buffer_store_format_xyzw v[8:11], v13, s[24:27], 0 idxen
  5ef4: buffer_store_format_xyzw v[23:26], v12, s[24:27], 0 idxen
  5efc: buffer_store_format_xyzw v[19:22], v7, s[8:11], 0 idxen
L_5f04:
  5f04: s_andn2_b32 exec_lo, s36, exec_lo
  5f08: s_cbranch_execz 0x78                                 ; -> L_60ec
  5f0c: v_mov_b32_e32 v7, 0xc47a0000                         ; 0xc47a0000=-1000f
  5f14: s_mov_b32 s37, exec_lo
  5f18: v_cmpx_lt_i32_e32 -1, v19
  5f1c: s_cbranch_execz 96                                   ; -> L_60a0
  5f20: s_mov_b32 s38, exec_lo
  5f24: v_cmpx_eq_u32_e32 31, v20
  5f28: s_cbranch_execz 87                                   ; -> L_6088
  5f2c: v_mov_b32_e32 v7, 0xc47a0000                         ; 0xc47a0000=-1000f
  5f34: s_and_saveexec_b32 s39, s0
  5f38: s_cbranch_execz 82                                   ; -> L_6084
  5f3c: v_cmp_neq_f32_e32 vcc_lo, -1.0, v17
  5f40: v_cmp_neq_f32_e64 s0, -1.0, v18
  5f48: v_mov_b32_e32 v7, 0xc47a0000                         ; 0xc47a0000=-1000f
  5f50: s_and_b32 s0, vcc_lo, s0
  5f54: s_and_saveexec_b32 s48, s0
  5f58: s_cbranch_execz 74                                   ; -> L_6084
  5f5c: s_load_dwordx4 s[0:3], s[4:5], 0x1080
  5f64: s_buffer_load_dwordx2 s[6:7], s[32:35], 68
  5f6c: s_waitcnt lgkmcnt(0)
  5f70: s_buffer_load_dword s8, s[0:3], 0xb14
  5f78: v_mul_f32_e32 v7, s6, v17
  5f7c: v_mul_f32_e32 v8, s7, v18
  5f80: v_cvt_u32_f32_e32 v9, v7
  5f84: v_cvt_u32_f32_e32 v10, v8
  5f88: v_mov_b32_e32 v7, 0xc47a0000                         ; 0xc47a0000=-1000f
  5f90: s_waitcnt lgkmcnt(0)
  5f94: v_cmp_eq_f32_e64 s6, s8, -1.0
  5f9c: s_and_b32 vcc_lo, exec_lo, s6
  5fa0: s_cbranch_vccnz 4                                    ; -> L_5fb4
  5fa4: s_buffer_load_dword s0, s[0:3], 0x930
  5fac: s_waitcnt lgkmcnt(0)
  5fb0: v_mov_b32_e32 v7, s0
L_5fb4:
  5fb4: s_load_dwordx8 s[8:15], s[4:5], 0xfa0
  5fbc: s_load_dwordx8 s[16:23], s[4:5], 0x980
  5fc4: s_waitcnt lgkmcnt(0)
  5fc8: image_load v8, v[9:10], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5fd0: image_load v9, v[9:10], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  5fd8: s_waitcnt vmcnt(1)
  5fdc: v_cmp_lt_f32_e32 vcc_lo, 0, v8
  5fe0: s_waitcnt vmcnt(0)
  5fe4: s_mov_b32 null, 0
  5fe8: v_cmp_lt_f32_e64 s0, 0, v9
  5ff0: s_or_b32 s0, vcc_lo, s0
  5ff4: s_and_saveexec_b32 s6, s0
  5ff8: s_cbranch_execz 34                                   ; -> L_6084
  5ffc: s_mov_b32 s7, exec_lo
  6000: v_cmpx_gt_f32_e32 v9, v8
  6004: s_cbranch_execz 7                                    ; -> L_6024
  6008: s_load_dwordx4 s[0:3], s[4:5], 0x380
  6010: s_waitcnt lgkmcnt(0)
  6014: s_buffer_load_dword s0, s[0:3], 0x370
  601c: s_waitcnt lgkmcnt(0)
  6020: v_mov_b32_e32 v7, s0
L_6024:
  6024: s_andn2_b32 exec_lo, s7, exec_lo
  6028: s_cbranch_execz 22                                   ; -> L_6084
  602c: s_buffer_load_dwordx2 s[4:5], s[32:35], 8
  6034: s_buffer_load_dwordx4 s[0:3], s[32:35], 40
  603c: s_waitcnt lgkmcnt(0)
  6040: s_buffer_load_dword s3, s[44:47], 0xc8
  6048: v_fma_f32 v9, v17, 2.0, -1.0
  6050: v_add_f32_e64 v7, s5, 1.0
  6058: v_sub_f32_e32 v7, v7, v8
  605c: v_fma_f32 v8, v18, -2.0, 1.0
  6064: v_rcp_f32_e32 v7, v7
  6068: v_fma_f32 v8, v8, s1, s2
  6070: v_fmac_f32_e32 v8, s0, v9
  6074: v_mul_legacy_f32_e32 v7, s4, v7
  6078: s_waitcnt lgkmcnt(0)
  607c: v_fma_f32 v7, v7, v8, -s3
L_6084:
  6084: s_mov_b32 exec_lo, s39
L_6088:
  6088: s_andn2_b32 exec_lo, s38, exec_lo
  608c: s_cbranch_execz 4                                    ; -> L_60a0
  6090: buffer_load_dword v7, v20, s[40:43], 0 idxen
  6098: s_waitcnt vmcnt(0)
  609c: v_cvt_f32_f16_e32 v7, v7
L_60a0:
  60a0: s_mov_b32 exec_lo, s37
  60a4: s_buffer_load_dword s0, s[28:31], 0x2f0
  60ac: v_mov_b32_e32 v8, v7
  60b0: v_mov_b32_e32 v9, v7
  60b4: v_mov_b32_e32 v10, v7
  60b8: v_add_nc_u32_e32 v11, 1, v0
  60bc: v_mov_b32_e32 v16, 0
  60c0: v_mov_b32_e32 v17, 0
  60c4: v_mov_b32_e32 v18, 0
  60c8: v_mov_b32_e32 v19, 0
  60cc: v_mov_b32_e32 v15, 0xffff
  60d4: s_waitcnt lgkmcnt(0)
  60d8: buffer_store_format_xyzw v[7:10], v0, s[24:27], 0 idxen
  60e0: buffer_store_format_xyzw v[16:19], v11, s[24:27], 0 idxen
  60e8: v_mov_b32_e32 v14, s0
L_60ec:
  60ec: s_mov_b32 exec_lo, s36
  60f0: s_load_dwordx8 s[0:7], s[56:57], 0x260
  60f8: v_nop
  60fc: s_mov_b32 s8, exec_lo
  6100: v_cmpx_eq_u32_e32 0xffff, v15
  6108: s_cbranch_execz 17                                   ; -> L_6150
  610c: v_mov_b32_e32 v0, 0xffff
  6114: s_mov_b32 s9, exec_lo
  6118: v_cmpx_ne_u32_e32 0xffff, v14
  6120: s_cbranch_execz 7                                    ; -> L_6140
  6124: v_mov_b32_e32 v0, v14
  6128: v_mov_b32_e32 v15, v14
  612c: v_mov_b32_e32 v16, v14
  6130: v_mov_b32_e32 v17, v14
  6134: s_waitcnt lgkmcnt(0)
  6138: image_store v[14:17], v[5:6], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_6140:
  6140: s_mov_b32 exec_lo, s9
  6144: v_mov_b32_e32 v15, 0xffff
  614c: v_mov_b32_e32 v14, v0
L_6150:
  6150: s_andn2_b32 exec_lo, s8, exec_lo
  6154: s_cbranch_execz 8                                    ; -> L_6178
  6158: v_or_b32_e32 v7, 0x8000, v15
  6160: v_mov_b32_e32 v8, v7
  6164: v_mov_b32_e32 v9, v7
  6168: v_mov_b32_e32 v10, v7
  616c: s_waitcnt lgkmcnt(0)
  6170: image_store v[7:10], v[5:6], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_6178:
  6178: s_mov_b32 exec_lo, s58
  617c: s_waitcnt lgkmcnt(0)
  6180: v_nop
  6184: s_bcnt1_i32_b32 s0, exec_lo
  6188: s_cbranch_scc0 85                                    ; -> L_62e0
  618c: s_load_dwordx4 s[4:7], s[56:57], 0x160
  6194: v_mov_b32_e32 v0, 1
L_6198:
  6198: v_cmp_ne_u32_e32 vcc_lo, 0, v0
  619c: v_mov_b32_e32 v0, 0
  61a0: s_and_saveexec_b32 s1, vcc_lo
  61a4: s_cbranch_execz 74                                   ; -> L_62d0
  61a8: v_readfirstlane_b32 s9, v15
  61ac: v_cmp_ne_u32_e32 vcc_lo, 0xffff, v15
  61b4: v_cmp_eq_u32_e64 s0, s9, v15
  61bc: s_and_b32 s2, vcc_lo, s0
  61c0: s_and_saveexec_b32 s8, s2
  61c4: s_cbranch_execz 62                                   ; -> L_62c0
  61c8: v_mov_b32_e32 v7, 1
  61cc: v_mov_b32_e32 v8, 0
  61d0: s_or_saveexec_b32 s10, -1
  61d4: v_mov_b32_e32 v1, 0
  61d8: v_mov_b32_e32 v2, 0
  61dc: v_cndmask_b32_e64 v1, v1, v7, s10
  61e4: v_cndmask_b32_e64 v2, v2, v8, s10
  61ec: v_mov_b32_dpp v3, v1 dpp8:[1,0,3,2,5,4,7,6]
  61f4: v_mov_b32_dpp v4, v2 dpp8:[1,0,3,2,5,4,7,6]
  61fc: v_add_co_u32 v1, vcc_lo, v3, v1
  6204: v_add_co_ci_u32_e32 v2, vcc_lo, v4, v2, vcc_lo
  6208: v_mov_b32_dpp v3, v1 dpp8:[2,2,0,0,6,6,4,4]
  6210: v_mov_b32_dpp v4, v2 dpp8:[2,2,0,0,6,6,4,4]
  6218: v_add_co_u32 v1, vcc_lo, v3, v1
  6220: v_add_co_ci_u32_e32 v2, vcc_lo, v4, v2, vcc_lo
  6224: v_mov_b32_dpp v3, v1 dpp8:[4,4,4,4,0,0,0,0]
  622c: v_mov_b32_dpp v4, v2 dpp8:[4,4,4,4,0,0,0,0]
  6234: v_add_co_u32 v1, vcc_lo, v3, v1
  623c: v_add_co_ci_u32_e32 v2, vcc_lo, v4, v2, vcc_lo
  6240: v_mov_b32_dpp v3, v1 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  6248: v_mov_b32_dpp v4, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  6250: v_add_co_u32 v1, vcc_lo, v3, v1
  6258: v_add_co_ci_u32_e32 v2, vcc_lo, v4, v2, vcc_lo
  625c: v_permlanex16_b32 v3, v1, 0, 0
  6264: v_permlanex16_b32 v4, v2, 0, 0
  626c: v_add_co_u32 v1, vcc_lo, v3, v1
  6274: v_add_co_ci_u32_e32 v2, vcc_lo, v4, v2, vcc_lo
  6278: v_readlane_b32 s2, v1, 0
  6280: v_readlane_b32 s3, v2, 0
  6288: s_mov_b32 exec_lo, s10
  628c: v_mbcnt_lo_u32_b32 v0, -1, 0
  6294: s_ff1_i32_b32 s10, exec_lo
  6298: s_mov_b32 s3, exec_lo
  629c: v_cmpx_eq_i32_e32 s10, v0
  62a0: s_cbranch_execz 7                                    ; -> L_62c0
  62a4: s_nop 0
  62a8: v_mov_b32_e32 v0, s2
  62ac: v_mov_b32_e32 v5, s9
  62b0: s_waitcnt lgkmcnt(0)
  62b4: buffer_atomic_add v0, v5, s[4:7], 0 idxen
  62bc: s_nop 0
L_62c0:
  62c0: s_mov_b32 exec_lo, s8
  62c4: v_cndmask_b32_e64 v0, 0, 1, s0
  62cc: v_xor_b32_e32 v0, 1, v0
L_62d0:
  62d0: s_mov_b32 exec_lo, s1
  62d4: v_cmp_ne_u32_e32 vcc_lo, 0, v0
  62d8: s_bcnt1_i32_b32 s0, vcc_lo
  62dc: s_cbranch_scc1 -82                                   ; -> L_6198
L_62e0:
  62e0: s_bcnt1_i32_b32 s0, exec_lo
  62e4: s_cbranch_scc0 86                                    ; -> L_6440
  62e8: s_waitcnt lgkmcnt(0)
  62ec: s_load_dwordx4 s[4:7], s[56:57], 0x1e0
  62f4: v_mov_b32_e32 v0, 1
L_62f8:
  62f8: v_cmp_ne_u32_e32 vcc_lo, 0, v0
  62fc: v_mov_b32_e32 v0, 0
  6300: s_and_saveexec_b32 s1, vcc_lo
  6304: s_cbranch_execz 74                                   ; -> L_6430
  6308: v_readfirstlane_b32 s9, v14
  630c: v_cmp_ne_u32_e32 vcc_lo, 0xffff, v14
  6314: v_cmp_eq_u32_e64 s0, s9, v14
  631c: s_and_b32 s2, vcc_lo, s0
  6320: s_and_saveexec_b32 s8, s2
  6324: s_cbranch_execz 62                                   ; -> L_6420
  6328: v_mov_b32_e32 v7, 1
  632c: v_mov_b32_e32 v8, 0
  6330: s_or_saveexec_b32 s10, -1
  6334: v_mov_b32_e32 v1, 0
  6338: v_mov_b32_e32 v2, 0
  633c: v_cndmask_b32_e64 v1, v1, v7, s10
  6344: v_cndmask_b32_e64 v2, v2, v8, s10
  634c: v_mov_b32_dpp v3, v1 dpp8:[1,0,3,2,5,4,7,6]
  6354: v_mov_b32_dpp v4, v2 dpp8:[1,0,3,2,5,4,7,6]
  635c: v_add_co_u32 v1, vcc_lo, v3, v1
  6364: v_add_co_ci_u32_e32 v2, vcc_lo, v4, v2, vcc_lo
  6368: v_mov_b32_dpp v3, v1 dpp8:[2,2,0,0,6,6,4,4]
  6370: v_mov_b32_dpp v4, v2 dpp8:[2,2,0,0,6,6,4,4]
  6378: v_add_co_u32 v1, vcc_lo, v3, v1
  6380: v_add_co_ci_u32_e32 v2, vcc_lo, v4, v2, vcc_lo
  6384: v_mov_b32_dpp v3, v1 dpp8:[4,4,4,4,0,0,0,0]
  638c: v_mov_b32_dpp v4, v2 dpp8:[4,4,4,4,0,0,0,0]
  6394: v_add_co_u32 v1, vcc_lo, v3, v1
  639c: v_add_co_ci_u32_e32 v2, vcc_lo, v4, v2, vcc_lo
  63a0: v_mov_b32_dpp v3, v1 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  63a8: v_mov_b32_dpp v4, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  63b0: v_add_co_u32 v1, vcc_lo, v3, v1
  63b8: v_add_co_ci_u32_e32 v2, vcc_lo, v4, v2, vcc_lo
  63bc: v_permlanex16_b32 v3, v1, 0, 0
  63c4: v_permlanex16_b32 v4, v2, 0, 0
  63cc: v_add_co_u32 v1, vcc_lo, v3, v1
  63d4: v_add_co_ci_u32_e32 v2, vcc_lo, v4, v2, vcc_lo
  63d8: v_readlane_b32 s2, v1, 0
  63e0: v_readlane_b32 s3, v2, 0
  63e8: s_mov_b32 exec_lo, s10
  63ec: v_mbcnt_lo_u32_b32 v0, -1, 0
  63f4: s_ff1_i32_b32 s10, exec_lo
  63f8: s_mov_b32 s3, exec_lo
  63fc: v_cmpx_eq_i32_e32 s10, v0
  6400: s_cbranch_execz 7                                    ; -> L_6420
  6404: s_nop 0
  6408: v_mov_b32_e32 v0, s2
  640c: v_mov_b32_e32 v5, s9
  6410: s_waitcnt lgkmcnt(0)
  6414: buffer_atomic_add v0, v5, s[4:7], 0 idxen
  641c: s_nop 0
L_6420:
  6420: s_mov_b32 exec_lo, s8
  6424: v_cndmask_b32_e64 v0, 0, 1, s0
  642c: v_xor_b32_e32 v0, 1, v0
L_6430:
  6430: s_mov_b32 exec_lo, s1
  6434: v_cmp_ne_u32_e32 vcc_lo, 0, v0
  6438: s_bcnt1_i32_b32 s0, vcc_lo
  643c: s_cbranch_scc1 -82                                   ; -> L_62f8
L_6440:
  6440: s_endpgm
  6444: s_nop 0
L_6448:
  6448: s_branch -889                                        ; -> L_5668
  644c: s_endpgm
  6450: s_endpgm

; === EMBEDDED CONSTANT POOL (4608 bytes / 1152 dwords) ===
;   +0000: 0x3f800000 0x00000000 0x00000000 0x00000000  | f32:          1          0          0          0
;   +0010: 0x3f800000 0x00000000 0x00000000 0x00000000  | f32:          1          0          0          0
;   +0020: 0x3f800000 0x3f800000 0x00000000 0x00000000  | f32:          1          1          0          0
;   +0030: 0x00000000 0x3f6c835e 0x3ec3ef15 0x00000000  | f32:          0    0.92388   0.382683          0
;   +0040: 0xbec3ef15 0x3f6c835e 0x3f800000 0x00000000  | f32:  -0.382683    0.92388          1          0
;   +0050: 0x00000000 0x00000000 0x3f3504f3 0x3f3504f3  | f32:          0          0   0.707107   0.707107
;   +0060: 0x00000000 0xbf3504f3 0x3f3504f3 0x3f800000  | f32:          0  -0.707107   0.707107          1
;   +0070: 0x00000000 0x00000000 0x00000000 0x3ec3ef15  | f32:          0          0          0   0.382683
;   +0080: 0x3f6c835e 0x00000000 0xbf6c835e 0x3ec3ef15  | f32:    0.92388          0   -0.92388   0.382683
;   +0090: 0x3f6c835e 0x00000000 0xbec3ef15 0x00000000  | f32:    0.92388          0  -0.382683          0
;   +00a0: 0x3f800000 0x00000000 0x3ec3ef15 0x00000000  | f32:          1          0   0.382683          0
;   +00b0: 0x3f6c835e 0x3f6c835e 0x3e15f619 0xbeb504f3  | f32:    0.92388    0.92388   0.146447  -0.353553
;   +00c0: 0x00000000 0x3f6c835e 0x3ec3ef15 0x3ec3ef15  | f32:          0    0.92388   0.382683   0.382683
;   +00d0: 0xbeb504f3 0x3f5a8279 0x3f6c835e 0x3e8a8bd4  | f32:  -0.353553   0.853553    0.92388   0.270598
;   +00e0: 0xbe8a8bd4 0x00000000 0x3f3504f3 0x3f3504f3  | f32:  -0.270598          0   0.707107   0.707107
;   +00f0: 0x3ec3ef15 0xbf273d74 0x3f273d74 0x3f6c835e  | f32:   0.382683  -0.653281   0.653281    0.92388
;   +0100: 0x3eb504f3 0xbe15f619 0x00000000 0x3ec3ef15  | f32:   0.353553  -0.146447          0   0.382683
;   +0110: 0x3f6c835e 0x3ec3ef15 0xbf5a8279 0x3eb504f3  | f32:    0.92388   0.382683  -0.853553   0.353553
;   +0120: 0x3f3504f3 0x00000000 0xbf3504f3 0x00000000  | f32:   0.707107          0  -0.707107          0
;   +0130: 0x3f800000 0x00000000 0x3f3504f3 0x00000000  | f32:          1          0   0.707107          0
;   +0140: 0x3f3504f3 0x3f3504f3 0x3e8a8bd4 0xbf273d74  | f32:   0.707107   0.707107   0.270598  -0.653281
;   +0150: 0x00000000 0x3f6c835e 0x3ec3ef15 0x3f3504f3  | f32:          0    0.92388   0.382683   0.707107
;   +0160: 0xbe8a8bd4 0x3f273d74 0x3f3504f3 0x3effffff  | f32:  -0.270598   0.653281   0.707107        0.5
;   +0170: 0xbeffffff 0x00000000 0x3f3504f3 0x3f3504f3  | f32:       -0.5          0   0.707107   0.707107
;   +0180: 0x3f3504f3 0xbeffffff 0x3effffff 0x3f3504f3  | f32:   0.707107       -0.5        0.5   0.707107
;   +0190: 0x3f273d74 0xbe8a8bd4 0x00000000 0x3ec3ef15  | f32:   0.653281  -0.270598          0   0.382683
;   +01a0: 0x3f6c835e 0x3f3504f3 0xbf273d74 0x3e8a8bd4  | f32:    0.92388   0.707107  -0.653281   0.270598
;   +01b0: 0x3ec3ef15 0x00000000 0xbf6c835e 0x00000000  | f32:   0.382683          0   -0.92388          0
;   +01c0: 0x3f800000 0x00000000 0x3f6c835e 0x00000000  | f32:          1          0    0.92388          0
;   +01d0: 0x3ec3ef15 0x3ec3ef15 0x3eb504f3 0xbf5a8279  | f32:   0.382683   0.382683   0.353553  -0.853553
;   +01e0: 0x00000000 0x3f6c835e 0x3ec3ef15 0x3f6c835e  | f32:          0    0.92388   0.382683    0.92388
;   +01f0: 0xbe15f619 0x3eb504f3 0x3ec3ef15 0x3f273d74  | f32:  -0.146447   0.353553   0.382683   0.653281
;   +0200: 0xbf273d74 0x00000000 0x3f3504f3 0x3f3504f3  | f32:  -0.653281          0   0.707107   0.707107
;   +0210: 0x3f6c835e 0xbe8a8bd4 0x3e8a8bd4 0x3ec3ef15  | f32:    0.92388  -0.270598   0.270598   0.382683
;   +0220: 0x3f5a8279 0xbeb504f3 0x00000000 0x3ec3ef15  | f32:   0.853553  -0.353553          0   0.382683
;   +0230: 0x3f6c835e 0x3f6c835e 0xbeb504f3 0x3e15f619  | f32:    0.92388    0.92388  -0.353553   0.146447
;   +0240: 0x3f6c835e 0x3ec3ef15 0x00000000 0xbec3ef15  | f32:    0.92388   0.382683          0  -0.382683
;   +0250: 0x3f6c835e 0x00000000 0x00000000 0x00000000  | f32:    0.92388          0          0          0
;   +0260: 0x3f800000 0x3f6c835e 0x3eb504f3 0x3e15f619  | f32:          1    0.92388   0.353553   0.146447
;   +0270: 0xbec3ef15 0x3f5a8279 0x3eb504f3 0x00000000  | f32:  -0.382683   0.853553   0.353553          0
;   +0280: 0xbec3ef15 0x3f6c835e 0x3f6c835e 0x3e8a8bd4  | f32:  -0.382683    0.92388    0.92388   0.270598
;   +0290: 0x3e8a8bd4 0xbec3ef15 0x3f273d74 0x3f273d74  | f32:   0.270598  -0.382683   0.653281   0.653281
;   +02a0: 0x00000000 0xbf3504f3 0x3f3504f3 0x3f6c835e  | f32:          0  -0.707107   0.707107    0.92388
;   +02b0: 0x3e15f619 0x3eb504f3 0xbec3ef15 0x3eb504f3  | f32:   0.146447   0.353553  -0.382683   0.353553
;   +02c0: 0x3f5a8279 0x00000000 0xbf6c835e 0x3ec3ef15  | f32:   0.853553          0   -0.92388   0.382683
;   +02d0: 0x3f5a8279 0x3ec3ef15 0xbeb504f3 0xbeb504f3  | f32:   0.853553   0.382683  -0.353553  -0.353553
;   +02e0: 0x3f6c835e 0x3e15f619 0x3ec3ef15 0x00000000  | f32:    0.92388   0.146447   0.382683          0
;   +02f0: 0x3f6c835e 0x3f5a8279 0x3efa4adc 0xbe3884cf  | f32:    0.92388   0.853553   0.488852  -0.180194
;   +0300: 0xbeb504f3 0x3f4c29a9 0x3efa4add 0x3ec3ef15  | f32:  -0.353553   0.797511   0.488852   0.382683
;   +0310: 0xbeb504f3 0x3f5a8279 0x3f5a8279 0x3f0545ea  | f32:  -0.353553   0.853553   0.853553   0.520598
;   +0320: 0x3ca8bd40 0xbeb504f3 0x3f0cbafa 0x3f41bfee  | f32:  0.0205981  -0.353553   0.549728   0.756835
;   +0330: 0x3ec3ef15 0xbf273d74 0x3f273d74 0x3f5a8279  | f32:   0.382683  -0.653281   0.653281   0.853553
;   +0340: 0x3ef23880 0x3e5f7e13 0xbeb504f3 0x3e5f7e12  | f32:   0.473087   0.218254  -0.353553   0.218254
;   +0350: 0x3f68db49 0x3ec3ef15 0xbf5a8279 0x3eb504f3  | f32:   0.909596   0.382683  -0.853553   0.353553
;   +0360: 0x3f273d74 0x3ec3ef15 0xbf273d74 0xbe8a8bd4  | f32:   0.653281   0.382683  -0.653281  -0.270598
;   +0370: 0x3f6c835e 0x3e8a8bd4 0x3f3504f3 0x00000000  | f32:    0.92388   0.270598   0.707107          0
;   +0380: 0x3f3504f3 0x3f273d74 0x3f1a827a 0xbeea09e6  | f32:   0.707107   0.653281   0.603553  -0.457107
;   +0390: 0xbe8a8bd4 0x3f3fffff 0x3f1a8279 0x3f3504f3  | f32:  -0.270598       0.75   0.603553   0.707107
;   +03a0: 0xbe8a8bd4 0x3f273d74 0x3f273d74 0x3f3b8798  | f32:  -0.270598   0.653281   0.653281   0.732538
;   +03b0: 0xbe43ef12 0xbe8a8bd4 0x3eec835e 0x3f583939  | f32:  -0.191342  -0.270598    0.46194   0.844623
;   +03c0: 0x3f3504f3 0xbeffffff 0x3effffff 0x3f273d74  | f32:   0.707107       -0.5        0.5   0.653281
;   +03d0: 0x3f3fffff 0x3dd413cc 0xbe8a8bd4 0x3dd413ce  | f32:       0.75   0.103553  -0.270598   0.103553
;   +03e0: 0x3f7504f3 0x3f3504f3 0xbf273d74 0x3e8a8bd4  | f32:   0.957107   0.707107  -0.653281   0.270598
;   +03f0: 0x3eb504f3 0x3ec3ef15 0xbf5a8279 0xbe15f619  | f32:   0.353553   0.382683  -0.853553  -0.146447
;   +0400: 0x3f6c835e 0x3eb504f3 0x3f6c835e 0x00000000  | f32:    0.92388   0.353553    0.92388          0
;   +0410: 0x3ec3ef15 0x3eb504f3 0x3f2e2134 0xbf2462e3  | f32:   0.382683   0.353553   0.680194  -0.642134
;   +0420: 0xbe15f619 0x3f37df84 0x3f2e2134 0x3f6c835e  | f32:  -0.146447   0.718254   0.680194    0.92388
;   +0430: 0xbe15f619 0x3eb504f3 0x3eb504f3 0x3f5fc863  | f32:  -0.146447   0.353553   0.353553   0.874151
;   +0440: 0xbeaa791e 0xbe15f619 0x3ece7ae8 0x3f673d74  | f32:  -0.332955  -0.146447   0.403281   0.903281
;   +0450: 0x3f6c835e 0xbe8a8bd4 0x3e8a8bd4 0x3eb504f3  | f32:    0.92388  -0.270598   0.270598   0.353553
;   +0460: 0x3f6f5def 0x3cdc77f0 0xbe15f619 0x3cdc77f0  | f32:   0.935027  0.0269127  -0.146447  0.0269127
;   +0470: 0x3f7d256e 0x3f6c835e 0xbeb504f3 0x3e15f619  | f32:   0.988852    0.92388  -0.353553   0.146447
;   +0480: 0x3f3504f3 0x3f3504f3 0x00000000 0xbf3504f3  | f32:   0.707107   0.707107          0  -0.707107
;   +0490: 0x3f3504f3 0x00000000 0x00000000 0x00000000  | f32:   0.707107          0          0          0
;   +04a0: 0x3f800000 0x3f3504f3 0x3f273d74 0x3e8a8bd4  | f32:          1   0.707107   0.653281   0.270598
;   +04b0: 0xbf3504f3 0x3f273d74 0x3e8a8bd4 0x00000000  | f32:  -0.707107   0.653281   0.270598          0
;   +04c0: 0xbec3ef15 0x3f6c835e 0x3f3504f3 0x3effffff  | f32:  -0.382683    0.92388   0.707107        0.5
;   +04d0: 0x3effffff 0xbf3504f3 0x3effffff 0x3effffff  | f32:        0.5  -0.707107        0.5        0.5
;   +04e0: 0x00000000 0xbf3504f3 0x3f3504f3 0x3f3504f3  | f32:          0  -0.707107   0.707107   0.707107
;   +04f0: 0x3e8a8bd4 0x3f273d74 0xbf3504f3 0x3e8a8bd4  | f32:   0.270598   0.653281  -0.707107   0.270598
;   +0500: 0x3f273d74 0x00000000 0xbf6c835e 0x3ec3ef15  | f32:   0.653281          0   -0.92388   0.382683
;   +0510: 0x3f273d74 0x3f3504f3 0xbe8a8bd4 0xbf273d74  | f32:   0.653281   0.707107  -0.270598  -0.653281
;   +0520: 0x3f3504f3 0x3e8a8bd4 0x3ec3ef15 0x00000000  | f32:   0.707107   0.270598   0.382683          0
;   +0530: 0x3f6c835e 0x3f273d74 0x3f41bfee 0x3ca8bd48  | f32:    0.92388   0.653281   0.756835  0.0205981
;   +0540: 0xbf273d74 0x3f0cbafa 0x3f0545ea 0x3ec3ef15  | f32:  -0.653281   0.549728   0.520598   0.382683
;   +0550: 0xbeb504f3 0x3f5a8279 0x3f273d74 0x3f30fbc5  | f32:  -0.353553   0.853553   0.653281   0.691342
;   +0560: 0x3e9e0874 0xbf273d74 0x3e9e0874 0x3f30fbc5  | f32:   0.308658  -0.653281   0.308658   0.691342
;   +0570: 0x3ec3ef15 0xbf273d74 0x3f273d74 0x3f273d74  | f32:   0.382683  -0.653281   0.653281   0.653281
;   +0580: 0x3f0545ea 0x3f0cbafa 0xbf273d74 0x3ca8bd48  | f32:   0.520598   0.549728  -0.653281  0.0205981
;   +0590: 0x3f41bfee 0x3ec3ef15 0xbf5a8279 0x3eb504f3  | f32:   0.756835   0.382683  -0.853553   0.353553
;   +05a0: 0x3effffff 0x3f3504f3 0xbeffffff 0xbeffffff  | f32:        0.5   0.707107       -0.5       -0.5
;   +05b0: 0x3f3504f3 0x3effffff 0x3f3504f3 0x00000000  | f32:   0.707107        0.5   0.707107          0
;   +05c0: 0x3f3504f3 0x3effffff 0x3f583939 0xbe43ef12  | f32:   0.707107        0.5   0.844623  -0.191342
;   +05d0: 0xbeffffff 0x3eec835e 0x3f3b8798 0x3f3504f3  | f32:       -0.5    0.46194   0.732538   0.707107
;   +05e0: 0xbe8a8bd4 0x3f273d74 0x3effffff 0x3f5a8278  | f32:  -0.270598   0.653281        0.5   0.853553
;   +05f0: 0x3e15f61a 0xbeffffff 0x3e15f61a 0x3f5a8278  | f32:   0.146447       -0.5   0.146447   0.853553
;   +0600: 0x3f3504f3 0xbeffffff 0x3effffff 0x3effffff  | f32:   0.707107       -0.5        0.5        0.5
;   +0610: 0x3f3b8798 0x3eec835e 0xbeffffff 0xbe43ef12  | f32:   0.732538    0.46194       -0.5  -0.191342
;   +0620: 0x3f583939 0x3f3504f3 0xbf273d74 0x3e8a8bd4  | f32:   0.844623   0.707107  -0.653281   0.270598
;   +0630: 0x3e8a8bd4 0x3f3504f3 0xbf273d74 0xbe8a8bd4  | f32:   0.270598   0.707107  -0.653281  -0.270598
;   +0640: 0x3f3504f3 0x3f273d74 0x3f6c835e 0x00000000  | f32:   0.707107   0.653281    0.92388          0
;   +0650: 0x3ec3ef15 0x3e8a8bd4 0x3f673d74 0xbeaa791e  | f32:   0.382683   0.270598   0.903281  -0.332955
;   +0660: 0xbe8a8bd4 0x3ece7ae8 0x3f5fc863 0x3f6c835e  | f32:  -0.270598   0.403281   0.874151    0.92388
;   +0670: 0xbe15f619 0x3eb504f3 0x3e8a8bd4 0x3f7641ae  | f32:  -0.146447   0.353553   0.270598    0.96194
;   +0680: 0x3d1be510 0xbe8a8bd4 0x3d1be510 0x3f7641ae  | f32:  0.0380602  -0.270598  0.0380602    0.96194
;   +0690: 0x3f6c835e 0xbe8a8bd4 0x3e8a8bd4 0x3e8a8bd4  | f32:    0.92388  -0.270598   0.270598   0.270598
;   +06a0: 0x3f5fc863 0x3ece7ae8 0xbe8a8bd4 0xbeaa791e  | f32:   0.874151   0.403281  -0.270598  -0.332955
;   +06b0: 0x3f673d74 0x3f6c835e 0xbeb504f3 0x3e15f619  | f32:   0.903281    0.92388  -0.353553   0.146447
;   +06c0: 0x3ec3ef15 0x3f6c835e 0x00000000 0xbf6c835e  | f32:   0.382683    0.92388          0   -0.92388
;   +06d0: 0x3ec3ef15 0x00000000 0x00000000 0x00000000  | f32:   0.382683          0          0          0
;   +06e0: 0x3f800000 0x3ec3ef15 0x3f5a8279 0x3eb504f3  | f32:          1   0.382683   0.853553   0.353553
;   +06f0: 0xbf6c835e 0x3eb504f3 0x3e15f619 0x00000000  | f32:   -0.92388   0.353553   0.146447          0
;   +0700: 0xbec3ef15 0x3f6c835e 0x3ec3ef15 0x3f273d74  | f32:  -0.382683    0.92388   0.382683   0.653281
;   +0710: 0x3f273d74 0xbf6c835e 0x3e8a8bd4 0x3e8a8bd4  | f32:   0.653281   -0.92388   0.270598   0.270598
;   +0720: 0x00000000 0xbf3504f3 0x3f3504f3 0x3ec3ef15  | f32:          0  -0.707107   0.707107   0.382683
;   +0730: 0x3eb504f3 0x3f5a8279 0xbf6c835e 0x3e15f619  | f32:   0.353553   0.853553   -0.92388   0.146447
;   +0740: 0x3eb504f3 0x00000000 0xbf6c835e 0x3ec3ef15  | f32:   0.353553          0   -0.92388   0.382683
;   +0750: 0x3eb504f3 0x3f6c835e 0xbe15f619 0xbf5a8279  | f32:   0.353553    0.92388  -0.146447  -0.853553
;   +0760: 0x3ec3ef15 0x3eb504f3 0x3ec3ef15 0x00000000  | f32:   0.382683   0.353553   0.382683          0
;   +0770: 0x3f6c835e 0x3eb504f3 0x3f68db49 0x3e5f7e12  | f32:    0.92388   0.353553   0.909596   0.218254
;   +0780: 0xbf5a8279 0x3e5f7e13 0x3ef23880 0x3ec3ef15  | f32:  -0.853553   0.218254   0.473087   0.382683
;   +0790: 0xbeb504f3 0x3f5a8279 0x3eb504f3 0x3f41bfee  | f32:  -0.353553   0.853553   0.353553   0.756835
;   +07a0: 0x3f0cbafa 0xbf5a8279 0x3ca8bd40 0x3f0545ea  | f32:   0.549728  -0.853553  0.0205981   0.520598
;   +07b0: 0x3ec3ef15 0xbf273d74 0x3f273d74 0x3eb504f3  | f32:   0.382683  -0.653281   0.653281   0.353553
;   +07c0: 0x3efa4add 0x3f4c29a9 0xbf5a8279 0xbe3884cf  | f32:   0.488852   0.797511  -0.853553  -0.180194
;   +07d0: 0x3efa4adc 0x3ec3ef15 0xbf5a8279 0x3eb504f3  | f32:   0.488852   0.382683  -0.853553   0.353553
;   +07e0: 0x3e8a8bd4 0x3f6c835e 0xbe8a8bd4 0xbf273d74  | f32:   0.270598    0.92388  -0.270598  -0.653281
;   +07f0: 0x3ec3ef15 0x3f273d74 0x3f3504f3 0x00000000  | f32:   0.382683   0.653281   0.707107          0
;   +0800: 0x3f3504f3 0x3e8a8bd4 0x3f7504f3 0x3dd413ce  | f32:   0.707107   0.270598   0.957107   0.103553
;   +0810: 0xbf273d74 0x3dd413cc 0x3f3fffff 0x3f3504f3  | f32:  -0.653281   0.103553       0.75   0.707107
;   +0820: 0xbe8a8bd4 0x3f273d74 0x3e8a8bd4 0x3f583939  | f32:  -0.270598   0.653281   0.270598   0.844623
;   +0830: 0x3eec835e 0xbf273d74 0xbe43ef12 0x3f3b8798  | f32:    0.46194  -0.653281  -0.191342   0.732538
;   +0840: 0x3f3504f3 0xbeffffff 0x3effffff 0x3e8a8bd4  | f32:   0.707107       -0.5        0.5   0.270598
;   +0850: 0x3f1a8279 0x3f3fffff 0xbf273d74 0xbeea09e6  | f32:   0.603553       0.75  -0.653281  -0.457107
;   +0860: 0x3f1a827a 0x3f3504f3 0xbf273d74 0x3e8a8bd4  | f32:   0.603553   0.707107  -0.653281   0.270598
;   +0870: 0x3e15f619 0x3f6c835e 0xbeb504f3 0xbeb504f3  | f32:   0.146447    0.92388  -0.353553  -0.353553
;   +0880: 0x3ec3ef15 0x3f5a8279 0x3f6c835e 0x00000000  | f32:   0.382683   0.853553    0.92388          0
;   +0890: 0x3ec3ef15 0x3e15f619 0x3f7d256e 0x3cdc77f0  | f32:   0.382683   0.146447   0.988852  0.0269127
;   +08a0: 0xbeb504f3 0x3cdc77f0 0x3f6f5def 0x3f6c835e  | f32:  -0.353553  0.0269127   0.935027    0.92388
;   +08b0: 0xbe15f619 0x3eb504f3 0x3e15f619 0x3f673d74  | f32:  -0.146447   0.353553   0.146447   0.903281
;   +08c0: 0x3ece7ae8 0xbeb504f3 0xbeaa791e 0x3f5fc863  | f32:   0.403281  -0.353553  -0.332955   0.874151
;   +08d0: 0x3f6c835e 0xbe8a8bd4 0x3e8a8bd4 0x3e15f619  | f32:    0.92388  -0.270598   0.270598   0.146447
;   +08e0: 0x3f2e2134 0x3f37df84 0xbeb504f3 0xbf2462e3  | f32:   0.680194   0.718254  -0.353553  -0.642134
;   +08f0: 0x3f2e2134 0x3f6c835e 0xbeb504f3 0x3e15f619  | f32:   0.680194    0.92388  -0.353553   0.146447
;   +0900: 0x3f800000 0x00000000 0x00000000 0x00000000  | f32:          1          0          0          0
;   +0910: 0x3f800000 0x00000000 0x00000000 0x00000000  | f32:          1          0          0          0
;   +0920: 0x3f800000 0x3f800000 0x00000000 0x00000000  | f32:          1          1          0          0
;   +0930: 0x00000000 0x3f6c835e 0x3ec3ef15 0x00000000  | f32:          0    0.92388   0.382683          0
;   +0940: 0xbec3ef15 0x3f6c835e 0x3f800000 0x00000000  | f32:  -0.382683    0.92388          1          0
;   +0950: 0x00000000 0x00000000 0x3f3504f3 0x3f3504f3  | f32:          0          0   0.707107   0.707107
;   +0960: 0x00000000 0xbf3504f3 0x3f3504f3 0x3f800000  | f32:          0  -0.707107   0.707107          1
;   +0970: 0x00000000 0x00000000 0x00000000 0x3ec3ef15  | f32:          0          0          0   0.382683
;   +0980: 0x3f6c835e 0x00000000 0xbf6c835e 0x3ec3ef15  | f32:    0.92388          0   -0.92388   0.382683
;   +0990: 0x3f6c835e 0x00000000 0xbec3ef15 0x00000000  | f32:    0.92388          0  -0.382683          0
;   +09a0: 0x3f800000 0x00000000 0x3ec3ef15 0x00000000  | f32:          1          0   0.382683          0
;   +09b0: 0x3f6c835e 0x3f6c835e 0x3e15f619 0xbeb504f3  | f32:    0.92388    0.92388   0.146447  -0.353553
;   +09c0: 0x00000000 0x3f6c835e 0x3ec3ef15 0x3ec3ef15  | f32:          0    0.92388   0.382683   0.382683
;   +09d0: 0xbeb504f3 0x3f5a8279 0x3f6c835e 0x3e8a8bd4  | f32:  -0.353553   0.853553    0.92388   0.270598
;   +09e0: 0xbe8a8bd4 0x00000000 0x3f3504f3 0x3f3504f3  | f32:  -0.270598          0   0.707107   0.707107
;   +09f0: 0x3ec3ef15 0xbf273d74 0x3f273d74 0x3f6c835e  | f32:   0.382683  -0.653281   0.653281    0.92388
;   +0a00: 0x3eb504f3 0xbe15f619 0x00000000 0x3ec3ef15  | f32:   0.353553  -0.146447          0   0.382683
;   +0a10: 0x3f6c835e 0x3ec3ef15 0xbf5a8279 0x3eb504f3  | f32:    0.92388   0.382683  -0.853553   0.353553
;   +0a20: 0x3f3504f3 0x00000000 0xbf3504f3 0x00000000  | f32:   0.707107          0  -0.707107          0
;   +0a30: 0x3f800000 0x00000000 0x3f3504f3 0x00000000  | f32:          1          0   0.707107          0
;   +0a40: 0x3f3504f3 0x3f3504f3 0x3e8a8bd4 0xbf273d74  | f32:   0.707107   0.707107   0.270598  -0.653281
;   +0a50: 0x00000000 0x3f6c835e 0x3ec3ef15 0x3f3504f3  | f32:          0    0.92388   0.382683   0.707107
;   +0a60: 0xbe8a8bd4 0x3f273d74 0x3f3504f3 0x3effffff  | f32:  -0.270598   0.653281   0.707107        0.5
;   +0a70: 0xbeffffff 0x00000000 0x3f3504f3 0x3f3504f3  | f32:       -0.5          0   0.707107   0.707107
;   +0a80: 0x3f3504f3 0xbeffffff 0x3effffff 0x3f3504f3  | f32:   0.707107       -0.5        0.5   0.707107
;   +0a90: 0x3f273d74 0xbe8a8bd4 0x00000000 0x3ec3ef15  | f32:   0.653281  -0.270598          0   0.382683
;   +0aa0: 0x3f6c835e 0x3f3504f3 0xbf273d74 0x3e8a8bd4  | f32:    0.92388   0.707107  -0.653281   0.270598
;   +0ab0: 0x3ec3ef15 0x00000000 0xbf6c835e 0x00000000  | f32:   0.382683          0   -0.92388          0
;   +0ac0: 0x3f800000 0x00000000 0x3f6c835e 0x00000000  | f32:          1          0    0.92388          0
;   +0ad0: 0x3ec3ef15 0x3ec3ef15 0x3eb504f3 0xbf5a8279  | f32:   0.382683   0.382683   0.353553  -0.853553
;   +0ae0: 0x00000000 0x3f6c835e 0x3ec3ef15 0x3f6c835e  | f32:          0    0.92388   0.382683    0.92388
;   +0af0: 0xbe15f619 0x3eb504f3 0x3ec3ef15 0x3f273d74  | f32:  -0.146447   0.353553   0.382683   0.653281
;   +0b00: 0xbf273d74 0x00000000 0x3f3504f3 0x3f3504f3  | f32:  -0.653281          0   0.707107   0.707107
;   +0b10: 0x3f6c835e 0xbe8a8bd4 0x3e8a8bd4 0x3ec3ef15  | f32:    0.92388  -0.270598   0.270598   0.382683
;   +0b20: 0x3f5a8279 0xbeb504f3 0x00000000 0x3ec3ef15  | f32:   0.853553  -0.353553          0   0.382683
;   +0b30: 0x3f6c835e 0x3f6c835e 0xbeb504f3 0x3e15f619  | f32:    0.92388    0.92388  -0.353553   0.146447
;   +0b40: 0x3f6c835e 0x3ec3ef15 0x00000000 0xbec3ef15  | f32:    0.92388   0.382683          0  -0.382683
;   +0b50: 0x3f6c835e 0x00000000 0x00000000 0x00000000  | f32:    0.92388          0          0          0
;   +0b60: 0x3f800000 0x3f6c835e 0x3eb504f3 0x3e15f619  | f32:          1    0.92388   0.353553   0.146447
;   +0b70: 0xbec3ef15 0x3f5a8279 0x3eb504f3 0x00000000  | f32:  -0.382683   0.853553   0.353553          0
;   +0b80: 0xbec3ef15 0x3f6c835e 0x3f6c835e 0x3e8a8bd4  | f32:  -0.382683    0.92388    0.92388   0.270598
;   +0b90: 0x3e8a8bd4 0xbec3ef15 0x3f273d74 0x3f273d74  | f32:   0.270598  -0.382683   0.653281   0.653281
;   +0ba0: 0x00000000 0xbf3504f3 0x3f3504f3 0x3f6c835e  | f32:          0  -0.707107   0.707107    0.92388
;   +0bb0: 0x3e15f619 0x3eb504f3 0xbec3ef15 0x3eb504f3  | f32:   0.146447   0.353553  -0.382683   0.353553
;   +0bc0: 0x3f5a8279 0x00000000 0xbf6c835e 0x3ec3ef15  | f32:   0.853553          0   -0.92388   0.382683
;   +0bd0: 0x3f5a8279 0x3ec3ef15 0xbeb504f3 0xbeb504f3  | f32:   0.853553   0.382683  -0.353553  -0.353553
;   +0be0: 0x3f6c835e 0x3e15f619 0x3ec3ef15 0x00000000  | f32:    0.92388   0.146447   0.382683          0
;   +0bf0: 0x3f6c835e 0x3f5a8279 0x3efa4adc 0xbe3884cf  | f32:    0.92388   0.853553   0.488852  -0.180194
;   +0c00: 0xbeb504f3 0x3f4c29a9 0x3efa4add 0x3ec3ef15  | f32:  -0.353553   0.797511   0.488852   0.382683
;   +0c10: 0xbeb504f3 0x3f5a8279 0x3f5a8279 0x3f0545ea  | f32:  -0.353553   0.853553   0.853553   0.520598
;   +0c20: 0x3ca8bd40 0xbeb504f3 0x3f0cbafa 0x3f41bfee  | f32:  0.0205981  -0.353553   0.549728   0.756835
;   +0c30: 0x3ec3ef15 0xbf273d74 0x3f273d74 0x3f5a8279  | f32:   0.382683  -0.653281   0.653281   0.853553
;   +0c40: 0x3ef23880 0x3e5f7e13 0xbeb504f3 0x3e5f7e12  | f32:   0.473087   0.218254  -0.353553   0.218254
;   +0c50: 0x3f68db49 0x3ec3ef15 0xbf5a8279 0x3eb504f3  | f32:   0.909596   0.382683  -0.853553   0.353553
;   +0c60: 0x3f273d74 0x3ec3ef15 0xbf273d74 0xbe8a8bd4  | f32:   0.653281   0.382683  -0.653281  -0.270598
;   +0c70: 0x3f6c835e 0x3e8a8bd4 0x3f3504f3 0x00000000  | f32:    0.92388   0.270598   0.707107          0
;   +0c80: 0x3f3504f3 0x3f273d74 0x3f1a827a 0xbeea09e6  | f32:   0.707107   0.653281   0.603553  -0.457107
;   +0c90: 0xbe8a8bd4 0x3f3fffff 0x3f1a8279 0x3f3504f3  | f32:  -0.270598       0.75   0.603553   0.707107
;   +0ca0: 0xbe8a8bd4 0x3f273d74 0x3f273d74 0x3f3b8798  | f32:  -0.270598   0.653281   0.653281   0.732538
;   +0cb0: 0xbe43ef12 0xbe8a8bd4 0x3eec835e 0x3f583939  | f32:  -0.191342  -0.270598    0.46194   0.844623
;   +0cc0: 0x3f3504f3 0xbeffffff 0x3effffff 0x3f273d74  | f32:   0.707107       -0.5        0.5   0.653281
;   +0cd0: 0x3f3fffff 0x3dd413cc 0xbe8a8bd4 0x3dd413ce  | f32:       0.75   0.103553  -0.270598   0.103553
;   +0ce0: 0x3f7504f3 0x3f3504f3 0xbf273d74 0x3e8a8bd4  | f32:   0.957107   0.707107  -0.653281   0.270598
;   +0cf0: 0x3eb504f3 0x3ec3ef15 0xbf5a8279 0xbe15f619  | f32:   0.353553   0.382683  -0.853553  -0.146447
;   +0d00: 0x3f6c835e 0x3eb504f3 0x3f6c835e 0x00000000  | f32:    0.92388   0.353553    0.92388          0
;   +0d10: 0x3ec3ef15 0x3eb504f3 0x3f2e2134 0xbf2462e3  | f32:   0.382683   0.353553   0.680194  -0.642134
;   +0d20: 0xbe15f619 0x3f37df84 0x3f2e2134 0x3f6c835e  | f32:  -0.146447   0.718254   0.680194    0.92388
;   +0d30: 0xbe15f619 0x3eb504f3 0x3eb504f3 0x3f5fc863  | f32:  -0.146447   0.353553   0.353553   0.874151
;   +0d40: 0xbeaa791e 0xbe15f619 0x3ece7ae8 0x3f673d74  | f32:  -0.332955  -0.146447   0.403281   0.903281
;   +0d50: 0x3f6c835e 0xbe8a8bd4 0x3e8a8bd4 0x3eb504f3  | f32:    0.92388  -0.270598   0.270598   0.353553
;   +0d60: 0x3f6f5def 0x3cdc77f0 0xbe15f619 0x3cdc77f0  | f32:   0.935027  0.0269127  -0.146447  0.0269127
;   +0d70: 0x3f7d256e 0x3f6c835e 0xbeb504f3 0x3e15f619  | f32:   0.988852    0.92388  -0.353553   0.146447
;   +0d80: 0x3f3504f3 0x3f3504f3 0x00000000 0xbf3504f3  | f32:   0.707107   0.707107          0  -0.707107
;   +0d90: 0x3f3504f3 0x00000000 0x00000000 0x00000000  | f32:   0.707107          0          0          0
;   +0da0: 0x3f800000 0x3f3504f3 0x3f273d74 0x3e8a8bd4  | f32:          1   0.707107   0.653281   0.270598
;   +0db0: 0xbf3504f3 0x3f273d74 0x3e8a8bd4 0x00000000  | f32:  -0.707107   0.653281   0.270598          0
;   +0dc0: 0xbec3ef15 0x3f6c835e 0x3f3504f3 0x3effffff  | f32:  -0.382683    0.92388   0.707107        0.5
;   +0dd0: 0x3effffff 0xbf3504f3 0x3effffff 0x3effffff  | f32:        0.5  -0.707107        0.5        0.5
;   +0de0: 0x00000000 0xbf3504f3 0x3f3504f3 0x3f3504f3  | f32:          0  -0.707107   0.707107   0.707107
;   +0df0: 0x3e8a8bd4 0x3f273d74 0xbf3504f3 0x3e8a8bd4  | f32:   0.270598   0.653281  -0.707107   0.270598
;   +0e00: 0x3f273d74 0x00000000 0xbf6c835e 0x3ec3ef15  | f32:   0.653281          0   -0.92388   0.382683
;   +0e10: 0x3f273d74 0x3f3504f3 0xbe8a8bd4 0xbf273d74  | f32:   0.653281   0.707107  -0.270598  -0.653281
;   +0e20: 0x3f3504f3 0x3e8a8bd4 0x3ec3ef15 0x00000000  | f32:   0.707107   0.270598   0.382683          0
;   +0e30: 0x3f6c835e 0x3f273d74 0x3f41bfee 0x3ca8bd48  | f32:    0.92388   0.653281   0.756835  0.0205981
;   +0e40: 0xbf273d74 0x3f0cbafa 0x3f0545ea 0x3ec3ef15  | f32:  -0.653281   0.549728   0.520598   0.382683
;   +0e50: 0xbeb504f3 0x3f5a8279 0x3f273d74 0x3f30fbc5  | f32:  -0.353553   0.853553   0.653281   0.691342
;   +0e60: 0x3e9e0874 0xbf273d74 0x3e9e0874 0x3f30fbc5  | f32:   0.308658  -0.653281   0.308658   0.691342
;   +0e70: 0x3ec3ef15 0xbf273d74 0x3f273d74 0x3f273d74  | f32:   0.382683  -0.653281   0.653281   0.653281
;   +0e80: 0x3f0545ea 0x3f0cbafa 0xbf273d74 0x3ca8bd48  | f32:   0.520598   0.549728  -0.653281  0.0205981
;   +0e90: 0x3f41bfee 0x3ec3ef15 0xbf5a8279 0x3eb504f3  | f32:   0.756835   0.382683  -0.853553   0.353553
;   +0ea0: 0x3effffff 0x3f3504f3 0xbeffffff 0xbeffffff  | f32:        0.5   0.707107       -0.5       -0.5
;   +0eb0: 0x3f3504f3 0x3effffff 0x3f3504f3 0x00000000  | f32:   0.707107        0.5   0.707107          0
;   +0ec0: 0x3f3504f3 0x3effffff 0x3f583939 0xbe43ef12  | f32:   0.707107        0.5   0.844623  -0.191342
;   +0ed0: 0xbeffffff 0x3eec835e 0x3f3b8798 0x3f3504f3  | f32:       -0.5    0.46194   0.732538   0.707107
;   +0ee0: 0xbe8a8bd4 0x3f273d74 0x3effffff 0x3f5a8278  | f32:  -0.270598   0.653281        0.5   0.853553
;   +0ef0: 0x3e15f61a 0xbeffffff 0x3e15f61a 0x3f5a8278  | f32:   0.146447       -0.5   0.146447   0.853553
;   +0f00: 0x3f3504f3 0xbeffffff 0x3effffff 0x3effffff  | f32:   0.707107       -0.5        0.5        0.5
;   +0f10: 0x3f3b8798 0x3eec835e 0xbeffffff 0xbe43ef12  | f32:   0.732538    0.46194       -0.5  -0.191342
;   +0f20: 0x3f583939 0x3f3504f3 0xbf273d74 0x3e8a8bd4  | f32:   0.844623   0.707107  -0.653281   0.270598
;   +0f30: 0x3e8a8bd4 0x3f3504f3 0xbf273d74 0xbe8a8bd4  | f32:   0.270598   0.707107  -0.653281  -0.270598
;   +0f40: 0x3f3504f3 0x3f273d74 0x3f6c835e 0x00000000  | f32:   0.707107   0.653281    0.92388          0
;   +0f50: 0x3ec3ef15 0x3e8a8bd4 0x3f673d74 0xbeaa791e  | f32:   0.382683   0.270598   0.903281  -0.332955
;   +0f60: 0xbe8a8bd4 0x3ece7ae8 0x3f5fc863 0x3f6c835e  | f32:  -0.270598   0.403281   0.874151    0.92388
;   +0f70: 0xbe15f619 0x3eb504f3 0x3e8a8bd4 0x3f7641ae  | f32:  -0.146447   0.353553   0.270598    0.96194
;   +0f80: 0x3d1be510 0xbe8a8bd4 0x3d1be510 0x3f7641ae  | f32:  0.0380602  -0.270598  0.0380602    0.96194
;   +0f90: 0x3f6c835e 0xbe8a8bd4 0x3e8a8bd4 0x3e8a8bd4  | f32:    0.92388  -0.270598   0.270598   0.270598
;   +0fa0: 0x3f5fc863 0x3ece7ae8 0xbe8a8bd4 0xbeaa791e  | f32:   0.874151   0.403281  -0.270598  -0.332955
;   +0fb0: 0x3f673d74 0x3f6c835e 0xbeb504f3 0x3e15f619  | f32:   0.903281    0.92388  -0.353553   0.146447
;   +0fc0: 0x3ec3ef15 0x3f6c835e 0x00000000 0xbf6c835e  | f32:   0.382683    0.92388          0   -0.92388
;   +0fd0: 0x3ec3ef15 0x00000000 0x00000000 0x00000000  | f32:   0.382683          0          0          0
;   +0fe0: 0x3f800000 0x3ec3ef15 0x3f5a8279 0x3eb504f3  | f32:          1   0.382683   0.853553   0.353553
;   +0ff0: 0xbf6c835e 0x3eb504f3 0x3e15f619 0x00000000  | f32:   -0.92388   0.353553   0.146447          0
;   +1000: 0xbec3ef15 0x3f6c835e 0x3ec3ef15 0x3f273d74  | f32:  -0.382683    0.92388   0.382683   0.653281
;   +1010: 0x3f273d74 0xbf6c835e 0x3e8a8bd4 0x3e8a8bd4  | f32:   0.653281   -0.92388   0.270598   0.270598
;   +1020: 0x00000000 0xbf3504f3 0x3f3504f3 0x3ec3ef15  | f32:          0  -0.707107   0.707107   0.382683
;   +1030: 0x3eb504f3 0x3f5a8279 0xbf6c835e 0x3e15f619  | f32:   0.353553   0.853553   -0.92388   0.146447
;   +1040: 0x3eb504f3 0x00000000 0xbf6c835e 0x3ec3ef15  | f32:   0.353553          0   -0.92388   0.382683
;   +1050: 0x3eb504f3 0x3f6c835e 0xbe15f619 0xbf5a8279  | f32:   0.353553    0.92388  -0.146447  -0.853553
;   +1060: 0x3ec3ef15 0x3eb504f3 0x3ec3ef15 0x00000000  | f32:   0.382683   0.353553   0.382683          0
;   +1070: 0x3f6c835e 0x3eb504f3 0x3f68db49 0x3e5f7e12  | f32:    0.92388   0.353553   0.909596   0.218254
;   +1080: 0xbf5a8279 0x3e5f7e13 0x3ef23880 0x3ec3ef15  | f32:  -0.853553   0.218254   0.473087   0.382683
;   +1090: 0xbeb504f3 0x3f5a8279 0x3eb504f3 0x3f41bfee  | f32:  -0.353553   0.853553   0.353553   0.756835
;   +10a0: 0x3f0cbafa 0xbf5a8279 0x3ca8bd40 0x3f0545ea  | f32:   0.549728  -0.853553  0.0205981   0.520598
;   +10b0: 0x3ec3ef15 0xbf273d74 0x3f273d74 0x3eb504f3  | f32:   0.382683  -0.653281   0.653281   0.353553
;   +10c0: 0x3efa4add 0x3f4c29a9 0xbf5a8279 0xbe3884cf  | f32:   0.488852   0.797511  -0.853553  -0.180194
;   +10d0: 0x3efa4adc 0x3ec3ef15 0xbf5a8279 0x3eb504f3  | f32:   0.488852   0.382683  -0.853553   0.353553
;   +10e0: 0x3e8a8bd4 0x3f6c835e 0xbe8a8bd4 0xbf273d74  | f32:   0.270598    0.92388  -0.270598  -0.653281
;   +10f0: 0x3ec3ef15 0x3f273d74 0x3f3504f3 0x00000000  | f32:   0.382683   0.653281   0.707107          0
;   +1100: 0x3f3504f3 0x3e8a8bd4 0x3f7504f3 0x3dd413ce  | f32:   0.707107   0.270598   0.957107   0.103553
;   +1110: 0xbf273d74 0x3dd413cc 0x3f3fffff 0x3f3504f3  | f32:  -0.653281   0.103553       0.75   0.707107
;   +1120: 0xbe8a8bd4 0x3f273d74 0x3e8a8bd4 0x3f583939  | f32:  -0.270598   0.653281   0.270598   0.844623
;   +1130: 0x3eec835e 0xbf273d74 0xbe43ef12 0x3f3b8798  | f32:    0.46194  -0.653281  -0.191342   0.732538
;   +1140: 0x3f3504f3 0xbeffffff 0x3effffff 0x3e8a8bd4  | f32:   0.707107       -0.5        0.5   0.270598
;   +1150: 0x3f1a8279 0x3f3fffff 0xbf273d74 0xbeea09e6  | f32:   0.603553       0.75  -0.653281  -0.457107
;   +1160: 0x3f1a827a 0x3f3504f3 0xbf273d74 0x3e8a8bd4  | f32:   0.603553   0.707107  -0.653281   0.270598
;   +1170: 0x3e15f619 0x3f6c835e 0xbeb504f3 0xbeb504f3  | f32:   0.146447    0.92388  -0.353553  -0.353553
;   +1180: 0x3ec3ef15 0x3f5a8279 0x3f6c835e 0x00000000  | f32:   0.382683   0.853553    0.92388          0
;   +1190: 0x3ec3ef15 0x3e15f619 0x3f7d256e 0x3cdc77f0  | f32:   0.382683   0.146447   0.988852  0.0269127
;   +11a0: 0xbeb504f3 0x3cdc77f0 0x3f6f5def 0x3f6c835e  | f32:  -0.353553  0.0269127   0.935027    0.92388
;   +11b0: 0xbe15f619 0x3eb504f3 0x3e15f619 0x3f673d74  | f32:  -0.146447   0.353553   0.146447   0.903281
;   +11c0: 0x3ece7ae8 0xbeb504f3 0xbeaa791e 0x3f5fc863  | f32:   0.403281  -0.353553  -0.332955   0.874151
;   +11d0: 0x3f6c835e 0xbe8a8bd4 0x3e8a8bd4 0x3e15f619  | f32:    0.92388  -0.270598   0.270598   0.146447
;   +11e0: 0x3f2e2134 0x3f37df84 0xbeb504f3 0xbf2462e3  | f32:   0.680194   0.718254  -0.353553  -0.642134
;   +11f0: 0x3f2e2134 0x3f6c835e 0xbeb504f3 0x3e15f619  | f32:   0.680194    0.92388  -0.353553   0.146447
