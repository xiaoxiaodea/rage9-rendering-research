; ============================================================================
; SHADER: indirect_diffuse_lighting:CS_FinalGather_0_0_0_0_a1d0fa7d_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x257c (9236B, header) | INSNS: 1624 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (31 entries):
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot=17 sgpr=s0  tbl_off=0x000 (  0) reg=  4 stride=0 dw=4
;   sampler root=immediate_sampler slot=12 sgpr=s0  tbl_off=0x000 (  0) reg= 15 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b8 (184) reg= 92 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0e0 (224) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0f8 (248) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x108 (264) reg=152 stride=56 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x118 (280) reg=149 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x170 (368) reg=151 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x180 (384) reg= 37 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1a0 (416) reg=153 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1c0 (448) reg=146 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1d0 (464) reg=213 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x278 (632) reg=147 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2b0 (688) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2e0 (736) reg=286 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2f0 (752) reg= 60 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x358 (856) reg=154 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x3d8 (984) reg= 11 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=391 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=397 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=246 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg=375 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg= 31 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg= 38 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg= 40 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x070 (112) reg= 36 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x078 (120) reg= 32 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x088 (136) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x090 (144) reg=  3 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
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
;   slot= 1 type=table          sgpr=s5..s5 base_reg=387 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=397 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=378 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=370 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=391 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=9 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=389 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s84, s5
  0008: s_mov_b32 s85, 0
  000c: s_load_dwordx4 s[56:59], s[84:85], 0x240
  0014: s_waitcnt lgkmcnt(0)
  0018: s_buffer_load_dwordx2 s[86:87], s[56:59], 0x1f4
  0020: s_load_dwordx4 s[0:3], s[84:85], 32
  0028: s_waitcnt lgkmcnt(0)
  002c: s_cmp_lg_u32 s87, 0
  0030: s_cselect_b32 s7, 2, 3
  0034: s_cselect_b32 s5, 2, 6
  0038: s_lshr_b32 s7, s6, s7
  003c: v_mov_b32_e32 v2, s7
  0040: buffer_load_format_x v2, v2, s[0:3], 0 idxen
  0048: v_nop
  004c: s_lshl_b32 s0, s6, 3
  0050: s_and_b32 s1, s0, 8
  0054: s_and_b32 s0, s5, s6
  0058: s_waitcnt vmcnt(0)
  005c: v_readfirstlane_b32 s32, v2
  0060: v_add_nc_u32_e32 v2, s1, v0
  0064: v_lshl_add_u32 v0, s0, 1, v1
  006c: s_lshr_b32 s0, s32, 16
  0070: s_cmp_eq_u32 s87, 0
  0074: s_cbranch_scc1 6                                     ; -> L_0090
  0078: v_add_nc_u32_e32 v1, s32, v2
  007c: v_lshlrev_b32_e32 v0, 1, v0
  0080: v_and_b32_e32 v1, 1, v1
  0084: v_add3_u32 v1, v1, s0, v0
  008c: s_branch 2                                           ; -> L_0098
L_0090:
  0090: v_add_nc_u32_e32 v1, s0, v0
  0094: s_nop 0
L_0098:
  0098: s_buffer_load_dwordx4 s[0:3], s[56:59], 16
  00a0: s_and_b32 s5, s32, 0xffff
  00a8: v_add_nc_u32_e32 v0, s5, v2
  00ac: s_mov_b32 s5, 0
  00b0: v_cvt_f32_u32_e32 v4, v0
  00b4: s_waitcnt lgkmcnt(0)
  00b8: v_add_f32_e64 v3, s0, -1.0
  00c0: v_add_f32_e64 v5, s1, -1.0
  00c8: v_cmp_lt_f32_e32 vcc_lo, v3, v4
  00cc: v_cvt_f32_u32_e32 v3, v1
  00d0: v_cmp_lt_f32_e64 s0, v5, v3
  00d8: s_or_b32 s0, vcc_lo, s0
  00dc: s_xor_b32 s0, s0, -1
  00e0: s_and_saveexec_b32 s0, s0
  00e4: s_cbranch_execz 0x8ca                                ; -> L_2410
  00e8: s_load_dwordx8 s[8:15], s[4:5], 0xac0
  00f0: s_mov_b32 s0, exec_lo
  00f4: s_waitcnt lgkmcnt(0)
  00f8: image_load v5, v[0:1], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0100: v_nop
  0104: s_load_dwordx8 s[8:15], s[84:85], 0x1e0
  010c: s_waitcnt vmcnt(0)
  0110: v_cmpx_eq_f32_e32 0, v5
  0114: s_cbranch_execz 22                                   ; -> L_0170
  0118: s_buffer_load_dword s1, s[56:59], 44
  0120: s_waitcnt lgkmcnt(0)
  0124: s_cmp_eq_u32 s1, 0
  0128: s_cbranch_scc1 7                                     ; -> L_0148
  012c: v_mov_b32_e32 v2, 0
  0130: v_mov_b32_e32 v3, 0
  0134: v_mov_b32_e32 v4, 0
  0138: v_mov_b32_e32 v5, 0
  013c: image_store v[2:5], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0144: s_branch 10                                          ; -> L_0170
L_0148:
  0148: s_load_dwordx8 s[16:23], s[84:85], 0x1c0
  0150: v_mov_b32_e32 v2, 0
  0154: v_mov_b32_e32 v3, 0
  0158: v_mov_b32_e32 v4, 0
  015c: v_mov_b32_e32 v5, 0
  0160: s_waitcnt lgkmcnt(0)
  0164: image_store v[2:5], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  016c: s_nop 0
L_0170:
  0170: s_andn2_b32 exec_lo, s0, exec_lo
  0174: s_cbranch_execz 0x8a6                                ; -> L_2410
  0178: s_load_dwordx4 s[16:19], s[4:5], 0xf60
  0180: v_add_f32_e32 v4, 0.5, v4
  0184: v_add_f32_e32 v5, 0.5, v3
  0188: v_mul_f32_e64 v3, v4, s2 clamp
  0190: v_mul_f32_e64 v4, v5, s3 clamp
  0198: v_mov_b32_e32 v5, 0
  019c: s_waitcnt lgkmcnt(0)
  01a0: s_buffer_load_dwordx2 s[0:1], s[16:19], 0x9d8
  01a8: s_waitcnt lgkmcnt(0)
  01ac: s_cmp_eq_u32 s0, 0
  01b0: s_cselect_b32 s0, exec_lo, 0
  01b4: s_cmp_eq_u32 s1, 0
  01b8: s_cselect_b32 s1, exec_lo, 0
  01bc: s_or_b32 s0, s1, s0
  01c0: s_and_b32 vcc_lo, exec_lo, s0
  01c4: s_cbranch_vccnz 11                                   ; -> L_01f4
  01c8: s_load_dwordx8 s[16:23], s[4:5], 0x700
  01d0: v_lshrrev_b32_e32 v5, 4, v0
  01d4: v_lshrrev_b32_e32 v6, 4, v1
  01d8: s_waitcnt lgkmcnt(0)
  01dc: image_load v5, v[5:6], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  01e4: s_waitcnt vmcnt(0)
  01e8: v_cmp_ne_u32_e32 vcc_lo, 0, v5
  01ec: v_cndmask_b32_e64 v5, 0, 1, vcc_lo
L_01f4:
  01f4: s_mov_b32 s87, exec_lo
  01f8: v_cmpx_eq_u32_e32 0, v5
  01fc: s_cbranch_execz 0x86d                                ; -> L_23b4
  0200: s_buffer_load_dword s0, s[56:59], 0x144
  0208: s_waitcnt lgkmcnt(0)
  020c: s_and_b32 s0, s0, 1
  0210: s_cmp_eq_u32 s0, 0
  0214: s_load_dwordx4 s[0:3], s[84:85], 96
  021c: s_cselect_b32 s88, exec_lo, 0
  0220: s_and_b32 vcc_lo, exec_lo, s88
  0224: s_waitcnt lgkmcnt(0)
  0228: s_buffer_load_dwordx4 s[68:71], s[0:3], 68
  0230: s_buffer_load_dwordx8 s[16:23], s[0:3], 8
  0238: s_buffer_load_dwordx4 s[72:75], s[0:3], 40
  0240: s_waitcnt lgkmcnt(0)
  0244: v_mul_f32_e32 v24, s69, v4
  0248: v_mul_f32_e32 v25, s68, v3
  024c: v_add_f32_e64 v6, s71, s71
  0254: v_add_f32_e64 v7, s70, s70
  025c: v_cvt_u32_f32_e32 v19, v24
  0260: v_cvt_u32_f32_e32 v18, v25
  0264: v_cvt_f32_u32_e32 v5, v19
  0268: v_cvt_f32_u32_e32 v3, v18
  026c: v_add_f32_e32 v5, 0.5, v5
  0270: v_add_f32_e32 v10, 0.5, v3
  0274: v_fma_f32 v5, -v6, v5, 1.0
  027c: v_fma_f32 v10, v7, v10, -1.0
  0284: v_fma_f32 v33, s19, v5, s20
  028c: v_fma_f32 v37, s22, v5, s23
  0294: v_fma_f32 v5, v5, s73, s74
  029c: v_fmac_f32_e32 v33, s18, v10
  02a0: v_fmac_f32_e32 v37, s21, v10
  02a4: v_fmac_f32_e32 v5, s72, v10
  02a8: s_cbranch_vccz 6                                     ; -> L_02c4
  02ac: s_load_dwordx8 s[24:31], s[4:5], 0xac0
  02b4: s_waitcnt lgkmcnt(0)
  02b8: image_load v10, v[18:19], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  02c0: s_branch 9                                           ; -> L_02e8
L_02c4:
  02c4: s_load_dwordx8 s[24:31], s[4:5], 0xbc0
  02cc: s_waitcnt lgkmcnt(0)
  02d0: image_load v10, v[18:19], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  02d8: s_waitcnt vmcnt(0)
  02dc: v_and_b32_e32 v10, 0x7fffffff, v10
  02e4: s_nop 0
