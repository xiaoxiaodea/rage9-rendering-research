; ============================================================================
; SHADER: ShallowWaterSim:CS_ApplyDisturb_1cb9a44e_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0xc98 (2864B, header) | INSNS: 503 | BAD: 0 | CONST_POOL: 0B
; ----------------------------------------------------------------------------
; USED RESOURCES (10 entries):
;   cbv  root=table        slot= 0 sgpr=s4  tbl_off=0x060 ( 96) reg=  6 stride=0 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg=104 stride=64 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=106 stride=16 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=105 stride=16 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=107 stride=32 dw=4
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg= 12 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=  9 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg= 10 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg= 13 stride=0 dw=4
;   cbv  root=constants    slot= 2 sgpr=s6  tbl_off=0x000 (  0) reg=503 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=75 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=74 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=110 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=111 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=73 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=112 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=71 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=104 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=10 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=13 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=12 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=107 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=105 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=106 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=9 tbl_off=0x028
;   slot= 2 type=constants      sgpr=s6..s7 base_reg=503 tbl_off=0x000
;   slot= 0 type=resource_heap  sgpr=s8..s8 base_reg=0 tbl_off=0x000
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s2, s9
  0008: s_mov_b32 s9, 0
  000c: s_lshl_b32 s0, s7, 5
  0010: s_mov_b32 s36, s5
  0014: s_mov_b32 s37, 0
  0018: v_lshl_add_u32 v9, s2, 5, v0
  0020: s_load_dwordx4 s[32:35], s[8:9], s0
  0028: s_load_dwordx4 s[0:3], s[36:37], null
  0030: s_load_dwordx4 s[20:23], s[36:37], 32
  0038: s_lshl_b32 s6, s6, 5
  003c: v_lshl_add_u32 v1, v9, 1, v9
  0044: s_load_dwordx4 s[28:31], s[36:37], 64
  004c: s_load_dwordx4 s[24:27], s[36:37], 96
  0054: s_load_dwordx4 s[8:11], s[8:9], s6
  005c: v_add_nc_u32_e32 v56, 32, v0
  0060: v_add_nc_u32_e32 v10, 1, v1
  0064: v_add_nc_u32_e32 v11, 2, v1
  0068: s_movk_i32 s6, 0xc00
  006c: v_lshlrev_b32_e32 v57, 4, v0
  0070: v_lshlrev_b32_e32 v73, 2, v0
  0074: v_lshl_add_u32 v60, v0, 6, s6
  007c: v_lshlrev_b32_e32 v58, 4, v56
  0080: s_load_dwordx8 s[12:19], s[36:37], 0x80
  0088: v_add_nc_u32_e32 v61, 0x800, v57
  0090: v_add_nc_u32_e32 v57, 0x400, v57
  0098: s_mov_b32 s5, 0
  009c: s_waitcnt lgkmcnt(0)
  00a0: buffer_load_format_x v30, v1, s[32:35], 0 idxen
  00a8: buffer_load_dwordx4 v[1:4], v0, s[0:3], 0 idxen
  00b0: buffer_load_dwordx4 v[5:8], v0, s[0:3], 0 idxen offset:16
  00b8: buffer_load_format_x v52, v10, s[32:35], 0 idxen
  00c0: buffer_load_format_x v53, v11, s[32:35], 0 idxen
  00c8: buffer_load_dwordx4 v[10:13], v0, s[0:3], 0 idxen offset:32
  00d0: buffer_load_dwordx4 v[14:17], v0, s[0:3], 0 idxen offset:48
  00d8: buffer_load_dwordx4 v[18:21], v0, s[28:31], 0 idxen
  00e0: buffer_load_dwordx4 v[22:25], v0, s[20:23], 0 idxen
  00e8: buffer_load_dword v62, v0, s[24:27], 0 idxen
  00f0: buffer_load_dword v63, v0, s[24:27], 0 idxen offset:4
  00f8: buffer_load_dword v64, v0, s[24:27], 0 idxen offset:8
  0100: buffer_load_dword v0, v0, s[24:27], 0 idxen offset:12
  0108: buffer_load_dwordx4 v[26:29], v56, s[0:3], 0 idxen
  0110: v_add_nc_u32_e32 v69, 0x800, v58
  0118: v_add_nc_u32_e32 v58, 0x400, v58
  0120: s_waitcnt vmcnt(13)
  0124: v_lshlrev_b32_e32 v42, 4, v30
  0128: buffer_load_dwordx4 v[30:33], v56, s[0:3], 0 idxen offset:16
  0130: buffer_load_dwordx4 v[34:37], v56, s[0:3], 0 idxen offset:32
  0138: buffer_load_dwordx4 v[38:41], v56, s[28:31], 0 idxen
  0140: s_waitcnt vmcnt(13)
  0144: v_lshlrev_b32_e32 v52, 4, v52
  0148: buffer_load_dwordx2 v[50:51], v42, s[8:11], 0 offen
  0150: buffer_load_dwordx4 v[42:45], v56, s[20:23], 0 idxen
  0158: buffer_load_dword v59, v56, s[24:27], 0 idxen offset:8
  0160: buffer_load_dword v66, v56, s[24:27], 0 idxen
  0168: buffer_load_dword v67, v56, s[24:27], 0 idxen offset:4
  0170: buffer_load_dword v68, v56, s[24:27], 0 idxen offset:12
  0178: buffer_load_dwordx4 v[46:49], v56, s[0:3], 0 idxen offset:48
  0180: s_waitcnt vmcnt(19)
  0184: v_lshlrev_b32_e32 v54, 4, v53
  0188: buffer_load_dwordx2 v[77:78], v52, s[8:11], 0 offen
  0190: v_lshl_add_u32 v56, v56, 6, s6
  0198: ds_write2_b32 v60, v3, v4 offset0:2 offset1:3
  01a0: ds_write2_b32 v60, v1, v2 offset1:1
  01a8: buffer_load_dwordx2 v[54:55], v54, s[8:11], 0 offen
  01b0: ds_write2_b32 v60, v7, v8 offset0:6 offset1:7
  01b8: ds_write2_b32 v60, v5, v6 offset0:4 offset1:5
  01c0: s_waitcnt vmcnt(20)
  01c4: ds_write2_b32 v60, v12, v13 offset0:10 offset1:11
  01cc: ds_write2_b32 v60, v10, v11 offset0:8 offset1:9
  01d4: s_waitcnt vmcnt(19)
  01d8: ds_write2_b32 v60, v16, v17 offset0:14 offset1:15
  01e0: ds_write2_b32 v60, v14, v15 offset0:12 offset1:13
  01e8: s_waitcnt vmcnt(18)
  01ec: ds_write2_b32 v61, v20, v21 offset0:2 offset1:3
  01f4: ds_write2_b32 v61, v18, v19 offset1:1
  01fc: s_waitcnt vmcnt(17)
  0200: ds_write2_b32 v57, v24, v25 offset0:2 offset1:3
  0208: ds_write2_b32 v57, v22, v23 offset1:1
  0210: s_waitcnt vmcnt(14)
  0214: ds_write2st64_b32 v73, v64, v62 offset0:2 offset1:3
  021c: s_waitcnt vmcnt(13)
  0220: ds_write2st64_b32 v73, v0, v63 offset1:1
  0228: s_waitcnt vmcnt(12)
  022c: ds_write2_b32 v56, v28, v29 offset0:2 offset1:3
  0234: ds_write2_b32 v56, v26, v27 offset1:1
  023c: s_load_dwordx4 s[0:3], s[36:37], 0xa0
  0244: v_nop
  0248: s_load_dwordx4 s[8:11], s[36:37], 0xc0
  0250: s_waitcnt lgkmcnt(0)
  0254: s_buffer_load_dword s22, s[0:3], 32
  025c: s_buffer_load_dwordx2 s[20:21], s[8:11], null
  0264: s_buffer_load_dwordx4 s[8:11], s[0:3], 16
  026c: s_mov_b32 s0, exec_lo
  0270: s_waitcnt vmcnt(11)
  0274: ds_write2_b32 v56, v32, v33 offset0:6 offset1:7
  027c: ds_write2_b32 v56, v30, v31 offset0:4 offset1:5
  0284: s_waitcnt vmcnt(10)
  0288: ds_write2_b32 v56, v36, v37 offset0:10 offset1:11
  0290: ds_write2_b32 v56, v34, v35 offset0:8 offset1:9
  0298: s_waitcnt vmcnt(9)
  029c: ds_write2_b32 v69, v40, v41 offset0:2 offset1:3
  02a4: s_waitcnt vmcnt(8)
  02a8: v_lshrrev_b32_e32 v0, 16, v51
  02ac: ds_write2_b32 v69, v38, v39 offset1:1
  02b4: s_waitcnt vmcnt(7)
  02b8: ds_write2_b32 v58, v44, v45 offset0:2 offset1:3
  02c0: ds_write2_b32 v58, v42, v43 offset1:1
  02c8: s_waitcnt vmcnt(3)
  02cc: ds_write2_b32 v73, v68, v67 offset0:32 offset1:96
  02d4: v_lshl_add_u32 v8, v0, 6, s6
  02dc: s_waitcnt vmcnt(2)
  02e0: ds_write2_b32 v56, v48, v49 offset0:14 offset1:15
  02e8: ds_write2_b32 v73, v59, v66 offset0:160 offset1:224
  02f0: ds_write2_b32 v56, v46, v47 offset0:12 offset1:13
  02f8: s_waitcnt lgkmcnt(0)
  02fc: ds_read2_b32 v[0:1], v8 offset1:1
  0304: ds_read2_b32 v[15:16], v8 offset0:4 offset1:5
  030c: ds_read2_b32 v[21:22], v8 offset0:8 offset1:9
  0314: ds_read2_b32 v[3:4], v8 offset0:12 offset1:13
  031c: s_mov_b32 s6, 4
  0320: s_waitcnt vmcnt(1)
  0324: v_fma_mix_f32 v26, v78, 1.0, v51 op_sel_hi:[1,0,1]
  032c: s_waitcnt lgkmcnt(3)
  0330: v_fma_mix_f32 v12, v0, v77, 0 op_sel_hi:[0,1,0]
  0338: v_fma_mix_f32 v5, v0, v50, 0 op_sel_hi:[0,1,0]
  0340: v_fma_mix_f32 v7, v1, v77, 0 op_sel_hi:[0,1,0]
  0348: v_fma_mix_f32 v11, v1, v50, 0 op_sel_hi:[0,1,0]
  0350: s_waitcnt vmcnt(0)
  0354: v_fma_mix_f32 v0, v0, v54, 0 op_sel_hi:[0,1,0]
  035c: v_fma_mix_f32 v1, v1, v54, 0 op_sel_hi:[0,1,0]
  0364: s_waitcnt lgkmcnt(2)
  0368: v_fma_mix_f32 v10, v50, v15, v5 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0370: v_fma_mix_f32 v13, v77, v16, v7 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0378: v_fma_mix_f32 v5, v50, v16, v11 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0380: v_fma_mix_f32 v12, v77, v15, v12 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0388: v_fma_mix_f32 v0, v54, v15, v0 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0390: v_fma_mix_f32 v1, v54, v16, v1 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0398: s_waitcnt lgkmcnt(1)
  039c: v_fma_mix_f32 v17, v78, v22, v13 op_sel_hi:[1,0,0]
  03a4: v_fma_mix_f32 v16, v51, v22, v5 op_sel_hi:[1,0,0]
  03ac: v_fma_mix_f32 v10, v51, v21, v10 op_sel_hi:[1,0,0]
  03b4: v_fma_mix_f32 v11, v78, v21, v12 op_sel_hi:[1,0,0]
  03bc: v_fma_mix_f32 v35, v55, v21, v0 op_sel_hi:[1,0,0]
  03c4: v_fma_mix_f32 v39, v55, v22, v1 op_sel_hi:[1,0,0]
  03cc: v_add_f32_e32 v1, v17, v16
  03d0: v_lshlrev_b32_sdwa v5, s6, v51 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  03d8: v_add_f32_e32 v0, v11, v10
  03dc: v_fma_mix_f32 v13, v77, 1.0, v50 op_sel:[1,0,1] op_sel_hi:[1,0,1]
  03e4: v_fma_mix_f32 v15, v26, 1.0, v55 op_sel_hi:[0,0,1]
  03ec: v_add_f32_e32 v23, v1, v39
  03f0: v_rcp_f32_e32 v1, s11
  03f4: v_add_f32_e32 v22, v0, v35
  03f8: v_add_nc_u32_e32 v6, 0x400, v5
  0400: ds_read_b32 v30, v5 offset:1032
  0408: s_waitcnt lgkmcnt(1)
  040c: v_fmac_f32_e32 v23, 0x40400000, v4                   ; 0x40400000=3f
  0414: v_rcp_f32_e32 v0, s10
  0418: v_fmac_f32_e32 v22, 0x40400000, v3                   ; 0x40400000=3f
  0420: v_add_nc_u32_e32 v12, 0x800, v5
  0428: ds_read_b32 v24, v5 offset:2056
  0430: v_fma_f32 v3, 0x3eaaaaab, v23, -s21                  ; 0x3eaaaaab=0.3333333f
  043c: ds_read2_b32 v[5:6], v6 offset1:1
  0444: v_fma_f32 v2, 0x3eaaaaab, v22, -s20                  ; 0x3eaaaaab=0.3333333f
  0450: ds_read2_b32 v[36:37], v8 offset0:10 offset1:14
  0458: v_fma_mix_f32 v13, v13, 1.0, v54 op_sel:[0,0,1] op_sel_hi:[0,0,1]
  0460: v_mul_legacy_f32_e32 v1, v3, v1
  0464: ds_read2_b32 v[3:4], v8 offset0:2 offset1:6
  046c: v_mul_legacy_f32_e32 v0, v2, v0
  0470: ds_read2_b32 v[18:19], v12 offset1:1
  0478: v_mul_legacy_f32_e32 v43, 0x3eaaaaab, v13            ; 0x3eaaaaab=0.3333333f
  0480: v_cvt_u32_f32_e32 v1, v1
  0484: v_fma_mix_f32 v12, v77, 1.0, v50 op_sel_hi:[1,0,1]
  048c: v_cvt_u32_f32_e32 v0, v0
  0490: v_mul_legacy_f32_e32 v32, 0x3eaaaaab, v15            ; 0x3eaaaaab=0.3333333f
  0498: s_waitcnt lgkmcnt(5)
  049c: v_mul_legacy_f32_e32 v27, v30, v43
  04a0: v_sub_f32_e32 v11, v11, v10
  04a4: v_fma_mix_f32 v12, v12, 1.0, v54 op_sel_hi:[0,0,1]
  04ac: image_load v[0:2], v[0:1], s[12:19] dmask:0x7 dim:SQ_RSRC_IMG_2D unorm
  04b4: v_sub_f32_e32 v15, v35, v10
  04b8: v_sub_f32_e32 v17, v17, v16
  04bc: s_mov_b32 s6, 2
  04c0: s_waitcnt lgkmcnt(3)
  04c4: v_mul_legacy_f32_e32 v7, v5, v32
  04c8: v_fma_f32 v27, v6, v32, -v27
  04d0: v_mul_legacy_f32_e32 v42, 0x3eaaaaab, v23            ; 0x3eaaaaab=0.3333333f
  04d8: s_waitcnt lgkmcnt(1)
  04dc: v_fma_mix_f32 v13, v3, v50, 0 op_sel_hi:[0,1,0]
  04e4: v_fma_mix_f32 v31, v3, v54, 0 op_sel_hi:[0,1,0]
  04ec: v_fma_mix_f32 v3, v3, v77, 0 op_sel_hi:[0,1,0]
  04f4: s_waitcnt lgkmcnt(0)
  04f8: v_add_f32_e32 v38, v27, v18
  04fc: v_fma_mix_f32 v13, v50, v4, v13 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0504: v_fma_mix_f32 v26, v54, v4, v31 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  050c: v_fma_mix_f32 v3, v77, v4, v3 op_sel:[1,0,0] op_sel_hi:[1,0,0]
  0514: v_mul_legacy_f32_e32 v4, 0x3eaaaaab, v12             ; 0x3eaaaaab=0.3333333f
  051c: v_sub_f32_e32 v12, v39, v16
  0520: v_fma_mix_f32 v28, v51, v36, v13 op_sel_hi:[1,0,0]
  0528: v_fma_mix_f32 v26, v55, v36, v26 op_sel_hi:[1,0,0]
  0530: v_fma_mix_f32 v3, v78, v36, v3 op_sel_hi:[1,0,0]
  0538: v_mul_legacy_f32_e32 v6, v6, v4
  053c: v_fma_f32 v4, v30, v4, -v7
  0544: v_sub_f32_e32 v34, v26, v28
  0548: v_sub_f32_e32 v13, v3, v28
  054c: v_fma_f32 v5, v5, v43, -v6
  0554: v_mul_legacy_f32_e32 v6, v15, v17
  0558: v_mul_legacy_f32_e32 v10, v34, v11
  055c: v_mul_legacy_f32_e32 v16, v12, v13
  0560: v_add_f32_e32 v30, v5, v24
  0564: v_fma_f32 v6, v12, v11, -v6
  056c: v_fma_f32 v39, v15, v13, -v10
  0574: v_fma_f32 v35, v34, v17, -v16
  057c: v_mul_legacy_f32_e32 v20, v39, v39
  0580: v_fmac_f32_e32 v20, v35, v35
  0584: v_fmac_f32_e32 v20, v6, v6
  0588: v_rsq_f32_e32 v33, v20
  058c: s_waitcnt vmcnt(0)
  0590: v_mul_legacy_f32_e32 v29, v0, v0
  0594: v_add_f32_e32 v31, v0, v0
  0598: v_max_f32_e32 v7, 0x3c23d70a, v29                    ; 0x3c23d70a=0.01f
  05a0: v_mul_legacy_f32_e32 v5, v31, v1
  05a4: v_add_f32_e32 v1, v4, v19
  05a8: v_mul_legacy_f32_e32 v2, v31, v2
  05ac: v_mul_legacy_f32_e32 v4, v30, v30
  05b0: v_fmac_f32_e32 v7, v0, v0
  05b4: v_mul_legacy_f32_e32 v29, v19, v19
  05b8: v_lshlrev_b32_sdwa v31, s6, v51 dst_sel:DWORD dst_unused:UNUSED_PAD src0_sel:DWORD src1_sel:WORD_1
  05c0: v_mul_legacy_f32_e32 v0, 0x3eaaaaab, v22             ; 0x3eaaaaab=0.3333333f
  05c8: v_rcp_f32_e32 v7, v7
  05cc: v_fmac_f32_e32 v29, v18, v18
  05d0: ds_read2st64_b32 v[19:20], v31 offset0:1 offset1:3
  05d8: v_mov_b32_e32 v18, 0x40400000                        ; 0x40400000=3f
  05e0: v_fmac_f32_e32 v29, v24, v24
  05e4: v_add_f32_e32 v24, v3, v28
  05e8: v_mul_legacy_f32_e32 v3, v35, v33
  05ec: v_fma_f32 v14, v7, -v5, v38
  05f4: v_mul_legacy_f32_e32 v5, v6, v6
  05f8: v_fma_f32 v7, v7, -v2, v1
  0600: v_mul_legacy_f32_e32 v2, v39, v33
  0604: v_add_f32_e32 v26, v24, v26
  0608: v_fmac_f32_e32 v4, v14, v14
  060c: v_fmac_f32_e32 v5, v39, v39
  0610: v_mul_legacy_f32_e64 v25, 0x3c23d70a, v29 clamp      ; 0x3c23d70a=0.01f
  061c: v_mul_legacy_f32_e32 v28, v2, v7
  0620: v_fmac_f32_e32 v26, 0x40400000, v37                  ; 0x40400000=3f
  0628: v_fmac_f32_e32 v4, v7, v7
  062c: v_fmac_f32_e32 v5, v35, v35
  0630: v_mac_f32_e32 v18, -2.0, v25
  0634: v_fmac_f32_e32 v28, v3, v14
  0638: v_mul_legacy_f32_e32 v23, 0x3eaaaaab, v26            ; 0x3eaaaaab=0.3333333f
  0640: v_sqrt_f32_e32 v10, v4
  0644: v_sqrt_f32_e64 v21, v5 div:2
  064c: ds_read2st64_b32 v[4:5], v31 offset1:2
  0654: v_mul_legacy_f32_e32 v31, v33, v6
  0658: v_mul_legacy_f32_e64 v7, 0x3ba580de, v10 clamp       ; 0x3ba580de=0.005050763f
  0664: v_fmac_f32_e32 v28, v31, v30
  0668: v_mul_legacy_f32_e32 v35, s22, v21
  066c: v_fma_f32 v27, v7, -2.0, 0x40400000                  ; 0x40400000=3f
  0678: v_mul_legacy_f32_e32 v29, v7, v7
  067c: v_mul_legacy_f32_e32 v22, v35, v28
  0680: v_fma_f32 v8, -v29, v27, 1.0
  0688: v_cmpx_gt_f32_e32 0, v22
  068c: v_mul_legacy_f32_e64 v10, 0x3dcee116, v10 clamp      ; 0x3dcee116=0.1010153f
  0698: v_mul_legacy_f32_e32 v27, v10, v10
  069c: v_madak_f32 v7, -2.0, v10, 0x40400000                ; 0x40400000=3f
  06a4: v_mul_legacy_f32_e32 v22, v27, v22
  06a8: v_mul_legacy_f32_e32 v22, v22, v7
  06ac: s_mov_b32 exec_lo, s0
  06b0: v_mul_legacy_f32_e32 v7, v1, v1
  06b4: s_load_dwordx4 s[0:3], s[4:5], 0x180
  06bc: s_load_dwordx4 s[4:7], s[36:37], 0xe0
  06c4: v_mul_legacy_f32_e32 v27, v11, v11
  06c8: v_mul_legacy_f32_e32 v15, v15, v15
  06cc: v_fmac_f32_e32 v7, v38, v38
  06d0: s_lshl_b32 s23, s8, 1
  06d4: v_mul_legacy_f32_e32 v14, v25, v25
  06d8: v_fmac_f32_e32 v27, v17, v17
  06dc: v_fmac_f32_e32 v15, v12, v12
  06e0: v_sqrt_f32_e32 v26, v7
  06e4: v_mul_legacy_f32_e64 v35, 0x3dcccccd, s22            ; 0x3dcccccd=0.1f
  06f0: s_waitcnt lgkmcnt(0)
  06f4: v_mul_legacy_f32_e64 v12, v14, v20 div:2
  06fc: v_fmac_f32_e32 v27, v13, v13
  0700: v_fmac_f32_e32 v15, v34, v34
  0704: v_rcp_f32_e32 v7, s10
  0708: v_cmp_lt_f32_e32 vcc_lo, 0, v31
  070c: v_mul_legacy_f32_e32 v21, v35, v21
  0710: v_mul_legacy_f32_e64 v13, s11, s10
  0718: v_mul_legacy_f32_e32 v18, v12, v18
  071c: v_mul_legacy_f32_e32 v26, s22, v26
  0720: s_buffer_load_dword s2, s[0:3], 0x1e4
  0728: s_buffer_load_dword s4, s[4:7], null
  0730: v_sqrt_f32_e32 v14, v15
  0734: v_cndmask_b32_e64 v24, -1.0, 1.0, vcc_lo
  073c: v_fma_f32 v26, v26, v7, 0.5
  0744: v_mul_legacy_f32_e32 v5, 0xbfb8aa3b, v5              ; 0xbfb8aa3b=-1.442695f
  074c: v_mul_legacy_f32_e32 v16, s22, v30
  0750: v_sqrt_f32_e32 v15, v27
  0754: v_mul_legacy_f32_e32 v21, v21, v24
  0758: v_floor_f32_e32 v26, v26
  075c: v_mul_legacy_f32_e32 v24, v18, v8
  0760: v_mul_legacy_f32_e32 v18, s22, v38
  0764: v_rcp_f32_e32 v12, v13
  0768: v_mul_legacy_f32_e32 v19, v21, v19
  076c: v_cvt_i32_f32_e32 v26, v26
  0770: s_mov_b32 s3, 0x3dcccccd                             ; 0x3dcccccd=0.1f
  0778: v_max_f32_e32 v25, v15, v14
  077c: v_rcp_f32_e32 v39, s11
  0780: v_max_i32_e32 v11, 1, v26
  0784: s_waitcnt lgkmcnt(0)
  0788: v_cmp_gt_u32_e64 s0, s4, v9
  0790: v_sub_f32_e32 v9, 0, v23
  0794: v_mul_legacy_f32_e32 v21, 0x3dcccccd, v25            ; 0x3dcccccd=0.1f
  079c: v_min_i32_e32 v11, s23, v11
  07a0: s_xor_b32 s4, s0, -1
  07a4: v_cvt_f32_i32_e32 v17, v11
  07a8: v_cmp_lt_i32_e32 vcc_lo, -2, v11
  07ac: v_mul_legacy_f32_e32 v20, s10, v17
  07b0: v_rcp_iflag_f32_e32 v14, v17
  07b4: v_mul_legacy_f32_e32 v17, s22, v1
  07b8: s_mov_b32 s10, -5
  07bc: v_mul_legacy_f32_e32 v20, s11, v20
  07c0: v_rcp_f32_e32 v15, v20
  07c4: v_mul_legacy_f32_e32 v20, v24, v22
  07c8: s_branch 3                                           ; -> L_07d8
  07cc: s_nop 0
