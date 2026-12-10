; ============================================================================
; SHADER: vfx_proj_decal_trail:CS_UpdateProjDecalTrails_1eec4017_Wrapped
; STAGE:  CS | WAVE: 64 | CODE: 0x168..0x4ffc (20116B, header) | INSNS: 4129 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (19 entries):
;   sampler root=immediate_sampler slot= 9 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x010 ( 16) reg=  4 stride=48 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x088 (136) reg=215 stride=420 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x138 (312) reg=214 stride=384 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x140 (320) reg=212 stride=1472 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=222 stride=120 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=217 stride=16 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=216 stride=4 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=218 stride=40 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=219 stride=284 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=220 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 15 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 29 stride=4 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg= 16 stride=1 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg= 26 stride=32 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg= 28 stride=200 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg= 27 stride=32 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg= 17 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg= 18 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=18 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=16 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=15 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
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
;   slot=16 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=17 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=22 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=225 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=4 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=226 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=211 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=64 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=48 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=110 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=219 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=220 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=15 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=29 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=222 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=217 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=216 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=218 tbl_off=0x018
;   slot= 0 type=resource_heap  sgpr=s6..s6 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s48, s5
  0008: s_mov_b32 s49, 0
  000c: v_lshl_add_u32 v0, s7, 6, v0
  0014: s_load_dwordx4 s[16:19], s[48:49], 0x140
  001c: s_waitcnt lgkmcnt(0)
  0020: buffer_load_dword v23, v0, s[16:19], 0 idxen
  0028: s_waitcnt vmcnt(0)
  002c: v_and_b32_e32 v1, 1, v23
  0030: v_cmpx_eq_u32_e32 1, v1
  0034: s_cbranch_execz 0x1396                               ; -> L_4e90
  0038: s_nop 0
  003c: s_nop 0
  0040: s_nop 0
  0044: buffer_load_dword v7, v0, s[16:19], 0 idxen offset:8
  004c: buffer_load_dword v1, v0, s[16:19], 0 idxen offset:24
  0054: s_mov_b32 s5, 0
  0058: s_load_dwordx4 s[20:23], s[48:49], 0x80
  0060: s_load_dwordx4 s[40:43], s[4:5], 0x500
  0068: s_load_dwordx4 s[32:35], s[48:49], null
  0070: buffer_load_dword v16, v0, s[16:19], 0 idxen offset:12
  0078: buffer_load_dword v15, v0, s[16:19], 0 idxen offset:16
  0080: buffer_load_dword v28, v0, s[16:19], 0 idxen offset:96
  0088: buffer_load_dword v29, v0, s[16:19], 0 idxen offset:100
  0090: buffer_load_dword v10, v0, s[16:19], 0 idxen offset:104
  0098: buffer_load_dword v22, v0, s[16:19], 0 idxen offset:108
  00a0: buffer_load_dword v30, v0, s[16:19], 0 idxen offset:28
  00a8: buffer_load_dword v4, v0, s[16:19], 0 idxen offset:112
  00b0: s_load_dwordx4 s[0:3], s[48:49], 0x1a0
  00b8: s_load_dwordx4 s[24:27], s[48:49], 32
  00c0: s_mov_b32 s7, 0
  00c4: s_waitcnt lgkmcnt(0)
  00c8: s_buffer_load_dword s62, s[0:3], 4
  00d0: s_load_dwordx4 s[36:39], s[48:49], 64
  00d8: s_load_dwordx4 s[12:15], s[4:5], 0x220
  00e0: s_mov_b64 s[0:1], exec
  00e4: s_waitcnt vmcnt(9)
  00e8: buffer_load_dword v17, v7, s[20:23], 0 idxen
  00f0: s_waitcnt vmcnt(9)
  00f4: v_and_b32_e32 v31, 0xffff, v1
  00fc: buffer_load_dword v18, v31, s[40:43], 0 idxen offset:172
  0104: s_waitcnt vmcnt(5), lgkmcnt(0)
  0108: v_add_f32_e32 v11, s62, v10
  010c: buffer_store_dword v11, v0, s[16:19], 0 idxen offset:104
  0114: s_waitcnt vmcnt(1)
  0118: v_and_b32_e32 v17, 1, v17
  011c: s_waitcnt vmcnt(0)
  0120: v_add_nc_u32_sdwa v27, v18, v1 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  0128: buffer_load_dwordx3 v[1:3], v0, s[16:19], 0 idxen offset:140
  0130: buffer_load_dword v5, v0, s[16:19], 0 idxen offset:164
  0138: buffer_load_dword v6, v0, s[16:19], 0 idxen offset:168
  0140: buffer_load_dwordx2 v[25:26], v0, s[16:19], 0 idxen offset:180
  0148: buffer_load_dwordx3 v[12:14], v0, s[16:19], 0 idxen offset:188
  0150: buffer_load_dword v9, v27, s[32:35], 0 idxen offset:8
  0158: v_cmpx_eq_u32_e32 0, v17
  015c: v_mov_b32_e32 v17, 0
  0160: s_mov_b64 s[2:3], exec
  0164: v_cmpx_lt_f32_e32 v11, v22
  0168: v_mov_b32_e32 v17, -1
  016c: s_mov_b64 exec, s[2:3]
  0170: s_andn2_b64 exec, s[0:1], exec
  0174: s_cbranch_execz 25                                   ; -> L_01dc
  0178: s_mov_b64 s[2:3], exec
  017c: v_cmpx_eq_u32_e32 -1, v30
  0180: v_mov_b32_e32 v17, -1
  0184: s_andn2_b64 exec, s[2:3], exec
  0188: s_cbranch_execz 20                                   ; -> L_01dc
  018c: buffer_load_dword v17, v30, s[36:39], 0 idxen
  0194: v_mov_b32_e32 v19, 0
  0198: s_mov_b64 s[8:9], exec
  019c: s_waitcnt vmcnt(0)
  01a0: v_cmpx_ne_u32_e32 -1, v17
  01a4: s_cbranch_execz 8                                    ; -> L_01c8
  01a8: s_nop 0
  01ac: s_nop 0
  01b0: s_nop 0
  01b4: buffer_load_dword v17, v17, s[12:15], 0 idxen offset:180
  01bc: s_waitcnt vmcnt(0)
  01c0: v_cvt_f32_f16_sdwa v19, v17 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
L_01c8:
  01c8: s_mov_b64 exec, s[8:9]
  01cc: v_mov_b32_e32 v17, 0
  01d0: s_mov_b64 s[8:9], exec
  01d4: v_cmpx_lt_f32_e32 0, v19
  01d8: v_mov_b32_e32 v17, -1
L_01dc:
  01dc: s_mov_b64 exec, s[0:1]
  01e0: v_mov_b32_e32 v32, 0
  01e4: s_mov_b64 s[50:51], exec
  01e8: v_cmpx_eq_u32_e32 -1, v17
  01ec: s_cbranch_execz 0x129e                               ; -> L_4c68
  01f0: s_load_dwordx4 s[8:11], s[48:49], 0x120
  01f8: s_load_dwordx4 s[0:3], s[48:49], 96
  0200: s_waitcnt lgkmcnt(0)
  0204: buffer_load_dword v17, v16, s[8:11], 0 idxen offset:16
  020c: buffer_load_dword v16, v16, s[8:11], 0 idxen offset:4
  0214: s_waitcnt vmcnt(1)
  0218: buffer_load_dword v19, v17, s[0:3], 0 idxen offset:36
  0220: v_nop
  0224: s_mov_b64 s[8:9], exec
  0228: s_waitcnt vmcnt(0)
  022c: v_cmpx_le_f32_e32 v16, v19
  0230: s_cbranch_execz 10                                   ; -> L_025c
  0234: s_nop 0
  0238: s_nop 0
  023c: s_nop 0
  0240: buffer_load_dword v19, v17, s[0:3], 0 idxen offset:32
  0248: v_or_b32_e32 v17, 2, v23
  024c: s_waitcnt vmcnt(0)
  0250: v_fmac_f32_e32 v4, s62, v19
  0254: v_cmp_lt_f32_e32 vcc, 0, v4
  0258: v_cndmask_b32_e32 v23, v23, v17, vcc
L_025c:
  025c: s_mov_b64 exec, s[8:9]
  0260: s_nop 0
  0264: s_nop 0
  0268: buffer_load_dword v19, v9, s[24:27], 0 idxen
  0270: s_load_dwordx4 s[8:11], s[48:49], 0x160
  0278: buffer_load_dword v34, v31, s[40:43], 0 idxen offset:188
  0280: buffer_load_dword v24, v27, s[32:35], 0 idxen offset:20
  0288: v_lshrrev_b32_e32 v36, 5, v15
  028c: v_and_b32_e32 v20, -3, v23
  0290: buffer_load_dword v32, v31, s[40:43], 0 idxen offset:184
  0298: s_load_dwordx4 s[28:31], s[4:5], 64
  02a0: v_mov_b32_e32 v35, 0.5
  02a4: s_waitcnt vmcnt(3)
  02a8: v_fma_f32 v16, v19, -s62, v4
  02b0: s_waitcnt vmcnt(2)
  02b4: v_cmp_lt_f32_e64 s[0:1], 0xff7fffff, v34
  02c0: s_waitcnt vmcnt(1)
  02c4: v_cmp_ne_u32_e32 vcc, -1, v24
  02c8: v_max_f32_e32 v19, 0, v16
  02cc: buffer_load_dwordx3 v[15:17], v31, s[40:43], 0 idxen offset:32
  02d4: s_and_b64 s[2:3], s[0:1], vcc
  02d8: buffer_store_dword v19, v0, s[16:19], 0 idxen offset:112
  02e0: s_waitcnt lgkmcnt(0)
  02e4: buffer_load_dwordx2 v[52:53], v36, s[8:11], 0 idxen offset:4
  02ec: v_cmp_ge_f32_e64 s[0:1], 0, v19
  02f4: v_cndmask_b32_e64 v8, v23, v20, s[0:1]
  02fc: s_waitcnt vmcnt(0)
  0300: v_add_nc_u32_sdwa v33, v52, v18 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_0 src1_sel:DWORD
  0308: buffer_load_dwordx3 v[21:23], v31, s[40:43], 0 idxen
  0310: buffer_load_dwordx3 v[18:20], v31, s[40:43], 0 idxen offset:16
  0318: s_and_saveexec_b64 s[52:53], s[2:3]
  031c: s_cbranch_execz 0x851                                ; -> L_2464
  0320: buffer_load_dwordx3 v[35:37], v36, s[8:11], 0 idxen offset:12
  0328: buffer_load_dword v56, v33, s[32:35], 0 idxen
  0330: buffer_load_dword v38, v33, s[32:35], 0 idxen offset:20
  0338: buffer_load_dword v51, v33, s[32:35], 0 idxen offset:56
  0340: buffer_load_dword v39, v33, s[32:35], 0 idxen offset:60
  0348: buffer_load_dword v49, v33, s[32:35], 0 idxen offset:64
  0350: buffer_load_dword v50, v33, s[32:35], 0 idxen offset:68
  0358: buffer_load_dword v45, v33, s[32:35], 0 idxen offset:88
  0360: buffer_load_dword v46, v33, s[32:35], 0 idxen offset:92
  0368: buffer_load_dword v40, v33, s[32:35], 0 idxen offset:96
  0370: buffer_load_dword v41, v33, s[32:35], 0 idxen offset:100
  0378: buffer_load_dword v48, v33, s[32:35], 0 idxen offset:104
  0380: buffer_load_dword v47, v33, s[32:35], 0 idxen offset:108
  0388: buffer_load_dword v44, v33, s[32:35], 0 idxen offset:112
  0390: buffer_load_dword v43, v33, s[32:35], 0 idxen offset:116
  0398: v_mov_b32_e32 v60, 0
  039c: v_lshrrev_b32_e32 v52, 16, v52
  03a0: v_and_b32_e32 v55, 0xffff, v53
  03a8: v_lshrrev_b32_e32 v42, 16, v53
  03ac: v_mov_b32_e32 v53, v60
  03b0: s_waitcnt vmcnt(13)
  03b4: v_and_b32_e32 v54, 12, v56
  03b8: s_waitcnt vmcnt(10)
  03bc: v_lshlrev_b32_e32 v39, 5, v39
  03c0: v_cmp_eq_u32_e64 s[0:1], 12, v54
  03c8: v_mov_b32_e32 v54, v60
  03cc: s_and_saveexec_b64 s[2:3], s[0:1]
  03d0: s_cbranch_execz 23                                   ; -> L_0430
  03d4: v_lshlrev_b32_e32 v53, 5, v51
  03d8: s_mov_b64 s[44:45], exec
  03dc: s_mov_b64 s[46:47], exec
L_03e0:
  03e0: v_readfirstlane_b32 s8, v53
  03e4: v_cmpx_eq_u32_e32 s8, v53
  03e8: s_load_dwordx4 s[8:11], s[6:7], s8
  03f0: s_waitcnt lgkmcnt(0)
  03f4: s_nop 0
  03f8: s_nop 0
  03fc: s_nop 0
  0400: buffer_load_dword v57, off, s[8:11], 0
  0408: s_andn2_wrexec_b64 s[46:47], s[46:47]
  040c: s_cbranch_execnz -12                                 ; -> L_03e0
  0410: s_mov_b64 exec, s[44:45]
  0414: s_waitcnt vmcnt(0)
  0418: v_bfe_u32 v60, v57, 30, 1
  0420: v_bfe_u32 v54, v57, 29, 1
  0428: v_bfe_u32 v53, v57, 17, 12
L_0430:
  0430: s_mov_b64 exec, s[2:3]
  0434: s_waitcnt vmcnt(8)
  0438: v_mul_lo_u32 v57, v50, v52
  0440: v_and_b32_e32 v56, 1, v56
  0444: v_cmp_eq_u32_e64 s[2:3], 0, v56
  044c: v_add_nc_u32_e32 v59, v57, v49
  0450: s_and_saveexec_b64 s[44:45], s[2:3]
  0454: s_cbranch_execz 15                                   ; -> L_0494
  0458: s_mov_b64 s[46:47], exec
  045c: s_mov_b64 s[54:55], exec
L_0460:
  0460: v_readfirstlane_b32 s8, v39
  0464: v_cmpx_eq_u32_e32 s8, v39
  0468: s_load_dwordx4 s[8:11], s[6:7], s8
  0470: s_waitcnt lgkmcnt(0)
  0474: s_nop 0
  0478: s_nop 0
  047c: s_nop 0
  0480: buffer_load_dwordx3 v[56:58], v59, s[8:11], 0 offen
  0488: s_andn2_wrexec_b64 s[54:55], s[54:55]
  048c: s_cbranch_execnz -12                                 ; -> L_0460
  0490: s_mov_b64 exec, s[46:47]
L_0494:
  0494: s_andn2_b64 exec, s[44:45], exec
  0498: s_cbranch_execz 75                                   ; -> L_05c8
  049c: s_mov_b64 s[46:47], exec
  04a0: s_mov_b64 s[54:55], exec
  04a4: s_nop 0
L_04a8:
  04a8: v_readfirstlane_b32 s8, v39
  04ac: v_cmpx_eq_u32_e32 s8, v39
  04b0: s_load_dwordx4 s[8:11], s[6:7], s8
  04b8: s_waitcnt lgkmcnt(0)
  04bc: s_nop 0
  04c0: s_nop 0
  04c4: s_nop 0
  04c8: buffer_load_dwordx4 v[61:64], off, s[8:11], 0 offset:96
  04d0: s_andn2_wrexec_b64 s[54:55], s[54:55]
  04d4: s_cbranch_execnz -12                                 ; -> L_04a8
  04d8: s_mov_b64 exec, s[46:47]
  04dc: s_mov_b64 s[46:47], exec
  04e0: s_mov_b64 s[54:55], exec
  04e4: s_nop 0
L_04e8:
  04e8: v_readfirstlane_b32 s8, v39
  04ec: v_cmpx_eq_u32_e32 s8, v39
  04f0: s_load_dwordx4 s[8:11], s[6:7], s8
  04f8: s_waitcnt lgkmcnt(0)
  04fc: s_nop 0
  0500: s_nop 0
  0504: s_nop 0
  0508: buffer_load_dwordx3 v[65:67], off, s[8:11], 0 offset:112
  0510: s_andn2_wrexec_b64 s[54:55], s[54:55]
  0514: s_cbranch_execnz -12                                 ; -> L_04e8
  0518: s_mov_b64 exec, s[46:47]
  051c: s_mov_b64 s[46:47], exec
  0520: s_mov_b64 s[54:55], exec
  0524: s_nop 0
L_0528:
  0528: v_readfirstlane_b32 s8, v39
  052c: v_cmpx_eq_u32_e32 s8, v39
  0530: s_load_dwordx4 s[8:11], s[6:7], s8
  0538: s_waitcnt lgkmcnt(0)
  053c: s_nop 0
  0540: s_nop 0
  0544: s_nop 0
  0548: buffer_load_dwordx2 v[56:57], v59, s[8:11], 0 offen
  0550: s_andn2_wrexec_b64 s[54:55], s[54:55]
  0554: s_cbranch_execnz -12                                 ; -> L_0528
  0558: s_mov_b64 exec, s[46:47]
  055c: s_waitcnt vmcnt(0)
  0560: v_lshlrev_b32_e32 v58, 8, v57
  0564: v_lshrrev_b32_e32 v59, 8, v56
  0568: s_mov_b64 s[10:11], exec
  056c: v_perm_b32 v56, v58, v56, 0xc060500
  0578: v_cvt_f32_u32_e32 v58, v59
  057c: v_cvt_f32_u32_sdwa v59, v57 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  0584: v_cvt_f32_u32_e32 v56, v56
  0588: v_fma_f32 v58, v58, v65, v61
  0590: v_fma_f32 v57, v56, v66, v62
  0598: v_fma_f32 v56, v59, v67, v63
  05a0: v_cmpx_ne_u32_e32 0, v64
  05a4: v_cmp_eq_u32_e64 s[8:9], 1, v64
  05ac: v_cndmask_b32_e64 v59, v58, v57, s[8:9]
  05b4: v_cndmask_b32_e64 v57, v57, v56, s[8:9]
  05bc: v_cndmask_b32_e64 v58, v56, v58, s[8:9]
  05c4: v_mov_b32_e32 v56, v59
L_05c8:
  05c8: s_mov_b64 exec, s[44:45]
  05cc: v_cmp_eq_u32_e64 s[8:9], 0, v60
  05d4: v_mov_b32_e32 v61, 0
  05d8: v_mov_b32_e32 v59, 0
  05dc: s_mov_b64 s[54:55], exec
  05e0: v_cmpx_ne_u32_e32 0, v60
  05e4: s_cbranch_execz 37                                   ; -> L_067c
  05e8: v_mov_b32_e32 v59, v53
  05ec: s_mov_b64 s[56:57], exec
  05f0: v_cmpx_eq_u32_e32 0, v54
  05f4: s_cbranch_execz 31                                   ; -> L_0674
  05f8: s_waitcnt vmcnt(3)
  05fc: v_lshl_add_u32 v59, v52, v53, v48
  0604: s_mov_b64 s[10:11], exec
  0608: s_mov_b64 s[58:59], exec
  060c: v_and_b32_e32 v60, -4, v59
L_0610:
  0610: v_readfirstlane_b32 s44, v39
  0614: v_cmpx_eq_u32_e32 s44, v39
  0618: s_load_dwordx4 s[44:47], s[6:7], s44
  0620: s_waitcnt lgkmcnt(0)
  0624: s_nop 0
  0628: s_nop 0
  062c: s_nop 0
  0630: buffer_load_dword v61, v60, s[44:47], 0 offen
  0638: s_andn2_wrexec_b64 s[58:59], s[58:59]
  063c: s_cbranch_execnz -12                                 ; -> L_0610
  0640: s_mov_b64 exec, s[10:11]
  0644: v_lshlrev_b32_e32 v59, 3, v59
  0648: v_mov_b32_e32 v60, 0xffff
  0650: v_cmp_ne_u32_e64 s[10:11], 0, v53
  0658: v_and_b32_e32 v59, 24, v59
  065c: v_cndmask_b32_e64 v60, 0xff, v60, s[10:11]
  0668: s_waitcnt vmcnt(0)
  066c: v_lshrrev_b32_e32 v59, v59, v61
  0670: v_and_b32_e32 v59, v59, v60
L_0674:
  0674: s_mov_b64 exec, s[56:57]
  0678: v_mov_b32_e32 v61, -1
L_067c:
  067c: s_mov_b64 exec, s[54:55]
  0680: v_mov_b32_e32 v62, 0
  0684: v_cmp_eq_u32_e64 s[10:11], -1, v61
  068c: v_mov_b32_e32 v61, v62
  0690: v_mov_b32_e32 v60, v62
  0694: s_xor_b64 s[10:11], s[10:11], -1
  0698: s_and_saveexec_b64 s[10:11], s[10:11]
  069c: s_cbranch_execz 75                                   ; -> L_07cc
  06a0: s_waitcnt vmcnt(2)
  06a4: v_mul_lo_u32 v59, v47, v52
  06ac: s_mov_b64 s[54:55], exec
  06b0: v_add_nc_u32_e32 v63, v59, v48
  06b4: v_cmpx_eq_u32_e32 4, v47
  06b8: s_cbranch_execz 24                                   ; -> L_071c
  06bc: s_mov_b64 s[56:57], exec
  06c0: s_mov_b64 s[58:59], exec
  06c4: s_nop 0
L_06c8:
  06c8: v_readfirstlane_b32 s44, v39
  06cc: v_cmpx_eq_u32_e32 s44, v39
  06d0: s_load_dwordx4 s[44:47], s[6:7], s44
  06d8: s_waitcnt lgkmcnt(0)
  06dc: s_nop 0
  06e0: s_nop 0
  06e4: s_nop 0
  06e8: buffer_load_dword v62, v63, s[44:47], 0 offen
  06f0: s_andn2_wrexec_b64 s[58:59], s[58:59]
  06f4: s_cbranch_execnz -12                                 ; -> L_06c8
  06f8: s_mov_b64 exec, s[56:57]
  06fc: s_waitcnt vmcnt(0)
  0700: v_bfe_u32 v59, v62, 0, 8
  0708: v_bfe_u32 v60, v62, 8, 8
  0710: v_bfe_u32 v61, v62, 16, 8
  0718: v_lshrrev_b32_e32 v62, 24, v62
L_071c:
  071c: s_andn2_b64 exec, s[54:55], exec
  0720: s_cbranch_execz 42                                   ; -> L_07cc
  0724: s_mov_b64 s[56:57], exec
  0728: v_cmpx_eq_u32_e32 8, v47
  072c: s_cbranch_execz 22                                   ; -> L_0788
  0730: s_mov_b64 s[58:59], exec
  0734: s_mov_b64 s[60:61], exec
L_0738:
  0738: v_readfirstlane_b32 s44, v39
  073c: v_cmpx_eq_u32_e32 s44, v39
  0740: s_load_dwordx4 s[44:47], s[6:7], s44
  0748: s_waitcnt lgkmcnt(0)
  074c: s_nop 0
  0750: s_nop 0
  0754: s_nop 0
  0758: buffer_load_dwordx2 v[64:65], v63, s[44:47], 0 offen
  0760: s_andn2_wrexec_b64 s[60:61], s[60:61]
  0764: s_cbranch_execnz -12                                 ; -> L_0738
  0768: s_mov_b64 exec, s[58:59]
  076c: s_waitcnt vmcnt(0)
  0770: v_lshrrev_b32_e32 v60, 16, v64
  0774: v_lshrrev_b32_e32 v62, 16, v65
  0778: v_and_b32_e32 v59, 0xffff, v64
  0780: v_and_b32_e32 v61, 0xffff, v65
L_0788:
  0788: s_andn2_b64 exec, s[56:57], exec
  078c: s_cbranch_execz 15                                   ; -> L_07cc
  0790: s_mov_b64 s[58:59], exec
  0794: s_mov_b64 s[60:61], exec
L_0798:
  0798: v_readfirstlane_b32 s44, v39
  079c: v_cmpx_eq_u32_e32 s44, v39
  07a0: s_load_dwordx4 s[44:47], s[6:7], s44
  07a8: s_waitcnt lgkmcnt(0)
  07ac: s_nop 0
  07b0: s_nop 0
  07b4: s_nop 0
  07b8: buffer_load_dwordx4 v[59:62], v63, s[44:47], 0 offen
  07c0: s_andn2_wrexec_b64 s[60:61], s[60:61]
  07c4: s_cbranch_execnz -12                                 ; -> L_0798
  07c8: s_mov_b64 exec, s[58:59]
L_07cc:
  07cc: s_mov_b64 exec, s[10:11]
  07d0: v_mov_b32_e32 v63, 0
  07d4: v_mov_b32_e32 v66, 1.0
  07d8: v_mov_b32_e32 v64, v63
  07dc: v_mov_b32_e32 v65, v63
  07e0: s_and_saveexec_b64 s[10:11], s[8:9]
  07e4: s_cbranch_execz 32                                   ; -> L_0868
  07e8: s_waitcnt vmcnt(6)
  07ec: v_mul_lo_u32 v63, v46, v52
  07f4: s_mov_b64 s[54:55], exec
  07f8: s_mov_b64 s[56:57], exec
  07fc: v_add_nc_u32_e32 v63, v63, v45
L_0800:
  0800: v_readfirstlane_b32 s44, v39
  0804: v_cmpx_eq_u32_e32 s44, v39
  0808: s_load_dwordx4 s[44:47], s[6:7], s44
  0810: s_waitcnt lgkmcnt(0)
  0814: s_nop 0
  0818: s_nop 0
  081c: s_nop 0
  0820: buffer_load_dword v64, v63, s[44:47], 0 offen
  0828: s_andn2_wrexec_b64 s[56:57], s[56:57]
  082c: s_cbranch_execnz -12                                 ; -> L_0800
  0830: s_mov_b64 exec, s[54:55]
  0834: s_waitcnt vmcnt(0)
  0838: v_cvt_f32_ubyte1_e32 v65, v64
  083c: v_cvt_f32_ubyte0_e32 v63, v64
  0840: v_cvt_f32_ubyte2_e32 v67, v64
  0844: v_cvt_f32_ubyte3_e32 v68, v64
  0848: v_mul_legacy_f32_e32 v65, 0x3b808081, v65            ; 0x3b808081=0.003921569f
  0850: v_mul_legacy_f32_e32 v66, 0x3b808081, v63            ; 0x3b808081=0.003921569f
  0858: v_mul_legacy_f32_e32 v64, 0x3b808081, v67            ; 0x3b808081=0.003921569f
  0860: v_mul_legacy_f32_e32 v63, 0x3b808081, v68            ; 0x3b808081=0.003921569f
L_0868:
  0868: s_mov_b64 exec, s[10:11]
  086c: v_mov_b32_e32 v68, 0
  0870: v_mov_b32_e32 v67, 0
  0874: s_xor_b64 s[10:11], s[8:9], -1
  0878: s_and_saveexec_b64 s[54:55], s[10:11]
  087c: s_cbranch_execz 38                                   ; -> L_0918
  0880: s_mov_b64 s[56:57], exec
  0884: v_cmpx_eq_u32_e32 0, v54
  0888: s_cbranch_execz 32                                   ; -> L_090c
  088c: s_waitcnt vmcnt(1)
  0890: v_lshl_add_u32 v54, v52, v53, v44
  0898: s_mov_b64 s[10:11], exec
  089c: s_mov_b64 s[58:59], exec
  08a0: v_and_b32_e32 v67, -4, v54
  08a4: s_nop 0
L_08a8:
  08a8: v_readfirstlane_b32 s44, v39
  08ac: v_cmpx_eq_u32_e32 s44, v39
  08b0: s_load_dwordx4 s[44:47], s[6:7], s44
  08b8: s_waitcnt lgkmcnt(0)
  08bc: s_nop 0
  08c0: s_nop 0
  08c4: s_nop 0
  08c8: buffer_load_dword v68, v67, s[44:47], 0 offen
  08d0: s_andn2_wrexec_b64 s[58:59], s[58:59]
  08d4: s_cbranch_execnz -12                                 ; -> L_08a8
  08d8: s_mov_b64 exec, s[10:11]
  08dc: v_lshlrev_b32_e32 v54, 3, v54
  08e0: v_mov_b32_e32 v67, 0xffff
  08e8: v_cmp_ne_u32_e64 s[10:11], 0, v53
  08f0: v_and_b32_e32 v54, 24, v54
  08f4: v_cndmask_b32_e64 v53, 0xff, v67, s[10:11]
  0900: s_waitcnt vmcnt(0)
  0904: v_lshrrev_b32_e32 v54, v54, v68
  0908: v_and_b32_e32 v53, v54, v53
L_090c:
  090c: s_mov_b64 exec, s[56:57]
  0910: v_mov_b32_e32 v68, -1
  0914: v_mov_b32_e32 v67, v53
L_0918:
  0918: s_mov_b64 exec, s[54:55]
  091c: v_mov_b32_e32 v70, 0
  0920: v_cmp_eq_u32_e64 s[10:11], -1, v68
  0928: v_mov_b32_e32 v69, v70
  092c: v_mov_b32_e32 v68, v70
  0930: s_xor_b64 s[10:11], s[10:11], -1
  0934: s_and_saveexec_b64 s[10:11], s[10:11]
  0938: s_cbranch_execz 74                                   ; -> L_0a64
  093c: s_waitcnt vmcnt(0)
  0940: v_mul_lo_u32 v53, v43, v52
  0948: s_mov_b64 s[54:55], exec
  094c: v_add_nc_u32_e32 v53, v53, v44
  0950: v_cmpx_eq_u32_e32 4, v43
  0954: s_cbranch_execz 23                                   ; -> L_09b4
  0958: s_mov_b64 s[56:57], exec
  095c: s_mov_b64 s[58:59], exec
L_0960:
  0960: v_readfirstlane_b32 s44, v39
  0964: v_cmpx_eq_u32_e32 s44, v39
  0968: s_load_dwordx4 s[44:47], s[6:7], s44
  0970: s_waitcnt lgkmcnt(0)
  0974: s_nop 0
  0978: s_nop 0
  097c: s_nop 0
  0980: buffer_load_dword v54, v53, s[44:47], 0 offen
  0988: s_andn2_wrexec_b64 s[58:59], s[58:59]
  098c: s_cbranch_execnz -12                                 ; -> L_0960
  0990: s_mov_b64 exec, s[56:57]
  0994: s_waitcnt vmcnt(0)
  0998: v_bfe_u32 v67, v54, 0, 8
  09a0: v_bfe_u32 v68, v54, 8, 8
  09a8: v_bfe_u32 v69, v54, 16, 8
  09b0: v_lshrrev_b32_e32 v70, 24, v54
L_09b4:
  09b4: s_andn2_b64 exec, s[54:55], exec
  09b8: s_cbranch_execz 42                                   ; -> L_0a64
  09bc: s_mov_b64 s[56:57], exec
  09c0: v_cmpx_eq_u32_e32 8, v43
  09c4: s_cbranch_execz 22                                   ; -> L_0a20
  09c8: s_mov_b64 s[58:59], exec
  09cc: s_mov_b64 s[60:61], exec
L_09d0:
  09d0: v_readfirstlane_b32 s44, v39
  09d4: v_cmpx_eq_u32_e32 s44, v39
  09d8: s_load_dwordx4 s[44:47], s[6:7], s44
  09e0: s_waitcnt lgkmcnt(0)
  09e4: s_nop 0
  09e8: s_nop 0
  09ec: s_nop 0
  09f0: buffer_load_dwordx2 v[71:72], v53, s[44:47], 0 offen
  09f8: s_andn2_wrexec_b64 s[60:61], s[60:61]
  09fc: s_cbranch_execnz -12                                 ; -> L_09d0
  0a00: s_mov_b64 exec, s[58:59]
  0a04: s_waitcnt vmcnt(0)
  0a08: v_lshrrev_b32_e32 v68, 16, v71
  0a0c: v_lshrrev_b32_e32 v70, 16, v72
  0a10: v_and_b32_e32 v67, 0xffff, v71
  0a18: v_and_b32_e32 v69, 0xffff, v72
L_0a20:
  0a20: s_andn2_b64 exec, s[56:57], exec
  0a24: s_cbranch_execz 15                                   ; -> L_0a64
  0a28: s_mov_b64 s[58:59], exec
  0a2c: s_mov_b64 s[60:61], exec
L_0a30:
  0a30: v_readfirstlane_b32 s44, v39
  0a34: v_cmpx_eq_u32_e32 s44, v39
  0a38: s_load_dwordx4 s[44:47], s[6:7], s44
  0a40: s_waitcnt lgkmcnt(0)
  0a44: s_nop 0
  0a48: s_nop 0
  0a4c: s_nop 0
  0a50: buffer_load_dwordx4 v[67:70], v53, s[44:47], 0 offen
  0a58: s_andn2_wrexec_b64 s[60:61], s[60:61]
  0a5c: s_cbranch_execnz -12                                 ; -> L_0a30
  0a60: s_mov_b64 exec, s[58:59]
