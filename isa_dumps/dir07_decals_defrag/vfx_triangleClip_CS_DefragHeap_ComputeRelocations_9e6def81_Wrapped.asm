; ============================================================================
; SHADER: vfx_triangleClip:CS_DefragHeap_ComputeRelocations_9e6def81_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0xbfc (2708B, header) | INSNS: 565 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (4 entries):
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=  6 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=  9 stride=12 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=  8 stride=8 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=  5 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=75 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=76 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=77 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=78 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=6 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=9 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=8 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=5 tbl_off=0x018
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s16, s5
  0008: s_mov_b32 s17, 0
  000c: v_cmp_eq_u32_e64 s[0:1], 0, v0
  0014: s_load_dwordx4 s[8:11], s[16:17], null
  001c: s_and_saveexec_b64 s[2:3], s[0:1]
  0020: s_cbranch_execz 27                                   ; -> L_0090
  0024: s_load_dwordx4 s[12:15], s[16:17], 96
  002c: v_mov_b32_e32 v1, 0
  0030: s_waitcnt lgkmcnt(0)
  0034: s_buffer_load_dword s18, s[12:15], 12
  003c: s_buffer_load_dwordx4 s[4:7], s[12:15], 16
  0044: s_buffer_load_dword s12, s[12:15], 32
  004c: s_waitcnt lgkmcnt(0)
  0050: v_mov_b32_e32 v2, s18
  0054: v_mov_b32_e32 v3, s4
  0058: v_mov_b32_e32 v4, s5
  005c: v_mov_b32_e32 v11, s6
  0060: v_mov_b32_e32 v6, s7
  0064: v_mov_b32_e32 v7, s12
  0068: ds_write2_b32 v1, v1, v1 offset0:1 offset1:2
  0070: ds_write2_b32 v1, v3, v2 offset0:7 offset1:8
  0078: ds_write2_b32 v1, v11, v4 offset0:5 offset1:6
  0080: ds_write2_b32 v1, v7, v6 offset0:3 offset1:4
  0088: ds_write_b32 v1, v1
L_0090:
  0090: s_mov_b64 exec, s[2:3]
  0094: s_waitcnt lgkmcnt(0)
  0098: s_barrier
  009c: v_mov_b32_e32 v3, 0
  00a0: s_mov_b64 s[12:13], exec
  00a4: ds_read2_b32 v[24:25], v3 offset0:3 offset1:6
  00ac: ds_read2_b32 v[3:4], v3 offset0:7 offset1:8
  00b4: v_cmpx_gt_u32_e32 64, v0
  00b8: s_cbranch_execz 0x9e                                 ; -> L_0334
  00bc: v_mov_b32_e32 v5, 0
  00c0: ds_read_b32 v6, v5 offset:20
  00c8: s_waitcnt lgkmcnt(0)
  00cc: v_cmp_eq_u32_e32 vcc, -1, v6
  00d0: v_readfirstlane_b32 s3, v6
  00d4: s_cbranch_vccnz 0x97                                 ; -> L_0334
  00d8: buffer_load_dword v7, v6, s[8:11], 0 offen
  00e0: ds_read_b32 v11, v5 offset:16
  00e8: s_mov_b32 s30, 0xffffff
  00f0: v_add_nc_u32_e32 v6, v6, v25
  00f4: s_xor_b64 s[6:7], s[0:1], -1
  00f8: s_waitcnt vmcnt(0)
  00fc: v_readfirstlane_b32 s4, v7
  0100: s_and_b32 s2, s4, s30
  0104: v_lshlrev_b32_e64 v7, v4, s2
  010c: v_add_nc_u32_e32 v6, v6, v7
  0110: v_readfirstlane_b32 s5, v6
  0114: s_nop 0
L_0118:
  0118: v_mov_b32_e32 v5, s4
  011c: v_mov_b32_e32 v8, s3
  0120: v_mov_b32_e32 v7, s5
  0124: s_and_saveexec_b64 s[2:3], s[6:7]
  0128: s_cbranch_execz 51                                   ; -> L_01f8
  012c: s_nop 0
  0130: v_add_nc_u32_e32 v6, s5, v25
  0134: v_mov_b32_e32 v8, -1
  0138: s_waitcnt lgkmcnt(0)
  013c: v_cmp_gt_u32_e32 vcc, v6, v11
  0140: s_cbranch_vccnz 43                                   ; -> L_01f0
  0144: s_nop 0
  0148: v_readfirstlane_b32 s19, v6
  014c: s_mov_b64 s[4:5], exec
  0150: s_mov_b64 s[14:15], exec
  0154: s_mov_b32 s21, 0
