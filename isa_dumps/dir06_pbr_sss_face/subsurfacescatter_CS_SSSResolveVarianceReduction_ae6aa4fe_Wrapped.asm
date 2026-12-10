; ============================================================================
; SHADER: subsurfacescatter:CS_SSSResolveVarianceReduction_ae6aa4fe_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x1b7c (6676B, header) | INSNS: 1312 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (26 entries):
;   sampler root=immediate_sampler slot=17 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x068 (104) reg=212 stride=4 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0a8 (168) reg= 90 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0b0 (176) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c0 (192) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x168 (360) reg= 93 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1e8 (488) reg= 94 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x248 (584) reg=203 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x298 (664) reg=143 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2f0 (752) reg=205 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x368 (872) reg=210 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x370 (880) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x3e8 (1000) reg=206 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x448 (1096) reg= 50 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x4f0 (1264) reg=207 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x520 (1312) reg=142 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x570 (1392) reg=  5 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x588 (1416) reg= 13 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=241 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=251 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=240 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=250 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 17 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg= 26 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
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
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=152 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=257 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=128 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=258 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=259 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=241 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=244 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=242 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=240 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=250 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=18 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=251 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s76, s5
  0008: s_mov_b32 s77, 0
  000c: v_lshl_add_u32 v0, s6, 3, v0
  0014: s_load_dwordx4 s[68:71], s[76:77], null
  001c: v_lshl_add_u32 v1, s7, 3, v1
  0024: v_mov_b32_e32 v11, 0
  0028: v_mov_b32_e32 v8, 0
  002c: v_cvt_f32_u32_e32 v46, v0
  0030: v_cvt_f32_u32_e32 v20, v1
  0034: v_mov_b32_e32 v12, v11
  0038: v_mov_b32_e32 v19, v11
  003c: s_waitcnt lgkmcnt(0)
  0040: s_buffer_load_dwordx4 s[64:67], s[68:71], 68
  0048: s_waitcnt lgkmcnt(0)
  004c: v_cmp_gt_f32_e32 vcc_lo, s64, v46
  0050: v_cmp_gt_f32_e64 s0, s65, v20
  0058: s_and_b32 s0, vcc_lo, s0
  005c: s_and_saveexec_b32 s78, s0
  0060: s_cbranch_execz 0x65c                                ; -> L_19d4
  0064: s_mov_b32 s5, 0
  0068: s_load_dwordx8 s[8:15], s[76:77], 32
  0070: s_load_dwordx4 s[72:75], s[4:5], 0x300
  0078: s_load_dwordx8 s[32:39], s[4:5], 0xda0
  0080: s_load_dwordx8 s[16:23], s[4:5], 0x920
  0088: s_load_dwordx8 s[56:63], s[4:5], 0xbc0
  0090: s_load_dwordx8 s[40:47], s[4:5], 0x7a0
  0098: s_load_dwordx8 s[24:31], s[4:5], 0xfa0
  00a0: s_load_dwordx8 s[48:55], s[4:5], 0xdc0
  00a8: v_lshrrev_b32_e32 v2, 4, v1
  00ac: v_and_b32_e32 v12, 15, v1
  00b0: v_lshlrev_b32_e64 v12, v12, 1
  00b8: s_waitcnt lgkmcnt(0)
  00bc: s_buffer_load_dwordx2 s[0:1], s[72:75], 0x384
  00c4: image_load v[5:8], v[0:1], s[16:23] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00cc: image_load v[14:17], v[0:1], s[56:63] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00d4: v_nop
  00d8: s_load_dwordx4 s[60:63], s[4:5], 0x2c0
  00e0: s_waitcnt lgkmcnt(0)
  00e4: s_add_i32 s0, s0, -1
  00e8: s_add_i32 s1, s1, -1
  00ec: v_min_u32_e32 v3, s0, v0
  00f0: v_min_u32_e32 v4, s1, v2
  00f4: v_cvt_f32_i32_e32 v2, v1
  00f8: s_mov_b32 s1, exec_lo
  00fc: image_load v11, v[3:4], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0104: image_load v19, v[0:1], s[48:55] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  010c: image_load v[23:24], v[0:1], s[24:31] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  0114: v_nop
  0118: s_buffer_load_dwordx4 s[48:51], s[68:71], 16
  0120: s_buffer_load_dwordx4 s[52:55], s[68:71], 28
  0128: s_buffer_load_dwordx4 s[56:59], s[68:71], 40
  0130: v_add_f32_e32 v10, 0.5, v2
  0134: v_cvt_f32_i32_e32 v3, v0
  0138: s_load_dwordx8 s[24:31], s[4:5], 0x13c0
  0140: v_add_f32_e32 v2, v10, v10
  0144: v_add_f32_e32 v9, 0.5, v3
  0148: v_fma_f32 v2, -v2, s67, 1.0
  0150: v_add_f32_e32 v3, v9, v9
  0154: v_fma_f32 v13, v3, s66, -1.0
  015c: s_waitcnt lgkmcnt(0)
  0160: v_fma_f32 v3, s49, v2, s50
  0168: v_fma_f32 v4, s53, v2, s54
  0170: v_fma_f32 v2, s57, v2, s58
  0178: v_fmac_f32_e32 v3, s48, v13
  017c: v_fmac_f32_e32 v4, s52, v13
  0180: v_fmac_f32_e32 v2, s56, v13
  0184: s_waitcnt vmcnt(4)
  0188: v_mul_legacy_f32_e32 v8, 0x437f0000, v8              ; 0x437f0000=255f
  0190: s_waitcnt vmcnt(3)
  0194: v_mul_legacy_f32_e32 v31, v14, v14
  0198: v_mul_legacy_f32_e32 v21, v15, v15
  019c: v_mul_legacy_f32_e32 v25, v16, v16
  01a0: v_fma_f32 v26, -v16, v16, 2.0
  01a8: v_fma_f32 v14, -v14, v14, 2.0
  01b0: v_cvt_u32_f32_e32 v27, v8
  01b4: v_fma_f32 v15, -v15, v15, 2.0
  01bc: v_mul_legacy_f32_e32 v43, v25, v26
  01c0: v_mul_legacy_f32_e32 v8, v31, v14
  01c4: v_and_b32_e32 v14, 31, v27
  01c8: s_waitcnt vmcnt(2)
  01cc: v_and_b32_e32 v22, v11, v12
  01d0: v_mul_legacy_f32_e32 v11, v21, v15
  01d4: v_mov_b32_e32 v15, 0
  01d8: v_cmp_ne_u32_e64 s0, 0, v22
  01e0: v_cmpx_ne_u32_e32 0, v14
  01e4: s_cbranch_execz 0x81                                 ; -> L_03ec
  01e8: v_mov_b32_e32 v15, 1
  01ec: s_mov_b32 s2, exec_lo
  01f0: v_cmpx_ne_u32_e32 1, v14
  01f4: s_cbranch_execz 0x7d                                 ; -> L_03ec
  01f8: v_mov_b32_e32 v15, 4
  01fc: s_mov_b32 s3, exec_lo
  0200: v_cmpx_ne_u32_e32 2, v14
  0204: s_cbranch_execz 0x79                                 ; -> L_03ec
  0208: v_mov_b32_e32 v15, 2
  020c: s_mov_b32 s6, exec_lo
  0210: v_cmpx_ne_u32_e32 3, v14
  0214: s_cbranch_execz 0x75                                 ; -> L_03ec
  0218: v_mov_b32_e32 v15, 64
  021c: s_mov_b32 s7, exec_lo
  0220: v_cmpx_ne_u32_e32 4, v14
  0224: s_cbranch_execz 0x71                                 ; -> L_03ec
  0228: v_mov_b32_e32 v15, 16
  022c: s_mov_b32 s40, exec_lo
  0230: v_cmpx_ne_u32_e32 5, v14
  0234: s_cbranch_execz 0x6d                                 ; -> L_03ec
  0238: v_mov_b32_e32 v15, 0x80
  0240: s_mov_b32 s41, exec_lo
  0244: v_cmpx_ne_u32_e32 6, v14
  0248: s_cbranch_execz 0x68                                 ; -> L_03ec
  024c: v_mov_b32_e32 v15, 8
  0250: s_mov_b32 s42, exec_lo
  0254: v_cmpx_ne_u32_e32 7, v14
  0258: s_cbranch_execz 0x64                                 ; -> L_03ec
  025c: v_mov_b32_e32 v15, 0x1000
  0264: s_mov_b32 s43, exec_lo
  0268: v_cmpx_ne_u32_e32 8, v14
  026c: s_cbranch_execz 95                                   ; -> L_03ec
  0270: v_mov_b32_e32 v15, 0x200
  0278: s_mov_b32 s44, exec_lo
  027c: v_cmpx_ne_u32_e32 9, v14
  0280: s_cbranch_execz 90                                   ; -> L_03ec
  0284: v_mov_b32_e32 v15, 0x4000
  028c: s_mov_b32 s45, exec_lo
  0290: v_cmpx_ne_u32_e32 10, v14
  0294: s_cbranch_execz 85                                   ; -> L_03ec
  0298: v_mov_b32_e32 v15, 0x8000
  02a0: s_mov_b32 s46, exec_lo
  02a4: v_cmpx_ne_u32_e32 11, v14
  02a8: s_cbranch_execz 80                                   ; -> L_03ec
  02ac: v_mov_b32_e32 v15, 0x18000
  02b4: s_mov_b32 s47, exec_lo
  02b8: v_cmpx_ne_u32_e32 12, v14
  02bc: s_cbranch_execz 75                                   ; -> L_03ec
  02c0: v_mov_b32_e32 v15, 0x40000
  02c8: s_mov_b32 s51, exec_lo
  02cc: v_cmpx_ne_u32_e32 28, v14
  02d0: s_cbranch_execz 70                                   ; -> L_03ec
  02d4: v_mov_b32_e32 v15, 0x2020
  02dc: s_mov_b32 s55, exec_lo
  02e0: v_cmpx_ne_u32_e32 29, v14
  02e4: s_cbranch_execz 65                                   ; -> L_03ec
  02e8: v_mov_b32_e32 v15, 5
  02ec: s_mov_b32 s59, exec_lo
  02f0: v_cmpx_ne_u32_e32 13, v14
  02f4: s_cbranch_execz 61                                   ; -> L_03ec
  02f8: v_mov_b32_e32 v15, 0x8001
  0300: s_mov_b32 s79, exec_lo
  0304: v_cmpx_ne_u32_e32 14, v14
  0308: s_cbranch_execz 56                                   ; -> L_03ec
  030c: v_mov_b32_e32 v15, 0x18001
  0314: s_mov_b32 s80, exec_lo
  0318: v_cmpx_ne_u32_e32 15, v14
  031c: s_cbranch_execz 51                                   ; -> L_03ec
  0320: v_mov_b32_e32 v15, 3
  0324: s_mov_b32 s81, exec_lo
  0328: v_cmpx_ne_u32_e32 16, v14
  032c: s_cbranch_execz 47                                   ; -> L_03ec
  0330: v_mov_b32_e32 v15, 0x1001
  0338: s_mov_b32 s82, exec_lo
  033c: v_cmpx_ne_u32_e32 17, v14
  0340: s_cbranch_execz 42                                   ; -> L_03ec
  0344: v_mov_b32_e32 v15, 12
  0348: s_mov_b32 s83, exec_lo
  034c: v_cmpx_ne_u32_e32 18, v14
  0350: s_cbranch_execz 38                                   ; -> L_03ec
  0354: v_mov_b32_e32 v15, 44
  0358: s_mov_b32 s84, exec_lo
  035c: v_cmpx_ne_u32_e32 19, v14
  0360: s_cbranch_execz 34                                   ; -> L_03ec
  0364: v_mov_b32_e32 v15, 10
  0368: s_mov_b32 s85, exec_lo
  036c: v_cmpx_ne_u32_e32 20, v14
  0370: s_cbranch_execz 30                                   ; -> L_03ec
  0374: v_mov_b32_e32 v15, 0x422
  037c: s_mov_b32 s86, exec_lo
  0380: v_cmpx_ne_u32_e32 21, v14
  0384: s_cbranch_execz 25                                   ; -> L_03ec
  0388: v_mov_b32_e32 v15, 0x622
  0390: s_mov_b32 s87, exec_lo
  0394: v_cmpx_ne_u32_e32 22, v14
  0398: s_cbranch_execz 20                                   ; -> L_03ec
  039c: v_mov_b32_e32 v15, 0x240
  03a4: s_mov_b32 s88, exec_lo
  03a8: v_cmpx_ne_u32_e32 23, v14
  03ac: s_cbranch_execz 15                                   ; -> L_03ec
  03b0: v_mov_b32_e32 v15, 0x8040
  03b8: s_mov_b32 s89, exec_lo
  03bc: v_cmpx_ne_u32_e32 24, v14
  03c0: v_mov_b32_e32 v15, 0x8200
  03c8: s_mov_b32 s90, exec_lo
  03cc: v_cmpx_ne_u32_e32 25, v14
  03d0: v_cmp_eq_u32_e32 vcc_lo, 27, v14
  03d4: v_cndmask_b32_e64 v15, 0, 0x21010, vcc_lo
  03e0: v_cmp_ne_u32_e32 vcc_lo, 26, v14
  03e4: v_cndmask_b32_e32 v15, 0x21000, v15, vcc_lo
