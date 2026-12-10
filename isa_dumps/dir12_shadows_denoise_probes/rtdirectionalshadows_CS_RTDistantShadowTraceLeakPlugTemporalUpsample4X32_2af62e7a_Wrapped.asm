; ============================================================================
; SHADER: rtdirectionalshadows:CS_RTDistantShadowTraceLeakPlugTemporalUpsample4X32_2af62e7a_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x21d0 (8296B, header) | INSNS: 1537 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (12 entries):
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x050 ( 80) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c8 (200) reg=209 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1a0 (416) reg=205 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x230 (560) reg= 33 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 10 stride=340 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=366 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=364 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=365 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=363 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 44 stride=4 dw=8
; ROOT LAYOUT (non-table + first slots):
;   slot=22 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=22 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=293 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=347 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=361 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=216 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=213 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=359 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=218 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=356 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=355 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=357 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=366 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=364 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=365 tbl_off=0x038
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s12, s5
  0018: s_mov_b32 s5, 0
  001c: s_mov_b32 s13, 0
  0020: s_load_dwordx4 s[76:79], s[4:5], 0x8c0
  0028: s_load_dwordx4 s[68:71], s[12:13], 96
  0030: v_lshl_add_u32 v2, s8, 2, v1
  0038: v_lshl_add_u32 v1, s7, 3, v0
  0040: v_lshlrev_b32_e32 v38, 2, v2
  0044: v_lshlrev_b32_e32 v39, 2, v1
  0048: s_waitcnt lgkmcnt(0)
  004c: s_buffer_load_dword s0, s[76:79], 0xdc
  0054: s_buffer_load_dwordx4 s[72:75], s[68:71], 68
  005c: s_waitcnt lgkmcnt(0)
  0060: s_bfe_u32 s15, s0, 0x10002
  0068: s_add_i32 s6, s0, 1
  006c: s_lshr_b32 s1, s0, 2
  0070: v_and_or_b32 v19, s6, 2, v38
  0078: v_or_b32_e32 v0, s15, v39
  007c: s_add_i32 s1, s1, 1
  0080: s_lshl_b32 s8, s0, 1
  0084: s_bfe_u32 s7, s1, 0x10001
  008c: v_and_or_b32 v3, s8, 2, v0
  0094: v_or_b32_e32 v4, s7, v19
  0098: v_cvt_f32_u32_e32 v10, v3
  009c: v_cvt_f32_u32_e32 v8, v4
  00a0: v_add_f32_e32 v0, 0.5, v10
  00a4: v_add_f32_e32 v6, 0.5, v8
  00a8: v_cmp_le_f32_e32 vcc_lo, s72, v10
  00ac: v_cmp_le_f32_e64 s1, s73, v8
  00b4: v_mul_f32_e32 v12, s74, v0
  00b8: v_mul_f32_e32 v11, s75, v6
  00bc: v_cmp_gt_f32_e64 s0, 0, v12
  00c4: v_cmp_gt_f32_e64 s2, 0, v11
  00cc: s_or_b32 s0, vcc_lo, s0
  00d0: s_or_b32 s1, s1, s2
  00d4: s_or_b32 s0, s0, s1
  00d8: s_xor_b32 s0, s0, -1
  00dc: s_and_saveexec_b32 s0, s0
  00e0: s_cbranch_execz 0x7e0                                ; -> L_2064
  00e4: s_load_dwordx8 s[20:27], s[12:13], 0x120
  00ec: s_load_dwordx4 s[0:3], s[4:5], 0x140
  00f4: s_load_dwordx8 s[60:67], s[12:13], 0xc0
  00fc: s_load_dwordx8 s[44:51], s[4:5], 0x320
  0104: v_and_b32_e32 v18, -2, v3
  0108: v_or_b32_e32 v10, 1, v3
  010c: v_or_b32_e32 v8, 1, v19
  0110: s_lshl_b32 s16, s7, 1
  0114: s_load_dwordx8 s[36:43], s[12:13], 0xe0
  011c: s_load_dwordx8 s[52:59], s[12:13], 0x100
  0124: v_lshlrev_b32_e32 v1, 1, v1
  0128: v_lshlrev_b32_e32 v2, 1, v2
  012c: s_waitcnt lgkmcnt(0)
  0130: buffer_load_dword v14, off, s[0:3], 0 offset:1520
  0138: image_load v22, v[18:19], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0140: image_load v13, [v10,v19], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  014c: image_load v12, [v18,v8], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0158: image_load v10, [v10,v8], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0164: v_nop
  0168: s_xor_b32 s0, s8, s6
  016c: s_load_dwordx4 s[8:11], s[12:13], null
  0174: s_lshr_b32 s0, s0, 1
  0178: s_load_dwordx8 s[28:35], s[12:13], 0xa0
  0180: s_waitcnt vmcnt(4)
  0184: v_readfirstlane_b32 s14, v14
  0188: v_mov_b32_e32 v14, 0xff7fffff
  0190: s_waitcnt vmcnt(3)
  0194: v_cmp_eq_f32_e32 vcc_lo, 0, v22
  0198: s_xor_b32 s0, s14, s0
  019c: s_and_b32 s0, 1, s0
  01a0: s_cmp_eq_u32 s0, 1
  01a4: s_load_dwordx8 s[0:7], s[4:5], 0x680
  01ac: s_cselect_b32 s12, exec_lo, 0
  01b0: v_cndmask_b32_e64 v15, 0x7f7fffff, v14, s12
  01bc: v_cndmask_b32_e32 v17, v22, v15, vcc_lo
  01c0: s_waitcnt vmcnt(2)
  01c4: v_cmp_eq_f32_e32 vcc_lo, 0, v13
  01c8: v_cndmask_b32_e32 v16, v13, v15, vcc_lo
  01cc: v_cmp_gt_f32_e32 vcc_lo, v16, v17
  01d0: s_and_b32 s13, s12, vcc_lo
  01d4: s_and_saveexec_b32 s13, s13
  01d8: v_mov_b32_e32 v7, 1
  01dc: s_andn2_b32 exec_lo, s13, exec_lo
  01e0: v_cmp_lt_f32_e32 vcc_lo, v16, v17
  01e4: v_mov_b32_e32 v7, 0
  01e8: s_xor_b32 s17, s12, -1
  01ec: s_and_b32 s17, vcc_lo, s17
  01f0: s_and_saveexec_b32 s17, s17
  01f4: v_mov_b32_e32 v7, 1
  01f8: v_mov_b32_e32 v17, v16
  01fc: s_mov_b32 exec_lo, s17
  0200: v_mov_b32_e32 v16, v17
  0204: s_mov_b32 exec_lo, s13
  0208: s_waitcnt vmcnt(1)
  020c: v_cmp_eq_f32_e32 vcc_lo, 0, v12
  0210: s_or_b32 s13, s16, s15
  0214: v_cndmask_b32_e32 v17, v12, v15, vcc_lo
  0218: v_cmp_gt_f32_e32 vcc_lo, v17, v16
  021c: s_and_b32 s15, s12, vcc_lo
  0220: s_and_saveexec_b32 s15, s15
  0224: v_mov_b32_e32 v7, 2
  0228: s_andn2_b32 exec_lo, s15, exec_lo
  022c: v_cmp_lt_f32_e32 vcc_lo, v17, v16
  0230: s_xor_b32 s16, s12, -1
  0234: s_and_b32 s16, vcc_lo, s16
  0238: s_and_saveexec_b32 s16, s16
  023c: v_mov_b32_e32 v7, 2
  0240: v_mov_b32_e32 v16, v17
  0244: s_mov_b32 exec_lo, s16
  0248: v_mov_b32_e32 v17, v16
  024c: s_mov_b32 exec_lo, s15
  0250: s_waitcnt vmcnt(0)
  0254: v_cmp_eq_f32_e32 vcc_lo, 0, v10
  0258: v_cndmask_b32_e32 v15, v10, v15, vcc_lo
  025c: v_cmp_gt_f32_e32 vcc_lo, v15, v17
  0260: s_and_b32 s15, s12, vcc_lo
  0264: s_and_saveexec_b32 s15, s15
  0268: v_mov_b32_e32 v7, 3
  026c: s_andn2_b32 exec_lo, s15, exec_lo
  0270: v_cmp_lt_f32_e32 vcc_lo, v15, v17
  0274: s_xor_b32 s12, s12, -1
  0278: s_and_b32 s12, vcc_lo, s12
  027c: s_and_saveexec_b32 s12, s12
  0280: v_mov_b32_e32 v7, 3
  0284: v_mov_b32_e32 v17, v15
  0288: s_mov_b32 exec_lo, s12
  028c: v_mov_b32_e32 v15, v17
  0290: s_mov_b32 exec_lo, s15
  0294: s_mov_b32 s12, exec_lo
  0298: v_cmpx_ne_u32_e32 s13, v7
  029c: s_cbranch_execz 28                                   ; -> L_0310
  02a0: s_cmp_eq_u32 s13, 1
  02a4: s_cselect_b32 s15, exec_lo, 0
  02a8: s_cmp_eq_u32 s13, 2
  02ac: v_cndmask_b32_e64 v11, v22, v13, s15
  02b4: s_cselect_b32 s15, exec_lo, 0
  02b8: s_cmp_eq_u32 s13, 3
  02bc: s_cselect_b32 s13, exec_lo, 0
  02c0: v_cndmask_b32_e64 v11, v11, v12, s15
  02c8: v_cndmask_b32_e64 v10, v11, v10, s13
  02d0: v_rcp_f32_e64 v11, |v15|
  02d8: s_mov_b32 s13, exec_lo
  02dc: v_fma_f32 v10, -|v10|, v11, 1.0
  02e4: v_cmpx_le_f32_e64 0x3ccccccd, |v10|                  ; 0x3ccccccd=0.025f
  02f0: v_lshrrev_b32_e32 v0, 1, v7
  02f4: v_and_or_b32 v3, v7, 1, v18
  02fc: v_or_b32_e32 v4, v0, v19
  0300: v_cvt_f32_u32_e32 v0, v3
  0304: v_cvt_f32_u32_e32 v6, v4
  0308: v_add_f32_e32 v0, 0.5, v0
  030c: v_add_f32_e32 v6, 0.5, v6