L_02e8:
  02e8: s_load_dwordx4 s[80:83], s[84:85], 0x220
  02f0: s_buffer_load_dwordx2 s[6:7], s[56:59], 40
  02f8: s_buffer_load_dword s75, s[56:59], 0x68
  0300: s_load_dwordx8 s[48:55], s[84:85], 0xa0
  0308: s_load_dwordx4 s[60:63], s[4:5], 0x380
  0310: s_load_dwordx4 s[64:67], s[4:5], 0x3e0
  0318: s_load_dwordx4 s[0:3], s[4:5], 0x600
  0320: s_load_dwordx8 s[40:47], s[4:5], 0x740
  0328: v_add_nc_u32_e32 v2, s32, v2
  032c: v_lshlrev_b32_e32 v11, 7, v1
  0330: s_load_dwordx8 s[24:31], s[4:5], 0x680
  0338: v_add_f32_e64 v43, s17, 1.0
  0340: s_movk_i32 s76, 0x92
  0344: v_and_b32_e32 v2, 0x7f, v2
  034c: v_and_b32_e32 v11, 0x3f80, v11
  0354: s_mov_b32 s77, 0xc00000
  035c: s_waitcnt vmcnt(0)
  0360: v_sub_f32_e32 v10, v43, v10
  0364: s_mov_b32 s78, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  036c: s_mov_b32 s79, 0
  0370: s_load_dwordx8 s[32:39], s[4:5], 0xd60
  0378: s_waitcnt lgkmcnt(0)
  037c: s_buffer_load_dwordx4 s[80:83], s[80:83], 0xc0
  0384: s_lshl_b32 s6, s6, 14
  0388: v_rcp_f32_e32 v10, v10
  038c: s_and_b32 s6, s6, 0x1c000
  0394: image_load v[13:16], v[0:1], s[48:55] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  039c: v_or3_b32 v2, v11, v2, s6
  03a4: s_buffer_load_dwordx2 s[68:69], s[64:67], 0x6ec
  03ac: s_buffer_load_dword s6, s[60:63], 0x7c4
  03b4: s_buffer_load_dword s17, s[64:67], 0x6d0
  03bc: s_buffer_load_dwordx4 s[92:95], s[64:67], 0x6dc
  03c4: buffer_load_format_x v17, v2, s[0:3], 0 idxen
  03cc: image_load v18, v[18:19], s[40:47] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  03d4: v_mul_legacy_f32_e32 v12, s16, v10
  03d8: s_buffer_load_dwordx4 s[44:47], s[60:63], 0x704
  03e0: s_buffer_load_dwordx4 s[0:3], s[60:63], 0x798
  03e8: v_mul_legacy_f32_e32 v2, v37, v37
  03ec: s_buffer_load_dwordx4 s[40:43], s[60:63], 0x7a8
  03f4: s_buffer_load_dwordx4 s[48:51], s[60:63], 0x7b4
  03fc: v_mul_legacy_f32_e32 v47, v12, v33
  0400: v_mul_legacy_f32_e32 v29, v12, v37
  0404: s_waitcnt lgkmcnt(0)
  0408: v_fma_f32 v9, v12, v33, -s80
  0410: v_fma_f32 v10, v12, v37, -s81
  0418: v_fmac_f32_e32 v2, v33, v33
  041c: v_fma_f32 v11, v12, v5, -s82
  0424: s_and_b32 vcc_lo, exec_lo, s88
  0428: v_mov_b32_e32 v31, s69
  042c: v_fmac_f32_e32 v2, v5, v5
  0430: v_subrev_f32_e32 v19, s17, v11
  0434: v_fma_f32 v30, s93, v9, s68
  043c: v_sub_f32_e64 v21, s92, s17
  0444: v_fmac_f32_e32 v31, s94, v10
  0448: v_rsq_f32_e32 v27, v2
  044c: v_fma_f32 v23, v12, s0, s1 clamp
  0454: image_sample_lz v34, v[30:31], s[24:31], s[76:79] dmask:0x1 dim:SQ_RSRC_IMG_2D
  045c: image_sample_lz v20, v[30:31], s[32:39], s[76:79] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0464: v_rcp_f32_e32 v22, s2
  0468: v_mul_legacy_f32_e32 v31, v12, v5
  046c: v_cvt_f32_u32_e32 v30, s46
  0470: v_sub_f32_e64 v8, s48, s40
  0478: v_mul_legacy_f32_e32 v3, v27, v5
  047c: v_mul_legacy_f32_e32 v4, v27, v33
  0480: v_mul_legacy_f32_e32 v2, v27, v37
  0484: v_sub_f32_e64 v35, s50, s42
  048c: v_readfirstlane_b32 s1, v22
  0490: v_sub_f32_e64 v22, s49, s41
  0498: s_and_b32 s0, s1, 0x7fffffff
  04a0: v_mov_b32_e32 v5, s0
  04a4: v_cmp_class_f32_e64 s0, s1, 0x204
  04b0: v_cndmask_b32_e64 v36, s1, v5, s0
  04b8: s_waitcnt vmcnt(4)
  04bc: v_mul_legacy_f32_e32 v13, 0x437f0000, v13            ; 0x437f0000=255f
  04c4: v_mul_legacy_f32_e32 v14, 0x437f0000, v14            ; 0x437f0000=255f
  04cc: v_mul_legacy_f32_e32 v15, 0x437f0000, v15            ; 0x437f0000=255f
  04d4: v_mul_legacy_f32_e32 v16, 0x437f0000, v16            ; 0x437f0000=255f
  04dc: v_cvt_u32_f32_e32 v13, v13
  04e0: v_cvt_u32_f32_e32 v14, v14
  04e4: s_waitcnt vmcnt(2)
  04e8: v_lshrrev_b32_e32 v5, 3, v18
  04ec: v_cvt_u32_f32_e32 v15, v15
  04f0: v_cvt_f32_ubyte0_e32 v27, v17
  04f4: v_cvt_f32_ubyte1_e32 v32, v17
  04f8: v_cvt_f32_ubyte2_e32 v17, v17
  04fc: v_and_b32_e32 v5, 1, v5
  0500: v_cvt_u32_f32_e32 v18, v16
  0504: v_add_f32_e32 v17, 0.5, v17
  0508: v_cmp_eq_u32_e64 s0, 1, v5
  0510: v_lshl_or_b32 v5, v14, 8, v13
  0518: v_add_f32_e32 v14, 0.5, v27
  051c: v_and_b32_e32 v13, 0x7f, v18
  0524: v_add_f32_e32 v18, 0.5, v32
  0528: v_cndmask_b32_e64 v16, 0, 1.0, s0
  0530: v_lshl_or_b32 v15, v15, 16, v5
  0538: v_and_b32_e32 v5, 0xfff, v5
  0540: v_mul_f32_e32 v14, 0x3b800000, v14                   ; 0x3b800000=0.00390625f
  0548: v_mul_f32_e32 v27, 0x3b800000, v17                   ; 0x3b800000=0.00390625f
  0550: v_sub_f32_e32 v32, 1.0, v16
  0554: v_bfe_u32 v15, v15, 12, 12
  055c: v_cvt_f32_u32_e32 v5, v5
  0560: v_mad_f32 v14, v14, 2.0, -1.0
  0568: v_mul_f32_e32 v18, 0x3b800000, v18                   ; 0x3b800000=0.00390625f
  0570: v_sub_f32_e32 v17, v32, v23
  0574: v_cvt_f32_u32_e32 v15, v15
  0578: v_fma_f32 v23, 0x3a000801, v5, -1.0                  ; 0x3a000801=0.0004884005f
  0584: v_mul_f32_e32 v32, s75, v14
  0588: s_waitcnt vmcnt(1)
  058c: v_fmac_f32_e64 v19, -v21, v34
  0594: v_mad_f32 v18, v18, 2.0, -1.0
  059c: v_fma_f32 v14, 0x3a000801, v15, -1.0                 ; 0x3a000801=0.0004884005f
  05a8: v_sub_f32_e64 v15, 1.0, |v23|
  05b0: v_cvt_f32_ubyte0_e32 v13, v13
  05b4: v_subrev_f32_e32 v19, s6, v19
  05b8: v_mul_f32_e32 v33, s75, v18
  05bc: v_cmp_le_f32_e64 s0, 0, v14
  05c4: v_sub_f32_e64 v21, v15, |v14|
  05cc: v_mul_legacy_f32_e32 v13, 0x3c010204, v13            ; 0x3c010204=0.007874016f
  05d4: s_waitcnt vmcnt(0)
  05d8: v_fmac_f32_e64 v19, -s2, v20
  05e0: v_mad_f32 v34, v30, v33, v24
  05e8: v_max_f32_e64 v18, -v21, -v21 clamp
  05f0: v_mul_legacy_f32_e32 v5, v13, v13
  05f4: v_max_f32_e32 v13, 0, v17
  05f8: v_mad_f32 v17, v30, v32, v25
  0600: v_mul_legacy_f32_e64 v41, v36, v19 clamp
  0608: v_cndmask_b32_e64 v37, v18, -v18, s0
  0610: v_cmp_le_f32_e64 s0, 0, v23
  0618: v_fma_f32 v15, v22, v13, s41
  0620: v_fma_f32 v8, v8, v13, s40
  0628: v_fma_f32 v13, v35, v13, s42
  0630: v_add_f32_e32 v37, v37, v14
  0634: v_cndmask_b32_e64 v40, v18, -v18, s0
  063c: v_cvt_u32_f32_e32 v18, v34
  0640: v_mul_legacy_f32_e64 v22, v20, s3 clamp
  0648: v_cvt_u32_f32_e32 v17, v17
  064c: v_mul_legacy_f32_e32 v14, v37, v37
  0650: v_add_f32_e32 v45, v40, v23
  0654: v_cvt_f32_u32_e32 v20, v18
  0658: v_sub_f32_e32 v38, 1.0, v15
  065c: v_add_f32_e32 v15, -1.0, v15
  0660: v_sub_f32_e32 v39, 1.0, v13
  0664: v_fmac_f32_e32 v14, v45, v45
  0668: v_add_f32_e32 v36, -1.0, v13
  066c: v_add_f32_e32 v13, 0.5, v20
  0670: v_cvt_f32_u32_e32 v34, v17
  0674: v_sub_f32_e32 v26, 1.0, v8
  0678: v_fmac_f32_e32 v14, v21, v21
  067c: v_add_f32_e32 v8, -1.0, v8
  0680: v_fma_f32 v6, -v6, v13, 1.0
  0688: v_add_f32_e32 v20, 0.5, v34
  068c: v_fmac_f32_e32 v15, v38, v41
  0690: v_rsq_f32_e32 v19, v14
  0694: v_fmac_f32_e32 v36, v39, v41
  0698: v_fmac_f32_e32 v8, v26, v41
  069c: v_fma_f32 v41, v7, v20, -1.0
  06a4: v_fma_f32 v34, s19, v6, s20
  06ac: v_fma_f32 v35, s22, v6, s23
  06b4: v_fma_f32 v14, v15, v22, 1.0
  06bc: v_fma_f32 v15, v36, v22, 1.0
  06c4: v_fma_f32 v36, v6, s73, s74
  06cc: v_fma_f32 v13, v8, v22, 1.0
  06d4: v_max_f32_e32 v5, 0x3a83126f, v5                     ; 0x3a83126f=0.001f
  06dc: v_fmac_f32_e32 v34, s18, v41
  06e0: v_fmac_f32_e32 v35, s21, v41
  06e4: v_mul_legacy_f32_e32 v8, v45, v19
  06e8: v_mul_legacy_f32_e32 v7, v37, v19
  06ec: v_mul_legacy_f32_e32 v6, v19, v21
  06f0: v_fmac_f32_e32 v36, s72, v41
  06f4: s_cbranch_vccz 6                                     ; -> L_0710
  06f8: s_load_dwordx8 s[24:31], s[4:5], 0xac0
  0700: s_waitcnt lgkmcnt(0)
  0704: image_load v37, v[17:18], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  070c: s_branch 8                                           ; -> L_0730
L_0710:
  0710: s_load_dwordx8 s[24:31], s[4:5], 0xbc0
  0718: s_waitcnt lgkmcnt(0)
  071c: image_load v17, v[17:18], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0724: s_waitcnt vmcnt(0)
  0728: v_and_b32_e32 v37, 0x7fffffff, v17
L_0730:
  0730: s_waitcnt vmcnt(0)
  0734: v_sub_f32_e32 v26, v43, v37
  0738: v_mul_legacy_f32_e32 v29, v29, v7
  073c: s_load_dwordx4 s[40:43], s[4:5], 0x460
  0744: s_mov_b32 s0, 0x3f400000                             ; 0x3f400000=0.75f
  074c: v_mov_b32_e32 v17, -1
  0750: v_rcp_f32_e32 v26, v26
  0754: v_fmac_f32_e32 v29, v47, v8
  0758: v_mov_b32_e32 v23, 0
  075c: s_mov_b32 s25, 0
  0760: v_mov_b32_e32 v18, v17
  0764: v_mov_b32_e32 v19, v17
  0768: v_fma_f32 v29, -v31, v6, -v29
  0770: v_rcp_f32_e32 v31, v30
  0774: v_mov_b32_e32 v20, v17
  0778: v_mov_b32_e32 v21, v17
  077c: v_mul_legacy_f32_e32 v37, s16, v26
  0780: v_mov_b32_e32 v22, v17
  0784: v_mul_legacy_f32_e32 v28, v37, v36
  0788: v_mul_legacy_f32_e32 v38, v37, v35
  078c: v_mul_legacy_f32_e32 v26, v37, v34
  0790: v_mul_legacy_f32_e32 v30, v25, v31
  0794: v_mul_legacy_f32_e32 v31, v24, v31
  0798: v_fma_f32 v41, v28, v6, v29
  07a0: v_mov_b32_e32 v24, v23
  07a4: v_mov_b32_e32 v25, v23
  07a8: v_mov_b32_e32 v28, v23
  07ac: v_fmac_f32_e32 v41, v38, v7
  07b0: v_fmac_f32_e32 v41, v26, v8
  07b4: v_rcp_f32_e32 v26, v12
  07b8: v_mul_legacy_f32_e64 v26, |v41|, v26
  07c0: v_mul_legacy_f32_e32 v26, v26, v26
  07c4: v_mul_legacy_f32_e32 v26, 0xc61c4000, v26            ; 0xc61c4000=-10000f
  07cc: v_exp_f32_e32 v26, v26
  07d0: v_fma_f32 v26, v26, s0, 0x3e800000                   ; 0x3e800000=0.25f
  07dc: v_fmac_f32_e32 v30, v26, v32
  07e0: v_fmac_f32_e32 v31, v26, v33
  07e4: v_mov_b32_e32 v32, v23
  07e8: v_mov_b32_e32 v26, v23
  07ec: v_add_f32_e32 v35, -0.5, v30
  07f0: v_add_f32_e32 v36, -0.5, v31
  07f4: s_nop 0
L_07f8:
  07f8: s_mov_b32 s26, 0
  07fc: s_nop 0
L_0800:
  0800: s_add_i32 s0, s44, -1
  0804: s_add_i32 s1, s45, -1
  0808: v_mov_b32_e32 v33, s0
  080c: v_mov_b32_e32 v34, s1
  0810: s_cmp_gt_i32 s86, 0
  0814: s_cselect_b32 s3, -1, 0
  0818: s_cmp_lt_i32 s86, 1
  081c: s_cbranch_scc1 0xd4                                  ; -> L_0b70
  0820: v_cvt_i32_f32_e32 v37, v36
  0824: v_cvt_i32_f32_e32 v38, v35
  0828: s_mov_b32 s6, exec_lo
  082c: s_mov_b32 s30, exec_lo
  0830: s_mov_b32 s27, 0
  0834: v_add_nc_u32_e32 v37, s26, v37
  0838: v_add_nc_u32_e32 v38, s25, v38
  083c: v_med3_i32 v37, v37, 0, s1
  0844: v_med3_i32 v38, v38, 0, s0
  084c: v_mul_lo_u32 v37, s44, v37
  0854: v_add_nc_u32_e32 v37, v37, v38
