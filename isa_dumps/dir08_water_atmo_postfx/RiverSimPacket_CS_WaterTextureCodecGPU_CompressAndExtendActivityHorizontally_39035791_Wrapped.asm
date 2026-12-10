; ============================================================================
; SHADER: RiverSimPacket:CS_WaterTextureCodecGPU_CompressAndExtendActivityHorizontally_39035791_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x518 (944B, header) | INSNS: 167 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 71 stride=4 dw=8
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 12 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=  6 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=71 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=6 tbl_off=0x010
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v14, s6, 5, v1
  0014: s_load_dwordx4 s[24:27], s[4:5], 64
  001c: s_load_dwordx8 s[8:15], s[4:5], 32
  0024: s_load_dwordx8 s[16:23], s[4:5], null
  002c: v_mov_b32_e32 v1, 0
  0030: s_mov_b32 s46, 0
  0034: s_lshl_b32 s50, s2, 5
  0038: s_waitcnt lgkmcnt(0)
  003c: s_buffer_load_dword s0, s[24:27], 72
  0044: s_nop 0
L_0048:
  0048: s_add_i32 s4, s46, s50
  004c: s_add_i32 s33, s46, 2
  0050: v_mov_b32_e32 v13, s4
  0054: s_add_i32 s4, s46, 1
  0058: s_add_i32 s32, s46, 3
  005c: s_add_i32 s5, s4, s50
  0060: s_add_i32 s28, s46, 4
  0064: image_load v2, v[13:14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  006c: v_mov_b32_e32 v13, s5
  0070: s_add_i32 s5, s33, s50
  0074: s_add_i32 s25, s46, 7
  0078: s_add_i32 s31, s46, 9
  007c: s_add_i32 s29, s46, 8
  0080: image_load v3, v[13:14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0088: v_mov_b32_e32 v13, s5
  008c: s_add_i32 s5, s32, s50
  0090: s_add_i32 s34, s31, s50
  0094: s_add_i32 s26, s46, 11
  0098: s_add_i32 s30, s46, 10
  009c: image_load v4, v[13:14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00a4: v_mov_b32_e32 v13, s5
  00a8: s_add_i32 s5, s28, s50
  00ac: s_add_i32 s36, s26, s50
  00b0: s_add_i32 s35, s30, s50
  00b4: v_mov_b32_e32 v23, s36
  00b8: image_load v5, v[13:14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00c0: v_mov_b32_e32 v13, s5
  00c4: s_add_i32 s5, s46, 5
  00c8: s_add_i32 s27, s46, 12
  00cc: s_add_i32 s6, s5, s50
  00d0: s_add_i32 s37, s27, s50
  00d4: image_load v6, v[13:14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00dc: v_mov_b32_e32 v13, s6
  00e0: s_add_i32 s6, s46, 6
  00e4: v_mov_b32_e32 v19, s37
  00e8: s_add_i32 s7, s6, s50
  00ec: s_add_i32 s24, s46, 14
  00f0: image_load v7, v[13:14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00f8: v_mov_b32_e32 v13, s7
  00fc: s_add_i32 s7, s25, s50
  0100: s_add_i32 s39, s24, s50
  0104: v_mov_b32_e32 v8, s7
  0108: s_add_i32 s7, s46, 13
  010c: v_mov_b32_e32 v12, s39
  0110: s_add_i32 s38, s7, s50
  0114: image_load v8, [v8,v14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0120: s_waitcnt vmcnt(6)
  0124: v_cmp_lt_f32_e32 vcc, 0, v2
  0128: v_cndmask_b32_e64 v2, 0, 1, vcc
  0130: s_waitcnt vmcnt(5)
  0134: v_cmp_lt_f32_e32 vcc, 0, v3
  0138: image_load v3, v[13:14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0140: v_lshl_or_b32 v11, v2, s46, v1
  0148: v_cndmask_b32_e64 v9, 0, 1, vcc
  0150: s_waitcnt vmcnt(5)
  0154: v_cmp_lt_f32_e32 vcc, 0, v4
  0158: v_lshl_or_b32 v1, v9, s4, v11
  0160: v_cndmask_b32_e64 v2, 0, 1, vcc
  0168: s_waitcnt vmcnt(4)
  016c: v_cmp_lt_f32_e32 vcc, 0, v5
  0170: v_mov_b32_e32 v9, s38
  0174: s_add_i32 s4, s46, 15
  0178: s_add_i32 s46, s46, 16
  017c: v_lshl_or_b32 v1, v2, s33, v1
  0184: v_cndmask_b32_e64 v4, 0, 1, vcc
  018c: s_waitcnt vmcnt(3)
  0190: v_cmp_lt_f32_e32 vcc, 0, v6
  0194: s_add_i32 s33, s29, s50
  0198: s_add_i32 s40, s4, s50
  019c: v_mov_b32_e32 v5, s33
  01a0: v_lshl_or_b32 v1, v4, s32, v1
  01a8: v_cndmask_b32_e64 v2, 0, 1, vcc
  01b0: s_waitcnt vmcnt(2)
  01b4: v_cmp_lt_f32_e32 vcc, 0, v7
  01b8: v_mov_b32_e32 v4, s34
  01bc: v_mov_b32_e32 v7, s35
  01c0: v_mov_b32_e32 v11, s40
  01c4: v_lshl_or_b32 v15, v2, s28, v1
  01cc: v_cndmask_b32_e64 v13, 0, 1, vcc
  01d4: s_cmp_eq_u32 s46, 32
  01d8: v_lshl_or_b32 v1, v13, s5, v15
  01e0: s_waitcnt vmcnt(0)
  01e4: v_cmp_lt_f32_e32 vcc, 0, v3
  01e8: image_load v2, [v4,v14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  01f4: image_load v3, [v5,v14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0200: image_load v4, [v23,v14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  020c: image_load v5, [v7,v14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0218: image_load v6, [v9,v14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0224: image_load v7, [v19,v14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0230: image_load v9, [v11,v14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  023c: image_load v10, [v12,v14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0248: v_cndmask_b32_e64 v11, 0, 1, vcc
  0250: v_cmp_lt_f32_e32 vcc, 0, v8
  0254: v_lshl_or_b32 v1, v11, s6, v1
  025c: v_cndmask_b32_e64 v8, 0, 1, vcc
  0264: v_lshl_or_b32 v1, v8, s25, v1
  026c: s_waitcnt vmcnt(6)
  0270: v_cmp_lt_f32_e32 vcc, 0, v3
  0274: v_cndmask_b32_e64 v3, 0, 1, vcc
  027c: v_cmp_lt_f32_e32 vcc, 0, v2
  0280: v_lshl_or_b32 v1, v3, s29, v1
  0288: v_cndmask_b32_e64 v2, 0, 1, vcc
  0290: s_waitcnt vmcnt(4)
  0294: v_cmp_lt_f32_e32 vcc, 0, v5
  0298: v_lshl_or_b32 v1, v2, s31, v1
  02a0: v_cndmask_b32_e64 v3, 0, 1, vcc
  02a8: v_cmp_lt_f32_e32 vcc, 0, v4
  02ac: v_lshl_or_b32 v1, v3, s30, v1
  02b4: v_cndmask_b32_e64 v2, 0, 1, vcc
  02bc: s_waitcnt vmcnt(2)
  02c0: v_cmp_lt_f32_e32 vcc, 0, v7
  02c4: v_lshl_or_b32 v1, v2, s26, v1
  02cc: v_cndmask_b32_e64 v3, 0, 1, vcc
  02d4: v_cmp_lt_f32_e32 vcc, 0, v6
  02d8: v_lshl_or_b32 v1, v3, s27, v1
  02e0: v_cndmask_b32_e64 v2, 0, 1, vcc
  02e8: s_waitcnt vmcnt(0)
  02ec: v_cmp_lt_f32_e32 vcc, 0, v10
  02f0: v_lshl_or_b32 v1, v2, s7, v1
  02f8: v_cndmask_b32_e64 v3, 0, 1, vcc
  0300: v_cmp_lt_f32_e32 vcc, 0, v9
  0304: v_lshl_or_b32 v1, v3, s24, v1
  030c: v_cndmask_b32_e64 v2, 0, 1, vcc
  0314: v_lshl_or_b32 v1, v2, s4, v1
  031c: s_cbranch_scc0 -182                                  ; -> L_0048
  0320: v_lshlrev_b32_e32 v2, 1, v1
  0324: v_lshrrev_b32_e32 v3, 1, v1
  0328: s_cmp_eq_u32 s50, 0
  032c: v_or3_b32 v1, v2, v1, v3
  0334: s_cbranch_scc1 9                                     ; -> L_035c
  0338: s_add_i32 s3, s50, -1
  033c: v_mov_b32_e32 v13, s3
  0340: image_load v2, v[13:14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0348: s_waitcnt vmcnt(0)
  034c: v_cmp_lt_f32_e32 vcc, 0, v2
  0350: v_cndmask_b32_e64 v2, 0, 1, vcc
  0358: v_or_b32_e32 v1, v2, v1
L_035c:
  035c: s_waitcnt lgkmcnt(0)
  0360: s_lshr_b32 s3, s0, 3
  0364: s_add_i32 s0, s50, 32
  0368: s_cmp_eq_u32 s0, s3
  036c: s_cbranch_scc1 9                                     ; -> L_0394
  0370: v_mov_b32_e32 v13, s0
  0374: image_load v2, v[13:14], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  037c: s_waitcnt vmcnt(0)
  0380: v_cmp_lt_f32_e32 vcc, 0, v2
  0384: v_cndmask_b32_e64 v2, 0, 1, vcc
  038c: v_lshl_or_b32 v1, v2, 31, v1
L_0394:
  0394: v_mov_b32_e32 v2, v1
  0398: v_mov_b32_e32 v3, v1
  039c: v_mov_b32_e32 v4, v1
  03a0: v_mov_b32_e32 v13, s2
  03a4: image_store v[1:4], v[13:14], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  03ac: s_endpgm
