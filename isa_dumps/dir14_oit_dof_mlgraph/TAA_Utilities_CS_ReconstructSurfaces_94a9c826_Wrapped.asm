; ============================================================================
; SHADER: TAA_Utilities:CS_ReconstructSurfaces_94a9c826_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x418 (688B, header) | INSNS: 128 | BAD: 0 | CONST_POOL: 32B
; ----------------------------------------------------------------------------
; USED RESOURCES (4 entries):
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=133 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=132 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg= 15 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 22 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=67 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=140 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=141 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=142 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=91 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=92 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=15 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=22 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=133 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=132 tbl_off=0x008
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s20, s5
  0008: s_mov_b32 s21, 0
  000c: v_lshl_add_u32 v4, s6, 3, v0
  0014: s_load_dwordx8 s[8:15], s[20:21], 32
  001c: v_lshl_add_u32 v5, s7, 3, v1
  0024: s_waitcnt lgkmcnt(0)
  0028: image_load v[0:1], v[4:5], s[8:15] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  0030: v_nop
  0034: s_load_dwordx4 s[8:11], s[20:21], 96
  003c: s_waitcnt lgkmcnt(0)
  0040: s_buffer_load_dwordx4 s[16:19], s[8:11], null
  0048: s_waitcnt vmcnt(0)
  004c: v_cmp_lt_f32_e64 s[0:1], 0x3c23d70a, |v0|            ; 0x3c23d70a=0.01f
  0058: v_cmp_lt_f32_e64 s[2:3], 0x3c23d70a, |v1|            ; 0x3c23d70a=0.01f
  0064: s_or_b64 s[0:1], s[0:1], s[2:3]
  0068: v_cndmask_b32_e64 v2, 0, 1.0, s[0:1]
  0070: v_mul_legacy_f32_e32 v1, v2, v1
  0074: v_mul_legacy_f32_e32 v2, v2, v0
  0078: s_waitcnt lgkmcnt(0)
  007c: v_mul_legacy_f32_e32 v0, s19, v1
  0080: v_mul_legacy_f32_e32 v3, s18, v2
  0084: v_cmp_eq_f32_e32 vcc, 0xc61c4000, v2                 ; 0xc61c4000=-10000f
  008c: v_cmp_eq_f32_e64 s[0:1], 0xc61c4000, v1              ; 0xc61c4000=-10000f
  0098: v_mul_legacy_f32_e32 v0, v0, v0
  009c: s_and_b64 s[0:1], vcc, s[0:1]
  00a0: v_fmac_f32_e32 v0, v3, v3
  00a4: v_sqrt_f32_e32 v0, v0
  00a8: v_cmp_eq_f32_e64 s[2:3], 0, v0
  00b0: v_cmp_lt_f32_e64 s[4:5], 0x3e4ccccd, v0              ; 0x3e4ccccd=0.2f
  00bc: s_or_b64 s[0:1], s[2:3], s[0:1]
  00c0: s_or_b64 s[0:1], s[4:5], s[0:1]
  00c4: s_xor_b64 s[0:1], s[0:1], -1
  00c8: s_and_saveexec_b64 s[0:1], s[0:1]
  00cc: s_cbranch_execz 0x76                                 ; -> L_02a8
  00d0: s_load_dwordx8 s[0:7], s[20:21], null
  00d8: s_waitcnt lgkmcnt(0)
  00dc: image_load v18, v[4:5], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00e4: v_nop
  00e8: s_buffer_load_dword s0, s[8:11], 16
  00f0: s_load_dwordx8 s[8:15], s[20:21], 64
  00f8: s_waitcnt lgkmcnt(0)
  00fc: s_cmp_eq_u32 s0, 0
  0100: s_cbranch_scc1 7                                     ; -> L_0120
  0104: s_waitcnt vmcnt(0)
  0108: v_mov_b32_e32 v19, v18
  010c: v_mov_b32_e32 v20, v18
  0110: v_mov_b32_e32 v21, v18
  0114: image_store v[18:21], v[4:5], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  011c: s_branch 98                                          ; -> L_02a8
