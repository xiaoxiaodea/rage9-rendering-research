; ============================================================================
; SHADER: spec:CS_RaytracingResolve_f21e9178_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x2d08 (11168B, header) | INSNS: 2090 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (28 entries):
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=351 stride=68 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c0 (192) reg=356 stride=28 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x120 (288) reg=344 stride=116 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x178 (376) reg= 68 stride=96 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x188 (392) reg= 16 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x1a0 (416) reg= 17 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x220 (544) reg=314 stride=8 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x230 (560) reg=354 stride=20 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x288 (648) reg= 23 stride=1 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x298 (664) reg= 11 stride=48 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=343 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=334 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=346 stride=64 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=333 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=339 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=345 stride=64 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg=342 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg= 20 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg=337 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg=341 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x088 (136) reg= 30 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x090 (144) reg= 33 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x098 (152) reg= 29 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0a0 (160) reg= 28 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0a8 (168) reg= 27 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x0c0 (192) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x0c8 (200) reg= 27 stride=0 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=503 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=30 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=25 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=29 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=28 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=32 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=31 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=26 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=303 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=351 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=326 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=174 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=365 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=331 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=329 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=343 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=12 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=14 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=334 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=346 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=98 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=333 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=339 tbl_off=0x038
;   slot= 2 type=constants      sgpr=s6..s9 base_reg=503 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s10..s10 base_reg=0 tbl_off=0x000
;   slot= 0 type=sampler_heap   sgpr=s11..s11 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_LO), 0
  000c: s_setreg_imm32_b32 hwreg(HW_REG_FLAT_SCR_HI), 0x400
  0014: s_mov_b32 s48, s5
  0018: s_mov_b32 s49, 0
  001c: v_lshl_add_u32 v7, s12, 5, v0
  0024: s_load_dwordx4 s[32:35], s[48:49], 0x320
  002c: v_mov_b32_e32 v3, 0
  0030: s_mov_b32 s8, s11
  0034: s_mov_b32 s11, 0
  0038: s_waitcnt lgkmcnt(0)
  003c: s_buffer_load_dword s5, s[32:35], 76
  0044: s_load_dwordx4 s[0:3], s[48:49], 0xe0
  004c: s_load_dwordx4 s[16:19], s[48:49], 0x120
  0054: s_waitcnt lgkmcnt(0)
  0058: s_mul_i32 s5, s5, s6
  005c: s_add_i32 s5, s5, s13
  0060: v_mov_b32_e32 v1, s5
  0064: s_mov_b32 s5, exec_lo
  0068: buffer_load_format_x v2, v1, s[16:19], 0 idxen
  0070: s_waitcnt vmcnt(0)
  0074: buffer_load_format_x v5, v2, s[0:3], 0 idxen
  007c: v_mov_b32_e32 v1, 0
  0080: v_mov_b32_e32 v0, v1
  0084: s_waitcnt vmcnt(0)
  0088: v_cmpx_gt_u32_e32 v5, v7
  008c: s_cbranch_execz 23                                   ; -> L_00ec
  0090: s_load_dwordx4 s[12:15], s[48:49], 0x160
  0098: s_load_dwordx4 s[0:3], s[48:49], 0x180
  00a0: s_cmp_lg_u32 s7, 2
  00a4: s_waitcnt lgkmcnt(0)
  00a8: buffer_load_format_x v0, v2, s[12:15], 0 idxen
  00b0: s_waitcnt vmcnt(0)
  00b4: v_add_nc_u32_e32 v0, v0, v7
  00b8: buffer_load_format_x v1, v0, s[0:3], 0 idxen
  00c0: s_cbranch_scc1 5                                     ; -> L_00d8
  00c4: s_waitcnt vmcnt(0)
  00c8: v_and_b32_e32 v0, 0xfffff, v1
  00d0: v_lshrrev_b32_e32 v1, 20, v1
  00d4: s_branch 4                                           ; -> L_00e8
L_00d8:
  00d8: s_waitcnt vmcnt(0)
  00dc: v_and_b32_e32 v0, 0xffff, v1
  00e4: v_lshrrev_b32_e32 v1, 16, v1
L_00e8:
  00e8: v_mov_b32_e32 v3, -1
L_00ec:
  00ec: s_mov_b32 exec_lo, s5
  00f0: s_mov_b32 s5, 0
  00f4: s_mov_b32 s9, 0
  00f8: v_cmpx_eq_u32_e32 -1, v3
  00fc: s_cbranch_execz 0xaa7                                ; -> L_2b9c
  0100: s_load_dwordx4 s[0:3], s[48:49], 0x300
  0108: s_load_dwordx4 s[20:23], s[4:5], 0x620
  0110: s_load_dwordx4 s[24:27], s[48:49], null
  0118: s_cmp_eq_u32 s7, 0
  011c: s_cselect_b32 s50, exec_lo, 0
  0120: s_cmp_lg_u32 s7, 0
  0124: s_cbranch_scc0 0xd7                                  ; -> L_0484
  0128: s_cmp_lg_u32 s7, 1
  012c: s_cbranch_scc1 0x2ed                                 ; -> L_0ce4
  0130: s_waitcnt lgkmcnt(0)
  0134: buffer_load_format_xy v[7:8], v0, s[24:27], 0 idxen
  013c: s_buffer_load_dwordx2 s[16:17], s[20:23], 0x58c
  0144: s_buffer_load_dword s18, s[32:35], 8
  014c: s_buffer_load_dwordx4 s[12:15], s[0:3], 0xc0
  0154: s_mov_b32 s2, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  015c: s_mov_b32 s3, 0xc083c5
  0164: v_and_b32_e32 v9, 7, v1
  0168: v_lshrrev_b32_e32 v10, 3, v1
  016c: s_waitcnt lgkmcnt(0)
  0170: s_mul_i32 s15, s17, s16
  0174: v_cvt_f32_u32_e32 v2, s17
  0178: v_cvt_f32_u32_e32 v3, s15
  017c: v_cvt_f32_u32_e32 v4, s16
  0180: s_sub_i32 s29, 0, s17
  0184: s_sub_i32 s19, 0, s15
  0188: v_rcp_iflag_f32_e32 v6, v2
  018c: v_rcp_iflag_f32_e32 v2, v3
  0190: v_rcp_iflag_f32_e32 v11, v4
  0194: s_sub_i32 s28, 0, s16
  0198: v_mul_legacy_f32_e32 v3, 0x4f7ffffe, v6
  01a0: v_mul_legacy_f32_e32 v2, 0x4f7ffffe, v2
  01a8: v_mul_legacy_f32_e32 v4, 0x4f7ffffe, v11
  01b0: v_cvt_u32_f32_e32 v3, v3
  01b4: v_cvt_u32_f32_e32 v2, v2
  01b8: v_cvt_u32_f32_e32 v4, v4
  01bc: v_readfirstlane_b32 s30, v3
  01c0: v_readfirstlane_b32 s0, v2
  01c4: v_readfirstlane_b32 s1, v4
  01c8: s_mul_i32 s29, s29, s30
  01cc: s_mul_i32 s19, s19, s0
  01d0: s_mul_hi_u32 s29, s30, s29
  01d4: s_mul_hi_u32 s19, s0, s19
  01d8: s_add_i32 s29, s30, s29
  01dc: s_add_i32 s0, s0, s19
  01e0: s_mul_i32 s28, s28, s1
  01e4: s_mul_hi_u32 s28, s1, s28
  01e8: s_add_i32 s1, s1, s28
  01ec: s_waitcnt vmcnt(0)
  01f0: v_lshrrev_b32_e32 v2, 25, v7
  01f4: v_and_b32_e32 v7, 0xfffffff, v7
  01fc: v_and_b32_e32 v12, 0x70, v2
  0204: v_mul_hi_u32 v13, v7, s29
  020c: buffer_load_dwordx4 v[2:5], v12, s[20:23], 0 offen offset:1428
  0214: buffer_load_dword v27, v12, s[20:23], 0 offen offset:1520
  021c: v_mul_lo_u32 v14, v13, s17
  0224: v_add_nc_u32_e32 v16, 1, v13
  0228: v_sub_nc_u32_e32 v14, v7, v14
  022c: v_cmp_le_u32_e32 vcc_lo, s17, v14
  0230: v_subrev_nc_u32_e32 v15, s17, v14
  0234: v_cndmask_b32_e32 v13, v13, v16, vcc_lo
  0238: v_cndmask_b32_e32 v23, v14, v15, vcc_lo
  023c: v_add_nc_u32_e32 v15, 1, v13
  0240: v_cmp_le_u32_e32 vcc_lo, s17, v23
  0244: v_cndmask_b32_e32 v13, v13, v15, vcc_lo
  0248: v_mul_hi_u32 v15, v7, s0
  0250: v_mul_hi_u32 v16, v13, s1
  0258: v_mul_lo_u32 v17, v15, s15
  0260: v_mul_lo_u32 v16, v16, s16
  0268: v_sub_nc_u32_e32 v7, v7, v17
  026c: v_sub_nc_u32_e32 v19, v13, v16
  0270: v_add_nc_u32_e32 v16, 1, v15
  0274: v_cmp_le_u32_e64 s0, s15, v7
  027c: v_subrev_nc_u32_e32 v18, s15, v7
  0280: v_subrev_nc_u32_e32 v17, s16, v19
  0284: v_cmp_le_u32_e64 s1, s16, v19
  028c: v_cndmask_b32_e64 v15, v15, v16, s0
  0294: v_cndmask_b32_e64 v7, v7, v18, s0
  029c: v_subrev_nc_u32_e32 v18, s17, v23
  02a0: v_cndmask_b32_e64 v19, v19, v17, s1
  02a8: v_add_nc_u32_e32 v16, 1, v15
  02ac: v_cmp_le_u32_e64 s0, s15, v7
  02b4: v_cndmask_b32_e32 v14, v23, v18, vcc_lo
  02b8: v_subrev_nc_u32_e32 v17, s16, v19
  02bc: v_cndmask_b32_e64 v7, v15, v16, s0
  02c4: v_cmp_le_u32_e64 s0, s16, v19
  02cc: v_cvt_f32_u32_e32 v14, v14
  02d0: v_cvt_f32_u32_e32 v7, v7
  02d4: v_cndmask_b32_e64 v13, v19, v17, s0
  02dc: v_add_f32_e32 v15, 0.5, v14
  02e0: s_mov_b32 s0, exec_lo
  02e4: v_add_f32_e32 v18, 0.5, v7
  02e8: v_cvt_f32_u32_e32 v13, v13
  02ec: v_mul_legacy_f32_e32 v6, v15, v6
  02f0: v_mul_legacy_f32_e32 v7, v18, v11
  02f4: v_add_f32_e32 v13, 0.5, v13
  02f8: v_fma_f32 v7, v7, 2.0, -1.0
  0300: v_mul_legacy_f32_e32 v11, v13, v11
  0304: v_fma_f32 v13, v6, 2.0, -1.0
  030c: v_fma_f32 v14, v11, 2.0, -1.0
  0314: v_mad_u32_u24 v11, v1, s3, 0x3c6ef35f                ; 0x3c6ef35f=0.01458439f
  0320: s_waitcnt vmcnt(1)
  0324: v_fma_f32 v44, v5, v7, v2
  032c: v_fma_f32 v6, v5, v14, v3
  0334: s_waitcnt vmcnt(0)
  0338: v_fmac_f32_e32 v4, v27, v13
  033c: v_add_f32_e32 v2, 0xbe800000, v44                    ; 0xbe800000=-0.25f
  0344: v_add_f32_e32 v3, 0xbe800000, v6                     ; 0xbe800000=-0.25f
  034c: v_add_f32_e32 v5, 0xbe800000, v4                     ; 0xbe800000=-0.25f
  0354: v_subrev_f32_e32 v2, s12, v2
  0358: v_subrev_f32_e32 v3, s13, v3
  035c: v_subrev_f32_e32 v5, s14, v5
  0360: v_floor_f32_e32 v2, v2
  0364: v_floor_f32_e32 v3, v3
  0368: v_floor_f32_e32 v5, v5
  036c: v_mad_u32_u24 v2, 0xc083c5, v2, s2
  0378: v_mad_u32_u24 v12, 0xc083c5, v3, s2
  0384: v_mad_u32_u24 v5, 0xc083c5, v5, s2
  0390: v_mad_u32_u24 v2, v12, v11, v2
  0398: v_mad_u32_u24 v16, v2, v5, v12
  03a0: v_lshrrev_b32_e32 v12, 12, v2
  03a4: v_mad_u32_u24 v5, v2, v16, v5
  03ac: v_lshrrev_b32_e32 v13, 12, v16
  03b0: v_xor_b32_e32 v2, v12, v2
  03b4: v_mad_u32_u24 v11, v16, v5, v11
  03bc: v_lshrrev_b32_e32 v12, 12, v5
  03c0: v_xor_b32_e32 v16, v13, v16
  03c4: v_lshrrev_b32_e32 v14, 12, v11
  03c8: v_xor_b32_e32 v5, v12, v5
  03cc: v_mov_b32_e32 v12, 0
  03d0: v_xor_b32_e32 v11, v14, v11
  03d4: v_mad_u32_u24 v2, v16, v11, v2
  03dc: v_mad_u32_u24 v3, v2, v5, v16
  03e4: v_and_b32_e32 v2, 0xffffff, v2
  03ec: v_cvt_f32_ubyte0_e32 v5, v9
  03f0: v_cvt_f32_u32_e32 v9, v10
  03f4: v_and_b32_e32 v3, 0xffffff, v3
  03fc: v_cvt_f32_u32_e32 v2, v2
  0400: v_add_f32_e32 v5, 0.5, v5
  0404: v_add_f32_e32 v10, 0.5, v9
  0408: v_cvt_f32_u32_e32 v3, v3
  040c: v_fma_f32 v2, 0x33800000, v2, -0.5                   ; 0x33800000=f16(0,0.23438)
  0418: v_fma_f32 v3, 0x33800000, v3, -0.5                   ; 0x33800000=f16(0,0.23438)
  0424: v_fmac_f32_e32 v5, s18, v2
  0428: v_fmac_f32_e32 v10, s18, v3
  042c: v_fma_f32 v9, 0x3e800000, v5, -1.0                   ; 0x3e800000=0.25f
  0438: v_lshl_add_u32 v5, v8, 6, v1
  0440: v_fma_f32 v3, 0x3e800000, v10, -1.0                  ; 0x3e800000=0.25f
  044c: v_sub_f32_e64 v2, 1.0, |v9|
  0454: v_lshl_add_u32 v8, v5, 1, v5
  045c: v_and_b32_e32 v11, 0x7fffffff, v9
  0464: v_and_b32_e32 v13, 0x7fffffff, v3
  046c: v_sub_f32_e64 v2, v2, |v3|
  0474: v_sub_f32_e64 v10, 1.0, |v2|
  047c: v_cmpx_lg_f32_e32 0, v10
  0480: s_branch 0xf7                                        ; -> L_0860
