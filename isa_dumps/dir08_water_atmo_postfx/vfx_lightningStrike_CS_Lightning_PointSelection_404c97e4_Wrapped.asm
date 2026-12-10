; ============================================================================
; SHADER: vfx_lightningStrike:CS_Lightning_PointSelection_404c97e4_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x548 (992B, header) | INSNS: 193 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (3 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x000 (  0) reg=290 stride=16 dw=4
;   uav  root=table        slot= 0 sgpr=s4  tbl_off=0x008 (  8) reg= 21 stride=16 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg= 26 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=290 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=21 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=26 tbl_off=0x010
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s5
  0008: s_mov_b32 s5, 0
  000c: v_mov_b32_e32 v2, 0x7fc00000
  0014: s_load_dwordx4 s[8:11], s[4:5], null
  001c: s_load_dwordx4 s[12:15], s[4:5], 64
  0024: v_lshlrev_b32_e32 v1, 2, v0
  0028: v_mov_b32_e32 v11, 0x7f7fffff
  0030: v_mov_b32_e32 v10, v2
  0034: v_mov_b32_e32 v4, v2
  0038: s_mov_b64 s[6:7], exec
  003c: s_waitcnt lgkmcnt(0)
  0040: s_buffer_load_dword s12, s[12:15], 68
  0048: s_waitcnt lgkmcnt(0)
  004c: s_mul_i32 s12, s12, s12
  0050: s_mul_i32 s3, s12, s2
  0054: v_cmpx_gt_u32_e32 s12, v1
  0058: s_cbranch_execz 19                                   ; -> L_00a8
  005c: v_add_nc_u32_e32 v2, s3, v1
  0060: s_nop 0
  0064: s_nop 0
  0068: buffer_load_dwordx4 v[4:7], v2, s[8:11], 0 idxen
  0070: s_waitcnt vmcnt(0)
  0074: v_cmp_le_f32_e32 vcc, 0, v7
  0078: v_cmp_gt_f32_e64 s[0:1], 0x7f7fffff, v7
  0084: s_and_b64 vcc, vcc, s[0:1]
  0088: v_cndmask_b32_e32 v4, 0x7fc00000, v4, vcc
  0090: v_cndmask_b32_e32 v10, 0x7fc00000, v5, vcc
  0098: v_cndmask_b32_e32 v2, 0x7fc00000, v6, vcc
  00a0: v_cndmask_b32_e32 v11, 0x7f7fffff, v7, vcc
L_00a8:
  00a8: s_mov_b64 exec, s[6:7]
  00ac: v_or_b32_e32 v6, 1, v1
  00b0: s_mov_b64 s[6:7], exec
  00b4: v_cmpx_gt_u32_e32 s12, v6
  00b8: s_cbranch_execz 14                                   ; -> L_00f4
  00bc: v_add_nc_u32_e32 v6, s3, v6
  00c0: s_nop 0
  00c4: s_nop 0
  00c8: buffer_load_dwordx4 v[6:9], v6, s[8:11], 0 idxen
  00d0: s_waitcnt vmcnt(0)
  00d4: v_cmp_le_f32_e32 vcc, 0, v9
  00d8: v_cmp_lt_f32_e64 s[0:1], v9, v11
  00e0: s_and_b64 vcc, vcc, s[0:1]
  00e4: v_cndmask_b32_e32 v4, v4, v6, vcc
  00e8: v_cndmask_b32_e32 v10, v10, v7, vcc
  00ec: v_cndmask_b32_e32 v2, v2, v8, vcc
  00f0: v_cndmask_b32_e32 v11, v11, v9, vcc
L_00f4:
  00f4: s_mov_b64 exec, s[6:7]
  00f8: v_or_b32_e32 v6, 2, v1
  00fc: s_mov_b64 s[6:7], exec
  0100: v_cmpx_gt_u32_e32 s12, v6
  0104: s_cbranch_execz 14                                   ; -> L_0140
  0108: v_add_nc_u32_e32 v6, s3, v6
  010c: s_nop 0
  0110: s_nop 0
  0114: buffer_load_dwordx4 v[6:9], v6, s[8:11], 0 idxen
  011c: s_waitcnt vmcnt(0)
  0120: v_cmp_le_f32_e32 vcc, 0, v9
  0124: v_cmp_lt_f32_e64 s[0:1], v9, v11
  012c: s_and_b64 vcc, vcc, s[0:1]
  0130: v_cndmask_b32_e32 v4, v4, v6, vcc
  0134: v_cndmask_b32_e32 v10, v10, v7, vcc
  0138: v_cndmask_b32_e32 v2, v2, v8, vcc
  013c: v_cndmask_b32_e32 v11, v11, v9, vcc
L_0140:
  0140: s_mov_b64 exec, s[6:7]
  0144: v_or_b32_e32 v1, 3, v1
  0148: s_mov_b64 s[6:7], exec
  014c: v_cmpx_gt_u32_e32 s12, v1
  0150: s_cbranch_execz 14                                   ; -> L_018c
  0154: v_add_nc_u32_e32 v1, s3, v1
  0158: s_nop 0
  015c: s_nop 0
  0160: buffer_load_dwordx4 v[6:9], v1, s[8:11], 0 idxen
  0168: s_waitcnt vmcnt(0)
  016c: v_cmp_le_f32_e32 vcc, 0, v9
  0170: v_cmp_lt_f32_e64 s[0:1], v9, v11
  0178: s_and_b64 vcc, vcc, s[0:1]
  017c: v_cndmask_b32_e32 v4, v4, v6, vcc
  0180: v_cndmask_b32_e32 v10, v10, v7, vcc
  0184: v_cndmask_b32_e32 v2, v2, v8, vcc
  0188: v_cndmask_b32_e32 v11, v11, v9, vcc
L_018c:
  018c: s_mov_b64 exec, s[6:7]
  0190: v_lshlrev_b32_e32 v1, 4, v0
  0194: s_mov_b64 s[0:1], exec
  0198: ds_write2_b32 v1, v2, v11 offset0:2 offset1:3
  01a0: ds_write2_b32 v1, v4, v10 offset1:1
  01a8: s_waitcnt lgkmcnt(0)
  01ac: v_cmpx_gt_u32_e32 32, v0
  01b0: s_cbranch_execz 16                                   ; -> L_01f4
  01b4: ds_read2_b32 v[2:3], v1 offset0:3 offset1:131
  01bc: s_mov_b64 s[6:7], exec
  01c0: s_waitcnt lgkmcnt(0)
  01c4: v_cmpx_gt_f32_e32 v2, v3
  01c8: s_cbranch_execz 10                                   ; -> L_01f4
  01cc: ds_read2_b32 v[4:5], v1 offset0:128 offset1:129
  01d4: ds_read_b32 v2, v1 offset:520
  01dc: s_waitcnt lgkmcnt(1)
  01e0: ds_write2_b32 v1, v4, v5 offset1:1
  01e8: s_waitcnt lgkmcnt(1)
  01ec: ds_write2_b32 v1, v2, v3 offset0:2 offset1:3
L_01f4:
  01f4: s_mov_b64 exec, s[0:1]
  01f8: s_mov_b64 s[0:1], exec
  01fc: s_waitcnt lgkmcnt(0)
  0200: v_cmpx_gt_u32_e32 16, v0
  0204: s_cbranch_execz 16                                   ; -> L_0248
  0208: ds_read2_b32 v[2:3], v1 offset0:3 offset1:67
  0210: s_mov_b64 s[6:7], exec
  0214: s_waitcnt lgkmcnt(0)
  0218: v_cmpx_gt_f32_e32 v2, v3
  021c: s_cbranch_execz 10                                   ; -> L_0248
  0220: ds_read2_b32 v[4:5], v1 offset0:64 offset1:65
  0228: ds_read_b32 v2, v1 offset:264
  0230: s_waitcnt lgkmcnt(1)
  0234: ds_write2_b32 v1, v4, v5 offset1:1
  023c: s_waitcnt lgkmcnt(1)
  0240: ds_write2_b32 v1, v2, v3 offset0:2 offset1:3
L_0248:
  0248: s_mov_b64 exec, s[0:1]
  024c: s_mov_b64 s[0:1], exec
  0250: s_waitcnt lgkmcnt(0)
  0254: v_cmpx_gt_u32_e32 8, v0
  0258: s_cbranch_execz 19                                   ; -> L_02a8
  025c: v_lshlrev_b32_e32 v3, 4, v0
  0260: ds_read_b32 v4, v1 offset:12
  0268: s_mov_b64 s[6:7], exec
  026c: ds_read_b32 v2, v3 offset:140
  0274: s_waitcnt lgkmcnt(0)
  0278: v_cmpx_gt_f32_e32 v4, v2
  027c: s_cbranch_execz 10                                   ; -> L_02a8
  0280: ds_read2_b32 v[4:5], v3 offset0:32 offset1:33
  0288: ds_read_b32 v3, v3 offset:136
  0290: s_waitcnt lgkmcnt(1)
  0294: ds_write2_b32 v1, v4, v5 offset1:1
  029c: s_waitcnt lgkmcnt(1)
  02a0: ds_write2_b32 v1, v3, v2 offset0:2 offset1:3
L_02a8:
  02a8: s_mov_b64 exec, s[0:1]
  02ac: s_mov_b64 s[0:1], exec
  02b0: s_waitcnt lgkmcnt(0)
  02b4: v_cmpx_gt_u32_e32 4, v0
  02b8: s_cbranch_execz 19                                   ; -> L_0308
  02bc: v_lshlrev_b32_e32 v3, 4, v0
  02c0: ds_read_b32 v4, v1 offset:12
  02c8: s_mov_b64 s[6:7], exec
  02cc: ds_read_b32 v2, v3 offset:76
  02d4: s_waitcnt lgkmcnt(0)
  02d8: v_cmpx_gt_f32_e32 v4, v2
  02dc: s_cbranch_execz 10                                   ; -> L_0308
  02e0: ds_read2_b32 v[4:5], v3 offset0:16 offset1:17
  02e8: ds_read_b32 v3, v3 offset:72
  02f0: s_waitcnt lgkmcnt(1)
  02f4: ds_write2_b32 v1, v4, v5 offset1:1
  02fc: s_waitcnt lgkmcnt(1)
  0300: ds_write2_b32 v1, v3, v2 offset0:2 offset1:3
L_0308:
  0308: s_mov_b64 exec, s[0:1]
  030c: s_mov_b64 s[0:1], exec
  0310: s_waitcnt lgkmcnt(0)
  0314: v_cmpx_gt_u32_e32 2, v0
  0318: s_cbranch_execz 19                                   ; -> L_0368
  031c: v_lshlrev_b32_e32 v3, 4, v0
  0320: ds_read_b32 v4, v1 offset:12
  0328: s_mov_b64 s[6:7], exec
  032c: ds_read_b32 v2, v3 offset:44
  0334: s_waitcnt lgkmcnt(0)
  0338: v_cmpx_gt_f32_e32 v4, v2
  033c: s_cbranch_execz 10                                   ; -> L_0368
  0340: ds_read2_b32 v[4:5], v3 offset0:8 offset1:9
  0348: ds_read_b32 v3, v3 offset:40
  0350: s_waitcnt lgkmcnt(1)
  0354: ds_write2_b32 v1, v4, v5 offset1:1
  035c: s_waitcnt lgkmcnt(1)
  0360: ds_write2_b32 v1, v3, v2 offset0:2 offset1:3
L_0368:
  0368: s_mov_b64 exec, s[0:1]
  036c: s_waitcnt lgkmcnt(0)
  0370: v_cmpx_eq_u32_e32 0, v0
  0374: s_cbranch_execz 1                                    ; -> L_037c
  0378: s_branch 1                                           ; -> L_0380
L_037c:
  037c: s_endpgm
L_0380:
  0380: v_mov_b32_e32 v5, 0
  0384: ds_read_b32 v4, v5 offset:28
  038c: ds_read2_b32 v[2:3], v5 offset0:2 offset1:3
  0394: ds_read2_b32 v[0:1], v5 offset1:1
  039c: s_waitcnt lgkmcnt(1)
  03a0: v_cmp_le_f32_e32 vcc, v3, v4
  03a4: s_and_b64 vcc, exec, vcc
  03a8: s_cbranch_vccnz 6                                    ; -> L_03c4
  03ac: s_waitcnt lgkmcnt(0)
  03b0: ds_read2_b32 v[0:1], v5 offset0:4 offset1:5
  03b8: ds_read_b32 v2, v5 offset:24
  03c0: v_mov_b32_e32 v3, v4
L_03c4:
  03c4: s_load_dwordx4 s[4:7], s[4:5], 32
  03cc: v_mov_b32_e32 v4, s2
  03d0: s_waitcnt lgkmcnt(0)
  03d4: buffer_store_dwordx4 v[0:3], v4, s[4:7], 0 idxen
  03dc: s_endpgm
