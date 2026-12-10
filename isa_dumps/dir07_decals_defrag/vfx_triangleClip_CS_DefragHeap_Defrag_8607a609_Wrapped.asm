; ============================================================================
; SHADER: vfx_triangleClip:CS_DefragHeap_Defrag_8607a609_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x710 (1448B, header) | INSNS: 307 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (6 entries):
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 11 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 12 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=  6 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=  7 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 10 stride=1 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=  5 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=75 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=76 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=77 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=78 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=11 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=12 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=6 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=7 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=5 tbl_off=0x028
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s4, s5
  0008: s_mov_b32 s5, 0
  000c: s_mov_b32 s47, 0
  0010: s_load_dwordx4 s[0:3], s[4:5], 64
  0018: s_mov_b64 s[28:29], exec
  001c: v_cmpx_eq_u32_e32 0, v0
  0020: s_cbranch_execz 1                                    ; -> L_0028
  0024: s_branch 34                                          ; -> L_00b0
L_0028:
  0028: s_mov_b64 exec, s[28:29]
  002c: v_mov_b32_e32 v3, 0
  0030: s_waitcnt lgkmcnt(0)
  0034: ds_read_b32 v1, v3 offset:8
  003c: s_waitcnt lgkmcnt(0)
  0040: v_cmp_eq_u32_e32 vcc, -1, v1
  0044: s_cbranch_vccnz 0xe0                                 ; -> L_03c8
  0048: ds_read_b32 v3, v3
  0050: v_lshlrev_b32_e32 v2, 4, v0
  0054: s_waitcnt lgkmcnt(0)
  0058: v_cmpx_lt_u32_e32 v2, v3
  005c: s_cbranch_execz 0xda                                 ; -> L_03c8
  0060: v_mov_b32_e32 v0, 0
  0064: v_add_nc_u32_e32 v8, v1, v2
  0068: ds_read_b32 v0, v0 offset:12
  0070: s_waitcnt lgkmcnt(0)
  0074: v_add_nc_u32_e32 v4, v0, v2
  0078: v_add_nc_u32_e32 v2, 0x400, v2
  0080: buffer_load_dwordx4 v[4:7], v4, s[0:3], 0 offen
  0088: s_waitcnt vmcnt(0)
  008c: buffer_store_dwordx4 v[4:7], v8, s[0:3], 0 offen
  0094: v_cmpx_lt_u32_e32 v2, v3
  0098: s_cbranch_execz 0xcb                                 ; -> L_03c8
  009c: v_mov_b32_e32 v3, 0
  00a0: s_mov_b64 s[4:5], exec
  00a4: ds_read_b32 v3, v3
  00ac: s_branch 0xb8                                        ; -> L_0390
L_00b0:
  00b0: s_load_dwordx4 s[8:11], s[4:5], 0xa0
  00b8: s_load_dwordx4 s[20:23], s[4:5], null
  00c0: v_mov_b32_e32 v2, 0
  00c4: s_load_dwordx4 s[16:19], s[4:5], 96
  00cc: s_waitcnt lgkmcnt(0)
  00d0: s_buffer_load_dword s36, s[8:11], 12
  00d8: s_buffer_load_dwordx8 s[8:15], s[8:11], 16
  00e0: s_waitcnt lgkmcnt(0)
  00e4: v_mov_b32_e32 v1, s36
  00e8: ds_write2_b32 v2, v2, v1 offset1:1
  00f0: v_mov_b32_e32 v1, s12
  00f4: buffer_load_dword v1, v1, s[20:23], 0 idxen
  00fc: s_waitcnt vmcnt(0)
  0100: v_readfirstlane_b32 s37, v1
  0104: s_cmp_eq_u32 s37, 0
  0108: s_cbranch_scc1 0xf2                                  ; -> L_04d4
  010c: s_load_dwordx4 s[24:27], s[4:5], 32
  0114: v_mov_b32_e32 v1, s6
  0118: v_cvt_f32_u32_e32 v3, s14
  011c: s_sub_i32 s12, 0, s14
  0120: s_mov_b32 s38, 0xffffff
  0128: s_lshl_b32 s11, s9, 1
  012c: s_and_b32 s15, s36, 31
  0130: v_rcp_iflag_f32_e32 v3, v3
  0134: s_sub_i32 s40, 0, s11
  0138: s_mov_b32 s39, 0xf0070000                            ; 0xf0070000=f16(0,-8248)
  0140: s_mov_b32 s43, 0x7f000000
  0148: v_mul_legacy_f32_e32 v3, 0x4f7ffffe, v3
  0150: s_waitcnt lgkmcnt(0)
  0154: buffer_load_dword v1, v1, s[24:27], 0 idxen
  015c: v_nop
  0160: s_mov_b64 s[24:25], exec
  0164: v_cvt_u32_f32_e32 v3, v3
  0168: s_mov_b64 s[26:27], exec
  016c: v_readfirstlane_b32 s6, v3
  0170: s_mul_i32 s30, s12, s6
  0174: s_mul_hi_u32 s30, s6, s30
  0178: s_add_i32 s6, s6, s30
  017c: s_waitcnt vmcnt(0)
  0180: v_readfirstlane_b32 s7, v1
  0184: s_nop 0
  0188: s_nop 0
  018c: s_nop 0
  0190: s_nop 0
  0194: s_nop 0
  0198: buffer_load_dwordx2 v[1:2], off, s[0:3], s7
  01a0: s_waitcnt vmcnt(0)
  01a4: v_readfirstlane_b32 s12, v1
  01a8: v_readfirstlane_b32 s11, v2
  01ac: s_and_b32 s60, s12, s38
  01b0: s_lshl_b32 s12, s60, s15
  01b4: s_add_i32 s8, s60, s8
  01b8: s_add_i32 s42, s12, s9
  01bc: s_nop 0