L_03ec:
  03ec: s_mov_b32 exec_lo, s1
  03f0: s_nop 0
  03f4: s_nop 0
  03f8: image_load v21, v[0:1], s[32:39] dmask:0x8 dim:SQ_RSRC_IMG_2D unorm
  0400: s_buffer_load_dwordx4 s[68:71], s[68:71], null
  0408: v_mov_b32_e32 v18, 0
  040c: s_waitcnt vmcnt(1)
  0410: v_sub_f32_e32 v14, 1.0, v24
  0414: s_waitcnt lgkmcnt(0)
  0418: v_add_f32_e64 v25, s71, 1.0
  0420: v_sub_f32_e32 v13, v25, v19
  0424: v_rcp_f32_e32 v13, v13
  0428: v_mul_legacy_f32_e32 v13, s70, v13
  042c: s_waitcnt vmcnt(0)
  0430: v_sub_f32_e32 v21, 1.0, v21
  0434: s_and_saveexec_b32 s2, s0
  0438: s_cbranch_execz 59                                   ; -> L_0528
  043c: s_load_dwordx4 s[36:39], s[76:77], 0x120
  0444: s_load_dwordx4 s[32:35], s[4:5], 0x1620
  044c: v_mul_legacy_f32_e32 v18, v13, v2
  0450: s_waitcnt lgkmcnt(0)
  0454: s_buffer_load_dword s3, s[36:39], 0xc8
  045c: s_buffer_load_dword s1, s[32:35], 0x930
  0464: s_waitcnt lgkmcnt(0)
  0468: v_cmp_lg_f32_e64 s6, s1, -1.0
  0470: s_and_b32 vcc_lo, exec_lo, s6
  0474: s_cbranch_vccnz 2                                    ; -> L_0480
  0478: s_buffer_load_dword s1, s[32:35], 0x74c
L_0480:
  0480: s_load_dwordx8 s[32:39], s[4:5], 0x1480
  0488: s_load_dwordx8 s[40:47], s[4:5], 0xa60
  0490: s_waitcnt lgkmcnt(0)
  0494: v_mov_b32_e32 v24, s1
  0498: v_mov_b32_e32 v27, 0xc47a0000                        ; 0xc47a0000=-1000f
  04a0: image_load v26, v[0:1], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  04a8: image_load v28, v[0:1], s[40:47] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  04b0: s_waitcnt vmcnt(1)
  04b4: v_cmp_lt_f32_e32 vcc_lo, 0, v26
  04b8: s_waitcnt vmcnt(0)
  04bc: v_cmp_lt_f32_e64 s1, 0, v28
  04c4: s_or_b32 s1, vcc_lo, s1
  04c8: s_and_saveexec_b32 s1, s1
  04cc: s_cbranch_execz 13                                   ; -> L_0504
  04d0: s_mov_b32 s6, exec_lo
  04d4: v_cmpx_gt_f32_e32 v28, v26
  04d8: s_cbranch_execz 4                                    ; -> L_04ec
  04dc: s_buffer_load_dword s7, s[72:75], 0x370
  04e4: s_waitcnt lgkmcnt(0)
  04e8: v_mov_b32_e32 v27, s7
L_04ec:
  04ec: s_andn2_b32 exec_lo, s6, exec_lo
  04f0: v_sub_f32_e32 v25, v25, v26
  04f4: v_rcp_f32_e32 v25, v25
  04f8: v_mul_legacy_f32_e32 v25, s70, v25
  04fc: v_fma_f32 v27, v25, v2, -s3
L_0504:
  0504: s_mov_b32 exec_lo, s1
  0508: v_cmp_lg_f32_e32 vcc_lo, 0xc47a0000, v27             ; 0xc47a0000=-1000f
  0510: v_sub_f32_e32 v18, s3, v18
  0514: v_cndmask_b32_e32 v24, v24, v27, vcc_lo
  0518: v_add_f32_e32 v18, v18, v24
  051c: v_max3_f32 v18, v18, 0, 0x38d1b717                   ; 0x38d1b717=0.0001f
L_0528:
  0528: s_mov_b32 exec_lo, s2
  052c: v_and_b32_e32 v24, 0x80, v15
  0534: s_mov_b32 s6, exec_lo
  0538: v_cmpx_eq_u32_e32 0, v24
  053c: s_cbranch_execz 0x271                                ; -> L_0f04
  0540: s_nop 0
  0544: s_nop 0
  0548: s_nop 0
  054c: image_load v[26:29], v[0:1], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0554: v_and_b32_e32 v24, 0x2400, v15
  055c: s_mov_b32 s7, exec_lo
  0560: v_cmpx_eq_u32_e32 0, v24
  0564: s_cbranch_execz 0xe2                                 ; -> L_08f0
  0568: v_and_b32_e32 v19, 5, v15
  056c: s_mov_b32 s2, exec_lo
  0570: v_cmpx_eq_u32_e32 5, v19
  0574: s_cbranch_execz 8                                    ; -> L_0598
  0578: v_mov_b32_e32 v25, 0
  057c: v_mov_b32_e32 v24, 0
  0580: s_waitcnt vmcnt(0)
  0584: v_mov_b32_e32 v29, v15
  0588: v_mov_b32_e32 v23, v25
  058c: v_mov_b32_e32 v19, v24
  0590: v_mov_b32_e32 v35, v25
  0594: v_mov_b32_e32 v20, v25
L_0598:
  0598: s_andn2_b32 exec_lo, s2, exec_lo
  059c: s_cbranch_execz 0xd2                                 ; -> L_08e8
  05a0: v_and_b32_e32 v19, 0x8001, v15
  05a8: s_mov_b32 s3, exec_lo
  05ac: v_cmpx_eq_u32_e32 0x8001, v19
  05b4: s_cbranch_execz 8                                    ; -> L_05d8
  05b8: v_mov_b32_e32 v25, 0
  05bc: v_mov_b32_e32 v24, 0
  05c0: s_waitcnt vmcnt(0)
  05c4: v_mov_b32_e32 v29, v15
  05c8: v_mov_b32_e32 v23, v25
  05cc: v_mov_b32_e32 v19, v24
  05d0: v_mov_b32_e32 v35, v25
  05d4: v_mov_b32_e32 v20, v25
L_05d8:
  05d8: s_andn2_b32 exec_lo, s3, exec_lo
  05dc: s_cbranch_execz 0xc2                                 ; -> L_08e8
  05e0: v_and_b32_e32 v19, 3, v15
  05e4: s_mov_b32 s24, exec_lo
  05e8: v_cmpx_eq_u32_e32 3, v19
  05ec: s_cbranch_execz 8                                    ; -> L_0610
  05f0: v_mov_b32_e32 v25, 0
  05f4: v_mov_b32_e32 v24, 0
  05f8: s_waitcnt vmcnt(0)
  05fc: v_mov_b32_e32 v29, v15
  0600: v_mov_b32_e32 v23, v25
  0604: v_mov_b32_e32 v19, v24
  0608: v_mov_b32_e32 v35, v25
  060c: v_mov_b32_e32 v20, v25
L_0610:
  0610: s_andn2_b32 exec_lo, s24, exec_lo
  0614: s_cbranch_execz 0xb4                                 ; -> L_08e8
  0618: v_and_b32_e32 v19, 0x1001, v15
  0620: s_mov_b32 s25, exec_lo
  0624: v_cmpx_eq_u32_e32 0x1001, v19
  062c: s_cbranch_execz 8                                    ; -> L_0650
  0630: v_mov_b32_e32 v25, 0
  0634: v_mov_b32_e32 v24, 0
  0638: s_waitcnt vmcnt(0)
  063c: v_mov_b32_e32 v29, v15
  0640: v_mov_b32_e32 v23, v25
  0644: v_mov_b32_e32 v19, v24
  0648: v_mov_b32_e32 v35, v25
  064c: v_mov_b32_e32 v20, v25
