; ============================================================================
; SHADER: TAA2:CS_TAA2_Resolve_dcad0c81_Wrapped
; STAGE:  CS | WAVE: 32 | CODE: 0x168..0x1de8 (7296B, header) | INSNS: 1252 | BAD: 0 | CONST_POOL: 72B
; ----------------------------------------------------------------------------
; USED RESOURCES (28 entries):
;   sampler root=immediate_sampler slot= 1 sgpr=s0  tbl_off=0x000 (  0) reg=  0 stride=0 dw=4
;   sampler root=immediate_sampler slot= 6 sgpr=s0  tbl_off=0x000 (  0) reg=  3 stride=0 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x020 ( 32) reg= 90 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x038 ( 56) reg= 91 stride=16 dw=4
;   srv  root=table        slot= 0 sgpr=s4  tbl_off=0x058 ( 88) reg=118 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x000 (  0) reg= 16 stride=288 dw=4
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x008 (  8) reg=145 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x010 ( 16) reg=141 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x018 ( 24) reg=135 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x020 ( 32) reg=130 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x028 ( 40) reg=136 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x030 ( 48) reg=142 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x038 ( 56) reg=129 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x040 ( 64) reg=144 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x048 ( 72) reg=146 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x050 ( 80) reg=133 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x058 ( 88) reg=128 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x060 ( 96) reg=139 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x068 (104) reg=137 stride=4 dw=8
;   srv  root=table        slot= 1 sgpr=s5  tbl_off=0x070 (112) reg=131 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x078 (120) reg= 17 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x080 (128) reg= 19 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x088 (136) reg= 10 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x090 (144) reg= 13 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x098 (152) reg= 11 stride=4 dw=8
;   uav  root=table        slot= 1 sgpr=s5  tbl_off=0x0a0 (160) reg= 12 stride=4 dw=8
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x0a8 (168) reg=  0 stride=0 dw=4
;   cbv  root=table        slot= 1 sgpr=s5  tbl_off=0x0b0 (176) reg= 18 stride=0 dw=4
; ROOT LAYOUT (non-table + first slots):
;   slot= 0 type=immediate_sampler sgpr=s0..s0 base_reg=6 tbl_off=0x000
;   slot= 5 type=immediate_sampler sgpr=s0..s0 base_reg=2 tbl_off=0x000
;   slot= 2 type=immediate_sampler sgpr=s0..s0 base_reg=8 tbl_off=0x000
;   slot=13 type=immediate_sampler sgpr=s0..s0 base_reg=7 tbl_off=0x000
;   slot= 1 type=immediate_sampler sgpr=s0..s0 base_reg=0 tbl_off=0x000
;   slot= 3 type=immediate_sampler sgpr=s0..s0 base_reg=11 tbl_off=0x000
;   slot= 4 type=immediate_sampler sgpr=s0..s0 base_reg=5 tbl_off=0x000
;   slot= 6 type=immediate_sampler sgpr=s0..s0 base_reg=3 tbl_off=0x000
;   slot= 7 type=immediate_sampler sgpr=s0..s0 base_reg=12 tbl_off=0x000
;   slot= 8 type=immediate_sampler sgpr=s0..s0 base_reg=13 tbl_off=0x000
;   slot= 9 type=immediate_sampler sgpr=s0..s0 base_reg=9 tbl_off=0x000
;   slot=10 type=immediate_sampler sgpr=s0..s0 base_reg=10 tbl_off=0x000
;   slot=11 type=immediate_sampler sgpr=s0..s0 base_reg=4 tbl_off=0x000
;   slot=12 type=immediate_sampler sgpr=s0..s0 base_reg=1 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=67 tbl_off=0x000
;   slot= 0 type=table          sgpr=s4..s4 base_reg=147 tbl_off=0x008
;   slot= 0 type=table          sgpr=s4..s4 base_reg=148 tbl_off=0x010
;   slot= 0 type=table          sgpr=s4..s4 base_reg=149 tbl_off=0x018
;   slot= 0 type=table          sgpr=s4..s4 base_reg=90 tbl_off=0x020
;   slot= 0 type=table          sgpr=s4..s4 base_reg=12 tbl_off=0x028
;   slot= 0 type=table          sgpr=s4..s4 base_reg=13 tbl_off=0x030
;   slot= 0 type=table          sgpr=s4..s4 base_reg=91 tbl_off=0x038
;   slot= 1 type=table          sgpr=s5..s5 base_reg=135 tbl_off=0x018
;   slot= 1 type=table          sgpr=s5..s5 base_reg=141 tbl_off=0x010
;   slot= 1 type=table          sgpr=s5..s5 base_reg=145 tbl_off=0x008
;   slot= 1 type=table          sgpr=s5..s5 base_reg=16 tbl_off=0x000
;   slot= 1 type=table          sgpr=s5..s5 base_reg=136 tbl_off=0x028
;   slot= 1 type=table          sgpr=s5..s5 base_reg=142 tbl_off=0x030
;   slot= 1 type=table          sgpr=s5..s5 base_reg=130 tbl_off=0x020
;   slot= 1 type=table          sgpr=s5..s5 base_reg=129 tbl_off=0x038
; ============================================================================
  0000: s_inst_prefetch 3
  0004: s_mov_b32 s88, s5
  0008: s_mov_b32 s89, 0
  000c: v_mov_b32_e32 v2, 0
  0010: s_load_dwordx8 s[8:15], s[88:89], 0x120
  0018: s_load_dwordx4 s[56:59], s[88:89], 0x2c0
  0020: s_mov_b32 s5, 0
  0024: v_lshl_add_u32 v5, v1, 3, v0
  002c: v_lshl_add_u32 v3, s7, 3, v1
  0034: s_mov_b32 s3, exec_lo
  0038: s_waitcnt lgkmcnt(0)
  003c: image_load v22, v2, s[8:15] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm a16
  0044: s_buffer_load_dwordx4 s[68:71], s[56:59], 0xb0
  004c: s_load_dwordx4 s[72:75], s[88:89], null
  0054: s_load_dwordx4 s[60:63], s[4:5], 0x80
  005c: s_load_dwordx4 s[76:79], s[4:5], 0xe0
  0064: v_nop
  0068: s_load_dwordx8 s[8:15], s[88:89], 0x1c0
  0070: s_load_dwordx8 s[16:23], s[88:89], 0x140
  0078: s_load_dwordx8 s[32:39], s[88:89], 32
  0080: s_load_dwordx8 s[24:31], s[88:89], 0x200
  0088: v_lshl_add_u32 v2, s6, 3, v0
  0090: s_waitcnt vmcnt(0), lgkmcnt(0)
  0094: v_fma_f32 v4, s69, v22, s70
  009c: v_cmpx_gt_i32_e32 0x64, v5
  00a4: s_cbranch_execz 0xf6                                 ; -> L_0480
  00a8: s_load_dwordx8 s[40:47], s[88:89], 0xe0
  00b0: s_lshl_b32 s64, s7, 3
  00b4: s_lshl_b32 s6, s6, 3
  00b8: s_add_i32 s64, s64, -1
  00bc: s_add_i32 s6, s6, -1
  00c0: s_mov_b32 s7, exec_lo
  00c4: s_mov_b32 s94, exec_lo
  00c8: s_mov_b32 s66, 0x3e0d3dcb                            ; 0x3e0d3dcb=0.137931f
  00d0: s_mov_b32 s67, 0x42e80000                            ; 0x42e80000=116f
  00d8: s_mov_b32 s69, 0x3caaae5f                            ; 0x3caaae5f=0.0208351f
  00e0: s_mov_b32 s70, 0x42652ee0                            ; 0x42652ee0=57.29578f
  00e8: s_mov_b32 s71, 0x3ded9168                            ; 0x3ded9168=0.116f
  00f0: s_mov_b32 s80, 0xc039999a                            ; 0xc039999a=-2.9f
  00f8: s_branch 3                                           ; -> L_0108
  00fc: s_nop 0
L_0100:
  0100: s_and_b32 exec_lo, s0, s94
  0104: s_nop 0