L_07d0:
  07d0: s_mov_b32 exec_lo, s6
  07d4: s_add_i32 s10, s5, 1
L_07d8:
  07d8: s_and_saveexec_b32 s5, vcc_lo
  07dc: s_cbranch_execz 0x66                                 ; -> L_0978
  07e0: v_cvt_f32_i32_e32 v22, s10
  07e4: s_mov_b32 s6, exec_lo
  07e8: s_mov_b32 s7, exec_lo
  07ec: s_mov_b32 s11, -1
  07f0: v_mul_legacy_f32_e32 v13, v21, v22
  07f4: v_fma_f32 v43, v13, v2, v0
  07fc: v_fma_f32 v23, v3, -v13, v42
  0804: s_branch 2                                           ; -> L_0810
L_0808:
  0808: s_and_b32 exec_lo, s0, s7
  080c: s_add_i32 s11, s11, 1
L_0810:
  0810: v_cvt_f32_i32_e32 v35, s11
  0814: v_mul_legacy_f32_e32 v24, v18, v35
  0818: v_mul_legacy_f32_e32 v25, v17, v35
  081c: v_fma_f32 v24, v24, v14, v43
  0824: v_fma_f32 v25, v25, v14, v23
  082c: v_subrev_f32_e32 v24, s20, v24
  0830: v_subrev_f32_e32 v25, s21, v25
  0834: v_mul_legacy_f32_e32 v24, v24, v7
  0838: v_mul_legacy_f32_e32 v25, v25, v39
  083c: v_cvt_u32_f32_e32 v24, v24
  0840: v_cvt_u32_f32_e32 v25, v25
  0844: v_cmp_le_u32_e64 s0, s8, v24
  084c: v_cmp_le_u32_e64 s1, s9, v25
  0854: s_or_b32 s0, s0, s1
  0858: s_or_b32 s0, s0, s4
  085c: s_xor_b32 s0, s0, -1
  0860: s_and_saveexec_b32 s0, s0
  0864: s_cbranch_execz 62                                   ; -> L_0960
  0868: image_load v[26:29], v[24:25], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0870: v_mul_legacy_f32_e32 v35, v16, v35
  0874: s_mov_b32 s1, exec_lo
  0878: v_fma_f32 v30, v14, -v35, v9
  0880: s_waitcnt vmcnt(0)
  0884: v_add_f32_e32 v31, v29, v4
  0888: v_add_f32_e32 v31, v31, v26
  088c: v_add_f32_e32 v31, s2, v31
  0890: v_add_f32_e32 v30, v30, v31
  0894: v_cmpx_lt_f32_e32 0, v30
  0898: s_cbranch_execz 49                                   ; -> L_0960
  089c: s_nop 0
  08a0: v_mul_legacy_f32_e32 v32, v5, v30
  08a4: v_max_f32_e32 v31, 0x3c23d70a, v31                   ; 0x3c23d70a=0.01f
  08ac: v_exp_f32_e32 v34, v32
  08b0: v_rcp_f32_e32 v31, v31
  08b4: v_mul_legacy_f32_e32 v33, v20, v34
  08b8: v_mul_legacy_f32_e32 v33, v33, v15
  08bc: v_mul_legacy_f32_e32 v30, v30, v31
  08c0: v_mul_legacy_f32_e32 v31, v19, v34
  08c4: v_med3_f32 v33, v33, 0xbdcccccd, s3                  ; 0xbdcccccd=-0.1f
  08d0: v_mul_legacy_f32_e32 v30, v31, v30
  08d4: v_add_f32_e32 v26, v33, v26
  08d8: v_mul_legacy_f32_e32 v30, v30, v12
  08dc: v_max_f32_e32 v26, 0x3dcccccd, v26                   ; 0x3dcccccd=0.1f
  08e4: v_min_f32_e32 v30, 1.0, v30
  08e8: v_mul_legacy_f32_e32 v33, v26, v26
  08ec: v_add_f32_e32 v34, v26, v26
  08f0: v_max_f32_e32 v33, 0x3c23d70a, v33                   ; 0x3c23d70a=0.01f
  08f8: v_mul_legacy_f32_e32 v27, v34, v27
  08fc: v_mul_legacy_f32_e32 v31, v34, v28
  0900: v_fmac_f32_e32 v33, v26, v26
  0904: v_rcp_f32_e32 v32, v33
  0908: v_mul_legacy_f32_e32 v13, v27, v32
  090c: v_fma_f32 v27, v32, -v27, v38
  0914: v_mul_legacy_f32_e32 v33, v31, v32
  0918: v_fma_f32 v28, v32, -v31, v1
  0920: v_mul_legacy_f32_e32 v32, v26, v8
  0924: v_fmac_f32_e32 v13, v27, v30
  0928: v_fmac_f32_e32 v33, v28, v30
  092c: v_mul_legacy_f32_e32 v28, 0x42480000, v26            ; 0x42480000=50f
  0934: v_mul_legacy_f32_e32 v30, 0xc2480000, v26            ; 0xc2480000=-50f
  093c: v_mul_legacy_f32_e32 v27, v13, v32
  0940: v_mul_legacy_f32_e32 v31, v33, v32
  0944: v_med3_f32 v27, v27, v30, v28
  094c: v_med3_f32 v28, v31, v30, v28
  0954: image_store v[26:29], v[24:25], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  095c: s_nop 0
