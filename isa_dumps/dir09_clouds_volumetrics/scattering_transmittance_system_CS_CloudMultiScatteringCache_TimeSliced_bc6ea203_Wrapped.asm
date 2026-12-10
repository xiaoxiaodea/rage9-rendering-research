; ============================================================================
; SHADER: scattering_transmittance_system:CS_CloudMultiScatteringCache_TimeSliced_bc6ea203_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x20e0 (8056B, header) | INSNS: 1433 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (23 entries):
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   sampler root=immediate_sampler slot=20 sgpr=s0  tbl_off=0x000 (  0) reg=  7 stride=0 dw=4
;   sampler root=immediate_sampler slot= 4 sgpr=s0  tbl_off=0x000 (  0) reg=  8 stride=0 dw=4
;   sampler root=immediate_sampler slot=16 sgpr=s0  tbl_off=0x000 (  0) reg= 21 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x030 ( 48) reg= 90 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x040 ( 64) reg= 12 stride=2044 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x048 ( 72) reg= 13 stride=2048 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x058 ( 88) reg= 23 stride=12 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0c0 (192) reg=291 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x0d0 (208) reg=288 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x110 (272) reg=263 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x138 (312) reg=284 stride=4 dw=8
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x2c8 (712) reg= 24 stride=4 dw=8
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x318 (792) reg= 10 stride=0 dw=4
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x328 (808) reg= 11 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=265 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=328 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 45 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg= 47 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 46 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 48 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 18 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=21 type=immediate_sampler sgpr=s0..s0 base_reg=19 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=18 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=14 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=17 tbl_off=0x000
;   slot=14 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=15 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=21 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot=19 type=immediate_sampler sgpr=s0..s0 base_reg=20 tbl_off=0x000
;   slot=20 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=46 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=29 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=248 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=90 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=18 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=265 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=328 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=45 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=47 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=46 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=48 tbl_off=0x038
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s76, s5
  0008: s_mov_b32 s5, 0
  000c: v_lshl_add_u32 v5, s9, 2, v2
  0014: s_load_dwordx8 s[12:19], s[4:5], 0x340
  001c: s_load_dwordx4 s[64:67], s[4:5], 0x160
  0024: s_load_dwordx4 s[60:63], s[4:5], 0xca0
  002c: v_lshl_add_u32 v4, s8, 2, v1
  0034: v_lshl_add_u32 v3, s7, 2, v0
  003c: v_and_b32_e32 v8, -2, v5
  0040: v_cvt_f32_u32_e32 v12, v5
  0044: s_movk_i32 s8, 0x180
  0048: v_and_b32_e32 v7, -2, v4
  004c: v_and_b32_e32 v6, -2, v3
  0050: s_mov_b32 s9, 0xc00000
  0058: s_mov_b32 s10, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0060: s_mov_b32 s11, 0
  0064: v_add_f32_e32 v12, 0.5, v12
  0068: s_mov_b32 s77, 0
  006c: s_waitcnt lgkmcnt(0)
  0070: s_buffer_load_dword s0, s[60:63], 0x910
  0078: s_buffer_load_dwordx4 s[24:27], s[60:63], 0x3e0
  0080: s_waitcnt lgkmcnt(0)
  0084: s_buffer_load_dword s27, s[60:63], 0x3f0
  008c: s_lshr_b32 s2, s0, 31
  0090: s_ashr_i32 s1, s0, 31
  0094: s_add_i32 s2, s0, s2
  0098: s_lshr_b32 s1, s1, 30
  009c: s_lshr_b32 s6, s2, 31
  00a0: s_ashr_i32 s3, s2, 1
  00a4: s_add_i32 s1, s0, s1
  00a8: s_add_i32 s6, s3, s6
  00ac: s_and_b32 s2, s2, -2
  00b0: s_and_b32 s6, s6, -2
  00b4: s_ashr_i32 s1, s1, 2
  00b8: s_sub_i32 s3, s3, s6
  00bc: s_sub_i32 s0, s0, s2
  00c0: v_add_nc_u32_e32 v13, s1, v6
  00c4: v_add_nc_u32_e32 v14, s3, v7
  00c8: v_add_nc_u32_e32 v15, s0, v8
  00cc: s_buffer_load_dwordx4 s[0:3], s[60:63], 0x8f4
  00d4: v_sub_f32_e64 v20, s25, s24
  00dc: v_cvt_f32_u32_e32 v6, v13
  00e0: v_cvt_f32_u32_e32 v7, v14
  00e4: v_cvt_f32_u32_e32 v8, v15
  00e8: v_add_f32_e32 v6, 0.5, v6
  00ec: v_add_f32_e32 v7, 0.5, v7
  00f0: v_add_f32_e32 v8, 0.5, v8
  00f4: s_waitcnt lgkmcnt(0)
  00f8: v_cvt_f32_u32_e32 v9, s0
  00fc: v_cvt_f32_u32_e32 v10, s1
  0100: v_cvt_f32_u32_e32 v11, s2
  0104: v_rcp_iflag_f32_e32 v9, v9
  0108: v_rcp_iflag_f32_e32 v10, v10
  010c: v_rcp_iflag_f32_e32 v11, v11
  0110: v_mul_legacy_f32_e32 v17, v6, v9
  0114: v_mul_legacy_f32_e32 v19, v7, v10
  0118: v_mul_legacy_f32_e32 v16, v8, v11
  011c: v_cvt_f32_u32_e32 v6, v3
  0120: v_cvt_f32_u32_e32 v8, v4
  0124: v_rcp_f32_e32 v7, s27
  0128: v_mul_legacy_f32_e32 v11, v12, v11
  012c: image_sample_lz v[21:24], [v17,v19,v16], s[12:19], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_3D
  0138: v_add_f32_e32 v6, 0.5, v6
  013c: v_add_f32_e32 v8, 0.5, v8
  0140: v_mul_legacy_f32_e32 v18, v6, v9
  0144: v_fma_f32 v6, v6, v9, -0.5
  014c: v_mul_legacy_f32_e32 v25, v8, v10
  0150: v_fma_f32 v8, v8, v10, -0.5
  0158: v_mul_legacy_f32_e32 v6, v6, v7
  015c: v_mul_legacy_f32_e32 v7, v8, v7
  0160: v_fma_f32 v8, v20, v11, s24
  0168: image_sample_lz v[9:12], [v18,v25,v11], s[12:19], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_3D
  0174: s_waitcnt vmcnt(1)
  0178: v_cmp_lt_f32_e32 vcc, 0, v21
  017c: v_cmp_lt_f32_e64 s[0:1], 0, v22
  0184: v_cmp_lt_f32_e64 s[6:7], 0, v24
  018c: v_mov_b32_e32 v24, 0
  0190: v_cmp_lt_f32_e64 s[2:3], 0, v23
  0198: s_or_b64 s[0:1], vcc, s[0:1]
  019c: v_mov_b32_e32 v22, v24
  01a0: v_mov_b32_e32 v23, v24
  01a4: s_or_b64 s[0:1], s[2:3], s[0:1]
  01a8: s_or_b64 s[0:1], s[6:7], s[0:1]
  01ac: s_and_saveexec_b64 s[78:79], s[0:1]
  01b0: s_cbranch_execz 0x5da                                ; -> L_191c
  01b4: s_buffer_load_dword s0, s[60:63], 0x900
  01bc: v_lshlrev_b32_e32 v21, 2, v0
  01c0: v_lshlrev_b32_e32 v18, 1, v1
  01c4: v_and_b32_e32 v22, 1, v2
  01c8: s_buffer_load_dword s94, s[60:63], 0x918
  01d0: v_add_f32_e32 v25, -0.5, v19
  01d4: v_and_b32_e32 v21, 4, v21
  01d8: v_and_b32_e32 v23, 2, v18
  01dc: v_add_f32_e32 v30, -0.5, v17
  01e0: v_fma_f32 v20, v20, v16, s24
  01e8: v_or3_b32 v18, v23, v21, v22
  01f0: v_cvt_f32_ubyte0_e32 v22, v18
  01f4: v_bfrev_b32_e32 v18, v18
  01f8: s_waitcnt lgkmcnt(0)
  01fc: v_cvt_f32_u32_e32 v21, s0
  0200: s_load_dwordx4 s[0:3], s[4:5], 0x100
  0208: v_add_f32_e32 v22, 0.5, v22
  020c: v_cvt_f32_u32_e32 v23, v18
  0210: s_load_dwordx4 s[68:71], s[4:5], 0x120
  0218: v_rcp_iflag_f32_e32 v21, v21
  021c: v_add_f32_e64 v31, s25, s94
  0224: v_mul_legacy_f32_e32 v24, 0x2f800000, v23            ; 0x2f800000=f16(0,0.11719)
  022c: v_fma_f32 v18, -v22, v21, 1.0
  0234: v_fmac_f32_e64 v18, -v22, v21
  023c: v_trunc_f32_e32 v21, v24
  0240: s_waitcnt lgkmcnt(0)
  0244: s_buffer_load_dwordx2 s[80:81], s[0:3], 0x258
  024c: v_fma_f32 v22, -v18, v18, 1.0
  0254: v_fma_f32 v21, 0x2f800000, v23, -v21                 ; 0x2f800000=f16(0,0.11719)
  0260: v_rcp_f32_e32 v23, s27
  0264: v_max_f32_e32 v22, 0, v22
  0268: v_sin_f32_e32 v24, v21
  026c: v_sqrt_f32_e32 v22, v22
  0270: v_cos_f32_e32 v19, v21
  0274: s_waitcnt lgkmcnt(0)
  0278: v_fma_f32 v26, v25, v23, -s81
  0280: v_mul_legacy_f32_e32 v17, v24, v22
  0284: v_fma_f32 v24, v30, v23, -s80
  028c: v_mul_legacy_f32_e32 v29, v26, v26
  0290: v_mul_legacy_f32_e32 v19, v19, v22
  0294: v_mul_legacy_f32_e32 v21, v17, v17
  0298: v_add_f32_e32 v22, s94, v20
  029c: v_fmac_f32_e32 v29, v24, v24
  02a0: v_mul_legacy_f32_e32 v27, v26, v17
  02a4: v_fmac_f32_e32 v21, v19, v19
  02a8: v_fmac_f32_e32 v29, v22, v22
  02ac: v_fmac_f32_e32 v27, v24, v19
  02b0: v_mov_b32_e32 v24, -1.0
  02b4: v_fma_f32 v28, v18, v18, v21
  02bc: v_fmac_f32_e64 v29, -v31, v31
  02c4: v_fmac_f32_e64 v27, v22, v18 mul:2
  02cc: v_mul_legacy_f32_e32 v26, 4.0, v28
  02d0: v_cmp_eq_f32_e32 vcc, 0, v28
  02d4: v_mul_legacy_f32_e32 v22, v26, v29
  02d8: v_fma_f32 v29, v27, v27, -v22
  02e0: v_mul_legacy_f32_e32 v22, v25, v23
  02e4: v_mul_legacy_f32_e32 v23, v30, v23
  02e8: v_mov_b32_e32 v25, v24
  02ec: s_mov_b32 null, 0
  02f0: v_cmp_gt_f32_e64 s[0:1], 0, v29
  02f8: s_or_b64 s[0:1], vcc, s[0:1]
  02fc: s_xor_b64 s[0:1], s[0:1], -1
  0300: s_and_saveexec_b64 s[0:1], s[0:1]
  0304: v_sqrt_f32_e32 v24, v29
  0308: v_add_f32_e32 v25, v28, v28
  030c: v_rcp_f32_e32 v29, v25
  0310: v_sub_f32_e64 v25, -v27, v24
  0318: v_sub_f32_e32 v24, v24, v27
  031c: v_mul_legacy_f32_e32 v25, v25, v29
  0320: v_mul_legacy_f32_e32 v24, v24, v29
  0324: s_mov_b64 exec, s[0:1]
  0328: s_load_dwordx4 s[0:3], s[4:5], 0xc60
  0330: v_mov_b32_e32 v27, 0xc47a0000                        ; 0xc47a0000=-1000f
  0338: v_mov_b32_e32 v29, v27
  033c: s_waitcnt lgkmcnt(0)
  0340: s_buffer_load_dwordx4 s[0:3], s[0:3], 32
  0348: s_waitcnt lgkmcnt(0)
  034c: v_fma_f32 v31, 0x3a83126f, v22, -s2                  ; 0x3a83126f=0.001f
  0358: v_fma_f32 v33, 0x3a83126f, v20, -s3                  ; 0x3a83126f=0.001f
  0364: v_fma_f32 v32, 0x3a83126f, v23, -s1                  ; 0x3a83126f=0.001f
  0370: v_mul_legacy_f32_e32 v30, v31, v17
  0374: v_mul_legacy_f32_e32 v31, v31, v31
  0378: v_add_f32_e32 v33, s0, v33
  037c: v_fmac_f32_e32 v30, v32, v19
  0380: v_fmac_f32_e32 v31, v32, v32
  0384: v_fmac_f32_e64 v30, v33, v18 mul:2
  038c: v_fmac_f32_e32 v31, v33, v33
  0390: v_fmac_f32_e64 v31, -s0, s0
  0398: v_mul_legacy_f32_e32 v26, v26, v31
  039c: v_fma_f32 v26, v30, v30, -v26
  03a4: s_mov_b32 null, 0
  03a8: v_cmp_gt_f32_e64 s[0:1], 0, v26
  03b0: s_or_b64 s[0:1], vcc, s[0:1]
  03b4: s_xor_b64 s[0:1], s[0:1], -1
  03b8: s_and_saveexec_b64 s[0:1], s[0:1]
  03bc: v_add_f32_e32 v27, v28, v28
  03c0: v_sqrt_f32_e32 v26, v26
  03c4: v_rcp_f32_e32 v27, v27
  03c8: v_sub_f32_e64 v29, -v30, v26
  03d0: v_sub_f32_e32 v26, v26, v30
  03d4: v_mul_legacy_f32_e32 v29, v29, v27
  03d8: v_mul_legacy_f32_e32 v26, v26, v27
  03dc: v_mul_f32_e32 v29, 0x447a0000, v29                   ; 0x447a0000=1000f
  03e4: v_mul_f32_e32 v27, 0x447a0000, v26                   ; 0x447a0000=1000f
  03ec: s_mov_b64 exec, s[0:1]
  03f0: v_cmp_lt_f32_e32 vcc, 0, v29
  03f4: v_cmp_lt_f32_e64 s[0:1], 0, v27
  03fc: s_and_b64 s[0:1], vcc, s[0:1]
  0400: s_and_saveexec_b64 s[6:7], s[0:1]
  0404: s_cbranch_execz 18                                   ; -> L_0450
  0408: s_load_dwordx4 s[0:3], s[76:77], 32
  0410: s_waitcnt lgkmcnt(0)
  0414: s_buffer_load_dword s0, s[0:3], 56
  041c: s_waitcnt lgkmcnt(0)
  0420: s_mov_b32 null, 0
  0424: v_cmp_le_f32_e64 s[0:1], 0x44fa0000, s0              ; 0x44fa0000=2000f
  0430: s_and_b64 vcc, exec, s[0:1]
  0434: s_cbranch_vccnz 5                                    ; -> L_044c
  0438: v_min3_f32 v26, v29, v27, 0x44fa0000                 ; 0x44fa0000=2000f
  0444: v_mov_b32_e32 v27, 0
  0448: s_branch 1                                           ; -> L_0450