L_0858:
  0858: s_mul_i32 s0, s44, s27
  085c: s_mul_i32 s0, s0, s45
  0860: v_add_nc_u32_e32 v41, s0, v37
  0864: s_mov_b32 s0, exec_lo
  0868: s_waitcnt lgkmcnt(0)
  086c: buffer_load_dwordx3 v[38:40], v41, s[40:43], 0 idxen
  0874: s_waitcnt vmcnt(0)
  0878: v_cmpx_gt_f32_e32 0, v39
  087c: s_nop 0
  0880: s_andn2_b32 s30, s30, exec_lo
  0884: s_cbranch_scc0 0xb8                                  ; -> L_0b68
  0888: s_and_b32 exec_lo, s0, s30
  088c: v_bfe_u32 v42, v38, 13, 13
  0894: v_and_b32_e32 v43, 0x1fff, v38
  089c: v_cvt_f32_ubyte1_e32 v44, v40
  08a0: v_cvt_f32_ubyte0_e32 v45, v40
  08a4: v_cvt_f32_ubyte2_e32 v40, v40
  08a8: v_cvt_f32_u32_e32 v42, v42
  08ac: v_cvt_f32_u32_e32 v43, v43
  08b0: v_fma_f32 v44, 0x3c008081, v44, -1.0                 ; 0x3c008081=0.007843138f
  08bc: v_fma_f32 v45, 0x3c008081, v45, -1.0                 ; 0x3c008081=0.007843138f
  08c8: v_fma_f32 v40, 0x3c008081, v40, -1.0                 ; 0x3c008081=0.007843138f
  08d4: v_add_f32_e32 v42, 0.5, v42
  08d8: v_add_f32_e32 v43, 0.5, v43
  08dc: v_mul_legacy_f32_e32 v46, v44, v44
  08e0: v_cvt_f32_u32_e32 v49, s45
  08e4: v_rcp_f32_e32 v52, v12
  08e8: v_mul_legacy_f32_e32 v42, s71, v42
  08ec: v_mul_legacy_f32_e32 v43, s70, v43
  08f0: v_fmac_f32_e32 v46, v45, v45
  08f4: v_cvt_f32_u32_e32 v50, s44
  08f8: v_fma_f32 v47, v42, -2.0, 1.0
  0900: v_fma_f32 v48, v43, 2.0, -1.0
  0908: v_fmac_f32_e32 v46, v40, v40
  090c: v_fma_f32 v42, v49, v42, -v31
  0914: v_fma_f32 v49, v47, s73, s74
  091c: v_fma_f32 v51, s22, v47, s23
  0924: v_rsq_f32_e32 v46, v46
  0928: v_fma_f32 v47, s19, v47, s20
  0930: v_fma_f32 v43, v50, v43, -v30
  0938: v_fmac_f32_e32 v49, s72, v48
  093c: v_fmac_f32_e32 v51, s21, v48
  0940: v_mul_legacy_f32_e64 v42, |v42|, |v42|
  0948: v_fmac_f32_e32 v47, s18, v48
  094c: s_mov_b32 s17, exec_lo
  0950: v_mul_legacy_f32_e32 v49, v49, v39
  0954: v_mul_legacy_f32_e32 v48, v51, v39
  0958: v_mul_legacy_f32_e32 v44, v46, v44
  095c: v_mul_legacy_f32_e32 v47, v47, v39
  0960: v_mul_legacy_f32_e32 v45, v46, v45
  0964: v_fma_f32 v49, v49, v6, v29
  096c: v_fmac_f32_e64 v42, |v43|, |v43|
  0974: v_mul_legacy_f32_e32 v44, v44, v7
  0978: v_sub_f32_e32 v39, v39, v12
  097c: v_fmac_f32_e32 v49, v48, v7
  0980: v_mul_legacy_f32_e32 v42, 0xc038aa3b, v42            ; 0xc038aa3b=-2.88539f
  0988: v_fmac_f32_e32 v44, v45, v8
  098c: v_max_f32_e32 v45, 0x3727c5ac, v12                   ; 0x3727c5ac=1e-05f
  0994: v_fmac_f32_e32 v49, v47, v8
  0998: v_mul_legacy_f32_e32 v47, v40, v46
  099c: v_mul_legacy_f32_e64 v43, |v49|, v52
  09a4: v_fmac_f32_e32 v44, v47, v6
  09a8: v_exp_f32_e32 v47, v42
  09ac: v_mul_legacy_f32_e32 v40, v43, v43
  09b0: v_max_f32_e32 v44, 0, v44
  09b4: v_rcp_f32_e32 v43, v45
  09b8: v_add_f32_e64 v45, |v39|, 1.0
  09c0: v_mul_legacy_f32_e32 v40, 0xc8f42400, v40            ; 0xc8f42400=-500000f
  09c8: v_mul_legacy_f32_e32 v46, v44, v44
  09cc: v_rcp_f32_e32 v45, v45
  09d0: v_mul_legacy_f32_e32 v42, v46, v47
  09d4: v_mul_legacy_f32_e64 v39, |v39|, v43
  09dc: v_exp_f32_e32 v40, v40
  09e0: v_max_f32_e32 v43, 0.5, v44
  09e4: v_mad_legacy_f32 v39, 0x3faaaaab, -v39, 1.0 clamp    ; 0x3faaaaab=1.333333f
  09f0: v_mul_legacy_f32_e32 v40, v42, v40
  09f4: v_mul_legacy_f32_e32 v42, v43, v45
  09f8: v_mul_legacy_f32_e32 v39, v40, v39
  09fc: v_cmp_gt_f32_e32 vcc_lo, v42, v32
  0a00: v_max_f32_e32 v32, v42, v32
  0a04: v_cndmask_b32_e32 v17, v17, v41, vcc_lo
  0a08: v_cmpx_lt_f32_e32 0, v39
  0a0c: s_cbranch_execz 76                                   ; -> L_0b40
  0a10: v_add_nc_u32_e32 v40, v41, v27
  0a14: s_mov_b32 s0, 0xc083c5
  0a1c: v_cmp_lt_f32_e32 vcc_lo, v26, v28
  0a20: v_add_f32_e32 v23, v39, v23
  0a24: s_mov_b32 s24, exec_lo
  0a28: v_mad_u32_u24 v40, v40, s0, 0x3c6ef35f               ; 0x3c6ef35f=0.01458439f
  0a34: v_cndmask_b32_e32 v43, v28, v26, vcc_lo
  0a38: v_rcp_f32_e32 v45, v23
  0a3c: v_lshrrev_b32_e32 v42, 12, v40
  0a40: v_xor_b32_e32 v40, v42, v40
  0a44: v_mad_u32_u24 v40, v40, s0, 0x4cdf5a75               ; 0x4cdf5a75=1.171015e+08f
  0a50: v_lshrrev_b32_e32 v42, 12, v40
  0a54: v_xor_b32_e32 v40, v42, v40
  0a58: v_cndmask_b32_e64 v42, 0, 1, vcc_lo
  0a60: v_cmp_lt_f32_e32 vcc_lo, v25, v43
  0a64: v_mad_u32_u24 v40, v40, s0, 0x61c88639               ; 0x61c88639=f16(-9.495e-05,740)
  0a70: v_cndmask_b32_e64 v42, v42, 2, vcc_lo
  0a78: v_lshrrev_b32_e32 v43, 12, v40
  0a7c: v_and_b32_e32 v40, 0xffffff, v40
  0a84: v_cmp_eq_u32_e64 s0, 1, v42
  0a8c: v_xor_b32_e32 v40, v40, v43
  0a90: v_cndmask_b32_e64 v44, v28, v26, s0
  0a98: v_cvt_f32_u32_e32 v40, v40
  0a9c: v_cndmask_b32_e32 v43, v44, v25, vcc_lo
  0aa0: v_cmp_lt_f32_e32 vcc_lo, v24, v43
  0aa4: v_mul_legacy_f32_e32 v43, 0x33800000, v40            ; 0x33800000=f16(0,0.23438)
  0aac: v_cndmask_b32_e64 v40, v42, 3, vcc_lo
  0ab4: v_rcp_f32_e32 v42, v39
  0ab8: v_cmp_eq_u32_e64 s0, 1, v40
  0ac0: v_log_f32_e32 v44, v43
  0ac4: v_cmp_eq_u32_e64 s1, 2, v40
  0acc: v_cndmask_b32_e64 v46, v28, v26, s0
  0ad4: v_mul_legacy_f32_e32 v42, v44, v42
  0ad8: v_mul_legacy_f32_e32 v44, v39, v45
  0adc: v_cndmask_b32_e64 v45, v46, v25, s1
  0ae4: v_exp_f32_e32 v42, v42
  0ae8: v_cmp_lt_f32_e64 s2, v43, v44
  0af0: v_cndmask_b32_e32 v45, v45, v24, vcc_lo
  0af4: v_cndmask_b32_e64 v18, v18, v41, s2
  0afc: v_cmpx_gt_f32_e32 v42, v45
  0b00: v_cmp_eq_u32_e64 s2, 0, v40
  0b08: v_cndmask_b32_e64 v21, v21, v41, s0
  0b10: v_cndmask_b32_e64 v20, v20, v41, s1
  0b18: v_cndmask_b32_e32 v19, v19, v41, vcc_lo
  0b1c: v_cndmask_b32_e64 v26, v26, v39, s0
  0b24: v_cndmask_b32_e64 v22, v22, v41, s2
  0b2c: v_cndmask_b32_e64 v28, v28, v39, s2
  0b34: v_cndmask_b32_e64 v25, v25, v39, s1
  0b3c: v_cndmask_b32_e32 v24, v24, v39, vcc_lo
L_0b40:
  0b40: s_mov_b32 exec_lo, s17
  0b44: s_mov_b32 s0, exec_lo
  0b48: v_cmpx_lt_i32_e32 -1, v38
  0b4c: s_nop 0
  0b50: s_andn2_b32 s30, s30, exec_lo
  0b54: s_cbranch_scc0 4                                     ; -> L_0b68
  0b58: s_and_b32 exec_lo, s0, s30
  0b5c: s_add_i32 s27, s27, 1
  0b60: s_cmp_ge_i32 s27, s86
  0b64: s_cbranch_scc0 -196                                  ; -> L_0858
L_0b68:
  0b68: s_mov_b32 exec_lo, s6
  0b6c: s_nop 0
L_0b70:
  0b70: s_add_i32 s26, s26, 1
  0b74: s_cmp_eq_u32 s26, 2
  0b78: s_cbranch_scc0 -223                                  ; -> L_0800
  0b7c: s_nop 0
  0b80: s_add_i32 s25, s25, 1
  0b84: s_cmp_eq_u32 s25, 2
  0b88: s_cbranch_scc0 -229                                  ; -> L_07f8
  0b8c: s_mov_b32 s6, exec_lo
  0b90: v_cmpx_eq_f32_e32 0, v23
  0b94: s_cbranch_execz 0x1c1                                ; -> L_129c
  0b98: v_floor_f32_e32 v38, v31
  0b9c: v_sub_f32_e32 v35, 0.5, v31
  0ba0: s_cmp_eq_u32 s3, -1
  0ba4: v_cvt_i32_f32_e32 v37, v31
  0ba8: s_cselect_b32 s0, 1, 0
  0bac: v_mov_b32_e32 v23, 0
  0bb0: v_add_f32_e32 v36, v35, v38
  0bb4: v_cvt_i32_f32_e32 v35, v30
  0bb8: s_cmp_lg_u32 s0, 1
  0bbc: s_cselect_b32 vcc_lo, exec_lo, 0
  0bc0: s_cbranch_vccnz 0xd8                                 ; -> L_0f24
  0bc4: v_floor_f32_e32 v23, v30
  0bc8: v_sub_f32_e32 v38, 0.5, v30
  0bcc: v_med3_i32 v39, v37, 0, v34
  0bd4: s_mov_b32 s16, exec_lo
  0bd8: s_mov_b32 s30, exec_lo
  0bdc: s_mov_b32 s26, 0
  0be0: v_add_f32_e32 v23, v38, v23
  0be4: v_cmp_gt_f32_e32 vcc_lo, 0, v23
  0be8: v_cndmask_b32_e64 v38, 0, -1, vcc_lo
  0bf0: v_cmp_lt_f32_e32 vcc_lo, 0, v23
  0bf4: v_add_co_ci_u32_e32 v23, vcc_lo, v38, v35, vcc_lo
  0bf8: v_mul_lo_u32 v38, s44, v39
  0c00: v_med3_i32 v23, v23, 0, v33
  0c08: v_add_nc_u32_e32 v38, v38, v23
  0c0c: v_mov_b32_e32 v23, 0
