; ============================================================================
; SHADER: smh_modify:CS_CalculateFireVolumes_a6f00f51_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xe84 (3356B, header) | INSNS: 648 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (14 entries):
;   sampler root=immediate_sampler slot= 7 sgpr=s0  tbl_off=0x000 (  0) reg=  5 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=103 stride=72 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x028 ( 40) reg=102 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x040 ( 64) reg= 74 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x050 ( 80) reg= 73 stride=60 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x068 (104) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x088 (136) reg=100 stride=136 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x090 (144) reg= 72 stride=176 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 20 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c8 (200) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d0 (208) reg=104 stride=92 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x110 (272) reg=  1 stride=1 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=  8 stride=128 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=228 tbl_off=0x038
;   slot= 0 type=table          sgpr=s4..s4 base_reg=226 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=103 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=221 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=102 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=227 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=8 tbl_off=0x000
;   slot= 2 type=constants      sgpr=s6..s9 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s10..s10 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s6, s5
  0018: s_mov_b32 s5, 0
  001c: s_mul_i32 s58, s8, 0xb0
  0024: s_load_dwordx4 s[28:31], s[4:5], 0x240
  002c: v_lshl_add_u32 v0, s11, 6, v0
  0034: s_waitcnt lgkmcnt(0)
  0038: s_buffer_load_dword s7, s[28:31], s58
  0040: s_waitcnt lgkmcnt(0)
  0044: s_cmp_lt_i32 s7, 0
  0048: s_cbranch_scc1 10                                    ; -> L_0074
  004c: s_load_dwordx4 s[0:3], s[4:5], 0x320
  0054: s_mul_i32 s7, s7, 48
  0058: s_add_i32 s7, s7, 20
  005c: s_waitcnt lgkmcnt(0)
  0060: s_buffer_load_dword s0, s[0:3], s7
  0068: s_waitcnt lgkmcnt(0)
  006c: s_lshr_b32 s59, s0, 16
  0070: s_branch 1                                           ; -> L_0078
L_0074:
  0074: s_mov_b32 s59, -1