L_0310:
  0310: s_mov_b32 exec_lo, s12
  0314: s_nop 0
  0318: s_nop 0
  031c: image_load v12, v[3:4], s[44:51] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  0324: s_waitcnt lgkmcnt(0)
  0328: image_load v[14:16], v[3:4], s[0:7] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  0330: v_or_b32_e32 v11, 1, v39
  0334: image_load v10, [v39,v38], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0340: v_or_b32_e32 v13, 1, v38
  0344: v_add_f32_e32 v3, v6, v6
  0348: s_buffer_load_dwordx4 s[88:91], s[68:71], 16
  0350: image_load v7, [v11,v38], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  035c: s_buffer_load_dwordx4 s[92:95], s[68:71], 28
  0364: image_load v22, [v39,v13], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0370: image_load v6, [v11,v13], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  037c: s_buffer_load_dwordx4 s[96:99], s[68:71], 40
  0384: v_add_f32_e32 v0, v0, v0
  0388: v_fma_f32 v3, -v3, s75, 1.0
  0390: s_waitcnt lgkmcnt(0)
  0394: s_and_b32 s91, 1, s14
  0398: s_mov_b32 s0, 0x3c23d70a                             ; 0x3c23d70a=0.01f
  03a0: s_cmp_eq_u32 s91, 1
  03a4: v_fma_f32 v0, v0, s74, -1.0
  03ac: s_cselect_b32 s104, exec_lo, 0
  03b0: v_fma_f32 v23, s89, v3, s90
  03b8: v_fmac_f32_e32 v23, s88, v0
  03bc: s_waitcnt vmcnt(4)
  03c0: v_mul_legacy_f32_e32 v4, 0x437f0000, v14             ; 0x437f0000=255f
  03c8: v_mul_legacy_f32_e32 v14, 0x437f0000, v15            ; 0x437f0000=255f
  03d0: v_mul_legacy_f32_e32 v15, 0x437f0000, v16            ; 0x437f0000=255f
  03d8: v_cvt_u32_f32_e32 v4, v4
  03dc: v_cvt_u32_f32_e32 v14, v14
  03e0: v_cvt_u32_f32_e32 v15, v15
  03e4: v_lshl_or_b32 v4, v14, 8, v4
  03ec: v_lshl_or_b32 v14, v15, 16, v4
  03f4: v_and_b32_e32 v4, 0xfff, v4
  03fc: v_bfe_u32 v14, v14, 12, 12
  0404: v_cvt_f32_u32_e32 v4, v4
  0408: v_cvt_f32_u32_e32 v14, v14
  040c: v_fma_f32 v4, 0x3a000801, v4, -1.0                   ; 0x3a000801=0.0004884005f
  0418: v_fma_f32 v14, 0x3a000801, v14, -1.0                 ; 0x3a000801=0.0004884005f
  0424: v_sub_f32_e64 v15, 1.0, |v4|
  042c: v_cmp_le_f32_e32 vcc_lo, 0, v14
  0430: v_sub_f32_e64 v15, v15, |v14|
  0438: v_max_f32_e64 v16, -v15, -v15 clamp
  0440: v_cndmask_b32_e64 v17, v16, -v16, vcc_lo
  0448: v_cmp_le_f32_e32 vcc_lo, 0, v4
  044c: v_add_f32_e32 v14, v17, v14
  0450: v_cndmask_b32_e64 v19, v16, -v16, vcc_lo
  0458: v_fma_f32 v17, s93, v3, s94
  0460: v_fma_f32 v3, s97, v3, s98
  0468: s_waitcnt vmcnt(3)
  046c: v_cmp_eq_f32_e32 vcc_lo, 0, v10
  0470: v_mul_legacy_f32_e32 v18, v14, v14
  0474: v_add_f32_e32 v19, v19, v4
  0478: v_fmac_f32_e32 v17, s92, v0
  047c: v_fmac_f32_e32 v3, s96, v0
  0480: v_fmac_f32_e32 v18, v19, v19
  0484: v_fmac_f32_e32 v18, v15, v15
  0488: v_rsq_f32_e32 v16, v18
  048c: v_mul_legacy_f32_e32 v14, v14, v16
  0490: v_mul_legacy_f32_e32 v4, v19, v16
  0494: v_mul_legacy_f32_e32 v0, v16, v15
  0498: v_mul_legacy_f32_e32 v14, v17, v14
  049c: v_fmac_f32_e32 v14, v23, v4
  04a0: v_fmac_f32_e32 v14, v3, v0
  04a4: v_mov_b32_e32 v0, 0xff7fffff
  04ac: v_sub_f32_e64 v3, 1.0, |v14|
  04b4: v_cndmask_b32_e64 v4, 0x7f7fffff, v0, s104
  04c0: v_and_b32_e32 v0, 7, v12
  04c4: v_mul_legacy_f32_e32 v3, v3, v3
  04c8: v_cndmask_b32_e32 v15, v10, v4, vcc_lo
  04cc: s_waitcnt vmcnt(2)
  04d0: v_cmp_eq_f32_e32 vcc_lo, 0, v7
  04d4: v_cndmask_b32_e32 v14, v7, v4, vcc_lo
  04d8: v_cmp_eq_u32_e32 vcc_lo, 3, v0
  04dc: v_fma_f32 v0, 0x40a00000, v3, 1.0                    ; 0x40a00000=5f
  04e8: v_fma_f32 v3, v3, s0, 0x3ccccccd                     ; 0x3ccccccd=0.025f
  04f4: v_cmp_gt_f32_e64 s0, v14, v15
  04fc: v_cndmask_b32_e64 v0, v0, 0x41200000, vcc_lo         ; 0x41200000=10f
  0508: v_cndmask_b32_e64 v3, v3, 0x3d0f5c29, vcc_lo         ; 0x3d0f5c29=0.035f
  0514: s_and_b32 s0, s104, s0
  0518: s_and_saveexec_b32 s0, s0
  051c: v_mov_b32_e32 v12, 1
  0520: s_andn2_b32 exec_lo, s0, exec_lo
  0524: v_cmp_lt_f32_e32 vcc_lo, v14, v15
  0528: v_mov_b32_e32 v12, 0
  052c: s_xor_b32 s1, s104, -1
  0530: s_and_b32 s1, vcc_lo, s1
  0534: s_and_saveexec_b32 s1, s1
  0538: v_mov_b32_e32 v12, 1
  053c: v_mov_b32_e32 v15, v14
  0540: s_mov_b32 exec_lo, s1
  0544: v_mov_b32_e32 v14, v15
  0548: s_mov_b32 exec_lo, s0
  054c: s_waitcnt vmcnt(1)
  0550: v_cmp_eq_f32_e32 vcc_lo, 0, v22
  0554: v_cndmask_b32_e32 v15, v22, v4, vcc_lo
  0558: v_cmp_gt_f32_e32 vcc_lo, v15, v14
  055c: s_and_b32 s0, s104, vcc_lo
  0560: s_and_saveexec_b32 s0, s0
  0564: v_mov_b32_e32 v12, 2
  0568: s_andn2_b32 exec_lo, s0, exec_lo
  056c: v_cmp_lt_f32_e32 vcc_lo, v15, v14
  0570: s_xor_b32 s1, s104, -1
  0574: s_and_b32 s1, vcc_lo, s1
  0578: s_and_saveexec_b32 s1, s1
  057c: v_mov_b32_e32 v12, 2
  0580: v_mov_b32_e32 v14, v15
  0584: s_mov_b32 exec_lo, s1
  0588: v_mov_b32_e32 v15, v14
  058c: s_mov_b32 exec_lo, s0
  0590: s_waitcnt vmcnt(0)
  0594: v_cmp_eq_f32_e32 vcc_lo, 0, v6
  0598: v_cndmask_b32_e32 v16, v6, v4, vcc_lo
  059c: v_cmp_gt_f32_e32 vcc_lo, v16, v15
  05a0: s_and_b32 s0, s104, vcc_lo
  05a4: s_and_saveexec_b32 s0, s0
  05a8: v_mov_b32_e32 v12, 3
  05ac: s_andn2_b32 exec_lo, s0, exec_lo
  05b0: v_cmp_lt_f32_e32 vcc_lo, v16, v15
  05b4: s_xor_b32 s1, s104, -1
  05b8: s_and_b32 s1, vcc_lo, s1
  05bc: s_and_saveexec_b32 s1, s1
  05c0: v_mov_b32_e32 v12, 3
  05c4: v_mov_b32_e32 v15, v16
  05c8: s_mov_b32 exec_lo, s1
  05cc: v_mov_b32_e32 v16, v15
  05d0: s_mov_b32 exec_lo, s0
  05d4: v_mov_b32_e32 v15, v38
  05d8: v_mov_b32_e32 v14, v39
  05dc: s_mov_b32 s0, exec_lo
  05e0: v_cmpx_ne_u32_e32 0, v12
  05e4: s_cbranch_execz 17                                   ; -> L_062c
  05e8: v_rcp_f32_e64 v15, |v16|
  05f0: v_mov_b32_e32 v14, v39
  05f4: s_mov_b32 s1, exec_lo
  05f8: v_fma_f32 v16, -|v10|, v15, 1.0
  0600: v_mov_b32_e32 v15, v38
  0604: v_cmpx_ge_f32_e64 |v16|, v3
  060c: v_cmp_eq_u32_e32 vcc_lo, 2, v12
  0610: v_lshrrev_b32_e32 v15, 1, v12
  0614: v_and_or_b32 v14, v12, 1, v39
  061c: v_cndmask_b32_e32 v7, v7, v22, vcc_lo
  0620: v_cmp_eq_u32_e32 vcc_lo, 3, v12
  0624: v_or_b32_e32 v15, v15, v38
  0628: v_cndmask_b32_e32 v10, v7, v6, vcc_lo
