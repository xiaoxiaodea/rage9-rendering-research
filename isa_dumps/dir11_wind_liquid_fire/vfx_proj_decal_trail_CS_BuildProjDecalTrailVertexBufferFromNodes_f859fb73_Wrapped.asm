; ============================================================================
; SHADER: vfx_proj_decal_trail:CS_BuildProjDecalTrailVertexBufferFromNodes_f859fb73_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x3f1c (15796B, header) | INSNS: 3102 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (9 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=  4 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x140 (320) reg=212 stride=1472 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=222 stride=120 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=217 stride=16 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=219 stride=284 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 33 stride=56 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 28 stride=200 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 27 stride=32 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 22 stride=1 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=225 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=226 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=211 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=110 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=222 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=217 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=219 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=33 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=28 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=27 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=22 tbl_off=0x030
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s8, s5
  0018: s_mov_b32 s9, 0
  001c: v_cmp_gt_u32_e32 vcc, 0x400, v0
  0024: s_load_dwordx4 s[12:15], s[8:9], 96
  002c: s_load_dwordx4 s[16:19], s[8:9], 0x80
  0034: s_mov_b32 s10, s7
  0038: s_mov_b32 s7, 0
  003c: s_and_saveexec_b64 s[0:1], vcc
  0040: s_cbranch_execz 19                                   ; -> L_0090
  0044: v_mov_b32_e32 v3, v0
  0048: s_mov_b64 s[2:3], exec
  004c: s_mov_b64 s[20:21], exec
  0050: s_branch 3                                           ; -> L_0060
  0054: s_nop 0
L_0058:
  0058: s_and_b64 exec, s[22:23], s[20:21]
  005c: s_nop 0
L_0060:
  0060: v_lshlrev_b32_e32 v4, 2, v3
  0064: v_mov_b32_e32 v5, -1
  0068: v_add_nc_u32_e32 v3, 0x200, v3
  0070: s_mov_b64 s[22:23], exec
  0074: ds_write_b32 v4, v5
  007c: v_cmpx_lt_u32_e32 0x3ff, v3
  0084: s_nop 0
  0088: s_andn2_b64 s[20:21], s[20:21], exec
  008c: s_cbranch_scc1 -14                                   ; -> L_0058
L_0090:
  0090: s_mov_b64 exec, s[0:1]
  0094: v_cmp_eq_u32_e64 s[0:1], 0, v0
  009c: s_mov_b32 s5, 0
  00a0: s_and_saveexec_b64 s[2:3], s[0:1]
  00a4: s_add_u32 s11, 0x1004, 0
  00ac: v_mov_b32_e32 v3, 0
  00b0: v_mov_b32_e32 v4, s11
  00b4: ds_write2_b32 v4, v3, v3 offset1:1
  00bc: ds_write_b32 v3, v3 offset:4096
  00c4: s_mov_b64 exec, s[2:3]
  00c8: s_waitcnt lgkmcnt(0)
  00cc: s_barrier
  00d0: v_mov_b32_e32 v3, 0
  00d4: s_and_saveexec_b64 s[2:3], vcc
  00d8: s_cbranch_execz 79                                   ; -> L_0218
  00dc: v_mov_b32_e32 v4, v0
  00e0: v_mov_b32_e32 v3, 0
  00e4: s_mov_b64 s[22:23], exec
  00e8: s_mov_b64 s[20:21], exec
  00ec: s_branch 2                                           ; -> L_00f8
L_00f0:
  00f0: s_and_b64 exec, s[24:25], s[22:23]
  00f4: s_nop 0
L_00f8:
  00f8: buffer_load_dword v5, v4, s[16:19], 0 idxen offset:24
  0100: v_mbcnt_lo_u32_b32 v6, -1, 0
  0108: buffer_load_dword v9, v4, s[16:19], 0 idxen
  0110: s_ff1_i32_b64 s11, exec
  0114: s_mov_b64 s[26:27], exec
  0118: v_mbcnt_hi_u32_b32 v11, -1, v6
  0120: s_waitcnt vmcnt(1)
  0124: v_cmp_eq_u32_sdwa s[24:25], v5, s10 src0_sel:WORD_0 src1_sel:DWORD
  012c: buffer_load_dword v6, v4, s[16:19], 0 idxen offset:4
  0134: buffer_load_dword v5, v4, s[16:19], 0 idxen offset:8
  013c: buffer_load_dword v7, v4, s[16:19], 0 idxen offset:16
  0144: buffer_load_dword v8, v4, s[16:19], 0 idxen offset:20
  014c: s_waitcnt vmcnt(4)
  0150: v_and_b32_e32 v9, 1, v9
  0154: v_cmp_eq_u32_e32 vcc, 1, v9
  0158: s_and_b64 vcc, vcc, s[24:25]
  015c: s_and_b64 s[24:25], vcc, exec
  0160: v_mbcnt_lo_u32_b32 v9, s24, 0
  0168: v_mbcnt_hi_u32_b32 v9, s25, v9
  0170: s_waitcnt vmcnt(0)
  0174: v_lshlrev_b32_e32 v10, 1, v8
  0178: v_lshl_add_u32 v10, v8, 2, v10
  0180: v_add_nc_u32_e32 v10, 6, v10
  0184: v_cndmask_b32_e32 v10, 0, v10, vcc
  0188: v_add_nc_u32_e32 v3, v10, v3
  018c: v_mov_b32_e32 v10, 0
  0190: v_cmpx_eq_i32_e32 s11, v11
  0194: s_nop 0
  0198: s_bcnt1_i32_b64 s11, s[24:25]
  019c: v_mov_b32_e32 v10, 0
  01a0: v_mov_b32_e32 v11, s11
  01a4: ds_add_rtn_u32 v10, v10, v11 offset:4104
  01ac: s_nop 0
  01b0: s_mov_b64 exec, s[26:27]
  01b4: s_waitcnt lgkmcnt(0)
  01b8: v_readfirstlane_b32 s11, v10
  01bc: s_and_saveexec_b64 s[24:25], vcc
  01c0: v_add_lshl_u32 v9, s11, v9, 2
  01c8: v_lshrrev_b32_e32 v7, 5, v7
  01cc: v_add_nc_u32_e32 v8, 1, v8
  01d0: v_add_nc_u32_e32 v10, 0x300c, v9
  01d8: v_add_nc_u32_e32 v11, 0x100c, v9
  01e0: ds_write_b32 v9, v6
  01e8: ds_write2st64_b32 v10, v7, v4 offset1:16
  01f0: ds_write2st64_b32 v11, v5, v8 offset1:16
  01f8: s_mov_b64 exec, s[24:25]
  01fc: v_add_nc_u32_e32 v4, 0x200, v4
  0204: s_mov_b64 s[24:25], exec
  0208: v_cmpx_lt_u32_e32 0x3ff, v4
  0210: s_andn2_b64 s[22:23], s[22:23], exec
  0214: s_cbranch_scc1 -74                                   ; -> L_00f0
L_0218:
  0218: s_mov_b64 exec, s[2:3]
  021c: s_or_saveexec_b64 s[2:3], -1
  0220: v_cndmask_b32_e64 v1, 0, v3, s[2:3]
  0228: v_add_nc_u32_dpp v1, v1, v1 dpp8:[1,0,3,2,5,4,7,6]
  0230: v_add_nc_u32_dpp v1, v1, v1 dpp8:[2,2,0,0,6,6,4,4]
  0238: v_add_nc_u32_dpp v1, v1, v1 dpp8:[4,4,4,4,0,0,0,0]
  0240: v_add_nc_u32_dpp v1, v1, v1 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  0248: v_permlanex16_b32 v2, v1, 0, 0
  0250: v_add_nc_u32_e32 v1, v2, v1
  0254: v_readlane_b32 s11, v1, 32
  025c: v_add_nc_u32_e32 v1, s11, v1
  0260: v_readlane_b32 s11, v1, 0
  0268: s_mov_b64 exec, s[2:3]
  026c: v_mbcnt_lo_u32_b32 v3, -1, 0
  0274: s_ff1_i32_b64 s20, exec
  0278: s_mov_b64 s[2:3], exec
  027c: v_mbcnt_hi_u32_b32 v3, -1, v3
  0284: v_cmpx_eq_i32_e32 s20, v3
  0288: v_mov_b32_e32 v3, 0
  028c: v_mov_b32_e32 v4, s11
  0290: ds_add_u32 v3, v4 offset:4100
  0298: s_mov_b64 exec, s[2:3]
  029c: s_waitcnt lgkmcnt(0)
  02a0: s_barrier
  02a4: s_and_saveexec_b64 s[20:21], s[0:1]
  02a8: s_cbranch_execz 39                                   ; -> L_0348
  02ac: v_mov_b32_e32 v3, 0
  02b0: s_load_dwordx4 s[0:3], s[8:9], 0xc0
  02b8: s_lshl_b32 s24, s10, 4
  02bc: s_or_b32 s23, s24, 4
  02c0: ds_read_b32 v4, v3 offset:4100
  02c8: s_or_b32 s22, s24, 8
  02cc: s_or_b32 s11, s24, 12
  02d0: s_waitcnt lgkmcnt(0)
  02d4: v_mov_b32_e32 v5, v4
  02d8: v_cmp_eq_u32_e32 vcc, 0, v4
  02dc: buffer_atomic_add v5, off, s[12:15], 0 offset:12 glc
  02e4: s_waitcnt vmcnt(0)
  02e8: ds_write_b32 v3, v5 offset:4096
  02f0: s_cbranch_vccnz 12                                   ; -> L_0324
  02f4: v_mov_b32_e32 v3, 1
  02f8: v_add_nc_u32_e32 v5, 2, v5
  02fc: v_mov_b32_e32 v6, 0
  0300: buffer_store_dword v4, off, s[0:3], s24
  0308: buffer_store_dword v3, off, s[0:3], s23
  0310: buffer_store_dword v5, off, s[0:3], s22
  0318: buffer_store_dword v6, off, s[0:3], s11
  0320: s_branch 9                                           ; -> L_0348
L_0324:
  0324: buffer_store_dword v3, off, s[0:3], s24
  032c: buffer_store_dword v3, off, s[0:3], s23
  0334: buffer_store_dword v3, off, s[0:3], s22
  033c: buffer_store_dword v3, off, s[0:3], s11
  0344: s_nop 0
L_0348:
  0348: s_mov_b64 exec, s[20:21]
  034c: v_mov_b32_e32 v3, 0
  0350: ds_read_b32 v3, v3 offset:4104
  0358: s_waitcnt lgkmcnt(0)
  035c: v_cmp_gt_u32_e32 vcc, 2, v3
  0360: v_readfirstlane_b32 s21, v3
  0364: s_cbranch_vccnz 0x99                                 ; -> L_05cc
  0368: v_add_nc_u32_e32 v4, -1, v3
  036c: v_and_b32_e32 v4, v4, v3
  0370: v_cmp_eq_u32_e32 vcc, 0, v4
  0374: s_cbranch_vccnz 7                                    ; -> L_0394
  0378: v_ffbh_u32_e32 v4, v3
  037c: v_cmp_ne_u32_e32 vcc, 0, v3
  0380: v_cndmask_b32_e32 v3, 32, v4, vcc
  0384: v_sub_nc_u32_e32 v3, 0, v3
  0388: v_lshlrev_b32_e64 v3, v3, 1
  0390: v_readfirstlane_b32 s21, v3
L_0394:
  0394: s_cmp_lt_u32 s21, 2
  0398: s_cbranch_scc1 0x8c                                  ; -> L_05cc
  039c: s_lshr_b32 s0, s21, 1
  03a0: v_lshlrev_b32_e32 v3, 1, v0
  03a4: v_cmp_gt_u32_e32 vcc, s0, v0
  03a8: s_mov_b32 s22, 2
  03ac: s_nop 0
L_03b0:
  03b0: s_and_saveexec_b64 s[0:1], vcc
  03b4: s_cbranch_execz 56                                   ; -> L_0498
  03b8: s_ff1_i32_b32 s2, s22
  03bc: s_lshr_b32 s3, s22, 1
  03c0: s_and_b32 s2, s2, 31
  03c4: s_add_i32 s3, s3, -1
  03c8: v_lshrrev_b32_e32 v4, s2, v3
  03cc: v_and_b32_e32 v5, s3, v0
  03d0: s_add_i32 s3, s22, -1
  03d4: v_lshlrev_b32_e32 v4, s2, v4
  03d8: v_sub_nc_u32_e32 v6, s3, v5
  03dc: s_mov_b64 s[2:3], exec
  03e0: v_add_nc_u32_e32 v9, v4, v5
  03e4: v_add_nc_u32_e32 v8, v6, v4
  03e8: v_lshlrev_b32_e32 v5, 2, v9
  03ec: v_lshlrev_b32_e32 v4, 2, v8
  03f0: ds_read_b32 v6, v4
  03f8: ds_read_b32 v7, v5
  0400: s_waitcnt lgkmcnt(0)
  0404: v_cmpx_lt_u32_e32 v6, v7
  0408: s_cbranch_execz 35                                   ; -> L_0498
  040c: s_nop 0
  0410: v_lshlrev_b32_e32 v9, 2, v9
  0414: v_lshlrev_b32_e32 v8, 2, v8
  0418: v_add_nc_u32_e32 v16, 0x300c, v9
  0420: v_add_nc_u32_e32 v17, 0x100c, v9
  0428: v_add_nc_u32_e32 v18, 0x300c, v8
  0430: v_add_nc_u32_e32 v13, 0x100c, v8
  0438: ds_read2st64_b32 v[8:9], v16 offset1:16
  0440: ds_read2st64_b32 v[10:11], v17 offset1:16
  0448: ds_read2st64_b32 v[22:23], v18 offset1:16
  0450: ds_read2st64_b32 v[14:15], v13 offset1:16
  0458: ds_write_b32 v4, v7
  0460: ds_write_b32 v5, v6
  0468: s_waitcnt lgkmcnt(5)
  046c: ds_write2st64_b32 v18, v8, v9 offset1:16
  0474: s_waitcnt lgkmcnt(5)
  0478: ds_write2st64_b32 v13, v10, v11 offset1:16
  0480: s_waitcnt lgkmcnt(5)
  0484: ds_write2st64_b32 v16, v22, v23 offset1:16
  048c: s_waitcnt lgkmcnt(5)
  0490: ds_write2st64_b32 v17, v14, v15 offset1:16
L_0498:
  0498: s_mov_b64 exec, s[0:1]
  049c: s_waitcnt lgkmcnt(0)
  04a0: s_waitcnt_vscnt null, 0
  04a4: s_barrier
  04a8: s_cmp_lt_u32 s22, 3
  04ac: s_cbranch_scc1 68                                    ; -> L_05c0
  04b0: s_mov_b32 s23, s22
  04b4: s_branch 2                                           ; -> L_04c0
L_04b8:
  04b8: s_mov_b32 s23, s11
  04bc: s_nop 0
L_04c0:
  04c0: s_lshr_b32 s11, s23, 1
  04c4: s_and_saveexec_b64 s[0:1], vcc
  04c8: s_cbranch_execz 55                                   ; -> L_05a8
  04cc: s_nop 0
  04d0: s_ff1_i32_b32 s3, s11
  04d4: s_lshr_b32 s2, s23, 2
  04d8: s_and_b32 s3, s3, 31
  04dc: s_add_i32 s20, s2, -1
  04e0: v_lshrrev_b32_e32 v4, s3, v3
  04e4: v_and_b32_e32 v5, s20, v0
  04e8: v_lshl_add_u32 v8, v4, s3, v5
  04f0: v_add_nc_u32_e32 v9, s2, v8
  04f4: v_lshlrev_b32_e32 v5, 2, v8
  04f8: s_mov_b64 s[2:3], exec
  04fc: v_lshlrev_b32_e32 v4, 2, v9
  0500: ds_read_b32 v6, v4
  0508: ds_read_b32 v7, v5
  0510: s_waitcnt lgkmcnt(0)
  0514: v_cmpx_lt_u32_e32 v6, v7
  0518: s_cbranch_execz 35                                   ; -> L_05a8
  051c: s_nop 0
  0520: v_lshlrev_b32_e32 v8, 2, v8
  0524: v_lshlrev_b32_e32 v9, 2, v9
  0528: v_add_nc_u32_e32 v16, 0x300c, v8
  0530: v_add_nc_u32_e32 v17, 0x100c, v8
  0538: v_add_nc_u32_e32 v18, 0x300c, v9
  0540: v_add_nc_u32_e32 v13, 0x100c, v9
  0548: ds_read2st64_b32 v[8:9], v16 offset1:16
  0550: ds_read2st64_b32 v[10:11], v17 offset1:16
  0558: ds_read2st64_b32 v[22:23], v18 offset1:16
  0560: ds_read2st64_b32 v[14:15], v13 offset1:16
  0568: ds_write_b32 v4, v7
  0570: ds_write_b32 v5, v6
  0578: s_waitcnt lgkmcnt(5)
  057c: ds_write2st64_b32 v18, v8, v9 offset1:16
  0584: s_waitcnt lgkmcnt(5)
  0588: ds_write2st64_b32 v13, v10, v11 offset1:16
  0590: s_waitcnt lgkmcnt(5)
  0594: ds_write2st64_b32 v16, v22, v23 offset1:16
  059c: s_waitcnt lgkmcnt(5)
  05a0: ds_write2st64_b32 v17, v14, v15 offset1:16
L_05a8:
  05a8: s_mov_b64 exec, s[0:1]
  05ac: s_waitcnt lgkmcnt(0)
  05b0: s_barrier
  05b4: s_cmp_lt_u32 s23, 8
  05b8: s_cbranch_scc0 -65                                   ; -> L_04b8
  05bc: s_nop 0
L_05c0:
  05c0: s_lshl_b32 s22, s22, 1
  05c4: s_cmp_gt_u32 s22, s21
  05c8: s_cbranch_scc0 -135                                  ; -> L_03b0
L_05cc:
  05cc: s_waitcnt lgkmcnt(0)
  05d0: s_waitcnt_vscnt null, 0
  05d4: s_barrier
  05d8: v_mov_b32_e32 v3, 0
  05dc: s_mov_b32 s67, 0
  05e0: ds_read_b32 v118, v3 offset:4104
  05e8: s_waitcnt lgkmcnt(0)
  05ec: v_cmp_eq_u32_e32 vcc, 0, v118
  05f0: s_cbranch_vccnz 0xdef                                ; -> L_3db0
  05f4: s_load_dwordx4 s[0:3], s[4:5], 0x500
  05fc: ds_read_b32 v3, v3 offset:4096
  0604: s_load_dwordx4 s[20:23], s[4:5], 64
  060c: s_mul_i32 s4, s10, 0x5c0
  0614: s_load_dwordx4 s[24:27], s[8:9], null
  061c: s_addk_i32 s4, 0xac
  0620: s_load_dwordx4 s[32:35], s[8:9], 64
  0628: s_load_dwordx4 s[36:39], s[8:9], 0xa0
  0630: s_load_dwordx4 s[28:31], s[8:9], 32
  0638: s_mov_b64 s[44:45], exec
  063c: s_mov_b32 s62, 0xc0490fdb                            ; 0xc0490fdb=-3.141593f
  0644: s_mov_b32 s63, 0xc060500
  064c: s_mov_b32 s64, 0xc0c0500
  0654: s_mov_b32 s65, 1
  0658: s_waitcnt lgkmcnt(0)
  065c: s_buffer_load_dword s11, s[0:3], s4
  0664: v_readfirstlane_b32 s68, v3
  0668: s_branch 3                                           ; -> L_0678
  066c: s_nop 0
L_0670:
  0670: s_and_b64 exec, s[0:1], s[44:45]
  0674: v_readfirstlane_b32 s68, v3
L_0678:
  0678: s_lshl_b32 s0, s67, 2
  067c: s_mov_b64 s[46:47], exec
  0680: v_mov_b32_e32 v3, s0
  0684: ds_read_b32 v117, v3 offset:8204
  068c: s_waitcnt lgkmcnt(0)
  0690: v_cmpx_lt_u32_e32 v0, v117
  0694: s_cbranch_execz 0xdba                                ; -> L_3d80
  0698: s_add_u32 s1, 0x300c, s0
  06a0: v_mov_b32_e32 v6, s0
  06a4: v_mov_b32_e32 v3, s1
  06a8: s_mov_b64 s[48:49], exec
  06ac: s_mov_b64 s[50:51], exec
  06b0: ds_read_b32 v6, v6 offset:4108
  06b8: ds_read2st64_b32 v[3:4], v3 offset1:16
  06c0: s_waitcnt lgkmcnt(1)
  06c4: v_readfirstlane_b32 s0, v6
  06c8: s_waitcnt lgkmcnt(0)
  06cc: buffer_load_dword v5, v4, s[16:19], 0 idxen offset:168
  06d4: v_lshlrev_b32_e32 v6, 16, v6
  06d8: s_mulk_i32 s0, 0x11c
  06dc: s_add_i32 s78, s0, 16
  06e0: v_or_b32_e32 v116, v6, v4
  06e4: s_buffer_load_dwordx4 s[0:3], s[32:35], s78
  06ec: v_mov_b32_e32 v4, v0
  06f0: s_waitcnt lgkmcnt(0)
  06f4: v_rcp_f32_e32 v115, s0
  06f8: s_waitcnt vmcnt(0)
  06fc: v_sub_f32_e32 v5, 1.0, v5
  0700: v_fma_f32 v114, s2, v5, s1
  0708: s_branch 3                                           ; -> L_0718
  070c: s_nop 0
L_0710:
  0710: s_and_b64 exec, s[0:1], s[50:51]
  0714: s_nop 0
L_0718:
  0718: v_add_nc_u32_e32 v5, v4, v3
  071c: v_add_nc_u32_e32 v8, 1, v4
  0720: v_mov_b32_e32 v6, 2
  0724: s_mov_b64 s[0:1], exec
  0728: buffer_load_dword v7, v5, s[36:39], 0 idxen
  0730: buffer_load_dwordx2 v[9:10], v5, s[36:39], 0 idxen offset:4
  0738: buffer_load_dwordx3 v[12:14], v5, s[36:39], 0 idxen offset:12
  0740: buffer_load_dword v11, v5, s[36:39], 0 idxen offset:24
  0748: buffer_load_dword v5, v5, s[36:39], 0 idxen offset:28
  0750: v_cmpx_lt_u32_e32 v8, v117
  0754: s_cbranch_execz 8                                    ; -> L_0778
  0758: v_add_nc_u32_e32 v6, v8, v3
  075c: s_nop 0
  0760: s_nop 0
  0764: buffer_load_dword v6, v6, s[36:39], 0 idxen
  076c: s_waitcnt vmcnt(0)
  0770: v_lshrrev_b32_e32 v6, 15, v6
  0774: v_and_b32_e32 v6, 2, v6
L_0778:
  0778: s_mov_b64 exec, s[0:1]
  077c: s_waitcnt vmcnt(3)
  0780: v_add_nc_u32_sdwa v48, s11, v9 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  0788: v_mov_b32_e32 v30, 0
  078c: v_mov_b32_e32 v34, 0
  0790: s_mov_b64 s[52:53], exec
  0794: buffer_load_dword v8, v48, s[24:27], 0 idxen offset:8
  079c: buffer_load_dword v15, v48, s[24:27], 0 idxen offset:20
  07a4: v_mov_b32_e32 v27, v30
  07a8: v_mov_b32_e32 v28, v30
  07ac: v_mov_b32_e32 v26, v30
  07b0: v_mov_b32_e32 v25, v30
  07b4: v_mov_b32_e32 v39, v30
  07b8: v_mov_b32_e32 v40, v30
  07bc: v_mov_b32_e32 v37, v30
  07c0: v_mov_b32_e32 v36, v30
  07c4: v_mov_b32_e32 v19, v34
  07c8: v_mov_b32_e32 v20, v34
  07cc: v_mov_b32_e32 v21, v34
  07d0: v_mov_b32_e32 v22, v34
  07d4: v_mov_b32_e32 v31, v34
  07d8: v_mov_b32_e32 v32, v34
  07dc: v_mov_b32_e32 v33, v34
  07e0: v_mov_b32_e32 v44, v30
  07e4: v_mov_b32_e32 v38, v30
  07e8: v_mov_b32_e32 v35, v30
  07ec: v_mov_b32_e32 v43, v30
  07f0: v_mov_b32_e32 v42, v30
  07f4: v_mov_b32_e32 v41, v30
  07f8: v_mov_b32_e32 v47, v30
  07fc: v_mov_b32_e32 v46, v30
  0800: v_mov_b32_e32 v45, v30
  0804: v_mov_b32_e32 v16, v30
  0808: v_mov_b32_e32 v17, v30
  080c: v_mov_b32_e32 v18, v30
  0810: v_mov_b32_e32 v23, v30
  0814: v_mov_b32_e32 v24, v30
  0818: v_mov_b32_e32 v29, v30
  081c: v_mov_b32_e32 v49, v30
  0820: v_mov_b32_e32 v51, v30
  0824: v_mov_b32_e32 v50, v30
  0828: v_mov_b32_e32 v52, v30
  082c: v_mov_b32_e32 v53, v30
  0830: s_waitcnt vmcnt(1)
  0834: buffer_load_dword v8, v8, s[28:31], 0 idxen offset:8
  083c: s_waitcnt vmcnt(0)
  0840: v_mul_legacy_f32_e32 v8, v8, v114
  0844: v_cmpx_ne_u32_e32 -1, v15
  0848: s_cbranch_execz 0xbab                                ; -> L_36f8
  084c: s_nop 0
  0850: s_nop 0
  0854: s_nop 0
  0858: s_nop 0
  085c: buffer_load_dword v19, v48, s[24:27], 0 idxen
  0864: buffer_load_dword v65, v48, s[24:27], 0 idxen offset:56
  086c: buffer_load_dword v21, v48, s[24:27], 0 idxen offset:60
  0874: buffer_load_dword v57, v48, s[24:27], 0 idxen offset:64
  087c: buffer_load_dword v58, v48, s[24:27], 0 idxen offset:68
  0884: buffer_load_dword v52, v48, s[24:27], 0 idxen offset:72
  088c: buffer_load_dword v53, v48, s[24:27], 0 idxen offset:76
  0894: buffer_load_dword v41, v48, s[24:27], 0 idxen offset:80
  089c: buffer_load_dword v51, v48, s[24:27], 0 idxen offset:84
  08a4: buffer_load_dword v29, v48, s[24:27], 0 idxen offset:88
  08ac: buffer_load_dword v30, v48, s[24:27], 0 idxen offset:92
  08b4: buffer_load_dword v16, v48, s[24:27], 0 idxen offset:96
  08bc: buffer_load_dword v17, v48, s[24:27], 0 idxen offset:100
  08c4: buffer_load_dword v38, v48, s[24:27], 0 idxen offset:104
  08cc: buffer_load_dword v35, v48, s[24:27], 0 idxen offset:108
  08d4: buffer_load_dword v24, v48, s[24:27], 0 idxen offset:112
  08dc: buffer_load_dword v23, v48, s[24:27], 0 idxen offset:116
  08e4: v_mov_b32_e32 v20, 0
  08e8: v_lshrrev_b32_e32 v42, 16, v9
  08ec: v_and_b32_e32 v66, 0xffff, v10
  08f4: v_lshrrev_b32_e32 v18, 16, v10
  08f8: v_mov_b32_e32 v33, v20
  08fc: v_mov_b32_e32 v39, v20
  0900: s_waitcnt vmcnt(16)
  0904: v_and_b32_e32 v22, 12, v19
  0908: s_waitcnt vmcnt(14)
  090c: v_lshlrev_b32_e32 v10, 5, v21
  0910: v_cmp_eq_u32_e64 s[0:1], 12, v22
  0918: s_and_saveexec_b64 s[2:3], s[0:1]
  091c: s_cbranch_execz 24                                   ; -> L_0980
  0920: v_lshlrev_b32_e32 v20, 5, v65
  0924: s_mov_b64 s[4:5], exec
  0928: s_mov_b64 s[8:9], exec
  092c: s_nop 0
L_0930:
  0930: v_readfirstlane_b32 s40, v20
  0934: v_cmpx_eq_u32_e32 s40, v20
  0938: s_load_dwordx4 s[40:43], s[6:7], s40
  0940: s_waitcnt lgkmcnt(0)
  0944: s_nop 0
  0948: s_nop 0
  094c: s_nop 0
  0950: buffer_load_dword v21, off, s[40:43], 0
  0958: s_andn2_wrexec_b64 s[8:9], s[8:9]
  095c: s_cbranch_execnz -12                                 ; -> L_0930
  0960: s_mov_b64 exec, s[4:5]
  0964: s_waitcnt vmcnt(0)
  0968: v_bfe_u32 v20, v21, 30, 1
  0970: v_bfe_u32 v33, v21, 29, 1
  0978: v_bfe_u32 v39, v21, 17, 12
L_0980:
  0980: s_mov_b64 exec, s[2:3]
  0984: s_waitcnt vmcnt(12)
  0988: v_mul_lo_u32 v27, v58, v42
  0990: v_and_b32_e32 v22, 1, v19
  0994: v_cmp_eq_u32_e64 s[2:3], 0, v22
  099c: v_add_nc_u32_e32 v21, v27, v57
  09a0: s_and_saveexec_b64 s[4:5], s[2:3]
  09a4: s_cbranch_execz 16                                   ; -> L_09e8
  09a8: s_mov_b64 s[8:9], exec
  09ac: s_mov_b64 s[54:55], exec
L_09b0:
  09b0: v_readfirstlane_b32 s40, v10
  09b4: v_cmpx_eq_u32_e32 s40, v10
  09b8: s_load_dwordx4 s[40:43], s[6:7], s40
  09c0: s_waitcnt lgkmcnt(0)
  09c4: s_nop 0
  09c8: s_nop 0
  09cc: s_nop 0
  09d0: buffer_load_dwordx3 v[54:56], v21, s[40:43], 0 offen
  09d8: s_andn2_wrexec_b64 s[54:55], s[54:55]
  09dc: s_cbranch_execnz -12                                 ; -> L_09b0
  09e0: s_mov_b64 exec, s[8:9]
  09e4: s_nop 0
L_09e8:
  09e8: s_andn2_b64 exec, s[4:5], exec
  09ec: s_cbranch_execz 70                                   ; -> L_0b08
  09f0: s_mov_b64 s[8:9], exec
  09f4: s_mov_b64 s[54:55], exec
L_09f8:
  09f8: v_readfirstlane_b32 s40, v10
  09fc: v_cmpx_eq_u32_e32 s40, v10
  0a00: s_load_dwordx4 s[40:43], s[6:7], s40
  0a08: s_waitcnt lgkmcnt(0)
  0a0c: s_nop 0
  0a10: s_nop 0
  0a14: s_nop 0
  0a18: buffer_load_dwordx4 v[25:28], off, s[40:43], 0 offset:96
  0a20: s_andn2_wrexec_b64 s[54:55], s[54:55]
  0a24: s_cbranch_execnz -12                                 ; -> L_09f8
  0a28: s_mov_b64 exec, s[8:9]
  0a2c: s_mov_b64 s[8:9], exec
  0a30: s_mov_b64 s[54:55], exec
  0a34: s_nop 0
L_0a38:
  0a38: v_readfirstlane_b32 s40, v10
  0a3c: v_cmpx_eq_u32_e32 s40, v10
  0a40: s_load_dwordx4 s[40:43], s[6:7], s40
  0a48: s_waitcnt lgkmcnt(0)
  0a4c: s_nop 0
  0a50: s_nop 0
  0a54: s_nop 0
  0a58: buffer_load_dwordx3 v[43:45], off, s[40:43], 0 offset:112
  0a60: s_andn2_wrexec_b64 s[54:55], s[54:55]
  0a64: s_cbranch_execnz -12                                 ; -> L_0a38
  0a68: s_mov_b64 exec, s[8:9]
  0a6c: s_mov_b64 s[8:9], exec
  0a70: s_mov_b64 s[54:55], exec
  0a74: s_nop 0
L_0a78:
  0a78: v_readfirstlane_b32 s40, v10
  0a7c: v_cmpx_eq_u32_e32 s40, v10
  0a80: s_load_dwordx4 s[40:43], s[6:7], s40
  0a88: s_waitcnt lgkmcnt(0)
  0a8c: s_nop 0
  0a90: s_nop 0
  0a94: s_nop 0
  0a98: buffer_load_dwordx2 v[36:37], v21, s[40:43], 0 offen
  0aa0: s_andn2_wrexec_b64 s[54:55], s[54:55]
  0aa4: s_cbranch_execnz -12                                 ; -> L_0a78
  0aa8: s_mov_b64 exec, s[8:9]
  0aac: s_waitcnt vmcnt(0)
  0ab0: v_lshlrev_b32_e32 v21, 8, v37
  0ab4: v_lshrrev_b32_e32 v22, 8, v36
  0ab8: v_cvt_f32_u32_sdwa v34, v37 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0ac0: s_mov_b64 s[8:9], exec
  0ac4: v_perm_b32 v21, v21, v36, s63
  0acc: v_cvt_f32_u32_e32 v22, v22
  0ad0: v_fma_f32 v54, v34, v45, v27
  0ad8: v_cvt_f32_u32_e32 v21, v21
  0adc: v_fma_f32 v56, v22, v43, v25
  0ae4: v_fma_f32 v55, v21, v44, v26
  0aec: v_cmpx_ne_u32_e32 0, v28
  0af0: v_cmp_eq_u32_e32 vcc, 1, v28
  0af4: v_cndmask_b32_e32 v21, v56, v55, vcc
  0af8: v_cndmask_b32_e32 v55, v55, v54, vcc
  0afc: v_cndmask_b32_e32 v56, v54, v56, vcc
  0b00: v_mov_b32_e32 v54, v21
  0b04: s_nop 0
L_0b08:
  0b08: s_mov_b64 exec, s[4:5]
  0b0c: s_waitcnt vmcnt(10)
  0b10: v_mul_lo_u32 v21, v53, v42
  0b18: v_and_b32_e32 v19, 2, v19
  0b1c: s_mov_b64 s[4:5], exec
  0b20: s_mov_b64 s[8:9], exec
  0b24: v_cmp_eq_u32_e32 vcc, 0, v19
  0b28: v_add_nc_u32_e32 v21, v21, v52
  0b2c: s_nop 0
L_0b30:
  0b30: v_readfirstlane_b32 s40, v10
  0b34: v_cmpx_eq_u32_e32 s40, v10
  0b38: s_load_dwordx4 s[40:43], s[6:7], s40
  0b40: s_waitcnt lgkmcnt(0)
  0b44: s_nop 0
  0b48: s_nop 0
  0b4c: s_nop 0
  0b50: buffer_load_dword v19, v21, s[40:43], 0 offen
  0b58: s_andn2_wrexec_b64 s[8:9], s[8:9]
  0b5c: s_cbranch_execnz -12                                 ; -> L_0b30
  0b60: s_mov_b64 exec, s[4:5]
  0b64: s_and_saveexec_b64 s[8:9], vcc
  0b68: s_cbranch_execz 57                                   ; -> L_0c50
  0b6c: s_nop 0
  0b70: s_waitcnt vmcnt(0)
  0b74: v_and_b32_e32 v21, 0x3ff, v19
  0b7c: v_bfe_u32 v22, v19, 10, 10
  0b84: v_bfe_u32 v19, v19, 20, 10
  0b8c: v_mul_lo_u32 v27, v51, v42
  0b94: s_mov_b64 s[4:5], exec
  0b98: v_cvt_f32_u32_e32 v21, v21
  0b9c: v_cvt_f32_u32_e32 v22, v22
  0ba0: v_cvt_f32_u32_e32 v19, v19
  0ba4: s_mov_b64 s[54:55], exec
  0ba8: v_fma_f32 v59, 0x3b002008, v21, -1.0                 ; 0x3b002008=0.001955034f
  0bb4: v_fma_f32 v68, 0x3b002008, v22, -1.0                 ; 0x3b002008=0.001955034f
  0bc0: v_fma_f32 v67, 0x3b002008, v19, -1.0                 ; 0x3b002008=0.001955034f
  0bcc: v_add_nc_u32_e32 v19, v27, v41
L_0bd0:
  0bd0: v_readfirstlane_b32 s40, v10
  0bd4: v_cmpx_eq_u32_e32 s40, v10
  0bd8: s_load_dwordx4 s[40:43], s[6:7], s40
  0be0: s_waitcnt lgkmcnt(0)
  0be4: s_nop 0
  0be8: s_nop 0
  0bec: s_nop 0
  0bf0: buffer_load_dword v21, v19, s[40:43], 0 offen
  0bf8: s_andn2_wrexec_b64 s[54:55], s[54:55]
  0bfc: s_cbranch_execnz -12                                 ; -> L_0bd0
  0c00: s_mov_b64 exec, s[4:5]
  0c04: s_waitcnt vmcnt(0)
  0c08: v_and_b32_e32 v19, 0x3ff, v21
  0c10: v_bfe_u32 v22, v21, 10, 10
  0c18: v_bfe_u32 v21, v21, 20, 10
  0c20: v_cvt_f32_u32_e32 v19, v19
  0c24: v_cvt_f32_u32_e32 v22, v22
  0c28: v_cvt_f32_u32_e32 v21, v21
  0c2c: v_fma_f32 v71, 0x3b002008, v19, -1.0                 ; 0x3b002008=0.001955034f
  0c38: v_fma_f32 v70, 0x3b002008, v22, -1.0                 ; 0x3b002008=0.001955034f
  0c44: v_fma_f32 v69, 0x3b002008, v21, -1.0                 ; 0x3b002008=0.001955034f
L_0c50:
  0c50: s_andn2_b64 exec, s[8:9], exec
  0c54: s_cbranch_execz 0x90                                 ; -> L_0e98
  0c58: s_mov_b64 s[40:41], exec
  0c5c: s_waitcnt vmcnt(0)
  0c60: v_cmpx_gt_i32_e32 0, v19
  0c64: s_cbranch_execz 72                                   ; -> L_0d88
  0c68: v_and_b32_e32 v21, 0x3ff, v19
  0c70: v_bfe_u32 v22, v19, 10, 10
  0c78: v_bfe_u32 v19, v19, 20, 10
  0c80: v_cvt_f32_u32_e32 v21, v21
  0c84: v_cvt_f32_u32_e32 v22, v22
  0c88: v_cvt_f32_u32_e32 v19, v19
  0c8c: v_fma_f32 v21, 0x3b002008, v21, -1.0                 ; 0x3b002008=0.001955034f
  0c98: v_fma_f32 v22, 0x3b002008, v22, -1.0                 ; 0x3b002008=0.001955034f
  0ca4: v_fma_f32 v19, 0x3bc9422c, v19, s62                  ; 0x3bc9422c=0.006141922f
  0cb0: v_sub_f32_e64 v25, 1.0, |v21|
  0cb8: v_cmp_le_f32_e64 s[4:5], 0, v22
  0cc0: v_mul_legacy_f32_e32 v28, 0.15915494, v19
  0cc4: v_sub_f32_e64 v25, v25, |v22|
  0ccc: v_trunc_f32_e32 v28, v28
  0cd0: v_max_f32_e64 v26, -v25, -v25 clamp
  0cd8: v_fma_f32 v19, v19, 0.15915494, -v28
  0ce0: v_cndmask_b32_e64 v27, v26, -v26, s[4:5]
  0ce8: v_cmp_le_f32_e64 s[4:5], 0, v21
  0cf0: v_add_f32_e32 v22, v27, v22
  0cf4: v_cndmask_b32_e64 v26, v26, -v26, s[4:5]
  0cfc: v_add_f32_e32 v21, v26, v21
  0d00: v_mul_legacy_f32_e32 v26, v22, v22
  0d04: v_fmac_f32_e32 v26, v21, v21
  0d08: v_fmac_f32_e32 v26, v25, v25
  0d0c: v_rsq_f32_e32 v32, v26
  0d10: v_mul_legacy_f32_e32 v67, v32, v25
  0d14: v_mul_legacy_f32_e32 v68, v22, v32
  0d18: v_sin_f32_e32 v22, v19
  0d1c: v_mul_legacy_f32_e32 v59, v21, v32
  0d20: v_cmp_le_f32_e64 s[4:5], 0, v67
  0d28: v_cos_f32_e32 v19, v19
  0d2c: v_cndmask_b32_e64 v27, -1.0, 1.0, s[4:5]
  0d34: v_mul_legacy_f32_e32 v37, v68, v22
  0d38: v_fma_f32 v25, v32, v25, v27
  0d40: v_mul_legacy_f32_e32 v26, v27, v59
  0d44: v_rcp_f32_e32 v25, v25
  0d48: v_fma_f32 v69, v26, v19, -v37
  0d50: v_mul_legacy_f32_e32 v21, v68, v25
  0d54: v_mul_legacy_f32_e32 v25, v25, v59
  0d58: v_mul_legacy_f32_e32 v28, v21, v59
  0d5c: v_fma_f32 v21, v21, v68, -v27
  0d64: v_fma_f32 v25, v25, v26, -1.0
  0d6c: v_mul_legacy_f32_e32 v34, v27, v28
  0d70: v_mul_legacy_f32_e32 v28, v28, v22
  0d74: v_mul_legacy_f32_e32 v21, v21, v22
  0d78: v_fma_f32 v71, v25, v19, -v28
  0d80: v_fma_f32 v70, v34, v19, -v21
L_0d88:
  0d88: s_andn2_b64 exec, s[40:41], exec
  0d8c: s_cbranch_execz 66                                   ; -> L_0e98
  0d90: v_bfe_u32 v21, v19, 16, 7
  0d98: v_cvt_f32_ubyte0_e32 v22, v19
  0d9c: v_bfe_u32 v25, v19, 23, 7
  0da4: v_cvt_f32_ubyte1_e32 v19, v19
  0da8: v_cvt_f32_ubyte0_e32 v21, v21
  0dac: v_fma_f32 v22, 0x3c008081, v22, -1.0                 ; 0x3c008081=0.007843138f
  0db8: v_cvt_f32_ubyte0_e32 v25, v25
  0dbc: v_fma_f32 v19, 0x3c008081, v19, -1.0                 ; 0x3c008081=0.007843138f
  0dc8: v_fma_f32 v21, 0x3c810204, v21, -1.0                 ; 0x3c810204=0.01574803f
  0dd4: v_sub_f32_e64 v26, 1.0, |v22|
  0ddc: v_fma_f32 v25, 0x3c810204, v25, -1.0                 ; 0x3c810204=0.01574803f
  0de8: v_cmp_le_f32_e64 s[4:5], 0, v19
  0df0: v_sub_f32_e64 v27, 1.0, |v21|
  0df8: v_sub_f32_e64 v26, v26, |v19|
  0e00: v_sub_f32_e64 v37, v27, |v25|
  0e08: v_max_f32_e64 v28, -v26, -v26 clamp
  0e10: v_max_f32_e64 v31, -v37, -v37 clamp
  0e18: v_cndmask_b32_e64 v34, v28, -v28, s[4:5]
  0e20: v_cmp_le_f32_e64 s[4:5], 0, v25
  0e28: v_add_f32_e32 v19, v34, v19
  0e2c: v_cndmask_b32_e64 v36, v31, -v31, s[4:5]
  0e34: v_cmp_le_f32_e64 s[4:5], 0, v22
  0e3c: v_add_f32_e32 v25, v36, v25
  0e40: v_cndmask_b32_e64 v28, v28, -v28, s[4:5]
  0e48: v_cmp_le_f32_e64 s[4:5], 0, v21
  0e50: v_add_f32_e32 v22, v28, v22
  0e54: v_cndmask_b32_e64 v31, v31, -v31, s[4:5]
  0e5c: v_mul_legacy_f32_e32 v28, v19, v19
  0e60: v_add_f32_e32 v21, v31, v21
  0e64: v_mul_legacy_f32_e32 v31, v25, v25
  0e68: v_fmac_f32_e32 v28, v22, v22
  0e6c: v_fmac_f32_e32 v31, v21, v21
  0e70: v_fmac_f32_e32 v28, v26, v26
  0e74: v_fmac_f32_e32 v31, v37, v37
  0e78: v_rsq_f32_e32 v28, v28
  0e7c: v_rsq_f32_e32 v31, v31
  0e80: v_mul_legacy_f32_e32 v59, v22, v28
  0e84: v_mul_legacy_f32_e32 v68, v19, v28
  0e88: v_mul_legacy_f32_e32 v67, v28, v26
  0e8c: v_mul_legacy_f32_e32 v71, v21, v31
  0e90: v_mul_legacy_f32_e32 v70, v25, v31
  0e94: v_mul_legacy_f32_e32 v69, v31, v37
L_0e98:
  0e98: s_mov_b64 exec, s[8:9]
  0e9c: v_cmp_eq_u32_e64 s[4:5], 0, v20
  0ea4: v_mov_b32_e32 v21, 0
  0ea8: s_waitcnt vmcnt(0)
  0eac: v_mov_b32_e32 v19, 0
  0eb0: s_mov_b64 s[54:55], exec
  0eb4: v_cmpx_ne_u32_e32 0, v20
  0eb8: s_cbranch_execz 39                                   ; -> L_0f58
  0ebc: s_nop 0
  0ec0: v_mov_b32_e32 v19, v39
  0ec4: s_mov_b64 s[56:57], exec
  0ec8: v_cmpx_eq_u32_e32 0, v33
  0ecc: s_cbranch_execz 32                                   ; -> L_0f50
  0ed0: v_lshl_add_u32 v19, v42, v39, v38
  0ed8: s_mov_b64 s[8:9], exec
  0edc: s_mov_b64 s[58:59], exec
  0ee0: v_and_b32_e32 v20, -4, v19
  0ee4: s_nop 0
L_0ee8:
  0ee8: v_readfirstlane_b32 s40, v10
  0eec: v_cmpx_eq_u32_e32 s40, v10
  0ef0: s_load_dwordx4 s[40:43], s[6:7], s40
  0ef8: s_waitcnt lgkmcnt(0)
  0efc: s_nop 0
  0f00: s_nop 0
  0f04: s_nop 0
  0f08: buffer_load_dword v21, v20, s[40:43], 0 offen
  0f10: s_andn2_wrexec_b64 s[58:59], s[58:59]
  0f14: s_cbranch_execnz -12                                 ; -> L_0ee8
  0f18: s_mov_b64 exec, s[8:9]
  0f1c: v_lshlrev_b32_e32 v19, 3, v19
  0f20: v_mov_b32_e32 v20, 0xffff
  0f28: v_cmp_ne_u32_e64 s[8:9], 0, v39
  0f30: v_and_b32_e32 v19, 24, v19
  0f34: v_cndmask_b32_e64 v20, 0xff, v20, s[8:9]
  0f40: s_waitcnt vmcnt(0)
  0f44: v_lshrrev_b32_e32 v19, v19, v21
  0f48: v_and_b32_e32 v19, v19, v20
  0f4c: s_nop 0
L_0f50:
  0f50: s_mov_b64 exec, s[56:57]
  0f54: v_mov_b32_e32 v21, -1
L_0f58:
  0f58: s_mov_b64 exec, s[54:55]
  0f5c: v_mov_b32_e32 v22, 0
  0f60: v_cmp_eq_u32_e64 s[8:9], -1, v21
  0f68: v_mov_b32_e32 v21, v22
  0f6c: v_mov_b32_e32 v20, v22
  0f70: s_xor_b64 s[8:9], s[8:9], -1
  0f74: s_and_saveexec_b64 s[8:9], s[8:9]
  0f78: s_cbranch_execz 77                                   ; -> L_10b0
  0f7c: s_nop 0
  0f80: v_mul_lo_u32 v19, v35, v42
  0f88: s_mov_b64 s[54:55], exec
  0f8c: v_add_nc_u32_e32 v25, v19, v38
  0f90: v_cmpx_eq_u32_e32 4, v35
  0f94: s_cbranch_execz 24                                   ; -> L_0ff8
  0f98: s_mov_b64 s[56:57], exec
  0f9c: s_mov_b64 s[58:59], exec
L_0fa0:
  0fa0: v_readfirstlane_b32 s40, v10
  0fa4: v_cmpx_eq_u32_e32 s40, v10
  0fa8: s_load_dwordx4 s[40:43], s[6:7], s40
  0fb0: s_waitcnt lgkmcnt(0)
  0fb4: s_nop 0
  0fb8: s_nop 0
  0fbc: s_nop 0
  0fc0: buffer_load_dword v22, v25, s[40:43], 0 offen
  0fc8: s_andn2_wrexec_b64 s[58:59], s[58:59]
  0fcc: s_cbranch_execnz -12                                 ; -> L_0fa0
  0fd0: s_mov_b64 exec, s[56:57]
  0fd4: s_waitcnt vmcnt(0)
  0fd8: v_bfe_u32 v19, v22, 0, 8
  0fe0: v_bfe_u32 v20, v22, 8, 8
  0fe8: v_bfe_u32 v21, v22, 16, 8
  0ff0: v_lshrrev_b32_e32 v22, 24, v22
  0ff4: s_nop 0
L_0ff8:
  0ff8: s_andn2_b64 exec, s[54:55], exec
  0ffc: s_cbranch_execz 44                                   ; -> L_10b0
  1000: s_mov_b64 s[56:57], exec
  1004: v_cmpx_eq_u32_e32 8, v35
  1008: s_cbranch_execz 23                                   ; -> L_1068
  100c: s_nop 0
  1010: s_mov_b64 s[58:59], exec
  1014: s_mov_b64 s[60:61], exec
L_1018:
  1018: v_readfirstlane_b32 s40, v10
  101c: v_cmpx_eq_u32_e32 s40, v10
  1020: s_load_dwordx4 s[40:43], s[6:7], s40
  1028: s_waitcnt lgkmcnt(0)
  102c: s_nop 0
  1030: s_nop 0
  1034: s_nop 0
  1038: buffer_load_dwordx2 v[26:27], v25, s[40:43], 0 offen
  1040: s_andn2_wrexec_b64 s[60:61], s[60:61]
  1044: s_cbranch_execnz -12                                 ; -> L_1018
  1048: s_mov_b64 exec, s[58:59]
  104c: s_waitcnt vmcnt(0)
  1050: v_lshrrev_b32_e32 v20, 16, v26
  1054: v_lshrrev_b32_e32 v22, 16, v27
  1058: v_and_b32_e32 v19, 0xffff, v26
  1060: v_and_b32_e32 v21, 0xffff, v27
L_1068:
  1068: s_andn2_b64 exec, s[56:57], exec
  106c: s_cbranch_execz 16                                   ; -> L_10b0
  1070: s_mov_b64 s[58:59], exec
  1074: s_mov_b64 s[60:61], exec
L_1078:
  1078: v_readfirstlane_b32 s40, v10
  107c: v_cmpx_eq_u32_e32 s40, v10
  1080: s_load_dwordx4 s[40:43], s[6:7], s40
  1088: s_waitcnt lgkmcnt(0)
  108c: s_nop 0
  1090: s_nop 0
  1094: s_nop 0
  1098: buffer_load_dwordx4 v[19:22], v25, s[40:43], 0 offen
  10a0: s_andn2_wrexec_b64 s[60:61], s[60:61]
  10a4: s_cbranch_execnz -12                                 ; -> L_1078
  10a8: s_mov_b64 exec, s[58:59]
  10ac: s_nop 0
L_10b0:
  10b0: s_mov_b64 exec, s[8:9]
  10b4: v_mov_b32_e32 v25, 0
  10b8: v_mov_b32_e32 v27, 1.0
  10bc: v_mov_b32_e32 v26, v25
  10c0: v_mov_b32_e32 v28, v25
  10c4: s_and_saveexec_b64 s[8:9], s[4:5]
  10c8: s_cbranch_execz 33                                   ; -> L_1150
  10cc: s_nop 0
  10d0: v_mul_lo_u32 v27, v30, v42
  10d8: s_mov_b64 s[54:55], exec
  10dc: s_mov_b64 s[56:57], exec
  10e0: v_add_nc_u32_e32 v25, v27, v29
  10e4: s_nop 0
L_10e8:
  10e8: v_readfirstlane_b32 s40, v10
  10ec: v_cmpx_eq_u32_e32 s40, v10
  10f0: s_load_dwordx4 s[40:43], s[6:7], s40
  10f8: s_waitcnt lgkmcnt(0)
  10fc: s_nop 0
  1100: s_nop 0
  1104: s_nop 0
  1108: buffer_load_dword v26, v25, s[40:43], 0 offen
  1110: s_andn2_wrexec_b64 s[56:57], s[56:57]
  1114: s_cbranch_execnz -12                                 ; -> L_10e8
  1118: s_mov_b64 exec, s[54:55]
  111c: s_waitcnt vmcnt(0)
  1120: v_cvt_f32_ubyte1_e32 v28, v26
  1124: v_cvt_f32_ubyte0_e32 v25, v26
  1128: v_cvt_f32_ubyte2_e32 v31, v26
  112c: v_cvt_f32_ubyte3_e32 v34, v26
  1130: v_mul_legacy_f32_e32 v28, 0x3b808081, v28            ; 0x3b808081=0.003921569f
  1138: v_mul_legacy_f32_e32 v27, 0x3b808081, v25            ; 0x3b808081=0.003921569f
  1140: v_mul_legacy_f32_e32 v26, 0x3b808081, v31            ; 0x3b808081=0.003921569f
  1148: v_mul_legacy_f32_e32 v25, 0x3b808081, v34            ; 0x3b808081=0.003921569f
L_1150:
  1150: s_mov_b64 exec, s[8:9]
  1154: v_mov_b32_e32 v36, 0
  1158: v_mov_b32_e32 v31, 0
  115c: s_xor_b64 s[8:9], s[4:5], -1
  1160: s_and_saveexec_b64 s[54:55], s[8:9]
  1164: s_cbranch_execz 40                                   ; -> L_1208
  1168: s_mov_b64 s[56:57], exec
  116c: v_cmpx_eq_u32_e32 0, v33
  1170: s_cbranch_execz 33                                   ; -> L_11f8
  1174: s_nop 0
  1178: v_lshl_add_u32 v31, v42, v39, v24
  1180: s_mov_b64 s[8:9], exec
  1184: s_mov_b64 s[58:59], exec
  1188: v_and_b32_e32 v33, -4, v31
  118c: s_nop 0
L_1190:
  1190: v_readfirstlane_b32 s40, v10
  1194: v_cmpx_eq_u32_e32 s40, v10
  1198: s_load_dwordx4 s[40:43], s[6:7], s40
  11a0: s_waitcnt lgkmcnt(0)
  11a4: s_nop 0
  11a8: s_nop 0
  11ac: s_nop 0
  11b0: buffer_load_dword v34, v33, s[40:43], 0 offen
  11b8: s_andn2_wrexec_b64 s[58:59], s[58:59]
  11bc: s_cbranch_execnz -12                                 ; -> L_1190
  11c0: s_mov_b64 exec, s[8:9]
  11c4: v_lshlrev_b32_e32 v31, 3, v31
  11c8: v_mov_b32_e32 v33, 0xffff
  11d0: v_cmp_ne_u32_e64 s[8:9], 0, v39
  11d8: v_and_b32_e32 v31, 24, v31
  11dc: v_cndmask_b32_e64 v32, 0xff, v33, s[8:9]
  11e8: s_waitcnt vmcnt(0)
  11ec: v_lshrrev_b32_e32 v31, v31, v34
  11f0: v_and_b32_e32 v39, v31, v32
  11f4: s_nop 0
L_11f8:
  11f8: s_mov_b64 exec, s[56:57]
  11fc: v_mov_b32_e32 v36, -1
  1200: v_mov_b32_e32 v31, v39
  1204: s_nop 0
L_1208:
  1208: s_mov_b64 exec, s[54:55]
  120c: v_mov_b32_e32 v34, 0
  1210: v_cmp_eq_u32_e64 s[8:9], -1, v36
  1218: v_mov_b32_e32 v33, v34
  121c: v_mov_b32_e32 v32, v34
  1220: s_xor_b64 s[8:9], s[8:9], -1
  1224: s_and_saveexec_b64 s[8:9], s[8:9]
  1228: s_cbranch_execz 77                                   ; -> L_1360
  122c: s_nop 0
  1230: v_mul_lo_u32 v31, v23, v42
  1238: s_mov_b64 s[54:55], exec
  123c: v_add_nc_u32_e32 v36, v31, v24
  1240: v_cmpx_eq_u32_e32 4, v23
  1244: s_cbranch_execz 24                                   ; -> L_12a8
  1248: s_mov_b64 s[56:57], exec
  124c: s_mov_b64 s[58:59], exec
L_1250:
  1250: v_readfirstlane_b32 s40, v10
  1254: v_cmpx_eq_u32_e32 s40, v10
  1258: s_load_dwordx4 s[40:43], s[6:7], s40
  1260: s_waitcnt lgkmcnt(0)
  1264: s_nop 0
  1268: s_nop 0
  126c: s_nop 0
  1270: buffer_load_dword v34, v36, s[40:43], 0 offen
  1278: s_andn2_wrexec_b64 s[58:59], s[58:59]
  127c: s_cbranch_execnz -12                                 ; -> L_1250
  1280: s_mov_b64 exec, s[56:57]
  1284: s_waitcnt vmcnt(0)
  1288: v_bfe_u32 v31, v34, 0, 8
  1290: v_bfe_u32 v32, v34, 8, 8
  1298: v_bfe_u32 v33, v34, 16, 8
  12a0: v_lshrrev_b32_e32 v34, 24, v34
  12a4: s_nop 0
L_12a8:
  12a8: s_andn2_b64 exec, s[54:55], exec
  12ac: s_cbranch_execz 44                                   ; -> L_1360
  12b0: s_mov_b64 s[56:57], exec
  12b4: v_cmpx_eq_u32_e32 8, v23
  12b8: s_cbranch_execz 23                                   ; -> L_1318
  12bc: s_nop 0
  12c0: s_mov_b64 s[58:59], exec
  12c4: s_mov_b64 s[60:61], exec
L_12c8:
  12c8: v_readfirstlane_b32 s40, v10
  12cc: v_cmpx_eq_u32_e32 s40, v10
  12d0: s_load_dwordx4 s[40:43], s[6:7], s40
  12d8: s_waitcnt lgkmcnt(0)
  12dc: s_nop 0
  12e0: s_nop 0
  12e4: s_nop 0
  12e8: buffer_load_dwordx2 v[39:40], v36, s[40:43], 0 offen
  12f0: s_andn2_wrexec_b64 s[60:61], s[60:61]
  12f4: s_cbranch_execnz -12                                 ; -> L_12c8
  12f8: s_mov_b64 exec, s[58:59]
  12fc: s_waitcnt vmcnt(0)
  1300: v_lshrrev_b32_e32 v32, 16, v39
  1304: v_lshrrev_b32_e32 v34, 16, v40
  1308: v_and_b32_e32 v31, 0xffff, v39
  1310: v_and_b32_e32 v33, 0xffff, v40
L_1318:
  1318: s_andn2_b64 exec, s[56:57], exec
  131c: s_cbranch_execz 16                                   ; -> L_1360
  1320: s_mov_b64 s[58:59], exec
  1324: s_mov_b64 s[60:61], exec
L_1328:
  1328: v_readfirstlane_b32 s40, v10
  132c: v_cmpx_eq_u32_e32 s40, v10
  1330: s_load_dwordx4 s[40:43], s[6:7], s40
  1338: s_waitcnt lgkmcnt(0)
  133c: s_nop 0
  1340: s_nop 0
  1344: s_nop 0
  1348: buffer_load_dwordx4 v[31:34], v36, s[40:43], 0 offen
  1350: s_andn2_wrexec_b64 s[60:61], s[60:61]
  1354: s_cbranch_execnz -12                                 ; -> L_1328
  1358: s_mov_b64 exec, s[58:59]
  135c: s_nop 0
L_1360:
  1360: s_mov_b64 exec, s[8:9]
  1364: v_mov_b32_e32 v36, 0
  1368: v_mov_b32_e32 v39, 1.0
  136c: v_mov_b32_e32 v37, v36
  1370: v_mov_b32_e32 v40, v36
  1374: s_and_saveexec_b64 s[4:5], s[4:5]
  1378: s_cbranch_execz 33                                   ; -> L_1400
  137c: s_nop 0
  1380: v_mul_lo_u32 v39, v17, v42
  1388: s_mov_b64 s[8:9], exec
  138c: s_mov_b64 s[54:55], exec
  1390: v_add_nc_u32_e32 v36, v39, v16
  1394: s_nop 0
L_1398:
  1398: v_readfirstlane_b32 s40, v10
  139c: v_cmpx_eq_u32_e32 s40, v10
  13a0: s_load_dwordx4 s[40:43], s[6:7], s40
  13a8: s_waitcnt lgkmcnt(0)
  13ac: s_nop 0
  13b0: s_nop 0
  13b4: s_nop 0
  13b8: buffer_load_dword v37, v36, s[40:43], 0 offen
  13c0: s_andn2_wrexec_b64 s[54:55], s[54:55]
  13c4: s_cbranch_execnz -12                                 ; -> L_1398
  13c8: s_mov_b64 exec, s[8:9]
  13cc: s_waitcnt vmcnt(0)
  13d0: v_cvt_f32_ubyte1_e32 v40, v37
  13d4: v_cvt_f32_ubyte0_e32 v36, v37
  13d8: v_cvt_f32_ubyte2_e32 v42, v37
  13dc: v_cvt_f32_ubyte3_e32 v43, v37
  13e0: v_mul_legacy_f32_e32 v40, 0x3b808081, v40            ; 0x3b808081=0.003921569f
  13e8: v_mul_legacy_f32_e32 v39, 0x3b808081, v36            ; 0x3b808081=0.003921569f
  13f0: v_mul_legacy_f32_e32 v37, 0x3b808081, v42            ; 0x3b808081=0.003921569f
  13f8: v_mul_legacy_f32_e32 v36, 0x3b808081, v43            ; 0x3b808081=0.003921569f
L_1400:
  1400: s_mov_b64 exec, s[4:5]
  1404: s_waitcnt vmcnt(0)
  1408: v_and_b32_e32 v42, 0xfff, v19
  1410: s_mov_b64 s[4:5], exec
  1414: v_add_nc_u32_e32 v42, v42, v15
  1418: buffer_load_dwordx4 v[44:47], v42, s[20:23], 0 idxen
  1420: buffer_load_dwordx4 v[61:64], v42, s[20:23], 0 idxen offset:16
  1428: buffer_load_dwordx4 v[72:75], v42, s[20:23], 0 idxen offset:32
  1430: s_waitcnt vmcnt(2)
  1434: v_mul_legacy_f32_e32 v43, v45, v27
  1438: v_mul_legacy_f32_e32 v42, v46, v27
  143c: v_mul_legacy_f32_e32 v60, v47, v27
  1440: s_waitcnt vmcnt(1)
  1444: v_mul_legacy_f32_e32 v47, v61, v27
  1448: v_mul_legacy_f32_e32 v61, v64, v27
  144c: v_mul_legacy_f32_e32 v44, v44, v27
  1450: v_mul_legacy_f32_e32 v46, v62, v27
  1454: v_mul_legacy_f32_e32 v45, v63, v27
  1458: s_waitcnt vmcnt(0)
  145c: v_mul_legacy_f32_e32 v50, v72, v27
  1460: v_mul_legacy_f32_e32 v49, v73, v27
  1464: v_mul_legacy_f32_e32 v48, v74, v27
  1468: v_mul_legacy_f32_e32 v64, v75, v27
  146c: v_cmpx_lg_f32_e32 0, v28
  1470: s_cbranch_execz 0xc3                                 ; -> L_1780
  1474: s_nop 0
  1478: v_and_b32_e32 v62, 0xfff, v20
  1480: s_mov_b64 s[8:9], exec
  1484: v_add_nc_u32_e32 v62, v62, v15
  1488: buffer_load_dwordx4 v[72:75], v62, s[20:23], 0 idxen
  1490: buffer_load_dwordx4 v[76:79], v62, s[20:23], 0 idxen offset:16
  1498: buffer_load_dwordx4 v[80:83], v62, s[20:23], 0 idxen offset:32
  14a0: s_waitcnt vmcnt(2)
  14a4: v_fmac_f32_e32 v44, v72, v28
  14a8: v_fmac_f32_e32 v43, v73, v28
  14ac: v_fmac_f32_e32 v42, v74, v28
  14b0: v_fmac_f32_e32 v60, v75, v28
  14b4: s_waitcnt vmcnt(1)
  14b8: v_fmac_f32_e32 v47, v76, v28
  14bc: v_fmac_f32_e32 v46, v77, v28
  14c0: v_fmac_f32_e32 v45, v78, v28
  14c4: v_fmac_f32_e32 v61, v79, v28
  14c8: s_waitcnt vmcnt(0)
  14cc: v_fmac_f32_e32 v50, v80, v28
  14d0: v_fmac_f32_e32 v49, v81, v28
  14d4: v_fmac_f32_e32 v48, v82, v28
  14d8: v_fmac_f32_e32 v64, v83, v28
  14dc: v_cmpx_lg_f32_e32 0, v26
  14e0: s_cbranch_execz 0xa7                                 ; -> L_1780
  14e4: s_nop 0
  14e8: v_and_b32_e32 v62, 0xfff, v21
  14f0: s_mov_b64 s[40:41], exec
  14f4: v_add_nc_u32_e32 v62, v62, v15
  14f8: buffer_load_dwordx4 v[72:75], v62, s[20:23], 0 idxen
  1500: buffer_load_dwordx4 v[76:79], v62, s[20:23], 0 idxen offset:16
  1508: buffer_load_dwordx4 v[80:83], v62, s[20:23], 0 idxen offset:32
  1510: s_waitcnt vmcnt(2)
  1514: v_fmac_f32_e32 v44, v72, v26
  1518: v_fmac_f32_e32 v43, v73, v26
  151c: v_fmac_f32_e32 v42, v74, v26
  1520: v_fmac_f32_e32 v60, v75, v26
  1524: s_waitcnt vmcnt(1)
  1528: v_fmac_f32_e32 v47, v76, v26
  152c: v_fmac_f32_e32 v46, v77, v26
  1530: v_fmac_f32_e32 v45, v78, v26
  1534: v_fmac_f32_e32 v61, v79, v26
  1538: s_waitcnt vmcnt(0)
  153c: v_fmac_f32_e32 v50, v80, v26
  1540: v_fmac_f32_e32 v49, v81, v26
  1544: v_fmac_f32_e32 v48, v82, v26
  1548: v_fmac_f32_e32 v64, v83, v26
  154c: v_cmpx_lg_f32_e32 0, v25
  1550: s_cbranch_execz 0x8b                                 ; -> L_1780
  1554: s_nop 0
  1558: v_and_b32_e32 v62, 0xfff, v22
  1560: s_mov_b64 s[42:43], exec
  1564: v_add_nc_u32_e32 v62, v62, v15
  1568: buffer_load_dwordx4 v[72:75], v62, s[20:23], 0 idxen
  1570: buffer_load_dwordx4 v[76:79], v62, s[20:23], 0 idxen offset:16
  1578: buffer_load_dwordx4 v[80:83], v62, s[20:23], 0 idxen offset:32
  1580: s_waitcnt vmcnt(2)
  1584: v_fmac_f32_e32 v44, v72, v25
  1588: v_fmac_f32_e32 v43, v73, v25
  158c: v_fmac_f32_e32 v42, v74, v25
  1590: v_fmac_f32_e32 v60, v75, v25
  1594: s_waitcnt vmcnt(1)
  1598: v_fmac_f32_e32 v47, v76, v25
  159c: v_fmac_f32_e32 v46, v77, v25
  15a0: v_fmac_f32_e32 v45, v78, v25
  15a4: v_fmac_f32_e32 v61, v79, v25
  15a8: s_waitcnt vmcnt(0)
  15ac: v_fmac_f32_e32 v50, v80, v25
  15b0: v_fmac_f32_e32 v49, v81, v25
  15b4: v_fmac_f32_e32 v48, v82, v25
  15b8: v_fmac_f32_e32 v64, v83, v25
  15bc: v_cmpx_lg_f32_e32 0, v39
  15c0: s_cbranch_execz 0x6f                                 ; -> L_1780
  15c4: s_nop 0
  15c8: v_and_b32_e32 v62, 0xfff, v31
  15d0: s_mov_b64 s[54:55], exec
  15d4: v_add_nc_u32_e32 v62, v62, v15
  15d8: buffer_load_dwordx4 v[72:75], v62, s[20:23], 0 idxen
  15e0: buffer_load_dwordx4 v[76:79], v62, s[20:23], 0 idxen offset:16
  15e8: buffer_load_dwordx4 v[80:83], v62, s[20:23], 0 idxen offset:32
  15f0: s_waitcnt vmcnt(2)
  15f4: v_fmac_f32_e32 v44, v72, v39
  15f8: v_fmac_f32_e32 v43, v73, v39
  15fc: v_fmac_f32_e32 v42, v74, v39
  1600: v_fmac_f32_e32 v60, v75, v39
  1604: s_waitcnt vmcnt(1)
  1608: v_fmac_f32_e32 v47, v76, v39
  160c: v_fmac_f32_e32 v46, v77, v39
  1610: v_fmac_f32_e32 v45, v78, v39
  1614: v_fmac_f32_e32 v61, v79, v39
  1618: s_waitcnt vmcnt(0)
  161c: v_fmac_f32_e32 v50, v80, v39
  1620: v_fmac_f32_e32 v49, v81, v39
  1624: v_fmac_f32_e32 v48, v82, v39
  1628: v_fmac_f32_e32 v64, v83, v39
  162c: v_cmpx_lg_f32_e32 0, v40
  1630: s_cbranch_execz 83                                   ; -> L_1780
  1634: s_nop 0
  1638: v_and_b32_e32 v62, 0xfff, v32
  1640: s_mov_b64 s[56:57], exec
  1644: v_add_nc_u32_e32 v62, v62, v15
  1648: buffer_load_dwordx4 v[72:75], v62, s[20:23], 0 idxen
  1650: buffer_load_dwordx4 v[76:79], v62, s[20:23], 0 idxen offset:16
  1658: buffer_load_dwordx4 v[80:83], v62, s[20:23], 0 idxen offset:32
  1660: s_waitcnt vmcnt(2)
  1664: v_fmac_f32_e32 v44, v72, v40
  1668: v_fmac_f32_e32 v43, v73, v40
  166c: v_fmac_f32_e32 v42, v74, v40
  1670: v_fmac_f32_e32 v60, v75, v40
  1674: s_waitcnt vmcnt(1)
  1678: v_fmac_f32_e32 v47, v76, v40
  167c: v_fmac_f32_e32 v46, v77, v40
  1680: v_fmac_f32_e32 v45, v78, v40
  1684: v_fmac_f32_e32 v61, v79, v40
  1688: s_waitcnt vmcnt(0)
  168c: v_fmac_f32_e32 v50, v80, v40
  1690: v_fmac_f32_e32 v49, v81, v40
  1694: v_fmac_f32_e32 v48, v82, v40
  1698: v_fmac_f32_e32 v64, v83, v40
  169c: v_cmpx_lg_f32_e32 0, v37
  16a0: s_cbranch_execz 55                                   ; -> L_1780
  16a4: s_nop 0
  16a8: v_and_b32_e32 v62, 0xfff, v33
  16b0: s_mov_b64 s[58:59], exec
  16b4: v_add_nc_u32_e32 v62, v62, v15
  16b8: buffer_load_dwordx4 v[72:75], v62, s[20:23], 0 idxen
  16c0: buffer_load_dwordx4 v[76:79], v62, s[20:23], 0 idxen offset:16
  16c8: buffer_load_dwordx4 v[80:83], v62, s[20:23], 0 idxen offset:32
  16d0: s_waitcnt vmcnt(2)
  16d4: v_fmac_f32_e32 v44, v72, v37
  16d8: v_fmac_f32_e32 v43, v73, v37
  16dc: v_fmac_f32_e32 v42, v74, v37
  16e0: v_fmac_f32_e32 v60, v75, v37
  16e4: s_waitcnt vmcnt(1)
  16e8: v_fmac_f32_e32 v47, v76, v37
  16ec: v_fmac_f32_e32 v46, v77, v37
  16f0: v_fmac_f32_e32 v45, v78, v37
  16f4: v_fmac_f32_e32 v61, v79, v37
  16f8: s_waitcnt vmcnt(0)
  16fc: v_fmac_f32_e32 v50, v80, v37
  1700: v_fmac_f32_e32 v49, v81, v37
  1704: v_fmac_f32_e32 v48, v82, v37
  1708: v_fmac_f32_e32 v64, v83, v37
  170c: v_cmpx_lg_f32_e32 0, v36
  1710: s_cbranch_execz 27                                   ; -> L_1780
  1714: s_nop 0
  1718: v_and_b32_e32 v62, 0xfff, v34
  1720: v_add_nc_u32_e32 v62, v62, v15
  1724: s_nop 0
  1728: buffer_load_dwordx4 v[72:75], v62, s[20:23], 0 idxen
  1730: buffer_load_dwordx4 v[76:79], v62, s[20:23], 0 idxen offset:16
  1738: buffer_load_dwordx4 v[80:83], v62, s[20:23], 0 idxen offset:32
  1740: s_waitcnt vmcnt(2)
  1744: v_fmac_f32_e32 v44, v72, v36
  1748: v_fmac_f32_e32 v43, v73, v36
  174c: v_fmac_f32_e32 v42, v74, v36
  1750: v_fmac_f32_e32 v60, v75, v36
  1754: s_waitcnt vmcnt(1)
  1758: v_fmac_f32_e32 v47, v76, v36
  175c: v_fmac_f32_e32 v46, v77, v36
  1760: v_fmac_f32_e32 v45, v78, v36
  1764: v_fmac_f32_e32 v61, v79, v36
  1768: s_waitcnt vmcnt(0)
  176c: v_fmac_f32_e32 v50, v80, v36
  1770: v_fmac_f32_e32 v49, v81, v36
  1774: v_fmac_f32_e32 v48, v82, v36
  1778: v_fmac_f32_e32 v64, v83, v36
  177c: s_nop 0
L_1780:
  1780: s_mov_b64 exec, s[4:5]
  1784: v_mul_legacy_f32_e32 v62, v44, v54
  1788: v_mul_legacy_f32_e32 v63, v47, v54
  178c: v_mul_legacy_f32_e32 v72, v50, v54
  1790: v_mul_legacy_f32_e32 v54, v44, v59
  1794: v_fmac_f32_e32 v62, v43, v55
  1798: v_fmac_f32_e32 v63, v46, v55
  179c: v_fmac_f32_e32 v72, v49, v55
  17a0: v_mul_legacy_f32_e32 v55, v50, v59
  17a4: v_fmac_f32_e32 v54, v43, v68
  17a8: v_fmac_f32_e32 v62, v42, v56
  17ac: v_fmac_f32_e32 v63, v45, v56
  17b0: v_fmac_f32_e32 v72, v48, v56
  17b4: v_mul_legacy_f32_e32 v56, v47, v59
  17b8: v_mul_legacy_f32_e32 v59, v50, v71
  17bc: v_add_f32_e32 v62, v62, v60
  17c0: v_mul_legacy_f32_e32 v60, v44, v71
  17c4: v_add_f32_e32 v63, v63, v61
  17c8: v_add_f32_e32 v61, v72, v64
  17cc: v_mul_legacy_f32_e32 v64, v47, v71
  17d0: v_fmac_f32_e32 v56, v46, v68
  17d4: v_fmac_f32_e32 v55, v49, v68
  17d8: v_fmac_f32_e32 v60, v43, v70
  17dc: v_fmac_f32_e32 v59, v49, v70
  17e0: v_fmac_f32_e32 v64, v46, v70
  17e4: v_mov_b32_e32 v70, 0
  17e8: v_fmac_f32_e32 v54, v42, v67
  17ec: v_fmac_f32_e32 v56, v45, v67
  17f0: v_fmac_f32_e32 v55, v48, v67
  17f4: v_fmac_f32_e32 v60, v42, v69
  17f8: v_fmac_f32_e32 v64, v45, v69
  17fc: v_fmac_f32_e32 v59, v48, v69
  1800: v_mov_b32_e32 v68, v70
  1804: v_mov_b32_e32 v67, v70
  1808: s_and_saveexec_b64 s[4:5], s[0:1]
  180c: s_cbranch_execz 24                                   ; -> L_1870
  1810: v_lshlrev_b32_e32 v67, 5, v65
  1814: s_mov_b64 s[8:9], exec
  1818: s_mov_b64 s[54:55], exec
  181c: s_nop 0
L_1820:
  1820: v_readfirstlane_b32 s40, v67
  1824: v_cmpx_eq_u32_e32 s40, v67
  1828: s_load_dwordx4 s[40:43], s[6:7], s40
  1830: s_waitcnt lgkmcnt(0)
  1834: s_nop 0
  1838: s_nop 0
  183c: s_nop 0
  1840: buffer_load_dword v69, off, s[40:43], 0
  1848: s_andn2_wrexec_b64 s[54:55], s[54:55]
  184c: s_cbranch_execnz -12                                 ; -> L_1820
  1850: s_mov_b64 exec, s[8:9]
  1854: s_waitcnt vmcnt(0)
  1858: v_bfe_u32 v70, v69, 30, 1
  1860: v_bfe_u32 v68, v69, 29, 1
  1868: v_bfe_u32 v67, v69, 17, 12
L_1870:
  1870: s_mov_b64 exec, s[4:5]
  1874: v_mul_lo_u32 v69, v58, v66
  187c: v_add_nc_u32_e32 v69, v69, v57
  1880: s_and_saveexec_b64 s[8:9], s[2:3]
  1884: s_cbranch_execz 16                                   ; -> L_18c8
  1888: s_mov_b64 s[4:5], exec
  188c: s_mov_b64 s[54:55], exec
L_1890:
  1890: v_readfirstlane_b32 s40, v10
  1894: v_cmpx_eq_u32_e32 s40, v10
  1898: s_load_dwordx4 s[40:43], s[6:7], s40
  18a0: s_waitcnt lgkmcnt(0)
  18a4: s_nop 0
  18a8: s_nop 0
  18ac: s_nop 0
  18b0: buffer_load_dwordx3 v[77:79], v69, s[40:43], 0 offen
  18b8: s_andn2_wrexec_b64 s[54:55], s[54:55]
  18bc: s_cbranch_execnz -12                                 ; -> L_1890
  18c0: s_mov_b64 exec, s[4:5]
  18c4: s_nop 0
L_18c8:
  18c8: s_andn2_b64 exec, s[8:9], exec
  18cc: s_cbranch_execz 74                                   ; -> L_19f8
  18d0: s_mov_b64 s[4:5], exec
  18d4: s_mov_b64 s[54:55], exec
L_18d8:
  18d8: v_readfirstlane_b32 s40, v10
  18dc: v_cmpx_eq_u32_e32 s40, v10
  18e0: s_load_dwordx4 s[40:43], s[6:7], s40
  18e8: s_waitcnt lgkmcnt(0)
  18ec: s_nop 0
  18f0: s_nop 0
  18f4: s_nop 0
  18f8: buffer_load_dwordx4 v[71:74], off, s[40:43], 0 offset:96
  1900: s_andn2_wrexec_b64 s[54:55], s[54:55]
  1904: s_cbranch_execnz -12                                 ; -> L_18d8
  1908: s_mov_b64 exec, s[4:5]
  190c: s_mov_b64 s[4:5], exec
  1910: s_mov_b64 s[54:55], exec
  1914: s_nop 0
L_1918:
  1918: v_readfirstlane_b32 s40, v10
  191c: v_cmpx_eq_u32_e32 s40, v10
  1920: s_load_dwordx4 s[40:43], s[6:7], s40
  1928: s_waitcnt lgkmcnt(0)
  192c: s_nop 0
  1930: s_nop 0
  1934: s_nop 0
  1938: buffer_load_dwordx3 v[75:77], off, s[40:43], 0 offset:112
  1940: s_andn2_wrexec_b64 s[54:55], s[54:55]
  1944: s_cbranch_execnz -12                                 ; -> L_1918
  1948: s_mov_b64 exec, s[4:5]
  194c: s_mov_b64 s[4:5], exec
  1950: s_mov_b64 s[54:55], exec
  1954: s_nop 0
L_1958:
  1958: v_readfirstlane_b32 s40, v10
  195c: v_cmpx_eq_u32_e32 s40, v10
  1960: s_load_dwordx4 s[40:43], s[6:7], s40
  1968: s_waitcnt lgkmcnt(0)
  196c: s_nop 0
  1970: s_nop 0
  1974: s_nop 0
  1978: buffer_load_dwordx2 v[78:79], v69, s[40:43], 0 offen
  1980: s_andn2_wrexec_b64 s[54:55], s[54:55]
  1984: s_cbranch_execnz -12                                 ; -> L_1958
  1988: s_mov_b64 exec, s[4:5]
  198c: s_waitcnt vmcnt(0)
  1990: v_lshlrev_b32_e32 v69, 8, v79
  1994: v_lshrrev_b32_e32 v80, 8, v78
  1998: s_mov_b64 s[40:41], exec
  199c: v_perm_b32 v69, v69, v78, s63
  19a4: v_cvt_f32_u32_e32 v78, v80
  19a8: v_cvt_f32_u32_sdwa v80, v79 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  19b0: v_cvt_f32_u32_e32 v69, v69
  19b4: v_fma_f32 v79, v78, v75, v71
  19bc: v_fma_f32 v77, v80, v77, v73
  19c4: v_fma_f32 v78, v69, v76, v72
  19cc: v_cmpx_ne_u32_e32 0, v74
  19d0: v_cmp_eq_u32_e64 s[4:5], 1, v74
  19d8: v_cndmask_b32_e64 v69, v79, v78, s[4:5]
  19e0: v_cndmask_b32_e64 v78, v78, v77, s[4:5]
  19e8: v_cndmask_b32_e64 v79, v77, v79, s[4:5]
  19f0: v_mov_b32_e32 v77, v69
  19f4: s_nop 0
L_19f8:
  19f8: s_mov_b64 exec, s[8:9]
  19fc: v_mul_lo_u32 v69, v53, v66
  1a04: s_mov_b64 s[4:5], exec
  1a08: s_mov_b64 s[8:9], exec
  1a0c: v_add_nc_u32_e32 v71, v69, v52
L_1a10:
  1a10: v_readfirstlane_b32 s40, v10
  1a14: v_cmpx_eq_u32_e32 s40, v10
  1a18: s_load_dwordx4 s[40:43], s[6:7], s40
  1a20: s_waitcnt lgkmcnt(0)
  1a24: s_nop 0
  1a28: s_nop 0
  1a2c: s_nop 0
  1a30: buffer_load_dword v69, v71, s[40:43], 0 offen
  1a38: s_andn2_wrexec_b64 s[8:9], s[8:9]
  1a3c: s_cbranch_execnz -12                                 ; -> L_1a10
  1a40: s_mov_b64 exec, s[4:5]
  1a44: s_and_saveexec_b64 s[8:9], vcc
  1a48: s_cbranch_execz 57                                   ; -> L_1b30
  1a4c: s_nop 0
  1a50: s_waitcnt vmcnt(0)
  1a54: v_and_b32_e32 v71, 0x3ff, v69
  1a5c: v_bfe_u32 v72, v69, 10, 10
  1a64: v_bfe_u32 v69, v69, 20, 10
  1a6c: v_mul_lo_u32 v73, v51, v66
  1a74: s_mov_b64 s[4:5], exec
  1a78: v_cvt_f32_u32_e32 v71, v71
  1a7c: v_cvt_f32_u32_e32 v72, v72
  1a80: v_cvt_f32_u32_e32 v69, v69
  1a84: s_mov_b64 s[54:55], exec
  1a88: v_fma_f32 v81, 0x3b002008, v71, -1.0                 ; 0x3b002008=0.001955034f
  1a94: v_fma_f32 v85, 0x3b002008, v72, -1.0                 ; 0x3b002008=0.001955034f
  1aa0: v_fma_f32 v84, 0x3b002008, v69, -1.0                 ; 0x3b002008=0.001955034f
  1aac: v_add_nc_u32_e32 v69, v73, v41
L_1ab0:
  1ab0: v_readfirstlane_b32 s40, v10
  1ab4: v_cmpx_eq_u32_e32 s40, v10
  1ab8: s_load_dwordx4 s[40:43], s[6:7], s40
  1ac0: s_waitcnt lgkmcnt(0)
  1ac4: s_nop 0
  1ac8: s_nop 0
  1acc: s_nop 0
  1ad0: buffer_load_dword v71, v69, s[40:43], 0 offen
  1ad8: s_andn2_wrexec_b64 s[54:55], s[54:55]
  1adc: s_cbranch_execnz -12                                 ; -> L_1ab0
  1ae0: s_mov_b64 exec, s[4:5]
  1ae4: s_waitcnt vmcnt(0)
  1ae8: v_and_b32_e32 v69, 0x3ff, v71
  1af0: v_bfe_u32 v72, v71, 10, 10
  1af8: v_bfe_u32 v71, v71, 20, 10
  1b00: v_cvt_f32_u32_e32 v69, v69
  1b04: v_cvt_f32_u32_e32 v72, v72
  1b08: v_cvt_f32_u32_e32 v71, v71
  1b0c: v_fma_f32 v88, 0x3b002008, v69, -1.0                 ; 0x3b002008=0.001955034f
  1b18: v_fma_f32 v87, 0x3b002008, v72, -1.0                 ; 0x3b002008=0.001955034f
  1b24: v_fma_f32 v86, 0x3b002008, v71, -1.0                 ; 0x3b002008=0.001955034f
L_1b30:
  1b30: s_andn2_b64 exec, s[8:9], exec
  1b34: s_cbranch_execz 0x90                                 ; -> L_1d78
  1b38: s_mov_b64 s[40:41], exec
  1b3c: s_waitcnt vmcnt(0)
  1b40: v_cmpx_gt_i32_e32 0, v69
  1b44: s_cbranch_execz 72                                   ; -> L_1c68
  1b48: v_and_b32_e32 v71, 0x3ff, v69
  1b50: v_bfe_u32 v72, v69, 10, 10
  1b58: v_bfe_u32 v69, v69, 20, 10
  1b60: v_cvt_f32_u32_e32 v71, v71
  1b64: v_cvt_f32_u32_e32 v72, v72
  1b68: v_cvt_f32_u32_e32 v69, v69
  1b6c: v_fma_f32 v71, 0x3b002008, v71, -1.0                 ; 0x3b002008=0.001955034f
  1b78: v_fma_f32 v72, 0x3b002008, v72, -1.0                 ; 0x3b002008=0.001955034f
  1b84: v_fma_f32 v69, 0x3bc9422c, v69, s62                  ; 0x3bc9422c=0.006141922f
  1b90: v_sub_f32_e64 v73, 1.0, |v71|
  1b98: v_cmp_le_f32_e64 s[4:5], 0, v72
  1ba0: v_mul_legacy_f32_e32 v76, 0.15915494, v69
  1ba4: v_sub_f32_e64 v73, v73, |v72|
  1bac: v_trunc_f32_e32 v76, v76
  1bb0: v_max_f32_e64 v74, -v73, -v73 clamp
  1bb8: v_fma_f32 v69, v69, 0.15915494, -v76
  1bc0: v_cndmask_b32_e64 v75, v74, -v74, s[4:5]
  1bc8: v_cmp_le_f32_e64 s[4:5], 0, v71
  1bd0: v_add_f32_e32 v72, v75, v72
  1bd4: v_cndmask_b32_e64 v74, v74, -v74, s[4:5]
  1bdc: v_add_f32_e32 v71, v74, v71
  1be0: v_mul_legacy_f32_e32 v74, v72, v72
  1be4: v_fmac_f32_e32 v74, v71, v71
  1be8: v_fmac_f32_e32 v74, v73, v73
  1bec: v_rsq_f32_e32 v74, v74
  1bf0: v_mul_legacy_f32_e32 v84, v74, v73
  1bf4: v_mul_legacy_f32_e32 v85, v72, v74
  1bf8: v_sin_f32_e32 v72, v69
  1bfc: v_mul_legacy_f32_e32 v81, v71, v74
  1c00: v_cmp_le_f32_e64 s[4:5], 0, v84
  1c08: v_cos_f32_e32 v69, v69
  1c0c: v_cndmask_b32_e64 v75, -1.0, 1.0, s[4:5]
  1c14: v_fma_f32 v73, v74, v73, v75
  1c1c: v_mul_legacy_f32_e32 v74, v75, v81
  1c20: v_rcp_f32_e32 v73, v73
  1c24: v_mul_legacy_f32_e32 v71, v85, v73
  1c28: v_mul_legacy_f32_e32 v73, v73, v81
  1c2c: v_mul_legacy_f32_e32 v76, v71, v81
  1c30: v_fma_f32 v71, v71, v85, -v75
  1c38: v_fma_f32 v73, v73, v74, -1.0
  1c40: v_mul_legacy_f32_e32 v75, v75, v76
  1c44: v_mul_legacy_f32_e32 v76, v76, v72
  1c48: v_mul_legacy_f32_e32 v71, v71, v72
  1c4c: v_mul_legacy_f32_e32 v72, v85, v72
  1c50: v_fma_f32 v88, v73, v69, -v76
  1c58: v_fma_f32 v87, v75, v69, -v71
  1c60: v_fma_f32 v86, v74, v69, -v72
L_1c68:
  1c68: s_andn2_b64 exec, s[40:41], exec
  1c6c: s_cbranch_execz 66                                   ; -> L_1d78
  1c70: v_bfe_u32 v71, v69, 16, 7
  1c78: v_cvt_f32_ubyte0_e32 v72, v69
  1c7c: v_bfe_u32 v73, v69, 23, 7
  1c84: v_cvt_f32_ubyte1_e32 v69, v69
  1c88: v_cvt_f32_ubyte0_e32 v71, v71
  1c8c: v_fma_f32 v72, 0x3c008081, v72, -1.0                 ; 0x3c008081=0.007843138f
  1c98: v_cvt_f32_ubyte0_e32 v73, v73
  1c9c: v_fma_f32 v69, 0x3c008081, v69, -1.0                 ; 0x3c008081=0.007843138f
  1ca8: v_fma_f32 v71, 0x3c810204, v71, -1.0                 ; 0x3c810204=0.01574803f
  1cb4: v_sub_f32_e64 v74, 1.0, |v72|
  1cbc: v_fma_f32 v73, 0x3c810204, v73, -1.0                 ; 0x3c810204=0.01574803f
  1cc8: v_cmp_le_f32_e64 s[4:5], 0, v69
  1cd0: v_sub_f32_e64 v75, 1.0, |v71|
  1cd8: v_sub_f32_e64 v74, v74, |v69|
  1ce0: v_sub_f32_e64 v75, v75, |v73|
  1ce8: v_max_f32_e64 v76, -v74, -v74 clamp
  1cf0: v_max_f32_e64 v80, -v75, -v75 clamp
  1cf8: v_cndmask_b32_e64 v81, v76, -v76, s[4:5]
  1d00: v_cmp_le_f32_e64 s[4:5], 0, v73
  1d08: v_add_f32_e32 v69, v81, v69
  1d0c: v_cndmask_b32_e64 v82, v80, -v80, s[4:5]
  1d14: v_cmp_le_f32_e64 s[4:5], 0, v72
  1d1c: v_add_f32_e32 v73, v82, v73
  1d20: v_cndmask_b32_e64 v76, v76, -v76, s[4:5]
  1d28: v_cmp_le_f32_e64 s[4:5], 0, v71
  1d30: v_add_f32_e32 v72, v76, v72
  1d34: v_cndmask_b32_e64 v80, v80, -v80, s[4:5]
  1d3c: v_mul_legacy_f32_e32 v76, v69, v69
  1d40: v_add_f32_e32 v71, v80, v71
  1d44: v_mul_legacy_f32_e32 v80, v73, v73
  1d48: v_fmac_f32_e32 v76, v72, v72
  1d4c: v_fmac_f32_e32 v80, v71, v71
  1d50: v_fmac_f32_e32 v76, v74, v74
  1d54: v_fmac_f32_e32 v80, v75, v75
  1d58: v_rsq_f32_e32 v76, v76
  1d5c: v_rsq_f32_e32 v80, v80
  1d60: v_mul_legacy_f32_e32 v81, v72, v76
  1d64: v_mul_legacy_f32_e32 v85, v69, v76
  1d68: v_mul_legacy_f32_e32 v84, v76, v74
  1d6c: v_mul_legacy_f32_e32 v88, v71, v80
  1d70: v_mul_legacy_f32_e32 v87, v73, v80
  1d74: v_mul_legacy_f32_e32 v86, v80, v75
L_1d78:
  1d78: s_mov_b64 exec, s[8:9]
  1d7c: v_cmp_eq_u32_e64 s[4:5], 0, v70
  1d84: s_waitcnt vmcnt(0)
  1d88: v_mov_b32_e32 v69, 0
  1d8c: v_mov_b32_e32 v89, 0
  1d90: s_mov_b64 s[54:55], exec
  1d94: v_cmpx_ne_u32_e32 0, v70
  1d98: s_cbranch_execz 39                                   ; -> L_1e38
  1d9c: s_nop 0
  1da0: v_mov_b32_e32 v89, v67
  1da4: s_mov_b64 s[56:57], exec
  1da8: v_cmpx_eq_u32_e32 0, v68
  1dac: s_cbranch_execz 32                                   ; -> L_1e30
  1db0: v_lshl_add_u32 v69, v66, v67, v38
  1db8: s_mov_b64 s[8:9], exec
  1dbc: s_mov_b64 s[58:59], exec
  1dc0: v_and_b32_e32 v70, -4, v69
  1dc4: s_nop 0
L_1dc8:
  1dc8: v_readfirstlane_b32 s40, v10
  1dcc: v_cmpx_eq_u32_e32 s40, v10
  1dd0: s_load_dwordx4 s[40:43], s[6:7], s40
  1dd8: s_waitcnt lgkmcnt(0)
  1ddc: s_nop 0
  1de0: s_nop 0
  1de4: s_nop 0
  1de8: buffer_load_dword v71, v70, s[40:43], 0 offen
  1df0: s_andn2_wrexec_b64 s[58:59], s[58:59]
  1df4: s_cbranch_execnz -12                                 ; -> L_1dc8
  1df8: s_mov_b64 exec, s[8:9]
  1dfc: v_lshlrev_b32_e32 v69, 3, v69
  1e00: v_mov_b32_e32 v70, 0xffff
  1e08: v_cmp_ne_u32_e64 s[8:9], 0, v67
  1e10: v_and_b32_e32 v69, 24, v69
  1e14: v_cndmask_b32_e64 v70, 0xff, v70, s[8:9]
  1e20: s_waitcnt vmcnt(0)
  1e24: v_lshrrev_b32_e32 v69, v69, v71
  1e28: v_and_b32_e32 v89, v69, v70
  1e2c: s_nop 0
L_1e30:
  1e30: s_mov_b64 exec, s[56:57]
  1e34: v_mov_b32_e32 v69, -1
L_1e38:
  1e38: s_mov_b64 exec, s[54:55]
  1e3c: v_mov_b32_e32 v92, 0
  1e40: v_cmp_eq_u32_e64 s[8:9], -1, v69
  1e48: v_mov_b32_e32 v91, v92
  1e4c: v_mov_b32_e32 v90, v92
  1e50: s_xor_b64 s[8:9], s[8:9], -1
  1e54: s_and_saveexec_b64 s[8:9], s[8:9]
  1e58: s_cbranch_execz 77                                   ; -> L_1f90
  1e5c: s_nop 0
  1e60: v_mul_lo_u32 v69, v35, v66
  1e68: s_mov_b64 s[54:55], exec
  1e6c: v_add_nc_u32_e32 v69, v69, v38
  1e70: v_cmpx_eq_u32_e32 4, v35
  1e74: s_cbranch_execz 24                                   ; -> L_1ed8
  1e78: s_mov_b64 s[56:57], exec
  1e7c: s_mov_b64 s[58:59], exec
L_1e80:
  1e80: v_readfirstlane_b32 s40, v10
  1e84: v_cmpx_eq_u32_e32 s40, v10
  1e88: s_load_dwordx4 s[40:43], s[6:7], s40
  1e90: s_waitcnt lgkmcnt(0)
  1e94: s_nop 0
  1e98: s_nop 0
  1e9c: s_nop 0
  1ea0: buffer_load_dword v70, v69, s[40:43], 0 offen
  1ea8: s_andn2_wrexec_b64 s[58:59], s[58:59]
  1eac: s_cbranch_execnz -12                                 ; -> L_1e80
  1eb0: s_mov_b64 exec, s[56:57]
  1eb4: s_waitcnt vmcnt(0)
  1eb8: v_bfe_u32 v89, v70, 0, 8
  1ec0: v_bfe_u32 v90, v70, 8, 8
  1ec8: v_bfe_u32 v91, v70, 16, 8
  1ed0: v_lshrrev_b32_e32 v92, 24, v70
  1ed4: s_nop 0
L_1ed8:
  1ed8: s_andn2_b64 exec, s[54:55], exec
  1edc: s_cbranch_execz 44                                   ; -> L_1f90
  1ee0: s_mov_b64 s[56:57], exec
  1ee4: v_cmpx_eq_u32_e32 8, v35
  1ee8: s_cbranch_execz 23                                   ; -> L_1f48
  1eec: s_nop 0
  1ef0: s_mov_b64 s[58:59], exec
  1ef4: s_mov_b64 s[60:61], exec
L_1ef8:
  1ef8: v_readfirstlane_b32 s40, v10
  1efc: v_cmpx_eq_u32_e32 s40, v10
  1f00: s_load_dwordx4 s[40:43], s[6:7], s40
  1f08: s_waitcnt lgkmcnt(0)
  1f0c: s_nop 0
  1f10: s_nop 0
  1f14: s_nop 0
  1f18: buffer_load_dwordx2 v[70:71], v69, s[40:43], 0 offen
  1f20: s_andn2_wrexec_b64 s[60:61], s[60:61]
  1f24: s_cbranch_execnz -12                                 ; -> L_1ef8
  1f28: s_mov_b64 exec, s[58:59]
  1f2c: s_waitcnt vmcnt(0)
  1f30: v_lshrrev_b32_e32 v90, 16, v70
  1f34: v_lshrrev_b32_e32 v92, 16, v71
  1f38: v_and_b32_e32 v89, 0xffff, v70
  1f40: v_and_b32_e32 v91, 0xffff, v71
L_1f48:
  1f48: s_andn2_b64 exec, s[56:57], exec
  1f4c: s_cbranch_execz 16                                   ; -> L_1f90
  1f50: s_mov_b64 s[58:59], exec
  1f54: s_mov_b64 s[60:61], exec
L_1f58:
  1f58: v_readfirstlane_b32 s40, v10
  1f5c: v_cmpx_eq_u32_e32 s40, v10
  1f60: s_load_dwordx4 s[40:43], s[6:7], s40
  1f68: s_waitcnt lgkmcnt(0)
  1f6c: s_nop 0
  1f70: s_nop 0
  1f74: s_nop 0
  1f78: buffer_load_dwordx4 v[89:92], v69, s[40:43], 0 offen
  1f80: s_andn2_wrexec_b64 s[60:61], s[60:61]
  1f84: s_cbranch_execnz -12                                 ; -> L_1f58
  1f88: s_mov_b64 exec, s[58:59]
  1f8c: s_nop 0
L_1f90:
  1f90: s_mov_b64 exec, s[8:9]
  1f94: v_mov_b32_e32 v75, 0
  1f98: v_mov_b32_e32 v82, 1.0
  1f9c: v_mov_b32_e32 v76, v75
  1fa0: v_mov_b32_e32 v80, v75
  1fa4: s_and_saveexec_b64 s[8:9], s[4:5]
  1fa8: s_cbranch_execz 33                                   ; -> L_2030
  1fac: s_nop 0
  1fb0: v_mul_lo_u32 v69, v30, v66
  1fb8: s_mov_b64 s[54:55], exec
  1fbc: s_mov_b64 s[56:57], exec
  1fc0: v_add_nc_u32_e32 v69, v69, v29
  1fc4: s_nop 0
L_1fc8:
  1fc8: v_readfirstlane_b32 s40, v10
  1fcc: v_cmpx_eq_u32_e32 s40, v10
  1fd0: s_load_dwordx4 s[40:43], s[6:7], s40
  1fd8: s_waitcnt lgkmcnt(0)
  1fdc: s_nop 0
  1fe0: s_nop 0
  1fe4: s_nop 0
  1fe8: buffer_load_dword v70, v69, s[40:43], 0 offen
  1ff0: s_andn2_wrexec_b64 s[56:57], s[56:57]
  1ff4: s_cbranch_execnz -12                                 ; -> L_1fc8
  1ff8: s_mov_b64 exec, s[54:55]
  1ffc: s_waitcnt vmcnt(0)
  2000: v_cvt_f32_ubyte0_e32 v69, v70
  2004: v_cvt_f32_ubyte1_e32 v71, v70
  2008: v_cvt_f32_ubyte2_e32 v72, v70
  200c: v_cvt_f32_ubyte3_e32 v70, v70
  2010: v_mul_legacy_f32_e32 v82, 0x3b808081, v69            ; 0x3b808081=0.003921569f
  2018: v_mul_legacy_f32_e32 v80, 0x3b808081, v71            ; 0x3b808081=0.003921569f
  2020: v_mul_legacy_f32_e32 v76, 0x3b808081, v72            ; 0x3b808081=0.003921569f
  2028: v_mul_legacy_f32_e32 v75, 0x3b808081, v70            ; 0x3b808081=0.003921569f
L_2030:
  2030: s_mov_b64 exec, s[8:9]
  2034: v_mov_b32_e32 v69, 0
  2038: v_mov_b32_e32 v93, 0
  203c: s_xor_b64 s[8:9], s[4:5], -1
  2040: s_and_saveexec_b64 s[54:55], s[8:9]
  2044: s_cbranch_execz 40                                   ; -> L_20e8
  2048: s_mov_b64 s[56:57], exec
  204c: v_cmpx_eq_u32_e32 0, v68
  2050: s_cbranch_execz 33                                   ; -> L_20d8
  2054: s_nop 0
  2058: v_lshl_add_u32 v68, v66, v67, v24
  2060: s_mov_b64 s[8:9], exec
  2064: s_mov_b64 s[58:59], exec
  2068: v_and_b32_e32 v69, -4, v68
  206c: s_nop 0
L_2070:
  2070: v_readfirstlane_b32 s40, v10
  2074: v_cmpx_eq_u32_e32 s40, v10
  2078: s_load_dwordx4 s[40:43], s[6:7], s40
  2080: s_waitcnt lgkmcnt(0)
  2084: s_nop 0
  2088: s_nop 0
  208c: s_nop 0
  2090: buffer_load_dword v70, v69, s[40:43], 0 offen
  2098: s_andn2_wrexec_b64 s[58:59], s[58:59]
  209c: s_cbranch_execnz -12                                 ; -> L_2070
  20a0: s_mov_b64 exec, s[8:9]
  20a4: v_lshlrev_b32_e32 v68, 3, v68
  20a8: v_mov_b32_e32 v69, 0xffff
  20b0: v_cmp_ne_u32_e64 s[8:9], 0, v67
  20b8: v_and_b32_e32 v68, 24, v68
  20bc: v_cndmask_b32_e64 v67, 0xff, v69, s[8:9]
  20c8: s_waitcnt vmcnt(0)
  20cc: v_lshrrev_b32_e32 v68, v68, v70
  20d0: v_and_b32_e32 v67, v68, v67
  20d4: s_nop 0
L_20d8:
  20d8: s_mov_b64 exec, s[56:57]
  20dc: v_mov_b32_e32 v69, -1
  20e0: v_mov_b32_e32 v93, v67
  20e4: s_nop 0
L_20e8:
  20e8: s_mov_b64 exec, s[54:55]
  20ec: v_mov_b32_e32 v96, 0
  20f0: v_cmp_eq_u32_e64 s[8:9], -1, v69
  20f8: v_mov_b32_e32 v95, v96
  20fc: v_mov_b32_e32 v94, v96
  2100: s_xor_b64 s[8:9], s[8:9], -1
  2104: s_and_saveexec_b64 s[8:9], s[8:9]
  2108: s_cbranch_execz 77                                   ; -> L_2240
  210c: s_nop 0
  2110: v_mul_lo_u32 v67, v23, v66
  2118: s_mov_b64 s[54:55], exec
  211c: v_add_nc_u32_e32 v67, v67, v24
  2120: v_cmpx_eq_u32_e32 4, v23
  2124: s_cbranch_execz 24                                   ; -> L_2188
  2128: s_mov_b64 s[56:57], exec
  212c: s_mov_b64 s[58:59], exec
L_2130:
  2130: v_readfirstlane_b32 s40, v10
  2134: v_cmpx_eq_u32_e32 s40, v10
  2138: s_load_dwordx4 s[40:43], s[6:7], s40
  2140: s_waitcnt lgkmcnt(0)
  2144: s_nop 0
  2148: s_nop 0
  214c: s_nop 0
  2150: buffer_load_dword v68, v67, s[40:43], 0 offen
  2158: s_andn2_wrexec_b64 s[58:59], s[58:59]
  215c: s_cbranch_execnz -12                                 ; -> L_2130
  2160: s_mov_b64 exec, s[56:57]
  2164: s_waitcnt vmcnt(0)
  2168: v_bfe_u32 v93, v68, 0, 8
  2170: v_bfe_u32 v94, v68, 8, 8
  2178: v_bfe_u32 v95, v68, 16, 8
  2180: v_lshrrev_b32_e32 v96, 24, v68
  2184: s_nop 0
L_2188:
  2188: s_andn2_b64 exec, s[54:55], exec
  218c: s_cbranch_execz 44                                   ; -> L_2240
  2190: s_mov_b64 s[56:57], exec
  2194: v_cmpx_eq_u32_e32 8, v23
  2198: s_cbranch_execz 23                                   ; -> L_21f8
  219c: s_nop 0
  21a0: s_mov_b64 s[58:59], exec
  21a4: s_mov_b64 s[60:61], exec
L_21a8:
  21a8: v_readfirstlane_b32 s40, v10
  21ac: v_cmpx_eq_u32_e32 s40, v10
  21b0: s_load_dwordx4 s[40:43], s[6:7], s40
  21b8: s_waitcnt lgkmcnt(0)
  21bc: s_nop 0
  21c0: s_nop 0
  21c4: s_nop 0
  21c8: buffer_load_dwordx2 v[68:69], v67, s[40:43], 0 offen
  21d0: s_andn2_wrexec_b64 s[60:61], s[60:61]
  21d4: s_cbranch_execnz -12                                 ; -> L_21a8
  21d8: s_mov_b64 exec, s[58:59]
  21dc: s_waitcnt vmcnt(0)
  21e0: v_lshrrev_b32_e32 v94, 16, v68
  21e4: v_lshrrev_b32_e32 v96, 16, v69
  21e8: v_and_b32_e32 v93, 0xffff, v68
  21f0: v_and_b32_e32 v95, 0xffff, v69
L_21f8:
  21f8: s_andn2_b64 exec, s[56:57], exec
  21fc: s_cbranch_execz 16                                   ; -> L_2240
  2200: s_mov_b64 s[58:59], exec
  2204: s_mov_b64 s[60:61], exec
L_2208:
  2208: v_readfirstlane_b32 s40, v10
  220c: v_cmpx_eq_u32_e32 s40, v10
  2210: s_load_dwordx4 s[40:43], s[6:7], s40
  2218: s_waitcnt lgkmcnt(0)
  221c: s_nop 0
  2220: s_nop 0
  2224: s_nop 0
  2228: buffer_load_dwordx4 v[93:96], v67, s[40:43], 0 offen
  2230: s_andn2_wrexec_b64 s[60:61], s[60:61]
  2234: s_cbranch_execnz -12                                 ; -> L_2208
  2238: s_mov_b64 exec, s[58:59]
  223c: s_nop 0
L_2240:
  2240: s_mov_b64 exec, s[8:9]
  2244: v_mov_b32_e32 v97, 0
  2248: v_mov_b32_e32 v100, 1.0
  224c: v_mov_b32_e32 v98, v97
  2250: v_mov_b32_e32 v99, v97
  2254: s_and_saveexec_b64 s[4:5], s[4:5]
  2258: s_cbranch_execz 33                                   ; -> L_22e0
  225c: s_nop 0
  2260: v_mul_lo_u32 v66, v17, v66
  2268: s_mov_b64 s[8:9], exec
  226c: s_mov_b64 s[54:55], exec
  2270: v_add_nc_u32_e32 v66, v66, v16
  2274: s_nop 0
L_2278:
  2278: v_readfirstlane_b32 s40, v10
  227c: v_cmpx_eq_u32_e32 s40, v10
  2280: s_load_dwordx4 s[40:43], s[6:7], s40
  2288: s_waitcnt lgkmcnt(0)
  228c: s_nop 0
  2290: s_nop 0
  2294: s_nop 0
  2298: buffer_load_dword v67, v66, s[40:43], 0 offen
  22a0: s_andn2_wrexec_b64 s[54:55], s[54:55]
  22a4: s_cbranch_execnz -12                                 ; -> L_2278
  22a8: s_mov_b64 exec, s[8:9]
  22ac: s_waitcnt vmcnt(0)
  22b0: v_cvt_f32_ubyte0_e32 v66, v67
  22b4: v_cvt_f32_ubyte1_e32 v68, v67
  22b8: v_cvt_f32_ubyte2_e32 v69, v67
  22bc: v_cvt_f32_ubyte3_e32 v67, v67
  22c0: v_mul_legacy_f32_e32 v100, 0x3b808081, v66           ; 0x3b808081=0.003921569f
  22c8: v_mul_legacy_f32_e32 v99, 0x3b808081, v68            ; 0x3b808081=0.003921569f
  22d0: v_mul_legacy_f32_e32 v98, 0x3b808081, v69            ; 0x3b808081=0.003921569f
  22d8: v_mul_legacy_f32_e32 v97, 0x3b808081, v67            ; 0x3b808081=0.003921569f
L_22e0:
  22e0: s_mov_b64 exec, s[4:5]
  22e4: s_waitcnt vmcnt(0)
  22e8: v_and_b32_e32 v66, 0xfff, v89
  22f0: s_mov_b64 s[4:5], exec
  22f4: v_add_nc_u32_e32 v66, v66, v15
  22f8: buffer_load_dwordx4 v[68:71], v66, s[20:23], 0 idxen
  2300: buffer_load_dwordx4 v[101:104], v66, s[20:23], 0 idxen offset:16
  2308: buffer_load_dwordx4 v[105:108], v66, s[20:23], 0 idxen offset:32
  2310: s_waitcnt vmcnt(2)
  2314: v_mul_legacy_f32_e32 v67, v69, v82
  2318: v_mul_legacy_f32_e32 v66, v70, v82
  231c: v_mul_legacy_f32_e32 v83, v71, v82
  2320: v_mul_legacy_f32_e32 v68, v68, v82
  2324: s_waitcnt vmcnt(1)
  2328: v_mul_legacy_f32_e32 v71, v101, v82
  232c: v_mul_legacy_f32_e32 v70, v102, v82
  2330: v_mul_legacy_f32_e32 v69, v103, v82
  2334: v_mul_legacy_f32_e32 v89, v104, v82
  2338: s_waitcnt vmcnt(0)
  233c: v_mul_legacy_f32_e32 v74, v105, v82
  2340: v_mul_legacy_f32_e32 v73, v106, v82
  2344: v_mul_legacy_f32_e32 v72, v107, v82
  2348: v_mul_legacy_f32_e32 v82, v108, v82
  234c: v_cmpx_lg_f32_e32 0, v80
  2350: s_cbranch_execz 0xc3                                 ; -> L_2660
  2354: s_nop 0
  2358: v_and_b32_e32 v90, 0xfff, v90
  2360: s_mov_b64 s[8:9], exec
  2364: v_add_nc_u32_e32 v90, v90, v15
  2368: buffer_load_dwordx4 v[101:104], v90, s[20:23], 0 idxen
  2370: buffer_load_dwordx4 v[105:108], v90, s[20:23], 0 idxen offset:16
  2378: buffer_load_dwordx4 v[109:112], v90, s[20:23], 0 idxen offset:32
  2380: s_waitcnt vmcnt(2)
  2384: v_fmac_f32_e32 v68, v101, v80
  2388: v_fmac_f32_e32 v67, v102, v80
  238c: v_fmac_f32_e32 v66, v103, v80
  2390: v_fmac_f32_e32 v83, v104, v80
  2394: s_waitcnt vmcnt(1)
  2398: v_fmac_f32_e32 v71, v105, v80
  239c: v_fmac_f32_e32 v70, v106, v80
  23a0: v_fmac_f32_e32 v69, v107, v80
  23a4: v_fmac_f32_e32 v89, v108, v80
  23a8: s_waitcnt vmcnt(0)
  23ac: v_fmac_f32_e32 v74, v109, v80
  23b0: v_fmac_f32_e32 v73, v110, v80
  23b4: v_fmac_f32_e32 v72, v111, v80
  23b8: v_fmac_f32_e32 v82, v112, v80
  23bc: v_cmpx_lg_f32_e32 0, v76
  23c0: s_cbranch_execz 0xa7                                 ; -> L_2660
  23c4: s_nop 0
  23c8: v_and_b32_e32 v80, 0xfff, v91
  23d0: s_mov_b64 s[40:41], exec
  23d4: v_add_nc_u32_e32 v80, v80, v15
  23d8: buffer_load_dwordx4 v[101:104], v80, s[20:23], 0 idxen
  23e0: buffer_load_dwordx4 v[105:108], v80, s[20:23], 0 idxen offset:16
  23e8: buffer_load_dwordx4 v[109:112], v80, s[20:23], 0 idxen offset:32
  23f0: s_waitcnt vmcnt(2)
  23f4: v_fmac_f32_e32 v68, v101, v76
  23f8: v_fmac_f32_e32 v67, v102, v76
  23fc: v_fmac_f32_e32 v66, v103, v76
  2400: v_fmac_f32_e32 v83, v104, v76
  2404: s_waitcnt vmcnt(1)
  2408: v_fmac_f32_e32 v71, v105, v76
  240c: v_fmac_f32_e32 v70, v106, v76
  2410: v_fmac_f32_e32 v69, v107, v76
  2414: v_fmac_f32_e32 v89, v108, v76
  2418: s_waitcnt vmcnt(0)
  241c: v_fmac_f32_e32 v74, v109, v76
  2420: v_fmac_f32_e32 v73, v110, v76
  2424: v_fmac_f32_e32 v72, v111, v76
  2428: v_fmac_f32_e32 v82, v112, v76
  242c: v_cmpx_lg_f32_e32 0, v75
  2430: s_cbranch_execz 0x8b                                 ; -> L_2660
  2434: s_nop 0
  2438: v_and_b32_e32 v76, 0xfff, v92
  2440: s_mov_b64 s[42:43], exec
  2444: v_add_nc_u32_e32 v76, v76, v15
  2448: buffer_load_dwordx4 v[101:104], v76, s[20:23], 0 idxen
  2450: buffer_load_dwordx4 v[105:108], v76, s[20:23], 0 idxen offset:16
  2458: buffer_load_dwordx4 v[109:112], v76, s[20:23], 0 idxen offset:32
  2460: s_waitcnt vmcnt(2)
  2464: v_fmac_f32_e32 v68, v101, v75
  2468: v_fmac_f32_e32 v67, v102, v75
  246c: v_fmac_f32_e32 v66, v103, v75
  2470: v_fmac_f32_e32 v83, v104, v75
  2474: s_waitcnt vmcnt(1)
  2478: v_fmac_f32_e32 v71, v105, v75
  247c: v_fmac_f32_e32 v70, v106, v75
  2480: v_fmac_f32_e32 v69, v107, v75
  2484: v_fmac_f32_e32 v89, v108, v75
  2488: s_waitcnt vmcnt(0)
  248c: v_fmac_f32_e32 v74, v109, v75
  2490: v_fmac_f32_e32 v73, v110, v75
  2494: v_fmac_f32_e32 v72, v111, v75
  2498: v_fmac_f32_e32 v82, v112, v75
  249c: v_cmpx_lg_f32_e32 0, v100
  24a0: s_cbranch_execz 0x6f                                 ; -> L_2660
  24a4: s_nop 0
  24a8: v_and_b32_e32 v75, 0xfff, v93
  24b0: s_mov_b64 s[54:55], exec
  24b4: v_add_nc_u32_e32 v75, v75, v15
  24b8: buffer_load_dwordx4 v[90:93], v75, s[20:23], 0 idxen
  24c0: buffer_load_dwordx4 v[101:104], v75, s[20:23], 0 idxen offset:16
  24c8: buffer_load_dwordx4 v[105:108], v75, s[20:23], 0 idxen offset:32
  24d0: s_waitcnt vmcnt(2)
  24d4: v_fmac_f32_e32 v68, v90, v100
  24d8: v_fmac_f32_e32 v67, v91, v100
  24dc: v_fmac_f32_e32 v66, v92, v100
  24e0: v_fmac_f32_e32 v83, v93, v100
  24e4: s_waitcnt vmcnt(1)
  24e8: v_fmac_f32_e32 v71, v101, v100
  24ec: v_fmac_f32_e32 v70, v102, v100
  24f0: v_fmac_f32_e32 v69, v103, v100
  24f4: v_fmac_f32_e32 v89, v104, v100
  24f8: s_waitcnt vmcnt(0)
  24fc: v_fmac_f32_e32 v74, v105, v100
  2500: v_fmac_f32_e32 v73, v106, v100
  2504: v_fmac_f32_e32 v72, v107, v100
  2508: v_fmac_f32_e32 v82, v108, v100
  250c: v_cmpx_lg_f32_e32 0, v99
  2510: s_cbranch_execz 83                                   ; -> L_2660
  2514: s_nop 0
  2518: v_and_b32_e32 v75, 0xfff, v94
  2520: s_mov_b64 s[56:57], exec
  2524: v_add_nc_u32_e32 v75, v75, v15
  2528: buffer_load_dwordx4 v[90:93], v75, s[20:23], 0 idxen
  2530: buffer_load_dwordx4 v[100:103], v75, s[20:23], 0 idxen offset:16
  2538: buffer_load_dwordx4 v[104:107], v75, s[20:23], 0 idxen offset:32
  2540: s_waitcnt vmcnt(2)
  2544: v_fmac_f32_e32 v68, v90, v99
  2548: v_fmac_f32_e32 v67, v91, v99
  254c: v_fmac_f32_e32 v66, v92, v99
  2550: v_fmac_f32_e32 v83, v93, v99
  2554: s_waitcnt vmcnt(1)
  2558: v_fmac_f32_e32 v71, v100, v99
  255c: v_fmac_f32_e32 v70, v101, v99
  2560: v_fmac_f32_e32 v69, v102, v99
  2564: v_fmac_f32_e32 v89, v103, v99
  2568: s_waitcnt vmcnt(0)
  256c: v_fmac_f32_e32 v74, v104, v99
  2570: v_fmac_f32_e32 v73, v105, v99
  2574: v_fmac_f32_e32 v72, v106, v99
  2578: v_fmac_f32_e32 v82, v107, v99
  257c: v_cmpx_lg_f32_e32 0, v98
  2580: s_cbranch_execz 55                                   ; -> L_2660
  2584: s_nop 0
  2588: v_and_b32_e32 v75, 0xfff, v95
  2590: s_mov_b64 s[58:59], exec
  2594: v_add_nc_u32_e32 v75, v75, v15
  2598: buffer_load_dwordx4 v[90:93], v75, s[20:23], 0 idxen
  25a0: buffer_load_dwordx4 v[99:102], v75, s[20:23], 0 idxen offset:16
  25a8: buffer_load_dwordx4 v[103:106], v75, s[20:23], 0 idxen offset:32
  25b0: s_waitcnt vmcnt(2)
  25b4: v_fmac_f32_e32 v68, v90, v98
  25b8: v_fmac_f32_e32 v67, v91, v98
  25bc: v_fmac_f32_e32 v66, v92, v98
  25c0: v_fmac_f32_e32 v83, v93, v98
  25c4: s_waitcnt vmcnt(1)
  25c8: v_fmac_f32_e32 v71, v99, v98
  25cc: v_fmac_f32_e32 v70, v100, v98
  25d0: v_fmac_f32_e32 v69, v101, v98
  25d4: v_fmac_f32_e32 v89, v102, v98
  25d8: s_waitcnt vmcnt(0)
  25dc: v_fmac_f32_e32 v74, v103, v98
  25e0: v_fmac_f32_e32 v73, v104, v98
  25e4: v_fmac_f32_e32 v72, v105, v98
  25e8: v_fmac_f32_e32 v82, v106, v98
  25ec: v_cmpx_lg_f32_e32 0, v97
  25f0: s_cbranch_execz 27                                   ; -> L_2660
  25f4: s_nop 0
  25f8: v_and_b32_e32 v75, 0xfff, v96
  2600: v_add_nc_u32_e32 v75, v75, v15
  2604: s_nop 0
  2608: buffer_load_dwordx4 v[90:93], v75, s[20:23], 0 idxen
  2610: buffer_load_dwordx4 v[98:101], v75, s[20:23], 0 idxen offset:16
  2618: buffer_load_dwordx4 v[102:105], v75, s[20:23], 0 idxen offset:32
  2620: s_waitcnt vmcnt(2)
  2624: v_fmac_f32_e32 v68, v90, v97
  2628: v_fmac_f32_e32 v67, v91, v97
  262c: v_fmac_f32_e32 v66, v92, v97
  2630: v_fmac_f32_e32 v83, v93, v97
  2634: s_waitcnt vmcnt(1)
  2638: v_fmac_f32_e32 v71, v98, v97
  263c: v_fmac_f32_e32 v70, v99, v97
  2640: v_fmac_f32_e32 v69, v100, v97
  2644: v_fmac_f32_e32 v89, v101, v97
  2648: s_waitcnt vmcnt(0)
  264c: v_fmac_f32_e32 v74, v102, v97
  2650: v_fmac_f32_e32 v73, v103, v97
  2654: v_fmac_f32_e32 v72, v104, v97
  2658: v_fmac_f32_e32 v82, v105, v97
  265c: s_nop 0
L_2660:
  2660: s_mov_b64 exec, s[4:5]
  2664: v_mul_legacy_f32_e32 v75, v68, v77
  2668: v_mul_legacy_f32_e32 v76, v71, v77
  266c: v_mul_legacy_f32_e32 v90, v74, v77
  2670: v_mul_legacy_f32_e32 v77, v68, v81
  2674: v_mul_legacy_f32_e32 v80, v71, v81
  2678: v_fmac_f32_e32 v75, v67, v78
  267c: v_fmac_f32_e32 v76, v70, v78
  2680: v_fmac_f32_e32 v90, v73, v78
  2684: v_fmac_f32_e32 v77, v67, v85
  2688: v_fmac_f32_e32 v80, v70, v85
  268c: v_fmac_f32_e32 v75, v66, v79
  2690: v_fmac_f32_e32 v76, v69, v79
  2694: v_fmac_f32_e32 v90, v72, v79
  2698: v_mul_legacy_f32_e32 v79, v74, v81
  269c: v_mul_legacy_f32_e32 v81, v74, v88
  26a0: v_add_f32_e32 v78, v75, v83
  26a4: v_mul_legacy_f32_e32 v83, v71, v88
  26a8: v_add_f32_e32 v75, v76, v89
  26ac: v_add_f32_e32 v76, v90, v82
  26b0: v_mul_legacy_f32_e32 v82, v68, v88
  26b4: v_fmac_f32_e32 v79, v73, v85
  26b8: v_fmac_f32_e32 v83, v70, v87
  26bc: v_fmac_f32_e32 v81, v73, v87
  26c0: v_mov_b32_e32 v90, 0
  26c4: v_fmac_f32_e32 v82, v67, v87
  26c8: v_fmac_f32_e32 v77, v66, v84
  26cc: v_fmac_f32_e32 v80, v69, v84
  26d0: v_fmac_f32_e32 v79, v72, v84
  26d4: v_fmac_f32_e32 v83, v69, v86
  26d8: v_fmac_f32_e32 v82, v66, v86
  26dc: v_fmac_f32_e32 v81, v72, v86
  26e0: v_mov_b32_e32 v88, v90
  26e4: v_mov_b32_e32 v87, v90
  26e8: s_and_saveexec_b64 s[0:1], s[0:1]
  26ec: s_cbranch_execz 24                                   ; -> L_2750
  26f0: v_lshlrev_b32_e32 v65, 5, v65
  26f4: s_mov_b64 s[4:5], exec
  26f8: s_mov_b64 s[8:9], exec
  26fc: s_nop 0
L_2700:
  2700: v_readfirstlane_b32 s40, v65
  2704: v_cmpx_eq_u32_e32 s40, v65
  2708: s_load_dwordx4 s[40:43], s[6:7], s40
  2710: s_waitcnt lgkmcnt(0)
  2714: s_nop 0
  2718: s_nop 0
  271c: s_nop 0
  2720: buffer_load_dword v84, off, s[40:43], 0
  2728: s_andn2_wrexec_b64 s[8:9], s[8:9]
  272c: s_cbranch_execnz -12                                 ; -> L_2700
  2730: s_mov_b64 exec, s[4:5]
  2734: s_waitcnt vmcnt(0)
  2738: v_bfe_u32 v90, v84, 30, 1
  2740: v_bfe_u32 v88, v84, 29, 1
  2748: v_bfe_u32 v87, v84, 17, 12
L_2750:
  2750: s_mov_b64 exec, s[0:1]
  2754: v_mul_lo_u32 v58, v58, v18
  275c: v_add_nc_u32_e32 v57, v58, v57
  2760: s_and_saveexec_b64 s[4:5], s[2:3]
  2764: s_cbranch_execz 16                                   ; -> L_27a8
  2768: s_mov_b64 s[8:9], exec
  276c: s_mov_b64 s[40:41], exec
L_2770:
  2770: v_readfirstlane_b32 s0, v10
  2774: v_cmpx_eq_u32_e32 s0, v10
  2778: s_load_dwordx4 s[0:3], s[6:7], s0
  2780: s_waitcnt lgkmcnt(0)
  2784: s_nop 0
  2788: s_nop 0
  278c: s_nop 0
  2790: buffer_load_dwordx3 v[84:86], v57, s[0:3], 0 offen
  2798: s_andn2_wrexec_b64 s[40:41], s[40:41]
  279c: s_cbranch_execnz -12                                 ; -> L_2770
  27a0: s_mov_b64 exec, s[8:9]
  27a4: s_nop 0
L_27a8:
  27a8: s_andn2_b64 exec, s[4:5], exec
  27ac: s_cbranch_execz 74                                   ; -> L_28d8
  27b0: s_mov_b64 s[8:9], exec
  27b4: s_mov_b64 s[40:41], exec
L_27b8:
  27b8: v_readfirstlane_b32 s0, v10
  27bc: v_cmpx_eq_u32_e32 s0, v10
  27c0: s_load_dwordx4 s[0:3], s[6:7], s0
  27c8: s_waitcnt lgkmcnt(0)
  27cc: s_nop 0
  27d0: s_nop 0
  27d4: s_nop 0
  27d8: buffer_load_dwordx4 v[91:94], off, s[0:3], 0 offset:96
  27e0: s_andn2_wrexec_b64 s[40:41], s[40:41]
  27e4: s_cbranch_execnz -12                                 ; -> L_27b8
  27e8: s_mov_b64 exec, s[8:9]
  27ec: s_mov_b64 s[8:9], exec
  27f0: s_mov_b64 s[40:41], exec
  27f4: s_nop 0
L_27f8:
  27f8: v_readfirstlane_b32 s0, v10
  27fc: v_cmpx_eq_u32_e32 s0, v10
  2800: s_load_dwordx4 s[0:3], s[6:7], s0
  2808: s_waitcnt lgkmcnt(0)
  280c: s_nop 0
  2810: s_nop 0
  2814: s_nop 0
  2818: buffer_load_dwordx3 v[95:97], off, s[0:3], 0 offset:112
  2820: s_andn2_wrexec_b64 s[40:41], s[40:41]
  2824: s_cbranch_execnz -12                                 ; -> L_27f8
  2828: s_mov_b64 exec, s[8:9]
  282c: s_mov_b64 s[8:9], exec
  2830: s_mov_b64 s[40:41], exec
  2834: s_nop 0
L_2838:
  2838: v_readfirstlane_b32 s0, v10
  283c: v_cmpx_eq_u32_e32 s0, v10
  2840: s_load_dwordx4 s[0:3], s[6:7], s0
  2848: s_waitcnt lgkmcnt(0)
  284c: s_nop 0
  2850: s_nop 0
  2854: s_nop 0
  2858: buffer_load_dwordx2 v[84:85], v57, s[0:3], 0 offen
  2860: s_andn2_wrexec_b64 s[40:41], s[40:41]
  2864: s_cbranch_execnz -12                                 ; -> L_2838
  2868: s_mov_b64 exec, s[8:9]
  286c: s_waitcnt vmcnt(0)
  2870: v_lshlrev_b32_e32 v57, 8, v85
  2874: v_lshrrev_b32_e32 v58, 8, v84
  2878: v_cvt_f32_u32_sdwa v65, v85 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  2880: s_mov_b64 s[2:3], exec
  2884: v_perm_b32 v57, v57, v84, s63
  288c: v_cvt_f32_u32_e32 v58, v58
  2890: v_fma_f32 v84, v65, v97, v93
  2898: v_cvt_f32_u32_e32 v57, v57
  289c: v_fma_f32 v86, v58, v95, v91
  28a4: v_fma_f32 v85, v57, v96, v92
  28ac: v_cmpx_ne_u32_e32 0, v94
  28b0: v_cmp_eq_u32_e64 s[0:1], 1, v94
  28b8: v_cndmask_b32_e64 v57, v86, v85, s[0:1]
  28c0: v_cndmask_b32_e64 v85, v85, v84, s[0:1]
  28c8: v_cndmask_b32_e64 v86, v84, v86, s[0:1]
  28d0: v_mov_b32_e32 v84, v57
  28d4: s_nop 0
L_28d8:
  28d8: s_mov_b64 exec, s[4:5]
  28dc: v_mul_lo_u32 v53, v53, v18
  28e4: s_mov_b64 s[4:5], exec
  28e8: s_mov_b64 s[8:9], exec
  28ec: v_add_nc_u32_e32 v53, v53, v52
L_28f0:
  28f0: v_readfirstlane_b32 s0, v10
  28f4: v_cmpx_eq_u32_e32 s0, v10
  28f8: s_load_dwordx4 s[0:3], s[6:7], s0
  2900: s_waitcnt lgkmcnt(0)
  2904: s_nop 0
  2908: s_nop 0
  290c: s_nop 0
  2910: buffer_load_dword v52, v53, s[0:3], 0 offen
  2918: s_andn2_wrexec_b64 s[8:9], s[8:9]
  291c: s_cbranch_execnz -12                                 ; -> L_28f0
  2920: s_mov_b64 exec, s[4:5]
  2924: s_and_saveexec_b64 s[4:5], vcc
  2928: s_cbranch_execz 57                                   ; -> L_2a10
  292c: s_nop 0
  2930: s_waitcnt vmcnt(0)
  2934: v_bfe_u32 v57, v52, 10, 10
  293c: v_and_b32_e32 v53, 0x3ff, v52
  2944: v_bfe_u32 v52, v52, 20, 10
  294c: v_mul_lo_u32 v58, v51, v18
  2954: s_mov_b64 s[8:9], exec
  2958: v_cvt_f32_u32_e32 v57, v57
  295c: v_cvt_f32_u32_e32 v51, v53
  2960: v_cvt_f32_u32_e32 v65, v52
  2964: s_mov_b64 s[40:41], exec
  2968: v_fma_f32 v52, 0x3b002008, v57, -1.0                 ; 0x3b002008=0.001955034f
  2974: v_fma_f32 v53, 0x3b002008, v51, -1.0                 ; 0x3b002008=0.001955034f
  2980: v_fma_f32 v51, 0x3b002008, v65, -1.0                 ; 0x3b002008=0.001955034f
  298c: v_add_nc_u32_e32 v41, v58, v41
L_2990:
  2990: v_readfirstlane_b32 s0, v10
  2994: v_cmpx_eq_u32_e32 s0, v10
  2998: s_load_dwordx4 s[0:3], s[6:7], s0
  29a0: s_waitcnt lgkmcnt(0)
  29a4: s_nop 0
  29a8: s_nop 0
  29ac: s_nop 0
  29b0: buffer_load_dword v57, v41, s[0:3], 0 offen
  29b8: s_andn2_wrexec_b64 s[40:41], s[40:41]
  29bc: s_cbranch_execnz -12                                 ; -> L_2990
  29c0: s_mov_b64 exec, s[8:9]
  29c4: s_waitcnt vmcnt(0)
  29c8: v_and_b32_e32 v41, 0x3ff, v57
  29d0: v_bfe_u32 v58, v57, 10, 10
  29d8: v_bfe_u32 v57, v57, 20, 10
  29e0: v_cvt_f32_u32_e32 v41, v41
  29e4: v_cvt_f32_u32_e32 v65, v58
  29e8: v_cvt_f32_u32_e32 v89, v57
  29ec: v_fma_f32 v58, 0x3b002008, v41, -1.0                 ; 0x3b002008=0.001955034f
  29f8: v_fma_f32 v57, 0x3b002008, v65, -1.0                 ; 0x3b002008=0.001955034f
  2a04: v_fma_f32 v41, 0x3b002008, v89, -1.0                 ; 0x3b002008=0.001955034f
L_2a10:
  2a10: s_andn2_b64 exec, s[4:5], exec
  2a14: s_cbranch_execz 0x8a                                 ; -> L_2c40
  2a18: s_mov_b64 s[0:1], exec
  2a1c: s_waitcnt vmcnt(0)
  2a20: v_cmpx_gt_i32_e32 0, v52
  2a24: s_cbranch_execz 70                                   ; -> L_2b40
  2a28: v_and_b32_e32 v41, 0x3ff, v52
  2a30: v_bfe_u32 v51, v52, 10, 10
  2a38: v_bfe_u32 v52, v52, 20, 10
  2a40: v_cvt_f32_u32_e32 v41, v41
  2a44: v_cvt_f32_u32_e32 v51, v51
  2a48: v_cvt_f32_u32_e32 v52, v52
  2a4c: v_fma_f32 v41, 0x3b002008, v41, -1.0                 ; 0x3b002008=0.001955034f
  2a58: v_fma_f32 v51, 0x3b002008, v51, -1.0                 ; 0x3b002008=0.001955034f
  2a64: v_fma_f32 v89, 0x3bc9422c, v52, s62                  ; 0x3bc9422c=0.006141922f
  2a70: v_sub_f32_e64 v53, 1.0, |v41|
  2a78: v_cmp_le_f32_e32 vcc, 0, v51
  2a7c: v_sub_f32_e64 v53, v53, |v51|
  2a84: v_max_f32_e64 v57, -v53, -v53 clamp
  2a8c: v_cndmask_b32_e64 v58, v57, -v57, vcc
  2a94: v_cmp_le_f32_e32 vcc, 0, v41
  2a98: v_add_f32_e32 v58, v58, v51
  2a9c: v_cndmask_b32_e64 v57, v57, -v57, vcc
  2aa4: v_mul_legacy_f32_e32 v51, v58, v58
  2aa8: v_add_f32_e32 v41, v57, v41
  2aac: v_fmac_f32_e32 v51, v41, v41
  2ab0: v_fmac_f32_e32 v51, v53, v53
  2ab4: v_rsq_f32_e32 v57, v51
  2ab8: v_mul_legacy_f32_e32 v51, v57, v53
  2abc: v_cmp_le_f32_e32 vcc, 0, v51
  2ac0: v_cndmask_b32_e64 v65, -1.0, 1.0, vcc
  2ac8: v_fma_f32 v52, v57, v53, v65
  2ad0: v_mul_legacy_f32_e32 v53, 0.15915494, v89
  2ad4: v_rcp_f32_e32 v91, v52
  2ad8: v_trunc_f32_e32 v53, v53
  2adc: v_mul_legacy_f32_e32 v52, v58, v57
  2ae0: v_fma_f32 v58, v89, 0.15915494, -v53
  2ae8: v_mul_legacy_f32_e32 v53, v41, v57
  2aec: v_mul_legacy_f32_e32 v41, v52, v91
  2af0: v_sin_f32_e32 v57, v58
  2af4: v_mul_legacy_f32_e32 v89, v65, v53
  2af8: v_mul_legacy_f32_e32 v91, v91, v53
  2afc: v_mul_legacy_f32_e32 v92, v41, v53
  2b00: v_fma_f32 v41, v41, v52, -v65
  2b08: v_cos_f32_e32 v93, v58
  2b0c: v_fma_f32 v58, v91, v89, -1.0
  2b14: v_mul_legacy_f32_e32 v65, v65, v92
  2b18: v_mul_legacy_f32_e32 v91, v92, v57
  2b1c: v_mul_legacy_f32_e32 v41, v41, v57
  2b20: v_mul_legacy_f32_e32 v92, v52, v57
  2b24: v_fma_f32 v57, v65, v93, -v41
  2b2c: v_fma_f32 v58, v58, v93, -v91
  2b34: v_fma_f32 v41, v89, v93, -v92
  2b3c: s_nop 0
L_2b40:
  2b40: s_andn2_b64 exec, s[0:1], exec
  2b44: s_cbranch_execz 62                                   ; -> L_2c40
  2b48: v_bfe_u32 v41, v52, 16, 7
  2b50: v_cvt_f32_ubyte0_e32 v51, v52
  2b54: v_bfe_u32 v53, v52, 23, 7
  2b5c: v_cvt_f32_ubyte1_e32 v52, v52
  2b60: v_cvt_f32_ubyte0_e32 v41, v41
  2b64: v_fma_f32 v51, 0x3c008081, v51, -1.0                 ; 0x3c008081=0.007843138f
  2b70: v_cvt_f32_ubyte0_e32 v53, v53
  2b74: v_fma_f32 v52, 0x3c008081, v52, -1.0                 ; 0x3c008081=0.007843138f
  2b80: v_fma_f32 v41, 0x3c810204, v41, -1.0                 ; 0x3c810204=0.01574803f
  2b8c: v_sub_f32_e64 v57, 1.0, |v51|
  2b94: v_fma_f32 v53, 0x3c810204, v53, -1.0                 ; 0x3c810204=0.01574803f
  2ba0: v_cmp_le_f32_e32 vcc, 0, v52
  2ba4: v_sub_f32_e64 v58, 1.0, |v41|
  2bac: v_sub_f32_e64 v57, v57, |v52|
  2bb4: v_sub_f32_e64 v65, v58, |v53|
  2bbc: v_max_f32_e64 v58, -v57, -v57 clamp
  2bc4: v_max_f32_e64 v89, -v65, -v65 clamp
  2bcc: v_cndmask_b32_e64 v91, v58, -v58, vcc
  2bd4: v_cmp_le_f32_e32 vcc, 0, v53
  2bd8: v_add_f32_e32 v52, v91, v52
  2bdc: v_cndmask_b32_e64 v92, v89, -v89, vcc
  2be4: v_cmp_le_f32_e32 vcc, 0, v51
  2be8: v_add_f32_e32 v91, v92, v53
  2bec: v_cndmask_b32_e64 v58, v58, -v58, vcc
  2bf4: v_cmp_le_f32_e32 vcc, 0, v41
  2bf8: v_mul_legacy_f32_e32 v53, v52, v52
  2bfc: v_add_f32_e32 v51, v58, v51
  2c00: v_cndmask_b32_e64 v89, v89, -v89, vcc
  2c08: v_mul_legacy_f32_e32 v58, v91, v91
  2c0c: v_fmac_f32_e32 v53, v51, v51
  2c10: v_add_f32_e32 v41, v89, v41
  2c14: v_fmac_f32_e32 v53, v57, v57
  2c18: v_fmac_f32_e32 v58, v41, v41
  2c1c: v_rsq_f32_e32 v89, v53
  2c20: v_fmac_f32_e32 v58, v65, v65
  2c24: v_rsq_f32_e32 v92, v58
  2c28: v_mul_legacy_f32_e32 v53, v51, v89
  2c2c: v_mul_legacy_f32_e32 v51, v89, v57
  2c30: v_mul_legacy_f32_e32 v52, v52, v89
  2c34: v_mul_legacy_f32_e32 v58, v41, v92
  2c38: v_mul_legacy_f32_e32 v57, v91, v92
  2c3c: v_mul_legacy_f32_e32 v41, v92, v65
L_2c40:
  2c40: s_mov_b64 exec, s[4:5]
  2c44: v_cmp_eq_u32_e32 vcc, 0, v90
  2c48: v_mov_b32_e32 v65, 0
  2c4c: v_mov_b32_e32 v89, 0
  2c50: s_mov_b64 s[4:5], exec
  2c54: v_cmpx_ne_u32_e32 0, v90
  2c58: s_cbranch_execz 39                                   ; -> L_2cf8
  2c5c: s_nop 0
  2c60: v_mov_b32_e32 v89, v87
  2c64: s_mov_b64 s[8:9], exec
  2c68: v_cmpx_eq_u32_e32 0, v88
  2c6c: s_cbranch_execz 32                                   ; -> L_2cf0
  2c70: v_lshl_add_u32 v65, v18, v87, v38
  2c78: s_mov_b64 s[40:41], exec
  2c7c: s_mov_b64 s[42:43], exec
  2c80: v_and_b32_e32 v89, -4, v65
  2c84: s_nop 0
L_2c88:
  2c88: v_readfirstlane_b32 s0, v10
  2c8c: v_cmpx_eq_u32_e32 s0, v10
  2c90: s_load_dwordx4 s[0:3], s[6:7], s0
  2c98: s_waitcnt lgkmcnt(0)
  2c9c: s_nop 0
  2ca0: s_nop 0
  2ca4: s_nop 0
  2ca8: buffer_load_dword v90, v89, s[0:3], 0 offen
  2cb0: s_andn2_wrexec_b64 s[42:43], s[42:43]
  2cb4: s_cbranch_execnz -12                                 ; -> L_2c88
  2cb8: s_mov_b64 exec, s[40:41]
  2cbc: v_lshlrev_b32_e32 v65, 3, v65
  2cc0: v_mov_b32_e32 v89, 0xffff
  2cc8: v_cmp_ne_u32_e64 s[0:1], 0, v87
  2cd0: v_and_b32_e32 v65, 24, v65
  2cd4: v_cndmask_b32_e64 v89, 0xff, v89, s[0:1]
  2ce0: s_waitcnt vmcnt(0)
  2ce4: v_lshrrev_b32_e32 v65, v65, v90
  2ce8: v_and_b32_e32 v89, v65, v89
  2cec: s_nop 0
L_2cf0:
  2cf0: s_mov_b64 exec, s[8:9]
  2cf4: v_mov_b32_e32 v65, -1
L_2cf8:
  2cf8: s_mov_b64 exec, s[4:5]
  2cfc: v_mov_b32_e32 v92, 0
  2d00: v_cmp_eq_u32_e64 s[0:1], -1, v65
  2d08: v_mov_b32_e32 v91, v92
  2d0c: v_mov_b32_e32 v90, v92
  2d10: s_xor_b64 s[0:1], s[0:1], -1
  2d14: s_and_saveexec_b64 s[4:5], s[0:1]
  2d18: s_cbranch_execz 77                                   ; -> L_2e50
  2d1c: s_nop 0
  2d20: v_mul_lo_u32 v65, v35, v18
  2d28: s_mov_b64 s[8:9], exec
  2d2c: v_add_nc_u32_e32 v38, v65, v38
  2d30: v_cmpx_eq_u32_e32 4, v35
  2d34: s_cbranch_execz 24                                   ; -> L_2d98
  2d38: s_mov_b64 s[40:41], exec
  2d3c: s_mov_b64 s[42:43], exec
L_2d40:
  2d40: v_readfirstlane_b32 s0, v10
  2d44: v_cmpx_eq_u32_e32 s0, v10
  2d48: s_load_dwordx4 s[0:3], s[6:7], s0
  2d50: s_waitcnt lgkmcnt(0)
  2d54: s_nop 0
  2d58: s_nop 0
  2d5c: s_nop 0
  2d60: buffer_load_dword v35, v38, s[0:3], 0 offen
  2d68: s_andn2_wrexec_b64 s[42:43], s[42:43]
  2d6c: s_cbranch_execnz -12                                 ; -> L_2d40
  2d70: s_mov_b64 exec, s[40:41]
  2d74: s_waitcnt vmcnt(0)
  2d78: v_bfe_u32 v89, v35, 0, 8
  2d80: v_bfe_u32 v90, v35, 8, 8
  2d88: v_bfe_u32 v91, v35, 16, 8
  2d90: v_lshrrev_b32_e32 v92, 24, v35
  2d94: s_nop 0
L_2d98:
  2d98: s_andn2_b64 exec, s[8:9], exec
  2d9c: s_cbranch_execz 44                                   ; -> L_2e50
  2da0: s_mov_b64 s[40:41], exec
  2da4: v_cmpx_eq_u32_e32 8, v35
  2da8: s_cbranch_execz 23                                   ; -> L_2e08
  2dac: s_nop 0
  2db0: s_mov_b64 s[42:43], exec
  2db4: s_mov_b64 s[54:55], exec
L_2db8:
  2db8: v_readfirstlane_b32 s0, v10
  2dbc: v_cmpx_eq_u32_e32 s0, v10
  2dc0: s_load_dwordx4 s[0:3], s[6:7], s0
  2dc8: s_waitcnt lgkmcnt(0)
  2dcc: s_nop 0
  2dd0: s_nop 0
  2dd4: s_nop 0
  2dd8: buffer_load_dwordx2 v[93:94], v38, s[0:3], 0 offen
  2de0: s_andn2_wrexec_b64 s[54:55], s[54:55]
  2de4: s_cbranch_execnz -12                                 ; -> L_2db8
  2de8: s_mov_b64 exec, s[42:43]
  2dec: s_waitcnt vmcnt(0)
  2df0: v_lshrrev_b32_e32 v90, 16, v93
  2df4: v_lshrrev_b32_e32 v92, 16, v94
  2df8: v_and_b32_e32 v89, 0xffff, v93
  2e00: v_and_b32_e32 v91, 0xffff, v94
L_2e08:
  2e08: s_andn2_b64 exec, s[40:41], exec
  2e0c: s_cbranch_execz 16                                   ; -> L_2e50
  2e10: s_mov_b64 s[42:43], exec
  2e14: s_mov_b64 s[54:55], exec
L_2e18:
  2e18: v_readfirstlane_b32 s0, v10
  2e1c: v_cmpx_eq_u32_e32 s0, v10
  2e20: s_load_dwordx4 s[0:3], s[6:7], s0
  2e28: s_waitcnt lgkmcnt(0)
  2e2c: s_nop 0
  2e30: s_nop 0
  2e34: s_nop 0
  2e38: buffer_load_dwordx4 v[89:92], v38, s[0:3], 0 offen
  2e40: s_andn2_wrexec_b64 s[54:55], s[54:55]
  2e44: s_cbranch_execnz -12                                 ; -> L_2e18
  2e48: s_mov_b64 exec, s[42:43]
  2e4c: s_nop 0
L_2e50:
  2e50: s_mov_b64 exec, s[4:5]
  2e54: v_mov_b32_e32 v35, 0
  2e58: v_mov_b32_e32 v93, 1.0
  2e5c: v_mov_b32_e32 v38, v35
  2e60: v_mov_b32_e32 v65, v35
  2e64: s_and_saveexec_b64 s[4:5], vcc
  2e68: s_cbranch_execz 33                                   ; -> L_2ef0
  2e6c: s_nop 0
  2e70: v_mul_lo_u32 v30, v30, v18
  2e78: s_mov_b64 s[8:9], exec
  2e7c: s_mov_b64 s[40:41], exec
  2e80: v_add_nc_u32_e32 v29, v30, v29
  2e84: s_nop 0
L_2e88:
  2e88: v_readfirstlane_b32 s0, v10
  2e8c: v_cmpx_eq_u32_e32 s0, v10
  2e90: s_load_dwordx4 s[0:3], s[6:7], s0
  2e98: s_waitcnt lgkmcnt(0)
  2e9c: s_nop 0
  2ea0: s_nop 0
  2ea4: s_nop 0
  2ea8: buffer_load_dword v30, v29, s[0:3], 0 offen
  2eb0: s_andn2_wrexec_b64 s[40:41], s[40:41]
  2eb4: s_cbranch_execnz -12                                 ; -> L_2e88
  2eb8: s_mov_b64 exec, s[8:9]
  2ebc: s_waitcnt vmcnt(0)
  2ec0: v_cvt_f32_ubyte2_e32 v38, v30
  2ec4: v_cvt_f32_ubyte0_e32 v29, v30
  2ec8: v_cvt_f32_ubyte1_e32 v35, v30
  2ecc: v_cvt_f32_ubyte3_e32 v30, v30
  2ed0: v_mul_legacy_f32_e32 v38, 0x3b808081, v38            ; 0x3b808081=0.003921569f
  2ed8: v_mul_legacy_f32_e32 v93, 0x3b808081, v29            ; 0x3b808081=0.003921569f
  2ee0: v_mul_legacy_f32_e32 v65, 0x3b808081, v35            ; 0x3b808081=0.003921569f
  2ee8: v_mul_legacy_f32_e32 v35, 0x3b808081, v30            ; 0x3b808081=0.003921569f
L_2ef0:
  2ef0: s_mov_b64 exec, s[4:5]
  2ef4: v_mov_b32_e32 v29, 0
  2ef8: v_mov_b32_e32 v94, 0
  2efc: s_xor_b64 s[0:1], vcc, -1
  2f00: s_and_saveexec_b64 s[4:5], s[0:1]
  2f04: s_cbranch_execz 40                                   ; -> L_2fa8
  2f08: s_mov_b64 s[8:9], exec
  2f0c: v_cmpx_eq_u32_e32 0, v88
  2f10: s_cbranch_execz 33                                   ; -> L_2f98
  2f14: s_nop 0
  2f18: v_lshl_add_u32 v29, v18, v87, v24
  2f20: s_mov_b64 s[40:41], exec
  2f24: s_mov_b64 s[42:43], exec
  2f28: v_and_b32_e32 v30, -4, v29
  2f2c: s_nop 0
L_2f30:
  2f30: v_readfirstlane_b32 s0, v10
  2f34: v_cmpx_eq_u32_e32 s0, v10
  2f38: s_load_dwordx4 s[0:3], s[6:7], s0
  2f40: s_waitcnt lgkmcnt(0)
  2f44: s_nop 0
  2f48: s_nop 0
  2f4c: s_nop 0
  2f50: buffer_load_dword v88, v30, s[0:3], 0 offen
  2f58: s_andn2_wrexec_b64 s[42:43], s[42:43]
  2f5c: s_cbranch_execnz -12                                 ; -> L_2f30
  2f60: s_mov_b64 exec, s[40:41]
  2f64: v_lshlrev_b32_e32 v29, 3, v29
  2f68: v_mov_b32_e32 v30, 0xffff
  2f70: v_cmp_ne_u32_e64 s[0:1], 0, v87
  2f78: v_and_b32_e32 v29, 24, v29
  2f7c: v_cndmask_b32_e64 v30, 0xff, v30, s[0:1]
  2f88: s_waitcnt vmcnt(0)
  2f8c: v_lshrrev_b32_e32 v29, v29, v88
  2f90: v_and_b32_e32 v87, v29, v30
  2f94: s_nop 0
L_2f98:
  2f98: s_mov_b64 exec, s[8:9]
  2f9c: v_mov_b32_e32 v29, -1
  2fa0: v_mov_b32_e32 v94, v87
  2fa4: s_nop 0
L_2fa8:
  2fa8: s_mov_b64 exec, s[4:5]
  2fac: v_mov_b32_e32 v97, 0
  2fb0: v_cmp_eq_u32_e64 s[0:1], -1, v29
  2fb8: v_mov_b32_e32 v96, v97
  2fbc: v_mov_b32_e32 v95, v97
  2fc0: s_xor_b64 s[0:1], s[0:1], -1
  2fc4: s_and_saveexec_b64 s[4:5], s[0:1]
  2fc8: s_cbranch_execz 77                                   ; -> L_3100
  2fcc: s_nop 0
  2fd0: v_mul_lo_u32 v29, v23, v18
  2fd8: s_mov_b64 s[8:9], exec
  2fdc: v_add_nc_u32_e32 v24, v29, v24
  2fe0: v_cmpx_eq_u32_e32 4, v23
  2fe4: s_cbranch_execz 24                                   ; -> L_3048
  2fe8: s_mov_b64 s[40:41], exec
  2fec: s_mov_b64 s[42:43], exec
L_2ff0:
  2ff0: v_readfirstlane_b32 s0, v10
  2ff4: v_cmpx_eq_u32_e32 s0, v10
  2ff8: s_load_dwordx4 s[0:3], s[6:7], s0
  3000: s_waitcnt lgkmcnt(0)
  3004: s_nop 0
  3008: s_nop 0
  300c: s_nop 0
  3010: buffer_load_dword v23, v24, s[0:3], 0 offen
  3018: s_andn2_wrexec_b64 s[42:43], s[42:43]
  301c: s_cbranch_execnz -12                                 ; -> L_2ff0
  3020: s_mov_b64 exec, s[40:41]
  3024: s_waitcnt vmcnt(0)
  3028: v_bfe_u32 v94, v23, 0, 8
  3030: v_bfe_u32 v95, v23, 8, 8
  3038: v_bfe_u32 v96, v23, 16, 8
  3040: v_lshrrev_b32_e32 v97, 24, v23
  3044: s_nop 0
L_3048:
  3048: s_andn2_b64 exec, s[8:9], exec
  304c: s_cbranch_execz 44                                   ; -> L_3100
  3050: s_mov_b64 s[40:41], exec
  3054: v_cmpx_eq_u32_e32 8, v23
  3058: s_cbranch_execz 23                                   ; -> L_30b8
  305c: s_nop 0
  3060: s_mov_b64 s[42:43], exec
  3064: s_mov_b64 s[54:55], exec
L_3068:
  3068: v_readfirstlane_b32 s0, v10
  306c: v_cmpx_eq_u32_e32 s0, v10
  3070: s_load_dwordx4 s[0:3], s[6:7], s0
  3078: s_waitcnt lgkmcnt(0)
  307c: s_nop 0
  3080: s_nop 0
  3084: s_nop 0
  3088: buffer_load_dwordx2 v[29:30], v24, s[0:3], 0 offen
  3090: s_andn2_wrexec_b64 s[54:55], s[54:55]
  3094: s_cbranch_execnz -12                                 ; -> L_3068
  3098: s_mov_b64 exec, s[42:43]
  309c: s_waitcnt vmcnt(0)
  30a0: v_lshrrev_b32_e32 v95, 16, v29
  30a4: v_lshrrev_b32_e32 v97, 16, v30
  30a8: v_and_b32_e32 v94, 0xffff, v29
  30b0: v_and_b32_e32 v96, 0xffff, v30
L_30b8:
  30b8: s_andn2_b64 exec, s[40:41], exec
  30bc: s_cbranch_execz 16                                   ; -> L_3100
  30c0: s_mov_b64 s[42:43], exec
  30c4: s_mov_b64 s[54:55], exec
L_30c8:
  30c8: v_readfirstlane_b32 s0, v10
  30cc: v_cmpx_eq_u32_e32 s0, v10
  30d0: s_load_dwordx4 s[0:3], s[6:7], s0
  30d8: s_waitcnt lgkmcnt(0)
  30dc: s_nop 0
  30e0: s_nop 0
  30e4: s_nop 0
  30e8: buffer_load_dwordx4 v[94:97], v24, s[0:3], 0 offen
  30f0: s_andn2_wrexec_b64 s[54:55], s[54:55]
  30f4: s_cbranch_execnz -12                                 ; -> L_30c8
  30f8: s_mov_b64 exec, s[42:43]
  30fc: s_nop 0
L_3100:
  3100: s_mov_b64 exec, s[4:5]
  3104: v_mov_b32_e32 v98, 0
  3108: v_mov_b32_e32 v101, 1.0
  310c: v_mov_b32_e32 v99, v98
  3110: v_mov_b32_e32 v100, v98
  3114: s_and_saveexec_b64 s[4:5], vcc
  3118: s_cbranch_execz 33                                   ; -> L_31a0
  311c: s_nop 0
  3120: v_mul_lo_u32 v17, v17, v18
  3128: s_mov_b64 s[8:9], exec
  312c: s_mov_b64 s[40:41], exec
  3130: v_add_nc_u32_e32 v16, v17, v16
  3134: s_nop 0
L_3138:
  3138: v_readfirstlane_b32 s0, v10
  313c: v_cmpx_eq_u32_e32 s0, v10
  3140: s_load_dwordx4 s[0:3], s[6:7], s0
  3148: s_waitcnt lgkmcnt(0)
  314c: s_nop 0
  3150: s_nop 0
  3154: s_nop 0
  3158: buffer_load_dword v17, v16, s[0:3], 0 offen
  3160: s_andn2_wrexec_b64 s[40:41], s[40:41]
  3164: s_cbranch_execnz -12                                 ; -> L_3138
  3168: s_mov_b64 exec, s[8:9]
  316c: s_waitcnt vmcnt(0)
  3170: v_cvt_f32_ubyte0_e32 v10, v17
  3174: v_cvt_f32_ubyte1_e32 v16, v17
  3178: v_cvt_f32_ubyte2_e32 v18, v17
  317c: v_cvt_f32_ubyte3_e32 v17, v17
  3180: v_mul_legacy_f32_e32 v101, 0x3b808081, v10           ; 0x3b808081=0.003921569f
  3188: v_mul_legacy_f32_e32 v100, 0x3b808081, v16           ; 0x3b808081=0.003921569f
  3190: v_mul_legacy_f32_e32 v99, 0x3b808081, v18            ; 0x3b808081=0.003921569f
  3198: v_mul_legacy_f32_e32 v98, 0x3b808081, v17            ; 0x3b808081=0.003921569f
L_31a0:
  31a0: s_mov_b64 exec, s[4:5]
  31a4: s_waitcnt vmcnt(0)
  31a8: v_and_b32_e32 v10, 0xfff, v89
  31b0: s_mov_b64 s[0:1], exec
  31b4: v_add_nc_u32_e32 v10, v10, v15
  31b8: buffer_load_dwordx4 v[102:105], v10, s[20:23], 0 idxen
  31c0: buffer_load_dwordx4 v[106:109], v10, s[20:23], 0 idxen offset:16
  31c8: buffer_load_dwordx4 v[110:113], v10, s[20:23], 0 idxen offset:32
  31d0: s_waitcnt vmcnt(2)
  31d4: v_mul_legacy_f32_e32 v18, v102, v93
  31d8: v_mul_legacy_f32_e32 v17, v103, v93
  31dc: v_mul_legacy_f32_e32 v16, v104, v93
  31e0: v_mul_legacy_f32_e32 v88, v105, v93
  31e4: s_waitcnt vmcnt(1)
  31e8: v_mul_legacy_f32_e32 v29, v106, v93
  31ec: v_mul_legacy_f32_e32 v24, v107, v93
  31f0: v_mul_legacy_f32_e32 v23, v108, v93
  31f4: v_mul_legacy_f32_e32 v89, v109, v93
  31f8: s_waitcnt vmcnt(0)
  31fc: v_mul_legacy_f32_e32 v87, v110, v93
  3200: v_mul_legacy_f32_e32 v30, v111, v93
  3204: v_mul_legacy_f32_e32 v10, v112, v93
  3208: v_mul_legacy_f32_e32 v93, v113, v93
  320c: v_cmpx_lg_f32_e32 0, v65
  3210: s_cbranch_execz 0xc3                                 ; -> L_3520
  3214: s_nop 0
  3218: v_and_b32_e32 v90, 0xfff, v90
  3220: s_mov_b64 s[2:3], exec
  3224: v_add_nc_u32_e32 v90, v90, v15
  3228: buffer_load_dwordx4 v[102:105], v90, s[20:23], 0 idxen
  3230: buffer_load_dwordx4 v[106:109], v90, s[20:23], 0 idxen offset:16
  3238: buffer_load_dwordx4 v[110:113], v90, s[20:23], 0 idxen offset:32
  3240: s_waitcnt vmcnt(2)
  3244: v_fmac_f32_e32 v18, v102, v65
  3248: v_fmac_f32_e32 v17, v103, v65
  324c: v_fmac_f32_e32 v16, v104, v65
  3250: v_fmac_f32_e32 v88, v105, v65
  3254: s_waitcnt vmcnt(1)
  3258: v_fmac_f32_e32 v29, v106, v65
  325c: v_fmac_f32_e32 v24, v107, v65
  3260: v_fmac_f32_e32 v23, v108, v65
  3264: v_fmac_f32_e32 v89, v109, v65
  3268: s_waitcnt vmcnt(0)
  326c: v_fmac_f32_e32 v87, v110, v65
  3270: v_fmac_f32_e32 v30, v111, v65
  3274: v_fmac_f32_e32 v10, v112, v65
  3278: v_fmac_f32_e32 v93, v113, v65
  327c: v_cmpx_lg_f32_e32 0, v38
  3280: s_cbranch_execz 0xa7                                 ; -> L_3520
  3284: s_nop 0
  3288: v_and_b32_e32 v65, 0xfff, v91
  3290: s_mov_b64 s[4:5], exec
  3294: v_add_nc_u32_e32 v65, v65, v15
  3298: buffer_load_dwordx4 v[102:105], v65, s[20:23], 0 idxen
  32a0: buffer_load_dwordx4 v[106:109], v65, s[20:23], 0 idxen offset:16
  32a8: buffer_load_dwordx4 v[110:113], v65, s[20:23], 0 idxen offset:32
  32b0: s_waitcnt vmcnt(2)
  32b4: v_fmac_f32_e32 v18, v102, v38
  32b8: v_fmac_f32_e32 v17, v103, v38
  32bc: v_fmac_f32_e32 v16, v104, v38
  32c0: v_fmac_f32_e32 v88, v105, v38
  32c4: s_waitcnt vmcnt(1)
  32c8: v_fmac_f32_e32 v29, v106, v38
  32cc: v_fmac_f32_e32 v24, v107, v38
  32d0: v_fmac_f32_e32 v23, v108, v38
  32d4: v_fmac_f32_e32 v89, v109, v38
  32d8: s_waitcnt vmcnt(0)
  32dc: v_fmac_f32_e32 v87, v110, v38
  32e0: v_fmac_f32_e32 v30, v111, v38
  32e4: v_fmac_f32_e32 v10, v112, v38
  32e8: v_fmac_f32_e32 v93, v113, v38
  32ec: v_cmpx_lg_f32_e32 0, v35
  32f0: s_cbranch_execz 0x8b                                 ; -> L_3520
  32f4: s_nop 0
  32f8: v_and_b32_e32 v38, 0xfff, v92
  3300: s_mov_b64 s[8:9], exec
  3304: v_add_nc_u32_e32 v38, v38, v15
  3308: buffer_load_dwordx4 v[102:105], v38, s[20:23], 0 idxen
  3310: buffer_load_dwordx4 v[106:109], v38, s[20:23], 0 idxen offset:16
  3318: buffer_load_dwordx4 v[110:113], v38, s[20:23], 0 idxen offset:32
  3320: s_waitcnt vmcnt(2)
  3324: v_fmac_f32_e32 v18, v102, v35
  3328: v_fmac_f32_e32 v17, v103, v35
  332c: v_fmac_f32_e32 v16, v104, v35
  3330: v_fmac_f32_e32 v88, v105, v35
  3334: s_waitcnt vmcnt(1)
  3338: v_fmac_f32_e32 v29, v106, v35
  333c: v_fmac_f32_e32 v24, v107, v35
  3340: v_fmac_f32_e32 v23, v108, v35
  3344: v_fmac_f32_e32 v89, v109, v35
  3348: s_waitcnt vmcnt(0)
  334c: v_fmac_f32_e32 v87, v110, v35
  3350: v_fmac_f32_e32 v30, v111, v35
  3354: v_fmac_f32_e32 v10, v112, v35
  3358: v_fmac_f32_e32 v93, v113, v35
  335c: v_cmpx_lg_f32_e32 0, v101
  3360: s_cbranch_execz 0x6f                                 ; -> L_3520
  3364: s_nop 0
  3368: v_and_b32_e32 v38, 0xfff, v94
  3370: s_mov_b64 s[40:41], exec
  3374: v_add_nc_u32_e32 v35, v38, v15
  3378: buffer_load_dwordx4 v[102:105], v35, s[20:23], 0 idxen
  3380: buffer_load_dwordx4 v[106:109], v35, s[20:23], 0 idxen offset:16
  3388: buffer_load_dwordx4 v[110:113], v35, s[20:23], 0 idxen offset:32
  3390: s_waitcnt vmcnt(2)
  3394: v_fmac_f32_e32 v18, v102, v101
  3398: v_fmac_f32_e32 v17, v103, v101
  339c: v_fmac_f32_e32 v16, v104, v101
  33a0: v_fmac_f32_e32 v88, v105, v101
  33a4: s_waitcnt vmcnt(1)
  33a8: v_fmac_f32_e32 v29, v106, v101
  33ac: v_fmac_f32_e32 v24, v107, v101
  33b0: v_fmac_f32_e32 v23, v108, v101
  33b4: v_fmac_f32_e32 v89, v109, v101
  33b8: s_waitcnt vmcnt(0)
  33bc: v_fmac_f32_e32 v87, v110, v101
  33c0: v_fmac_f32_e32 v30, v111, v101
  33c4: v_fmac_f32_e32 v10, v112, v101
  33c8: v_fmac_f32_e32 v93, v113, v101
  33cc: v_cmpx_lg_f32_e32 0, v100
  33d0: s_cbranch_execz 83                                   ; -> L_3520
  33d4: s_nop 0
  33d8: v_and_b32_e32 v38, 0xfff, v95
  33e0: s_mov_b64 s[42:43], exec
  33e4: v_add_nc_u32_e32 v35, v38, v15
  33e8: buffer_load_dwordx4 v[101:104], v35, s[20:23], 0 idxen
  33f0: buffer_load_dwordx4 v[105:108], v35, s[20:23], 0 idxen offset:16
  33f8: buffer_load_dwordx4 v[109:112], v35, s[20:23], 0 idxen offset:32
  3400: s_waitcnt vmcnt(2)
  3404: v_fmac_f32_e32 v18, v101, v100
  3408: v_fmac_f32_e32 v17, v102, v100
  340c: v_fmac_f32_e32 v16, v103, v100
  3410: v_fmac_f32_e32 v88, v104, v100
  3414: s_waitcnt vmcnt(1)
  3418: v_fmac_f32_e32 v29, v105, v100
  341c: v_fmac_f32_e32 v24, v106, v100
  3420: v_fmac_f32_e32 v23, v107, v100
  3424: v_fmac_f32_e32 v89, v108, v100
  3428: s_waitcnt vmcnt(0)
  342c: v_fmac_f32_e32 v87, v109, v100
  3430: v_fmac_f32_e32 v30, v110, v100
  3434: v_fmac_f32_e32 v10, v111, v100
  3438: v_fmac_f32_e32 v93, v112, v100
  343c: v_cmpx_lg_f32_e32 0, v99
  3440: s_cbranch_execz 55                                   ; -> L_3520
  3444: s_nop 0
  3448: v_and_b32_e32 v38, 0xfff, v96
  3450: s_mov_b64 s[54:55], exec
  3454: v_add_nc_u32_e32 v35, v38, v15
  3458: buffer_load_dwordx4 v[100:103], v35, s[20:23], 0 idxen
  3460: buffer_load_dwordx4 v[104:107], v35, s[20:23], 0 idxen offset:16
  3468: buffer_load_dwordx4 v[108:111], v35, s[20:23], 0 idxen offset:32
  3470: s_waitcnt vmcnt(2)
  3474: v_fmac_f32_e32 v18, v100, v99
  3478: v_fmac_f32_e32 v17, v101, v99
  347c: v_fmac_f32_e32 v16, v102, v99
  3480: v_fmac_f32_e32 v88, v103, v99
  3484: s_waitcnt vmcnt(1)
  3488: v_fmac_f32_e32 v29, v104, v99
  348c: v_fmac_f32_e32 v24, v105, v99
  3490: v_fmac_f32_e32 v23, v106, v99
  3494: v_fmac_f32_e32 v89, v107, v99
  3498: s_waitcnt vmcnt(0)
  349c: v_fmac_f32_e32 v87, v108, v99
  34a0: v_fmac_f32_e32 v30, v109, v99
  34a4: v_fmac_f32_e32 v10, v110, v99
  34a8: v_fmac_f32_e32 v93, v111, v99
  34ac: v_cmpx_lg_f32_e32 0, v98
  34b0: s_cbranch_execz 27                                   ; -> L_3520
  34b4: s_nop 0
  34b8: v_and_b32_e32 v38, 0xfff, v97
  34c0: v_add_nc_u32_e32 v15, v38, v15
  34c4: s_nop 0
  34c8: buffer_load_dwordx4 v[94:97], v15, s[20:23], 0 idxen
  34d0: buffer_load_dwordx4 v[99:102], v15, s[20:23], 0 idxen offset:16
  34d8: buffer_load_dwordx4 v[103:106], v15, s[20:23], 0 idxen offset:32
  34e0: s_waitcnt vmcnt(2)
  34e4: v_fmac_f32_e32 v18, v94, v98
  34e8: v_fmac_f32_e32 v17, v95, v98
  34ec: v_fmac_f32_e32 v16, v96, v98
  34f0: v_fmac_f32_e32 v88, v97, v98
  34f4: s_waitcnt vmcnt(1)
  34f8: v_fmac_f32_e32 v29, v99, v98
  34fc: v_fmac_f32_e32 v24, v100, v98
  3500: v_fmac_f32_e32 v23, v101, v98
  3504: v_fmac_f32_e32 v89, v102, v98
  3508: s_waitcnt vmcnt(0)
  350c: v_fmac_f32_e32 v87, v103, v98
  3510: v_fmac_f32_e32 v30, v104, v98
  3514: v_fmac_f32_e32 v10, v105, v98
  3518: v_fmac_f32_e32 v93, v106, v98
  351c: s_nop 0
L_3520:
  3520: s_mov_b64 exec, s[0:1]
  3524: v_mul_legacy_f32_e32 v15, v18, v84
  3528: v_mul_legacy_f32_e32 v35, v29, v84
  352c: v_mul_legacy_f32_e32 v38, v87, v84
  3530: v_mul_legacy_f32_e32 v65, v18, v53
  3534: v_mul_legacy_f32_e32 v84, v29, v53
  3538: v_fmac_f32_e32 v15, v17, v85
  353c: v_fmac_f32_e32 v35, v24, v85
  3540: v_fmac_f32_e32 v38, v30, v85
  3544: v_mul_legacy_f32_e32 v53, v87, v53
  3548: v_fmac_f32_e32 v84, v24, v52
  354c: v_fmac_f32_e32 v15, v16, v86
  3550: v_fmac_f32_e32 v35, v23, v86
  3554: v_fmac_f32_e32 v38, v10, v86
  3558: v_fmac_f32_e32 v53, v30, v52
  355c: v_mul_legacy_f32_e32 v44, v44, v12
  3560: v_add_f32_e32 v15, v15, v88
  3564: v_add_f32_e32 v85, v35, v89
  3568: v_mul_legacy_f32_e32 v88, v18, v58
  356c: v_mul_legacy_f32_e32 v89, v29, v58
  3570: v_mul_legacy_f32_e32 v58, v87, v58
  3574: v_mul_legacy_f32_e32 v35, v42, v12
  3578: v_mul_legacy_f32_e32 v42, v46, v12
  357c: v_fmac_f32_e32 v88, v17, v57
  3580: v_fmac_f32_e32 v89, v24, v57
  3584: v_fmac_f32_e32 v58, v30, v57
  3588: v_mul_legacy_f32_e32 v46, v49, v12
  358c: v_fmac_f32_e32 v42, v70, v13
  3590: v_fmac_f32_e32 v88, v16, v41
  3594: v_fmac_f32_e32 v89, v23, v41
  3598: v_fmac_f32_e32 v58, v10, v41
  359c: v_mul_legacy_f32_e32 v41, v45, v12
  35a0: v_fmac_f32_e32 v46, v73, v13
  35a4: v_add_f32_e32 v86, v38, v93
  35a8: v_mul_legacy_f32_e32 v38, v43, v12
  35ac: v_mul_legacy_f32_e32 v43, v47, v12
  35b0: v_fmac_f32_e32 v41, v69, v13
  35b4: v_fmac_f32_e32 v42, v24, v14
  35b8: v_mul_legacy_f32_e32 v24, v56, v12
  35bc: v_fmac_f32_e32 v46, v30, v14
  35c0: v_mul_legacy_f32_e32 v30, v64, v12
  35c4: v_fmac_f32_e32 v65, v17, v52
  35c8: v_mul_legacy_f32_e32 v45, v48, v12
  35cc: v_fmac_f32_e32 v44, v68, v13
  35d0: v_fmac_f32_e32 v38, v67, v13
  35d4: v_fmac_f32_e32 v35, v66, v13
  35d8: v_fmac_f32_e32 v43, v71, v13
  35dc: v_mul_legacy_f32_e32 v48, v60, v12
  35e0: v_fmac_f32_e32 v30, v83, v13
  35e4: v_fmac_f32_e32 v84, v23, v51
  35e8: v_fmac_f32_e32 v24, v80, v13
  35ec: v_fmac_f32_e32 v41, v23, v14
  35f0: v_mul_legacy_f32_e32 v23, v54, v12
  35f4: v_mul_legacy_f32_e32 v47, v50, v12
  35f8: v_fmac_f32_e32 v48, v82, v13
  35fc: v_add_f32_e32 v50, v80, v56
  3600: v_fmac_f32_e32 v44, v18, v14
  3604: v_mul_legacy_f32_e32 v18, v61, v12
  3608: v_fmac_f32_e32 v38, v17, v14
  360c: v_mul_legacy_f32_e32 v17, v63, v12
  3610: v_fmac_f32_e32 v43, v29, v14
  3614: v_mul_legacy_f32_e32 v29, v55, v12
  3618: v_fmac_f32_e32 v24, v84, v14
  361c: v_fmac_f32_e32 v65, v16, v51
  3620: v_fmac_f32_e32 v23, v77, v13
  3624: v_fmac_f32_e32 v35, v16, v14
  3628: v_mul_legacy_f32_e32 v16, v62, v12
  362c: v_mul_legacy_f32_e32 v12, v59, v12
  3630: v_fmac_f32_e32 v30, v89, v14
  3634: v_add_f32_e32 v52, v77, v54
  3638: v_fmac_f32_e32 v53, v10, v51
  363c: v_fmac_f32_e32 v29, v79, v13
  3640: v_fmac_f32_e32 v12, v81, v13
  3644: v_fmac_f32_e32 v23, v65, v14
  3648: v_mul_legacy_f32_e32 v49, v24, v24
  364c: v_fmac_f32_e32 v48, v88, v14
  3650: v_mul_legacy_f32_e32 v51, v30, v30
  3654: v_add_f32_e32 v50, v50, v84
  3658: v_add_f32_e32 v54, v79, v55
  365c: v_fmac_f32_e32 v29, v53, v14
  3660: v_fmac_f32_e32 v49, v23, v23
  3664: v_fmac_f32_e32 v12, v58, v14
  3668: v_fmac_f32_e32 v51, v48, v48
  366c: v_add_f32_e32 v52, v52, v65
  3670: v_mul_legacy_f32_e32 v55, v50, v50
  3674: v_fmac_f32_e32 v49, v29, v29
  3678: v_add_f32_e32 v53, v54, v53
  367c: v_fmac_f32_e32 v51, v12, v12
  3680: v_fmac_f32_e32 v47, v74, v13
  3684: v_fmac_f32_e32 v55, v52, v52
  3688: v_rsq_f32_e32 v49, v49
  368c: v_fmac_f32_e32 v45, v72, v13
  3690: v_fmac_f32_e32 v16, v78, v13
  3694: v_fmac_f32_e32 v17, v75, v13
  3698: v_fmac_f32_e32 v18, v76, v13
  369c: v_rsq_f32_e32 v13, v51
  36a0: v_fmac_f32_e32 v55, v53, v53
  36a4: v_fmac_f32_e32 v45, v10, v14
  36a8: v_fmac_f32_e32 v16, v15, v14
  36ac: v_mul_legacy_f32_e32 v15, 0x3ba3d70a, v50            ; 0x3ba3d70a=0.005f
  36b4: v_fmac_f32_e32 v47, v87, v14
  36b8: v_rsq_f32_e32 v10, v55
  36bc: v_fmac_f32_e32 v17, v85, v14
  36c0: v_fmac_f32_e32 v18, v86, v14
  36c4: v_mul_legacy_f32_e32 v14, 0x3ba3d70a, v52            ; 0x3ba3d70a=0.005f
  36cc: v_mul_legacy_f32_e32 v23, v49, v23
  36d0: v_mul_legacy_f32_e32 v24, v49, v24
  36d4: v_mul_legacy_f32_e32 v29, v49, v29
  36d8: v_mul_legacy_f32_e32 v49, v13, v48
  36dc: v_mul_legacy_f32_e32 v48, 0x3ba3d70a, v53            ; 0x3ba3d70a=0.005f
  36e4: v_mul_legacy_f32_e32 v51, v13, v30
  36e8: v_mul_legacy_f32_e32 v50, v13, v12
  36ec: v_mul_legacy_f32_e32 v52, v14, v10
  36f0: v_mul_legacy_f32_e32 v53, v15, v10
  36f4: v_mul_legacy_f32_e32 v30, v48, v10
L_36f8:
  36f8: s_mov_b64 exec, s[52:53]
  36fc: v_and_b32_e32 v10, 0x3ff, v11
  3704: v_bfe_u32 v13, v11, 10, 10
  370c: v_bfe_u32 v14, v11, 20, 10
  3714: v_add_f32_e32 v12, v30, v18
  3718: v_fma_f32 v30, v29, 0.5, 0.5 clamp
  3720: v_cvt_f32_u32_e32 v15, v10
  3724: v_cvt_f32_u32_e32 v13, v13
  3728: v_cvt_f32_u32_e32 v14, v14
  372c: v_add_f32_e32 v10, v52, v16
  3730: v_add_f32_e32 v11, v53, v17
  3734: v_fma_f32 v15, 0x3b002008, v15, -1.0                 ; 0x3b002008=0.001955034f
  3740: v_fma_f32 v13, 0x3b002008, v13, -1.0                 ; 0x3b002008=0.001955034f
  374c: v_fma_f32 v14, 0x3b002008, v14, -1.0                 ; 0x3b002008=0.001955034f
  3758: v_fma_f32 v16, v23, 0.5, 0.5 clamp
  3760: v_fma_f32 v17, v24, 0.5, 0.5 clamp
  3768: v_mul_legacy_f32_e32 v18, v47, v15
  376c: v_mul_legacy_f32_e32 v44, v44, v15
  3770: v_mul_legacy_f32_e32 v15, v43, v15
  3774: v_fma_f32 v43, v49, 0.5, 0.5 clamp
  377c: v_max_f32_e64 v27, v27, v27 clamp
  3784: v_fmac_f32_e32 v18, v46, v13
  3788: v_fmac_f32_e32 v44, v38, v13
  378c: v_fmac_f32_e32 v15, v42, v13
  3790: v_fma_f32 v46, v51, 0.5, 0.5 clamp
  3798: v_fma_f32 v13, v50, 0.5, 0.5 clamp
  37a0: v_fmac_f32_e32 v18, v45, v14
  37a4: v_fmac_f32_e32 v44, v35, v14
  37a8: v_fmac_f32_e32 v15, v41, v14
  37ac: v_mul_legacy_f32_e32 v30, 0x447fc000, v30            ; 0x447fc000=1023f
  37b4: v_mul_legacy_f32_e32 v38, 0x447fc000, v46            ; 0x447fc000=1023f
  37bc: v_mul_legacy_f32_e32 v14, v18, v23
  37c0: v_max_f32_e64 v28, v28, v28 clamp
  37c8: v_mul_legacy_f32_e32 v35, v15, v29
  37cc: v_mul_legacy_f32_e32 v13, 0x447fc000, v13            ; 0x447fc000=1023f
  37d4: v_lshlrev_b32_e32 v20, 8, v20
  37d8: v_fma_f32 v29, v44, v29, -v14
  37e0: v_mul_legacy_f32_e32 v14, 0x447fc000, v16            ; 0x447fc000=1023f
  37e8: v_mul_legacy_f32_e32 v16, 0x447fc000, v17            ; 0x447fc000=1023f
  37f0: v_mul_legacy_f32_e32 v17, v44, v24
  37f4: v_fma_f32 v18, v18, v24, -v35
  37fc: v_mul_legacy_f32_e32 v24, v29, v29
  3800: v_mul_legacy_f32_e32 v35, 0x447fc000, v43            ; 0x447fc000=1023f
  3808: v_cvt_u32_f32_e32 v16, v16
  380c: v_fma_f32 v15, v15, v23, -v17
  3814: v_mul_legacy_f32_e32 v17, 0x437f0000, v27            ; 0x437f0000=255f
  381c: v_fmac_f32_e32 v24, v18, v18
  3820: v_cvt_u32_f32_e32 v23, v30
  3824: v_cvt_u32_f32_e32 v27, v35
  3828: v_cvt_u32_f32_e32 v30, v38
  382c: v_cvt_u32_f32_e32 v14, v14
  3830: v_fmac_f32_e32 v24, v15, v15
  3834: v_cvt_u32_f32_e32 v13, v13
  3838: v_lshlrev_b32_e32 v16, 10, v16
  383c: v_lshl_add_u32 v27, v30, 10, v27
  3844: v_lshlrev_b32_e32 v23, 20, v23
  3848: v_rsq_f32_e32 v35, v24
  384c: v_max_f32_e64 v30, v26, v26 clamp
  3854: v_mul_legacy_f32_e32 v28, 0x437f0000, v28            ; 0x437f0000=255f
  385c: v_cvt_pk_u8_f32 v17, v17, 0, 0
  3864: v_lshlrev_b32_e32 v24, 20, v13
  3868: v_add3_u32 v13, v16, v14, v23
  3870: v_lshlrev_b32_e32 v21, 16, v21
  3874: v_mul_legacy_f32_e32 v16, 0x437f0000, v30            ; 0x437f0000=255f
  387c: v_cvt_pk_u8_f32 v17, v28, 1, v17
  3884: v_lshlrev_b32_e32 v28, 24, v34
  3888: v_mul_legacy_f32_e32 v26, v35, v15
  388c: v_max_f32_e64 v15, v25, v25 clamp
  3894: v_mul_legacy_f32_e32 v23, v18, v35
  3898: v_perm_b32 v18, v20, v19, s64
  38a0: v_and_b32_e32 v19, 0xff0000, v21
  38a8: v_lshlrev_b32_e32 v20, 24, v22
  38ac: v_cvt_pk_u8_f32 v21, v16, 2, v17
  38b4: v_mul_legacy_f32_e32 v15, 0x437f0000, v15            ; 0x437f0000=255f
  38bc: v_max_f32_e64 v25, v39, v39 clamp
  38c4: v_mul_legacy_f32_e32 v38, v29, v35
  38c8: v_or3_b32 v17, v18, v19, v20
  38d0: v_lshlrev_b32_e32 v22, 8, v32
  38d4: v_cvt_pk_u8_f32 v35, v15, 3, v21
  38dc: v_mul_legacy_f32_e32 v20, 0x437f0000, v25            ; 0x437f0000=255f
  38e4: v_max_f32_e64 v15, v40, v40 clamp
  38ec: v_lshlrev_b32_e32 v21, 16, v33
  38f0: v_lshlrev_b32_e32 v25, 1, v4
  38f4: v_perm_b32 v19, v22, v31, s64
  38fc: v_max_f32_e64 v22, v37, v37 clamp
  3904: v_mul_legacy_f32_e32 v15, 0x437f0000, v15            ; 0x437f0000=255f
  390c: v_cvt_pk_u8_f32 v20, v20, 0, 0
  3914: v_and_b32_e32 v14, 0xff0000, v21
  391c: v_max_f32_e64 v21, v36, v36 clamp
  3924: v_lshl_add_u32 v25, v4, 2, v25
  392c: v_mul_legacy_f32_e32 v22, 0x437f0000, v22            ; 0x437f0000=255f
  3934: v_cvt_pk_u8_f32 v15, v15, 1, v20
  393c: v_mul_legacy_f32_e32 v33, 0.5, v8
  3940: v_mul_legacy_f32_e32 v29, 0x437f0000, v21            ; 0x437f0000=255f
  3948: v_add_nc_u32_e32 v30, s68, v25
  394c: v_add3_u32 v24, v27, v24, 2.0
  3954: v_cvt_pk_u8_f32 v15, v22, 2, v15
  395c: v_mul_legacy_f32_e32 v16, v5, v115
  3960: v_fmac_f32_e32 v10, v23, v33
  3964: v_add_nc_u32_e32 v22, 2, v30
  3968: v_fmac_f32_e32 v11, v38, v33
  396c: v_fmac_f32_e32 v12, v26, v33
  3970: v_cvt_pk_u8_f32 v27, v29, 3, v15
  3978: v_or3_b32 v19, v19, v14, v28
  3980: v_mov_b32_e32 v15, 0
  3984: v_lshl_or_b32 v9, v9, 16, s10
  398c: buffer_store_dwordx3 v[10:12], v22, s[12:15], 0 idxen
  3994: buffer_store_dword v13, v22, s[12:15], 0 idxen offset:12
  399c: buffer_store_dword v24, v22, s[12:15], 0 idxen offset:16
  39a4: buffer_store_dword v17, v22, s[12:15], 0 idxen offset:28
  39ac: buffer_store_dword v35, v22, s[12:15], 0 idxen offset:32
  39b4: buffer_store_dword v19, v22, s[12:15], 0 idxen offset:36
  39bc: buffer_store_dword v27, v22, s[12:15], 0 idxen offset:40
  39c4: buffer_store_dword v5, v22, s[12:15], 0 idxen offset:44
  39cc: buffer_store_dword v9, v22, s[12:15], 0 idxen offset:48
  39d4: buffer_store_dwordx2 v[15:16], v22, s[12:15], 0 idxen offset:20
  39dc: buffer_store_dword v116, v22, s[12:15], 0 idxen offset:52
  39e4: v_and_b32_e32 v22, 0x10000, v7
  39ec: v_add_nc_u32_e32 v18, 3, v30
  39f0: v_and_b32_sdwa v7, s65, v7 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  39f8: s_mov_b64 s[2:3], exec
  39fc: v_mov_b32_e32 v25, v116
  3a00: v_cmp_eq_u32_e64 s[0:1], 0, v22
  3a08: buffer_store_dwordx3 v[10:12], v18, s[12:15], 0 idxen
  3a10: buffer_store_dword v13, v18, s[12:15], 0 idxen offset:12
  3a18: buffer_store_dword v24, v18, s[12:15], 0 idxen offset:16
  3a20: buffer_store_dword v17, v18, s[12:15], 0 idxen offset:28
  3a28: buffer_store_dword v35, v18, s[12:15], 0 idxen offset:32
  3a30: buffer_store_dword v19, v18, s[12:15], 0 idxen offset:36
  3a38: buffer_store_dword v27, v18, s[12:15], 0 idxen offset:40
  3a40: buffer_store_dword v9, v18, s[12:15], 0 idxen offset:48
  3a48: buffer_store_dwordx2 v[15:16], v18, s[12:15], 0 idxen offset:20
  3a50: buffer_store_dword v5, v18, s[12:15], 0 idxen offset:44
  3a58: buffer_store_dword v116, v18, s[12:15], 0 idxen offset:52
  3a60: v_cmpx_eq_u32_e32 1, v7
  3a64: s_cbranch_execz 26                                   ; -> L_3ad0
  3a68: s_nop 0
  3a6c: s_nop 0
  3a70: s_nop 0
  3a74: buffer_store_dwordx3 v[10:12], v30, s[12:15], 0 idxen
  3a7c: buffer_store_dword v13, v30, s[12:15], 0 idxen offset:12
  3a84: buffer_store_dword v24, v30, s[12:15], 0 idxen offset:16
  3a8c: buffer_store_dword v17, v30, s[12:15], 0 idxen offset:28
  3a94: buffer_store_dword v35, v30, s[12:15], 0 idxen offset:32
  3a9c: buffer_store_dword v19, v30, s[12:15], 0 idxen offset:36
  3aa4: buffer_store_dword v27, v30, s[12:15], 0 idxen offset:40
  3aac: buffer_store_dword v5, v30, s[12:15], 0 idxen offset:44
  3ab4: buffer_store_dword v9, v30, s[12:15], 0 idxen offset:48
  3abc: buffer_store_dwordx2 v[15:16], v30, s[12:15], 0 idxen offset:20
  3ac4: v_mov_b32_e32 v7, v116
  3ac8: buffer_store_dword v116, v30, s[12:15], 0 idxen offset:52
L_3ad0:
  3ad0: s_mov_b64 exec, s[2:3]
  3ad4: v_cmp_eq_u32_e32 vcc, 0, v6
  3ad8: s_and_saveexec_b64 s[2:3], vcc
  3adc: s_cbranch_execz 24                                   ; -> L_3b40
  3ae0: v_add_nc_u32_e32 v18, 6, v30
  3ae4: v_mov_b32_e32 v7, v116
  3ae8: buffer_store_dword v116, v18, s[12:15], 0 idxen offset:52
  3af0: buffer_store_dword v9, v18, s[12:15], 0 idxen offset:48
  3af8: buffer_store_dword v5, v18, s[12:15], 0 idxen offset:44
  3b00: buffer_store_dword v27, v18, s[12:15], 0 idxen offset:40
  3b08: buffer_store_dword v19, v18, s[12:15], 0 idxen offset:36
  3b10: buffer_store_dword v35, v18, s[12:15], 0 idxen offset:32
  3b18: buffer_store_dword v17, v18, s[12:15], 0 idxen offset:28
  3b20: buffer_store_dwordx2 v[15:16], v18, s[12:15], 0 idxen offset:20
  3b28: buffer_store_dword v24, v18, s[12:15], 0 idxen offset:16
  3b30: buffer_store_dword v13, v18, s[12:15], 0 idxen offset:12
  3b38: buffer_store_dwordx3 v[10:12], v18, s[12:15], 0 idxen
L_3b40:
  3b40: s_mov_b64 exec, s[2:3]
  3b44: v_add_nc_u32_e32 v6, 5, v30
  3b48: v_fmac_f32_e64 v10, -v23, v8
  3b50: v_fmac_f32_e64 v11, -v38, v8
  3b58: v_fmac_f32_e64 v12, -v26, v8
  3b60: v_mov_b32_e32 v15, 1.0
  3b64: s_xor_b64 s[0:1], s[0:1], -1
  3b68: buffer_store_dword v17, v6, s[12:15], 0 idxen offset:28
  3b70: buffer_store_dword v35, v6, s[12:15], 0 idxen offset:32
  3b78: buffer_store_dwordx3 v[10:12], v6, s[12:15], 0 idxen
  3b80: buffer_store_dword v13, v6, s[12:15], 0 idxen offset:12
  3b88: buffer_store_dword v24, v6, s[12:15], 0 idxen offset:16
  3b90: buffer_store_dword v19, v6, s[12:15], 0 idxen offset:36
  3b98: buffer_store_dword v27, v6, s[12:15], 0 idxen offset:40
  3ba0: buffer_store_dword v9, v6, s[12:15], 0 idxen offset:48
  3ba8: buffer_store_dwordx2 v[15:16], v6, s[12:15], 0 idxen offset:20
  3bb0: v_mov_b32_e32 v7, v116
  3bb4: buffer_store_dword v5, v6, s[12:15], 0 idxen offset:44
  3bbc: buffer_store_dword v116, v6, s[12:15], 0 idxen offset:52
  3bc4: s_and_saveexec_b64 s[0:1], s[0:1]
  3bc8: s_cbranch_execz 49                                   ; -> L_3c90
  3bcc: s_nop 0
  3bd0: v_add_nc_u32_e32 v14, 1, v30
  3bd4: v_add_nc_u32_e32 v6, 4, v30
  3bd8: v_mov_b32_e32 v23, v116
  3bdc: v_mov_b32_e32 v7, v116
  3be0: buffer_store_dwordx3 v[10:12], v14, s[12:15], 0 idxen
  3be8: buffer_store_dword v13, v14, s[12:15], 0 idxen offset:12
  3bf0: buffer_store_dword v24, v14, s[12:15], 0 idxen offset:16
  3bf8: buffer_store_dword v17, v14, s[12:15], 0 idxen offset:28
  3c00: buffer_store_dword v35, v14, s[12:15], 0 idxen offset:32
  3c08: buffer_store_dword v19, v14, s[12:15], 0 idxen offset:36
  3c10: buffer_store_dword v27, v14, s[12:15], 0 idxen offset:40
  3c18: buffer_store_dword v9, v14, s[12:15], 0 idxen offset:48
  3c20: buffer_store_dwordx2 v[15:16], v14, s[12:15], 0 idxen offset:20
  3c28: buffer_store_dword v5, v14, s[12:15], 0 idxen offset:44
  3c30: buffer_store_dword v116, v14, s[12:15], 0 idxen offset:52
  3c38: buffer_store_dwordx3 v[10:12], v6, s[12:15], 0 idxen
  3c40: buffer_store_dword v13, v6, s[12:15], 0 idxen offset:12
  3c48: buffer_store_dword v24, v6, s[12:15], 0 idxen offset:16
  3c50: buffer_store_dword v17, v6, s[12:15], 0 idxen offset:28
  3c58: buffer_store_dword v35, v6, s[12:15], 0 idxen offset:32
  3c60: buffer_store_dword v19, v6, s[12:15], 0 idxen offset:36
  3c68: buffer_store_dword v27, v6, s[12:15], 0 idxen offset:40
  3c70: buffer_store_dword v9, v6, s[12:15], 0 idxen offset:48
  3c78: buffer_store_dwordx2 v[15:16], v6, s[12:15], 0 idxen offset:20
  3c80: buffer_store_dword v5, v6, s[12:15], 0 idxen offset:44
  3c88: buffer_store_dword v116, v6, s[12:15], 0 idxen offset:52
L_3c90:
  3c90: s_mov_b64 exec, s[0:1]
  3c94: s_and_saveexec_b64 s[0:1], vcc
  3c98: s_cbranch_execz 49                                   ; -> L_3d60
  3c9c: s_nop 0
  3ca0: v_add_nc_u32_e32 v14, 7, v30
  3ca4: v_add_nc_u32_e32 v6, 10, v30
  3ca8: v_mov_b32_e32 v23, v116
  3cac: v_mov_b32_e32 v7, v116
  3cb0: buffer_store_dwordx3 v[10:12], v14, s[12:15], 0 idxen
  3cb8: buffer_store_dword v13, v14, s[12:15], 0 idxen offset:12
  3cc0: buffer_store_dword v24, v14, s[12:15], 0 idxen offset:16
  3cc8: buffer_store_dword v17, v14, s[12:15], 0 idxen offset:28
  3cd0: buffer_store_dword v35, v14, s[12:15], 0 idxen offset:32
  3cd8: buffer_store_dword v19, v14, s[12:15], 0 idxen offset:36
  3ce0: buffer_store_dword v27, v14, s[12:15], 0 idxen offset:40
  3ce8: buffer_store_dword v9, v14, s[12:15], 0 idxen offset:48
  3cf0: buffer_store_dwordx2 v[15:16], v14, s[12:15], 0 idxen offset:20
  3cf8: buffer_store_dword v5, v14, s[12:15], 0 idxen offset:44
  3d00: buffer_store_dword v116, v14, s[12:15], 0 idxen offset:52
  3d08: buffer_store_dwordx3 v[10:12], v6, s[12:15], 0 idxen
  3d10: buffer_store_dword v13, v6, s[12:15], 0 idxen offset:12
  3d18: buffer_store_dword v24, v6, s[12:15], 0 idxen offset:16
  3d20: buffer_store_dword v17, v6, s[12:15], 0 idxen offset:28
  3d28: buffer_store_dword v35, v6, s[12:15], 0 idxen offset:32
  3d30: buffer_store_dword v19, v6, s[12:15], 0 idxen offset:36
  3d38: buffer_store_dword v27, v6, s[12:15], 0 idxen offset:40
  3d40: buffer_store_dword v9, v6, s[12:15], 0 idxen offset:48
  3d48: buffer_store_dwordx2 v[15:16], v6, s[12:15], 0 idxen offset:20
  3d50: buffer_store_dword v5, v6, s[12:15], 0 idxen offset:44
  3d58: buffer_store_dword v116, v6, s[12:15], 0 idxen offset:52
L_3d60:
  3d60: s_mov_b64 exec, s[0:1]
  3d64: v_add_nc_u32_e32 v4, 0x200, v4
  3d6c: s_mov_b64 s[0:1], exec
  3d70: v_cmpx_ge_u32_e32 v4, v117
  3d74: s_nop 0
  3d78: s_andn2_b64 s[50:51], s[50:51], exec
  3d7c: s_cbranch_scc1 -3484                                 ; -> L_0710
L_3d80:
  3d80: s_mov_b64 exec, s[46:47]
  3d84: v_mov_b32_e32 v3, v117
  3d88: s_add_i32 s67, s67, 1
  3d8c: s_mov_b64 s[0:1], exec
  3d90: v_lshlrev_b32_e32 v3, 1, v3
  3d94: v_lshl_add_u32 v3, v117, 2, v3
  3d9c: v_add_nc_u32_e32 v3, s68, v3
  3da0: v_cmpx_ge_u32_e32 s67, v118
  3da4: s_nop 0
  3da8: s_andn2_b64 s[44:45], s[44:45], exec
  3dac: s_cbranch_scc1 -3536                                 ; -> L_0670
L_3db0:
  3db0: s_endpgm
