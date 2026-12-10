; ============================================================================
; SHADER: vfx_triangleClip:CS_DefragHeap_ProcessFreeRequests_e72cb06f_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x7e4 (1660B, header) | INSNS: 313 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=  6 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=  7 stride=1 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=  5 stride=0 dw=4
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
;   slot= 1 type=table          sgpr=s5..s5 base_reg=7 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=5 tbl_off=0x010
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s3, 0
  000c: v_mov_b32_e32 v2, 0
  0010: s_load_dwordx4 s[12:15], s[2:3], 64
  0018: s_waitcnt lgkmcnt(0)
  001c: s_buffer_load_dwordx2 s[20:21], s[12:15], 36
  0024: s_load_dwordx4 s[8:11], s[2:3], null
  002c: s_load_dwordx4 s[4:7], s[2:3], 32
  0034: s_waitcnt lgkmcnt(0)
  0038: v_cmp_gt_u32_e32 vcc, s20, v0
  003c: v_cndmask_b32_e64 v1, 0, -1, vcc
  0044: s_and_saveexec_b64 s[0:1], vcc
  0048: s_cbranch_execz 25                                   ; -> L_00b0
  004c: v_mov_b32_e32 v2, v0
  0050: s_mov_b64 s[2:3], exec
  0054: s_mov_b64 s[16:17], exec
  0058: s_branch 3                                           ; -> L_0068
  005c: s_nop 0
L_0060:
  0060: s_and_b64 exec, s[18:19], s[16:17]
  0064: s_nop 0
L_0068:
  0068: v_lshlrev_b32_e32 v3, 2, v2
  006c: v_add_nc_u32_e32 v2, 0x400, v2
  0074: v_mov_b32_e32 v5, -1
  0078: s_mov_b64 s[18:19], exec
  007c: buffer_load_dword v4, v3, s[4:7], 0 offen
  0084: ds_write_b32 v3, v5
  008c: s_waitcnt vmcnt(0)
  0090: ds_write2st64_b32 v3, v5, v4 offset0:16 offset1:32
  0098: v_cmpx_le_u32_e32 s20, v2
  009c: s_nop 0
  00a0: s_andn2_b64 s[16:17], s[16:17], exec
  00a4: s_cbranch_scc1 -18                                   ; -> L_0060
  00a8: s_mov_b64 exec, s[2:3]
  00ac: v_mov_b32_e32 v2, v1
