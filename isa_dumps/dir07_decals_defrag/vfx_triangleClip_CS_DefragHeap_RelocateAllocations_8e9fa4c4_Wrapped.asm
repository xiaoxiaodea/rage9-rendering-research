; ============================================================================
; SHADER: vfx_triangleClip:CS_DefragHeap_RelocateAllocations_8e9fa4c4_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x44c (740B, header) | INSNS: 153 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (5 entries):
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=  6 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=  7 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 10 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=  8 stride=8 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=  5 stride=0 dw=4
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
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=8 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=5 tbl_off=0x020
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s18, s5
  0008: s_mov_b32 s19, 0
  000c: s_mov_b64 s[12:13], exec
  0010: s_load_dwordx4 s[0:3], s[18:19], null
  0018: v_cmpx_eq_u32_e32 0, v0
  001c: s_cbranch_execz 2                                    ; -> L_0028
  0020: s_branch 33                                          ; -> L_00a8
  0024: s_nop 0
L_0028:
  0028: s_mov_b64 exec, s[12:13]
  002c: v_mov_b32_e32 v1, 0
  0030: s_waitcnt lgkmcnt(0)
  0034: v_lshlrev_b32_e32 v0, 4, v0
  0038: ds_read_b32 v1, v1 offset:12
  0040: s_waitcnt lgkmcnt(0)
  0044: v_cmpx_lt_u32_e32 v0, v1
  0048: s_cbranch_execz 21                                   ; -> L_00a0
  004c: v_mov_b32_e32 v2, 0
  0050: s_mov_b64 s[4:5], exec
  0054: ds_read2_b32 v[2:3], v2 offset1:1
  005c: s_branch 2                                           ; -> L_0068
L_0060:
  0060: s_and_b64 exec, s[6:7], s[4:5]
  0064: s_nop 0
L_0068:
  0068: s_waitcnt lgkmcnt(0)
  006c: v_add_nc_u32_e32 v4, v3, v0
  0070: v_add_nc_u32_e32 v8, v2, v0
  0074: v_add_nc_u32_e32 v0, 0x400, v0
  007c: s_mov_b64 s[6:7], exec
  0080: buffer_load_dwordx4 v[4:7], v4, s[0:3], 0 offen
  0088: s_waitcnt vmcnt(0)
  008c: buffer_store_dwordx4 v[4:7], v8, s[0:3], 0 offen
  0094: v_cmpx_ge_u32_e32 v0, v1
  0098: s_andn2_b64 s[4:5], s[4:5], exec
  009c: s_cbranch_scc1 -16                                   ; -> L_0060
L_00a0:
  00a0: s_endpgm
  00a4: s_nop 0