L_062c:
  062c: s_mov_b32 exec_lo, s0
  0630: s_nop 0
  0634: s_nop 0
  0638: image_load v[23:24], v[14:15], s[52:59] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  0640: v_cvt_f32_u32_e32 v8, v14
  0644: v_cvt_f32_u32_e32 v12, v15
  0648: s_buffer_load_dwordx4 s[80:83], s[68:71], 4
  0650: s_buffer_load_dwordx4 s[84:87], s[8:11], 0x110
  0658: v_mov_b32_e32 v21, 0
  065c: v_add_f32_e32 v18, 0.5, v8
  0660: v_add_f32_e32 v19, 0.5, v12
  0664: v_mov_b32_e32 v5, 1.0
  0668: v_mul_legacy_f32_e64 v40, s73, 0.5
  0670: v_mul_legacy_f32_e64 v42, s72, 0.5
  0678: s_waitcnt lgkmcnt(0)
  067c: v_add_f32_e64 v8, s82, 1.0
  0684: s_waitcnt vmcnt(0)
  0688: v_add_f32_e32 v6, v23, v18
  068c: v_add_f32_e32 v22, v24, v19
  0690: v_mul_legacy_f32_e32 v16, s74, v6
  0694: v_mul_legacy_f32_e32 v17, s75, v22
  0698: v_fma_f32 v12, v16, 2.0, -1.0
  06a0: v_fma_f32 v6, v17, 2.0, -1.0
  06a8: v_fma_f32 v22, s75, v22, v17
  06b0: v_cmp_lt_f32_e64 s1, |v12|, 1.0
  06b8: v_cmp_lt_f32_e64 s0, |v6|, 1.0
  06c0: s_and_b32 s0, s1, s0
  06c4: s_and_saveexec_b32 s82, s0
  06c8: s_cbranch_execz 0x129                                ; -> L_0b70
  06cc: v_fma_f32 v20, s72, v16, -0.5
  06d4: v_fma_f32 v21, s73, v17, -0.5
  06dc: image_load v27, v[14:15], s[44:51] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  06e4: s_mov_b32 s3, 0
  06e8: s_brev_b32 s2, 40
  06ec: v_floor_f32_e32 v20, v20
  06f0: v_floor_f32_e32 v21, v21
  06f4: s_mov_b32 s1, 0xc00000
  06fc: s_movk_i32 s0, 0x92
  0700: s_buffer_load_dwordx16 s[4:19], s[76:79], null
  0708: v_add_f32_e32 v14, 1.0, v20
  070c: v_add_f32_e32 v15, 1.0, v21
  0710: v_fma_f32 v20, v40, v17, 0xbe800000                  ; 0xbe800000=-0.25f
  071c: v_fma_f32 v21, v42, v16, 0xbe800000                  ; 0xbe800000=-0.25f
  0728: v_rcp_f32_e32 v16, v40
  072c: v_mul_legacy_f32_e32 v14, s74, v14
  0730: v_mul_legacy_f32_e32 v15, s75, v15
  0734: v_sub_f32_e32 v10, v8, v10
  0738: v_add_f32_e32 v19, v19, v19
  073c: v_rcp_f32_e32 v17, v42
  0740: v_sub_f32_e32 v22, 1.0, v22
  0744: image_gather4_lz v[23:26], v[14:15], s[36:43], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  074c: v_floor_f32_e32 v14, v21
  0750: v_floor_f32_e32 v15, v20
  0754: v_rcp_f32_e32 v10, v10
  0758: v_add_f32_e32 v18, v18, v18
  075c: v_fma_f32 v19, -v19, s75, 1.0
  0764: v_add_f32_e32 v14, 1.0, v14
  0768: v_add_f32_e32 v15, 1.0, v15
  076c: s_waitcnt lgkmcnt(0)
  0770: v_fma_f32 v30, s9, v22, s10
  0778: v_fma_f32 v18, v18, s74, -1.0
  0780: v_fma_f32 v5, s93, v19, s94
  0788: v_mul_legacy_f32_e32 v14, v14, v17
  078c: v_mul_legacy_f32_e32 v15, v15, v16
  0790: v_fmac_f32_e32 v30, s8, v12
  0794: v_mul_legacy_f32_e32 v10, s81, v10
  0798: v_fmac_f32_e32 v5, s92, v18
  079c: v_mov_b32_e32 v34, 0x41000000                        ; 0x41000000=8f
  07a4: image_gather4_lz v[14:17], v[14:15], s[28:35], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  07ac: v_fract_f32_e32 v20, v20
  07b0: v_fract_f32_e32 v21, v21
  07b4: s_waitcnt vmcnt(2)
  07b8: v_lshrrev_b32_e32 v28, 6, v27
  07bc: v_and_b32_e32 v29, 3, v27
  07c0: v_and_b32_e32 v27, 7, v27
  07c4: v_and_b32_e32 v28, 1, v28
  07c8: v_cmp_eq_u32_e64 s0, 1, v29
  07d0: v_cmp_eq_u32_e32 vcc_lo, 2, v27
  07d4: v_fma_f32 v29, s5, v22, s6
  07dc: v_fma_f32 v22, s13, v22, s14
  07e4: v_cmp_eq_u32_e64 s1, 1, v28
  07ec: v_fma_f32 v28, s89, v19, s90
  07f4: s_or_b32 s0, s0, vcc_lo
  07f8: v_fmac_f32_e32 v29, s4, v12
  07fc: v_fma_f32 v19, s97, v19, s98
  0804: s_or_b32 vcc_lo, s1, s0
  0808: v_fmac_f32_e32 v22, s12, v12
  080c: v_cndmask_b32_e64 v10, v10, -v10, vcc_lo
  0814: v_fmac_f32_e32 v28, s88, v18
  0818: s_waitcnt vmcnt(1)
  081c: v_mul_legacy_f32_e64 v31, v30, |v24|
  0824: v_mul_legacy_f32_e64 v32, v30, |v25|
  082c: v_mul_legacy_f32_e64 v33, v29, |v25|
  0834: v_mul_legacy_f32_e64 v27, v29, |v24|
  083c: v_mul_legacy_f32_e64 v7, v30, |v23|
  0844: v_fma_f32 v31, v5, |v10|, -v31
  084c: v_fma_f32 v12, v5, |v10|, -v32
  0854: v_mul_legacy_f32_e64 v32, v30, |v26|
  085c: v_fmac_f32_e32 v19, s96, v18
  0860: v_fma_f32 v18, v28, |v10|, -v27
  0868: v_mul_legacy_f32_e64 v24, v22, |v24|
  0870: v_mul_legacy_f32_e64 v25, v22, |v25|
  0878: v_mul_legacy_f32_e64 v35, v29, |v23|
  0880: v_mul_legacy_f32_e64 v29, v29, |v26|
  0888: v_add_f32_e32 v12, s17, v12
  088c: v_fma_f32 v27, v5, |v10|, -v32
  0894: v_fma_f32 v30, v5, |v10|, -v7
  089c: v_fma_f32 v33, v28, |v10|, -v33
  08a4: v_add_f32_e32 v31, s17, v31
  08a8: v_fma_f32 v25, v19, |v10|, -v25
  08b0: v_fma_f32 v24, v19, |v10|, -v24
  08b8: v_fma_f32 v29, v28, |v10|, -v29
  08c0: v_fma_f32 v28, v28, |v10|, -v35
  08c8: v_mul_legacy_f32_e64 v5, v22, |v23|
  08d0: v_mul_legacy_f32_e64 v9, v22, |v26|
  08d8: v_add_f32_e32 v23, s17, v27
  08dc: v_add_f32_e32 v27, s17, v30
  08e0: v_add_f32_e32 v30, s16, v33
  08e4: v_mul_legacy_f32_e32 v32, v12, v12
  08e8: v_mul_legacy_f32_e64 v43, -s85, v12
  08f0: v_mul_legacy_f32_e32 v33, v31, v31
  08f4: v_add_f32_e32 v18, s16, v18
  08f8: v_mul_legacy_f32_e64 v31, -s85, v31
  0900: v_fma_f32 v22, v19, |v10|, -v5
  0908: v_fma_f32 v19, v19, |v10|, -v9
  0910: v_add_f32_e32 v35, s16, v28
  0914: v_add_f32_e32 v28, s16, v29
  0918: v_mul_legacy_f32_e32 v29, v27, v27
  091c: v_mul_legacy_f32_e64 v5, -s85, v23
  0924: v_add_f32_e32 v24, s18, v24
  0928: v_fmac_f32_e64 v31, -s84, v18
  0930: v_fmac_f32_e32 v33, v18, v18
  0934: v_mul_legacy_f32_e64 v18, -s85, v27
  093c: v_mul_legacy_f32_e32 v27, v23, v23
  0940: v_add_f32_e32 v25, s18, v25
  0944: v_fmac_f32_e64 v43, -s84, v30
  094c: v_fmac_f32_e32 v32, v30, v30
  0950: v_add_f32_e32 v26, s18, v19
  0954: v_fmac_f32_e64 v5, -s84, v28
  095c: v_fmac_f32_e32 v27, v28, v28
  0960: v_rcp_f32_e32 v30, s73
  0964: v_add_f32_e32 v47, s18, v22
  0968: v_fmac_f32_e64 v18, -s84, v35
  0970: v_fmac_f32_e32 v29, v35, v35
  0974: v_cmp_gt_f32_e32 vcc_lo, 0, v10
  0978: v_fmac_f32_e32 v32, v25, v25
  097c: v_fmac_f32_e64 v43, -s86, v25
  0984: v_fmac_f32_e32 v33, v24, v24
  0988: v_fmac_f32_e64 v31, -s86, v24
  0990: v_mul_legacy_f32_e64 v19, |v10|, s80
  0998: v_cndmask_b32_e32 v35, 0x42400000, v34, vcc_lo       ; 0x42400000=48f
  09a0: v_fmac_f32_e64 v32, -v43, v43
  09a8: v_fmac_f32_e32 v29, v47, v47
  09ac: v_fmac_f32_e64 v33, -v31, v31
  09b4: v_fmac_f32_e64 v18, -s86, v47
  09bc: v_fmac_f32_e32 v27, v26, v26
  09c0: v_fmac_f32_e64 v5, -s86, v26
  09c8: v_mul_legacy_f32_e32 v12, v19, v30
  09cc: v_mul_f32_e32 v19, v0, v35
  09d0: v_fmac_f32_e64 v29, -v18, v18
  09d8: v_sqrt_f32_e32 v22, v32
  09dc: v_fmac_f32_e64 v27, -v5, v5
  09e4: s_waitcnt vmcnt(0)
  09e8: v_bfe_u32 v18, v16, 8, 4
  09f0: v_mul_legacy_f32_e32 v23, v19, v12
  09f4: v_bfe_u32 v10, v15, 8, 4
  09fc: v_sqrt_f32_e32 v24, v33
  0a00: v_bfe_u32 v12, v14, 8, 4
  0a08: v_bfe_u32 v19, v17, 8, 4
  0a10: v_cmp_ne_u32_e64 s1, 0, v18
  0a18: v_cmp_ne_u32_e32 vcc_lo, 0, v10
  0a1c: v_sqrt_f32_e32 v26, v27
  0a20: v_cmp_lt_f32_e64 s2, v22, v23
  0a28: v_sub_f32_e32 v27, 1.0, v20
  0a2c: v_mul_legacy_f32_e32 v22, v20, v21
  0a30: v_mov_b32_e32 v5, 1.0
  0a34: v_sqrt_f32_e32 v25, v29
  0a38: v_cmp_lt_f32_e64 s0, v24, v23
  0a40: s_and_b32 s3, s1, s2
  0a44: v_cmp_ne_u32_e64 s1, 0, v12
  0a4c: v_mul_legacy_f32_e32 v24, v27, v21
  0a50: v_sub_f32_e32 v21, 1.0, v21
  0a54: s_and_b32 s4, vcc_lo, s0
  0a58: v_cmp_ne_u32_e32 vcc_lo, 0, v19
  0a5c: v_cmp_lt_f32_e64 s0, v26, v23
  0a64: v_cmp_lt_f32_e64 s2, v25, v23
  0a6c: v_cndmask_b32_e64 v23, 0, 1.0, s4
  0a74: v_cndmask_b32_e64 v25, 0, 1.0, s3
  0a7c: s_and_b32 s0, vcc_lo, s0
  0a80: v_mul_legacy_f32_e32 v27, v27, v21
  0a84: s_and_b32 s1, s1, s2
  0a88: v_mul_legacy_f32_e32 v22, v22, v23
  0a8c: v_mul_legacy_f32_e32 v30, v24, v25
  0a90: v_cndmask_b32_e64 v25, 0, 1.0, s0
  0a98: v_mul_legacy_f32_e32 v28, v21, v20
  0a9c: v_cndmask_b32_e64 v23, 0, 1.0, s1
  0aa4: s_mov_b32 s0, exec_lo
  0aa8: v_fma_f32 v21, v27, v25, v30
  0ab0: v_mul_legacy_f32_e32 v25, v27, v25
  0ab4: v_fma_f32 v20, v28, v23, v22
  0abc: v_mul_legacy_f32_e32 v23, v28, v23
  0ac0: v_add_f32_e32 v26, v21, v20
  0ac4: v_mov_b32_e32 v21, 0
  0ac8: v_cmpx_lt_f32_e32 0x38d1b717, v26                    ; 0x38d1b717=0.0001f
  0ad0: s_cbranch_execz 39                                   ; -> L_0b70
  0ad4: v_rcp_f32_e32 v20, v26
  0ad8: v_cvt_f32_ubyte0_e32 v18, v18
  0adc: v_cvt_f32_ubyte0_e32 v19, v19
  0ae0: v_cvt_f32_ubyte0_e32 v16, v16
  0ae4: v_cvt_f32_ubyte0_e32 v27, v10
  0ae8: v_cvt_f32_ubyte0_e32 v17, v17
  0aec: v_cvt_f32_ubyte0_e32 v12, v12
  0af0: v_cvt_f32_ubyte0_e32 v10, v15
  0af4: v_mul_legacy_f32_e32 v16, 0x3b808081, v16            ; 0x3b808081=0.003921569f
  0afc: v_mul_legacy_f32_e32 v21, v20, v30
  0b00: v_mul_legacy_f32_e32 v24, v20, v25
  0b04: v_mul_legacy_f32_e32 v28, v20, v22
  0b08: v_mul_legacy_f32_e32 v16, v16, v16
  0b0c: v_mul_legacy_f32_e32 v15, 0x3b808081, v17            ; 0x3b808081=0.003921569f
  0b14: v_mul_legacy_f32_e32 v18, v18, v21
  0b18: v_mul_legacy_f32_e32 v10, 0x3b808081, v10            ; 0x3b808081=0.003921569f
  0b20: v_mul_legacy_f32_e32 v5, v16, v21
  0b24: v_fmac_f32_e32 v18, v19, v24
  0b28: v_mul_legacy_f32_e32 v19, v20, v23
  0b2c: v_mul_legacy_f32_e32 v7, v10, v10
  0b30: v_fmac_f32_e32 v18, v27, v28
  0b34: v_fmac_f32_e32 v18, v12, v19
  0b38: v_cvt_f32_ubyte0_e32 v12, v14
  0b3c: v_mul_legacy_f32_e32 v14, v15, v15
  0b40: v_add_f32_e32 v15, 1.0, v18
  0b44: v_mul_legacy_f32_e32 v12, 0x3b808081, v12            ; 0x3b808081=0.003921569f
  0b4c: v_fmac_f32_e32 v5, v14, v24
  0b50: v_min_f32_e32 v21, 0, v15
  0b54: v_mul_legacy_f32_e32 v12, v12, v12
  0b58: v_fmac_f32_e32 v5, v7, v28
  0b5c: v_max_f32_e32 v10, 1.0, v21
  0b60: v_fmac_f32_e32 v5, v12, v19
  0b64: v_rcp_f32_e32 v10, v10
  0b68: v_sub_f32_e32 v12, 1.0, v5
  0b6c: v_fmac_f32_e32 v5, v10, v12