L_044c:
  044c: v_mov_b32_e32 v27, 1
L_0450:
  0450: s_andn2_b64 exec, s[6:7], exec
  0454: v_mov_b32_e32 v27, 1
  0458: s_mov_b64 exec, s[6:7]
  045c: s_mov_b64 s[2:3], exec
  0460: v_cmpx_ne_u32_e32 0, v27
  0464: v_max_f32_e32 v26, v25, v24
  0468: v_cmp_lt_f32_e64 s[0:1], 0, v24
  0470: v_cmp_lt_f32_e32 vcc, 0, v25
  0474: v_min_f32_e32 v24, 0x44fa0000, v26                   ; 0x44fa0000=2000f
  047c: s_or_b64 vcc, vcc, s[0:1]
  0480: v_cndmask_b32_e32 v26, 0, v24, vcc
  0484: s_mov_b64 exec, s[2:3]
  0488: s_buffer_load_dword s0, s[60:63], 0x808
  0490: s_buffer_load_dword s25, s[60:63], 0x418
  0498: v_mov_b32_e32 v25, 0
  049c: v_mov_b32_e32 v33, 1.0
  04a0: s_mov_b32 s95, 0
  04a4: v_mov_b32_e32 v27, v25
  04a8: s_waitcnt lgkmcnt(0)
  04ac: v_min_f32_e32 v24, s0, v26
  04b0: v_cmp_lt_f32_e64 s[0:1], s25, 1.0
  04b8: v_mov_b32_e32 v26, v25
  04bc: v_cmp_le_f32_e32 vcc, 0, v24
  04c0: s_and_b64 s[0:1], vcc, s[0:1]
  04c4: s_and_saveexec_b64 s[82:83], s[0:1]
  04c8: s_cbranch_execz 0x485                                ; -> L_16e0
  04cc: s_buffer_load_dwordx8 s[16:23], s[60:63], 0x490
  04d4: v_rsq_f32_e32 v25, v28
  04d8: s_mov_b32 s0, 0xbc996e30                             ; 0xbc996e30=-0.0187293f
  04e0: s_load_dwordx4 s[72:75], s[76:77], 0x100
  04e8: s_load_dwordx8 s[8:15], s[4:5], 0x440
  04f0: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  04f8: s_mov_b32 s3, 0
  04fc: s_buffer_load_dwordx2 s[84:85], s[60:63], 0xc00
  0504: s_buffer_load_dwordx2 s[86:87], s[60:63], 0xc70
  050c: s_buffer_load_dwordx2 s[88:89], s[60:63], 0xce0
  0514: s_buffer_load_dwordx2 s[90:91], s[60:63], 0xd50
  051c: v_mul_legacy_f32_e32 v27, v25, v17
  0520: v_mul_legacy_f32_e32 v26, v25, v19
  0524: v_mul_legacy_f32_e32 v25, v25, v18
  0528: s_buffer_load_dwordx4 s[32:35], s[60:63], 0x950
  0530: s_buffer_load_dwordx4 s[48:51], s[60:63], 0x350
  0538: s_buffer_load_dwordx4 s[52:55], s[60:63], 0x3b0
  0540: v_mov_b32_e32 v33, 1.0
  0544: v_max3_f32 v83, 0, 0, 0
  054c: s_waitcnt lgkmcnt(0)
  0550: v_mul_legacy_f32_e32 v27, s17, v27
  0554: v_mov_b32_e32 v34, v33
  0558: v_mov_b32_e32 v35, v33
  055c: v_fmac_f32_e32 v27, s16, v26
  0560: v_fmac_f32_e32 v27, s18, v25
  0564: v_sub_f32_e64 v82, s35, s34
  056c: v_med3_f32 v25, v27, -1.0, 1.0
  0574: v_fma_f32 v27, |v25|, s0, 0x3d981627                 ; 0x3d981627=0.074261f
  0580: v_sub_f32_e64 v26, 1.0, |v25|
  0588: v_cmp_nge_f32_e64 s[0:1], 0x80000000, v25            ; 0x80000000=-0f
  0594: v_cmp_lt_f32_e32 vcc, 0, v25
  0598: v_fma_f32 v27, |v25|, v27, 0xbe593484                ; 0xbe593484=-0.2121144f
  05a4: v_sqrt_f32_e32 v26, v26
  05a8: v_fma_f32 v27, |v25|, v27, 0x3fc90da4                ; 0x3fc90da4=1.570729f
  05b4: v_mul_f32_e32 v29, v26, v27
  05b8: v_fma_f32 v26, -v26, v27, 0x40490fdb                 ; 0x40490fdb=3.141593f
  05c4: v_cndmask_b32_e64 v27, v29, v26, s[0:1]
  05cc: v_cmp_nge_f32_e64 s[0:1], |v25|, 0
  05d4: v_add_f32_e32 v27, 0xbf060a92, v27                   ; 0xbf060a92=-0.5235988f
  05dc: v_cndmask_b32_e64 v25, v29, v26, s[0:1]
  05e4: s_movk_i32 s0, 0x92
  05e8: s_mov_b32 s1, 0xc00000
  05f0: v_mul_legacy_f32_e64 v28, 0x3ff47645, v27 clamp      ; 0x3ff47645=1.909859f
  05fc: v_mov_b32_e32 v27, 0x3ee00000                        ; 0x3ee00000=0.4375f
  0604: v_mul_legacy_f32_e64 v25, 0x403758b4, v25 clamp      ; 0x403758b4=2.864789f
  0610: v_cndmask_b32_e32 v27, 0x3f100000, v27, vcc          ; 0x3f100000=0.5625f
  0618: image_sample_lz v[25:27], [v27,v25], s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0624: v_nop
  0628: s_buffer_load_dwordx2 s[0:1], s[60:63], 0x470
  0630: s_buffer_load_dwordx2 s[92:93], s[60:63], 0x960
  0638: s_buffer_load_dwordx16 s[8:23], s[60:63], 0xba0
  0640: s_buffer_load_dwordx4 s[28:31], s[60:63], 0xbe0
  0648: s_waitcnt lgkmcnt(0)
  064c: v_mov_b32_e32 v29, s1
  0650: v_cndmask_b32_e64 v31, v29, s0, vcc
  0658: s_waitcnt vmcnt(0)
  065c: v_mul_legacy_f32_e32 v29, v31, v25
  0660: v_mul_legacy_f32_e32 v25, 0x3b83126f, v24            ; 0x3b83126f=0.004f
  0668: v_mul_legacy_f32_e32 v30, v31, v26
  066c: v_mul_legacy_f32_e32 v31, v31, v27
  0670: v_rndne_f32_e32 v25, v25
  0674: v_max_f32_e32 v25, 1.0, v25
  0678: v_rcp_f32_e32 v25, v25
  067c: v_mul_legacy_f32_e32 v25, v24, v25
  0680: v_max_f32_e32 v32, 0x358637bd, v25                   ; 0x358637bd=1e-06f
  0688: v_sub_f32_e64 v25, s31, s23
  0690: s_mov_b64 s[30:31], exec
  0694: v_readfirstlane_b32 s0, v25
  0698: v_sub_f32_e64 v25, s15, s11
  06a0: v_writelane_b32 v84, s0, 0
  06a8: v_readfirstlane_b32 s0, v25
  06ac: v_sub_f32_e64 v25, s12, s8
  06b4: v_writelane_b32 v84, s0, 1
  06bc: v_readfirstlane_b32 s0, v25
  06c0: v_sub_f32_e64 v25, s13, s9
  06c8: s_buffer_load_dwordx16 s[8:23], s[60:63], 0xc10
  06d0: s_buffer_load_dwordx4 s[36:39], s[60:63], 0xc50
  06d8: v_writelane_b32 v84, s0, 2
  06e0: v_readfirstlane_b32 s0, v25
  06e4: v_writelane_b32 v84, s0, 3
  06ec: s_waitcnt lgkmcnt(0)
  06f0: v_sub_f32_e64 v25, s39, s23
  06f8: v_readfirstlane_b32 s0, v25
  06fc: v_sub_f32_e64 v25, s15, s11
  0704: v_writelane_b32 v84, s0, 4
  070c: v_readfirstlane_b32 s0, v25
  0710: v_sub_f32_e64 v25, s12, s8
  0718: v_writelane_b32 v84, s0, 5
  0720: v_readfirstlane_b32 s0, v25
  0724: v_sub_f32_e64 v25, s13, s9
  072c: s_buffer_load_dwordx16 s[8:23], s[60:63], 0xc80
  0734: s_buffer_load_dwordx4 s[40:43], s[60:63], 0xcc0
  073c: v_writelane_b32 v84, s0, 6
  0744: v_readfirstlane_b32 s0, v25
  0748: v_writelane_b32 v84, s0, 7
  0750: s_waitcnt lgkmcnt(0)
  0754: v_sub_f32_e64 v25, s43, s23
  075c: s_mov_b64 s[42:43], exec
  0760: v_readfirstlane_b32 s0, v25
  0764: v_sub_f32_e64 v25, s15, s11
  076c: v_writelane_b32 v84, s0, 8
  0774: v_readfirstlane_b32 s0, v25
  0778: v_sub_f32_e64 v25, s12, s8
  0780: v_writelane_b32 v84, s0, 9
  0788: v_readfirstlane_b32 s0, v25
  078c: v_sub_f32_e64 v25, s13, s9
  0794: s_buffer_load_dwordx16 s[8:23], s[60:63], 0xcf0
  079c: s_buffer_load_dwordx4 s[44:47], s[60:63], 0xd30
  07a4: s_buffer_load_dwordx4 s[56:59], s[60:63], 0x290
  07ac: v_writelane_b32 v84, s0, 10
  07b4: v_readfirstlane_b32 s0, v25
  07b8: v_writelane_b32 v84, s0, 11
  07c0: s_waitcnt lgkmcnt(0)
  07c4: v_sub_f32_e64 v81, s15, s11
  07cc: v_sub_f32_e64 v25, s47, s23
  07d4: v_sub_f32_e64 v80, s12, s8
  07dc: v_readfirstlane_b32 s0, v25
  07e0: v_sub_f32_e64 v25, s13, s9
  07e8: v_writelane_b32 v84, s0, 12
  07f0: s_buffer_load_dwordx4 s[60:63], s[60:63], 0x450
  07f8: s_buffer_load_dword s35, s[64:67], 0x9c
  0800: s_buffer_load_dword s0, s[68:71], 0x4c8
  0808: v_mov_b32_e32 v79, v25
  080c: s_waitcnt lgkmcnt(0)
  0810: v_med3_f32 v25, 0, 0, s0
  0818: s_buffer_load_dword s0, s[72:75], 60
  0820: v_readfirstlane_b32 s51, v25
  0824: v_mov_b32_e32 v25, 0
  0828: v_mov_b32_e32 v26, v25
  082c: v_mov_b32_e32 v27, v25
  0830: v_mov_b32_e32 v36, v25
  0834: s_waitcnt lgkmcnt(0)
  0838: s_cmp_eq_u32 s0, 0
  083c: s_cselect_b64 s[38:39], exec, 0
  0840: s_branch 3                                           ; -> L_0850
  0844: s_nop 0