L_0484:
  0484: s_waitcnt lgkmcnt(0)
  0488: buffer_load_format_xy v[7:8], v0, s[24:27], 0 idxen
  0490: s_buffer_load_dwordx2 s[16:17], s[20:23], 0x408
  0498: s_buffer_load_dword s18, s[20:23], 0x588
  04a0: s_buffer_load_dword s19, s[32:35], 8
  04a8: s_buffer_load_dwordx4 s[12:15], s[0:3], 0xc0
  04b0: s_mov_b32 s2, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  04b8: s_waitcnt lgkmcnt(0)
  04bc: v_cvt_f32_u32_e32 v10, s17
  04c0: s_sub_i32 s15, 0, s17
  04c4: s_mul_i32 s3, s17, s16
  04c8: v_cvt_f32_u32_e32 v12, s16
  04cc: v_cvt_f32_u32_e32 v13, s3
  04d0: v_rcp_iflag_f32_e32 v10, v10
  04d4: v_cvt_f32_u32_e32 v6, s18
  04d8: s_sub_i32 s0, 0, s18
  04dc: v_rcp_iflag_f32_e32 v12, v12
  04e0: v_rcp_iflag_f32_e32 v13, v13
  04e4: v_rcp_iflag_f32_e32 v15, v6
  04e8: v_mul_legacy_f32_e32 v11, 0x4f7ffffe, v10
  04f0: v_mul_legacy_f32_e32 v13, 0x4f7ffffe, v13
  04f8: v_cvt_u32_f32_e32 v11, v11
  04fc: v_mul_legacy_f32_e32 v18, 0x4f7ffffe, v15
  0504: v_cvt_u32_f32_e32 v13, v13
  0508: v_readfirstlane_b32 s1, v11
  050c: v_readfirstlane_b32 s29, v13
  0510: s_mul_i32 s15, s15, s1
  0514: v_cvt_u32_f32_e32 v13, v18
  0518: s_mul_hi_u32 s15, s1, s15
  051c: s_add_i32 s1, s1, s15
  0520: s_sub_i32 s15, 0, s16
  0524: s_waitcnt vmcnt(0)
  0528: v_lshrrev_b32_e32 v2, 25, v7
  052c: v_and_b32_e32 v7, 0xfffffff, v7
  0534: v_and_b32_e32 v9, 0x70, v2
  053c: v_mul_hi_u32 v11, v7, s1
  0544: s_sub_i32 s1, 0, s3
  0548: buffer_load_dwordx4 v[2:5], v9, s[20:23], 0 offen offset:1040
  0550: buffer_load_dword v23, v9, s[20:23], 0 offen offset:1132
  0558: v_mul_lo_u32 v14, v11, s17
  0560: v_add_nc_u32_e32 v17, 1, v11
  0564: v_sub_nc_u32_e32 v6, v7, v14
  0568: v_mul_legacy_f32_e32 v14, 0x4f7ffffe, v12
  0570: v_cmp_le_u32_e32 vcc_lo, s17, v6
  0574: v_cvt_u32_f32_e32 v14, v14
  0578: v_subrev_nc_u32_e32 v16, s17, v6
  057c: v_cndmask_b32_e32 v11, v11, v17, vcc_lo
  0580: v_readfirstlane_b32 s28, v14
  0584: v_cndmask_b32_e32 v6, v6, v16, vcc_lo
  0588: v_add_nc_u32_e32 v14, 1, v11
  058c: s_mul_i32 s30, s15, s28
  0590: s_mul_i32 s15, s1, s29
  0594: v_cmp_le_u32_e32 vcc_lo, s17, v6
  0598: s_mul_hi_u32 s15, s29, s15
  059c: s_mul_hi_u32 s1, s28, s30
  05a0: s_add_i32 s29, s29, s15
  05a4: s_add_i32 s28, s28, s1
  05a8: v_cndmask_b32_e32 v11, v11, v14, vcc_lo
  05ac: v_mul_hi_u32 v14, v7, s29
  05b4: v_readfirstlane_b32 s1, v13
  05b8: v_mul_hi_u32 v16, v11, s28
  05c0: s_mul_i32 s0, s0, s1
  05c4: v_mul_lo_u32 v13, v14, s3
  05cc: s_mul_hi_u32 s0, s1, s0
  05d0: s_add_i32 s1, s1, s0
  05d4: v_mul_lo_u32 v16, v16, s16
  05dc: v_mul_hi_u32 v17, v1, s1
  05e4: v_sub_nc_u32_e32 v22, v7, v13
  05e8: v_add_nc_u32_e32 v13, 1, v14
  05ec: v_sub_nc_u32_e32 v11, v11, v16
  05f0: v_cmp_le_u32_e64 s0, s3, v22
  05f8: v_subrev_nc_u32_e32 v19, s3, v22
  05fc: v_mul_lo_u32 v18, v17, s18
  0604: v_subrev_nc_u32_e32 v16, s16, v11
  0608: v_cndmask_b32_e64 v13, v14, v13, s0
  0610: v_cndmask_b32_e64 v7, v22, v19, s0
  0618: v_cmp_le_u32_e64 s1, s16, v11
  0620: v_subrev_nc_u32_e32 v19, s17, v6
  0624: v_add_nc_u32_e32 v14, 1, v13
  0628: v_cmp_le_u32_e64 s0, s3, v7
  0630: v_cndmask_b32_e64 v11, v11, v16, s1
  0638: v_sub_nc_u32_e32 v16, v1, v18
  063c: v_cndmask_b32_e32 v6, v6, v19, vcc_lo
  0640: v_cndmask_b32_e64 v7, v13, v14, s0
  0648: v_subrev_nc_u32_e32 v18, s16, v11
  064c: v_cmp_le_u32_e64 s0, s16, v11
  0654: v_cvt_f32_u32_e32 v6, v6
  0658: v_subrev_nc_u32_e32 v13, s18, v16
  065c: v_cvt_f32_u32_e32 v7, v7
  0660: v_add_nc_u32_e32 v14, 1, v17
  0664: v_cndmask_b32_e64 v11, v11, v18, s0
  066c: v_cmp_le_u32_e64 s0, s18, v16
  0674: v_add_f32_e32 v19, 0.5, v6
  0678: v_add_f32_e32 v7, 0.5, v7
  067c: v_cvt_f32_u32_e32 v11, v11
  0680: v_cndmask_b32_e64 v13, v16, v13, s0
  0688: v_mul_legacy_f32_e32 v6, v19, v10
  068c: v_mul_legacy_f32_e32 v7, v7, v12
  0690: v_add_f32_e32 v11, 0.5, v11
  0694: v_cmp_le_u32_e32 vcc_lo, s18, v13
  0698: v_fma_f32 v7, v7, 2.0, -1.0
  06a0: v_mul_legacy_f32_e32 v11, v11, v12
  06a4: v_subrev_nc_u32_e32 v12, s18, v13
  06a8: v_fma_f32 v10, v11, 2.0, -1.0
  06b0: v_cndmask_b32_e32 v19, v13, v12, vcc_lo
  06b4: v_fma_f32 v13, v6, 2.0, -1.0
  06bc: v_cndmask_b32_e64 v11, v17, v14, s0
  06c4: v_mov_b32_e32 v12, 0
  06c8: s_mov_b32 s0, exec_lo
  06cc: s_waitcnt vmcnt(1)
  06d0: v_fma_f32 v6, v5, v10, v3
  06d8: v_fma_f32 v44, v5, v7, v2
  06e0: v_add_nc_u32_e32 v2, 1, v11
  06e4: s_waitcnt vmcnt(0)
  06e8: v_fmac_f32_e32 v4, v23, v13
  06ec: v_mul_lo_u32 v3, s18, v19
  06f4: v_add_f32_e32 v9, 0xbe800000, v6                     ; 0xbe800000=-0.25f
  06fc: v_add_f32_e32 v5, 0xbe800000, v44                    ; 0xbe800000=-0.25f
  0704: v_cndmask_b32_e32 v2, v11, v2, vcc_lo
  0708: v_add_f32_e32 v10, 0xbe800000, v4                    ; 0xbe800000=-0.25f
  0710: v_subrev_f32_e32 v9, s13, v9
  0714: v_subrev_f32_e32 v5, s12, v5
  0718: v_add_nc_u32_e32 v3, v3, v2
  071c: v_subrev_f32_e32 v10, s14, v10
  0720: v_floor_f32_e32 v9, v9
  0724: v_floor_f32_e32 v5, v5
  0728: v_mad_u32_u24 v3, 0xc083c5, v3, s2
  0734: v_floor_f32_e32 v10, v10
  0738: v_mad_u32_u24 v16, 0xc083c5, v9, s2
  0744: v_mad_u32_u24 v5, 0xc083c5, v5, s2
  0750: v_cvt_f32_u32_e32 v9, v19
  0754: v_mad_u32_u24 v10, 0xc083c5, v10, s2
  0760: v_mad_u32_u24 v5, v16, v3, v5
  0768: v_add_f32_e32 v9, 0.5, v9
  076c: v_mad_u32_u24 v16, v5, v10, v16
  0774: v_lshrrev_b32_e32 v11, 12, v5
  0778: v_mad_u32_u24 v10, v5, v16, v10
  0780: v_lshrrev_b32_e32 v13, 12, v16
  0784: v_xor_b32_e32 v5, v11, v5
  0788: v_mad_u32_u24 v3, v16, v10, v3
  0790: v_lshrrev_b32_e32 v11, 12, v10
  0794: v_xor_b32_e32 v16, v13, v16
  0798: v_lshrrev_b32_e32 v14, 12, v3
  079c: v_xor_b32_e32 v10, v11, v10
  07a0: v_xor_b32_e32 v3, v14, v3
  07a4: v_mad_u32_u24 v3, v16, v3, v5
  07ac: v_mad_u32_u24 v5, v3, v10, v16
  07b4: v_and_b32_e32 v3, 0xffffff, v3
  07bc: v_cvt_f32_u32_e32 v10, v2
  07c0: v_mul_lo_u32 v2, s18, v2
  07c8: v_and_b32_e32 v5, 0xffffff, v5
  07d0: v_cvt_f32_u32_e32 v3, v3
  07d4: v_add_f32_e32 v10, 0.5, v10
  07d8: v_cvt_f32_u32_e32 v5, v5
  07dc: v_fma_f32 v3, 0x33800000, v3, -0.5                   ; 0x33800000=f16(0,0.23438)
  07e8: v_fma_f32 v5, 0x33800000, v5, -0.5                   ; 0x33800000=f16(0,0.23438)
  07f4: v_fmac_f32_e32 v9, s19, v3
  07f8: v_mul_lo_u32 v3, s18, v8
  0800: v_fmac_f32_e32 v10, s19, v5
  0804: v_mul_legacy_f32_e32 v5, v9, v15
  0808: v_mul_lo_u32 v8, v3, s18
  0810: v_mul_legacy_f32_e32 v3, v10, v15
  0814: v_fma_f32 v9, v5, 2.0, -1.0
  081c: v_fma_f32 v3, v3, 2.0, -1.0
  0824: v_sub_f32_e64 v10, 1.0, |v9|
  082c: v_add3_u32 v5, v2, v19, v8
  0834: v_and_b32_e32 v11, 0x7fffffff, v9
  083c: v_and_b32_e32 v13, 0x7fffffff, v3
  0844: v_sub_f32_e64 v2, v10, |v3|
  084c: v_lshl_add_u32 v8, v5, 1, v5
  0854: v_sub_f32_e64 v10, 1.0, |v2|
  085c: v_cmpx_lg_f32_e32 0, v10
L_0860:
  0860: v_rcp_f32_e32 v12, v10
  0864: v_sub_f32_e32 v11, v13, v11
  0868: v_fma_f32 v11, v11, v12, 1.0
  0870: v_mul_legacy_f32_e32 v12, 0x3f490fdb, v11            ; 0x3f490fdb=0.7853982f
  0878: s_mov_b32 exec_lo, s0
  087c: v_mul_legacy_f32_e32 v11, 0.15915494, v12
  0880: v_cmp_gt_f32_e32 vcc_lo, 0, v9
  0884: v_fma_f32 v15, -v10, v10, 1.0
  088c: v_trunc_f32_e32 v11, v11
  0890: v_fma_f32 v11, v12, 0.15915494, -v11
  0898: v_fma_f32 v12, -v10, v10, 2.0
  08a0: v_cos_f32_e32 v13, v11
  08a4: v_sin_f32_e32 v11, v11
  08a8: v_sqrt_f32_e32 v12, v12
  08ac: v_and_b32_e32 v14, 0x7fffffff, v13
  08b4: v_and_b32_e32 v16, 0x7fffffff, v11
  08bc: v_cndmask_b32_e64 v9, v14, -|v13|, vcc_lo
  08c4: v_cmp_gt_f32_e32 vcc_lo, 0, v3
  08c8: v_and_b32_e32 v14, 0x7fffffff, v15
  08d0: v_mul_legacy_f32_e32 v10, v12, v10
  08d4: v_cndmask_b32_e64 v3, v16, -|v11|, vcc_lo
  08dc: v_cmp_gt_f32_e32 vcc_lo, 0, v2
  08e0: v_mul_legacy_f32_e32 v46, v9, v10
  08e4: v_mul_legacy_f32_e32 v16, v3, v10
  08e8: v_cndmask_b32_e64 v42, v14, -|v15|, vcc_lo
L_08f0:
  08f0: s_load_dwordx4 s[16:19], s[48:49], 0x80
  08f8: s_load_dwordx4 s[0:3], s[48:49], 0xc0
  0900: v_add_nc_u32_e32 v2, 2, v8
  0904: v_add_nc_u32_e32 v3, 1, v8
  0908: s_load_dwordx4 s[12:15], s[48:49], 0x100
  0910: s_waitcnt lgkmcnt(0)
  0914: buffer_load_format_x v26, v2, s[0:3], 0 idxen
  091c: buffer_load_format_x v2, v3, s[0:3], 0 idxen
  0924: buffer_load_format_x v10, v8, s[0:3], 0 idxen
  092c: s_waitcnt vmcnt(2)
  0930: v_lshrrev_b32_e32 v3, 29, v26
  0934: v_lshrrev_b32_e32 v8, 30, v26
  0938: s_waitcnt vmcnt(0)
  093c: v_bfe_u32 v14, v10, 16, 11
  0944: v_lshrrev_b32_e32 v9, 28, v26
  0948: v_and_b32_e32 v11, 0x7ff, v26
  0950: v_and_b32_e32 v3, 1, v3
  0954: v_and_b32_e32 v8, 1, v8
  0958: v_cvt_f32_u32_e32 v14, v14
  095c: v_and_b32_e32 v18, 1, v9
  0960: v_cvt_f32_u32_e32 v17, v11
  0964: v_and_b32_e32 v19, 0x7fff, v10
  096c: v_cmp_eq_u32_e32 vcc_lo, 1, v3
  0970: v_cmp_eq_u32_e64 s0, 1, v8
  0978: v_cmp_gt_i32_e64 s2, 0, v26
  0980: v_and_b32_e32 v9, 2.0, v26
  0984: v_lshrrev_b32_e32 v15, 17, v2
  0988: v_and_b32_e32 v11, 0x3ff, v2
  0990: v_and_b32_e32 v2, 0x8000, v10
  0998: v_cvt_f32_f16_e32 v3, v19
  099c: v_cmp_eq_u32_e64 s1, 1, v18
  09a4: v_mul_legacy_f32_e32 v8, 0x3a001002, v17             ; 0x3a001002=0.0004885198f
  09ac: v_mul_legacy_f32_e32 v14, 0x3a001002, v14            ; 0x3a001002=0.0004885198f
  09b4: s_and_saveexec_b32 s3, vcc_lo
  09b8: s_cbranch_execz 2                                    ; -> L_09c4
  09bc: buffer_load_dword v17, v15, s[16:19], 0 idxen offset:52
L_09c4:
  09c4: s_andn2_b32 exec_lo, s3, exec_lo
  09c8: s_cbranch_execz 2                                    ; -> L_09d4
  09cc: buffer_load_dword v17, v15, s[12:15], 0 idxen offset:52
L_09d4:
  09d4: s_mov_b32 exec_lo, s3
  09d8: s_and_saveexec_b32 s2, s2
  09dc: s_cbranch_execz 0x86f                                ; -> L_2b9c
  09e0: s_load_dwordx4 s[36:39], s[48:49], 96
  09e8: s_waitcnt vmcnt(0)
  09ec: v_and_b32_e32 v17, 0xffffff, v17
  09f4: v_add_nc_u32_e32 v27, v17, v11
  09f8: s_and_saveexec_b32 s2, vcc_lo
  09fc: s_cbranch_execz 9                                    ; -> L_0a24
  0a00: buffer_load_dwordx3 v[23:25], v15, s[16:19], 0 idxen
  0a08: buffer_load_dwordx3 v[20:22], v15, s[16:19], 0 idxen offset:16
  0a10: buffer_load_dwordx3 v[17:19], v15, s[16:19], 0 idxen offset:32
  0a18: buffer_load_dword v15, v15, s[16:19], 0 idxen offset:48
  0a20: s_waitcnt vmcnt(0)
L_0a24:
  0a24: s_andn2_b32 exec_lo, s2, exec_lo
  0a28: s_cbranch_execz 8                                    ; -> L_0a4c
  0a2c: buffer_load_dwordx3 v[23:25], v15, s[12:15], 0 idxen
  0a34: buffer_load_dwordx3 v[20:22], v15, s[12:15], 0 idxen offset:16
  0a3c: buffer_load_dwordx3 v[17:19], v15, s[12:15], 0 idxen offset:32
  0a44: buffer_load_dword v15, v15, s[12:15], 0 idxen offset:48