L_0b70:
  0b70: s_mov_b32 exec_lo, s82
  0b74: v_or_b32_e32 v43, 2, v39
  0b78: v_or_b32_e32 v12, 3, v39
  0b7c: v_sqrt_f32_e32 v14, v5
  0b80: v_add_f32_e32 v18, 0.5, v21
  0b84: v_mov_b32_e32 v19, 0xff7fffff
  0b8c: image_load v15, [v43,v38], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0b98: image_load v16, [v12,v38], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0ba4: image_load v17, [v43,v13], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0bb0: image_load v13, v[12:13], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0bb8: v_cvt_u32_f32_e32 v18, v18
  0bbc: s_cmp_eq_u32 s91, 0
  0bc0: v_fma_f32 v14, 0x437f0000, v14, 0.5                  ; 0x437f0000=255f
  0bcc: s_cselect_b32 s82, exec_lo, 0
  0bd0: v_min_u32_e32 v18, 15, v18
  0bd4: v_cvt_u32_f32_e32 v20, v14
  0bd8: v_cndmask_b32_e64 v14, 0x7f7fffff, v19, s82
  0be4: v_lshl_or_b32 v21, v18, 8, v20
  0bec: v_mov_b32_e32 v22, v21
  0bf0: v_mov_b32_e32 v23, v21
  0bf4: v_mov_b32_e32 v24, v21
  0bf8: image_store v[21:24], v[1:2], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0c00: s_waitcnt vmcnt(3)
  0c04: v_cmp_eq_f32_e32 vcc_lo, 0, v15
  0c08: v_cndmask_b32_e32 v20, v15, v14, vcc_lo
  0c0c: s_waitcnt vmcnt(2)
  0c10: v_cmp_eq_f32_e32 vcc_lo, 0, v16
  0c14: v_cndmask_b32_e32 v19, v16, v14, vcc_lo
  0c18: v_cmp_gt_f32_e32 vcc_lo, v19, v20
  0c1c: s_and_b32 s0, s82, vcc_lo
  0c20: s_and_saveexec_b32 s0, s0
  0c24: v_mov_b32_e32 v18, 1
  0c28: s_andn2_b32 exec_lo, s0, exec_lo
  0c2c: v_cmp_lt_f32_e32 vcc_lo, v19, v20
  0c30: v_mov_b32_e32 v18, 0
  0c34: s_xor_b32 s1, s82, -1
  0c38: s_and_b32 s1, vcc_lo, s1
  0c3c: s_and_saveexec_b32 s1, s1
  0c40: v_mov_b32_e32 v18, 1
  0c44: v_mov_b32_e32 v20, v19
  0c48: s_mov_b32 exec_lo, s1
  0c4c: v_mov_b32_e32 v19, v20
  0c50: s_mov_b32 exec_lo, s0
  0c54: s_waitcnt vmcnt(1)
  0c58: v_cmp_eq_f32_e32 vcc_lo, 0, v17
  0c5c: v_cndmask_b32_e32 v20, v17, v14, vcc_lo
  0c60: v_cmp_gt_f32_e32 vcc_lo, v20, v19
  0c64: s_and_b32 s0, s82, vcc_lo
  0c68: s_and_saveexec_b32 s0, s0
  0c6c: v_mov_b32_e32 v18, 2
  0c70: s_andn2_b32 exec_lo, s0, exec_lo
  0c74: v_cmp_lt_f32_e32 vcc_lo, v20, v19
  0c78: s_xor_b32 s1, s82, -1
  0c7c: s_and_b32 s1, vcc_lo, s1
  0c80: s_and_saveexec_b32 s1, s1
  0c84: v_mov_b32_e32 v18, 2
  0c88: v_mov_b32_e32 v19, v20
  0c8c: s_mov_b32 exec_lo, s1
  0c90: v_mov_b32_e32 v20, v19
  0c94: s_mov_b32 exec_lo, s0
  0c98: s_waitcnt vmcnt(0)
  0c9c: v_cmp_eq_f32_e32 vcc_lo, 0, v13
  0ca0: v_cndmask_b32_e32 v21, v13, v14, vcc_lo
  0ca4: v_cmp_gt_f32_e32 vcc_lo, v21, v20
  0ca8: s_and_b32 s0, s82, vcc_lo
  0cac: s_and_saveexec_b32 s0, s0
  0cb0: v_mov_b32_e32 v18, 3
  0cb4: s_andn2_b32 exec_lo, s0, exec_lo
  0cb8: v_cmp_lt_f32_e32 vcc_lo, v21, v20
  0cbc: s_xor_b32 s1, s82, -1
  0cc0: s_and_b32 s1, vcc_lo, s1
  0cc4: s_and_saveexec_b32 s1, s1
  0cc8: v_mov_b32_e32 v18, 3
  0ccc: v_mov_b32_e32 v20, v21
  0cd0: s_mov_b32 exec_lo, s1
  0cd4: v_mov_b32_e32 v21, v20
  0cd8: s_mov_b32 exec_lo, s0
  0cdc: v_mov_b32_e32 v27, v38
  0ce0: v_mov_b32_e32 v26, v43
  0ce4: s_mov_b32 s0, exec_lo
  0ce8: v_cmpx_ne_u32_e32 0, v18
  0cec: s_cbranch_execz 17                                   ; -> L_0d34
  0cf0: v_rcp_f32_e64 v22, |v21|
  0cf8: v_mov_b32_e32 v27, v38
  0cfc: v_mov_b32_e32 v26, v43
  0d00: s_mov_b32 s1, exec_lo
  0d04: v_fma_f32 v20, -|v15|, v22, 1.0
  0d0c: v_cmpx_ge_f32_e64 |v20|, v3
  0d14: v_cmp_eq_u32_e32 vcc_lo, 2, v18
  0d18: v_lshrrev_b32_e32 v15, 1, v18
  0d1c: v_and_or_b32 v26, v18, 1, v43
  0d24: v_cndmask_b32_e32 v16, v16, v17, vcc_lo
  0d28: v_cmp_eq_u32_e32 vcc_lo, 3, v18
  0d2c: v_or_b32_e32 v27, v15, v38
  0d30: v_cndmask_b32_e32 v15, v16, v13, vcc_lo
L_0d34:
  0d34: s_mov_b32 exec_lo, s0
  0d38: s_nop 0
  0d3c: s_nop 0
  0d40: image_load v[23:24], v[26:27], s[52:59] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  0d48: v_cvt_f32_u32_e32 v13, v26
  0d4c: v_cvt_f32_u32_e32 v18, v27
  0d50: v_mov_b32_e32 v32, 1.0
  0d54: v_mov_b32_e32 v25, 0
  0d58: v_add_f32_e32 v20, 0.5, v13
  0d5c: v_add_f32_e32 v21, 0.5, v18
  0d60: s_waitcnt vmcnt(0)
  0d64: v_add_f32_e32 v13, v23, v20
  0d68: v_add_f32_e32 v18, v24, v21
  0d6c: v_mul_legacy_f32_e32 v16, s74, v13
  0d70: v_mul_legacy_f32_e32 v17, s75, v18
  0d74: v_fma_f32 v13, v16, 2.0, -1.0
  0d7c: v_fma_f32 v23, v17, 2.0, -1.0
  0d84: v_fma_f32 v24, s75, v18, v17
  0d8c: v_cmp_lt_f32_e64 s0, |v13|, 1.0
  0d94: v_cmp_lt_f32_e64 s1, |v23|, 1.0
  0d9c: s_and_b32 s0, s0, s1
  0da0: s_and_saveexec_b32 s83, s0
  0da4: s_cbranch_execz 0x12f                                ; -> L_1264
  0da8: v_fma_f32 v18, s72, v16, -0.5
  0db0: v_fma_f32 v23, s73, v17, -0.5
  0db8: image_load v22, v[26:27], s[44:51] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  0dc0: s_mov_b32 s3, 0
  0dc4: s_brev_b32 s2, 40
  0dc8: v_floor_f32_e32 v18, v18
  0dcc: v_floor_f32_e32 v23, v23
  0dd0: s_mov_b32 s1, 0xc00000
  0dd8: s_movk_i32 s0, 0x92
  0ddc: v_fma_f32 v29, v42, v16, 0xbe800000                  ; 0xbe800000=-0.25f
  0de8: v_add_f32_e32 v18, 1.0, v18
  0dec: v_add_f32_e32 v19, 1.0, v23
  0df0: v_fma_f32 v23, v40, v17, 0xbe800000                  ; 0xbe800000=-0.25f
  0dfc: s_buffer_load_dwordx16 s[4:19], s[76:79], null
  0e04: v_floor_f32_e32 v16, v29
  0e08: v_mul_legacy_f32_e32 v18, s74, v18
  0e0c: v_mul_legacy_f32_e32 v19, s75, v19
  0e10: v_floor_f32_e32 v17, v23
  0e14: s_buffer_load_dwordx4 s[92:95], s[68:71], 16
  0e1c: v_add_f32_e32 v16, 1.0, v16
  0e20: s_buffer_load_dwordx4 s[96:99], s[68:71], 28
  0e28: image_gather4_lz v[25:28], v[18:19], s[36:43], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0e30: v_rcp_f32_e32 v19, v42
  0e34: v_add_f32_e32 v17, 1.0, v17
  0e38: v_sub_f32_e32 v15, v8, v15
  0e3c: v_add_f32_e32 v21, v21, v21
  0e40: v_sub_f32_e32 v24, 1.0, v24
  0e44: v_rcp_f32_e32 v18, v40
  0e48: s_buffer_load_dwordx4 s[88:91], s[68:71], 40
  0e50: v_add_f32_e32 v20, v20, v20
  0e54: v_fma_f32 v21, -v21, s75, 1.0
  0e5c: v_fract_f32_e32 v23, v23
  0e60: v_mul_legacy_f32_e32 v16, v16, v19
  0e64: v_rcp_f32_e32 v15, v15
  0e68: s_waitcnt lgkmcnt(0)
  0e6c: v_fma_f32 v32, s9, v24, s10
  0e74: v_fma_f32 v20, v20, s74, -1.0
  0e7c: v_mul_legacy_f32_e32 v17, v17, v18
  0e80: v_fma_f32 v37, v21, s93, s94
  0e88: v_fmac_f32_e32 v32, s8, v13
  0e8c: v_fma_f32 v5, v21, s97, s98
  0e94: image_gather4_lz v[16:19], v[16:17], s[28:35], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0e9c: v_mul_legacy_f32_e32 v15, s81, v15
  0ea0: v_fmac_f32_e32 v37, s92, v20
  0ea4: v_fmac_f32_e32 v5, s96, v20
  0ea8: v_fma_f32 v21, v21, s89, s90
  0eb0: v_fmac_f32_e32 v21, s88, v20
  0eb4: s_waitcnt vmcnt(2)
  0eb8: v_lshrrev_b32_e32 v30, 6, v22
  0ebc: v_and_b32_e32 v31, 3, v22
  0ec0: v_and_b32_e32 v22, 7, v22
  0ec4: v_and_b32_e32 v30, 1, v30
  0ec8: v_cmp_eq_u32_e64 s0, 1, v31
  0ed0: v_cmp_eq_u32_e32 vcc_lo, 2, v22
  0ed4: v_fma_f32 v22, s5, v24, s6
  0edc: v_fma_f32 v24, s13, v24, s14
  0ee4: v_cmp_eq_u32_e64 s1, 1, v30
  0eec: s_or_b32 s0, s0, vcc_lo
  0ef0: v_fmac_f32_e32 v22, s4, v13
  0ef4: v_fmac_f32_e32 v24, s12, v13
  0ef8: s_or_b32 vcc_lo, s1, s0
  0efc: v_cndmask_b32_e64 v15, v15, -v15, vcc_lo
  0f04: s_waitcnt vmcnt(1)
  0f08: v_mul_legacy_f32_e64 v6, v32, |v26|
  0f10: v_mul_legacy_f32_e64 v34, v32, |v27|
  0f18: v_mul_legacy_f32_e64 v36, v22, |v26|
  0f20: v_mul_legacy_f32_e64 v26, v24, |v26|
  0f28: v_mul_legacy_f32_e64 v10, v24, |v27|
  0f30: v_fma_f32 v33, v5, |v15|, -v6
  0f38: v_fma_f32 v13, v5, |v15|, -v34
  0f40: v_mul_legacy_f32_e64 v34, v32, |v28|
  0f48: v_mul_legacy_f32_e64 v32, v32, |v25|
  0f50: v_mul_legacy_f32_e64 v6, v22, |v27|
  0f58: v_fma_f32 v20, v37, |v15|, -v36
  0f60: v_add_f32_e32 v33, s17, v33
  0f64: v_fma_f32 v31, v5, |v15|, -v34
  0f6c: v_mul_legacy_f32_e64 v34, v22, |v25|
  0f74: v_mul_legacy_f32_e64 v22, v22, |v28|
  0f7c: v_fma_f32 v35, v37, |v15|, -v6
  0f84: v_fma_f32 v32, v5, |v15|, -v32
  0f8c: v_add_f32_e32 v13, s17, v13
  0f90: v_fma_f32 v30, v37, |v15|, -v34
  0f98: v_fma_f32 v22, v37, |v15|, -v22
  0fa0: v_fma_f32 v27, v21, |v15|, -v10
  0fa8: v_fma_f32 v26, v21, |v15|, -v26
  0fb0: v_mul_legacy_f32_e64 v28, v24, |v28|
  0fb8: v_mul_legacy_f32_e64 v24, v24, |v25|
  0fc0: v_add_f32_e32 v25, s17, v31
  0fc4: v_add_f32_e32 v31, s17, v32
  0fc8: v_add_f32_e32 v32, s16, v35
  0fcc: v_mul_legacy_f32_e32 v34, v13, v13
  0fd0: v_mul_legacy_f32_e64 v13, -s85, v13
  0fd8: v_mul_legacy_f32_e32 v35, v33, v33
  0fdc: v_add_f32_e32 v20, s16, v20
  0fe0: v_mul_legacy_f32_e64 v33, -s85, v33
  0fe8: v_fma_f32 v24, v21, |v15|, -v24
  0ff0: v_fma_f32 v21, v21, |v15|, -v28
  0ff8: v_add_f32_e32 v47, s16, v30
  0ffc: v_mul_legacy_f32_e32 v30, v31, v31
  1000: v_add_f32_e32 v26, s18, v26
  1004: v_fmac_f32_e64 v33, -s84, v20
  100c: v_fmac_f32_e32 v35, v20, v20
  1010: v_mul_legacy_f32_e64 v20, -s85, v31
  1018: v_mul_legacy_f32_e32 v31, v25, v25
  101c: v_add_f32_e32 v22, s16, v22
  1020: v_mul_legacy_f32_e64 v25, -s85, v25
  1028: v_add_f32_e32 v27, s18, v27
  102c: v_fmac_f32_e64 v13, -s84, v32
  1034: v_fmac_f32_e32 v34, v32, v32
  1038: v_cmp_gt_f32_e32 vcc_lo, 0, v15
  103c: v_rcp_f32_e32 v32, s73
  1040: v_mov_b32_e32 v36, 0x41000000                        ; 0x41000000=8f
  1048: v_add_f32_e32 v10, s18, v21
  104c: v_fmac_f32_e64 v25, -s84, v22
  1054: v_fmac_f32_e32 v31, v22, v22
  1058: v_add_f32_e32 v5, s18, v24
  105c: v_fmac_f32_e64 v20, -s84, v47
  1064: v_fmac_f32_e32 v30, v47, v47
  1068: v_fmac_f32_e32 v34, v27, v27
  106c: v_fmac_f32_e64 v13, -s86, v27
  1074: v_fmac_f32_e32 v35, v26, v26
  1078: v_fmac_f32_e64 v33, -s86, v26
  1080: v_mul_legacy_f32_e64 v15, |v15|, s80
  1088: v_cndmask_b32_e32 v22, 0x42400000, v36, vcc_lo       ; 0x42400000=48f
  1090: v_fmac_f32_e64 v34, -v13, v13
  1098: v_fmac_f32_e32 v30, v5, v5
  109c: v_fmac_f32_e64 v35, -v33, v33
  10a4: v_fmac_f32_e64 v20, -s86, v5
  10ac: v_fmac_f32_e32 v31, v10, v10
  10b0: v_fmac_f32_e64 v25, -s86, v10
  10b8: v_mul_legacy_f32_e32 v15, v15, v32
  10bc: v_mul_f32_e32 v21, v0, v22
  10c0: v_fmac_f32_e64 v30, -v20, v20
  10c8: v_sqrt_f32_e32 v22, v34
  10cc: v_fmac_f32_e64 v31, -v25, v25
  10d4: s_waitcnt vmcnt(0)
  10d8: v_bfe_u32 v20, v18, 8, 4
  10e0: v_mul_legacy_f32_e32 v25, v21, v15
  10e4: v_bfe_u32 v13, v17, 8, 4
  10ec: v_sqrt_f32_e32 v24, v35
  10f0: v_bfe_u32 v15, v16, 8, 4
  10f8: v_bfe_u32 v21, v19, 8, 4
  1100: v_cmp_ne_u32_e64 s1, 0, v20
  1108: v_cmp_ne_u32_e32 vcc_lo, 0, v13
  110c: v_sqrt_f32_e32 v26, v30
  1110: v_cmp_lt_f32_e64 s2, v22, v25
  1118: v_fract_f32_e32 v28, v29
  111c: v_sub_f32_e32 v29, 1.0, v23
  1120: v_mov_b32_e32 v32, 1.0
  1124: v_sqrt_f32_e32 v27, v31
  1128: v_cmp_lt_f32_e64 s0, v24, v25
  1130: s_and_b32 s3, s1, s2
  1134: v_cmp_ne_u32_e64 s1, 0, v15
  113c: v_mul_legacy_f32_e32 v22, v23, v28
  1140: v_cmp_lt_f32_e64 s2, v26, v25
  1148: s_and_b32 s4, vcc_lo, s0
  114c: v_cmp_ne_u32_e32 vcc_lo, 0, v21
  1150: v_mul_legacy_f32_e32 v24, v29, v28
  1154: v_cndmask_b32_e64 v26, 0, 1.0, s3
  115c: v_cmp_lt_f32_e64 s0, v27, v25
  1164: v_sub_f32_e32 v28, 1.0, v28
  1168: v_cndmask_b32_e64 v25, 0, 1.0, s4
  1170: s_and_b32 s1, s1, s2
  1174: v_mul_legacy_f32_e32 v26, v24, v26
  1178: s_and_b32 s0, vcc_lo, s0
  117c: v_mul_legacy_f32_e32 v27, v29, v28
  1180: v_cndmask_b32_e64 v5, 0, 1.0, s0
  1188: v_mul_legacy_f32_e32 v22, v22, v25
  118c: v_mul_legacy_f32_e32 v29, v28, v23
  1190: v_cndmask_b32_e64 v24, 0, 1.0, s1
  1198: s_mov_b32 s0, exec_lo
  119c: v_fma_f32 v25, v27, v5, v26
  11a4: v_mul_legacy_f32_e32 v27, v27, v5
  11a8: v_fma_f32 v23, v29, v24, v22
  11b0: v_mul_legacy_f32_e32 v24, v29, v24
  11b4: v_add_f32_e32 v28, v25, v23
  11b8: v_mov_b32_e32 v25, 0
  11bc: v_cmpx_lt_f32_e32 0x38d1b717, v28                    ; 0x38d1b717=0.0001f
  11c4: s_cbranch_execz 39                                   ; -> L_1264
  11c8: v_rcp_f32_e32 v5, v28
  11cc: v_cvt_f32_ubyte0_e32 v20, v20
  11d0: v_cvt_f32_ubyte0_e32 v21, v21
  11d4: v_cvt_f32_ubyte0_e32 v18, v18
  11d8: v_cvt_f32_ubyte0_e32 v13, v13
  11dc: v_cvt_f32_ubyte0_e32 v19, v19
  11e0: v_cvt_f32_ubyte0_e32 v15, v15
  11e4: v_mul_legacy_f32_e32 v18, 0x3b808081, v18            ; 0x3b808081=0.003921569f
  11ec: v_mul_legacy_f32_e32 v25, v5, v26
  11f0: v_mul_legacy_f32_e32 v26, v5, v27
  11f4: v_mul_legacy_f32_e32 v22, v5, v22
  11f8: v_mul_legacy_f32_e32 v18, v18, v18
  11fc: v_mul_legacy_f32_e32 v20, v20, v25
  1200: v_mul_legacy_f32_e32 v32, v18, v25
  1204: v_fmac_f32_e32 v20, v21, v26
  1208: v_mul_legacy_f32_e32 v21, v5, v24
  120c: v_fmac_f32_e32 v20, v13, v22
  1210: v_cvt_f32_ubyte0_e32 v13, v17
  1214: v_mul_legacy_f32_e32 v17, 0x3b808081, v19            ; 0x3b808081=0.003921569f
  121c: v_fmac_f32_e32 v20, v15, v21
  1220: v_cvt_f32_ubyte0_e32 v15, v16
  1224: v_mul_legacy_f32_e32 v13, 0x3b808081, v13            ; 0x3b808081=0.003921569f
  122c: v_mul_legacy_f32_e32 v7, v17, v17
  1230: v_add_f32_e32 v17, 1.0, v20
  1234: v_mul_legacy_f32_e32 v15, 0x3b808081, v15            ; 0x3b808081=0.003921569f
  123c: v_mul_legacy_f32_e32 v13, v13, v13
  1240: v_fmac_f32_e32 v32, v7, v26
  1244: v_min_f32_e32 v25, 0, v17
  1248: v_mul_legacy_f32_e32 v15, v15, v15
  124c: v_fmac_f32_e32 v32, v13, v22
  1250: v_max_f32_e32 v13, 1.0, v25
  1254: v_fmac_f32_e32 v32, v15, v21
  1258: v_rcp_f32_e32 v13, v13
  125c: v_sub_f32_e32 v15, 1.0, v32
  1260: v_fmac_f32_e32 v32, v13, v15