L_0c10:
  0c10: s_mul_i32 s0, s44, s26
  0c14: s_mul_i32 s0, s0, s45
  0c18: v_add_nc_u32_e32 v42, s0, v38
  0c1c: s_mov_b32 s0, exec_lo
  0c20: s_waitcnt lgkmcnt(0)
  0c24: buffer_load_dwordx3 v[39:41], v42, s[40:43], 0 idxen
  0c2c: s_waitcnt vmcnt(0)
  0c30: v_cmpx_gt_f32_e32 0, v40
  0c34: s_nop 0
  0c38: s_andn2_b32 s30, s30, exec_lo
  0c3c: s_cbranch_scc0 0xb8                                  ; -> L_0f20
  0c40: s_and_b32 exec_lo, s0, s30
  0c44: v_bfe_u32 v43, v39, 13, 13
  0c4c: v_and_b32_e32 v44, 0x1fff, v39
  0c54: v_cvt_f32_ubyte1_e32 v45, v41
  0c58: v_cvt_f32_ubyte0_e32 v46, v41
  0c5c: v_cvt_f32_ubyte2_e32 v41, v41
  0c60: v_cvt_f32_u32_e32 v43, v43
  0c64: v_cvt_f32_u32_e32 v44, v44
  0c68: v_fma_f32 v45, 0x3c008081, v45, -1.0                 ; 0x3c008081=0.007843138f
  0c74: v_fma_f32 v46, 0x3c008081, v46, -1.0                 ; 0x3c008081=0.007843138f
  0c80: v_fma_f32 v41, 0x3c008081, v41, -1.0                 ; 0x3c008081=0.007843138f
  0c8c: v_add_f32_e32 v43, 0.5, v43
  0c90: v_add_f32_e32 v44, 0.5, v44
  0c94: v_mul_legacy_f32_e32 v47, v45, v45
  0c98: v_cvt_f32_u32_e32 v53, s45
  0c9c: v_rcp_f32_e32 v54, v12
  0ca0: v_mul_legacy_f32_e32 v43, s71, v43
  0ca4: v_mul_legacy_f32_e32 v44, s70, v44
  0ca8: v_fmac_f32_e32 v47, v46, v46
  0cac: v_cvt_f32_u32_e32 v51, s44
  0cb0: v_fma_f32 v48, v43, -2.0, 1.0
  0cb8: v_fma_f32 v49, v44, 2.0, -1.0
  0cc0: v_fmac_f32_e32 v47, v41, v41
  0cc4: v_fma_f32 v43, v53, v43, -v31
  0ccc: v_fma_f32 v50, v48, s73, s74
  0cd4: v_fma_f32 v52, s22, v48, s23
  0cdc: v_rsq_f32_e32 v47, v47
  0ce0: v_fma_f32 v48, s19, v48, s20
  0ce8: v_fma_f32 v44, v51, v44, -v30
  0cf0: v_fmac_f32_e32 v50, s72, v49
  0cf4: v_fmac_f32_e32 v52, s21, v49
  0cf8: v_mul_legacy_f32_e64 v43, |v43|, |v43|
  0d00: v_fmac_f32_e32 v48, s18, v49
  0d04: s_mov_b32 s24, exec_lo
  0d08: v_mul_legacy_f32_e32 v50, v50, v40
  0d0c: v_mul_legacy_f32_e32 v49, v52, v40
  0d10: v_mul_legacy_f32_e32 v45, v47, v45
  0d14: v_mul_legacy_f32_e32 v48, v48, v40
  0d18: v_mul_legacy_f32_e32 v46, v47, v46
  0d1c: v_fma_f32 v50, v50, v6, v29
  0d24: v_fmac_f32_e64 v43, |v44|, |v44|
  0d2c: v_mul_legacy_f32_e32 v45, v45, v7
  0d30: v_mul_legacy_f32_e32 v47, v41, v47
  0d34: v_sub_f32_e32 v40, v40, v12
  0d38: v_fmac_f32_e32 v50, v49, v7
  0d3c: v_mul_legacy_f32_e32 v43, 0xc038aa3b, v43            ; 0xc038aa3b=-2.88539f
  0d44: v_fmac_f32_e32 v45, v46, v8
  0d48: v_max_f32_e32 v46, 0x3727c5ac, v12                   ; 0x3727c5ac=1e-05f
  0d50: v_fmac_f32_e32 v50, v48, v8
  0d54: v_exp_f32_e32 v43, v43
  0d58: v_fmac_f32_e32 v45, v47, v6
  0d5c: v_mul_legacy_f32_e64 v44, |v50|, v54
  0d64: v_max_f32_e32 v45, 0, v45
  0d68: v_mul_legacy_f32_e32 v41, v44, v44
  0d6c: v_rcp_f32_e32 v44, v46
  0d70: v_add_f32_e64 v46, |v40|, 1.0
  0d78: v_mul_legacy_f32_e32 v47, v45, v45
  0d7c: v_mul_legacy_f32_e32 v41, 0xc8f42400, v41            ; 0xc8f42400=-500000f
  0d84: v_rcp_f32_e32 v46, v46
  0d88: v_mul_legacy_f32_e32 v43, v47, v43
  0d8c: v_mul_legacy_f32_e64 v40, |v40|, v44
  0d94: v_exp_f32_e32 v41, v41
  0d98: v_max_f32_e32 v44, 0.5, v45
  0d9c: v_mad_legacy_f32 v40, 0x3faaaaab, -v40, 1.0 clamp    ; 0x3faaaaab=1.333333f
  0da8: v_mul_legacy_f32_e32 v41, v43, v41
  0dac: v_mul_legacy_f32_e32 v43, v44, v46
  0db0: v_mul_legacy_f32_e32 v40, v41, v40
  0db4: v_cmp_gt_f32_e32 vcc_lo, v43, v32
  0db8: v_max_f32_e32 v32, v43, v32
  0dbc: v_cndmask_b32_e32 v17, v17, v42, vcc_lo
  0dc0: v_cmpx_lt_f32_e32 0, v40
  0dc4: s_cbranch_execz 76                                   ; -> L_0ef8
  0dc8: v_add_nc_u32_e32 v41, v42, v27
  0dcc: s_mov_b32 s0, 0xc083c5
  0dd4: v_cmp_lt_f32_e32 vcc_lo, v26, v28
  0dd8: v_add_f32_e32 v23, v40, v23
  0ddc: s_mov_b32 s25, exec_lo
  0de0: v_mad_u32_u24 v41, v41, s0, 0x3c6ef35f               ; 0x3c6ef35f=0.01458439f
  0dec: v_cndmask_b32_e32 v44, v28, v26, vcc_lo
  0df0: v_rcp_f32_e32 v46, v23
  0df4: v_lshrrev_b32_e32 v43, 12, v41
  0df8: v_xor_b32_e32 v41, v43, v41
  0dfc: v_mad_u32_u24 v41, v41, s0, 0x4cdf5a75               ; 0x4cdf5a75=1.171015e+08f
  0e08: v_lshrrev_b32_e32 v43, 12, v41
  0e0c: v_xor_b32_e32 v41, v43, v41
  0e10: v_cndmask_b32_e64 v43, 0, 1, vcc_lo
  0e18: v_cmp_lt_f32_e32 vcc_lo, v25, v44
  0e1c: v_mad_u32_u24 v41, v41, s0, 0x61c88639               ; 0x61c88639=f16(-9.495e-05,740)
  0e28: v_cndmask_b32_e64 v43, v43, 2, vcc_lo
  0e30: v_lshrrev_b32_e32 v44, 12, v41
  0e34: v_and_b32_e32 v41, 0xffffff, v41
  0e3c: v_cmp_eq_u32_e64 s0, 1, v43
  0e44: v_xor_b32_e32 v41, v41, v44
  0e48: v_cndmask_b32_e64 v47, v28, v26, s0
  0e50: v_cvt_f32_u32_e32 v41, v41
  0e54: v_cndmask_b32_e32 v47, v47, v25, vcc_lo
  0e58: v_mul_legacy_f32_e32 v44, 0x33800000, v41            ; 0x33800000=f16(0,0.23438)
  0e60: v_cmp_lt_f32_e32 vcc_lo, v24, v47
  0e64: v_log_f32_e32 v45, v44
  0e68: v_cndmask_b32_e64 v41, v43, 3, vcc_lo
  0e70: v_rcp_f32_e32 v43, v40
  0e74: v_cmp_eq_u32_e64 s0, 1, v41
  0e7c: v_cmp_eq_u32_e64 s1, 2, v41
  0e84: v_cndmask_b32_e64 v47, v28, v26, s0
  0e8c: v_mul_legacy_f32_e32 v43, v45, v43
  0e90: v_mul_legacy_f32_e32 v45, v40, v46
  0e94: v_cndmask_b32_e64 v46, v47, v25, s1
  0e9c: v_exp_f32_e32 v43, v43
  0ea0: v_cmp_lt_f32_e64 s2, v44, v45
  0ea8: v_cndmask_b32_e32 v46, v46, v24, vcc_lo
  0eac: v_cndmask_b32_e64 v18, v18, v42, s2
  0eb4: v_cmpx_gt_f32_e32 v43, v46
  0eb8: v_cmp_eq_u32_e64 s2, 0, v41
  0ec0: v_cndmask_b32_e64 v21, v21, v42, s0
  0ec8: v_cndmask_b32_e64 v20, v20, v42, s1
  0ed0: v_cndmask_b32_e32 v19, v19, v42, vcc_lo
  0ed4: v_cndmask_b32_e64 v26, v26, v40, s0
  0edc: v_cndmask_b32_e64 v22, v22, v42, s2
  0ee4: v_cndmask_b32_e64 v28, v28, v40, s2
  0eec: v_cndmask_b32_e64 v25, v25, v40, s1
  0ef4: v_cndmask_b32_e32 v24, v24, v40, vcc_lo
L_0ef8:
  0ef8: s_mov_b32 exec_lo, s24
  0efc: s_mov_b32 s0, exec_lo
  0f00: v_cmpx_lt_i32_e32 -1, v39
  0f04: s_nop 0
  0f08: s_andn2_b32 s30, s30, exec_lo
  0f0c: s_cbranch_scc0 4                                     ; -> L_0f20
  0f10: s_and_b32 exec_lo, s0, s30
  0f14: s_add_i32 s26, s26, 1
  0f18: s_cmp_ge_i32 s26, s86
  0f1c: s_cbranch_scc0 -196                                  ; -> L_0c10
L_0f20:
  0f20: s_mov_b32 exec_lo, s16
L_0f24:
  0f24: s_mov_b32 s16, exec_lo
  0f28: v_cmpx_eq_f32_e32 0, v23
  0f2c: s_cbranch_execz 0xdb                                 ; -> L_129c
  0f30: s_cmp_eq_u32 s3, -1
  0f34: s_cselect_b32 s0, 1, 0
  0f38: s_cmp_lg_u32 s0, 1
  0f3c: s_cselect_b32 vcc_lo, exec_lo, 0
  0f40: s_cbranch_vccnz 0xd6                                 ; -> L_129c
  0f44: v_cmp_gt_f32_e32 vcc_lo, 0, v36
  0f48: v_med3_i32 v33, v35, 0, v33
  0f50: s_mov_b32 s3, exec_lo
  0f54: s_mov_b32 s30, exec_lo
  0f58: s_mov_b32 s26, 0
  0f5c: v_cndmask_b32_e64 v23, 0, -1, vcc_lo
  0f64: v_cmp_lt_f32_e32 vcc_lo, 0, v36
  0f68: v_add_co_ci_u32_e32 v23, vcc_lo, v23, v37, vcc_lo
  0f6c: v_med3_i32 v23, v23, 0, v34
  0f74: v_mul_lo_u32 v23, s44, v23
  0f7c: v_add_nc_u32_e32 v33, v23, v33
  0f80: v_mov_b32_e32 v23, 0
  0f84: s_nop 0
L_0f88:
  0f88: s_mul_i32 s0, s44, s26
  0f8c: s_mul_i32 s0, s0, s45
  0f90: v_add_nc_u32_e32 v37, s0, v33
  0f94: s_mov_b32 s0, exec_lo
  0f98: s_waitcnt lgkmcnt(0)
  0f9c: buffer_load_dwordx3 v[34:36], v37, s[40:43], 0 idxen
  0fa4: s_waitcnt vmcnt(0)
  0fa8: v_cmpx_gt_f32_e32 0, v35
  0fac: s_nop 0
  0fb0: s_andn2_b32 s30, s30, exec_lo
  0fb4: s_cbranch_scc0 0xb8                                  ; -> L_1298
  0fb8: s_and_b32 exec_lo, s0, s30
  0fbc: v_bfe_u32 v38, v34, 13, 13
  0fc4: v_and_b32_e32 v39, 0x1fff, v34
  0fcc: v_cvt_f32_ubyte1_e32 v40, v36
  0fd0: v_cvt_f32_ubyte0_e32 v41, v36
  0fd4: v_cvt_f32_ubyte2_e32 v36, v36
  0fd8: v_cvt_f32_u32_e32 v38, v38
  0fdc: v_cvt_f32_u32_e32 v39, v39
  0fe0: v_fma_f32 v40, 0x3c008081, v40, -1.0                 ; 0x3c008081=0.007843138f
  0fec: v_fma_f32 v41, 0x3c008081, v41, -1.0                 ; 0x3c008081=0.007843138f
  0ff8: v_fma_f32 v36, 0x3c008081, v36, -1.0                 ; 0x3c008081=0.007843138f
  1004: v_add_f32_e32 v38, 0.5, v38
  1008: v_add_f32_e32 v39, 0.5, v39
  100c: v_mul_legacy_f32_e32 v42, v40, v40
  1010: v_cvt_f32_u32_e32 v48, s45
  1014: v_rcp_f32_e32 v49, v12
  1018: v_mul_legacy_f32_e32 v38, s71, v38
  101c: v_mul_legacy_f32_e32 v39, s70, v39
  1020: v_fmac_f32_e32 v42, v41, v41
  1024: v_cvt_f32_u32_e32 v46, s44
  1028: v_fma_f32 v43, v38, -2.0, 1.0
  1030: v_fma_f32 v44, v39, 2.0, -1.0
  1038: v_fmac_f32_e32 v42, v36, v36
  103c: v_fma_f32 v38, v48, v38, -v31
  1044: v_fma_f32 v45, v43, s73, s74
  104c: v_fma_f32 v47, s22, v43, s23
  1054: v_rsq_f32_e32 v42, v42
  1058: v_fma_f32 v43, s19, v43, s20
  1060: v_fma_f32 v39, v46, v39, -v30
  1068: v_fmac_f32_e32 v45, s72, v44
  106c: v_fmac_f32_e32 v47, s21, v44
  1070: v_mul_legacy_f32_e64 v38, |v38|, |v38|
  1078: v_fmac_f32_e32 v43, s18, v44
  107c: v_sub_f32_e32 v46, v35, v12
  1080: v_mul_legacy_f32_e32 v45, v45, v35
  1084: v_mul_legacy_f32_e32 v44, v47, v35
  1088: v_mul_legacy_f32_e32 v40, v42, v40
  108c: v_mul_legacy_f32_e32 v43, v43, v35
  1090: v_mul_legacy_f32_e32 v41, v42, v41
  1094: v_fma_f32 v45, v45, v6, v29
  109c: v_fmac_f32_e64 v38, |v39|, |v39|
  10a4: v_mul_legacy_f32_e32 v47, v40, v7
  10a8: v_mul_legacy_f32_e32 v36, v36, v42
  10ac: s_mov_b32 s24, exec_lo
  10b0: v_fmac_f32_e32 v45, v44, v7
  10b4: v_mul_legacy_f32_e32 v38, 0xc038aa3b, v38            ; 0xc038aa3b=-2.88539f
  10bc: v_fmac_f32_e32 v47, v41, v8
  10c0: v_max_f32_e32 v41, 0x3727c5ac, v12                   ; 0x3727c5ac=1e-05f
  10c8: v_fmac_f32_e32 v45, v43, v8
  10cc: v_exp_f32_e32 v43, v38
  10d0: v_fmac_f32_e32 v47, v36, v6
  10d4: v_mul_legacy_f32_e64 v39, |v45|, v49
  10dc: v_max_f32_e32 v40, 0, v47
  10e0: v_mul_legacy_f32_e32 v36, v39, v39
  10e4: v_rcp_f32_e32 v39, v41
  10e8: v_add_f32_e64 v41, |v46|, 1.0
  10f0: v_mul_legacy_f32_e32 v42, v40, v40
  10f4: v_mul_legacy_f32_e32 v36, 0xc8f42400, v36            ; 0xc8f42400=-500000f
  10fc: v_rcp_f32_e32 v41, v41
  1100: v_mul_legacy_f32_e32 v38, v42, v43
  1104: v_mul_legacy_f32_e64 v35, |v46|, v39
  110c: v_exp_f32_e32 v36, v36
  1110: v_max_f32_e32 v39, 0.5, v40
  1114: v_mad_legacy_f32 v35, 0x3faaaaab, -v35, 1.0 clamp    ; 0x3faaaaab=1.333333f
  1120: v_mul_legacy_f32_e32 v36, v38, v36
  1124: v_mul_legacy_f32_e32 v38, v39, v41
  1128: v_mul_legacy_f32_e32 v35, v36, v35
  112c: v_cmp_gt_f32_e32 vcc_lo, v38, v32
  1130: v_max_f32_e32 v32, v38, v32
  1134: v_cndmask_b32_e32 v17, v17, v37, vcc_lo
  1138: v_cmpx_lt_f32_e32 0, v35
  113c: s_cbranch_execz 76                                   ; -> L_1270
  1140: v_add_nc_u32_e32 v36, v37, v27
  1144: s_mov_b32 s0, 0xc083c5
  114c: v_cmp_lt_f32_e32 vcc_lo, v26, v28
  1150: v_add_f32_e32 v23, v35, v23
  1154: s_mov_b32 s25, exec_lo
  1158: v_mad_u32_u24 v36, v36, s0, 0x3c6ef35f               ; 0x3c6ef35f=0.01458439f
  1164: v_cndmask_b32_e32 v39, v28, v26, vcc_lo
  1168: v_rcp_f32_e32 v41, v23
  116c: v_lshrrev_b32_e32 v38, 12, v36
  1170: v_xor_b32_e32 v36, v38, v36
  1174: v_mad_u32_u24 v36, v36, s0, 0x4cdf5a75               ; 0x4cdf5a75=1.171015e+08f
  1180: v_lshrrev_b32_e32 v38, 12, v36
  1184: v_xor_b32_e32 v36, v38, v36
  1188: v_cndmask_b32_e64 v38, 0, 1, vcc_lo
  1190: v_cmp_lt_f32_e32 vcc_lo, v25, v39
  1194: v_mad_u32_u24 v36, v36, s0, 0x61c88639               ; 0x61c88639=f16(-9.495e-05,740)
  11a0: v_cndmask_b32_e64 v38, v38, 2, vcc_lo
  11a8: v_lshrrev_b32_e32 v39, 12, v36
  11ac: v_and_b32_e32 v36, 0xffffff, v36
  11b4: v_cmp_eq_u32_e64 s0, 1, v38
  11bc: v_xor_b32_e32 v36, v36, v39
  11c0: v_cndmask_b32_e64 v40, v28, v26, s0
  11c8: v_cvt_f32_u32_e32 v36, v36
  11cc: v_cndmask_b32_e32 v39, v40, v25, vcc_lo
  11d0: v_cmp_lt_f32_e32 vcc_lo, v24, v39
  11d4: v_mul_legacy_f32_e32 v39, 0x33800000, v36            ; 0x33800000=f16(0,0.23438)
  11dc: v_cndmask_b32_e64 v36, v38, 3, vcc_lo
  11e4: v_rcp_f32_e32 v38, v35
  11e8: v_cmp_eq_u32_e64 s0, 1, v36
  11f0: v_log_f32_e32 v40, v39
  11f4: v_cmp_eq_u32_e64 s1, 2, v36
  11fc: v_cndmask_b32_e64 v42, v28, v26, s0
  1204: v_mul_legacy_f32_e32 v38, v40, v38
  1208: v_mul_legacy_f32_e32 v40, v35, v41
  120c: v_cndmask_b32_e64 v41, v42, v25, s1
  1214: v_exp_f32_e32 v38, v38
  1218: v_cmp_lt_f32_e64 s2, v39, v40
  1220: v_cndmask_b32_e32 v41, v41, v24, vcc_lo
  1224: v_cndmask_b32_e64 v18, v18, v37, s2
  122c: v_cmpx_gt_f32_e32 v38, v41
  1230: v_cmp_eq_u32_e64 s2, 0, v36
  1238: v_cndmask_b32_e64 v21, v21, v37, s0
  1240: v_cndmask_b32_e64 v20, v20, v37, s1
  1248: v_cndmask_b32_e32 v19, v19, v37, vcc_lo
  124c: v_cndmask_b32_e64 v26, v26, v35, s0
  1254: v_cndmask_b32_e64 v22, v22, v37, s2
  125c: v_cndmask_b32_e64 v28, v28, v35, s2
  1264: v_cndmask_b32_e64 v25, v25, v35, s1
  126c: v_cndmask_b32_e32 v24, v24, v35, vcc_lo