L_0108:
  0108: v_mul_hi_i32 v6, 0x66666667, v5                      ; 0x66666667=f16(1639,1638)
  0114: s_load_dwordx8 s[48:55], s[88:89], 0x80
  011c: v_lshrrev_b32_e32 v7, 31, v6
  0120: v_ashrrev_i32_e32 v6, 2, v6
  0124: v_add_nc_u32_e32 v10, v6, v7
  0128: v_lshlrev_b32_e32 v7, 1, v10
  012c: v_add_nc_u32_e32 v13, s64, v10
  0130: v_lshl_add_u32 v6, v10, 3, v7
  0138: v_sub_nc_u32_e32 v11, v5, v6
  013c: v_add_nc_u32_e32 v5, 64, v5
  0140: v_add_nc_u32_e32 v12, s6, v11
  0144: s_waitcnt lgkmcnt(0)
  0148: image_load v[6:9], v[12:13], s[40:47] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  0150: image_load v12, v[12:13], s[48:55] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  0158: v_nop
  015c: s_buffer_load_dword s48, s[60:63], null
  0164: s_waitcnt vmcnt(1), lgkmcnt(0)
  0168: v_mul_legacy_f32_e32 v6, s48, v6
  016c: v_mul_legacy_f32_e32 v7, s48, v7
  0170: v_mul_legacy_f32_e32 v8, s48, v8
  0174: v_mul_legacy_f32_e32 v9, s48, v9
  0178: v_max_f32_e32 v6, 0, v6
  017c: v_max_f32_e32 v7, 0, v7
  0180: v_max_f32_e32 v31, 0, v8
  0184: v_max_f32_e32 v8, 0, v9
  0188: v_mul_legacy_f32_e32 v13, v6, v4
  018c: v_mul_legacy_f32_e32 v14, v7, v4
  0190: v_mul_legacy_f32_e32 v17, v31, v4
  0194: v_mul_legacy_f32_e32 v26, 0x3e800000, v6             ; 0x3e800000=0.25f
  019c: v_mul_legacy_f32_e32 v15, 0x3ed32d7c, v13            ; 0x3ed32d7c=0.4124564f
  01a4: v_mul_legacy_f32_e32 v16, 0x3e59c6ed, v13            ; 0x3e59c6ed=0.2126729f
  01ac: v_mul_legacy_f32_e32 v27, 0x3c9e6221, v13            ; 0x3c9e6221=0.0193339f
  01b4: v_fma_f32 v26, v7, 0.5, -v26
  01bc: v_fmac_f32_e32 v15, 0x3eb71437, v14                  ; 0x3eb71437=0.3575761f
  01c4: v_fmac_f32_e32 v16, 0x3f371437, v14                  ; 0x3f371437=0.7151522f
  01cc: v_fmac_f32_e32 v27, 0x3df41aef, v14                  ; 0x3df41aef=0.119192f
  01d4: v_fmac_f32_e32 v26, 0xbe800000, v31                  ; 0xbe800000=-0.25f
  01dc: v_fmac_f32_e32 v15, 0x3e38c49c, v17                  ; 0x3e38c49c=0.1804375f
  01e4: v_fmac_f32_e32 v16, 0x3d93d07d, v17                  ; 0x3d93d07d=0.072175f
  01ec: v_fmac_f32_e32 v27, 0x3f734721, v17                  ; 0x3f734721=0.9503041f
  01f4: v_mul_legacy_f32_e32 v14, 0x3f86ae1d, v15            ; 0x3f86ae1d=1.052189f
  01fc: v_log_f32_e64 v17, |v16|
  0204: v_mul_legacy_f32_e32 v19, 0x3f6b1f0a, v27            ; 0x3f6b1f0a=0.9184424f
  020c: v_fma_f32 v21, 0x40f92f1b, v16, s66                  ; 0x40f92f1b=7.787f
  0218: v_cmp_lt_f32_e32 vcc_lo, 0x3c1118c2, v16             ; 0x3c1118c2=0.008856f
  0220: v_fma_f32 v15, 0x41031822, v15, s66                  ; 0x41031822=8.193392f
  022c: v_log_f32_e64 v18, |v14|
  0234: v_fma_f32 v13, 0x40e4dc74, v27, s66                  ; 0x40e4dc74=7.151911f
  0240: v_mul_legacy_f32_e32 v17, 0x3eaaaaab, v17            ; 0x3eaaaaab=0.3333333f
  0248: v_log_f32_e64 v20, |v19|
  0250: v_mul_legacy_f32_e32 v18, 0x3eaaaaab, v18            ; 0x3eaaaaab=0.3333333f
  0258: v_exp_f32_e32 v23, v17
  025c: v_exp_f32_e32 v18, v18
  0260: v_mul_legacy_f32_e32 v20, 0x3eaaaaab, v20            ; 0x3eaaaaab=0.3333333f
  0268: v_cndmask_b32_e32 v16, v21, v23, vcc_lo
  026c: v_cmp_lt_f32_e32 vcc_lo, 0x3c1118c2, v14             ; 0x3c1118c2=0.008856f
  0274: v_exp_f32_e32 v20, v20
  0278: v_cndmask_b32_e32 v14, v15, v18, vcc_lo
  027c: v_cmp_lt_f32_e32 vcc_lo, 0x3c1118c2, v19             ; 0x3c1118c2=0.008856f
  0284: v_sub_f32_e32 v14, v14, v16
  0288: v_cndmask_b32_e32 v13, v13, v20, vcc_lo
  028c: v_mul_legacy_f32_e32 v14, 0x43fa0000, v14            ; 0x43fa0000=500f
  0294: v_sub_f32_e32 v13, v16, v13
  0298: v_rcp_f32_e32 v15, v14
  029c: v_mul_legacy_f32_e32 v13, 0x43480000, v13            ; 0x43480000=200f
  02a4: v_cmp_gt_f32_e64 s0, 0, v14
  02ac: v_cmp_gt_f32_e64 s1, 0, v13
  02b4: v_mul_legacy_f32_e32 v15, v13, v15
  02b8: v_rcp_f32_e64 v17, |v15|
  02c0: v_and_b32_e32 v18, 0x7fffffff, v15
  02c8: v_cmp_nle_f32_e64 vcc_lo, |v15|, 1.0
  02d0: v_cndmask_b32_e32 v17, v18, v17, vcc_lo
  02d4: v_mul_f32_e32 v18, v17, v17
  02d8: v_fma_f32 v19, v18, s69, 0xbdae5a36                  ; 0xbdae5a36=-0.085133f
  02e4: v_fma_f32 v19, v19, v18, 0x3e3876e2                  ; 0x3e3876e2=0.180141f
  02f0: v_fma_f32 v19, v19, v18, 0xbea91d04                  ; 0xbea91d04=-0.3302995f
  02fc: v_fma_f32 v18, v19, v18, 0x3f7ff738                  ; 0x3f7ff738=0.999866f
  0308: v_mul_f32_e32 v19, v17, v18
  030c: v_fma_f32 v17, -v17, v18, 0x3fc90fdb                 ; 0x3fc90fdb=1.570796f
  0318: v_cndmask_b32_e32 v17, v19, v17, vcc_lo
  031c: v_cmp_nle_f32_e32 vcc_lo, 0, v15
  0320: v_add_f32_e32 v19, v31, v6
  0324: v_sub_f32_e64 v6, v6, v31 div:2
  032c: v_cndmask_b32_e64 v15, v17, -v17, vcc_lo
  0334: v_cmp_le_f32_e32 vcc_lo, 0, v13
  0338: v_add_f32_e32 v17, 0x40490fdb, v15                   ; 0x40490fdb=3.141593f
  0340: s_and_b32 s2, s0, vcc_lo
  0344: v_add_f32_e32 v18, 0xc0490fdb, v15                   ; 0xc0490fdb=-3.141593f
  034c: s_and_b32 s0, s0, s1
  0350: v_cndmask_b32_e64 v15, v15, v17, s2
  0358: v_cmp_eq_f32_e64 s2, 0, v14
  0360: v_mul_legacy_f32_e32 v14, v14, v14
  0364: v_cndmask_b32_e64 v15, v15, v18, s0
  036c: s_and_b32 s0, s2, s1
  0370: v_fmac_f32_e32 v14, v13, v13
  0374: v_cndmask_b32_e64 v15, v15, 0xbfc90fdb, s0           ; 0xbfc90fdb=-1.570796f
  0380: s_and_b32 s0, s2, vcc_lo
  0384: v_sqrt_f32_e32 v14, v14
  0388: v_cndmask_b32_e64 v15, v15, 0x3fc90fdb, s0           ; 0x3fc90fdb=1.570796f
  0394: s_mov_b32 s0, exec_lo
  0398: v_mul_legacy_f32_e32 v17, 0x42652ee0, v15            ; 0x42652ee0=57.29578f
  03a0: v_fma_f32 v18, v15, s70, 0x43b40000                  ; 0x43b40000=360f
  03ac: v_cmp_le_f32_e32 vcc_lo, 0, v15
  03b0: v_cndmask_b32_e32 v15, v18, v17, vcc_lo
  03b4: v_lshlrev_b32_e32 v17, 1, v11
  03b8: v_add_f32_e32 v15, 0xc2b40000, v15                   ; 0xc2b40000=-90f
  03c0: v_lshl_add_u32 v11, v11, 3, v17
  03c8: v_mul_legacy_f32_e32 v18, 0x3ab60b60, v15            ; 0x3ab60b60=0.001388889f
  03d0: v_add_nc_u32_e32 v10, v10, v11
  03d4: v_fma_f32 v11, v16, s80, 0x4039999a                  ; 0x4039999a=2.9f
  03e0: v_fma_f32 v16, v16, s67, 0xc1800000                  ; 0xc1800000=-16f
  03ec: v_trunc_f32_e32 v17, v18
  03f0: v_mul_legacy_f32_e32 v18, 0.5, v7
  03f4: v_max_f32_e32 v11, 0, v11
  03f8: v_fma_f32 v13, 0x3ab60b60, v15, -v17                 ; 0x3ab60b60=0.001388889f
  0404: v_fmac_f32_e32 v18, 0x3e800000, v19                  ; 0x3e800000=0.25f
  040c: v_mul_legacy_f32_e32 v11, v11, v14
  0410: v_lshlrev_b32_e32 v19, 2, v10
  0414: v_lshlrev_b32_e32 v10, 4, v10
  0418: v_sin_f32_e32 v13, v13
  041c: v_fma_f32 v17, v18, v4, 1.0
  0424: v_rcp_f32_e32 v15, v17
  0428: v_fma_f32 v13, |v13|, s71, 0x3dae147b                ; 0x3dae147b=0.085f
  0434: v_fmac_f32_e32 v16, v11, v13
  0438: v_mul_legacy_f32_e32 v9, v15, v18
  043c: v_mul_legacy_f32_e32 v7, v15, v26
  0440: v_mul_legacy_f32_e32 v11, v6, v15
  0444: v_mul_legacy_f32_e32 v14, 0x3c23d70a, v16            ; 0x3c23d70a=0.01f
  044c: ds_write2_b32 v10, v7, v8 offset0:102 offset1:103
  0454: ds_write2_b32 v10, v9, v11 offset0:100 offset1:101
  045c: ds_write_b32 v19, v14 offset:2000
  0464: s_waitcnt vmcnt(0)
  0468: ds_write_b32 v19, v12
  0470: v_cmpx_lt_i32_e32 99, v5
  0478: s_andn2_b32 s94, s94, exec_lo
  047c: s_cbranch_scc1 -224                                  ; -> L_0100