L_1264:
  1264: s_mov_b32 exec_lo, s83
  1268: v_or_b32_e32 v13, 2, v38
  126c: v_or_b32_e32 v38, 3, v38
  1270: v_sqrt_f32_e32 v9, v32
  1274: v_add_f32_e32 v19, 0.5, v25
  1278: image_load v15, [v39,v13], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1284: image_load v17, [v11,v13], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1290: image_load v27, [v39,v38], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  129c: image_load v11, [v11,v38], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  12a8: v_cvt_u32_f32_e32 v19, v19
  12ac: v_fma_f32 v9, 0x437f0000, v9, 0.5                    ; 0x437f0000=255f
  12b8: v_min_u32_e32 v19, 15, v19
  12bc: v_cvt_u32_f32_e32 v9, v9
  12c0: v_lshl_or_b32 v22, v19, 8, v9
  12c8: v_or_b32_e32 v9, 1, v1
  12cc: v_mov_b32_e32 v23, v22
  12d0: v_mov_b32_e32 v24, v22
  12d4: v_mov_b32_e32 v25, v22
  12d8: image_store v[22:25], [v9,v2], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  12e4: s_waitcnt vmcnt(3)
  12e8: v_cmp_eq_f32_e32 vcc_lo, 0, v15
  12ec: v_cndmask_b32_e32 v21, v15, v14, vcc_lo
  12f0: s_waitcnt vmcnt(2)
  12f4: v_cmp_eq_f32_e32 vcc_lo, 0, v17
  12f8: v_cndmask_b32_e32 v20, v17, v14, vcc_lo
  12fc: v_cmp_gt_f32_e32 vcc_lo, v20, v21
  1300: s_and_b32 s0, s82, vcc_lo
  1304: s_and_saveexec_b32 s0, s0
  1308: v_mov_b32_e32 v6, 1
  130c: s_andn2_b32 exec_lo, s0, exec_lo
  1310: v_cmp_lt_f32_e32 vcc_lo, v20, v21
  1314: v_mov_b32_e32 v6, 0
  1318: s_xor_b32 s1, s82, -1
  131c: s_and_b32 s1, vcc_lo, s1
  1320: s_and_saveexec_b32 s1, s1
  1324: v_mov_b32_e32 v6, 1
  1328: v_mov_b32_e32 v21, v20
  132c: s_mov_b32 exec_lo, s1
  1330: v_mov_b32_e32 v20, v21
  1334: s_mov_b32 exec_lo, s0
  1338: s_waitcnt vmcnt(1)
  133c: v_cmp_eq_f32_e32 vcc_lo, 0, v27
  1340: v_cndmask_b32_e32 v21, v27, v14, vcc_lo
  1344: v_cmp_gt_f32_e32 vcc_lo, v21, v20
  1348: s_and_b32 s0, s82, vcc_lo
  134c: s_and_saveexec_b32 s0, s0
  1350: v_mov_b32_e32 v6, 2
  1354: s_andn2_b32 exec_lo, s0, exec_lo
  1358: v_cmp_lt_f32_e32 vcc_lo, v21, v20
  135c: s_xor_b32 s1, s82, -1
  1360: s_and_b32 s1, vcc_lo, s1
  1364: s_and_saveexec_b32 s1, s1
  1368: v_mov_b32_e32 v6, 2
  136c: v_mov_b32_e32 v20, v21
  1370: s_mov_b32 exec_lo, s1
  1374: v_mov_b32_e32 v21, v20
  1378: s_mov_b32 exec_lo, s0
  137c: s_waitcnt vmcnt(0)
  1380: v_cmp_eq_f32_e32 vcc_lo, 0, v11
  1384: v_cndmask_b32_e32 v14, v11, v14, vcc_lo
  1388: v_cmp_gt_f32_e32 vcc_lo, v14, v21
  138c: s_and_b32 s0, s82, vcc_lo
  1390: s_and_saveexec_b32 s0, s0
  1394: v_mov_b32_e32 v6, 3
  1398: s_andn2_b32 exec_lo, s0, exec_lo
  139c: v_cmp_lt_f32_e32 vcc_lo, v14, v21
  13a0: s_xor_b32 s1, s82, -1
  13a4: s_and_b32 s1, vcc_lo, s1
  13a8: s_and_saveexec_b32 s1, s1
  13ac: v_mov_b32_e32 v6, 3
  13b0: v_mov_b32_e32 v21, v14
  13b4: s_mov_b32 exec_lo, s1
  13b8: v_mov_b32_e32 v14, v21
  13bc: s_mov_b32 exec_lo, s0
  13c0: v_mov_b32_e32 v20, v13
  13c4: s_mov_b32 s0, exec_lo
  13c8: v_cmpx_ne_u32_e32 0, v6
  13cc: s_cbranch_execz 16                                   ; -> L_1410
  13d0: v_rcp_f32_e64 v14, |v14|
  13d8: v_mov_b32_e32 v20, v13
  13dc: s_mov_b32 s1, exec_lo
  13e0: v_fma_f32 v14, -|v15|, v14, 1.0
  13e8: v_cmpx_ge_f32_e64 |v14|, v3
  13f0: v_cmp_eq_u32_e32 vcc_lo, 2, v6
  13f4: v_lshrrev_b32_e32 v14, 1, v6
  13f8: v_and_or_b32 v39, v6, 1, v39
  1400: v_cndmask_b32_e32 v16, v17, v27, vcc_lo
  1404: v_cmp_eq_u32_e32 vcc_lo, 3, v6
  1408: v_or_b32_e32 v20, v14, v13
  140c: v_cndmask_b32_e32 v15, v16, v11, vcc_lo
