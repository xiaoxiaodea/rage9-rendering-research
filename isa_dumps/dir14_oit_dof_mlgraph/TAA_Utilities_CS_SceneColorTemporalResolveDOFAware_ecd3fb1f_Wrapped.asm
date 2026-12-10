; ============================================================================
; SHADER: TAA_Utilities:CS_SceneColorTemporalResolveDOFAware_ecd3fb1f_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x1040 (3800B, header) | INSNS: 726 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (16 entries):
;   sampler root=immediate_sampler slot= 1 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot= 6 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg= 91 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x038 ( 56) reg= 92 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x090 (144) reg= 65 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=129 stride=48 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=133 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=131 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=132 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=135 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=130 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 10 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 11 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg= 18 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg= 22 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=92 tbl_off=0x038
;   slot= 0 type=table          sgpr=s4..s4 base_reg=67 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=140 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=141 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=142 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=91 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=133 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=131 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=132 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=135 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=130 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=129 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x008
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s56, s5
  0008: s_mov_b32 s5, 0
  000c: v_mov_b32_e32 v2, 0
  0010: s_load_dwordx8 s[8:15], s[4:5], 0x240
  0018: s_mov_b32 s57, 0
  001c: v_lshl_add_u32 v5, v1, 3, v0
  0024: s_load_dwordx4 s[32:35], s[56:57], 0x1a0
  002c: s_load_dwordx4 s[36:39], s[4:5], 0x80
  0034: v_lshl_add_u32 v3, s7, 3, v1
  003c: s_mov_b64 s[58:59], exec
  0040: s_waitcnt lgkmcnt(0)
  0044: image_load v4, v2, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  004c: s_load_dwordx4 s[0:3], s[56:57], 32
  0054: v_nop
  0058: s_load_dwordx8 s[8:15], s[56:57], 0x80
  0060: s_buffer_load_dwordx4 s[40:43], s[32:35], null
  0068: v_lshl_add_u32 v2, s6, 3, v0
  0070: v_cmpx_gt_u32_e32 0x64, v5
  0078: s_cbranch_execz 0xdf                                 ; -> L_03f8
  007c: s_load_dwordx8 s[16:23], s[56:57], 64
  0084: s_load_dwordx8 s[24:31], s[56:57], 0xc0
  008c: s_load_dwordx4 s[44:47], s[56:57], null
  0094: s_load_dwordx4 s[52:55], s[56:57], 0x180
  009c: s_lshl_b32 s72, s6, 3
  00a0: s_lshl_b32 s73, s7, 3
  00a4: s_waitcnt lgkmcnt(0)
  00a8: v_cvt_i32_f32_e32 v6, s40
  00ac: s_add_i32 s72, s72, -1
  00b0: s_add_i32 s73, s73, -1
  00b4: s_mov_b64 s[64:65], exec
  00b8: s_mov_b64 s[68:69], exec
  00bc: v_readfirstlane_b32 s70, v6
  00c0: v_cvt_i32_f32_e32 v6, s41
  00c4: s_mov_b32 s76, 0xc1b80000                            ; 0xc1b80000=-23f
  00cc: s_movk_i32 s92, 0x92
  00d0: s_mov_b32 s93, 0xc00000
  00d8: s_add_i32 s70, s70, -1
  00dc: v_readfirstlane_b32 s71, v6
  00e0: s_brev_b32 s94, 40
  00e4: s_mov_b32 s95, 0
  00e8: s_add_i32 s71, s71, -1
  00ec: s_buffer_load_dwordx2 s[6:7], s[52:55], 8
  00f4: s_buffer_load_dword s74, s[52:55], 0xa8
  00fc: s_buffer_load_dword s48, s[52:55], 0xe8
  0104: s_waitcnt lgkmcnt(0)
  0108: s_cmp_eq_u32 s48, 0
  010c: s_buffer_load_dwordx4 s[48:51], s[52:55], 80
  0114: s_buffer_load_dwordx2 s[62:63], s[52:55], 0x90
  011c: s_cselect_b64 s[60:61], exec, 0
  0120: s_waitcnt lgkmcnt(0)
  0124: v_sub_f32_e64 v6, s51, s50
  012c: s_buffer_load_dword s51, s[52:55], 0xdc
  0134: s_buffer_load_dword s75, s[52:55], 0xb4
  013c: v_sub_f32_e64 v7, s49, s48
  0144: s_mov_b32 null, 0
  0148: v_cmp_gt_f32_e64 s[52:53], s62, 0
  0150: v_rcp_f32_e32 v6, v6
  0154: v_cmp_gt_f32_e64 s[54:55], s63, 0
  015c: v_rcp_f32_e32 v7, v7
  0160: s_or_b64 s[66:67], s[52:53], s[54:55]
  0164: s_branch 2                                           ; -> L_0170
L_0168:
  0168: s_and_b64 exec, s[52:53], s[68:69]
  016c: s_nop 0