L_0158:
  0158: v_add_nc_u32_e32 v7, s19, v25
  015c: v_mov_b32_e32 v8, s19
  0160: s_nop 0
  0164: s_nop 0
  0168: buffer_load_dword v6, off, s[8:11], s19
  0170: s_add_i32 s21, s21, 1
  0174: s_waitcnt vmcnt(0)
  0178: v_readfirstlane_b32 s18, v6
  017c: v_mov_b32_e32 v5, s18
  0180: s_and_b32 s18, s18, s30
  0184: v_lshlrev_b32_e64 v9, v4, s18
  018c: s_mov_b64 s[18:19], exec
  0190: v_add_nc_u32_e32 v7, v7, v9
  0194: v_cmpx_ge_u32_e32 s21, v0
  0198: v_mov_b32_e32 v9, -1
  019c: s_andn2_b64 s[14:15], s[14:15], exec
  01a0: s_cbranch_scc0 9                                     ; -> L_01c8
  01a4: s_nop 0
  01a8: s_and_b64 exec, s[18:19], s[14:15]
  01ac: v_add_nc_u32_e32 v9, v7, v25
  01b0: v_cmp_gt_u32_e32 vcc, v9, v11
  01b4: v_readfirstlane_b32 s19, v9
  01b8: s_cbranch_vccz -25                                   ; -> L_0158
  01bc: s_nop 0
  01c0: v_mov_b32_e32 v9, 0
  01c4: s_nop 0
L_01c8:
  01c8: s_mov_b64 exec, s[4:5]
  01cc: s_mov_b64 s[4:5], exec
  01d0: v_cmpx_eq_u32_e32 -1, v9
  01d4: s_nop 0
  01d8: s_andn2_b64 exec, s[4:5], exec
  01dc: s_nop 0
  01e0: v_mov_b32_e32 v8, -1
  01e4: s_nop 0
  01e8: s_mov_b64 exec, s[4:5]
  01ec: s_branch 2                                           ; -> L_01f8
L_01f0:
  01f0: v_mov_b32_e32 v5, s4
  01f4: v_mov_b32_e32 v7, s5
L_01f8:
  01f8: s_mov_b64 exec, s[2:3]
  01fc: v_and_b32_e32 v9, 0xfffffe, v5
  0204: v_cmp_ne_u32_e32 vcc, -1, v8
  0208: v_cmp_lt_i32_e64 s[2:3], -1, v5
  0210: v_cmp_lt_u32_e64 s[4:5], 1, v9
  0218: s_and_b64 s[2:3], vcc, s[2:3]
  021c: s_and_b64 s[2:3], s[2:3], s[4:5]
  0220: s_and_b64 s[4:5], s[2:3], exec
  0224: s_bcnt1_i32_b64 s14, s[4:5]
  0228: s_and_saveexec_b64 s[2:3], s[2:3]
  022c: s_cbranch_execz 20                                   ; -> L_0280
  0230: v_mov_b32_e32 v9, 0
  0234: v_mbcnt_lo_u32_b32 v10, s4, 0
  023c: ds_read_b32 v9, v9 offset:4
  0244: v_mbcnt_hi_u32_b32 v10, s5, v10
  024c: s_mov_b64 s[4:5], exec
  0250: s_waitcnt lgkmcnt(0)
  0254: v_add_nc_u32_e32 v10, v9, v10
  0258: v_mov_b32_e32 v9, -1
  025c: v_cmpx_lt_u32_e32 v10, v24
  0260: v_lshlrev_b32_e32 v9, 2, v10
  0264: v_add_nc_u32_e32 v10, 0x2024, v9
  026c: v_mov_b32_e32 v9, v8
  0270: ds_write2st64_b32 v10, v5, v7 offset1:16
  0278: s_mov_b64 exec, s[4:5]
  027c: v_mov_b32_e32 v8, v9
