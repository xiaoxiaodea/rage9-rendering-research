; ============================================================================
; SHADER: lens_flares:CS_MergeQuads_152b6c40_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x540 (984B, header) | INSNS: 170 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (10 entries):
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 19 stride=48 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 30 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 16 stride=48 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 17 stride=48 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 21 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 29 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 28 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 20 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 18 stride=48 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 21 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=67 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=192 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=193 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=104 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=72 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=73 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=20 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=19 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=30 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=17 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=21 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=29 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=28 tbl_off=0x030
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s16, s5
  0008: s_mov_b32 s17, 0
  000c: s_load_dwordx4 s[0:3], s[16:17], 0x120
  0014: s_waitcnt lgkmcnt(0)
  0018: s_buffer_load_dwordx4 s[0:3], s[0:3], 52
  0020: s_waitcnt lgkmcnt(0)
  0024: s_cmp_le_u32 s0, s6
  0028: s_cselect_b64 s[4:5], exec, 0
  002c: s_cmp_le_u32 s1, s7
  0030: s_cselect_b64 s[8:9], exec, 0
  0034: s_or_b64 s[4:5], s[4:5], s[8:9]
  0038: s_and_b64 vcc, exec, s[4:5]
  003c: s_cbranch_vccnz 70                                   ; -> L_0158
  0040: s_load_dwordx4 s[8:11], s[16:17], 0x80
  0048: s_mul_i32 s0, s0, s7
  004c: v_lshl_add_u32 v19, v1, 3, v0
  0054: s_add_i32 s0, s0, s6
  0058: v_mov_b32_e32 v5, s0
  005c: s_waitcnt lgkmcnt(0)
  0060: buffer_load_dword v5, v5, s[8:11], 0 idxen
  0068: s_waitcnt vmcnt(0)
  006c: v_cmpx_gt_u32_e32 v5, v19
  0070: s_cbranch_execz 57                                   ; -> L_0158
  0074: s_load_dwordx4 s[8:11], s[16:17], 0xe0
  007c: v_lshl_add_u32 v0, s0, 6, v19
  0084: s_load_dwordx4 s[4:7], s[16:17], 64
  008c: v_lshlrev_b32_e32 v17, 3, v19
  0090: v_lshlrev_b32_e32 v1, 2, v19
  0094: s_waitcnt lgkmcnt(0)
  0098: buffer_load_dword v0, v0, s[8:11], 0 idxen
  00a0: s_waitcnt vmcnt(0)
  00a4: buffer_load_dwordx2 v[5:6], v0, s[4:7], 0 idxen
  00ac: buffer_load_dwordx2 v[7:8], v0, s[4:7], 0 idxen offset:8
  00b4: buffer_load_dwordx4 v[9:12], v0, s[4:7], 0 idxen offset:16
  00bc: buffer_load_dwordx4 v[13:16], v0, s[4:7], 0 idxen offset:32
  00c4: v_add_nc_u32_e32 v0, 0xb00, v17
  00cc: s_waitcnt vmcnt(3)
  00d0: ds_write2_b32 v0, v5, v6 offset1:1
  00d8: v_add_nc_u32_e32 v5, 0x900, v17
  00e0: v_lshlrev_b32_e32 v6, 1, v19
  00e4: s_waitcnt vmcnt(2)
  00e8: ds_write2_b32 v5, v7, v8 offset1:1
  00f0: v_add_lshl_u32 v8, v6, v6, 2
  00f8: v_add_nc_u32_e32 v7, 0x500, v8
  0100: v_add_nc_u32_e32 v6, 0x508, v8
  0108: s_waitcnt vmcnt(1)
  010c: ds_write2_b32 v6, v11, v12 offset1:1
  0114: ds_write2_b32 v7, v9, v10 offset1:1
  011c: s_waitcnt vmcnt(0)
  0120: ds_write2_b32 v8, v15, v16 offset0:66 offset1:67
  0128: ds_write2_b32 v8, v13, v14 offset0:64 offset1:65
  0130: v_mov_b32_e32 v6, 0
  0134: ds_write_b32 v1, v6
  013c: s_waitcnt lgkmcnt(0)
  0140: ds_read_b32 v1, v1
  0148: s_waitcnt lgkmcnt(0)
  014c: v_cmpx_eq_u32_e32 0, v1
  0150: s_cbranch_execz 1                                    ; -> L_0158
  0154: s_branch 2                                           ; -> L_0160