L_01c0:
  01c0: v_mov_b32_e32 v1, s47
  01c4: buffer_load_dword v1, v1, s[20:23], 0 idxen
  01cc: s_waitcnt vmcnt(0)
  01d0: v_readfirstlane_b32 s44, v1
  01d4: s_cmp_ge_u32 s44, s7
  01d8: s_cbranch_scc1 0x7d                                  ; -> L_03d0
  01dc: s_nop 0
  01e0: s_mov_b64 s[30:31], exec
  01e4: s_mov_b64 s[32:33], exec
  01e8: s_branch 3                                           ; -> L_01f8
  01ec: s_nop 0
L_01f0:
  01f0: s_and_b64 exec, s[34:35], s[32:33]
  01f4: s_nop 0
L_01f8:
  01f8: buffer_load_dword v1, off, s[0:3], s44
  0200: s_waitcnt vmcnt(0)
  0204: v_readfirstlane_b32 s45, v1
  0208: s_and_b32 s34, s45, s38
  020c: v_mov_b32_e32 v1, s34
  0210: s_cmp_lt_u32 s34, s8
  0214: s_cbranch_scc1 90                                    ; -> L_0380
  0218: s_and_b32 s34, s45, s43
  021c: s_sub_i32 s35, s45, s8
  0220: s_add_i32 s34, s34, 0x1000000
  0228: s_and_b32 s35, s35, s38
  022c: s_and_b32 s46, s34, s43
  0230: v_mov_b32_e32 v4, s45
  0234: s_or_b32 s35, s46, s35
  0238: v_mov_b32_e32 v2, s34
  023c: v_mov_b32_e32 v3, s35
  0240: s_mov_b64 s[34:35], exec
  0244: buffer_atomic_cmpswap v[3:4], off, s[0:3], s44 glc
  024c: s_waitcnt vmcnt(0)
  0250: v_cmpx_eq_u32_e32 s45, v3
  0254: s_nop 0
  0258: v_mov_b32_e32 v3, 0
  025c: s_andn2_b64 s[32:33], s[32:33], exec
  0260: s_cbranch_scc1 -29                                   ; -> L_01f0
  0264: s_nop 0
L_0268:
  0268: s_mov_b64 exec, s[30:31]
  026c: s_mov_b64 s[30:31], exec
  0270: v_cmpx_eq_u32_e32 -1, v3
  0274: s_nop 0
  0278: v_mov_b32_e32 v1, -1
  027c: s_nop 0
  0280: s_andn2_b64 exec, s[30:31], exec
  0284: s_cbranch_execz 16                                   ; -> L_02c8
  0288: v_subrev_nc_u32_e32 v1, s8, v1
  028c: v_or_b32_e32 v2, s60, v2
  0290: v_mov_b32_e32 v3, s39
  0294: v_lshlrev_b32_e32 v1, s15, v1
  0298: v_or_b32_e32 v2, 0x80000000, v2                      ; 0x80000000=-0f
  02a0: v_sub_nc_u32_e32 v1, s44, v1
  02a4: v_add_nc_u32_e32 v4, s40, v1
  02a8: v_subrev_nc_u32_e32 v1, s12, v4
  02ac: buffer_store_dwordx2 v[2:3], v4, s[0:3], 0 offen
  02b4: v_mov_b32_e32 v3, s11
  02b8: v_subrev_nc_u32_e32 v5, s9, v1
  02bc: buffer_store_dwordx2 v[2:3], v5, s[0:3], 0 offen
  02c4: s_nop 0