L_0280:
  0280: s_mov_b64 exec, s[2:3]
  0284: s_mov_b64 s[4:5], exec
  0288: v_cmpx_eq_u32_e32 63, v0
  028c: s_cbranch_execz 32                                   ; -> L_0310
  0290: v_mov_b32_e32 v9, 0
  0294: v_cmp_ne_u32_e32 vcc, -1, v8
  0298: v_mov_b32_e32 v8, -1
  029c: ds_read_b32 v10, v9 offset:4
  02a4: s_waitcnt lgkmcnt(0)
  02a8: v_add_nc_u32_e32 v10, s14, v10
  02ac: ds_write_b32 v9, v10 offset:4
  02b4: s_and_saveexec_b64 s[14:15], vcc
  02b8: s_cbranch_execz 21                                   ; -> L_0310
  02bc: s_nop 0
  02c0: v_add_nc_u32_e32 v2, v7, v25
  02c4: v_cmp_ge_u32_e64 s[2:3], v10, v24
  02cc: v_mov_b32_e32 v8, -1
  02d0: v_cmp_gt_u32_e32 vcc, v2, v11
  02d4: s_or_b64 s[2:3], vcc, s[2:3]
  02d8: s_xor_b64 s[2:3], s[2:3], -1
  02dc: s_and_saveexec_b64 s[2:3], s[2:3]
  02e0: s_cbranch_execz 11                                   ; -> L_0310
  02e4: s_nop 0
  02e8: buffer_load_dword v5, v2, s[8:11], 0 offen
  02f0: v_mov_b32_e32 v8, v2
  02f4: s_waitcnt vmcnt(0)
  02f8: v_and_b32_e32 v7, 0xffffff, v5
  0300: v_lshlrev_b32_e32 v7, v4, v7
  0304: v_add3_u32 v7, v2, v25, v7
  030c: s_nop 0
L_0310:
  0310: s_mov_b64 exec, s[4:5]
  0314: v_readlane_b32 s3, v8, 63
  031c: v_readlane_b32 s4, v5, 63
  0324: v_readlane_b32 s5, v7, 63
  032c: s_cmp_eq_u32 s3, -1
  0330: s_cbranch_scc0 -135                                  ; -> L_0118
L_0334:
  0334: s_andn2_b64 exec, s[12:13], exec
  0338: s_cbranch_execz 0xa2                                 ; -> L_05c4
  033c: s_mov_b64 s[14:15], exec
  0340: v_cmpx_gt_u32_e32 0x80, v0
  0348: s_cbranch_execz 0x9e                                 ; -> L_05c4
  034c: v_mov_b32_e32 v5, 0
  0350: ds_read_b32 v6, v5 offset:16
  0358: s_waitcnt lgkmcnt(0)
  035c: v_cmp_eq_u32_e32 vcc, -1, v6
  0360: v_readfirstlane_b32 s6, v6
  0364: s_cbranch_vccnz 0x97                                 ; -> L_05c4
  0368: buffer_load_dword v7, v6, s[8:11], 0 offen
  0370: ds_read_b32 v5, v5 offset:20
  0378: s_mov_b32 s24, 0xffffff
  0380: s_waitcnt vmcnt(0)
  0384: v_readfirstlane_b32 s18, v7
  0388: v_sub_nc_u32_e32 v7, v6, v25
  038c: v_subrev_nc_u32_e32 v6, 64, v0
  0390: s_and_b32 s2, s18, s24
  0394: v_lshlrev_b32_e64 v8, v4, s2
  039c: v_cmp_ne_u32_e64 s[2:3], 0, v6
  03a4: v_cmp_eq_u32_e64 s[4:5], 63, v6
  03ac: v_sub_nc_u32_e32 v7, v7, v8
  03b0: v_readfirstlane_b32 s19, v7
  03b4: s_nop 0
L_03b8:
  03b8: v_mov_b32_e32 v14, s18
  03bc: v_mov_b32_e32 v8, s19
  03c0: v_mov_b32_e32 v9, s6
  03c4: s_and_saveexec_b64 s[6:7], s[2:3]
  03c8: s_cbranch_execz 51                                   ; -> L_0498
  03cc: s_nop 0
  03d0: v_sub_nc_u32_e32 v7, s19, v25
  03d4: v_mov_b32_e32 v9, -1
  03d8: s_waitcnt lgkmcnt(0)
  03dc: v_cmp_lt_i32_e32 vcc, v7, v5
  03e0: s_cbranch_vccnz 43                                   ; -> L_0490
  03e4: s_nop 0
  03e8: v_readfirstlane_b32 s23, v7
  03ec: s_mov_b64 s[18:19], exec
  03f0: s_mov_b64 s[20:21], exec
  03f4: s_mov_b32 s25, 0
