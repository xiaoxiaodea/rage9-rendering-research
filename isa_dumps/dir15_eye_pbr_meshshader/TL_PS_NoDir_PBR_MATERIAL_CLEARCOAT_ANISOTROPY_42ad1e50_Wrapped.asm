; ============================================================================
; SHADER: TL_PS_NoDir_PBR_MATERIAL_CLEARCOAT_ANISOTROPY_42ad1e50_Wrapped
; STAGE:  PS | WAVE: 32 | CODE: 0xf20..0x5d14 (19956B, header) | INSNS: 3661 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (53 entries):
;   sampler root=immediate_sampler slot= 3 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot=11 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot=20 sgpr=s0  tbl_off=0x000 (  0) reg=  1 stride=0 dw=4
;   sampler root=immediate_sampler slot=10 sgpr=s0  tbl_off=0x000 (  0) reg=  2 stride=0 dw=4
;   sampler root=immediate_sampler slot= 5 sgpr=s0  tbl_off=0x000 (  0) reg=  8 stride=0 dw=4
;   sampler root=immediate_sampler slot=13 sgpr=s0  tbl_off=0x000 (  0) reg= 13 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x038 ( 56) reg= 64 stride=32 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x050 ( 80) reg= 48 stride=8 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0a8 (168) reg= 90 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0b0 (176) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0c0 (192) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0d8 (216) reg= 47 stride=512 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0e8 (232) reg= 23 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x0f0 (240) reg= 55 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x150 (336) reg=  7 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x160 (352) reg= 15 stride=180 dw=4
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x190 (400) reg= 41 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x1b0 (432) reg=120 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x1b8 (440) reg=110 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x1c8 (456) reg= 40 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x1e8 (488) reg= 95 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x218 (536) reg=108 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x248 (584) reg=115 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x298 (664) reg=103 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x2a0 (672) reg= 51 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x2e8 (744) reg= 78 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x2f0 (752) reg=117 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x320 (800) reg= 77 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x370 (880) reg= 59 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x3a0 (928) reg=109 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x3c8 (968) reg=231 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x3e0 (992) reg= 60 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x3e8 (1000) reg=118 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x3f0 (1008) reg= 38 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x420 (1056) reg= 72 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x430 (1072) reg= 43 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x488 (1160) reg=232 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x490 (1168) reg=116 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4c8 (1224) reg= 24 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4d8 (1240) reg=101 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4e0 (1248) reg=111 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x4f0 (1264) reg=119 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x500 (1280) reg= 49 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s8  tbl_off=0x520 (1312) reg=102 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s8  tbl_off=0x588 (1416) reg= 11 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s8  tbl_off=0x590 (1424) reg=  5 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s8  tbl_off=0x5a0 (1440) reg= 13 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x000 (  0) reg= 10 stride=340 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x018 ( 24) reg=227 stride=8 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x020 ( 32) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x048 ( 72) reg=411 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s9  tbl_off=0x050 ( 80) reg= 83 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s9  tbl_off=0x060 ( 96) reg=  0 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=23 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=23 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=22 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot=22 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s8..s8 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s8..s8 base_reg=112 tbl_off=0x008
;   slot= 0 type=table          sgpr=s8..s8 base_reg=113 tbl_off=0x010
;   slot= 0 type=table          sgpr=s8..s8 base_reg=158 tbl_off=0x018
;   slot= 0 type=table          sgpr=s8..s8 base_reg=380 tbl_off=0x020
;   slot= 0 type=table          sgpr=s8..s8 base_reg=4 tbl_off=0x028
;   slot= 0 type=table          sgpr=s8..s8 base_reg=343 tbl_off=0x030
;   slot= 0 type=table          sgpr=s8..s8 base_reg=64 tbl_off=0x038
;   slot= 1 type=table          sgpr=s9..s9 base_reg=10 tbl_off=0x000
;   slot= 1 type=table          sgpr=s9..s9 base_reg=9 tbl_off=0x008
;   slot= 1 type=table          sgpr=s9..s9 base_reg=412 tbl_off=0x010
;   slot= 1 type=table          sgpr=s9..s9 base_reg=227 tbl_off=0x018
;   slot= 1 type=table          sgpr=s9..s9 base_reg=16 tbl_off=0x020
;   slot= 1 type=table          sgpr=s9..s9 base_reg=413 tbl_off=0x028
;   slot= 1 type=table          sgpr=s9..s9 base_reg=86 tbl_off=0x030
;   slot= 1 type=table          sgpr=s9..s9 base_reg=85 tbl_off=0x038
;   slot= 2 type=constants      sgpr=s10..s13 base_reg=500 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s14..s14 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s10, s9
  0008: s_mov_b32 s9, 0
  000c: v_cvt_u32_f32_e32 v78, v3
  0010: s_load_dwordx8 s[0:7], s[8:9], 0x1240
  0018: v_cvt_u32_f32_e32 v77, v2
  001c: s_mov_b32 s11, 0
  0020: s_load_dwordx4 s[72:75], s[8:9], 0x300
  0028: v_lshrrev_b32_e32 v2, 4, v78
  002c: s_load_dwordx8 s[24:31], s[8:9], 0x920
  0034: v_cvt_f32_u32_e32 v74, v78
  0038: v_cvt_f32_u32_e32 v73, v77
  003c: s_mov_b32 s15, 0
  0040: s_waitcnt lgkmcnt(0)
  0044: image_load v[21:24], [v77,v78], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0050: s_load_dwordx4 s[64:67], s[10:11], 0x80
  0058: v_nop
  005c: s_load_dwordx8 s[0:7], s[8:9], 0x6c0
  0064: s_waitcnt lgkmcnt(0)
  0068: s_buffer_load_dwordx4 s[68:71], s[64:67], 68
  0070: s_buffer_load_dwordx2 s[12:13], s[72:75], 0x384
  0078: s_load_dwordx8 s[56:63], s[8:9], 0xfa0
  0080: s_load_dwordx8 s[16:23], s[8:9], 0x7a0
  0088: s_load_dwordx8 s[40:47], s[8:9], 0xbc0
  0090: s_load_dwordx8 s[32:39], s[8:9], 0xf80
  0098: s_load_dwordx8 s[48:55], s[8:9], 0x13c0
  00a0: s_buffer_load_dword s72, s[72:75], 0x70c
  00a8: s_waitcnt lgkmcnt(0)
  00ac: s_add_i32 s13, s13, -1
  00b0: image_load v[8:10], [v77,v78], s[56:63] dmask:0xe dim:SQ_RSRC_IMG_2D unorm
  00bc: image_load v7, [v77,v78], s[0:7] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  00c8: s_add_i32 s12, s12, -1
  00cc: v_min_u32_e32 v3, s13, v2
  00d0: v_min_u32_e32 v2, s12, v77
  00d4: image_load v[27:30], [v77,v78], s[40:47] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  00e0: image_load v35, v[2:3], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00e8: image_load v31, [v77,v78], s[32:39] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  00f4: image_load v[11:14], [v77,v78], s[48:55] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0100: image_load v[2:5], [v77,v78], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  010c: v_nop
  0110: s_buffer_load_dwordx4 s[16:19], s[64:67], 16
  0118: s_buffer_load_dwordx8 s[0:7], s[64:67], 28
  0120: s_waitcnt lgkmcnt(0)
  0124: s_and_b32 s6, s72, 0x200000
  012c: s_cmp_eq_u32 s6, 0
  0130: s_cselect_b32 s72, exec_lo, 0
  0134: s_waitcnt vmcnt(7)
  0138: v_mul_legacy_f32_e32 v15, 0x437f0000, v22            ; 0x437f0000=255f
  0140: v_mul_legacy_f32_e32 v16, 0x437f0000, v23            ; 0x437f0000=255f
  0148: v_mul_legacy_f32_e32 v17, 0x437f0000, v24            ; 0x437f0000=255f
  0150: v_cvt_u32_f32_e32 v15, v15
  0154: v_cvt_u32_f32_e32 v16, v16
  0158: v_lshl_or_b32 v15, v16, 8, v15
  0160: v_cvt_u32_f32_e32 v16, v17
  0164: v_lshl_or_b32 v16, v16, 16, v15
  016c: v_and_b32_e32 v15, 0xfff, v15
  0174: v_bfe_u32 v16, v16, 12, 12
  017c: v_cvt_f32_u32_e32 v15, v15
  0180: v_cvt_f32_u32_e32 v16, v16
  0184: v_fma_f32 v15, 0x3a000801, v15, -1.0                 ; 0x3a000801=0.0004884005f
  0190: v_fma_f32 v16, 0x3a000801, v16, -1.0                 ; 0x3a000801=0.0004884005f
  019c: v_sub_f32_e64 v17, 1.0, |v15|
  01a4: v_cmp_le_f32_e32 vcc_lo, 0, v16
  01a8: v_sub_f32_e64 v22, v17, |v16|
  01b0: v_max_f32_e64 v17, -v22, -v22 clamp
  01b8: s_waitcnt vmcnt(5)
  01bc: v_lshrrev_b32_e32 v24, 3, v7
  01c0: v_mul_legacy_f32_e32 v9, 0x437f0000, v9              ; 0x437f0000=255f
  01c8: v_mul_legacy_f32_e32 v10, 0x437f0000, v10            ; 0x437f0000=255f
  01d0: v_cndmask_b32_e64 v18, v17, -v17, vcc_lo
  01d8: v_cmp_le_f32_e32 vcc_lo, 0, v15
  01dc: s_waitcnt vmcnt(4)
  01e0: v_fma_f32 v34, -v29, v29, 2.0
  01e8: v_mul_legacy_f32_e32 v25, v27, v27
  01ec: v_mul_legacy_f32_e32 v29, v29, v29
  01f0: v_add_f32_e32 v23, v18, v16
  01f4: v_cndmask_b32_e64 v17, v17, -v17, vcc_lo
  01fc: v_add_f32_e32 v16, 0.5, v73
  0200: v_and_b32_e32 v18, 15, v78
  0204: v_cvt_u32_f32_e32 v10, v10
  0208: v_cvt_u32_f32_e32 v9, v9
  020c: v_add_f32_e32 v32, v17, v15
  0210: v_mul_legacy_f32_e32 v17, v23, v23
  0214: v_add_f32_e32 v15, 0.5, v74
  0218: v_add_f32_e32 v20, v16, v16
  021c: v_lshlrev_b32_e64 v18, v18, 1
  0224: v_lshl_or_b32 v6, v10, 8, v9
  022c: v_fmac_f32_e32 v17, v32, v32
  0230: v_add_f32_e32 v19, v15, v15
  0234: v_fma_f32 v39, v20, s70, -1.0
  023c: v_and_b32_e32 v20, 1, v24
  0240: s_waitcnt vmcnt(3)
  0244: v_and_b32_e32 v35, v35, v18
  0248: v_fmac_f32_e32 v17, v22, v22
  024c: v_fma_f32 v19, -v19, s71, 1.0
  0254: v_sub_f32_e32 v24, 1.0, v8
  0258: v_cmp_eq_u32_e32 vcc_lo, 1, v20
  025c: v_mov_b32_e32 v20, 0
  0260: v_rsq_f32_e32 v33, v17
  0264: v_fma_f32 v54, s1, v19, s2
  026c: v_fma_f32 v26, v19, s17, s18
  0274: v_fma_f32 v53, s4, v19, s5
  027c: v_fma_f32 v19, -v27, v27, 2.0
  0284: v_fma_f32 v27, -v28, v28, 2.0
  028c: v_mul_legacy_f32_e32 v28, v28, v28
  0290: v_fmac_f32_e32 v54, s0, v39
  0294: v_fmac_f32_e32 v53, s3, v39
  0298: v_mul_legacy_f32_e32 v19, v25, v19
  029c: v_sub_f32_e32 v25, 1.0, v21
  02a0: v_fmac_f32_e32 v26, s16, v39
  02a4: v_mul_legacy_f32_e32 v17, v29, v34
  02a8: v_mul_legacy_f32_e32 v18, v28, v27
  02ac: s_waitcnt vmcnt(2)
  02b0: v_and_b32_e32 v21, 0x7fffffff, v31
  02b8: v_cndmask_b32_e64 v71, 0, 1.0, vcc_lo
  02c0: v_cmp_ne_u32_e64 s0, 0, v35
  02c8: v_mul_legacy_f32_e32 v8, v33, v22
  02cc: v_mul_legacy_f32_e32 v10, v23, v33
  02d0: v_mul_legacy_f32_e32 v9, v32, v33
  02d4: s_and_b32 s1, exec_lo, s72
  02d8: s_mov_b32 vcc_lo, s1
  02dc: s_cbranch_vccnz 40                                   ; -> L_0380
  02e0: v_and_b32_e32 v20, 7, v7
  02e4: s_mov_b32 s2, exec_lo
  02e8: v_cmpx_eq_u32_e32 2, v20
  02ec: s_cbranch_execz 7                                    ; -> L_030c
  02f0: s_waitcnt vmcnt(0)
  02f4: v_mul_legacy_f32_e32 v5, 0x437f0000, v5              ; 0x437f0000=255f
  02fc: v_cvt_u32_f32_e32 v5, v5
  0300: v_bfe_u32 v5, v5, 7, 1
  0308: v_cvt_f32_ubyte0_e32 v20, v5
L_030c:
  030c: s_andn2_b32 exec_lo, s2, exec_lo
  0310: s_cbranch_execz 26                                   ; -> L_037c
  0314: s_waitcnt vmcnt(0)
  0318: v_and_b32_e32 v5, 3, v7
  031c: v_cmp_eq_u32_e32 vcc_lo, 0, v20
  0320: v_mov_b32_e32 v20, 0
  0324: v_cmp_eq_u32_e64 s1, 1, v5
  032c: s_or_b32 s1, vcc_lo, s1
  0330: s_and_saveexec_b32 s1, s1
  0334: s_cbranch_execz 17                                   ; -> L_037c
  0338: s_load_dwordx4 s[4:7], s[8:9], 0x540
  0340: s_waitcnt lgkmcnt(0)
  0344: buffer_load_dword v5, v6, s[4:7], 0 idxen offset:12
  034c: v_nop
  0350: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  0358: s_waitcnt vmcnt(0)
  035c: v_lshrrev_b32_e32 v5, 16, v5
  0360: s_waitcnt lgkmcnt(0)
  0364: buffer_load_dword v5, v5, s[4:7], 0 idxen offset:24
  036c: s_waitcnt vmcnt(0)
  0370: v_cvt_f32_ubyte0_e32 v5, v5
  0374: v_mul_legacy_f32_e32 v20, 0x3b808081, v5             ; 0x3b808081=0.003921569f
L_037c:
  037c: s_mov_b32 exec_lo, s2
L_0380:
  0380: s_load_dwordx4 s[24:27], s[10:11], 0x180
  0388: s_buffer_load_dwordx8 s[16:23], s[64:67], 28
  0390: v_mov_b32_e32 v72, 0
  0394: s_waitcnt lgkmcnt(0)
  0398: v_sub_f32_e64 v76, s23, s22
  03a0: v_mul_legacy_f32_e64 v75, s23, s22
  03a8: s_waitcnt vmcnt(0)
  03ac: v_fma_f32 v5, v76, v21, s22
  03b4: v_rcp_f32_e32 v5, v5
  03b8: v_mul_legacy_f32_e32 v5, v75, v5
  03bc: v_mul_legacy_f32_e32 v21, v5, v26
  03c0: v_mul_legacy_f32_e32 v22, v5, v54
  03c4: v_mul_legacy_f32_e32 v23, v5, v53
  03c8: s_and_saveexec_b32 s12, s0
  03cc: s_cbranch_execz 70                                   ; -> L_04e8
  03d0: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  03d8: s_buffer_load_dword s13, s[24:27], 0xc8
  03e0: s_waitcnt lgkmcnt(0)
  03e4: s_buffer_load_dword s28, s[0:3], 0x930
  03ec: s_waitcnt lgkmcnt(0)
  03f0: s_mov_b32 null, 0
  03f4: v_cmp_lg_f32_e64 s0, s28, -1.0
  03fc: s_and_b32 vcc_lo, exec_lo, s0
  0400: s_cbranch_vccnz 5                                    ; -> L_0418
  0404: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  040c: s_waitcnt lgkmcnt(0)
  0410: s_buffer_load_dword s28, s[0:3], 0x74c
L_0418:
  0418: s_load_dwordx8 s[0:7], s[8:9], 0x1480
  0420: s_load_dwordx8 s[16:23], s[8:9], 0xa60
  0428: v_mov_b32_e32 v28, 0xc47a0000                        ; 0xc47a0000=-1000f
  0430: s_waitcnt lgkmcnt(0)
  0434: image_load v27, [v77,v78], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0440: image_load v29, [v77,v78], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  044c: s_waitcnt vmcnt(1)
  0450: v_cmp_lt_f32_e32 vcc_lo, 0, v27
  0454: s_waitcnt vmcnt(0)
  0458: s_mov_b32 null, 0
  045c: v_cmp_lt_f32_e64 s0, 0, v29
  0464: s_or_b32 s0, vcc_lo, s0
  0468: s_and_saveexec_b32 s16, s0
  046c: s_cbranch_execz 21                                   ; -> L_04c4
  0470: s_mov_b32 s17, exec_lo
  0474: v_cmpx_gt_f32_e32 v29, v27
  0478: s_cbranch_execz 7                                    ; -> L_0498
  047c: s_load_dwordx4 s[0:3], s[8:9], 0x300
  0484: s_waitcnt lgkmcnt(0)
  0488: s_buffer_load_dword s0, s[0:3], 0x370
  0490: s_waitcnt lgkmcnt(0)
  0494: v_mov_b32_e32 v28, s0
L_0498:
  0498: s_andn2_b32 exec_lo, s17, exec_lo
  049c: s_cbranch_execz 9                                    ; -> L_04c4
  04a0: s_buffer_load_dwordx8 s[0:7], s[64:67], 28
  04a8: s_waitcnt lgkmcnt(0)
  04ac: v_fma_f32 v27, v76, v27, s6
  04b4: v_rcp_f32_e32 v34, v27
  04b8: v_mul_legacy_f32_e32 v27, v75, v34
  04bc: v_fma_f32 v28, v27, v53, -s13
L_04c4:
  04c4: s_mov_b32 exec_lo, s16
  04c8: v_cmp_lg_f32_e32 vcc_lo, 0xc47a0000, v28             ; 0xc47a0000=-1000f
  04d0: v_cndmask_b32_e32 v27, s28, v28, vcc_lo
  04d4: v_sub_f32_e32 v28, s13, v23
  04d8: v_add_f32_e32 v27, v28, v27
  04dc: v_max3_f32 v72, v27, 0, 0x38d1b717                   ; 0x38d1b717=0.0001f
L_04e8:
  04e8: s_mov_b32 exec_lo, s12
  04ec: v_cmp_le_f32_e32 vcc_lo, 0, v8
  04f0: s_mov_b32 s0, 0x3b808081                             ; 0x3b808081=0.003921569f
  04f8: v_mov_b32_e32 v27, v11
  04fc: v_fma_f32 v11, 0x407effff, v11, s0                   ; 0x407effff=3.984375f
  0508: v_fma_f32 v28, 0x3ffeffff, v30, s0                   ; 0x3ffeffff=1.992187f
  0514: v_cndmask_b32_e64 v31, -1.0, 1.0, vcc_lo
  051c: v_fma_f32 v13, v13, 2.0, -1.0
  0524: v_fma_f32 v14, v14, 2.0, -1.0
  052c: v_cvt_u32_f32_e32 v11, v11
  0530: v_cvt_u32_f32_e32 v34, v28
  0534: v_add_f32_e32 v29, v31, v8
  0538: v_mul_legacy_f32_e32 v32, v31, v9
  053c: v_sub_f32_e64 v39, v13, v14 div:2
  0544: v_cvt_f32_u32_e32 v28, v11
  0548: v_cvt_f32_u32_e32 v36, v34
  054c: v_rcp_f32_e32 v29, v29
  0550: v_mul_legacy_f32_e32 v35, v32, v9
  0554: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  055c: v_fmac_f32_e32 v27, 0xbe808081, v28                  ; 0xbe808081=-0.2509804f
  0564: v_add_f32_e64 v28, v13, v14 div:2
  056c: v_fmac_f32_e32 v30, 0xbf008081, v36                  ; 0xbf008081=-0.5019608f
  0574: v_and_b32_e32 v33, 1, v11
  0578: s_buffer_load_dwordx4 s[48:51], s[24:27], 0xc0
  0580: v_mul_legacy_f32_e64 v27, 0x40818618, v27 clamp      ; 0x40818618=4.047619f
  058c: v_and_b32_e32 v13, 2, v11
  0590: v_mul_legacy_f32_e32 v44, v29, v10
  0594: v_fma_f32 v35, v35, v29, -1.0
  059c: v_sub_f32_e64 v29, 1.0, |v28|
  05a4: v_mul_legacy_f32_e64 v14, 0x40008102, v30 clamp      ; 0x40008102=2.007874f
  05b0: v_mul_legacy_f32_e32 v30, v39, v39
  05b4: v_mul_legacy_f32_e32 v27, 0x3f3504f3, v27            ; 0x3f3504f3=0.7071068f
  05bc: v_cmp_eq_u32_e32 vcc_lo, 1, v33
  05c0: v_sub_f32_e64 v29, v29, |v39|
  05c8: v_mul_legacy_f32_e32 v38, v44, v9
  05cc: v_fmac_f32_e32 v30, v28, v28
  05d0: v_fma_f32 v36, -v27, v27, 1.0
  05d8: v_fma_f32 v40, v44, v10, -v31
  05e0: s_waitcnt lgkmcnt(0)
  05e4: s_buffer_load_dwordx4 s[56:59], s[0:3], 0x730
  05ec: s_buffer_load_dword s12, s[0:3], 0x73c
  05f4: v_fmac_f32_e32 v30, v29, v29
  05f8: v_sqrt_f32_e32 v36, v36
  05fc: s_buffer_load_dwordx4 s[52:55], s[0:3], 0x740
  0604: v_mov_b32_e32 v37, 0x3da3d70a                        ; 0x3da3d70a=0.08f
  060c: v_subrev_f32_e32 v79, s49, v22
  0610: v_rsq_f32_e32 v30, v30
  0614: v_cndmask_b32_e32 v33, v27, v36, vcc_lo
  0618: v_cndmask_b32_e32 v27, v36, v27, vcc_lo
  061c: v_cmp_ne_u32_e32 vcc_lo, 0, v34
  0620: v_mul_legacy_f32_e32 v47, v30, v29
  0624: v_mul_legacy_f32_e32 v39, v30, v39
  0628: v_mul_legacy_f32_e32 v46, v30, v28
  062c: v_mul_legacy_f32_e32 v43, v33, v31
  0630: s_waitcnt lgkmcnt(0)
  0634: v_mov_b32_e32 v48, s57
  0638: v_mul_legacy_f32_e32 v29, v47, v9
  063c: v_mul_legacy_f32_e32 v28, v39, v10
  0640: v_mul_legacy_f32_e32 v30, v47, v10
  0644: v_mul_legacy_f32_e32 v11, v46, v31
  0648: v_mul_legacy_f32_e32 v31, v35, v33
  064c: v_fmac_f32_e32 v29, v38, v39
  0650: v_fmac_f32_e32 v28, v46, v32
  0654: v_mul_legacy_f32_e32 v32, v33, v32
  0658: v_mul_legacy_f32_e32 v33, v43, v38
  065c: v_fmac_f32_e32 v30, v40, v39
  0660: v_fmac_f32_e32 v31, v38, v27
  0664: v_fmac_f32_e32 v28, v47, v8
  0668: v_fmac_f32_e32 v32, v27, v10
  066c: v_fmac_f32_e32 v33, v40, v27
  0670: v_fmac_f32_e32 v30, v11, v38
  0674: v_fmac_f32_e32 v29, v35, v46
  0678: v_cndmask_b32_e32 v27, 0x3d23d70a, v37, vcc_lo       ; 0x3d23d70a=0.04f
  0680: v_subrev_f32_e32 v11, s48, v21
  0684: v_mov_b32_e32 v50, s54
  0688: v_mov_b32_e32 v49, s53
  068c: v_mov_b32_e32 v44, s52
  0690: v_mov_b32_e32 v47, s58
  0694: v_mov_b32_e32 v34, s56
  0698: s_and_b32 s0, s12, 8
  069c: s_cmp_eq_u32 s0, 0
  06a0: s_cbranch_scc1 96                                    ; -> L_0824
  06a4: s_load_dwordx4 s[0:3], s[8:9], 0x1680
  06ac: s_movk_i32 s60, 0x92
  06b0: s_mov_b32 s61, 0xc00000
  06b8: s_mov_b32 s62, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  06c0: s_mov_b32 s63, 0
  06c4: s_waitcnt lgkmcnt(0)
  06c8: s_buffer_load_dwordx8 s[0:7], s[0:3], null
  06d0: s_load_dwordx8 s[16:23], s[8:9], 0x860
  06d8: s_load_dwordx8 s[32:39], s[8:9], 0xe80
  06e0: s_load_dwordx8 s[24:31], s[8:9], 0x6e0
  06e8: s_load_dwordx8 s[40:47], s[8:9], 0x1380
  06f0: s_waitcnt lgkmcnt(0)
  06f4: v_rcp_f32_e32 v34, s6
  06f8: v_subrev_f32_e32 v43, s4, v11
  06fc: v_subrev_f32_e32 v38, s5, v79
  0700: v_subrev_f32_e32 v39, s0, v11
  0704: v_subrev_f32_e32 v47, s1, v79
  0708: v_rcp_f32_e32 v36, s2
  070c: v_mul_legacy_f32_e64 v50, s6, 0.5
  0714: v_mul_legacy_f32_e64 v51, s7, 0.5
  071c: v_rcp_f32_e32 v37, s3
  0720: v_mul_legacy_f32_e32 v42, v43, v34
  0724: v_rcp_f32_e32 v35, s7
  0728: v_mul_legacy_f32_e32 v46, v39, v36
  072c: v_fma_f32 v47, -v47, v37, 1.0
  0734: v_rcp_f32_e32 v52, v50
  0738: v_subrev_f32_e32 v50, v50, v11
  073c: v_fma_f32 v43, -v38, v35, 1.0
  0744: v_rcp_f32_e32 v55, v51
  0748: v_subrev_f32_e32 v51, v51, v79
  074c: v_subrev_f32_e32 v50, s4, v50
  0750: image_sample_lz v[34:37], v[42:43], s[32:39], s[60:63] dmask:0xf dim:SQ_RSRC_IMG_2D
  0758: image_sample_lz v[38:41], [v46,v47], s[16:23], s[60:63] dmask:0xf dim:SQ_RSRC_IMG_2D
  0764: image_sample_lz v[42:45], v[42:43], s[40:47], s[60:63] dmask:0xf dim:SQ_RSRC_IMG_2D
  076c: image_sample_lz v[46:49], [v46,v47], s[24:31], s[60:63] dmask:0xf dim:SQ_RSRC_IMG_2D
  0778: v_subrev_f32_e32 v51, s5, v51
  077c: v_mul_legacy_f32_e64 v50, |v50|, v52 clamp
  0784: v_mul_legacy_f32_e64 v51, |v51|, v55 clamp
  078c: v_max_f32_e32 v50, v50, v51
  0790: v_add_f32_e32 v50, 0xbf4ccccd, v50                   ; 0xbf4ccccd=-0.8f
  0798: v_mul_legacy_f32_e64 v50, 0x40a00001, v50 clamp      ; 0x40a00001=5f
  07a4: v_madak_f32 v51, -2.0, v50, 0x40400000               ; 0x40400000=3f
  07ac: v_mul_legacy_f32_e32 v50, v50, v50
  07b0: v_mul_legacy_f32_e32 v50, v50, v51
  07b4: s_waitcnt vmcnt(2)
  07b8: v_sub_f32_e32 v38, v38, v34
  07bc: v_sub_f32_e32 v39, v39, v35
  07c0: v_sub_f32_e32 v40, v40, v36
  07c4: v_sub_f32_e32 v41, v41, v37
  07c8: s_waitcnt vmcnt(0)
  07cc: v_sub_f32_e32 v46, v46, v42
  07d0: v_sub_f32_e32 v47, v47, v43
  07d4: v_sub_f32_e32 v48, v48, v44
  07d8: v_sub_f32_e32 v49, v49, v45
  07dc: v_fmac_f32_e32 v34, v50, v38
  07e0: v_fmac_f32_e32 v37, v50, v41
  07e4: v_fmac_f32_e32 v35, v50, v39
  07e8: v_fmac_f32_e32 v36, v50, v40
  07ec: v_fma_f32 v39, v50, v47, v43
  07f4: v_fma_f32 v40, v50, v49, v45
  07fc: v_fma_f32 v41, v50, v48, v44
  0804: v_fma_f32 v38, v50, v46, v42
  080c: v_mul_legacy_f32_e32 v34, v34, v37
  0810: v_mul_legacy_f32_e32 v48, v35, v37
  0814: v_mul_legacy_f32_e32 v47, v36, v37
  0818: v_mul_legacy_f32_e32 v49, v39, v40
  081c: v_mul_legacy_f32_e32 v44, v38, v40
  0820: v_mul_legacy_f32_e32 v50, v41, v40
L_0824:
  0824: s_and_b32 s0, s12, 40
  0828: s_cmp_lg_u32 s0, 40
  082c: s_cbranch_scc1 6                                     ; -> L_0848
  0830: v_mul_legacy_f32_e32 v34, s56, v34
  0834: v_mul_legacy_f32_e32 v48, s57, v48
  0838: v_mul_legacy_f32_e32 v47, s58, v47
  083c: v_mul_legacy_f32_e32 v44, s52, v44
  0840: v_mul_legacy_f32_e32 v49, s53, v49
  0844: v_mul_legacy_f32_e32 v50, s54, v50
L_0848:
  0848: s_and_b32 s0, s12, 16
  084c: s_cmp_eq_u32 s0, 0
  0850: s_cbranch_scc1 18                                    ; -> L_089c
  0854: s_load_dwordx4 s[0:3], s[8:9], 0x1620
  085c: s_waitcnt lgkmcnt(0)
  0860: s_buffer_load_dwordx8 s[0:7], s[0:3], 0x700
  0868: s_waitcnt lgkmcnt(0)
  086c: v_sub_f32_e32 v35, s0, v34
  0870: v_sub_f32_e32 v43, s1, v48
  0874: v_sub_f32_e32 v37, s2, v47
  0878: v_sub_f32_e32 v38, s4, v44
  087c: v_sub_f32_e32 v39, s5, v49
  0880: v_sub_f32_e32 v40, s6, v50
  0884: v_fmac_f32_e32 v34, s3, v35
  0888: v_fmac_f32_e32 v48, s3, v43
  088c: v_fmac_f32_e32 v47, s3, v37
  0890: v_fmac_f32_e32 v44, s3, v38
  0894: v_fmac_f32_e32 v49, s3, v39
  0898: v_fmac_f32_e32 v50, s3, v40