L_0650:
  0650: s_andn2_b32 exec_lo, s25, exec_lo
  0654: s_cbranch_execz 0xa4                                 ; -> L_08e8
  0658: v_and_b32_e32 v19, 12, v15
  065c: s_mov_b32 s26, exec_lo
  0660: v_cmpx_eq_u32_e32 12, v19
  0664: s_cbranch_execz 0x68                                 ; -> L_0808
  0668: s_waitcnt vmcnt(0)
  066c: v_mul_legacy_f32_e32 v19, 0x437f0000, v28            ; 0x437f0000=255f
  0674: v_mul_legacy_f32_e32 v20, 0x437f0000, v29            ; 0x437f0000=255f
  067c: s_mov_b32 s1, exec_lo
  0680: v_cvt_u32_f32_e32 v19, v19
  0684: v_cvt_u32_f32_e32 v20, v20
  0688: v_lshl_add_u32 v19, v20, 8, v19
  0690: v_and_b32_e32 v20, 31, v19
  0694: v_bfe_u32 v22, v19, 5, 5
  069c: v_bfe_u32 v23, v19, 10, 5
  06a4: v_cvt_f32_ubyte0_e32 v20, v20
  06a8: v_cvt_f32_ubyte0_e32 v22, v22
  06ac: v_cvt_f32_ubyte0_e32 v23, v23
  06b0: v_mul_legacy_f32_e32 v29, 0x3d042108, v20            ; 0x3d042108=0.03225806f
  06b8: v_mul_legacy_f32_e32 v25, 0x3d042108, v22            ; 0x3d042108=0.03225806f
  06c0: v_mul_legacy_f32_e32 v24, 0x3d042108, v23            ; 0x3d042108=0.03225806f
  06c8: v_cmpx_lt_f32_e32 0x3d25aee6, v29                    ; 0x3d25aee6=0.04045f
  06d0: s_mov_b32 s27, 0x3cfa7b49                            ; 0x3cfa7b49=0.03057637f
  06d8: v_fma_f32 v20, v20, s27, 0x3d55891a                  ; 0x3d55891a=0.0521327f
  06e4: v_log_f32_e32 v20, v20
  06e8: v_mul_legacy_f32_e32 v20, 0x4019999a, v20            ; 0x4019999a=2.4f
  06f0: v_exp_f32_e32 v20, v20
  06f4: s_andn2_b32 exec_lo, s1, exec_lo
  06f8: v_mul_legacy_f32_e32 v20, 0x3b23a095, v20            ; 0x3b23a095=0.002496754f
  0700: s_mov_b32 exec_lo, s1
  0704: s_mov_b32 s1, exec_lo
  0708: v_cmpx_lt_f32_e32 0x3d25aee6, v25                    ; 0x3d25aee6=0.04045f
  0710: s_mov_b32 s27, 0x3cfa7b49                            ; 0x3cfa7b49=0.03057637f
  0718: v_fma_f32 v22, v22, s27, 0x3d55891a                  ; 0x3d55891a=0.0521327f
  0724: v_log_f32_e32 v22, v22
  0728: v_mul_legacy_f32_e32 v22, 0x4019999a, v22            ; 0x4019999a=2.4f
  0730: v_exp_f32_e32 v35, v22
  0734: s_andn2_b32 exec_lo, s1, exec_lo
  0738: v_mul_legacy_f32_e32 v35, 0x3b23a095, v22            ; 0x3b23a095=0.002496754f
  0740: s_mov_b32 exec_lo, s1
  0744: s_mov_b32 s1, exec_lo
  0748: v_cmpx_lt_f32_e32 0x3d25aee6, v24                    ; 0x3d25aee6=0.04045f
  0750: s_mov_b32 s27, 0x3cfa7b49                            ; 0x3cfa7b49=0.03057637f
  0758: v_fma_f32 v23, v23, s27, 0x3d55891a                  ; 0x3d55891a=0.0521327f
  0764: v_log_f32_e32 v23, v23
  0768: v_mul_legacy_f32_e32 v23, 0x4019999a, v23            ; 0x4019999a=2.4f
  0770: v_exp_f32_e32 v23, v23
  0774: s_andn2_b32 exec_lo, s1, exec_lo
  0778: v_mul_legacy_f32_e32 v23, 0x3b23a095, v23            ; 0x3b23a095=0.002496754f
  0780: s_mov_b32 exec_lo, s1
  0784: v_cmp_lt_u32_e32 vcc_lo, 0x7fff, v19
  078c: v_and_b32_e32 v24, 32, v15
  0790: s_mov_b32 s1, exec_lo
  0794: v_cndmask_b32_e64 v19, 0, 1, vcc_lo
  079c: v_cmpx_eq_u32_e32 0, v24
  07a0: v_mov_b32_e32 v30, v11
  07a4: v_mov_b32_e32 v31, v43
  07a8: v_mov_b32_e32 v24, 0
  07ac: v_mov_b32_e32 v25, 0
  07b0: s_andn2_b32 exec_lo, s1, exec_lo
  07b4: s_cbranch_execz 16                                   ; -> L_07f8
  07b8: s_and_saveexec_b32 s27, vcc_lo
  07bc: s_cbranch_execz 4                                    ; -> L_07d0
  07c0: s_buffer_load_dword s28, s[72:75], 0x5e0
  07c8: s_waitcnt lgkmcnt(0)
  07cc: v_mov_b32_e32 v24, s28
L_07d0:
  07d0: s_andn2_b32 exec_lo, s27, exec_lo
  07d4: s_cbranch_execz 4                                    ; -> L_07e8
  07d8: s_buffer_load_dword s28, s[72:75], 0x5e4
  07e0: s_waitcnt lgkmcnt(0)
  07e4: v_mov_b32_e32 v24, s28
L_07e8:
  07e8: s_mov_b32 exec_lo, s27
  07ec: v_mov_b32_e32 v25, v16
  07f0: v_mov_b32_e32 v31, v8
  07f4: v_mov_b32_e32 v30, v8
L_07f8:
  07f8: s_mov_b32 exec_lo, s1
  07fc: v_or_b32_e32 v16, 16, v15
  0800: v_cmp_lt_f32_e32 vcc_lo, 0, v17
  0804: v_cndmask_b32_e32 v29, v15, v16, vcc_lo
L_0808:
  0808: s_andn2_b32 exec_lo, s26, exec_lo
  080c: s_cbranch_execz 51                                   ; -> L_08dc
  0810: v_and_b32_e32 v16, 10, v15
  0814: s_mov_b32 s27, exec_lo
  0818: v_cmpx_eq_u32_e32 10, v16
  081c: s_cbranch_execz 10                                   ; -> L_0848
  0820: v_sqrt_f32_e32 v23, v7
  0824: v_or_b32_e32 v24, 16, v15
  0828: v_cmp_lt_f32_e32 vcc_lo, 0, v17
  082c: v_sqrt_f32_e32 v16, v5
  0830: v_sqrt_f32_e32 v19, v6
  0834: s_waitcnt vmcnt(0)
  0838: v_mul_legacy_f32_e32 v23, v23, v29
  083c: v_mul_legacy_f32_e32 v20, v16, v29
  0840: v_mul_legacy_f32_e32 v35, v19, v29
  0844: v_cndmask_b32_e32 v29, v15, v24, vcc_lo
L_0848:
  0848: s_andn2_b32 exec_lo, s27, exec_lo
  084c: s_cbranch_execz 29                                   ; -> L_08c4
  0850: v_mov_b32_e32 v23, 0
  0854: v_and_b32_e32 v16, 0x8040, v15
  085c: s_waitcnt vmcnt(0)
  0860: v_mov_b32_e32 v29, v15
  0864: s_mov_b32 s28, exec_lo
  0868: v_mov_b32_e32 v35, v23
  086c: v_mov_b32_e32 v20, v23
  0870: v_cmpx_ne_u32_e32 0x8040, v16
  0878: s_cbranch_execz 18                                   ; -> L_08c4
  087c: v_and_b32_e32 v16, 0x5211, v15
  0884: v_mov_b32_e32 v29, v15
  0888: s_mov_b32 s29, exec_lo
  088c: v_cmpx_eq_u32_e32 0, v16
  0890: v_cmp_ne_u32_e32 vcc_lo, 0, v15
  0894: v_cmp_lt_f32_e64 s1, 0, v17
  089c: v_or_b32_e32 v16, 16, v15
  08a0: s_and_b32 vcc_lo, s1, vcc_lo
  08a4: v_cndmask_b32_e32 v29, v15, v16, vcc_lo
  08a8: s_mov_b32 exec_lo, s29
  08ac: v_lshrrev_b32_e32 v16, 3, v29
  08b0: v_and_b32_e32 v16, 1, v16
  08b4: v_cmp_eq_u32_e32 vcc_lo, 1, v16
  08b8: v_cndmask_b32_e32 v20, 0, v26, vcc_lo
  08bc: v_cndmask_b32_e32 v35, 0, v27, vcc_lo
  08c0: v_cndmask_b32_e32 v23, 0, v28, vcc_lo
L_08c4:
  08c4: s_mov_b32 exec_lo, s27
  08c8: v_mov_b32_e32 v30, v11
  08cc: v_mov_b32_e32 v31, v43
  08d0: v_mov_b32_e32 v24, 0
  08d4: v_mov_b32_e32 v19, 0
  08d8: v_mov_b32_e32 v25, 0
L_08dc:
  08dc: s_mov_b32 exec_lo, s26
  08e0: v_mov_b32_e32 v43, v31
  08e4: v_mov_b32_e32 v11, v30
L_08e8:
  08e8: s_mov_b32 exec_lo, s2
  08ec: s_waitcnt vmcnt(0)
L_08f0:
  08f0: s_andn2_b32 exec_lo, s7, exec_lo
  08f4: s_cbranch_execz 0x17f                                ; -> L_0ef4
  08f8: s_load_dwordx4 s[24:27], s[4:5], 0x1a0
  0900: v_fma_f32 v16, s64, v20, v46
  0908: s_load_dwordx4 s[32:35], s[4:5], 0x15c0
  0910: v_and_b32_e32 v25, 0x2000, v15
  0918: v_cvt_u32_f32_e32 v16, v16
  091c: v_lshrrev_b32_e32 v24, 5, v16
  0920: v_lshlrev_b32_e64 v19, v16, 1
  0928: s_waitcnt lgkmcnt(0)
  092c: buffer_load_format_x v24, v24, s[24:27], 0 idxen
  0934: v_nop
  0938: s_mov_b32 s24, exec_lo
  093c: s_waitcnt vmcnt(0)
  0940: v_and_b32_e32 v37, v19, v24
  0944: v_cmpx_eq_u32_e32 0, v25
  0948: s_cbranch_execz 57                                   ; -> L_0a30
  094c: v_mov_b32_e32 v33, 0
  0950: v_lshrrev_b32_e32 v16, 10, v15
  0954: v_mov_b32_e32 v32, 0
  0958: v_mov_b32_e32 v29, v15
  095c: s_mov_b32 s25, exec_lo
  0960: v_mov_b32_e32 v30, v33
  0964: v_and_b32_e32 v34, 1, v16
  0968: v_mov_b32_e32 v24, v32
  096c: v_mov_b32_e32 v25, v33
  0970: v_mov_b32_e32 v16, v21
  0974: v_cmpx_eq_u32_e32 1, v34
  0978: s_cbranch_execz 44                                   ; -> L_0a2c
  097c: v_mul_legacy_f32_e32 v11, 0x437f0000, v27            ; 0x437f0000=255f
  0984: s_buffer_load_dwordx2 s[2:3], s[32:35], 48
  098c: v_mul_legacy_f32_e32 v12, 0x437f0000, v26            ; 0x437f0000=255f
  0994: s_buffer_load_dword s26, s[72:75], 0x5dc
  099c: v_or_b32_e32 v24, 1, v15
  09a0: v_cvt_u32_f32_e32 v11, v11
  09a4: v_mov_b32_e32 v43, v8
  09a8: v_cvt_u32_f32_e32 v12, v12
  09ac: v_mov_b32_e32 v33, v21
  09b0: v_lshlrev_b32_e32 v14, 8, v11
  09b4: v_and_b32_e32 v11, 8, v11
  09b8: v_cmp_eq_u32_e32 vcc_lo, 0, v11
  09bc: v_and_or_b32 v11, v14, 0x700, v12
  09c8: v_mul_legacy_f32_e32 v12, 0x437f0000, v23            ; 0x437f0000=255f
  09d0: v_or_b32_e32 v23, 0x805, v15
  09d8: v_sub_f32_e32 v14, 1.0, v17
  09dc: v_cndmask_b32_e32 v30, 0, v28, vcc_lo
  09e0: v_cmp_ne_u32_e32 vcc_lo, 0x7ff, v11
  09e8: v_cvt_u32_f32_e32 v16, v12
  09ec: s_waitcnt lgkmcnt(0)
  09f0: v_sub_f32_e64 v26, s3, s2
  09f8: v_mov_b32_e32 v11, v8
  09fc: v_cmp_lt_f32_e64 s1, 0x3ca0a0a1, v30                 ; 0x3ca0a0a1=0.01960784f
  0a08: v_sub_f32_e32 v25, 1.0, v30
  0a0c: v_bfe_u32 v32, v16, 6, 1
  0a14: v_fma_f32 v16, v26, v21, s2
  0a1c: s_and_b32 vcc_lo, s1, vcc_lo
  0a20: v_cndmask_b32_e32 v29, v24, v23, vcc_lo
  0a24: v_mov_b32_e32 v24, s26
  0a28: v_cndmask_b32_e32 v25, 1.0, v25, vcc_lo