L_0848:
  0848: s_and_b64 exec, s[0:1], s[42:43]
  084c: s_nop 0
L_0850:
  0850: v_sub_f32_e32 v37, v24, v36
  0854: v_mov_b32_e32 v58, 0
  0858: v_mov_b32_e32 v48, v83
  085c: v_max_f32_e32 v37, 0x3c23d70a, v37                   ; 0x3c23d70a=0.01f
  0864: v_mov_b32_e32 v60, v58
  0868: v_mov_b32_e32 v59, v58
  086c: v_mov_b32_e32 v47, v58
  0870: v_mov_b32_e32 v43, v58
  0874: v_min_f32_e32 v32, v32, v37
  0878: v_mov_b32_e32 v44, v58
  087c: v_mov_b32_e32 v45, v58
  0880: v_mov_b32_e32 v42, v58
  0884: v_fma_f32 v56, 0.5, v32, v36
  088c: v_min_f32_e32 v39, v56, v24
  0890: v_fma_f32 v38, v39, v17, v22
  0898: v_fma_f32 v37, v39, v19, v23
  08a0: v_fma_f32 v39, v39, v18, v20
  08a8: v_subrev_f32_e32 v41, s81, v38
  08ac: v_subrev_f32_e32 v40, s80, v37
  08b0: v_mul_legacy_f32_e32 v41, v41, v41
  08b4: v_fmac_f32_e32 v41, v40, v40
  08b8: v_add_f32_e32 v40, s94, v39
  08bc: v_fmac_f32_e32 v41, v40, v40
  08c0: v_sqrt_f32_e32 v40, v41
  08c4: v_mov_b32_e32 v41, v58
  08c8: v_subrev_f32_e32 v40, s94, v40
  08cc: v_subrev_f32_e32 v40, s24, v40
  08d0: v_mul_legacy_f32_e64 v57, v40, s26 clamp
  08d8: v_mov_b32_e32 v40, v58
  08dc: v_cmp_lt_f32_e32 vcc, 0, v57
  08e0: v_cmp_gt_f32_e64 s[0:1], 1.0, v57
  08e8: s_and_b64 s[0:1], vcc, s[0:1]
  08ec: s_and_saveexec_b64 s[46:47], s[0:1]
  08f0: s_cbranch_execz 0x11b                                ; -> L_0d60
  08f4: s_nop 0
  08f8: s_load_dwordx8 s[8:15], s[4:5], 0x340
  0900: v_fma_f32 v40, s27, v38, 0.5
  0908: v_fma_f32 v41, s27, v37, 0.5
  0910: s_mov_b32 s3, 0
  0914: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  091c: s_mov_b32 s1, 0xc00000
  0924: s_movk_i32 s0, 0x180
  0928: s_waitcnt lgkmcnt(0)
  092c: image_sample_lz v[42:45], [v41,v40,v57], s[8:15], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_3D
  0938: v_mov_b32_e32 v41, 0
  093c: s_waitcnt vmcnt(0)
  0940: v_cmp_lt_f32_e32 vcc, 0, v43
  0944: v_cmp_lt_f32_e64 s[6:7], 0, v42
  094c: v_cmp_lt_f32_e64 s[0:1], 0, v44
  0954: v_cmp_lt_f32_e64 s[2:3], 0, v45
  095c: s_or_b64 s[6:7], s[6:7], vcc
  0960: s_or_b64 s[0:1], s[0:1], s[6:7]
  0964: s_or_b64 s[0:1], s[2:3], s[0:1]
  0968: s_and_saveexec_b64 s[6:7], s[0:1]
  096c: s_cbranch_execz 0xec                                 ; -> L_0d20
  0970: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  0978: s_mov_b64 s[64:65], exec
  097c: s_waitcnt lgkmcnt(0)
  0980: s_buffer_load_dwordx8 s[16:23], s[0:3], 0x7b0
  0988: s_load_dwordx8 s[8:15], s[4:5], 0x300
  0990: s_mov_b32 s0, 0
  0994: s_mov_b32 s1, 0xc00000
  099c: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  09a4: s_mov_b32 s3, 0
  09a8: s_waitcnt lgkmcnt(0)
  09ac: v_fma_f32 v40, s92, v37, s16
  09b4: v_fma_f32 v41, s92, v38, s17
  09bc: v_fma_f32 v46, s92, v39, s18
  09c4: v_fma_f32 v47, s93, v37, s20
  09cc: v_fma_f32 v48, s93, v38, s21
  09d4: v_fma_f32 v51, s93, v39, s22
  09dc: image_sample_lz v[49:50], [v40,v41,v46], s[8:15], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_3D
  09e8: image_sample_lz v[51:52], [v47,v48,v51], s[8:15], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_3D
  09f4: v_mul_legacy_f32_e64 v40, 0x42000000, v57 clamp      ; 0x42000000=32f
  0a00: v_mov_b32_e32 v41, 0
  0a04: v_mul_legacy_f32_e32 v48, v40, v42
  0a08: v_mul_legacy_f32_e32 v47, v40, v43
  0a0c: v_mul_legacy_f32_e32 v46, v40, v44
  0a10: v_mul_legacy_f32_e32 v40, v40, v45
  0a14: s_waitcnt vmcnt(1)
  0a18: v_fma_f32 v43, v49, 2.0, -1.0
  0a20: v_fma_f32 v42, v50, 2.0, -1.0
  0a28: s_waitcnt vmcnt(0)
  0a2c: v_fma_f32 v45, v51, 2.0, -1.0
  0a34: v_fma_f32 v44, v52, 2.0, -1.0
  0a3c: v_cmpx_lt_f32_e32 0, v48
  0a40: s_cbranch_execz 45                                   ; -> L_0af8
  0a44: s_nop 0
  0a48: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  0a50: s_waitcnt lgkmcnt(0)
  0a54: s_buffer_load_dwordx16 s[8:23], s[0:3], 0xba0
  0a5c: v_readlane_b32 s0, v84, 0
  0a64: s_waitcnt lgkmcnt(0)
  0a68: v_fma_f32 v50, s0, v48, s23
  0a70: v_fma_f32 v41, v57, s19, s18 clamp
  0a78: v_readlane_b32 s0, v84, 3
  0a80: v_mul_legacy_f32_e32 v49, s21, v45
  0a84: v_mul_legacy_f32_e32 v51, s20, v43
  0a88: v_mul_legacy_f32_e64 v53, s16, v48 clamp
  0a90: v_fma_f32 v52, s0, v41, s9
  0a98: v_readlane_b32 s0, v84, 2
  0aa0: v_fmac_f32_e32 v49, s29, v44
  0aa4: v_fmac_f32_e32 v51, s28, v42
  0aa8: v_fma_f32 v54, s0, v41, s8
  0ab0: v_readlane_b32 s0, v84, 1
  0ab8: v_fmac_f32_e32 v50, v49, v52
  0abc: v_fma_f32 v41, s0, v41, s11
  0ac4: v_fmac_f32_e32 v50, v51, v54
  0ac8: v_mul_legacy_f32_e32 v41, v41, v53
  0acc: v_mul_legacy_f32_e32 v41, v41, v50
  0ad0: v_max_f32_e32 v41, 0, v41
  0ad4: v_fmac_f32_e64 v48, -v41, s85
  0adc: v_mul_legacy_f32_e32 v41, s85, v41
  0ae0: v_fma_f32 v48, |v48|, s33, s32 clamp
  0ae8: v_fma_f32 v48, v82, v48, s34
  0af0: v_mul_legacy_f32_e32 v41, v48, v41
  0af4: v_max_f32_e32 v41, 0, v41
L_0af8:
  0af8: s_mov_b64 exec, s[64:65]
  0afc: s_mov_b64 s[64:65], exec
  0b00: v_cmpx_lt_f32_e32 0, v47
  0b04: s_cbranch_execz 44                                   ; -> L_0bb8
  0b08: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  0b10: s_waitcnt lgkmcnt(0)
  0b14: s_buffer_load_dwordx16 s[8:23], s[0:3], 0xc10
  0b1c: v_readlane_b32 s0, v84, 4
  0b24: s_waitcnt lgkmcnt(0)
  0b28: v_fma_f32 v50, s0, v47, s23
  0b30: v_fma_f32 v48, v57, s19, s18 clamp
  0b38: v_readlane_b32 s0, v84, 7
  0b40: v_mul_legacy_f32_e32 v49, s21, v45
  0b44: v_mul_legacy_f32_e32 v51, s20, v43
  0b48: v_mul_legacy_f32_e64 v53, s16, v47 clamp
  0b50: v_fma_f32 v52, s0, v48, s9
  0b58: v_readlane_b32 s0, v84, 6
  0b60: v_fmac_f32_e32 v49, s37, v44
  0b64: v_fmac_f32_e32 v51, s36, v42
  0b68: v_fma_f32 v54, s0, v48, s8
  0b70: v_readlane_b32 s0, v84, 5
  0b78: v_fmac_f32_e32 v50, v49, v52
  0b7c: v_fma_f32 v48, s0, v48, s11
  0b84: v_fmac_f32_e32 v50, v51, v54
  0b88: v_mul_legacy_f32_e32 v48, v48, v53
  0b8c: v_mul_legacy_f32_e32 v48, v48, v50
  0b90: v_max_f32_e32 v48, 0, v48
  0b94: v_fmac_f32_e64 v47, -v48, s87
  0b9c: v_mul_legacy_f32_e32 v48, s87, v48
  0ba0: v_fma_f32 v47, |v47|, s33, s32 clamp
  0ba8: v_fma_f32 v47, v82, v47, s34
  0bb0: v_mul_legacy_f32_e32 v47, v47, v48
  0bb4: v_max_f32_e32 v41, v41, v47