L_03f8:
  03f8: v_mov_b32_e32 v9, s23
  03fc: s_add_i32 s25, s25, 1
  0400: s_nop 0
  0404: s_nop 0
  0408: buffer_load_dword v7, off, s[8:11], s23
  0410: s_waitcnt vmcnt(0)
  0414: v_readfirstlane_b32 s22, v7
  0418: v_mov_b32_e32 v14, s22
  041c: s_and_b32 s22, s22, s24
  0420: v_lshlrev_b32_e64 v8, v4, s22
  0428: v_sub_nc_u32_e32 v8, s23, v8
  042c: s_mov_b64 s[22:23], exec
  0430: v_sub_nc_u32_e32 v8, v8, v25
  0434: v_cmpx_ge_u32_e32 s25, v6
  0438: v_mov_b32_e32 v10, -1
  043c: s_andn2_b64 s[20:21], s[20:21], exec
  0440: s_cbranch_scc0 9                                     ; -> L_0468
  0444: s_nop 0
  0448: s_and_b64 exec, s[22:23], s[20:21]
  044c: v_sub_nc_u32_e32 v10, v8, v25
  0450: v_cmp_lt_i32_e32 vcc, v10, v5
  0454: v_readfirstlane_b32 s23, v10
  0458: s_cbranch_vccz -25                                   ; -> L_03f8
  045c: s_nop 0
  0460: v_mov_b32_e32 v10, 0
  0464: s_nop 0
L_0468:
  0468: s_mov_b64 exec, s[18:19]
  046c: s_mov_b64 s[18:19], exec
  0470: v_cmpx_eq_u32_e32 -1, v10
  0474: s_nop 0
  0478: s_andn2_b64 exec, s[18:19], exec
  047c: s_nop 0
  0480: v_mov_b32_e32 v9, -1
  0484: s_nop 0
  0488: s_mov_b64 exec, s[18:19]
  048c: s_branch 2                                           ; -> L_0498
L_0490:
  0490: v_mov_b32_e32 v14, s18
  0494: v_mov_b32_e32 v8, s19
L_0498:
  0498: s_mov_b64 exec, s[6:7]
  049c: v_cmp_ne_u32_e32 vcc, -1, v9
  04a0: v_cmp_gt_i32_e64 s[6:7], 0, v14
  04a8: s_and_b64 s[6:7], vcc, s[6:7]
  04ac: s_and_b64 s[18:19], s[6:7], exec
  04b0: s_bcnt1_i32_b64 s20, s[18:19]
  04b4: s_and_saveexec_b64 s[6:7], s[6:7]
  04b8: s_cbranch_execz 21                                   ; -> L_0510
  04bc: s_nop 0
  04c0: v_mov_b32_e32 v10, 0
  04c4: v_mbcnt_lo_u32_b32 v11, s18, 0
  04cc: ds_read_b32 v10, v10
  04d4: v_mbcnt_hi_u32_b32 v11, s19, v11
  04dc: s_mov_b64 s[18:19], exec
  04e0: s_waitcnt lgkmcnt(0)
  04e4: v_add_nc_u32_e32 v11, v10, v11
  04e8: v_mov_b32_e32 v10, -1
  04ec: v_cmpx_lt_u32_e32 v11, v24
  04f0: v_lshlrev_b32_e32 v10, 2, v11
  04f4: v_add_nc_u32_e32 v11, 36, v10
  04f8: v_mov_b32_e32 v10, v9
  04fc: ds_write2st64_b32 v11, v14, v8 offset1:16
  0504: s_nop 0
  0508: s_mov_b64 exec, s[18:19]
  050c: v_mov_b32_e32 v9, v10