L_00a8:
  00a8: s_load_dwordx4 s[8:11], s[18:19], 96
  00b0: v_mov_b32_e32 v1, s6
  00b4: s_load_dwordx4 s[4:7], s[18:19], 0x80
  00bc: s_brev_b32 s26, -2
  00c0: s_waitcnt lgkmcnt(0)
  00c4: buffer_load_dword v2, v1, s[8:11], 0 idxen
  00cc: buffer_load_dword v1, v1, s[8:11], 0 idxen offset:4
  00d4: s_buffer_load_dword s23, s[4:7], 12
  00dc: s_buffer_load_dwordx2 s[16:17], s[4:7], 20
  00e4: s_buffer_load_dwordx2 s[14:15], s[4:7], 36
  00ec: s_waitcnt lgkmcnt(0)
  00f0: s_and_b32 s31, s23, 31
  00f4: v_cvt_f32_u32_e32 v3, s15
  00f8: v_rcp_iflag_f32_e32 v3, v3
  00fc: v_mul_legacy_f32_e32 v3, 0x4f7ffffe, v3
  0104: v_cvt_u32_f32_e32 v3, v3
  0108: v_readfirstlane_b32 s28, v3
  010c: s_waitcnt vmcnt(1)
  0110: v_readfirstlane_b32 s24, v2
  0114: s_sub_i32 s22, s24, s16
  0118: v_mov_b32_e32 v4, s24
  011c: buffer_load_dword v2, off, s[0:3], s22
  0124: s_sub_i32 s27, s22, s17
  0128: s_waitcnt vmcnt(0)
  012c: v_readfirstlane_b32 s4, v2
  0130: s_and_b32 s4, s4, s26
  0134: v_mov_b32_e32 v2, s4
  0138: buffer_store_dword v2, off, s[0:3], s22
  0140: buffer_load_dword v2, off, s[0:3], s22
  0148: s_waitcnt vmcnt(0)
  014c: v_readfirstlane_b32 s4, v2
  0150: s_and_b32 s4, s4, 0xffffff
  0158: s_lshl_b32 s25, s4, s31
  015c: s_sub_i32 s4, 0, s15
  0160: s_add_i32 s25, s25, s24
  0164: s_mul_i32 s30, s4, s28
  0168: buffer_load_dword v2, off, s[0:3], s25
  0170: s_mul_hi_u32 s30, s28, s30
  0174: s_load_dwordx4 s[4:7], s[18:19], 32
  017c: s_add_i32 s21, s28, s30
  0180: s_load_dwordx4 s[8:11], s[18:19], 64
  0188: s_mul_hi_u32 s18, s27, s21
  018c: s_mul_i32 s28, s18, s15
  0190: s_sub_i32 s27, s27, s28
  0194: s_add_i32 s28, s18, 1
  0198: s_waitcnt vmcnt(0)
  019c: v_readfirstlane_b32 s19, v2
  01a0: v_mov_b32_e32 v2, s23
  01a4: s_and_b32 s19, s19, s26
  01a8: s_cmp_le_u32 s15, s27
  01ac: v_mov_b32_e32 v5, s19
  01b0: s_cselect_b32 s26, s28, s18
  01b4: s_sub_i32 s28, s27, s15
  01b8: v_readfirstlane_b32 s18, v1
  01bc: s_cmp_le_u32 s15, s27
  01c0: v_mov_b32_e32 v1, 0
  01c4: s_cselect_b32 s28, s28, s27
  01c8: s_add_i32 s27, s26, 1
  01cc: s_cmp_le_u32 s15, s28
  01d0: v_mov_b32_e32 v3, s18
  01d4: s_cselect_b32 s19, s27, s26
  01d8: ds_write2_b32 v1, v4, v2 offset0:1 offset1:2
  01e0: s_cmp_ge_u32 s19, s14
  01e4: buffer_store_dword v5, off, s[0:3], s25
  01ec: ds_write_b32 v1, v3
  01f4: s_cbranch_scc1 5                                     ; -> L_020c
  01f8: v_mov_b32_e32 v1, s22
  01fc: s_lshl_b32 s19, s19, 2
  0200: s_waitcnt lgkmcnt(0)
  0204: buffer_atomic_umin v1, off, s[4:7], s19
L_020c:
  020c: buffer_load_dwordx2 v[1:2], off, s[0:3], s22
  0214: s_waitcnt vmcnt(0)
  0218: v_readfirstlane_b32 s22, v2
  021c: v_readfirstlane_b32 s19, v1
  0220: v_mov_b32_e32 v1, s18
  0224: v_mov_b32_e32 v2, s22
  0228: s_waitcnt lgkmcnt(0)
  022c: s_nop 0
  0230: buffer_store_dword v1, off, s[8:11], s22
  0238: v_nop
  023c: s_mov_b32 s9, 0xffffff
  0244: s_sub_i32 s8, s18, s16
  0248: s_and_b32 s10, s19, s9
  024c: buffer_store_dword v2, off, s[0:3], s8 offset:4
  0254: s_lshl_b32 s10, s10, s31
  0258: v_mov_b32_e32 v1, 0
  025c: v_mov_b32_e32 v2, s10
  0260: s_cmp_eq_u32 s18, -1
  0264: ds_write_b32 v1, v2 offset:12
  026c: s_cbranch_scc1 -146                                  ; -> L_0028
  0270: buffer_load_dword v1, off, s[0:3], s8
  0278: s_waitcnt vmcnt(0)
  027c: v_readfirstlane_b32 s8, v1
  0280: s_and_b32 s8, s8, s9
  0284: s_add_i32 s9, s18, s16
  0288: s_lshl_b32 s8, s8, s31
  028c: s_add_i32 s8, s9, s8
  0290: s_sub_i32 s9, s8, s17
  0294: s_mul_hi_u32 s10, s9, s21
  0298: s_mul_i32 s11, s10, s15
  029c: s_sub_i32 s9, s9, s11
  02a0: s_add_i32 s11, s10, 1
  02a4: s_cmp_le_u32 s15, s9
  02a8: s_cselect_b32 s10, s11, s10
  02ac: s_sub_i32 s11, s9, s15
  02b0: s_cmp_le_u32 s15, s9
  02b4: s_cselect_b32 s11, s11, s9
  02b8: s_add_i32 s9, s10, 1
  02bc: s_cmp_le_u32 s15, s11
  02c0: s_cselect_b32 s9, s9, s10
  02c4: s_cmp_ge_u32 s9, s14
  02c8: s_cbranch_scc1 -169                                  ; -> L_0028
  02cc: v_mov_b32_e32 v1, s8
  02d0: s_lshl_b32 s8, s9, 2
  02d4: buffer_atomic_umin v1, off, s[4:7], s8
  02dc: s_branch -174                                        ; -> L_0028
  02e0: s_endpgm