L_0a2c:
  0a2c: s_mov_b32 exec_lo, s25
L_0a30:
  0a30: s_andn2_b32 exec_lo, s24, exec_lo
  0a34: s_cbranch_execz 34                                   ; -> L_0ac0
  0a38: v_mul_legacy_f32_e32 v14, 0x437f0000, v26            ; 0x437f0000=255f
  0a40: v_cmp_ne_u32_e32 vcc_lo, 0, v37
  0a44: v_mul_legacy_f32_e32 v25, v28, v28
  0a48: v_or_b32_e32 v29, 16, v15
  0a4c: v_mov_b32_e32 v32, 0
  0a50: v_cvt_u32_f32_e32 v14, v14
  0a54: v_cndmask_b32_e32 v16, 0, v21, vcc_lo
  0a58: s_mov_b32 s1, exec_lo
  0a5c: v_and_b32_e32 v24, 0x7f, v14
  0a64: v_and_or_b32 v14, v14, 0x80, v37
  0a70: v_cmpx_ne_u32_e32 0, v14
  0a74: v_mul_legacy_f32_e32 v14, 0x437f0000, v23            ; 0x437f0000=255f
  0a7c: v_cvt_u32_f32_e32 v14, v14
  0a80: v_bfe_u32 v32, v14, 6, 1
  0a88: s_mov_b32 exec_lo, s1
  0a8c: v_sub_f32_e32 v14, 1.0, v17
  0a90: v_mov_b32_e32 v33, 0
  0a94: s_and_saveexec_b32 s1, vcc_lo
  0a98: s_cbranch_execz 6                                    ; -> L_0ab4
  0a9c: s_buffer_load_dword s2, s[32:35], 52
  0aa4: v_mov_b32_e32 v33, v21
  0aa8: s_waitcnt lgkmcnt(0)
  0aac: v_mul_legacy_f32_e32 v15, s2, v16
  0ab0: v_mov_b32_e32 v21, v15
L_0ab4:
  0ab4: s_mov_b32 exec_lo, s1
  0ab8: v_mov_b32_e32 v30, 0
  0abc: v_mov_b32_e32 v16, v21
L_0ac0:
  0ac0: s_mov_b32 exec_lo, s24
  0ac4: v_and_b32_e32 v15, 0x400, v29
  0acc: s_mov_b32 s2, exec_lo
  0ad0: v_or_b32_e32 v21, v15, v37
  0ad4: v_cmpx_ne_u32_e32 0, v21
  0ad8: s_cbranch_execz 0xd7                                 ; -> L_0e38
  0adc: v_sub_f32_e32 v17, 1.0, v17
  0ae0: v_cmp_ne_u32_e32 vcc_lo, 0, v15
  0ae4: v_or_b32_e32 v21, v32, v22
  0ae8: s_mov_b32 s3, exec_lo
  0aec: v_cndmask_b32_e32 v14, v14, v17, vcc_lo
  0af0: v_cmpx_eq_u32_e32 0, v21
  0af4: s_cbranch_execz 0xd0                                 ; -> L_0e38
  0af8: v_log_f32_e32 v17, v33
  0afc: v_mul_legacy_f32_e32 v15, 0x403504f3, v13            ; 0x403504f3=2.828427f
  0b04: v_mul_legacy_f32_e32 v21, s68, v15
  0b08: v_mul_legacy_f32_e32 v15, s69, v15
  0b0c: v_mul_legacy_f32_e32 v17, 0x3e4ccccd, v17            ; 0x3e4ccccd=0.2f
  0b14: v_rcp_f32_e32 v21, v21
  0b18: v_rcp_f32_e32 v15, v15
  0b1c: v_exp_f32_e32 v17, v17
  0b20: v_mul_legacy_f32_e32 v19, 0x399d4952, v21            ; 0x399d4952=0.0003f
  0b28: v_mul_legacy_f32_e32 v15, 0x399d4952, v15            ; 0x399d4952=0.0003f
  0b30: v_mul_legacy_f32_e32 v21, v19, v17
  0b34: v_mul_legacy_f32_e32 v17, v15, v17
  0b38: v_mul_legacy_f32_e32 v44, s64, v21
  0b3c: v_mul_legacy_f32_e32 v17, s65, v17
  0b40: v_cmp_lt_f32_e32 vcc_lo, 0, v44
  0b44: v_cmp_lt_f32_e64 s1, 0, v17
  0b4c: s_and_b32 s1, vcc_lo, s1
  0b50: s_and_saveexec_b32 s1, s1
  0b54: s_cbranch_execz 0xb8                                 ; -> L_0e38
  0b58: s_load_dwordx8 s[24:31], s[4:5], 0x1120
  0b60: v_and_b32_e32 v21, 63, v0
  0b64: v_and_b32_e32 v22, 63, v1
  0b68: v_mov_b32_e32 v23, 0
  0b6c: v_add_f32_e64 v45, s64, -1.0
  0b74: s_waitcnt lgkmcnt(0)
  0b78: image_load v21, v[21:23], s[24:31] dmask:0x1 dim:SQ_RSRC_IMG_2D_ARRAY unorm
  0b80: v_nop
  0b84: s_buffer_load_dword s25, s[72:75], 0x5f0
  0b8c: s_mov_b32 s24, 0x19660d
  0b94: s_mov_b32 s28, 1
  0b98: s_waitcnt lgkmcnt(0)
  0b9c: s_mul_i32 s25, s25, s24
  0ba0: s_add_i32 s25, s25, 0x3c6ef35f                       ; 0x3c6ef35f=0.01458439f
  0ba8: s_waitcnt vmcnt(0)
  0bac: v_mul_legacy_f32_e32 v21, 0x41000000, v21            ; 0x41000000=8f
  0bb4: v_cvt_u32_f32_e32 v21, v21
  0bb8: v_add_nc_u32_e32 v21, s25, v21
  0bbc: v_mul_lo_u32 v21, v21, s24
  0bc4: v_add_nc_u32_e32 v21, 0x3c6ef35f, v21                ; 0x3c6ef35f=0.01458439f
  0bcc: v_mul_lo_u32 v22, v21, s24
  0bd4: v_lshrrev_b32_e32 v23, 16, v21
  0bd8: v_add_nc_u32_e32 v22, s25, v22
  0bdc: v_xor_b32_sdwa v22, v22, v22 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0be4: v_mul_lo_u32 v26, v22, s24
  0bec: v_xad_u32 v23, v23, v21, v26
  0bf4: v_add_f32_e64 v26, s65, -1.0
  0bfc: v_mul_lo_u32 v21, v23, s24
  0c04: v_add_nc_u32_e32 v21, v21, v22
  0c08: v_xor_b32_sdwa v22, v23, v23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:WORD_1
  0c10: v_xor_b32_sdwa v21, v21, v21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1 src1_sel:DWORD
  0c18: v_cvt_f32_u32_e32 v22, v22
  0c1c: v_mul_legacy_f32_e32 v22, 0x37800000, v22            ; 0x37800000=1.525879e-05f
  0c24: s_nop 0