L_0480:
  0480: s_mov_b32 exec_lo, s3
  0484: v_lshlrev_b32_e32 v7, 3, v0
  0488: s_buffer_load_dwordx8 s[40:47], s[56:59], 32
  0490: v_mov_b32_e32 v6, 0
  0494: s_buffer_load_dwordx4 s[64:67], s[56:59], null
  049c: s_load_dwordx8 s[48:55], s[88:89], 0xa0
  04a4: v_add_lshl_u32 v5, v1, v7, 2
  04ac: s_movk_i32 s84, 0x92
  04b0: s_mov_b32 s85, 0xc00000
  04b8: s_mov_b32 s86, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  04c0: s_mov_b32 s87, 0
  04c4: ds_write_b32 v5, v6 offset:2400
  04cc: v_cvt_f32_u32_e32 v5, v2
  04d0: s_waitcnt lgkmcnt(0)
  04d4: s_barrier
  04d8: s_buffer_load_dwordx2 s[2:3], s[56:59], 0xa0
  04e0: s_buffer_load_dword s94, s[56:59], 0x6c
  04e8: v_add_f32_e32 v64, 0.5, v5
  04ec: v_cvt_f32_u32_e32 v5, v3
  04f0: s_load_dwordx4 s[80:83], s[88:89], 0x2a0
  04f8: v_rcp_f32_e32 v73, s40
  04fc: v_add_f32_e32 v65, 0.5, v5
  0500: v_mul_legacy_f32_e32 v5, s42, v64
  0504: v_mul_legacy_f32_e32 v6, s43, v65
  0508: v_mul_legacy_f32_e32 v66, s64, v5
  050c: v_rcp_f32_e32 v77, s41
  0510: v_mul_legacy_f32_e32 v67, s65, v6
  0514: v_floor_f32_e32 v7, v66
  0518: v_floor_f32_e32 v8, v67
  051c: v_cvt_i32_f32_e32 v10, v7
  0520: v_add_f32_e64 v7, s64, -1.0
  0528: v_cvt_i32_f32_e32 v16, v8
  052c: v_add_f32_e64 v8, s65, -1.0
  0534: v_cvt_i32_f32_e32 v12, v7
  0538: v_lshlrev_b32_e32 v7, 1, v0
  053c: v_add_nc_u32_e32 v9, -1, v10
  0540: v_add_nc_u32_e32 v11, -1, v16
  0544: v_cvt_i32_f32_e32 v14, v8
  0548: v_add_nc_u32_e32 v8, 2, v1
  054c: v_lshl_add_u32 v7, v0, 3, v7
  0554: v_med3_i32 v29, v9, 0, v12
  055c: v_add_nc_u32_e32 v9, 1, v1
  0560: v_med3_i32 v68, v11, 0, v14
  0568: v_add_nc_u32_e32 v11, 1, v16
  056c: v_add_nc_u32_e32 v0, v1, v7
  0570: v_med3_i32 v69, v16, 0, v14
  0578: v_add_nc_u32_e32 v19, 10, v7
  057c: v_med3_i32 v71, v10, 0, v12
  0584: v_med3_i32 v70, v11, 0, v14
  058c: v_add_nc_u32_e32 v11, 1, v10
  0590: v_add_lshl_u32 v17, v8, v19, 4
  0598: v_add_lshl_u32 v18, v9, v19, 4
  05a0: v_med3_i32 v72, v11, 0, v12
  05a8: v_lshlrev_b32_e32 v11, 4, v0
  05ac: v_lshlrev_b32_e32 v0, 2, v0
  05b0: ds_read2_b32 v[48:49], v17 offset0:102 offset1:103
  05b8: ds_read2_b32 v[50:51], v17 offset0:100 offset1:101
  05c0: ds_read2_b32 v[44:45], v18 offset0:102 offset1:103
  05c8: ds_read2_b32 v[25:26], v11 offset0:102 offset1:103
  05d0: ds_read2_b32 v[30:31], v11 offset0:100 offset1:101
  05d8: v_add_nc_u32_e32 v11, 0x7d0, v0
  05e0: ds_read_b32 v13, v0 offset:8
  05e8: ds_read2_b32 v[20:21], v0 offset1:1
  05f0: ds_read2_b32 v[46:47], v18 offset0:100 offset1:101
  05f8: ds_read2_b32 v[14:15], v11 offset1:1
  0600: ds_read_b32 v0, v0 offset:2008
  0608: v_add_lshl_u32 v11, v9, v7, 4
  0610: ds_read2_b32 v[32:33], v11 offset0:102 offset1:103
  0618: ds_read2_b32 v[34:35], v11 offset0:100 offset1:101
  0620: v_add_lshl_u32 v11, v8, v7, 4
  0628: v_add_nc_u32_e32 v7, 20, v7
  062c: s_waitcnt lgkmcnt(0)
  0630: v_max_f32_e32 v76, 0xff7fffff, v25
  0638: ds_read2_b32 v[36:37], v11 offset0:102 offset1:103
  0640: ds_read2_b32 v[38:39], v11 offset0:100 offset1:101
  0648: v_add_nc_u32_e32 v11, v1, v19
  064c: v_add_nc_u32_e32 v1, v1, v7
  0650: v_cmp_lt_f32_e32 vcc_lo, 0xff7fffff, v20
  0658: v_max_f32_e32 v20, 0xff7fffff, v20
  0660: v_mul_legacy_f32_e32 v26, s94, v26
  0664: v_lshlrev_b32_e32 v12, 4, v11
  0668: v_lshlrev_b32_e32 v17, 4, v1
  066c: v_lshlrev_b32_e32 v1, 2, v1
  0670: v_lshlrev_b32_e32 v11, 2, v11
  0674: v_cmp_gt_f32_e64 s0, v21, v20
  067c: v_max_f32_e32 v20, v21, v20
  0680: ds_read2_b32 v[52:53], v17 offset0:102 offset1:103
  0688: ds_read2_b32 v[54:55], v17 offset0:100 offset1:101
  0690: v_add_nc_u32_e32 v17, 0x7d0, v1
  0698: ds_read_b32 v74, v11 offset:8
  06a0: ds_read2_b32 v[23:24], v11 offset1:1
  06a8: ds_read_b32 v75, v1 offset:8
  06b0: ds_read2_b32 v[27:28], v1 offset1:1
  06b8: ds_read2_b32 v[18:19], v17 offset1:1
  06c0: ds_read_b32 v17, v1 offset:2008
  06c8: v_add_lshl_u32 v1, v9, v7, 4
  06d0: v_cmp_gt_f32_e64 s1, v13, v20
  06d8: v_max_f32_e32 v20, v13, v20
  06dc: ds_read2_b32 v[40:41], v12 offset0:102 offset1:103
  06e4: ds_read2_b32 v[42:43], v12 offset0:100 offset1:101
  06ec: ds_read2_b32 v[56:57], v1 offset0:102 offset1:103
  06f4: ds_read2_b32 v[58:59], v1 offset0:100 offset1:101
  06fc: v_add_lshl_u32 v1, v8, v7, 4
  0704: image_sample_lz v[7:9], v[5:6], s[48:55], s[84:87] dmask:0xd dim:SQ_RSRC_IMG_2D
  070c: v_nop
  0710: s_buffer_load_dwordx4 s[48:51], s[56:59], 80
  0718: v_add_nc_u32_e32 v12, 0x7d0, v11
  0720: ds_read2_b32 v[60:61], v1 offset0:102 offset1:103
  0728: ds_read2_b32 v[62:63], v1 offset0:100 offset1:101
  0730: v_cndmask_b32_e32 v1, 0, v68, vcc_lo
  0734: ds_read2_b32 v[12:13], v12 offset1:1
  073c: ds_read_b32 v11, v11 offset:2008
  0744: v_cndmask_b32_e64 v1, v1, v69, s0
  074c: s_or_b32 s0, s1, s0
  0750: s_or_b32 vcc_lo, s0, vcc_lo
  0754: v_cndmask_b32_e32 v21, 0, v29, vcc_lo
  0758: s_waitcnt lgkmcnt(0)
  075c: v_cmp_gt_f32_e32 vcc_lo, v23, v20
  0760: v_max_f32_e32 v23, v23, v20
  0764: v_cndmask_b32_e64 v1, v1, v70, s1
  076c: v_max_f32_e32 v20, v24, v23
  0770: v_cndmask_b32_e32 v1, v1, v68, vcc_lo
  0774: v_cmp_gt_f32_e64 s0, v24, v23
  077c: v_cmp_gt_f32_e64 s1, v74, v20
  0784: v_max_f32_e32 v20, v74, v20
  0788: v_cndmask_b32_e64 v1, v1, v69, s0
  0790: s_or_b32 s0, s1, s0
  0794: v_max_f32_e32 v23, v27, v20
  0798: s_or_b32 vcc_lo, s0, vcc_lo
  079c: v_cndmask_b32_e64 v1, v1, v70, s1
  07a4: v_cndmask_b32_e32 v21, v21, v71, vcc_lo
  07a8: v_cmp_gt_f32_e32 vcc_lo, v27, v20
  07ac: v_max_f32_e32 v20, v28, v23
  07b0: v_cmp_gt_f32_e64 s0, v28, v23
  07b8: v_cndmask_b32_e32 v1, v1, v68, vcc_lo
  07bc: v_cmp_gt_f32_e64 s1, v75, v20
  07c4: v_max_f32_e32 v27, v75, v20
  07c8: v_max_f32_e32 v75, 0xff7fffff, v31
  07d0: v_cndmask_b32_e64 v1, v1, v69, s0
  07d8: s_or_b32 s0, s1, s0
  07dc: s_or_b32 vcc_lo, s0, vcc_lo
  07e0: v_cndmask_b32_e32 v23, v21, v72, vcc_lo
  07e4: v_cndmask_b32_e64 v1, v1, v70, s1
  07ec: image_load v[20:21], [v23,v1], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  07f8: s_waitcnt vmcnt(0)
  07fc: v_cmp_lt_f32_e64 s0, 0x3c23d70a, |v20|               ; 0x3c23d70a=0.01f
  0808: v_cmp_lt_f32_e64 s1, 0x3c23d70a, |v21|               ; 0x3c23d70a=0.01f
  0814: s_or_b32 s0, s0, s1
  0818: v_cndmask_b32_e64 v28, 0, 1.0, s0
  0820: v_mul_legacy_f32_e32 v68, v28, v20
  0824: v_mul_legacy_f32_e32 v69, v28, v21
  0828: image_load v[20:21], [v10,v16], s[16:23] dmask:0x3 dim:SQ_RSRC_IMG_2D unorm
  0834: v_nop
  0838: s_buffer_load_dwordx8 s[16:23], s[56:59], 0x70
  0840: s_waitcnt lgkmcnt(0)
  0844: v_add_f32_e64 v74, s16, s94
  084c: v_fmac_f32_e32 v26, s16, v33
  0850: v_max3_f32 v33, v75, v35, v39
  0858: v_fmac_f32_e32 v26, s17, v37
  085c: v_max3_f32 v33, v33, v43, v47
  0864: v_fmac_f32_e32 v26, s18, v41
  0868: v_max3_f32 v33, v33, v51, v55
  0870: v_fmac_f32_e32 v26, s19, v45
  0874: v_max3_f32 v33, v33, v59, v63
  087c: v_fmac_f32_e32 v26, s20, v49
  0880: v_fmac_f32_e32 v26, s21, v53
  0884: v_fmac_f32_e32 v26, s22, v57
  0888: v_fmac_f32_e32 v26, s23, v61
  088c: s_waitcnt vmcnt(0)
  0890: v_cmp_lt_f32_e64 s0, 0x3c23d70a, |v20|               ; 0x3c23d70a=0.01f
  089c: v_cmp_lt_f32_e64 s1, 0x3c23d70a, |v21|               ; 0x3c23d70a=0.01f
  08a8: s_or_b32 s0, s0, s1
  08ac: v_cndmask_b32_e64 v29, 0, 1.0, s0
  08b4: v_cmp_lt_f32_e64 s0, 0, v9
  08bc: v_mul_legacy_f32_e32 v28, v29, v20
  08c0: v_mul_legacy_f32_e32 v29, v29, v21
  08c4: v_mul_legacy_f32_e32 v21, s67, v69
  08c8: v_mul_legacy_f32_e32 v20, s66, v68
  08cc: v_mul_legacy_f32_e32 v21, v21, v21
  08d0: v_fmac_f32_e32 v21, v20, v20
  08d4: v_sqrt_f32_e32 v20, v21
  08d8: v_add_f32_e32 v21, v35, v31
  08dc: v_add_f32_e32 v21, v21, v39
  08e0: v_cmp_gt_f32_e64 s1, v20, |s2|
  08e8: v_add_f32_e32 v20, v34, v30
  08ec: v_add_f32_e32 v21, v21, v43
  08f0: s_or_b32 vcc_lo, s0, s1
  08f4: v_add_f32_e32 v20, v20, v38
  08f8: v_cndmask_b32_e32 v70, v23, v10, vcc_lo
  08fc: v_cndmask_b32_e32 v71, v1, v16, vcc_lo
  0900: v_mul_legacy_f32_e32 v1, v30, v30
  0904: v_add_f32_e32 v23, v32, v25
  0908: v_mul_legacy_f32_e32 v10, v31, v31
  090c: v_add_f32_e32 v20, v20, v42
  0910: v_mul_legacy_f32_e32 v16, v25, v25
  0914: v_fmac_f32_e32 v1, v34, v34
  0918: v_add_f32_e32 v23, v23, v36
  091c: v_fmac_f32_e32 v10, v35, v35
  0920: v_add_f32_e32 v20, v20, v46
  0924: v_fmac_f32_e32 v16, v32, v32
  0928: v_fmac_f32_e32 v1, v38, v38
  092c: v_add_f32_e32 v23, v23, v40
  0930: v_fmac_f32_e32 v10, v39, v39
  0934: v_add_f32_e32 v21, v21, v47
  0938: v_add_f32_e32 v20, v20, v50
  093c: v_fmac_f32_e32 v1, v42, v42
  0940: v_add_f32_e32 v23, v23, v44
  0944: v_fmac_f32_e32 v16, v36, v36
  0948: v_fmac_f32_e32 v10, v43, v43
  094c: v_add_f32_e32 v21, v21, v51
  0950: v_fmac_f32_e32 v1, v46, v46
  0954: v_add_f32_e32 v23, v23, v48
  0958: v_add_f32_e32 v20, v20, v54
  095c: v_fmac_f32_e32 v16, v40, v40
  0960: v_fmac_f32_e32 v10, v47, v47
  0964: v_fmac_f32_e32 v1, v50, v50
  0968: v_add_f32_e32 v21, v21, v55
  096c: v_add_f32_e32 v23, v23, v52
  0970: v_add_f32_e32 v20, v20, v58
  0974: v_fmac_f32_e32 v16, v44, v44
  0978: v_fmac_f32_e32 v10, v51, v51
  097c: v_fmac_f32_e32 v1, v54, v54
  0980: v_add_f32_e32 v21, v21, v59
  0984: v_add_f32_e32 v20, v20, v62
  0988: v_add_f32_e32 v23, v23, v56
  098c: v_fmac_f32_e32 v16, v48, v48
  0990: v_fmac_f32_e32 v10, v55, v55
  0994: v_fmac_f32_e32 v1, v58, v58
  0998: v_cndmask_b32_e32 v9, v27, v24, vcc_lo
  099c: v_add_f32_e32 v21, v21, v63
  09a0: v_add_f32_e32 v27, v23, v60
  09a4: v_mul_legacy_f32_e32 v20, 0x3de38e39, v20            ; 0x3de38e39=0.1111111f
  09ac: v_fmac_f32_e32 v16, v52, v52
  09b0: v_fmac_f32_e32 v10, v59, v59
  09b4: v_mul_legacy_f32_e32 v23, 0x3de38e39, v21            ; 0x3de38e39=0.1111111f
  09bc: v_mul_legacy_f32_e32 v21, 0x3de38e39, v27            ; 0x3de38e39=0.1111111f
  09c4: v_fmac_f32_e32 v1, v62, v62
  09c8: v_mul_legacy_f32_e32 v27, v20, v20
  09cc: v_fmac_f32_e32 v16, v56, v56
  09d0: v_fmac_f32_e32 v10, v63, v63
  09d4: v_cndmask_b32_e32 v68, v68, v28, vcc_lo
  09d8: v_cndmask_b32_e32 v69, v69, v29, vcc_lo
  09dc: v_fma_f32 v1, 0x3de38e39, v1, -v27                   ; 0x3de38e39=0.1111111f
  09e8: v_mul_legacy_f32_e32 v27, v23, v23
  09ec: v_fmac_f32_e32 v16, v60, v60
  09f0: v_sqrt_f32_e64 v72, |v1|
  09f8: v_fma_f32 v10, 0x3de38e39, v10, -v27                 ; 0x3de38e39=0.1111111f
  0a04: v_mul_legacy_f32_e32 v27, v21, v21
  0a08: v_min_f32_e32 v1, 0x7f7fffff, v30
  0a10: v_sqrt_f32_e64 v53, |v10|
  0a18: v_fma_f32 v16, 0x3de38e39, v16, -v27                 ; 0x3de38e39=0.1111111f
  0a24: v_max_f32_e32 v27, 0xff7fffff, v30
  0a2c: v_mul_legacy_f32_e32 v30, s94, v30
  0a30: v_min3_f32 v1, v1, v34, v38
  0a38: v_min_f32_e32 v10, 0x7f7fffff, v31
  0a40: v_mul_legacy_f32_e32 v31, s94, v31
  0a44: v_max3_f32 v27, v27, v34, v38
  0a4c: v_fmac_f32_e32 v30, s16, v34
  0a50: v_add_f32_e32 v34, s17, v74
  0a54: v_add_f32_e32 v34, s18, v34
  0a58: v_sqrt_f32_e64 v74, |v16|
  0a60: v_min_f32_e32 v16, 0x7f7fffff, v25
  0a68: v_mul_legacy_f32_e32 v25, s94, v25
  0a6c: v_fmac_f32_e32 v31, s16, v35
  0a70: v_add_f32_e32 v34, s19, v34
  0a74: v_min3_f32 v10, v10, v35, v39
  0a7c: v_fmac_f32_e32 v30, s17, v38
  0a80: v_fmac_f32_e32 v25, s16, v32
  0a84: v_fmac_f32_e32 v31, s17, v39
  0a88: v_add_f32_e32 v34, s20, v34
  0a8c: v_max3_f32 v35, v76, v32, v36
  0a94: v_fmac_f32_e32 v30, s18, v42
  0a98: v_fmac_f32_e32 v25, s17, v36
  0a9c: v_fmac_f32_e32 v31, s18, v43
  0aa0: v_min3_f32 v10, v10, v43, v47
  0aa8: v_add_f32_e32 v34, s21, v34
  0aac: v_fmac_f32_e32 v30, s19, v46
  0ab0: v_fmac_f32_e32 v25, s18, v40
  0ab4: v_fmac_f32_e32 v31, s19, v47
  0ab8: v_max3_f32 v35, v35, v40, v44
  0ac0: v_min3_f32 v10, v10, v51, v55
  0ac8: v_add_f32_e32 v34, s22, v34
  0acc: v_fmac_f32_e32 v25, s19, v44
  0ad0: v_fmac_f32_e32 v30, s20, v50
  0ad4: v_fmac_f32_e32 v31, s20, v51
  0ad8: v_max3_f32 v43, v35, v48, v52
  0ae0: v_min3_f32 v35, v10, v59, v63
  0ae8: v_fmac_f32_e32 v25, s20, v48
  0aec: v_add_f32_e32 v10, s23, v34
  0af0: v_fmac_f32_e32 v30, s21, v54
  0af4: v_fmac_f32_e32 v31, s21, v55
  0af8: v_min3_f32 v16, v16, v32, v36
  0b00: v_fmac_f32_e32 v25, s21, v52
  0b04: v_max_f32_e32 v10, 1.0, v10
  0b08: v_min3_f32 v1, v1, v42, v46
  0b10: v_max3_f32 v27, v27, v42, v46
  0b18: v_fmac_f32_e32 v30, s22, v58
  0b1c: v_fmac_f32_e32 v31, s22, v59
  0b20: v_fmac_f32_e32 v25, s22, v56
  0b24: v_rcp_f32_e32 v36, v10
  0b28: v_min3_f32 v1, v1, v50, v54
  0b30: v_max3_f32 v27, v27, v50, v54
  0b38: v_fmac_f32_e32 v30, s23, v62
  0b3c: v_fmac_f32_e32 v31, s23, v63
  0b40: v_fmac_f32_e32 v25, s23, v60
  0b44: s_load_dwordx8 s[16:23], s[88:89], 0x1a0
  0b4c: v_min3_f32 v1, v1, v58, v62
  0b54: v_max3_f32 v27, v27, v58, v62
  0b5c: v_min3_f32 v39, v16, v40, v44
  0b64: v_mul_legacy_f32_e32 v30, v30, v36
  0b68: v_mul_legacy_f32_e32 v38, v31, v36
  0b6c: v_cvt_f32_i32_e32 v31, v71
  0b70: v_mul_legacy_f32_e32 v34, v25, v36
  0b74: v_min3_f32 v39, v39, v48, v52
  0b7c: v_med3_f32 v25, v30, v1, v27
  0b84: v_cvt_f32_i32_e32 v30, v70
  0b88: v_fma_f32 v1, s66, v68, v5
  0b90: v_mul_legacy_f32_e32 v31, s67, v31
  0b94: v_fma_f32 v16, s67, v69, v6
  0b9c: v_min3_f32 v39, v39, v56, v60
  0ba4: v_mul_legacy_f32_e32 v30, s66, v30
  0ba8: v_max3_f32 v32, v43, v56, v60
  0bb0: v_mul_legacy_f32_e32 v10, v26, v36
  0bb4: v_med3_f32 v26, v38, v35, v33
  0bbc: v_cmp_le_f32_e32 vcc_lo, 0, v1
  0bc0: s_waitcnt lgkmcnt(0)
  0bc4: image_sample_lz v41, v[30:31], s[16:23], s[84:87] dmask:0x1 dim:SQ_RSRC_IMG_2D
  0bcc: v_fma_f32 v30, s40, v1, -0.5
  0bd4: v_fma_f32 v31, s41, v16, -0.5
  0bdc: v_med3_f32 v27, v34, v39, v32
  0be4: v_cmp_le_f32_e64 s1, 0, v16
  0bec: v_floor_f32_e32 v30, v30
  0bf0: v_floor_f32_e32 v31, v31
  0bf4: s_and_b32 s2, vcc_lo, s1
  0bf8: v_cmp_ge_f32_e32 vcc_lo, 1.0, v1
  0bfc: v_add_f32_e32 v32, 0.5, v30
  0c00: v_add_f32_e32 v33, 0.5, v31
  0c04: v_add_f32_e32 v48, -0.5, v31
  0c08: v_add_f32_e32 v31, 0x40200000, v31                   ; 0x40200000=2.5f
  0c10: v_cmp_ge_f32_e64 s1, 1.0, v16
  0c18: v_fma_f32 v34, s40, v1, -v32
  0c20: v_fma_f32 v35, s41, v16, -v33
  0c28: s_and_b32 s1, vcc_lo, s1
  0c2c: v_mul_legacy_f32_e32 v36, v34, v34
  0c30: v_mul_legacy_f32_e32 v37, v35, v35
  0c34: v_fma_f32 v47, v34, v34, -v34
  0c3c: s_and_b32 s52, s2, s1
  0c40: s_buffer_load_dword s1, s[76:79], null
  0c48: v_fma_f32 v40, v34, v36, v34 div:2
  0c50: v_mul_legacy_f32_e32 v38, v36, v34
  0c54: v_fma_f32 v42, v35, v37, v35 div:2
  0c5c: v_mul_legacy_f32_e32 v36, 0x40200000, v36            ; 0x40200000=2.5f
  0c64: v_mul_legacy_f32_e32 v39, v37, v35
  0c68: v_fma_f32 v40, v34, v34, -v40
  0c70: v_mul_legacy_f32_e32 v34, 0.5, v34
  0c74: v_mul_legacy_f32_e32 v37, 0x40200000, v37            ; 0x40200000=2.5f
  0c7c: v_fma_f32 v36, 0x3fc00000, v38, -v36                 ; 0x3fc00000=1.5f
  0c88: v_fma_f32 v42, v35, v35, -v42
  0c90: v_mul_legacy_f32_e32 v43, v34, v47
  0c94: v_fma_f32 v34, -v34, v47, 1.0
  0c9c: v_fma_f32 v37, 0x3fc00000, v39, -v37                 ; 0x3fc00000=1.5f
  0ca8: v_fma_f32 v39, v35, v35, -v35
  0cb0: v_mul_legacy_f32_e32 v35, 0.5, v35
  0cb4: v_add_f32_e32 v36, 1.0, v36
  0cb8: v_sub_f32_e32 v34, v34, v40
  0cbc: v_add_f32_e32 v37, 1.0, v37
  0cc0: v_add_f32_e32 v47, -0.5, v30
  0cc4: v_fma_f32 v45, -v35, v39, 1.0
  0ccc: v_mul_legacy_f32_e32 v44, v35, v39
  0cd0: v_rcp_f32_e32 v38, v34
  0cd4: v_sub_f32_e32 v36, v34, v36
  0cd8: v_mul_legacy_f32_e32 v49, v34, v42
  0cdc: v_sub_f32_e32 v45, v45, v42
  0ce0: v_fmac_f32_e32 v42, v35, v39
  0ce4: v_add_f32_e32 v30, 0x40200000, v30                   ; 0x40200000=2.5f
  0cec: v_mul_legacy_f32_e32 v44, v34, v44
  0cf0: v_mul_legacy_f32_e32 v40, v45, v40
  0cf4: v_rcp_f32_e32 v46, v45
  0cf8: v_fmac_f32_e32 v32, v36, v38
  0cfc: v_sub_f32_e32 v37, v45, v37
  0d00: v_mul_legacy_f32_e32 v36, v47, v73
  0d04: v_mul_legacy_f32_e32 v50, v45, v34
  0d08: v_mul_legacy_f32_e32 v51, v45, v43
  0d0c: v_mul_legacy_f32_e32 v38, v32, v73
  0d10: v_fma_f32 v32, v34, v42, v40
  0d18: v_fmac_f32_e32 v33, v37, v46
  0d1c: v_mul_legacy_f32_e32 v37, v48, v77
  0d20: v_fmac_f32_e32 v32, v45, v34
  0d24: v_mul_legacy_f32_e32 v46, v30, v73
  0d28: v_mul_legacy_f32_e32 v48, v31, v77
  0d2c: v_mul_legacy_f32_e32 v47, v33, v77
  0d30: v_fmac_f32_e32 v32, v45, v43
  0d34: v_rcp_f32_e32 v34, v32
  0d38: image_sample_lz v[30:33], [v38,v37], s[8:15], s[84:87] dmask:0xf dim:SQ_RSRC_IMG_2D
  0d44: s_waitcnt vmcnt(0)
  0d48: v_mul_legacy_f32_e32 v45, v30, v49
  0d4c: v_mul_legacy_f32_e32 v37, v31, v49
  0d50: v_mul_legacy_f32_e32 v39, v32, v49
  0d54: v_mul_legacy_f32_e32 v43, v33, v49
  0d58: image_sample_lz v[30:33], [v36,v47], s[8:15], s[84:87] dmask:0xf dim:SQ_RSRC_IMG_2D
  0d64: s_waitcnt vmcnt(0)
  0d68: v_fmac_f32_e32 v45, v30, v40
  0d6c: v_fmac_f32_e32 v37, v31, v40
  0d70: v_fmac_f32_e32 v39, v32, v40
  0d74: v_fmac_f32_e32 v43, v33, v40
  0d78: image_sample_lz v[30:33], [v38,v47], s[8:15], s[84:87] dmask:0xf dim:SQ_RSRC_IMG_2D
  0d84: s_waitcnt vmcnt(0)
  0d88: v_fmac_f32_e32 v45, v30, v50
  0d8c: v_fmac_f32_e32 v37, v31, v50
  0d90: v_fmac_f32_e32 v39, v32, v50
  0d94: v_fmac_f32_e32 v43, v33, v50
  0d98: image_sample_lz v[30:33], [v46,v47], s[8:15], s[84:87] dmask:0xf dim:SQ_RSRC_IMG_2D
  0da4: s_waitcnt vmcnt(0)
  0da8: v_fmac_f32_e32 v45, v30, v51
  0dac: v_fmac_f32_e32 v37, v31, v51
  0db0: v_fmac_f32_e32 v39, v32, v51
  0db4: v_fmac_f32_e32 v43, v33, v51
  0db8: image_sample_lz v[30:33], [v38,v48], s[8:15], s[84:87] dmask:0xf dim:SQ_RSRC_IMG_2D
  0dc4: v_nop
  0dc8: s_buffer_load_dwordx8 s[8:15], s[72:75], 8
  0dd0: s_buffer_load_dwordx4 s[16:19], s[72:75], 40
  0dd8: s_waitcnt vmcnt(0)
  0ddc: v_fmac_f32_e32 v45, v30, v44
  0de0: v_fmac_f32_e32 v37, v31, v44
  0de4: v_fmac_f32_e32 v39, v32, v44
  0de8: v_fmac_f32_e32 v43, v33, v44
  0dec: v_mul_legacy_f32_e32 v30, v45, v34
  0df0: v_mul_legacy_f32_e32 v31, v37, v34
  0df4: v_mul_legacy_f32_e32 v32, v39, v34
  0df8: v_mul_legacy_f32_e32 v33, v43, v34
  0dfc: v_max_f32_e32 v30, 0, v30
  0e00: v_max_f32_e32 v31, 0, v31
  0e04: v_max_f32_e32 v32, 0, v32
  0e08: v_max_f32_e32 v34, 0, v33
  0e0c: s_waitcnt lgkmcnt(0)
  0e10: v_mul_legacy_f32_e32 v33, s1, v30
  0e14: v_mul_legacy_f32_e32 v31, s1, v31
  0e18: v_add_f32_e32 v36, v32, v30
  0e1c: v_sub_f32_e64 v30, v30, v32 div:2
  0e24: v_mul_legacy_f32_e32 v38, s1, v32
  0e28: v_mul_legacy_f32_e32 v32, 0x3e800000, v33            ; 0x3e800000=0.25f
  0e30: v_mul_legacy_f32_e32 v42, 0.5, v31
  0e34: v_mul_legacy_f32_e32 v36, s1, v36
  0e38: v_mul_legacy_f32_e32 v45, s1, v30
  0e3c: s_lshr_b32 s1, s51, 2
  0e40: v_fma_f32 v43, v31, 0.5, -v32
  0e48: s_and_b32 s1, 1, s1
  0e4c: v_fmac_f32_e32 v42, 0x3e800000, v36                  ; 0x3e800000=0.25f
  0e54: s_cmp_eq_u32 s1, 1
  0e58: v_fmac_f32_e32 v43, 0xbe800000, v38                  ; 0xbe800000=-0.25f
  0e60: s_cselect_b32 s1, 0x40200000, 2.0                    ; 0x40200000=2.5f
  0e68: v_fma_f32 v31, v42, v4, 1.0
  0e70: v_cndmask_b32_e64 v47, s1, 1.0, s0
  0e78: s_mov_b32 s1, exec_lo
  0e7c: v_rcp_f32_e32 v46, v31
  0e80: v_fma_f32 v39, v42, v46, -v25
  0e88: v_fma_f32 v35, v45, v46, -v26
  0e90: v_fma_f32 v36, v43, v46, -v27
  0e98: v_mul_legacy_f32_e32 v32, v45, v46
  0e9c: v_mul_legacy_f32_e32 v31, v42, v46
  0ea0: v_mul_legacy_f32_e64 v30, |v39|, v22
  0ea8: v_mul_legacy_f32_e64 v35, |v35|, v22
  0eb0: v_mul_legacy_f32_e64 v22, |v36|, v22
  0eb8: v_fma_f32 v36, v5, 2.0, -1.0
  0ec0: v_mul_legacy_f32_e32 v33, v43, v46
  0ec4: v_mul_legacy_f32_e32 v37, v30, v30
  0ec8: v_mul_legacy_f32_e32 v30, 0.5, v7
  0ecc: v_fma_f32 v45, v45, v46, -v23
  0ed4: v_fmac_f32_e32 v37, v35, v35
  0ed8: v_fmac_f32_e32 v37, v22, v22
  0edc: v_add_f32_e64 v22, s9, 1.0
  0ee4: v_sqrt_f32_e64 v35, v37 clamp mul:4
  0eec: v_sub_f32_e32 v22, v22, v9
  0ef0: v_rcp_f32_e32 v22, v22
  0ef4: v_fma_f32 v44, -v30, v35, 1.0
  0efc: v_mul_legacy_f32_e32 v35, v44, v41
  0f00: v_mul_legacy_f32_e32 v48, s8, v22
  0f04: v_fma_f32 v22, v6, -2.0, 1.0
  0f0c: v_fma_f32 v30, s11, v22, s12
  0f14: v_fma_f32 v37, s14, v22, s15
  0f1c: v_fma_f32 v22, v22, s17, s18
  0f24: v_fmac_f32_e32 v30, s10, v36
  0f28: v_fmac_f32_e32 v37, s13, v36
  0f2c: v_fmac_f32_e32 v22, s16, v36
  0f30: s_buffer_load_dwordx16 s[8:23], s[80:83], 0x1a0
  0f38: v_mul_legacy_f32_e32 v36, v30, v48
  0f3c: v_mul_legacy_f32_e32 v38, v37, v48
  0f40: v_mul_legacy_f32_e32 v39, v22, v48
  0f44: v_fma_f32 v30, v30, v48, s44
  0f4c: v_fma_f32 v37, v37, v48, s45
  0f54: v_fma_f32 v22, v22, v48, s46
  0f5c: s_waitcnt lgkmcnt(0)
  0f60: v_mul_legacy_f32_e32 v40, s8, v36
  0f64: v_mul_legacy_f32_e32 v49, s9, v36
  0f68: v_mul_legacy_f32_e32 v36, s11, v36
  0f6c: v_fmac_f32_e32 v40, s12, v38
  0f70: v_fmac_f32_e32 v49, s13, v38
  0f74: v_fmac_f32_e32 v36, s15, v38
  0f78: v_fmac_f32_e32 v40, s16, v39
  0f7c: v_fmac_f32_e32 v49, s17, v39
  0f80: v_fmac_f32_e32 v36, s19, v39
  0f84: v_add_f32_e32 v40, s20, v40
  0f88: v_add_f32_e32 v49, s21, v49
  0f8c: v_add_f32_e32 v36, s23, v36
  0f90: s_buffer_load_dwordx16 s[8:23], s[80:83], 0x160
  0f98: v_rcp_f32_e32 v39, v36
  0f9c: v_mul_legacy_f32_e32 v36, v49, v39
  0fa0: v_mul_legacy_f32_e32 v38, v40, v39
  0fa4: v_fma_f32 v39, v36, -0.5, 0.5
  0fac: s_waitcnt lgkmcnt(0)
  0fb0: v_mul_legacy_f32_e32 v40, s9, v30
  0fb4: v_fma_f32 v38, v38, 0.5, 0.5
  0fbc: v_sub_f32_e32 v36, v16, v39
  0fc0: v_mul_legacy_f32_e32 v39, s8, v30
  0fc4: v_mul_legacy_f32_e32 v30, s11, v30
  0fc8: v_fmac_f32_e32 v40, s13, v37
  0fcc: s_load_dwordx8 s[4:11], s[4:5], 0x160
  0fd4: v_sub_f32_e32 v38, v1, v38
  0fd8: v_fmac_f32_e32 v39, s12, v37
  0fdc: v_fmac_f32_e32 v30, s15, v37
  0fe0: v_fmac_f32_e32 v40, s17, v22
  0fe4: v_fma_f32 v37, s42, v64, -0.5
  0fec: v_mul_legacy_f32_e32 v36, s65, v36
  0ff0: v_fmac_f32_e32 v39, s16, v22
  0ff4: v_fmac_f32_e32 v30, s19, v22
  0ff8: v_add_f32_e32 v40, s21, v40
  0ffc: v_mul_legacy_f32_e32 v38, s64, v38
  1000: v_mul_legacy_f32_e32 v36, 0x44b40000, v36            ; 0x44b40000=1440f
  1008: v_add_f32_e32 v39, s20, v39
  100c: v_add_f32_e32 v22, s23, v30
  1010: s_buffer_load_dwordx4 s[16:19], s[56:59], 0x90
  1018: v_mul_legacy_f32_e32 v38, 0x45200000, v38            ; 0x45200000=2560f
  1020: v_mul_legacy_f32_e32 v36, s67, v36
  1024: v_rcp_f32_e32 v22, v22
  1028: v_mul_legacy_f32_e32 v38, s66, v38
  102c: v_mul_legacy_f32_e32 v36, v36, v36
  1030: v_fmac_f32_e32 v36, v38, v38
  1034: v_mul_legacy_f32_e32 v30, v39, v22
  1038: v_mul_legacy_f32_e32 v22, v40, v22
  103c: v_fma_f32 v39, s43, v65, -0.5
  1044: v_sqrt_f32_e32 v36, v36
  1048: v_fmac_f32_e32 v37, -0.5, v30
  104c: v_cvt_i32_f32_e32 v30, v67
  1050: v_fmac_f32_e32 v39, 0.5, v22
  1054: v_cvt_i32_f32_e32 v22, v66
  1058: v_mul_legacy_f32_e32 v49, s64, v37
  105c: v_mul_legacy_f32_e32 v50, s65, v39
  1060: s_waitcnt lgkmcnt(0)
  1064: image_load v37, [v22,v30], s[4:11] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  1070: v_max_f32_e32 v36, 0x358637bd, v36                   ; 0x358637bd=1e-06f
  1078: v_mul_legacy_f32_e32 v38, 0x45200000, v49            ; 0x45200000=2560f
  1080: s_load_dwordx8 s[4:11], s[88:89], 0x160
  1088: v_mul_legacy_f32_e32 v39, 0x44b40000, v50            ; 0x44b40000=1440f
  1090: v_mul_legacy_f32_e32 v38, s66, v38
  1094: v_mul_legacy_f32_e32 v39, s67, v39
  1098: v_mul_legacy_f32_e32 v39, v39, v39
  109c: v_fmac_f32_e32 v39, v38, v38
  10a0: v_sqrt_f32_e32 v38, v39
  10a4: v_max_f32_e32 v38, 0x358637bd, v38                   ; 0x358637bd=1e-06f
  10ac: v_mul_legacy_f32_e64 v38, 0x3d4ccccd, v38 clamp      ; 0x3d4ccccd=0.05f
  10b8: s_waitcnt vmcnt(0)
  10bc: v_and_b32_e32 v37, 23, v37
  10c0: v_cmp_eq_u32_e32 vcc_lo, 16, v37
  10c4: v_mov_b32_e32 v37, 0x3dcccccd                        ; 0x3dcccccd=0.1f
  10cc: v_cndmask_b32_e32 v37, 0x40a00000, v37, vcc_lo       ; 0x40a00000=5f
  10d4: v_rcp_f32_e32 v37, v37
  10d8: v_mul_legacy_f32_e64 v37, v36, v37 clamp
  10e0: v_max_f32_e32 v37, v37, v38
  10e4: v_cndmask_b32_e64 v38, 1.0, 0.5, s0
  10ec: v_sub_f32_e32 v38, v38, v47
  10f0: v_fmac_f32_e32 v47, v37, v38
  10f4: s_waitcnt lgkmcnt(0)
  10f8: image_gather4_lz v[37:40], v[5:6], s[4:11], s[84:87] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1100: s_waitcnt vmcnt(0)
  1104: v_max3_f32 v37, v37, v38, v39
  110c: v_sub_f32_e32 v38, 0.5, v47
  1110: v_cndmask_b32_e64 v39, 0, 1.0, s0
  1118: v_max_f32_e32 v37, v37, v40
  111c: v_mul_legacy_f32_e64 v37, 0x41200000, v37 clamp      ; 0x41200000=10f
  1128: v_fmac_f32_e32 v47, v37, v38
  112c: v_min_f32_e32 v38, s68, v47
  1130: v_sub_f32_e32 v38, v38, v47
  1134: v_fmac_f32_e32 v47, v38, v8
  1138: v_mul_legacy_f32_e32 v38, v50, v50
  113c: v_sub_f32_e32 v40, 0x3e800000, v47                   ; 0x3e800000=0.25f
  1144: v_fmac_f32_e32 v38, v49, v49
  1148: v_sqrt_f32_e32 v38, v38
  114c: v_mul_legacy_f32_e64 v38, v38, v39 clamp
  1154: v_fmac_f32_e32 v47, v40, v38
  1158: v_min_f32_e32 v38, s16, v35
  115c: v_sub_f32_e32 v40, 0x3e800000, v47                   ; 0x3e800000=0.25f
  1164: v_fmac_f32_e64 v38, -v44, v41
  116c: v_mul_legacy_f32_e32 v44, s18, v72
  1170: v_fmac_f32_e32 v35, v38, v39
  1174: v_mul_legacy_f32_e32 v39, 0x44b40000, v69            ; 0x44b40000=1440f
  117c: v_mul_legacy_f32_e32 v38, 0x45200000, v68            ; 0x45200000=2560f
  1184: v_mul_legacy_f32_e32 v39, s67, v39
  1188: v_mul_legacy_f32_e32 v38, s66, v38
  118c: v_mul_legacy_f32_e32 v39, v39, v39
  1190: v_fmac_f32_e32 v39, v38, v38
  1194: v_sqrt_f32_e32 v38, v39
  1198: v_mad_legacy_f32 v39, 0x3d888889, -v48, 1.0 clamp    ; 0x3d888889=0.06666667f
  11a4: v_max_f32_e32 v38, 0x358637bd, v38                   ; 0x358637bd=1e-06f
  11ac: v_mul_legacy_f32_e64 v41, 0x3c23d70a, v38 clamp      ; 0x3c23d70a=0.01f
  11b8: v_mul_legacy_f32_e32 v40, v41, v40
  11bc: v_mul_legacy_f32_e32 v41, s18, v74
  11c0: v_fmac_f32_e32 v47, v40, v39
  11c4: v_mul_legacy_f32_e32 v40, s18, v53
  11c8: v_fma_f32 v39, v44, v47, 0x322bcc77                  ; 0x322bcc77=f16(-17.859,0.19275)
  11d4: v_fma_f32 v40, v40, v47, 0x322bcc77                  ; 0x322bcc77=f16(-17.859,0.19275)
  11e0: v_fma_f32 v41, v41, v47, 0x322bcc77                  ; 0x322bcc77=f16(-17.859,0.19275)
  11ec: v_fma_f32 v44, v42, v46, -v20
  11f4: v_fma_f32 v46, v43, v46, -v21
  11fc: v_rcp_f32_e32 v39, v39
  1200: v_fma_f32 v42, s66, v28, v5
  1208: v_fma_f32 v43, s67, v29, v6
  1210: v_rcp_f32_e32 v40, v40
  1214: v_rcp_f32_e32 v41, v41
  1218: v_mul_legacy_f32_e64 v39, |v44|, |v39|
  1220: v_mul_legacy_f32_e64 v40, |v45|, |v40|
  1228: v_mul_legacy_f32_e64 v41, |v46|, |v41|
  1230: v_max3_f32 v47, v39, v40, v41
  1238: v_mov_b32_e32 v39, v33
  123c: v_mov_b32_e32 v40, v32
  1240: v_mov_b32_e32 v41, v31
  1244: v_cmpx_lt_f32_e32 1.0, v47
  1248: v_rcp_f32_e32 v39, v47
  124c: v_fma_f32 v41, v44, v39, v20
  1254: v_fma_f32 v40, v45, v39, v23
  125c: v_fma_f32 v39, v46, v39, v21
  1264: s_mov_b32 exec_lo, s1
  1268: v_mul_legacy_f32_e32 v29, 0x44b40000, v29            ; 0x44b40000=1440f
  1270: v_mul_legacy_f32_e32 v28, 0x45200000, v28            ; 0x45200000=2560f
  1278: s_buffer_load_dwordx4 s[12:15], s[56:59], 96
  1280: v_cmp_eq_f32_e64 s1, 0, v24
  1288: v_mul_legacy_f32_e64 v8, 0x41200000, v8 clamp        ; 0x41200000=10f
  1294: v_mul_legacy_f32_e32 v29, s67, v29
  1298: v_mul_legacy_f32_e32 v28, s66, v28
  129c: v_mov_b32_e32 v24, -1
  12a0: v_mul_legacy_f32_e32 v29, v29, v29
  12a4: v_fmac_f32_e32 v29, v28, v28
  12a8: v_sqrt_f32_e32 v28, v29
  12ac: v_max_f32_e64 v29, 0x358637bd, v28 clamp             ; 0x358637bd=1e-06f
  12b8: s_waitcnt lgkmcnt(0)
  12bc: v_cvt_f32_u32_e32 v28, s12
  12c0: v_cmp_le_f32_e32 vcc_lo, 1.0, v29
  12c4: v_max_f32_e32 v28, 0, v28
  12c8: s_xor_b32 s2, vcc_lo, exec_lo
  12cc: s_bcnt1_i32_b32 s2, s2
  12d0: s_cbranch_scc0 8                                     ; -> L_12f4
  12d4: s_and_b32 s2, s1, exec_lo
  12d8: s_xor_b32 s2, s2, exec_lo
  12dc: s_bcnt1_i32_b32 s2, s2
  12e0: s_cselect_b32 s2, 0, 1
  12e4: v_cmp_ne_u32_e64 s2, s2, 0
  12ec: v_cndmask_b32_e64 v24, 0, -1, s2