L_0bb8:
  0bb8: s_mov_b64 exec, s[64:65]
  0bbc: s_mov_b64 s[64:65], exec
  0bc0: v_cmpx_lt_f32_e32 0, v46
  0bc4: s_cbranch_execz 44                                   ; -> L_0c78
  0bc8: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  0bd0: s_waitcnt lgkmcnt(0)
  0bd4: s_buffer_load_dwordx16 s[8:23], s[0:3], 0xc80
  0bdc: v_readlane_b32 s0, v84, 8
  0be4: s_waitcnt lgkmcnt(0)
  0be8: v_fma_f32 v49, s0, v46, s23
  0bf0: v_fma_f32 v47, v57, s19, s18 clamp
  0bf8: v_readlane_b32 s0, v84, 11
  0c00: v_mul_legacy_f32_e32 v48, s21, v45
  0c04: v_mul_legacy_f32_e32 v50, s20, v43
  0c08: v_mul_legacy_f32_e64 v52, s16, v46 clamp
  0c10: v_fma_f32 v51, s0, v47, s9
  0c18: v_readlane_b32 s0, v84, 10
  0c20: v_fmac_f32_e32 v48, s41, v44
  0c24: v_fmac_f32_e32 v50, s40, v42
  0c28: v_fma_f32 v53, s0, v47, s8
  0c30: v_readlane_b32 s0, v84, 9
  0c38: v_fmac_f32_e32 v49, v48, v51
  0c3c: v_fma_f32 v47, s0, v47, s11
  0c44: v_fmac_f32_e32 v49, v50, v53
  0c48: v_mul_legacy_f32_e32 v47, v47, v52
  0c4c: v_mul_legacy_f32_e32 v47, v47, v49
  0c50: v_max_f32_e32 v47, 0, v47
  0c54: v_fmac_f32_e64 v46, -v47, s89
  0c5c: v_mul_legacy_f32_e32 v47, s89, v47
  0c60: v_fma_f32 v46, |v46|, s33, s32 clamp
  0c68: v_fma_f32 v46, v82, v46, s34
  0c70: v_mul_legacy_f32_e32 v46, v46, v47
  0c74: v_max_f32_e32 v41, v41, v46
L_0c78:
  0c78: s_mov_b64 exec, s[64:65]
  0c7c: s_mov_b64 s[64:65], exec
  0c80: v_cmpx_lt_f32_e32 0, v40
  0c84: s_cbranch_execz 38                                   ; -> L_0d20
  0c88: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  0c90: s_waitcnt lgkmcnt(0)
  0c94: s_buffer_load_dwordx16 s[8:23], s[0:3], 0xcf0
  0c9c: v_readlane_b32 s0, v84, 12
  0ca4: s_waitcnt lgkmcnt(0)
  0ca8: v_fma_f32 v46, v57, s19, s18 clamp
  0cb0: v_mul_legacy_f32_e32 v45, s21, v45
  0cb4: v_mul_legacy_f32_e32 v43, s20, v43
  0cb8: v_fma_f32 v47, s0, v40, s23
  0cc0: v_fma_f32 v48, v79, v46, s9
  0cc8: v_fmac_f32_e32 v45, s45, v44
  0ccc: v_fmac_f32_e32 v43, s44, v42
  0cd0: v_mul_legacy_f32_e64 v44, s16, v40 clamp
  0cd8: v_fma_f32 v42, v81, v46, s11
  0ce0: v_fma_f32 v49, v80, v46, s8
  0ce8: v_fmac_f32_e32 v47, v45, v48
  0cec: v_mul_legacy_f32_e32 v42, v42, v44
  0cf0: v_fmac_f32_e32 v47, v43, v49
  0cf4: v_mul_legacy_f32_e32 v42, v42, v47
  0cf8: v_max_f32_e32 v42, 0, v42
  0cfc: v_fmac_f32_e64 v40, -v42, s91
  0d04: v_mul_legacy_f32_e32 v42, s91, v42
  0d08: v_fma_f32 v40, |v40|, s33, s32 clamp
  0d10: v_fma_f32 v40, v82, v40, s34
  0d18: v_mul_legacy_f32_e32 v40, v40, v42
  0d1c: v_max_f32_e32 v41, v41, v40
L_0d20:
  0d20: s_mov_b64 exec, s[6:7]
  0d24: v_max_f32_e64 v47, v41, v41 clamp
  0d2c: v_mul_legacy_f32_e32 v42, s48, v47
  0d30: v_mul_legacy_f32_e32 v41, s49, v47
  0d34: v_mul_legacy_f32_e32 v40, s50, v47
  0d38: v_mul_legacy_f32_e32 v45, s52, v47
  0d3c: v_mul_legacy_f32_e32 v44, s53, v47
  0d40: v_mul_legacy_f32_e32 v43, s54, v47
  0d44: v_max3_f32 v46, v42, v41, v40
  0d4c: v_mul_legacy_f32_e32 v59, s56, v46
  0d50: v_mul_legacy_f32_e32 v60, s57, v46
  0d54: v_mul_legacy_f32_e32 v58, s58, v46
  0d58: v_add_f32_e32 v48, v46, v83
  0d5c: s_nop 0
L_0d60:
  0d60: s_mov_b64 exec, s[46:47]
  0d64: v_mov_b32_e32 v46, 1.0
  0d68: s_mov_b64 s[0:1], exec
  0d6c: v_cmpx_lt_f32_e32 0, v48
  0d70: v_rcp_f32_e32 v49, v48
  0d74: v_mul_legacy_f32_e32 v46, v49, v48
  0d78: v_mul_legacy_f32_e32 v59, v49, v59
  0d7c: v_mul_legacy_f32_e32 v60, v49, v60
  0d80: v_mul_legacy_f32_e32 v58, v49, v58
  0d84: s_nop 0
  0d88: s_mov_b64 exec, s[0:1]
  0d8c: v_mul_legacy_f32_e32 v48, 0x3903126f, v39            ; 0x3903126f=0.000125f
  0d94: s_load_dwordx8 s[8:15], s[4:5], 0xb20
  0d9c: s_mov_b32 s3, 0
  0da0: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  0da8: s_mov_b32 s1, 0xc00000
  0db0: v_log_f32_e32 v48, v48
  0db4: s_movk_i32 s0, 0x92
  0db8: v_cmp_lt_f32_e32 vcc, 0, v47
  0dbc: v_mul_legacy_f32_e32 v48, 0x3e800000, v48            ; 0x3e800000=0.25f
  0dc4: v_exp_f32_e32 v48, v48
  0dc8: s_waitcnt lgkmcnt(0)
  0dcc: image_sample_lz v[49:51], v48, s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_1D
  0dd4: v_mov_b32_e32 v48, 0
  0dd8: v_mov_b32_e32 v52, v48
  0ddc: s_waitcnt vmcnt(0)
  0de0: v_mul_legacy_f32_e32 v53, s60, v49
  0de4: v_mul_legacy_f32_e32 v49, s61, v50
  0de8: v_mul_legacy_f32_e32 v51, s62, v51
  0dec: v_mov_b32_e32 v50, v48
  0df0: v_mul_legacy_f32_e32 v49, s35, v49
  0df4: v_mul_legacy_f32_e32 v47, s35, v51
  0df8: v_mul_legacy_f32_e32 v51, s35, v53
  0dfc: s_and_saveexec_b64 s[6:7], vcc
  0e00: s_cbranch_execz 25                                   ; -> L_0e68
  0e04: s_nop 0
  0e08: s_load_dwordx4 s[0:3], s[4:5], 0xc0
  0e10: s_load_dwordx8 s[8:15], s[76:77], 64
  0e18: v_fma_f32 v48, s27, v38, 0.5
  0e20: v_fma_f32 v50, s27, v37, 0.5
  0e28: s_mov_b32 s19, 0
  0e2c: s_mov_b32 s18, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  0e34: s_mov_b32 s17, 0xc00000
  0e3c: s_movk_i32 s16, 0x180
  0e40: s_waitcnt lgkmcnt(0)
  0e44: s_buffer_load_dword s0, s[0:3], 8
  0e4c: image_sample_lz v[52:54], [v50,v48,v57], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_3D
  0e58: s_waitcnt vmcnt(0), lgkmcnt(0)
  0e5c: v_mul_legacy_f32_e32 v48, s0, v54
  0e60: v_mul_legacy_f32_e32 v50, s0, v53
  0e64: v_mul_legacy_f32_e32 v52, s0, v52
L_0e68:
  0e68: s_mov_b64 exec, s[6:7]
  0e6c: v_mov_b32_e32 v53, 0
  0e70: s_mov_b64 s[6:7], exec
  0e74: v_mov_b32_e32 v54, v53
  0e78: v_mov_b32_e32 v55, v53
  0e7c: v_cmpx_lt_f32_e32 0, v59
  0e80: s_cbranch_execz 19                                   ; -> L_0ed0
  0e84: s_nop 0
  0e88: s_load_dwordx8 s[8:15], s[4:5], 0x440
  0e90: v_mul_legacy_f32_e32 v53, 0x3ea00000, v60            ; 0x3ea00000=0.3125f
  0e98: s_movk_i32 s0, 0x92
  0e9c: s_mov_b32 s1, 0xc00000
  0ea4: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  0eac: s_mov_b32 s3, 0
  0eb0: s_waitcnt lgkmcnt(0)
  0eb4: image_sample_lz v[60:62], [v53,v28], s[8:15], s[0:3] dmask:0x7 dim:SQ_RSRC_IMG_2D
  0ec0: s_waitcnt vmcnt(0)
  0ec4: v_mul_legacy_f32_e32 v55, v60, v59
  0ec8: v_mul_legacy_f32_e32 v54, v61, v59
  0ecc: v_mul_legacy_f32_e32 v53, v62, v59
L_0ed0:
  0ed0: s_mov_b64 exec, s[6:7]
  0ed4: s_mov_b64 s[0:1], exec
  0ed8: v_cmpx_lt_f32_e32 0, v58
  0edc: s_nop 0
  0ee0: v_mul_legacy_f32_e64 v57, 0x3fa00000, v57 clamp      ; 0x3fa00000=1.25f
  0eec: v_mul_legacy_f32_e32 v59, v29, v58
  0ef0: v_mul_legacy_f32_e32 v60, v30, v58
  0ef4: v_mul_legacy_f32_e32 v58, v31, v58
  0ef8: v_fmac_f32_e32 v55, v59, v57
  0efc: v_fmac_f32_e32 v54, v60, v57
  0f00: v_fmac_f32_e32 v53, v58, v57
  0f04: s_nop 0
  0f08: s_mov_b64 exec, s[0:1]
  0f0c: v_mov_b32_e32 v59, 0
  0f10: v_mov_b32_e32 v57, v59
  0f14: v_mov_b32_e32 v58, v59
  0f18: s_and_saveexec_b64 s[46:47], vcc
  0f1c: s_cbranch_execz 0x1b4                                ; -> L_15f0
  0f20: v_max3_f32 v57, v33, v34, v35
  0f28: v_mad_legacy_f32 v56, 0x3951b717, -v56, 1.0 clamp    ; 0x3951b717=0.0002f
  0f34: s_mov_b64 s[64:65], exec
  0f38: v_sqrt_f32_e32 v57, v57
  0f3c: v_mul_legacy_f32_e32 v56, 4.0, v56
  0f40: v_mul_legacy_f32_e32 v56, v56, v57
  0f44: v_max_f32_e32 v57, 4.0, v56
  0f48: v_mov_b32_e32 v56, 1.0
  0f4c: v_cvt_i32_f32_e32 v58, v57
  0f50: v_mov_b32_e32 v57, v56
  0f54: v_mov_b32_e32 v59, v56
  0f58: v_cmpx_lt_i32_e32 0, v58
  0f5c: s_cbranch_execz 0x164                                ; -> L_14f0
  0f60: v_cvt_f32_i32_e32 v57, v58
  0f64: v_mov_b32_e32 v56, 1.0
  0f68: v_mov_b32_e32 v62, 0
  0f6c: s_mov_b64 s[66:67], exec
  0f70: s_mov_b64 s[68:69], exec
  0f74: v_rcp_iflag_f32_e32 v60, v57
  0f78: v_mov_b32_e32 v57, v56
  0f7c: v_mov_b32_e32 v59, v56
  0f80: s_mov_b32 s55, 0
  0f84: s_branch 2                                           ; -> L_0f90
L_0f88:
  0f88: s_and_b64 exec, s[0:1], s[68:69]
  0f8c: v_mov_b32_e32 v62, v61