L_0a4c:
  0a4c: s_mov_b32 exec_lo, s2
  0a50: s_load_dwordx4 s[28:31], s[4:5], 0x480
  0a58: v_nop
  0a5c: s_load_dwordx4 s[12:15], s[4:5], 0x680
  0a64: v_readfirstlane_b32 s2, v27
  0a68: s_and_b32 s2, s2, 0x3fff
  0a70: s_mul_i32 s51, s2, 0x74
  0a78: s_add_i32 s2, s51, 8
  0a7c: s_waitcnt lgkmcnt(0)
  0a80: s_buffer_load_dword s2, s[28:31], s2
  0a88: s_buffer_load_dword s3, s[12:15], 0x710
  0a90: s_buffer_load_dword s52, s[28:31], s51
  0a98: s_waitcnt lgkmcnt(0)
  0a9c: s_cmp_lg_u32 s3, s2
  0aa0: s_cselect_b32 s2, exec_lo, 0
  0aa4: s_lshr_b32 s3, s52, 22
  0aa8: s_cmp_lg_u32 s6, s3
  0aac: s_cselect_b32 s3, exec_lo, 0
  0ab0: s_or_b32 s2, s3, s2
  0ab4: s_and_b32 vcc_lo, exec_lo, s2
  0ab8: s_cbranch_vccnz 0x838                                ; -> L_2b9c
  0abc: s_add_i32 s2, s51, 12
  0ac0: v_lshrrev_b32_e32 v26, 9, v26
  0ac4: s_buffer_load_dwordx4 s[16:19], s[28:31], s2
  0acc: v_sub_f32_e32 v29, 1.0, v8
  0ad0: v_and_b32_e32 v26, 0x7fffc, v26
  0ad8: v_sub_f32_e32 v29, v29, v14
  0adc: s_waitcnt lgkmcnt(0)
  0ae0: s_lshl_b32 s2, s16, 5
  0ae4: s_add_i32 s16, s51, 64
  0ae8: s_load_dwordx4 s[12:15], s[10:11], s2
  0af0: s_buffer_load_dword s53, s[28:31], s16
  0af8: s_waitcnt lgkmcnt(0)
  0afc: s_buffer_load_dwordx2 s[2:3], s[12:15], null
  0b04: s_waitcnt lgkmcnt(0)
  0b08: s_lshl_b32 s2, s2, 4
  0b0c: s_lshl_b32 s3, s3, 2
  0b10: s_and_b32 s2, s2, 0x1ffff0
  0b18: s_or_b32 s2, s2, 12
  0b1c: v_add_nc_u32_e32 v26, s2, v26
  0b20: s_add_i32 s2, s2, s3
  0b24: buffer_load_dword v28, v26, s[12:15], 0 offen
  0b2c: s_waitcnt vmcnt(0)
  0b30: v_lshrrev_b32_e32 v26, 17, v28
  0b34: v_lshlrev_b32_e32 v30, 1, v28
  0b38: v_and_b32_e32 v26, 0x7ff0, v26
  0b40: v_and_b32_e32 v31, 0xfe, v30
  0b48: buffer_load_dwordx2 v[26:27], v26, s[12:15], 0 offen offset:12
  0b50: s_waitcnt vmcnt(0)
  0b54: v_and_b32_e32 v27, 0xffff, v27
  0b5c: v_lshlrev_b32_e32 v26, 2, v26
  0b60: v_and_or_b32 v26, v26, 0x10000, v27
  0b6c: v_lshl_add_u32 v26, v26, 1, s2
  0b74: s_add_i32 s2, s51, 28
  0b78: s_buffer_load_dwordx4 s[40:43], s[28:31], s2
  0b80: s_lshl_b32 s2, s17, 5
  0b84: v_add_nc_u32_e32 v27, v26, v31
  0b88: v_lshrrev_b32_e32 v31, 6, v28
  0b8c: v_lshrrev_b32_e32 v28, 13, v28
  0b90: s_add_i32 s17, s51, 96
  0b98: v_and_b32_e32 v30, 0x7ffffffc, v27
  0ba0: v_and_b32_e32 v31, 0xfe, v31
  0ba8: v_and_b32_e32 v28, 0xfe, v28
  0bb0: v_lshrrev_b32_e32 v27, 1, v27
  0bb4: buffer_load_dword v30, v30, s[12:15], 0 offen
  0bbc: v_add_nc_u32_e32 v31, v26, v31
  0bc0: v_add_nc_u32_e32 v26, v26, v28
  0bc4: v_and_b32_e32 v27, 1, v27
  0bc8: v_and_b32_e32 v32, 0x7ffffffc, v31
  0bd0: v_and_b32_e32 v28, 0x7ffffffc, v26
  0bd8: v_cmp_eq_u32_e32 vcc_lo, 1, v27
  0bdc: v_lshrrev_b32_e32 v26, 1, v26
  0be0: buffer_load_dword v32, v32, s[12:15], 0 offen
  0be8: buffer_load_dword v34, v28, s[12:15], 0 offen
  0bf0: v_nop
  0bf4: s_load_dwordx4 s[12:15], s[10:11], s2
  0bfc: s_add_i32 s2, s51, 4
  0c00: v_and_b32_e32 v26, 1, v26
  0c04: s_buffer_load_dword s6, s[28:31], s2
  0c0c: s_add_i32 s2, s51, 44
  0c10: s_buffer_load_dwordx2 s[2:3], s[28:31], s2
  0c18: s_waitcnt lgkmcnt(0)
  0c1c: s_cmp_eq_u32 s3, 0
  0c20: s_cselect_b32 s16, exec_lo, 0
  0c24: s_cmp_lg_u32 s3, 0
  0c28: s_buffer_load_dword s3, s[28:31], s17
  0c30: s_waitcnt vmcnt(2)
  0c34: v_lshrrev_b32_e32 v28, 16, v30
  0c38: v_and_b32_e32 v30, 0xffff, v30
  0c40: v_cndmask_b32_e32 v28, v30, v28, vcc_lo
  0c44: v_lshrrev_b32_e32 v30, 1, v31
  0c48: v_mul_lo_u32 v27, v28, s43
  0c50: v_and_b32_e32 v30, 1, v30
  0c54: s_waitcnt vmcnt(1)
  0c58: v_and_b32_e32 v38, 0xffff, v32
  0c60: s_waitcnt vmcnt(0)
  0c64: v_and_b32_e32 v31, 0xffff, v34
  0c6c: v_cmp_eq_u32_e32 vcc_lo, 1, v30
  0c70: v_lshrrev_b32_e32 v30, 16, v34
  0c74: v_add_nc_u32_e32 v33, s42, v27
  0c78: v_lshrrev_b32_e32 v27, 16, v32
  0c7c: v_cndmask_b32_e32 v27, v38, v27, vcc_lo
  0c80: v_cmp_eq_u32_e32 vcc_lo, 1, v26
  0c84: v_cndmask_b32_e32 v26, v31, v30, vcc_lo
  0c88: s_cbranch_scc0 0xa4                                  ; -> L_0f1c
L_0c8c:
  0c8c: buffer_load_dword v30, v33, s[12:15], 0 offen
  0c94: s_waitcnt vmcnt(0)
  0c98: v_and_b32_e32 v31, 0x3ff, v30
  0ca0: v_bfe_u32 v32, v30, 10, 10
  0ca8: v_bfe_u32 v30, v30, 20, 10
  0cb0: v_cvt_f32_u32_e32 v31, v31
  0cb4: v_cvt_f32_u32_e32 v32, v32
  0cb8: v_cvt_f32_u32_e32 v33, v30
  0cbc: v_fma_f32 v30, 0x3b002008, v31, -1.0                 ; 0x3b002008=0.001955034f
  0cc8: v_fma_f32 v31, 0x3b002008, v32, -1.0                 ; 0x3b002008=0.001955034f
  0cd4: v_fma_f32 v32, 0x3b002008, v33, -1.0                 ; 0x3b002008=0.001955034f
  0ce0: s_branch 0x137                                       ; -> L_11c0
L_0ce4:
  0ce4: s_cmp_lg_u32 s7, 2
  0ce8: s_cbranch_scc1 0x69                                  ; -> L_0e90
  0cec: s_load_dwordx4 s[28:31], s[48:49], 0x140
  0cf4: s_waitcnt lgkmcnt(0)
  0cf8: s_buffer_load_dword s0, s[32:35], null
  0d00: v_lshrrev_b32_e32 v3, 10, v0
  0d04: v_and_b32_e32 v5, 0x3ff, v0
  0d0c: s_buffer_load_dwordx4 s[12:15], s[20:23], 0x3ec
  0d14: s_buffer_load_dwordx2 s[36:37], s[20:23], 0x3f8
  0d1c: v_cvt_f32_u32_e32 v4, v3
  0d20: v_cvt_f32_u32_e32 v7, v5
  0d24: v_add_f32_e32 v6, 0.5, v4
  0d28: v_add_f32_e32 v8, 0.5, v7
  0d2c: s_waitcnt lgkmcnt(0)
  0d30: v_cvt_u32_f32_e32 v2, s0
  0d34: s_buffer_load_dwordx4 s[0:3], s[28:31], 16
  0d3c: s_buffer_load_dwordx4 s[16:19], s[28:31], 28
  0d44: v_cvt_f32_u32_e32 v10, s12
  0d48: s_buffer_load_dwordx4 s[28:31], s[28:31], 40
  0d50: v_add_nc_u32_e32 v2, v2, v1
  0d54: v_mul_lo_u32 v3, s14, v3
  0d5c: v_rcp_iflag_f32_e32 v10, v10
  0d60: v_and_b32_e32 v2, 63, v2
  0d64: v_cvt_f32_ubyte0_e32 v2, v2
  0d68: v_mul_f32_e32 v8, v8, v10
  0d6c: v_fmac_f32_e32 v4, 0x40b2d2d8, v2                    ; 0x40b2d2d8=5.588238f
  0d74: v_fmac_f32_e32 v7, 0x40b2d2d8, v2                    ; 0x40b2d2d8=5.588238f
  0d7c: v_mad_f32 v8, v8, 2.0, -1.0
  0d84: v_mul_legacy_f32_e32 v2, 0x3bbf4590, v4              ; 0x3bbf4590=0.00583715f
  0d8c: v_and_b32_e32 v4, 0x3ff, v1
  0d94: v_fmac_f32_e32 v2, 0x3d897143, v7                    ; 0x3d897143=0.06711056f
  0d9c: v_cvt_f32_u32_e32 v7, s13
  0da0: v_cvt_f32_u32_e32 v9, v4
  0da4: v_fract_f32_e32 v2, v2
  0da8: v_rcp_iflag_f32_e32 v7, v7
  0dac: v_add_f32_e32 v9, 0.5, v9
  0db0: v_mul_legacy_f32_e32 v2, 0x4253ee82, v2              ; 0x4253ee82=52.98292f
  0db8: v_mul_f32_e32 v9, s37, v9
  0dbc: v_fract_f32_e32 v2, v2
  0dc0: v_mul_f32_e32 v6, v6, v7
  0dc4: v_mul_legacy_f32_e32 v2, 0x41800000, v2              ; 0x41800000=16f
  0dcc: v_mad_f32 v6, v6, -2.0, 1.0
  0dd4: v_cvt_u32_f32_e32 v2, v2
  0dd8: s_waitcnt lgkmcnt(0)
  0ddc: v_mul_f32_e32 v10, s1, v6
  0de0: v_mul_f32_e32 v13, s17, v6
  0de4: v_mul_f32_e32 v6, s29, v6
  0de8: v_bfrev_b32_e32 v11, v2
  0dec: v_cvt_f32_u32_e32 v2, v2
  0df0: v_mac_f32_e32 v13, s16, v8
  0df4: v_mac_f32_e32 v6, s28, v8
  0df8: v_mac_f32_e32 v10, s0, v8
  0dfc: v_cvt_f32_u32_e32 v14, v11
  0e00: v_add_f32_e32 v2, 0.5, v2
  0e04: v_mul_legacy_f32_e32 v7, 0x2f800000, v14             ; 0x2f800000=f16(0,0.11719)
  0e0c: v_fma_f32 v42, 0xbe000000, v2, 1.0                   ; 0xbe000000=-0.125f
  0e18: v_mul_lo_u32 v2, s14, v5
  0e20: v_exp_f32_e32 v5, v9
  0e24: v_trunc_f32_e32 v7, v7
  0e28: v_fma_f32 v9, -v42, v42, 1.0
  0e30: v_fma_f32 v7, 0x2f800000, v14, -v7                   ; 0x2f800000=f16(0,0.11719)
  0e3c: v_max_f32_e32 v9, 0, v9
  0e40: v_mul_lo_u32 v2, v2, s13
  0e48: v_add_f32_e32 v11, -1.0, v5
  0e4c: v_cos_f32_e32 v14, v7
  0e50: v_sin_f32_e32 v15, v7
  0e54: v_add3_u32 v5, v3, v4, v2
  0e5c: v_mul_f32_e32 v2, s36, v11
  0e60: v_add_f32_e32 v4, s30, v6
  0e64: v_add_f32_e32 v3, s2, v10
  0e68: v_sqrt_f32_e32 v9, v9
  0e6c: v_add_f32_e32 v7, s18, v13
  0e70: v_lshl_add_u32 v8, v5, 1, v5
  0e78: v_mul_f32_e32 v4, v4, v2
  0e7c: v_mul_f32_e32 v44, v3, v2
  0e80: v_mul_f32_e32 v6, v7, v2
  0e84: v_mul_legacy_f32_e32 v16, v15, v9
  0e88: v_mul_legacy_f32_e32 v46, v14, v9
  0e8c: s_branch -360                                        ; -> L_08f0
L_0e90:
  0e90: s_waitcnt lgkmcnt(0)
  0e94: s_load_dwordx4 s[0:3], s[4:5], 0x300
  0e9c: v_cvt_f32_u32_e32 v5, v1
  0ea0: v_bfrev_b32_e32 v6, v1
  0ea4: v_add_f32_e32 v5, 0.5, v5
  0ea8: v_cvt_f32_u32_e32 v6, v6
  0eac: v_fma_f32 v42, 0xbd000000, v5, 1.0                   ; 0xbd000000=-0.03125f
  0eb8: v_mul_legacy_f32_e32 v5, 0x2f800000, v6              ; 0x2f800000=f16(0,0.11719)
  0ec0: v_fma_f32 v7, -v42, v42, 1.0
  0ec8: v_trunc_f32_e32 v5, v5
  0ecc: s_waitcnt lgkmcnt(0)
  0ed0: buffer_load_dwordx3 v[2:4], v0, s[0:3], 0 idxen
  0ed8: v_max_f32_e32 v7, 0, v7
  0edc: v_fma_f32 v5, 0x2f800000, v6, -v5                    ; 0x2f800000=f16(0,0.11719)
  0ee8: v_sqrt_f32_e32 v6, v7
  0eec: v_cos_f32_e32 v7, v5
  0ef0: v_sin_f32_e32 v9, v5
  0ef4: v_lshl_add_u32 v5, v0, 6, v1
  0efc: v_mul_legacy_f32_e32 v46, v7, v6
  0f00: v_lshl_add_u32 v8, v5, 1, v5
  0f08: v_mul_legacy_f32_e32 v16, v9, v6
  0f0c: s_waitcnt vmcnt(0)
  0f10: v_mov_b32_e32 v6, v3
  0f14: v_mov_b32_e32 v44, v2
  0f18: s_branch -395                                        ; -> L_08f0
L_0f1c:
  0f1c: s_cmp_lg_u32 s18, 0
  0f20: s_cbranch_scc0 51                                    ; -> L_0ff0
  0f24: s_lshl_b32 s17, s18, 5
  0f28: v_add_nc_u32_e32 v30, s40, v28
  0f2c: s_load_dwordx4 s[44:47], s[10:11], s17
  0f34: s_cmp_eq_u32 s2, 2
  0f38: v_mul_lo_u32 v30, v30, s41
  0f40: s_waitcnt lgkmcnt(0)
  0f44: buffer_load_format_x v30, v30, s[44:47], 0 idxen
  0f4c: s_cbranch_scc0 0x73                                  ; -> L_111c
  0f50: s_mov_b32 s17, exec_lo
  0f54: s_waitcnt vmcnt(0)
  0f58: v_cmpx_gt_i32_e32 0, v30
  0f5c: s_cbranch_execz 33                                   ; -> L_0fe4
  0f60: v_and_b32_e32 v31, 0x3ff, v30
  0f68: v_bfe_u32 v30, v30, 10, 10
  0f70: v_cvt_f32_u32_e32 v31, v31
  0f74: v_cvt_f32_u32_e32 v30, v30
  0f78: v_fma_f32 v31, 0x3b002008, v31, -1.0                 ; 0x3b002008=0.001955034f
  0f84: v_fma_f32 v30, 0x3b002008, v30, -1.0                 ; 0x3b002008=0.001955034f
  0f90: v_sub_f32_e64 v32, 1.0, |v31|
  0f98: v_cmp_le_f32_e32 vcc_lo, 0, v30
  0f9c: v_sub_f32_e64 v32, v32, |v30|
  0fa4: v_max_f32_e64 v33, -v32, -v32 clamp
  0fac: v_cndmask_b32_e64 v35, v33, -v33, vcc_lo
  0fb4: v_cmp_le_f32_e32 vcc_lo, 0, v31
  0fb8: v_add_f32_e32 v34, v35, v30
  0fbc: v_cndmask_b32_e64 v33, v33, -v33, vcc_lo
  0fc4: v_add_f32_e32 v30, v33, v31
  0fc8: v_mul_legacy_f32_e32 v31, v34, v34
  0fcc: v_fmac_f32_e32 v31, v30, v30
  0fd0: v_fmac_f32_e32 v31, v32, v32
  0fd4: v_rsq_f32_e32 v33, v31
  0fd8: v_mul_legacy_f32_e32 v30, v30, v33
  0fdc: v_mul_legacy_f32_e32 v31, v34, v33
  0fe0: v_mul_legacy_f32_e32 v32, v33, v32
L_0fe4:
  0fe4: s_andn2_b32 exec_lo, s17, exec_lo
  0fe8: s_cbranch_execz 74                                   ; -> L_1114
  0fec: s_branch 44                                          ; -> L_10a0
L_0ff0:
  0ff0: s_cmp_gt_u32 s2, 1
  0ff4: s_cbranch_scc0 0x6c                                  ; -> L_11a8
  0ff8: buffer_load_dword v30, v33, s[12:15], 0 offen
  1000: s_mov_b32 s17, exec_lo
  1004: s_waitcnt vmcnt(0)
  1008: v_cmpx_gt_i32_e32 0, v30
  100c: s_cbranch_execz 33                                   ; -> L_1094
  1010: v_and_b32_e32 v31, 0x3ff, v30
  1018: v_bfe_u32 v30, v30, 10, 10
  1020: v_cvt_f32_u32_e32 v31, v31
  1024: v_cvt_f32_u32_e32 v30, v30
  1028: v_fma_f32 v31, 0x3b002008, v31, -1.0                 ; 0x3b002008=0.001955034f
  1034: v_fma_f32 v30, 0x3b002008, v30, -1.0                 ; 0x3b002008=0.001955034f
  1040: v_sub_f32_e64 v32, 1.0, |v31|
  1048: v_cmp_le_f32_e32 vcc_lo, 0, v30
  104c: v_sub_f32_e64 v32, v32, |v30|
  1054: v_max_f32_e64 v33, -v32, -v32 clamp
  105c: v_cndmask_b32_e64 v35, v33, -v33, vcc_lo
  1064: v_cmp_le_f32_e32 vcc_lo, 0, v31
  1068: v_add_f32_e32 v34, v35, v30
  106c: v_cndmask_b32_e64 v33, v33, -v33, vcc_lo
  1074: v_add_f32_e32 v30, v33, v31
  1078: v_mul_legacy_f32_e32 v31, v34, v34
  107c: v_fmac_f32_e32 v31, v30, v30
  1080: v_fmac_f32_e32 v31, v32, v32
  1084: v_rsq_f32_e32 v33, v31
  1088: v_mul_legacy_f32_e32 v30, v30, v33
  108c: v_mul_legacy_f32_e32 v31, v34, v33
  1090: v_mul_legacy_f32_e32 v32, v33, v32