L_0158:
  0158: s_endpgm
  015c: s_nop 0
L_0160:
  0160: v_mbcnt_lo_u32_b32 v1, -1, 0
  0168: v_mov_b32_e32 v15, 0
  016c: s_mov_b64 s[0:1], exec
  0170: s_ff1_i32_b64 s3, exec
  0174: s_mov_b64 s[8:9], exec
  0178: v_mbcnt_hi_u32_b32 v1, -1, v1
  0180: v_cmpx_eq_i32_e32 s3, v1
  0184: s_cbranch_execz 8                                    ; -> L_01a8
  0188: s_load_dwordx4 s[4:7], s[16:17], 0xc0
  0190: s_bcnt1_i32_b64 s0, s[0:1]
  0194: v_mov_b32_e32 v1, 1
  0198: v_mov_b32_e32 v15, s0
  019c: s_waitcnt lgkmcnt(0)
  01a0: buffer_atomic_add v15, v1, s[4:7], 0 idxen glc
L_01a8:
  01a8: s_mov_b64 exec, s[8:9]
  01ac: ds_read2_b32 v[0:1], v0 offset1:1
  01b4: ds_read2_b32 v[5:6], v5 offset1:1
  01bc: ds_read2_b32 v[9:10], v7 offset0:2 offset1:3
  01c4: ds_read2_b32 v[13:14], v8 offset0:66 offset1:67
  01cc: ds_read2_b32 v[11:12], v8 offset0:64 offset1:65
  01d4: s_load_dwordx4 s[8:11], s[16:17], 96
  01dc: v_nop
  01e0: s_load_dwordx4 s[4:7], s[16:17], 0x100
  01e8: s_load_dwordx4 s[12:15], s[16:17], 0xa0
  01f0: ds_read2_b32 v[7:8], v7 offset1:1
  01f8: v_mbcnt_lo_u32_b32 v16, exec_lo, 0
  0200: s_waitcnt vmcnt(0)
  0204: v_readfirstlane_b32 s0, v15
  0208: v_mov_b32_e32 v15, 1
  020c: v_mov_b32_e32 v18, 1
  0210: v_mov_b32_e32 v17, 1
  0214: v_mbcnt_hi_u32_b32 v19, exec_hi, v16
  021c: v_mov_b32_e32 v16, 1
  0220: v_mov_b32_e32 v20, 1
  0224: v_mov_b32_e32 v21, s2
  0228: v_add_nc_u32_e32 v19, s0, v19
  022c: s_waitcnt lgkmcnt(0)
  0230: buffer_store_dwordx4 v[11:14], v19, s[8:11], 0 idxen offset:32
  0238: buffer_store_dwordx4 v[7:10], v19, s[8:11], 0 idxen offset:16
  0240: buffer_store_dwordx2 v[5:6], v19, s[8:11], 0 idxen offset:8
  0248: buffer_store_dwordx2 v[0:1], v19, s[8:11], 0 idxen
  0250: buffer_store_format_xyzw v[15:18], v20, s[12:15], 0 idxen
  0258: buffer_store_dwordx4 v[11:14], v19, s[4:7], 0 idxen offset:32
  0260: buffer_store_dwordx4 v[7:10], v19, s[4:7], 0 idxen offset:16
  0268: buffer_store_dwordx2 v[5:6], v19, s[4:7], 0 idxen offset:8
  0270: buffer_store_dwordx2 v[0:1], v19, s[4:7], 0 idxen
  0278: s_or_saveexec_b64 s[0:1], -1
  027c: v_cndmask_b32_e64 v2, 0, v21, s[0:1]
  0284: v_add_nc_u32_dpp v2, v2, v2 dpp8:[1,0,3,2,5,4,7,6]
  028c: v_add_nc_u32_dpp v2, v2, v2 dpp8:[2,2,0,0,6,6,4,4]
  0294: v_add_nc_u32_dpp v2, v2, v2 dpp8:[4,4,4,4,0,0,0,0]
  029c: v_add_nc_u32_dpp v2, v2, v2 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  02a4: v_permlanex16_b32 v3, v2, 0, 0
  02ac: v_add_nc_u32_e32 v2, v3, v2
  02b0: v_readlane_b32 s3, v2, 32
  02b8: v_add_nc_u32_e32 v2, s3, v2
  02bc: v_readlane_b32 s3, v2, 0
  02c4: s_mov_b64 exec, s[0:1]
  02c8: v_mbcnt_lo_u32_b32 v15, -1, 0
  02d0: s_ff1_i32_b64 s4, exec
  02d4: s_mov_b64 s[0:1], exec
  02d8: v_mbcnt_hi_u32_b32 v16, -1, v15
  02e0: v_mov_b32_e32 v15, 0
  02e4: v_cmpx_eq_i32_e32 s4, v16
  02e8: s_cbranch_execz 7                                    ; -> L_0308
  02ec: s_load_dwordx4 s[4:7], s[16:17], 32
  02f4: v_mov_b32_e32 v16, 1
  02f8: v_mov_b32_e32 v15, s3
  02fc: s_waitcnt lgkmcnt(0)
  0300: buffer_atomic_add v15, v16, s[4:7], 0 idxen glc