L_0a64:
  0a64: s_mov_b64 exec, s[10:11]
  0a68: v_mov_b32_e32 v79, 0
  0a6c: v_mov_b32_e32 v82, 1.0
  0a70: v_mov_b32_e32 v80, v79
  0a74: v_mov_b32_e32 v81, v79
  0a78: s_and_saveexec_b64 s[44:45], s[8:9]
  0a7c: s_cbranch_execz 32                                   ; -> L_0b00
  0a80: s_waitcnt vmcnt(4)
  0a84: v_mul_lo_u32 v52, v41, v52
  0a8c: s_mov_b64 s[46:47], exec
  0a90: s_mov_b64 s[54:55], exec
  0a94: v_add_nc_u32_e32 v52, v52, v40
L_0a98:
  0a98: v_readfirstlane_b32 s8, v39
  0a9c: v_cmpx_eq_u32_e32 s8, v39
  0aa0: s_load_dwordx4 s[8:11], s[6:7], s8
  0aa8: s_waitcnt lgkmcnt(0)
  0aac: s_nop 0
  0ab0: s_nop 0
  0ab4: s_nop 0
  0ab8: buffer_load_dword v53, v52, s[8:11], 0 offen
  0ac0: s_andn2_wrexec_b64 s[54:55], s[54:55]
  0ac4: s_cbranch_execnz -12                                 ; -> L_0a98
  0ac8: s_mov_b64 exec, s[46:47]
  0acc: s_waitcnt vmcnt(0)
  0ad0: v_cvt_f32_ubyte0_e32 v52, v53
  0ad4: v_cvt_f32_ubyte1_e32 v54, v53
  0ad8: v_cvt_f32_ubyte2_e32 v71, v53
  0adc: v_cvt_f32_ubyte3_e32 v53, v53
  0ae0: v_mul_legacy_f32_e32 v82, 0x3b808081, v52            ; 0x3b808081=0.003921569f
  0ae8: v_mul_legacy_f32_e32 v81, 0x3b808081, v54            ; 0x3b808081=0.003921569f
  0af0: v_mul_legacy_f32_e32 v80, 0x3b808081, v71            ; 0x3b808081=0.003921569f
  0af8: v_mul_legacy_f32_e32 v79, 0x3b808081, v53            ; 0x3b808081=0.003921569f
L_0b00:
  0b00: s_mov_b64 exec, s[44:45]
  0b04: s_waitcnt vmcnt(0)
  0b08: v_and_b32_e32 v52, 0xfff, v59
  0b10: s_mov_b64 s[8:9], exec
  0b14: v_add_nc_u32_e32 v52, v52, v38
  0b18: buffer_load_dwordx4 v[71:74], v52, s[28:31], 0 idxen
  0b20: buffer_load_dwordx4 v[83:86], v52, s[28:31], 0 idxen offset:16
  0b28: buffer_load_dwordx4 v[87:90], v52, s[28:31], 0 idxen offset:32
  0b30: s_waitcnt vmcnt(2)
  0b34: v_mul_legacy_f32_e32 v78, v71, v66
  0b38: v_mul_legacy_f32_e32 v77, v72, v66
  0b3c: v_mul_legacy_f32_e32 v76, v73, v66
  0b40: v_mul_legacy_f32_e32 v52, v74, v66
  0b44: s_waitcnt vmcnt(1)
  0b48: v_mul_legacy_f32_e32 v75, v83, v66
  0b4c: v_mul_legacy_f32_e32 v74, v84, v66
  0b50: v_mul_legacy_f32_e32 v73, v85, v66
  0b54: v_mul_legacy_f32_e32 v54, v86, v66
  0b58: s_waitcnt vmcnt(0)
  0b5c: v_mul_legacy_f32_e32 v72, v87, v66
  0b60: v_mul_legacy_f32_e32 v71, v88, v66
  0b64: v_mul_legacy_f32_e32 v59, v89, v66
  0b68: v_mul_legacy_f32_e32 v53, v90, v66
  0b6c: v_cmpx_lg_f32_e32 0, v65
  0b70: s_cbranch_execz 0xbb                                 ; -> L_0e60
  0b74: v_and_b32_e32 v60, 0xfff, v60
  0b7c: s_mov_b64 s[10:11], exec
  0b80: v_add_nc_u32_e32 v60, v60, v38
  0b84: buffer_load_dwordx4 v[83:86], v60, s[28:31], 0 idxen
  0b8c: buffer_load_dwordx4 v[87:90], v60, s[28:31], 0 idxen offset:16
  0b94: buffer_load_dwordx4 v[91:94], v60, s[28:31], 0 idxen offset:32
  0b9c: s_waitcnt vmcnt(2)
  0ba0: v_fmac_f32_e32 v78, v83, v65
  0ba4: v_fmac_f32_e32 v77, v84, v65
  0ba8: v_fmac_f32_e32 v76, v85, v65
  0bac: v_fmac_f32_e32 v52, v86, v65
  0bb0: s_waitcnt vmcnt(1)
  0bb4: v_fmac_f32_e32 v75, v87, v65
  0bb8: v_fmac_f32_e32 v74, v88, v65
  0bbc: v_fmac_f32_e32 v73, v89, v65
  0bc0: v_fmac_f32_e32 v54, v90, v65
  0bc4: s_waitcnt vmcnt(0)
  0bc8: v_fmac_f32_e32 v72, v91, v65
  0bcc: v_fmac_f32_e32 v71, v92, v65
  0bd0: v_fmac_f32_e32 v59, v93, v65
  0bd4: v_fmac_f32_e32 v53, v94, v65
  0bd8: v_cmpx_lg_f32_e32 0, v64
  0bdc: s_cbranch_execz 0xa0                                 ; -> L_0e60
  0be0: v_and_b32_e32 v60, 0xfff, v61
  0be8: s_mov_b64 s[44:45], exec
  0bec: v_add_nc_u32_e32 v60, v60, v38
  0bf0: buffer_load_dwordx4 v[83:86], v60, s[28:31], 0 idxen
  0bf8: buffer_load_dwordx4 v[87:90], v60, s[28:31], 0 idxen offset:16
  0c00: buffer_load_dwordx4 v[91:94], v60, s[28:31], 0 idxen offset:32
  0c08: s_waitcnt vmcnt(2)
  0c0c: v_fmac_f32_e32 v78, v83, v64
  0c10: v_fmac_f32_e32 v77, v84, v64
  0c14: v_fmac_f32_e32 v76, v85, v64
  0c18: v_fmac_f32_e32 v52, v86, v64
  0c1c: s_waitcnt vmcnt(1)
  0c20: v_fmac_f32_e32 v75, v87, v64
  0c24: v_fmac_f32_e32 v74, v88, v64
  0c28: v_fmac_f32_e32 v73, v89, v64
  0c2c: v_fmac_f32_e32 v54, v90, v64
  0c30: s_waitcnt vmcnt(0)
  0c34: v_fmac_f32_e32 v72, v91, v64
  0c38: v_fmac_f32_e32 v71, v92, v64
  0c3c: v_fmac_f32_e32 v59, v93, v64
  0c40: v_fmac_f32_e32 v53, v94, v64
  0c44: v_cmpx_lg_f32_e32 0, v63
  0c48: s_cbranch_execz 0x85                                 ; -> L_0e60
  0c4c: v_and_b32_e32 v60, 0xfff, v62
  0c54: s_mov_b64 s[46:47], exec
  0c58: v_add_nc_u32_e32 v60, v60, v38
  0c5c: buffer_load_dwordx4 v[83:86], v60, s[28:31], 0 idxen
  0c64: buffer_load_dwordx4 v[87:90], v60, s[28:31], 0 idxen offset:16
  0c6c: buffer_load_dwordx4 v[91:94], v60, s[28:31], 0 idxen offset:32
  0c74: s_waitcnt vmcnt(2)
  0c78: v_fmac_f32_e32 v78, v83, v63
  0c7c: v_fmac_f32_e32 v77, v84, v63
  0c80: v_fmac_f32_e32 v76, v85, v63
  0c84: v_fmac_f32_e32 v52, v86, v63
  0c88: s_waitcnt vmcnt(1)
  0c8c: v_fmac_f32_e32 v75, v87, v63
  0c90: v_fmac_f32_e32 v74, v88, v63
  0c94: v_fmac_f32_e32 v73, v89, v63
  0c98: v_fmac_f32_e32 v54, v90, v63
  0c9c: s_waitcnt vmcnt(0)
  0ca0: v_fmac_f32_e32 v72, v91, v63
  0ca4: v_fmac_f32_e32 v71, v92, v63
  0ca8: v_fmac_f32_e32 v59, v93, v63
  0cac: v_fmac_f32_e32 v53, v94, v63
  0cb0: v_cmpx_lg_f32_e32 0, v82
  0cb4: s_cbranch_execz 0x6a                                 ; -> L_0e60
  0cb8: v_and_b32_e32 v60, 0xfff, v67
  0cc0: s_mov_b64 s[54:55], exec
  0cc4: v_add_nc_u32_e32 v83, v60, v38
  0cc8: buffer_load_dwordx4 v[60:63], v83, s[28:31], 0 idxen
  0cd0: buffer_load_dwordx4 v[64:67], v83, s[28:31], 0 idxen offset:16
  0cd8: buffer_load_dwordx4 v[83:86], v83, s[28:31], 0 idxen offset:32
  0ce0: s_waitcnt vmcnt(2)
  0ce4: v_fmac_f32_e32 v78, v60, v82
  0ce8: v_fmac_f32_e32 v77, v61, v82
  0cec: v_fmac_f32_e32 v76, v62, v82
  0cf0: v_fmac_f32_e32 v52, v63, v82
  0cf4: s_waitcnt vmcnt(1)
  0cf8: v_fmac_f32_e32 v75, v64, v82
  0cfc: v_fmac_f32_e32 v74, v65, v82
  0d00: v_fmac_f32_e32 v73, v66, v82
  0d04: v_fmac_f32_e32 v54, v67, v82
  0d08: s_waitcnt vmcnt(0)
  0d0c: v_fmac_f32_e32 v72, v83, v82
  0d10: v_fmac_f32_e32 v71, v84, v82
  0d14: v_fmac_f32_e32 v59, v85, v82
  0d18: v_fmac_f32_e32 v53, v86, v82
  0d1c: v_cmpx_lg_f32_e32 0, v81
  0d20: s_cbranch_execz 79                                   ; -> L_0e60
  0d24: v_and_b32_e32 v60, 0xfff, v68
  0d2c: s_mov_b64 s[56:57], exec
  0d30: v_add_nc_u32_e32 v68, v60, v38
  0d34: buffer_load_dwordx4 v[60:63], v68, s[28:31], 0 idxen
  0d3c: buffer_load_dwordx4 v[64:67], v68, s[28:31], 0 idxen offset:16
  0d44: buffer_load_dwordx4 v[82:85], v68, s[28:31], 0 idxen offset:32
  0d4c: s_waitcnt vmcnt(2)
  0d50: v_fmac_f32_e32 v78, v60, v81
  0d54: v_fmac_f32_e32 v77, v61, v81
  0d58: v_fmac_f32_e32 v76, v62, v81
  0d5c: v_fmac_f32_e32 v52, v63, v81
  0d60: s_waitcnt vmcnt(1)
  0d64: v_fmac_f32_e32 v75, v64, v81
  0d68: v_fmac_f32_e32 v74, v65, v81
  0d6c: v_fmac_f32_e32 v73, v66, v81
  0d70: v_fmac_f32_e32 v54, v67, v81
  0d74: s_waitcnt vmcnt(0)
  0d78: v_fmac_f32_e32 v72, v82, v81
  0d7c: v_fmac_f32_e32 v71, v83, v81
  0d80: v_fmac_f32_e32 v59, v84, v81
  0d84: v_fmac_f32_e32 v53, v85, v81
  0d88: v_cmpx_lg_f32_e32 0, v80
  0d8c: s_cbranch_execz 52                                   ; -> L_0e60
  0d90: v_and_b32_e32 v60, 0xfff, v69
  0d98: s_mov_b64 s[58:59], exec
  0d9c: v_add_nc_u32_e32 v68, v60, v38
  0da0: buffer_load_dwordx4 v[60:63], v68, s[28:31], 0 idxen
  0da8: buffer_load_dwordx4 v[64:67], v68, s[28:31], 0 idxen offset:16
  0db0: buffer_load_dwordx4 v[81:84], v68, s[28:31], 0 idxen offset:32
  0db8: s_waitcnt vmcnt(2)
  0dbc: v_fmac_f32_e32 v78, v60, v80
  0dc0: v_fmac_f32_e32 v77, v61, v80
  0dc4: v_fmac_f32_e32 v76, v62, v80
  0dc8: v_fmac_f32_e32 v52, v63, v80
  0dcc: s_waitcnt vmcnt(1)
  0dd0: v_fmac_f32_e32 v75, v64, v80
  0dd4: v_fmac_f32_e32 v74, v65, v80
  0dd8: v_fmac_f32_e32 v73, v66, v80
  0ddc: v_fmac_f32_e32 v54, v67, v80
  0de0: s_waitcnt vmcnt(0)
  0de4: v_fmac_f32_e32 v72, v81, v80
  0de8: v_fmac_f32_e32 v71, v82, v80
  0dec: v_fmac_f32_e32 v59, v83, v80
  0df0: v_fmac_f32_e32 v53, v84, v80
  0df4: v_cmpx_lg_f32_e32 0, v79
  0df8: s_cbranch_execz 25                                   ; -> L_0e60
  0dfc: v_and_b32_e32 v60, 0xfff, v70
  0e04: v_add_nc_u32_e32 v68, v60, v38
  0e08: s_nop 0
  0e0c: buffer_load_dwordx4 v[60:63], v68, s[28:31], 0 idxen
  0e14: buffer_load_dwordx4 v[64:67], v68, s[28:31], 0 idxen offset:16
  0e1c: buffer_load_dwordx4 v[80:83], v68, s[28:31], 0 idxen offset:32
  0e24: s_waitcnt vmcnt(2)
  0e28: v_fmac_f32_e32 v78, v60, v79
  0e2c: v_fmac_f32_e32 v77, v61, v79
  0e30: v_fmac_f32_e32 v76, v62, v79
  0e34: v_fmac_f32_e32 v52, v63, v79
  0e38: s_waitcnt vmcnt(1)
  0e3c: v_fmac_f32_e32 v75, v64, v79
  0e40: v_fmac_f32_e32 v74, v65, v79
  0e44: v_fmac_f32_e32 v73, v66, v79
  0e48: v_fmac_f32_e32 v54, v67, v79
  0e4c: s_waitcnt vmcnt(0)
  0e50: v_fmac_f32_e32 v72, v80, v79
  0e54: v_fmac_f32_e32 v71, v81, v79
  0e58: v_fmac_f32_e32 v59, v82, v79
  0e5c: v_fmac_f32_e32 v53, v83, v79
L_0e60:
  0e60: s_mov_b64 exec, s[8:9]
  0e64: v_mul_legacy_f32_e32 v60, v78, v56
  0e68: v_mov_b32_e32 v61, 0
  0e6c: v_fmac_f32_e32 v60, v77, v57
  0e70: v_mov_b32_e32 v64, v61
  0e74: v_fmac_f32_e32 v60, v76, v58
  0e78: v_add_f32_e32 v52, v60, v52
  0e7c: v_mul_legacy_f32_e32 v60, v75, v56
  0e80: v_mul_legacy_f32_e32 v56, v72, v56
  0e84: v_fmac_f32_e32 v60, v74, v57
  0e88: v_fmac_f32_e32 v56, v71, v57
  0e8c: v_fmac_f32_e32 v60, v73, v58
  0e90: v_fmac_f32_e32 v56, v59, v58
  0e94: v_add_f32_e32 v54, v60, v54
  0e98: v_add_f32_e32 v53, v56, v53
  0e9c: v_mov_b32_e32 v56, v61
  0ea0: s_and_saveexec_b64 s[44:45], s[0:1]
  0ea4: s_cbranch_execz 24                                   ; -> L_0f08
  0ea8: v_lshlrev_b32_e32 v56, 5, v51
  0eac: s_mov_b64 s[46:47], exec
  0eb0: s_mov_b64 s[54:55], exec
  0eb4: s_nop 0
L_0eb8:
  0eb8: v_readfirstlane_b32 s8, v56
  0ebc: v_cmpx_eq_u32_e32 s8, v56
  0ec0: s_load_dwordx4 s[8:11], s[6:7], s8
  0ec8: s_waitcnt lgkmcnt(0)
  0ecc: s_nop 0
  0ed0: s_nop 0
  0ed4: s_nop 0
  0ed8: buffer_load_dword v57, off, s[8:11], 0
  0ee0: s_andn2_wrexec_b64 s[54:55], s[54:55]
  0ee4: s_cbranch_execnz -12                                 ; -> L_0eb8
  0ee8: s_mov_b64 exec, s[46:47]
  0eec: s_waitcnt vmcnt(0)
  0ef0: v_bfe_u32 v61, v57, 30, 1
  0ef8: v_bfe_u32 v64, v57, 29, 1
  0f00: v_bfe_u32 v56, v57, 17, 12
L_0f08:
  0f08: s_mov_b64 exec, s[44:45]
  0f0c: v_mul_lo_u32 v57, v50, v55
  0f14: v_add_nc_u32_e32 v60, v57, v49
  0f18: s_and_saveexec_b64 s[44:45], s[2:3]
  0f1c: s_cbranch_execz 15                                   ; -> L_0f5c
  0f20: s_mov_b64 s[46:47], exec
  0f24: s_mov_b64 s[54:55], exec
L_0f28:
  0f28: v_readfirstlane_b32 s8, v39
  0f2c: v_cmpx_eq_u32_e32 s8, v39
  0f30: s_load_dwordx4 s[8:11], s[6:7], s8
  0f38: s_waitcnt lgkmcnt(0)
  0f3c: s_nop 0
  0f40: s_nop 0
  0f44: s_nop 0
  0f48: buffer_load_dwordx3 v[57:59], v60, s[8:11], 0 offen
  0f50: s_andn2_wrexec_b64 s[54:55], s[54:55]
  0f54: s_cbranch_execnz -12                                 ; -> L_0f28
  0f58: s_mov_b64 exec, s[46:47]
L_0f5c:
  0f5c: s_andn2_b64 exec, s[44:45], exec
  0f60: s_cbranch_execz 75                                   ; -> L_1090
  0f64: s_mov_b64 s[46:47], exec
  0f68: s_mov_b64 s[54:55], exec
  0f6c: s_nop 0
L_0f70:
  0f70: v_readfirstlane_b32 s8, v39
  0f74: v_cmpx_eq_u32_e32 s8, v39
  0f78: s_load_dwordx4 s[8:11], s[6:7], s8
  0f80: s_waitcnt lgkmcnt(0)
  0f84: s_nop 0
  0f88: s_nop 0
  0f8c: s_nop 0
  0f90: buffer_load_dwordx4 v[65:68], off, s[8:11], 0 offset:96
  0f98: s_andn2_wrexec_b64 s[54:55], s[54:55]
  0f9c: s_cbranch_execnz -12                                 ; -> L_0f70
  0fa0: s_mov_b64 exec, s[46:47]
  0fa4: s_mov_b64 s[46:47], exec
  0fa8: s_mov_b64 s[54:55], exec
  0fac: s_nop 0
L_0fb0:
  0fb0: v_readfirstlane_b32 s8, v39
  0fb4: v_cmpx_eq_u32_e32 s8, v39
  0fb8: s_load_dwordx4 s[8:11], s[6:7], s8
  0fc0: s_waitcnt lgkmcnt(0)
  0fc4: s_nop 0
  0fc8: s_nop 0
  0fcc: s_nop 0
  0fd0: buffer_load_dwordx3 v[69:71], off, s[8:11], 0 offset:112
  0fd8: s_andn2_wrexec_b64 s[54:55], s[54:55]
  0fdc: s_cbranch_execnz -12                                 ; -> L_0fb0
  0fe0: s_mov_b64 exec, s[46:47]
  0fe4: s_mov_b64 s[46:47], exec
  0fe8: s_mov_b64 s[54:55], exec
  0fec: s_nop 0
L_0ff0:
  0ff0: v_readfirstlane_b32 s8, v39
  0ff4: v_cmpx_eq_u32_e32 s8, v39
  0ff8: s_load_dwordx4 s[8:11], s[6:7], s8
  1000: s_waitcnt lgkmcnt(0)
  1004: s_nop 0
  1008: s_nop 0
  100c: s_nop 0
  1010: buffer_load_dwordx2 v[57:58], v60, s[8:11], 0 offen
  1018: s_andn2_wrexec_b64 s[54:55], s[54:55]
  101c: s_cbranch_execnz -12                                 ; -> L_0ff0
  1020: s_mov_b64 exec, s[46:47]
  1024: s_waitcnt vmcnt(0)
  1028: v_lshlrev_b32_e32 v59, 8, v58
  102c: v_lshrrev_b32_e32 v60, 8, v57
  1030: s_mov_b64 s[10:11], exec
  1034: v_perm_b32 v57, v59, v57, 0xc060500
  1040: v_cvt_f32_u32_e32 v59, v60
  1044: v_cvt_f32_u32_sdwa v60, v58 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  104c: v_cvt_f32_u32_e32 v57, v57
  1050: v_fma_f32 v59, v59, v69, v65
  1058: v_fma_f32 v58, v57, v70, v66
  1060: v_fma_f32 v57, v60, v71, v67
  1068: v_cmpx_ne_u32_e32 0, v68
  106c: v_cmp_eq_u32_e64 s[8:9], 1, v68
  1074: v_cndmask_b32_e64 v60, v59, v58, s[8:9]
  107c: v_cndmask_b32_e64 v58, v58, v57, s[8:9]
  1084: v_cndmask_b32_e64 v59, v57, v59, s[8:9]
  108c: v_mov_b32_e32 v57, v60
L_1090:
  1090: s_mov_b64 exec, s[44:45]
  1094: v_cmp_eq_u32_e64 s[8:9], 0, v61
  109c: v_mov_b32_e32 v62, 0
  10a0: v_mov_b32_e32 v60, 0
  10a4: s_mov_b64 s[54:55], exec
  10a8: v_cmpx_ne_u32_e32 0, v61
  10ac: s_cbranch_execz 37                                   ; -> L_1144
  10b0: v_mov_b32_e32 v60, v56
  10b4: s_mov_b64 s[56:57], exec
  10b8: v_cmpx_eq_u32_e32 0, v64
  10bc: s_cbranch_execz 31                                   ; -> L_113c
  10c0: v_lshl_add_u32 v60, v55, v56, v48
  10c8: s_mov_b64 s[10:11], exec
  10cc: s_mov_b64 s[58:59], exec
  10d0: v_and_b32_e32 v61, -4, v60
  10d4: s_nop 0
L_10d8:
  10d8: v_readfirstlane_b32 s44, v39
  10dc: v_cmpx_eq_u32_e32 s44, v39
  10e0: s_load_dwordx4 s[44:47], s[6:7], s44
  10e8: s_waitcnt lgkmcnt(0)
  10ec: s_nop 0
  10f0: s_nop 0
  10f4: s_nop 0
  10f8: buffer_load_dword v62, v61, s[44:47], 0 offen
  1100: s_andn2_wrexec_b64 s[58:59], s[58:59]
  1104: s_cbranch_execnz -12                                 ; -> L_10d8
  1108: s_mov_b64 exec, s[10:11]
  110c: v_lshlrev_b32_e32 v60, 3, v60
  1110: v_mov_b32_e32 v61, 0xffff
  1118: v_cmp_ne_u32_e64 s[10:11], 0, v56
  1120: v_and_b32_e32 v60, 24, v60
  1124: v_cndmask_b32_e64 v61, 0xff, v61, s[10:11]
  1130: s_waitcnt vmcnt(0)
  1134: v_lshrrev_b32_e32 v60, v60, v62
  1138: v_and_b32_e32 v60, v60, v61
L_113c:
  113c: s_mov_b64 exec, s[56:57]
  1140: v_mov_b32_e32 v62, -1
L_1144:
  1144: s_mov_b64 exec, s[54:55]
  1148: v_mov_b32_e32 v63, 0
  114c: v_cmp_eq_u32_e64 s[10:11], -1, v62
  1154: v_mov_b32_e32 v62, v63
  1158: v_mov_b32_e32 v61, v63
  115c: s_xor_b64 s[10:11], s[10:11], -1
  1160: s_and_saveexec_b64 s[10:11], s[10:11]
  1164: s_cbranch_execz 73                                   ; -> L_128c
  1168: v_mul_lo_u32 v60, v47, v55
  1170: s_mov_b64 s[54:55], exec
  1174: v_add_nc_u32_e32 v65, v60, v48
  1178: v_cmpx_eq_u32_e32 4, v47
  117c: s_cbranch_execz 23                                   ; -> L_11dc
  1180: s_mov_b64 s[56:57], exec
  1184: s_mov_b64 s[58:59], exec
L_1188:
  1188: v_readfirstlane_b32 s44, v39
  118c: v_cmpx_eq_u32_e32 s44, v39
  1190: s_load_dwordx4 s[44:47], s[6:7], s44
  1198: s_waitcnt lgkmcnt(0)
  119c: s_nop 0
  11a0: s_nop 0
  11a4: s_nop 0
  11a8: buffer_load_dword v63, v65, s[44:47], 0 offen
  11b0: s_andn2_wrexec_b64 s[58:59], s[58:59]
  11b4: s_cbranch_execnz -12                                 ; -> L_1188
  11b8: s_mov_b64 exec, s[56:57]
  11bc: s_waitcnt vmcnt(0)
  11c0: v_bfe_u32 v60, v63, 0, 8
  11c8: v_bfe_u32 v61, v63, 8, 8
  11d0: v_bfe_u32 v62, v63, 16, 8
  11d8: v_lshrrev_b32_e32 v63, 24, v63
L_11dc:
  11dc: s_andn2_b64 exec, s[54:55], exec
  11e0: s_cbranch_execz 42                                   ; -> L_128c
  11e4: s_mov_b64 s[56:57], exec
  11e8: v_cmpx_eq_u32_e32 8, v47
  11ec: s_cbranch_execz 22                                   ; -> L_1248
  11f0: s_mov_b64 s[58:59], exec
  11f4: s_mov_b64 s[60:61], exec
L_11f8:
  11f8: v_readfirstlane_b32 s44, v39
  11fc: v_cmpx_eq_u32_e32 s44, v39
  1200: s_load_dwordx4 s[44:47], s[6:7], s44
  1208: s_waitcnt lgkmcnt(0)
  120c: s_nop 0
  1210: s_nop 0
  1214: s_nop 0
  1218: buffer_load_dwordx2 v[66:67], v65, s[44:47], 0 offen
  1220: s_andn2_wrexec_b64 s[60:61], s[60:61]
  1224: s_cbranch_execnz -12                                 ; -> L_11f8
  1228: s_mov_b64 exec, s[58:59]
  122c: s_waitcnt vmcnt(0)
  1230: v_lshrrev_b32_e32 v61, 16, v66
  1234: v_lshrrev_b32_e32 v63, 16, v67
  1238: v_and_b32_e32 v60, 0xffff, v66
  1240: v_and_b32_e32 v62, 0xffff, v67
L_1248:
  1248: s_andn2_b64 exec, s[56:57], exec
  124c: s_cbranch_execz 15                                   ; -> L_128c
  1250: s_mov_b64 s[58:59], exec
  1254: s_mov_b64 s[60:61], exec
L_1258:
  1258: v_readfirstlane_b32 s44, v39
  125c: v_cmpx_eq_u32_e32 s44, v39
  1260: s_load_dwordx4 s[44:47], s[6:7], s44
  1268: s_waitcnt lgkmcnt(0)
  126c: s_nop 0
  1270: s_nop 0
  1274: s_nop 0
  1278: buffer_load_dwordx4 v[60:63], v65, s[44:47], 0 offen
  1280: s_andn2_wrexec_b64 s[60:61], s[60:61]
  1284: s_cbranch_execnz -12                                 ; -> L_1258
  1288: s_mov_b64 exec, s[58:59]
L_128c:
  128c: s_mov_b64 exec, s[10:11]
  1290: v_mov_b32_e32 v65, 0
  1294: v_mov_b32_e32 v68, 1.0
  1298: v_mov_b32_e32 v66, v65
  129c: v_mov_b32_e32 v67, v65
  12a0: s_and_saveexec_b64 s[10:11], s[8:9]
  12a4: s_cbranch_execz 32                                   ; -> L_1328
  12a8: v_mul_lo_u32 v65, v46, v55
  12b0: s_mov_b64 s[54:55], exec
  12b4: s_mov_b64 s[56:57], exec
  12b8: v_add_nc_u32_e32 v65, v65, v45
  12bc: s_nop 0
L_12c0:
  12c0: v_readfirstlane_b32 s44, v39
  12c4: v_cmpx_eq_u32_e32 s44, v39
  12c8: s_load_dwordx4 s[44:47], s[6:7], s44
  12d0: s_waitcnt lgkmcnt(0)
  12d4: s_nop 0
  12d8: s_nop 0
  12dc: s_nop 0
  12e0: buffer_load_dword v66, v65, s[44:47], 0 offen
  12e8: s_andn2_wrexec_b64 s[56:57], s[56:57]
  12ec: s_cbranch_execnz -12                                 ; -> L_12c0
  12f0: s_mov_b64 exec, s[54:55]
  12f4: s_waitcnt vmcnt(0)
  12f8: v_cvt_f32_ubyte1_e32 v67, v66
  12fc: v_cvt_f32_ubyte0_e32 v65, v66
  1300: v_cvt_f32_ubyte2_e32 v69, v66
  1304: v_cvt_f32_ubyte3_e32 v70, v66
  1308: v_mul_legacy_f32_e32 v67, 0x3b808081, v67            ; 0x3b808081=0.003921569f
  1310: v_mul_legacy_f32_e32 v68, 0x3b808081, v65            ; 0x3b808081=0.003921569f
  1318: v_mul_legacy_f32_e32 v66, 0x3b808081, v69            ; 0x3b808081=0.003921569f
  1320: v_mul_legacy_f32_e32 v65, 0x3b808081, v70            ; 0x3b808081=0.003921569f
L_1328:
  1328: s_mov_b64 exec, s[10:11]
  132c: v_mov_b32_e32 v70, 0
  1330: v_mov_b32_e32 v69, 0
  1334: s_xor_b64 s[10:11], s[8:9], -1
  1338: s_and_saveexec_b64 s[54:55], s[10:11]
  133c: s_cbranch_execz 36                                   ; -> L_13d0
  1340: s_mov_b64 s[56:57], exec
  1344: v_cmpx_eq_u32_e32 0, v64
  1348: s_cbranch_execz 30                                   ; -> L_13c4
  134c: v_lshl_add_u32 v64, v55, v56, v44
  1354: s_mov_b64 s[10:11], exec
  1358: s_mov_b64 s[58:59], exec
  135c: v_and_b32_e32 v69, -4, v64
L_1360:
  1360: v_readfirstlane_b32 s44, v39
  1364: v_cmpx_eq_u32_e32 s44, v39
  1368: s_load_dwordx4 s[44:47], s[6:7], s44
  1370: s_waitcnt lgkmcnt(0)
  1374: s_nop 0
  1378: s_nop 0
  137c: s_nop 0
  1380: buffer_load_dword v70, v69, s[44:47], 0 offen
  1388: s_andn2_wrexec_b64 s[58:59], s[58:59]
  138c: s_cbranch_execnz -12                                 ; -> L_1360
  1390: s_mov_b64 exec, s[10:11]
  1394: v_lshlrev_b32_e32 v64, 3, v64
  1398: v_mov_b32_e32 v69, 0xffff
  13a0: v_cmp_ne_u32_e64 s[10:11], 0, v56
  13a8: v_and_b32_e32 v64, 24, v64
  13ac: v_cndmask_b32_e64 v56, 0xff, v69, s[10:11]
  13b8: s_waitcnt vmcnt(0)
  13bc: v_lshrrev_b32_e32 v64, v64, v70
  13c0: v_and_b32_e32 v56, v64, v56
L_13c4:
  13c4: s_mov_b64 exec, s[56:57]
  13c8: v_mov_b32_e32 v70, -1
  13cc: v_mov_b32_e32 v69, v56