L_0170:
  0170: v_mul_hi_u32 v8, 0xcccccccd, v5                      ; 0xcccccccd=-1.073742e+08f
  017c: s_mov_b32 s54, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0184: s_mov_b32 s53, 0xc00000
  018c: s_movk_i32 s52, 0x92
  0190: s_mov_b32 s55, 0
  0194: v_mov_b32_e32 v15, 0
  0198: v_lshrrev_b32_e32 v8, 3, v8
  019c: v_lshlrev_b32_e32 v9, 1, v8
  01a0: v_add_nc_u32_e32 v10, s73, v8
  01a4: v_lshl_add_u32 v11, v8, 3, v9
  01ac: v_med3_i32 v10, v10, 0, s71
  01b4: v_sub_nc_u32_e32 v9, v5, v11
  01b8: v_cvt_f32_u32_e32 v10, v10
  01bc: v_add_nc_u32_e32 v11, s72, v9
  01c0: v_add_f32_e32 v10, 0.5, v10
  01c4: v_med3_i32 v11, v11, 0, s70
  01cc: v_mul_legacy_f32_e32 v14, s43, v10
  01d0: v_cvt_f32_u32_e32 v11, v11
  01d4: v_add_f32_e32 v11, 0.5, v11
  01d8: v_mul_legacy_f32_e32 v13, s42, v11
  01dc: image_sample_lz v[16:18], v[13:14], s[24:31], s[52:55] dmask:0x7 dim:SQ_RSRC_IMG_2D
  01e4: v_nop
  01e8: s_buffer_load_dword s54, s[36:39], null
  01f0: s_buffer_load_dword s78, s[44:47], 12
  01f8: s_buffer_load_dword s77, s[44:47], 4
  0200: s_waitcnt lgkmcnt(0)
  0204: v_cmp_ge_f32_e64 s[52:53], s77, s78
  020c: s_and_b64 vcc, exec, s[52:53]
  0210: s_waitcnt vmcnt(0)
  0214: v_mul_legacy_f32_e32 v10, s54, v18
  0218: v_mul_legacy_f32_e32 v11, s54, v17
  021c: v_mul_legacy_f32_e32 v18, s54, v16
  0220: s_cbranch_vccnz 97                                   ; -> L_03a8
  0224: s_nop 0
  0228: image_sample_lz v13, v[13:14], s[16:23], s[92:95] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0230: s_and_b64 vcc, exec, s[60:61]
  0234: s_waitcnt vmcnt(0)
  0238: v_sub_f32_e32 v13, 1.0, v13
  023c: v_add_f32_e32 v13, s7, v13
  0240: v_rcp_f32_e32 v13, v13
  0244: v_mul_legacy_f32_e32 v14, s6, v13
  0248: s_cbranch_vccnz 29                                   ; -> L_02c0
  024c: s_nop 0
  0250: s_mov_b64 s[52:53], exec
  0254: v_cmpx_gt_f32_e32 s49, v14
  0258: v_subrev_f32_e32 v13, s48, v14
  025c: v_mul_legacy_f32_e64 v13, v13, v7 clamp
  0264: v_madak_f32 v14, -2.0, v13, 0x40400000               ; 0x40400000=3f
  026c: v_mul_legacy_f32_e32 v13, v13, v13
  0270: v_fma_f32 v13, v13, v14, -1.0
  0278: v_mul_legacy_f32_e32 v13, s62, v13
  027c: s_nop 0
  0280: s_andn2_b64 exec, s[52:53], exec
  0284: s_cbranch_execz 66                                   ; -> L_0390
  0288: v_mov_b32_e32 v13, 0
  028c: s_mov_b64 s[54:55], exec
  0290: v_cmpx_lt_f32_e32 s50, v14
  0294: s_cbranch_execz 62                                   ; -> L_0390
  0298: v_subrev_f32_e32 v13, s50, v14
  029c: v_mul_legacy_f32_e64 v13, v13, v6 clamp
  02a4: v_mul_legacy_f32_e32 v14, v13, v13
  02a8: v_madak_f32 v13, -2.0, v13, 0x40400000               ; 0x40400000=3f
  02b0: v_mul_legacy_f32_e32 v14, s63, v14
  02b4: v_mul_legacy_f32_e32 v13, v14, v13
  02b8: s_branch 53                                          ; -> L_0390
  02bc: s_nop 0
L_02c0:
  02c0: s_buffer_load_dword s52, s[44:47], 8
  02c8: v_mul_legacy_f32_e32 v13, 0x447a0000, v14            ; 0x447a0000=1000f
  02d0: v_sub_f32_e64 v15, s78, s77
  02d8: v_fma_f32 v16, 0x447a0000, v14, -s78                 ; 0x447a0000=1000f
  02e4: s_andn2_b64 vcc, exec, s[66:67]
  02e8: v_rcp_f32_e32 v13, v13
  02ec: v_rcp_f32_e32 v15, v15
  02f0: v_mul_legacy_f32_e32 v13, v16, v13
  02f4: s_waitcnt lgkmcnt(0)
  02f8: v_mul_legacy_f32_e64 v16, s52, s74
  0300: v_mul_legacy_f32_e32 v15, s77, v15
  0304: v_mul_legacy_f32_e32 v13, v16, v13
  0308: v_mul_legacy_f32_e32 v13, v13, v15
  030c: v_med3_f32 v13, v13, -1.0, 1.0
  0314: v_mul_legacy_f32_e64 v13, s51, v13 div:2
  031c: v_mul_legacy_f32_e32 v13, s75, v13
  0320: s_cbranch_vccnz 29                                   ; -> L_0398
  0324: s_nop 0
  0328: s_mov_b64 s[52:53], exec
  032c: v_cmpx_gt_f32_e32 s49, v14
  0330: v_subrev_f32_e32 v14, s48, v14
  0334: v_mul_legacy_f32_e64 v14, v14, v7 clamp
  033c: v_madak_f32 v15, -2.0, v14, 0x40400000               ; 0x40400000=3f
  0344: v_mul_legacy_f32_e32 v14, v14, v14
  0348: v_fma_f32 v14, v14, v15, -1.0
  0350: v_mul_legacy_f32_e32 v14, s62, v14
  0354: v_min_f32_e32 v13, v13, v14
  0358: s_andn2_b64 exec, s[52:53], exec
  035c: s_nop 0
  0360: s_mov_b64 s[54:55], exec
  0364: v_cmpx_lt_f32_e32 s50, v14
  0368: v_subrev_f32_e32 v15, s50, v14
  036c: v_mul_legacy_f32_e64 v14, v15, v6 clamp
  0374: v_mul_legacy_f32_e32 v15, v14, v14
  0378: v_madak_f32 v14, -2.0, v14, 0x40400000               ; 0x40400000=3f
  0380: v_mul_legacy_f32_e32 v15, s63, v15
  0384: v_mul_legacy_f32_e32 v14, v15, v14
  0388: v_max_f32_e32 v13, v13, v14
  038c: s_nop 0
L_0390:
  0390: s_mov_b64 exec, s[52:53]
  0394: s_nop 0
L_0398:
  0398: v_med3_f32 v15, v13, s76, 0x41b80000                 ; 0x41b80000=23f
  03a4: s_nop 0
L_03a8:
  03a8: v_lshlrev_b32_e32 v19, 1, v9
  03ac: v_cmp_lt_f32_e64 s[52:53], |v15|, 0.5
  03b4: v_add_nc_u32_e32 v5, 64, v5
  03b8: v_lshl_add_u32 v9, v9, 3, v19
  03c0: v_cndmask_b32_e64 v13, 1.0, 0, s[52:53]
  03c8: s_mov_b64 s[52:53], exec
  03cc: v_add_lshl_u32 v8, v8, v9, 4
  03d4: ds_write2_b32 v8, v18, v11 offset1:1
  03dc: ds_write2_b32 v8, v10, v13 offset0:2 offset1:3
  03e4: v_cmpx_lt_u32_e32 99, v5
  03ec: s_nop 0
  03f0: s_andn2_b64 s[68:69], s[68:69], exec
  03f4: s_cbranch_scc1 -164                                  ; -> L_0168