L_1410:
  1410: s_mov_b32 exec_lo, s0
  1414: s_nop 0
  1418: s_nop 0
  141c: image_load v[17:18], [v39,v20], s[52:59] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  1428: v_cvt_f32_u32_e32 v11, v39
  142c: v_cvt_f32_u32_e32 v19, v20
  1430: v_mov_b32_e32 v24, 0
  1434: v_add_f32_e32 v14, 0.5, v11
  1438: v_add_f32_e32 v21, 0.5, v19
  143c: s_waitcnt vmcnt(0)
  1440: v_add_f32_e32 v11, v17, v14
  1444: v_add_f32_e32 v19, v18, v21
  1448: v_mul_legacy_f32_e32 v17, s74, v11
  144c: v_mul_legacy_f32_e32 v18, s75, v19
  1450: v_fma_f32 v37, v17, 2.0, -1.0
  1458: v_fma_f32 v22, v18, 2.0, -1.0
  1460: v_fma_f32 v23, s75, v19, v18
  1468: v_cmp_lt_f32_e64 s0, |v37|, 1.0
  1470: v_cmp_lt_f32_e64 s1, |v22|, 1.0
  1478: v_mov_b32_e32 v22, 1.0
  147c: s_and_b32 s0, s0, s1
  1480: s_and_saveexec_b32 s82, s0
  1484: s_cbranch_execz 0x132                                ; -> L_1950
  1488: v_fma_f32 v19, s72, v17, -0.5
  1490: v_fma_f32 v22, s73, v18, -0.5
  1498: image_load v5, [v39,v20], s[44:51] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  14a4: s_mov_b32 s3, 0
  14a8: s_brev_b32 s2, 40
  14ac: v_floor_f32_e32 v19, v19
  14b0: v_floor_f32_e32 v22, v22
  14b4: s_mov_b32 s1, 0xc00000
  14bc: s_movk_i32 s0, 0x92
  14c0: v_fma_f32 v28, v42, v17, 0xbe800000                  ; 0xbe800000=-0.25f
  14cc: v_add_f32_e32 v19, 1.0, v19
  14d0: v_add_f32_e32 v20, 1.0, v22
  14d4: v_fma_f32 v22, v40, v18, 0xbe800000                  ; 0xbe800000=-0.25f
  14e0: s_buffer_load_dwordx16 s[4:19], s[76:79], null
  14e8: v_floor_f32_e32 v17, v28
  14ec: v_mul_legacy_f32_e32 v19, s74, v19
  14f0: v_mul_legacy_f32_e32 v20, s75, v20
  14f4: v_floor_f32_e32 v18, v22
  14f8: s_buffer_load_dwordx4 s[92:95], s[68:71], 16
  1500: v_add_f32_e32 v17, 1.0, v17
  1504: s_buffer_load_dwordx4 s[96:99], s[68:71], 28
  150c: image_gather4_lz v[24:27], v[19:20], s[36:43], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1514: v_rcp_f32_e32 v20, v42
  1518: v_add_f32_e32 v18, 1.0, v18
  151c: v_sub_f32_e32 v16, v8, v15
  1520: v_add_f32_e32 v21, v21, v21
  1524: v_sub_f32_e32 v23, 1.0, v23
  1528: v_rcp_f32_e32 v19, v40
  152c: s_buffer_load_dwordx4 s[88:91], s[68:71], 40
  1534: v_add_f32_e32 v14, v14, v14
  1538: v_fma_f32 v21, -v21, s75, 1.0
  1540: v_fract_f32_e32 v22, v22
  1544: v_mul_legacy_f32_e32 v17, v17, v20
  1548: v_rcp_f32_e32 v16, v16
  154c: s_waitcnt lgkmcnt(0)
  1550: v_fma_f32 v31, s9, v23, s10
  1558: v_fma_f32 v15, v14, s74, -1.0
  1560: v_fma_f32 v14, s5, v23, s6
  1568: v_mul_legacy_f32_e32 v18, v18, v19
  156c: v_fma_f32 v23, s13, v23, s14
  1574: v_fmac_f32_e32 v31, s8, v37
  1578: v_fmac_f32_e32 v14, s4, v37
  157c: image_gather4_lz v[17:20], v[17:18], s[28:35], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1584: v_mul_legacy_f32_e32 v16, s81, v16
  1588: v_fmac_f32_e32 v23, s12, v37
  158c: s_waitcnt vmcnt(2)
  1590: v_lshrrev_b32_e32 v29, 6, v5
  1594: v_and_b32_e32 v30, 3, v5
  1598: v_and_b32_e32 v5, 7, v5
  159c: v_and_b32_e32 v29, 1, v29
  15a0: v_cmp_eq_u32_e64 s0, 1, v30
  15a8: v_cmp_eq_u32_e32 vcc_lo, 2, v5
  15ac: v_fma_f32 v30, v21, s97, s98
  15b4: v_cmp_eq_u32_e64 s1, 1, v29
  15bc: v_fma_f32 v29, v21, s93, s94
  15c4: s_or_b32 s0, s0, vcc_lo
  15c8: v_fmac_f32_e32 v30, s96, v15
  15cc: v_fma_f32 v21, v21, s89, s90
  15d4: s_or_b32 vcc_lo, s1, s0
  15d8: v_fmac_f32_e32 v29, s92, v15
  15dc: v_cndmask_b32_e64 v16, v16, -v16, vcc_lo
  15e4: s_waitcnt vmcnt(1)
  15e8: v_mul_legacy_f32_e64 v35, v31, |v25|
  15f0: v_mul_legacy_f32_e64 v33, v31, |v26|
  15f8: v_mul_legacy_f32_e64 v34, v14, |v26|
  1600: v_fmac_f32_e32 v21, s88, v15
  1604: v_mul_legacy_f32_e64 v26, v23, |v26|
  160c: v_fma_f32 v32, v30, |v16|, -v35
  1614: v_fma_f32 v11, v30, |v16|, -v33
  161c: v_mul_legacy_f32_e64 v33, v31, |v27|
  1624: v_mul_legacy_f32_e64 v31, v31, |v24|
  162c: v_mul_legacy_f32_e64 v35, v14, |v25|
  1634: v_fma_f32 v34, v29, |v16|, -v34
  163c: v_mul_legacy_f32_e64 v15, v14, |v24|
  1644: v_mul_legacy_f32_e64 v14, v14, |v27|
  164c: v_fma_f32 v31, v30, |v16|, -v31
  1654: v_fma_f32 v5, v29, |v16|, -v35
  165c: v_mul_legacy_f32_e64 v35, v23, |v25|
  1664: v_fma_f32 v30, v30, |v16|, -v33
  166c: v_add_f32_e32 v11, s17, v11
  1670: v_add_f32_e32 v32, s17, v32
  1674: v_fma_f32 v26, v21, |v16|, -v26
  167c: v_fma_f32 v25, v21, |v16|, -v35
  1684: v_fma_f32 v14, v29, |v16|, -v14
  168c: v_fma_f32 v29, v29, |v16|, -v15
  1694: v_mul_legacy_f32_e64 v27, v23, |v27|
  169c: v_mul_legacy_f32_e64 v23, v23, |v24|
  16a4: v_add_f32_e32 v24, s17, v30
  16a8: v_add_f32_e32 v30, s17, v31
  16ac: v_add_f32_e32 v6, s16, v34
  16b0: v_mul_legacy_f32_e32 v33, v11, v11
  16b4: v_mul_legacy_f32_e64 v11, -s85, v11
  16bc: v_mul_legacy_f32_e32 v34, v32, v32
  16c0: v_add_f32_e32 v5, s16, v5
  16c4: v_mul_legacy_f32_e64 v32, -s85, v32
  16cc: v_fma_f32 v23, v21, |v16|, -v23
  16d4: v_fma_f32 v21, v21, |v16|, -v27
  16dc: v_add_f32_e32 v27, s16, v29
  16e0: v_mul_legacy_f32_e32 v29, v30, v30
  16e4: v_add_f32_e32 v25, s18, v25
  16e8: v_fmac_f32_e64 v32, -s84, v5
  16f0: v_fmac_f32_e32 v34, v5, v5
  16f4: v_add_f32_e32 v26, s18, v26
  16f8: v_fmac_f32_e64 v11, -s84, v6
  1700: v_fmac_f32_e32 v33, v6, v6
  1704: v_mul_legacy_f32_e64 v6, -s85, v30
  170c: v_mul_legacy_f32_e32 v30, v24, v24
  1710: v_add_f32_e32 v15, s16, v14
  1714: v_mul_legacy_f32_e64 v24, -s85, v24
  171c: v_cmp_gt_f32_e32 vcc_lo, 0, v16
  1720: v_mov_b32_e32 v35, 0x41000000                        ; 0x41000000=8f
  1728: v_rcp_f32_e32 v31, s73
  172c: v_add_f32_e32 v21, s18, v21
  1730: v_fmac_f32_e64 v24, -s84, v15
  1738: v_fmac_f32_e32 v30, v15, v15
  173c: v_add_f32_e32 v23, s18, v23
  1740: v_fmac_f32_e64 v6, -s84, v27
  1748: v_fmac_f32_e32 v29, v27, v27
  174c: v_fmac_f32_e32 v33, v26, v26
  1750: v_fmac_f32_e64 v11, -s86, v26
  1758: v_fmac_f32_e32 v34, v25, v25
  175c: v_fmac_f32_e64 v32, -s86, v25
  1764: v_cndmask_b32_e32 v14, 0x42400000, v35, vcc_lo       ; 0x42400000=48f
  176c: v_mul_legacy_f32_e64 v16, |v16|, s80
  1774: v_fmac_f32_e64 v33, -v11, v11
  177c: v_fmac_f32_e32 v29, v23, v23
  1780: v_fmac_f32_e64 v6, -s86, v23
  1788: v_fmac_f32_e64 v34, -v32, v32
  1790: v_fmac_f32_e32 v30, v21, v21
  1794: v_fmac_f32_e64 v24, -s86, v21
  179c: v_mul_legacy_f32_e32 v11, v16, v31
  17a0: v_mul_f32_e32 v16, v0, v14
  17a4: v_fmac_f32_e64 v29, -v6, v6
  17ac: v_sqrt_f32_e32 v21, v33
  17b0: v_fmac_f32_e64 v30, -v24, v24
  17b8: s_waitcnt vmcnt(0)
  17bc: v_bfe_u32 v14, v19, 8, 4
  17c4: v_mul_legacy_f32_e32 v24, v16, v11
  17c8: v_bfe_u32 v5, v18, 8, 4
  17d0: v_sqrt_f32_e32 v23, v34
  17d4: v_bfe_u32 v11, v17, 8, 4
  17dc: v_bfe_u32 v16, v20, 8, 4
  17e4: v_cmp_ne_u32_e64 s1, 0, v14
  17ec: v_cmp_ne_u32_e32 vcc_lo, 0, v5
  17f0: v_sqrt_f32_e32 v25, v29
  17f4: v_cmp_lt_f32_e64 s2, v21, v24
  17fc: v_fract_f32_e32 v27, v28
  1800: v_sub_f32_e32 v28, 1.0, v22
  1804: v_sqrt_f32_e32 v26, v30
  1808: v_cmp_lt_f32_e64 s0, v23, v24
  1810: s_and_b32 s3, s1, s2
  1814: v_cmp_ne_u32_e64 s1, 0, v11
  181c: v_mul_legacy_f32_e32 v21, v22, v27
  1820: v_cmp_lt_f32_e64 s2, v25, v24
  1828: s_and_b32 s4, vcc_lo, s0
  182c: v_cmp_ne_u32_e32 vcc_lo, 0, v16
  1830: v_mul_legacy_f32_e32 v23, v28, v27
  1834: v_cndmask_b32_e64 v25, 0, 1.0, s3
  183c: v_cmp_lt_f32_e64 s0, v26, v24
  1844: v_sub_f32_e32 v27, 1.0, v27
  1848: v_cndmask_b32_e64 v24, 0, 1.0, s4
  1850: s_and_b32 s1, s1, s2
  1854: v_mul_legacy_f32_e32 v25, v23, v25
  1858: s_and_b32 s0, vcc_lo, s0
  185c: v_mul_legacy_f32_e32 v26, v28, v27
  1860: v_cndmask_b32_e64 v15, 0, 1.0, s0
  1868: v_mul_legacy_f32_e32 v21, v21, v24
  186c: v_mul_legacy_f32_e32 v28, v27, v22
  1870: v_cndmask_b32_e64 v23, 0, 1.0, s1
  1878: s_mov_b32 s0, exec_lo
  187c: v_fma_f32 v24, v26, v15, v25
  1884: v_mul_legacy_f32_e32 v26, v26, v15
  1888: v_fma_f32 v22, v28, v23, v21
  1890: v_mul_legacy_f32_e32 v23, v28, v23
  1894: v_add_f32_e32 v27, v24, v22
  1898: v_mov_b32_e32 v24, 0
  189c: v_mov_b32_e32 v22, 1.0
  18a0: v_cmpx_lt_f32_e32 0x38d1b717, v27                    ; 0x38d1b717=0.0001f
  18a8: s_cbranch_execz 41                                   ; -> L_1950
  18ac: v_rcp_f32_e32 v28, v27
  18b0: v_cvt_f32_ubyte0_e32 v14, v14
  18b4: v_cvt_f32_ubyte0_e32 v16, v16
  18b8: v_cvt_f32_ubyte0_e32 v19, v19
  18bc: v_cvt_f32_ubyte0_e32 v15, v5
  18c0: v_cvt_f32_ubyte0_e32 v11, v11
  18c4: v_cvt_f32_ubyte0_e32 v5, v18
  18c8: v_mul_legacy_f32_e32 v19, 0x3b808081, v19            ; 0x3b808081=0.003921569f
  18d0: v_mul_legacy_f32_e32 v24, v28, v25
  18d4: v_mul_legacy_f32_e32 v25, v28, v26
  18d8: v_mul_legacy_f32_e32 v21, v28, v21
  18dc: v_mul_legacy_f32_e32 v18, v19, v19
  18e0: v_mul_legacy_f32_e32 v5, 0x3b808081, v5              ; 0x3b808081=0.003921569f
  18e8: v_mul_legacy_f32_e32 v14, v14, v24
  18ec: v_mul_legacy_f32_e32 v22, v18, v24
  18f0: v_fmac_f32_e32 v14, v16, v25
  18f4: v_cvt_f32_ubyte0_e32 v16, v20
  18f8: v_mul_legacy_f32_e32 v20, v28, v23
  18fc: v_fmac_f32_e32 v14, v15, v21
  1900: v_mul_legacy_f32_e32 v16, 0x3b808081, v16            ; 0x3b808081=0.003921569f
  1908: v_mul_legacy_f32_e32 v15, v5, v5
  190c: v_fmac_f32_e32 v14, v11, v20
  1910: v_cvt_f32_ubyte0_e32 v11, v17
  1914: v_mul_legacy_f32_e32 v16, v16, v16
  1918: v_add_f32_e32 v14, 1.0, v14
  191c: v_mul_legacy_f32_e32 v11, 0x3b808081, v11            ; 0x3b808081=0.003921569f
  1924: v_fmac_f32_e32 v22, v16, v25
  1928: v_min_f32_e32 v14, 0, v14
  192c: v_mul_legacy_f32_e32 v11, v11, v11
  1930: v_fmac_f32_e32 v22, v15, v21
  1934: v_max_f32_e32 v5, 1.0, v14
  1938: v_add_f32_e32 v14, 0.5, v14
  193c: v_fmac_f32_e32 v22, v11, v20
  1940: v_rcp_f32_e32 v5, v5
  1944: v_cvt_u32_f32_e32 v24, v14
  1948: v_sub_f32_e32 v11, 1.0, v22
  194c: v_fmac_f32_e32 v22, v5, v11