L_13d0:
  13d0: s_mov_b64 exec, s[54:55]
  13d4: v_mov_b32_e32 v72, 0
  13d8: v_cmp_eq_u32_e64 s[10:11], -1, v70
  13e0: v_mov_b32_e32 v71, v72
  13e4: v_mov_b32_e32 v70, v72
  13e8: s_xor_b64 s[10:11], s[10:11], -1
  13ec: s_and_saveexec_b64 s[10:11], s[10:11]
  13f0: s_cbranch_execz 74                                   ; -> L_151c
  13f4: v_mul_lo_u32 v56, v43, v55
  13fc: s_mov_b64 s[54:55], exec
  1400: v_add_nc_u32_e32 v56, v56, v44
  1404: v_cmpx_eq_u32_e32 4, v43
  1408: s_cbranch_execz 24                                   ; -> L_146c
  140c: s_mov_b64 s[56:57], exec
  1410: s_mov_b64 s[58:59], exec
  1414: s_nop 0
L_1418:
  1418: v_readfirstlane_b32 s44, v39
  141c: v_cmpx_eq_u32_e32 s44, v39
  1420: s_load_dwordx4 s[44:47], s[6:7], s44
  1428: s_waitcnt lgkmcnt(0)
  142c: s_nop 0
  1430: s_nop 0
  1434: s_nop 0
  1438: buffer_load_dword v64, v56, s[44:47], 0 offen
  1440: s_andn2_wrexec_b64 s[58:59], s[58:59]
  1444: s_cbranch_execnz -12                                 ; -> L_1418
  1448: s_mov_b64 exec, s[56:57]
  144c: s_waitcnt vmcnt(0)
  1450: v_bfe_u32 v69, v64, 0, 8
  1458: v_bfe_u32 v70, v64, 8, 8
  1460: v_bfe_u32 v71, v64, 16, 8
  1468: v_lshrrev_b32_e32 v72, 24, v64
L_146c:
  146c: s_andn2_b64 exec, s[54:55], exec
  1470: s_cbranch_execz 42                                   ; -> L_151c
  1474: s_mov_b64 s[56:57], exec
  1478: v_cmpx_eq_u32_e32 8, v43
  147c: s_cbranch_execz 22                                   ; -> L_14d8
  1480: s_mov_b64 s[58:59], exec
  1484: s_mov_b64 s[60:61], exec
L_1488:
  1488: v_readfirstlane_b32 s44, v39
  148c: v_cmpx_eq_u32_e32 s44, v39
  1490: s_load_dwordx4 s[44:47], s[6:7], s44
  1498: s_waitcnt lgkmcnt(0)
  149c: s_nop 0
  14a0: s_nop 0
  14a4: s_nop 0
  14a8: buffer_load_dwordx2 v[73:74], v56, s[44:47], 0 offen
  14b0: s_andn2_wrexec_b64 s[60:61], s[60:61]
  14b4: s_cbranch_execnz -12                                 ; -> L_1488
  14b8: s_mov_b64 exec, s[58:59]
  14bc: s_waitcnt vmcnt(0)
  14c0: v_lshrrev_b32_e32 v70, 16, v73
  14c4: v_lshrrev_b32_e32 v72, 16, v74
  14c8: v_and_b32_e32 v69, 0xffff, v73
  14d0: v_and_b32_e32 v71, 0xffff, v74
L_14d8:
  14d8: s_andn2_b64 exec, s[56:57], exec
  14dc: s_cbranch_execz 15                                   ; -> L_151c
  14e0: s_mov_b64 s[58:59], exec
  14e4: s_mov_b64 s[60:61], exec
L_14e8:
  14e8: v_readfirstlane_b32 s44, v39
  14ec: v_cmpx_eq_u32_e32 s44, v39
  14f0: s_load_dwordx4 s[44:47], s[6:7], s44
  14f8: s_waitcnt lgkmcnt(0)
  14fc: s_nop 0
  1500: s_nop 0
  1504: s_nop 0
  1508: buffer_load_dwordx4 v[69:72], v56, s[44:47], 0 offen
  1510: s_andn2_wrexec_b64 s[60:61], s[60:61]
  1514: s_cbranch_execnz -12                                 ; -> L_14e8
  1518: s_mov_b64 exec, s[58:59]
L_151c:
  151c: s_mov_b64 exec, s[10:11]
  1520: v_mov_b32_e32 v81, 0
  1524: v_mov_b32_e32 v84, 1.0
  1528: v_mov_b32_e32 v82, v81
  152c: v_mov_b32_e32 v83, v81
  1530: s_and_saveexec_b64 s[44:45], s[8:9]
  1534: s_cbranch_execz 32                                   ; -> L_15b8
  1538: v_mul_lo_u32 v55, v41, v55
  1540: s_mov_b64 s[46:47], exec
  1544: s_mov_b64 s[54:55], exec
  1548: v_add_nc_u32_e32 v55, v55, v40
  154c: s_nop 0
L_1550:
  1550: v_readfirstlane_b32 s8, v39
  1554: v_cmpx_eq_u32_e32 s8, v39
  1558: s_load_dwordx4 s[8:11], s[6:7], s8
  1560: s_waitcnt lgkmcnt(0)
  1564: s_nop 0
  1568: s_nop 0
  156c: s_nop 0
  1570: buffer_load_dword v56, v55, s[8:11], 0 offen
  1578: s_andn2_wrexec_b64 s[54:55], s[54:55]
  157c: s_cbranch_execnz -12                                 ; -> L_1550
  1580: s_mov_b64 exec, s[46:47]
  1584: s_waitcnt vmcnt(0)
  1588: v_cvt_f32_ubyte0_e32 v55, v56
  158c: v_cvt_f32_ubyte1_e32 v64, v56
  1590: v_cvt_f32_ubyte2_e32 v73, v56
  1594: v_cvt_f32_ubyte3_e32 v56, v56
  1598: v_mul_legacy_f32_e32 v84, 0x3b808081, v55            ; 0x3b808081=0.003921569f
  15a0: v_mul_legacy_f32_e32 v83, 0x3b808081, v64            ; 0x3b808081=0.003921569f
  15a8: v_mul_legacy_f32_e32 v82, 0x3b808081, v73            ; 0x3b808081=0.003921569f
  15b0: v_mul_legacy_f32_e32 v81, 0x3b808081, v56            ; 0x3b808081=0.003921569f
L_15b8:
  15b8: s_mov_b64 exec, s[44:45]
  15bc: s_waitcnt vmcnt(0)
  15c0: v_and_b32_e32 v55, 0xfff, v60
  15c8: s_mov_b64 s[8:9], exec
  15cc: v_add_nc_u32_e32 v55, v55, v38
  15d0: buffer_load_dwordx4 v[73:76], v55, s[28:31], 0 idxen
  15d8: buffer_load_dwordx4 v[85:88], v55, s[28:31], 0 idxen offset:16
  15e0: buffer_load_dwordx4 v[89:92], v55, s[28:31], 0 idxen offset:32
  15e8: s_waitcnt vmcnt(2)
  15ec: v_mul_legacy_f32_e32 v80, v73, v68
  15f0: v_mul_legacy_f32_e32 v79, v74, v68
  15f4: v_mul_legacy_f32_e32 v78, v75, v68
  15f8: v_mul_legacy_f32_e32 v55, v76, v68
  15fc: s_waitcnt vmcnt(1)
  1600: v_mul_legacy_f32_e32 v77, v85, v68
  1604: v_mul_legacy_f32_e32 v76, v86, v68
  1608: v_mul_legacy_f32_e32 v75, v87, v68
  160c: v_mul_legacy_f32_e32 v56, v88, v68
  1610: s_waitcnt vmcnt(0)
  1614: v_mul_legacy_f32_e32 v74, v89, v68
  1618: v_mul_legacy_f32_e32 v73, v90, v68
  161c: v_mul_legacy_f32_e32 v64, v91, v68
  1620: v_mul_legacy_f32_e32 v60, v92, v68
  1624: v_cmpx_lg_f32_e32 0, v67
  1628: s_cbranch_execz 0xbb                                 ; -> L_1918
  162c: v_and_b32_e32 v61, 0xfff, v61
  1634: s_mov_b64 s[10:11], exec
  1638: v_add_nc_u32_e32 v61, v61, v38
  163c: buffer_load_dwordx4 v[85:88], v61, s[28:31], 0 idxen
  1644: buffer_load_dwordx4 v[89:92], v61, s[28:31], 0 idxen offset:16
  164c: buffer_load_dwordx4 v[93:96], v61, s[28:31], 0 idxen offset:32
  1654: s_waitcnt vmcnt(2)
  1658: v_fmac_f32_e32 v80, v85, v67
  165c: v_fmac_f32_e32 v79, v86, v67
  1660: v_fmac_f32_e32 v78, v87, v67
  1664: v_fmac_f32_e32 v55, v88, v67
  1668: s_waitcnt vmcnt(1)
  166c: v_fmac_f32_e32 v77, v89, v67
  1670: v_fmac_f32_e32 v76, v90, v67
  1674: v_fmac_f32_e32 v75, v91, v67
  1678: v_fmac_f32_e32 v56, v92, v67
  167c: s_waitcnt vmcnt(0)
  1680: v_fmac_f32_e32 v74, v93, v67
  1684: v_fmac_f32_e32 v73, v94, v67
  1688: v_fmac_f32_e32 v64, v95, v67
  168c: v_fmac_f32_e32 v60, v96, v67
  1690: v_cmpx_lg_f32_e32 0, v66
  1694: s_cbranch_execz 0xa0                                 ; -> L_1918
  1698: v_and_b32_e32 v61, 0xfff, v62
  16a0: s_mov_b64 s[44:45], exec
  16a4: v_add_nc_u32_e32 v61, v61, v38
  16a8: buffer_load_dwordx4 v[85:88], v61, s[28:31], 0 idxen
  16b0: buffer_load_dwordx4 v[89:92], v61, s[28:31], 0 idxen offset:16
  16b8: buffer_load_dwordx4 v[93:96], v61, s[28:31], 0 idxen offset:32
  16c0: s_waitcnt vmcnt(2)
  16c4: v_fmac_f32_e32 v80, v85, v66
  16c8: v_fmac_f32_e32 v79, v86, v66
  16cc: v_fmac_f32_e32 v78, v87, v66
  16d0: v_fmac_f32_e32 v55, v88, v66
  16d4: s_waitcnt vmcnt(1)
  16d8: v_fmac_f32_e32 v77, v89, v66
  16dc: v_fmac_f32_e32 v76, v90, v66
  16e0: v_fmac_f32_e32 v75, v91, v66
  16e4: v_fmac_f32_e32 v56, v92, v66
  16e8: s_waitcnt vmcnt(0)
  16ec: v_fmac_f32_e32 v74, v93, v66
  16f0: v_fmac_f32_e32 v73, v94, v66
  16f4: v_fmac_f32_e32 v64, v95, v66
  16f8: v_fmac_f32_e32 v60, v96, v66
  16fc: v_cmpx_lg_f32_e32 0, v65
  1700: s_cbranch_execz 0x85                                 ; -> L_1918
  1704: v_and_b32_e32 v61, 0xfff, v63
  170c: s_mov_b64 s[46:47], exec
  1710: v_add_nc_u32_e32 v61, v61, v38
  1714: buffer_load_dwordx4 v[85:88], v61, s[28:31], 0 idxen
  171c: buffer_load_dwordx4 v[89:92], v61, s[28:31], 0 idxen offset:16
  1724: buffer_load_dwordx4 v[93:96], v61, s[28:31], 0 idxen offset:32
  172c: s_waitcnt vmcnt(2)
  1730: v_fmac_f32_e32 v80, v85, v65
  1734: v_fmac_f32_e32 v79, v86, v65
  1738: v_fmac_f32_e32 v78, v87, v65
  173c: v_fmac_f32_e32 v55, v88, v65
  1740: s_waitcnt vmcnt(1)
  1744: v_fmac_f32_e32 v77, v89, v65
  1748: v_fmac_f32_e32 v76, v90, v65
  174c: v_fmac_f32_e32 v75, v91, v65
  1750: v_fmac_f32_e32 v56, v92, v65
  1754: s_waitcnt vmcnt(0)
  1758: v_fmac_f32_e32 v74, v93, v65
  175c: v_fmac_f32_e32 v73, v94, v65
  1760: v_fmac_f32_e32 v64, v95, v65
  1764: v_fmac_f32_e32 v60, v96, v65
  1768: v_cmpx_lg_f32_e32 0, v84
  176c: s_cbranch_execz 0x6a                                 ; -> L_1918
  1770: v_and_b32_e32 v61, 0xfff, v69
  1778: s_mov_b64 s[54:55], exec
  177c: v_add_nc_u32_e32 v61, v61, v38
  1780: buffer_load_dwordx4 v[65:68], v61, s[28:31], 0 idxen
  1788: buffer_load_dwordx4 v[85:88], v61, s[28:31], 0 idxen offset:16
  1790: buffer_load_dwordx4 v[89:92], v61, s[28:31], 0 idxen offset:32
  1798: s_waitcnt vmcnt(2)
  179c: v_fmac_f32_e32 v80, v65, v84
  17a0: v_fmac_f32_e32 v79, v66, v84
  17a4: v_fmac_f32_e32 v78, v67, v84
  17a8: v_fmac_f32_e32 v55, v68, v84
  17ac: s_waitcnt vmcnt(1)
  17b0: v_fmac_f32_e32 v77, v85, v84
  17b4: v_fmac_f32_e32 v76, v86, v84
  17b8: v_fmac_f32_e32 v75, v87, v84
  17bc: v_fmac_f32_e32 v56, v88, v84
  17c0: s_waitcnt vmcnt(0)
  17c4: v_fmac_f32_e32 v74, v89, v84
  17c8: v_fmac_f32_e32 v73, v90, v84
  17cc: v_fmac_f32_e32 v64, v91, v84
  17d0: v_fmac_f32_e32 v60, v92, v84
  17d4: v_cmpx_lg_f32_e32 0, v83
  17d8: s_cbranch_execz 79                                   ; -> L_1918
  17dc: v_and_b32_e32 v61, 0xfff, v70
  17e4: s_mov_b64 s[56:57], exec
  17e8: v_add_nc_u32_e32 v61, v61, v38
  17ec: buffer_load_dwordx4 v[65:68], v61, s[28:31], 0 idxen
  17f4: buffer_load_dwordx4 v[84:87], v61, s[28:31], 0 idxen offset:16
  17fc: buffer_load_dwordx4 v[88:91], v61, s[28:31], 0 idxen offset:32
  1804: s_waitcnt vmcnt(2)
  1808: v_fmac_f32_e32 v80, v65, v83
  180c: v_fmac_f32_e32 v79, v66, v83
  1810: v_fmac_f32_e32 v78, v67, v83
  1814: v_fmac_f32_e32 v55, v68, v83
  1818: s_waitcnt vmcnt(1)
  181c: v_fmac_f32_e32 v77, v84, v83
  1820: v_fmac_f32_e32 v76, v85, v83
  1824: v_fmac_f32_e32 v75, v86, v83
  1828: v_fmac_f32_e32 v56, v87, v83
  182c: s_waitcnt vmcnt(0)
  1830: v_fmac_f32_e32 v74, v88, v83
  1834: v_fmac_f32_e32 v73, v89, v83
  1838: v_fmac_f32_e32 v64, v90, v83
  183c: v_fmac_f32_e32 v60, v91, v83
  1840: v_cmpx_lg_f32_e32 0, v82
  1844: s_cbranch_execz 52                                   ; -> L_1918
  1848: v_and_b32_e32 v61, 0xfff, v71
  1850: s_mov_b64 s[58:59], exec
  1854: v_add_nc_u32_e32 v61, v61, v38
  1858: buffer_load_dwordx4 v[65:68], v61, s[28:31], 0 idxen
  1860: buffer_load_dwordx4 v[83:86], v61, s[28:31], 0 idxen offset:16
  1868: buffer_load_dwordx4 v[87:90], v61, s[28:31], 0 idxen offset:32
  1870: s_waitcnt vmcnt(2)
  1874: v_fmac_f32_e32 v80, v65, v82
  1878: v_fmac_f32_e32 v79, v66, v82
  187c: v_fmac_f32_e32 v78, v67, v82
  1880: v_fmac_f32_e32 v55, v68, v82
  1884: s_waitcnt vmcnt(1)
  1888: v_fmac_f32_e32 v77, v83, v82
  188c: v_fmac_f32_e32 v76, v84, v82
  1890: v_fmac_f32_e32 v75, v85, v82
  1894: v_fmac_f32_e32 v56, v86, v82
  1898: s_waitcnt vmcnt(0)
  189c: v_fmac_f32_e32 v74, v87, v82
  18a0: v_fmac_f32_e32 v73, v88, v82
  18a4: v_fmac_f32_e32 v64, v89, v82
  18a8: v_fmac_f32_e32 v60, v90, v82
  18ac: v_cmpx_lg_f32_e32 0, v81
  18b0: s_cbranch_execz 25                                   ; -> L_1918
  18b4: v_and_b32_e32 v61, 0xfff, v72
  18bc: v_add_nc_u32_e32 v61, v61, v38
  18c0: s_nop 0
  18c4: buffer_load_dwordx4 v[65:68], v61, s[28:31], 0 idxen
  18cc: buffer_load_dwordx4 v[69:72], v61, s[28:31], 0 idxen offset:16
  18d4: buffer_load_dwordx4 v[82:85], v61, s[28:31], 0 idxen offset:32
  18dc: s_waitcnt vmcnt(2)
  18e0: v_fmac_f32_e32 v80, v65, v81
  18e4: v_fmac_f32_e32 v79, v66, v81
  18e8: v_fmac_f32_e32 v78, v67, v81
  18ec: v_fmac_f32_e32 v55, v68, v81
  18f0: s_waitcnt vmcnt(1)
  18f4: v_fmac_f32_e32 v77, v69, v81
  18f8: v_fmac_f32_e32 v76, v70, v81
  18fc: v_fmac_f32_e32 v75, v71, v81
  1900: v_fmac_f32_e32 v56, v72, v81
  1904: s_waitcnt vmcnt(0)
  1908: v_fmac_f32_e32 v74, v82, v81
  190c: v_fmac_f32_e32 v73, v83, v81
  1910: v_fmac_f32_e32 v64, v84, v81
  1914: v_fmac_f32_e32 v60, v85, v81
L_1918:
  1918: s_mov_b64 exec, s[8:9]
  191c: v_mul_legacy_f32_e32 v61, v80, v57
  1920: v_fmac_f32_e32 v61, v79, v58
  1924: v_fmac_f32_e32 v61, v78, v59
  1928: v_add_f32_e32 v55, v61, v55
  192c: v_mul_legacy_f32_e32 v61, v77, v57
  1930: v_mul_legacy_f32_e32 v57, v74, v57
  1934: v_fmac_f32_e32 v61, v76, v58
  1938: v_fmac_f32_e32 v57, v73, v58
  193c: v_fmac_f32_e32 v61, v75, v59
  1940: v_fmac_f32_e32 v57, v64, v59
  1944: v_add_f32_e32 v56, v61, v56
  1948: v_add_f32_e32 v57, v57, v60
  194c: v_mov_b32_e32 v60, 0
  1950: v_mov_b32_e32 v63, v60
  1954: v_mov_b32_e32 v58, v60
  1958: s_and_saveexec_b64 s[0:1], s[0:1]
  195c: s_cbranch_execz 24                                   ; -> L_19c0
  1960: v_lshlrev_b32_e32 v51, 5, v51
  1964: s_mov_b64 s[44:45], exec
  1968: s_mov_b64 s[46:47], exec
  196c: s_nop 0
L_1970:
  1970: v_readfirstlane_b32 s8, v51
  1974: v_cmpx_eq_u32_e32 s8, v51
  1978: s_load_dwordx4 s[8:11], s[6:7], s8
  1980: s_waitcnt lgkmcnt(0)
  1984: s_nop 0
  1988: s_nop 0
  198c: s_nop 0
  1990: buffer_load_dword v58, off, s[8:11], 0
  1998: s_andn2_wrexec_b64 s[46:47], s[46:47]
  199c: s_cbranch_execnz -12                                 ; -> L_1970
  19a0: s_mov_b64 exec, s[44:45]
  19a4: s_waitcnt vmcnt(0)
  19a8: v_bfe_u32 v60, v58, 30, 1
  19b0: v_bfe_u32 v63, v58, 29, 1
  19b8: v_bfe_u32 v58, v58, 17, 12
L_19c0:
  19c0: s_mov_b64 exec, s[0:1]
  19c4: v_mul_lo_u32 v50, v50, v42
  19cc: v_add_nc_u32_e32 v59, v50, v49
  19d0: s_and_saveexec_b64 s[8:9], s[2:3]
  19d4: s_cbranch_execz 15                                   ; -> L_1a14
  19d8: s_mov_b64 s[10:11], exec
  19dc: s_mov_b64 s[44:45], exec
L_19e0:
  19e0: v_readfirstlane_b32 s0, v39
  19e4: v_cmpx_eq_u32_e32 s0, v39
  19e8: s_load_dwordx4 s[0:3], s[6:7], s0
  19f0: s_waitcnt lgkmcnt(0)
  19f4: s_nop 0
  19f8: s_nop 0
  19fc: s_nop 0
  1a00: buffer_load_dwordx3 v[49:51], v59, s[0:3], 0 offen
  1a08: s_andn2_wrexec_b64 s[44:45], s[44:45]
  1a0c: s_cbranch_execnz -12                                 ; -> L_19e0
  1a10: s_mov_b64 exec, s[10:11]
L_1a14:
  1a14: s_andn2_b64 exec, s[8:9], exec
  1a18: s_cbranch_execz 75                                   ; -> L_1b48
  1a1c: s_mov_b64 s[10:11], exec
  1a20: s_mov_b64 s[44:45], exec
  1a24: s_nop 0
L_1a28:
  1a28: v_readfirstlane_b32 s0, v39
  1a2c: v_cmpx_eq_u32_e32 s0, v39
  1a30: s_load_dwordx4 s[0:3], s[6:7], s0
  1a38: s_waitcnt lgkmcnt(0)
  1a3c: s_nop 0
  1a40: s_nop 0
  1a44: s_nop 0
  1a48: buffer_load_dwordx4 v[64:67], off, s[0:3], 0 offset:96
  1a50: s_andn2_wrexec_b64 s[44:45], s[44:45]
  1a54: s_cbranch_execnz -12                                 ; -> L_1a28
  1a58: s_mov_b64 exec, s[10:11]
  1a5c: s_mov_b64 s[10:11], exec
  1a60: s_mov_b64 s[44:45], exec
  1a64: s_nop 0
L_1a68:
  1a68: v_readfirstlane_b32 s0, v39
  1a6c: v_cmpx_eq_u32_e32 s0, v39
  1a70: s_load_dwordx4 s[0:3], s[6:7], s0
  1a78: s_waitcnt lgkmcnt(0)
  1a7c: s_nop 0
  1a80: s_nop 0
  1a84: s_nop 0
  1a88: buffer_load_dwordx3 v[68:70], off, s[0:3], 0 offset:112
  1a90: s_andn2_wrexec_b64 s[44:45], s[44:45]
  1a94: s_cbranch_execnz -12                                 ; -> L_1a68
  1a98: s_mov_b64 exec, s[10:11]
  1a9c: s_mov_b64 s[10:11], exec
  1aa0: s_mov_b64 s[44:45], exec
  1aa4: s_nop 0
L_1aa8:
  1aa8: v_readfirstlane_b32 s0, v39
  1aac: v_cmpx_eq_u32_e32 s0, v39
  1ab0: s_load_dwordx4 s[0:3], s[6:7], s0
  1ab8: s_waitcnt lgkmcnt(0)
  1abc: s_nop 0
  1ac0: s_nop 0
  1ac4: s_nop 0
  1ac8: buffer_load_dwordx2 v[49:50], v59, s[0:3], 0 offen
  1ad0: s_andn2_wrexec_b64 s[44:45], s[44:45]
  1ad4: s_cbranch_execnz -12                                 ; -> L_1aa8
  1ad8: s_mov_b64 exec, s[10:11]
  1adc: s_waitcnt vmcnt(0)
  1ae0: v_lshlrev_b32_e32 v51, 8, v50
  1ae4: v_lshrrev_b32_e32 v59, 8, v49
  1ae8: s_mov_b64 s[2:3], exec
  1aec: v_perm_b32 v49, v51, v49, 0xc060500
  1af8: v_cvt_f32_u32_e32 v51, v59
  1afc: v_cvt_f32_u32_sdwa v59, v50 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  1b04: v_cvt_f32_u32_e32 v49, v49
  1b08: v_fma_f32 v51, v51, v68, v64
  1b10: v_fma_f32 v50, v49, v69, v65
  1b18: v_fma_f32 v49, v59, v70, v66
  1b20: v_cmpx_ne_u32_e32 0, v67
  1b24: v_cmp_eq_u32_e64 s[0:1], 1, v67
  1b2c: v_cndmask_b32_e64 v59, v51, v50, s[0:1]
  1b34: v_cndmask_b32_e64 v50, v50, v49, s[0:1]
  1b3c: v_cndmask_b32_e64 v51, v49, v51, s[0:1]
  1b44: v_mov_b32_e32 v49, v59
L_1b48:
  1b48: s_mov_b64 exec, s[8:9]
  1b4c: v_cmp_eq_u32_e64 s[0:1], 0, v60
  1b54: v_mov_b32_e32 v61, 0
  1b58: v_mov_b32_e32 v59, 0
  1b5c: s_mov_b64 s[44:45], exec
  1b60: v_cmpx_ne_u32_e32 0, v60
  1b64: s_cbranch_execz 37                                   ; -> L_1bfc
  1b68: v_mov_b32_e32 v59, v58
  1b6c: s_mov_b64 s[46:47], exec
  1b70: v_cmpx_eq_u32_e32 0, v63
  1b74: s_cbranch_execz 31                                   ; -> L_1bf4
  1b78: v_lshl_add_u32 v59, v42, v58, v48
  1b80: s_mov_b64 s[2:3], exec
  1b84: s_mov_b64 s[54:55], exec
  1b88: v_and_b32_e32 v60, -4, v59
  1b8c: s_nop 0
L_1b90:
  1b90: v_readfirstlane_b32 s8, v39
  1b94: v_cmpx_eq_u32_e32 s8, v39
  1b98: s_load_dwordx4 s[8:11], s[6:7], s8
  1ba0: s_waitcnt lgkmcnt(0)
  1ba4: s_nop 0
  1ba8: s_nop 0
  1bac: s_nop 0
  1bb0: buffer_load_dword v61, v60, s[8:11], 0 offen
  1bb8: s_andn2_wrexec_b64 s[54:55], s[54:55]
  1bbc: s_cbranch_execnz -12                                 ; -> L_1b90
  1bc0: s_mov_b64 exec, s[2:3]
  1bc4: v_lshlrev_b32_e32 v59, 3, v59
  1bc8: v_mov_b32_e32 v60, 0xffff
  1bd0: v_cmp_ne_u32_e64 s[2:3], 0, v58
  1bd8: v_and_b32_e32 v59, 24, v59
  1bdc: v_cndmask_b32_e64 v60, 0xff, v60, s[2:3]
  1be8: s_waitcnt vmcnt(0)
  1bec: v_lshrrev_b32_e32 v59, v59, v61
  1bf0: v_and_b32_e32 v59, v59, v60
L_1bf4:
  1bf4: s_mov_b64 exec, s[46:47]
  1bf8: v_mov_b32_e32 v61, -1
L_1bfc:
  1bfc: s_mov_b64 exec, s[44:45]
  1c00: v_mov_b32_e32 v62, 0
  1c04: v_cmp_eq_u32_e64 s[2:3], -1, v61
  1c0c: v_mov_b32_e32 v61, v62
  1c10: v_mov_b32_e32 v60, v62
  1c14: s_xor_b64 s[2:3], s[2:3], -1
  1c18: s_and_saveexec_b64 s[2:3], s[2:3]
  1c1c: s_cbranch_execz 73                                   ; -> L_1d44
  1c20: v_mul_lo_u32 v59, v47, v42
  1c28: s_mov_b64 s[44:45], exec
  1c2c: v_add_nc_u32_e32 v48, v59, v48
  1c30: v_cmpx_eq_u32_e32 4, v47
  1c34: s_cbranch_execz 23                                   ; -> L_1c94
  1c38: s_mov_b64 s[46:47], exec
  1c3c: s_mov_b64 s[54:55], exec
L_1c40:
  1c40: v_readfirstlane_b32 s8, v39
  1c44: v_cmpx_eq_u32_e32 s8, v39
  1c48: s_load_dwordx4 s[8:11], s[6:7], s8
  1c50: s_waitcnt lgkmcnt(0)
  1c54: s_nop 0
  1c58: s_nop 0
  1c5c: s_nop 0
  1c60: buffer_load_dword v47, v48, s[8:11], 0 offen
  1c68: s_andn2_wrexec_b64 s[54:55], s[54:55]
  1c6c: s_cbranch_execnz -12                                 ; -> L_1c40
  1c70: s_mov_b64 exec, s[46:47]
  1c74: s_waitcnt vmcnt(0)
  1c78: v_bfe_u32 v59, v47, 0, 8
  1c80: v_bfe_u32 v60, v47, 8, 8
  1c88: v_bfe_u32 v61, v47, 16, 8
  1c90: v_lshrrev_b32_e32 v62, 24, v47
L_1c94:
  1c94: s_andn2_b64 exec, s[44:45], exec
  1c98: s_cbranch_execz 42                                   ; -> L_1d44
  1c9c: s_mov_b64 s[46:47], exec
  1ca0: v_cmpx_eq_u32_e32 8, v47
  1ca4: s_cbranch_execz 22                                   ; -> L_1d00
  1ca8: s_mov_b64 s[54:55], exec
  1cac: s_mov_b64 s[56:57], exec
L_1cb0:
  1cb0: v_readfirstlane_b32 s8, v39
  1cb4: v_cmpx_eq_u32_e32 s8, v39
  1cb8: s_load_dwordx4 s[8:11], s[6:7], s8
  1cc0: s_waitcnt lgkmcnt(0)
  1cc4: s_nop 0
  1cc8: s_nop 0
  1ccc: s_nop 0
  1cd0: buffer_load_dwordx2 v[64:65], v48, s[8:11], 0 offen
  1cd8: s_andn2_wrexec_b64 s[56:57], s[56:57]
  1cdc: s_cbranch_execnz -12                                 ; -> L_1cb0
  1ce0: s_mov_b64 exec, s[54:55]
  1ce4: s_waitcnt vmcnt(0)
  1ce8: v_lshrrev_b32_e32 v60, 16, v64
  1cec: v_lshrrev_b32_e32 v62, 16, v65
  1cf0: v_and_b32_e32 v59, 0xffff, v64
  1cf8: v_and_b32_e32 v61, 0xffff, v65
L_1d00:
  1d00: s_andn2_b64 exec, s[46:47], exec
  1d04: s_cbranch_execz 15                                   ; -> L_1d44
  1d08: s_mov_b64 s[54:55], exec
  1d0c: s_mov_b64 s[56:57], exec
L_1d10:
  1d10: v_readfirstlane_b32 s8, v39
  1d14: v_cmpx_eq_u32_e32 s8, v39
  1d18: s_load_dwordx4 s[8:11], s[6:7], s8
  1d20: s_waitcnt lgkmcnt(0)
  1d24: s_nop 0
  1d28: s_nop 0
  1d2c: s_nop 0
  1d30: buffer_load_dwordx4 v[59:62], v48, s[8:11], 0 offen
  1d38: s_andn2_wrexec_b64 s[56:57], s[56:57]
  1d3c: s_cbranch_execnz -12                                 ; -> L_1d10
  1d40: s_mov_b64 exec, s[54:55]
L_1d44:
  1d44: s_mov_b64 exec, s[2:3]
  1d48: v_mov_b32_e32 v47, 0
  1d4c: v_mov_b32_e32 v65, 1.0
  1d50: v_mov_b32_e32 v48, v47
  1d54: v_mov_b32_e32 v64, v47
  1d58: s_and_saveexec_b64 s[2:3], s[0:1]
  1d5c: s_cbranch_execz 32                                   ; -> L_1de0
  1d60: v_mul_lo_u32 v46, v46, v42
  1d68: s_mov_b64 s[44:45], exec
  1d6c: s_mov_b64 s[46:47], exec
  1d70: v_add_nc_u32_e32 v45, v46, v45
  1d74: s_nop 0
L_1d78:
  1d78: v_readfirstlane_b32 s8, v39
  1d7c: v_cmpx_eq_u32_e32 s8, v39
  1d80: s_load_dwordx4 s[8:11], s[6:7], s8
  1d88: s_waitcnt lgkmcnt(0)
  1d8c: s_nop 0
  1d90: s_nop 0
  1d94: s_nop 0
  1d98: buffer_load_dword v46, v45, s[8:11], 0 offen
  1da0: s_andn2_wrexec_b64 s[46:47], s[46:47]
  1da4: s_cbranch_execnz -12                                 ; -> L_1d78
  1da8: s_mov_b64 exec, s[44:45]
  1dac: s_waitcnt vmcnt(0)
  1db0: v_cvt_f32_ubyte2_e32 v48, v46
  1db4: v_cvt_f32_ubyte0_e32 v45, v46
  1db8: v_cvt_f32_ubyte1_e32 v47, v46
  1dbc: v_cvt_f32_ubyte3_e32 v46, v46
  1dc0: v_mul_legacy_f32_e32 v48, 0x3b808081, v48            ; 0x3b808081=0.003921569f
  1dc8: v_mul_legacy_f32_e32 v65, 0x3b808081, v45            ; 0x3b808081=0.003921569f
  1dd0: v_mul_legacy_f32_e32 v64, 0x3b808081, v47            ; 0x3b808081=0.003921569f
  1dd8: v_mul_legacy_f32_e32 v47, 0x3b808081, v46            ; 0x3b808081=0.003921569f