L_1094:
  1094: s_andn2_b32 exec_lo, s17, exec_lo
  1098: s_cbranch_execz 30                                   ; -> L_1114
  109c: s_nop 0
L_10a0:
  10a0: v_cvt_f32_ubyte0_e32 v31, v30
  10a4: v_cvt_f32_ubyte1_e32 v30, v30
  10a8: v_fma_f32 v31, 0x3c008081, v31, -1.0                 ; 0x3c008081=0.007843138f
  10b4: v_fma_f32 v30, 0x3c008081, v30, -1.0                 ; 0x3c008081=0.007843138f
  10c0: v_sub_f32_e64 v32, 1.0, |v31|
  10c8: v_cmp_le_f32_e32 vcc_lo, 0, v30
  10cc: v_sub_f32_e64 v32, v32, |v30|
  10d4: v_max_f32_e64 v33, -v32, -v32 clamp
  10dc: v_cndmask_b32_e64 v35, v33, -v33, vcc_lo
  10e4: v_cmp_le_f32_e32 vcc_lo, 0, v31
  10e8: v_add_f32_e32 v34, v35, v30
  10ec: v_cndmask_b32_e64 v33, v33, -v33, vcc_lo
  10f4: v_add_f32_e32 v30, v33, v31
  10f8: v_mul_legacy_f32_e32 v31, v34, v34
  10fc: v_fmac_f32_e32 v31, v30, v30
  1100: v_fmac_f32_e32 v31, v32, v32
  1104: v_rsq_f32_e32 v33, v31
  1108: v_mul_legacy_f32_e32 v30, v30, v33
  110c: v_mul_legacy_f32_e32 v31, v34, v33
  1110: v_mul_legacy_f32_e32 v32, v33, v32
L_1114:
  1114: s_mov_b32 exec_lo, s17
  1118: s_branch 41                                          ; -> L_11c0
L_111c:
  111c: s_waitcnt vmcnt(0)
  1120: v_and_b32_e32 v31, 0x3ff, v30
  1128: v_bfe_u32 v30, v30, 10, 10
  1130: v_cvt_f32_u32_e32 v31, v31
  1134: v_cvt_f32_u32_e32 v30, v30
  1138: v_fma_f32 v31, 0x3b002008, v31, -1.0                 ; 0x3b002008=0.001955034f
  1144: v_fma_f32 v30, 0x3b002008, v30, -1.0                 ; 0x3b002008=0.001955034f
  1150: v_sub_f32_e64 v32, 1.0, |v31|
  1158: v_cmp_le_f32_e32 vcc_lo, 0, v30
  115c: v_sub_f32_e64 v32, v32, |v30|
  1164: v_max_f32_e64 v33, -v32, -v32 clamp
  116c: v_cndmask_b32_e64 v35, v33, -v33, vcc_lo
  1174: v_cmp_le_f32_e32 vcc_lo, 0, v31
  1178: v_add_f32_e32 v34, v35, v30
  117c: v_cndmask_b32_e64 v33, v33, -v33, vcc_lo
  1184: v_add_f32_e32 v30, v33, v31
  1188: v_mul_legacy_f32_e32 v31, v34, v34
  118c: v_fmac_f32_e32 v31, v30, v30
  1190: v_fmac_f32_e32 v31, v32, v32
  1194: v_rsq_f32_e32 v33, v31
  1198: v_mul_legacy_f32_e32 v30, v30, v33
  119c: v_mul_legacy_f32_e32 v31, v34, v33
  11a0: v_mul_legacy_f32_e32 v32, v33, v32
  11a4: s_branch 6                                           ; -> L_11c0
L_11a8:
  11a8: v_mov_b32_e32 v31, 0
  11ac: v_mov_b32_e32 v32, 1.0
  11b0: s_cmp_lg_u32 s2, 0
  11b4: v_mov_b32_e32 v30, v31
  11b8: s_cbranch_scc0 -332                                  ; -> L_0c8c
  11bc: s_nop 0
L_11c0:
  11c0: v_mul_lo_u32 v33, v27, s43
  11c8: s_andn2_b32 vcc_lo, exec_lo, s16
  11cc: v_add_nc_u32_e32 v36, s42, v33
  11d0: s_cbranch_vccz 22                                    ; -> L_122c
L_11d4:
  11d4: buffer_load_dword v33, v36, s[12:15], 0 offen
  11dc: s_waitcnt vmcnt(0)
  11e0: v_and_b32_e32 v34, 0x3ff, v33
  11e8: v_bfe_u32 v35, v33, 10, 10
  11f0: v_bfe_u32 v33, v33, 20, 10
  11f8: v_cvt_f32_u32_e32 v34, v34
  11fc: v_cvt_f32_u32_e32 v35, v35
  1200: v_cvt_f32_u32_e32 v36, v33
  1204: v_fma_f32 v33, 0x3b002008, v34, -1.0                 ; 0x3b002008=0.001955034f
  1210: v_fma_f32 v34, 0x3b002008, v35, -1.0                 ; 0x3b002008=0.001955034f
  121c: v_fma_f32 v35, 0x3b002008, v36, -1.0                 ; 0x3b002008=0.001955034f
  1228: s_branch 0xa9                                        ; -> L_14d0
L_122c:
  122c: s_cmp_lg_u32 s18, 0
  1230: s_cbranch_scc0 51                                    ; -> L_1300
  1234: s_lshl_b32 s17, s18, 5
  1238: v_add_nc_u32_e32 v33, s40, v27
  123c: s_load_dwordx4 s[44:47], s[10:11], s17
  1244: s_cmp_eq_u32 s2, 2
  1248: v_mul_lo_u32 v33, v33, s41
  1250: s_waitcnt lgkmcnt(0)
  1254: buffer_load_format_x v33, v33, s[44:47], 0 idxen
  125c: s_cbranch_scc0 0x73                                  ; -> L_142c
  1260: s_mov_b32 s17, exec_lo
  1264: s_waitcnt vmcnt(0)
  1268: v_cmpx_gt_i32_e32 0, v33
  126c: s_cbranch_execz 33                                   ; -> L_12f4
  1270: v_and_b32_e32 v34, 0x3ff, v33
  1278: v_bfe_u32 v33, v33, 10, 10
  1280: v_cvt_f32_u32_e32 v34, v34
  1284: v_cvt_f32_u32_e32 v33, v33
  1288: v_fma_f32 v34, 0x3b002008, v34, -1.0                 ; 0x3b002008=0.001955034f
  1294: v_fma_f32 v33, 0x3b002008, v33, -1.0                 ; 0x3b002008=0.001955034f
  12a0: v_sub_f32_e64 v35, 1.0, |v34|
  12a8: v_cmp_le_f32_e32 vcc_lo, 0, v33
  12ac: v_sub_f32_e64 v35, v35, |v33|
  12b4: v_max_f32_e64 v36, -v35, -v35 clamp
  12bc: v_cndmask_b32_e64 v39, v36, -v36, vcc_lo
  12c4: v_cmp_le_f32_e32 vcc_lo, 0, v34
  12c8: v_add_f32_e32 v37, v39, v33
  12cc: v_cndmask_b32_e64 v36, v36, -v36, vcc_lo
  12d4: v_add_f32_e32 v33, v36, v34
  12d8: v_mul_legacy_f32_e32 v34, v37, v37
  12dc: v_fmac_f32_e32 v34, v33, v33
  12e0: v_fmac_f32_e32 v34, v35, v35
  12e4: v_rsq_f32_e32 v36, v34
  12e8: v_mul_legacy_f32_e32 v33, v33, v36
  12ec: v_mul_legacy_f32_e32 v34, v37, v36
  12f0: v_mul_legacy_f32_e32 v35, v36, v35
L_12f4:
  12f4: s_andn2_b32 exec_lo, s17, exec_lo
  12f8: s_cbranch_execz 74                                   ; -> L_1424
  12fc: s_branch 44                                          ; -> L_13b0
L_1300:
  1300: s_cmp_gt_u32 s2, 1
  1304: s_cbranch_scc0 0x6c                                  ; -> L_14b8
  1308: buffer_load_dword v33, v36, s[12:15], 0 offen
  1310: s_mov_b32 s17, exec_lo
  1314: s_waitcnt vmcnt(0)
  1318: v_cmpx_gt_i32_e32 0, v33
  131c: s_cbranch_execz 33                                   ; -> L_13a4
  1320: v_and_b32_e32 v34, 0x3ff, v33
  1328: v_bfe_u32 v33, v33, 10, 10
  1330: v_cvt_f32_u32_e32 v34, v34
  1334: v_cvt_f32_u32_e32 v33, v33
  1338: v_fma_f32 v34, 0x3b002008, v34, -1.0                 ; 0x3b002008=0.001955034f
  1344: v_fma_f32 v33, 0x3b002008, v33, -1.0                 ; 0x3b002008=0.001955034f
  1350: v_sub_f32_e64 v35, 1.0, |v34|
  1358: v_cmp_le_f32_e32 vcc_lo, 0, v33
  135c: v_sub_f32_e64 v35, v35, |v33|
  1364: v_max_f32_e64 v36, -v35, -v35 clamp
  136c: v_cndmask_b32_e64 v39, v36, -v36, vcc_lo
  1374: v_cmp_le_f32_e32 vcc_lo, 0, v34
  1378: v_add_f32_e32 v37, v39, v33
  137c: v_cndmask_b32_e64 v36, v36, -v36, vcc_lo
  1384: v_add_f32_e32 v33, v36, v34
  1388: v_mul_legacy_f32_e32 v34, v37, v37
  138c: v_fmac_f32_e32 v34, v33, v33
  1390: v_fmac_f32_e32 v34, v35, v35
  1394: v_rsq_f32_e32 v36, v34
  1398: v_mul_legacy_f32_e32 v33, v33, v36
  139c: v_mul_legacy_f32_e32 v34, v37, v36
  13a0: v_mul_legacy_f32_e32 v35, v36, v35
L_13a4:
  13a4: s_andn2_b32 exec_lo, s17, exec_lo
  13a8: s_cbranch_execz 30                                   ; -> L_1424
  13ac: s_nop 0
L_13b0:
  13b0: v_cvt_f32_ubyte0_e32 v34, v33
  13b4: v_cvt_f32_ubyte1_e32 v33, v33
  13b8: v_fma_f32 v34, 0x3c008081, v34, -1.0                 ; 0x3c008081=0.007843138f
  13c4: v_fma_f32 v33, 0x3c008081, v33, -1.0                 ; 0x3c008081=0.007843138f
  13d0: v_sub_f32_e64 v35, 1.0, |v34|
  13d8: v_cmp_le_f32_e32 vcc_lo, 0, v33
  13dc: v_sub_f32_e64 v35, v35, |v33|
  13e4: v_max_f32_e64 v36, -v35, -v35 clamp
  13ec: v_cndmask_b32_e64 v39, v36, -v36, vcc_lo
  13f4: v_cmp_le_f32_e32 vcc_lo, 0, v34
  13f8: v_add_f32_e32 v37, v39, v33
  13fc: v_cndmask_b32_e64 v36, v36, -v36, vcc_lo
  1404: v_add_f32_e32 v33, v36, v34
  1408: v_mul_legacy_f32_e32 v34, v37, v37
  140c: v_fmac_f32_e32 v34, v33, v33
  1410: v_fmac_f32_e32 v34, v35, v35
  1414: v_rsq_f32_e32 v36, v34
  1418: v_mul_legacy_f32_e32 v33, v33, v36
  141c: v_mul_legacy_f32_e32 v34, v37, v36
  1420: v_mul_legacy_f32_e32 v35, v36, v35
L_1424:
  1424: s_mov_b32 exec_lo, s17
  1428: s_branch 41                                          ; -> L_14d0
L_142c:
  142c: s_waitcnt vmcnt(0)
  1430: v_and_b32_e32 v34, 0x3ff, v33
  1438: v_bfe_u32 v33, v33, 10, 10
  1440: v_cvt_f32_u32_e32 v34, v34
  1444: v_cvt_f32_u32_e32 v33, v33
  1448: v_fma_f32 v34, 0x3b002008, v34, -1.0                 ; 0x3b002008=0.001955034f
  1454: v_fma_f32 v33, 0x3b002008, v33, -1.0                 ; 0x3b002008=0.001955034f
  1460: v_sub_f32_e64 v35, 1.0, |v34|
  1468: v_cmp_le_f32_e32 vcc_lo, 0, v33
  146c: v_sub_f32_e64 v35, v35, |v33|
  1474: v_max_f32_e64 v36, -v35, -v35 clamp
  147c: v_cndmask_b32_e64 v39, v36, -v36, vcc_lo
  1484: v_cmp_le_f32_e32 vcc_lo, 0, v34
  1488: v_add_f32_e32 v37, v39, v33
  148c: v_cndmask_b32_e64 v36, v36, -v36, vcc_lo
  1494: v_add_f32_e32 v33, v36, v34
  1498: v_mul_legacy_f32_e32 v34, v37, v37
  149c: v_fmac_f32_e32 v34, v33, v33
  14a0: v_fmac_f32_e32 v34, v35, v35
  14a4: v_rsq_f32_e32 v36, v34
  14a8: v_mul_legacy_f32_e32 v33, v33, v36
  14ac: v_mul_legacy_f32_e32 v34, v37, v36
  14b0: v_mul_legacy_f32_e32 v35, v36, v35
  14b4: s_branch 6                                           ; -> L_14d0
L_14b8:
  14b8: v_mov_b32_e32 v34, 0
  14bc: v_mov_b32_e32 v35, 1.0
  14c0: s_cmp_lg_u32 s2, 0
  14c4: v_mov_b32_e32 v33, v34
  14c8: s_cbranch_scc0 -190                                  ; -> L_11d4
  14cc: s_nop 0
L_14d0:
  14d0: v_mul_lo_u32 v36, v26, s43
  14d8: s_andn2_b32 vcc_lo, exec_lo, s16
  14dc: v_add_nc_u32_e32 v39, s42, v36
  14e0: s_cbranch_vccz 22                                    ; -> L_153c
L_14e4:
  14e4: buffer_load_dword v36, v39, s[12:15], 0 offen
  14ec: s_waitcnt vmcnt(0)
  14f0: v_and_b32_e32 v37, 0x3ff, v36
  14f8: v_bfe_u32 v38, v36, 10, 10
  1500: v_bfe_u32 v36, v36, 20, 10
  1508: v_cvt_f32_u32_e32 v37, v37
  150c: v_cvt_f32_u32_e32 v38, v38
  1510: v_cvt_f32_u32_e32 v39, v36
  1514: v_fma_f32 v36, 0x3b002008, v37, -1.0                 ; 0x3b002008=0.001955034f
  1520: v_fma_f32 v37, 0x3b002008, v38, -1.0                 ; 0x3b002008=0.001955034f
  152c: v_fma_f32 v43, 0x3b002008, v39, -1.0                 ; 0x3b002008=0.001955034f
  1538: s_branch 0xa9                                        ; -> L_17e0
L_153c:
  153c: s_cmp_lg_u32 s18, 0
  1540: s_cbranch_scc0 51                                    ; -> L_1610
  1544: s_lshl_b32 s16, s18, 5
  1548: v_add_nc_u32_e32 v36, s40, v26
  154c: s_load_dwordx4 s[16:19], s[10:11], s16
  1554: s_cmp_eq_u32 s2, 2
  1558: v_mul_lo_u32 v36, v36, s41
  1560: s_waitcnt lgkmcnt(0)
  1564: buffer_load_format_x v36, v36, s[16:19], 0 idxen
  156c: s_cbranch_scc0 0x73                                  ; -> L_173c
  1570: s_mov_b32 s2, exec_lo
  1574: s_waitcnt vmcnt(0)
  1578: v_cmpx_gt_i32_e32 0, v36
  157c: s_cbranch_execz 33                                   ; -> L_1604
  1580: v_and_b32_e32 v37, 0x3ff, v36
  1588: v_bfe_u32 v36, v36, 10, 10
  1590: v_cvt_f32_u32_e32 v37, v37
  1594: v_cvt_f32_u32_e32 v36, v36
  1598: v_fma_f32 v37, 0x3b002008, v37, -1.0                 ; 0x3b002008=0.001955034f
  15a4: v_fma_f32 v36, 0x3b002008, v36, -1.0                 ; 0x3b002008=0.001955034f
  15b0: v_sub_f32_e64 v38, 1.0, |v37|
  15b8: v_cmp_le_f32_e32 vcc_lo, 0, v36
  15bc: v_sub_f32_e64 v38, v38, |v36|
  15c4: v_max_f32_e64 v39, -v38, -v38 clamp
  15cc: v_cndmask_b32_e64 v43, v39, -v39, vcc_lo
  15d4: v_cmp_le_f32_e32 vcc_lo, 0, v37
  15d8: v_add_f32_e32 v40, v43, v36
  15dc: v_cndmask_b32_e64 v39, v39, -v39, vcc_lo
  15e4: v_add_f32_e32 v36, v39, v37
  15e8: v_mul_legacy_f32_e32 v37, v40, v40
  15ec: v_fmac_f32_e32 v37, v36, v36
  15f0: v_fmac_f32_e32 v37, v38, v38
  15f4: v_rsq_f32_e32 v39, v37
  15f8: v_mul_legacy_f32_e32 v36, v36, v39
  15fc: v_mul_legacy_f32_e32 v37, v40, v39
  1600: v_mul_legacy_f32_e32 v43, v39, v38