L_0510:
  0510: s_mov_b64 exec, s[6:7]
  0514: s_and_saveexec_b64 s[18:19], s[4:5]
  0518: s_cbranch_execz 33                                   ; -> L_05a0
  051c: s_nop 0
  0520: v_mov_b32_e32 v10, 0
  0524: v_cmp_ne_u32_e32 vcc, -1, v9
  0528: v_mov_b32_e32 v9, -1
  052c: ds_read_b32 v11, v10
  0534: s_waitcnt lgkmcnt(0)
  0538: v_add_nc_u32_e32 v11, s20, v11
  053c: ds_write_b32 v10, v11
  0544: s_and_saveexec_b64 s[20:21], vcc
  0548: s_cbranch_execz 21                                   ; -> L_05a0
  054c: s_nop 0
  0550: v_sub_nc_u32_e32 v15, v8, v25
  0554: v_cmp_ge_u32_e64 s[6:7], v11, v24
  055c: v_mov_b32_e32 v9, -1
  0560: v_cmp_lt_i32_e32 vcc, v15, v5
  0564: s_or_b64 s[6:7], vcc, s[6:7]
  0568: s_xor_b64 s[6:7], s[6:7], -1
  056c: s_and_saveexec_b64 s[6:7], s[6:7]
  0570: s_cbranch_execz 11                                   ; -> L_05a0
  0574: s_nop 0
  0578: buffer_load_dword v14, v15, s[8:11], 0 offen
  0580: v_sub_nc_u32_e32 v9, v15, v25
  0584: s_waitcnt vmcnt(0)
  0588: v_and_b32_e32 v11, 0xffffff, v14
  0590: v_lshlrev_b32_e32 v8, v4, v11
  0594: v_sub_nc_u32_e32 v8, v9, v8
  0598: v_mov_b32_e32 v9, v15
  059c: s_nop 0
L_05a0:
  05a0: s_mov_b64 exec, s[18:19]
  05a4: v_readlane_b32 s6, v9, 63
  05ac: v_readlane_b32 s18, v14, 63
  05b4: v_readlane_b32 s19, v8, 63
  05bc: s_cmp_eq_u32 s6, -1
  05c0: s_cbranch_scc0 -131                                  ; -> L_03b8
L_05c4:
  05c4: s_mov_b64 exec, s[12:13]
  05c8: s_waitcnt lgkmcnt(0)
  05cc: s_barrier
  05d0: s_and_saveexec_b64 s[2:3], s[0:1]
  05d4: s_cbranch_execz 8                                    ; -> L_05f8
  05d8: v_mov_b32_e32 v7, 0
  05dc: ds_read2_b32 v[5:6], v7 offset1:1
  05e4: s_waitcnt lgkmcnt(0)
  05e8: v_min_u32_e32 v5, v5, v24
  05ec: v_min_u32_e32 v6, v6, v24
  05f0: ds_write2_b32 v7, v5, v6 offset1:1
L_05f8:
  05f8: s_mov_b64 exec, s[2:3]
  05fc: s_waitcnt lgkmcnt(0)
  0600: s_barrier
  0604: v_mov_b32_e32 v1, 0
  0608: s_mov_b64 s[2:3], exec
  060c: ds_read_b32 v1, v1
  0614: s_waitcnt lgkmcnt(0)
  0618: v_cmpx_lt_u32_e32 v0, v1
  061c: s_cbranch_execz 0xac                                 ; -> L_08d0
  0620: s_load_dwordx4 s[4:7], s[16:17], 64
  0628: v_lshlrev_b32_e32 v1, 1, v25
  062c: v_mov_b32_e32 v5, v0
  0630: s_mov_b64 s[12:13], exec
  0634: s_mov_b64 s[14:15], exec
  0638: s_mov_b32 s28, 0xf0070000                            ; 0xf0070000=f16(0,-8248)
  0640: v_sub_nc_u32_e32 v1, 0, v1
  0644: s_mov_b32 s29, 0x10ca7e0
  064c: s_branch 2                                           ; -> L_0658
L_0650:
  0650: s_and_b64 exec, s[18:19], s[14:15]
  0654: s_nop 0
L_0658:
  0658: v_lshlrev_b32_e32 v8, 2, v5
  065c: v_mov_b32_e32 v6, 0
  0660: s_mov_b32 s31, 0
  0664: ds_read_b32 v7, v8 offset:4132
  066c: ds_read_b32 v9, v6 offset:4
  0674: s_waitcnt lgkmcnt(0)
  0678: v_add_nc_u32_e32 v6, v7, v25
  067c: v_cmp_eq_u32_e32 vcc, 0, v9
  0680: v_mov_b32_e32 v11, v6
  0684: s_cbranch_vccnz 0x78                                 ; -> L_0868
  0688: ds_read_b32 v8, v8 offset:36
  0690: s_mov_b64 s[18:19], exec
  0694: s_mov_b64 s[20:21], exec
  0698: s_waitcnt lgkmcnt(0)
  069c: v_and_b32_e32 v9, 0xffffff, v8
  06a4: v_add_nc_u32_e32 v8, v9, v3
