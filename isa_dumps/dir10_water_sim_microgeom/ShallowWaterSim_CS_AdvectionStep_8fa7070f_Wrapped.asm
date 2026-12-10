; ============================================================================
; SHADER: ShallowWaterSim:CS_AdvectionStep_8fa7070f_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x50c (932B, header) | INSNS: 170 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg=109 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 92 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg= 81 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg= 12 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg=  9 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=109 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=92 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=81 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=9 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v5, v1, 4, v0
  0014: s_load_dwordx4 s[8:11], s[4:5], null
  001c: s_lshl_b32 s0, s2, 4
  0020: s_load_dwordx8 s[12:19], s[4:5], 32
  0028: s_load_dwordx4 s[28:31], s[4:5], 0x80
  0030: v_mul_hi_u32 v2, 0x38e38e39, v5                      ; 0x38e38e39=0.0001085069f
  003c: s_mov_b64 s[2:3], exec
  0040: v_lshrrev_b32_e32 v3, 2, v2
  0044: v_lshlrev_b32_e32 v2, 1, v3
  0048: s_waitcnt lgkmcnt(0)
  004c: s_buffer_load_dwordx2 s[0:1], s[8:11], s0
  0054: s_load_dwordx8 s[20:27], s[4:5], 64
  005c: v_lshl_add_u32 v2, v3, 4, v2
  0064: s_load_dwordx8 s[4:11], s[4:5], 96
  006c: v_sub_nc_u32_e32 v8, v5, v2
  0070: s_waitcnt lgkmcnt(0)
  0074: s_lshl_b32 s0, s0, 4
  0078: s_lshl_b32 s1, s1, 4
  007c: s_add_i32 s32, s0, -1
  0080: s_add_i32 s33, s1, -1
  0084: v_add_nc_u32_e32 v6, s32, v8
  0088: v_add_nc_u32_e32 v7, s33, v3
  008c: v_add_nc_u32_e32 v15, s1, v1
  0090: v_add_nc_u32_e32 v2, s0, v0
  0094: v_or_b32_e32 v9, v6, v7
  0098: v_cmpx_gt_i32_e32 0, v9
  009c: s_cbranch_execz 8                                    ; -> L_00c0
  00a0: s_buffer_load_dword s0, s[28:31], 52
  00a8: v_mov_b32_e32 v11, 0
  00ac: v_mov_b32_e32 v10, v11
  00b0: s_waitcnt lgkmcnt(0)
  00b4: v_mov_b32_e32 v9, s0
  00b8: v_sub_f32_e64 v12, 0, s0
L_00c0:
  00c0: s_andn2_b64 exec, s[2:3], exec
  00c4: s_cbranch_execz 20                                   ; -> L_0118
  00c8: image_load v[9:12], v[6:7], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00d0: s_buffer_load_dwordx2 s[0:1], s[28:31], 16
  00d8: s_waitcnt lgkmcnt(0)
  00dc: v_cmp_le_i32_e32 vcc, s0, v6
  00e0: v_cmp_le_i32_e64 s[0:1], s1, v7
  00e8: s_or_b64 s[0:1], vcc, s[0:1]
  00ec: s_and_saveexec_b64 s[0:1], s[0:1]
  00f0: s_cbranch_execz 9                                    ; -> L_0118
  00f4: s_buffer_load_dword s34, s[28:31], 52
  00fc: s_waitcnt vmcnt(0)
  0100: v_mov_b32_e32 v11, 0
  0104: v_mov_b32_e32 v10, v11
  0108: s_waitcnt lgkmcnt(0)
  010c: v_mov_b32_e32 v9, s34
  0110: v_sub_f32_e64 v12, 0, s34
L_0118:
  0118: s_mov_b64 exec, s[2:3]
  011c: v_add_nc_u32_e32 v6, 0x100, v5
  0124: v_lshlrev_b32_e32 v13, 1, v8
  0128: s_mov_b64 s[2:3], exec
  012c: v_mul_hi_u32 v5, 0x38e38e39, v6                      ; 0x38e38e39=0.0001085069f
  0138: v_lshl_add_u32 v8, v8, 4, v13
  0140: v_add_lshl_u32 v4, v3, v8, 4
  0148: v_lshrrev_b32_e32 v5, 2, v5
  014c: s_waitcnt vmcnt(0)
  0150: ds_write2_b32 v4, v9, v10 offset1:1
  0158: ds_write2_b32 v4, v11, v12 offset0:2 offset1:3
  0160: v_lshlrev_b32_e32 v7, 1, v5
  0164: v_add_nc_u32_e32 v14, s33, v5
  0168: v_lshl_add_u32 v7, v5, 4, v7
  0170: v_sub_nc_u32_e32 v7, v6, v7
  0174: v_add_nc_u32_e32 v13, s32, v7
  0178: v_or_b32_e32 v8, v14, v13
  017c: v_cmpx_gt_i32_e32 0, v8
  0180: s_cbranch_execz 8                                    ; -> L_01a4
  0184: s_buffer_load_dword s0, s[28:31], 52
  018c: v_mov_b32_e32 v10, 0
  0190: v_mov_b32_e32 v9, v10
  0194: s_waitcnt lgkmcnt(0)
  0198: v_mov_b32_e32 v8, s0
  019c: v_sub_f32_e64 v11, 0, s0