L_1270:
  1270: s_mov_b32 exec_lo, s24
  1274: s_mov_b32 s0, exec_lo
  1278: v_cmpx_lt_i32_e32 -1, v34
  127c: s_nop 0
  1280: s_andn2_b32 s30, s30, exec_lo
  1284: s_cbranch_scc0 4                                     ; -> L_1298
  1288: s_and_b32 exec_lo, s0, s30
  128c: s_add_i32 s26, s26, 1
  1290: s_cmp_ge_i32 s26, s86
  1294: s_cbranch_scc0 -196                                  ; -> L_0f88
L_1298:
  1298: s_mov_b32 exec_lo, s3
L_129c:
  129c: s_mov_b32 exec_lo, s6
  12a0: v_mul_legacy_f32_e32 v30, 0x3f5bab79, v6             ; 0x3f5bab79=0.8580852f
  12a8: s_load_dwordx4 s[16:19], s[4:5], 0x420
  12b0: v_mul_legacy_f32_e32 v29, v7, v7
  12b4: v_mov_b32_e32 v40, 0
  12b8: s_mov_b32 s0, 0x3f3e3d6f                             ; 0x3f3e3d6f=0.7431249f
  12c0: v_mul_legacy_f32_e32 v35, v30, v8
  12c4: v_mul_legacy_f32_e32 v36, v30, v7
  12c8: v_mul_legacy_f32_e32 v30, 0x3f5bab79, v8             ; 0x3f5bab79=0.8580852f
  12d0: v_fma_f32 v33, v8, v8, -v29
  12d8: v_cmp_ne_u32_e32 vcc_lo, -1, v18
  12dc: v_mul_legacy_f32_e32 v27, v8, v8
  12e0: v_mul_legacy_f32_e32 v38, 0x3f82fc67, v7             ; 0x3f82fc67=1.023328f
  12e8: v_mul_legacy_f32_e32 v31, v30, v7
  12ec: v_mul_legacy_f32_e32 v30, v6, v6
  12f0: v_mul_legacy_f32_e32 v34, 0x3f82fc67, v6             ; 0x3f82fc67=1.023328f
  12f8: v_mul_legacy_f32_e32 v37, 0x3f82fc67, v8             ; 0x3f82fc67=1.023328f
  1300: v_mul_legacy_f32_e32 v33, 0x3edbab79, v33            ; 0x3edbab79=0.4290426f
  1308: v_mov_b32_e32 v39, v40
  130c: v_fma_f32 v32, v30, s0, 0xbe7da73e                   ; 0xbe7da73e=-0.2477083f
  1318: v_mov_b32_e32 v41, v40
  131c: v_mov_b32_e32 v42, v40
  1320: s_mov_b32 s3, 0
  1324: s_nop 0
L_1328:
  1328: s_mov_b32 s1, exec_lo
  132c: v_cmpx_lt_f32_e32 0, v28
  1330: s_cbranch_execz 0x69                                 ; -> L_14d8
  1334: s_nop 0
  1338: s_cmp_eq_u32 s3, 2
  133c: s_mov_b32 s2, exec_lo
  1340: s_cselect_b32 s0, exec_lo, 0
  1344: s_cmp_eq_u32 s3, 3
  1348: v_cndmask_b32_e64 v46, v22, v20, s0
  1350: s_cselect_b32 s0, exec_lo, 0
  1354: v_cndmask_b32_e64 v43, v46, v19, s0
  135c: v_cmpx_ne_u32_e32 -1, v43
  1360: s_cbranch_execz 93                                   ; -> L_14d8
  1364: s_nop 0
  1368: s_waitcnt lgkmcnt(0)
  136c: s_nop 0
  1370: s_nop 0
  1374: buffer_load_dwordx4 v[44:47], v43, s[16:19], 0 idxen
  137c: buffer_load_dwordx4 v[48:51], v43, s[16:19], 0 idxen offset:16
  1384: s_mov_b32 s0, 0x3f62dfcf                             ; 0x3f62dfcf=0.8862275f
  138c: v_add_f32_e32 v40, v28, v40
  1390: s_waitcnt vmcnt(1)
  1394: v_fma_mix_f32 v52, v44, s0, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  139c: v_fma_mix_f32 v44, v44, s0, 0 op_sel_hi:[1,0,0]
  13a4: v_fma_mix_f32 v52, v46, v38, v52 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  13ac: v_fma_mix_f32 v44, v45, v37, v44 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  13b4: v_fma_mix_f32 v45, v45, s0, 0 op_sel_hi:[1,0,0]
  13bc: v_fma_mix_f32 v44, v46, v38, v44 op_sel_hi:[1,0,0]
  13c4: v_fma_mix_f32 v45, v47, v38, v45 op_sel_hi:[1,0,0]
  13cc: v_fma_mix_f32 v47, v47, v37, v52 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  13d4: s_waitcnt vmcnt(0)
  13d8: v_fma_mix_f32 v44, v48, v34, v44 op_sel_hi:[1,0,0]
  13e0: v_fma_mix_f32 v46, v49, v34, v45 op_sel_hi:[1,0,0]
  13e8: v_fma_mix_f32 v44, v50, v35, v44 op_sel_hi:[1,0,0]
  13f0: v_fma_mix_f32 v45, v49, v37, v46 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  13f8: v_fma_mix_f32 v46, v48, v34, v47 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1400: buffer_load_dwordx2 v[47:48], v43, s[16:19], 0 idxen offset:48
  1408: v_fma_mix_f32 v49, v51, v35, v45 op_sel_hi:[1,0,0]
  1410: v_fma_mix_f32 v50, v50, v35, v46 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1418: v_fma_mix_f32 v51, v51, v33, v44 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1420: buffer_load_dwordx4 v[43:46], v43, s[16:19], 0 idxen offset:32
  1428: s_waitcnt vmcnt(0)
  142c: v_fma_mix_f32 v50, v43, v36, v50 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1434: v_fma_mix_f32 v43, v43, v36, v51 op_sel_hi:[1,0,0]
  143c: v_fma_mix_f32 v49, v44, v36, v49 op_sel_hi:[1,0,0]
  1444: v_fma_mix_f32 v44, v44, v33, v50 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  144c: v_fma_mix_f32 v43, v45, v31, v43 op_sel_hi:[1,0,0]
  1454: v_fma_mix_f32 v49, v46, v31, v49 op_sel_hi:[1,0,0]
  145c: v_fma_mix_f32 v45, v45, v31, v44 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1464: v_fma_mix_f32 v43, v47, v32, v43 op_sel_hi:[1,0,0]
  146c: v_fma_mix_f32 v44, v47, v32, v45 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1474: v_max_f32_e32 v43, 0, v43
  1478: v_fma_mix_f32 v45, v46, v33, v49 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1480: v_max_f32_e32 v44, 0, v44
  1484: v_sqrt_f32_e32 v46, v43
  1488: v_cmp_lt_f32_e64 s0, 1.0, v43
  1490: v_fma_mix_f32 v45, v48, v32, v45 op_sel_hi:[1,0,0]
  1498: v_max_f32_e32 v45, 0, v45
  149c: v_cndmask_b32_e64 v43, v43, v46, s0
  14a4: v_cmp_lt_f32_e64 s0, 1.0, v44
  14ac: v_fmac_f32_e32 v42, v43, v28
  14b0: v_sqrt_f32_e32 v43, v44
  14b4: v_cndmask_b32_e64 v43, v44, v43, s0
  14bc: v_cmp_lt_f32_e64 s0, 1.0, v45
  14c4: v_fmac_f32_e32 v41, v43, v28
  14c8: v_sqrt_f32_e32 v43, v45
  14cc: v_cndmask_b32_e64 v46, v45, v43, s0
  14d4: v_fmac_f32_e32 v39, v46, v28
L_14d8:
  14d8: s_mov_b32 exec_lo, s1
  14dc: s_add_i32 s1, s3, 1
  14e0: s_mov_b32 s2, exec_lo
  14e4: s_cmp_eq_u32 s1, 2
  14e8: s_cselect_b32 s0, exec_lo, 0
  14ec: s_cmp_eq_u32 s1, 3
  14f0: v_cndmask_b32_e64 v43, v26, v25, s0
  14f8: s_cselect_b32 s3, exec_lo, 0
  14fc: v_cndmask_b32_e64 v28, v43, v24, s3
  1504: v_cmpx_lt_f32_e32 0, v28
  1508: s_cbranch_execz 0x65                                 ; -> L_16a0
  150c: s_nop 0
  1510: v_cndmask_b32_e64 v46, v21, v20, s0
  1518: v_cndmask_b32_e64 v43, v46, v19, s3
  1520: s_mov_b32 s3, exec_lo
  1524: v_cmpx_ne_u32_e32 -1, v43
  1528: s_cbranch_execz 93                                   ; -> L_16a0
  152c: s_nop 0
  1530: s_waitcnt lgkmcnt(0)
  1534: s_nop 0
  1538: s_nop 0
  153c: buffer_load_dwordx4 v[44:47], v43, s[16:19], 0 idxen
  1544: buffer_load_dwordx4 v[48:51], v43, s[16:19], 0 idxen offset:16
  154c: s_mov_b32 s0, 0x3f62dfcf                             ; 0x3f62dfcf=0.8862275f
  1554: v_add_f32_e32 v40, v28, v40
  1558: s_waitcnt vmcnt(1)
  155c: v_fma_mix_f32 v52, v44, s0, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1564: v_fma_mix_f32 v44, v44, s0, 0 op_sel_hi:[1,0,0]
  156c: v_fma_mix_f32 v52, v46, v38, v52 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1574: v_fma_mix_f32 v44, v45, v37, v44 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  157c: v_fma_mix_f32 v45, v45, s0, 0 op_sel_hi:[1,0,0]
  1584: v_fma_mix_f32 v44, v46, v38, v44 op_sel_hi:[1,0,0]
  158c: v_fma_mix_f32 v45, v47, v38, v45 op_sel_hi:[1,0,0]
  1594: v_fma_mix_f32 v47, v47, v37, v52 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  159c: s_waitcnt vmcnt(0)
  15a0: v_fma_mix_f32 v44, v48, v34, v44 op_sel_hi:[1,0,0]
  15a8: v_fma_mix_f32 v46, v49, v34, v45 op_sel_hi:[1,0,0]
  15b0: v_fma_mix_f32 v44, v50, v35, v44 op_sel_hi:[1,0,0]
  15b8: v_fma_mix_f32 v45, v49, v37, v46 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  15c0: v_fma_mix_f32 v46, v48, v34, v47 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  15c8: buffer_load_dwordx2 v[47:48], v43, s[16:19], 0 idxen offset:48
  15d0: v_fma_mix_f32 v49, v51, v35, v45 op_sel_hi:[1,0,0]
  15d8: v_fma_mix_f32 v50, v50, v35, v46 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  15e0: v_fma_mix_f32 v51, v51, v33, v44 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  15e8: buffer_load_dwordx4 v[43:46], v43, s[16:19], 0 idxen offset:32
  15f0: s_waitcnt vmcnt(0)
  15f4: v_fma_mix_f32 v50, v43, v36, v50 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  15fc: v_fma_mix_f32 v43, v43, v36, v51 op_sel_hi:[1,0,0]
  1604: v_fma_mix_f32 v49, v44, v36, v49 op_sel_hi:[1,0,0]
  160c: v_fma_mix_f32 v44, v44, v33, v50 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1614: v_fma_mix_f32 v43, v45, v31, v43 op_sel_hi:[1,0,0]
  161c: v_fma_mix_f32 v49, v46, v31, v49 op_sel_hi:[1,0,0]
  1624: v_fma_mix_f32 v45, v45, v31, v44 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  162c: v_fma_mix_f32 v43, v47, v32, v43 op_sel_hi:[1,0,0]
  1634: v_fma_mix_f32 v44, v47, v32, v45 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  163c: v_max_f32_e32 v43, 0, v43
  1640: v_fma_mix_f32 v45, v46, v33, v49 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1648: v_max_f32_e32 v44, 0, v44
  164c: v_sqrt_f32_e32 v46, v43
  1650: v_cmp_lt_f32_e64 s0, 1.0, v43
  1658: v_fma_mix_f32 v45, v48, v32, v45 op_sel_hi:[1,0,0]
  1660: v_max_f32_e32 v45, 0, v45
  1664: v_cndmask_b32_e64 v43, v43, v46, s0
  166c: v_cmp_lt_f32_e64 s0, 1.0, v44
  1674: v_fmac_f32_e32 v42, v43, v28
  1678: v_sqrt_f32_e32 v43, v44
  167c: v_cndmask_b32_e64 v43, v44, v43, s0
  1684: v_cmp_lt_f32_e64 s0, 1.0, v45
  168c: v_fmac_f32_e32 v41, v43, v28
  1690: v_sqrt_f32_e32 v43, v45
  1694: v_cndmask_b32_e64 v46, v45, v43, s0
  169c: v_fmac_f32_e32 v39, v46, v28