L_03f8:
  03f8: s_mov_b64 exec, s[58:59]
  03fc: v_add_nc_u32_e32 v21, 1, v0
  0400: v_add_nc_u32_e32 v22, 1, v1
  0404: s_waitcnt lgkmcnt(0)
  0408: v_cvt_f32_u32_e32 v8, v2
  040c: v_add_nc_u32_e32 v26, 2, v1
  0410: v_lshlrev_b32_e32 v0, 1, v21
  0414: s_mov_b32 s7, 1
  0418: s_mov_b32 s6, -1
  041c: v_lshl_add_u32 v0, v21, 3, v0
  0424: v_add_lshl_u32 v0, v22, v0, 4
  042c: ds_read2_b32 v[6:7], v0 offset1:1
  0434: ds_read2_b32 v[30:31], v0 offset0:2 offset1:3
  043c: s_waitcnt lgkmcnt(1)
  0440: v_mul_legacy_f32_e32 v11, 0x3f372474, v7             ; 0x3f372474=0.7154f
  0448: v_fmac_f32_e32 v11, 0x3e59999a, v6                   ; 0x3e59999a=0.2125f
  0450: s_waitcnt lgkmcnt(0)
  0454: v_fmac_f32_e32 v11, 0x3d93a92a, v30                  ; 0x3d93a92a=0.0721f
  045c: s_waitcnt vmcnt(0)
  0460: v_fma_f32 v0, v11, v4, 1.0
  0468: v_rcp_f32_e32 v5, v0
  046c: v_add_f32_e32 v0, 0.5, v8
  0470: v_mul_legacy_f32_e32 v0, s42, v0
  0474: v_mul_legacy_f32_e32 v10, v5, v6
  0478: v_mul_legacy_f32_e32 v6, v5, v7
  047c: v_mul_legacy_f32_e32 v7, v5, v30
  0480: v_mul_legacy_f32_e32 v8, v5, v31
  0484: v_mul_legacy_f32_e32 v9, v5, v5
  0488: v_mul_legacy_f32_e32 v17, v10, v31
  048c: v_mul_legacy_f32_e32 v11, v6, v31
  0490: v_mul_legacy_f32_e32 v12, v7, v31
  0494: v_mov_b32_e32 v32, v5
  0498: v_mul_legacy_f32_e32 v13, v10, v10
  049c: v_mul_legacy_f32_e32 v14, v6, v6
  04a0: v_mul_legacy_f32_e32 v15, v7, v7
  04a4: v_mul_legacy_f32_e32 v16, v8, v8
  04a8: v_mov_b32_e32 v23, v8
  04ac: v_mov_b32_e32 v24, v7
  04b0: v_mov_b32_e32 v25, v6
  04b4: v_mul_legacy_f32_e32 v18, v17, v17
  04b8: v_mul_legacy_f32_e32 v19, v11, v11
  04bc: v_mul_legacy_f32_e32 v20, v12, v12
  04c0: v_mov_b32_e32 v27, v12
  04c4: v_mov_b32_e32 v28, v11
  04c8: v_mov_b32_e32 v29, v17
  04cc: v_mov_b32_e32 v30, v10
  04d0: s_branch 45                                          ; -> L_0588
  04d4: s_nop 0
L_04d8:
  04d8: v_add_lshl_u32 v31, v26, v31, 4
  04e0: s_add_i32 s7, s7, 1
  04e4: s_add_i32 s6, s6, 1
  04e8: ds_read2_b32 v[34:35], v31 offset1:1
  04f0: ds_read2_b32 v[36:37], v31 offset0:2 offset1:3
  04f8: s_waitcnt lgkmcnt(1)
  04fc: v_mul_legacy_f32_e32 v38, 0x3f372474, v35            ; 0x3f372474=0.7154f
  0504: s_waitcnt lgkmcnt(0)
  0508: v_add_f32_e32 v31, v37, v33
  050c: v_fmac_f32_e32 v38, 0x3e59999a, v34                  ; 0x3e59999a=0.2125f
  0514: v_fmac_f32_e32 v38, 0x3d93a92a, v36                  ; 0x3d93a92a=0.0721f
  051c: v_fma_f32 v33, v38, v4, 1.0
  0524: v_rcp_f32_e32 v33, v33
  0528: v_mul_legacy_f32_e32 v38, v33, v34
  052c: v_mul_legacy_f32_e32 v39, v33, v35
  0530: v_mul_legacy_f32_e32 v40, v33, v36
  0534: v_fmac_f32_e32 v30, v33, v34
  0538: v_fmac_f32_e32 v25, v33, v35
  053c: v_fmac_f32_e32 v24, v33, v36
  0540: v_mul_legacy_f32_e32 v34, v33, v37
  0544: v_mul_legacy_f32_e32 v35, v39, v37
  0548: v_mul_legacy_f32_e32 v36, v40, v37
  054c: v_add_f32_e32 v32, v33, v32
  0550: v_fmac_f32_e32 v9, v33, v33
  0554: v_fmac_f32_e32 v23, v33, v37
  0558: v_mul_legacy_f32_e32 v33, v38, v37
  055c: v_fmac_f32_e32 v13, v38, v38
  0560: v_fmac_f32_e32 v14, v39, v39
  0564: v_fmac_f32_e32 v15, v40, v40
  0568: v_fmac_f32_e32 v29, v38, v37
  056c: v_fmac_f32_e32 v28, v39, v37
  0570: v_fmac_f32_e32 v27, v40, v37
  0574: v_fmac_f32_e32 v18, v33, v33
  0578: v_fmac_f32_e32 v19, v35, v35
  057c: v_fmac_f32_e32 v20, v36, v36
  0580: v_fmac_f32_e32 v16, v34, v34
  0584: s_nop 0