L_0960:
  0960: s_mov_b32 exec_lo, s0
  0964: s_mov_b32 s0, exec_lo
  0968: v_cmpx_eq_u32_e32 s11, v11
  096c: s_nop 0
  0970: s_andn2_b32 s7, s7, exec_lo
  0974: s_cbranch_scc1 -92                                   ; -> L_0808
L_0978:
  0978: s_mov_b32 exec_lo, s5
  097c: s_add_i32 s5, s10, 1
  0980: s_cmp_eq_u32 s5, 6
  0984: s_cbranch_scc1 0x69                                  ; -> L_0b2c
  0988: s_and_saveexec_b32 s6, vcc_lo
  098c: s_cbranch_execz -112                                 ; -> L_07d0
  0990: v_cvt_f32_i32_e32 v22, s5
  0994: s_mov_b32 s7, exec_lo
  0998: s_mov_b32 s10, exec_lo
  099c: s_mov_b32 s11, -1
  09a0: v_mul_legacy_f32_e32 v13, v21, v22
  09a4: v_fma_f32 v43, v13, v2, v0
  09ac: v_fma_f32 v23, v3, -v13, v42
  09b4: s_branch 2                                           ; -> L_09c0
L_09b8:
  09b8: s_and_b32 exec_lo, s0, s10
  09bc: s_add_i32 s11, s11, 1