L_0f90:
  0f90: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  0f98: v_cvt_f32_i32_e32 v61, s55
  0f9c: v_mov_b32_e32 v65, 0
  0fa0: v_add_f32_e32 v61, 0.5, v61
  0fa4: v_mov_b32_e32 v68, v65
  0fa8: v_mov_b32_e32 v69, v65
  0fac: v_mul_legacy_f32_e32 v61, v61, v60
  0fb0: v_mul_legacy_f32_e32 v61, v61, v61
  0fb4: s_waitcnt lgkmcnt(0)
  0fb8: s_buffer_load_dwordx8 s[8:15], s[0:3], 0x490
  0fc0: v_mul_legacy_f32_e32 v61, 0x43fa0000, v61            ; 0x43fa0000=500f
  0fc8: s_waitcnt lgkmcnt(0)
  0fcc: v_fma_f32 v66, s13, v61, v38
  0fd4: v_fma_f32 v64, s12, v61, v37
  0fdc: v_subrev_f32_e32 v67, s81, v66
  0fe0: v_subrev_f32_e32 v63, s80, v64
  0fe4: v_mul_legacy_f32_e32 v70, v67, v67
  0fe8: v_fma_f32 v67, s14, v61, v39
  0ff0: v_fmac_f32_e32 v70, v63, v63
  0ff4: v_add_f32_e32 v63, s94, v67
  0ff8: v_fmac_f32_e32 v70, v63, v63
  0ffc: v_sqrt_f32_e32 v63, v70
  1000: v_subrev_f32_e32 v63, s94, v63
  1004: v_subrev_f32_e32 v63, s24, v63
  1008: v_mul_legacy_f32_e64 v63, v63, s26 clamp
  1010: v_cmp_lt_f32_e32 vcc, 0, v63
  1014: s_mov_b32 null, 0
  1018: v_cmp_gt_f32_e64 s[0:1], 1.0, v63
  1020: s_and_b64 s[0:1], vcc, s[0:1]
  1024: s_and_saveexec_b64 s[70:71], s[0:1]
  1028: s_cbranch_execz 0x113                                ; -> L_1478
  102c: s_nop 0
  1030: s_load_dwordx8 s[8:15], s[4:5], 0x340
  1038: v_fma_f32 v65, s27, v66, 0.5
  1040: v_fma_f32 v68, s27, v64, 0.5
  1048: s_mov_b32 s3, 0
  104c: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  1054: s_mov_b32 s1, 0xc00000
  105c: s_movk_i32 s0, 0x180
  1060: s_waitcnt lgkmcnt(0)
  1064: image_sample_lz v[70:73], [v68,v65,v63], s[8:15], s[0:3] dmask:0xf dim:SQ_RSRC_IMG_3D
  1070: v_mov_b32_e32 v65, 0
  1074: s_waitcnt vmcnt(0)
  1078: v_cmp_lt_f32_e32 vcc, 0, v71
  107c: v_cmp_lt_f32_e64 s[6:7], 0, v70
  1084: v_cmp_lt_f32_e64 s[0:1], 0, v72
  108c: v_cmp_lt_f32_e64 s[2:3], 0, v73
  1094: s_or_b64 s[6:7], s[6:7], vcc
  1098: s_or_b64 s[0:1], s[0:1], s[6:7]
  109c: s_or_b64 s[0:1], s[2:3], s[0:1]
  10a0: s_and_saveexec_b64 s[6:7], s[0:1]
  10a4: s_cbranch_execz 0xee                                 ; -> L_1460
  10a8: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  10b0: s_load_dwordx8 s[8:15], s[4:5], 0x300
  10b8: v_mov_b32_e32 v68, 2.0
  10bc: v_mov_b32_e32 v65, v68
  10c0: s_mov_b64 s[72:73], exec
  10c4: s_waitcnt lgkmcnt(0)
  10c8: s_buffer_load_dwordx8 s[16:23], s[0:3], 0x7b0
  10d0: s_mov_b32 s0, 0
  10d4: s_mov_b32 s1, 0xc00000
  10dc: s_mov_b32 s2, 0x18500000                             ; 0x18500000=f16(0,0.0021057)
  10e4: s_mov_b32 s3, 0
  10e8: s_waitcnt lgkmcnt(0)
  10ec: v_fma_f32 v69, s92, v64, s16
  10f4: v_fma_f32 v75, s92, v67, s18
  10fc: v_fma_f32 v74, s92, v66, s17
  1104: v_fma_f32 v64, s93, v64, s20
  110c: v_fma_f32 v76, s93, v66, s21
  1114: v_fma_f32 v67, s93, v67, s22
  111c: image_sample_l v[65:66], [v69,v74,v75,v68], s[8:15], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_3D
  1128: image_sample_l v[75:76], [v64,v76,v67,v68], s[8:15], s[0:3] dmask:0x3 dim:SQ_RSRC_IMG_3D
  1134: v_mul_legacy_f32_e64 v64, 0x42000000, v63 clamp      ; 0x42000000=32f
  1140: v_mul_legacy_f32_e32 v74, v64, v70
  1144: v_mul_legacy_f32_e32 v71, v64, v71
  1148: v_mul_legacy_f32_e32 v70, v64, v72
  114c: v_mul_legacy_f32_e32 v64, v64, v73
  1150: s_waitcnt vmcnt(1)
  1154: v_fma_f32 v67, v65, 2.0, -1.0
  115c: v_fma_f32 v66, v66, 2.0, -1.0
  1164: v_mov_b32_e32 v65, 0
  1168: s_waitcnt vmcnt(0)
  116c: v_fma_f32 v69, v75, 2.0, -1.0
  1174: v_fma_f32 v68, v76, 2.0, -1.0
  117c: v_cmpx_lt_f32_e32 0, v74
  1180: s_cbranch_execz 45                                   ; -> L_1238
  1184: s_nop 0
  1188: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  1190: s_waitcnt lgkmcnt(0)
  1194: s_buffer_load_dwordx16 s[8:23], s[0:3], 0xba0
  119c: v_readlane_b32 s0, v84, 0
  11a4: s_waitcnt lgkmcnt(0)
  11a8: v_fma_f32 v73, s0, v74, s23
  11b0: v_fma_f32 v65, v63, s19, s18 clamp
  11b8: v_readlane_b32 s0, v84, 3
  11c0: v_mul_legacy_f32_e32 v72, s21, v69
  11c4: v_mul_legacy_f32_e32 v75, s20, v67
  11c8: v_mul_legacy_f32_e64 v77, s16, v74 clamp
  11d0: v_fma_f32 v76, s0, v65, s9
  11d8: v_readlane_b32 s0, v84, 2
  11e0: v_fmac_f32_e32 v72, s29, v68
  11e4: v_fmac_f32_e32 v75, s28, v66
  11e8: v_fma_f32 v78, s0, v65, s8
  11f0: v_readlane_b32 s0, v84, 1
  11f8: v_fmac_f32_e32 v73, v72, v76
  11fc: v_fma_f32 v65, s0, v65, s11
  1204: v_fmac_f32_e32 v73, v75, v78
  1208: v_mul_legacy_f32_e32 v65, v65, v77
  120c: v_mul_legacy_f32_e32 v65, v65, v73
  1210: v_max_f32_e32 v65, 0, v65
  1214: v_fmac_f32_e64 v74, -v65, s84
  121c: v_mul_legacy_f32_e32 v65, s84, v65
  1220: v_fma_f32 v72, |v74|, s33, s32 clamp
  1228: v_fma_f32 v72, v82, v72, s34
  1230: v_mul_legacy_f32_e32 v65, v72, v65
  1234: v_max_f32_e32 v65, 0, v65
L_1238:
  1238: s_mov_b64 exec, s[72:73]
  123c: s_mov_b64 s[72:73], exec
  1240: v_cmpx_lt_f32_e32 0, v71
  1244: s_cbranch_execz 44                                   ; -> L_12f8
  1248: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  1250: s_waitcnt lgkmcnt(0)
  1254: s_buffer_load_dwordx16 s[8:23], s[0:3], 0xc10
  125c: v_readlane_b32 s0, v84, 4
  1264: s_waitcnt lgkmcnt(0)
  1268: v_fma_f32 v74, s0, v71, s23
  1270: v_fma_f32 v72, v63, s19, s18 clamp
  1278: v_readlane_b32 s0, v84, 7
  1280: v_mul_legacy_f32_e32 v73, s21, v69
  1284: v_mul_legacy_f32_e32 v75, s20, v67
  1288: v_mul_legacy_f32_e64 v77, s16, v71 clamp
  1290: v_fma_f32 v76, s0, v72, s9
  1298: v_readlane_b32 s0, v84, 6
  12a0: v_fmac_f32_e32 v73, s37, v68
  12a4: v_fmac_f32_e32 v75, s36, v66
  12a8: v_fma_f32 v78, s0, v72, s8
  12b0: v_readlane_b32 s0, v84, 5
  12b8: v_fmac_f32_e32 v74, v73, v76
  12bc: v_fma_f32 v72, s0, v72, s11
  12c4: v_fmac_f32_e32 v74, v75, v78
  12c8: v_mul_legacy_f32_e32 v72, v72, v77
  12cc: v_mul_legacy_f32_e32 v72, v72, v74
  12d0: v_max_f32_e32 v72, 0, v72
  12d4: v_fmac_f32_e64 v71, -v72, s86
  12dc: v_mul_legacy_f32_e32 v72, s86, v72
  12e0: v_fma_f32 v71, |v71|, s33, s32 clamp
  12e8: v_fma_f32 v71, v82, v71, s34
  12f0: v_mul_legacy_f32_e32 v71, v71, v72
  12f4: v_max_f32_e32 v65, v65, v71
L_12f8:
  12f8: s_mov_b64 exec, s[72:73]
  12fc: s_mov_b64 s[72:73], exec
  1300: v_cmpx_lt_f32_e32 0, v70
  1304: s_cbranch_execz 44                                   ; -> L_13b8
  1308: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  1310: s_waitcnt lgkmcnt(0)
  1314: s_buffer_load_dwordx16 s[8:23], s[0:3], 0xc80
  131c: v_readlane_b32 s0, v84, 8
  1324: s_waitcnt lgkmcnt(0)
  1328: v_fma_f32 v73, s0, v70, s23
  1330: v_fma_f32 v71, v63, s19, s18 clamp
  1338: v_readlane_b32 s0, v84, 11
  1340: v_mul_legacy_f32_e32 v72, s21, v69
  1344: v_mul_legacy_f32_e32 v74, s20, v67
  1348: v_mul_legacy_f32_e64 v76, s16, v70 clamp
  1350: v_fma_f32 v75, s0, v71, s9
  1358: v_readlane_b32 s0, v84, 10
  1360: v_fmac_f32_e32 v72, s41, v68
  1364: v_fmac_f32_e32 v74, s40, v66
  1368: v_fma_f32 v77, s0, v71, s8
  1370: v_readlane_b32 s0, v84, 9
  1378: v_fmac_f32_e32 v73, v72, v75
  137c: v_fma_f32 v71, s0, v71, s11
  1384: v_fmac_f32_e32 v73, v74, v77
  1388: v_mul_legacy_f32_e32 v71, v71, v76
  138c: v_mul_legacy_f32_e32 v71, v71, v73
  1390: v_max_f32_e32 v71, 0, v71
  1394: v_fmac_f32_e64 v70, -v71, s88
  139c: v_mul_legacy_f32_e32 v71, s88, v71
  13a0: v_fma_f32 v70, |v70|, s33, s32 clamp
  13a8: v_fma_f32 v70, v82, v70, s34
  13b0: v_mul_legacy_f32_e32 v70, v70, v71
  13b4: v_max_f32_e32 v65, v65, v70