L_0078:
  0078: s_mov_b32 s7, 0
  007c: s_mov_b32 s11, 0
  0080: v_cmpx_gt_u32_e32 0x200, v0
  0088: s_cbranch_execz 0x323                                ; -> L_0d18
  008c: s_load_dwordx4 s[40:43], s[4:5], 0x140
  0094: s_load_dwordx4 s[12:15], s[4:5], 0x1a0
  009c: s_load_dwordx4 s[0:3], s[4:5], 0x220
  00a4: s_load_dwordx4 s[32:35], s[4:5], 0x2c0
  00ac: s_load_dwordx4 s[36:39], s[4:5], 0xa0
  00b4: s_load_dwordx4 s[44:47], s[4:5], 0x100
  00bc: v_mov_b32_e32 v1, s59
  00c0: s_mov_b32 s8, 0x3eaaaaab                             ; 0x3eaaaaab=0.3333333f
  00c8: s_add_i32 s16, s58, 0xa0
  00d0: v_max3_f32 v2, 0x3eaaaaab, s8, s8                    ; 0x3eaaaaab=0.3333333f
  00dc: s_buffer_load_dword s16, s[28:31], s16
  00e4: v_and_b32_e32 v3, 7, v0
  00e8: s_add_i32 s8, s58, 0xa4
  00f0: s_add_i32 s9, s58, 0xa8
  00f8: v_add_f32_e32 v2, 0xbf088889, v2                     ; 0xbf088889=-0.5333334f
  0100: s_buffer_load_dword s25, s[28:31], s8
  0108: v_cvt_f32_ubyte0_e32 v3, v3
  010c: s_buffer_load_dword s26, s[28:31], s9
  0114: v_bfe_u32 v4, v0, 3, 3
  011c: v_mul_legacy_f32_e64 v2, 0xc0a00000, v2 clamp        ; 0xc0a00000=-5f
  0128: v_lshrrev_b32_e32 v5, 6, v0
  012c: s_waitcnt lgkmcnt(0)
  0130: s_buffer_load_dword s17, s[12:15], 0x5f0
  0138: buffer_load_dword v8, off, s[0:3], 0 offset:116
  0140: s_buffer_load_dword s48, s[12:15], 0x608
  0148: s_buffer_load_dwordx2 s[56:57], s[0:3], 12
  0150: buffer_load_dword v9, v1, s[44:47], 0 idxen
  0158: v_mul_legacy_f32_e32 v1, v2, v2
  015c: v_mul_legacy_f32_e32 v3, 0x3e124925, v3              ; 0x3e124925=0.1428571f
  0164: s_buffer_load_dwordx2 s[8:9], s[0:3], 24
  016c: v_cvt_f32_ubyte0_e32 v4, v4
  0170: v_add_f32_e32 v6, v2, v2
  0174: v_mul_legacy_f32_e32 v1, 0x40400000, v1              ; 0x40400000=3f
  017c: v_cvt_f32_u32_e32 v5, v5
  0180: s_load_dwordx4 s[20:23], s[4:5], 0x340
  0188: v_mul_legacy_f32_e32 v4, 0x3e124925, v4              ; 0x3e124925=0.1428571f
  0190: v_fma_mix_f32 v10, s25, 1.0, -s25 op_sel:[1,0,0] op_sel_hi:[1,0,1]
  0198: v_rsq_f32_e32 v7, v1
  019c: v_fma_mix_f32 v1, s16, 1.0, -s16 op_sel:[1,0,0] op_sel_hi:[1,0,1]
  01a4: v_mul_legacy_f32_e32 v5, 0x3e124925, v5              ; 0x3e124925=0.1428571f
  01ac: v_fma_mix_f32 v11, s26, 1.0, -s26 op_sel:[1,0,0] op_sel_hi:[1,0,1]
  01b4: s_mov_b32 s24, 0
  01b8: s_waitcnt lgkmcnt(0)
  01bc: s_add_i32 s17, s17, 47
  01c0: v_fma_mix_f32 v1, v3, v1, s16 op_sel_hi:[0,0,1]
  01c8: s_and_b32 s0, s17, 63
  01cc: s_lshl_b32 s1, s56, 5
  01d0: v_cvt_f32_ubyte0_e32 v3, s0
  01d4: s_load_dwordx8 s[12:19], s[10:11], s1
  01dc: v_mul_legacy_f32_e32 v15, v7, v2
  01e0: v_mul_legacy_f32_e32 v6, v7, v6
  01e4: v_fma_mix_f32 v2, v4, v10, s25 op_sel_hi:[0,0,1]
  01ec: v_mul_legacy_f32_e32 v7, 0x3ed0b764, v3              ; 0x3ed0b764=0.4076492f
  01f4: s_bfe_u32 s1, s8, 0x50008
  01fc: s_and_b32 s56, s8, 31
  0200: s_lshl_b32 s1, 1, s1
  0204: s_lshl_b32 s0, 1, s56
  0208: v_fract_f32_e32 v4, v7
  020c: v_cvt_f32_u32_e32 v7, s1
  0210: v_fma_mix_f32 v3, v5, v11, s26 op_sel_hi:[0,0,1]
  0218: v_cvt_f32_u32_e32 v5, s0
  021c: v_cvt_f32_ubyte2_e32 v11, s8
  0220: v_mul_legacy_f32_e32 v4, 0x4253ee82, v4              ; 0x4253ee82=52.98292f
  0228: v_rcp_iflag_f32_e32 v7, v7
  022c: v_cvt_f32_ubyte3_e32 v13, s8
  0230: v_rcp_iflag_f32_e32 v5, v5
  0234: v_mul_legacy_f32_e64 v22, s48, 0.15915494
  023c: v_fract_f32_e32 v4, v4
  0240: s_waitcnt lgkmcnt(0)
  0244: s_lshr_b32 s1, s13, 30
  0248: s_lshl_b32 s2, s14, 2
  024c: s_bfe_u32 s0, s14, 0x10000e
  0254: s_or_b32 s1, s1, s2
  0258: s_add_i32 s0, s0, 1
  025c: s_and_b32 s1, s1, 0xffff
  0264: s_bfe_u32 s2, s15, 0x4000c
  026c: s_add_i32 s1, s1, 1
  0270: v_cmp_gt_f32_e32 vcc, v15, v4
  0274: s_lshr_b32 s3, s1, s2
  0278: s_lshr_b32 s2, s0, s2
  027c: v_cmp_gt_f32_e64 s[0:1], v6, v4
  0284: v_cvt_f32_u32_e32 v6, s3
  0288: v_cndmask_b32_e32 v4, v1, v2, vcc
  028c: v_cvt_f32_u32_e32 v10, s2
  0290: v_readfirstlane_b32 s62, v5
  0294: s_or_b64 vcc, vcc, s[0:1]
  0298: v_rcp_iflag_f32_e32 v12, v6
  029c: v_cndmask_b32_e32 v5, v2, v3, vcc
  02a0: v_rcp_iflag_f32_e32 v14, v10
  02a4: s_bfm_b32 s60, s56, 0
  02a8: v_readfirstlane_b32 s63, v7
  02ac: s_mov_b32 s25, 0xc00000
  02b4: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  02bc: s_mov_b32 s27, 0
  02c0: v_mov_b32_e32 v10, 0
  02c4: v_fma_f32 v11, 0x3b808081, v11, -v12                 ; 0x3b808081=0.003921569f
  02d0: v_mul_legacy_f32_e32 v6, 0.5, v12
  02d4: v_fma_f32 v12, 0x3b808081, v13, -v14                 ; 0x3b808081=0.003921569f
  02e0: v_mul_legacy_f32_e32 v7, 0.5, v14
  02e4: v_readfirstlane_b32 s64, v11
  02e8: v_readfirstlane_b32 s65, v12
  02ec: s_waitcnt vmcnt(1)
  02f0: v_readfirstlane_b32 s61, v8
  02f4: s_waitcnt vmcnt(0)
  02f8: v_readfirstlane_b32 s48, v9
  02fc: s_mul_i32 s49, s61, 92
  0304: s_add_i32 s0, s49, 4
  0308: v_mov_b32_e32 v13, s48
  030c: s_buffer_load_dwordx4 s[0:3], s[20:23], s0
  0314: s_waitcnt lgkmcnt(0)
  0318: v_mul_legacy_f32_e32 v8, s1, v4
  031c: v_mul_legacy_f32_e32 v9, s2, v5
  0320: s_and_b32 s3, s60, s0
  0324: s_lshr_b32 s0, s0, s56
  0328: v_cvt_f32_u32_e32 v11, s3
  032c: v_cvt_f32_u32_e32 v12, s0
  0330: v_floor_f32_e32 v15, v8
  0334: v_floor_f32_e32 v19, v9
  0338: s_add_i32 s0, s49, 20
  033c: v_fma_f32 v11, v11, s62, v6
  0344: v_fma_f32 v12, v12, s63, v7
  034c: v_fma_f32 v8, v4, s1, -v15
  0354: v_fma_f32 v9, v5, s2, -v19
  035c: v_fmac_f32_e32 v11, s64, v8
  0360: v_fmac_f32_e32 v12, s65, v9
  0364: buffer_load_dword v8, v13, s[40:43], 0 idxen offset:28
  036c: image_sample_lz v9, v[11:12], s[12:19], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0374: buffer_load_dword v11, v13, s[40:43], 0 idxen offset:32
  037c: v_nop
  0380: s_buffer_load_dword s26, s[20:23], s0
  0388: s_add_i32 s0, s49, 44
  038c: s_buffer_load_dword s8, s[20:23], s0
  0394: s_add_i32 s0, s49, 60
  0398: s_addk_i32 s49, 72
  039c: s_buffer_load_dwordx4 s[0:3], s[20:23], s0
  03a4: s_buffer_load_dwordx2 s[24:25], s[20:23], s49
  03ac: s_waitcnt lgkmcnt(0)
  03b0: v_readfirstlane_b32 s3, v10
  03b4: s_cmp_eq_u32 s3, 0
  03b8: s_cselect_b64 s[20:21], exec, 0
  03bc: s_and_b64 s[20:21], s[20:21], exec
  03c0: s_xor_b64 s[20:21], s[20:21], exec
  03c4: s_bcnt1_i32_b64 s20, s[20:21]
  03c8: s_waitcnt vmcnt(2)
  03cc: v_mul_legacy_f32_e32 v12, s26, v8
  03d0: s_waitcnt vmcnt(1)
  03d4: v_mul_legacy_f32_e32 v9, v12, v9
  03d8: s_cbranch_scc1 0x6f                                  ; -> L_0598
  03dc: s_cmp_lt_i32 s3, 0
  03e0: s_cbranch_scc1 8                                     ; -> L_0404
  03e4: s_mul_i32 s20, s48, 60
  03e8: s_add_i32 s20, s20, 4
  03ec: s_buffer_load_dword s20, s[40:43], s20
  03f4: s_waitcnt lgkmcnt(0)
  03f8: s_cmp_gt_i32 s20, -1
  03fc: s_cselect_b32 s20, -1, 0
  0400: v_mov_b32_e32 v10, s20