L_089c:
  089c: v_mul_legacy_f32_e32 v35, 0x41700000, v4             ; 0x41700000=15f
  08a4: s_load_dwordx4 s[16:19], s[8:9], 0x300
  08ac: s_load_dwordx8 s[0:7], s[8:9], 0xba0
  08b4: s_mov_b32 s12, 0x3d700000                            ; 0x3d700000=0.05859375f
  08bc: s_mov_b32 s31, 0
  08c0: v_max_f32_e32 v35, 0, v35
  08c4: v_fma_f32 v36, v2, s12, 0x3b000000                   ; 0x3b000000=0.001953125f
  08d0: s_mov_b32 s12, 0x3f700000                            ; 0x3f700000=0.9375f
  08d8: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  08e0: v_fma_f32 v41, v3, s12, 0x3d000000                   ; 0x3d000000=0.03125f
  08ec: v_floor_f32_e32 v37, v35
  08f0: v_mov_b32_e32 v40, v36
  08f4: s_mov_b32 s29, 0xc00000
  08fc: s_movk_i32 s28, 0x92
  0900: v_mul_legacy_f32_e32 v43, v54, v54
  0904: v_add_f32_e32 v39, 1.0, v37
  0908: v_fmac_f32_e32 v40, 0x3d800000, v37                  ; 0x3d800000=0.0625f
  0910: v_mul_legacy_f32_e32 v37, v33, v9
  0914: v_cmp_ne_u32_e32 vcc_lo, 0, v13
  0918: v_fmac_f32_e32 v43, v26, v26
  091c: v_fmac_f32_e32 v36, 0x3d800000, v39                  ; 0x3d800000=0.0625f
  0924: v_mul_legacy_f32_e32 v39, v31, v8
  0928: s_waitcnt lgkmcnt(0)
  092c: image_sample_lz v[55:57], v[40:41], s[0:7], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0934: v_fract_f32_e32 v35, v35
  0938: v_fmac_f32_e32 v43, v53, v53
  093c: image_sample_lz v[61:63], [v36,v41], s[0:7], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0948: v_fma_f32 v36, v32, v9, -v39
  0950: v_mul_legacy_f32_e32 v39, v32, v10
  0954: v_mov_b32_e32 v41, 0xbf4ccccd                        ; 0xbf4ccccd=-0.8f
  095c: v_fma_f32 v40, v31, v10, -v37
  0964: s_mov_b32 s0, 0xbf733333                             ; 0xbf733333=-0.95f
  096c: v_rsq_f32_e32 v58, v43
  0970: v_fma_f32 v38, v33, v8, -v39
  0978: v_mul_legacy_f32_e32 v39, v36, v36
  097c: v_cndmask_b32_e32 v13, 0x3f4ccccd, v41, vcc_lo       ; 0x3f4ccccd=0.8f
  0984: v_max_f32_e32 v48, v49, v48
  0988: v_subrev_f32_e32 v80, s50, v23
  098c: v_max_f32_e32 v47, v50, v47
  0990: v_fmac_f32_e32 v39, v38, v38
  0994: v_med3_f32 v13, v13, s0, 0x3f733333                  ; 0x3f733333=0.95f
  09a0: s_buffer_load_dword s32, s[16:19], 0x5f0
  09a8: v_mul_legacy_f32_e32 v37, v58, v53
  09ac: v_mul_legacy_f32_e32 v42, v58, v54
  09b0: v_fmac_f32_e32 v39, v40, v40
  09b4: v_mul_legacy_f32_e32 v60, v13, v24
  09b8: v_mul_legacy_f32_e32 v43, v58, v26
  09bc: s_buffer_load_dwordx4 s[0:3], s[16:19], 0x634
  09c4: v_max_f32_e32 v49, v44, v34
  09c8: v_rsq_f32_e32 v39, v39
  09cc: v_cmp_gt_f32_e32 vcc_lo, 0, v60
  09d0: v_mul_legacy_f32_e32 v36, v39, v36
  09d4: v_mul_legacy_f32_e32 v41, v39, v38
  09d8: v_mul_legacy_f32_e32 v40, v39, v40
  09dc: v_cndmask_b32_e32 v13, v36, v33, vcc_lo
  09e0: v_cndmask_b32_e32 v38, v41, v31, vcc_lo
  09e4: v_cndmask_b32_e32 v39, v40, v32, vcc_lo
  09e8: v_mul_legacy_f32_e32 v45, v13, v37
  09ec: v_mul_legacy_f32_e32 v46, v38, v42
  09f0: v_mul_legacy_f32_e32 v51, v39, v43
  09f4: v_fma_f32 v45, v39, v42, -v45
  09fc: v_fma_f32 v46, v13, v43, -v46
  0a04: v_fma_f32 v51, v38, v37, -v51
  0a0c: v_fma_f32 v52, -v45, v39, -v10
  0a14: v_fmac_f32_e32 v52, v46, v38
  0a18: v_fma_f32 v46, -v46, v13, -v9
  0a20: v_fma_f32 v38, -v51, v38, -v8
  0a28: v_fmac_f32_e32 v46, v51, v39
  0a2c: v_fma_f32 v39, |v60|, v52, v10
  0a34: v_fmac_f32_e32 v38, v45, v13
  0a38: v_mul_legacy_f32_e32 v51, v42, v10
  0a3c: v_fma_f32 v45, |v60|, v46, v9
  0a44: v_mul_legacy_f32_e32 v13, v39, v39
  0a48: v_fma_f32 v38, |v60|, v38, v8
  0a50: v_fma_f32 v65, v43, v9, v51
  0a58: v_fma_f32 v68, -v43, v9, -v51
  0a60: v_fmac_f32_e32 v13, v45, v45
  0a64: v_fmac_f32_e64 v65, v37, v8 mul:2
  0a6c: v_fmac_f32_e64 v68, -v37, v8
  0a74: v_fmac_f32_e32 v13, v38, v38
  0a78: v_mul_legacy_f32_e32 v69, v65, v10
  0a7c: v_max_f32_e64 v34, 0x38d1b717, |v68|                 ; 0x38d1b717=0.0001f
  0a88: v_rsq_f32_e32 v46, v13
  0a8c: s_waitcnt lgkmcnt(0)
  0a90: v_add_f32_e64 v13, v25, s0 clamp
  0a98: s_mov_b32 s0, exec_lo
  0a9c: v_sub_f32_e32 v52, s1, v13
  0aa0: v_mul_legacy_f32_e32 v25, v39, v46
  0aa4: v_mul_legacy_f32_e32 v39, v42, v30
  0aa8: v_mul_legacy_f32_e32 v59, v45, v46
  0aac: v_fmac_f32_e32 v13, s2, v52
  0ab0: v_mul_legacy_f32_e32 v52, v38, v46
  0ab4: v_mul_legacy_f32_e32 v64, v42, v25
  0ab8: v_fma_f32 v66, v43, v29, v39
  0ac0: v_fma_f32 v67, -v43, v29, -v39
  0ac8: v_mul_legacy_f32_e32 v38, 0x41840000, v18            ; 0x41840000=16.5f
  0ad0: v_mul_legacy_f32_e32 v45, v42, v33
  0ad4: v_fmac_f32_e32 v64, v43, v59
  0ad8: v_mul_legacy_f32_e32 v46, v42, v36
  0adc: v_fmac_f32_e64 v66, v37, v28 mul:2
  0ae4: v_max_f32_e32 v51, v13, v12
  0ae8: v_fmac_f32_e32 v38, 0x41840000, v19                  ; 0x41840000=16.5f
  0af0: v_fmac_f32_e64 v64, v37, v52 mul:2
  0af8: v_mul_legacy_f32_e32 v39, v14, v24
  0afc: v_fma_f32 v45, -v43, v31, -v45
  0b04: v_fma_f32 v46, -v43, v41, -v46
  0b0c: v_mul_legacy_f32_e32 v24, v65, v9
  0b10: v_mul_legacy_f32_e32 v14, v65, v8
  0b14: v_sub_f32_e32 v81, v51, v13
  0b18: v_fmac_f32_e64 v67, -v37, v28
  0b20: v_mul_legacy_f32_e32 v70, v66, v30
  0b24: v_mul_legacy_f32_e32 v65, v66, v29
  0b28: v_mul_legacy_f32_e32 v66, v66, v28
  0b2c: v_mul_legacy_f32_e32 v82, v25, v64
  0b30: v_mul_legacy_f32_e32 v59, v59, v64
  0b34: v_mul_legacy_f32_e32 v64, v52, v64
  0b38: v_fmac_f32_e64 v38, 0x41840000, v17 clamp            ; 0x41840000=16.5f
  0b44: v_fmac_f32_e64 v45, -v37, v32
  0b4c: v_fmac_f32_e64 v46, -v37, v40
  0b54: v_fma_f32 v50, v58, v53, -v66
  0b5c: v_fma_f32 v14, v58, v53, -v14
  0b64: v_fma_f32 v51, v58, v54, -v70
  0b6c: v_fma_f32 v25, v58, v54, -v69
  0b74: v_fma_f32 v52, v58, v26, -v65
  0b7c: v_fma_f32 v24, v58, v26, -v24
  0b84: v_med3_f32 v44, v67, 0x38d1b717, 1.0                 ; 0x38d1b717=0.0001f
  0b90: v_fmac_f32_e32 v13, v81, v39
  0b94: v_fma_f32 v53, v58, v53, -v64
  0b9c: v_fma_f32 v54, v58, v54, -v82
  0ba4: s_waitcnt vmcnt(0)
  0ba8: v_sub_f32_e32 v62, v62, v56
  0bac: v_sub_f32_e32 v61, v61, v55
  0bb0: v_sub_f32_e32 v63, v63, v57
  0bb4: v_fma_f32 v62, v62, v35, v56
  0bbc: v_fma_f32 v61, v61, v35, v55
  0bc4: v_fma_f32 v56, v63, v35, v57
  0bcc: v_fma_f32 v55, v58, v26, -v59
  0bd4: v_mov_b32_e32 v35, 0
  0bd8: v_mul_legacy_f32_e32 v57, 0x3ea2f983, v62            ; 0x3ea2f983=0.3183099f
  0be0: v_mul_legacy_f32_e32 v58, 0x3ea2f983, v61            ; 0x3ea2f983=0.3183099f
  0be8: v_mul_legacy_f32_e32 v56, 0x3ea2f983, v56            ; 0x3ea2f983=0.3183099f
  0bf0: v_cmpx_lt_f32_e32 0, v39
  0bf4: s_cbranch_execz 24                                   ; -> L_0c58
  0bf8: s_add_i32 s1, s32, 18
  0bfc: v_cvt_i32_f32_e32 v35, v15
  0c00: s_and_b32 s1, s1, 63
  0c04: v_cvt_i32_f32_e32 v59, v16
  0c08: v_cvt_f32_ubyte0_e32 v26, s1
  0c0c: v_cvt_f32_i32_e32 v35, v35
  0c10: v_cvt_f32_i32_e32 v59, v59
  0c14: v_mul_legacy_f32_e32 v26, 0x40b2d2d8, v26            ; 0x40b2d2d8=5.588238f
  0c1c: v_add_f32_e32 v35, v26, v35
  0c20: v_add_f32_e32 v26, v26, v59
  0c24: v_mul_legacy_f32_e32 v35, 0x3bbf4590, v35            ; 0x3bbf4590=0.00583715f
  0c2c: v_fmac_f32_e32 v35, 0x3d897143, v26                  ; 0x3d897143=0.06711056f
  0c34: v_fract_f32_e32 v26, v35
  0c38: v_add_f32_e64 v35, v39, v39 clamp
  0c40: v_mul_legacy_f32_e32 v26, 0x4253ee82, v26            ; 0x4253ee82=52.98292f
  0c48: v_fract_f32_e32 v26, v26
  0c4c: v_cmp_lt_f32_e32 vcc_lo, v26, v35
  0c50: v_cndmask_b32_e64 v35, 0, 2, vcc_lo
L_0c58:
  0c58: s_mov_b32 exec_lo, s0
  0c5c: v_sqrt_f32_e32 v26, v27
  0c60: v_mul_legacy_f32_e32 v63, v13, v13
  0c64: v_add_f32_e32 v59, 1.0, v60
  0c68: v_sub_f32_e32 v60, 1.0, v60
  0c6c: v_mul_legacy_f32_e32 v64, v12, v12
  0c70: v_sqrt_f32_e32 v66, v19
  0c74: v_max_f32_e32 v63, 0x3a83126f, v63                   ; 0x3a83126f=0.001f
  0c7c: v_mul_legacy_f32_e32 v61, v34, v34
  0c80: v_add_f32_e32 v88, 0xbda3d70a, v12                   ; 0xbda3d70a=-0.08f
  0c88: v_max_f32_e32 v64, 0x3a83126f, v64                   ; 0x3a83126f=0.001f
  0c90: v_sub_f32_e32 v62, 1.0, v26
  0c94: v_add_f32_e32 v67, 1.0, v26
  0c98: v_sqrt_f32_e32 v68, v18
  0c9c: v_mul_legacy_f32_e32 v70, v63, v59
  0ca0: v_mul_legacy_f32_e32 v82, v63, v60
  0ca4: v_mul_legacy_f32_e32 v83, v64, v64
  0ca8: v_fma_f32 v84, -v64, v64, 1.0
  0cb0: v_rcp_f32_e32 v65, v62
  0cb4: v_mul_legacy_f32_e32 v62, v44, v44
  0cb8: s_mov_b32 s0, exec_lo
  0cbc: v_sqrt_f32_e32 v69, v17
  0cc0: v_fmac_f32_e32 v83, v62, v84
  0cc4: v_fma_f32 v81, -v67, v65, 1.0
  0ccc: v_fma_f32 v67, v67, v65, 1.0
  0cd4: v_max_f32_e32 v65, 0x3a83126f, v70                   ; 0x3a83126f=0.001f
  0cdc: v_fma_f32 v85, v68, v67, v81
  0ce4: v_fma_f32 v68, v68, v81, v67
  0cec: v_fma_f32 v70, v67, v66, v81
  0cf4: v_fma_f32 v87, v81, v66, v67
  0cfc: v_fma_f32 v86, v69, v67, v81
  0d04: v_fmac_f32_e32 v67, v69, v81
  0d08: v_max_f32_e32 v66, 0x3a83126f, v82                   ; 0x3a83126f=0.001f
  0d10: v_mul_legacy_f32_e32 v69, v65, v45
  0d14: v_rcp_f32_e32 v81, v87
  0d18: v_add_f32_e32 v87, 0xbda3d70a, v13                   ; 0xbda3d70a=-0.08f
  0d20: v_mul_legacy_f32_e32 v82, v66, v46
  0d24: v_fma_f32 v69, v69, v69, v61
  0d2c: v_rcp_f32_e32 v68, v68
  0d30: v_fmac_f32_e32 v69, v82, v82
  0d34: v_rcp_f32_e32 v67, v67
  0d38: v_mul_legacy_f32_e64 v70, v70, v81 clamp
  0d40: v_mul_legacy_f32_e64 v81, v85, v68 clamp
  0d48: v_sqrt_f32_e32 v68, v69
  0d4c: v_mul_legacy_f32_e64 v69, 0x3f8b2164, v87 clamp      ; 0x3f8b2164=1.086957f
  0d58: v_mul_legacy_f32_e64 v82, v86, v67 clamp
  0d60: v_fma_f32 v81, v81, v81, -v18
  0d68: v_sqrt_f32_e32 v67, v83
  0d6c: v_fma_f32 v83, v70, v70, -v19
  0d74: v_mul_legacy_f32_e64 v70, 0x3f8b2164, v88 clamp      ; 0x3f8b2164=1.086957f
  0d80: v_fma_f32 v82, v82, v82, -v17
  0d88: v_fmac_f32_e32 v18, v81, v39
  0d8c: v_fmac_f32_e32 v19, v83, v39
  0d90: v_fmac_f32_e32 v17, v82, v39
  0d94: v_cmpx_lt_f32_e32 0, v72
  0d98: s_cbranch_execz 54                                   ; -> L_0e74
  0d9c: v_sqrt_f32_e32 v27, v19
  0da0: s_mov_b32 s1, 0x40151eb8                             ; 0x40151eb8=2.33f
  0da8: v_fma_f32 v85, 0xbea8f5c4, v26, s1                   ; 0xbea8f5c4=-0.33f
  0db4: v_sqrt_f32_e32 v72, v18
  0db8: v_sqrt_f32_e32 v81, v17
  0dbc: v_fma_f32 v82, 0xbea8f5c4, v27, s1                   ; 0xbea8f5c4=-0.33f
  0dc8: v_fma_f32 v83, 0xbea8f5c4, v72, s1                   ; 0xbea8f5c4=-0.33f
  0dd4: v_rcp_f32_e32 v82, v82
  0dd8: v_fma_f32 v84, 0xbea8f5c4, v81, s1                   ; 0xbea8f5c4=-0.33f
  0de4: v_rcp_f32_e32 v83, v83
  0de8: s_mov_b32 s1, 0xbea8f5c4                             ; 0xbea8f5c4=-0.33f
  0df0: v_fma_f32 v27, 0x40151eb8, v27, s1                   ; 0x40151eb8=2.33f
  0dfc: v_fma_f32 v72, 0x40151eb8, v72, s1                   ; 0x40151eb8=2.33f
  0e08: v_rcp_f32_e32 v84, v84
  0e0c: v_fma_f32 v81, 0x40151eb8, v81, s1                   ; 0x40151eb8=2.33f
  0e18: v_fma_f32 v26, 0x40151eb8, v26, s1                   ; 0x40151eb8=2.33f
  0e24: v_mul_legacy_f32_e64 v27, v27, v82 clamp
  0e2c: v_sub_f32_e32 v82, 1.0, v39
  0e30: v_rcp_f32_e32 v85, v85
  0e34: v_mul_legacy_f32_e64 v72, v72, v83 clamp
  0e3c: v_fma_f32 v83, v27, v27, -v19
  0e44: v_mul_legacy_f32_e64 v81, v81, v84 clamp
  0e4c: v_fma_f32 v72, v72, v72, -v18
  0e54: v_fmac_f32_e32 v19, v83, v82
  0e58: v_fma_f32 v81, v81, v81, -v17
  0e60: v_mul_legacy_f32_e64 v26, v26, v85 clamp
  0e68: v_fmac_f32_e32 v18, v72, v82
  0e6c: v_fmac_f32_e32 v17, v81, v82
  0e70: v_mul_legacy_f32_e32 v27, v26, v26
L_0e74:
  0e74: s_mov_b32 exec_lo, s0
  0e78: v_cmp_eq_u32_e64 s0, 0xffff, v6
  0e84: v_mov_b32_e32 v26, 0
  0e88: s_mov_b32 s1, exec_lo
  0e8c: v_cmpx_ne_u32_e32 0xffff, v6
  0e94: s_cbranch_execz 27                                   ; -> L_0f04
  0e98: s_load_dwordx4 s[4:7], s[8:9], 0x540
  0ea0: s_mov_b32 s2, exec_lo
  0ea4: s_waitcnt lgkmcnt(0)
  0ea8: buffer_load_dword v26, v6, s[4:7], 0 idxen offset:12
  0eb0: v_nop
  0eb4: s_load_dwordx4 s[4:7], s[8:9], 0xe0
  0ebc: s_waitcnt vmcnt(0)
  0ec0: v_lshrrev_b32_e32 v26, 16, v26
  0ec4: s_waitcnt lgkmcnt(0)
  0ec8: buffer_load_dword v26, v26, s[4:7], 0 idxen offset:4
  0ed0: s_waitcnt vmcnt(0)
  0ed4: v_lshrrev_b32_e32 v26, 2, v26
  0ed8: v_and_b32_e32 v72, 1, v26
  0edc: v_mov_b32_e32 v26, 0
  0ee0: v_cmpx_eq_u32_e32 1, v72
  0ee4: s_cbranch_execz 7                                    ; -> L_0f04
  0ee8: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0ef0: s_waitcnt lgkmcnt(0)
  0ef4: s_buffer_load_dword s3, s[4:7], 0x1ec
  0efc: s_waitcnt lgkmcnt(0)
  0f00: v_mov_b32_e32 v26, s3