L_1950:
  1950: s_mov_b32 exec_lo, s82
  1954: s_nop 0
  1958: s_nop 0
  195c: image_load v5, [v43,v13], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1968: image_load v14, v[12:13], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1970: image_load v7, [v43,v38], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  197c: image_load v11, [v12,v38], s[60:67] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1988: v_sqrt_f32_e32 v12, v22
  198c: v_min_u32_e32 v15, 15, v24
  1990: v_or_b32_e32 v2, 1, v2
  1994: v_fma_f32 v12, 0x437f0000, v12, 0.5                  ; 0x437f0000=255f
  19a0: v_cvt_u32_f32_e32 v12, v12
  19a4: v_lshl_or_b32 v17, v15, 8, v12
  19ac: v_mov_b32_e32 v18, v17
  19b0: v_mov_b32_e32 v19, v17
  19b4: v_mov_b32_e32 v20, v17
  19b8: image_store v[17:20], v[1:2], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  19c0: s_waitcnt vmcnt(3)
  19c4: v_cmp_eq_f32_e32 vcc_lo, 0, v5
  19c8: v_cndmask_b32_e32 v15, v5, v4, vcc_lo
  19cc: s_waitcnt vmcnt(2)
  19d0: v_cmp_eq_f32_e32 vcc_lo, 0, v14
  19d4: v_cndmask_b32_e32 v12, v14, v4, vcc_lo
  19d8: v_cmp_gt_f32_e32 vcc_lo, v12, v15
  19dc: s_and_b32 s0, s104, vcc_lo
  19e0: s_and_saveexec_b32 s0, s0
  19e4: v_mov_b32_e32 v1, 1
  19e8: s_andn2_b32 exec_lo, s0, exec_lo
  19ec: v_cmp_lt_f32_e32 vcc_lo, v12, v15
  19f0: v_mov_b32_e32 v1, 0
  19f4: s_xor_b32 s1, s104, -1
  19f8: s_and_b32 s1, vcc_lo, s1
  19fc: s_and_saveexec_b32 s1, s1
  1a00: v_mov_b32_e32 v1, 1
  1a04: v_mov_b32_e32 v15, v12
  1a08: s_mov_b32 exec_lo, s1
  1a0c: v_mov_b32_e32 v12, v15
  1a10: s_mov_b32 exec_lo, s0
  1a14: s_waitcnt vmcnt(1)
  1a18: v_cmp_eq_f32_e32 vcc_lo, 0, v7
  1a1c: v_cndmask_b32_e32 v15, v7, v4, vcc_lo
  1a20: v_cmp_gt_f32_e32 vcc_lo, v15, v12
  1a24: s_and_b32 s0, s104, vcc_lo
  1a28: s_and_saveexec_b32 s0, s0
  1a2c: v_mov_b32_e32 v1, 2
  1a30: s_andn2_b32 exec_lo, s0, exec_lo
  1a34: v_cmp_lt_f32_e32 vcc_lo, v15, v12
  1a38: s_xor_b32 s1, s104, -1
  1a3c: s_and_b32 s1, vcc_lo, s1
  1a40: s_and_saveexec_b32 s1, s1
  1a44: v_mov_b32_e32 v1, 2
  1a48: v_mov_b32_e32 v12, v15
  1a4c: s_mov_b32 exec_lo, s1
  1a50: v_mov_b32_e32 v15, v12
  1a54: s_mov_b32 exec_lo, s0
  1a58: s_waitcnt vmcnt(0)
  1a5c: v_cmp_eq_f32_e32 vcc_lo, 0, v11
  1a60: v_cndmask_b32_e32 v4, v11, v4, vcc_lo
  1a64: v_cmp_gt_f32_e32 vcc_lo, v4, v15
  1a68: s_and_b32 s0, s104, vcc_lo
  1a6c: s_and_saveexec_b32 s0, s0
  1a70: v_mov_b32_e32 v1, 3
  1a74: s_andn2_b32 exec_lo, s0, exec_lo
  1a78: v_cmp_lt_f32_e32 vcc_lo, v4, v15
  1a7c: s_xor_b32 s1, s104, -1
  1a80: s_and_b32 s1, vcc_lo, s1
  1a84: s_and_saveexec_b32 s1, s1
  1a88: v_mov_b32_e32 v1, 3
  1a8c: v_mov_b32_e32 v15, v4
  1a90: s_mov_b32 exec_lo, s1
  1a94: v_mov_b32_e32 v4, v15
  1a98: s_mov_b32 exec_lo, s0
  1a9c: s_mov_b32 s0, exec_lo
  1aa0: v_cmpx_ne_u32_e32 0, v1
  1aa4: s_cbranch_execz 15                                   ; -> L_1ae4
  1aa8: v_rcp_f32_e64 v4, |v4|
  1ab0: s_mov_b32 s1, exec_lo
  1ab4: v_fma_f32 v4, -|v5|, v4, 1.0
  1abc: v_cmpx_ge_f32_e64 |v4|, v3
  1ac4: v_cmp_eq_u32_e32 vcc_lo, 2, v1
  1ac8: v_lshrrev_b32_e32 v3, 1, v1
  1acc: v_and_or_b32 v43, v1, 1, v43
  1ad4: v_cndmask_b32_e32 v4, v14, v7, vcc_lo
  1ad8: v_cmp_eq_u32_e32 vcc_lo, 3, v1
  1adc: v_or_b32_e32 v13, v3, v13
  1ae0: v_cndmask_b32_e32 v5, v4, v11, vcc_lo