L_12f4:
  12f4: v_cmp_eq_u32_e32 vcc_lo, -1, v24
  12f8: s_cmp_eq_u32 s3, 0
  12fc: v_mov_b32_e32 v24, 0
  1300: s_cselect_b32 s13, exec_lo, 0
  1304: s_or_b32 s2, vcc_lo, s13
  1308: s_and_b32 vcc_lo, exec_lo, s2
  130c: s_cbranch_vccnz 0xc7                                 ; -> L_162c
  1310: s_load_dwordx8 s[4:11], s[88:89], 96
  1318: s_mov_b32 s79, 0
  131c: s_mov_b32 s78, 0x14500000                            ; 0x14500000=f16(0,0.0010529)
  1324: s_mov_b32 s77, 0xc00000
  132c: s_movk_i32 s76, 0x92
  1330: v_min_f32_e32 v46, 0x7f7fffff, v14
  1338: s_xor_b32 s0, s0, -1
  133c: s_waitcnt lgkmcnt(0)
  1340: image_sample_lz v47, v[42:43], s[4:11], s[76:79] dmask:0x1 dim:SQ_RSRC_IMG_2D
  1348: v_max_f32_e32 v42, 0xff7fffff, v14
  1350: v_min3_f32 v43, v46, v15, v0
  1358: v_max3_f32 v42, v42, v15, v0
  1360: v_min3_f32 v45, v43, v12, v13
  1368: v_max3_f32 v44, v42, v12, v13
  1370: v_min3_f32 v46, v45, v11, v18
  1378: v_max3_f32 v42, v44, v11, v18
  1380: v_min3_f32 v43, v46, v19, v17
  1388: v_add_f32_e32 v46, v15, v14
  138c: v_max3_f32 v42, v42, v19, v17
  1394: v_sub_f32_e32 v42, v42, v43
  1398: v_sub_f32_e32 v43, v14, v13
  139c: v_mul_legacy_f32_e32 v14, v14, v14
  13a0: v_rcp_f32_e32 v42, v42
  13a4: v_fmac_f32_e32 v14, v15, v15
  13a8: v_fmac_f32_e32 v14, v0, v0
  13ac: v_mul_legacy_f32_e64 v43, |v43|, v42
  13b4: v_fmac_f32_e32 v14, v12, v12
  13b8: v_cmp_lt_f32_e32 vcc_lo, 0x3f400000, v43             ; 0x3f400000=0.75f
  13c0: v_sub_f32_e32 v43, v15, v13
  13c4: v_sub_f32_e32 v15, v18, v13
  13c8: v_fmac_f32_e32 v14, v13, v13
  13cc: v_cndmask_b32_e64 v44, 17, 16, vcc_lo
  13d4: v_mul_legacy_f32_e64 v43, |v43|, v42
  13dc: v_mul_legacy_f32_e64 v15, |v15|, v42
  13e4: v_fmac_f32_e32 v14, v11, v11
  13e8: v_or_b32_e32 v45, 2, v44
  13ec: v_cmp_lt_f32_e32 vcc_lo, 0x3f400000, v43             ; 0x3f400000=0.75f
  13f4: v_sub_f32_e32 v43, v0, v13
  13f8: v_fmac_f32_e32 v14, v18, v18
  13fc: v_cndmask_b32_e32 v44, v45, v44, vcc_lo
  1400: v_mul_legacy_f32_e64 v43, |v43|, v42
  1408: v_fmac_f32_e32 v14, v19, v19
  140c: v_or_b32_e32 v45, 4, v44
  1410: v_cmp_lt_f32_e32 vcc_lo, 0x3f400000, v43             ; 0x3f400000=0.75f
  1418: v_sub_f32_e32 v43, v12, v13
  141c: v_fmac_f32_e32 v14, v17, v17
  1420: v_cndmask_b32_e32 v44, v45, v44, vcc_lo
  1424: v_mul_legacy_f32_e64 v43, |v43|, v42
  142c: v_or_b32_e32 v45, 8, v44
  1430: v_cmp_lt_f32_e32 vcc_lo, 0x3f400000, v43             ; 0x3f400000=0.75f
  1438: v_sub_f32_e32 v43, v11, v13
  143c: v_cndmask_b32_e32 v44, v45, v44, vcc_lo
  1440: v_mul_legacy_f32_e64 v43, |v43|, v42
  1448: v_add_f32_e32 v45, v46, v0
  144c: v_or_b32_e32 v46, 32, v44
  1450: v_cmp_lt_f32_e32 vcc_lo, 0x3f400000, v43             ; 0x3f400000=0.75f
  1458: v_add_f32_e32 v43, v45, v12
  145c: v_cndmask_b32_e32 v44, v46, v44, vcc_lo
  1460: v_add_f32_e32 v0, v43, v13
  1464: v_cmp_lt_f32_e32 vcc_lo, 0x3f400000, v15             ; 0x3f400000=0.75f
  146c: v_sub_f32_e32 v15, v19, v13
  1470: v_sub_f32_e32 v13, v17, v13
  1474: v_or_b32_e32 v43, 64, v44
  1478: v_add_f32_e32 v0, v0, v11
  147c: v_mul_legacy_f32_e64 v15, |v15|, v42
  1484: v_cndmask_b32_e32 v12, v43, v44, vcc_lo
  1488: v_add_f32_e32 v0, v0, v18
  148c: v_cmp_lt_f32_e32 vcc_lo, 0x3f400000, v15             ; 0x3f400000=0.75f
  1494: v_or_b32_e32 v43, 0x80, v12
  149c: v_add_f32_e32 v0, v0, v19
  14a0: v_cndmask_b32_e32 v11, v43, v12, vcc_lo
  14a4: v_mul_legacy_f32_e64 v12, |v13|, v42
  14ac: v_add_f32_e32 v0, v0, v17
  14b0: v_or_b32_e32 v13, 0x100, v11
  14b8: v_cmp_lt_f32_e32 vcc_lo, 0x3f400000, v12             ; 0x3f400000=0.75f
  14c0: v_mul_legacy_f32_e32 v0, 0x3de38e39, v0              ; 0x3de38e39=0.1111111f
  14c8: v_cndmask_b32_e32 v11, v13, v11, vcc_lo
  14cc: v_mul_legacy_f32_e32 v0, v0, v0
  14d0: v_and_b32_e32 v12, 54, v11
  14d4: v_and_b32_e32 v13, 27, v11
  14d8: v_and_b32_e32 v15, 0xd8, v11
  14e0: v_cmp_ne_u32_e32 vcc_lo, 16, v11
  14e4: v_fma_f32 v0, 0x3de38e39, v14, -v0                   ; 0x3de38e39=0.1111111f
  14f0: v_cmp_ne_u32_e64 s2, 54, v12
  14f8: v_and_b32_e32 v12, 0x1b0, v11
  1500: v_cmp_ne_u32_e64 s3, 27, v13
  1508: v_and_b32_e32 v11, 0x1ef, v11
  1510: v_cmp_ne_u32_e64 s4, 0xd8, v15
  151c: s_and_b32 s2, vcc_lo, s2
  1520: v_cmp_ne_u32_e32 vcc_lo, 0x1b0, v12
  1528: s_and_b32 s3, s3, s2
  152c: v_sqrt_f32_e64 v0, |v0|
  1534: v_cmp_ne_u32_e64 s2, 0x1ef, v11
  1540: s_and_b32 s3, s4, s3
  1544: v_med3_f32 v13, v35, 0, 0x3f733333                   ; 0x3f733333=0.95f
  1550: s_and_b32 s3, vcc_lo, s3
  1554: v_mov_b32_e32 v12, 0
  1558: s_and_b32 s2, s2, s3
  155c: s_and_b32 s0, s2, s0
  1560: v_mul_legacy_f32_e64 v0, 0x40400000, v0 clamp        ; 0x40400000=3f
  156c: v_cndmask_b32_e64 v11, 0, 1.0, s0
  1574: v_mul_legacy_f32_e64 v0, v0, v11 clamp
  157c: s_waitcnt vmcnt(0)
  1580: v_sub_f32_e32 v14, v47, v0
  1584: v_fmac_f32_e32 v0, v13, v14
  1588: s_and_saveexec_b32 s0, s1
  158c: v_cmp_gt_f32_e64 s1, |s44|, 0
  1594: v_cmp_gt_f32_e64 s2, |s45|, 0
  159c: s_or_b32 s1, s1, s2
  15a0: v_cmp_gt_f32_e64 s2, |s46|, 0
  15a8: s_or_b32 s1, s1, s2
  15ac: v_cmp_gt_f32_e64 s2, |s47|, 0
  15b4: s_or_b32 s1, s1, s2
  15b8: v_cndmask_b32_e64 v12, 0, 1.0, s1
  15c0: s_mov_b32 exec_lo, s0
  15c4: v_cmp_lt_f32_e32 vcc_lo, 0, v7
  15c8: v_mul_legacy_f32_e32 v11, 0x3dcccccd, v11            ; 0x3dcccccd=0.1f
  15d0: v_cndmask_b32_e64 v7, 0, 1.0, vcc_lo
  15d8: v_cmp_lt_f32_e32 vcc_lo, 0, v37
  15dc: v_max3_f32 v7, v29, v12, v7
  15e4: v_cndmask_b32_e64 v13, 0, 1.0, vcc_lo
  15ec: v_max3_f32 v8, v11, v8, v13
  15f4: v_max_f32_e32 v7, v8, v7
  15f8: v_add_f32_e32 v8, 0x3eaaaaab, v34                    ; 0x3eaaaaab=0.3333333f
  1600: v_sub_f32_e32 v7, 1.0, v7
  1604: v_mul_legacy_f32_e32 v24, v7, v8
  1608: v_max_f32_e64 v7, v24, v24 clamp
  1610: v_mul_legacy_f32_e32 v11, v7, v0
  1614: v_cmp_lt_f32_e32 vcc_lo, 0x3dcccccd, v11             ; 0x3dcccccd=0.1f
  161c: v_cndmask_b32_e64 v34, 0, 1.0, vcc_lo
  1624: v_max_f32_e32 v28, v28, v34
  1628: s_branch 3                                           ; -> L_1638