L_1604:
  1604: s_andn2_b32 exec_lo, s2, exec_lo
  1608: s_cbranch_execz 74                                   ; -> L_1734
  160c: s_branch 44                                          ; -> L_16c0
L_1610:
  1610: s_cmp_gt_u32 s2, 1
  1614: s_cbranch_scc0 0x6c                                  ; -> L_17c8
  1618: buffer_load_dword v36, v39, s[12:15], 0 offen
  1620: s_mov_b32 s2, exec_lo
  1624: s_waitcnt vmcnt(0)
  1628: v_cmpx_gt_i32_e32 0, v36
  162c: s_cbranch_execz 33                                   ; -> L_16b4
  1630: v_and_b32_e32 v37, 0x3ff, v36
  1638: v_bfe_u32 v36, v36, 10, 10
  1640: v_cvt_f32_u32_e32 v37, v37
  1644: v_cvt_f32_u32_e32 v36, v36
  1648: v_fma_f32 v37, 0x3b002008, v37, -1.0                 ; 0x3b002008=0.001955034f
  1654: v_fma_f32 v36, 0x3b002008, v36, -1.0                 ; 0x3b002008=0.001955034f
  1660: v_sub_f32_e64 v38, 1.0, |v37|
  1668: v_cmp_le_f32_e32 vcc_lo, 0, v36
  166c: v_sub_f32_e64 v38, v38, |v36|
  1674: v_max_f32_e64 v39, -v38, -v38 clamp
  167c: v_cndmask_b32_e64 v43, v39, -v39, vcc_lo
  1684: v_cmp_le_f32_e32 vcc_lo, 0, v37
  1688: v_add_f32_e32 v40, v43, v36
  168c: v_cndmask_b32_e64 v39, v39, -v39, vcc_lo
  1694: v_add_f32_e32 v36, v39, v37
  1698: v_mul_legacy_f32_e32 v37, v40, v40
  169c: v_fmac_f32_e32 v37, v36, v36
  16a0: v_fmac_f32_e32 v37, v38, v38
  16a4: v_rsq_f32_e32 v39, v37
  16a8: v_mul_legacy_f32_e32 v36, v36, v39
  16ac: v_mul_legacy_f32_e32 v37, v40, v39
  16b0: v_mul_legacy_f32_e32 v43, v39, v38
L_16b4:
  16b4: s_andn2_b32 exec_lo, s2, exec_lo
  16b8: s_cbranch_execz 30                                   ; -> L_1734
  16bc: s_nop 0
L_16c0:
  16c0: v_cvt_f32_ubyte0_e32 v37, v36
  16c4: v_cvt_f32_ubyte1_e32 v36, v36
  16c8: v_fma_f32 v37, 0x3c008081, v37, -1.0                 ; 0x3c008081=0.007843138f
  16d4: v_fma_f32 v36, 0x3c008081, v36, -1.0                 ; 0x3c008081=0.007843138f
  16e0: v_sub_f32_e64 v38, 1.0, |v37|
  16e8: v_cmp_le_f32_e32 vcc_lo, 0, v36
  16ec: v_sub_f32_e64 v38, v38, |v36|
  16f4: v_max_f32_e64 v39, -v38, -v38 clamp
  16fc: v_cndmask_b32_e64 v43, v39, -v39, vcc_lo
  1704: v_cmp_le_f32_e32 vcc_lo, 0, v37
  1708: v_add_f32_e32 v40, v43, v36
  170c: v_cndmask_b32_e64 v39, v39, -v39, vcc_lo
  1714: v_add_f32_e32 v36, v39, v37
  1718: v_mul_legacy_f32_e32 v37, v40, v40
  171c: v_fmac_f32_e32 v37, v36, v36
  1720: v_fmac_f32_e32 v37, v38, v38
  1724: v_rsq_f32_e32 v39, v37
  1728: v_mul_legacy_f32_e32 v36, v36, v39
  172c: v_mul_legacy_f32_e32 v37, v40, v39
  1730: v_mul_legacy_f32_e32 v43, v39, v38
L_1734:
  1734: s_mov_b32 exec_lo, s2
  1738: s_branch 41                                          ; -> L_17e0
L_173c:
  173c: s_waitcnt vmcnt(0)
  1740: v_and_b32_e32 v37, 0x3ff, v36
  1748: v_bfe_u32 v36, v36, 10, 10
  1750: v_cvt_f32_u32_e32 v37, v37
  1754: v_cvt_f32_u32_e32 v36, v36
  1758: v_fma_f32 v37, 0x3b002008, v37, -1.0                 ; 0x3b002008=0.001955034f
  1764: v_fma_f32 v36, 0x3b002008, v36, -1.0                 ; 0x3b002008=0.001955034f
  1770: v_sub_f32_e64 v38, 1.0, |v37|
  1778: v_cmp_le_f32_e32 vcc_lo, 0, v36
  177c: v_sub_f32_e64 v38, v38, |v36|
  1784: v_max_f32_e64 v39, -v38, -v38 clamp
  178c: v_cndmask_b32_e64 v43, v39, -v39, vcc_lo
  1794: v_cmp_le_f32_e32 vcc_lo, 0, v37
  1798: v_add_f32_e32 v40, v43, v36
  179c: v_cndmask_b32_e64 v39, v39, -v39, vcc_lo
  17a4: v_add_f32_e32 v36, v39, v37
  17a8: v_mul_legacy_f32_e32 v37, v40, v40
  17ac: v_fmac_f32_e32 v37, v36, v36
  17b0: v_fmac_f32_e32 v37, v38, v38
  17b4: v_rsq_f32_e32 v39, v37
  17b8: v_mul_legacy_f32_e32 v36, v36, v39
  17bc: v_mul_legacy_f32_e32 v37, v40, v39
  17c0: v_mul_legacy_f32_e32 v43, v39, v38
  17c4: s_branch 6                                           ; -> L_17e0
L_17c8:
  17c8: v_mov_b32_e32 v37, 0
  17cc: v_mov_b32_e32 v43, 1.0
  17d0: s_cmp_lg_u32 s2, 0
  17d4: v_mov_b32_e32 v36, v37
  17d8: s_cbranch_scc0 -190                                  ; -> L_14e4
  17dc: s_nop 0
L_17e0:
  17e0: v_mul_legacy_f32_e32 v31, v31, v29
  17e4: v_mul_legacy_f32_e32 v39, v30, v29
  17e8: v_mul_legacy_f32_e32 v32, v32, v29
  17ec: s_buffer_load_dword s2, s[12:15], 12
  17f4: v_fmac_f32_e32 v31, v34, v8
  17f8: v_fmac_f32_e32 v39, v33, v8
  17fc: v_fmac_f32_e32 v32, v35, v8
  1800: v_fmac_f32_e32 v31, v37, v14
  1804: v_fmac_f32_e32 v39, v36, v14
  1808: v_fmac_f32_e32 v32, v43, v14
  180c: v_mul_legacy_f32_e32 v33, v31, v31
  1810: v_fmac_f32_e32 v33, v39, v39
  1814: s_waitcnt lgkmcnt(0)
  1818: s_lshr_b32 s16, s2, 3
  181c: s_lshr_b32 s17, s2, 7
  1820: v_fmac_f32_e32 v33, v32, v32
  1824: s_and_b32 s16, s16, 60
  1828: s_and_b32 s17, s17, 0x1fffffc
  1830: s_and_b32 s18, s2, 15
  1834: v_rsq_f32_e32 v33, v33
  1838: s_cmp_eq_u32 s18, 2
  183c: s_cselect_b32 s2, exec_lo, 0
  1840: s_cmp_lg_u32 s18, 2
  1844: v_mul_legacy_f32_e32 v30, v33, v39
  1848: v_mul_legacy_f32_e32 v31, v33, v31
  184c: v_mul_legacy_f32_e32 v23, v30, v23
  1850: v_mul_legacy_f32_e32 v20, v30, v20
  1854: v_fmac_f32_e32 v23, v24, v31
  1858: v_mul_legacy_f32_e32 v24, v32, v33
  185c: v_fmac_f32_e32 v20, v21, v31
  1860: v_fmac_f32_e32 v23, v25, v24
  1864: v_fmac_f32_e32 v20, v22, v24
  1868: v_mul_legacy_f32_e32 v25, v30, v17
  186c: v_mul_legacy_f32_e32 v22, v20, v20
  1870: v_fmac_f32_e32 v25, v18, v31
  1874: v_fmac_f32_e32 v22, v23, v23
  1878: v_fmac_f32_e32 v25, v19, v24
  187c: v_mad_u32_u24 v19, s16, v28, s17
  1884: v_fmac_f32_e32 v22, v25, v25
  1888: v_rsq_f32_e32 v18, v22
  188c: v_mul_legacy_f32_e32 v17, v18, v23
  1890: v_mul_legacy_f32_e32 v23, v18, v20
  1894: v_mul_legacy_f32_e32 v13, v18, v25
  1898: s_cbranch_scc1 3                                     ; -> L_18a8
  189c: buffer_load_dwordx2 v[19:20], v19, s[12:15], 0 offen
  18a4: s_branch 8                                           ; -> L_18c8
L_18a8:
  18a8: tbuffer_load_format_xy v[19:20], v19, s[12:15], 0 format:[BUF_FMT_16_16_SNORM] offen
  18b0: s_buffer_load_dword s18, s[12:15], 0x7c
  18b8: s_waitcnt vmcnt(0), lgkmcnt(0)
  18bc: v_mul_legacy_f32_e32 v19, s18, v19
  18c0: v_mul_legacy_f32_e32 v20, s18, v20
  18c4: s_nop 0
L_18c8:
  18c8: s_waitcnt vmcnt(0)
  18cc: v_mul_legacy_f32_e32 v19, v19, v29
  18d0: v_mul_legacy_f32_e32 v39, v20, v29
  18d4: v_mad_u32_u24 v21, s16, v27, s17
  18dc: s_andn2_b32 vcc_lo, exec_lo, s2
  18e0: s_cbranch_vccnz 3                                    ; -> L_18f0
  18e4: buffer_load_dwordx2 v[21:22], v21, s[12:15], 0 offen
  18ec: s_branch 8                                           ; -> L_1910
L_18f0:
  18f0: tbuffer_load_format_xy v[21:22], v21, s[12:15], 0 format:[BUF_FMT_16_16_SNORM] offen
  18f8: s_buffer_load_dword s18, s[12:15], 0x7c
  1900: s_waitcnt vmcnt(0), lgkmcnt(0)
  1904: v_mul_legacy_f32_e32 v21, s18, v21
  1908: v_mul_legacy_f32_e32 v22, s18, v22
  190c: s_nop 0
L_1910:
  1910: s_waitcnt vmcnt(0)
  1914: v_fmac_f32_e32 v19, v21, v8
  1918: v_fmac_f32_e32 v39, v22, v8
  191c: v_mad_u32_u24 v8, s16, v26, s17
  1924: s_andn2_b32 vcc_lo, exec_lo, s2
  1928: s_cbranch_vccnz 3                                    ; -> L_1938
  192c: buffer_load_dwordx2 v[21:22], v8, s[12:15], 0 offen
  1934: s_branch 8                                           ; -> L_1958
L_1938:
  1938: tbuffer_load_format_xy v[21:22], v8, s[12:15], 0 format:[BUF_FMT_16_16_SNORM] offen
  1940: s_buffer_load_dword s2, s[12:15], 0x7c
  1948: s_waitcnt vmcnt(0), lgkmcnt(0)
  194c: v_mul_legacy_f32_e32 v21, s2, v21
  1950: v_mul_legacy_f32_e32 v22, s2, v22
  1954: s_nop 0
L_1958:
  1958: s_load_dwordx4 s[40:43], s[4:5], 0xa60
  1960: s_load_dwordx4 s[16:19], s[4:5], 64
  1968: v_bfe_u32 v15, v15, 10, 13
  1970: s_load_dwordx4 s[12:15], s[4:5], 0xa20
  1978: s_waitcnt vmcnt(0)
  197c: v_fmac_f32_e32 v19, v21, v14
  1980: v_fmac_f32_e32 v39, v22, v14
  1984: v_mov_b32_e32 v31, 0
  1988: s_waitcnt lgkmcnt(0)
  198c: buffer_load_dword v24, v15, s[16:19], 0 idxen offset:20
  1994: buffer_load_dword v25, v15, s[16:19], 0 idxen offset:36
  199c: buffer_load_dword v8, v15, s[16:19], 0 idxen offset:52
  19a4: s_buffer_load_dword s2, s[12:15], s53
  19ac: s_waitcnt vmcnt(2)
  19b0: buffer_load_dword v24, v24, s[40:43], 0 idxen offset:4
  19b8: buffer_load_dword v15, v15, s[16:19], 0 idxen offset:8
  19c0: s_waitcnt lgkmcnt(0)
  19c4: v_nop
  19c8: s_lshl_b32 s16, s2, 5
  19cc: s_buffer_load_dword s2, s[12:15], s3
  19d4: s_load_dwordx8 s[12:19], s[10:11], s16
  19dc: s_mov_b32 s3, exec_lo
  19e0: s_waitcnt vmcnt(1)
  19e4: v_lshrrev_b32_e32 v14, 16, v24
  19e8: v_cmpx_eq_u32_e32 0, v25
  19ec: s_cbranch_execz 21                                   ; -> L_1a44
  19f0: s_buffer_load_dword s32, s[32:35], 16
  19f8: v_mul_legacy_f32_e32 v27, v16, v23
  19fc: s_lshr_b32 s33, s6, 28
  1a00: v_cvt_f32_ubyte0_e32 v21, s33
  1a04: v_fmac_f32_e32 v27, v46, v17
  1a08: v_add_f32_e32 v21, 0xc0a00000, v21                   ; 0xc0a00000=-5f
  1a10: v_fmac_f32_e32 v27, v42, v13
  1a14: v_max_f32_e32 v21, 0, v21
  1a18: v_log_f32_e64 v24, |v27|
  1a20: s_waitcnt lgkmcnt(0)
  1a24: v_mul_legacy_f32_e64 v22, v3, s32 mul:2
  1a2c: v_log_f32_e32 v22, v22
  1a30: v_add_f32_e32 v22, 0x40e00000, v22                   ; 0x40e00000=7f
  1a38: v_max_f32_e32 v22, 0, v22
  1a3c: v_sub_f32_e32 v22, v22, v24
  1a40: v_min_f32_e32 v31, v22, v21
L_1a44:
  1a44: s_mov_b32 exec_lo, s3
  1a48: s_load_dwordx4 s[32:35], s[4:5], 0x5e0
  1a50: v_mov_b32_e32 v26, 0
  1a54: s_waitcnt lgkmcnt(0)
  1a58: v_cmp_lt_f32_e64 s3, s2, 0
  1a60: v_mov_b32_e32 v24, 1.0
  1a64: v_fmac_f32_e32 v4, v3, v42
  1a68: v_fmac_f32_e32 v6, v3, v16
  1a6c: v_mov_b32_e32 v25, v26
  1a70: v_fmac_f32_e32 v44, v3, v46
  1a74: s_and_b32 vcc_lo, exec_lo, s3
  1a78: s_cbranch_vccnz 9                                    ; -> L_1aa0
  1a7c: v_cvt_u32_f32_e32 v22, s2
  1a80: v_readfirstlane_b32 s44, v22
  1a84: s_mul_i32 s44, s44, 12
  1a88: s_nop 0
  1a8c: s_nop 0
  1a90: s_nop 0
  1a94: s_nop 0
  1a98: buffer_load_dwordx3 v[24:26], v14, s[32:35], s44 idxen
L_1aa0:
  1aa0: s_waitcnt vmcnt(0)
  1aa4: v_fmac_f32_e32 v26, v25, v39
  1aa8: v_mov_b32_e32 v36, 0
  1aac: v_mov_b32_e32 v35, 1.0
  1ab0: s_and_b32 vcc_lo, exec_lo, s3
  1ab4: v_fmac_f32_e32 v26, v24, v19
  1ab8: v_mov_b32_e32 v34, v36
  1abc: s_cbranch_vccnz 5                                    ; -> L_1ad4
  1ac0: v_cvt_u32_f32_e32 v22, s2
  1ac4: v_readfirstlane_b32 s2, v22
  1ac8: s_mul_i32 s46, s2, 12
  1acc: buffer_load_dwordx3 v[34:36], v14, s[32:35], s46 idxen offset:48