L_0588:
  0588: v_add_nc_u32_e32 v33, s6, v21
  058c: s_add_i32 s6, s6, 1
  0590: s_add_i32 s7, s7, 3
  0594: s_cmp_eq_u32 s6, 2
  0598: v_lshlrev_b32_e32 v34, 1, v33
  059c: v_lshl_add_u32 v37, v33, 3, v34
  05a4: v_add_lshl_u32 v35, v1, v37, 4
  05ac: ds_read2_b32 v[33:34], v35 offset0:2 offset1:3
  05b4: ds_read2_b32 v[35:36], v35 offset1:1
  05bc: s_waitcnt lgkmcnt(0)
  05c0: v_mul_legacy_f32_e32 v38, 0x3f372474, v36            ; 0x3f372474=0.7154f
  05c8: v_fmac_f32_e32 v38, 0x3e59999a, v35                  ; 0x3e59999a=0.2125f
  05d0: v_fmac_f32_e32 v38, 0x3d93a92a, v33                  ; 0x3d93a92a=0.0721f
  05d8: v_fma_f32 v38, v38, v4, 1.0
  05e0: v_rcp_f32_e32 v38, v38
  05e4: v_mul_legacy_f32_e32 v40, v38, v36
  05e8: v_mul_legacy_f32_e32 v39, v38, v35
  05ec: v_mul_legacy_f32_e32 v41, v38, v33
  05f0: v_fmac_f32_e32 v24, v38, v33
  05f4: v_fmac_f32_e32 v30, v38, v35
  05f8: v_mul_legacy_f32_e32 v33, v40, v34
  05fc: v_fmac_f32_e32 v25, v38, v36
  0600: v_add_f32_e32 v35, v38, v32
  0604: v_mul_legacy_f32_e32 v32, v39, v34
  0608: v_mul_legacy_f32_e32 v36, v41, v34
  060c: v_fmac_f32_e32 v19, v33, v33
  0610: v_add_lshl_u32 v33, v22, v37, 4
  0618: v_mul_legacy_f32_e32 v42, v38, v34
  061c: v_fmac_f32_e32 v29, v39, v34
  0620: v_fmac_f32_e32 v20, v36, v36
  0624: v_fmac_f32_e32 v28, v40, v34
  0628: v_fmac_f32_e32 v27, v41, v34
  062c: v_fmac_f32_e32 v23, v38, v34
  0630: v_fmac_f32_e32 v18, v32, v32
  0634: v_add_f32_e32 v36, v34, v31
  0638: ds_read2_b32 v[31:32], v33 offset0:2 offset1:3
  0640: ds_read2_b32 v[33:34], v33 offset1:1
  0648: v_fmac_f32_e32 v9, v38, v38
  064c: v_fmac_f32_e32 v14, v40, v40
  0650: v_fmac_f32_e32 v13, v39, v39
  0654: v_fmac_f32_e32 v15, v41, v41
  0658: v_fmac_f32_e32 v16, v42, v42
  065c: s_waitcnt lgkmcnt(1)
  0660: v_add_f32_e32 v36, v32, v36
  0664: s_waitcnt lgkmcnt(0)
  0668: v_mul_legacy_f32_e32 v38, 0x3f372474, v34            ; 0x3f372474=0.7154f
  0670: v_fmac_f32_e32 v38, 0x3e59999a, v33                  ; 0x3e59999a=0.2125f
  0678: v_fmac_f32_e32 v38, 0x3d93a92a, v31                  ; 0x3d93a92a=0.0721f
  0680: v_fma_f32 v38, v38, v4, 1.0
  0688: v_rcp_f32_e32 v38, v38
  068c: v_mul_legacy_f32_e32 v40, v38, v34
  0690: v_mul_legacy_f32_e32 v39, v38, v33
  0694: v_mul_legacy_f32_e32 v41, v38, v31
  0698: v_fmac_f32_e32 v30, v38, v33
  069c: v_fmac_f32_e32 v25, v38, v34
  06a0: v_mul_legacy_f32_e32 v33, v40, v32
  06a4: v_fmac_f32_e32 v24, v38, v31
  06a8: v_mul_legacy_f32_e32 v31, v39, v32
  06ac: v_mul_legacy_f32_e32 v34, v41, v32
  06b0: v_mul_legacy_f32_e32 v42, v38, v32
  06b4: v_fmac_f32_e32 v19, v33, v33
  06b8: v_add_lshl_u32 v33, v26, v37, 4
  06c0: v_fmac_f32_e32 v29, v39, v32
  06c4: v_fmac_f32_e32 v28, v40, v32
  06c8: v_fmac_f32_e32 v27, v41, v32
  06cc: v_fmac_f32_e32 v23, v38, v32
  06d0: v_fmac_f32_e32 v18, v31, v31
  06d4: v_fmac_f32_e32 v20, v34, v34
  06d8: ds_read2_b32 v[31:32], v33 offset0:2 offset1:3
  06e0: ds_read2_b32 v[33:34], v33 offset1:1
  06e8: v_add_f32_e32 v35, v38, v35
  06ec: v_fmac_f32_e32 v13, v39, v39
  06f0: v_fmac_f32_e32 v14, v40, v40
  06f4: v_fmac_f32_e32 v9, v38, v38
  06f8: v_fmac_f32_e32 v15, v41, v41
  06fc: v_fmac_f32_e32 v16, v42, v42
  0700: s_waitcnt lgkmcnt(0)
  0704: v_mul_legacy_f32_e32 v37, 0x3f372474, v34            ; 0x3f372474=0.7154f
  070c: v_fmac_f32_e32 v37, 0x3e59999a, v33                  ; 0x3e59999a=0.2125f
  0714: v_fmac_f32_e32 v37, 0x3d93a92a, v31                  ; 0x3d93a92a=0.0721f
  071c: v_fma_f32 v37, v37, v4, 1.0
  0724: v_rcp_f32_e32 v37, v37
  0728: v_mul_legacy_f32_e32 v38, v37, v33
  072c: v_mul_legacy_f32_e32 v39, v37, v34
  0730: v_mul_legacy_f32_e32 v40, v37, v31
  0734: v_fmac_f32_e32 v30, v37, v33
  0738: v_fmac_f32_e32 v25, v37, v34
  073c: v_fmac_f32_e32 v24, v37, v31
  0740: v_add_f32_e32 v34, v37, v35
  0744: v_mul_legacy_f32_e32 v31, v38, v32
  0748: v_mul_legacy_f32_e32 v33, v39, v32
  074c: v_mul_legacy_f32_e32 v35, v40, v32
  0750: v_mul_legacy_f32_e32 v41, v37, v32
  0754: v_fmac_f32_e32 v13, v38, v38
  0758: v_fmac_f32_e32 v14, v39, v39
  075c: v_fmac_f32_e32 v15, v40, v40
  0760: v_fmac_f32_e32 v9, v37, v37
  0764: v_fmac_f32_e32 v23, v37, v32
  0768: v_fmac_f32_e32 v29, v38, v32
  076c: v_fmac_f32_e32 v28, v39, v32
  0770: v_fmac_f32_e32 v27, v40, v32
  0774: v_fmac_f32_e32 v18, v31, v31
  0778: v_fmac_f32_e32 v19, v33, v33
  077c: v_fmac_f32_e32 v20, v35, v35
  0780: v_fmac_f32_e32 v16, v41, v41
  0784: v_add_f32_e32 v37, v32, v36
  0788: s_cbranch_scc1 92                                    ; -> L_08fc
  078c: s_nop 0
  0790: v_add_nc_u32_e32 v31, s6, v21
  0794: s_add_i32 s7, s7, 1
  0798: s_cmp_eq_u32 s6, 0
  079c: v_lshlrev_b32_e32 v32, 1, v31
  07a0: v_lshl_add_u32 v31, v31, 3, v32
  07a8: v_add_lshl_u32 v32, v1, v31, 4
  07b0: ds_read2_b32 v[35:36], v32 offset1:1
  07b8: ds_read2_b32 v[38:39], v32 offset0:2 offset1:3
  07c0: s_waitcnt lgkmcnt(1)
  07c4: v_mul_legacy_f32_e32 v32, 0x3f372474, v36            ; 0x3f372474=0.7154f
  07cc: s_waitcnt lgkmcnt(0)
  07d0: v_add_f32_e32 v33, v39, v37
  07d4: v_fmac_f32_e32 v32, 0x3e59999a, v35                  ; 0x3e59999a=0.2125f
  07dc: v_fmac_f32_e32 v32, 0x3d93a92a, v38                  ; 0x3d93a92a=0.0721f
  07e4: v_fma_f32 v32, v32, v4, 1.0
  07ec: v_rcp_f32_e32 v37, v32
  07f0: v_mul_legacy_f32_e32 v40, v37, v35
  07f4: v_mul_legacy_f32_e32 v41, v37, v36
  07f8: v_mul_legacy_f32_e32 v42, v37, v38
  07fc: v_fmac_f32_e32 v30, v37, v35
  0800: v_fmac_f32_e32 v25, v37, v36
  0804: v_add_f32_e32 v32, v37, v34
  0808: v_mul_legacy_f32_e32 v34, v37, v39
  080c: v_mul_legacy_f32_e32 v35, v40, v39
  0810: v_mul_legacy_f32_e32 v36, v41, v39
  0814: v_fmac_f32_e32 v24, v37, v38
  0818: v_fmac_f32_e32 v9, v37, v37
  081c: v_fmac_f32_e32 v23, v37, v39
  0820: v_mul_legacy_f32_e32 v37, v42, v39
  0824: v_fmac_f32_e32 v13, v40, v40
  0828: v_fmac_f32_e32 v14, v41, v41
  082c: v_fmac_f32_e32 v15, v42, v42
  0830: v_fmac_f32_e32 v29, v40, v39
  0834: v_fmac_f32_e32 v28, v41, v39
  0838: v_fmac_f32_e32 v27, v42, v39
  083c: v_fmac_f32_e32 v18, v35, v35
  0840: v_fmac_f32_e32 v19, v36, v36
  0844: v_fmac_f32_e32 v20, v37, v37
  0848: v_fmac_f32_e32 v16, v34, v34
  084c: s_cbranch_scc1 -222                                  ; -> L_04d8
  0850: v_add_lshl_u32 v36, v22, v31, 4
  0858: s_add_i32 s7, s7, 1
  085c: ds_read2_b32 v[34:35], v36 offset1:1
  0864: ds_read2_b32 v[36:37], v36 offset0:2 offset1:3
  086c: s_waitcnt lgkmcnt(1)
  0870: v_mul_legacy_f32_e32 v38, 0x3f372474, v35            ; 0x3f372474=0.7154f
  0878: s_waitcnt lgkmcnt(0)
  087c: v_add_f32_e32 v33, v37, v33
  0880: v_fmac_f32_e32 v38, 0x3e59999a, v34                  ; 0x3e59999a=0.2125f
  0888: v_fmac_f32_e32 v38, 0x3d93a92a, v36                  ; 0x3d93a92a=0.0721f
  0890: v_fma_f32 v38, v38, v4, 1.0
  0898: v_rcp_f32_e32 v38, v38
  089c: v_mul_legacy_f32_e32 v39, v38, v34
  08a0: v_fmac_f32_e32 v30, v38, v34
  08a4: v_fmac_f32_e32 v25, v38, v35
  08a8: v_fmac_f32_e32 v24, v38, v36
  08ac: v_add_f32_e32 v32, v38, v32
  08b0: v_mul_legacy_f32_e32 v40, v39, v37
  08b4: v_fmac_f32_e32 v13, v39, v39
  08b8: v_fmac_f32_e32 v29, v39, v37
  08bc: v_mul_legacy_f32_e32 v39, v38, v35
  08c0: v_fmac_f32_e32 v9, v38, v38
  08c4: v_fmac_f32_e32 v18, v40, v40
  08c8: v_fmac_f32_e32 v23, v38, v37
  08cc: v_mul_legacy_f32_e32 v40, v39, v37
  08d0: v_fmac_f32_e32 v14, v39, v39
  08d4: v_fmac_f32_e32 v28, v39, v37
  08d8: v_mul_legacy_f32_e32 v39, v38, v36
  08dc: v_fmac_f32_e32 v19, v40, v40
  08e0: v_mul_legacy_f32_e32 v40, v39, v37
  08e4: v_fmac_f32_e32 v15, v39, v39
  08e8: v_fmac_f32_e32 v27, v39, v37
  08ec: v_mul_legacy_f32_e32 v39, v38, v37
  08f0: v_fmac_f32_e32 v20, v40, v40
  08f4: v_fmac_f32_e32 v16, v39, v39
  08f8: s_branch -265                                        ; -> L_04d8