L_0c28:
  0c28: v_cvt_f32_u32_e32 v27, s28
  0c2c: v_mov_b32_e32 v28, v22
  0c30: s_add_i32 s26, s28, 1
  0c34: s_brev_b32 s27, s28
  0c38: s_add_i32 s25, s28, 2
  0c3c: v_add_f32_e32 v27, 0.5, v27
  0c40: v_cvt_f32_u32_e32 v33, s25
  0c44: v_xor_b32_e32 v32, s27, v21
  0c48: v_mov_b32_e32 v38, v22
  0c4c: s_add_i32 s24, s28, 3
  0c50: v_fmac_f32_e32 v28, 0x3de38e39, v27                  ; 0x3de38e39=0.1111111f
  0c58: v_cvt_f32_u32_e32 v27, s26
  0c5c: s_brev_b32 s26, s26
  0c60: v_cvt_f32_u32_e32 v32, v32
  0c64: v_xor_b32_e32 v36, s26, v21
  0c68: v_fract_f32_e32 v28, v28
  0c6c: v_add_f32_e32 v27, 0.5, v27
  0c70: v_mov_b32_e32 v34, v22
  0c74: v_add_f32_e32 v33, 0.5, v33
  0c78: s_brev_b32 s25, s25
  0c7c: v_fma_f32 v19, 0x30000000, v32, -1.0                 ; 0x30000000=f16(0,0.125)
  0c88: v_fmac_f32_e32 v38, 0x3de38e39, v27                  ; 0x3de38e39=0.1111111f
  0c90: v_cvt_f32_u32_e32 v27, s24
  0c94: v_fma_f32 v15, v28, 2.0, -1.0
  0c9c: v_xor_b32_e32 v37, s25, v21
  0ca0: v_fmac_f32_e32 v34, 0x3de38e39, v33                  ; 0x3de38e39=0.1111111f
  0ca8: v_fract_f32_e32 v31, v38
  0cac: v_mov_b32_e32 v42, v22
  0cb0: v_add_f32_e32 v27, 0.5, v27
  0cb4: v_cvt_f32_u32_e32 v36, v36
  0cb8: s_brev_b32 s24, s24
  0cbc: v_fma_f32 v28, v15, v44, v46
  0cc4: v_fma_f32 v32, v19, v17, v20
  0ccc: v_fmac_f32_e32 v42, 0x3de38e39, v27                  ; 0x3de38e39=0.1111111f
  0cd4: v_fma_f32 v15, 0x30000000, v36, -1.0                 ; 0x30000000=f16(0,0.125)
  0ce0: v_xor_b32_e32 v27, s24, v21
  0ce4: v_fma_f32 v31, v31, 2.0, -1.0
  0cec: v_fract_f32_e32 v34, v34
  0cf0: v_cvt_f32_u32_e32 v37, v37
  0cf4: v_fma_f32 v36, v15, v17, v20
  0cfc: v_fract_f32_e32 v35, v42
  0d00: v_cvt_f32_u32_e32 v27, v27
  0d04: v_fma_f32 v41, v34, 2.0, -1.0
  0d0c: v_fma_f32 v15, 0x30000000, v37, -1.0                 ; 0x30000000=f16(0,0.125)
  0d18: v_med3_f32 v32, v32, 0, v26
  0d20: v_med3_f32 v28, v28, 0, v45
  0d28: v_fma_f32 v38, v31, v44, v46
  0d30: v_fma_f32 v27, 0x30000000, v27, -1.0                 ; 0x30000000=f16(0,0.125)
  0d3c: v_fma_f32 v37, v15, v17, v20
  0d44: v_cvt_i32_f32_e32 v40, v32
  0d48: v_cvt_i32_f32_e32 v39, v28
  0d4c: v_med3_f32 v28, v38, 0, v45
  0d54: v_fma_f32 v34, v41, v44, v46
  0d5c: v_med3_f32 v36, v36, 0, v26
  0d64: v_fma_f32 v35, v35, 2.0, -1.0
  0d6c: image_load v[31:33], v[39:40], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0d74: v_fma_f32 v27, v27, v17, v20
  0d7c: v_med3_f32 v37, v37, 0, v26
  0d84: v_cvt_i32_f32_e32 v40, v28
  0d88: v_cvt_i32_f32_e32 v41, v36
  0d8c: v_med3_f32 v38, v34, 0, v45
  0d94: v_fma_f32 v39, v35, v44, v46
  0d9c: v_cvt_i32_f32_e32 v42, v37
  0da0: v_med3_f32 v27, v27, 0, v26
  0da8: image_load v[34:36], v[40:41], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0db0: v_cvt_i32_f32_e32 v41, v38
  0db4: v_med3_f32 v40, v39, 0, v45
  0dbc: s_add_i32 s28, s28, 4
  0dc0: s_cmp_eq_u32 s28, 9
  0dc4: image_load v[37:39], v[41:42], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0dcc: v_cvt_i32_f32_e32 v40, v40
  0dd0: v_cvt_i32_f32_e32 v41, v27
  0dd4: image_load v[40:42], v[40:41], s[16:23] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  0ddc: s_waitcnt vmcnt(3)
  0de0: v_add_f32_e32 v5, v31, v5
  0de4: v_add_f32_e32 v6, v32, v6
  0de8: v_add_f32_e32 v7, v33, v7
  0dec: s_waitcnt vmcnt(2)
  0df0: v_add_f32_e32 v31, v34, v5
  0df4: v_add_f32_e32 v27, v35, v6
  0df8: v_add_f32_e32 v34, v36, v7
  0dfc: s_waitcnt vmcnt(1)
  0e00: v_add_f32_e32 v5, v37, v31
  0e04: v_add_f32_e32 v6, v38, v27
  0e08: v_add_f32_e32 v7, v39, v34
  0e0c: s_waitcnt vmcnt(0)
  0e10: v_add_f32_e32 v5, v40, v5
  0e14: v_add_f32_e32 v6, v41, v6
  0e18: v_add_f32_e32 v7, v42, v7
  0e1c: s_cbranch_scc0 -126                                  ; -> L_0c28
  0e20: v_mul_legacy_f32_e32 v5, 0x3de38e39, v5              ; 0x3de38e39=0.1111111f
  0e28: v_mul_legacy_f32_e32 v6, 0x3de38e39, v6              ; 0x3de38e39=0.1111111f
  0e30: v_mul_legacy_f32_e32 v7, 0x3de38e39, v7              ; 0x3de38e39=0.1111111f
L_0e38:
  0e38: s_mov_b32 exec_lo, s2
  0e3c: v_lshrrev_b32_e32 v15, 11, v29
  0e40: s_mov_b32 s1, exec_lo
  0e44: v_and_b32_e32 v15, 1, v15
  0e48: v_cmpx_eq_u32_e32 1, v15
  0e4c: s_cbranch_execz 35                                   ; -> L_0edc
  0e50: s_buffer_load_dword s2, s[32:35], 72
  0e58: v_mul_legacy_f32_e32 v22, 0x3f372474, v6             ; 0x3f372474=0.7154f
  0e60: v_sub_f32_e32 v19, v7, v8
  0e64: v_fmac_f32_e32 v22, 0x3e59999a, v5                   ; 0x3e59999a=0.2125f
  0e6c: v_fmac_f32_e32 v22, 0x3d93a92a, v7                   ; 0x3d93a92a=0.0721f
  0e74: v_add_f32_e32 v11, 0xbb03126f, v22                   ; 0xbb03126f=-0.002f
  0e7c: v_sub_f32_e32 v22, v5, v8
  0e80: s_waitcnt lgkmcnt(0)
  0e84: v_mul_legacy_f32_e32 v21, s2, v30
  0e88: v_mul_legacy_f32_e64 v17, 0x43a6aaab, v11 clamp      ; 0x43a6aaab=333.3333f
  0e94: v_sub_f32_e32 v11, v6, v8
  0e98: v_fma_f32 v20, -s2, v30, 1.0 clamp
  0ea0: v_fma_f32 v12, v21, v22, v8
  0ea8: v_mul_legacy_f32_e32 v5, v17, v5
  0eac: v_fma_f32 v11, v21, v11, v8
  0eb4: v_mul_legacy_f32_e32 v6, v17, v6
  0eb8: v_mul_legacy_f32_e32 v7, v17, v7
  0ebc: v_fmac_f32_e32 v8, v21, v19
  0ec0: v_mul_legacy_f32_e32 v15, v12, v17
  0ec4: v_mul_legacy_f32_e32 v5, v5, v20
  0ec8: v_mul_legacy_f32_e32 v6, v6, v20
  0ecc: v_mul_legacy_f32_e32 v7, v7, v20
  0ed0: v_mul_legacy_f32_e32 v43, v8, v17
  0ed4: v_mul_legacy_f32_e32 v11, v11, v17
  0ed8: v_mov_b32_e32 v8, v15
L_0edc:
  0edc: s_mov_b32 exec_lo, s1
  0ee0: v_mov_b32_e32 v23, 0
  0ee4: v_mov_b32_e32 v19, 0
  0ee8: v_mov_b32_e32 v21, v16
  0eec: v_mov_b32_e32 v35, v23
  0ef0: v_mov_b32_e32 v20, v23
L_0ef4:
  0ef4: s_mov_b32 exec_lo, s7
  0ef8: s_waitcnt vmcnt(0)
  0efc: v_mov_b32_e32 v27, 0
  0f00: v_mov_b32_e32 v15, v29
L_0f04:
  0f04: s_andn2_b32 exec_lo, s6, exec_lo
  0f08: v_mov_b32_e32 v11, 0x3bbf35ba                        ; 0x3bbf35ba=0.005835262f
  0f10: v_mov_b32_e32 v25, 0
  0f14: v_mov_b32_e32 v24, 0
  0f18: v_mul_legacy_f32_e64 v27, 0x41ac3006, v8 clamp       ; 0x41ac3006=21.52345f
  0f24: v_cndmask_b32_e64 v43, 0x3d3e4dd8, v11, s0           ; 0x3d3e4dd8=0.04646096f
  0f30: v_mov_b32_e32 v23, v25
  0f34: v_mov_b32_e32 v19, v24
  0f38: v_mov_b32_e32 v35, v25
  0f3c: v_mov_b32_e32 v20, v25
  0f40: v_mov_b32_e32 v11, v43
  0f44: v_mov_b32_e32 v8, v43
  0f48: s_mov_b32 exec_lo, s6
  0f4c: v_lshrrev_b32_e32 v16, 10, v15
  0f50: s_mov_b32 s1, exec_lo
  0f54: v_and_b32_e32 v16, 1, v16
  0f58: v_cmp_eq_u32_e32 vcc_lo, 1, v16
  0f5c: v_lshrrev_b32_e32 v16, 3, v15
  0f60: v_and_b32_e32 v28, 1, v16
  0f64: v_mov_b32_e32 v16, 1.0
  0f68: v_mov_b32_e32 v17, v16
  0f6c: v_mov_b32_e32 v31, v16
  0f70: v_cmpx_eq_u32_e32 1, v28
  0f74: s_cbranch_execz 29                                   ; -> L_0fec
  0f78: v_mul_legacy_f32_e32 v31, v20, v14
  0f7c: v_mul_legacy_f32_e32 v17, v35, v14
  0f80: v_mul_legacy_f32_e32 v16, v23, v14
  0f84: s_mov_b32 s2, exec_lo
  0f88: v_cmpx_ge_f32_e32 0, v18
  0f8c: s_cbranch_execz 23                                   ; -> L_0fec
  0f90: s_buffer_load_dword s0, s[60:63], 0x1f8
  0f98: s_mov_b32 s3, 0x3f010101                             ; 0x3f010101=0.5039216f
  0fa0: s_waitcnt lgkmcnt(0)
  0fa4: v_fma_mix_f32 v18, s3, 1.0, -s0 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0fac: v_rcp_f32_e32 v18, v18
  0fb0: v_and_b32_e32 v20, 0x7fffffff, v18
  0fb8: v_cmp_class_f32_e64 s0, v18, 0x204
  0fc4: v_cndmask_b32_e64 v18, v18, v20, s0
  0fcc: v_mul_legacy_f32_e64 v23, v18, v21 clamp
  0fd4: v_mul_legacy_f32_e32 v20, v23, v14
  0fd8: v_cndmask_b32_e32 v18, v23, v20, vcc_lo
  0fdc: v_sub_f32_e32 v18, 1.0, v18
  0fe0: v_mul_legacy_f32_e32 v31, v18, v31
  0fe4: v_mul_legacy_f32_e32 v17, v18, v17
  0fe8: v_mul_legacy_f32_e32 v16, v18, v16