L_1ad4:
  1ad4: s_load_dwordx4 s[56:59], s[8:9], 0x520
  1adc: s_waitcnt vmcnt(0)
  1ae0: v_fmac_f32_e32 v36, v35, v39
  1ae4: v_cvt_f16_f32_e32 v14, v23
  1ae8: v_cvt_f16_f32_e32 v17, v17
  1aec: v_cvt_f16_f32_e32 v18, v13
  1af0: s_lshr_b32 s2, s6, 10
  1af4: v_fmac_f32_e32 v36, v34, v19
  1af8: v_fma_mix_f32 v23, v14, v14, 0 op_sel_hi:[1,1,0]
  1b00: s_and_b32 s2, 1, s2
  1b04: v_cmp_lt_f32_e32 vcc_lo, 0, v15
  1b08: s_cmp_eq_u32 s2, 1
  1b0c: v_fma_mix_f32 v23, v17, v17, v23 op_sel_hi:[1,1,0]
  1b14: s_cselect_b32 s2, exec_lo, 0
  1b18: s_and_b32 s2, s2, vcc_lo
  1b1c: v_fma_mix_f32 v23, v18, v18, v23 op_sel_hi:[1,1,0]
  1b24: s_or_b32 s1, s1, s2
  1b28: s_waitcnt lgkmcnt(0)
  1b2c: image_sample_l v[19:22], [v26,v36,v31], s[12:19], s[56:59] dmask:0xf dim:SQ_RSRC_IMG_2D
  1b38: s_xor_b32 s1, s1, -1
  1b3c: v_rsq_f32_e32 v23, v23
  1b40: v_fma_mix_f32 v14, v23, v14, 0 op_sel_hi:[0,1,0]
  1b48: v_fma_mix_f32 v17, v23, v17, 0 op_sel_hi:[0,1,0]
  1b50: v_fma_mix_f32 v23, v23, v18, 0 op_sel_hi:[0,1,0]
  1b58: v_mov_b32_e32 v18, 0x1ffd
  1b60: v_mul_legacy_f32_e32 v24, v14, v14
  1b64: v_fmac_f32_e32 v24, v17, v17
  1b68: v_fmac_f32_e32 v24, v23, v23
  1b6c: v_rsq_f32_e32 v12, v24
  1b70: v_mul_legacy_f32_e32 v24, v12, v14
  1b74: v_mul_legacy_f32_e32 v39, v12, v17
  1b78: v_mul_legacy_f32_e32 v23, v12, v23
  1b7c: s_waitcnt vmcnt(0)
  1b80: v_max_f32_e64 v14, v21, v21 clamp
  1b88: v_max_f32_e64 v17, v20, v20 clamp
  1b90: v_max_f32_e64 v15, v19, v19 clamp
  1b98: s_and_saveexec_b32 s1, s1
  1b9c: s_cbranch_execz 98                                   ; -> L_1d28
  1ba0: v_and_b32_e32 v18, 0x1fff, v8
  1ba8: s_mov_b32 s2, exec_lo
  1bac: v_cmpx_gt_i32_e32 0, v8
  1bb0: s_cbranch_execz 92                                   ; -> L_1d24
  1bb4: v_bfe_u32 v19, v8, 13, 11
  1bbc: s_mov_b32 s3, exec_lo
  1bc0: v_cmpx_eq_u32_e32 0x7ff, v19
  1bc8: s_andn2_b32 exec_lo, s3, exec_lo
  1bcc: s_cbranch_execz 78                                   ; -> L_1d08
  1bd0: s_load_dwordx4 s[12:15], s[4:5], 0x8c0
  1bd8: v_mul_legacy_f32_e32 v21, v6, v6
  1bdc: s_mov_b32 s6, exec_lo
  1be0: v_fmac_f32_e32 v21, v44, v44
  1be4: v_fmac_f32_e32 v21, v4, v4
  1be8: v_sqrt_f32_e32 v21, v21
  1bec: s_waitcnt lgkmcnt(0)
  1bf0: buffer_load_dword v20, v19, s[12:15], 0 idxen offset:16
  1bf8: buffer_load_dwordx3 v[35:37], v19, s[12:15], 0 idxen
  1c00: buffer_load_dword v19, v19, s[12:15], 0 idxen offset:12
  1c08: v_mul_legacy_f32_e64 v21, 0x3d000000, v21 clamp      ; 0x3d000000=0.03125f
  1c14: v_mul_legacy_f32_e32 v21, 0x3d4ccccd, v21            ; 0x3d4ccccd=0.05f
  1c1c: v_fmac_f32_e64 v6, -v21, v16
  1c24: v_fmac_f32_e64 v44, -v21, v46
  1c2c: v_fmac_f32_e64 v4, -v21, v42
  1c34: s_waitcnt vmcnt(2)
  1c38: v_cvt_f32_u32_sdwa v29, v20 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0
  1c40: v_cvt_f32_u32_sdwa v20, v20 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1c48: s_waitcnt vmcnt(1)
  1c4c: v_sub_f32_e32 v6, v36, v6
  1c50: v_sub_f32_e32 v27, v37, v4
  1c54: v_fma_f32 v29, 0x38000080, v29, -1.0                 ; 0x38000080=3.051804e-05f
  1c60: v_fma_f32 v20, 0x38000080, v20, -1.0                 ; 0x38000080=3.051804e-05f
  1c6c: v_sub_f32_e64 v30, 1.0, |v29|
  1c74: v_cmp_le_f32_e32 vcc_lo, 0, v20
  1c78: v_sub_f32_e64 v30, v30, |v20|
  1c80: v_max_f32_e64 v31, -v30, -v30 clamp
  1c88: v_cndmask_b32_e64 v7, v31, -v31, vcc_lo
  1c90: v_cmp_le_f32_e32 vcc_lo, 0, v29
  1c94: v_add_f32_e32 v16, v7, v20
  1c98: v_cndmask_b32_e64 v31, v31, -v31, vcc_lo
  1ca0: v_sub_f32_e32 v7, v35, v44
  1ca4: v_mul_legacy_f32_e32 v20, v6, v6
  1ca8: v_mul_legacy_f32_e32 v13, v16, v16
  1cac: v_add_f32_e32 v12, v31, v29
  1cb0: v_fmac_f32_e32 v20, v7, v7
  1cb4: v_fmac_f32_e32 v13, v12, v12
  1cb8: v_fmac_f32_e32 v20, v27, v27
  1cbc: v_fmac_f32_e32 v13, v30, v30
  1cc0: v_rsq_f32_e32 v20, v20
  1cc4: v_rsq_f32_e32 v13, v13
  1cc8: v_mul_legacy_f32_e32 v6, v6, v20
  1ccc: v_mul_legacy_f32_e32 v7, v7, v20
  1cd0: v_mul_legacy_f32_e32 v4, v27, v20
  1cd4: v_mul_legacy_f32_e32 v16, v16, v13
  1cd8: v_mul_legacy_f32_e32 v12, v12, v13
  1cdc: v_mul_legacy_f32_e32 v13, v13, v30
  1ce0: v_mul_legacy_f32_e32 v6, v6, v16
  1ce4: v_fmac_f32_e32 v6, v7, v12
  1ce8: v_fmac_f32_e32 v6, v4, v13
  1cec: s_waitcnt vmcnt(0)
  1cf0: v_and_b32_e32 v4, 0x1fff, v19
  1cf8: v_cmpx_le_f32_e32 0, v6
  1cfc: v_mov_b32_e32 v4, v18
  1d00: s_mov_b32 exec_lo, s6
  1d04: v_mov_b32_e32 v18, v4
L_1d08:
  1d08: s_mov_b32 exec_lo, s3
  1d0c: v_mov_b32_e32 v4, 0
  1d10: s_mov_b32 s3, exec_lo
  1d14: v_cmpx_ne_u32_e32 0, v18
  1d18: v_mov_b32_e32 v4, v18
  1d1c: s_mov_b32 exec_lo, s3
  1d20: v_mov_b32_e32 v18, v4
L_1d24:
  1d24: s_andn2_b32 exec_lo, s2, exec_lo
L_1d28:
  1d28: s_mov_b32 exec_lo, s1
  1d2c: v_cndmask_b32_e64 v13, -1.0, 1.0, s0
  1d34: v_mov_b32_e32 v4, 0
  1d38: v_cmp_gt_u32_e64 s0, 0xf8000000, v10                 ; 0xf8000000=f16(0,-32768)
  1d44: v_lshrrev_b32_e32 v12, 30, v9
  1d48: v_mov_b32_e32 v27, 0
  1d4c: v_mul_legacy_f32_e32 v6, v39, v13
  1d50: v_mul_legacy_f32_e32 v7, v24, v13
  1d54: v_mul_legacy_f32_e32 v10, v23, v13
  1d58: v_mov_b32_e32 v16, v4
  1d5c: s_mov_b32 s1, exec_lo
  1d60: v_cmpx_ne_u32_e32 0x3ff, v11
  1d68: s_cbranch_execz 0x299                                ; -> L_27d0
  1d6c: s_nop 0
  1d70: s_nop 0
  1d74: s_nop 0
  1d78: buffer_load_format_x v11, v5, s[36:39], 0 idxen
  1d80: s_addk_i32 s51, 84
  1d84: s_and_b32 s6, s52, 0x100
  1d8c: s_buffer_load_dwordx2 s[2:3], s[28:31], s51
  1d94: v_or_b32_e32 v4, s6, v9
  1d98: v_cmp_ne_u32_e32 vcc_lo, 0, v4
  1d9c: v_cndmask_b32_e64 v12, 0, 1, vcc_lo
  1da4: s_waitcnt lgkmcnt(0)
  1da8: v_cmp_gt_f32_e32 vcc_lo, s2, v22
  1dac: s_cmp_lg_u32 s3, 0
  1db0: s_mov_b32 s3, exec_lo
  1db4: s_cselect_b32 s2, 1, 0
  1db8: v_cndmask_b32_e64 v4, 0, 1, vcc_lo
  1dc0: s_waitcnt vmcnt(0)
  1dc4: v_lshrrev_b32_e32 v5, 14, v11
  1dc8: v_and_b32_e32 v5, 1, v5
  1dcc: v_cmpx_eq_u32_e32 1, v5
  1dd0: s_cbranch_execz 0x27c                                ; -> L_27c4
  1dd4: v_and_b32_e32 v5, 0x3fff, v11
  1ddc: s_mov_b32 s6, 1
  1de0: s_nop 0
  1de4: buffer_load_dword v9, v5, s[28:31], 0 idxen
  1dec: s_waitcnt vmcnt(0)
  1df0: v_and_b32_sdwa v9, s6, v9 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  1df8: s_mov_b32 s6, exec_lo
  1dfc: v_cmpx_eq_u32_e32 1, v9
  1e00: s_cbranch_execz 0x270                                ; -> L_27c4
  1e04: s_nop 0
  1e08: s_nop 0
  1e0c: s_nop 0
  1e10: buffer_load_dword v13, v5, s[28:31], 0 idxen offset:12
  1e18: buffer_load_dword v9, v5, s[28:31], 0 idxen offset:16
  1e20: s_mov_b32 s16, exec_lo
  1e24: s_mov_b32 s17, exec_lo
  1e28: s_waitcnt vmcnt(1)
  1e2c: v_lshlrev_b32_e32 v16, 5, v13
L_1e30:
  1e30: v_readfirstlane_b32 s12, v16
  1e34: v_cmpx_eq_u32_e32 s12, v16
  1e38: s_load_dwordx4 s[12:15], s[10:11], s12
  1e40: s_waitcnt lgkmcnt(0)
  1e44: s_nop 0
  1e48: s_nop 0
  1e4c: s_nop 0
  1e50: buffer_load_dwordx2 v[19:20], off, s[12:15], 0
  1e58: s_andn2_wrexec_b32 s17, s17
  1e5c: s_cbranch_execnz -12                                 ; -> L_1e30
  1e60: s_mov_b32 exec_lo, s16
  1e64: s_waitcnt vmcnt(0)
  1e68: v_lshlrev_b32_e32 v13, 4, v19
  1e6c: v_lshrrev_b32_e32 v19, 13, v11
  1e70: s_mov_b32 s16, exec_lo
  1e74: s_mov_b32 s17, exec_lo
  1e78: v_and_or_b32 v26, v13, 0x1ffff0, 12
  1e84: v_and_b32_e32 v13, 0x3fffc, v19
  1e8c: v_add_nc_u32_e32 v19, v26, v13
L_1e90:
  1e90: v_readfirstlane_b32 s12, v16
  1e94: v_cmpx_eq_u32_e32 s12, v16
  1e98: s_load_dwordx4 s[12:15], s[10:11], s12
  1ea0: s_waitcnt lgkmcnt(0)
  1ea4: s_nop 0
  1ea8: s_nop 0
  1eac: s_nop 0
  1eb0: buffer_load_dword v13, v19, s[12:15], 0 offen
  1eb8: s_andn2_wrexec_b32 s17, s17
  1ebc: s_cbranch_execnz -12                                 ; -> L_1e90
  1ec0: s_mov_b32 exec_lo, s16
  1ec4: s_waitcnt vmcnt(0)
  1ec8: v_lshrrev_b32_e32 v19, 17, v13
  1ecc: s_mov_b32 s16, exec_lo
  1ed0: s_mov_b32 s17, exec_lo
  1ed4: v_and_b32_e32 v19, 0x7ff0, v19
  1edc: s_nop 0
L_1ee0:
  1ee0: v_readfirstlane_b32 s12, v16
  1ee4: v_cmpx_eq_u32_e32 s12, v16
  1ee8: s_load_dwordx4 s[12:15], s[10:11], s12
  1ef0: s_waitcnt lgkmcnt(0)
  1ef4: s_nop 0
  1ef8: s_nop 0
  1efc: s_nop 0
  1f00: buffer_load_dwordx2 v[21:22], v19, s[12:15], 0 offen offset:12
  1f08: s_andn2_wrexec_b32 s17, s17
  1f0c: s_cbranch_execnz -12                                 ; -> L_1ee0
  1f10: s_mov_b32 exec_lo, s16
  1f14: s_waitcnt vmcnt(0)
  1f18: v_and_b32_e32 v19, 0xffff, v22
  1f20: v_lshlrev_b32_e32 v21, 2, v21
  1f24: v_lshlrev_b32_e32 v20, 2, v20
  1f28: s_mov_b32 s16, exec_lo
  1f2c: s_mov_b32 s17, exec_lo
  1f30: v_and_or_b32 v19, v21, 0x10000, v19
  1f3c: v_lshlrev_b32_e32 v21, 1, v13
  1f40: v_lshlrev_b32_e32 v19, 1, v19
  1f44: v_and_b32_e32 v22, 0xfe, v21
  1f4c: v_add3_u32 v19, v26, v20, v19
  1f54: v_add_nc_u32_e32 v11, v19, v22
  1f58: v_and_b32_e32 v20, 0x7ffffffc, v11
L_1f60:
  1f60: v_readfirstlane_b32 s12, v16
  1f64: v_cmpx_eq_u32_e32 s12, v16
  1f68: s_load_dwordx4 s[12:15], s[10:11], s12
  1f70: s_waitcnt lgkmcnt(0)
  1f74: s_nop 0
  1f78: s_nop 0
  1f7c: s_nop 0
  1f80: buffer_load_dword v21, v20, s[12:15], 0 offen
  1f88: s_andn2_wrexec_b32 s17, s17
  1f8c: s_cbranch_execnz -12                                 ; -> L_1f60
  1f90: s_mov_b32 exec_lo, s16
  1f94: v_lshrrev_b32_e32 v20, 6, v13
  1f98: v_lshrrev_b32_e32 v11, 1, v11
  1f9c: s_waitcnt vmcnt(0)
  1fa0: v_lshrrev_b32_e32 v22, 16, v21
  1fa4: v_and_b32_e32 v21, 0xffff, v21
  1fac: s_mov_b32 s16, exec_lo
  1fb0: v_and_b32_e32 v20, 0xfe, v20
  1fb8: v_and_b32_e32 v11, 1, v11
  1fbc: s_mov_b32 s17, exec_lo
  1fc0: v_add_nc_u32_e32 v20, v19, v20
  1fc4: v_cmp_eq_u32_e32 vcc_lo, 1, v11
  1fc8: v_cndmask_b32_e32 v11, v21, v22, vcc_lo
  1fcc: v_and_b32_e32 v21, 0x7ffffffc, v20
  1fd4: s_nop 0
L_1fd8:
  1fd8: v_readfirstlane_b32 s12, v16
  1fdc: v_cmpx_eq_u32_e32 s12, v16
  1fe0: s_load_dwordx4 s[12:15], s[10:11], s12
  1fe8: s_waitcnt lgkmcnt(0)
  1fec: s_nop 0
  1ff0: s_nop 0
  1ff4: s_nop 0
  1ff8: buffer_load_dword v22, v21, s[12:15], 0 offen
  2000: s_andn2_wrexec_b32 s17, s17
  2004: s_cbranch_execnz -12                                 ; -> L_1fd8
  2008: s_mov_b32 exec_lo, s16
  200c: v_lshrrev_b32_e32 v13, 13, v13
  2010: v_lshrrev_b32_e32 v20, 1, v20
  2014: s_waitcnt vmcnt(0)
  2018: v_lshrrev_b32_e32 v21, 16, v22
  201c: v_and_b32_e32 v22, 0xffff, v22
  2024: s_mov_b32 s16, exec_lo
  2028: v_and_b32_e32 v13, 0xfe, v13
  2030: v_and_b32_e32 v20, 1, v20
  2034: s_mov_b32 s17, exec_lo
  2038: v_add_nc_u32_e32 v19, v19, v13
  203c: v_cmp_eq_u32_e32 vcc_lo, 1, v20
  2040: v_and_b32_e32 v20, 0x7ffffffc, v19
  2048: v_cndmask_b32_e32 v31, v22, v21, vcc_lo
  204c: s_nop 0