L_08fc:
  08fc: v_cvt_f32_u32_e32 v1, v3
  0900: s_movk_i32 s16, 0x92
  0904: s_mov_b32 s17, 0xc00000
  090c: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0914: s_mov_b32 s19, 0
  0918: v_add_f32_e32 v1, 0.5, v1
  091c: s_buffer_load_dwordx2 s[0:1], s[0:3], 76
  0924: v_cmp_lt_f32_e32 vcc, 0, v23
  0928: v_cvt_f32_i32_e32 v22, s7
  092c: v_mul_legacy_f32_e32 v33, s43, v1
  0930: v_cndmask_b32_e32 v21, v25, v28, vcc
  0934: v_cndmask_b32_e32 v26, v22, v37, vcc
  0938: v_cndmask_b32_e32 v22, v30, v29, vcc
  093c: image_sample_lz v[31:32], [v0,v33], s[8:15], s[16:19] dmask:0x3 dim:SQ_RSRC_IMG_2D
  0948: v_cndmask_b32_e32 v24, v24, v27, vcc
  094c: v_cndmask_b32_e32 v1, v34, v23, vcc
  0950: s_waitcnt vmcnt(0), lgkmcnt(0)
  0954: v_fma_f32 v35, s1, v32, v33
  095c: v_fma_f32 v36, s0, v31, v0
  0964: s_mov_b32 null, 0
  0968: v_cmp_lt_f32_e64 s[2:3], 0, v35
  0970: v_cmp_lt_f32_e64 s[0:1], 0, v36
  0978: s_and_b64 s[0:1], s[0:1], s[2:3]
  097c: s_and_saveexec_b64 s[28:29], s[0:1]
  0980: s_cbranch_execz 0x112                                ; -> L_0dcc
  0984: v_cmp_gt_f32_e64 s[0:1], 1.0, v36
  098c: v_cmp_gt_f32_e64 s[2:3], 1.0, v35
  0994: s_and_b64 s[0:1], s[0:1], s[2:3]
  0998: s_and_saveexec_b64 s[30:31], s[0:1]
  099c: s_cbranch_execz 0x104                                ; -> L_0db0
  09a0: s_buffer_load_dword s0, s[32:35], 16
  09a8: s_waitcnt lgkmcnt(0)
  09ac: s_cmp_lg_u32 s0, 0
  09b0: s_cbranch_scc0 6                                     ; -> L_09cc
  09b4: v_rcp_f32_e32 v11, v26
  09b8: v_mul_legacy_f32_e32 v10, v22, v11
  09bc: v_mul_legacy_f32_e32 v6, v21, v11
  09c0: v_mul_legacy_f32_e32 v7, v24, v11
  09c4: v_mul_legacy_f32_e32 v5, v1, v11
  09c8: s_branch 0xf9                                        ; -> L_0db0