L_162c:
  162c: v_mov_b32_e32 v11, v24
  1630: v_mov_b32_e32 v34, v24
  1634: s_nop 0
L_1638:
  1638: s_and_saveexec_b32 s0, s52
  163c: s_cbranch_execz 40                                   ; -> L_16e0
  1640: v_mad_legacy_f32 v7, 0x43f9ffff, -v9, 1.0 clamp      ; 0x43f9ffff=500f
  164c: v_mad_legacy_f32 v8, 0x41200000, -v38, 1.0 clamp     ; 0x41200000=10f
  1658: v_sub_f32_e64 v13, s17, s16
  1660: v_mul_legacy_f32_e32 v9, v28, v35
  1664: v_mad_f32 v12, v36, -2.0, 1.0 clamp
  166c: v_mul_legacy_f32_e32 v38, s19, v35
  1670: v_mul_legacy_f32_e32 v7, v8, v7
  1674: v_sub_f32_e32 v17, v26, v23
  1678: v_sub_f32_e32 v19, v27, v21
  167c: v_sub_f32_e32 v8, v31, v41
  1680: v_mul_legacy_f32_e32 v9, v9, v12
  1684: v_fma_f32 v7, v7, v13, s16
  168c: v_sub_f32_e32 v14, v32, v40
  1690: v_sub_f32_e32 v42, v33, v39
  1694: v_sub_f32_e32 v13, v25, v20
  1698: v_fmac_f32_e32 v23, v38, v17
  169c: v_fma_f32 v12, 0x3f7ae148, v38, -v7                  ; 0x3f7ae148=0.98f
  16a8: v_fmac_f32_e32 v21, v38, v19
  16ac: v_fmac_f32_e32 v39, v9, v42
  16b0: v_fmac_f32_e32 v20, v38, v13
  16b4: v_fmac_f32_e32 v41, v9, v8
  16b8: v_fmac_f32_e32 v7, v12, v34
  16bc: v_fmac_f32_e32 v40, v9, v14
  16c0: v_sub_f32_e32 v18, v39, v21
  16c4: v_sub_f32_e32 v14, v41, v20
  16c8: v_med3_f32 v7, v38, 0, v7
  16d0: v_sub_f32_e32 v8, v40, v23
  16d4: v_fmac_f32_e32 v20, v7, v14
  16d8: v_fmac_f32_e32 v23, v7, v8
  16dc: v_fmac_f32_e32 v21, v7, v18