L_2050:
  2050: v_readfirstlane_b32 s12, v16
  2054: v_cmpx_eq_u32_e32 s12, v16
  2058: s_load_dwordx4 s[12:15], s[10:11], s12
  2060: s_waitcnt lgkmcnt(0)
  2064: s_nop 0
  2068: s_nop 0
  206c: s_nop 0
  2070: buffer_load_dword v21, v20, s[12:15], 0 offen
  2078: s_andn2_wrexec_b32 s17, s17
  207c: s_cbranch_execnz -12                                 ; -> L_2050
  2080: s_mov_b32 exec_lo, s16
  2084: buffer_load_dword v16, v5, s[28:31], 0 idxen offset:108
  208c: v_lshlrev_b32_e32 v9, 5, v9
  2090: s_mov_b32 s16, exec_lo
  2094: s_mov_b32 s17, exec_lo
  2098: s_waitcnt vmcnt(0)
  209c: buffer_load_dword v20, v16, s[40:43], 0 idxen
  20a4: v_lshrrev_b32_e32 v16, 1, v19
  20a8: v_lshrrev_b32_e32 v19, 16, v21
  20ac: v_and_b32_e32 v21, 0xffff, v21
  20b4: v_and_b32_e32 v16, 1, v16
  20b8: v_cmp_eq_u32_e32 vcc_lo, 1, v16
  20bc: v_cndmask_b32_e32 v16, v21, v19, vcc_lo
  20c0: s_waitcnt vmcnt(0)
  20c4: v_and_b32_e32 v19, 0xffff, v20
  20cc: s_nop 0
L_20d0:
  20d0: v_readfirstlane_b32 s12, v9
  20d4: v_cmpx_eq_u32_e32 s12, v9
  20d8: s_load_dwordx4 s[12:15], s[10:11], s12
  20e0: s_waitcnt lgkmcnt(0)
  20e4: s_nop 0
  20e8: s_nop 0
  20ec: s_nop 0
  20f0: buffer_load_dword v20, off, s[12:15], 0 offset:12
  20f8: s_andn2_wrexec_b32 s17, s17
  20fc: s_cbranch_execnz -12                                 ; -> L_20d0
  2100: s_mov_b32 exec_lo, s16
  2104: s_waitcnt vmcnt(0)
  2108: v_lshrrev_b32_e32 v21, 3, v20
  210c: v_lshrrev_b32_e32 v22, 7, v20
  2110: v_and_b32_e32 v23, 15, v20
  2114: v_and_b32_e32 v30, 60, v21
  2118: v_and_b32_e32 v21, 0x1fffffc, v22
  2120: v_cmp_eq_u32_e32 vcc_lo, 2, v23
  2124: v_mad_u32_u24 v24, v30, v11, v21
  212c: s_and_saveexec_b32 s16, vcc_lo
  2130: s_cbranch_execz 16                                   ; -> L_2174
  2134: s_mov_b32 s17, exec_lo
  2138: s_mov_b32 s18, exec_lo
  213c: s_nop 0
L_2140:
  2140: v_readfirstlane_b32 s12, v9
  2144: v_cmpx_eq_u32_e32 s12, v9
  2148: s_load_dwordx4 s[12:15], s[10:11], s12
  2150: s_waitcnt lgkmcnt(0)
  2154: s_nop 0
  2158: s_nop 0
  215c: s_nop 0
  2160: buffer_load_dwordx2 v[22:23], v24, s[12:15], 0 offen
  2168: s_andn2_wrexec_b32 s18, s18
  216c: s_cbranch_execnz -12                                 ; -> L_2140
  2170: s_mov_b32 exec_lo, s17
L_2174:
  2174: s_andn2_b32 exec_lo, s16, exec_lo
  2178: s_cbranch_execz 35                                   ; -> L_2208
  217c: s_mov_b32 s17, exec_lo
  2180: s_mov_b32 s18, exec_lo
  2184: s_nop 0
L_2188:
  2188: v_readfirstlane_b32 s12, v9
  218c: v_cmpx_eq_u32_e32 s12, v9
  2190: s_load_dwordx4 s[12:15], s[10:11], s12
  2198: s_waitcnt lgkmcnt(0)
  219c: s_nop 0
  21a0: s_nop 0
  21a4: s_nop 0
  21a8: buffer_load_dword v23, off, s[12:15], 0 offset:124
  21b0: s_andn2_wrexec_b32 s18, s18
  21b4: s_cbranch_execnz -12                                 ; -> L_2188
  21b8: s_mov_b32 exec_lo, s17
  21bc: s_mov_b32 s17, exec_lo
  21c0: s_mov_b32 s18, exec_lo
  21c4: s_nop 0
L_21c8:
  21c8: v_readfirstlane_b32 s12, v9
  21cc: v_cmpx_eq_u32_e32 s12, v9
  21d0: s_load_dwordx4 s[12:15], s[10:11], s12
  21d8: s_waitcnt lgkmcnt(0)
  21dc: s_nop 0
  21e0: s_nop 0
  21e4: s_nop 0
  21e8: tbuffer_load_format_xy v[25:26], v24, s[12:15], 0 format:[BUF_FMT_16_16_SNORM] offen
  21f0: s_andn2_wrexec_b32 s18, s18
  21f4: s_cbranch_execnz -12                                 ; -> L_21c8
  21f8: s_mov_b32 exec_lo, s17
  21fc: s_waitcnt vmcnt(0)
  2200: v_mul_legacy_f32_e32 v22, v25, v23
  2204: v_mul_legacy_f32_e32 v23, v26, v23
L_2208:
  2208: s_mov_b32 exec_lo, s16
  220c: v_mad_u32_u24 v24, v30, v31, v21
  2214: s_and_saveexec_b32 s16, vcc_lo
  2218: s_cbranch_execz 16                                   ; -> L_225c
  221c: s_mov_b32 s17, exec_lo
  2220: s_mov_b32 s18, exec_lo
  2224: s_nop 0
L_2228:
  2228: v_readfirstlane_b32 s12, v9
  222c: v_cmpx_eq_u32_e32 s12, v9
  2230: s_load_dwordx4 s[12:15], s[10:11], s12
  2238: s_waitcnt lgkmcnt(0)
  223c: s_nop 0
  2240: s_nop 0
  2244: s_nop 0
  2248: buffer_load_dwordx2 v[35:36], v24, s[12:15], 0 offen
  2250: s_andn2_wrexec_b32 s18, s18
  2254: s_cbranch_execnz -12                                 ; -> L_2228
  2258: s_mov_b32 exec_lo, s17
L_225c:
  225c: s_andn2_b32 exec_lo, s16, exec_lo
  2260: s_cbranch_execz 35                                   ; -> L_22f0
  2264: s_mov_b32 s17, exec_lo
  2268: s_mov_b32 s18, exec_lo
  226c: s_nop 0
L_2270:
  2270: v_readfirstlane_b32 s12, v9
  2274: v_cmpx_eq_u32_e32 s12, v9
  2278: s_load_dwordx4 s[12:15], s[10:11], s12
  2280: s_waitcnt lgkmcnt(0)
  2284: s_nop 0
  2288: s_nop 0
  228c: s_nop 0
  2290: buffer_load_dword v25, off, s[12:15], 0 offset:124
  2298: s_andn2_wrexec_b32 s18, s18
  229c: s_cbranch_execnz -12                                 ; -> L_2270
  22a0: s_mov_b32 exec_lo, s17
  22a4: s_mov_b32 s17, exec_lo
  22a8: s_mov_b32 s18, exec_lo
  22ac: s_nop 0
L_22b0:
  22b0: v_readfirstlane_b32 s12, v9
  22b4: v_cmpx_eq_u32_e32 s12, v9
  22b8: s_load_dwordx4 s[12:15], s[10:11], s12
  22c0: s_waitcnt lgkmcnt(0)
  22c4: s_nop 0
  22c8: s_nop 0
  22cc: s_nop 0
  22d0: tbuffer_load_format_xy v[26:27], v24, s[12:15], 0 format:[BUF_FMT_16_16_SNORM] offen
  22d8: s_andn2_wrexec_b32 s18, s18
  22dc: s_cbranch_execnz -12                                 ; -> L_22b0
  22e0: s_mov_b32 exec_lo, s17
  22e4: s_waitcnt vmcnt(0)
  22e8: v_mul_legacy_f32_e32 v35, v26, v25
  22ec: v_mul_legacy_f32_e32 v36, v27, v25
L_22f0:
  22f0: s_mov_b32 exec_lo, s16
  22f4: s_waitcnt vmcnt(0)
  22f8: v_add_f32_e32 v22, v35, v22
  22fc: v_add_f32_e32 v23, v36, v23
  2300: v_mad_u32_u24 v20, v30, v16, v21
  2308: s_and_saveexec_b32 s16, vcc_lo
  230c: s_cbranch_execz 15                                   ; -> L_234c
  2310: s_mov_b32 s17, exec_lo
  2314: s_mov_b32 s18, exec_lo
L_2318:
  2318: v_readfirstlane_b32 s12, v9
  231c: v_cmpx_eq_u32_e32 s12, v9
  2320: s_load_dwordx4 s[12:15], s[10:11], s12
  2328: s_waitcnt lgkmcnt(0)
  232c: s_nop 0
  2330: s_nop 0
  2334: s_nop 0
  2338: buffer_load_dwordx2 v[24:25], v20, s[12:15], 0 offen
  2340: s_andn2_wrexec_b32 s18, s18
  2344: s_cbranch_execnz -12                                 ; -> L_2318
  2348: s_mov_b32 exec_lo, s17
L_234c:
  234c: s_andn2_b32 exec_lo, s16, exec_lo
  2350: s_cbranch_execz 35                                   ; -> L_23e0
  2354: s_mov_b32 s17, exec_lo
  2358: s_mov_b32 s18, exec_lo
  235c: s_nop 0
L_2360:
  2360: v_readfirstlane_b32 s12, v9
  2364: v_cmpx_eq_u32_e32 s12, v9
  2368: s_load_dwordx4 s[12:15], s[10:11], s12
  2370: s_waitcnt lgkmcnt(0)
  2374: s_nop 0
  2378: s_nop 0
  237c: s_nop 0
  2380: buffer_load_dword v21, off, s[12:15], 0 offset:124
  2388: s_andn2_wrexec_b32 s18, s18
  238c: s_cbranch_execnz -12                                 ; -> L_2360
  2390: s_mov_b32 exec_lo, s17
  2394: s_mov_b32 s17, exec_lo
  2398: s_mov_b32 s18, exec_lo
  239c: s_nop 0
L_23a0:
  23a0: v_readfirstlane_b32 s12, v9
  23a4: v_cmpx_eq_u32_e32 s12, v9
  23a8: s_load_dwordx4 s[12:15], s[10:11], s12
  23b0: s_waitcnt lgkmcnt(0)
  23b4: s_nop 0
  23b8: s_nop 0
  23bc: s_nop 0
  23c0: tbuffer_load_format_xy v[26:27], v20, s[12:15], 0 format:[BUF_FMT_16_16_SNORM] offen
  23c8: s_andn2_wrexec_b32 s18, s18
  23cc: s_cbranch_execnz -12                                 ; -> L_23a0
  23d0: s_mov_b32 exec_lo, s17
  23d4: s_waitcnt vmcnt(0)
  23d8: v_mul_legacy_f32_e32 v24, v26, v21
  23dc: v_mul_legacy_f32_e32 v25, v27, v21
L_23e0:
  23e0: s_mov_b32 exec_lo, s16
  23e4: s_waitcnt vmcnt(0)
  23e8: v_add_f32_e32 v20, v22, v24
  23ec: v_add_f32_e32 v21, v23, v25
  23f0: s_load_dwordx4 s[32:35], s[4:5], 0x880
  23f8: s_load_dwordx4 s[36:39], s[8:9], 0x400
  2400: s_mov_b32 s4, exec_lo
  2404: v_mul_legacy_f32_e32 v23, 0x3eaaaaab, v20            ; 0x3eaaaaab=0.3333333f
  240c: buffer_load_dword v20, v5, s[28:31], 0 idxen offset:52
  2414: v_mul_legacy_f32_e32 v24, 0x3eaaaaab, v21            ; 0x3eaaaaab=0.3333333f
  241c: s_mov_b32 s5, exec_lo
  2420: s_waitcnt vmcnt(0)
  2424: v_lshlrev_b32_e32 v25, 5, v20
L_2428:
  2428: v_readfirstlane_b32 s8, v25
  242c: v_cmpx_eq_u32_e32 s8, v25
  2430: s_load_dwordx8 s[12:19], s[10:11], s8
  2438: s_waitcnt vmcnt(0), lgkmcnt(0)
  243c: s_nop 0
  2440: s_nop 0
  2444: s_nop 0
  2448: image_sample_lz v[20:22], v[23:24], s[12:19], s[36:39] dmask:0x7 dim:SQ_RSRC_IMG_2D
  2450: s_andn2_wrexec_b32 s5, s5
  2454: s_cbranch_execnz -12                                 ; -> L_2428
  2458: s_mov_b32 exec_lo, s4
  245c: buffer_load_dword v19, v19, s[32:35], 0 idxen
  2464: s_mov_b32 s4, exec_lo
  2468: s_waitcnt vmcnt(0)
  246c: v_cmpx_gt_f32_e32 0, v19
  2470: s_cbranch_execz 7                                    ; -> L_2490
  2474: s_nop 0
  2478: s_nop 0
  247c: s_nop 0
  2480: buffer_load_dword v19, v5, s[28:31], 0 idxen offset:112
  2488: s_waitcnt vmcnt(0)
  248c: v_cvt_f32_f16_e32 v19, v19
L_2490:
  2490: s_mov_b32 exec_lo, s4
  2494: s_mov_b32 s4, exec_lo
  2498: s_mov_b32 s5, exec_lo
  249c: s_nop 0
L_24a0:
  24a0: v_readfirstlane_b32 s8, v9
  24a4: v_cmpx_eq_u32_e32 s8, v9
  24a8: s_load_dwordx4 s[12:15], s[10:11], s8
  24b0: s_waitcnt lgkmcnt(0)
  24b4: s_nop 0
  24b8: s_nop 0
  24bc: s_nop 0
  24c0: buffer_load_dword v23, off, s[12:15], 0 offset:4
  24c8: s_andn2_wrexec_b32 s5, s5
  24cc: s_cbranch_execnz -12                                 ; -> L_24a0
  24d0: s_mov_b32 exec_lo, s4
  24d4: s_waitcnt vmcnt(0)
  24d8: v_lshrrev_b32_e32 v24, 3, v23
  24dc: v_lshrrev_b32_e32 v23, 7, v23
  24e0: s_mov_b32 s4, exec_lo
  24e4: s_mov_b32 s5, exec_lo
  24e8: v_and_b32_e32 v26, 60, v24
  24ec: v_and_b32_e32 v25, 0x1fffffc, v23
  24f4: v_mad_u32_u24 v11, v26, v11, v25
  24fc: s_nop 0
L_2500:
  2500: v_readfirstlane_b32 s8, v9
  2504: v_cmpx_eq_u32_e32 s8, v9
  2508: s_load_dwordx4 s[12:15], s[10:11], s8
  2510: s_waitcnt lgkmcnt(0)
  2514: s_nop 0
  2518: s_nop 0
  251c: s_nop 0
  2520: buffer_load_dword v23, v11, s[12:15], 0 offen
  2528: s_andn2_wrexec_b32 s5, s5
  252c: s_cbranch_execnz -12                                 ; -> L_2500
  2530: s_mov_b32 exec_lo, s4
  2534: s_waitcnt vmcnt(0)
  2538: v_cvt_f32_ubyte2_e32 v23, v23
  253c: v_mad_u32_u24 v11, v26, v31, v25
  2544: s_mov_b32 s4, exec_lo
  2548: s_mov_b32 s5, exec_lo
  254c: s_nop 0
L_2550:
  2550: v_readfirstlane_b32 s8, v9
  2554: v_cmpx_eq_u32_e32 s8, v9
  2558: s_load_dwordx4 s[12:15], s[10:11], s8
  2560: s_waitcnt lgkmcnt(0)
  2564: s_nop 0
  2568: s_nop 0
  256c: s_nop 0
  2570: buffer_load_dword v13, v11, s[12:15], 0 offen
  2578: s_andn2_wrexec_b32 s5, s5
  257c: s_cbranch_execnz -12                                 ; -> L_2550
  2580: s_mov_b32 exec_lo, s4
  2584: s_waitcnt vmcnt(0)
  2588: v_cvt_f32_ubyte2_e32 v11, v13
  258c: v_mad_u32_u24 v13, v26, v16, v25
  2594: s_mov_b32 s4, exec_lo
  2598: s_mov_b32 s5, exec_lo
  259c: s_nop 0
L_25a0:
  25a0: v_readfirstlane_b32 s8, v9
  25a4: v_cmpx_eq_u32_e32 s8, v9
  25a8: s_load_dwordx4 s[12:15], s[10:11], s8
  25b0: s_waitcnt lgkmcnt(0)
  25b4: s_nop 0
  25b8: s_nop 0
  25bc: s_nop 0
  25c0: buffer_load_dword v16, v13, s[12:15], 0 offen
  25c8: s_andn2_wrexec_b32 s5, s5
  25cc: s_cbranch_execnz -12                                 ; -> L_25a0
  25d0: s_mov_b32 exec_lo, s4
  25d4: buffer_load_dword v5, v5, s[28:31], 0 idxen offset:60
  25dc: s_waitcnt vmcnt(1)
  25e0: v_cvt_f32_ubyte2_e32 v9, v16
  25e4: s_mov_b32 s4, exec_lo
  25e8: s_mov_b32 s5, exec_lo
  25ec: s_waitcnt vmcnt(0)
  25f0: v_lshlrev_b32_e32 v5, 5, v5
  25f4: s_nop 0
L_25f8:
  25f8: v_readfirstlane_b32 s8, v5
  25fc: v_cmpx_eq_u32_e32 s8, v5
  2600: s_load_dwordx8 s[12:19], s[10:11], s8
  2608: s_waitcnt lgkmcnt(0)
  260c: v_alignbit_b32 v13, s14, s13, 30
  2614: s_andn2_wrexec_b32 s5, s5
  2618: s_cbranch_execnz -9                                  ; -> L_25f8
  261c: s_mov_b32 exec_lo, s4
  2620: s_mov_b32 s4, 1
  2624: s_mov_b32 s5, exec_lo
  2628: v_add_nc_u32_sdwa v13, s4, v13 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  2630: s_mov_b32 s4, exec_lo
  2634: s_nop 0