L_1ae4:
  1ae4: s_mov_b32 exec_lo, s0
  1ae8: s_nop 0
  1aec: s_nop 0
  1af0: image_load v[10:11], [v43,v13], s[52:59] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  1afc: v_cvt_f32_u32_e32 v4, v13
  1b00: v_cvt_f32_u32_e32 v1, v43
  1b04: v_mov_b32_e32 v16, 0
  1b08: v_add_f32_e32 v4, 0.5, v4
  1b0c: v_add_f32_e32 v3, 0.5, v1
  1b10: s_waitcnt vmcnt(0)
  1b14: v_add_f32_e32 v1, v10, v3
  1b18: v_add_f32_e32 v12, v11, v4
  1b1c: v_mul_legacy_f32_e32 v15, s74, v1
  1b20: v_mul_legacy_f32_e32 v14, s75, v12
  1b24: v_fma_f32 v29, v15, 2.0, -1.0
  1b2c: v_fma_f32 v1, v14, 2.0, -1.0
  1b34: v_fma_f32 v12, s75, v12, v14
  1b3c: v_cmp_lt_f32_e64 s0, |v29|, 1.0
  1b44: v_cmp_lt_f32_e64 s1, |v1|, 1.0
  1b4c: v_mov_b32_e32 v1, 1.0
  1b50: s_and_b32 s0, s0, s1
  1b54: s_and_saveexec_b32 s52, s0
  1b58: s_cbranch_execz 0x133                                ; -> L_2028
  1b5c: v_sub_f32_e32 v1, v8, v5
  1b60: v_fma_f32 v5, s72, v15, -0.5
  1b68: v_fma_f32 v8, s73, v14, -0.5
  1b70: image_load v10, [v43,v13], s[44:51] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  1b7c: v_fma_f32 v18, v40, v14, 0xbe800000                  ; 0xbe800000=-0.25f
  1b88: s_movk_i32 s16, 0x92
  1b8c: v_floor_f32_e32 v5, v5
  1b90: v_floor_f32_e32 v8, v8
  1b94: s_mov_b32 s17, 0xc00000
  1b9c: s_brev_b32 s18, 40
  1ba0: s_mov_b32 s19, 0
  1ba4: v_add_f32_e32 v5, 1.0, v5
  1ba8: v_add_f32_e32 v8, 1.0, v8
  1bac: v_fma_f32 v17, v42, v15, 0xbe800000                  ; 0xbe800000=-0.25f
  1bb8: v_floor_f32_e32 v20, v18
  1bbc: v_rcp_f32_e32 v7, v42
  1bc0: v_mul_legacy_f32_e32 v13, s74, v5
  1bc4: v_mul_legacy_f32_e32 v14, s75, v8
  1bc8: v_floor_f32_e32 v19, v17
  1bcc: v_add_f32_e32 v8, 1.0, v20
  1bd0: v_rcp_f32_e32 v6, v40
  1bd4: v_add_f32_e32 v4, v4, v4
  1bd8: image_gather4_lz v[13:16], v[13:14], s[36:43], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1be0: v_add_f32_e32 v5, 1.0, v19
  1be4: s_buffer_load_dwordx16 s[0:15], s[76:79], null
  1bec: s_buffer_load_dwordx4 s[44:47], s[68:71], 16
  1bf4: s_buffer_load_dwordx4 s[48:51], s[68:71], 28
  1bfc: s_buffer_load_dwordx4 s[36:39], s[68:71], 40
  1c04: v_mul_legacy_f32_e32 v5, v5, v7
  1c08: v_sub_f32_e32 v7, 1.0, v12
  1c0c: v_mul_legacy_f32_e32 v6, v8, v6
  1c10: v_fma_f32 v12, -v4, s75, 1.0
  1c18: v_add_f32_e32 v8, v3, v3
  1c1c: v_fract_f32_e32 v18, v18
  1c20: v_rcp_f32_e32 v1, v1
  1c24: image_gather4_lz v[3:6], v[5:6], s[28:35], s[16:19] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1c2c: v_mov_b32_e32 v21, 0x41000000                        ; 0x41000000=8f
  1c34: v_fma_f32 v27, v8, s74, -1.0
  1c3c: v_sub_f32_e32 v30, 1.0, v18
  1c40: v_rcp_f32_e32 v19, s73
  1c44: s_waitcnt lgkmcnt(0)
  1c48: v_fma_f32 v22, s5, v7, s6
  1c50: v_fma_f32 v23, s1, v7, s2
  1c58: v_fma_f32 v26, s9, v7, s10
  1c60: v_fract_f32_e32 v7, v17
  1c64: v_fma_f32 v37, v12, s49, s50
  1c6c: v_fma_f32 v25, v12, s45, s46
  1c74: v_fma_f32 v41, v12, s37, s38
  1c7c: v_fmac_f32_e32 v23, s0, v29
  1c80: v_sub_f32_e32 v8, 1.0, v7
  1c84: v_fmac_f32_e32 v37, s48, v27
  1c88: v_fmac_f32_e32 v25, s44, v27
  1c8c: v_fmac_f32_e32 v41, s36, v27
  1c90: v_mul_legacy_f32_e32 v27, v18, v7
  1c94: v_mul_legacy_f32_e32 v17, v30, v7
  1c98: v_mul_legacy_f32_e32 v28, v30, v8
  1c9c: v_mul_legacy_f32_e32 v18, v8, v18
  1ca0: v_fmac_f32_e32 v22, s4, v29
  1ca4: v_mul_legacy_f32_e32 v20, s81, v1
  1ca8: v_fmac_f32_e32 v26, s8, v29
  1cac: v_mov_b32_e32 v1, 1.0
  1cb0: s_waitcnt vmcnt(2)
  1cb4: v_lshrrev_b32_e32 v7, 6, v10
  1cb8: v_and_b32_e32 v8, 3, v10
  1cbc: v_and_b32_e32 v10, 7, v10
  1cc0: v_and_b32_e32 v7, 1, v7
  1cc4: v_cmp_eq_u32_e32 vcc_lo, 1, v8
  1cc8: v_cmp_eq_u32_e64 s0, 2, v10
  1cd0: v_cmp_eq_u32_e64 s1, 1, v7
  1cd8: s_or_b32 s0, vcc_lo, s0
  1cdc: s_or_b32 vcc_lo, s1, s0
  1ce0: v_cndmask_b32_e64 v20, v20, -v20, vcc_lo
  1ce8: s_waitcnt vmcnt(1)
  1cec: v_mul_legacy_f32_e64 v31, v22, |v16|
  1cf4: v_mul_legacy_f32_e64 v7, v23, |v16|
  1cfc: v_mul_legacy_f32_e64 v10, v26, |v16|
  1d04: v_mul_legacy_f32_e64 v39, v22, |v15|
  1d0c: v_mul_legacy_f32_e64 v34, v22, |v13|
  1d14: v_fma_f32 v8, v37, |v20|, -v31
  1d1c: v_fma_f32 v7, v25, |v20|, -v7
  1d24: v_fma_f32 v29, v41, |v20|, -v10
  1d2c: v_mul_legacy_f32_e64 v22, v22, |v14|
  1d34: v_mul_legacy_f32_e64 v11, v23, |v15|
  1d3c: v_add_f32_e32 v32, s13, v8
  1d40: v_add_f32_e32 v31, s12, v7
  1d44: v_fma_f32 v16, v37, |v20|, -v39
  1d4c: v_fma_f32 v22, v37, |v20|, -v22
  1d54: v_add_f32_e32 v35, s14, v29
  1d58: v_mul_legacy_f32_e64 v33, -s85, v32
  1d60: v_mul_legacy_f32_e32 v32, v32, v32
  1d64: v_fma_f32 v30, v25, |v20|, -v11
  1d6c: v_mul_legacy_f32_e64 v15, v26, |v15|
  1d74: v_add_f32_e32 v16, s13, v16
  1d78: v_fmac_f32_e64 v33, -s84, v31
  1d80: v_fmac_f32_e32 v32, v31, v31
  1d84: v_mul_legacy_f32_e64 v31, v23, |v13|
  1d8c: v_mul_legacy_f32_e64 v23, v23, |v14|
  1d94: v_mul_legacy_f32_e64 v14, v26, |v14|
  1d9c: v_fmac_f32_e64 v33, -s86, v35
  1da4: v_fmac_f32_e32 v32, v35, v35
  1da8: v_mul_legacy_f32_e64 v35, v26, |v13|
  1db0: v_fma_f32 v23, v25, |v20|, -v23
  1db8: v_add_f32_e32 v22, s13, v22
  1dbc: v_fma_f32 v26, v37, |v20|, -v34
  1dc4: v_fma_f32 v24, v25, |v20|, -v31
  1dcc: v_fma_f32 v15, v41, |v20|, -v15
  1dd4: v_mul_legacy_f32_e64 v29, -s85, v16
  1ddc: v_add_f32_e32 v30, s12, v30
  1de0: v_mul_legacy_f32_e32 v16, v16, v16
  1de4: v_add_f32_e32 v25, s13, v26
  1de8: v_fma_f32 v14, v41, |v20|, -v14
  1df0: v_mul_legacy_f32_e64 v13, -s85, v22
  1df8: v_add_f32_e32 v23, s12, v23
  1dfc: v_mul_legacy_f32_e32 v22, v22, v22
  1e00: v_fma_f32 v12, v41, |v20|, -v35
  1e08: v_mul_legacy_f32_e64 v26, -s85, v25
  1e10: v_add_f32_e32 v24, s12, v24
  1e14: v_mul_legacy_f32_e32 v25, v25, v25
  1e18: v_add_f32_e32 v15, s14, v15
  1e1c: v_fmac_f32_e64 v29, -s84, v30
  1e24: v_fmac_f32_e32 v16, v30, v30
  1e28: v_add_f32_e32 v31, s14, v14
  1e2c: v_fmac_f32_e64 v13, -s84, v23
  1e34: v_fmac_f32_e32 v22, v23, v23
  1e38: v_fmac_f32_e64 v29, -s86, v15
  1e40: v_fmac_f32_e32 v16, v15, v15
  1e44: v_add_f32_e32 v12, s14, v12
  1e48: v_fmac_f32_e64 v26, -s84, v24
  1e50: v_fmac_f32_e32 v25, v24, v24
  1e54: v_fmac_f32_e64 v13, -s86, v31
  1e5c: v_fmac_f32_e32 v22, v31, v31
  1e60: v_cmp_gt_f32_e32 vcc_lo, 0, v20
  1e64: v_fmac_f32_e64 v16, -v29, v29
  1e6c: v_fmac_f32_e64 v26, -s86, v12
  1e74: v_fmac_f32_e32 v25, v12, v12
  1e78: v_mul_legacy_f32_e64 v12, |v20|, s80
  1e80: v_fmac_f32_e64 v22, -v13, v13
  1e88: v_cndmask_b32_e32 v13, 0x42400000, v21, vcc_lo       ; 0x42400000=48f
  1e90: v_fmac_f32_e64 v32, -v33, v33
  1e98: v_fmac_f32_e64 v25, -v26, v26
  1ea0: v_mul_legacy_f32_e32 v12, v12, v19
  1ea4: v_sqrt_f32_e32 v14, v16
  1ea8: v_mul_f32_e32 v19, v0, v13
  1eac: s_waitcnt vmcnt(0)
  1eb0: v_bfe_u32 v11, v5, 8, 4
  1eb8: v_bfe_u32 v8, v4, 8, 4
  1ec0: v_bfe_u32 v10, v6, 8, 4
  1ec8: v_sqrt_f32_e32 v15, v22
  1ecc: v_mul_legacy_f32_e32 v0, v19, v12
  1ed0: v_bfe_u32 v7, v3, 8, 4
  1ed8: v_cmp_ne_u32_e64 s2, 0, v11
  1ee0: v_cmp_ne_u32_e64 s1, 0, v8
  1ee8: v_sqrt_f32_e32 v13, v32
  1eec: v_cmp_lt_f32_e64 s6, v14, v0
  1ef4: v_cmp_ne_u32_e64 s0, 0, v10
  1efc: v_cmp_ne_u32_e32 vcc_lo, 0, v7
  1f00: v_sqrt_f32_e32 v23, v25
  1f04: v_cmp_lt_f32_e64 s5, v15, v0
  1f0c: s_and_b32 s2, s2, s6
  1f10: v_cmp_lt_f32_e64 s4, v13, v0
  1f18: s_and_b32 s1, s1, s5
  1f1c: v_cndmask_b32_e64 v12, 0, 1.0, s1
  1f24: v_cmp_lt_f32_e64 s3, v23, v0
  1f2c: v_cndmask_b32_e64 v0, 0, 1.0, s2
  1f34: s_and_b32 s0, s0, s4
  1f38: v_mul_legacy_f32_e32 v12, v27, v12
  1f3c: v_cndmask_b32_e64 v15, 0, 1.0, s0
  1f44: s_and_b32 s0, vcc_lo, s3
  1f48: v_mul_legacy_f32_e32 v14, v17, v0
  1f4c: v_cndmask_b32_e64 v19, 0, 1.0, s0
  1f54: s_mov_b32 s0, exec_lo
  1f58: v_mul_legacy_f32_e32 v13, v28, v15
  1f5c: v_fma_f32 v15, v28, v15, v14
  1f64: v_fma_f32 v16, v18, v19, v12
  1f6c: v_mul_legacy_f32_e32 v0, v18, v19
  1f70: v_add_f32_e32 v15, v15, v16
  1f74: v_mov_b32_e32 v16, 0
  1f78: v_cmpx_lt_f32_e32 0x38d1b717, v15                    ; 0x38d1b717=0.0001f
  1f80: s_cbranch_execz 41                                   ; -> L_2028
  1f84: v_rcp_f32_e32 v15, v15
  1f88: v_cvt_f32_ubyte0_e32 v11, v11
  1f8c: v_cvt_f32_ubyte0_e32 v10, v10
  1f90: v_cvt_f32_ubyte0_e32 v5, v5
  1f94: v_cvt_f32_ubyte0_e32 v18, v8
  1f98: v_cvt_f32_ubyte0_e32 v6, v6
  1f9c: v_cvt_f32_ubyte0_e32 v1, v4
  1fa0: v_cvt_f32_ubyte0_e32 v3, v3
  1fa4: v_mul_legacy_f32_e32 v5, 0x3b808081, v5              ; 0x3b808081=0.003921569f
  1fac: v_mul_legacy_f32_e32 v14, v15, v14
  1fb0: v_mul_legacy_f32_e32 v13, v15, v13
  1fb4: v_mul_legacy_f32_e32 v12, v15, v12
  1fb8: v_mul_legacy_f32_e32 v0, v15, v0
  1fbc: v_mul_legacy_f32_e32 v4, 0x3b808081, v6              ; 0x3b808081=0.003921569f
  1fc4: v_mul_legacy_f32_e32 v11, v11, v14
  1fc8: v_mul_legacy_f32_e32 v5, v5, v5
  1fcc: v_mul_legacy_f32_e32 v6, 0x3b808081, v1              ; 0x3b808081=0.003921569f
  1fd4: v_mul_legacy_f32_e32 v3, 0x3b808081, v3              ; 0x3b808081=0.003921569f
  1fdc: v_mul_legacy_f32_e32 v4, v4, v4
  1fe0: v_fmac_f32_e32 v11, v10, v13
  1fe4: v_cvt_f32_ubyte0_e32 v10, v7
  1fe8: v_mul_legacy_f32_e32 v1, v5, v14
  1fec: v_mul_legacy_f32_e32 v6, v6, v6
  1ff0: v_mul_legacy_f32_e32 v3, v3, v3
  1ff4: v_fmac_f32_e32 v11, v18, v12
  1ff8: v_fmac_f32_e32 v1, v4, v13
  1ffc: v_fmac_f32_e32 v11, v10, v0
  2000: v_fmac_f32_e32 v1, v6, v12
  2004: v_add_f32_e32 v5, 1.0, v11
  2008: v_fmac_f32_e32 v1, v3, v0
  200c: v_min_f32_e32 v4, 0, v5
  2010: v_sub_f32_e32 v3, 1.0, v1
  2014: v_max_f32_e32 v5, 1.0, v4
  2018: v_add_f32_e32 v4, 0.5, v4
  201c: v_rcp_f32_e32 v0, v5
  2020: v_cvt_u32_f32_e32 v16, v4
  2024: v_fmac_f32_e32 v1, v0, v3
L_2028:
  2028: s_mov_b32 exec_lo, s52
  202c: v_sqrt_f32_e32 v0, v1
  2030: v_min_u32_e32 v1, 15, v16
  2034: v_fma_f32 v0, 0x437f0000, v0, 0.5                    ; 0x437f0000=255f
  2040: v_cvt_u32_f32_e32 v0, v0
  2044: v_lshl_or_b32 v3, v1, 8, v0
  204c: v_mov_b32_e32 v4, v3
  2050: v_mov_b32_e32 v5, v3
  2054: v_mov_b32_e32 v6, v3
  2058: image_store v[3:6], [v9,v2], s[20:27] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_2064:
  2064: s_endpgm