L_16e0:
  16e0: s_mov_b32 exec_lo, s0
  16e4: s_buffer_load_dword s0, s[60:63], 4
  16ec: s_buffer_load_dwordx2 s[8:9], s[56:59], 72
  16f4: v_fma_f32 v0, -v20, v4, 1.0
  16fc: v_add_f32_e32 v4, v23, v20
  1700: v_sub_f32_e32 v7, v20, v23
  1704: v_add_f32_e32 v8, v21, v20
  1708: v_rcp_f32_e32 v14, v0
  170c: v_sub_f32_e32 v4, v4, v21
  1710: v_sub_f32_e32 v7, v7, v21
  1714: v_mul_legacy_f32_e32 v8, v14, v8
  1718: v_mul_legacy_f32_e32 v0, v14, v7
  171c: v_mul_legacy_f32_e32 v4, v14, v4
  1720: s_waitcnt lgkmcnt(0)
  1724: s_cmp_eq_u32 s8, 0
  1728: v_mul_legacy_f32_e32 v8, s0, v8
  172c: v_mul_legacy_f32_e32 v9, s0, v0
  1730: v_mul_legacy_f32_e32 v7, s0, v4
  1734: s_cselect_b32 s15, exec_lo, 0
  1738: s_and_b32 vcc_lo, exec_lo, s15
  173c: s_cbranch_vccnz 68                                   ; -> L_1850
  1740: image_load v0, [v22,v30], s[32:39] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  174c: s_load_dwordx8 s[0:7], s[88:89], 64
  1754: s_cmp_lt_i32 s9, 0
  1758: s_waitcnt vmcnt(0)
  175c: v_lshrrev_b32_e32 v0, 7, v0
  1760: v_and_b32_e32 v0, 1, v0
  1764: v_cmp_eq_u32_e32 vcc_lo, 1, v0
  1768: v_cndmask_b32_e32 v0, v1, v5, vcc_lo
  176c: v_cndmask_b32_e32 v4, v16, v6, vcc_lo
  1770: v_mul_legacy_f32_e32 v0, s64, v0
  1774: v_mul_legacy_f32_e32 v4, s65, v4
  1778: v_cvt_i32_f32_e32 v12, v0
  177c: v_cvt_i32_f32_e32 v13, v4
  1780: s_waitcnt lgkmcnt(0)
  1784: image_load v0, v[12:13], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  178c: v_nop
  1790: s_load_dwordx8 s[0:7], s[88:89], 0x180
  1798: s_cbranch_scc1 54                                    ; -> L_1874
  179c: s_waitcnt vmcnt(0)
  17a0: v_cvt_f32_ubyte0_e32 v0, v0
  17a4: v_mul_legacy_f32_e64 v20, 0x3b808081, v0 clamp       ; 0x3b808081=0.003921569f
  17b0: v_mov_b32_e32 v19, v20
  17b4: v_mov_b32_e32 v18, v20
  17b8: v_mov_b32_e32 v17, v20
  17bc: s_cmp_lg_u32 s12, 0
  17c0: s_cbranch_scc0 70                                    ; -> L_18dc