L_0fec:
  0fec: s_mov_b32 exec_lo, s1
  0ff0: v_lshrrev_b32_e32 v18, 7, v15
  0ff4: s_mov_b32 s0, exec_lo
  0ff8: v_and_b32_e32 v18, 1, v18
  0ffc: v_cmpx_eq_u32_e32 1, v18
  1000: v_max_f32_e32 v18, 0.5, v27
  1004: v_mul_legacy_f32_e32 v8, v18, v8
  1008: v_mul_legacy_f32_e32 v11, v18, v11
  100c: v_mul_legacy_f32_e32 v43, v18, v43
  1010: s_mov_b32 exec_lo, s0
  1014: v_lshrrev_b32_e32 v18, 5, v15
  1018: v_cmp_gt_f32_e64 s0, 1.0, v14
  1020: v_and_b32_e32 v20, 0x7f7ff, v15
  1028: v_and_b32_e32 v18, 1, v18
  102c: s_and_b32 vcc_lo, s0, vcc_lo
  1030: s_mov_b32 s0, exec_lo
  1034: v_cndmask_b32_e32 v21, v15, v20, vcc_lo
  1038: v_cmp_eq_u32_e32 vcc_lo, 1, v18
  103c: v_and_b32_e32 v15, 12, v21
  1040: v_and_b32_e32 v22, 0x400, v21
  1048: v_cndmask_b32_e32 v18, 0, v24, vcc_lo
  104c: v_cndmask_b32_e32 v20, 0, v25, vcc_lo
  1050: v_cmpx_eq_u32_e32 12, v15
  1054: s_cbranch_execz 77                                   ; -> L_118c
  1058: v_max3_f32 v15, v8, v11, v43
  1060: v_mul_legacy_f32_e32 v28, 0x41c80000, v16            ; 0x41c80000=25f
  1068: v_mul_legacy_f32_e32 v24, 0x41c80000, v17            ; 0x41c80000=25f
  1070: s_mov_b32 s1, exec_lo
  1074: v_sub_f32_e64 v15, 1.0, v15 clamp
  107c: v_mul_legacy_f32_e64 v28, v28, v43 clamp
  1084: v_mul_legacy_f32_e64 v12, v24, v11 clamp
  108c: v_rcp_f32_e32 v32, v15
  1090: v_mul_legacy_f32_e32 v15, 0x41c80000, v31            ; 0x41c80000=25f
  1098: v_mul_legacy_f32_e64 v34, v15, v8 clamp
  10a0: v_mul_legacy_f32_e32 v38, v5, v32
  10a4: v_mul_legacy_f32_e32 v24, v6, v32
  10a8: v_mul_legacy_f32_e32 v26, v7, v32
  10ac: v_cmpx_ne_u32_e32 0, v19
  10b0: s_cbranch_execz 15                                   ; -> L_10f0
  10b4: v_mul_legacy_f32_e32 v33, 0x3f372474, v12            ; 0x3f372474=0.7154f
  10bc: s_buffer_load_dword s2, s[60:63], 0x140
  10c4: v_fmac_f32_e32 v33, 0x3e59999a, v34                  ; 0x3e59999a=0.2125f
  10cc: v_fmac_f32_e32 v33, 0x3d93a92a, v28                  ; 0x3d93a92a=0.0721f
  10d4: v_sub_f32_e32 v29, v33, v34
  10d8: v_sub_f32_e32 v30, v33, v12
  10dc: v_sub_f32_e32 v19, v33, v28
  10e0: s_waitcnt lgkmcnt(0)
  10e4: v_fmac_f32_e32 v34, s2, v29
  10e8: v_fmac_f32_e32 v12, s2, v30
  10ec: v_fmac_f32_e32 v28, s2, v19
L_10f0:
  10f0: s_mov_b32 exec_lo, s1
  10f4: v_and_b32_e32 v19, 0x2420, v21
  10fc: s_mov_b32 s1, exec_lo
  1100: v_cmpx_eq_u32_e32 32, v19
  1104: s_cbranch_execz 19                                   ; -> L_1154
  1108: v_max3_f32 v16, v31, v17, v16
  1110: v_sub_f32_e32 v26, v26, v7
  1114: v_sub_f32_e32 v19, v38, v5
  1118: v_mul_legacy_f32_e64 v16, 0x42055556, v16 clamp      ; 0x42055556=33.33334f
  1124: v_madak_f32 v17, -2.0, v16, 0x40400000               ; 0x40400000=3f
  112c: v_mul_legacy_f32_e32 v16, v16, v16
  1130: v_mul_legacy_f32_e32 v16, v16, v17
  1134: v_sub_f32_e32 v17, v24, v6
  1138: v_fmac_f32_e32 v7, v16, v26
  113c: v_fmac_f32_e32 v6, v16, v17
  1140: v_fmac_f32_e32 v5, v16, v19
  1144: v_mul_legacy_f32_e32 v14, v16, v14
  1148: v_mov_b32_e32 v26, v7
  114c: v_mov_b32_e32 v24, v6
  1150: v_mov_b32_e32 v38, v5
L_1154:
  1154: s_mov_b32 exec_lo, s1
  1158: v_sub_f32_e32 v5, v34, v8
  115c: v_sub_f32_e32 v17, v12, v11
  1160: v_sub_f32_e32 v25, v28, v43
  1164: v_fmac_f32_e32 v8, v14, v5
  1168: v_fmac_f32_e32 v11, v14, v17
  116c: v_fmac_f32_e32 v43, v14, v25
  1170: v_max3_f32 v5, v8, v11, v43
  1178: v_sub_f32_e64 v7, 1.0, v5 clamp
  1180: v_mul_legacy_f32_e32 v5, v7, v38
  1184: v_mul_legacy_f32_e32 v6, v7, v24
  1188: v_mul_legacy_f32_e32 v7, v7, v26
L_118c:
  118c: s_mov_b32 exec_lo, s0
  1190: s_nop 0
  1194: s_nop 0
  1198: image_load v15, v[0:1], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  11a0: v_mov_b32_e32 v11, 0
  11a4: v_mov_b32_e32 v12, v11
  11a8: v_mov_b32_e32 v19, v11
  11ac: s_waitcnt vmcnt(0)
  11b0: v_and_b32_e32 v8, 3, v15
  11b4: v_cmp_ne_u32_e32 vcc_lo, 0, v8
  11b8: v_cndmask_b32_e64 v8, 0, 1, vcc_lo
  11c0: s_and_saveexec_b32 s32, vcc_lo
  11c4: s_cbranch_execz 0x203                                ; -> L_19d4
  11c8: s_load_dwordx4 s[8:11], s[76:77], 0x140
  11d0: s_load_dwordx4 s[12:15], s[4:5], 0x5a0
  11d8: v_lshrrev_b32_e32 v14, 7, v15
  11dc: v_lshrrev_b32_e32 v12, 17, v15
  11e0: v_lshlrev_b32_e32 v11, 3, v15
  11e4: v_mov_b32_e32 v25, 0
  11e8: v_mul_legacy_f32_e32 v16, s67, v10
  11ec: v_and_b32_e32 v14, 0x7fe0, v14
  11f4: v_and_b32_e32 v12, 0x7fe0, v12
  11fc: v_and_b32_e32 v15, 0x7fe0, v11
  1204: v_mul_legacy_f32_e32 v17, s66, v9
  1208: s_mov_b32 s0, exec_lo
  120c: v_cvt_f32_f16_e32 v10, v14
  1210: v_cvt_f32_f16_e32 v11, v12
  1214: v_cvt_f32_f16_e32 v9, v15
  1218: s_waitcnt lgkmcnt(0)
  121c: buffer_load_dword v19, v18, s[12:15], 0 idxen offset:32
  1224: v_cmpx_ne_u32_e32 0, v22
  1228: s_cbranch_execz 7                                    ; -> L_1248
  122c: s_buffer_load_dword s1, s[8:11], 28
  1234: s_waitcnt lgkmcnt(0)
  1238: s_and_b32 s1, 1, s1
  123c: s_cmp_eq_u32 s1, 1
  1240: s_cselect_b32 s1, -1, 0
  1244: v_mov_b32_e32 v25, s1
L_1248:
  1248: s_mov_b32 exec_lo, s0
  124c: v_lshrrev_b32_e32 v22, 13, v21
  1250: v_and_b32_e32 v31, 0x2000, v21
  1258: s_mov_b32 s1, exec_lo
  125c: v_and_b32_e32 v22, 1, v22
  1260: v_cmp_eq_u32_e32 vcc_lo, 1, v22
  1264: s_waitcnt vmcnt(0)
  1268: v_cmpx_eq_u32_e32 2, v19
  126c: v_sqrt_f32_e32 v5, v5
  1270: v_sqrt_f32_e32 v6, v6
  1274: v_sqrt_f32_e32 v7, v7
  1278: s_andn2_b32 exec_lo, s1, exec_lo
  127c: v_cmp_eq_u32_e64 s0, 0, v19
  1284: v_cndmask_b32_e64 v5, v5, 1.0, s0
  128c: v_cndmask_b32_e64 v6, v6, 1.0, s0
  1294: v_cndmask_b32_e64 v7, v7, 1.0, s0
  129c: s_mov_b32 exec_lo, s1
  12a0: s_mov_b32 s33, exec_lo
  12a4: v_cmpx_lt_f32_e32 0, v20
  12a8: s_cbranch_execz 0x1ba                                ; -> L_1994
  12ac: s_nop 0
  12b0: s_nop 0
  12b4: s_nop 0
  12b8: buffer_load_dwordx3 v[43:45], v18, s[12:15], 0 idxen
  12c0: buffer_load_dword v35, v18, s[12:15], 0 idxen offset:12
  12c8: v_mul_legacy_f32_e32 v18, 0x403504f3, v13            ; 0x403504f3=2.828427f
  12d0: v_rcp_f32_e32 v26, v20
  12d4: v_cmp_eq_u32_e64 s0, -1, v25
  12dc: v_mul_legacy_f32_e32 v3, v13, v3
  12e0: v_mul_legacy_f32_e32 v4, v13, v4
  12e4: v_mul_legacy_f32_e32 v19, s69, v18
  12e8: v_mul_legacy_f32_e32 v27, s68, v18
  12ec: v_mul_legacy_f32_e32 v2, v13, v2
  12f0: v_mov_b32_e32 v22, 0
  12f4: s_xor_b32 s0, s0, -1
  12f8: v_rcp_f32_e32 v18, v19
  12fc: v_rcp_f32_e32 v19, v27
  1300: s_waitcnt vmcnt(1)
  1304: v_mul_legacy_f32_e32 v40, v43, v26
  1308: s_waitcnt vmcnt(0)
  130c: v_mul_legacy_f32_e32 v32, v35, v20
  1310: v_mul_legacy_f32_e32 v39, v44, v26
  1314: v_mul_legacy_f32_e32 v38, v45, v26
  1318: v_mul_legacy_f32_e32 v20, 0x3ca2b1fd, v32            ; 0x3ca2b1fd=0.01986026f
  1320: v_mul_legacy_f32_e32 v24, v18, v20
  1324: v_mul_legacy_f32_e32 v20, v19, v20
  1328: v_mul_legacy_f32_e32 v24, s65, v24
  132c: v_mul_legacy_f32_e32 v20, s64, v20
  1330: v_cvt_i32_f32_e32 v24, v24
  1334: v_cvt_i32_f32_e32 v20, v20
  1338: v_cvt_f32_i32_e32 v24, v24
  133c: v_cvt_f32_i32_e32 v20, v20
  1340: v_mul_legacy_f32_e32 v27, v24, v24
  1344: v_fmac_f32_e32 v27, v20, v20
  1348: v_sqrt_f32_e32 v20, v27
  134c: v_cvt_u32_f32_e32 v20, v20
  1350: s_and_saveexec_b32 s0, s0
  1354: s_cbranch_execz 12                                   ; -> L_1388
  1358: s_and_saveexec_b32 s1, vcc_lo
  135c: s_cbranch_execz 4                                    ; -> L_1370
  1360: s_buffer_load_dword s2, s[8:11], 16
  1368: s_waitcnt lgkmcnt(0)
  136c: v_mov_b32_e32 v22, s2
L_1370:
  1370: s_andn2_b32 exec_lo, s1, exec_lo
  1374: s_cbranch_execz 4                                    ; -> L_1388
  1378: s_buffer_load_dword s2, s[8:11], 12
  1380: s_waitcnt lgkmcnt(0)
  1384: v_mov_b32_e32 v22, s2