L_16a0:
  16a0: s_mov_b32 exec_lo, s2
  16a4: s_add_i32 s3, s1, 1
  16a8: s_cmp_eq_u32 s3, 3
  16ac: s_cselect_b32 s0, exec_lo, 0
  16b0: s_cmp_eq_u32 s3, 4
  16b4: v_cndmask_b32_e64 v28, v25, v24, s0
  16bc: s_cbranch_scc0 -230                                  ; -> L_1328
  16c0: s_load_dwordx4 s[24:27], s[4:5], 0x2e0
  16c8: v_cmp_eq_f32_e64 s0, 0, v23
  16d0: v_cndmask_b32_e32 v17, v17, v18, vcc_lo
  16d4: s_mov_b32 s1, exec_lo
  16d8: v_cmpx_lt_f32_e32 0, v40
  16dc: s_cbranch_execz 26                                   ; -> L_1748
  16e0: v_rcp_f32_e32 v24, v40
  16e4: s_waitcnt lgkmcnt(0)
  16e8: s_buffer_load_dword s2, s[24:27], null
  16f0: v_mul_legacy_f32_e32 v19, v42, v24
  16f4: v_mul_legacy_f32_e32 v20, v41, v24
  16f8: v_mul_legacy_f32_e32 v18, v39, v24
  16fc: v_mul_legacy_f32_e32 v21, v19, v19
  1700: v_cmp_lt_f32_e32 vcc_lo, 1.0, v19
  1704: v_mul_legacy_f32_e32 v22, v20, v20
  1708: v_mul_legacy_f32_e32 v23, v18, v18
  170c: v_cndmask_b32_e32 v19, v19, v21, vcc_lo
  1710: v_cmp_lt_f32_e32 vcc_lo, 1.0, v20
  1714: v_mul_legacy_f32_e32 v19, 0x3ea2f983, v19            ; 0x3ea2f983=0.3183099f
  171c: v_cndmask_b32_e32 v20, v20, v22, vcc_lo
  1720: v_cmp_lt_f32_e32 vcc_lo, 1.0, v18
  1724: v_mul_legacy_f32_e32 v20, 0x3ea2f983, v20            ; 0x3ea2f983=0.3183099f
  172c: v_cndmask_b32_e32 v18, v18, v23, vcc_lo
  1730: v_mul_legacy_f32_e32 v21, 0x3ea2f983, v18            ; 0x3ea2f983=0.3183099f
  1738: s_waitcnt lgkmcnt(0)
  173c: v_mul_legacy_f32_e32 v18, s2, v19
  1740: v_mul_legacy_f32_e32 v19, s2, v20
  1744: v_mul_legacy_f32_e32 v20, s2, v21
L_1748:
  1748: s_andn2_b32 exec_lo, s1, exec_lo
  174c: s_cbranch_execz 84                                   ; -> L_18a0
  1750: s_waitcnt lgkmcnt(0)
  1754: buffer_load_dwordx4 v[18:21], v17, s[16:19], 0 idxen
  175c: buffer_load_dwordx4 v[22:25], v17, s[16:19], 0 idxen offset:16
  1764: buffer_load_dwordx4 v[39:42], v17, s[16:19], 0 idxen offset:32
  176c: buffer_load_dwordx2 v[43:44], v17, s[16:19], 0 idxen offset:48
  1774: s_mov_b32 s2, 0x3f62dfcf                             ; 0x3f62dfcf=0.8862275f
  177c: s_waitcnt vmcnt(3)
  1780: v_fma_mix_f32 v28, v19, s2, 0 op_sel_hi:[1,0,0]
  1788: v_fma_mix_f32 v26, v18, s2, 0 op_sel_hi:[1,0,0]
  1790: v_fma_mix_f32 v47, v18, s2, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1798: s_buffer_load_dword s2, s[24:27], null
  17a0: v_fma_mix_f32 v45, v21, v38, v28 op_sel_hi:[1,0,0]
  17a8: v_fma_mix_f32 v19, v19, v37, v26 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  17b0: v_fma_mix_f32 v18, v20, v38, v47 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  17b8: v_fma_mix_f32 v19, v20, v38, v19 op_sel_hi:[1,0,0]
  17c0: v_fma_mix_f32 v47, v21, v37, v18 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  17c8: s_waitcnt vmcnt(2)
  17cc: v_fma_mix_f32 v20, v23, v34, v45 op_sel_hi:[1,0,0]
  17d4: v_fma_mix_f32 v26, v22, v34, v19 op_sel_hi:[1,0,0]
  17dc: v_fma_mix_f32 v18, v22, v34, v47 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  17e4: v_fma_mix_f32 v20, v23, v37, v20 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  17ec: v_fma_mix_f32 v19, v24, v35, v26 op_sel_hi:[1,0,0]
  17f4: v_fma_mix_f32 v18, v24, v35, v18 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  17fc: v_fma_mix_f32 v23, v25, v35, v20 op_sel_hi:[1,0,0]
  1804: v_fma_mix_f32 v22, v25, v33, v19 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  180c: s_waitcnt vmcnt(1)
  1810: v_fma_mix_f32 v18, v39, v36, v18 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1818: v_fma_mix_f32 v20, v40, v36, v23 op_sel_hi:[1,0,0]
  1820: v_fma_mix_f32 v22, v39, v36, v22 op_sel_hi:[1,0,0]
  1828: v_fma_mix_f32 v18, v40, v33, v18 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1830: v_fma_mix_f32 v20, v42, v31, v20 op_sel_hi:[1,0,0]
  1838: v_fma_mix_f32 v22, v41, v31, v22 op_sel_hi:[1,0,0]
  1840: v_fma_mix_f32 v18, v41, v31, v18 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1848: v_fma_mix_f32 v23, v42, v33, v20 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1850: s_waitcnt vmcnt(0)
  1854: v_fma_mix_f32 v19, v43, v32, v22 op_sel_hi:[1,0,0]
  185c: v_fma_mix_f32 v18, v43, v32, v18 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  1864: v_fma_mix_f32 v20, v44, v32, v23 op_sel_hi:[1,0,0]
  186c: v_max_f32_e32 v19, 0, v19
  1870: v_max_f32_e32 v18, 0, v18
  1874: v_max_f32_e32 v20, 0, v20
  1878: v_mul_legacy_f32_e32 v19, 0x3ea2f983, v19            ; 0x3ea2f983=0.3183099f
  1880: v_mul_legacy_f32_e32 v21, 0x3ea2f983, v18            ; 0x3ea2f983=0.3183099f
  1888: v_mul_legacy_f32_e32 v20, 0x3ea2f983, v20            ; 0x3ea2f983=0.3183099f
  1890: s_waitcnt lgkmcnt(0)
  1894: v_mul_legacy_f32_e32 v18, s2, v19
  1898: v_mul_legacy_f32_e32 v19, s2, v21
  189c: v_mul_legacy_f32_e32 v20, s2, v20
L_18a0:
  18a0: s_mov_b32 exec_lo, s1
  18a4: s_buffer_load_dword s1, s[60:63], 0x744
  18ac: s_waitcnt lgkmcnt(0)
  18b0: s_buffer_load_dwordx4 s[16:19], s[56:59], 0x1a0
  18b8: s_buffer_load_dword s2, s[56:59], 0x1d8
  18c0: s_waitcnt lgkmcnt(0)
  18c4: v_fma_f32 v21, v12, s18, s19 clamp
  18cc: v_fma_f32 v23, v12, s16, s17 clamp
  18d4: s_buffer_load_dwordx4 s[16:19], s[60:63], 0x7e0
  18dc: v_sub_f32_e32 v21, v21, v23
  18e0: v_fmac_f32_e32 v23, s2, v21
  18e4: v_cmp_le_f32_e64 s2, s1, 0
  18ec: v_mul_legacy_f32_e32 v21, v23, v16
  18f0: s_and_b32 vcc_lo, exec_lo, s2
  18f4: s_waitcnt lgkmcnt(0)
  18f8: v_fmac_f32_e32 v18, s16, v21
  18fc: v_fmac_f32_e32 v19, s17, v21
  1900: v_fmac_f32_e32 v20, s18, v21
  1904: s_cbranch_vccnz 87                                   ; -> L_1a64
  1908: s_buffer_load_dwordx2 s[2:3], s[56:59], 0x1b0
  1910: s_buffer_load_dword s6, s[60:63], 0x74c
  1918: s_load_dwordx4 s[16:19], s[4:5], 0xf60
  1920: v_mul_legacy_f32_e32 v12, s1, v23
  1924: s_mov_b32 s77, 0xc00000
  192c: s_mov_b32 s78, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1934: s_mov_b32 s79, 0
  1938: s_movk_i32 s76, 0x1b6
  193c: s_buffer_load_dwordx4 s[28:31], s[64:67], 0x4fc
  1944: v_sub_f32_e32 v16, 0x3dcccccd, v6                    ; 0x3dcccccd=0.1f
  194c: v_max_f32_e64 v26, v16, v16 clamp
  1954: v_sub_f32_e64 v16, 1.0, v16 clamp
  195c: s_waitcnt lgkmcnt(0)
  1960: v_fma_f32 v11, v11, s2, s3 clamp
  1968: s_buffer_load_dwordx4 s[20:23], s[16:19], 0x8b0
  1970: s_buffer_load_dword s1, s[16:19], 0x8ac
  1978: s_buffer_load_dwordx4 s[44:47], s[16:19], 0xb44
  1980: v_log_f32_e32 v11, v11
  1984: s_buffer_load_dwordx4 s[32:35], s[16:19], 0x8d0
  198c: v_mul_legacy_f32_e32 v11, s6, v11
  1990: v_exp_f32_e32 v11, v11
  1994: s_waitcnt lgkmcnt(0)
  1998: v_fma_f32 v22, s23, v10, s21
  19a0: v_mov_b32_e32 v34, s46
  19a4: v_sub_f32_e64 v21, 1.0, v11 clamp
  19ac: v_fmac_f32_e32 v26, v16, v11
  19b0: v_mul_legacy_f32_e32 v23, s1, v21
  19b4: v_fma_f32 v21, s22, v9, s20
  19bc: s_load_dwordx8 s[16:23], s[4:5], 0xb80
  19c4: v_cmp_eq_f32_e64 s1, s34, -1.0
  19cc: s_and_b32 vcc_lo, exec_lo, s1
  19d0: s_waitcnt lgkmcnt(0)
  19d4: image_sample_l v[21:23], v[21:23], s[16:23], s[76:79] dmask:0x7 dim:SQ_RSRC_IMG_2D
  19dc: s_waitcnt vmcnt(0)
  19e0: v_fma_f32 v11, v21, v12, s44
  19e8: v_fma_f32 v21, v22, v12, s45
  19f0: v_fmac_f32_e32 v34, v23, v12
  19f4: v_mul_legacy_f32_e32 v11, s28, v11
  19f8: v_mul_legacy_f32_e32 v21, s29, v21
  19fc: v_mul_legacy_f32_e32 v16, s30, v34
  1a00: v_mul_legacy_f32_e32 v11, v11, v26
  1a04: v_mul_legacy_f32_e32 v12, v21, v26
  1a08: v_mul_legacy_f32_e32 v23, v16, v26
  1a0c: v_mov_b32_e32 v21, 1.0
  1a10: s_cbranch_vccnz 17                                   ; -> L_1a58
  1a14: v_subrev_f32_e32 v10, s33, v10
  1a18: v_subrev_f32_e32 v9, s32, v9
  1a1c: v_sub_f32_e64 v21, 1.0, s35
  1a24: v_mul_legacy_f32_e32 v10, v10, v10
  1a28: v_fmac_f32_e32 v10, v9, v9
  1a2c: v_sqrt_f32_e32 v9, v10
  1a30: v_rcp_f32_e32 v10, v21
  1a34: v_fma_f32 v9, s34, v9, -s35
  1a3c: v_mul_legacy_f32_e64 v9, v9, v10 clamp
  1a44: v_madak_f32 v10, -2.0, v9, 0x40400000                ; 0x40400000=3f
  1a4c: v_mul_legacy_f32_e32 v9, v9, v9
  1a50: v_fmaak_f32 v21, v9, v10, 0x38d1b717                 ; 0x38d1b717=0.0001f
L_1a58:
  1a58: v_fmac_f32_e32 v18, v11, v21
  1a5c: v_fmac_f32_e32 v19, v12, v21
  1a60: v_fmac_f32_e32 v20, v23, v21
L_1a64:
  1a64: s_buffer_load_dword s1, s[24:27], 4
  1a6c: v_mul_legacy_f32_e32 v9, v18, v13
  1a70: v_mul_legacy_f32_e32 v10, v19, v14
  1a74: v_mul_legacy_f32_e32 v11, v20, v15
  1a78: s_cmp_eq_u32 s7, 0
  1a7c: s_waitcnt lgkmcnt(0)
  1a80: v_mul_legacy_f32_e32 v9, s1, v9
  1a84: v_mul_legacy_f32_e32 v10, s1, v10
  1a88: v_mul_legacy_f32_e32 v11, s1, v11
  1a8c: s_cbranch_scc1 36                                    ; -> L_1b20
  1a90: v_med3_f32 v9, v9, 0, 0x477f8000                     ; 0x477f8000=65408f
  1a9c: v_med3_f32 v10, v10, 0, 0x477f8000                   ; 0x477f8000=65408f
  1aa8: v_med3_f32 v11, v11, 0, 0x477f8000                   ; 0x477f8000=65408f
  1ab4: v_max3_f32 v12, 0x37800000, v9, v10                  ; 0x37800000=1.525879e-05f
  1ac0: v_max_f32_e32 v12, v12, v11
  1ac4: v_add_nc_u32_e32 v12, 0x7804000, v12
  1acc: v_and_b32_e32 v12, 0x7f800000, v12
  1ad4: v_add_f32_e32 v10, v12, v10
  1ad8: v_add_f32_e32 v9, v12, v9
  1adc: v_add_f32_e32 v11, v12, v11
  1ae0: v_lshl_add_u32 v13, v12, 4, 0x10000000               ; 0x10000000=f16(0,0.00048828)
  1aec: v_lshlrev_b32_e32 v10, 9, v10
  1af0: v_and_b32_e32 v9, 0x1ff, v9
  1af8: v_lshl_or_b32 v11, v11, 18, v13
  1b00: v_or3_b32 v9, v11, v10, v9
  1b08: v_mov_b32_e32 v10, v9
  1b0c: v_mov_b32_e32 v11, v9
  1b10: v_mov_b32_e32 v12, v9
  1b14: image_store v[9:12], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1b1c: s_branch 6                                           ; -> L_1b38