L_0404:
  0404: v_cmp_eq_u32_e32 vcc, -1, v10
  0408: s_mov_b32 s52, -1
  040c: s_andn2_b64 vcc, exec, vcc
  0410: s_cbranch_vccnz 9                                    ; -> L_0438
  0414: s_mul_i32 s20, s48, 60
  0418: s_lshl_b32 s3, s3, 2
  041c: s_add_i32 s20, s20, 4
  0420: s_buffer_load_dword s20, s[40:43], s20
  0428: s_waitcnt lgkmcnt(0)
  042c: s_add_i32 s20, s20, s3
  0430: s_buffer_load_dword s52, s[32:35], s20
L_0438:
  0438: v_mov_b32_e32 v10, 0
  043c: s_mov_b32 s3, 0xffff
  0444: s_waitcnt lgkmcnt(0)
  0448: s_and_b32 s20, s52, s3
  044c: v_mov_b32_e32 v12, v10
  0450: v_mov_b32_e32 v13, v10
  0454: s_cmp_eq_u32 s20, s3
  0458: s_cbranch_scc1 0xaf                                  ; -> L_0718
  045c: s_mul_i32 s48, s48, 60
  0460: v_mov_b32_e32 v10, 0
  0464: s_buffer_load_dwordx2 s[26:27], s[40:43], s48
  046c: s_mov_b32 s50, 0x42c80000                            ; 0x42c80000=100f
  0474: v_mov_b32_e32 v13, v10
  0478: v_mov_b32_e32 v12, v10
  047c: s_nop 0