L_1388:
  1388: s_mov_b32 exec_lo, s0
  138c: s_buffer_load_dword s0, s[8:11], null
  1394: v_mov_b32_e32 v13, 1.0
  1398: v_mov_b32_e32 v21, 0
  139c: s_mov_b32 s2, exec_lo
  13a0: s_waitcnt lgkmcnt(0)
  13a4: v_cmpx_lt_u32_e32 s0, v20
  13a8: s_cbranch_execz 13                                   ; -> L_13e0
  13ac: v_cvt_f32_u32_e32 v22, v22
  13b0: v_cvt_f32_u32_e32 v20, v20
  13b4: v_mov_b32_e32 v13, 1.0
  13b8: v_mov_b32_e32 v21, 8
  13bc: s_mov_b32 s3, exec_lo
  13c0: v_cmpx_le_f32_e32 v20, v22
  13c4: s_cbranch_execz 6                                    ; -> L_13e0
  13c8: s_buffer_load_dwordx2 s[0:1], s[8:11], 4
  13d0: v_mov_b32_e32 v21, 4
  13d4: s_waitcnt lgkmcnt(0)
  13d8: v_fma_f32 v13, v20, s0, s1 clamp
L_13e0:
  13e0: s_mov_b32 exec_lo, s2
  13e4: v_mov_b32_e32 v20, v9
  13e8: v_mov_b32_e32 v27, v10
  13ec: v_mov_b32_e32 v26, v11
  13f0: s_mov_b32 s34, exec_lo
  13f4: v_cmpx_ne_u32_e32 0, v21
  13f8: s_cbranch_execz 0x15c                                ; -> L_196c
  13fc: v_cvt_f32_ubyte0_e32 v20, v21
  1400: v_mov_b32_e32 v22, 0
  1404: v_mov_b32_e32 v30, 1.0
  1408: s_mov_b32 s35, exec_lo
  140c: v_cvt_u32_f32_e32 v21, v20
  1410: v_mov_b32_e32 v28, v22
  1414: v_mov_b32_e32 v29, v22
  1418: v_mov_b32_e32 v23, v22
  141c: v_mov_b32_e32 v24, v22
  1420: v_cvt_f32_u32_e32 v20, v21
  1424: v_mov_b32_e32 v26, v22
  1428: v_cmpx_ne_u32_e32 0, v21
  142c: s_cbranch_execz 0x13c                                ; -> L_1920
  1430: s_buffer_load_dwordx2 s[6:7], s[8:11], 20
  1438: s_buffer_load_dword s0, s[8:11], 32
  1440: v_mul_legacy_f32_e32 v22, v32, v32
  1444: v_mul_legacy_f32_e32 v23, s65, v16
  1448: v_mul_legacy_f32_e32 v24, s64, v17
  144c: v_mul_legacy_f32_e32 v28, 0x3d800000, v20            ; 0x3d800000=0.0625f
  1454: s_buffer_load_dwordx2 s[2:3], s[8:11], 40
  145c: v_mul_legacy_f32_e32 v22, 0x358637be, v22            ; 0x358637be=1e-06f
  1464: v_cvt_u32_f32_e32 v23, v23
  1468: v_cvt_u32_f32_e32 v24, v24
  146c: s_load_dwordx8 s[8:15], s[76:77], 0x80
  1474: s_load_dwordx8 s[16:23], s[76:77], 0xc0
  147c: v_mul_legacy_f32_e32 v27, v22, v19
  1480: v_cvt_f32_u32_e32 v23, v23
  1484: v_cvt_f32_u32_e32 v24, v24
  1488: s_load_dwordx8 s[24:31], s[76:77], 0xa0
  1490: v_mul_legacy_f32_e32 v41, 0x41c90fdb, v32            ; 0x41c90fdb=25.13274f
  1498: v_mul_legacy_f32_e32 v22, v27, v18
  149c: v_mov_b32_e32 v27, v23
  14a0: v_mov_b32_e32 v30, v24
  14a4: s_waitcnt lgkmcnt(0)
  14a8: v_cvt_f32_u32_e32 v43, s6
  14ac: s_add_i32 s1, s0, 9
  14b0: v_rcp_f32_e32 v22, v22
  14b4: s_and_b32 s1, s1, 63
  14b8: s_add_i32 s0, s0, 5
  14bc: v_cvt_f32_ubyte0_e32 v26, s1
  14c0: s_and_b32 s0, s0, 63
  14c4: v_mov_b32_e32 v42, s3
  14c8: v_cvt_f32_ubyte0_e32 v29, s0
  14cc: v_cvt_f32_u32_e32 v44, s7
  14d0: v_fmac_f32_e32 v23, 0x40b2d2d8, v26                  ; 0x40b2d2d8=5.588238f
  14d8: v_fmac_f32_e32 v24, 0x40b2d2d8, v26                  ; 0x40b2d2d8=5.588238f
  14e0: v_mul_legacy_f32_e32 v22, v28, v22
  14e4: v_fmac_f32_e32 v27, 0x40b2d2d8, v29                  ; 0x40b2d2d8=5.588238f
  14ec: v_fmac_f32_e32 v30, 0x40b2d2d8, v29                  ; 0x40b2d2d8=5.588238f
  14f4: v_mul_legacy_f32_e32 v23, 0x3bbf4590, v23            ; 0x3bbf4590=0.00583715f
  14fc: v_mul_legacy_f32_e32 v26, 0x3e19999a, v19            ; 0x3e19999a=0.15f
  1504: v_log_f32_e32 v22, v22
  1508: s_lshl_b32 s1, s10, 2
  150c: s_lshr_b32 s36, s9, 30
  1510: v_fmac_f32_e32 v23, 0x3d897143, v24                  ; 0x3d897143=0.06711056f
  1518: v_mul_legacy_f32_e32 v24, 0x3bbf4590, v27            ; 0x3bbf4590=0.00583715f
  1520: v_min_f32_e32 v26, 2.0, v26
  1524: s_or_b32 s1, s36, s1
  1528: v_cmp_eq_u32_e64 s0, -1, v25
  1530: v_fract_f32_e32 v23, v23
  1534: v_fmac_f32_e32 v24, 0x3d897143, v30                  ; 0x3d897143=0.06711056f
  153c: v_mul_legacy_f32_e32 v28, -0.5, v22
  1540: v_lshrrev_b32_e32 v25, 12, v31
  1544: v_mov_b32_e32 v22, 0
  1548: v_mul_legacy_f32_e32 v23, 0x4253ee82, v23            ; 0x4253ee82=52.98292f
  1550: v_fract_f32_e32 v24, v24
  1554: v_max_f32_e32 v47, v28, v26
  1558: v_rcp_f32_e32 v27, v20
  155c: s_and_b32 s1, s1, 0xffff
  1564: v_fract_f32_e32 v46, v23
  1568: v_mul_legacy_f32_e32 v45, 0x4253ee82, v24            ; 0x4253ee82=52.98292f
  1570: s_bfe_u32 s7, s10, 0x10000e
  1578: s_mov_b32 s6, 0x3e4cccce                             ; 0x3e4cccce=0.2f
  1580: s_add_i32 s1, s1, 1
  1584: s_bfe_u32 s3, s11, 0x4000c
  158c: s_add_i32 s7, s7, 1
  1590: v_cndmask_b32_e64 v42, v42, s2, vcc_lo
  1598: v_readfirstlane_b32 s41, v44
  159c: v_readfirstlane_b32 s42, v43
  15a0: v_fma_f32 v43, v46, s6, 0x3ecccccd                   ; 0x3ecccccd=0.4f
  15ac: v_fract_f32_e32 v44, v45
  15b0: v_cndmask_b32_e64 v25, v25, 1, s0
  15b8: v_mov_b32_e32 v26, v22
  15bc: v_mov_b32_e32 v24, v22
  15c0: v_mov_b32_e32 v23, v22
  15c4: v_mov_b32_e32 v29, v22
  15c8: v_mov_b32_e32 v28, v22
  15cc: v_mov_b32_e32 v30, 1.0
  15d0: v_mul_legacy_f32_e32 v31, 0x3d22f983, v38            ; 0x3d22f983=0.03978873f
  15d8: v_mul_legacy_f32_e32 v35, 0x3ef6384f, v38            ; 0x3ef6384f=0.4808984f
  15e0: v_mul_legacy_f32_e32 v33, 0x3d22f983, v39            ; 0x3d22f983=0.03978873f
  15e8: v_mul_legacy_f32_e32 v36, 0x3ef6384f, v39            ; 0x3ef6384f=0.4808984f
  15f0: v_mul_legacy_f32_e32 v34, 0x3d22f983, v40            ; 0x3d22f983=0.03978873f
  15f8: v_mul_legacy_f32_e32 v37, 0x3ef6384f, v40            ; 0x3ef6384f=0.4808984f
  1600: v_mul_legacy_f32_e32 v38, 0x3fb8aa3b, v38            ; 0x3fb8aa3b=1.442695f
  1608: v_mul_legacy_f32_e32 v39, 0x3fb8aa3b, v39            ; 0x3fb8aa3b=1.442695f
  1610: v_mul_legacy_f32_e32 v40, 0x3fb8aa3b, v40            ; 0x3fb8aa3b=1.442695f
  1618: v_mul_legacy_f32_e32 v32, 0x3a83126f, v32            ; 0x3a83126f=0.001f
  1620: v_med3_f32 v45, v47, 0, 4.0
  1628: s_lshr_b32 s38, s7, s3
  162c: s_lshr_b32 s39, s1, s3
  1630: s_or_b32 s6, vcc_lo, s0
  1634: s_mov_b32 s7, 0xc0051592                             ; 0xc0051592=-2.079442f
  163c: s_mov_b32 s43, 0
  1640: s_mov_b32 s37, exec_lo
  1644: s_mov_b32 s36, exec_lo
  1648: s_add_i32 s38, s38, -1
  164c: s_add_i32 s39, s39, -1
  1650: s_mov_b32 s1, 0xc00000
  1658: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  1660: s_mov_b32 s3, 0
  1664: s_branch 2                                           ; -> L_1670
L_1668:
  1668: s_and_b32 exec_lo, s0, s37
  166c: s_nop 0