L_06a8:
  06a8: s_lshl_b32 s24, s31, 2
  06ac: s_mov_b64 s[22:23], exec
  06b0: v_mov_b32_e32 v10, s24
  06b4: ds_read_b32 v21, v10 offset:12324
  06bc: s_waitcnt lgkmcnt(0)
  06c0: v_cmpx_ge_u32_e32 v21, v7
  06c4: s_nop 0
  06c8: v_mov_b32_e32 v11, v6
  06cc: s_andn2_b64 s[20:21], s[20:21], exec
  06d0: s_cbranch_scc0 99                                    ; -> L_0860
  06d4: s_nop 0
  06d8: s_and_b64 exec, s[22:23], s[20:21]
  06dc: s_add_i32 s30, s24, 0x2024
  06e4: s_mov_b64 s[22:23], exec
  06e8: s_mov_b64 s[24:25], exec
  06ec: s_branch 2                                           ; -> L_06f8
L_06f0:
  06f0: s_and_b64 exec, s[26:27], s[24:25]
  06f4: s_nop 0
L_06f8:
  06f8: v_mov_b32_e32 v11, s30
  06fc: s_mov_b64 s[26:27], exec
  0700: ds_read_b32 v15, v11
  0708: s_waitcnt lgkmcnt(0)
  070c: v_not_b32_e32 v11, v15
  0710: v_ashrrev_i32_e32 v14, 31, v11
  0714: v_and_b32_e32 v11, v15, v14
  0718: v_and_b32_e32 v11, 0xffffff, v11
  0720: v_cmpx_lt_u32_e32 v11, v8
  0724: s_nop 0
  0728: v_mov_b32_e32 v16, -1
  072c: s_andn2_b64 s[24:25], s[24:25], exec
  0730: s_cbranch_scc0 31                                    ; -> L_07b0
  0734: s_nop 0
  0738: s_and_b64 exec, s[26:27], s[24:25]
  073c: v_sub_nc_u32_e32 v13, v11, v8
  0740: s_mov_b64 s[26:27], exec
  0744: v_cmp_gt_u32_e32 vcc, 3, v13
  0748: v_cndmask_b32_e32 v14, v13, v11, vcc
  074c: v_and_b32_e32 v13, 0x7f000000, v15
  0754: v_cndmask_b32_e64 v16, 0, 0x80000000, vcc            ; 0x80000000=-0f
  0760: v_cndmask_b32_e64 v12, 0, -1, vcc
  0768: v_and_b32_e32 v17, 0xffffff, v14
  0770: v_add_nc_u32_e32 v13, 0x1000000, v13
  0778: v_and_b32_e32 v18, 0x7f000000, v13
  0780: v_or3_b32 v16, v16, v18, v17
  0788: v_mov_b32_e32 v17, s30
  078c: ds_cmpst_rtn_b32 v16, v17, v15, v16
  0794: s_waitcnt lgkmcnt(0)
  0798: v_cmpx_eq_u32_e32 v16, v15
  079c: s_nop 0
  07a0: v_mov_b32_e32 v16, 0
  07a4: s_andn2_b64 s[24:25], s[24:25], exec
  07a8: s_cbranch_scc1 -47                                   ; -> L_06f0
  07ac: s_nop 0
L_07b0:
  07b0: s_mov_b64 exec, s[22:23]
  07b4: s_mov_b64 s[22:23], exec
  07b8: v_cmpx_eq_u32_e32 -1, v16
  07bc: s_nop 0
  07c0: v_mov_b32_e32 v11, -1
  07c4: s_nop 0
  07c8: s_andn2_b64 exec, s[22:23], exec
  07cc: s_cbranch_execz 20                                   ; -> L_0820
  07d0: v_lshlrev_b32_e32 v15, v4, v14
  07d4: v_cmp_eq_u32_e32 vcc, -1, v12
  07d8: v_sub_nc_u32_e32 v14, v21, v15
  07dc: v_cndmask_b32_e32 v9, v9, v11, vcc
  07e0: v_add_nc_u32_e32 v14, v14, v1
  07e4: v_and_b32_e32 v11, 0xffffff, v9
  07ec: v_cndmask_b32_e32 v10, v14, v21, vcc
  07f0: v_or3_b32 v12, v13, v11, 0x80000000                  ; 0x80000000=-0f
  07fc: v_lshlrev_b32_e32 v11, v4, v9
  0800: v_mov_b32_e32 v13, s28
  0804: v_sub_nc_u32_e32 v11, v10, v11
  0808: buffer_store_dwordx2 v[12:13], v10, s[8:11], 0 offen
  0810: v_mov_b32_e32 v13, s29
  0814: v_sub_nc_u32_e32 v14, v11, v25
  0818: buffer_store_dwordx2 v[12:13], v14, s[8:11], 0 offen