L_00b0:
  00b0: s_mov_b64 exec, s[0:1]
  00b4: s_waitcnt lgkmcnt(0)
  00b8: s_barrier
  00bc: s_mov_b64 s[22:23], exec
  00c0: v_cmpx_eq_u32_e32 -1, v2
  00c4: s_cbranch_execz 0xa5                                 ; -> L_035c
  00c8: v_lshlrev_b32_e32 v1, 2, v0
  00cc: s_mov_b64 s[24:25], exec
  00d0: ds_read_b32 v3, v1 offset:8192
  00d8: s_waitcnt lgkmcnt(0)
  00dc: v_cmpx_ne_u32_e32 -1, v3
  00e0: s_cbranch_execz 0x9e                                 ; -> L_035c
  00e4: s_nop 0
  00e8: s_nop 0
  00ec: s_nop 0
  00f0: buffer_load_dword v1, v3, s[8:11], 0 offen
  00f8: v_cvt_f32_u32_e32 v2, s21
  00fc: s_buffer_load_dword s1, s[12:15], 12
  0104: s_buffer_load_dwordx4 s[16:19], s[12:15], 16
  010c: s_sub_i32 s0, 0, s21
  0110: s_mov_b64 s[26:27], exec
  0114: v_rcp_iflag_f32_e32 v2, v2
  0118: v_mul_legacy_f32_e32 v2, 0x4f7ffffe, v2
  0120: v_cvt_u32_f32_e32 v2, v2
  0124: s_waitcnt lgkmcnt(0)
  0128: s_and_b32 s19, s1, 31
  012c: s_add_i32 s34, s17, s17
  0130: v_readfirstlane_b32 s35, v2
  0134: s_mul_i32 s0, s0, s35
  0138: s_mul_hi_u32 s0, s35, s0
  013c: s_add_i32 s35, s35, s0
  0140: s_waitcnt vmcnt(0)
  0144: v_and_b32_e32 v6, 0xffffff, v1
  014c: v_lshlrev_b32_e32 v2, s19, v6
  0150: v_add3_u32 v2, s34, v3, v2
  0158: v_subrev_nc_u32_e32 v4, s18, v2
  015c: v_mul_hi_u32 v5, v4, s35
  0164: v_mul_lo_u32 v7, v5, s21
  016c: v_sub_nc_u32_e32 v11, v4, v7
  0170: v_add_nc_u32_e32 v7, 1, v5
  0174: v_cmp_le_u32_e64 s[0:1], s21, v11
  017c: v_subrev_nc_u32_e32 v8, s21, v11
  0180: v_cndmask_b32_e64 v5, v5, v7, s[0:1]
  0188: v_cndmask_b32_e64 v4, v11, v8, s[0:1]
  0190: v_cmp_lt_i32_e64 s[0:1], -1, v1
  0198: v_add_nc_u32_e32 v7, 1, v5
  019c: v_cndmask_b32_e64 v3, -1, v3, s[0:1]
  01a4: v_cmp_le_u32_e64 s[0:1], s21, v4
  01ac: v_mov_b32_e32 v4, v3
  01b0: v_cndmask_b32_e64 v7, v5, v7, s[0:1]
  01b8: v_mov_b32_e32 v11, v3
  01bc: v_cmpx_eq_u32_e32 v7, v0
  01c0: s_cbranch_execz 83                                   ; -> L_0310
  01c4: v_mov_b32_e32 v4, v3
  01c8: v_mov_b32_e32 v11, v3
  01cc: s_mov_b64 s[28:29], exec
  01d0: s_mov_b64 s[30:31], exec
  01d4: s_branch 2                                           ; -> L_01e0
L_01d8:
  01d8: s_and_b64 exec, s[0:1], s[30:31]
  01dc: s_nop 0
L_01e0:
  01e0: buffer_load_dword v7, v2, s[8:11], 0 offen
  01e8: v_cmp_eq_u32_e64 s[0:1], -1, v11
  01f0: s_mov_b64 s[32:33], exec
  01f4: s_waitcnt vmcnt(0)
  01f8: v_cmpx_gt_i32_e32 0, v7
  01fc: s_cbranch_execz 20                                   ; -> L_0250
  0200: s_xor_b64 s[2:3], s[0:1], -1
  0204: s_and_saveexec_b64 s[2:3], s[2:3]
  0208: s_cbranch_execz 13                                   ; -> L_0240
  020c: s_nop 0
  0210: v_and_b32_e32 v6, 0xffffff, v6
  0218: v_lshlrev_b32_e32 v8, s19, v6
  021c: v_and_or_b32 v1, v1, 0xff000000, v6
  0228: v_add3_u32 v6, s17, v11, v8
  0230: buffer_store_dword v1, v11, s[8:11], 0 offen
  0238: buffer_store_dword v1, v6, s[8:11], 0 offen
L_0240:
  0240: s_mov_b64 exec, s[2:3]
  0244: v_mov_b32_e32 v11, -1
  0248: v_mov_b32_e32 v6, 0
  024c: s_nop 0