L_1de0:
  1de0: s_mov_b64 exec, s[2:3]
  1de4: v_mov_b32_e32 v45, 0
  1de8: v_mov_b32_e32 v66, 0
  1dec: s_xor_b64 s[2:3], s[0:1], -1
  1df0: s_and_saveexec_b64 s[44:45], s[2:3]
  1df4: s_cbranch_execz 36                                   ; -> L_1e88
  1df8: s_mov_b64 s[46:47], exec
  1dfc: v_cmpx_eq_u32_e32 0, v63
  1e00: s_cbranch_execz 30                                   ; -> L_1e7c
  1e04: v_lshl_add_u32 v45, v42, v58, v44
  1e0c: s_mov_b64 s[2:3], exec
  1e10: s_mov_b64 s[54:55], exec
  1e14: v_and_b32_e32 v46, -4, v45
L_1e18:
  1e18: v_readfirstlane_b32 s8, v39
  1e1c: v_cmpx_eq_u32_e32 s8, v39
  1e20: s_load_dwordx4 s[8:11], s[6:7], s8
  1e28: s_waitcnt lgkmcnt(0)
  1e2c: s_nop 0
  1e30: s_nop 0
  1e34: s_nop 0
  1e38: buffer_load_dword v63, v46, s[8:11], 0 offen
  1e40: s_andn2_wrexec_b64 s[54:55], s[54:55]
  1e44: s_cbranch_execnz -12                                 ; -> L_1e18
  1e48: s_mov_b64 exec, s[2:3]
  1e4c: v_lshlrev_b32_e32 v45, 3, v45
  1e50: v_mov_b32_e32 v46, 0xffff
  1e58: v_cmp_ne_u32_e64 s[2:3], 0, v58
  1e60: v_and_b32_e32 v45, 24, v45
  1e64: v_cndmask_b32_e64 v46, 0xff, v46, s[2:3]
  1e70: s_waitcnt vmcnt(0)
  1e74: v_lshrrev_b32_e32 v45, v45, v63
  1e78: v_and_b32_e32 v58, v45, v46
L_1e7c:
  1e7c: s_mov_b64 exec, s[46:47]
  1e80: v_mov_b32_e32 v45, -1
  1e84: v_mov_b32_e32 v66, v58
L_1e88:
  1e88: s_mov_b64 exec, s[44:45]
  1e8c: v_mov_b32_e32 v69, 0
  1e90: v_cmp_eq_u32_e64 s[2:3], -1, v45
  1e98: v_mov_b32_e32 v68, v69
  1e9c: v_mov_b32_e32 v67, v69
  1ea0: s_xor_b64 s[2:3], s[2:3], -1
  1ea4: s_and_saveexec_b64 s[2:3], s[2:3]
  1ea8: s_cbranch_execz 74                                   ; -> L_1fd4
  1eac: v_mul_lo_u32 v45, v43, v42
  1eb4: s_mov_b64 s[44:45], exec
  1eb8: v_add_nc_u32_e32 v44, v45, v44
  1ebc: v_cmpx_eq_u32_e32 4, v43
  1ec0: s_cbranch_execz 24                                   ; -> L_1f24
  1ec4: s_mov_b64 s[46:47], exec
  1ec8: s_mov_b64 s[54:55], exec
  1ecc: s_nop 0
L_1ed0:
  1ed0: v_readfirstlane_b32 s8, v39
  1ed4: v_cmpx_eq_u32_e32 s8, v39
  1ed8: s_load_dwordx4 s[8:11], s[6:7], s8
  1ee0: s_waitcnt lgkmcnt(0)
  1ee4: s_nop 0
  1ee8: s_nop 0
  1eec: s_nop 0
  1ef0: buffer_load_dword v43, v44, s[8:11], 0 offen
  1ef8: s_andn2_wrexec_b64 s[54:55], s[54:55]
  1efc: s_cbranch_execnz -12                                 ; -> L_1ed0
  1f00: s_mov_b64 exec, s[46:47]
  1f04: s_waitcnt vmcnt(0)
  1f08: v_bfe_u32 v66, v43, 0, 8
  1f10: v_bfe_u32 v67, v43, 8, 8
  1f18: v_bfe_u32 v68, v43, 16, 8
  1f20: v_lshrrev_b32_e32 v69, 24, v43
L_1f24:
  1f24: s_andn2_b64 exec, s[44:45], exec
  1f28: s_cbranch_execz 42                                   ; -> L_1fd4
  1f2c: s_mov_b64 s[46:47], exec
  1f30: v_cmpx_eq_u32_e32 8, v43
  1f34: s_cbranch_execz 22                                   ; -> L_1f90
  1f38: s_mov_b64 s[54:55], exec
  1f3c: s_mov_b64 s[56:57], exec
L_1f40:
  1f40: v_readfirstlane_b32 s8, v39
  1f44: v_cmpx_eq_u32_e32 s8, v39
  1f48: s_load_dwordx4 s[8:11], s[6:7], s8
  1f50: s_waitcnt lgkmcnt(0)
  1f54: s_nop 0
  1f58: s_nop 0
  1f5c: s_nop 0
  1f60: buffer_load_dwordx2 v[45:46], v44, s[8:11], 0 offen
  1f68: s_andn2_wrexec_b64 s[56:57], s[56:57]
  1f6c: s_cbranch_execnz -12                                 ; -> L_1f40
  1f70: s_mov_b64 exec, s[54:55]
  1f74: s_waitcnt vmcnt(0)
  1f78: v_lshrrev_b32_e32 v67, 16, v45
  1f7c: v_lshrrev_b32_e32 v69, 16, v46
  1f80: v_and_b32_e32 v66, 0xffff, v45
  1f88: v_and_b32_e32 v68, 0xffff, v46
L_1f90:
  1f90: s_andn2_b64 exec, s[46:47], exec
  1f94: s_cbranch_execz 15                                   ; -> L_1fd4
  1f98: s_mov_b64 s[54:55], exec
  1f9c: s_mov_b64 s[56:57], exec
L_1fa0:
  1fa0: v_readfirstlane_b32 s8, v39
  1fa4: v_cmpx_eq_u32_e32 s8, v39
  1fa8: s_load_dwordx4 s[8:11], s[6:7], s8
  1fb0: s_waitcnt lgkmcnt(0)
  1fb4: s_nop 0
  1fb8: s_nop 0
  1fbc: s_nop 0
  1fc0: buffer_load_dwordx4 v[66:69], v44, s[8:11], 0 offen
  1fc8: s_andn2_wrexec_b64 s[56:57], s[56:57]
  1fcc: s_cbranch_execnz -12                                 ; -> L_1fa0
  1fd0: s_mov_b64 exec, s[54:55]
L_1fd4:
  1fd4: s_mov_b64 exec, s[2:3]
  1fd8: v_mov_b32_e32 v71, 0
  1fdc: v_mov_b32_e32 v74, 1.0
  1fe0: v_mov_b32_e32 v72, v71
  1fe4: v_mov_b32_e32 v73, v71
  1fe8: s_and_saveexec_b64 s[8:9], s[0:1]
  1fec: s_cbranch_execz 32                                   ; -> L_2070
  1ff0: v_mul_lo_u32 v41, v41, v42
  1ff8: s_mov_b64 s[10:11], exec
  1ffc: s_mov_b64 s[44:45], exec
  2000: v_add_nc_u32_e32 v40, v41, v40
  2004: s_nop 0
L_2008:
  2008: v_readfirstlane_b32 s0, v39
  200c: v_cmpx_eq_u32_e32 s0, v39
  2010: s_load_dwordx4 s[0:3], s[6:7], s0
  2018: s_waitcnt lgkmcnt(0)
  201c: s_nop 0
  2020: s_nop 0
  2024: s_nop 0
  2028: buffer_load_dword v41, v40, s[0:3], 0 offen
  2030: s_andn2_wrexec_b64 s[44:45], s[44:45]
  2034: s_cbranch_execnz -12                                 ; -> L_2008
  2038: s_mov_b64 exec, s[10:11]
  203c: s_waitcnt vmcnt(0)
  2040: v_cvt_f32_ubyte0_e32 v39, v41
  2044: v_cvt_f32_ubyte1_e32 v40, v41
  2048: v_cvt_f32_ubyte2_e32 v42, v41
  204c: v_cvt_f32_ubyte3_e32 v41, v41
  2050: v_mul_legacy_f32_e32 v74, 0x3b808081, v39            ; 0x3b808081=0.003921569f
  2058: v_mul_legacy_f32_e32 v73, 0x3b808081, v40            ; 0x3b808081=0.003921569f
  2060: v_mul_legacy_f32_e32 v72, 0x3b808081, v42            ; 0x3b808081=0.003921569f
  2068: v_mul_legacy_f32_e32 v71, 0x3b808081, v41            ; 0x3b808081=0.003921569f
L_2070:
  2070: s_mov_b64 exec, s[8:9]
  2074: s_waitcnt vmcnt(0)
  2078: v_and_b32_e32 v39, 0xfff, v59
  2080: s_mov_b64 s[0:1], exec
  2084: v_add_nc_u32_e32 v43, v39, v38
  2088: buffer_load_dwordx4 v[39:42], v43, s[28:31], 0 idxen
  2090: buffer_load_dwordx4 v[75:78], v43, s[28:31], 0 idxen offset:16
  2098: buffer_load_dwordx4 v[79:82], v43, s[28:31], 0 idxen offset:32
  20a0: s_waitcnt vmcnt(2)
  20a4: v_mul_legacy_f32_e32 v58, v39, v65
  20a8: v_mul_legacy_f32_e32 v45, v40, v65
  20ac: v_mul_legacy_f32_e32 v44, v41, v65
  20b0: v_mul_legacy_f32_e32 v40, v42, v65
  20b4: s_waitcnt vmcnt(1)
  20b8: v_mul_legacy_f32_e32 v63, v75, v65
  20bc: v_mul_legacy_f32_e32 v46, v76, v65
  20c0: v_mul_legacy_f32_e32 v43, v77, v65
  20c4: v_mul_legacy_f32_e32 v39, v78, v65
  20c8: s_waitcnt vmcnt(0)
  20cc: v_mul_legacy_f32_e32 v70, v79, v65
  20d0: v_mul_legacy_f32_e32 v59, v80, v65
  20d4: v_mul_legacy_f32_e32 v42, v81, v65
  20d8: v_mul_legacy_f32_e32 v41, v82, v65
  20dc: v_cmpx_lg_f32_e32 0, v64
  20e0: s_cbranch_execz 0xbb                                 ; -> L_23d0
  20e4: v_and_b32_e32 v60, 0xfff, v60
  20ec: s_mov_b64 s[2:3], exec
  20f0: v_add_nc_u32_e32 v60, v60, v38
  20f4: buffer_load_dwordx4 v[75:78], v60, s[28:31], 0 idxen
  20fc: buffer_load_dwordx4 v[79:82], v60, s[28:31], 0 idxen offset:16
  2104: buffer_load_dwordx4 v[83:86], v60, s[28:31], 0 idxen offset:32
  210c: s_waitcnt vmcnt(2)
  2110: v_fmac_f32_e32 v58, v75, v64
  2114: v_fmac_f32_e32 v45, v76, v64
  2118: v_fmac_f32_e32 v44, v77, v64
  211c: v_fmac_f32_e32 v40, v78, v64
  2120: s_waitcnt vmcnt(1)
  2124: v_fmac_f32_e32 v63, v79, v64
  2128: v_fmac_f32_e32 v46, v80, v64
  212c: v_fmac_f32_e32 v43, v81, v64
  2130: v_fmac_f32_e32 v39, v82, v64
  2134: s_waitcnt vmcnt(0)
  2138: v_fmac_f32_e32 v70, v83, v64
  213c: v_fmac_f32_e32 v59, v84, v64
  2140: v_fmac_f32_e32 v42, v85, v64
  2144: v_fmac_f32_e32 v41, v86, v64
  2148: v_cmpx_lg_f32_e32 0, v48
  214c: s_cbranch_execz 0xa0                                 ; -> L_23d0
  2150: v_and_b32_e32 v60, 0xfff, v61
  2158: s_mov_b64 s[8:9], exec
  215c: v_add_nc_u32_e32 v60, v60, v38
  2160: buffer_load_dwordx4 v[75:78], v60, s[28:31], 0 idxen
  2168: buffer_load_dwordx4 v[79:82], v60, s[28:31], 0 idxen offset:16
  2170: buffer_load_dwordx4 v[83:86], v60, s[28:31], 0 idxen offset:32
  2178: s_waitcnt vmcnt(2)
  217c: v_fmac_f32_e32 v58, v75, v48
  2180: v_fmac_f32_e32 v45, v76, v48
  2184: v_fmac_f32_e32 v44, v77, v48
  2188: v_fmac_f32_e32 v40, v78, v48
  218c: s_waitcnt vmcnt(1)
  2190: v_fmac_f32_e32 v63, v79, v48
  2194: v_fmac_f32_e32 v46, v80, v48
  2198: v_fmac_f32_e32 v43, v81, v48
  219c: v_fmac_f32_e32 v39, v82, v48
  21a0: s_waitcnt vmcnt(0)
  21a4: v_fmac_f32_e32 v70, v83, v48
  21a8: v_fmac_f32_e32 v59, v84, v48
  21ac: v_fmac_f32_e32 v42, v85, v48
  21b0: v_fmac_f32_e32 v41, v86, v48
  21b4: v_cmpx_lg_f32_e32 0, v47
  21b8: s_cbranch_execz 0x85                                 ; -> L_23d0
  21bc: v_and_b32_e32 v48, 0xfff, v62
  21c4: s_mov_b64 s[10:11], exec
  21c8: v_add_nc_u32_e32 v48, v48, v38
  21cc: buffer_load_dwordx4 v[75:78], v48, s[28:31], 0 idxen
  21d4: buffer_load_dwordx4 v[79:82], v48, s[28:31], 0 idxen offset:16
  21dc: buffer_load_dwordx4 v[83:86], v48, s[28:31], 0 idxen offset:32
  21e4: s_waitcnt vmcnt(2)
  21e8: v_fmac_f32_e32 v58, v75, v47
  21ec: v_fmac_f32_e32 v45, v76, v47
  21f0: v_fmac_f32_e32 v44, v77, v47
  21f4: v_fmac_f32_e32 v40, v78, v47
  21f8: s_waitcnt vmcnt(1)
  21fc: v_fmac_f32_e32 v63, v79, v47
  2200: v_fmac_f32_e32 v46, v80, v47
  2204: v_fmac_f32_e32 v43, v81, v47
  2208: v_fmac_f32_e32 v39, v82, v47
  220c: s_waitcnt vmcnt(0)
  2210: v_fmac_f32_e32 v70, v83, v47
  2214: v_fmac_f32_e32 v59, v84, v47
  2218: v_fmac_f32_e32 v42, v85, v47
  221c: v_fmac_f32_e32 v41, v86, v47
  2220: v_cmpx_lg_f32_e32 0, v74
  2224: s_cbranch_execz 0x6a                                 ; -> L_23d0
  2228: v_and_b32_e32 v47, 0xfff, v66
  2230: s_mov_b64 s[44:45], exec
  2234: v_add_nc_u32_e32 v47, v47, v38
  2238: buffer_load_dwordx4 v[75:78], v47, s[28:31], 0 idxen
  2240: buffer_load_dwordx4 v[79:82], v47, s[28:31], 0 idxen offset:16
  2248: buffer_load_dwordx4 v[83:86], v47, s[28:31], 0 idxen offset:32
  2250: s_waitcnt vmcnt(2)
  2254: v_fmac_f32_e32 v58, v75, v74
  2258: v_fmac_f32_e32 v45, v76, v74
  225c: v_fmac_f32_e32 v44, v77, v74
  2260: v_fmac_f32_e32 v40, v78, v74
  2264: s_waitcnt vmcnt(1)
  2268: v_fmac_f32_e32 v63, v79, v74
  226c: v_fmac_f32_e32 v46, v80, v74
  2270: v_fmac_f32_e32 v43, v81, v74
  2274: v_fmac_f32_e32 v39, v82, v74
  2278: s_waitcnt vmcnt(0)
  227c: v_fmac_f32_e32 v70, v83, v74
  2280: v_fmac_f32_e32 v59, v84, v74
  2284: v_fmac_f32_e32 v42, v85, v74
  2288: v_fmac_f32_e32 v41, v86, v74
  228c: v_cmpx_lg_f32_e32 0, v73
  2290: s_cbranch_execz 79                                   ; -> L_23d0
  2294: v_and_b32_e32 v47, 0xfff, v67
  229c: s_mov_b64 s[46:47], exec
  22a0: v_add_nc_u32_e32 v47, v47, v38
  22a4: buffer_load_dwordx4 v[64:67], v47, s[28:31], 0 idxen
  22ac: buffer_load_dwordx4 v[74:77], v47, s[28:31], 0 idxen offset:16
  22b4: buffer_load_dwordx4 v[78:81], v47, s[28:31], 0 idxen offset:32
  22bc: s_waitcnt vmcnt(2)
  22c0: v_fmac_f32_e32 v58, v64, v73
  22c4: v_fmac_f32_e32 v45, v65, v73
  22c8: v_fmac_f32_e32 v44, v66, v73
  22cc: v_fmac_f32_e32 v40, v67, v73
  22d0: s_waitcnt vmcnt(1)
  22d4: v_fmac_f32_e32 v63, v74, v73
  22d8: v_fmac_f32_e32 v46, v75, v73
  22dc: v_fmac_f32_e32 v43, v76, v73
  22e0: v_fmac_f32_e32 v39, v77, v73
  22e4: s_waitcnt vmcnt(0)
  22e8: v_fmac_f32_e32 v70, v78, v73
  22ec: v_fmac_f32_e32 v59, v79, v73
  22f0: v_fmac_f32_e32 v42, v80, v73
  22f4: v_fmac_f32_e32 v41, v81, v73
  22f8: v_cmpx_lg_f32_e32 0, v72
  22fc: s_cbranch_execz 52                                   ; -> L_23d0
  2300: v_and_b32_e32 v47, 0xfff, v68
  2308: s_mov_b64 s[54:55], exec
  230c: v_add_nc_u32_e32 v47, v47, v38
  2310: buffer_load_dwordx4 v[64:67], v47, s[28:31], 0 idxen
  2318: buffer_load_dwordx4 v[73:76], v47, s[28:31], 0 idxen offset:16
  2320: buffer_load_dwordx4 v[77:80], v47, s[28:31], 0 idxen offset:32
  2328: s_waitcnt vmcnt(2)
  232c: v_fmac_f32_e32 v58, v64, v72
  2330: v_fmac_f32_e32 v45, v65, v72
  2334: v_fmac_f32_e32 v44, v66, v72
  2338: v_fmac_f32_e32 v40, v67, v72
  233c: s_waitcnt vmcnt(1)
  2340: v_fmac_f32_e32 v63, v73, v72
  2344: v_fmac_f32_e32 v46, v74, v72
  2348: v_fmac_f32_e32 v43, v75, v72
  234c: v_fmac_f32_e32 v39, v76, v72
  2350: s_waitcnt vmcnt(0)
  2354: v_fmac_f32_e32 v70, v77, v72
  2358: v_fmac_f32_e32 v59, v78, v72
  235c: v_fmac_f32_e32 v42, v79, v72
  2360: v_fmac_f32_e32 v41, v80, v72
  2364: v_cmpx_lg_f32_e32 0, v71
  2368: s_cbranch_execz 25                                   ; -> L_23d0
  236c: v_and_b32_e32 v47, 0xfff, v69
  2374: v_add_nc_u32_e32 v38, v47, v38
  2378: s_nop 0
  237c: buffer_load_dwordx4 v[64:67], v38, s[28:31], 0 idxen
  2384: buffer_load_dwordx4 v[72:75], v38, s[28:31], 0 idxen offset:16
  238c: buffer_load_dwordx4 v[76:79], v38, s[28:31], 0 idxen offset:32
  2394: s_waitcnt vmcnt(2)
  2398: v_fmac_f32_e32 v58, v64, v71
  239c: v_fmac_f32_e32 v45, v65, v71
  23a0: v_fmac_f32_e32 v44, v66, v71
  23a4: v_fmac_f32_e32 v40, v67, v71
  23a8: s_waitcnt vmcnt(1)
  23ac: v_fmac_f32_e32 v63, v72, v71
  23b0: v_fmac_f32_e32 v46, v73, v71
  23b4: v_fmac_f32_e32 v43, v74, v71
  23b8: v_fmac_f32_e32 v39, v75, v71
  23bc: s_waitcnt vmcnt(0)
  23c0: v_fmac_f32_e32 v70, v76, v71
  23c4: v_fmac_f32_e32 v59, v77, v71
  23c8: v_fmac_f32_e32 v42, v78, v71
  23cc: v_fmac_f32_e32 v41, v79, v71
L_23d0:
  23d0: s_mov_b64 exec, s[0:1]
  23d4: s_nop 0
  23d8: s_nop 0
  23dc: buffer_load_dword v31, v31, s[40:43], 0 idxen offset:56
  23e4: v_mul_legacy_f32_e32 v38, v58, v49
  23e8: v_mul_legacy_f32_e32 v47, v63, v49
  23ec: v_mul_legacy_f32_e32 v48, v52, v35
  23f0: v_fmac_f32_e32 v38, v45, v50
  23f4: v_mul_legacy_f32_e32 v45, v70, v49
  23f8: v_fmac_f32_e32 v47, v46, v50
  23fc: v_fmac_f32_e32 v48, v55, v36
  2400: v_fmac_f32_e32 v38, v44, v51
  2404: v_mul_legacy_f32_e32 v44, v54, v35
  2408: v_fmac_f32_e32 v45, v59, v50
  240c: v_fmac_f32_e32 v47, v43, v51
  2410: v_mul_legacy_f32_e32 v35, v53, v35
  2414: v_add_f32_e32 v38, v38, v40
  2418: v_fmac_f32_e32 v44, v56, v36
  241c: v_fmac_f32_e32 v45, v42, v51
  2420: v_add_f32_e32 v39, v47, v39
  2424: v_fmac_f32_e32 v35, v57, v36
  2428: v_fmac_f32_e32 v48, v38, v37
  242c: v_add_f32_e32 v36, v45, v41
  2430: v_fmac_f32_e32 v44, v39, v37
  2434: v_mul_legacy_f32_e32 v38, v48, v23
  2438: v_fmac_f32_e32 v35, v36, v37
  243c: v_fmac_f32_e32 v38, v44, v20
  2440: v_fmac_f32_e32 v38, v35, v17
  2444: s_waitcnt vmcnt(0)
  2448: v_add_f32_e32 v31, v38, v31
  244c: v_cmp_lt_f32_e64 s[0:1], v34, v31
  2454: v_cndmask_b32_e64 v32, 1.0, v32, s[0:1]
  245c: v_cndmask_b32_e64 v35, 1.0, 0.5, s[0:1]
L_2464:
  2464: s_mov_b64 exec, s[52:53]
  2468: v_cmp_le_f32_e64 s[0:1], 0, v32
  2470: v_cmp_ne_u32_e64 s[2:3], -1, v30
  2478: v_mov_b32_e32 v31, -1
  247c: s_and_b64 s[0:1], s[2:3], s[0:1]
  2480: s_and_saveexec_b64 s[40:41], s[0:1]
  2484: s_cbranch_execz 0x95                                 ; -> L_26dc
  2488: buffer_load_dword v30, v30, s[36:39], 0 idxen
  2490: v_mov_b32_e32 v31, -1
  2494: s_mov_b64 s[42:43], exec
  2498: s_waitcnt vmcnt(0)
  249c: v_cmpx_ne_u32_e32 -1, v30
  24a0: s_cbranch_execz 0x8e                                 ; -> L_26dc
  24a4: s_nop 0
  24a8: s_nop 0
  24ac: s_nop 0
  24b0: buffer_load_dword v34, v33, s[32:35], 0 idxen offset:4
  24b8: buffer_load_dword v30, v30, s[12:15], 0 idxen offset:76
  24c0: s_load_dwordx4 s[36:39], s[4:5], 0x4e0
  24c8: v_cvt_f32_f16_e32 v33, v29
  24cc: s_mov_b64 s[2:3], exec
  24d0: s_waitcnt vmcnt(1)
  24d4: v_lshlrev_b32_e32 v31, 7, v34
  24d8: s_waitcnt vmcnt(0), lgkmcnt(0)
  24dc: buffer_load_dword v36, v[30:31], s[36:39], 0 idxen offen offset:52
  24e4: s_waitcnt vmcnt(0)
  24e8: v_cmpx_ge_f32_e32 v32, v36
  24ec: s_cbranch_execz 36                                   ; -> L_2580
  24f0: v_or_b32_e32 v33, 56, v31
  24f4: v_mov_b32_e32 v32, v30
  24f8: v_mul_legacy_f32_e32 v35, s62, v35
  24fc: v_cvt_f32_f16_sdwa v37, v29 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  2504: buffer_load_dword v36, v[32:33], s[36:39], 0 idxen offen
  250c: v_or_b32_e32 v33, 44, v31
  2510: buffer_load_dword v32, v[32:33], s[36:39], 0 idxen offen
  2518: s_waitcnt vmcnt(1)
  251c: v_rcp_f32_e32 v33, v36
  2520: s_waitcnt vmcnt(0)
  2524: v_cmp_lt_f32_e64 s[0:1], 0, v32
  252c: v_mul_legacy_f32_e64 v33, v35, v33 clamp
  2534: v_cndmask_b32_e64 v32, 0, v35, s[0:1]
  253c: v_cmp_lt_f32_e64 s[0:1], 0, v36
  2544: v_max_f32_e32 v35, 0, v37
  2548: v_cndmask_b32_e64 v36, 0, v33, s[0:1]
  2550: v_fma_mix_f32 v33, v32, 1.0, v29 op_sel_hi:[0,0,1]
  2558: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  2560: v_fma_mixlo_f16 v29, v36, 1.0, v35
  2568: v_cvt_f16_f32_e32 v32, v33
  256c: v_lshlrev_b32_e32 v29, 16, v29
  2570: v_or_b32_sdwa v29, v29, v32 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  2578: buffer_store_dword v29, v0, s[16:19], 0 idxen offset:100
L_2580:
  2580: s_mov_b64 exec, s[2:3]
  2584: v_mov_b32_e32 v35, v30
  2588: v_or_b32_e32 v36, 20, v31
  258c: v_mov_b32_e32 v29, 1.0
  2590: s_mov_b64 s[4:5], exec
  2594: buffer_load_dword v32, v[35:36], s[36:39], 0 idxen offen
  259c: s_waitcnt vmcnt(0)
  25a0: v_cmpx_le_f32_e32 0, v32
  25a4: s_cbranch_execz 40                                   ; -> L_2648
  25a8: v_mov_b32_e32 v35, v30
  25ac: v_or_b32_e32 v36, 16, v31
  25b0: s_load_dwordx8 s[8:15], s[48:49], 0xa0
  25b8: v_sub_f32_e32 v32, v11, v32
  25bc: s_mov_b32 s2, 0x14500000                             ; 0x14500000=f16(0,0.0010529)
  25c4: s_mov_b32 s3, 0
  25c8: buffer_load_dword v29, v[35:36], s[36:39], 0 idxen offen
  25d0: v_lshl_add_u32 v35, v34, 1, v34
  25d8: v_lshl_add_u32 v34, v34, 3, v35
  25e0: v_lshl_add_u32 v35, v7, 5, v7
  25e8: v_add3_u32 v34, v35, v34, 5
  25f0: s_waitcnt lgkmcnt(0)
  25f4: s_bfe_u32 s0, s10, 0x10000e
  25fc: s_bfe_u32 s1, s11, 0x4000c
  2604: s_add_i32 s0, s0, 1
  2608: v_cvt_f32_u32_e32 v34, v34
  260c: s_lshr_b32 s0, s0, s1
  2610: s_mov_b32 s1, 0xc00000
  2618: v_cvt_f32_u32_e32 v35, s0
  261c: s_movk_i32 s0, 0x92
  2620: v_add_f32_e32 v34, 0.5, v34
  2624: v_rcp_iflag_f32_e32 v35, v35
  2628: v_mul_legacy_f32_e32 v34, v35, v34
  262c: s_waitcnt vmcnt(0)
  2630: v_rcp_f32_e32 v29, v29
  2634: v_mul_legacy_f32_e64 v29, v32, v29 clamp
  263c: image_sample_lz v29, [v29,v34], s[8:15], s[0:3] dmask:0x1 dim:SQ_RSRC_IMG_2D
L_2648:
  2648: s_mov_b64 exec, s[4:5]
  264c: v_mov_b32_e32 v34, v30
  2650: v_or_b32_e32 v35, 44, v31
  2654: s_mov_b64 s[0:1], exec
  2658: buffer_load_dword v32, v[34:35], s[36:39], 0 idxen offen
  2660: v_mov_b32_e32 v34, 1.0
  2664: s_waitcnt vmcnt(0)
  2668: v_cmpx_lt_f32_e32 0, v32
  266c: s_cbranch_execz 10                                   ; -> L_2698
  2670: v_or_b32_e32 v31, 48, v31
  2674: s_nop 0
  2678: s_nop 0
  267c: buffer_load_dword v30, v[30:31], s[36:39], 0 idxen offen
  2684: v_rcp_f32_e32 v31, v32
  2688: s_waitcnt vmcnt(0)
  268c: v_sub_f32_e32 v30, v33, v30
  2690: v_mad_legacy_f32 v34, -v30, v31, 1.0 clamp
L_2698:
  2698: s_mov_b64 exec, s[0:1]
  269c: v_mul_legacy_f32_e32 v29, v34, v29
  26a0: v_mov_b32_e32 v31, 0
  26a4: s_mov_b64 s[0:1], exec
  26a8: v_cmpx_lt_f32_e32 0, v29
  26ac: s_cbranch_execz 11                                   ; -> L_26dc
  26b0: v_max_f32_e64 v29, v29, v29 clamp
  26b8: v_mov_b32_e32 v31, -1
  26bc: v_mul_legacy_f32_e32 v29, 0x437f0000, v29            ; 0x437f0000=255f
  26c4: v_cvt_u32_f32_e32 v29, v29
  26c8: v_perm_b32 v28, v29, v28, 0x4020100
  26d4: buffer_store_dword v28, v0, s[16:19], 0 idxen offset:96
L_26dc:
  26dc: s_mov_b64 exec, s[40:41]
  26e0: v_mov_b32_e32 v32, 0
  26e4: s_mov_b64 s[12:13], exec
  26e8: v_cmpx_eq_u32_e32 -1, v31
  26ec: s_cbranch_execz 0x95e                                ; -> L_4c68
  26f0: v_lshrrev_b32_e32 v28, 1, v8
  26f4: v_and_b32_e32 v28, 1, v28
  26f8: v_cmp_eq_u32_e64 s[0:1], 1, v28
  2700: s_and_b64 s[0:1], vcc, s[0:1]
  2704: s_and_saveexec_b64 s[14:15], s[0:1]
  2708: s_cbranch_execz 0x953                                ; -> L_4c58
  270c: buffer_load_dword v28, v27, s[32:35], 0 idxen
  2714: buffer_load_dword v42, v27, s[32:35], 0 idxen offset:56
  271c: buffer_load_dword v29, v27, s[32:35], 0 idxen offset:60
  2724: s_mov_b32 s0, 8
  2728: v_mul_legacy_f32_e32 v31, 0x43480000, v13            ; 0x43480000=200f
  2730: v_lshlrev_b32_sdwa v30, s0, v25 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  2738: v_lshlrev_b32_e32 v33, 24, v26
  273c: v_and_b32_e32 v32, 0xffff, v25
  2744: v_mov_b32_e32 v35, 0
  2748: v_fmac_f32_e32 v31, 0x42c80000, v12                  ; 0x42c80000=100f
  2750: v_lshrrev_b32_e32 v54, 16, v25
  2754: v_or3_b32 v30, v33, v32, v30
  275c: v_mov_b32_e32 v34, v35
  2760: v_fmac_f32_e32 v31, 0x43960000, v14                  ; 0x43960000=300f
  2768: v_cvt_f32_u32_e32 v30, v30
  276c: v_add_f32_e32 v30, v31, v30
  2770: v_cvt_u32_f32_e32 v25, v30
  2774: s_waitcnt vmcnt(2)
  2778: v_and_b32_e32 v33, 12, v28
  277c: s_waitcnt vmcnt(0)
  2780: v_lshlrev_b32_e32 v31, 5, v29
  2784: v_cmp_eq_u32_e32 vcc, 12, v33
  2788: v_mov_b32_e32 v33, v35
  278c: s_and_saveexec_b64 s[4:5], vcc
  2790: s_cbranch_execz 23                                   ; -> L_27f0
  2794: v_lshlrev_b32_e32 v29, 5, v42
  2798: s_mov_b64 s[8:9], exec
  279c: s_mov_b64 s[10:11], exec
