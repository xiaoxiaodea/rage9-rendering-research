; ============================================================================
; SHADER: compute_graph_ops:CS_BiasedDotOperation_e3cfc971_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x548 (992B, header) | INSNS: 170 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg=  9 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg=  8 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=  1 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg=  6 stride=4 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=9 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=8 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=1 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=6 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=0 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s5, 0
  0008: v_lshlrev_b32_e32 v1, 1, v0
  000c: s_load_dwordx4 s[0:3], s[4:5], 0x80
  0014: v_mov_b32_e32 v2, 0
  0018: s_mov_b32 s24, 0
  001c: ds_write_b16 v1, v2
  0024: s_waitcnt lgkmcnt(0)
  0028: s_buffer_load_dwordx4 s[8:11], s[0:3], 16
  0030: s_waitcnt lgkmcnt(0)
  0034: s_cmp_eq_u32 s10, 0
  0038: s_cbranch_scc1 0x92                                  ; -> L_0284
  003c: s_buffer_load_dwordx4 s[20:23], s[0:3], 4
  0044: s_load_dwordx4 s[12:15], s[4:5], null
  004c: s_load_dwordx4 s[16:19], s[4:5], 32
  0054: s_lshl_b32 s8, s8, 3
  0058: s_waitcnt lgkmcnt(0)
  005c: s_lshl_b32 s9, s22, 3
  0060: s_cmp_lg_u32 s11, 0
  0064: s_cselect_b64 s[6:7], exec, 0
  0068: v_sub_co_ci_u32_e64 v3, s[6:7], s20, 0, s[6:7]
  0070: v_lshlrev_b32_e32 v3, 3, v3
  0074: v_or_b32_e32 v3, s11, v3
L_0078:
  0078: v_lshl_add_u32 v6, s24, 7, v0
  0080: s_mov_b64 s[6:7], exec
  0084: v_lshlrev_b32_e32 v22, 2, v6
  0088: v_add_nc_u32_e32 v4, s9, v22
  008c: v_or_b32_e32 v10, 3, v22
  0090: v_lshrrev_b32_e32 v4, 2, v4
  0094: buffer_load_format_d16_xyzw v[8:9], v4, s[16:19], 0 idxen
  009c: v_add_nc_u32_e32 v4, s8, v22
  00a0: v_lshrrev_b32_e32 v4, 2, v4
  00a4: buffer_load_format_d16_xyzw v[4:5], v4, s[12:15], 0 idxen
  00ac: s_waitcnt vmcnt(1)
  00b0: v_lshrrev_b32_e32 v14, 16, v8
  00b4: v_lshrrev_b32_e32 v19, 16, v9
  00b8: v_cmpx_ge_u32_e32 v10, v3
  00bc: s_cbranch_execz 28                                   ; -> L_0130
  00c0: v_cmp_lt_u32_e32 vcc, v22, v3
  00c4: v_or_b32_e32 v10, 1, v22
  00c8: v_or_b32_e32 v18, 2, v22
  00cc: v_pack_b32_f16 v8, v8, v14
  00d4: v_pack_b32_f16 v9, v9, v19
  00dc: v_cndmask_b32_e64 v7, 0, 0x3c00, vcc
  00e8: v_cmp_lt_u32_e32 vcc, v10, v3
  00ec: v_cndmask_b32_e64 v10, 0, 0x3c00, vcc
  00f8: v_cmp_lt_u32_e32 vcc, v18, v3
  00fc: v_pack_b32_f16 v7, v7, v10
  0104: v_cndmask_b32_e64 v11, 0, 0x3c00, vcc
  0110: v_pk_mul_f16 v8, v8, v7
  0118: v_pack_b32_f16 v10, v11, 0
  0120: v_lshrrev_b32_e32 v14, 16, v8
  0124: v_pk_mul_f16 v9, v9, v10
  012c: v_lshrrev_b32_e32 v19, 16, v9
L_0130:
  0130: s_mov_b64 exec, s[6:7]
  0134: v_lshl_add_u32 v16, v6, 2, 0x100
  0140: v_pack_b32_f16 v12, v14, v19
  0148: s_waitcnt vmcnt(0)
  014c: v_pack_b32_f16 v19, v4, v5 op_sel:[1,1,0]
  0154: v_pack_b32_f16 v8, v8, v9
  015c: v_pack_b32_f16 v9, v4, v5
  0164: v_add_nc_u32_e32 v6, s9, v16
  0168: v_or_b32_e32 v5, 3, v16
  016c: v_pk_mul_f16 v19, v12, v19
  0174: s_mov_b64 s[6:7], exec
  0178: v_lshrrev_b32_e32 v6, 2, v6
  017c: v_pk_fma_f16 v4, v8, v9, v19
  0184: buffer_load_format_d16_xyzw v[10:11], v6, s[16:19], 0 idxen
  018c: v_add_nc_u32_e32 v6, s8, v16
  0190: v_add_f16_sdwa v4, v4, v4 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0198: v_lshrrev_b32_e32 v6, 2, v6
  019c: buffer_load_format_d16_xyzw v[6:7], v6, s[12:15], 0 idxen
  01a4: s_waitcnt vmcnt(1)
  01a8: v_lshrrev_b32_e32 v15, 16, v10
  01ac: v_lshrrev_b32_e32 v17, 16, v11
  01b0: v_cmpx_ge_u32_e32 v5, v3
  01b4: s_cbranch_execz 28                                   ; -> L_0228
  01b8: v_cmp_lt_u32_e32 vcc, v16, v3
  01bc: v_or_b32_e32 v5, 1, v16
  01c0: v_or_b32_e32 v8, 2, v16
  01c4: v_pack_b32_f16 v10, v10, v15
  01cc: v_pack_b32_f16 v11, v11, v17
  01d4: v_cndmask_b32_e64 v9, 0, 0x3c00, vcc
  01e0: v_cmp_lt_u32_e32 vcc, v5, v3
  01e4: v_cndmask_b32_e64 v19, 0, 0x3c00, vcc
  01f0: v_cmp_lt_u32_e32 vcc, v8, v3
  01f4: v_pack_b32_f16 v5, v9, v19
  01fc: v_cndmask_b32_e64 v8, 0, 0x3c00, vcc
  0208: v_pk_mul_f16 v10, v10, v5
  0210: v_pack_b32_f16 v8, v8, 0
  0218: v_lshrrev_b32_e32 v15, 16, v10
  021c: v_pk_mul_f16 v11, v11, v8
  0224: v_lshrrev_b32_e32 v17, 16, v11