L_1b20:
  1b20: s_load_dwordx8 s[16:23], s[84:85], 0x1c0
  1b28: v_mov_b32_e32 v12, 0
  1b2c: s_waitcnt lgkmcnt(0)
  1b30: image_store v[9:12], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1b38:
  1b38: s_load_dwordx4 s[24:27], s[4:5], 0x5c0
  1b40: v_nop
  1b44: s_load_dwordx8 s[16:23], s[4:5], 0x9e0
  1b4c: s_buffer_load_dword s1, s[56:59], 0x80
  1b54: v_add_f32_e32 v11, v27, v29
  1b58: s_load_dwordx8 s[32:39], s[84:85], 0x160
  1b60: v_cndmask_b32_e64 v13, 0, 0x80, s0
  1b6c: s_mov_b32 s44, exec_lo
  1b70: v_add_f32_e32 v11, v11, v30
  1b74: v_mul_legacy_f32_e64 v11, 0x3f969696, v11 clamp      ; 0x3f969696=1.176471f
  1b80: v_mul_legacy_f32_e32 v11, 0x40e00000, v11            ; 0x40e00000=7f
  1b88: s_waitcnt lgkmcnt(0)
  1b8c: buffer_load_format_xy v[9:10], v17, s[24:27], 0 idxen
  1b94: v_nop
  1b98: s_load_dwordx8 s[24:31], s[84:85], 0x100
  1ba0: v_cvt_u32_f32_e32 v11, v11
  1ba4: v_lshlrev_b32_e32 v14, 4, v11
  1ba8: v_mov_b32_e32 v11, 0
  1bac: s_waitcnt lgkmcnt(0)
  1bb0: image_load v9, v[0:1], s[24:31] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  1bb8: v_nop
  1bbc: s_load_dwordx8 s[24:31], s[84:85], 0x180
  1bc4: s_waitcnt vmcnt(1)
  1bc8: v_cvt_f32_u32_e32 v10, v10
  1bcc: v_fma_f32 v10, 0xbb808081, v10, 1.0                  ; 0xbb808081=-0.003921569f
  1bd8: v_log_f32_e32 v10, v10
  1bdc: v_mul_legacy_f32_e32 v10, s1, v10
  1be0: s_waitcnt vmcnt(0)
  1be4: v_lshrrev_b32_e32 v12, 3, v9
  1be8: v_and_b32_e32 v18, 4, v9
  1bec: v_exp_f32_e32 v10, v10
  1bf0: v_and_b32_e32 v16, 1, v12
  1bf4: v_mov_b32_e32 v12, 0
  1bf8: v_cmp_eq_u32_e32 vcc_lo, 1, v16
  1bfc: v_mul_legacy_f32_e32 v10, 0x41700000, v10            ; 0x41700000=15f
  1c04: v_cvt_u32_f32_e32 v15, v10
  1c08: v_mov_b32_e32 v10, 0
  1c0c: v_or3_b32 v9, v15, v13, v14
  1c14: image_store v[9:12], v[0:1], s[32:39] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1c1c: v_cmpx_eq_u32_e32 0, v18
  1c20: s_cbranch_execz 7                                    ; -> L_1c40
  1c24: v_mov_b32_e32 v9, 0
  1c28: v_mov_b32_e32 v10, 0
  1c2c: v_mov_b32_e32 v11, 0
  1c30: v_mov_b32_e32 v12, 0
  1c34: s_waitcnt lgkmcnt(0)
  1c38: image_store v[9:12], v[0:1], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1c40:
  1c40: s_andn2_b32 exec_lo, s44, exec_lo
  1c44: s_cbranch_execz 0x10a                                ; -> L_2070
  1c48: s_load_dwordx8 s[0:7], s[84:85], 0x140
  1c50: s_mov_b32 s75, 0
  1c54: s_mov_b32 s74, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  1c5c: s_mov_b32 s73, 0xc00000
  1c64: s_movk_i32 s72, 0x92
  1c68: s_waitcnt lgkmcnt(0)
  1c6c: image_load v[9:12], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1c74: buffer_load_dword v13, v17, s[40:43], 0 idxen offset:8
  1c7c: v_nop
  1c80: s_mov_b32 s1, 0xbccdf082                             ; 0xbccdf082=-0.0251391f
  1c88: s_waitcnt vmcnt(1)
  1c8c: v_mul_legacy_f32_e32 v9, 0x437f0000, v9              ; 0x437f0000=255f
  1c94: v_mul_legacy_f32_e32 v10, 0x437f0000, v10            ; 0x437f0000=255f
  1c9c: v_mul_legacy_f32_e32 v11, 0x437f0000, v11            ; 0x437f0000=255f
  1ca4: s_waitcnt vmcnt(0)
  1ca8: v_cvt_f32_ubyte1_e32 v14, v13
  1cac: v_cvt_f32_ubyte0_e32 v15, v13
  1cb0: v_cvt_u32_f32_e32 v9, v9
  1cb4: v_cvt_u32_f32_e32 v10, v10
  1cb8: v_cvt_f32_ubyte2_e32 v13, v13
  1cbc: v_fma_f32 v27, 0x3c008081, v14, -1.0                 ; 0x3c008081=0.007843138f
  1cc8: v_fma_f32 v15, 0x3c008081, v15, -1.0                 ; 0x3c008081=0.007843138f
  1cd4: v_mul_legacy_f32_e32 v12, v12, v12
  1cd8: v_lshl_or_b32 v9, v10, 8, v9
  1ce0: v_cvt_u32_f32_e32 v10, v11
  1ce4: v_mul_legacy_f32_e32 v18, v27, v27
  1ce8: v_fma_f32 v13, 0x3c008081, v13, -1.0                 ; 0x3c008081=0.007843138f
  1cf4: v_max_f32_e32 v12, 0x3a83126f, v12                   ; 0x3a83126f=0.001f
  1cfc: v_lshl_or_b32 v10, v10, 16, v9
  1d04: v_and_b32_e32 v9, 0xfff, v9
  1d0c: v_fmac_f32_e32 v18, v15, v15
  1d10: v_bfe_u32 v10, v10, 12, 12
  1d18: v_cvt_f32_u32_e32 v9, v9
  1d1c: v_fmac_f32_e32 v18, v13, v13
  1d20: v_cvt_f32_u32_e32 v10, v10
  1d24: v_fma_f32 v9, 0x3a000801, v9, -1.0                   ; 0x3a000801=0.0004884005f
  1d30: v_rsq_f32_e32 v18, v18
  1d34: v_fma_f32 v10, 0x3a000801, v10, -1.0                 ; 0x3a000801=0.0004884005f
  1d40: v_sub_f32_e64 v11, 1.0, |v9|
  1d48: v_cmp_le_f32_e64 s0, 0, v10
  1d50: v_sub_f32_e64 v11, v11, |v10|
  1d58: v_mul_legacy_f32_e32 v30, v13, v18
  1d5c: v_mul_legacy_f32_e32 v14, v18, v27
  1d60: v_mul_legacy_f32_e32 v15, v18, v15
  1d64: v_max_f32_e64 v16, -v11, -v11 clamp
  1d6c: v_cndmask_b32_e64 v19, v16, -v16, s0
  1d74: v_cmp_le_f32_e64 s0, 0, v9
  1d7c: v_add_f32_e32 v10, v19, v10
  1d80: v_cndmask_b32_e64 v16, v16, -v16, s0
  1d88: v_cmp_le_f32_e64 s0, 0, v30
  1d90: v_add_f32_e32 v9, v16, v9
  1d94: v_mul_legacy_f32_e32 v16, v10, v10
  1d98: v_cndmask_b32_e64 v20, -1.0, 1.0, s0
  1da0: s_buffer_load_dword s0, s[56:59], 0x104
  1da8: v_fmac_f32_e32 v16, v9, v9
  1dac: v_fma_f32 v13, v13, v18, v20
  1db4: v_fmac_f32_e32 v16, v11, v11
  1db8: v_rcp_f32_e32 v13, v13
  1dbc: v_rsq_f32_e32 v16, v16
  1dc0: v_mul_legacy_f32_e32 v25, v14, v13
  1dc4: v_mul_legacy_f32_e32 v13, v13, v15
  1dc8: s_waitcnt lgkmcnt(0)
  1dcc: v_fmaak_f32 v12, s0, v12, 0xbe000000                 ; 0xbe000000=-0.125f
  1dd4: v_mul_legacy_f32_e32 v23, v10, v16
  1dd8: v_mul_legacy_f32_e32 v31, v9, v16
  1ddc: v_mul_legacy_f32_e32 v26, v16, v11
  1de0: v_mul_legacy_f32_e32 v16, v20, v15
  1de4: v_mul_legacy_f32_e32 v22, v25, v15
  1de8: v_mul_legacy_f32_e32 v21, v2, v23
  1dec: v_fma_f32 v18, v25, v14, -v20
  1df4: v_max_f32_e32 v12, 0, v12
  1df8: v_fma_f32 v11, v13, v16, -1.0
  1e00: v_mul_legacy_f32_e32 v20, v20, v22
  1e04: v_fmac_f32_e32 v21, v4, v31
  1e08: v_fma_f32 v12, 0x41000000, v12, 1.0                  ; 0x41000000=8f
  1e14: v_fmac_f32_e64 v21, v3, v26 mul:2
  1e1c: v_log_f32_e32 v12, v12
  1e20: v_fma_f32 v9, v21, -v31, v4
  1e28: v_fma_f32 v23, v21, -v23, v2
  1e30: v_mul_legacy_f32_e32 v13, v11, v9
  1e34: v_mul_legacy_f32_e32 v24, v22, v9
  1e38: v_fma_f32 v11, v26, -v21, v3
  1e40: v_mul_legacy_f32_e32 v9, v15, v9
  1e44: v_min_f32_e32 v12, 2.0, v12
  1e48: v_fmac_f32_e32 v13, v20, v23
  1e4c: v_fmac_f32_e32 v24, v18, v23
  1e50: v_fmac_f32_e32 v9, v14, v23
  1e54: v_fmac_f32_e32 v13, v16, v11
  1e58: v_fmac_f32_e32 v24, v14, v11
  1e5c: v_fmac_f32_e32 v9, v30, v11
  1e60: v_max_f32_e64 v16, |v13|, |v24|
  1e68: v_min_f32_e64 v18, |v13|, |v24|
  1e70: v_sub_f32_e64 v11, 1.0, |v9|
  1e78: v_cmp_lt_f32_e64 s0, |v13|, |v24|
  1e80: v_and_b32_e32 v13, 0x80000000, v13                   ; 0x80000000=-0f
  1e88: v_add_f32_e32 v16, 0x1f800000, v16                   ; 0x1f800000=f16(0,0.0073242)
  1e90: v_sqrt_f32_e32 v11, v11
  1e94: v_rcp_f32_e32 v16, v16
  1e98: v_mul_legacy_f32_e32 v16, v18, v16
  1e9c: v_fma_f32 v18, v16, s1, 0x3d2ba368                   ; 0x3d2ba368=0.04190388f
  1ea8: v_fmaak_f32 v15, v18, v16, 0x3db4962e                ; 0x3db4962e=0.08817707f
  1eb0: v_and_b32_e32 v18, 0x80000000, v24                   ; 0x80000000=-0f
  1eb8: v_fmaak_f32 v10, v15, v16, 0xbe7d450e                ; 0xbe7d450e=-0.2473337f
  1ec0: v_floor_f32_e32 v15, v12
  1ec4: v_fmaak_f32 v10, v10, v16, 0x3bc9c25a                ; 0x3bc9c25a=0.006157202f
  1ecc: v_min_f32_e32 v26, 0x40400000, v15                   ; 0x40400000=3f
  1ed4: v_fmaak_f32 v10, v10, v16, 0x3f22dfbe                ; 0x3f22dfbe=0.6362265f
  1edc: v_fma_f32 v14, -v10, v16, 0x3f7fffbc                 ; 0x3f7fffbc=0.9999959f
  1ee8: v_fmaak_f32 v19, v10, v16, 0x36887c4b                ; 0x36887c4b=4.067585e-06f
  1ef0: v_add_f32_e32 v16, 1.0, v26
  1ef4: v_cndmask_b32_e64 v10, v19, v14, s0
  1efc: v_cmp_gt_f32_e64 s0, 0, v9
  1f04: v_min_f32_e32 v23, 0x40400000, v16                   ; 0x40400000=3f
  1f0c: v_fma_f32 v15, v11, -v10, v11
  1f14: v_mul_legacy_f32_e32 v9, v10, v11
  1f18: v_fma_f32 v10, -v10, v11, 1.0
  1f20: v_sub_f32_e32 v11, 1.0, v15
  1f24: v_cndmask_b32_e64 v10, v15, v10, s0
  1f2c: v_cvt_u32_f32_e32 v15, v23
  1f30: v_cndmask_b32_e64 v9, v9, v11, s0
  1f38: v_cvt_u32_f32_e32 v11, v26
  1f3c: v_xor_b32_e32 v10, v10, v13
  1f40: v_lshrrev_b32_e64 v13, v15, 8
  1f48: s_buffer_load_dwordx2 s[0:1], s[60:63], 0x714
  1f50: v_xor_b32_e32 v9, v9, v18
  1f54: v_lshrrev_b32_e64 v11, v11, 8
  1f5c: v_lshrrev_b32_e32 v18, 5, v17
  1f60: v_sub_f32_e32 v15, v10, v9
  1f64: v_add_f32_e32 v9, v9, v10
  1f68: v_cvt_f32_u32_e32 v10, v11
  1f6c: v_cvt_f32_u32_e32 v11, v13
  1f70: v_and_b32_e32 v18, 0x7fffff8, v18
  1f78: v_fma_f32 v13, v15, 0.5, 0.5
  1f80: v_fma_f32 v9, v9, 0.5, 0.5
  1f88: v_lshlrev_b32_e32 v15, 3, v17
  1f8c: v_add_f32_e32 v19, -0.5, v10
  1f90: v_add_f32_e32 v20, -0.5, v11
  1f94: v_mul_legacy_f32_e32 v21, v13, v11
  1f98: v_mul_legacy_f32_e32 v13, v13, v10
  1f9c: v_mul_legacy_f32_e32 v22, v9, v11
  1fa0: v_mul_legacy_f32_e32 v9, v9, v10
  1fa4: v_and_b32_e32 v15, 0x7f8, v15
  1fac: v_rcp_iflag_f32_e32 v16, v10
  1fb0: v_med3_f32 v13, v13, 0.5, v19
  1fb8: v_rcp_iflag_f32_e32 v25, v11
  1fbc: v_med3_f32 v9, v9, 0.5, v19
  1fc4: v_med3_f32 v19, v22, 0.5, v20
  1fcc: v_med3_f32 v20, v21, 0.5, v20
  1fd4: v_cvt_f32_u32_e32 v15, v15
  1fd8: v_cvt_f32_u32_e32 v18, v18
  1fdc: v_mul_legacy_f32_e32 v9, 0x41000000, v9              ; 0x41000000=8f
  1fe4: v_mul_legacy_f32_e32 v13, 0x41000000, v13            ; 0x41000000=8f
  1fec: v_mul_legacy_f32_e32 v20, 0x41000000, v20            ; 0x41000000=8f
  1ff4: v_mul_legacy_f32_e32 v10, 0x41000000, v19            ; 0x41000000=8f
  1ffc: v_fma_f32 v9, v9, v16, v15
  2004: v_fma_f32 v13, v13, v16, v18
  200c: v_fmac_f32_e32 v18, v20, v25
  2010: v_fmac_f32_e32 v15, v10, v25
  2014: v_fract_f32_e32 v16, v12
  2018: s_waitcnt lgkmcnt(0)
  201c: v_mul_legacy_f32_e32 v24, s0, v9
  2020: v_mul_legacy_f32_e32 v25, s1, v13
  2024: v_mul_legacy_f32_e32 v22, s1, v18
  2028: v_mul_legacy_f32_e32 v21, s0, v15
  202c: v_mov_b32_e32 v12, 0
  2030: image_sample_l v[18:20], v[21:23], s[16:23], s[72:75] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2038: image_sample_l v[13:15], v[24:26], s[16:23], s[72:75] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2040: s_waitcnt vmcnt(0)
  2044: v_sub_f32_e32 v23, v19, v14
  2048: v_sub_f32_e32 v22, v20, v15
  204c: v_sub_f32_e32 v19, v18, v13
  2050: v_fma_f32 v10, v23, v16, v14
  2058: v_fma_f32 v11, v22, v16, v15
  2060: v_fma_f32 v9, v19, v16, v13
  2068: image_store v[9:12], v[0:1], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_2070:
  2070: s_mov_b32 exec_lo, s44
  2074: s_waitcnt lgkmcnt(0)
  2078: v_nop
  207c: s_and_saveexec_b32 s24, vcc_lo
  2080: s_cbranch_execz 0xcb                                 ; -> L_23b0
  2084: buffer_load_dword v11, v17, s[40:43], 0 idxen offset:8
  208c: v_mul_legacy_f32_e32 v21, v2, v7
  2090: v_lshrrev_b32_e32 v9, 5, v17
  2094: v_lshlrev_b32_e32 v10, 3, v17
  2098: s_mov_b32 s0, 0xbccdf082                             ; 0xbccdf082=-0.0251391f
  20a0: s_buffer_load_dwordx2 s[4:5], s[60:63], 0x714
  20a8: v_fmac_f32_e32 v21, v4, v8
  20ac: v_and_b32_e32 v9, 0x7fffff8, v9
  20b4: v_and_b32_e32 v10, 0x7f8, v10
  20bc: s_mov_b32 s73, 0xc00000
  20c4: s_mov_b32 s74, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  20cc: v_fmac_f32_e64 v21, v3, v6 mul:2
  20d4: v_cvt_f32_u32_e32 v9, v9
  20d8: v_cvt_f32_u32_e32 v29, v10
  20dc: s_mov_b32 s75, 0
  20e0: s_movk_i32 s72, 0x92
  20e4: v_fmac_f32_e64 v4, -v21, v8
  20ec: v_fmac_f32_e64 v2, -v21, v7
  20f4: v_fmac_f32_e64 v3, -v21, v6
  20fc: s_waitcnt vmcnt(0)
  2100: v_cvt_f32_ubyte1_e32 v12, v11
  2104: v_cvt_f32_ubyte0_e32 v13, v11
  2108: v_cvt_f32_ubyte2_e32 v11, v11
  210c: v_fma_f32 v12, 0x3c008081, v12, -1.0                 ; 0x3c008081=0.007843138f
  2118: v_fma_f32 v13, 0x3c008081, v13, -1.0                 ; 0x3c008081=0.007843138f
  2124: v_fma_f32 v11, 0x3c008081, v11, -1.0                 ; 0x3c008081=0.007843138f
  2130: v_mul_legacy_f32_e32 v14, v12, v12
  2134: v_fmac_f32_e32 v14, v13, v13
  2138: v_fmac_f32_e32 v14, v11, v11
  213c: v_rsq_f32_e32 v14, v14
  2140: v_mul_legacy_f32_e32 v18, v11, v14
  2144: v_mul_legacy_f32_e32 v13, v14, v13
  2148: v_mul_legacy_f32_e32 v25, v14, v12
  214c: v_cmp_le_f32_e32 vcc_lo, 0, v18
  2150: v_cndmask_b32_e64 v16, -1.0, 1.0, vcc_lo
  2158: v_fma_f32 v11, v11, v14, v16
  2160: v_mul_legacy_f32_e32 v17, v16, v13
  2164: v_rcp_f32_e32 v11, v11
  2168: v_mul_legacy_f32_e32 v14, v25, v11
  216c: v_mul_legacy_f32_e32 v11, v11, v13
  2170: v_mul_legacy_f32_e32 v19, v14, v13
  2174: v_fma_f32 v11, v11, v17, -1.0
  217c: v_fma_f32 v23, v14, v25, -v16
  2184: v_mul_legacy_f32_e32 v8, v19, v4
  2188: v_mul_legacy_f32_e32 v11, v11, v4
  218c: v_mul_legacy_f32_e32 v20, v16, v19
  2190: v_mul_legacy_f32_e32 v4, v13, v4
  2194: v_fmac_f32_e32 v8, v23, v2
  2198: v_fmac_f32_e32 v11, v20, v2
  219c: v_fmac_f32_e32 v4, v25, v2
  21a0: v_fmac_f32_e32 v8, v25, v3
  21a4: v_fmac_f32_e32 v11, v17, v3
  21a8: v_fmac_f32_e32 v4, v18, v3
  21ac: v_max_f32_e64 v2, |v11|, |v8|
  21b4: v_min_f32_e64 v3, |v11|, |v8|
  21bc: v_sub_f32_e64 v6, 1.0, |v4|
  21c4: v_cmp_gt_f32_e32 vcc_lo, 0, v4
  21c8: v_add_f32_e32 v2, 0x1f800000, v2                     ; 0x1f800000=f16(0,0.0073242)
  21d0: v_sqrt_f32_e32 v15, v6
  21d4: v_rcp_f32_e32 v2, v2
  21d8: v_mul_legacy_f32_e32 v2, v3, v2
  21dc: v_fma_f32 v3, v2, s0, 0x3d2ba368                     ; 0x3d2ba368=0.04190388f
  21e8: v_cmp_lt_f32_e64 s0, |v11|, |v8|
  21f0: v_fmaak_f32 v3, v3, v2, 0x3db4962e                   ; 0x3db4962e=0.08817707f
  21f8: v_fmaak_f32 v3, v3, v2, 0xbe7d450e                   ; 0xbe7d450e=-0.2473337f
  2200: v_fmaak_f32 v3, v3, v2, 0x3bc9c25a                   ; 0x3bc9c25a=0.006157202f
  2208: v_fmaak_f32 v3, v3, v2, 0x3f22dfbe                   ; 0x3f22dfbe=0.6362265f
  2210: v_fmaak_f32 v4, v3, v2, 0x36887c4b                   ; 0x36887c4b=4.067585e-06f
  2218: v_fma_f32 v2, -v3, v2, 0x3f7fffbc                    ; 0x3f7fffbc=0.9999959f
  2224: v_and_b32_e32 v3, 0x80000000, v11                    ; 0x80000000=-0f
  222c: v_cndmask_b32_e64 v2, v4, v2, s0
  2234: s_buffer_load_dword s0, s[56:59], 0x104
  223c: v_and_b32_e32 v4, 0x80000000, v8                     ; 0x80000000=-0f
  2244: v_fma_f32 v7, v15, -v2, v15
  224c: v_mul_legacy_f32_e32 v8, v2, v15
  2250: v_fma_f32 v2, -v2, v15, 1.0
  2258: v_sub_f32_e32 v11, 1.0, v7
  225c: v_cndmask_b32_e32 v2, v7, v2, vcc_lo
  2260: v_xor_b32_e32 v2, v2, v3
  2264: v_cndmask_b32_e32 v3, v8, v11, vcc_lo
  2268: s_waitcnt lgkmcnt(0)
  226c: v_fmaak_f32 v5, s0, v5, 0xbe000000                   ; 0xbe000000=-0.125f
  2274: v_xor_b32_e32 v3, v3, v4
  2278: v_add_f32_e32 v4, v3, v2
  227c: v_sub_f32_e32 v2, v2, v3
  2280: v_max_f32_e32 v3, 0, v5
  2284: v_fma_f32 v17, v4, 0.5, 0.5
  228c: v_fma_f32 v5, v2, 0.5, 0.5
  2294: v_fma_f32 v2, 0x41000000, v3, 1.0                    ; 0x41000000=8f
  22a0: v_log_f32_e32 v2, v2
  22a4: v_min_f32_e32 v2, 2.0, v2
  22a8: v_floor_f32_e32 v3, v2
  22ac: v_fract_f32_e32 v8, v2
  22b0: v_min_f32_e32 v13, 0x40400000, v3                    ; 0x40400000=3f
  22b8: v_cvt_u32_f32_e32 v2, v13
  22bc: v_add_f32_e32 v4, 1.0, v13
  22c0: v_lshrrev_b32_e64 v2, v2, 8
  22c8: v_min_f32_e32 v14, 0x40400000, v4                    ; 0x40400000=3f
  22d0: v_cvt_f32_u32_e32 v2, v2
  22d4: v_mul_legacy_f32_e32 v3, v5, v2
  22d8: v_add_f32_e32 v12, -0.5, v2
  22dc: v_mul_legacy_f32_e32 v11, v17, v2
  22e0: v_rcp_iflag_f32_e32 v2, v2
  22e4: v_med3_f32 v4, v3, 0.5, v12
  22ec: v_med3_f32 v11, v11, 0.5, v12
  22f4: v_mul_legacy_f32_e32 v4, 0x41000000, v4              ; 0x41000000=8f
  22fc: v_mul_legacy_f32_e32 v11, 0x41000000, v11            ; 0x41000000=8f
  2304: v_fma_f32 v11, v11, v2, v29
  230c: v_fma_f32 v2, v4, v2, v9
  2314: v_mul_legacy_f32_e32 v11, s4, v11
  2318: v_mul_legacy_f32_e32 v12, s5, v2
  231c: image_sample_l v[2:4], v[11:13], s[16:23], s[72:75] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2324: v_cvt_u32_f32_e32 v11, v14
  2328: v_lshrrev_b32_e64 v11, v11, 8
  2330: v_cvt_f32_u32_e32 v11, v11
  2334: v_mul_legacy_f32_e32 v6, v17, v11
  2338: v_add_f32_e32 v12, -0.5, v11
  233c: v_mul_legacy_f32_e32 v5, v5, v11
  2340: v_rcp_iflag_f32_e32 v11, v11
  2344: v_med3_f32 v6, v6, 0.5, v12
  234c: v_med3_f32 v5, v5, 0.5, v12
  2354: v_mul_legacy_f32_e32 v6, 0x41000000, v6              ; 0x41000000=8f
  235c: v_fmac_f32_e32 v29, v6, v11
  2360: v_mul_legacy_f32_e32 v6, 0x41000000, v5              ; 0x41000000=8f
  2368: v_mul_legacy_f32_e32 v12, s4, v29
  236c: v_fmac_f32_e32 v9, v6, v11
  2370: v_mul_legacy_f32_e32 v13, s5, v9
  2374: s_load_dwordx8 s[0:7], s[84:85], 0x1a0
  237c: image_sample_l v[5:7], v[12:14], s[16:23], s[72:75] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2384: s_waitcnt vmcnt(0)
  2388: v_sub_f32_e32 v6, v6, v3
  238c: v_sub_f32_e32 v9, v5, v2
  2390: v_mov_b32_e32 v5, 0
  2394: v_fmac_f32_e32 v3, v6, v8
  2398: v_sub_f32_e32 v6, v7, v4
  239c: v_fmac_f32_e32 v2, v9, v8
  23a0: v_fmac_f32_e32 v4, v6, v8
  23a4: s_waitcnt lgkmcnt(0)
  23a8: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_23b0:
  23b0: s_mov_b32 exec_lo, s24
L_23b4:
  23b4: s_andn2_b32 exec_lo, s87, exec_lo
  23b8: s_cbranch_execz 21                                   ; -> L_2410
  23bc: s_buffer_load_dword s0, s[56:59], 44
  23c4: s_waitcnt lgkmcnt(0)
  23c8: s_cmp_eq_u32 s0, 0
  23cc: s_cbranch_scc1 7                                     ; -> L_23ec
  23d0: v_mov_b32_e32 v2, 0
  23d4: v_mov_b32_e32 v3, 0
  23d8: v_mov_b32_e32 v4, 0
  23dc: v_mov_b32_e32 v5, 0
  23e0: image_store v[2:5], v[0:1], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  23e8: s_endpgm
L_23ec:
  23ec: s_load_dwordx8 s[0:7], s[84:85], 0x1c0
  23f4: v_mov_b32_e32 v2, 0
  23f8: v_mov_b32_e32 v3, 0
  23fc: v_mov_b32_e32 v4, 0
  2400: v_mov_b32_e32 v5, 0
  2404: s_waitcnt lgkmcnt(0)
  2408: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_2410:
  2410: s_endpgm