L_27a0:
  27a0: v_readfirstlane_b32 s0, v29
  27a4: v_cmpx_eq_u32_e32 s0, v29
  27a8: s_load_dwordx4 s[0:3], s[6:7], s0
  27b0: s_waitcnt lgkmcnt(0)
  27b4: s_nop 0
  27b8: s_nop 0
  27bc: s_nop 0
  27c0: buffer_load_dword v30, off, s[0:3], 0
  27c8: s_andn2_wrexec_b64 s[10:11], s[10:11]
  27cc: s_cbranch_execnz -12                                 ; -> L_27a0
  27d0: s_mov_b64 exec, s[8:9]
  27d4: s_waitcnt vmcnt(0)
  27d8: v_bfe_u32 v35, v30, 30, 1
  27e0: v_bfe_u32 v34, v30, 29, 1
  27e8: v_bfe_u32 v33, v30, 17, 12
L_27f0:
  27f0: s_mov_b64 exec, s[4:5]
  27f4: buffer_load_dword v49, v27, s[32:35], 0 idxen offset:68
  27fc: buffer_load_dword v48, v27, s[32:35], 0 idxen offset:64
  2804: v_and_b32_e32 v28, 1, v28
  2808: v_cmp_eq_u32_e64 s[0:1], 0, v28
  2810: s_waitcnt vmcnt(1)
  2814: v_mul_lo_u32 v29, v49, v32
  281c: s_waitcnt vmcnt(0)
  2820: v_add_nc_u32_e32 v36, v29, v48
  2824: s_and_saveexec_b64 s[4:5], s[0:1]
  2828: s_cbranch_execz 16                                   ; -> L_286c
  282c: s_mov_b64 s[2:3], exec
  2830: s_mov_b64 s[36:37], exec
  2834: s_nop 0
L_2838:
  2838: v_readfirstlane_b32 s8, v31
  283c: v_cmpx_eq_u32_e32 s8, v31
  2840: s_load_dwordx4 s[8:11], s[6:7], s8
  2848: s_waitcnt lgkmcnt(0)
  284c: s_nop 0
  2850: s_nop 0
  2854: s_nop 0
  2858: buffer_load_dwordx3 v[28:30], v36, s[8:11], 0 offen
  2860: s_andn2_wrexec_b64 s[36:37], s[36:37]
  2864: s_cbranch_execnz -12                                 ; -> L_2838
  2868: s_mov_b64 exec, s[2:3]
L_286c:
  286c: s_andn2_b64 exec, s[4:5], exec
  2870: s_cbranch_execz 75                                   ; -> L_29a0
  2874: s_mov_b64 s[2:3], exec
  2878: s_mov_b64 s[36:37], exec
  287c: s_nop 0
L_2880:
  2880: v_readfirstlane_b32 s8, v31
  2884: v_cmpx_eq_u32_e32 s8, v31
  2888: s_load_dwordx4 s[8:11], s[6:7], s8
  2890: s_waitcnt lgkmcnt(0)
  2894: s_nop 0
  2898: s_nop 0
  289c: s_nop 0
  28a0: buffer_load_dwordx4 v[37:40], off, s[8:11], 0 offset:96
  28a8: s_andn2_wrexec_b64 s[36:37], s[36:37]
  28ac: s_cbranch_execnz -12                                 ; -> L_2880
  28b0: s_mov_b64 exec, s[2:3]
  28b4: s_mov_b64 s[2:3], exec
  28b8: s_mov_b64 s[36:37], exec
  28bc: s_nop 0
L_28c0:
  28c0: v_readfirstlane_b32 s8, v31
  28c4: v_cmpx_eq_u32_e32 s8, v31
  28c8: s_load_dwordx4 s[8:11], s[6:7], s8
  28d0: s_waitcnt lgkmcnt(0)
  28d4: s_nop 0
  28d8: s_nop 0
  28dc: s_nop 0
  28e0: buffer_load_dwordx3 v[43:45], off, s[8:11], 0 offset:112
  28e8: s_andn2_wrexec_b64 s[36:37], s[36:37]
  28ec: s_cbranch_execnz -12                                 ; -> L_28c0
  28f0: s_mov_b64 exec, s[2:3]
  28f4: s_mov_b64 s[2:3], exec
  28f8: s_mov_b64 s[36:37], exec
  28fc: s_nop 0
L_2900:
  2900: v_readfirstlane_b32 s8, v31
  2904: v_cmpx_eq_u32_e32 s8, v31
  2908: s_load_dwordx4 s[8:11], s[6:7], s8
  2910: s_waitcnt lgkmcnt(0)
  2914: s_nop 0
  2918: s_nop 0
  291c: s_nop 0
  2920: buffer_load_dwordx2 v[28:29], v36, s[8:11], 0 offen
  2928: s_andn2_wrexec_b64 s[36:37], s[36:37]
  292c: s_cbranch_execnz -12                                 ; -> L_2900
  2930: s_mov_b64 exec, s[2:3]
  2934: s_waitcnt vmcnt(0)
  2938: v_lshlrev_b32_e32 v30, 8, v29
  293c: v_lshrrev_b32_e32 v36, 8, v28
  2940: s_mov_b64 s[8:9], exec
  2944: v_perm_b32 v28, v30, v28, 0xc060500
  2950: v_cvt_f32_u32_e32 v30, v36
  2954: v_cvt_f32_u32_sdwa v36, v29 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  295c: v_cvt_f32_u32_e32 v28, v28
  2960: v_fma_f32 v30, v30, v43, v37
  2968: v_fma_f32 v29, v28, v44, v38
  2970: v_fma_f32 v28, v36, v45, v39
  2978: v_cmpx_ne_u32_e32 0, v40
  297c: v_cmp_eq_u32_e64 s[2:3], 1, v40
  2984: v_cndmask_b32_e64 v36, v30, v29, s[2:3]
  298c: v_cndmask_b32_e64 v29, v29, v28, s[2:3]
  2994: v_cndmask_b32_e64 v30, v28, v30, s[2:3]
  299c: v_mov_b32_e32 v28, v36
L_29a0:
  29a0: s_mov_b64 exec, s[4:5]
  29a4: s_nop 0
  29a8: s_nop 0
  29ac: buffer_load_dword v40, v27, s[32:35], 0 idxen offset:104
  29b4: v_cmp_eq_u32_e64 s[2:3], 0, v35
  29bc: v_mov_b32_e32 v36, 0
  29c0: v_mov_b32_e32 v55, 0
  29c4: s_mov_b64 s[36:37], exec
  29c8: v_cmpx_ne_u32_e32 0, v35
  29cc: s_cbranch_execz 37                                   ; -> L_2a64
  29d0: v_mov_b32_e32 v55, v33
  29d4: s_mov_b64 s[38:39], exec
  29d8: v_cmpx_eq_u32_e32 0, v34
  29dc: s_cbranch_execz 31                                   ; -> L_2a5c
  29e0: s_waitcnt vmcnt(0)
  29e4: v_lshl_add_u32 v35, v32, v33, v40
  29ec: s_mov_b64 s[4:5], exec
  29f0: s_mov_b64 s[40:41], exec
  29f4: v_and_b32_e32 v36, -4, v35
L_29f8:
  29f8: v_readfirstlane_b32 s8, v31
  29fc: v_cmpx_eq_u32_e32 s8, v31
  2a00: s_load_dwordx4 s[8:11], s[6:7], s8
  2a08: s_waitcnt lgkmcnt(0)
  2a0c: s_nop 0
  2a10: s_nop 0
  2a14: s_nop 0
  2a18: buffer_load_dword v37, v36, s[8:11], 0 offen
  2a20: s_andn2_wrexec_b64 s[40:41], s[40:41]
  2a24: s_cbranch_execnz -12                                 ; -> L_29f8
  2a28: s_mov_b64 exec, s[4:5]
  2a2c: v_lshlrev_b32_e32 v35, 3, v35
  2a30: v_mov_b32_e32 v36, 0xffff
  2a38: v_cmp_ne_u32_e64 s[4:5], 0, v33
  2a40: v_and_b32_e32 v35, 24, v35
  2a44: v_cndmask_b32_e64 v36, 0xff, v36, s[4:5]
  2a50: s_waitcnt vmcnt(0)
  2a54: v_lshrrev_b32_e32 v35, v35, v37
  2a58: v_and_b32_e32 v55, v35, v36
L_2a5c:
  2a5c: s_mov_b64 exec, s[38:39]
  2a60: v_mov_b32_e32 v36, -1
L_2a64:
  2a64: s_mov_b64 exec, s[36:37]
  2a68: s_nop 0
  2a6c: s_nop 0
  2a70: buffer_load_dword v43, v27, s[32:35], 0 idxen offset:108
  2a78: v_mov_b32_e32 v58, 0
  2a7c: v_cmp_eq_u32_e64 s[4:5], -1, v36
  2a84: v_mov_b32_e32 v57, v58
  2a88: v_mov_b32_e32 v56, v58
  2a8c: s_xor_b64 s[4:5], s[4:5], -1
  2a90: s_and_saveexec_b64 s[4:5], s[4:5]
  2a94: s_cbranch_execz 75                                   ; -> L_2bc4
  2a98: s_waitcnt vmcnt(0)
  2a9c: v_mul_lo_u32 v35, v43, v32
  2aa4: s_mov_b64 s[36:37], exec
  2aa8: v_add_nc_u32_e32 v35, v35, v40
  2aac: v_cmpx_eq_u32_e32 4, v43
  2ab0: s_cbranch_execz 24                                   ; -> L_2b14
  2ab4: s_mov_b64 s[38:39], exec
  2ab8: s_mov_b64 s[40:41], exec
  2abc: s_nop 0
L_2ac0:
  2ac0: v_readfirstlane_b32 s8, v31
  2ac4: v_cmpx_eq_u32_e32 s8, v31
  2ac8: s_load_dwordx4 s[8:11], s[6:7], s8
  2ad0: s_waitcnt lgkmcnt(0)
  2ad4: s_nop 0
  2ad8: s_nop 0
  2adc: s_nop 0
  2ae0: buffer_load_dword v36, v35, s[8:11], 0 offen
  2ae8: s_andn2_wrexec_b64 s[40:41], s[40:41]
  2aec: s_cbranch_execnz -12                                 ; -> L_2ac0
  2af0: s_mov_b64 exec, s[38:39]
  2af4: s_waitcnt vmcnt(0)
  2af8: v_bfe_u32 v55, v36, 0, 8
  2b00: v_bfe_u32 v56, v36, 8, 8
  2b08: v_bfe_u32 v57, v36, 16, 8
  2b10: v_lshrrev_b32_e32 v58, 24, v36
L_2b14:
  2b14: s_andn2_b64 exec, s[36:37], exec
  2b18: s_cbranch_execz 42                                   ; -> L_2bc4
  2b1c: s_mov_b64 s[38:39], exec
  2b20: v_cmpx_eq_u32_e32 8, v43
  2b24: s_cbranch_execz 22                                   ; -> L_2b80
  2b28: s_mov_b64 s[40:41], exec
  2b2c: s_mov_b64 s[42:43], exec
L_2b30:
  2b30: v_readfirstlane_b32 s8, v31
  2b34: v_cmpx_eq_u32_e32 s8, v31
  2b38: s_load_dwordx4 s[8:11], s[6:7], s8
  2b40: s_waitcnt lgkmcnt(0)
  2b44: s_nop 0
  2b48: s_nop 0
  2b4c: s_nop 0
  2b50: buffer_load_dwordx2 v[36:37], v35, s[8:11], 0 offen
  2b58: s_andn2_wrexec_b64 s[42:43], s[42:43]
  2b5c: s_cbranch_execnz -12                                 ; -> L_2b30
  2b60: s_mov_b64 exec, s[40:41]
  2b64: s_waitcnt vmcnt(0)
  2b68: v_lshrrev_b32_e32 v56, 16, v36
  2b6c: v_lshrrev_b32_e32 v58, 16, v37
  2b70: v_and_b32_e32 v55, 0xffff, v36
  2b78: v_and_b32_e32 v57, 0xffff, v37
L_2b80:
  2b80: s_andn2_b64 exec, s[38:39], exec
  2b84: s_cbranch_execz 15                                   ; -> L_2bc4
  2b88: s_mov_b64 s[40:41], exec
  2b8c: s_mov_b64 s[42:43], exec
L_2b90:
  2b90: v_readfirstlane_b32 s8, v31
  2b94: v_cmpx_eq_u32_e32 s8, v31
  2b98: s_load_dwordx4 s[8:11], s[6:7], s8
  2ba0: s_waitcnt lgkmcnt(0)
  2ba4: s_nop 0
  2ba8: s_nop 0
  2bac: s_nop 0
  2bb0: buffer_load_dwordx4 v[55:58], v35, s[8:11], 0 offen
  2bb8: s_andn2_wrexec_b64 s[42:43], s[42:43]
  2bbc: s_cbranch_execnz -12                                 ; -> L_2b90
  2bc0: s_mov_b64 exec, s[40:41]
L_2bc4:
  2bc4: s_mov_b64 exec, s[4:5]
  2bc8: buffer_load_dword v45, v27, s[32:35], 0 idxen offset:88
  2bd0: buffer_load_dword v46, v27, s[32:35], 0 idxen offset:92
  2bd8: v_mov_b32_e32 v51, 0
  2bdc: v_mov_b32_e32 v59, 1.0
  2be0: v_mov_b32_e32 v52, v51
  2be4: v_mov_b32_e32 v53, v51
  2be8: s_and_saveexec_b64 s[4:5], s[2:3]
  2bec: s_cbranch_execz 32                                   ; -> L_2c70
  2bf0: s_waitcnt vmcnt(0)
  2bf4: v_mul_lo_u32 v35, v46, v32
  2bfc: s_mov_b64 s[36:37], exec
  2c00: s_mov_b64 s[38:39], exec
  2c04: v_add_nc_u32_e32 v35, v35, v45
L_2c08:
  2c08: v_readfirstlane_b32 s8, v31
  2c0c: v_cmpx_eq_u32_e32 s8, v31
  2c10: s_load_dwordx4 s[8:11], s[6:7], s8
  2c18: s_waitcnt lgkmcnt(0)
  2c1c: s_nop 0
  2c20: s_nop 0
  2c24: s_nop 0
  2c28: buffer_load_dword v36, v35, s[8:11], 0 offen
  2c30: s_andn2_wrexec_b64 s[38:39], s[38:39]
  2c34: s_cbranch_execnz -12                                 ; -> L_2c08
  2c38: s_mov_b64 exec, s[36:37]
  2c3c: s_waitcnt vmcnt(0)
  2c40: v_cvt_f32_ubyte0_e32 v35, v36
  2c44: v_cvt_f32_ubyte1_e32 v37, v36
  2c48: v_cvt_f32_ubyte2_e32 v38, v36
  2c4c: v_cvt_f32_ubyte3_e32 v36, v36
  2c50: v_mul_legacy_f32_e32 v59, 0x3b808081, v35            ; 0x3b808081=0.003921569f
  2c58: v_mul_legacy_f32_e32 v53, 0x3b808081, v37            ; 0x3b808081=0.003921569f
  2c60: v_mul_legacy_f32_e32 v52, 0x3b808081, v38            ; 0x3b808081=0.003921569f
  2c68: v_mul_legacy_f32_e32 v51, 0x3b808081, v36            ; 0x3b808081=0.003921569f
L_2c70:
  2c70: s_mov_b64 exec, s[4:5]
  2c74: buffer_load_dword v41, v27, s[32:35], 0 idxen offset:112
  2c7c: v_mov_b32_e32 v35, 0
  2c80: v_mov_b32_e32 v60, 0
  2c84: s_xor_b64 s[4:5], s[2:3], -1
  2c88: s_and_saveexec_b64 s[36:37], s[4:5]
  2c8c: s_cbranch_execz 38                                   ; -> L_2d28
  2c90: s_mov_b64 s[38:39], exec
  2c94: v_cmpx_eq_u32_e32 0, v34
  2c98: s_cbranch_execz 32                                   ; -> L_2d1c
  2c9c: s_waitcnt vmcnt(0)
  2ca0: v_lshl_add_u32 v34, v32, v33, v41
  2ca8: s_mov_b64 s[4:5], exec
  2cac: s_mov_b64 s[40:41], exec
  2cb0: v_and_b32_e32 v35, -4, v34
  2cb4: s_nop 0
L_2cb8:
  2cb8: v_readfirstlane_b32 s8, v31
  2cbc: v_cmpx_eq_u32_e32 s8, v31
  2cc0: s_load_dwordx4 s[8:11], s[6:7], s8
  2cc8: s_waitcnt lgkmcnt(0)
  2ccc: s_nop 0
  2cd0: s_nop 0
  2cd4: s_nop 0
  2cd8: buffer_load_dword v36, v35, s[8:11], 0 offen
  2ce0: s_andn2_wrexec_b64 s[40:41], s[40:41]
  2ce4: s_cbranch_execnz -12                                 ; -> L_2cb8
  2ce8: s_mov_b64 exec, s[4:5]
  2cec: v_lshlrev_b32_e32 v34, 3, v34
  2cf0: v_mov_b32_e32 v35, 0xffff
  2cf8: v_cmp_ne_u32_e64 s[4:5], 0, v33
  2d00: v_and_b32_e32 v34, 24, v34
  2d04: v_cndmask_b32_e64 v33, 0xff, v35, s[4:5]
  2d10: s_waitcnt vmcnt(0)
  2d14: v_lshrrev_b32_e32 v34, v34, v36
  2d18: v_and_b32_e32 v33, v34, v33
L_2d1c:
  2d1c: s_mov_b64 exec, s[38:39]
  2d20: v_mov_b32_e32 v35, -1
  2d24: v_mov_b32_e32 v60, v33
L_2d28:
  2d28: s_mov_b64 exec, s[36:37]
  2d2c: buffer_load_dword v44, v27, s[32:35], 0 idxen offset:116
  2d34: v_mov_b32_e32 v63, 0
  2d38: v_cmp_eq_u32_e64 s[4:5], -1, v35
  2d40: v_mov_b32_e32 v62, v63
  2d44: v_mov_b32_e32 v61, v63
  2d48: s_xor_b64 s[4:5], s[4:5], -1
  2d4c: s_and_saveexec_b64 s[4:5], s[4:5]
  2d50: s_cbranch_execz 74                                   ; -> L_2e7c
  2d54: s_waitcnt vmcnt(0)
  2d58: v_mul_lo_u32 v33, v44, v32
  2d60: s_mov_b64 s[36:37], exec
  2d64: v_add_nc_u32_e32 v33, v33, v41
  2d68: v_cmpx_eq_u32_e32 4, v44
  2d6c: s_cbranch_execz 23                                   ; -> L_2dcc
  2d70: s_mov_b64 s[38:39], exec
  2d74: s_mov_b64 s[40:41], exec
L_2d78:
  2d78: v_readfirstlane_b32 s8, v31
  2d7c: v_cmpx_eq_u32_e32 s8, v31
  2d80: s_load_dwordx4 s[8:11], s[6:7], s8
  2d88: s_waitcnt lgkmcnt(0)
  2d8c: s_nop 0
  2d90: s_nop 0
  2d94: s_nop 0
  2d98: buffer_load_dword v34, v33, s[8:11], 0 offen
  2da0: s_andn2_wrexec_b64 s[40:41], s[40:41]
  2da4: s_cbranch_execnz -12                                 ; -> L_2d78
  2da8: s_mov_b64 exec, s[38:39]
  2dac: s_waitcnt vmcnt(0)
  2db0: v_bfe_u32 v60, v34, 0, 8
  2db8: v_bfe_u32 v61, v34, 8, 8
  2dc0: v_bfe_u32 v62, v34, 16, 8
  2dc8: v_lshrrev_b32_e32 v63, 24, v34
L_2dcc:
  2dcc: s_andn2_b64 exec, s[36:37], exec
  2dd0: s_cbranch_execz 42                                   ; -> L_2e7c
  2dd4: s_mov_b64 s[38:39], exec
  2dd8: v_cmpx_eq_u32_e32 8, v44
  2ddc: s_cbranch_execz 22                                   ; -> L_2e38
  2de0: s_mov_b64 s[40:41], exec
  2de4: s_mov_b64 s[42:43], exec
L_2de8:
  2de8: v_readfirstlane_b32 s8, v31
  2dec: v_cmpx_eq_u32_e32 s8, v31
  2df0: s_load_dwordx4 s[8:11], s[6:7], s8
  2df8: s_waitcnt lgkmcnt(0)
  2dfc: s_nop 0
  2e00: s_nop 0
  2e04: s_nop 0
  2e08: buffer_load_dwordx2 v[34:35], v33, s[8:11], 0 offen
  2e10: s_andn2_wrexec_b64 s[42:43], s[42:43]
  2e14: s_cbranch_execnz -12                                 ; -> L_2de8
  2e18: s_mov_b64 exec, s[40:41]
  2e1c: s_waitcnt vmcnt(0)
  2e20: v_lshrrev_b32_e32 v61, 16, v34
  2e24: v_lshrrev_b32_e32 v63, 16, v35
  2e28: v_and_b32_e32 v60, 0xffff, v34
  2e30: v_and_b32_e32 v62, 0xffff, v35
L_2e38:
  2e38: s_andn2_b64 exec, s[38:39], exec
  2e3c: s_cbranch_execz 15                                   ; -> L_2e7c
  2e40: s_mov_b64 s[40:41], exec
  2e44: s_mov_b64 s[42:43], exec
L_2e48:
  2e48: v_readfirstlane_b32 s8, v31
  2e4c: v_cmpx_eq_u32_e32 s8, v31
  2e50: s_load_dwordx4 s[8:11], s[6:7], s8
  2e58: s_waitcnt lgkmcnt(0)
  2e5c: s_nop 0
  2e60: s_nop 0
  2e64: s_nop 0
  2e68: buffer_load_dwordx4 v[60:63], v33, s[8:11], 0 offen
  2e70: s_andn2_wrexec_b64 s[42:43], s[42:43]
  2e74: s_cbranch_execnz -12                                 ; -> L_2e48
  2e78: s_mov_b64 exec, s[40:41]
L_2e7c:
  2e7c: s_mov_b64 exec, s[4:5]
  2e80: buffer_load_dword v47, v27, s[32:35], 0 idxen offset:96
  2e88: buffer_load_dword v50, v27, s[32:35], 0 idxen offset:100
  2e90: v_mov_b32_e32 v64, 0
  2e94: v_mov_b32_e32 v67, 1.0
  2e98: v_mov_b32_e32 v65, v64
  2e9c: v_mov_b32_e32 v66, v64
  2ea0: s_and_saveexec_b64 s[2:3], s[2:3]
  2ea4: s_cbranch_execz 32                                   ; -> L_2f28
  2ea8: s_waitcnt vmcnt(0)
  2eac: v_mul_lo_u32 v27, v50, v32
  2eb4: s_mov_b64 s[4:5], exec
  2eb8: s_mov_b64 s[32:33], exec
  2ebc: v_add_nc_u32_e32 v27, v27, v47
L_2ec0:
  2ec0: v_readfirstlane_b32 s8, v31
  2ec4: v_cmpx_eq_u32_e32 s8, v31
  2ec8: s_load_dwordx4 s[8:11], s[6:7], s8
  2ed0: s_waitcnt lgkmcnt(0)
  2ed4: s_nop 0
  2ed8: s_nop 0
  2edc: s_nop 0
  2ee0: buffer_load_dword v32, v27, s[8:11], 0 offen
  2ee8: s_andn2_wrexec_b64 s[32:33], s[32:33]
  2eec: s_cbranch_execnz -12                                 ; -> L_2ec0
  2ef0: s_mov_b64 exec, s[4:5]
  2ef4: s_waitcnt vmcnt(0)
  2ef8: v_cvt_f32_ubyte0_e32 v27, v32
  2efc: v_cvt_f32_ubyte1_e32 v33, v32
  2f00: v_cvt_f32_ubyte2_e32 v34, v32
  2f04: v_cvt_f32_ubyte3_e32 v32, v32
  2f08: v_mul_legacy_f32_e32 v67, 0x3b808081, v27            ; 0x3b808081=0.003921569f
  2f10: v_mul_legacy_f32_e32 v66, 0x3b808081, v33            ; 0x3b808081=0.003921569f
  2f18: v_mul_legacy_f32_e32 v65, 0x3b808081, v34            ; 0x3b808081=0.003921569f
  2f20: v_mul_legacy_f32_e32 v64, 0x3b808081, v32            ; 0x3b808081=0.003921569f
L_2f28:
  2f28: s_mov_b64 exec, s[2:3]
  2f2c: s_waitcnt vmcnt(6)
  2f30: v_and_b32_e32 v27, 0xfff, v55
  2f38: s_mov_b64 s[2:3], exec
  2f3c: v_add_nc_u32_e32 v27, v27, v24
  2f40: buffer_load_dwordx3 v[32:34], v27, s[28:31], 0 idxen
  2f48: buffer_load_dwordx3 v[68:70], v27, s[28:31], 0 idxen offset:16
  2f50: buffer_load_dwordx3 v[71:73], v27, s[28:31], 0 idxen offset:32
  2f58: s_waitcnt vmcnt(2)
  2f5c: v_mul_legacy_f32_e32 v39, v32, v59
  2f60: v_mul_legacy_f32_e32 v38, v33, v59
  2f64: v_mul_legacy_f32_e32 v36, v34, v59
  2f68: s_waitcnt vmcnt(1)
  2f6c: v_mul_legacy_f32_e32 v37, v68, v59
  2f70: v_mul_legacy_f32_e32 v35, v69, v59
  2f74: v_mul_legacy_f32_e32 v33, v70, v59
  2f78: s_waitcnt vmcnt(0)
  2f7c: v_mul_legacy_f32_e32 v34, v71, v59
  2f80: v_mul_legacy_f32_e32 v32, v72, v59
  2f84: v_mul_legacy_f32_e32 v27, v73, v59
  2f88: v_cmpx_lg_f32_e32 0, v53
  2f8c: s_cbranch_execz 0xa6                                 ; -> L_3228
  2f90: v_and_b32_e32 v55, 0xfff, v56
  2f98: s_mov_b64 s[4:5], exec
  2f9c: v_add_nc_u32_e32 v55, v55, v24
  2fa0: buffer_load_dwordx3 v[68:70], v55, s[28:31], 0 idxen
  2fa8: buffer_load_dwordx3 v[71:73], v55, s[28:31], 0 idxen offset:16
  2fb0: buffer_load_dwordx3 v[74:76], v55, s[28:31], 0 idxen offset:32
  2fb8: s_waitcnt vmcnt(2)
  2fbc: v_fmac_f32_e32 v39, v68, v53
  2fc0: v_fmac_f32_e32 v38, v69, v53
  2fc4: v_fmac_f32_e32 v36, v70, v53
  2fc8: s_waitcnt vmcnt(1)
  2fcc: v_fmac_f32_e32 v37, v71, v53
  2fd0: v_fmac_f32_e32 v35, v72, v53
  2fd4: v_fmac_f32_e32 v33, v73, v53
  2fd8: s_waitcnt vmcnt(0)
  2fdc: v_fmac_f32_e32 v34, v74, v53
  2fe0: v_fmac_f32_e32 v32, v75, v53
  2fe4: v_fmac_f32_e32 v27, v76, v53
  2fe8: v_cmpx_lg_f32_e32 0, v52
  2fec: s_cbranch_execz 0x8e                                 ; -> L_3228
  2ff0: v_and_b32_e32 v53, 0xfff, v57
  2ff8: s_mov_b64 s[8:9], exec
  2ffc: v_add_nc_u32_e32 v53, v53, v24
  3000: buffer_load_dwordx3 v[55:57], v53, s[28:31], 0 idxen
  3008: buffer_load_dwordx3 v[68:70], v53, s[28:31], 0 idxen offset:16
  3010: buffer_load_dwordx3 v[71:73], v53, s[28:31], 0 idxen offset:32
  3018: s_waitcnt vmcnt(2)
  301c: v_fmac_f32_e32 v39, v55, v52
  3020: v_fmac_f32_e32 v38, v56, v52
  3024: v_fmac_f32_e32 v36, v57, v52
  3028: s_waitcnt vmcnt(1)
  302c: v_fmac_f32_e32 v37, v68, v52
  3030: v_fmac_f32_e32 v35, v69, v52
  3034: v_fmac_f32_e32 v33, v70, v52
  3038: s_waitcnt vmcnt(0)
  303c: v_fmac_f32_e32 v34, v71, v52
  3040: v_fmac_f32_e32 v32, v72, v52
  3044: v_fmac_f32_e32 v27, v73, v52
  3048: v_cmpx_lg_f32_e32 0, v51
  304c: s_cbranch_execz 0x76                                 ; -> L_3228
  3050: v_and_b32_e32 v52, 0xfff, v58
  3058: s_mov_b64 s[10:11], exec
  305c: v_add_nc_u32_e32 v52, v52, v24
  3060: buffer_load_dwordx3 v[55:57], v52, s[28:31], 0 idxen
  3068: buffer_load_dwordx3 v[68:70], v52, s[28:31], 0 idxen offset:16
  3070: buffer_load_dwordx3 v[71:73], v52, s[28:31], 0 idxen offset:32
  3078: s_waitcnt vmcnt(2)
  307c: v_fmac_f32_e32 v39, v55, v51
  3080: v_fmac_f32_e32 v38, v56, v51
  3084: v_fmac_f32_e32 v36, v57, v51
  3088: s_waitcnt vmcnt(1)
  308c: v_fmac_f32_e32 v37, v68, v51
  3090: v_fmac_f32_e32 v35, v69, v51
  3094: v_fmac_f32_e32 v33, v70, v51
  3098: s_waitcnt vmcnt(0)
  309c: v_fmac_f32_e32 v34, v71, v51
  30a0: v_fmac_f32_e32 v32, v72, v51
  30a4: v_fmac_f32_e32 v27, v73, v51
  30a8: v_cmpx_lg_f32_e32 0, v67
  30ac: s_cbranch_execz 94                                   ; -> L_3228
  30b0: v_and_b32_e32 v51, 0xfff, v60
  30b8: s_mov_b64 s[32:33], exec
  30bc: v_add_nc_u32_e32 v58, v51, v24
  30c0: buffer_load_dwordx3 v[51:53], v58, s[28:31], 0 idxen
  30c8: buffer_load_dwordx3 v[55:57], v58, s[28:31], 0 idxen offset:16
  30d0: buffer_load_dwordx3 v[58:60], v58, s[28:31], 0 idxen offset:32
  30d8: s_waitcnt vmcnt(2)
  30dc: v_fmac_f32_e32 v39, v51, v67
  30e0: v_fmac_f32_e32 v38, v52, v67
  30e4: v_fmac_f32_e32 v36, v53, v67
  30e8: s_waitcnt vmcnt(1)
  30ec: v_fmac_f32_e32 v37, v55, v67
  30f0: v_fmac_f32_e32 v35, v56, v67
  30f4: v_fmac_f32_e32 v33, v57, v67
  30f8: s_waitcnt vmcnt(0)
  30fc: v_fmac_f32_e32 v34, v58, v67
  3100: v_fmac_f32_e32 v32, v59, v67
  3104: v_fmac_f32_e32 v27, v60, v67
  3108: v_cmpx_lg_f32_e32 0, v66
  310c: s_cbranch_execz 70                                   ; -> L_3228
  3110: v_and_b32_e32 v51, 0xfff, v61
  3118: s_mov_b64 s[34:35], exec
  311c: v_add_nc_u32_e32 v58, v51, v24
  3120: buffer_load_dwordx3 v[51:53], v58, s[28:31], 0 idxen
  3128: buffer_load_dwordx3 v[55:57], v58, s[28:31], 0 idxen offset:16
  3130: buffer_load_dwordx3 v[58:60], v58, s[28:31], 0 idxen offset:32
  3138: s_waitcnt vmcnt(2)
  313c: v_fmac_f32_e32 v39, v51, v66
  3140: v_fmac_f32_e32 v38, v52, v66
  3144: v_fmac_f32_e32 v36, v53, v66
  3148: s_waitcnt vmcnt(1)
  314c: v_fmac_f32_e32 v37, v55, v66
  3150: v_fmac_f32_e32 v35, v56, v66
  3154: v_fmac_f32_e32 v33, v57, v66
  3158: s_waitcnt vmcnt(0)
  315c: v_fmac_f32_e32 v34, v58, v66
  3160: v_fmac_f32_e32 v32, v59, v66
  3164: v_fmac_f32_e32 v27, v60, v66
  3168: v_cmpx_lg_f32_e32 0, v65
  316c: s_cbranch_execz 46                                   ; -> L_3228
  3170: v_and_b32_e32 v51, 0xfff, v62
  3178: s_mov_b64 s[36:37], exec
  317c: v_add_nc_u32_e32 v58, v51, v24
  3180: buffer_load_dwordx3 v[51:53], v58, s[28:31], 0 idxen
  3188: buffer_load_dwordx3 v[55:57], v58, s[28:31], 0 idxen offset:16
  3190: buffer_load_dwordx3 v[58:60], v58, s[28:31], 0 idxen offset:32
  3198: s_waitcnt vmcnt(2)
  319c: v_fmac_f32_e32 v39, v51, v65
  31a0: v_fmac_f32_e32 v38, v52, v65
  31a4: v_fmac_f32_e32 v36, v53, v65
  31a8: s_waitcnt vmcnt(1)
  31ac: v_fmac_f32_e32 v37, v55, v65
  31b0: v_fmac_f32_e32 v35, v56, v65
  31b4: v_fmac_f32_e32 v33, v57, v65
  31b8: s_waitcnt vmcnt(0)
  31bc: v_fmac_f32_e32 v34, v58, v65
  31c0: v_fmac_f32_e32 v32, v59, v65
  31c4: v_fmac_f32_e32 v27, v60, v65
  31c8: v_cmpx_lg_f32_e32 0, v64
  31cc: s_cbranch_execz 22                                   ; -> L_3228
  31d0: v_and_b32_e32 v51, 0xfff, v63
  31d8: v_add_nc_u32_e32 v58, v51, v24
  31dc: s_nop 0
  31e0: buffer_load_dwordx3 v[51:53], v58, s[28:31], 0 idxen
  31e8: buffer_load_dwordx3 v[55:57], v58, s[28:31], 0 idxen offset:16
  31f0: buffer_load_dwordx3 v[58:60], v58, s[28:31], 0 idxen offset:32
  31f8: s_waitcnt vmcnt(2)
  31fc: v_fmac_f32_e32 v39, v51, v64
  3200: v_fmac_f32_e32 v38, v52, v64
  3204: v_fmac_f32_e32 v36, v53, v64
  3208: s_waitcnt vmcnt(1)
  320c: v_fmac_f32_e32 v37, v55, v64
  3210: v_fmac_f32_e32 v35, v56, v64
  3214: v_fmac_f32_e32 v33, v57, v64
  3218: s_waitcnt vmcnt(0)
  321c: v_fmac_f32_e32 v34, v58, v64
  3220: v_fmac_f32_e32 v32, v59, v64
  3224: v_fmac_f32_e32 v27, v60, v64