L_0480:
  0480: s_waitcnt lgkmcnt(0)
  0484: s_add_i32 s51, s26, s20
  0488: s_mul_i32 s51, s51, 48
  048c: s_buffer_load_dwordx4 s[20:23], s[36:39], s51
  0494: s_add_i32 s48, s51, 16
  0498: s_add_i32 s51, s51, 28
  049c: s_buffer_load_dwordx2 s[48:49], s[36:39], s48
  04a4: s_waitcnt lgkmcnt(0)
  04a8: v_cvt_f32_f16_e32 v14, s23
  04ac: v_fma_mix_f32 v15, v1, 1.0, -s20 op_sel_hi:[0,0,1]
  04b4: s_lshr_b32 s23, s23, 16
  04b8: v_fma_mix_f32 v16, v2, 1.0, -s20 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  04c0: v_cvt_f32_f16_e32 v23, s23
  04c4: v_cvt_f32_f16_e32 v19, s48
  04c8: v_readfirstlane_b32 s23, v14
  04cc: v_cmp_gt_f32_e32 vcc, 0, v15
  04d0: s_lshr_b32 s20, s48, 16
  04d4: v_cvt_f32_f16_e32 v20, s20
  04d8: s_lshr_b32 s20, s49, 16
  04dc: v_cndmask_b32_e32 v14, s23, v23, vcc
  04e0: v_cvt_f32_f16_e32 v21, s20
  04e4: v_cvt_f32_f16_e32 v18, s49
  04e8: v_fma_mix_f32 v17, v3, 1.0, -s21 op_sel_hi:[0,0,1]
  04f0: v_readfirstlane_b32 s20, v19
  04f4: v_cmp_gt_f32_e32 vcc, 0, v16
  04f8: v_mul_legacy_f32_e32 v14, v14, v15
  04fc: v_readfirstlane_b32 s23, v18
  0500: v_cndmask_b32_e32 v19, s20, v20, vcc
  0504: v_cmp_gt_f32_e32 vcc, 0, v17
  0508: v_mul_legacy_f32_e32 v14, v14, v14
  050c: s_buffer_load_dword s20, s[36:39], s51
  0514: v_mul_legacy_f32_e32 v16, v19, v16
  0518: v_cndmask_b32_e32 v15, s23, v21, vcc
  051c: s_bfe_u32 s23, s52, 0x100010
  0524: s_lshl_b32 s23, s23, 2
  0528: v_fmac_f32_e32 v14, v16, v16
  052c: v_mul_legacy_f32_e32 v15, v15, v17
  0530: v_fma_mix_f32 v16, v9, 1.0, -s21 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0538: s_add_i32 s21, s27, s23
  053c: s_buffer_load_dword s52, s[32:35], s21
  0544: v_fmac_f32_e32 v14, v15, v15
  0548: v_fma_mix_f32 v15, s22, s50, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0550: v_sqrt_f32_e32 v14, v14
  0554: s_waitcnt lgkmcnt(0)
  0558: v_cvt_f32_ubyte2_e32 v17, s20
  055c: v_add_f32_e32 v14, v16, v14
  0560: v_mul_legacy_f32_e32 v16, 0x3b808081, v17            ; 0x3b808081=0.003921569f
  0568: s_and_b32 s20, s52, s3
  056c: v_mul_legacy_f32_e32 v19, v15, v14
  0570: s_cmp_eq_u32 s20, s3
  0574: v_cmp_lt_f32_e32 vcc, 0, v19
  0578: v_max_f32_e32 v10, v19, v10
  057c: v_max_f32_e32 v13, v19, v13
  0580: v_cndmask_b32_e64 v15, 0, 1.0, vcc
  0588: v_mul_legacy_f32_e32 v15, v16, v15
  058c: v_max_f32_e32 v12, v12, v15
  0590: s_cbranch_scc0 -69                                   ; -> L_0480
  0594: s_branch 96                                          ; -> L_0718
L_0598:
  0598: s_mul_i32 s20, s48, 60
  059c: s_mov_b32 s52, -1
  05a0: s_add_i32 s3, s20, 4
  05a4: s_buffer_load_dword s78, s[40:43], s3
  05ac: s_waitcnt lgkmcnt(0)
  05b0: s_cmp_lt_i32 s78, 0
  05b4: s_cbranch_scc1 2                                     ; -> L_05c0
  05b8: s_buffer_load_dword s52, s[32:35], s78
L_05c0:
  05c0: v_mov_b32_e32 v10, 0
  05c4: s_mov_b32 s48, 0xffff
  05cc: s_waitcnt lgkmcnt(0)
  05d0: s_and_b32 s21, s52, s48
  05d4: v_mov_b32_e32 v12, v10
  05d8: v_mov_b32_e32 v13, v10
  05dc: s_cmp_eq_u32 s21, s48
  05e0: s_cbranch_scc1 77                                    ; -> L_0718
  05e4: s_buffer_load_dword s49, s[40:43], s20
  05ec: v_mov_b32_e32 v10, 0
  05f0: s_mov_b32 s50, 0x42c80000                            ; 0x42c80000=100f
  05f8: v_mov_b32_e32 v13, v10
  05fc: v_mov_b32_e32 v12, v10
L_0600:
  0600: s_waitcnt lgkmcnt(0)
  0604: s_add_i32 s51, s49, s21
  0608: s_mul_i32 s51, s51, 48
  060c: s_buffer_load_dwordx4 s[20:23], s[36:39], s51
  0614: s_add_i32 s26, s51, 16
  0618: s_add_i32 s51, s51, 28
  061c: s_buffer_load_dwordx2 s[26:27], s[36:39], s26
  0624: s_waitcnt lgkmcnt(0)
  0628: v_cvt_f32_f16_e32 v14, s23
  062c: v_fma_mix_f32 v15, v1, 1.0, -s20 op_sel_hi:[0,0,1]
  0634: s_lshr_b32 s23, s23, 16
  0638: v_fma_mix_f32 v16, v2, 1.0, -s20 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0640: v_cvt_f32_f16_e32 v23, s23
  0644: v_cvt_f32_f16_e32 v19, s26
  0648: v_readfirstlane_b32 s23, v14
  064c: v_cmp_gt_f32_e32 vcc, 0, v15
  0650: s_lshr_b32 s20, s26, 16
  0654: v_cvt_f32_f16_e32 v20, s20
  0658: s_lshr_b32 s20, s27, 16
  065c: v_cndmask_b32_e32 v14, s23, v23, vcc
  0660: v_cvt_f32_f16_e32 v21, s20
  0664: v_cvt_f32_f16_e32 v18, s27
  0668: v_fma_mix_f32 v17, v3, 1.0, -s21 op_sel_hi:[0,0,1]
  0670: v_readfirstlane_b32 s20, v19
  0674: v_cmp_gt_f32_e32 vcc, 0, v16
  0678: v_mul_legacy_f32_e32 v14, v14, v15
  067c: v_readfirstlane_b32 s23, v18
  0680: v_cndmask_b32_e32 v19, s20, v20, vcc
  0684: v_cmp_gt_f32_e32 vcc, 0, v17
  0688: v_mul_legacy_f32_e32 v14, v14, v14
  068c: s_buffer_load_dword s20, s[36:39], s51
  0694: v_fma_mix_f32 v18, s22, s50, 0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  069c: v_mul_legacy_f32_e32 v16, v19, v16
  06a0: v_cndmask_b32_e32 v15, s23, v21, vcc
  06a4: s_bfe_u32 s23, s52, 0x100010
  06ac: s_lshl_b32 s23, s23, 2
  06b0: v_fmac_f32_e32 v14, v16, v16
  06b4: v_mul_legacy_f32_e32 v15, v15, v17
  06b8: v_fma_mix_f32 v16, v9, 1.0, -s21 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  06c0: s_add_i32 s21, s78, s23
  06c4: s_buffer_load_dword s52, s[32:35], s21
  06cc: v_fmac_f32_e32 v14, v15, v15
  06d0: v_sqrt_f32_e32 v14, v14
  06d4: s_waitcnt lgkmcnt(0)
  06d8: v_cvt_f32_ubyte2_e32 v17, s20
  06dc: v_add_f32_e32 v15, v16, v14
  06e0: v_mul_legacy_f32_e32 v16, 0x3b808081, v17            ; 0x3b808081=0.003921569f
  06e8: s_and_b32 s21, s52, s48
  06ec: v_mul_legacy_f32_e32 v19, v18, v15
  06f0: s_cmp_eq_u32 s21, s48
  06f4: v_cmp_lt_f32_e32 vcc, 0, v19
  06f8: v_max_f32_e32 v10, v19, v10
  06fc: v_max_f32_e32 v13, v19, v13
  0700: v_cndmask_b32_e64 v15, 0, 1.0, vcc
  0708: v_mul_legacy_f32_e32 v15, v16, v15
  070c: v_max_f32_e32 v12, v12, v15
  0710: s_cbranch_scc0 -69                                   ; -> L_0600
  0714: s_nop 0