L_0120:
  0120: v_cvt_f32_u32_e32 v3, v4
  0124: v_cvt_f32_u32_e32 v4, v5
  0128: v_add_f32_e32 v3, 0.5, v3
  012c: v_add_f32_e32 v4, 0.5, v4
  0130: v_add_f32_e32 v2, v2, v3
  0134: v_add_f32_e32 v1, v1, v4
  0138: v_mul_legacy_f32_e32 v2, s18, v2
  013c: v_mul_legacy_f32_e32 v1, s19, v1
  0140: v_fma_f32 v2, s16, v2, -0.5
  0148: v_fma_f32 v1, s17, v1, -0.5
  0150: v_floor_f32_e32 v3, v2
  0154: v_floor_f32_e32 v4, v1
  0158: v_fract_f32_e32 v7, v1
  015c: v_fract_f32_e32 v2, v2
  0160: v_cvt_i32_f32_e32 v1, v3
  0164: v_cvt_i32_f32_e32 v4, v4
  0168: v_sub_f32_e32 v5, 1.0, v7
  016c: v_sub_f32_e32 v14, 1.0, v2
  0170: v_cvt_f32_i32_e32 v6, v1
  0174: v_cvt_f32_i32_e32 v8, v4
  0178: v_or_b32_e32 v9, v4, v1
  017c: v_mul_legacy_f32_e32 v10, v5, v14
  0180: v_cmp_gt_f32_e32 vcc, s16, v6
  0184: v_cmp_gt_f32_e64 s[2:3], s17, v8
  018c: v_cmp_lt_i32_e64 s[0:1], -1, v9
  0194: v_cmp_lt_f32_e64 s[4:5], 0x3dcccccd, v10             ; 0x3dcccccd=0.1f
  01a0: v_mul_legacy_f32_e32 v6, v5, v2
  01a4: v_mul_legacy_f32_e32 v5, v14, v7
  01a8: s_and_b64 s[6:7], vcc, s[2:3]
  01ac: v_mul_legacy_f32_e32 v2, v7, v2
  01b0: s_and_b64 s[0:1], s[6:7], s[0:1]
  01b4: s_and_b64 s[0:1], s[4:5], s[0:1]
  01b8: s_and_saveexec_b64 s[0:1], s[0:1]
  01bc: s_cbranch_execz 4                                    ; -> L_01d0
  01c0: s_waitcnt vmcnt(0)
  01c4: image_atomic_umax v18, [v1,v4], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
L_01d0:
  01d0: s_mov_b64 exec, s[0:1]
  01d4: v_add_nc_u32_e32 v3, 1, v1
  01d8: v_cmp_lt_f32_e64 s[4:5], 0x3dcccccd, v6              ; 0x3dcccccd=0.1f
  01e4: v_cvt_f32_i32_e32 v7, v3
  01e8: v_or_b32_e32 v8, v4, v3
  01ec: v_cmp_gt_f32_e64 s[0:1], s16, v7
  01f4: v_cmp_lt_i32_e64 s[6:7], -1, v8
  01fc: s_and_b64 s[2:3], s[0:1], s[2:3]
  0200: s_and_b64 s[2:3], s[2:3], s[6:7]
  0204: s_and_b64 s[2:3], s[4:5], s[2:3]
  0208: s_and_saveexec_b64 s[2:3], s[2:3]
  020c: s_cbranch_execz 3                                    ; -> L_021c
  0210: s_waitcnt vmcnt(0)
  0214: image_atomic_umax v18, v[3:4], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
L_021c:
  021c: s_mov_b64 exec, s[2:3]
  0220: v_add_nc_u32_e32 v4, 1, v4
  0224: v_cmp_lt_f32_e64 s[4:5], 0x3dcccccd, v5              ; 0x3dcccccd=0.1f
  0230: v_cvt_f32_i32_e32 v6, v4
  0234: v_or_b32_e32 v7, v4, v1
  0238: v_cmp_gt_f32_e64 s[2:3], s17, v6
  0240: v_cmp_lt_i32_e64 s[6:7], -1, v7
  0248: s_and_b64 s[16:17], vcc, s[2:3]
  024c: s_and_b64 s[6:7], s[16:17], s[6:7]
  0250: s_and_b64 s[4:5], s[4:5], s[6:7]
  0254: s_and_saveexec_b64 s[4:5], s[4:5]
  0258: s_cbranch_execz 4                                    ; -> L_026c
  025c: s_waitcnt vmcnt(0)
  0260: image_atomic_umax v18, [v1,v4], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
L_026c:
  026c: s_mov_b64 exec, s[4:5]
  0270: v_or_b32_e32 v1, v4, v3
  0274: v_cmp_lt_f32_e32 vcc, 0x3dcccccd, v2                 ; 0x3dcccccd=0.1f
  027c: s_and_b64 s[0:1], s[0:1], s[2:3]
  0280: v_cmp_lt_i32_e64 s[4:5], -1, v1
  0288: s_and_b64 s[0:1], s[0:1], s[4:5]
  028c: s_and_b64 s[0:1], vcc, s[0:1]
  0290: s_and_saveexec_b64 s[0:1], s[0:1]
  0294: s_cbranch_execz 4                                    ; -> L_02a8
  0298: s_waitcnt vmcnt(0)
  029c: image_atomic_umax v18, v[3:4], s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  02a4: s_endpgm
L_02a8:
  02a8: s_endpgm
  02ac: s_endpgm

; === EMBEDDED CONSTANT POOL (32 bytes / 8 dwords) ===
;   +0000: 0x00000000 0x00000001 0x00000000 0x00000001  | f32:          0 1.4013e-45          0 1.4013e-45
;   +0010: 0x00000000 0x00000000 0x00000001 0x00000001  | f32:          0          0 1.4013e-45 1.4013e-45
