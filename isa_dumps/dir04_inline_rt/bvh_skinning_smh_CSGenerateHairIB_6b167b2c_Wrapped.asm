; ============================================================================
; SHADER: bvh_skinning_smh:CSGenerateHairIB_6b167b2c_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x360 (504B, header) | INSNS: 95 | BAD: 0 | CONST_POOL: 24B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x018 ( 24) reg=218 stride=24 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 16 stride=4 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=500 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=table          sgpr=s4..s4 base_reg=73 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=219 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=218 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=216 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=220 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=160 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=221 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x000
;   slot= 2 type=constants      sgpr=s6..s9 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s10..s10 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s8, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v0, s11, 6, v0
  0014: s_load_dwordx4 s[12:15], s[4:5], 96
  001c: v_mov_b32_e32 v1, -1
  0020: s_mov_b32 s10, 0
  0024: s_cmp_eq_u32 s7, 0
  0028: s_cbranch_scc1 29                                    ; -> L_00a0
  002c: s_mov_b64 s[2:3], exec
  0030: s_mov_b64 s[4:5], exec
  0034: s_nop 0
L_0038:
  0038: s_add_i32 s9, s10, s6
  003c: s_mul_i32 s0, s9, 24
  0040: v_mov_b32_e32 v1, s9
  0044: s_add_i32 s0, s0, 8
  0048: s_waitcnt lgkmcnt(0)
  004c: s_buffer_load_dwordx2 s[0:1], s[12:15], s0
  0054: s_waitcnt lgkmcnt(0)
  0058: s_and_b32 s0, s0, 0xfffffff
  0060: s_and_b32 s1, s1, 0x1ffffff
  0068: v_cmp_le_u32_e32 vcc, s0, v0
  006c: s_add_i32 s1, s0, s1
  0070: v_cmp_gt_u32_e64 s[0:1], s1, v0
  0078: s_and_b64 s[0:1], vcc, s[0:1]
  007c: s_and_saveexec_b64 s[0:1], s[0:1]
  0080: s_andn2_b64 s[4:5], s[4:5], exec
  0084: s_cbranch_scc0 5                                     ; -> L_009c
  0088: s_and_b64 exec, s[0:1], s[4:5]
  008c: s_add_i32 s10, s10, 1
  0090: s_cmp_ge_u32 s10, s7
  0094: s_cbranch_scc0 -24                                   ; -> L_0038
  0098: v_mov_b32_e32 v1, -1
L_009c:
  009c: s_mov_b64 exec, s[2:3]
L_00a0:
  00a0: s_mov_b32 s9, 0
  00a4: v_cmpx_ne_u32_e32 -1, v1
  00a8: s_cbranch_execz 81                                   ; -> L_01f0
  00ac: s_waitcnt lgkmcnt(0)
  00b0: s_nop 0
  00b4: s_nop 0
  00b8: buffer_load_dword v3, v1, s[12:15], 0 idxen offset:8
  00c0: buffer_load_dword v1, v1, s[12:15], 0 idxen offset:20
  00c8: s_mov_b32 s0, 6
  00cc: v_mov_b32_e32 v2, 0
  00d0: s_getpc_b64 s[4:5]
  00d4: s_add_u32 s4, s4, 0x128
  00dc: s_addc_u32 s5, s5, 0
  00e0: s_waitcnt vmcnt(1)
  00e4: v_sub_nc_u32_e32 v3, v0, v3
  00e8: s_waitcnt vmcnt(0)
  00ec: v_and_b32_e32 v4, 0xff, v1
  00f4: v_mul_u32_u24_sdwa v1, s0, v1 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:BYTE_0
  00fc: v_mad_u32_u24 v7, v4, 6, -6
  0104: v_sub_nc_u32_e32 v1, 6, v1
  0108: v_cvt_f32_u32_e32 v6, v7
  010c: v_rcp_iflag_f32_e32 v6, v6
  0110: v_mul_legacy_f32_e32 v6, 0x4f7ffffe, v6
  0118: v_cvt_u32_f32_e32 v6, v6
  011c: v_mul_lo_u32 v1, v1, v6
  0124: v_mul_hi_u32 v1, v6, v1
  012c: v_add_nc_u32_e32 v1, v6, v1
  0130: v_mul_hi_u32 v6, v3, v1
  0138: v_mul_lo_u32 v1, v6, v7
  0140: v_sub_nc_u32_e32 v1, v3, v1
  0144: v_cmp_ge_u32_e32 vcc, v1, v7
  0148: v_sub_nc_u32_e32 v3, v1, v7
  014c: v_cndmask_b32_e32 v1, v1, v3, vcc
  0150: v_cmp_ge_u32_e64 s[0:1], v1, v7
  0158: v_sub_nc_u32_e32 v3, v1, v7
  015c: v_cndmask_b32_e64 v1, v1, v3, s[0:1]
  0164: v_mul_hi_u32 v3, 0xaaaaaaab, v1                      ; 0xaaaaaaab=f16(-0.052094,-0.052063)
  0170: v_lshrrev_b32_e32 v3, 2, v3
  0174: v_lshlrev_b32_e32 v5, 1, v3
  0178: v_lshl_add_u32 v7, v3, 2, v5
  0180: v_sub_nc_u32_e32 v1, v1, v7
  0184: v_add_nc_u32_e32 v7, 1, v6
  0188: v_lshlrev_b64 v[1:2], 2, v[1:2]
  0190: v_add_co_u32 v1, s[2:3], v1, s4
  0198: v_add_co_ci_u32_e64 v2, s[2:3], s5, v2, s[2:3]
  01a0: global_load_dword v1, v[1:2], off
  01a8: v_cndmask_b32_e32 v2, v6, v7, vcc
  01ac: v_add_nc_u32_e32 v5, 1, v2
  01b0: v_cndmask_b32_e64 v2, v2, v5, s[0:1]
  01b8: s_load_dwordx4 s[0:3], s[8:9], null
  01c0: v_mul_lo_u32 v2, v4, v2
  01c8: v_add_nc_u32_e32 v2, v2, v3
  01cc: s_waitcnt vmcnt(0)
  01d0: v_lshl_add_u32 v1, v2, 1, v1
  01d8: v_mov_b32_e32 v2, v1
  01dc: v_mov_b32_e32 v3, v1
  01e0: v_mov_b32_e32 v4, v1
  01e4: s_waitcnt lgkmcnt(0)
  01e8: buffer_store_format_xyzw v[1:4], v0, s[0:3], 0 idxen
L_01f0:
  01f0: s_endpgm
  01f4: s_endpgm

; === EMBEDDED CONSTANT POOL (24 bytes / 6 dwords) ===
;   +0000: 0x00000000 0x00000001 0x00000002 0x00000001  | f32:          0 1.4013e-45 2.8026e-45 1.4013e-45
;   +0010: 0x00000003 0x00000002                        | f32: 4.2039e-45 2.8026e-45