L_0820:
  0820: s_mov_b64 exec, s[22:23]
  0824: s_mov_b64 s[22:23], exec
  0828: v_cmpx_ne_u32_e32 -1, v11
  082c: s_nop 0
  0830: s_andn2_b64 s[20:21], s[20:21], exec
  0834: s_cbranch_scc0 10                                    ; -> L_0860
  0838: s_and_b64 exec, s[22:23], s[20:21]
  083c: v_mov_b32_e32 v10, 0
  0840: s_add_i32 s31, s31, 1
  0844: v_mov_b32_e32 v11, v6
  0848: ds_read_b32 v10, v10 offset:4
  0850: s_waitcnt lgkmcnt(0)
  0854: v_cmp_ge_u32_e32 vcc, s31, v10
  0858: s_cbranch_vccz -109                                  ; -> L_06a8
  085c: s_nop 0
L_0860:
  0860: s_mov_b64 exec, s[18:19]
  0864: s_nop 0
L_0868:
  0868: s_mov_b64 s[18:19], exec
  086c: v_cmpx_ne_u32_e32 v6, v11
  0870: s_cbranch_execz 11                                   ; -> L_08a0
  0874: s_nop 0
  0878: v_mov_b32_e32 v7, 0
  087c: v_mov_b32_e32 v8, 1
  0880: ds_add_rtn_u32 v9, v7, v8 offset:8
  0888: s_waitcnt lgkmcnt(0)
  088c: buffer_store_dword v6, v9, s[4:7], 0 idxen
  0894: buffer_store_dword v11, v9, s[4:7], 0 idxen offset:4
  089c: s_nop 0
L_08a0:
  08a0: s_mov_b64 exec, s[18:19]
  08a4: v_mov_b32_e32 v6, 0
  08a8: v_add_nc_u32_e32 v5, 0x80, v5
  08b0: s_mov_b64 s[18:19], exec
  08b4: ds_read_b32 v6, v6
  08bc: s_waitcnt lgkmcnt(0)
  08c0: v_cmpx_ge_u32_e32 v5, v6
  08c4: s_nop 0
  08c8: s_andn2_b64 s[14:15], s[14:15], exec
  08cc: s_cbranch_scc1 -160                                  ; -> L_0650
L_08d0:
  08d0: s_mov_b64 exec, s[2:3]
  08d4: s_waitcnt lgkmcnt(0)
  08d8: s_waitcnt_vscnt null, 0
  08dc: s_barrier
  08e0: v_mov_b32_e32 v1, 0
  08e4: s_mov_b64 s[2:3], exec
  08e8: ds_read_b32 v1, v1 offset:4
  08f0: s_waitcnt lgkmcnt(0)
  08f4: v_cmpx_lt_u32_e32 v0, v1
  08f8: s_cbranch_execz 21                                   ; -> L_0950
  08fc: v_mov_b32_e32 v3, v0
  0900: s_mov_b64 s[4:5], exec
  0904: s_mov_b64 s[6:7], exec
  0908: s_branch 3                                           ; -> L_0918
  090c: s_nop 0
L_0910:
  0910: s_and_b64 exec, s[12:13], s[6:7]
  0914: s_nop 0
L_0918:
  0918: v_lshlrev_b32_e32 v5, 2, v3
  091c: v_add_nc_u32_e32 v3, 0x80, v3
  0924: s_mov_b64 s[12:13], exec
  0928: v_add_nc_u32_e32 v5, 0x2024, v5
  0930: ds_read2st64_b32 v[5:6], v5 offset1:16
  0938: s_waitcnt lgkmcnt(0)
  093c: buffer_store_dword v5, v6, s[8:11], 0 offen
  0944: v_cmpx_ge_u32_e32 v3, v1
  0948: s_andn2_b64 s[6:7], s[6:7], exec
  094c: s_cbranch_scc1 -16                                   ; -> L_0910