L_01a4:
  01a4: s_andn2_b64 exec, s[2:3], exec
  01a8: s_cbranch_execz 20                                   ; -> L_01fc
  01ac: image_load v[8:11], v[13:14], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  01b4: s_buffer_load_dwordx2 s[0:1], s[28:31], 16
  01bc: s_waitcnt lgkmcnt(0)
  01c0: v_cmp_le_i32_e32 vcc, s0, v13
  01c4: v_cmp_le_i32_e64 s[0:1], s1, v14
  01cc: s_or_b64 s[0:1], vcc, s[0:1]
  01d0: s_and_saveexec_b64 s[0:1], s[0:1]
  01d4: s_cbranch_execz 9                                    ; -> L_01fc
  01d8: s_buffer_load_dword s32, s[28:31], 52
  01e0: s_waitcnt vmcnt(0)
  01e4: v_mov_b32_e32 v10, 0
  01e8: v_mov_b32_e32 v9, v10
  01ec: s_waitcnt lgkmcnt(0)
  01f0: v_mov_b32_e32 v8, s32
  01f4: v_sub_f32_e64 v11, 0, s32
L_01fc:
  01fc: s_mov_b64 exec, s[2:3]
  0200: s_mov_b64 s[0:1], exec
  0204: v_cmpx_gt_u32_e32 0x144, v6
  020c: s_cbranch_execz 17                                   ; -> L_0254
  0210: s_buffer_load_dwordx2 s[2:3], s[28:31], 16
  0218: s_waitcnt lgkmcnt(0)
  021c: s_mul_i32 s32, s3, s2
  0220: s_mov_b64 s[2:3], exec
  0224: v_cmpx_gt_u32_e32 s32, v6
  0228: s_cbranch_execz 10                                   ; -> L_0254
  022c: v_lshlrev_b32_e32 v4, 1, v7
  0230: v_lshl_add_u32 v4, v7, 4, v4
  0238: v_add_lshl_u32 v4, v5, v4, 4
  0240: s_waitcnt vmcnt(0)
  0244: ds_write2_b32 v4, v10, v11 offset0:2 offset1:3
  024c: ds_write2_b32 v4, v8, v9 offset1:1
L_0254:
  0254: s_mov_b64 exec, s[0:1]
  0258: s_waitcnt vmcnt(0), lgkmcnt(0)
  025c: s_barrier
  0260: v_add_nc_u32_e32 v14, -1, v2
  0264: v_mov_b32_e32 v7, 0
  0268: v_add_nc_u32_e32 v3, -1, v15
  026c: s_buffer_load_dwordx2 s[0:1], s[28:31], 24
  0274: v_add_nc_u32_e32 v0, 1, v0
  0278: image_load v6, v[14:15], s[20:27] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  0280: image_load v[4:5], [v2,v15], s[20:27] dmask:0x6 dim:SQ_RSRC_IMG_2D unorm
  028c: image_load v7, v7, s[12:19] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  0294: image_load v8, v[2:3], s[20:27] dmask:0x4 dim:SQ_RSRC_IMG_2D unorm
  029c: v_add_nc_u32_e32 v1, 1, v1
  02a0: s_waitcnt lgkmcnt(0)
  02a4: v_rcp_f32_e32 v9, s0
  02a8: v_rcp_f32_e32 v10, s1
  02ac: s_waitcnt vmcnt(2)
  02b0: v_add_f32_e32 v4, v6, v4
  02b4: v_cvt_f32_u32_e32 v6, v0
  02b8: s_waitcnt vmcnt(0)
  02bc: v_add_f32_e32 v5, v8, v5
  02c0: v_mul_legacy_f32_e64 v4, v7, v4 div:2
  02c8: v_mul_legacy_f32_e64 v5, v7, v5 div:2
  02d0: v_fmac_f32_e64 v6, -v4, v9
  02d8: v_cvt_f32_u32_e32 v4, v1
  02dc: v_med3_f32 v12, v6, -1.0, 0x41800000                 ; 0x41800000=16f
  02e8: v_fmac_f32_e64 v4, -v5, v10
  02f0: v_lshlrev_b32_e32 v6, 1, v0
  02f4: v_cvt_i32_f32_e32 v5, v12
  02f8: v_med3_f32 v13, v4, -1.0, 0x41800000                 ; 0x41800000=16f
  0304: v_lshl_add_u32 v0, v0, 4, v6
  030c: v_fract_f32_e32 v3, v12
  0310: v_lshlrev_b32_e32 v4, 1, v5
  0314: v_cvt_i32_f32_e32 v6, v13
  0318: v_add_lshl_u32 v0, v1, v0, 4
  0320: v_lshl_add_u32 v4, v5, 4, v4
  0328: v_add_lshl_u32 v10, v6, v4, 4
  0330: ds_read2_b32 v[4:5], v0 offset1:1
  0338: ds_read2_b32 v[6:7], v0 offset0:2 offset1:3
  0340: ds_read2_b32 v[0:1], v10 offset0:5 offset1:6
  0348: ds_read2_b32 v[8:9], v10 offset0:73 offset1:74
  0350: ds_read2_b32 v[10:11], v10 offset0:77 offset1:78
  0358: s_waitcnt lgkmcnt(1)
  035c: v_sub_f32_e32 v9, v9, v6
  0360: v_sub_f32_e32 v8, v8, v5
  0364: v_fmac_f32_e32 v6, v9, v3
  0368: v_fmac_f32_e32 v5, v8, v3
  036c: s_waitcnt lgkmcnt(0)
  0370: v_sub_f32_e32 v8, v11, v1
  0374: v_sub_f32_e32 v9, v10, v0
  0378: v_fract_f32_e32 v11, v13
  037c: v_sub_f32_e32 v1, v1, v6
  0380: v_sub_f32_e32 v0, v0, v5
  0384: v_fmac_f32_e32 v1, v8, v3
  0388: v_fmac_f32_e32 v0, v9, v3
  038c: v_fmac_f32_e32 v6, v1, v11
  0390: v_fmac_f32_e32 v5, v0, v11
  0394: image_store v[4:7], [v2,v15], s[4:11] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  03a0: s_endpgm