L_13b8:
  13b8: s_mov_b64 exec, s[72:73]
  13bc: s_mov_b64 s[72:73], exec
  13c0: v_cmpx_lt_f32_e32 0, v64
  13c4: s_cbranch_execz 38                                   ; -> L_1460
  13c8: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  13d0: s_waitcnt lgkmcnt(0)
  13d4: s_buffer_load_dwordx16 s[8:23], s[0:3], 0xcf0
  13dc: v_readlane_b32 s0, v84, 12
  13e4: s_waitcnt lgkmcnt(0)
  13e8: v_fma_f32 v63, v63, s19, s18 clamp
  13f0: v_mul_legacy_f32_e32 v69, s21, v69
  13f4: v_mul_legacy_f32_e32 v67, s20, v67
  13f8: v_fma_f32 v70, s0, v64, s23
  1400: v_fma_f32 v71, v79, v63, s9
  1408: v_fmac_f32_e32 v69, s45, v68
  140c: v_fma_f32 v72, v80, v63, s8
  1414: v_mul_legacy_f32_e64 v68, s16, v64 clamp
  141c: v_fma_f32 v63, v81, v63, s11
  1424: v_fmac_f32_e32 v67, s44, v66
  1428: v_fmac_f32_e32 v70, v69, v71
  142c: v_mul_legacy_f32_e32 v63, v63, v68
  1430: v_fmac_f32_e32 v70, v67, v72
  1434: v_mul_legacy_f32_e32 v63, v63, v70
  1438: v_max_f32_e32 v63, 0, v63
  143c: v_fmac_f32_e64 v64, -v63, s90
  1444: v_mul_legacy_f32_e32 v63, s90, v63
  1448: v_fma_f32 v64, |v64|, s33, s32 clamp
  1450: v_fma_f32 v64, v82, v64, s34
  1458: v_mul_legacy_f32_e32 v63, v64, v63
  145c: v_max_f32_e32 v65, v65, v63
L_1460:
  1460: s_mov_b64 exec, s[6:7]
  1464: v_max_f32_e64 v63, v65, v65 clamp
  146c: v_mul_legacy_f32_e32 v69, s52, v63
  1470: v_mul_legacy_f32_e32 v68, s53, v63
  1474: v_mul_legacy_f32_e32 v65, s54, v63
L_1478:
  1478: s_mov_b64 exec, s[70:71]
  147c: v_sub_f32_e32 v62, v61, v62
  1480: v_mul_legacy_f32_e32 v62, 0xbfb8aa3b, v62            ; 0xbfb8aa3b=-1.442695f
  1488: v_mul_legacy_f32_e32 v63, v62, v69
  148c: v_mul_legacy_f32_e32 v64, v62, v68
  1490: v_mul_legacy_f32_e32 v62, v62, v65
  1494: v_exp_f32_e32 v63, v63
  1498: v_exp_f32_e32 v64, v64
  149c: v_exp_f32_e32 v62, v62
  14a0: v_mul_legacy_f32_e32 v59, v63, v59
  14a4: v_mul_legacy_f32_e32 v57, v64, v57
  14a8: v_cmp_eq_f32_e32 vcc, 0, v59
  14ac: v_mul_legacy_f32_e32 v56, v62, v56
  14b0: v_cmp_eq_f32_e64 s[0:1], 0, v57
  14b8: v_cmp_eq_f32_e64 s[2:3], 0, v56
  14c0: s_or_b64 s[0:1], vcc, s[0:1]
  14c4: s_or_b64 s[0:1], s[0:1], s[2:3]
  14c8: s_and_saveexec_b64 s[0:1], s[0:1]
  14cc: s_nop 0
  14d0: s_andn2_b64 s[68:69], s[68:69], exec
  14d4: s_cbranch_scc0 6                                     ; -> L_14f0
  14d8: s_and_b64 exec, s[0:1], s[68:69]
  14dc: s_add_i32 s55, s55, 1
  14e0: s_mov_b64 s[0:1], exec
  14e4: v_cmpx_ge_i32_e32 s55, v58
  14e8: s_andn2_b64 s[68:69], s[68:69], exec
  14ec: s_cbranch_scc1 -346                                  ; -> L_0f88
L_14f0:
  14f0: s_mov_b64 exec, s[64:65]
  14f4: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  14fc: v_add_f32_e32 v37, 0xbc23d70a, v59                   ; 0xbc23d70a=-0.01f
  1504: s_mov_b32 s6, 0x3f814afd                             ; 0x3f814afd=1.010101f
  150c: v_mul_legacy_f32_e64 v38, 0x3f814afd, v37 clamp      ; 0x3f814afd=1.010101f
  1518: v_mad_legacy_f32 v37, -v37, s6, 1.0 clamp
  1520: v_mul_legacy_f32_e32 v39, v51, v38
  1524: v_fmac_f32_e32 v38, 0x3f400000, v37                  ; 0x3f400000=0.75f
  152c: v_mul_legacy_f32_e32 v37, v38, v52
  1530: v_max3_f32 v38, v42, v41, v40
  1538: s_waitcnt lgkmcnt(0)
  153c: s_buffer_load_dwordx8 s[8:15], s[0:3], 0x820
  1544: s_waitcnt lgkmcnt(0)
  1548: v_fma_f32 v51, v38, s8, s12 clamp
  1550: v_fma_f32 v52, v38, s9, s13 clamp
  1558: v_fma_f32 v38, v38, s10, s14 clamp
  1560: v_mul_legacy_f32_e32 v51, 0x3da2f983, v51            ; 0x3da2f983=0.07957747f
  1568: v_mul_legacy_f32_e32 v58, v37, v38
  156c: v_fmac_f32_e32 v51, 0x3ea2f983, v52                  ; 0x3ea2f983=0.3183099f
  1574: v_add_f32_e32 v52, v51, v55
  1578: v_add_f32_e32 v37, v51, v54
  157c: v_fmac_f32_e32 v58, v39, v52
  1580: v_add_f32_e32 v39, 0xbc23d70a, v57                   ; 0xbc23d70a=-0.01f
  1588: v_mad_legacy_f32 v52, -v39, s6, 1.0 clamp
  1590: v_mul_legacy_f32_e64 v39, 0x3f814afd, v39 clamp      ; 0x3f814afd=1.010101f
  159c: v_mul_legacy_f32_e32 v49, v49, v39
  15a0: v_fmac_f32_e32 v39, 0x3f400000, v52                  ; 0x3f400000=0.75f
  15a8: v_mul_legacy_f32_e32 v39, v39, v50
  15ac: v_mul_legacy_f32_e32 v57, v39, v38
  15b0: v_add_f32_e32 v39, 0xbc23d70a, v56                   ; 0xbc23d70a=-0.01f
  15b8: v_fmac_f32_e32 v57, v49, v37
  15bc: v_mad_legacy_f32 v49, -v39, s6, 1.0 clamp
  15c4: v_mul_legacy_f32_e64 v39, 0x3f814afd, v39 clamp      ; 0x3f814afd=1.010101f
  15d0: v_add_f32_e32 v37, v51, v53
  15d4: v_mul_legacy_f32_e32 v47, v47, v39
  15d8: v_fmac_f32_e32 v39, 0x3f400000, v49                  ; 0x3f400000=0.75f
  15e0: v_mul_legacy_f32_e32 v39, v39, v48
  15e4: v_mul_legacy_f32_e32 v59, v39, v38
  15e8: v_fmac_f32_e32 v59, v47, v37
  15ec: s_nop 0
L_15f0:
  15f0: s_mov_b64 exec, s[46:47]
  15f4: v_mul_legacy_f32_e32 v37, 0xbfb8aa3b, v32            ; 0xbfb8aa3b=-1.442695f
  15fc: v_cndmask_b32_e64 v46, 1.0, v46, s[38:39]
  1604: v_add_f32_e32 v36, v32, v36
  1608: s_add_i32 s95, s95, 1
  160c: v_mul_legacy_f32_e32 v38, v37, v45
  1610: v_mul_legacy_f32_e32 v39, v37, v44
  1614: v_mul_legacy_f32_e32 v37, v37, v43
  1618: v_mul_legacy_f32_e32 v46, s51, v46
  161c: v_max_f32_e32 v45, 0x358637bd, v45                   ; 0x358637bd=1e-06f
  1624: v_exp_f32_e32 v38, v38
  1628: v_max_f32_e32 v44, 0x358637bd, v44                   ; 0x358637bd=1e-06f
  1630: v_max_f32_e32 v43, 0x358637bd, v43                   ; 0x358637bd=1e-06f
  1638: v_fma_f32 v42, v58, v42, v46
  1640: v_fma_f32 v41, v57, v41, v46
  1648: v_exp_f32_e32 v39, v39
  164c: v_fma_f32 v40, v59, v40, v46
  1654: v_cmp_gt_f32_e64 s[0:1], v36, v24
  165c: v_exp_f32_e32 v37, v37
  1660: v_sub_f32_e32 v47, 1.0, v38
  1664: v_sub_f32_e32 v48, 1.0, v39
  1668: v_rcp_f32_e32 v45, v45
  166c: v_mul_legacy_f32_e32 v42, v42, v47
  1670: v_sub_f32_e32 v46, 1.0, v37
  1674: v_rcp_f32_e32 v44, v44
  1678: v_mul_legacy_f32_e32 v41, v41, v48
  167c: v_mul_legacy_f32_e32 v40, v40, v46
  1680: v_rcp_f32_e32 v43, v43
  1684: v_mul_legacy_f32_e32 v42, v42, v45
  1688: v_mul_legacy_f32_e32 v41, v41, v44
  168c: v_fmac_f32_e32 v25, v42, v33
  1690: v_mul_legacy_f32_e32 v33, v38, v33
  1694: v_mul_legacy_f32_e32 v40, v40, v43
  1698: v_fmac_f32_e32 v26, v41, v34
  169c: v_mul_legacy_f32_e32 v34, v39, v34
  16a0: v_cmp_ge_f32_e32 vcc, s25, v33
  16a4: v_fmac_f32_e32 v27, v40, v35
  16a8: v_mul_legacy_f32_e32 v35, v37, v35
  16ac: v_cmp_ge_f32_e64 s[2:3], s25, v34
  16b4: v_cmp_ge_f32_e64 s[6:7], s25, v35
  16bc: s_and_b64 s[2:3], vcc, s[2:3]
  16c0: s_and_b64 s[2:3], s[6:7], s[2:3]
  16c4: s_or_b64 s[0:1], s[0:1], s[2:3]
  16c8: s_cmpk_gt_i32 s95, 0x270f
  16cc: s_cselect_b64 s[2:3], exec, 0
  16d0: s_or_b64 s[0:1], s[2:3], s[0:1]
  16d4: s_and_saveexec_b64 s[0:1], s[0:1]
  16d8: s_andn2_b64 s[42:43], s[42:43], exec
  16dc: s_cbranch_scc1 -934                                  ; -> L_0848