L_0718:
  0718: v_mul_legacy_f32_e32 v14, s1, v22
  071c: v_mul_legacy_f32_e32 v15, s2, v22
  0720: s_lshl_b32 s1, s57, 5
  0724: s_load_dwordx4 s[52:55], s[6:7], null
  072c: s_load_dwordx4 s[48:51], s[4:5], 64
  0734: v_fract_f32_e32 v14, v14
  0738: v_fract_f32_e32 v15, v15
  073c: v_max_f32_e64 v13, v13, v13 clamp
  0744: s_waitcnt vmcnt(0)
  0748: v_mul_legacy_f32_e32 v9, v11, v11
  074c: v_max_f32_e64 v10, v10, v10 clamp
  0754: v_fmac_f32_e32 v14, s24, v4
  0758: v_fmac_f32_e32 v15, s25, v5
  075c: s_load_dwordx8 s[20:27], s[10:11], s1
  0764: s_mov_b32 s10, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  076c: s_mov_b32 s11, 0
  0770: v_fract_f32_e32 v14, v14
  0774: v_fract_f32_e32 v15, v15
  0778: v_fma_f32 v11, v13, v11, -0.5
  0780: v_mul_legacy_f32_e64 v13, 0x2d2febff, s0             ; 0x2d2febff=f16(-4094,0.080994)
  078c: v_mul_legacy_f32_e32 v10, v9, v10
  0790: v_fma_f32 v11, |v11|, -2.0, 1.0
  0798: v_cmp_lt_f32_e32 vcc, 0, v11
  079c: s_waitcnt lgkmcnt(0)
  07a0: s_lshr_b32 s1, s21, 30
  07a4: s_lshl_b32 s2, s22, 2
  07a8: s_bfe_u32 s6, s23, 0x4000c
  07b0: s_or_b32 s1, s1, s2
  07b4: s_bfe_u32 s2, s22, 0x10000e
  07bc: s_and_b32 s1, s1, 0xffff
  07c4: s_add_i32 s2, s2, 1
  07c8: s_add_i32 s1, s1, 1
  07cc: s_lshr_b32 s2, s2, s6
  07d0: s_lshr_b32 s3, s1, s6
  07d4: s_and_b32 s1, s9, 31
  07d8: v_cvt_f32_u32_e32 v19, s2
  07dc: s_lshl_b32 s6, 1, s1
  07e0: v_cvt_f32_u32_e32 v18, s3
  07e4: v_cvt_f32_u32_e32 v16, s6
  07e8: s_bfe_u32 s6, s9, 0x50008
  07f0: v_rcp_iflag_f32_e32 v19, v19
  07f4: s_lshl_b32 s6, 1, s6
  07f8: v_rcp_iflag_f32_e32 v18, v18
  07fc: v_cvt_f32_u32_e32 v17, s6
  0800: v_rcp_iflag_f32_e32 v16, v16
  0804: s_lshr_b32 s2, s8, s1
  0808: s_bfm_b32 s1, s1, 0
  080c: v_cvt_f32_u32_e32 v23, s2
  0810: v_rcp_iflag_f32_e32 v17, v17
  0814: s_and_b32 s1, s1, s8
  0818: v_mul_legacy_f32_e32 v21, 0.5, v19
  081c: v_cvt_f32_u32_e32 v22, s1
  0820: v_mul_legacy_f32_e32 v20, 0.5, v18
  0824: s_mov_b32 s8, 0
  0828: s_buffer_load_dword s1, s[52:55], 12
  0830: s_mul_i32 s6, s61, 72
  0838: v_fmac_f32_e32 v20, v16, v22
  083c: v_fmac_f32_e32 v21, v17, v23
  0840: v_cvt_f32_ubyte2_e32 v16, s9
  0844: v_cvt_f32_ubyte3_e32 v17, s9
  0848: s_mov_b32 s9, 0xc00000
  0850: s_or_b32 s78, s6, 4
  0854: s_add_i32 s6, s6, 20
  0858: v_fma_f32 v23, 0x3b808081, v16, -v18                 ; 0x3b808081=0.003921569f
  0864: v_fma_f32 v18, 0x3b808081, v17, -v19                 ; 0x3b808081=0.003921569f
  0870: v_fmac_f32_e32 v20, v23, v14
  0874: v_fmac_f32_e32 v21, v18, v15
  0878: image_sample_lz v14, v[20:21], s[20:27], s[8:11] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0880: s_waitcnt vmcnt(0)
  0884: v_mul_legacy_f32_e32 v13, v13, v14
  0888: v_mul_legacy_f32_e32 v11, v13, v11
  088c: s_waitcnt lgkmcnt(0)
  0890: v_fma_f32 v11, v11, s1, 1.0
  0898: s_buffer_load_dwordx4 s[0:3], s[48:51], s78
  08a0: s_waitcnt lgkmcnt(0)
  08a4: s_buffer_load_dword s3, s[48:51], s6
  08ac: v_cndmask_b32_e32 v11, 0, v11, vcc
  08b0: v_mul_legacy_f32_e64 v11, v11, v12 clamp
  08b8: s_lshr_b32 s6, s0, s56
  08bc: s_and_b32 s0, s60, s0
  08c0: v_mul_legacy_f32_e32 v12, s1, v4
  08c4: v_cvt_f32_u32_e32 v19, s0
  08c8: v_mul_legacy_f32_e32 v13, s2, v5
  08cc: v_cvt_f32_u32_e32 v14, s6
  08d0: v_floor_f32_e32 v15, v12
  08d4: v_fmac_f32_e32 v6, s62, v19
  08d8: v_floor_f32_e32 v19, v13
  08dc: v_fmac_f32_e32 v7, s63, v14
  08e0: v_fma_f32 v4, v4, s1, -v15
  08e8: v_fma_f32 v5, v5, s2, -v19
  08f0: v_fmac_f32_e32 v6, s64, v4
  08f4: v_fmac_f32_e32 v7, s65, v5
  08f8: s_waitcnt lgkmcnt(0)
  08fc: v_mul_legacy_f32_e32 v5, s3, v8
  0900: image_sample_lz v4, v[6:7], s[12:19], s[8:11] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0908: s_waitcnt vmcnt(0)
  090c: v_mul_legacy_f32_e32 v4, v5, v4
  0910: v_mov_b32_e32 v5, 0
  0914: v_readfirstlane_b32 s2, v5
  0918: s_cmp_eq_u32 s2, 0
  091c: s_cselect_b64 s[0:1], exec, 0
  0920: s_and_b64 s[0:1], s[0:1], exec
  0924: s_xor_b64 s[0:1], s[0:1], exec
  0928: s_bcnt1_i32_b64 s0, s[0:1]
  092c: s_cbranch_scc1 0x73                                  ; -> L_0afc
  0930: s_cmp_lt_i32 s2, 0
  0934: s_cbranch_scc1 12                                    ; -> L_0968
  0938: s_mul_i32 s0, s59, 12
  093c: s_buffer_load_dword s0, s[44:47], s0
  0944: s_waitcnt lgkmcnt(0)
  0948: s_mul_i32 s0, s0, 60
  094c: s_add_i32 s0, s0, 4
  0950: s_buffer_load_dword s0, s[40:43], s0
  0958: s_waitcnt lgkmcnt(0)
  095c: s_cmp_gt_i32 s0, -1
  0960: s_cselect_b32 s0, -1, 0
  0964: v_mov_b32_e32 v5, s0