L_0f04:
  0f04: s_mov_b32 exec_lo, s1
  0f08: s_load_dwordx8 s[16:23], s[8:9], 0x1400
  0f10: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  0f18: v_mov_b32_e32 v72, 0
  0f1c: v_mov_b32_e32 v89, v72
  0f20: s_waitcnt lgkmcnt(0)
  0f24: image_load v81, [v77,v78], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0f30: s_buffer_load_dwordx2 s[12:13], s[4:7], 0x1d8
  0f38: s_waitcnt lgkmcnt(0)
  0f3c: v_cmp_le_f32_e64 s1, s13, 0
  0f44: v_cmp_le_f32_e64 s2, s12, 0
  0f4c: s_and_b32 s1, s2, s1
  0f50: s_and_b32 vcc_lo, exec_lo, s1
  0f54: s_waitcnt vmcnt(0)
  0f58: v_max_f32_e32 v71, v71, v81
  0f5c: s_cbranch_vccnz 0x273                                ; -> L_192c
  0f60: s_load_dwordx8 s[16:23], s[10:11], 0x120
  0f68: v_add_f32_e32 v72, 1.0, v73
  0f6c: v_add_f32_e32 v81, 1.0, v74
  0f70: s_movk_i32 s28, 0x92
  0f74: s_mov_b32 s29, 0xc00000
  0f7c: s_mov_b32 s30, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0f84: v_mul_legacy_f32_e32 v72, s70, v72
  0f88: v_mul_legacy_f32_e32 v81, s71, v81
  0f8c: s_mov_b32 s31, 0
  0f90: s_waitcnt lgkmcnt(0)
  0f94: image_gather4_lz v[90:93], [v72,v81], s[16:23], s[28:31] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0fa0: s_waitcnt vmcnt(0)
  0fa4: v_bfe_u32 v72, v90, 6, 5
  0fac: v_bfe_u32 v81, v91, 6, 5
  0fb4: v_bfe_u32 v85, v93, 11, 5
  0fbc: v_cvt_f32_ubyte0_e32 v72, v72
  0fc0: v_cvt_f32_ubyte0_e32 v82, v81
  0fc4: v_mul_legacy_f32_e64 v81, 0x3d042108, v72 clamp      ; 0x3d042108=0.03225806f
  0fd0: v_bfe_u32 v72, v92, 6, 5
  0fd8: v_mul_legacy_f32_e64 v87, 0x3d042108, v82 clamp      ; 0x3d042108=0.03225806f
  0fe4: v_cmp_lt_f32_e32 vcc_lo, 0, v81
  0fe8: v_cvt_f32_ubyte0_e32 v72, v72
  0fec: v_cmp_lt_f32_e64 s1, 0, v87
  0ff4: v_mul_legacy_f32_e64 v82, 0x3d042108, v72 clamp      ; 0x3d042108=0.03225806f
  1000: v_bfe_u32 v72, v93, 6, 5
  1008: s_or_b32 s1, vcc_lo, s1
  100c: v_cmp_lt_f32_e32 vcc_lo, 0, v82
  1010: v_cvt_f32_ubyte0_e32 v72, v72
  1014: s_or_b32 s1, s1, vcc_lo
  1018: v_mul_legacy_f32_e64 v84, 0x3d042108, v72 clamp      ; 0x3d042108=0.03225806f
  1024: v_bfe_u32 v72, v90, 11, 5
  102c: v_cmp_lt_f32_e32 vcc_lo, 0, v84
  1030: v_cvt_f32_ubyte0_e32 v72, v72
  1034: s_or_b32 s1, s1, vcc_lo
  1038: v_mul_legacy_f32_e64 v86, 0x3d042108, v72 clamp      ; 0x3d042108=0.03225806f
  1044: v_bfe_u32 v72, v91, 11, 5
  104c: v_cvt_f32_ubyte0_e32 v72, v72
  1050: v_mul_legacy_f32_e64 v88, 0x3d042108, v72 clamp      ; 0x3d042108=0.03225806f
  105c: v_bfe_u32 v72, v92, 11, 5
  1064: v_cvt_f32_ubyte0_e32 v72, v72
  1068: v_mul_legacy_f32_e64 v83, 0x3d042108, v72 clamp      ; 0x3d042108=0.03225806f
  1074: v_cvt_f32_ubyte0_e32 v72, v85
  1078: v_mul_legacy_f32_e64 v85, 0x3d042108, v72 clamp      ; 0x3d042108=0.03225806f
  1084: s_and_saveexec_b32 s33, s1
  1088: s_cbranch_execz 0x10c                                ; -> L_14bc
  108c: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  1094: v_add_f32_e64 v72, s69, -1.0
  109c: v_add_f32_e64 v89, s68, -1.0
  10a4: v_and_b32_e32 v78, -2, v78
  10a8: v_and_b32_e32 v77, -2, v77
  10ac: v_max_f32_e32 v96, 0x3727c5ac, v5                    ; 0x3727c5ac=1e-05f
  10b4: v_cvt_u32_f32_e32 v72, v72
  10b8: v_cvt_u32_f32_e32 v89, v89
  10bc: v_add_nc_u32_e32 v94, 2, v78
  10c0: v_add_nc_u32_e32 v95, 2, v77
  10c4: v_mul_legacy_f32_e32 v96, 0x3e000000, v96            ; 0x3e000000=0.125f
  10cc: v_and_b32_e32 v91, 63, v91
  10d0: v_min_u32_e32 v77, v89, v77
  10d4: v_min_u32_e32 v94, v72, v94
  10d8: v_min_u32_e32 v95, v89, v95
  10dc: v_min_u32_e32 v72, v72, v78
  10e0: v_and_b32_e32 v90, 63, v90
  10e4: v_cvt_f32_ubyte0_e32 v91, v91
  10e8: v_and_b32_e32 v93, 63, v93
  10ec: v_and_b32_e32 v92, 63, v92
  10f0: s_waitcnt lgkmcnt(0)
  10f4: image_load v78, [v95,v94], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1100: image_load v89, [v77,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  110c: image_load v77, [v77,v94], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1118: image_load v72, [v95,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1124: v_nop
  1128: s_buffer_load_dwordx8 s[16:23], s[64:67], 28
  1130: v_mul_legacy_f32_e32 v94, 0.5, v73
  1134: v_mul_legacy_f32_e32 v95, 0.5, v74
  1138: v_cvt_f32_ubyte0_e32 v90, v90
  113c: v_mul_legacy_f32_e64 v91, 0x3c820821, v91 clamp      ; 0x3c820821=0.01587302f
  1148: v_cvt_f32_ubyte0_e32 v93, v93
  114c: v_fract_f32_e32 v94, v94
  1150: v_fract_f32_e32 v95, v95
  1154: v_mul_legacy_f32_e64 v90, 0x3c820821, v90 clamp      ; 0x3c820821=0.01587302f
  1160: v_cvt_f32_ubyte0_e32 v92, v92
  1164: v_mul_legacy_f32_e64 v93, 0x3c820821, v93 clamp      ; 0x3c820821=0.01587302f
  1170: v_sub_f32_e32 v97, 1.0, v94
  1174: v_sub_f32_e32 v98, 1.0, v95
  1178: v_mul_legacy_f32_e32 v99, v95, v94
  117c: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  1184: v_mul_legacy_f32_e32 v95, v97, v95
  1188: v_mul_legacy_f32_e32 v97, v98, v97
  118c: v_mul_legacy_f32_e32 v94, v98, v94
  1190: s_waitcnt lgkmcnt(0)
  1194: s_buffer_load_dwordx2 s[2:3], s[4:7], 0x1e4
  119c: s_waitcnt vmcnt(3)
  11a0: v_fma_f32 v78, v76, v78, s22
  11a8: s_waitcnt vmcnt(2)
  11ac: v_fma_f32 v89, v76, v89, s22
  11b4: s_waitcnt vmcnt(1)
  11b8: v_fma_f32 v77, v76, v77, s22
  11c0: s_waitcnt vmcnt(0)
  11c4: v_fma_f32 v72, v76, v72, s22
  11cc: v_rcp_f32_e32 v78, v78
  11d0: v_rcp_f32_e32 v89, v89
  11d4: v_rcp_f32_e32 v77, v77
  11d8: v_fma_f32 v78, v75, v78, -v5
  11e0: v_rcp_f32_e32 v72, v72
  11e4: v_cmp_lt_f32_e64 s1, |v78|, v96
  11ec: v_fma_f32 v89, v75, v89, -v5
  11f4: v_fma_f32 v77, v75, v77, -v5
  11fc: v_cndmask_b32_e64 v78, 0, 1.0, s1
  1204: v_cmp_lt_f32_e64 s1, |v89|, v96
  120c: v_fma_f32 v72, v75, v72, -v5
  1214: v_mul_legacy_f32_e32 v78, v99, v78
  1218: v_cndmask_b32_e64 v89, 0, 1.0, s1
  1220: v_cmp_lt_f32_e64 s1, |v77|, v96
  1228: v_mul_legacy_f32_e32 v91, v91, v78
  122c: v_mul_legacy_f32_e32 v89, v97, v89
  1230: v_cndmask_b32_e64 v77, 0, 1.0, s1
  1238: v_cmp_lt_f32_e64 s1, |v72|, v96
  1240: v_mul_legacy_f32_e32 v87, v87, v78
  1244: v_mul_legacy_f32_e32 v96, v95, v77
  1248: v_cndmask_b32_e64 v72, 0, 1.0, s1
  1250: v_fma_f32 v77, v95, v77, v78
  1258: v_mul_legacy_f32_e32 v78, v88, v78
  125c: s_mov_b32 s1, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  1264: v_fmac_f32_e32 v91, v90, v96
  1268: v_fma_f32 v95, v94, v72, v89
  1270: v_mul_legacy_f32_e64 v90, 0x3c820821, v92 clamp      ; 0x3c820821=0.01587302f
  127c: v_mul_legacy_f32_e32 v72, v94, v72
  1280: v_fmac_f32_e32 v87, v81, v96
  1284: v_fmac_f32_e32 v91, v93, v89
  1288: v_add_f32_e32 v77, v77, v95
  128c: v_fmac_f32_e32 v78, v86, v96
  1290: v_fmac_f32_e32 v87, v84, v89
  1294: v_fmac_f32_e32 v91, v90, v72
  1298: v_rcp_f32_e32 v92, v77
  129c: v_fmac_f32_e32 v78, v85, v89
  12a0: v_fmac_f32_e32 v87, v82, v72
  12a4: v_fmac_f32_e32 v78, v83, v72
  12a8: v_mul_legacy_f32_e64 v77, v91, v92 clamp
  12b0: v_mad_legacy_f32 v82, -v91, v92, 1.0 clamp
  12b8: v_mul_legacy_f32_e64 v72, v87, v92 clamp
  12c0: v_mul_legacy_f32_e64 v78, v78, v92 clamp
  12c8: v_add_f32_e32 v90, 0x3e4ccccd, v77                   ; 0x3e4ccccd=0.2f
  12d0: v_mul_legacy_f32_e32 v72, s12, v72
  12d4: v_mul_legacy_f32_e32 v78, v82, v78
  12d8: v_mul_legacy_f32_e32 v90, v90, v90
  12dc: v_rcp_f32_e32 v81, v90
  12e0: v_fma_f32 v81, v81, s1, 0xbcea4a8c                   ; 0xbcea4a8c=-0.0286f
  12ec: v_sub_f32_e32 v81, v81, v82
  12f0: s_waitcnt lgkmcnt(0)
  12f4: v_fma_f32 v81, s3, v81, v82
  12fc: v_mul_legacy_f32_e32 v89, v72, v81
  1300: v_mul_legacy_f32_e32 v72, s13, v78
  1304: v_cmp_lt_f32_e32 vcc_lo, 0, v89
  1308: v_cmp_lt_f32_e64 s1, 0, v72
  1310: s_or_b32 s1, vcc_lo, s1
  1314: s_and_saveexec_b32 s3, s1
  1318: s_cbranch_execz 0x67                                 ; -> L_14b8
  131c: s_and_b32 s1, s32, 63
  1320: s_load_dwordx4 s[24:27], s[8:9], 0x300
  1328: v_cvt_f32_ubyte0_e32 v78, s1
  132c: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  1334: v_add_f32_e64 v82, |v8|, -0.5 clamp mul:2
  133c: v_fma_f32 v81, -s2, v77, -0.5
  1344: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  134c: v_mul_legacy_f32_e32 v78, 0x40b2d2d8, v78            ; 0x40b2d2d8=5.588238f
  1354: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  135c: s_mov_b32 s29, 0xc00000
  1364: v_exp_f32_e32 v81, v81
  1368: s_mov_b32 s28, 0
  136c: v_add_f32_e32 v74, v78, v74
  1370: v_add_f32_e32 v73, v78, v73
  1374: v_add_f32_e64 v78, |v9|, -0.5 clamp mul:2
  137c: s_mov_b32 s31, 0
  1380: v_mul_legacy_f32_e32 v74, 0x3bbf4590, v74            ; 0x3bbf4590=0.00583715f
  1388: v_mul_legacy_f32_e32 v81, v81, v80
  138c: s_waitcnt lgkmcnt(0)
  1390: s_buffer_load_dword s1, s[24:27], 0x608
  1398: v_fmac_f32_e32 v74, 0x3d897143, v73                  ; 0x3d897143=0.06711056f
  13a0: v_add_f32_e64 v73, |v10|, -0.5 clamp mul:2
  13a8: s_buffer_load_dword s2, s[4:7], 0x75c
  13b0: s_buffer_load_dwordx4 s[24:27], s[4:7], 0x764
  13b8: v_fract_f32_e32 v74, v74
  13bc: v_add_f32_e32 v73, v78, v73
  13c0: v_mul_legacy_f32_e32 v74, 0x4253ee82, v74            ; 0x4253ee82=52.98292f
  13c8: v_add_f32_e32 v82, v73, v82
  13cc: v_fract_f32_e32 v74, v74
  13d0: v_mul_legacy_f32_e32 v74, v82, v74
  13d4: s_waitcnt lgkmcnt(0)
  13d8: v_mul_legacy_f32_e64 v82, 0x3cc391d1, s1             ; 0x3cc391d1=0.02387324f
  13e4: v_cmp_lt_f32_e64 s1, v74, v73
  13ec: v_cmp_lt_f32_e32 vcc_lo, v74, v78
  13f0: s_or_b32 s1, vcc_lo, s1
  13f4: v_cndmask_b32_e64 v78, v79, v81, s1
  13fc: v_cndmask_b32_e32 v79, v11, v79, vcc_lo
  1400: s_buffer_load_dword s1, s[4:7], 0xacc
  1408: v_fma_f32 v73, s24, v78, v82
  1410: v_mul_legacy_f32_e32 v74, s24, v79
  1414: v_fma_f32 v81, s24, v79, 0.5
  141c: v_fma_f32 v83, s24, v78, 0.5
  1424: v_fma_f32 v79, s24, v79, v82
  142c: v_mul_legacy_f32_e32 v73, 0x3d99999a, v73            ; 0x3d99999a=0.075f
  1434: v_mul_legacy_f32_e32 v74, 0x3d99999a, v74            ; 0x3d99999a=0.075f
  143c: v_subrev_f32_e32 v81, v82, v81
  1440: image_sample_lz v[73:74], [v74,v73], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  144c: v_nop
  1450: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  1458: s_waitcnt lgkmcnt(0)
  145c: v_mul_legacy_f32_e32 v77, s1, v77
  1460: v_fma_f32 v77, v77, s26, 1.0
  1468: v_log_f32_e32 v77, v77
  146c: v_max_f32_e32 v77, 0, v77
  1470: s_waitcnt vmcnt(0)
  1474: v_fma_f32 v78, s24, v78, v74
  147c: v_add_f32_e32 v79, v79, v73
  1480: v_sub_f32_e32 v74, v83, v74
  1484: v_sub_f32_e32 v73, v81, v73
  1488: image_sample_l v73, [v73,v74,v77], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1494: image_sample_l v74, [v79,v78,v77], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  14a0: s_waitcnt vmcnt(0)
  14a4: v_add_f32_e64 v73, v73, v74 div:2
  14ac: v_mul_legacy_f32_e32 v73, s2, v73
  14b0: v_mul_legacy_f32_e32 v72, v73, v72
  14b4: v_mul_legacy_f32_e32 v89, v73, v89
L_14b8:
  14b8: s_mov_b32 exec_lo, s3
L_14bc:
  14bc: s_andn2_b32 exec_lo, s33, exec_lo
  14c0: s_cbranch_execz 0x119                                ; -> L_1928
  14c4: v_cmp_lt_f32_e32 vcc_lo, 0, v88
  14c8: v_cmp_lt_f32_e64 s2, 0, v86
  14d0: v_mov_b32_e32 v72, 0
  14d4: v_cmp_lt_f32_e64 s1, 0, v83
  14dc: v_cmp_lt_f32_e64 s3, 0, v85
  14e4: s_or_b32 s2, s2, vcc_lo
  14e8: v_mov_b32_e32 v89, v72
  14ec: s_or_b32 s1, s2, s1
  14f0: s_or_b32 s1, s1, s3
  14f4: s_and_saveexec_b32 s34, s1
  14f8: s_cbranch_execz 0x10b                                ; -> L_1928
  14fc: s_load_dwordx8 s[16:23], s[8:9], 0xdc0
  1504: v_add_f32_e64 v72, s69, -1.0
  150c: v_add_f32_e64 v89, s68, -1.0
  1514: v_and_b32_e32 v78, -2, v78
  1518: v_and_b32_e32 v77, -2, v77
  151c: v_max_f32_e32 v96, 0x3727c5ac, v5                    ; 0x3727c5ac=1e-05f
  1524: v_cvt_u32_f32_e32 v72, v72
  1528: v_cvt_u32_f32_e32 v89, v89
  152c: v_add_nc_u32_e32 v94, 2, v78
  1530: v_add_nc_u32_e32 v95, 2, v77
  1534: v_mul_legacy_f32_e32 v96, 0x3e000000, v96            ; 0x3e000000=0.125f
  153c: v_and_b32_e32 v91, 63, v91
  1540: v_min_u32_e32 v77, v89, v77
  1544: v_min_u32_e32 v94, v72, v94
  1548: v_min_u32_e32 v95, v89, v95
  154c: v_min_u32_e32 v72, v72, v78
  1550: v_and_b32_e32 v90, 63, v90
  1554: v_cvt_f32_ubyte0_e32 v91, v91
  1558: v_and_b32_e32 v93, 63, v93
  155c: v_and_b32_e32 v92, 63, v92
  1560: s_waitcnt lgkmcnt(0)
  1564: image_load v78, [v95,v94], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1570: image_load v89, [v77,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  157c: image_load v77, [v77,v94], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1588: image_load v72, [v95,v72], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  1594: v_nop
  1598: s_buffer_load_dwordx8 s[16:23], s[64:67], 28
  15a0: v_mul_legacy_f32_e32 v94, 0.5, v73
  15a4: v_mul_legacy_f32_e32 v95, 0.5, v74
  15a8: v_cvt_f32_ubyte0_e32 v90, v90
  15ac: v_cvt_f32_ubyte0_e32 v93, v93
  15b0: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  15b8: v_fract_f32_e32 v94, v94
  15bc: v_fract_f32_e32 v95, v95
  15c0: v_sub_f32_e32 v97, 1.0, v94
  15c4: v_mul_legacy_f32_e32 v98, v95, v94
  15c8: s_waitcnt lgkmcnt(0)
  15cc: s_buffer_load_dwordx2 s[2:3], s[4:7], 0x1e4
  15d4: s_waitcnt vmcnt(3)
  15d8: v_fma_f32 v78, v76, v78, s22
  15e0: s_waitcnt vmcnt(2)
  15e4: v_fma_f32 v89, v76, v89, s22
  15ec: s_waitcnt vmcnt(1)
  15f0: v_fma_f32 v77, v76, v77, s22
  15f8: s_waitcnt vmcnt(0)
  15fc: v_fma_f32 v72, v76, v72, s22
  1604: v_rcp_f32_e32 v76, v78
  1608: v_sub_f32_e32 v78, 1.0, v95
  160c: v_mul_legacy_f32_e32 v95, v97, v95
  1610: v_rcp_f32_e32 v89, v89
  1614: v_mul_legacy_f32_e32 v94, v78, v94
  1618: v_mul_legacy_f32_e32 v78, v78, v97
  161c: v_rcp_f32_e32 v77, v77
  1620: v_fma_f32 v76, v75, v76, -v5
  1628: v_rcp_f32_e32 v72, v72
  162c: v_fma_f32 v89, v75, v89, -v5
  1634: v_cmp_lt_f32_e64 s1, |v76|, v96
  163c: v_fma_f32 v77, v75, v77, -v5
  1644: v_fma_f32 v72, v75, v72, -v5
  164c: v_cndmask_b32_e64 v75, 0, 1.0, s1
  1654: v_cmp_lt_f32_e64 s1, |v89|, v96
  165c: v_mul_legacy_f32_e32 v89, v98, v75
  1660: v_cndmask_b32_e64 v76, 0, 1.0, s1
  1668: v_cmp_lt_f32_e64 s1, |v77|, v96
  1670: v_mul_legacy_f32_e64 v75, 0x3c820821, v91 clamp      ; 0x3c820821=0.01587302f
  167c: v_mul_legacy_f32_e32 v87, v87, v89
  1680: v_mul_legacy_f32_e32 v76, v78, v76
  1684: v_cndmask_b32_e64 v77, 0, 1.0, s1
  168c: v_cmp_lt_f32_e64 s1, |v72|, v96
  1694: v_mul_legacy_f32_e64 v78, 0x3c820821, v90 clamp      ; 0x3c820821=0.01587302f
  16a0: v_mul_legacy_f32_e32 v88, v88, v89
  16a4: v_mul_legacy_f32_e32 v90, v95, v77
  16a8: v_cndmask_b32_e64 v72, 0, 1.0, s1
  16b0: v_fma_f32 v77, v95, v77, v89
  16b8: v_mul_legacy_f32_e32 v95, v75, v89
  16bc: v_cvt_f32_ubyte0_e32 v75, v92
  16c0: v_mul_legacy_f32_e64 v92, 0x3c820821, v93 clamp      ; 0x3c820821=0.01587302f
  16cc: v_fma_f32 v91, v94, v72, v76
  16d4: v_mul_legacy_f32_e32 v72, v94, v72
  16d8: v_fmac_f32_e32 v95, v78, v90
  16dc: v_mul_legacy_f32_e64 v75, 0x3c820821, v75 clamp      ; 0x3c820821=0.01587302f
  16e8: v_fmac_f32_e32 v87, v81, v90
  16ec: v_add_f32_e32 v77, v77, v91
  16f0: v_fmac_f32_e32 v88, v86, v90
  16f4: v_fmac_f32_e32 v95, v92, v76
  16f8: s_mov_b32 s1, 0x3d23d70a                             ; 0x3d23d70a=0.04f
  1700: v_fmac_f32_e32 v87, v84, v76
  1704: v_rcp_f32_e32 v77, v77
  1708: v_fmac_f32_e32 v88, v85, v76
  170c: v_fmac_f32_e32 v95, v75, v72
  1710: v_fmac_f32_e32 v87, v82, v72
  1714: v_fmac_f32_e32 v88, v83, v72
  1718: v_mul_legacy_f32_e64 v75, v95, v77 clamp
  1720: v_mad_legacy_f32 v76, -v95, v77, 1.0 clamp
  1728: v_mul_legacy_f32_e64 v72, v87, v77 clamp
  1730: v_mul_legacy_f32_e64 v77, v88, v77 clamp
  1738: v_add_f32_e32 v78, 0x3e4ccccd, v75                   ; 0x3e4ccccd=0.2f
  1740: v_mul_legacy_f32_e32 v72, s12, v72
  1744: v_mul_legacy_f32_e32 v78, v78, v78
  1748: v_rcp_f32_e32 v78, v78
  174c: v_fma_f32 v78, v78, s1, 0xbcea4a8c                   ; 0xbcea4a8c=-0.0286f
  1758: v_sub_f32_e32 v78, v78, v76
  175c: s_waitcnt lgkmcnt(0)
  1760: v_fma_f32 v78, s3, v78, v76
  1768: v_mul_legacy_f32_e32 v76, v76, v77
  176c: v_mul_legacy_f32_e32 v89, v72, v78
  1770: v_mul_legacy_f32_e32 v72, s13, v76
  1774: v_cmp_lt_f32_e32 vcc_lo, 0, v89
  1778: v_cmp_lt_f32_e64 s1, 0, v72
  1780: s_or_b32 s1, vcc_lo, s1
  1784: s_and_saveexec_b32 s3, s1
  1788: s_cbranch_execz 0x67                                 ; -> L_1928
  178c: s_and_b32 s1, s32, 63
  1790: s_load_dwordx4 s[24:27], s[8:9], 0x300
  1798: v_cvt_f32_ubyte0_e32 v76, s1
  179c: s_load_dwordx4 s[4:7], s[8:9], 0x1620
  17a4: v_add_f32_e64 v78, |v8|, -0.5 clamp mul:2
  17ac: v_fma_f32 v77, -s2, v75, -0.5
  17b4: s_load_dwordx8 s[16:23], s[8:9], 0xa80
  17bc: v_mul_legacy_f32_e32 v76, 0x40b2d2d8, v76            ; 0x40b2d2d8=5.588238f
  17c4: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  17cc: s_mov_b32 s29, 0xc00000
  17d4: v_exp_f32_e32 v77, v77
  17d8: s_mov_b32 s28, 0
  17dc: v_add_f32_e32 v74, v76, v74
  17e0: v_add_f32_e32 v73, v76, v73
  17e4: v_add_f32_e64 v76, |v9|, -0.5 clamp mul:2
  17ec: s_mov_b32 s31, 0
  17f0: v_mul_legacy_f32_e32 v74, 0x3bbf4590, v74            ; 0x3bbf4590=0.00583715f
  17f8: v_mul_legacy_f32_e32 v77, v77, v80
  17fc: s_waitcnt lgkmcnt(0)
  1800: s_buffer_load_dword s1, s[24:27], 0x608
  1808: v_fmac_f32_e32 v74, 0x3d897143, v73                  ; 0x3d897143=0.06711056f
  1810: v_add_f32_e64 v73, |v10|, -0.5 clamp mul:2
  1818: s_buffer_load_dword s2, s[4:7], 0x75c
  1820: s_buffer_load_dwordx4 s[24:27], s[4:7], 0x764
  1828: v_fract_f32_e32 v74, v74
  182c: v_add_f32_e32 v73, v76, v73
  1830: v_mul_legacy_f32_e32 v74, 0x4253ee82, v74            ; 0x4253ee82=52.98292f
  1838: v_add_f32_e32 v78, v73, v78
  183c: v_fract_f32_e32 v74, v74
  1840: v_mul_legacy_f32_e32 v74, v78, v74
  1844: s_waitcnt lgkmcnt(0)
  1848: v_mul_legacy_f32_e64 v78, 0x3cc391d1, s1             ; 0x3cc391d1=0.02387324f
  1854: v_cmp_lt_f32_e64 s1, v74, v73
  185c: v_cmp_lt_f32_e32 vcc_lo, v74, v76
  1860: s_or_b32 s1, vcc_lo, s1
  1864: v_cndmask_b32_e64 v76, v79, v77, s1
  186c: v_cndmask_b32_e32 v77, v11, v79, vcc_lo
  1870: s_buffer_load_dword s1, s[4:7], 0xacc
  1878: v_fma_f32 v73, s24, v76, v78
  1880: v_mul_legacy_f32_e32 v74, s24, v77
  1884: v_fma_f32 v79, s24, v77, 0.5
  188c: v_fma_f32 v77, s24, v77, v78
  1894: v_fma_f32 v81, s24, v76, 0.5
  189c: v_mul_legacy_f32_e32 v73, 0x3d99999a, v73            ; 0x3d99999a=0.075f
  18a4: v_mul_legacy_f32_e32 v74, 0x3d99999a, v74            ; 0x3d99999a=0.075f
  18ac: v_subrev_f32_e32 v78, v78, v79
  18b0: image_sample_lz v[73:74], [v74,v73], s[16:23], s[28:31] dmask:0x6 dim:SQ_RSRC_IMG_2D
  18bc: v_nop
  18c0: s_load_dwordx8 s[16:23], s[8:9], 0x1360
  18c8: s_waitcnt lgkmcnt(0)
  18cc: v_mul_legacy_f32_e32 v75, s1, v75
  18d0: v_fma_f32 v75, v75, s26, 1.0
  18d8: v_log_f32_e32 v75, v75
  18dc: v_max_f32_e32 v75, 0, v75
  18e0: s_waitcnt vmcnt(0)
  18e4: v_fma_f32 v76, s24, v76, v74
  18ec: v_add_f32_e32 v77, v77, v73
  18f0: v_sub_f32_e32 v74, v81, v74
  18f4: v_sub_f32_e32 v73, v78, v73
  18f8: image_sample_l v73, [v73,v74,v75], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1904: image_sample_l v74, [v77,v76,v75], s[16:23], s[28:31] dmask:0x4 dim:SQ_RSRC_IMG_2D
  1910: s_waitcnt vmcnt(0)
  1914: v_add_f32_e64 v73, v73, v74 div:2
  191c: v_mul_legacy_f32_e32 v73, s2, v73
  1920: v_mul_legacy_f32_e32 v72, v73, v72
  1924: v_mul_legacy_f32_e32 v89, v73, v89
L_1928:
  1928: s_mov_b32 exec_lo, s33
L_192c:
  192c: v_mov_b32_e32 v76, 0
  1930: s_mov_b32 s1, exec_lo
  1934: v_mov_b32_e32 v77, v76
  1938: v_mov_b32_e32 v78, v76
  193c: v_cmpx_lt_f32_e32 0, v89
  1940: s_cbranch_execz 64                                   ; -> L_1a44
  1944: v_mul_legacy_f32_e32 v73, 0x3903126f, v80            ; 0x3903126f=0.000125f
  194c: s_load_dwordx4 s[24:27], s[8:9], 0x3a0
  1954: s_load_dwordx8 s[16:23], s[8:9], 0x1320
  195c: s_movk_i32 s40, 0x92
  1960: s_mov_b32 s41, 0xc00000
  1968: v_log_f32_e32 v73, v73
  196c: s_mov_b32 s42, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  1974: s_mov_b32 s43, 0
  1978: s_load_dwordx4 s[4:7], s[10:11], null
  1980: v_mul_legacy_f32_e32 v76, 0x3ea2f983, v89            ; 0x3ea2f983=0.3183099f
  1988: v_mul_legacy_f32_e32 v73, 0x3e800000, v73            ; 0x3e800000=0.25f
  1990: v_exp_f32_e32 v73, v73
  1994: s_waitcnt lgkmcnt(0)
  1998: s_buffer_load_dword s2, s[24:27], 84
  19a0: s_buffer_load_dwordx4 s[28:31], s[4:7], 0x110
  19a8: s_buffer_load_dwordx4 s[4:7], s[4:7], 0x12c
  19b0: image_sample_lz v[73:75], v73, s[16:23], s[40:43] dmask:0x7 dim:SQ_RSRC_IMG_1D
  19b8: s_waitcnt lgkmcnt(0)
  19bc: v_add_f32_e64 v77, s30, s30
  19c4: v_mul_legacy_f32_e64 v78, -s29, v10
  19cc: v_mul_legacy_f32_e64 v79, s2, s4
  19d4: v_mul_legacy_f32_e64 v80, s2, s5
  19dc: v_mul_legacy_f32_e64 v81, s2, s6
  19e4: v_sub_f32_e32 v77, s30, v77
  19e8: v_fmac_f32_e64 v78, -s28, v9
  19f0: v_sub_f32_e32 v82, 0, v77
  19f4: v_fmac_f32_e64 v78, -v77, v8 clamp
  19fc: v_sub_f32_e64 v77, 1.0, |v82|
  1a04: v_mul_legacy_f32_e32 v76, v76, v78
  1a08: v_mul_legacy_f32_e32 v78, v77, v77
  1a0c: v_mul_legacy_f32_e32 v77, 0x3f7ae148, v77            ; 0x3f7ae148=0.98f
  1a14: v_mul_legacy_f32_e32 v78, v78, v78
  1a18: v_mul_legacy_f32_e32 v77, v77, v78
  1a1c: v_add_f32_e32 v77, 0x3ca3d70a, v77                   ; 0x3ca3d70a=0.02f
  1a24: v_mul_legacy_f32_e32 v76, v77, v76
  1a28: s_waitcnt vmcnt(0)
  1a2c: v_mul_legacy_f32_e32 v73, v79, v73
  1a30: v_mul_legacy_f32_e32 v74, v80, v74
  1a34: v_mul_legacy_f32_e32 v75, v81, v75
  1a38: v_mul_legacy_f32_e32 v78, v73, v76
  1a3c: v_mul_legacy_f32_e32 v77, v74, v76
  1a40: v_mul_legacy_f32_e32 v76, v75, v76
L_1a44:
  1a44: s_mov_b32 exec_lo, s1
  1a48: s_load_dwordx8 s[16:23], s[10:11], 0x140
  1a50: v_mul_legacy_f32_e32 v73, 0x3e000000, v16            ; 0x3e000000=0.125f
  1a58: v_mul_legacy_f32_e32 v74, 0x3e000000, v15            ; 0x3e000000=0.125f
  1a60: s_mov_b32 s12, exec_lo
  1a64: v_cvt_u32_f32_e32 v82, v73
  1a68: v_mov_b32_e32 v73, 0
  1a6c: v_cvt_u32_f32_e32 v83, v74
  1a70: v_mov_b32_e32 v74, v73
  1a74: v_mov_b32_e32 v75, v73
  1a78: v_mov_b32_e32 v79, v73
  1a7c: v_mov_b32_e32 v80, v73
  1a80: v_mov_b32_e32 v81, v73
  1a84: s_waitcnt lgkmcnt(0)
  1a88: image_load v84, [v82,v83,v73], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  1a94: s_waitcnt vmcnt(0)
  1a98: v_cmpx_ne_u32_e32 -1, v84
  1a9c: s_cbranch_execz 0xa96                                ; -> L_44f8
  1aa0: v_and_b32_e32 v73, 0xffff, v84
  1aa8: v_lshrrev_b32_e32 v74, 16, v84
  1aac: s_or_saveexec_b32 s2, -1
  1ab0: v_cndmask_b32_e64 v0, -1, v73, s2
  1ab8: v_min_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  1ac0: v_min_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  1ac8: v_min_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  1ad0: v_min_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  1ad8: v_permlanex16_b32 v1, v0, 0, 0
  1ae0: v_min_u32_e32 v0, v1, v0
  1ae4: v_readlane_b32 s1, v0, 0
  1aec: s_mov_b32 exec_lo, s2
  1af0: s_or_saveexec_b32 s2, -1
  1af4: v_cndmask_b32_e64 v0, 0, v74, s2
  1afc: v_max_u32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  1b04: v_max_u32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  1b0c: v_max_u32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  1b14: v_max_u32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  1b1c: v_permlanex16_b32 v1, v0, 0, 0
  1b24: v_max_u32_e32 v0, v1, v0
  1b28: v_readlane_b32 s74, v0, 0
  1b30: s_mov_b32 exec_lo, s2
  1b34: v_mov_b32_e32 v73, 0
  1b38: s_cmp_gt_u32 s1, s74
  1b3c: s_cbranch_scc1 0xa69                                 ; -> L_44e4
  1b40: v_mov_b32_e32 v73, 0
  1b44: v_mov_b32_e32 v84, s1
  1b48: s_mov_b32 s53, 0xc00000
  1b50: s_mov_b32 s54, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  1b58: s_mov_b32 s55, 0
  1b5c: v_mov_b32_e32 v74, v73
  1b60: v_mov_b32_e32 v75, v73
  1b64: v_mov_b32_e32 v79, v73
  1b68: v_mov_b32_e32 v80, v73
  1b6c: v_mov_b32_e32 v81, v73
  1b70: s_branch 3                                           ; -> L_1b80
  1b74: s_nop 0
L_1b78:
  1b78: v_mov_b32_e32 v84, s60
  1b7c: s_nop 0
L_1b80:
  1b80: s_load_dwordx8 s[16:23], s[10:11], 0x140
  1b88: v_readfirstlane_b32 s61, v84
  1b8c: s_add_i32 s60, s61, 1
  1b90: v_mov_b32_e32 v84, s60
  1b94: s_waitcnt lgkmcnt(0)
  1b98: image_load v84, [v82,v83,v84], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_3D unorm
  1ba4: s_or_saveexec_b32 s1, -1
  1ba8: s_waitcnt vmcnt(0)
  1bac: v_cndmask_b32_e64 v0, 0, v84, s1
  1bb4: v_or_b32_dpp v0, v0, v0 dpp8:[1,0,3,2,5,4,7,6]
  1bbc: v_or_b32_dpp v0, v0, v0 dpp8:[2,2,0,0,6,6,4,4]
  1bc4: v_or_b32_dpp v0, v0, v0 dpp8:[4,4,4,4,0,0,0,0]
  1bcc: v_or_b32_dpp v0, v0, v0 row_mirror row_mask:0xf bank_mask:0xf bound_ctrl:1
  1bd4: v_permlanex16_b32 v1, v0, 0, 0
  1bdc: v_or_b32_e32 v0, v1, v0
  1be0: v_readlane_b32 s2, v0, 0
  1be8: s_mov_b32 exec_lo, s1
  1bec: s_cmp_eq_u32 s2, 0
  1bf0: s_cbranch_scc1 0xa39                                 ; -> L_44d8
  1bf4: s_nop 0
  1bf8: v_mov_b32_e32 v85, s2
  1bfc: s_branch 2                                           ; -> L_1c08
L_1c00:
  1c00: v_mov_b32_e32 v85, s1
  1c04: s_nop 0
L_1c08:
  1c08: v_readfirstlane_b32 s62, v85
  1c0c: s_mov_b32 s64, exec_lo
  1c10: s_ff1_i32_b32 s28, s62
  1c14: s_and_b32 s1, s28, 31
  1c18: s_lshl_b32 s63, 1, s1
  1c1c: v_and_b32_e32 v85, s63, v84
  1c20: v_cmpx_ne_u32_e32 0, v85
  1c24: s_cbranch_execz 0xa28                                ; -> L_44c8
  1c28: s_load_dwordx4 s[32:35], s[8:9], 0x360
  1c30: s_lshl_b32 s1, s61, 5
  1c34: v_mov_b32_e32 v107, v70
  1c38: s_add_i32 s28, s28, s1
  1c3c: v_mov_b32_e32 v98, v69
  1c40: s_lshl_b32 s79, s28, 9
  1c44: v_mov_b32_e32 v87, v67
  1c48: s_or_b32 s30, s79, 64
  1c4c: v_mov_b32_e32 v86, v64
  1c50: v_mov_b32_e32 v91, v12
  1c54: v_mov_b32_e32 v88, v68
  1c58: v_mov_b32_e32 v89, v66
  1c5c: v_mov_b32_e32 v90, v65
  1c60: v_mov_b32_e32 v92, v13
  1c64: s_waitcnt lgkmcnt(0)
  1c68: s_buffer_load_dwordx4 s[4:7], s[32:35], s30
  1c70: s_waitcnt lgkmcnt(0)
  1c74: v_cvt_f32_ubyte3_e32 v85, s7
  1c78: v_mul_legacy_f32_e32 v93, 0x3b808081, v85            ; 0x3b808081=0.003921569f
  1c80: v_mov_b32_e32 v85, v63
  1c84: v_cmp_ge_f32_e64 s1, 0, v93
  1c8c: s_and_b32 vcc_lo, exec_lo, s1
  1c90: s_cbranch_vccnz 41                                   ; -> L_1d38
  1c94: s_nop 0
  1c98: v_sub_f32_e32 v85, 1.0, v13
  1c9c: v_sub_f32_e32 v86, 1.0, v12
  1ca0: v_fma_f32 v92, v93, v85, v13
  1ca8: v_fma_f32 v91, v93, v86, v12
  1cb0: v_mul_legacy_f32_e32 v85, v92, v92
  1cb4: v_mul_legacy_f32_e32 v87, v91, v91
  1cb8: v_add_f32_e32 v95, 0xbda3d70a, v91                   ; 0xbda3d70a=-0.08f
  1cc0: v_max_f32_e32 v85, 0x3a83126f, v85                   ; 0x3a83126f=0.001f
  1cc8: v_mul_legacy_f32_e64 v107, 0x3f8b2164, v95 clamp     ; 0x3f8b2164=1.086957f
  1cd4: v_mul_legacy_f32_e32 v86, v85, v59
  1cd8: v_mul_legacy_f32_e32 v88, v85, v60
  1cdc: v_max_f32_e32 v90, 0x3a83126f, v86                   ; 0x3a83126f=0.001f
  1ce4: v_max_f32_e32 v86, 0x3a83126f, v87                   ; 0x3a83126f=0.001f
  1cec: v_max_f32_e32 v89, 0x3a83126f, v88                   ; 0x3a83126f=0.001f
  1cf4: v_mul_legacy_f32_e32 v87, v90, v45
  1cf8: v_mul_legacy_f32_e32 v93, v86, v86
  1cfc: v_fma_f32 v94, -v86, v86, 1.0
  1d04: v_mul_legacy_f32_e32 v88, v89, v46
  1d08: v_fma_f32 v87, v87, v87, v61
  1d10: v_fmac_f32_e32 v93, v62, v94
  1d14: v_add_f32_e32 v94, 0xbda3d70a, v92                   ; 0xbda3d70a=-0.08f
  1d1c: v_fmac_f32_e32 v87, v88, v88
  1d20: v_mul_legacy_f32_e64 v98, 0x3f8b2164, v94 clamp      ; 0x3f8b2164=1.086957f
  1d2c: v_sqrt_f32_e32 v88, v87
  1d30: v_sqrt_f32_e32 v87, v93
  1d34: s_nop 0
L_1d38:
  1d38: s_load_dwordx4 s[24:27], s[8:9], 0x360
  1d40: s_add_i32 s1, s79, 32
  1d44: s_buffer_load_dwordx8 s[16:23], s[32:35], s79
  1d4c: s_waitcnt lgkmcnt(0)
  1d50: s_buffer_load_dwordx4 s[44:47], s[24:27], s1
  1d58: v_cvt_f32_f16_e32 v94, s21
  1d5c: v_cvt_f32_f16_sdwa v96, s21 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1d64: v_cvt_f32_f16_e32 v97, s22
  1d68: v_sub_f32_e32 v101, s17, v22
  1d6c: s_and_b32 s2, 0x20000, s22
  1d74: v_mul_legacy_f32_e32 v93, v94, v94
  1d78: v_mul_legacy_f32_e32 v95, v96, v96
  1d7c: v_mul_legacy_f32_e32 v105, v97, v97
  1d80: v_lshrrev_b32_e64 v120, 30, s22
  1d88: v_add_f32_e32 v93, v95, v93
  1d8c: v_mul_legacy_f32_e32 v95, v101, v101
  1d90: v_add_f32_e32 v93, v105, v93
  1d94: s_waitcnt lgkmcnt(0)
  1d98: s_lshr_b32 s1, s44, 16
  1d9c: v_cvt_f32_f16_e32 v102, s44
  1da0: v_cvt_f32_f16_e32 v103, s1
  1da4: v_cvt_f32_f16_e32 v104, s45
  1da8: v_rsq_f32_e32 v109, v93
  1dac: s_lshr_b32 s1, s47, 16
  1db0: v_mul_legacy_f32_e32 v99, v102, v102
  1db4: v_mul_legacy_f32_e32 v100, v103, v103
  1db8: v_mul_legacy_f32_e32 v106, v104, v104
  1dbc: v_cvt_f32_f16_e32 v140, s47
  1dc0: v_cvt_f32_f16_e32 v110, s1
  1dc4: s_cmp_eq_u32 s2, 0
  1dc8: v_add_f32_e32 v99, v100, v99
  1dcc: v_sub_f32_e32 v100, s16, v21
  1dd0: v_mul_legacy_f32_e32 v97, v97, v109
  1dd4: v_mul_legacy_f32_e32 v142, v94, v109
  1dd8: v_mul_legacy_f32_e32 v141, v96, v109
  1ddc: v_add_f32_e32 v105, v106, v99
  1de0: v_sub_f32_e32 v99, s18, v23
  1de4: v_fmac_f32_e32 v95, v100, v100
  1de8: v_readfirstlane_b32 s70, v97
  1dec: v_and_b32_e32 v106, 3, v7
  1df0: v_rsq_f32_e32 v105, v105
  1df4: v_fmac_f32_e32 v95, v99, v99
  1df8: v_cmp_eq_u32_e32 vcc_lo, 1, v106
  1dfc: v_readfirstlane_b32 s52, v110
  1e00: s_cselect_b32 s1, exec_lo, 0
  1e04: v_rsq_f32_e32 v108, v95
  1e08: s_or_b32 s1, vcc_lo, s1
  1e0c: v_mul_legacy_f32_e32 v104, v104, v105
  1e10: v_mul_legacy_f32_e32 v103, v103, v105
  1e14: v_mul_legacy_f32_e32 v102, v102, v105
  1e18: v_sqrt_f32_e32 v93, v95
  1e1c: v_readfirstlane_b32 s47, v104
  1e20: v_readfirstlane_b32 s68, v103
  1e24: v_readfirstlane_b32 s67, v102
  1e28: v_mul_legacy_f32_e32 v96, v108, v100
  1e2c: v_mul_legacy_f32_e32 v94, s47, v141
  1e30: v_mul_legacy_f32_e64 v97, s68, s70
  1e38: v_mul_legacy_f32_e64 v102, s67, s70
  1e40: v_mul_legacy_f32_e32 v103, s47, v142
  1e44: v_mul_legacy_f32_e32 v104, s68, v142
  1e48: v_mul_legacy_f32_e32 v105, s67, v141
  1e4c: v_subrev_f32_e32 v106, v97, v94
  1e50: v_mul_legacy_f32_e32 v97, v108, v101
  1e54: v_subrev_f32_e32 v143, v103, v102
  1e58: v_mul_legacy_f32_e32 v94, v108, v99
  1e5c: v_subrev_f32_e32 v103, v105, v104
  1e60: v_readfirstlane_b32 s95, v106
  1e64: v_mov_b32_e32 v106, 0
  1e68: v_readfirstlane_b32 s66, v103
  1e6c: s_and_saveexec_b32 s2, s1
  1e70: s_cbranch_execz 0x71                                 ; -> L_2038
  1e74: s_nop 0
  1e78: s_add_u32 s30, s79, 24
  1e7c: v_mov_b32_e32 v106, 0
  1e80: s_buffer_load_dword s1, s[32:35], s30
  1e88: s_waitcnt lgkmcnt(0)
  1e8c: v_lshrrev_b32_e64 v102, 26, s1
  1e94: v_and_b32_e32 v102, 1, v102
  1e98: v_cmp_eq_u32_e64 s1, 1, v102
  1ea0: s_and_b32 s1, vcc_lo, s1
  1ea4: s_xor_b32 s1, s1, -1
  1ea8: s_and_saveexec_b32 s3, s1
  1eac: s_cbranch_execz 98                                   ; -> L_2038
  1eb0: v_mov_b32_e32 v102, 1.0
  1eb4: s_and_b32 vcc_lo, exec_lo, s72
  1eb8: s_cbranch_vccnz 17                                   ; -> L_1f00
  1ebc: s_nop 0
  1ec0: s_add_u32 s30, s79, 24
  1ec4: v_sub_f32_e32 v104, 1.0, v20
  1ec8: s_buffer_load_dword s1, s[32:35], s30
  1ed0: s_waitcnt lgkmcnt(0)
  1ed4: v_lshrrev_b32_e64 v102, 22, s1
  1edc: v_lshrrev_b32_e64 v103, 23, s1
  1ee4: v_and_b32_e32 v102, 1, v102
  1ee8: v_and_b32_e32 v103, 1, v103
  1eec: v_cmp_eq_u32_e32 vcc_lo, 1, v102
  1ef0: v_cndmask_b32_e32 v102, 1.0, v20, vcc_lo
  1ef4: v_cmp_eq_u32_e32 vcc_lo, 1, v103
  1ef8: v_cndmask_b32_e32 v102, v102, v104, vcc_lo
  1efc: s_nop 0
L_1f00:
  1f00: s_add_u32 s30, s79, 24
  1f04: s_mov_b32 s1, 0x1000000
  1f0c: s_buffer_load_dword s30, s[32:35], s30
  1f14: v_mul_legacy_f32_e32 v105, v102, v71
  1f18: v_sub_f32_e32 v103, 1.0, v71
  1f1c: s_waitcnt lgkmcnt(0)
  1f20: v_lshrrev_b32_e64 v104, 20, s30
  1f28: s_and_b32 s1, s1, s30
  1f2c: s_cmp_eq_u32 s1, 0
  1f30: v_and_b32_e32 v104, 1, v104
  1f34: s_cselect_b32 vcc_lo, exec_lo, 0
  1f38: v_cmp_eq_u32_e64 s1, 1, v104
  1f40: v_lshrrev_b32_e64 v104, 21, s30
  1f48: v_cndmask_b32_e64 v102, v102, v105, s1
  1f50: v_and_b32_e32 v104, 1, v104
  1f54: v_mul_legacy_f32_e32 v103, v102, v103
  1f58: v_cmp_eq_u32_e64 s1, 1, v104
  1f60: v_cndmask_b32_e64 v106, v102, v103, s1
  1f68: s_cbranch_vccnz 51                                   ; -> L_2038
  1f6c: s_nop 0
  1f70: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1f78: s_add_i32 s30, s79, 60
  1f7c: v_mov_b32_e32 v102, 1.0
  1f80: s_waitcnt lgkmcnt(0)
  1f84: s_buffer_load_dword s1, s[16:19], s30
  1f8c: s_mov_b32 s30, 0x1000000
  1f94: s_waitcnt lgkmcnt(0)
  1f98: s_cmp_lt_u32 s1, s30
  1f9c: s_cbranch_scc1 26                                    ; -> L_2008
  1fa0: v_mov_b32_e32 v102, 1.0
  1fa4: s_mov_b32 s21, 0
L_1fa8:
  1fa8: s_load_dwordx4 s[16:19], s[8:9], 0x360
  1fb0: s_lshl_b32 s20, s21, 5
  1fb4: s_add_i32 s21, s21, 1
  1fb8: s_or_b32 s20, s20, 16
  1fbc: s_addk_i32 s20, 0x90
  1fc0: s_add_i32 s20, s79, s20
  1fc4: s_waitcnt lgkmcnt(0)
  1fc8: s_buffer_load_dwordx4 s[16:19], s[16:19], s20
  1fd0: s_waitcnt lgkmcnt(0)
  1fd4: v_mul_legacy_f32_e64 v103, -v101, s17
  1fdc: v_fmac_f32_e64 v103, -v100, s16
  1fe4: s_lshr_b32 s16, s1, 24
  1fe8: s_cmp_ge_u32 s21, s16
  1fec: v_fmac_f32_e64 v103, -v99, s18
  1ff4: v_add_f32_e64 v103, v103, s19 clamp
  1ffc: v_mul_legacy_f32_e32 v103, v103, v103
  2000: v_mul_legacy_f32_e32 v102, v103, v102
  2004: s_cbranch_scc0 -24                                   ; -> L_1fa8
L_2008:
  2008: s_add_u32 s30, s79, 24
  200c: v_sub_f32_e32 v104, 1.0, v102
  2010: s_buffer_load_dword s1, s[32:35], s30
  2018: s_waitcnt lgkmcnt(0)
  201c: v_lshrrev_b32_e64 v103, 27, s1
  2024: v_and_b32_e32 v103, 1, v103
  2028: v_cmp_eq_u32_e32 vcc_lo, 1, v103
  202c: v_cndmask_b32_e32 v102, v102, v104, vcc_lo
  2030: v_mul_legacy_f32_e32 v106, v102, v106
  2034: s_nop 0
L_2038:
  2038: s_mov_b32 exec_lo, s2
  203c: v_mov_b32_e32 v109, 0
  2040: s_mov_b32 s44, exec_lo
  2044: v_mov_b32_e32 v126, v109
  2048: v_mov_b32_e32 v116, v109
  204c: v_mov_b32_e32 v128, v109
  2050: v_mov_b32_e32 v119, v109
  2054: v_mov_b32_e32 v127, v109
  2058: v_mov_b32_e32 v129, v109
  205c: v_mov_b32_e32 v131, v109
  2060: v_mov_b32_e32 v132, v109
  2064: v_mov_b32_e32 v110, v109
  2068: v_mov_b32_e32 v118, v109
  206c: v_mov_b32_e32 v117, v109
  2070: v_mov_b32_e32 v104, v109
  2074: v_mov_b32_e32 v103, v109
  2078: v_mov_b32_e32 v102, v109
  207c: v_mov_b32_e32 v108, v109
  2080: v_mov_b32_e32 v112, v109
  2084: v_mov_b32_e32 v111, v109
  2088: v_mov_b32_e32 v113, v109
  208c: v_mov_b32_e32 v125, v109
  2090: v_mov_b32_e32 v123, v109
  2094: v_mov_b32_e32 v124, v109
  2098: v_mov_b32_e32 v105, v109
  209c: v_mov_b32_e32 v115, v109
  20a0: v_mov_b32_e32 v114, v109
  20a4: v_mov_b32_e32 v130, v109
  20a8: v_cmpx_lg_f32_e32 0, v106
  20ac: s_cbranch_execz 0x830                                ; -> L_4170
  20b0: s_load_dwordx4 s[16:19], s[8:9], 0x360
  20b8: s_add_i32 s30, s79, 80
  20c0: s_movk_i32 s2, 0x1ff
  20c4: v_mov_b32_e32 v102, 1.0
  20c8: s_waitcnt lgkmcnt(0)
  20cc: s_buffer_load_dwordx4 s[36:39], s[16:19], s30
  20d4: s_waitcnt lgkmcnt(0)
  20d8: s_and_b32 s1, s37, s2
  20dc: s_cmp_eq_u32 s1, s2
  20e0: s_cbranch_scc1 0x8f                                  ; -> L_2320
  20e4: s_nop 0
  20e8: s_load_dwordx4 s[24:27], s[8:9], 0x1640
  20f0: s_load_dwordx4 s[16:19], s[10:11], 96
  20f8: s_lshl_b32 s30, s1, 3
  20fc: v_cvt_i32_f32_e32 v103, v15
  2100: v_cvt_i32_f32_e32 v102, v16
  2104: s_mov_b32 s1, 0x41700000                             ; 0x41700000=15f
  210c: s_waitcnt lgkmcnt(0)
  2110: s_buffer_load_dwordx2 s[2:3], s[16:19], s30
  2118: s_load_dwordx8 s[16:23], s[8:9], 0xf20
  2120: s_waitcnt lgkmcnt(0)
  2124: v_add_nc_u32_e32 v105, s3, v103
  2128: v_add_nc_u32_e32 v104, s2, v102
  212c: s_buffer_load_dword s3, s[24:27], 0x88
  2134: v_ashrrev_i32_e32 v108, 31, v105
  2138: v_ashrrev_i32_e32 v109, 31, v104
  213c: v_lshrrev_b32_e32 v108, 29, v108
  2140: v_lshrrev_b32_e32 v109, 29, v109
  2144: v_add_nc_u32_e32 v105, v105, v108
  2148: v_add_nc_u32_e32 v104, v104, v109
  214c: v_ashrrev_i32_e32 v105, 3, v105
  2150: v_ashrrev_i32_e32 v104, 3, v104
  2154: s_waitcnt lgkmcnt(0)
  2158: s_and_b32 s2, 1, s3
  215c: s_cmp_eq_u32 s2, 1
  2160: image_load v104, [v104,v105], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  216c: s_cselect_b32 s1, s1, 0x437f0000                     ; 0x437f0000=255f
  2174: v_rcp_f32_e32 v105, s1
  2178: s_mov_b32 s1, exec_lo
  217c: s_waitcnt vmcnt(0)
  2180: v_cvt_f32_u32_e32 v108, v104
  2184: v_mul_legacy_f32_e32 v105, v108, v105
  2188: v_mov_b32_e32 v108, v105
  218c: v_cmpx_lt_u32_e32 0xff, v104
  2194: s_cbranch_execz 94                                   ; -> L_2310
  2198: s_load_dwordx4 s[16:19], s[8:9], 0x1640
  21a0: s_add_i32 s24, s2, 1
  21a4: v_add_nc_u32_e32 v104, 0xffffff00, v104
  21ac: v_cvt_f32_ubyte0_e32 v108, s24
  21b0: s_lshl_b32 s3, s3, 2
  21b4: v_and_b32_e32 v103, 7, v103
  21b8: s_and_b32 s3, s3, 4
  21bc: v_rcp_f32_e32 v108, v108
  21c0: s_xor_b32 s25, s3, 4
  21c4: s_xor_b32 s3, s3, 7
  21c8: s_add_i32 s25, s25, 4
  21cc: v_mul_legacy_f32_e32 v108, 0x4f7ffffe, v108
  21d4: s_waitcnt lgkmcnt(0)
  21d8: s_buffer_load_dword s16, s[16:19], 80
  21e0: s_waitcnt lgkmcnt(0)
  21e4: v_cvt_f32_u32_e32 v105, s16
  21e8: s_sub_i32 s18, 0, s16
  21ec: v_rcp_f32_e32 v105, v105
  21f0: v_mul_legacy_f32_e32 v105, 0x4f7ffffe, v105
  21f8: v_cvt_u32_f32_e32 v105, v105
  21fc: v_readfirstlane_b32 s17, v105
  2200: v_cvt_u32_f32_e32 v105, v108
  2204: s_mul_i32 s18, s18, s17
  2208: s_mul_hi_u32 s18, s17, s18
  220c: s_add_i32 s17, s17, s18
  2210: s_not_b32 s18, s2
  2214: v_mul_hi_u32 v108, v104, s17
  221c: v_readfirstlane_b32 s17, v105
  2220: s_mul_i32 s18, s18, s17
  2224: v_mul_lo_u32 v105, v108, s16
  222c: s_mul_hi_u32 s18, s17, s18
  2230: v_add_nc_u32_e32 v110, 1, v108
  2234: s_add_i32 s17, s17, s18
  2238: s_cmp_eq_u32 s2, 0
  223c: v_mul_hi_u32 v109, v102, s17
  2244: v_sub_nc_u32_e32 v105, v104, v105
  2248: v_cmp_le_u32_e32 vcc_lo, s16, v105
  224c: v_subrev_nc_u32_e32 v112, s16, v105
  2250: v_mul_lo_u32 v111, v109, s24
  2258: v_cndmask_b32_e32 v108, v108, v110, vcc_lo
  225c: v_cndmask_b32_e32 v105, v105, v112, vcc_lo
  2260: v_add_nc_u32_e32 v112, 1, v109
  2264: v_add_nc_u32_e32 v110, 1, v108
  2268: v_cmp_le_u32_e32 vcc_lo, s16, v105
  226c: v_sub_nc_u32_e32 v111, v102, v111
  2270: v_cndmask_b32_e32 v105, v108, v110, vcc_lo
  2274: v_cmp_le_u32_e32 vcc_lo, s24, v111
  2278: v_subrev_nc_u32_e32 v108, s24, v111
  227c: v_mul_lo_u32 v110, v105, s16
  2284: v_cndmask_b32_e32 v109, v109, v112, vcc_lo
  2288: v_cndmask_b32_e32 v108, v111, v108, vcc_lo
  228c: s_load_dwordx8 s[16:23], s[8:9], 0x1220
  2294: v_lshl_or_b32 v103, v105, 3, v103
  229c: v_add_nc_u32_e32 v111, 1, v109
  22a0: v_cmp_le_u32_e32 vcc_lo, s24, v108
  22a4: v_sub_nc_u32_e32 v104, v104, v110
  22a8: v_cndmask_b32_e32 v108, v109, v111, vcc_lo
  22ac: v_mul_lo_u32 v104, s25, v104
  22b4: v_and_b32_e32 v108, s3, v108
  22b8: v_add_nc_u32_e32 v104, v108, v104
  22bc: s_waitcnt lgkmcnt(0)
  22c0: image_load v103, [v104,v103], s[16:23] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  22cc: s_cbranch_scc0 6                                     ; -> L_22e8
  22d0: s_waitcnt vmcnt(0)
  22d4: v_cvt_f32_u32_e32 v103, v103
  22d8: v_mul_legacy_f32_e32 v105, 0x3b808081, v103          ; 0x3b808081=0.003921569f
  22e0: v_mov_b32_e32 v108, v105
  22e4: s_branch 10                                          ; -> L_2310
L_22e8:
  22e8: s_waitcnt vmcnt(0)
  22ec: v_and_b32_e32 v104, 15, v103
  22f0: v_bfe_u32 v103, v103, 4, 4
  22f8: v_cvt_f32_ubyte0_e32 v104, v104
  22fc: v_cvt_f32_ubyte0_e32 v103, v103
  2300: v_mul_legacy_f32_e32 v108, 0x3d888889, v104          ; 0x3d888889=0.06666667f
  2308: v_mul_legacy_f32_e32 v105, 0x3d888889, v103          ; 0x3d888889=0.06666667f
L_2310:
  2310: s_mov_b32 exec_lo, s1
  2314: v_and_b32_e32 v102, 1, v102
  2318: v_cmp_eq_u32_e32 vcc_lo, 1, v102
  231c: v_cndmask_b32_e32 v102, v108, v105, vcc_lo
L_2320:
  2320: s_load_dwordx4 s[16:19], s[8:9], 0x360
  2328: s_add_i32 s30, s79, 96
  2330: v_add_f32_e32 v102, -1.0, v102
  2334: v_mov_b32_e32 v109, 0
  2338: s_mov_b32 s45, exec_lo
  233c: v_mul_legacy_f32_e32 v102, 0x3b808081, v102          ; 0x3b808081=0.003921569f
  2344: v_mov_b32_e32 v130, v109
  2348: v_mov_b32_e32 v126, v109
  234c: v_mov_b32_e32 v116, v109
  2350: v_mov_b32_e32 v128, v109
  2354: v_mov_b32_e32 v119, v109
  2358: v_mov_b32_e32 v127, v109
  235c: v_mov_b32_e32 v129, v109
  2360: v_mov_b32_e32 v131, v109
  2364: v_mov_b32_e32 v132, v109
  2368: v_mov_b32_e32 v110, v109
  236c: v_mov_b32_e32 v118, v109
  2370: v_mov_b32_e32 v117, v109
  2374: s_waitcnt lgkmcnt(0)
  2378: s_buffer_load_dwordx2 s[2:3], s[16:19], s30
  2380: v_mov_b32_e32 v104, v109
  2384: v_mov_b32_e32 v108, v109
  2388: v_mov_b32_e32 v112, v109
  238c: v_mov_b32_e32 v111, v109
  2390: v_mov_b32_e32 v113, v109
  2394: v_mov_b32_e32 v125, v109
  2398: v_mov_b32_e32 v123, v109
  239c: v_mov_b32_e32 v124, v109
  23a0: v_mov_b32_e32 v105, v109
  23a4: v_mov_b32_e32 v115, v109
  23a8: v_mov_b32_e32 v114, v109
  23ac: s_waitcnt lgkmcnt(0)
  23b0: v_cvt_f32_ubyte3_e32 v103, s2
  23b4: v_fma_f32 v102, v102, v103, 1.0
  23bc: v_mov_b32_e32 v103, v109
  23c0: v_mul_legacy_f32_e32 v106, v102, v106
  23c4: v_mov_b32_e32 v102, v109
  23c8: v_cmpx_lg_f32_e32 0, v106
  23cc: s_cbranch_execz 0x768                                ; -> L_4170
  23d0: s_load_dwordx4 s[16:19], s[8:9], 0x360
  23d8: s_add_i32 s30, s79, 48
  23dc: s_mov_b32 s2, 0xffffff
  23e4: s_lshr_b32 s1, s36, 16
  23e8: v_mul_legacy_f32_e32 v105, v141, v101
  23ec: v_cvt_f32_f16_e32 v104, s1
  23f0: v_cvt_f32_f16_e32 v138, s36
  23f4: v_mov_b32_e32 v126, v140
  23f8: v_cmp_ne_u32_e32 vcc_lo, 1, v120
  23fc: v_fmac_f32_e32 v105, v142, v100
  2400: v_readfirstlane_b32 s29, v104
  2404: v_mul_legacy_f32_e32 v131, v140, v140
  2408: v_fmac_f32_e32 v105, s70, v99
  240c: s_waitcnt lgkmcnt(0)
  2410: s_buffer_load_dwordx4 s[40:43], s[16:19], s30
  2418: s_waitcnt lgkmcnt(0)
  241c: s_and_b32 s78, s40, s2
  2420: s_cmp_lg_u32 s78, 0
  2424: s_cselect_b32 s75, exec_lo, 0
  2428: s_and_b32 s77, s7, s2
  242c: s_cmp_lg_u32 s77, 0
  2430: s_cselect_b32 s7, exec_lo, 0
  2434: s_or_b32 s21, 18, 0x40000
  243c: s_add_u32 s30, s79, 16
  2440: s_add_i32 s20, s79, 0x70
  2448: s_buffer_load_dword s2, s[32:35], s30
  2450: s_buffer_load_dwordx4 s[48:51], s[16:19], s20
  2458: s_waitcnt lgkmcnt(0)
  245c: s_bfe_u32 s16, s2, s21
  2460: s_lshr_b32 s1, s49, 16
  2464: s_lshr_b32 s2, s50, 16
  2468: v_cvt_f32_f16_e32 v103, s50
  246c: v_cvt_f32_f16_e32 v102, s49
  2470: v_cvt_f32_f16_e32 v109, s2
  2474: v_cvt_f32_f16_e32 v108, s1
  2478: v_cmp_eq_u32_e64 s2, 1, v120
  2480: v_readfirstlane_b32 s36, v103
  2484: v_readfirstlane_b32 s50, v102
  2488: v_readfirstlane_b32 s49, v109
  248c: v_readfirstlane_b32 s51, v108
  2490: v_cvt_f32_ubyte0_e32 v139, s16
  2494: s_cbranch_vccnz 22                                   ; -> L_24f0
  2498: s_load_dwordx4 s[16:19], s[8:9], 0x300
  24a0: s_waitcnt lgkmcnt(0)
  24a4: s_buffer_load_dword s1, s[16:19], 0x7fc
  24ac: s_waitcnt lgkmcnt(0)
  24b0: s_lshr_b32 s16, s1, 16
  24b4: v_cvt_f32_f16_e32 v102, s1
  24b8: v_cvt_f32_f16_e32 v103, s16
  24bc: v_mul_legacy_f32_e32 v103, v140, v103
  24c0: v_add_f32_e32 v104, v102, v103
  24c4: v_sqrt_f32_e32 v103, v107
  24c8: v_max_f32_e64 v104, v104, v104 clamp
  24d0: v_sqrt_f32_e32 v102, v98
  24d4: v_sub_f32_e32 v107, v107, v103
  24d8: v_fmac_f32_e32 v103, v104, v107
  24dc: v_sub_f32_e32 v98, v98, v102
  24e0: v_mov_b32_e32 v107, v103
  24e4: v_fmac_f32_e32 v102, v104, v98
  24e8: v_mov_b32_e32 v98, v102
  24ec: s_nop 0
L_24f0:
  24f0: s_add_u32 s30, s79, 12
  24f4: v_mul_legacy_f32_e32 v117, v10, v97
  24f8: s_buffer_load_dword s16, s[32:35], s30
  2500: v_cmp_eq_u32_e64 s1, 2, v35
  2508: s_andn2_b32 vcc_lo, exec_lo, s2
  250c: v_cvt_f32_f16_e32 v129, s43
  2510: v_fmac_f32_e32 v117, v9, v96
  2514: v_cndmask_b32_e64 v98, v98, v107, s1
  251c: v_fmac_f32_e32 v117, v8, v94
  2520: v_mul_f32_e32 v98, v139, v98
  2524: s_waitcnt lgkmcnt(0)
  2528: v_cvt_f32_f16_e32 v127, s16
  252c: s_cbranch_vccnz 0x14a                                ; -> L_2a58
  2530: s_buffer_load_dwordx8 s[16:23], s[32:35], s79
  2538: v_mul_legacy_f32_e32 v104, v141, v54
  253c: v_cvt_f32_ubyte3_e32 v102, s4
  2540: s_lshl_b32 s94, s28, 3
  2544: s_load_dwordx4 s[56:59], s[8:9], 0x140
  254c: s_load_dwordx8 s[24:31], s[8:9], 0xc80
  2554: v_fmac_f32_e32 v104, v142, v55
  2558: v_mul_legacy_f32_e32 v132, 0x3b808081, v102          ; 0x3b808081=0.003921569f
  2560: v_mul_legacy_f32_e32 v102, v141, v51
  2564: v_mul_legacy_f32_e32 v107, v141, v132
  2568: v_fmac_f32_e64 v104, v53, s70 clamp
  2570: v_fmac_f32_e32 v102, v142, v52
  2574: v_mul_legacy_f32_e32 v108, v142, v132
  2578: v_mul_legacy_f32_e32 v109, s70, v132
  257c: v_add_f32_e32 v104, 0x3a83126f, v104                 ; 0x3a83126f=0.001f
  2584: v_fmac_f32_e64 v102, v50, s70 clamp
  258c: s_waitcnt lgkmcnt(0)
  2590: v_add_f32_e32 v115, s17, v107
  2594: v_sub_f32_e32 v119, v115, v22
  2598: v_add_f32_e32 v102, 0x3a83126f, v102                 ; 0x3a83126f=0.001f
  25a0: v_fma_f32 v110, v141, -v104, v54
  25a8: v_add_f32_e32 v120, s16, v108
  25ac: v_add_f32_e32 v116, s18, v109
  25b0: v_fma_f32 v107, v142, -v104, v55
  25b8: v_mul_legacy_f32_e32 v108, v141, v110
  25bc: v_fma_f32 v109, v141, -v102, v51
  25c4: v_sub_f32_e32 v118, v120, v21
  25c8: v_mul_legacy_f32_e32 v111, v119, v119
  25cc: v_fma_f32 v112, v142, -v102, v52
  25d4: v_mul_legacy_f32_e32 v113, v141, v109
  25d8: v_sqrt_f32_e64 v103, |v117|
  25e0: v_cmp_gt_f32_e32 vcc_lo, 0, v117
  25e4: v_sub_f32_e32 v117, v116, v23
  25e8: v_fmac_f32_e32 v111, v118, v118
  25ec: v_fma_f32 v104, s70, -v104, v53
  25f4: v_fmac_f32_e32 v108, v142, v107
  25f8: v_mul_legacy_f32_e32 v114, v141, v119
  25fc: v_fma_f32 v102, s70, -v102, v50
  2604: v_fmac_f32_e32 v113, v142, v112
  2608: v_fmac_f32_e32 v111, v117, v117
  260c: v_fmac_f32_e32 v108, s70, v104
  2610: v_fmac_f32_e32 v114, v142, v118
  2614: v_subrev_f32_e32 v121, v115, v22
  2618: v_fmac_f32_e32 v113, s70, v102
  261c: v_add_f32_e32 v115, v131, v111
  2620: v_rcp_f32_e32 v108, v108
  2624: v_fmac_f32_e32 v114, s70, v117
  2628: v_subrev_f32_e32 v123, v116, v23
  262c: v_subrev_f32_e32 v122, v120, v21
  2630: s_mov_b32 s19, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  2638: v_rcp_f32_e32 v113, v113
  263c: v_cndmask_b32_e64 v103, v103, -v103, vcc_lo
  2644: s_movk_i32 s52, 0x92
  2648: s_buffer_load_dword s16, s[56:59], s94
  2650: s_lshr_b32 s20, s39, 16
  2654: v_rcp_f32_e32 v115, v115
  2658: v_mul_legacy_f32_e32 v108, v114, v108
  265c: v_fma_f32 v103, v103, 0.5, 0.5
  2664: v_cvt_f32_f16_e32 v120, s20
  2668: v_fma_f32 v101, -v141, -v105, -v101
  2670: v_fma_f32 v124, v107, v108, v122
  2678: v_mul_legacy_f32_e32 v107, v114, v113
  267c: v_fma_f32 v110, v110, v108, v121
  2684: v_fma_f32 v104, v104, v108, v123
  268c: v_mul_legacy_f32_e32 v108, v131, v115
  2690: v_sub_f32_e64 v115, -v105, v120
  2698: v_fmac_f32_e32 v121, v109, v107
  269c: v_mul_legacy_f32_e32 v113, v110, v110
  26a0: v_fmac_f32_e32 v122, v112, v107
  26a4: v_rsq_f32_e32 v109, v108
  26a8: v_fmac_f32_e32 v123, v102, v107
  26ac: v_mul_legacy_f32_e32 v102, v121, v121
  26b0: v_fmac_f32_e32 v113, v124, v124
  26b4: v_mul_legacy_f32_e32 v120, v141, v97
  26b8: v_fma_f32 v100, -v142, -v105, -v100
  26c0: v_mul_legacy_f32_e32 v101, v101, v101
  26c4: v_fmac_f32_e32 v102, v122, v122
  26c8: v_fmac_f32_e32 v113, v104, v104
  26cc: v_max_f32_e32 v107, 0, v115
  26d0: v_fma_f32 v109, v109, s19, 0xbc257eb5 clamp          ; 0xbc257eb5=-0.01010101f
  26dc: v_cvt_f32_f16_e32 v116, s39
  26e0: v_fmac_f32_e32 v102, v123, v123
  26e4: v_rsq_f32_e32 v113, v113
  26e8: v_mul_legacy_f32_e32 v112, v127, v95
  26ec: v_fma_f32 v114, v142, -v96, -v120
  26f4: v_fma_f32 v99, -s70, -v105, -v99
  26fc: v_fmac_f32_e32 v101, v100, v100
  2700: v_sqrt_f32_e32 v109, v109
  2704: s_waitcnt lgkmcnt(0)
  2708: v_cmp_le_f32_e64 vcc_lo, -v105, s16
  2710: v_mul_legacy_f32_e64 v107, v107, v116 clamp
  2718: v_fma_f32 v112, -v112, v112, 1.0 clamp
  2720: v_fmac_f32_e32 v101, v99, v99
  2724: v_rsq_f32_e32 v102, v102
  2728: v_cndmask_b32_e64 v100, 0, 1.0, vcc_lo
  2730: v_mul_legacy_f32_e32 v99, v107, v107
  2734: v_mul_legacy_f32_e64 v113, v140, v113 clamp
  273c: v_fmac_f32_e64 v114, -s70, v94 clamp
  2744: image_sample_lz v103, [v103,v109], s[24:31], s[52:55] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2750: s_lshr_b32 s18, s5, 16
  2754: v_cvt_f32_f16_e32 v125, s5
  2758: v_cvt_f32_f16_e32 v130, s18
  275c: v_cvt_f32_f16_e32 v109, s23
  2760: v_cvt_f32_f16_sdwa v126, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  2768: v_subrev_f32_e32 v115, v130, v125
  276c: v_fma_f32 v109, v114, v109, v126 clamp
  2774: v_fma_f32 v125, v113, v110, v119
  277c: v_mul_legacy_f32_e64 v102, v140, v102 clamp
  2784: v_mul_legacy_f32_e32 v99, v115, v99
  2788: v_fma_f32 v107, v107, -2.0, 0x40400000               ; 0x40400000=3f
  2794: v_mul_legacy_f32_e32 v100, v100, v106
  2798: v_mul_legacy_f32_e32 v106, v112, v112
  279c: v_sqrt_f32_e32 v101, v101
  27a0: v_fma_f32 v126, -v109, v109, 0x40400000              ; 0x40400000=3f
  27ac: v_fma_f32 v99, v99, v107, v130
  27b4: v_fma_f32 v112, v113, v124, v118
  27bc: v_mul_legacy_f32_e32 v114, v125, v125
  27c0: v_fma_f32 v115, v129, v95, s42 clamp
  27c8: v_mul_legacy_f32_e32 v100, v106, v100
  27cc: v_fma_f32 v128, v102, v121, v119
  27d4: v_mul_legacy_f32_e32 v116, v109, v109
  27d8: v_fma_f32 v129, v102, v122, v118
  27e0: v_mul_legacy_f32_e64 v99, v99, v101 clamp
  27e8: v_mul_legacy_f32_e32 v100, v100, v115
  27ec: v_mul_legacy_f32_e32 v106, v128, v128
  27f0: v_mul_legacy_f32_e32 v107, v116, v116
  27f4: v_fma_f32 v113, v113, v104, v117
  27fc: v_fmac_f32_e32 v114, v112, v112
  2800: v_fmac_f32_e64 v126, -v109, v109
  2808: v_fma_f32 v127, v109, -v109, v109
  2810: v_mul_legacy_f32_e32 v101, v99, v99
  2814: v_fma_f32 v99, v99, -2.0, 0x40400000                 ; 0x40400000=3f
  2820: v_mul_legacy_f32_e32 v100, v100, v109
  2824: v_fmac_f32_e32 v114, v113, v113
  2828: v_fmac_f32_e32 v127, v107, v126
  282c: v_fma_f32 v102, v102, v123, v117
  2834: v_fmac_f32_e32 v106, v129, v129
  2838: v_fma_f32 v99, -v101, v99, 1.0
  2840: v_add_f32_e32 v101, 0x358637bd, v114                 ; 0x358637bd=1e-06f
  2848: v_mul_legacy_f32_e32 v100, v100, v127
  284c: v_rsq_f32_e32 v109, v111
  2850: v_fmac_f32_e32 v106, v102, v102
  2854: v_mul_legacy_f32_e32 v108, s38, v108
  2858: v_mov_b32_e32 v116, 1.0
  285c: v_mul_legacy_f32_e32 v114, v100, v99
  2860: v_rsq_f32_e32 v107, v101
  2864: v_add_f32_e32 v100, 0x358637bd, v106                 ; 0x358637bd=1e-06f
  286c: v_cndmask_b32_e64 v126, v110, v121, s1
  2874: v_cndmask_b32_e64 v106, v104, v123, s1
  287c: v_mul_legacy_f32_e32 v104, v108, v114
  2880: v_sub_f32_e64 v127, -v105, v132
  2888: v_rsq_f32_e32 v111, v100
  288c: v_mov_b32_e32 v115, v116
  2890: v_mul_legacy_f32_e32 v99, v118, v109
  2894: v_mul_legacy_f32_e32 v101, v119, v109
  2898: v_mul_legacy_f32_e32 v121, v107, v107
  289c: v_mul_legacy_f32_e32 v100, v117, v109
  28a0: v_mul_legacy_f32_e32 v109, v112, v107
  28a4: v_mul_legacy_f32_e32 v112, v113, v107
  28a8: v_cndmask_b32_e64 v105, v124, v122, s1
  28b0: v_mul_legacy_f32_e32 v110, v125, v107
  28b4: v_mul_legacy_f32_e32 v108, v129, v111
  28b8: v_mul_legacy_f32_e32 v113, v128, v111
  28bc: v_mul_legacy_f32_e32 v111, v102, v111
  28c0: v_mul_legacy_f32_e32 v102, v121, v114
  28c4: v_mov_b32_e32 v114, v116
  28c8: s_andn2_b32 vcc_lo, exec_lo, s75
  28cc: s_waitcnt vmcnt(0)
  28d0: v_mul_legacy_f32_e32 v103, v104, v103
  28d4: s_cbranch_vccnz 40                                   ; -> L_2978
  28d8: v_fmac_f32_e32 v120, v142, v96
  28dc: v_mul_legacy_f32_e32 v114, v143, v97
  28e0: v_mul_legacy_f32_e32 v97, s68, v97
  28e4: s_lshr_b32 s2, s46, 16
  28e8: s_lshl_b32 s16, s78, 5
  28ec: v_fmac_f32_e32 v120, s70, v94
  28f0: v_cvt_f32_f16_e32 v122, s2
  28f4: v_fmac_f32_e32 v114, s95, v96
  28f8: v_fmac_f32_e32 v97, s67, v96
  28fc: v_mul_legacy_f32_e32 v120, v122, v120
  2900: s_load_dwordx8 s[16:23], s[14:15], s16
  2908: v_fmac_f32_e32 v114, s66, v94
  290c: v_fmac_f32_e32 v97, s47, v94
  2910: v_cvt_f32_f16_e32 v121, s46
  2914: v_rcp_f32_e32 v96, v120
  2918: v_mul_legacy_f32_e32 v114, v121, v114
  291c: v_mul_legacy_f32_e32 v97, v121, v97
  2920: s_lshr_b32 s5, s48, 16
  2924: v_cvt_f32_f16_e32 v116, s48
  2928: v_cvt_f32_f16_e32 v123, s5
  292c: v_mul_legacy_f32_e32 v115, 0.5, v116
  2930: v_mul_legacy_f32_e32 v114, v114, v96
  2934: v_mul_legacy_f32_e32 v96, v97, v96
  2938: v_mul_legacy_f32_e32 v116, 0.5, v123
  293c: v_fma_f32 v97, v115, v114, 0.5
  2944: v_fma_f32 v96, -v116, v96, 0.5
  294c: s_movk_i32 s24, 0x1b6
  2950: s_mov_b32 s25, 0xc00000
  2958: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2960: s_mov_b32 s27, 0
  2964: s_waitcnt lgkmcnt(0)
  2968: image_sample_lz v[114:116], [v97,v96], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2974: s_nop 0
L_2978:
  2978: v_mov_b32_e32 v122, 1.0
  297c: s_andn2_b32 vcc_lo, exec_lo, s7
  2980: v_mov_b32_e32 v121, v122
  2984: v_mov_b32_e32 v120, v122
  2988: v_mov_b32_e32 v125, v122
  298c: v_mov_b32_e32 v124, v122
  2990: v_mov_b32_e32 v123, v122
  2994: s_cbranch_vccnz 0x4e0                                ; -> L_3d18
  2998: v_mul_legacy_f32_e32 v96, v143, v119
  299c: v_mul_legacy_f32_e32 v97, s68, v119
  29a0: s_lshl_b32 s2, s77, 5
  29a4: v_add_f32_e32 v119, 1.0, v127
  29a8: s_load_dwordx8 s[16:23], s[14:15], s2
  29b0: v_fma_f32 v96, -v118, s95, -v96
  29b8: v_fma_f32 v97, -v118, s67, -v97
  29c0: v_mul_legacy_f32_e64 v120, v127, v138 clamp
  29c8: v_rcp_f32_e32 v118, v119
  29cc: s_movk_i32 s24, 0x92
  29d0: v_fmac_f32_e64 v96, -v117, s66
  29d8: v_fmac_f32_e64 v97, -v117, s47
  29e0: v_mul_legacy_f32_e32 v119, v139, v120
  29e4: s_mov_b32 s25, 0xc00000
  29ec: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  29f4: v_mul_legacy_f32_e32 v96, s50, v96
  29f8: v_mul_legacy_f32_e32 v97, s51, v97
  29fc: s_mov_b32 s27, 0
  2a00: v_fma_f32 v96, v96, v118, s36
  2a08: v_fma_f32 v97, -v97, v118, s49
  2a10: s_waitcnt lgkmcnt(0)
  2a14: image_sample_l v[123:125], [v96,v97,v119], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2a20: v_mul_legacy_f32_e32 v96, v143, v126
  2a24: v_mul_legacy_f32_e32 v97, s68, v126
  2a28: v_fmac_f32_e32 v96, s95, v105
  2a2c: v_fmac_f32_e32 v97, s67, v105
  2a30: v_fmac_f32_e32 v96, s66, v106
  2a34: v_fmac_f32_e32 v97, s47, v106
  2a38: v_fma_f32 v96, v96, s50, s36
  2a40: v_fma_f32 v97, -v97, s51, s49
  2a48: image_sample_l v[120:122], [v96,v97,v98], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2a54: s_branch 0x4b0                                       ; -> L_3d18
L_2a58:
  2a58: v_cmp_ne_u32_e32 vcc_lo, 0, v120
  2a5c: s_cbranch_vccz 0x17a                                 ; -> L_3048
  2a60: v_cmp_ne_u32_e32 vcc_lo, 2, v120
  2a64: s_cbranch_vccnz 0x264                                ; -> L_33f8
  2a68: s_buffer_load_dwordx4 s[28:31], s[32:35], s79
  2a70: v_mul_legacy_f32_e64 v95, s52, 0.5
  2a78: v_mul_legacy_f32_e32 v128, s52, v142
  2a7c: v_mul_legacy_f32_e32 v124, s52, v141
  2a80: v_mul_legacy_f32_e32 v97, v141, v95
  2a84: v_mul_legacy_f32_e32 v96, v142, v95
  2a88: v_mul_legacy_f32_e32 v99, v128, v128
  2a8c: v_mul_legacy_f32_e32 v100, v124, v124
  2a90: v_mul_legacy_f32_e64 v126, s52, s70
  2a98: v_mul_legacy_f32_e32 v95, s70, v95
  2a9c: v_mul_legacy_f32_e32 v101, v126, v126
  2aa0: v_add_f32_e32 v99, v100, v99
  2aa4: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  2aac: s_mov_b32 s24, 0x3c257eb5                            ; 0x3c257eb5=0.01010101f
  2ab4: s_mov_b32 s25, 0xc00000
  2abc: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  2ac4: s_mov_b32 s27, 0
  2ac8: s_waitcnt lgkmcnt(0)
  2acc: v_sub_f32_e32 v112, s29, v97
  2ad0: v_sub_f32_e32 v113, s28, v96
  2ad4: v_subrev_f32_e32 v96, v112, v22
  2ad8: v_sub_f32_e32 v115, s30, v95
  2adc: v_add_f32_e32 v97, v101, v99
  2ae0: v_subrev_f32_e32 v95, v113, v21
  2ae4: v_mul_legacy_f32_e32 v96, v124, v96
  2ae8: v_subrev_f32_e32 v99, v115, v23
  2aec: v_sub_f32_e32 v119, v115, v23
  2af0: v_mul_legacy_f32_e64 v125, s52, s52
  2af8: v_fmac_f32_e32 v96, v128, v95
  2afc: v_rcp_f32_e32 v95, v97
  2b00: v_fmac_f32_e32 v96, v126, v99
  2b04: v_mul_legacy_f32_e64 v95, v96, v95 clamp
  2b0c: v_fma_f32 v96, v95, v124, v112
  2b14: v_fma_f32 v97, v95, v128, v113
  2b1c: v_fma_f32 v103, v95, v126, v115
  2b24: v_sub_f32_e32 v112, v112, v22
  2b28: v_sub_f32_e32 v113, v113, v21
  2b2c: v_sub_f32_e32 v102, v96, v22
  2b30: v_sub_f32_e32 v104, v97, v21
  2b34: v_sub_f32_e32 v105, v103, v23
  2b38: v_mul_legacy_f32_e32 v115, v124, v112
  2b3c: v_sub_f32_e32 v103, s30, v103
  2b40: v_mul_legacy_f32_e32 v95, v102, v102
  2b44: v_sub_f32_e32 v96, s29, v96
  2b48: v_sub_f32_e32 v97, s28, v97
  2b4c: v_fmac_f32_e32 v115, v128, v113
  2b50: v_fmac_f32_e32 v95, v104, v104
  2b54: v_fmac_f32_e32 v115, v126, v119
  2b58: v_fmac_f32_e32 v95, v105, v105
  2b5c: v_rsq_f32_e32 v107, v95
  2b60: v_rcp_f32_e32 v100, v95
  2b64: v_mul_legacy_f32_e32 v101, v102, v107
  2b68: v_mul_legacy_f32_e32 v99, v104, v107
  2b6c: v_fma_f32 v116, v104, v107, -v55
  2b74: v_fma_f32 v118, v102, v107, -v51
  2b7c: v_fma_f32 v117, v105, v107, -v53
  2b84: v_mul_legacy_f32_e32 v108, v10, v101
  2b88: v_mul_legacy_f32_e32 v109, v131, v100
  2b8c: v_mul_legacy_f32_e32 v100, v105, v107
  2b90: v_fma_f32 v120, v104, v107, -v52
  2b98: v_fmac_f32_e32 v108, v9, v99
  2b9c: v_rsq_f32_e32 v110, v109
  2ba0: v_fmac_f32_e32 v108, v8, v100
  2ba4: v_sqrt_f32_e64 v111, |v108|
  2bac: v_fma_f32 v110, v110, s24, 0xbc257eb5 clamp          ; 0xbc257eb5=-0.01010101f
  2bb8: v_cmp_gt_f32_e32 vcc_lo, 0, v108
  2bbc: s_movk_i32 s24, 0x92
  2bc0: v_sqrt_f32_e32 v110, v110
  2bc4: v_cndmask_b32_e64 v108, v111, -v111, vcc_lo
  2bcc: v_mul_legacy_f32_e32 v111, v86, v86
  2bd0: s_andn2_b32 vcc_lo, exec_lo, s75
  2bd4: v_fma_f32 v108, v108, 0.5, 0.5
  2bdc: v_fma_f32 v118, v118, v111, v51
  2be4: image_sample_lz v114, [v108,v110], s[16:23], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  2bf0: v_mul_legacy_f32_e32 v110, v85, v85
  2bf4: v_fma_f32 v108, v102, v107, -v54
  2bfc: v_fma_f32 v107, v105, v107, -v50
  2c04: v_mul_legacy_f32_e32 v122, v124, v118
  2c08: v_fma_f32 v116, v116, v110, v55
  2c10: v_fma_f32 v108, v108, v110, v54
  2c18: v_fma_f32 v110, v117, v110, v53
  2c20: v_fma_f32 v117, v120, v111, v52
  2c28: v_fma_f32 v107, v107, v111, v50
  2c30: v_mul_legacy_f32_e32 v111, v118, v112
  2c34: v_mul_legacy_f32_e32 v121, v124, v108
  2c38: v_mul_legacy_f32_e32 v120, v108, v112
  2c3c: v_fmac_f32_e32 v122, v128, v117
  2c40: v_fmac_f32_e32 v111, v117, v113
  2c44: v_fmac_f32_e32 v121, v128, v116
  2c48: v_fmac_f32_e32 v120, v116, v113
  2c4c: v_fmac_f32_e32 v122, v126, v107
  2c50: v_fmac_f32_e32 v111, v107, v119
  2c54: v_fmac_f32_e32 v121, v126, v110
  2c58: v_fmac_f32_e32 v120, v110, v119
  2c5c: v_fma_f32 v111, v122, v111, -v115
  2c64: v_fma_f32 v123, -v121, v121, v125
  2c6c: v_fma_f32 v120, v121, v120, -v115
  2c74: v_fma_f32 v121, -v122, v122, v125
  2c7c: v_rcp_f32_e32 v123, v123
  2c80: v_rcp_f32_e32 v121, v121
  2c84: v_mul_legacy_f32_e64 v120, v120, v123 clamp
  2c8c: v_fma_f32 v122, v124, v120, v112
  2c94: v_mul_legacy_f32_e64 v111, v111, v121 clamp
  2c9c: v_fma_f32 v121, v128, v120, v113
  2ca4: v_fma_f32 v120, v126, v120, v119
  2cac: v_mul_legacy_f32_e32 v115, v122, v108
  2cb0: v_fmac_f32_e32 v112, v124, v111
  2cb4: v_fmac_f32_e32 v113, v128, v111
  2cb8: v_fmac_f32_e32 v119, v126, v111
  2cbc: v_cvt_f32_ubyte3_e32 v124, s40
  2cc0: v_fmac_f32_e32 v115, v121, v116
  2cc4: v_mul_legacy_f32_e32 v123, v112, v118
  2cc8: v_mul_legacy_f32_e32 v125, 0x3b808081, v124          ; 0x3b808081=0.003921569f
  2cd0: v_fmac_f32_e32 v115, v120, v110
  2cd4: v_fmac_f32_e32 v123, v113, v117
  2cd8: v_fmac_f32_e32 v105, v125, v103
  2cdc: v_fmac_f32_e32 v102, v125, v96
  2ce0: v_fma_f32 v124, v95, v129, s42 clamp
  2ce8: v_fma_f32 v108, v115, v108, -v122
  2cf0: v_fmac_f32_e32 v123, v119, v107
  2cf4: v_fma_f32 v111, v115, v116, -v121
  2cfc: v_fma_f32 v110, v115, v110, -v120
  2d04: v_fmac_f32_e32 v104, v125, v97
  2d08: v_mul_legacy_f32_e32 v115, v108, v108
  2d0c: v_fma_f32 v118, v123, v118, -v112
  2d14: v_fma_f32 v116, v123, v117, -v113
  2d1c: v_fma_f32 v107, v123, v107, -v119
  2d24: v_mul_legacy_f32_e32 v123, v127, v95
  2d28: v_fmac_f32_e32 v115, v111, v111
  2d2c: v_mul_legacy_f32_e32 v117, v118, v118
  2d30: v_mul_legacy_f32_e32 v96, v143, v102
  2d34: v_mul_legacy_f32_e32 v97, v141, v102
  2d38: v_fma_f32 v123, -v123, v123, 1.0 clamp
  2d40: v_fmac_f32_e32 v115, v110, v110
  2d44: v_fmac_f32_e32 v117, v116, v116
  2d48: v_fmac_f32_e32 v96, s95, v104
  2d4c: v_fmac_f32_e32 v97, v142, v104
  2d50: v_mul_legacy_f32_e32 v123, v123, v123
  2d54: v_add_f32_e32 v115, 0x38d1b717, v115                 ; 0x38d1b717=0.0001f
  2d5c: v_fmac_f32_e32 v117, v107, v107
  2d60: v_fmac_f32_e32 v96, s66, v105
  2d64: v_fmac_f32_e32 v97, s70, v105
  2d68: v_mul_legacy_f32_e32 v106, v123, v106
  2d6c: v_rsq_f32_e32 v115, v115
  2d70: v_add_f32_e32 v117, 0x38d1b717, v117                 ; 0x38d1b717=0.0001f
  2d78: v_mul_legacy_f32_e32 v123, s68, v102
  2d7c: v_mul_legacy_f32_e32 v102, v106, v124
  2d80: v_rsq_f32_e32 v117, v117
  2d84: v_fmac_f32_e32 v123, s67, v104
  2d88: v_mul_legacy_f32_e64 v115, v115, v140 clamp
  2d90: v_fma_f32 v128, -s47, v105, -v123
  2d98: v_cndmask_b32_e64 v105, v121, v113, s1
  2da0: v_fma_f32 v103, v115, v108, v122
  2da8: v_mul_legacy_f32_e64 v108, v117, v140 clamp
  2db0: v_fma_f32 v111, v115, v111, v121
  2db8: v_fma_f32 v125, v115, v110, v120
  2dc0: v_mul_legacy_f32_e32 v117, v103, v103
  2dc4: v_fma_f32 v129, v108, v118, v112
  2dcc: v_fma_f32 v124, v108, v116, v113
  2dd4: v_fma_f32 v130, v108, v107, v119
  2ddc: v_mul_legacy_f32_e32 v108, s38, v109
  2de0: v_fmac_f32_e32 v117, v111, v111
  2de4: v_mul_legacy_f32_e32 v106, v129, v129
  2de8: v_mov_b32_e32 v116, 1.0
  2dec: v_cndmask_b32_e64 v118, v122, v112, s1
  2df4: v_cndmask_b32_e64 v126, v103, v129, s1
  2dfc: v_fmac_f32_e32 v117, v125, v125
  2e00: v_fmac_f32_e32 v106, v124, v124
  2e04: v_mov_b32_e32 v115, v116
  2e08: v_cndmask_b32_e64 v127, v125, v130, s1
  2e10: v_add_f32_e32 v104, 0x38d1b717, v117                 ; 0x38d1b717=0.0001f
  2e18: v_fmac_f32_e32 v106, v130, v130
  2e1c: v_cndmask_b32_e64 v117, v92, v91, s1
  2e24: v_rsq_f32_e32 v107, v104
  2e28: v_add_f32_e32 v106, 0x38d1b717, v106                 ; 0x38d1b717=0.0001f
  2e30: v_mul_legacy_f32_e32 v104, v108, v102
  2e34: v_rsq_f32_e32 v121, v106
  2e38: v_cndmask_b32_e64 v106, v120, v119, s1
  2e40: v_cndmask_b32_e64 v119, v111, v124, s1
  2e48: v_mul_legacy_f32_e32 v108, v107, v107
  2e4c: v_mul_legacy_f32_e32 v109, v111, v107
  2e50: v_mul_legacy_f32_e32 v110, v103, v107
  2e54: v_mul_legacy_f32_e32 v112, v125, v107
  2e58: v_mul_legacy_f32_e32 v102, v108, v102
  2e5c: v_mul_legacy_f32_e32 v113, v129, v121
  2e60: v_mul_legacy_f32_e32 v108, v124, v121
  2e64: v_mul_legacy_f32_e32 v111, v130, v121
  2e68: v_cndmask_b32_e64 v129, v107, v121, s1
  2e70: s_waitcnt vmcnt(0)
  2e74: v_mul_legacy_f32_e32 v103, v104, v114
  2e78: v_mov_b32_e32 v114, v116
  2e7c: s_cbranch_vccnz 22                                   ; -> L_2ed8
  2e80: s_lshl_b32 s2, s78, 5
  2e84: v_cubema_f32 v114, v96, v128, v97
  2e8c: s_load_dwordx8 s[16:23], s[14:15], s2
  2e94: v_cubesc_f32 v115, v96, v128, v97
  2e9c: v_mov_b32_e32 v116, 0x3fc00000                       ; 0x3fc00000=1.5f
  2ea4: v_cubetc_f32 v120, v96, v128, v97
  2eac: v_rcp_f32_e64 v114, |v114|
  2eb4: v_cubeid_f32 v121, v96, v128, v97
  2ebc: v_mad_f32 v115, v115, v114, v116
  2ec4: v_mac_f32_e32 v116, v120, v114
  2ec8: s_waitcnt lgkmcnt(0)
  2ecc: image_sample_lz v[114:116], [v115,v116,v121], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_2ed8:
  2ed8: v_mov_b32_e32 v122, 1.0
  2edc: s_andn2_b32 vcc_lo, exec_lo, s7
  2ee0: v_mov_b32_e32 v121, v122
  2ee4: v_mov_b32_e32 v120, v122
  2ee8: v_mov_b32_e32 v125, v122
  2eec: v_mov_b32_e32 v124, v122
  2ef0: v_mov_b32_e32 v123, v122
  2ef4: s_cbranch_vccnz 0x388                                ; -> L_3d18
  2ef8: s_lshl_b32 s2, s77, 5
  2efc: v_cubesc_f32 v120, v96, v128, v97
  2f04: v_cubetc_f32 v121, v96, v128, v97
  2f0c: v_cubeid_f32 v122, v96, v128, v97
  2f14: v_cubema_f32 v96, v96, v128, v97
  2f1c: s_load_dwordx8 s[16:23], s[14:15], s2
  2f24: v_mov_b32_e32 v130, 0x3fc00000                       ; 0x3fc00000=1.5f
  2f2c: v_mul_legacy_f32_e32 v123, 0x42200000, v140          ; 0x42200000=40f
  2f34: s_mov_b32 s24, 0
  2f38: v_rcp_f32_e64 v96, |v96|
  2f40: s_mov_b32 s25, 0xc00000
  2f48: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  2f50: s_mov_b32 s27, 0
  2f54: s_buffer_load_dwordx4 s[28:31], s[32:35], s79
  2f5c: v_mad_f32 v97, v120, v96, v130
  2f64: v_mad_f32 v96, v121, v96, v130
  2f6c: v_sub_f32_e32 v120, v105, v119
  2f70: v_mul_legacy_f32_e32 v121, v118, v118
  2f74: s_waitcnt lgkmcnt(0)
  2f78: image_sample_l v[123:125], [v97,v96,v122,v123], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  2f84: v_sub_f32_e32 v97, v118, v126
  2f88: v_sub_f32_e32 v96, v106, v127
  2f8c: v_fmac_f32_e32 v119, v120, v117
  2f90: v_fmac_f32_e32 v121, v105, v105
  2f94: v_fmac_f32_e32 v126, v97, v117
  2f98: v_fmac_f32_e32 v127, v96, v117
  2f9c: v_mul_legacy_f32_e32 v117, v119, v129
  2fa0: v_fmac_f32_e32 v121, v106, v106
  2fa4: v_mul_legacy_f32_e32 v97, v126, v129
  2fa8: v_mul_legacy_f32_e32 v96, v127, v129
  2fac: v_sub_f32_e32 v119, v131, v121
  2fb0: v_mul_legacy_f32_e32 v118, v97, v118
  2fb4: v_fmac_f32_e32 v118, v117, v105
  2fb8: v_fmac_f32_e32 v118, v96, v106
  2fbc: v_subrev_f32_e32 v106, s29, v22
  2fc0: v_fmac_f32_e32 v119, v118, v118
  2fc4: v_sqrt_f32_e32 v105, v119
  2fc8: v_sub_f32_e32 v105, v118, v105
  2fcc: v_subrev_f32_e32 v118, s28, v21
  2fd0: v_fmac_f32_e32 v106, v105, v97
  2fd4: v_subrev_f32_e32 v97, s30, v23
  2fd8: v_fmac_f32_e32 v118, v105, v117
  2fdc: v_fmac_f32_e32 v97, v105, v96
  2fe0: v_mul_legacy_f32_e32 v96, v143, v106
  2fe4: v_mul_legacy_f32_e32 v105, s68, v106
  2fe8: v_mul_legacy_f32_e32 v106, v141, v106
  2fec: v_fmac_f32_e32 v96, s95, v118
  2ff0: v_fmac_f32_e32 v105, s67, v118
  2ff4: v_fmac_f32_e32 v106, v142, v118
  2ff8: v_fmac_f32_e32 v96, s66, v97
  2ffc: v_fmac_f32_e32 v105, s47, v97
  3000: v_fmac_f32_e32 v106, s70, v97
  3004: v_cubema_f32 v118, -v96, v105, -v106
  300c: v_cubetc_f32 v97, -v96, v105, -v106
  3014: v_cubesc_f32 v117, -v96, v105, -v106
  301c: v_cubeid_f32 v96, -v96, v105, -v106
  3024: v_rcp_f32_e64 v118, |v118|
  302c: v_mad_f32 v105, v117, v118, v130
  3034: v_mac_f32_e32 v130, v97, v118
  3038: image_sample_l v[120:122], [v105,v130,v96,v98], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  3044: s_branch 0x334                                       ; -> L_3d18
L_3048:
  3048: v_rcp_f32_e32 v102, v95
  304c: s_load_dwordx8 s[16:23], s[8:9], 0xc80
  3054: s_mov_b32 s2, 0x3c257eb5                             ; 0x3c257eb5=0.01010101f
  305c: v_cmp_gt_f32_e32 vcc_lo, 0, v117
  3060: s_movk_i32 s24, 0x92
  3064: v_sqrt_f32_e64 v104, |v117|
  306c: s_mov_b32 s25, 0xc00000
  3074: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  307c: s_mov_b32 s27, 0
  3080: v_mul_legacy_f32_e32 v105, v101, v51
  3084: v_mul_legacy_f32_e32 v102, v131, v102
  3088: v_fma_f32 v119, v129, v95, s42 clamp
  3090: v_mul_legacy_f32_e32 v117, v143, v97
  3094: v_mul_legacy_f32_e32 v121, s68, v97
  3098: v_fmac_f32_e32 v105, v100, v52
  309c: v_rsq_f32_e32 v103, v102
  30a0: v_cndmask_b32_e64 v104, v104, -v104, vcc_lo
  30a8: v_mul_legacy_f32_e32 v118, v141, v97
  30ac: v_mul_legacy_f32_e32 v102, s38, v102
  30b0: v_fmac_f32_e32 v105, v99, v50
  30b4: v_fmac_f32_e32 v117, s95, v96
  30b8: v_fma_f32 v104, v104, 0.5, 0.5
  30c0: v_fmac_f32_e32 v118, v142, v96
  30c4: v_mov_b32_e32 v116, 1.0
  30c8: v_fma_f32 v109, v105, v51, -v101
  30d0: v_fma_f32 v103, v103, s2, 0xbc257eb5 clamp           ; 0xbc257eb5=-0.01010101f
  30dc: v_fma_f32 v111, v105, v52, -v100
  30e4: v_fma_f32 v113, v105, v50, -v99
  30ec: v_fmac_f32_e32 v121, s67, v96
  30f0: v_mul_legacy_f32_e32 v112, v109, v109
  30f4: v_sqrt_f32_e32 v103, v103
  30f8: v_mov_b32_e32 v115, v116
  30fc: v_fmac_f32_e32 v117, s66, v94
  3100: v_fmac_f32_e32 v118, s70, v94
  3104: v_fmac_f32_e32 v112, v111, v111
  3108: s_andn2_b32 vcc_lo, exec_lo, s75
  310c: v_fmac_f32_e32 v112, v113, v113
  3110: s_waitcnt lgkmcnt(0)
  3114: image_sample_lz v103, [v104,v103], s[16:23], s[24:27] dmask:0x1 dim:SQ_RSRC_IMG_2D
  3120: v_mul_legacy_f32_e32 v104, v101, v54
  3124: v_fmac_f32_e32 v104, v100, v55
  3128: v_fmac_f32_e32 v104, v99, v53
  312c: v_fma_f32 v107, v104, v54, -v101
  3134: v_fma_f32 v108, v104, v55, -v100
  313c: v_fma_f32 v104, v104, v53, -v99
  3144: v_mul_legacy_f32_e32 v110, v107, v107
  3148: v_fmac_f32_e32 v110, v108, v108
  314c: v_fmac_f32_e32 v110, v104, v104
  3150: v_rsq_f32_e32 v105, v110
  3154: v_rsq_f32_e32 v110, v112
  3158: v_mul_legacy_f32_e32 v112, v127, v95
  315c: v_fma_f32 v127, -s47, v94, -v121
  3164: v_mul_legacy_f32_e64 v114, v105, v140 clamp
  316c: v_fma_f32 v112, -v112, v112, 1.0 clamp
  3174: v_cndmask_b32_e64 v105, v92, v91, s1
  317c: v_mul_legacy_f32_e64 v110, v110, v140 clamp
  3184: v_fma_f32 v120, v114, v107, v101
  318c: v_fma_f32 v108, v114, v108, v100
  3194: v_fma_f32 v104, v114, v104, v99
  319c: v_fma_f32 v122, v110, v109, v101
  31a4: v_mul_legacy_f32_e32 v107, v120, v120
  31a8: v_fma_f32 v111, v110, v111, v100
  31b0: v_fma_f32 v114, v110, v113, v99
  31b8: v_mul_legacy_f32_e32 v110, v112, v112
  31bc: v_mul_legacy_f32_e32 v109, v122, v122
  31c0: v_fmac_f32_e32 v107, v108, v108
  31c4: v_mul_legacy_f32_e32 v106, v110, v106
  31c8: v_fmac_f32_e32 v109, v111, v111
  31cc: v_fmac_f32_e32 v107, v104, v104
  31d0: v_mul_legacy_f32_e32 v106, v106, v119
  31d4: v_fmac_f32_e32 v109, v114, v114
  31d8: v_rsq_f32_e32 v107, v107
  31dc: v_rsq_f32_e32 v123, v109
  31e0: v_mul_legacy_f32_e32 v109, v108, v107
  31e4: v_mul_legacy_f32_e32 v112, v104, v107
  31e8: v_mul_legacy_f32_e32 v104, v102, v106
  31ec: v_mul_legacy_f32_e32 v119, v107, v107
  31f0: v_mul_legacy_f32_e32 v110, v120, v107
  31f4: v_mul_legacy_f32_e32 v108, v111, v123
  31f8: v_mul_legacy_f32_e32 v113, v122, v123
  31fc: v_mul_legacy_f32_e32 v111, v114, v123
  3200: v_mul_legacy_f32_e32 v102, v119, v106
  3204: v_mov_b32_e32 v114, v116
  3208: v_cndmask_b32_e64 v106, v109, v108, s1
  3210: v_cndmask_b32_e64 v126, v110, v113, s1
  3218: v_cndmask_b32_e64 v119, v112, v111, s1
  3220: s_waitcnt vmcnt(0)
  3224: v_mul_legacy_f32_e32 v103, v104, v103
  3228: s_cbranch_vccnz 29                                   ; -> L_32a0
  322c: s_nop 0
  3230: s_lshl_b32 s2, s78, 5
  3234: v_cubema_f32 v114, v117, v127, v118
  323c: s_load_dwordx8 s[16:23], s[14:15], s2
  3244: v_cubesc_f32 v115, v117, v127, v118
  324c: v_mov_b32_e32 v116, 0x3fc00000                       ; 0x3fc00000=1.5f
  3254: v_cubetc_f32 v120, v117, v127, v118
  325c: v_rcp_f32_e64 v114, |v114|
  3264: v_cubeid_f32 v121, v117, v127, v118
  326c: s_movk_i32 s24, 0x92
  3270: s_mov_b32 s25, 0xc00000
  3278: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3280: s_mov_b32 s27, 0
  3284: v_mad_f32 v115, v115, v114, v116
  328c: v_mac_f32_e32 v116, v120, v114
  3290: s_waitcnt lgkmcnt(0)
  3294: image_sample_lz v[114:116], [v115,v116,v121], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
L_32a0:
  32a0: v_mov_b32_e32 v122, 1.0
  32a4: s_andn2_b32 vcc_lo, exec_lo, s7
  32a8: v_mov_b32_e32 v121, v122
  32ac: v_mov_b32_e32 v120, v122
  32b0: v_mov_b32_e32 v125, v122
  32b4: v_mov_b32_e32 v124, v122
  32b8: v_mov_b32_e32 v123, v122
  32bc: s_cbranch_vccnz 0x292                                ; -> L_3d08
  32c0: s_lshl_b32 s2, s77, 5
  32c4: v_cubema_f32 v123, v117, v127, v118
  32cc: s_load_dwordx8 s[16:23], s[14:15], s2
  32d4: v_cubetc_f32 v120, v117, v127, v118
  32dc: v_cubeid_f32 v121, v117, v127, v118
  32e4: v_cubesc_f32 v117, v117, v127, v118
  32ec: v_rcp_f32_e64 v118, |v123|
  32f4: v_mov_b32_e32 v122, 0x3fc00000                       ; 0x3fc00000=1.5f
  32fc: v_mul_legacy_f32_e32 v124, 0x42200000, v140          ; 0x42200000=40f
  3304: s_mov_b32 s24, 0
  3308: s_mov_b32 s25, 0xc00000
  3310: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3318: s_mov_b32 s27, 0
  331c: v_mov_b32_e32 v123, v124
  3320: v_sub_f32_e32 v128, v131, v95
  3324: v_mad_f32 v117, v117, v118, v122
  332c: v_mad_f32 v118, v120, v118, v122
  3334: v_sub_f32_e32 v120, v94, v119
  3338: s_waitcnt lgkmcnt(0)
  333c: image_sample_l v[123:125], [v117,v118,v121,v124], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  3348: v_sub_f32_e32 v117, v97, v126
  334c: v_sub_f32_e32 v118, v96, v106
  3350: v_fmac_f32_e32 v119, v120, v105
  3354: v_fmac_f32_e32 v126, v117, v105
  3358: v_fmac_f32_e32 v106, v118, v105
  335c: v_mul_legacy_f32_e32 v105, v126, v101
  3360: v_fmac_f32_e32 v105, v106, v100
  3364: v_fmac_f32_e32 v105, v119, v99
  3368: v_fmac_f32_e32 v128, v105, v105
  336c: v_sqrt_f32_e32 v117, v128
  3370: v_sub_f32_e32 v105, v105, v117
  3374: v_fma_f32 v101, v105, v126, -v101
  337c: v_fma_f32 v100, v105, v106, -v100
  3384: v_fma_f32 v99, v105, v119, -v99
  338c: v_mul_legacy_f32_e32 v106, s68, v101
  3390: v_mul_legacy_f32_e32 v105, v143, v101
  3394: v_mul_legacy_f32_e32 v101, v141, v101
  3398: v_fmac_f32_e32 v106, s67, v100
  339c: v_fmac_f32_e32 v105, s95, v100
  33a0: v_fmac_f32_e32 v101, v142, v100
  33a4: v_fmac_f32_e32 v106, s47, v99
  33a8: v_fmac_f32_e32 v105, s66, v99
  33ac: v_fmac_f32_e32 v101, s70, v99
  33b0: v_cubema_f32 v99, -v105, v106, -v101
  33b8: v_cubetc_f32 v100, -v105, v106, -v101
  33c0: v_cubesc_f32 v117, -v105, v106, -v101
  33c8: v_cubeid_f32 v101, -v105, v106, -v101
  33d0: v_rcp_f32_e64 v99, |v99|
  33d8: v_mad_f32 v117, v117, v99, v122
  33e0: v_mac_f32_e32 v122, v100, v99
  33e4: image_sample_l v[120:122], [v117,v122,v101,v98], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_CUBE
  33f0: s_branch 0x245                                       ; -> L_3d08
  33f4: s_nop 0
L_33f8:
  33f8: v_mov_b32_e32 v122, 1.0
  33fc: v_mov_b32_e32 v102, 0
  3400: v_mov_b32_e32 v111, v94
  3404: v_mov_b32_e32 v113, v97
  3408: v_mov_b32_e32 v108, v96
  340c: v_mov_b32_e32 v112, v94
  3410: v_mov_b32_e32 v103, v102
  3414: v_mov_b32_e32 v110, v97
  3418: v_mov_b32_e32 v109, v96
  341c: v_mov_b32_e32 v121, v122
  3420: v_mov_b32_e32 v120, v122
  3424: v_mov_b32_e32 v125, v122
  3428: v_mov_b32_e32 v124, v122
  342c: v_mov_b32_e32 v123, v122
  3430: v_mov_b32_e32 v116, v122
  3434: v_mov_b32_e32 v115, v122
  3438: v_mov_b32_e32 v114, v122
  343c: v_mov_b32_e32 v107, v122
  3440: v_mov_b32_e32 v104, v102
  3444: s_mov_b32 s5, exec_lo
  3448: v_cmpx_gt_f32_e32 0x80000000, v105                   ; 0x80000000=-0f
  3450: s_cbranch_execz 0x22b                                ; -> L_3d00
  3454: s_nop 0
  3458: v_mul_legacy_f32_e32 v102, s68, v101
  345c: v_mul_legacy_f32_e32 v107, v143, v101
  3460: s_buffer_load_dwordx8 s[16:23], s[32:35], s79
  3468: v_sub_f32_e64 v108, 0, s52
  3470: v_mov_b32_e32 v109, s52
  3474: v_fma_f32 v118, -v100, s67, -v102
  347c: v_fma_f32 v119, -v100, s95, -v107
  3484: v_sub_f32_e32 v107, 0, v140
  3488: s_waitcnt lgkmcnt(0)
  348c: v_readfirstlane_b32 s19, v108
  3490: v_mul_legacy_f32_e32 v125, s68, v140
  3494: v_fmac_f32_e64 v118, -v99, s47
  349c: v_fmac_f32_e64 v119, -v99, s66
  34a4: v_readfirstlane_b32 s20, v107
  34a8: v_mul_legacy_f32_e32 v121, s47, v140
  34ac: v_cmp_le_f32_e64 s2, 0, v118
  34b4: v_cmp_le_f32_e32 vcc_lo, 0, v119
  34b8: v_fma_f32 v108, -v119, v143, -v101
  34c0: v_fma_f32 v112, -v119, s95, -v100
  34c8: v_fma_f32 v113, -v118, s68, -v101
  34d0: v_cndmask_b32_e64 v110, s20, v126, s2
  34d8: v_cndmask_b32_e32 v109, s19, v109, vcc_lo
  34dc: v_fma_f32 v114, -v119, s66, -v99
  34e4: v_fma_f32 v115, -v118, s67, -v100
  34ec: v_fma_f32 v120, -v118, s47, -v99
  34f4: v_fmac_f32_e64 v108, -v110, s68
  34fc: v_fmac_f32_e64 v112, -v110, s67
  3504: v_fmac_f32_e64 v113, -v109, v143
  350c: v_fmac_f32_e64 v114, -v110, s47
  3514: v_fmac_f32_e64 v115, -v109, s95
  351c: v_mul_legacy_f32_e32 v116, v108, v108
  3520: v_fmac_f32_e64 v120, -v109, s66
  3528: v_mul_legacy_f32_e32 v110, v113, v113
  352c: v_mul_legacy_f32_e32 v126, s52, v143
  3530: v_fmac_f32_e32 v116, v112, v112
  3534: v_fma_f32 v104, v129, v95, s42 clamp
  353c: v_fmac_f32_e32 v110, v115, v115
  3540: v_mul_legacy_f32_e32 v128, s67, v140
  3544: v_mul_legacy_f32_e64 v129, s66, s52
  354c: v_fmac_f32_e32 v116, v114, v114
  3550: v_fmac_f32_e32 v110, v120, v120
  3554: v_subrev_f32_e32 v123, v126, v125
  3558: v_rsq_f32_e32 v116, v116
  355c: v_mul_legacy_f32_e64 v122, s95, s52
  3564: v_subrev_f32_e32 v124, v122, v128
  3568: v_subrev_f32_e32 v133, v129, v121
  356c: v_add_f32_e32 v111, v124, v100
  3570: v_rsq_f32_e32 v102, v110
  3574: v_mul_legacy_f32_e32 v107, v116, v108
  3578: v_mul_legacy_f32_e32 v109, v116, v112
  357c: v_mul_legacy_f32_e32 v112, v116, v114
  3580: v_subrev_f32_e32 v108, v128, v100
  3584: v_add_f32_e32 v114, v128, v100
  3588: v_mul_legacy_f32_e32 v107, s68, v107
  358c: v_add_f32_e32 v116, v121, v99
  3590: v_subrev_f32_e32 v108, v122, v108
  3594: v_mul_legacy_f32_e32 v110, v102, v113
  3598: v_fmac_f32_e32 v107, s67, v109
  359c: v_mul_legacy_f32_e32 v113, v102, v115
  35a0: v_mul_legacy_f32_e32 v102, v102, v120
  35a4: v_subrev_f32_e32 v109, v125, v101
  35a8: v_mul_legacy_f32_e32 v110, v143, v110
  35ac: v_fmac_f32_e32 v107, s47, v112
  35b0: v_subrev_f32_e32 v112, v121, v99
  35b4: v_add_f32_e32 v114, v122, v114
  35b8: v_add_f32_e32 v115, v133, v99
  35bc: v_fmac_f32_e32 v110, s95, v113
  35c0: v_add_f32_e32 v113, v125, v101
  35c4: v_add_f32_e32 v116, v129, v116
  35c8: v_subrev_f32_e32 v124, v124, v100
  35cc: v_cvt_f32_f16_e32 v130, s23
  35d0: v_fmac_f32_e32 v110, s66, v102
  35d4: v_cndmask_b32_e64 v102, v107, -v107, s2
  35dc: v_subrev_f32_e32 v107, v126, v109
  35e0: v_add_f32_e32 v113, v126, v113
  35e4: v_subrev_f32_e32 v109, v129, v112
  35e8: v_add_f32_e32 v112, v123, v101
  35ec: v_subrev_f32_e32 v123, v123, v101
  35f0: v_mul_legacy_f32_e32 v120, v107, v107
  35f4: v_mul_legacy_f32_e32 v122, v113, v113
  35f8: v_subrev_f32_e32 v126, v133, v99
  35fc: v_mul_legacy_f32_e32 v121, v112, v112
  3600: v_mul_legacy_f32_e32 v125, v123, v123
  3604: v_fmac_f32_e32 v120, v108, v108
  3608: v_fmac_f32_e32 v122, v114, v114
  360c: v_mul_legacy_f32_e32 v103, v127, v95
  3610: v_fmac_f32_e32 v121, v111, v111
  3614: v_fmac_f32_e32 v125, v124, v124
  3618: v_fmac_f32_e32 v120, v109, v109
  361c: v_fmac_f32_e32 v122, v116, v116
  3620: v_cvt_f32_f16_sdwa v127, s23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  3628: v_fmac_f32_e32 v121, v115, v115
  362c: v_fmac_f32_e32 v125, v126, v126
  3630: v_rsq_f32_e32 v120, v120
  3634: v_fma_f32 v102, v102, v130, v127 clamp
  363c: v_cndmask_b32_e64 v110, v110, -v110, vcc_lo
  3644: s_lshr_b32 s21, s46, 16
  3648: v_cvt_f32_f16_e32 v132, s46
  364c: v_rsq_f32_e32 v121, v121
  3650: v_cvt_f32_f16_e32 v131, s21
  3654: v_mul_legacy_f32_e32 v108, v120, v108
  3658: v_mul_legacy_f32_e32 v107, v120, v107
  365c: v_mul_legacy_f32_e32 v109, v120, v109
  3660: v_rsq_f32_e32 v122, v122
  3664: v_fma_f32 v110, v110, v132, v131 clamp
  366c: v_fma_f32 v103, -v103, v103, 1.0 clamp
  3674: v_mul_legacy_f32_e32 v115, v121, v115
  3678: v_mul_legacy_f32_e32 v111, v121, v111
  367c: v_rsq_f32_e32 v125, v125
  3680: v_mul_legacy_f32_e32 v112, v121, v112
  3684: v_mov_b32_e32 v127, 0x40400000                       ; 0x40400000=3f
  368c: v_mul_legacy_f32_e32 v120, v115, v108
  3690: v_mul_legacy_f32_e32 v116, v122, v116
  3694: v_mul_legacy_f32_e32 v114, v122, v114
  3698: v_mul_legacy_f32_e32 v113, v122, v113
  369c: v_mul_legacy_f32_e32 v121, v112, v109
  36a0: v_fma_f32 v120, v111, v109, -v120
  36a8: v_mul_legacy_f32_e32 v128, v116, v111
  36ac: v_mul_legacy_f32_e32 v122, v125, v124
  36b0: v_mul_legacy_f32_e32 v123, v125, v123
  36b4: v_mul_legacy_f32_e32 v125, v125, v126
  36b8: v_mul_legacy_f32_e32 v130, v113, v115
  36bc: v_fma_f32 v126, v114, v115, -v128
  36c4: v_mul_legacy_f32_e32 v124, v111, v107
  36c8: v_mul_legacy_f32_e32 v131, v114, v112
  36cc: v_fma_f32 v121, v115, v107, -v121
  36d4: v_mul_legacy_f32_e32 v129, v120, v120
  36d8: v_fma_f32 v128, v116, v112, -v130
  36e0: v_mul_legacy_f32_e32 v130, v125, v114
  36e4: v_mul_legacy_f32_e32 v132, v126, v126
  36e8: v_mul_legacy_f32_e32 v133, v123, v116
  36ec: v_fma_f32 v124, v112, v108, -v124
  36f4: v_fmac_f32_e32 v129, v121, v121
  36f8: v_fma_f32 v130, v122, v116, -v130
  3700: v_fma_f32 v131, v113, v111, -v131
  3708: v_fmac_f32_e32 v132, v128, v128
  370c: v_mul_legacy_f32_e32 v134, v122, v113
  3710: v_fmac_f32_e32 v129, v124, v124
  3714: v_fma_f32 v133, v125, v113, -v133
  371c: v_mul_legacy_f32_e32 v135, v130, v130
  3720: v_fmac_f32_e32 v132, v131, v131
  3724: v_mul_f32_e32 v103, v103, v102
  3728: v_rsq_f32_e32 v129, v129
  372c: v_mac_f32_e32 v127, -2.0, v102
  3730: v_fma_f32 v134, v123, v114, -v134
  3738: v_fmac_f32_e32 v135, v133, v133
  373c: v_mul_legacy_f32_e32 v104, v104, v106
  3740: v_rsq_f32_e32 v102, v132
  3744: v_mul_f32_e32 v103, v103, v110
  3748: v_fma_f32 v132, v110, -2.0, 0x40400000               ; 0x40400000=3f
  3754: v_fmac_f32_e32 v135, v134, v134
  3758: v_mul_legacy_f32_e32 v136, v123, v108
  375c: v_mul_legacy_f32_e32 v106, v129, v121
  3760: v_mul_legacy_f32_e32 v110, v129, v120
  3764: v_mul_legacy_f32_e32 v120, v122, v109
  3768: v_rsq_f32_e32 v121, v135
  376c: v_mul_legacy_f32_e32 v135, v125, v107
  3770: v_mul_legacy_f32_e32 v126, v102, v126
  3774: v_mul_legacy_f32_e32 v124, v129, v124
  3778: v_fma_f32 v120, v125, v108, -v120
  3780: v_mul_legacy_f32_e32 v128, v102, v128
  3784: v_fma_f32 v129, v123, v109, -v135
  378c: v_mul_legacy_f32_e32 v135, v110, v126
  3790: v_mul_legacy_f32_e32 v102, v102, v131
  3794: v_mul_legacy_f32_e32 v137, v120, v120
  3798: v_mul_legacy_f32_e32 v130, v121, v130
  379c: v_fma_f32 v131, v122, v107, -v136
  37a4: v_fmac_f32_e32 v135, v106, v128
  37a8: v_mul_legacy_f32_e32 v133, v121, v133
  37ac: v_fmac_f32_e32 v137, v129, v129
  37b0: v_mul_legacy_f32_e32 v126, v126, v130
  37b4: s_mov_b32 s2, 0x3c9f7a3d                             ; 0x3c9f7a3d=0.01946747f
  37bc: v_fmac_f32_e32 v135, v124, v102
  37c0: v_mul_legacy_f32_e32 v121, v121, v134
  37c4: v_fmac_f32_e32 v137, v131, v131
  37c8: v_fmac_f32_e32 v126, v128, v133
  37cc: v_mul_legacy_f32_e32 v104, v104, v127
  37d0: v_fma_f32 v128, 0xbb8edf71, |v135|, s2               ; 0xbb8edf71=-0.004360132f
  37dc: v_mul_f32_e32 v103, v103, v103
  37e0: v_rsq_f32_e32 v127, v137
  37e4: v_fmac_f32_e32 v126, v102, v121
  37e8: v_mul_legacy_f32_e32 v104, v104, v132
  37ec: v_fma_f32 v102, v128, |v135|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  37f8: v_sub_f32_e64 v128, 1.0, |v135|
  3800: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v135            ; 0x80000000=-0f
  3808: v_fma_f32 v132, 0xbb8edf71, |v126|, s2               ; 0xbb8edf71=-0.004360132f
  3814: v_mul_legacy_f32_e32 v134, v104, v103
  3818: v_fma_f32 v102, v102, |v135|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  3824: v_sqrt_f32_e32 v104, v128
  3828: v_mul_legacy_f32_e32 v103, v127, v120
  382c: v_mul_legacy_f32_e32 v128, v127, v129
  3830: v_mul_legacy_f32_e32 v127, v127, v131
  3834: v_fma_f32 v102, v102, |v135|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  3840: v_fma_f32 v120, v132, |v126|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  384c: v_mul_legacy_f32_e32 v129, v130, v103
  3850: v_mul_legacy_f32_e32 v103, v103, v110
  3854: v_sub_f32_e64 v130, 1.0, |v126|
  385c: v_fma_f32 v102, v102, |v135|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  3868: v_fma_f32 v120, v120, |v126|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  3874: v_fmac_f32_e32 v129, v133, v128
  3878: v_fmac_f32_e32 v103, v128, v106
  387c: v_sqrt_f32_e32 v130, v130
  3880: v_mul_legacy_f32_e32 v131, v102, v104
  3884: v_fma_f32 v102, -v102, v104, 0x40490fdb              ; 0x40490fdb=3.141593f
  3890: v_mul_legacy_f32_e32 v104, v141, v54
  3894: v_fmac_f32_e32 v129, v121, v127
  3898: v_fma_f32 v120, v120, |v126|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  38a4: v_fmac_f32_e32 v103, v127, v124
  38a8: v_cndmask_b32_e32 v102, v102, v131, vcc_lo
  38ac: v_fmac_f32_e32 v104, v142, v55
  38b0: v_fma_f32 v121, 0xbb8edf71, |v129|, s2               ; 0xbb8edf71=-0.004360132f
  38bc: v_sub_f32_e64 v106, 1.0, |v129|
  38c4: v_fma_f32 v120, v120, |v126|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  38d0: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v126            ; 0x80000000=-0f
  38d8: v_fmac_f32_e64 v104, v53, s70 clamp
  38e0: v_fma_f32 v110, v121, |v129|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  38ec: v_mul_legacy_f32_e32 v121, v141, v51
  38f0: v_fma_f32 v126, 0xbb8edf71, |v103|, s2               ; 0xbb8edf71=-0.004360132f
  38fc: v_sqrt_f32_e32 v106, v106
  3900: v_add_f32_e32 v104, 0x3a83126f, v104                 ; 0x3a83126f=0.001f
  3908: v_fma_f32 v110, v110, |v129|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  3914: v_fmac_f32_e32 v121, v142, v52
  3918: v_fma_f32 v126, v126, |v103|, 0xbd38da84             ; 0xbd38da84=-0.04513027f
  3924: v_mul_legacy_f32_e32 v131, v120, v130
  3928: v_fma_f32 v124, v141, -v104, v54
  3930: v_fma_f32 v127, v142, -v104, v55
  3938: v_fmac_f32_e64 v121, v50, s70 clamp
  3940: v_fma_f32 v110, v110, |v129|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  394c: v_fma_f32 v104, s70, -v104, v53
  3954: v_mul_legacy_f32_e32 v128, v141, v124
  3958: v_fma_f32 v120, -v120, v130, 0x40490fdb              ; 0x40490fdb=3.141593f
  3964: v_add_f32_e32 v121, 0x3a83126f, v121                 ; 0x3a83126f=0.001f
  396c: v_sub_f32_e64 v130, 1.0, |v103|
  3974: v_fma_f32 v126, v126, |v103|, 0x3db42b3c             ; 0x3db42b3c=0.08797309f
  3980: v_fmac_f32_e32 v128, v142, v127
  3984: v_fma_f32 v110, v110, |v129|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  3990: v_fma_f32 v132, v141, -v121, v51
  3998: v_cndmask_b32_e32 v120, v120, v131, vcc_lo
  399c: v_fma_f32 v126, v126, |v103|, 0xbe5bae85             ; 0xbe5bae85=-0.2145329f
  39a8: v_fmac_f32_e32 v128, s70, v104
  39ac: v_mul_legacy_f32_e32 v131, v110, v106
  39b0: v_fma_f32 v106, -v110, v106, 0x40490fdb              ; 0x40490fdb=3.141593f
  39bc: v_sqrt_f32_e32 v130, v130
  39c0: v_mul_legacy_f32_e32 v133, v141, v132
  39c4: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v129            ; 0x80000000=-0f
  39cc: v_fma_f32 v126, v126, |v103|, 0x3fc90fdb             ; 0x3fc90fdb=1.570796f
  39d8: v_add_f32_e32 v102, 0xc0c90fdb, v102                 ; 0xc0c90fdb=-6.283185f
  39e0: v_rcp_f32_e32 v110, v128
  39e4: v_fma_f32 v128, v142, -v121, v52
  39ec: v_fma_f32 v121, s70, -v121, v50
  39f4: v_cndmask_b32_e32 v106, v106, v131, vcc_lo
  39f8: v_cmp_gt_f32_e32 vcc_lo, 0x80000000, v103            ; 0x80000000=-0f
  3a00: v_mul_legacy_f32_e32 v129, v126, v130
  3a04: v_fmac_f32_e32 v133, v142, v128
  3a08: v_fma_f32 v126, -v126, v130, 0x40490fdb              ; 0x40490fdb=3.141593f
  3a14: v_subrev_f32_e32 v130, s17, v22
  3a18: v_add_f32_e32 v102, v102, v120
  3a1c: v_mul_legacy_f32_e32 v110, v105, v110
  3a20: v_fmac_f32_e32 v133, s70, v121
  3a24: v_cndmask_b32_e32 v103, v126, v129, vcc_lo
  3a28: v_subrev_f32_e32 v126, s16, v21
  3a2c: v_add_f32_e32 v102, v102, v106
  3a30: v_fma_f32 v124, v124, v110, v130
  3a38: v_rcp_f32_e32 v120, v133
  3a3c: v_mul_legacy_f32_e32 v107, v10, v107
  3a40: v_subrev_f32_e32 v129, s18, v23
  3a44: v_fma_f32 v106, v127, v110, v126
  3a4c: v_mul_legacy_f32_e32 v127, s68, v124
  3a50: v_mul_legacy_f32_e32 v113, v10, v113
  3a54: v_fmac_f32_e32 v107, v9, v108
  3a58: v_fma_f32 v104, v104, v110, v129
  3a60: v_mul_legacy_f32_e32 v110, v10, v112
  3a64: v_fmac_f32_e32 v127, s67, v106
  3a68: v_mul_legacy_f32_e32 v108, v105, v120
  3a6c: v_mul_legacy_f32_e32 v120, v143, v124
  3a70: v_fmac_f32_e64 v107, v8, v109 clamp
  3a78: v_fmac_f32_e32 v110, v9, v111
  3a7c: v_fmac_f32_e32 v127, s47, v104
  3a80: v_fmac_f32_e32 v130, v132, v108
  3a84: v_fmac_f32_e32 v120, s95, v106
  3a88: v_fmac_f32_e32 v126, v128, v108
  3a8c: v_fmac_f32_e32 v129, v121, v108
  3a90: v_fmac_f32_e64 v110, v8, v115 clamp
  3a98: v_mul_legacy_f32_e32 v106, s68, v130
  3a9c: v_fmac_f32_e32 v120, s66, v104
  3aa0: v_med3_f32 v104, v127, s20, v140
  3aa8: v_mul_legacy_f32_e32 v121, v143, v130
  3aac: v_fmac_f32_e32 v113, v9, v114
  3ab0: v_fmac_f32_e32 v106, s67, v126
  3ab4: v_med3_f32 v108, v120, s19, s52
  3abc: v_fma_f32 v109, s68, v104, v101
  3ac4: v_fma_f32 v111, s67, v104, v100
  3acc: v_fmac_f32_e32 v121, s95, v126
  3ad0: v_fmac_f32_e32 v106, s47, v129
  3ad4: v_fma_f32 v115, s47, v104, v99
  3adc: v_fmac_f32_e32 v109, v143, v108
  3ae0: v_fmac_f32_e32 v111, s95, v108
  3ae4: v_fmac_f32_e32 v121, s66, v129
  3ae8: v_med3_f32 v112, v106, s20, v140
  3af0: v_fmac_f32_e32 v115, s66, v108
  3af4: v_mul_legacy_f32_e32 v104, v109, v109
  3af8: v_add_f32_e32 v110, v110, v107
  3afc: v_med3_f32 v124, v121, s19, s52
  3b04: v_fmac_f32_e32 v101, s68, v112
  3b08: v_fmac_f32_e32 v100, s67, v112
  3b0c: v_fmac_f32_e32 v104, v111, v111
  3b10: v_fmac_f32_e32 v99, s47, v112
  3b14: v_mul_legacy_f32_e32 v108, v10, v123
  3b18: v_fmac_f32_e32 v101, v143, v124
  3b1c: v_fmac_f32_e32 v100, s95, v124
  3b20: v_fmac_f32_e32 v104, v115, v115
  3b24: v_fmac_f32_e32 v99, s66, v124
  3b28: v_add_f32_e32 v102, v102, v103
  3b2c: v_mul_legacy_f32_e32 v112, v101, v101
  3b30: v_fmac_f32_e64 v113, v8, v116 clamp
  3b38: v_add_f32_e32 v104, 0x358637bd, v104                 ; 0x358637bd=1e-06f
  3b40: v_fmac_f32_e32 v108, v9, v122
  3b44: v_max_f32_e32 v102, 0, v102
  3b48: v_fmac_f32_e32 v112, v100, v100
  3b4c: v_add_f32_e32 v103, v110, v113
  3b50: v_rsq_f32_e32 v107, v104
  3b54: v_mul_legacy_f32_e32 v104, s38, v134
  3b58: v_fmac_f32_e64 v108, v8, v125 clamp
  3b60: v_fmac_f32_e32 v112, v99, v99
  3b64: v_mov_b32_e32 v116, 1.0
  3b68: s_andn2_b32 vcc_lo, exec_lo, s75
  3b6c: v_mul_legacy_f32_e32 v104, v104, v102
  3b70: v_add_f32_e32 v103, v103, v108
  3b74: v_add_f32_e32 v112, 0x358637bd, v112                 ; 0x358637bd=1e-06f
  3b7c: v_max_f32_e64 v108, v117, v117 clamp
  3b84: v_mul_legacy_f32_e32 v110, v109, v107
  3b88: v_mul_legacy_f32_e32 v109, v111, v107
  3b8c: v_mul_legacy_f32_e32 v114, v107, v107
  3b90: v_rsq_f32_e32 v102, v112
  3b94: v_mul_legacy_f32_e32 v112, v115, v107
  3b98: v_mul_legacy_f32_e32 v111, v141, v110
  3b9c: v_fmac_f32_e32 v103, 4.0, v108
  3ba0: v_mul_legacy_f32_e32 v108, 0x3d22f983, v104          ; 0x3d22f983=0.03978873f
  3ba8: v_mul_legacy_f32_e32 v114, v114, v134
  3bac: v_mov_b32_e32 v115, v116
  3bb0: v_fmac_f32_e32 v111, v142, v109
  3bb4: v_mul_legacy_f32_e32 v103, v108, v103
  3bb8: v_mul_legacy_f32_e32 v113, v101, v102
  3bbc: v_mul_legacy_f32_e32 v108, v100, v102
  3bc0: v_fma_f32 v101, s70, -v112, -v111 clamp
  3bc8: v_mul_legacy_f32_e32 v111, v99, v102
  3bcc: v_cndmask_b32_e64 v99, v127, v106, s1
  3bd4: v_cndmask_b32_e64 v100, v120, v121, s1
  3bdc: v_mul_legacy_f32_e32 v102, v114, v101
  3be0: v_mov_b32_e32 v114, v116
  3be4: s_cbranch_vccnz 28                                   ; -> L_3c58
  3be8: s_lshr_b32 s2, s48, 16
  3bec: v_sub_f32_e32 v116, 1.0, v105
  3bf0: v_cvt_f32_f16_e32 v106, s2
  3bf4: s_lshl_b32 s2, s78, 5
  3bf8: v_mul_legacy_f32_e32 v115, v138, v118
  3bfc: s_load_dwordx8 s[16:23], s[14:15], s2
  3c04: v_cvt_f32_f16_e32 v101, s48
  3c08: v_mul_legacy_f32_e32 v114, s29, v119
  3c0c: v_rcp_f32_e64 v116, v116 div:2
  3c14: v_mul_legacy_f32_e32 v106, v106, v115
  3c18: s_movk_i32 s24, 0x92
  3c1c: s_mov_b32 s25, 0xc00000
  3c24: v_mul_legacy_f32_e32 v101, v101, v114
  3c28: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  3c30: s_mov_b32 s27, 0
  3c34: v_fma_f32 v101, v101, v116, 0.5
  3c3c: v_fma_f32 v106, -v106, v116, 0.5
  3c44: s_waitcnt lgkmcnt(0)
  3c48: image_sample_lz v[114:116], [v101,v106], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3c54: s_nop 0
L_3c58:
  3c58: v_mov_b32_e32 v122, 1.0
  3c5c: s_andn2_b32 vcc_lo, exec_lo, s7
  3c60: v_mov_b32_e32 v121, v122
  3c64: v_mov_b32_e32 v120, v122
  3c68: v_mov_b32_e32 v125, v122
  3c6c: v_mov_b32_e32 v124, v122
  3c70: v_mov_b32_e32 v123, v122
  3c74: s_cbranch_vccnz 34                                   ; -> L_3d00
  3c78: s_lshl_b32 s2, s77, 5
  3c7c: v_sub_f32_e32 v101, 1.0, v105
  3c80: s_load_dwordx8 s[16:23], s[14:15], s2
  3c88: v_add_f32_e32 v106, s29, v138
  3c8c: v_mul_legacy_f32_e32 v105, -0.5, v105
  3c90: v_mul_legacy_f32_e32 v117, s50, v119
  3c94: v_rcp_f32_e32 v101, v101
  3c98: v_mul_legacy_f32_e32 v118, s51, v118
  3c9c: v_fma_f32 v100, v100, s50, s36
  3ca4: v_mul_legacy_f32_e64 v105, v105, v106 clamp
  3cac: v_fma_f32 v99, -v99, s51, s49
  3cb4: s_movk_i32 s24, 0x92
  3cb8: s_mov_b32 s25, 0xc00000
  3cc0: s_mov_b32 s26, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  3cc8: v_mul_legacy_f32_e32 v105, v139, v105
  3ccc: s_mov_b32 s27, 0
  3cd0: v_fma_f32 v106, v117, v101, s36
  3cd8: v_fma_f32 v101, -v118, v101, s49
  3ce0: s_waitcnt lgkmcnt(0)
  3ce4: image_sample_l v[123:125], [v106,v101,v105], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3cf0: image_sample_l v[120:122], [v100,v99,v98], s[16:23], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  3cfc: s_nop 0
L_3d00:
  3d00: s_mov_b32 exec_lo, s5
  3d04: s_nop 0
L_3d08:
  3d08: v_mov_b32_e32 v99, v96
  3d0c: v_mov_b32_e32 v101, v97
  3d10: v_mov_b32_e32 v100, v94
  3d14: s_nop 0
L_3d18:
  3d18: s_lshr_b32 s2, s37, 9
  3d1c: s_add_u32 s5, s79, 16
  3d20: v_cvt_f32_ubyte0_e32 v96, s2
  3d24: s_buffer_load_dword s5, s[32:35], s5
  3d2c: s_load_dwordx4 s[16:19], s[8:9], 0x3c0
  3d34: s_lshl_b32 s2, s6, 5
  3d38: s_waitcnt vmcnt(1)
  3d3c: v_add_f32_e32 v105, -1.0, v123
  3d40: s_and_b32 s2, 0x7fe0, s2
  3d48: v_mul_legacy_f32_e32 v98, 0x3b808081, v96            ; 0x3b808081=0.003921569f
  3d50: v_add_f32_e32 v97, -1.0, v124
  3d54: v_add_f32_e32 v96, -1.0, v125
  3d58: v_cvt_f32_f16_e32 v128, s2
  3d5c: s_andn2_b32 vcc_lo, exec_lo, s75
  3d60: v_fma_f32 v97, v98, v97, 1.0
  3d68: v_fma_f32 v96, v98, v96, 1.0
  3d70: v_fma_f32 v98, v98, v105, 1.0
  3d78: v_mov_b32_e32 v106, v128
  3d7c: s_waitcnt lgkmcnt(0)
  3d80: s_and_b32 s5, 0x1ff, s5
  3d88: s_lshl_b32 s5, s5, 4
  3d8c: s_buffer_load_dwordx4 s[16:19], s[16:19], s5
  3d94: s_waitcnt lgkmcnt(0)
  3d98: v_mul_legacy_f32_e64 v119, s16, s19
  3da0: v_mul_legacy_f32_e64 v126, s17, s19
  3da8: v_mul_legacy_f32_e64 v127, s18, s19
  3db0: v_mov_b32_e32 v105, v119
  3db4: v_mov_b32_e32 v118, v126
  3db8: v_mov_b32_e32 v117, v127
  3dbc: s_cbranch_vccnz 44                                   ; -> L_3e70
  3dc0: s_and_b32 s2, s4, 0xffffff
  3dc8: s_cmp_eq_u32 s2, 0
  3dcc: s_cbranch_scc1 22                                    ; -> L_3e28
  3dd0: v_cvt_f32_ubyte0_e32 v105, s2
  3dd4: v_cvt_f32_ubyte1_e32 v106, s2
  3dd8: s_waitcnt vmcnt(0)
  3ddc: v_cvt_f32_ubyte2_e32 v116, s2
  3de0: v_sub_f32_e32 v115, 1.0, v115
  3de4: v_mul_legacy_f32_e32 v105, 0x3b808081, v105          ; 0x3b808081=0.003921569f
  3dec: v_mul_legacy_f32_e32 v106, 0x3b808081, v106          ; 0x3b808081=0.003921569f
  3df4: v_mul_legacy_f32_e32 v116, 0x3b808081, v116          ; 0x3b808081=0.003921569f
  3dfc: v_add_f32_e64 v105, v105, v115 clamp
  3e04: v_add_f32_e64 v106, v106, v115 clamp
  3e0c: v_add_f32_e64 v116, v116, v115 clamp
  3e14: v_mul_legacy_f32_e32 v105, v105, v114
  3e18: v_mul_legacy_f32_e32 v115, v106, v114
  3e1c: v_mul_legacy_f32_e32 v116, v116, v114
  3e20: v_mov_b32_e32 v114, v105
  3e24: s_nop 0
L_3e28:
  3e28: v_cvt_f32_f16_e32 v105, s41
  3e2c: s_waitcnt vmcnt(0)
  3e30: v_sub_f32_e32 v106, 1.0, v114
  3e34: v_sub_f32_e32 v117, 1.0, v116
  3e38: v_fma_f32 v95, v105, v95, s3 clamp
  3e40: v_sub_f32_e32 v105, 1.0, v115
  3e44: v_fmac_f32_e32 v114, v95, v106
  3e48: v_fmac_f32_e32 v115, v95, v105
  3e4c: v_fmac_f32_e32 v116, v95, v117
  3e50: v_mul_legacy_f32_e32 v106, 0x3eaaaaab, v128          ; 0x3eaaaaab=0.3333333f
  3e58: v_mul_legacy_f32_e32 v105, v119, v114
  3e5c: v_add_f32_e32 v95, v114, v115
  3e60: v_mul_legacy_f32_e32 v118, v126, v115
  3e64: v_mul_legacy_f32_e32 v117, v127, v116
  3e68: v_add_f32_e32 v95, v95, v116
  3e6c: v_mul_legacy_f32_e32 v106, v106, v95
L_3e70:
  3e70: s_add_u32 s30, s79, 24
  3e74: v_mov_b32_e32 v95, 1.0
  3e78: s_buffer_load_dword s2, s[32:35], s30
  3e80: s_waitcnt vmcnt(0)
  3e84: v_mov_b32_e32 v114, v95
  3e88: v_mov_b32_e32 v115, v95
  3e8c: s_waitcnt lgkmcnt(0)
  3e90: v_lshrrev_b32_e64 v116, 18, s2
  3e98: s_and_b32 s3, 0x40000, s2
  3ea0: s_cmp_eq_u32 s3, 0
  3ea4: v_and_b32_e32 v116, 1, v116
  3ea8: s_cselect_b32 vcc_lo, exec_lo, 0
  3eac: v_cmp_eq_u32_e64 s2, 1, v116
  3eb4: s_cbranch_vccnz 12                                   ; -> L_3ee8
  3eb8: v_mul_legacy_f32_e32 v95, 0xbfb8aa3b, v49            ; 0xbfb8aa3b=-1.442695f
  3ec0: v_mul_legacy_f32_e32 v114, 0xbfb8aa3b, v48           ; 0xbfb8aa3b=-1.442695f
  3ec8: v_mul_legacy_f32_e32 v115, 0xbfb8aa3b, v47           ; 0xbfb8aa3b=-1.442695f
  3ed0: v_mul_legacy_f32_e32 v95, v95, v93
  3ed4: v_mul_legacy_f32_e32 v114, v114, v93
  3ed8: v_mul_legacy_f32_e32 v93, v115, v93
  3edc: v_exp_f32_e32 v115, v95
  3ee0: v_exp_f32_e32 v114, v114
  3ee4: v_exp_f32_e32 v95, v93
L_3ee8:
  3ee8: s_andn2_b32 vcc_lo, exec_lo, s2
  3eec: s_cbranch_vccnz 8                                    ; -> L_3f10
  3ef0: v_max_f32_e64 v93, -v94, 0
  3ef8: v_mul_legacy_f32_e32 v94, v93, v93
  3efc: v_mul_legacy_f32_e32 v93, v94, v93
  3f00: v_mul_legacy_f32_e32 v115, v93, v115
  3f04: v_mul_legacy_f32_e32 v114, v93, v114
  3f08: v_mul_legacy_f32_e32 v95, v93, v95
  3f0c: s_nop 0
L_3f10:
  3f10: v_sub_f32_e32 v93, v101, v42
  3f14: v_sub_f32_e32 v119, v110, v42
  3f18: v_sub_f32_e32 v124, v99, v43
  3f1c: v_sub_f32_e32 v129, v113, v42
  3f20: v_sub_f32_e32 v94, v109, v43
  3f24: v_mul_legacy_f32_e32 v125, v93, v93
  3f28: v_mul_legacy_f32_e32 v126, v119, v119
  3f2c: v_sub_f32_e32 v131, v100, v37
  3f30: v_sub_f32_e32 v123, v112, v37
  3f34: v_sub_f32_e32 v128, v108, v43
  3f38: v_fmac_f32_e32 v125, v124, v124
  3f3c: v_mul_legacy_f32_e32 v127, v129, v129
  3f40: v_fmac_f32_e32 v126, v94, v94
  3f44: v_sub_f32_e32 v132, v111, v37
  3f48: v_mul_legacy_f32_e32 v105, v115, v105
  3f4c: v_fmac_f32_e32 v125, v131, v131
  3f50: v_fmac_f32_e32 v127, v128, v128
  3f54: v_fmac_f32_e32 v126, v123, v123
  3f58: v_mul_legacy_f32_e32 v115, v114, v118
  3f5c: v_mul_legacy_f32_e32 v114, v95, v117
  3f60: v_rsq_f32_e32 v125, v125
  3f64: v_fmac_f32_e32 v127, v132, v132
  3f68: v_mul_legacy_f32_e32 v130, v10, v101
  3f6c: v_mul_legacy_f32_e32 v116, v10, v110
  3f70: s_lshr_b32 s2, s6, 16
  3f74: v_rsq_f32_e32 v133, v126
  3f78: s_andn2_b32 vcc_lo, exec_lo, s7
  3f7c: v_fmac_f32_e32 v130, v9, v99
  3f80: v_fmac_f32_e32 v116, v9, v109
  3f84: v_rsq_f32_e32 v95, v127
  3f88: v_mul_legacy_f32_e32 v93, v125, v93
  3f8c: v_mul_legacy_f32_e32 v118, v125, v124
  3f90: v_mul_legacy_f32_e32 v127, v33, v110
  3f94: v_fmac_f32_e64 v130, v8, v100 clamp
  3f9c: v_mul_legacy_f32_e32 v117, v133, v119
  3fa0: v_mul_legacy_f32_e32 v126, v101, v93
  3fa4: v_mul_legacy_f32_e32 v93, v133, v123
  3fa8: v_mul_legacy_f32_e32 v123, v125, v131
  3fac: v_mul_legacy_f32_e32 v94, v133, v94
  3fb0: v_mul_legacy_f32_e32 v119, v110, v117
  3fb4: v_fmac_f32_e32 v126, v99, v118
  3fb8: v_mul_legacy_f32_e32 v99, v95, v129
  3fbc: v_mul_legacy_f32_e32 v101, v95, v128
  3fc0: v_mul_legacy_f32_e32 v128, v10, v117
  3fc4: v_mul_legacy_f32_e32 v131, v33, v117
  3fc8: v_mul_legacy_f32_e32 v95, v95, v132
  3fcc: v_mul_legacy_f32_e32 v132, v36, v117
  3fd0: v_mul_legacy_f32_e32 v129, v36, v110
  3fd4: v_fmac_f32_e32 v128, v9, v94
  3fd8: v_fmac_f32_e32 v119, v109, v94
  3fdc: v_fmac_f32_e32 v131, v31, v94
  3fe0: v_fmac_f32_e32 v132, v41, v94
  3fe4: v_mul_legacy_f32_e32 v110, v30, v113
  3fe8: v_mul_legacy_f32_e32 v118, v30, v99
  3fec: v_mul_legacy_f32_e32 v117, v113, v99
  3ff0: v_fmac_f32_e32 v127, v31, v109
  3ff4: v_fmac_f32_e32 v129, v41, v109
  3ff8: v_fmac_f32_e32 v110, v29, v108
  3ffc: v_fmac_f32_e32 v118, v29, v101
  4000: v_fmac_f32_e32 v117, v108, v101
  4004: v_cvt_f32_f16_e32 v94, s2
  4008: v_fmac_f32_e64 v128, v8, v93 clamp
  4010: v_fmac_f32_e64 v119, v112, v93 clamp
  4018: v_fmac_f32_e32 v131, v32, v93
  401c: v_fmac_f32_e32 v132, v40, v93
  4020: v_mul_legacy_f32_e32 v93, s19, v103
  4024: v_fmac_f32_e64 v116, v8, v112 clamp
  402c: v_fmac_f32_e64 v126, v100, v123 clamp
  4034: v_fmac_f32_e32 v127, v32, v112
  4038: v_fmac_f32_e32 v129, v40, v112
  403c: v_fmac_f32_e64 v110, v28, v111 clamp
  4044: v_fmac_f32_e64 v118, v28, v95 clamp
  404c: v_fmac_f32_e64 v117, v111, v95 clamp
  4054: v_mul_legacy_f32_e32 v109, v94, v107
  4058: v_mul_legacy_f32_e32 v108, v93, v106
  405c: s_cbranch_vccnz 38                                   ; -> L_40f8
  4060: v_cndmask_b32_e64 v93, v92, v91, s1
  4068: v_sub_f32_e32 v94, 1.0, v121
  406c: v_sub_f32_e32 v95, 1.0, v122
  4070: v_mul_legacy_f32_e32 v111, v115, v97
  4074: v_mul_legacy_f32_e32 v113, v114, v96
  4078: v_sub_f32_e32 v92, v93, v92
  407c: v_sub_f32_e32 v91, v93, v91
  4080: v_sub_f32_e32 v93, 1.0, v120
  4084: v_mul_legacy_f32_e32 v112, v105, v98
  4088: v_add_f32_e64 v92, 0xbdcccccd, |v92|                 ; 0xbdcccccd=-0.1f
  4094: v_add_f32_e64 v91, 0xbdcccccd, |v91|                 ; 0xbdcccccd=-0.1f
  40a0: v_mul_legacy_f32_e64 v92, 0x41200000, v92 clamp      ; 0x41200000=10f
  40ac: v_mul_legacy_f32_e64 v91, 0x41200000, v91 clamp      ; 0x41200000=10f
  40b8: v_fma_f32 v96, v92, v93, v120
  40c0: v_fma_f32 v97, v92, v94, v121
  40c8: v_fma_f32 v92, v92, v95, v122
  40d0: v_fmac_f32_e32 v120, v91, v93
  40d4: v_fmac_f32_e32 v121, v91, v94
  40d8: v_fmac_f32_e32 v122, v91, v95
  40dc: v_mul_legacy_f32_e32 v125, v96, v105
  40e0: v_mul_legacy_f32_e32 v123, v97, v115
  40e4: v_mul_legacy_f32_e32 v124, v92, v114
  40e8: v_mul_legacy_f32_e32 v105, v120, v105
  40ec: v_mul_legacy_f32_e32 v115, v121, v115
  40f0: v_mul_legacy_f32_e32 v114, v122, v114
  40f4: s_branch 6                                           ; -> L_4110
L_40f8:
  40f8: v_mov_b32_e32 v124, v114
  40fc: v_mov_b32_e32 v123, v115
  4100: v_mov_b32_e32 v125, v105
  4104: v_mov_b32_e32 v113, v114
  4108: v_mov_b32_e32 v111, v115
  410c: v_mov_b32_e32 v112, v105
L_4110:
  4110: v_mul_legacy_f32_e32 v91, 0x3f372474, v123           ; 0x3f372474=0.7154f
  4118: v_mul_legacy_f32_e32 v92, 0x3f372474, v115           ; 0x3f372474=0.7154f
  4120: v_fmac_f32_e32 v91, 0x3e59999a, v125                 ; 0x3e59999a=0.2125f
  4128: v_fmac_f32_e32 v92, 0x3e59999a, v105                 ; 0x3e59999a=0.2125f
  4130: v_fmac_f32_e32 v91, 0x3d93a92a, v124                 ; 0x3d93a92a=0.0721f
  4138: v_fmac_f32_e32 v92, 0x3d93a92a, v114                 ; 0x3d93a92a=0.0721f
  4140: v_sub_f32_e32 v93, v91, v125
  4144: v_sub_f32_e32 v94, v91, v123
  4148: v_sub_f32_e32 v91, v91, v124
  414c: v_sub_f32_e32 v95, v92, v105
  4150: v_sub_f32_e32 v96, v92, v115
  4154: v_sub_f32_e32 v92, v92, v114
  4158: v_fmac_f32_e32 v125, v93, v26
  415c: v_fmac_f32_e32 v123, v94, v26
  4160: v_fmac_f32_e32 v124, v91, v26
  4164: v_fmac_f32_e32 v105, v95, v26
  4168: v_fmac_f32_e32 v115, v96, v26
  416c: v_fmac_f32_e32 v114, v92, v26
L_4170:
  4170: s_mov_b32 exec_lo, s44
  4174: s_mov_b32 s1, exec_lo
  4178: v_cmpx_lt_f32_e32 0, v104
  417c: s_cbranch_execz 0xd2                                 ; -> L_44c8
  4180: v_mul_legacy_f32_e32 v94, v132, v90
  4184: v_mul_legacy_f32_e32 v97, v89, v90
  4188: v_sub_f32_e32 v92, 1.0, v34
  418c: v_mul_legacy_f32_e32 v98, v131, v89
  4190: v_sub_f32_e32 v91, 1.0, v130
  4194: v_mul_legacy_f32_e32 v94, v94, v94
  4198: v_mul_legacy_f32_e32 v101, v128, v97
  419c: v_mul_legacy_f32_e32 v96, v92, v92
  41a0: v_add_f32_e32 v93, v85, v85
  41a4: v_mul_legacy_f32_e32 v95, v91, v91
  41a8: v_fmac_f32_e32 v94, v98, v98
  41ac: v_mul_legacy_f32_e32 v90, v127, v90
  41b0: v_mul_legacy_f32_e32 v99, v116, v116
  41b4: v_mul_legacy_f32_e32 v96, v96, v96
  41b8: v_mul_legacy_f32_e32 v100, v126, v126
  41bc: v_fmac_f32_e32 v94, v101, v101
  41c0: v_mul_legacy_f32_e32 v95, v95, v95
  41c4: v_fmac_f32_e32 v99, v90, v90
  41c8: v_mul_legacy_f32_e32 v89, v129, v89
  41cc: v_mul_legacy_f32_e32 v92, v96, v92
  41d0: v_fma_f32 v96, v100, v93, -1.0
  41d8: v_rcp_f32_e32 v94, v94
  41dc: v_mul_legacy_f32_e32 v90, v95, v91
  41e0: v_fmac_f32_e32 v99, v89, v89
  41e4: v_fma_f32 v89, v85, 0.5, -1.0
  41ec: v_fma_f32 v91, v95, v91, v92
  41f4: v_mul_legacy_f32_e32 v95, v96, v92
  41f8: s_mov_b32 s2, 0x3f3bc212                             ; 0x3f3bc212=0.73343f
  4200: v_sqrt_f32_e32 v96, v99
  4204: v_fma_f32 v98, v90, v89, 1.0
  420c: v_fma_f32 v89, v89, v92, 1.0
  4214: v_fmac_f32_e32 v91, v95, v90
  4218: v_mul_legacy_f32_e32 v90, v97, v94
  421c: v_mul_legacy_f32_e32 v94, v85, v85
  4220: v_add_f32_e32 v95, 0x3a83126f, v119                  ; 0x3a83126f=0.001f
  4228: v_mul_legacy_f32_e32 v92, v100, v93
  422c: v_fma_f32 v93, v85, s2, 0xc02784cb                   ; 0xc02784cb=-2.61748f
  4238: v_mul_legacy_f32_e32 v88, v116, v88
  423c: v_mul_legacy_f32_e32 v100, 0x3e800000, v109          ; 0x3e800000=0.25f
  4244: v_mul_legacy_f32_e32 v94, v95, v94
  4248: v_mov_b32_e32 v95, v109
  424c: v_fmaak_f32 v93, v93, v85, 0x403168f1                ; 0x403168f1=2.77203f
  4254: v_fmac_f32_e32 v88, v96, v34
  4258: s_mov_b32 s2, 0x4090924f                             ; 0x4090924f=4.51786f
  4260: v_mul_legacy_f32_e32 v89, v98, v89
  4264: v_fmac_f32_e32 v95, 0x40400000, v85                  ; 0x40400000=3f
  426c: v_fma_f32 v98, v116, s2, 0xc15b4140                  ; 0xc15b4140=-13.70343f
  4278: v_max_f32_e32 v88, 0x38d1b717, v88                   ; 0x38d1b717=0.0001f
  4280: v_mul_legacy_f32_e32 v97, 0x3ea2f983, v97            ; 0x3ea2f983=0.3183099f
  4288: v_sub_f32_e32 v96, 1.0, v119
  428c: v_fma_f32 v95, v100, v95, v94
  4294: v_mul_legacy_f32_e32 v99, 0xbfbacd9f, v85            ; 0xbfbacd9f=-1.4594f
  429c: v_fmaak_f32 v93, v93, v85, 0xbe4fa051                ; 0xbe4fa051=-0.20276f
  42a4: v_fmaak_f32 v98, v98, v116, 0x417e370d               ; 0x417e370d=15.88844f
  42ac: v_rcp_f32_e64 v88, v88 div:2
  42b4: v_mul_legacy_f32_e32 v97, v97, v116
  42b8: v_mul_legacy_f32_e32 v90, v90, v90
  42bc: v_mul_legacy_f32_e32 v93, v99, v93
  42c0: v_mul_legacy_f32_e32 v99, v96, v96
  42c4: v_rcp_f32_e32 v95, v95
  42c8: v_fmaak_f32 v98, v98, v116, 0xc111d1a2               ; 0xc111d1a2=-9.11368f
  42d0: v_mul_legacy_f32_e32 v90, v90, v97
  42d4: v_fmac_f32_e32 v89, v91, v92
  42d8: v_mul_legacy_f32_e32 v99, v99, v99
  42dc: v_mul_legacy_f32_e32 v93, v93, v116
  42e0: v_fmaak_f32 v98, v98, v116, 0x404615a0               ; 0x404615a0=3.09507f
  42e8: v_mul_legacy_f32_e32 v88, v90, v88
  42ec: v_fma_f32 v101, -v118, v118, 1.0
  42f4: v_mul_legacy_f32_e32 v92, v99, v96
  42f8: v_mul_legacy_f32_e32 v94, v94, v95
  42fc: v_sub_f32_e32 v96, v38, v18
  4300: v_fma_f32 v93, v93, v98, 1.0
  4308: v_sub_f32_e32 v98, 1.0, v117
  430c: v_mul_legacy_f32_e32 v99, v118, v86
  4310: v_mul_legacy_f32_e32 v88, v88, v94
  4314: v_fma_f32 v90, v92, v96, v18
  431c: v_mul_legacy_f32_e32 v94, v86, v86
  4320: v_fma_f32 v95, -v86, v86, 1.0
  4328: v_mul_legacy_f32_e32 v96, v110, v110
  432c: v_fmac_f32_e32 v101, v99, v99
  4330: v_mul_legacy_f32_e32 v104, v98, v98
  4334: v_add_f32_e32 v99, 0x3a83126f, v117                  ; 0x3a83126f=0.001f
  433c: v_mul_legacy_f32_e32 v87, v110, v87
  4340: v_fma_f32 v95, v96, v95, v94
  4348: v_sub_f32_e32 v96, 1.0, v27
  434c: v_rcp_f32_e32 v101, v101
  4350: v_mul_legacy_f32_e32 v94, v99, v94
  4354: v_fmac_f32_e32 v109, 0x40400000, v86                 ; 0x40400000=3f
  435c: v_sub_f32_e32 v91, v38, v19
  4360: v_mul_legacy_f32_e32 v96, v98, v96
  4364: v_sqrt_f32_e32 v95, v95
  4368: v_mul_legacy_f32_e32 v98, v104, v104
  436c: v_fma_f32 v100, v100, v109, v94
  4374: v_sub_f32_e32 v97, v38, v17
  4378: v_mul_legacy_f32_e32 v107, 0x3ea2f983, v110          ; 0x3ea2f983=0.3183099f
  4380: v_mul_legacy_f32_e32 v86, v86, v101
  4384: v_fma_f32 v96, v98, v96, v27
  438c: v_rcp_f32_e32 v93, v93
  4390: v_fma_f32 v91, v92, v91, v19
  4398: v_fma_f32 v92, v92, v97, v17
  43a0: v_fmac_f32_e32 v87, v95, v44
  43a4: v_mul_legacy_f32_e32 v95, v96, v39
  43a8: v_rcp_f32_e32 v100, v100
  43ac: v_mul_legacy_f32_e32 v86, v86, v86
  43b0: v_fma_f32 v96, -v96, v39, 1.0
  43b8: s_mov_b32 s2, 0x3ea2f983                             ; 0x3ea2f983=0.3183099f
  43c0: v_mul_legacy_f32_e32 v95, v107, v95
  43c4: v_rcp_f32_e64 v87, v87 div:2
  43cc: v_sub_f32_e32 v98, 1.0, v91
  43d0: v_sub_f32_e32 v99, 1.0, v90
  43d4: v_sub_f32_e32 v101, 1.0, v92
  43d8: v_mul_legacy_f32_e32 v86, v86, v95
  43dc: v_mul_legacy_f32_e32 v90, v96, v90
  43e0: v_fma_f32 v85, 0xbddc2d7d, v85, s2                   ; 0xbddc2d7d=-0.1075086f
  43ec: v_mul_legacy_f32_e32 v91, v125, v91
  43f0: v_mul_legacy_f32_e32 v92, v96, v92
  43f4: v_add_f32_e32 v93, -1.0, v93
  43f8: v_mul_legacy_f32_e32 v90, v90, v123
  43fc: v_mul_legacy_f32_e32 v86, v86, v87
  4400: v_mul_legacy_f32_e32 v87, v91, v96
  4404: v_mul_legacy_f32_e32 v94, v94, v100
  4408: v_mul_legacy_f32_e32 v85, v85, v89
  440c: v_mul_legacy_f32_e32 v91, v92, v124
  4410: v_fma_f32 v97, v93, v19, 1.0
  4418: v_mul_legacy_f32_e32 v87, v87, v88
  441c: v_mul_legacy_f32_e32 v86, v86, v94
  4420: v_mul_legacy_f32_e32 v90, v90, v88
  4424: v_mul_legacy_f32_e32 v88, v91, v88
  4428: v_mul_legacy_f32_e32 v91, v85, v98
  442c: v_fma_f32 v106, v93, v18, 1.0
  4434: v_fma_f32 v104, v93, v17, 1.0
  443c: v_fma_f32 v89, v93, v27, 1.0
  4444: v_mul_legacy_f32_e32 v94, v85, v99
  4448: v_mul_legacy_f32_e32 v85, v85, v101
  444c: v_mul_legacy_f32_e32 v91, v91, v103
  4450: v_mul_legacy_f32_e32 v87, v87, v97
  4454: v_mul_legacy_f32_e32 v92, v86, v105
  4458: v_mul_legacy_f32_e32 v93, v86, v115
  445c: v_mul_legacy_f32_e32 v90, v90, v106
  4460: v_mul_legacy_f32_e32 v85, v85, v103
  4464: v_mul_legacy_f32_e32 v91, v91, v112
  4468: v_fmac_f32_e32 v87, v92, v89
  446c: v_mul_legacy_f32_e32 v107, v58, v98
  4470: v_mul_legacy_f32_e32 v109, v57, v99
  4474: v_mul_legacy_f32_e32 v110, v56, v101
  4478: v_mul_legacy_f32_e32 v88, v88, v104
  447c: v_mul_legacy_f32_e32 v86, v86, v114
  4480: v_mul_legacy_f32_e32 v92, v94, v103
  4484: v_fmac_f32_e32 v90, v93, v89
  4488: v_mul_legacy_f32_e32 v85, v85, v113
  448c: v_fmac_f32_e32 v78, v91, v96
  4490: v_fmac_f32_e32 v88, v86, v89
  4494: v_mul_legacy_f32_e32 v86, v92, v111
  4498: v_mul_legacy_f32_e32 v89, v107, v108
  449c: v_mul_legacy_f32_e32 v91, v109, v108
  44a0: v_mul_legacy_f32_e32 v92, v110, v108
  44a4: v_fmac_f32_e32 v76, v85, v96
  44a8: v_fmac_f32_e32 v77, v86, v96
  44ac: v_fmac_f32_e32 v75, v89, v96
  44b0: v_fmac_f32_e32 v74, v91, v96
  44b4: v_fmac_f32_e32 v73, v92, v96
  44b8: v_fmac_f32_e32 v81, v87, v102
  44bc: v_fmac_f32_e32 v80, v90, v102
  44c0: v_fmac_f32_e32 v79, v88, v102
  44c4: s_nop 0
L_44c8:
  44c8: s_mov_b32 exec_lo, s64
  44cc: s_xor_b32 s1, s63, s62
  44d0: s_cmp_eq_u32 s62, s63
  44d4: s_cbranch_scc0 -2614                                 ; -> L_1c00
L_44d8:
  44d8: s_cmp_gt_u32 s60, s74
  44dc: s_cbranch_scc0 -2650                                 ; -> L_1b78
  44e0: s_branch 5                                           ; -> L_44f8
L_44e4:
  44e4: v_mov_b32_e32 v74, v73
  44e8: v_mov_b32_e32 v75, v73
  44ec: v_mov_b32_e32 v79, v73
  44f0: v_mov_b32_e32 v80, v73
  44f4: v_mov_b32_e32 v81, v73
L_44f8:
  44f8: s_mov_b32 exec_lo, s12
  44fc: s_load_dwordx4 s[32:35], s[10:11], 0x80
  4504: s_load_dwordx4 s[4:7], s[8:9], 0x2a0
  450c: s_load_dwordx8 s[12:19], s[8:9], 0xfc0
  4514: s_load_dwordx8 s[20:27], s[8:9], 0x1080
  451c: s_movk_i32 s28, 0x92
  4520: s_mov_b32 s29, 0xc00000
  4528: s_mov_b32 s30, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  4530: s_mov_b32 s31, 0
  4534: s_movk_i32 s36, 0x92
  4538: s_mov_b32 s37, 0xc00000
  4540: s_mov_b32 s38, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  4548: s_mov_b32 s39, 0
  454c: v_sub_f32_e32 v36, 1.0, v27
  4550: v_sub_f32_e32 v37, v38, v19
  4554: v_sub_f32_e32 v41, v38, v18
  4558: v_sub_f32_e32 v38, v38, v17
  455c: s_mov_b32 s1, exec_lo
  4560: s_waitcnt lgkmcnt(0)
  4564: s_buffer_load_dwordx2 s[2:3], s[32:35], 76
  456c: s_buffer_load_dwordx2 s[10:11], s[4:7], null
  4574: image_sample_lz v[28:30], [v34,v13], s[20:27], s[28:31] dmask:0x7 dim:SQ_RSRC_IMG_2D
  4580: image_sample_lz v[43:44], [v44,v12], s[20:27], s[28:31] dmask:0x3 dim:SQ_RSRC_IMG_2D
  458c: s_waitcnt lgkmcnt(0)
  4590: v_mul_legacy_f32_e32 v45, s2, v16
  4594: v_mul_legacy_f32_e32 v46, s3, v15
  4598: image_sample_lz v[20:22], v[45:46], s[12:19], s[36:39] dmask:0x7 dim:SQ_RSRC_IMG_2D
  45a0: s_waitcnt vmcnt(2)
  45a4: v_rcp_f32_e32 v40, v29
  45a8: v_mul_legacy_f32_e32 v16, v29, v19
  45ac: v_mul_legacy_f32_e32 v31, v29, v18
  45b0: v_mul_legacy_f32_e32 v23, v29, v17
  45b4: s_waitcnt vmcnt(1)
  45b8: v_mul_legacy_f32_e32 v29, v44, v27
  45bc: v_rcp_f32_e32 v42, v44
  45c0: v_fmac_f32_e32 v16, v28, v37
  45c4: v_fmac_f32_e32 v31, v28, v41
  45c8: v_fmac_f32_e32 v23, v28, v38
  45cc: v_fmac_f32_e32 v29, v43, v36
  45d0: v_add_f32_e32 v12, -1.0, v40
  45d4: v_mul_legacy_f32_e32 v28, v29, v39
  45d8: v_add_f32_e32 v32, -1.0, v42
  45dc: v_fma_f32 v19, v12, v19, 1.0
  45e4: v_fma_f32 v18, v12, v18, 1.0
  45ec: v_fma_f32 v17, v12, v17, 1.0
  45f4: v_fma_f32 v27, v32, v27, 1.0
  45fc: v_cmpx_eq_u32_e32 0, v35
  4600: s_cbranch_execz 10                                   ; -> L_462c
  4604: s_load_dwordx8 s[12:19], s[8:9], 0x720
  460c: s_movk_i32 s4, 0x92
  4610: s_mov_b32 s5, 0xc00000
  4618: s_brev_b32 s6, 40
  461c: s_mov_b32 s7, 0
  4620: s_waitcnt lgkmcnt(0)
  4624: image_sample_lz v[36:38], v[45:46], s[12:19], s[4:7] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_462c:
  462c: s_andn2_b32 exec_lo, s1, exec_lo
  4630: s_cbranch_execz 10                                   ; -> L_465c
  4634: s_load_dwordx8 s[12:19], s[8:9], 0x640
  463c: s_movk_i32 s4, 0x92
  4640: s_mov_b32 s5, 0xc00000
  4648: s_brev_b32 s6, 40
  464c: s_mov_b32 s7, 0
  4650: s_waitcnt lgkmcnt(0)
  4654: image_sample_lz v[36:38], v[45:46], s[12:19], s[4:7] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_465c:
  465c: s_mov_b32 exec_lo, s1
  4660: s_waitcnt vmcnt(0)
  4664: v_mul_f32_e32 v29, s10, v37
  4668: v_mul_f32_e32 v32, s10, v36
  466c: v_mul_f32_e32 v33, s10, v38
  4670: s_mov_b32 s1, exec_lo
  4674: v_mul_legacy_f32_e32 v39, 0x3f372474, v29            ; 0x3f372474=0.7154f
  467c: v_fmac_f32_e32 v39, 0x3e59999a, v32                  ; 0x3e59999a=0.2125f
  4684: v_fmac_f32_e32 v39, 0x3d93a92a, v33                  ; 0x3d93a92a=0.0721f
  468c: v_fma_f32 v15, v36, -s10, v39
  4694: v_fma_f32 v43, v37, -s10, v39
  469c: v_fmac_f32_e64 v39, -s10, v38
  46a4: v_sub_f32_e32 v36, 1.0, v23
  46a8: v_sub_f32_e32 v37, 1.0, v31
  46ac: v_fmac_f32_e32 v32, v15, v26
  46b0: v_fmac_f32_e32 v29, v43, v26
  46b4: v_fmac_f32_e32 v33, v39, v26
  46b8: v_sub_f32_e32 v15, 1.0, v16
  46bc: v_cmpx_eq_u32_e32 2, v35
  46c0: s_cbranch_execz 10                                   ; -> L_46ec
  46c4: s_load_dwordx8 s[12:19], s[8:9], 0x720
  46cc: s_movk_i32 s4, 0x92
  46d0: s_mov_b32 s5, 0xc00000
  46d8: s_brev_b32 s6, 40
  46dc: s_mov_b32 s7, 0
  46e0: s_waitcnt lgkmcnt(0)
  46e4: image_sample_lz v[39:41], v[45:46], s[12:19], s[4:7] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_46ec:
  46ec: s_andn2_b32 exec_lo, s1, exec_lo
  46f0: s_cbranch_execz 10                                   ; -> L_471c
  46f4: s_load_dwordx8 s[12:19], s[8:9], 0x640
  46fc: s_movk_i32 s4, 0x92
  4700: s_mov_b32 s5, 0xc00000
  4708: s_brev_b32 s6, 40
  470c: s_mov_b32 s7, 0
  4710: s_waitcnt lgkmcnt(0)
  4714: image_sample_lz v[39:41], v[45:46], s[12:19], s[4:7] dmask:0x7 dim:SQ_RSRC_IMG_2D
L_471c:
  471c: s_mov_b32 exec_lo, s1
  4720: s_waitcnt vmcnt(0)
  4724: v_mul_f32_e32 v35, s10, v40
  4728: v_mul_f32_e32 v43, s10, v39
  472c: v_mul_legacy_f32_e32 v12, v27, v28
  4730: v_mul_legacy_f32_e32 v38, v15, v30
  4734: v_mul_legacy_f32_e32 v37, v37, v30
  4738: v_mul_legacy_f32_e32 v44, 0x3f372474, v35            ; 0x3f372474=0.7154f
  4740: v_mul_f32_e32 v42, s10, v41
  4744: v_sub_f32_e32 v28, 1.0, v28
  4748: v_mul_legacy_f32_e32 v15, v19, v16
  474c: v_mul_legacy_f32_e32 v19, v18, v31
  4750: v_fmac_f32_e32 v44, 0x3e59999a, v43                  ; 0x3e59999a=0.2125f
  4758: v_mul_legacy_f32_e32 v30, v36, v30
  475c: v_mul_legacy_f32_e32 v18, v38, v28
  4760: v_mul_legacy_f32_e32 v17, v17, v23
  4764: v_mul_legacy_f32_e32 v23, v37, v28
  4768: v_fmac_f32_e32 v44, 0x3d93a92a, v42                  ; 0x3d93a92a=0.0721f
  4770: v_mul_legacy_f32_e32 v31, v30, v28
  4774: v_mul_legacy_f32_e32 v18, v18, v20
  4778: v_mul_legacy_f32_e32 v15, v15, v28
  477c: v_mul_legacy_f32_e32 v21, v23, v21
  4780: v_fma_f32 v20, v39, -s10, v44
  4788: v_fma_f32 v37, v40, -s10, v44
  4790: v_fma_f32 v36, v41, -s10, v44
  4798: v_mul_legacy_f32_e32 v19, v19, v28
  479c: v_and_b32_e32 v16, 3, v7
  47a0: v_mul_legacy_f32_e32 v39, v17, v28
  47a4: v_mul_legacy_f32_e32 v22, v31, v22
  47a8: v_mul_legacy_f32_e32 v23, s10, v21
  47ac: v_fmac_f32_e32 v43, v20, v26
  47b0: v_mul_legacy_f32_e32 v38, v15, v32
  47b4: v_cmp_eq_u32_e32 vcc_lo, 1, v16
  47b8: v_fmac_f32_e32 v35, v37, v26
  47bc: v_mul_legacy_f32_e32 v29, v19, v29
  47c0: v_fmac_f32_e32 v42, v36, v26
  47c4: v_mul_legacy_f32_e32 v21, v39, v33
  47c8: v_mul_legacy_f32_e32 v18, s10, v18
  47cc: v_mul_legacy_f32_e32 v22, s10, v22
  47d0: v_fmac_f32_e32 v38, v12, v43
  47d4: v_fmac_f32_e32 v29, v12, v35
  47d8: v_fmac_f32_e32 v21, v12, v42
  47dc: v_cndmask_b32_e64 v16, 0, 1, vcc_lo
  47e4: s_xor_b32 s10, s0, -1
  47e8: s_and_saveexec_b32 s4, s10
  47ec: s_cbranch_execz 17                                   ; -> L_4834
  47f0: s_load_dwordx4 s[0:3], s[8:9], 0x540
  47f8: s_waitcnt lgkmcnt(0)
  47fc: buffer_load_dword v17, v6, s[0:3], 0 idxen offset:12
  4804: v_nop
  4808: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  4810: s_waitcnt vmcnt(0)
  4814: v_lshrrev_b32_e32 v17, 16, v17
  4818: s_waitcnt lgkmcnt(0)
  481c: buffer_load_dword v17, v17, s[0:3], 0 idxen offset:4
  4824: s_waitcnt vmcnt(0)
  4828: v_lshrrev_b32_e32 v17, 1, v17
  482c: v_and_or_b32 v16, v17, 1, v16
L_4834:
  4834: s_mov_b32 exec_lo, s4
  4838: s_mov_b32 s16, exec_lo
  483c: v_cmpx_ne_u32_e32 0, v16
  4840: s_cbranch_execz 43                                   ; -> L_48f0
  4844: s_load_dwordx4 s[12:15], s[8:9], 0x580
  484c: v_sub_f32_e64 v16, 1.0, v34 clamp
  4854: v_log_f32_e32 v16, v16
  4858: s_waitcnt lgkmcnt(0)
  485c: s_buffer_load_dwordx4 s[0:3], s[12:15], 0x90
  4864: s_buffer_load_dwordx4 s[4:7], s[12:15], 0xa4
  486c: s_waitcnt lgkmcnt(0)
  4870: v_rcp_f32_e32 v15, s0
  4874: v_mul_legacy_f32_e32 v16, s3, v16
  4878: s_buffer_load_dword s0, s[12:15], 24
  4880: v_sub_f32_e64 v27, s2, s1
  4888: v_sub_f32_e64 v31, s5, s4
  4890: s_buffer_load_dwordx4 s[12:15], s[12:15], null
  4898: v_exp_f32_e32 v16, v16
  489c: v_mul_legacy_f32_e64 v17, v5, v15 clamp
  48a4: v_add_f32_e64 v15, s6, v8 clamp
  48ac: v_fma_f32 v17, v27, v17, s1
  48b4: v_fma_f32 v16, v31, v16, s4
  48bc: v_mul_legacy_f32_e32 v17, v15, v17
  48c0: v_mul_legacy_f32_e32 v16, v17, v16
  48c4: s_waitcnt lgkmcnt(0)
  48c8: v_mul_legacy_f32_e32 v16, s0, v16
  48cc: v_mul_legacy_f32_e32 v17, s12, v16
  48d0: v_mul_legacy_f32_e32 v30, s13, v16
  48d4: v_mul_legacy_f32_e32 v16, s14, v16
  48d8: v_fmac_f32_e32 v18, v17, v18
  48dc: v_fmac_f32_e32 v23, v30, v23
  48e0: v_fmac_f32_e32 v22, v16, v22
  48e4: v_fmac_f32_e32 v38, v17, v38
  48e8: v_fmac_f32_e32 v29, v30, v29
  48ec: v_fmac_f32_e32 v21, v16, v21
L_48f0:
  48f0: s_mov_b32 exec_lo, s16
  48f4: s_load_dwordx4 s[0:3], s[8:9], 0x2c0
  48fc: v_and_b32_e32 v27, 7, v7
  4900: v_add_f32_e32 v31, v18, v78
  4904: v_add_f32_e32 v16, v23, v77
  4908: v_add_f32_e32 v7, v22, v76
  490c: v_add_f32_e32 v30, v38, v81
  4910: v_cmp_eq_u32_e32 vcc_lo, 6, v27
  4914: v_fmac_f32_e32 v31, v18, v72
  4918: v_fmac_f32_e32 v16, v23, v72
  491c: v_fmac_f32_e32 v7, v22, v72
  4920: v_add_f32_e32 v19, v29, v80
  4924: v_add_f32_e32 v18, v21, v79
  4928: s_waitcnt lgkmcnt(0)
  492c: s_buffer_load_dword s14, s[0:3], 0x228
  4934: s_waitcnt lgkmcnt(0)
  4938: s_mov_b32 null, 0
  493c: v_cmp_le_f32_e64 s0, s14, 0
  4944: s_or_b32 s0, vcc_lo, s0
  4948: s_xor_b32 s0, s0, -1
  494c: s_and_saveexec_b32 s15, s0
  4950: s_cbranch_execz 0x71                                 ; -> L_4b18
  4954: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  495c: s_waitcnt lgkmcnt(0)
  4960: s_buffer_load_dwordx2 s[12:13], s[0:3], 0x210
  4968: s_load_dwordx8 s[0:7], s[8:9], 0x10c0
  4970: s_waitcnt lgkmcnt(0)
  4974: v_cvt_f32_u32_e32 v15, s12
  4978: v_cvt_f32_u32_e32 v23, s13
  497c: v_mul_legacy_f32_e32 v12, v15, v45
  4980: v_mul_legacy_f32_e32 v15, v23, v46
  4984: v_cvt_u32_f32_e32 v21, v12
  4988: v_cvt_u32_f32_e32 v22, v15
  498c: image_load v[27:29], v[21:22], s[0:7] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  4994: v_nop
  4998: s_mov_b32 s4, exec_lo
  499c: s_waitcnt vmcnt(0)
  49a0: v_fma_f32 v17, v28, 2.0, -1.0
  49a8: v_fma_f32 v20, v27, 2.0, -1.0
  49b0: v_fma_f32 v15, v29, 2.0, -1.0
  49b8: v_mul_legacy_f32_e32 v34, v17, v17
  49bc: v_fmac_f32_e32 v34, v20, v20
  49c0: v_fmac_f32_e32 v34, v15, v15
  49c4: v_sqrt_f32_e64 v12, v34 clamp
  49cc: v_cmpx_gt_f32_e32 1.0, v12
  49d0: s_cbranch_execz 81                                   ; -> L_4b18
  49d4: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  49dc: s_mov_b32 s5, 0xc0490fdb                             ; 0xc0490fdb=-3.141593f
  49e4: v_rsq_f32_e32 v34, v34
  49e8: v_mul_legacy_f32_e32 v27, v34, v17
  49ec: v_fmac_f32_e64 v10, -v34, v17
  49f4: v_mul_legacy_f32_e32 v22, v34, v20
  49f8: v_fmac_f32_e64 v9, -v34, v20
  4a00: v_fmac_f32_e64 v8, -v34, v15
  4a08: v_fmac_f32_e32 v27, v10, v12
  4a0c: v_mul_legacy_f32_e32 v10, v34, v15
  4a10: v_fmac_f32_e32 v22, v9, v12
  4a14: s_waitcnt lgkmcnt(0)
  4a18: s_buffer_load_dwordx4 s[0:3], s[0:3], 68
  4a20: v_max_f32_e32 v15, 0x38d1b717, v12                   ; 0x38d1b717=0.0001f
  4a28: v_mul_legacy_f32_e32 v9, v27, v27
  4a2c: v_fmac_f32_e32 v10, v8, v12
  4a30: s_waitcnt lgkmcnt(0)
  4a34: s_mov_b32 s3, 0xbf32b8b7                             ; 0xbf32b8b7=-0.698131f
  4a3c: v_rcp_f32_e32 v15, v15
  4a40: v_fmac_f32_e32 v9, v22, v22
  4a44: v_fmac_f32_e32 v9, v10, v10
  4a48: v_rsq_f32_e32 v8, v9
  4a4c: v_mul_legacy_f32_e32 v23, v27, v8
  4a50: v_mul_legacy_f32_e32 v27, v22, v8
  4a54: v_max_f32_e32 v22, 0x3dcccccd, v13                   ; 0x3dcccccd=0.1f
  4a5c: v_mul_legacy_f32_e32 v8, v10, v8
  4a60: v_mul_legacy_f32_e32 v9, v23, v25
  4a64: v_sub_f32_e64 v23, s2, s1
  4a6c: v_sub_f32_e32 v10, v22, v12
  4a70: v_add_f32_e32 v12, v22, v12
  4a74: v_fmac_f32_e32 v9, v27, v24
  4a78: v_fmac_f32_e32 v9, v8, v14
  4a7c: v_rcp_f32_e32 v8, v23
  4a80: v_mul_legacy_f32_e64 v14, 0x40490fdb, |v10|          ; 0x40490fdb=3.141593f
  4a8c: v_mul_legacy_f32_e32 v9, v9, v15
  4a90: v_fma_f32 v12, 0x40490fdb, v12, -v14                 ; 0x40490fdb=3.141593f
  4a9c: v_mul_legacy_f32_e32 v14, v9, v9
  4aa0: v_readfirstlane_b32 s2, v8
  4aa4: v_fma_f32 v8, |v10|, s5, 0x3fc90fdb                  ; 0x3fc90fdb=1.570796f
  4ab0: v_rcp_f32_e32 v10, v12
  4ab4: v_fma_f32 v15, v14, s3, 0xbf5f66e8                   ; 0xbf5f66e8=-0.872664f
  4ac0: s_and_b32 s3, s2, 0x7fffffff
  4ac8: v_cmp_class_f32_e64 vcc_lo, s2, 0x204
  4ad4: v_mov_b32_e32 v14, s3
  4ad8: v_fmac_f32_e32 v8, v15, v9
  4adc: v_cndmask_b32_e32 v9, s2, v14, vcc_lo
  4ae0: v_mad_legacy_f32 v8, -v8, v10, 1.0 clamp
  4ae8: v_fma_f32 v10, -s0, v13, s14
  4af0: v_subrev_f32_e32 v8, s1, v8
  4af4: v_mul_legacy_f32_e64 v8, v9, v8 clamp
  4afc: v_max_f32_e32 v9, 0, v10
  4b00: v_add_f32_e32 v8, -1.0, v8
  4b04: v_fma_f32 v8, v9, v8, 1.0
  4b0c: v_mul_legacy_f32_e32 v30, v8, v30
  4b10: v_mul_legacy_f32_e32 v19, v8, v19
  4b14: v_mul_legacy_f32_e32 v18, v8, v18
L_4b18:
  4b18: s_mov_b32 exec_lo, s15
  4b1c: v_add_f32_e32 v8, v30, v75
  4b20: v_add_f32_e32 v9, v19, v74
  4b24: v_add_f32_e32 v10, v18, v73
  4b28: s_and_saveexec_b32 s10, s10
  4b2c: s_cbranch_execz 0x64                                 ; -> L_4cc0
  4b30: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  4b38: s_load_dwordx4 s[4:7], s[8:9], 0x540
  4b40: s_load_dwordx4 s[12:15], s[8:9], 0x1640
  4b48: s_waitcnt lgkmcnt(0)
  4b4c: buffer_load_dword v6, v6, s[4:7], 0 idxen offset:12
  4b54: v_nop
  4b58: s_buffer_load_dword s4, s[12:15], 0x1ec
  4b60: s_mov_b32 s12, exec_lo
  4b64: s_waitcnt lgkmcnt(0)
  4b68: v_sub_f32_e64 v14, 1.0, s4
  4b70: s_waitcnt vmcnt(0)
  4b74: v_lshrrev_b32_e32 v12, 16, v6
  4b78: buffer_load_dword v13, v12, s[0:3], 0 idxen offset:4
  4b80: s_waitcnt vmcnt(0)
  4b84: v_cvt_f32_ubyte3_e32 v6, v13
  4b88: v_mul_legacy_f32_e32 v15, 0x3b808081, v6             ; 0x3b808081=0.003921569f
  4b90: v_mul_legacy_f32_e32 v6, v14, v15
  4b94: v_cmpx_ne_u32_e32 0, v6
  4b98: s_cbranch_execz 73                                   ; -> L_4cc0
  4b9c: s_load_dwordx4 s[0:3], s[8:9], 0xe0
  4ba4: s_load_dwordx4 s[4:7], s[8:9], 0x1640
  4bac: s_waitcnt lgkmcnt(0)
  4bb0: buffer_load_dword v18, v12, s[0:3], 0 idxen offset:20
  4bb8: v_lshrrev_b32_e32 v12, 2, v13
  4bbc: s_load_dwordx4 s[0:3], s[8:9], 0x300
  4bc4: v_and_b32_e32 v12, 14, v12
  4bc8: v_add_nc_u32_e32 v12, 14, v12
  4bcc: buffer_load_dwordx3 v[23:25], v12, s[4:7], 0 idxen
  4bd4: s_waitcnt lgkmcnt(0)
  4bd8: s_buffer_load_dword s13, s[0:3], 0x608
  4be0: s_buffer_load_dwordx4 s[0:3], s[4:7], 0xb0
  4be8: v_nop
  4bec: s_buffer_load_dwordx4 s[4:7], s[4:7], 0xd0
  4bf4: s_waitcnt lgkmcnt(0)
  4bf8: v_mul_legacy_f32_e64 v15, s0, s13
  4c00: v_fma_f32 v5, s4, v5, s5
  4c08: s_waitcnt vmcnt(1)
  4c0c: v_add_f32_e32 v18, v18, v11
  4c10: v_add_f32_e32 v11, v15, v18
  4c14: v_mul_legacy_f32_e32 v15, 0.15915494, v11
  4c18: v_trunc_f32_e32 v18, v15
  4c1c: v_sub_f32_e64 v15, 1.0, s6
  4c24: s_waitcnt vmcnt(0)
  4c28: v_mul_legacy_f32_e32 v12, v23, v6
  4c2c: v_mul_legacy_f32_e32 v13, v24, v6
  4c30: v_mul_legacy_f32_e32 v6, v25, v6
  4c34: v_fma_f32 v11, v11, 0.15915494, -v18
  4c3c: v_sin_f32_e32 v18, v11
  4c40: v_fma_f32 v15, |v18|, v15, s6
  4c48: v_max_f32_e32 v15, 0x3c23d70a, v15                   ; 0x3c23d70a=0.01f
  4c50: v_rcp_f32_e32 v15, v15
  4c54: v_mul_legacy_f32_e64 v11, |v18|, v15
  4c5c: v_mul_legacy_f32_e32 v18, 0x3f372474, v16            ; 0x3f372474=0.7154f
  4c64: v_mul_legacy_f32_e32 v15, v5, v5
  4c68: v_madak_f32 v5, -2.0, v5, 0x40400000                 ; 0x40400000=3f
  4c70: v_mul_legacy_f32_e32 v12, v12, v11
  4c74: v_fmac_f32_e32 v18, 0x3e59999a, v31                  ; 0x3e59999a=0.2125f
  4c7c: v_mul_legacy_f32_e32 v13, v13, v11
  4c80: v_mul_legacy_f32_e64 v19, v15, v5 clamp
  4c88: v_mul_legacy_f32_e32 v6, v6, v11
  4c8c: v_fmac_f32_e32 v18, 0x3d93a92a, v7                   ; 0x3d93a92a=0.0721f
  4c94: v_mul_legacy_f32_e32 v12, v12, v19
  4c98: v_mul_legacy_f32_e32 v5, v6, v19
  4c9c: v_mul_legacy_f32_e32 v13, v13, v19
  4ca0: v_max_f32_e32 v15, 0x3e4ccccd, v18                   ; 0x3e4ccccd=0.2f
  4ca8: v_mul_legacy_f32_e32 v14, s3, v12
  4cac: v_mul_legacy_f32_e32 v5, s3, v5
  4cb0: v_mul_legacy_f32_e32 v18, s3, v13
  4cb4: v_fmac_f32_e32 v8, v14, v15
  4cb8: v_fmac_f32_e32 v10, v5, v15
  4cbc: v_fmac_f32_e32 v9, v18, v15
L_4cc0:
  4cc0: s_mov_b32 exec_lo, s10
  4cc4: s_load_dwordx4 s[0:3], s[8:9], 0x1640
  4ccc: v_mul_legacy_f32_e32 v5, 0x3f372474, v16             ; 0x3f372474=0.7154f
  4cd4: v_mul_legacy_f32_e32 v6, s11, v10
  4cd8: v_mul_legacy_f32_e32 v9, s11, v9
  4cdc: v_mul_legacy_f32_e32 v8, s11, v8
  4ce0: v_fmac_f32_e32 v5, 0x3e59999a, v31                   ; 0x3e59999a=0.2125f
  4ce8: v_fmac_f32_e32 v5, 0x3d93a92a, v7                    ; 0x3d93a92a=0.0721f
  4cf0: v_sub_f32_e32 v13, v5, v31
  4cf4: v_sub_f32_e32 v11, v5, v16
  4cf8: v_sub_f32_e32 v5, v5, v7
  4cfc: s_waitcnt lgkmcnt(0)
  4d00: s_buffer_load_dword s0, s[0:3], 64
  4d08: v_fmac_f32_e32 v31, v13, v26
  4d0c: v_fmac_f32_e32 v16, v11, v26
  4d10: v_fmac_f32_e32 v7, v5, v26
  4d14: s_movk_i32 s1, 0xffc
  4d18: v_mul_legacy_f32_e32 v5, s11, v31
  4d1c: v_mul_legacy_f32_e32 v10, s11, v16
  4d20: v_mul_legacy_f32_e32 v7, s11, v7
  4d24: v_min_f32_e32 v11, 0x477fe000, v5                    ; 0x477fe000=65504f
  4d2c: v_min_f32_e32 v12, 0x477fe000, v10                   ; 0x477fe000=65504f
  4d34: v_fma_f32 v16, v7, v4, v6
  4d3c: v_fma_f32 v14, v5, v2, v8
  4d44: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  4d4c: v_cvt_f16_f32_e32 v4, v11
  4d50: v_fma_f32 v11, v10, v3, v9
  4d58: v_min_f32_e32 v3, 0x477fe000, v7                     ; 0x477fe000=65504f
  4d60: v_cvt_f16_f32_e32 v12, v12
  4d64: s_waitcnt lgkmcnt(0)
  4d68: v_fmac_f32_e32 v9, s0, v10
  4d6c: v_fmac_f32_e32 v8, s0, v5
  4d70: v_lshlrev_b32_e32 v2, 17, v4
  4d74: v_cvt_f16_f32_e32 v3, v3
  4d78: v_lshlrev_b32_e32 v4, 7, v12
  4d7c: v_mul_legacy_f32_e32 v9, 0x3f372474, v9              ; 0x3f372474=0.7154f
  4d84: v_fmac_f32_e32 v6, s0, v7
  4d88: v_and_b32_e32 v2, 0xffc00000, v2
  4d90: v_lshrrev_b16 v3, 3, v3
  4d98: v_and_b32_e32 v4, 0x3ff000, v4
  4da0: v_fmac_f32_e32 v9, 0x3e59999a, v8                    ; 0x3e59999a=0.2125f
  4da8: v_and_b32_sdwa v3, s1, v3 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  4db0: v_fmac_f32_e32 v9, 0x3d93a92a, v6                    ; 0x3d93a92a=0.0721f
  4db8: v_or3_b32 v6, v4, v2, v3
  4dc0: s_nop 0
  4dc4: s_nop 0
  4dc8: v_cvt_pkrtz_f16_f32_e32 v2, v14, v11
  4dcc: v_cvt_pkrtz_f16_f32_e32 v3, v16, v9
  4dd0: exp mrt0 v2, v2, v3, v3 compr
  4dd8: s_nop 0
  4ddc: s_nop 0
  4de0: v_cvt_pkrtz_f16_f32_e32 v4, v6, v6
  4de4: s_nop 0
  4de8: exp mrt1 v4, v4, off, off done compr vm
  4df0: s_endpgm