L_09cc:
  09cc: v_cndmask_b32_e32 v5, v5, v8, vcc
  09d0: v_fma_f32 v8, s40, v36, -0.5
  09d8: v_cndmask_b32_e32 v6, v6, v11, vcc
  09dc: v_fma_f32 v11, s41, v35, -0.5
  09e4: v_cndmask_b32_e32 v7, v7, v12, vcc
  09e8: v_cndmask_b32_e32 v18, v13, v18, vcc
  09ec: v_floor_f32_e32 v8, v8
  09f0: v_cndmask_b32_e32 v19, v14, v19, vcc
  09f4: v_floor_f32_e32 v11, v11
  09f8: v_cndmask_b32_e32 v9, v9, v16, vcc
  09fc: v_cndmask_b32_e32 v20, v15, v20, vcc
  0a00: v_add_f32_e32 v12, 0.5, v8
  0a04: v_cndmask_b32_e32 v10, v10, v17, vcc
  0a08: v_add_f32_e32 v14, 0.5, v11
  0a0c: v_rcp_f32_e32 v25, s40
  0a10: s_load_dwordx4 s[24:27], s[4:5], 0xe0
  0a18: v_fma_f32 v13, s40, v36, -v12
  0a20: s_load_dwordx8 s[0:7], s[56:57], 96
  0a28: v_fma_f32 v15, s41, v35, -v14
  0a30: s_movk_i32 s72, 0x92
  0a34: s_mov_b32 s73, 0xc00000
  0a3c: v_mul_legacy_f32_e32 v16, v13, v13
  0a40: v_fma_f32 v17, v13, v13, -v13
  0a48: v_mul_legacy_f32_e32 v23, 0.5, v13
  0a4c: v_mul_legacy_f32_e32 v27, v15, v15
  0a50: v_fma_f32 v30, v15, v15, -v15
  0a58: v_fma_f32 v28, v13, v16, v13 div:2
  0a60: v_mul_legacy_f32_e32 v34, 0.5, v15
  0a64: s_mov_b32 s74, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0a6c: s_mov_b32 s75, 0
  0a70: s_load_dwordx8 s[8:15], s[56:57], 0xa0
  0a78: v_fma_f32 v28, v13, v13, -v28
  0a80: v_mul_legacy_f32_e32 v13, v16, v13
  0a84: v_mul_legacy_f32_e32 v16, 0x40200000, v16            ; 0x40200000=2.5f
  0a8c: s_movk_i32 s20, 0x92
  0a90: s_mov_b32 s21, 0xc00000
  0a98: s_brev_b32 s22, 40
  0a9c: s_mov_b32 s23, 0
  0aa0: v_fma_f32 v13, 0x3fc00000, v13, -v16                 ; 0x3fc00000=1.5f
  0aac: v_fma_f32 v16, v15, v27, v15 div:2
  0ab4: s_waitcnt lgkmcnt(0)
  0ab8: s_buffer_load_dword s24, s[24:27], null
  0ac0: s_mov_b32 s42, 0x3fc00000                            ; 0x3fc00000=1.5f
  0ac8: v_add_f32_e32 v13, 1.0, v13
  0acc: v_fma_f32 v29, v15, v15, -v16
  0ad4: v_mul_legacy_f32_e32 v15, v27, v15
  0ad8: v_mul_legacy_f32_e32 v16, 0x40200000, v27            ; 0x40200000=2.5f
  0ae0: v_fma_f32 v15, 0x3fc00000, v15, -v16                 ; 0x3fc00000=1.5f
  0aec: v_fma_f32 v16, -v23, v17, 1.0
  0af4: v_mul_legacy_f32_e32 v23, v23, v17
  0af8: v_add_f32_e32 v15, 1.0, v15
  0afc: v_sub_f32_e32 v27, v16, v28
  0b00: v_fma_f32 v16, -v34, v30, 1.0
  0b08: v_sub_f32_e32 v13, v27, v13
  0b0c: v_sub_f32_e32 v35, v16, v29
  0b10: v_rcp_f32_e32 v16, v27
  0b14: v_sub_f32_e32 v15, v35, v15
  0b18: v_mul_legacy_f32_e32 v28, v35, v28
  0b1c: v_mul_legacy_f32_e32 v38, v35, v23
  0b20: v_fmac_f32_e32 v12, v13, v16
  0b24: v_rcp_f32_e32 v13, v35
  0b28: v_mul_legacy_f32_e32 v16, v27, v29
  0b2c: v_fmac_f32_e32 v29, v34, v30
  0b30: v_mul_legacy_f32_e32 v17, v12, v25
  0b34: v_rcp_f32_e32 v12, s41
  0b38: v_fmac_f32_e32 v14, v15, v13
  0b3c: v_add_f32_e32 v13, -0.5, v11
  0b40: v_add_f32_e32 v11, 0x40200000, v11                   ; 0x40200000=2.5f
  0b48: v_mul_legacy_f32_e32 v15, v14, v12
  0b4c: v_mul_legacy_f32_e32 v13, v13, v12
  0b50: v_mul_legacy_f32_e32 v36, v11, v12
  0b54: v_add_f32_e32 v11, -0.5, v8
  0b58: v_mul_legacy_f32_e32 v12, v34, v30
  0b5c: v_add_f32_e32 v8, 0x40200000, v8                     ; 0x40200000=2.5f
  0b64: v_mul_legacy_f32_e32 v14, v11, v25
  0b68: v_mul_legacy_f32_e32 v37, v27, v12
  0b6c: image_sample_lz v[11:13], [v17,v13], s[0:7], s[72:75] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0b78: v_mul_legacy_f32_e32 v8, v8, v25
  0b7c: v_mul_legacy_f32_e32 v25, v35, v27
  0b80: s_waitcnt vmcnt(0)
  0b84: v_mul_legacy_f32_e32 v39, v12, v16
  0b88: v_mul_legacy_f32_e32 v41, v13, v16
  0b8c: image_sample_lz v[12:14], v[14:15], s[0:7], s[72:75] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0b94: v_mul_legacy_f32_e32 v40, v11, v16
  0b98: s_waitcnt vmcnt(0)
  0b9c: v_fmac_f32_e32 v39, v13, v28
  0ba0: v_fmac_f32_e32 v40, v12, v28
  0ba4: v_fmac_f32_e32 v41, v14, v28
  0ba8: image_sample_lz v[11:13], [v8,v15], s[0:7], s[72:75] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0bb4: image_sample_lz v[14:16], [v17,v15], s[0:7], s[72:75] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0bc0: v_mul_legacy_f32_e32 v8, v32, v32
  0bc4: v_fmac_f32_e32 v8, v31, v31
  0bc8: v_sqrt_f32_e32 v8, v8
  0bcc: v_mul_legacy_f32_e64 v8, 0x3dcccccd, v8 clamp        ; 0x3dcccccd=0.1f
  0bd8: s_waitcnt vmcnt(0)
  0bdc: v_fmac_f32_e32 v39, v15, v25
  0be0: v_fmac_f32_e32 v41, v16, v25
  0be4: v_fmac_f32_e32 v40, v14, v25
  0be8: image_sample_lz v[15:17], [v17,v36], s[0:7], s[72:75] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0bf4: v_nop
  0bf8: s_mov_b32 s0, 0xbd4cccd0                             ; 0xbd4cccd0=-0.05000001f
  0c00: v_fmac_f32_e32 v39, v12, v38
  0c04: v_fmac_f32_e32 v41, v13, v38
  0c08: v_fmac_f32_e32 v40, v11, v38
  0c0c: image_gather4_lz v[11:14], [v0,v33], s[8:15], s[20:23] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0c18: s_mov_b32 s1, 0x3d4cccd0                             ; 0x3d4cccd0=0.05000001f
  0c20: s_waitcnt vmcnt(1)
  0c24: v_fmac_f32_e32 v41, v17, v37
  0c28: v_fma_f32 v17, v27, v29, v28
  0c30: v_fmac_f32_e32 v40, v15, v37
  0c34: v_fmac_f32_e32 v39, v16, v37
  0c38: s_waitcnt vmcnt(0)
  0c3c: v_max3_f32 v0, v11, v12, v13
  0c44: v_rcp_f32_e32 v12, v26
  0c48: v_fmac_f32_e32 v17, v35, v27
  0c4c: v_max_f32_e32 v0, v0, v14
  0c50: v_fmac_f32_e32 v17, v35, v23
  0c54: v_mul_legacy_f32_e32 v13, v12, v22
  0c58: v_mul_legacy_f32_e32 v15, v13, v13
  0c5c: v_fma_f32 v14, v12, v18, -v15
  0c64: v_rcp_f32_e32 v18, v17
  0c68: v_sqrt_f32_e64 v14, |v14|
  0c70: v_mul_legacy_f32_e32 v15, v39, v18
  0c74: v_mul_legacy_f32_e32 v16, v40, v18
  0c78: v_mul_legacy_f32_e32 v11, v41, v18
  0c7c: s_waitcnt lgkmcnt(0)
  0c80: v_mul_legacy_f32_e32 v15, s24, v15
  0c84: v_mul_legacy_f32_e32 v18, s24, v16
  0c88: v_mul_legacy_f32_e32 v11, s24, v11
  0c8c: v_mul_legacy_f32_e32 v17, 0x3f372474, v15            ; 0x3f372474=0.7154f
  0c94: v_fmac_f32_e32 v17, 0x3e59999a, v18                  ; 0x3e59999a=0.2125f
  0c9c: v_fmac_f32_e32 v17, 0x3d93a92a, v11                  ; 0x3d93a92a=0.0721f
  0ca4: v_fma_f32 v4, v17, v4, 1.0
  0cac: v_fma_f32 v17, 0xbf400000, v8, s42                   ; 0xbf400000=-0.75f
  0cb8: v_rcp_f32_e32 v4, v4
  0cbc: v_mul_legacy_f32_e32 v23, v14, v17
  0cc0: v_fmac_f32_e32 v13, v14, v17
  0cc4: v_fma_f32 v14, v12, v22, -v23
  0ccc: v_mul_legacy_f32_e32 v16, v18, v4
  0cd0: v_mul_legacy_f32_e32 v15, v15, v4
  0cd4: v_med3_f32 v13, v16, v14, v13
  0cdc: v_mul_legacy_f32_e32 v14, v12, v21
  0ce0: v_mul_legacy_f32_e32 v18, v14, v14
  0ce4: v_fma_f32 v16, v12, v19, -v18
  0cec: v_mul_legacy_f32_e32 v18, v12, v1
  0cf0: v_sqrt_f32_e64 v16, |v16|
  0cf8: v_mul_legacy_f32_e32 v19, v16, v17
  0cfc: v_fmac_f32_e32 v14, v16, v17
  0d00: v_fma_f32 v16, v12, v21, -v19
  0d08: v_med3_f32 v14, v15, v16, v14
  0d10: v_mul_legacy_f32_e32 v15, v12, v24
  0d14: v_mul_legacy_f32_e32 v19, v15, v15
  0d18: v_fma_f32 v16, v12, v20, -v19
  0d20: v_mul_legacy_f32_e32 v19, v18, v18
  0d24: v_sqrt_f32_e64 v16, |v16|
  0d2c: v_fma_f32 v9, v12, v9, -v19
  0d34: v_sqrt_f32_e64 v19, |v9|
  0d3c: v_mul_legacy_f32_e32 v23, v16, v17
  0d40: v_fmac_f32_e32 v15, v16, v17
  0d44: v_fma_f32 v16, v12, v24, -v23
  0d4c: v_fmac_f32_e32 v18, v19, v17
  0d50: v_mul_legacy_f32_e32 v19, v19, v17
  0d54: v_mul_legacy_f32_e32 v17, v11, v4
  0d58: v_sub_f32_e32 v11, v13, v10
  0d5c: v_fma_f32 v9, v12, v1, -v19
  0d64: v_med3_f32 v17, v17, v16, v15
  0d6c: v_fma_f32 v12, v8, s0, 0x3f733333                    ; 0x3f733333=0.95f
  0d78: v_fma_f32 v19, v8, s1, 0xbf333333                    ; 0xbf333333=-0.7f
  0d84: v_sub_f32_e32 v15, v14, v6
  0d88: v_med3_f32 v4, v4, v9, v18
  0d90: v_sub_f32_e32 v9, v17, v7
  0d94: v_fmac_f32_e32 v12, v0, v19
  0d98: v_sub_f32_e32 v19, v4, v5
  0d9c: v_fmac_f32_e32 v10, v11, v12
  0da0: v_fmac_f32_e32 v6, v15, v12
  0da4: v_fmac_f32_e32 v7, v9, v12
  0da8: v_fmac_f32_e32 v5, v19, v12
  0dac: s_nop 0
