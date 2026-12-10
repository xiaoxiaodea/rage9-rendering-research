; ============================================================================
; SHADER: vfx_triangleClip:CS_DefragHeap_DefragPrepass_41a47230_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x36c (516B, header) | INSNS: 106 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg= 11 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 12 stride=4 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=  6 stride=1 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg=  9 stride=12 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg=  5 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=11 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=6 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=9 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=5 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: s_mov_b32 s20, 0
  0010: s_load_dwordx4 s[8:11], s[4:5], 0x80
  0018: s_waitcnt lgkmcnt(0)
  001c: s_buffer_load_dword s0, s[8:11], 12
  0024: s_load_dwordx4 s[12:15], s[4:5], 64
  002c: s_buffer_load_dwordx4 s[16:19], s[8:11], 20
  0034: s_waitcnt lgkmcnt(0)
  0038: s_and_b32 s19, s0, 31
  003c: s_cmp_lg_u32 s2, 0
  0040: s_cbranch_scc0 57                                    ; -> L_0128
  0044: buffer_load_dword v0, off, s[12:15], s18
  004c: s_load_dwordx4 s[0:3], s[4:5], null
  0054: s_mov_b32 s30, 0xffffff
  005c: s_mov_b32 s20, 0
  0060: s_waitcnt vmcnt(0)
  0064: v_readfirstlane_b32 s4, v0
  0068: s_and_b32 s4, s4, s30
  006c: s_lshl_b32 s4, s4, s19
  0070: s_sub_i32 s4, s18, s4
  0074: s_sub_i32 s18, s4, s16
  0078: s_cmp_ge_u32 s17, s18
  007c: s_cbranch_scc1 33                                    ; -> L_0104
  0080: s_buffer_load_dword s22, s[8:11], 32
  0088: s_mov_b32 s20, 0
  008c: s_mov_b32 s4, s17
L_0090:
  0090: buffer_load_dword v0, off, s[12:15], s4
  0098: s_add_i32 s17, s16, s4
  009c: s_waitcnt vmcnt(0)
  00a0: v_readfirstlane_b32 s6, v0
  00a4: s_and_b32 s5, s6, s30
  00a8: s_lshl_b32 s4, s5, s19
  00ac: s_add_i32 s17, s17, s4
  00b0: s_cmp_lt_i32 s6, 0
  00b4: s_cselect_b64 s[4:5], exec, 0
  00b8: s_and_b32 s6, s6, 0xfffffe
  00c0: s_cmp_lt_u32 s6, 2
  00c4: s_cselect_b64 s[6:7], exec, 0
  00c8: s_or_b64 s[4:5], s[4:5], s[6:7]
  00cc: s_and_b64 vcc, exec, s[4:5]
  00d0: s_cbranch_vccnz 9                                    ; -> L_00f8
  00d4: s_nop 0
  00d8: v_mov_b32_e32 v1, s20
  00dc: v_mov_b32_e32 v0, s17
  00e0: s_add_i32 s20, s20, 1
  00e4: s_waitcnt lgkmcnt(0)
  00e8: s_cmp_ge_u32 s20, s22
  00ec: buffer_store_dword v0, v1, s[0:3], 0 idxen
  00f4: s_cbranch_scc1 3                                     ; -> L_0104
L_00f8:
  00f8: s_add_i32 s4, s16, s17
  00fc: s_cmp_ge_u32 s4, s18
  0100: s_cbranch_scc0 -29                                   ; -> L_0090
L_0104:
  0104: s_buffer_load_dword s14, s[8:11], 32
  010c: s_waitcnt lgkmcnt(0)
  0110: s_min_u32 s5, s20, s14
  0114: v_mov_b32_e32 v1, s14
  0118: v_mov_b32_e32 v0, s5
  011c: buffer_store_dword v0, v1, s[0:3], 0 idxen
  0124: s_endpgm
L_0128:
  0128: buffer_load_dword v0, off, s[12:15], s17
  0130: s_load_dwordx4 s[0:3], s[4:5], 32
  0138: s_load_dwordx4 s[4:7], s[4:5], 96
  0140: s_mov_b32 s21, 0xffffff
  0148: v_nop
  014c: s_add_i32 s17, s16, s17
  0150: s_waitcnt vmcnt(0)
  0154: v_readfirstlane_b32 s22, v0
  0158: s_and_b32 s22, s22, s21
  015c: s_lshl_b32 s22, s22, s19
  0160: s_add_i32 s17, s17, s22
  0164: s_cmp_le_u32 s18, s17
  0168: s_cbranch_scc1 24                                    ; -> L_01cc
  016c: s_buffer_load_dword s22, s[8:11], 32
  0174: s_mov_b32 s20, 0
L_0178:
  0178: buffer_load_dword v0, off, s[12:15], s18
  0180: s_waitcnt vmcnt(0)
  0184: v_readfirstlane_b32 s23, v0
  0188: s_and_b32 s24, s23, s21
  018c: s_lshl_b32 s24, s24, s19
  0190: s_sub_i32 s18, s18, s24
  0194: s_sub_i32 s18, s18, s16
  0198: s_cmp_gt_i32 s23, -1
  019c: s_cbranch_scc1 8                                     ; -> L_01c0
  01a0: v_mov_b32_e32 v1, s20
  01a4: v_mov_b32_e32 v0, s18
  01a8: s_add_i32 s20, s20, 1
  01ac: s_waitcnt lgkmcnt(0)
  01b0: s_cmp_ge_u32 s20, s22
  01b4: buffer_store_dword v0, v1, s[0:3], 0 idxen
  01bc: s_cbranch_scc1 3                                     ; -> L_01cc
L_01c0:
  01c0: s_sub_i32 s18, s18, s16
  01c4: s_cmp_le_u32 s18, s17
  01c8: s_cbranch_scc0 -21                                   ; -> L_0178
L_01cc:
  01cc: s_buffer_load_dword s8, s[8:11], 32
  01d4: v_mov_b32_e32 v0, s20
  01d8: v_mov_b32_e32 v1, 1
  01dc: v_mov_b32_e32 v2, 1
  01e0: s_waitcnt lgkmcnt(0)
  01e4: s_min_u32 s9, s20, s8
  01e8: v_mov_b32_e32 v3, s8
  01ec: v_mov_b32_e32 v4, s9
  01f0: buffer_store_dword v4, v3, s[0:3], 0 idxen
  01f8: buffer_store_dwordx3 v[0:2], off, s[4:7], 0
  0200: s_endpgm