L_0968:
  0968: v_cmp_eq_u32_e32 vcc, -1, v5
  096c: s_mov_b32 s18, -1
  0970: s_andn2_b64 vcc, exec, vcc
  0974: s_cbranch_vccnz 13                                   ; -> L_09ac
  0978: s_mul_i32 s0, s59, 12
  097c: s_lshl_b32 s1, s2, 2
  0980: s_buffer_load_dword s0, s[44:47], s0
  0988: s_waitcnt lgkmcnt(0)
  098c: s_mul_i32 s0, s0, 60
  0990: s_add_i32 s0, s0, 4
  0994: s_buffer_load_dword s0, s[40:43], s0
  099c: s_waitcnt lgkmcnt(0)
  09a0: s_add_i32 s14, s0, s1
  09a4: s_buffer_load_dword s18, s[32:35], s14
L_09ac:
  09ac: s_mov_b32 s14, 0xffff
  09b4: v_mov_b32_e32 v5, 0
  09b8: s_waitcnt lgkmcnt(0)
  09bc: s_and_b32 s1, s18, s14
  09c0: s_cmp_eq_u32 s1, s14
  09c4: s_cbranch_scc1 0xa7                                  ; -> L_0c64
  09c8: s_mul_i32 s0, s59, 12
  09cc: v_mov_b32_e32 v5, 0
  09d0: s_buffer_load_dword s17, s[44:47], s0
  09d8: s_mov_b64 s[6:7], exec
  09dc: s_mov_b64 s[12:13], exec
  09e0: s_mov_b32 s16, 0x42c80000                            ; 0x42c80000=100f
  09e8: s_waitcnt lgkmcnt(0)
  09ec: s_mul_i32 s17, s17, 60
  09f0: s_buffer_load_dword s15, s[40:43], s17
  09f8: s_add_i32 s17, s17, 4
  09fc: s_nop 0