L_0228:
  0228: s_mov_b64 exec, s[6:7]
  022c: s_waitcnt vmcnt(0)
  0230: v_pack_b32_f16 v8, v6, v7
  0238: v_pack_b32_f16 v9, v15, v17
  0240: v_pack_b32_f16 v6, v6, v7 op_sel:[1,1,0]
  0248: v_pack_b32_f16 v5, v10, v11
  0250: s_add_i32 s24, s24, 1
  0254: s_cmp_eq_u32 s24, s10
  0258: v_pk_mul_f16 v6, v9, v6
  0260: v_pk_fma_f16 v5, v5, v8, v6
  0268: v_add_f16_sdwa v5, v5, v5 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0270: v_add_f16_e32 v4, v5, v4
  0274: v_add_f16_e32 v2, v4, v2
  0278: ds_write_b16 v1, v2
  0280: s_cbranch_scc0 -131                                  ; -> L_0078
L_0284:
  0284: s_mov_b64 s[6:7], exec
  0288: s_waitcnt lgkmcnt(0)
  028c: v_cmpx_gt_u32_e32 32, v0
  0290: s_cbranch_execz 53                                   ; -> L_0368
  0294: ds_read_u16 v2, v1
  029c: ds_read_u16 v3, v1 offset:64
  02a4: s_waitcnt lgkmcnt(0)
  02a8: v_add_f16_e32 v2, v2, v3
  02ac: ds_write_b16 v1, v2
  02b4: s_waitcnt lgkmcnt(0)
  02b8: ds_read_u16 v2, v1
  02c0: ds_read_u16 v3, v1 offset:32
  02c8: s_waitcnt lgkmcnt(0)
  02cc: v_add_f16_e32 v2, v2, v3
  02d0: ds_write_b16 v1, v2
  02d8: s_waitcnt lgkmcnt(0)
  02dc: ds_read_u16 v2, v1
  02e4: ds_read_u16 v3, v1 offset:16
  02ec: s_waitcnt lgkmcnt(0)
  02f0: v_add_f16_e32 v2, v2, v3
  02f4: ds_write_b16 v1, v2
  02fc: s_waitcnt lgkmcnt(0)
  0300: ds_read_u16 v2, v1
  0308: ds_read_u16 v3, v1 offset:8
  0310: s_waitcnt lgkmcnt(0)
  0314: v_add_f16_e32 v2, v2, v3
  0318: ds_write_b16 v1, v2
  0320: s_waitcnt lgkmcnt(0)
  0324: ds_read_u16 v2, v1
  032c: ds_read_u16 v3, v1 offset:4
  0334: s_waitcnt lgkmcnt(0)
  0338: v_add_f16_e32 v2, v2, v3
  033c: ds_write_b16 v1, v2
  0344: s_waitcnt lgkmcnt(0)
  0348: ds_read_u16 v2, v1
  0350: ds_read_u16 v3, v1 offset:2
  0358: s_waitcnt lgkmcnt(0)
  035c: v_add_f16_e32 v2, v2, v3
  0360: ds_write_b16 v1, v2
L_0368:
  0368: s_mov_b64 exec, s[6:7]
  036c: v_cmpx_eq_u32_e32 0, v0
  0370: s_cbranch_execz 1                                    ; -> L_0378
  0374: s_branch 2                                           ; -> L_0380
L_0378:
  0378: s_endpgm
  037c: s_nop 0
L_0380:
  0380: s_buffer_load_dwordx4 s[0:3], s[0:3], null
  0388: s_load_dwordx4 s[8:11], s[4:5], 64
  0390: v_mov_b32_e32 v1, 0
  0394: s_load_dwordx4 s[4:7], s[4:5], 96
  039c: ds_read_u16 v1, v1
  03a4: s_waitcnt lgkmcnt(0)
  03a8: s_lshl_b32 s1, s2, 3
  03ac: s_lshl_b32 s0, s0, 3
  03b0: v_mov_b32_e32 v0, s1
  03b4: v_mov_b32_e32 v2, s0
  03b8: buffer_load_format_d16_x v0, v0, s[8:11], 0 idxen
  03c0: s_waitcnt vmcnt(0)
  03c4: v_add_f16_e32 v0, v0, v1
  03c8: v_pack_b32_f16 v0, v0, v0
  03d0: v_mov_b32_e32 v1, v0
  03d4: buffer_store_format_d16_xyzw v[0:1], v2, s[4:7], 0 idxen
  03dc: s_endpgm