L_0db0:
  0db0: s_andn2_b64 exec, s[30:31], exec
  0db4: v_rcp_f32_e32 v11, v26
  0db8: v_mul_legacy_f32_e32 v10, v22, v11
  0dbc: v_mul_legacy_f32_e32 v6, v21, v11
  0dc0: v_mul_legacy_f32_e32 v7, v24, v11
  0dc4: v_mul_legacy_f32_e32 v5, v1, v11
  0dc8: s_mov_b64 exec, s[30:31]
L_0dcc:
  0dcc: s_andn2_b64 exec, s[28:29], exec
  0dd0: v_rcp_f32_e32 v11, v26
  0dd4: v_mul_legacy_f32_e32 v10, v22, v11
  0dd8: v_mul_legacy_f32_e32 v6, v21, v11
  0ddc: v_mul_legacy_f32_e32 v7, v24, v11
  0de0: v_mul_legacy_f32_e32 v5, v1, v11
  0de4: s_mov_b64 exec, s[28:29]
  0de8: s_buffer_load_dword s0, s[36:39], 4
  0df0: s_buffer_load_dword s1, s[32:35], 24
  0df8: v_rcp_f32_e32 v0, v5
  0dfc: v_mul_legacy_f32_e32 v5, v6, v0
  0e00: v_mul_legacy_f32_e32 v1, v10, v0
  0e04: v_mul_legacy_f32_e32 v0, v7, v0
  0e08: s_waitcnt lgkmcnt(0)
  0e0c: v_mul_legacy_f32_e32 v4, s0, v1
  0e10: v_mul_legacy_f32_e32 v5, s0, v5
  0e14: v_mul_legacy_f32_e32 v6, s0, v0
  0e18: s_cmp_eq_u32 s1, 0
  0e1c: s_cbranch_scc1 39                                    ; -> L_0ebc
  0e20: v_med3_f32 v0, v4, 0, 0x477f8000                     ; 0x477f8000=65408f
  0e2c: v_med3_f32 v1, v5, 0, 0x477f8000                     ; 0x477f8000=65408f
  0e38: v_med3_f32 v4, v6, 0, 0x477f8000                     ; 0x477f8000=65408f
  0e44: s_load_dwordx8 s[0:7], s[56:57], 0x120
  0e4c: v_max3_f32 v5, 0x37800000, v0, v1                    ; 0x37800000=1.525879e-05f
  0e58: v_max_f32_e32 v5, v5, v4
  0e5c: v_add_nc_u32_e32 v5, 0x7804000, v5
  0e64: v_and_b32_e32 v7, 0x7f800000, v5
  0e6c: v_add_f32_e32 v1, v7, v1
  0e70: v_add_f32_e32 v4, v7, v4
  0e74: v_lshl_add_u32 v6, v7, 4, 0x10000000                 ; 0x10000000=f16(0,0.00048828)
  0e80: v_add_f32_e32 v0, v7, v0
  0e84: v_lshlrev_b32_e32 v1, 9, v1
  0e88: v_lshl_or_b32 v4, v4, 18, v6
  0e90: v_and_b32_e32 v7, 0x1ff, v0
  0e98: v_or3_b32 v4, v4, v1, v7
  0ea0: v_mov_b32_e32 v5, v4
  0ea4: v_mov_b32_e32 v6, v4
  0ea8: v_mov_b32_e32 v7, v4
  0eac: s_waitcnt lgkmcnt(0)
  0eb0: image_store v[4:7], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0eb8: s_endpgm
L_0ebc:
  0ebc: s_load_dwordx8 s[0:7], s[56:57], 0xe0
  0ec4: v_mov_b32_e32 v7, 0
  0ec8: s_waitcnt lgkmcnt(0)
  0ecc: image_store v[4:7], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0ed4: s_endpgm