L_0a00:
  0a00: s_waitcnt lgkmcnt(0)
  0a04: s_add_i32 s8, s15, s1
  0a08: s_mul_i32 s8, s8, 48
  0a0c: s_buffer_load_dwordx4 s[0:3], s[36:39], s8
  0a14: s_add_i32 s8, s8, 16
  0a18: s_buffer_load_dwordx4 s[8:11], s[36:39], s8
  0a20: s_waitcnt lgkmcnt(0)
  0a24: v_fma_mix_f32 v7, v1, 1.0, -s0 op_sel_hi:[0,0,1]
  0a2c: v_cvt_f32_f16_e32 v6, s3
  0a30: s_lshr_b32 s3, s3, 16
  0a34: v_fma_mix_f32 v15, v2, 1.0, -s0 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0a3c: v_cvt_f32_f16_e32 v8, s3
  0a40: v_cmp_gt_f32_e32 vcc, 0, v7
  0a44: s_lshr_b32 s3, s8, 16
  0a48: v_fma_mix_f32 v16, v3, 1.0, -s1 op_sel_hi:[0,0,1]
  0a50: v_cvt_f32_f16_e32 v14, s3
  0a54: v_cvt_f32_f16_e32 v12, s8
  0a58: v_cndmask_b32_e32 v6, v6, v8, vcc
  0a5c: v_cmp_gt_f32_e32 vcc, 0, v15
  0a60: s_lshr_b32 s3, s9, 16
  0a64: v_cvt_f32_f16_e32 v13, s9
  0a68: v_cvt_f32_f16_e32 v8, s3
  0a6c: v_mul_legacy_f32_e32 v6, v6, v7
  0a70: v_cndmask_b32_e32 v12, v12, v14, vcc
  0a74: v_cmp_gt_f32_e32 vcc, 0, v16
  0a78: s_mov_b64 s[0:1], exec
  0a7c: v_mul_legacy_f32_e32 v6, v6, v6
  0a80: v_cndmask_b32_e32 v7, v13, v8, vcc
  0a84: v_mul_legacy_f32_e32 v8, v12, v15
  0a88: v_mul_legacy_f32_e32 v7, v7, v16
  0a8c: v_fmac_f32_e32 v6, v8, v8
  0a90: v_fmac_f32_e32 v6, v7, v7
  0a94: v_fma_mix_f32 v7, s2, s16, 0 op_sel_hi:[1,0,0]
  0a9c: v_sqrt_f32_e32 v6, v6
  0aa0: v_add_f32_e32 v6, v6, v4
  0aa4: v_fma_mix_f32 v6, v6, 1.0, -s10 op_sel_hi:[0,0,1]
  0aac: v_mul_legacy_f32_e32 v6, v7, v6
  0ab0: v_max_f32_e32 v5, v6, v5
  0ab4: v_cmpx_le_f32_e32 1.0, v5
  0ab8: s_andn2_b64 s[12:13], s[12:13], exec
  0abc: s_cbranch_scc0 0x68                                  ; -> L_0c60
  0ac0: s_and_b64 exec, s[0:1], s[12:13]
  0ac4: s_buffer_load_dword s0, s[40:43], s17
  0acc: s_bfe_u32 s1, s18, 0x100010
  0ad4: s_lshl_b32 s1, s1, 2
  0ad8: s_waitcnt lgkmcnt(0)
  0adc: s_add_i32 s46, s0, s1
  0ae0: s_buffer_load_dword s18, s[32:35], s46
  0ae8: s_waitcnt lgkmcnt(0)
  0aec: s_and_b32 s1, s18, s14
  0af0: s_cmp_eq_u32 s1, s14
  0af4: s_cbranch_scc0 -62                                   ; -> L_0a00
  0af8: s_branch 89                                          ; -> L_0c60
L_0afc:
  0afc: s_mul_i32 s0, s59, 12
  0b00: s_mov_b32 s18, -1
  0b04: s_buffer_load_dword s0, s[44:47], s0
  0b0c: s_waitcnt lgkmcnt(0)
  0b10: s_mul_i32 s0, s0, 60
  0b14: s_add_i32 s1, s0, 4
  0b18: s_buffer_load_dword s14, s[40:43], s1
  0b20: s_waitcnt lgkmcnt(0)
  0b24: s_cmp_lt_i32 s14, 0
  0b28: s_cbranch_scc1 2                                     ; -> L_0b34
  0b2c: s_buffer_load_dword s18, s[32:35], s14
L_0b34:
  0b34: s_mov_b32 s15, 0xffff
  0b3c: v_mov_b32_e32 v5, 0
  0b40: s_waitcnt lgkmcnt(0)
  0b44: s_and_b32 s44, s18, s15
  0b48: s_cmp_eq_u32 s44, s15
  0b4c: s_cbranch_scc1 69                                    ; -> L_0c64
  0b50: s_buffer_load_dword s16, s[40:43], s0
  0b58: v_mov_b32_e32 v5, 0
  0b5c: s_mov_b64 s[6:7], exec
  0b60: s_mov_b64 s[12:13], exec
  0b64: s_mov_b32 s17, 0x42c80000                            ; 0x42c80000=100f
  0b6c: s_nop 0