L_3228:
  3228: s_mov_b64 exec, s[2:3]
  322c: v_mov_b32_e32 v57, 0
  3230: v_mov_b32_e32 v56, v57
  3234: v_mov_b32_e32 v55, v57
  3238: s_and_saveexec_b64 s[2:3], vcc
  323c: s_cbranch_execz 24                                   ; -> L_32a0
  3240: v_lshlrev_b32_e32 v51, 5, v42
  3244: s_mov_b64 s[4:5], exec
  3248: s_mov_b64 s[32:33], exec
  324c: s_nop 0
L_3250:
  3250: v_readfirstlane_b32 s8, v51
  3254: v_cmpx_eq_u32_e32 s8, v51
  3258: s_load_dwordx4 s[8:11], s[6:7], s8
  3260: s_waitcnt lgkmcnt(0)
  3264: s_nop 0
  3268: s_nop 0
  326c: s_nop 0
  3270: buffer_load_dword v52, off, s[8:11], 0
  3278: s_andn2_wrexec_b64 s[32:33], s[32:33]
  327c: s_cbranch_execnz -12                                 ; -> L_3250
  3280: s_mov_b64 exec, s[4:5]
  3284: s_waitcnt vmcnt(0)
  3288: v_bfe_u32 v57, v52, 30, 1
  3290: v_bfe_u32 v56, v52, 29, 1
  3298: v_bfe_u32 v55, v52, 17, 12
L_32a0:
  32a0: s_mov_b64 exec, s[2:3]
  32a4: v_mul_lo_u32 v51, v49, v54
  32ac: v_add_nc_u32_e32 v58, v51, v48
  32b0: s_and_saveexec_b64 s[4:5], s[0:1]
  32b4: s_cbranch_execz 15                                   ; -> L_32f4
  32b8: s_mov_b64 s[2:3], exec
  32bc: s_mov_b64 s[32:33], exec
L_32c0:
  32c0: v_readfirstlane_b32 s8, v31
  32c4: v_cmpx_eq_u32_e32 s8, v31
  32c8: s_load_dwordx4 s[8:11], s[6:7], s8
  32d0: s_waitcnt lgkmcnt(0)
  32d4: s_nop 0
  32d8: s_nop 0
  32dc: s_nop 0
  32e0: buffer_load_dwordx3 v[51:53], v58, s[8:11], 0 offen
  32e8: s_andn2_wrexec_b64 s[32:33], s[32:33]
  32ec: s_cbranch_execnz -12                                 ; -> L_32c0
  32f0: s_mov_b64 exec, s[2:3]
L_32f4:
  32f4: s_andn2_b64 exec, s[4:5], exec
  32f8: s_cbranch_execz 75                                   ; -> L_3428
  32fc: s_mov_b64 s[2:3], exec
  3300: s_mov_b64 s[32:33], exec
  3304: s_nop 0
L_3308:
  3308: v_readfirstlane_b32 s8, v31
  330c: v_cmpx_eq_u32_e32 s8, v31
  3310: s_load_dwordx4 s[8:11], s[6:7], s8
  3318: s_waitcnt lgkmcnt(0)
  331c: s_nop 0
  3320: s_nop 0
  3324: s_nop 0
  3328: buffer_load_dwordx4 v[59:62], off, s[8:11], 0 offset:96
  3330: s_andn2_wrexec_b64 s[32:33], s[32:33]
  3334: s_cbranch_execnz -12                                 ; -> L_3308
  3338: s_mov_b64 exec, s[2:3]
  333c: s_mov_b64 s[2:3], exec
  3340: s_mov_b64 s[32:33], exec
  3344: s_nop 0
L_3348:
  3348: v_readfirstlane_b32 s8, v31
  334c: v_cmpx_eq_u32_e32 s8, v31
  3350: s_load_dwordx4 s[8:11], s[6:7], s8
  3358: s_waitcnt lgkmcnt(0)
  335c: s_nop 0
  3360: s_nop 0
  3364: s_nop 0
  3368: buffer_load_dwordx3 v[63:65], off, s[8:11], 0 offset:112
  3370: s_andn2_wrexec_b64 s[32:33], s[32:33]
  3374: s_cbranch_execnz -12                                 ; -> L_3348
  3378: s_mov_b64 exec, s[2:3]
  337c: s_mov_b64 s[2:3], exec
  3380: s_mov_b64 s[32:33], exec
  3384: s_nop 0
L_3388:
  3388: v_readfirstlane_b32 s8, v31
  338c: v_cmpx_eq_u32_e32 s8, v31
  3390: s_load_dwordx4 s[8:11], s[6:7], s8
  3398: s_waitcnt lgkmcnt(0)
  339c: s_nop 0
  33a0: s_nop 0
  33a4: s_nop 0
  33a8: buffer_load_dwordx2 v[51:52], v58, s[8:11], 0 offen
  33b0: s_andn2_wrexec_b64 s[32:33], s[32:33]
  33b4: s_cbranch_execnz -12                                 ; -> L_3388
  33b8: s_mov_b64 exec, s[2:3]
  33bc: s_waitcnt vmcnt(0)
  33c0: v_lshlrev_b32_e32 v53, 8, v52
  33c4: v_lshrrev_b32_e32 v58, 8, v51
  33c8: s_mov_b64 s[8:9], exec
  33cc: v_perm_b32 v51, v53, v51, 0xc060500
  33d8: v_cvt_f32_u32_e32 v53, v58
  33dc: v_cvt_f32_u32_sdwa v58, v52 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  33e4: v_cvt_f32_u32_e32 v51, v51
  33e8: v_fma_f32 v53, v53, v63, v59
  33f0: v_fma_f32 v52, v51, v64, v60
  33f8: v_fma_f32 v51, v58, v65, v61
  3400: v_cmpx_ne_u32_e32 0, v62
  3404: v_cmp_eq_u32_e64 s[2:3], 1, v62
  340c: v_cndmask_b32_e64 v58, v53, v52, s[2:3]
  3414: v_cndmask_b32_e64 v52, v52, v51, s[2:3]
  341c: v_cndmask_b32_e64 v53, v51, v53, s[2:3]
  3424: v_mov_b32_e32 v51, v58
L_3428:
  3428: s_mov_b64 exec, s[4:5]
  342c: v_cmp_eq_u32_e64 s[2:3], 0, v57
  3434: v_mov_b32_e32 v58, 0
  3438: v_mov_b32_e32 v62, 0
  343c: s_mov_b64 s[32:33], exec
  3440: v_cmpx_ne_u32_e32 0, v57
  3444: s_cbranch_execz 37                                   ; -> L_34dc
  3448: v_mov_b32_e32 v62, v55
  344c: s_mov_b64 s[34:35], exec
  3450: v_cmpx_eq_u32_e32 0, v56
  3454: s_cbranch_execz 31                                   ; -> L_34d4
  3458: v_lshl_add_u32 v57, v54, v55, v40
  3460: s_mov_b64 s[4:5], exec
  3464: s_mov_b64 s[36:37], exec
  3468: v_and_b32_e32 v58, -4, v57
  346c: s_nop 0
L_3470:
  3470: v_readfirstlane_b32 s8, v31
  3474: v_cmpx_eq_u32_e32 s8, v31
  3478: s_load_dwordx4 s[8:11], s[6:7], s8
  3480: s_waitcnt lgkmcnt(0)
  3484: s_nop 0
  3488: s_nop 0
  348c: s_nop 0
  3490: buffer_load_dword v59, v58, s[8:11], 0 offen
  3498: s_andn2_wrexec_b64 s[36:37], s[36:37]
  349c: s_cbranch_execnz -12                                 ; -> L_3470
  34a0: s_mov_b64 exec, s[4:5]
  34a4: v_lshlrev_b32_e32 v57, 3, v57
  34a8: v_mov_b32_e32 v58, 0xffff
  34b0: v_cmp_ne_u32_e64 s[4:5], 0, v55
  34b8: v_and_b32_e32 v57, 24, v57
  34bc: v_cndmask_b32_e64 v58, 0xff, v58, s[4:5]
  34c8: s_waitcnt vmcnt(0)
  34cc: v_lshrrev_b32_e32 v57, v57, v59
  34d0: v_and_b32_e32 v62, v57, v58
L_34d4:
  34d4: s_mov_b64 exec, s[34:35]
  34d8: v_mov_b32_e32 v58, -1
L_34dc:
  34dc: s_mov_b64 exec, s[32:33]
  34e0: v_mov_b32_e32 v65, 0
  34e4: v_cmp_eq_u32_e64 s[4:5], -1, v58
  34ec: v_mov_b32_e32 v64, v65
  34f0: v_mov_b32_e32 v63, v65
  34f4: s_xor_b64 s[4:5], s[4:5], -1
  34f8: s_and_saveexec_b64 s[4:5], s[4:5]
  34fc: s_cbranch_execz 73                                   ; -> L_3624
  3500: v_mul_lo_u32 v57, v43, v54
  3508: s_mov_b64 s[32:33], exec
  350c: v_add_nc_u32_e32 v57, v57, v40
  3510: v_cmpx_eq_u32_e32 4, v43
  3514: s_cbranch_execz 23                                   ; -> L_3574
  3518: s_mov_b64 s[34:35], exec
  351c: s_mov_b64 s[36:37], exec
L_3520:
  3520: v_readfirstlane_b32 s8, v31
  3524: v_cmpx_eq_u32_e32 s8, v31
  3528: s_load_dwordx4 s[8:11], s[6:7], s8
  3530: s_waitcnt lgkmcnt(0)
  3534: s_nop 0
  3538: s_nop 0
  353c: s_nop 0
  3540: buffer_load_dword v58, v57, s[8:11], 0 offen
  3548: s_andn2_wrexec_b64 s[36:37], s[36:37]
  354c: s_cbranch_execnz -12                                 ; -> L_3520
  3550: s_mov_b64 exec, s[34:35]
  3554: s_waitcnt vmcnt(0)
  3558: v_bfe_u32 v62, v58, 0, 8
  3560: v_bfe_u32 v63, v58, 8, 8
  3568: v_bfe_u32 v64, v58, 16, 8
  3570: v_lshrrev_b32_e32 v65, 24, v58
L_3574:
  3574: s_andn2_b64 exec, s[32:33], exec
  3578: s_cbranch_execz 42                                   ; -> L_3624
  357c: s_mov_b64 s[34:35], exec
  3580: v_cmpx_eq_u32_e32 8, v43
  3584: s_cbranch_execz 22                                   ; -> L_35e0
  3588: s_mov_b64 s[36:37], exec
  358c: s_mov_b64 s[38:39], exec
L_3590:
  3590: v_readfirstlane_b32 s8, v31
  3594: v_cmpx_eq_u32_e32 s8, v31
  3598: s_load_dwordx4 s[8:11], s[6:7], s8
  35a0: s_waitcnt lgkmcnt(0)
  35a4: s_nop 0
  35a8: s_nop 0
  35ac: s_nop 0
  35b0: buffer_load_dwordx2 v[58:59], v57, s[8:11], 0 offen
  35b8: s_andn2_wrexec_b64 s[38:39], s[38:39]
  35bc: s_cbranch_execnz -12                                 ; -> L_3590
  35c0: s_mov_b64 exec, s[36:37]
  35c4: s_waitcnt vmcnt(0)
  35c8: v_lshrrev_b32_e32 v63, 16, v58
  35cc: v_lshrrev_b32_e32 v65, 16, v59
  35d0: v_and_b32_e32 v62, 0xffff, v58
  35d8: v_and_b32_e32 v64, 0xffff, v59
L_35e0:
  35e0: s_andn2_b64 exec, s[34:35], exec
  35e4: s_cbranch_execz 15                                   ; -> L_3624
  35e8: s_mov_b64 s[36:37], exec
  35ec: s_mov_b64 s[38:39], exec
L_35f0:
  35f0: v_readfirstlane_b32 s8, v31
  35f4: v_cmpx_eq_u32_e32 s8, v31
  35f8: s_load_dwordx4 s[8:11], s[6:7], s8
  3600: s_waitcnt lgkmcnt(0)
  3604: s_nop 0
  3608: s_nop 0
  360c: s_nop 0
  3610: buffer_load_dwordx4 v[62:65], v57, s[8:11], 0 offen
  3618: s_andn2_wrexec_b64 s[38:39], s[38:39]
  361c: s_cbranch_execnz -12                                 ; -> L_35f0
  3620: s_mov_b64 exec, s[36:37]
L_3624:
  3624: s_mov_b64 exec, s[4:5]
  3628: v_mov_b32_e32 v66, 0
  362c: v_mov_b32_e32 v69, 1.0
  3630: v_mov_b32_e32 v67, v66
  3634: v_mov_b32_e32 v68, v66
  3638: s_and_saveexec_b64 s[4:5], s[2:3]
  363c: s_cbranch_execz 32                                   ; -> L_36c0
  3640: v_mul_lo_u32 v57, v46, v54
  3648: s_mov_b64 s[32:33], exec
  364c: s_mov_b64 s[34:35], exec
  3650: v_add_nc_u32_e32 v57, v57, v45
  3654: s_nop 0
L_3658:
  3658: v_readfirstlane_b32 s8, v31
  365c: v_cmpx_eq_u32_e32 s8, v31
  3660: s_load_dwordx4 s[8:11], s[6:7], s8
  3668: s_waitcnt lgkmcnt(0)
  366c: s_nop 0
  3670: s_nop 0
  3674: s_nop 0
  3678: buffer_load_dword v58, v57, s[8:11], 0 offen
  3680: s_andn2_wrexec_b64 s[34:35], s[34:35]
  3684: s_cbranch_execnz -12                                 ; -> L_3658
  3688: s_mov_b64 exec, s[32:33]
  368c: s_waitcnt vmcnt(0)
  3690: v_cvt_f32_ubyte0_e32 v57, v58
  3694: v_cvt_f32_ubyte1_e32 v59, v58
  3698: v_cvt_f32_ubyte2_e32 v60, v58
  369c: v_cvt_f32_ubyte3_e32 v58, v58
  36a0: v_mul_legacy_f32_e32 v69, 0x3b808081, v57            ; 0x3b808081=0.003921569f
  36a8: v_mul_legacy_f32_e32 v68, 0x3b808081, v59            ; 0x3b808081=0.003921569f
  36b0: v_mul_legacy_f32_e32 v67, 0x3b808081, v60            ; 0x3b808081=0.003921569f
  36b8: v_mul_legacy_f32_e32 v66, 0x3b808081, v58            ; 0x3b808081=0.003921569f
L_36c0:
  36c0: s_mov_b64 exec, s[4:5]
  36c4: v_mov_b32_e32 v57, 0
  36c8: v_mov_b32_e32 v70, 0
  36cc: s_xor_b64 s[4:5], s[2:3], -1
  36d0: s_and_saveexec_b64 s[32:33], s[4:5]
  36d4: s_cbranch_execz 36                                   ; -> L_3768
  36d8: s_mov_b64 s[34:35], exec
  36dc: v_cmpx_eq_u32_e32 0, v56
  36e0: s_cbranch_execz 30                                   ; -> L_375c
  36e4: v_lshl_add_u32 v56, v54, v55, v41
  36ec: s_mov_b64 s[4:5], exec
  36f0: s_mov_b64 s[36:37], exec
  36f4: v_and_b32_e32 v57, -4, v56
L_36f8:
  36f8: v_readfirstlane_b32 s8, v31
  36fc: v_cmpx_eq_u32_e32 s8, v31
  3700: s_load_dwordx4 s[8:11], s[6:7], s8
  3708: s_waitcnt lgkmcnt(0)
  370c: s_nop 0
  3710: s_nop 0
  3714: s_nop 0
  3718: buffer_load_dword v58, v57, s[8:11], 0 offen
  3720: s_andn2_wrexec_b64 s[36:37], s[36:37]
  3724: s_cbranch_execnz -12                                 ; -> L_36f8
  3728: s_mov_b64 exec, s[4:5]
  372c: v_lshlrev_b32_e32 v56, 3, v56
  3730: v_mov_b32_e32 v57, 0xffff
  3738: v_cmp_ne_u32_e64 s[4:5], 0, v55
  3740: v_and_b32_e32 v56, 24, v56
  3744: v_cndmask_b32_e64 v55, 0xff, v57, s[4:5]
  3750: s_waitcnt vmcnt(0)
  3754: v_lshrrev_b32_e32 v56, v56, v58
  3758: v_and_b32_e32 v55, v56, v55
L_375c:
  375c: s_mov_b64 exec, s[34:35]
  3760: v_mov_b32_e32 v57, -1
  3764: v_mov_b32_e32 v70, v55
L_3768:
  3768: s_mov_b64 exec, s[32:33]
  376c: v_mov_b32_e32 v73, 0
  3770: v_cmp_eq_u32_e64 s[4:5], -1, v57
  3778: v_mov_b32_e32 v72, v73
  377c: v_mov_b32_e32 v71, v73
  3780: s_xor_b64 s[4:5], s[4:5], -1
  3784: s_and_saveexec_b64 s[4:5], s[4:5]
  3788: s_cbranch_execz 74                                   ; -> L_38b4
  378c: v_mul_lo_u32 v55, v44, v54
  3794: s_mov_b64 s[32:33], exec
  3798: v_add_nc_u32_e32 v55, v55, v41
  379c: v_cmpx_eq_u32_e32 4, v44
  37a0: s_cbranch_execz 24                                   ; -> L_3804
  37a4: s_mov_b64 s[34:35], exec
  37a8: s_mov_b64 s[36:37], exec
  37ac: s_nop 0
L_37b0:
  37b0: v_readfirstlane_b32 s8, v31
  37b4: v_cmpx_eq_u32_e32 s8, v31
  37b8: s_load_dwordx4 s[8:11], s[6:7], s8
  37c0: s_waitcnt lgkmcnt(0)
  37c4: s_nop 0
  37c8: s_nop 0
  37cc: s_nop 0
  37d0: buffer_load_dword v56, v55, s[8:11], 0 offen
  37d8: s_andn2_wrexec_b64 s[36:37], s[36:37]
  37dc: s_cbranch_execnz -12                                 ; -> L_37b0
  37e0: s_mov_b64 exec, s[34:35]
  37e4: s_waitcnt vmcnt(0)
  37e8: v_bfe_u32 v70, v56, 0, 8
  37f0: v_bfe_u32 v71, v56, 8, 8
  37f8: v_bfe_u32 v72, v56, 16, 8
  3800: v_lshrrev_b32_e32 v73, 24, v56
L_3804:
  3804: s_andn2_b64 exec, s[32:33], exec
  3808: s_cbranch_execz 42                                   ; -> L_38b4
  380c: s_mov_b64 s[34:35], exec
  3810: v_cmpx_eq_u32_e32 8, v44
  3814: s_cbranch_execz 22                                   ; -> L_3870
  3818: s_mov_b64 s[36:37], exec
  381c: s_mov_b64 s[38:39], exec
L_3820:
  3820: v_readfirstlane_b32 s8, v31
  3824: v_cmpx_eq_u32_e32 s8, v31
  3828: s_load_dwordx4 s[8:11], s[6:7], s8
  3830: s_waitcnt lgkmcnt(0)
  3834: s_nop 0
  3838: s_nop 0
  383c: s_nop 0
  3840: buffer_load_dwordx2 v[56:57], v55, s[8:11], 0 offen
  3848: s_andn2_wrexec_b64 s[38:39], s[38:39]
  384c: s_cbranch_execnz -12                                 ; -> L_3820
  3850: s_mov_b64 exec, s[36:37]
  3854: s_waitcnt vmcnt(0)
  3858: v_lshrrev_b32_e32 v71, 16, v56
  385c: v_lshrrev_b32_e32 v73, 16, v57
  3860: v_and_b32_e32 v70, 0xffff, v56
  3868: v_and_b32_e32 v72, 0xffff, v57
L_3870:
  3870: s_andn2_b64 exec, s[34:35], exec
  3874: s_cbranch_execz 15                                   ; -> L_38b4
  3878: s_mov_b64 s[36:37], exec
  387c: s_mov_b64 s[38:39], exec
L_3880:
  3880: v_readfirstlane_b32 s8, v31
  3884: v_cmpx_eq_u32_e32 s8, v31
  3888: s_load_dwordx4 s[8:11], s[6:7], s8
  3890: s_waitcnt lgkmcnt(0)
  3894: s_nop 0
  3898: s_nop 0
  389c: s_nop 0
  38a0: buffer_load_dwordx4 v[70:73], v55, s[8:11], 0 offen
  38a8: s_andn2_wrexec_b64 s[38:39], s[38:39]
  38ac: s_cbranch_execnz -12                                 ; -> L_3880
  38b0: s_mov_b64 exec, s[36:37]
L_38b4:
  38b4: s_mov_b64 exec, s[4:5]
  38b8: v_mov_b32_e32 v74, 0
  38bc: v_mov_b32_e32 v77, 1.0
  38c0: v_mov_b32_e32 v75, v74
  38c4: v_mov_b32_e32 v76, v74
  38c8: s_and_saveexec_b64 s[2:3], s[2:3]
  38cc: s_cbranch_execz 32                                   ; -> L_3950
  38d0: v_mul_lo_u32 v54, v50, v54
  38d8: s_mov_b64 s[4:5], exec
  38dc: s_mov_b64 s[32:33], exec
  38e0: v_add_nc_u32_e32 v54, v54, v47
  38e4: s_nop 0
L_38e8:
  38e8: v_readfirstlane_b32 s8, v31
  38ec: v_cmpx_eq_u32_e32 s8, v31
  38f0: s_load_dwordx4 s[8:11], s[6:7], s8
  38f8: s_waitcnt lgkmcnt(0)
  38fc: s_nop 0
  3900: s_nop 0
  3904: s_nop 0
  3908: buffer_load_dword v55, v54, s[8:11], 0 offen
  3910: s_andn2_wrexec_b64 s[32:33], s[32:33]
  3914: s_cbranch_execnz -12                                 ; -> L_38e8
  3918: s_mov_b64 exec, s[4:5]
  391c: s_waitcnt vmcnt(0)
  3920: v_cvt_f32_ubyte0_e32 v54, v55
  3924: v_cvt_f32_ubyte1_e32 v56, v55
  3928: v_cvt_f32_ubyte2_e32 v57, v55
  392c: v_cvt_f32_ubyte3_e32 v55, v55
  3930: v_mul_legacy_f32_e32 v77, 0x3b808081, v54            ; 0x3b808081=0.003921569f
  3938: v_mul_legacy_f32_e32 v76, 0x3b808081, v56            ; 0x3b808081=0.003921569f
  3940: v_mul_legacy_f32_e32 v75, 0x3b808081, v57            ; 0x3b808081=0.003921569f
  3948: v_mul_legacy_f32_e32 v74, 0x3b808081, v55            ; 0x3b808081=0.003921569f
L_3950:
  3950: s_mov_b64 exec, s[2:3]
  3954: s_waitcnt vmcnt(0)
  3958: v_and_b32_e32 v54, 0xfff, v62
  3960: s_mov_b64 s[2:3], exec
  3964: v_add_nc_u32_e32 v57, v54, v24
  3968: buffer_load_dwordx3 v[54:56], v57, s[28:31], 0 idxen
  3970: buffer_load_dwordx3 v[78:80], v57, s[28:31], 0 idxen offset:16
  3978: buffer_load_dwordx3 v[81:83], v57, s[28:31], 0 idxen offset:32
  3980: s_waitcnt vmcnt(2)
  3984: v_mul_legacy_f32_e32 v62, v54, v69
  3988: v_mul_legacy_f32_e32 v61, v55, v69
  398c: v_mul_legacy_f32_e32 v59, v56, v69
  3990: s_waitcnt vmcnt(1)
  3994: v_mul_legacy_f32_e32 v60, v78, v69
  3998: v_mul_legacy_f32_e32 v58, v79, v69
  399c: v_mul_legacy_f32_e32 v56, v80, v69
  39a0: s_waitcnt vmcnt(0)
  39a4: v_mul_legacy_f32_e32 v57, v81, v69
  39a8: v_mul_legacy_f32_e32 v55, v82, v69
  39ac: v_mul_legacy_f32_e32 v54, v83, v69
  39b0: v_cmpx_lg_f32_e32 0, v68
  39b4: s_cbranch_execz 0xa6                                 ; -> L_3c50
  39b8: v_and_b32_e32 v63, 0xfff, v63
  39c0: s_mov_b64 s[4:5], exec
  39c4: v_add_nc_u32_e32 v63, v63, v24
  39c8: buffer_load_dwordx3 v[78:80], v63, s[28:31], 0 idxen
  39d0: buffer_load_dwordx3 v[81:83], v63, s[28:31], 0 idxen offset:16
  39d8: buffer_load_dwordx3 v[84:86], v63, s[28:31], 0 idxen offset:32
  39e0: s_waitcnt vmcnt(2)
  39e4: v_fmac_f32_e32 v62, v78, v68
  39e8: v_fmac_f32_e32 v61, v79, v68
  39ec: v_fmac_f32_e32 v59, v80, v68
  39f0: s_waitcnt vmcnt(1)
  39f4: v_fmac_f32_e32 v60, v81, v68
  39f8: v_fmac_f32_e32 v58, v82, v68
  39fc: v_fmac_f32_e32 v56, v83, v68
  3a00: s_waitcnt vmcnt(0)
  3a04: v_fmac_f32_e32 v57, v84, v68
  3a08: v_fmac_f32_e32 v55, v85, v68
  3a0c: v_fmac_f32_e32 v54, v86, v68
  3a10: v_cmpx_lg_f32_e32 0, v67
  3a14: s_cbranch_execz 0x8e                                 ; -> L_3c50
  3a18: v_and_b32_e32 v63, 0xfff, v64
  3a20: s_mov_b64 s[8:9], exec
  3a24: v_add_nc_u32_e32 v63, v63, v24
  3a28: buffer_load_dwordx3 v[78:80], v63, s[28:31], 0 idxen
  3a30: buffer_load_dwordx3 v[81:83], v63, s[28:31], 0 idxen offset:16
  3a38: buffer_load_dwordx3 v[84:86], v63, s[28:31], 0 idxen offset:32
  3a40: s_waitcnt vmcnt(2)
  3a44: v_fmac_f32_e32 v62, v78, v67
  3a48: v_fmac_f32_e32 v61, v79, v67
  3a4c: v_fmac_f32_e32 v59, v80, v67
  3a50: s_waitcnt vmcnt(1)
  3a54: v_fmac_f32_e32 v60, v81, v67
  3a58: v_fmac_f32_e32 v58, v82, v67
  3a5c: v_fmac_f32_e32 v56, v83, v67
  3a60: s_waitcnt vmcnt(0)
  3a64: v_fmac_f32_e32 v57, v84, v67
  3a68: v_fmac_f32_e32 v55, v85, v67
  3a6c: v_fmac_f32_e32 v54, v86, v67
  3a70: v_cmpx_lg_f32_e32 0, v66
  3a74: s_cbranch_execz 0x76                                 ; -> L_3c50
  3a78: v_and_b32_e32 v63, 0xfff, v65
  3a80: s_mov_b64 s[10:11], exec
  3a84: v_add_nc_u32_e32 v78, v63, v24
  3a88: buffer_load_dwordx3 v[63:65], v78, s[28:31], 0 idxen
  3a90: buffer_load_dwordx3 v[67:69], v78, s[28:31], 0 idxen offset:16
  3a98: buffer_load_dwordx3 v[78:80], v78, s[28:31], 0 idxen offset:32
  3aa0: s_waitcnt vmcnt(2)
  3aa4: v_fmac_f32_e32 v62, v63, v66
  3aa8: v_fmac_f32_e32 v61, v64, v66
  3aac: v_fmac_f32_e32 v59, v65, v66
  3ab0: s_waitcnt vmcnt(1)
  3ab4: v_fmac_f32_e32 v60, v67, v66
  3ab8: v_fmac_f32_e32 v58, v68, v66
  3abc: v_fmac_f32_e32 v56, v69, v66
  3ac0: s_waitcnt vmcnt(0)
  3ac4: v_fmac_f32_e32 v57, v78, v66
  3ac8: v_fmac_f32_e32 v55, v79, v66
  3acc: v_fmac_f32_e32 v54, v80, v66
  3ad0: v_cmpx_lg_f32_e32 0, v77
  3ad4: s_cbranch_execz 94                                   ; -> L_3c50
  3ad8: v_and_b32_e32 v63, 0xfff, v70
  3ae0: s_mov_b64 s[32:33], exec
  3ae4: v_add_nc_u32_e32 v69, v63, v24
  3ae8: buffer_load_dwordx3 v[63:65], v69, s[28:31], 0 idxen
  3af0: buffer_load_dwordx3 v[66:68], v69, s[28:31], 0 idxen offset:16
  3af8: buffer_load_dwordx3 v[78:80], v69, s[28:31], 0 idxen offset:32
  3b00: s_waitcnt vmcnt(2)
  3b04: v_fmac_f32_e32 v62, v63, v77
  3b08: v_fmac_f32_e32 v61, v64, v77
  3b0c: v_fmac_f32_e32 v59, v65, v77
  3b10: s_waitcnt vmcnt(1)
  3b14: v_fmac_f32_e32 v60, v66, v77
  3b18: v_fmac_f32_e32 v58, v67, v77
  3b1c: v_fmac_f32_e32 v56, v68, v77
  3b20: s_waitcnt vmcnt(0)
  3b24: v_fmac_f32_e32 v57, v78, v77
  3b28: v_fmac_f32_e32 v55, v79, v77
  3b2c: v_fmac_f32_e32 v54, v80, v77
  3b30: v_cmpx_lg_f32_e32 0, v76
  3b34: s_cbranch_execz 70                                   ; -> L_3c50
  3b38: v_and_b32_e32 v63, 0xfff, v71
  3b40: s_mov_b64 s[34:35], exec
  3b44: v_add_nc_u32_e32 v69, v63, v24
  3b48: buffer_load_dwordx3 v[63:65], v69, s[28:31], 0 idxen
  3b50: buffer_load_dwordx3 v[66:68], v69, s[28:31], 0 idxen offset:16
  3b58: buffer_load_dwordx3 v[69:71], v69, s[28:31], 0 idxen offset:32
  3b60: s_waitcnt vmcnt(2)
  3b64: v_fmac_f32_e32 v62, v63, v76
  3b68: v_fmac_f32_e32 v61, v64, v76
  3b6c: v_fmac_f32_e32 v59, v65, v76
  3b70: s_waitcnt vmcnt(1)
  3b74: v_fmac_f32_e32 v60, v66, v76
  3b78: v_fmac_f32_e32 v58, v67, v76
  3b7c: v_fmac_f32_e32 v56, v68, v76
  3b80: s_waitcnt vmcnt(0)
  3b84: v_fmac_f32_e32 v57, v69, v76
  3b88: v_fmac_f32_e32 v55, v70, v76
  3b8c: v_fmac_f32_e32 v54, v71, v76
  3b90: v_cmpx_lg_f32_e32 0, v75
  3b94: s_cbranch_execz 46                                   ; -> L_3c50
  3b98: v_and_b32_e32 v63, 0xfff, v72
  3ba0: s_mov_b64 s[36:37], exec
  3ba4: v_add_nc_u32_e32 v69, v63, v24
  3ba8: buffer_load_dwordx3 v[63:65], v69, s[28:31], 0 idxen
  3bb0: buffer_load_dwordx3 v[66:68], v69, s[28:31], 0 idxen offset:16
  3bb8: buffer_load_dwordx3 v[69:71], v69, s[28:31], 0 idxen offset:32
  3bc0: s_waitcnt vmcnt(2)
  3bc4: v_fmac_f32_e32 v62, v63, v75
  3bc8: v_fmac_f32_e32 v61, v64, v75
  3bcc: v_fmac_f32_e32 v59, v65, v75
  3bd0: s_waitcnt vmcnt(1)
  3bd4: v_fmac_f32_e32 v60, v66, v75
  3bd8: v_fmac_f32_e32 v58, v67, v75
  3bdc: v_fmac_f32_e32 v56, v68, v75
  3be0: s_waitcnt vmcnt(0)
  3be4: v_fmac_f32_e32 v57, v69, v75
  3be8: v_fmac_f32_e32 v55, v70, v75
  3bec: v_fmac_f32_e32 v54, v71, v75
  3bf0: v_cmpx_lg_f32_e32 0, v74
  3bf4: s_cbranch_execz 22                                   ; -> L_3c50
  3bf8: v_and_b32_e32 v63, 0xfff, v73
  3c00: v_add_nc_u32_e32 v69, v63, v24
  3c04: s_nop 0
  3c08: buffer_load_dwordx3 v[63:65], v69, s[28:31], 0 idxen
  3c10: buffer_load_dwordx3 v[66:68], v69, s[28:31], 0 idxen offset:16
  3c18: buffer_load_dwordx3 v[69:71], v69, s[28:31], 0 idxen offset:32
  3c20: s_waitcnt vmcnt(2)
  3c24: v_fmac_f32_e32 v62, v63, v74
  3c28: v_fmac_f32_e32 v61, v64, v74
  3c2c: v_fmac_f32_e32 v59, v65, v74
  3c30: s_waitcnt vmcnt(1)
  3c34: v_fmac_f32_e32 v60, v66, v74
  3c38: v_fmac_f32_e32 v58, v67, v74
  3c3c: v_fmac_f32_e32 v56, v68, v74
  3c40: s_waitcnt vmcnt(0)
  3c44: v_fmac_f32_e32 v57, v69, v74
  3c48: v_fmac_f32_e32 v55, v70, v74
  3c4c: v_fmac_f32_e32 v54, v71, v74