L_17c4:
  17c4: s_and_b32 vcc_lo, exec_lo, s15
  17c8: s_cbranch_vccnz 39                                   ; -> L_1868
L_17cc:
  17cc: image_load v0, [v22,v30], s[32:39] dmask:0x2 dim:SQ_RSRC_IMG_2D unorm
  17d8: s_waitcnt lgkmcnt(0)
  17dc: s_load_dwordx8 s[0:7], s[88:89], 0x100
  17e4: s_cmp_lt_i32 s48, 0
  17e8: s_waitcnt vmcnt(0)
  17ec: v_lshrrev_b32_e32 v0, 7, v0
  17f0: v_and_b32_e32 v0, 1, v0
  17f4: v_cmp_eq_u32_e32 vcc_lo, 1, v0
  17f8: v_cndmask_b32_e32 v0, v1, v5, vcc_lo
  17fc: v_cndmask_b32_e32 v1, v16, v6, vcc_lo
  1800: v_mul_legacy_f32_e32 v0, s64, v0
  1804: v_mul_legacy_f32_e32 v1, s65, v1
  1808: v_cvt_i32_f32_e32 v0, v0
  180c: v_cvt_i32_f32_e32 v1, v1
  1810: s_waitcnt lgkmcnt(0)
  1814: image_load v0, v[0:1], s[0:7] dmask:0x1 dim:SQ_RSRC_IMG_2D unorm
  181c: v_nop
  1820: s_load_dwordx8 s[0:7], s[88:89], 0xc0
  1828: s_cbranch_scc1 0x81                                  ; -> L_1a30
  182c: s_waitcnt vmcnt(0)
  1830: v_cvt_f32_ubyte0_e32 v0, v0
  1834: v_mul_legacy_f32_e64 v22, 0x3b808081, v0 clamp       ; 0x3b808081=0.003921569f
  1840: v_mov_b32_e32 v21, v22
  1844: s_cmp_lg_u32 s12, 0
  1848: s_cbranch_scc1 0xbf                                  ; -> L_1b48
  184c: s_branch 0x86                                        ; -> L_1a68
L_1850:
  1850: v_mov_b32_e32 v17, 0
  1854: v_mov_b32_e32 v18, 0
  1858: v_mov_b32_e32 v19, 0
  185c: v_mov_b32_e32 v20, 0
  1860: s_and_b32 vcc_lo, exec_lo, s15
  1864: s_cbranch_vccz -39                                   ; -> L_17cc