L_0b70:
  0b70: s_waitcnt lgkmcnt(0)
  0b74: s_add_i32 s8, s16, s44
  0b78: s_mul_i32 s8, s8, 48
  0b7c: s_buffer_load_dwordx4 s[0:3], s[36:39], s8
  0b84: s_add_i32 s8, s8, 16
  0b88: s_buffer_load_dwordx4 s[8:11], s[36:39], s8
  0b90: s_waitcnt lgkmcnt(0)
  0b94: v_fma_mix_f32 v7, v1, 1.0, -s0 op_sel_hi:[0,0,1]
  0b9c: v_cvt_f32_f16_e32 v6, s3
  0ba0: s_lshr_b32 s3, s3, 16
  0ba4: v_fma_mix_f32 v15, v2, 1.0, -s0 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0bac: v_cvt_f32_f16_e32 v8, s3
  0bb0: v_cmp_gt_f32_e32 vcc, 0, v7
  0bb4: s_lshr_b32 s3, s8, 16
  0bb8: v_fma_mix_f32 v16, v3, 1.0, -s1 op_sel_hi:[0,0,1]
  0bc0: v_cvt_f32_f16_e32 v14, s3
  0bc4: v_cvt_f32_f16_e32 v12, s8
  0bc8: v_cndmask_b32_e32 v6, v6, v8, vcc
  0bcc: v_cmp_gt_f32_e32 vcc, 0, v15
  0bd0: s_lshr_b32 s3, s9, 16
  0bd4: v_cvt_f32_f16_e32 v13, s9
  0bd8: v_cvt_f32_f16_e32 v8, s3
  0bdc: v_mul_legacy_f32_e32 v6, v6, v7
  0be0: v_cndmask_b32_e32 v12, v12, v14, vcc
  0be4: v_cmp_gt_f32_e32 vcc, 0, v16
  0be8: s_mov_b64 s[0:1], exec
  0bec: v_mul_legacy_f32_e32 v6, v6, v6
  0bf0: v_cndmask_b32_e32 v7, v13, v8, vcc
  0bf4: v_mul_legacy_f32_e32 v8, v12, v15
  0bf8: v_mul_legacy_f32_e32 v7, v7, v16
  0bfc: v_fmac_f32_e32 v6, v8, v8
  0c00: v_fmac_f32_e32 v6, v7, v7
  0c04: v_fma_mix_f32 v7, s2, s17, 0 op_sel_hi:[1,0,0]
  0c0c: v_sqrt_f32_e32 v6, v6
  0c10: v_add_f32_e32 v6, v6, v4
  0c14: v_fma_mix_f32 v6, v6, 1.0, -s10 op_sel_hi:[0,0,1]
  0c1c: v_mul_legacy_f32_e32 v6, v7, v6
  0c20: v_max_f32_e32 v5, v6, v5
  0c24: v_cmpx_le_f32_e32 1.0, v5
  0c28: s_andn2_b64 s[12:13], s[12:13], exec
  0c2c: s_cbranch_scc0 12                                    ; -> L_0c60
  0c30: s_and_b64 exec, s[0:1], s[12:13]
  0c34: s_bfe_u32 s0, s18, 0x100010
  0c3c: s_lshl_b32 s0, s0, 2
  0c40: s_add_i32 s46, s14, s0
  0c44: s_buffer_load_dword s18, s[32:35], s46
  0c4c: s_waitcnt lgkmcnt(0)
  0c50: s_and_b32 s44, s18, s15
  0c54: s_cmp_eq_u32 s44, s15
  0c58: s_cbranch_scc0 -59                                   ; -> L_0b70
  0c5c: s_nop 0
L_0c60:
  0c60: s_mov_b64 exec, s[6:7]
L_0c64:
  0c64: v_max_f32_e64 v3, v5, v5 clamp
  0c6c: v_max_f32_e32 v2, 0, v11
  0c70: s_add_i32 s58, s58, 4
  0c74: s_load_dwordx4 s[0:3], s[4:5], 0x440
  0c7c: s_buffer_load_dword s6, s[28:31], s58
  0c84: v_mul_legacy_f32_e32 v1, v9, v3
  0c88: v_sub_f32_e64 v4, 1.0, v2 clamp
  0c90: v_lshlrev_b32_e32 v0, 2, v0
  0c94: v_max_f32_e32 v1, v10, v1
  0c98: v_add_f32_e32 v3, 0xbf666666, v1                     ; 0xbf666666=-0.9f
  0ca0: v_max_f32_e64 v5, v1, v1 clamp
  0ca8: v_max_f32_e64 v1, v2, v1 clamp
  0cb0: v_mul_legacy_f32_e64 v3, 0x411ffffe, v3 clamp        ; 0x411ffffe=9.999998f
  0cbc: v_fma_f32 v2, 0x437f0000, v5, 0.5                    ; 0x437f0000=255f
  0cc8: v_fma_f32 v1, 0x437f0000, v1, 0.5                    ; 0x437f0000=255f
  0cd4: s_waitcnt lgkmcnt(0)
  0cd8: v_add3_u32 v0, v0, s6, -1
  0ce0: v_mul_legacy_f32_e64 v3, v4, v3 clamp
  0ce8: v_cvt_u32_f32_e32 v2, v2
  0cec: v_cvt_u32_f32_e32 v1, v1
  0cf0: v_fma_f32 v3, 0x437f0000, v3, 0.5                    ; 0x437f0000=255f
  0cfc: v_lshlrev_b32_e32 v2, 8, v2
  0d00: v_cvt_u32_f32_sdwa v3, v3 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  0d08: v_or3_b32 v1, v2, v1, v3
  0d10: buffer_store_dword v1, v0, s[0:3], 0 offen
L_0d18:
  0d18: s_endpgm