L_3c50:
  3c50: s_mov_b64 exec, s[2:3]
  3c54: v_mov_b32_e32 v68, 0
  3c58: v_mov_b32_e32 v71, v68
  3c5c: v_mov_b32_e32 v66, v68
  3c60: s_and_saveexec_b64 s[2:3], vcc
  3c64: s_cbranch_execz 24                                   ; -> L_3cc8
  3c68: v_lshlrev_b32_e32 v42, 5, v42
  3c6c: s_mov_b64 s[4:5], exec
  3c70: s_mov_b64 s[32:33], exec
  3c74: s_nop 0
L_3c78:
  3c78: v_readfirstlane_b32 s8, v42
  3c7c: v_cmpx_eq_u32_e32 s8, v42
  3c80: s_load_dwordx4 s[8:11], s[6:7], s8
  3c88: s_waitcnt lgkmcnt(0)
  3c8c: s_nop 0
  3c90: s_nop 0
  3c94: s_nop 0
  3c98: buffer_load_dword v63, off, s[8:11], 0
  3ca0: s_andn2_wrexec_b64 s[32:33], s[32:33]
  3ca4: s_cbranch_execnz -12                                 ; -> L_3c78
  3ca8: s_mov_b64 exec, s[4:5]
  3cac: s_waitcnt vmcnt(0)
  3cb0: v_bfe_u32 v68, v63, 30, 1
  3cb8: v_bfe_u32 v71, v63, 29, 1
  3cc0: v_bfe_u32 v66, v63, 17, 12
L_3cc8:
  3cc8: s_mov_b64 exec, s[2:3]
  3ccc: v_mul_lo_u32 v42, v49, v26
  3cd4: v_add_nc_u32_e32 v42, v42, v48
  3cd8: s_and_saveexec_b64 s[4:5], s[0:1]
  3cdc: s_cbranch_execz 15                                   ; -> L_3d1c
  3ce0: s_mov_b64 s[8:9], exec
  3ce4: s_mov_b64 s[10:11], exec
L_3ce8:
  3ce8: v_readfirstlane_b32 s0, v31
  3cec: v_cmpx_eq_u32_e32 s0, v31
  3cf0: s_load_dwordx4 s[0:3], s[6:7], s0
  3cf8: s_waitcnt lgkmcnt(0)
  3cfc: s_nop 0
  3d00: s_nop 0
  3d04: s_nop 0
  3d08: buffer_load_dwordx3 v[63:65], v42, s[0:3], 0 offen
  3d10: s_andn2_wrexec_b64 s[10:11], s[10:11]
  3d14: s_cbranch_execnz -12                                 ; -> L_3ce8
  3d18: s_mov_b64 exec, s[8:9]
L_3d1c:
  3d1c: s_andn2_b64 exec, s[4:5], exec
  3d20: s_cbranch_execz 71                                   ; -> L_3e40
  3d24: s_mov_b64 s[8:9], exec
  3d28: s_mov_b64 s[10:11], exec
  3d2c: s_nop 0
L_3d30:
  3d30: v_readfirstlane_b32 s0, v31
  3d34: v_cmpx_eq_u32_e32 s0, v31
  3d38: s_load_dwordx4 s[0:3], s[6:7], s0
  3d40: s_waitcnt lgkmcnt(0)
  3d44: s_nop 0
  3d48: s_nop 0
  3d4c: s_nop 0
  3d50: buffer_load_dwordx4 v[72:75], off, s[0:3], 0 offset:96
  3d58: s_andn2_wrexec_b64 s[10:11], s[10:11]
  3d5c: s_cbranch_execnz -12                                 ; -> L_3d30
  3d60: s_mov_b64 exec, s[8:9]
  3d64: s_mov_b64 s[8:9], exec
  3d68: s_mov_b64 s[10:11], exec
  3d6c: s_nop 0
L_3d70:
  3d70: v_readfirstlane_b32 s0, v31
  3d74: v_cmpx_eq_u32_e32 s0, v31
  3d78: s_load_dwordx4 s[0:3], s[6:7], s0
  3d80: s_waitcnt lgkmcnt(0)
  3d84: s_nop 0
  3d88: s_nop 0
  3d8c: s_nop 0
  3d90: buffer_load_dwordx3 v[76:78], off, s[0:3], 0 offset:112
  3d98: s_andn2_wrexec_b64 s[10:11], s[10:11]
  3d9c: s_cbranch_execnz -12                                 ; -> L_3d70
  3da0: s_mov_b64 exec, s[8:9]
  3da4: s_mov_b64 s[8:9], exec
  3da8: s_mov_b64 s[10:11], exec
  3dac: s_nop 0
L_3db0:
  3db0: v_readfirstlane_b32 s0, v31
  3db4: v_cmpx_eq_u32_e32 s0, v31
  3db8: s_load_dwordx4 s[0:3], s[6:7], s0
  3dc0: s_waitcnt lgkmcnt(0)
  3dc4: s_nop 0
  3dc8: s_nop 0
  3dcc: s_nop 0
  3dd0: buffer_load_dwordx2 v[48:49], v42, s[0:3], 0 offen
  3dd8: s_andn2_wrexec_b64 s[10:11], s[10:11]
  3ddc: s_cbranch_execnz -12                                 ; -> L_3db0
  3de0: s_mov_b64 exec, s[8:9]
  3de4: s_waitcnt vmcnt(0)
  3de8: v_lshlrev_b32_e32 v42, 8, v49
  3dec: v_lshrrev_b32_e32 v63, 8, v48
  3df0: v_cvt_f32_u32_sdwa v49, v49 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  3df8: s_mov_b64 s[0:1], exec
  3dfc: v_perm_b32 v42, v42, v48, 0xc060500
  3e08: v_cvt_f32_u32_e32 v48, v63
  3e0c: v_fma_f32 v63, v49, v78, v74
  3e14: v_cvt_f32_u32_e32 v42, v42
  3e18: v_fma_f32 v65, v48, v76, v72
  3e20: v_fma_f32 v64, v42, v77, v73
  3e28: v_cmpx_ne_u32_e32 0, v75
  3e2c: v_cmp_eq_u32_e32 vcc, 1, v75
  3e30: v_cndmask_b32_e32 v42, v65, v64, vcc
  3e34: v_cndmask_b32_e32 v64, v64, v63, vcc
  3e38: v_cndmask_b32_e32 v65, v63, v65, vcc
  3e3c: v_mov_b32_e32 v63, v42
L_3e40:
  3e40: s_mov_b64 exec, s[4:5]
  3e44: v_cmp_eq_u32_e32 vcc, 0, v68
  3e48: v_mov_b32_e32 v42, 0
  3e4c: v_mov_b32_e32 v67, 0
  3e50: s_mov_b64 s[4:5], exec
  3e54: v_cmpx_ne_u32_e32 0, v68
  3e58: s_cbranch_execz 36                                   ; -> L_3eec
  3e5c: v_mov_b32_e32 v67, v66
  3e60: s_mov_b64 s[8:9], exec
  3e64: v_cmpx_eq_u32_e32 0, v71
  3e68: s_cbranch_execz 30                                   ; -> L_3ee4
  3e6c: v_lshl_add_u32 v42, v26, v66, v40
  3e74: s_mov_b64 s[10:11], exec
  3e78: s_mov_b64 s[32:33], exec
  3e7c: v_and_b32_e32 v48, -4, v42
L_3e80:
  3e80: v_readfirstlane_b32 s0, v31
  3e84: v_cmpx_eq_u32_e32 s0, v31
  3e88: s_load_dwordx4 s[0:3], s[6:7], s0
  3e90: s_waitcnt lgkmcnt(0)
  3e94: s_nop 0
  3e98: s_nop 0
  3e9c: s_nop 0
  3ea0: buffer_load_dword v49, v48, s[0:3], 0 offen
  3ea8: s_andn2_wrexec_b64 s[32:33], s[32:33]
  3eac: s_cbranch_execnz -12                                 ; -> L_3e80
  3eb0: s_mov_b64 exec, s[10:11]
  3eb4: v_lshlrev_b32_e32 v42, 3, v42
  3eb8: v_mov_b32_e32 v48, 0xffff
  3ec0: v_cmp_ne_u32_e64 s[0:1], 0, v66
  3ec8: v_and_b32_e32 v42, 24, v42
  3ecc: v_cndmask_b32_e64 v48, 0xff, v48, s[0:1]
  3ed8: s_waitcnt vmcnt(0)
  3edc: v_lshrrev_b32_e32 v42, v42, v49
  3ee0: v_and_b32_e32 v67, v42, v48
L_3ee4:
  3ee4: s_mov_b64 exec, s[8:9]
  3ee8: v_mov_b32_e32 v42, -1
L_3eec:
  3eec: s_mov_b64 exec, s[4:5]
  3ef0: v_mov_b32_e32 v70, 0
  3ef4: v_cmp_eq_u32_e64 s[0:1], -1, v42
  3efc: v_mov_b32_e32 v69, v70
  3f00: v_mov_b32_e32 v68, v70
  3f04: s_xor_b64 s[0:1], s[0:1], -1
  3f08: s_and_saveexec_b64 s[4:5], s[0:1]
  3f0c: s_cbranch_execz 73                                   ; -> L_4034
  3f10: v_mul_lo_u32 v42, v43, v26
  3f18: s_mov_b64 s[8:9], exec
  3f1c: v_add_nc_u32_e32 v40, v42, v40
  3f20: v_cmpx_eq_u32_e32 4, v43
  3f24: s_cbranch_execz 23                                   ; -> L_3f84
  3f28: s_mov_b64 s[10:11], exec
  3f2c: s_mov_b64 s[32:33], exec
L_3f30:
  3f30: v_readfirstlane_b32 s0, v31
  3f34: v_cmpx_eq_u32_e32 s0, v31
  3f38: s_load_dwordx4 s[0:3], s[6:7], s0
  3f40: s_waitcnt lgkmcnt(0)
  3f44: s_nop 0
  3f48: s_nop 0
  3f4c: s_nop 0
  3f50: buffer_load_dword v42, v40, s[0:3], 0 offen
  3f58: s_andn2_wrexec_b64 s[32:33], s[32:33]
  3f5c: s_cbranch_execnz -12                                 ; -> L_3f30
  3f60: s_mov_b64 exec, s[10:11]
  3f64: s_waitcnt vmcnt(0)
  3f68: v_bfe_u32 v67, v42, 0, 8
  3f70: v_bfe_u32 v68, v42, 8, 8
  3f78: v_bfe_u32 v69, v42, 16, 8
  3f80: v_lshrrev_b32_e32 v70, 24, v42
L_3f84:
  3f84: s_andn2_b64 exec, s[8:9], exec
  3f88: s_cbranch_execz 42                                   ; -> L_4034
  3f8c: s_mov_b64 s[10:11], exec
  3f90: v_cmpx_eq_u32_e32 8, v43
  3f94: s_cbranch_execz 22                                   ; -> L_3ff0
  3f98: s_mov_b64 s[32:33], exec
  3f9c: s_mov_b64 s[34:35], exec
L_3fa0:
  3fa0: v_readfirstlane_b32 s0, v31
  3fa4: v_cmpx_eq_u32_e32 s0, v31
  3fa8: s_load_dwordx4 s[0:3], s[6:7], s0
  3fb0: s_waitcnt lgkmcnt(0)
  3fb4: s_nop 0
  3fb8: s_nop 0
  3fbc: s_nop 0
  3fc0: buffer_load_dwordx2 v[42:43], v40, s[0:3], 0 offen
  3fc8: s_andn2_wrexec_b64 s[34:35], s[34:35]
  3fcc: s_cbranch_execnz -12                                 ; -> L_3fa0
  3fd0: s_mov_b64 exec, s[32:33]
  3fd4: s_waitcnt vmcnt(0)
  3fd8: v_lshrrev_b32_e32 v68, 16, v42
  3fdc: v_lshrrev_b32_e32 v70, 16, v43
  3fe0: v_and_b32_e32 v67, 0xffff, v42
  3fe8: v_and_b32_e32 v69, 0xffff, v43
L_3ff0:
  3ff0: s_andn2_b64 exec, s[10:11], exec
  3ff4: s_cbranch_execz 15                                   ; -> L_4034
  3ff8: s_mov_b64 s[32:33], exec
  3ffc: s_mov_b64 s[34:35], exec
L_4000:
  4000: v_readfirstlane_b32 s0, v31
  4004: v_cmpx_eq_u32_e32 s0, v31
  4008: s_load_dwordx4 s[0:3], s[6:7], s0
  4010: s_waitcnt lgkmcnt(0)
  4014: s_nop 0
  4018: s_nop 0
  401c: s_nop 0
  4020: buffer_load_dwordx4 v[67:70], v40, s[0:3], 0 offen
  4028: s_andn2_wrexec_b64 s[34:35], s[34:35]
  402c: s_cbranch_execnz -12                                 ; -> L_4000
  4030: s_mov_b64 exec, s[32:33]
L_4034:
  4034: s_mov_b64 exec, s[4:5]
  4038: v_mov_b32_e32 v40, 0
  403c: v_mov_b32_e32 v48, 1.0
  4040: v_mov_b32_e32 v42, v40
  4044: v_mov_b32_e32 v43, v40
  4048: s_and_saveexec_b64 s[4:5], vcc
  404c: s_cbranch_execz 32                                   ; -> L_40d0
  4050: v_mul_lo_u32 v40, v46, v26
  4058: s_mov_b64 s[8:9], exec
  405c: s_mov_b64 s[10:11], exec
  4060: v_add_nc_u32_e32 v40, v40, v45
  4064: s_nop 0
L_4068:
  4068: v_readfirstlane_b32 s0, v31
  406c: v_cmpx_eq_u32_e32 s0, v31
  4070: s_load_dwordx4 s[0:3], s[6:7], s0
  4078: s_waitcnt lgkmcnt(0)
  407c: s_nop 0
  4080: s_nop 0
  4084: s_nop 0
  4088: buffer_load_dword v42, v40, s[0:3], 0 offen
  4090: s_andn2_wrexec_b64 s[10:11], s[10:11]
  4094: s_cbranch_execnz -12                                 ; -> L_4068
  4098: s_mov_b64 exec, s[8:9]
  409c: s_waitcnt vmcnt(0)
  40a0: v_cvt_f32_ubyte1_e32 v43, v42
  40a4: v_cvt_f32_ubyte0_e32 v40, v42
  40a8: v_cvt_f32_ubyte2_e32 v45, v42
  40ac: v_cvt_f32_ubyte3_e32 v46, v42
  40b0: v_mul_legacy_f32_e32 v43, 0x3b808081, v43            ; 0x3b808081=0.003921569f
  40b8: v_mul_legacy_f32_e32 v48, 0x3b808081, v40            ; 0x3b808081=0.003921569f
  40c0: v_mul_legacy_f32_e32 v42, 0x3b808081, v45            ; 0x3b808081=0.003921569f
  40c8: v_mul_legacy_f32_e32 v40, 0x3b808081, v46            ; 0x3b808081=0.003921569f
L_40d0:
  40d0: s_mov_b64 exec, s[4:5]
  40d4: v_mov_b32_e32 v45, 0
  40d8: v_mov_b32_e32 v72, 0
  40dc: s_xor_b64 s[0:1], vcc, -1
  40e0: s_and_saveexec_b64 s[4:5], s[0:1]
  40e4: s_cbranch_execz 36                                   ; -> L_4178
  40e8: s_mov_b64 s[8:9], exec
  40ec: v_cmpx_eq_u32_e32 0, v71
  40f0: s_cbranch_execz 30                                   ; -> L_416c
  40f4: v_lshl_add_u32 v45, v26, v66, v41
  40fc: s_mov_b64 s[10:11], exec
  4100: s_mov_b64 s[32:33], exec
  4104: v_and_b32_e32 v46, -4, v45
L_4108:
  4108: v_readfirstlane_b32 s0, v31
  410c: v_cmpx_eq_u32_e32 s0, v31
  4110: s_load_dwordx4 s[0:3], s[6:7], s0
  4118: s_waitcnt lgkmcnt(0)
  411c: s_nop 0
  4120: s_nop 0
  4124: s_nop 0
  4128: buffer_load_dword v49, v46, s[0:3], 0 offen
  4130: s_andn2_wrexec_b64 s[32:33], s[32:33]
  4134: s_cbranch_execnz -12                                 ; -> L_4108
  4138: s_mov_b64 exec, s[10:11]
  413c: v_lshlrev_b32_e32 v45, 3, v45
  4140: v_mov_b32_e32 v46, 0xffff
  4148: v_cmp_ne_u32_e64 s[0:1], 0, v66
  4150: v_and_b32_e32 v45, 24, v45
  4154: v_cndmask_b32_e64 v46, 0xff, v46, s[0:1]
  4160: s_waitcnt vmcnt(0)
  4164: v_lshrrev_b32_e32 v45, v45, v49
  4168: v_and_b32_e32 v66, v45, v46
L_416c:
  416c: s_mov_b64 exec, s[8:9]
  4170: v_mov_b32_e32 v45, -1
  4174: v_mov_b32_e32 v72, v66
L_4178:
  4178: s_mov_b64 exec, s[4:5]
  417c: v_mov_b32_e32 v75, 0
  4180: v_cmp_eq_u32_e64 s[0:1], -1, v45
  4188: v_mov_b32_e32 v74, v75
  418c: v_mov_b32_e32 v73, v75
  4190: s_xor_b64 s[0:1], s[0:1], -1
  4194: s_and_saveexec_b64 s[4:5], s[0:1]
  4198: s_cbranch_execz 74                                   ; -> L_42c4
  419c: v_mul_lo_u32 v45, v44, v26
  41a4: s_mov_b64 s[8:9], exec
  41a8: v_add_nc_u32_e32 v41, v45, v41
  41ac: v_cmpx_eq_u32_e32 4, v44
  41b0: s_cbranch_execz 24                                   ; -> L_4214
  41b4: s_mov_b64 s[10:11], exec
  41b8: s_mov_b64 s[32:33], exec
  41bc: s_nop 0
L_41c0:
  41c0: v_readfirstlane_b32 s0, v31
  41c4: v_cmpx_eq_u32_e32 s0, v31
  41c8: s_load_dwordx4 s[0:3], s[6:7], s0
  41d0: s_waitcnt lgkmcnt(0)
  41d4: s_nop 0
  41d8: s_nop 0
  41dc: s_nop 0
  41e0: buffer_load_dword v44, v41, s[0:3], 0 offen
  41e8: s_andn2_wrexec_b64 s[32:33], s[32:33]
  41ec: s_cbranch_execnz -12                                 ; -> L_41c0
  41f0: s_mov_b64 exec, s[10:11]
  41f4: s_waitcnt vmcnt(0)
  41f8: v_bfe_u32 v72, v44, 0, 8
  4200: v_bfe_u32 v73, v44, 8, 8
  4208: v_bfe_u32 v74, v44, 16, 8
  4210: v_lshrrev_b32_e32 v75, 24, v44
L_4214:
  4214: s_andn2_b64 exec, s[8:9], exec
  4218: s_cbranch_execz 42                                   ; -> L_42c4
  421c: s_mov_b64 s[10:11], exec
  4220: v_cmpx_eq_u32_e32 8, v44
  4224: s_cbranch_execz 22                                   ; -> L_4280
  4228: s_mov_b64 s[32:33], exec
  422c: s_mov_b64 s[34:35], exec
L_4230:
  4230: v_readfirstlane_b32 s0, v31
  4234: v_cmpx_eq_u32_e32 s0, v31
  4238: s_load_dwordx4 s[0:3], s[6:7], s0
  4240: s_waitcnt lgkmcnt(0)
  4244: s_nop 0
  4248: s_nop 0
  424c: s_nop 0
  4250: buffer_load_dwordx2 v[44:45], v41, s[0:3], 0 offen
  4258: s_andn2_wrexec_b64 s[34:35], s[34:35]
  425c: s_cbranch_execnz -12                                 ; -> L_4230
  4260: s_mov_b64 exec, s[32:33]
  4264: s_waitcnt vmcnt(0)
  4268: v_lshrrev_b32_e32 v73, 16, v44
  426c: v_lshrrev_b32_e32 v75, 16, v45
  4270: v_and_b32_e32 v72, 0xffff, v44
  4278: v_and_b32_e32 v74, 0xffff, v45
L_4280:
  4280: s_andn2_b64 exec, s[10:11], exec
  4284: s_cbranch_execz 15                                   ; -> L_42c4
  4288: s_mov_b64 s[32:33], exec
  428c: s_mov_b64 s[34:35], exec
L_4290:
  4290: v_readfirstlane_b32 s0, v31
  4294: v_cmpx_eq_u32_e32 s0, v31
  4298: s_load_dwordx4 s[0:3], s[6:7], s0
  42a0: s_waitcnt lgkmcnt(0)
  42a4: s_nop 0
  42a8: s_nop 0
  42ac: s_nop 0
  42b0: buffer_load_dwordx4 v[72:75], v41, s[0:3], 0 offen
  42b8: s_andn2_wrexec_b64 s[34:35], s[34:35]
  42bc: s_cbranch_execnz -12                                 ; -> L_4290
  42c0: s_mov_b64 exec, s[32:33]
L_42c4:
  42c4: s_mov_b64 exec, s[4:5]
  42c8: v_mov_b32_e32 v66, 0
  42cc: v_mov_b32_e32 v77, 1.0
  42d0: v_mov_b32_e32 v71, v66
  42d4: v_mov_b32_e32 v76, v66
  42d8: s_and_saveexec_b64 s[4:5], vcc
  42dc: s_cbranch_execz 32                                   ; -> L_4360
  42e0: v_mul_lo_u32 v26, v50, v26
  42e8: s_mov_b64 s[8:9], exec
  42ec: s_mov_b64 s[10:11], exec
  42f0: v_add_nc_u32_e32 v26, v26, v47
  42f4: s_nop 0
L_42f8:
  42f8: v_readfirstlane_b32 s0, v31
  42fc: v_cmpx_eq_u32_e32 s0, v31
  4300: s_load_dwordx4 s[0:3], s[6:7], s0
  4308: s_waitcnt lgkmcnt(0)
  430c: s_nop 0
  4310: s_nop 0
  4314: s_nop 0
  4318: buffer_load_dword v41, v26, s[0:3], 0 offen
  4320: s_andn2_wrexec_b64 s[10:11], s[10:11]
  4324: s_cbranch_execnz -12                                 ; -> L_42f8
  4328: s_mov_b64 exec, s[8:9]
  432c: s_waitcnt vmcnt(0)
  4330: v_cvt_f32_ubyte0_e32 v26, v41
  4334: v_cvt_f32_ubyte1_e32 v31, v41
  4338: v_cvt_f32_ubyte2_e32 v44, v41
  433c: v_cvt_f32_ubyte3_e32 v41, v41
  4340: v_mul_legacy_f32_e32 v77, 0x3b808081, v26            ; 0x3b808081=0.003921569f
  4348: v_mul_legacy_f32_e32 v76, 0x3b808081, v31            ; 0x3b808081=0.003921569f
  4350: v_mul_legacy_f32_e32 v71, 0x3b808081, v44            ; 0x3b808081=0.003921569f
  4358: v_mul_legacy_f32_e32 v66, 0x3b808081, v41            ; 0x3b808081=0.003921569f
L_4360:
  4360: s_mov_b64 exec, s[4:5]
  4364: s_waitcnt vmcnt(0)
  4368: v_and_b32_e32 v26, 0xfff, v67
  4370: s_mov_b64 s[0:1], exec
  4374: v_add_nc_u32_e32 v26, v26, v24
  4378: buffer_load_dwordx3 v[44:46], v26, s[28:31], 0 idxen
  4380: buffer_load_dwordx3 v[78:80], v26, s[28:31], 0 idxen offset:16
  4388: buffer_load_dwordx3 v[81:83], v26, s[28:31], 0 idxen offset:32
  4390: s_waitcnt vmcnt(2)
  4394: v_mul_legacy_f32_e32 v50, v44, v48
  4398: v_mul_legacy_f32_e32 v49, v45, v48
  439c: v_mul_legacy_f32_e32 v46, v46, v48
  43a0: s_waitcnt vmcnt(1)
  43a4: v_mul_legacy_f32_e32 v47, v78, v48
  43a8: v_mul_legacy_f32_e32 v45, v79, v48
  43ac: v_mul_legacy_f32_e32 v41, v80, v48
  43b0: s_waitcnt vmcnt(0)
  43b4: v_mul_legacy_f32_e32 v44, v81, v48
  43b8: v_mul_legacy_f32_e32 v31, v82, v48
  43bc: v_mul_legacy_f32_e32 v26, v83, v48
  43c0: v_cmpx_lg_f32_e32 0, v43
  43c4: s_cbranch_execz 0xa6                                 ; -> L_4660
  43c8: v_and_b32_e32 v48, 0xfff, v68
  43d0: s_mov_b64 s[2:3], exec
  43d4: v_add_nc_u32_e32 v48, v48, v24
  43d8: buffer_load_dwordx3 v[78:80], v48, s[28:31], 0 idxen
  43e0: buffer_load_dwordx3 v[81:83], v48, s[28:31], 0 idxen offset:16
  43e8: buffer_load_dwordx3 v[84:86], v48, s[28:31], 0 idxen offset:32
  43f0: s_waitcnt vmcnt(2)
  43f4: v_fmac_f32_e32 v50, v78, v43
  43f8: v_fmac_f32_e32 v49, v79, v43
  43fc: v_fmac_f32_e32 v46, v80, v43
  4400: s_waitcnt vmcnt(1)
  4404: v_fmac_f32_e32 v47, v81, v43
  4408: v_fmac_f32_e32 v45, v82, v43
  440c: v_fmac_f32_e32 v41, v83, v43
  4410: s_waitcnt vmcnt(0)
  4414: v_fmac_f32_e32 v44, v84, v43
  4418: v_fmac_f32_e32 v31, v85, v43
  441c: v_fmac_f32_e32 v26, v86, v43
  4420: v_cmpx_lg_f32_e32 0, v42
  4424: s_cbranch_execz 0x8e                                 ; -> L_4660
  4428: v_and_b32_e32 v43, 0xfff, v69
  4430: s_mov_b64 s[4:5], exec
  4434: v_add_nc_u32_e32 v43, v43, v24
  4438: buffer_load_dwordx3 v[67:69], v43, s[28:31], 0 idxen
  4440: buffer_load_dwordx3 v[78:80], v43, s[28:31], 0 idxen offset:16
  4448: buffer_load_dwordx3 v[81:83], v43, s[28:31], 0 idxen offset:32
  4450: s_waitcnt vmcnt(2)
  4454: v_fmac_f32_e32 v50, v67, v42
  4458: v_fmac_f32_e32 v49, v68, v42
  445c: v_fmac_f32_e32 v46, v69, v42
  4460: s_waitcnt vmcnt(1)
  4464: v_fmac_f32_e32 v47, v78, v42
  4468: v_fmac_f32_e32 v45, v79, v42
  446c: v_fmac_f32_e32 v41, v80, v42
  4470: s_waitcnt vmcnt(0)
  4474: v_fmac_f32_e32 v44, v81, v42
  4478: v_fmac_f32_e32 v31, v82, v42
  447c: v_fmac_f32_e32 v26, v83, v42
  4480: v_cmpx_lg_f32_e32 0, v40
  4484: s_cbranch_execz 0x76                                 ; -> L_4660
  4488: v_and_b32_e32 v42, 0xfff, v70
  4490: s_mov_b64 s[6:7], exec
  4494: v_add_nc_u32_e32 v42, v42, v24
  4498: buffer_load_dwordx3 v[67:69], v42, s[28:31], 0 idxen
  44a0: buffer_load_dwordx3 v[78:80], v42, s[28:31], 0 idxen offset:16
  44a8: buffer_load_dwordx3 v[81:83], v42, s[28:31], 0 idxen offset:32
  44b0: s_waitcnt vmcnt(2)
  44b4: v_fmac_f32_e32 v50, v67, v40
  44b8: v_fmac_f32_e32 v49, v68, v40
  44bc: v_fmac_f32_e32 v46, v69, v40
  44c0: s_waitcnt vmcnt(1)
  44c4: v_fmac_f32_e32 v47, v78, v40
  44c8: v_fmac_f32_e32 v45, v79, v40
  44cc: v_fmac_f32_e32 v41, v80, v40
  44d0: s_waitcnt vmcnt(0)
  44d4: v_fmac_f32_e32 v44, v81, v40
  44d8: v_fmac_f32_e32 v31, v82, v40
  44dc: v_fmac_f32_e32 v26, v83, v40
  44e0: v_cmpx_lg_f32_e32 0, v77
  44e4: s_cbranch_execz 94                                   ; -> L_4660
  44e8: v_and_b32_e32 v40, 0xfff, v72
  44f0: s_mov_b64 s[8:9], exec
  44f4: v_add_nc_u32_e32 v40, v40, v24
  44f8: buffer_load_dwordx3 v[67:69], v40, s[28:31], 0 idxen
  4500: buffer_load_dwordx3 v[78:80], v40, s[28:31], 0 idxen offset:16
  4508: buffer_load_dwordx3 v[81:83], v40, s[28:31], 0 idxen offset:32
  4510: s_waitcnt vmcnt(2)
  4514: v_fmac_f32_e32 v50, v67, v77
  4518: v_fmac_f32_e32 v49, v68, v77
  451c: v_fmac_f32_e32 v46, v69, v77
  4520: s_waitcnt vmcnt(1)
  4524: v_fmac_f32_e32 v47, v78, v77
  4528: v_fmac_f32_e32 v45, v79, v77
  452c: v_fmac_f32_e32 v41, v80, v77
  4530: s_waitcnt vmcnt(0)
  4534: v_fmac_f32_e32 v44, v81, v77
  4538: v_fmac_f32_e32 v31, v82, v77
  453c: v_fmac_f32_e32 v26, v83, v77
  4540: v_cmpx_lg_f32_e32 0, v76
  4544: s_cbranch_execz 70                                   ; -> L_4660
  4548: v_and_b32_e32 v40, 0xfff, v73
  4550: s_mov_b64 s[10:11], exec
  4554: v_add_nc_u32_e32 v40, v40, v24
  4558: buffer_load_dwordx3 v[67:69], v40, s[28:31], 0 idxen
  4560: buffer_load_dwordx3 v[77:79], v40, s[28:31], 0 idxen offset:16
  4568: buffer_load_dwordx3 v[80:82], v40, s[28:31], 0 idxen offset:32
  4570: s_waitcnt vmcnt(2)
  4574: v_fmac_f32_e32 v50, v67, v76
  4578: v_fmac_f32_e32 v49, v68, v76
  457c: v_fmac_f32_e32 v46, v69, v76
  4580: s_waitcnt vmcnt(1)
  4584: v_fmac_f32_e32 v47, v77, v76
  4588: v_fmac_f32_e32 v45, v78, v76
  458c: v_fmac_f32_e32 v41, v79, v76
  4590: s_waitcnt vmcnt(0)
  4594: v_fmac_f32_e32 v44, v80, v76
  4598: v_fmac_f32_e32 v31, v81, v76
  459c: v_fmac_f32_e32 v26, v82, v76
  45a0: v_cmpx_lg_f32_e32 0, v71
  45a4: s_cbranch_execz 46                                   ; -> L_4660
  45a8: v_and_b32_e32 v40, 0xfff, v74
  45b0: s_mov_b64 s[32:33], exec
  45b4: v_add_nc_u32_e32 v40, v40, v24
  45b8: buffer_load_dwordx3 v[67:69], v40, s[28:31], 0 idxen
  45c0: buffer_load_dwordx3 v[72:74], v40, s[28:31], 0 idxen offset:16
  45c8: buffer_load_dwordx3 v[76:78], v40, s[28:31], 0 idxen offset:32
  45d0: s_waitcnt vmcnt(2)
  45d4: v_fmac_f32_e32 v50, v67, v71
  45d8: v_fmac_f32_e32 v49, v68, v71
  45dc: v_fmac_f32_e32 v46, v69, v71
  45e0: s_waitcnt vmcnt(1)
  45e4: v_fmac_f32_e32 v47, v72, v71
  45e8: v_fmac_f32_e32 v45, v73, v71
  45ec: v_fmac_f32_e32 v41, v74, v71
  45f0: s_waitcnt vmcnt(0)
  45f4: v_fmac_f32_e32 v44, v76, v71
  45f8: v_fmac_f32_e32 v31, v77, v71
  45fc: v_fmac_f32_e32 v26, v78, v71
  4600: v_cmpx_lg_f32_e32 0, v66
  4604: s_cbranch_execz 22                                   ; -> L_4660
  4608: v_and_b32_e32 v40, 0xfff, v75
  4610: v_add_nc_u32_e32 v24, v40, v24
  4614: s_nop 0
  4618: buffer_load_dwordx3 v[67:69], v24, s[28:31], 0 idxen
  4620: buffer_load_dwordx3 v[70:72], v24, s[28:31], 0 idxen offset:16
  4628: buffer_load_dwordx3 v[73:75], v24, s[28:31], 0 idxen offset:32
  4630: s_waitcnt vmcnt(2)
  4634: v_fmac_f32_e32 v50, v67, v66
  4638: v_fmac_f32_e32 v49, v68, v66
  463c: v_fmac_f32_e32 v46, v69, v66
  4640: s_waitcnt vmcnt(1)
  4644: v_fmac_f32_e32 v47, v70, v66
  4648: v_fmac_f32_e32 v45, v71, v66
  464c: v_fmac_f32_e32 v41, v72, v66
  4650: s_waitcnt vmcnt(0)
  4654: v_fmac_f32_e32 v44, v73, v66
  4658: v_fmac_f32_e32 v31, v74, v66
  465c: v_fmac_f32_e32 v26, v75, v66