L_16e0:
  16e0: s_mov_b64 exec, s[82:83]
  16e4: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  16ec: v_sub_f32_e64 v24, 1.0, s25
  16f4: v_rcp_f32_e32 v24, v24
  16f8: v_and_b32_e32 v28, 0x7fffffff, v24
  1700: v_cmp_class_f32_e64 vcc, v24, 0x204
  170c: s_waitcnt lgkmcnt(0)
  1710: s_buffer_load_dwordx4 s[0:3], s[0:3], 0x904
  1718: v_cndmask_b32_e32 v24, v24, v28, vcc
  171c: v_subrev_f32_e32 v28, s25, v33
  1720: v_mul_legacy_f32_e64 v24, v24, v28 clamp
  1728: s_waitcnt lgkmcnt(0)
  172c: v_sub_f32_e64 v28, 1.0, s2
  1734: v_subrev_f32_e32 v24, s2, v24
  1738: s_mov_b64 s[2:3], exec
  173c: v_rcp_f32_e32 v28, v28
  1740: v_and_b32_e32 v29, 0x7fffffff, v28
  1748: v_cmp_class_f32_e64 vcc, v28, 0x204
  1754: v_cndmask_b32_e32 v28, v28, v29, vcc
  1758: v_mul_legacy_f32_e64 v24, v28, v24 clamp
  1760: v_cmpx_gt_f32_e32 0, v18
  1764: s_cbranch_execz 61                                   ; -> L_185c
  1768: s_load_dwordx4 s[16:19], s[4:5], 0xc0
  1770: s_load_dwordx4 s[28:31], s[4:5], 0x120
  1778: s_load_dwordx4 s[20:23], s[4:5], 0xca0
  1780: s_load_dwordx8 s[8:15], s[76:77], 96
  1788: v_rcp_f32_e64 v18, -v18
  1790: v_sub_f32_e64 v21, 0x3f400000, v16 clamp mul:2       ; 0x3f400000=0.75f
  179c: s_movk_i32 s24, 0x92
  17a0: s_mov_b32 s25, 0xc00000
  17a8: s_mov_b32 s26, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  17b0: s_mov_b32 s27, 0
  17b4: v_mul_legacy_f32_e32 v16, v20, v18
  17b8: v_max_f32_e32 v20, 0, v16
  17bc: s_waitcnt lgkmcnt(0)
  17c0: s_buffer_load_dwordx2 s[32:33], s[28:31], 0x6ec
  17c8: s_buffer_load_dwordx2 s[6:7], s[28:31], 0x6e0
  17d0: v_fmac_f32_e32 v23, v20, v19
  17d4: v_fmac_f32_e32 v22, v20, v17
  17d8: s_waitcnt lgkmcnt(0)
  17dc: v_mov_b32_e32 v17, s33
  17e0: v_fma_f32 v16, s6, v23, s32
  17e8: v_fmac_f32_e32 v17, s7, v22
  17ec: image_sample_lz v[17:19], v[16:17], s[8:15], s[24:27] dmask:0x7 dim:SQ_RSRC_IMG_2D
  17f4: v_nop
  17f8: s_buffer_load_dword s8, s[16:19], 8
  1800: s_buffer_load_dwordx2 s[6:7], s[20:23], 0xa10
  1808: s_waitcnt vmcnt(0)
  180c: v_mul_legacy_f32_e32 v16, v17, v24
  1810: v_mul_legacy_f32_e32 v17, v18, v24
  1814: v_mul_legacy_f32_e32 v18, v19, v24
  1818: s_waitcnt lgkmcnt(0)
  181c: v_fma_f32 v19, v20, s6, s7 clamp
  1824: v_mul_legacy_f32_e32 v16, s8, v16
  1828: v_mul_legacy_f32_e32 v23, s8, v17
  182c: v_mul_legacy_f32_e32 v18, s8, v18
  1830: v_max_f32_e32 v19, 0x3d4ccccd, v19                   ; 0x3d4ccccd=0.05f
  1838: v_mul_legacy_f32_e32 v16, v16, v21
  183c: v_mul_legacy_f32_e32 v17, v23, v21
  1840: v_mul_legacy_f32_e32 v18, v18, v21
  1844: v_mul_legacy_f32_e32 v16, s1, v16
  1848: v_mul_legacy_f32_e32 v17, s1, v17
  184c: v_mul_legacy_f32_e32 v18, s1, v18
  1850: v_mul_legacy_f32_e32 v16, v16, v19
  1854: v_mul_legacy_f32_e32 v17, v17, v19
  1858: v_mul_legacy_f32_e32 v18, v18, v19
L_185c:
  185c: s_andn2_b64 exec, s[2:3], exec
  1860: s_cbranch_execz 42                                   ; -> L_190c
  1864: v_fmac_f32_e64 v21, |v18|, |v18|
  186c: s_load_dwordx8 s[8:15], s[4:5], 0x4e0
  1874: v_mov_b32_e32 v22, 4.0
  1878: s_mov_b32 s16, 0
  187c: s_mov_b32 s17, 0xc00000
  1884: v_rsq_f32_e32 v20, v21
  1888: s_mov_b32 s18, 0x18500000                            ; 0x18500000=f16(0,0.0021057)
  1890: s_mov_b32 s19, 0
  1894: v_fma_f32 v18, |v18|, v20, 1.0
  189c: v_rcp_f32_e32 v18, v18
  18a0: v_mul_legacy_f32_e32 v18, v20, v18
  18a4: v_mul_legacy_f32_e32 v19, v19, v18
  18a8: v_mul_legacy_f32_e32 v17, v17, v18
  18ac: v_fma_f32 v20, v19, 0.5, 0.5
  18b4: v_fma_f32 v21, v17, 0.5, 0.5
  18bc: s_waitcnt lgkmcnt(0)
  18c0: image_sample_l v[17:19], v[20:22], s[8:15], s[16:19] dmask:0x7 dim:SQ_RSRC_IMG_2D
  18c8: v_nop
  18cc: s_load_dwordx4 s[8:11], s[4:5], 0xc0
  18d4: s_waitcnt lgkmcnt(0)
  18d8: s_buffer_load_dword s1, s[8:11], 8
  18e0: s_waitcnt vmcnt(0)
  18e4: v_mul_legacy_f32_e32 v16, v17, v24
  18e8: v_mul_legacy_f32_e32 v17, v18, v24
  18ec: v_mul_legacy_f32_e32 v18, v19, v24
  18f0: s_waitcnt lgkmcnt(0)
  18f4: v_mul_legacy_f32_e32 v16, s1, v16
  18f8: v_mul_legacy_f32_e32 v17, s1, v17
  18fc: v_mul_legacy_f32_e32 v18, s1, v18
  1900: v_mul_legacy_f32_e32 v16, s0, v16
  1904: v_mul_legacy_f32_e32 v17, s0, v17
  1908: v_mul_legacy_f32_e32 v18, s0, v18
L_190c:
  190c: s_mov_b64 exec, s[2:3]
  1910: v_add_f32_e32 v23, v16, v25
  1914: v_add_f32_e32 v22, v17, v26
  1918: v_add_f32_e32 v24, v18, v27
L_191c:
  191c: s_mov_b64 exec, s[78:79]
  1920: v_lshl_add_u32 v16, v0, 2, v1
  1928: s_waitcnt vmcnt(0)
  192c: v_cmp_lt_f32_e64 s[2:3], 0, v10
  1934: v_cmp_lt_f32_e64 s[6:7], 0, v9
  193c: v_mov_b32_e32 v19, 0
  1940: v_cmp_lt_f32_e32 vcc, 0, v11
  1944: v_lshl_add_u32 v16, v16, 2, v2
  194c: v_cmp_lt_f32_e64 s[0:1], 0, v12
  1954: s_or_b64 s[2:3], s[6:7], s[2:3]
  1958: v_mov_b32_e32 v18, v19
  195c: v_mov_b32_e32 v21, v19
  1960: v_lshlrev_b32_e32 v17, 2, v16
  1964: v_mov_b32_e32 v20, v19
  1968: s_or_b64 s[2:3], vcc, s[2:3]
  196c: s_or_b64 s[0:1], s[0:1], s[2:3]
  1970: v_lshl_add_u32 v25, v16, 3, v17
  1978: v_mov_b32_e32 v17, v19
  197c: v_mov_b32_e32 v16, v19
  1980: ds_write_b32 v25, v24 offset:8
  1988: ds_write2_b32 v25, v23, v22 offset1:1
  1990: s_waitcnt lgkmcnt(0)
  1994: s_and_saveexec_b64 s[6:7], s[0:1]
  1998: s_cbranch_execz 0x102                                ; -> L_1da4
  199c: v_cmp_eq_u32_e32 vcc, v13, v3
  19a0: v_cmp_eq_u32_e64 s[0:1], v14, v4
  19a8: v_cmp_eq_u32_e64 s[2:3], v15, v5
  19b0: s_and_b64 s[0:1], vcc, s[0:1]
  19b4: s_and_b64 s[0:1], s[0:1], s[2:3]
  19b8: s_and_saveexec_b64 s[16:17], s[0:1]
  19bc: s_cbranch_execz 0x74                                 ; -> L_1b90
  19c0: v_or_b32_e32 v13, 1, v0
  19c4: v_lshlrev_b32_e32 v0, 2, v0
  19c8: v_and_b32_e32 v19, -2, v2
  19cc: v_or_b32_e32 v16, 1, v1
  19d0: v_or_b32_e32 v2, 1, v2
  19d4: v_lshlrev_b32_e32 v15, 2, v13
  19d8: v_and_b32_e32 v13, -2, v1
  19dc: v_and_b32_e32 v23, -8, v0
  19e0: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  19e8: v_add_lshl_u32 v1, v13, v15, 2
  19f0: v_add_lshl_u32 v13, v13, v23, 2
  19f8: v_add_lshl_u32 v17, v16, v23, 2
  1a00: v_add_nc_u32_e32 v14, v19, v1
  1a04: v_add_nc_u32_e32 v0, v19, v13
  1a08: v_add_nc_u32_e32 v18, v19, v17
  1a0c: v_add_nc_u32_e32 v22, v2, v13
  1a10: v_add_nc_u32_e32 v26, v2, v17
  1a14: v_lshlrev_b32_e32 v20, 2, v14
  1a18: v_lshlrev_b32_e32 v21, 2, v0
  1a1c: v_lshlrev_b32_e32 v13, 2, v18
  1a20: v_lshlrev_b32_e32 v23, 2, v22
  1a24: v_lshl_add_u32 v21, v0, 3, v21
  1a2c: v_lshl_add_u32 v0, v14, 3, v20
  1a34: v_add_nc_u32_e32 v20, v2, v1
  1a38: v_lshl_add_u32 v18, v18, 3, v13
  1a40: v_lshl_add_u32 v17, v22, 3, v23
  1a48: s_waitcnt lgkmcnt(0)
  1a4c: s_buffer_load_dword s0, s[0:3], 0x900
  1a54: ds_read_b32 v24, v0 offset:8
  1a5c: ds_read2_b32 v[0:1], v0 offset1:1
  1a64: ds_read2_b32 v[13:14], v21 offset1:1
  1a6c: ds_read_b32 v25, v21 offset:8
  1a74: v_add_lshl_u32 v21, v16, v15, 2
  1a7c: v_lshlrev_b32_e32 v22, 2, v20
  1a80: ds_read2_b32 v[15:16], v18 offset1:1
  1a88: ds_read_b32 v23, v18 offset:8
  1a90: ds_read_b32 v27, v17 offset:8
  1a98: v_add_nc_u32_e32 v2, v2, v21
  1a9c: v_lshl_add_u32 v22, v20, 3, v22
  1aa4: v_lshlrev_b32_e32 v20, 2, v26
  1aa8: ds_read2_b32 v[17:18], v17 offset1:1
  1ab0: v_add_nc_u32_e32 v28, v19, v21
  1ab4: v_lshl_add_u32 v21, v26, 3, v20
  1abc: v_lshlrev_b32_e32 v26, 2, v2
  1ac0: ds_read2_b32 v[19:20], v22 offset1:1
  1ac8: ds_read_b32 v29, v22 offset:8
  1ad0: ds_read_b32 v30, v21 offset:8
  1ad8: v_lshl_add_u32 v2, v2, 3, v26
  1ae0: s_waitcnt lgkmcnt(0)
  1ae4: v_add_f32_e32 v13, v0, v13
  1ae8: v_add_f32_e32 v14, v1, v14
  1aec: v_add_f32_e32 v24, v24, v25
  1af0: v_lshlrev_b32_e32 v26, 2, v28
  1af4: ds_read2_b32 v[21:22], v21 offset1:1
  1afc: ds_read2_b32 v[0:1], v2 offset1:1
  1b04: v_add_f32_e32 v15, v13, v15
  1b08: v_add_f32_e32 v23, v24, v23
  1b0c: v_add_f32_e32 v16, v14, v16
  1b10: v_lshl_add_u32 v25, v28, 3, v26
  1b18: ds_read_b32 v2, v2 offset:8
  1b20: v_add_f32_e32 v15, v15, v17
  1b24: v_add_f32_e32 v23, v23, v27
  1b28: v_add_f32_e32 v18, v16, v18
  1b2c: ds_read_b32 v24, v25 offset:8
  1b34: ds_read2_b32 v[13:14], v25 offset1:1
  1b3c: v_add_f32_e32 v15, v15, v19
  1b40: v_add_f32_e32 v17, v23, v29
  1b44: v_add_f32_e32 v16, v18, v20
  1b48: v_cvt_f32_u32_e32 v18, s0
  1b4c: v_add_f32_e32 v17, v17, v30
  1b50: s_waitcnt lgkmcnt(4)
  1b54: v_add_f32_e32 v15, v15, v21
  1b58: v_add_f32_e32 v16, v16, v22
  1b5c: v_rcp_iflag_f32_e32 v19, v18
  1b60: s_waitcnt lgkmcnt(3)
  1b64: v_add_f32_e32 v0, v15, v0
  1b68: s_waitcnt lgkmcnt(2)
  1b6c: v_add_f32_e32 v2, v17, v2
  1b70: v_add_f32_e32 v1, v16, v1
  1b74: s_waitcnt lgkmcnt(0)
  1b78: v_add_f32_e32 v0, v0, v13
  1b7c: v_add_f32_e32 v1, v1, v14
  1b80: v_add_f32_e32 v2, v2, v24
  1b84: v_mul_legacy_f32_e32 v18, v0, v19
  1b88: v_mul_legacy_f32_e32 v17, v1, v19
  1b8c: v_mul_legacy_f32_e32 v16, v2, v19