L_0950:
  0950: s_mov_b64 exec, s[2:3]
  0954: v_mov_b32_e32 v1, 0
  0958: s_mov_b64 s[2:3], exec
  095c: ds_read_b32 v1, v1
  0964: s_waitcnt lgkmcnt(0)
  0968: v_cmpx_lt_u32_e32 v0, v1
  096c: s_cbranch_execz 20                                   ; -> L_09c0
  0970: v_mov_b32_e32 v3, v0
  0974: s_mov_b64 s[4:5], exec
  0978: s_mov_b64 s[6:7], exec
  097c: s_branch 2                                           ; -> L_0988
L_0980:
  0980: s_and_b64 exec, s[12:13], s[6:7]
  0984: s_nop 0
L_0988:
  0988: v_lshlrev_b32_e32 v5, 2, v3
  098c: v_add_nc_u32_e32 v3, 0x80, v3
  0994: s_mov_b64 s[12:13], exec
  0998: v_add_nc_u32_e32 v5, 36, v5
  099c: ds_read2st64_b32 v[5:6], v5 offset1:16
  09a4: s_waitcnt lgkmcnt(0)
  09a8: buffer_store_dword v5, v6, s[8:11], 0 offen
  09b0: v_cmpx_ge_u32_e32 v3, v1
  09b4: s_nop 0
  09b8: s_andn2_b64 s[6:7], s[6:7], exec
  09bc: s_cbranch_scc1 -16                                   ; -> L_0980
L_09c0:
  09c0: s_mov_b64 exec, s[2:3]
  09c4: s_waitcnt vmcnt(0), lgkmcnt(0)
  09c8: s_waitcnt_vscnt null, 0
  09cc: s_barrier
  09d0: v_mov_b32_e32 v1, 0
  09d4: s_mov_b64 s[2:3], exec
  09d8: ds_read_b32 v1, v1 offset:4
  09e0: s_waitcnt lgkmcnt(0)
  09e4: v_cmpx_lt_u32_e32 v0, v1
  09e8: s_cbranch_execz 25                                   ; -> L_0a50
  09ec: s_mov_b64 s[4:5], exec
  09f0: s_mov_b64 s[6:7], exec
  09f4: s_branch 2                                           ; -> L_0a00
L_09f8:
  09f8: s_and_b64 exec, s[12:13], s[6:7]
  09fc: s_nop 0
L_0a00:
  0a00: v_lshlrev_b32_e32 v3, 2, v0
  0a04: v_add_nc_u32_e32 v0, 0x80, v0
  0a0c: s_mov_b64 s[12:13], exec
  0a10: ds_read_b32 v3, v3 offset:12324
  0a18: s_waitcnt lgkmcnt(0)
  0a1c: buffer_load_dword v5, v3, s[8:11], 0 offen
  0a24: v_sub_nc_u32_e32 v3, v3, v25
  0a28: s_waitcnt vmcnt(0)
  0a2c: v_and_b32_e32 v6, 0xffffff, v5
  0a34: v_lshlrev_b32_e32 v6, v4, v6
  0a38: v_sub_nc_u32_e32 v3, v3, v6
  0a3c: buffer_store_dword v5, v3, s[8:11], 0 offen
  0a44: v_cmpx_ge_u32_e32 v0, v1
  0a48: s_andn2_b64 s[6:7], s[6:7], exec
  0a4c: s_cbranch_scc1 -22                                   ; -> L_09f8
L_0a50:
  0a50: s_mov_b64 exec, s[2:3]
  0a54: s_and_saveexec_b64 s[0:1], s[0:1]
  0a58: s_cbranch_execz 1                                    ; -> L_0a60
  0a5c: s_branch 2                                           ; -> L_0a68
L_0a60:
  0a60: s_endpgm
  0a64: s_nop 0
L_0a68:
  0a68: v_mov_b32_e32 v0, 0
  0a6c: s_load_dwordx4 s[0:3], s[16:17], 32
  0a74: v_mov_b32_e32 v1, 1
  0a78: v_mov_b32_e32 v2, 1
  0a7c: ds_read_b32 v0, v0 offset:8
  0a84: s_waitcnt lgkmcnt(0)
  0a88: buffer_store_dwordx3 v[0:2], off, s[0:3], 0
  0a90: s_endpgm