L_1670:
  1670: v_cvt_f32_u32_e32 v46, s43
  1674: s_mov_b32 s40, exec_lo
  1678: v_add_f32_e32 v47, v43, v46
  167c: v_fma_f32 v46, v46, v27, v44
  1684: v_fma_f32 v49, -v47, v27, 1.0
  168c: v_fract_f32_e32 v52, v46
  1690: v_mul_legacy_f32_e32 v48, v49, v49
  1694: v_fma_f32 v47, v48, 4.0, 1.0
  169c: v_sqrt_f32_e32 v50, v47
  16a0: v_mul_legacy_f32_e32 v47, 4.0, v49
  16a4: v_fmac_f32_e32 v50, 2.0, v49
  16a8: v_log_f32_e32 v49, v49
  16ac: v_fma_f32 v50, v47, v50, 1.0
  16b4: v_log_f32_e32 v51, v50
  16b8: v_fma_f32 v49, v49, s7, 0xc0851592                   ; 0xc0851592=-4.158883f
  16c4: v_mul_legacy_f32_e32 v51, 0xbeaaaaab, v51            ; 0xbeaaaaab=-0.3333333f
  16cc: v_exp_f32_e32 v51, v51
  16d0: v_mul_legacy_f32_e32 v53, v51, v51
  16d4: v_add_f32_e32 v46, 1.0, v51
  16d8: v_trunc_f32_e32 v51, v52
  16dc: v_fmac_f32_e32 v46, v53, v50
  16e0: v_sub_f32_e32 v50, v52, v51
  16e4: v_log_f32_e32 v51, v46
  16e8: v_cos_f32_e32 v52, v50
  16ec: v_sin_f32_e32 v50, v50
  16f0: v_fmac_f32_e32 v49, 0x40051592, v51                  ; 0x40051592=2.079442f
  16f8: v_mul_legacy_f32_e32 v51, v52, v19
  16fc: v_mul_legacy_f32_e32 v49, v32, v49
  1700: v_mul_legacy_f32_e32 v50, v50, v18
  1704: v_fma_f32 v54, v51, v49, v17
  170c: v_fma_f32 v55, v50, v49, v16
  1714: v_mul_legacy_f32_e32 v49, s42, v54
  1718: v_mul_legacy_f32_e32 v50, s41, v55
  171c: v_floor_f32_e32 v49, v49
  1720: v_floor_f32_e32 v50, v50
  1724: v_cvt_u32_f32_e32 v49, v49
  1728: v_cvt_u32_f32_e32 v50, v50
  172c: v_lshrrev_b32_e32 v51, 2, v49
  1730: v_and_b32_e32 v49, 3, v49
  1734: v_lshrrev_b32_e32 v52, 2, v50
  1738: v_lshlrev_b32_e32 v50, 2, v50
  173c: image_load v51, [v51,v52], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1748: v_and_or_b32 v49, v50, 12, v49
  1750: v_lshlrev_b32_e64 v49, v49, 1
  1758: s_waitcnt vmcnt(0)
  175c: v_and_b32_e32 v49, v49, v51
  1760: v_cmpx_ne_u32_e32 0, v49
  1764: s_cbranch_execz 0x68                                 ; -> L_1908
  1768: s_movk_i32 s0, 0x92
  176c: v_mov_b32_e32 v53, 0
  1770: s_nop 0
  1774: image_sample_l v[49:52], [v54,v55,v45], s[24:31], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_2D
  1780: v_nop
  1784: s_and_saveexec_b32 s0, s6
  1788: s_cbranch_execz 23                                   ; -> L_17e8
  178c: s_nop 0
  1790: v_mul_legacy_f32_e32 v53, s64, v54
  1794: v_mul_legacy_f32_e32 v56, s65, v55
  1798: v_cvt_u32_f32_e32 v53, v53
  179c: v_cvt_u32_f32_e32 v56, v56
  17a0: v_lshrrev_b32_e32 v57, 1, v53
  17a4: v_lshrrev_b32_e32 v58, 1, v56
  17a8: v_lshlrev_b32_e32 v56, 2, v56
  17ac: v_lshlrev_b32_e32 v53, 1, v53
  17b0: v_min_u32_e32 v57, s39, v57
  17b4: v_min_u32_e32 v58, s38, v58
  17b8: v_and_b32_e32 v56, 4, v56
  17bc: image_load v57, [v57,v58], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  17c8: v_and_or_b32 v53, v53, 2, v56
  17d0: v_lshlrev_b32_e32 v53, v53, v25
  17d4: s_waitcnt vmcnt(0)
  17d8: v_and_b32_e32 v53, v53, v57
  17dc: v_cmp_ne_u32_e32 vcc_lo, 0, v53
  17e0: v_cndmask_b32_e64 v53, 0, 1, vcc_lo
L_17e8:
  17e8: s_mov_b32 exec_lo, s0
  17ec: v_fma_f32 v55, v55, -2.0, 1.0
  17f4: v_fma_f32 v54, v54, 2.0, -1.0
  17fc: v_mul_legacy_f32_e32 v58, v46, v46
  1800: s_waitcnt vmcnt(0)
  1804: v_cmp_lt_f32_e32 vcc_lo, 0, v52
  1808: v_cmp_ne_u32_e64 s0, 0, v53
  1810: v_fma_f32 v56, s49, v55, s50
  1818: v_fma_f32 v57, s53, v55, s54
  1820: v_fma_f32 v55, s57, v55, s58
  1828: v_mov_b32_e32 v59, v58
  182c: v_fmac_f32_e32 v56, s48, v54
  1830: v_fmac_f32_e32 v57, s52, v54
  1834: v_fmac_f32_e32 v55, s56, v54
  1838: v_fmac_f32_e32 v59, 0x41800000, v48                  ; 0x41800000=16f
  1840: v_fma_f32 v56, v56, v52, -v3
  1848: v_fma_f32 v54, v57, v52, -v4
  1850: v_fma_f32 v48, v55, v52, -v2
  1858: v_mul_legacy_f32_e32 v47, v47, v59
  185c: v_mul_legacy_f32_e32 v56, v56, v56
  1860: v_rcp_f32_e32 v47, v47
  1864: v_fmac_f32_e32 v56, v54, v54
  1868: v_fmac_f32_e32 v56, v48, v48
  186c: v_mul_legacy_f32_e32 v47, v41, v47
  1870: v_sqrt_f32_e32 v48, v56
  1874: v_mul_legacy_f32_e32 v47, v58, v47
  1878: v_mul_legacy_f32_e32 v46, v47, v46
  187c: v_mul_legacy_f32_e32 v48, 0xc47a0000, v48            ; 0xc47a0000=-1000f
  1884: v_mul_legacy_f32_e32 v47, v34, v46
  1888: v_mul_legacy_f32_e32 v59, v33, v46
  188c: v_mul_legacy_f32_e32 v54, v40, v48
  1890: v_mul_legacy_f32_e32 v55, v39, v48
  1894: v_mul_legacy_f32_e32 v56, v38, v48
  1898: v_mul_legacy_f32_e32 v57, v37, v48
  189c: v_mul_legacy_f32_e32 v58, v36, v48
  18a0: v_mul_legacy_f32_e32 v48, v35, v48
  18a4: v_exp_f32_e32 v54, v54
  18a8: v_mul_legacy_f32_e32 v46, v31, v46
  18ac: v_exp_f32_e32 v57, v57
  18b0: v_exp_f32_e32 v55, v55
  18b4: v_exp_f32_e32 v58, v58
  18b8: v_add_f32_e32 v54, v57, v54
  18bc: v_exp_f32_e32 v56, v56
  18c0: v_mul_legacy_f32_e32 v47, v47, v54
  18c4: v_exp_f32_e32 v48, v48
  18c8: v_add_f32_e32 v55, v58, v55
  18cc: v_cndmask_b32_e32 v47, 0, v47, vcc_lo
  18d0: v_mul_legacy_f32_e32 v52, v59, v55
  18d4: v_fmac_f32_e32 v29, v47, v49
  18d8: v_add_f32_e32 v26, v47, v26
  18dc: v_add_f32_e32 v48, v48, v56
  18e0: v_cndmask_b32_e32 v52, 0, v52, vcc_lo
  18e4: v_mul_legacy_f32_e32 v46, v46, v48
  18e8: v_cndmask_b32_e64 v48, 1.0, v42, s0
  18f0: v_fmac_f32_e32 v28, v52, v50
  18f4: v_add_f32_e32 v24, v52, v24
  18f8: v_cndmask_b32_e32 v46, 0, v46, vcc_lo
  18fc: v_add_f32_e32 v30, v48, v30
  1900: v_fmac_f32_e32 v22, v46, v51
  1904: v_add_f32_e32 v23, v46, v23
L_1908:
  1908: s_mov_b32 exec_lo, s40
  190c: s_add_i32 s43, s43, 1
  1910: s_mov_b32 s0, exec_lo
  1914: v_cmpx_eq_u32_e32 s43, v21
  1918: s_andn2_b32 s37, s37, exec_lo
  191c: s_cbranch_scc1 -174                                  ; -> L_1668
L_1920:
  1920: s_mov_b32 exec_lo, s35
  1924: v_add_f32_e32 v2, 1.0, v20
  1928: v_rcp_f32_e32 v3, v26
  192c: v_cmp_eq_f32_e32 vcc_lo, 0, v26
  1930: v_rcp_f32_e32 v19, v2
  1934: v_rcp_f32_e32 v4, v24
  1938: v_mul_legacy_f32_e32 v19, v30, v19
  193c: v_rcp_f32_e32 v16, v23
  1940: v_mul_legacy_f32_e32 v17, v19, v29
  1944: v_mul_legacy_f32_e32 v2, v19, v22
  1948: v_mul_legacy_f32_e32 v18, v19, v28
  194c: v_mul_legacy_f32_e32 v22, v17, v3
  1950: v_mul_legacy_f32_e32 v2, v2, v16
  1954: v_mul_legacy_f32_e32 v4, v18, v4
  1958: v_cndmask_b32_e32 v26, v22, v11, vcc_lo
  195c: v_cmp_eq_f32_e32 vcc_lo, 0, v24
  1960: v_cndmask_b32_e32 v27, v4, v10, vcc_lo
  1964: v_cmp_eq_f32_e32 vcc_lo, 0, v23
  1968: v_cndmask_b32_e32 v20, v2, v9, vcc_lo
L_196c:
  196c: s_mov_b32 exec_lo, s34
  1970: v_fma_mix_f32 v2, v26, 1.0, -v12 op_sel_hi:[0,0,1]
  1978: v_fma_mix_f32 v3, v27, 1.0, -v14 op_sel_hi:[0,0,1]
  1980: v_fma_mix_f32 v4, v20, 1.0, -v15 op_sel_hi:[0,0,1]
  1988: v_fmac_f32_e32 v11, v2, v13
  198c: v_fmac_f32_e32 v10, v3, v13
  1990: v_fmac_f32_e32 v9, v4, v13
L_1994:
  1994: s_mov_b32 exec_lo, s33
  1998: s_load_dwordx4 s[0:3], s[4:5], 0x2a0
  19a0: v_mul_legacy_f32_e32 v2, v11, v5
  19a4: v_mul_legacy_f32_e32 v3, v10, v6
  19a8: v_mul_legacy_f32_e32 v4, v9, v7
  19ac: s_waitcnt lgkmcnt(0)
  19b0: s_buffer_load_dwordx2 s[0:1], s[0:3], null
  19b8: s_waitcnt lgkmcnt(0)
  19bc: v_mul_legacy_f32_e32 v2, s0, v2
  19c0: v_mul_legacy_f32_e32 v3, s0, v3
  19c4: v_mul_legacy_f32_e32 v4, s0, v4
  19c8: v_mul_legacy_f32_e32 v19, s1, v2
  19cc: v_mul_legacy_f32_e32 v12, s1, v3
  19d0: v_mul_legacy_f32_e32 v11, s1, v4
L_19d4:
  19d4: s_mov_b32 exec_lo, s78
  19d8: v_cmpx_ne_u32_e32 0, v8
  19dc: s_cbranch_execz 12                                   ; -> L_1a10
  19e0: s_load_dwordx8 s[0:7], s[76:77], 0x100
  19e8: s_waitcnt lgkmcnt(0)
  19ec: s_nop 0
  19f0: image_load v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  19f8: s_waitcnt vmcnt(0)
  19fc: v_add_f32_e32 v2, v2, v19
  1a00: v_add_f32_e32 v3, v3, v12
  1a04: v_add_f32_e32 v4, v4, v11
  1a08: image_store v[2:5], v[0:1], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1a10:
  1a10: s_endpgm