L_02c8:
  02c8: s_mov_b64 exec, s[30:31]
  02cc: v_mov_b32_e32 v2, -1
  02d0: s_mov_b64 s[30:31], exec
  02d4: v_cmpx_ne_u32_e32 -1, v1
  02d8: s_cbranch_execz 27                                   ; -> L_0348
  02dc: s_nop 0
  02e0: v_add_nc_u32_e32 v2, s42, v1
  02e4: s_mov_b64 s[32:33], exec
  02e8: v_subrev_nc_u32_e32 v3, s10, v2
  02ec: v_mul_hi_u32 v4, v3, s6
  02f4: v_mul_lo_u32 v5, v4, s14
  02fc: v_sub_nc_u32_e32 v3, v3, v5
  0300: v_add_nc_u32_e32 v5, 1, v4
  0304: v_cmp_le_u32_e32 vcc, s14, v3
  0308: v_subrev_nc_u32_e32 v6, s14, v3
  030c: v_cndmask_b32_e32 v4, v4, v5, vcc
  0310: v_cndmask_b32_e32 v3, v3, v6, vcc
  0314: v_add_nc_u32_e32 v5, 1, v4
  0318: v_cmp_le_u32_e32 vcc, s14, v3
  031c: v_cndmask_b32_e32 v3, v4, v5, vcc
  0320: v_cmpx_gt_u32_e32 s13, v3
  0324: s_cbranch_execz 6                                    ; -> L_0340
  0328: v_lshlrev_b32_e32 v3, 2, v3
  032c: s_nop 0
  0330: s_nop 0
  0334: buffer_atomic_umin v2, v3, s[16:19], 0 offen
  033c: s_nop 0
L_0340:
  0340: s_mov_b64 exec, s[32:33]
  0344: v_mov_b32_e32 v2, 0
L_0348:
  0348: s_mov_b64 exec, s[30:31]
  034c: v_cmp_eq_u32_e32 vcc, -1, v2
  0350: s_xor_b64 s[30:31], vcc, -1
  0354: s_and_saveexec_b64 s[30:31], s[30:31]
  0358: v_mov_b32_e32 v2, 0
  035c: s_andn2_b64 s[26:27], s[26:27], exec
  0360: s_cbranch_scc0 28                                    ; -> L_03d4
  0364: s_nop 0
  0368: s_and_b64 exec, s[30:31], s[26:27]
  036c: s_add_i32 s47, s47, 1
  0370: s_cmp_ge_u32 s47, s37
  0374: s_cbranch_scc0 -110                                  ; -> L_01c0
  0378: s_branch 21                                          ; -> L_03d0
  037c: s_nop 0
L_0380:
  0380: v_mov_b32_e32 v3, -1
  0384: s_branch -72                                         ; -> L_0268
L_0388:
  0388: s_and_b64 exec, s[6:7], s[4:5]
  038c: s_nop 0
L_0390:
  0390: v_add_nc_u32_e32 v4, v0, v2
  0394: v_add_nc_u32_e32 v8, v1, v2
  0398: v_add_nc_u32_e32 v2, 0x400, v2
  03a0: s_mov_b64 s[6:7], exec
  03a4: buffer_load_dwordx4 v[4:7], v4, s[0:3], 0 offen
  03ac: s_waitcnt vmcnt(0)
  03b0: buffer_store_dwordx4 v[4:7], v8, s[0:3], 0 offen
  03b8: s_waitcnt lgkmcnt(0)
  03bc: v_cmpx_ge_u32_e32 v2, v3
  03c0: s_andn2_b64 s[4:5], s[4:5], exec
  03c4: s_cbranch_scc1 -16                                   ; -> L_0388
L_03c8:
  03c8: s_endpgm
  03cc: s_nop 0
L_03d0:
  03d0: v_mov_b32_e32 v2, -1