L_4660:
  4660: s_mov_b64 exec, s[0:1]
  4664: v_mul_legacy_f32_e32 v40, v33, v12
  4668: v_mul_legacy_f32_e32 v42, v27, v12
  466c: v_mul_legacy_f32_e32 v34, v34, v12
  4670: v_sub_f32_e32 v24, v65, v30
  4674: v_sub_f32_e32 v27, v63, v28
  4678: v_fmac_f32_e32 v40, v56, v13
  467c: v_fmac_f32_e32 v42, v54, v13
  4680: v_fmac_f32_e32 v34, v57, v13
  4684: v_sub_f32_e32 v33, v52, v29
  4688: v_mul_legacy_f32_e32 v39, v39, v12
  468c: v_fmac_f32_e32 v40, v41, v14
  4690: v_mul_legacy_f32_e32 v41, v32, v12
  4694: v_fmac_f32_e32 v42, v26, v14
  4698: v_sub_f32_e32 v26, v51, v28
  469c: v_fmac_f32_e32 v34, v44, v14
  46a0: v_sub_f32_e32 v32, v53, v30
  46a4: v_fmac_f32_e32 v41, v55, v13
  46a8: v_mul_legacy_f32_e32 v38, v38, v12
  46ac: v_mul_legacy_f32_e32 v44, v24, v26
  46b0: v_mul_legacy_f32_e32 v36, v36, v12
  46b4: v_fmac_f32_e32 v39, v62, v13
  46b8: v_fmac_f32_e32 v41, v31, v14
  46bc: v_sub_f32_e32 v31, v64, v29
  46c0: v_fma_f32 v44, v27, v32, -v44
  46c8: v_mul_legacy_f32_e32 v27, v27, v33
  46cc: v_fmac_f32_e32 v38, v61, v13
  46d0: v_mul_legacy_f32_e32 v37, v37, v12
  46d4: v_mul_legacy_f32_e32 v32, v31, v32
  46d8: v_fmac_f32_e32 v36, v59, v13
  46dc: v_fma_f32 v26, v31, v26, -v27
  46e4: v_mul_legacy_f32_e32 v27, v44, v44
  46e8: v_mul_legacy_f32_e32 v35, v35, v12
  46ec: v_fma_f32 v24, v24, v33, -v32
  46f4: v_fmac_f32_e32 v38, v49, v14
  46f8: v_fmac_f32_e32 v37, v60, v13
  46fc: v_fmac_f32_e32 v39, v50, v14
  4700: v_fmac_f32_e32 v35, v58, v13
  4704: v_fmac_f32_e32 v27, v24, v24
  4708: v_fmac_f32_e32 v36, v46, v14
  470c: v_fmac_f32_e32 v37, v47, v14
  4710: v_mul_legacy_f32_e32 v31, v38, v22
  4714: v_fmac_f32_e32 v35, v45, v14
  4718: v_fmac_f32_e32 v27, v26, v26
  471c: v_mul_legacy_f32_e32 v33, v38, v23
  4720: v_mul_legacy_f32_e32 v32, v38, v21
  4724: buffer_load_dword v43, v0, s[16:19], 0 idxen offset:172
  472c: v_fmac_f32_e32 v31, v35, v19
  4730: v_rsq_f32_e32 v27, v27
  4734: v_fmac_f32_e32 v33, v35, v20
  4738: v_fmac_f32_e32 v32, v35, v18
  473c: s_mov_b64 s[0:1], exec
  4740: v_fmac_f32_e32 v31, v41, v16
  4744: v_fmac_f32_e32 v33, v41, v17
  4748: v_fmac_f32_e32 v32, v41, v15
  474c: v_mul_legacy_f32_e32 v45, v27, v24
  4750: v_mul_legacy_f32_e32 v24, v39, v22
  4754: v_mul_legacy_f32_e32 v22, v36, v22
  4758: v_mul_legacy_f32_e32 v46, v27, v26
  475c: v_mul_legacy_f32_e32 v44, v27, v44
  4760: v_mul_legacy_f32_e32 v27, v39, v23
  4764: v_fmac_f32_e32 v24, v37, v19
  4768: v_fmac_f32_e32 v22, v40, v19
  476c: v_mul_legacy_f32_e32 v19, v36, v23
  4770: v_mul_legacy_f32_e32 v26, v39, v21
  4774: v_fmac_f32_e32 v27, v37, v20
  4778: v_mul_legacy_f32_e32 v23, v30, v12
  477c: v_fmac_f32_e32 v24, v34, v16
  4780: v_fmac_f32_e32 v19, v40, v20
  4784: v_mul_legacy_f32_e32 v20, v28, v12
  4788: v_fmac_f32_e32 v26, v37, v18
  478c: v_fmac_f32_e32 v22, v42, v16
  4790: v_mul_legacy_f32_e32 v16, v36, v21
  4794: v_mul_legacy_f32_e32 v21, v29, v12
  4798: v_fmac_f32_e32 v20, v51, v13
  479c: v_fmac_f32_e32 v23, v53, v13
  47a0: v_fmac_f32_e32 v26, v34, v15
  47a4: v_fmac_f32_e32 v27, v34, v17
  47a8: v_fmac_f32_e32 v21, v52, v13
  47ac: v_fmac_f32_e32 v20, v63, v14
  47b0: v_fmac_f32_e32 v16, v40, v18
  47b4: v_fmac_f32_e32 v23, v65, v14
  47b8: v_fmac_f32_e32 v19, v42, v17
  47bc: v_fmac_f32_e32 v21, v64, v14
  47c0: v_mul_legacy_f32_e32 v14, v26, v20
  47c4: v_mul_legacy_f32_e32 v13, v24, v20
  47c8: v_mul_legacy_f32_e32 v12, v27, v20
  47cc: v_fmac_f32_e32 v16, v42, v15
  47d0: v_mul_legacy_f32_e32 v17, v24, v45
  47d4: v_fmac_f32_e32 v14, v21, v32
  47d8: v_fmac_f32_e32 v13, v21, v31
  47dc: v_fmac_f32_e32 v12, v21, v33
  47e0: v_mul_legacy_f32_e32 v15, v26, v45
  47e4: v_fmac_f32_e32 v17, v44, v31
  47e8: v_fmac_f32_e32 v14, v23, v16
  47ec: v_fmac_f32_e32 v13, v23, v22
  47f0: v_fmac_f32_e32 v12, v23, v19
  47f4: buffer_load_dword v23, v7, s[20:23], 0 idxen offset:64
  47fc: v_fmac_f32_e32 v15, v44, v32
  4800: v_mul_legacy_f32_e32 v18, v27, v45
  4804: v_fmac_f32_e32 v17, v46, v22
  4808: v_fmac_f32_e32 v15, v46, v16
  480c: v_fmac_f32_e32 v18, v44, v33
  4810: v_mul_legacy_f32_e32 v20, v17, v17
  4814: v_fmac_f32_e32 v18, v46, v19
  4818: v_fmac_f32_e32 v20, v15, v15
  481c: v_fmac_f32_e32 v20, v18, v18
  4820: v_rsq_f32_e32 v20, v20
  4824: v_mul_legacy_f32_e32 v15, v20, v15
  4828: v_mul_legacy_f32_e32 v17, v20, v17
  482c: v_mul_legacy_f32_e32 v18, v20, v18
  4830: s_waitcnt vmcnt(1)
  4834: v_cvt_f32_f16_e32 v21, v43
  4838: v_cvt_f32_f16_sdwa v20, v43 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:WORD_1
  4840: s_waitcnt vmcnt(0)
  4844: v_cmpx_lt_f32_e32 0, v23
  4848: s_cbranch_execz 86                                   ; -> L_49a4
  484c: v_rcp_f32_e32 v23, v23
  4850: s_mov_b64 s[2:3], exec
  4854: v_mul_legacy_f32_e32 v11, v11, v23
  4858: v_mul_legacy_f32_e32 v10, v10, v23
  485c: v_trunc_f32_e32 v11, v11
  4860: v_trunc_f32_e32 v10, v10
  4864: v_cmpx_gt_f32_e32 v11, v10
  4868: s_cbranch_execz 78                                   ; -> L_49a4
  486c: s_nop 0
  4870: s_nop 0
  4874: s_nop 0
  4878: buffer_load_dword v10, v7, s[20:23], 0 idxen offset:60
  4880: buffer_load_dword v11, v9, s[24:27], 0 idxen offset:12
  4888: s_mov_b32 s6, 0x3c6ef35f                             ; 0x3c6ef35f=0.01458439f
  4890: s_mov_b32 s5, 0x4cdf5a75                             ; 0x4cdf5a75=1.171015e+08f
  4898: v_mad_u32_u24 v20, 0xc083c5, v25, s6
  48a4: s_mov_b32 s4, 0x61c88639                             ; 0x61c88639=f16(-9.495e-05,740)
  48ac: v_lshrrev_b32_e32 v21, 12, v20
  48b0: v_xor_b32_e32 v20, v21, v20
  48b4: v_mad_u32_u24 v20, 0xc083c5, v20, s5
  48c0: v_lshrrev_b32_e32 v21, 12, v20
  48c4: v_xor_b32_e32 v20, v21, v20
  48c8: v_mad_u32_u24 v20, 0xc083c5, v20, s4
  48d4: v_lshrrev_b32_e32 v21, 12, v20
  48d8: v_xor_b32_e32 v20, v21, v20
  48dc: v_mad_u32_u24 v21, 0xc083c5, v20, s6
  48e8: v_and_b32_e32 v23, 1, v20
  48ec: v_and_b32_e32 v20, 0xffffff, v20
  48f4: v_lshrrev_b32_e32 v25, 12, v21
  48f8: v_cvt_f32_ubyte0_e32 v23, v23
  48fc: v_cvt_f32_u32_e32 v20, v20
  4900: v_xor_b32_e32 v21, v25, v21
  4904: v_mad_u32_u24 v21, 0xc083c5, v21, s5
  4910: v_lshrrev_b32_e32 v25, 12, v21
  4914: v_xor_b32_e32 v21, v25, v21
  4918: v_mad_u32_u24 v21, 0xc083c5, v21, s4
  4924: v_lshrrev_b32_e32 v25, 12, v21
  4928: v_xor_b32_e32 v21, v25, v21
  492c: v_bfe_u32 v25, v21, 16, 1
  4934: v_and_b32_e32 v21, 0xffffff, v21
  493c: v_cvt_f32_ubyte0_e32 v25, v25
  4940: v_cvt_f32_u32_e32 v28, v21
  4944: s_waitcnt vmcnt(0)
  4948: v_mul_legacy_f32_e32 v21, v11, v10
  494c: v_fma_f32 v10, -v11, v10, 0x40c90fdb                 ; 0x40c90fdb=6.283185f
  4958: v_mul_legacy_f32_e32 v11, 0x33800000, v21            ; 0x33800000=f16(0,0.23438)
  4960: v_mul_legacy_f32_e32 v25, v25, v10
  4964: v_mul_legacy_f32_e32 v10, v23, v10
  4968: s_setreg_imm32_b32 hwreg(HW_REG_MODE, 2, 2), 0
  4970: v_fma_mixlo_f16 v21, v11, v28, v25
  4978: v_fma_mixlo_f16 v23, v11, v20, v10
  4980: v_lshlrev_b32_e32 v29, 16, v21
  4984: v_fma_f32 v21, v11, v20, v10
  498c: v_fma_f32 v20, v11, v28, v25
  4994: v_or_b32_sdwa v10, v29, v23 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_0
  499c: buffer_store_dword v10, v0, s[16:19], 0 idxen offset:172
L_49a4:
  49a4: s_mov_b64 exec, s[0:1]
  49a8: s_nop 0
  49ac: s_nop 0
  49b0: buffer_load_dword v11, v9, s[24:27], 0 idxen offset:4
  49b8: buffer_load_dword v23, v7, s[20:23], 0 idxen offset:48
  49c0: buffer_load_dword v25, v7, s[20:23], 0 idxen offset:52
  49c8: buffer_load_dword v28, v7, s[20:23], 0 idxen offset:56
  49d0: v_mul_legacy_f32_e32 v7, 0.15915494, v21
  49d4: v_mul_legacy_f32_e32 v10, 0.15915494, v20
  49d8: s_mov_b64 s[0:1], exec
  49dc: v_trunc_f32_e32 v7, v7
  49e0: v_trunc_f32_e32 v10, v10
  49e4: v_fma_f32 v7, v21, 0.15915494, -v7
  49ec: v_fma_f32 v10, v20, 0.15915494, -v10
  49f4: v_sin_f32_e32 v9, v7
  49f8: v_sin_f32_e32 v20, v10
  49fc: v_cos_f32_e32 v7, v7
  4a00: v_cos_f32_e32 v10, v10
  4a04: v_sub_f32_e64 v7, -v7, v10
  4a0c: v_mul_legacy_f32_e32 v10, v20, v20
  4a10: v_mul_legacy_f32_e32 v20, 0xc11ce80a, v20            ; 0xc11ce80a=-9.80665f
  4a18: v_fmac_f32_e32 v10, v9, v9
  4a1c: v_mul_legacy_f32_e32 v9, 0x411ce80a, v9              ; 0x411ce80a=9.80665f
  4a24: v_fmac_f32_e32 v10, v7, v7
  4a28: v_mul_legacy_f32_e32 v7, 0x411ce80a, v7              ; 0x411ce80a=9.80665f
  4a30: v_rsq_f32_e32 v10, v10
  4a34: v_mul_legacy_f32_e32 v21, v9, v10
  4a38: v_mul_legacy_f32_e32 v20, v20, v10
  4a3c: v_mul_legacy_f32_e32 v29, v7, v10
  4a40: s_waitcnt vmcnt(3)
  4a44: v_mul_legacy_f32_e32 v10, v20, v11
  4a48: v_mul_legacy_f32_e32 v9, v21, v11
  4a4c: s_waitcnt vmcnt(1)
  4a50: v_fmac_f32_e32 v23, v25, v6
  4a54: v_mul_legacy_f32_e32 v7, v29, v11
  4a58: v_mul_legacy_f32_e32 v6, 0x3dcccccd, v23             ; 0x3dcccccd=0.1f
  4a60: v_sub_f32_e32 v5, v23, v5
  4a64: v_max_f32_e64 v23, v4, v4 clamp
  4a6c: v_mul_legacy_f32_e32 v4, v24, v1
  4a70: v_rcp_f32_e32 v6, v6
  4a74: v_fmac_f32_e32 v4, v2, v31
  4a78: v_fmac_f32_e32 v4, v3, v22
  4a7c: v_mul_legacy_f32_e64 v6, v5, v6 clamp
  4a84: v_mul_legacy_f32_e32 v5, v26, v1
  4a88: v_mul_legacy_f32_e32 v1, v27, v1
  4a8c: v_fmac_f32_e32 v5, v2, v32
  4a90: v_fmac_f32_e32 v1, v2, v33
  4a94: v_mul_legacy_f32_e64 v2, s62, s62
  4a9c: v_fmac_f32_e32 v5, v3, v16
  4aa0: v_fmac_f32_e32 v1, v3, v19
  4aa4: v_fmac_f32_e32 v4, v2, v21
  4aa8: s_waitcnt vmcnt(0)
  4aac: v_mul_legacy_f32_e32 v3, v11, v28
  4ab0: v_fmac_f32_e32 v5, v2, v20
  4ab4: v_fmac_f32_e32 v1, v2, v29
  4ab8: v_mul_legacy_f32_e32 v20, v17, v4
  4abc: v_mul_legacy_f32_e32 v2, v3, v6
  4ac0: v_fmac_f32_e32 v20, v15, v5
  4ac4: v_mul_legacy_f32_e32 v2, v2, v23
  4ac8: v_fmac_f32_e32 v20, v18, v1
  4acc: v_mul_legacy_f32_e32 v6, v2, v2
  4ad0: v_fmac_f32_e64 v4, -v20, v17
  4ad8: v_fmac_f32_e64 v5, -v20, v15
  4ae0: v_fmac_f32_e64 v1, -v20, v18
  4ae8: v_mul_legacy_f32_e32 v3, v4, v4
  4aec: v_fmac_f32_e32 v3, v5, v5
  4af0: v_fmac_f32_e32 v3, v1, v1
  4af4: v_cmpx_gt_f32_e32 v3, v6
  4af8: v_rsq_f32_e32 v3, v3
  4afc: v_mul_legacy_f32_e32 v5, v5, v2
  4b00: v_mul_legacy_f32_e32 v4, v4, v2
  4b04: v_mul_legacy_f32_e32 v1, v1, v2
  4b08: v_mul_legacy_f32_e32 v5, v5, v3
  4b0c: v_mul_legacy_f32_e32 v4, v4, v3
  4b10: v_mul_legacy_f32_e32 v1, v1, v3
  4b14: s_mov_b64 exec, s[0:1]
  4b18: v_mul_legacy_f32_e32 v2, v16, v33
  4b1c: v_mul_legacy_f32_e32 v18, v22, v33
  4b20: v_mul_legacy_f32_e32 v11, v16, v31
  4b24: v_mul_legacy_f32_e32 v15, v19, v24
  4b28: v_mul_legacy_f32_e32 v20, v33, v26
  4b2c: v_fma_f32 v2, v19, v32, -v2
  4b34: v_fma_f32 v3, v19, v31, -v18
  4b3c: v_fma_f32 v6, v22, v32, -v11
  4b44: v_mul_legacy_f32_e32 v11, v19, v32
  4b48: v_mul_legacy_f32_e32 v18, v16, v27
  4b4c: v_mul_legacy_f32_e32 v17, v2, v24
  4b50: v_fma_f32 v15, v22, v27, -v15
  4b58: v_mul_legacy_f32_e32 v23, v32, v24
  4b5c: v_fma_f32 v11, v16, v33, -v11
  4b64: v_fma_f32 v18, v19, v26, -v18
  4b6c: v_fma_f32 v21, v3, v26, -v17
  4b74: v_mul_legacy_f32_e32 v17, v31, v27
  4b78: v_fma_f32 v19, v32, v27, -v20
  4b80: v_fmac_f32_e32 v14, s62, v5
  4b84: v_fma_f32 v20, v31, v26, -v23
  4b8c: v_fmac_f32_e32 v21, v6, v27
  4b90: v_fma_f32 v17, v33, v24, -v17
  4b98: v_fmac_f32_e32 v13, s62, v4
  4b9c: v_fmac_f32_e32 v12, s62, v1
  4ba0: v_rcp_f32_e32 v2, v21
  4ba4: v_mul_legacy_f32_e32 v21, v22, v26
  4ba8: v_fma_f32 v16, v16, v24, -v21
  4bb0: v_mul_legacy_f32_e32 v22, v17, v2
  4bb4: v_mul_legacy_f32_e32 v3, v3, v2
  4bb8: v_mul_legacy_f32_e32 v21, v15, v2
  4bbc: v_mul_legacy_f32_e32 v23, v18, v2
  4bc0: v_mul_legacy_f32_e32 v24, v19, v2
  4bc4: v_mul_legacy_f32_e32 v17, v22, v5
  4bc8: v_mul_legacy_f32_e32 v25, v16, v2
  4bcc: v_mul_legacy_f32_e32 v16, v21, v5
  4bd0: v_mul_legacy_f32_e32 v11, v11, v2
  4bd4: v_mul_legacy_f32_e32 v15, v3, v5
  4bd8: v_mul_legacy_f32_e32 v18, v14, v3
  4bdc: v_mul_legacy_f32_e32 v19, v14, v21
  4be0: v_fmac_f32_e32 v16, v4, v23
  4be4: v_mul_legacy_f32_e32 v26, v20, v2
  4be8: v_fmac_f32_e32 v17, v4, v24
  4bec: v_mul_legacy_f32_e32 v20, v14, v22
  4bf0: v_mul_legacy_f32_e32 v6, v6, v2
  4bf4: v_mul_legacy_f32_e32 v2, v3, v10
  4bf8: v_fmac_f32_e32 v15, v4, v11
  4bfc: v_mul_legacy_f32_e32 v3, v21, v10
  4c00: v_mul_legacy_f32_e32 v4, v22, v10
  4c04: v_fmac_f32_e32 v18, v13, v11
  4c08: v_fmac_f32_e32 v2, v9, v11
  4c0c: v_fmac_f32_e32 v19, v13, v23
  4c10: v_fmac_f32_e32 v20, v13, v24
  4c14: v_fmac_f32_e32 v3, v9, v23
  4c18: v_fmac_f32_e32 v4, v9, v24
  4c1c: v_fmac_f32_e32 v15, v1, v6
  4c20: v_fmac_f32_e32 v16, v1, v25
  4c24: v_fmac_f32_e32 v17, v1, v26
  4c28: v_fmac_f32_e32 v2, v7, v6
  4c2c: v_fmac_f32_e32 v18, v12, v6
  4c30: v_fmac_f32_e32 v19, v12, v25
  4c34: v_fmac_f32_e32 v20, v12, v26
  4c38: v_fmac_f32_e32 v3, v7, v25
  4c3c: v_fmac_f32_e32 v4, v7, v26
  4c40: buffer_store_dwordx3 v[18:20], v0, s[16:19], 0 idxen offset:128
  4c48: buffer_store_dwordx3 v[15:17], v0, s[16:19], 0 idxen offset:140
  4c50: buffer_store_dwordx3 v[2:4], v0, s[16:19], 0 idxen offset:152
L_4c58:
  4c58: s_mov_b64 exec, s[14:15]
  4c5c: v_mov_b32_e32 v32, -1
  4c60: buffer_store_dword v8, v0, s[16:19], 0 idxen
L_4c68:
  4c68: s_mov_b64 exec, s[50:51]
  4c6c: v_cmp_eq_u32_e32 vcc, -1, v32
  4c70: s_xor_b64 s[0:1], vcc, -1
  4c74: s_and_saveexec_b64 s[0:1], s[0:1]
  4c78: s_cbranch_execz 0x85                                 ; -> L_4e90
  4c7c: buffer_load_dword v2, v0, s[16:19], 0 idxen offset:16
  4c84: s_mov_b64 s[8:9], exec
  4c88: s_waitcnt vmcnt(0)
  4c8c: v_cmpx_ne_u32_e32 -1, v2
  4c90: s_cbranch_execz 73                                   ; -> L_4db8
  4c94: s_load_dwordx4 s[0:3], s[48:49], 0xc0
  4c9c: s_load_dwordx4 s[4:7], s[48:49], 0x180
  4ca4: s_waitcnt lgkmcnt(0)
  4ca8: s_buffer_load_dword s12, s[4:7], 12
  4cb0: s_buffer_load_dwordx2 s[10:11], s[4:7], 20
  4cb8: s_buffer_load_dwordx2 s[4:5], s[4:7], 36
  4cc0: s_waitcnt lgkmcnt(0)
  4cc4: s_and_b32 s6, s12, 31
  4cc8: v_subrev_nc_u32_e32 v1, s10, v2
  4ccc: s_sub_i32 s7, 0, s5
  4cd0: buffer_load_dword v3, v1, s[0:3], 0 offen
  4cd8: s_waitcnt vmcnt(0)
  4cdc: v_and_b32_e32 v3, 0x7fffffff, v3
  4ce4: buffer_store_dword v3, v1, s[0:3], 0 offen
  4cec: buffer_load_dword v3, v1, s[0:3], 0 offen
  4cf4: s_waitcnt vmcnt(0)
  4cf8: v_and_b32_e32 v3, 0xffffff, v3
  4d00: v_lshl_add_u32 v3, v3, s6, v2
  4d08: v_cvt_f32_u32_e32 v2, s5
  4d0c: buffer_load_dword v4, v3, s[0:3], 0 offen
  4d14: v_rcp_iflag_f32_e32 v2, v2
  4d18: v_mul_legacy_f32_e32 v2, 0x4f7ffffe, v2
  4d20: v_cvt_u32_f32_e32 v2, v2
  4d24: v_readfirstlane_b32 s6, v2
  4d28: v_subrev_nc_u32_e32 v2, s11, v1
  4d2c: s_mul_i32 s7, s7, s6
  4d30: s_mul_hi_u32 s7, s6, s7
  4d34: s_add_i32 s6, s6, s7
  4d38: v_mul_hi_u32 v5, v2, s6
  4d40: s_mov_b64 s[6:7], exec
  4d44: v_mul_lo_u32 v7, v5, s5
  4d4c: v_add_nc_u32_e32 v6, 1, v5
  4d50: v_sub_nc_u32_e32 v2, v2, v7
  4d54: v_cmp_le_u32_e32 vcc, s5, v2
  4d58: v_subrev_nc_u32_e32 v7, s5, v2
  4d5c: v_cndmask_b32_e32 v5, v5, v6, vcc
  4d60: v_cndmask_b32_e32 v2, v2, v7, vcc
  4d64: v_add_nc_u32_e32 v6, 1, v5
  4d68: v_cmp_le_u32_e32 vcc, s5, v2
  4d6c: v_cndmask_b32_e32 v2, v5, v6, vcc
  4d70: s_waitcnt vmcnt(0)
  4d74: v_and_b32_e32 v4, 0x7fffffff, v4
  4d7c: buffer_store_dword v4, v3, s[0:3], 0 offen
  4d84: v_cmpx_gt_u32_e32 s4, v2
  4d88: s_cbranch_execz 6                                    ; -> L_4da4
  4d8c: s_load_dwordx4 s[0:3], s[48:49], 0x100
  4d94: v_lshlrev_b32_e32 v2, 2, v2
  4d98: s_waitcnt lgkmcnt(0)
  4d9c: buffer_atomic_umin v1, v2, s[0:3], 0 offen
L_4da4:
  4da4: s_mov_b64 exec, s[6:7]
  4da8: v_mov_b32_e32 v1, -1
  4dac: s_nop 0
  4db0: buffer_store_dword v1, v0, s[16:19], 0 idxen offset:16
L_4db8:
  4db8: s_mov_b64 exec, s[8:9]
  4dbc: s_load_dwordx4 s[0:3], s[48:49], 0xe0
  4dc4: v_mov_b32_e32 v1, 0
  4dc8: s_mov_b64 s[4:5], exec
  4dcc: s_mov_b64 s[6:7], exec
  4dd0: buffer_store_dword v1, v0, s[16:19], 0 idxen
  4dd8: s_branch 3                                           ; -> L_4de8
  4ddc: s_nop 0
L_4de0:
  4de0: s_and_b64 exec, s[8:9], s[6:7]
  4de4: s_nop 0
L_4de8:
  4de8: s_waitcnt lgkmcnt(0)
  4dec: s_nop 0
  4df0: buffer_load_dword v1, off, s[0:3], 0
  4df8: s_waitcnt vmcnt(0)
  4dfc: v_readfirstlane_b32 s10, v1
  4e00: s_add_i32 s8, s10, 1
  4e04: v_mov_b32_e32 v3, s10
  4e08: s_max_i32 s8, s8, 1
  4e0c: v_mov_b32_e32 v2, s8
  4e10: v_mov_b32_e32 v7, s8
  4e14: s_mov_b64 s[8:9], exec
  4e18: buffer_atomic_cmpswap v[2:3], off, s[0:3], 0 glc
  4e20: s_waitcnt vmcnt(0)
  4e24: v_cmpx_eq_u32_e32 s10, v2
  4e28: s_andn2_b64 s[6:7], s[6:7], exec
  4e2c: s_cbranch_scc1 -20                                   ; -> L_4de0
  4e30: s_mov_b64 exec, s[4:5]
  4e34: v_or_b32_e32 v2, 0x80000000, v0                      ; 0x80000000=-0f
  4e3c: s_mov_b64 s[4:5], exec
  4e40: s_branch 3                                           ; -> L_4e50
  4e44: s_nop 0
L_4e48:
  4e48: s_and_b64 exec, s[6:7], s[4:5]
  4e4c: s_nop 0
L_4e50:
  4e50: s_nop 0
  4e54: s_nop 0
  4e58: buffer_load_dword v0, v7, s[0:3], 0 idxen
  4e60: s_mov_b64 s[6:7], exec
  4e64: s_waitcnt vmcnt(0)
  4e68: v_or_b32_e32 v3, -2.0, v0
  4e6c: v_mov_b32_e32 v5, v3
  4e70: v_mov_b32_e32 v4, v2
  4e74: buffer_atomic_cmpswap v[4:5], v7, s[0:3], 0 idxen glc
  4e7c: s_waitcnt vmcnt(0)
  4e80: v_cmpx_eq_u32_e32 v4, v3
  4e84: s_nop 0
  4e88: s_andn2_b64 s[4:5], s[4:5], exec
  4e8c: s_cbranch_scc1 -18                                   ; -> L_4e48
L_4e90:
  4e90: s_endpgm