L_1868:
  1868: v_mov_b32_e32 v21, 0
  186c: v_mov_b32_e32 v22, 0
  1870: s_branch 0xb5                                        ; -> L_1b48
L_1874:
  1874: s_waitcnt vmcnt(0)
  1878: v_and_b32_e32 v4, 15, v0
  187c: v_bfe_u32 v12, v0, 4, 4
  1884: v_bfe_u32 v13, v0, 8, 4
  188c: v_bfe_u32 v0, v0, 12, 4
  1894: v_cvt_f32_ubyte0_e32 v4, v4
  1898: v_cvt_f32_ubyte0_e32 v12, v12
  189c: v_cvt_f32_ubyte0_e32 v13, v13
  18a0: v_cvt_f32_ubyte0_e32 v0, v0
  18a4: v_mul_legacy_f32_e64 v17, 0x3d888889, v4 clamp       ; 0x3d888889=0.06666667f
  18b0: v_mul_legacy_f32_e64 v18, 0x3d888889, v12 clamp      ; 0x3d888889=0.06666667f
  18bc: v_mul_legacy_f32_e64 v19, 0x3d888889, v13 clamp      ; 0x3d888889=0.06666667f
  18c8: v_mul_legacy_f32_e64 v20, 0x3d888889, v0 clamp       ; 0x3d888889=0.06666667f
  18d4: s_cmp_lg_u32 s12, 0
  18d8: s_cbranch_scc1 -70                                   ; -> L_17c4
L_18dc:
  18dc: v_subrev_f32_e32 v0, s67, v6
  18e0: v_subrev_f32_e32 v4, s66, v5
  18e4: s_movk_i32 s8, 0x92
  18e8: s_mov_b32 s9, 0xc00000
  18f0: s_brev_b32 s10, 40
  18f4: s_mov_b32 s11, 0
  18f8: s_waitcnt lgkmcnt(0)
  18fc: image_sample_lz v[12:15], v[5:6], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  1904: image_sample_lz v[25:28], [v5,v0], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  1910: image_sample_lz v[31:34], [v4,v6], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  191c: v_add_f32_e32 v0, s66, v5
  1920: v_add_f32_e32 v4, s67, v6
  1924: image_sample_lz v[35:38], [v0,v6], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  1930: image_sample_lz v[42:45], [v5,v4], s[0:7], s[8:11] dmask:0xf dim:SQ_RSRC_IMG_2D
  193c: v_nop
  1940: s_buffer_load_dword s0, s[56:59], 84
  1948: s_waitcnt vmcnt(2)
  194c: v_min3_f32 v0, v12, v25, v31
  1954: v_min3_f32 v23, v15, v28, v34
  195c: v_min3_f32 v46, v13, v26, v32
  1964: v_min3_f32 v39, v14, v27, v33
  196c: v_max3_f32 v25, v12, v25, v31
  1974: v_max3_f32 v28, v15, v28, v34
  197c: v_max3_f32 v26, v13, v26, v32
  1984: v_max3_f32 v27, v14, v27, v33
  198c: s_waitcnt vmcnt(0)
  1990: v_min3_f32 v0, v0, v35, v42
  1998: v_max3_f32 v31, v25, v35, v42
  19a0: v_min3_f32 v4, v46, v36, v43
  19a8: v_max3_f32 v35, v26, v36, v43
  19b0: v_max3_f32 v26, v27, v37, v44
  19b8: v_min3_f32 v21, v39, v37, v44
  19c0: v_min3_f32 v23, v23, v38, v45
  19c8: v_max3_f32 v34, v28, v38, v45
  19d0: v_med3_f32 v4, v18, v4, v35
  19d8: v_med3_f32 v27, v17, v0, v31
  19e0: v_med3_f32 v17, v19, v21, v26
  19e8: v_med3_f32 v18, v20, v23, v34
  19f0: v_sub_f32_e32 v4, v4, v13
  19f4: v_sub_f32_e32 v23, v27, v12
  19f8: v_sub_f32_e32 v19, v17, v14
  19fc: v_sub_f32_e32 v20, v18, v15
  1a00: s_waitcnt lgkmcnt(0)
  1a04: v_fma_f32 v18, s0, v4, v13
  1a0c: v_fma_f32 v17, s0, v23, v12
  1a14: v_fma_f32 v19, s0, v19, v14
  1a1c: v_fma_f32 v20, s0, v20, v15
  1a24: s_and_b32 vcc_lo, exec_lo, s15
  1a28: s_cbranch_vccz -152                                  ; -> L_17cc
  1a2c: s_branch -114                                        ; -> L_1868
L_1a30:
  1a30: s_waitcnt vmcnt(0)
  1a34: v_and_b32_e32 v1, 15, v0
  1a38: v_bfe_u32 v0, v0, 4, 4
  1a40: v_cvt_f32_ubyte0_e32 v1, v1
  1a44: v_cvt_f32_ubyte0_e32 v0, v0
  1a48: v_mul_legacy_f32_e64 v21, 0x3d888889, v1 clamp       ; 0x3d888889=0.06666667f
  1a54: v_mul_legacy_f32_e64 v22, 0x3d888889, v0 clamp       ; 0x3d888889=0.06666667f
  1a60: s_cmp_lg_u32 s12, 0
  1a64: s_cbranch_scc1 56                                    ; -> L_1b48
L_1a68:
  1a68: v_subrev_f32_e32 v4, s67, v6
  1a6c: v_subrev_f32_e32 v15, s66, v5
  1a70: s_movk_i32 s8, 0x92
  1a74: s_mov_b32 s9, 0xc00000
  1a7c: s_brev_b32 s10, 40
  1a80: s_mov_b32 s11, 0
  1a84: v_add_f32_e32 v16, s67, v6
  1a88: s_waitcnt lgkmcnt(0)
  1a8c: image_sample_lz v[27:28], v[5:6], s[0:7], s[8:11] dmask:0x3 dim:SQ_RSRC_IMG_2D
  1a94: image_sample_lz v[12:13], [v5,v4], s[0:7], s[8:11] dmask:0x3 dim:SQ_RSRC_IMG_2D
  1aa0: image_sample_lz v[14:15], [v15,v6], s[0:7], s[8:11] dmask:0x3 dim:SQ_RSRC_IMG_2D
  1aac: v_add_f32_e32 v4, s66, v5
  1ab0: image_sample_lz v[25:26], [v4,v6], s[0:7], s[8:11] dmask:0x3 dim:SQ_RSRC_IMG_2D
  1abc: image_sample_lz v[4:5], [v5,v16], s[0:7], s[8:11] dmask:0x3 dim:SQ_RSRC_IMG_2D
  1ac8: v_nop
  1acc: s_buffer_load_dword s0, s[56:59], 88
  1ad4: s_waitcnt vmcnt(2)
  1ad8: v_min3_f32 v6, v27, v12, v14
  1ae0: v_min3_f32 v16, v28, v13, v15
  1ae8: v_max3_f32 v23, v27, v12, v14
  1af0: v_max3_f32 v15, v28, v13, v15
  1af8: s_waitcnt vmcnt(0)
  1afc: v_min3_f32 v6, v6, v25, v4
  1b04: v_max3_f32 v4, v23, v25, v4
  1b0c: v_min3_f32 v31, v16, v26, v5
  1b14: v_max3_f32 v5, v15, v26, v5
  1b1c: v_med3_f32 v4, v21, v6, v4
  1b24: v_med3_f32 v5, v22, v31, v5
  1b2c: v_sub_f32_e32 v4, v4, v27
  1b30: v_sub_f32_e32 v5, v5, v28
  1b34: s_waitcnt lgkmcnt(0)
  1b38: v_fma_f32 v21, s0, v4, v27
  1b40: v_fma_f32 v22, s0, v5, v28
L_1b48:
  1b48: s_waitcnt lgkmcnt(0)
  1b4c: s_load_dwordx8 s[0:7], s[88:89], 0x280
  1b54: s_and_b32 vcc_lo, exec_lo, s13
  1b58: s_waitcnt lgkmcnt(0)
  1b5c: image_store v[7:10], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1b64: s_cbranch_vccnz 9                                    ; -> L_1b8c
  1b68: v_nop
  1b6c: s_load_dwordx8 s[0:7], s[88:89], 0x240
  1b74: v_mov_b32_e32 v12, v11
  1b78: v_mov_b32_e32 v13, v11
  1b7c: v_mov_b32_e32 v14, v11
  1b80: s_waitcnt lgkmcnt(0)
  1b84: image_store v[11:14], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
L_1b8c:
  1b8c: s_cmp_eq_u32 s14, 0
  1b90: s_cbranch_scc1 39                                    ; -> L_1c30
  1b94: v_med3_f32 v0, v7, 0, 0x477f8000                     ; 0x477f8000=65408f
  1ba0: v_med3_f32 v1, v8, 0, 0x477f8000                     ; 0x477f8000=65408f
  1bac: v_med3_f32 v4, v9, 0, 0x477f8000                     ; 0x477f8000=65408f
  1bb8: s_load_dwordx8 s[0:7], s[88:89], 0x260
  1bc0: v_max3_f32 v5, 0x37800000, v0, v1                    ; 0x37800000=1.525879e-05f
  1bcc: v_max_f32_e32 v5, v5, v4
  1bd0: v_add_nc_u32_e32 v5, 0x7804000, v5
  1bd8: v_and_b32_e32 v7, 0x7f800000, v5
  1be0: v_add_f32_e32 v1, v7, v1
  1be4: v_add_f32_e32 v4, v7, v4
  1be8: v_lshl_add_u32 v6, v7, 4, 0x10000000                 ; 0x10000000=f16(0,0.00048828)
  1bf4: v_add_f32_e32 v0, v7, v0
  1bf8: v_lshlrev_b32_e32 v1, 9, v1
  1bfc: v_lshl_or_b32 v4, v4, 18, v6
  1c04: v_and_b32_e32 v7, 0x1ff, v0
  1c0c: v_or3_b32 v4, v4, v1, v7
  1c14: v_mov_b32_e32 v5, v4
  1c18: v_mov_b32_e32 v6, v4
  1c1c: v_mov_b32_e32 v7, v4
  1c20: s_waitcnt lgkmcnt(0)
  1c24: image_store v[4:7], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1c2c: s_branch 8                                           ; -> L_1c50
L_1c30:
  1c30: v_nop
  1c34: s_load_dwordx8 s[0:7], s[88:89], 0x220
  1c3c: v_mov_b32_e32 v10, v24
  1c40: s_waitcnt lgkmcnt(0)
  1c44: image_store v[7:10], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1c4c: s_nop 0
L_1c50:
  1c50: v_nop
  1c54: s_load_dwordx8 s[0:7], s[88:89], 0x1e0
  1c5c: v_mov_b32_e32 v23, v21
  1c60: v_mov_b32_e32 v24, v21
  1c64: s_waitcnt lgkmcnt(0)
  1c68: image_store v[17:20], v[2:3], s[0:7] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1c70: image_store v[21:24], v[2:3], s[24:31] dmask:0xf dim:SQ_RSRC_IMG_2D unorm
  1c78: s_endpgm
  1c7c: s_endpgm

; === EMBEDDED CONSTANT POOL (72 bytes / 18 dwords) ===
;   +0000: 0xffffffff 0xffffffff 0xffffffff 0x00000000  | f32: NaN/Inf NaN/Inf NaN/Inf          0
;   +0010: 0xffffffff 0x00000001 0x00000000 0xffffffff  | f32: NaN/Inf 1.4013e-45          0 NaN/Inf
;   +0020: 0x00000000 0x00000000 0x00000000 0x00000001  | f32:          0          0          0 1.4013e-45
;   +0030: 0x00000001 0xffffffff 0x00000001 0x00000000  | f32: 1.4013e-45 NaN/Inf 1.4013e-45          0
;   +0040: 0x00000001 0x00000001                        | f32: 1.4013e-45 1.4013e-45