L_09c0:
  09c0: v_cvt_f32_i32_e32 v35, s11
  09c4: v_mul_legacy_f32_e32 v24, v18, v35
  09c8: v_mul_legacy_f32_e32 v25, v17, v35
  09cc: v_fma_f32 v24, v24, v14, v43
  09d4: v_fma_f32 v25, v25, v14, v23
  09dc: v_subrev_f32_e32 v24, s20, v24
  09e0: v_subrev_f32_e32 v25, s21, v25
  09e4: v_mul_legacy_f32_e32 v24, v24, v7
  09e8: v_mul_legacy_f32_e32 v25, v25, v39
  09ec: v_cvt_u32_f32_e32 v24, v24
  09f0: v_cvt_u32_f32_e32 v25, v25
  09f4: v_cmp_le_u32_e64 s0, s8, v24
  09fc: v_cmp_le_u32_e64 s1, s9, v25
  0a04: s_or_b32 s0, s0, s1
  0a08: s_or_b32 s0, s0, s4
  0a0c: s_xor_b32 s0, s0, -1
  0a10: s_and_saveexec_b32 s0, s0
  0a14: s_cbranch_execz 62                                   ; -> L_0b10
  0a18: image_load v[26:29], v[24:25], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0a20: v_mul_legacy_f32_e32 v35, v16, v35
  0a24: s_mov_b32 s1, exec_lo
  0a28: v_fma_f32 v30, v14, -v35, v9
  0a30: s_waitcnt vmcnt(0)
  0a34: v_add_f32_e32 v31, v29, v4
  0a38: v_add_f32_e32 v31, v31, v26
  0a3c: v_add_f32_e32 v31, s2, v31
  0a40: v_add_f32_e32 v30, v30, v31
  0a44: v_cmpx_lt_f32_e32 0, v30
  0a48: s_cbranch_execz 49                                   ; -> L_0b10
  0a4c: s_nop 0
  0a50: v_mul_legacy_f32_e32 v32, v5, v30
  0a54: v_max_f32_e32 v31, 0x3c23d70a, v31                   ; 0x3c23d70a=0.01f
  0a5c: v_exp_f32_e32 v34, v32
  0a60: v_rcp_f32_e32 v31, v31
  0a64: v_mul_legacy_f32_e32 v33, v20, v34
  0a68: v_mul_legacy_f32_e32 v33, v33, v15
  0a6c: v_mul_legacy_f32_e32 v30, v30, v31
  0a70: v_mul_legacy_f32_e32 v31, v19, v34
  0a74: v_med3_f32 v33, v33, 0xbdcccccd, s3                  ; 0xbdcccccd=-0.1f
  0a80: v_mul_legacy_f32_e32 v30, v31, v30
  0a84: v_add_f32_e32 v26, v33, v26
  0a88: v_mul_legacy_f32_e32 v30, v30, v12
  0a8c: v_max_f32_e32 v26, 0x3dcccccd, v26                   ; 0x3dcccccd=0.1f
  0a94: v_min_f32_e32 v30, 1.0, v30
  0a98: v_mul_legacy_f32_e32 v33, v26, v26
  0a9c: v_add_f32_e32 v34, v26, v26
  0aa0: v_max_f32_e32 v33, 0x3c23d70a, v33                   ; 0x3c23d70a=0.01f
  0aa8: v_mul_legacy_f32_e32 v27, v34, v27
  0aac: v_mul_legacy_f32_e32 v31, v34, v28
  0ab0: v_fmac_f32_e32 v33, v26, v26
  0ab4: v_rcp_f32_e32 v32, v33
  0ab8: v_mul_legacy_f32_e32 v37, v27, v32
  0abc: v_fma_f32 v27, v32, -v27, v38
  0ac4: v_mul_legacy_f32_e32 v33, v31, v32
  0ac8: v_fma_f32 v28, v32, -v31, v1
  0ad0: v_mul_legacy_f32_e32 v32, v26, v8
  0ad4: v_fmac_f32_e32 v37, v27, v30
  0ad8: v_fmac_f32_e32 v33, v28, v30
  0adc: v_mul_legacy_f32_e32 v28, 0x42480000, v26            ; 0x42480000=50f
  0ae4: v_mul_legacy_f32_e32 v30, 0xc2480000, v26            ; 0xc2480000=-50f
  0aec: v_mul_legacy_f32_e32 v27, v37, v32
  0af0: v_mul_legacy_f32_e32 v31, v33, v32
  0af4: v_med3_f32 v27, v27, v30, v28
  0afc: v_med3_f32 v28, v31, v30, v28
  0b04: image_store v[26:29], v[24:25], s[12:19] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0b0c: s_nop 0
L_0b10:
  0b10: s_mov_b32 exec_lo, s0
  0b14: s_mov_b32 s0, exec_lo
  0b18: v_cmpx_eq_u32_e32 s11, v11
  0b1c: s_nop 0
  0b20: s_andn2_b32 s10, s10, exec_lo
  0b24: s_cbranch_scc0 -214                                  ; -> L_07d0
  0b28: s_branch -93                                         ; -> L_09b8
L_0b2c:
  0b2c: s_endpgm