L_0308:
  0308: s_mov_b64 exec, s[0:1]
  030c: v_nop
  0310: s_load_dwordx4 s[4:7], s[16:17], null
  0318: s_waitcnt vmcnt(0)
  031c: v_readfirstlane_b32 s3, v15
  0320: v_mov_b32_e32 v15, s2
  0324: s_or_saveexec_b64 s[0:1], -1
  0328: v_cndmask_b32_e64 v2, 0, v15, s[0:1]
  0330: v_mov_b32_e32 v3, v2
  0334: v_add_nc_u32_dpp v3, v3, v3 row_shr:1 row_mask:0xf bank_mask:0xf bound_ctrl:1
  033c: v_add_nc_u32_dpp v3, v3, v3 row_shr:2 row_mask:0xf bank_mask:0xf
  0344: v_add_nc_u32_dpp v3, v3, v3 row_shr:4 row_mask:0xf bank_mask:0xf
  034c: v_add_nc_u32_dpp v3, v3, v3 row_shr:8 row_mask:0xf bank_mask:0xf
  0354: s_mov_b32 exec_lo, 0xffff0000
  035c: s_mov_b32 exec_hi, 0xffff0000
  0364: v_permlanex16_b32 v4, v3, -1, -1 op_sel:[1,0]
  036c: v_add_nc_u32_e32 v3, v4, v3
  0370: v_readlane_b32 s8, v3, 31
  0378: s_mov_b32 exec_lo, 0
  037c: s_mov_b32 exec_hi, -1
  0380: v_add_nc_u32_e32 v3, s8, v3
  0384: s_mov_b32 exec_lo, -1
  0388: s_mov_b32 exec_hi, -1
  038c: v_sub_nc_u32_e32 v3, v3, v2
  0390: s_mov_b64 exec, s[0:1]
  0394: v_mov_b32_e32 v15, v3
  0398: v_cvt_f32_u32_e32 v16, s2
  039c: v_add_nc_u32_e32 v15, s3, v15
  03a0: v_rcp_iflag_f32_e32 v16, v16
  03a4: v_cvt_f32_u32_e32 v15, v15
  03a8: v_mul_legacy_f32_e32 v15, v15, v16
  03ac: v_cvt_u32_f32_e32 v15, v15
  03b0: s_waitcnt lgkmcnt(0)
  03b4: buffer_store_dwordx2 v[0:1], v15, s[4:7], 0 idxen
  03bc: buffer_store_dwordx2 v[5:6], v15, s[4:7], 0 idxen offset:8
  03c4: buffer_store_dwordx4 v[7:10], v15, s[4:7], 0 idxen offset:16
  03cc: buffer_store_dwordx4 v[11:14], v15, s[4:7], 0 idxen offset:32
  03d4: s_endpgm