L_1b90:
  1b90: s_andn2_b64 exec, s[16:17], exec
  1b94: s_cbranch_execz 13                                   ; -> L_1bcc
  1b98: s_load_dwordx8 s[8:15], s[76:77], 64
  1ba0: s_load_dwordx4 s[0:3], s[4:5], 0xc0
  1ba8: s_waitcnt lgkmcnt(0)
  1bac: image_load v[0:2], v[3:5], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_3D unorm
  1bb4: s_buffer_load_dword s0, s[0:3], 8
  1bbc: s_waitcnt vmcnt(0), lgkmcnt(0)
  1bc0: v_mul_legacy_f32_e32 v18, s0, v0
  1bc4: v_mul_legacy_f32_e32 v17, s0, v1
  1bc8: v_mul_legacy_f32_e32 v16, s0, v2
L_1bcc:
  1bcc: s_mov_b64 exec, s[16:17]
  1bd0: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  1bd8: s_waitcnt lgkmcnt(0)
  1bdc: s_buffer_load_dword s16, s[0:3], 0x8f0
  1be4: s_waitcnt lgkmcnt(0)
  1be8: s_mov_b32 null, 0
  1bec: v_cmp_le_f32_e64 s[0:1], s16, 0
  1bf4: s_and_b64 vcc, exec, s[0:1]
  1bf8: s_cbranch_vccnz 19                                   ; -> L_1c48
  1bfc: s_load_dwordx8 s[8:15], s[76:77], 64
  1c04: s_load_dwordx4 s[0:3], s[4:5], 0xc0
  1c0c: s_waitcnt lgkmcnt(0)
  1c10: image_load v[13:15], v[3:5], s[8:15] dmask:0x7 dim:SQ_RSRC_IMG_3D unorm
  1c18: s_buffer_load_dword s0, s[0:3], 8
  1c20: s_waitcnt vmcnt(0), lgkmcnt(0)
  1c24: v_fma_f32 v0, s0, v13, -v18
  1c2c: v_fma_f32 v19, s0, v14, -v17
  1c34: v_fma_f32 v2, s0, v15, -v16
  1c3c: v_fmac_f32_e32 v18, s16, v0
  1c40: v_fmac_f32_e32 v17, s16, v19
  1c44: v_fmac_f32_e32 v16, s16, v2
L_1c48:
  1c48: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  1c50: v_mov_b32_e32 v0, 0
  1c54: s_waitcnt lgkmcnt(0)
  1c58: s_buffer_load_dword s0, s[0:3], 0xa1c
  1c60: s_waitcnt lgkmcnt(0)
  1c64: s_min_u32 s8, s0, 16
  1c68: s_cmp_eq_u32 s8, 0
  1c6c: s_cbranch_scc1 65                                    ; -> L_1d74
  1c70: s_load_dwordx4 s[0:3], s[4:5], 0x160
  1c78: v_max3_f32 v11, v9, v10, v11
  1c80: v_mov_b32_e32 v0, 0
  1c84: s_mov_b32 s11, 0
  1c88: s_mov_b32 s9, 0xc37f0006                             ; 0xc37f0006=-255.0001f
  1c90: v_max_f32_e32 v2, v11, v12
  1c94: v_mul_legacy_f32_e32 v9, 0xbcec5f03, v2              ; 0xbcec5f03=-0.0288539f
  1c9c: s_waitcnt lgkmcnt(0)
  1ca0: s_buffer_load_dwordx4 s[0:3], s[0:3], 72
  1ca8: s_waitcnt lgkmcnt(0)
  1cac: v_mul_legacy_f32_e64 v1, 0x3f372474, s1              ; 0x3f372474=0.7154f
  1cb8: v_fmac_f32_e64 v1, 0x3e59999a, s0                    ; 0x3e59999a=0.2125f
  1cc4: v_fmac_f32_e64 v1, 0x3d93a92a, s2                    ; 0x3d93a92a=0.0721f
L_1cd0:
  1cd0: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  1cd8: s_add_i32 s10, s11, 85
  1ce0: s_add_i32 s11, s11, 1
  1ce4: s_lshl_b32 s10, s10, 4
  1ce8: s_cmp_ge_u32 s11, s8
  1cec: s_waitcnt lgkmcnt(0)
  1cf0: s_buffer_load_dwordx4 s[0:3], s[0:3], s10
  1cf8: s_waitcnt lgkmcnt(0)
  1cfc: v_fma_mix_f32 v10, v7, 1.0, -s0 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  1d04: v_fma_mix_f32 v11, v6, 1.0, -s0 op_sel_hi:[0,0,1]
  1d0c: v_subrev_f32_e32 v12, s1, v8
  1d10: v_fma_f32 v13, v1, s3, s3
  1d18: v_mul_legacy_f32_e32 v10, v10, v10
  1d1c: v_mul_legacy_f32_e32 v13, v13, v2
  1d20: v_fmac_f32_e32 v10, v11, v11
  1d24: v_fmac_f32_e32 v10, v12, v12
  1d28: v_add_f32_e32 v11, 0x42480000, v10                   ; 0x42480000=50f
  1d30: v_sqrt_f32_e32 v10, v10
  1d34: v_fma_f32 v11, -v11, s2, 1.0 clamp
  1d3c: v_fma_f32 v12, v11, s9, 0x43800003                   ; 0x43800003=256.0001f
  1d48: v_mul_legacy_f32_e32 v10, v9, v10
  1d4c: v_max_f32_e32 v12, 0x3c23d70a, v12                   ; 0x3c23d70a=0.01f
  1d54: v_exp_f32_e32 v10, v10
  1d58: v_rcp_f32_e32 v12, v12
  1d5c: v_mul_legacy_f32_e32 v11, v11, v12
  1d60: v_mul_legacy_f32_e32 v11, v13, v11
  1d64: v_mul_legacy_f32_e32 v11, 0x3d2eec39, v11            ; 0x3d2eec39=0.04270575f
  1d6c: v_fmac_f32_e32 v0, v11, v10
  1d70: s_cbranch_scc0 -41                                   ; -> L_1cd0
L_1d74:
  1d74: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  1d7c: s_waitcnt lgkmcnt(0)
  1d80: s_buffer_load_dwordx4 s[0:3], s[0:3], 0x540
  1d88: s_waitcnt lgkmcnt(0)
  1d8c: v_fma_f32 v21, s0, v0, v18
  1d94: v_fma_f32 v20, s1, v0, v17
  1d9c: v_fma_f32 v19, s2, v0, v16
L_1da4:
  1da4: s_mov_b64 exec, s[6:7]
  1da8: s_load_dwordx4 s[0:3], s[4:5], 0xca0
  1db0: s_waitcnt lgkmcnt(0)
  1db4: s_buffer_load_dword s0, s[0:3], 0x96c
  1dbc: s_waitcnt lgkmcnt(0)
  1dc0: s_and_b32 s0, s0, 32
  1dc4: s_cmp_eq_u32 s0, 0
  1dc8: s_cbranch_scc0 19                                    ; -> L_1e18
  1dcc: s_load_dwordx4 s[8:11], s[4:5], 0xc0
  1dd4: s_load_dwordx8 s[0:7], s[76:77], 0x80
  1ddc: v_mov_b32_e32 v9, 0
  1de0: v_mov_b32_e32 v13, 0
  1de4: s_waitcnt lgkmcnt(0)
  1de8: s_buffer_load_dword s16, s[8:11], 12
  1df0: s_load_dwordx8 s[8:15], s[76:77], 0xc0
  1df8: s_waitcnt lgkmcnt(0)
  1dfc: v_mul_legacy_f32_e32 v6, s16, v18
  1e00: v_mul_legacy_f32_e32 v7, s16, v17
  1e04: v_mul_legacy_f32_e32 v8, s16, v16
  1e08: v_mul_legacy_f32_e32 v10, s16, v21
  1e0c: v_mul_legacy_f32_e32 v11, s16, v20
  1e10: v_mul_legacy_f32_e32 v12, s16, v19
  1e14: s_branch 82                                          ; -> L_1f60
L_1e18:
  1e18: s_load_dwordx4 s[8:11], s[4:5], 0xc0
  1e20: s_load_dwordx8 s[0:7], s[76:77], 0xa0
  1e28: s_brev_b32 s16, 8
  1e2c: s_waitcnt lgkmcnt(0)
  1e30: s_buffer_load_dword s8, s[8:11], 12
  1e38: s_waitcnt lgkmcnt(0)
  1e3c: v_mul_legacy_f32_e32 v0, s8, v18
  1e40: v_mul_legacy_f32_e32 v1, s8, v17
  1e44: v_mul_legacy_f32_e32 v6, s8, v20
  1e48: v_mul_legacy_f32_e32 v2, s8, v21
  1e4c: v_mul_legacy_f32_e32 v7, s8, v19
  1e50: v_mul_legacy_f32_e32 v8, s8, v16
  1e54: v_med3_f32 v1, v1, 0, 0x477f8000                     ; 0x477f8000=65408f
  1e60: v_med3_f32 v0, v0, 0, 0x477f8000                     ; 0x477f8000=65408f
  1e6c: v_med3_f32 v6, v6, 0, 0x477f8000                     ; 0x477f8000=65408f
  1e78: v_med3_f32 v11, v2, 0, 0x477f8000                    ; 0x477f8000=65408f
  1e84: v_med3_f32 v8, v8, 0, 0x477f8000                     ; 0x477f8000=65408f
  1e90: v_med3_f32 v7, v7, 0, 0x477f8000                     ; 0x477f8000=65408f
  1e9c: v_max3_f32 v9, 0x37800000, v0, v1                    ; 0x37800000=1.525879e-05f
  1ea8: s_load_dwordx8 s[8:15], s[76:77], 0xe0
  1eb0: v_max3_f32 v10, 0x37800000, v11, v6                  ; 0x37800000=1.525879e-05f
  1ebc: v_max_f32_e32 v9, v9, v8
  1ec0: v_max_f32_e32 v10, v10, v7
  1ec4: v_add_nc_u32_e32 v9, 0x7804000, v9
  1ecc: v_add_nc_u32_e32 v10, 0x7804000, v10
  1ed4: v_and_b32_e32 v15, 0x7f800000, v9
  1edc: v_and_b32_e32 v13, 0x7f800000, v10
  1ee4: v_add_f32_e32 v1, v15, v1
  1ee8: v_add_f32_e32 v0, v15, v0
  1eec: v_add_f32_e32 v2, v13, v11
  1ef0: v_add_f32_e32 v6, v13, v6
  1ef4: v_lshl_add_u32 v11, v15, 4, s16
  1efc: v_add_f32_e32 v8, v15, v8
  1f00: v_lshl_add_u32 v9, v13, 4, s16
  1f08: v_add_f32_e32 v7, v13, v7
  1f0c: v_and_b32_e32 v2, 0x1ff, v2
  1f14: v_and_b32_e32 v0, 0x1ff, v0
  1f1c: v_lshl_or_b32 v11, v8, 18, v11
  1f24: v_lshlrev_b32_e32 v1, 9, v1
  1f28: v_lshl_or_b32 v7, v7, 18, v9
  1f30: v_lshlrev_b32_e32 v9, 9, v6
  1f34: v_or3_b32 v6, v11, v1, v0
  1f3c: v_or3_b32 v10, v7, v9, v2
  1f44: v_mov_b32_e32 v9, v6
  1f48: v_mov_b32_e32 v8, v6
  1f4c: v_mov_b32_e32 v13, v10
  1f50: v_mov_b32_e32 v12, v10
  1f54: v_mov_b32_e32 v11, v10
  1f58: v_mov_b32_e32 v7, v6
  1f5c: s_nop 0
L_1f60:
  1f60: image_store v[6:9], v[3:5], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  1f68: s_waitcnt lgkmcnt(0)
  1f6c: image_store v[10:13], v[3:5], s[8:15] dmask:0xf dim:SQ_RSRC_IMG_3D unorm
  1f74: s_endpgm