L_0250:
  0250: s_andn2_b64 exec, s[32:33], exec
  0254: s_nop 0
  0258: v_and_b32_e32 v8, 0xffffff, v7
  0260: v_cmp_eq_u32_e64 s[2:3], -1, v4
  0268: v_cndmask_b32_e64 v1, v1, v7, s[0:1]
  0270: v_cndmask_b32_e64 v3, v3, v2, s[0:1]
  0278: v_add3_u32 v6, v8, v6, s16
  0280: v_cndmask_b32_e64 v4, v4, v11, s[2:3]
  0288: v_cndmask_b32_e64 v11, v11, v2, s[0:1]
  0290: v_cndmask_b32_e64 v6, v6, v8, s[0:1]
  0298: s_mov_b64 exec, s[32:33]
  029c: v_and_b32_e32 v7, 0xffffff, v7
  02a4: v_lshlrev_b32_e32 v7, s19, v7
  02a8: v_add3_u32 v2, s34, v2, v7
  02b0: v_subrev_nc_u32_e32 v7, s18, v2
  02b4: v_mul_hi_u32 v8, v7, s35
  02bc: v_mul_lo_u32 v9, v8, s21
  02c4: v_sub_nc_u32_e32 v7, v7, v9
  02c8: v_add_nc_u32_e32 v9, 1, v8
  02cc: v_cmp_le_u32_e64 s[0:1], s21, v7
  02d4: v_subrev_nc_u32_e32 v10, s21, v7
  02d8: v_cndmask_b32_e64 v8, v8, v9, s[0:1]
  02e0: v_cndmask_b32_e64 v7, v7, v10, s[0:1]
  02e8: v_add_nc_u32_e32 v9, 1, v8
  02ec: v_cmp_le_u32_e64 s[0:1], s21, v7
  02f4: v_cndmask_b32_e64 v7, v8, v9, s[0:1]
  02fc: s_mov_b64 s[0:1], exec
  0300: v_cmpx_ne_u32_e32 v7, v0
  0304: s_nop 0
  0308: s_andn2_b64 s[30:31], s[30:31], exec
  030c: s_cbranch_scc1 -78                                   ; -> L_01d8
L_0310:
  0310: s_mov_b64 exec, s[26:27]
  0314: s_mov_b64 s[0:1], exec
  0318: v_cmpx_ne_u32_e32 -1, v11
  031c: s_cbranch_execz 11                                   ; -> L_034c
  0320: v_subrev_nc_u32_e32 v2, s17, v2
  0324: v_sub_nc_u32_e32 v6, v2, v11
  0328: v_subrev_nc_u32_e32 v6, s17, v6
  032c: v_lshrrev_b32_e32 v6, s19, v6
  0330: v_perm_b32 v1, v1, v6, 0x7020100
  033c: buffer_store_dword v1, v11, s[8:11], 0 offen
  0344: buffer_store_dword v1, v2, s[8:11], 0 offen
L_034c:
  034c: s_mov_b64 exec, s[0:1]
  0350: v_lshlrev_b32_e32 v1, 2, v0
  0354: ds_write2st64_b32 v1, v3, v4 offset1:16
L_035c:
  035c: s_mov_b64 exec, s[22:23]
  0360: s_waitcnt vmcnt(0), lgkmcnt(0)
  0364: s_waitcnt_vscnt null, 0
  0368: s_barrier
  036c: s_ff1_i32_b32 s17, s20
  0370: s_cmp_eq_u32 s17, 0
  0374: s_cbranch_scc1 0xab                                  ; -> L_0624
  0378: v_cvt_f32_u32_e32 v1, s21
  037c: s_buffer_load_dword s0, s[12:15], 12
  0384: s_buffer_load_dwordx4 s[12:15], s[12:15], 16
  038c: s_sub_i32 s1, 0, s21
  0390: s_mov_b32 s26, 1
  0394: v_rcp_iflag_f32_e32 v1, v1
  0398: v_mul_legacy_f32_e32 v1, 0x4f7ffffe, v1
  03a0: v_cvt_u32_f32_e32 v1, v1
  03a4: s_waitcnt lgkmcnt(0)
  03a8: s_and_b32 s15, s0, 31
  03ac: v_readfirstlane_b32 s0, v1
  03b0: s_mul_i32 s1, s1, s0
  03b4: s_mul_hi_u32 s1, s0, s1
  03b8: s_add_i32 s16, s0, s1
  03bc: s_branch 2                                           ; -> L_03c8
L_03c0:
  03c0: s_add_i32 s26, s26, 1
  03c4: s_nop 0