L_2638:
  2638: v_readfirstlane_b32 s8, v5
  263c: v_cmpx_eq_u32_e32 s8, v5
  2640: s_load_dwordx8 s[12:19], s[10:11], s8
  2648: s_waitcnt lgkmcnt(0)
  264c: s_bfe_u32 s8, s15, 0x4000c
  2654: s_andn2_wrexec_b32 s5, s5
  2658: s_cbranch_execnz -9                                  ; -> L_2638
  265c: s_mov_b32 exec_lo, s4
  2660: v_bfe_u32 v16, v13, s8, 3
  2668: v_lshrrev_b32_e32 v13, s8, v13
  266c: v_cvt_u32_f32_e32 v19, v19
  2670: s_mov_b32 s4, exec_lo
  2674: s_mov_b32 s5, exec_lo
  2678: v_sub_nc_u32_e32 v24, 8, v16
  267c: v_lshrrev_b32_e64 v16, v16, 0x100
  2688: v_lshrrev_b32_e32 v13, v24, v13
  268c: v_add_nc_u32_e32 v24, -1, v13
  2690: v_cmp_ge_u32_e32 vcc_lo, v19, v13
  2694: v_cndmask_b32_e32 v13, v19, v24, vcc_lo
  2698: v_add_f32_e32 v19, 0.5, v23
  269c: v_mul_lo_u32 v13, v13, v16
  26a4: v_cvt_u32_f32_e32 v16, v19
  26a8: v_add_nc_u32_e32 v16, v13, v16
  26ac: s_nop 0
L_26b0:
  26b0: v_readfirstlane_b32 s8, v5
  26b4: v_cmpx_eq_u32_e32 s8, v5
  26b8: s_load_dwordx8 s[12:19], s[10:11], s8
  26c0: s_waitcnt lgkmcnt(0)
  26c4: s_nop 0
  26c8: s_nop 0
  26cc: s_nop 0
  26d0: image_load v[23:25], v16, s[12:19] dmask:0x7 dim:SQ_RSRC_IMG_1D unorm
  26d8: s_andn2_wrexec_b32 s5, s5
  26dc: s_cbranch_execnz -12                                 ; -> L_26b0
  26e0: s_mov_b32 exec_lo, s4
  26e4: v_add_f32_e32 v11, 0.5, v11
  26e8: s_mov_b32 s4, exec_lo
  26ec: s_mov_b32 s5, exec_lo
  26f0: v_cvt_u32_f32_e32 v11, v11
  26f4: v_add_nc_u32_e32 v11, v13, v11
L_26f8:
  26f8: v_readfirstlane_b32 s8, v5
  26fc: v_cmpx_eq_u32_e32 s8, v5
  2700: s_load_dwordx8 s[12:19], s[10:11], s8
  2708: s_waitcnt lgkmcnt(0)
  270c: s_nop 0
  2710: s_nop 0
  2714: s_nop 0
  2718: image_load v[26:28], v11, s[12:19] dmask:0x7 dim:SQ_RSRC_IMG_1D unorm
  2720: s_andn2_wrexec_b32 s5, s5
  2724: s_cbranch_execnz -12                                 ; -> L_26f8
  2728: s_mov_b32 exec_lo, s4
  272c: v_add_f32_e32 v9, 0.5, v9
  2730: s_waitcnt vmcnt(0)
  2734: v_add_f32_e32 v16, v26, v23
  2738: v_add_f32_e32 v11, v28, v25
  273c: s_mov_b32 s4, exec_lo
  2740: s_mov_b32 s5, exec_lo
  2744: v_cvt_u32_f32_e32 v19, v9
  2748: v_add_f32_e32 v9, v27, v24
  274c: v_add_nc_u32_e32 v13, v13, v19
L_2750:
  2750: v_readfirstlane_b32 s8, v5
  2754: v_cmpx_eq_u32_e32 s8, v5
  2758: s_load_dwordx8 s[12:19], s[10:11], s8
  2760: s_waitcnt lgkmcnt(0)
  2764: s_nop 0
  2768: s_nop 0
  276c: s_nop 0
  2770: image_load v[23:25], v13, s[12:19] dmask:0x7 dim:SQ_RSRC_IMG_1D unorm
  2778: s_andn2_wrexec_b32 s5, s5
  277c: s_cbranch_execnz -12                                 ; -> L_2750
  2780: s_mov_b32 exec_lo, s4
  2784: v_mul_legacy_f32_e32 v19, 0x3eaaaaab, v14            ; 0x3eaaaaab=0.3333333f
  278c: v_mul_legacy_f32_e32 v13, 0x3eaaaaab, v15            ; 0x3eaaaaab=0.3333333f
  2794: v_mul_legacy_f32_e32 v15, 0x3eaaaaab, v17            ; 0x3eaaaaab=0.3333333f
  279c: s_waitcnt vmcnt(0)
  27a0: v_add_f32_e32 v5, v16, v23
  27a4: v_add_f32_e32 v9, v9, v24
  27a8: v_add_f32_e32 v11, v11, v25
  27ac: v_mul_legacy_f32_e32 v14, v19, v22
  27b0: v_mul_legacy_f32_e32 v16, v15, v21
  27b4: v_mul_legacy_f32_e32 v23, v13, v20
  27b8: v_mul_legacy_f32_e32 v14, v14, v11
  27bc: v_mul_legacy_f32_e32 v17, v16, v9
  27c0: v_mul_legacy_f32_e32 v15, v23, v5
L_27c4:
  27c4: s_mov_b32 exec_lo, s3
  27c8: v_mov_b32_e32 v16, s2
  27cc: v_mov_b32_e32 v27, v18
L_27d0:
  27d0: s_mov_b32 exec_lo, s1
  27d4: v_cmp_ne_u32_e64 s1, 0, v12
  27dc: s_andn2_b32 vcc_lo, exec_lo, s50
  27e0: v_cndmask_b32_e64 v18, -v3, v3, s1
  27e8: s_cbranch_vccz 8                                     ; -> L_280c
  27ec: s_cmp_lg_u32 s7, 1
  27f0: s_cbranch_scc1 41                                    ; -> L_2898
  27f4: buffer_load_format_xy v[11:12], v0, s[24:27], 0 idxen
  27fc: s_waitcnt vmcnt(0)
  2800: v_lshl_add_u32 v0, v12, 6, v1
  2808: s_branch 73                                          ; -> L_2930
L_280c:
  280c: buffer_load_format_xy v[11:12], v0, s[24:27], 0 idxen
  2814: s_buffer_load_dword s2, s[20:23], 0x588
  281c: s_waitcnt lgkmcnt(0)
  2820: v_cvt_f32_u32_e32 v0, s2
  2824: s_sub_i32 s4, 0, s2
  2828: v_rcp_iflag_f32_e32 v0, v0
  282c: v_mul_legacy_f32_e32 v0, 0x4f7ffffe, v0
  2834: v_cvt_u32_f32_e32 v0, v0
  2838: v_readfirstlane_b32 s3, v0
  283c: s_mul_i32 s4, s4, s3
  2840: s_mul_hi_u32 s4, s3, s4
  2844: s_add_i32 s3, s3, s4
  2848: v_mul_hi_u32 v0, v1, s3
  2850: v_mul_lo_u32 v0, v0, s2
  2858: v_sub_nc_u32_e32 v0, v1, v0
  285c: v_subrev_nc_u32_e32 v3, s2, v0
  2860: v_cmp_le_u32_e32 vcc_lo, s2, v0
  2864: v_cndmask_b32_e32 v0, v0, v3, vcc_lo
  2868: v_subrev_nc_u32_e32 v3, s2, v0
  286c: v_cmp_le_u32_e32 vcc_lo, s2, v0
  2870: v_cndmask_b32_e32 v0, v0, v3, vcc_lo
  2874: v_sub_nc_u32_e32 v1, v1, v0
  2878: s_waitcnt vmcnt(0)
  287c: v_mul_lo_u32 v3, s2, v12
  2884: v_mul_lo_u32 v3, v3, s2
  288c: v_add3_u32 v0, v3, v0, v1
  2894: s_branch 38                                          ; -> L_2930
L_2898:
  2898: s_cmp_lg_u32 s7, 2
  289c: s_cbranch_scc1 24                                    ; -> L_2900
  28a0: s_buffer_load_dwordx2 s[2:3], s[20:23], 0x3f0
  28a8: v_and_b32_e32 v22, 0x3ff, v0
  28b0: s_load_dwordx8 s[8:15], s[48:49], 0x2a0
  28b8: v_lshrrev_b32_e32 v23, 10, v0
  28bc: v_and_b32_e32 v24, 0x3ff, v1
  28c4: v_mov_b32_e32 v19, 0
  28c8: v_mov_b32_e32 v20, 0
  28cc: v_mov_b32_e32 v21, 0
  28d0: s_waitcnt lgkmcnt(0)
  28d4: v_mul_lo_u32 v5, s3, v22
  28dc: v_mul_lo_u32 v3, s3, v23
  28e4: image_store v[18:21], v[22:24], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  28ec: v_mul_lo_u32 v5, v5, s2
  28f4: v_add3_u32 v0, v3, v24, v5
  28fc: s_branch 10                                          ; -> L_2928
L_2900:
  2900: s_load_dwordx4 s[8:11], s[48:49], 0x240
  2908: v_lshl_add_u32 v0, v0, 6, v1
  2910: v_mov_b32_e32 v19, v18
  2914: v_mov_b32_e32 v20, v18
  2918: v_mov_b32_e32 v21, v18
  291c: s_waitcnt lgkmcnt(0)
  2920: buffer_store_format_xyzw v[18:21], v0, s[8:11], 0 idxen
L_2928:
  2928: v_mov_b32_e32 v12, 0
  292c: s_nop 0
L_2930:
  2930: v_and_b32_e32 v1, 0x1ffe, v27
  2938: v_cmp_ne_u32_e32 vcc_lo, 0, v27
  293c: s_cmp_lt_u32 s7, 2
  2940: v_cmp_ne_u32_e64 s3, 0x1ffd, v27
  294c: s_cselect_b32 s4, exec_lo, 0
  2950: v_cmp_ne_u32_e64 s2, 0x1ffe, v1
  295c: s_and_b32 s4, s4, vcc_lo
  2960: s_and_b32 s2, s2, s4
  2964: s_and_b32 s2, s3, s2
  2968: s_and_saveexec_b32 s2, s2
  296c: s_cbranch_execz 23                                   ; -> L_29cc
  2970: v_and_or_b32 v1, v8, 2.0, v2
  2978: s_mov_b32 s3, exec_lo
  297c: v_cmpx_eq_u32_e32 0, v1
  2980: s_cbranch_execz 10                                   ; -> L_29ac
  2984: s_load_dwordx4 s[4:7], s[48:49], 0x260
  298c: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  2994: v_cvt_f16_f32_sdwa v1, v18 dst_sel:WORD_1 dst_unused:UNUSED_PAD src0_sel:DWORD
  299c: v_or_b32_e32 v1, v1, v27
  29a0: s_waitcnt lgkmcnt(0)
  29a4: buffer_atomic_umin v1, v12, s[4:7], 0 idxen
L_29ac:
  29ac: s_mov_b32 exec_lo, s3
  29b0: v_nop
  29b4: s_load_dwordx4 s[4:7], s[48:49], 0x220
  29bc: v_mov_b32_e32 v1, 1
  29c0: s_waitcnt lgkmcnt(0)
  29c4: buffer_atomic_add v1, v12, s[4:7], 0 idxen
L_29cc:
  29cc: s_mov_b32 exec_lo, s2
  29d0: v_add_f32_e64 v1, |v7|, |v6|
  29d8: v_max_f32_e32 v8, 0x3d042108, v14                    ; 0x3d042108=0.03225806f
  29e0: v_max_f32_e32 v9, 0x3d042108, v15                    ; 0x3d042108=0.03225806f
  29e8: s_mov_b32 s2, 0x41780000                             ; 0x41780000=15.5f
  29f0: s_load_dwordx4 s[4:7], s[48:49], 0x280
  29f8: v_add_f32_e64 v1, v1, |v10|
  2a00: v_mul_legacy_f32_e32 v8, 0x41f80000, v8              ; 0x41f80000=31f
  2a08: v_lshlrev_b32_e32 v4, 2, v4
  2a0c: v_rcp_f32_e32 v1, v1
  2a10: v_mul_legacy_f32_e32 v2, v7, v1
  2a14: v_mul_legacy_f32_e64 v3, v10, -v1 clamp
  2a1c: v_mul_legacy_f32_e32 v5, v6, v1
  2a20: v_cmp_le_f32_e32 vcc_lo, 0, v2
  2a24: v_cndmask_b32_e64 v2, -v3, v3, vcc_lo
  2a2c: v_cmp_le_f32_e32 vcc_lo, 0, v5
  2a30: v_max_f32_e32 v5, 0x3d042108, v17                    ; 0x3d042108=0.03225806f
  2a38: v_fmac_f32_e32 v2, v7, v1
  2a3c: v_cndmask_b32_e64 v3, -v3, v3, vcc_lo
  2a44: v_mul_legacy_f32_e32 v7, 0x41f80000, v9              ; 0x41f80000=31f
  2a4c: v_mul_legacy_f32_e32 v5, 0x41f80000, v5              ; 0x41f80000=31f
  2a54: v_cmp_ne_u32_e32 vcc_lo, 0, v16
  2a58: v_fmac_f32_e32 v3, v6, v1
  2a5c: v_fma_f32 v1, 0x41780000, v2, s2                     ; 0x41780000=15.5f
  2a68: v_cvt_u32_f32_e32 v6, v8
  2a6c: v_cvt_u32_f32_e32 v5, v5
  2a70: v_cndmask_b32_e64 v2, 0, 1, s1
  2a78: v_cvt_u32_f32_e32 v7, v7
  2a7c: v_fma_f32 v3, 0x41780000, v3, s2                     ; 0x41780000=15.5f
  2a88: v_cvt_u32_f32_e32 v1, v1
  2a8c: v_lshlrev_b32_e32 v6, 10, v6
  2a90: v_lshlrev_b32_e32 v5, 5, v5
  2a94: v_lshl_or_b32 v11, v2, 15, v7
  2a9c: v_cvt_u32_f32_e32 v2, v3
  2aa0: v_lshlrev_b32_e32 v7, 6, v1
  2aa4: v_cndmask_b32_e64 v3, 0, 0x80, vcc_lo
  2ab0: v_lshrrev_b32_e32 v8, 6, v27
  2ab4: v_or3_b32 v1, v11, v5, v6
  2abc: v_lshlrev_b32_e32 v6, 1, v0
  2ac0: v_lshl_or_b32 v2, v2, 11, v7
  2ac8: v_cndmask_b32_e64 v5, 0, 64, s0
  2ad0: v_and_or_b32 v10, v7, 0xc0, v4
  2adc: v_lshl_add_u32 v0, v0, 2, v6
  2ae4: v_lshl_or_b32 v11, v1, 16, v2
  2aec: v_or_b32_e32 v1, v3, v8
  2af0: v_and_or_b32 v5, v27, 63, v5
  2af8: v_bfe_u32 v9, v2, 8, 8
  2b00: v_mov_b32_e32 v13, v10
  2b04: v_bfe_u32 v14, v11, 16, 8
  2b0c: v_lshrrev_b32_e32 v18, 24, v11
  2b10: v_mov_b32_e32 v12, v10
  2b14: v_mov_b32_e32 v11, v10
  2b18: v_mov_b32_e32 v4, v1
  2b1c: v_mov_b32_e32 v3, v1
  2b20: v_mov_b32_e32 v2, v1
  2b24: v_add_nc_u32_e32 v22, 5, v0
  2b28: s_waitcnt lgkmcnt(0)
  2b2c: buffer_store_format_xyzw v[10:13], v0, s[4:7], 0 idxen
  2b34: v_mov_b32_e32 v8, v5
  2b38: v_mov_b32_e32 v7, v5
  2b3c: v_mov_b32_e32 v6, v5
  2b40: v_add_nc_u32_e32 v23, 4, v0
  2b44: v_add_nc_u32_e32 v24, 3, v0
  2b48: v_add_nc_u32_e32 v25, 2, v0
  2b4c: v_or_b32_e32 v26, 1, v0
  2b50: v_mov_b32_e32 v12, v9
  2b54: v_mov_b32_e32 v11, v9
  2b58: v_mov_b32_e32 v10, v9
  2b5c: v_mov_b32_e32 v21, v18
  2b60: v_mov_b32_e32 v20, v18
  2b64: v_mov_b32_e32 v19, v18
  2b68: v_mov_b32_e32 v17, v14
  2b6c: v_mov_b32_e32 v16, v14
  2b70: v_mov_b32_e32 v15, v14
  2b74: buffer_store_format_xyzw v[9:12], v26, s[4:7], 0 idxen
  2b7c: buffer_store_format_xyzw v[14:17], v25, s[4:7], 0 idxen
  2b84: buffer_store_format_xyzw v[18:21], v24, s[4:7], 0 idxen
  2b8c: buffer_store_format_xyzw v[5:8], v23, s[4:7], 0 idxen
  2b94: buffer_store_format_xyzw v[1:4], v22, s[4:7], 0 idxen
L_2b9c:
  2b9c: s_endpgm