L_03d4:
  03d4: s_mov_b64 exec, s[24:25]
  03d8: s_mov_b64 s[20:21], exec
  03dc: v_cmpx_eq_u32_e32 -1, v2
  03e0: s_andn2_b64 exec, s[20:21], exec
  03e4: s_cbranch_execz 58                                   ; -> L_04d0
  03e8: buffer_load_dword v2, off, s[0:3], s7
  03f0: s_brev_b32 s22, -2
  03f4: s_sub_i32 s24, s7, s10
  03f8: s_waitcnt vmcnt(0)
  03fc: v_readfirstlane_b32 s8, v2
  0400: s_and_b32 s8, s8, s22
  0404: v_mov_b32_e32 v2, s8
  0408: buffer_store_dword v2, off, s[0:3], s7
  0410: buffer_load_dword v2, off, s[0:3], s7
  0418: s_waitcnt vmcnt(0)
  041c: v_readfirstlane_b32 s8, v2
  0420: s_and_b32 s23, s8, 0xffffff
  0428: s_add_i32 s8, s7, s9
  042c: s_lshl_b32 s15, s23, s15
  0430: s_mul_hi_u32 s23, s24, s6
  0434: s_add_i32 s15, s8, s15
  0438: s_mul_i32 s26, s23, s14
  043c: buffer_load_dword v2, off, s[0:3], s15
  0444: s_sub_i32 s24, s24, s26
  0448: s_add_i32 s25, s23, 1
  044c: s_waitcnt vmcnt(0)
  0450: v_readfirstlane_b32 s30, v2
  0454: s_and_b32 s6, s30, s22
  0458: s_cmp_le_u32 s14, s24
  045c: v_mov_b32_e32 v2, s6
  0460: s_cselect_b32 s22, s25, s23
  0464: s_sub_i32 s23, s24, s14
  0468: s_cmp_le_u32 s14, s24
  046c: s_cselect_b32 s24, s23, s24
  0470: s_add_i32 s23, s22, 1
  0474: s_cmp_le_u32 s14, s24
  0478: buffer_store_dword v2, off, s[0:3], s15
  0480: s_cselect_b32 s6, s23, s22
  0484: s_cmp_ge_u32 s6, s13
  0488: s_cbranch_scc1 4                                     ; -> L_049c
  048c: v_mov_b32_e32 v2, s7
  0490: s_lshl_b32 s6, s6, 2
  0494: buffer_atomic_umin v2, off, s[16:19], s6
L_049c:
  049c: v_nop
  04a0: s_load_dwordx4 s[4:7], s[4:5], 0x80
  04a8: v_mov_b32_e32 v2, 0
  04ac: v_mov_b32_e32 v3, s8
  04b0: v_mov_b32_e32 v4, s12
  04b4: ds_write2_b32 v2, v1, v3 offset0:2 offset1:3
  04bc: ds_write_b32 v2, v4
  04c4: s_waitcnt lgkmcnt(0)
  04c8: buffer_store_dword v1, off, s[4:7], s11
L_04d0:
  04d0: s_mov_b64 exec, s[20:21]
L_04d4:
  04d4: v_mov_b32_e32 v1, 0
  04d8: ds_read_b32 v1, v1 offset:8
  04e0: s_waitcnt lgkmcnt(0)
  04e4: v_cmp_eq_u32_e32 vcc, -1, v1
  04e8: s_cbranch_vccnz -305                                 ; -> L_0028
  04ec: v_subrev_nc_u32_e32 v2, s9, v1
  04f0: v_cvt_f32_u32_e32 v3, s14
  04f4: v_add_nc_u32_e32 v1, s9, v1
  04f8: s_and_b32 s5, s36, 31
  04fc: buffer_load_dword v2, v2, s[0:3], 0 offen
  0504: v_rcp_iflag_f32_e32 v3, v3
  0508: v_mul_legacy_f32_e32 v3, 0x4f7ffffe, v3
  0510: s_waitcnt vmcnt(0)
  0514: v_readfirstlane_b32 s4, v2
  0518: v_cvt_u32_f32_e32 v2, v3
  051c: s_and_b32 s4, s4, 0xffffff
  0524: s_lshl_b32 s5, s4, s5
  0528: v_readfirstlane_b32 s4, v2
  052c: v_add_nc_u32_e32 v1, s5, v1
  0530: s_sub_i32 s5, 0, s14
  0534: s_mul_i32 s5, s5, s4
  0538: v_subrev_nc_u32_e32 v2, s10, v1
  053c: s_mul_hi_u32 s5, s4, s5
  0540: s_add_i32 s4, s4, s5
  0544: v_mul_hi_u32 v3, v2, s4
  054c: v_mul_lo_u32 v4, v3, s14
  0554: v_sub_nc_u32_e32 v2, v2, v4
  0558: v_add_nc_u32_e32 v4, 1, v3
  055c: v_cmp_le_u32_e32 vcc, s14, v2
  0560: v_subrev_nc_u32_e32 v5, s14, v2
  0564: v_cmp_le_u32_e64 s[4:5], s14, v2
  056c: v_cndmask_b32_e32 v3, v3, v4, vcc
  0570: v_cndmask_b32_e64 v2, v2, v5, s[4:5]
  0578: v_readfirstlane_b32 s4, v3
  057c: v_readfirstlane_b32 s5, v2
  0580: s_add_i32 s6, s4, 1
  0584: s_cmp_le_u32 s14, s5
  0588: s_cselect_b32 s4, s6, s4
  058c: s_cmp_ge_u32 s4, s13
  0590: s_cbranch_scc1 -347                                  ; -> L_0028
  0594: s_lshl_b32 s4, s4, 2
  0598: buffer_atomic_umin v1, off, s[16:19], s4
  05a0: s_branch -351                                        ; -> L_0028
  05a4: s_endpgm
