; ============================================================================
; SHADER: firevbuffer:CS_EntityFireClassify_b6c4f632_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xb30 (2504B, header) | INSNS: 510 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (11 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x080 (128) reg=  1 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x098 (152) reg=  0 stride=60 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x130 (304) reg= 23 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x158 (344) reg= 11 stride=48 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x360 (864) reg= 10 stride=12 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=143 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 19 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 20 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 18 stride=4 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 27 stride=0 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=26 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=264 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=8 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=78 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=240 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=3 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=52 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=157 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=143 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=19 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=20 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=18 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=27 tbl_off=0x020
;   slot= 2 type=constants      sgpr=s6..s7 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s8..s8 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s36, s5
  0008: s_mov_b32 s37, 0
  000c: v_lshl_add_u32 v0, v1, 3, v0
  0014: s_load_dwordx4 s[12:15], s[36:37], 0x80
  001c: s_mov_b32 s2, s9
  0020: v_mov_b32_e32 v8, 0
  0024: v_and_b32_e32 v1, 7, v0
  0028: v_lshrrev_b32_e32 v3, 3, v0
  002c: v_lshl_or_b32 v4, s2, 3, v1
  0034: v_lshl_add_u32 v5, s10, 3, v3
  003c: v_mov_b32_e32 v3, v8
  0040: v_mov_b32_e32 v1, v8
  0044: s_waitcnt lgkmcnt(0)
  0048: s_buffer_load_dwordx4 s[20:23], s[12:15], null
  0050: s_waitcnt lgkmcnt(0)
  0054: v_cmp_gt_u32_e32 vcc, s20, v4
  0058: v_cmp_gt_u32_e64 s[0:1], s21, v5
  0060: s_and_b64 s[0:1], vcc, s[0:1]
  0064: s_and_saveexec_b64 s[20:21], s[0:1]
  0068: s_cbranch_execz 0x219                                ; -> L_08d0
  006c: s_load_dwordx8 s[12:19], s[36:37], null
  0074: v_mov_b32_e32 v8, 0
  0078: v_mov_b32_e32 v3, v8
  007c: s_waitcnt lgkmcnt(0)
  0080: image_load v[6:7], v[4:5], s[12:19] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  0088: s_waitcnt vmcnt(0)
  008c: v_cmp_ne_u32_e32 vcc, 0, v7
  0090: v_cndmask_b32_e64 v1, 0, 1, vcc
  0098: s_and_saveexec_b64 s[38:39], vcc
  009c: s_cbranch_execz 0x20c                                ; -> L_08d0
  00a0: s_mov_b32 s5, 0
  00a4: v_lshrrev_b32_e32 v1, 16, v7
  00a8: s_load_dwordx4 s[12:15], s[4:5], 0x560
  00b0: v_mov_b32_e32 v8, 0
  00b4: v_mov_b32_e32 v3, v8
  00b8: s_waitcnt lgkmcnt(0)
  00bc: buffer_load_dword v2, v1, s[12:15], 0 idxen offset:20
  00c4: s_waitcnt vmcnt(0)
  00c8: v_lshrrev_b32_e32 v4, 16, v2
  00cc: v_cmp_ne_u32_e32 vcc, 0, v4
  00d0: v_cndmask_b32_e64 v1, 0, 1, vcc
  00d8: s_and_saveexec_b64 s[40:41], vcc
  00dc: s_cbranch_execz 0x1fc                                ; -> L_08d0
  00e0: s_load_dwordx4 s[12:15], s[4:5], 0x4c0
  00e8: s_load_dwordx4 s[28:31], s[4:5], 0xd80
  00f0: s_mov_b32 s0, -1
  00f4: s_load_dwordx4 s[16:19], s[4:5], 0x260
  00fc: v_add_nc_u32_sdwa v5, s0, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  0104: s_load_dwordx4 s[24:27], s[4:5], 0x200
  010c: v_lshrrev_b32_e32 v3, 19, v6
  0110: v_and_b32_e32 v7, 0x7ffff, v6
  0118: s_mov_b32 s9, 0
  011c: s_waitcnt lgkmcnt(0)
  0120: buffer_load_dword v8, v5, s[28:31], 0 idxen
  0128: buffer_load_dword v9, v5, s[28:31], 0 idxen offset:4
  0130: s_waitcnt vmcnt(1)
  0134: v_cmp_gt_i32_e32 vcc, 0, v8
  0138: v_lshlrev_b32_e32 v8, 5, v8
  013c: s_waitcnt vmcnt(0)
  0140: v_lshlrev_b32_e32 v6, 5, v9
  0144: s_and_saveexec_b64 s[4:5], vcc
  0148: s_cbranch_execz 1                                    ; -> L_0150
  014c: s_branch 20                                          ; -> L_01a0
L_0150:
  0150: s_andn2_b64 exec, s[4:5], exec
  0154: s_cbranch_execz 0x8a                                 ; -> L_0380
  0158: v_mul_u32_u24_e32 v7, 3, v7
  015c: s_mov_b64 s[0:1], exec
  0160: s_mov_b64 s[42:43], exec
  0164: s_nop 0
L_0168:
  0168: v_readfirstlane_b32 s3, v8
  016c: v_cmpx_eq_u32_e32 s3, v8
  0170: s_load_dwordx4 s[32:35], s[8:9], s3
  0178: s_waitcnt lgkmcnt(0)
  017c: s_nop 0
  0180: s_nop 0
  0184: s_nop 0
  0188: buffer_load_format_x v9, v7, s[32:35], 0 idxen
  0190: s_andn2_wrexec_b64 s[42:43], s[42:43]
  0194: s_cbranch_execnz -12                                 ; -> L_0168
  0198: s_mov_b64 exec, s[0:1]
  019c: s_branch 0x78                                        ; -> L_0380
L_01a0:
  01a0: s_mov_b64 s[0:1], exec
  01a4: s_mov_b64 s[42:43], exec
L_01a8:
  01a8: v_readfirstlane_b32 s3, v8
  01ac: v_cmpx_eq_u32_e32 s3, v8
  01b0: s_load_dwordx4 s[32:35], s[8:9], s3
  01b8: s_waitcnt lgkmcnt(0)
  01bc: s_nop 0
  01c0: s_nop 0
  01c4: s_nop 0
  01c8: buffer_load_dword v9, off, s[32:35], 0
  01d0: s_andn2_wrexec_b64 s[42:43], s[42:43]
  01d4: s_cbranch_execnz -12                                 ; -> L_01a8
  01d8: s_mov_b64 exec, s[0:1]
  01dc: s_waitcnt vmcnt(0)
  01e0: v_lshlrev_b32_e32 v9, 4, v9
  01e4: s_mov_b64 s[0:1], exec
  01e8: s_mov_b64 s[42:43], exec
  01ec: v_and_or_b32 v9, v9, 0x1ffff0, 12
  01f8: v_lshl_add_u32 v9, v7, 2, v9
L_0200:
  0200: v_readfirstlane_b32 s3, v8
  0204: v_cmpx_eq_u32_e32 s3, v8
  0208: s_load_dwordx4 s[32:35], s[8:9], s3
  0210: s_waitcnt lgkmcnt(0)
  0214: s_nop 0
  0218: s_nop 0
  021c: s_nop 0
  0220: buffer_load_dword v7, v9, s[32:35], 0 offen
  0228: s_andn2_wrexec_b64 s[42:43], s[42:43]
  022c: s_cbranch_execnz -12                                 ; -> L_0200
  0230: s_mov_b64 exec, s[0:1]
  0234: s_waitcnt vmcnt(0)
  0238: v_lshrrev_b32_e32 v9, 17, v7
  023c: s_mov_b64 s[0:1], exec
  0240: s_mov_b64 s[42:43], exec
  0244: v_and_b32_e32 v9, 0x7ff0, v9
  024c: s_nop 0
L_0250:
  0250: v_readfirstlane_b32 s3, v8
  0254: v_cmpx_eq_u32_e32 s3, v8
  0258: s_load_dwordx4 s[32:35], s[8:9], s3
  0260: s_waitcnt lgkmcnt(0)
  0264: s_nop 0
  0268: s_nop 0
  026c: s_nop 0
  0270: buffer_load_dwordx2 v[16:17], off, s[32:35], 0
  0278: s_andn2_wrexec_b64 s[42:43], s[42:43]
  027c: s_cbranch_execnz -12                                 ; -> L_0250
  0280: s_mov_b64 exec, s[0:1]
  0284: s_mov_b64 s[0:1], exec
  0288: s_mov_b64 s[42:43], exec
  028c: s_nop 0
L_0290:
  0290: v_readfirstlane_b32 s3, v8
  0294: v_cmpx_eq_u32_e32 s3, v8
  0298: s_load_dwordx4 s[32:35], s[8:9], s3
  02a0: s_waitcnt lgkmcnt(0)
  02a4: s_nop 0
  02a8: s_nop 0
  02ac: s_nop 0
  02b0: buffer_load_dwordx2 v[12:13], v9, s[32:35], 0 offen offset:12
  02b8: s_andn2_wrexec_b64 s[42:43], s[42:43]
  02bc: s_cbranch_execnz -12                                 ; -> L_0290
  02c0: s_mov_b64 exec, s[0:1]
  02c4: v_lshlrev_b32_e32 v7, 1, v7
  02c8: s_waitcnt vmcnt(0)
  02cc: v_and_b32_e32 v9, 0xffff, v13
  02d4: v_lshlrev_b32_e32 v12, 2, v12
  02d8: v_lshlrev_b32_e32 v10, 4, v16
  02dc: s_mov_b64 s[0:1], exec
  02e0: v_and_b32_e32 v7, 0xfe, v7
  02e8: s_mov_b64 s[42:43], exec
  02ec: v_and_or_b32 v9, v12, 0x10000, v9
  02f8: v_and_or_b32 v10, v10, 0x1ffff0, 12
  0304: v_lshl_add_u32 v7, v17, 2, v7
  030c: v_lshlrev_b32_e32 v9, 1, v9
  0310: v_add3_u32 v7, v7, v10, v9
  0318: v_and_b32_e32 v9, 0x7ffffffc, v7
L_0320:
  0320: v_readfirstlane_b32 s3, v8
  0324: v_cmpx_eq_u32_e32 s3, v8
  0328: s_load_dwordx4 s[32:35], s[8:9], s3
  0330: s_waitcnt lgkmcnt(0)
  0334: s_nop 0
  0338: s_nop 0
  033c: s_nop 0
  0340: buffer_load_dword v10, v9, s[32:35], 0 offen
  0348: s_andn2_wrexec_b64 s[42:43], s[42:43]
  034c: s_cbranch_execnz -12                                 ; -> L_0320
  0350: s_mov_b64 exec, s[0:1]
  0354: v_lshrrev_b32_e32 v7, 1, v7
  0358: s_waitcnt vmcnt(0)
  035c: v_lshrrev_b32_e32 v9, 16, v10
  0360: v_and_b32_e32 v10, 0xffff, v10
  0368: v_and_b32_e32 v7, 1, v7
  036c: v_cmp_eq_u32_e64 s[0:1], 1, v7
  0374: v_cndmask_b32_e64 v9, v10, v9, s[0:1]
  037c: s_branch 0x190                                       ; -> L_09c0
L_0380:
  0380: s_mov_b64 exec, s[4:5]
  0384: s_mov_b64 s[0:1], exec
  0388: s_mov_b64 s[4:5], exec
  038c: s_nop 0
L_0390:
  0390: v_readfirstlane_b32 s3, v6
  0394: v_cmpx_eq_u32_e32 s3, v6
  0398: s_load_dwordx4 s[32:35], s[8:9], s3
  03a0: s_waitcnt lgkmcnt(0)
  03a4: s_nop 0
  03a8: s_nop 0
  03ac: s_nop 0
  03b0: buffer_load_dword v10, off, s[32:35], 0 offset:32
  03b8: s_andn2_wrexec_b64 s[4:5], s[4:5]
  03bc: s_cbranch_execnz -12                                 ; -> L_0390
  03c0: s_mov_b64 exec, s[0:1]
  03c4: s_waitcnt vmcnt(0)
  03c8: v_and_b32_e32 v12, 31, v10
  03cc: v_cmp_ne_u32_e64 s[0:1], 0, v12
  03d4: v_cndmask_b32_e64 v7, 0, 1, s[0:1]
  03dc: s_and_saveexec_b64 s[0:1], s[0:1]
  03e0: s_cbranch_execz 91                                   ; -> L_0550
  03e4: s_mov_b64 s[4:5], exec
  03e8: v_cmpx_eq_u32_e32 5, v12
  03ec: s_cbranch_execz 26                                   ; -> L_0458
  03f0: v_lshrrev_b32_e32 v8, 3, v10
  03f4: v_lshrrev_b32_e32 v11, 7, v10
  03f8: s_mov_b64 s[42:43], exec
  03fc: s_mov_b64 s[44:45], exec
  0400: v_and_b32_e32 v8, 60, v8
  0404: v_and_b32_e32 v11, 0x1fffffc, v11
  040c: v_mul_lo_u32 v8, v8, v9
  0414: v_add_nc_u32_e32 v8, v8, v11
L_0418:
  0418: v_readfirstlane_b32 s3, v6
  041c: v_cmpx_eq_u32_e32 s3, v6
  0420: s_load_dwordx4 s[32:35], s[8:9], s3
  0428: s_waitcnt lgkmcnt(0)
  042c: s_nop 0
  0430: s_nop 0
  0434: s_nop 0
  0438: buffer_load_dword v11, v8, s[32:35], 0 offen
  0440: s_andn2_wrexec_b64 s[44:45], s[44:45]
  0444: s_cbranch_execnz -12                                 ; -> L_0418
  0448: s_mov_b64 exec, s[42:43]
  044c: s_waitcnt vmcnt(0)
  0450: v_and_b32_e32 v11, 0xff, v11
L_0458:
  0458: s_andn2_b64 exec, s[4:5], exec
  045c: s_cbranch_execz 59                                   ; -> L_054c
  0460: s_mov_b64 s[42:43], exec
  0464: v_cmpx_eq_u32_e32 10, v12
  0468: s_cbranch_execz 27                                   ; -> L_04d8
  046c: v_lshrrev_b32_e32 v8, 3, v10
  0470: v_lshrrev_b32_e32 v11, 7, v10
  0474: s_mov_b64 s[44:45], exec
  0478: s_mov_b64 s[46:47], exec
  047c: v_and_b32_e32 v8, 60, v8
  0480: v_and_b32_e32 v11, 0x1fffffc, v11
  0488: v_mul_lo_u32 v8, v8, v9
  0490: v_add_nc_u32_e32 v8, v8, v11
  0494: s_nop 0
L_0498:
  0498: v_readfirstlane_b32 s3, v6
  049c: v_cmpx_eq_u32_e32 s3, v6
  04a0: s_load_dwordx4 s[32:35], s[8:9], s3
  04a8: s_waitcnt lgkmcnt(0)
  04ac: s_nop 0
  04b0: s_nop 0
  04b4: s_nop 0
  04b8: buffer_load_dword v11, v8, s[32:35], 0 offen
  04c0: s_andn2_wrexec_b64 s[46:47], s[46:47]
  04c4: s_cbranch_execnz -12                                 ; -> L_0498
  04c8: s_mov_b64 exec, s[44:45]
  04cc: s_waitcnt vmcnt(0)
  04d0: v_and_b32_e32 v11, 0xffff, v11
L_04d8:
  04d8: s_andn2_b64 exec, s[42:43], exec
  04dc: s_cbranch_execz 27                                   ; -> L_054c
  04e0: v_mov_b32_e32 v11, 0
  04e4: s_mov_b64 s[44:45], exec
  04e8: v_cmpx_eq_u32_e32 12, v12
  04ec: s_cbranch_execz 23                                   ; -> L_054c
  04f0: v_lshrrev_b32_e32 v8, 3, v10
  04f4: v_lshrrev_b32_e32 v10, 7, v10
  04f8: s_mov_b64 s[46:47], exec
  04fc: s_mov_b64 s[48:49], exec
  0500: v_and_b32_e32 v8, 60, v8
  0504: v_mul_lo_u32 v8, v8, v9
  050c: v_and_b32_e32 v9, 0x1fffffc, v10
  0514: v_add_nc_u32_e32 v8, v8, v9
L_0518:
  0518: v_readfirstlane_b32 s3, v6
  051c: v_cmpx_eq_u32_e32 s3, v6
  0520: s_load_dwordx4 s[32:35], s[8:9], s3
  0528: s_waitcnt lgkmcnt(0)
  052c: s_nop 0
  0530: s_nop 0
  0534: s_nop 0
  0538: buffer_load_dword v11, v8, s[32:35], 0 offen
  0540: s_andn2_wrexec_b64 s[48:49], s[48:49]
  0544: s_cbranch_execnz -12                                 ; -> L_0518
  0548: s_mov_b64 exec, s[46:47]
L_054c:
  054c: s_mov_b64 exec, s[4:5]
L_0550:
  0550: s_andn2_b64 exec, s[0:1], exec
  0554: s_cbranch_execz 75                                   ; -> L_0684
  0558: s_waitcnt vmcnt(0)
  055c: v_mov_b32_e32 v11, 0
  0560: s_and_saveexec_b64 s[4:5], vcc
  0564: s_cbranch_execz 71                                   ; -> L_0684
  0568: s_mov_b64 s[42:43], exec
  056c: s_mov_b64 s[44:45], exec
L_0570:
  0570: v_readfirstlane_b32 s3, v8
  0574: v_cmpx_eq_u32_e32 s3, v8
  0578: s_load_dwordx4 s[32:35], s[8:9], s3
  0580: s_waitcnt lgkmcnt(0)
  0584: s_nop 0
  0588: s_nop 0
  058c: s_nop 0
  0590: buffer_load_dword v11, off, s[32:35], 0
  0598: s_andn2_wrexec_b64 s[44:45], s[44:45]
  059c: s_cbranch_execnz -12                                 ; -> L_0570
  05a0: s_mov_b64 exec, s[42:43]
  05a4: s_waitcnt vmcnt(0)
  05a8: v_lshrrev_b32_e32 v8, 30, v11
  05ac: v_bfe_i32 v14, v11, 30, 1
  05b4: v_lshrrev_b32_e32 v12, 17, v11
  05b8: v_and_b32_e32 v15, 0x60000000, v11                   ; 0x60000000=f16(0,512)
  05c0: s_mov_b64 s[42:43], exec
  05c4: v_and_b32_e32 v13, 1, v8
  05c8: v_bfe_u32 v8, v11, 17, 12
  05d0: v_cmp_eq_u32_e32 vcc, 1, v13
  05d4: v_and_b32_e32 v11, v14, v8
  05d8: v_cndmask_b32_e64 v13, 0, -1, vcc
  05e0: v_cmpx_eq_u32_e32 2.0, v15
  05e4: s_cbranch_execz 32                                   ; -> L_0668
  05e8: v_lshrrev_b32_e32 v10, 7, v10
  05ec: s_mov_b64 s[44:45], exec
  05f0: s_mov_b64 s[46:47], exec
  05f4: v_and_b32_e32 v10, 0x1fffffc, v10
  05fc: v_lshl_add_u32 v9, v9, v12, v10
  0604: v_and_b32_e32 v10, -4, v9
L_0608:
  0608: v_readfirstlane_b32 s3, v6
  060c: v_cmpx_eq_u32_e32 s3, v6
  0610: s_load_dwordx4 s[32:35], s[8:9], s3
  0618: s_waitcnt lgkmcnt(0)
  061c: s_nop 0
  0620: s_nop 0
  0624: s_nop 0
  0628: buffer_load_dword v11, v10, s[32:35], 0 offen
  0630: s_andn2_wrexec_b64 s[46:47], s[46:47]
  0634: s_cbranch_execnz -12                                 ; -> L_0608
  0638: s_mov_b64 exec, s[44:45]
  063c: v_lshlrev_b32_e32 v6, 3, v9
  0640: v_mov_b32_e32 v9, 0xffff
  0648: v_cmp_ne_u32_e32 vcc, 0, v8
  064c: v_mov_b32_e32 v13, -1
  0650: v_and_b32_e32 v6, 24, v6
  0654: v_cndmask_b32_e32 v8, 0xff, v9, vcc
  065c: s_waitcnt vmcnt(0)
  0660: v_lshrrev_b32_e32 v6, v6, v11
  0664: v_and_b32_e32 v11, v6, v8
L_0668:
  0668: s_mov_b64 exec, s[42:43]
  066c: v_cmp_eq_u32_e64 s[32:33], -1, v13
  0674: v_cndmask_b32_e64 v11, 0, v11, s[32:33]
  067c: v_cndmask_b32_e64 v7, v7, 1, s[32:33]
L_0684:
  0684: s_mov_b64 exec, s[0:1]
  0688: buffer_load_dword v5, v5, s[28:31], 0 idxen offset:8
  0690: s_ff1_i32_b32 s0, s7
  0694: s_and_b32 s0, s0, 31
  0698: s_waitcnt vmcnt(0)
  069c: v_and_b32_e32 v5, s7, v5
  06a0: v_lshrrev_b32_e32 v8, s0, v5
  06a4: v_bfe_u32 v5, v5, s0, 1
  06ac: s_mov_b64 s[0:1], exec
  06b0: v_cmpx_eq_u32_e32 0, v5
  06b4: v_mov_b32_e32 v6, 0
  06b8: v_mov_b32_e32 v5, 0
  06bc: s_andn2_b64 exec, s[0:1], exec
  06c0: s_cbranch_execz 32                                   ; -> L_0744
  06c4: buffer_load_dword v5, v4, s[24:27], 0 idxen
  06cc: v_mov_b32_e32 v6, 0
  06d0: s_mov_b64 s[4:5], exec
  06d4: s_waitcnt vmcnt(0)
  06d8: buffer_load_dword v9, v5, s[16:19], 0 idxen offset:20
  06e0: v_mov_b32_e32 v5, 0
  06e4: s_waitcnt vmcnt(0)
  06e8: v_cmpx_ne_u32_e32 -1, v9
  06ec: s_cbranch_execz 21                                   ; -> L_0744
  06f0: v_lshlrev_b32_e32 v5, 1, v8
  06f4: v_mov_b32_e32 v6, 0
  06f8: s_mov_b64 s[6:7], exec
  06fc: v_and_b32_e32 v15, -4, v5
  0700: v_add_nc_u32_e32 v5, v9, v15
  0704: buffer_load_dword v8, v5, s[12:15], 0 offen
  070c: v_mov_b32_e32 v5, 0
  0710: s_waitcnt vmcnt(0)
  0714: v_cmpx_ne_u32_e32 -1, v8
  0718: s_cbranch_execz 10                                   ; -> L_0744
  071c: v_lshl_add_u32 v5, v3, 3, v8
  0724: s_nop 0
  0728: s_nop 0
  072c: buffer_load_dwordx2 v[5:6], v5, s[12:15], 0 offen
  0734: s_waitcnt vmcnt(0)
  0738: v_cmp_ne_u32_e32 vcc, -1, v6
  073c: v_cndmask_b32_e64 v6, 0, -1, vcc
L_0744:
  0744: s_mov_b64 exec, s[0:1]
  0748: s_nop 0
  074c: s_nop 0
  0750: buffer_load_dword v9, v4, s[24:27], 0 idxen
  0758: s_mov_b64 s[0:1], exec
  075c: s_waitcnt vmcnt(0)
  0760: buffer_load_dword v4, v9, s[16:19], 0 idxen offset:12
  0768: s_waitcnt vmcnt(0)
  076c: v_lshl_add_u32 v8, v3, 2, v4
  0774: buffer_load_dword v8, v8, s[12:15], 0 offen
  077c: v_cmpx_ne_u32_e32 0, v7
  0780: s_cbranch_execz 62                                   ; -> L_087c
  0784: s_nop 0
  0788: s_nop 0
  078c: s_nop 0
  0790: buffer_load_dword v7, v9, s[16:19], 0 idxen offset:52
  0798: s_mov_b64 s[24:25], exec
  079c: s_waitcnt vmcnt(0)
  07a0: v_and_b32_e32 v7, 1, v7
  07a4: v_cmpx_eq_u32_e32 1, v7
  07a8: s_cbranch_execz 52                                   ; -> L_087c
  07ac: s_nop 0
  07b0: s_nop 0
  07b4: s_nop 0
  07b8: buffer_load_dword v7, v9, s[16:19], 0 idxen offset:8
  07c0: v_mov_b32_e32 v8, -1
  07c4: s_mov_b64 s[26:27], exec
  07c8: s_waitcnt vmcnt(0)
  07cc: v_cmpx_lt_i32_e32 -1, v7
  07d0: s_cbranch_execz 42                                   ; -> L_087c
  07d4: s_nop 0
  07d8: s_nop 0
  07dc: s_nop 0
  07e0: buffer_load_dword v8, v9, s[16:19], 0 idxen offset:56
  07e8: s_mov_b64 s[28:29], exec
  07ec: s_mov_b64 s[30:31], exec
  07f0: s_waitcnt vmcnt(0)
  07f4: v_add_nc_u32_e32 v8, -1, v8
  07f8: v_min_u32_e32 v10, v3, v8
  07fc: v_cmp_lt_u32_e32 vcc, v3, v8
  0800: v_lshl_add_u32 v7, v10, 3, v7
  0808: v_cndmask_b32_e32 v15, v8, v10, vcc
  080c: v_and_b32_e32 v8, 0xfff, v11
  0814: buffer_load_dwordx2 v[12:13], v7, s[12:15], 0 offen
  081c: v_lshl_add_u32 v7, v15, 2, v4
  0824: buffer_load_dword v7, v7, s[12:15], 0 offen
  082c: s_waitcnt vmcnt(1)
  0830: v_min_u32_e32 v10, v8, v13
  0834: v_lshlrev_b32_e32 v8, 5, v12
  0838: v_lshlrev_b32_e32 v10, 2, v10
  083c: s_nop 0
L_0840:
  0840: v_readfirstlane_b32 s3, v8
  0844: v_cmpx_eq_u32_e32 s3, v8
  0848: s_load_dwordx4 s[4:7], s[8:9], s3
  0850: s_waitcnt lgkmcnt(0)
  0854: s_nop 0
  0858: s_nop 0
  085c: s_nop 0
  0860: buffer_load_dword v14, v10, s[4:7], 0 offen
  0868: s_andn2_wrexec_b64 s[30:31], s[30:31]
  086c: s_cbranch_execnz -12                                 ; -> L_0840
  0870: s_mov_b64 exec, s[28:29]
  0874: s_waitcnt vmcnt(0)
  0878: v_add_nc_u32_e32 v8, v14, v7
L_087c:
  087c: s_mov_b64 exec, s[0:1]
  0880: s_mov_b64 s[0:1], exec
  0884: v_cmpx_eq_u32_e32 -1, v6
  0888: s_cbranch_execz 14                                   ; -> L_08c4
  088c: s_nop 0
  0890: s_nop 0
  0894: s_nop 0
  0898: buffer_load_dword v6, v9, s[16:19], 0 idxen offset:56
  08a0: s_waitcnt vmcnt(0)
  08a4: v_add_nc_u32_e32 v6, -1, v6
  08a8: v_min_u32_e32 v6, v3, v6
  08ac: v_lshl_add_u32 v4, v6, 2, v4
  08b4: buffer_load_dword v4, v4, s[12:15], 0 offen
  08bc: s_waitcnt vmcnt(0)
  08c0: v_add_nc_u32_e32 v8, v4, v5
L_08c4:
  08c4: s_mov_b64 exec, s[0:1]
  08c8: v_alignbyte_b32 v3, v3, v2, 2
L_08d0:
  08d0: s_mov_b64 exec, s[20:21]
  08d4: v_cmp_ne_u32_e32 vcc, 0, v1
  08d8: v_mov_b32_e32 v1, 0
  08dc: s_bcnt1_i32_b64 s3, vcc
  08e0: s_and_saveexec_b64 s[0:1], vcc
  08e4: s_cbranch_execz 10                                   ; -> L_0910
  08e8: v_readfirstlane_b32 s6, v3
  08ec: v_mov_b32_e32 v1, 0
  08f0: s_mov_b64 s[4:5], exec
  08f4: v_cmpx_eq_u32_e32 s6, v3
  08f8: s_cbranch_execz 5                                    ; -> L_0910
  08fc: s_waitcnt vmcnt(0)
  0900: v_readfirstlane_b32 s6, v8
  0904: v_cmp_eq_u32_e32 vcc, s6, v8
  0908: v_cndmask_b32_e64 v1, 0, -1, vcc
L_0910:
  0910: s_mov_b64 exec, s[0:1]
  0914: v_cmp_eq_u32_e32 vcc, -1, v1
  0918: s_bcnt1_i32_b64 s0, vcc
  091c: v_cmp_eq_u32_e32 vcc, 0, v0
  0920: s_cmp_eq_u32 s3, s0
  0924: s_cselect_b32 s8, 1, 0
  0928: s_cmp_lg_u32 s3, 0
  092c: s_cselect_b64 s[0:1], exec, 0
  0930: s_and_b64 s[0:1], vcc, s[0:1]
  0934: s_and_saveexec_b64 s[0:1], s[0:1]
  0938: s_cbranch_execz 32                                   ; -> L_09bc
  093c: s_load_dwordx4 s[4:7], s[36:37], 32
  0944: v_mov_b32_e32 v0, 1
  0948: s_load_dwordx4 s[12:15], s[36:37], 64
  0950: s_lshl_b32 s0, s8, 5
  0954: s_and_b32 s1, s2, 0xffff
  095c: s_xor_b32 s0, s0, 32
  0960: v_mov_b32_e32 v1, v0
  0964: s_mul_i32 s3, s23, s22
  0968: s_waitcnt lgkmcnt(0)
  096c: buffer_atomic_add v1, off, s[4:7], s0 glc
  0974: buffer_atomic_add v0, off, s[12:15], s0
  097c: v_nop
  0980: s_load_dwordx4 s[4:7], s[36:37], 96
  0988: s_lshl_b32 s0, s10, 16
  098c: s_or_b32 s2, s0, s1
  0990: s_cmp_eq_u32 s8, 0
  0994: v_mov_b32_e32 v2, s2
  0998: s_cselect_b64 s[0:1], exec, 0
  099c: s_add_i32 s3, s3, -1
  09a0: s_waitcnt vmcnt(0)
  09a4: v_sub_nc_u32_e32 v0, s3, v1
  09a8: v_cndmask_b32_e64 v0, v1, v0, s[0:1]
  09b0: s_waitcnt lgkmcnt(0)
  09b4: buffer_store_dword v2, v0, s[4:7], 0 idxen
L_09bc:
  09bc: s_endpgm
L_09c0:
  09c0: s_branch -541                                        ; -> L_0150
  09c4: s_endpgm