L_03c8:
  03c8: s_and_b32 s0, s26, 31
  03cc: s_mov_b64 s[18:19], exec
  03d0: v_lshlrev_b32_e32 v1, s0, v0
  03d4: v_cmpx_gt_u32_e32 s20, v1
  03d8: s_cbranch_execz 0x8b                                 ; -> L_0608
  03dc: s_nop 0
  03e0: v_lshlrev_b32_e32 v1, 2, v1
  03e4: s_add_i32 s0, s26, -1
  03e8: v_mov_b32_e32 v7, 0
  03ec: s_and_b32 s0, s0, 31
  03f0: v_add_nc_u32_e32 v2, 0x1000, v1
  03f8: s_lshl_b32 s0, 1, s0
  03fc: s_lshl_b32 s0, s0, 2
  0400: v_add_nc_u32_e32 v4, s0, v2
  0404: ds_read2st64_b32 v[19:20], v1 offset1:16
  040c: ds_read_b32 v23, v4
  0414: v_add_nc_u32_e32 v4, s0, v1
  0418: ds_read_b32 v4, v4
  0420: s_waitcnt lgkmcnt(2)
  0424: v_cmp_ne_u32_e64 s[0:1], -1, v19
  042c: s_waitcnt lgkmcnt(1)
  0430: v_cmp_ne_u32_e64 s[2:3], -1, v23
  0438: s_and_b64 s[0:1], s[0:1], s[2:3]
  043c: s_and_saveexec_b64 s[22:23], s[0:1]
  0440: s_cbranch_execz 85                                   ; -> L_0598
  0444: s_nop 0
  0448: buffer_load_dword v6, v19, s[8:11], 0 offen
  0450: v_add_nc_u32_e32 v8, s13, v19
  0454: s_mov_b64 s[24:25], exec
  0458: s_waitcnt vmcnt(0)
  045c: v_and_b32_e32 v7, 0xffffff, v6
  0464: v_lshlrev_b32_e32 v7, s15, v7
  0468: v_add3_u32 v9, v8, s13, v7
  0470: v_mov_b32_e32 v7, 0
  0474: v_cmpx_eq_u32_e32 v9, v23
  0478: s_cbranch_execz 71                                   ; -> L_0598
  047c: s_nop 0
  0480: s_nop 0
  0484: s_nop 0
  0488: s_nop 0
  048c: buffer_load_dword v7, v23, s[8:11], 0 offen
  0494: v_subrev_nc_u32_e32 v10, s14, v23
  0498: v_mul_hi_u32 v12, v10, s16
  04a0: v_mul_lo_u32 v3, v12, s21
  04a8: v_add_nc_u32_e32 v14, 1, v12
  04ac: v_sub_nc_u32_e32 v10, v10, v3
  04b0: v_cmp_le_u32_e64 s[0:1], s21, v10
  04b8: v_subrev_nc_u32_e32 v16, s21, v10
  04bc: v_cndmask_b32_e64 v12, v12, v14, s[0:1]
  04c4: v_cndmask_b32_e64 v10, v10, v16, s[0:1]
  04cc: v_cmp_le_u32_e64 s[0:1], s21, v10
  04d4: s_waitcnt vmcnt(0)
  04d8: v_add3_u32 v7, v7, v6, s12
  04e0: v_and_b32_e32 v7, 0xffffff, v7
  04e8: v_lshl_add_u32 v8, v7, s15, v8
  04f0: v_and_or_b32 v6, v6, 0xff000000, v7
  04fc: v_add_nc_u32_e32 v9, s13, v8
  0500: buffer_store_dword v6, v19, s[8:11], 0 offen
  0508: buffer_store_dword v6, v8, s[8:11], 0 offen
  0510: v_subrev_nc_u32_e32 v11, s14, v9
  0514: v_mul_hi_u32 v13, v11, s16
  051c: v_mul_lo_u32 v2, v13, s21
  0524: v_add_nc_u32_e32 v15, 1, v13
  0528: v_sub_nc_u32_e32 v11, v11, v2
  052c: v_cmp_le_u32_e64 s[2:3], s21, v11
  0534: v_subrev_nc_u32_e32 v14, s21, v11
  0538: v_cndmask_b32_e64 v13, v13, v15, s[2:3]
  0540: v_add_nc_u32_e32 v15, 1, v12
  0544: v_cndmask_b32_e64 v11, v11, v14, s[2:3]
  054c: v_add_nc_u32_e32 v14, 1, v13
  0550: v_cndmask_b32_e64 v10, v12, v15, s[0:1]
  0558: v_cmp_le_u32_e64 s[0:1], s21, v11
  0560: v_lshlrev_b32_e32 v12, 2, v10
  0564: v_cndmask_b32_e64 v11, v13, v14, s[0:1]
  056c: v_cmp_eq_u32_e64 s[0:1], v11, v10
  0574: v_cndmask_b32_e64 v9, -1, v9, s[0:1]
  057c: s_waitcnt lgkmcnt(0)
  0580: v_cmp_eq_u32_e64 s[0:1], v23, v4
  0588: ds_write_b32 v12, v9 offset:8192
  0590: v_cndmask_b32_e64 v7, 1, 3, s[0:1]
L_0598:
  0598: s_mov_b64 exec, s[22:23]
  059c: s_mov_b64 s[0:1], exec
  05a0: v_cmpx_eq_u32_e32 0, v7
  05a4: s_cbranch_execz 8                                    ; -> L_05c8
  05a8: v_min_u32_e32 v3, v20, v23
  05ac: s_waitcnt lgkmcnt(0)
  05b0: v_max_i32_e32 v2, v19, v4
  05b4: ds_write_b32 v1, v3 offset:4096
  05bc: ds_write_b32 v1, v2
  05c4: s_nop 0
L_05c8:
  05c8: s_andn2_b64 exec, s[0:1], exec
  05cc: s_cbranch_execz 14                                   ; -> L_0608
  05d0: v_and_b32_e32 v5, 2, v7
  05d4: s_mov_b64 s[2:3], exec
  05d8: ds_write_b32 v1, v20 offset:4096
  05e0: v_cmpx_eq_u32_e32 0, v5
  05e4: s_cbranch_execz 4                                    ; -> L_05f8
  05e8: s_waitcnt lgkmcnt(1)
  05ec: ds_write_b32 v1, v4
  05f4: s_nop 0
L_05f8:
  05f8: s_andn2_b64 exec, s[2:3], exec
  05fc: s_nop 0
  0600: ds_write_b32 v1, v19
L_0608:
  0608: s_mov_b64 exec, s[18:19]
  060c: s_waitcnt vmcnt(0), lgkmcnt(0)
  0610: s_waitcnt_vscnt null, 0
  0614: s_barrier
  0618: s_add_i32 s17, s17, -1
  061c: s_cmp_eq_u32 s17, 0
  0620: s_cbranch_scc0 -153                                  ; -> L_03c0
L_0624:
  0624: s_waitcnt lgkmcnt(0)
  0628: s_barrier
  062c: s_and_saveexec_b64 s[0:1], vcc
  0630: s_cbranch_execz 17                                   ; -> L_0678
  0634: s_mov_b64 s[0:1], exec
  0638: s_branch 3                                           ; -> L_0648
  063c: s_nop 0
L_0640:
  0640: s_and_b64 exec, s[2:3], s[0:1]
  0644: s_nop 0
L_0648:
  0648: v_lshlrev_b32_e32 v1, 2, v0
  064c: v_add_nc_u32_e32 v0, 0x400, v0
  0654: s_mov_b64 s[2:3], exec
  0658: ds_read_b32 v2, v1 offset:8192
  0660: s_waitcnt lgkmcnt(0)
  0664: buffer_store_dword v2, v1, s[4:7], 0 offen
  066c: v_cmpx_le_u32_e32 s20, v0
  0670: s_andn2_b64 s[0:1], s[0:1], exec
  0674: s_cbranch_scc1 -14                                   ; -> L_0640
L_0678:
  0678: s_endpgm
